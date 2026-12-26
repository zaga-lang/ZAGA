# ai

Ask an AI service from a program. Works from Zaga 0.10 on.

```
zaga add ai
```

```zaga
use "ai"
bot = ai.gemini()
say bot.ask("Three names for a tea shop?")
```

## Your key

A service wants a key, so that it knows who asks. Google gives one for Gemini at https://aistudio.google.com/apikey and OpenAI at
https://platform.openai.com/api-keys. Keep it in a file `ai-keys.json` beside your program:

```json
{"gemini": "your key"}
```

or in `GEMINI_API_KEY` (`OPENAI_API_KEY`) of your computer. Never write it into a program that you give to others, and leave
`ai-keys.json` out when you put your program on GitHub: whoever has the key can ask at your cost.

`ai.here("gemma3")` needs no key and no internet. It uses [Ollama](https://ollama.com), which runs AI models on your own computer.
`ai.at("https://…/v1", key, model)` is for any other service that speaks the way OpenAI does; most of them do.

## What it can do

| | |
|---|---|
| `bot.ask(question)` | gives the answer as text |
| `bot.ask("What is this?", "photo.jpg")` | with a picture, or a list of pictures |
| `bot.ask(question, nothing, w -> …)` | the words come one by one while the answer is being made |
| `bot.record("Tea 500, coffee 1200", {drinks: [{name: "Tea", price: 500}]})` | gives a record that looks like your example |
| `t = bot.talk("You are kind")` then `t.ask("Hello")` | a talk that remembers what was said |
| `bot.nearest("something warm to drink", list, "name")` | what in a list means nearly the same, the best first: each has `item` and `near` |
| `bot.numbers(text)`, `ai.alike(a, b)` | what a text means as a list of numbers, and how much two of them are alike |
| `bot.models()` | the names of all models that this service has for you |

You can change `bot.model`, `bot.rules` (how it should answer), `bot.wait` (seconds) and `bot.more`, for example
`bot.more = {temperature: 0.2}`. `bot.used` counts the tokens used so far, which is what the services count.

What you ask goes to the service you chose, over the internet. An AI can be wrong: check what matters.
