extends Node
# The exported game's main scene (main.tscn): an exported Godot template has no --script or --path, so the start of
# desktop.gd is done here. desktop.gd stays the entry of the editor binary run (--path ... --script res://desktop.gd).

var swt_thread = Thread.new()

func _ready():
    call_deferred("start_swt")

func start_swt():
    if swt_thread.start(run_swt) != OK:
        push_error("Could not start the SWT display thread.")
        get_tree().quit(1)

func _exit_tree():
    if swt_thread.is_started():
        swt_thread.wait_to_finish()

func quit_game(code):
    get_tree().quit(code)

func run_swt():
    var host = load("res://scripts/BareMain.gd")
    if host == null or not host.can_instantiate():
        push_error("Could not load the converted SWT desktop host.")
        call_deferred("quit_game", 1)
        return
    host.main2_7([], "GDGameDesktopMIDlet", "/gd_icon.ico", 1280, 720, false, false)
    var errors = load("res://scripts/JThrowable.gd")
    if errors.pending != null:
        push_error(errors.pending.toString_0())
        call_deferred("quit_game", 1)
    elif host.shell == null or not host.shell.isDisposed_0():
        push_error("The SWT host returned before closing its shell.")
        call_deferred("quit_game", 1)
    else:
        call_deferred("quit_game", 0)
