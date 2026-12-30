# KakaoTalk with Pretendard in Bottles on Ubuntu 24.04

This records the working GNOME Wayland setup on this Intel laptop. Bottles uses its own Soda runner and stores the bottle separately from `~/.wine`. No system WineHQ installation is required.

## 1. Install Bottles

Follow the [Ubuntu Flatpak setup](https://flathub.org/en/setup/Ubuntu) and install [Bottles](https://flathub.org/apps/com.usebottles.bottles) for the current user.

```bash
sudo apt update
sudo apt install flatpak curl unzip desktop-file-utils
flatpak remote-add --user --if-not-exists flathub https://dl.flathub.org/repo/flathub.flatpakrepo
flatpak install --user flathub com.usebottles.bottles
flatpak run com.usebottles.bottles
```

Let Bottles finish its first-run downloads. Create an **Application** bottle named exactly **KakaoTalk**. The commands below use this name.

| Setting | Working value |
| --- | --- |
| Architecture and Windows version | win64, Windows 10 |
| Runner | soda-11.0-10 |
| DXVK | Enabled, 3.1.1 |
| VKD3D | Enabled, vkd3d-proton-3.1 |
| Native Wine Wayland | Off (XWayland) |
| Custom environment variables | None |

These are the recorded versions. We didn't isolate what stopped the flickering. The working setup required no switch to an Xorg session or custom Qt flags.

## 2. Install KakaoTalk

Download the Windows installer from [Kakao](https://www.kakaocorp.com/page/service/service/KakaoTalk). In **Bottles → KakaoTalk → Run Executable**, select `~/Downloads/KakaoTalk_Setup.exe` and complete setup. Check the program name with:

```bash
flatpak run --command=bottles-cli com.usebottles.bottles programs -b KakaoTalk
```

On this machine it listed `KakaoTalkUI`. The executable is under `drive_c/users/jw/AppData/Local/Programs/Kakao/KakaoTalk/bin/KakaoTalkUI.exe`.

## 3. Install official Pretendard

Exit KakaoTalk from the tray and stop the KakaoTalk bottle before installing fonts. This lets the next session discover the new files. The following downloads [Pretendard 1.3.9](https://github.com/orioncactus/pretendard/releases/tag/v1.3.9), verifies the archive, and installs all nine static TrueType weights into this bottle only.

```bash
(
  set -eu
  fonts="$HOME/.var/app/com.usebottles.bottles/data/bottles/bottles/KakaoTalk/drive_c/windows/Fonts"
  test -d "$fonts"
  tmp=$(mktemp -d)
  trap 'rm -rf "$tmp"' EXIT
  cd "$tmp"
  curl -fL -o Pretendard.zip https://github.com/orioncactus/pretendard/releases/download/v1.3.9/Pretendard-1.3.9.zip
  echo '04be351a74d6bf7d60c480a3087e51d185485d35a52023142af1df19eb8c428a  Pretendard.zip' | sha256sum -c -
  unzip -q Pretendard.zip 'public/static/alternative/Pretendard-*.ttf'
  set -- public/static/alternative/Pretendard-*.ttf
  test "$#" -eq 9
  install -m 0644 "$@" "$fonts/"
)
```

Reopen KakaoTalk and look for **Pretendard** under **Settings → Screen → Font**. Select it and check a chat with Korean text and emoji, for example `한글 가나다 ☺ ❤️ 😀 😂 👍 🎉`.

The working bottle also retained **Pretendard Winemoji** and its registry entry from an earlier attempt. That variant alone didn't appear in KakaoTalk's list at first. We added the nine official fonts without manual registry edits for those files. The user reported success afterward. We didn't separately verify emoji coverage with only the official family installed. See the [original Wine guide](wine-kakaotalk-pretendard.md) for the Winemoji background. Its commands target a different prefix.

## 4. Add the GNOME shortcut

First check that the registered program launches through Bottles:

```bash
flatpak run --command=bottles-cli com.usebottles.bottles run -b KakaoTalk -p KakaoTalkUI
```

Create the user launcher with the icon Bottles extracted:

```bash
mkdir -p "$HOME/.local/share/applications"
launcher="$HOME/.local/share/applications/kakaotalk-bottles.desktop"
cat > "$launcher" <<EOF
[Desktop Entry]
Type=Application
Name=KakaoTalk
Keywords=카카오톡;Kakao;Bottles;
Exec=/usr/bin/flatpak run --command=bottles-cli com.usebottles.bottles run -b KakaoTalk -p KakaoTalkUI
Icon=$HOME/.var/app/com.usebottles.bottles/data/bottles/bottles/KakaoTalk/icons/KakaoTalkUI.png
Terminal=false
StartupWMClass=kakaotalkui.exe
Categories=Network;InstantMessaging;
EOF
desktop-file-validate "$launcher"
```

Press **Super**, search for **KakaoTalk**, and pin it to the dash if desired.
