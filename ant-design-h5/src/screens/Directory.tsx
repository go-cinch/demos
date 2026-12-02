import { Button } from 'antd-mobile'
import { useMock, type Label, type LogEvent } from '../data'
import { useSettings } from '../settings'
import { Icon, Bone, Busy, Failure, Sheet } from '../ui'

export function Apps({ open }: { open: (id: string) => void }) {
  const request = useMock('apps')
  const { t, label } = useSettings()
  const core = request.data?.filter((app) => app.group === 'core')
  const management = request.data?.filter((app) => app.group === 'management')
  return (
    <section className="screen directory-page" data-page="apps">
      <header className="directory-mast">
        <h1 className="display">{t('应用目录', 'App directory')}</h1>
      </header>
      {request.failed ? (
        <Failure retry={request.retry} />
      ) : (
        <>
          <section>
            <div className="directory-section-head">
              <h2>{t('核心服务', 'Core services')}</h2>
              <span className="mono directory-count">
                {core ? (
                  t(core.length + ' 个在线', core.length + ' online')
                ) : (
                  <Bone w="4em" />
                )}
              </span>
            </div>
            {core ? (
              <div className="directory-grid">
                {core.map((app) => (
                  <button
                    className="directory-tile"
                    key={app.id}
                    onClick={() => open(app.id)}
                  >
                    <span className="directory-symbol">
                      <Icon name={app.icon} />
                    </span>
                    <strong>{label(app.title)}</strong>
                    <small className="mono">{label(app.subtitle)}</small>
                  </button>
                ))}
              </div>
            ) : (
              <Busy>
                <div className="directory-grid">
                  {Array.from({ length: 6 }, (_, i) => (
                    <div key={i} className="directory-tile">
                      <div className="directory-symbol">
                        <Bone w="1.25rem" h="1.25rem" />
                      </div>
                      <Bone w="57%" />
                      <Bone w="65%" h=".67rem" />
                    </div>
                  ))}
                </div>
              </Busy>
            )}
          </section>
          <section className="directory-management">
            <div className="directory-section-head">
              <h2>{t('平台管理', 'Administration')}</h2>
            </div>
            {management ? (
              <ul className="directory-list">
                {management.map((app) => (
                  <li key={app.id}>
                    <button
                      className="directory-row"
                      onClick={() => open(app.id)}
                    >
                      <span className="directory-row-icon">
                        <Icon name={app.icon} />
                      </span>
                      <span className="directory-row-copy">
                        <strong>{label(app.title)}</strong>
                        <small>{label(app.subtitle)}</small>
                      </span>
                      <Icon name="arrow-up-right" />
                    </button>
                  </li>
                ))}
              </ul>
            ) : (
              <Busy>
                {Array.from({ length: 4 }, (_, i) => (
                  <div key={i} className="directory-row">
                    <Bone w="2.35rem" h="2.35rem" />
                    <div className="directory-row-copy">
                      <Bone w="32%" />
                      <Bone w="55%" h=".7rem" />
                    </div>
                  </div>
                ))}
              </Busy>
            )}
          </section>
        </>
      )}
    </section>
  )
}

const filters: [string, Label][] = [
  ['all', ['全部', 'All']],
  ['deploy', ['发布', 'Deploy']],
  ['alert', ['告警', 'Alerts']],
  ['job', ['任务', 'Jobs']],
  ['audit', ['审计', 'Audit']],
]
export function Activity({
  open,
  filter,
  setFilter,
}: {
  open: (id: string) => void
  filter: string
  setFilter: (value: string) => void
}) {
  const request = useMock('activity')
  const { t, label, format } = useSettings()
  const groups = new Map<string, LogEvent[]>()
  request.data?.forEach((row) => {
    if (filter !== 'all' && row.kind !== filter) return
    const day = format(row.time, 'key')
    if (!groups.has(day)) groups.set(day, [])
    groups.get(day)!.push(row)
  })
  return (
    <section className="screen stream-page" data-page="activity">
      <header className="directory-mast">
        <h1 id="stream-title" className="display">
          {t('操作动态', 'Activity log')}
        </h1>
      </header>
      <div
        className="stream-filters"
        role="group"
        aria-labelledby="stream-title"
      >
        {filters.map(([id, name]) => (
          <Button
            fill="none"
            key={id}
            aria-pressed={filter === id}
            onClick={() => setFilter(id)}
          >
            {label(name)}
          </Button>
        ))}
      </div>
      {request.failed ? (
        <Failure retry={request.retry} />
      ) : !request.data ? (
        <Busy>
          {[6, 4].map((count) => (
            <section key={count} className="stream-date">
              <h2>
                <Bone w="5rem" />
              </h2>
              {Array.from({ length: count }, (_, i) => (
                <div className="stream-row" key={i}>
                  <Bone w="2.17rem" h=".7rem" />
                  <span className="stream-node" />
                  <div className="stream-row-copy">
                    <Bone w="56%" />
                    <Bone w="48%" h=".65rem" />
                  </div>
                </div>
              ))}
            </section>
          ))}
        </Busy>
      ) : (
        [...groups].map(([day, rows]) => (
          <section className="stream-date" key={day}>
            <h2>{format(rows[0].time, 'day')}</h2>
            <ol className="stream-list">
              {rows.map((row) => (
                <li data-stream-kind={row.kind} key={row.id}>
                  <button className="stream-row" onClick={() => open(row.id)}>
                    <time className="mono" dateTime={row.time}>
                      {format(row.time)}
                    </time>
                    <span className="stream-node">
                      <Icon name={row.icon} />
                    </span>
                    <span className="stream-row-copy">
                      <strong>{label(row.title)}</strong>
                      <small className="mono">{row.subtitle}</small>
                    </span>
                    <Icon name="chevron-right" />
                  </button>
                </li>
              ))}
            </ol>
          </section>
        ))
      )}
    </section>
  )
}

export function RecordSheetContent({
  id,
  close,
}: {
  id: string
  close: () => void
}) {
  const { data, failed, retry } = useMock('records')
  const { t, label, prefs, format } = useSettings()
  const record = data?.[id]
  return (
    <Sheet
      title={record ? label(record.title) : t('记录详情', 'Record details')}
      close={close}
    >
      {failed ? (
        <Failure retry={retry} />
      ) : !data ? (
        <Busy>
          <div className="record-facts">
            {[0, 1, 2].map((i) => (
              <div key={i}>
                <Bone w="27%" />
                <Bone w="38%" />
              </div>
            ))}
          </div>
        </Busy>
      ) : record ? (
        <dl className="record-facts">
          {record.rows.map(([zh, en, cv, ev]) => (
            <div key={en}>
              <dt>{t(zh, en)}</dt>
              <dd>{prefs.locale === 'en-US' ? ev : cv}</dd>
            </div>
          ))}
          {record.time && (
            <div>
              <dt>{t('时间', 'Time')}</dt>
              <dd>{format(record.time, 'datetime')}</dd>
            </div>
          )}
        </dl>
      ) : (
        <p>{t('记录不存在', 'Record unavailable')}</p>
      )}
    </Sheet>
  )
}
