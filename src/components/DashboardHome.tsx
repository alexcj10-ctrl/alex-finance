/* oxlint-disable jsx-a11y/media-has-caption, next/no-img-element */
/* Le anteprime sono decorative; il player completo con controlli è nella lezione. */
import {
  ArrowRight,
  BookOpenCheck,
  Check,
  Play,
  Star,
  Target,
  Trophy,
} from 'lucide-react';

import { Button } from '@/components/ui/button';
import { PushNotificationCard } from './PushNotificationCard';
import {
  Progress,
  ProgressLabel,
  ProgressValue,
} from '@/components/ui/progress';
import {
  phaseLabels,
  type Lesson,
  type LessonProgressStatus,
} from '../data/lessons';
import type { LearningSummary } from '../lib/learning-progress';

const statusLabels: Record<LessonProgressStatus, string> = {
  da_fare: 'Da fare',
  in_corso: 'In corso',
  completata: 'Completata',
};

type DashboardHomeProps = {
  lessons: readonly Lesson[];
  missionLesson?: Lesson;
  summary: LearningSummary;
  getLessonStatus: (lessonId: string) => LessonProgressStatus;
  onOpenLesson: (lessonId: string) => void;
  onOpenLessons: () => void;
  onOpenTrophies: () => void;
};

export function DashboardHome({
  lessons,
  missionLesson,
  summary,
  getLessonStatus,
  onOpenLesson,
  onOpenLessons,
  onOpenTrophies,
}: DashboardHomeProps) {
  const recentLessons = lessons
    .filter((lesson) => lesson.disponibilita === 'disponibile')
    .slice(0, 3);
  const missionVideo = missionLesson?.variantiVideo[0];

  const stats = [
    {
      label: 'Lezioni fatte',
      value: summary.completedLessonCount,
      icon: BookOpenCheck,
      tone: 'green',
      action: onOpenLessons,
    },
    {
      label: 'Da fare',
      value: summary.todoLessonCount,
      icon: Target,
      tone: 'red',
      action: onOpenLessons,
    },
    {
      label: 'Punti',
      value: summary.totalPoints,
      icon: Star,
      tone: 'gold',
      action: onOpenTrophies,
    },
    {
      label: 'Trofei',
      value: summary.unlockedTrophyCount,
      icon: Trophy,
      tone: 'neutral',
      action: onOpenTrophies,
    },
  ] as const;

  return (
    <div className="dashboard-view view-shell">
      <section className="journey-hero" aria-labelledby="journey-title">
        <img
          className="journey-tactical-art"
          src="/images/tactical/tavola-cammino.svg"
          alt=""
          aria-hidden="true"
        />
        <div className="journey-identity">
          <img
            className="journey-crest"
            src="/images/poggio-mirteto-logo.png"
            alt="Stemma ufficiale del Poggio Mirteto Calcio"
          />
          <div>
            <p className="section-kicker section-kicker-light">
              Quaderno tattico / Giocatore
            </p>
            <h1 id="journey-title">Il tuo percorso</h1>
            <p className="journey-mantra">
              Impara. Guarda. Applica. Cresci.
            </p>
          </div>
        </div>

        <Progress value={summary.overallProgress} className="journey-progress">
          <ProgressLabel>Completato</ProgressLabel>
          <ProgressValue>{() => `${summary.overallProgress}%`}</ProgressValue>
        </Progress>
      </section>

      <section className="home-stats" aria-label="Il tuo riepilogo">
        {stats.map((stat) => (
          <button
            key={stat.label}
            type="button"
            className={`home-stat home-stat-${stat.tone}`}
            aria-label={`${stat.label}: ${stat.value}`}
            onClick={stat.action}
          >
            <span className="home-stat-icon" aria-hidden="true">
              <stat.icon className="size-5" />
            </span>
            <span>
              <strong>{stat.value}</strong>
              <small>{stat.label}</small>
            </span>
          </button>
        ))}
      </section>

      {missionLesson ? (
        <section
          className="next-mission"
          aria-labelledby="next-mission-title"
          data-lesson-id={missionLesson.id}
          data-phase={missionLesson.fase}
        >
          <button
            type="button"
            className="next-mission-media"
            aria-label={`Apri la lezione ${missionLesson.titolo}`}
            onClick={() => onOpenLesson(missionLesson.id)}
          >
            {missionVideo ? (
              <video
                muted
                playsInline
                preload="metadata"
                tabIndex={-1}
                aria-hidden="true"
              >
                <source
                  src={`${missionVideo.percorsoVideo}#t=0.1`}
                  type="video/mp4"
                />
              </video>
            ) : null}
            <span className="mission-play" aria-hidden="true">
              <Play className="size-6 fill-current" />
            </span>
          </button>

          <div className="next-mission-copy">
            <p className="section-kicker section-kicker-light">
              Prossima missione
            </p>
            <span className="mission-phase">
              {phaseLabels[missionLesson.fase]}
            </span>
            <h2 id="next-mission-title">{missionLesson.titolo}</h2>
            <div className="mission-reward">
              <Star className="size-4 fill-current" aria-hidden="true" />+
              {missionLesson.punti} punti
            </div>
            <Button
              type="button"
              size="lg"
              className="primary-cta"
              onClick={() => onOpenLesson(missionLesson.id)}
            >
              Continua{' '}
              <ArrowRight className="ml-auto size-5" aria-hidden="true" />
            </Button>
          </div>
        </section>
      ) : summary.availableLessonCount > 0 ? (
        <section
          className="next-mission next-mission-complete"
          aria-labelledby="next-mission-title"
        >
          <span className="mission-finish-icon" aria-hidden="true">
            <Trophy className="size-8" />
          </span>
          <div className="next-mission-copy">
            <p className="section-kicker section-kicker-light">
              Prossima missione
            </p>
            <span className="mission-phase">Percorso completato</span>
            <h2 id="next-mission-title">Ottimo lavoro!</h2>
            <Button
              type="button"
              size="lg"
              className="primary-cta"
              onClick={onOpenLessons}
            >
              Rivedi le lezioni{' '}
              <ArrowRight className="ml-auto size-5" aria-hidden="true" />
            </Button>
          </div>
        </section>
      ) : (
        <section
          className="next-mission next-mission-complete"
          aria-labelledby="next-mission-title"
        >
          <span className="mission-finish-icon" aria-hidden="true">
            <Target className="size-8" />
          </span>
          <div className="next-mission-copy">
            <p className="section-kicker section-kicker-light">
              Prossima missione
            </p>
            <span className="mission-phase">In preparazione</span>
            <h2 id="next-mission-title">Aspetta l’assegnazione del coach</h2>
          </div>
        </section>
      )}

      <PushNotificationCard />

      <section className="dashboard-section" aria-labelledby="recent-title">
        <header className="section-heading section-heading-action">
          <div>
            <p className="section-kicker">Il tuo percorso</p>
            <h2 id="recent-title">Ultime lezioni</h2>
          </div>
          <button type="button" className="text-link" onClick={onOpenLessons}>
            Vedi tutte <ArrowRight className="size-4" aria-hidden="true" />
          </button>
        </header>

        <div className="recent-lessons">
          {recentLessons.length === 0 ? (
            <div className="lessons-empty-state">
              <BookOpenCheck className="size-5" aria-hidden="true" />
              <strong>Nessuna lezione assegnata</strong>
              <span>Il coach sta preparando il tuo prossimo allenamento.</span>
            </div>
          ) : null}
          {recentLessons.map((lesson, index) => {
            const status = getLessonStatus(lesson.id);
            const isCompleted = status === 'completata';

            return (
              <button
                key={lesson.id}
                type="button"
                className="recent-lesson"
                data-lesson-id={lesson.id}
                data-phase={lesson.fase}
                data-status={status}
                onClick={() => onOpenLesson(lesson.id)}
              >
                <span className="recent-lesson-media" aria-hidden="true">
                  <span className="recent-lesson-number">
                    {String(index + 1).padStart(2, '0')}
                  </span>
                  <Play className="recent-lesson-play size-4 fill-current" />
                  <span
                    className={
                      isCompleted
                        ? 'recent-check recent-check-done'
                        : 'recent-check'
                    }
                  >
                    {isCompleted ? <Check className="size-4" /> : null}
                  </span>
                </span>
                <span className="recent-lesson-copy">
                  <small>{phaseLabels[lesson.fase]}</small>
                  <strong>{lesson.titolo}</strong>
                  <span className="recent-lesson-description">
                    {lesson.descrizioneBreve}
                  </span>
                </span>
                <span
                  className={`lesson-progress-label lesson-progress-${status}`}
                >
                  {statusLabels[status]}
                </span>
              </button>
            );
          })}
        </div>
      </section>
    </div>
  );
}
