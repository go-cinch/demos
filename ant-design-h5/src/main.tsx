import { useEffect, useLayoutEffect, useRef, useState } from 'react'
import { createRoot } from 'react-dom/client'
import { Home } from './screens/Home'
import { Apps, Activity, RecordSheetContent } from './screens/Directory'
import { Profile } from './screens/Profile'
import { Preferences, type Picker } from './screens/Preferences'
import { Search } from './screens/Search'
import { SettingsProvider, useSettings } from './settings'
import { Icon } from './ui'
import './styles/assets/fonts.css'
import './styles/assets/icons.css'
import './styles/relay.css'
import './styles/secondary.css'
import './styles/preferences.css'
import './styles/search.css'
import './styles/integration.css'

const dock = [
  { key: 'home', icon: 'radio', zh: '值班', en: 'Duty' },
  { key: 'apps', icon: 'layout-grid', zh: '应用', en: 'Apps' },
  { key: 'activity', icon: 'activity', zh: '动态', en: 'Activity' },
  { key: 'profile', icon: 'user-round', zh: '我的', en: 'Account' },
] as const
type Page = (typeof dock)[number]['key'] | 'preferences'
type Route = {
  page: Page
  search: boolean
  record: string | null
  picker: Picker | null
}
function readRoute(): Route {
  const [path, query] = location.hash.slice(1).replace(/^\//, '').split('?')
  const params = new URLSearchParams(query)
  const page: Page =
    path === 'preferences' || dock.some((tab) => tab.key === path)
      ? (path as Page)
      : 'home'
  const picker = params.get('picker')
  return {
    page,
    search: params.has('search') || path === 'search',
    record: params.get('record'),
    picker:
      page === 'preferences' && (picker === 'language' || picker === 'zone')
        ? picker
        : null,
  }
}
function address(route: Route) {
  const params = new URLSearchParams()
  if (route.search) params.set('search', '1')
  if (route.record) params.set('record', route.record)
  if (route.picker) params.set('picker', route.picker)
  return '#/' + route.page + (params.size ? '?' + params : '')
}

function App() {
  const { t, logoUrl } = useSettings()
  const [route, setRoute] = useState(readRoute)
  const [filter, setFilter] = useState('all')
  const content = useRef<HTMLElement>(null)
  const shell = useRef<HTMLDivElement>(null)
  const searchLayer = useRef<HTMLDivElement>(null)
  const searchButton = useRef<HTMLButtonElement>(null)
  const lastSearch = useRef(route.search)
  const { page, record, picker, search } = route
  function navigate(next: Route, replace = false) {
    if (address(next) === address(route)) return
    if (replace) history.replaceState(history.state, '', address(next))
    else history.pushState({ relayPrevious: address(route) }, '', address(next))
    setRoute(next)
  }
  function go(page: Page) {
    navigate({ page, search: false, record: null, picker: null })
  }
  function close() {
    const fallback = record
      ? { ...route, record: null }
      : picker
        ? { ...route, picker: null }
        : search
          ? { ...route, search: false }
          : { ...route, page: 'profile' as const }
    if (history.state?.relayPrevious === address(fallback)) history.back()
    else navigate(fallback, true)
  }
  useEffect(() => {
    const changed = () => setRoute(readRoute())
    window.addEventListener('popstate', changed)
    window.addEventListener('hashchange', changed)
    return () => {
      window.removeEventListener('popstate', changed)
      window.removeEventListener('hashchange', changed)
    }
  }, [])
  useLayoutEffect(() => {
    if (content.current) content.current.scrollTop = 0
  }, [page])
  useLayoutEffect(() => {
    if (shell.current) shell.current.inert = Boolean(search || record || picker)
    if (searchLayer.current) searchLayer.current.inert = Boolean(record)
    if (lastSearch.current && !search)
      searchButton.current?.focus({ preventScroll: true })
    lastSearch.current = search
  }, [record, picker, search])
  const open = (id: string) => navigate({ ...route, record: id })
  return (
    <div className="phone">
      <div className="shell" ref={shell}>
        <header className="mast">
          <div className="brand">
            <img
              className="brand-logo"
              src={logoUrl}
              alt=""
              width="26"
              height="26"
            />
            <strong>Relay</strong>
          </div>
          <span className="environment">
            <i />
            {t('生产环境', 'Production')}
          </span>
          <button
            className="mast-search"
            ref={searchButton}
            aria-label={t('搜索', 'Search')}
            aria-expanded={search}
            onClick={() => navigate({ ...route, search: true })}
          >
            <Icon name="search" />
          </button>
        </header>
        <main id="content" ref={content}>
          {page === 'home' && (
            <Home
              open={open}
              activity={() => {
                setFilter('all')
                go('activity')
              }}
            />
          )}
          {page === 'apps' && <Apps open={open} />}
          {page === 'activity' && (
            <Activity open={open} filter={filter} setFilter={setFilter} />
          )}
          {page === 'profile' && (
            <Profile open={open} settings={() => go('preferences')} />
          )}
          {page === 'preferences' && (
            <Preferences
              back={close}
              picker={picker}
              openPicker={(key) => navigate({ ...route, picker: key })}
              close={close}
            />
          )}
        </main>
        <nav className="dock" aria-label={t('主导航', 'Main navigation')}>
          {dock.map((tab) => (
            <button
              key={tab.key}
              onClick={() => go(tab.key)}
              aria-current={
                tab.key === (page === 'preferences' ? 'profile' : page)
                  ? 'page'
                  : undefined
              }
            >
              <Icon name={tab.icon} />
              <span>{t(tab.zh, tab.en)}</span>
            </button>
          ))}
        </nav>
      </div>
      {search && (
        <div ref={searchLayer}>
          <Search back={close} open={open} covered={Boolean(record)} />
        </div>
      )}
      {record && <RecordSheetContent key={record} id={record} close={close} />}
    </div>
  )
}

createRoot(document.getElementById('root')!).render(
  <SettingsProvider>
    <App />
  </SettingsProvider>,
)
