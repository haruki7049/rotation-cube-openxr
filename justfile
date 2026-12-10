# Run the game windowless on a TTY and stream it to the headset via the
# already running OpenXR runtime (WiVRn).
run:
    godot --display-driver headless --rendering-driver vulkan --xr-mode on
