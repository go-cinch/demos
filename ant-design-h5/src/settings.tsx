import {
  createContext,
  useContext,
  useEffect,
  useLayoutEffect,
  useMemo,
  useState,
  type ReactNode,
} from 'react'
import { readStored, writeStored, type Label, type Mode } from './data'
import { brandLogoUrl } from './lib/brand'
import colorMap from './palettes.json'

export const palettes: Record<string, typeof colorMap.orange> = colorMap
const key = 'relay-mobile:preferences'
const defaults = {
  locale: 'zh-CN',
  zone: 'Asia/Shanghai',
  mode: 'dark' as Mode,
  palette: 'orange',
  radius: 0,
  font: 16,
}
type Preferences = typeof defaults

function validZone(zone: unknown) {
  if (zone === 'system') return true
  if (typeof zone !== 'string') return false
  try {
    new Intl.DateTimeFormat('en', { timeZone: zone })
    return true
  } catch {
    return false
  }
}
function readSettings(): Preferences {
  const saved = readStored<Partial<Preferences>>(key, {})
  return {
    locale: saved.locale === 'en-US' ? saved.locale : defaults.locale,
    zone: saved.zone && validZone(saved.zone) ? saved.zone : defaults.zone,
    mode:
      saved.mode && ['light', 'dark', 'system'].includes(saved.mode)
        ? saved.mode
        : defaults.mode,
    palette:
      saved.palette && Object.hasOwn(palettes, saved.palette)
        ? saved.palette
        : defaults.palette,
    radius: [0, 4, 8, 12, 16].includes(Number(saved.radius))
      ? Number(saved.radius)
      : defaults.radius,
    font:
      saved.font &&
      Number.isInteger(saved.font) &&
      saved.font >= 15 &&
      saved.font <= 22
        ? saved.font
        : defaults.font,
  }
}

const media = window.matchMedia('(prefers-color-scheme: dark)')
const masks = {
  dark: {
    ink: '#edeee7',
    muted: '#adb0aa',
    surface: '#1d1e1d',
    line: '#3a3c39',
    'accent-ink': '#161717',
  },
  light: {
    ink: '#181b19',
    muted: '#595d57',
    surface: '#fffef9',
    line: '#cecfc5',
    'accent-ink': '#ffffff',
  },
}
export const systemZone =
  Intl.DateTimeFormat().resolvedOptions().timeZone || 'UTC'

function usePreferences() {
  const [prefs, setPrefs] = useState(readSettings)
  const [systemDark, setSystemDark] = useState(media.matches)
  useEffect(() => {
    const changed = (event: MediaQueryListEvent) => setSystemDark(event.matches)
    media.addEventListener('change', changed)
    return () => media.removeEventListener('change', changed)
  }, [])
  const mode =
    prefs.mode === 'system' ? (systemDark ? 'dark' : 'light') : prefs.mode
  const [bg, accent, soft] = palettes[prefs.palette][mode]
  const logoUrl = useMemo(() => brandLogoUrl(accent), [accent])
  const zone = prefs.zone === 'system' ? systemZone : prefs.zone
  const en = prefs.locale === 'en-US'
  const t = (zh: string, english: string) => (en ? english : zh)
  const label = (text: Label) => t(...text)
  const update = (change: Partial<Preferences>) =>
    setPrefs((previous) => ({ ...previous, ...change }))
  useLayoutEffect(() => {
    const root = document.documentElement
    root.dataset.mode = mode
    root.dataset.theme = mode + '-' + prefs.palette
    root.dataset.prefersColorScheme = mode
    root.lang = prefs.locale
    const vars = {
      ...masks[mode],
      bg,
      accent,
      soft,
      radius: prefs.radius + 'px',
      'font-base': prefs.font + 'px',
      'pref-scheme': mode,
    }
    Object.entries(vars).forEach(([name, value]) =>
      root.style.setProperty('--' + name, value),
    )
    document
      .querySelector('meta[name="theme-color"]')
      ?.setAttribute('content', bg)
    document.title = t('Relay · 移动管理台', 'Relay · Mobile console')
    writeStored(key, prefs)
  }, [prefs, mode, bg, accent, soft])
  useLayoutEffect(() => {
    document
      .querySelector<HTMLLinkElement>('link[rel="icon"]')
      ?.setAttribute('href', logoUrl)
  }, [logoUrl])
  const formatters = useMemo(
    () => ({
      numeric: new Intl.DateTimeFormat('en-GB', {
        timeZone: zone,
        year: 'numeric',
        month: '2-digit',
        day: '2-digit',
        hour: '2-digit',
        minute: '2-digit',
        second: '2-digit',
        hourCycle: 'h23',
      }),
      day: new Intl.DateTimeFormat(prefs.locale, {
        timeZone: zone,
        month: 'long',
        day: 'numeric',
      }),
    }),
    [zone, prefs.locale],
  )
  function format(
    stamp: string | number,
    kind: 'time' | 'day' | 'datetime' | 'key' = 'time',
  ) {
    const date = new Date(stamp)
    if (kind === 'day') return formatters.day.format(date)
    const p = Object.fromEntries(
      formatters.numeric
        .formatToParts(date)
        .map((part) => [part.type, part.value]),
    )
    const day = p.year + '-' + p.month + '-' + p.day
    const time = p.hour + ':' + p.minute
    if (kind === 'key') return day
    return kind === 'datetime' ? day + ' ' + time + ':' + p.second : time
  }
  return {
    prefs,
    logoUrl,
    mode,
    zone,
    t,
    label,
    format,
    update,
    reset: () =>
      update({ ...defaults, locale: prefs.locale, zone: prefs.zone }),
  }
}
const Context = createContext<ReturnType<typeof usePreferences> | null>(null)
export function SettingsProvider({ children }: { children: ReactNode }) {
  return (
    <Context.Provider value={usePreferences()}>{children}</Context.Provider>
  )
}
export function useSettings() {
  const settings = useContext(Context)
  if (!settings) throw new Error('SettingsProvider required')
  return settings
}
