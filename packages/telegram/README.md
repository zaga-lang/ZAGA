# telegram

Telegram bots: answer messages, put buttons under a message or in place of the keyboard, send pictures, and keep a bot
running. Through the Telegram Bot API. Works from Zaga 1.0 on.

```
zaga add telegram
```

1. In Telegram, talk to **@BotFather**, send `/newbot`, and follow what it says. At the end it gives a token.
2. Put the token in a file of its own, such as `token.txt`, next to the program. Never write it into the program, and never
   send it to anyone: whoever has it controls the bot.

```zaga
use "telegram"

bot = telegram.new(file.read("token.txt"))

task answer(m)
  if m.text = "/start" then give {text: "Hello {m.name}! What would you like?", buttons: ["Tea", "Coffee"]}
  if m.button != nothing then give "One {m.button} coming up"
  give "You wrote: {m.text}"
end
bot.run(answer)
```

`run` waits for messages for ever and answers each with what `answer` gives back: text, a record like the one for `send`, or
`nothing` for no answer. A mistake in `answer` is shown, and the bot goes on.

| | |
|---|---|
| `new(token, settings)` | a bot; settings may have `wait` (seconds to wait for messages, 30) |
| `bot.run(answer)` | answers every message; `bot.stop()` ends it |
| `bot.send(chat, what)` | `what` is text, or a record with `text` and `buttons` (under the message), `keys` (in place of the keyboard; `nothing` takes them away), `photo` (an address) and `html: true` |
| `bot.photo(chat, address, caption)` | a picture from the web |
| `bot.messages(wait)` | the messages that came in, for a loop of your own |
| `bot.me()` | the bot's `id`, `name` and `user` |

A message `m` has `chat` (where to answer), `text`, `name` and `user` of who sent it, `from` (their number), `button` (the
button they pressed, or nothing), `photo` (the file id of a picture they sent) and `message` (all that Telegram sent).

`["Tea", "Coffee"]` is one row of buttons, `[["Tea", "Coffee"], ["Water"]]` two rows.
