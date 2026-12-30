// Generated Code Do Not Modify
// import org.allbinary.logic.communication.log.LogUtil
// import org.allbinary.data.resource.ResourceUtil
// import org.allbinary.game.canvas.GDGameSoftwareInfo
// import org.allbinary.game.configuration.GameConfigurationCentral
// import org.allbinary.game.configuration.feature.Features
// import org.allbinary.game.configuration.feature.GameFeatureFactory
// import org.allbinary.game.configuration.feature.GraphicsFeatureFactory
// import org.allbinary.game.configuration.feature.InputFeatureFactory
// import org.allbinary.game.configuration.feature.SensorFeatureFactory
// import org.allbinary.input.motion.AllMotionRecognizer
// import org.allbinary.input.motion.gesture.observer.BasicMotionGesturesHandler
// import org.allbinary.input.motion.gesture.observer.GDGameMotionGestureListener
// import org.allbinary.input.motion.gesture.observer.MotionGestureReceiveInterfaceFactory
// import org.allbinary.logic.math.SmallIntegerSingletonFactory
// import org.allbinary.media.audio.EarlySoundsFactory
// import org.allbinary.media.audio.Sounds
// import org.allbinary.game.init.DefaultGameInitializationListener
// import org.allbinary.input.motion.gesture.observer.GameMotionGestureListener
// import org.allbinary.logic.system.security.licensing.GDGameClientInformationInterfaceFactory
// import org.allbinary.media.audio.GDGameSoundsFactory
// import org.microemu.app.MidletJOGLInterface

@global export class GDGameDesktopMIDlet extends GDGameMIDlet implements MidletJOGLInterface {

    jclassName(): string {
        return "GDGameDesktopMIDlet";
    }
    DEVICE_ID_GDGameDesktopMIDlet: i32 = 0;
    motionRecognizer_GDGameDesktopMIDlet: AllMotionRecognizer | null = null;
    dragged_GDGameDesktopMIDlet: bool = false;

    jfields_GDGameDesktopMIDlet(): void {
    this.DEVICE_ID_GDGameDesktopMIDlet = 0;
    this.motionRecognizer_GDGameDesktopMIDlet = new AllMotionRecognizer().jinit_AllMotionRecognizer_0();
    this.dragged_GDGameDesktopMIDlet = false;
    }
    

    jinit_GDGameDesktopMIDlet_0(): GDGameDesktopMIDlet {
        if (JThrowable.pending !== null) return this;
        super.jinit_GDGameMIDlet_1(GDGameClientInformationInterfaceFactory.getFactoryInstance());
        this.jfields_GDGameDesktopMIDlet(); if (JThrowable.pending !== null) return this;
        GDGameSoftwareInfo.setTempClientInformation(jnp(GDGameClientInformationInterfaceFactory.getFactoryInstance()).getInstance()); if (JThrowable.pending !== null) return this;
        let motionGesturesHandler: BasicMotionGesturesHandler | null = jnp(this.motionRecognizer_GDGameDesktopMIDlet!.getMotionGestureRecognizer()).getMotionGesturesHandler(); if (JThrowable.pending !== null) return this;
        motionGesturesHandler!.addListenerInterface(new GameMotionGestureListener().jinit_GameMotionGestureListener_1(MotionGestureReceiveInterfaceFactory.getInstance())); if (JThrowable.pending !== null) return this;
        motionGesturesHandler!.addListenerInterface(new GDGameMotionGestureListener().jinit_GDGameMotionGestureListener_0()); if (JThrowable.pending !== null) return this;
        new DefaultGameInitializationListener().jinit_DefaultGameInitializationListener_0(); if (JThrowable.pending !== null) return this;
        return this;
    }
    

    init(): void {
        if (JThrowable.pending !== null) return;
        do {
            let logUtil: LogUtil | null = LogUtil.getInstance(); if (JThrowable.pending !== null) break;
            jnn(logUtil).putF(jnn(this.commonStrings).START, this, jnn(this.commonStrings).INIT); if (JThrowable.pending !== null) break;
            jnn(ResourceUtil.getInstance()).setClassLoader(jnn(JObject.jclassOf(this)).getClassLoader()); if (JThrowable.pending !== null) break;
            let features: Features | null = Features.getInstance(); if (JThrowable.pending !== null) break;
            let gameFeatureFactory: GameFeatureFactory | null = GameFeatureFactory.getInstance(); if (JThrowable.pending !== null) break;
            let inputFeatureFactory: InputFeatureFactory | null = InputFeatureFactory.getInstance(); if (JThrowable.pending !== null) break;
            let graphicsFeatureFactory: GraphicsFeatureFactory | null = GraphicsFeatureFactory.getInstance(); if (JThrowable.pending !== null) break;
            let sensorFeatureFactory: SensorFeatureFactory | null = SensorFeatureFactory.getInstance(); if (JThrowable.pending !== null) break;
            jnn(features).removeDefault(jnn(sensorFeatureFactory).ORIENTATION_SENSORS); if (JThrowable.pending !== null) break;
            jnn(features).addDefault(jnn(sensorFeatureFactory).NO_ORIENTATION); if (JThrowable.pending !== null) break;
            jnn(features).addDefault(jnn(graphicsFeatureFactory).IMAGE_GRAPHICS); if (JThrowable.pending !== null) break;
            jnn(features).addDefault(jnn(graphicsFeatureFactory).SPRITE_FULL_GRAPHICS); if (JThrowable.pending !== null) break;
            jnn(features).addDefault(jnn(gameFeatureFactory).HEALTH_BARS); if (JThrowable.pending !== null) break;
            jnn(features).addDefault(jnn(gameFeatureFactory).DAMAGE_FLOATERS); if (JThrowable.pending !== null) break;
            jnn(features).addDefault(jnn(gameFeatureFactory).DROPPED_ITEMS); if (JThrowable.pending !== null) break;
            jnn(features).addDefault(jnn(gameFeatureFactory).SOUND); if (JThrowable.pending !== null) break;
            jnn(features).addDefault(jnn(inputFeatureFactory).MULTI_KEY_PRESS); if (JThrowable.pending !== null) break;
            jnn(features).addDefault(jnn(inputFeatureFactory).REMOVE_DUPLICATE_KEY_PRESSES); if (JThrowable.pending !== null) break;
            let gameConfigurationCentral: GameConfigurationCentral | null = GameConfigurationCentral.getInstance(); if (JThrowable.pending !== null) break;
            let smallIntegerSingletonFactory: SmallIntegerSingletonFactory | null = SmallIntegerSingletonFactory.getInstance(); if (JThrowable.pending !== null) break;
            jnn(jnn(gameConfigurationCentral).VIBRATION).setDefaultValue(jnn(smallIntegerSingletonFactory).getAt(0)); if (JThrowable.pending !== null) break;
            jnn(jnn(gameConfigurationCentral).VIBRATION).setDefault(); if (JThrowable.pending !== null) break;
            jnn(jnn(gameConfigurationCentral).SPEED_CHALLENGE_LEVEL).setDefaultValue(jnn(smallIntegerSingletonFactory).getAt(4)); if (JThrowable.pending !== null) break;
            jnn(jnn(gameConfigurationCentral).SPEED_CHALLENGE_LEVEL).setDefault(); if (JThrowable.pending !== null) break;
            jnn(jnn(gameConfigurationCentral).SPEED).setDefaultValue(jnn(smallIntegerSingletonFactory).getAt(9)); if (JThrowable.pending !== null) break;
            jnn(jnn(gameConfigurationCentral).SPEED).setDefault(); if (JThrowable.pending !== null) break;
            jnn(jnn(gameConfigurationCentral).PLAYER_INPUT_WAIT).setDefaultValue(jnn(smallIntegerSingletonFactory).getAt(0)); if (JThrowable.pending !== null) break;
            jnn(jnn(gameConfigurationCentral).PLAYER_INPUT_WAIT).setDefault(); if (JThrowable.pending !== null) break;
            jnn(jnn(gameConfigurationCentral).SCALE).setDefaultValue(jnn(smallIntegerSingletonFactory).getAt(3)); if (JThrowable.pending !== null) break;
            jnn(jnn(gameConfigurationCentral).SCALE).setDefault(); if (JThrowable.pending !== null) break;
        } while (false); if (JThrowable.pending != null && JThrowable.pending !== JThrowable.RETURN_SIGNAL) {
            let e: JException | null = changetype<JException | null>(JThrowable.take());
            this.logUtil!.put(this.commonStrings!.EXCEPTION, this, this.commonStrings!.CONSTRUCTOR, e); if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
    }
    

    stopAll(): void {
        if (JThrowable.pending !== null) return;
        do {
            jnn(new Sounds().jinit_Sounds_1(EarlySoundsFactory.getInstance())).stopAll(); if (JThrowable.pending !== null) break;
            jnn(new Sounds().jinit_Sounds_1(GDGameSoundsFactory.getInstance())).stopAll(); if (JThrowable.pending !== null) break;
        } while (false); if (JThrowable.pending != null && JThrowable.pending !== JThrowable.RETURN_SIGNAL) {
            let e: JException | null = changetype<JException | null>(JThrowable.take());
            this.logUtil!.put(this.commonStrings!.EXCEPTION, this, "stopAll", e); if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
    }
    

    mouseClicked(x: i32, y: i32, button: i32): void {
    }
    

    mousePressed(x: i32, y: i32, button: i32): void {
        if (JThrowable.pending !== null) return;
        do {
            jnn(this.motionRecognizer_GDGameDesktopMIDlet).processStartMotionEvent(x, y, this.DEVICE_ID_GDGameDesktopMIDlet, button); if (JThrowable.pending !== null) break;
        } while (false); if (JThrowable.pending != null && JThrowable.pending !== JThrowable.RETURN_SIGNAL) {
            let e: JException | null = changetype<JException | null>(JThrowable.take());
            this.logUtil!.put(this.commonStrings!.EXCEPTION, this, "mousePressed", e); if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
    }
    

    mouseReleased(x: i32, y: i32, button: i32): void {
        if (JThrowable.pending !== null) return;
        do {
            this.dragged_GDGameDesktopMIDlet = false;
            jnn(this.motionRecognizer_GDGameDesktopMIDlet).processEndMotionEvent(x, y, this.DEVICE_ID_GDGameDesktopMIDlet, button); if (JThrowable.pending !== null) break;
        } while (false); if (JThrowable.pending != null && JThrowable.pending !== JThrowable.RETURN_SIGNAL) {
            let e: JException | null = changetype<JException | null>(JThrowable.take());
            this.logUtil!.put(this.commonStrings!.EXCEPTION, this, "mouseReleased", e); if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
    }
    

    jinstanceInit(): void {
    }
    

    jinstanceInit(): void {
    }
    

    mouseMoved(x: i32, y: i32, button: i32): void {
        if (JThrowable.pending !== null) return;
        do {
            if (this.dragged_GDGameDesktopMIDlet) {
                jnn(this.motionRecognizer_GDGameDesktopMIDlet).processDraggedMotionEvent(x, y, this.DEVICE_ID_GDGameDesktopMIDlet, button); if (JThrowable.pending !== null) break;
            } else {
                jnn(this.motionRecognizer_GDGameDesktopMIDlet).processMovedMotionEvent(x, y, this.DEVICE_ID_GDGameDesktopMIDlet, button); if (JThrowable.pending !== null) break;
            } if (JThrowable.pending !== null) break;
        } while (false); if (JThrowable.pending != null && JThrowable.pending !== JThrowable.RETURN_SIGNAL) {
            let e: JException | null = changetype<JException | null>(JThrowable.take());
            this.logUtil!.put(this.commonStrings!.EXCEPTION, this, "mouseMoved", e); if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
    }
    

    mouseDragged(x: i32, y: i32, button: i32): void {
        if (JThrowable.pending !== null) return;
        do {
            this.dragged_GDGameDesktopMIDlet = true;
            jnn(this.motionRecognizer_GDGameDesktopMIDlet).processDraggedMotionEvent(x, y, this.DEVICE_ID_GDGameDesktopMIDlet, button); if (JThrowable.pending !== null) break;
        } while (false); if (JThrowable.pending != null && JThrowable.pending !== JThrowable.RETURN_SIGNAL) {
            let e: JException | null = changetype<JException | null>(JThrowable.take());
            this.logUtil!.put(this.commonStrings!.EXCEPTION, this, "mouseDragged", e); if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
    }
    

    mouseWheelMoved(x: i32, y: i32, button: i32): void {
        if (JThrowable.pending !== null) return;
        do {
            jnn(this.motionRecognizer_GDGameDesktopMIDlet).processScrolledMotionEvent(x, y, this.DEVICE_ID_GDGameDesktopMIDlet, button); if (JThrowable.pending !== null) break;
        } while (false); if (JThrowable.pending != null && JThrowable.pending !== JThrowable.RETURN_SIGNAL) {
            let e: JException | null = changetype<JException | null>(JThrowable.take());
            this.logUtil!.put(this.commonStrings!.EXCEPTION, this, "mouseWheelMoved", e); if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
    }
}

