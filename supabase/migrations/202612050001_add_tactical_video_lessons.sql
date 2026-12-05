begin;

insert into private.lesson_rules (
  lesson_id, points, minimum_video_percent, minimum_quiz_percent,
  phase, macro_phase, active, eligible_birth_years
) values
  ('progressione-attacco-profondita', 60, 100, 0,
    'progressione', 'possesso', true, array[2014, 2015]::smallint[]),
  ('progressione-cambio-corsia-lato-libero', 60, 100, 0,
    'progressione', 'possesso', true, array[2014, 2015]::smallint[]),
  ('pressione-alta-chiudi-sinistra', 50, 100, 0,
    'pressione_alta', 'non_possesso', true, array[2014, 2015]::smallint[]);

insert into private.lesson_video_requirements (
  lesson_id, variant_id, position, active, duration_seconds
) values
  ('progressione-attacco-profondita', 'attaccante', 1, true, 12.000),
  ('progressione-attacco-profondita', 'centrocampista', 2, true, 12.000),
  ('progressione-cambio-corsia-lato-libero', 'cambio-lato', 1, true, 18.000),
  ('pressione-alta-chiudi-sinistra', 'pressione-sinistra', 1, true, 12.000);

do $migration$
declare
  quiz record;
  new_question_id uuid;
begin
  for quiz in
    select * from (values
    (
      'progressione-attacco-profondita', 1,
      'Quando conviene scattare nello spazio dietro la difesa?',
      '[{"id":"a","label":"Appena la squadra recupera palla, anche se il portatore è chiuso"},{"id":"b","label":"Quando il portatore può giocare in avanti e lo spazio dietro è libero"},{"id":"c","label":"Solo dopo che la palla è già stata passata"},{"id":"d","label":"Appena l’avversario vede la mia corsa"}]'::jsonb,
      'b',
      'Partendo quando il portatore può servire la corsa, puoi arrivare nello spazio al momento giusto.',
      'Guarda insieme palla e spazio: parti quando puoi essere servito dietro la difesa.'
    ),
    (
      'progressione-attacco-profondita', 2,
      'Qual è la differenza tra le due corse mostrate nei video?',
      '[{"id":"a","label":"In entrambi i video parte il compagno più arretrato"},{"id":"b","label":"L’attaccante torna verso la palla in entrambi i video"},{"id":"c","label":"Il centrocampista aspetta sempre sulla stessa linea dell’attaccante"},{"id":"d","label":"L’attaccante parte da una posizione più avanzata, il centrocampista si inserisce da dietro"}]'::jsonb,
      'd',
      'Entrambi possono attaccare lo spazio dietro la difesa, partendo da posizioni diverse.',
      'Confronta le posizioni di partenza: il centrocampista arriva da dietro, l’attaccante parte più avanti.'
    ),
    (
      'progressione-attacco-profondita', 3,
      'Un compagno è già partito nello spazio che volevi attaccare. Come puoi aiutarlo?',
      '[{"id":"a","label":"Offro un appoggio oppure attacco un altro spazio libero"},{"id":"b","label":"Scatto subito nello stesso spazio"},{"id":"c","label":"Mi fermo dietro un avversario"},{"id":"d","label":"Corro accanto al compagno per ricevere il suo stesso passaggio"}]'::jsonb,
      'a',
      'Occupando spazi diversi, date al portatore più soluzioni.',
      'Evitate di chiamare la palla nello stesso spazio: cerca un altro corridoio oppure offri un appoggio.'
    ),
    (
      'progressione-cambio-corsia-lato-libero', 1,
      'Quando può essere utile cambiare corsia?',
      '[{"id":"a","label":"Quando sul lato della palla abbiamo già spazio per andare avanti"},{"id":"b","label":"Ogni volta che ricevo, prima ancora di guardare"},{"id":"c","label":"Quando gli avversari si stringono sul lato della palla e dall’altra parte c’è più spazio"},{"id":"d","label":"Quando nessun compagno è pronto a ricevere dall’altra parte"}]'::jsonb,
      'c',
      'Riconosci dove si è concentrata la pressione e sfrutta il lato più libero.',
      'Prima di cambiare corsia, controlla dove sono gli avversari e se hai un compagno pronto sul lato lontano.'
    ),
    (
      'progressione-cambio-corsia-lato-libero', 2,
      'Un avversario chiude il passaggio diretto verso l’altra fascia. Quale soluzione puoi cercare?',
      '[{"id":"a","label":"Forzo subito il passaggio diretto"},{"id":"b","label":"Cerco un appoggio interno libero per far arrivare la palla sull’altro lato"},{"id":"c","label":"Chiedo al compagno lontano di venire sempre vicino alla palla"},{"id":"d","label":"Porto la palla verso il punto dove ci sono più avversari"}]'::jsonb,
      'b',
      'Puoi cambiare corsia anche in due passaggi, usando un compagno libero dentro al campo.',
      'Se il passaggio diretto è chiuso, cerca un compagno interno che possa ricevere e giocare sull’altro lato.'
    ),
    (
      'progressione-cambio-corsia-lato-libero', 3,
      'La palla è sulla fascia opposta alla tua. Come ti prepari a un cambio di corsia?',
      '[{"id":"a","label":"Mi sposto verso la palla insieme a tutti i compagni"},{"id":"b","label":"Aspetto dietro al difensore più vicino"},{"id":"c","label":"Corro subito verso il centro per avvicinarmi al portatore"},{"id":"d","label":"Mantengo l’ampiezza e mi faccio trovare visibile e pronto a ricevere"}]'::jsonb,
      'd',
      'Restando largo e visibile dai alla squadra un’uscita sul lato opposto.',
      'Conserva lo spazio sul lato lontano e crea una linea di passaggio per chi può servirti.'
    ),
    (
      'pressione-alta-chiudi-sinistra', 1,
      'Nell’azione del video vogliamo portare il gioco verso la fascia sinistra. Cosa chiudi per prima?',
      '[{"id":"a","label":"La strada verso il centro, per accompagnare l’avversario verso la linea laterale"},{"id":"b","label":"La fascia, lasciando libero il centro"},{"id":"c","label":"Solo il passaggio all’indietro"},{"id":"d","label":"Solo lo spazio alle mie spalle, aspettando che l’avversario scelga"}]'::jsonb,
      'a',
      'Proteggendo il centro, indirizzi l’avversario verso la fascia e riduci le sue soluzioni.',
      'Chiudi prima la strada interna: altrimenti l’avversario può uscire dalla pressione passando per il centro.'
    ),
    (
      'pressione-alta-chiudi-sinistra', 2,
      'Il compagno più vicino esce in pressione sul portatore. Cosa fanno gli altri?',
      '[{"id":"a","label":"Inseguono tutti il portatore verso la fascia"},{"id":"b","label":"Aspettano fermi nelle posizioni di partenza"},{"id":"c","label":"Accorciano insieme e chiudono gli appoggi interni"},{"id":"d","label":"Si allargano sulle due fasce lasciando libero il centro"}]'::jsonb,
      'c',
      'Il primo orienta il portatore, mentre i compagni vicini tolgono le sue soluzioni dentro al campo.',
      'Accompagna l’uscita del compagno chiudendo insieme gli appoggi interni utili all’avversario.'
    ),
    (
      'pressione-alta-chiudi-sinistra', 3,
      'La palla va sulla fascia, ma i compagni sono ancora lontani. Come puoi evitare che l’avversario esca facilmente?',
      '[{"id":"a","label":"Vado da solo in tackle appena posso"},{"id":"b","label":"Contengo il portatore, proteggo il centro e do tempo ai compagni di accorciare"},{"id":"c","label":"Inseguo un secondo avversario lasciando il portatore libero"},{"id":"d","label":"Mi sposto oltre il portatore per chiudere solo la linea laterale"}]'::jsonb,
      'b',
      'Contenere il portatore dà tempo alla squadra di tornare vicina e chiudere gli appoggi.',
      'Se esci da solo, l’avversario può saltarti o trovare un appoggio libero. Mantieni chiuso il centro e aspetta il sostegno.'
    )
    ) as seed (
      lesson_id, position, prompt, choices, correct_choice_id,
      feedback_correct, feedback_incorrect
    )
  loop
    insert into public.quiz_questions (lesson_id, position, prompt, choices, active, is_demo)
    values (quiz.lesson_id, quiz.position::smallint, quiz.prompt, quiz.choices, true, false)
    returning id into new_question_id;

    insert into private.quiz_answer_keys (
      question_id, correct_choice_id, feedback_correct, feedback_incorrect
    ) values (
      new_question_id, quiz.correct_choice_id, quiz.feedback_correct, quiz.feedback_incorrect
    );
  end loop;
end;
$migration$;

commit;
