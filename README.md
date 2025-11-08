Pixel Dungeon
=============

Traditional roguelike game with pixel-art graphics and simple interface.

Pixel Dungeon on GooglePlay:
https://play.google.com/store/apps/details?id=com.watabou.pixeldungeon

Official web-site:
http://pixeldungeon.watabou.ru/

Developer's blog:
http://pixeldungeon.tumblr.com/

## Building the Project

This project has been modernized to work with current Android development tools.

### Prerequisites
- Android Studio (latest version recommended)
- JDK 8 or higher
- Android SDK with API level 34

### Build Instructions

The PD-classes library (https://github.com/watabou/PD-classes) has been integrated into the project source.

To build the project:

```bash
./gradlew build
```

To build and install on a connected device:

```bash
./gradlew installDebug
```

### Claude Code Integration

This project includes Claude Code session hooks for automatic environment setup in web-based development sessions. The hooks are located in `.claude/hooks/` and will automatically configure the build environment when you start a new Claude Code web session.
