// Lua with a limit on the heap, for sim/tests/heap2mb.lua. When memory is short it says where (WHY=1).
//   L=/opt/homebrew/opt/lua@5.4; cc -O2 -I$L/include/lua5.4 sim/tests/caplua.c -L$L/lib -llua -o /tmp/caplua
// CAP=2300 caplua any_test.lua: the limit from the start, with some room for the test itself.
// "FULL": no room even after a collection. "NO RETRY": a buffer of a C function, which fails with no collection at
// all (S.room in 00_base.lua is there for these).
#include <stdlib.h>
#include <stdio.h>
#include <string.h>
#include "lua.h"
#include "lauxlib.h"
#include "lualib.h"
static size_t used, cap = (size_t)-1, top;
static lua_State *G; static size_t ln; static int cnt; static char st[600];
// What a block of n bytes takes on the reader and in the Studio, numbers and pointers are half as
// long there, and every block has some 13 bytes of its own; 8 here, for the tables of Lua 5.5 are smaller
// (measured in the Studio: 30 thousand small tables run out
// of memory at 1258 KB by the count of Lua, 30 KB strings at 2022)
static size_t cost(size_t n) { return n ? n * 100 / 145 + 8 : 0; }
static void note(const char *w) { if (getenv("WHY") && cnt++ < 60) fprintf(stderr, "%s want %zu:%s\n", w, ln, st); }
static void *al(void *u, void *p, size_t o, size_t n) {
  if (!p) o = 0;
  if (!n) { used -= cost(o); free(p); return NULL; }
  size_t d = cost(n) > cost(o) ? cost(n) - cost(o) : 0;
  if (ln && d && d != ln) { note("NO RETRY"); ln = 0; }
  if (d && used + d > cap) {
    if (ln == d) { note("FULL"); ln = 0; return NULL; }
    ln = d; st[0] = 0; lua_Debug a; static int why = -1; if (why < 0) why = getenv("WHY") != NULL;
    if (G && why) for (int i = 0; i < 9 && lua_getstack(G, i, &a); i++) { lua_getinfo(G, "Sl", &a); int l = strlen(a.short_src); snprintf(st + strlen(st), 60, " %s:%d", a.short_src + (l > 7 ? l - 7 : 0), a.currentline); }
    return NULL; }
  void *q = realloc(p, n); if (q) { if (d) ln = 0; used = used - cost(o) + cost(n); if (used > top) top = used; } return q;
}
static int setcap(lua_State *L) { size_t k = (size_t)luaL_checkinteger(L, 1); cap = k ? used + k * 1024 : (size_t)-1; return 0; }
// the limit moves by so many bytes: what a test keeps for itself, such as the files on the card, is not the app's
static int grow(lua_State *L) { cap += (long)luaL_checkinteger(L, 1) * 100 / 145; return 0; }
static int heap(lua_State *L) { lua_pushinteger(L, used / 1024); return 1; }
int main(int c, char **v) {
  lua_State *L = lua_newstate(al, NULL); luaL_openlibs(L); G = L; lua_register(L, "setcap", setcap); lua_register(L, "heap", heap); lua_register(L, "growcap", grow);
  lua_createtable(L, c, 0); for (int i = 1; i < c; i++) { lua_pushstring(L, v[i]); lua_rawseti(L, -2, i - 1); } lua_setglobal(L, "arg");
  if (getenv("CAP")) cap = used + 1024 * (size_t)atol(getenv("CAP"));
  if (luaL_dofile(L, v[1])) { fprintf(stderr, "%s\n", lua_tostring(L, -1)); return 1; }
  return 0;
}
