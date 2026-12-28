# KindleApp: a child's daily and school timetable for a jailbroken Kindle

An add-on for [kindle-trmnl](https://github.com/kairothq/kindle-trmnl) by Divy Kairoth. This repo holds only the additions, as patches. The original project is downloaded by `install.sh`.

## What it adds

- **My Day screen:** the day's tasks on the Kindle, with tap-to-tick, a progress bar and an "All done!" banner.
- **Add tasks on the Kindle:** tap **+**, type the task, then pick a time or none.
- **School screen:** today's or the next school day's classes, a week view, and a "Pack your bag" list to tick off.
- **School tab in the studio:** class times, subjects, what to pack, special days (a one-date timetable) and holidays.
- **Timetable tab in the studio:** weekly plan, one-off tasks, child's name, and Telegram and Gmail settings.
- **Telegram bot:** tick messages, a daily summary, and adding tasks from anywhere. Only chats you allow can use it.
- **Gmail updates:** the same updates by email, sent from your own account.

## Install

You need `git`, Python 3, and a jailbroken Kindle with KOReader and its SSH server switched on.

```sh
git clone https://github.com/rsharma88/KindleApp.git
cd KindleApp
./install.sh
python3 ~/kindle-trmnl/scripts/start_server.py
python3 ~/kindle-trmnl/scripts/setup_kindle.py install --ip KINDLE_IP
```

Restart KOReader, open the studio link that `start_server.py` printed, and tick **My Day** and **School** in the Screens tab.

## School timetable

In the studio's School tab:

1. **Class times:** enter the first class, number of classes, length and break, then press **Fill in the times**.
2. **Subjects:** type them in, or paste a block of cells from a spreadsheet.
3. **What to pack:** list everyday things and what each subject needs.
4. **Special days:** a different timetable for one date, such as a half day or a working Saturday.
5. **Holidays:** dates with no school.

After the last class, the Kindle switches to the next school day by itself.

## Telegram

1. In Telegram, send `/newbot` to [@BotFather](https://t.me/BotFather) and follow the steps to get a token.
2. In the studio's Timetable tab, paste the token and press **Save Telegram settings**.
3. Open your bot, press **Start**, then press **Allow** in the studio.

| Send the bot | Result |
|---|---|
| `17:30 Piano practice` | Added to today at 17:30 |
| `Call grandma` | Added to today with no time |
| `tomorrow 08:00 Pack swimming bag` | Added to tomorrow |
| `list`, `list tomorrow` | Shows the day's tasks |
| `undo` | Removes the last task you added |

Run the server in one place only: two servers can't share a bot.

## Run it on an Android phone

Install Termux and Termux:Boot from F-Droid, then in Termux run `pkg install git python python-pillow openssh` and follow the install steps above. Copy `termux/start.sh` to `~/.termux/boot/` so the server starts after a reboot.

## Claude Code skill

The patches also update the project's skill guide, `.claude/skills/kindle-trmnl/SKILL.md`, so Claude Code knows how these screens work.

## Private data

Settings, tokens and the timetable are kept in `server/config.json` and `server/state.json`, which git ignores. Never commit them.
