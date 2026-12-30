# What is new in LifeSim

**English** · [Русский](CHANGES.ru.md)

Changes by version, from 0.28.0 on. Developer notes are in [arch/95-simulator.md](arch/95-simulator.md).

## New in 1.1.0

- The game speaks Vietnamese. Choose it on the start screen or in the menu; a reader set to Vietnamese opens the game in it.
- People in Vietnamese call the hero by age and kinship: anh or chị, con, bác, cụ. The story itself says bạn.
- The small lines of Vietnamese stand wider: capitals there carry two marks one above the other.
- A name with Vietnamese tones is typed with the reader's own keyboard, button Hệ thống.
- English and Spanish: five labels no longer run off the screen in the reader's own letters.
- A business page no longer speaks of "the class of 1890" in later decades.

## New in 1.0.0

The release version. A test lived thirty lives in five languages, up to eight years each; everything it found is mended.

**Life**
- In prison and in the army the pages of free people wait: business offers, disasters, park works, town alarms, blackmail in the street. A share in a friend's business does not end behind the hero's back.
- Mother and father have the hero's surname.
- The first frosts come in September and October, the harvest and the watermelon in summer and early autumn.
- Health never stands above its limit on the day after a birthday.
- "Grumbler" can only be given from thirty on; a young worker no longer finds a mistake "ten years old".
- Sums said in words ("three dollars") that did not match what was paid are gone.

**Words**
- Ages and terms in Russian: "1 год", "22 года", not "1 лет". No double point after "3 мес.".
- Town and business names in Russian stand in the right case; women are "подруга" and "знакомая".
- The diary no longer shows `{m}` instead of a sum, nor "the year nil".
- The town treasury's book names every line: thefts, gifts, schools and courses, hospitals and shelters.

**Screen**
- On the way: the headline does not run onto the squares left, a bicycle, cart, motorcycle or boat is drawn as itself and not as a lorry.
- On the map: town names keep clear of the buttons at the side and fit their plates.
- Head of every screen: a long town or post no longer touches "Day".
- Signs on the town plan do not lie on each other. "Legacy" and "Will" stand once on the family page.
- The student in glasses wears glasses, and one opponent has one face in all three kinds of fights.
- With the reader's own large letters: house, prison and shop cards fit, and a description may take two lines.

## New in 0.36.2

- The "5 km" scale label is gone from the map.
- The `crawl` test with `CRAWL_TIMERS=1` waits for the timers on every screen. That way it reaches the journey film and the days of work, which a plain crawl never does: 6000 taps, 0 failures.
- `crawl` now opens the town screen by its real name, `place` instead of the non-existent `town`. The earlier "attempt to call a nil value" was the test's own error, not the game's.

## New in 0.36.1

- Fixed the 0.36.0 crash on the reader: "App timed out and closed, on_draw c2.lua:1300". The map picture was made whole inside one draw, up to 2.5 million Lua steps, and `ctx.budget:extend` does not give more time inside `on_draw`.
- The picture is now made in four steps, each in its own call between frames: the land as strokes, half the strokes onto the canvas, the other half, the BMP. The heaviest step on the largest world is about a million steps. Meanwhile the screen says "Drawing the map…". A frame with a ready map costs about 50 thousand steps.
- The `ui` and `crawl` tests no longer give `on_draw` 8 million steps after `extend`; it is held to 1.5 million, as on the reader. `raster.lua` checks every step in every town of the largest world; `reader.lua` waits for the steps and holds every call to 1.5 million.
- Checked on a computer; still to be checked on the reader.

## New in 0.36.0

- The map is drawn as one picture. The game draws it point by point in memory, packs a BMP and shows it with one `g:image`; probe 1.3 confirmed this on the reader. The limit of about 1024 commands a frame no longer touches the map, so the land is no longer cut. A map frame is now about 140 commands instead of 500-650.
- Town names, the hero's mark and the outline of the chosen hex are drawn on top of the picture. A tap on a hex outlines it without redrawing the map.
- A swipe costs about a second more: about a million Lua steps go into drawing the points. The journey film moves every half second, so it is drawn as lines, as before.
- If the reader cannot decode the picture, the map is drawn as lines for the rest of the session. So it is in the web version and the emulator.
- The outline of the chosen hex is now always three rings; a loop over fractions gave two on a computer and three on the reader.
- On the Hero screen the line under each stat no longer runs into the minus button and the scale. The reader's font is wider than the emulator's, so the line is now measured by the reader's own font and goes to a second, smaller line when it must.
- New tests: `raster.lua` checks the point drawing against a reference, `create.lua` checks the Hero screen with a font up to 30% wider; `reader.lua` checks the picture map. Both new tests run when the package is built.
- Checked on a computer; still to be checked on the reader.

## New in 0.35.4

- Towns on the map no longer change when tapped. When the map ran short, some towns were drawn as plain signs, but the chosen hex always got its woodcut, so a tap seemed to "improve" the sign. On the reader this happened after every refusal, when the map gets lighter. Now towns are drawn before the land and always as woodcuts; a shortage costs trees and hills. Plain signs are left only for when even the towns do not fit, and then they are chosen for the whole view at once.
- In the shop the line about a thing is three pixels higher and no longer touches the top of Sell and Buy.
- A word wider than the line, such as a file path in the error log, is now cut letter by letter and stays on the screen.
- The crawl over every button (`crawl.lua`) now checks on each frame that no text runs out of its plate or button, onto other text, or off the screen.
- Checked on a computer; still to be checked on the reader.

## New in 0.35.3

- The map no longer closes the game. On the reader a few swipes led to `limit_exceeded` and then "App timed out and closed". On the reader's refusal the map dropped itself and was rebuilt in the middle of a frame. A second refusal became an error, and the rebuilding was long work the watchdog closes the app for.
- Now a refusal just stops the map for that frame. What is drawn stays, only the last bits of land are lost. The next picture is a quarter lighter, and one new frame brings back the buttons over the map. This repeats until the map fits, down to a floor.
- The card under the map, with Set out or Into town, is now drawn before the land.
- Checked on a computer; still to be checked on the reader.

## New in 0.35.2

- Older saves open with the detailed map even when the lightweight map was previously enabled. Other layer preferences are preserved.
- Country borders, mountains and tracks use fewer drawing commands. The world overview builds coastlines in batches and the local map reuses memory for trees.
- All five navigation icons have been redrawn. Location cards and primary buttons, including Set out, now have a single bold outline.

## New in 0.35.1

- Removed the marks at hex corners. The selected hex, routes and country borders remain visible.
- Engraved settlements, groves, hatched slopes and ploughed fields are back on the lightweight map. Trees and grass are spaced further apart and the coast uses fewer lines.
- The map stores just the position of each grass tuft and a single copy of each visible town engraving. This reduces the memory needed for detailed maps.

## New in 0.35.0

- Layers now offers a lightweight map with settlement silhouettes and simpler terrain. The detailed map is still the default. Layer controls also apply to the world overview.
- When building the detailed map runs out of memory, the game discards the partial drawing and tries the lightweight map once. A rejected polyline due to a drawing limit requests a fresh frame. Your map style and layers are saved with your life.
- Map strokes and fills stay between the panels. Roads and coastlines use fewer temporary tables.
- Tested in emulation. Physical reader testing is pending.

## New in 0.34.4

- Part of the menu no longer vanishes on the map. The top bar and the bottom bar's labels and pictures are now drawn before the map. The reader draws about 1024 commands a frame and silently drops the rest. The menu used to come last, from about command 780, and was lost first. Now it starts at command 85, and a shortage costs the last bits of land.
- Checked on a computer; still to be checked on the reader.

## New in 0.34.3

- The large map still has 24 towns. The generator releases temporary data earlier and family choices are built on demand.
- If a line read fails, the game loads a small block of text or data. A retry after a memory error no longer indexes an empty `all` field.
- The game draws the dock icons before map details. This still needs testing on the reader.
- Skill gains, pay bonuses and the displayed trade now agree at the police station, post office, stadium and inn. Previously earned skills are preserved.
- Rental previews share the settlement formula. Events share Russian name inflections.

## New in 0.34.2

- The game loads the code in 13 parts. Smaller parts near the end leave more memory for the parser.
- The game keeps the chapters of the current story in memory and reads building plans, portrait details and career specializations on demand.
- Screen preparation and world generation errors reach `simlog.txt`. A failed generation returns to the menu and the game skips saving the unfinished world on exit.
- Tested on desktop Lua and WebAssembly. Testing on the reader is still pending.

## New in 0.34.1

- The game should no longer stop with "not enough memory" when it opens on the reader. The code lies in nine files read one after another, with memory cleared after each. Before, the whole code was parsed as one file and the parser's leftovers piled up to the end. On a computer the peak at the start went from 4082 to 3747 KB; 0.33.1 had 4053 KB.
- Game data moved to a file of its own in the data bank, and local names in the code are shorter.
- Not yet checked on the reader.

## New in 0.34.0

- The map, town plan, district overview and building cards use the same district names. Tap a district in the overview to open its plan. Home, work and property links now select the right district. Existing names survive town growth.
- Opening or closing a shop immediately affects local services and nearby property prices. Five household stories now share the same rules and cooldown in your own home and your parents’ home.
- Choose One month in Week plan. After a pause, choose the remaining days to keep one report of income, expenses, shifts and changes in health and mood. Pause rules can allow doctor visits for mild illness using cash above your reserve and skip minor errands without follow-ups. Both settings start off.
- Overview shows alerts, the closest promise deadline, a 28-day budget forecast and six recent reports. Shortcuts lets you repeat four recent actions or pin two to your home screen.
- Acquaintances get promoted, start families and share food. A colleague may become your supervisor. Honesty, ambition, empathy, risk tolerance, discipline and the need for approval grow out of past decisions and experience and affect your choices and odds.
- Skilled wages rise when a town is short of workers. Similar businesses compete for income. Inherited firms gain a family bonus. The bank considers combined loan payments. Five consecutive missed payments can lead to bankruptcy after collection.
- The family tree includes siblings and records succession. Children may inherit expertise and a predisposition to illness. Unequal shares can lead to an inheritance dispute.
- Open Memory and version in Overview to check Lua memory and the error log.

## New in 0.33.1

The game now writes saves in smaller batches and uses less memory for maps, buildings and portraits. Install the complete 0.33.1 package. The translation index format has changed.

## New in 0.33.0

- Added 350 situations in English and Russian. Doctors and teachers face different problems, school-age children need help and mayors answer to voters. Skills, past decisions and relationships affect your odds.
- 80 choices can have consequences 2–30 weeks later. Check the countdown under Affairs → Home, family, people → Duties and read the outcome in your diary.
- Set event frequency in the menu. Routine requests, work decisions and holiday invitations repeat less often on Normal. Urgent events and debts keep their own deadlines.
- On the first two difficulty levels, a well-fed character with shelter has a better chance of recovering from serious illness in towns without a hospital.

## New in 0.32.0

- Open Biography and Mentors from Character. Three lessons with one professional make them your mentor. Train an apprentice in five sessions. Three months later they may return with an order and become a partner, a peer or a rival.
- Find keepsakes and the family library at home or in your bag. Shelve a book from the shop and read it three times to discuss it with contacts. Studying Home doctor can help when you can only afford one of two bills for family care and tuition.
- Books and keepsakes still in the family pass to your heir. You can also sell or give away keepsakes. Travel joins the list of hobbies.
- After a move, local contacts help you settle in and find a job. Districts show cleanliness, prestige and local services. Rent quotes reflect the actual building.
- Eight new historical events affect daily life. A bank run restricts credit, while motor transport makes travel cheaper.
- Raises apply to shifts worked. Fixed a duplicate Monday payment.

## New in 0.31.0

- Work now has a team and 30 specializations. Pick a specialty after 12 shifts in a field. Colleagues remember favours and grudges, which affect promotion.
- Choose one of five parenting styles on each child's page. Use the family will to split savings and cash. Your playable heir keeps the home and firms.
- Find Stories and Hobbies under Affairs. Each of the 15 stories takes three decisions. Skills, reputation and earlier choices affect the outcome. Add a favourite from ten hobbies to your routine.
- Overtime raises stress and can lead to burnout. Take days off, enjoy a quiet evening or practise a hobby.
- Set optional weekly spending in eight categories in your personal budget. Payments respect the cash reserve.
- Fixed pay rounding over six shifts, multiple loans from one person and promise reminders.

## New in 0.30.0

Pay depends on the trade: an electrician earns more than a waiter, a miner more than a shop hand. The hero now has secrets. A witness to a theft or a colleague you blamed may come to blackmail you: pay, persuade, threaten or confess. With no witness, word can still leak. Promises have a date: repay a loan, come to a friend's wedding. A week before, the game reminds you, and people remember a broken word. All dates are on the Duties page under Affairs. The heir takes half of the family's good or bad name, and the last page of a life gives it a title.

## New in 0.29.0

Who the hero is now shapes the life. A risky choice checks the qualities it needs: strength, dexterity, wits, charm, and what grows over a life, such as composure, observation and authority. The button names the chance in words; afterwards you see what helped and what hindered. Tiredness, an injury or a heavy heart get in the way.

There are 16 new life situations: a fire, a drowning man, a fight in an alley, a lost purse, a machine at work, a strike, a bribe and more. They come only to the hero they fit: night work for the poor, a "sure thing" for the well-off, an old comrade for the veteran. Each has several ways out, some only for a given trade.

People remember what you did for them. The child you saved, the colleague you blamed, the witness of a theft: each has trust, respect, gratitude, fear and resentment. Months or years later a grateful one offers you work or sends money; a wronged one talks about you in town and stands in your way when you apply for a post. A child whose schooling you paid for grows up a doctor or a teacher.

The Character page (on the Skills tab) gathers the qualities, character traits, 19 skills, 36 features and what ten circles of society think of you: workers, police, officials, the press and others. Word of a deed reaches them only after a while.

## New in 0.28.0

Choose difficulty when creating a world. The hero page shows the current objective and shortcuts for the situation. Open Week plan to schedule activities by weekday, set pause rules and choose a savings target. Budget tracks the last 28 days of transfers and links to the next pay forecast.

Use the chart on the map to compare towns. Open Work for your trade’s special action. Fate shows how deeds affect your character. The family page keeps a record of inheritance. A year after a town project, look for its results in the paper.

Older saves use Simulation difficulty. Spending records and local shift counts start when you upgrade.
