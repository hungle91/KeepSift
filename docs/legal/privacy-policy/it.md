# Informativa sulla privacy di KeepSift

[English](en.md) · [Tiếng Việt](vi.md) · [简体中文](zh.md) · [繁體中文](zh_Hant_TW.md) · [日本語](ja.md) · [한국어](ko.md) · [Español](es.md) · [Français](fr.md) · [Deutsch](de.md) · [Português](pt.md) · [Русский](ru.md) · [العربية](ar.md) · [हिन्दी](hi.md) · [Bahasa Indonesia](id.md) · [ไทย](th.md) · [Bahasa Melayu](ms.md) · **Italiano** · [Türkçe](tr.md) · [Polski](pl.md) · [Nederlands](nl.md)

Ultimo aggiornamento: 9 dicembre 2026

KeepSift è un’app per Android che mostra cosa occupa la memoria del telefono, trova foto duplicate e simili e ti aiuta a liberare spazio. Questa informativa spiega quali dati tratta l’app, cosa esce dal telefono e quali scelte hai. Questa è una traduzione della [versione inglese](en.md). In caso di differenze, prevale la versione inglese.

## In breve

- Le tue foto, i tuoi video, i file audio e i relativi hash vengono analizzati sul telefono e non vengono mai caricati online.
- Non c’è alcun account e non serve accedere. Non gestiamo server nostri.
- I dati escono dal telefono solo tramite i servizi Google: gli annunci nella versione gratuita, gli acquisti su Google Play e, solo se attivi «Invia dati anonimi», le statistiche di utilizzo e i rapporti sugli arresti anomali.
- Puoi disattivare «Invia dati anonimi» in qualsiasi momento in Impostazioni e modificare le tue scelte sugli annunci in Impostazioni › «Scelte sulla privacy degli annunci», dove è presente.

## 1. Chi siamo

KeepSift è pubblicata da Xocami Studio, nome commerciale di Lê Viết Hùng, sviluppatore individuale con sede in Vietnam. Lê Viết Hùng è il titolare del trattamento dei dati personali descritti in questa informativa («noi»).

Contatti: [support@xocami.com](mailto:support@xocami.com)

## 2. Dati che restano sul telefono

### 2.1 Autorizzazioni

- **Foto e video.** Necessaria per misurare lo spazio che occupano, elencare i video per dimensione e trovare foto duplicate e simili. Su Android 14 e versioni successive puoi consentire solo le foto selezionate; in tal caso l’app lavora solo con quelle. Su Android 11 e 12 l’app chiede invece l’accesso alla memoria, che usa solo per i file multimediali.
- **Audio.** Richiesta solo quando apri la categoria Audio.
- **Notifiche.** Richiesta solo quando tocchi il pulsante nella schermata di scansione, per mostrare l’avanzamento della scansione.
- **Posizione delle foto.** Richiesta solo quando apri la schermata di compressione delle foto. L’app la usa solo per copiare il luogo in cui è stata scattata una foto dalla foto originale alla sua copia compressa. La posizione resta sul telefono e non viene mai inviata da nessuna parte. È facoltativa: se la rifiuti, le copie compresse non hanno la posizione e la compressione funziona comunque.

L’app legge i file solo tramite la libreria multimediale di Android (MediaStore). Non chiede l’accesso a tutti i file, alla posizione del tuo dispositivo, ai tuoi contatti o ai tuoi account.

### 2.2 Cosa salva l’app sul telefono

- Un indice dei tuoi contenuti multimediali: l’ID nella libreria multimediale, tipo, dimensione, larghezza e altezza, date, nome dell’album e della cartella, e se un elemento è tra i preferiti o è uno screenshot.
- Hash delle foto (checksum SHA-1 e hash percettivi), con valori di nitidezza e luminosità, usati per trovare foto duplicate e simili.
- Gruppi di foto duplicate, la foto che si suggerisce di tenere e il motivo del suggerimento.
- Cronologia pulizia: data, azione, numero di elementi e dimensione.
- Registri di compressione: da quale foto originale proviene ogni copia compressa, così che l’app non suggerisca una foto originale e la sua copia come duplicati e possa proporre di spostare gli originali nel cestino. Le copie compresse sono normali foto salvate in `Pictures/KeepSift/`; disinstallare l’app non le elimina.
- Impostazioni: se hai visto la schermata di benvenuto, l’interruttore «Invia dati anonimi», se KeepSift Pro è sbloccato, la lingua scelta e le scelte di consenso conservate dal modulo di consenso di Google.

Niente di tutto questo viene inviato a noi o ad altri. L’indice, gli hash, i gruppi e la cronologia pulizia sono esclusi dal backup di Android. Se sul tuo dispositivo il backup è attivo, Android può eseguire il backup delle impostazioni nel tuo Account Google secondo i termini di Google.

### 2.3 Eliminazione dei file

«Sposta nel cestino» sposta i file nel cestino di sistema di Android, che li conserva fino a 30 giorni; lì continuano a occupare spazio. «Elimina definitivamente» elimina i file in modo permanente. Entrambe le azioni richiedono la tua conferma in una finestra di dialogo di Android.

Disinstallando l’app, o cancellandone lo spazio di archiviazione nelle impostazioni di Android, si eliminano tutti i dati che l’app salva sul telefono. Le tue foto, i tuoi video e i file audio non vengono eliminati.

## 3. Dati che escono dal telefono

### 3.1 Annunci nella versione gratuita (Google AdMob)

La versione gratuita mostra banner pubblicitari in alcune schermate, come i risultati della scansione, e al massimo un annuncio a schermo intero per sessione dopo che hai terminato una pulizia. Gli annunci non compaiono mai mentre è in corso una scansione o una pulizia. Con KeepSift Pro l’app non carica annunci.

Per mostrare gli annunci, Google AdMob raccoglie dati dal tuo dispositivo: indirizzo IP (da cui si può dedurre una posizione approssimativa), ID pubblicità e ID set di app, interazioni con gli annunci e dati diagnostici e sugli arresti anomali del software pubblicitario. Google usa questi dati per mostrare e misurare gli annunci, prevenire le frodi e, se lo consenti, personalizzare gli annunci. Google agisce come titolare autonomo del trattamento di questi dati. Vedi [come Google usa le informazioni delle app che utilizzano i suoi servizi](https://policies.google.com/technologies/partner-sites).

Le tue scelte:

- **Spazio economico europeo, Regno Unito e Svizzera.** Il modulo di consenso di Google ti chiede di scegliere prima che gli annunci usino i tuoi dati. Se non dai il consenso, Google può mostrare annunci limitati o non personalizzati. Puoi modificare la tua scelta in Impostazioni › «Scelte sulla privacy degli annunci».
- **Stati USA con leggi sulla privacy.** Il modulo di Google ti permette di opporti alla «vendita» (sale) o alla «condivisione» (sharing) dei tuoi dati per annunci personalizzati. Aprilo in Impostazioni › «Scelte sulla privacy degli annunci».
- **Ovunque.** Nelle impostazioni Android del telefono puoi eliminare o reimpostare l’ID pubblicità, il che interrompe la personalizzazione degli annunci basata su di esso.

L’app avvia il servizio pubblicitario solo dopo aver verificato lo stato del tuo consenso.

### 3.2 Acquisti (Google Play)

KeepSift Pro è venduto tramite Google Play. Google elabora il pagamento e i dati del tuo Account Google secondo le [Norme sulla privacy di Google](https://policies.google.com/privacy); non riceviamo mai i dati della tua carta di pagamento. L’app chiede a Google Play, sul telefono, se possiedi Pro e salva la risposta sul telefono. Google ci fornisce informazioni limitate sull’ordine, come numero d’ordine, data, prezzo e paese, che usiamo solo per gestire i rimborsi e tenere la contabilità.

### 3.3 Statistiche di utilizzo e rapporti sugli arresti anomali (Google Firebase), solo se li attivi

L’interruttore «Invia dati anonimi» è disattivato per impostazione predefinita. Puoi attivarlo o disattivarlo nella schermata di benvenuto e in Impostazioni. Finché è disattivato, l’app non invia statistiche di utilizzo né rapporti sugli arresti anomali.

Quando è attivo, l’app invia:

- **Eventi di utilizzo (Google Analytics for Firebase):** scansione avviata e terminata (con numero di elementi e durata per fasce), numero di gruppi di duplicati trovati (per fasce), dimensione di una selezione (per fasce), pulizia confermata (azione e numero di elementi per fasce), ripristino dal cestino, foto compresse (livello di compressione, numero di copie e quota di spazio risparmiato, per fasce), schermata di KeepSift Pro aperta (da dove), acquisto completato, annuncio mostrato (tipo) e la lingua dell’app. Analytics registra anche eventi automatici, come la prima apertura, l’inizio di una sessione, l’aggiornamento dell’app, l’acquisto in-app e il tempo di coinvolgimento, con modello del dispositivo, versione di Android, versione dell’app e paese o regione.
- **Rapporti sugli arresti anomali (Firebase Crashlytics):** cosa non ha funzionato nel codice, modello del dispositivo, versione di Android, versione dell’app, memoria e spazio di archiviazione liberi e ora dell’arresto anomalo.

Entrambi i servizi usano ID casuali creati per ogni installazione dell’app. I dati non sono collegati al tuo nome o al tuo indirizzo email, ma, a causa di questi ID, sono pseudonimizzati e non del tutto anonimi. L’app non invia mai tramite questi servizi nomi di file, percorsi di cartelle, foto, hash, posizione o il tuo ID pubblicità.

Google tratta questi dati in qualità di nostro fornitore di servizi. Abbiamo disattivato le impostazioni di Google Analytics che consentirebbero a Google di usare i dati per i propri scopi e abbiamo disattivato Google signals. Disattivando l’interruttore, l’invio si interrompe da quel momento.

### 3.4 Email che ci invii

Se ci scrivi un’email, ad esempio con «Segnala un errore di traduzione» (che inserisce la lingua e la versione dell’app), riceviamo il tuo indirizzo email e ciò che scrivi. Li usiamo solo per risponderti e risolvere i problemi.

## 4. Basi giuridiche (Spazio economico europeo, Regno Unito e Svizzera)

- **Consenso:** statistiche di utilizzo e rapporti sugli arresti anomali; annunci personalizzati e archiviazione o lettura di dati pubblicitari sul tuo dispositivo, tramite il modulo di consenso di Google. Puoi revocare il consenso in qualsiasi momento, come descritto sopra.
- **Legittimo interesse:** mostrare annunci limitati o non personalizzati per finanziare la versione gratuita, prevenire le frodi pubblicitarie e rispondere alle tue email.
- **Contratto:** vendere KeepSift Pro e ripristinare il tuo acquisto.
- **Obbligo legale:** tenere la contabilità degli acquisti.

## 5. Chi riceve i dati

Non vendiamo i tuoi dati in cambio di denaro. I dati escono dal telefono solo verso Google, per le finalità della sezione 3: Google AdMob e Google Play come titolari autonomi del trattamento, e Google Firebase come nostro fornitore di servizi. Possiamo comunicare i dati se la legge lo richiede.

## 6. Trasferimenti internazionali

Google tratta i dati su server negli Stati Uniti e in altri paesi. Ove la legge lo richieda, questi trasferimenti si basano su garanzie come le clausole contrattuali tipo. Le email che ci invii vengono trattate in Vietnam.

## 7. Per quanto tempo vengono conservati i dati

| Dati | Conservazione |
|---|---|
| Dati sul telefono (sezione 2) | Finché non li elimini, non cancelli lo spazio di archiviazione dell’app o non disinstalli l’app |
| Eventi di utilizzo (Analytics) | 2 mesi; i report di riepilogo senza ID possono essere conservati più a lungo |
| Rapporti sugli arresti anomali (Crashlytics) | 90 giorni |
| Dati pubblicitari (AdMob) | Secondo le norme di Google |
| Informazioni sull’ordine | Per il tempo richiesto dalla normativa contabile e fiscale |
| Email | Per il tempo necessario a gestire la tua richiesta |

## 8. I tuoi diritti

A seconda di dove vivi, potresti avere il diritto di accedere ai tuoi dati personali, rettificarli o cancellarli, di limitarne il trattamento o di opporti ad esso, alla portabilità dei dati e di revocare il consenso. Per esercitarli, scrivici un’email.

Poiché l’app non ha account, non conserviamo quasi nulla che ti identifichi e potremmo non riuscire a trovare i dati che ti riguardano nei servizi di Google. I controlli che funzionano subito sono sul tuo telefono: l’interruttore «Invia dati anonimi», «Scelte sulla privacy degli annunci», le impostazioni dell’ID pubblicità di Android e la disinstallazione dell’app.

Rispondiamo entro i termini previsti dalla legge applicabile.

### Spazio economico europeo, Regno Unito e Svizzera

Hai anche il diritto di proporre reclamo alla tua autorità per la protezione dei dati.

### Stati USA con leggi sulla privacy

I residenti in California e in altri stati con leggi sulla privacy possono avere il diritto di sapere quali informazioni personali vengono raccolte, di cancellarle e correggerle e di opporsi alla loro «vendita», alla loro «condivisione» o al loro uso per la pubblicità mirata (targeted advertising). Non vendiamo informazioni personali in cambio di denaro, ma gli annunci personalizzati nella versione gratuita possono costituire «vendita», «condivisione» o pubblicità mirata ai sensi di queste leggi. Per opporti, usa Impostazioni › «Scelte sulla privacy degli annunci», dove è presente, oppure elimina l’ID pubblicità nelle impostazioni di Android. Non ti tratteremo in modo diverso perché eserciti questi diritti. Puoi avvalerti di un agente autorizzato.

Negli ultimi 12 mesi, le categorie di informazioni personali raccolte tramite l’app sono state: identificatori (ID pubblicità, ID set di app, ID di installazione, indirizzo IP); attività su internet o su altre reti (interazioni con l’app e con gli annunci); posizione approssimativa (dall’indirizzo IP); e informazioni commerciali (acquisto di KeepSift Pro). Provengono dal tuo dispositivo e da Google Play, per le finalità della sezione 3. Non vendiamo né condividiamo consapevolmente le informazioni personali di minori di 16 anni.

### Vietnam

Ai sensi della Legge sulla protezione dei dati personali n. 91/2025/QH15 e del Decreto n. 356/2025/ND-CP, hai il diritto di essere informato, di dare e revocare il consenso, di accedere ai tuoi dati, rettificarli e cancellarli, di limitare il trattamento e di opporti ad esso, e di presentare reclamo e chiedere tutela.

### Altri paesi

Potresti avere diritti in base alla legge locale. Scrivici e ti aiuteremo.

## 9. Minori

KeepSift non è destinata ai bambini. Non raccogliamo consapevolmente dati personali di minori di 13 anni (di 16 nello Spazio economico europeo). Se ritieni che un minore ci abbia inviato dei dati, scrivici e li cancelleremo.

## 10. Sicurezza

L’analisi delle foto avviene sul telefono, all’interno della sandbox delle app di Android. I dati inviati a Google viaggiano su connessioni crittografate. Non gestiamo server nostri che potrebbero subire violazioni. Nessun sistema è perfettamente sicuro, ma limitiamo i dati che escono dal telefono al minimo descritto qui.

## 11. Modifiche a questa informativa

Quando modifichiamo questa informativa, pubblichiamo la nuova versione allo stesso indirizzo con una nuova data. Se una modifica richiede un tuo nuovo consenso, ad esempio perché l’app inizierebbe a raccogliere un nuovo tipo di dati, l’app te lo chiederà prima di raccoglierli.

## 12. Contatti

Domande o richieste: [support@xocami.com](mailto:support@xocami.com)

Vedi anche i [Termini di utilizzo](../terms-of-use/it.md).
