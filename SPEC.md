# Zaga 1.0: the rules of the language

This is the exact description of Zaga 1.0. `ZAGA.md` teaches the language with examples; this page says what every piece means,
so that a program written for 1.0 runs the same way on every later 1.x.

## The 1.0 promise

Every program that runs on Zaga 1.0 runs, and gives the same results, on every Zaga 1.x. In particular:

- **The words and signs stay.** Nothing on this page is taken away or changes its meaning. A program written in any of the 27
  human languages keeps working.
- **New words do not break programs.** Words added after 1.0 are *soft*: they count only where a statement begins, and a name
  in a program that is the same as a new word keeps working as a name.
- **Built-in tasks and tools stay.** `length`, `file.read`, `window.open` and all the others keep their names, what they take
  and what they give. New ones may come, and old ones may learn more (another value at the end, which may be left out).
- **Files stay readable.** Programs, `project.json`, `packages.lock`, notebooks (`.zagabook`), data files of `data.open` and
  kept values of games are read by every 1.x.

What may change in a 1.x:

- The wording of messages about mistakes, and their hints. Programs should not depend on the text of `problem.message`
  coming from Zaga itself (their own `fail` messages stay as they are, of course).
- Mistakes found earlier: something that was found only when the line ran may be found before the program starts.
- Speed and memory use, the look of windows and charts, and what `zaga check --strict` reports.
- Things marked *for now* on this page.

A change that breaks a program is a 2.0, and none is planned.

## 1. Text of a program

A program is UTF-8 text in a file ending in `.zaga`. A line ends a statement; there is no `;`. Inside `( )`, `[ ]` and `{ }`
a statement may go on over several lines.

**Notes.** `#` to the end of the line is a note for people. A note in the first five lines of the form `# language: ja` says
which human language the program is written in; otherwise Zaga finds it from the words.

**Indenting** is for people: Zaga does not look at it. Blocks end with `end`.

**Names** are made of letters (of any script), digits and `_`, and do not begin with a digit. Capitals do not count:
`Total`, `total` and `TOTAL` are one name. A name that begins with `_` is private to its file. A name may not be one of the
words of section 2 in the language of the program, except the soft words.

**Numbers** are written `42`, `3.14`, `1_000` (the `_` is only for the eye), `1e3`, `0xff`, or with the digits of the language
of the program, such as `၄၂`. Whole numbers are exact however long they are (`2 ^ 200`, ids of web services); a number with a
fraction is a 64-bit floating point number, shown rounded to 15 digits, so `0.1 + 0.2` shows `0.3`. Whole numbers are shown
without `.0`.

**Texts** are written between `"` and `"`. Inside them:

- `{` a value `}` puts the value there, shown as `say` would show it: `"{name} is {age + 1}"`.
- `\n` a new line, `\t` a tab, `\"` a quote, `\\` a backslash, `\{` and `\}` the braces themselves.

Between `"""` and `"""` a text goes over many lines, with `{ }` working the same way; the first line break after `"""` does not
count. Between backticks `` ` `` a text is left exactly as written: no `{ }`, no `\`.

## 2. Words

These are the English words of Zaga. Every human language has its own word for each (`languages/*.lang`), and a program uses
the words of one language. Several words for one meaning are allowed in a language.

| Word | Use |
|---|---|
| `say` `ask` | show; ask a question and give the answer |
| `if` `then` `else` `end` | choosing (`otherwise` means `else`) |
| `when` `is` | choosing between many cases |
| `repeat` `times` `while` | repeating |
| `for` `each` `in` `from` `to` `by` | going through numbers, lists, records and flows |
| `task` `give` `produce` | tasks; giving back; giving one value of a flow |
| `type` `from` `must` `self` | types |
| `add` `remove` | changing a list or record |
| `stop` `skip` | leaving a loop; going on with its next round |
| `and` `or` `not` | truth |
| `true` `false` `nothing` | values |
| `try` `catch` `fail` | mistakes |
| `use` `as` | other files and packages |
| `test` `check` | tests |

The soft words are `use`, `as`, `type`, `try`, `catch`, `fail`, `test`, `check`, `self`, `when`, `must` and `produce`. They are
words of Zaga only where a statement begins (and `self` and `as` where they stand), and names everywhere else.

**Kinds** (section 7) and the names of **tools** (`file`, `window`, ...) and the tasks inside them are the same in every
language.

## 3. Values

| Kind | Values | Shared or copied |
|---|---|---|
| `number` | whole numbers of any length, and 64-bit floating point numbers | copied |
| `text` | a row of letters; a letter is what a reader sees as one, also when it is made of several code points | copied |
| `truth` | `true`, `false` | copied |
| `nothing` | `nothing` | |
| `list` | items in order, numbered from 1 | copied |
| `record` | values under names, in the order they were put there | copied |
| `task` | a task, or a small task `x -> x * 2` | shared |
| `flow` | values given one at a time by a task with `produce` | shared |
| a type | an object made of a type: `Dog("Bo")` | shared |

*Copied* means that `b = a`, handing a value to a task and keeping it in a list all behave as if a whole copy was made:
changing `b` never changes `a`. (Zaga copies only when one of them changes.) *Shared* means that all names hold the same one:
changing `b.name` also changes `a.name`.

## 4. Expressions

From the loosest to the tightest:

| | Signs | Notes |
|---|---|---|
| 1 | `or` | gives the left value when it counts as true, else the right; the right is only worked out when needed |
| 2 | `and` | gives the left value when it counts as false, else the right; the same |
| 3 | `not` | |
| 4 | `=` `!=` `<` `>` `<=` `>=` `is` `is not` `in` `not in` | comparing, see below |
| 5 | `+` `-` | |
| 6 | `*` `/` `%` | |
| 7 | `-` in front | |
| 8 | `^` | power; from the right: `2 ^ 3 ^ 2` is `2 ^ 9`. `-2 ^ 2` is `-4` |
| 9 | `f(x)` `x[i]` `x[a to b]` `x.name` | calling, an item, a part, a name inside |

**Counting as true.** `false`, `nothing`, `0`, `""`, `[]` and `{}` count as false; everything else counts as true.

**Comparing.** `=` (also `==` and `is`) asks whether two values are the same: numbers by value, texts letter by letter, lists and
records by what is in them, objects, tasks and flows by being the very same one. `!=` and `is not` ask the opposite. `<` `>`
`<=` `>=` compare numbers, and texts in the order of a dictionary. Comparisons can be chained: `1 < x <= 10` means `1 < x and x <= 10`.
`x in l` asks whether a list has `x`, a record has the name `x`, or a text has the text `x`.

Inside a condition, a line that begins with a name followed by `=` compares; as a statement of its own it gives a value (section 5).

**Sums.** `+` adds numbers, puts two lists or two records together (the right one wins for a name in both), and joins a text
with anything (shown as `say` would). `-` `*` `/` `%` `^` need numbers. `%` gives the rest in the way of mathematics: `-7 % 3` is `2`.
Dividing by zero is a mistake.

**Items and parts.** `l[1]` is the first item, `l[-1]` the last; a text gives letters. `l[2 to 4]` gives items 2, 3 and 4;
`l[2 to]` from 2 to the end; `l[to 3]` the first three. `r.name` and `r["name"]` give a value of a record; a name that is not
there is a mistake (use `get(r, "name", otherwise)`).

**Choosing a value.** `if c then a else b` gives `a` or `b`. Only the one chosen is worked out.

**Small tasks.** `x -> x * 2`, `(a, b) -> a + b` and `() -> 7` make a task of one expression, which it gives; `x -> add x to l`
makes one of one statement. They see the names around them.

**Calls.** `f(a, b)` calls a task. Values that have a value written after `=` in the task may be left out, or given by name:
`f(1, c = 5)`. `f(items...)` hands over the items of a list one by one. Records are written `{name: "Su", age: 20}`, lists `[1, 2, 3]`; a comma may end the last item.

## 5. Statements

**Giving names values.** `x = value` gives `x` a value in this task, or changes the `x` of the file when the task has none
of its own and the file has one. `l[i] = v`, `r.name = v` and `r["name"] = v` change one part. `x += v`, `-=`, `*=`, `/=` are
short for `x = x + v` and so on. `a, b = [1, 2]` and `a, b = b, a` give several names at once; `{name, age} = person` takes
names out of a record.

**Showing and asking.** `say a, b` shows the values with a space between, then a new line. `ask "Age?"` shows the question,
waits for an answer and gives it: a number when it looks like one, otherwise text.

**Choosing.**

```
if c
  ...
else if c2
  ...
else
  ...
end
if c then one statement
```

`when v` followed by lines `is a, b then ...` (or a block below the line), and `else`: the first line that fits is taken.
A line fits when `v` equals one of its values, lies within `is 1 to 10`, or passes `is > 60` and the other comparisons.

**Repeating.** `repeat n times`, `while c`, `for i from a to b` (by 1, or by -1 when `a > b`), `for i from a to b by s`,
`for each x in l` (a list, the letters of a text, the values of a flow), `for each name, value in r` (a record) and
`for each n, x in l` (a list, with the number of each item first). Each ends with `end`. `stop` leaves the
nearest loop, `skip` goes on with its next round. A list that a loop goes through may be changed in the loop; the loop goes
through it as it was when the loop began.

**Lists and records.** `add v to l` puts `v` at the end of a list. `remove v from l` takes away the first item equal to
`v`; `remove "name" from r` takes a name out of a record.

**Mistakes.** `fail v` stops with a mistake: `v` is text, or a record with `message` and anything else. `try` ... `catch
problem` ... `end` catches a mistake inside; `problem` has `message`, `line` and `file`, and what was in the record of `fail`.

**Tests.** `test "name"` ... `end` is a test: `zaga test` runs it, a plain run does not. `check c` fails the test when `c`
counts as false, and shows both sides of a comparison.

## 6. Tasks

```
task name(a, b: number, c = 10, d: text = "x") -> number
  ...
  give value
end
```

`give v` ends the task and gives `v`; `give` alone, or reaching `end`, gives `nothing`. A task sees the names of its file
(section 5) and its own; values handed to it are copies of lists and records (section 3). Tasks may call themselves.

**Flows.** A task with `produce` in it is a flow task. Calling it gives a flow at once and works nothing out yet. Each time a
value is wanted, the task runs until its next `produce v`, which gives `v`, and waits there. `give` or reaching `end` ends
the flow. A flow has `next()` (the next value, or `nothing` at the end), `take(n)` (the next values as a list), `all()` (all
that are left) and `done()`; it is gone through once. Built-in tasks that take a list (`sum`, `sort`, `map`, `length` and the
others) take a flow as the list of everything it gives.

## 7. Kinds

After a name of a task, `: kind` says which values it takes; after the brackets, `-> kind` says which it gives (for a flow task:
which it produces). Zaga finds a wrong value before the program runs when it can see it, and otherwise at the moment it
comes; a task without kinds takes anything.

```
kind  =  one ("or" one)*
one   =  "number" | "text" | "list" | "record" | "truth" | "task" | "flow" | "nothing" | "any"
       | a type | ("list" | "record" | "flow") "of" one | "(" kind ")"
```

`list of number` is a list with only numbers in it, `record of text` a record with only texts in it, `number or nothing` either
of them. A value of a type fits that type and the types it comes from.

## 8. Types

```
type Dog(name: text, age: number = 1) from Animal, Saved
  task speak() -> text
    give "Woof, I am {self.name}"
  end
end
d = Dog("Bo")
```

The names in brackets are the values of the type, with kinds and values written after `=` as for tasks. `Dog("Bo")` makes an
object: the values come in that order, and a task `start()` of the type runs after. Inside its tasks, `self` is the object.
`from Animal` takes everything `Animal` has; a task of the same name in `Dog` takes the place of `Animal`'s. `Animal.speak(d)`
calls the one of `Animal`.

`must name(a) -> kind` in a type says that every type coming from it must have such a task. A type with `must` in it cannot be
made itself, and a type that comes from it without the task is a mistake before the program runs. After a comma come more
types that a type comes from, which may only say what it must have. `kind(x, Saved)` asks whether `x` is, or comes from, that type.

A task `show()` of a type gives the text that `say` shows for its objects. Values whose names begin with `_` are not shown.

## 9. Files, packages and projects

`use "stock"` runs `stock.zaga` (next to this file, or in the folder `packages`) once, and gives its names under `stock`:
`stock.add(...)`. `use "stock" as s` gives them under `s`. Names beginning with `_` are not given. A file runs from top to
bottom; its tasks and types can be used anywhere in it, also above them.

A project is a folder with `project.json`: `name`, `version`, `about`, and `packages`, what the project needs, such as
`{"kit": "0.1.0"}`. `packages.lock` keeps exactly what was added. Tests live in files whose names end in `_test.zaga`.

## 10. Other human languages

A program uses the words of one language, and Zaga shows `true`, `false`, `nothing`, numbers and its messages in that language.
`zaga translate file.zaga ja` writes it again in another language: words and, where that language wants it, their order
change; names, texts and kinds stay. A word of the other language that is a name in the program gets a `_` behind it.

## 11. Running

`zaga file.zaga` runs a file: first everything is read and checked, then it runs from the top. Mistakes found before it runs are
all reported together; a mistake while it runs stops the program, unless `try` catches it, and says the file, the line, what
is wrong and, mostly, what to write instead. `system.exit(n)` ends a program with that number.

*For now*: a program runs in one thread of its own; `work.start` and `work.all` give it jobs beside it, which take turns, and
`work.split` uses all the cores for work that shares nothing.
