-- Life17 Fonts: which letters the reader draws, with its own fonts and with the TTF the user chose.
-- Look for squares, for marks that sit on each other and for cut tops. A photo of every page is the answer.
local ctx
local page = 1
local LANG = {
  { 'ja', '日本語', 'あ国', 'ある朝、町に着いた。所持金は十二円。', { 'あいうえおかきくけこさしすせそたちつてとなにぬねの', 'アイウエオカキクケコガギグパピプッャュョヴー', '働駅峠畑込図広気円歳誰頃噂「」『』、。・…' } },
  { 'th', 'ไทย', 'ก', 'เช้าวันนั้นคุณมาถึงเมืองเล็กๆ ที่นี่ไม่มีใครรู้จักคุณ', { 'กขคฆงจฉชซฌญฎฏฐฑฒณดตถทธนบปผฝพฟภมยรลวศษสหฬอฮ', 'ที่นี่ น้ำ ปู่ ผู้ใหญ่ ฟ้า ปี่ ญี่ปุ่น กตัญญู ฐานะ', 'เแโใไ ะาำๅ ๆฯ ๐๑๒๓๔๕๖๗๘๙ ฿ ก่ ก้ ก๊ ก๋ ก์ ก็' } },
  { 'vi', 'Tiếng Việt', 'ệ', 'Sáng hôm ấy bạn đến thị trấn. Trong túi còn mười hai đồng.', { 'ăâđêôơư áàảãạ ắằẳẵặ ấầẩẫậ éèẻẽẹ ếềểễệ íìỉĩị', 'óòỏõọ ốồổỗộ ớờởỡợ úùủũụ ứừửữự ýỳỷỹỵ', 'ĂÂĐÊÔƠƯ ẮẰẲẴẶ ẤẦẨẪẬ ẾỀỂỄỆ ỐỒỔỖỘ ỚỜỞỠỢ ỨỪỬỮỰ ₫' } },
  { 'fr', 'Français', 'é', 'Ce matin-là, vous arrivez en ville. L’hiver sera long.', { 'àâæçéèêëîïôœùûüÿ ÀÂÆÇÉÈÊËÎÏÔŒÙÛÜŸ', '« Où ça ? » dit-elle ; l’œuvre, déjà… 12 €' } },
  { 'es', 'Español', 'ñ', 'Aquella mañana llegaste al pueblo. ¿Quién te conoce aquí?', { 'áéíñóúü ÁÉÍÑÓÚÜ ¿? ¡! ª º', '«¡Qué frío!», dijo la señora…' } },
  { 'pt', 'Português', 'ã', 'Naquela manhã você chegou à cidade. Ninguém o conhece.', { 'áâãàçéêíóôõú ÁÂÃÀÇÉÊÍÓÔÕÚ ª º', '«Não há pão?», perguntou a avó…' } },
  { 'de pl it cs tr', 'Later', 'ł', 'Straße, żółw, perché, příliš, ığüş', { 'äöüßÄÖÜẞ ąćęłńóśźżĄĆĘŁŃÓŚŹŻ', 'àèéìíòóùú řěščžýů ğışçöü őű å', '한국어 Ελληνικά' } },
}
local function safe(f, ...) local r = { pcall(f, ...) }; if r[1] then return r[2], r[3] end return nil, tostring(r[2]) end
local function ms() return safe(function() return ctx.clock:millis() end) or 0 end
local function wrap(font, s, w) -- between any two signs with a mark kept beside its letter; good enough to look at
  local out, line = {}, ''
  for c in s:gmatch('[%z\1-\127\194-\244][\128-\191]*') do
    if line ~= '' and font:measure(line .. c) > w then out[#out + 1] = line; line = c else line = line .. c end
  end
  out[#out + 1] = line
  return out
end
local function lines(g, font, s, y)
  for _, l in ipairs(wrap(font, s, 456)) do g:text(12, y, l, { font = font }); y = y + font.line_height end
  return y
end
-- THAI: a tone over an upper vowel falls on it. Here the tone is left out of the line and drawn once more, higher
local TONE, UP = '\224\185[\136-\140]', { ['\224\184\177'] = 1, ['\224\184\180'] = 1, ['\224\184\181'] = 1, ['\224\184\182'] = 1, ['\224\184\183'] = 1, ['\224\185\135'] = 1 }
local function thai(g, font, s, x, y, lift)
  local out, marks, last = '', {}, ''
  for c in s:gmatch('[%z\1-\127\194-\244][\128-\191]*') do
    if c:find('^' .. TONE .. '$') and UP[last] then marks[#marks + 1] = { x + font:measure(out), c } else out = out .. c end
    last = c
  end
  g:text(x, y, out, { font = font })
  for _, m in ipairs(marks) do g:text(m[1], y - lift, m[2], { font = font }) end
end
local AT = {{194899, 24}, {114497, 1077}, {237918, 246}}
local result
local function reading()
  local out = {}
  local function try(name, f) local a = ms(); local v, e = safe(f); out[#out + 1] = name .. ': ' .. tostring(v) .. (e and ' ' .. tostring(e) or '') .. ', ' .. (ms() - a) .. ' ms' end
  for _, limit in ipairs{ 0, 4096 } do
    for i, p in ipairs(AT) do
      try((limit == 0 and 'plain ' or '4096 ') .. p[1] .. '/' .. p[2], function()
        local rd, err = ctx.package:open_text('big.txt', limit > 0 and { max_line_bytes = limit } or nil)
        if not rd then return 'no reader', err end
        rd:seek(p[1])
        local s, e = rd:read_line()
        rd:close()
        return s and (#s == p[2] and 'right' or 'wrong ' .. #s) or 'nil', e
      end)
    end
  end
  try('open once, 50 lines', function()
    local rd, n = ctx.package:open_text('big.txt', { max_line_bytes = 4096 }), 0
    for i = 1, 50 do rd:seek(AT[i % 3 + 1][1]); if rd:read_line() then n = n + 1 end end
    rd:close(); return n
  end)
  try('whole file', function() local s, e = ctx.package:read('big.txt'); return s and #s, e end)
  return out
end
function on_load(c) ctx = c; pcall(function() ctx.budget:extend() end) end
function on_draw(c, g)
  ctx = c
  pcall(function() ctx.budget:extend() end)
  g:clear(0)
  local F = ctx.fonts
  local m = F.medium
  local n = #LANG + 2
  g:text(12, 6, 'Life17 Fonts ' .. page .. '/' .. n .. '   system: ' .. tostring(safe(function() return ctx.i18n.locale end)), { font = F.small })
  local y = 34
  if page == #LANG + 2 then
    local t = 'ที่นี่ วันนั้น ครั้งนี้ เพื่อน ขึ้น มื้อ'
    for _, name in ipairs{ 'small', 'medium', 'large' } do
      g:text(12, y, name .. ': as it is, then the tone 4, 5, 6, 7 higher', { font = F.small }); y = y + 26
      g:text(12, y, t, { font = F[name] }); y = y + F[name].line_height + 10
      for lift = 4, 7 do thai(g, F[name], t, 12, y, lift); y = y + F[name].line_height + 10 end
    end
  elseif page > #LANG then
    result = result or reading()
    for _, s in ipairs(result) do y = lines(g, F.small, s, y) + 4 end
  else
    local L = LANG[page]
    y = lines(g, m, L[1] .. ' ' .. L[2], y)
    for _, name in ipairs{ 'small', 'medium', 'large' } do
      g:text(12, y, name .. ' ' .. F[name].line_height, { font = F.small }); y = lines(g, F[name], L[4], y + 24) + 4
    end
    for _, s in ipairs(L[5]) do y = lines(g, m, s, y) + 2 end
    for _, px in ipairs{ 16, 20, 24 } do
      local f = safe(function() return F:size(px, L[3]) end)
      if f then
        g:text(12, y, 'size ' .. px .. ': ' .. tostring(f.name) .. ' ' .. tostring(f.px) .. ' / ' .. f.line_height, { font = F.small })
        y = lines(g, f, px == 20 and L[4] .. ' ' .. L[5][#L[5]] or L[4], y + 24) + 4
      end
    end
  end
  g:text(12, 772, '<  tap left        tap right  >', { font = F.small })
end
function on_input(c, e)
  ctx = c
  if e.type == 'key' then return e.key ~= 'back' and nil or false end
  if e.type == 'pointer' and e.phase == 'up' then
    page = (page - 1 + ((e.x or 0) < 240 and -1 or 1)) % (#LANG + 2) + 1
    ctx:invalidate()
  end
  return true
end
