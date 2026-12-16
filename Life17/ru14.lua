local y=L17
do
local a=y.V
local T,C,t,A,P=y.math.fl,y.math.min,y.math.max,y.math.round,y.math.clamp
local b=a.L
local r,av,N=a.World,a.Hero,a.Scene
local u=N.dice
local function J(L)return b(L[1],L[2])end
local bz={{'Ğ£PréTí &CNùLÔæE.'},
{'ĞœÁÆOoe:AKqU EUù^ÓJCÑŠhË.'},{'Ğ‘+C GÈ qUd*UÈ S[VæUMDQ.'},
{'şf^ õfëKJÜZÁÔ[.'},{'ĞœUAÆ~=~×ÔãONTR ÷ù.'},{'Ğ­Ñ„y@d yGÉÍVã Åwäy×Qe.'},
{'÷NùZqQÈ^ÓoeAÔWç.'},{'õPØöOÁ ÕMé.'},{'Ğ£ IÑ„CG=~ ZÍËO]~,C~=~iÄWçM:C.'},
{'õEËi+ö Jù öÒLOPÔ[é.'},{'ĞœÈÉÖACÜKNóep YVGDZHKÇŞKÇí.'},
{'şë^ Ğ—ZÌ=ÍVã ÁA^Í Ğ“YÏ.'},{'÷ÛêEMA+ALG&KJYrjfZuwÃV1896Ô.'},
{'úÑ„ÈiUNoQC*ÍLN ùÊ~.'},{'ıyI YdJZOÁ^ Ğ›ÎVãæOREBIé Ğ¥.'},
{'÷ÈOôJrOZXíWw1826ÔİÏ 1823-S.'},{'ıNÎödÕLqJ^OçM×ÍVãŞÖ@Õ.'},
{'ÀNCçGÑ„OØôJA Ğ›ÚÜA 1868ÔFúd íLA@e.'},{'úåÈB=ùêOÏÆŞJÙŞÄWçãÈ.'},
{'Ğ¨ï=jQæÖ=éP~WK×ACÕ.'},{'úTPY~ChU×ïEAoñU G.'},{'Ğ“åA[OEpNXQdRqZÓWTFsã,CtCO.'},
{'Ğœhh- hOKç+ùHÄuAKf.'},{'Ğ‘ÌÈİö h YMé.'},{'Ğ§WçÄHÉZEVãAãE.'},
{'Ğ¨ÛËBÏAÅTd=ÍVã GÅAAÅ õfT.'},{'õ ĞRIJ éP+AYAfÎöPIùöİÏCIáFĞ­iGJ.'},
{'ÀXMd^åYæqUHe ÿÁAAqOREÈ.'},{'ıÈİ]ACÜKZQ U.'},{'Ğ£iJÈ eà Ì,ğ^ .'},
{'Ğ—WG HAj~AÒ,ît@H StEäVãPTCGo.'},{'Ğ‘ÛjTCY@HOY,î q~ğSKç+ùH×.'},
{'ıoOö,LBUñAqfjföeVMj[.'},{'Ğ¢ÓÓMBë@QL ÈG,LŞÖêÅ.'},{'õ Ğ*ÏZHAÚæITS ùQ:AAZTS äyX.'},
{'Ğ›UçùjQpNóHKUt=ÍK=Ñ„+.'},{'s-JÈ ûXY*üL û=üCW@-ERfUÈ:Ş &.'},{'÷ yãA:APETAÜPdBY@.'},
{'ĞœI H^ğjNMVEZĞ*Ï.'},{'Ğ£dNÁdëRjTpäKZÅE.'},{'Ğ ZÑ„YéS EeCNé.'},
{'ÀNAjZEÛ^Y fÿ+A Ğ¯U e Q^X.'},{'Ğ›+i[QeŞ Ğ—JOÏ^ÄQqCÏQIAÔ.'},
{'ÃdoAé+UC=ÜVãòÏM.'},}local cX={{1826,'Ğ’Ğ¾ Ğ¤Ñ€Ğ°Ğ½Ñ†Ğ¸Ğ¸ ÑĞ´ĞµĞ»Ğ°Ğ»Ğ¸ Ğ¿ĞµÑ€Ğ²Ñ‹Ğ¹ ÑĞ½Ğ¸Ğ¼Ğ¾Ğº ÑĞ²ĞµÑ‚Ğ¾Ğ¼. Ğ’Ñ‹Ğ´ĞµÑ€Ğ¶ĞºĞ° Ğ½ĞµÑĞºĞ¾Ğ»ÑŒĞºĞ¾ Ñ‡Ğ°ÑĞ¾Ğ².','In France the first photograph was made. The exposure took hours.'},
{1844,'ĞœĞ¾Ñ€Ğ·Ğµ Ğ¿ĞµÑ€ĞµĞ´Ğ°Ğ» Ğ¿Ğ¾ Ğ¿Ñ€Ğ¾Ğ²Ğ¾Ğ´Ñƒ Ğ¿ĞµÑ€Ğ²ÑƒÑ Ñ‚ĞµĞ»ĞµĞ³Ñ€Ğ°Ğ¼Ğ¼Ñƒ Ğ¼ĞµĞ¶Ğ´Ñƒ Ğ³Ğ¾Ñ€Ğ¾Ğ´Ğ°Ğ¼Ğ¸.','Morse sent the first telegram between two cities.'},{1846,'Ğ’Ñ€Ğ°Ñ‡Ğ¸ Ğ²Ğ¿ĞµÑ€Ğ²Ñ‹Ğµ ÑƒÑÑ‹Ğ¿Ğ¸Ğ»Ğ¸ Ğ±Ğ¾Ğ»ÑŒĞ½Ğ¾Ğ³Ğ¾ ÑÑ„Ğ¸Ñ€Ğ¾Ğ¼ Ğ¿ĞµÑ€ĞµĞ´ Ğ¾Ğ¿ĞµÑ€Ğ°Ñ†Ğ¸ĞµĞ¹.','Doctors put a patient to sleep with ether before surgery.'},
{1863,'Ğ’ Ğ›Ğ¾Ğ½Ğ´Ğ¾Ğ½Ğµ Ğ¾Ñ‚ĞºÑ€Ñ‹Ğ»Ğ¸ Ğ¶ĞµĞ»ĞµĞ·Ğ½ÑƒÑ Ğ´Ğ¾Ñ€Ğ¾Ğ³Ñƒ Ğ¿Ğ¾Ğ´ Ğ·ĞµĞ¼Ğ»Ñ‘Ğ¹.','London opened a railway under the ground.'},{1869,'ĞœĞµĞ½Ğ´ĞµĞ»ĞµĞµĞ² Ñ€Ğ°Ğ·Ğ»Ğ¾Ğ¶Ğ¸Ğ» ÑĞ»ĞµĞ¼ĞµĞ½Ñ‚Ñ‹ Ğ¿Ğ¾ Ñ‚Ğ°Ğ±Ğ»Ğ¸Ñ†Ğµ Ğ¸ Ğ¾ÑÑ‚Ğ°Ğ²Ğ¸Ğ» Ğ¿ÑƒÑÑ‚Ñ‹Ğµ Ğ¼ĞµÑÑ‚Ğ°. Ğ˜Ñ… Ğ·Ğ°Ğ¿Ğ¾Ğ»Ğ½ÑÑ‚.','Mendeleev laid out the elements in a table and left gaps. They will be filled.'},
{1876,'Ğ‘ĞµĞ»Ğ» Ğ·Ğ°Ğ¿Ğ°Ñ‚ĞµĞ½Ñ‚Ğ¾Ğ²Ğ°Ğ» Ñ‚ĞµĞ»ĞµÑ„Ğ¾Ğ½.','Bell patented the telephone.'},{1879,'Ğ­Ğ´Ğ¸ÑĞ¾Ğ½ Ğ¿Ğ¾ĞºĞ°Ğ·Ğ°Ğ» Ğ»Ğ°Ğ¼Ğ¿Ñƒ, ĞºĞ¾Ñ‚Ğ¾Ñ€Ğ°Ñ Ğ³Ğ¾Ñ€Ğ¸Ñ‚ Ğ½Ğ¾Ñ‡ÑŒ Ğ½Ğ°Ğ¿Ñ€Ğ¾Ğ»Ñ‘Ñ‚.','Edison showed a lamp that burns all night.'},{1885,'ĞŸĞ°ÑÑ‚ĞµÑ€ Ğ²Ğ¿ĞµÑ€Ğ²Ñ‹Ğµ Ğ¿Ñ€Ğ¸Ğ²Ğ¸Ğ» Ñ‡ĞµĞ»Ğ¾Ğ²ĞµĞºĞ° Ğ¾Ñ‚ Ğ±ĞµÑˆĞµĞ½ÑÑ‚Ğ²Ğ°.','Pasteur gave the first rabies vaccine to a person.'},
{1886,'Ğ‘ĞµĞ½Ñ† Ğ¿Ğ¾Ğ»ÑƒÑ‡Ğ¸Ğ» Ğ¿Ğ°Ñ‚ĞµĞ½Ñ‚ Ğ½Ğ° ĞºĞ¾Ğ»ÑÑĞºÑƒ Ğ±ĞµĞ· Ğ»Ğ¾ÑˆĞ°Ğ´Ğ¸.','Benz patented a carriage without a horse.'},{1895,'Ğ ĞµĞ½Ñ‚Ğ³ĞµĞ½ ÑƒĞ²Ğ¸Ğ´ĞµĞ» ĞºĞ¾ÑÑ‚Ğ¸ ÑĞºĞ²Ğ¾Ğ·ÑŒ ĞºĞ¾Ğ¶Ñƒ. Ğ‘Ñ€Ğ°Ñ‚ÑŒÑ Ğ›ÑĞ¼ÑŒĞµÑ€ Ğ¿Ğ¾ĞºĞ°Ğ·Ğ°Ğ»Ğ¸ ĞºĞ¸Ğ½Ğ¾.','Roentgen saw bones through skin. The Lumiere brothers showed moving pictures.'},
{1901,'Ğ’Ñ€ÑƒÑ‡Ğ¸Ğ»Ğ¸ Ğ¿ĞµÑ€Ğ²Ñ‹Ğµ ĞĞ¾Ğ±ĞµĞ»ĞµĞ²ÑĞºĞ¸Ğµ Ğ¿Ñ€ĞµĞ¼Ğ¸Ğ¸.','The first Nobel Prizes were awarded.'},{1903,'Ğ‘Ñ€Ğ°Ñ‚ÑŒÑ Ğ Ğ°Ğ¹Ñ‚ Ğ¿Ñ€Ğ¾Ğ»ĞµÑ‚ĞµĞ»Ğ¸ Ğ´Ğ²ĞµĞ½Ğ°Ğ´Ñ†Ğ°Ñ‚ÑŒ ÑĞµĞºÑƒĞ½Ğ´.','The Wright brothers flew for twelve seconds.'},{1911,'ĞĞ¼ÑƒĞ½Ğ´ÑĞµĞ½ Ğ´Ğ¾ÑˆÑ‘Ğ» Ğ´Ğ¾ Ğ®Ğ¶Ğ½Ğ¾Ğ³Ğ¾ Ğ¿Ğ¾Ğ»ÑÑĞ°.','Amundsen reached the South Pole.'},
{1912,'Â«Ğ¢Ğ¸Ñ‚Ğ°Ğ½Ğ¸ĞºÂ» Ğ½Ğµ Ğ´Ğ¾ÑˆÑ‘Ğ» Ğ´Ğ¾ ĞÑŒÑ-Ğ™Ğ¾Ñ€ĞºĞ°.','The Titanic never reached New York.'},{1922,'Ğ˜Ğ½ÑÑƒĞ»Ğ¸Ğ½ ÑĞ¿Ğ°Ñ Ğ¿ĞµÑ€Ğ²Ğ¾Ğ³Ğ¾ Ğ±Ğ¾Ğ»ÑŒĞ½Ğ¾Ğ³Ğ¾ Ğ´Ğ¸Ğ°Ğ±ĞµÑ‚Ğ¾Ğ¼.','Insulin saved the first patient with diabetes.'},{1927,'Ğ›Ğ¸Ğ½Ğ´Ğ±ĞµÑ€Ğ³ Ğ¿ĞµÑ€ĞµĞ»ĞµÑ‚ĞµĞ» Ğ¾ĞºĞµĞ°Ğ½ Ğ¾Ğ´Ğ¸Ğ½. ĞšĞ¸Ğ½Ğ¾ Ğ·Ğ°Ğ³Ğ¾Ğ²Ğ¾Ñ€Ğ¸Ğ»Ğ¾.','Lindbergh crossed the ocean alone. Films began to talk.'},
{1928,'Ğ¤Ğ»ĞµĞ¼Ğ¸Ğ½Ğ³ Ğ·Ğ°Ğ±Ñ‹Ğ» Ğ²Ñ‹Ğ¼Ñ‹Ñ‚ÑŒ Ğ¿Ğ¾ÑÑƒĞ´Ñƒ Ğ¸ Ğ¾Ñ‚ĞºÑ€Ñ‹Ğ» Ğ¿ĞµĞ½Ğ¸Ñ†Ğ¸Ğ»Ğ»Ğ¸Ğ½.','Fleming forgot to wash the dishes and found penicillin.'},{1930,'ĞĞ°ÑˆĞ»Ğ¸ ĞŸĞ»ÑƒÑ‚Ğ¾Ğ½. Ğ˜Ğ¼Ñ Ğ¿Ñ€ĞµĞ´Ğ»Ğ¾Ğ¶Ğ¸Ğ»Ğ° ÑˆĞºĞ¾Ğ»ÑŒĞ½Ğ¸Ñ†Ğ°.','Pluto was found. A schoolgirl suggested the name.'},{1937,'ĞÑ‚ĞºÑ€Ñ‹Ğ»Ğ¸ Ğ¼Ğ¾ÑÑ‚ Ğ—Ğ¾Ğ»Ğ¾Ñ‚Ñ‹Ğµ Ğ’Ğ¾Ñ€Ğ¾Ñ‚Ğ°. Ğ Ğ°Ğ±Ğ¾Ñ‚Ğ°Ğ²ÑˆĞ¸Ñ… Ğ½Ğ° Ğ½Ñ‘Ğ¼ ÑĞ¿Ğ°ÑĞ°Ğ»Ğ° ÑĞµÑ‚ĞºĞ°.','The Golden Gate Bridge opened. A net saved many of its builders.'},
{1938,'Ğ’ Ğ’ĞµĞ½Ğ³Ñ€Ğ¸Ğ¸ Ğ·Ğ°Ğ¿Ğ°Ñ‚ĞµĞ½Ñ‚Ğ¾Ğ²Ğ°Ğ»Ğ¸ ÑˆĞ°Ñ€Ğ¸ĞºĞ¾Ğ²ÑƒÑ Ñ€ÑƒÑ‡ĞºÑƒ.','The ballpoint pen was patented in Hungary.'},{1947,'Ğ˜Ğ·Ğ¾Ğ±Ñ€ĞµĞ»Ğ¸ Ñ‚Ñ€Ğ°Ğ½Ğ·Ğ¸ÑÑ‚Ğ¾Ñ€. ĞĞ½ Ğ¼ĞµĞ½ÑŒÑˆĞµ ÑĞ¿Ğ¸Ñ‡ĞºĞ¸.','The transistor was invented. It is smaller than a match.'},{1953,'Ğ›ÑĞ´Ğ¸ Ğ¿Ğ¾Ğ´Ğ½ÑĞ»Ğ¸ÑÑŒ Ğ½Ğ° Ğ­Ğ²ĞµÑ€ĞµÑÑ‚ Ğ¸ Ğ¿Ñ€Ğ¾Ñ‡Ğ»Ğ¸, ĞºĞ°Ğº ÑĞ²Ñ‘Ñ€Ğ½ÑƒÑ‚Ğ° Ğ¼Ğ¾Ğ»ĞµĞºÑƒĞ»Ğ° Ğ¶Ğ¸Ğ·Ğ½Ğ¸.','People climbed Everest and learned how the molecule of life is coiled.'},
{1957,'ĞŸĞµÑ€Ğ²Ñ‹Ğ¹ ÑĞ¿ÑƒÑ‚Ğ½Ğ¸Ğº Ğ¿Ğ¸Ñ‰Ğ¸Ñ‚ Ğ½Ğ°Ğ´ Ğ³Ğ¾Ğ»Ğ¾Ğ²Ğ¾Ğ¹. Ğ•Ğ³Ğ¾ ÑĞ»Ñ‹ÑˆĞ½Ğ¾ Ğ¿Ğ¾ Ñ€Ğ°Ğ´Ğ¸Ğ¾.','The first satellite beeps overhead. The radio picks it up.'},{1961,'Ğ“Ğ°Ğ³Ğ°Ñ€Ğ¸Ğ½ Ğ¾Ğ±Ğ»ĞµÑ‚ĞµĞ» Ğ—ĞµĞ¼Ğ»Ñ Ğ·Ğ° 108 Ğ¼Ğ¸Ğ½ÑƒÑ‚.','Gagarin went round the Earth in 108 minutes.'},{1967,'Ğ’ ĞšĞµĞ¹Ğ¿Ñ‚Ğ°ÑƒĞ½Ğµ Ğ²Ğ¿ĞµÑ€Ğ²Ñ‹Ğµ Ğ¿ĞµÑ€ĞµÑĞ°Ğ´Ğ¸Ğ»Ğ¸ ÑĞµÑ€Ğ´Ñ†Ğµ.','The first heart transplant was done in Cape Town.'},
{1969,'Ğ§ĞµĞ»Ğ¾Ğ²ĞµĞº Ğ½Ğ°ÑÑ‚ÑƒĞ¿Ğ¸Ğ» Ğ½Ğ° Ğ›ÑƒĞ½Ñƒ. Ğ¡Ğ»ĞµĞ´Ñ‹ Ğ¾ÑÑ‚Ğ°Ğ½ÑƒÑ‚ÑÑ Ğ½Ğ° Ğ¼Ğ¸Ğ»Ğ»Ğ¸Ğ¾Ğ½Ñ‹ Ğ»ĞµÑ‚.','A man stepped on the Moon. The prints will last for millions of years.'},{1971,'ĞŸĞ¾ ÑĞµÑ‚Ğ¸ Ğ¾Ñ‚Ğ¿Ñ€Ğ°Ğ²Ğ¸Ğ»Ğ¸ Ğ¿ĞµÑ€Ğ²Ğ¾Ğµ ÑĞ»ĞµĞºÑ‚Ñ€Ğ¾Ğ½Ğ½Ğ¾Ğµ Ğ¿Ğ¸ÑÑŒĞ¼Ğ¾. Ğ¢ĞµĞºÑÑ‚ ĞµĞ³Ğ¾ Ğ·Ğ°Ğ±Ñ‹Ğ»Ğ¸.','The first e-mail was sent. Nobody remembers what it said.'},
{1973,'Ğ¡Ğ´ĞµĞ»Ğ°Ğ»Ğ¸ Ğ¿ĞµÑ€Ğ²Ñ‹Ğ¹ Ğ·Ğ²Ğ¾Ğ½Ğ¾Ğº Ñ Ğ¼Ğ¾Ğ±Ğ¸Ğ»ÑŒĞ½Ğ¾Ğ³Ğ¾ Ñ‚ĞµĞ»ĞµÑ„Ğ¾Ğ½Ğ°. ĞŸĞ¾Ğ·Ğ²Ğ¾Ğ½Ğ¸Ğ»Ğ¸ ĞºĞ¾Ğ½ĞºÑƒÑ€ĞµĞ½Ñ‚Ñƒ.','The first mobile phone call was made. It was to a rival.'},{1980,'ĞÑĞ¿Ñ‹ Ğ½Ğ° Ğ—ĞµĞ¼Ğ»Ğµ Ğ±Ğ¾Ğ»ÑŒÑˆĞµ Ğ½ĞµÑ‚: Ğ¾Ğ±ÑŠÑĞ²Ğ¸Ğ»Ğ¸ Ğ²Ñ€Ğ°Ñ‡Ğ¸ Ğ²ÑĞµĞ³Ğ¾ Ğ¼Ğ¸Ñ€Ğ°.','Smallpox is gone from the Earth, the doctors of the world declared.'},
{1986,'ĞšĞ¾Ğ¼ĞµÑ‚Ğ° Ğ“Ğ°Ğ»Ğ»ĞµÑ Ğ²ĞµÑ€Ğ½ÑƒĞ»Ğ°ÑÑŒ, ĞºĞ°Ğº Ğ¾Ğ±ĞµÑ‰Ğ°Ğ»Ğ°.','Halley\'s comet came back as promised.'},{1989,'Ğ¡Ñ‚ĞµĞ½Ğ° Ğ² Ğ‘ĞµÑ€Ğ»Ğ¸Ğ½Ğµ Ğ¿Ğ°Ğ»Ğ° Ğ·Ğ° Ğ¾Ğ´Ğ½Ñƒ Ğ½Ğ¾Ñ‡ÑŒ.','The wall in Berlin fell in one night.'},{1990,'ĞĞ° Ğ¾Ñ€Ğ±Ğ¸Ñ‚Ñƒ Ğ²Ñ‹Ğ²ĞµĞ»Ğ¸ Ñ‚ĞµĞ»ĞµÑĞºĞ¾Ğ¿ Â«Ğ¥Ğ°Ğ±Ğ±Ğ»Â». ĞĞ½ Ğ±Ğ»Ğ¸Ğ·Ğ¾Ñ€ÑƒĞº, ĞµĞ¼Ñƒ ÑĞ´ĞµĞ»Ğ°ÑÑ‚ Ğ¾Ñ‡ĞºĞ¸.','The Hubble telescope went up. It is short-sighted and will get glasses.'},
{1991,'ĞÑ‚ĞºÑ€Ñ‹Ğ»Ğ¸ Ğ¿ĞµÑ€Ğ²Ñ‹Ğ¹ ÑĞ°Ğ¹Ñ‚. ĞĞ° Ğ½Ñ‘Ğ¼ Ğ½Ğ°Ğ¿Ğ¸ÑĞ°Ğ½Ğ¾, Ñ‡Ñ‚Ğ¾ Ñ‚Ğ°ĞºĞ¾Ğµ ÑĞ°Ğ¹Ñ‚.','The first website opened. It explains what a website is.'},{1997,'ĞšĞ¾Ğ¼Ğ¿ÑŒÑÑ‚ĞµÑ€ Ğ¾Ğ±Ñ‹Ğ³Ñ€Ğ°Ğ» Ñ‡ĞµĞ¼Ğ¿Ğ¸Ğ¾Ğ½Ğ° Ğ¼Ğ¸Ñ€Ğ° Ğ¿Ğ¾ ÑˆĞ°Ñ…Ğ¼Ğ°Ñ‚Ğ°Ğ¼.','A computer beat the world chess champion.'},{2001,'ĞĞ°Ñ‡Ğ°Ğ»Ğ° Ñ€Ğ°Ğ±Ğ¾Ñ‚Ñƒ ÑĞ½Ñ†Ğ¸ĞºĞ»Ğ¾Ğ¿ĞµĞ´Ğ¸Ñ, ĞºĞ¾Ñ‚Ğ¾Ñ€ÑƒÑ Ğ¿Ğ¸ÑˆÑƒÑ‚ Ğ²ÑĞµ.','An encyclopedia that everybody writes has started.'},
{2004,'Ğ”Ğ²Ğ° Ğ¼Ğ°Ñ€ÑĞ¾Ñ…Ğ¾Ğ´Ğ° Ñ€Ğ°ÑÑÑ‡Ğ¸Ñ‚Ğ°Ğ½Ñ‹ Ğ½Ğ° Ğ´ĞµĞ²ÑĞ½Ğ¾ÑÑ‚Ğ¾ Ğ´Ğ½ĞµĞ¹. ĞĞ´Ğ¸Ğ½ Ğ¿Ñ€Ğ¾Ñ€Ğ°Ğ±Ğ¾Ñ‚Ğ°ĞµÑ‚ Ñ‡ĞµÑ‚Ñ‹Ñ€Ğ½Ğ°Ğ´Ñ†Ğ°Ñ‚ÑŒ Ğ»ĞµÑ‚.','Two Mars rovers were built for ninety days. One will work for fourteen years.'},{2012,'ĞĞ°ÑˆĞ»Ğ¸ Ñ‡Ğ°ÑÑ‚Ğ¸Ñ†Ñƒ, ĞºĞ¾Ñ‚Ğ¾Ñ€ÑƒÑ Ğ¸ÑĞºĞ°Ğ»Ğ¸ Ğ¿Ğ¾Ñ‡Ñ‚Ğ¸ Ğ¿Ğ¾Ğ»Ğ²ĞµĞºĞ°.','A particle sought for almost half a century was found.'},
{2015,'Ğ“Ñ€Ğ°Ğ²Ğ¸Ñ‚Ğ°Ñ†Ğ¸Ğ¾Ğ½Ğ½Ñ‹Ğµ Ğ²Ğ¾Ğ»Ğ½Ñ‹ Ğ²Ğ¿ĞµÑ€Ğ²Ñ‹Ğµ ÑƒÑĞ»Ñ‹ÑˆĞ°Ğ»Ğ¸: Ğ´Ğ²Ğµ Ñ‡Ñ‘Ñ€Ğ½Ñ‹Ğµ Ğ´Ñ‹Ñ€Ñ‹ ÑÑ‚Ğ¾Ğ»ĞºĞ½ÑƒĞ»Ğ¸ÑÑŒ Ğ¼Ğ¸Ğ»Ğ»Ğ¸Ğ°Ñ€Ğ´ Ğ»ĞµÑ‚ Ğ½Ğ°Ğ·Ğ°Ğ´.','Gravitational waves were first heard: two black holes met a billion years ago.'},{2019,'ĞŸĞ¾ĞºĞ°Ğ·Ğ°Ğ»Ğ¸ Ğ¿ĞµÑ€Ğ²Ñ‹Ğ¹ ÑĞ½Ğ¸Ğ¼Ğ¾Ğº Ñ‡Ñ‘Ñ€Ğ½Ğ¾Ğ¹ Ğ´Ñ‹Ñ€Ñ‹. ĞŸĞ¾Ñ…Ğ¾Ğ¶Ğµ Ğ½Ğ° Ğ±ÑƒĞ±Ğ»Ğ¸Ğº.','The first picture of a black hole was shown. It looks like a bagel.'},
}local p={n=0}local g={}a.Facts=g
local function dn()local ad,bb,bk,aj={},nil,nil,0
for o,x in ipairs(r.Cities())do if not x.ghost then ad[#ad+1]=o;aj=aj+x.pop;if not bb or x.pop>r.Cities()[bb].pop then bb=o end;if not bk or x.pop<r.Cities()[bk].pop then bk=o end end end
local function bX(o)return r.title(r.Cities()[o])end
local c=u(6)if c==1 then return b('÷ÅZÌ=ZïG^òÊw')..bX(bb)..', '..a.num(r.Cities()[bb].pop)..b(' .')end
if c==2 then return bX(bk)..b('wÒr ğS ')..a.num(r.Cities()[bk].pop)..b('ÄWç,LğZ+öVáGñM.')end
if c==3 then local k=r.country(a.hero);local H=0;for O,o in ipairs(k.ids)do if a.Prison.has(o)then H=H+1 end end;return b('Ğ¢öqAAÍCIÜw')..H..b('FúØ=ËZSE[ŞIöPÁË [.')end
if c==4 then return b('õğÁáGjZ ')..a.num(aj)..b('ÄWçFìPLD.')end
local f=ad[u(#ad)];local x=r.Cities()[f]if c==5 and x.now>0 then return bX(f)..b('CYoeAÄw')..a.lower(r.product(x,1))..'.'end
local k=0;for O in pairs(a.Doom.hits())do k=k+1 end
return k>0 and b('Ğ“EÚ,Bëd=ödh^AÍBÏw')..k..'.'or b('÷*&ÈÔ]:CANËèQBA íQ,î^ChöÿKf.')
end
function g.take()p.n=p.n%#bz+1;return p.n%4==0 and dn()or J(bz[(p.n*17+(a.seed or 1))%#bz+1])end
function g.line()local R=T((a.elapsed or 0)/7);if p.w~=R or not p.s then p.w,p.s=R,g.take()end;return p.s end
local j={{{'À'},{'ø+~ïù^CMïZ+QCITwû{n}ü Ğ˜CÅ&,ONJ JÉ.'},true,
{{'Ğ uMXHC]Á'},{mood=8,fame=1},{'úp^jQ.'}},{{'s&H^ $2'},{cash=-2,mood=4},{'sJAdJÊÕFúdBI.'}}},
{{'Ğ§ '},{'Ğ£EÉAJAèÓä FõãEOJ:ÆAFõ ÇZXMwûõNUÊ,Pèü.'},nil,
{{'õ'},{mood=8,fame=2},{'Ğ¥MANÎYAAFú Gäè.'}},{{'úØÙ'},{mood=2,stress=3},{'ú×Ö@QeV~[ ÓQ.'}}},
{{'Ğ¦ '},{'s YTiJùİçJCW+FúPØTôeidWTLCG,OMÆÉÜJdÕ.'},nil,
{{'ıÙ AGÇöz $1'},{cash=-1,mood=12},{'úOW ÓÌA^ByFÀyOU.'}},{{'Ğ˜ÏOKY'},{stress=-2},{'÷W ÁOKYA  äCGEÎ.'}}},
{{'Ğ‘'},{'õò+ZM,AdZM*:AÔEVqR,Or ûÒrdW ÓEü.'},nil,{{'ßÏáGjG'},{mood=12,energy=-10,stress=-8},{'÷MïM,A^ qÕ,D~SFĞ‘W ÓE.'}},{{'ıHOæqR~'},function(d)if u(3)==1 then d.cash=d.cash+22;return b('Ğ–RML $22FĞ˜ ÿÁP+ò*.')end;d.energy=t(0,d.energy-14);return b('Ğ§NôCÅqJCi@äU.')end}},
{{'ı^OÊ'},{'ı Á^AÍBrÅLDZÓoFsïRNÔ]&wûúñÏÇQFĞ—+o,Æ^ÚŞIHü.'},nil,
{{'sNÙê'},{mood=7,stress=-6},{'Ğ§ëDhöÉdJ×VGÆŞIôJ.'}},{{'úIÙ ÊyIz $2'},{cash=-2,mood=3},{'ı Á^ ÊyIÑ„Ø.'}}},
{{'Ğ›'},{'ßBWÿæÇdIFĞ“YËèw] rFõGEè:K@ e.'},nil,{{'Ğ‘  $2'},function(d)if d.cash<2 then a.err=b('ø $2.');return false end;d.cash=d.cash-2;local V=u(10);if V==1 then d.cash=d.cash+45;return b('ìÉIJKfV$45FĞ“OÅqJCPyãU.')elseif V<5 then d.rations=(d.rations or 0)+3;return b('Ğ“rFúC* qP[éLtiÖU.')end;return b('ÀGFĞ“rOéÎ.')end},{{'ÀEGCÅqH'},{mood=5},{'õGEèÉIÄWçV~GÖiäÉIBN.'}}},
{{'øT^REÿ'},{'õK@ÄuîàæG-G^RI@Q E=ABGtï^EÏFúL G Z,Lò×ÄHANÜ.'},nil,
{{'sÚÏæPÎ'},{mood=10,energy=-6},{'Ğ¢D~S,îæYô ÿÁPMYr.'}},{{'÷HLiÎH'},{energy=12,stress=-10},{'Ğ£EÉİÎJrA G+=TR.'}}},
{{'Ğ§u^dÜ'},{'Ğ‘fËZuİJ &+ùHFĞ“E qCà*HáGÄuO[~.'},nil,{{'sIÏH S^ñ'},{energy=15},{'Ğ›Äupjeù.'}},{{'sIÏH S^İÕ'},{mood=12,stress=-6},{'õZJL ÚE@JrFÃICÒYöAVGDZW.'}}},
{{'Ğ¤Ñ„'},{'Ğ¤GIÑ„İoOGH ÚCÄCÁ:K ETSCÁ*.'},nil,{{'õ'},{mood=9,fame=1},{'ıGÕèYJFßPÌEÊwûVMQeVÀÁü.'}},{{'úMXHe'},{stress=-1},{'õïGAuOØôJCFúÉÍ Íğ.'}}},
{{'şÑ=^ Û*'},{'÷*&AK]ZÁñNUMCAËFşMCGoVÓd,^ YZÜÚ.'},nil,
{{'÷HLIH'},function(d)if u(12)<=d.stats[4]then d.mood=P((d.mood or 60)+12,0,100);return b('ìÉIJ,DZEÎ YöF÷*&Oó ÇÕALBÏù.')end;d.mood=P((d.mood or 60)+5,0,100);return b('ĞœFûÀ&ÓoPfö,BfùiQü.')end},{{'s~ÙBÏù'},{mood=6},{'÷*&pà*áGp Ó.'}}},
{{'Ğ§Å[^AXy'},{'ø=ÿAÇàAÄÅ[LióFõÎ&ñE yBNåG.'},nil,{{'úÜRACG^ÓÚ'},{mood=5,fame=2},{'Ğ¢iZQÔ yóñEBI.'}},{{'ÀE[H^ Ö'},{cash=11,stress=2},{'Ğ˜ ÕPTÇÈLDZGS@e.'}}},
{{'÷ÜËÄWç'},{'øöAK]qCyJCÜSôMAAÍ FĞ¨M^AuFĞ˜ ÊNKç.'},'winter',{{'sÚE@He'},{mood=10},{'ıAÜPOÒ,îKNóe.'}},{{'sfHe Mé'},{mood=6,health=1},{'Ğ•S M Êy.'}}},
{{'Ğ—'},{'ĞR,ÆÌCQeFßæÖZäCñh,LDGDZS]&ğVGpí[.'},'august',{{'Ãí[HKf'},function(d)local k=u(12);d.cash=d.cash+k;return b('Ğ£EAC*EB=G^Wr ')..a.dollars(k)..'.'end},{{'Ãí[HO~'},{stress=-20,mood=8},{'÷WrCILtiI.'}}},
}for o,q in ipairs(j)do N.add({['fc_'..o]={thing=true,t=q[1],x=q[2],o={q[4],q[5]}}})end
local function aU(d)if not d.alive then return end
if a.noEvents or N.q[1]or not r.S(a.hero)or a.jailed and a.jailed()or(a.elapsed or 0)<(p.next or 20)or a.Trip and a.Trip.away()then return end
p.next=(a.elapsed or 0)+28+u(30)p.seen=p.seen or{}for O=1,8 do
local o=u(#j);local R=j[o][3];local G=a.current()if not p.seen[o]and(R~='winter'or(G==12 or G<=2)and a.heat(a.hero)<=2)and(R~='august'or G==8)then
local k=0;p.seen[o]=true;for O in pairs(p.seen)do k=k+1 end;if k>=#j-2 then p.seen={[o]=true}end
N.push('fc_'..o,{n=R==true and g.take()or nil});return
end
end
end
local function c3()if p.y==a.year then return end
if not p.y then p.y=a.year;return end
if a.current()<3 then return end
p.y=a.year
for O,s in ipairs(cX)do if s[1]==a.year then a.log(b('Ğœ'),b(s[2],s[3]));if a.Events then a.Events.news=b(s[2],s[3])end end end
end
y.reg('facts',{reset=function()p={n=0}end,week_end=aU,day_step=c3,extra=function()return p end,setExtra=function(B)p=B or{};p.n=p.n or 0 end})
end
do
local a=y.V
local T,C,t,A,P=y.math.fl,y.math.min,y.math.max,y.math.round,y.math.clamp
local b,aa=a.L,a.roll
local r,ab,av,N,aA=a.World,a.Civic,a.Hero,a.Scene,a.Week
local u=N.dice
local function J(L)return b(L[1],L[2])end
local function v()return a.elapsed or 0 end
local j
local function aQ()return{own={},ipo={}}end
j=aQ()local g={}a.Stock=g
function g.get()return j end
local cH={{'Ğ—'},{'À'},{'Ğ¢'},{'Ğ‘ Ğ›'},{'÷'},{'Ğ¤'},{'ú'},{'ø'},{'Ğ“'},{'Ğœ'},{'Ğ'},{'Ğ '}}
local cd={{''},{''},{''},{'Ñ„'},{''},{''},{''},{''}}local function cj(k)return'$'..T(k/100)..'.'..string.format('%02d',k%100)end
function g.name(f)
if f.k=='co'then return'Â«'..J(cH[f.b])..'Â»'end
if f.k=='fx'then return J(cd[(f.c-1)%#cd+1])..' Â· '..r.title(r.Countries()[f.c])end
return f.k=='bond'and b('Ğ“[RfËpÁ')or f.k=='fund'and b('Ğ¤ğS ÖM')or b('Ğ¦Ñ„E@jQ')
end
local function cg(f)if f.k=='co'then return r.product(r.Cities()[f.c],f.u)..', '..r.title(r.Cities()[f.c])end
return f.k=='fx'and b('ö')or f.k=='bond'and b('4%AÔVù+OÏDZÓo')or f.k=='fund'and b('ÜTŞòÚSp][')or b('Noe^ÄRTCWç')
end
local function bK()if not j.a then
j.a={{k='bond',p=2500,v=2500,h={2500}}}local cE,k={},#r.Cities()for c=1,k do local H=(aa(c,901,k)+c*7)%k+1;local x=r.Cities()[H]if#j.a<11 and not cE[H]and not x.ghost and x.items and x.items[1]then
cE[H]=true;local L=800+aa(H,902,40)*100
j.a[#j.a+1]={k='co',c=H,u=1,b=#j.a,p=A(L*(70+aa(H,903,70))/100),v=L,h={}}end end
if#j.a>4 then j.a[4].x=v()+250+u(300)end
end
local function bN(o)for O,f in ipairs(j.a)do if f.k==o then return true end end end
local function Z(o,H,L)j.a[#j.a+1]={k=o,c=H,p=L,v=L,h={}}end
if a.year>=1971 and not bN('fx')then for H=1,C(6,#r.Countries())do Z('fx',H,40+aa(H,905,30)*12)end end
if a.year>=1976 and not bN('fund')then Z('fund',nil,5000)end
if a.year>=2010 and not bN('coin')then Z('coin',nil,900)end
end
function g.fee()local x=r.city(a.hero)
if a.year>=1998 then return 3 elseif x and not x.ghost and x.class>=3 then return 10 elseif a.year>=1905 and x and not x.ghost then return 25 end end
local cM={{'àpMŞ Ñ„W*'},{'+îÎöCf'},{'RîôÕVÁ×ÕJtP['},{'IYÏeCtíé'}}
local cG={{'ó^CYÒ'},{'qGiLÆPØô q'},{'ÏöANÎJ ùJ~'},{'IÌàPØTôJC*È'}}
local function dx(d)bK()local cl=u(420)==1
local S,aY=0,0
for O,f in ipairs(j.a)do
local aN=f.p
if f.k=='co'then
local x=r.Cities()[f.c];local bd=ab.econState(x).id
f.v=t(60,A(f.v*(10000+({boom=f.v<20000 and 14 or 4,stable=6,stagnant=-3,decline=-25})[bd]+u(131)-66)/10000))
if a.Doom and a.Doom.hits()[f.c]and v()-a.Doom.hits()[f.c].d<7 then f.v=A(f.v*0.5);f.p=A(f.p*0.6)end
if u(60)==1 then local b5=u(2)==1;f.v=A(f.v*(b5 and 1.2 or 0.8));f.p=A(f.p*(b5 and 1.1 or 0.88));j.news={d=v(),s=g.name(f)..': '..J((b5 and cM or cG)[u(4)])}end
if f.x then f.p=A(f.p*1.008)+1
if v()>f.x then f.p,f.v,f.x,f.dead=4,60,nil,true;j.news={d=v(),s=g.name(f)..b(':p][ÆCÿR]@WFĞ‘JAE*LÉçM.')}end
else f.p=f.p+A((f.v-f.p)*0.05)end
f.p=t(4,A(f.p*(970+u(59))/1000));S=S+f.p;aY=aY+1
elseif f.k=='fx'then f.v=P(A(f.v*(995+u(9))/1000),10,4000);if u(220)==1 then f.v=A(f.v*0.6);j.news={d=v(),s=g.name(f)..b('wÕPÇJiM,ABUùAãE.')}end;f.p=t(5,f.p+A((f.v-f.p)*0.3)+u(5)-3)
elseif f.k=='coin'then f.p=P(A(f.p*(860+u(287))/1000),20,900000)end
if cl and f.k~='bond'and f.k~='fx'then f.p=t(4,A(f.p*0.62))end
f.h[#f.h+1]=aN;if#f.h>24 then table.remove(f.h,1)end
end
for O,f in ipairs(j.a)do if f.k=='fund'and aY>0 then local G=S/aY;if j.mean then f.p=t(50,A(f.p*P(G/j.mean,0.5,1.5)))end end end
j.mean=aY>0 and A(S/aY)or nil
if cl then j.news={d=v(),s=b('ú@^däFĞœNCà*ö,C~=~CGoòI[.')}end
if j.news and j.news.d==v()and next(j.own)then a.log(b('Ğ‘'),j.news.s)end
j.q=(j.q or 0)+1
if j.q>=13 then j.q=0;local X=0
for l,h in pairs(j.own)do local f=j.a[l];if f and h.n>0 then if f.k=='bond'then X=X+h.n*25 elseif f.k=='co'and not f.dead and not f.x then X=X+h.n*f.v*0.009 elseif f.k=='fund'then X=X+h.n*f.p*0.007 end end end
X=A(X/100);if X>0 then d.cash=d.cash+X;a.log(b('Ğ‘'),b('şôfLİùfw')..a.dollars(X)..'.')end
end
end
function g.buy(l,bg)local f,d,aH=j.a[l],a.person,g.fee()if not aH then a.err=b('úö[tjyIÆtRåHe.');return false end
local cB=f.p*(1+aH/1000)local h=j.own[l]or{n=0,b=0}local k=C(T(C(bg,d.cash)*100/cB),T(800000/f.p)-h.n)
if k<1 then a.err=b('øZ@*QKä^PÎ,LJCG=~AÆİ[.');return false end
return y.tx(function()local H=C(d.cash,math.ceil(k*cB/100));d.cash=d.cash-H;h.n=h.n+k;h.b=h.b+H;j.own[l]=h
a.err=b('ı: ')..k..b(' .  ')..a.dollars(H)..'.';av.gainCraft(d,11,u(4)==1 and 1 or 0);return true
end)end
function g.sell(l,cA)local f,d,h,aH=j.a[l],a.person,j.own[l],g.fee()if not aH or not h or h.n<1 then a.err=b('ÀE[HCuÆ=.');return false end
return y.tx(function()local k=cA and t(1,T(h.n*cA))or h.n;local X=T(k*f.p*(1-aH/1000)/100);local ba=A(h.b*k/h.n)d.cash=d.cash+X;h.n=h.n-k;h.b=h.b-ba;if h.n<1 then j.own[l]=nil end
a.err=b('ÀE[Tp ')..a.dollars(X)..(X>=ba and b(',è= ')or b(',  '))..a.dollars(math.abs(X-ba))..'.';return true
end)end
function g.look(l)local f,d=j.a[l],a.person
if r.S(a.hero)~=f.c then a.err=b('Ã]AÔEZ')..r.title(r.Cities()[f.c])..'.';return false end
if not aA.spend(120)then return false end
return y.tx(function()f.s=v();f.r=f.x and 0 or A(f.v*100/f.p);d.energy=t(0,d.energy-8);return true end)
end
function g.seen(f)if not f.s or v()-f.s>120 then return b('ĞùA íQPTVp]KÇSF÷ÑŠoLOÅ&ÊCé.')end
if f.r==0 then return b('ìAÒJ:CçAE*,ÉçMVXDéBRLCGEF÷*È^&@Ë^pÌq.')end
return f.r>=115 and b('ìAÒJw&Cf,PNh Çô~,ACGW]CïöeFĞùCGKÍZX][.')or f.r<=87 and b('ìAÒJ:OWô+ ùÓOp~,KqGCî GÅyFĞùBëùff.')
or b('ìAÒJ:PËp],PËKFĞ¦+ÄR+.')end
function g.expose(l)local f,d=j.a[l],a.person
if not(f.x and f.s and v()-f.s<=120)then return false end
return y.tx(function()f.p,f.v,f.x,f.dead=4,60,nil,true;d.cash=d.cash+60;a.Politics.addFame(r.S(a.hero)or f.c,10);a.err=b('Ğ“   Ñ„Ñ„ . õ $60   +10.');if a.Past then a.Past.add(b('ì×YàJp]V~GESDZWw')..g.name(f)..'.')end;return true end)
end
function g.worth(m)return t(0,a.Biz.liquidationValue(m))+t(0,A((j.avg and j.avg[m.id]or m.lastProfit or 0)*45))end
function g.issue(m,aM)local R=g.worth(m)if m.illegal then a.err=b('s=Ë ù^dDZN.');return false end
if R<5000 then a.err=b('Ğ‘ódNÁKWŞ $5000FõZQ^ ')..a.dollars(R)..'.';return false end
local c=j.ipo[m.id]or{s=0,m=60}if c.s+aM>80 then a.err=b('Ğ‘=Z80%İ[HÆ=.');return false end
return y.tx(function()local X=A(R*aM/100*0.92);a.person.cash=a.person.cash+X;c.s=c.s+aM;j.ipo[m.id]=c
a.err=b('ì×ÁeFõ ')..a.dollars(X)..'.'a.log(b('Ğ‘'),m.name..b(':İ[T ù ')..c.s..'%.');if a.Past and c.s==aM then a.Past.add(m.name..b('ÉW^d.'),true)end;return true
end)end
function g.buyback(m)local c,d=j.ipo[m.id],a.person;local H=A(g.worth(m)*c.s/100*1.1)if d.cash<H then a.err=b('ø ')..a.dollars(H)..'.';return false end
return y.tx(function()d.cash=d.cash-H;j.ipo[m.id]=nil;return true end)end
local dw=a.Biz.closeAndSellFirm
function a.Biz.closeAndSellFirm(cu)local m=a.Biz.firms[cu];local c=m and j.ipo[m.id];local R=c and a.Biz.liquidationValue(m)local Q,X=dw(cu)if Q and c then a.person.cash=t(0,a.person.cash-A(R*c.s/100));j.ipo[m.id]=nil end
return Q,X
end
local function de(d,ah)j.avg=j.avg or{}for o=#a.Biz.firms,1,-1 do local m=a.Biz.firms[o]j.avg[m.id]=A((j.avg[m.id]or m.lastProfit or 0)*0.85+(m.lastProfit or 0)*0.15)local c=j.ipo[m.id]if c then
local cn=A(t(0,m.lastProfit or 0)*c.s/100);local f=C(cn,t(0,m.cash));m.cash=m.cash-f;d.cash=t(0,d.cash-(cn-f))
c.m=P(c.m+((m.lastProfit or 0)>0 and 1 or-3),0,100)if c.s>50 and c.m<15 then
local z=m.name..b('wùNCJAuCOØFõÉYÏJAtö.');a.Biz.closeAndSellFirm(o);a.log(b('Ğ‘'),z);if ah then ah.stopReason=z end
elseif not a.noEvents and not N.q[1]and u(40)==1 and r.S(a.hero)then N.push('sx_meet',{f=m.id,n=m.name})end
end
end
end
local function a2(f,k)local c=j.ipo[f.f];if c then c.m=P(c.m+k,0,100)end end
N.add({sx_meet={t={'÷IUZùÜE'},x={'{n}F÷EÄWçVòÚSOBH ùLOKeHAEFÀN:Oã^ñIUDQdNEÚ.'},o={
{{'s[HdNEz $10'},function(d,f)if d.cash<10 then a.err=b('ø $10.');return false end;d.cash=d.cash-10;a2(f,12);return b('úØ=ËAECJ hTYT.')end},
{{'sMXHÄRËŞÁ'},function(d,f)a2(f,u(2)==1 and 10 or-4);d.stress=C(100,d.stress+4);return b('Ğ¦Ñ„ÖÄ*JğFú+C*ÇM^YPÕ^ ùf.')end},
{{'sÿH WZSÖ'},function(d,f)a2(f,16);d.stress=C(100,d.stress+10);return b('ĞWE@JCGFĞ¢NA^Ú Ò-GAHÔÖ.')end}}},
sx_tip={t={'Ğ¨Á  '},x={'ĞœN^WQewû{n}FøCI@ÊŞÕ[FĞ¢=~pIğZ+öü.'},o={{{'ıÙ^ $30'},function(d,f)bK();local c=j.a[f.i or 2];if d.cash<30 then a.err=b('ø $30.');return false end;if u(100)<=45 then c.p=A(c.p*1.25)else c.p=A(c.p*0.8)end;d.cash=d.cash-30;local h=j.own[f.i or 2]or{n=0,b=0};local k=t(1,T(3000/c.p));h.n,h.b=h.n+k,h.b+30;j.own[f.i or 2]=h;return b('ì ÕJFĞœN Gä:iAu.')end},
{{'sYS[&HLiÏ'},{stress=-2},{'ıANP Í*áGiäğp.'}}}}})local function ck(f,B,s,R,n)local k=#f.h+1;local aR,a0=f.p,f.p
for O,c in ipairs(f.h)do aR,a0=C(aR,c),t(a0,c)end
if a0-aR<f.p*0.06 then aR,a0=aR-f.p*0.05,a0+f.p*0.05 end
local bu,b0
for o=1,k do local c=f.h[o]or f.p;local bC,bD=B+A((o-1)*R/t(1,k-1)),s+n-A((c-aR)*n/t(1,a0-aR));if bu then a.line(bu,b0,bC,bD);a.line(bu,b0+1,bC,bD+1)end;bu,b0=bC,bD end
end
local function a3(f)local h=f.h[t(1,#f.h-3)]or f.p;local k=A((f.p-h)*100/t(1,h));return(k>0 and'+'or'')..k..'%'end
local function c7(l)local f,d,aH,h=j.a[l],a.person,g.fee(),j.own[l]a.header(g.name(f),cg(f))a.bold(16,82,cj(f.p),200,28);a.text(230,90,b(' ù ')..a3(f),230,18)a.box(14,124,452,130);ck(f,20,132,440,114)a.text(16,264,h and(b('Ğ£  ')..h.n..b(' .  ')..a.dollars(T(h.n*f.p/100))..b('VXYãT ')..a.dollars(h.b))or b('Ğ£Au *ÈDQ'),448,18)
a.text(16,290,aH and b('ıéjyI ')..aH/10 ..'%'or b('Ğ‘óAd=ÔE[Fúö[DZGS@H.'),448,17)local s=318
if f.k=='co'then s=a.wrap(g.seen(f),s,444,24,3)+6
a.btn(8,406,228,50,b('sÅqHp]z 2Ä'),function()g.look(l)end)if f.x and f.r==0 and f.s and v()-f.s<=120 then a.btn(244,406,228,50,b('Ğ uMXH íQ'),function()g.expose(l)end)else a.btn(244,406,228,50,b('Ğ“ZÑG^òÊ'),function()local H=r.cityHex(f.c);a.center,a.sel,a.layerKey=H,H,nil;a.screen='map'end)end
end
for o,G in ipairs({25,100,500})do a.btn(8+(o-1)*156,470,152,54,b('ø ')..a.dollars(G),function()g.buy(l,G)end)end
a.btn(8,530,464,50,b('ıÙ^ğÁw')..a.dollars(d.cash),function()a.confirm(b('õWÙğÁ?'),b('Ğ•HLBYÏHp =ÁdQÆã,OMÆİ[o.'),function()g.buy(l,d.cash)end,b('ı'))end)
if h then a.btn(8,590,228,54,b('ÀE[HOWôÎ'),function()g.sell(l,0.5)end);a.btn(244,590,228,54,b('ÀE[HğÁ'),function()g.sell(l)end)end
a.bottom(function()j.i=nil end)end
local function aC()bK()if j.i and j.a[j.i]then return c7(j.i)end
a.header(b('Ğ‘'),b('ùVX,Aö*'))local S=0;for l,h in pairs(j.own)do if j.a[l]then S=S+T(h.n*j.a[l].p/100)end end
a.bold(16,80,b('õdÛCG ')..a.dollars(S),448,20)
a.tabs({b('Ğ¢'),b('Ğœ'),b('÷ ')})if a.filter==3 then
local f,K=a.pager(628,#a.Biz.firms,3);local s=204
if#a.Biz.firms==0 then a.wrap(b('ı[iAudQp]LJjíVuH SjTİ[H öFşfCIVXGè=öèÁeKJHeVd=ÍOWôËŞ[HPuT:i].'),220,444,26)end
for o=f,K do local m=a.Biz.firms[o];local c=j.ipo[m.id]a.card(8,s,464,130);a.bold(20,s+8,m.name,440,19)a.text(20,s+36,b('şWCGo ')..a.dollars(g.worth(m))..(c and b(' Â·  ù ')..c.s..b('%z^REUZ')..c.m or''),440,17)
for w,z in ipairs({10,25,40})do a.btn(16+(w-1)*112,s+70,106,50,z..'%',function()a.confirm(b('ÀE[H ùw')..z..'%?',b('õ ')..a.dollars(A(g.worth(m)*z/100*0.92))..b('FĞ­*ÄuHèJdQiÓÙ öòöDhö.'),function()g.issue(m,z)end,b('ìRÙ'))end)end
if c then a.btn(352,s+70,112,50,b('ìÕÙ'),function()a.confirm(b('ìÕÙ ù?'),a.dollars(A(g.worth(m)*c.s/100*1.1))..'.',function()g.buyback(m)end,b('ìÕÙ'))end)end
s=s+138 end
a.bottom(a.back);return
end
local I={}for l,f in ipairs(j.a)do if a.filter==1 or j.own[l]then I[#I+1]=l end end
if#I==0 then a.wrap(b('Ğ‘ÛOMDQF÷C~ËwS[RfËpÁ.'),220,444,26)end
local f,K=a.pager(628,#I,6)
for o=f,K do local l=I[o];local c=j.a[l];local s=200+(o-f)*66
a.card(8,s,464,61,function()j.i=l end)a.bold(18,s+7,g.name(c),250,18);a.text(18,s+34,j.own[l]and b('  ')..j.own[l].n..' Â· '..a.dollars(T(j.own[l].n*c.p/100))or cg(c),262,15)
ck(c,286,s+10,76,40);a.bold(374,s+8,cj(c.p),94,17);a.text(374,s+34,a3(c),90,16)end
if j.news and v()-j.news.d<14 then a.text(16,602,j.news.s,448,16)end
a.bottom(a.back)end
y.reg('stock',{reset=function()j=aQ()end,week_end=function(d,ah)
if not d.alive then return end
dx(d);de(d,ah)if next(j.own)and not a.noEvents and not N.q[1]and u(30)==1 and g.fee()and r.S(a.hero)then local l=1+u(C(9,#j.a-1));if j.a[l].k=='co'and not j.a[l].dead then N.push('sx_tip',{i=l,n=g.name(j.a[l])})end end
end,extra=function()return j end,setExtra=function(B)j=aQ();for o,L in pairs(B)do j[o]=L end end,deal_cards=function(ak)ak[#ak+1]={b('Ğ‘ówùVX,Aö*'),function()j.i=nil;a.open('stock',1)end}end,
screens={stock=aC},})
end
do
local a=y.V
local C,t,P=y.math.min,y.math.max,y.math.clamp
local b,aa=a.L,a.roll
local r,ab,D,aX,N=a.World,a.Civic,a.Town,a.Works,a.Scene
local u=N.dice
local function J(L)return b(L[1],L[2])end
local function v()return a.elapsed or 0 end
local ax={log={}}local g={}a.Alive=g
local bB={{'ÀUêCAXY'},{'ÀUÆçRTK]UÕ'},{'Ğ‘EğUdê'},{'ÀUBN] I@ö'},
{'ş  '},{'À  ûĞü'},{'Ğ“IUË y'},{'ÀU ÊVG Á'}}function g.monument(k)return J(bB[(k-1)%#bB+1])end
local ce={flat={'TS@ÏËt'},bc={'-ù'},['13']={'Tp]'},sq={''},['9']={''}}local bm={[13]={''},[19]={''},[20]={''}}
local function bi(e)local V=D.own[e];if not V then V={};D.own[e]=V end;return V end
local function aL(e,aZ)local W=D.plan(e);local I={}for l=1,W.n do if aZ(W[l],l)then I[#I+1]=l end end
if#I>0 then local l=I[u(#I)];return l,W[l]end
end
local function b3(e,z)table.insert(ax.log,1,{c=e,d=v(),s=z});ax.log[13]=nil
if e==r.S(a.hero)then a.log(b('Ğ“'),z)end
end
local function bG(e,l,Y)local bW=Y=='9'and u(#bB)or nil
bi(e)[l]={k='m',s=Y,w=({['9']=6,sq=5,flat=14,bc=20})[Y]or 16,ci=1,mn=bW}
return bW and g.monument(bW)or J(ce[Y])end
local function cp(h)return h.t=='park'or h.t=='own'and h.o.k=='m'and not h.o.w and(h.o.s=='park'or h.o.s=='sq'or h.o.s=='9')or h.t=='obj'and h.k==9 and h.u>1 end
local function bF(h)return h.t=='free'or h.t=='ruin'or h.t=='field'or h.t=='wood'or h.t=='own'and h.o.k=='clear'end
local function cF(e)local H=r.Cities()[e].class
local ad={'flat'}if H>=2 then ad[2]='13'end
if H>=3 and a.year>=1925 then ad[#ad+1]='bc';ad[#ad+1]='bc'end
return ad[u(#ad)]end
function g.replace(e,l,Y)local h=D.plan(e)[l]if not h or not cp(h)then return end
local aN=a.lower(D.nameOf(e,l))aX.drop(e,h);local z=bG(e,l,Y)b3(e,b('÷: ')..aN..b('FßáGjRZQ ')..z..'.')D.touch();ab.refresh()end
local at={}function at.fix(e)
local l,h=aL(e,function(h)return h.t=='house'and(h.c or 5)<=6 end);if not l then return end
bi(e)[l]={k='alt',tt='house',cc=C(10,(h.c or 5)+3)}return b('÷*ÖtŞqÅÏE@JFĞ–=ùLÿC]P+.')
end
function at.new(e)local l=aL(e,bF);if l then return b('ßåJCEÙw')..bG(e,l,cF(e))..'.'end end
function at.mon(e)local l=aL(e,bF);if l then return b('Ğ‘QŞÖw')..bG(e,l,u(2)==1 and'9'or'sq')..'.'end end
function at.open(e)for o,q in pairs(aX.gone[e]or{})do local k=tonumber(o:match('^(%d+):'))if q~='x'and bm[k]then aX.gone[e][o]=nil;return b('÷T@ŞÖw')..J(bm[k])..'.'end end
end
function at.green(e)local l,h=aL(e,cp);if not l then return end
local Y=cF(e)if e==r.S(a.hero)and not a.noEvents and not N.q[1]and not(a.jailed and a.jailed())then N.push('al_green',{c=e,i=l,k=Y,m=J(ce[Y]),n=D.nameOf(e,l)});return end
g.replace(e,l,Y)end
function at.void(e)local l=aL(e,function(h)return h.t=='house'and(h.c or 5)<=7 end);if not l then return end
bi(e)[l]={k='alt',tt='ruin'}return b('Ğ•ÿÁPtPRFõP+tÈ,^æÖ=ùZ~M.')end
function at.worn(e)local l,h=aL(e,function(h)return h.t=='house'and(h.c or 5)>=4 end);if not l then return end
bi(e)[l]={k='alt',tt='house',cc=t(1,(h.c or 5)-2)}end
function at.shut(e)local l,h=aL(e,function(h)return h.t=='obj'and h.open and bm[h.k]and h.u>1 end);if not l then return end
aX.gone[e]=aX.gone[e]or{};aX.gone[e][h.k..':'..h.u]=v()
return b('ÃEfw')..J(bm[h.k])..b('F÷GEPØe,Oè.')end
function at.lose(e)local l,h=aL(e,function(h)return h.t=='own'and h.o.k=='m'and h.o.ci and not h.o.w and(h.o.s=='9'or h.o.s=='sq')end);if not l then return end
local z=a.lower(D.nameOf(e,l));bi(e)[l]={k='clear'}return b('Ğ IJ^òfw')..z..'.'end
local b8,b7={'fix','fix','new','new','mon','open','green'},{'void','shut','worn','worn','lose'}function g.change(e,af)
local x=r.Cities()[e]if not x or x.ghost then return end
local bd=ab.econState(x).id
local k=0;for O,h in pairs(D.own[e]or{})do if h.k=='alt'or h.ci then k=k+1 end end
local aI=bd=='boom'or bd=='stable'and u(3)>1 or bd=='stagnant'and u(4)==1
af=af or aI and b8[u(#b8)]or not aI and b7[u(#b7)]
if k>=16 and af~='green'and af~='lose'and af~='open'then return end
if af=='new'or af=='mon'then
local bM,W=0,D.plan(e);for l=1,W.n do if bF(W[l])then bM=bM+1 end end
if bM<5 then return end
end
local z=at[af](e)if z then b3(e,z)end
D.touch();if af=='shut'or af=='open'then ab.refresh()end
return z
end
function g.news()local i=ax.log[1];if i and v()-i.d<7 then return r.title(r.Cities()[i.c])..': '..i.s end end
function g.last(e)for O,i in ipairs(ax.log)do if i.c==e then return i.s end end end
local function b1(f)g.replace(f.c,f.i,f.k)end
N.add({al_green={t={'ıÈ^ Iç'},x={'{n}Fs IZÓ öC ÇQ~FõïGáGS ÒrAØQ {m}F÷*ÇM^CMïCI@Q,K J tÒH.'},o={
{{'÷IHO'},function(d,f)d.energy=t(0,d.energy-16)if u(100)<=35+d.stats[5]*4+C(25,a.Politics.getFame(f.c)/3)then a.Politics.addFame(f.c,5);d.mood=C(100,(d.mood or 60)+10);b3(f.c,b('÷EÕŞïUJwoJŞGJ f.'));return b('seKZG,C ÇQ~FıÈÉNÎJ,CMïÕOIJ.')end
b1(f);return b('sèJ,OJLOREJ.')end},{{'ßHe^CEÕ'},function(d,f)b1(f);d.cash=d.cash+14;d.energy=t(0,d.energy-20);return b('ş@K×ÌV$14F÷*ÇOØôJCipÌI.')end},
{{'ÀEÏjÅ'},function(O,f)b1(f);return b('Ğ§ëDhöÉÆCÅJğUHVG  EW.')end}}}})y.reg('alive',{reset=function()ax={log={}}end,week_end=function(d)
if not d.alive then return end
local e,k=r.S(a.hero),#r.Cities()if e and u(3)==1 then g.change(e)end
for O=1,2 do local H=u(k);if H~=e then g.change(H)end end
end,extra=function()return ax end,setExtra=function(B)ax=B or{};ax.log=ax.log or{}end,})
end
do
local a=y.V
local T,C,t,A=y.math.fl,y.math.min,y.math.max,y.math.round
local b=a.L
local r,ab,D,a6=a.World,a.Civic,a.Town,a.Items
local function J(L)return b(L[1],L[2])end
local g={}a.Block=g
local aW={{{'Ğ–Á'},1,0.9,1,0,1},{{'Ğœ'},1.9,1.2,0.6,0.06,1},{{'Ğ '},1.6,1.1,0.85,0.12,2},{{'ıÑ„, '},1.7,1.2,0.6,0.03,1},
{{'úÑ„'},1.5,0.9,1.1,0.07,2},{{'Ğœ'},1.6,1.1,0.4,0.08,1},{{'Ğ“ù'},1.2,0.8,1.1,0.1,2},{{'À'},0,1,1,0,1},}g.USE=aW
local bl=9
local function b6(E)return E==bl and b('õ ')or J(aW[E][1])end
local bA={shop=2,rest=3,cafe=4,office=5,work=6,hotel=7}local function aS(E)return{E,E,E}end
local function cC(e)return(a6.weeklyRoomRent(r.Cities()[e])or 6)/5 end
function g.fit(e,E)return(r.Cities()[e].class or 1)>=aW[E][6]end
function g.grid(e,l)
local h=D.own[e]and D.own[e][l]if not h or h.w then return nil end
if not h.g then
if h.k=='rent'then h.g={aS(1),aS(1),aS(1)}elseif h.k=='home'then local n=a.Works.homeAt(e,l);local k=n and a.Home.shape and#a.Home.shape(n)or 1;h.g={};for m=1,t(1,C(5,k))do h.g[m]=aS(bl)end
else return nil end
end
return h.g,h
end
function g.made(h)local E=bA[h.k:sub(3)]or 1
h.k='block';h.g={aS(E)}h.g[2]=aS(E==2 and 1 or E==4 and 1 or E==6 and 5 or E)if E==5 or E==7 then h.g[3]=aS(E)end
end
function g.name(h)if h.k~='block'then return b('Ğ—: ')..a.lower(b6(bA[h.k:sub(3)]or 1))end
local k,aP={},8
for O,V in ipairs(h.g)do for O,E in ipairs(V)do E=math.abs(E);k[E]=(k[E]or 0)+1;if E~=8 and k[E]>(k[aP]or 0)then aP=E end end end
return b('õZ[Uw')..a.lower(b6(aP))end
function g.income(e,h)local k,S,cx,x={},0,false,r.Cities()[e]
for O,V in ipairs(h.g)do for O,E in ipairs(V)do if E>0 then k[E]=(k[E]or 0)+1;if E==6 then cx=true end end end end
for m,V in ipairs(h.g)do for O,E in ipairs(V)do
local q=aW[E]if q and g.fit(e,E)then S=S+q[2]*(m==1 and q[3]or q[4])*(1+C(8,k[E]-1)*q[5])*((cx and(E==1 or E==7))and 0.75 or 1)end
end end
local bT=0;for O,c in pairs(D.own[e]or{})do if c.g and not c.w then bT=bT+1 end end
return A(S*cC(e)*(ab.econState(x).mult or 1)/(1+t(0,bT-1)*0.12))end
function g.week(d,ah)local aj=0
for e,dq in pairs(D.own)do for O,h in pairs(dq)do if h.g and not h.w then
aj=aj+g.income(e,h)for O,V in ipairs(h.g)do for o,E in ipairs(V)do if E<0 then V[o]=-E end end end
end end end
aj=A(aj-t(0,aj-250)*0.4);d.cash=d.cash+aj
if ah and aj>0 then ah.earned=(ah.earned or 0)+aj end
end
function g.fitCost(e,E)return t(4,A(cC(e)*(E==8 and 3 or 15)*t(1,aW[E][2])))end
function g.set(e,l,m,o,E,aj)local U,h=g.grid(e,l)if not U or not U[m]then return false end
if not g.fit(e,E)then a.err=b('şáGSÔECJ~j.');return false end
if E==6 and m>1 then a.err=b('÷*ÈC* G=~^BN]á*ä.');return false end
local k,bV=0,0
for c,V in ipairs(U)do for w,B in ipairs(V)do local cs=c==m and(aj or w==o);if cs and math.abs(B)~=E then k=k+1 end;if B==bl and not cs then bV=bV+1 end end end
if k==0 then return false end
if h.k=='home'and bV==0 then a.err=b('úÎê+PØÊC:É  ÁÊ.');return false end
local ag=k*g.fitCost(e,E)if a.person.cash<ag then a.err=b('ø ')..a.dollars(ag)..'.';return false end
return y.tx(function()a.person.cash=a.person.cash-ag
for w=1,3 do if aj or w==o then if math.abs(U[m][w])~=E then U[m][w]=-E end end end
h.c=(h.c or 0)+A(ag/2);D.touch();return true
end)end
function g.floorCost(e,U)return A((a6.homePrice(r.Cities()[e])or 400)*(0.2+#U*0.03))end
function g.maxFloors(e)return C(5,2+(r.Cities()[e].class or 1))end
function g.addFloor(e,l)
local U,h=g.grid(e,l);local d=a.person
if#U>=g.maxFloors(e)then a.err=b('ìZÒrCEÙDZIqö.');return false end
local ag=g.floorCost(e,U)if d.cash<ag then a.err=b('ø ')..a.dollars(ag)..'.';return false end
return y.tx(function()d.cash=d.cash-ag;U[#U+1]={-8,-8,-8};h.c=(h.c or 0)+A(ag*0.6);D.touch();return true end)end
function g.takeCost(e)return A((a6.homePrice(r.Cities()[e])or 400)*0.3)end
function g.take(e,l)local h,d=D.own[e][l],a.person
if h.k~='lot'or h.b~='house'and h.b~='bld'then return false end
local ag=g.takeCost(e)if d.cash<ag then a.err=b('ø ')..a.dollars(ag)..'.';return false end
return y.tx(function()d.cash=d.cash-ag
local U={};for m=1,C(g.maxFloors(e),h.b=='bld'and 3 or 2)do U[m]={-8,-8,-8}end
D.own[e][l]={k='block',g=U,c=(h.c or 0)+ag};D.touch();g.open(e,l);return true
end)end
function g.has(e)for O,h in pairs(D.own[e]or{})do if h.g and h.k~='home'and not h.w then return true end end return false end
function g.open(e,l)g.at={e,l};g.f,g.k,g.all=1,1,true;a.screen='block'end
local function c1(B,s,R,n,E,dE)a.box(B,s,R,n)local f=math.abs(E)if E<0 then for c=1,5 do a.line(B+c*22,s+n,B+c*22+18,s)end;a.cut(B+6,s+n/2-13,R-12,26)elseif f==1 or f==7 or f==bl then for c=0,2 do a.box(B+16+c*42,s+6,22,15);a.line(B+27+c*42,s+6,B+27+c*42,s+21)end
elseif f==5 then a.box(B+8,s+5,R-16,16);for c=1,7 do a.line(B+8+c*16,s+5,B+8+c*16,s+21)end
elseif f==6 then for c=0,3 do a.line(B+10+c*32,s+21,B+10+c*32,s+6);a.line(B+10+c*32,s+6,B+42+c*32,s+21)end
elseif f<8 then for c=0,7 do if c%2==0 then a.ink(B+8+c*16,s+5,16,8)else a.box(B+8+c*16,s+5,17,8)end end;a.line(B+8,s+21,B+R-8,s+21)end
a.text(B+3,s+n-25,b6(f),R-6,16,true)end
local function aC()local e,l=g.at and g.at[1],g.at and g.at[2]local U,h=nil,nil
if e then U,h=g.grid(e,l)end
if not U then a.screen='town';return end
g.f=C(g.f or 1,#U)a.header(h.k=='home'and b('÷]tOá*ó')or h.k=='rent'and b('şÓËt')or g.name(h),r.title(r.Cities()[e])..b('zpDhö ')..a.dollars(g.income(e,h)))
local n=58;local b4=96+(5-#U)*n/2
a.ink(16,b4-8,448,5)for m=#U,1,-1 do local s=b4+(#U-m)*n
for o=1,3 do local B=20+(o-1)*147
c1(B,s,146,n,U[m][o],m==1)if g.f==m and(g.all or g.k==o)then a.box(B+2,s+2,142,n-4);a.box(B+3,s+3,140,n-6)end
a.hit(B,s,146,n,function()if g.f==m and g.k==o then g.all=not g.all end;g.f,g.k=m,o end,b('Ğ­ ')..m)
end
end
a.ink(6,b4+#U*n,468,4)a.text(16,398,(g.all and b('Ğ­ ')..g.f or b('Ğ­ ')..g.f..b('V~+* ')..g.k)..b('FsGT^óÏ:Ará*LJê+*.'),448,16)for E=1,8 do local B,s=8+(E-1)%2*236,424+T((E-1)/2)*50
a.btn(B,s,228,45,J(aW[E][1])..' Â· '..a.dollars(g.fitCost(e,E)*(g.all and 3 or 1)),function()g.set(e,l,g.f,g.k,E,g.all)end)end
a.btn(8,628,464,50,#U>=g.maxFloors(e)and b('ìÍDZIqö')or b('ßREÙá*z ')..a.dollars(g.floorCost(e,U)),function()g.addFloor(e,l)end)
a.bottom(function()a.screen='town'end)end
local cc={{'home',{'ş  '}},{'rent',{'şÓËt'}},{'g:shop',{'Ğœí,CN =Á'}},{'g:rest',{'Ğ GIAK@á*ó'}},{'g:cafe',{'ıÑ„LJBM'}},
{'g:office',{'úÑ„TZ[U'}},{'g:work',{'ĞœRNMCêGE'}},{'g:hotel',{'Ğ“ù'}}}function g.label(Y)for O,q in ipairs(cc)do if q[1]==Y then return a.lower(J(q[2]))end end return Y end
function g.price(e,Y)local R=a6.homePrice(r.Cities()[e])or 400;return A(R*(({['g:shop']=0.9,['g:cafe']=0.85,['g:rest']=1,['g:work']=0.8})[Y]or 1.35))end
function g.raise(e,l)g.at={e,l};a.screen='raise'end
local function c9()local e,l=g.at and g.at[1],g.at and g.at[2]
local h=e and D.own[e]and D.own[e][l]if not h or h.k~='lot'then a.screen='town';return end
a.header(b('Ğ§GOREÙ'),b('GğÁjTBëREÙOá*ó'))for c,q in ipairs(cc)do local aZ=q[1]:sub(1,2)~='g:'or g.fit(e,bA[q[1]:sub(3)])
a.btn(8,76+(c-1)*60,464,54,J(q[2])..(aZ and b('zP~W ')..a.dollars(a.Works.usual(e,a.Works.plan(e,l,'build',q[1],'me')))or b('zÔEj')),function()if not aZ then a.err=b('şáGSÔECJ~j.');return end
local Q,G=D.canBuild(e,l,q[1]);if Q then a.Works.tender(a.Works.plan(e,l,'build',q[1],'me'))else a.err=G end end)end
a.btn(8,562,464,54,b('Ã]LJ YM:C]ÁKW Òr'),function()g.want={e,l};a.open('business',2)end)
a.wrap(b('Ã]×RÁ ùé^ñhUiåRM.'),626,444,22,2)a.bottom(function()a.screen='town'end)end
y.reg('block',{reset=function()g.at,g.want=nil,nil end,week_end=function(d,ah)if d.alive then g.week(d,ah)end end,screens={block=aC,raise=c9}})
end
do
local a=y.V
local T,C,t,A,P=y.math.fl,y.math.min,y.math.max,y.math.round,y.math.clamp
local b,aa=a.L,a.roll
local r,ab,D,N,aA,az,cJ,aO=a.World,a.Civic,a.Town,a.Scene,a.Week,a.Social,a.EduLaw,a.Know
local u=N.dice
local function J(L)return b(L[1],L[2])end
local function v()return a.elapsed or 0 end
local g={}a.Owner=g
local function aQ()return{o={},j={},v={},gone={}}end
local j=aQ()function g.get()return j end
local cV={{'óËwöo ùÑ„Ö'},{'wÑGt SK['},{'ÚÖ:CQ öÒ'},{'EÈ:doe ÊT'}}
local cO={{'Ğ—'},{'÷Á'},{'Ğ˜'},{'Ğœ'},{'Ğ“'},{'Ğ¢'},{'÷'},{'Ğœ'}}local cL={{'õ'},{'Ğ›'},{'Ğ¢'},{'Ğ'},{'À'},{'Ğ '},{'Ğ—'},{'Ğ“Ñ„'}}
local function b_(e,cD,U)local n=aa(e*97+cD,951+U,960)local aD=n%5<2
local aT=ab.mayor({originId=n}):match('%S+$')or''local aq=J((aD and cL or cO)[n%8+1])..' '..a.Family.surname(aT,aD)return{cid=e,name=aq,trust=az.findTrust(e,aq),role='',fem=aD,age=30+n%41,slot=6+cD%50,tr=n%6+1,tm=T(n/8)%4+1,craftId=9}
end
local function df(h,l)return h.t=='obj'and h.k..':'..h.u or'h'..l end
local function dm(h)return h.t=='hall'or h.t=='obj'and(h.k>=5 and h.k<=8 or h.k==14)end
local function dC(e,l,h)if h.t=='own'then return(h.o.k=='m'or h.o.k=='clear')and not h.o.w and'm'or nil end
if h.t=='obj'then return ab.private(h.k)and'p'or'm'end
if h.t=='hall'or h.t=='park'then return'm'end
if h.t=='house'or h.t=='bank'or h.t=='club'or h.t=='church'then return'p'end
if h.t=='free'then return aa(e*31+l,955,2)==1 and'm'or'p'end
if D.LAND[h.t]then return aa(e*31+l,955,3)==1 and'm'or'p'end
end
function g.vacant(e)return t(0,(j.v[e]or 0)-v())end
function g.gone(aq)return t(0,(j.gone[aq]or 0)-v())end
function g.bury(aq)j.gone[aq]=v()+7 end
local b9={bank={'qGdM'},club={' '},church={'+GÊ='},field={'ÓPSEÚ'},wood={' ÿ'},ruin={'+hU×@J'},free={'ÓiåRM'},house={'ÓtÛ'}}
function g.mayor(e)local x=r.Cities()[e]if not x or x.ghost or a.Politics.mayorCid==e then return nil end
local i=a.Power.epoch(e);local Y=e..':mayor';local z=j.o[Y]or{}local c=b_(e,4000,i)local aq=ab.mayor(x,true)c.name,c.fem,c.trust,c.craftId,c.slot=aq,false,az.findTrust(e,aq),16,61
c.key,c.s,c.town,c.gone=Y,z,true,g.vacant(e)c.role,c.place,c.trait=b('ÑÔE['),b('Ğ '),a.Power.known(e)==nil and b('NÁ J,ÆçRT')or a.Power.known(e)and b('Á')or b(' Á')
return c
end
function g.of(e,l)local h=D.plan(e)[l];local R=h and dC(e,l,h)if not R or r.Cities()[e].ghost then return nil end
local c
if R=='m'then
c=g.mayor(e);if not c then return nil end
local Y=e..':t'..l;c.deal=j.o[Y]or{};c.dealKey=Y
else
local Y=e..':'..df(h,l);local z=j.o[Y]or{}
c=b_(e,h.t=='obj'and h.k*40+h.u or 2000+l,z.g or 0)c.key,c.s,c.deal,c.dealKey,c.gone=Y,z,z,Y,t(0,(z.v or 0)-v())c.role=b9[h.t]and J(b9[h.t])or b('YÒyùw')..a.lower(ab.placeName(h.k))c.place,c.trait=b('Ğ£ '),J(cV[c.tm]);if h.t~='obj'then c.craftId=aa(e+l,952,8)end
end
c.i,c.o,c.never=l,h,dm(h)return c
end
local function be(c)j.o[c.key]=c.s;if c.dealKey then j.o[c.dealKey]=c.deal end;return c.s end
local cZ=a.Market.homes
function g.notice(e)local ao,as,W={},{},D.plan(e)for o,n in ipairs(cZ(e))do
local z=aa(e*7+n.tp,953+T(v()/28),W.n)for w=0,W.n-1 do local l=(z+w*5-1)%W.n+1;if not as[l]and W[l].t=='house'and not(D.own[e]or{})[l]then as[l]=n;n.at=l;break end end
end
for l=1,W.n do local h=W[l];if h.t=='obj'and ab.private(h.k)and aa(e*19+l,954+T(v()/56),5)==1 then as[l]=true;ao[#ao+1]=l end end
return as,ao
end
function a.Market.homes(e)local ao={}for O,n in pairs(g.notice(e))do if n~=true then ao[#ao+1]=n end end
table.sort(ao,function(f,K)return f.price<K.price or f.price==K.price and f.tp<K.tp end)return ao
end
function g.ad(c)return c.o and not c.never and(c.o.t=='free'or c.o.t=='own'and c.o.o.k=='clear'or g.notice(c.cid)[c.i]~=nil)or false end
function g.sells(c)return c.o~=nil and c.gone==0 and(c.deal.a~=nil or g.ad(c))end
function g.worth(c)local h,e,l=c.o,c.cid,c.i
local n=g.notice(e)[l]if type(n)=='table'then return n.price end
if h.t=='obj'then return a.Power.buyPrice(e,l)end
local k=D.landPrice(e,l)
if k then return t(10,A(k*(h.t=='house'and 1.6 or 1)))end
local bR=a.Items.homePrice(r.Cities()[e])or 400
return t(10,A(D.land(e,l)+bR*(h.t=='bank'and 3 or h.t=='club'and 1.6 or h.t=='church'and 1.4 or h.t=='own'and(h.o.k=='clear'and 0 or 0.7)or 0.3)))
end
function g.price(c)return c.deal.a or g.worth(c)end
function g.least(c)local o=g.ad(c)and 1 or c.town and 1.5 or({1.35,1.8,1.1,1.15})[c.tm]o=o*(1-(a.Odds.s(5)-5)*0.03)*(1-P(a.Odds.fame(c.cid),-60,60)/600)*(1-az.findTrust(c.cid,c.name)/450)*(1-(c.deal.m or 0)/100)*(a.Odds.has('trade')and 0.9 or 1)
return t(3,A(g.worth(c)*o*(({0.55,0.3})[c.deal.f or 0]or 1)))end
local function cY(c,k)be(c);c.deal.a=k;c.s.no=nil end
local function bv(c,bI)if c.key then be(c).no=v()+bI end end
local function bj(c)if(c.gone or 0)>0 then a.err=b('Ğ—ÒrOMD~SFøÄWçèhQÄëKÜw')..c.gone..'.';return true end
if(c.s.no or 0)>v()then a.err=b('şNpÖ*FsEZëKÜw')..c.s.no-v()..'.';return true end
if c.never then g.line=c.o.t=='hall'and b('ûĞ ? Ğ  ÒCÒHd? ßAXy? õX GäÆİ[Áeü.')or b('ûĞ­GDZSELDZFĞ­GÔ[R]VPTDãSÆİ[ÁVG=~ NQü.');return true end
end
function g.bid(c,k)if bj(c)then return false end
if a.person.cash<k then a.err=b('Ğ£AuDQ *ÈKf.');return false end
if not aA.spend(20)then return false end
return y.tx(function()local aw=g.least(c);local V=k/aw
if V>=1 then
cY(c,k);a.Odds.xp(8);g.line=V>=1.6 and b('Ğ MİÎYr×ÍVãÉtS]&JFû÷YfF÷SF÷uüFıQeVÅTdWKÍy.')
or c.town and b('û÷QDZQİÏFĞ¯L HñQüFÀE[Áp ')..a.dollars(k)..'.'or b('şSZÅåU,AÚFûĞ›TFÀE[p ')..a.dollars(k)..b('Â».')
return true
end
c.deal.t=(c.deal.t or 0)+1;be(c)local bt=(a.Odds.s(5)>=7 and 4 or 3)-c.deal.t
if V<0.4 then bt=bt-1;c.deal.t=c.deal.t+1 end
g.line=V<0.4 and b('Ğ“EÈCïFûÃáG İ[A ÇÕŞKNFúÎü.')or V<0.75 and b('ûĞœWFì GQrLJ ÚE@Qr?ü')or b('Ğ MOÎYræBNLPØTôYrFûsÏFĞ•ÿÁÆTSü.')
if bt<=0 then c.deal.t=0;bv(c,10);g.line=g.line..b(' Ğ S]P~f^KeHKÜ.')else g.line=g.line..b(' ĞœT^@H ÿÁ×w')..bt..'.'end
return true
end)end
function g.coaxOdds(c)return a.Odds.talk(c.cid,({35,18,55,45})[c.tm]-(c.town and 5 or 0),az.findTrust(c.cid,c.name))end
function g.coax(c)if bj(c)then return false end
if c.deal.day==v()then a.err=b('÷SiZS@&@JFÃI.');return false end
if(c.deal.m or 0)>=45 then a.err=b('Ğ£RHd=ÍÆÕ[FßoC.');return false end
if not aA.spend(60)then return false end
return y.tx(function()c.deal.day=v();be(c)if a.Odds.hit(g.coaxOdds(c))then c.deal.m=C(45,(c.deal.m or 0)+15);a.Odds.grow(5,2);a.Odds.xp(4);g.line=c.town and b('ûĞ“ELBI[Df ÓV~GÖjQÁK]üFĞ¢N^ ùfOÅjã.')or b('ûĞ—+QVjÜPT LBI[ äWüFĞ¢NñYoeL^jfKf.')
else g.line=({b('ûıI]Ô]&ÊFĞ¯BÅCVMtEóQü.'),b('ûĞ—ÒrKhiN,PÊù EeV P[öFøQü.'),b('ûÀERoFĞ¯æáÏCÊ+èd=ÍVãæ öü.'),b('ûĞœÜ^ÚOçG@HeCjÅüFĞœÛCMXYDQ.')})[c.tm];if u(4)==1 then bv(c,5)end end
return true
end)end
local function bH(c,aq,dd,bI,H)a.Politics.addFame(c.cid,-3)if a.Odds.hit((a.Odds.caught(c.cid,H)))then cJ.openCase(c.cid,aq,dd,bI,4);return true end
end
local function cr(c,k)local z=a.Street.get();local ad=r.Cities()[c.cid].country;z.heat[ad]=P((z.heat[ad]or 0)+k,0,100)end
function g.pressOdds(c,aE)return a.Odds.scare(c.cid,22+(aE==2 and 25 or 0)+({0,-18,5,30})[c.tm]-(c.town and 12 or 0))end
function g.press(c,aE)local am=a.Street.get()if bj(c)then return false end
if aE==2 and#am.gang==0 then a.err=b('sYHÆ~S:diAuDQ.');return false end
if(c.deal.f or 0)>=aE then a.err=b('Ğ—ÒrAuiZÌeFßoC.');return false end
if not aA.spend(60)then return false end
return y.tx(function()cr(c,aE*6+(c.town and 10 or 0));az.bond(c,-40)
if a.Odds.hit((g.pressOdds(c,aE)))then c.deal.a=nil;c.deal.f=aE;be(c);a.Odds.xp(5);am.rep=C(100,am.rep+1);a.Politics.addFame(c.cid,-2)g.line=aE==2 and b('Ğ£E^æÖ=ùZyóJ ùQL ÈFûĞ¯ğÁOUÛöFßoA ùfü.')or b('Ğ“QCY@JtSVÇÈKEóJFûĞ¥EFßoA ùfü.')
else bv(c,30);local bp=bH(c,b('Ğ£ELÉÅíÊ=R]'),60,12+aE*6,26+(c.town and 15 or 0))g.line=a.Odds.fame(c.cid)>=25 and b('ûì? şAuAeiJù +Q,ÉêÍCUÛQCæÖFĞ˜otÅü.')or c.tm==2 and b('÷CfCJ ÇÁLOEJOG&H Eã.')or b('ûõüFşNpÖYrVXÆ ÿÁÎ ÊyÑ„.')
if bp then g.line=g.line..b(' Ğ‘ .')end end
return true
end)end
function g.kill(c,af)local am,d=a.Street.get(),a.person
if(c.gone or 0)>0 then return bj(c)and false end
if d.energy<30 then a.err=b('øQC^ *~KW.');return false end
if not aA.spend(180)then return false end
return y.tx(function()d.energy=d.energy-26;cr(c,c.town and 50 or 35)if not a.Odds.hit((a.Odds.sneak(c.town and 68 or 80)))then d.health=t(4,d.health-30);g.line=b('õtïÆCJFìiJÄëPT,LDZëŞÖG.');bv(c,60);bH(c,b('sÕÍU'),120,50,45);return true end
am.kills=am.kills+1;am.rep=C(100,am.rep+8);am.ghost=v()+8+u(20)d.stress=P(d.stress+35,0,100);d.mood=P((d.mood or 60)-30,0,100)if a.Under then a.Under.deadNpcs[c.name]=true end;g.bury(c.name)for o=#aO.contacts,1,-1 do if aO.contacts[o].name==c.name and aO.contacts[o].cid==c.cid then table.remove(aO.contacts,o)end end
local bp=bH(c,b('Ğ£'),200,100,c.town and 42 or 30)a.Politics.addFame(c.cid,bp and-35 or-8)if af=='j'then local w=j.j[c.cid]or{};j.j[c.cid]={g=(w.g or 0)+1,r=-30,v=v()+7}elseif c.town then a.Power.unseat(c.cid);j.v[c.cid]=v()+7;for o in pairs(j.o)do if o:find('^'..c.cid..':t')or o==c.key then j.o[o]=nil end end
else j.o[c.key]={g=(c.s.g or 0)+1,v=v()+7}end
if a.Past then a.Past.add(c.name..b(':CNH,PêGEÉ +QZÌ=Íğ.'),true)end
a.log(b('Ğ“'),b('÷NHAÔEÒw')..c.name..'.')
g.line=(af=='j'and b('Ğ“QÉYCBGêW~FĞ§ëDhöèhQKÇS +JR,LPÄ*.')or c.town and b('Ğ¤YèRJ,PRLIjÅFĞ§ëDhöA×ZQîjÑ.')or b('ßOÓE+dAræ@*FĞ§ëDhöèhQ^hU,PAuDZ+QFsM.'))..(bp and b(' õuAÒJFĞ‘QC.')or'')
return true
end)end
function g.buy(c,bx)local d,k,e=a.person,g.price(c),c.cid
if d.cash<k then a.err=b('øZ@*Q ')..a.dollars(k-d.cash)..'.';return false end
return y.tx(function()local Q
if bx then Q=a.Biz.acquireExisting(e,c.o.k,c.o.u,k)else d.cash=d.cash-k;Q=a.Power.take(e,c.i,k)end
if not Q then return false end
if c.town then local O,dB=a.Politics.ensureCityGov(e);a.Politics.treasury[e]=(dB or 0)+k;if c.o.t~='free'and c.o.t~='own'and not D.LAND[c.o.t]then a.Politics.addFame(e,-6)end end
j.o[c.dealKey]=nil;a.Town.touch();D.settle(e)
a.log(b('À'),c.name..b(':İ[TAp ')..a.dollars(k)..'.');a.screen='town';return true
end)end
function g.go(e,l)g.at,g.line,g.sum={e,l},nil,nil;a.screen='owner'end
local cN={{'ûúHOÕÊ=? ÷orF÷à*HdÒğü.'},{'ûĞ•JÉ^Áİ[VGtCô[UFĞ•J^ÁÄVG IRÊü.'},{'ûÃÓoFúGETV~Mü.'},{'ûìŞêS? øŞêS? Ğ­G ÿÁCIÜü.'}}
local function ci(I)for o,K in ipairs(I)do if K then a.btn(8+(o-1)%2*236,420+T((o-1)/2)*62,228,56,K[1],K[2])end end end
local function bO(c,dy,dA)a.header(c.name,dy)a.card(8,72,116,132);a.Face.who(11,79,1.1,c,c.s and c.s.f and 2 or nil)a.bold(136,80,c.age..b(' '),330,19);a.text(136,108,c.trait,330,17)
a.text(136,134,b('ş ')..(c.r or az.findTrust(c.cid,c.name))..b('  100'),330,17)a.wrap(g.line or dA,220,444,26,5)end
local function cv(c,af)return function()a.confirm(b('sÏ^iR]?'),c.name..b('FsJùdQLMHVîöèCË.'),function()g.kill(c,af)end,b('Ğ˜'))end end
local function bs(c)local f,K=a.Odds.guess(g.worth(c),c.cid*41+c.i)return f and b('s-@ÍVïGCGo ')..a.dollars(f)..b('â€“')..a.dollars(K)..'.'or b('øuGÿ ùfÉDZ+Q:jWÄ*J.')
end
local function cm()local c=g.at and g.of(g.at[1],g.at[2])if not c or r.S(a.hero)~=c.cid then a.screen=r.S(a.hero)and'town'or'map';return end
return c
end
local function aC()local c=cm();if not c then return end
local af=D.nameOf(c.cid,c.i)if c.gone>0 then
a.header(af,c.role)a.wrap(g.line or(c.town and b('ıQjÑIBR,^CGZåCBÁ~FøjÑARoAtTHÄëKÜw')or b('÷*UpÖ,^KNATFøuhUèhQÄëKÜw'))..c.gone..'.',90,444,28)
a.btn(8,560,464,68,b('õNÎHeæBYÎ'),function()a.screen='town'end);a.bottom(function()a.screen='town'end);return
end
bO(c,c.role..' Â· '..af,c.town and b('ûĞ£uG? Ğ£ÔE[ğÁjTOEÙFõJ],BrfTLJCêNGü.')or J(cN[c.tm]))
local ch,aF=g.ad(c),c.deal.a
a.bold(16,340,aF and b('şS]&Jr:İ[ÁAp ')..a.dollars(aF)or ch and b('ÀE[ÁeOPÑŠyUöw')..a.dollars(g.price(c))or c.deal.f and b('ßíL ÁA ùf')or(c.deal.m or 0)>0 and b('Ğ“GCHİ ùf')or b('úÑŠyUÆK@,îCEÙjT'),448,19)
a.text(16,394,a.Odds.fameWord(c.cid)..b(':iS]Ö ')..g.coaxOdds(c)..b('L 100VEX ')..g.pressOdds(c,1),448,16)local bx=c.o.t=='obj'and(c.o.k==13 or c.o.k==19)and c.o.open
local I={}local function Z(f,K,bL)I[#I+1]={b(f,K),bL}end
if aF or ch then
if bx then Z('ĞšÑƒĞ¿Ğ¸Ñ‚ÑŒ Ğ¸ Ğ²ĞµÑÑ‚Ğ¸ Ğ´ĞµĞ»Ğ¾','Buy and run it',function()g.buy(c,bx)end);Z('ĞšÑƒĞ¿Ğ¸Ñ‚ÑŒ Ñ‚Ğ¾Ğ»ÑŒĞºĞ¾ ÑÑ‚ĞµĞ½Ñ‹','Buy the walls only',function()g.buy(c)end)else Z('ĞšÑƒĞ¿Ğ¸Ñ‚ÑŒ Ğ·Ğ° ÑÑ‚Ñƒ Ñ†ĞµĞ½Ñƒ','Buy at this price',function()g.buy(c)end)end
end
if not aF then Z('ĞĞ°Ğ·Ğ²Ğ°Ñ‚ÑŒ ÑĞ²Ğ¾Ñ Ñ†ĞµĞ½Ñƒ','Name your price',function()g.sum,g.line=g.sum or t(5,T(C(a.person.cash,(a.Odds.guess(g.worth(c),c.cid*41+c.i))or 50)/5)*5),nil;a.screen='bid'end)end
if not aF then Z('Ğ£Ğ³Ğ¾Ğ²Ğ¾Ñ€Ğ¸Ñ‚ÑŒ ÑƒÑÑ‚ÑƒĞ¿Ğ¸Ñ‚ÑŒ Â· 1 Ñ‡','Talk the price down Â· 1 h',function()g.coax(c)end)end
Z('ĞŸÑ€Ğ¾ÑÑ‚Ğ¾ Ğ¿Ğ¾Ğ³Ğ¾Ğ²Ğ¾Ñ€Ğ¸Ñ‚ÑŒ','Just talk',function()az.openTalk(c)end)if c.town and not aF then Z('Ğ”Ğ°Ñ‚ÑŒ Ğ²Ğ·ÑÑ‚ĞºÑƒ Ğ¼ÑÑ€Ñƒ','Bribe the mayor',function()if not bj(c)then a.Power.go({k='plot',i=c.i})end end)end
if not aF and#I<7 then Z('Ğ£Ğ³Ñ€Ğ¾Ğ¶Ğ°Ñ‚ÑŒ, Ñ‡Ñ‚Ğ¾Ğ±Ñ‹ Ğ¿Ñ€Ğ¾Ğ´Ğ°Ğ»','Threaten: sell it to me',function()g.press(c,1)end)end
if not aF and#I<7 then Z('ĞŸÑ€Ğ¸ÑĞ»Ğ°Ñ‚ÑŒ Ğ±Ğ°Ğ½Ğ´Ñƒ','Send the gang',function()g.press(c,2)end)end
a.wrap(bs(c),362,444,17,1)I[#I+1]={b('Ğ£...'),cv(c)}
ci(I)a.bottom(function()a.screen='town'end)end
local function c5()local c=cm();if not c then return end
if c.gone>0 or c.deal.a then a.screen='owner';return end
local d=a.person
bO(c,b('sÕMw')..D.nameOf(c.cid,c.i),b('÷~=~ÉÔGpYÏHpáGjG? ÷J~jfMCÛPo,OZÁŞM×S]p~oe.'))
a.wrap(bs(c),332,444,22,2)g.sum=P(g.sum or 50,1,t(1,d.cash))a.box(8,384,464,60);a.bold(16,398,a.dollars(g.sum),448,30,true)local o=d.cash>=15000 and 100 or d.cash>=1500 and 10 or 1
for w=0,2 do local k=o*10^w//1
k=T(k)a.btn(8+w*156,452,152,56,'+'..k,function()g.sum=g.sum+k end)
a.btn(8+w*156,512,152,56,'-'..k,function()g.sum=t(1,g.sum-k)end)end
a.text(16,574,b('Ğ£  ')..a.dollars(d.cash),448,17,true)a.btn(8,600,464,68,b('ÀhWÙ ')..a.dollars(g.sum)..b('páGjG'),function()if g.bid(c,g.sum)~=nil then a.screen='owner'end end)
a.bottom(function()a.screen='owner'end)end
local function c4()local e=r.S(a.hero);local x=e and r.Cities()[e]if not x or x.ghost then a.screen='map';return end
a.header(b('úÑŠ'),r.title(x)..b('z^BYZG äCÅ'))
local I,W={},D.plan(e)local as,c_=g.notice(e)for l,n in pairs(as)do if n~=true then I[#I+1]={l,J(n.h[1]),a.dollars(n.price)}end end
for O,l in ipairs(c_)do local c=g.of(e,l);I[#I+1]={l,D.nameOf(e,l),c and a.dollars(g.price(c))or''}end
for l=1,W.n do if W[l].t=='free'then local c=g.of(e,l);I[#I+1]={l,b('Ğ£uGOCEÕ'),a.dollars(c and g.price(c)or D.landPrice(e,l)or 0)}end end
table.sort(I,function(f,K)return f[1]<K[1]end)if#I==0 then a.wrap(b('÷SDGDãSÆİ[ÁFsS]&ÊC Ó@é^BYZSE[.'),90,444,26)end
local f,K=a.pager(628,#I,9)for o=f,K do local i=I[o];local s=76+(o-f)*60
a.card(8,s,464,55,function()D.show(e,i[1])end);a.bold(20,s+7,i[2],330,18);a.text(20,s+31,b(' ')..a.Ward.name(e,a.Ward.of(i[1])),300,15);a.bold(356,s+16,i[3],106,19)end
a.bottom(a.back)end
function g.reporter(e)local x=r.Cities()[e]if not x or x.ghost or x.class<2 then return nil end
local w=j.j[e]or{g=0,r=0}if(w.v or 0)>v()then return nil end
local c=b_(e,3000,w.g or 0);c.s,c.j,c.craftId,c.slot={},w,15,60
c.r=P(50+T(w.r/2),0,100);c.honest=c.tm==2 or c.tm==3
c.role,c.place,c.trait=b(''),b('Ğ ù'),c.honest and b('QVGAo')or b('QVGpM')return c
end
local cT={{'û{n}wãWçV~GÖANÎ ü'},{'ûĞ“EKNoe^ *ÈVM {n}ü'},{'û{n}êoÔLVMQe,^ğü'},{'ûĞ˜NöC {n}:P y,ñçRLOSÒü'}}
local cI={{'ûúÕ[KfV{n}?ü'},{'û{n}L f^pÌqü'},{'û÷AE,^êGÖZ{n}ÆŞQoü'},{'ûõãI {n}ÆOÚE@eCBU~ü'}}
local function a9(e,w,aI)local d=a.person
local z=J((aI and cT or cI)[u(4)]):gsub('{n}',d.name)a.Politics.addFame(e,aI and 4 or-4)if not aI then
if a.Politics.mayorCid==e then a.Politics.changeApproval(e,-3)end
if a.Street.get().rep>=20 then local n=a.Street.get().heat;local ad=r.Cities()[e].country;n[ad]=C(100,(n[ad]or 0)+8)end
end
for O,n in ipairs(a.Serv.list())do if n.c==e then n.r=P(n.r+(aI and 4 or-4),5,100)end end
a.log(b('Ğ“'),z..(aI and b('. Ğ˜ +4.')or b('FĞ˜çRTH -4.')))j.last={d=v(),s=z}return z
end
local function c8()
local e,d=r.S(a.hero),a.person;local c=e and g.reporter(e)if not c then a.screen=e and'place'or'map';return end
local w=c.j
local function du()j.j[e]=w end
bO(c,b('+JRÔE~ íQ'),w.r>=25 and b('ûĞVEj Ç&È! Ğ§Ôà,î]R Gäü.')or w.r<=-25 and b('ûì? ÷éèJ? sÚoVAdWTü.')or b('û÷or^CGÕ íQFøQ,^AãIööü.'))
a.text(16,364,(w.hush or 0)>v()and b('ĞœoLPAuÆBQ.')or(w.paid or 0)>v()and b('ıf:BQ ÓEÍ.')or w.r>=25 and b('ÀQPAuC ÊW.')or w.r<=-25 and b('ıQOAu.')or b('À&Û&@Qe.'),448,18)
a.text(16,390,b('÷*HjfQLçRTH,tÓLLëOJù.'),448,15)local function bn(dk,bL)return function()if w.day==v()then a.err=b('ßCS×S]E @o.');return end;if aA.spend(dk)then y.tx(function()w.day=v();bL();du();return true end)end end end
local bZ=25+r.Cities()[e].class*20
ci({{b('ìÙÄöz 1Ä'),bn(60,function()local k=5+u(5);w.r=C(100,w.r+k);g.line=b('Ğ“]&JPpFĞ uØJrOÏKÇé.')end)},
{b('sS]&H'),function()az.openTalk(c)end},{b('ş ö'),function()if v()-(w.int or-99)<30 then a.err=b('Ğ˜NöKö×Ajeù.');return end;bn(90,function()w.int=v();g.line=b('ÃIÉQw')..a9(e,w,w.r>-25)end)()end},
{b('sÕÙz ')..a.dollars(bZ),function()if d.cash<bZ then a.err=b('øZ@*QKf.');return end;bn(60,function()if c.honest then w.r=t(-100,w.r-35);g.line=b('ıNCÑ„GIÑ„E@JLANÎJF')..a9(e,w,false)else d.cash=d.cash-bZ;w.paid=v()+120;w.r=t(w.r,20);g.line=b('ıN ÁA ÿC Ç~eéFĞ¯ÿpÖeC.')end end)()end},
{b('Ğ—'),bn(60,function()if a.Odds.hit((a.Odds.scare(e,20+(c.tm==4 and 30 or 0))))then w.hush=v()+180;w.r=C(w.r,-20);g.line=b('ıWMOS[dQPOSÒ.')else w.r=t(-100,w.r-40);g.line=b('Ğ£E^å*JF÷P~AAÍ Ñ„éJ,^ETF')..a9(e,w,false)end end)},
{b('Ğ£...'),function()j.j[e]=w;cv(c,'j')()end}})a.bottom(a.back)end
local function aU(d)for o,z in pairs(j.o)do if not z.g and not z.a and not z.f and not z.m and(z.no or 0)<v()then j.o[o]=nil end end
for o,q in pairs(j.gone)do if q<v()-1 then j.gone[o]=nil end end
for o,q in pairs(j.v)do if q<=v()then j.v[o]=nil;if o==r.S(a.hero)then a.log(b('ĞœÑ'),b('õ×ÍîjÑw')..ab.mayor(r.Cities()[o])..'.')end end end
local e=r.S(a.hero);local c=e and d.alive and g.reporter(e)
if not c then return end
local w=c.j
if az.findTrust(e,c.name)>=55 and w.r<25 then w.r=25;j.j[e]=w end
if a.Street.get().rep>=25 and u(3)==1 then w.r=t(-100,w.r-3);j.j[e]=w end
if w.r~=0 and(w.hush or 0)<v()and u(6)==1 then
if(w.paid or 0)>v()or w.r>=25 then a9(e,w,true)elseif w.r<=-25 then a9(e,w,false)end end
end
function g.news()if j.last and v()-j.last.d<7 then return b('Ğ“: ')..j.last.s end end
y.reg('owner',{reset=function()j=aQ();g.at,g.sum,g.line=nil,nil,nil end,week_end=aU,extra=function()return j end,setExtra=function(B)j=aQ();for o,L in pairs(B or{})do j[o]=L end end,
deal_cards=function(ak)local e=r.S(a.hero);local x=e and r.Cities()[e];if not x or x.ghost then return end
ak[#ak+1]={b('úÑŠyU:tÛ,KYV'),a.go('ads')}local c=g.reporter(e);if c then ak[#ak+1]={b('Ğ–+JRw')..c.name,function()g.line=nil;a.screen='press_man'end}end
end,screens={owner=aC,bid=c5,ads=c4,press_man=c8},})
end
do
local a=y.V
local T,C,t,A,P=y.math.fl,y.math.min,y.math.max,y.math.round,y.math.clamp
local b,aa=a.L,a.roll
local r,ab,a6,D,au=a.World,a.Civic,a.Items,a.Town,a.Biz
local function J(L)return b(L[1],L[2])end
local a8=36
local F={pick=nil}a.Ward=F
local cb={{'ù'},{''},{' '},{''}}local cU={{'Ğ '},{'Ğ›'},{'Ğ“'},{'÷'},{'Ğ‘ö'},{'ş'}}
local cS={{'÷'},{'Ğ—'},{'õ'},{'ı'},{'À'},{'ú'}}local cK={{'õÁ'},{'À'},{'Ğœù'},{'÷'},{'Ğ®'},{'Ğ¯'}}
function F.count(e)return D.districts(r.Cities()[e])end
local function bh(e,q)local k=F.count(e)if k<2 then return 0 end
local V=aa(e*37,981,100)<=45 and 1 or 1+aa(e*41,982,k-1)local z=aa(e*43,983,k-1)local d=(V+z-1)%k+1
return q==V and 1 or q==d and-1 or 0
end
function F.name(e,q)local k=F.count(e)if k<2 then return b('ş')end
if q==1 then return b('Ğ¦')end
local V=bh(e,q)local dr=V>0 and cU or V<0 and cS or cK
return J(dr[(aa(e*47,984,6)+q)%6+1])end
function F.kind(q)return J(cb[q]or cb[4])end
function F.of(l)return T((l-1)/a8)+1 end
function F.base(e,q)local x=r.Cities()[e]local ds=x.d and x.d.poor and x.d.poor/t(1,x.d.pop or 1)or 0.3
local L=4.2+(x.class or 1)*0.6-ds*3+bh(e,q)*3+aa(e*53+q,985,3)-2
return P(A(L),1,10)end
function F.shift(e,q)return bh(e,q)*3 end
local bU={}function F.info(e,q)local W=D.plan(e)local G=bU[e..':'..q]if G and G.plan==W then return G end
G={plan=W,houses=0,works=0,land=0,police=false,smoke=0,green=0}bU[e..':'..q]=G
local S,k,bw=0,0,0
for l=(q-1)*a8+1,C(W.n,q*a8)do
local h=W[l]local c=h.t=='own'and h.o
local o=h.t=='obj'and h.open and h.k or c and c.k=='m'and not c.w and(tonumber(c.s)or c.s)or h.t
if h.t=='house'then G.houses=G.houses+1;S=S+(h.c or 5);k=k+1
elseif h.t=='obj'then G.works=G.works+1;S=S+(h.open and D.grade(e,h.k,h.u)or 2);k=k+1
elseif h.t=='ruin'then bw=bw+1;G.land=G.land+1;S=S+1.5;k=k+0.5
elseif h.t=='free'or h.t=='wood'or h.t=='field'or c and(c.k=='lot'and(not c.b or c.b~='house'and c.b~='bld')or c.k=='clear')then G.land=G.land+1
else G.works=G.works+1 end
if o==4 then G.police=true elseif o==13 or o==15 or o==18 then G.smoke=G.smoke+1 elseif o=='park'or o=='sq'or o==12 or o==9 then G.green=G.green+1 end
if c and c.k=='shop'then G.smoke=G.smoke+1 end
end
G.cond=P(A(S/t(1,k)),1,10)G.wealth=P(F.base(e,q)+C(1,G.green)-(G.smoke>=3 and 1 or 0)-(bw>=12 and 2 or bw>=8 and 1 or 0),1,10)local x=r.Cities()[e]G.safe=P(A((x.d and x.d.safe or 5)+(G.wealth-5)*0.5+(G.police and 1 or 0)),1,10)
return G
end
function F.word(R)return R>=9 and b(' ')or R>=7 and b('')or R>=5 and b('hÜStØM')or R>=3 and b('')or b('ÿ')end
function F.land(e,l)local q=F.of(l);return(0.7+0.06*F.base(e,q))*(q==1 and F.count(e)>1 and 1.1 or 1)end
local function bq(m)for l,h in pairs(D.own[m.cid]or{})do if h.f==m.id and h.k=='firm'then return l end end
end
function F.firm(m)if not m.id then return m.d or 1 end
local l=bq(m)if not l then D.settle(m.cid);l=bq(m)end
return P(l and F.of(l)or 1,1,F.count(m.cid))
end
function F.trade(m)local q=F.firm(m);local l=m.id and bq(m)return(0.8+0.04*F.info(m.cid,q).wealth)*(l and 1+(D.address(m.cid,l)-1)/3 or 1)end
function F.raid(m,q)local e=m.cid
local x=r.Cities()[e]local G=F.info(e,q or F.firm(m))local am=a.Street and a.Street.get()or{cop={},turf={}}
local an=a.Power
return a.Odds.calc(8,{{(G.wealth-5)*3,G.wealth>5 and{'Ìí×'}or{'hË×'}},{((x.d and x.d.safe or 5)-5)*2,{'ÚAÔEÒ'}},{(an.law(e)-5)*0.8,an.law(e)>5 and{'REíCI+'}or{'Yp~'}},
{G.police and 6 or 0,{' '}},{a.Street and a.Street.heat(e)/6 or 0,{' ÿ'}},{an.paid(e)and-12 or 0,{'+å=UOJù Õf'}},{an.roofed(e)and-9 or 0,{'ÑèÖ@Q'}},
{-(am.turf[e]or 0)/12,{'ù '}},{((m.level or 1)-1)*2,{'Ì=×Û'}},{k=4,w=-0.6},{k=6,w=-0.6},},1,60)end
function F.open(e,bc,q)local Q,m
if bc==6 and a.Under then Q,m=a.Under.openBookie(e,false,au.start(6))else Q,m=au.openNew(e,bc,au.start(bc))end
if not Q then return false,m end
a.Power.settle(au.firms[#au.firms],{d=q})return true
end
function F.moveCost(m)return t(20,A(au.FORMATS[m.fmt][4]*0.25))end
function F.move(m,q)local d,k=a.person,F.moveCost(m)if d.cash<k then return false,b('øZ@*Q ')..a.dollars(k-d.cash)..'.'end
local aN=bq(m)return y.tx(function()if aN then D.own[m.cid][aN]=nil;D.touch()end
if not a.Power.settle(m,{d=q})then if aN then D.own[m.cid][aN]={k='firm',f=m.id};D.touch()end;a.err=b('Ğ¢DQjØ.');return false end
d.cash=d.cash-k
a.log(b('ş'),m.name..b(':îTBëV')..F.name(m.cid,q)..'.')return true
end)end
local function ap()for k,m in ipairs(au.firms)do if F.pick and m.id==F.pick.id then return m,k end end end
local function da()
local c=F.pick
local m=c and c.id and ap()local bP=r.S(a.hero)local e=m and m.cid or bP
local x=e and r.Cities()[e]if not c or c.id and not m or not x or x.ghost then a.screen='business';return end
local aG=au.FORMATS[m and m.fmt or c.fmt]local bE=m and F.firm(m)a.header(m and b('Ğ  ')or b('õò~×ÜŞÖH?'),(m and m.name or b(aG[2],aG[3])..' Â· '..a.dollars(aG[4]+au.start(aG[1])))..' Â· '..r.title(x))
local k,s=F.count(e),76
for q=1,k do
local G=F.info(e,q)local a3,a5=F.raid(m or{cid=e,level=1},q)a.card(8,s,464,88,function()if not m then
a.confirm(b('úÖHÆX~TKW?'),b(aG[2],aG[3])..', '..F.name(e,q)..'. '..b('Ğ PYADhö ')..a3..b('%. Ğ¦ ')..a.dollars(aG[4]+au.start(aG[1]))..'.',function()
local Q,i=F.open(e,c.fmt,q)if Q then a.open('business',1)else a.err=i end
end,b('ú'))elseif q==bE then a.err=b('şWiZÒr.')elseif bP~=e then a.err=b('ÀëóH^Ú^jRVÉAKÇSÔEÒ.')
else a.confirm(b('ÀëçÏKW?'),F.name(e,q)..b('V&PY ')..a3..b('%ADhöFs][,îLjåUw')..a.dollars(F.moveCost(m))..'.',function()local Q,i=F.move(m,q);if not Q then a.err=a.err or i end end,b('ÀëçÏ'))end
end)if q==bE then a.ink(8,s+6,6,76)end
a.bold(22,s+7,F.name(e,q)..(k>1 and q>1 and' Â· '..F.kind(q)or'')..(q==bE and b(' Â· ')or''),330,20)a.bold(360,s+5,a3..'%',102,26,true)a.text(22,s+35,b('ş ')..G.wealth..b('ztÛ ')..G.cond..b('zOÚ ')..G.safe,440,17)
a.text(22,s+60,#a5>0 and a.Odds.why(a5,3)or'',440,16)s=s+94
end
s=s+6
local an=a.Power
local di=a.Politics.mayorCid==e
if bP==e then
a.btn(8,s,464,54,b('ßå=UOJùw')..(an.paid(e)and b('+AÍCGEÜ')or an.knownChief(e)==false and b('')or b('S]&H')),function()an.go({k='chief',back='shady'})end)
if not di then a.btn(8,s+60,464,54,b('ĞœÑ: ')..(an.roofed(e)and b('&Ö@Q ÿÁKÜ ')..an.roofed(e)or an.known(e)==false and b('')or b('S]&H')),function()an.go({k='roof',back='shady'})end)end
s=s+124
end
if s<620 then a.wrap(b('õdíG×ÜBYd=Í,îL óöeÄÿFõdhTDGDãSÆAÒ.'),s,444,22,3)end
a.bottom(function()if m then a.open('business',1)else a.open('business',3)end end)
end
function F.choose(bc)F.pick={fmt=bc};a.screen='shady'end
function F.risk(m)F.pick={id=m.id};a.screen='shady'end
local function dp(h)if h.t=='own'then return h.o.k=='m'and 3 or(h.o.k=='lot'or h.o.k=='clear')and 99 or 1 end
if h.t=='obj'then return ab.private(h.k)and 4 or 2 end
if h.t=='house'then return 5 end
if h.t=='free'or h.t=='wood'or h.t=='field'or h.t=='ruin'then return 99 end
return 2
end
function F.list(e,q)local W,I=D.plan(e),{}for l=(q-1)*a8+1,C(W.n,q*a8)do
local z=dp(W[l])if z<99 then I[#I+1]={i=l,s=z,c=W[l].c or 0,k=W[l].k or 0}end
end
table.sort(I,function(f,K)if f.s~=K.s then return f.s<K.s end;if f.k~=K.k then return f.k<K.k end;if f.c~=K.c then return f.c>K.c end;return f.i<K.i end)return I
end
local function dh(e,l,h,bo)local z
if h.t=='obj'then
if not h.open then z=b('')else local U=D.grade(e,h.k,h.u);z=b(' ')..D.word(U)..', '..U..'/10'end
elseif h.t=='house'then z=b(' ')..D.word(h.c or 5)..', '..(h.c or 5)..'/10'elseif h.t=='own'then z=h.o.w and b('REM,Dh= ')..h.o.w or h.o.k=='m'and b('REÔE')or b('')
else z=h.t~='hall'and h.t~='park'and h.t~='church'and b('')or b('')end
if bo[l]then z=z..b('zİ[Áe')end
local c=h.t~='own'and a.Owner.of(e,l)if c and not c.town then z=z..' Â· '..c.name end
return z
end
local function db()local e=D.cid or r.S(a.hero)local x=e and r.Cities()[e]if not x then a.screen='map';return end
D.settle(e)local k=F.count(e)a.header(r.title(x)..b(': '),b('×+,^oLiôo^BYÜ'))
local cy={}for q=1,k do cy[q]=F.name(e,q)end
a.tabs(cy)local q=a.filter
D.d=q
if x.ghost then a.wrap(b('Ğ—ÒrDGDZÁ.'),212,444,26);a.bottom(a.go('town'));return end
local G=F.info(e,q)a.bold(16,212,b('Ğ  ')..F.word(G.wealth)..(k>1 and', '..F.kind(q)or''),290,19)
a.btn(312,206,160,42,b('÷ â€º'),function()a.open('town_sum',1)end)a.bar(246,b('ş'),G.wealth);a.bar(272,b('ş'),G.cond);a.bar(298,b('À'),G.safe)a.text(16,327,b('Ğ–  ')..G.houses..b('zKÇ [U ')..G.works..b('zBRjR ')..G.land,448,16)
local I=F.list(e,q)local W,bo=D.plan(e),{}if e==r.S(a.hero)then bo=a.Owner.notice(e)end
local f,K=a.pager(718,#I,6)for o=f,K do
local l=I[o].i
local s=352+(o-f)*60
a.card(8,s,464,55,function()D.show(e,l);D.back=nil end)a.bold(18,s+6,D.nameOf(e,l),420,19)
a.text(18,s+31,dh(e,l,W[l],bo),420,16)a.bold(446,s+12,'â€º',22,26)end
a.bottom(a.go('town'))end
function F.show(e,q)D.cid=e;a.open('wards',q or 1)end
y.reg('ward',{reset=function()F.pick,bU=nil,{}end,screens={wards=db,shady=da}})
end
do
local a=y.V
local T,C,t,A,P=y.math.fl,y.math.min,y.math.max,y.math.round,y.math.clamp
local b,aa=a.L,a.roll
local r,av,N,aA=a.World,a.Hero,a.Scene,a.Week
local u=N.dice
local function J(L)return b(L[1],L[2])end
local function v()return a.elapsed or 0 end
local ac={{{'ıÑ„'},160,26,1,0,{{'À  '},{'úhK×Ìà'},{'ıÑ„LBEË'},{'Ğ  '}},9},{{'À&ÛNM'},90,15,1,0,{{'ıEMC&M'},{'Ğ—'},{'Ğ‘&HÁLî]R'},{'sòÏL +Y'}},2},
{{'Ğ“ù'},700,92,2,0,{{'şÁÍ]LÄG'},{'÷ïËZ~+'},{'øïICAÚ'},{'şêÛE]Ë'}},9},{{'ı'},900,120,2,1908,{{'ı'},{'şIÛñCyXé'},{'À '},{'÷MMKKQ'}},23},
{{'÷ '},520,70,2,0,{{'Ğ“EÈî]R'},{'Ğ ÛCİÚäU'},{'Ğ¦fLPÑŠyU'},{'Ğ¤'}},15},{{'Àë]È'},600,80,1,0,{{'Ğœ=LBë'},{'ĞœW~OiI'},{'Ğ›  '},{'s*LOÈ'}},19},
{{'Ğ¤'},350,48,1,0,{{'ıÑ„  '},{'ĞœW~LC'},{'Ğ¯WÈLjÁ'},{'Ğ¦'}},8},{{'Ğ '},1100,142,3,0,{{'Ğœ ö'},{'÷ '},{'Ğœ  ù'},{'úhKKW öÒ'}},20},
{{'À'},140,23,1,0,{{'Ğ§Á '},{'Ğ‘ÈLBöÈ'},{'Ğ¢^pM'},{'À  '}},20},{{'ıÑ„'},240,37,2,0,{{'ıqÈLdRE'},{'÷jW~L íG'},{'ıÑ„  '},{'Ğ“ '}},20},
{{'Ğœ'},320,45,1,0,{{'Ğ¥y,ñ=,CÈ'},{'úÒ[LP'},{'õÁKtÛ'},{'s[ÈLCYÚR'}},9},{{'Ğ‘-ù'},1900,225,3,1925,{{'Ğ]MLî*&'},{'÷IÓPÿR@'},{'Ğ˜fNLÄNÁUÈ'},{'ĞœÈZÑ„,Oê+Ê'}},11},
}local j={l={}}local g={}a.Serv=g
g.KIND=ac
function g.list()return j.l end
local function a4(n,h)return(aa(n.c*13+n.k*7,861+a.year*12+a.current(),4)+h*(n.c%2==0 and 1 or 3))%4 end
local function cz(n)local k=0;for O,B in ipairs(j.l)do if B~=n and B.k==n.k and B.c~=n.c then k=k+1 end end;return k end
function g.cost(n)return A(ac[n.k][2]*0.6*n.v)end
function g.week(n,dz)local q,x=ac[n.k],r.Cities()[n.c]local bf=C(1.5,0.55+x.class*0.17+((x.d and x.d.care or 5)-5)*0.03)local dl=a.Civic.econState(x).id
if dl=='decline'then bf=bf*0.7 end
if a.Past and a.Past.ruinLevel(n.c)>20 then bf=bf*0.45 end
local dg=({0.6,0.9,1.15,1.4})[a4(n,n.o)+1]*(1-C(5,n.same or 0)*0.07)local dv=n.k==7 and({0.5,0.5,0.6,0.8,1,1.1,1.2,1.5,1.6,1.2,0.8,0.5})[a.current()]or 1
local X=q[3]*0.85*(0.75+n.v*0.25)*bf*dg*dv*(0.4+n.r/100)*(1+C(4,cz(n))*0.12)*(1+av.craftLevel(a.person,q[7])/400)
if not dz then X=X*(80+u(40))/100 end
local ao=q[3]*0.7*(0.8+n.v*0.2)+(n.m and 6+q[3]*0.1 or 0)if a.Block.has(n.c)then ao=ao*0.85 end
return A(X),A(ao)end
function g.open(o,co)local d,e=a.person,co or r.S(a.hero);local q=ac[o];local x=r.Cities()[e]
if x.class<q[4]then a.err=b('Ğ—ÒrCJ~jW öÒFøfÔEOÌ=Í.');return false end
for O,n in ipairs(j.l)do if n.c==e and n.k==o then a.err=b('Ğ¢~ZAu ÒriZH.');return false end end
if#j.l>=30 then a.err=b('Ğ¢&ùHphUiäLN.');return false end
if d.cash<q[2]then a.err=b('øZ@*Q ')..a.dollars(q[2]-d.cash)..'.';return false end
return y.tx(function()d.cash=d.cash-q[2];j.l[#j.l+1]={k=o,c=e,v=1,r=40,o=1,same=0,y=a.year,m=co and true or nil}
a.log(b('÷Á '),J(q[1])..', '..r.title(x)..b(':KNŞÖ.'));if a.Past then a.Past.add(J(q[1])..b(':C]ÁKWAÔEZ')..r.title(x)..'.')end
j.i=#j.l;return true
end)end
function g.stand(n)
local d=a.person
if r.S(a.hero)~=n.c then a.err=b('ÃhUAÔEZ')..r.title(r.Cities()[n.c])..'.';return false end
if n.day==v()then a.err=b('÷SÉ ÒriZJ.');return false end
if d.energy<20 then a.err=b('øQCiHe.');return false end
if not aA.spend(120)then return false end
return y.tx(function()n.day=v();d.energy=d.energy-12;n.r=C(100,n.r+3)local K=1;for h=2,4 do if a4(n,h)>a4(n,K)then K=h end end
n.hint={m=a.year*12+a.current(),o=K}a.err=b('sS]&JC öéFõáGjeùğZÓPTSw')..a.lower(J(ac[n.k][6][K]))..'.'
return true
end)end
local function c2()return j.l[j.who or 1]end
local function dt(k)local n=c2();if n then n.r=P(n.r+k,5,100)end end
N.ext.hrep=function(O,L)dt(L);return b('şELphU ')..(L>0 and'+'or'')..L..'.'end
N.add({sv_rat={t={'Ğ“HC ]G'},x={'shpYCojLjQ YFÀJMKYQAVGáGALÒ.'},o={
{{'şH LLjG'},{hrep=6,mood=8},{'Ğ•Á  ıYIFßÆÁèÓCÅqH.'}},{{'s@Hê*z $3'},{cash=-3,hrep=3},{'ıC ÚCjöFĞ¢NLK].'}}}},
sv_debt={t={'õ '},x={'÷*Öio= QjeùBYo ûXIüFúp@QğÁA QILD×ÆPe.'},o={{{'s@HCÁ'},{hrep=8,cash=-6,honor=1},{'ßEAr SdæYèÁæAFıY 1890Ô[.'}},{{'sEÙpYÏH'},{cash=6,hrep=-5},{'ÃYÏjQé,CG~VC[à.'}}}},
sv_insp={t={'À'},x={'Ğ˜GİÁB=ùOO,OÅq^Byù,OG^AuFÀyùÄRFĞ˜G×REf.'},o={
{{'Ğ£SRÙpCÁphU'},{hrep=2,dirt=2},{'õ ÊOôWrCW] ûIù]ü.'}},{{'Ğ–[Htêù'},{stress=6,hrep=5},{'ßJPÎÆNÎöpöAÉçFĞ˜IôJèCôQ.'}}}},
sv_star={t={'Ğ—+ïUGH'},x={'ÃYLçR+Bôù,CYAiLOEYD~SÆBMHFĞ£KëiäñEÄWç.'},o={
{{'ÃÖHKN'},{hrep=10,mood=6},{'ú+×Yr^CfF÷f ÊNDZÅö.'}},{{'ÀRÙğOtYÇ'},{cash=40,hrep=-10},{'ú+iYÄë ÕöLCYPáGBö.'}}}},
sv_flood={t={'Ğ¢'},x={'ÀE@W ÇFõ[O ÿ~WÕ,OQoJOJîLİÚóö.'},o={{{'ì@HjRIz $12'},{cash=-12,hrep=3},{'ĞœRNOàULPØetpÖÏ.'}},{{'Ğ§UHCÅ'},{energy=-18,skl=1,hrep=-2},{'Ğ¢^YrFsG^YrAGI.'}}}},
sv_rival={t={'ı'},x={'ßEÏŞÖWr GT *~ZZXhUFşZX+çÈ ZäFĞ¥jQA Ç~.'},o={{{'sÛHAŞQLC*H Í'},{energy=-12,hrep=7},{'Ğ§ëjeùPèÁæAOQoyLPØet]f.'}},{{'÷ ù'},{cash=-15,hrep=3},{'ú GäFĞ“Ejeù BqIT.'}}}},
sv_wed={t={'÷'},x={'ÀEeèHC@^CGÄWçFÃIFøçØiäÉIYVÒBYMH.'},o={{{'õ'},{cash=32,energy=-25,hrep=6},{'ÀYMJğ,AöåO@IFĞ¥@JJ .'}},{{'úMXHCOIyU'},{hrep=-1,stress=-2},{'úÖÕOçJ^ATZïG.'}}}},
})local ca={'sv_rat','sv_debt','sv_insp','sv_star','sv_flood','sv_rival','sv_wed'}local function aU(d,ah)if not d.alive then return end
local S=0
for o=#j.l,1,-1 do local n=j.l[o]local f,K=g.week(n);n.last=f-K;S=S+f-K
n.same=(n.was==n.o)and C(5,(n.same or 0)+0.5)or 0;n.was=n.o
local aZ=a4(n,n.o)n.r=P(n.r+({-2,0,1,2})[aZ+1],5,(r.S(a.hero)==n.c or n.m)and 100 or t(45,n.r-2))if n.m and n.r<80 and u(3)==1 then local aP=1;for h=2,4 do if a4(n,h)>a4(n,aP)then aP=h end end;if u(3)>1 then n.o=aP end end
end
if S>250 then S=S-A((S-250)*0.35)end
j.sum=S
if S>=0 then d.cash=d.cash+S;if ah and S>0 then ah.earned=(ah.earned or 0)+S end
else
local aw=-S
if d.cash>=aw then d.cash=d.cash-aw
else d.cash=0;local R=1;for o,n in ipairs(j.l)do if(n.last or 0)<(j.l[R].last or 0)then R=o end end
local n=table.remove(j.l,R);local z=J(ac[n.k][1])..', '..r.title(r.Cities()[n.c])..b(':ÆãBYÏHVXhUZXÖWr.');a.log(b('÷Á '),z);if ah then ah.stopReason=z end end
end
if a.noEvents or N.q[1]or v()<(j.next or 0)then return end
for o,n in ipairs(j.l)do if n.c==r.S(a.hero)and u(4)==1 then j.who=o;j.next=v()+28;N.push(ca[u(#ca)],{c=n.c});return end end
end
local function c6()local d,aK=a.person,j.net
a.header(J(ac[aK][1])..b(': '),b('Ñ„JOğCIÜ'))
a.btn(8,76,464,50,b('şÇSZXhUCQ'),function()local k={};for O,B in ipairs(j.l)do k[B.k]=(k[B.k]or 0)+1 end;for w=1,#ac do local o=(aK+w-1)%#ac+1;if(k[o]or 0)>=2 then j.net=o;a.page=1;return end end end)a.text(16,136,b('Ğ¢CI×Ì*QC*F÷] öÒ +QP.'),448,17)
local I,bR={},r.C(a.hero)for H,x in ipairs(r.Cities())do if not x.ghost and x.country==bR and x.class>=ac[aK][4]then local cq;for O,B in ipairs(j.l)do if B.c==H and B.k==aK then cq=true end end;if not cq then I[#I+1]=H end end end
local f,K=a.pager(628,#I,7)
if#I==0 then a.wrap(b('õáGCIÜÉiäAÒFúØYrpIUù.'),180,444,26)end
for c=f,K do local H=I[c];local x=r.Cities()[H];local s=166+(c-f)*64
a.btn(8,s,464,58,r.title(x)..' Â· '..a.Civic.econState(x).tag..' Â· '..a.dollars(ac[aK][2]),function()a.confirm(b('ú Ñ„?'),J(ac[aK][1])..', '..r.title(x)..'. '..a.dollars(ac[aK][2])..'.',function()g.open(aK,H);j.i=nil end,b('ú'))end)end
a.bottom(function()j.far=nil end)end
local function aC()if j.far and j.net then return c6()end
local d,e=a.person,r.S(a.hero);local x=e and r.Cities()[e]if x and x.ghost then e=nil end
a.header(b('Ğ—'),b('qGIËVÛíËVÈT,PÑ„'))
a.bold(16,84,b('Ğ˜GDhJw')..a.dollars(j.sum or 0),448,20)a.text(16,114,b('ıjeùÔE ÓQC]SF÷I@Ê.'),448,18)a.tabs({b('Ğœ'),b('ú')})
local n=j.i and j.l[j.i]if a.filter==1 and n then
local q=ac[n.k];local f,K=g.week(n,true)a.bold(16,210,J(q[1])..', '..r.title(r.Cities()[n.c]),448,21)a.bar(240,b('ş '),n.r,100)a.text(16,268,b('Ğ–ÁpDhö ')..a.dollars(f)..b(',  ')..a.dollars(K)..(n.last and b(',İY ')..a.dollars(n.last)or''),448,17)
a.bold(16,298,b('Ğ§GBhWÙ ö:'),448,18)for h=1,4 do local bs=n.hint and n.hint.m==a.year*12+a.current()and n.hint.o==h
a.btn(8,324+(h-1)*52,464,47,(n.o==h and'â— 'or'â—‹ ')..J(q[6][h])..(bs and b('záGS Ó')or''),function()y.tx(function()n.o=h;return true end)end)end
a.btn(8,536,464,50,b('sHC öéz 2Ä'),function()g.stand(n)end)a.btn(8,591,228,46,n.v>=4 and b('Ğ‘=ÍÆÕ[')or b('Ğ u&Hz ')..a.dollars(g.cost(n)),function()if n.v>=4 then return end;if d.cash<g.cost(n)then a.err=b('øZ@*QKf.');return end
y.tx(function()d.cash=d.cash-g.cost(n);n.v=n.v+1;return true end)end)a.btn(244,591,228,46,n.m and b('Ğ£]JHC*ÍS')or b('ßHC*ÍS'),function()y.tx(function()n.m=not n.m or nil;return true end)end)local b2=A(ac[n.k][2]*(0.35+n.v*0.2)*(0.5+n.r/150))
a.btn(8,641,464,42,b('ÀE[Hz ')..a.dollars(b2),function()a.confirm(b('ÀE[HphU?'),J(q[1])..'. '..b('şö ')..a.dollars(b2)..'.',function()y.tx(function()d.cash=d.cash+b2;table.remove(j.l,j.i);j.i=nil;return true end)end,b('À'))end)
a.bottom(function()j.i=nil end);return
end
if a.filter==1 then
if#j.l==0 then a.wrap(b('Ğ—ÒrpI@ö^ ÓEÍAëFıjeùÔE ÓQC]S:ií[ÊLJCEoZöÒFú+~ZXhUA×ËÔE[OÅíöKÇKÇ,LOQeCH.'),220,444,26)end
local k={};for O,B in ipairs(j.l)do k[B.k]=(k[B.k]or 0)+1;if k[B.k]==2 then j.net=j.net and k[j.net]and k[j.net]>=2 and j.net or B.k end end
local f,K=a.pager(628,#j.l,6)if next(k)and j.net and(k[j.net]or 0)>=2 then a.btn(8,562,464,54,b('÷H:ŞÖHAKÇSÔEÒ'),function()j.far=true;a.page=1 end)end
for o=f,K do local B=j.l[o];local s=208+(o-f)*58
a.card(8,s,464,53,function()j.i=o end)a.bold(20,s+5,J(ac[B.k][1])..', '..r.title(r.Cities()[B.c]),440,18);a.text(20,s+29,b(' ')..B.r..b(' Â·  ')..a.dollars(B.last or 0)..(cz(B)>0 and b(' Â· ')or''),440,16)end
elseif not e then a.wrap(b('úÖ@H^Ú *VZH ö.'),220,444,26)else
local s,I=208,{}for o,q in ipairs(ac)do if a.year>=q[5]then I[#I+1]=o end end
local f,K=a.pager(628,#I,6)for c=f,K do local o=I[c];local q=ac[o];do
a.btn(8,s,464,56,J(q[1])..' Â· '..a.dollars(q[2])..(x.class<q[4]and b('zDfÔEd=Í')or b(' Â·  ')..a.dollars(q[3])..b('/')),function()if x.class<q[4]then g.open(o);return end
a.confirm(b('ú: ')..J(q[1])..'?',r.title(x)..'. '..b('Ğ¦ ')..a.dollars(q[2])..b('FĞ‘ Ó+LC*ÍStEL *Q.'),function()if g.open(o)then a.filter=1 end end,b('ú'))
end);s=s+62 end end
end
a.bottom(a.back)end
y.reg('serv',{reset=function()j={l={}}end,week_end=aU,extra=function()return j end,setExtra=function(B)j=B or{};j.l=j.l or{}end,deal_cards=function(ak)ak[#ak+1]={#j.l>0 and b('ÃhUw')..#j.l..b(' Â·  ')..a.dollars(j.sum or 0)or b('úÖH qGIVÛí,BMöVÈT'),function()j.i,j.far=nil,nil;a.open('serv',#j.l>0 and 1 or 2)end}end,
screens={serv=aC},})
end
do
local a=y.V
local T,C,t,A,P=y.math.fl,y.math.min,y.math.max,y.math.round,y.math.clamp
local b=a.L
local r,ay,N,a7,aV,av,ab,aO=a.World,a.EduLaw,a.Scene,a.Odds,a.Politics,a.Hero,a.Civic,a.Know
local u=N.dice
local function J(L)return b(L[1],L[2])end
local function v()return a.elapsed or 0 end
local p={next=120};a.Foe=p
local cQ={n='?',f=false,by=1900,p='power',r=1,h=0,b=0,d=0,hist={}}local function j()return p.e or cQ end
local cR={law={{''},{'h@Ê='},{'+å=UOJù'},{''}},
trade={{''},{' '},{'Ó ÁjíT'},{'YÒyù Ñ„&'}},power={{'AiIç'},{'+å=UŞÒYAiIç'},{'XïRo=jÑI'},{'Ò*ACGJù'}},
street={{''},{''},{' '},{'TT ÓÔE['}},}local cP={{'Ğ'},{'õ'},{'Ğ“'},{'Ğ—'},{'Ğœ'},{'Ğ '},{'÷Á'},{'Ğ­'}}
local cW={{'Ğ'},{'õ'},{'Ğ—'},{'Ğ˜'},{'Ğœ'},{'Ğ '},{'÷'},{'Ğ­'}}local function by(aT,aD)if aD==nil then aD=u(3)==1 end
aT=aT or ab.mayor({originId=400+u(900)}):match('%S+$')or'ĞÑ€Ğ»Ğ¾Ğ²'
return J((aD and cW or cP)[u(8)])..' '..(aD and a.Family and a.Family.surname(aT,true)or aT),aD
end
p.somebody=by
function p.title(i)i=i or j();return J(cR[i.p][i.r])end
function p.age(i)return a.year-(i or j()).by end
function p.alive()return p.e and not p.e.st end
local function c0(z)return(z:gsub('^[%z\1-\127\194-\244][\128-\191]*',a.upper))end
local function bY(z)local i=p.e;if not i then return end;i.hist[#i.hist+1]={a.year,z};if#i.hist>6 then table.remove(i.hist,1)end end
local function M(k)local i=j();i.h=P(i.h+k,0,100);return k<0 and b('õI[PR@Q.')or b('õI[æqQ.')end
N.ext.hate=function(O,L)return M(L)end
local function aw(d,k)if d.cash<k then a.err=b('øZ@*QKf:DT ')..a.dollars(k);return true end end
local function aB(d,aM,bS)return t(bS,C(A(d.cash*aM),50000))end
local function ae(l,ba)return u(100)<=P(ba+((a.person.stats or{})[l]or 5)*6,8,92)end
local function ap()for O,m in ipairs(a.Biz and a.Biz.firms or{})do if not m.illegal and not m.conserved then return m end end end
local function al(k)local H=r.S(a.hero);if H then aV.addFame(H,k)end end
local cf={post={'õtØWrjGV~GES {|+} {[|[Y}Ô[é.'},till={'ìAÒJVM {|+}dNÁKfLÄò,LÆİÅåJ.'},
share={'ìOqÌ@JtöŞiIfTSFĞ­G {|+} {XU|XUY}.'},cards={'ìpIJpòGËCGWğÁVGi {ÜS|ÜÁ}dW.'},
truth={'õOMXUŞIôJ {S|Á}p qÁÕ.'},lie={'ìñíJACÒ,LpCNHdI*DGÆŞQ.'},shop={'õÍKW×&W {S|Á} YÕ.'},
love={'ìAïRC ÊÄWç~V~GES {|+} {ö|öY}.'},blood={'õI[tØYrO^hR.'},}local function ai(f,d,n,a5,aT,bh)local H=r.S(a.hero)or a.person.home
p.e={n=f.n,f=f.f and true or false,by=a.year-P(av.age(a.person)-4+u(9),17,60),p=d,r=bh or 1,h=n,why=a5,b=v(),d=0,c=H,hist={}}p.next=v()+150+u(120)a.Past.add(b('ßoAIw')..f.n..'.',true)return b('Ğ£AuOôeAIFú×RÁAïRCAéwûşYüVûõIü.')
end
p.make=ai
local function a_(f)local H=aO.addContact(f.n,b('ØEZ+~R]'),r.S(a.hero)or 1,35);p.next=v()+300+u(200);return H.name..b(' ÊNAA +~.')end
N.add({
fo_post={t={'Ğœ '},x={'ßå=UC*oAuC*^d=pMF{n} {[|[Y}áGS ÍH QF{ú|ú+} ÁA ÇÕLCJ~tSÆŞMQ.'},
o={{{'ĞœGjÁV Sp<|>'},function(d,f)local k=t(10,a.Jobs.current and a.Jobs.current.weeklyPay or 10);d.cash=d.cash+k;al(2);return b('À ')..a.dollars(k)..'. '..ai(f,u(2)==1 and'power'or'trade',60,'post')end},
{{'÷MXHVGd {g}ÆCIör'},function(d,f)if ae(5,30)then d.mood=C(100,(d.mood or 60)+6);return b('ÃMCÒYJA]ÁFÀqéöOÒJJOY.')..' '..a_(f)end;return b('õu^+àJğÁ×TV Ñ„IBë[JCLÁ~.')..' '..ai(f,'power',45,'post')end},
{{'Ğ£RÙjG'},function(d,f)d.mood=t(0,(d.mood or 60)-8);return a_(f)end,{'şÛÉtSPÑŠJ,Oã *BIô=T.'}}}},fo_till={t={'Ğ§ '},x={'ìpJA YÕÆAqF{n}BëY@QKfLòACF{ú|ú+}OUÛQ YXL ÁVGÉCÒYQ.'},
o={{{'Ğ uMXH ÓÎ'},function(d,f)d.cash=d.cash+10;al(3);return b('Ğ¥K $10Lğ×MXVGOÅ.')..' '..ai(f,'street',65,'till')end},{{'sqÌ@HOWôÎ'},function(d,f)local k=aB(d,0.05,20);d.cash=d.cash+k;return b('õŞà*J ')..a.dollars(k)..'. '..ai(f,'trade',50,'share')end},
{{'÷ÒYHAVGÆAÒJ'},function(d,f)d.stress=C(100,(d.stress or 0)+5);p.next=v()+200+u(150);return b('ì ÕJCÈLÉJFĞ§ëjeù YMpÖYr.')end}}},
fo_cards={t={'shC*M'},x={'ø,İÕf+ê+*F{n} {EI|EIY}AğÁLC*o^CGê=ùjNFĞ£Au^ ÇMAN+ò*.'},
o={{{'úÖHò'},function(d,f)local k=aB(d,0.06,25);d.cash=d.cash+k;return b('ı=ùiWp ')..a.dollars(k)..'. '..ai(f,u(2)==1 and'street'or'law',65,'cards')end},{{'÷EÙòLŞ[Hê=ù'},function(d,f)d.mood=C(100,(d.mood or 60)+8);return a_(f)end,{'{n} {+Ò|+ÒY}ê=ùLd=ÍDZ{I|IY}F÷Aé,OæIÜjë.'}}}},
fo_court={t={'ìğÁAÒJ'},x={'Ğ“Çôp[ôÄWçMVX ÇÁdByUdíåFì hRfËCôQ=FĞ£KëC[Au K]:CdíåCêNGL {n}V{I|RI}OÍS.'},
o={{{'÷MXHBI'},function(d,f)al(5);local k,m=by(nil,false);return b('ÀyUMOJFĞ•S  ')..k..b(',LPpUAuF')..ai({n=k,f=m},'street',65,'truth')end},
{{'õHêNLDãSÆğUH'},function(d,f)local k=aB(d,0.15,40);d.cash=d.cash+k;d.stress=C(100,(d.stress or 0)+12);return b('õêNZ')..a.dollars(k)..'. '..ai(f,'law',75,'lie')end},
{{'øèÏAC'},function(d,f)d.mood=t(0,(d.mood or 60)-10);return ai(f,'law',45,'lie')end,{'şWpÖJF{n} {G|GY}iAÍStÛtAãI.'}}}},
fo_shop={t={'Ğ§ëtE'},x={'Ğ£ {g}ÄëtEdY YMFĞ¢NOÕÊJ ÓæAV {|+}CGo^OELCà*QL.'},
o={{{'÷EÙ ùfLtÙ'},function(d,f)local m=ap();if m then m.deal={m=1.25,w=12}end;return b('şç+ùHDh=İ[ÉÍ^ÄQNH.')..' '..ai(f,'trade',65,'shop')end},
{{'şS]&HeVGÄ GQ'},function(d,f)if ae(5,35)then return a_(f)end;return ai(f,'trade',40,'shop')end,{'Ğ§BJtS.'}},{{'ÀhWÙ {|}jGiC'},function(d,f)if ae(5,10)then return a_(f)end;return b('ûĞ£Au? ÃèY~?ü Ğ‘=ÍCAéDZÚE@Jr.')..' '..ai(f,'trade',55,'shop')end}}},
fo_love={t={'ÀrÅOKNö'},x={'ÀrÅÆAV G,CæÉ ÁÊF{n}BQVG ÁiZ&Ô[LdQ [H ÿÁFsN ÓE,PÌDQ.'},
o={{{'ÀEãH SğèÔR'},function(d,f)d.mood=C(100,(d.mood or 60)+4);return b('÷ïJrğVEïPTSÄWçMpCGW.')..' '..ai(f,'power',75,'love')end},
{{'õNÎHBrÅLOS]&H'},function(d,f)if ae(5,25)then return b('Ğ S]ÉÍÄRË.')..' '..a_(f)end;return ai(f,u(2)==1 and'law'or'power',45,'love')end},{{'÷äLİÅåH'},function(d,f)d.stress=C(100,(d.stress or 0)+8);return ai(f,'law',35,'love')end,{'úQDZW,L {|+} {q|qY}VG +QOã.'}}}},
})local function a1(d,k)k=C(t(0,d.cash),k);d.cash=d.cash-k;return b('À ')..a.dollars(k)..'.'end
N.add({fo_news={t={'Ğ—+~Û Ñ„éJ'},x={'õ íQOQw{n}Fø@tTHw{m}Fìi+JdáG JùLdO.'},
o={{{'sYHOIyU'},function()return M(ae(5,25)and-10 or 4)end,{'úÖÕ×Û&@J^CQ.'}},{{'ìqXHLOçÙ^Cf'},function()local i=j();i.d=C(100,i.d+8);return b('õ    ù. ı +8.')end},
{{'ÃNÎHA íQ Ö'},{mood=6},{'Ğ CÅqYCi~E.'}}}},fo_rumor={t={'úAuÔ]'},x={'õ YZXÅåJV~[ÉAJF÷BRÄWçC ÓEÍBHöw{n}FĞ“],É ÁÊ^ÄKfLdÁÊñ.'},
o={{{'úQÙèğ'},function(d)if ae(5,20)then al(6);return b('ìCEJVMÕöLfTñÕF÷ïYrAeBWÿ.')..' '..M(4)end;al(-6);d.stress=C(100,(d.stress or 0)+8);return b('Ğ§t=ÍÉPÑŠJVÊjfÍANJ.')end},
{{'øZXïåH'},{fame=-4,stress=3},{'Ğ§ëjeùÔ]&JiäPKÇSFøÆğ.'}},{{'ÀRÙCOíä'},function()if ae(6,30)then local i=j();i.d=C(100,i.d+10);return b(i.f and'Ğ¢ ö Á.'or'Ğ¢ ö .')..' '..M(10)end;al(-8);return b('Ğ£+J,ŞÕ[AQN.')..' '..M(8)end}}},
fo_boss={t={'ĞTUTBrÅ'},x={'ßå=UæYÁBNhAéBrÅdO:ÉP@Q,BÁÊLÉToZ]FsNÉi+JV{n}ğ[ {|Y} ûüC qBWMé.'},
o={{{'sMXH *=LjRNÕö'},function(d)local w=a.Jobs.current;if ae(4,25)then d.hasRec=true;return b('Ğ“]Bëà*JwJUKZÌ=ÍFõKJ q~f[ùö.')end;if w then w.weeklyPay=t(4,A(w.weeklyPay*0.92));w.basePay=t(4,A((w.basePay or w.weeklyPay)*0.92))end;return b('úÚPØewóW@ZqXJ^ 8%.')end},
{{'÷MXHVGáG^LOã'},function(d)if ae(5,30)then return b('ßå=UAÚÎ:iÆSCÅS H *~ÄWç.')..' '..M(3)end;d.stress=C(100,(d.stress or 0)+10);return b('ûĞ IÊrtÛü,CMX^å=U.')end},
{{'Ğ£ÏVWÎKNö'},function(d)if a.Jobs.current then a.Jobs.quit()end;d.mood=C(100,(d.mood or 60)+5);return M(-6)end,{'şNdY ÁYVWÉÍŞJË.'}}}},
fo_search={t={'ú'},x={'Ğ¨HiIFßOEZEA Ñ„ïL {n}CdÛSFûĞ˜ÿæIÒTF÷jQÆCUÛHV GäDZÒü.'},
o={{{'úÖHğÁCÅ'},function(d)local bJ=(a.Street and a.Street.get and(a.Street.get().rep or 0)or 0)>=15 or(d.traits and d.traits.record and u(3)==1);for O,m in ipairs(a.Biz.firms)do bJ=bJ or m.illegal end
if bJ and u(100)<=55 then ay.openCase(r.S(a.hero)or 1,b('Ğ¥IÜUZIÒTS'),80,60,10);return b('ßJ G,PÄÁÉCépJFĞ‘QC.')end
d.mood=t(0,(d.mood or 60)-4);return b('ÀëNÎJğÁ,^Jî,ONË &Ô[^X.')..' '..M(-4)end},{{'s@H ]M*'},function(d)local k=aB(d,0.04,20);if aw(d,k)then return false end;d.cash=d.cash-k;local i=j();i.d=C(100,i.d+12);return b('Ğ]M^ÁAdÛKçPÈLA ')..a.dollars(k)..b('. ú :  +12.')end},
{{'Ğ£ÏÄëPT'},function(d)if u(100)<=a7.run(55)then d.energy=t(0,d.energy-15);return b('ìANÎJræPhFõÿCWJ ÕIÜVãdW.')end;ay.openCase(r.S(a.hero)or 1,b('øàÜUOJù'),30,10,7);return b('sPTCGÄQÁFĞ‘QC.')end}}},
fo_fine={t={'Ğœ Ñ„'},x={'ìBëJiJù,L {n} {+à*|+à*Y}AáG &^ÇÍUFıô*ùiäÉ+,^ {m}F{ú|ú+}ÔGô{e|r}.'},
o={{{'ÃYÏHLOYS[&H'},function(d,f)local z=a1(d,f.v or 10);return z..' '..M(-5)end},{{'÷ÙeL-XBëÓ['},function(d,f)if ae(4,15)then al(5);return b('÷CïetCÁLŞïUğÁFĞ£Jù ÊN ALf,OMA Õ.')..' '..M(6)end;return a1(d,(f.v or 10)*2)..b(' õ],CLNMé.')end}}},
fo_price={t={'şÍy^êÕ'},x={'ßEÏAÍSKYî@ÉçMw{n}FõÁ G äCÅ,îKÍyFĞ¢QCAiGLiQeAÄëCÊW.'},
o={{{'Ğ¢S@H ÿÁKÍy'},function(d)local m,i=ap(),j();local k=m and t(20,A((m.lastSales or 40)*2))or 20;if m then m.cash=m.cash-k end;if(m and m.cash or 0)>=0 then i.r=t(1,i.r-1);return b('Ğ­GCGW ')..a.dollars(k)..b('LòFßEÏÆÉNóJLpÖJr.')..' '..M(12)end;return b('ıuBØV^EÏğÁ ÿÁiöe.')end},
{{'şNóH ùfLòãR]'},function()local m=ap();if m then local Q=(m.cond or 5)>=7;m.deal={m=Q and 0.92 or 0.75,w=14};return Q and b('Ğ£JÆğ:İ[jfÍ^ 8%,Dh=w14.')or b('şWpÿT,OÕÊJiJ:İ[jfÍ^ÄQNH,Dh=w14.')end;return b('sÕÊJ×ÒJJrOEÎ.')end},
{{'À&ÏLOÒJHiJù'},function()local m=ap();if ae(5,15)then if m then m.deal={m=1.12,w=20}end;return b('Ğ¦fOJPFsÕÊJAÚÎJ,İ[ÉÍ^ 12%.')..' '..M(-18)end;if m then m.deal={m=0.8,w=12}end;return b('õuÉçJO ÇÈèOÕÊFÀE[jfÍ^BöÄuH.')..' '..M(5)end}}},
fo_master={t={'ÀGANØ'},x={'Ğ›jRNOW^CG Ñ„w{n}BYoA]FúLôQeLCÅ&AO.'},
o={{{'ÃYÏHd=ZÂ· {m}'},function(d,f)local k=f.v or 20;if aw(d,k)then return false end;d.cash=d.cash-k;return b('ĞœRN^Ò Ñ„FúØ=ËAÇ GZXÓÊJOS]&H.')end},
{{'úRÙLOóH ÇÕ'},function()local m=ap();if m then m.deal={m=0.85,w=8}end;local i=j();i.d=C(100,i.d+15);return b('õ   Á . Ğ—  ,   :  +15.')end}}},
fo_owner={t={'ø '},x={'õêGÇ ÕJFø ÓLÁAÚ=CGWL ÚE@QeCòp ÇÕFşAuPNhÆtYwÑG {n}.'},
o={{{'Ğ Ì*H *VGÆèIJr'},function(d)d.energy=t(0,d.energy-20);d.stress=C(100,(d.stress or 0)+12);local w=a.Jobs.current;if w then av.gainCraft(d,w.craftId or 3,4)end;return b('À&IHeÆÉWFĞ ïWÉEW,DN Gä.')..' '..M(-8)end},
{{'÷MXHğÁèğLiÏ'},function(d)if a.Jobs.current then a.Jobs.quit()end;al(4);d.mood=C(100,(d.mood or 60)+10);return b('ıGI WE@YCGFsGCY×Ì*HVÉiJLMHjG.')end},
{{'sEÙpHC*E'},function(d)if ae(5,15)then return b('şíBXFû÷or×Ì*Hü.')..' '..M(-22)end;local w=a.Jobs.current;if w then w.weeklyPay=t(4,A(w.weeklyPay*0.85));w.basePay=t(4,A((w.basePay or w.weeklyPay)*0.85))end;return b('ûĞ¯pFĞ‘íN GäüFĞ–W@ZfÍ^ 15%.')end}}},
fo_permit={t={'øZ@*QCIÈ'},x={'õiIçAdÛ yó^CGyVXêGÖCo {n}FøZ@*QPTCIÈFĞ•ÁÉ[öAñhÜPÜVPTpÖGCAË.'},
o={{{'ÃYÏH ûÌüz {m}'},function(d,f)local k=f.v or 15;if aw(d,k)then return false end;d.cash=d.cash-k;local i=j();i.d=C(100,i.d+16);return b('ıùö  . Ğ—     :  +16.')end},
{{'÷ÒHAê&Úq,OMÆè'},function(d)d.energy=t(0,d.energy-18);d.stress=C(100,(d.stress or 0)+8);return ae(2,35)and b('ß QKfAuèJVJdÉiJFĞ£ÌÿùdyYpAu.')or b('Ğ§ëDhöAANÎJdÛCBTŞÄ.')..' '..a1(d,aB(d,0.03,8))end},
{{'ßH óWACGJù'},function()if ae(4,10)then local i=j();i.r=t(1,i.r-1);return b('À&YİNMFúTŞÖJVCGAIí ÊNOUä.')..' '..M(14)end;return b('Ğ–WBëYJ G,^êSÉ óW@Jr.')..' '..M(6)end}}},
fo_vote={t={'÷NU^ÉÌI'},x={'ßCGZÚCAOqGOQ {g}F{n} GäLÁAjÑÖL×M@QÔEğÁVGOUPAuFsU {|+}jTS.'},
o={{{'À&+HğÁL×MXHCÅ'},function(d)if ae(5,28)then N.ext.votes(d,9);return b('Ğ§  ÿ. Ğ“ +9.')end;N.ext.votes(d,-5);return b('ÀWÿCYCJ~AUÛÊ=TFĞ“W -5.')end},
{{'sMXH ödÛ^ {v}'},function(d)local i=j();if i.d>=30 then i.d=i.d-30;i.r=t(1,i.r-1);N.ext.votes(d,14);return b('ı . Ğ“ +14.')..' '..M(15)end;N.ext.votes(d,-6);return b('sM@HPMXWrÆãS,LáGpQJFĞ“W -6.')end},
{{'Ğ“]&H G=~PÔEÒ'},{votes=3,energy=-8},{'÷ÕTVXGOK.'}}}},fo_audit={t={'Ğ ôOè@Uö'},x={'õAÍèÁT {n}COÑ„yLj[GFûĞ¯ *,OÅqHFsMoVZyóæUpİÔü.'},
o={{{'sMXHğÁtOhÜCqÈ'},function(d)local g=a.Mayor;if g and g.took>0 then g.susp=C(100,g.susp+22);return b('ú+CIUùCy+FĞ•Á ÕITONóJ^BEFsÚqUd=Í.')end;if aV.mayorCid>0 then aV.changeApproval(aV.mayorCid,6)end;return b('÷ . Ğ“ ,  Ñ :  +6.')..' '..M(-6)end},
{{'Ğ£SRÙPhLOMXHB'},function(d)if ae(5,25)then return b('ÀOIôeFıUOÚ.')..' '..M(-4)end;local g=a.Mayor;if g then g.susp=C(100,g.susp+10)end;return b('úhpJAİG~,C ùTC.')end}}},
fo_night={t={'Ğ¤+DZS&'},x={'ÀëW,K@CÑ*LÔWV~GÖÉi+JdL eàF{n}wûşTÆAÒJrFıÍÁOG,C+åYOS]&ü.'},
o={{{'ş'},function(d)local Q=u(100)<=P(18+(d.stats[1]+d.stats[2])*4+T(av.craftLevel(d,24)/3)-j().r*6,8,85);if Q then a.Street.name(4);d.health=t(8,d.health-6);return b('õGEióCIFÀNiÁCVEÛLpé+.')..' '..M(6)end;a.Body.hurt(d,({'ribs','arm','head'})[u(3)],b('øT×S].'));return b('Ğ“]&JDhSF')..a1(d,aB(d,0.12,10))end},
{{'Ğ‘'},function(d)if u(100)<=a7.run(58)then d.energy=t(0,d.energy-20);return b('ìdóJ *VGPÌ+J I@.')end;d.health=t(8,d.health-12);return b('ş+JijØF')..a1(d,aB(d,0.1,8))end},
{{'ú[HêÍÁLÉH'},function(d)return a1(d,aB(d,0.15,10))..' '..M(-12)end,{'÷HèWrtSFıAÄÁ {|+} {I|I@}.'}}}},
fo_burn={t={'ÃæE+'},x={'øöÔqWAÍtEF÷hBë[@JAÁILÆCÅqJAA YXFßiAÒJ {v}.'},
o={{{'Ğ˜MHtMXÊ=R@'},function(d)p.burn();d.energy=t(0,d.energy-15);if ae(4,12)then local i=j();i.d=C(100,i.d+40);return b('ı,      ù. ı +40.')end;return b('õÁ ùfTCJOóË.')end},
{{'úQÙ Ê ä'},function(d)p.burn();if a7.hit((a7.sneak(48)))then local i=j();i.r=t(1,i.r-1);return b('õGIîdYCQyBN]FõIONd=ÍAu.')..' '..M(22)end;ay.openCase(r.S(a.hero)or 1,b('À'),150,400,7);return b('õu [JC Ñ„+éFĞ‘QC.')..' '..M(10)end},
{{'Ğ§UHjå'},function(d)p.burn();al(5);return b('Ğ“ECÅqVMÉ *MQtÈFsÅíHèJKHÄWç.')end}}},fo_down={t={'ßCMï'},x={'ş,CMïMiAXYF{n}Cod LdğSVG^{|}F{Ğ•S|Ğ•Á}PÌIJC] äF{ú|ú+}Au {ôÒ|ôÒY}LDZ{NÎe|NÎYr}.'},
o={{{'÷H ÚLOÅz {m}'},function(d,f)local k=f.v or 20;if aw(d,k)then return false end;d.cash=d.cash-k;d.mood=C(100,(d.mood or 60)+8);return M(-45)end,{'şSjåJFsG {|+} {E|EY}wûÃã?ü ìLCéDZ+J.'}},
{{'ÀEÏjÅ'},function()return M(-6)end,{'Ğ—ÉğÁ-*ÈPØôJ^ñhÜCMï.'}},{{'Ğ uMXHPáGğÔE'},function()local i=j();i.r=t(1,i.r-1);al(-3);return M(25)end,{'÷ïJrPÓTFıG-GCÅq^AuL+ãVã×Í.'}}}},
fo_peace={t={'ş ö'},x={'{n}CGo^OECd~LdCoFû÷G=~ QFĞ¯iäÆOö,CÄS^åWrFìOUÊ?ü'},
o={{{'ûøOöFÃÓoü'},function(d,f)return p.peace(d)end},{{'ûsöğÁüLpÖHKN'},function(d)return M(40)end,{'Ğ‘ÕPØôJ^CfFú+İGYtAË.'}}}},
fo_kin={t={'şQğÁ qJ'},x={'{m}CQLKNop ÇÕÄSAEWS qÁMFĞ¤éJöÉi+J×ÍVã Á^@JF{n}Co^EÏL GäDZ{I|I[}.'},
o={{{'Ğ‘YSWÙPÌ'},function(d,f)local o=a.Family.kids[f.k or 0];if o then o.bond=C(100,(o.bond or 50)+25)end;return b('ßC@AuOJ ÚFı qH GRÔ]&JPAÎM.')..' '..p.peace(d,true)end},
{{'ûĞ¢=~ÆCDéü'},function(d,f)local o=a.Family.kids[f.k or 0];if o then o.bond=t(0,(o.bond or 50)-35)end;d.stress=C(100,(d.stress or 0)+12);return M(18)end,{'şNö WÎJ *VGiY Ñ„GIÑ„.'}}}},
fo_ally={t={'÷*ÖAIpÓo^Ä'},x={'{n}Co^AÍ ÕÜL ÇíQOSFsGC*oÄÕwûõAhÄG-GDTFĞ“]&Ê,OM AKü.'},
o={{{'sEÙOÅÿAKy'},function(d)local i=j();local aJ=ay.legalCase
if i.p=='law'and aJ then aJ.prisonDays=t(3,A(aJ.prisonDays*0.5));aJ.fine=A(aJ.fine*0.5);return b('şçCIUùLAÍSKYONJrF÷EL IÑ„A]ZfÍ.')end
local m=ap();if i.p=='trade'and m then m.deal={m=1.3,w=12};return b('õèYJOÕÊy:Kç+ùHDh=İ[ÉÍ^ qH.')end
if i.p=='power'then al(14);d.hasRec=true;return b('ú    . Ğ˜ +14,  ù.')end
local k=15*i.r+u(20);d.cash=d.cash+k;return b('ßCGyPØeêNw')..a.dollars(k)..'.'end},{{'øãSÆDT,BZå'},{mood=12,stress=-12},{'õé+JVMÆ+ôÒJKÇKÇíFĞ¥EÍZWAq.'}}}},
fo_end={t={'shUCÁ'},x={'÷G=~ QFĞœRVÛ,L {n} {&ÁP|&YP+}VMLÉFûş@ZX~àFúTL^OIŞÚÎHü.'},
o={{{'Ğ‘EÙPÇAA'},function(d)if ae(5,35)then return b('õGEğy×[eÄëjÎ.')..' '..p.peace(d)end;a.Body.hurt(d,'ribs',b('ĞœRA ÛÜ.'));return b('õGESğyMDZWFõu^JiE ÖÈ.')..' '..M(-20)end},
{{'÷'},function(d)local Q=u(100)<=P(30+(d.stats[3]+d.stats[6])*3,20,80)if Q then local i=j();a.Past.add(b('ĞœRA ÛÜFúITANÎePÄWç:ÉF')..i.n..'.',true);p.gone('shot');if u(100)<=45 then ay.openCase(r.S(a.hero)or 1,b('Ğ£'),300,90,14);return b('÷*WPf ÏÓFĞ ^dëğÁAÒFĞ‘QC.')end;return b('÷*WPf ÏÓFĞ¢ÛD~DãSÆCMX.')end
if u(100)<=35 then a.Body.die('duel',b('ĞœRA ÛÜFìRqdP,LÆA.'));return b('ìRqdP.')end
a.Body.hurt(d,'ribs',b('ìRq^jR.'));return b('úİÛÎJrjÅ YTSFõI[êàYr * ä,^jR.')..' '..M(-60)end},
{{'ìÏ^CQ:iAuğÁpT'},function(d)local i=j();if i.d>=50 then i.d=0;i.r=1;i.away=v()+1460;a.Past.add(b('÷*ÖAIC^ÄQZS[w')..i.n..'.',true);return b('ÀMdY GØF÷KÄQZS[.')end;return b('ÀMdY GMFßÆOïJr.')..' '..M(8)end}}},
fo_dead={must=true,t={'ø'},x={'{n}FĞ§Á+×MVÓE Ñ„GIÑ„V{m}FìİJK@LOJVGDZ+QVã×Ú@He.'},
o={{{'À&Ï^OÓEË'},function(d)al(5);d.stress=t(0,(d.stress or 0)-15);p.heir=nil;return b('õÚ@LKQCÅqJ^AuFsGOôÎJr^CM.')end},
{{'sYHATdO'},{mood=-4,stress=-8},{'õOJ,ŞêSP.'}},{{'úÖHdÕ'},function(d)d.mood=t(0,(d.mood or 60)-6);p.heir={p.e and p.e.n or'?',p.e and p.e.p or'law',v()+500+u(900)};return b('ÀWrBWÓFsP+éPØTôejWÚÄWçC G ZÑ„éJ,OGLiÁ.')end}}},
})function p.burn()local m=ap();if m then m.cond=t(1,m.cond-3);return end
local n=a.Items.ownedHome[r.S(a.hero)or 0];if n then n.cond=t(1,(n.cond or 8)-3)end
end
function p.gone(am)local i=p.e;if not i then return end;i.st=am;i.end_=v();p.next=v()+1500+u(1200)end
function p.peace(d,bQ)local i=p.e;if not i then return b('Ğœ.')end
i.h=0;p.gone(bQ and'kin'or'peace');p.ally=v()+200
aO.addContact(i.n,bQ and b('')or p.title(i),r.S(a.hero)or i.c,50)d.stress=t(0,(d.stress or 0)-20)a.Past.add((bQ and b('õIC* EÁw')or b('sé&JrOytSAIw'))..i.n..'.',true)
return b('õI[êàYrFĞ¢NiAu HtULñhU.')end
local function ar(o,f)local i=j();f=f or{};f.n,f.f,f.c=f.n or i.n,f.f==nil and i.f or f.f,r.S(a.hero);return N.push(o,f)end
local function bg(aM,bS)local k=aB(a.person,aM,bS);return{m=a.dollars(k),v=k}end
function p.meet()local _={'fo_till','fo_cards','fo_court'}if a.Jobs.current and(a.Jobs.current.weeksWorked or 0)>=6 then _[#_+1]='fo_post';_[#_+1]='fo_post'end
if ap()then _[#_+1]='fo_shop';_[#_+1]='fo_shop'end
if a.Family and a.Family.p and a.Family.p.st>=1 then _[#_+1]='fo_love'end
local k,m=by()if N.push(_[u(#_)],{n=k,f=m,c=r.S(a.hero)})then p.next=v()+260+u(200)end
end
function p.options()
local i,d,_=j(),a.person,{'fo_rumor'}local function Z(o,k)if o~=i.last then for O=1,k or 1 do _[#_+1]=o end end end
local w,m,ct=a.Jobs.current,ap(),a.Items.ownedHome[r.S(a.hero)or 0]if aV.mayorCid>0 then Z('fo_audit',3)end
if w and aV.mayorCid==0 then Z('fo_boss')end
if i.p=='law'then Z('fo_fine',2);if i.r>=2 then Z('fo_search',3)end
elseif i.p=='trade'then if m then if a.Biz.retail(m)then Z('fo_price',3)end;Z('fo_master',2)elseif w and i.r>=3 then Z('fo_owner',3)end
elseif i.p=='power'then if m or ct then Z('fo_permit',3)end
else Z('fo_night',3);if(m or ct)and i.h>=55 then Z('fo_burn',2)end end
return _
end
function p.act()local i,d=p.e,a.person
p.next=v()+280+u(220)-i.h
local br;for l,o in ipairs(a.Family and a.Family.kids or{})do if not i.kin and a.Family.kidAge(o)>=19 and not o.away then br=l end end
if br and u(3)==1 then i.kin=1;return ar('fo_kin',{m=a.Family.kids[br].n,k=br})end
if i.h<=18 then return ar('fo_peace')end
if i.r==4 and i.h>=60 and v()-i.b>=4000 and not i.fin then i.fin=1;i.used={};return ar('fo_end')end
if i.weak then i.weak=nil;return ar('fo_down',bg(0.08,12))end
local _,as={},i.used or{};i.used=as
for O,o in ipairs(p.options())do if(as[o]or 0)<3 then _[#_+1]=o end end
if not _[1]then i.used={};p.next=v()+700+u(400);return ar(i.h>=50 and'fo_end'or'fo_peace')end
local o=_[u(#_)]as[o]=(as[o]or 0)+1;i.last=o;bY(J(N.defs[o].t))
local B=(o=='fo_fine'or o=='fo_permit')and bg(0.03,8)or o=='fo_master'and bg(0.05,20)or nil
return ar(o,B)end
local function aU(d)local e=r.S(a.hero)if not d.alive or a.noEvents or not e or N.q[1]or(ay.prisonDays or 0)>0 or a.Trip and a.Trip.away()or a.Army and a.Army.f then return end
local i=p.e
if p.heir and v()>=p.heir[3]and not p.alive()then
local n=p.heir;p.heir=nil;local k,m=by(n[1]:match('%S+$'),false)ai({n=k,f=m},n[2],45,'blood',nil,2);p.e.by=a.year-26
ar('fo_news',{m=p.title()});return
end
if not i or i.st then
if i and(i.st=='peace'or i.st=='kin')and v()>=(p.ally or 0)and u(4)==1 then p.ally=v()+700+u(500);ar('fo_ally');return end
if v()>=p.next and av.age(d)>=18 and av.age(d)<68 then p.meet()end
return
end
if(i.away or 0)>v()or(i.quiet or 0)>v()then return end
local H=a.Mayor and a.Mayor.camp
if H and H.cid==e and i.p=='power'and i.voted~=H.day then i.voted=H.day;ar('fo_vote');return end
if i.news then i.news=nil;if ar('fo_news',{m=p.title()})then return end end
if v()>=p.next and r.C(a.hero)==(r.Cities()[i.c]or{}).country then p.act()end
end
local function dD()local i=p.e
if not i or i.st=='dead'or i.st=='shot'then return end
local f=p.age(i)if f>58 and u(100)<=(f-57)*1.3 then local dc=not i.st;p.gone('dead');a.Past.add(b('Ğ£NC*ÖAIw')..i.n..'.',true);if dc then ar('fo_dead',{m=p.title(i)})end;return end
if i.st or(i.away or 0)>v()then return end
if i.r<4 and u(100)<=30 then i.r=i.r+1;if i.r>(i.top or 1)then i.top=i.r;i.news=1 end;a.log(b('õ'),i.n..b(':  ')..p.title(i)..'.');bY(b('ø@tTHw')..p.title(i))
elseif u(100)<=12 then i.weak=1;i.r=t(1,i.r-1)end
i.h=t(0,i.h-1)end
local dj=ay.mercy
function ay.mercy(aJ)local k,a5=dj(aJ);local i=p.e
if i and i.p=='law'and i.r>=3 and i.st~='dead'and i.st~='shot'and(r.Cities()[i.c]or{}).country==aJ.country then k=i.st and k+12 or(i.away or 0)<=v()and A(k*0.6)or k end
return k,a5
end
local function ag()return t(12,A(a.person.cash*0.02))*j().r end
p.DO={{{'s@H^×S]'},function(i)return P(38+a.person.stats[5]*5-T(i.h/2),5,90)end,nil,function(d,i,Q)return Q and b('Ğ“]&JtpÖÏFø×DZ&ÎJ.')..' '..M(-16)or b('ÀNKeHjÎ W ÓE.')..' '..M(5)end},
{{'÷IHêEÛ'},function()return P(40+a.person.stats[4]*5,20,92)end,ag,function(d,i,Q)local k=Q and 18+u(14)or 4;i.d=C(100,i.d+k);return(Q and b('ßÁeÄWçCBHöLCÁTæUS.')or b('úUCQU.'))..b(' ı +')..k..'.'end},
{{'ú[HêEÛA íQ'},function()return 100 end,nil,function(d,i)i.d=i.d-40;i.r=t(1,i.r-1);al(4);return b('õrÔEÄ*ğFõIONtTH.')..' '..M(14)end,40},
{{'sMXHêEÛLOqÌ@H ÏË'},function(i)return P(50+i.d/3,20,90)end,nil,function(d,i,Q)if Q then i.quiet=v()+730;return b('ş@Ô[AuDZEÎ.')end;i.d=i.d-20;return b('ÀÕÉ@JL Ç.')..' '..M(10)end,40},
{{'Àë[HBÕİÕEÇ'},function(i)return P(30+T(i.d/2),20,85)end,nil,function(d,i,Q)i.d=0;if Q then i.away=v()+1095;i.r=t(1,i.r-2);a.Past.add(b('õIPÁ^ &Ô[w')..i.n..'.',true);return b('Ğ¢&Ô[ öFìQ y.')..' '..M(20)end;return b('ÀMONYrjKCGYé.')..' '..M(15)end,80},
{{'ßH JíT'},function(i)return P((a7.sneak(52))-i.r*4,10,85)end,ag,function(d,i,Q)if Q then i.r=t(1,i.r-1);return b('õo&ËVL q*ùFĞ§UHdtS.')..' '..M(20)end;ay.openCase(r.S(a.hero)or 1,b('Ğ£ELÉÅíÊ=R]'),80,60,7);return b('Ğ¥JíË^@JA Ñ„éJö×ÍVãLCEJFĞ‘QC.')..' '..M(12)end},
}function p.ready()return p.alive()and v()-(j().did or-99)>=28 end
function p.doit(l)local q,i,d=p.DO[l],p.e,a.person
if not p.alive()or not p.ready()or(i.away or 0)>v()or i.d<(q[5]or 0)then return false end
if not r.S(a.hero)then a.err=b('Ğ­GKYQeAÔEÒ.');return false end
local k=q[3]and q[3]()or 0
if aw(d,k)or not a.Week.spend(120)then return false end
return y.tx(function()d.cash=d.cash-k;i.did=v()local z=q[4](d,i,u(100)<=q[2](i));a.log(b('õ'),J(q[1])..'. '..z);bY(J(q[1]));p.say=z
return true
end)end
local function a2(i)return i.st=='dead'and b(' ')or i.st=='shot'and b('Øe^jR')or i.st=='kin'and b(' ')or i.st and b('ÊNKÇ')
or(i.away or 0)>v()and b(' ö')or(i.quiet or 0)>v()and b('')or i.h>=75 and b('Ü+ôo')or i.h>=45 and b('ÜİR')or i.h>=20 and b('')or b(' ')end
local function aC()local i=p.e;if not i then a.screen='deals';return end
a.header(b('õ'),a2(i))a.card(8,68,116,124);a.Face.who(13,74,1.06,{name=i.n,cid=i.c,fem=i.f,age=p.age(i)})a.bold(136,74,i.n,330,22);a.wrapAt(c0(p.title(i))..', '..p.age(i)..b(' .'),136,102,330,21,2)
a.text(136,148,b('õ ')..i.h..'/100',160,18);a.text(300,148,b('ı ')..i.d..'/100',168,18)a.box(136,172,150,12);a.ink(136,172,T(i.h*1.5),12);a.box(300,172,150,12);a.ink(300,172,T(i.d*1.5),12)local s=a.wrap(N.say(cf[i.why]or cf.blood,{f=i.f,n=i.n}),202,444,22,2)+4
if p.say then s=a.wrap(p.say,s,444,22,4)+6
else for o=#i.hist,t(1,#i.hist-2),-1 do a.bold(16,s,tostring(i.hist[o][1]),56,17);a.text(78,s,i.hist[o][2],384,17);s=s+23 end end
if i.st then a.bottom(a.go('deals'));return end
s=t(s+6,330)if(i.away or 0)>v()then a.wrap(b('õIp qÁ~FõNÁe ')..(a.year+T((i.away-v())/365))..b('Ô[LJÄHOä.'),s,444,24);a.bottom(a.go('deals'));return end
if not p.ready()then a.text(16,s,b('÷höÿ ÓÄëKÜw').. 28-v()+i.did,448,18);a.bottom(function()p.say=nil;a.screen='deals'end);return end
a.text(16,s,b('õ Ó,P×AÄQqDhJ:'),448,18);s=s+26
for l,q in ipairs(p.DO)do
local cw=i.d<(q[5]or 0)local z=cw and b('ÎTêEÛ* ')..q[5]or(q[3]and a.dollars(q[3]())..' Â· 'or'')..(q[2](i)<100 and b(' ')..A(q[2](i))..'%'or b(''))if cw then a.card(8,s,464,48)else a.btn(8,s,464,48,'',function()p.doit(l)end)end
a.bold(18,s+4,J(q[1]),444,18);a.text(18,s+25,z,444,16);s=s+53
end
a.bottom(function()p.say=nil;a.screen='deals'end)end
y.reg('foe',{reset=function()p.e,p.next,p.heir,p.ally,p.say=nil,90+u(160),nil,nil,nil end,week_end=aU,year_end=dD,extra=function()return{e=p.e,n=p.next,h=p.heir,a=p.ally}end,
setExtra=function(B)p.e,p.next,p.heir,p.ally,p.say=B.e,B.n or v()+120,B.h,B.a,nil;if p.e then p.e.hist=p.e.hist or{}end end,deal_cards=function(ak)local i=p.e;if i then ak[#ak+1]={b('õ: ')..i.n..' Â· '..a2(i),function()p.say=nil;a.screen='foe'end}end end,
screens={foe=aC},})
end
