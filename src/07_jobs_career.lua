-- 07_jobs_career.lua: Manual Crafts, Educated White-Collar & Town Hall Careers, Position Ladder & Travel Leave Guard
local V = App.V
local fl, min, max, round, clamp = App.math.fl, App.math.min, App.math.max, App.math.round, App.math.clamp
local L, esc, unesc, roll = V.L, V.esc, V.unesc, V.roll
local W, Civic, Know, Hero = V.World, V.Civic, V.Know, V.Hero

-- Roles: { id, track, tier(1..4), ru, en, coeff, minEdu(1..4), loadType(1=light,2=normal,3=heavy), threshold, defaultCraft }
local ROLES = {
  -- Manual & Trade Roles (fast entry without diplomas, heavier stamina cost, moderate pay ceiling)
  {1,  'farm',  1, 'Подёнщик на ферме',     'Farm day-laborer',  0.55, 1, 3,  0,  8},
  {2,  'work',  1, 'Дворник службы',        'Municipal janitor', 0.60, 1, 2,  0, 10},
  {3,  'work',  1, 'Ученик мастерской',     'Workshop apprentice',0.58, 1, 2,  0,  3},
  {4,  'trade', 1, 'Подсобник лавки',       'Shop helper',       0.65, 1, 2, 15,  9},
  {5,  'work',  2, 'Мастер участка',        'Workshop artisan',  0.98, 1, 3, 25,  3},
  {6,  'trade', 2, 'Старший продавец',    'Senior shop clerk', 0.92, 2, 1, 25,  9},
  {7,  'work',  3, 'Бригадир смены',        'Shift foreman',     1.22, 2, 2, 48,  3},
  -- Technical & Engineering (College / University)
  {8,  'eng',   2, 'Техник производства',   'Plant technician',  1.35, 3, 2, 45,  6},
  {9,  'eng',   3, 'Главный инженер цеха',  'Chief engineer',    1.95, 4, 1, 70,  6},
  -- Intellectual / White-Collar Professions (Require Education 2..4! Light stamina, high prestige & high income!)
  {10, 'fin',   2, 'Счетовод конторы',      'Junior bookkeeper', 1.20, 2, 1, 28, 11},
  {11, 'fin',   3, 'Бухгалтер предприятия', 'Senior accountant', 1.75, 3, 1, 52, 11},
  {12, 'fin',   4, 'Главный экономист',     'Chief economist',   2.55, 4, 1, 76, 11},
  {13, 'med',   2, 'Фельдшер приёмного',    'Clinic paramedic',  1.45, 3, 2, 42, 12},
  {14, 'med',   3, 'Лечащий врач',          'Attending doctor',  2.35, 4, 1, 68, 12},
  {15, 'med',   4, 'Главврач больницы',     'Chief physician',   3.10, 4, 1, 86, 12},
  {16, 'edu',   2, 'Школьный учитель',      'School teacher',    1.38, 3, 1, 40, 13},
  {17, 'edu',   4, 'Профессор кафедры',     'University professor',2.60,4, 1, 78, 13},
  {18, 'law',   3, 'Помощник адвоката',     'Legal counsel',     1.65, 3, 1, 50, 14},
  {19, 'law',   4, 'Городской прокурор',    'City prosecutor',   2.75, 4, 1, 80, 14},
  {20, 'press', 2, 'Репортёр газеты',       'Newspaper reporter',1.25, 2, 1, 30, 15},
  -- Civil Service & Politics Ladder (leads to Mayor candidacy!)
  {21, 'gov',   1, 'Служащий городской управы','Town hall clerk',  1.12, 2, 1, 22, 16},
  {22, 'gov',   2, 'Помощник чиновника',    'Official aide',     1.50, 3, 1, 44, 16},
  {23, 'gov',   3, 'Помощник мэра города',  'Deputy mayor aide', 2.05, 3, 1, 62, 16},
  {24, 'gov',   4, 'Глава гор. департамента','Department head',  2.65, 4, 1, 80, 16},
  -- Trades of the age: electricity, water, motors, kitchens, building sites, radio and computers
  {25, 'trd', 1, 'Ученик электрика', "Electrician's helper", 0.68, 1, 2, 5, 17},
  {26, 'trd', 2, 'Электрик', 'Electrician', 1.14, 2, 2, 28, 17},
  {27, 'trd', 3, 'Инженер-энергетик', 'Power engineer', 1.85, 4, 1, 66, 17},
  {28, 'trd', 1, 'Подручный сантехника', "Plumber's mate", 0.65, 1, 3, 0, 18},
  {29, 'trd', 2, 'Сантехник', 'Plumber', 1.10, 1, 2, 26, 18},
  {30, 'trd', 3, 'Мастер водоканала', 'Waterworks foreman', 1.50, 2, 2, 52, 18},
  {31, 'trd', 1, 'Извозчик', 'Cab driver', 0.72, 1, 2, 8, 19},
  {32, 'trd', 2, 'Водитель грузовика', 'Lorry driver', 1.08, 1, 2, 26, 19},
  {33, 'trd', 2, 'Водитель автобуса', 'Bus driver', 1.02, 2, 1, 28, 19},
  {34, 'trd', 2, 'Автомеханик', 'Car mechanic', 1.15, 2, 2, 30, 6},
  {35, 'trd', 2, 'Помощник машиниста', 'Fireman on a locomotive', 1.12, 2, 3, 28, 6},
  {36, 'trd', 3, 'Машинист поезда', 'Engine driver', 1.60, 2, 2, 55, 6},
  {37, 'trd', 1, 'Пекарь', 'Baker', 0.68, 1, 2, 5, 20},
  {38, 'trd', 2, 'Повар', 'Cook', 1.00, 1, 2, 26, 20},
  {39, 'trd', 3, 'Шеф-повар', 'Head cook', 1.48, 2, 2, 56, 20},
  {40, 'trd', 1, 'Рабочий на стройке', 'Building labourer', 0.70, 1, 3, 0, 21},
  {41, 'trd', 2, 'Каменщик', 'Bricklayer', 1.08, 1, 3, 26, 21},
  {42, 'trd', 3, 'Прораб', 'Site manager', 1.52, 3, 1, 52, 21},
  {43, 'trd', 2, 'Крановщик', 'Crane operator', 1.28, 2, 1, 36, 21},
  {44, 'trd', 2, 'Сварщик', 'Welder', 1.26, 2, 3, 34, 3},
  {45, 'trd', 1, 'Телефонист на станции', 'Telephone operator', 0.76, 2, 1, 12, 17},
  {46, 'trd', 2, 'Радиомастер', 'Radio repairer', 1.16, 3, 1, 34, 17},
  {47, 'trd', 2, 'Телемастер', 'TV repairer', 1.22, 3, 1, 36, 17},
  {48, 'trd', 2, 'Киномеханик', 'Projectionist', 0.96, 2, 1, 24, 23},
  {49, 'trd', 2, 'Фотограф', 'Photographer', 1.02, 2, 1, 28, 23},
  {50, 'trd', 1, 'Парикмахер', 'Barber', 0.74, 1, 2, 8, 10},
  {51, 'trd', 1, 'Почтальон', 'Postman', 0.70, 2, 2, 5, 10},
  {52, 'trd', 2, 'Пожарный', 'Firefighter', 1.04, 1, 3, 25, 10},
  {53, 'trd', 2, 'Постовой', 'Constable', 1.10, 1, 2, 24, 24},
  {54, 'trd', 1, 'Санитар', 'Orderly', 0.66, 1, 2, 0, 12},
  {55, 'trd', 2, 'Медицинская сестра, медбрат', 'Nurse', 1.06, 3, 2, 26, 12},
  {56, 'trd', 2, 'Аптекарь', 'Pharmacist', 1.32, 3, 1, 40, 12},
  {57, 'trd', 1, 'Секретарь-машинист', 'Typist', 0.82, 2, 1, 14, 11},
  {58, 'trd', 2, 'Программист', 'Programmer', 1.72, 3, 1, 44, 22},
  {59, 'trd', 2, 'Системный администратор', 'System administrator', 1.46, 3, 1, 38, 22},
  {60, 'trd', 3, 'Пилот', 'Pilot', 2.30, 3, 1, 64, 6},
  {61, 'trd', 2, 'Шахтёр', 'Miner', 1.22, 1, 3, 22, 21},
  {62, 'trd', 1, 'Рыбак артели', 'Fisherman', 0.72, 1, 3, 0, 8},
  {63, 'trd', 1, 'Лесоруб', 'Lumberjack', 0.72, 1, 3, 0, 4},
  {64, 'trd', 3, 'Архитектор', 'Architect', 2.00, 4, 1, 66, 21},
  {65, 'trd', 1, 'Библиотекарь', 'Librarian', 0.80, 2, 1, 12, 13},
  {66, 'trd', 1, 'Охранник', 'Security guard', 0.82, 1, 2, 8, 24},
  {67, 'trd', 3, 'Следователь', 'Detective', 1.72, 3, 1, 54, 24},
  {68, 'trd', 2, 'Инструктор по стрельбе', 'Shooting instructor', 1.24, 1, 1, 36, 24},
  -- People who run the shop floor and travel for the plant
  {69, 'trade', 2, 'Снабженец', 'Buyer for the plant', 1.20, 2, 1, 24, 9},
  {70, 'mgr', 3, 'Начальник цеха', 'Workshop manager', 1.78, 3, 1, 54, 6},
  {71, 'mgr', 4, 'Управляющий производством', 'Production manager', 2.55, 4, 1, 78, 6},
  -- More trades: the stage, the sea, the earth and people on the road
  {72, 'trd', 2, 'Музыкант оркестра', 'Orchestra musician', 1.05, 1, 1, 26, 25},
  {73, 'trd', 1, 'Тапёр в кинотеатре', 'Cinema pianist', 0.82, 1, 1, 6, 25},
  {74, 'trd', 2, 'Артист театра', 'Actor', 1.10, 2, 1, 34, 25},
  {75, 'trd', 3, 'Дирижёр', 'Conductor', 1.90, 4, 1, 64, 25},
  {76, 'trd', 1, 'Матрос', 'Sailor', 0.84, 1, 3, 0, 26},
  {77, 'trd', 3, 'Штурман', 'Navigator', 1.75, 3, 1, 56, 26},
  {78, 'trd', 1, 'Рабочий у геологов', 'Survey labourer', 0.88, 1, 3, 0, 26},
  {79, 'trd', 3, 'Геолог', 'Geologist', 1.78, 3, 2, 54, 26},
  {80, 'trd', 1, 'Экскурсовод', 'Tour guide', 0.86, 2, 1, 14, 13},
  {81, 'trd', 1, 'Проводник поезда', 'Train attendant', 0.86, 1, 2, 6, 10},
  {82, 'trd', 2, 'Ветеринар', 'Vet', 1.30, 3, 2, 36, 12},
  {83, 'trd', 3, 'Агроном', 'Agronomist', 1.50, 3, 1, 48, 8},
  {84, 'trd', 1, 'Портье гостиницы', 'Hotel porter', 0.80, 1, 1, 8, 9},
  {85, 'trd', 2, 'Таксист', 'Taxi driver', 1.00, 1, 1, 22, 19},
  {86, 'trd', 2, 'Тренер', 'Sports coach', 1.10, 2, 2, 30, 24},
  {87, 'trd', 2, 'Переводчик', 'Translator', 1.38, 3, 1, 44, 13},
  {88, 'trd', 1, 'Сапожник', 'Cobbler', 0.74, 1, 2, 4, 1},
  {89, 'trd', 2, 'Портной на заказ', 'Tailor', 1.08, 1, 1, 28, 2},
  {90, 'trd', 1, 'Наборщик типографии', 'Typesetter', 0.90, 2, 2, 12, 15},
  {91, 'trd', 2, 'Диктор радио', 'Radio announcer', 1.42, 2, 1, 46, 25},
  {92, 'trd', 1, 'Смотритель маяка', 'Lighthouse keeper', 0.90, 1, 1, 10, 26},
  {93, 'trd', 2, 'Краснодеревщик', 'Cabinetmaker', 1.12, 1, 2, 28, 4},
  {94, 'trd', 1, 'Гончар', 'Potter', 0.72, 1, 2, 2, 5},
  {95, 'trd', 3, 'Археолог', 'Archaeologist', 1.55, 4, 2, 58, 26},
  -- Offices, kitchens and the exchange
  {96, 'trd', 2, 'Биржевой маклер', 'Stockbroker', 1.60, 3, 1, 46, 11},
  {97, 'trd', 3, 'Аналитик рынка', 'Market analyst', 2.05, 4, 1, 62, 11},
  {98, 'trd', 1, 'Кассир банка', 'Bank teller', 0.88, 2, 1, 14, 11},
  {99, 'trd', 2, 'Страховой агент', 'Insurance agent', 1.12, 2, 1, 26, 9},
  {100, 'trd', 2, 'Агент по недвижимости', 'Estate agent', 1.25, 2, 1, 30, 9},
  {101, 'trd', 2, 'Рекламный агент', 'Advertising agent', 1.30, 2, 1, 34, 15},
  {102, 'trd', 2, 'Художник-оформитель', 'Designer', 1.28, 2, 1, 34, 23},
  {103, 'trd', 2, 'Кадровик', 'Personnel officer', 1.18, 3, 1, 32, 11},
  {104, 'trd', 3, 'Аудитор', 'Auditor', 1.95, 4, 1, 60, 11},
  {105, 'trd', 4, 'Директор компании', 'Company director', 3.10, 4, 1, 80, 11},
  {106, 'trd', 1, 'Официант', 'Waiter', 0.74, 1, 2, 4, 9},
  {107, 'trd', 1, 'Бариста', 'Barista', 0.84, 1, 1, 10, 20},
  {108, 'trd', 2, 'Кондитер', 'Confectioner', 1.10, 1, 1, 28, 20},
  {109, 'trd', 3, 'Шеф-повар', 'Head chef', 1.85, 2, 2, 60, 20},
  {110, 'trd', 1, 'Курьер', 'Courier', 0.80, 1, 2, 0, 19},
  {111, 'trd', 2, 'Логист', 'Dispatcher', 1.34, 3, 1, 36, 19},
  {112, 'trd', 1, 'Оператор на телефоне', 'Call centre operator', 0.86, 2, 1, 8, 9},
  {113, 'trd', 3, 'Разработчик приложений', 'App developer', 2.20, 3, 1, 60, 22},
  -- the court and the army
  {114, 'law', 3, 'Адвокат', 'Barrister', 2.15, 4, 1, 60, 14},
  {115, 'law', 4, 'Судья', 'Judge', 2.95, 4, 1, 82, 14},
  {116, 'mil', 1, 'Рядовой', 'Private', 0.78, 1, 3, 0, 24},
  {117, 'mil', 2, 'Сержант', 'Sergeant', 1.15, 1, 2, 28, 24},
  {118, 'mil', 2, 'Лейтенант', 'Lieutenant', 1.50, 2, 2, 42, 24},
  {119, 'mil', 3, 'Полковник', 'Colonel', 2.25, 3, 1, 60, 24},
  {120, 'mil', 4, 'Генерал', 'General', 3.30, 3, 1, 78, 24},
}

-- role, first year, last year, smallest town class, employer, list (1 hands, 2 desk), what the town must have
local TRADES = {
  {72, 0, 2100, 2, {'Городской оркестр','Town orchestra'}, 2}, {73, 1908, 1931, 2, {'Кинотеатр','Cinema'}, 2}, {74, 0, 2100, 3, {'Городской театр','Town theatre'}, 2}, {75, 0, 2100, 3, {'Городской театр','Town theatre'}, 2},
  {76, 0, 2100, 1, {'Пароходство','Shipping company'}, 1, 'water'}, {77, 0, 2100, 2, {'Пароходство','Shipping company'}, 1, 'water'}, {78, 1830, 2100, 1, {'Геологическая партия','Survey party'}, 1, 'ore'}, {79, 1830, 2100, 1, {'Геологическая партия','Survey party'}, 2, 'ore'},
  {80, 1860, 2100, 3, {'Экскурсионное бюро','Tour bureau'}, 2}, {81, 1840, 2100, 1, {'Железная дорога','Railway'}, 1, 'station'}, {82, 1850, 2100, 1, {'Ветеринарный пункт','Vet station'}, 2, 'farm'}, {83, 1880, 2100, 1, {'Опытное поле','Trial farm'}, 2, 'farm'},
  {84, 0, 2100, 2, {'Гостиница «Приют»','The Shelter Hotel'}, 1}, {85, 1907, 2100, 2, {'Таксомоторный парк','Taxi depot'}, 1}, {86, 1900, 2100, 2, {'Спортивный клуб','Sports club'}, 1}, {87, 0, 2100, 3, {'Бюро переводов','Translation bureau'}, 2},
  {88, 0, 2100, 1, {'Сапожная будка','Cobbler\'s booth'}, 1}, {89, 0, 2100, 2, {'Ателье','Tailor shop'}, 1}, {90, 0, 1985, 2, {'Типография','Printing house'}, 1}, {91, 1924, 2100, 2, {'Радиостанция','Radio station'}, 2},
  {92, 0, 1990, 1, {'Маяк','Lighthouse'}, 1, 'water'}, {93, 0, 2100, 2, {'Мебельная мастерская','Furniture workshop'}, 1}, {94, 0, 2100, 1, {'Гончарный двор','Pottery yard'}, 1}, {95, 1870, 2100, 2, {'Музей древностей','Museum of antiquities'}, 2, 'ore'},
  {96, 1860, 2100, 3, {'Биржевая контора','Brokerage'}, 2}, {97, 1925, 2100, 3, {'Биржевая контора','Brokerage'}, 2}, {98, 1840, 2100, 2, {'Банк','Bank'}, 2}, {99, 1870, 2100, 2, {'Страховое общество','Insurance society'}, 2},
  {100, 1890, 2100, 2, {'Бюро недвижимости','Estate bureau'}, 2}, {101, 1905, 2100, 3, {'Рекламное бюро','Advertising bureau'}, 2}, {102, 1920, 2100, 3, {'Студия оформления','Design studio'}, 2}, {103, 1930, 2100, 2, {'Бизнес-центр','Business centre'}, 2},
  {104, 1900, 2100, 3, {'Аудиторская палата','Audit chamber'}, 2}, {105, 1900, 2100, 3, {'Акционерное общество','Joint-stock company'}, 2}, {106, 0, 2100, 2, {'Ресторан «Центральный»','Central Restaurant'}, 1}, {107, 1985, 2100, 2, {'Кофейня','Coffee house'}, 1},
  {108, 0, 2100, 2, {'Кондитерская','Confectionery'}, 1}, {109, 1880, 2100, 3, {'Ресторан «Центральный»','Central Restaurant'}, 1}, {110, 1890, 2100, 2, {'Служба доставки','Delivery service'}, 1}, {111, 1950, 2100, 2, {'Транспортная контора','Freight office'}, 2},
  {112, 1988, 2100, 2, {'Телефонный центр','Call centre'}, 2}, {113, 2008, 2100, 3, {'Студия приложений','App studio'}, 2},
  {114, 0, 2100, 2, {'Коллегия адвокатов','Bar association'}, 2}, {115, 0, 2100, 2, {'Городской суд','Town court'}, 2},
  {116, 0, 2100, 1, {'Гарнизон','Garrison'}, 1}, {117, 0, 2100, 1, {'Гарнизон','Garrison'}, 1}, {118, 0, 2100, 2, {'Гарнизон','Garrison'}, 2}, {119, 0, 2100, 2, {'Штаб округа','District staff'}, 2}, {120, 0, 2100, 3, {'Штаб округа','District staff'}, 2},
  {69, 0, 2100, 1, {'Завод города','Town plant'}, 2, 'plant'}, {70, 0, 2100, 1, {'Завод города','Town plant'}, 2, 'plant'}, {71, 0, 2100, 2, {'Завод города','Town plant'}, 2, 'plant'},
  {25, 1892, 2100, 2, {'Городские электросети','Town electric grid'}, 1}, {26, 1892, 2100, 1, {'Городские электросети','Town electric grid'}, 1}, {27, 1905, 2100, 2, {'Электростанция','Power station'}, 2},
  {28, 1880, 2100, 2, {'Водоканал','Waterworks'}, 1}, {29, 1880, 2100, 1, {'Водоканал','Waterworks'}, 1}, {30, 1890, 2100, 2, {'Водоканал','Waterworks'}, 1},
  {31, 0, 1938, 1, {'Извозный двор','Livery yard'}, 1}, {32, 1912, 2100, 1, {'Автохозяйство','Haulage depot'}, 1}, {33, 1914, 2100, 2, {'Автобусный парк','Bus depot'}, 1}, {34, 1912, 2100, 1, {'Гараж и мастерская','Garage'}, 1},
  {35, 1840, 1975, 1, {'Железная дорога','Railway'}, 1, 'station'}, {36, 1840, 2100, 1, {'Железная дорога','Railway'}, 1, 'station'},
  {37, 0, 2100, 1, {'Булочная','Bakery'}, 1}, {38, 0, 2100, 1, {'Столовая','Canteen'}, 1}, {39, 0, 2100, 3, {'Ресторан «Центральный»','Central Restaurant'}, 1},
  {40, 0, 2100, 1, {'Строительная артель','Building crew'}, 1}, {41, 0, 2100, 1, {'Строительная артель','Building crew'}, 1}, {42, 0, 2100, 2, {'Строительный трест','Building trust'}, 2}, {43, 1950, 2100, 3, {'Строительный трест','Building trust'}, 1}, {64, 0, 2100, 3, {'Проектное бюро','Design office'}, 2},
  {44, 1920, 2100, 2, {'Мастерские','Workshops'}, 1}, {45, 1895, 1985, 2, {'Телефонная станция','Telephone exchange'}, 2}, {46, 1926, 1990, 1, {'Радиомастерская','Radio workshop'}, 2}, {47, 1956, 2100, 2, {'Телеателье','TV workshop'}, 2},
  {48, 1908, 2100, 2, {'Кинотеатр','Cinema'}, 1}, {49, 1865, 2100, 2, {'Фотоателье','Photo studio'}, 2}, {50, 0, 2100, 1, {'Парикмахерская','Barbershop'}, 1}, {51, 1800, 2100, 1, {'Почта','Post office'}, 1, 10},
  {52, 1850, 2100, 2, {'Пожарная часть','Fire station'}, 1, 11}, {53, 1850, 2100, 1, {'Участок полиции','Police station'}, 2, 4}, {54, 0, 2100, 1, {'Больница','Hospital'}, 1, 3}, {55, 1860, 2100, 1, {'Больница','Hospital'}, 2, 3}, {56, 0, 2100, 2, {'Аптека','Pharmacy'}, 2},
  {57, 1890, 2100, 2, {'Контора','Office'}, 2}, {58, 1965, 2100, 3, {'Вычислительный центр','Computing centre'}, 2}, {59, 1992, 2100, 2, {'Узел связи','Network office'}, 2}, {60, 1925, 2100, 2, {'Аэродром','Airfield'}, 2, 'air'},
  {61, 0, 2100, 1, {'Шахта','Mine'}, 1, 'ore'}, {62, 0, 2100, 1, {'Рыбацкая артель','Fishing crew'}, 1, 'water'}, {63, 0, 2100, 1, {'Леспромхоз','Timber company'}, 1, 'wood'}, {65, 0, 2100, 2, {'Библиотека','Library'}, 2},
  {66, 0, 2100, 1, {'Склады','Warehouses'}, 1}, {67, 1870, 2100, 2, {'Управление полиции','Police department'}, 2, 4}, {68, 1900, 2100, 2, {'Военное училище','Military school'}, 2},
}
local function tradeFits(t, need)
  if not need then return true end
  if need == 'plant' then return (t.now or 0) > 0 end
  if type(need) == 'number' then return t.services and t.services[need] and t.services[need].open > 0 end
  if need == 'station' then return t.station end
  if need == 'air' then return t.air end
  for _, c in ipairs(t.cells) do
    if need == 'ore' and W.oreAt(c) or need == 'wood' and W.B(c) == 1 or need == 'farm' and (W.farmAt(c) or t.class == 1) then return true end
    for d = 1, 6 do
      local n = W.near(c, d)
      if n and (need == 'farm' and W.farmAt(n) or need == 'ore' and W.oreAt(n) or need == 'water' and W.W(n) ~= nil or need == 'wood' and W.B(n) == 1 and W.W(n) == nil) then return true end
    end
  end
  return false
end

local GOOD_CRAFT = {
  [1]=3,[2]=3,[3]=3,[4]=6,[5]=7,[6]=3,[7]=6,[8]=2,[9]=1,[10]=2,[11]=1,[12]=1,[13]=4,[14]=7,
  [15]=3,[16]=5,[17]=5,[18]=3,[19]=3,[20]=6,[21]=6,[22]=5,[23]=4,[24]=4,[25]=5,[26]=3,[27]=6,
  [28]=2,[29]=2,[30]=1,[31]=3,[32]=6,[33]=6,
}

local Jobs = {
  current = nil,       -- { cid, roleId, craftId, posTitle, employer, basePay, weeklyPay, hireDay, shiftsDone, weeksWorked, load, leaveUntil }
  pendingEvent = nil,
  lastEventDay = -30,
  lastEventIdx = 0,
  leaveCallback = nil, -- pending travel action blocked by active job!
  leaveDestName = '',
  tabMode = 1,
}

function Jobs.role(id) return ROLES[id] or ROLES[1] end
function Jobs.craftForCityPlant(t) return GOOD_CRAFT[t and t.items and t.items[1] or 1] or 3 end

-- High posts pay more, but not three times more
function Jobs.grade(k) return (k <= 1 and k or 1 + (k - 1) * 0.5) * 0.85 end
function Jobs.effectivePay(p, basePay, craftId)
  local bonusPct = Hero.craftWageBonusPct(p, craftId)
  return round(basePay * (1.0 + bonusPct / 100.0)), bonusPct
end

function Jobs.tierLabel(tier)
  if tier >= 4 then return L('Руководитель (4/4)','Executive (4/4)')
  elseif tier == 3 then return L('Старший специалист (3/4)','Senior (3/4)')
  elseif tier == 2 then return L('Специалист (2/4)','Specialist (2/4)')
  else return L('Новичок (1/4)','Entry (1/4)') end
end

-- Build real available vacancies in city `t` across Manual, Intellectual & Government sectors,
-- dynamically modulated by the settlement's economic state ('boom' / 'stable' / 'stagnant' / 'decline')!
function Jobs.listVacancies(cid, categoryFilter, rawAll)
  local t = W.Cities()[cid]
  if not t or t.ghost then return {} end
  local baseW = Civic.meanWeeklyWage(t)
  if not baseW then return {} end
  local p = V.person
  local ec = Civic.econState and Civic.econState(t) or { id = 'stable', mult = 1.0, ratio = 0.85 }
  local shortage = ((t.d and t.d.jobs > t.d.work) and 1.08 or 1.0) * (ec.mult or 1.0) * Civic.payLevel(t)
  local weekBucket = fl((V.elapsed or 0) / 7)
  local cand = {}
  -- Any job must feed its worker: cheap food, a dorm bed and fares plus 10%
  local dorm = V.Items and max(3, round((V.Items.weeklyRoomRent(t) or 6) * 0.65)) or 5
  local floorPay = math.ceil((18 * Civic.living(t) + dorm + (#t.cells > 2 and 5 or 0)) * 1.1)

  local function offer(roleId, empName, craftOverride, customTitle, cat)
    if categoryFilter and categoryFilter ~= cat then return end
    local r = ROLES[roleId]
    if r[3] > 1 and V.Days and V.Days.shut(cid) then return end
    local craftId = craftOverride or r[10]
    local rawPay = max(floorPay + (r[3] - 1) * 4, round(baseW * Jobs.grade(r[6]) * shortage))
    local wkPay, bPct = Jobs.effectivePay(p, rawPay, craftId)
    cand[#cand + 1] = {
      cid = cid, roleId = roleId, craftId = craftId, tier = r[3], cat = cat,
      title = customTitle or L(r[4], r[5]), employer = empName,
      basePay = rawPay, weeklyPay = wkPay, bonusPct = bPct,
      reqEdu = r[7], load = r[8], thresh = r[9]
    }
  end

  -- Category 1: Manual, Crafts & Trade
  if t.class == 1 or W.farmAt(t.cells[1]) then offer(1, L('Местное хозяйство','Local farm'), 8, nil, 1) end
  if W.B(t.cells[1]) == 3 or t.class >= 2 then
    offer(3, L('Кожевенная мастерская','Tannery & leather shop'), 1, L('Кожевник-скорняк','Tanner & leatherworker'), 1)
  end
  if t.services and t.services[18] and t.services[18].open > 0 then offer(2, L('Городская служба','Public works'), 10, nil, 1) end
  if t.business and t.business[19] and t.business[19].open > 0 then
    local _, sname = Civic.shopProfile(t, 1)
    offer(4, sname, 9, nil, 1)
    if t.class >= 2 then offer(6, sname, 9, nil, 1) end
  end
  if t.now > 0 then
    local cr = Jobs.craftForCityPlant(t)
    local pname = W.product(t, 1) .. ' №1'
    offer(3, pname, cr, Hero.craftName(cr) .. L(' (ученик)',' (apprentice)'), 1)
    offer(5, pname, cr, Hero.craftName(cr), 1)
    if t.now >= 2 then offer(7, pname, cr, nil, 1) end
  end

  -- Category 2: Educated / Intellectual Professions (Finance, Medicine, Education, Law, Engineering, Press)
  if t.class >= 2 or t.now > 0 then
    offer(10, L('Торговая контора','Trade office'), 11, nil, 2)
    offer(20, L('Редакция вестника','Town Gazette'), 15, nil, 2)
  end
  if t.now > 0 then
    local pname = W.product(t, 1) .. ' №1'
    offer(11, pname, 11, nil, 2)
    if t.now >= 2 then offer(8, pname, 6, nil, 2); offer(9, pname, 6, nil, 2) end
    if t.class >= 3 then offer(12, L('Городской банк','City Bank'), 11, nil, 2) end
  end
  if t.services and t.services[3] and t.services[3].open > 0 then
    offer(13, L('Городская больница','City Hospital'), 12, nil, 2)
    offer(14, L('Городская больница','City Hospital'), 12, nil, 2)
    if t.class >= 3 then offer(15, L('Городская больница','City Hospital'), 12, nil, 2) end
  end
  if t.services and t.services[1] and t.services[1].open > 0 then
    offer(16, L('Городская школа','Town School'), 13, nil, 2)
  end
  if t.services and t.services[2] and t.services[2].open > 0 then
    offer(17, L('Университет','University'), 13, nil, 2)
  end
  if t.class >= 2 then
    offer(18, L('Судебная палата','Court chamber'), 14, nil, 2)
    if t.class >= 3 then offer(19, L('Прокуратура города','Prosecutor office'), 14, nil, 2) end
  end

  -- Category 3: Civil Service & Politics (Town Hall -> Mayor's Assistant -> Department Head)
  offer(21, L('Ратуша и управа','Town Hall'), 16, nil, 3)
  if t.class >= 2 then
    offer(22, L('Аппарат управы','Municipal office'), 16, nil, 3)
    offer(23, L('Приёмная мэра','Mayor office'), 16, nil, 3)
  end
  if t.class >= 3 then
    offer(24, L('Магистрат города','City Magistrate'), 16, nil, 3)
  end

  -- Trades of the age: a part of them is hiring in any given month
  local month = fl((V.elapsed or 0) / 28)
  for k, q in ipairs(TRADES) do
    if V.year >= q[2] and V.year <= q[3] and t.class >= q[4] and tradeFits(t, q[7])
      and (rawAll or roll(cid * 29 + q[1], month + 61, 100) <= (t.class >= 3 and 50 or 42)) then
      offer(q[1], L(q[5][1], q[5][2]), nil, nil, q[6])
    end
  end

  if rawAll or ec.id == 'boom' then return cand end

  -- Filter vacancies by city economic health so depressed villages/towns truly lack jobs!
  local out = {}
  local pct = round((ec.ratio or 0.8) * 100)
  for idx, v in ipairs(cand) do
    local h = roll(cid * 43 + v.roleId * 7 + idx, weekBucket + 301, 100)
    if h <= pct then out[#out + 1] = v end
  end
  -- Active industrial cities keep at least 1 opening so major factories aren't completely locked
  if #out == 0 and #cand > 0 and (t.now or 0) > 0 then
    out[1] = cand[(weekBucket % #cand) + 1]
  end
  return out
end

-- Regional Newspaper Job Bulletin: suggests booming / hiring neighbor cities when local jobs are scarce or low-paid!
function Jobs.findRegionalLeads(fromCid, preferredCat)
  local leads = {}
  local hx, hy = W.xy(V.hero)
  for cid, c in ipairs(W.Cities()) do
    if cid ~= fromCid and not c.ghost then
      local ec = Civic.econState and Civic.econState(c) or { id = 'stable', tag = '' }
      if ec.id ~= 'decline' then
        local vacs = Jobs.listVacancies(cid, preferredCat, false)
        if #vacs == 0 then vacs = Jobs.listVacancies(cid, nil, false) end
        if #vacs > 0 then
          -- Highlight diverse signature openings per city (factory/clinic/university/office) instead of identical titles!
          local eligible = {}
          for _, v in ipairs(vacs) do
            if not V.person or (V.person.edu or 1) >= (v.reqEdu or 1) then eligible[#eligible + 1] = v end
          end
          local pool = #eligible > 0 and eligible or vacs
          table.sort(pool, function(a, b) return a.weeklyPay > b.weeklyPay end)
          local best = pool[((cid - 1) % min(3, #pool)) + 1]
          local cx, cy = W.xy(c.cells[1])
          local distKm = max(5, (math.abs(hx - cx) + math.abs(hy - cy)) * 5)
          local cost = W.routeCost(c.cells[1]) or (distKm * 3)
          local hasUni = (c.services and c.services[2] and c.services[2].open > 0) and true or false
          local tierBonus = ec.id == 'boom' and 220 or ec.id == 'stable' and 120 or 40
          leads[#leads + 1] = {
            cid = cid, city = c, hex = c.cells[1], distKm = distKm,
            econId = ec.id, econTag = ec.tag, count = #vacs,
            sample = best, hasUni = hasUni,
            score = tierBonus + best.weeklyPay - fl(cost * 0.8),
          }
        end
      end
    end
  end
  table.sort(leads, function(a, b) return a.score > b.score end)
  return leads
end

-- Check if employed hero qualifies for a direct promotion in current city!
function Jobs.findPromotion()
  local j = Jobs.current; local p = V.person
  if not j or not p or (j.weeksWorked or 0) < 2 then return nil end
  local all = Jobs.listVacancies(j.cid, nil, true)
  local best = nil
  for _, v in ipairs(all) do
    if v.craftId == j.craftId and (Jobs.role(v.roleId)[2] == 'mil') == (Jobs.role(j.roleId)[2] == 'mil') and (v.tier or 1) > (j.tier or 1) and v.weeklyPay > j.weeklyPay then
      local ok = Jobs.evaluate(p, v)
      if ok and (not best or v.weeklyPay > best.weeklyPay) then best = v end
    end
  end
  return best
end

function Jobs.evaluate(p, vac)
  if V.Politics and (V.Politics.mayorCid or 0) > 0 then
    return false, 0, L('Мэр не может работать по найму.', 'A mayor cannot hold another job.')
  end
  if V.EduLaw and (V.EduLaw.prisonDays or 0) > 0 then return false, 0, L('Вы под стражей.', 'You are in custody.') end
  if (p.health or 90) < App.cfg.healthHeavyLock and vac.load == 3 then
    return false, 0, L('Отказ: здоровье ниже 30 для тяжёлого труда', 'Refused: health < 30 for heavy labor')
  end
  if V.Maim then local bad = V.Maim.unfit(p, vac.roleId, vac.craftId, vac.load); if bad then return false, 0, L('Отказ: ', 'Refused: ') .. bad .. '.' end end
  if (p.mil or 0) >= vac.roleId and vac.roleId >= 116 then return true, 99, L('С возвращением в строй!', 'Welcome back to the ranks!') end
  if (p.edu or 1) < vac.reqEdu then
    local needTxt = vac.reqEdu == 4 and L('нужен диплом университета (4/4)', 'university degree (4/4) required')
      or vac.reqEdu == 3 and L('нужен колледж/училище (3/4)', 'college diploma (3/4) required')
      or L('нужен школьный аттестат (2/4)', 'school certificate (2/4) required')
    return false, 0, L('Отказ: ', 'Refused: ') .. needTxt
  end
  -- Senior posts want years behind the desk, not only marks: half of the years after 22 count too
  local need = vac.tier == 4 and 208 or vac.tier == 3 and vac.reqEdu >= 3 and 78 or vac.tier == 3 and 40 or 0
  local served = (p.weeksExp or 0) + max(0, Hero.age(p) - 22) * 26
  if served < need then
    return false, 0, L('Отказ: нужен стаж, ещё недель: ', 'Refused: more weeks of work needed: ') .. (need - served)
  end
  local craftLvl = Hero.craftLevel(p, vac.craftId or 3)
  local intBonus = Hero.brainy(vac.craftId) and ((p.stats and p.stats[4] or 5) * 2) or (vac.load or 1) >= 3 and (p.stats and p.stats[1] or 5) or (p.stats and p.stats[3] or 5)
  local sk = min(35, round(max(p.skills and p.skills.work or 5, craftLvl) * 0.5) + intBonus)
  local ex = min(25, (p.weeksExp or 0) * 3)
  local ed = min(15, ((p.edu or 1) - 1) * 5)
  local rc = (p.hasRec and 15 or 0)
  if p.vet and p.vet.w == 1 and (vac.craftId == 24 or vac.craftId == 16) then rc = rc + 8 end
  local ch = clamp((p.stats and p.stats[5] or 5) * 2 - 4, 0, 16) + clamp(fl(V.Odds.fame(vac.cid) / 10), -8, 6)
  local tie = roll(vac.cid * 31 + vac.roleId, (V.elapsed or 0) + 500, 8) - 4
  -- The state does not hire people fresh out of prison
  if Hero.trait(p, 'record') and (vac.craftId == 14 or vac.craftId == 16 or vac.craftId == 24 and vac.roleId ~= 66) and (V.elapsed or 0) - (V.Past and V.Past.freed or 0) < 1095 then
    return false, 0, L('Отказ: с судимостью сюда не берут три года.', 'Refused: no one with a record for three years.')
  end
  local public = vac.craftId == 9 or Hero.brainy(vac.craftId) -- work with people: looks and hearing matter to employers
  local suit = (public and V.Items and V.Items.hasItem(4)) and 6 or 0
  local bias = V.Goods and min(4, V.Goods.bonus('job')) or 0
  if public and (p.weeksExp or 0) < 26 then
    if Hero.trait(p, 'scar') then bias = bias - 5 end
    if Hero.trait(p, 'deaf') and not (V.Items and V.Items.hasItem(16)) then bias = bias - 6 end
    if Hero.trait(p, 'record') then bias = bias - 8 end
  elseif Hero.trait(p, 'record') and (p.weeksExp or 0) < 26 then bias = bias - 4 end
  local score = sk + ex + ed + rc + ch + tie + suit + bias
  if vac.thresh > 0 and score < vac.thresh then
    local tip = rc == 0 and L('Поможет рекомендация', 'A recommendation helps') or ex < 12 and L('Нужен стаж', 'Get more tenure') or L('Нужен навык', 'Get more skill')
    if public and suit == 0 then tip = tip .. L(' или деловой костюм', ' or a formal suit') end
    return false, score, L('Не взяли: ', 'Refused: ') .. score .. L(' баллов из ', ' points of ') .. vac.thresh .. '. ' .. tip .. '.'
  end
  return true, score, L('Принят на должность!', 'Hired!')
end

-- A grown person seldom begins a story without a place: the better known trade first, some months already served
function Jobs.begin(p, cid, odds)
  if V.noJob or Jobs.current or V.rollHero(100) > odds then return false end
  local best, top
  for _, vac in ipairs(Jobs.listVacancies(cid, nil, true)) do
    if vac.tier <= 3 and Jobs.evaluate(p, vac) then
      local n = Hero.craftLevel(p, vac.craftId or 3) * 2 + (p.lastCraft == vac.craftId and 30 or 0) + vac.tier * 4 + V.rollHero(22) - (p.familyTier == 3 and (p.edu or 1) >= 2 and (vac.load or 1) >= 2 and 45 or 0)
      if not top or n > top then best, top = vac, n end
    end
  end
  if not best then return false end
  local n = 4 + V.rollHero(clamp((Hero.age(p) - 17) * 12, 6, 180))
  Jobs.current = { cid = best.cid, roleId = best.roleId, craftId = best.craftId or 3, posTitle = best.title, tier = best.tier or 1, employer = best.employer, basePay = best.basePay or best.weeklyPay,
    weeklyPay = best.weeklyPay, hireDay = (V.elapsed or 0) - n * 7, shiftsDone = 0, weeksWorked = n, load = best.load, leaveUntil = 0, idle = 0, raises = 0 }
  p.job, p.jobTitle = best.roleId, best.title .. ' · ' .. best.employer
  if n >= 26 then p.hasRec = true end
  Know.record(cid, 'jobs', best.title .. ' $' .. best.weeklyPay .. L('/нед','/wk'), best.employer, true)
  V.log(L('Работа','Job'), L('Ваше место: ', 'Your post: ') .. best.title .. ' (' .. best.employer .. ', $' .. best.weeklyPay .. L('/нед).', '/wk).'))
  return true
end

function Jobs.apply(vac)
  local p = V.person
  local ok, _, msg = Jobs.evaluate(p, vac)
  if not ok then return false, msg end
  return App.tx(function()
    local shiftDay = Jobs.current and Jobs.current.lastShiftDay
    if Jobs.current then Jobs.quit(Jobs.current.cid == vac.cid and Jobs.current.employer == vac.employer) end
    Jobs.current = { lastShiftDay = shiftDay,
      cid = vac.cid, roleId = vac.roleId, craftId = vac.craftId or 3,
      posTitle = vac.title, tier = vac.tier or 1,
      employer = vac.employer, basePay = vac.basePay or vac.weeklyPay,
      weeklyPay = vac.weeklyPay, hireDay = V.elapsed or 0,
      shiftsDone = 0, weeksWorked = 0, load = vac.load, leaveUntil = 0, idle = 0, raises = 0,
    }
    p.job = vac.roleId
    p.jobTitle = vac.title .. ' · ' .. vac.employer
    Know.record(vac.cid, 'jobs', vac.title .. ' $' .. vac.weeklyPay .. L('/нед','/wk'), vac.employer, true)
    V.lastMsg = L('Вы приняты: ','Hired as: ') .. vac.title .. ' ($' .. vac.weeklyPay .. L('/нед)','/wk)')
    if V.log then V.log(L('Работа','Job'), L('Устроился на должность: ' .. vac.title .. ' (' .. vac.employer .. ', $' .. vac.weeklyPay .. '/нед).', 'Hired as ' .. vac.title)) end
    return true
  end), msg
end

function Jobs.quit(sameFirm)
  local j = Jobs.current; local p = V.person
  if not j or not p then return 0 end
  if not sameFirm and V.EduLaw and V.EduLaw.onJobQuit then V.EduLaw.onJobQuit() end
  local earned = round(j.weeklyPay * min(5, j.shiftsDone or 0) / 5)
  p.cash = p.cash + earned
  Jobs.current = nil
  p.job = nil; p.jobTitle = nil
  Jobs.pendingEvent = nil
  V.dirty = true
  return earned
end

-- ============================================================================
-- INTERCITY TRAVEL GUARD WHEN EMPLOYED ("Почему дворник может молча уехать?")
-- ============================================================================
function Jobs.guardLeaveTown(destHex, proceedFn)
  local j = Jobs.current
  local destCid = destHex and W.S(destHex) or nil
  if not j or destCid == j.cid or (V.elapsed or 0) < (j.leaveUntil or 0) then
    return proceedFn()
  end
  Jobs.leaveCallback = proceedFn
  Jobs.leaveDestName = W.shortPlace(destHex)
  V.err = nil
  V.screen = 'job_leave'
  return false
end

local function drawJobLeavePrompt()
  local j = Jobs.current; local p = V.person
  if not j or not Jobs.leaveCallback then V.screen = 'map'; return end
  local earnedNow = round(j.weeklyPay * min(5, j.shiftsDone or 0) / 5)
  V.header(L('Работа держит в городе!', 'Active Job in Town!'))
  V.card(8, 72, 464, 128)
  V.bold(16, 82, (j.posTitle or L('Сотрудник','Employee')) .. ' (' .. j.employer .. ')', 444, 19)
  V.wrap(L('Вы числитесь на работе в этом городе ($' .. j.weeklyPay .. '/нед). Нельзя просто бросить смены и уехать в ' .. Jobs.leaveDestName .. ' без решения:',
           'You are employed in this town ($' .. j.weeklyPay .. '/wk). Choose how to handle your job before leaving for ' .. Jobs.leaveDestName .. ':'), 114, 444, 21)

  V.btn(8, 224, 464, 68, L('Уволиться, получить расчёт (+$' .. earnedNow .. ') и ехать', 'Resign, collect earned pay (+$' .. earnedNow .. ') & depart'), function()
    local cb = Jobs.leaveCallback; Jobs.leaveCallback = nil
    V.screen = 'map'
    App.tx(function() Jobs.quit() end)
    cb()
  end)

  local canLeave7 = (j.weeksWorked or 0) >= 1 or (j.tier or 1) >= 2 or p.hasRec
  V.btn(8, 304, 464, 68, canLeave7 and L('Взять отпуск без оплаты на 7 дней и ехать', 'Take 7-day unpaid leave & depart')
                                   or L('Отпуск — после первой полной недели', 'Leave opens after one full week'), function()
    if not canLeave7 then V.err = L('Отработайте хотя бы 1 неделю для отпуска','Work at least 1 week first'); return end
    local cb = Jobs.leaveCallback; Jobs.leaveCallback = nil
    V.screen = 'map'
    App.tx(function() j.leaveUntil = (V.elapsed or 0) + 7 end)
    cb()
  end)

  V.btn(8, 384, 464, 64, L('Остаться в городе (отменить поездку)', 'Stay in town (cancel trip)'), function()
    Jobs.leaveCallback = nil; V.screen = 'place'
  end)
end

-- Execute 1 work shift (8h) + level up specific craft/profession + check Wednesday choice
function Jobs.workShift(tempo)
  local j = Jobs.current; local p = V.person
  if not j or not p then return 0, false end
  if j.lastShiftDay == V.elapsed then return 0, nil end -- one shift a day, also after a reload
  if V.Trip and V.Trip.away() and not V.Trip.cur.f then return V.Trip.shift(), nil end
  if (V.elapsed or 0) < (j.leaveUntil or 0) and W.S(V.hero) ~= j.cid then
    return 0, nil -- On approved unpaid leave!
  end
  local t = W.Cities()[j.cid]
  if not t or t.ghost or W.S(V.hero) ~= j.cid then
    Jobs.quit()
    return 0, L('Уволен за неявку (вы не вернулись в город работы)', 'Dismissed for absence (left employer town)')
  end
  j.lastShiftDay = V.elapsed
  if ((p.chronic or 0) > 0 or Hero.trait(p, 'lungs')) and j.load == 3 and V.rollHero(100) <= 10 then
    p.illness = max(p.illness or 0, 1)
    return 0, L('Приступ кашля от пыли в цехе — смена прервана!', 'Dust triggered a coughing fit — shift interrupted!')
  end
  local ePerHour = (j.load == 1 and 3 or j.load == 2 and 5 or 7) + (tempo == 'hard' and 2 or 0)
  local totalE = ePerHour * 8 - (V.Items and V.Items.shiftRelief and V.Items.shiftRelief(j) or 0)
  if Hero.trait(p, 'lame') and j.load >= 2 then totalE = totalE + 6 end
  if p.energy - totalE < App.cfg.energyStop then
    return 0, L('Сильное истощение — смена остановлена для отдыха!', 'Exhausted — shift stopped for rest!')
  end
  p.energy = max(0, p.energy - totalE)
  p.stress = clamp((p.stress or 0) + (tempo == 'hard' and 12 or 6) + ((j.tier or 1) >= 3 and 2 or 0), 0, 100)
  local gainMult = (p.stress or 0) >= App.cfg.burnoutStress and 0.5 or (tempo == 'mentor' and 1.5 or 1.0)
  local craft = j.craftId or 3
  local tool = V.Items and ((craft <= 7 and V.Items.hasItem(5)) or (craft == 6 and V.Items.hasItem(6))) and 1 or 0
  -- The higher the skill, the slower it grows
  local lvl = Hero.craftLevel(p, craft)
  local gain = max(1, round(2 * gainMult)) + tool
  if lvl >= 40 and V.rollHero(100) > (lvl >= 70 and 30 or 55) then gain = 0 end
  Hero.gainCraft(p, craft, gain)
  j.weeklyPay = Jobs.effectivePay(p, j.basePay or j.weeklyPay, j.craftId or 3)
  j.shiftsDone = (j.shiftsDone or 0) + 1
  -- Working in Journalism (15) or Town Hall/Politics (16) builds public fame in town!
  if (j.craftId == 15 or j.craftId == 16) and V.Politics and V.Politics.addFame then
    V.Politics.addFame(j.cid, j.roleId == 23 and 2 or 1)
  end
  V.hour = min(22, (V.hour or 8) + 8)

  -- Varied workplace situations with a 21-day cooldown (no repetitive every-Wednesday spam!)
  local nowEl = V.elapsed or 0
  if V.weekday() == 3 and not Jobs.pendingEvent and (nowEl - (Jobs.lastEventDay or -30)) >= 20 and V.rollHero(100) <= 40 then
    Jobs.lastEventDay = nowEl
    local extraPay = max(5, round(j.weeklyPay * 0.16))
    local halfPay = max(2, round(extraPay * 0.5))
    local pick = (((Jobs.lastEventIdx or 1) - 1 + V.rollHero(8)) % 9) + 1
    Jobs.lastEventIdx = pick

    if pick == 1 then
      Jobs.pendingEvent = {
        title = L('Срочный заказ на участке', 'Urgent Order on Shift'),
        desc = L('Поступил горящий заказ (' .. j.employer .. '). Начальник предлагает двойную оплату за вечер (+$' .. extraPay .. '), но полная задержка сорвёт вечерние занятия.',
                 'A rush order arrived. Boss offers +$' .. extraPay .. ' for evening overtime, which conflicts with evening study.'),
        opts = {
          { L('Взять подработку (+$' .. extraPay .. ', -' .. (ePerHour * 2) .. ' сил, +7 напр.)', 'Work late (+$' .. extraPay .. ', +7 stress)'), function()
            App.tx(function()
              p.cash = p.cash + extraPay; p.energy = max(0, p.energy - ePerHour * 2); V.hour = 20
              p.stress = clamp((p.stress or 0) + 7, 0, 100); p.hasRec = true; Jobs.pendingEvent = nil
            end)
          end },
          { L('Помочь 1 час (+$' .. halfPay .. ', успеть на учёбу)', 'Help 1h (+$' .. halfPay .. ', keep evening)'), function()
            App.tx(function()
              p.cash = p.cash + halfPay; p.energy = max(0, p.energy - ePerHour)
              p.stress = clamp((p.stress or 0) + 3, 0, 100); Jobs.pendingEvent = nil
            end)
          end },
          { L('Отказаться и уйти вовремя', 'Decline & leave on time'), function()
            App.tx(function() Jobs.pendingEvent = nil end)
          end },
        }
      }
    elseif pick == 2 then
      Jobs.pendingEvent = {
        title = L('Обучение стажёра', 'Mentoring a Newcomer'),
        desc = L('В ' .. j.employer .. ' прислали неопытного новичка. Если взяться его обучать — потеряете темп, но заработаете авторитет и рост мастерства.',
                 'A green rookie joined your unit. Coaching them takes patience, but earns respect and skill mastery.'),
        opts = {
          { L('Взять шефство (+4 к навыку, рекомендация, +5 напр.)', 'Mentor rookie (+4 skill, rec, +5 stress)'), function()
            App.tx(function()
              Hero.gainCraft(p, j.craftId or 3, 4); p.hasRec = true
              p.stress = clamp((p.stress or 0) + 5, 0, 100); Jobs.pendingEvent = nil
            end)
          end },
          { L('Показать только основы (+2 к навыку)', 'Show basics (+2 skill)'), function()
            App.tx(function() Hero.gainCraft(p, j.craftId or 3, 2); Jobs.pendingEvent = nil end)
          end },
          { L('Заниматься только своей нормой', 'Focus on own quota'), function()
            App.tx(function() Jobs.pendingEvent = nil end)
          end },
        }
      }
    elseif pick == 3 then
      local fine = max(4, round(j.weeklyPay * 0.12))
      Jobs.pendingEvent = {
        title = L('Брак в партии / Ошибка в отчёте', 'Batch Defect / Audit Glitch'),
        desc = L('Перед сдачей обнаружилась чужая недоделка. Если промолчать — могут оштрафовать всю смену на $' .. fine .. '; если исправить самому — потратите силы.',
                 'Someone left a flaw before inspection. Fixing it yourself costs stamina; ignoring it risks a $' .. fine .. ' shift fine.'),
        opts = {
          { L('Исправить самому (-14 сил, +3 к навыку, премия +$' .. halfPay .. ')', 'Fix it yourself (-14 en, +3 skill, +$' .. halfPay .. ')'), function()
            App.tx(function()
              p.energy = max(0, p.energy - 14); p.cash = p.cash + halfPay
              Hero.gainCraft(p, j.craftId or 3, 3); Jobs.pendingEvent = nil
            end)
          end },
          { L('Доложить старшему по инструкции (+4 напр.)', 'Report formally (+4 stress)'), function()
            App.tx(function() p.stress = clamp((p.stress or 0) + 4, 0, 100); Jobs.pendingEvent = nil end)
          end },
          { L('Авось пронесёт (риск вычета -$' .. fine .. ')', 'Hope nobody notices (risk -$' .. fine .. ')'), function()
            App.tx(function()
              if V.rollHero(100) <= 55 then p.cash = max(0, p.cash - fine) end
              Jobs.pendingEvent = nil
            end)
          end },
        }
      }
    elseif pick >= 5 then
      -- Short everyday situations: { title, text, three options { label, effect } }
      local function fx(t)
        return function() App.tx(function()
          p.cash = max(0, p.cash + (t.cash or 0)); p.energy = clamp(p.energy + (t.en or 0), 0, 100)
          p.stress = clamp((p.stress or 0) + (t.st or 0), 0, 100); p.mood = clamp((p.mood or 60) + (t.mood or 0), 0, 100)
          p.health = clamp(p.health + (t.hp or 0), 1, 100)
          if t.skill then Hero.gainCraft(p, j.craftId or 3, t.skill) end
          if t.rec then p.hasRec = true end
          if t.fame and V.Politics then V.Politics.addFame(j.cid, t.fame) end
          if t.trust then for _, c in ipairs(Know.contacts) do if c.cid == j.cid then c.trust = clamp((c.trust or 20) + t.trust, 0, 100) end end end
          Jobs.pendingEvent = nil
        end) end
      end
      local heavy = j.load >= 2
      local E = {
        [5] = { L('Задержка жалованья','Late wages'), L('Касса пуста, мастер просит всех потерпеть. Люди собираются идти к хозяину.','The till is empty and the foreman asks everyone to wait. People want to go to the owner.'),
          { L('Идти со всеми (+6 нервы, +6 доверия)','Go with them (+6 stress, +6 trust)'), fx{st=6, trust=6, cash=3} },
          { L('Договориться о своём тихо (+$4)','Settle your own quietly (+$4)'), fx{cash=4, trust=-3} },
          { L('Подождать молча (+3 нервы)','Wait in silence (+3 stress)'), fx{st=3} } },
        [6] = { heavy and L('Напарник поранился','A coworker is hurt') or L('Коллега слёг','A colleague is ill'), L('Человек рядом не может работать. Смену всё равно надо закрыть.','The person next to you cannot work, but the shift must be finished.'),
          { L('Сделать за двоих (-16 сил, рекомендация)','Work for two (-16 en, recommendation)'), fx{en=-16, rec=true, trust=5} },
          { L('Помочь и позвать врача (-6 сил, +4 доверия)','Help and call a medic (-6 en, +4 trust)'), fx{en=-6, trust=4} },
          { L('Делать только своё (-4 доверия)','Do only your part (-4 trust)'), fx{trust=-4} } },
        [7] = { L('Проверка из управы','Town inspection'), L('Инспектор спрашивает о порядках на месте. Начальник смотрит на вас.','An inspector asks how things are run here. The boss is watching you.'),
          { L('Сказать правду (+6 известности, +8 нервы)','Tell the truth (+6 fame, +8 stress)'), fx{fame=6, st=8} },
          { L('Ответить уклончиво (+2 нервы)','Stay vague (+2 stress)'), fx{st=2} },
          { L('Похвалить начальника (+$5, -3 доверия)','Praise the boss (+$5, -3 trust)'), fx{cash=5, trust=-3} } },
        [8] = { L('Праздник в коллективе','A staff party'), L('Сегодня отмечают юбилей. Скидываются по $3, завтра рано вставать.','An anniversary tonight. Everyone chips in $3 and tomorrow starts early.'),
          { L('Остаться до конца (-$3, -10 сил, -12 нервы)','Stay to the end (-$3, -10 en, -12 stress)'), fx{cash=-3, en=-10, st=-12, mood=8, trust=5} },
          { L('Заглянуть на час (-$3, -5 нервы)','Drop in for an hour (-$3, -5 stress)'), fx{cash=-3, st=-5, trust=2} },
          { L('Пойти домой спать (+6 сил)','Go home to sleep (+6 en)'), fx{en=6, trust=-1} } },
        [9] = { L('Новый станок, новые правила','New equipment'), L('Привезли новинку, и никто не знает, как с ней работать. Инструкция толстая.','New equipment has arrived and nobody knows how to use it. The manual is thick.'),
          { L('Разобраться самому (-12 сил, +5 навыка)','Figure it out (-12 en, +5 skill)'), fx{en=-12, skill=5} },
          { L('Учиться вместе (-5 сил, +2 навыка)','Learn together (-5 en, +2 skill)'), fx{en=-5, skill=2, trust=2} },
          { L('Работать по-старому','Keep to the old way'), fx{} } },
      }
      local e = E[pick]
      Jobs.pendingEvent = { title = e[1], desc = e[2], opts = { e[3], e[4], e[5] } }
    else
      Jobs.pendingEvent = {
        title = L('Рацпредложение на работе', 'Efficiency Idea at Work'),
        desc = L('Вы заметили, как ускорить процесс в «' .. j.employer .. '». Оформление займёт вечер, зато поднимет оклад и репутацию!',
                 'You spotted a way to streamline work at ' .. j.employer .. '. Drafting it raises your base pay!'),
        opts = {
          { L('Внедрить идею (-12 сил, постоянный оклад +$3/нед!)', 'Implement idea (-12 en, base pay +$3/wk!)'), function()
            App.tx(function()
              p.energy = max(0, p.energy - 12)
              if (j.raises or 0) < 3 then j.basePay = (j.basePay or j.weeklyPay) + 3; j.raises = (j.raises or 0) + 1 end
              j.weeklyPay = Jobs.effectivePay(p, j.basePay, j.craftId or 3)
              V.log(L('Карьера','Career'), L('Рацпредложение принято! Новый оклад: $' .. j.weeklyPay .. '/нед.', 'Pay raised to $' .. j.weeklyPay .. '/wk!'))
              Jobs.pendingEvent = nil
            end)
          end },
          { L('Поделиться с коллегами (+дружба на работе)', 'Share with coworkers (+trust)'), function()
            App.tx(function()
              p.mood = clamp((p.mood or 60) + 8, 0, 100)
              for _, c in ipairs(Know.contacts) do if c.cid == j.cid then c.trust = clamp((c.trust or 20) + 6, 0, 100) end end
              Jobs.pendingEvent = nil
            end)
          end },
          { L('Не высовываться (сберечь силы)', 'Keep quiet (save energy)'), function()
            App.tx(function() Jobs.pendingEvent = nil end)
          end },
        }
      }
    end
    return 1, 'event'
  end
  return 1, nil
end

function Jobs.closePayWeek(led)
  local j = Jobs.current; local p = V.person
  if not j or not p then return 0 end
  local mult = V.weekTempo == 'hard' and 1.15 or V.weekTempo == 'mentor' and 0.90 or 1.0
  local done = j.shiftsDone or 0
  local pay = round(j.weeklyPay * min(6, done) / 5 * mult)
  if pay > 0 and V.EduLaw and V.EduLaw.garnish then pay = pay - V.EduLaw.garnish(pay) end
  pay = max(0, pay - (j.owed or 0)); j.owed = nil
  p.cash = p.cash + pay
  j.shiftsDone = 0
  if done == 0 then
    -- Two empty weeks in a row cost the job; an agreed leave or a fresh contract does not count
    if (V.elapsed or 0) - (j.hireDay or 0) >= 6 and (V.elapsed or 0) > (j.leaveUntil or 0) then
      j.idle = (j.idle or 0) + 1
      if j.idle >= 2 then
        V.log(L('Работа','Job'), L('Уволен за прогулы: ' .. j.employer .. '.', 'Dismissed for absence: ' .. j.employer .. '.'))
        if led then led.stopReason = L('Вас уволили: две недели без единой смены.', 'Dismissed: two weeks without a single shift.') end
        Jobs.quit()
      end
    end
    return pay
  end
  j.idle = 0
  if done < 3 then return pay end -- a broken week pays, but does not count as tenure
  j.weeksWorked = (j.weeksWorked or 0) + 1
  p.weeksExp = (p.weeksExp or 0) + 1
  if j.weeksWorked % 4 == 0 then p.hasRec = true end
  -- Long work trains the body or the mind, with diminishing returns and less after fifty
  if p.stats then
    local k = j.load == 3 and 1 or j.load == 2 and 2 or ((j.craftId or 0) == 16 or (j.craftId or 0) == 15) and 5 or Hero.brainy(j.craftId) and 4 or 3
    local cur = p.stats[k] or 5
    V.Odds.xp(3); V.Odds.grow(k, cur < 5 and 16 or cur < 7 and 8 or 4)
  end
  if j.weeksWorked == 4 then
    Know.addContact(L('Наставник ','Supervisor ') .. Civic.mayor({originId = j.cid + 3}), j.employer, j.cid, 10)
  end
  if V.Events and V.Events.onPayWeek then V.Events.onPayWeek(j, led) end
  return pay
end

local function drawJobsScreen()
  local cid = W.S(V.hero); local t = W.city(V.hero); local p = V.person
  if not cid or not t then V.screen = 'place'; return end
  local ec = Civic.econState and Civic.econState(t) or { id = 'stable', tag = L('Стабильно','Stable') }
  V.header(L('Работа', 'Jobs'), W.title(t) .. ' · ' .. ec.tag)
  V.tabs({L('Ремёсла','Trades'), L('Конторы','Offices'), L('Ратуша','Town Hall'), L('Газета','Region')})
  local cat = V.filter or 1

  -- Tab 4: Regional Newspaper Job Bulletin across neighboring cities!
  if cat == 4 then
    V.bold(16, 208, L('Из свежих газет: где сейчас ищут людей', 'From the papers: who is hiring now'), 448, 18)
    local leads = Jobs.findRegionalLeads(cid, nil)
    if #leads == 0 then
      V.wrap(L('В ближайших городах сейчас тихо — новых крупных наборов в прессе не отмечено.', 'No major hiring waves reported in nearby cities right now.'), 238, 444, 20)
    else
      local a, b = V.pager(716, min(#leads, 15), 5)
      for i = a, b do
        local ld = leads[i]; local y = 236 + (i - a) * 95
        local uniStr = ld.hasUni and L(' · ВУЗ',' · Uni') or ''
        V.card(8, y, 464, 88)
        V.bold(16, y + 7, W.title(ld.city) .. ' [' .. ld.econTag .. '] · ~' .. ld.distKm .. L(' км',' km') .. uniStr, 322, 17)
        V.text(16, y + 34, ld.sample.title .. ' · $' .. ld.sample.weeklyPay .. L('/нед','/wk'), 322, 16)
        V.text(16, y + 58, ld.sample.employer .. L(' · вакансий: ',' · openings: ') .. ld.count, 322, 16)
        V.btn(338, y + 18, 124, 52, L('В путь >','Travel >'), function()
          V.sel = ld.hex; V.screen = 'trip'
        end)
      end
    end
    V.bottom(V.go('place'))
    return
  end

  if Jobs.current then
    local j = Jobs.current
    local crLvl = Hero.craftLevel(p, j.craftId or 3)
    local crBonus = Hero.craftWageBonusPct(p, j.craftId or 3)
    local promo = Jobs.findPromotion()
    V.card(8, 204, 464, 108)
    V.text(16, 284, V.Axe.line(), 440, 15)
    V.bold(16, 208, (j.posTitle or p.jobTitle or L('Работа','Job')) .. ' · ' .. Jobs.tierLabel(j.tier or 1), 320, 16)
    V.text(16, 232, j.employer .. ' · $' .. j.weeklyPay .. ' (+' .. crBonus .. '%)', 320, 16)
    local run, hand = V.Runs and V.Runs.mode(), V.Hands and V.Hands.kind(j) and V.Hands.take
    if run then V.btn(8, 316, hand and 228 or 464, 46, V.Runs.cur and L('Ваш рейс', 'Your run') or run == 'call' and L('Выезды', 'Calls') or L('Рейсы', 'Runs'), V.go('run')) end
    if hand then V.btn(run and 244 or 8, 316, run and 228 or 464, 46, V.Hands.ready() and L('Трудное дело', 'A hard task') or L('Трудное дело: позже', 'A hard task: later'), hand) end
    V.text(16, 256, Hero.craftName(j.craftId) .. ': ' .. crLvl .. '/100 · ' .. L('Смен ','Shifts ') .. j.shiftsDone .. '/5', 320, 15)
    if promo then
      V.btn(334, 206, 130, 40, L('Повышение','Promotion'), function()
        V.confirm(L('Принять повышение?', 'Take the promotion?'), promo.title .. ' · $' .. promo.weeklyPay .. L('/нед. Сейчас у вас $', '/wk. You earn $') .. j.weeklyPay .. '.', function()
          local ok, m = Jobs.apply(promo); V.err = not ok and m or nil
        end, L('Принять', 'Accept'))
      end)
    end
    V.btn(334, promo and 248 or 226, 130, 40, L('Уволиться','Resign'), function()
      V.confirm(L('Уволиться?', 'Resign?'), j.employer .. '. ' .. L('Вы получите расчёт за отработанные смены и останетесь без жалованья.', 'You will be paid for the shifts done and lose the weekly wage.'), function()
        App.tx(function() Jobs.quit() end)
      end, L('Уволиться', 'Resign'))
    end)
  end

  local vacs = Jobs.listVacancies(cid, cat)
  local startY = Jobs.current and 368 or 204
  local perPage = fl((712 - startY) / 80)
  local first, last = V.pager(716, #vacs, perPage)
  local pages = V.pageMax
  local eduNames = {'Грамота','Школа','Колледж','ВУЗ'}
  local eduNamesEn = {'Basic','School','College','Univ.'}
  for k = first, last do
    local v = vacs[k]
    if v then
      local y = startY + (k - first) * 80
      V.card(8, y, 464, 74)
      local bTag = (v.bonusPct or 0) > 0 and (' (+' .. v.bonusPct .. '%)') or ''
      local eduReq = (V.ru and eduNames or eduNamesEn)[v.reqEdu or 1]
      V.bold(16, y + 6, v.title .. ' · $' .. v.weeklyPay .. L('/нед','/wk') .. bTag, 322, 17)
      local loadTxt = v.load == 3 and L('тяжёлая','heavy') or v.load == 2 and L('на ногах','on your feet') or L('сидячая','desk')
      V.text(16, y + 29, v.employer .. ' · ' .. loadTxt, 322, 16)
      V.text(16, y + 50, L('нужно: ','needs: ') .. eduReq .. ' · ' .. Hero.craftName(v.craftId), 322, 16)
      V.btn(340, y + 12, 122, 50, L('Устроиться','Apply'), function()
        local ok, msg = Jobs.apply(v)
        V.err = not ok and msg or nil
      end)
    end
  end
  if pages > 1 then
    -- more vacancies on the next page
  elseif #vacs <= 1 then
    -- Automatically surface newspaper leads from booming neighboring cities when local vacancies are scarce!
    local yNews = startY + (#vacs * 80) + 8
    if #vacs == 0 then
      V.wrap(L('В этом поселении сейчас нет открытых вакансий по профилю (' .. ec.tag .. '). Объявления из свежей газеты по соседним городам:',
               'No local openings in this category (' .. ec.tag .. '). Regional newspaper job ads nearby:'), yNews, 444, 20)
      yNews = yNews + 70
    else
      V.bold(16, yNews, L('В газете пишут — больше вакансий у соседей:', 'Newspaper ads — booming neighbor towns:'), 448, 16)
      yNews = yNews + 26
    end
    local leads = Jobs.findRegionalLeads(cid, cat)
    for i = 1, min(2, #leads) do
      local ld = leads[i]
      if yNews + 76 <= 712 then
        V.card(8, yNews, 464, 72)
        V.bold(16, yNews + 6, W.title(ld.city) .. ' [' .. ld.econTag .. '] · ~' .. ld.distKm .. L(' км',' km'), 320, 16)
        V.text(16, yNews + 34, ld.sample.title .. ' · $' .. ld.sample.weeklyPay .. L('/нед','/wk'), 320, 15)
        V.btn(336, yNews + 11, 126, 50, L('Ехать >','Go >'), function() V.sel = ld.hex; V.screen = 'trip' end)
        yNews = yNews + 78
      end
    end
  end
  V.bottom(V.go('place'))
end

function Jobs.pack()
  local j = Jobs.current
  if not j then return '' end
  return table.concat({
    j.cid, j.roleId, esc(j.employer), j.weeklyPay, j.hireDay, j.shiftsDone,
    j.weeksWorked, j.load, j.craftId or 3, j.basePay or j.weeklyPay,
    esc(j.posTitle or ''), j.tier or 1, j.leaveUntil or 0
  }, ':')
end

function Jobs.unpack(raw)
  Jobs.current = nil; Jobs.pendingEvent = nil; Jobs.leaveCallback = nil
  if not raw or raw == '' then return end
  local p = {}
  for x in (raw .. ':'):gmatch('([^:]*):') do p[#p + 1] = x end
  if #p >= 8 and p[1] ~= '' then
    local rid = tonumber(p[2]) or 1
    local r = ROLES[rid] or ROLES[1]
    local posT = (p[11] and p[11] ~= '') and unesc(p[11]) or L(r[4], r[5])
    Jobs.current = {
      cid = tonumber(p[1]), roleId = rid, employer = unesc(p[3]),
      weeklyPay = tonumber(p[4]), hireDay = tonumber(p[5]), shiftsDone = tonumber(p[6]),
      weeksWorked = tonumber(p[7]), load = tonumber(p[8]),
      craftId = tonumber(p[9]) or r[10] or 3, basePay = tonumber(p[10]) or tonumber(p[4]),
      posTitle = posT, tier = tonumber(p[12]) or r[3] or 1, leaveUntil = tonumber(p[13]) or 0,
    }
    if V.person then
      V.person.job = Jobs.current.roleId
      V.person.jobTitle = posT .. ' · ' .. Jobs.current.employer
    end
  end
end

V.Jobs = Jobs
App.reg('jobs_career', {
  workShift = Jobs.workShift,
  closePayWeek = Jobs.closePayWeek,
  quit = Jobs.quit,
  guardLeaveTown = Jobs.guardLeaveTown,
  pack = Jobs.pack,
  extra = function()
    local j = Jobs.current or {}
    return { ed = Jobs.lastEventDay, ei = Jobs.lastEventIdx, sd = j.lastShiftDay, idle = j.idle, raises = j.raises, ow = j.owed }
  end,
  setExtra = function(x)
    Jobs.lastEventDay, Jobs.lastEventIdx = x.ed or -30, x.ei or 0
    if Jobs.current then Jobs.current.lastShiftDay, Jobs.current.idle, Jobs.current.raises = x.sd, x.idle or 0, x.raises or 0; Jobs.current.owed = x.ow end
  end,
  unpack = Jobs.unpack,
  deal_cards = function(cards)
    if Jobs.current then
      cards[#cards + 1] = {
        (Jobs.current.posTitle or L('Работа','Job')) .. ': $' .. Jobs.current.weeklyPay .. L('/нед (', '/wk (') .. Jobs.current.shiftsDone .. '/5)',
        V.go('jobs')
      }
    end
  end,
  screens = { jobs = drawJobsScreen, job_leave = drawJobLeavePrompt },
})
