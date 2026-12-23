---
title: "Mobile Optimizer diventa un’app per Mac. Gestisci il tuo Android senza usare il terminale"
description: "Un tablet, un Mac e un NAS. Come leggere i grafici dello spazio, archiviare video con copie verificate e capire cosa succede se il trasferimento si interrompe."
pubDate: 2026-12-23
lang: it
translationKey: mobile-optimizer-desktop
githubRepositories: [CodeGeeksAI/mobile-optimizer]
urlSlug: mobile-optimizer-android-su-mac
tags: [android, macos, open-source, ai]
author: Fedele Mantuano
draft: true
---

Sul tablet che ho collegato al Mac ci sono 460 immagini e 29 video. Se volessi fare spazio prima di partire, da dove mi converrebbe iniziare?

Le foto occupano circa 95 MB. I video **9,5 GB**. Anche cancellando tutte le immagini recupererei appena un centesimo dello spazio che potrei ottenere archiviando i video. E avrei perso 460 foto.

È una delle prime cose che ho capito aprendo **Mobile Optimizer** sul Mac. In questo articolo ti mostro come leggere quei numeri e come trasferire un file su un disco o un NAS, con le schermate che ho acquisito dall’app collegata a un dispositivo Android. Ho ritagliato i dati personali. I valori sono quelli della prova.

## Dal plugin alla finestra del Mac

Quando abbiamo presentato [la prima versione di Mobile Optimizer](/it/blog/sistemare-telefono-android-mobile-optimizer/), per analizzare il telefono potevi chiedere aiuto a Claude Code o Codex. L’esperienza era comoda per chi già usava quei programmi. Per chi voleva semplicemente mettere le foto sul Mac, il primo ostacolo diventava capire quale assistente installare.

Con l’app desktop colleghi il telefono, scegli una sezione e lavori con i file. Puoi arrivare fino alla copia verificata senza configurare un account AI. Se invece preferisci descrivere quello che vuoi ottenere, la casella delle richieste è sempre a portata di mano.

## La prima connessione

Per questa versione servono un **Mac con chip Apple Silicon**, un telefono o tablet Android e un cavo USB che trasferisca dati. Il dettaglio del cavo conta. Può comparire il simbolo di ricarica anche quando il Mac non riesce a vedere il telefono.

1. Nelle [release di Mobile Optimizer](https://github.com/CodeGeeksAI/mobile-optimizer/releases) cerca **Mobile-Optimizer-macOS-arm64.zip**. Se una vecchia release contiene solo il plugin, scegli quella che include l’app.
2. Estrai lo ZIP e trascina Mobile Optimizer in Applicazioni. Python è già incluso.
3. Al primo avvio, se manca ADB, l’app propone di leggere la licenza e scaricare gli strumenti di Google sul Mac. ADB è il programma che consente al computer di parlare con Android.
4. Abilita il [debug USB nelle opzioni sviluppatore](https://developer.android.com/tools/adb?hl=it), collega il cavo, sblocca il dispositivo e autorizza soltanto il computer che riconosci. Disattiva il debug quando hai finito, se non ti serve.

La distribuzione usa una firma locale ad hoc e non ha la notarizzazione Apple. macOS può bloccare la prima apertura. Controlla la provenienza del pacchetto e consulta le [istruzioni di Apple](https://support.apple.com/it-it/102445). Se compare un avviso di malware o di app danneggiata, fermati. Insieme allo ZIP trovi **SHA256SUMS** per controllare l’integrità del download.

## Tre numeri per rispondere a tre domande

Dalla **Panoramica** vedo che il tablet ha ancora 67,2 GB liberi. In questo caso posso fare le prove con calma e tenere tutti gli originali.

![Panoramica con la capacità del tablet e i pulsanti per esplorare lo spazio e preparare un piano](/images/posts/mobile-optimizer-desktop/overview-it.webp)

Apro **Spazio** e lascio selezionato **Tutti i file condivisi**. Qui è facile scambiare il totale del dispositivo con quello della cartella.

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

Per liberare spazio c’è **Sposta**. Il motore confronta il contenuto tramite SHA-256 prima di rimuovere l’originale. Anche una copia identica già presente può soddisfare questa verifica. Un file omonimo con dati diversi viene preservato. Per i ricordi importanti, prima di togliere la copia dal telefono assicurati di avere anche un secondo backup.

## Perché un PDF sul NAS può impiegare più di un video

Durante lo sviluppo abbiamo indagato su un ritardo che si presentava persino copiando un singolo PDF. Il tempo passava prima che iniziasse il trasferimento. Per trovare eventuali copie rinominate, l’app percorreva tutte le sottocartelle della destinazione. Su una condivisione di rete ogni consultazione dei metadati può comportare lavoro aggiuntivo.

Adesso **Cerca duplicati in tutta la destinazione** è disattivato di default. Puoi attivarlo in **Impostazioni → Trasferimenti** se hai già un archivio organizzato e vuoi cercare anche i file rinominati.

![La casella per la ricerca estesa dei duplicati è vuota](/images/posts/mobile-optimizer-desktop/settings-it.webp)

Per usare un NAS, monta la condivisione nel Finder e scegli una cartella dedicata. Se archivi foto di più telefoni, puoi assegnare un nome alla destinazione. L’organizzazione per anno e mese riguarda foto e video. Puoi anche conservare la struttura originale.

La verifica della copia rimane attiva anche quando la ricerca estesa è spenta. Se cade la rete, ricollega lo stesso volume e lo stesso telefono, consulta **Attività** e rivedi il trasferimento interrotto prima di riprenderlo.

## Cosa pulire e cosa lasciare al suo posto

Se vuoi recuperare 5 GB senza toccare le foto, prova **Piano per liberare spazio** e seleziona **Conserva le foto**. Il risultato è una stima. Decidi tu quali passaggi eseguire.

In **Spazio → Pulizia** vale la pena aprire i gruppi e controllare il contenuto. Per i file personali, quando disponibile, preferisco il **Cestino locale**. Finché la copia è valida puoi recuperarla sul Mac anche senza il telefono. Per ripristinarla nella cartella originale serve lo stesso dispositivo e il percorso deve essere libero. Un file spostato sul NAS va invece cercato nella destinazione indicata in Attività.

In **Applicazioni** ordina per dimensione e controlla l’ultimo uso. Se Android non ha registrato l’uso di un’app, potrebbe semplicemente mancare lo storico. Azzerare i dati può cancellare account locali, impostazioni e contenuti offline. Se il dubbio riguarda la sicurezza, abbiamo dedicato [un articolo separato alla scansione con il plugin](/it/blog/controllare-app-android-mobile-optimizer/).

## Il tablet è davvero lento?

Durante la prova la CPU era al 5,2% e la RAM disponibile era 1,9 GB. La lettura della CPU dura due secondi. Se il tablet si blocca quando apri la galleria, ripeti la misura mentre avverti il problema e confrontala con quella a riposo.

![Misura di CPU e memoria con gli interventi disponibili nella sezione Prestazioni](/images/posts/mobile-optimizer-desktop/performance-it.webp)

Nella stessa schermata Android segnala di aver completato una richiesta di ricompilazione, con la possibilità che alcune app siano state saltate. Questo messaggio da solo non dice se la galleria ora si apre più in fretta. Per capirlo ripeti l’azione che ti sembrava lenta.

In **Diagnostica → Salute** trovi anche lo stato della batteria. Nella schermata scura si vedono separatamente la carica residua dell’80% e lo stato riportato dal controller.

![Diagnostica in tema scuro con stato della batteria, temperatura e carica](/images/posts/mobile-optimizer-desktop/night-it.webp)

## Che cosa fa l’AI e dove finiscono i dati

Puoi scrivere «Mostrami i PDF» e controllare i filtri che compaiono. Alcune richieste vengono riconosciute sul Mac. Se scegli di usare un fornitore esterno, leggi la sezione **Privacy** e controlla quali informazioni verrebbero inviate e quali costi potrebbero esserci. Puoi continuare a usare i pulsanti anche senza collegare un assistente.

Sotto la finestra c’è lo stesso motore Python del plugin. React e TypeScript gestiscono l’interfaccia, Tauri e Rust collegano i controlli al motore locale. Un comando a parole e un clic passano dagli stessi controlli sui file. L’approvazione resta nella schermata di revisione.

## Da dove partire

- [Scarica lo ZIP per Mac Apple Silicon](https://github.com/CodeGeeksAI/mobile-optimizer/releases/latest/download/Mobile-Optimizer-macOS-arm64.zip)
- [Consulta il manuale in italiano](https://github.com/CodeGeeksAI/mobile-optimizer/blob/main/docs/desktop/guida-utente.md)
- [Esplora il codice e compila l’app](https://github.com/CodeGeeksAI/mobile-optimizer/blob/main/desktop/LEGGIMI.md)

La prima volta scegli un file di cui hai già una copia. Alla fine della prova dovresti saper rispondere a due domande. Dove si trova il file sul Mac? E sul telefono è rimasto oppure no?
