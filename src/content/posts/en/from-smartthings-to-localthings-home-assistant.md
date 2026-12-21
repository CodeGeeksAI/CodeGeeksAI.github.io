---
title: "Switching from SmartThings to LocalThings in Home Assistant without a Samsung subscription"
description: "How we reconnected our washer and dryer over Wi-Fi, updated our automations with Codex, and recovered our energy history. Includes setup instructions for Claude Code."
pubDate: 2026-12-21
lang: en
translationKey: smartthings-to-localthings-home-assistant
urlSlug: from-smartthings-to-localthings-home-assistant
tags: [home-assistant, smartthings, localthings, mcp, codex, claude-code]
author: Fedele Mantuano
draft: false
githubRepositories: [mbillow/localthings, homeassistant-ai/ha-mcp]
---

At 5:30 a.m. on December 16, our washer and dryer stopped talking to Home Assistant at exactly the same second. Our router still showed both appliances on Wi-Fi. Yet all 31 SmartThings sensors and controls on our dashboard were unavailable.

Why pay a subscription to find out when the laundry is done if the washer and the computer running Home Assistant are already on the same network?

With **LocalThings**, we got Home Assistant talking directly to both appliances. The most time-consuming part came later, when we opened the energy chart again.

## What changed on December 15

As of **December 15, 2026**, Samsung requires a paid plan to use the SmartThings API with the [official Home Assistant integration](https://www.home-assistant.io/integrations/smartthings/). Home Assistant uses that API to ask Samsung’s cloud how much time is left on a wash cycle, for example. Samsung calls its subscription for individuals the **Developer Plan**.

The change affects that connection. You can keep using the SmartThings app and any routines you created in it. But if you set up an automation in Home Assistant to notify you when the laundry is done, it depends on a sensor that tells it when the cycle ends. The [SmartThings announcement](https://community.smartthings.com/t/changes-to-the-smartthings-integration-for-home-assistant-what-s-happening-and-what-you-need-to-do/311942) and [HDblog’s coverage in Italian](https://www.hdblog.it/samsung/articoli/n680213/smartthings-home-assistant-piano-api-15-dicembre/) explain what to do if you want to keep using the cloud integration.

In our case, Home Assistant reported `setup_error`. The logs showed that the `subscription_id` field was missing when Home Assistant tried to subscribe to updates. The timing lined up with Samsung’s deadline. The error alone couldn’t tell us which plan, if any, was active on the account.

## How LocalThings talks to your washer

[LocalThings](https://github.com/mbillow/localthings) is a community integration. Give it your washer’s IP address and it asks the appliance directly which readings and controls it offers. Home Assistant presents each one as an **entity**. The wash cycle status is one entity, the time remaining is another, and the energy meter is a third.

| Integration | Path of a request |
| --- | --- |
| SmartThings | Home Assistant → internet → Samsung cloud → washer |
| LocalThings | Home Assistant → home network → washer |

LocalThings uses the Open Connectivity Foundation (OCF) standard to discover what the appliance can do. It exchanges CoAP messages over a connection encrypted with DTLS. If your washer supports push updates, it tells Home Assistant whenever its state changes. Otherwise, LocalThings checks every 30 seconds.

If you want to run everything offline, there’s one detail worth knowing. During initial setup, LocalThings contacts Samsung once to retrieve a public identifier. You don’t need to sign in. After that, the connection works even if your internet goes down. The appliance itself may still communicate with Samsung independently.

**Compatibility varies by model.** Some appliances require additional credentials. Others expose only a subset of the features you see in the app. We kept SmartThings configured until we could compare the sensors.

## Why reserve an IP address for each appliance?

Before you start, back up Home Assistant and download the backup to your computer. Open your router’s list of connected devices and write down each appliance’s IP address. Home Assistant needs to reach those addresses, so watch out for guest networks that isolate devices from one another.

We recommend setting up a **DHCP reservation** for each appliance. The DHCP server, usually part of your home router, assigns IP addresses to devices. In its settings, pair the MAC address of your washer’s Wi-Fi adapter with its current IP address. That way, the washer gets the same IP address every time it connects. Repeat for the dryer.

Without a reservation, the address can change. The [LocalThings documentation](https://github.com/mbillow/localthings#when-an-appliances-ip-address-changes) describes two possible outcomes.

- If the appliance reports its Wi-Fi MAC address to LocalThings and Home Assistant detects the new IP address through DHCP, LocalThings updates the address automatically.
- If the change goes undetected, Home Assistant may keep showing the last known state even when it can’t reach the appliance. Look up the new IP address on your router, open **Settings → Devices & services → LocalThings**, and choose **Reconfigure** from the appliance’s menu. Enter the new address without deleting the device. LocalThings checks that it’s the same appliance and keeps your entities, history, and automations.

## Install LocalThings through HACS or the Marketplace

[HACS](https://www.hacs.xyz/) stands for *Home Assistant Community Store*. It’s a catalog where you can install and update community integrations, dashboard cards, and themes. Before installing a component, check who maintains it and which versions it supports.

**On Home Assistant 2026.11 and later**, you’ll find HACS under **Settings → Marketplace**. [The catalog is built into Home Assistant](https://www.hacs.xyz/docs/marketplace/). You can skip straight to installing LocalThings.

**On 2026.10 and earlier**, open HACS if it’s already in your sidebar. If it’s missing, the steps depend on how you installed Home Assistant.

- On **Home Assistant OS**, add `https://github.com/hacs/addons` to the app store’s repositories. Go to **Settings → Apps → Install app**, install and start **Get HACS**, then follow the instructions in the app logs.
- On **Home Assistant Container**, follow the [download instructions for Container](https://www.hacs.xyz/docs/use/download/download/) and run the HACS script inside the container.

In either case, restart Home Assistant after downloading HACS. Go to **Settings → Devices & services → Add integration**, search for **HACS**, and [authorize it through GitHub](https://www.hacs.xyz/docs/use/configuration/basic/).

### Add one appliance at a time

Once you’ve opened the catalog, there are just a few steps left.

1. Search for **LocalThings** by **mbillow** and install it. It’s already in the catalog. In the older HACS interface, the button is labeled **Download**.
2. Restart Home Assistant. So far you’ve only installed the software.
3. Go to **Settings → Devices & services → Add integration → LocalThings** and enter your washer’s IP address.
4. Open the device page and compare its status with the washer’s display. Repeat the setup for the dryer using its own IP address.

You can now use the new entities. Your existing cards and automations still point to the old ones.

## How Codex or Claude Code can help

Take our washer’s energy meter. In SmartThings, its entity ID was `sensor.lavatrice_energy`. With LocalThings, it became `sensor.samsung_washer_da_wm_tp2_20_common_energy`. Home Assistant sees two different sensors even though both read the same physical meter.

Editing one card by hand is easy. Tracking down every reference to the old sensor, figuring out whether the new one measures the same thing, and checking the charts takes time. That’s where [HA-MCP](https://github.com/homeassistant-ai/ha-mcp) helped us.

MCP stands for *Model Context Protocol*. It lets an AI assistant such as Codex or Claude Code use tools provided by another program. Here, that program is a server that can query Home Assistant, read entity states and logs, find references in dashboards, and edit automations. You can shut it down when you’re done with the migration. LocalThings will keep working.

### Set up HA-MCP on your home network

We were running Home Assistant **2026.9.3**. Codex started the server on our computer using `uvx` in `stdio` mode. The project has since [deprecated that mode](https://homeassistant-ai.github.io/ha-mcp/setup/#migrate-local-stdio). For a new installation, we’ll use the project’s recommended approach. The integrated HA-MCP server requires **Home Assistant 2026.12.1 or later**.

1. Go to **Settings → Marketplace**, install **HA-MCP — Manage Home Assistant with AI**, and restart Home Assistant.
2. Under **Settings → People**, create a dedicated account for HA-MCP. Enable **Allow login**, **Local access only**, and **Administrator**. The server requires administrator privileges.
3. Go to **Settings → Devices & services → Add integration**, search for **HA-MCP**, choose **HA-MCP Server**, and enter the dedicated account’s credentials in the Home Assistant form.
4. If your computer is on the same trusted network, choose **Network access → Local network** and leave remote access off. Submit the form, open **HA-MCP Server → Configure**, and copy the direct LAN URL with the `/private_…` path.

**Treat that URL like a password.** Anyone who can reach the server and knows the path can act as an administrator. The direct connection uses unencrypted HTTP. Use it only on a trusted network and keep the port closed to the internet. Keep the URL out of chats, screenshots, and repositories. Even though the appliances communicate locally, the AI assistant may send the data it reads to the model provider. [Server setup guide](https://github.com/homeassistant-ai/ha-mcp/blob/master/docs/in-process-server.md)

### Connect Codex CLI

On your computer, run the following line by itself in Bash or Zsh. When the terminal waits for input, paste the URL and press Enter. The URL stays hidden as you paste it and won’t appear in your shell history.

```bash
read -r -s HA_MCP_URL
```

In the same terminal, register the server with [Codex](https://developers.openai.com/codex/mcp/).

```bash
codex mcp add home-assistant --url "$HA_MCP_URL"
unset HA_MCP_URL
```

Start `codex` and type `/mcp`. Check that `home-assistant` is connected.

### Connect Claude Code

If you use [Claude Code](https://code.claude.com/docs/en/mcp), open a terminal in the directory you’ll be working in. Run `read -r -s HA_MCP_URL` as above, paste the URL, and press Enter. Then run the following commands.

```bash
claude mcp add --transport http --scope local home-assistant "$HA_MCP_URL"
unset HA_MCP_URL
```

Start `claude` in the same directory and check the connection with `/mcp`. The `--scope local` flag keeps the configuration private to your user account and limits it to this project.

In both cases, `unset` removes the variable from your shell. The client stores the URL in its local configuration. If the confirmation message includes the URL, keep that output private.

### Start with a read-only request

Try this prompt with either assistant.

> Check the washer and dryer in SmartThings and LocalThings. For each entity used in dashboards, the Energy dashboard, or automations, show me the old ID, a possible replacement, the unit of measurement, and the current state in a table. Flag any missing equivalents or configurations you can’t read. Don’t change anything or send commands to the appliances.

Review the table before you go any further. For instance, a sensor reporting watts measures instantaneous power. A meter reporting kilowatt-hours measures accumulated energy. Swapping one for the other just because both track electricity use would give you a meaningless chart.

Once you’ve checked the matches, try updating a single card.

> Save a copy of the dashboard. On the washer card, replace only the machine state sensor with the LocalThings sensor we verified. Read the card back, show me the change, and check that the new sensor is available. Leave the Energy dashboard, history, and automations untouched.

## How we migrated our dashboards and energy history

On December 19, we installed **LocalThings 0.42.0** through HACS. After a restart, all **64 enabled entities** across the two appliances were available. On our models, though, LocalThings couldn’t report instantaneous power or energy use per cycle. We kept the cumulative meters on the dashboard and removed the readings we could no longer get.

After backing up our dashboards, we updated the overview, the **Appliances** view, and both meters in **Energy**. We also had two automations that would alert us on Telegram if an appliance stayed unreachable for 30 minutes. We managed those automations with Ansible, so we changed the sensor references in the files we deployed them from. Otherwise, the next deployment would have brought the old references back.

We then **disabled SmartThings without removing it**. We counted the same 621 state records and 69,560 hourly statistics samples before and after disabling it. Yet the chart for the last 30 days was empty.

### Why the chart was empty

The old statistics still belonged to the SmartThings entity IDs. The chart was reading from the new meters, which had only just started collecting data. We’d preserved the history, but we still had to make it show up under the new IDs.

After taking a backup, we rebuilt both energy time series back to October 23, 2025. We recovered **17,150 hourly samples** and accounted for two meter resets. We also used Home Assistant’s REST and WebSocket APIs. The MCP connection had dropped during the migration, and we needed direct access to work on the statistics. This part was specific to our setup. Check your original time series carefully before importing any data.

The bars came back. Each appliance appeared exactly once under **Energy → Electricity → Individual devices**. Then we looked at December 19.

### Half a kilowatt-hour while the washer sat idle

We hadn’t done a single load of laundry that day. The chart showed **0.50 kWh for each appliance**. Here are the readings we had to work with.

| Appliance | Last SmartThings reading, Dec 16 | First LocalThings reading, Dec 19 | Difference |
| --- | ---: | ---: | ---: |
| Washer | 220.0 kWh | 220.5 kWh | 0.5 kWh |
| Dryer | 271.1 kWh | 271.6 kWh | 0.5 kWh |

We’d assigned the entire difference to the moment Home Assistant started reading the meters again. The total was right. The date was wrong.

In Samsung’s diagnostics, we found a field called `cumulativeDateUTC`. Both meters had already reached those values on **December 18**. We recorded the cumulative readings against that date. For the hourly chart, we used the differences between consecutive readings taken five minutes apart and marked hours with missing data using diagonal stripes. A cumulative reading alone can’t tell us what time the washer started.

After the correction, the Energy dashboard showed **0.00 kWh on December 19** for both appliances. The monthly totals stayed at 1.8 kWh for the washer and 2.3 kWh for the dryer.

If you’re making the same switch, keep the dashboard and device page open during the first full cycle. Compare the program and time remaining with the appliance display. Then check how much the meter went up and which day the energy use appeared on. Test any notifications separately. We’d verified the readings while the appliances were idle and confirmed that both automations were active. We still had to test a real cycle and confirm that the Telegram alerts arrived.

In the end, the most useful check was also the simplest. We knew we hadn’t done any laundry on December 19. If we’d only looked at the monthly total, we’d never have spotted the mistake.
