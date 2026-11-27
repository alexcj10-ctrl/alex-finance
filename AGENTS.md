# Esordienti Analyst

Leggi [STATO_PROGETTO.md](STATO_PROGETTO.md) prima di intervenire. Il repository GitHub è `alexcj10-ctrl/alex-finance` e il ramo attivo è `feat/esordienti-analyst`.

## Architettura

- Il frontend è una SPA in React 19, Vite, TypeScript e Tailwind CSS. `src/RootApp.tsx` gestisce l’accesso e separa l’area Giocatore, in `src/App.tsx`, dall’Area Coach, in `src/coach/`.
- `src/data/lessons.ts` è il catalogo canonico. Mantieni stabili gli ID di lezioni, varianti e trofei, usati per collegare catalogo, progressi e risultati. I video didattici pubblici sono in `public/videos/` e i loghi in `public/images/`.
- `src/auth/` gestisce le sessioni. `src/services/supabase/` legge e scrive i dati autenticati. Le Vercel Functions in `api/` gestiscono le operazioni riservate, incluse iscrizioni, assegnazioni e notifiche.
- Lo schema PostgreSQL, le funzioni RPC e le policy RLS sono in `supabase/migrations/`. I contratti SQL sono in `supabase/tests/`. `docs/COACH_DASHBOARD_ARCHITECTURE.md` descrive la fondazione dell’Area Coach. Per lo stato attuale consulta il codice e le migrazioni successive.

## Sviluppo e verifiche

Usa Node.js 22.13 o superiore e pnpm 11.19.0, come indicato in `package.json`.

```sh
pnpm install --frozen-lockfile
pnpm dev
pnpm lint
pnpm build
node --test tests/coach-results-page.test.mjs tests/linea-passaggio-lesson.test.mjs
```

Per un collaudo con le API usa `vercel dev` sul progetto Vercel esistente con le variabili Development. Esegui le verifiche SQL, incluse quelle pgTAP, su un database di sviluppo con lo schema e le migrazioni del repository.

## Dati e sincronizzazione

- Conserva la separazione tra squadre e i permessi Coach `admin` e `viewer`. Usa identità e dati sintetici per il collaudo.
- Tieni i segreti server nei gestori di credenziali o nelle variabili Vercel riservate. Il prefisso `VITE_` rende il valore accessibile dal browser. Versiona solo il modello `.env.example` con valori vuoti o di esempio.
- Proteggi dati dei giocatori, dump, credenziali e materiali di lavoro in archivi privati. Usa `git add` con i percorsi espliciti e rivedi lo staging prima di ogni pubblicazione. Il repository GitHub è pubblico.
- Prima di cambiare computer, pubblica un commit verificato sul suo ramo di lavoro. Sull’altro computer controlla lo stato, esegui `git fetch origin`, poi integra solo con `git pull --ff-only` quando l’albero è pulito e l’upstream è corretto. In caso di divergenza, confronta entrambi i rami e preserva i commit locali e remoti.
