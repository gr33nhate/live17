from test import lua,src
from PIL import Image,ImageDraw,ImageFont
from functools import lru_cache
@lru_cache(None)
def font(n):
 for name in ('DejaVuSans.ttf','/System/Library/Fonts/Supplemental/Arial.ttf','Arial.ttf','arial.ttf'):
  try:return ImageFont.truetype(name,int(n))
  except OSError:pass
 raise RuntimeError('Install DejaVu Sans or Arial')
im=Image.new('L',(480,800),255)
d=ImageDraw.Draw(im)
l=lua.globals()
l.measure=lambda s,n:round(font(n).getlength(s))
l.label=lambda x,y,s,n:d.text((x,y),str(s),fill=0,font=font(n))
l.rect=lambda x,y,w,h,f:d.rectangle((x,y,x+w-1,y+h-1),fill=(255 if f.color==0 else 0) if f and f.fill else None,outline=None if f and f.fill else 0)
l.line=lambda x,y,u,v:d.line((x,y,u,v),fill=0)
l.clear=lambda:d.rectangle((0,0,479,799),fill=255)
lua.execute('''
db={}
ctx={storage={read=function(_,k) return db[k] end,write=function(_,k,v) db[k]=v end},fonts={size=function(_,n) return {n=n,measure=function(_,s) return measure(s,n) end} end},invalidate=function() end}
canvas={clear=function() clear() end,rect=function(_,x,y,w,h,t) rect(x,y,w,h,t) end,line=function(_,x,y,u,v) line(x,y,u,v) end,text=function(_,x,y,s,f) assert(f,s) label(x,y,s,f.font.n) end}
ctx.fonts.small=ctx.fonts:size(20)
function click(x,y) on_input(ctx,{type="pointer",phase="down",x=x,y=y}) on_input(ctx,{type="pointer",phase="up",x=x,y=y}) end
''')
lua.execute(src+'''
function view() on_draw(ctx,canvas) assert(not err,err) return screen,sel,seed,season,ru end
function reload() seq=0 on_load(ctx) end
''')

import tkinter as tk
from PIL import ImageTk
from pathlib import Path
from os import chdir
store=Path.home()/'.life17-atlas'
store.mkdir(exist_ok=True)
l.ctx.storage.read=lambda _,k: (store/k).read_text() if (store/k).exists() else None
l.ctx.storage.write=lambda _,k,v: (store/k).write_text(v)
l.on_load(l.ctx)
root=tk.Tk()
root.title('Life17 Atlas 1.1')
scale=min(1,(root.winfo_screenheight()-110)/800)
size=(round(480*scale),round(800*scale))
label=tk.Label(root,bd=0,highlightthickness=0)
label.pack()
def update():
 l.view()
 label.photo=ImageTk.PhotoImage(im.resize(size))
 label.configure(image=label.photo)
def event(e,phase):
 l.on_input(l.ctx,lua.table_from(dict(type='pointer',phase=phase,x=round(e.x/scale),y=round(e.y/scale))))
 if phase=='up':update()
root.bind('<ButtonPress-1>',lambda e:event(e,'down'))
root.bind('<ButtonRelease-1>',lambda e:event(e,'up'))
update()
root.mainloop()
