#!/bin/sh
# Installs Zaga on macOS and Linux, for you only. Nobody has to be an administrator.
#   curl -fsSL https://raw.githubusercontent.com/zaga-lang/ZAGA/main/install.sh | sh
# To take it away again, with everything that this brought:
#   curl -fsSL https://raw.githubusercontent.com/zaga-lang/ZAGA/main/install.sh | sh -s remove
set -eu

version=1.2.0
from="${ZAGA_FROM:-https://github.com/zaga-lang/ZAGA/raw/main/download}"
home="${XDG_DATA_HOME:-$HOME/.local/share}/zaga"
bin="$HOME/.local/bin"
apps="${XDG_DATA_HOME:-$HOME/.local/share}/applications"
icons="${XDG_DATA_HOME:-$HOME/.local/share}/icons/hicolor/256x256/apps"
mime="${XDG_DATA_HOME:-$HOME/.local/share}/mime"

say() { printf '%s\n' "$*"; }
stop() { say "$*" >&2; exit 1; }
have() { command -v "$1" >/dev/null 2>&1; }

fresh_lists() { # let the desktop look again
  if have update-desktop-database; then update-desktop-database "$apps" >/dev/null 2>&1 || true; fi
  if have update-mime-database; then update-mime-database "$mime" >/dev/null 2>&1 || true; fi
}

remove() {
  rm -rf "$home"
  if [ -L "$bin/zaga" ]; then rm -f "$bin/zaga"; fi
  rm -f "$apps/zaga-editor.desktop" "$apps/zaga-lessons.desktop" "$icons/zaga-editor.png" "$icons/zaga-lessons.png" "$mime/packages/zaga.xml"
  if [ "$(uname -s)" = Darwin ]; then rm -rf "$HOME/Applications/Zaga Editor.app" "$HOME/Applications/Zaga Lessons.app"; else fresh_lists; fi
  say "Zaga is gone. Your own programs are still where they were."
}

entry() { # a line in the menu of a Linux desktop:  entry file name about command more
  printf '[Desktop Entry]\nType=Application\nName=%s\nComment=%s\nExec=%s\nIcon=%s\nTerminal=false\nCategories=Development;Education;\n%s' "$2" "$3" "$4" "$1" "$5" >"$apps/$1.desktop"
}

app() { # name, id, icon, arguments and starting folder for the Mac launcher
  a="$HOME/Applications/$1.app/Contents"
  rm -rf "$HOME/Applications/$1.app"
  mkdir -p "$a/MacOS" "$a/Resources"
  cp "$home/icons/$3.icns" "$a/Resources/icon.icns"
  # Keep the install path literal when the generated script runs.
  escaped=$(printf '%s\n' "$home" | sed 's/[\\$`"]/\\&/g')
  printf '#!/bin/sh\nbase="%s"\ncd "%s" || exit 1\nexec "$base/zaga" %s\n' "$escaped" "$5" "$4" >"$a/MacOS/run"
  chmod 755 "$a/MacOS/run"
  printf '<?xml version="1.0" encoding="UTF-8"?>\n<!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">\n<plist version="1.0"><dict><key>CFBundleName</key><string>%s</string><key>CFBundleIdentifier</key><string>%s</string><key>CFBundleExecutable</key><string>run</string><key>CFBundleIconFile</key><string>icon</string><key>CFBundlePackageType</key><string>APPL</string><key>CFBundleVersion</key><string>%s</string><key>CFBundleShortVersionString</key><string>%s</string></dict></plist>\n' "$1" "$2" "$version" "$version" >"$a/Info.plist"
}

install() {
  case "$(uname -s)" in
    Darwin) os=mac ;;
    Linux) os=linux ;;
    *) stop "This is for macOS and Linux. For Windows there is an installer: https://github.com/zaga-lang/ZAGA" ;;
  esac
  case "$(uname -m)" in
    x86_64 | amd64) cpu=amd64 ;;
    arm64 | aarch64) cpu=arm64 ;;
    *) stop "Zaga is not made for this kind of computer yet: $(uname -m)" ;;
  esac
  if [ "$os" = mac ] && [ "$(sysctl -n sysctl.proc_translated 2>/dev/null || echo 0)" = 1 ]; then cpu=arm64; fi
  case "$os-$cpu" in
    linux-amd64) hash=9aa1d30704c6e9502ecfc8456b0563bef89f581aa2bc3f3b852f5fd3d9dcc76e ;;
    linux-arm64) hash=acfdc0e08d9cd26e494f354b411341f54499569f249eb81382471e003fabefc9 ;;
    mac-amd64) hash=7b72a01a61236ed4e35c0b27fdefb8baad032484815eed3ab4ff70fba1149c76 ;;
    mac-arm64) hash=c87055b5991f1c26649a224bca485cb3395cf60a3a029ef3884d3528a71de4bb ;;
  esac
  file="zaga-$version-$os-$cpu.tar.gz"
  tmp=$(mktemp -d)
  trap 'rm -rf "$tmp"' EXIT
  say "Getting Zaga $version for $os ($cpu) …"
  if have curl; then curl -fL --progress-bar -o "$tmp/$file" "$from/$file"
  elif have wget; then wget -q -O "$tmp/$file" "$from/$file"
  else stop "curl or wget is needed to get it"; fi || stop "It could not be fetched. Is there a way to the internet?"
  if have sha256sum; then got=$(sha256sum "$tmp/$file"); else got=$(shasum -a 256 "$tmp/$file"); fi
  [ "${got%% *}" = "$hash" ] || stop "This is not the file that it should be, so nothing was installed."
  mkdir -p "$tmp/new" "$(dirname "$home")" "$bin"
  tar -xzf "$tmp/$file" -C "$tmp/new"
  "$tmp/new/zaga/zaga" version >/dev/null 2>&1 || stop "Zaga does not run on this computer. On Linux it needs the usual C library (glibc)."
  rm -rf "$home"
  mv "$tmp/new/zaga" "$home"
  if [ -e "$bin/zaga" ] && [ ! -L "$bin/zaga" ]; then say "There is another program called zaga in $bin, so that one was left alone. Zaga is in $home"
  else ln -sf "$home/zaga" "$bin/zaga"; fi

  if [ "$os" = mac ]; then
    app "Zaga Editor" zaga.editor editor 'edit' '$HOME'
    app "Zaga Lessons" zaga.lessons lessons '"$base/Lessons/Zaga Lessons.zaga"' '$base/Lessons'
    where="your Applications folder ($HOME/Applications)"
  else
    mkdir -p "$apps" "$icons" "$mime/packages"
    cp "$home/icons/editor.png" "$icons/zaga-editor.png"
    cp "$home/icons/lessons.png" "$icons/zaga-lessons.png"
    entry zaga-editor "Zaga Editor" "Write programs in Zaga" "\"$home/zaga\" edit %F" "MimeType=text/x-zaga;
"
    entry zaga-lessons "Zaga Lessons" "Learn Zaga from the first word" "\"$home/zaga\" \"$home/Lessons/Zaga Lessons.zaga\"" "Path=$home/Lessons
"
    printf '<?xml version="1.0" encoding="UTF-8"?>\n<mime-info xmlns="http://www.freedesktop.org/standards/shared-mime-info"><mime-type type="text/x-zaga"><comment>Zaga program</comment><sub-class-of type="text/plain"/><glob pattern="*.zaga"/></mime-type></mime-info>\n' >"$mime/packages/zaga.xml"
    fresh_lists
    if have xdg-mime; then xdg-mime default zaga-editor.desktop text/x-zaga >/dev/null 2>&1 || true; fi
    where="the menu of your desktop"
  fi

  say ""
  say "Zaga $version is ready. Zaga Editor and Zaga Lessons are in $where."
  case ":$PATH:" in
    *":$bin:"*) say "In a terminal, write:  zaga" ;;
    *)
      say "To use it in a terminal, write this once, and then open a new terminal:"
      say ""
      if [ "$os" = mac ]; then say "  echo 'export PATH=\"\$HOME/.local/bin:\$PATH\"' >> ~/.zprofile"; else say "  echo 'export PATH=\"\$HOME/.local/bin:\$PATH\"' >> ~/.profile"; fi ;;
  esac
}

case "${1:-install}" in # everything is above, so a download that breaks off does nothing
  install) install ;;
  remove) remove ;;
  *) stop "install.sh knows  install  and  remove" ;;
esac
