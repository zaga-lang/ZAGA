# Zaga: the whole language

Every example here can be pasted into a file ending in `.zaga` and run with `zaga file.zaga`.

**Zaga 1.0 makes a promise:** a program that runs on 1.0 runs, with the same results, on every 1.x. New words and tools may
come, but none of what is here goes away or changes its meaning. [SPEC.md](SPEC.md) describes every rule exactly.

On Windows, open the installer. On macOS and Linux, write this in a terminal; it installs Zaga for you only:

```
curl -fsSL https://raw.githubusercontent.com/zaga-lang/ZAGA/main/install.sh | sh
```

## The basics

```zaga
# A line starting with # is a note for people
say "Hello"
say 2 + 3 * 4
name = "Su"
age = 20
say "{name} is {age}, and {age + 10} in ten years"
```

`=` keeps a value under a name. Text goes inside `" "`, and `{ }` inside text puts a value there.
Text over many lines goes inside `"""`. Text inside backticks is left exactly as written.

```zaga
letter = """
Dear Su,
  {2 + 3} things arrived.
"""
say letter
say `no {holes} here`
```

`ask "Your age?"` puts a question and gives back the answer. Numbers come back as numbers.

## Deciding and repeating

```zaga
age = 15
if age >= 18
  say "Adult"
else if age >= 13
  say "Teenager"
else
  say "Child"
end
if age < 18 and not age = 0 then say "Not yet"

repeat 3 times
  say "Hey"
end
for i from 10 to 1 by -3
  say i
end
n = 1
while n < 100
  n = n * 2
  if n = 32 then stop
end
say n
```

To choose between many things, use `when`. The first line that fits is taken, and `else` is for the rest.
A choice between two values fits on one line:

```zaga
day = "Sat"
when day
  is "Sat", "Sun" then say "Rest"
  is "Fri"
    say "Almost there"
  else say "Work"
end

mark = 72
when mark
  is 90 to 100 then say "Excellent"
  is > 60 then say "Good"
  else say "Try again"
end
say if mark > 50 then "passed" else "failed"
```

Signs: `=` `!=` `<` `>` `<=` `>=`, `in`, `not in`, `and`, `or`, `not`. Between names, `=` asks when it is in a condition
and keeps a value when it starts a line. `1 < x < 10` works. `stop` leaves a loop, `skip` goes to the next turn.
Sums: `+ - * / % ^`, and `+= -= *= /=`. Whole numbers are exact however long they get: `2 ^ 200` shows every digit, and
`floor(a / b)` keeps them all. Long numbers may be written `1_000_000`, `1e6` or `0xff`.

## Lists and records

```zaga
fruits = ["mango", "banana"]
add "lime" to fruits
say fruits[1]
say fruits[-1]
remove "banana" from fruits
for each fruit in fruits
  say fruit
end

person = {name: "Su", home: {city: "Yangon"}}
person.age = 20
say person.home.city
for each key, value in person
  say "{key}: {value}"
end
say get(person, "phone", "no phone")
```

`[2 to 4]` takes a part, of a list or of a text. Several names can take something apart in one go, and `+` puts two
lists or two records together:

```zaga
days = ["Mon", "Tue", "Wed", "Thu"]
say days[2 to 3], days[3 to], "hello"[to 2]

first, second = ["mango", "banana"]
first, second = second, first
say first

{name, age} = {name: "Su", age: 20}
say name, age
say {color: "red", size: 1} + {size: 2}
```

The first item is number 1, and -1 is the last. `b = a` makes a real copy of a list or record: changing `b` never
changes `a`, and a task never changes the list you hand it. Zaga only copies when it has to, so this stays fast.

## Tasks

```zaga
task price(count, each_one = 500)
  give count * each_one
end
say price(3)
say price(3, 100)

double = x -> x * 2
say map([1, 2, 3], double)
say filter([5, 12, 40], n -> n > 10)
say reduce([1, 2, 3], 0, (total, n) -> total + n)

seen = []
note = x -> add x to seen
note("tea")
say seen
```

A small task written with `->` gives back one value, or does one action: `say`, `add`, `remove` or a change such as
`n += 1`. Write `task(x) ... end` in the same place when it needs more lines.

Values can be given by name, in any order. `items...` takes all that are left, and `list...` hands over a whole list:

```zaga
task order(what, count = 1, sugar = true)
  give "{count} {what}, sugar: {sugar}"
end
say order("tea", sugar = false)

task total(name, prices...)
  give "{name}: {sum(prices)}"
end
say total("Su", 500, 700)
today = [100, 250]
say total("Mya", today...)
```

`give` hands back the answer. Names made inside a task stay inside. A task can change a name that got its value above it.

## Your own types

```zaga
type Account(owner, balance = 0)
  history = []

  task put(amount)
    if amount <= 0 then fail "The amount must be more than 0"
    self.balance += amount
    add amount to self.history
    give self
  end

  task show()
    give "{self.owner}: {self.balance}"
  end
end

su = Account("Su")
su.put(500).put(200)
say su
say length(su.history)
```

Things made from a type are shared: two names can point at the same one. `start()` runs when one is made, and
`show()` decides how it looks as text.

A type can come from another one. It then has everything that the other one has, and changes or adds what is different:

```zaga
type Animal(name, age = 1)
  sound = "..."
  task speak()
    give "{self.name} says {self.sound}"
  end
end

type Dog(name, breed) from Animal
  sound = "Woof"
  task speak()
    give Animal.speak(self) + ", loudly"
  end
end

rex = Dog("Rex", "Labrador")
say rex.speak(), rex.age
say kind(rex), kind(rex, Animal)
```

`Animal.speak(self)` is the task as the other type has it. Without brackets, `type Puppy from Dog` takes what `Dog` takes.
`kind(x, Animal)` is true for animals and for everything that comes from them. The other type may stand in another file:
`type Cat(name) from zoo.Animal`.

## Kinds, when you want them

A name of a task may say which kind of value it takes, and the task which kind it gives. Zaga then finds a wrong value before the
program runs when it can see it, and otherwise at the moment it comes:

```zaga
task pay(amount: number, who: text = "Su") -> number
  give amount * 2
end
say pay(5)
```

The kinds are `number`, `text`, `list`, `record`, `truth`, `task`, `flow`, `nothing` and `any`, or the name of a type. They are written
the same in every language. Nothing has to have a kind: write them where they help, for example in a package that others use.

`list of number` is a list with only numbers in it, `record of text` a record with only text in it, and `number or nothing` is
either of them. Brackets put kinds together: `list of (number or text)`.

```zaga
task average(marks: list of number) -> number or nothing
  if length(marks) = 0 then give nothing
  give sum(marks) / length(marks)
end
say average([70, 80, 90]), average([])
```

`zaga check --strict` also lists every task that does not say what kinds it takes and gives, so that a whole project can say them.

A type may say which tasks the types that come from it must have. Then none can be made of it, and a type that forgets one is
a mistake before the program runs. After a comma come more types that only say what must be there:

```zaga
type Shape
  must area() -> number
end
type Saved
  must save()
end
type Square(side: number) from Shape, Saved
  task area() -> number
    give self.side * self.side
  end
  task save()
    give "square {self.side}"
  end
end
task total(shapes: list) -> number
  give sum(map(shapes, s -> s.area()))
end
say total([Square(2), Square(3)]), kind(Square(1), Saved)
```

## Values one at a time

A task with `produce` in it gives its values one at a time, each only when it is wanted. Calling it gives a *flow* at once,
without working anything out yet. `for each` goes through a flow; `take(n)` gives the first values as a list, `next()` the next
one (or nothing at the end), and `all()` all that are left. So a flow may even go on for ever:

```zaga
task evens()
  n = 0
  while true
    produce n
    n += 2
  end
end
say evens().take(5)

task long_words(text)
  for each w in split(text, " ")
    if length(w) > 4 then produce upper(w)
  end
end
for each w in long_words("a quick brown fox jumps over lazy dogs")
  say w
end
say sum(map(long_words("seven large apples").take(2), length))
```

A flow is gone through once. Tasks such as `sum`, `sort` and `map` take a flow as the list of all it gives. `give` alone ends a flow
early; `-> number` after the brackets says the kind of what it produces.

## When something goes wrong

```zaga
try
  say number("abc")
catch problem
  say "Caught: {problem.message}"
end

task pay(amount)
  if amount > 100 then fail {message: "Too much", limit: 100}
end
try
  pay(500)
catch problem
  say problem.limit
end
```

`problem` has `message`, `line` and `file`.

## Doing several things at the same time

`work.start` begins a job and goes on at once. `answer()` waits for what it gives back. `work.all` does the same work for
everything in a list, eight at a time unless you say how many:

```zaga
task fetch(name)
  time.wait(0.2)   # stands for something slow, such as web.get
  give "{name} is here"
end

job = work.start(fetch, "news")
say "meanwhile"
say job.answer()
say work.all(["a", "b", "c"], fetch)
```

Jobs take turns: another one goes on whenever this one waits for the web, for time or for a person. Nothing can come
between two lines that do not wait, so jobs can safely change the same names. A program ends when its jobs have ended.
`web.serve` answers visitors in this way too: a slow answer to one does not hold up the others.

### All the cores of the computer

Jobs take turns, so they help when something is waited for. When there is much to work out, `work.split` does a task for everything in a
list on all cores at once:

```zaga
task primes(upto)
  n = 0
  for i from 2 to upto
    ok = true
    for j from 2 to floor(sqrt(i))
      if i % j = 0
        ok = false
        stop
      end
    end
    if ok then n += 1
  end
  give n
end
say work.split([1000, 2000, 3000, 4000], primes)
```

The answers come back in the order of the list. Each core works with a copy of all names, as they were when it began: what a task
changes there stays there, and only what it gives comes back. Open files and databases inside the task, not before. A third value says how
many cores to use. For very small things the copying takes longer than the work, so give each core something to do.

## Bigger projects

`zaga new shop` makes a folder with a `project.json`, a `main.zaga` and a `tests` folder.

- `use "stock"` brings in `stock.zaga` as `stock`. `use "stock" as s` gives it another name.
- Names starting with `_` stay private to their file. A value of a type that starts with `_`, such as `_key`, is not shown by `say`.

Tests live in files ending in `_test.zaga`:

```zaga
test "adding works"
  check 1 + 2 = 3
end
```

`zaga test` runs them all. `zaga test --cover` then also says, file by file, how many of the lines the tests ran, and which ones
they never reached: those are the places that no test looks at yet.

Comment lines right above a task or type explain it. `zaga doc` makes `docs.html`, a page that shows every task and type of the
project with what it takes and gives and with these comments; `zaga doc --md` makes `docs.md` instead. The comment lines at the top
of a file explain the file.

```
# The price with tax added. rate is a part of 1, such as 0.1.
task with_tax(price: number, rate: number = 0.1) -> number
```

## Packages

A package is something others made and you may use. `zaga find` shows the list, and `zaga add` brings one into your project:

```
zaga find game
zaga add kit
```

Then it is there like a file of your own: `use "kit"`. Every public project on GitHub that holds Zaga files works too.

These packages come with Zaga, and need no internet to be added:

| | |
|---|---|
| `kit` | for games: buttons, menus, a small map, a camera, missions, tunes and sparks |
| `ai` | asks an AI service: Google Gemini, OpenAI, or Ollama on your own computer |
| `stats` | average, middle, spread, trends, groups and a summary of a table |
| `unreal` | tells Unreal Engine what to do: finds things in a level, moves, turns and makes them, changes their settings |
| `api` | talks to services on the web that answer in JSON: a key, get and post, tries again when busy, page by page |
| `cli` | programs for the command line: options such as `--name Su --loud`, the help, and asking with a default |
| `log` | writes down what a program does, with the time and how much it matters, on the screen or in a file |
| `table` | tables of data: read CSV, Excel and JSON, keep rows, sort, add columns, group and total, join, save |
| `chart` | charts as pictures: bars, lines and points, saved as SVG or as a web page |
| `telegram` | Telegram bots: answers, buttons and pictures, with a token from BotFather |
| `discord` | Discord bots that answer messages, and messages through a webhook |

```zaga norun
use "table"
use "chart"
t = table.read("sales.csv")
shops = t.where(r -> r.price > 1000).group("shop", {total: ["sum", "price"]}).sort("total", "down")
shops.show()
chart.bars(shops.rows, "shop", "total", {title: "Sales"}).save("sales.svg")
```

```zaga norun
use "telegram"
bot = telegram.new(file.read("token.txt"))               # the token stays in a file of its own
bot.run(m -> if m.text = "/start" then {text: "Hello {m.name}!", buttons: ["Tea", "Coffee"]} else "You wrote: {m.text}")
```

```zaga norun
use "ai"
use "stats"
bot = ai.gemini()                                        # the key comes from ai-keys.json, never from the program
say bot.ask("Three names for a tea shop?")
bill = bot.record("Two teas for 500 and a cake for 1200", {items: [{name: "Tea", count: 1, price: 500}]})
say stats.average(bill.items, "price")
```

| | |
|---|---|
| `zaga add kit` `zaga add kit@0.1.0` | from the list, the newest or that version |
| `zaga add user/name` `zaga add user/name@1.2.0` | from GitHub. Versions are its tags, such as `v1.2.0` |
| `zaga add ../folder` `zaga add kit-0.1.0.zip` | from this computer |
| `zaga add ../folder as tea` | with a name of your own |
| `zaga add` | everything that `project.json` asks for, just as it was: on another computer, or for somebody who works with you |
| `zaga update` `zaga update kit` | newer versions |
| `zaga remove kit` | out again, with what only it needed |
| `zaga list` | what is here, and what it may do |

What a package needs itself comes along. If two packages need the same one, they share it, and the higher version wins; what your
own `project.json` says always wins. `packages.lock` remembers exactly what came. Keep it with your project, but not the folder
`packages`.

Before it adds a package that can read and delete files, use the internet or start other programs, Zaga says so and asks. Take
only packages from people you trust: a package can do whatever your own program can. Programs such as `.exe` files in a package are left out.

To make one, run `zaga new tea package`. It has a `main.zaga`, which is what others use, and may bring pictures, models,
sounds and texts of its own: a task of the package finds them beside itself. Put the folder on GitHub and give each version a tag, or
make one file of it with `zaga pack`.

## Web3 reads

With native Zaga 1.2.1, run `zaga add web3` in your project folder. This downloads
[Web3 0.1.0](packages/web3/README.md) from the package list. No wallet is needed.
For an offline installation, save [the archive](https://github.com/zaga-lang/ZAGA/raw/main/packages/web3-0.1.0.zip)
in your project folder and run `zaga add ./web3-0.1.0.zip` there.

```zaga
use "web3"
say web3.parseUnits("1.25", 6)
say web3.formatUnits(1000000000000000001)
```

This prints 1250000 and 1.000000000000000001 without rounding. To read Ethereum,
supply a trusted RPC endpoint. The provider can see the addresses you ask about.

```zaga norun
use "web3"
node = web3.connect("https://ethereum-rpc.publicnode.com", {chain: 1, hybrid: true})
height = node.blockNumber()
say "Block", height
```

Use `node.balance(address, height)` for wei and `node.tokenBalance(contract, address, height)`
for ERC-20 units. For token display, pass the value of `node.tokenDecimals(contract, height)`
as the second argument to `web3.formatUnits`. The node also offers `block`, `transaction`,
`receipt`, `nftOwner`, `nonce`, `codeAt`, `gasPrice` and `call`. These are read-only tasks.
The `chain` setting checks the chain ID once. The `hybrid` setting requires hybrid TLS for each
request. It does not change a network's signatures. The package README lists all arguments.

## Built-in tasks

| For | Tasks |
|---|---|
| numbers | `format(n, digits)` for 1,234.50 `round(n, digits)` `floor` `ceil` `abs` `sqrt` `random(a, b)` (whole numbers; `random(0.5, 1.5)` any number between) `max` `min` `sum` |
| lists | `length` `sort(list, by)` `reverse` `map` `filter` `find` `reduce(list, start, task)` `range(a, b, step)` `slice(list, from, to)` `insert(list, place, item)` `unique` `position` `group(list, by)` |
| records | `keys` `values` `get(record, name, otherwise)` |
| text | `join(list, between)` `split(text, at)` `upper` `lower` `trim` `replace(text, old, new)` `starts` `ends` `pad(text, width)` `code` `letter` |
| kinds | `number(x, otherwise)` `text(x)` `kind(x)` |

## Tools

```zaga
file.write("notes.txt", "one\ntwo")
file.append("notes.txt", "\nthree")
say file.lines("notes.txt")
file.delete("notes.txt")

say json.write({name: "Su", marks: [90, 72]})
say json.read(`{"ok": true}`).ok

t = time.read("2026-12-26 09:30")
say time.text(t, "DD/MM/YYYY")
say time.parts(t).weekday

db = data.open("shop.data")
id = db.add("products", {name: "Tea", price: 1500})
db.change("products", id, {price: 1600})
say db.find("products", {name: "Tea"})
db.remove("products", id)
db.close()
file.delete("shop.data")
```

| Tool | What it has |
|---|---|
| `file` | `read` `write` `lines` `append` `exists` `delete` `list` `folder` `copy` `move` `info` `address` |
| `json` | `read` `write` |
| `time` | `now` `today` `read` `text` `parts` `add(t, 1, "month")` `days(from, to)` `running` `wait` |
| `math` | `pi` `sin` `cos` `tan` `log` and more |
| `work` | `start` `all` `split` `cores` |
| `csv` | `read` a table with names in its first line, `write` |
| `pattern` | `fits` `find` `all` `replace` |
| `bits` | `and` `or` `xor` `left` `right` |
| `data` | `open`, then `add` `get` `all` `find` `change` `remove` `count` `tables` `close` |
| `sql` | `open`, then `read` `one` `write` `add` `tables` `together` `close` |
| `excel` | `read` `write` `rows` `sheets` |
| `pdf` | `read` `write` |
| `picture` | `open` `new` `make` `text`, then `resize` `fit` `crop` `turn` `mirror` `gray` `bright` `fade` `paste` `color` `save` |
| `mail` | `send` |
| `zip` | `pack` `unpack` `list` |
| `window` | a window with buttons and fields: see below |
| `web` | `get` `post` `fetch` `save` `serve` `socket` `window` `escape` `encode` `form` `to64` `from64` |
| `crypto` | `hash` `sign` `same` `random` |
| `system` | `args` `env` `run` `open` `exit` `name` `folder` |
| `library` | `open` `room`: libraries written in other languages |
| `learn` | `table` `pictures` `writer` `net` `open`: models that learn on your computer |

A pattern describes text. Write it inside backticks, so that `{ }` and `\` stay as they are:

```zaga
say pattern.fits("0912345678", `09[0-9]{7,9}`)
say pattern.all("3 cats, 12 dogs", `[0-9]+`)
found = pattern.find("weight: 5 kg", `([0-9]+) kg`)
say found.parts[1]
say csv.read("name,age\nSu,20")[1].age
say time.text(time.add("2026-01-31", 1, "month"), "YYYY-MM-DD")
```

A web page in five lines. `request` has `method`, `path`, `query`, `form`, `json` and `headers`:

```zaga norun
task answer(request)
  if request.path = "/hello" then give "<h1>Hello {web.escape(get(request.query, "name", "you"))}</h1>"
  give {status: 404, text: "Not here"}
end
web.serve(8080, answer)
```

`web.socket` opens a line to a service that stays open both ways, for chats, live prices or game servers. `next(5)` waits up to five
seconds for the next text and gives nothing when none came; a record sent goes as JSON:

```zaga norun
line = web.socket("wss://example.com/live")
line.send({hello: "there"})
say line.next(5)
line.close()
```

Always put `web.escape( )` around anything a visitor typed. `web.serve(8080, answer, "everyone")` also lets other
devices on your network in.

In a test (`zaga test`), `web.serve` does not wait, so that the test can ask for a page and look at the answer. A program can also answer
with JSON and a number: `give {status: 201, json: {id: 5}}`.

Names in data from elsewhere may have capitals. `answer.createdAt` finds them, although Zaga itself does not care about capitals.

### Excel, PDF, pictures, zip and mail

```zaga norun
rows = [{name: "Tea", price: 500, sold: 12}, {name: "Coffee", price: 1200, sold: 5}]
excel.write("sales.xlsx", {"Sales": rows, "Sum": [["All", {formula: "SUM(Sales!C2:C3)"}]]})
say excel.read("sales.xlsx")[1].name

pdf.write("sales.pdf", ["# Sales", "Everything we sold today:", rows, "---", "## Next page"])
say pdf.read("sales.pdf")[1]

photo = picture.open("shop.jpg")
photo.fit(800, 600).paste(picture.text("Tea Shop", 40, "white"), 20, 20).save("small.jpg")

zip.pack("all.zip", ["sales.xlsx", "sales.pdf", "small.jpg"])
mail.send({user: "su@gmail.com", password: system.env("MAIL_KEY")},
  {to: "min@example.com", subject: "Today", text: "Here it is.", files: ["all.zip"]})
```

`excel.read` takes the first line as names; `excel.rows` gives the bare lines. Dates are text such as `"2026-12-26"`. A PDF is a list of
titles (`# `), lines, points (`- `), tables and pictures, or one text of HTML; for writing it Edge, Chrome or Chromium has to be on the computer,
and Windows has Edge. Many mail services want an *app password* here, not the one you sign in with. For a service that Zaga does not know, add
`server: "mail.example.com:587"`. Keep passwords out of your programs.

### SQL

`data` is enough for most programs. When you know SQL, or have a file of SQLite already:

```zaga norun
shop = sql.open("shop.db")
shop.write("create table if not exists tea (id integer primary key, name text, price real)")
shop.add("tea", [{name: "Green", price: 500}, {name: "Black", price: 400}])
for each t in shop.read("select * from tea where price > ? order by price", 300)
  say t.name, t.price
end
shop.together(() -> shop.write("update tea set price = price + 50"))
```

Put a `?` where a value goes, never the value itself: then nobody can smuggle in a command. `together` does all of it, or, when something goes
wrong, nothing. Windows and macOS have SQLite; on Linux it is the package `libsqlite3-0`.

### Libraries of other languages

```zaga norun
m = library.open(["msvcrt.dll", "libm.so.6", "libSystem.dylib"])
pow = m.task("pow", ["double", "double"], "double")
say pow(2, 10)
```

This calls any library that can be called from C. Say what each value is: `int` `uint` `long` `ulong` `int64` `uint64` `short` `ushort`
`byte` `size` `double` `float` `bool` `text` `wide` (text for Windows) `pointer` or `nothing`. Text given where a pointer is wanted is handed
over as its bytes. `library.room(256)` is memory that a library can write into; `room.get("pointer", 0)` reads what it wrote. `m.later(…)` is
the same as `m.task(…)`, but asks the library only when the task is first used. A wrong kind can end the program at once, without a word:
here nobody looks after you.

`zaga bind` reads the header of a library (its `.h` file) and writes a Zaga file with a task for each function in it, with the right
kinds. What cannot be handed over safely is left out, and the file says why:

```
zaga bind sqlite3.h
```

```
use "sqlite3"
say sqlite3.sqlite3_libversion()
```

`--lib z` says the name of the library when it differs from the header's, and `--as name` the name of the file it writes. Headers
that make their functions with macros of their own cannot be read this way.

## Private messages and signed text

Zaga 1.2 adds two kinds of keys. A recipient makes a box key and shares only its public part.
A sender makes a separate signing key and shares only its public part. Check the public keys
with the people who own them over a trusted channel. Keep private keys in a secret store.
Printing a private key, saving it in your program or putting it in a web page exposes it.

This example runs both sides in memory. The sender seals a message for the recipient and
signs the sealed text. The recipient checks the sender's signature before opening it.

```zaga
recipient = crypto.boxkey()
sender = crypto.signkey()
recipient_public = crypto.public(recipient)
sender_public = crypto.public(sender)

box = crypto.seal("See you at noon", recipient_public, "note")
stamp = crypto.stamp(box, sender, "note")
if crypto.verify(box, stamp, sender_public, "note")
  say crypto.open(box, recipient, "note")
end
```

- `crypto.boxkey()` and `crypto.signkey()` each return a new private key as text. Keep the
  same key to read later messages or to keep the same signing identity.
- `crypto.public(private_key)` gives the public part of either type of key.
- `crypto.seal(text, public_key, purpose)` encrypts up to 16 MiB using hybrid HPKE with
  ML-KEM-768 and X25519, HKDF-SHA-256 and AES-256-GCM. Anyone with the public key can seal a message.
- `crypto.open(box, private_key, purpose)` returns the original text. It raises an error on
  invalid data, a different purpose or a wrong key.
- `crypto.stamp(text, private_key, purpose)` signs text with ML-DSA-65.
  `crypto.verify(text, signature, public_key, purpose)` gives true for a valid signature.
  The existing `crypto.sign` uses HMAC with a shared secret and works as before.
- The optional purpose is a short label of up to 200 bytes. Use the same label at both ends.
  Use separate labels for different kinds of messages. To reject repeated messages, include
  a unique message ID in the signed data and track which IDs you have accepted.

### Require hybrid HTTPS

In a native program, `web.secure({url: "https://example.com"})` takes the same request fields
as `web.fetch`. It requires TLS 1.3 with a hybrid ML-KEM key exchange, checks the server's
certificate and only follows redirects to the same HTTPS host and port. It raises an error
if the server lacks support or if Zaga runs inside a browser. The server's certificate can still use a traditional digital signature.
These tools protect the messages and requests where you use them. They do not convert old
files, sign installers or change other connections.

### Automatic protection for existing programs

Run your existing .zaga files with Zaga 1.2.1. The native runtime offers hybrid ML-KEM
key exchange for HTTPS, secure WebSockets and mail over TLS. Your program can keep
using `web.get`, `web.post`, `web.fetch`, `web.save` and `mail.send`.
If the server negotiates hybrid TLS, Zaga remembers the verified service and requires
hybrid TLS for later connections to it. It keeps the last 1,024 distinct entries in
memory for the current process, separated by protocol, host and port.
A redirect from a hybrid HTTPS response to plain HTTP is refused.

On first contact, servers without hybrid support can still use ordinary TLS.
For private requests that must use hybrid key exchange from the first connection, run
`zaga --require-pq old.zaga` or set `ZAGA_REQUIRE_PQ=1` before starting Zaga.
This asks for TLS 1.3 with hybrid ML-KEM and rejects plain HTTP, plain WebSockets,
and mail servers without TLS in these tools. Connections to incompatible servers
will fail. Native package downloads and the built-in AI client also use this policy.

Rebuild standalone programs with `zaga build` to include the new runtime. Existing
executables, local files, older signatures and browser-managed connections stay as
they are. To protect the contents of a message or verify its author, use the tasks above.

## Models that learn

Zaga can learn from examples, on your own computer: nothing is sent anywhere, and it costs nothing. It needs no graphics card.

**From a table.** Which name of the table should it tell from the others?

```zaga
houses = []
for i from 1 to 300
  rooms = random(1, 6)
  size = random(30, 200)
  add {rooms: rooms, size: size, price: size * 2 + rooms * 10} to houses
end

model = learn.table(houses, "price")
say model.train({minutes: 0.05})
say model.guess({rooms: 3, size: 100})
```

It holds some lines back while it learns, and `train` says how it does with those: `off` is how far away its numbers usually are, `right` the share
of right answers when the answer is a word or true and false. `model.chances(x)` says how sure it is, `model.test(rows)` tries it with other lines, and
`model.about()` tells what it looks at. Names in which every line has a value of its own, such as order numbers, are left out.

**From pictures, and from texts.**

```zaga norun
animals = learn.pictures("animals")            # with folders in it: animals/cat, animals/dog, …
say animals.train({minutes: 10})
say animals.guess("photo.jpg"), animals.chances("photo.jpg")
animals.save("animals.model")

poet = learn.writer(file.read("poems.txt"), "middle")
poet.train({minutes: 30, show: r -> say "{round(r.part * 100)} %, {r.loss}"})
say poet.write("In the morning", 300)
same = learn.open("animals.model")
```

About fifty pictures of each kind are a beginning; more, and more different ones, are better. A writer learns to put letters and words together as your text does. It is
small, so it does not know the world and cannot answer questions; for that, ask a large one with the package `ai`.

`train` may get `minutes`, or `rounds` (how often it goes through everything), `speed`, and `show`, a task that is told how far it is about twice a second.
When that task gives `false`, learning ends there. To let a window go on meanwhile, learn in a job: `work.start(() -> model.train())`. The same numbers
come out each time after `math.seed(1)` only when it learns by `rounds`.

**A net of your own.** Questions and answers are lists of numbers; an answer may be a word too:

```zaga
math.seed(1)
net = learn.net([learn.dense(8, "tanh"), learn.dense(1)])
net.train([[0, 0], [0, 1], [1, 0], [1, 1]], [0, 1, 1, 0], {rounds: 1500, speed: 0.02})
say round(net.guess([0, 1])), round(net.guess([1, 1]))
```

**On the graphics card.** Where the card's drivers bring Vulkan, as those of most cards on Windows and Linux do, and on a Mac with Apple's
own chip, Zaga lets the card do the large multiplications of learning by itself, and the processor the rest. It helps the larger models most: a large `writer` or many pictures.
`learn.gpu()` tells which card it uses, or why none, and `learn.gpu(false)` leaves everything to the processor. Small models learn as fast
without it, and an older Mac with an Intel processor does it all on the processor.

The layers are `dense(many, bend)`, `conv(many, bend, wide)`, `pool()`, `flat()`, `level()` and `drop(part)`; the bends are `relu`, `gelu`, `tanh` and `sigmoid`. For
`conv` each question is a picture: a list of lines, each a list of points, each a list of colors.

## A window with buttons

A task says what is in the window. It runs again after everything a person does there, so what you see always fits your values:

```zaga norun
drinks = [{name: "Tea", price: 500}]

task show()
  window.title("Tea shop")
  window.row(2)
  name = window.field("Name")
  price = window.number("Price", 500, 0)
  if window.button("Add", "main") and name != ""
    add {name: name, price: price} to drinks
    window.set("Name", "")
    window.tell("{name} is on the list")
  end
  chosen = window.table(drinks)
  if chosen != nothing then window.tell("{chosen.name} costs {chosen.price}")
  window.chart(drinks, "name", "price")
end

window.open(show, "Tea shop", 520, 700)
```

| `window` | |
|---|---|
| `title` `heading` `text` `note` | words, from large to small; a color may follow |
| `field(name, first, hint)` `long` `password` `date` | fields to write in; they give the text |
| `number(name, first, least, most, step)` `slider(name, least, most, first, step)` | numbers |
| `tick(name)` `choice(name, list, first)` `tabs(list)` | choosing; `tabs` stands at the top |
| `button(name, "main")` | true once, right after it was pressed; `"danger"` is for deleting |
| `file(name, [".jpg"])` | gives a copy of the chosen file, or `nothing` |
| `table(rows, columns)` | gives the record whose line was pressed, or `nothing` |
| `chart(rows, "month", ["tea", "cake"], "line")` | bars or lines |
| `picture(file, wide)` `progress(0.4)` `line()` `link(name, address)` | |
| `row(3)` | the next three stand side by side |
| `set(name, value)` | puts something else into a field |
| `tell(text)` `again(seconds)` `color("#0b6758")` `close()` | a message; run again by itself; the color; the end |

Two fields need two names. What should last must be kept outside the task, as `drinks` is here. The program goes on after `window.open` when the window
is closed. On Windows it is a real window. On macOS and Linux it is one of Chrome, Edge or Chromium, or a page in the web browser.

## A program with a window

When you know HTML, the same pages as above can live in a window of their own instead of a browser. The program goes on when the window is closed:

```zaga norun
kept_in = system.folder("Tea Shop") + "/shop.data"
task answer(request)
  give "<h1>Tea Shop</h1>"
end
web.window(answer, "Tea Shop", 900, 700)
```

On Windows this is a real window; on other computers the web browser opens. Nobody else can reach these pages.
`system.folder("Tea Shop")` gives a folder where your program may keep things for the person who uses it.

## Games

`screen` draws in two dimensions, `world` in three. A game has a task that draws one picture, and one that is called
for every tap, click or press of the space key. `t` is the time since the last picture, in seconds.

```zaga norun
screen.open(360, 640, "Catch")
x = 180
points = 0

task draw(t)
  if screen.held("left") then x -= 200 * t
  if screen.held("right") then x += 200 * t
  screen.clear("#2060c0", "#a0d8ff")
  screen.circle(x, 400, 24, "#ffcf3f")
  screen.text(points, 180, 60, 48, "white")
end

task press(px, py)
  if abs(px - x) < 24 then points += 1
  screen.sound(660, 0.1)
end

screen.play(draw, press)
```

On a computer, `zaga game.zaga` opens the game in a window (outside Windows, in your web browser). The package `kit`
(`zaga add kit`) has buttons, menus, missions, a small map and more, ready to use.

| `screen` | |
|---|---|
| `open(width, height, title)` | 0 means as wide, or as tall, as there is room for; with two 0s the game fills the window and its shorter side is 360. `size()` gives `width` and `height` |
| `clear(color, color2)` | paint everything, from the first color at the top to the second at the bottom |
| `box(x, y, width, height, color, round)` `circle(x, y, r, color)` `oval(x, y, width, height, color)` | |
| `line(x, y, x2, y2, color, thick)` `shape([[x, y], ...], color)` `text(what, x, y, size, color, "center")` | |
| `turn(degrees, x, y, work)` | what `work` draws is turned around that place |
| `mix(color, color2, part)` | a color in between; 0.5 is half way |
| `picture("tree.png", x, y, width, height, part)` | `part` takes a piece out of a larger picture: `[x, y, width, height]` |
| `held("left")` `finger()` | which key is down (`left right up down space enter shift ctrl tab`, `a` to `z`, `0` to `9`), and where the finger is, or nothing |
| `sound(pitch, seconds, kind)` `sound("jump.mp3", loud)` | kinds: `soft round sharp rough` |
| `music("song.mp3", loud)` | goes round and round until another one, or `music(nothing)`. `loud` is from 0 to 1. Ask for it in every picture |
| `keep(name, value)` `kept(name, otherwise)` | remembered after the game is closed |
| `wide(text, size)` `lines(text, width, size)` | how wide words are, and a text broken into lines that fit, in any script |
| `field(name, x, y, width, height, text, more)` `typing()` | a box to type in, with the keyboard of the phone and in every script. It gives back what stands in it: `name = screen.field("name", 20, 40, 200, 36, name)`. `more` may have `hint`, `most`, `size`, `round`, `color` and `paper`. `typing()` is the name of the box that is typed in, or nothing |
| `qr(text, x, y, size)` | a square that the camera of a phone can read, for an address |

In `world`, x goes right, y goes up and z comes towards you. A place is the middle of a thing. A turn is a number of
degrees, or a list of three. What `screen` draws lies on top, so use it for points and words.

| `world` | |
|---|---|
| `camera(x, y, z, x2, y2, z2, angle)` | where one looks from, and at |
| `sky(top, bottom, far)` `sun(x, y, z, color, strong)` | shadows fall by themselves |
| `light(x, y, z, color, far, strong)` | a lamp that reaches so `far`. The twelve nearest shine; they throw no shadows |
| `box` `cylinder` `(x, y, z, width, height, depth, color, round, turn)` | |
| `cone(x, y, z, width, height, depth, color, top, turn)` | `top` is how wide it is there: 0 is a point |
| `ball(x, y, z, width, height, depth, color, turn)` | |
| `look("shiny")` | for what follows: `plain`, `shiny`, `paint` (car paint with a clear coat that mirrors the sky), `metal`, `soft` (no shadows), `glow` or `glass` (one can see through it) |
| `style({bloom: 0.5, blur: 1, exposure: 1, clouds: 0.4})` | how the picture is finished: bright light that spills over, the blur of speed far away, how bright it is, and clouds. All may be left out |
| `picture("bricks.jpg", tile)` | covers the shapes and the land that follow. `tile` is how wide the picture is there; without it, once over each side. `picture(nothing)` ends it |
| `text(what, x, y, z, size, color)` | words that float there and always face the player, such as a name over a head |
| `move(x, y, z, turn, work)` | what `work` draws is moved and turned as one thing. `move(x, y, z, turn, size, work)` also makes it larger or smaller |

### Walking about: keys, controllers and fingers

`screen.stick()` says where the player wants to go, as `x` and `y` from -1 to 1. It hears the W A S D keys, the arrows, the
left stick of a game controller, and on a phone a thumb on the left of the screen. `screen.look()` says how many degrees
the player looked around since the last picture, with the mouse, the right stick, or a finger on the right. So one game
works everywhere. `screen.stick("right")` is the right stick alone, and `screen.touch()` is true on a phone.

The buttons of a controller act as keys: A is `space`, B `shift`, X `e`, Y `q`, the right shoulder `enter`, the left one
`ctrl`, and the cross the arrows.

### Models from Blender

Make the model in Blender, or take one that you may use, and save it with File, Export, glTF 2.0, as `.glb`. Keep it next to
your program.

```zaga norun
screen.open(0, 0, "Fox")
clock = 0
task draw(t)
  clock += t
  world.camera(0, 2, 6, 0, 1, 0)
  world.model("fox.glb", 0, 0, 0, 1, 45, "Run", clock)
end
screen.play(draw)
```

| `world` | |
|---|---|
| `model(file, x, y, z, size, turn, move, time, color)` | all after `z` may be left out. The place is the point that Blender calls the origin, for people best between the feet |
| `about(file)` | its `width`, `height` and `depth`, its middle `x y z`, and `moves`: a record with the name and the seconds of each |

A `move` is what Blender calls an action. It starts again when `time` is over its end; to do it once, give
`min(time, length)`. A list goes from one move to another: `["Walk", "Run", 0.3]` is mostly walking. Colors, pictures, bumps,
shine and bones come from the file. Shape keys do not, and neither do files with compression.

### Things that fall, bump and roll

`physics` keeps bodies. Each has a place and a speed, which your program may read and change; `physics.step(t)` moves them on.

```zaga
floor = physics.box(0, -0.5, 0, 20, 1, 20, {still: true})
ball = physics.ball(0, 5, 0, 1, {bounce: 0.5})
repeat 300 times
  physics.step(1 / 60)
end
say round(ball.y, 1)
say floor in ball.touching
```

| `physics` | |
|---|---|
| `box(x, y, z, width, height, depth, more)` `ball(x, y, z, width, more)` `cylinder(x, y, z, width, height, more)` | |
| `person(x, y, z, width, height, more)` | never falls over, stands on slopes and walks up stairs. Set its `vx` and `vz` before each step, and `vy` to jump |
| `model(file, x, y, z, size, turn)` | a model to walk on and bump into, just as it looks. It stays where it is |
| `ground(land)` | the same for land |
| `step(t)` `gravity(20)` `remove(body)` `clear()` `bodies()` | gravity is 20 unless you change it; on the real Earth it is 9.8, which feels slow in a game |
| `push(body, x, y, z)` | a shove: heavy things move less |
| `ray(x, y, z, x2, y2, z2, not)` | the first thing between two places: `body`, `x y z`, how `far`, and `facing`; or nothing. It looks through the body `not` |
| `near(x, y, z, far)` | the bodies that are so close |

A body has `x y z`, the speeds `vx vy vz`, `turn` and `spin` (three degrees each), `width height depth`, `weight`, `bounce` and
`grip` (0 to 1), `still` (nothing moves it but your program), `ghost` (it touches but does not stop anything, for coins and
goals), `grounded`, `touching` (a list of bodies), `shape`, and `name` and `own` for whatever you want to remember with it. All of them
may be set when it is made. `world.body(body, color, round)` draws it as it stands; or use its place and `turn` with
`world.model` or `world.move`.

### Doors, ropes and cars

Two bodies can be fastened together. Give `nothing` instead of one of them to fasten the other to the world.

```zaga
beam = physics.box(0, 5, 0, 1, 1, 1, {still: true})
ball = physics.ball(3, 5, 0, 1)
rope = physics.rope(beam, ball, 3)
repeat 60 times
  physics.step(1 / 60)
end
say ball.y < 5                       # it swings on its rope
physics.remove(rope)                 # and now it falls
```

| `physics` | |
|---|---|
| `rope(a, b, long, more)` | keeps them no farther apart than that. It holds the middles, or the places `from` and `to`, seen from each: `{from: [0, 1, 0]}` |
| `hinge(a, b, x, y, z, way, more)` | a door at that place. `way` is how the hinge lies: `[0, 1, 0]` is upright, and `[0, 0, 1]` lies along z. `from` and `to` are the degrees it may open. `speed`, in degrees a second, and `strong` turn it like a motor; `strong` alone makes it stiff |
| `pin(a, b, x, y, z, more)` | held at one place and free to turn every way: a chain, an arm, a hanging bridge |
| `weld(a, b, more)` | the two are one piece |
| `wheel(car, x, y, z, width, more)` | a wheel under a body, at a place seen from its middle. The car looks along z, so the front wheels have the larger `z` |

Each may come apart: with `{breaks: 900}` it lets go when the pull is more than that. A thing that hangs still pulls with its
weight times the gravity. Then `broken` is true. A hinge knows its `angle`, and a rope how `long` it is, which your program may change
to wind it in. Bodies that are fastened do not bump into each other, except those on a rope. `physics.remove` takes a joint or
a wheel away. `world.rope(rope, thick, color)` draws a rope, hanging down when it is loose.

A car is a body with wheels:

```zaga norun
screen.open(0, 0, "Car")
road = physics.box(0, -0.5, 0, 200, 1, 200, {still: true})
car = physics.box(0, 1, 0, 1.8, 0.7, 4, {weight: 1200})
front = [physics.wheel(car, -0.8, -0.4, 1.3, 0.8), physics.wheel(car, 0.8, -0.4, 1.3, 0.8)]
back = [physics.wheel(car, -0.8, -0.4, -1.3, 0.8), physics.wheel(car, 0.8, -0.4, -1.3, 0.8)]

task draw(t)
  stick = screen.stick()
  for each w in front
    w.steer = stick.x * 30
  end
  for each w in back
    w.push = stick.y * 0.6
  end
  physics.step(t)
  world.camera(car.x, 5, car.z - 9, car.x, 1, car.z)
  world.sky("#6fb4e8", "#e6f0f4", 150)
  world.body(road, "#8a9a6a")
  world.body(car, "#d8432f", 0.1)
  for each w in front + back
    world.wheel(w)
  end
end
screen.play(draw)
```

A wheel has `push` (from -1, backwards, to 1), `brake` (0 to 1; at 1 it stands still and slides), `steer` in degrees, `grip` (1.1; less
on ice), `spring` (1; more is harder), `width`, `thick`, and tells its place `x y z`, its `turn`, whether it is `grounded`, and how much it
slides, `slip`. `world.wheel(wheel, tyre, rim)` draws it; or put a model of your own at its place and turn.

### Large worlds

```zaga norun
land = world.land(300, 300, (x, z) -> world.noise(x / 40, z / 40) * 8, "#7fae4e")
physics.ground(land)
task trees()
  repeat 500 times
    x = random(-140, 140)
    z = random(-140, 140)
    world.model("tree.glb", x, world.height(land, x, z), z)
  end
end
forest = world.keep(trees)
task draw(t)
  world.camera(0, 14, 20, 0, 8, 0)
  world.sky("#3f8fd6", "#cfe6ee", 200)
  world.ground(land)
  world.show(forest)
end
screen.play(draw)
```

| `world` | |
|---|---|
| `land(width, depth, height, color, step)` | `height` is a task that gets `x` and `z`; `color` is a color, or a task that gets `x`, `z` and the height. They are asked for once, every `step` |
| `ground(land)` `height(land, x, z)` | paint it, and how high it is somewhere |
| `keep(work)` `show(kept)` | `work` draws once; showing it costs next to nothing, so everything that stands still belongs in there |
| `noise(x, z, detail, seed)` | from -1 to 1, changing gently: hills, clouds, patches of grass |
| `way(turn, far)` `toward(x, z)` `steer(now, wanted, most)` | from a direction to a place, from a place to a direction, and from one direction to another by the shorter way |

What is behind the player, or farther than the sky, is not painted, and far land gets fewer triangles.

The picture is painted with more light than a screen can show, and brought down at the end as a film does, so a low sun glows and
bright lights spill over. A slow phone gets fewer dots first, then no blur and no glow. `examples/sunset.zaga` shows all of it: car paint,
metal wheels, glass, clouds and the blur of speed. Models from Blender with their own pictures look best, much better than shapes.

### Playing together

With `online`, several people play in one world. A game says every picture where its own player is, and draws the others.

```zaga norun
screen.open(0, 0, "Together")
online.join("meadow")
me = {x: 0, z: 0, turn: 0}

task draw(t)
  stick = screen.stick()
  me.x += stick.x * 5 * t
  me.z -= stick.y * 5 * t
  online.share({x: me.x, z: me.z, turn: me.turn})
  world.camera(me.x, 6, me.z + 10, me.x, 1, me.z - 2)
  world.sky("#4f97d8", "#dbe7ea", 90)
  world.box(0, -0.5, 0, 60, 1, 60, "#7fae4e")
  world.cylinder(me.x, 0.9, me.z, 0.8, 1.8, 0.8, "#d8432f", 0.3)
  for each p in online.players()
    world.cylinder(p.x, 0.9, p.z, 0.8, 1.8, 0.8, "#2f7fd8", 0.3)
    world.text(p.name, p.x, 2.3, p.z)
  end
end
screen.play(draw)
```

Now run `zaga share game.zaga`. It opens the game, and prints an address and a QR code. Whoever is on the same Wi-Fi opens that
address on a phone or a computer, needs nothing installed, and is in. Your computer keeps the room, so the others can play as long as it does.
`zaga share game.zaga internet` also asks your router to let friends from elsewhere in. Not every router does that, and some
internet providers do not let anybody in; it tells you then. Open it only for people you know, and only while you play. Whoever opens
the page gets the program and the files it names, so keep no secrets in them.

| `online` | |
|---|---|
| `join(room, name, server)` `leave()` | those in the same room meet. Without a name, the page of `zaga share` asks for one. `server` is only needed when the game runs somewhere else: `"192.168.1.5:8090"` |
| `share(record)` | what the others should know about your player. Call it in every picture |
| `players()` | the others: `id`, `name` and all they share. Numbers glide from one to the next, and `turn`, `facing` and `tilt` go the shorter way |
| `tell(record, player)` `news()` | something that happened, for all or for one; and what happened since the last picture: a list with `kind` (`"joined"`, `"left"` or `"told"`), `from`, `name` and `what` |
| `set(name, value)` `get(name, otherwise)` `add(name, number)` | what everybody shares, such as points or an open gate. Who comes later gets it too |
| `claim(name)` | the first to claim something gets it: `get(name)` is then the number of that player. So two who grab the same coin do not both have it |
| `same(name, body)` | this body of `physics` is one and the same for all. Whoever touches it moves it for everybody |
| `me()` `host()` `state()` `link()` | your number; whether you are the one who should decide things, such as where enemies go; `"alone"`, `"joining"`, `"together"` or `"lost"`; and the address for others, to show with `screen.qr` |

Alone, all of this works too, so a game needs no second way for one player. When the line breaks, it joins again by itself.
The world should be the same for all: call `math.seed(7)` before `random` makes hills and trees. In a room anybody can say
anything, so do not use it for secrets or for money.

`zaga rooms` keeps only the rooms, on a server of your own. Games that people have already, made with `zaga build` or on a page of
yours, meet there when they join with its address.

### One file for everything

`zaga build` puts the models, pictures and sounds that your program names into the finished program. If you put a file name together while
the program runs, keep that file next to it.

## In any human language

English words always work. A file may also use one other language, which Zaga recognises by itself:

```zaga
# language: ja
名前 = "ゆき"
もし 長さ(名前) = 2 なら
  表示 "こんにちは {名前}"
終わり
```

`zaga languages` lists what is there. `zaga translate shop.zaga ja` writes a program again in another language, word
order included. `zaga language xx` makes a word file for a language that is missing: fill it in, keep it in a folder
named `languages` next to your program, and it works.

## The command line

| | |
|---|---|
| `zaga file.zaga` | run a program |
| `zaga` | try things out, one line at a time |
| `zaga new name` | start a project |
| `zaga run`, `zaga test` | run the project in this folder, or its tests; `zaga test --cover` also says which lines they never ran |
| `zaga doc` | a page that explains the tasks and types of the project |
| `zaga check` | look for all mistakes without running, and for names that nothing uses; `--strict` also lists tasks without kinds |
| `zaga tidy` | set the indentation right |
| `zaga debug file.zaga` | go one line at a time and look inside; Zaga Editor does it with buttons |
| `zaga profile file.zaga` | run it, then say which lines and tasks took the most time |
| `zaga ask "…" file.zaga` | ask the AI helper about a program, or have it write some; `zaga ai` chooses its service |
| `zaga build` | make a program that runs on a computer without Zaga |
| `zaga build file.zaga phone` | make an app for Android phones |
| `zaga share game.zaga` | let others play with you, on phones too; with `internet` after it, also from far away |
| `zaga rooms` | keep rooms for games, on a server of your own |
| `zaga installer` | make an installer for Windows |
| `zaga add`, `update`, `remove`, `list`, `find`, `pack` | packages |
| `zaga edit file.zaga` | Zaga Editor, a window for writing programs |
| `zaga vscode` | set up Visual Studio Code for Zaga |
| `zaga editor` | the helper that other editors talk to |

## Zaga Editor

*Zaga Editor* comes with Zaga: a window of its own for writing programs. It is in the Start menu, it opens when you double-click
a `.zaga` file, and `zaga edit hello.zaga` starts it too. It needs no internet and no other program.

- **New** makes a program in *My programs*, the folder `Zaga` in your documents. Where Windows keeps new programs out of the
  documents, it is the folder `Zaga` beside them. The **+** beside the files makes one in the
  folder you see. **Open** also has examples; you always get a copy of your own.
- Mistakes are underlined while you type, words are completed, and resting on a word with the mouse explains it. F12 goes to
  where something was made. **Words**, on the left, lists everything Zaga knows.
- **Run** (F5) saves and starts the program. What it says is on the right, and there you answer its questions. A click on a
  mistake goes to its line. When a file is a part of the program that ran last, the whole program runs again.
- **Line by line** (F10) stops before each line and shows what every name holds; what just changed is marked. **Next line** (F10) goes on by one,
  **Into the task** (F11) also goes into the tasks it calls, and **Go on** (F5) runs to the next stop. Press a line number, or F9, to put a stop there.
  You can also work something out in between, such as `total * 2`.
- F2 gives a name a new one, everywhere in the project where it means the same thing; Shift+F12 lists where a name is used.
- **Ask AI** (Ctrl+I, under **More**) answers questions about your program and writes Zaga for you, in the language of the window. *Put it in*
  adds its code where the cursor is. See *The AI helper* below.
- Under **More**: play with friends, run the tests, see where the time goes, make a program of its own, add a package, tidy the lines, write the program in
  another human language, find and replace, and the language of the window (any of the 27), light or dark, and the size of the letters.
- What you have not saved is still there when you open the window again.

| Keys | What they do |
|---|---|
| F5, Shift+F5 | run, stop |
| F10, F11, Shift+F11, F9 | next line, into the task, out of it, a stop at this line |
| Ctrl+S, Ctrl+N, Ctrl+O, Ctrl+W | save, new, open, close |
| Ctrl+F, F8 | find, go to the next mistake |
| Ctrl+Space, F12 | what can stand here, where it was made |
| F2, Shift+F12 | a new name, where a name is used |
| Ctrl+I | ask the AI helper |
| Ctrl+/, Alt+↑, Alt+↓, Tab | make lines a comment, move them, set them in |
| Shift+Alt+F | tidy the lines |
| Ctrl++, Ctrl+- | larger and smaller letters |

### Design a window

Open **Designer** in Zaga Editor. The tea shop starts with a price, a count and a button.
Choose **Blank** for an empty window. Click a part to add it or drag it where you want it.
Select a part to change its label, move it with the arrows or remove it. Use **Undo** to go back.

A button can show a message, list the filled fields, clear them or calculate with the numbers
above it. For instance, put two number fields above **Calculate**, choose **Multiply** and set
the message to **Total**. Press **main.zaga** to see the program.

**AI Agent** asks a local Ollama model to plan a form. Pick a model in AI settings first.
Try “Make a bill with a price, a count and a button that multiplies them.” Only the description
goes to the local service. Review each label and action. The editor accepts just the six kinds
of parts in the toolbox. It never runs code from the model.

**Create project** makes a new folder in *My programs*. It holds the program in `main.zaga`,
the window in `layout.json`, and the project details in `project.json`. Press **Run** to try it.
Open the program again and press **Designer** to edit the saved layout. Exporting always starts
a new folder. Changes you type into the program stay in the original folder.

## In VS Code and other editors

For VS Code there is an add-on. It shows all mistakes while you type, completes words, explains them, goes to where something was made, renames
(F2), lists where a name is used (Shift+F12), sets the lines in, and runs the program with a button. F5 runs it in VS Code's own debugger:
put red dots beside the lines where it should stop, then look at every name, go on line by line, into tasks and out of them, and work
things out in the Debug Console. **Zaga: Ask AI** (Ctrl+Alt+I) asks the AI helper, and **Zaga: Where does the time go?** times the program. **Set up VS Code for Zaga** in the Start menu, or

```
zaga vscode
```

adds it. When VS Code is not on the computer yet, it asks first and then lets Windows get it from Microsoft. By hand: in VS Code, Extensions,
the three dots, *Install from VSIX*, and choose the file in the folder `Editor` beside `zaga.exe`. A double click on that file does not
work: it belongs to VS Code, while Windows opens it with Visual Studio, which is another program. Messages come in the language of the
program; the setting `zaga.language` chooses another one. Other editors can use `zaga editor` as a language server (LSP, over standard
input and output).

## Notebooks

A notebook is a file ending in `.zagabook`: text, with Zaga in between. Each part runs on its own, one after the other, and
keeps the names of the parts before it, so you can try something, look at it, and go on. What a part says, and the value of its
last line, come right below it; a list of records comes as a table. `book.table(rows)`, `book.chart(rows, "month", ["tea"], "line")`
and `book.picture("cat.png")` show more. What was shown stays in the file.

````
# Tea sales

```zaga
sales = [{month: "Jan", tea: 120}, {month: "Feb", tea: 150}]
book.chart(sales, "month", "tea")
```
````

Zaga Editor opens notebooks with a button beside each part (Ctrl+Enter runs it, Shift+Enter runs it and goes to the next), and
VS Code opens them as notebooks of its own. `zaga book run sales.zagabook` runs every part and writes what they show into the file.

## Where the time goes

When a program is slow, `zaga profile` runs it and then says which lines took the most time, how often each ran, and how often each task
was called. A click on a line in Zaga Editor goes there.

```
zaga profile shop.zaga
```

The program runs more slowly while it is timed, so look at which lines take the most, not at the seconds.

## The AI helper

The AI helper answers questions about your program, finds what is wrong, and writes Zaga for you. It knows Zaga from this guide, and
Zaga checks everything it writes before you see it: code with a mistake goes back to it, with the mistake, to be mended.

The thinking is done by a service that you choose: Google Gemini, OpenAI, Ollama on your own computer (free, and nothing leaves the
computer), or another one that answers in the same way. **Set up the AI helper** in Zaga Editor, or `zaga ai`, asks which one, which
model and your key. The key stays in a file of your own on this computer. What you ask, and the program it is about, go to that service.

```
zaga ask "Why does it never stop?" game.zaga
```

## An installer for your program

Say in `project.json` what to install, then run `zaga installer`. It makes one `.msi` file, on any computer, not only on
Windows. Whoever opens it gets your program in the Start menu, for themselves only and without an administrator, and can
remove it in Settings.

```json
{
  "name": "Tea Shop",
  "version": "1.0.0",
  "maker": "Su Su",
  "installer": {
    "files": {"Tea Shop.exe": "build/Tea Shop.exe", "pictures": "pictures"},
    "shortcuts": {"Tea Shop": "Tea Shop.exe"},
    "desktop": ["Tea Shop"],
    "icon": "tea.ico",
    "path": false
  }
}
```

`files` says where each thing goes, and where it comes from: a file, or a whole folder. A shortcut may have words for the program after
it, `["zaga.exe", "share", "tea.zaga"]`, and `"Tea Games/Cups"` puts it in a folder of the Start menu. Zaga adds an `id`; keep it, for by
it the next version replaces the old one. Give each new version a higher number. Windows warns about programs from makers
it does not know yet, and the installers made here are not signed.

`"opens": {"tea": "Tea Shop.exe"}` makes files that end in `.tea` open with your program on a double click. It finds the name of the file in
`system.args()`.

A copy of `zaga.exe` with another name runs the file of that name beside it: `Tea Shop.exe` runs `Tea Shop.zaga`.

## An app for phones

```
zaga build notes.zaga phone
```

makes `notes.apk`, an app for Android phones from Android 7 on, with everything that the program needs. Windows, files, games,
the web and learning work in it as on a computer; what only a computer has, such as `system.run` or `mail.send`, does not. Files that the
program writes stay on the phone. The app's name comes from `window.open` or `screen.open`, its version from `project.json`.

Copy the file to a phone and open it there. The phone asks once whether apps may come from that place. Zaga signs each app with a key of
yours, which it makes the first time and keeps in the folder of its settings (`phone-key.pem`). Keep that file: a newer version installs over
the older one only when it has the same key.

From 2026 on, Android asks in more and more countries that apps come from developers who told Google who they are. Google offers a free
account for that to students and hobbyists, with a limit on how many phones may install, and people may still choose to install apps from
others. For the Play Store, Google wants an account of its own and a bundle that `zaga build` does not make yet. iPhones only install apps
from Apple's App Store, which costs a yearly fee; `zaga share` shows a program on an iPhone in its browser instead.

## What Zaga does not have yet

A meeting place on the internet that is always open (one player's computer or a server of your own keeps the room), game consoles (their makers only let licensed
studios build for them), apps for the shops of iPhones and Android phones (`zaga build … phone` makes apps that Android phones install, though), and models as large
as the famous ones: those need many large graphics cards and months.
