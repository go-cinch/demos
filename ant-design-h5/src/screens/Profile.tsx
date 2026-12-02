import { useMock } from '../data'
import { palettes, useSettings } from '../settings'
import { Icon, Bone, Busy, Failure } from '../ui'

export function Profile({
  open,
  settings,
}: {
  open: (id: string) => void
  settings: () => void
}) {
  const request = useMock('profile')
  const { prefs, zone, mode, t, label } = useSettings()
  const palette = palettes[prefs.palette]
  return (
    <section className="screen pf-profile" data-page="profile">
      <header className="pf-mast">
        <h1>{t('我的', 'Account')}</h1>
      </header>
      {request.failed ? (
        <Failure retry={request.retry} />
      ) : (
        <>
          {request.data ? (
            <div className="pf-identity">
              <span className="pf-monogram">{request.data.initials}</span>
              <div>
                <h2>{request.data.name}</h2>
                <p>{label(request.data.role)}</p>
              </div>
            </div>
          ) : (
            <Busy>
              <div className="pf-identity">
                <Bone w="3.15rem" h="3.15rem" />
                <div>
                  <Bone w="8rem" h="1.5rem" />
                  <Bone w="5rem" h=".8rem" />
                </div>
              </div>
            </Busy>
          )}
          <section className="pf-group">
            <h2>{t('个人设置', 'Personal settings')}</h2>
            <button className="pf-launch" onClick={settings}>
              <span className="pf-launch-icon">
                <Icon name="settings" />
              </span>
              <span>
                <strong>{t('高级配置', 'Advanced settings')}</strong>
                <small>
                  {t('外观、语言与时区', 'Appearance, language and time zone')}
                </small>
              </span>
              <Icon name="arrow-up-right" />
            </button>
            <dl className="pf-summary">
              <div>
                <dt>{t('界面语言', 'Language')}</dt>
                <dd>{t('简体中文', 'English')}</dd>
              </div>
              <div>
                <dt>{t('时区', 'Time zone')}</dt>
                <dd className="mono">{zone}</dd>
              </div>
              <div>
                <dt>{t('主题', 'Theme')}</dt>
                <dd>
                  {mode === 'dark' ? t('深色', 'Dark') : t('浅色', 'Light')} ·{' '}
                  {t(palette.zh, palette.en)}
                </dd>
              </div>
            </dl>
          </section>
          <section className="pf-group">
            <h2>{t('工作区', 'Workspace')}</h2>
            {request.data ? (
              <div className="pf-links">
                {request.data.links.map((link) => (
                  <button key={link.id} onClick={() => open(link.id)}>
                    <Icon name={link.icon} />
                    <span>{label(link.label)}</span>
                    <Icon name="chevron-right" />
                  </button>
                ))}
              </div>
            ) : (
              <Busy>
                <div className="pf-links">
                  {[0, 1, 2].map((i) => (
                    <div className="sk-link" key={i}>
                      <Bone w="1rem" />
                      <Bone w="36%" />
                    </div>
                  ))}
                </div>
              </Busy>
            )}
          </section>
        </>
      )}
    </section>
  )
}
