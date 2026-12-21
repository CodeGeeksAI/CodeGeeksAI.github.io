---
title: "Da SmartThings a LocalThings su Home Assistant, senza abbonamento Samsung"
description: "Come abbiamo ricollegato lavatrice e asciugatrice via Wi-Fi, aggiornato le automazioni con Codex e recuperato lo storico dei consumi. La guida include anche Claude Code."
pubDate: 2026-12-21
lang: it
translationKey: smartthings-to-localthings-home-assistant
urlSlug: da-smartthings-a-localthings-home-assistant
tags: [home-assistant, smartthings, localthings, mcp, codex, claude-code]
author: Fedele Mantuano
draft: false
youtubeId: vzwbJTImxDs
githubRepositories: [mbillow/localthings, homeassistant-ai/ha-mcp]
---

Il 16 dicembre alle 5:30 la lavatrice e l’asciugatrice hanno smesso di comunicare con Home Assistant nello stesso identico secondo. Il router le vedeva ancora entrambe sulla rete Wi-Fi. Eppure, sulla dashboard, tutti e 31 i sensori e i comandi di SmartThings risultavano indisponibili.

Perché pagare un abbonamento per sapere se la lavatrice ha finito, quando la lavatrice e il computer su cui gira Home Assistant sono già sulla stessa rete?

È la domanda da cui siamo partiti per lo [Short su YouTube](https://www.youtube.com/shorts/vzwbJTImxDs). Con **LocalThings** siamo riusciti a far parlare direttamente Home Assistant con i due elettrodomestici. La parte che ci ha portato via più tempo è arrivata dopo, quando abbiamo riaperto il grafico dei consumi.

## Cosa è cambiato il 15 dicembre

Dal **15 dicembre 2026** Samsung richiede un piano a pagamento per usare le API SmartThings con l’[integrazione ufficiale di Home Assistant](https://www.home-assistant.io/integrations/smartthings/). Le API sono il canale attraverso cui Home Assistant chiede al cloud Samsung, per esempio, quanto manca alla fine di un lavaggio. Per i privati il piano si chiama **Developer Plan**.

La scadenza riguarda quel collegamento. Puoi continuare a usare l’app SmartThings e le routine che hai creato al suo interno. Se invece hai configurato in Home Assistant un’automazione che ti avvisa quando finisce la lavatrice, quell’automazione dipende dal sensore che le comunica la fine del ciclo. [L’annuncio di SmartThings](https://community.smartthings.com/t/changes-to-the-smartthings-integration-for-home-assistant-what-s-happening-and-what-you-need-to-do/311942) e [l’articolo di HDblog](https://www.hdblog.it/samsung/articoli/n680213/smartthings-home-assistant-piano-api-15-dicembre/) spiegano cosa cambia per chi vuole mantenere il collegamento al cloud.

Nel nostro caso Home Assistant segnalava `setup_error` e nei log mancava il campo `subscription_id` durante la registrazione agli aggiornamenti. I tempi coincidevano con la scadenza annunciata da Samsung. Quell’errore, da solo, non ci diceva quale piano fosse attivo sull’account.

## Come fa LocalThings a parlare con la lavatrice

[LocalThings](https://github.com/mbillow/localthings) è un’integrazione sviluppata dalla comunità. Le dai l’indirizzo IP della lavatrice e lei chiede direttamente all’apparecchio quali dati e comandi mette a disposizione. Home Assistant li presenta come **entità**. Lo stato del lavaggio è un’entità, il tempo residuo un’altra, il contatore dei consumi un’altra ancora.

| Con quale integrazione | Che strada fa la richiesta |
| --- | --- |
| SmartThings | Home Assistant → Internet → cloud Samsung → lavatrice |
| LocalThings | Home Assistant → rete di casa → lavatrice |

Per scoprire le funzioni dell’apparecchio, LocalThings usa lo standard OCF (*Open Connectivity Foundation*). Scambia i messaggi con il protocollo CoAP su una connessione cifrata tramite DTLS. Se il modello può inviare gli aggiornamenti, è la lavatrice ad avvisare Home Assistant quando cambia stato. Altrimenti LocalThings la interroga ogni 30 secondi.

C’è un dettaglio importante per chi vuole fare a meno di Internet. Alla prima configurazione LocalThings contatta Samsung una volta per leggere un identificativo pubblico, senza chiederti di accedere all’account. Da quel momento il collegamento funziona anche se Internet cade. L’elettrodomestico può comunque continuare a comunicare per conto suo con Samsung.

**La compatibilità dipende dal modello.** Alcuni apparecchi richiedono credenziali aggiuntive, altri espongono solo parte delle funzioni che trovi nell’app. Per questo abbiamo lasciato SmartThings configurato finché non abbiamo potuto confrontare i sensori.

## Perché conviene prenotare l’indirizzo IP

Prima di cominciare, crea un backup di Home Assistant e scaricalo sul computer. Apri l’elenco dei dispositivi connessi al router e annota l’IP di ogni elettrodomestico. Home Assistant deve poter raggiungere quegli indirizzi, quindi attenzione alla rete ospiti se isola i dispositivi tra loro.

Ti consigliamo di impostare una **prenotazione DHCP** per ogni elettrodomestico. Il server DHCP, che in casa di solito è integrato nel router, assegna gli indirizzi IP ai dispositivi. Nelle sue impostazioni associa l’indirizzo MAC della scheda Wi-Fi della lavatrice al suo IP attuale. Così, ogni volta che la lavatrice si collega, riceve lo stesso IP. Ripeti l’operazione per l’asciugatrice.

Senza prenotazione l’IP può cambiare. [La documentazione di LocalThings](https://github.com/mbillow/localthings#when-an-appliances-ip-address-changes) distingue due casi.

- Se l’elettrodomestico comunica il proprio MAC Wi-Fi a LocalThings e Home Assistant rileva il nuovo IP tramite DHCP, LocalThings aggiorna automaticamente l’indirizzo.
- Se il nuovo IP non viene rilevato, Home Assistant può continuare a mostrare l’ultimo stato noto anche quando l’apparecchio è irraggiungibile. Controlla il nuovo IP sul router, apri **Impostazioni → Dispositivi e servizi → LocalThings** e scegli **Riconfigura** dal menu dell’apparecchio. Inserisci il nuovo IP senza eliminare il dispositivo. LocalThings verifica che sia lo stesso apparecchio e conserva entità, storico e automazioni.

## Installa LocalThings da HACS o dal Marketplace

[HACS](https://www.hacs.xyz/) significa *Home Assistant Community Store*. È il catalogo da cui puoi installare e aggiornare integrazioni, schede per le dashboard e temi creati dalla comunità. Prima di installare un componente, controlla chi lo mantiene e quali versioni supporta.

**Da Home Assistant 2026.11** trovi già HACS in **Impostazioni → Marketplace**. [Il catalogo è integrato in Home Assistant](https://www.hacs.xyz/docs/marketplace/). Puoi passare direttamente all’installazione di LocalThings.

**Fino alla 2026.10**, se hai già HACS nella barra laterale, aprilo. Se ti manca, la procedura dipende da come hai installato Home Assistant.

- Con **Home Assistant OS** aggiungi `https://github.com/hacs/addons` ai repository dello store delle app. Da **Impostazioni → App → Installa app** installa e avvia **Get HACS**. Segui le istruzioni nel registro dell’app.
- Con **Home Assistant Container** segui la [procedura di download per Container](https://www.hacs.xyz/docs/use/download/download/) eseguendo lo script di HACS all’interno del container.

In entrambi i casi, dopo aver scaricato HACS riavvia Home Assistant. In **Impostazioni → Dispositivi e servizi → Aggiungi integrazione** cerca **HACS** e [completa l’autorizzazione con GitHub](https://www.hacs.xyz/docs/use/configuration/basic/).

### Aggiungi un elettrodomestico alla volta

Una volta aperto il catalogo, la procedura è breve.

1. Cerca **LocalThings** di **mbillow** e installalo. È già in catalogo. Nel vecchio HACS il pulsante si chiama **Scarica**.
2. Riavvia Home Assistant. Fin qui hai installato il software.
3. Vai in **Impostazioni → Dispositivi e servizi → Aggiungi integrazione → LocalThings** e inserisci l’IP della lavatrice.
4. Apri la scheda del dispositivo e confronta lo stato con quello che leggi sul display. Ripeti il passaggio per l’asciugatrice con il suo IP.

A questo punto puoi già usare le nuove entità. Le schede e le automazioni che avevi creato, però, cercano ancora quelle vecchie.

## Come farti aiutare da Codex o Claude Code

Prendiamo il contatore della nostra lavatrice. In SmartThings si chiamava `sensor.lavatrice_energy`. Con LocalThings è diventato `sensor.samsung_washer_da_wm_tp2_20_common_energy`. Per Home Assistant sono due sensori diversi, anche se sul display della lavatrice c’è sempre lo stesso contatore.

Cambiare una scheda a mano è facile. Trovare ogni punto in cui hai usato il vecchio sensore, capire se quello nuovo misura la stessa cosa e verificare i grafici richiede tempo. Qui ci è tornato utile [HA-MCP](https://github.com/homeassistant-ai/ha-mcp).

MCP sta per *Model Context Protocol*. È il protocollo che permette a un assistente AI come Codex o Claude Code di usare strumenti forniti da un altro programma. In questo caso il programma è un server che sa interrogare Home Assistant, leggere stati e log, cercare riferimenti nelle dashboard e modificare automazioni. Una volta finita la migrazione puoi spegnerlo. LocalThings continuerà a funzionare.

### Configura HA-MCP sulla rete di casa

Nella nostra prova usavamo Home Assistant **2026.9.3** e Codex avviava il server sul computer con `uvx` in modalità `stdio`. Oggi il progetto [considera questa modalità deprecata](https://homeassistant-ai.github.io/ha-mcp/setup/#migrate-local-stdio). Per una nuova installazione seguiamo il metodo consigliato dal progetto, che richiede **Home Assistant 2026.12.1 o successivo**. Questo requisito riguarda il server HA-MCP integrato.

1. Da **Impostazioni → Marketplace** installa **HA-MCP — Manage Home Assistant with AI** e riavvia Home Assistant.
2. In **Impostazioni → Persone** crea un account dedicato a HA-MCP. Abilita l’accesso, limitalo alla rete locale e assegna i permessi di amministratore richiesti dal server.
3. In **Impostazioni → Dispositivi e servizi → Aggiungi integrazione** cerca **HA-MCP**, scegli **HA-MCP Server** e inserisci le credenziali dell’account dedicato nel modulo di Home Assistant.
4. Se il computer è sulla stessa rete fidata, scegli **Network access → Local network** e lascia disattivato l’accesso remoto. Conferma, apri **HA-MCP Server → Configura** e copia l’URL di accesso diretto alla rete locale, quello con il percorso `/private_…`.

**Tratta quell’URL come una password.** Chi può raggiungerlo e ne conosce il percorso può agire da amministratore. Il collegamento diretto usa HTTP in chiaro. Usalo solo su una rete fidata, senza aprire porte sul router. Evita di condividere l’URL in chat, screenshot o repository. Anche se gli elettrodomestici comunicano in locale, i dati letti dall’assistente possono essere inviati al fornitore del modello. [Guida alla configurazione del server](https://github.com/homeassistant-ai/ha-mcp/blob/master/docs/in-process-server.md)

### Collega Codex CLI

Sul computer, in Bash o Zsh, esegui questa riga da sola. Incolla l’URL quando il terminale resta in attesa e premi Invio. Il testo rimane nascosto e l’URL non finisce nella cronologia della shell.

```bash
read -r -s HA_MCP_URL
```

Nello stesso terminale registra il server in [Codex](https://developers.openai.com/codex/mcp/).

```bash
codex mcp add home-assistant --url "$HA_MCP_URL"
unset HA_MCP_URL
```

Avvia `codex` e digita `/mcp`. Controlla che `home-assistant` sia connesso.

### Collega Claude Code

Se usi [Claude Code](https://code.claude.com/docs/en/mcp), apri il terminale nella cartella da cui lavorerai. Esegui `read -r -s HA_MCP_URL` come sopra, incolla l’URL e premi Invio. Poi esegui il blocco seguente.

```bash
claude mcp add --transport http --scope local home-assistant "$HA_MCP_URL"
unset HA_MCP_URL
```

Avvia `claude` nella stessa cartella e controlla la connessione con `/mcp`. Con `--scope local` la configurazione resta privata per il tuo utente e vale solo per quel progetto.

In entrambi i casi `unset` elimina la variabile dalla shell. Il client conserva l’URL nella propria configurazione locale. Se il terminale lo mostra nella conferma, evita di condividere l’output.

### Parti da una richiesta in sola lettura

Puoi iniziare così, con entrambi gli assistenti.

> Controlla lavatrice e asciugatrice in SmartThings e LocalThings. Per ogni entità usata nelle dashboard, in Energia e nelle automazioni, mostrami il vecchio ID, il possibile sostituto, l’unità di misura e lo stato attuale. Se manca un equivalente o non riesci a leggere una configurazione, segnalamelo. Non modificare nulla e non inviare comandi agli apparecchi.

Controlla la tabella prima di procedere. Per esempio, un sensore in watt misura la potenza istantanea. Un contatore in chilowattora misura l’energia accumulata. Sostituire il primo con il secondo solo perché entrambi parlano di consumi darebbe un grafico privo di senso.

Quando hai verificato le corrispondenze, prova con una singola scheda.

> Salva una copia della dashboard. Nella scheda della lavatrice sostituisci solo il sensore dello stato macchina con quello LocalThings che abbiamo verificato. Rileggi la scheda, mostrami la modifica e controlla che il nuovo sensore sia disponibile. Lascia invariati Energia, storico e automazioni.

## La nostra migrazione, dalla dashboard allo storico

Il 19 dicembre abbiamo installato **LocalThings 0.42.0** da HACS. Dopo il riavvio, tutte e **64 le entità abilitate** dei due apparecchi risultavano disponibili. Sui nostri modelli mancavano però la potenza istantanea e il consumo del singolo ciclo. Abbiamo quindi tenuto in vista i contatori cumulativi e tolto le letture che non potevamo più ottenere.

Dopo aver salvato una copia delle dashboard, abbiamo aggiornato il riepilogo, la vista **Elettrodomestici** e i due contatori in **Energia**. C’erano anche due automazioni che ci avvisavano su Telegram se un apparecchio rimaneva irraggiungibile per 30 minuti. Le gestivamo con Ansible, quindi abbiamo cambiato i riferimenti nei file da cui venivano distribuite. Altrimenti il deploy successivo avrebbe ripristinato i vecchi sensori.

A quel punto abbiamo **disabilitato SmartThings senza rimuoverlo**. Prima e dopo la disattivazione abbiamo contato le stesse 621 registrazioni di stato e gli stessi 69.560 campioni statistici orari. Eppure il grafico degli ultimi 30 giorni era vuoto.

### Perché il grafico era vuoto

Le vecchie statistiche erano ancora associate agli identificativi SmartThings. Il grafico leggeva i nuovi contatori, che avevano appena iniziato a raccogliere dati. Conservare lo storico e farlo comparire sotto i nuovi identificativi erano due operazioni distinte.

Dopo un backup abbiamo ricostruito le due serie dei consumi a partire dal 23 ottobre 2025, recuperando **17.150 campioni orari** e tenendo conto di due azzeramenti dei contatori. Abbiamo usato anche le API REST e WebSocket di Home Assistant. Il collegamento MCP si era interrotto durante il lavoro e per intervenire sulle statistiche ci serviva l’accesso diretto. Questa parte è specifica del nostro impianto e richiede di verificare le serie originali prima di importare qualsiasi dato.

Le barre sono ricomparse. In **Energia → Elettricità → Singoli dispositivi** ogni apparecchio figurava una volta sola. Poi abbiamo guardato il dettaglio del 19 dicembre.

### Mezzo chilowattora con la lavatrice ferma

Quel giorno non avevamo fatto neppure un bucato. Il grafico segnava **0,50 kWh per ciascun apparecchio**. Ecco le letture che avevamo a disposizione.

| Apparecchio | Ultimo dato SmartThings, 16 dicembre | Prima lettura LocalThings, 19 dicembre | Differenza |
| --- | ---: | ---: | ---: |
| Lavatrice | 220,0 kWh | 220,5 kWh | 0,5 kWh |
| Asciugatrice | 271,1 kWh | 271,6 kWh | 0,5 kWh |

Avevamo attribuito tutta la differenza al momento in cui Home Assistant aveva ricominciato a leggere i contatori. Il totale tornava. Era il giorno a essere sbagliato.

Nella diagnostica Samsung abbiamo trovato il campo `cumulativeDateUTC`. Entrambi i contatori avevano già raggiunto quei valori il **18 dicembre**. Abbiamo quindi registrato le letture cumulative con la data del 18. Per il dettaglio orario abbiamo usato le differenze tra letture consecutive a cinque minuti, lasciando tratteggiate le ore senza dati. Una lettura cumulativa da sola non ci dice a che ora sia partita la lavatrice.

Dopo la correzione, Energia mostrava **0,00 kWh il 19 dicembre** per entrambi. I totali del mese erano rimasti invariati, 1,8 kWh per la lavatrice e 2,3 kWh per l’asciugatrice.

Se fai la stessa migrazione, tieni aperte la dashboard e la scheda del dispositivo durante il primo ciclo completo. Confronta il programma e il tempo residuo con il display, poi controlla di quanto è salito il contatore e in quale giorno è comparso il consumo. Se hai configurato notifiche, provale separatamente. Nel nostro caso avevamo verificato le letture a riposo e lo stato delle due automazioni. Restavano da provare un ciclo reale e la consegna degli avvisi Telegram.

Il controllo più utile, alla fine, è stato anche il più semplice. Sapevamo di non aver fatto il bucato il 19 dicembre. Se avessimo guardato solo il totale del mese, non ci saremmo mai accorti dell’errore.
