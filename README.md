<img src="pictures/zaga.png" width="72" alt="">

# Zaga

A small programming language that reads like plain words, with lessons that start from zero.
You can write it in English, or in 26 other human languages.

**[Download for Windows](https://github.com/zaga-lang/ZAGA/raw/main/download/Zaga-1.2.1.msi)** (version 1.2.1, 43 MB, 64-bit)

**macOS and Linux:** write this in a terminal. It installs Zaga for you only:

```
curl -fsSL https://raw.githubusercontent.com/zaga-lang/ZAGA/main/install.sh | sh
```

**Already using 1.1.1 on macOS or Linux?** If Zaga Lessons closes on startup, run the command above again to update its shortcut.
Save any work you put inside the installation folder elsewhere first. If you used the Debian package, install
[the updated package](https://github.com/zaga-lang/ZAGA/raw/main/download/zaga-1.2.1-1-amd64.deb) instead.

**[Web3 for Zaga](packages/web3/README.md)** is available for native Zaga 1.2.1.
Run `zaga add web3` in your project to read Ethereum and compatible networks.
Check balances, inspect transactions and look up NFT owners without connecting a wallet.
The package cannot sign or send transactions.

**New in 1.2.1** — [Existing programs can use hybrid key exchange](GUIDE.md#automatic-protection-for-existing-programs)
without code changes. Run your `.zaga` files with Zaga 1.2.1. For HTTPS, secure WebSockets and mail over TLS,
the native runtime offers hybrid ML-KEM and remembers services that accept it while the program runs.
Servers without hybrid support can still use ordinary TLS on first contact.

To require hybrid TLS from the first connection, run `zaga --require-pq old.zaga`.
Rebuild standalone programs with `zaga build old.zaga` to include the new runtime.

You can also [encrypt and sign messages](GUIDE.md#private-messages-and-signed-text) with hybrid ML-KEM-768
and X25519 encryption and ML-DSA-65 signatures. Use `web.secure` for individual HTTPS requests that require hybrid key exchange.

All 39 lessons are now available in all 27 languages. Choose a language for the explanations
and another for the code. For example, you can read in Burmese and write your first program in Arabic.
You can switch languages at any time and keep your progress.

The full course now includes Arabic, Bengali, Dutch, Filipino, German, Italian, Malay, Persian, Polish, Russian,
Swahili, Tamil, Turkish, Ukrainian and Urdu. The five short practice exercises in each of these languages are still available.

[Download checksums](download/SHA256SUMS-1.2.1.txt) cover the Windows installer, the VS Code add-on and the Linux and macOS downloads.

> Zaga 1.x keeps the [1.0 language rules](SPEC.md). We tested the editor and engine on Windows.
> For 1.2.1 we checked the Linux and macOS packages on Windows. We last tested the editor and lessons on Ubuntu and macOS with 1.2.0 on both x64 and ARM64.
> [Report an issue](https://github.com/zaga-lang/ZAGA/issues) or [download the previous Windows version](https://github.com/zaga-lang/ZAGA/raw/main/download/Zaga-1.2.0.msi).

![Zaga Editor: a program, what it says, and the words that can come next](pictures/zaga-editor.png)

## What you get

- **Zaga Editor**: a window for writing programs. It shows mistakes while you type, completes and explains words, and runs the
  program with one button. Its buttons speak 27 languages, and it needs no internet and no other program.
  It also goes through a program **line by line** and shows what every name holds, gives a name a new one everywhere (F2), and
  shows **where the time goes** in a slow program.
- **[Window designer](GUIDE.md#design-a-window)** lets you drag fields and buttons into place, preview the code and export a new project.
- **Notebooks**: text with Zaga in between, run part by part, with tables, charts and pictures below each part, in Zaga Editor and VS Code.
- **Kinds when you want them**: `list of number`, `number or nothing`, `must` in types, and `zaga check --strict` for a whole project.
- **Flows**: tasks that `produce` their values one at a time, even without end.
- **Tests that show what they miss** (`zaga test --cover`), and **a page that explains a project** from its comments (`zaga doc`).
- **C libraries in one step**: `zaga bind sqlite3.h` writes a Zaga file with a task for each function.
- **An AI helper** that answers questions about your program and writes Zaga for you, with the service you choose (Gemini, OpenAI,
  or Ollama on your own computer). Zaga checks every line it writes before you see it.
- **Zaga Lessons**: a program with 39 lessons, from the first word to hard tests and the tools of large projects. It opens in its own window and works
  without the internet. Choose **Explanations** and **Code** separately from the same 27 languages.
- **Zaga**: the language itself, with a guide and examples. Type `zaga` in a terminal, or open it from the Start menu.
- **Programs for every day**: windows with buttons, fields, tables and charts, without any HTML; Excel, PDF, pictures, mail, zip and SQL;
  web pages and services; all cores of the computer at once; libraries written in other languages.
- **Models that learn**, on your own computer: from a table, from pictures, or from a text, in three lines; a graphics card helps the larger ones.
- **Apps for Android phones**: `zaga build notes.zaga phone` makes an .apk with your program inside.
- **Unreal Engine**: the [unreal package](packages/unreal) connects to the editor. Version 0.1.1 was tested by reading the actor list on Unreal Engine 5.8.4 and 5.9.0.
- **3D pictures like a film**: car paint that mirrors the sky, metal, clouds, light that spills over and the blur of speed.
- **Games in 2D and 3D**: models from Blender with their moves, physics, cars, ropes and doors on hinges, large worlds, music,
  keyboard, mouse, touch and game controllers. The games in the pictures below were made with it; they are not part of the download.
- **Playing together**: `zaga share game.zaga` lets others join on their phones and computers. They open an address or
  point the camera at a code, and need nothing installed. Your computer is the meeting place, and no other service is involved.
- **Packages**: `zaga find` shows what others made, `zaga add kit` brings it into your project. [kit](packages/kit)
  has buttons, menus, missions and a small map for games, [ai](packages/ai) asks an AI service, [stats](packages/stats) finds out what
  numbers have to tell, [api](packages/api) talks to web services, [cli](packages/cli) reads command-line options, [log](packages/log)
  writes down what a program does, [table](packages/table) works with tables of data (read, keep, sort, group, join, save),
  [chart](packages/chart) saves charts as pictures, and [telegram](packages/telegram) and [discord](packages/discord) make bots.
  Every public Zaga project on GitHub works too.
- **An add-on for VS Code**, for those who like to write there, with a debugger: red dots where the program stops, and every name it holds.

![Line by line: the program waits, and the values are on the right](pictures/line-by-line.png)

![Money book, an example with buttons, a table and a chart, written in 62 lines](pictures/money.png)

![The lessons in English and in Burmese](pictures/lessons.png)

![Mango Island, a game written in Zaga](pictures/island.jpg)
![Hill Truck, a game written in Zaga: a truck tows a crate over a hanging bridge](pictures/truck.jpg)
![Lantern Night, a game made with the package kit](pictures/lanterns.jpg)

## How to install

1. Download the file and open it.
2. Press **Install**. It is installed for you only, so no administrator is needed.
3. Open **Zaga Lessons** or **Zaga Editor** from the Start menu or the desktop. A double click on a `.zaga` file opens it in the editor.

You can remove it in Settings → Apps. Windows 11 has everything that is needed.

On Debian, Ubuntu and their relatives there is also [a .deb file](https://github.com/zaga-lang/ZAGA/raw/main/download/zaga-1.2.1-1-amd64.deb) to open.
On macOS and Linux the windows are those of Chrome, Edge or Chromium; without one of them, your web browser opens. To take Zaga away again
there: `curl -fsSL https://raw.githubusercontent.com/zaga-lang/ZAGA/main/install.sh | sh -s remove`

**If Windows shows a warning:** the installer is not signed, because a signature costs money every year, so Windows says
that it does not know the maker. If your antivirus says that it found something, do not go on: delete the file, and
write to us under Issues what it said. You can check that your file is the one from this page:

```
certutil -hashfile Zaga-1.2.1.msi SHA256
008f5264ddbc5eebc1b74e625a05e2e442c7eb77dc39e7ee1bc417955e648d36
```

## In VS Code

![A Zaga program in VS Code, with an explanation of a task](pictures/editor.png)

Install Zaga, then choose **Set up VS Code for Zaga** in the Start menu. If VS Code is not on your computer yet, it asks first and then
lets Windows get it from Microsoft. By hand: [this add-on](https://github.com/zaga-lang/ZAGA/raw/main/download/zaga-vscode-1.2.1.vsix), and in VS Code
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

The whole language is in the [guide](GUIDE.md), and every rule exactly in [SPEC.md](SPEC.md).

## မြန်မာလို

Zaga (စကား) က စကားပြောသလို ရေးရတဲ့ programming language ပါ။ မြန်မာလိုလည်း ရေးလို့ရတယ်။

**[Web3](packages/web3/README.md)** ကို ထည့်ဖို့ project ဖိုင်တွဲထဲမှာ `zaga add web3` လို့ ရိုက်ပါ။ Ethereum ကွန်ရက်ပေါ်က လက်ကျန်၊ ငွေလွှဲမှတ်တမ်းနဲ့ NFT ပိုင်ရှင်ကို wallet ချိတ်စရာမလိုဘဲ ဖတ်နိုင်ပါတယ်။ ငွေလွှဲတာနဲ့ လက်မှတ်ထိုးတာ မပါပါဘူး။

1. [ဒီမှာ download လုပ်ပါ](https://github.com/zaga-lang/ZAGA/raw/main/download/Zaga-1.2.1.msi)။
2. ဖိုင်ကိုဖွင့်ပြီး **Install** နှိပ်ပါ။
3. Start menu ဒါမှမဟုတ် desktop ပေါ်က **Zaga Lessons** (သင်ခန်းစာ) ဒါမှမဟုတ် **Zaga Editor** (ရေးဖို့) ကို ဖွင့်ပါ။ Editor ရဲ့ ခလုတ်တွေကို မြန်မာလို ပြောင်းလို့ရတယ် (More → Language)။

**Zaga 1.2.1** နဲ့ `.zaga` ဖိုင်အဟောင်းတွေကို ကုဒ်မပြင်ဘဲ ပြန်ဖွင့်နိုင်ပါတယ်။ ဆာဗာက ပံ့ပိုးရင် HTTPS၊ လုံခြုံတဲ့ WebSocket နဲ့ TLS သုံးတဲ့ အီးမေးလ် ချိတ်ဆက်မှုတွေမှာ [Hybrid ML-KEM](GUIDE.md#automatic-protection-for-existing-programs) ကို အလိုအလျောက် သုံးပေးပါတယ်။

ပထမအကြိမ် ချိတ်ဆက်တာကစပြီး Hybrid TLS မဖြစ်မနေသုံးဖို့ `zaga --require-pq old.zaga` နဲ့ ဖွင့်ပါ။ သီးသန့်သုံးတဲ့ `.exe` အဟောင်းတွေကို `zaga build old.zaga` နဲ့ ပြန်ဆောက်ပါ။ [စာဝှက်နဲ့ ဒစ်ဂျစ်တယ်လက်မှတ် နမူနာတွေ](GUIDE.md#private-messages-and-signed-text) ကိုလည်း ကြည့်နိုင်ပါတယ်။

ဘာသာစကား ၂၇ မျိုးလုံးနဲ့ သင်ခန်းစာ ၃၉ ခုစီ သင်နိုင်ပါပြီ။ **Explanations** မှာ ရှင်းလင်းချက်ဖတ်မယ့် ဘာသာစကားကို ရွေးပြီး **Code** မှာ ပရိုဂရမ်ရေးမယ့် ဘာသာစကားကို သီးခြားရွေးနိုင်ပါတယ်။ ဘာသာစကား ပြောင်းလိုက်ရင်လည်း သင်ပြီးသားမှတ်တမ်း ဆက်ရှိပါတယ်။

**Designer** နဲ့ ဝင်းဒိုးပုံစံဆွဲပြီး Zaga program ထုတ်နိုင်ပါပြီ။ **AI Agent** ကလည်း ဖောင်ပုံစံ ရေးဆွဲပေးနိုင်ပါတယ်။

1.0 အတွက်ရေးထားတဲ့ ပရိုဂရမ်တွေက 1.x အားလုံးမှာ ဆက်အလုပ်လုပ်မယ်လို့ ကတိပေးထားတယ်။ လက်မှတ် (signing) မပါလို့ Windows က သတိပေးနိုင်တယ်။ Antivirus က တစ်ခုခုတွေ့တယ်လို့ ပြောရင်
ရှေ့မဆက်ပါနဲ့။ ဖိုင်ကိုဖျက်ပြီး ဘာပြောလဲ [Issues](https://github.com/zaga-lang/ZAGA/issues) မှာ ရေးပေးပါ။

## Licences

The works of others that Zaga is built with are listed in [LICENSES.txt](LICENSES.txt).
