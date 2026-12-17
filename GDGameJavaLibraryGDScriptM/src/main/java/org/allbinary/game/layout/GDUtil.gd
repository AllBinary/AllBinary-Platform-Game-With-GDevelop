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

func SceneWindowWidth_0():
    return self.gameTickDisplayInfoSingleton_pGDUtil.getLastWidth_0()

func SceneWindowHeight_0():
    return self.gameTickDisplayInfoSingleton_pGDUtil.getLastHeight_0()

func Random_1_int(range):
    return self.randomFactory_pGDUtil.getAbsoluteNextInt_1((((int(range + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))

func Random_1_double(range):
    return J.jtofloat((J.jtofloat(self.randomFactory_pGDUtil.getAbsoluteNextInt_1(J.jd2i(((range * 1000.0)))))) / 1000.0)

func RandomFloatInRange_2_double_double(min, max):
    var next = ((max - min))
    var nextF = J.jtofloat(J.jtofloat(next) * 1000.0)
    var nextI = Math.round_1(nextF)
    if JThrowable.any_pending and JThrowable.pending != null: return 0.0
    var random = self.randomFactory_pGDUtil.getAbsoluteNextInt_1(nextI)
    if JThrowable.any_pending and JThrowable.pending != null: return 0.0
    var randomF = J.jtofloat(random)
    var result = J.jtofloat(J.jtofloat(min) + (J.jtofloat(randomF / 1000.0)))
    return result

func RandomFloatInRange_2_float_float(min, max):
    var nextF = J.jtofloat((J.jtofloat(max - min)) * 1000.0)
    var nextI = Math.round_1(nextF)
    if JThrowable.any_pending and JThrowable.pending != null: return 0.0
    var random = self.randomFactory_pGDUtil.getAbsoluteNextInt_1(nextI)
    if JThrowable.any_pending and JThrowable.pending != null: return 0.0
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

func GlobalVariableString_1(value):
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

func MouseX_2(string, value):
    return self.gameGlobalsFactory_pGDUtil.point.getX_0()

func MouseY_2(string, value):
    return self.gameGlobalsFactory_pGDUtil.point.getY_0()

func CameraX_2(string, value):
    return 0

func CameraY_2(string, value):
    return 0

func CameraWidth_2(string, value):
    return self.gameTickDisplayInfoSingleton_pGDUtil.getLastWidth_0()

func TimerElapsedTime_1(timeDelayHelper):
    return J.jdiv(timeDelayHelper.getElapsed_1(self.globalsGameTickTimeDelayHelper.lastStartTime), 1000)

func floor_1_int(value):
    return value

func floor_1_long(value):
    return J.jtofloat(value)

func floor_1_float(value):
    return J.jtofloat(Math.floor_1(float(value)))

func mod_2(value, mod):
    return J.jrem(value, mod)

func round_1_int(value):
    return value

func round_1_long(value):
    return value

func round_1_float(value):
    return J.jtofloat(Math.round_1(value))

func abs_1_int(value):
    return Math.abs_1(value)

func abs_1_float(value):
    return Math.abs_1(value)

func log2_1(value):
    return Math.log_1(float(value))

func sin_1(angle):
    return Math.sin_1(angle)

func cos_1(angle):
    return Math.cos_1(angle)

func min_2(min, max):
    return Math.min_2(min, max)

func max_2(min, max):
    return Math.max_2(min, max)

func ceil_1(value):
    return J.jd2i(Math.ceil_1(value))

func ToRad_1(angdeg):
    return angdeg

func TimeFromStart_0():
    return J.jdiv(self.globalsGameTickTimeDelayHelper.getTimeFromStart_0(), 100)

func NewLine_0():
    return self.commonSeps_pGDUtil.NEW_LINE

func LastTouchId_0():
    return 0

func LastEndedTouchId_0():
    return 0

func TouchX_3(touchId, name, unknown):
    return 0

func TouchY_3(touchId, name, unknown):
    return 0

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
    if (abs_1_int(value) > 499):
        return Integer.toString_1(value)
    else:
        return self.smallIntegerSingletonFactory_pGDUtil.getString_1(value)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

func ToString_1_long(value):
    return Long.toString_1(value)

func LargeNumberToString_1_long(value):
    return Long.toString_1(value)

func LargeNumberToString_1_float(value):
    return Long.toString_1(J.jd2l(value))

func ToString_1_float(value):
    self.fStringMaker_pGDUtil.delete_2(0, self.fStringMaker_pGDUtil.length_0())
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return J.d_toString_0(self.fStringMaker_pGDUtil.appendfloat_1(value))

func ToNotString_1(value):
    return value

