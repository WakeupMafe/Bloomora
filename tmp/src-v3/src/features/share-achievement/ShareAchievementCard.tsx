import { forwardRef } from 'react'
import bunnyCelebrate from '@/assets/bloomy/bunny_celebrate_512.png'
import bunnyGlasses from '@/assets/bloomy/bunny_glasses_512.png'
import logoTulip from '@/assets/bloomy/logo_tulip.png'
import type {
  ShareAchievementStats,
  ShareFormat,
  ShareStyle,
} from '@/features/share-achievement/shareAchievementTypes'
import { SHARE_EXPORT_SIZE } from '@/features/share-achievement/shareAchievementTypes'
import { cn } from '@/utils/cn'

export type ShareMascot = 'classic' | 'glasses' | 'none'

type ShareAchievementCardProps = {
  stats: ShareAchievementStats
  format: ShareFormat
  style: ShareStyle
  mascot?: ShareMascot
  /** Data URL o URL de foto de fondo (estilo foto). */
  photoUrl?: string | null
  className?: string
  /** Escala visual en preview (1 = tamaño export). */
  previewScale?: number
}

export const ShareAchievementCard = forwardRef<
  HTMLDivElement,
  ShareAchievementCardProps
>(function ShareAchievementCard(
  {
    stats,
    format,
    style,
    mascot = 'classic',
    photoUrl,
    className,
    previewScale = 1,
  },
  ref,
) {
  const { width, height } = SHARE_EXPORT_SIZE[format]
  const onPhoto = style === 'foto'
  const hasPhoto = onPhoto && !!photoUrl

  return (
    <div
      ref={ref}
      className={cn('relative overflow-hidden text-left', className)}
      style={{
        width,
        height,
        transform: previewScale !== 1 ? `scale(${previewScale})` : undefined,
        transformOrigin: 'top left',
        fontFamily: 'Quicksand, system-ui, sans-serif',
      }}
      data-share-card
      data-format={format}
      data-style={style}
    >
      {/* Fondo */}
      {hasPhoto ? (
        <>
          <img
            src={photoUrl!}
            alt=""
            className="absolute inset-0 h-full w-full object-cover"
            draggable={false}
          />
          <div className="absolute inset-0 bg-gradient-to-b from-black/35 via-black/45 to-black/75" />
        </>
      ) : onPhoto ? (
        <>
          <div className="absolute inset-0 bg-gradient-to-b from-[#c4a4a0] via-[#8b6b78] to-[#3d2a48]" />
          <div className="absolute inset-0 bg-black/25" />
        </>
      ) : (
        <div className="absolute inset-0 bg-[linear-gradient(165deg,#FFF9FC_0%,#FDEEF4_40%,#F3E8FF_78%,#E8F4FF_100%)]" />
      )}

      <div
        className={cn(
          'relative flex h-full flex-col',
          format === 'story' ? 'px-[68px] py-[68px]' : 'px-[60px] py-[52px]',
        )}
      >
        {/* Header marca */}
        <div className="flex items-center gap-3">
          <img
            src={logoTulip}
            alt=""
            width={48}
            height={48}
            className="size-12 object-contain"
            draggable={false}
          />
          <div>
            <p
              className={cn(
                'text-[28px] font-bold leading-none',
                onPhoto ? 'text-white' : 'text-bloomora-deep',
              )}
            >
              Bloomora
            </p>
            <p
              className={cn(
                'mt-1 text-[22px] font-semibold',
                onPhoto ? 'text-white/80' : 'text-bloomora-violet',
              )}
            >
              Meta lograda
            </p>
          </div>
        </div>

        <div
          className={cn(
            'mt-8 inline-flex w-fit items-center rounded-full px-5 py-2 text-[24px] font-bold',
            onPhoto
              ? 'bg-white/20 text-white backdrop-blur-sm'
              : 'bg-bloomora-blush text-bloomora-rose-deep',
          )}
        >
          {stats.badge}
        </div>

        <h1
          className={cn(
            'mt-5 text-[64px] font-bold leading-[1.05] tracking-tight',
            onPhoto ? 'text-white' : 'text-bloomora-deep',
          )}
        >
          {stats.headline}
        </h1>
        <p
          className={cn(
            'mt-3 text-[32px] font-bold',
            onPhoto ? 'text-white' : 'text-bloomora-deep',
          )}
        >
          {stats.goalTitle}
        </p>
        <p
          className={cn(
            'mt-1 text-[26px] font-semibold',
            onPhoto ? 'text-white/75' : 'text-bloomora-violet',
          )}
        >
          {stats.dateRangeLabel}
        </p>

        {/* Hero número + Bloomy (38.2% superior en proporción áurea) */}
        <div className="mt-6 flex items-end justify-between gap-4">
          <div>
            <p
              className={cn(
                'font-bold leading-none tabular-nums',
                format === 'story' ? 'text-[144px]' : 'text-[118px]',
                onPhoto ? 'text-white' : 'text-bloomora-rose-deep',
              )}
            >
              {stats.daysAchieved}
            </p>
            <p
              className={cn(
                'mt-1.5 text-[30px] font-bold',
                onPhoto ? 'text-white/85' : 'text-bloomora-violet',
              )}
            >
              días logrados
            </p>
          </div>
          {mascot !== 'none' ? (
            <img
              src={mascot === 'glasses' ? bunnyGlasses : bunnyCelebrate}
              alt=""
              width={280}
              height={280}
              className={cn(
                'object-contain',
                format === 'story' ? 'h-[248px] w-[248px]' : 'h-[208px] w-[208px]',
              )}
              draggable={false}
            />
          ) : null}
        </div>

        {/* Stats */}
        <div
          className={cn(
            'mt-6 grid grid-cols-3 gap-3 rounded-[26px] p-4',
            onPhoto ? 'bg-white/15 backdrop-blur-md' : 'bg-white/80 ring-1 ring-bloomora-line/30',
          )}
        >
          <StatBlock
            onPhoto={onPhoto}
            value={String(stats.daysSkipped)}
            label="Días saltados"
            hint={stats.skippedLabel}
          />
          <StatBlock
            onPhoto={onPhoto}
            value={String(stats.currentStreak)}
            label="Racha actual"
            hint={stats.streakLabel}
          />
          <StatBlock
            onPhoto={onPhoto}
            value={`${stats.percent}%`}
            label="Cumplimiento"
            hint={stats.percentLabel}
          />
        </div>

        {/* Grid progreso multi-mes */}
        <div
          className={cn(
            'mt-6 flex flex-1 flex-col overflow-hidden rounded-[28px] p-5',
            onPhoto ? 'bg-white/15 backdrop-blur-md' : 'bg-white/75 ring-1 ring-bloomora-line/25',
          )}
        >
          <div className="flex items-center justify-between gap-3">
            <p
              className={cn(
                'text-[26px] font-bold',
                onPhoto ? 'text-white' : 'text-bloomora-deep',
              )}
            >
              Tu progreso
            </p>
            {stats.hiddenMonthsCount > 0 ? (
              <span
                className={cn(
                  'rounded-full px-3 py-1 text-[18px] font-bold',
                  onPhoto
                    ? 'bg-white/20 text-white'
                    : 'bg-bloomora-blush text-bloomora-rose-deep',
                )}
              >
                +{stats.hiddenMonthsCount}{' '}
                {stats.hiddenMonthsCount === 1 ? 'mes anterior' : 'meses anteriores'}
              </span>
            ) : null}
          </div>

          <div
            className={cn(
              'mt-4 grid flex-1 content-start gap-4',
              stats.months.length >= 3 ||
                (stats.months.length === 2 && format === 'post')
                ? 'grid-cols-2'
                : 'grid-cols-1',
            )}
          >
            {stats.months.map((m) => {
              const twoStacked = stats.months.length === 2 && format === 'story'
              const sideBySide =
                stats.months.length >= 3 ||
                (stats.months.length === 2 && format === 'post')
              const dense = stats.months.length >= 3
              return (
                <div
                  key={m.yearMonth}
                  className={cn(
                    'rounded-[20px]',
                    dense ? 'p-3' : 'p-4',
                    onPhoto ? 'bg-black/20' : 'bg-white/75 ring-1 ring-bloomora-line/20',
                  )}
                >
                  <div className="mb-2.5 flex items-baseline justify-between gap-2">
                    <p
                      className={cn(
                        'font-bold leading-tight',
                        dense ? 'text-[18px]' : sideBySide ? 'text-[20px]' : 'text-[22px]',
                        onPhoto ? 'text-white' : 'text-bloomora-deep',
                      )}
                    >
                      {sideBySide ? m.shortLabel : m.label}
                    </p>
                    <span
                      className={cn(
                        'shrink-0 font-bold tabular-nums',
                        dense ? 'text-[16px]' : sideBySide ? 'text-[18px]' : 'text-[19px]',
                        onPhoto ? 'text-white/80' : 'text-bloomora-violet',
                      )}
                    >
                      {m.doneCount} d
                    </span>
                  </div>
                  <div
                    className={cn(
                      'grid grid-cols-7',
                      dense ? 'gap-1' : sideBySide ? 'gap-1.5' : twoStacked ? 'gap-2' : 'gap-2.5',
                    )}
                  >
                    {m.cells.map((cell) => (
                      <div
                        key={cell.day}
                        className={cn(
                          'flex items-center justify-center font-bold tabular-nums',
                          twoStacked
                            ? 'h-[48px] rounded-xl text-[19px]'
                            : dense
                              ? 'aspect-square rounded-md text-[13px]'
                              : sideBySide
                                ? 'aspect-square rounded-lg text-[16px]'
                                : 'aspect-square rounded-xl text-[20px]',
                          cell.done
                            ? onPhoto
                              ? 'bg-white text-bloomora-rose-deep'
                              : 'bg-bloomora-rose-deep text-white'
                            : onPhoto
                              ? 'border border-dashed border-white/45 text-white/65'
                              : 'border border-dashed border-bloomora-line/50 text-bloomora-text-muted',
                        )}
                      >
                        {cell.day}
                      </div>
                    ))}
                  </div>
                </div>
              )
            })}
          </div>
        </div>

        <p
          className={cn(
            'mt-auto pt-6 text-center text-[24px] font-semibold',
            onPhoto ? 'text-white/80' : 'text-bloomora-violet',
          )}
        >
          bloomoraplanner.com
        </p>
      </div>
    </div>
  )
})

function StatBlock({
  value,
  label,
  hint,
  onPhoto,
}: {
  value: string
  label: string
  hint: string
  onPhoto: boolean
}) {
  return (
    <div className="min-w-0 text-center">
      <p
        className={cn(
          'text-[40px] font-bold tabular-nums leading-none',
          onPhoto ? 'text-white' : 'text-bloomora-deep',
        )}
      >
        {value}
      </p>
      <p
        className={cn(
          'mt-2 text-[20px] font-bold',
          onPhoto ? 'text-white/85' : 'text-bloomora-violet',
        )}
      >
        {label}
      </p>
      <p
        className={cn(
          'mt-1 text-[18px] font-semibold leading-snug',
          onPhoto ? 'text-white/65' : 'text-bloomora-text-muted',
        )}
      >
        {hint}
      </p>
    </div>
  )
}
