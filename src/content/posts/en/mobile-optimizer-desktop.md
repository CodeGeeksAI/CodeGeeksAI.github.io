---
title: "Mobile Optimizer comes to the Mac. Manage your Android without the terminal"
description: "Find out what takes up space on your Android phone or tablet and how to archive photos and videos on a Mac or NAS with a verified copy."
pubDate: 2026-12-23
lang: en
translationKey: mobile-optimizer-desktop
githubRepositories: [CodeGeeksAI/mobile-optimizer]
urlSlug: mobile-optimizer-android-on-mac
tags: [android, macos, open-source, ai]
author: Fedele Mantuano
draft: false
---

Before a trip, I want to free up space on Android and keep my photos. I connect the device to my Mac and open Mobile Optimizer, which works with both Android phones and tablets. The scan turns up 460 images and 29 videos. Where should I start?

The images take up about 95 MB. The videos take up **9.5 GB**. Deleting every image would free about a hundredth of the space I could get back by archiving the videos. And I'd be down 460 photos.

I opened **Mobile Optimizer** on my Mac to work out which files were worth archiving. Let’s follow one video from the Android device to a folder on the Mac or a NAS.

## From the terminal to the Mac app

In our [first Mobile Optimizer guide](/en/blog/tune-up-android-phone-mobile-optimizer/), we used the plugin from Claude Code or Codex to inspect a phone. Now you can open a Mac window, preview a video and pick a folder to copy it to. The buttons cover the whole transfer. The assistant is there if you prefer to describe the files you want.

This first release runs on **Apple Silicon Macs**. If the project gains traction, we’ll build the app for **Windows and Linux** too.

## The first connection

> **Warning · First launch on macOS**
>
> This first release has an ad hoc signature and Apple hasn’t notarized it. Get **Mobile-Optimizer-macOS-arm64.zip** and **SHA256SUMS** from the [same project release](https://github.com/CodeGeeksAI/mobile-optimizer/releases). To check the download, type `shasum -a 256` in Terminal, add a space, drag the ZIP into the window and press Return. Compare the result with the value beside the ZIP’s name in **SHA256SUMS**.
>
> Extract the ZIP, drag the app into **Applications** and open it from Finder. If macOS says Apple cannot check the app for malware, proceed only if you trust the source and the checksum matches.
>
> 1. Click **Done** to keep the app. **Move to Trash** removes it.
> 2. Open **System Settings → Privacy & Security** and scroll down to **Security**.
> 3. Next to **Mobile Optimizer**, click **Open Anyway** if available.
> 4. Authenticate if prompted and confirm with **Open**.
>
> **Stop** if macOS reports that the app is damaged or contains malware. [Apple’s guide to safely opening apps](https://support.apple.com/en-us/102445).

Use a **USB data cable** to connect your Android phone or tablet. A charge-only cable supplies power but lacks the connection needed to exchange data. If the charging icon appears and the app keeps waiting for a device, try a cable you’ve used to transfer files.

If your Android device has a USB-C port, either of these cables will work. Choose the one that matches the port on your computer.

- **USB-C (oval)** · [Amazon Basics USB-C → USB-C, 0.9 m](https://link.amazon/B0d5gvOeV)
- **USB-A (rectangular)** · [Amazon Basics USB-A → USB-C, 0.9 m](https://www.amazon.it/dp/B085SBD8LC)

1. Open Mobile Optimizer. Python is included. If **ADB**, the tool that lets the Mac communicate with Android, is missing, the app offers to show the license and download Google’s tools.
2. Follow our guide to [turn on USB debugging and allow the connection](/en/blog/tune-up-android-phone-mobile-optimizer/#turn-on-usb-debugging-and-allow-the-connection). Connect the cable, unlock the device and authorize your Mac. You can turn debugging off when you’re done.
3. Open **Overview**. Check the name of the connected device and run the phone analysis. The first screen shows the battery level and available storage.

![Overview with the connected tablet and its available storage](/images/posts/mobile-optimizer-desktop/overview-en.webp)

## Three numbers, three different questions

To see how much room archiving the videos would free, I open **Storage** and leave **All shared files** selected. The device total and the size of the accessible files answer different questions.

![Whole device chart, accessible files and a breakdown with videos at the top](/images/posts/mobile-optimizer-desktop/storage-en.webp)

| Question | Reading on the tablet |
| --- | --- |
| How much space is in use across Android? | 37.8 GB of 105 GB |
| How much can this scan read? | 1,395 files totaling 9.7 GB |
| Which file type accounts for most of it? | 29 videos totaling 9.5 GB |

The gap between 37.8 and 9.7 GB includes the operating system and private app data. It would be a mistake to conclude you have 28.1 GB of junk to delete.

Pick the camera folder and check the path beside **Accessible files**. **Entire device** continues to show overall capacity. The count and categories reflect the folder you measured. Check the scan time as well, especially if you've just moved some files.

## Start with one video

Open **Files**, expand the filters and choose videos. Narrow the date range, preview a clip and tick the file you want. Selecting every match has a different effect from opening a thumbnail. Check the number of selected items.

![File controls for filtering, switching views and selecting matches](/images/posts/mobile-optimizer-desktop/files-en.webp)

Choose **Copy** and a folder on your Mac. In the review, make sure the path ends with the folder you chose. Confirm and wait for verification. Then play the video from Finder and check that it's still on the tablet.

Now go back to Overview. If free space hasn't changed, Copy did exactly what it was supposed to do.

**Move** adds a step. Before removing each original from Android, the app rechecks the source and verifies that the destination file has the same size and **SHA-256** digest. An existing identical copy can satisfy that check. If the source has changed or the copy fails verification, the original stays on the device. A matching name with different contents is reported as a conflict and both files are preserved. Keep a second backup for irreplaceable files.

### Where your files go

In **Settings → Transfers**, choose how to organize folders. **Year and month** puts photos and videos in folders such as `2026/12`, while a PDF goes straight into the chosen folder. **Keep original folders** preserves the Android folder structure. **All files in the chosen folder** puts everything at the same level.

![Settings with the option to search the entire destination for duplicates turned off](/images/posts/mobile-optimizer-desktop/settings-en.webp)

**Search the entire destination for duplicates** is off by default. Turn it on if your archive might contain files you’ve renamed or saved elsewhere. It works for any file type. The app walks through subfolders, finds files of the same size and checks their contents. **This slows down copying**, especially on a NAS with many folders to inspect over the network.

Suppose you’re copying `trip.mp4` to the `2026/12` folder on your NAS with the duplicate search turned off. The app checks only whether that folder already contains a file called `trip.mp4`. If its contents match, the app skips the copy. If the contents differ, it reports a conflict and leaves both files in place. An identical video named `holiday.mp4` or stored in another folder goes undetected.

Whenever the app writes a new copy, it compares its size and SHA-256 digest with those of the original on Android. This checks that the video arrived intact, even with the duplicate search turned off.

Under **Settings → Destinations**, register a Mac folder, external drive folder or network share already mounted in Finder for this device. For example, name your NAS video folder **Video archive** and choose to keep the original folders for that destination. You can also change the layout for a single transfer and check the resulting paths before confirming.

If the network drops, reconnect the same volume and phone. In **Activity**, check which files were verified. Under **Files**, choose **Resume** to review the interrupted transfer.

## What to clean up and what to leave alone

To make room for 5 GB without touching your photos, try **Plan to free space** and select **Keep photos**. The result is an estimate. You choose which steps to carry out.

Under **Storage → Cleanup**, open the groups and check their contents. For personal files I prefer **Computer trash** when available. As long as the copy is valid, you can recover it to the Mac even without the phone. Restoring to the original folder requires the same device and an unoccupied path. For a video you moved to a NAS, look up its destination in Activity instead.

Under **Apps**, sort by size and check last use. If Android has no usage record, the history may simply be missing. Resetting an app can remove local accounts, settings and offline content. For security concerns, see our [separate article on scanning with the plugin](/en/blog/check-android-apps-mobile-optimizer/).

## How is your Android device doing?

Open **Diagnostics → Health** for an overview. Battery charge tells you how much energy is left today. Battery condition tells you how Android rates the battery. On the same screen you’ll find its temperature, available RAM, free storage, time since the last restart and Android security patch date.

![Diagnostics showing battery condition, temperature, charge and other health readings](/images/posts/mobile-optimizer-desktop/night-en.webp)

If the gallery freezes when you open an album, switch to **Performance**. Choose how many processes to list and click **Measure performance**. The app reads memory usage and samples the CPU over two seconds. Take a reading at idle and another as you open the album. Compare which processes use the most CPU or RAM during the slowdown. Process names stay on your Mac. **History** lets you revisit available readings for the same device.

![Performance readings with CPU and RAM usage and actions available for review](/images/posts/mobile-optimizer-desktop/performance-en.webp)

### Review an action

Each button opens a review explaining what the app will ask Android to do. You can go back or confirm that individual action.

- **App caches** asks Android to reclaim storage by clearing temporary app data. Apps may take longer to open while they rebuild their caches. Compare available storage before and after to see how much space you gained.
- **Background apps** asks Android to close cached apps it was keeping in memory for reuse. Active services keep running. Any freed RAM may be used again, and a closed app will have to start up again the next time you open it.
- **App compilation** asks Android to optimize app code using its usage profiles. Keep the device connected. Compilation can take several minutes, warm the device and skip some apps. Try opening the same album again to judge the result.
- **Animations** changes how long window animations and transitions last. With **Half duration**, for instance, moving between screens takes less time. Under **Activity** you can review the change and restore the previous settings when recovery is available.

## What AI does and where the data goes

In **Files**, try “Move the five largest videos.” The assistant interprets the request. The app searches the device, selects the matching files and prepares a move. Choose a destination if one is missing, then check the count, size and paths in the review window. You can go back and change the selection. **The transfer starts only when you confirm it in the app.** The usual Move checks apply.

The Mac can interpret many requests locally, including a search for the largest videos. If you connect an AI provider, it can help turn a request into filters. **Privacy** explains what it can receive, such as a question and storage totals. If personal details are needed, the app shows the proposed text and recipient and asks for permission. The file list, previews and contents stay out of the model request. The videos travel from Android to the folder you approved. The same filters and buttons work without an AI account.

The plugin and the app use **the same Python engine** to select files, verify copies and carry out actions. On the Mac, **React and TypeScript** provide the interface, and **Tauri** connects the window’s controls to the local engine through **Rust**.

## At a computer repair shop

A customer brings in a phone to have its videos copied before replacing it. Under **Settings → Operator mode**, the technician chooses **Start customer session**. They can register the shop drive under **Professional destinations**. The default folder template uses the date, device and session to give each job its own path, even if the next customer brings in the same model.

The technician selects the videos, chooses **Copy** to leave the originals on the customer’s phone, checks the destination in the review and confirms. After checking the delivery, they click **End session**. The app clears the customer’s chats, searches, previews and selections. Delivered archives stay in place, and the session’s recovery data and journal remain isolated. The technician can reuse the professional destination for the next customer, starting with an empty selection.

## Try it yourself

- [Download the Apple Silicon ZIP](https://github.com/CodeGeeksAI/mobile-optimizer/releases/latest/download/Mobile-Optimizer-macOS-arm64.zip)
- [Read the English user guide](https://github.com/CodeGeeksAI/mobile-optimizer/blob/main/docs/desktop/user-guide.md)
- [Explore the code and build the app](https://github.com/CodeGeeksAI/mobile-optimizer/blob/main/desktop/README.md)
