-- Vietnamese: capitals of its letters, the step of small lines, an age, the name typed letter by letter.
--   lua5.4 sim/tests/viet.lua        SIM_PKG=sim/pkg for another package
local fake, g = dofile('sim/tests/fake.lua')({ timers = true, scratch = true, seed = 5 })
fake.files['simlang.txt'] = 'vi'
ctx = fake; dofile((os.getenv('SIM_PKG') or 'sim/pkg') .. '/index.lua'); on_load(fake)
local S, bad = Sim, 0
local function is(got, want, what) if got ~= want then bad = bad + 1; print('BAD ' .. what .. ': ' .. tostring(got) .. ', not ' .. tostring(want)) end end
for w in ([[aA ăĂ âÂ đĐ êÊ ôÔ ơƠ ưƯ àÀ ảẢ ãÃ áÁ ạẠ ằẰ ẳẲ ẵẴ ắẮ ặẶ ầẦ ẩẨ ẫẪ ấẤ ậẬ èÈ ẻẺ ẽẼ éÉ ẹẸ ềỀ ểỂ ễỄ ếẾ ệỆ ìÌ ỉỈ ĩĨ íÍ ịỊ
  òÒ ỏỎ õÕ óÓ ọỌ ồỒ ổỔ ỗỖ ốỐ ộỘ ờỜ ởỞ ỡỠ ớỚ ợỢ ùÙ ủỦ ũŨ úÚ ụỤ ừỪ ửỬ ữỮ ứỨ ựỰ ỳỲ ỷỶ ỹỸ ýÝ ỵỴ]]):gmatch('%S+') do
  local a, b = w:match('^([%z\1-\127\194-\244][\128-\191]*)(.*)$')
  is(S.cap(a .. 'x'), b .. 'x', 'capital of ' .. a); is(S.lower(b .. 'x'), a .. 'x', 'small letter of ' .. b)
  is(S.cap(b), b, 'capital of ' .. b); is(S.lower(a), a, 'small letter of ' .. a)
end
is(S.years(1), '1 tuổi', 'age'); is(S.years(22), '22 tuổi', 'age'); is(S.years(65), '65 tuổi', 'age')
is(S.U.step(21, 1, 20), 21, 'one line'); is(S.U.step(20, 4, 60), 20, 'no room to spread'); is(S.U.step(20, 2, 200) > 21, true, 'room to spread')
S.Create.reroll(); S.U.home('creator'); S.Create.edit = ''; S.Create.cap = true; S.Create.lat = true
S.U.go('letter'); on_draw(fake, g)
local seen = {}
for _, op in ipairs(g:ops()) do if op[1] == 'T' then seen[op[6]] = true end end
for ch in ('ĂÂĐÊÔƠƯ'):gmatch('[\194-\244][\128-\191]*') do is(seen[ch], true, 'the key ' .. ch) end
is(seen['АБВ'], nil, 'Russian letters on a Vietnamese keyboard')
-- the screen of languages names every language the game has
S.U.home('lang'); on_draw(fake, g)
seen = {}
for _, op in ipairs(g:ops()) do if op[1] == 'T' then seen[op[6]] = true end end
for code, how in pairs(S.TONGUES) do is(seen[how[2]], true, 'the language ' .. code .. ' on the screen of languages') end
-- a term of prison is counted in "năm", an age in "tuổi"
is(S.Law.span(5 * 336), '5 năm', 'a term')
if bad > 0 then os.exit(1) end
print('viet OK')
