begin;

create extension if not exists pgtap with schema extensions;

select extensions.plan(4);

select extensions.results_eq(
  $$
    select lesson_id, points::int, minimum_video_percent::int, minimum_quiz_percent::int,
           phase, macro_phase, active, eligible_birth_years
    from private.lesson_rules
    where lesson_id in (
      'pressione-alta-chiudi-sinistra', 'progressione-attacco-profondita',
      'progressione-cambio-corsia-lato-libero'
    )
    order by lesson_id
  $$,
  $$
    values
      ('pressione-alta-chiudi-sinistra', 50, 100, 0,
        'pressione_alta', 'non_possesso', true, array[2014, 2015]::smallint[]),
      ('progressione-attacco-profondita', 60, 100, 0,
        'progressione', 'possesso', true, array[2014, 2015]::smallint[]),
      ('progressione-cambio-corsia-lato-libero', 60, 100, 0,
        'progressione', 'possesso', true, array[2014, 2015]::smallint[])
  $$,
  'new lessons have consistent points, phases, gating and audience'
);

select extensions.results_eq(
  $$
    select lesson_id, variant_id, position::int, active, duration_seconds::numeric
    from private.lesson_video_requirements
    where lesson_id in (
      'pressione-alta-chiudi-sinistra', 'progressione-attacco-profondita',
      'progressione-cambio-corsia-lato-libero'
    )
    order by lesson_id, position
  $$,
  $$
    values
      ('pressione-alta-chiudi-sinistra', 'pressione-sinistra', 1, true, 12.000),
      ('progressione-attacco-profondita', 'attaccante', 1, true, 12.000),
      ('progressione-attacco-profondita', 'centrocampista', 2, true, 12.000),
      ('progressione-cambio-corsia-lato-libero', 'cambio-lato', 1, true, 18.000)
  $$,
  'all four video requirements are active with the measured durations and intended order'
);

select extensions.results_eq(
  $$
    select q.lesson_id, q.position::int, k.correct_choice_id
    from public.quiz_questions q
    left join private.quiz_answer_keys k
      on k.question_id = q.id
      and exists (
        select 1
        from jsonb_array_elements(q.choices) choice
        where choice->>'id' = k.correct_choice_id
      )
    where q.lesson_id in (
      'pressione-alta-chiudi-sinistra', 'progressione-attacco-profondita',
      'progressione-cambio-corsia-lato-libero'
    )
      and q.active and not q.is_demo
    order by q.lesson_id, q.position
  $$,
  $$
    values
      ('pressione-alta-chiudi-sinistra', 1, 'a'),
      ('pressione-alta-chiudi-sinistra', 2, 'c'),
      ('pressione-alta-chiudi-sinistra', 3, 'b'),
      ('progressione-attacco-profondita', 1, 'b'),
      ('progressione-attacco-profondita', 2, 'd'),
      ('progressione-attacco-profondita', 3, 'a'),
      ('progressione-cambio-corsia-lato-libero', 1, 'c'),
      ('progressione-cambio-corsia-lato-libero', 2, 'b'),
      ('progressione-cambio-corsia-lato-libero', 3, 'd')
  $$,
  'each lesson has three live questions with a valid private answer key'
);

select extensions.is(
  (
    select count(*)
    from public.lesson_assignments
    where lesson_id in (
      'pressione-alta-chiudi-sinistra', 'progressione-attacco-profondita',
      'progressione-cambio-corsia-lato-libero'
    )
  ),
  0::bigint,
  'new lessons are left unassigned for the coach'
);

select * from extensions.finish();
rollback;
