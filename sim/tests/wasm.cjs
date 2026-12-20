// Run the same tests with 32-bit pointers. Uses the Wasmoon version of the web game.
const fs = require('node:fs')
const { LuaFactory } = require(process.env.WASMOON || 'wasmoon')

async function run() {
  const [, , test, count] = process.argv
  if (!['ui', 'memory', 'reader'].includes(test) || (test !== 'reader' && !/^[1-9]\d*$/.test(count))) {
    throw Error('Usage: node sim/tests/wasm.cjs ui 5000 | memory 60 | reader')
  }
  const factory = new LuaFactory()
  for (const path of ['tools/font_widths.lua', 'tests/pkg.lua', 'sim/tests/fake.lua',
    'sim/tests/strict.lua', 'sim/tests/heap.lua', 'sim/tests/' + test + '.lua']) {
    await factory.mountFile('/' + path, fs.readFileSync(path))
  }
  const pkgDir = process.env.SIM_PKG || 'sim/pkg'
  const codeParts = fs.readdirSync(pkgDir).filter(n => /^c\d+\.lua$/.test(n))
  const data = fs.readdirSync(pkgDir + '/data').filter(n => n.endsWith('.txt')).map(n => 'data/' + n)
  for (const name of [...codeParts, 'index.lua', ...data]) {
    await factory.mountFile('/sim/pkg/' + name, fs.readFileSync((process.env.SIM_PKG || 'sim/pkg') + '/' + name))
  }
  const lua = await factory.createEngine()
  try {
    lua.global.set('limitOverride', process.env.MEM_MAX || '')
    await lua.doString(`
      assert(string.packsize('T')==4)
      arg={"${count}"}
      local opts={SIM_PKG="sim/pkg", PLACE="3", NATIONS="6", MEM_MAX=limitOverride}
      os.getenv=function(k) return opts[k] end
      os.exit=function(x) assert(x==0,"test failed") end
    `)
    await lua.doFile('/sim/tests/' + test + '.lua')
  } finally {
    lua.global.close()
  }
}

run().catch(error => {
  console.error(error.message)
  process.exitCode = 1
})
