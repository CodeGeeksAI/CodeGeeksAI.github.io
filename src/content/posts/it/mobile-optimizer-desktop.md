---
title: "Mobile Optimizer diventa un’app per Mac. Gestisci il tuo Android senza usare il terminale"
description: "Scopri cosa occupa spazio sul tuo smartphone o tablet Android e come archiviare foto e video sul Mac o su un NAS con una copia verificata."
pubDate: 2026-12-23
lang: it
translationKey: mobile-optimizer-desktop
githubRepositories: [CodeGeeksAI/mobile-optimizer]
urlSlug: mobile-optimizer-android-su-mac
tags: [android, macos, open-source, ai]
author: Fedele Mantuano
draft: false
---

Prima di partire, vorrei liberare spazio su Android senza perdere le foto. Collego il dispositivo al Mac e apro Mobile Optimizer, che funziona sia con gli smartphone sia con i tablet Android. La scansione trova 460 immagini e 29 video. Da dove conviene cominciare?

Le foto occupano circa 95 MB. I video **9,5 GB**. Anche cancellando tutte le immagini recupererei appena un centesimo dello spazio che potrei ottenere archiviando i video. E avrei perso 460 foto.

Ho aperto **Mobile Optimizer** sul Mac per capire quali file valesse la pena archiviare. Partiamo da un video e seguiamolo dal dispositivo Android fino alla sua cartella sul Mac o sul NAS.

## Dal terminale all'applicazione MAC

Nella [prima guida a Mobile Optimizer](/it/blog/sistemare-telefono-android-mobile-optimizer/) usavamo il plugin da Claude Code o Codex per analizzare il telefono. Oggi puoi aprire una finestra sul Mac, guardare l’anteprima di un video e scegliere dove copiarlo. Per farlo bastano i comandi dell’app. L’assistente è disponibile se preferisci descrivere a parole i file che cerchi.

Questa prima versione è per **Mac con chip Apple Silicon**. Se il progetto prenderà piede, realizzeremo l’app anche per **Windows e Linux**.

## La prima connessione

> **Attenzione · Primo avvio su macOS**
>
> Questa prima versione di Mobile Optimizer usa una firma ad hoc e Apple non ha autenticato l’app. Scarica **Mobile-Optimizer-macOS-arm64.zip** e **SHA256SUMS** dalla [stessa release del progetto](https://github.com/CodeGeeksAI/mobile-optimizer/releases). Per controllare lo ZIP, digita `shasum -a 256` in Terminale, aggiungi uno spazio, trascina lo ZIP nella finestra e premi Invio. Il risultato deve coincidere con il valore accanto al nome dello ZIP in **SHA256SUMS**.
>
> Estrai lo ZIP, trascina l’app in **Applicazioni** e aprila dal Finder. Se macOS avvisa che Apple non può verificare l’assenza di malware, procedi solo se ti fidi della provenienza e il checksum corrisponde.
>
> 1. Fai clic su **Fine** (**Done**) per conservare l’app. **Sposta nel Cestino** la rimuove.
> 2. Apri **Impostazioni di Sistema → Privacy e sicurezza** e scorri fino a **Sicurezza**.
> 3. Accanto a **Mobile Optimizer**, fai clic su **Apri comunque** (**Open Anyway**), se disponibile.
> 4. Autenticati se richiesto e conferma con **Apri**.
>
> **Fermati** se macOS segnala che l’app è danneggiata o contiene malware. [Guida Apple per aprire le app in sicurezza](https://support.apple.com/it-it/102445).

Per collegare un telefono o un tablet Android serve un **cavo USB dati**. Un cavo di sola ricarica porta corrente, ma manca del collegamento necessario a scambiare dati. Se sul telefono compare il fulmine e l’app continua ad aspettare un dispositivo, prova un cavo con cui hai già trasferito file.

Se il tuo dispositivo Android ha una porta USB-C, puoi usare anche uno di questi cavi. Scegli in base alla porta del computer.

- **USB-C (ovale)** · [Amazon Basics USB-C → USB-C, 0,9 m](https://link.amazon/B0d5gvOeV)
- **USB-A (rettangolare)** · [Amazon Basics USB-A → USB-C, 0,9 m](https://www.amazon.it/dp/B085SBD8LC)

1. Apri Mobile Optimizer. Python è incluso. Se manca **ADB**, il programma che permette al Mac di comunicare con Android, l’app ti propone la licenza e il download degli strumenti di Google.
2. Segui il passaggio della nostra guida per [attivare il debug USB e autorizzare il collegamento](/it/blog/sistemare-telefono-android-mobile-optimizer/#attiva-il-debug-usb-e-autorizza-il-collegamento). Collega il cavo, sblocca il dispositivo e autorizza il tuo Mac. Quando hai finito puoi disattivare il debug USB.
3. Apri **Panoramica**. Controlla il nome del dispositivo accanto al pallino verde **Connesso** e scegli **Analizza il telefono**. Qui vedo subito il livello di carica e i **67,5 GB disponibili** sul tablet.

![Schermata iniziale Panoramica con il tablet connesso via ADB, la carica all’80% e 67,5 GB disponibili](/images/posts/mobile-optimizer-desktop/overview-it.webp)

## Tre numeri per rispondere a tre domande

Per capire quanto spazio recupererei archiviando i video, apro **Spazio** e lascio selezionato **Tutti i file condivisi**. La capacità dell’intero dispositivo e il peso dei file accessibili rispondono a domande diverse.

![Grafico dell’intero dispositivo, file accessibili e tabella delle categorie con i video in testa](/images/posts/mobile-optimizer-desktop/storage-it.webp)

| Domanda | Risposta della prova |
| --- | --- |
| Quanto spazio usa Android nel complesso? | 37,8 GB su 105 GB |
| Quanti dati può leggere questa scansione? | 1.395 file per 9,7 GB |
| Quale tipo di file occupa di più? | 29 video per 9,5 GB |

La differenza tra 37,8 e 9,7 GB comprende anche il sistema operativo e dati privati delle applicazioni. Non puoi concludere che ci siano 28,1 GB di spazzatura da eliminare.

Prova a scegliere la cartella della fotocamera e controlla il percorso riportato accanto a **File accessibili**. Il grafico **Intero dispositivo** continua a mostrare la capacità generale. Cambiano il conteggio e le categorie della cartella misurata. Verifica anche l’ora della scansione, soprattutto se hai appena spostato dei file.

## La prima prova la farei con un video solo

Apri **File**, entra nei filtri e scegli i video. Puoi restringere la ricerca per data, guardare l’anteprima e spuntare il file che ti interessa. Selezionare tutte le corrispondenze ha un effetto diverso dall’aprire una miniatura. Controlla il numero degli elementi selezionati.

![Comandi della vista File per filtrare, cambiare vista e selezionare le corrispondenze](/images/posts/mobile-optimizer-desktop/files-it.webp)

Scegli **Copia** e una cartella del Mac. Nella revisione controlla che il percorso termini proprio nella cartella che hai scelto. Conferma e aspetta la verifica. Poi apri il filmato nel Finder e controlla che sul tablet sia ancora disponibile.

A questo punto torna alla Panoramica. Se lo spazio libero è rimasto uguale, la copia ha fatto esattamente il suo lavoro.

**Sposta** aggiunge un passaggio. Per ogni file, prima di rimuovere l’originale da Android, l’app lo ricontrolla e verifica che la copia a destinazione abbia la stessa dimensione e la stessa impronta **SHA-256**. Può valere anche una copia identica già presente. Se l’originale è cambiato o la copia non supera la verifica, l’app lascia l’originale sul dispositivo. Se trova un file con lo stesso nome ma contenuto diverso, segnala il conflitto e preserva entrambi. Per i ricordi importanti, tieni un secondo backup.

### Come ritrovare i file dopo la copia

In **Impostazioni → Trasferimenti** scegli come organizzare le cartelle. Con **Anno e mese**, foto e video finiscono in sottocartelle come `2026/12`, mentre un PDF resta direttamente nella cartella scelta. **Mantieni le cartelle originali** conserva la struttura di Android. **Tutti i file nella cartella scelta** riunisce i file allo stesso livello.

![Impostazioni Trasferimenti con Anno e mese selezionato e la ricerca estesa dei duplicati disattivata](/images/posts/mobile-optimizer-desktop/settings-it.webp)

**Cerca duplicati in tutta la destinazione** è disattivato all’inizio. Attivalo se nel tuo archivio potrebbero già esserci file rinominati o salvati altrove. Vale per qualsiasi tipo di file. L’app percorre le sottocartelle, individua i file della stessa dimensione e ne confronta il contenuto. **Questa ricerca rallenta la copia**, soprattutto su un NAS con molte cartelle, perché il Mac deve consultare l’archivio attraverso la rete.

Immagina di copiare `gita.mp4` nella cartella `2026/12` del NAS con la ricerca dei duplicati disattivata. L’app guarda solo se in quella cartella esiste già un file chiamato `gita.mp4`. Se il contenuto è identico, evita di copiarlo di nuovo. Se il contenuto è diverso, segnala un conflitto e conserva entrambi i file. Un video identico salvato come `vacanze.mp4` o in un’altra cartella sfugge a questa ricerca.

Quando scrive una nuova copia, l’app ne confronta la dimensione e l’impronta SHA-256 con quelle dell’originale su Android. Questo controllo conferma che il video è arrivato integro e avviene anche con la ricerca dei duplicati disattivata.

In **Impostazioni → Destinazioni** puoi registrare per quel dispositivo una cartella del Mac, un disco esterno o una condivisione di rete già montata nel Finder. Per esempio, registra la cartella dei video sul NAS con il nome **Archivio video** e scegli di mantenere le cartelle originali solo per quella destinazione. Nella revisione puoi anche cambiare l’organizzazione per un singolo trasferimento e controllare i percorsi prima di confermare.

Se la rete cade, ricollega lo stesso volume e lo stesso telefono. In **Attività** puoi vedere quali file sono già stati verificati. In **File** scegli **Riprendi** per esaminare il trasferimento interrotto.

## Cosa pulire e cosa lasciare al suo posto

Se vuoi recuperare 5 GB senza toccare le foto, prova **Piano per liberare spazio** e seleziona **Conserva le foto**. Il risultato è una stima. Decidi tu quali passaggi eseguire.

In **Spazio → Pulizia** vale la pena aprire i gruppi e controllare il contenuto. Per i file personali, quando disponibile, preferisco il **Cestino locale**. Finché la copia è valida puoi recuperarla sul Mac anche senza il telefono. Per ripristinarla nella cartella originale serve lo stesso dispositivo e il percorso deve essere libero. Un file spostato sul NAS va invece cercato nella destinazione indicata in Attività.

In **Applicazioni** ordina per dimensione e controlla l’ultimo uso. Se Android non ha registrato l’uso di un’app, potrebbe semplicemente mancare lo storico. Azzerare i dati può cancellare account locali, impostazioni e contenuti offline. Se il dubbio riguarda la sicurezza, abbiamo dedicato [un articolo separato alla scansione con il plugin](/it/blog/controllare-app-android-mobile-optimizer/).

## Come sta il tuo dispositivo Android?

Apri **Diagnostica → Salute** per una lettura d’insieme. Nell’esempio il dispositivo ha l’80% di carica, la batteria è a 20,5 °C e il controller ne indica lo stato come **Buona**. La carica dice quanta energia resta oggi. Lo stato riporta come Android valuta la batteria. Nella stessa scheda trovi RAM disponibile, spazio libero, tempo dall’ultimo riavvio e data della patch Android.

![La scheda Salute riunisce batteria, RAM, spazio, tempo dall’ultimo riavvio e patch Android](/images/posts/mobile-optimizer-desktop/health-it.webp)

Se la galleria si blocca quando apri un album, passa a **Prestazioni**. Scegli quanti processi visualizzare e premi **Misura prestazioni**. L’app legge la memoria e campiona la CPU per due secondi. Fai una misura a riposo e ripetila mentre apri l’album. Puoi così vedere quali processi impegnano la CPU o occupano più RAM proprio durante il rallentamento. I loro nomi restano sul Mac. **Storico** raccoglie le misurazioni disponibili per quel dispositivo.

![La scheda Prestazioni prima della misura, con cinque processi per elenco e i quattro interventi da esaminare](/images/posts/mobile-optimizer-desktop/performance-it.webp)

### Esamina un intervento

Ogni pulsante apre una revisione che descrive cosa verrà chiesto ad Android. Puoi leggerla, tornare indietro oppure confermare quel singolo intervento.

- **Cache delle app** chiede ad Android di liberare spazio eliminando dati temporanei delle applicazioni. Le app possono impiegare più tempo al primo avvio mentre ricostruiscono la cache. Confronta lo spazio libero prima e dopo per vedere quanto hai recuperato.
- **App in background** chiede ad Android di chiudere le app che tiene in memoria in attesa di riutilizzarle. I servizi attivi continuano a funzionare. La RAM liberata può essere occupata di nuovo e un’app chiusa dovrà ripartire quando la riapri.
- **Ricompilazione app** chiede ad Android di usare i profili d’uso per ottimizzare il codice delle app. Tieni il dispositivo collegato. L’operazione può durare diversi minuti, scaldarlo e saltare alcune app. Per valutarne l’effetto, riprova ad aprire lo stesso album.
- **Animazioni** cambia la durata delle animazioni di finestre e transizioni. Con **Durata dimezzata**, per esempio, il passaggio fra due schermate finisce prima. Da **Attività** puoi rivedere la modifica e ripristinare i valori precedenti quando il ripristino è disponibile.

## Che cosa fa l’AI e dove finiscono i dati

Nella scheda **File**, prova a scrivere «Sposta i cinque video più grandi». L’assistente interpreta la richiesta. L’app cerca sul dispositivo, seleziona i file corrispondenti e prepara lo spostamento. Scegli la destinazione se manca, poi controlla quantità, dimensione e percorsi nella finestra di revisione. Puoi tornare alla selezione e cambiarla. **Solo la tua conferma nell’interfaccia avvia il trasferimento**. Da qui valgono le stesse verifiche di **Sposta**.

Molte richieste, compresa la ricerca dei video più grandi, vengono interpretate sul Mac. Se colleghi un fornitore AI, questo può aiutare a tradurre una richiesta in filtri. In **Privacy** puoi controllare quali informazioni può ricevere, fra cui la domanda e lo spazio totale e quello disponibile. Se servono dettagli personali, l’app ti mostra il testo proposto e a chi verrebbe inviato, e ti chiede il consenso. L’elenco dei file, le anteprime e i contenuti restano fuori dalla richiesta al modello. I video dell’esempio passano da Android alla cartella che hai approvato. Puoi eseguire lo stesso trasferimento con filtri e pulsanti anche senza un account AI.

Il plugin e l’app usano **lo stesso motore Python** per selezionare i file, verificare le copie ed eseguire gli interventi. Sul Mac, **React e TypeScript** disegnano le viste e **Tauri**, con un livello in **Rust**, collega i comandi della finestra al motore locale.

## Al banco di un negozio di informatica

Un cliente porta il telefono in negozio per farsi copiare i video prima di cambiarlo. In **Impostazioni → Modalità operatore**, il tecnico sceglie **Avvia sessione cliente**. Può registrare il disco del laboratorio tra le **Destinazioni professionali**. Il modello predefinito crea una cartella distinta per data, dispositivo e sessione. Anche se il cliente successivo porta lo stesso modello, i due archivi hanno percorsi diversi.

Il tecnico seleziona i video, sceglie **Copia** per lasciare gli originali al cliente, controlla il percorso nella revisione e conferma. Dopo aver verificato la consegna, sceglie **Termina sessione**. L’app cancella chat, ricerche, anteprime e selezioni del cliente. Gli archivi consegnati restano al loro posto e i dati di recupero e il registro della sessione restano isolati. Per il cliente seguente il tecnico può riutilizzare la destinazione professionale e ripartire da una selezione vuota.

## Da dove partire

- [Scarica lo ZIP per Mac Apple Silicon](https://github.com/CodeGeeksAI/mobile-optimizer/releases/latest/download/Mobile-Optimizer-macOS-arm64.zip)
- [Consulta il manuale in italiano](https://github.com/CodeGeeksAI/mobile-optimizer/blob/main/docs/desktop/guida-utente.md)
- [Esplora il codice e compila l’app](https://github.com/CodeGeeksAI/mobile-optimizer/blob/main/desktop/LEGGIMI.md)
