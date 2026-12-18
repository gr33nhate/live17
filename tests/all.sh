#!/bin/sh
# All tests of the old game, on the bundle of both languages and on the package for the reader.
#   sh tests/all.sh                 build/index-full.lua (after python3 build.py)
#   sh tests/all.sh Life17/index.lua   the package, with its data section
cd "$(dirname "$0")/.." || exit 1
export LIFE17_BUNDLE=${1:-build/index-full.lua} LUA_PATH="./Life17/?.lua;;"
OUT=${OUT:-/tmp/life17-tests}; mkdir -p "$OUT"
export LUA_INIT_5_4=@tests/with_pkg.lua  # also reaches the tests that start lua5.4 again for each life
for t in v25_checks v26_press v27_draw v27_life v28_life v29_rooms v29_work v29_power v29_hero v30_runs v30_hands v31_new v32_town v33_rpg v34_start v35_wards v36_slices v37_exit v38_play v39_fates v40_purse v41_law v42_lives v43_fate v44_dream v46_block v49_rival v50_mogul v51_friend v52_tales v53_kin v54_map2 v55_goals verify_all playtest_sim; do
  (lua5.4 tests/$t.lua > "$OUT/$t.txt" 2>&1 && echo "ok $t" || { echo "FAIL $t"; grep -v "\[C\]" "$OUT/$t.txt" | tail -4 | cut -c1-300; }) &
done
wait
