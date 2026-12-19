import { createHash } from 'node:crypto'
import { readFileSync, writeFileSync } from 'node:fs'
import { fileURLToPath } from 'node:url'

const root = new URL('../', import.meta.url)
const read = path => readFileSync(new URL(path, root), 'utf8').replace(/\r\n/g, '\n')
const files = []
const loader = read('Loader.lua').replace(
  /\{ "(\w+)", "([A-Za-z0-9 ]+\.lua)", "[a-f0-9]*" \}/g,
  (_, name, file) => {
    const source = read('Cracked Version/' + file)
    const digest = createHash('sha256').update(source).digest('hex')
    if (files.some(item => item.name === name)) throw Error('Duplicate module ' + name)
    files.push({ name, source })
    return '{ "' + name + '", "' + file + '", "' + digest + '" }'
  },
)

const required = ['Main', 'Intro', 'UI', 'Hub', 'Free', 'FreeRadio', 'Delux', 'ClickTeleport', 'FreeCam', 'Telekinesis']
if (files.length !== required.length || required.some(name => !files.some(file => file.name === name))) {
  throw Error('Incomplete Loader.lua manifest')
}
const bundle = [
  'local modules = {}',
  ...files.map(({ name, source }) =>
    '\nmodules.' + name + ' = function(...)\n' + source.trimEnd() + '\nend'),
  '\nreturn modules.Main(modules)\n',
].join('\n')

for (const [file, content] of [['Loader.lua', loader], ['SanderXY.lua', bundle]]) {
  if (process.argv.includes('--check')) {
    if (content !== read(file)) throw Error(file + ' is out of date. Run node tools/build.mjs.')
  } else {
    writeFileSync(new URL(file, root), content)
  }
  console.log(fileURLToPath(new URL(file, root)))
}
