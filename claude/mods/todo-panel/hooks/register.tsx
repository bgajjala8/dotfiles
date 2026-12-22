import { atom, read, update } from 'claude-code'
import type { Engine, Register } from 'claude-code'

const PANE = 'todo'
const text = atom({ plugin: 'todo-panel', key: 'text' } as const, '', { shape: 'text-1' })
const BOX = /^(\s*)(?:\d+\.|[-*])\s*\[( |x|X)\]\s*(.*)$/

type Line =
  | { kind: 'head'; label: string }
  | { kind: 'item'; n: number; isDone: boolean; label: string }

function parse(src: string): Line[] {
  const out: Line[] = []
  let n = 0
  for (const raw of src.split('\n')) {
    const h = raw.match(/^#{1,6}\s+(.*)$/)
    if (h) { out.push({ kind: 'head', label: h[1] }); continue }
    const m = raw.match(BOX)
    if (m) out.push({ kind: 'item', n: ++n, isDone: m[2] !== ' ', label: m[3] })
  }
  return out
}

let path = ''
let seen = -1

async function load($: Engine) {
  if (!(await $.fs.exists(path))) { await update($, text, () => ''); return }
  const { mtimeMs } = await $.fs.stat(path)
  if (mtimeMs === seen) return
  seen = mtimeMs
  const src = await $.fs.read(path)
  await update($, text, () => src)
}

export const register: Register = on => {
  on('session.start', async ($, e, next) => {
    path = `${await $.env.get('HOME')}/todo.md`
    await $.command.register({
      name: 'todo',
      description: '/todo <text> adds · done <n> · undo <n> · remove <n> · close (several ok: done 3 4)',
    })
    await load($)
    $.clock.every(1500, () => load($))
    void $.ui.open({ id: PANE, title: 'To-Do' })
    return next(e)
  })

  on('command.run', { command: 'todo' }, async ($, e) => {
    const args = e.args.trim()
    if (/^(close|hide)$/i.test(args)) {
      await $.ui.close({ id: PANE })
      return { text: 'To-Do pane closed. /todo opens it again.' }
    }
    const src = (await $.fs.exists(path)) ? await $.fs.read(path) : '# To-Do\n'
    const lines = src.split('\n')

    const mark = args.match(/^(done|undo|remove|rm|delete)\s+([\d\s,]+)$/i)
    const add = mark || args === '' ? null : (args.match(/^add\s+(.+)$/i) ?? [args, args])
    let note = 'To-Do pane opened.'

    if (add) {
      const at = lines.findIndex(l => /^#{1,6}\s+done\b/i.test(l))
      const row = `- [ ] ${add[1].trim()}`
      if (at === -1) lines.push(row)
      else lines.splice(at > 0 && lines[at - 1] === '' ? at - 1 : at, 0, row)
      note = `Added: ${add[1].trim()}`
    } else if (mark) {
      const verb = mark[1].toLowerCase()
      const wants = [...new Set(mark[2].split(/[\s,]+/).filter(Boolean).map(Number))]
      const index: number[] = []
      lines.forEach((l, i) => { if (BOX.test(l)) index.push(i) })
      const missing = wants.filter(n => n < 1 || n > index.length)
      if (missing.length) return { text: `No item ${missing.join(', ')}.` }
      const at = wants.map(n => index[n - 1])
      if (verb === 'done' || verb === 'undo') {
        const box = verb === 'done' ? 'x' : ' '
        for (const i of at) lines[i] = lines[i].replace(/\[( |x|X)\]/, `[${box}]`)
        note = `${verb === 'done' ? 'Done' : 'Undone'}: ${wants.join(', ')}`
      } else {
        const gone = at.map(i => lines[i].match(BOX)![3])
        for (const i of [...at].sort((x, y) => y - x)) lines.splice(i, 1)
        note = `Removed: ${gone.join(' · ')}`
      }
    }

    if (add || mark) {
      await $.fs.write(path, lines.join('\n'))
      seen = -1
      await load($)
    }
    await $.ui.open({ id: PANE, title: 'To-Do' })
    return { text: note }
  })

  on('ui.render', { component: 'Pane', requestId: PANE }, async ($, e) => {
    const { Box, Text } = $.ui.resolve(e)
    const rows = parse(await read($, text))
    const items = rows.filter(r => r.kind === 'item') as Extract<Line, { kind: 'item' }>[]
    const left = items.filter(r => !r.isDone).length

    if (items.length === 0) {
      return <Box flexDirection="column"><Text dimColor>No to-dos. Try: /todo add something</Text></Box>
    }
    return (
      <Box flexDirection="column" gap={0}>
        <Text bold>{left} left · {items.length - left} done</Text>
        {rows.map(r =>
          r.kind === 'head' ? (
            <Box marginTop={1}><Text bold color="claude">{r.label}</Text></Box>
          ) : (
            <Text dimColor={r.isDone} strikethrough={r.isDone}>
              {r.isDone ? '☑' : '☐'} {String(r.n).padStart(2)}. {r.label}
            </Text>
          ),
        )}
      </Box>
    )
  })
}
