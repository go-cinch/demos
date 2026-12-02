import { Button, Input, type InputRef } from 'antd-mobile'
import { useEffect, useRef, useState, type KeyboardEvent } from 'react'
import { readStored, writeStored, useMock } from '../data'
import { useSettings } from '../settings'
import { Bone, Busy, Failure, Icon } from '../ui'

const key = 'relay-mobile:recent-searches'
const normalize = (value: string) =>
  value.normalize('NFKC').trim().replace(/\s+/g, ' ').toLowerCase()
function readRecent(): string[] {
  const data = readStored<unknown>(key, [])
  return Array.isArray(data)
    ? data
        .filter(
          (x): x is string => typeof x === 'string' && Boolean(normalize(x)),
        )
        .slice(0, 10)
    : []
}
export function Search({
  back,
  open,
  covered,
}: {
  back: () => void
  open: (id: string) => void
  covered: boolean
}) {
  const search = useMock('search')
  const apps = useMock('apps')
  const { t, label } = useSettings()
  const [query, setQuery] = useState('')
  const [term, setTerm] = useState('')
  const [recent, setRecent] = useState(readRecent)
  const composing = useRef(false)
  const input = useRef<InputRef>(null)
  const scroll = useRef<HTMLDivElement>(null)
  const screen = useRef<HTMLElement>(null)
  const matches = useRef<HTMLElement>(null)
  const latestTerm = normalize(term)
  const rows = apps.data?.filter((app) => {
    const text = normalize(
      [app.id, ...app.title, ...app.subtitle, app.aliases].join(' '),
    )
    return latestTerm.split(' ').every((token) => text.includes(token))
  })
  const suggestions = search.data?.suggestions
    .map((id) => apps.data?.find((app) => app.id === id))
    .filter((x) => !!x)
  useEffect(() => {
    const opener = document.activeElement as HTMLElement | null
    if (!covered) input.current?.focus()
    function resize() {
      const el = screen.current
      const viewport = window.visualViewport
      if (el && viewport)
        el.style.setProperty(
          '--find-viewport',
          Math.max(
            80,
            viewport.height +
              viewport.offsetTop -
              el.getBoundingClientRect().top,
          ) + 'px',
        )
    }
    resize()
    window.visualViewport?.addEventListener('resize', resize)
    window.visualViewport?.addEventListener('scroll', resize)
    return () => {
      window.visualViewport?.removeEventListener('resize', resize)
      window.visualViewport?.removeEventListener('scroll', resize)
      if (opener?.isConnected)
        requestAnimationFrame(() => opener.focus({ preventScroll: true }))
    }
  }, [])
  useEffect(() => {
    if (scroll.current) scroll.current.scrollTop = 0
  }, [term])
  function write(values: string[]) {
    setRecent(values)
    writeStored(key, values)
  }
  function remember(value: string) {
    const clean = value.trim()
    if (clean)
      write(
        [
          clean,
          ...recent.filter((r) => normalize(r) !== normalize(clean)),
        ].slice(0, 10),
      )
  }
  function choose(value: string) {
    setQuery(value)
    setTerm(value)
    remember(value)
    requestAnimationFrame(() => matches.current?.focus())
  }
  function keyboard(event: KeyboardEvent) {
    if (covered || composing.current || event.nativeEvent.isComposing) return
    if (event.key === 'Escape') {
      event.preventDefault()
      back()
      return
    }
    if (!['ArrowUp', 'ArrowDown'].includes(event.key)) return
    const choices = [
      ...screen.current!.querySelectorAll<HTMLButtonElement>(
        '[data-choice], .v2-find-suggest button',
      ),
    ]
    const current = choices.indexOf(event.target as HTMLButtonElement)
    if (
      current === -1 &&
      event.target !== input.current?.nativeElement &&
      event.target !== matches.current
    )
      return
    event.preventDefault()
    const next = choices[current + (event.key === 'ArrowDown' ? 1 : -1)]
    if (next) next.focus()
    else input.current?.focus()
  }
  return (
    <section
      className="v2-search"
      data-page="search"
      ref={screen}
      aria-label={t('搜索', 'Search')}
      onKeyDown={keyboard}
    >
      <header className="v2-search-head">
        <button
          className="v2-search-back"
          onClick={back}
          aria-label={t('返回', 'Back')}
        >
          <Icon name="arrow-right" />
        </button>
        <form
          className="v2-search-form"
          role="search"
          onSubmit={(e) => {
            e.preventDefault()
            if (!composing.current && normalize(query)) choose(query)
          }}
        >
          <Icon name="search" />
          <Input
            ref={input}
            aria-label={t('搜索应用或服务', 'Search apps or services')}
            placeholder={t('搜索应用或服务', 'Search apps or services')}
            type="search"
            enterKeyHint="search"
            autoComplete="off"
            value={query}
            onChange={(s) => {
              setQuery(s)
              if (!composing.current) setTerm(s)
            }}
            onCompositionStart={() => {
              composing.current = true
            }}
            onCompositionEnd={(e) => {
              composing.current = false
              setTerm(e.currentTarget.value)
            }}
          />
          {query && (
            <button
              type="button"
              aria-label={t('清空输入', 'Clear input')}
              onClick={() => {
                setQuery('')
                setTerm('')
                input.current?.focus()
              }}
            >
              <Icon name="x" />
            </button>
          )}
        </form>
      </header>
      <div className="v2-search-scroll" ref={scroll}>
        {search.failed || apps.failed ? (
          <Failure
            retry={() => {
              search.retry()
              apps.retry()
            }}
          />
        ) : latestTerm ? (
          <section ref={matches} tabIndex={-1}>
            <div className="v2-search-heading">
              <h1>{t('搜索结果', 'Search results')}</h1>
            </div>
            {!rows ? (
              <Busy>
                <Bone w="64%" />
                <Bone w="45%" />
              </Busy>
            ) : rows.length ? (
              <ul className="v2-match-list">
                {rows.map((app) => (
                  <li key={app.id}>
                    <button
                      data-choice
                      onClick={() => {
                        remember(query)
                        open(app.id)
                      }}
                    >
                      <span className="v2-find-copy">
                        <strong>{label(app.title)}</strong>
                        <small>{label(app.subtitle)}</small>
                      </span>
                      <Icon name="arrow-up-right" />
                    </button>
                  </li>
                ))}
              </ul>
            ) : (
              <p className="v2-search-empty" role="status">
                {t('没有匹配的应用或服务', 'No matching apps or services.')}
              </p>
            )}
          </section>
        ) : (
          <section>
            <div className="v2-search-heading">
              <h1>{t('最近搜索', 'Recent searches')}</h1>
              {!!recent.length && (
                <button
                  className="v2-search-text"
                  onClick={() => {
                    write([])
                    input.current?.focus()
                  }}
                >
                  {t('清空历史', 'Clear history')}
                </button>
              )}
            </div>
            {recent.length && !search.data ? (
              <Busy>
                <div className="v2-recent-list">
                  {recent.map((value) => (
                    <div key={value} className="sk-recent">
                      <Bone w="67%" />
                    </div>
                  ))}
                </div>
              </Busy>
            ) : recent.length ? (
              <ul className="v2-recent-list">
                {recent.map((value) => (
                  <li key={value}>
                    <button data-choice onClick={() => choose(value)}>
                      <Icon name="file-clock" />
                      <span>{value}</span>
                    </button>
                  </li>
                ))}
              </ul>
            ) : (
              <>
                <p className="v2-search-empty">
                  {t('暂无搜索历史', 'No recent searches yet.')}
                </p>
                <div className="v2-find-suggest">
                  <h2>{t('常用搜索', 'Quick searches')}</h2>
                  {!(suggestions && apps.data) ? (
                    <Busy>
                      <div className="sk-chips">
                        {[1, 2, 3].map((i) => (
                          <Bone key={i} w="4.5rem" h="44px" />
                        ))}
                      </div>
                    </Busy>
                  ) : (
                    <div>
                      {suggestions.map((app) => (
                        <Button
                          key={app.id}
                          onClick={() => choose(label(app.title))}
                        >
                          {label(app.title)}
                        </Button>
                      ))}
                    </div>
                  )}
                </div>
              </>
            )}
          </section>
        )}
      </div>
    </section>
  )
}
