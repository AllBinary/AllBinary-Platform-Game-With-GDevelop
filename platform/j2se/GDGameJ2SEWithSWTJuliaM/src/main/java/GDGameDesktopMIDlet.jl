# Generated Code Do Not Modify
# java-import org.allbinary.logic.communication.log.LogUtil
# java-import org.allbinary.data.resource.ResourceUtil
# java-import org.allbinary.game.canvas.GDGameSoftwareInfo
# java-import org.allbinary.game.configuration.GameConfigurationCentral
# java-import org.allbinary.game.configuration.feature.Features
# java-import org.allbinary.game.configuration.feature.GameFeatureFactory
# java-import org.allbinary.game.configuration.feature.GraphicsFeatureFactory
# java-import org.allbinary.game.configuration.feature.InputFeatureFactory
# java-import org.allbinary.game.configuration.feature.SensorFeatureFactory
# java-import org.allbinary.input.motion.AllMotionRecognizer
# java-import org.allbinary.input.motion.gesture.observer.BasicMotionGesturesHandler
# java-import org.allbinary.input.motion.gesture.observer.GDGameMotionGestureListener
# java-import org.allbinary.input.motion.gesture.observer.MotionGestureReceiveInterfaceFactory
# java-import org.allbinary.logic.math.SmallIntegerSingletonFactory
# java-import org.allbinary.media.audio.EarlySoundsFactory
# java-import org.allbinary.media.audio.Sounds
# java-import org.allbinary.game.init.DefaultGameInitializationListener
# java-import org.allbinary.input.motion.gesture.observer.GameMotionGestureListener
# java-import org.allbinary.logic.system.security.licensing.GDGameClientInformationInterfaceFactory
# java-import org.allbinary.media.audio.GDGameSoundsFactory
# java-import org.microemu.app.MidletJOGLInterface
# java-interfaces GDGameDesktopMIDlet MidletJOGLInterface

# extends GDGameMIDlet: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct GDGameDesktopMIDlet <: JObject
    DEVICE_ID_pGDGameDesktopMIDlet::Int32
    motionRecognizer_pGDGameDesktopMIDlet::Any
    dragged_pGDGameDesktopMIDlet::Bool
    GDGameDesktopMIDlet() = new(Int32(0), nothing, false)
end


function initFieldsGDGameDesktopMIDlet(this::GDGameDesktopMIDlet)
    this.DEVICE_ID_pGDGameDesktopMIDlet = (0 % Int32)
    this.motionRecognizer_pGDGameDesktopMIDlet = AllBinary.newAllMotionRecognizer()
    this.dragged_pGDGameDesktopMIDlet = false
    nothing
end


function initGDGameDesktopMIDlet(this::GDGameDesktopMIDlet)
        jInitBase(:GDGameMIDlet, this, AllBinary.getFactoryInstance(GDGameClientInformationInterfaceFactory))
        initFieldsGDGameDesktopMIDlet(this)
        AllBinary.setTempClientInformation(GDGameSoftwareInfo, AllBinary.getInstance(AllBinary.getFactoryInstance(GDGameClientInformationInterfaceFactory)))
        local motionGesturesHandler = AllBinary.getMotionGesturesHandler(AllBinary.getMotionGestureRecognizer(this.motionRecognizer_pGDGameDesktopMIDlet))
        AllBinary.addListenerInterface(motionGesturesHandler, AllBinary.newGameMotionGestureListener(AllBinary.getInstance(MotionGestureReceiveInterfaceFactory)))
        AllBinary.addListenerInterface(motionGesturesHandler, AllBinary.newGDGameMotionGestureListener())
        AllBinary.newDefaultGameInitializationListener()
        nothing
end

function newGDGameDesktopMIDlet()
    initializeJavaClass(GDGameDesktopMIDlet)
    this = GDGameDesktopMIDlet()
    initGDGameDesktopMIDlet(this)
    this
end


function init(this::GDGameDesktopMIDlet)
        try
            local logUtil = AllBinary.getInstance(LogUtil)
            AllBinary.putF(logUtil, this.commonStrings.START, this, this.commonStrings.INIT)
            AllBinary.setClassLoader(AllBinary.getInstance(ResourceUtil), AllBinary.getClassLoader(getClass(this)))
            local features = AllBinary.getInstance(Features)
            local gameFeatureFactory = AllBinary.getInstance(GameFeatureFactory)
            local inputFeatureFactory = AllBinary.getInstance(InputFeatureFactory)
            local graphicsFeatureFactory = AllBinary.getInstance(GraphicsFeatureFactory)
            local sensorFeatureFactory = AllBinary.getInstance(SensorFeatureFactory)
            AllBinary.removeDefault(features, sensorFeatureFactory.ORIENTATION_SENSORS)
            AllBinary.addDefault(features, sensorFeatureFactory.NO_ORIENTATION)
            AllBinary.addDefault(features, graphicsFeatureFactory.IMAGE_GRAPHICS)
            AllBinary.addDefault(features, graphicsFeatureFactory.SPRITE_FULL_GRAPHICS)
            AllBinary.addDefault(features, gameFeatureFactory.HEALTH_BARS)
            AllBinary.addDefault(features, gameFeatureFactory.DAMAGE_FLOATERS)
            AllBinary.addDefault(features, gameFeatureFactory.DROPPED_ITEMS)
            AllBinary.addDefault(features, gameFeatureFactory.SOUND)
            AllBinary.addDefault(features, inputFeatureFactory.MULTI_KEY_PRESS)
            AllBinary.addDefault(features, inputFeatureFactory.REMOVE_DUPLICATE_KEY_PRESSES)
            local gameConfigurationCentral = AllBinary.getInstance(GameConfigurationCentral)
            local smallIntegerSingletonFactory = AllBinary.getInstance(SmallIntegerSingletonFactory)
            AllBinary.setDefaultValue(gameConfigurationCentral.VIBRATION, AllBinary.getAt(smallIntegerSingletonFactory, (0 % Int32)))
            AllBinary.setDefault(gameConfigurationCentral.VIBRATION)
            AllBinary.setDefaultValue(gameConfigurationCentral.SPEED_CHALLENGE_LEVEL, AllBinary.getAt(smallIntegerSingletonFactory, (4 % Int32)))
            AllBinary.setDefault(gameConfigurationCentral.SPEED_CHALLENGE_LEVEL)
            AllBinary.setDefaultValue(gameConfigurationCentral.SPEED, AllBinary.getAt(smallIntegerSingletonFactory, (9 % Int32)))
            AllBinary.setDefault(gameConfigurationCentral.SPEED)
            AllBinary.setDefaultValue(gameConfigurationCentral.PLAYER_INPUT_WAIT, AllBinary.getAt(smallIntegerSingletonFactory, (0 % Int32)))
            AllBinary.setDefault(gameConfigurationCentral.PLAYER_INPUT_WAIT)
            AllBinary.setDefaultValue(gameConfigurationCentral.SCALE, AllBinary.getAt(smallIntegerSingletonFactory, (3 % Int32)))
            AllBinary.setDefault(gameConfigurationCentral.SCALE)
        catch e
            AllBinary.put(this.logUtil, this.commonStrings.EXCEPTION, this, this.commonStrings.CONSTRUCTOR, e)
        end
        nothing
end


function stopAll(this::GDGameDesktopMIDlet)
        try
            AllBinary.stopAll(AllBinary.newSounds(AllBinary.getInstance(EarlySoundsFactory)))
            AllBinary.stopAll(AllBinary.newSounds(AllBinary.getInstance(GDGameSoundsFactory)))
        catch e
            AllBinary.put(this.logUtil, this.commonStrings.EXCEPTION, this, "stopAll", e)
        end
        nothing
end


function mouseClicked(this::GDGameDesktopMIDlet, x, y, button)
        nothing
        nothing
end


function mousePressed(this::GDGameDesktopMIDlet, x, y, button)
        try
            AllBinary.processStartMotionEvent(this.motionRecognizer_pGDGameDesktopMIDlet, x, y, this.DEVICE_ID_pGDGameDesktopMIDlet, button)
        catch e
            AllBinary.put(this.logUtil, this.commonStrings.EXCEPTION, this, "mousePressed", e)
        end
        nothing
end


function mouseReleased(this::GDGameDesktopMIDlet, x, y, button)
        try
            this.dragged_pGDGameDesktopMIDlet = false
            AllBinary.processEndMotionEvent(this.motionRecognizer_pGDGameDesktopMIDlet, x, y, this.DEVICE_ID_pGDGameDesktopMIDlet, button)
        catch e
            AllBinary.put(this.logUtil, this.commonStrings.EXCEPTION, this, "mouseReleased", e)
        end
        nothing
end


# Java initializer: call it from the static field getters or the init function
function instanceInitGDGameDesktopMIDlet()
        nothing
    nothing
end


# Java initializer: call it from the static field getters or the init function
function instanceInitGDGameDesktopMIDlet()
        nothing
    nothing
end


function mouseMoved(this::GDGameDesktopMIDlet, x, y, button)
        try
            if this.dragged_pGDGameDesktopMIDlet
                AllBinary.processDraggedMotionEvent(this.motionRecognizer_pGDGameDesktopMIDlet, x, y, this.DEVICE_ID_pGDGameDesktopMIDlet, button)
            else
                AllBinary.processMovedMotionEvent(this.motionRecognizer_pGDGameDesktopMIDlet, x, y, this.DEVICE_ID_pGDGameDesktopMIDlet, button)
            end
        catch e
            AllBinary.put(this.logUtil, this.commonStrings.EXCEPTION, this, "mouseMoved", e)
        end
        nothing
end


function mouseDragged(this::GDGameDesktopMIDlet, x, y, button)
        try
            this.dragged_pGDGameDesktopMIDlet = true
            AllBinary.processDraggedMotionEvent(this.motionRecognizer_pGDGameDesktopMIDlet, x, y, this.DEVICE_ID_pGDGameDesktopMIDlet, button)
        catch e
            AllBinary.put(this.logUtil, this.commonStrings.EXCEPTION, this, "mouseDragged", e)
        end
        nothing
end


function mouseWheelMoved(this::GDGameDesktopMIDlet, x, y, button)
        try
            AllBinary.processScrolledMotionEvent(this.motionRecognizer_pGDGameDesktopMIDlet, x, y, this.DEVICE_ID_pGDGameDesktopMIDlet, button)
        catch e
            AllBinary.put(this.logUtil, this.commonStrings.EXCEPTION, this, "mouseWheelMoved", e)
        end
        nothing
end

