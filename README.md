# Wpet · a pixel cat for Wayland

![Wpet, a ginger pixel cat in a teal scarf, walking across the Maré Wayland desktop and taking a nap on the wallpaper](docs/wpet-mare.gif)

Wpet is an animated Linux desktop pet written in [Blood](https://blood-lang.org/) with [blood-wayland](https://github.com/Levi1Queda/blood-wayland). A tiny cat wanders over your windows, naps when it stops and purrs when you click it. Above, Wpet walks across the [Ondas profile](https://github.com/Levi1Queda/mare/tree/main/rice/ondas) for the [Maré](https://github.com/Levi1Queda/mare) compositor. On your desktop the cat is transparent around the edges.

[Download for Linux x86-64](https://github.com/Levi1Queda/Wpet/releases/latest) · [Project page](https://levi1queda.github.io/Wpet/) · [Source](app/)

## Run

On Linux x86-64 with a Wayland session, glibc and libwayland-client, download the release executable, then run it from your terminal.

```sh
chmod +x wpet
./wpet
```

Wpet uses the first suitable output and the wlr-layer-shell protocol for its overlay. Tested on [Maré](https://github.com/Levi1Queda/mare). On compositors without layer-shell it opens a regular xdg-shell window. Use `--window` to force that mode.

## Play

- **Left drag** picks up the cat. Scroll up over it to switch to chase mode, or down to restore dragging.
- **Right click** shows hearts and a speech bubble. **Middle click** toggles wandering. A stationary cat eventually curls up to sleep.
- **Hold middle and click right** to quit. Ctrl+C in the launching terminal also works.
- **Window mode** accepts F for chase, S for stay, Space for affection and Q or Escape to quit. These use physical US key positions while focused.

On the desktop the cat follows during a held left click. Inside its own window it can follow freely. The overlay leaves the keyboard with your application and receives pointer events only in a small area around the cat.

```sh
./wpet --midnight --stay    # dark coat, stay put
./wpet --chase              # follow while dragging
./wpet --pass-through       # let every click reach the desktop
./wpet --window --chase     # follow inside a window
```

## Build from source

Use Blood 0.0.23, Clang 16+, Bash, Git, pkg-config, libwayland development files and wayland-protocols. The build fetches [blood-wayland v0.1.3](https://github.com/Levi1Queda/blood-wayland/releases/tag/v0.1.3) and checks its commit before generating the client bindings. Set `BLOOD_WAYLAND` to an existing checkout of that tag for an offline build.

```sh
git clone https://github.com/Levi1Queda/Wpet.git
cd Wpet
./build.sh --test
./wpet --once
```

`--once` waits for a compositor frame callback and exits. `./smoke.sh` tests the window fallback on an isolated Cage output with Pixman.

## Inside Wpet

The [Wayland client](app/main.blood) uses generated protocol calls, an ARGB8888 swapchain and a 144 × 120 overlay surface. Wpet moves the surface with layer margins. The SDK checks buffer releases before reusing memory. [Behavior](app/pet.blood) and [pixel art](app/art.blood) live in Blood, so you can change the coat, poses or speech without an asset converter.

Inspired by [uint23/xpet](https://github.com/uint23/xpet) for X11. Wpet has its own implementation and original artwork. [MIT license](LICENSE). The [layer-shell protocol XML](protocols/wlr-layer-shell-unstable-v1.xml) comes from [wlr-protocols](https://github.com/swaywm/wlr-protocols/blob/b010a03648b88d143236de193bddbfea0c08bc84/unstable/wlr-layer-shell-unstable-v1.xml) and carries its own license.
