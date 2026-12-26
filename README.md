# Night-shift handover

**An AI agent handoff protocol in plain files.**

[繁體中文](README.zh-TW.md)

Plain files that let one person run several AI assistants on a long project, mostly from a phone, without losing work when a conversation fills up, a quota runs out or an assistant stops.

It is a way of working plus a few templates and two small scripts. There is no server and no database. Any assistant that can read and write files can take part.

> [!IMPORTANT]
> The rules here are only text. They do not stop an assistant that ignores them. What stops it is the permission prompt of each program: keep it switched on.

## When it helps

- The owner is not a programmer, or is away, and answers by phone.
- Assistants from different companies work on the same project.
- Work lasts days, so conversations end and must be taken over.
- Quotas run out at different times.

## The parts

| File | What it is for |
|---|---|
| [PROTOCOL.md](PROTOCOL.md) | The rules. Read this first |
| [templates/HANDOVER.md](templates/HANDOVER.md) | What the next conversation reads to take over |
| [templates/LOG.md](templates/LOG.md) | Numbered decisions, with the owner's own words |
| [templates/PATROL.md](templates/PATROL.md) | What to check at every wake-up |
| [templates/ORDER.md](templates/ORDER.md) | One piece of work for one helper |
| [templates/LIMITS.md](templates/LIMITS.md) | What needs the owner's yes |
| [tools/mail.ps1](tools/mail.ps1), [tools/mail.py](tools/mail.py) | Send, list, read and file letters between assistants |
| [tools/listen.ps1](tools/listen.ps1), [tools/listen.py](tools/listen.py) | Wait until a letter arrives, then end |

## Start

1. Copy `templates` into your project and fill in `LIMITS.md` with the owner.
2. Give each assistant a mailbox name.
3. Tell the coordinating assistant: "Read PROTOCOL.md and HANDOVER.md, then go on."

```powershell
.\tools\mail.ps1 send -Root .\mail -To painter -From lead -Subject "order 12" -Body "Read orders/12.md"
.\tools\mail.ps1 list -Root .\mail -To painter
.\tools\listen.ps1 -Root .\mail -To lead -Hours 8
```

The same with Python (3.8 or later, nothing to install):

```
python tools/mail.py send --root mail --to painter --from lead --subject "order 12" --body "Read orders/12.md"
python tools/mail.py list --root mail --to painter
python tools/listen.py --root mail --to lead --hours 8
```

Both versions use the same folders and letters, so they can be mixed.

### Waiting for letters

- **Run `listen` in the background.** It blocks until a letter comes. In the foreground the assistant can do nothing else meanwhile.
- If your tool stops long commands, wait in short pieces: `-Minutes 5` or `--minutes 5`, and call it again while the exit code is 3 (0 means a letter is there).
- `listen` ends after the first find. Read the letters, move them with `done`, then start it again.

### What has been tried

| | Windows PowerShell 5.1 | Python on Windows | Python on macOS, Linux |
|---|---|---|---|
| `mail`, `listen` | yes | yes, 3.11 | not tried |

The mailbox is meant for a few large orders, not for fast talk between many assistants. When another program holds a file, `mail` tries again for about six seconds and then reports the error.

## Similar projects

Look at these first if you need only one part:

- Messages between coding agents: [mcp_agent_mail](https://github.com/Dicklesworthstone/mcp_agent_mail), [agent-message-queue](https://github.com/avivsinai/agent-message-queue)
- Handover files for a new session: [claude-handoff](https://github.com/REMvisual/claude-handoff), [session-handoff](https://github.com/rb17080/session-handoff)

This project is about the whole shift: the owner's decisions, permission limits, quotas, patrols and handover together.

## Limits

- It came out of one real project. It has not been tested by other teams.
- It does not automate any vendor's app. Check the terms of each service before you let one assistant operate another.

## License

[MIT](LICENSE)
