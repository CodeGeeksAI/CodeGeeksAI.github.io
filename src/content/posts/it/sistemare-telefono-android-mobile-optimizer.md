---
title: "Prima di cambiare telefono, prova a dare una sistemata al tuo Android"
description: "Scopri cosa riempie o rallenta il tuo telefono Android e recupera spazio con mobile-optimizer, un plugin per Claude Code e Codex."
pubDate: 2026-11-30
lang: it
translationKey: mobile-optimizer
githubRepositories: [CodeGeeksAI/mobile-optimizer]
urlSlug: sistemare-telefono-android-mobile-optimizer
tags: [ai, android, claude-code, codex]
author: Fedele Mantuano
draft: false
youtubeId: Yz6OBz_xBfo
---

Il telefono ci mette sempre più tempo ad aprire le app. Quando vuoi fare un video, ti avvisa che lo spazio è quasi finito. Apri le impostazioni, vedi una barra piena e ti chiedi che cosa puoi cancellare senza perdere qualcosa che ti serve. Allora provi un’app che promette di pulire tutto in un tocco, magari ne provi anche una seconda. Dopo un po’ sei ancora al punto di partenza e inizi a guardare quanto costa un telefono nuovo.

Abbiamo creato **mobile-optimizer** per aiutarti a capire dove mettere le mani prima di spendere altri soldi. È un plugin per Claude Code e Codex, due agenti AI che puoi usare sul computer. Colleghi il telefono con un cavo USB e chiedi, per esempio, «Perché il mio Android è così pieno?». Oppure scegli uno dei comandi del plugin per partire subito dal controllo che ti interessa. L’agente legge i dati del telefono, te li spiega in italiano e ti chiede conferma prima di fare modifiche. Sul telefono non si installa nulla.

Immagina di avere soltanto 3 GB liberi e di scoprire che i video della fotocamera ne occupano 38. Già questo ti dice da dove iniziare. Se riesci a trasferire 18 GB di video sul computer, torni ad avere circa 21 GB liberi e puoi ricominciare a filmare. Se invece a rallentarti è un’app, il plugin può aiutarti a individuarla.

## Che cos’è ADB e perché serve

**ADB** sta per *Android Debug Bridge*. È lo strumento ufficiale di Google che permette a un computer di comunicare con Android. Il plugin lo usa per leggere informazioni come lo spazio libero, l’elenco delle app e le statistiche del telefono, e per eseguire le operazioni che approvi. Per collegarsi via USB serve un’autorizzazione che dai tu sullo schermo del telefono. [Guida di Android ad ADB](https://developer.android.com/tools/adb?hl=it)

## Come collegare il telefono al computer

Ti servono un telefono Android, un computer con macOS, Windows o Linux, un cavo USB che trasferisca dati, **Python 3.10 o successivo** e una versione locale di Claude Code o Codex. Alcuni cavi servono solo a caricare: se il telefono si carica ma il computer non lo vede, prova con un altro cavo.

Se il telefono ha una porta USB‑C e ti serve un cavo da comprare, scegli in base alla porta del computer. Entrambi questi modelli trasferiscono dati fino a 480 Mbps.

- **Porta USB‑C (ovale)** — [Amazon Basics USB‑C → USB‑C, 0,9 m](https://link.amazon/B0d5gvOeV)
- **Porta USB‑A (rettangolare)** — [Amazon Basics USB‑A → USB‑C, 0,9 m](https://www.amazon.it/dp/B085SBD8LC)

### Installa ADB sul computer

Apri il Terminale su Mac o Linux, oppure PowerShell su Windows. Scegli il comando per il tuo sistema:

- **macOS**, se hai Homebrew: `brew install --cask android-platform-tools`
- **Ubuntu o Debian**: `sudo apt install adb`
- **Windows**, se hai WinGet: `winget install Google.PlatformTools`

Questi comandi installano ADB sul computer. Per esempio, su Windows vedrai PowerShell scaricare e installare il pacchetto Google Platform Tools. Se usi un altro sistema o preferisci scaricare i file a mano, trovi le alternative nella guida del progetto e il pacchetto sul sito di Google. [Guida di mobile-optimizer](https://github.com/CodeGeeksAI/mobile-optimizer/blob/main/LEGGIMI.md#passo-1-installare-adb-sul-computer) · [Download Android SDK Platform-Tools](https://developer.android.com/tools/releases/platform-tools)

Apri una nuova finestra del terminale e scrivi `adb version`. Se compare qualcosa come `Android Debug Bridge version 1.0.41`, ADB è pronto. Per controllare Python usa `python3 --version` (su Windows anche `python --version`). Un risultato come `Python 3.12.8` va bene.

### Attiva il Debug USB e autorizza il collegamento

1. Sul telefono apri **Impostazioni → Informazioni sul telefono** e tocca **Numero build** sette volte. Su molti Samsung trovi questa voce sotto **Informazioni software**. Inserisci il PIN se Android te lo chiede.
2. Cerca **Opzioni sviluppatore** nelle impostazioni e attiva **Debug USB**.
3. Collega il telefono al computer e sbloccalo. Quando appare **Consentire debug USB?**, verifica che sia il tuo computer e tocca **Consenti**.
4. Nel terminale esegui `adb devices`. Se vedi una riga come `R58EXAMPLE device`, il collegamento funziona. Se leggi `unauthorized`, sblocca il telefono e accetta la richiesta. Se l’elenco è vuoto, verifica il cavo e che il Debug USB sia attivo.

Le voci dei menu possono cambiare a seconda del modello. Se ti blocchi su un passaggio, la guida del progetto indica dove cercare sui vari telefoni. [Istruzioni per marca](https://github.com/CodeGeeksAI/mobile-optimizer/blob/main/LEGGIMI.md#passo-2-attivare-le-opzioni-sviluppatore-sul-telefono)

## Come installare mobile-optimizer

Installa il plugin nell’agente che usi sul computer. I primi comandi aggiungono il catalogo Code Geeks, cioè l’elenco dei plugin da cui l’agente può scaricare mobile-optimizer. I secondi installano il plugin.

### In Claude Code

Inserisci queste due righe, una alla volta, dentro una sessione locale di **Claude Code**:

```text
/plugin marketplace add CodeGeeksAI/mobile-optimizer
/plugin install mobile-optimizer@codegeeks-mobile-optimizer
```

Dopo la prima riga vedrai il catalogo tra quelli disponibili. La seconda apre la scheda di mobile-optimizer. Per usarlo anche nelle altre sessioni sul tuo computer, scegli l’installazione per il tuo utente. Dopo l’installazione, apri una nuova sessione locale. [Guida ai plugin di Claude Code](https://code.claude.com/docs/en/plugins/install)

### In Codex

Inserisci queste due righe, una alla volta, nel **terminale del computer**:

```bash
codex plugin marketplace add CodeGeeksAI/mobile-optimizer
codex plugin add mobile-optimizer@codegeeks-mobile-optimizer
```

Dopo la prima riga Codex riconosce il catalogo. Quando la seconda termina, apri una nuova sessione locale di Codex e prova `$mobile-doctor` con il telefono collegato. [Istruzioni di installazione del progetto](https://github.com/CodeGeeksAI/mobile-optimizer/blob/main/LEGGIMI.md#passo-5-installare-il-plugin)

## I sette comandi, con un esempio per ciascuno

Ora scrivi i comandi **nella chat dell’agente**. In Claude Code iniziano con `/` e possono apparire con il nome del plugin davanti, per esempio `/mobile-optimizer:mobile-doctor`. In Codex iniziano con `$`. Puoi anche scrivere direttamente le frasi degli esempi. I risultati qui sotto sono illustrativi e seguono lo stesso telefono.

### 1. Controlla il collegamento con mobile-doctor

`/mobile-doctor` in Claude Code · `$mobile-doctor` in Codex

> Il mio Android è collegato correttamente? Dimmi quanto spazio libero ho.

L’agente controlla che ADB sia disponibile e che il telefono risulti collegato e autorizzato. Per esempio, può mostrarti il modello, la versione di Android e i **3 GB liberi** da cui partiamo.

### 2. Scopri che cosa occupa spazio con mobile-storage

`/mobile-storage` in Claude Code · `$mobile-storage` in Codex

> Perché ho così poco spazio? Mostrami le cartelle più grandi e i dieci file che occupano di più.

Il report mostra quanto pesano foto, video e altri file, poi evidenzia le cartelle e i file più grandi. Nel nostro esempio i video della fotocamera occupano **38 GB** e uno solo ne pesa quasi **4 GB**. Adesso sai dove guardare.

### 3. Trasferisci foto e video con mobile-offload

`/mobile-offload` in Claude Code · `$mobile-offload` in Codex

> Fammi vedere quali video della fotocamera girati prima del 2026 potrei spostare nella cartella Video del computer.

L’agente prepara un piano, per esempio **18 GB di video**, per la cartella che hai indicato e ti chiede se vuoi spostarli o copiarli. Se scegli di spostarli, il plugin li organizza per anno e mese e rimuove ogni originale soltanto dopo aver verificato che sul computer ci sia una copia identica. Se vuoi tenere tutto anche sul telefono, chiedi «Fai solo una copia». Puoi scegliere anche un disco esterno o una cartella di rete già accessibile dal computer.

### 4. Libera altro spazio con mobile-cleanup

`/mobile-cleanup` in Claude Code · `$mobile-cleanup` in Codex

> Mostrami quanto spazio posso recuperare svuotando le cache e togliendo i file temporanei. Fammi vedere il piano prima di procedere.

Le cache sono file di servizio che le app ricreano quando servono. Nel nostro esempio il plugin trova circa **700 MB di cache** e **40 MB di file temporanei**. Puoi scegliere quali gruppi pulire. Se compare un gruppo con foto o video, come le copie dei file che hai inviato su WhatsApp, chiedi di vedere l’elenco prima di decidere. Per quei file il plugin richiede una conferma esplicita e la cancellazione è definitiva.

### 5. Guarda quali app usi ancora con mobile-apps

`/mobile-apps` in Claude Code · `$mobile-apps` in Codex

> Quali app pesanti non apro da almeno tre mesi? Fammi l’elenco.

Potresti trovare un gioco da **1,2 GB** che hai smesso di usare. Se decidi di disinstallarlo, tieni conto che verranno cancellati anche i dati locali, per esempio i salvataggi che non sono sincronizzati. Il plugin mostra anche quali app preinstallate può rimuovere dal tuo profilo e come ripristinarle.

### 6. Indaga sui rallentamenti con mobile-performance

`/mobile-performance` in Claude Code · `$mobile-performance` in Codex

> Ora ho più spazio, ma il telefono va ancora a scatti. Controlla quali app stanno usando più memoria e processore.

L’agente legge la **RAM**, la memoria che le app usano mentre sono aperte, e le statistiche del processore. Se, per esempio, un’app di video compare in cima alla lista anche alla seconda misura, hai un’app da controllare. Se invece ti danno fastidio le transizioni tra schermate, puoi chiedere animazioni più brevi. L’agente le applica dopo il tuo sì e mostra che cosa è cambiato.

### 7. Dai un’occhiata allo stato del telefono con mobile-health

`/mobile-health` in Claude Code · `$mobile-health` in Codex

> Controlla lo stato della batteria e dimmi a quando risale l’ultimo aggiornamento di sicurezza.

Il report può indicare che Android segnala la batteria in buono stato e che l’ultimo aggiornamento di sicurezza risale al **1º settembre 2026**. A quel punto puoi verificare dalle impostazioni se ce n’è uno più recente. Ti mostra anche alcune impostazioni da controllare, come il debug wireless. È una lettura degli indicatori disponibili su Android, utile per capire dove guardare nelle impostazioni.

## Prima di cambiare telefono, prova sul tuo

Parti da `mobile-doctor` e `mobile-storage`. In pochi passaggi puoi vedere che cosa occupa spazio e decidere se spostare qualche video, togliere un’app che non usi più o indagare su un rallentamento. Se lo spazio era il problema, la differenza si vede appena torni a salvare foto e video senza l’avviso di memoria piena.

**A lavoro finito, disattiva il Debug USB.** Sul telefono apri **Impostazioni → Opzioni sviluppatore** e spegni **Debug USB**. In questo modo chiudi l’accesso via ADB su USB fino alla prossima volta che lo riattivi.

Provare per credere. Se mobile-optimizer ti è piaciuto o ti ha fatto recuperare spazio, **lasciaci una stella su GitHub**. [Vai al repository di mobile-optimizer](https://github.com/CodeGeeksAI/mobile-optimizer)
