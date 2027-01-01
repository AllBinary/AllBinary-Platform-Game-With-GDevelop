# Generated Code Do Not Modify
# package org.allbinary.game.layout
class_name GDUtil
extends JObject

const jinterfaces_GDUtil = " "
const jclassname_GDUtil = "org.allbinary.game.layout.GDUtil"
var commonSeps_pGDUtil = null
var smallIntegerSingletonFactory_pGDUtil = null
var randomFactory_pGDUtil = null
var gameGlobalsFactory_pGDUtil = null
var gameTickDisplayInfoSingleton_pGDUtil = null
var globalsGameTickTimeDelayHelper = null
var adaptResolution_pGDUtil = false
var resizeMode_pGDUtil = ""
var resolutionWidth_pGDUtil = 0
var resolutionHeight_pGDUtil = 0
var currentSceneName_pGDUtil = ""
var fStringMaker_pGDUtil = null
static var instance = null
static func jget_instance():
    jclinit_GDUtil()
    return instance
static func jset_instance(value):
    jclinit_GDUtil()
    instance = value
    return value

static var jclinitstate_GDUtil = false
static func jclinit_GDUtil():
    if jclinitstate_GDUtil:
        return
    jclinitstate_GDUtil = true
    instance = GDUtil.new().jinit_GDUtil_0()

func jfields_GDUtil():
    self.commonSeps_pGDUtil = CommonSeps.getInstance_0()
    self.smallIntegerSingletonFactory_pGDUtil = SmallIntegerSingletonFactory.getInstance_0()
    self.randomFactory_pGDUtil = MyRandomFactory.getInstance_0()
    self.gameGlobalsFactory_pGDUtil = GameGlobalsFactory.getInstance_0()
    self.gameTickDisplayInfoSingleton_pGDUtil = GameTickDisplayInfoSingleton.getInstance_0()
    self.globalsGameTickTimeDelayHelper = GameTickTimeDelayHelper.new().jinit_GameTickTimeDelayHelper_1(System.currentTimeMillis_0())
    self.fStringMaker_pGDUtil = StringMaker.new().jinit_StringMaker_0()
    return self

func jinit_GDUtil_0():
    jclinit_GDUtil()
    super.jinit_JObject_0()
    self.jfields_GDUtil()
    return self

static func getInstance_0():
    jclinit_GDUtil()
    return GDUtil.instance

func TimeDelta_0():
    return (float(self.globalsGameTickTimeDelayHelper.timeDelta) * 0.001)

func setAdaptResolution_3(enabled, projectWidth, projectHeight):
    if (enabled and (self.resolutionWidth_pGDUtil == 0)):
        setResolution_2(projectWidth, projectHeight)
        if jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return
    self.adaptResolution_pGDUtil = enabled

func setResizeMode_1(mode):
    self.resizeMode_pGDUtil = mode

func mouseInsideCanvas_0():
    var x = MouseX_0()
    if jexc_pending[0] and JThrowable.pending != null: return false
    var y = MouseY_0()
    if jexc_pending[0] and JThrowable.pending != null: return false
    return ((((x >= 0) and (y >= 0)) and (x < ScreenWidth_0())) and (y < self.gameTickDisplayInfoSingleton_pGDUtil.getLastHeight_0()))

func setResolution_2(width, height):
    if ((width > 0) and (height > 0)):
        self.resolutionWidth_pGDUtil = width
        self.resolutionHeight_pGDUtil = height

func resetResolution_0():
    self.adaptResolution_pGDUtil = false
    self.resizeMode_pGDUtil = ""
    self.resolutionWidth_pGDUtil = 0
    self.resolutionHeight_pGDUtil = 0

func ScreenWidth_0():
    return self.gameTickDisplayInfoSingleton_pGDUtil.getLastWidth_0()

func setCurrentSceneName_1(name):
    self.currentSceneName_pGDUtil = name

func CurrentSceneName_0():
    return self.currentSceneName_pGDUtil

func SceneWindowWidth_0():
    var physical = self.gameTickDisplayInfoSingleton_pGDUtil.getLastWidth_0()
    if jexc_pending[0] and JThrowable.pending != null: return 0
    var other = self.gameTickDisplayInfoSingleton_pGDUtil.getLastHeight_0()
    if jexc_pending[0] and JThrowable.pending != null: return 0
    if (((((self.adaptResolution_pGDUtil and (self.resolutionHeight_pGDUtil > 0)) and (physical > 0)) and (other > 0)) and ((J.s_equals_1("adaptWidth", self.resizeMode_pGDUtil) or ((J.s_equals_1("scaleOuter", self.resizeMode_pGDUtil) and ((J.jd2l(physical) * self.resolutionHeight_pGDUtil) > (J.jd2l(other) * self.resolutionWidth_pGDUtil)))))))) and not (jexc_pending[0] and JThrowable.pending != null):
        return J.jd2i((J.jldiv((J.jd2l(self.resolutionHeight_pGDUtil) * physical), other)))
    elif jexc_pending[0] and JThrowable.pending != null: return 0
    if jexc_pending[0] and JThrowable.pending != null: return 0
    return (self.resolutionWidth_pGDUtil if (self.resolutionWidth_pGDUtil > 0) else physical)

func getWindowHeightScale_1(designHeight):
    var height = self.gameTickDisplayInfoSingleton_pGDUtil.getLastHeight_0()
    if jexc_pending[0] and JThrowable.pending != null: return 0.0
    return (J.jtofloat((J.jtofloat(height)) / J.jtofloat(designHeight)) if (height > 0) else 1.0)

func SceneWindowHeight_0():
    var physical = self.gameTickDisplayInfoSingleton_pGDUtil.getLastHeight_0()
    if jexc_pending[0] and JThrowable.pending != null: return 0
    var other = self.gameTickDisplayInfoSingleton_pGDUtil.getLastWidth_0()
    if jexc_pending[0] and JThrowable.pending != null: return 0
    if (((((self.adaptResolution_pGDUtil and (self.resolutionWidth_pGDUtil > 0)) and (physical > 0)) and (other > 0)) and ((J.s_equals_1("adaptHeight", self.resizeMode_pGDUtil) or ((J.s_equals_1("scaleOuter", self.resizeMode_pGDUtil) and ((J.jd2l(physical) * self.resolutionWidth_pGDUtil) > (J.jd2l(other) * self.resolutionHeight_pGDUtil)))))))) and not (jexc_pending[0] and JThrowable.pending != null):
        return J.jd2i((J.jldiv((J.jd2l(self.resolutionWidth_pGDUtil) * physical), other)))
    elif jexc_pending[0] and JThrowable.pending != null: return 0
    if jexc_pending[0] and JThrowable.pending != null: return 0
    return (self.resolutionHeight_pGDUtil if (self.resolutionHeight_pGDUtil > 0) else physical)

func createTint_1(argb):
    var jcN102726 = BasicColorFactory.getInstance_0()
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    return jcN102726.createInstanceA_2((argb & J.jint(0xff000000)), (argb & 0xffffff))

func RandomInRange_2(a, b):
    return (Math.min_2(a, b) + Random_1_int(Math.abs_1((((int(b - a) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))))

func CameraBorderLeft_0():
    var jcN103012 = CameraX_2("", 0)
    if jexc_pending[0] and JThrowable.pending != null: return 0
    return (((int(jcN103012 - J.jdiv(SceneWindowWidth_0(), 2)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)

func CameraBorderLeft_1(layer):
    return CameraBorderLeft_2(layer, 0)

func CameraBorderTop_1(layer):
    return CameraBorderTop_2(layer, 0)

func CameraBorderBottom_1(layer):
    return CameraBorderBottom_2(layer, 0)

func CameraZoom_2(layer, camera):
    var jcN103337 = GDSceneGlobals.hasCurrent_0()
    if jexc_pending[0] and JThrowable.pending != null: return 0.0
    return (GDSceneGlobals.current_0().instructions.cameraZoom_1(layer) if jcN103337 else 1.0)

func CameraBorderLeft_2(layer, camera):
    var jcN103482 = CameraX_2(layer, camera)
    if jexc_pending[0] and JThrowable.pending != null: return 0
    return (((int(jcN103482 - J.jdiv(SceneWindowWidth_0(), 2)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)

func CameraBorderTop_2(layer, camera):
    var jcN103614 = CameraY_2(layer, camera)
    if jexc_pending[0] and JThrowable.pending != null: return 0
    return (((int(jcN103614 - J.jdiv(SceneWindowHeight_0(), 2)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)

func CameraBorderRight_2(layer, camera):
    var jcN103746 = CameraBorderLeft_2(layer, camera)
    if jexc_pending[0] and JThrowable.pending != null: return 0
    return (((int(jcN103746 + SceneWindowWidth_0()) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)

func CameraBorderBottom_2(layer, camera):
    var jcN103869 = CameraBorderTop_2(layer, camera)
    if jexc_pending[0] and JThrowable.pending != null: return 0
    return (((int(jcN103869 + SceneWindowHeight_0()) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)

func CameraBorderTop_0():
    var jcN103992 = CameraY_2("", 0)
    if jexc_pending[0] and JThrowable.pending != null: return 0
    return (((int(jcN103992 - J.jdiv(SceneWindowHeight_0(), 2)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)

func CameraBorderRight_0():
    var jcN104069 = CameraBorderLeft_0()
    if jexc_pending[0] and JThrowable.pending != null: return 0
    return (((int(jcN104069 + SceneWindowWidth_0()) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)

func CameraBorderRight_1(layer):
    var width = SceneWindowWidth_0()
    if jexc_pending[0] and JThrowable.pending != null: return 0
    return (((int((((int(CameraX_2(layer, 0) - J.jdiv(width, 2)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) + width) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)

func CameraBorderBottom_0():
    var jcN104285 = CameraBorderTop_0()
    if jexc_pending[0] and JThrowable.pending != null: return 0
    return (((int(jcN104285 + SceneWindowHeight_0()) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)

func CursorX_0():
    var jcN104342 = MouseX_0()
    if jexc_pending[0] and JThrowable.pending != null: return 0
    return (((int(jcN104342 + CameraBorderLeft_0()) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)

func CursorY_0():
    var jcN104399 = MouseY_0()
    if jexc_pending[0] and JThrowable.pending != null: return 0
    return (((int(jcN104399 + CameraBorderTop_0()) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)

func CursorX_2(layer, camera):
    var jcN104456 = MouseX_0()
    if jexc_pending[0] and JThrowable.pending != null: return 0
    return (((int(jcN104456 + CameraBorderLeft_2(layer, camera)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)

func CursorY_2(layer, camera):
    var jcN104579 = MouseY_0()
    if jexc_pending[0] and JThrowable.pending != null: return 0
    return (((int(jcN104579 + CameraBorderTop_2(layer, camera)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)

func Random_1_int(range):
    return self.randomFactory_pGDUtil.getAbsoluteNextInt_1((((int(range + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))

func DistanceBetweenPositions_4(x, y, otherX, otherY):
    var dx = (otherX - x)
    var dy = (otherY - y)
    return Math.sqrt_1(((dx * dx) + (dy * dy)))

func lerp_3(start, end, fraction):
    return J.jd2i(Math.round_1((float(start) + (((float(end) - float(start))) * fraction))))

func RandomWithStep_3_double_double_double(min, max, step):
    if ((max <= min) or (step <= 0.0)):
        return min
    var intervals = (float(((max - min))) / step)
    if jexc_pending[0] and JThrowable.pending != null: return 0.0
    var choices = (Math.floor_1((intervals + Math.ulp_1(intervals))) + 1.0)
    if jexc_pending[0] and JThrowable.pending != null: return 0.0
    return Math.min_2(max, (min + (Math.floor_1((Math.random_0() * choices)) * step)))

func RandomWithStep_3_int_int_int(min, max, step):
    if (max <= min):
        return min
    var stride = Math.max_2(1, step)
    if jexc_pending[0] and JThrowable.pending != null: return 0
    var choices = (J.jldiv(((J.jd2l(max) - min)), stride) + 1)
    if jexc_pending[0] and JThrowable.pending != null: return 0
    if (choices <= Integer.MAX_VALUE):
        return J.jd2i(((min + (Random_1_int((((int(J.jd2i(choices) - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)) * stride))))
    if jexc_pending[0] and JThrowable.pending != null: return 0
    return J.jd2i(((min + (J.jd2l(((Math.random_0() * float(choices)))) * stride))))

func RandomFloat_1(range):
    if (range <= 0.0):
        return 0.0
    return Random_1_double(range)

func Random_1_double(range):
    return J.jtofloat((J.jtofloat(self.randomFactory_pGDUtil.getAbsoluteNextInt_1(J.jd2i(((range * 1000.0)))))) / 1000.0)

func RandomFloatInRange_2_double_double(min, max):
    var next = ((max - min))
    var nextF = J.jtofloat(J.jtofloat(next) * 1000.0)
    var nextI = Math.round_f(nextF)
    if jexc_pending[0] and JThrowable.pending != null: return 0.0
    var random = self.randomFactory_pGDUtil.getAbsoluteNextInt_1(nextI)
    if jexc_pending[0] and JThrowable.pending != null: return 0.0
    var randomF = J.jtofloat(random)
    var result = J.jtofloat(J.jtofloat(min) + (J.jtofloat(randomF / 1000.0)))
    return result

func RandomFloatInRange_2_float_float(min, max):
    var nextF = J.jtofloat((J.jtofloat(max - min)) * 1000.0)
    var nextI = Math.round_f(nextF)
    if jexc_pending[0] and JThrowable.pending != null: return 0.0
    var random = self.randomFactory_pGDUtil.getAbsoluteNextInt_1(nextI)
    if jexc_pending[0] and JThrowable.pending != null: return 0.0
    var randomF = J.jtofloat(random)
    var result = J.jtofloat(min + (J.jtofloat(randomF / 1000.0)))
    return result

func Variable_1_int(value):
    return value

func Variable_1_float(value):
    return value

func Variable_1_double(value):
    return value

func Variable_1_String(value):
    return value

func VariableString_1_String(string):
    return string

func VariableString_1_Object(anyType):
    return J.d_toString_0(anyType)

func VariableString_1_int(value):
    return value

func VariableChildCount_1_StringArr(array):
    return J.jlen(array)

func VariableChildCount_1_intArr(array):
    return J.jlen(array)

func GlobalVariable_1_String(value):
    return value

func GlobalVariable_1_float(value):
    return value

func GlobalVariable_1_long(value):
    return value

func GlobalVariable_1_int(value):
    return value

func GlobalVariableString_1_int(value):
    return Integer.toString_1(value)

func GlobalVariableString_1_long(value):
    return Long.toString_1(value)

func GlobalVariableString_1_String(value):
    return value

func GlobalVariableChildCount_1_StringArr(array):
    return J.jlen(array)

func GlobalVariableChildCount_1_intArr(array):
    return J.jlen(array)

func GlobalVariableChildCount_1_longArr(array):
    return J.jlen(array)

func GlobalVarToJSON_1_String(value):
    return value

func GlobalVarToJSON_1_int(value):
    return Integer.toString_1(value)

func GlobalVarToJSON_1_long(value):
    return Long.toString_1(value)

func ToJSONType_1(value):
    return value.getJSONType_0()

func ToJSON_1_GDStructure(value):
    return value.toJSONAsString_0()

func ToJSON_1_String(value):
    return value

func ToJSON_1_int(value):
    return Integer.toString_1(value)

func ToJSON_1_long(value):
    return Long.toString_1(value)

func SceneInstancesCount_1(size):
    return size

func MouseX_0():
    return self.gameGlobalsFactory_pGDUtil.point.getX_0()

func MouseY_0():
    return self.gameGlobalsFactory_pGDUtil.point.getY_0()

func MouseX_2(layer, camera):
    var jcN109396 = GDSceneGlobals.hasCurrent_0()
    if jexc_pending[0] and JThrowable.pending != null: return 0
    var zoom = (GDSceneGlobals.current_0().instructions.cameraZoom_1(layer) if jcN109396 else 1.0)
    if jexc_pending[0] and JThrowable.pending != null: return 0
    var jcN109494 = MouseX_0()
    if jexc_pending[0] and JThrowable.pending != null: return 0
    var offset = (((int(jcN109494 - J.jdiv(SceneWindowWidth_0(), 2)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
    if jexc_pending[0] and JThrowable.pending != null: return 0
    var jcN109545 = CameraX_2(layer, camera)
    if jexc_pending[0] and JThrowable.pending != null: return 0
    var jcN109595 = (float(float(offset)) / zoom)
    if jexc_pending[0] and JThrowable.pending != null: return 0
    return (((int(jcN109545 + J.jd2i(Math.round_1(jcN109595))) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)

func MouseY_2(layer, camera):
    var jcN109719 = GDSceneGlobals.hasCurrent_0()
    if jexc_pending[0] and JThrowable.pending != null: return 0
    var zoom = (GDSceneGlobals.current_0().instructions.cameraZoom_1(layer) if jcN109719 else 1.0)
    if jexc_pending[0] and JThrowable.pending != null: return 0
    var jcN109817 = MouseY_0()
    if jexc_pending[0] and JThrowable.pending != null: return 0
    var offset = (((int(jcN109817 - J.jdiv(SceneWindowHeight_0(), 2)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
    if jexc_pending[0] and JThrowable.pending != null: return 0
    var jcN109868 = CameraY_2(layer, camera)
    if jexc_pending[0] and JThrowable.pending != null: return 0
    var jcN109918 = (float(float(offset)) / zoom)
    if jexc_pending[0] and JThrowable.pending != null: return 0
    return (((int(jcN109868 + J.jd2i(Math.round_1(jcN109918))) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)

func CameraCenterX_0():
    return CameraX_2("", 0)

func CameraCenterY_0():
    return CameraY_2("", 0)

func CameraCenterX_1(layer):
    return CameraX_2(layer, 0)

func CameraCenterY_1(layer):
    return CameraY_2(layer, 0)

func CameraCenterX_2(layer, camera):
    return CameraX_2(layer, camera)

func CameraCenterY_2(layer, camera):
    return CameraY_2(layer, camera)

func CameraX_0():
    return CameraX_2("", 0)

func CameraX_2(layer, camera):
    var jcN110570 = GDSceneGlobals.hasCurrent_0()
    if jexc_pending[0] and JThrowable.pending != null: return 0
    return (((int(((GDSceneGlobals.current_0().instructions.cameraLeft_1(layer) if jcN110570 else 0)) + J.jdiv(SceneWindowWidth_0(), 2)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)

func CameraY_2(layer, camera):
    var jcN110743 = GDSceneGlobals.hasCurrent_0()
    if jexc_pending[0] and JThrowable.pending != null: return 0
    return (((int(((GDSceneGlobals.current_0().instructions.cameraTop_1(layer) if jcN110743 else 0)) + J.jdiv(SceneWindowHeight_0(), 2)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)

func CameraWidth_0():
    return CameraWidth_2("", 0)

func CameraHeight_0():
    return CameraHeight_2("", 0)

func CameraWidth_2(layer, camera):
    return SceneWindowWidth_0()

func CameraHeight_2(layer, camera):
    return SceneWindowHeight_0()

func TimerElapsedTime_1(timeDelayHelper):
    return J.jldiv(timeDelayHelper.getElapsed_1(self.globalsGameTickTimeDelayHelper.lastStartTime), 1000)

func GetArgumentAsNumber_1(value):
    return value

func trunc_1(value):
    return J.jd2i(value)

func floor_1_int(value):
    return value

func floor_1_long(value):
    return J.jtofloat(value)

func floor_1_float(value):
    return J.jtofloat(Math.floor_1(float(value)))

func floor_1_double(value):
    return J.jd2i(Math.floor_1(value))

func mod_2_double_double(value, mod):
    return J.jtofloat((J.jfrem(value, mod)))

func mod_2_int_int(value, mod):
    return J.jrem(value, mod)

func XFromAngleAndDistance_2(degrees, distance):
    return (distance * Math.cos_1(Math.toRadians_1(degrees)))

func YFromAngleAndDistance_2(degrees, distance):
    return (distance * Math.sin_1(Math.toRadians_1(degrees)))

func AngleDifference_2(first, second):
    return Math.IEEEremainder_2((first - second), 360.0)

func AngleBetweenPositions_4(x1, y1, x2, y2):
    return Math.toDegrees_1(Math.atan2_2((y2 - y1), (x2 - x1)))

func clamp_3(value, minimum, maximum):
    return Math.min_2(maximum, Math.max_2(minimum, value))

func round_1_int(value):
    return value

func round_1_long(value):
    return value

func round_1_double(value):
    return Math.round_1(value)

func round_1_float(value):
    return J.jtofloat(Math.round_f(value))

func abs_1_int(value):
    return Math.abs_1(value)

func abs_1_double(value):
    return Math.abs_1(value)

func abs_1_float(value):
    return Math.abs_1(value)

func log2_1(value):
    return Math.log_1(float(value))

func sqrt_1(value):
    return Math.sqrt_1(value)

func sin_1(angle):
    return Math.sin_1(angle)

func cos_1(angle):
    return Math.cos_1(angle)

func min_2_double_double(first, second):
    return Math.min_2(first, second)

func max_2_double_double(first, second):
    return Math.max_2(first, second)

func min_2_int_int(min, max):
    return Math.min_2(min, max)

func max_2_int_int(min, max):
    return Math.max_2(min, max)

func ceil_1(value):
    return J.jd2i(Math.ceil_1(value))

func ToRad_1(angdeg):
    return angdeg

func Time__1(field):
    var now = Date.new().jinit_Date_0()
    if jexc_pending[0] and JThrowable.pending != null: return 0
    var jsw0 = field
    var jfall0 = false
    while true:
        if jfall0 or jsw0 == "timestamp":
            jfall0 = true
            return now.getTime_0()
        if jfall0 or jsw0 == "hour":
            jfall0 = true
            return now.getHours_0()
        if jfall0 or jsw0 == "min":
            jfall0 = true
            return now.getMinutes_0()
        if jfall0 or jsw0 == "sec":
            jfall0 = true
            return now.getSeconds_0()
        if jfall0 or jsw0 == "mday":
            jfall0 = true
            return now.getDate_0()
        if jfall0 or jsw0 == "mon":
            jfall0 = true
            return now.getMonth_0()
        if jfall0 or jsw0 == "year":
            jfall0 = true
            return now.getYear_0()
        if jfall0 or jsw0 == "wday":
            jfall0 = true
            return now.getDay_0()
        if jfall0 or jsw0 == "yday":
            jfall0 = true
            var jcN114486 = now.getTime_0()
            if jexc_pending[0] and JThrowable.pending != null: return 0
            var jcN114522 = now.getYear_0()
            if jexc_pending[0] and JThrowable.pending != null: return 0
            var jcN114509 = Date.new().jinit_Date_3(jcN114522, 0, 0)
            if jexc_pending[0] and JThrowable.pending != null: return 0
            return J.jldiv(((jcN114486 - jcN114509.getTime_0())), 86400000)
        if jfall0 or not (jsw0 in ["timestamp", "hour", "min", "sec", "mday", "mon", "year", "wday", "yday"]):
            jfall0 = true
            return 0
        break
    if jexc_pending[0] and JThrowable.pending != null: return 0

func TimeFromStart_0():
    return J.jldiv(self.globalsGameTickTimeDelayHelper.getTimeFromStart_0(), 100)

func NewLine_0():
    return self.commonSeps_pGDUtil.NEW_LINE

func LastTouchId_0():
    return 0

func LastEndedTouchId_0():
    return 0

func StartedTouchCount_0():
    var jcN114846 = GDSceneGlobals.current_0()
    if jexc_pending[0] and JThrowable.pending != null: return 0
    return jcN114846.instructions.startedTouches_0()

func StartedTouchId_1(index):
    var jcN114908 = GDSceneGlobals.current_0()
    if jexc_pending[0] and JThrowable.pending != null: return 0
    return jcN114908.instructions.startedId_1(index)

func TouchX_1(touchId):
    var jcN115004 = GDSceneGlobals.current_0()
    if jexc_pending[0] and JThrowable.pending != null: return 0
    return jcN115004.instructions.touchCoordinate_2(touchId, true)

func TouchY_1(touchId):
    var jcN115104 = GDSceneGlobals.current_0()
    if jexc_pending[0] and JThrowable.pending != null: return 0
    return jcN115104.instructions.touchCoordinate_2(touchId, false)

func TouchX_3(touchId, name, unknown):
    var jcN115194 = TouchX_1(touchId)
    if jexc_pending[0] and JThrowable.pending != null: return 0
    var jcN115230 = GDSceneGlobals.current_0()
    if jexc_pending[0] and JThrowable.pending != null: return 0
    return (((int(jcN115194 + jcN115230.instructions.cameraLeft_1(name)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)

func TouchY_3(touchId, name, unknown):
    var jcN115361 = TouchY_1(touchId)
    if jexc_pending[0] and JThrowable.pending != null: return 0
    var jcN115397 = GDSceneGlobals.current_0()
    if jexc_pending[0] and JThrowable.pending != null: return 0
    return (((int(jcN115361 + jcN115397.instructions.cameraTop_1(name)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)

func ToNumber_1(string):
    return Float.parseFloat_1(string)

func StrLength_1(string):
    return J.s_length_0(string)

func StrFind_2(string, key):
    return J.s_indexOf_1(string, key)

func StrReplaceAll_3(string, find, replace):
    return J.s_replace_2(string, find, replace)

func SubStr_3(string, startIndex, endIndex):
    return J.s_substring_2(string, startIndex, endIndex)

func ToString_1_String(value):
    return value

func ToString_1_int(value):
    if ((abs_1_int(value) > 499)) and not (jexc_pending[0] and JThrowable.pending != null):
        return Integer.toString_1(value)
    elif jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    else:
        return self.smallIntegerSingletonFactory_pGDUtil.getString_1(value)
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()

func ToString_1_long(value):
    return Long.toString_1(value)

func LargeNumberToString_1_long(value):
    return Long.toString_1(value)

func LargeNumberToString_1_float(value):
    return Long.toString_1(J.jd2l(value))

func ToString_1_float(value):
    var jcN116647 = self.fStringMaker_pGDUtil.length_0()
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    self.fStringMaker_pGDUtil.delete_2(0, jcN116647)
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    var jcN116679 = self.fStringMaker_pGDUtil.appendfloat_1(value)
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    return J.d_toString_0(jcN116679)

func ToNotString_1(value):
    return value

