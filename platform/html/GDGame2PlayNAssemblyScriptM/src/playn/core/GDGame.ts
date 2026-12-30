// PlayN Canvas bindings for GDGame's MIDlet and shared motion recognizer.
@global export class GDGame extends GDGameMIDlet implements PlayN2InputInterface {
    private motion: AllMotionRecognizer = new AllMotionRecognizer().jinit_AllMotionRecognizer_0();

    jclassName(): string { return "playn.core.GDGame"; }

    jinit_GDGame_0(): GDGame {
        super.jinit_GDGameMIDlet_1(GDGameClientInformationInterfaceFactory.getFactoryInstance());
        const gestures = this.motion.getMotionGestureRecognizer()!.getMotionGesturesHandler()!;
        gestures.addListenerInterface(new GameMotionGestureListener().jinit_GameMotionGestureListener_1(MotionGestureReceiveInterfaceFactory.getInstance()));
        gestures.addListenerInterface(new GDGameMotionGestureListener().jinit_GDGameMotionGestureListener_0());
        PlayN2InputConnector.getInstance().init(this);
        new DefaultGameInitializationListener().jinit_DefaultGameInitializationListener_0();
        return this;
    }

    init(): void {
        const features = Features.getInstance()!;
        const graphics = GraphicsFeatureFactory.getInstance()!;
        const settings = GameFeatureFactory.getInstance()!;
        const input = InputFeatureFactory.getInstance()!;
        const sensors = SensorFeatureFactory.getInstance()!;
        features.removeDefault(sensors.ORIENTATION_SENSORS);
        features.addDefault(sensors.NO_ORIENTATION);
        features.addDefault(graphics.IMAGE_GRAPHICS);
        features.addDefault(graphics.SPRITE_FULL_GRAPHICS);
        features.addDefault(settings.HEALTH_BARS);
        features.addDefault(settings.DAMAGE_FLOATERS);
        features.addDefault(settings.DROPPED_ITEMS);
        features.addDefault(settings.SOUND);
        features.addDefault(input.MULTI_KEY_PRESS);
        features.addDefault(input.REMOVE_DUPLICATE_KEY_PRESSES);
        const config = GameConfigurationCentral.getInstance()!;
        const numbers = SmallIntegerSingletonFactory.getInstance()!;
        config.VIBRATION!.setDefaultValue(numbers.getAt(0));
        config.VIBRATION!.setDefault();
        config.SPEED_CHALLENGE_LEVEL!.setDefaultValue(numbers.getAt(4));
        config.SPEED_CHALLENGE_LEVEL!.setDefault();
        config.SPEED!.setDefaultValue(numbers.getAt(9));
        config.SPEED!.setDefault();
        config.PLAYER_INPUT_WAIT!.setDefaultValue(numbers.getAt(0));
        config.PLAYER_INPUT_WAIT!.setDefault();
        config.SCALE!.setDefaultValue(numbers.getAt(3));
        config.SCALE!.setDefault();
    }

    stopAll(): void {
        new Sounds().jinit_Sounds_1(EarlySoundsFactory.getInstance()).stopAll();
        new Sounds().jinit_Sounds_1(GDGameSoundsFactory.getInstance()).stopAll();
    }

    private keyCode(event: KeyEvent | null): i32 {
        return PlayNToAllBinaryKeyInputUtil.getInstance()!.PLAYN_KEY_ORDINAL_TO_CANVAS_KEY![event!.key!.ordinal()];
    }

    onKeyDown(event: KeyEvent | null): void {
        const key = this.keyCode(event);
        if (key != -1) this.getCurrentDisplayable()!.keyPressed(key);
    }

    onKeyUp(event: KeyEvent | null): void {
        const key = this.keyCode(event);
        if (key != -1) this.getCurrentDisplayable()!.keyReleased(key);
    }

    onPointerStart(e: PointerEvent2D | null): void {
        this.motion.processStartMotionEvent(i32(e!.x()), i32(e!.y()), 0, 0);
    }

    onPointerDrag(e: PointerEvent2D | null): void {
        this.motion.processDraggedMotionEvent(i32(e!.x()), i32(e!.y()), 0, 0);
    }

    onPointerEnd(e: PointerEvent2D | null): void {
        this.motion.processEndMotionEvent(i32(e!.x()), i32(e!.y()), 0, 0);
    }
}
