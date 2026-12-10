extends Node3D
## Initializes OpenXR and routes the main viewport to the headset.


func _ready() -> void:
	var xr_interface: XRInterface = XRServer.find_interface("OpenXR")
	if xr_interface == null or not xr_interface.is_initialized():
		push_error("OpenXR is not initialized. Is the XR runtime (WiVRn) running?")
		get_tree().quit(1)
		return

	# Without a window there is nothing to present to, so never wait for vsync.
	DisplayServer.window_set_vsync_mode(DisplayServer.VSYNC_DISABLED)
	get_viewport().use_xr = true
	print("OpenXR initialized, rendering to the headset.")
