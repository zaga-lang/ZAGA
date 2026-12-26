# cli

For programs on the command line. Works from Zaga 0.15 on.

```
zaga add cli
```

```zaga
use "cli"

wants = {name: "you", times: 1, loud: false}
o = cli.read(system.args(), wants)
if "help" in o.rest
  say cli.help("greet", "says hello", wants, {name: "who to greet", times: "how often"})
  system.exit(0)
end
repeat o.times times
  say if o.loud then upper("hello {o.name}") else "hello {o.name}"
end
```

`zaga greet.zaga --name Su --times 2 --loud` or `-n Su`. A number stays a number, `true` and `false` are switches that need no
value (`--loud`, `--loud=no`), and what is not an option is in `rest`. A wrong option is a mistake that says which ones there are.

| | |
|---|---|
| `read(words, wants)` | the options, with what they are when not given |
| `help(program, about, wants, says)` | the help text |
| `ask_or(question, default)` | asks; Enter alone gives the default |
| `sure(question)` | a yes-or-no question |
