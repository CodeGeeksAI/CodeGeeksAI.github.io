---
title: "One MIME part, two UUEncode files: what can the recipient open?"
description: "mail-parser 4.17.0 extracted only the first file. What changed in the parser, and why does it matter which files a mail client makes available?"
pubDate: 2026-12-28
lang: en
translationKey: uuencode-apple-mail
githubRepositories: [SpamScope/mail-parser]
urlSlug: uuencode-apple-mail
tags: [email, python, digital-forensics]
author: Fedele Mantuano
draft: false
---

An email can declare one attachment while carrying two UUEncode files inside that same part. **Can the recipient open a file that an email analyzer missed?** Answering that question takes two observations of the same message: which files the analyzer extracts and which files the client lets the recipient save.

We know what happened in mail-parser 4.17.0. Reyyan Ahmed reported that it decoded the first block and returned `has_defects=False` even when other data remained in the original part. The report covered both message bodies and attachments. [Issue #212](https://github.com/SpamScope/mail-parser/issues/212)

## How can two files occupy one part?

In the sample, the MIME headers describe an attachment called `a.bin`. Within its body, UUEncode represents bytes as text and gives each block a filename. The first block is called `a.bin` and contains the three bytes spelling `Cat`. The second is called `b.bin` and contains the three bytes spelling `Dog`. Both files can be recovered from the same part.

When you attach two documents in the usual way, your client creates a multipart message and uses MIME boundaries to separate the parts. In this example the second name belongs to the inner UUEncode format. An analyzer can correctly build a MIME tree with one part and still extract only a fraction of its contents. RFC 2045 allows private transfer encodings such as `x-uuencode`. It does not prescribe how many internal blocks a decoder should recover. [RFC 2045 §6.3](https://www.rfc-editor.org/rfc/rfc2045.html#section-6.3) · [RFC 2046 §5.1.1](https://www.rfc-editor.org/rfc/rfc2046.html#section-5.1.1)

Consider a service that hashes each extracted file. With version 4.17.0 it would record only the hash of `Cat`. If a recipient’s client also let them save `Dog`, the report would omit a file the user could open. The parser result is documented. The client behavior in that example is the hypothesis to check.

## Reading the line `#0V%T`

This line represents `Cat`. Its first character tells us **how many bytes** the line decodes to. The ASCII value of `#` is 35. Subtracting 32 gives 3. The next four characters, `0V%T`, carry the data. Subtracting 32 from each ASCII value gives 16, 54, 5 and 52. The same 24 bits can be read in two groupings.

| Grouping | Values |
| --- | --- |
| Four 6-bit groups | `010000 110110 000101 110100` |
| Three 8-bit bytes | `01000011 01100001 01110100` |
| Bytes in hexadecimal | `43 61 74` → `Cat` |

**Octal** appears in the permissions field, for example `644` on a block’s opening line. This follows the Unix convention: one octal digit represents three permission bits, read (4), write (2) and execute (1). So `644` gives the owner read and write access (6), the group read access (4) and everyone else read access (4). The data in `#0V%T` uses the six-bit encoding described above. [uuencode(5) format](https://man.openbsd.org/uuencode.5)

## What does `HIDDEN` mean?

In the original `.eml` file, the word `HIDDEN` occupies a line between the end of the first block and the start of the second. Opening `a.bin` gives you `Cat`, and opening `b.bin` gives you `Dog`. The line between them belongs to neither file. The word `NOTE` would have served the same purpose.

With the fix, mail-parser keeps an excerpt of that text in a diagnostic field called `residual_text`. If `mail` is the result of parsing the sample, you can read it in the Python console:

```text
>>> mail.payload_encoding_defects[0]["residual_text"]
'HIDDEN\r\n'
```

`[0]` selects the first diagnostic entry. Python displays the line ending after the word as `\r\n`. In the exported JSON, follow `payload_encoding_defects[0].residual_text` from the top level to find the same value. The two extracted files appear in the `attachments` list. [JSON example in PR #213](https://github.com/SpamScope/mail-parser/pull/213)

## What mail-parser recovers after the fix

| On the same sample | mail-parser 4.17.0 | With PR #213 |
| --- | --- | --- |
| Primary file | `a.bin` → `Cat` | `a.bin` → `Cat` |
| Second complete block | Absent from the extracted files | `b.bin` → `Dog`, marked `recovered=True` |
| Diagnostics | `has_defects=False` | `has_defects=True`, with a `PayloadEncodingDefect` |

The fix preserves the original MIME part. The recovered file refers back to that part (`source_part=0` in the sample), so a reader can distinguish the declared attachment from additional recovered data. The tests documented in the PR verified both files’ bytes on Python 3.9 through 3.15. [PR #213](https://github.com/SpamScope/mail-parser/pull/213)

## Which files can the recipient save?

We have one observation for **Apple Mail 16.0 on macOS 27.3**. The source of the delivered message contained both blocks. The attachment view offered only `a.bin`. Opening the local sample and saving that file yielded `43 61 74`, or `Cat`. For this client and sample, the recipient had access to the same file the old parser returned. [Result documented in the PR](https://github.com/SpamScope/mail-parser/pull/213)

The question remains open for other clients. **Does any client make the second file available from the normal message view?** To compare observations we need the client name and version, operating system, whether the message was delivered or opened locally, and the bytes of the files saved. A second file containing `44 6f 67` (`Dog`) would answer that question for the client under test.
