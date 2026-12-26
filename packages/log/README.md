# log

Write down what a program does. Works from Zaga 0.15 on.

```
zaga add log
```

```zaga
use "log"

log.into("shop.log")
log.info("opened")
log.warning({paper: 0})
log.problem("the printer does not answer")
```

```
2026-12-27 10:15:02  INFO     opened
2026-12-27 10:15:02  WARNING  {"paper":0}
2026-12-27 10:15:02  PROBLEM  the printer does not answer
```

| | |
|---|---|
| `detail` `info` `warning` `problem` | a line that matters that much; records are written as JSON |
| `least("warning")` | leaves out the lines below it |
| `into(path, {screen: false, most: 1000000})` | also into a file, or only there; past `most` bytes it is kept as `.old` and begun again |
