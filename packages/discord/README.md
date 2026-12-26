# discord

Discord bots: answer messages in channels and private talks, send messages, and post through a webhook without any bot.
Works from Zaga 1.0 on.

```
zaga add discord
```

1. On the Discord Developer Portal (discord.com/developers), make a **New Application**, then under **Bot** press
   **Reset Token** and copy it into a file of its own, such as `discord-token.txt`. Never write it into the program, and never
   send it to anyone: whoever has it controls the bot.
2. On the same page, turn on **Message Content Intent**, so that the bot may read what messages say.
3. Under **OAuth2**, choose **bot** and the rights **Send Messages** and **Read Message History**, open the address it makes,
   and add the bot to your server.

```zaga
use "discord"

bot = discord.new(file.read("discord-token.txt"))

task answer(m)
  if m.text = "!ping" then give "pong"
  if starts(m.text, "!hello") then give {text: "Hello {m.name}!", reply: m.id}
end
bot.run(answer)
```

`run` stays connected for ever, comes back by itself after a lost line, and answers each message with what `answer` gives
back: text, a record like the one for `send`, or `nothing` for no answer. Messages of bots, its own included, are left out.

| | |
|---|---|
| `new(token)` | a bot |
| `bot.run(answer)` | answers messages; `bot.stop()` ends it |
| `bot.send(channel, what)` | `what` is text, or a record with `text` and `reply` (the id of the message it answers) |
| `bot.me()` | the bot's `id` and `name` |
| `hook(address, what, name)` | sends a message through a webhook (a channel's settings, Integrations): no bot and no token |
| `bot.handle(text)` | what `run` does with one text from the gateway, for a loop of your own with `web.socket` |

A message `m` has `channel` (where to answer), `id`, `text`, `name` and `user` of who sent it, `from` (their number),
`server` (nothing in a private talk) and `message` (all that Discord sent).
