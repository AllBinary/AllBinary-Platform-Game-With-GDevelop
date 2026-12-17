# Generated Code Do Not Modify
# package org.allbinary.game.layout
class_name GDObject
extends JObject

const jinterfaces_GDObject = " "
const jclassname_GDObject = "org.allbinary.game.layout.GDObject"
var logUtil = null
var noDecimalTrigTable_pGDObject = null
var initialVariables = null
var name = null
var type = null
var behaviorArray = null
var isBehaviorEnabledArray = null
var hasBehaviorArray = null
var offsetBehavior_pGDObject = null
var xP = 0
var yP = 0
var zOrder = 0
var rotationP = 0.0
var rotationZP = 0.0
var angleP = 0
var movement_angle = 0
var scaleX = 1.0
var scaleY = 1.0
var initScaleX = 1.0
var initScaleY = 1.0
var customScale = 1.0
var animation = 0
var timeScale = 1.0
var opacity = 255.0
var basicColor = null
var widthAtInitialScale = 0
var heightAtInitialScale = 0
var width = 0
var height = 0
var halfWidth_pGDObject = 0
var halfHeight_pGDObject = 0
var updateSinceSetAngle = false
var forceAngle = 0
var offsetX_pGDObject = 0.0
var offsetY_pGDObject = 1.00

func jfields_GDObject():
    self.logUtil = LogUtil.getInstance_0()
    self.noDecimalTrigTable_pGDObject = NoDecimalTrigTable.getInstance_0()
    self.initialVariables = GDInitialVariables.getInstance_0()
    self.behaviorArray = J.jnewarray(GDBehaviorUtil.getInstance_0().MAX, null)
    self.isBehaviorEnabledArray = J.jnewarray(10, false)
    self.hasBehaviorArray = J.jnewarray(10, false)
    self.basicColor = BasicColorFactory.getInstance_0().NULL_COLOR
    self.offsetX_pGDObject = GDConfig.getInstance_0().getInverseScale_0()
    return self

func jinit_GDObject_4(width, height, name, type):
    super.jinit_JObject_0()
    self.jfields_GDObject()
    self.name = name
    self.type = type
    updateSize_2(width, height)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var features = Features.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var openGLFeatureFactory = OpenGLFeatureFactory.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    if (features.isFeature_1(openGLFeatureFactory.OPENGL_2D_AND_3D) or features.isFeature_1(openGLFeatureFactory.OPENGL_3D)):
        self.offsetBehavior_pGDObject = BaseOffsetBehavior.getInstance_0()
        if JThrowable.any_pending and JThrowable.pending != null: return self
    else:
        self.offsetBehavior_pGDObject = OffsetBehavior.getInstance_0()
        if JThrowable.any_pending and JThrowable.pending != null: return self
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func set_4(unknown, x, y, zOrder):
    self.xP = x
    self.yP = y
    self.zOrder = zOrder

func updateScale_2(scaleX, scaleY):
    self.initScaleX = scaleX
    self.initScaleY = scaleY
    updateSize_2(J.jd2i((J.jtofloat(J.jtofloat(self.width) * scaleX))), J.jd2i((J.jtofloat(J.jtofloat(self.height) * scaleY))))
    if JThrowable.any_pending and JThrowable.pending != null: return

func updateSize_2(width, height):
    self.width = width
    self.height = height
    self.halfWidth_pGDObject = J.jdiv(width, 2)
    self.halfHeight_pGDObject = J.jdiv(height, 2)

func ForceAngle_0():
    return self.forceAngle

func getAnimationFromIndex_1(index):
    return StringUtil.getInstance_0().EMPTY_STRING

func getAnimation_1(animationName):
    JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_0())
    return J.jnil()

func setAnimation_1(animationName):
    return false

func Width_1(graphicsCanBeNull):
    return self.width

func Height_1(graphicsCanBeNull):
    return self.height

func setX_1_double(x):
    setX_1_int(J.jd2i(x))
    if JThrowable.any_pending and JThrowable.pending != null: return

func setX_1_int(x):
    self.xP = x

func setY_1_double(y):
    setY_1_int(J.jd2i(y))
    if JThrowable.any_pending and JThrowable.pending != null: return

func setY_1_int(y):
    self.yP = y

func X_0():
    return self.xP

func Y_0():
    return self.yP

func X2_0():
    return (((int(self.xP + self.width) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)

func Y2_0():
    return (((int(self.yP + self.height) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)

func PointX_1(point):
    var adjustedAngle = self.angleP
    while (adjustedAngle > 359):
        adjustedAngle = (((int(adjustedAngle - 360) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
    while (adjustedAngle < 0):
        adjustedAngle = (((int(adjustedAngle + 360) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
    var x = J.jdiv(J.jd2i(((self.noDecimalTrigTable_pGDObject.cos_1(adjustedAngle) * ((((int((((int(point.getX_0() - self.halfWidth_pGDObject) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) - (J.jdiv(self.halfWidth_pGDObject, 2))) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))))), self.noDecimalTrigTable_pGDObject.SCALE)
    if JThrowable.any_pending and JThrowable.pending != null: return 0
    return J.jd2i(((J.jtofloat(J.jtofloat(self.xP) + (J.jtofloat(J.jtofloat(x) * self.offsetX_pGDObject))) + self.offsetBehavior_pGDObject.PointX_1(self.halfWidth_pGDObject))))

func PointY_1(point):
    var adjustedAngle = self.angleP
    while (adjustedAngle > 359):
        adjustedAngle = (((int(adjustedAngle - 360) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
    while (adjustedAngle < 0):
        adjustedAngle = (((int(adjustedAngle + 360) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
    if (point.getX_0() > self.halfWidth_pGDObject):
        var y = J.jdiv(J.jd2i(((self.noDecimalTrigTable_pGDObject.sin_1(adjustedAngle) * ((((int(point.getY_0() - (J.jdiv(self.halfHeight_pGDObject, 2))) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))))), self.noDecimalTrigTable_pGDObject.SCALE)
        if JThrowable.any_pending and JThrowable.pending != null: return 0
        return J.jd2i(((J.jtofloat(J.jtofloat(self.yP) + (J.jtofloat(J.jtofloat(y) * self.offsetY_pGDObject))) + self.offsetBehavior_pGDObject.PointY_1(self.halfHeight_pGDObject))))
    else:
        var y = J.jdiv(J.jd2i(((self.noDecimalTrigTable_pGDObject.sin_1(adjustedAngle) * J.jint(-((((int(point.getY_0() - (J.jdiv(self.halfHeight_pGDObject, 2))) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)))))), self.noDecimalTrigTable_pGDObject.SCALE)
        if JThrowable.any_pending and JThrowable.pending != null: return 0
        return J.jd2i(((J.jtofloat(J.jtofloat(self.yP) + (J.jtofloat(J.jtofloat(y) * self.offsetY_pGDObject))) + self.offsetBehavior_pGDObject.PointY_1(self.halfHeight_pGDObject))))
    if JThrowable.any_pending and JThrowable.pending != null: return 0

func setAngle_1(angle):
    self.angleP = angle

func setAngle_2(angle, gameLayer):
    self.updateSinceSetAngle = false
    var adjustedAngle = angle
    while (adjustedAngle > 359):
        adjustedAngle = J.jshort((((int(adjustedAngle - 360) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
    while (adjustedAngle < 0):
        adjustedAngle = J.jshort((((int(adjustedAngle + 360) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
    self.angleP = adjustedAngle
    gameLayer.setRotation_1(adjustedAngle)
    if JThrowable.any_pending and JThrowable.pending != null: return

func Angle_1(gameLayer):
    return self.angleP

func Angle_0():
    return self.angleP

func Variable_1_int(value):
    return value

func Variable_1_float(value):
    return value

func VariableChildCount_1_intArr(array):
    return J.jlen(array)

func VariableChildCount_1_StringArr(array):
    return J.jlen(array)

func ObjectName_0():
    return self.name

func reset_0():
    pass

func getBehavior_1(index):
    return self.behaviorArray[index]

func toShortString_0():
    var commonSeps = CommonSeps.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var gdObjectStrings = GDObjectStrings.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var positionStrings = PositionStrings.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var commonLabels = CommonLabels.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var stringBuilder = StringMaker.new().jinit_StringMaker_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return J.d_toString_0(stringBuilder.append_1(gdObjectStrings.GDOBJECT).append_1(CommonSeps.getInstance_0().COLON).append_1(self.name).append_1(commonSeps.SPACE).append_1(positionStrings.X_LABEL).appendint_1(self.xP).append_1(positionStrings.Y_LABEL).appendint_1(self.yP).append_1(commonLabels.WIDTH_LABEL).appendint_1(self.width).append_1(commonLabels.HEIGHT_LABEL).appendint_1(self.height))

func toString_0():
    var commonSeps = CommonSeps.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var graphicsStrings = GraphicsStrings.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var positionStrings = PositionStrings.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var commonLabels = CommonLabels.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var gdObjectStrings = GDObjectStrings.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var stringBuilder = StringMaker.new().jinit_StringMaker_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return J.d_toString_0(stringBuilder.append_1(gdObjectStrings.GDOBJECT).append_1(CommonSeps.getInstance_0().COLON).append_1(self.name).appendint_1(hashCode_0()).append_1(commonSeps.SPACE).append_1(positionStrings.X_LABEL).appendint_1(self.xP).append_1(positionStrings.Y_LABEL).appendint_1(self.yP).append_1(commonSeps.SPACE).append_1(positionStrings.Z_LABEL).appendint_1(self.zOrder).append_1(commonSeps.SPACE).append_1(commonLabels.WIDTH_LABEL).appendint_1(self.width).append_1(commonSeps.SPACE).append_1(commonLabels.HEIGHT_LABEL).appendint_1(self.height).append_1(commonSeps.SPACE).append_1(commonLabels.WIDTH_LABEL).appendint_1(self.halfWidth_pGDObject).append_1(commonSeps.SPACE).append_1(commonLabels.HEIGHT_LABEL).appendint_1(self.halfHeight_pGDObject).append_1(commonSeps.SPACE).append_1(graphicsStrings.ANIMATION).appendint_1(self.animation).append_1(commonSeps.SPACE).append_1(graphicsStrings.ANGLE).append_1(commonSeps.COLON).appendint_1(self.angleP).append_1(commonSeps.SPACE).append_1(graphicsStrings.MOVEMENT_ANGLE).append_1(commonSeps.COLON).appendint_1(self.movement_angle).append_1(commonSeps.SPACE).append_1(graphicsStrings.ROTATION).append_1(commonSeps.COLON).appendfloat_1(self.rotationP).append_1(commonSeps.SPACE).append_1(graphicsStrings.OPACITY).append_1(commonSeps.COLON).appendfloat_1(self.opacity))

