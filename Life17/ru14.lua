local s=L17
do
local a=s.V
local V,I,C,A,R=s.math.fl,s.math.min,s.math.max,s.math.round,s.math.clamp
local b=a.L
local p,aW,U=a.World,a.Hero,a.Scene
local D=U.dice
local function H(J)return b(J[1],J[2])end
local bb={{'Ğ£ VABNùABd~G.'},
{'ĞœÁ jLSŞ:éÇO GOù YX@BÑŠ+É.'},{'Ğ‘YÛrZBÇO~iOBXFAOìU.'},
{'şhI&öhNCÓ=CÁ X.'},{'ĞœyOé=WEJ dóCLïVDB÷yù.'},{'Ğ­Ñ„PA~URFó]Ï*PÜEJUŞ.'},
{'÷NùCÇUBYXSŞédÈ.'},{'öQfäõKLÁKåT.'},{'Ğ£ JÑ„ADyECÉ L[WFWEqPT*ô.'},
{'öGfYõKÓùAõ^BLKÖfX.'},{'ĞœêCÒİREjNQëAÊFZfjIz Kz.'},
{'şNt&Ğ—CyFó]ÁéY^Ğ“M.'},{'÷à~WGTR&tîoB@IhCá*ØF1896 X.'},
{'úÑ„ê^OïSÔäCòBùW.'},{'ıQA@AÓCwLÁq&Ğ›ÌFó]wLDGCJfĞ¥.'},
{'÷BL@ÄILCpM*1826 X Æt1823-d.'},{'ıNÌõ qÖPB&LìJFó]iİMå.'},
{'ÀNÒ^UÑ„ Lä@BtĞ›+jt1868 XHúÛ Ò]BMŞ.'},{'úQBMùtWMfLBjiÓæKPÍê.'},
{'Ğ¨PIàÔİBWEñKJéôå.'},{'ú×ÖÊEuO JGRÍKiBZ.'},{'Ğ“áRXALG^pNpÔDÇCyXVHÚóFLKE L.'},
{'Ğœuu-fuKEYùËáñéh.'},{'Ğ‘BÆõKuqÊT.'},{'Ğ§PwIÒCGFóRóG.'},
{'Ğ¨QÉ RÏ×yFó]QÏRRÏ^öPhV.'},{'ö ĞDJÓB~XYRPA[hÌõ Jùõ ÆtDJñtÑHĞ­qîÓ.'},
{'ÀpT~~YMAÇOëÿÁREÇ~LDGê.'},{'ıBÆXKEjCUBO.'},{'Ğ£ SBŞBFC&.'},
{'Ğ—yiEÅItÏWRXF×+Ëç+GFó]×îS.'},{'Ğ‘àqÏ×ÊËLLÊF×ÇWRôçYùËJ.'},
{'ıSfLõFBÍBEÇ=]hõŞFTwX.'},{'Ğ¢XìòeÔBêZFBiİ^WÏ.'},{'ö ĞÙCÅIX JVçùU:RRXCVçPp.'},
{'Ğ›Où ÏÔpNËOC+CÎÑ„Y.'},{'Ú-ÓBûpQü Bûyü Èe-èDhOê*Ko.'},{'÷QÛCX:éGVRjÛfÊM.'},
{'ĞœJBÅI&ô QNTFGCĞÙ.'},{'Ğ£ NÁfNÅqÏ×pIÕCÏG.'},{'Ğ ÒCÑ„ÊçèßëN.'},
{'ÀNÒéCGàÛYÄMAhÿ&tĞ¯LOBŞqÔYp.'},{'Ğ›&MUëKĞ—BLB&UCUAtX.'},
{'Ø K[LYO~@=Fó]TT.'},}local cu={{1826,'Ğ’Ğ¾ Ğ¤Ñ€Ğ°Ğ½Ñ†Ğ¸Ğ¸ ÑĞ´ĞµĞ»Ğ°Ğ»Ğ¸ Ğ¿ĞµÑ€Ğ²Ñ‹Ğ¹ ÑĞ½Ğ¸Ğ¼Ğ¾Ğº ÑĞ²ĞµÑ‚Ğ¾Ğ¼. Ğ’Ñ‹Ğ´ĞµÑ€Ğ¶ĞºĞ° Ğ½ĞµÑĞºĞ¾Ğ»ÑŒĞºĞ¾ Ñ‡Ğ°ÑĞ¾Ğ².','In France the first photograph was made. The exposure took hours.'},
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
}local Q={n=0}local f={}a.Facts=f
local function cU()local Z,aO,aU,ad={},nil,nil,0
for n,r in ipairs(p.Cities())do if not r.ghost then Z[#Z+1]=n;ad=ad+r.pop;if not aO or r.pop>p.Cities()[aO].pop then aO=n end;if not aU or r.pop<p.Cities()[aU].pop then aU=n end end end
local function bA(n)return p.title(p.Cities()[n])end
local c=D(6)if c==1 then return b('÷ÏCyCÅE&T*')..bA(aO)..', '..a.num(p.Cities()[aO].pop)..b(' .')end
if c==2 then return bA(aU)..b('*ÍIKôç')..a.num(p.Cities()[aU].pop)..b(' PFBCYõF~ÑÃÖT.')end
if c==3 then local l=p.country(a.hero);local G=0;for M,n in ipairs(l.ids)do if a.Prison.has(n)then G=G+1 end end;return b('Ğ¢õÇRR^DJ=*')..G..b('HúDMÉCdèAiJõKğÁÉ Õ.')end
if c==4 then return b('öEÁ]ÑZ]CK')..a.num(ad)..b(' PHöfXÛ O.')end
local g=Z[D(#Z)];local r=p.Cities()[g]if c==5 and r.now>0 then return bA(g)..b(' ÊSŞRKó*')..a.lower(p.product(r,1))..'.'end
local l=0;for M in pairs(a.Doom.hits())do l=l+1 end
return l>0 and b('Ğ“G+Fò yõ uq&e^ß*')..l..'.'or b('÷ÙoBd[ß*CïÉCíUfKtUF×&uõÿ^h.')
end
function f.take()Q.n=Q.n%#bb+1;return Q.n%4==0 and cU()or H(bb[(Q.n*17+(a.seed or 1))%#bb+1])end
function f.line()local K=V((a.elapsed or 0)/7);if Q.w~=K or not Q.s then Q.w,Q.s=K,f.take()end;return Q.s end
local h={{{'À'},{'øÜYWù &TCYÔDJV*û{n}ü Ğ˜ iSFLï@BBÒ.'},true,
{{'ãTË[Á'},{mood=8,fame=1},{'úÛpÄM &àU.'}},{{'ÚLæ&$2'},{cash=-2,mood=4},{'ÚBtÓiåHúÛ J.'}}},
{{'Ğ§ '},{'Ğ£GRRBtí^HöóG]LÓ*jeHö zCpÄT*ûöNOFÛíÒü.'},nil,
{{'ö'},{mood=8,fame=2},{'Ğ¥ìïÌAeRHúÛZCíÒ.'}},{{'ú'},{mood=2,stress=3},{'úÛJİeUŞFWAU.'}}},
{{'Ğ¦wÆM'},{'ÀEÊV^ÓùCÆPBÈYHúÛäV@ëqÈV^BîFLìjÒ=Bå.'},nil,
{{'ıæRZzõ s$1'},{cash=-1,mood=12},{'úÛLÈ@ ÖKe]&HÀELO.'}},{{'Ğ˜BEÎ'},{stress=-2},{'÷ÈÛÁ EÎéqCîGÌ.'}}},
{{'Ğ‘'},{'ö TYCTFtCTÙ:R dèFÅFLÄIûÍIEGü.'},nil,{{'øBÑÃÅ'},{mood=12,energy=-10,stress=-8},{'÷TTF &ÇåFOWdHĞ‘EG.'}},{{'ıËL ÅW'},function(j)if D(3)==1 then j.cash=j.cash+22;return b('Ğ–ÅìB$22HĞ˜ ÿÁ X&TÙ.')end;j.energy=C(0,j.energy-14);return b('Ğ§NBiPBreO.')end}},
{{'ıK&L'},{'ıKÁ &eCÄEBjXSHÚDN d[S*ûúÛñzUHĞ—YSFjYEiJßü.'},nil,
{{'ÚïæW'},{mood=7,stress=-6},{'Ğ§NÜ =ÎõRfBJFÃjiJ@.'}},{{'úJæPJqs$2'},{cash=-2,mood=3},{'ıKÁ &PJÑ„ä.'}}},
{{'Ğ›'},{'øAÈÿBzKJHĞ“ÊÉ^í*[^HöZG^í*AŞ.'},nil,{{'Ğ‘@ÔA$2'},function(j)if j.cash<2 then a.err=b('ø $2.');return false end;j.cash=j.cash-2;local O=D(10);if O==1 then j.cash=j.cash+45;return b('öRJBhF$45HĞ“BLiPBrÖóO.')elseif O<5 then j.rations=(j.rations or 0)+3;return b('Ğ“HúÛDM Ç~ÖuBB+]İO.')end;return b('ÀîHĞ“ILÌ.')end},{{'ÀGDEiU'},{mood=5},{'öZG^íRJ PFWZİ^ğCÒJ òÒ.'}}},
{{'øV^YDGÿ'},{'ö AáAVBZ-ÃYDJeÔGItî]+CYÆHúÛBZKCFBT^J Iï=.'},nil,
{{'ÀXBwÌ'},{mood=10,energy=-6},{'Ğ¢]OWdF×ÊAÿÁ M.'}},{{'÷ËBÌ'},{energy=12,stress=-10},{'Ğ£GRfÆÌÄItZMVD.'}}},
{{'Ğ§f&='},{'Ğ‘hÉCáfÆ@BoYùQHĞ“è Ç@ SËÑZKárLÕW.'},nil,{{'ÀiJæç&ñ'},{energy=15},{'Ğ›^árAÍù.'}},{{'ÀiJæç&Æå'},{mood=12,stress=-6},{'öCBB+GMÄHØAÎõKFÃjÈ.'}}},
{{'Ğ¤Ñ„'},{'Ğ¤ZJÑ„ ÆKLîßI+]rğ^ôÁ*~GVçÁÙ.'},nil,{{'ö'},{mood=9,fame=1},{'ıZqíMHøAÖG*ûFTUŞFÀÁü.'}},{{'ú'},{stress=-1},{'öÅEerLä@BDHúRP Cô.'}}},
{{'şÑI&Q'},{'÷ÙoRE[CÁKñòOìRÍÉHşìîSFX PF&ÊC=+.'},nil,
{{'÷ÅIJ'},function(j)if D(12)<=j.stats[4]then j.mood=R((j.mood or 60)+12,0,100);return b('öRJÓFjGÌtÊõH÷ÙowLM zåR]Bù.')end;j.mood=R((j.mood or 60)+5,0,100);return b('ĞœQHûÀoXSChõFhùfUßü.')end},{{'ÚWæù'},{mood=6},{'÷ÙowpSM ÑÃAX.'}}},
{{'Ğ§XÛ&[M'},{'ø@ÿRz@R]óXÛBMHöÌBñGwÒ òQ.'},nil,{{'ú=DBtDy YX'},{mood=5,fame=2},{'Ğ¢]ğCU^X KñGwJÒ.'}},{{'ÀèË&İ'},{cash=11,stress=2},{'Ğ˜ å@ XVzê^BjZdMŞ.'}}},
{{'÷=É^P'},{'øõRE[C@B=dìR^HĞ¨ì&eHĞ˜ òI.'},'winter',{{'Ú+GQŞ'},{mood=10},{'ıRÍjÛLÎF×NMŞ.'}},{{'ÚhßëT'},{mood=6,health=1},{'Ğ•çì.'}}},
{{'Ğ—'},{'ĞDF=EUŞHøAİCğCKñuFBOÃjd[oKFÃpM.'},'august',{{'ØË='},function(j)local l=D(12);j.cash=j.cash+l;return b('Ğ£GéäG]MÃYÈI')..a.dollars(l)..'.'end},{{'ØËLW'},{stress=-20,mood=8},{'÷ÈIJqBEJ.'}}},
}for n,o in ipairs(h)do U.add({['fc_'..n]={thing=true,t=o[1],x=o[2],o={o[4],o[5]}}})end
local function aV(j)if not j.alive then return end
if a.noEvents or U.q[1]or not p.S(a.hero)or a.jailed and a.jailed()or(a.elapsed or 0)<(Q.next or 20)or a.Trip and a.Trip.away()then return end
Q.next=(a.elapsed or 0)+28+D(30)Q.seen=Q.seen or{}for M=1,8 do
local n=D(#h);local K=h[n][3];local z=a.current()if not Q.seen[n]and(K~='winter'or(z==12 or z<=2)and a.heat(a.hero)<=2)and(K~='august'or z==8)then
local l=0;Q.seen[n]=true;for M in pairs(Q.seen)do l=l+1 end;if l>=#h-2 then Q.seen={[n]=true}end
U.push('fc_'..n,{n=K==true and f.take()or nil});return
end
end
end
local function cA()if Q.y==a.year then return end
if not Q.y then Q.y=a.year;return end
if a.current()<3 then return end
Q.y=a.year
for M,q in ipairs(cu)do if q[1]==a.year then a.log(b('Ğœ'),b(q[2],q[3]));if a.Events then a.Events.news=b(q[2],q[3])end end end
end
s.reg('facts',{reset=function()Q={n=0}end,week_end=aV,day_step=cA,extra=function()return Q end,setExtra=function(u)Q=u or{};Q.n=Q.n or 0 end})
end
do
local a=s.V
local V,I,C,A,R=s.math.fl,s.math.min,s.math.max,s.math.round,s.math.clamp
local b,W=a.L,a.roll
local p,aa,aW,U,ao=a.World,a.Civic,a.Hero,a.Scene,a.Week
local D=U.dice
local function H(J)return b(J[1],J[2])end
local function B()return a.elapsed or 0 end
local h
local function ax()return{own={},ipo={}}end
h=ax()local f={}a.Stock=f
function f.get()return h end
local ci={{'Ğ—'},{'À'},{'Ğ¢'},{'Ğ‘ Ğ›'},{'÷'},{'Ğ¤'},{'ú'},{'ø'},{'Ğ“'},{'Ğœ'},{'Ğ'},{'Ğ '}}
local bR={{''},{''},{''},{'Ñ„'},{''},{''},{''},{''}}local function bW(l)return'$'..V(l/100)..'.'..string.format('%02d',l%100)end
function f.name(g)
if g.k=='co'then return'Â«'..H(ci[g.b])..'Â»'end
if g.k=='fx'then return H(bR[(g.c-1)%#bR+1])..' Â· '..p.title(p.Countries()[g.c])end
return g.k=='bond'and b('Ğ“ÕDhÉ^pÁ')or g.k=='fund'and b('Ğ¤RôçİT')or b('Ğ¦Ñ„Ge~ÏU')
end
local function bT(g)if g.k=='co'then return p.product(p.Cities()[g.c],g.u)..', '..p.title(p.Cities()[g.c])end
return g.k=='fx'and b('õ')or g.k=='bond'and b('4%éXFù&LBjXS')or g.k=='fund'and b('L=VqKT+çpX')or b('NSë&ÅV]È')
end
local function bn()if not h.a then
h.a={{k='bond',p=2500,v=2500,h={2500}}}local ce,l={},#p.Cities()for c=1,l do local G=(W(c,901,l)+c*7)%l+1;local r=p.Cities()[G]if#h.a<11 and not ce[G]and not r.ghost and r.items and r.items[1]then
ce[G]=true;local J=800+W(G,902,40)*100
h.a[#h.a+1]={k='co',c=G,u=1,b=#h.a,p=A(J*(70+W(G,903,70))/100),v=J,h={}}end end
if#h.a>4 then h.a[4].x=B()+250+D(300)end
end
local function br(n)for M,g in ipairs(h.a)do if g.k==n then return true end end end
local function af(n,G,J)h.a[#h.a+1]={k=n,c=G,p=J,v=J,h={}}end
if a.year>=1971 and not br('fx')then for G=1,I(6,#p.Countries())do af('fx',G,40+W(G,905,30)*12)end end
if a.year>=1976 and not br('fund')then af('fund',nil,5000)end
if a.year>=2010 and not br('coin')then af('coin',nil,900)end
end
function f.fee()local r=p.city(a.hero)
if a.year>=1998 then return 3 elseif r and not r.ghost and r.class>=3 then return 10 elseif a.year>=1905 and r and not r.ghost then return 25 end end
local cn={{'L@ pT KÑ„i'},{'Y VÌõ h'},{'ÒD@ VåFÁ Jå@BEÖu'},{'JQ@ër+'}}
local ch={{'L &Ê'},{'ÇZ M Bjä@ Ç'},{'õRNÌBùPW'},{'JCäV@Bäê'}}
local function c2(j)bn()local bY=D(420)==1
local L,aE=0,0
for M,g in ipairs(h.a)do
local av=g.p
if g.k=='co'then
local r=p.Cities()[g.c];local aP=aa.econState(r).id
g.v=C(60,A(g.v*(10000+({boom=g.v<20000 and 14 or 4,stable=6,stagnant=-3,decline=-25})[aP]+D(131)-66)/10000))
if a.Doom and a.Doom.hits()[g.c]and B()-a.Doom.hits()[g.c].d<7 then g.v=A(g.v*0.5);g.p=A(g.p*0.6)end
if D(60)==1 then local bJ=D(2)==1;g.v=A(g.v*(bJ and 1.2 or 0.8));g.p=A(g.p*(bJ and 1.1 or 0.88));h.news={d=B(),s=f.name(g)..': '..H((bJ and cn or ch)[D(4)])}end
if g.x then g.p=A(g.p*1.008)+1
if B()>g.x then g.p,g.v,g.x,g.dead=4,60,nil,true;h.news={d=B(),s=f.name(g)..b('*pXAjÿÅ[MHĞ‘B[GABÒÍT.')}end
else g.p=g.p+A((g.v-g.p)*0.05)end
g.p=C(4,A(g.p*(970+D(59))/1000));L=L+g.p;aE=aE+1
elseif g.k=='fx'then g.v=R(A(g.v*(995+D(9))/1000),10,4000);if D(220)==1 then g.v=A(g.v*0.6);h.news={d=B(),s=f.name(g)..b('*årÖz@BTFtßOùRóG.')}end;g.p=C(5,g.p+A((g.v-g.p)*0.3)+D(5)-3)
elseif g.k=='coin'then g.p=R(A(g.p*(860+D(287))/1000),20,900000)end
if bY and g.k~='bond'and g.k~='fx'then g.p=C(4,A(g.p*0.62))end
g.h[#g.h+1]=av;if#g.h>24 then table.remove(g.h,1)end
end
for M,g in ipairs(h.a)do if g.k=='fund'and aE>0 then local z=L/aE;if h.mean then g.p=C(50,A(g.p*R(z/h.mean,0.5,1.5)))end end end
h.mean=aE>0 and A(L/aE)or nil
if bY then h.news={d=B(),s=b('úM &HĞœNfSõFWEîKTJÕ.')}end
if h.news and h.news.d==B()and next(h.own)then a.log(b('Ğ‘'),h.news.s)end
h.q=(h.q or 0)+1
if h.q>=13 then h.q=0;local S=0
for i,e in pairs(h.own)do local g=h.a[i];if g and e.n>0 then if g.k=='bond'then S=S+e.n*25 elseif g.k=='co'and not g.dead and not g.x then S=S+e.n*g.v*0.009 elseif g.k=='fund'then S=S+e.n*g.p*0.007 end end end
S=A(S/100);if S>0 then j.cash=j.cash+S;a.log(b('Ğ‘'),b('şhfBÆùh*')..a.dollars(S)..'.')end
end
end
function f.buy(i,cS)local g,j,ar=h.a[i],a.person,f.fee()if not ar then a.err=b('úõAEàNAj+DQŞ.');return false end
local cb=g.p*(1+ar/1000)local e=h.own[i]or{n=0,b=0}local l=I(V(I(cS,j.cash)*100/cb),V(800000/g.p)-e.n)
if l<1 then a.err=b('øCQÔÕC&XÌF@BDyEe]jÆÕ.');return false end
return s.tx(function()local G=I(j.cash,math.ceil(l*cb/100));j.cash=j.cash-G;e.n=e.n+l;e.b=e.b+G;h.own[i]=e
a.err=b('ı: ')..l..b(' .  ')..a.dollars(G)..'.';aW.gainCraft(j,11,D(4)==1 and 1 or 0);return true
end)end
function f.sell(i,ca)local g,j,e,ar=h.a[i],a.person,h.own[i],f.fee()if not ar or not e or e.n<1 then a.err=b('ÀèËôárP.');return false end
return s.tx(function()local l=ca and C(1,V(e.n*ca))or e.n;local S=V(l*g.p*(1-ar/1000)/100);local bi=A(e.b*l/e.n)j.cash=j.cash+S;e.n=e.n-l;e.b=e.b-bi;if e.n<1 then h.own[i]=nil end
a.err=b('ÀGÕ×A')..a.dollars(S)..(S>=bi and b('FíI')or b(',  '))..a.dollars(math.abs(S-bi))..'.';return true
end)end
function f.look(i)local g,j=h.a[i],a.person
if p.S(a.hero)~=g.c then a.err=b('ØXédèC')..p.title(p.Cities()[g.c])..'.';return false end
if not ao.spend(120)then return false end
return s.tx(function()g.s=B();g.r=g.x and 0 or A(g.v*100/g.p);j.energy=C(0,j.energy-8);return true end)
end
function f.seen(g)if not g.s or B()-g.s>120 then return b('ĞùBtUCXVFApX zdH÷ÑŠÜSCBLiSC.')end
if g.r==0 then return b('öRÎ*C[GÙFÒÍTFAOBDIBîGH÷ÙBYoñef&pÇ.')end
return g.r>=115 and b('öRÎ*BhFNuIzWFtDy[^õŞHĞùBîKCpX.')or g.r<=87 and b('öRÎ*LÈ&ùtL pWFÇZ rVÒ]ZÏ@HĞùBòù=É.')
or b('öRÎ*ÖÉ^pXFÖÉ^HĞ¦&ÅY.')end
function f.expose(i)local g,j=h.a[i],a.person
if not(g.x and g.s and B()-g.s<=120)then return false end
return s.tx(function()g.p,g.v,g.x,g.dead=4,60,nil,true;j.cash=j.cash+60;a.Politics.addFame(p.S(a.hero)or g.c,10);a.err=b('Ğ“   Ñ„Ñ„ . ö $60   +10.');if a.Past then a.Past.add(b('öfJÖÊ@BpXFWZGçjÈ*')..f.name(g)..'.')end;return true end)
end
function f.worth(m)return C(0,a.Biz.liquidationValue(m))+C(0,A((h.avg and h.avg[m.id]or m.lastProfit or 0)*45))end
function f.issue(m,ba)local K=f.worth(m)if m.illegal then a.err=b('ÀXLÉ^ù &qjN.');return false end
if K<800 then a.err=b('Ğ‘ANÁKÎEK$800HöC=K&')..a.dollars(K)..'.';return false end
local c=h.ipo[m.id]or{s=0,m=60}if c.s+ba>80 then a.err=b('Ğ‘yC80% ÆËP.');return false end
return s.tx(function()local S=A(K*ba/100*0.92);a.person.cash=a.person.cash+S;c.s=c.s+ba;h.ipo[m.id]=c
a.err=b('öwJÁŞHö]')..a.dollars(S)..'.'a.log(b('Ğ‘'),m.name..b('*ÆÕ×ù^')..c.s..'%.');if a.Past and c.s==ba then a.Past.add(m.name..b('RE&.'),true)end;return true
end)end
function f.buyback(m)local c,j=h.ipo[m.id],a.person;local G=A(f.worth(m)*c.s/100*1.1)if j.cash<G then a.err=b('ø ')..a.dollars(G)..'.';return false end
return s.tx(function()j.cash=j.cash-G;h.ipo[m.id]=nil;return true end)end
local c1=a.Biz.closeAndSellFirm
function a.Biz.closeAndSellFirm(b5)local m=a.Biz.firms[b5];local c=m and h.ipo[m.id];local K=c and a.Biz.liquidationValue(m)local ac,S=c1(b5)if ac and c then a.person.cash=C(0,a.person.cash-A(K*c.s/100));h.ipo[m.id]=nil end
return ac,S
end
local function cL(j,ab)h.avg=h.avg or{}for n=#a.Biz.firms,1,-1 do local m=a.Biz.firms[n]h.avg[m.id]=A((h.avg[m.id]or m.lastProfit or 0)*0.85+(m.lastProfit or 0)*0.15)local c=h.ipo[m.id]if c then
local b_=A(C(0,m.lastProfit or 0)*c.s/100);local g=I(b_,C(0,m.cash));m.cash=m.cash-g;j.cash=C(0,j.cash-(b_-g))
c.m=R(c.m+((m.lastProfit or 0)>0 and 1 or-3),0,100)if c.s>50 and c.m<15 then
local w=m.name..b('*ùNfBerrLäHöRQ@Beq+õ.');a.Biz.closeAndSellFirm(n);a.log(b('Ğ‘'),w);if ab then ab.stopReason=w end
elseif not a.noEvents and not U.q[1]and D(40)==1 and p.S(a.hero)then U.push('sx_meet',{f=m.id,n=m.name})end
end
end
end
local function bz(g,l)local c=h.ipo[g.f];if c then c.m=R(c.m+l,0,100)end end
U.add({sx_meet={t={'÷ÖJOCù=G'},x={'{n}H÷GwPFqT+çEßIù^BEÍßI[ÆñHÀNÒ*Lóq&ÖJOB=KNG+.'},o={
{{'ÀXËNèfs$10'},function(j,g)if j.cash<10 then a.err=b('ø $10.');return false end;j.cash=j.cash-10;bz(g,12);return b('úDMÉC[ÆfBuVÊV.')end},
{{'ÚTËÅÉ^iÁ'},function(j,g)bz(g,D(2)==1 and 10 or-4);j.stress=I(100,j.stress+4);return b('Ğ¦Ñ„fSMBHú&äzìYAq&ùh.')end},
{{'ÚÖÿËyiCdİ'},function(j,g)bz(g,16);j.stress=I(100,j.stress+10);return b('ĞXGMBîHĞ¢òIe]YE-ÃßIdİ.')end}}},
sx_tip={t={'Ğ¨ÁLKqT'},x={'ĞœN YÈUŞ*û{n}HøCJeCiåÕHĞ¢yEpACYõü.'},o={{{'ıæ&$30'},function(j,g)bn();local c=h.a[g.i or 2];if j.cash<30 then a.err=b('ø $30.');return false end;if D(100)<=45 then c.p=A(c.p*1.25)else c.p=A(c.p*0.8)end;j.cash=j.cash-30;local e=h.own[g.i or 2]or{n=0,b=0};local l=C(1,V(3000/c.p));e.n,e.b=e.n+l,e.b+30;h.own[g.i or 2]=e;return b('öfå@HĞœN Z*R.')end},
{{'ÀÖÊXæB'},{stress=-2},{'ıRNqÛM ÑÃğCôqM.'}}}}})local function bX(g,u,q,K,k)local l=#g.h+1;local az,aH=g.p,g.p
for M,c in ipairs(g.h)do az,aH=I(az,c),C(aH,c)end
if aH-az<g.p*0.06 then az,aH=az-g.p*0.05,aH+g.p*0.05 end
local a6,bD
for n=1,l do local c=g.h[n]or g.p;local be,bf=u+A((n-1)*K/C(1,l-1)),q+k-A((c-az)*k/C(1,aH-az));if a6 then a.line(a6,bD,be,bf);a.line(a6,bD+1,be,bf+1)end;a6,bD=be,bf end
end
local function aI(g)local e=g.h[C(1,#g.h-3)]or g.p;local l=A((g.p-e)*100/C(1,e));return(l>0 and'+'or'')..l..'%'end
local function cE(i)local g,j,ar,e=h.a[i],a.person,f.fee(),h.own[i]a.header(f.name(g),bT(g))a.bold(16,82,bW(g.p),200,28);a.text(230,90,b(' ù ')..aI(g),230,18)a.box(14,124,452,130);bX(g,20,132,440,114)a.text(16,264,e and(b('Ğ£  ')..e.n..b(' .  ')..a.dollars(V(e.n*g.p/100))..b('FpÊhE')..a.dollars(e.b))or b('Ğ£RrÙê U'),448,18)
a.text(16,290,ar and b('ıÄ~àNA')..ar/10 ..'%'or b('Ğ‘Aty dGÕHúõAjZdQ.'),448,17)local q=318
if g.k=='co'then q=a.wrap(f.seen(g),q,444,24,3)+6
a.btn(8,406,228,50,b('ÚiUIpX s2 '),function()f.look(i)end)if g.x and g.r==0 and g.s and B()-g.s<=120 then a.btn(244,406,228,50,b('ãTËU'),function()f.expose(i)end)else a.btn(244,406,228,50,b('Ğ“CÑÃ&T'),function()local G=p.cityHex(g.c);a.center,a.sel,a.layerKey=G,G,nil;a.screen='map'end)end
end
for n,z in ipairs({25,100,500})do a.btn(8+(n-1)*156,470,152,54,b('ø ')..a.dollars(z),function()f.buy(i,z)end)end
a.btn(8,530,464,50,b('ıæ&Á*')..a.dollars(j.cash),function()a.confirm(b('öÈæÁ?'),b('Ğ•DIBQæA@Á Ô=óFLìjÆÕS.'),function()f.buy(i,j.cash)end,b('ı'))end)
if e then a.btn(8,590,228,54,b('ÀèËLÈÌ'),function()f.sell(i,0.5)end);a.btn(244,590,228,54,b('ÀèËÁ'),function()f.sell(i)end)end
a.bottom(function()h.i=nil end)end
local function ay()bn()if h.i and h.a[h.i]then return cE(h.i)end
a.header(b('Ğ‘'),b('ùFpFMõÙ'))local L=0;for i,e in pairs(h.own)do if h.a[i]then L=L+V(e.n*h.a[i].p/100)end end
a.bold(16,80,b('öBàBîK')..a.dollars(L),448,20)
a.tabs({b('Ğ¢'),b('Ğœ'),b('÷ ')})if a.filter==3 then
local g,F=a.pager(628,#a.Biz.firms,3);local q=204
if#a.Biz.firms==0 then a.wrap(b('ıARrÔpX @BàFáDIçÏ×ÆËõHşhBJFQEíõ íÁëÎSŞFAyCLÈfiËV*[ß.'),220,444,26)end
for n=g,F do local m=a.Biz.firms[n];local c=h.ipo[m.id]a.card(8,q,464,130);a.bold(20,q+8,m.name,440,19)a.text(20,q+36,b('şPEîK')..a.dollars(f.worth(m))..(c and b(' Â·  ù ')..c.s..b('% sYDGOC')..c.m or''),440,17)
for t,w in ipairs({10,25,40})do a.btn(16+(t-1)*112,q+70,106,50,w..'%',function()a.confirm(b('ÀèËù*')..w..'%?',b('ö ')..a.dollars(A(f.worth(m)*w/100*0.92))..b('HĞ­AáDIíBÔXæõ]Tõ =Îõ.'),function()f.issue(m,w)end,b('ö'))end)end
if c then a.btn(352,q+70,112,50,b('ö'),function()a.confirm(b('öåæù?'),a.dollars(A(f.worth(m)*c.s/100*1.1))..'.',function()f.buyback(m)end,b('ö'))end)end
q=q+138 end
a.bottom(a.back);return
end
local E={}for i,g in ipairs(h.a)do if a.filter==1 or h.own[i]then E[#E+1]=i end end
if#E==0 then a.wrap(b('Ğ‘à LìUH÷CLWÉ*dÕDhÉ^pÁ.'),220,444,26)end
local g,F=a.pager(628,#E,6)
for n=g,F do local i=E[n];local c=h.a[i];local q=200+(n-g)*66
a.card(8,q,464,61,function()h.i=i end)a.bold(18,q+7,f.name(c),250,18);a.text(18,q+34,h.own[i]and b('  ')..h.own[i].n..' Â· '..a.dollars(V(h.own[i].n*c.p/100))or bT(c),262,15)
bX(c,286,q+10,76,40);a.bold(374,q+8,bW(c.p),94,17);a.text(374,q+34,aI(c),90,16)end
if h.news and B()-h.news.d<14 then a.text(16,602,h.news.s,448,16)end
a.bottom(a.back)end
s.reg('stock',{reset=function()h=ax()end,week_end=function(j,ab)
if not j.alive then return end
c2(j);cL(j,ab)if next(h.own)and not a.noEvents and not U.q[1]and D(30)==1 and f.fee()and p.S(a.hero)then local i=1+D(I(9,#h.a-1));if h.a[i].k=='co'and not h.a[i].dead then U.push('sx_tip',{i=i,n=f.name(h.a[i])})end end
end,extra=function()return h end,setExtra=function(u)h=ax();for n,J in pairs(u)do h[n]=J end end,deal_cards=function(al)al[#al+1]={b('Ğ‘*ùFpFMõÙ'),function()h.i=nil;a.open('stock',1)end}end,
screens={stock=ay},})
end
do
local a=s.V
local I,C,R=s.math.min,s.math.max,s.math.clamp
local b,W=a.L,a.roll
local p,aa,v,aD,U=a.World,a.Civic,a.Town,a.Works,a.Scene
local D=U.dice
local function H(J)return b(J[1],J[2])end
local function B()return a.elapsed or 0 end
local am={log={}}local f={}a.Alive=f
local bd={{'ÀßOwWqRM'},{'ÀßOw=ÅVq[Oå'},{'Ğ‘GÒROwÜ W'},{'ÀßOwò[qJeõ'},
{'şìrZ'},{'ÀßOwCûĞü'},{'Ğ“JOÉ^'},{'ÀßOwFÃÁ'}}function f.monument(l)return H(bd[(l-1)%#bd+1])end
local bS={flat={'VdeÉ^+'},bc={'-ù'},['13']={'VÒ^pX'},sq={''},['9']={''}}local aZ={[13]={''},[19]={''},[20]={''}}
local function aS(d)local O=v.own[d];if not O then O={};v.own[d]=O end;return O end
local function au(d,aG)local P=v.plan(d);local E={}for i=1,P.n do if aG(P[i],i)then E[#E+1]=i end end
if#E>0 then local i=E[D(#E)];return i,P[i]end
end
local function bH(d,w)table.insert(am.log,1,{c=d,d=B(),s=w});am.log[13]=nil
if d==p.S(a.hero)then a.log(b('Ğ“'),w)end
end
local function bj(d,i,T)local by=T=='9'and D(#bd)or nil
aS(d)[i]={k='m',s=T,w=({['9']=6,sq=5,flat=14,bc=20})[T]or 16,ci=1,mn=by}
return by and f.monument(by)or H(bS[T])end
local function b1(e)return e.t=='park'or e.t=='own'and e.o.k=='m'and not e.o.w and(e.o.s=='park'or e.o.s=='sq'or e.o.s=='9')or e.t=='obj'and e.k==9 and e.u>1 end
local function bh(e)return e.t=='free'or e.t=='ruin'or e.t=='field'or e.t=='wood'or e.t=='own'and e.o.k=='clear'end
local function cg(d)local G=p.Cities()[d].class
local Z={'flat'}if G>=2 then Z[2]='13'end
if G>=3 and a.year>=1925 then Z[#Z+1]='bc';Z[#Z+1]='bc'end
return Z[D(#Z)]end
function f.replace(d,i,T)local e=v.plan(d)[i]if not e or not b1(e)then return end
local av=a.lower(v.nameOf(d,i))aD.drop(d,e);local w=bj(d,i,T)bH(d,b('÷: ')..av..b('HøAÑZ]ÅCÔ')..w..'.')v.touch();aa.refresh()end
local ak={}function ak.fix(d)
local i,e=au(d,function(e)return e.t=='house'and(e.c or 5)<=6 end);if not i then return end
aS(d)[i]={k='alt',tt='house',cc=I(10,(e.c or 5)+3)}return b('÷Ùİ^+]iÇÏGMHĞ–@ùfÿK[BY.')
end
function ak.new(d)local i=au(d,bh);if i then return b('øMBDGS*')..bj(d,i,cg(d))..'.'end end
function ak.mon(d)local i=au(d,bh);if i then return b('Ğ‘Ôiİ*')..bj(d,i,D(2)==1 and'9'or'sq')..'.'end end
function ak.open(d)for n,o in pairs(aD.gone[d]or{})do local l=tonumber(n:match('^(%d+):'))if o~='x'and aZ[l]then aD.gone[d][n]=nil;return b('÷VAiİ*')..H(aZ[l])..'.'end end
end
function ak.green(d)local i,e=au(d,b1);if not i then return end
local T=cg(d)if d==p.S(a.hero)and not a.noEvents and not U.q[1]and not(a.jailed and a.jailed())then U.push('al_green',{c=d,i=i,k=T,m=H(bS[T]),n=v.nameOf(d,i)});return end
f.replace(d,i,T)end
function ak.void(d)local i=au(d,function(e)return e.t=='house'and(e.c or 5)<=7 end);if not i then return end
aS(d)[i]={k='alt',tt='ruin'}return b('Ğ•ÿÁ XÛ+]DPHö Y +êF&İùCWT.')end
function ak.worn(d)local i,e=au(d,function(e)return e.t=='house'and(e.c or 5)>=4 end);if not i then return end
aS(d)[i]={k='alt',tt='house',cc=C(1,(e.c or 5)-2)}end
function ak.shut(d)local i,e=au(d,function(e)return e.t=='obj'and e.open and aZ[e.k]and e.u>1 end);if not i then return end
aD.gone[d]=aD.gone[d]or{};aD.gone[d][e.k..':'..e.u]=B()
return b('ØGh*')..H(aZ[e.k])..b('H÷ZG DMŞFEíÒ.')end
function ak.lose(d)local i,e=au(d,function(e)return e.t=='own'and e.o.k=='m'and e.o.ci and not e.o.w and(e.o.s=='9'or e.o.s=='sq')end);if not i then return end
local w=a.lower(v.nameOf(d,i));aS(d)[i]={k='clear'}return b('ãÖJB&Th*')..w..'.'end
local bM,bL={'fix','fix','new','new','mon','open','green'},{'void','shut','worn','worn','lose'}function f.change(d,_)
local r=p.Cities()[d]if not r or r.ghost then return end
local aP=aa.econState(r).id
local l=0;for M,e in pairs(v.own[d]or{})do if e.k=='alt'or e.ci then l=l+1 end end
local as=aP=='boom'or aP=='stable'and D(3)>1 or aP=='stagnant'and D(4)==1
_=_ or as and bM[D(#bM)]or not as and bL[D(#bL)]
if l>=16 and _~='green'and _~='lose'and _~='open'then return end
if _=='new'or _=='mon'then
local bq,P=0,v.plan(d);for i=1,P.n do if bh(P[i])then bq=bq+1 end end
if bq<5 then return end
end
local w=ak[_](d)if w then bH(d,w)end
v.touch();if _=='shut'or _=='open'then aa.refresh()end
return w
end
function f.news()local Y=am.log[1];if Y and B()-Y.d<7 then return p.title(p.Cities()[Y.c])..': '..Y.s end end
function f.last(d)for M,Y in ipairs(am.log)do if Y.c==d then return Y.s end end end
local function bF(g)f.replace(g.c,g.i,g.k)end
U.add({al_green={t={'ıyB&J'},x={'{n}HÀEJCXKõBrzUWHöÅEÑZçÍIä=K{m}H÷Ùzì&TCJeUFÕKB^+U.'},o={
{{'÷ÖJILÄ'},function(j,g)j.energy=C(0,j.energy-16)if D(100)<=35+j.stats[5]*4+I(25,a.Politics.getFame(g.c)/3)then a.Politics.addFame(g.c,5);j.mood=I(100,(j.mood or 60)+10);bH(g.c,b('÷GqiOÓ*SPBiîBPh.'));return b('ÀXÄMëÕCZFrzUWHıyBÒNÌÓFTqLJ@.')end
bF(g);return b('ÀXÄBíÓFL@BBLDG@.')end},{{'øßë&DGå'},function(j,g)bF(g);j.cash=j.cash+14;j.energy=C(0,j.energy-20);return b('şA~JiF$14H÷ÙzCLä@BD qpJ.')end},
{{'À '},function(M,g)bF(g);return b('Ğ§NÜ =ÎõRfjÏBLOFÃKGÈ.')end}}}})s.reg('alive',{reset=function()am={log={}}end,week_end=function(j)
if not j.alive then return end
local d,l=p.S(a.hero),#p.Cities()if d and D(3)==1 then f.change(d)end
for M=1,2 do local G=D(l);if G~=d then f.change(G)end end
end,extra=function()return am end,setExtra=function(u)am=u or{};am.log=am.log or{}end,})
end
do
local a=s.V
local V,I,C,A=s.math.fl,s.math.min,s.math.max,s.math.round
local b=a.L
local p,aa,v,aL=a.World,a.Civic,a.Town,a.Items
local function H(J)return b(J[1],J[2])end
local f={}a.Block=f
local aC={{{'Ğ–Á'},1,0.9,1,0,1},{{'Ğœ'},1.9,1.2,0.6,0.06,1},{{'Ğ '},1.6,1.1,0.85,0.12,2},{{'ıÑ„, '},1.7,1.2,0.6,0.03,1},
{{'úÑ„'},1.5,0.9,1.1,0.07,2},{{'Ğœ'},1.6,1.1,0.4,0.08,1},{{'Ğ“ù'},1.2,0.8,1.1,0.1,2},{{'À'},0,1,1,0,1},}f.USE=aC
local aY=9
local function bK(x)return x==aY and b('ö ')or H(aC[x][1])end
local bc={shop=2,rest=3,cafe=4,office=5,work=6,hotel=7}local function aA(x)return{x,x,x}end
local function cc(d)return(aL.weeklyRoomRent(p.Cities()[d])or 6)/5 end
function f.fit(d,x)return(p.Cities()[d].class or 1)>=aC[x][6]end
function f.grid(d,i)
local e=v.own[d]and v.own[d][i]if not e or e.w then return nil end
if not e.g then
if e.k=='rent'then e.g={aA(1),aA(1),aA(1)}elseif e.k=='home'then local k=a.Works.homeAt(d,i);local l=k and a.Home.shape and#a.Home.shape(k)or 1;e.g={};for m=1,C(1,I(5,l))do e.g[m]=aA(aY)end
else return nil end
end
return e.g,e
end
function f.made(e)local x=bc[e.k:sub(3)]or 1
e.k='block';e.g={aA(x)}e.g[2]=aA(x==2 and 1 or x==4 and 1 or x==6 and 5 or x)if x==5 or x==7 then e.g[3]=aA(x)end
end
function f.name(e)if e.k~='block'then return b('Ğ—: ')..a.lower(bK(bc[e.k:sub(3)]or 1))end
local l,aw={},8
for M,O in ipairs(e.g)do for M,x in ipairs(O)do x=math.abs(x);l[x]=(l[x]or 0)+1;if x~=8 and l[x]>(l[aw]or 0)then aw=x end end end
return b('öCÕO*')..a.lower(bK(aw))end
function f.income(d,e)local l,L,b7,r={},0,false,p.Cities()[d]
for M,O in ipairs(e.g)do for M,x in ipairs(O)do if x>0 then l[x]=(l[x]or 0)+1;if x==6 then b7=true end end end end
for m,O in ipairs(e.g)do for M,x in ipairs(O)do
local o=aC[x]if o and f.fit(d,x)then L=L+o[2]*(m==1 and o[3]or o[4])*(1+I(8,l[x]-1)*o[5])*((b7 and(x==1 or x==7))and 0.75 or 1)end
end end
local bv=0;for M,c in pairs(v.own[d]or{})do if c.g and not c.w then bv=bv+1 end end
return A(L*cc(d)*(aa.econState(r).mult or 1)/(1+C(0,bv-1)*0.12))end
function f.week(j,ab)local ad=0
for d,cW in pairs(v.own)do for M,e in pairs(cW)do if e.g and not e.w then
ad=ad+f.income(d,e)for M,O in ipairs(e.g)do for n,x in ipairs(O)do if x<0 then O[n]=-x end end end
end end end
ad=A(ad-C(0,ad-250)*0.4);j.cash=j.cash+ad
if ab and ad>0 then ab.earned=(ab.earned or 0)+ad end
end
function f.fitCost(d,x)return C(4,A(cc(d)*(x==8 and 3 or 15)*C(1,aC[x][2])))end
function f.set(d,i,m,n,x,ad)local N,e=f.grid(d,i)if not N or not N[m]then return false end
if not f.fit(d,x)then a.err=b('ş~ÑZçdè ÓW]M.');return false end
if x==6 and m>1 then a.err=b('÷ÙBäKZE&ò[]ÑÙ.');return false end
local l,bx=0,0
for c,O in ipairs(N)do for t,u in ipairs(O)do local b4=c==m and(ad or t==n);if b4 and math.abs(u)~=x then l=l+1 end;if u==aY and not b4 then bx=bx+1 end end end
if l==0 then return false end
if e.k=='home'and bx==0 then a.err=b('úqWQqäCô:RfKÁ.');return false end
local ae=l*f.fitCost(d,x)if a.person.cash<ae then a.err=b('ø ')..a.dollars(ae)..'.';return false end
return s.tx(function()a.person.cash=a.person.cash-ae
for t=1,3 do if ad or t==n then if math.abs(N[m][t])~=x then N[m][t]=-x end end end
e.c=(e.c or 0)+A(ae/2);v.touch();return true
end)end
function f.floorCost(d,N)return A((aL.homePrice(p.Cities()[d])or 400)*(0.2+#N*0.03))end
function f.maxFloors(d)return I(5,2+(p.Cities()[d].class or 1))end
function f.addFloor(d,i)
local N,e=f.grid(d,i);local j=a.person
if#N>=f.maxFloors(d)then a.err=b('öCÍIDGæjJÇõ.');return false end
local ae=f.floorCost(d,N)if j.cash<ae then a.err=b('ø ')..a.dollars(ae)..'.';return false end
return s.tx(function()j.cash=j.cash-ae;N[#N+1]={-8,-8,-8};e.c=(e.c or 0)+A(ae*0.6);v.touch();return true end)end
function f.takeCost(d)return A((aL.homePrice(p.Cities()[d])or 400)*0.3)end
function f.take(d,i)local e,j=v.own[d][i],a.person
if e.k~='lot'or e.b~='house'and e.b~='bld'then return false end
local ae=f.takeCost(d)if j.cash<ae then a.err=b('ø ')..a.dollars(ae)..'.';return false end
return s.tx(function()j.cash=j.cash-ae
local N={};for m=1,I(f.maxFloors(d),e.b=='bld'and 3 or 2)do N[m]={-8,-8,-8}end
v.own[d][i]={k='block',g=N,c=(e.c or 0)+ae};v.touch();f.open(d,i);return true
end)end
function f.has(d)for M,e in pairs(v.own[d]or{})do if e.g and e.k~='home'and not e.w then return true end end return false end
function f.open(d,i)f.at={d,i};f.f,f.k,f.all=1,1,true;a.screen='block'end
local function cy(u,q,K,k,x,c9)a.box(u,q,K,k)local g=math.abs(x)if x<0 then for c=1,5 do a.line(u+c*22,q+k,u+c*22+18,q)end;a.cut(u+6,q+k/2-13,K-12,26)elseif g==1 or g==7 or g==aY then for c=0,2 do a.box(u+16+c*42,q+6,22,15);a.line(u+27+c*42,q+6,u+27+c*42,q+21)end
elseif g==5 then a.box(u+8,q+5,K-16,16);for c=1,7 do a.line(u+8+c*16,q+5,u+8+c*16,q+21)end
elseif g==6 then for c=0,3 do a.line(u+10+c*32,q+21,u+10+c*32,q+6);a.line(u+10+c*32,q+6,u+42+c*32,q+21)end
elseif g<8 then for c=0,7 do if c%2==0 then a.ink(u+8+c*16,q+5,16,8)else a.box(u+8+c*16,q+5,17,8)end end;a.line(u+8,q+21,u+K-8,q+21)end
a.text(u+3,q+k-25,bK(g),K-6,16,true)end
local function ay()local d,i=f.at and f.at[1],f.at and f.at[2]local N,e=nil,nil
if d then N,e=f.grid(d,i)end
if not N then a.screen='town';return end
f.f=I(f.f or 1,#N)a.header(e.k=='home'and b('÷[^+]EÑÙ')or e.k=='rent'and b('şXÉ^+')or f.name(e),p.title(p.Cities()[d])..b(' sA=Îõ ')..a.dollars(f.income(d,e)))
local k=58;local bI=96+(5-#N)*k/2
a.ink(16,bI-8,448,5)for m=#N,1,-1 do local q=bI+(#N-m)*k
for n=1,3 do local u=20+(n-1)*147
cy(u,q,146,k,N[m][n],m==1)if f.f==m and(f.all or f.k==n)then a.box(u+2,q+2,142,k-4);a.box(u+3,q+3,140,k-6)end
a.hit(u,q,146,k,function()if f.f==m and f.k==n then f.all=not f.all end;f.f,f.k=m,n end,b('Ğ­ ')..m)
end
end
a.ink(6,bI+#N*k,468,4)a.text(16,398,(f.all and b('Ğ­ ')..f.f or b('Ğ­ ')..f.f..b('FWQA')..f.k)..b('HÚZVCYQ:RÍIÑÙ @BWQ.'),448,16)for x=1,8 do local u,q=8+(x-1)%2*236,424+V((x-1)/2)*50
a.btn(u,q,228,45,H(aC[x][1])..' Â· '..a.dollars(f.fitCost(d,x)*(f.all and 3 or 1)),function()f.set(d,i,f.f,f.k,x,f.all)end)end
a.btn(8,628,464,50,#N>=f.maxFloors(d)and b('öCjJÇõ')or b('øDGæÑÙ s')..a.dollars(f.floorCost(d,N)),function()f.addFloor(d,i)end)
a.bottom(function()a.screen='town'end)end
local bQ={{'home',{'ş  '}},{'rent',{'şXÉ^+'}},{'g:shop',{'ĞœFïq@Á'}},{'g:rest',{'Ğ ÅJéAÑÙ'}},{'g:cafe',{'ıÑ„C@BT'}},
{'g:office',{'úÑ„ÄVCÕO'}},{'g:work',{'ĞœDNT~rWZG'}},{'g:hotel',{'Ğ“ù'}}}function f.label(T)for M,o in ipairs(bQ)do if o[1]==T then return a.lower(H(o[2]))end end return T end
function f.price(d,T)local K=aL.homePrice(p.Cities()[d])or 400;return A(K*(({['g:shop']=0.9,['g:cafe']=0.85,['g:rest']=1,['g:work']=0.8})[T]or 1.35))end
function f.raise(d,i)f.at={d,i};a.screen='raise'end
local function cG()local d,i=f.at and f.at[1],f.at and f.at[2]
local e=d and v.own[d]and v.own[d][i]if not e or e.k~='lot'then a.screen='town';return end
a.header(b('Ğ§ÃLDGS'),b('LZRÁ Ï×òÅGæEÑÙ'))for c,o in ipairs(bQ)do local aG=o[1]:sub(1,2)~='g:'or f.fit(d,bc[o[1]:sub(3)])
a.btn(8,76+(c-1)*60,464,54,H(o[2])..(aG and b(' Â·  ')..a.dollars(a.Works.usual(d,a.Works.plan(d,i,'build',o[1],'me')))or b(' sdè M')),function()if not aG then a.err=b('ş~ÑZçdè ÓW]M.');return end
local ac,z=v.canBuild(d,i,o[1]);if ac then a.Works.tender(a.Works.plan(d,i,'build',o[1],'me'))else a.err=z end end)end
a.btn(8,562,464,54,b('ØX @BÊT*[Á ÎEÍ'),function()f.want={d,i};a.open('business',2)end)
a.wrap(b('ØX JDÁKùB&ñuO áDT.'),626,444,22,2)a.bottom(function()a.screen='town'end)end
s.reg('block',{reset=function()f.at,f.want=nil,nil end,week_end=function(j,ab)if j.alive then f.week(j,ab)end end,screens={block=ay,raise=cG}})
end
do
local a=s.V
local V,I,C,A,R=s.math.fl,s.math.min,s.math.max,s.math.round,s.math.clamp
local b,W=a.L,a.roll
local p,aa,v,U,ao,an,ck,aX=a.World,a.Civic,a.Town,a.Scene,a.Week,a.Social,a.EduLaw,a.Know
local D=U.dice
local function H(J)return b(J[1],J[2])end
local function B()return a.elapsed or 0 end
local f={}a.Owner=f
local function ax()return{o={},j={},v={},gone={}}end
local h=ax()function f.get()return h end
local ct={{'É*õKùÑ„İ'},{'*ÑÃ+]çu'},{'+İ*Ôõ'},{'Gê*SëV'}}
local cp={{'Ğ—'},{'÷Á'},{'Ğ˜'},{'Ğœ'},{'Ğ“'},{'Ğ¢'},{'÷'},{'Ğœ'}}local cm={{'ö'},{'Ğ›'},{'Ğ¢'},{'Ğ'},{'À'},{'Ğ '},{'Ğ—'},{'Ğ“Ñ„'}}
local function bC(d,cd,N)local k=W(d*97+cd,951+N,960)local bm=k%5<2
local c4=aa.mayor({originId=k}):match('%S+$')or''local ai=H((bm and cm or cp)[k%8+1])..' '..a.Family.surname(c4,bm)return{cid=d,name=ai,trust=an.findTrust(d,ai),role='',fem=bm,age=30+k%41,slot=6+cd%50,tr=k%6+1,tm=V(k/8)%4+1,craftId=9}
end
local function cM(e,i)return e.t=='obj'and e.k..':'..e.u or'h'..i end
local function cT(e)return e.t=='hall'or e.t=='obj'and(e.k>=5 and e.k<=8 or e.k==14)end
local function c8(d,i,e)if e.t=='own'then return(e.o.k=='m'or e.o.k=='clear')and not e.o.w and'm'or nil end
if e.t=='obj'then return aa.private(e.k)and'p'or'm'end
if e.t=='hall'or e.t=='park'then return'm'end
if e.t=='house'or e.t=='bank'or e.t=='club'or e.t=='church'then return'p'end
if e.t=='free'then return W(d*31+i,955,2)==1 and'm'or'p'end
if v.LAND[e.t]then return W(d*31+i,955,3)==1 and'm'or'p'end
end
function f.vacant(d)return C(0,(h.v[d]or 0)-B())end
function f.gone(ai)return C(0,(h.gone[ai]or 0)-B())end
function f.bury(ai)h.gone[ai]=B()+7 end
local bN={bank={' '},club={' '},church={'YîßP'},field={'ÛdG+'},wood={' ÿ'},ruin={'YuOwJM'},free={'ÛáDT'},house={' '}}
function f.mayor(d)local r=p.Cities()[d]if not r or r.ghost or a.Politics.mayorCid==d then return nil end
local Y=a.Power.epoch(d);local T=d..':mayor';local w=h.o[T]or{}local c=bC(d,4000,Y)local ai=aa.mayor(r,true)c.name,c.fem,c.trust,c.craftId,c.slot=ai,false,an.findTrust(d,ai),16,61
c.key,c.s,c.town,c.gone=T,w,true,f.vacant(d)c.role,c.place,c.trait=b('Ñ '),b('Ğ '),a.Power.known(d)==nil and b('NÁKÓF=ÅV')or a.Power.known(d)and b('Á')or b(' Á')
return c
end
function f.of(d,i)local e=v.plan(d)[i];local K=e and c8(d,i,e)if not K or p.Cities()[d].ghost then return nil end
local c
if K=='m'then
c=f.mayor(d);if not c then return nil end
local T=d..':t'..i;c.deal=h.o[T]or{};c.dealKey=T
else
local T=d..':'..cM(e,i);local w=h.o[T]or{}
c=bC(d,e.t=='obj'and e.k*40+e.u or 2000+i,w.g or 0)c.key,c.s,c.deal,c.dealKey,c.gone=T,w,w,T,C(0,(w.v or 0)-B())c.role=bN[e.t]and H(bN[e.t])or b('ÊÎù*')..a.lower(aa.placeName(e.k))c.place,c.trait=b('Ğ£ '),H(ct[c.tm]);if e.t~='obj'then c.craftId=W(d+i,952,8)end
end
c.i,c.o,c.never=i,e,cT(e)return c
end
local function aQ(c)h.o[c.key]=c.s;if c.dealKey then h.o[c.dealKey]=c.deal end;return c.s end
local cw=a.Market.homes
function f.notice(d)local ah,aK,P={},{},v.plan(d)for n,k in ipairs(cw(d))do
local w=W(d*7+k.tp,953+V(B()/28),P.n)for t=0,P.n-1 do local i=(w+t*5-1)%P.n+1;if not aK[i]and P[i].t=='house'and not(v.own[d]or{})[i]then aK[i]=k;k.at=i;break end end
end
for i=1,P.n do local e=P[i];if e.t=='obj'and aa.private(e.k)and W(d*19+i,954+V(B()/56),5)==1 then aK[i]=true;ah[#ah+1]=i end end
return aK,ah
end
function a.Market.homes(d)local ah={}for M,k in pairs(f.notice(d))do if k~=true then ah[#ah+1]=k end end
table.sort(ah,function(g,F)return g.price<F.price or g.price==F.price and g.tp<F.tp end)return ah
end
function f.ad(c)return c.o and not c.never and(c.o.t=='free'or c.o.t=='own'and c.o.o.k=='clear'or f.notice(c.cid)[c.i]~=nil)or false end
function f.sells(c)return c.o~=nil and c.gone==0 and(c.deal.a~=nil or f.ad(c))end
function f.worth(c)local e,d,i=c.o,c.cid,c.i
local k=f.notice(d)[i]if type(k)=='table'then return k.price end
if e.t=='obj'then return a.Power.buyPrice(d,i)end
local l=v.landPrice(d,i)
if l then return C(10,A(l*(e.t=='house'and 1.6 or 1)))end
local bu=(a.Items.homePrice(p.Cities()[d])or 400)*(i<=36 and 1.25 or 1)return C(10,A(bu*(e.t=='bank'and 3 or e.t=='club'and 1.6 or e.t=='church'and 1.4 or e.t=='own'and(e.o.k=='clear'and 0.045 or 0.7)or 0.3)))
end
function f.price(c)return c.deal.a or f.worth(c)end
function f.least(c)local n=f.ad(c)and 1 or c.town and 1.5 or({1.35,1.8,1.1,1.15})[c.tm]n=n*(1-(a.Odds.s(5)-5)*0.03)*(1-R(a.Odds.fame(c.cid),-60,60)/600)*(1-an.findTrust(c.cid,c.name)/450)*(1-(c.deal.m or 0)/100)*(a.Odds.has('trade')and 0.9 or 1)
return C(3,A(f.worth(c)*n*(({0.55,0.3})[c.deal.f or 0]or 1)))end
local function cv(c,l)aQ(c);c.deal.a=l;c.s.no=nil end
local function a7(c,bl)if c.key then aQ(c).no=B()+bl end end
local function aT(c)if(c.gone or 0)>0 then a.err=b('Ğ—ÍILìOWdHøÒ^PwíuÔNÜ =*')..c.gone..'.';return true end
if(c.s.no or 0)>B()then a.err=b('şïIpİÙHÚÆCNÜ =*')..c.s.no-B()..'.';return true end
if c.never then f.line=c.o.t=='hall'and b('ûĞ Q? Ğ ~CUI? øA[M? öM ZCjÆÕÁŞü.')or b('ûĞ­Ãjdè BjHĞ­ÃdÕD[FA×OóçjÆÕÁFZENUü.');return true end
end
function f.bid(c,l)if aT(c)then return false end
if a.person.cash<l then a.err=b('Ğ£Rr=KÙê =.');return false end
if not ao.spend(20)then return false end
return s.tx(function()local a5=f.least(c);local O=l/a5
if O>=1 then
cv(c,l);a.Odds.xp(8);f.line=O>=1.6 and b('Ğ ìÆÌÊIJFóRf+d[@Hû÷ÊhH÷XH÷áüHıUŞFÏ×E.')
or c.town and b('û÷ÔjÔÆHĞ¯ BÅIñUüHÀGÕÁKA')..a.dollars(l)..'.'or b('şydCyáOF+HûĞ›VHÀGÕ]A')..a.dollars(l)..b('Â».')
return true
end
c.deal.t=(c.deal.t or 0)+1;aQ(c)local a4=(a.Odds.s(5)>=7 and 4 or 3)-c.deal.t
if O<0.4 then a4=a4-1;c.deal.t=c.deal.t+1 end
f.line=O<0.4 and b('Ğ“Gê^HûĞ—AÑÃ~ÆÕR]zqKïHúÌü.')or O<0.75 and b('ûĞœMHöfZUÍI@B+GeUÍ?ü')or b('Ğ ìLÌÊIwòqBäV@HûÚHĞ•ÿÁ =Vdü.')
if a4<=0 then c.deal.t=0;a7(c,10);f.line=f.line..b(' ãd[ Wh &ÍßI=.')else f.line=f.line..b(' Ğœ×YËÿÁ J*')..a4..'.'end
return true
end)end
function f.coaxOdds(c)return a.Odds.talk(c.cid,({35,18,55,45})[c.tm]-(c.town and 5 or 0),an.findTrust(c.cid,c.name))end
function f.coax(c)if aT(c)then return false end
if c.deal.day==B()then a.err=b('÷X~ğCdeoMHØJ.');return false end
if(c.deal.m or 0)>=45 then a.err=b('Ğ£DËyC=åÕHøSC.');return false end
if not ao.spend(60)then return false end
return s.tx(function()c.deal.day=B();aQ(c)if a.Odds.hit(f.coaxOdds(c))then c.deal.m=I(45,(c.deal.m or 0)+15);a.Odds.grow(5,2);a.Odds.xp(4);f.line=c.town and b('ûĞ“èqBJAÌh FWZİ^UÁK[üHĞ¢òI&ùhqLiKó.')or b('ûĞ—YUFAjXVqKBJAPüHĞ¢òIñÊSëB&hCh.')
else f.line=({b('ûıJEd[SHĞ¯ EFTw+GUü.'),b('ûĞ—ÍIu NFiù è@ŞFA~ÖuõHøUü.'),b('ûÀGDSHĞ¯ wÑ]DY]íÒwyFó]wõü.'),b('ûĞœjYELñUQëràÏüHĞœATMAU.')})[c.tm];if D(4)==1 then a7(c,5)end end
return true
end)end
local function bk(c,ai,cJ,bl,G)a.Politics.addFame(c.cid,-3)if a.Odds.hit((a.Odds.caught(c.cid,G)))then ck.openCase(c.cid,ai,cJ,bl,4);return true end
end
local function b3(c,l)local w=a.Street.get();local Z=p.Cities()[c.cid].country;w.heat[Z]=R((w.heat[Z]or 0)+l,0,100)end
function f.pressOdds(c,ap)return a.Odds.scare(c.cid,22+(ap==2 and 25 or 0)+({0,-18,5,30})[c.tm]-(c.town and 12 or 0))end
function f.press(c,ap)local aj=a.Street.get()if aT(c)then return false end
if ap==2 and#aj.gang==0 then a.err=b('ÚË=Wd*fRrU.');return false end
if(c.deal.f or 0)>=ap then a.err=b('Ğ—ÍIerğCßŞHøSC.');return false end
if not ao.spend(60)then return false end
return s.tx(function()b3(c,ap*6+(c.town and 10 or 0));an.bond(c,-40)
if a.Odds.hit((f.pressOdds(c,ap)))then c.deal.a=nil;c.deal.f=ap;aQ(c);a.Odds.xp(5);aj.rep=I(100,aj.rep+1);a.Politics.addFame(c.cid,-2)f.line=ap==2 and b('Ğ£G]&İùCMBùUfBêHûĞ¯RÁ LOàõHøSCeqùhü.')or b('Ğ“UqÊMB+dFzBGMHûĞ¥GHøSCeqùhü.')
else a7(c,30);local a1=bk(c,b('Ğ£GfBÒÏQPD['),60,12+ap*6,26+(c.town and 15 or 0))f.line=a.Odds.fame(c.cid)>=25 and b('ûö? şAeRëÓùAYUFfWwOàUCrİHĞ˜SC+Ïü.')or c.tm==2 and b('÷EDhfBzÁ BLÆ@BLZæGó.')or b('ûöüHşïIpİÊFA=^ÿÁÌ PÑ„.')
if a1 then f.line=f.line..b(' Ğ‘ .')end end
return true
end)end
function f.kill(c,_)local aj,j=a.Street.get(),a.person
if(c.gone or 0)>0 then return aT(c)and false end
if j.energy<30 then a.err=b('øÔ@ &ÙWCÎ.');return false end
if not ao.spend(180)then return false end
return s.tx(function()j.energy=j.energy-26;b3(c,c.town and 50 or 35)if not a.Odds.hit((a.Odds.sneak(c.town and 68 or 80)))then j.health=C(4,j.health-30);f.line=b('ö +CjMHöfBNÜ VFBjNÜ iİZ.');a7(c,60);bk(c,b('À'),120,50,45);return true end
aj.kills=aj.kills+1;aj.rep=I(100,aj.rep+8);aj.ghost=B()+8+D(20)j.stress=R(j.stress+35,0,100);j.mood=R((j.mood or 60)-30,0,100)if a.Under then a.Under.deadNpcs[c.name]=true end;f.bury(c.name)for n=#aX.contacts,1,-1 do if aX.contacts[n].name==c.name and aX.contacts[n].cid==c.cid then table.remove(aX.contacts,n)end end
local a1=bk(c,b('Ğ£'),200,100,c.town and 42 or 30)a.Politics.addFame(c.cid,a1 and-35 or-8)if _=='j'then local t=h.j[c.cid]or{};h.j[c.cid]={g=(t.g or 0)+1,r=-30,v=B()+7}elseif c.town then a.Power.unseat(c.cid);h.v[c.cid]=B()+7;for n in pairs(h.o)do if n:find('^'..c.cid..':t')or n==c.key then h.o[n]=nil end end
else h.o[c.key]={g=(c.s.g or 0)+1,v=B()+7}end
if a.Past then a.Past.add(c.name..b('*NFEWZGRfYUCyCô.'),true)end
a.log(b('Ğ“'),b('÷NItdè*')..c.name..'.')
f.line=(_=='j'and b('Ğ“UAÒArî^WÈWHĞ§NÜ =Îõ íuÔzd^MDFBÛSM.')or c.town and b('Ğ¤Ê íD@FÅ J ÏHĞ§NÜ =ÎõéJCÔVÒ^Ñ.')or b('øALGY RÍIeMHĞ§NÜ =Îõ íuÔYuOFRrjYUHÚT.'))..(a1 and b(' öRÎHĞ‘Ô.')or'')
return true
end)end
function f.buy(c,a9)local j,l,d=a.person,f.price(c),c.cid
if j.cash<l then a.err=b('øCQÔ')..a.dollars(l-j.cash)..'.';return false end
return s.tx(function()local ac
if a9 then ac=a.Biz.acquireExisting(d,c.o.k,c.o.u,l)else j.cash=j.cash-l;ac=a.Power.take(d,c.i,l)end
if not ac then return false end
if c.town then local M,c7=a.Politics.ensureCityGov(d);a.Politics.treasury[d]=(c7 or 0)+l;if c.o.t~='free'and c.o.t~='own'and not v.LAND[c.o.t]then a.Politics.addFame(d,-6)end end
h.o[c.dealKey]=nil;a.Town.touch();v.settle(d)
a.log(b('À'),c.name..b('*ÆÕ×e]A')..a.dollars(l)..'.');a.screen='town';return true
end)end
function f.go(d,i)f.at,f.line,f.sum={d,i},nil,nil;a.screen='owner'end
local co={{'ûúßILåQP? ÷SÍH÷SËRü.'},{'ûĞ•BfYÁKÆÕFÃEÕOHĞ•BYÁKáFÃJDü.'},{'ûØXSHúîGVFWTü.'},{'ûöfKWd? øBKWd? Ğ­ÃÿÁ DJ=ü.'}}
local function bV(E)for n,F in ipairs(E)do if F then a.btn(8+(n-1)%2*236,420+V((n-1)/2)*62,228,56,F[1],F[2])end end end
local function bs(c,c3,c6)a.header(c.name,c3)a.card(8,72,116,132);a.Face.who(11,79,1.1,c,c.s and c.s.f and 2 or nil)a.bold(136,80,c.age..b(' '),330,19);a.text(136,108,c.trait,330,17)
a.text(136,134,b('ş ')..(c.r or an.findTrust(c.cid,c.name))..b('  100'),330,17)a.wrap(f.line or c6,220,444,26,5)end
local function b6(c,_)return function()a.confirm(b('ÚB&D[?'),c.name..b('HÀyù~ÔÄQFAVõ íKÉ.'),function()f.kill(c,_)end,b('Ğ˜'))end end
local function a3(c)local g,F=a.Odds.guess(f.worth(c),c.cid*41+c.i)return g and b('Ú-eFÅEîK')..a.dollars(g)..b('â€“')..a.dollars(F)..'.'or b('øîÿ^ùhRfjYU*MESM.')
end
local function bZ()local c=f.at and f.of(f.at[1],f.at[2])if not c or p.S(a.hero)~=c.cid then a.screen=p.S(a.hero)and'town'or'map';return end
return c
end
local function ay()local c=bZ();if not c then return end
local _=v.nameOf(c.cid,c.i)if c.gone>0 then
a.header(_,c.role)a.wrap(f.line or(c.town and b('ı=KÑADF&DyCá^rÁWHøÒ^ÑRDKt+VDINÜ =*')or b('÷ÙBpİF&ïBVHøuOwíuÔNÜ =*'))..c.gone..'.',90,444,28)
a.btn(8,560,464,68,b('öNÌëwÊÌ'),function()a.screen='town'end);a.bottom(function()a.screen='town'end);return
end
bs(c,c.role..' Â· '.._,c.town and b('ûĞ£áî? Ğ£ dèAÁ Ï×LÆSHöÓ[FÄh×@BrWïZü.')or H(co[c.tm]))
local bU,aq=f.ad(c),c.deal.a
a.bold(16,340,aq and b('şd[@Ä*ÆÕÁKe]A')..a.dollars(aq)or bU and b('ÀGÕÁëEÖÑŠOõ*')..a.dollars(f.price(c))or c.deal.f and b('øÛBÁKeqùh')or(c.deal.m or 0)>0 and b('Ğ“ZtËEùh')or b('úÑŠO~jÕMF×ÆæÏV'),448,19)
a.text(16,394,a.Odds.fameWord(c.cid)..b('*d[f')..f.coaxOdds(c)..b('  100,  ')..f.pressOdds(c,1),448,16)local a9=c.o.t=='obj'and(c.o.k==13 or c.o.k==19)and c.o.open
local E={}local function af(g,F,bp)E[#E+1]={b(g,F),bp}end
if aq or bU then
if a9 then af('ĞšÑƒĞ¿Ğ¸Ñ‚ÑŒ Ğ¸ Ğ²ĞµÑÑ‚Ğ¸ Ğ´ĞµĞ»Ğ¾','Buy and run it',function()f.buy(c,a9)end);af('ĞšÑƒĞ¿Ğ¸Ñ‚ÑŒ Ñ‚Ğ¾Ğ»ÑŒĞºĞ¾ ÑÑ‚ĞµĞ½Ñ‹','Buy the walls only',function()f.buy(c)end)else af('ĞšÑƒĞ¿Ğ¸Ñ‚ÑŒ Ğ·Ğ° ÑÑ‚Ñƒ Ñ†ĞµĞ½Ñƒ','Buy at this price',function()f.buy(c)end)end
end
if not aq then af('ĞĞ°Ğ·Ğ²Ğ°Ñ‚ÑŒ ÑĞ²Ğ¾Ñ Ñ†ĞµĞ½Ñƒ','Name your price',function()f.sum,f.line=f.sum or C(5,V(I(a.person.cash,(a.Odds.guess(f.worth(c),c.cid*41+c.i))or 50)/5)*5),nil;a.screen='bid'end)end
if not aq then af('Ğ£Ğ³Ğ¾Ğ²Ğ¾Ñ€Ğ¸Ñ‚ÑŒ ÑƒÑÑ‚ÑƒĞ¿Ğ¸Ñ‚ÑŒ Â· 1 Ñ‡','Talk the price down Â· 1 h',function()f.coax(c)end)end
af('ĞŸÑ€Ğ¾ÑÑ‚Ğ¾ Ğ¿Ğ¾Ğ³Ğ¾Ğ²Ğ¾Ñ€Ğ¸Ñ‚ÑŒ','Just talk',function()an.openTalk(c)end)if c.town and not aq then af('Ğ”Ğ°Ñ‚ÑŒ Ğ²Ğ·ÑÑ‚ĞºÑƒ Ğ¼ÑÑ€Ñƒ','Bribe the mayor',function()if not aT(c)then a.Power.go({k='plot',i=c.i})end end)end
if not aq and#E<7 then af('Ğ£Ğ³Ñ€Ğ¾Ğ¶Ğ°Ñ‚ÑŒ, Ñ‡Ñ‚Ğ¾Ğ±Ñ‹ Ğ¿Ñ€Ğ¾Ğ´Ğ°Ğ»','Threaten: sell it to me',function()f.press(c,1)end)end
if not aq and#E<7 then af('ĞŸÑ€Ğ¸ÑĞ»Ğ°Ñ‚ÑŒ Ğ±Ğ°Ğ½Ğ´Ñƒ','Send the gang',function()f.press(c,2)end)end
a.wrap(a3(c),362,444,17,1)E[#E+1]={b('Ğ£...'),b6(c)}
bV(E)a.bottom(function()a.screen='town'end)end
local function cC()local c=bZ();if not c then return end
if c.gone>0 or c.deal.a then a.screen='owner';return end
local j=a.person
bs(c,b('ÚåT*')..v.nameOf(c.cid,c.i),b('÷WEfdZfpQæAÑÃÅ? ÷ÓW]MhT~AÖSFLCÁ iTtJd[ pWSŞ.'))
a.wrap(a3(c),332,444,22,2)f.sum=R(f.sum or 50,1,C(1,j.cash))a.box(8,384,464,60);a.bold(16,398,a.dollars(f.sum),448,30,true)local n=j.cash>=15000 and 100 or j.cash>=1500 and 10 or 1
for t=0,2 do local l=n*10^t//1
l=V(l)a.btn(8+t*156,452,152,56,'+'..l,function()f.sum=f.sum+l end)
a.btn(8+t*156,512,152,56,'-'..l,function()f.sum=C(1,f.sum-l)end)end
a.text(16,574,b('Ğ£  ')..a.dollars(j.cash),448,17,true)a.btn(8,600,464,68,b('ÀuÈæ')..a.dollars(f.sum)..b(' AÑÃÅ'),function()if f.bid(c,f.sum)~=nil then a.screen='owner'end end)
a.bottom(function()a.screen='owner'end)end
local function cB()local d=p.S(a.hero);local r=d and p.Cities()[d]if not r or r.ghost then a.screen='map';return end
a.header(b('úÑŠ'),p.title(r)..b(' s&ÊjÃCÏ'))
local E,P={},v.plan(d)local aK,cx=f.notice(d)for i,k in pairs(aK)do if k~=true then E[#E+1]={i,H(k.h[1]),a.dollars(k.price)}end end
for M,i in ipairs(cx)do local c=f.of(d,i);E[#E+1]={i,v.nameOf(d,i),c and a.dollars(f.price(c))or''}end
for i=1,P.n do if P[i].t=='free'then local c=f.of(d,i);E[#E+1]={i,b('Ğ£áîwL DGå'),a.dollars(c and f.price(c)or v.landPrice(d,i)or 0)}end end
table.sort(E,function(g,F)return g[1]<F[1]end)if#E==0 then a.wrap(b('÷X~OÃOóçjÆÕÁHÚd[SCreB&ÊjdGÕ.'),90,444,26)end
local g,F=a.pager(628,#E,9)for n=g,F do local Y=E[n];local q=76+(n-g)*60
a.card(8,q,464,55,function()v.show(d,Y[1])end);a.bold(20,q+7,Y[2],330,18);a.text(20,q+31,b(' ')..a.Ward.name(d,a.Ward.of(Y[1])),300,15);a.bold(356,q+16,Y[3],106,19)end
a.bottom(a.back)end
function f.reporter(d)local r=p.Cities()[d]if not r or r.ghost or r.class<2 then return nil end
local t=h.j[d]or{g=0,r=0}if(t.v or 0)>B()then return nil end
local c=bC(d,3000,t.g or 0);c.s,c.j,c.craftId,c.slot={},t,15,60
c.r=R(50+V(t.r/2),0,100);c.honest=c.tm==2 or c.tm==3
c.role,c.place,c.trait=b(''),b('Ğ ù'),c.honest and b('UFÃS')or b('UFÃpT')return c
end
local cr={{'û{n}*PFWZİRNÌ ü'},{'ûĞ“è NSë&ÙêFTw{n}ü'},{'û{n} WKd^FTUŞFYRôü'},{'ûĞ˜Nõ r{n}*EFñÅBBLXü'}}
local cj={{'ûúåAhF{n}?ü'},{'û{n} BhI&pÇü'},{'û÷I[ÆñF&WZİC{n} jiUSü'},{'ûöNA{n} jL+GMërßOWü'}}
local function aN(d,t,as)local j=a.person
local w=H((as and cr or cj)[D(4)]):gsub('{n}',j.name)a.Politics.addFame(d,as and 4 or-4)if not as then
if a.Politics.mayorCid==d then a.Politics.changeApproval(d,-3)end
if a.Street.get().rep>=20 then local k=a.Street.get().heat;local Z=p.Cities()[d].country;k[Z]=I(100,(k[Z]or 0)+8)end
end
for M,k in ipairs(a.Serv.list())do if k.c==d then k.r=R(k.r+(as and 4 or-4),5,100)end end
a.log(b('Ğ“'),w..(as and b('. Ğ˜ +4.')or b('HĞ˜ÅVDI-4.')))h.last={d=B(),s=w}return w
end
local function cF()
local d,j=p.S(a.hero),a.person;local c=d and f.reporter(d)if not c then a.screen=d and'place'or'map';return end
local t=c.j
local function c_()h.j[d]=t end
bs(c,b('MD dèW^U'),t.r>=25 and b('ûĞFG^Ï^zoê! Ğ§^dFV[DBZü.')or t.r<=-25 and b('ûö? ÷BíÓ? ÀXSFRqÈVü.')or b('û÷SÍI&îqUHøUF&óJõõü.'))
a.text(16,364,(t.hush or 0)>B()and b('ĞœyKBEerjU.')or(t.paid or 0)>B()and b('ıh*ÔG.')or t.r>=25 and b('ÀÔEerrÈ.')or t.r<=-25 and b('ıÔLR.')or b('ÀoQoeUŞ.'),448,18)
a.text(16,390,b('÷Q~hÔÅVDF+X BNrLÓù.'),448,15)local function a_(cQ,bp)return function()if t.day==B()then a.err=b('øAôX~Jd[GtQS.');return end;if ao.spend(cQ)then s.tx(function()t.day=B();bp();c_();return true end)end end end
local bB=25+p.Cities()[d].class*20
bV({{b('öæáõ s1 '),a_(60,function()local l=5+D(5);t.r=I(100,t.r+l);f.line=b('Ğ“[@BEpßHãDMÄILBz.')end)},
{b('Úd[S'),function()an.openTalk(c)end},{b('şËNõ'),function()if B()-(t.int or-99)<30 then a.err=b('Ğ˜Nõ ÕõKJéÍù.');return end;a_(90,function()t.int=B();f.line=b('ØAÒU*')..aN(d,t,t.r>-25)end)()end},
{b('ÀXåæs')..a.dollars(bB),function()if j.cash<bB then a.err=b('øCQÔ=.');return end;a_(60,function()if c.honest then t.r=C(-100,t.r-35);f.line=b('ıïKÑ„ZJÑ„GMBBïÌÓH')..aN(d,t,false)else j.cash=j.cash-bB;t.paid=B()+120;t.r=C(t.r,20);f.line=b('ıïKÁéÿwrzWÄHĞ¯ÿwpİë.')end end)()end},
{b('Ğ—'),a_(60,function()if a.Odds.hit((a.Odds.scare(d,20+(c.tm==4 and 30 or 0))))then t.hush=B()+180;t.r=I(t.r,-20);f.line=b('ıyìLXAÔELX.')else t.r=C(-100,t.r-40);f.line=b('Ğ£GqYQMH÷ WRR^Ñ„@FYGVH')..aN(d,t,false)end end)},
{b('Ğ£...'),function()h.j[d]=t;b6(c,'j')()end}})a.bottom(a.back)end
local function aV(j)for n,w in pairs(h.o)do if not w.g and not w.a and not w.f and not w.m and(w.no or 0)<B()then h.o[n]=nil end end
for n,o in pairs(h.gone)do if o<B()-1 then h.gone[n]=nil end end
for n,o in pairs(h.v)do if o<=B()then h.v[n]=nil;if n==p.S(a.hero)then a.log(b('ĞœÑ'),b('ö JCVÒ^Ñ*')..aa.mayor(p.Cities()[n])..'.')end end end
local d=p.S(a.hero);local c=d and j.alive and f.reporter(d)
if not c then return end
local t=c.j
if an.findTrust(d,c.name)>=55 and t.r<25 then t.r=25;h.j[d]=t end
if a.Street.get().rep>=25 and D(3)==1 then t.r=C(-100,t.r-3);h.j[d]=t end
if t.r~=0 and(t.hush or 0)<B()and D(6)==1 then
if(t.paid or 0)>B()or t.r>=25 then aN(d,t,true)elseif t.r<=-25 then aN(d,t,false)end end
end
function f.news()if h.last and B()-h.last.d<7 then return b('Ğ“: ')..h.last.s end end
s.reg('owner',{reset=function()h=ax();f.at,f.sum,f.line=nil,nil,nil end,week_end=aV,extra=function()return h end,setExtra=function(u)h=ax();for n,J in pairs(u or{})do h[n]=J end end,
deal_cards=function(al)local d=p.S(a.hero);local r=d and p.Cities()[d];if not r or r.ghost then return end
al[#al+1]={b('úÑŠO*+àFÎF'),a.go('ads')}local c=f.reporter(d);if c then al[#al+1]={b('Ğ–: ')..c.name,function()f.line=nil;a.screen='press_man'end}end
end,screens={owner=ay,bid=cC,ads=cB,press_man=cF},})
end
do
local a=s.V
local V,I,C,A,R=s.math.fl,s.math.min,s.math.max,s.math.round,s.math.clamp
local b,W=a.L,a.roll
local p,aa,aL,v,aB=a.World,a.Civic,a.Items,a.Town,a.Biz
local function H(J)return b(J[1],J[2])end
local aM=36
local y={pick=nil}a.Ward=y
local bP={{'ù'},{'ídè'},{' '},{''}}local cs={{'Ğ '},{'Ğ›'},{'Ğ“'},{'÷'},{'Ğ‘õ'},{'ş'}}
local cq={{'÷'},{'Ğ—'},{'ö'},{'ı'},{'À'},{'ú'}}local cl={{'öÁ'},{'À'},{'Ğœù'},{'÷'},{'Ğ®'},{'Ğ¯'}}
function y.count(d)return v.districts(p.Cities()[d])end
local function bE(d,o)local l=y.count(d)if l<2 then return 0 end
local O=W(d*37,981,100)<=45 and 1 or 1+W(d*41,982,l-1)local w=W(d*43,983,l-1)local j=(O+w-1)%l+1
return o==O and 1 or o==j and-1 or 0
end
function y.name(d,o)local l=y.count(d)if l<2 then return b('ş')end
if o==1 then return b('Ğ¦')end
local O=bE(d,o)local cX=O>0 and cs or O<0 and cq or cl
return H(cX[(W(d*47,984,6)+o)%6+1])end
function y.kind(o)return H(bP[o]or bP[4])end
function y.of(i)return V((i-1)/aM)+1 end
function y.base(d,o)local r=p.Cities()[d]local cY=r.d and r.d.poor and r.d.poor/C(1,r.d.pop or 1)or 0.3
local J=4.2+(r.class or 1)*0.6-cY*3+bE(d,o)*3+W(d*53+o,985,3)-2
return R(A(J),1,10)end
function y.shift(d,o)return bE(d,o)*3 end
local bw={}function y.info(d,o)local P=v.plan(d)local z=bw[d..':'..o]if z and z.plan==P then return z end
z={plan=P,houses=0,works=0,land=0,police=false,smoke=0,green=0}bw[d..':'..o]=z
local L,l,a8=0,0,0
for i=(o-1)*aM+1,I(P.n,o*aM)do
local e=P[i]local c=e.t=='own'and e.o
local n=e.t=='obj'and e.open and e.k or c and c.k=='m'and not c.w and(tonumber(c.s)or c.s)or e.t
if e.t=='house'then z.houses=z.houses+1;L=L+(e.c or 5);l=l+1
elseif e.t=='obj'then z.works=z.works+1;L=L+(e.open and v.grade(d,e.k,e.u)or 2);l=l+1
elseif e.t=='ruin'then a8=a8+1;z.land=z.land+1;L=L+1.5;l=l+0.5
elseif e.t=='free'or e.t=='wood'or e.t=='field'or c and(c.k=='lot'and(not c.b or c.b~='house'and c.b~='bld')or c.k=='clear')then z.land=z.land+1
else z.works=z.works+1 end
if n==4 then z.police=true elseif n==13 or n==15 or n==18 then z.smoke=z.smoke+1 elseif n=='park'or n=='sq'or n==12 or n==9 then z.green=z.green+1 end
if c and c.k=='shop'then z.smoke=z.smoke+1 end
end
z.cond=R(A(L/C(1,l)),1,10)z.wealth=R(y.base(d,o)+I(1,z.green)-(z.smoke>=3 and 1 or 0)-(a8>=12 and 2 or a8>=8 and 1 or 0),1,10)local r=p.Cities()[d]z.safe=R(A((r.d and r.d.safe or 5)+(z.wealth-5)*0.5+(z.police and 1 or 0)),1,10)
return z
end
function y.word(K)return K>=9 and b(' ')or K>=7 and b('')or K>=5 and b('u=ç+DQT')or K>=3 and b('')or b('ÿ')end
function y.land(d,i)local o=y.of(i);return(0.7+0.06*y.base(d,o))*(o==1 and y.count(d)>1 and 1.1 or 1)end
function y.trade(m)return 0.8+0.04*y.info(m.cid,y.firm(m)).wealth end
local function bo(m)for i,e in pairs(v.own[m.cid]or{})do if e.f==m.id and e.k=='firm'then return i end end
end
function y.firm(m)if not m.id then return m.d or 1 end
local i=bo(m)if not i then v.settle(m.cid);i=bo(m)end
return R(i and y.of(i)or 1,1,y.count(m.cid))end
function y.raid(m,o)local d=m.cid
local r=p.Cities()[d]local z=y.info(d,o or y.firm(m))local aj=a.Street and a.Street.get()or{cop={},turf={}}local ag=a.Power
return a.Odds.calc(8,{{(z.wealth-5)*3,z.wealth>5 and{' '}or{'uÉ^J'}},
{((r.d and r.d.safe or 5)-5)*2,{'L+édè'}},{(ag.law(d)-5)*0.8,ag.law(d)>5 and{'DG~DJY'}or{'Ê^pW'}},{z.police and 6 or 0,{'áîw+'}},{a.Street and a.Street.heat(d)/6 or 0,{' ÿ'}},
{ag.paid(d)and-12 or 0,{'YMOwLÓùBåh'}},{ag.roofed(d)and-9 or 0,{'Ñ íİeU'}},{-(aj.turf[d]or 0)/12,{'ù '}},{((m.level or 1)-1)*2,{'y^Jà'}},
{k=4,w=-0.6},{k=6,w=-0.6},},1,60)end
function y.open(d,a2,o)local ac,m
if a2==6 and a.Under then ac,m=a.Under.openBookie(d,false,60)else ac,m=aB.openNew(d,a2,60)end
if not ac then return false,m end
a.Power.settle(aB.firms[#aB.firms],{d=o})return true
end
function y.moveCost(m)return C(20,A(aB.FORMATS[m.fmt][4]*0.25))end
function y.move(m,o)local j,l=a.person,y.moveCost(m)if j.cash<l then return false,b('øCQÔ')..a.dollars(l-j.cash)..'.'end
local av=bo(m)return s.tx(function()
if av then v.own[m.cid][av]=nil;v.touch()end
if not a.Power.settle(m,{d=o})then if av then v.own[m.cid][av]={k='firm',f=m.id};v.touch()end;a.err=b('Ğ¢]=KÅ.');return false end
j.cash=j.cash-l
a.log(b('ş'),m.name..b('*VV^òÜF')..y.name(m.cid,o)..'.')
return true
end)end
local function cK()for l,m in ipairs(aB.firms)do if y.pick and m.id==y.pick.id then return m,l end end end
local function cH()local c=y.pick
local m=c and c.id and cK()local bt=p.S(a.hero)local d=m and m.cid or bt
local r=d and p.Cities()[d]
if not c or c.id and not m or not r or r.ghost then a.screen='business';return end
local aF=aB.FORMATS[m and m.fmt or c.fmt]local bg=m and y.firm(m)a.header(m and b('Ğ ÄwÖÊÒ')or b('ö TW]Jjiİ?'),(m and m.name or b(aF[2],aF[3])..' Â· '..a.dollars(aF[4]+60))..' Â· '..p.title(r))
local l,q=y.count(d),76
for o=1,l do
local z=y.info(d,o)local aI,cf=y.raid(m or{cid=d,level=1},o)a.card(8,q,464,88,function()if not m then
a.confirm(b('úİI=pWVCÎ?'),b(aF[2],aF[3])..', '..y.name(d,o)..'. '..b('Ğ ÄwÖÊÒé=Îõ ')..aI..b('%. Ğ¦ ')..a.dollars(aF[4]+60)..'.',function()
local ac,Y=y.open(d,c.fmt,o)if ac then a.open('business',1)else a.err=Y end
end,b('ú'))elseif o==bg then a.err=b('şPEğCÍ.')elseif bt~=d then a.err=b('ÀNÜËYE&ÅFAÒézd]dè.')
else a.confirm(b('ÀNÜBÎ?'),y.name(d,o)..b('FowÖÊf')..aI..b('%é=ÎõHÀXXFVIByáO*')..a.dollars(y.moveCost(m))..'.',function()local ac,Y=y.move(m,o);if not ac then a.err=a.err or Y end end,b('À'))end
end)if o==bg then a.ink(8,q+6,6,76)end
a.bold(22,q+7,y.name(d,o)..(l>1 and o>1 and' Â· '..y.kind(o)or'')..(o==bg and b(' Â· ')or''),330,20)a.bold(360,q+5,aI..'%',102,26,true)a.text(22,q+35,b('ş ')..z.wealth..b(' Â·  ')..z.cond..b(' sL+w')..z.safe,440,17)
a.text(22,q+60,#cf>0 and a.Odds.why(cf,3)or'',440,16)q=q+94
end
q=q+6
local ag=a.Power
local cP=a.Politics.mayorCid==d
if bt==d then
a.btn(8,q,464,54,b('øMOwLÓù*')..(ag.paid(d)and b('&e^îG=')or ag.knownChief(d)==false and b('')or b('Ld[S')),function()ag.go({k='chief',back='shady'})end)
if not cP then a.btn(8,q+60,464,54,b('ĞœÑ: ')..(ag.roofed(d)and b('íİeÔÿÁ =^')..ag.roofed(d)or ag.known(d)==false and b('')or b('Ld[S')),function()ag.go({k='roof',back='shady'})end)end
q=q+124
end
if q<620 then a.wrap(b('ö Q]JjQKyF×BMõëáÿHö uV]OÃOóçjÎ.'),q,444,22,3)end
a.bottom(function()if m then a.open('business',1)else a.open('business',3)end end)
end
function y.choose(a2)y.pick={fmt=a2};a.screen='shady'end
function y.risk(m)y.pick={id=m.id};a.screen='shady'end
local function cV(e)if e.t=='own'then return e.o.k=='m'and 3 or(e.o.k=='lot'or e.o.k=='clear')and 99 or 1 end
if e.t=='obj'then return aa.private(e.k)and 4 or 2 end
if e.t=='house'then return 5 end
if e.t=='free'or e.t=='wood'or e.t=='field'or e.t=='ruin'then return 99 end
return 2
end
function y.list(d,o)local P,E=v.plan(d),{}for i=(o-1)*aM+1,I(P.n,o*aM)do
local w=cV(P[i])if w<99 then E[#E+1]={i=i,s=w,c=P[i].c or 0,k=P[i].k or 0}end
end
table.sort(E,function(g,F)if g.s~=F.s then return g.s<F.s end;if g.k~=F.k then return g.k<F.k end;if g.c~=F.c then return g.c>F.c end;return g.i<F.i end)return E
end
local function cO(d,i,e,a0)local w
if e.t=='obj'then
if not e.open then w=b('')else local N=v.grade(d,e.k,e.u);w=b('ñîOC')..v.word(N)..', '..N..'/10'end
elseif e.t=='house'then w=b('ñîOC')..v.word(e.c or 5)..', '..(e.c or 5)..'/10'elseif e.t=='own'then w=e.o.w and b('DGTF=ÎI')..e.o.w or e.o.k=='m'and b('LDG@ dè')or b('')
else w=e.t~='hall'and e.t~='park'and e.t~='church'and b('')or b('dèW')end
if a0[i]then w=w..b(' sÆÕÁŞ')end
local c=e.t~='own'and a.Owner.of(d,i)if c and not c.town then w=w..' Â· '..c.name end
return w
end
local function cI()local d=v.cid or p.S(a.hero)local r=d and p.Cities()[d]if not r then a.screen='map';return end
v.settle(d)local l=y.count(d)a.header(p.title(r)..b(': '),b('EJYFYSCBSC&Ê='))
local b8={}for o=1,l do b8[o]=y.name(d,o)end
a.tabs(b8)local o=a.filter
v.d=o
if r.ghost then a.wrap(b('Ğ—ÍIOÃjÁ.'),212,444,26);a.bottom(a.go('town'));return end
local z=y.info(d,o)a.bold(16,212,b('Ğ  ')..y.word(z.wealth)..(l>1 and', '..y.kind(o)or''),290,19)
a.btn(312,206,160,42,b('÷ â€º'),function()a.open('town_sum',1)end)a.bar(246,b('ş'),z.wealth);a.bar(272,b('ş'),z.cond);a.bar(298,b('À'),z.safe)a.text(16,327,b('Ğ–@ +Ït')..z.houses..b(' sz ÕO^')..z.works..b(' sD Å ')..z.land,448,16)
local E=y.list(d,o)local P,a0=v.plan(d),{}if d==p.S(a.hero)then a0=a.Owner.notice(d)end
local g,F=a.pager(718,#E,6)for n=g,F do
local i=E[n].i
local q=352+(n-g)*60
a.card(8,q,464,55,function()v.show(d,i);v.back=nil end)a.bold(18,q+6,v.nameOf(d,i),420,19)
a.text(18,q+31,cO(d,i,P[i],a0),420,16)a.bold(446,q+12,'â€º',22,26)end
a.bottom(a.go('town'))end
function y.show(d,o)v.cid=d;a.open('wards',o or 1)end
s.reg('ward',{reset=function()y.pick,bw=nil,{}end,screens={wards=cI,shady=cH}})
end
do
local a=s.V
local V,I,C,A,R=s.math.fl,s.math.min,s.math.max,s.math.round,s.math.clamp
local b,W=a.L,a.roll
local p,aW,U,ao=a.World,a.Hero,a.Scene,a.Week
local D=U.dice
local function H(J)return b(J[1],J[2])end
local function B()return a.elapsed or 0 end
local X={{{'ıÑ„'},160,26,1,0,{{'ÀGBBá'},{'úuf~J'},{'ıÑ„CBGÉ'},{'Ğ  '}},9},{{'ÀoàNT'},90,15,1,0,{{'ıGT~DoT'},{'Ğ—'},{'Ğ‘SÁ BV[D'},{'ÀETC M'}},2},
{{'Ğ“ù'},700,92,2,0,{{'şÁEBî'},{'÷ÉCWQ'},{'øNAR+'},{'ş~WàG[É'}},9},{{'ı'},900,120,2,1908,{{'ı'},{'şJAEp'},{'À '},{'÷Tì~U'}},23},
{{'÷ '},520,70,2,0,{{'Ğ“èêCV[D'},{'Ğ àÛrÆ+O'},{'Ğ¦hfBÖÑŠO'},{'Ğ¤'}},15},{{'À'},600,80,1,0,{{'ĞœPIBòÜ'},{'ĞœyEEJ'},{'Ğ›  '},{'ÚABLê'}},19},
{{'Ğ¤'},350,48,1,0,{{'ıZÑ„PIB'},{'Ğœ  '},{'Ğ¯  Á'},{'Ğ¦'}},8},{{'Ğ '},1100,142,3,0,{{'Ğœ õ'},{'÷ÙJ~å'},{'ĞœìBÙù'},{'úuf~ÎÒ õ'}},20},
{{'À'},140,23,1,0,{{'Ğ§Á '},{'Ğ‘  õ'},{'Ğ¢f&pT'},{'À  '}},20},{{'ıÑ„'},240,37,2,0,{{'ıÇê^BDG'},{'÷ yW]BU'},{'ıÑ„  '},{'Ğ“ '}},20},
{{'Ğœ'},320,45,1,0,{{'Ğ¥FyFê'},{'ú  '},{'öÁ  '},{'ÀXBBÊ+D'}},9},{{'Ğ‘-ù'},1900,225,3,1925,{{'Ğ[QfBVÙo'},{'÷JÒCÖÿÅe'},{'Ğ˜hNfBNÁOê'},{'ĞœPêCÑ„FEWQ'}},11},
}local h={l={}}local f={}a.Serv=f
f.KIND=X
function f.list()return h.l end
local function aJ(k,e)return(W(k.c*13+k.k*7,861+a.year*12+a.current(),4)+e*(k.c%2==0 and 1 or 3))%4 end
local function b9(k)local l=0;for M,u in ipairs(h.l)do if u~=k and u.k==k.k and u.c~=k.c then l=l+1 end end;return l end
function f.cost(k)return A(X[k.k][2]*0.6*k.v)end
function f.week(k,c5)local o,r=X[k.k],p.Cities()[k.c]local aR=I(1.5,0.55+r.class*0.17+((r.d and r.d.care or 5)-5)*0.03)local cR=a.Civic.econState(r).id
if cR=='decline'then aR=aR*0.7 end
if a.Past and a.Past.ruinLevel(k.c)>20 then aR=aR*0.45 end
local cN=({0.6,0.9,1.15,1.4})[aJ(k,k.o)+1]*(1-I(5,k.same or 0)*0.07)local c0=k.k==7 and({0.5,0.5,0.6,0.8,1,1.1,1.2,1.5,1.6,1.2,0.8,0.5})[a.current()]or 1
local S=o[3]*0.85*(0.75+k.v*0.25)*aR*cN*c0*(0.4+k.r/100)*(1+I(4,b9(k))*0.12)*(1+aW.craftLevel(a.person,o[7])/400)
if not c5 then S=S*(80+D(40))/100 end
local ah=o[3]*0.7*(0.8+k.v*0.2)+(k.m and 6+o[3]*0.1 or 0)if a.Block.has(k.c)then ah=ah*0.85 end
return A(S),A(ah)end
function f.open(n,b0)local j,d=a.person,b0 or p.S(a.hero);local o=X[n];local r=p.Cities()[d]
if r.class<o[4]then a.err=b('Ğ—ÍIÓW]MEõHøğh dè Ly.');return false end
for M,k in ipairs(h.l)do if k.c==d and k.k==n then a.err=b('Ğ¢WCRrÍIğCÅ.');return false end end
if#h.l>=30 then a.err=b('Ğ¢oùËpuO^ğCò.');return false end
if j.cash<o[2]then a.err=b('øCQÔ')..a.dollars(o[2]-j.cash)..'.';return false end
return s.tx(function()j.cash=j.cash-o[2];h.l[#h.l+1]={k=n,c=d,v=1,r=40,o=1,same=0,y=a.year,m=b0 and true or nil}
a.log(b('÷Á '),H(o[1])..', '..p.title(r)..b('*ïBiİ.'));if a.Past then a.Past.add(H(o[1])..b('*[Á ÎEtdèC')..p.title(r)..'.')end
h.i=#h.l;return true
end)end
function f.stand(k)
local j=a.person
if p.S(a.hero)~=k.c then a.err=b('ØuOCtdèC')..p.title(p.Cities()[k.c])..'.';return false end
if k.day==B()then a.err=b('÷XRfÍIğCÓ.');return false end
if j.energy<20 then a.err=b('øÔ@ QŞ.');return false end
if not ao.spend(120)then return false end
return s.tx(function()k.day=B();j.energy=j.energy-12;k.r=I(100,k.r+3)local F=1;for e=2,4 do if aJ(k,e)>aJ(k,F)then F=e end end
k.hint={m=a.year*12+a.current(),o=F}a.err=b('Úd[@BrõHö ÑZ]ÍùCCiKXVd*')..a.lower(H(X[k.k][6][F]))..'.'
return true
end)end
local function cz()return h.l[h.who or 1]end
local function cZ(l)local k=cz();if k then k.r=R(k.r+l,5,100)end end
U.ext.hrep=function(M,J)cZ(J);return b('şÖGC~puO~')..(J>0 and'+'or'')..J..'.'end
U.add({sv_rat={t={'Ğ“DIr[î'},x={'ÚuBMAKIBÏÔÊHÀÓìÎÔFÃÑÃeA.'},o={
{{'şË^~BÅ'},{hrep=6,mood=8},{'Ğ•Á KıÊJHøA=Á íXKiU.'}},{{'ÚËWAs$3'},{cash=-3,hrep=3},{'ıKP +]rõHĞ¢òI [.'}}}},
sv_debt={t={'ö '},x={'÷Ùİ^SPIU^Íù QKûpJüHúÛpÄeÔÁéUJIBBJqjŞ.'},o={{{'ÚËÁ'},{hrep=8,cash=-6,honor=1},{'øEÍIç^ÊríÁ RHıÊr1890 X.'}},{{'ÚÆæpQS'},{cash=6,hrep=-5},{'ØQ@ ÏUFDyWFÜ Õ.'}}}},
sv_insp={t={'ÀGïT'},x={'Ğ˜Z ÆÁ Mù]ELFLiP &MùFLZ]&eHÀMù DHĞ˜Z JDGh.'},o={
{{'Ğ£dDæAÁKpuO'},{hrep=2,dirt=2},{'ö CL@IÈEûÖJù[ü.'}},{{'Ğ–ËEWù'},{stress=6,hrep=5},{'øBXq=ïÌõ pßõRRÍHĞ˜J@BBUP.'}}}},
sv_star={t={'Ğ—YOZD'},x={'ØAÅY~ùFPAtqBLÆ@AOWçjQHĞ£ ï^ğCñGwP.'},o={
{{'ØİIï'},{hrep=10,mood=6},{'ú&JÄMI&D=H÷hqòIjÏõ.'}},{{'ÀDæô E+Êz'},{cash=40,hrep=-10},{'ú&ANÜ åõ BPAÖ ÑZ]Íõ.'}}}},
sv_flood={t={'Ğ¢'},x={'ÀGMEzHöXAEÿWiåFLUSPBLBVBBÆ+õ.'},o={{{'öËàDNAs$12'},{cash=-12,hrep=3},{'ĞœDN LO BDMëEpİ.'}},{{'Ğ§ '},{energy=-18,skl=1,hrep=-2},{'Ğ¢IYÊHÚZ]YÊIZJ.'}}}},
sv_rival={t={'ı'},x={'øÆtiİÈIZ×ÙWCCpuOHşCpYÍBCHĞ¥ÛàÔe]zW.'},o={{{'ÚàËtiÔBDË'},{energy=-12,hrep=7},{'Ğ§NÜ Íù ÛíÁ R]LUSP]BDMë+[h.'}},{{'÷æùh'},{cash=-15,hrep=3},{'úÛZHĞ“è Íù @ ÇJV.'}}}},
sv_wed={t={'÷'},x={'ÀGŞKíßIeq&DEPHØJHøÅAğCÒJÊFCÊQ.'},o={{{'ö'},{cash=32,energy=-25,hrep=6},{'ÀÊMBôFõá~LeJHĞ¥M@B.'}},{{'úTËrLJO'},{hrep=-1,stress=-2},{'úİqLÍ@B&VCÅ.'}}}},
})local bO={'sv_rat','sv_debt','sv_insp','sv_star','sv_flood','sv_rival','sv_wed'}local function aV(j,ab)if not j.alive then return end
local L=0
for n=#h.l,1,-1 do local k=h.l[n]local g,F=f.week(k);k.last=g-F;L=L+g-F
k.same=(k.was==k.o)and I(5,(k.same or 0)+0.5)or 0;k.was=k.o
local aG=aJ(k,k.o)k.r=R(k.r+({-2,0,1,2})[aG+1],5,(p.S(a.hero)==k.c or k.m)and 100 or C(45,k.r-2))if k.m and k.r<80 and D(3)==1 then local aw=1;for e=2,4 do if aJ(k,e)>aJ(k,aw)then aw=e end end;if D(3)>1 then k.o=aw end end
end
if L>250 then L=L-A((L-250)*0.35)end
h.sum=L
if L>=0 then j.cash=j.cash+L;if ab and L>0 then ab.earned=(ab.earned or 0)+L end
else
local a5=-L
if j.cash>=a5 then j.cash=j.cash-a5
else j.cash=0;local K=1;for n,k in ipairs(h.l)do if(k.last or 0)<(h.l[K].last or 0)then K=n end end
local k=table.remove(h.l,K);local w=H(X[k.k][1])..', '..p.title(p.Cities()[k.c])..b('*=ó]QSFpuOCpİÈ.');a.log(b('÷Á '),w);if ab then ab.stopReason=w end end
end
if a.noEvents or U.q[1]or B()<(h.next or 0)then return end
for n,k in ipairs(h.l)do if k.c==p.S(a.hero)and D(4)==1 then h.who=n;h.next=B()+28;U.push(bO[D(#bO)],{c=k.c});return end end
end
local function cD()local j,at=a.person,h.net
a.header(H(X[at][1])..b(': '),b('Ñ„@MfEô^DJ='))
a.btn(8,76,464,50,b('şzdCpuOCU'),function()local l={};for M,u in ipairs(h.l)do l[u.k]=(l[u.k]or 0)+1 end;for t=1,#X do local n=(at+t-1)%#X+1;if(l[n]or 0)>=2 then h.net=n;a.page=1;return end end end)a.text(16,136,b('Ğ¢]JqJiÔäH÷[ õ^YÔ.'),448,17)
local E,bu={},p.C(a.hero)for G,r in ipairs(p.Cities())do if not r.ghost and r.country==bu and r.class>=X[at][4]then local b2;for M,u in ipairs(h.l)do if u.c==G and u.k==at then b2=true end end;if not b2 then E[#E+1]=G end end end
local g,F=a.pager(628,#E,7)
if#E==0 then a.wrap(b('ö ÑZ^DJjfğCÜHúDMIpJOù.'),180,444,26)end
for c=g,F do local G=E[c];local r=p.Cities()[G];local q=166+(c-g)*64
a.btn(8,q,464,58,p.title(r)..' Â· '..a.Civic.econState(r).tag..' Â· '..a.dollars(X[at][2]),function()a.confirm(b('úİIÑ„@M?'),H(X[at][1])..', '..p.title(r)..'. '..a.dollars(X[at][2])..'.',function()f.open(at,G);h.i=nil end,b('ú'))end)end
a.bottom(function()h.far=nil end)end
local function ay()if h.far and h.net then return cD()end
local j,d=a.person,p.S(a.hero);local r=d and p.Cities()[d]if r and r.ghost then d=nil end
a.header(b('Ğ—'),b('ÅJÉFàÉFêVFÑ„Ä'))
a.bold(16,84,b('Ğ˜Z =Î*')..a.dollars(h.sum or 0),448,20)a.text(16,114,b('ı^Íù dè Ô[dH÷Je.'),448,18)a.tabs({b('Ğœ'),b('ú')})
local k=h.i and h.l[h.i]if a.filter==1 and k then
local o=X[k.k];local g,F=f.week(k,true)a.bold(16,210,H(o[1])..', '..p.title(p.Cities()[k.c]),448,21)a.bar(240,b('ş '),k.r,100)a.text(16,268,b('Ğ–Á]A=Îõ ')..a.dollars(g)..b('FJXf')..a.dollars(F)..(k.last and b('FÆÊ~')..a.dollars(k.last)or''),448,17)
a.bold(16,298,b('Ğ§ÃuÈæõ:'),448,18)for e=1,4 do local a3=k.hint and k.hint.m==a.year*12+a.current()and k.hint.o==e
a.btn(8,324+(e-1)*52,464,47,(k.o==e and'â— 'or'â—‹ ')..H(o[6][e])..(a3 and b(' sÑZçiß')or''),function()s.tx(function()k.o=e;return true end)end)end
a.btn(8,536,464,50,b('ÀÖIrõBs2 '),function()f.stand(k)end)a.btn(8,591,228,46,k.v>=4 and b('Ğ‘yC=åÕ')or b('ãæs')..a.dollars(f.cost(k)),function()if k.v>=4 then return end;if j.cash<f.cost(k)then a.err=b('øCQÔ=.');return end
s.tx(function()j.cash=j.cash-f.cost(k);k.v=k.v+1;return true end)end)a.btn(244,591,228,46,k.m and b('Ğ£[æäd')or b('øßIäd'),function()s.tx(function()k.m=not k.m or nil;return true end)end)local bG=A(X[k.k][2]*(0.35+k.v*0.2)*(0.5+k.r/150))
a.btn(8,641,464,42,b('ÀèËs')..a.dollars(bG),function()a.confirm(b('ÀèËpuO?'),H(o[1])..'. '..b('şõ ')..a.dollars(bG)..'.',function()s.tx(function()j.cash=j.cash+bG;table.remove(h.l,h.i);h.i=nil;return true end)end,b('À'))end)
a.bottom(function()h.i=nil end);return
end
if a.filter==1 then
if#h.l==0 then a.wrap(b('Ğ—ÍIpJQeõK&GRNHı^Íù dè Ô[d*ÕC@BÆSCõHúYWÒCpuOéJÉ dGÕ LÏõKz zFBLUëU.'),220,444,26)end
local l={};for M,u in ipairs(h.l)do l[u.k]=(l[u.k]or 0)+1;if l[u.k]==2 then h.net=h.net and l[h.net]and l[h.net]>=2 and h.net or u.k end end
local g,F=a.pager(628,#h.l,6)if next(l)and h.net and(l[h.net]or 0)>=2 then a.btn(8,562,464,54,b('÷U*iİItzd]dè'),function()h.far=true;a.page=1 end)end
for n=g,F do local u=h.l[n];local q=208+(n-g)*58
a.card(8,q,464,53,function()h.i=n end)a.bold(20,q+5,H(X[u.k][1])..', '..p.title(p.Cities()[u.c]),440,18);a.text(20,q+29,b(' ')..u.r..b(' s=Î~')..a.dollars(u.last or 0)..(b9(u)>0 and b(' Â· ')or''),440,16)end
elseif not d then a.wrap(b('úİËYEÙFCÅIõ.'),220,444,26)else
local q,E=208,{}for n,o in ipairs(X)do if a.year>=o[5]then E[#E+1]=n end end
local g,F=a.pager(628,#E,6)for c=g,F do local n=E[c];local o=X[n];do
a.btn(8,q,464,56,H(o[1])..' Â· '..a.dollars(o[2])..(r.class<o[4]and b(' sÌh dè y')or b(' Â·  ')..a.dollars(o[3])..b('/')),function()if r.class<o[4]then f.open(n);return end
a.confirm(b('ú: ')..H(o[1])..'?',p.title(r)..'. '..b('Ğ¦ ')..a.dollars(o[2])..b('HĞ‘Ü &Bäç+GC~ÙU.'),function()if f.open(n)then a.filter=1 end end,b('ú'))
end);q=q+62 end end
end
a.bottom(a.back)end
s.reg('serv',{reset=function()h={l={}}end,week_end=aV,extra=function()return h end,setExtra=function(u)h=u or{};h.l=h.l or{}end,deal_cards=function(al)al[#al+1]={#h.l>0 and b('ØuO*')..#h.l..b(' s=Î~')..a.dollars(h.sum or 0)or b('úİIÅJFàFTõFêV'),function()h.i,h.far=nil,nil;a.open('serv',#h.l>0 and 1 or 2)end}end,
screens={serv=ay},})
end
