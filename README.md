# Silverskin Splash — Spinning Disc Loader

A tiny skin window with a spinning disc and a black progress bar that fills with Plasma's real loading stages.

![screenshot-1-splash.png](screenshots/screenshot-1-splash.png)

![animated preview](screenshots/screenshot-2-animated.gif)

Part of **[Silverskin](https://github.com/numbpill3d/silverskin)**, an early-2000s white-skin suite for KDE Plasma 6.

The Silverskin splash screen. A small white skin window sits on a pale chrome backdrop. Inside, a silver disc spins, a white glint runs along a black progress bar, and six dots fill one per stage as Plasma loads.

  • Driven by Plasma's real start-up stages, not a fake timer.
  • Pure QML with no images or fonts, so it is tiny and sharp at any resolution, from 1080p to 4K.
  • The animation is shown in the GIF.

Preview it any time: ksplashqml com.scorn.silverskin.splash --test

Tested on Plasma 6.8 (Wayland, Arch Linux). Made for Plasma 6; it will not load on Plasma 5.

## Install

System Settings → Colors & Themes → Splash Screen → Get New… → "Silverskin".
By hand: kpackagetool6 -t Plasma/LookAndFeel -i silverskin-splash-1.0.tar.gz

Release archive: see [Releases](https://github.com/numbpill3d/silverskin-splash/releases).

## More screenshots

![screenshot-2-animated.gif](screenshots/screenshot-2-animated.gif)
![screenshot-3-closeup.png](screenshots/screenshot-3-closeup.png)

## The Silverskin Suite

Every part is its own upload, so you can take the whole look or just the pieces you like.
  • Global Theme ........ https://github.com/numbpill3d/silverskin-global
  • Plasma Style ........ https://github.com/numbpill3d/silverskin-plasma
  • Window Decorations .. https://github.com/numbpill3d/silverskin-aurorae
  • Colors .............. https://github.com/numbpill3d/silverskin-colors
  • Kvantum ............. https://github.com/numbpill3d/silverskin-kvantum
  • Icons ............... https://github.com/numbpill3d/silverskin-icons
  • Cursors ............. https://github.com/numbpill3d/silverskin-cursors
  • Login Screen (SDDM) . https://github.com/numbpill3d/silverskin-sddm
  • Splash Screen ....... https://github.com/numbpill3d/silverskin-splash
  • Konsole and kitty ... https://github.com/numbpill3d/silverskin-terminal
  • Wallpaper ........... https://github.com/numbpill3d/silverskin-wallpaper
  • Player widget ....... https://github.com/numbpill3d/silverskin-player
  • Meter widget ........ https://github.com/numbpill3d/silverskin-meter
  • Boot splash ......... https://github.com/numbpill3d/silverskin-plymouth
Everything, plus matching vim, btop, Halloy and Spotify (spicetify) skins and the build scripts: https://github.com/numbpill3d/silverskin

## Changelog

- 1.0: first release.

## License

GPL-3.0-or-later. Made by splicer scorn (voidrane).
