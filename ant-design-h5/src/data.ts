import { useEffect, useState } from 'react'

export type Label = [string, string]
export interface AppEntry {
  id: string
  icon: string
  title: Label
  subtitle: Label
  aliases: string
  group: 'core' | 'management'
}
export interface LogEvent {
  id: string
  kind: string
  time: string
  title: Label
  icon: string
  subtitle: string
}
export interface TrafficPeriod {
  minutes: number
  binMinutes: number
  limit: number
  values: number[]
}
export interface HomeData {
  release: {
    id: string
    title: Label
    service: string
    version: string
    percent: number
  }
  metrics: { label: Label; value: string; unit: string }[]
  queue: { id: string; title: Label; subtitle: string; time: string | null }[]
  sample: string
  traffic: Record<'hour' | 'day', TrafficPeriod>
  logs: LogEvent[]
}
export interface ProfileData {
  initials: string
  name: string
  role: Label
  links: { id: string; icon: string; label: Label }[]
}
export type Mode = 'light' | 'dark' | 'system'
export interface Options {
  modes: { value: Mode; label: Label }[]
  colors: string[]
  radii: number[]
  languages: Record<string, string>
  zones: Record<string, Label>
  sample: string
}
export interface Detail {
  title: Label
  rows: [string, string, string, string][]
  time?: string
}
export interface SearchData {
  suggestions: string[]
}
interface Resources {
  home: HomeData
  apps: AppEntry[]
  activity: LogEvent[]
  profile: ProfileData
  preferences: Options
  records: Record<string, Detail>
  search: SearchData
}
type Resource = keyof Resources

async function load<K extends Resource>(
  name: K,
  signal: AbortSignal,
): Promise<Resources[K]> {
  const result = await fetch(`${import.meta.env.BASE_URL}mock/${name}.json`, {
    signal,
  })
  if (!result.ok) throw new Error(String(result.status))
  return result.json()
}

// A short, fixed mock latency makes route transitions testable even with cached static files.
export function useMock<K extends Resource>(name: K) {
  const [attempt, setAttempt] = useState(0)
  const [result, setResult] = useState<{
    data?: Resources[K]
    failed?: boolean
  }>({})
  useEffect(() => {
    const cancel = new AbortController()
    let active = true
    const timer = window.setTimeout(() => cancel.abort(), 8000)
    const delay = new Promise<void>((resolve) =>
      window.setTimeout(resolve, 320),
    )
    setResult({})
    Promise.all([load(name, cancel.signal), delay])
      .then(([data]) => {
        if (active) setResult({ data })
      })
      .catch(() => {
        if (active) setResult({ failed: true })
      })
      .finally(() => clearTimeout(timer))
    return () => {
      active = false
      clearTimeout(timer)
      cancel.abort()
    }
  }, [name, attempt])
  return { ...result, retry: () => setAttempt((value) => value + 1) }
}

export function readStored<T>(key: string, fallback: T): T {
  try {
    return JSON.parse(localStorage.getItem(key) || 'null') ?? fallback
  } catch {
    return fallback
  }
}

export function writeStored(key: string, value: unknown) {
  try {
    localStorage.setItem(key, JSON.stringify(value))
  } catch {
    /* Storage can be disabled. */
  }
}
