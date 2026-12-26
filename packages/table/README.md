# table

Tables of data: rows of records with the same names. Read a CSV, Excel or JSON file, keep the rows you want, sort them, add
columns, group and total them, join two tables, fill what is missing, and save the result. Works from Zaga 1.0 on.

```
zaga add table
```

```zaga
use "table"

t = table.read("sales.csv")
t.where(r -> r.price > 1000).sort("price", "down").first(5).show()
by_shop = t.group("shop", {total: ["sum", "price"], sold: ["count"]})
by_shop.save("shops.xlsx")
```

Every task gives a new table and leaves the old one as it was, so they can follow each other on one line.

| | |
|---|---|
| `read("x.csv")`, `of(rows)` | a table of a .csv, .xlsx or .json file, or of a list of records |
| `where(r -> ...)` | the rows that fit |
| `pick(["a", "b"])`, `drop("c")` | only some columns, or all but some |
| `sort("price", "down")` | sorted; a list of columns sorts by the first, then the next |
| `add("total", r -> r.price * r.cups)` | a new column |
| `rename("old", "new")`, `fill("cups", 0)` | a new name; a value where a column is empty |
| `group("shop", {total: ["sum", "price"]})` | one row for each shop; the ways are `sum` `count` `average` `min` `max` `first` `last` `list` |
| `join(other, "shop", "left")` | the rows of both tables with the same shop; `"left"` keeps rows without a partner |
| `first(5)`, `last(5)` | the first or last rows |
| `column("price")`, `unique("shop")` | the values of a column |
| `count()`, `sum("price")`, `average`, `min`, `max` | numbers about the table |
| `describe()` | count, average, smallest and largest of each column with numbers |
| `show()`, `text()` | the table in lines; `rows` and `names` are its rows and columns |
| `save("x.csv")` | saves as .csv, .xlsx or .json |

A table goes well with the package `chart`: `chart.bars(t.rows, "shop", "total")`.
