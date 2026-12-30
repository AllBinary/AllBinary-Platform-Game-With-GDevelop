// Generated Code Do Not Modify

package allbinary

import (
    "errors"
    "fmt"
    "math"
    "math/rand"
    "os"
    "reflect"
    "runtime"
    "strconv"
    "strings"
    "time"
    "unicode"
)

var _ = errors.New
var _ = fmt.Sprint
var _ = math.Abs
var _ = rand.Float64
var _ = os.Exit
var _ = reflect.TypeOf
var _ = runtime.GC
var _ = strconv.Itoa
var _ = strings.Contains
var _ = time.Now
var _ = unicode.IsDigit

type GDGameDesktopMIDlet struct {
    GDGameMIDlet
    DEVICE_ID int
    MotionRecognizer *AllMotionRecognizer
    Dragged bool
}

// Implements MidletJOGLInterface


func (this *GDGameDesktopMIDlet) initFields() {
    this.DEVICE_ID = 0
    this.MotionRecognizer = NewAllMotionRecognizer()
    {
    }
    {
    }
    this.Dragged = false
}


func NewGDGameDesktopMIDlet() *GDGameDesktopMIDlet {
javaObject := new(GDGameDesktopMIDlet)
 return JavaInit_NewGDGameDesktopMIDlet(javaObject, javaObject) }
func JavaInit_NewGDGameDesktopMIDlet(this *GDGameDesktopMIDlet, javaSelf any) *GDGameDesktopMIDlet {
    
        JavaInit_NewGDGameMIDlet(&this.GDGameMIDlet, javaSelf, GDGameClientInformationInterfaceFactory_GetFactoryInstance())
        this.initFields()
        GDGameSoftwareInfo_SetTempClientInformation(GDGameClientInformationInterfaceFactory_GetFactoryInstance().GetInstance())
        var motionGesturesHandler *BasicMotionGesturesHandler = this.MotionRecognizer.GetMotionGestureRecognizer().GetMotionGesturesHandler(); _ = motionGesturesHandler
        motionGesturesHandler.AddListenerInterface(NewGameMotionGestureListener(MotionGestureReceiveInterfaceFactory_GetInstance()))
        motionGesturesHandler.AddListenerInterface(NewGDGameMotionGestureListener())
        NewDefaultGameInitializationListener()
    return this
}


func (this *GDGameDesktopMIDlet) Init() {
        if tryControl1 := func() (tryControl1 int) {
            defer func() {
                if recovered := recover(); recovered != nil {
                    e := Java_ToError(recovered)
                    _ = e
            this.LogUtil.Put(this.CommonStrings.EXCEPTION, this, this.CommonStrings.CONSTRUCTOR, e)
                }
            }()
            var logUtil *LogUtil = LogUtil_GetInstance(); _ = logUtil
            logUtil.PutF(this.CommonStrings.START, this, this.CommonStrings.INIT)
            ResourceUtil_GetInstance().SetClassLoader(Java_GetClassLoader(reflect.TypeOf(this)))
            var features *Features = Features_GetInstance(); _ = features
            var gameFeatureFactory *GameFeatureFactory = GameFeatureFactory_GetInstance(); _ = gameFeatureFactory
            var inputFeatureFactory *InputFeatureFactory = InputFeatureFactory_GetInstance(); _ = inputFeatureFactory
            var graphicsFeatureFactory *GraphicsFeatureFactory = GraphicsFeatureFactory_GetInstance(); _ = graphicsFeatureFactory
            var sensorFeatureFactory *SensorFeatureFactory = SensorFeatureFactory_GetInstance(); _ = sensorFeatureFactory
            features.RemoveDefault(sensorFeatureFactory.ORIENTATION_SENSORS)
            features.AddDefault(sensorFeatureFactory.NO_ORIENTATION)
            features.AddDefault(graphicsFeatureFactory.IMAGE_GRAPHICS)
            features.AddDefault(graphicsFeatureFactory.SPRITE_FULL_GRAPHICS)
            features.AddDefault(gameFeatureFactory.HEALTH_BARS)
            features.AddDefault(gameFeatureFactory.DAMAGE_FLOATERS)
            features.AddDefault(gameFeatureFactory.DROPPED_ITEMS)
            features.AddDefault(gameFeatureFactory.SOUND)
            features.AddDefault(inputFeatureFactory.MULTI_KEY_PRESS)
            features.AddDefault(inputFeatureFactory.REMOVE_DUPLICATE_KEY_PRESSES)
            var gameConfigurationCentral *GameConfigurationCentral = GameConfigurationCentral_GetInstance(); _ = gameConfigurationCentral
            var smallIntegerSingletonFactory *SmallIntegerSingletonFactory = SmallIntegerSingletonFactory_GetInstance(); _ = smallIntegerSingletonFactory
            gameConfigurationCentral.VIBRATION.SetDefaultValue(smallIntegerSingletonFactory.GetAt(0))
            gameConfigurationCentral.VIBRATION.SetDefault()
            gameConfigurationCentral.SPEED_CHALLENGE_LEVEL.SetDefaultValue(smallIntegerSingletonFactory.GetAt(4))
            gameConfigurationCentral.SPEED_CHALLENGE_LEVEL.SetDefault()
            gameConfigurationCentral.SPEED.SetDefaultValue(smallIntegerSingletonFactory.GetAt(9))
            gameConfigurationCentral.SPEED.SetDefault()
            gameConfigurationCentral.PLAYER_INPUT_WAIT.SetDefaultValue(smallIntegerSingletonFactory.GetAt(0))
            gameConfigurationCentral.PLAYER_INPUT_WAIT.SetDefault()
            gameConfigurationCentral.SCALE.SetDefaultValue(smallIntegerSingletonFactory.GetAt(3))
            gameConfigurationCentral.SCALE.SetDefault()
            return
        }(); tryControl1 == 1 {
            return
        }
}


func (this *GDGameDesktopMIDlet) StopAll() {
        if tryControl1 := func() (tryControl1 int) {
            defer func() {
                if recovered := recover(); recovered != nil {
                    e := Java_ToError(recovered)
                    _ = e
            this.LogUtil.Put(this.CommonStrings.EXCEPTION, this, "stopAll", e)
                }
            }()
            NewSounds(EarlySoundsFactory_GetInstance()).StopAll()
            NewSounds(GDGameSoundsFactory_GetInstance()).StopAll()
            return
        }(); tryControl1 == 1 {
            return
        }
}


func (this *GDGameDesktopMIDlet) MouseClicked(x int, y int, button int) {
}


func (this *GDGameDesktopMIDlet) MousePressed(x int, y int, button int) {
        if tryControl1 := func() (tryControl1 int) {
            defer func() {
                if recovered := recover(); recovered != nil {
                    e := Java_ToError(recovered)
                    _ = e
            this.LogUtil.Put(this.CommonStrings.EXCEPTION, this, "mousePressed", e)
                }
            }()
            this.MotionRecognizer.ProcessStartMotionEvent(x, y, this.DEVICE_ID, button)
            return
        }(); tryControl1 == 1 {
            return
        }
}


func (this *GDGameDesktopMIDlet) MouseReleased(x int, y int, button int) {
        if tryControl1 := func() (tryControl1 int) {
            defer func() {
                if recovered := recover(); recovered != nil {
                    e := Java_ToError(recovered)
                    _ = e
            this.LogUtil.Put(this.CommonStrings.EXCEPTION, this, "mouseReleased", e)
                }
            }()
            this.Dragged = false
            this.MotionRecognizer.ProcessEndMotionEvent(x, y, this.DEVICE_ID, button)
            return
        }(); tryControl1 == 1 {
            return
        }
}


func (this *GDGameDesktopMIDlet) MouseMoved(x int, y int, button int) {
        if tryControl1 := func() (tryControl1 int) {
            defer func() {
                if recovered := recover(); recovered != nil {
                    e := Java_ToError(recovered)
                    _ = e
            this.LogUtil.Put(this.CommonStrings.EXCEPTION, this, "mouseMoved", e)
                }
            }()
            if this.Dragged {
                this.MotionRecognizer.ProcessDraggedMotionEvent(x, y, this.DEVICE_ID, button)
            } else {
                this.MotionRecognizer.ProcessMovedMotionEvent(x, y, this.DEVICE_ID, button)
            }
            return
        }(); tryControl1 == 1 {
            return
        }
}


func (this *GDGameDesktopMIDlet) MouseDragged(x int, y int, button int) {
        if tryControl1 := func() (tryControl1 int) {
            defer func() {
                if recovered := recover(); recovered != nil {
                    e := Java_ToError(recovered)
                    _ = e
            this.LogUtil.Put(this.CommonStrings.EXCEPTION, this, "mouseDragged", e)
                }
            }()
            this.Dragged = true
            this.MotionRecognizer.ProcessDraggedMotionEvent(x, y, this.DEVICE_ID, button)
            return
        }(); tryControl1 == 1 {
            return
        }
}


func (this *GDGameDesktopMIDlet) MouseWheelMoved(x int, y int, button int) {
        if tryControl1 := func() (tryControl1 int) {
            defer func() {
                if recovered := recover(); recovered != nil {
                    e := Java_ToError(recovered)
                    _ = e
            this.LogUtil.Put(this.CommonStrings.EXCEPTION, this, "mouseWheelMoved", e)
                }
            }()
            this.MotionRecognizer.ProcessScrolledMotionEvent(x, y, this.DEVICE_ID, button)
            return
        }(); tryControl1 == 1 {
            return
        }
}

