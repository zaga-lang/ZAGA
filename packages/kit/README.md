# kit

What nearly every game needs, written in Zaga: buttons, menus, bars, icons, a small map, a camera that follows and does not go
behind walls, missions that wait for each other, helpers that find their way, tunes and sparks.

```
zaga add kit
```

```
use "kit"

screen.open(0, 0, "Hello kit")
mode = "menu"
points = 0

task draw(t)
  screen.clear("#2060c0", "#a0d8ff")
  s = screen.size()
  if mode = "menu"
    chosen = kit.menu("Hello kit", ["Play", "Quit"], "Press the button as often as you can.")
    if chosen = 1 then mode = "play"
    give nothing
  end
  kit.words(points, s.width / 2, 80, 48)
  if kit.button("Press", s.width / 2 - 70, 140, 140, 44)
    points += 1
    kit.tell("Good!")
    kit.tune([523, 659])
  end
  kit.bar(s.width / 2 - 70, 200, 140, 12, points / 20)
end

kit.play(draw)
```

| | |
|---|---|
| `kit.play(draw, press)` | instead of `screen.play`. `press(x, y)` gets the taps that were on no button |
| `words(text, x, y, size, color, side)` `paragraph(text, x, y, width, size, color, side)` | words with a shadow; as many lines as they take, in any script |
| `button(text, x, y, width, height, more)` | true in the picture in which it is pressed. `more`: `color` `ink` `size` `under` (a second line) `key` |
| `menu(title, choices, text)` | a panel; gives the number of the choice, or nothing. Works with a finger, the mouse, keys and a controller |
| `bar(x, y, width, height, part, color, text)` | `part` is from 0 to 1 |
| `icon(name, x, y, size, color)` | the names are in `kit.icons` |
| `tell(text, color, seconds)` | a message that shows for a while |
| `hit(key)` | true in the one picture in which a key goes down |
| `camera(turn, tilt, far)` | a view, for the next two |
| `walk(body, view, t, {fast, jump, stand})` | a `physics.person` goes where the player wants. Then call `physics.step(t)` yourself. `view.speed` and `view.facing` help to draw it |
| `follow(body, view, {high, angle})` | the camera stays behind it, but never behind a wall |
| `look(x, y, z, x2, y2, z2, angle)` | a camera of your own that `spot` and `sign` know too |
| `spot(x, y, z)` | where a place of the world is on the screen: `x` `y` `front` `far` |
| `sign(x, y, z, icon, color, me)` | an icon over a place; an arrow at the edge when it is not in view |
| `map(x, y, size, me, facing, places, far)` | a small map around me. `places`: `[{x: 3, z: 8, color: "red"}]` |
| `missions(list, online)` | `[{id: "lamp", text: "Light three lamps", need: 3, after: ["key"]}]`. Leave `online` out for one player |
| `m.forward(id, steps)` `m.state(id)` `m.count(id)` `m.done(id)` `m.open()` `m.finished()` `m.all_done()` `m.again(round)` `m.draw(x, y, width)` | what one does with missions |
| `paths(width, depth, step, blocked)` | the ground, for finding ways. `blocked(x, z)` says where nobody can stand |
| `walker(body, paths, fast)` | somebody who walks alone: `go(x, z)`, `step(t)`, `there()`, `facing`, `speed` |
| `others(online, draw, more)` | draws those who play along, with their names |
| `tune(notes, gap, kind)` `sparks(x, y, z, color, count)` | `kit.tune([523, 659, 784])` |
| `clock(seconds)` `soft(low, high, x)` `distance(a, b)` `wide(text, size)` `lines(text, width, size)` | small helpers |

It works from Zaga 0.6 on. Before 0.8 it can only guess how wide words are. You may use it in anything you make.
