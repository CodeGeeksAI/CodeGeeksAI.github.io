---
title: "Una parte MIME, due file UUEncode: cosa può aprire il destinatario?"
description: "mail-parser 4.17.0 estraeva solo il primo file. Vediamo cosa cambia con la correzione e perché conta sapere quali file rende accessibili il client di posta."
pubDate: 2026-12-28
lang: it
translationKey: uuencode-apple-mail
githubRepositories: [SpamScope/mail-parser]
urlSlug: uuencode-apple-mail
tags: [email, python, digital-forensics]
author: Fedele Mantuano
draft: false
---

Una mail può dichiarare un solo allegato e contenere, dentro quella stessa parte del messaggio, due file codificati con UUEncode. **Il destinatario può aprire un file che l’analizzatore di posta ha ignorato?** Per rispondere servono due osservazioni sullo stesso messaggio: quali file estrae l’analizzatore e quali file il client permette di salvare.

Sappiamo già cosa succedeva in mail-parser 4.17.0. Reyyan Ahmed ha segnalato che il parser decodificava il primo blocco e restituiva `has_defects=False` anche quando nella parte originale rimanevano altri dati. La segnalazione riguardava sia il corpo del messaggio sia gli allegati. [Issue #212](https://github.com/SpamScope/mail-parser/issues/212)

## Come fanno due file a occupare una sola parte?

Nel campione, le intestazioni MIME descrivono un allegato chiamato `a.bin`. Dentro il suo corpo, UUEncode rappresenta i byte come testo e assegna a ciascun blocco un nome di file. Il primo blocco si chiama `a.bin` e contiene i tre byte di `Cat`. Il secondo si chiama `b.bin` e contiene i tre byte di `Dog`. Sono due file recuperabili dalla stessa parte.

Per confronto, se alleghi due documenti nel modo consueto, il client crea un messaggio multipart e usa delimitatori MIME per separare le parti. Nel nostro esempio il secondo nome appartiene al formato UUEncode interno. Un analizzatore può quindi ricostruire correttamente l’albero MIME, contarvi una sola parte e tuttavia estrarre solo una porzione dei dati che contiene. La RFC 2045 ammette codifiche di trasferimento private come `x-uuencode`. Non prescrive quanti blocchi interni un decoder debba recuperare. [RFC 2045, §6.3](https://www.rfc-editor.org/rfc/rfc2045.html#section-6.3) · [RFC 2046, §5.1.1](https://www.rfc-editor.org/rfc/rfc2046.html#section-5.1.1)

Immaginiamo che un servizio calcoli un hash per ogni file estratto. Con la versione 4.17.0 registrerebbe soltanto l’hash di `Cat`. Se il client di un destinatario gli consentisse di salvare anche `Dog`, nel rapporto mancherebbe proprio un file accessibile all’utente. Il primo risultato è documentato. Il secondo è l’ipotesi da verificare sui client.

## Come leggere la riga `#0V%T`

Questa riga rappresenta `Cat`. Il primo carattere indica **quanti byte** contiene la riga decodificata. Il codice ASCII di `#` è 35. Sottraendo 32 si ottiene 3. I quattro caratteri successivi, `0V%T`, rappresentano i dati. Sottraendo 32 dal codice ASCII di ciascuno si ottengono 16, 54, 5 e 52. Per capire come tornino a essere tre byte, basta leggere gli stessi 24 bit con due raggruppamenti diversi.

| Raggruppamento | Valori |
| --- | --- |
| Quattro gruppi da 6 bit | `010000 110110 000101 110100` |
| Tre byte da 8 bit | `01000011 01100001 01110100` |
| Byte in esadecimale | `43 61 74` → `Cat` |

L’**ottale** compare nel campo dei permessi, per esempio `644` nella riga iniziale del blocco. È la convenzione Unix: una cifra ottale rappresenta tre bit, uno per lettura (4), uno per scrittura (2) e uno per esecuzione (1). Quindi `644` significa lettura e scrittura per il proprietario (6), sola lettura per il gruppo (4) e per gli altri (4). I dati di `#0V%T` seguono invece la codifica a gruppi di sei bit descritta sopra. [Formato uuencode(5)](https://man.openbsd.org/uuencode.5)

## A cosa serve la parola `HIDDEN`?

Nel sorgente del file `.eml`, la parola `HIDDEN` occupa una riga tra la fine del primo blocco e l’inizio del secondo. Aprendo `a.bin` si legge `Cat`, aprendo `b.bin` si legge `Dog`. La riga intermedia rimane fuori da entrambi. Anche la parola `NOTA` avrebbe avuto la stessa funzione.

Dopo la correzione, mail-parser conserva un estratto di quel testo nel campo diagnostico `residual_text`. Se `mail` è il risultato dell’analisi del campione, puoi leggerlo nella console Python:

```text
>>> mail.payload_encoding_defects[0]["residual_text"]
'HIDDEN\r\n'
```

`[0]` seleziona la prima voce diagnostica. Python mostra con `\r\n` il fine riga che segue la parola nel messaggio. Nel JSON esportato trovi lo stesso valore seguendo il percorso `payload_encoding_defects[0].residual_text` a partire dal livello principale. I due file estratti compaiono nell’elenco `attachments`. [Esempio JSON nella PR #213](https://github.com/SpamScope/mail-parser/pull/213)

## Cosa recupera mail-parser dopo la correzione

| Sullo stesso campione | mail-parser 4.17.0 | Con la PR #213 |
| --- | --- | --- |
| File principale | `a.bin` → `Cat` | `a.bin` → `Cat` |
| Secondo blocco completo | Assente dai file estratti | `b.bin` → `Dog`, marcato `recovered=True` |
| Diagnostica | `has_defects=False` | `has_defects=True`, con un `PayloadEncodingDefect` |

La correzione conserva la parte MIME originale. Il file recuperato porta un riferimento a quella parte (`source_part=0` nel campione), così chi legge il rapporto può distinguere l’allegato dichiarato dai dati aggiuntivi estratti. Nei test documentati nella PR, da Python 3.9 a 3.15, sono stati verificati i byte di entrambi i file. [PR #213](https://github.com/SpamScope/mail-parser/pull/213)

## Quali file può salvare il destinatario?

Abbiamo un riscontro per **Apple Mail 16.0 su macOS 27.3**. Nel sorgente del messaggio ricevuto erano presenti entrambi i blocchi. Nella vista degli allegati compariva solo `a.bin`. Aprendo il campione locale e salvando quel file abbiamo ottenuto `43 61 74`, cioè `Cat`. Per questo client, sul campione osservato, il destinatario aveva accesso allo stesso file restituito dal vecchio parser. [Risultato documentato nella PR](https://github.com/SpamScope/mail-parser/pull/213)

Rimane aperta la domanda sugli altri client. **Qualcuno rende accessibile anche il secondo file dalla normale vista del messaggio?** Per confrontare le osservazioni servono il nome e la versione del client, il sistema operativo, la modalità di apertura (file locale o messaggio ricevuto) e i byte dei file salvati. Un secondo file contenente `44 6f 67` (`Dog`) sarebbe il riscontro che cerchiamo.
