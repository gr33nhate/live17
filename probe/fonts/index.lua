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
-- VIETNAMESE as the game sets it: the size asked for, the step of its lines. A mark over a capital (Ẩ Ễ Ỗ) must not touch
-- the tail of the line above (g y ạ ộ)
local VI = { 'Ngày ấy bạn gầy gò, mệt lả. Ông cụ gật đầu: «Ở lại',
  'Ẩm ướt quá!» ĐỖ THỊ ẤU, Ễnh Ương, Ổ khóa, Ỷ Lan, Ữ', 'Ỗ Ẵ Ấy vậy mà bà Ổi vẫn đợi. Cộng thêm một đồng.' }
local STEPS = { { 16, 21 }, { 16, 24 }, { 20, 26 }, { 20, 29 }, { 26, 32 }, { 26, 36 } }
local function safe(f, ...) local r = { pcall(f, ...) }; if r[1] then return r[2], r[3] end return nil, tostring(r[2]) end
-- the width of every letter of the system font, twenty in a row, into AppFiles/lifefonts/widths.txt: the tests of the game use it
local CH = { 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 58, 59, 60, 61, 62, 63, 64, 65, 66, 67, 68, 69, 70, 71, 72, 73, 74, 75, 76, 77, 78, 79, 80, 81, 82, 83, 84, 85, 86, 87, 88, 89, 90, 91, 92, 93, 94, 95, 96, 97, 98, 99, 100, 101, 102, 103, 104, 105, 106, 107, 108, 109, 110, 111, 112, 113, 114, 115, 116, 117, 118, 119, 120, 121, 122, 123, 124, 125, 126, 161, 162, 163, 164, 165, 166, 167, 168, 169, 170, 171, 172, 173, 174, 175, 176, 177, 178, 179, 180, 181, 182, 183, 184, 185, 186, 187, 188, 189, 190, 191, 192, 193, 194, 195, 196, 197, 198, 199, 200, 201, 202, 203, 204, 205, 206, 207, 208, 209, 210, 211, 212, 213, 214, 215, 216, 217, 218, 219, 220, 221, 222, 223, 224, 225, 226, 227, 228, 229, 230, 231, 232, 233, 234, 235, 236, 237, 238, 239, 240, 241, 242, 243, 244, 245, 246, 247, 248, 249, 250, 251, 252, 253, 254, 255, 256, 257, 258, 259, 260, 261, 262, 263, 264, 265, 266, 267, 268, 269, 270, 271, 272, 273, 274, 275, 276, 277, 278, 279, 280, 281, 282, 283, 284, 285, 286, 287, 288, 289, 290, 291, 292, 293, 294, 295, 296, 297, 298, 299, 300, 301, 302, 303, 304, 305, 306, 307, 308, 309, 310, 311, 312, 313, 314, 315, 316, 317, 318, 319, 320, 321, 322, 323, 324, 325, 326, 327, 328, 329, 330, 331, 332, 333, 334, 335, 336, 337, 338, 339, 340, 341, 342, 343, 344, 345, 346, 347, 348, 349, 350, 351, 352, 353, 354, 355, 356, 357, 358, 359, 360, 361, 362, 363, 364, 365, 366, 367, 368, 369, 370, 371, 372, 373, 374, 375, 376, 377, 378, 379, 380, 381, 382, 383, 416, 417, 431, 432, 7840, 7841, 7842, 7843, 7844, 7845, 7846, 7847, 7848, 7849, 7850, 7851, 7852, 7853, 7854, 7855, 7856, 7857, 7858, 7859, 7860, 7861, 7862, 7863, 7864, 7865, 7866, 7867, 7868, 7869, 7870, 7871, 7872, 7873, 7874, 7875, 7876, 7877, 7878, 7879, 7880, 7881, 7882, 7883, 7884, 7885, 7886, 7887, 7888, 7889, 7890, 7891, 7892, 7893, 7894, 7895, 7896, 7897, 7898, 7899, 7900, 7901, 7902, 7903, 7904, 7905, 7906, 7907, 7908, 7909, 7910, 7911, 7912, 7913, 7914, 7915, 7916, 7917, 7918, 7919, 7920, 7921, 7922, 7923, 7924, 7925, 7926, 7927, 7928, 7929, 1024, 1025, 1026, 1027, 1028, 1029, 1030, 1031, 1032, 1033, 1034, 1035, 1036, 1037, 1038, 1039, 1040, 1041, 1042, 1043, 1044, 1045, 1046, 1047, 1048, 1049, 1050, 1051, 1052, 1053, 1054, 1055, 1056, 1057, 1058, 1059, 1060, 1061, 1062, 1063, 1064, 1065, 1066, 1067, 1068, 1069, 1070, 1071, 1072, 1073, 1074, 1075, 1076, 1077, 1078, 1079, 1080, 1081, 1082, 1083, 1084, 1085, 1086, 1087, 1088, 1089, 1090, 1091, 1092, 1093, 1094, 1095, 1096, 1097, 1098, 1099, 1100, 1101, 1102, 1103, 1104, 1105, 1106, 1107, 1108, 1109, 1110, 1111, 1112, 1113, 1114, 1115, 1116, 1117, 1118, 1119, 8211, 8212, 8216, 8217, 8220, 8221, 8250, 8249, 8230, 8470, 8594, 8592, 8593, 8595, 8722, 9650, 9660, 9679, 9675, 8801 }
local function widths()
  local out = {}
  for _, v in ipairs{ 16, 24, 30 } do
    local f = ctx.fonts:size(v, 'ệ')
    out[#out + 1] = '# ' .. v .. ' ' .. tostring(f.line_height)
    local r = {}
    for i, c in ipairs(CH) do r[i] = c .. '=' .. f:measure(utf8.char(c):rep(20)) end
    out[#out + 1] = table.concat(r, ' ')
  end
  return ctx.files:write('widths.txt', table.concat(out, '\n'))
end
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
  local n = #LANG + 3
  g:text(12, 6, 'Life17 Fonts ' .. page .. '/' .. n .. '   system: ' .. tostring(safe(function() return ctx.i18n.locale end)), { font = F.small })
  local y = 34
  if page == #LANG + 3 then
    for _, v in ipairs(STEPS) do
      local f = safe(function() return F:size(v[1], 'ệ') end) or m
      g:text(12, y, table.concat({ 'size', v[1], 'step', v[2], ':', tostring(f.name), tostring(f.px), 'line', f.line_height, 'up', tostring(f.ascent), 'w', f:measure('Проба'), f:measure(VI[1]), f:measure(VI[2]) }, ' '), { font = F.small })
      y = y + 30
      for _, l in ipairs(VI) do g:text(12, y, l, { font = f }); y = y + v[2] end
      y = y + 10
    end
  elseif page == #LANG + 2 then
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
    if page == #LANG + 3 then safe(widths) end
    page = (page - 1 + ((e.x or 0) < 240 and -1 or 1)) % (#LANG + 3) + 1
    ctx:invalidate()
  end
  return true
end
