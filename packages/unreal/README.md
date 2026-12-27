# unreal

Tell Unreal Engine what to do from a Zaga program: find things in the level, move and turn them, make new ones, change their
settings and call their tasks. Works from Zaga 0.12 on.

```
zaga add unreal
```

## In Unreal, once

1. Open your project in the Unreal Editor.
2. **Edit → Plugins**: turn on **Remote Control API** (and **Editor Scripting Utilities**), then start the editor again.
3. Write `WebControl.StartServer` in the console (**Cmd** at the bottom of the editor). With `WebControl.EnableServerOnStartup 1`
   it starts by itself next time.

The editor then listens on `http://127.0.0.1:30010`, for programs on this computer. Do not open that port to the internet:
whoever reaches it can change your project.

## Reading a level on Unreal 5.8 and 5.9

Remote Control can answer while a specific function is unavailable. If you own the project, the setting for
reading the actor list is in **Project Settings > Remote Control > Custom Allowed Remote Function Calls**.
Add the class `/Script/UnrealEd.EditorActorSubsystem` and the function `GetAllLevelActors`.
Keep child classes off, bind the server to loopback and leave **Allow Any Remote Function Call** off.
This lets `ue.actors()` read the level. Other actions need their own permissions. A permission error is
reported directly so the owner can decide which functions are needed.

## In Zaga

```zaga
use "unreal"
ue = unreal.connect()

car = ue.find("Car")             # the first thing in the level with Car in its name
say car.place()                  # {x, y, z}, in centimetres
repeat 100 times
  car.move(20, 0, 0)             # 20 cm forward
  car.turn(2)                    # 2 degrees to the right
  wait(0.03)
end
```

| | |
|---|---|
| `ue.actors()` | everything in the open level |
| `ue.find(name)` | the first thing whose name or label has `name` in it |
| `ue.make(kind, x, y, z)` | a new thing from a class or Blueprint, for example `"/Game/Cars/Car.Car_C"` |
| `ue.remove(thing)` | takes it away |
| `ue.assets("Car", "Blueprint")` | what is in the Content Browser |
| `ue.console("r.ScreenPercentage 50")` | a console command |
| `ue.call(path, "Function", {…})` | any task that Blueprints can call |
| `ue.get(path, "Setting")`, `ue.set(path, "Setting", value)` | any setting that the Details panel shows |
| `ue.together([{object, function, parameters}, …])` | many calls at once, which is quicker |
| `thing.move_to(x, y, z)`, `thing.move(x, y, z)` | puts it somewhere, or moves it so far |
| `thing.turn_to(yaw, pitch, roll)`, `thing.turn(yaw)` | turns it, in degrees |
| `thing.size(2)`, `thing.hide()` | makes it larger, hides it |
| `thing.get("Setting")`, `thing.set("Setting", value)`, `thing.call("Function", {…})` | the same, for this thing |

Names that Unreal reads keep their capitals when you write them in quotes: `thing.call("SetIntensity", {"NewIntensity": 5000})`.

While the game runs in the editor (Play), the level has another name: find things again then. Each call takes a few
milliseconds; for many things at once use `ue.together`.
