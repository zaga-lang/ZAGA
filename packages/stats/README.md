# stats

What a list of numbers, or a whole table, has to tell. Works from Zaga 0.10 on.

```
zaga add stats
```

```zaga
use "stats"

sales = csv.read(file.read("sales.csv"))
for each s in stats.summary(sales)
  say s
end
say stats.average(sales, "price"), stats.middle(sales, "price")
say stats.next(sales, 3, "price")              # if it goes on as it did
```

A list may hold numbers, or records together with the name of what counts.

| | |
|---|---|
| `average` `middle` `spread` `most` | of a list |
| `part(list, 0.9)` | nine of ten are not above this |
| `odd(list)` | numbers far away from all others: often slips of the pen |
| `counts(list)` | how often each thing is there |
| `steps(list, 10)` | how many numbers are in each of ten equal steps |
| `together(list, "price", "sold")` | from -1 to 1: do they grow together? |
| `line(list, "price", "sold")` | the straight line nearest to all points: `slope`, `start`, `fits` and `at(x)` |
| `next(list, 3)` | what comes next on that line |
| `smooth(list, 7)` | the average of each seven in a row |
| `by_group(list, "town", "price", "average")` | one line for each group: `sum` `average` `middle` `max` `min` `count` |
| `summary(list)` | one line for each name in the table |

All of them can go straight into a window:

```zaga
use "stats"
sales = csv.read(file.read("sales.csv"))
task show()
  window.title("Sales")
  window.chart(stats.by_group(sales, "town", "price"), "town", "price")
  window.table(stats.summary(sales))
end
window.open(show, "Sales", 720, 800)
```
