import { execFileSync } from 'node:child_process'
import { copyFileSync, mkdirSync, mkdtempSync, rmSync } from 'node:fs'
import { tmpdir } from 'node:os'
import { join } from 'node:path'
import config from '../docs/.vitepress/config.mjs'

// Keep Typst's temporary, uncompressed copy of the web font outside the site.
const temp = mkdtempSync(join(tmpdir(), 'cuprum-font-'))
try {
  copyFileSync('docs/public/fonts/cuprum-docs.woff2', join(temp, 'pixel.woff2'))
  execFileSync('woff2_decompress', ['pixel.woff2'], { cwd: temp, stdio: 'inherit' })
  const fonts = execFileSync('typst', ['fonts', '--font-path', temp], { encoding: 'utf8' }).split(/\r?\n/)
  for (const name of ['Cuprum Docs Pixel', 'Noto Sans CJK SC', 'Noto Sans', 'Liberation Sans', 'DejaVu Sans Mono']) {
    if (!fonts.includes(name)) throw new Error(`Missing PDF font: ${name}`)
  }

  mkdirSync('docs/public/pdf', { recursive: true })
  for (const locale of Object.values(config.locales)) {
    const { lang, themeConfig: { sidebar } } = locale
    const chapters = sidebar.flatMap(group => group.items.map(({ text, link }) => {
      const route = link.replace(/^\/(en\/)?/, '')
      return { group: group.text, title: text, id: route.endsWith('/') ? route + 'index' : route }
    }))
    for (const theme of ['Copper', 'Patina']) {
      const output = `docs/public/pdf/Cuprum-${theme}-${lang}.pdf`
      console.log(output)
      execFileSync('typst', [
        'compile', '--root', '.', '--font-path', temp,
        '--input', `chapters=${JSON.stringify(chapters)}`,
        '--input', `lang=${lang}`, '--input', `theme=${theme}`,
        'pdf/manual.typ', output
      ], { stdio: 'inherit' })
    }
  }
} finally {
  rmSync(temp, { recursive: true, force: true })
}
