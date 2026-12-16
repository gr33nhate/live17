#!/usr/bin/env python3
"""Takes the README screenshots in both languages: docs/img/ru and docs/img/en.

Run it after build.py:  .venv/bin/python tools/readme_shots.py
Every picture comes from the emulator in a clean temporary folder, saves are not touched.
"""
import pathlib
import sys
import tempfile

ROOT = pathlib.Path(__file__).resolve().parent.parent
sys.path.insert(0, str(ROOT / 'tools'))
import web_sim  # noqa: E402

STEPS = r"""
CHEAT new 3 1955
EVAL local V=App.V; V.Story.s=nil V.Story.pending=false V.noEvents=true V.person.cash=940 for k in pairs({judge=1,fight=1,shelf=1,burgle=1,run=1,command=1}) do V.Rules.seen[k]=1 end local b for i,t in ipairs(V.World.Cities()) do if not t.ghost and (not b or t.pop>V.World.Cities()[b].pop) then b=i end end V.hero=V.World.cityHex(b); V.center=V.hero V.sel=V.hero V.Transit.syncHere(); V.layerKey=nil V.screen='map'
SHOT map
EVAL local V=App.V; local c=V.World.S(V.hero) V.Town.show(c) V.screen='town'
SHOT plan
EVAL local V=App.V; local c=V.World.S(V.hero) V.Items.startLease(c,'room') V.Items.syncHousing() V.Jobs.apply(V.Jobs.listVacancies(c,1,true)[1]) V.open('hero',1)
SHOT hero
EVAL App.V.open('jobs',1)
SHOT jobs
EVAL local V=App.V; V.person.cash=640000 local c=V.World.S(V.hero) V.Biz.openNew(c,4,V.Biz.start(4),nil,false,1) local f=V.Biz.firms[1] f.workers=40 f.hc=40 V.open('business',1)
SHOT business
EVAL App.V.screen='law_code'
SHOT code
EVAL App.V.person.cash=940 App.V.person.energy=90 App.V.hour=8 App.V.Ring.start(3,0) App.V.Ring.get().f.pose=2 App.V.Ring.act(2)
SHOT fight
EVAL App.V.Ring.yield()
EVAL local V=App.V V.Hands.gig('judge',{id='jury',lv=1,back='gigs'}) local c=V.Hands.cur c.seenHow=1 for k=1,2 do V.Hands.G.judge.ask(c,k) end
SHOT court
EVAL local V=App.V V.Hands.cur=nil V.Hands.gig('shelf',{id='shelf',c=1,lv=1,dark=1}) V.Hands.cur.seenHow=1
SHOT shelf
EVAL local V=App.V V.Hands.cur=nil V.Hands.gig('command',{id='front',lv=2,back='front',hard=1}) V.Hands.cur.seenHow=1
SHOT war
EVAL local V=App.V V.Hands.cur=nil local R,J=V.Runs,V.Jobs for cid,t in ipairs(V.World.Cities()) do if not t.ghost then J.current={cid=cid,roleId=32,craftId=19,posTitle='x',tier=2,employer='y',basePay=40,weeklyPay=40,hireDay=-40,shiftsDone=0,weeksWorked=9,load=2,lastShiftDay=-1} V.hero=V.World.cityHex(cid) V.Transit.syncHere() local o=R.offers() if o[1] then R.start(o[1]) V.screen='run' break end end end
SHOT run
EVAL local V=App.V V.Runs.cur=nil V.Street.enter(2,V.World.S(V.hero),2,1) local h=V.Street.get().h V.Street.step(V.Street.near(h,h.at)[1]) V.screen='burgle'
SHOT house
"""


def shoot(lang):
    out = ROOT / 'docs' / 'img' / lang
    out.mkdir(parents=True, exist_ok=True)
    with tempfile.TemporaryDirectory() as tmp:
        sd = pathlib.Path(tmp) / 'sd'
        sd.mkdir()
        (sd / 'lang.txt').write_text(lang)
        game = web_sim.LuaBridge(sd)
        for line in STEPS.strip().splitlines():
            if line.startswith('SHOT '):
                state = game.cmd('DRAW')
                web_sim.render_ops_to_image(state['ops']).save(out / (line[5:] + '.png'), optimize=True)
                print(lang, line[5:], state['screen'])
            elif game.cmd(line).get('screen') == 'error':
                raise SystemExit('error on: ' + line)
        game.cmd('QUIT')


for lang in ('ru', 'en'):
    shoot(lang)
