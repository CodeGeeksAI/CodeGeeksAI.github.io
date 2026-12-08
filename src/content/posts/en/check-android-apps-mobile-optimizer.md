---
title: "Suspicious apps on your Android? Run an antivirus scan from your computer with mobile-optimizer, the plugin for your AI assistant"
description: "Scan installed apps with ClamAV on your computer, trace disruptive popups, and see how optional DNS filtering works."
pubDate: 2026-12-07
lang: en
translationKey: mobile-optimizer-security
githubRepositories: [CodeGeeksAI/mobile-optimizer]
urlSlug: check-android-apps-mobile-optimizer
tags: [android, cybersecurity, clamav, claude-code, codex]
author: Fedele Mantuano
draft: false
---

You’re reading on your phone when an ad suddenly appears over the page. You close it. When it comes back, you wonder which app opened it and whether an antivirus would flag any of your installed apps. Tracing the popup means observing the phone while the window is visible. An antivirus scan needs the app files themselves.

With **mobile-optimizer 0.3.0**, you can do both checks from your computer using Claude Code or Codex. We tried the plugin’s security features on a Samsung phone running Android 15.

## Before you start

You need **mobile-optimizer**, **Python 3.10 or later**, and **ADB**, the tool that lets your computer talk to Android over USB. Open a local agent session on the computer connected to the phone. Use a data cable, turn on **USB debugging** on your phone, and accept the authorization prompt. You can check the connection with `$mobile-doctor` in Codex or `/mobile-optimizer:mobile-doctor` in Claude Code. If the agent sees the phone as `unauthorized`, unlock the screen and look for the USB debugging prompt. [How to install the plugin and connect your phone](/en/blog/tune-up-android-phone-mobile-optimizer/)

For the scan you also need **ClamAV**, an antivirus engine that runs on your computer. The plugin passes it the files to check. ClamAV uses **signatures**, which are rules and fingerprints that help it recognize known threats. The first time you set it up, you need to download the program and its signature database.

## Install ClamAV and download its signatures

### On a Mac with Homebrew

Open **Terminal** on your Mac and install ClamAV.

```bash
brew install clamav
```

Then run the lines below. The block creates `freshclam.conf` from the sample only if the file is missing. It removes the `Example` line from the copy because that line tells FreshClam the file is still a sample. `freshclam` downloads the signatures. [Setting up ClamAV with Homebrew](https://docs.clamav.net/manual/Installing/Packages.html#homebrew)

```bash
cd "$(brew --prefix)/etc/clamav" && {
  if [ ! -e freshclam.conf ]; then
    sed '/^Example$/d' freshclam.conf.sample > freshclam.conf
  fi
  freshclam && clamscan --version
}
```

If you already have `freshclam.conf` and FreshClam says it still contains the `Example` line, open the file, change the line to `#Example`, and try again. On a Mac with Homebrew the database is usually in `$(brew --prefix)/var/lib/clamav`.

### On Debian, Ubuntu, or Windows

- **Debian and Ubuntu.** Run `sudo apt install clamav clamav-freshclam`. The `clamav-freshclam` service normally downloads and updates the signatures. On a system that uses systemd, you can request an immediate check with `sudo systemctl restart clamav-freshclam` and read the result with `journalctl -u clamav-freshclam -n 30`. [ClamAV packages for Linux](https://docs.clamav.net/manual/Installing/Packages.html)
- **Windows.** Install the official ClamAV package or extract its ZIP to a writable folder. Add the folder containing `clamscan.exe` and `freshclam.exe` to `PATH` so your terminal and agent can find them. If `freshclam.conf` is missing, copy `conf_examples\freshclam.conf.sample` to `freshclam.conf` in the installation folder and change the `Example` line to `#Example`. Reopen PowerShell and your agent, then run `freshclam.exe` and `clamscan.exe --version`. [Install ClamAV](https://docs.clamav.net/manual/Installing.html) · [Configure FreshClam](https://docs.clamav.net/manual/Usage/Configuration.html)

### Update the signatures and check their date

On a Mac, run `freshclam` again from any folder before a new scan. On Windows, use `freshclam.exe`. A line ending in `is up-to-date` means that database is current. Check the version and date with `clamscan --version`, or `clamscan.exe --version` on Windows. [How ClamAV updates its signatures](https://docs.clamav.net/manual/Usage/SignatureManagement.html)

Here is what we saw in our test.

```text
ClamAV 1.5.5/28204/Mon Dec  7 07:25:44 2026
```

`1.5.5` is the program version, `28204` is the daily database revision, and the date tells you when it was generated. On our first attempt we saw only `ClamAV 1.5.5`. The plugin listed the apps and ClamAV checked **zero APKs** because the database was missing. Once we downloaded the signatures, the antivirus scan could start. To try the engine before starting the full scan, save a small text file called `test.txt` and run `clamscan --no-summary test.txt` from the same folder. The expected result is `OK`.

## Scan the installed apps

Keep the phone connected over USB. In our test, the scan continued while the screen was locked. Enter the command for your environment in the **agent chat**.

| Agent | Message to send |
| --- | --- |
| Codex | `$mobile-optimizer:mobile-security scan` |
| Claude Code | `/mobile-optimizer:mobile-security scan` |

The plugin starts by listing the **packages installed in the primary personal profile**. There can be far more packages than app icons. Android also counts preinstalled components, system services, and resource packages, many of which run in the background or have no icon to open.

An **APK** is a file containing an Android app’s program or resources. The same app can have a main APK and extra files, such as language- or processor-specific files. One app icon can represent several APKs. [How Android delivers an app in multiple APKs](https://developer.android.com/guide/app-bundle/app-bundle-format#split_apks)

The plugin locates the APKs and attempts to copy every file it can access over USB onto your computer’s disk, including those extra files. Files in Downloads, private app data, work profiles, and Secure Folder are outside the scope of this check. [Mobile Optimizer scanning guide](https://github.com/CodeGeeksAI/mobile-optimizer/blob/main/README.md#scan-installed-apps)

ClamAV works on **temporary copies** in a private local folder. The plugin gathers a batch of APKs, scans it, removes those copies, and moves to the next batch. The originals stay on the phone and the report stays on the computer. `freshclam` uses the internet to update the database. The APK scan itself runs locally.

The time it takes depends on how many APKs there are, their size, the USB connection, and how long ClamAV takes to open the files. The report is written at the end. While you wait, you can ask the agent for a concrete update.

> Is the scan still running? Is the phone responding over USB? Can you tell how many files have been scanned, or can you only see that copies are still coming in?

We unplugged the cable to test what would happen. After reconnecting it, we asked the agent to check the connection. ADB saw the phone as authorized, and we saw more batches of APKs reach the Mac while the same scan was still running.

### How to read the result

In the report, look at **how many APKs were listed**, **how many were scanned**, and **the date of the signatures**. The first count is how many files the plugin found. The second shows how many received an antivirus result. **“No detection”** applies only to the files scanned with those signatures. If ClamAV reports a threat, the report shows the file and the signature that detected it.

You might see a result like the one from our test. The plugin listed **1,038 APKs**. ClamAV scanned **957** of them and detected no threats in those files. The other **81** were left out for several reasons.

| Report outcome | What it means |
| --- | --- |
| 72 APKs with ClamAV errors | The antivirus returned an error and the report keeps only a generic message. These files have no result. |
| 6 APKs could not be copied | The USB transfer failed for these files. ClamAV needs a local copy to scan them. |
| 3 APKs exceeded scan limits | Two files reached ClamAV’s limit on the amount of data to examine. One reached the limit on the number of files inside. The examination of those components remained incomplete. |

### ClamAV’s scan limits

An APK is an archive that can contain many files or other archives. ClamAV limits the size of an individual file, the total amount of data to examine including extracted contents, the number of files inside, and how many layers of nested archives it opens. It also sets a time limit. These limits prevent a single archive from consuming too many resources. When the antivirus reaches a limit, some of the contents may remain unchecked. [Scan limits in the ClamAV manual](https://github.com/Cisco-Talos/clamav/blob/main/docs/man/clamscan.1.in#L1315-L1339)

## Find the app behind a popup with `security observe-ad`

A popup that appears **over another app** can be an overlay, a separate window drawn on top. Android knows which app owns that window. `security observe-ad` asks Android which windows are visible at two different moments. [Guided popup check in the plugin manual](https://github.com/CodeGeeksAI/mobile-optimizer/blob/main/README.md#investigate-a-popup-and-review-removal)

1. **Leave the popup open.** Write “An ad popup is visible on the phone. Start the guided check with mobile-security.” If the agent finds a single candidate window, it shows the app identifier, window type, and time, and saves a preview on your computer.
2. **Dismiss just the popup by hand.** Reply immediately in the same chat with “I closed only the popup. Finish the previous check.” The agent runs `security observe-ad --after` with the saved preview. It needs to do this **within two minutes** of the first observation.
3. **Read the attribution.** The plugin checks that the candidate window is gone and the same app version is still installed. If the check succeeds, it saves a report. An ambiguous observation stays **pending review**.

For example, imagine an ad over the Weather app. The first observation finds one overlay belonging to `com.example.torcia`, a made-up identifier. You dismiss the ad and stay in Weather. If the second observation confirms that the window is gone, the report can attribute it to the flashlight app. If it finds several possible windows or the popup disappears before the first check, its source remains uncertain. An ad inside a web page may be part of the page itself, without a separate Android window.

If you see a **notification**, press and hold it on the phone to see which app sent it. For example, if it shows Chrome and you can see a website name in the notification, find that site in Chrome’s notification settings and review its permission.

With a report that attributes a popup or records an antivirus detection, you can ask “Show me the removal preview for `com.example.torcia`,” using the identifier in your report. The agent shows the version, the evidence, what happens to the app’s data, and any recovery options. Removal requires separate approval for that version. [App removal preview](https://github.com/CodeGeeksAI/mobile-optimizer/blob/main/README.md#review-and-uninstall-an-app)

## What `dns plan` does and why it can filter ads

When an app wants to contact a site or service, it often knows its name, for example `ads.example`. **DNS** replies with the address the app can connect to. A filtering DNS service recognizes names on its advertising and tracking lists. If it blocks a name, the app gets no usable address for that request and the ad may fail to load. [How AdGuard Public DNS works](https://adguard-dns.io/en/public-dns.html)

The plugin uses Android’s **Private DNS** setting. When you choose a service, Android sends its requests over an encrypted connection. The provider receives the names of the sites and services the phone requests. The filter can work across apps that use Android’s DNS. [Android’s guide to Private DNS](https://support.google.com/android/answer/9654714?hl=en)

### What would change with AdGuard

The **mode** tells Android how to handle Private DNS. You can leave it on **Automatic**, turn it off, or choose a specific provider. The **hostname** is the name of the server Android should use when you choose that provider.

In our test we asked, “Prepare a DNS plan with AdGuard Public DNS.” `dns plan` read the phone’s settings, saved the original values on the Mac, and showed this preview.

| Setting | Before the plan | After applying the plan |
| --- | --- | --- |
| Private DNS mode | Android’s default setting | Use the provider specified below |
| Provider hostname | No server chosen manually | `dns.adguard-dns.com` |

The plan is a preview. After you approve it, `dns apply` sets AdGuard’s server as the Private DNS provider and checks that the phone can find the address of a test site. You can also create a plan with another provider’s hostname. In our test, we stopped at the preview.

### Filter limits and how to undo the change

Imagine `news.example` serves both the articles and the banner ads. A DNS filter can block the whole name `news.example`. If it did, the browser would lose access to the articles as well. That is why DNS filtering alone can leave some ads visible. Apps or browsers that use their own DNS service can also bypass the filter. If the filter blocks a domain an app needs, that feature may stop working.

If the connection check fails immediately after applying the plan, the plugin attempts to restore the saved settings. If you notice problems later, you can restore them in two ways.

- **From your computer.** Ask the agent, “Restore the original DNS settings using the saved plan.” The agent shows the `dns restore` preview and asks you to confirm.
- **From your phone, even without internet access.** Open **Settings**, search for **Private DNS**, choose the mode given in the plan’s recovery instructions, and save. In our case, the plan specified **Automatic**. If you used a specific provider, also restore its hostname.

Keep the plan on your computer so you can look up the previous settings. [DNS plans and recovery in the plugin manual](https://github.com/CodeGeeksAI/mobile-optimizer/blob/main/README.md#enable-or-restore-dns-ad-filtering)
