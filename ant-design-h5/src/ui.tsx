import { Button, Popup, Skeleton } from 'antd-mobile'
import { useEffect, useLayoutEffect, useRef, type ReactNode } from 'react'
import { useSettings } from './settings'

export const Icon = ({ name }: { name: string }) => (
  <i className={'icon icon-' + name} aria-hidden="true" />
)

export function Bone({ w = '75%', h = '1em' }: { w?: string; h?: string }) {
  return (
    <Skeleton
      animated
      style={{ '--width': w, '--height': h, '--border-radius': '2px' }}
    />
  )
}
export function Busy({ children }: { children: ReactNode }) {
  const { t } = useSettings()
  return (
    <div aria-busy="true" role="status" aria-label={t('正在加载', 'Loading')}>
      <div aria-hidden="true">{children}</div>
    </div>
  )
}
export function Failure({ retry }: { retry: () => void }) {
  const { t } = useSettings()
  return (
    <div className="load-failure" role="alert">
      <p>{t('数据加载失败', 'Could not load data')}</p>
      <Button size="small" onClick={retry}>
        {t('重试', 'Retry')}
      </Button>
    </div>
  )
}

export function Sheet({
  title,
  close,
  children,
  regional = false,
}: {
  title: string
  close: () => void
  children: ReactNode
  regional?: boolean
}) {
  const root = useRef<HTMLDivElement>(null)
  const { t } = useSettings()
  const opener = useRef(document.activeElement as HTMLElement | null)
  useLayoutEffect(() => {
    root.current
      ?.querySelector<HTMLElement>('h2')
      ?.focus({ preventScroll: true })
    return () => {
      const el = opener.current
      requestAnimationFrame(() => {
        if (el?.isConnected) el.focus({ preventScroll: true })
      })
    }
  }, [])
  useEffect(() => {
    function keyboard(event: KeyboardEvent) {
      if (event.isComposing) return
      if (event.key === 'Escape') {
        event.preventDefault()
        close()
      }
      if (event.key !== 'Tab') return
      const targets = root.current?.querySelectorAll<HTMLElement>(
        'button:not([disabled]),input',
      )
      if (!targets?.length) return
      const first = targets[0],
        last = targets[targets.length - 1]
      if (
        event.shiftKey &&
        (document.activeElement === first ||
          document.activeElement?.tagName === 'H2')
      ) {
        event.preventDefault()
        last.focus()
      } else if (!event.shiftKey && document.activeElement === last) {
        event.preventDefault()
        first.focus()
      }
    }
    document.addEventListener('keydown', keyboard)
    return () => document.removeEventListener('keydown', keyboard)
  }, [close])
  return (
    <Popup
      visible
      onClose={close}
      closeOnMaskClick
      bodyClassName="relay-sheet-body"
      maskClassName="relay-mask"
    >
      <div
        ref={root}
        role="dialog"
        aria-modal="true"
        aria-labelledby="sheet-title"
        className={regional ? 'regional-sheet' : 'record-panel'}
      >
        <header className={regional ? 'regional-sheet-head' : undefined}>
          <h2 id="sheet-title" tabIndex={-1}>
            {title}
          </h2>
          <button type="button" onClick={close} aria-label={t('关闭', 'Close')}>
            <Icon name="x" />
          </button>
        </header>
        {children}
      </div>
    </Popup>
  )
}
