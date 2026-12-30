-- Polish: the forms of the names the game puts in, ages, capitals of letters of two bytes, the family name of a child.
--   lua5.4 sim/tests/polish.lua        SIM_PKG=sim/pkg for another package
local fake = dofile('sim/tests/fake.lua')({ timers = true, scratch = true, seed = 5 })
fake.files['simlang.txt'] = 'pl'
ctx = fake; dofile((os.getenv('SIM_PKG') or 'sim/pkg') .. '/index.lua'); on_load(fake)
local S, bad = Sim, 0
local function is(got, want, what) if got ~= want then bad = bad + 1; print('BAD ' .. what .. ': ' .. tostring(got) .. ', not ' .. want) end end
for w in ([[Iwan:Iwana:Iwana:Iwanem Piotr:Piotra:Piotra:Piotrem Fiodor:Fiodora:Fiodora:Fiodorem Stiepan:Stiepana:Stiepana:Stiepanem
  Grigorij:Grigorija:Grigorija:Grigorijem Zachar:Zachara:Zachara:Zacharem Nikołaj:Nikołaja:Nikołaja:Nikołajem Matwiej:Matwieja:Matwieja:Matwiejem
  Osip:Osipa:Osipa:Osipem Sawwa:Sawwy:Sawwę:Sawwą Timofiej:Timofieja:Timofieja:Timofiejem Jakow:Jakowa:Jakowa:Jakowem Akim:Akima:Akima:Akimem
  Łazarz:Łazarza:Łazarza:Łazarzem Grisza:Griszy:Griszę:Griszą Paweł:Pawła:Pawła:Pawłem Lew:Lwa:Lwa:Lwem Ojciec:Ojca:Ojca:Ojcem Marek:Marka:Marka:Markiem]]):gmatch('%S+') do
  local n, a, b, c = w:match('(.-):(.-):(.-):(.*)')
  local x, y, z = S.People.cases(n)
  is(x, a, n); is(y, b, n); is(z, c, n)
end
for w in ([[Anna:Anny:Annę:Anną Maria:Marii:Marię:Marią Wiera:Wiery:Wierę:Wierą Olga:Olgi:Olgę:Olgą Daria:Darii:Darię:Darią Zoja:Zoi:Zoję:Zoją
  Nina:Niny:Ninę:Niną Tatiana:Tatiany:Tatianę:Tatianą Glafira:Glafiry:Glafirę:Glafirą Ksenia:Ksenii:Ksenię:Ksenią Raisa:Raisy:Raisę:Raisą
  Sofia:Sofii:Sofię:Sofią Mama:Mamy:Mamę:Mamą Klara:Klary:Klarę:Klarą]]):gmatch('%S+') do
  local n, a, b, c = w:match('(.-):(.-):(.-):(.*)')
  local x, y, z = S.People.cases(n, true)
  is(x, a, n); is(y, b, n); is(z, c, n)
end
for w in ('ąĄ ćĆ ęĘ łŁ ńŃ óÓ śŚ źŹ żŻ zZ'):gmatch('%S+') do
  local a, b = w:match('^([%z\1-\127\194-\244][\128-\191]*)(.*)$')
  is(S.cap(a .. 'x'), b .. 'x', 'capital of ' .. a); is(S.lower(b .. 'x'), a .. 'x', 'small letter of ' .. b)
  is(S.cap(b), b, 'capital of ' .. b); is(S.lower(a), a, 'small letter of ' .. a)
end
local said = {}
for w in ('1:rok 2:lata 4:lata 5:lat 12:lat 14:lat 21:lat 22:lata 25:lat 34:lata 61:lat 73:lata 100:lat 112:lat'):gmatch('%S+') do
  local n, word = w:match('(.-):(.*)')
  is(S.years(tonumber(n)), n .. ' ' .. word, 'age')
end
print(bad == 0 and 'polish OK' or bad .. ' failed'); os.exit(bad == 0)
