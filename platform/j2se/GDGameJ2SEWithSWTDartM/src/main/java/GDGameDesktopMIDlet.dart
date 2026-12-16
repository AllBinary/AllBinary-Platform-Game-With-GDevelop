// Generated Code Do Not Modify
// ignore_for_file: unused_import, unnecessary_import, unused_local_variable, unnecessary_null_comparison, unnecessary_cast, duplicate_import, unused_element, unused_field, dead_code, unnecessary_type_check

import 'package:allbinary/allbinary_java.dart';
import 'package:allbinary/org/allbinary/logic/communication/log/LogUtil.dart';
import 'package:allbinary/org/allbinary/data/resource/ResourceUtil.dart';
import 'package:allbinary/org/allbinary/game/canvas/GDGameSoftwareInfo.dart';
import 'package:allbinary/org/allbinary/game/configuration/GameConfigurationCentral.dart';
import 'package:allbinary/org/allbinary/game/configuration/feature/Features.dart';
import 'package:allbinary/org/allbinary/game/configuration/feature/GameFeatureFactory.dart';
import 'package:allbinary/org/allbinary/game/configuration/feature/GraphicsFeatureFactory.dart';
import 'package:allbinary/org/allbinary/game/configuration/feature/InputFeatureFactory.dart';
import 'package:allbinary/org/allbinary/game/configuration/feature/SensorFeatureFactory.dart';
import 'package:allbinary/org/allbinary/input/motion/AllMotionRecognizer.dart';
import 'package:allbinary/org/allbinary/input/motion/gesture/observer/BasicMotionGesturesHandler.dart';
import 'package:allbinary/org/allbinary/input/motion/gesture/observer/GDGameMotionGestureListener.dart';
import 'package:allbinary/org/allbinary/input/motion/gesture/observer/MotionGestureReceiveInterfaceFactory.dart';
import 'package:allbinary/org/allbinary/logic/math/SmallIntegerSingletonFactory.dart';
import 'package:allbinary/org/allbinary/media/audio/EarlySoundsFactory.dart';
import 'package:allbinary/org/allbinary/media/audio/Sounds.dart';
import 'package:allbinary/org/allbinary/game/init/DefaultGameInitializationListener.dart';
import 'package:allbinary/org/allbinary/input/motion/gesture/observer/GameMotionGestureListener.dart';
import 'package:allbinary/org/allbinary/logic/system/security/licensing/GDGameClientInformationInterfaceFactory.dart';
import 'package:allbinary/org/allbinary/media/audio/GDGameSoundsFactory.dart';
import 'package:allbinary/org/microemu/app/MidletJOGLInterface.dart';
import 'package:allbinary/org/allbinary/game/GDGameMIDlet.dart' as org_allbinary_game;

class GDGameDesktopMIDlet extends org_allbinary_game.GDGameMIDlet implements MidletJOGLInterface {
    int DEVICE_ID_jfield = 0;
    late AllMotionRecognizer motionRecognizer_jfield;
    bool dragged_jfield = false;

    // Java field initializers run after the base constructor
    void initFieldsGDGameDesktopMIDlet() {
    this.DEVICE_ID_jfield = 0;
    this.motionRecognizer_jfield = AllMotionRecognizer();
    this.dragged_jfield = false;
    }
    

    GDGameDesktopMIDlet() : super(GDGameClientInformationInterfaceFactory.getFactoryInstance()) {
        this.initFieldsGDGameDesktopMIDlet();
        
        GDGameSoftwareInfo.setTempClientInformation(GDGameClientInformationInterfaceFactory.getFactoryInstance().getInstance());
        final BasicMotionGesturesHandler motionGesturesHandler = this.motionRecognizer_jfield.getMotionGestureRecognizer().getMotionGesturesHandler();
        motionGesturesHandler.addListenerInterface(GameMotionGestureListener(MotionGestureReceiveInterfaceFactory.getInstance()));
        motionGesturesHandler.addListenerInterface(GDGameMotionGestureListener());
        DefaultGameInitializationListener();
    }
    

    @override
    void init() {
        try {
            final LogUtil logUtil = LogUtil.getInstance();
            logUtil.putF(this.commonStrings.START, this, this.commonStrings.INIT);
            ResourceUtil.getInstance().setClassLoader(jClassName(this).getClassLoader());
            final Features features = Features.getInstance();
            final GameFeatureFactory gameFeatureFactory = GameFeatureFactory.getInstance();
            final InputFeatureFactory inputFeatureFactory = InputFeatureFactory.getInstance();
            final GraphicsFeatureFactory graphicsFeatureFactory = GraphicsFeatureFactory.getInstance();
            final SensorFeatureFactory sensorFeatureFactory = SensorFeatureFactory.getInstance();
            features.removeDefault(sensorFeatureFactory.ORIENTATION_SENSORS);
            features.addDefault(sensorFeatureFactory.NO_ORIENTATION);
            features.addDefault(graphicsFeatureFactory.IMAGE_GRAPHICS);
            features.addDefault(graphicsFeatureFactory.SPRITE_FULL_GRAPHICS);
            features.addDefault(gameFeatureFactory.HEALTH_BARS);
            features.addDefault(gameFeatureFactory.DAMAGE_FLOATERS);
            features.addDefault(gameFeatureFactory.DROPPED_ITEMS);
            features.addDefault(gameFeatureFactory.SOUND);
            features.addDefault(inputFeatureFactory.MULTI_KEY_PRESS);
            features.addDefault(inputFeatureFactory.REMOVE_DUPLICATE_KEY_PRESSES);
            final GameConfigurationCentral gameConfigurationCentral = GameConfigurationCentral.getInstance();
            final SmallIntegerSingletonFactory smallIntegerSingletonFactory = SmallIntegerSingletonFactory.getInstance();
            gameConfigurationCentral.VIBRATION.setDefaultValue(smallIntegerSingletonFactory.getAt(0));
            gameConfigurationCentral.VIBRATION.setDefault();
            gameConfigurationCentral.SPEED_CHALLENGE_LEVEL.setDefaultValue(smallIntegerSingletonFactory.getAt(4));
            gameConfigurationCentral.SPEED_CHALLENGE_LEVEL.setDefault();
            gameConfigurationCentral.SPEED.setDefaultValue(smallIntegerSingletonFactory.getAt(9));
            gameConfigurationCentral.SPEED.setDefault();
            gameConfigurationCentral.PLAYER_INPUT_WAIT.setDefaultValue(smallIntegerSingletonFactory.getAt(0));
            gameConfigurationCentral.PLAYER_INPUT_WAIT.setDefault();
            gameConfigurationCentral.SCALE.setDefaultValue(smallIntegerSingletonFactory.getAt(3));
            gameConfigurationCentral.SCALE.setDefault();
        } catch (jraw, jtrace) { final dynamic jcaught = jCaughtThrowable(jraw, jtrace);
            {
                final dynamic e = jcaught;
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.CONSTRUCTOR, e);
            }
        }
    }
    

    @override
    void stopAll() {
        try {
            Sounds(EarlySoundsFactory.getInstance()).stopAll();
            Sounds(GDGameSoundsFactory.getInstance()).stopAll();
        } catch (jraw, jtrace) { final dynamic jcaught = jCaughtThrowable(jraw, jtrace);
            {
                final dynamic e = jcaught;
            this.logUtil.put(this.commonStrings.EXCEPTION, this, "stopAll", e);
            }
        }
    }
    

    @override
    void mouseClicked(int x, int y, int button) {
    }
    

    @override
    void mousePressed(int x, int y, int button) {
        try {
            this.motionRecognizer_jfield.processStartMotionEvent(x, y, this.DEVICE_ID_jfield, button);
        } catch (jraw, jtrace) { final dynamic jcaught = jCaughtThrowable(jraw, jtrace);
            {
                final dynamic e = jcaught;
            this.logUtil.put(this.commonStrings.EXCEPTION, this, "mousePressed", e);
            }
        }
    }
    

    @override
    void mouseReleased(int x, int y, int button) {
        try {
            this.dragged_jfield = false;
            this.motionRecognizer_jfield.processEndMotionEvent(x, y, this.DEVICE_ID_jfield, button);
        } catch (jraw, jtrace) { final dynamic jcaught = jCaughtThrowable(jraw, jtrace);
            {
                final dynamic e = jcaught;
            this.logUtil.put(this.commonStrings.EXCEPTION, this, "mouseReleased", e);
            }
        }
    }
    
    
    

    @override
    void mouseMoved(int x, int y, int button) {
        try {
            if (this.dragged_jfield) {
                this.motionRecognizer_jfield.processDraggedMotionEvent(x, y, this.DEVICE_ID_jfield, button);
            } else {
                this.motionRecognizer_jfield.processMovedMotionEvent(x, y, this.DEVICE_ID_jfield, button);
            }
        } catch (jraw, jtrace) { final dynamic jcaught = jCaughtThrowable(jraw, jtrace);
            {
                final dynamic e = jcaught;
            this.logUtil.put(this.commonStrings.EXCEPTION, this, "mouseMoved", e);
            }
        }
    }
    

    @override
    void mouseDragged(int x, int y, int button) {
        try {
            this.dragged_jfield = true;
            this.motionRecognizer_jfield.processDraggedMotionEvent(x, y, this.DEVICE_ID_jfield, button);
        } catch (jraw, jtrace) { final dynamic jcaught = jCaughtThrowable(jraw, jtrace);
            {
                final dynamic e = jcaught;
            this.logUtil.put(this.commonStrings.EXCEPTION, this, "mouseDragged", e);
            }
        }
    }
    

    @override
    void mouseWheelMoved(int x, int y, int button) {
        try {
            this.motionRecognizer_jfield.processScrolledMotionEvent(x, y, this.DEVICE_ID_jfield, button);
        } catch (jraw, jtrace) { final dynamic jcaught = jCaughtThrowable(jraw, jtrace);
            {
                final dynamic e = jcaught;
            this.logUtil.put(this.commonStrings.EXCEPTION, this, "mouseWheelMoved", e);
            }
        }
    }
}

