<img src="pictures/zaga.png" width="72" alt="">

# Zaga

A small programming language that reads like plain words, with lessons that start from zero.
You can write it in English, or in 26 other human languages.

**[Download for Windows](https://github.com/zaga-lang/ZAGA/raw/main/download/Zaga-0.8.0.msi)** (version 0.8.0, 26 MB, 64-bit)

> This is a first test version. The installer has not been tested on Windows yet. If something does not work, please
> tell us under [Issues](https://github.com/zaga-lang/ZAGA/issues).

![The lessons in English and in Burmese](pictures/lessons.png)

## What you get

- **Zaga Lessons**: a program with 26 lessons, from the first word to hard tests. It opens in its own window and works
  without the internet. Explanations come in 12 languages, and programs can be written in 27.
- **Zaga**: the language itself, with a guide and examples. Type `zaga` in a terminal, or open it from the Start menu.
- **Games in 2D and 3D**: models from Blender with their moves, physics, cars, ropes and doors on hinges, large worlds, music,
  keyboard, mouse, touch and game controllers. Five whole games are among the examples.
- **Playing together**: `zaga share game.zaga` lets others join on their phones and computers. They open an address or
  point the camera at a code, and need nothing installed. Your computer is the meeting place, and no other service is involved.

- **Packages**: `zaga find` shows what others made, `zaga add kit` brings it into your project. The first one, [kit](packages/kit),
  has buttons, menus, missions, a small map and more for games. Every public Zaga project on GitHub works too.
- **An add-on for VS Code**: mistakes while you type, words that complete themselves, explanations, and a button to run.

![Mango Island, a game written in Zaga](pictures/island.jpg)
![Hill Truck, a game written in Zaga: a truck tows a crate over a hanging bridge](pictures/truck.jpg)
![Lantern Night, a game made with the package kit](pictures/lanterns.jpg)

## How to install

1. Download the file and open it.
2. Press **Install**. It is installed for you only, so no administrator is needed.
3. Open **Zaga Lessons** from the Start menu or the desktop. Three of the games are in the Start menu too, under **Zaga Games**.

You can remove it in Settings → Apps. Windows 11 has everything that is needed.

**If Windows shows a warning:** the installer is not signed, because a signature costs money every year, so Windows says
that it does not know the maker. If your antivirus says that it found something, do not go on: delete the file, and
write to us under Issues what it said. You can check that your file is the one from this page:

```
certutil -hashfile Zaga-0.8.0.msi SHA256
065fad7ef4a314da62f25b687a663e30280bdf7446c727d39ef6995b5fb22f44
```

## In VS Code

![A Zaga program in VS Code, with an explanation of a task](pictures/editor.png)

Install Zaga first, then [this add-on](https://github.com/zaga-lang/ZAGA/raw/main/download/zaga-vscode-0.8.0.vsix): in VS Code open
Extensions, press the three dots, and choose *Install from VSIX*. It is also in the folder `Editor` of the installed Zaga.

## What it looks like

```
shop = {tea: 500, cake: 1200}
total = 0
for each name, price in shop
  say "{name}: {price}"
  total += price
end
if total > 1000 then say "That is {total} in all"
```

The whole language is in the [guide](GUIDE.md).

## မြန်မာလို

Zaga (စကား) က စကားပြောသလို ရေးရတဲ့ programming language ပါ။ မြန်မာလိုလည်း ရေးလို့ရတယ်။

1. [ဒီမှာ download လုပ်ပါ](https://github.com/zaga-lang/ZAGA/raw/main/download/Zaga-0.8.0.msi)။
2. ဖိုင်ကိုဖွင့်ပြီး **Install** နှိပ်ပါ။
3. Start menu ဒါမှမဟုတ် desktop ပေါ်က **Zaga Lessons** ကို ဖွင့်ပါ။ Game သုံးခုက Start menu ထဲက **Zaga Games** မှာ ရှိတယ်။

ဒါက စမ်းသပ်ဆဲ version ပါ။ လက်မှတ် (signing) မပါလို့ Windows က သတိပေးနိုင်တယ်။ Antivirus က တစ်ခုခုတွေ့တယ်လို့ ပြောရင်
ရှေ့မဆက်ပါနဲ့။ ဖိုင်ကိုဖျက်ပြီး ဘာပြောလဲ [Issues](https://github.com/zaga-lang/ZAGA/issues) မှာ ရေးပေးပါ။

## Licences

The works of others that Zaga is built with are listed in [LICENSES.txt](LICENSES.txt).
