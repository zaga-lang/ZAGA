<img src="pictures/zaga.png" width="72" alt="">

# Zaga

A small programming language that reads like plain words, with lessons that start from zero.
You can write it in English, or in 26 other human languages.

**[Download for Windows](https://github.com/zaga-lang/ZAGA/raw/main/download/Zaga-0.9.1.msi)** (version 0.9.1, 32 MB, 64-bit)

> This is an early version. In 0.9.1, **New** in Zaga Editor also works where Windows keeps new programs out of the
> documents. If something does not work, please tell us under [Issues](https://github.com/zaga-lang/ZAGA/issues).

![Zaga Editor: a program, what it says, and the words that can come next](pictures/zaga-editor.png)

## What you get

- **Zaga Editor**: a window for writing programs. It shows mistakes while you type, completes and explains words, and runs the
  program with one button. Its buttons speak 27 languages, and it needs no internet and no other program.
- **Zaga Lessons**: a program with 26 lessons, from the first word to hard tests. It opens in its own window and works
  without the internet. Explanations come in 12 languages, and programs can be written in 27.
- **Zaga**: the language itself, with a guide and examples. Type `zaga` in a terminal, or open it from the Start menu.
- **Games in 2D and 3D**: models from Blender with their moves, physics, cars, ropes and doors on hinges, large worlds, music,
  keyboard, mouse, touch and game controllers. The games in the pictures below were made with it; they are not part of the download.
- **Playing together**: `zaga share game.zaga` lets others join on their phones and computers. They open an address or
  point the camera at a code, and need nothing installed. Your computer is the meeting place, and no other service is involved.
- **Packages**: `zaga find` shows what others made, `zaga add kit` brings it into your project. The first one, [kit](packages/kit),
  has buttons, menus, missions, a small map and more for games. Every public Zaga project on GitHub works too.
- **An add-on for VS Code**, for those who like to write there.

![The lessons in English and in Burmese](pictures/lessons.png)

![Mango Island, a game written in Zaga](pictures/island.jpg)
![Hill Truck, a game written in Zaga: a truck tows a crate over a hanging bridge](pictures/truck.jpg)
![Lantern Night, a game made with the package kit](pictures/lanterns.jpg)

## How to install

1. Download the file and open it.
2. Press **Install**. It is installed for you only, so no administrator is needed.
3. Open **Zaga Lessons** or **Zaga Editor** from the Start menu or the desktop. A double click on a `.zaga` file opens it in the editor.

You can remove it in Settings → Apps. Windows 11 has everything that is needed.

**If Windows shows a warning:** the installer is not signed, because a signature costs money every year, so Windows says
that it does not know the maker. If your antivirus says that it found something, do not go on: delete the file, and
write to us under Issues what it said. You can check that your file is the one from this page:

```
certutil -hashfile Zaga-0.9.1.msi SHA256
52a4f35567822d44b40807e81ea9e523b59744c72d842ad59767a7f0f2ac2608
```

## In VS Code

![A Zaga program in VS Code, with an explanation of a task](pictures/editor.png)

Install Zaga, then choose **Set up VS Code for Zaga** in the Start menu. If VS Code is not on your computer yet, it asks first and then
lets Windows get it from Microsoft. By hand: [this add-on](https://github.com/zaga-lang/ZAGA/raw/main/download/zaga-vscode-0.9.1.vsix), and in VS Code
Extensions, the three dots, *Install from VSIX*. A double click on the file does not work: Windows opens it with Visual Studio, which is another program.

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

1. [ဒီမှာ download လုပ်ပါ](https://github.com/zaga-lang/ZAGA/raw/main/download/Zaga-0.9.1.msi)။
2. ဖိုင်ကိုဖွင့်ပြီး **Install** နှိပ်ပါ။
3. Start menu ဒါမှမဟုတ် desktop ပေါ်က **Zaga Lessons** (သင်ခန်းစာ) ဒါမှမဟုတ် **Zaga Editor** (ရေးဖို့) ကို ဖွင့်ပါ။ Editor ရဲ့ ခလုတ်တွေကို မြန်မာလို ပြောင်းလို့ရတယ် (More → Language)။

ဒါက စမ်းသပ်ဆဲ version ပါ။ လက်မှတ် (signing) မပါလို့ Windows က သတိပေးနိုင်တယ်။ Antivirus က တစ်ခုခုတွေ့တယ်လို့ ပြောရင်
ရှေ့မဆက်ပါနဲ့။ ဖိုင်ကိုဖျက်ပြီး ဘာပြောလဲ [Issues](https://github.com/zaga-lang/ZAGA/issues) မှာ ရေးပေးပါ။

## Licences

The works of others that Zaga is built with are listed in [LICENSES.txt](LICENSES.txt).
