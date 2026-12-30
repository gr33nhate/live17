-- The first start speaks the language of the reader if the game has it, else English; what the player chose stays.
--   lua5.4 sim/tests/tongue.lua        SIM_PKG=sim/pkg for another package
local pkg = (os.getenv('SIM_PKG') or 'sim/pkg') .. '/index.lua'
local function start(locale, chosen)
  local fake = dofile('sim/tests/fake.lua')({ timers = true, scratch = true, seed = 21 })
  fake.i18n = locale ~= nil and { locale = locale } or nil
  fake.files['simlang.txt'] = chosen
  ctx = fake; dofile(pkg); on_load(fake)
  return Sim.lang, fake
end
local bad = 0
local function is(got, want, what) if got ~= want then bad = bad + 1; print('BAD', what, 'got ' .. tostring(got), 'want ' .. want) end end
for locale, want in pairs { ru = 'ru', es = 'es', pl = 'pl', vi = 'vi', zh = 'zh', ['zh-TW'] = 'zh', en = 'en', de = 'en', ar = 'en', [''] = 'en' } do
  is(start(locale), want, 'reader ' .. locale)
end
is(start(nil), 'en', 'no language told')
is(start(7), 'en', 'not a word')
is(start('ru', 'en'), 'en', 'English chosen on a Russian reader')
is(start('es', 'ru'), 'ru', 'Russian chosen on a Spanish reader')
-- nothing is written until the player chooses: the game goes on following the reader
local _, fake = start('ru')
is(tostring(fake.files['simlang.txt']), 'nil', 'the file after a start by itself')
Sim.setLang('es')
is(fake.files['simlang.txt'], 'es', 'the file after a choice')
print(bad == 0 and 'tongue OK' or bad .. ' failed'); os.exit(bad == 0)
