extends SceneTree

var swt_thread = Thread.new()

func _initialize():
    # Start-up speed: the binary tokenized scripts of PackGDScriptDesktop, when the build made them
    if FileAccess.file_exists("res://scripts.pck"):
        if not ProjectSettings.load_resource_pack("res://scripts.pck", true):
            push_warning("Could not load res://scripts.pck, using the text scripts.")
    # To remake gdscript-start-classes.txt: build with GDScriptGlobalClassAliaser all-lazy, run with this set to the
    # seconds after which the game has loaded and played (e.g. 150); the classes loaded then are written to user://.
    var seconds = OS.get_environment("ALLBINARY_GDSCRIPT_LOADED_CLASSES")
    if seconds != "":
        create_timer(float(seconds)).timeout.connect(write_loaded_classes)
    call_deferred("start_swt")

func write_loaded_classes():
    var names = []
    for file in DirAccess.open("res://scripts").get_files():
        if file.ends_with(".gd") and ResourceLoader.has_cached("res://scripts/" + file):
            names.append(file.trim_suffix(".gd"))
    var out = FileAccess.open("user://loaded_classes.txt", FileAccess.WRITE)
    if out != null:
        out.store_string("\n".join(names) + "\n")
        print("LOADEDCLASSES ", names.size(), " ", ProjectSettings.globalize_path("user://loaded_classes.txt"))

func start_swt():
    if swt_thread.start(run_swt) != OK:
        push_error("Could not start the SWT display thread.")
        quit(1)

func _finalize():
    if swt_thread.is_started():
        swt_thread.wait_to_finish()

func run_swt():
    var host = load("res://scripts/BareMain.gd")
    if host == null or not host.can_instantiate():
        push_error("Could not load the converted SWT desktop host.")
        call_deferred("quit", 1)
        return
    host.main2_7([], "GDGameDesktopMIDlet", "/gd_icon.ico", 1280, 720, false, false)
    var errors = load("res://scripts/JThrowable.gd")
    if errors.pending != null:
        push_error(errors.pending.toString_0())
        call_deferred("quit", 1)
    elif host.shell == null or not host.shell.isDisposed_0():
        push_error("The SWT host returned before closing its shell.")
        call_deferred("quit", 1)
    else:
        call_deferred("quit")