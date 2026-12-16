local q=L17
do
local a=q.V
local T,H,p,B,D=q.math.fl,q.math.min,q.math.max,q.math.round,q.math.clamp
local b,a7,bk,ae=a.L,a.esc,a.unesc,a.roll
local k,P,Z,t=a.World,a.Civic,a.Know,a.Hero
local aZ={{1,'farm',1,'–ü–æ–¥—ë–Ω—â–∏–∫ –Ω–∞ —Ñ–µ—Ä–º–µ','Farm day-laborer',0.55,1,3,0,8},
{2,'work',1,'–î–≤–æ—Ä–Ω–∏–∫ —Å–ª—É–∂–±—ã','Municipal janitor',0.60,1,2,0,10},{3,'work',1,'–£—á–µ–Ω–∏–∫ –º–∞—Å—Ç–µ—Ä—Å–∫–æ–π','Workshop apprentice',0.58,1,2,0,3},{4,'trade',1,'–ü–æ–¥—Å–æ–±–Ω–∏–∫ –ª–∞–≤–∫–∏','Shop helper',0.65,1,2,15,9},{5,'work',2,'–ú–∞—Å—Ç–µ—Ä —É—á–∞—Å—Ç–∫–∞','Workshop artisan',0.98,1,3,25,3},
{6,'trade',2,'–°—Ç–∞—Ä—à–∏–π –ø—Ä–æ–¥–∞–≤–µ—Ü','Senior shop clerk',0.92,2,1,25,9},{7,'work',3,'–ë—Ä–∏–≥–∞–¥–∏—Ä —Å–º–µ–Ω—ã','Shift foreman',1.22,2,2,48,3},{8,'eng',2,'–¢–µ—Ö–Ω–∏–∫ –ø—Ä–æ–∏–∑–≤–æ–¥—Å—Ç–≤–∞','Plant technician',1.35,3,2,45,6},{9,'eng',3,'–ì–ª–∞–≤–Ω—ã–π –∏–Ω–∂–µ–Ω–µ—Ä —Ü–µ—Ö–∞','Chief engineer',1.95,4,1,70,6},
{10,'fin',2,'–°—á–µ—Ç–æ–≤–æ–¥ –∫–æ–Ω—Ç–æ—Ä—ã','Junior bookkeeper',1.20,2,1,28,11},{11,'fin',3,'–ë—É—Ö–≥–∞–ª—Ç–µ—Ä –ø—Ä–µ–¥–ø—Ä–∏—è—Ç–∏—è','Senior accountant',1.75,3,1,52,11},{12,'fin',4,'–ì–ª–∞–≤–Ω—ã–π —ç–∫–æ–Ω–æ–º–∏—Å—Ç','Chief economist',2.55,4,1,76,11},{13,'med',2,'–§–µ–ª—å–¥—à–µ—Ä –ø—Ä–∏—ë–º–Ω–æ–≥–æ','Clinic paramedic',1.45,3,2,42,12},
{14,'med',3,'–õ–µ—á–∞—â–∏–π –≤—Ä–∞—á','Attending doctor',2.35,4,1,68,12},{15,'med',4,'–ì–ª–∞–≤–≤—Ä–∞—á –±–æ–ª—å–Ω–∏—Ü—ã','Chief physician',3.10,4,1,86,12},{16,'edu',2,'–®–∫–æ–ª—å–Ω—ã–π —É—á–∏—Ç–µ–ª—å','School teacher',1.38,3,1,40,13},{17,'edu',4,'–ü—Ä–æ—Ñ–µ—Å—Å–æ—Ä –∫–∞—Ñ–µ–¥—Ä—ã','University professor',2.60,4,1,78,13},
{18,'law',3,'–ü–æ–º–æ—â–Ω–∏–∫ –∞–¥–≤–æ–∫–∞—Ç–∞','Legal counsel',1.65,3,1,50,14},{19,'law',4,'–ì–æ—Ä–æ–¥—Å–∫–æ–π –ø—Ä–æ–∫—É—Ä–æ—Ä','City prosecutor',2.75,4,1,80,14},{20,'press',2,'–†–µ–ø–æ—Ä—Ç—ë—Ä –≥–∞–∑–µ—Ç—ã','Newspaper reporter',1.25,2,1,30,15},{21,'gov',1,'–°–ª—É–∂–∞—â–∏–π –≥–æ—Ä–æ–¥—Å–∫–æ–π —É–ø—Ä–∞–≤—ã','Town hall clerk',1.12,2,1,22,16},
{22,'gov',2,'–ü–æ–º–æ—â–Ω–∏–∫ —á–∏–Ω–æ–≤–Ω–∏–∫–∞','Official aide',1.50,3,1,44,16},{23,'gov',3,'–ü–æ–º–æ—â–Ω–∏–∫ –º—ç—Ä–∞ –≥–æ—Ä–æ–¥–∞','Deputy mayor aide',2.05,3,1,62,16},{24,'gov',4,'–ì–ª–∞–≤–∞ –≥–æ—Ä. –¥–µ–ø–∞—Ä—Ç–∞–º–µ–Ω—Ç–∞','Department head',2.65,4,1,80,16},{25,'trd',1,'–£—á–µ–Ω–∏–∫ —ç–ª–µ–∫—Ç—Ä–∏–∫–∞',"Electrician's helper",0.68,1,2,5,17},
{26,'trd',2,'–≠–ª–µ–∫—Ç—Ä–∏–∫','Electrician',1.14,2,2,28,17},{27,'trd',3,'–ò–Ω–∂–µ–Ω–µ—Ä-—ç–Ω–µ—Ä–≥–µ—Ç–∏–∫','Power engineer',1.85,4,1,66,17},{28,'trd',1,'–ü–æ–¥—Ä—É—á–Ω—ã–π —Å–∞–Ω—Ç–µ—Ö–Ω–∏–∫–∞',"Plumber's mate",0.65,1,3,0,18},{29,'trd',2,'–°–∞–Ω—Ç–µ—Ö–Ω–∏–∫','Plumber',1.10,1,2,26,18},{30,'trd',3,'–ú–∞—Å—Ç–µ—Ä –≤–æ–¥–æ–∫–∞–Ω–∞–ª–∞','Waterworks foreman',1.50,2,2,52,18},
{31,'trd',1,'–ò–∑–≤–æ–∑—á–∏–∫','Cab driver',0.72,1,2,8,19},{32,'trd',2,'–í–æ–¥–∏—Ç–µ–ª—å –≥—Ä—É–∑–æ–≤–∏–∫–∞','Lorry driver',1.08,1,2,26,19},{33,'trd',2,'–í–æ–¥–∏—Ç–µ–ª—å –∞–≤—Ç–æ–±—É—Å–∞','Bus driver',1.02,2,1,28,19},{34,'trd',2,'–ê–≤—Ç–æ–º–µ—Ö–∞–Ω–∏–∫','Car mechanic',1.15,2,2,30,6},{35,'trd',2,'–ü–æ–º–æ—â–Ω–∏–∫ –º–∞—à–∏–Ω–∏—Å—Ç–∞','Fireman on a locomotive',1.12,2,3,28,6},
{36,'trd',3,'–ú–∞—à–∏–Ω–∏—Å—Ç –ø–æ–µ–∑–¥–∞','Engine driver',1.60,2,2,55,6},{37,'trd',1,'–ü–µ–∫–∞—Ä—å','Baker',0.68,1,2,5,20},{38,'trd',2,'–ü–æ–≤–∞—Ä','Cook',1.00,1,2,26,20},{39,'trd',3,'–®–µ—Ñ-–ø–æ–≤–∞—Ä','Head cook',1.48,2,2,56,20},{40,'trd',1,'–†–∞–±–æ—á–∏–π –Ω–∞ —Å—Ç—Ä–æ–π–∫–µ','Building labourer',0.70,1,3,0,21},
{41,'trd',2,'–ö–∞–º–µ–Ω—â–∏–∫','Bricklayer',1.08,1,3,26,21},{42,'trd',3,'–ü—Ä–æ—Ä–∞–±','Site manager',1.52,3,1,52,21},{43,'trd',2,'–ö—Ä–∞–Ω–æ–≤—â–∏–∫','Crane operator',1.28,2,1,36,21},{44,'trd',2,'–°–≤–∞—Ä—â–∏–∫','Welder',1.26,2,3,34,3},{45,'trd',1,'–¢–µ–ª–µ—Ñ–æ–Ω–∏—Å—Ç –Ω–∞ —Å—Ç–∞–Ω—Ü–∏–∏','Telephone operator',0.76,2,1,12,17},
{46,'trd',2,'–†–∞–¥–∏–æ–º–∞—Å—Ç–µ—Ä','Radio repairer',1.16,3,1,34,17},{47,'trd',2,'–¢–µ–ª–µ–º–∞—Å—Ç–µ—Ä','TV repairer',1.22,3,1,36,17},{48,'trd',2,'–ö–∏–Ω–æ–º–µ—Ö–∞–Ω–∏–∫','Projectionist',0.96,2,1,24,23},{49,'trd',2,'–§–æ—Ç–æ–≥—Ä–∞—Ñ','Photographer',1.02,2,1,28,23},{50,'trd',1,'–ü–∞—Ä–∏–∫–º–∞—Ö–µ—Ä','Barber',0.74,1,2,8,10},
{51,'trd',1,'–ü–æ—á—Ç–∞–ª—å–æ–Ω','Postman',0.70,2,2,5,10},{52,'trd',2,'–ü–æ–∂–∞—Ä–Ω—ã–π','Firefighter',1.04,1,3,25,10},{53,'trd',2,'–ü–æ—Å—Ç–æ–≤–æ–π','Constable',1.10,1,2,24,24},{54,'trd',1,'–°–∞–Ω–∏—Ç–∞—Ä','Orderly',0.66,1,2,0,12},{55,'trd',2,'–ú–µ–¥–∏—Ü–∏–Ω—Å–∫–∞—è —Å–µ—Å—Ç—Ä–∞, –º–µ–¥–±—Ä–∞—Ç','Nurse',1.06,3,2,26,12},
{56,'trd',2,'–ê–ø—Ç–µ–∫–∞—Ä—å','Pharmacist',1.32,3,1,40,12},{57,'trd',1,'–°–µ–∫—Ä–µ—Ç–∞—Ä—å-–º–∞—à–∏–Ω–∏—Å—Ç','Typist',0.82,2,1,14,11},{58,'trd',2,'–ü—Ä–æ–≥—Ä–∞–º–º–∏—Å—Ç','Programmer',1.72,3,1,44,22},{59,'trd',2,'–°–∏—Å—Ç–µ–º–Ω—ã–π –∞–¥–º–∏–Ω–∏—Å—Ç—Ä–∞—Ç–æ—Ä','System administrator',1.46,3,1,38,22},
{60,'trd',3,'–ü–∏–ª–æ—Ç','Pilot',2.30,3,1,64,6},{61,'trd',2,'–®–∞—Ö—Ç—ë—Ä','Miner',1.22,1,3,22,21},{62,'trd',1,'–†—ã–±–∞–∫ –∞—Ä—Ç–µ–ª–∏','Fisherman',0.72,1,3,0,8},{63,'trd',1,'–õ–µ—Å–æ—Ä—É–±','Lumberjack',0.72,1,3,0,4},{64,'trd',3,'–ê—Ä—Ö–∏—Ç–µ–∫—Ç–æ—Ä','Architect',2.00,4,1,66,21},
{65,'trd',1,'–ë–∏–±–ª–∏–æ—Ç–µ–∫–∞—Ä—å','Librarian',0.80,2,1,12,13},{66,'trd',1,'–û—Ö—Ä–∞–Ω–Ω–∏–∫','Security guard',0.82,1,2,8,24},{67,'trd',3,'–°–ª–µ–¥–æ–≤–∞—Ç–µ–ª—å','Detective',1.72,3,1,54,24},{68,'trd',2,'–ò–Ω—Å—Ç—Ä—É–∫—Ç–æ—Ä –ø–æ —Å—Ç—Ä–µ–ª—å–±–µ','Shooting instructor',1.24,1,1,36,24},{69,'trade',2,'–°–Ω–∞–±–∂–µ–Ω–µ—Ü','Buyer for the plant',1.20,2,1,24,9},
{70,'mgr',3,'–ù–∞—á–∞–ª—å–Ω–∏–∫ —Ü–µ—Ö–∞','Workshop manager',1.78,3,1,54,6},{71,'mgr',4,'–£–ø—Ä–∞–≤–ª—è—é—â–∏–π –ø—Ä–æ–∏–∑–≤–æ–¥—Å—Ç–≤–æ–º','Production manager',2.55,4,1,78,6},{72,'trd',2,'–ú—É–∑—ã–∫–∞–Ω—Ç –æ—Ä–∫–µ—Å—Ç—Ä–∞','Orchestra musician',1.05,1,1,26,25},{73,'trd',1,'–¢–∞–ø—ë—Ä –≤ –∫–∏–Ω–æ—Ç–µ–∞—Ç—Ä–µ','Cinema pianist',0.82,1,1,6,25},
{74,'trd',2,'–ê—Ä—Ç–∏—Å—Ç —Ç–µ–∞—Ç—Ä–∞','Actor',1.10,2,1,34,25},{75,'trd',3,'–î–∏—Ä–∏–∂—ë—Ä','Conductor',1.90,4,1,64,25},{76,'trd',1,'–ú–∞—Ç—Ä–æ—Å','Sailor',0.84,1,3,0,26},{77,'trd',3,'–®—Ç—É—Ä–º–∞–Ω','Navigator',1.75,3,1,56,26},{78,'trd',1,'–†–∞–±–æ—á–∏–π —É –≥–µ–æ–ª–æ–≥–æ–≤','Survey labourer',0.88,1,3,0,26},
{79,'trd',3,'–ì–µ–æ–ª–æ–≥','Geologist',1.78,3,2,54,26},{80,'trd',1,'–≠–∫—Å–∫—É—Ä—Å–æ–≤–æ–¥','Tour guide',0.86,2,1,14,13},{81,'trd',1,'–ü—Ä–æ–≤–æ–¥–Ω–∏–∫ –ø–æ–µ–∑–¥–∞','Train attendant',0.86,1,2,6,10},{82,'trd',2,'–í–µ—Ç–µ—Ä–∏–Ω–∞—Ä','Vet',1.30,3,2,36,12},{83,'trd',3,'–ê–≥—Ä–æ–Ω–æ–º','Agronomist',1.50,3,1,48,8},
{84,'trd',1,'–ü–æ—Ä—Ç—å–µ –≥–æ—Å—Ç–∏–Ω–∏—Ü—ã','Hotel porter',0.80,1,1,8,9},{85,'trd',2,'–¢–∞–∫—Å–∏—Å—Ç','Taxi driver',1.00,1,1,22,19},{86,'trd',2,'–¢—Ä–µ–Ω–µ—Ä','Sports coach',1.10,2,2,30,24},{87,'trd',2,'–ü–µ—Ä–µ–≤–æ–¥—á–∏–∫','Translator',1.38,3,1,44,13},{88,'trd',1,'–°–∞–ø–æ–∂–Ω–∏–∫','Cobbler',0.74,1,2,4,1},
{89,'trd',2,'–ü–æ—Ä—Ç–Ω–æ–π –Ω–∞ –∑–∞–∫–∞–∑','Tailor',1.08,1,1,28,2},{90,'trd',1,'–ù–∞–±–æ—Ä—â–∏–∫ —Ç–∏–ø–æ–≥—Ä–∞—Ñ–∏–∏','Typesetter',0.90,2,2,12,15},{91,'trd',2,'–î–∏–∫—Ç–æ—Ä —Ä–∞–¥–∏–æ','Radio announcer',1.42,2,1,46,25},{92,'trd',1,'–°–º–æ—Ç—Ä–∏—Ç–µ–ª—å –º–∞—è–∫–∞','Lighthouse keeper',0.90,1,1,10,26},
{93,'trd',2,'–ö—Ä–∞—Å–Ω–æ–¥–µ—Ä–µ–≤—â–∏–∫','Cabinetmaker',1.12,1,2,28,4},{94,'trd',1,'–ì–æ–Ω—á–∞—Ä','Potter',0.72,1,2,2,5},{95,'trd',3,'–ê—Ä—Ö–µ–æ–ª–æ–≥','Archaeologist',1.55,4,2,58,26},{96,'trd',2,'–ë–∏—Ä–∂–µ–≤–æ–π –º–∞–∫–ª–µ—Ä','Stockbroker',1.60,3,1,46,11},{97,'trd',3,'–ê–Ω–∞–ª–∏—Ç–∏–∫ —Ä—ã–Ω–∫–∞','Market analyst',2.05,4,1,62,11},
{98,'trd',1,'–ö–∞—Å—Å–∏—Ä –±–∞–Ω–∫–∞','Bank teller',0.88,2,1,14,11},{99,'trd',2,'–°—Ç—Ä–∞—Ö–æ–≤–æ–π –∞–≥–µ–Ω—Ç','Insurance agent',1.12,2,1,26,9},{100,'trd',2,'–ê–≥–µ–Ω—Ç –ø–æ –Ω–µ–¥–≤–∏–∂–∏–º–æ—Å—Ç–∏','Estate agent',1.25,2,1,30,9},{101,'trd',2,'–†–µ–∫–ª–∞–º–Ω—ã–π –∞–≥–µ–Ω—Ç','Advertising agent',1.30,2,1,34,15},
{102,'trd',2,'–•—É–¥–æ–∂–Ω–∏–∫-–æ—Ñ–æ—Ä–º–∏—Ç–µ–ª—å','Designer',1.28,2,1,34,23},{103,'trd',2,'–ö–∞–¥—Ä–æ–≤–∏–∫','Personnel officer',1.18,3,1,32,11},{104,'trd',3,'–ê—É–¥–∏—Ç–æ—Ä','Auditor',1.95,4,1,60,11},{105,'trd',4,'–î–∏—Ä–µ–∫—Ç–æ—Ä –∫–æ–º–ø–∞–Ω–∏–∏','Company director',3.10,4,1,80,11},{106,'trd',1,'–û—Ñ–∏—Ü–∏–∞–Ω—Ç','Waiter',0.74,1,2,4,9},
{107,'trd',1,'–ë–∞—Ä–∏—Å—Ç–∞','Barista',0.84,1,1,10,20},{108,'trd',2,'–ö–æ–Ω–¥–∏—Ç–µ—Ä','Confectioner',1.10,1,1,28,20},{109,'trd',3,'–®–µ—Ñ-–ø–æ–≤–∞—Ä','Head chef',1.85,2,2,60,20},{110,'trd',1,'–ö—É—Ä—å–µ—Ä','Courier',0.80,1,2,0,19},{111,'trd',2,'–õ–æ–≥–∏—Å—Ç','Dispatcher',1.34,3,1,36,19},
{112,'trd',1,'–û–ø–µ—Ä–∞—Ç–æ—Ä –Ω–∞ —Ç–µ–ª–µ—Ñ–æ–Ω–µ','Call centre operator',0.86,2,1,8,9},{113,'trd',3,'–†–∞–∑—Ä–∞–±–æ—Ç—á–∏–∫ –ø—Ä–∏–ª–æ–∂–µ–Ω–∏–π','App developer',2.20,3,1,60,22},{114,'law',3,'–ê–¥–≤–æ–∫–∞—Ç','Barrister',2.15,4,1,60,14},{115,'law',4,'–°—É–¥—å—è','Judge',2.95,4,1,82,14},{116,'mil',1,'–†—è–¥–æ–≤–æ–π','Private',0.78,1,3,0,24},
{117,'mil',2,'–°–µ—Ä–∂–∞–Ω—Ç','Sergeant',1.15,1,2,28,24},{118,'mil',2,'–õ–µ–π—Ç–µ–Ω–∞–Ω—Ç','Lieutenant',1.50,2,2,42,24},{119,'mil',3,'–ü–æ–ª–∫–æ–≤–Ω–∏–∫','Colonel',2.25,3,1,60,24},{120,'mil',4,'–ì–µ–Ω–µ—Ä–∞–ª','General',3.30,3,1,78,24},}local dk={{72,0,2100,2,{'–ìE~PR'},2},{73,1908,1931,2,{'˝'},2},{74,0,2100,3,{'–ì '},2},{75,0,2100,3,{'–ì '},2},
{76,0,2100,1,{'¿E”R]'},1,'water'},{77,0,2100,2,{'¿E”R]'},1,'water'},{78,1830,2100,1,{'–ìW„MBœ'},1,'ore'},{79,1830,2100,1,{'–ìW„MBœ'},2,'ore'},
{80,1860,2100,3,{'–≠’TZˆE'},2},{81,1840,2100,1,{'–ñy+tEÌ'},1,'station'},{82,1850,2100,1,{'ıQN+ÀB'},2,'farm'},{83,1880,2100,1,{'˙TOy'},2,'farm'},{84,0,2100,2,{'–ì˘ ˚¿ˆ¸'},1},{85,1907,2100,2,{'–¢≈GÀB'},1},{86,1900,2100,2,{'˜ '},1},{87,0,2100,3,{'–ëˆEBÎ]⁄'},2},
{88,0,2100,1,{'˜ '},1},{89,0,2100,2,{'–ê'},1},{90,0,1985,2,{'–¢—Ñ'},1},{91,1924,2100,2,{'–†˘'},2},{92,0,1990,1,{'–ú'},1,'water'},{93,0,2100,2,{'–ú=+jRNM'},1},{94,0,2100,1,{'–ìÂÀK]'},1},{95,1870,2100,2,{'–úKqTR'},2,'ore'},
{96,1860,2100,3,{'–ë‰@ÍGI'},2},{97,1925,2100,3,{'–ë‰@ÍGI'},2},{98,1840,2100,2,{'–ë'},2},{99,1870,2100,2,{'˜I”]PˇR]'},2},{100,1890,2100,2,{'–ëˆEDhÙ≈R'},2},{101,1905,2100,3,{'–†YTZˆE'},2},{102,1920,2100,3,{'˜ —Ñ'},2},{103,1930,2100,2,{'–ë-˘'},2},
{104,1900,2100,3,{'–êGMBY*'},2},{105,1900,2100,3,{'–ê˘NTPˇR]'},2},{106,0,2100,2,{'–†GI ˚–¶fI=À¸'},1},{107,1985,2100,2,{'˝—Ñ'},1},{108,0,2100,2,{'˝'},1},{109,1880,2100,3,{'–†GI ˚–¶fI=À¸'},1},{110,1890,2100,2,{'˜tÿ»'},1},{111,1950,2100,2,{'–¢I+ÍGI'},2},
{112,1988,2100,2,{'–¢—Ñ ˘'},2},{113,2008,2100,3,{'˜ËW‰U'},2},{114,0,2100,2,{'˝y ]MG'},2},{115,0,2100,2,{'–ì '},2},{116,0,2100,1,{'–ì'},1},{117,0,2100,1,{'–ì'},1},{118,0,2100,2,{'–ì'},2},{119,0,2100,2,{'–®*P«Ì'},2},{120,0,2100,3,{'–®*P«Ì'},2},
{69,0,2100,1,{'√]‘E['},2,'plant'},{70,0,2100,1,{'√]‘E['},2,'plant'},{71,0,2100,2,{'√]‘E['},2,'plant'},{25,1892,2100,2,{'–ìE»Z—çyEQ'},1},{26,1892,2100,1,{'–ìE»Z—çyEQ'},1},{27,1905,2100,2,{'–≠yEÿ˘'},2},
{28,1880,2100,2,{'ı'},1},{29,1880,2100,1,{'ı'},1},{30,1890,2100,2,{'ı'},1},{31,0,1938,1,{'–ò]ÀK]'},1},{32,1912,2100,1,{'–êG”R]'},1},{33,1914,2100,2,{'–ê '},1},{34,1912,2100,1,{'–ìILjRNM'},1},
{35,1840,1975,1,{'–ñy+tEÌ'},1,'station'},{36,1840,2100,1,{'–ñy+tEÌ'},1,'station'},{37,0,2100,1,{'–ë'},1},{38,0,2100,1,{'˜'},1},{39,0,2100,3,{'–†GI ˚–¶fI=À¸'},1},
{40,0,2100,1,{'˜Eo=+  ='},1},{41,0,2100,1,{'˜Eo=+  ='},1},{42,0,2100,2,{'˜Eo=À qR'},2},{43,1950,2100,3,{'˜Eo=À qR'},1},{64,0,2100,3,{'¿ETZˆE'},2},
{44,1920,2100,2,{'–ú'},1},{45,1895,1985,2,{'–¢y—Ñ+C*˘'},2},{46,1926,1990,1,{'–†€RNM'},2},{47,1956,2100,2,{'–¢'},2},{48,1908,2100,2,{'˝'},1},{49,1865,2100,2,{'–§'},2},{50,0,2100,1,{'¿&€NM'},1},{51,1800,2100,1,{'¿'},1,10},
{52,1850,2100,2,{'sÛ+ƒuH'},1,11},{53,1850,2100,1,{'–£uGOJ˘'},2,4},{54,0,2100,1,{'–ë˘'},1,3},{55,1860,2100,1,{'–ë˘'},2,3},{56,0,2100,2,{'–ê'},2},{57,1890,2100,2,{'˝'},2},{58,1965,2100,3,{'Ï‡J =À ˘f'},2},{59,1992,2100,2,{'–£ '},2},{60,1925,2100,2,{'–ê—ç'},2,'air'},
{61,0,2100,1,{'–®'},1,'ore'},{62,0,2100,1,{'–†˘ '},1,'water'},{63,0,2100,1,{'–õ'},1,'wood'},{65,0,2100,2,{'–ë'},2},{66,0,2100,1,{'˜'},1},{67,1870,2100,2,{'–£IyUOJ˘'},2,4},{68,1900,2100,2,{'ıfTZ‡Jˇ'},2},
}local function e9(f,V)if not V then return true end
if V=='plant'then return(f.now or 0)>0 end
if type(V)=='number'then return f.services and f.services[V]and f.services[V].open>0 end
if V=='station'then return f.station end
if V=='air'then return f.air end
for y,m in ipairs(f.cells)do
if V=='ore'and k.oreAt(m)or V=='wood'and k.B(m)==1 or V=='farm'and(k.farmAt(m)or f.class==1)then return true end
for _=1,6 do
local E=k.near(m,_)if E and(V=='farm'and k.farmAt(E)or V=='ore'and k.oreAt(E)or V=='water'and k.W(E)~=nil or V=='wood'and k.B(E)==1 and k.W(E)==nil)then return true end
end
end
return false
end
local dj={[1]=3,[2]=3,[3]=3,[4]=6,[5]=7,[6]=3,[7]=6,[8]=2,[9]=1,[10]=2,[11]=1,[12]=1,[13]=4,[14]=7,[15]=3,[16]=5,[17]=5,[18]=3,[19]=3,[20]=6,[21]=6,[22]=5,[23]=4,[24]=4,[25]=5,[26]=3,[27]=6,[28]=2,[29]=2,[30]=1,[31]=3,[32]=6,[33]=6,
}local l={current=nil,pendingEvent=nil,lastEventDay=-30,lastEventIdx=0,leaveCallback=nil,leaveDestName='',tabMode=1,}function l.role(W)return aZ[W]or aZ[1]end
function l.craftForCityPlant(f)return dj[f and f.items and f.items[1]or 1]or 3 end
function l.grade(C)return(C<=1 and C or 1+(C-1)*0.5)*0.85 end
function l.effectivePay(c,du,bo)local cr=t.craftWageBonusPct(c,bo)return B(du*(1.0+cr/100.0)),cr
end
function l.tierLabel(cg)if cg>=4 then return b('–†~]o= (4/4)')
elseif cg==3 then return b('˜*C˘JR (3/4)')elseif cg==2 then return b('˜˘ (2/4)')else return b('¯ (1/4)')end
end
function l.listVacancies(d,ct,cY)local f=k.Cities()[d]
if not f or f.ghost then return{}end
local cq=P.meanWeeklyWage(f)if not cq then return{}end
local c=a.person
local ab=P.econState and P.econState(f)or{id='stable',mult=1.0,ratio=0.85}local eY=((f.d and f.d.jobs>f.d.work)and 1.08 or 1.0)*(ab.mult or 1.0)
local dg=T((a.elapsed or 0)/7)local aC={}local dT=a.Items and p(3,B((a.Items.weeklyRoomRent(f)or 6)*0.65))or 5
local d9=math.ceil((14+dT+(#f.cells>2 and 5 or 0))*1.1)local function L(c4,d6,dM,dQ,aO)
if ct and ct~=aO then return end
local K=aZ[c4]if K[3]>1 and a.Days and a.Days.shut(d)then return end
local bo=dM or K[10]local cZ=p(d9+(K[3]-1)*4,B(cq*l.grade(K[6])*eY))local fe,dr=l.effectivePay(c,cZ,bo)
aC[#aC+1]={cid=d,roleId=c4,craftId=bo,tier=K[3],cat=aO,title=dQ or b(K[4],K[5]),employer=d6,basePay=cZ,weeklyPay=fe,bonusPct=dr,reqEdu=K[7],load=K[8],thresh=K[9]}end
if f.class==1 or k.farmAt(f.cells[1])then L(1,b('–úRTZ”R]'),8,nil,1)end
if k.B(f.cells[1])==3 or f.class>=2 then
L(3,b('˝‰f+jRNM'),1,b('˝-'),1)end
if f.services and f.services[18]and f.services[18].open>0 then L(2,b('–ì '),10,nil,1)end
if f.business and f.business[19]and f.business[19].open>0 then
local y,da=P.shopProfile(f,1)L(4,da,9,nil,1)if f.class>=2 then L(6,da,9,nil,1)end
end
if f.now>0 then
local a4=l.craftForCityPlant(f)local aI=k.product(f,1)..' ‚Ññ1'L(3,aI,a4,t.craftName(a4)..b(' ()'),1)
L(5,aI,a4,t.craftName(a4),1)if f.now>=2 then L(7,aI,a4,nil,1)end
end
if f.class>=2 or f.now>0 then
L(10,b('–¢S@ÍGI'),11,nil,2)L(20,b('–†[˘ARUM'),15,nil,2)end
if f.now>0 then
local aI=k.product(f,1)..' ‚Ññ1'
L(11,aI,11,nil,2)if f.now>=2 then L(8,aI,6,nil,2);L(9,aI,6,nil,2)end
if f.class>=3 then L(12,b('–ì '),11,nil,2)end
end
if f.services and f.services[3]and f.services[3].open>0 then
L(13,b('–ìEMd=U˘'),12,nil,2)
L(14,b('–ìEMd=U˘'),12,nil,2)if f.class>=3 then L(15,b('–ìEMd=U˘'),12,nil,2)end
end
if f.services and f.services[1]and f.services[1].open>0 then
L(16,b('–ìEM ~Y'),13,nil,2)
end
if f.services and f.services[2]and f.services[2].open>0 then
L(17,b('–£UNoQ'),13,nil,2)end
if f.class>=2 then
L(18,b('˜“+BY*'),14,nil,2)if f.class>=3 then L(19,b('¿E’II‘E['),14,nil,2)end
end
L(21,b('–†LiI@'),16,nil,3)if f.class>=2 then
L(22,b('–ê '),16,nil,3)L(23,b('¿&¡+j—çI'),16,nil,3)end
if f.class>=3 then
L(24,b('–úRI‘E['),16,nil,3)
end
local ew=T((a.elapsed or 0)/28)for C,aw in ipairs(dk)do
if a.year>=aw[2]and a.year<=aw[3]and f.class>=aw[4]and e9(f,aw[7])and(cY or ae(d*29+aw[1],ew+61,100)<=(f.class>=3 and 50 or 42))then
L(aw[1],b(aw[5][1],aw[5][2]),nil,nil,aw[6])end
end
if cY or ab.id=='boom'then return aC end
local w={}local eI=B((ab.ratio or 0.8)*100)for el,j in ipairs(aC)do
local ak=ae(d*43+j.roleId*7+el,dg+301,100)if ak<=eI then w[#w+1]=j end
end
if#w==0 and#aC>0 and(f.now or 0)>0 then
w[1]=aC[(dg%#aC)+1]
end
return w
end
function l.findRegionalLeads(aD,eO)local ao={}local aG,ba=k.xy(a.hero)for d,m in ipairs(k.Cities())do
if d~=aD and not m.ghost then
local ab=P.econState and P.econState(m)or{id='stable',tag=''}if ab.id~='decline'then
local al=l.listVacancies(d,eO,false)if#al==0 then al=l.listVacancies(d,nil,false)end
if#al>0 then
local br={}for y,j in ipairs(al)do
if not a.person or(a.person.edu or 1)>=(j.reqEdu or 1)then br[#br+1]=j end
end
local b5=#br>0 and br or al
table.sort(b5,function(x,Q)return x.weeklyPay>Q.weeklyPay end)local s=b5[((d-1)%H(3,#b5))+1]local a5,a6=k.xy(m.cells[1])local cx=p(5,(math.abs(aG-a5)+math.abs(ba-a6))*5)local O=k.routeCost(m.cells[1])or(cx*3)local bx=(m.services and m.services[2]and m.services[2].open>0)and true or false
local e7=ab.id=='boom'and 220 or ab.id=='stable'and 120 or 40
ao[#ao+1]={cid=d,city=m,hex=m.cells[1],distKm=cx,econId=ab.id,econTag=ab.tag,count=#al,sample=s,hasUni=bx,score=e7+s.weeklyPay-T(O*0.8),}end
end
end
end
table.sort(ao,function(x,Q)return x.score>Q.score end)return ao
end
function l.findPromotion()local i=l.current;local c=a.person
if not i or not c or(i.weeksWorked or 0)<2 then return nil end
local dn=l.listVacancies(i.cid,nil,true)local s=nil
for y,j in ipairs(dn)do
if j.craftId==i.craftId and(l.role(j.roleId)[2]=='mil')==(l.role(i.roleId)[2]=='mil')and(j.tier or 1)>(i.tier or 1)and j.weeklyPay>i.weeklyPay then
local v=l.evaluate(c,j)if v and(not s or j.weeklyPay>s.weeklyPay)then s=j end
end
end
return s
end
function l.evaluate(c,r)if a.Politics and(a.Politics.mayorCid or 0)>0 then
return false,0,b('–ú—çDZ≈Q◊Ã*HO^.')end
if a.EduLaw and(a.EduLaw.prisonDays or 0)>0 then return false,0,b('ÏOCI‰.')end
if(c.health or 90)<q.cfg.healthHeavyLock and r.load==3 then
return false,0,b('˙Mw⁄EDZ30K ¡WS «[')end
if a.Maim then local cp=a.Maim.unfit(c,r.roleId,r.craftId,r.load);if cp then return false,0,b('˙: ')..cp..'.'end end
if(c.mil or 0)>=r.roleId and r.roleId>=116 then return true,99,b('˜AIˇUACE!')end
if(c.edu or 1)<r.reqEdu then
local eC=r.reqEdu==4 and b('ŒfKWiUNoQ (4/4)')
or r.reqEdu==3 and b('ŒfÍh/‡JˇZ(3/4)')or b('Œf ~=À  ÿ (2/4)')return false,0,b('˙: ')..eC
end
local V=r.tier==4 and 208 or r.tier==3 and r.reqEdu>=3 and 78 or r.tier==3 and 40 or 0
local c9=(c.weeksExp or 0)+p(0,t.age(c)-22)*26
if c9<V then
return false,0,b('˙M:DfC*Vˇ¡Dh=w')..(V-c9)end
local dL=t.craftLevel(c,r.craftId or 3)local bZ=t.brainy(r.craftId)and((c.stats and c.stats[4]or 5)*2)or(r.load or 1)>=3 and(c.stats and c.stats[1]or 5)or(c.stats and c.stats[3]or 5)
local eZ=H(35,B(p(c.skills and c.skills.work or 5,dL)*0.5)+bZ)local cC=H(25,(c.weeksExp or 0)*3)local d1=H(15,((c.edu or 1)-1)*5)local bE=(c.hasRec and 15 or 0)if c.vet and c.vet.w==1 and(r.craftId==24 or r.craftId==16)then bE=bE+8 end
local dB=D((c.stats and c.stats[5]or 5)*2-4,0,16)+D(T(a.Odds.fame(r.cid)/10),-8,6)
local e6=ae(r.cid*31+r.roleId,(a.elapsed or 0)+500,8)-4
if t.trait(c,'record')and(r.craftId==14 or r.craftId==16 or r.craftId==24 and r.roleId~=66)and(a.elapsed or 0)-(a.Past and a.Past.freed or 0)<1095 then
return false,0,b('˙M:CC≈HˆCˆ[DZN &‘[.')
end
local b9=r.craftId==9 or t.brainy(r.craftId)local db=(b9 and a.Items and a.Items.hasItem(4))and 6 or 0
local at=a.Goods and H(4,a.Goods.bonus('job'))or 0
if b9 and(c.weeksExp or 0)<26 then
if t.trait(c,'scar')then at=at-5 end
if t.trait(c,'deaf')and not(a.Items and a.Items.hasItem(16))then at=at-6 end
if t.trait(c,'record')then at=at-8 end
elseif t.trait(c,'record')and(c.weeksExp or 0)<26 then at=at-4 end
local bG=eZ+cC+d1+bE+dB+e6+db+at
if r.thresh>0 and bG<r.thresh then
local ch=bE==0 and b('s≈Q q~f[˘')or cC<12 and b('¯ ')or b('¯ ')
if b9 and db==0 then ch=ch..b('LJKW]ÍRˆ')end
return false,bG,b('¯ : ')..bG..b('   ')..r.thresh..'. '..ch..'.'end
return true,bG,b('¿&^tTH!')
end
function l.begin(c,d,eD)if a.noJob or l.current or a.rollHero(100)>eD then return false end
local s,aW
for y,r in ipairs(l.listVacancies(d,nil,true))do
if r.tier<=3 and l.evaluate(c,r)then
local E=t.craftLevel(c,r.craftId or 3)*2+(c.lastCraft==r.craftId and 30 or 0)+r.tier*4+a.rollHero(22)-(c.familyTier==3 and(c.edu or 1)>=2 and(r.load or 1)>=2 and 45 or 0)
if not aW or E>aW then s,aW=r,E end
end
end
if not s then return false end
local E=4+a.rollHero(D((t.age(c)-17)*12,6,180))l.current={cid=s.cid,roleId=s.roleId,craftId=s.craftId or 3,posTitle=s.title,tier=s.tier or 1,employer=s.employer,basePay=s.basePay or s.weeklyPay,
weeklyPay=s.weeklyPay,hireDay=(a.elapsed or 0)-E*7,shiftsDone=0,weeksWorked=E,load=s.load,leaveUntil=0,idle=0,raises=0}c.job,c.jobTitle=s.roleId,s.title..' ¬∑ '..s.employer
if E>=26 then c.hasRec=true end
Z.record(d,'jobs',s.title..' $'..s.weeklyPay..b('/'),s.employer,true)
a.log(b('–†'),b('ıZÔGw')..s.title..' ('..s.employer..', $'..s.weeklyPay..b('/).'))return true
end
function l.apply(r)local c=a.person
local v,y,N=l.evaluate(c,r)if not v then return false,N end
return q.tx(function()local eX=l.current and l.current.lastShiftDay
if l.current then l.quit(l.current.cid==r.cid and l.current.employer==r.employer)end
l.current={lastShiftDay=eX,cid=r.cid,roleId=r.roleId,craftId=r.craftId or 3,
posTitle=r.title,tier=r.tier or 1,employer=r.employer,basePay=r.basePay or r.weeklyPay,weeklyPay=r.weeklyPay,hireDay=a.elapsed or 0,shiftsDone=0,weeksWorked=0,load=r.load,leaveUntil=0,idle=0,raises=0,}c.job=r.roleId
c.jobTitle=r.title..' ¬∑ '..r.employer
Z.record(r.cid,'jobs',r.title..' $'..r.weeklyPay..b('/'),r.employer,true)a.lastMsg=b('ÏËw')..r.title..' ($'..r.weeklyPay..b('/)')if a.log then a.log(b('–†'),b('–£  : '..r.title..' ('..r.employer..', $'..r.weeklyPay..'/).'))end
return true
end),N
end
function l.quit(eU)local i=l.current;local c=a.person
if not i or not c then return 0 end
if not eU and a.EduLaw and a.EduLaw.onJobQuit then a.EduLaw.onJobQuit()end
local cz=B(i.weeklyPay*H(5,i.shiftsDone or 0)/5)c.cash=c.cash+cz
l.current=nil
c.job=nil;c.jobTitle=nil
l.pendingEvent=nil
a.dirty=true
return cz
end
function l.guardLeaveTown(J,cX)local i=l.current
local aP=J and k.S(J)or nil
if not i or aP==i.cid or(a.elapsed or 0)<(i.leaveUntil or 0)then
return cX()end
l.leaveCallback=cX
l.leaveDestName=k.shortPlace(J)a.err=nil
a.screen='job_leave'return false
end
local function dW()local i=l.current;local c=a.person
if not i or not l.leaveCallback then a.screen='map';return end
local d0=B(i.weeklyPay*H(5,i.shiftsDone or 0)/5)a.header(b('–†Ã*KNoA‘E“!'))a.card(8,72,464,128)a.bold(16,82,(i.posTitle or b('˜'))..' ('..i.employer..')',444,19)a.wrap(b('ı     —ç  ($'..i.weeklyPay..'/). ¯       '..l.leaveDestName..'  :'),114,444,21)a.btn(8,224,464,68,b('–£,  ¡ (+$'..d0..')  '),function()
local bL=l.leaveCallback;l.leaveCallback=nil
a.screen='map'q.tx(function()l.quit()end)bL()end)local cs=(i.weeksWorked or 0)>=1 or(i.tier or 1)>=2 or c.hasRec
a.btn(8,304,464,68,cs and b('ıHﬁdPY^ 7K‹L H')
or b('˙ ‚ÄîOyBN]OTDhJ'),function()if not cs then a.err=b('˙IÃ*Z”d 1DhˆKﬁM');return end
local bL=l.leaveCallback;l.leaveCallback=nil
a.screen='map'q.tx(function()i.leaveUntil=(a.elapsed or 0)+7 end)bL()end)a.btn(8,384,464,64,b('˙ÿHeA‘EZ(ÔUHO’)'),function()l.leaveCallback=nil;a.screen='place'end)end
function l.workShift(cf)
local i=l.current;local c=a.person
if not i or not c then return 0,false end
if i.lastShiftDay==a.elapsed then return 0,nil end
if a.Trip and a.Trip.away()and not a.Trip.cur.f then return a.Trip.shift(),nil end
if(a.elapsed or 0)<(i.leaveUntil or 0)and k.S(a.hero)~=i.cid then
return 0,nil
end
local f=k.Cities()[i.cid]if not f or f.ghost or k.S(a.hero)~=i.cid then
l.quit()return 0,b('–£]fp∆’ (∆ANŒJrA‘E◊Ã)')end
i.lastShiftDay=a.elapsed
if((c.chronic or 0)>0 or t.trait(c,'lungs'))and i.load==3 and a.rollHero(100)<=10 then
c.illness=p(c.illness or 0,1)return 0,b('¿&RÚﬁBJA ˘Z‚ÄîCÔ+BN@+!')end
local bq=(i.load==1 and 3 or i.load==2 and 5 or 7)+(cf=='hard'and 2 or 0)local bH=bq*8-(a.Items and a.Items.shiftRelief and a.Items.shiftRelief(i)or 0)
if t.trait(c,'lame')and i.load>=2 then bH=bH+6 end
if c.energy-bH<q.cfg.energyStop then
return 0,b('˜=TLGˇUZ‚ÄîCÔ+PÿTy+Kﬁ!')end
c.energy=p(0,c.energy-bH)c.stress=D((c.stress or 0)+(cf=='hard'and 12 or 6)+((i.tier or 1)>=3 and 2 or 0),0,100)
local ef=(c.stress or 0)>=q.cfg.burnoutStress and 0.5 or(cf=='mentor'and 1.5 or 1.0)local bn=i.craftId or 3
local e8=a.Items and((bn<=7 and a.Items.hasItem(5))or(bn==6 and a.Items.hasItem(6)))and 1 or 0
local aH=t.craftLevel(c,bn)local az=p(1,B(2*ef))+e8
if aH>=40 and a.rollHero(100)>(aH>=70 and 30 or 55)then az=0 end
t.gainCraft(c,bn,az)i.weeklyPay=l.effectivePay(c,i.basePay or i.weeklyPay,i.craftId or 3)i.shiftsDone=(i.shiftsDone or 0)+1
if(i.craftId==15 or i.craftId==16)and a.Politics and a.Politics.addFame then
a.Politics.addFame(i.cid,i.roleId==23 and 2 or 1)end
a.hour=H(22,(a.hour or 8)+8)local cQ=a.elapsed or 0
if a.weekday()==3 and not l.pendingEvent and(cQ-(l.lastEventDay or-30))>=20 and a.rollHero(100)<=40 then
l.lastEventDay=cQ
local bs=p(5,B(i.weeklyPay*0.16))
local bw=p(2,B(bs*0.5))local aS=(((l.lastEventIdx or 1)-1+a.rollHero(8))%9)+1
l.lastEventIdx=aS
if aS==1 then
l.pendingEvent={title=b('˜EÀpM^iÂR'),desc=b('¿ ˇ  ('..i.employer..'). ¯  ˆ    (+$'..bs..'),    ¡  .'),opts={{b('ı  (+$'..bs..', -'..(bq*2)..' , +7 .)'),function()
q.tx(function()c.cash=c.cash+bs;c.energy=p(0,c.energy-bq*2);a.hour=20
c.stress=D((c.stress or 0)+7,0,100);c.hasRec=true;l.pendingEvent=nil
end)end},{b('¿ 1  (+$'..bw..',   ¡)'),function()
q.tx(function()c.cash=c.cash+bw;c.energy=p(0,c.energy-bq)c.stress=D((c.stress or 0)+3,0,100);l.pendingEvent=nil
end)end},{b('˙MXHeLiœAq'),function()q.tx(function()l.pendingEvent=nil end)
end},}}elseif aS==2 then
l.pendingEvent={title=b('˙„UC*¡I'),desc=b('ı '..i.employer..'   . –ï    ‚Äî  ,      .'),
opts={{b('ı —Ñ (+4  , ˘, +5 .)'),function()q.tx(function()t.gainCraft(c,i.craftId or 3,4);c.hasRec=true
c.stress=D((c.stress or 0)+5,0,100);l.pendingEvent=nil
end)
end},{b('¿   (+2  )'),function()q.tx(function()t.gainCraft(c,i.craftId or 3,2);l.pendingEvent=nil end)end},{b('√U€He G=~C]Ó≈'),function()q.tx(function()l.pendingEvent=nil end)
end},}}elseif aS==3 then
local bS=p(4,B(i.weeklyPay*0.12))l.pendingEvent={title=b('–ëIABœ / ˙MAﬁ¡ '),desc=b('¿    . –ï  ‚Äî  —Ñ ˆ   $'..bS..';    ‚Äî  .'),opts={{b('–ò  (-14 , +3  ,  +$'..bw..')'),function()
q.tx(function()c.energy=p(0,c.energy-14);c.cash=c.cash+bw
t.gainCraft(c,i.craftId or 3,3);l.pendingEvent=nil
end)end},{b('˛   ˘ (+4 .)'),function()q.tx(function()c.stress=D((c.stress or 0)+4,0,100);l.pendingEvent=nil end)
end},{b('–ê ¡ (  -$'..bS..')'),function()q.tx(function()if a.rollHero(100)<=55 then c.cash=p(0,c.cash-bS)end
l.pendingEvent=nil
end)end},}}elseif aS>=5 then
local function ac(f)
return function()q.tx(function()c.cash=p(0,c.cash+(f.cash or 0));c.energy=D(c.energy+(f.en or 0),0,100)c.stress=D((c.stress or 0)+(f.st or 0),0,100);c.mood=D((c.mood or 60)+(f.mood or 0),0,100)c.health=D(c.health+(f.hp or 0),1,100)if f.skill then t.gainCraft(c,i.craftId or 3,f.skill)end
if f.rec then c.hasRec=true end
if f.fame and a.Politics then a.Politics.addFame(i.cid,f.fame)end
if f.trust then for y,m in ipairs(Z.contacts)do if m.cid==i.cid then m.trust=D((m.trust or 20)+f.trust,0,100)end end end
l.pendingEvent=nil
end)end
end
local ek=i.load>=2
local di={[5]={b('√NM ÛW@'),b('˝uBÿV€RN›oONHF–õˆÒIˆeLœÊ ”Œ.'),{b('–ò   (+6 , +6 )'),ac{st=6,trust=6,cash=3}},
{b('˛  ¡  (+$4)'),ac{cash=4,trust=-3}},{b('¿  (+3 )'),ac{st=3}}},[6]={ek and b('ﬂUOIUe')or b('˝ ¡'),b('–ßWÁ ⁄DZ≈Q◊Ã*HF˜f¡◊T^⁄p÷H.'),
{b('˜“YHpK] (-16CVq~f[˘)'),ac{en=-16,rec=true,trust=5}},{b('¿    (-6 , +4 )'),ac{en=-6,trust=4}},{b('˛YH G=~C]¡ (-4tN)'),ac{trust=-4}}},
[7]={b('¿ENMLiI'),b('–òGCI@QPOM^jRFﬂÂ=UC≈&^Au.'),{b('˜  (+6 , +8 )'),ac{fame=6,st=8}},
{b('˙  (+2 )'),ac{st=2}},{b('¿  (+$5, -3 )'),ac{cash=5,trust=-3}}},[8]={b('¿IUAÍyœÁ'),b('˜SﬁÔÂˆ ˆyF˜»@ˆeO $3VXI◊TAÿ@H.'),
{b('˙ÿHetÍ˘ (-$3V-10CV-12DN)'),ac{cash=-3,en=-10,st=-12,mood=8,trust=5}},{b('√ŒH^ƒu (-$3V-5DN)'),ac{cash=-3,st=-5,trust=2}},
{b('¿   (+6 )'),ac{en=6,trust=-1}}},[9]={b('¯C*T,ÓBIÙY'),b('¿&ÁJÓÙ’,LDGDZ+QVMC∆◊Ã*HF–òR«˘ Gÿ.'),
{b('–†  (-12 , +5 )'),ac{en=-12,skill=5}},{b('–£  (-5 , +2 )'),ac{en=-5,skill=2,trust=2}},{b('–†Ã*HO-ÿE'),ac{}}},
}local aj=di[aS]l.pendingEvent={title=aj[1],desc=aj[2],opts={aj[3],aj[4],aj[5]}}else
l.pendingEvent={title=b('–†˘hW‰U^◊Ã '),desc=b('ı ,   ˘  ˚'..i.employer..'¸. ˙—Ñ ¡ ,     ˘ˆ!'),opts={{b('ı ˆ (-12 ,   +$3/!)'),function()q.tx(function()c.energy=p(0,c.energy-12)
if(i.raises or 0)<3 then i.basePay=(i.basePay or i.weeklyPay)+3;i.raises=(i.raises or 0)+1 end
i.weeklyPay=l.effectivePay(c,i.basePay,i.craftId or 3)a.log(b('˝'),b('–†˘ ! ¯ : $'..i.weeklyPay..'/.'))
l.pendingEvent=nil
end)end},{b('¿   (+  )'),function()q.tx(function()c.mood=D((c.mood or 60)+8,0,100)for y,m in ipairs(Z.contacts)do if m.cid==i.cid then m.trust=D((m.trust or 20)+6,0,100)end end
l.pendingEvent=nil
end)end},{b('¯…@He (ÎC)'),function()q.tx(function()l.pendingEvent=nil end)end},}}end
return 1,'event'end
return 1,nil
end
function l.closePayWeek(z)local i=l.current;local c=a.person
if not i or not c then return 0 end
local ey=a.weekTempo=='hard'and 1.15 or a.weekTempo=='mentor'and 0.90 or 1.0
local bQ=i.shiftsDone or 0
local X=B(i.weeklyPay*H(6,bQ)/5*ey)if X>0 and a.EduLaw and a.EduLaw.garnish then X=X-a.EduLaw.garnish(X)end
X=p(0,X-(i.owed or 0));i.owed=nil
c.cash=c.cash+X
i.shiftsDone=0
if bQ==0 then
if(a.elapsed or 0)-(i.hireDay or 0)>=6 and(a.elapsed or 0)>(i.leaveUntil or 0)then
i.idle=(i.idle or 0)+1
if i.idle>=2 then
a.log(b('–†'),b('–£  : '..i.employer..'.'))
if z then z.stopReason=b('ıui]JJ:KÁDhJd hTCf.')end
l.quit()end
end
return X
end
i.idle=0
if bQ<3 then return X end
i.weeksWorked=(i.weeksWorked or 0)+1
c.weeksExp=(c.weeksExp or 0)+1
if i.weeksWorked%4==0 then c.hasRec=true end
if c.stats then
local C=i.load==3 and 1 or i.load==2 and 2 or((i.craftId or 0)==16 or(i.craftId or 0)==15)and 5 or t.brainy(i.craftId)and 4 or 3
local bp=c.stats[C]or 5
a.Odds.xp(3);a.Odds.grow(C,bp<5 and 16 or bp<7 and 8 or 4)end
if i.weeksWorked==4 then
Z.addContact(b('ﬂÿU ')..P.mayor({originId=i.cid+3}),i.employer,i.cid,10)end
if a.Events and a.Events.onPayWeek then a.Events.onPayWeek(i,z)end
return X
end
local function dX()local d=k.S(a.hero);local f=k.city(a.hero);local c=a.person
if not d or not f then a.screen='place';return end
local ab=P.econState and P.econState(f)or{id='stable',tag=b('˜')}a.header(b('–†'),k.title(f)..' ¬∑ '..ab.tag)a.tabs({b('–†¡'),b('˝'),b('–†'),b('–ì')})
local aO=a.filter or 1
if aO==4 then
a.bold(16,208,b('–òCÁ ÌQw“CuLˇ ˆ“'),448,18)local ao=l.findRegionalLeads(d,nil)if#ao==0 then
a.wrap(b('ıdJÛ‘E[Cu œ” ‚ÄîÓÊ«À^ÃEABq∆ﬁÔ„T.'),238,444,20)
else
local x,Q=a.pager(716,H(#ao,15),5)for R=x,Q do
local aa=ao[R];local h=236+(R-x)*95
local fa=aa.hasUni and b(' ¬∑ ı–£–ó')or''a.card(8,h,464,88)a.bold(16,h+7,k.title(aa.city)..' ['..aa.econTag..'] ¬∑ ~'..aa.distKm..b(' ')..fa,322,17)
a.text(16,h+34,aa.sample.title..' ¬∑ $'..aa.sample.weeklyPay..b('/'),322,16)a.text(16,h+58,aa.sample.employer..b('zAMw')..aa.count,322,16)a.btn(338,h+18,124,52,b('ı  >'),function()a.sel=aa.hex;a.screen='trip'
end)end
end
a.bottom(a.go('place'))return
end
if l.current then
local i=l.current
local dK=t.craftLevel(c,i.craftId or 3)local dJ=t.craftWageBonusPct(c,i.craftId or 3)local bf=l.findPromotion()a.card(8,204,464,88)a.bold(16,208,(i.posTitle or c.jobTitle or b('–†'))..' ¬∑ '..l.tierLabel(i.tier or 1),320,16)
a.text(16,232,i.employer..' ¬∑ $'..i.weeklyPay..' (+'..dJ..'%)',320,16)local bF,bV=a.Runs and a.Runs.mode(),a.Hands and a.Hands.kind(i)and a.Hands.take
if bF then a.btn(8,296,bV and 228 or 464,46,a.Runs.cur and b('ı ')or bF=='call'and b('ı')or b('–†'),a.go('run'))end
if bV then a.btn(bF and 244 or 8,296,bF and 228 or 464,46,a.Hands.ready()and b('–¢«TKW')or b('–¢«TKW:O‰'),bV)end
a.text(16,256,t.craftName(i.craftId)..': '..dK..'/100 ¬∑ '..b('˜ ')..i.shiftsDone..'/5',320,15)
if bf then
a.btn(334,206,130,40,b('¿'),function()a.confirm(b('¿&HOÕU?'),bf.title..' ¬∑ $'..bf.weeklyPay..b('/hF˜uiAu $')..i.weeklyPay..'.',function()local v,F=l.apply(bf);a.err=not v and F or nil
end,b('¿'))end)end
a.btn(334,bf and 248 or 226,130,40,b('–£]JHe'),function()a.confirm(b('–£]JHe?'),i.employer..'. '..b('ÏOoZI¡pﬁIÃ*ÀCfLPÿQrd ÛW@.'),function()
q.tx(function()l.quit()end)end,b('–£]JHe'))end)end
local al=l.listVacancies(d,aO)local cd=l.current and 350 or 204
local eL=T((712-cd)/80)local cE,er=a.pager(716,#al,eL)local eF=a.pageMax
local d2={'–ì—Ä–∞–º–æ—Ç–∞','–®–∫–æ–ª–∞','–ö–æ–ª–ª–µ–¥–∂','–í–£–ó'}
local d3={'Basic','School','College','Univ.'}for C=cE,er do
local j=al[C]if j then
local h=cd+(C-cE)*80
a.card(8,h,464,74)local ds=(j.bonusPct or 0)>0 and(' (+'..j.bonusPct..'%)')or''local d5=(a.ru and d2 or d3)[j.reqEdu or 1]
a.bold(16,h+6,j.title..' ¬∑ $'..j.weeklyPay..b('/')..ds,322,17)local es=j.load==3 and b('¡')or j.load==2 and b('+ÓÌ')or b('')a.text(16,h+29,j.employer..' ¬∑ '..es,322,16)a.text(16,h+50,b(': ')..d5..' ¬∑ '..t.craftName(j.craftId),322,16)
a.btn(340,h+12,122,50,b('–£REŸe'),function()local v,N=l.apply(j)a.err=not v and N or nil
end)end
end
if eF>1 then
elseif#al<=1 then
local ah=cd+(#al*80)+8
if#al==0 then
a.wrap(b('ı —ç       —Ñˆ ('..ab.tag..'). ˙—ä      :'),ah,444,20)ah=ah+70
else
a.bold(16,ah,b('ı ÌQB ‚Äîd=ÕAMiÒh:'),448,16)ah=ah+26
end
local ao=l.findRegionalLeads(d,aO)for R=1,H(2,#ao)do
local aa=ao[R]if ah+76<=712 then
a.card(8,ah,464,72)a.bold(16,ah+6,k.title(aa.city)..' ['..aa.econTag..'] ¬∑ ~'..aa.distKm..b(' '),320,16)a.text(16,ah+34,aa.sample.title..' ¬∑ $'..aa.sample.weeklyPay..b('/'),320,15)
a.btn(336,ah+11,126,50,b('–ï >'),function()a.sel=aa.hex;a.screen='trip'end)ah=ah+78
end
end
end
a.bottom(a.go('place'))end
function l.pack()local i=l.current
if not i then return''end
return table.concat({i.cid,i.roleId,a7(i.employer),i.weeklyPay,i.hireDay,i.shiftsDone,
i.weeksWorked,i.load,i.craftId or 3,i.basePay or i.weeklyPay,a7(i.posTitle or''),i.tier or 1,i.leaveUntil or 0},':')end
function l.unpack(ad)l.current=nil;l.pendingEvent=nil;l.leaveCallback=nil
if not ad or ad==''then return end
local c={}for u in(ad..':'):gmatch('([^:]*):')do c[#c+1]=u end
if#c>=8 and c[1]~=''then
local c1=tonumber(c[2])or 1
local K=aZ[c1]or aZ[1]local cW=(c[11]and c[11]~='')and bk(c[11])or b(K[4],K[5])l.current={cid=tonumber(c[1]),roleId=c1,employer=bk(c[3]),weeklyPay=tonumber(c[4]),hireDay=tonumber(c[5]),shiftsDone=tonumber(c[6]),
weeksWorked=tonumber(c[7]),load=tonumber(c[8]),craftId=tonumber(c[9])or K[10]or 3,basePay=tonumber(c[10])or tonumber(c[4]),posTitle=cW,tier=tonumber(c[12])or K[3]or 1,leaveUntil=tonumber(c[13])or 0,}if a.person then
a.person.job=l.current.roleId
a.person.jobTitle=cW..' ¬∑ '..l.current.employer
end
end
end
a.Jobs=l
q.reg('jobs_career',{workShift=l.workShift,closePayWeek=l.closePayWeek,quit=l.quit,guardLeaveTown=l.guardLeaveTown,pack=l.pack,extra=function()local i=l.current or{}
return{ed=l.lastEventDay,ei=l.lastEventIdx,sd=i.lastShiftDay,idle=i.idle,raises=i.raises,ow=i.owed}end,setExtra=function(u)l.lastEventDay,l.lastEventIdx=u.ed or-30,u.ei or 0
if l.current then l.current.lastShiftDay,l.current.idle,l.current.raises=u.sd,u.idle or 0,u.raises or 0;l.current.owed=u.ow end
end,unpack=l.unpack,deal_cards=function(ai)if l.current then
ai[#ai+1]={(l.current.posTitle or b('–†'))..': $'..l.current.weeklyPay..b('/ (')..l.current.shiftsDone..'/5)',a.go('jobs')}end
end,screens={jobs=dX,job_leave=dW},
})
end
do
local a=q.V
local T,H,p,B,D=q.math.fl,q.math.min,q.math.max,q.math.round,q.math.clamp
local b,a7,bk,ae=a.L,a.esc,a.unesc,a.roll
local k,P,Z,t,a_=a.World,a.Civic,a.Know,a.Hero,a.Store
local n={vehicles={},
activeVid=0,hitchKey=nil,hitchRes=nil,}local function c2(aF)local s=0
for _=1,6 do
local bd=k.near(aF,_)local K=bd and k.road(aF,bd)if K then
local c_=type(K)=='number'and k.Roads()[K]or type(K)=='table'and K or nil
local cu=c_ and(tonumber(c_[3])or 1)or 1
if cu>s then s=cu end
end
end
return s
end
local function cb(bX,eW,J,ev)local ed,e4=a.hero,a.elapsed*24+(a.hour or 8)local v,z=a.Week.travel(bX,eW)if not v then return false end
a.hero,a.sel,a.center=J,J,J
if a.Items then a.Items.onHexEnter(J)end
n.syncHere()k.updateRoutes()local d=k.S(J)if d then Z.onArrive(d);if a_ then a_.swapActiveTown(d)end;a.screen='place'else a.screen='map'end
if z and z.stopReason then a.err=z.stopReason end
if a.Trip then a.Trip.met(bX)end
if a.Body and not(a.Runs and a.Runs.quiet)then a.Body.road(bX)end
if a.Way and not(a.Runs and a.Runs.quiet)then a.Way.roll(ev,ed,J,e4)end
return true
end
n.ride=cb
local function em(aF)if k.W(aF)~=nil then return true end
for _=1,6 do
local bd=k.near(aF,_)if bd and k.W(bd)~=nil then return true end
end
return false
end
function n.syncHere()local ei=a.Items and a.Items.hasItem(8)or false
local cI=false
local cm=false
if n.activeVid>0 then
local j=n.getVehicle(n.activeVid)
if not j or j.hex~=a.hero then n.activeVid=0 end
end
for y,j in ipairs(n.vehicles)do
if j.hex==a.hero then
if n.activeVid==0 and j.cond>0 then n.activeVid=j.id end
if j.kind=='boat'and j.cond>0 then cI=true end
if j.id==n.activeVid and j.cond>0 then
if j.kind=='car'and(j.fuel or 0)>0 then cm=true end
end
end
end
a.boat=ei or cI
a.car=cm
end
function n.getVehicle(aY)for y,j in ipairs(n.vehicles)do if j.id==aY then return j end end
return nil
end
function n.vehiclesAt(aF)
local w={}for y,j in ipairs(n.vehicles)do if j.hex==aF then w[#w+1]=j end end
return w
end
function n.cargoBonus()local j=n.getVehicle(n.activeVid)if not j or j.hex~=a.hero or j.cond<=0 then return 0,0 end
if n.spec and j.m then local G=n.spec(j);return G[11],G[12]end
if j.kind=='car'then return 120,180 end
if j.kind=='cart'then return 60,90 end
if j.kind=='boat'then return 50,80 end
return 0,0
end
function n.buyVehicle(an,aX)local d=k.S(a.hero);local f=k.city(a.hero);local c=a.person
if not d or not f or f.ghost or not c then return false,b('¯')end
if an=='car'then
if not aX and a.year<1930 then return false,b('–êGWÀﬁ÷@ˆeC 1930 .')end
if aX and a.year<1922 then return false,b('sNÛÀj ˇ¡DQ')end
if not aX and f.class<2 then return false,b('¯f‘EÊ«‹')end
end
local b6=an=='cart'and 38 or an=='boat'and 46 or(aX and 145 or 320)if c.cash<b6 then return false,b('¯ ')..a.dollars(b6)end
return q.tx(function()c.cash=c.cash-b6
local aY=1
for y,j in ipairs(n.vehicles)do aY=p(aY,j.id+1)end
n.vehicles[#n.vehicles+1]={id=aY,kind=an,hex=a.hero,cond=aX and 5 or 9,fuel=an=='car'and(aX and 8 or 20)or 0,}n.activeVid=aY
n.syncHere()return true
end)end
function n.refuelOrRepair(j)local c=a.person
if not j or not c then return false end
local aV=n.tank and n.tank(j)or 20
if j.kind=='car'and(j.fuel or 0)<aV then
if c.cash<5 then return false,b('¯T $5^ GJ]')end
return q.tx(function()c.cash=c.cash-5;j.fuel=aV;n.syncHere();return true end)end
if j.cond<9 then
local cK=a.Items and a.Items.hasItem(9)local O=cK and 0 or n.fixCost and n.fixCost(j)or 14
if c.cash<O then return false,b('¯ÀpÂRLJ $')..O end
return q.tx(function()if cK then a.Items.bag[9]=a.Items.bag[9]-1;if a.Items.bag[9]<=0 then a.Items.bag[9]=nil end
else c.cash=c.cash-O end
j.cond=H(10,j.cond+4)n.syncHere()return true
end)end
return false
end
function n.driveTo(J)return a.Way.start('ride',J)end
n.roadClass,n.shore=c2,em
function n.listTickets(aD,ay)
local au,aB=k.Cities()[aD],k.Cities()[ay]if not au or not aB or au.ghost or aB.ghost or aD==ay then return{}end
local fh,fj=k.xy(au.cells[1]);local fi,fk=k.xy(aB.cells[1])local aq=p(1,math.abs(fh-fi)+math.abs(fj-fk))local w={}if au.roadNet and au.roadNet==aB.roadNet and aq<=45 then
local bg=ae(aD*13+ay,(a.elapsed or 0)+101,6)-1
local a9=p(2,B(aq*(a.year>=1955 and 0.45 or 0.75)))local b4=a9>10
local a8=p(3,B(aq*0.45))+(b4 and 4 or 0)w[#w+1]={mode='bus',tag=b4 and b('˜ÓyS')or b('˛'),
title=b('–úSEU q'),fare=a8,hours=a9,overnight=b4,seats=bg,toCid=ay}end
if au.railNet and au.railNet==aB.railNet then
local ec=not au.station or not aB.station
if ec then
w[#w+1]={mode='freight',tag=b('–ì«@AQM'),
title=b('–ñ/AQM (G=~ G@ÀÒÿ)'),fare=0,hours=0,seats=-1,toCid=ay}else
local bg=ae(aD*19+ay,(a.elapsed or 0)+202,8)local a9=p(1,B(aq*(a.year>=1955 and 0.28 or 0.40)))local a8=p(5,B(aq*0.70))
w[#w+1]={mode='rail',tag=b('–ëRqOCÕ'),title=b('¿u»O'),fare=a8,hours=a9,overnight=a9>12,seats=bg,toCid=ay}end
end
if a.year>=1938 and au.class>=3 and aB.class>=3 and aq>=10 then
local bg=ae(aD*29+ay,(a.elapsed or 0)+303,5)-1
local a8=p(18,B(aq*1.65))w[#w+1]={mode='air',tag=b('–ëRqS'),title=b('–ê'),fare=a8,hours=p(1,B(aq*0.12)),overnight=false,seats=bg,toCid=ay
}end
return w
end
function n.buyTicket(I)local c=a.person
if not I or I.seats<=0 then return false,b('–úR^CSDQ')end
if c.cash<I.fare then return false,b('¯Z@*QKf^dQ')end
return q.tx(function()
c.cash=c.cash-I.fare
local dy=ae(I.toCid*41,(a.elapsed or 0)+(a.hour or 8),100)if I.mode=='air'and dy<=10 then
c.cash=c.cash+I.fare
a.Week.travel(1)return false,b('–†ﬁf¡L-XOS ‚ÄîKfpdQAIˇfOTHˆ!')end
local dS=k.Cities()[I.toCid]c.energy=p(0,c.energy-H(16,p(2,I.hours)))cb(I.hours,'ride',dS.cells[1],I.mode)return true
end)end
function n.checkHitchhike()
local c3=c2(a.hero)if c3<=0 and not k.city(a.hero)then
return false,b('–ó“rDQ›‰tEKOG.')end
if(a.hour or 8)>=21 then return false,b('¯ˆ^ ID~SF–õÕ^œÓy.')end
local cO=table.concat({a.hero,a.elapsed or 0,a.hour or 8},':')if n.hitchKey==cO then
return n.hitchRes.ok,n.hitchRes.msg,n.hitchRes.destHex
end
local c=a.person
local d8=a.year<1925 and 18 or a.year<1950 and 34 or a.year<1990 and 52 or 36
local eR=c3*10
local dC=((c.stats and c.stats[5]or 5)-5)*4
local dt=t.curVolume(c)>35 and-18 or 0
local bM=D(d8+eR+dC+dt,5,85)local K=ae(a.hero*17+(a.hour or 8)*7,(a.elapsed or 0)+911,100)local v=K<=bM
local J=nil
if v then
local aE,be=k.city(a.hero),{}for d,m in ipairs(k.Cities())do
if not m.ghost and d~=k.S(a.hero)and(not aE or aE.roadNet==m.roadNet)then
local aM=k.routeSteps(m.cells[1])if aM and aM>=2 and aM<=10 then be[#be+1]=m.cells[1]end
end
end
for y,ak in ipairs(be)do if ak==a.sel then J=ak end end
J=J or be[ae(a.hero*23,(a.elapsed or 0)*24+(a.hour or 8),p(1,#be))]if not J then v=false end
end
local N=v and(b('˙ÿTÙeAo=t ')..k.shortPlace(J))
or b('√·GƒuDG∆PÿTÙe (≈TO⁄[HChˆˇƒu).')n.hitchKey=cO
n.hitchRes={ok=v,msg=N,destHex=J}return v,N,J
end
local function cH(J,bv)
if a.Jobs and a.Jobs.guardLeaveTown then a.Jobs.guardLeaveTown(J,bv)else bv()end
end
local function dY()local c=a.person;local d=k.S(a.hero);local f=k.city(a.hero)n.syncHere()a.header(b('˛'),k.shortPlace(a.hero))
a.tabs({b('˝'),b('–¢'),b('–ê')})if a.filter==1 then
local aP=k.S(a.sel)if not d then
a.wrap(b('˝u H G=~AOyU.'),216,444,26)elseif not aP or aP==d then
a.bold(16,210,b('˝[jTiHﬁˆ[:'),448,19)local aJ={}for W,m in ipairs(k.Cities())do
if W~=d and not m.ghost then
local s
for y,I in ipairs(n.listTickets(d,W))do if I.seats>=0 and(not s or I.fare<s.fare)then s=I end end
if s then aJ[#aJ+1]={m,s}end
end
end
table.sort(aJ,function(u,h)return u[2].fare<h[2].fare end)if#aJ==0 then a.wrap(b('˙ˆ[D„SDZ”oF˙ÿˆeO»,C] ILtEÌB~.'),248,444,26)end
local x,Q=a.pager(716,#aJ,7)for C=x,Q do
local m,I=aJ[C][1],aJ[C][2]local h=242+(C-x)*67
a.card(8,h,464,62,function()a.sel=m.cells[1];a.page=1 end)a.bold(16,h+7,k.title(m),330,20)a.text(16,h+35,I.title..' ¬∑ ~'..I.hours..b(' ')..' ¬∑ '..k.title(k.Countries()[m.country]),340,16)
a.bold(366,h+18,b(' $')..I.fare,96,20,true)end
else
a.bold(16,212,b('˛ . ')..k.title(k.Cities()[aP]),290,21)a.btn(320,206,152,42,b('˛«ZSE['),function()a.sel=a.hero end)local bA=n.listTickets(d,aP)
if#bA==0 then
a.wrap(b('¿≈SÒˇUDQw—çœjÿ∆CXÀtESLJ q=ÈF–úTBÎHAK«S‘E“.'),262,444,26)end
for R,I in ipairs(bA)do
local h=258+(R-1)*96
a.card(8,h,464,88)a.bold(16,h+8,I.title,316,20)if I.seats<0 then
a.text(16,h+42,b('¿u»dyGDQ'),316,18)else
a.text(16,h+36,'$'..I.fare..' ¬∑ '..b('  ')..I.hours..b(' ')..(I.overnight and b(',CÓyS')or''),316,18)
a.text(16,h+60,I.seats>0 and(b(']ÃÀjRw')..I.seats)or b('+CSjRDQ'),316,17)if I.seats>0 then
a.btn(334,h+16,128,56,b('˝'),function()cH(k.Cities()[I.toCid].cells[1],function()local v,N=n.buyTicket(I)
if not v then a.err=N end
end)end)end
end
end
end
elseif a.filter==2 then
local aE=n.vehiclesAt(a.hero)local h=208
local x,Q=a.pager(716,#aE,2)for R=x,Q do
local j=aE[R]local aV=n.tank(j)a.card(8,h,464,162)a.bold(16,h+7,n.name(j)..(j.id==n.activeVid and b('z hQ^∆')or''),448,20)
a.text(16,h+33,b(' ')..j.cond..'/10'..(j.kind=='car'and(b('z GJ] ')..j.fuel..'/'..aV)or'')..b(' ¬∑  +')..n.spec(j)[11]..b(' '),448,17)local u,ap=14,h+56
local function aU(eq,bv)a.btn(u,ap,148,46,eq,bv);u=u+152;if u>400 then u,ap=14,ap+52 end end
if j.kind=='car'and j.fuel<aV then aU(b('–ë $5'),function()n.activeVid=j.id;local v,F=n.refuelOrRepair(j);a.err=not v and F or nil end)end
if j.cond<9 then
if d then aU(b('˜ $')..n.fixCost(j),function()a.Fix.service(j)end)end
if j.kind=='boat'or not d then if a.Items.hasItem(9)and(j.kind~='car'or j.fuel>=aV)then aU(b('–ò '),function()local v,F=n.refuelOrRepair(j);a.err=not v and F or nil end)end end
if j.kind~='boat'then aU(b('˜ ¬∑ 2 '),function()a.Fix.garage(j)end)end
end
if j.id~=n.activeVid then aU(b('–ïH^∆'),function()q.tx(function()n.activeVid=j.id;n.syncHere();k.updateRoutes()end)end)end
if d then
aU(b('¿ $')..n.value(j),function()a.confirm(b('¿E[Hw')..n.name(j)..'?',b('ÏOoZ')..a.dollars(n.value(j))..'.',function()a.Market.sellVehicle(j)end,b('¿'))
end)end
h=h+170
end
if#aE==0 then h=a.wrap(b('–ó“rAÕS I*DQF–ú+ ¡ *V“… ¡PÿÙJ.'),212,444,24)+8 end
if d and f and not f.ghost then
a.btn(8,574,464,62,b('–†T:jÀ,O]»VW»'),a.go('cars'))
end
if#n.vehicles>#aE then a.btn(8,644,464,62,b('–ì“Pÿ=T:jjÿ'),a.go('spots'))end
else
local v,N,J=n.checkHitchhike()local h=a.wrap(N,216,444,26)if v and J then
a.btn(8,h+16,464,64,b('˜HAO’t ')..k.shortPlace(J),function()
cH(J,function()q.tx(function()t.gainCraft(c,8,0)cb(H(12,p(2,(k.routeSteps(J)or 3))),'ride',J,'lift')end)end)end)h=h+80
end
a.btn(8,h+16,464,64,b('–ñ[H^PÃ‡Zˇ¡ƒu'),function()
if a.Week.spend(60)then c.energy=p(0,c.energy-3)end
end)end
a.bottom(a.go(d and'place'or'map'))end
function n.tripOptions(fl)n.syncHere()local j=n.getVehicle(n.activeVid)if j and j.hex==a.hero and j.cond>0 then
local b3=b('–ï: ')..n.name(j)
a.btn(8,H(600,fl+8),464,62,b3,function()local c5=function()local v,F=n.driveTo(a.sel)if not v then a.err=F end
end
if a.Jobs and a.Jobs.guardLeaveTown then a.Jobs.guardLeaveTown(a.sel,c5)else c5()end
end)return true
end
end
function n.pack()
local ck={}for y,j in ipairs(n.vehicles)do
ck[#ck+1]=table.concat({j.id,j.kind,j.hex,j.cond,j.fuel or 0},':')end
return n.activeVid..'|'..table.concat(ck,',')..'|'end
function n.unpack(ad)n.vehicles,n.activeVid={},0
if not ad or ad==''then return end
local dq,fb=ad:match('^(%d+)|([^|]*)|(.*)$')n.activeVid=tonumber(dq)or 0
for bi in(fb or''):gmatch('[^,]+')do
local W,eo,aG,dG,ea=bi:match('^(%d+):([^:]+):(%d+):(%d+):(%d+)$')if W then
n.vehicles[#n.vehicles+1]={id=tonumber(W),kind=eo,hex=tonumber(aG),cond=tonumber(dG),fuel=tonumber(ea)}
end
end
n.syncHere()end
a.Transit=n
q.reg('transit',{syncHere=n.syncHere,cargoBonus=n.cargoBonus,tripOptions=n.tripOptions,pack=n.pack,unpack=n.unpack,screens={transit=dY,},})
end
do
local a=q.V
local T,H,p,B,D=q.math.fl,q.math.min,q.math.max,q.math.round,q.math.clamp
local b,ae=a.L,a.roll
local k,P,Z,t=a.World,a.Civic,a.Know,a.Hero
local e={fame={},old={},mayorCid=0,termWeeksLeft=0,cityTax={},
treasury={},approval={},lastSpeechDay=-9,lastAdsDay=-9,lastRunDay=-999,acts={},lastDecree={},lastActionMsg=nil,}function e.getFame(d)return(d and e.fame[d])or 0 end
function e.addFame(d,am)if not d then return 0 end
if(am or 1)>1 and a.Odds and a.Odds.has('name')then am=B(am*1.5)end
e.fame[d]=D((e.fame[d]or 0)+(am or 1),-100,100)return e.fame[d]end
function e.ensureCityGov(d)local f=k.Cities()[d]if not f then return 10,150,55 end
if not e.cityTax[d]then e.cityTax[d]=10 end
local cR=e.old[d]
if cR then
local C=e.base(d)/D(B((f.pop or 2000)/110)+(f.now or 0)*48,120,1260)e.old[d]=nil;e.treasury[d]=B(cR*C)local F=a.Mayor
if F and e.mayorCid==d and F.debt>0 and not F.debtWk then F.debt=B(F.debt*C);F.debtWk=p(1,B(F.debt/28))end
end
if not e.treasury[d]then e.treasury[d]=B(e.base(d)*3)end
if not e.approval[d]then e.approval[d]=D(f.support or 56,35,75)end
return e.cityTax[d],e.treasury[d],e.approval[d]
end
function e.changeApproval(d,am)e.ensureCityGov(d)e.approval[d]=D((e.approval[d]or 55)+am,0,100)return e.approval[d]end
e.YEAR=312
function e.flow(d)local f=k.Cities()[d]local de=P.meanWeeklyWage(f)or 25
local dh=p(60,f.d and f.d.work or 0)local X=1.0*dh*de
local c7=1.0*(f.turnover or 0)/e.YEAR
return{wage=de,work=dh,pay=X,sales=c7,people=X*0.06,firms=H(c7*0.025,X*0.06),land=X*0.01}end
function e.base(d)local ag=e.flow(d);return p(400,B(ag.people+ag.firms+ag.land))end
function e.k(d)return p(6,160*(e.base(d)/80000)^0.85)end
function e.big(d,E)if E==0 then return 0 end
local j,G=math.abs(E)*e.k(d),1
while j/G>=100 do G=G*10 end
return B(j/G)*G*(E<0 and-1 or 1)end
function e.cityBudgetNumbers(d)
local f=k.Cities()[d]if not f or f.ghost then return 0,0,0 end
local as=e.ensureCityGov(d)local bK=e.base(d)local dl=as>14 and p(0.55,1.0-(as-14)*0.06)or(as<8 and 1.10 or 1.0)local aT=B(bK*(as/10.0)*dl)
local _=f.d or{care=5,clean=5,safe=5}local aK=B(bK*0.74+(_.care+_.clean+_.safe)*(bK*0.012))if a.Mayor then aK=a.Mayor.spending(d)end
local av=a.Town and a.Town.revenue(d)or 0
if av>0 then aT=aT+av else aK=aK-av end
return aT,aK,(aT-aK)end
function e.mayorSalary()if e.mayorCid<=0 then return 0 end
local f=k.Cities()[e.mayorCid]if not f or f.ghost then return 0 end
return p(40,B((P.meanWeeklyWage(f)or 25)*2.0))end
function e.pollSupport(d)
local c=a.person;local f=k.Cities()[d]if not c or not f then return 0,50 end
local bt=e.getFame(d)local d4=((c.edu or 1)-1)*5
local dD=(c.stats and c.stats[5]or 5)*2
local eg=T(t.craftLevel(c,16)*0.28)local eG=(a.Past and a.Past.hero(c)or 0)-((c.traits and c.traits.record)and 14 or 0)-((a.Under and a.Under.rank or 0)>0 and 6 or 0)+(a.Mayor and a.Mayor.camp and a.Mayor.camp.pts or e.campPts or 0)
local bU=0
for y,m in ipairs(Z.contacts)do if m.cid==d and(m.trust or 0)>=50 then bU=bU+1 end end
local cM=D(B(bt*0.4+d4+dD+eg+H(5,bU)*3+eG),5,96)local cN=D(f.support or 52,42,74)
return B(cM*100/p(1,cM+cN)),cN
end
function e.giveSpeech(d)local c=a.person
if(a.elapsed or 0)==e.lastSpeechDay then
return false,b('Ïi‰…RJCS ‚ÄîË”oZXI!')
end
if c.energy<10 then return false,b('¯T 10dERK…RyU')end
return q.tx(function()if not a.Week.spend(120)then return false,a.err end
e.lastSpeechDay=a.elapsed or 0
c.energy=p(0,c.energy-10)local az=4+T((c.stats and c.stats[5]or 5)*0.6)
t.gainCraft(c,16,2)local b2=e.addFame(d,az)e.lastActionMsg=b('ÏRJ^BWˇ! –òÁRTHw')..b2..'/100.'a.log(b('sJœM'),e.lastActionMsg)return true
end)end
function e.runCampaignAds(d)
local c=a.person;local f=k.Cities()[d]local O=18+(f and f.class or 1)*8
if c.cash<O then return false,b('¯ ')..a.dollars(O)end
if(a.elapsed or 0)-e.lastAdsDay<3 then return false,b('–õG» ˇ¡Ae ‚ÄîChˆˇBœƒÎB«K‹.')end
return q.tx(function()e.lastAdsDay=a.elapsed or 0
c.cash=c.cash-O
local b2=e.addFame(d,12)t.gainCraft(c,16,3)e.lastActionMsg=b('¿hÃÀC*HA ÌQ! –òÁRTHw')..b2..'/100.'
a.log(b('sJœM'),e.lastActionMsg)return true
end)end
function e.runForMayor(d,bI)local c=a.person;local f=k.Cities()[d]if not c or not f or f.ghost then return false end
if(c.edu or 1)<2 then return false,b('¯f ”d ~=À  ÿ (2/4)')end
if not bI and e.getFame(d)<25 then return false,b('¯+LÁRTHA‘E“ﬁ 25/100')end
if e.mayorCid>0 then return false,b('ı  —ç.')end
if not bI and(a.elapsed or 0)-e.lastRunDay<182 then
return false,b('˜hˆˇ…Ã÷ƒÎ ')..(182-(a.elapsed or 0)+e.lastRunDay)..b(' .')end
if not bI and c.cash<25 then return false,b('–òI =ÀAT $25')end
return q.tx(function()if not bI then c.cash=c.cash-25 end
e.lastRunDay=a.elapsed or 0
local eV=e.pollSupport(d)local e3=ae(d*43,(a.elapsed or 0)+811,11)-6
local bu=D(eV+e3,8,94)if bu>=51 then
if a.Jobs and a.Jobs.current then a.Jobs.quit()end
e.ensureCityGov(d)
e.mayorCid=d
e.termWeeksLeft=52
e.approval[d]=D(bu+5,45,80)if a.Mayor then a.Mayor.terms,a.Mayor.next,a.Mayor.susp,a.Mayor.away=0,(a.elapsed or 0)+10,0,0 end
c.jobTitle=b('–ú—ç . ')..k.title(f)e.lastActionMsg=b('¿˙–ë–ï˛–ê ('..bu..'%)! ı  –ú—ç . '..k.title(f)..'!')
a.log(b('ı'),e.lastActionMsg)return true
else
e.addFame(d,5)e.lastActionMsg=b('¯ '..bu..'% ( 51%). –£ !')a.log(b('ı'),e.lastActionMsg)
return false,e.lastActionMsg
end
end)end
function e.adjustTax(d,am)if e.mayorCid~=d then return false end
e.ensureCityGov(d)if e.lastDecree.tax==(a.elapsed or 0)then return false,b('ﬂWjfˆDZÂˇZIXAKf.')end
local cS=e.cityTax[d]local b1=D(cS+am,4,20)if b1==cS then return false end
return q.tx(function()e.cityTax[d]=b1
e.lastDecree.tax=a.elapsed or 0
local dp=am>0 and(-am*2)or(-am)e.changeApproval(d,dp)
e.lastActionMsg=b('–ì  ¡: '..b1..'% ( '..e.approval[d]..'%).')a.log(b('–ú—ç'),e.lastActionMsg)return true
end)end
function e.mayorDecree(d,af)local f=k.Cities()[d]if e.mayorCid~=d or not f then return false end
local y,Y=e.ensureCityGov(d)local O=e.big(d,af=='care'and 220 or af=='edu'and 250 or 190)if Y<O then
return false,b('ı      ( '..a.dollars(O)..',  '..a.dollars(Y)..')!')end
if(a.elapsed or 0)-(e.lastDecree[af]or-99)<14 then
return false,b('–†Ãi‰LF¯]ZI‰UZ‚ÄîƒÎKÁDhJ.')end
return q.tx(function()e.treasury[d]=Y-O
e.lastDecree[af]=a.elapsed or 0
local x=e.acts[d]or{};e.acts[d]=x
local bp=x[af]and x[af][1]or 0
x[af]={H(4,bp+2),26}P.refresh()local _,b8=f.d,af=='care'and 5 or af=='clean'and 4 or af=='safe'and-2 or 6
e.changeApproval(d,b8)local fd=af=='care'and b('–ë=U˘:jh˘+ ').._.care..'/10'
or af=='clean'and b('ı[LiÃMw‡G* ').._.clean..'/10'or af=='safe'and b('¿«J:duTH ').._.safe..'/10'or b('–®~LiUNoQO‡JKf')e.lastActionMsg=fd..' ¬∑ -'..a.dollars(O)..b('ÚÀzP⁄qUZ')..(b8>0 and'+'or'')..b8..'%'
a.log(b('–ú—ç'),e.lastActionMsg)return true
end)end
local function dE(f,_)local d=f.id or 0
if d==0 then for R,m in ipairs(k.Cities())do if m==f then d=R;break end end end
local x=e.acts[d]if not x then return end
for y,C in ipairs({'care','clean','safe'})do
if x[C]then _[C]=D((_[C]or 5)+x[C][1],0,10)end
end
if x.care and f.services[3]then f.services[3].open=p(1,f.services[3].open)end
if x.safe and f.services[4]then f.services[4].open=p(1,f.services[4].open)end
if x.edu then for G=1,2 do if f.services[G]then f.services[G].open=p(1,f.services[G].open)end end end
end
local function c0(c,z,N,e5)e.mayorCid=0;c.jobTitle=nil
e.lastActionMsg=N
a.log(e5,N)if z then z.stopReason=N end
end
local function e1(c,z)local a3=false
for d,x in pairs(e.acts)do
for C,j in pairs(x)do
j[2]=j[2]-1
if j[2]<=0 then x[C]=nil;a3=true end
end
if not next(x)then e.acts[d]=nil end
end
local d=e.mayorCid
local f=d>0 and k.Cities()[d]if d>0 and(not f or f.ghost)then e.mayorCid=0;d=0 end
if d<=0 then if a3 then P.refresh()end;return end
local as,Y,S=e.ensureCityGov(d)local y,y,bC=e.cityBudgetNumbers(d)Y=Y+bC
if as>=16 then S=S-5
elseif as>=13 then S=S-2
elseif as<=6 then S=S+2 end
if a.Mayor then
e.approval[d]=S
S=S+a.Mayor.week(c,d,z)if e.mayorCid~=d then return end
end
if Y<0 then
S=S-6
local x=e.acts[d]or{};e.acts[d]=x
x.clean={p(-4,(x.clean and x.clean[1]or 0)-1),12};a3=true
e.lastActionMsg=b('˝  ('..a.dollars(Y)..'):   ,    ˆ.')
a.log(b('–ú—ç'),e.lastActionMsg)else
local cB=a.rollHero(100)if cB<=8 then
local x=e.acts[d]or{};e.acts[d]=x
x.clean={p(-4,(x.clean and x.clean[1]or 0)-2),8};a3=true;S=S-4
e.lastActionMsg=b('¿E@WÍyG:iJ˘A ,P⁄qUZ-4%.')
a.log(b('–ú—ç'),e.lastActionMsg)elseif cB>=92 then
local cD=e.big(d,130);Y=Y+cD;S=S+3
e.lastActionMsg=b('–Ø€MË‹YÚZ')..a.dollars(cD)..b(',  +3%.')
end
end
if a3 then P.refresh()end
e.treasury[d],e.approval[d]=Y,D(B(S),0,100)if e.approval[d]<22 or Y<-e.base(d)then
e.treasury[d]=p(0,Y)c0(c,z,b('˜Q…IDhN:…d=ÕDZ—ç.'),b('˙'))
return
end
local c6=e.mayorSalary()c.cash=c.cash+c6
if z then z.earned=(z.earned or 0)+c6 end
c.weeksExp=(c.weeksExp or 0)+1
e.termWeeksLeft=p(0,e.termWeeksLeft-1)if e.termWeeksLeft==0 and a.Mayor then a.Mayor.reelect(c,d)
elseif e.termWeeksLeft==0 then
e.lastRunDay=-999
c0(c,z,b('˜Ej—çIP~fF–úTdWœE@HeCT@.'),b('–ú—ç'))end
end
local function cy()
local d=k.S(a.hero);local f=k.city(a.hero);local c=a.person
if not d or not f or f.ghost then a.screen=d and'place'or'map';return end
local b_=(e.mayorCid==d)local by=(a.Jobs and a.Jobs.current and a.Jobs.current.cid==d and a.Jobs.current.craftId==16)
if b_ and q.screens.mayor_office then a.screen='mayor_office';return end
local bt=e.getFame(d)local cV=e.pollSupport(d)a.header(b_ and b('˝ —ç')or b('–†'),k.title(f))local h=72
if b_ or by then
local as,Y,S=e.ensureCityGov(d)local aT,aK,bC=e.cityBudgetNumbers(d)a.card(8,h,464,134)a.bold(16,h+8,b('˝ ')..a.dollars(Y)..b('zpDhˆ ')..(bC>=0 and'+'or'')..a.dollars(bC),444,20)
a.text(16,h+38,b(' ')..a.dollars(aT)..b('z◊” ')..a.dollars(aK)..b('z^W ')..as..'%',444,17)a.bar(h+64,b('˙'),S,100)a.text(16,h+104,b('–ú˘ ')..f.d.care..b(' ¬∑ –ß ')..f.d.clean..b('z –ëuTH ')..f.d.safe,444,17)
h=h+142
if e.lastActionMsg then h=a.wrap(e.lastActionMsg,h+2,444,22,3)+6 end
else
a.card(8,h,464,62)a.bold(16,h+8,b('–ú—ç: ')..P.mayor(f),444,20)a.text(16,h+36,b('–ëˆQA G=~Ò«U»◊Lj—ç.'),444,16)
h=h+70
if e.lastActionMsg then h=a.wrap(e.lastActionMsg,h+2,444,22,3)+6 end
end
a.bar(h+4,bt<0 and b('˛+CY@')or b('ı ˆ'),math.abs(bt),100)a.bar(h+40,b('–ìWpAu'),cV,100)
h=h+84
a.btn(8,h,464,58,b('ÏRŸ^BWˇz 2ƒV10C'),function()local v,F=e.giveSpeech(d);a.err=not v and F or nil
end)a.btn(8,h+66,464,58,b('–õG»L ÌQz $')..(18+f.class*8)..b(' ¬∑ +12 '),function()
local v,F=e.runCampaignAds(d);a.err=not v and F or nil
end)local a2=a.Mayor and a.Mayor.camp
if a2 and a2.cid==d then
a.bold(16,h+136,b('ÏÚ[F˛‘W@UK‹w')..p(0,a2.day-(a.elapsed or 0)),448,20)
a.text(16,h+164,b('ÏR ,BÂ*ZJG»VoKG.'),448,17)else
a.btn(8,h+132,464,58,b('ÏÙŒHeAj—ç÷zpW ')..a.dollars(a.Mayor.deposit(d)),function()
a.confirm(b('ÏÙŒHeAj—ç÷?'),b('˝UL¡ 4DhJ,AKf…ÃE^⁄dHA‘E“F˜upAuP~W ')..cV..b('%,Df 51%F¿&Oh…PÿoD‹ˆˆ◊Ã.'),function()
local v,F=a.Mayor.nominate(d);a.err=not v and F or nil
end,b('ÏÙŒHe'))end)end
if not by then a.btn(8,h+198,228,52,b('ı'),function()a.open('jobs',3)end)end
a.btn(by and 8 or 244,h+198,by and 464 or 228,52,b('sN]@H‘E'),function()a.Purse.go('gift')end)
if not(a2 and a2.cid==d)then
local ap=h+256
a.bold(16,ap,b('–ßGDTÚ['),448,18);ap=ap+25
for y,m in ipairs(a.Mayor.checks(d))do if ap<664 then a.text(16,ap,(m[2]and'+ 'or'- ')..m[1],448,17);ap=ap+22 end end
end
a.bottom(a.go('place'))
end
function e.pack()for d in pairs(e.old)do if k.Cities()[d]then e.ensureCityGov(d)end end
local bT,cj,ci,bJ={},{},{},{}for d,j in pairs(e.fame)do if j~=0 then bT[#bT+1]=d..':'..j end end
for d,j in pairs(e.cityTax)do cj[#cj+1]=d..':'..j end
for d,j in pairs(e.treasury)do ci[#ci+1]=d..':'..j end
for d,j in pairs(e.approval)do bJ[#bJ+1]=d..':'..j end
return table.concat({e.mayorCid,e.termWeeksLeft,table.concat(bT,','),table.concat(cj,','),table.concat(ci,','),table.concat(bJ,','),2
},'|')end
function e.unpack(ad)e.fame,e.cityTax,e.treasury,e.approval={},{},{},{}e.mayorCid,e.termWeeksLeft,e.lastActionMsg=0,0,nil
e.acts,e.lastDecree,e.old={},{},{}
e.lastSpeechDay,e.lastAdsDay,e.lastRunDay=-9,-9,-999
if not ad or ad==''then return end
local c={}for u in(ad..'|'):gmatch('([^|]*)|')do c[#c+1]=u end
e.mayorCid=tonumber(c[1])or 0
e.termWeeksLeft=tonumber(c[2])or 0
local function bB(e2,dZ)
for bi in(e2 or''):gmatch('[^,]+')do
local C,j=bi:match('^(%d+):([%-%d]+)$')if C then dZ[tonumber(C)]=tonumber(j)end
end
end
bB(c[3],e.fame);bB(c[4],e.cityTax)bB(c[5],e.treasury);bB(c[6],e.approval)if c[7]~='2'then e.old,e.treasury=e.treasury,{}end
end
a.Politics=e
q.reg('politics',{getFame=e.getFame,addFame=e.addFame,changeApproval=e.changeApproval,mayorSalary=e.mayorSalary,runForMayor=e.runForMayor,week_end=e1,city_mod=dE,extra=function()
return{sp=e.lastSpeechDay,ad=e.lastAdsDay,run=e.lastRunDay,acts=e.acts,dec=e.lastDecree}end,setExtra=function(u)e.lastSpeechDay,e.lastAdsDay,e.lastRunDay=u.sp or-9,u.ad or-9,u.run or-999
e.acts,e.lastDecree=u.acts or{},u.dec or{}
if next(e.acts)and#k.Cities()>0 then P.refresh()end
end,pack=e.pack,unpack=e.unpack,deal_cards=function(ai)if e.mayorCid>0 then
local d=e.mayorCid
local f=k.Cities()[d]local y,Y,S=e.ensureCityGov(d)
ai[#ai+1]={b('–ú—ç . ')..(f and k.title(f)or'?')..': '..b(' ')..a.dollars(Y)..' ¬∑ '..S..'%',a.go('politics')}end
end,screens={mayor=cy,politics=cy},})
end
do
local a=q.V
local T,H,p,B,D=q.math.fl,q.math.min,q.math.max,q.math.round,q.math.clamp
local b,a7,bk,ae=a.L,a.esc,a.unesc,a.roll
local k,P,Z,t,a_=a.World,a.Civic,a.Know,a.Hero,a.Store
local function ax(u)return T(u*100+0.5)/100 end
local g={course=nil,recovery=nil,loans={},legalCase=nil,prisonDays=0,bioSaved=false,lastSelfStudyDay=-1,bond=nil,charityDay=-99,}function g.countryLaw(bm)bm=bm or 1
local cc=(a.seed or 1)+bm*97
local dw=(cc%3)
local dR=(cc%4==0)local dI=D(4+(cc%6)+(a.year>=1970 and 1 or 0),2,10)return{country=bm,betRule=dw,debtArrest=dR,courtIndep=dI,}end
function g.localClinicState(d)local f=k.Cities()[d]if not f or f.ghost then return'none',b('ıOyUDQd=U˘')end
local ep=Z.visited[d]or Z.get(d,'clinic')if not ep and k.S(a.hero)~=d and not a.debug then
return'unknown',b('–ïˇ¡∆…U (ŒTCEŸLJO]UH)')end
local dc=f.services and f.services[3]
if not dc then return'none',b('–ë=U˘ “rDQ')end
if dc.open<=0 then return'closed',b('–úR+d=U˘p÷*')end
local eP=(f.d.care<=2)and(ae(d*13,(a.elapsed or 0)+77,100)<=45)if eP then return'full',b('–ë=U˘◊Ã*Q,ÓCSjRDQ')end
return'open',b('¿&¡ﬁ÷ (IK&)')end
function g.findNearestClinics()local w={}local aG,ba=k.xy(a.hero)for d,m in ipairs(k.Cities())do
if not m.ghost and m.services and m.services[3]and m.services[3].open>0 then
local a5,a6=k.xy(m.cells[1])local aq=math.abs(aG-a5)+math.abs(ba-a6)local aM=k.routeSteps(m.cells[1])local O=k.routeCost(m.cells[1])w[#w+1]={cid=d,city=m,dist=aq,steps=aM,cost=O,hex=m.cells[1]}end
end
table.sort(w,function(x,Q)return(x.cost or 9999)<(Q.cost or 9999)end)
return w
end
function g.visitClinic(d)local c=a.person;local aL,N=g.localClinicState(d)if aL~='open'then return false,N end
local aQ=6+(c.illness or 0)*4
if c.cash<aQ then return false,b('¿&¡CGo ')..a.dollars(aQ)end
if g.visitDay==a.elapsed then return false,b('ıIAuCSi‰C≈q.')end
if not a.Week.spend(120)then return false,a.err end
return q.tx(function()g.visitDay=a.elapsed
c.cash=c.cash-aQ
if(c.illness or 0)>=2 then c.illness=c.illness-1 end
t.heal(c,12)g.recovery={daysLeft=3+(c.illness or 0)*2,followupDay=(a.elapsed or 0)+4,
cid=d,}Z.record(d,'clinic',b('˙ $')..aQ,b('˘'),true)return true
end)end
function g.charityVisit(d)local c=a.person;local aL,N=g.localClinicState(d)if aL~='open'then return false,N end
if(a.elapsed or 0)-g.charityDay<7 then return false,b('–ëYÀË¡ ‚Äî◊ADhˆ.')end
if not a.Week.spend(300)then return false,a.err end
return q.tx(function()g.charityDay=a.elapsed or 0
if(c.illness or 0)>=2 then c.illness=c.illness-1 end
t.heal(c,5)g.recovery={daysLeft=6+(c.illness or 0)*2,followupDay=(a.elapsed or 0)+7,cid=d}
return true
end)end
function g.availableCourse(d,eb)local c=a.person;local f=k.Cities()[d]if not f or f.ghost then return nil end
local ar=eb or((c and c.edu or 1)+1)if ar>4 then return nil end
if ar==2 then
if(f.services and f.services[1]and f.services[1].open>0)or(f.class or 1)>=2 and not a.Works.lacks(d,1)then
return{targetEdu=2,name=b('ıN ~Y ( ÿ)'),classes=8,fee=18}end
elseif ar==3 then
if(f.class or 1)>=2 then
return{targetEdu=3,name=b('–†ÔfTZ‡JˇZ/ ˝h'),classes=12,fee=42}
elseif(a.year or 1932)>=1978 and(f.services and f.services[10]and f.services[10].open>0)then
return{targetEdu=3,name=b('√À  U’ (O )'),classes=14,fee=46}end
elseif ar==4 then
if f.services and f.services[2]and f.services[2].open>0 then
return{targetEdu=4,name=b('–ì[RfÀ –£UNoQ (ı–£–ó)'),classes=18,fee=95}elseif(a.year or 1932)>=1998 and(f.power or 0)>=65 and(f.class or 1)>=2 then
return{targetEdu=4,name=b('˛ÿ˘À ı–£–ó (–òNQ)'),classes=20,fee=85}
end
end
return nil
end
function g.findNearestSchools(eu)local w={}local aG,ba=k.xy(a.hero)local dO=k.S(a.hero)for d,m in ipairs(k.Cities())do
if d~=dO and not m.ghost then
local A=g.availableCourse(d,eu)if A then
local a5,a6=k.xy(m.cells[1])
local cw=math.abs(aG-a5)+math.abs(ba-a6)local aM=k.routeSteps(m.cells[1])local O=k.routeCost(m.cells[1])local bx=(m.services and m.services[2]and m.services[2].open>0)and true or false
local ff=(a.Items and a.Items.weeklyRoomRent and a.Items.weeklyRoomRent(m))or 8
local ab=P and P.econState and P.econState(m)w[#w+1]={cid=d,city=m,hex=m.cells[1],distKm=p(5,cw*5),steps=aM,sortKey=(O or(cw*12))-(bx and 8 or 0),crs=A,hasUni=bx,wkRent=ff,econTag=ab and ab.tag or'',}end
end
end
table.sort(w,function(x,Q)return x.sortKey<Q.sortKey end)return w
end
function g.enroll(A,bh)local c=a.person
if not A or g.course then return false end
if bh then
if not(a.Jobs and a.Jobs.current)then return false,b('¯f◊ÃG[ =')end
elseif c.cash<A.fee then
return false,b('¯Tp ’ ')..a.dollars(A.fee)end
return q.tx(function()if not bh then c.cash=c.cash-A.fee end
local bZ=p(0,(c.stats and c.stats[4]or 5)-5)local V=p(4,A.classes-bZ)
g.course={targetEdu=A.targetEdu,cid=k.S(a.hero)or 1,name=A.name,classesNeed=V,classesDone=0,missed=0,sponsored=bh and true or false,bondWeeks=bh and 8 or 0,fee=A.fee,}if bh then g.bond={weeks=8,fee=A.fee}end
return true
end)end
function g.onJobQuit()local Q,c=g.bond,a.person
if not Q or not c then return end
local d_=p(1,B(Q.fee*Q.weeks/8))local cT=H(c.cash,d_)c.cash=c.cash-cT;c.rentDebt=c.rentDebt or 0
g.bond=nil
if g.course then g.course.sponsored=false end
a.log(b('–£¡'),b('–¶  :  $'..cT..'.'))end
local function cG(A,z)local c=a.person
c.edu=p(c.edu or 1,A.targetEdu)if c.stats then
a.Odds.grow(4,100);a.Odds.read(15);a.Odds.xp(50)
if A.targetEdu>=4 then a.Odds.grow(6,100)end
end
g.course=nil
local N=b('˛WOfw')..A.name..b('. –ò ')..c.stats[4]..'/10.'a.log(b('˛'),N)if z then z.stopReason=N else a.err=N end
end
function g.accrueLoanDays(o,cv)if not o or o.principal<=0 or cv<=0 then return 0 end
local cn=ax(o.principal*o.rate*cv/365.0)o.accruedInt=ax((o.accruedInt or 0)+cn)return cn
end
function g.payLoan(o,aA)local c=a.person
if o then aA=H(aA,ax((o.principal or 0)+(o.accruedInt or 0)))end
if not o or not c or aA<=0 or c.cash<math.ceil(aA)then return false end
return q.tx(function()local dz=math.ceil(aA)c.cash=c.cash-dz
local cU=H(o.accruedInt or 0,aA)
o.accruedInt=ax((o.accruedInt or 0)-cU)local eH=ax(aA-cU)o.principal=p(0,ax(o.principal-eH))o.stage=0
o.nextDueDay=(a.elapsed or 0)+7
return true
end)end
function g.creditLimit()local bb=a.Jobs and a.Jobs.current and a.Jobs.current.weeklyPay or 0
bb=bb+(a.Politics and a.Politics.mayorSalary and a.Politics.mayorSalary()or 0)for y,ag in ipairs(a.Biz and a.Biz.firms or{})do if not ag.illegal then bb=bb+p(0,ag.lastProfit or 0)end end
local U=T(bb*8/10)*10
for y,ag in ipairs(a.Biz and a.Biz.firms or{})do if not ag.illegal and ag.cond>0 then U=U+T(a.Biz.liquidationValue(ag)/20)*10 end end
for y,M in ipairs(g.loans)do if M.kind=='biz'then U=U-M.principal end end
U=p(0,T(U/10)*10)if a.person.traits and a.person.traits.record then U=T(U/20)*10 end
if a.Items and next(a.Items.ownedHome)~=nil then U=p(1000,U)end
return U
end
function g.finance(O)
local av=math.ceil(O*0.4);local E=O-av
for y,M in ipairs(g.loans)do if M.kind=='biz'and M.principal>0 then return nil,b('˜+ÂYOuoBqUÊho^KW.')end end
if a.person.traits and a.person.traits.record then return nil,b('˜C≈HˆdÊho^KW∆K¡.')end
return av,E,math.ceil(E*0.0075)end
function g.buyOnCredit(O,dx)local av,E,bl=g.finance(O)local c=a.person
if not av or c.cash<av then return false,bl end
c.cash=c.cash+E
local v,aj=dx()if not v then c.cash=c.cash-E;return false,aj end
local W=1
for C=#g.loans,1,-1 do if g.loans[C].principal<=0 then table.remove(g.loans,C)end end
for y,M in ipairs(g.loans)do W=p(W,M.id+1)end
g.loans[#g.loans+1]={id=W,country=k.C(a.hero),principal=E*1.0,rate=0.08,accruedInt=0.0,weeklyPay=bl,nextDueDay=(a.elapsed or 0)+21,stage=0,kind='biz'}
return true,aj
end
local function eM(o,z)local s,j
for E,ag in ipairs(a.Biz.firms)do local u=a.Biz.liquidationValue(ag);if not ag.illegal and u>(j or 0)then s,j=E,u end end
if not s then return end
local ez,c=a.Biz.firms[s].name,a.person
a.Biz.closeAndSellFirm(s)
g.payLoan(o,H(c.cash,o.principal+o.accruedInt))if z then z.stopReason=b('–ë›[ptAÕKWw')..ez..'.'end
end
function g.garnish(X)local ce=0
for y,o in ipairs(g.loans)do
if o.principal>0 and(o.stage or 0)>=3 then
local u=H(T(X/4),math.ceil(o.principal+o.accruedInt))if u>0 then
local R=H(o.accruedInt,u)o.accruedInt=ax(o.accruedInt-R)o.principal=p(0,ax(o.principal-(u-R)))ce=ce+u
end
break
end
end
return ce
end
function g.takeLoan(b7,eQ,fc,an,ej)local c=a.person;local d=k.S(a.hero);local f=k.city(a.hero)if not c or not d or not f or f.ghost then return false,b('¯fd/MA‘E“')end
local cJ=(a.Jobs and a.Jobs.current~=nil)or(a.Biz and a.Biz.firms and#a.Biz.firms>0)local eh=a.Items and next(a.Items.ownedHome)~=nil
for C=#g.loans,1,-1 do if g.loans[C].principal<=0 then table.remove(g.loans,C)end end
for y,M in ipairs(g.loans)do
if M.kind==(an or'general')then return false,b('–¢~ÊhoiAuiZHF˜+ÂYOuoZS.')end
end
if an=='student'then
if not ej and not cJ then
return false,b('˛     (   60+)  ')
end
elseif not cJ and not eh then
return false,b('–ë qQON¡Àt”LJtAÒRfTR')end
if an~='student'and an~='family'and b7>g.creditLimit()then
return false,b('–ë‘GKHDZÃ=Z')..a.dollars(g.creditLimit())
end
return q.tx(function()local W=1
for y,M in ipairs(g.loans)do W=p(W,M.id+1)end
local o={id=W,country=f.country,principal=ax(b7),rate=eQ,accruedInt=0.0,weeklyPay=fc,nextDueDay=(a.elapsed or 0)+7,stage=0,kind=an or'general',
}g.loans[#g.loans+1]=o
c.cash=c.cash+T(b7)return true,o
end)end
function g.arrestChance(bN,dv)local eT=bN and bN.d and bN.d.safe or 5
local G=a.Odds and a.person and a.person.stats and(a.Odds.s(4)-5)*3+(a.Odds.s(6)-5)*2+(a.Odds.s(3)-5)*2 or 0
return D((dv or 18)+eT*6-G,5,95)end
function g.mercy(bc)return a.Odds.calc(6,{{k=4,w=3},{k=5,w=3},{T(a.Odds.fame(bc.cid)/5),{' '}},{bc.hasLawyer and 22 or 0,{''}},{bc.speech or 0,{' '}},{a.Odds.has('law')and 15 or 0,{'+UZX~T'}},{-7*H(4,a.Prison and a.Prison.terms or 0),{'ECE»'}}},2,75)
end
function g.commitTheft()local d=k.S(a.hero);local f=k.city(a.hero);local c=a.person
if not d or not f or f.ghost or not c then return false end
if c.energy<20 then return false,b('¯T ”d 20dER.')end
if not a.Week.spend(120)then return false,a.err end
return q.tx(function()c.energy=c.energy-10
local az=12+f.class*8
local bM=g.arrestChance(f,20)local K=a.rollHero(100)if K<=bM then
g.openCase(d,b('˝'),az*2,14,3)for y,m in ipairs(Z.contacts)do if m.cid==d then m.trust=p(0,m.trust-18)end end
return false,b('√NÛU! ﬂ+„TC“TZII =R]ƒÎ 3K.')else
c.cash=c.cash+az
c.stress=D((c.stress or 0)+8,0,100)return true,b('–£ $')..az
end
end)end
local cl={
hunger={'–£Nﬁ‘W['},illness={'–£NﬁdyU'},exhaustion={'¯…NÛW ⁄E'},age={'–£NﬁC*ER'},violence={'sAPuTKy'},road={'sAtE'},
heart={'–£NﬁCN˘'},tb={'–£Nﬁ N’¡X'},ulcer={'–£  '},tumor={'–£NﬁP”J'},sugar={'–£NﬁKQ'},side={'–£Nﬁ f˘*'},
verdict={'˝¡OËS]«C['},work={'s^◊Ã '},crash={'sA @&'},crime={'sﬁ « Ioy'},luck={'sO∆yCÂTR'},fire={'sËA÷ZÌX'},river={'s,Cu q¡M'},
food={'–£N,ﬁIÙr &È'},rabies={'–£NﬁdfR@'},fall={'sVCÊ÷'},bone={'–£N,O[ÙrÍHˆ'},}function g.epitaph()local c=a.person
local m=cl[c.deathCause or'exhaustion']or cl.exhaustion
local bY=b(m[1],m[2])if a.ru and c.sex==2 then bY=bY:gsub('^–£–º–µ—Ä([ ,])','–£–º–µ—Ä–ª–∞%1'):gsub('^–ü–æ–≥–∏–± ','–ü–æ–≥–∏–±–ª–∞ '):gsub('^–ö–∞–∑–Ω—ë–Ω','–ö–∞–∑–Ω–µ–Ω–∞')end
return bY..', '..k.shortPlace(a.hero)..', '..t.age(c)..b(' .')
end
function g.lifeSummary()local c=a.person
local w={}local bW,s=0,nil
bW=a.Items and#a.Items.allProps()or 0
for y,m in ipairs(Z.contacts)do if not s or(m.trust or 0)>s.trust then s=m end end
w[#w+1]=b('¿EGALqw')..T((a.elapsed or 0)/365)..b(' . ')..((a.elapsed or 0)%365)..b('KF–¢«⁄]C*w')..(c.weeksExp or 0)..b(' .')
w[#w+1]=b('˙ÿWrw')..a.dollars(c.cash)..(bW>0 and(b(',t≈w')..bW)or'')..((a.Biz and#a.Biz.firms>0)and(b(',Bh&œw')..#a.Biz.firms)or'')..'.'local aW,aH=0,0
for C,j in pairs(c.crafts or{})do if j>aH then aW,aH=C,j end end
if aH>0 then w[#w+1]=b('–õÕZqÔWw')..t.craftName(aW)..' '..aH..'/100.'end
if s and s.trust>=30 then w[#w+1]=b('sULC’ÂQw')..s.name..'.'end
if a.Past then
local a0={}for R=2,#a.Past.life do local aj=a.Past.life[R];if aj[4]then a0[#a0+1]=aj[2]..': '..aj[3]end end
for R=p(1,#a0-2),#a0 do w[#w+1]=a0[R]end
end
if a.Story and a.Story.epitaphLine then local G=a.Story.epitaphLine();if G then w[#w+1]=G end end
return w
end
function g.checkDeathBio()local c=a.person
if c and not c.alive and not g.bioSaved then
g.bioSaved=true
if a.Jobs and a.Jobs.current then a.Jobs.current=nil;c.job=nil end
local fm=t.birthYear(c)..'‚Äì'..a.year
local cA=g.epitaph()local ee=table.concat(t.bioLines(c),'\n')..'\n'..table.concat(g.lifeSummary(),'\n')..'\n'..cA
if a_ then a_.saveCompletedBio(c.name,fm,cA,ee)end
a.dirty=true
a.screen='bio_end'end
end
local function eE(c,z)if g.recovery then
g.recovery.daysLeft=g.recovery.daysLeft-1
t.heal(c,3)if g.recovery.daysLeft<=0 then
c.illness=0
g.recovery=nil
end
end
local A=g.course
local df=a.weekday()if A and df>=2 and df<=4 and g.prisonDays<=0 then
if(a.hour or 16)<18 and c.energy>=14 and k.S(a.hero)==A.cid then
c.energy=p(0,c.energy-10)A.classesDone=A.classesDone+1
if A.classesDone>=A.classesNeed then cG(A,z)end
else
A.missed=(A.missed or 0)+1
end
end
local dP=k.C(a.hero)for y,o in ipairs(g.loans)do
if o.principal>0 then
g.accrueLoanDays(o,1)if(a.elapsed or 0)>=o.nextDueDay then
o.nextDueDay=(a.elapsed or 0)+7
if c.cash>=o.weeklyPay then
g.payLoan(o,H(o.principal+o.accruedInt,o.weeklyPay))
else
local aR=dP==o.country
o.stage=(o.stage or 0)+1
if o.stage>=4 and o.kind=='biz'then eM(o,z)elseif o.stage==1 and z then
z.stopReason=b('¿EEfBY¡OÊhow$')..o.weeklyPay..'.'elseif o.stage==3 and z then
z.stopReason=b('–ëdQiN@HƒQNH ÛW@.')elseif o.stage==4 and z then
z.stopReason=b('˜“TZqÕUPAMUtÌ')elseif o.stage>=5 and aR and o.kind~='family'and g.countryLaw(o.country).debtArrest and g.prisonDays==0 then
g.prisonDays=7;o.stage=2
if a.Prison then a.Prison.enter(7)end
if z then z.stopReason=b('–êqRp∆‹UZqÕUC[Ot (7K.)')end
end
end
end
end
end
if g.prisonDays>0 then a.Code.day(c,z);if not c.alive then return end
else g.hearing(c,z)end
if g.prisonDays>0 then
g.prisonDays=g.prisonDays-1
g.servedDays=(g.servedDays or 0)+1
c.stress=D((c.stress or 0)+2,0,100)if g.prisonDays==0 then
a.log(b('˜'),b('˜EP~f,…^C]Ã“.'))
if z then z.stopReason=b('˜EP~f,…^C]Ã“.')end
end
end
g.checkDeathBio()end
local function dV()local c=a.person;local d=k.S(a.hero)a.header(b('–ìZyŸe'),b('–ó ')..c.health..'/100 ¬∑ '..t.illName(c.illness)..(g.recovery and(b('z^OI’ ˇ¡ ')..g.recovery.daysLeft..b(' .'))or''))
local h=72
if(c.meds or 0)>0 and(c.illness or 0)>0 then
a.btn(8,h,464,56,b('¿&HC]¡ yMR] (H ')..c.meds..')',function()q.tx(function()c.meds=c.meds-1;c.illness=p(0,c.illness-1);t.heal(c,6)end)end)h=h+64
end
if d then
local aL,N=g.localClinicState(d)a.bold(16,h+4,k.title(k.Cities()[d])..': '..N,448,18)h=h+34
if aL=='open'then
local aQ=6+(c.illness or 0)*4
a.btn(8,h,228,60,b('˝AIz 2ƒz $')..aQ,function()local v,F=g.visitClinic(d);a.err=v and b('ıIP≈qAuL^+‡ y„U.')or F
end)a.btn(244,h,228,60,b('–ëY+PNhz 5ƒ'),function()local v,F=g.charityVisit(d);a.err=v and b('ıuËJdYTFsIMO¡jhf‹.')or F
end)h=h+70
end
end
a.line(14,h,466,h)a.bold(16,h+8,b('˛«ZÃ=U˘ ⁄'),448,18)h=h+36
local bA=g.findNearestClinics()local E=0
for y,ak in ipairs(bA)do
if ak.cid~=d and E<4 and h+76<=684 then
E=E+1
local d7=ak.cost and t.stepEnergy(c,ak.cost)or 999
local bP=(c.illness or 0)>=2 or c.health<=35 or d7>c.energy
a.card(8,h,464,72)a.bold(16,h+8,k.title(ak.city),310,19)a.text(16,h+38,(ak.steps and(b('~VSw')..ak.steps)or b('G=~ IG'))..(bP and b('zB~PuT')or''),316,17)
a.btn(334,h+10,130,52,bP and b('–ë')or b('–ú'),function()a.sel=ak.hex
if bP and d then a.open('transit',1)else a.screen='trip'end
end)h=h+80
end
end
if E==0 then a.text(16,h,b('˛«ﬁ÷d=U˘∆LÁRT.'),448,18)end
a.bottom(a.go(d and'place'or'hero'))end
local function eJ(K)return string.format('%.1f%%',K*100)end
local function bR(bD)local c=a.person;local d=k.S(a.hero);local f=k.city(a.hero)if d and f and f.ghost then d=nil end
a.header(bD==1 and b('–£¡')or bD==2 and b('–ë')or b('˜Lp~'),d and k.title(f)or nil)
if bD==1 then
local eA=a.ru and{'–≥—Ä–∞–º–æ—Ç–Ω–æ—Å—Ç—å','—à–∫–æ–ª–∞','—É—á–∏–ª–∏—â–µ','—É–Ω–∏–≤–µ—Ä—Å–∏—Ç–µ—Ç'}or{'literacy','school','college','university'}a.text(16,76,b('˙I@Uw')..eA[c.edu or 1]..' ('..(c.edu or 1)..b('L 4)zL y ')..(c.stats and c.stats[4]or 5),448,18)
local h=106
if g.course then
local m=g.course
local a1=k.Cities()[m.cid]local c8=(d==m.cid)a.bold(16,h,m.name..(a1 and(' ¬∑ '..k.title(a1))or''),448,19)a.bar(h+30,b('–ó'),m.classesDone,m.classesNeed)h=a.wrap(c8 and b('¿÷LOAGUM,Cq[LƒQNÌA„EVJ…A‘E“L H 14dERF¿EˇTw')..m.missed..'.'
or b('ÏiJL‘E[i¡:B÷›MˆeF¿EˇTw')..m.missed..'.',h+72,444,24)+8
if c8 then
a.btn(8,h,464,58,b('–ó  ¬∑ 2 , 16  ¬∑ +1 '),function()
if g.lastSelfStudyDay==a.elapsed then a.err=b('˜S…iZXU€Jr.');return end
if c.energy<24 then a.err=b('¯T ”d 24dER.');return end
if not a.Week.spend(120)then return end
g.lastSelfStudyDay=a.elapsed or 0
c.energy=p(0,c.energy-16)m.classesDone=m.classesDone+1
if m.classesDone>=m.classesNeed then cG(m)end
end)elseif d and g.availableCourse(d,m.targetEdu)then
a.btn(8,h,464,58,b('¿ÎÁRrCˆ[z $12'),function()
if c.cash<12 then a.err=b('¯ $12.');return end
q.tx(function()c.cash=c.cash-12;m.cid=d end)end)elseif a1 then
a.btn(8,h,464,58,b('¿HPITw')..k.title(a1),function()a.sel=a1.cells[1];a.screen='trip'end)
end
a.btn(8,h+66,464,54,b('–ëEŸi¡'),function()a.confirm(b('–ëEŸi¡?'),b('¿EfÀZXœLBY*p ’›.'),function()q.tx(function()g.course=nil end)end,b('–ë'))
end)if g.bond then a.wrap(b('˝PYœ◊ÃG[ =:ﬁIÃ*H ˇ¡ ')..g.bond.weeks..b('Dh.,L+„ANŒHƒuHBY.'),h+134,444,24)end
elseif(c.edu or 1)>=4 then
h=a.wrap(b('ÏÕPI@UO„TFıﬁ÷jÿAI„Vˆ&GV¡ÀLd»E.'),h,444,26)+10
if d and f.services and f.services[2]and f.services[2].open>0 then
a.btn(8,h,464,60,b('¿Iœ’ËiUNoQZ¬∑ $35V3ƒV16C'),function()if g.lastSelfStudyDay==a.elapsed then a.err=b('ﬂCS @o^».');return end
if c.cash<35 or c.energy<20 then a.err=b('¯T $35L 20dER.');return end
if not a.Week.spend(180)then return end
g.lastSelfStudyDay=a.elapsed
c.cash=c.cash-35;c.energy=c.energy-16
t.gainCraft(c,13,5);t.gainCraft(c,14,3)end)end
else
local ar=(c.edu or 1)+1
local A=d and g.availableCourse(d,ar)if A then
a.bold(16,h,A.name,448,20)h=a.wrap(b('–ó: ')..A.classes..b(',   ,   . –ú ˇ  . ¿   +1.'),h+30,444,24)+8
a.btn(8,h,464,60,b('√HeLPYœHz $')..A.fee,function()local v,F=g.enroll(A,false);a.err=not v and F or nil
end)h=h+68
if a.Jobs and a.Jobs.current then
a.btn(8,h,464,60,b('¿HBYo◊ÃG[ =z 8Dh=C*Û'),function()
local v,F=g.enroll(A,true);a.err=not v and F or nil
end)h=h+68
end
elseif d then
h=a.wrap((ar==4 and b('–£UNoQ')or ar==3 and b('–£ˇ')or b('–®'))..b(' “rDQ.'),h,444,26)+4
end
local aR=g.findNearestSchools(A and 4 or ar)if not(A and ar==4)and#aR>0 then
a.bold(16,h+6,A and b('–ìZHiUNoQ:')or b('–ëJÛZSE[VZÂ:'),448,18)
h=h+34
for R=1,H(4,#aR)do
if h+72<=772 then
local G=aR[R]a.card(8,h,464,70)a.bold(16,h+8,k.title(G.city)..' ¬∑ ~'..G.distKm..b(' '),320,19)a.text(16,h+38,b(' $')..G.crs.fee..b('zÍ+* $')..G.wkRent..b('/ ¬∑ ')..G.econTag,320,17)
a.btn(340,h+9,124,52,b('–ú'),function()a.sel=G.hex;a.screen='trip'end)h=h+78
end
end
elseif not A and#aR==0 then
a.wrap(b('¯“OJR·GDZÂF√U O‰w~ﬁ÷@ˆeLp÷@ˆe.'),h+8,444,24)
end
end
elseif bD==2 then
local h=74
local co=false
for y,o in ipairs(g.loans)do
if o.principal>0 and h<480 then
co=true
local bj=o.principal+o.accruedInt
a.card(8,h,464,112)a.bold(16,h+6,(o.kind=='family'and b('˜ÔÀt')or o.kind=='student'and b('–£„Àp¡')or o.kind=='biz'and b('˝ho^KW')or b('˝'))..' ¬∑ '..(bj<10000 and string.format('$%.2f',bj)or a.dollars(math.ceil(bj))),444,20)
local e0=({[0]=b('Y ACE'),b(''),b('GEBr≈dM'),b('NÛUL ÛW@'),b('qÕUC[')})[H(4,o.stage or 0)]a.text(16,h+34,eJ(o.rate)..b('A‘z ')..a.money(o.weeklyPay)..b('/ ¬∑ ')..e0,444,17)
a.btn(14,h+60,224,46,b('ı ')..a.money(p(25,o.weeklyPay*4)),function()if not g.payLoan(o,p(25,o.weeklyPay*4))then a.err=b('¯Z@*QKf.')end
end)a.btn(242,h+60,224,46,b('√÷HAr'),function()
if not g.payLoan(o,bj)then a.err=b('¯ ')..a.dollars(math.ceil(bj))end
end)h=h+120
end
end
if not co then a.text(16,h+4,b('˝hGiAuDQ.'),448,18);h=h+32 end
if d then
local U=g.creditLimit()h=a.wrap(U>0 and b('–ë‘GKHt ')..a.dollars(U)..b('O 10,4%A‘.')
or b('–ë◊Ã,KYLJt€dK¡ G=~i„Àp¡.'),h+4,444,24)+8
local u=8
local function ca(E)local G=10;while E/G>=100 do G=G*10 end;return T(E/G)*G end
for y,aN in ipairs(U>4000 and{ca(U/4),ca(U/2),ca(U)}or{100,400,1000})do
if aN<=U then
a.btn(u,h,149,60,a.money(aN),function()local bl=math.ceil(aN*(aN>4000 and 0.01 or 0.025))a.confirm(b('ıHÊho ')..a.dollars(aN)..'?',b('¿¡ ')..a.dollars(bl)..b('ADhˆV10,4%‘⁄FsZ¡›E„diN@QƒQNH ÛW@.'),function()
local v,F=g.takeLoan(aN,0.104,bl,'general',false);a.err=not v and F or nil
end,b('ı'))end)u=u+157
end
end
if u>8 then h=h+70 end
a.btn(8,h,464,60,b('–£„Àp¡ $120z 7,5%z $8ADhˆ'),function()
local cF=false
for y,m in ipairs(Z.contacts)do if(m.trust or 0)>=60 then cF=true end end
local v,F=g.takeLoan(120,0.075,8,'student',cF);a.err=not v and F or nil
end)else
a.text(16,h+8,b('–ë H G=~A‘E“.'),448,18)end
else
local bz=g.countryLaw(k.C(a.hero))local h=76
a.btn(284,68,188,44,b('˝“CIÀ'),a.go('law_code'))a.bold(16,h,k.title(k.Countries()[k.C(a.hero)]or{})or'',260,20)h=a.wrap((bz.betRule==0 and b('˜*»◊qfF')or bz.betRule==1 and b('˜*» G=~O J˘fF')or b('˜*»pqˇfF'))
..(bz.debtArrest and b('√tjOŸ^DhˆF')or b('√t∆CÛˆF'))..(bz.courtIndep>=7 and b('˜∆XÙV]MƒuGO≈ÌQ.')or b('˜pÙ,^ ]M*^“jW.')),h+38,444,24)+10
if g.legalCase then
local bc=g.legalCase
h=a.Code.card(bc,h)end
if d then
a.btn(8,h,464,60,b('–¢¡ '),a.go('street'))end
end
a.bottom(a.go(d and'place'or'deals'))end
local function dU()local c=a.person
if not c then a.screen='start';return end
a.header(b('–ñP~„+'))a.bold(16,92,c.name,448,30)a.text(16,134,t.birthYear(c)..'‚Äì'..a.year,448,22)local h=a.wrap((g.epitaph()..'.'):gsub('%.%.$','.')..(c.deathNote and' '..c.deathNote or''),172,444,26)+8
a.line(14,h,466,h);h=h+10
for y,G in ipairs(g.lifeSummary())do h=a.wrap(G,h,444,26)+8 end
local cP=t.bioLines(c)local cL=a.Family and#a.Family.heirs()or 0
for R=1,#cP do if h<(cL>0 and 420 or 500)then h=a.wrap(cP[R],h,444,22,2)+6 end end
if cL>0 then a.btn(8,496,464,64,b('¿E⁄ŸpC]S q¡M'),a.go('heir'))end
a.btn(8,568,464,64,b('ﬂÂHÓˆ '),function()a.inGame=false;a.Guide.newGame()end)a.btn(8,640,464,58,b('–ó —Ñ'),function()a.inGame=false;a.open('roster',3)end)a.btn(8,706,464,58,b('ﬂ YÀ·I'),function()a.inGame=false;a.screen='start'end)
end
function g.pack()local m=g.course
local dN=m and table.concat({m.targetEdu,m.cid,a7(m.name),m.classesNeed,m.classesDone,m.missed,m.sponsored and 1 or 0},':')or''local b0={}for y,M in ipairs(g.loans)do
b0[#b0+1]=table.concat({M.id,M.country,string.format('%.2f',M.principal),string.format('%.4f',M.rate),string.format('%.2f',M.accruedInt),M.weeklyPay,M.nextDueDay,M.stage,M.kind},':')
end
return g.prisonDays..'|'..dN..'|'..table.concat(b0,',')end
function g.unpack(ad)g.course,g.loans,g.legalCase,g.recovery,g.prisonDays,g.bioSaved=nil,{},nil,nil,0,false
g.bond,g.charityDay,g.lastSelfStudyDay,g.visitDay,g.servedDays=nil,-99,-1,nil,0
if not ad or ad==''then return end
local eK,bO,et=ad:match('^(%d+)|([^|]*)|(.*)$')g.prisonDays=tonumber(eK)or 0
if bO and bO~=''then
local dd,d,b3,dF,dA,ex,e_=bO:match('^(%d+):(%d+):([^:]*):(%d+):(%d+):(%d+):(%d+)$')if dd then
g.course={targetEdu=tonumber(dd),cid=tonumber(d),name=bk(b3),classesNeed=tonumber(dF),classesDone=tonumber(dA),missed=tonumber(ex),sponsored=e_=='1'}
end
end
for bi in(et or''):gmatch('[^,]+')do
local W,dH,eN,eS,dm,fg,eB,aL,en=bi:match('^(%d+):(%d+):([%d%.]+):([%d%.]+):([%d%.]+):(%d+):(%d+):(%d+):([^:]+)$')if W then
g.loans[#g.loans+1]={id=tonumber(W),country=tonumber(dH),principal=tonumber(eN),rate=tonumber(eS),
accruedInt=tonumber(dm),weeklyPay=tonumber(fg),nextDueDay=tonumber(eB),stage=tonumber(aL),kind=en}end
end
end
a.EduLaw=g
q.reg('edu_law',{countryLaw=g.countryLaw,arrestChance=g.arrestChance,accrueLoanDays=g.accrueLoanDays,payLoan=g.payLoan,
checkDeathBio=g.checkDeathBio,day_step=eE,week_end=function()local Q=g.bond
if Q and a.Jobs and a.Jobs.current then
Q.weeks=Q.weeks-1
if Q.weeks<=0 then g.bond=nil end
end
end,extra=function()local m=g.course
return{lc=g.legalCase,rec=g.recovery,bond=g.bond,ch=g.charityDay,st=g.lastSelfStudyDay,
v=g.visitDay,sd=g.servedDays,bio=g.bioSaved,fee=m and m.fee}end,setExtra=function(u)g.legalCase,g.recovery,g.bond=u.lc,u.rec,u.bond
g.charityDay,g.lastSelfStudyDay,g.visitDay,g.servedDays=u.ch or-99,u.st or-1,u.v,u.sd or 0
g.bioSaved=u.bio or false
if g.course then g.course.fee=u.fee or 40 end
end,pack=g.pack,unpack=g.unpack,deal_cards=function(ai)for y,M in ipairs(g.loans)do
if M.principal>0 then
ai[#ai+1]={b('˝: ')..a.dollars(math.ceil(M.principal+M.accruedInt)),function()a.open('bank',1)end}
break
end
end
if g.course then
ai[#ai+1]={b('–£¡: ')..g.course.classesDone..'/'..g.course.classesNeed,function()a.open('edu_law',1)end}end
if g.legalCase then
ai[#ai+1]={b('˜  ')..p(0,g.legalCase.dueDay-(a.elapsed or 0))..b(' .: ')..g.legalCase.charge,function()a.open('law',1)end}
end
end,screens={clinic=dV,edu_law=function()bR(1)end,bank=function()bR(2)end,law=function()bR(3)end,bio_end=dU,},})
end
