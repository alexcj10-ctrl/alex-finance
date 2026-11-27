# Stato di Esordienti Analyst

Aggiornato il 27 novembre 2026.

## Prodotto e infrastruttura

- Esordienti Analyst è una piattaforma didattica per il calcio a 9. L’area Giocatore comprende lezioni, video con varianti, avanzamento, quiz e trofei. L’Area Coach offre panoramica, rosa, schede dei giocatori, lezioni, assegnazioni per gruppo e risultati.
- Progetto Vercel `alex-finance`, ambito `alejandros-projects-a7058275`, con la radice del repository come directory di build. La produzione è stata verificata sul commit `1719145` di `feat/esordienti-analyst`. [Applicazione pubblicata](https://alex-finance-cyan.vercel.app/)
- Il repository pubblico è `alexcj10-ctrl/alex-finance`. Lo sviluppo corrente è su `feat/esordienti-analyst`. Il ramo `main` è storico e resta utile per leggere la cronologia.
- L’accesso autenticato e il repository Coach usano Supabase. PostgreSQL conserva il progresso e i risultati, con accesso vincolato dalle policy RLS. Il catalogo e i media didattici pubblici in `public/videos/`, la grafica in `public/images/` e le migrazioni si recuperano con Git. I dati operativi rimangono sul servizio Supabase esistente.

## Decisioni e punti di continuità

- `src/data/lessons.ts` definisce il catalogo. Le varianti video mantengono checkpoint separati, mentre i risultati e il completamento si riferiscono alla lezione.
- L’Area Coach corrente usa il repository reale dopo l’autenticazione e distingue i permessi amministrativi dall’accesso in osservazione. Le API e le policy del database applicano i vincoli di accesso.
- Gli ultimi interventi applicativi hanno introdotto Web Push e rafforzato l’autorizzazione delle API Coach (`79be803`, `1719145`). Lo schema relativo è nella migrazione `202611190001_web_push_notifications.sql`.
- I materiali di lavoro esclusi da Git stanno fuori dal clone. È prevista la conservazione in un archivio privato. La disponibilità cloud è in verifica.

## Prossimi passi

1. Riprodurre lint, build e test Node su un clone pulito, seguendo [AGENTS.md](AGENTS.md).
2. In Development, verificare accesso e separazione tra Giocatore, Coach amministratore e Coach osservatore, finestra di iscrizione, filtro delle lezioni per gruppo, quiz e tracciamento video.
3. Verificare l’invio Web Push su un dispositivo compatibile e lo stato delle relative migrazioni e variabili Development. Usare dati di prova e conservare i valori riservati nel gestore esistente.
