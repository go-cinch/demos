import { Button, Input } from 'antd-mobile'
import { useMemo, useState, type CSSProperties } from 'react'
import { useMock, type Options } from '../data'
import { palettes, systemZone, useSettings } from '../settings'
import { Bone, Busy, Failure, Icon, Sheet } from '../ui'

export type Picker = 'zone' | 'language'
const offsets = new Map<string, string>()
function offset(zone: string, sample: string) {
  const key = sample + zone
  if (!offsets.has(key)) {
    const part = new Intl.DateTimeFormat('en', {
      timeZone: zone,
      timeZoneName: 'longOffset',
    })
      .formatToParts(new Date(sample))
      .find((p) => p.type === 'timeZoneName')?.value
    offsets.set(
      key,
      !part || part === 'GMT' ? 'UTC+00:00' : part.replace('GMT', 'UTC'),
    )
  }
  return offsets.get(key)!
}
function normalize(str: string) {
  return str
    .normalize('NFKC')
    .toLowerCase()
    .replaceAll('_', ' ')
    .replaceAll('−', '-')
    .replaceAll('gmt', 'utc')
    .replace(
      /utc\s*([+-])(\d{1,2})/g,
      (_, sign, hour) => 'utc' + sign + hour.padStart(2, '0'),
    )
}
function cityOptions(options: Options, zone: string, en: boolean) {
  const browserZones =
    typeof Intl.supportedValuesOf === 'function'
      ? Intl.supportedValuesOf('timeZone')
      : []
  return [
    ...new Set([
      'system',
      zone,
      ...Object.keys(options.zones),
      ...browserZones,
    ]),
  ].map((value) => {
    const id = value === 'system' ? systemZone : value
    const city = options.zones[id]
    const name =
      value === 'system'
        ? en
          ? 'System'
          : '跟随系统'
        : (city?.[en ? 1 : 0] ?? id.split('/').at(-1)!.replaceAll('_', ' '))
    const badge = offset(id, options.sample)
    return {
      value,
      name,
      code: id,
      badge,
      terms: normalize([name, value, id, badge, ...(city || [])].join(' ')),
    }
  })
}
function RegionalPicker({
  kind,
  options,
  close,
}: {
  kind: Picker
  options: Options
  close: () => void
}) {
  const { t, prefs, update } = useSettings()
  const [query, setQuery] = useState('')
  const zones = useMemo(
    () =>
      kind === 'zone'
        ? cityOptions(options, prefs.zone, prefs.locale === 'en-US')
        : [],
    [kind, options, prefs.locale, prefs.zone],
  )
  const terms = normalize(query).trim().split(/\s+/).filter(Boolean)
  const language = kind === 'language'
  const rows = language
    ? Object.entries(options.languages).map(([value, name]) => ({
        value,
        name,
        code: value,
        badge: '',
      }))
    : zones.filter((row) => terms.every((term) => row.terms.includes(term)))
  return (
    <Sheet
      regional
      close={close}
      title={language ? t('界面语言', 'Language') : t('时区', 'Time zone')}
    >
      {!language && (
        <div className="regional-search">
          <Icon name="search" />
          <Input
            type="search"
            autoComplete="off"
            value={query}
            onChange={setQuery}
            placeholder={t('搜索城市或时区', 'Search cities or time zones')}
            aria-label={t('搜索城市或时区', 'Search cities or time zones')}
          />
        </div>
      )}
      <div className="regional-options">
        {rows.map((option) => (
          <button
            className="regional-option"
            key={option.value}
            aria-pressed={
              option.value === (language ? prefs.locale : prefs.zone)
            }
            onClick={() => {
              update(
                language ? { locale: option.value } : { zone: option.value },
              )
              close()
            }}
          >
            <span className="regional-option-text">
              <strong>{option.name}</strong>
              <small>{option.code}</small>
            </span>
            {option.badge && (
              <span className="regional-option-offset">{option.badge}</span>
            )}
            <Icon name="check" />
          </button>
        ))}
      </div>
      {!rows.length && (
        <p className="regional-empty" role="status">
          {t('没有匹配的时区', 'No matching time zones')}
        </p>
      )}
    </Sheet>
  )
}
function FieldsSkeleton() {
  return (
    <Busy>
      <section className="pf-group">
        <div className="pf-sectionhead">
          <Bone w="3.5rem" />
          <Bone w="4rem" />
        </div>
        {[
          ['pf-segments', 3],
          ['pf-swatches', 10],
          ['pf-radius-options', 5],
        ].map(([cls, n]) => (
          <div className="pf-field" key={cls}>
            <h3>
              <Bone w="3.8rem" h=".8rem" />
            </h3>
            <div className={String(cls)}>
              {Array.from({ length: Number(n) }, (_, i) => (
                <Bone key={i} h="44px" w="100%" />
              ))}
            </div>
          </div>
        ))}
        <div className="pf-field pf-inline">
          <Bone w="4rem" />
          <Bone w="9rem" h="44px" />
        </div>
      </section>
      <section className="pf-group">
        <h2>
          <Bone w="4.4rem" />
        </h2>
        <div className="regional-controls">
          {[0, 1].map((i) => (
            <div className="regional-trigger" key={i}>
              <Bone w="2.15rem" h="2.15rem" />
              <Bone w="65%" />
              <Bone w="4rem" h=".7rem" />
            </div>
          ))}
        </div>
      </section>
    </Busy>
  )
}
export function Preferences({
  back,
  picker,
  openPicker,
  close,
}: {
  back: () => void
  picker: Picker | null
  openPicker: (key: Picker) => void
  close: () => void
}) {
  const { data, failed, retry } = useMock('preferences')
  const { t, label, prefs, zone, update, reset } = useSettings()
  return (
    <section className="screen pf-settings" data-page="preferences">
      <button className="pf-back" onClick={back}>
        <Icon name="chevron-right" />
        {t('我的', 'Account')}
      </button>
      <header className="pf-mast">
        <h1>{t('高级配置', 'Preferences')}</h1>
      </header>
      {failed ? (
        <Failure retry={retry} />
      ) : !data ? (
        <FieldsSkeleton />
      ) : (
        <>
          <section className="pf-group">
            <div className="pf-sectionhead">
              <h2>{t('外观', 'Appearance')}</h2>
              <button className="pf-reset" onClick={reset}>
                {t('重置外观', 'Reset appearance')}
              </button>
            </div>
            <div className="pf-field">
              <h3 id="mode-label">{t('明暗模式', 'Color mode')}</h3>
              <div
                className="pf-segments"
                role="group"
                aria-labelledby="mode-label"
              >
                {data.modes.map(({ value, label: caption }) => (
                  <button
                    key={value}
                    aria-pressed={value === prefs.mode}
                    onClick={() => update({ mode: value })}
                  >
                    <i className={'pf-mode-sample is-' + value} />
                    {label(caption)}
                  </button>
                ))}
              </div>
            </div>
            <div className="pf-field">
              <h3 id="color-label">{t('主题色', 'Theme color')}</h3>
              <div
                className="pf-swatches"
                role="group"
                aria-labelledby="color-label"
              >
                {data.colors.map((key) => {
                  const color = palettes[key]
                  return (
                    <button
                      key={key}
                      aria-pressed={prefs.palette === key}
                      style={
                        {
                          '--swatch-light': color.light[1],
                          '--swatch-dark': color.dark[1],
                        } as CSSProperties
                      }
                      onClick={() => update({ palette: key })}
                    >
                      {t(color.zh, color.en)}
                    </button>
                  )
                })}
              </div>
            </div>
            <div className="pf-field">
              <h3 id="radius-label">{t('圆角（px）', 'Corners (px)')}</h3>
              <div
                className="pf-radius-options"
                role="group"
                aria-labelledby="radius-label"
              >
                {data.radii.map((value) => (
                  <Button
                    key={value}
                    aria-pressed={prefs.radius === value}
                    onClick={() => update({ radius: value })}
                  >
                    {value}
                  </Button>
                ))}
              </div>
            </div>
            <div className="pf-field pf-inline">
              <h3 id="font-label">{t('字体大小', 'Font size')}</h3>
              <div
                className="pf-stepper"
                role="group"
                aria-labelledby="font-label"
              >
                <Button
                  aria-label={t('减小字号', 'Decrease font size')}
                  disabled={prefs.font <= 15}
                  onClick={() => update({ font: prefs.font - 1 })}
                >
                  −
                </Button>
                <output className="mono" aria-live="polite">
                  {prefs.font} px
                </output>
                <Button
                  aria-label={t('增大字号', 'Increase font size')}
                  disabled={prefs.font >= 22}
                  onClick={() => update({ font: prefs.font + 1 })}
                >
                  +
                </Button>
              </div>
            </div>
          </section>
          <section className="pf-group">
            <h2>{t('地区设置', 'Regional settings')}</h2>
            <div className="regional-controls">
              {(['language', 'zone'] as const).map((key) => {
                const language = key === 'language'
                const city =
                  prefs.zone === 'system'
                    ? t('跟随系统', 'System')
                    : data.zones[zone]
                      ? label(data.zones[zone])
                      : zone.split('/').at(-1)?.replaceAll('_', ' ')
                return (
                  <button
                    className="regional-trigger"
                    key={key}
                    aria-haspopup="dialog"
                    onClick={() => openPicker(key)}
                  >
                    <span
                      className={
                        'regional-glyph' + (language ? ' type-glyph' : '')
                      }
                    >
                      {language ? 'Aa' : <Icon name="globe" />}
                    </span>
                    <span className="regional-copy">
                      <small>
                        {language
                          ? t('界面语言', 'Language')
                          : t('时区', 'Time zone')}
                      </small>
                      <strong>
                        {language ? data.languages[prefs.locale] : city}
                      </strong>
                    </span>
                    <span className="regional-stamp mono">
                      {language ? prefs.locale : offset(zone, data.sample)}
                    </span>
                    <Icon name="chevron-right" />
                  </button>
                )
              })}
            </div>
          </section>
          {picker && (
            <RegionalPicker
              kind={picker}
              key={picker}
              options={data}
              close={close}
            />
          )}
        </>
      )}
    </section>
  )
}
