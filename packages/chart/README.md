# chart

Charts as pictures, from a list of records: bars, lines and points, saved as an SVG picture (it opens in every browser and
goes into web pages and documents) or as a web page with the numbers below the chart. Works from Zaga 1.0 on.

```
zaga add chart
```

```zaga
use "chart"

sales = [{month: "Jan", tea: 120, coffee: 80}, {month: "Feb", tea: 90, coffee: 110}, {month: "Mar", tea: 150, coffee: 95}]
chart.bars(sales, "month", "tea", {title: "Tea sold"}).save("tea.svg")
chart.lines(sales, "month", ["tea", "coffee"], {title: "Cups each month"}).save("cups.html")
```

| | |
|---|---|
| `bars(rows, label, values, settings)` | a bar for each row; with a list of names in `values`, a group of bars for each row |
| `lines(rows, label, values, settings)` | a line for each name in `values`, with its name at its end |
| `points(rows, x, y, settings)` | a point for each row; `y` may name up to three columns |
| `c.save("name.svg")` | saves the picture; a name ending in `.html` saves a page with the chart and a table |
| `c.svg()` | the picture as text |
| `c.page()` | the page as text, for `web.serve` |
| `steps(low, high)` | round numbers for the side of a chart |

`settings` may have `title`, `width` (640), `height` (360), `dark` (true for a dark look) and `unit` (put after every
number, such as `" kg"`). Pointing at a bar or a point in a browser shows its value.

The colors come in a fixed order that keeps neighbours apart, also for people with color blindness. That is why a chart of
bars or lines shows eight columns at most, and a chart of points three.
