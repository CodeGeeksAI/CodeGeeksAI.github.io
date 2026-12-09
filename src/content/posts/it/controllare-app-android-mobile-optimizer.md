---
title: "Il tuo Android ha app sospette? Fai una scansione antivirus dal PC con mobile-optimizer, il plugin per il tuo assistente AI"
description: "Analizza le app installate con ClamAV sul computer, cerca l’origine dei popup e scopri come funziona il filtro DNS facoltativo."
pubDate: 2026-12-07
lang: it
translationKey: mobile-optimizer-security
githubRepositories: [CodeGeeksAI/mobile-optimizer]
urlSlug: controllare-app-android-mobile-optimizer
tags: [android, cybersecurity, clamav, claude-code, codex]
author: Fedele Mantuano
draft: false
youtubeId: 8Mb0y3sfoZU
---

Stai leggendo sul telefono e all’improvviso compare una pubblicità sopra la pagina. La chiudi. Quando ricapita, ti chiedi quale app l’abbia aperta e se l’antivirus troverebbe qualcosa tra le app installate. Per risalire al popup serve osservare il telefono mentre la finestra è visibile. Per il controllo antivirus servono i file delle app.

Con **mobile-optimizer 0.3.0** puoi fare entrambi i controlli dal computer con Claude Code o Codex. Abbiamo provato le funzioni di sicurezza del plugin su un Samsung con Android 15.

## Prima di cominciare

Ti servono **mobile-optimizer**, **Python 3.10 o successivo** e **ADB**, lo strumento che permette al computer di parlare con Android via USB. Apri una sessione locale dell’agente sul computer collegato al telefono. Usa un cavo dati, attiva **Debug USB** sul telefono e accetta la richiesta di autorizzazione. Puoi controllare la connessione con `$mobile-doctor` in Codex o `/mobile-optimizer:mobile-doctor` in Claude Code. Se l’agente vede il telefono come `unauthorized`, sblocca lo schermo e controlla la richiesta di debug USB. [Come installare il plugin e collegare il telefono](/it/blog/sistemare-telefono-android-mobile-optimizer/)

Per la scansione serve anche **ClamAV**, un antivirus che gira sul computer. Il plugin gli passa i file da controllare. ClamAV usa le **firme**, cioè regole e impronte che lo aiutano a riconoscere minacce note. Alla prima installazione devi scaricare sia il programma sia il suo database di firme.

## Installa ClamAV e scarica le firme

### Su Mac con Homebrew

Apri il **Terminale del Mac** e installa ClamAV.

```bash
brew install clamav
```

Poi esegui le righe qui sotto. Il blocco crea `freshclam.conf` a partire dal modello solo se il file manca. Dalla copia toglie la riga `Example`, che indica a FreshClam che il file è ancora un esempio. `freshclam` scarica le firme. [Configurazione di ClamAV con Homebrew](https://docs.clamav.net/manual/Installing/Packages.html#homebrew)

```bash
cd "$(brew --prefix)/etc/clamav" && {
  if [ ! -e freshclam.conf ]; then
    sed '/^Example$/d' freshclam.conf.sample > freshclam.conf
  fi
  freshclam && clamscan --version
}
```

Se hai già un `freshclam.conf` e FreshClam segnala che contiene ancora la riga `Example`, apri quel file, cambia la riga in `#Example` e riprova. Su Mac con Homebrew il database si trova normalmente in `$(brew --prefix)/var/lib/clamav`.

### Su Debian, Ubuntu o Windows

- **Debian e Ubuntu.** Esegui `sudo apt install clamav clamav-freshclam`. Di norma il servizio `clamav-freshclam` scarica le firme e le aggiorna. Su un sistema con systemd, puoi chiedergli un controllo immediato con `sudo systemctl restart clamav-freshclam` e leggere l’esito con `journalctl -u clamav-freshclam -n 30`. [Pacchetti ClamAV per Linux](https://docs.clamav.net/manual/Installing/Packages.html)
- **Windows.** Installa il pacchetto ufficiale di ClamAV o estrai il suo ZIP in una cartella scrivibile. Aggiungi al `PATH` la cartella che contiene `clamscan.exe` e `freshclam.exe`, così il terminale e l’agente possono trovarli. Se manca `freshclam.conf`, copia il modello `conf_examples\freshclam.conf.sample` come `freshclam.conf` nella cartella di installazione e commenta la riga `Example` con `#Example`. Riapri PowerShell e l’agente, poi esegui `freshclam.exe` e `clamscan.exe --version`. [Installazione di ClamAV](https://docs.clamav.net/manual/Installing.html) · [Configurazione di FreshClam](https://docs.clamav.net/manual/Usage/Configuration.html)

### Aggiorna le firme e controlla la data

Su Mac, per aggiornare le firme prima di un nuovo controllo, esegui di nuovo `freshclam` da qualsiasi cartella. Su Windows usa `freshclam.exe`. Una riga che termina con `is up-to-date` indica che quel database è già aggiornato. In entrambi i casi controlla la versione e la data con `clamscan --version`, oppure `clamscan.exe --version` su Windows. [Come si aggiornano le firme di ClamAV](https://docs.clamav.net/manual/Usage/SignatureManagement.html)

Nella nostra prova abbiamo visto questa riga.

```text
ClamAV 1.5.5/28204/Mon Dec  7 07:25:44 2026
```

`1.5.5` è la versione del programma, `28204` è la revisione del database giornaliero e la data indica quando è stato generato. Al primo tentativo compariva soltanto `ClamAV 1.5.5`. Il plugin ha elencato le app e ClamAV ha analizzato **zero APK** perché il database mancava. Una volta scaricate le firme, il controllo antivirus è potuto partire. Per provare il motore prima di avviare tutto il lavoro, puoi salvare un piccolo file di testo chiamato `prova.txt` ed eseguire `clamscan --no-summary prova.txt` nella stessa cartella. Il risultato atteso è `OK`.

## Avvia la scansione delle app

Tieni il telefono collegato via USB. Nel nostro test la scansione è proseguita anche con lo schermo bloccato. Scrivi nella **chat dell’agente** il comando per il tuo ambiente.

| Agente | Messaggio da inviare |
| --- | --- |
| Codex | `$mobile-optimizer:mobile-security scan` |
| Claude Code | `/mobile-optimizer:mobile-security scan` |

Il plugin parte dall’elenco dei **pacchetti installati nel profilo personale principale**. Il numero di pacchetti può essere molto più alto delle app che vedi come icone. Android conta anche i componenti preinstallati, i servizi di sistema e i pacchetti di risorse, molti dei quali lavorano in sottofondo o non hanno un’icona da aprire.

Un **APK** è un file che contiene il programma o le sue risorse. La stessa app può avere un APK principale e file aggiuntivi, per esempio per la lingua o per il tipo di processore. Quindi una sola icona può corrispondere a più APK. [Come Android distribuisce una singola app in più APK](https://developer.android.com/guide/app-bundle/app-bundle-format#split_apks)

Il plugin individua gli APK e prova a copiare sul disco del computer tutti quelli accessibili via USB, inclusi i file aggiuntivi. I file nella cartella Download, i dati privati delle app, il profilo di lavoro e la Cartella sicura restano fuori da questo controllo. [Guida alla scansione di mobile-optimizer](https://github.com/CodeGeeksAI/mobile-optimizer/blob/main/LEGGIMI.md#scansionare-le-app-installate)

ClamAV lavora sulle **copie temporanee**, in una cartella locale privata. Il plugin prepara un gruppo di APK, lo analizza, elimina quelle copie e passa al gruppo successivo. Gli originali restano sul telefono e il report resta sul computer. `freshclam` usa Internet per aggiornare il database. Durante la scansione gli APK vengono analizzati in locale.

La durata dipende dal numero e dalla dimensione degli APK, dal collegamento USB e dal tempo che ClamAV impiega ad aprire i file. Il report viene scritto al termine del lavoro. Durante l’attesa puoi chiedere all’agente un aggiornamento concreto.

> La scansione è ancora in corso? Il telefono risponde ancora via USB? Sai quanti file sono già stati analizzati o riesci solo a vedere che le copie stanno proseguendo?

Nella nostra prova abbiamo staccato il cavo per test. Dopo averlo ricollegato, abbiamo chiesto all’agente di controllare la connessione. ADB ha visto il telefono autorizzato e abbiamo osservato altri gruppi di APK arrivare sul Mac mentre lo stesso controllo era ancora in corso.

### Come leggere il risultato

Nel report guarda **quanti APK sono stati elencati**, **quanti sono stati analizzati** e **la data delle firme**. L’elenco indica i file individuati dal plugin. Il secondo numero mostra quanti hanno ricevuto un esito antivirus. **«Nessuna rilevazione»** vale per i soli file analizzati con quelle firme. Se ClamAV segnala una minaccia, il report indica il file e la firma che l’ha rilevata.

Può capitarti di vedere un risultato come quello della nostra prova. Il plugin ha elencato **1.038 APK**. ClamAV ne ha analizzati **957** e non ha rilevato minacce in quei file. Gli altri **81** sono rimasti fuori per motivi diversi.

| Esito del report | Che cosa vuol dire |
| --- | --- |
| 72 APK con errore di ClamAV | L’antivirus ha restituito un errore e il report ne conserva solo il messaggio generico. Quei file restano senza esito. |
| 6 APK non copiati | Il trasferimento via USB è fallito per quei file. ClamAV ha bisogno della copia locale per poterli analizzare. |
| 3 APK oltre i limiti di scansione | Per due file ClamAV ha raggiunto il limite alla quantità di dati da esaminare. Per uno ha raggiunto il limite al numero di file interni. L’analisi di quei componenti è rimasta incompleta. |

### I limiti di ClamAV

Un APK è un archivio che può contenere molti file o altri archivi. ClamAV pone dei limiti alla dimensione del singolo file, alla quantità totale di dati da esaminare, compresi quelli estratti, al numero di file interni e a quanti livelli di archivi può aprire uno dentro l’altro. C’è anche un limite di tempo. Queste soglie evitano che un solo archivio consumi troppe risorse. Quando l’antivirus raggiunge una soglia, parte del contenuto può restare senza controllo. [Limiti di scansione nel manuale di ClamAV](https://github.com/Cisco-Talos/clamav/blob/main/docs/man/clamscan.1.in#L1315-L1339)

## Scopri quale app mostra un popup con `security observe-ad`

Un popup che compare **sopra un’altra app** può essere una finestra sovrapposta. Android sa quale app possiede quella finestra. `security observe-ad` chiede ad Android quali finestre sono visibili in due momenti. [Verifica guidata nel manuale del plugin](https://github.com/CodeGeeksAI/mobile-optimizer/blob/main/LEGGIMI.md#verificare-un-popup-e-valutare-una-rimozione)

1. **Lascia il popup aperto.** Scrivi in chat «Sul telefono è visibile un popup pubblicitario. Avvia la verifica guidata con mobile-security». Se trova un’unica finestra candidata, l’agente mostra l’identificativo dell’app, il tipo di finestra e l’ora, e salva un’anteprima sul computer.
2. **Chiudi a mano solo il popup.** Rispondi subito nella stessa chat «Ho chiuso solo il popup. Completa la verifica di prima». L’agente esegue `security observe-ad --after` con l’anteprima salvata. Deve farlo **entro due minuti** dalla prima osservazione.
3. **Leggi l’attribuzione.** Il plugin verifica che la finestra candidata sia scomparsa e che sul telefono ci sia ancora la stessa app installata, con la stessa versione. Se la verifica riesce, salva il report. Se l’osservazione è ambigua, l’esito resta **da verificare**.

Per esempio, immagina una pubblicità sopra l’app Meteo. La prima osservazione trova una sola finestra sovrapposta di `com.example.torcia`, un nome inventato. Chiudi la pubblicità e resti sul Meteo. Se la seconda osservazione conferma che quella finestra è sparita, il report può attribuirla all’app Torcia. Se trova più finestre possibili o il popup sparisce prima del primo controllo, l’origine resta incerta. Un annuncio dentro una pagina web può essere parte della pagina stessa, senza una finestra Android separata.

Se vedi una **notifica**, tienila premuta sul telefono per vedere quale app l’ha inviata. Per esempio, se compare Chrome e nella notifica leggi il nome di un sito, cerca quel sito nelle impostazioni delle notifiche di Chrome e controlla il suo permesso.

Con un report che attribuisce il popup o segnala una rilevazione antivirus puoi chiedere «Mostrami l’anteprima di rimozione per `com.example.torcia`», usando l’identificativo del tuo report. L’agente mostra la versione, il motivo, che cosa succede ai dati dell’app e le eventuali opzioni di ripristino. La rimozione richiede un’approvazione separata per quella versione. [Anteprima di rimozione](https://github.com/CodeGeeksAI/mobile-optimizer/blob/main/LEGGIMI.md#valutare-e-disinstallare-unapp)

## Che cosa fa `dns plan` e perché può filtrare gli annunci

Quando un’app vuole contattare un sito o un servizio, spesso conosce il suo nome, per esempio `annunci.example`. Il **DNS** risponde con l’indirizzo a cui collegarsi. Un servizio DNS con filtro riconosce i nomi presenti nelle sue liste di pubblicità e tracciamento. Se blocca un nome, l’app non riceve un indirizzo utilizzabile per quella richiesta e il contenuto pubblicitario può non caricarsi. [Come funziona AdGuard DNS pubblico](https://adguard-dns.io/it/public-dns.html)

Il plugin usa l’impostazione **DNS privato** di Android. Quando scegli un servizio, Android gli invia le richieste attraverso una connessione cifrata. Il provider riceve i nomi dei siti e dei servizi richiesti dal telefono. Il filtro può agire su più app quando usano il DNS di Android. [Guida Android al DNS privato](https://support.google.com/android/answer/9654714?hl=it)

### Che cosa cambierebbe con AdGuard

La **modalità** dice ad Android come gestire il DNS privato. Puoi lasciarlo su **Automatico**, disattivarlo oppure scegliere un provider preciso. Il **nome host** è il nome del server da usare quando scegli quel provider.

Nella nostra prova abbiamo chiesto «Prepara un piano DNS con AdGuard Public DNS». `dns plan` ha letto le impostazioni del telefono, salvato i valori originali sul Mac e mostrato questa anteprima.

| Impostazione | Prima del piano | Dopo l’applicazione |
| --- | --- | --- |
| Modalità DNS privato | Impostazione predefinita di Android | Usa il provider indicato qui sotto |
| Nome host del provider | Nessun server scelto manualmente | `dns.adguard-dns.com` |

Il piano è un’anteprima. Dopo la tua approvazione, `dns apply` imposta il server di AdGuard come provider DNS privato e controlla che il telefono riesca a trovare l’indirizzo di un sito di prova. Puoi anche preparare il piano con il nome host di un altro provider. Nella nostra prova ci siamo fermati all’anteprima.

### Limiti del filtro e ripristino

Immagina che `notizie.example` serva sia gli articoli sia i banner pubblicitari. Il filtro DNS può bloccare il nome `notizie.example` per intero. Se lo facesse, il browser perderebbe l’accesso anche agli articoli. Per questo il filtro DNS da solo può lasciare visibili alcuni annunci. Anche le app o i browser che usano un servizio DNS proprio possono sfuggire al filtro. Se il filtro blocca un dominio necessario a un’app, quella funzione può smettere di funzionare.

Se la verifica della connessione fallisce subito dopo l’applicazione, il plugin tenta di tornare alle impostazioni salvate. Se noti problemi in seguito, puoi ripristinarle in due modi.

- **Dal computer.** Chiedi all’agente «Ripristina le impostazioni DNS originali usando il piano salvato». L’agente mostra l’anteprima di `dns restore` e chiede conferma.
- **Dal telefono, anche senza Internet.** Apri **Impostazioni**, cerca **DNS privato**, rimetti la modalità indicata nelle istruzioni del piano e salva. Nel nostro caso il piano indicava **Automatico**. Se usavi un provider specifico, rimetti anche il suo nome host.

Conserva il piano sul computer per ritrovare le impostazioni precedenti. [Piano e ripristino del DNS nel manuale del plugin](https://github.com/CodeGeeksAI/mobile-optimizer/blob/main/LEGGIMI.md#attivare-o-ripristinare-il-filtro-dns)
