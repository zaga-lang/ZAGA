# Zaga: the whole language

Every example here can be pasted into a file ending in `.zaga` and run with `zaga file.zaga`.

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

## Bigger projects

`zaga new shop` makes a folder with a `project.json`, a `main.zaga` and a `tests` folder.

- `use "stock"` brings in `stock.zaga` as `stock`. `use "stock" as s` gives it another name.
- Names starting with `_` stay private to their file.
- `zaga add user/name` brings in a package from GitHub, `zaga add ../folder` one from a folder.

Tests live in files ending in `_test.zaga`:

```zaga
test "adding works"
  check 1 + 2 = 3
end
```

## Built-in tasks

| For | Tasks |
|---|---|
| numbers | `format(n, digits)` for 1,234.50 `round(n, digits)` `floor` `ceil` `abs` `sqrt` `random(a, b)` `max` `min` `sum` |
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
| `file` | `read` `write` `lines` `append` `exists` `delete` `list` `folder` |
| `json` | `read` `write` |
| `time` | `now` `today` `read` `text` `parts` `add(t, 1, "month")` `days(from, to)` `running` `wait` |
| `math` | `pi` `sin` `cos` `tan` `log` and more |
| `work` | `start` `all` |
| `csv` | `read` a table with names in its first line, `write` |
| `pattern` | `fits` `find` `all` `replace` |
| `bits` | `and` `or` `xor` `left` `right` |
| `data` | `open`, then `add` `get` `all` `find` `change` `remove` `count` `tables` `close` |
| `web` | `get` `post` `fetch` `serve` `window` `escape` `encode` `form` |
| `crypto` | `hash` `sign` `same` `random` |
| `system` | `args` `env` `run` `exit` `name` `folder` |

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

Always put `web.escape( )` around anything a visitor typed. `web.serve(8080, answer, "everyone")` also lets other
devices on your network in.

## A program with a window

The same pages can live in a window of their own instead of a browser. The program goes on when the window is closed:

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

On a computer, `zaga game.zaga` opens the game in a window (outside Windows, in your web browser). Two whole games are in `examples/tiffin` and
`examples/tiffin3d`.

| `screen` | |
|---|---|
| `open(width, height, title)` | a height of 0 means as tall as there is room for; `size()` gives `width` and `height` |
| `clear(color, color2)` | paint everything, from the first color at the top to the second at the bottom |
| `box(x, y, width, height, color, round)` `circle(x, y, r, color)` `oval(x, y, width, height, color)` | |
| `line(x, y, x2, y2, color, thick)` `shape([[x, y], ...], color)` `text(what, x, y, size, color, "center")` | |
| `turn(degrees, x, y, work)` | what `work` draws is turned around that place |
| `mix(color, color2, part)` | a color in between; 0.5 is half way |
| `held("left")` `finger()` | which key is down (`left right up down space enter`), and where the finger is, or nothing |
| `sound(pitch, seconds, kind)` | kinds: `soft round sharp rough` |
| `keep(name, value)` `kept(name, otherwise)` | remembered after the game is closed |

In `world`, x goes right, y goes up and z comes towards you. A place is the middle of a thing. A turn is a number of
degrees, or a list of three. What `screen` draws lies on top, so use it for points and words.

| `world` | |
|---|---|
| `camera(x, y, z, x2, y2, z2, angle)` | where one looks from, and at |
| `sky(top, bottom, far)` `sun(x, y, z, color, strong)` | shadows fall by themselves |
| `box` `cylinder` `(x, y, z, width, height, depth, color, round, turn)` | |
| `cone(x, y, z, width, height, depth, color, top, turn)` | `top` is how wide it is there: 0 is a point |
| `ball(x, y, z, width, height, depth, color, turn)` | |
| `look("shiny")` | for what follows: `plain`, `shiny`, `soft` (no shadows) or `glow` |
| `move(x, y, z, turn, work)` | what `work` draws is moved and turned as one thing |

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
| `zaga run`, `zaga test` | run the project in this folder, or its tests |
| `zaga check` | look for mistakes without running, and for names that nothing uses |
| `zaga tidy` | set the indentation right |
| `zaga debug file.zaga` | go one line at a time and look inside |
| `zaga build` | make a program that runs on a computer without Zaga |
| `zaga installer` | make an installer for Windows |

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

`files` says where each thing goes, and where it comes from: a file, or a whole folder. Zaga adds an `id`; keep it, for by
it the next version replaces the old one. Give each new version a higher number. Windows warns about programs from makers
it does not know yet, and the installers made here are not signed.

A copy of `zaga.exe` with another name runs the file of that name beside it: `Tea Shop.exe` runs `Tea Shop.zaga`.

## What Zaga does not have yet

Using more than one processor for one program, ready-made buttons and forms of its own (use `web.window` for those), and
calling libraries written in other languages directly (`system.run` can start other programs).
