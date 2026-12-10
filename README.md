# rotation-cube-openxr

A minimal Godot 4 project that renders a rotating cube to an OpenXR headset **without any window or display server**,
launched from a plain TTY.

## Status

Verified working:

- Environment: Linux TTY (no X11 / Wayland session)
- Engine: Godot 4.7.2 stable, patched with [`patches/godot-4.7-windowless-headless.patch`](patches/godot-4.7-windowless-headless.patch)
- XR runtime: [WiVRn](https://github.com/WiVRn/WiVRn)
- Headset: Meta Quest 3

The rotating cube is streamed from the TTY to the Quest 3 through WiVRn.

## How it works

Stock Godot's `headless` display server uses the dummy rasterizer, so nothing is actually rendered. The patch in
`patches/` extends it with a `vulkan` rendering driver:

- It creates a Vulkan rendering context that requests no surface extension and creates no surface, so no window system
  is needed.
- It initializes a real `RenderingDevice` and makes `RendererCompositorRD` the current compositor.
- Blitting to the screen and drawing the boot image are skipped, because there is no screen to present to.

OpenXR (WiVRn) then receives the rendered XR swapchain images as usual.

`main.gd` finds the `OpenXR` interface, disables vsync (there is nothing to present to) and enables `use_xr` on the
main viewport. `cube.gd` rotates the cube.

## Requirements

- Nix with flakes enabled (the development shell provides the patched Godot and `just`)
- A running WiVRn server connected to the headset, with WiVRn set as the active OpenXR runtime

## Usage

Enter the development shell (automatically with direnv, or manually):

```sh
nix develop
```

Start WiVRn and connect the headset, then, from a TTY:

```sh
just run
```

This runs:

```sh
godot --display-driver headless --rendering-driver vulkan --xr-mode on
```

If OpenXR cannot be initialized, the project prints an error and exits with status 1.

## Notes

- The patch targets Godot 4.7 and is applied through `overrideAttrs` in `flake.nix`.
- Only the WiVRn + Quest 3 combination has been tested.
