import { useState } from 'react'
import { useMock, type HomeData } from '../data'
import { useSettings } from '../settings'
import { Bone, Busy, Failure, Icon } from '../ui'

function Traffic({ data }: { data: HomeData }) {
  const [range, setRange] = useState<'hour' | 'day'>('day')
  const { t, format, prefs } = useSettings()
  const { minutes, binMinutes, values, limit } = data.traffic[range]
  const start = Date.parse(data.sample) - minutes * 60000
  const total = values.reduce((sum, n) => sum + n, 0)
  const peak = Math.max(...values)
  const peakStart = start + values.indexOf(peak) * binMinutes * 60000
  const interval =
    format(peakStart) + '–' + format(peakStart + binMinutes * 60000)
  const n = (value: number) => value.toLocaleString(prefs.locale)
  // Virtual plot coordinates keep the sample centers aligned across phone widths.
  const y = (value: number) => 60 - (value / limit) * 57
  const line =
    'M0,' +
    y(values[0]) +
    values
      .map(
        (value, i) => ' L' + ((i + 0.5) * 100) / values.length + ',' + y(value),
      )
      .join('') +
    ' L100,' +
    y(values[values.length - 1])
  return (
    <section className="traffic-module" aria-labelledby="traffic-title">
      <div className="traffic-heading">
        <div className="traffic-metric">
          <h2 id="traffic-title">{t('请求流量', 'Request traffic')}</h2>
          <strong className="display">{(total / 1000).toFixed(1)}K</strong>
        </div>
        <div
          className="traffic-range"
          role="group"
          aria-labelledby="traffic-title"
        >
          {(['hour', 'day'] as const).map((value) => (
            <button
              key={value}
              aria-pressed={range === value}
              onClick={() => setRange(value)}
            >
              <span>
                {value === 'day' ? t('24 小时', '24h') : t('1 小时', '1h')}
              </span>
            </button>
          ))}
        </div>
      </div>
      <figure className="traffic-figure">
        <figcaption className="traffic-summary" aria-live="polite">
          {t(
            `近 ${minutes / 60} 小时共 ${n(total)} 次请求。峰值时段 ${interval}，共 ${n(peak)} 次。`,
            `${n(total)} requests in the last ${minutes / 60}h. Peak interval ${interval}: ${n(peak)} requests.`,
          )}
        </figcaption>
        <div className="traffic-plot" aria-hidden="true">
          <div className="traffic-scale mono">
            <span>{limit >= 1000 ? limit / 1000 + 'K' : limit}</span>
            <span>0</span>
          </div>
          <svg viewBox="0 0 100 62" preserveAspectRatio="none">
            {[3, 31.5, 60].map((h) => (
              <path
                key={h}
                d={`M0 ${h} H100`}
                stroke="var(--line)"
                strokeDasharray="2 4"
                vectorEffect="non-scaling-stroke"
              />
            ))}
            <path
              d={line + ' L100,60 H0 Z'}
              fill="var(--accent)"
              opacity=".12"
            />
            <path
              d={line}
              fill="none"
              stroke="var(--accent)"
              strokeWidth="1.8"
              strokeLinejoin="round"
              vectorEffect="non-scaling-stroke"
            />
          </svg>
          <div className="traffic-axis mono">
            {[0, 0.5, 1].map((f) => (
              <span key={f}>{format(start + minutes * 60000 * f)}</span>
            ))}
          </div>
        </div>
      </figure>
    </section>
  )
}
function HomeSkeleton() {
  return (
    <Busy>
      <div className="release-cover sk-cover">
        <div className="cover-photo">
          <Bone w="72px" />
          <div className="cover-main">
            <Bone w="110px" h="20px" />
            <Bone w="180px" h="62px" />
          </div>
          <Bone w="70px" />
        </div>
        <div className="cover-progress">
          <Bone w="100%" />
        </div>
      </div>
      <div className="home-body">
        <div className="telemetry">
          {[0, 1, 2].map((i) => (
            <div key={i}>
              <Bone w="60%" h=".7rem" />
              <Bone w="70%" h="2rem" />
            </div>
          ))}
        </div>
        <div className="lineup">
          <div className="home-heading">
            <Bone w="27%" />
            <Bone w="18%" />
          </div>
          {[0, 1].map((i) => (
            <div className="release-row" key={i}>
              <Bone w="4.6rem" />
              <div className="queue-name">
                <Bone w="5rem" />
                <Bone w="8rem" h=".6rem" />
              </div>
            </div>
          ))}
        </div>
        <div className="traffic-module">
          <div className="traffic-heading">
            <div className="traffic-metric">
              <Bone w="3.2rem" h=".72rem" />
              <Bone w="4rem" h="1.7rem" />
            </div>
            <Bone w="5rem" />
          </div>
          <div className="traffic-figure">
            <Bone h="78px" w="100%" />
          </div>
        </div>
        <div className="home-heading">
          <Bone w="28%" />
          <Bone w="19%" />
        </div>
        <div className="log-row">
          <Bone w="9rem" />
        </div>
      </div>
    </Busy>
  )
}
export function Home({
  open,
  activity,
}: {
  open: (id: string) => void
  activity: () => void
}) {
  const { data, failed, retry } = useMock('home')
  const { t, label, format } = useSettings()
  if (failed) return <Failure retry={retry} />
  if (!data) return <HomeSkeleton />
  const { release } = data
  const [major, minor, patch] = release.version.split('.')
  return (
    <section className="screen home" data-page="home">
      <h1 className="sr-only">{t('值班台', 'On duty')}</h1>
      <button className="release-cover" onClick={() => open(release.id)}>
        <span className="cover-photo">
          <span className="cover-state">
            <i />
            <b>{t('灰度发布中', 'Canary in progress')}</b>
          </span>
          <span className="cover-main">
            <strong>{label(release.title)}</strong>
            <span className="cover-version display">
              <small>v</small>
              {major}.{minor}
              <small>.{patch}</small>
            </span>
          </span>
          <span className="cover-foot">
            <span className="mono">{release.service}</span>
            <span className="cover-link">
              <Icon name="arrow-up-right" />
            </span>
          </span>
        </span>
        <span className="cover-progress">
          <strong>{t('灰度流量', 'Canary traffic')}</strong>
          <span
            className="progress-track"
            style={
              { '--progress': release.percent + '%' } as React.CSSProperties
            }
          />
          <b className="mono">{release.percent}%</b>
        </span>
      </button>
      <div className="home-body">
        <section
          className="telemetry"
          aria-label={t('系统指标', 'System metrics')}
        >
          {data.metrics.map((metric) => (
            <div key={metric.label[1]}>
              <span>{label(metric.label)}</span>
              <strong className="display">
                {metric.value}
                <small>{metric.unit}</small>
              </strong>
            </div>
          ))}
        </section>
        <section className="lineup">
          <div className="home-heading">
            <h2>{t('发布队列', 'Release queue')}</h2>
            <button className="section-action" onClick={() => open('release')}>
              {t('发布中心', 'Open center')}
              <Icon name="arrow-up-right" />
            </button>
          </div>
          {data.queue.map((row) => (
            <button
              className={'release-row' + (row.time ? '' : ' pending')}
              key={row.id}
              onClick={() => open(row.id)}
            >
              <span className="queue-status">
                {row.time ? (
                  <time className="mono" dateTime={row.time}>
                    {format(row.time)}
                  </time>
                ) : (
                  <>
                    <i />
                    {t('待审批', 'Review')}
                  </>
                )}
              </span>
              <span className="queue-name">
                <strong>{label(row.title)}</strong>
                <small className="mono">{row.subtitle}</small>
              </span>
              <Icon name="arrow-up-right" />
            </button>
          ))}
        </section>
        <Traffic data={data} />
        <section className="handover">
          <div className="home-heading">
            <h2>{t('值班记录', 'On-call log')}</h2>
            <button className="section-action" onClick={activity}>
              {t('全部动态', 'All activity')}
              <Icon name="arrow-right" />
            </button>
          </div>
          {data.logs.map((row) => (
            <button
              key={row.id}
              className="log-row"
              onClick={() => open(row.id)}
            >
              <time className="mono" dateTime={row.time}>
                {format(row.time)}
              </time>
              <strong>{label(row.title)}</strong>
              <Icon name="chevron-right" />
            </button>
          ))}
        </section>
      </div>
    </section>
  )
}
