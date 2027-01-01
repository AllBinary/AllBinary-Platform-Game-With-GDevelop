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
var placementDepthBase = 0
var gdLayerName = ""
var sharedFrame = null
var rotationP = 0.0
var rotationZP = 0.0
var angleP = 0
var movement_angle = 0
var scaleX = 1.0
var scaleY = 1.0
var initScaleX = 1.0
var initScaleY = 1.0
var customScale = 1.0
var maskAnchorX = 0.0
var maskAnchorY = 0.0
var animation = 0
var video = null
var turrets_pGDObject = null
var timeScale = 1.0
var animationMixingDuration = 0.0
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
var remainderX_pGDObject = 0.0
var remainderY_pGDObject = 0.0
var centeredParts = null
var animationParts = null
var orbitSurface = false
var boxOriginX = 0.0
var boxOriginY = 0.0
var centerAtOrigin_pGDObject = false
var offsetX_pGDObject = 0.0
var offsetY_pGDObject = 1.00
static var NO_SHARED_FRAME = null
static func jget_NO_SHARED_FRAME():
    jclinit_GDObject()
    return NO_SHARED_FRAME
static func jset_NO_SHARED_FRAME(value):
    jclinit_GDObject()
    NO_SHARED_FRAME = value
    return value
static var NO_TURRETS = null
static func jget_NO_TURRETS():
    jclinit_GDObject()
    return NO_TURRETS
static func jset_NO_TURRETS(value):
    jclinit_GDObject()
    NO_TURRETS = value
    return value
static var NO_PARTS = null
static func jget_NO_PARTS():
    jclinit_GDObject()
    return NO_PARTS
static func jset_NO_PARTS(value):
    jclinit_GDObject()
    NO_PARTS = value
    return value
static var NO_ANIMATION_PARTS = null
static func jget_NO_ANIMATION_PARTS():
    jclinit_GDObject()
    return NO_ANIMATION_PARTS
static func jset_NO_ANIMATION_PARTS(value):
    jclinit_GDObject()
    NO_ANIMATION_PARTS = value
    return value

static var jclinitstate_GDObject = false
static func jclinit_GDObject():
    if jclinitstate_GDObject:
        return
    jclinitstate_GDObject = true
    NO_SHARED_FRAME = J.jnewarray(0, null)
    NO_TURRETS = J.jnewarray(0, null)
    NO_PARTS = J.jnewarray(0, null)
    NO_ANIMATION_PARTS = J.jnewarray(0, null)

func jfields_GDObject():
    self.logUtil = LogUtil.getInstance_0()
    self.noDecimalTrigTable_pGDObject = NoDecimalTrigTable.getInstance_0()
    self.initialVariables = GDInitialVariables.getInstance_0()
    self.behaviorArray = J.jnewarray(GDBehaviorUtil.getInstance_0().MAX, null)
    self.isBehaviorEnabledArray = J.jnewarray(10, false)
    self.hasBehaviorArray = J.jnewarray(10, false)
    self.sharedFrame = GDObject.NO_SHARED_FRAME
    self.video = GDVideoTimeline.jget_EMPTY()
    self.turrets_pGDObject = GDObject.NO_TURRETS
    self.basicColor = BasicColorFactory.getInstance_0().NULL_COLOR
    self.centeredParts = GDObject.NO_PARTS
    self.animationParts = GDObject.NO_ANIMATION_PARTS
    self.offsetX_pGDObject = GDConfig.getInstance_0().getInverseScale_0()
    return self

func configureTurret_7(name, minimum, maximum, speedMax, acceleration, deceleration, rotate):
    var configured = J.jnewarray((((int(J.jlen(self.turrets_pGDObject) + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), null)
    System.arraycopy_5(self.turrets_pGDObject, 0, configured, 0, J.jlen(self.turrets_pGDObject))
    if jexc_pending[0] and JThrowable.pending != null: return
    var jcN112581 = GDTurret.new().jinit_GDTurret_7(name, minimum, maximum, speedMax, acceleration, deceleration, rotate)
    if jexc_pending[0] and JThrowable.pending != null: return
    configured[J.jlen(self.turrets_pGDObject)] = jcN112581
    if jexc_pending[0] and JThrowable.pending != null: return
    self.turrets_pGDObject = configured

func turret_1(name):
    for turret in J.jiterable(self.turrets_pGDObject):
        if J.s_equals_1(turret.name, name):
            return turret
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    JThrowable.jraise(IllegalArgumentException.new().jinit_IllegalArgumentException_1((J.jstrs("Unknown turret ") + J.jstrs(name))))
    return J.jnil()

func configureClip_5(frames, strip, rate, loop, volume):
    var jcN113075 = GDVideoTimeline.new().jinit_GDVideoTimeline_5(frames, strip, rate, loop, volume)
    if jexc_pending[0] and JThrowable.pending != null: return
    self.video = jcN113075
    if jexc_pending[0] and JThrowable.pending != null: return

func jinit_GDObject_4(width, height, name, type):
    jclinit_GDObject()
    super.jinit_JObject_0()
    self.jfields_GDObject()
    self.name = name
    self.type = type
    updateSize_2(width, height)
    if jexc_pending[0] and JThrowable.pending != null: return self
    var features = Features.getInstance_0()
    if jexc_pending[0] and JThrowable.pending != null: return self
    var openGLFeatureFactory = OpenGLFeatureFactory.getInstance_0()
    if jexc_pending[0] and JThrowable.pending != null: return self
    var jcN113813 = features.isFeature_1(openGLFeatureFactory.OPENGL_2D_AND_3D)
    if jexc_pending[0] and JThrowable.pending != null: return self
    if ((jcN113813 or features.isFeature_1(openGLFeatureFactory.OPENGL_3D))) and not (jexc_pending[0] and JThrowable.pending != null):
        var jcN113950 = BaseOffsetBehavior.getInstance_0()
        if jexc_pending[0] and JThrowable.pending != null: return self
        self.offsetBehavior_pGDObject = jcN113950
        if jexc_pending[0] and JThrowable.pending != null: return self
    elif jexc_pending[0] and JThrowable.pending != null: return self
    else:
        var jcN113907 = OffsetBehavior.getInstance_0()
        if jexc_pending[0] and JThrowable.pending != null: return self
        self.offsetBehavior_pGDObject = jcN113907
        if jexc_pending[0] and JThrowable.pending != null: return self
    if jexc_pending[0] and JThrowable.pending != null: return self
    return self

func set_4_String_double_double_int(unknown, x, y, zOrder):
    set_4_String_int_int_int(unknown, J.jd2i(x), J.jd2i(y), zOrder)
    if jexc_pending[0] and JThrowable.pending != null: return

func set_4_String_int_int_int(unknown, x, y, zOrder):
    self.xP = x
    self.yP = y
    self.remainderX_pGDObject = 0.0
    self.remainderY_pGDObject = 0.0
    self.zOrder = zOrder
    self.placementDepthBase = 0

func updateScale_2(scaleX, scaleY):
    self.initScaleX = scaleX
    self.initScaleY = scaleY
    updateSize_2(J.jd2i((J.jtofloat(J.jtofloat(self.width) * scaleX))), J.jd2i((J.jtofloat(J.jtofloat(self.height) * scaleY))))
    if jexc_pending[0] and JThrowable.pending != null: return

func updateSize_2(width, height):
    self.width = width
    self.height = height
    self.halfWidth_pGDObject = J.jdiv(width, 2)
    self.halfHeight_pGDObject = J.jdiv(height, 2)

func hasEffect_1(name):
    return false

func usesMultipleDirections_0():
    return false

func Direction_0():
    return directionOrAngle_0()

func Animation__0():
    return self.animation

func directionOrAngle_0():
    var angle = Angle_0()
    if jexc_pending[0] and JThrowable.pending != null: return 0
    if usesMultipleDirections_0():
        var normalized = J.jrem(((((int((J.jrem(angle, 360)) + 360) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)), 360)
        return J.jrem((J.jdiv(((((int(normalized + 22) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)), 45)), 8)
    if jexc_pending[0] and JThrowable.pending != null: return 0
    return angle

func ForceAngle_0():
    return self.forceAngle

func animationFrameCount_0():
    return 0

func setAnimationByIndex_1(index):
    var jcN115430 = getAnimationFromIndex_1(index)
    if jexc_pending[0] and JThrowable.pending != null: return false
    return setAnimation_1(jcN115430)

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

func addX_1(change):
    self.remainderX_pGDObject = (self.remainderX_pGDObject + change)
    var delta = J.jd2i(Math.round_1(self.remainderX_pGDObject))
    if jexc_pending[0] and JThrowable.pending != null: return
    self.remainderX_pGDObject = (self.remainderX_pGDObject - float(delta))
    self.xP = (((int(self.xP + delta) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)

func setX_1_double(x):
    setX_1_int(J.jd2i(x))
    if jexc_pending[0] and JThrowable.pending != null: return

func setX_1_int(x):
    self.xP = x

func addY_1(change):
    self.remainderY_pGDObject = (self.remainderY_pGDObject + change)
    var delta = J.jd2i(Math.round_1(self.remainderY_pGDObject))
    if jexc_pending[0] and JThrowable.pending != null: return
    self.remainderY_pGDObject = (self.remainderY_pGDObject - float(delta))
    self.yP = (((int(self.yP + delta) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)

func setY_1_double(y):
    setY_1_int(J.jd2i(y))
    if jexc_pending[0] and JThrowable.pending != null: return

func setY_1_int(y):
    self.yP = y

func X_0():
    return self.xP

func Y_0():
    return self.yP

func AngleToObject_1(other):
    var jcN116740 = other.CenterX_0()
    if jexc_pending[0] and JThrowable.pending != null: return 0
    var jcN116756 = other.CenterY_0()
    if jexc_pending[0] and JThrowable.pending != null: return 0
    return AngleToPosition_2(jcN116740, jcN116756)

func AngleToPosition_2(x, y):
    var jcN116897 = CenterY_0()
    if jexc_pending[0] and JThrowable.pending != null: return 0
    var jcN116921 = CenterX_0()
    if jexc_pending[0] and JThrowable.pending != null: return 0
    return J.jd2i(Math.round_1(Math.toDegrees_1(Math.atan2_2((((int(y - jcN116897) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (((int(x - jcN116921) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)))))

func BoundingBoxLeft_0():
    return X_0()

func BoundingBoxBottom_0():
    return Y2_0()

func BoundingBoxTop_0():
    return Y_0()

func XFromAngleAndDistance_2(degrees, distance):
    var jcN117144 = CenterX_0()
    if jexc_pending[0] and JThrowable.pending != null: return 0.0
    return (float(jcN117144) + (distance * Math.cos_1(Math.toRadians_1(degrees))))

func YFromAngleAndDistance_2(degrees, distance):
    var jcN117292 = CenterY_0()
    if jexc_pending[0] and JThrowable.pending != null: return 0.0
    return (float(jcN117292) + (distance * Math.sin_1(Math.toRadians_1(degrees))))

func BoundingBoxCenterX_0():
    return CenterX_0()

func BoundingBoxCenterY_0():
    return CenterY_0()

func BoundingBoxRight_0():
    return X2_0()

func ScaleX_0():
    return self.scaleX

func ScaleY_0():
    return self.scaleY

func collisionParts_0():
    return (self.animationParts[self.animation] if ((self.animation >= 0) and (self.animation < J.jlen(self.animationParts))) else self.centeredParts)

func intersectsCenteredParts_1(box):
    if ((self.scaleX == 0.0) or (self.scaleY == 0.0)):
        return false
    var jcN118207 = box.X_0()
    if jexc_pending[0] and JThrowable.pending != null: return false
    var jrN118227 = box.width
    var jrN118253 = box.boxOriginX
    var jrN118286 = box.scaleX
    var jcN118306 = X_0()
    if jexc_pending[0] and JThrowable.pending != null: return false
    var cx = (float(((((float(jcN118207) + (float(jrN118227) * 0.5)) - (jrN118253 * float(Math.abs_1(jrN118286)))) - float(jcN118306)))) / float(self.scaleX))
    if jexc_pending[0] and JThrowable.pending != null: return false
    var jcN118380 = box.Y_0()
    if jexc_pending[0] and JThrowable.pending != null: return false
    var jrN118400 = box.height
    var jrN118426 = box.boxOriginY
    var jrN118459 = box.scaleY
    var jcN118479 = Y_0()
    if jexc_pending[0] and JThrowable.pending != null: return false
    var cy = (float(((((float(jcN118380) + (float(jrN118400) * 0.5)) - (jrN118426 * float(Math.abs_1(jrN118459)))) - float(jcN118479)))) / float(self.scaleY))
    if jexc_pending[0] and JThrowable.pending != null: return false
    var jcN118551 = (float((float(box.width) * 0.5)) / float(self.scaleX))
    if jexc_pending[0] and JThrowable.pending != null: return false
    var halfWidth = Math.abs_1(jcN118551)
    if jexc_pending[0] and JThrowable.pending != null: return false
    var jcN118641 = (float((float(box.height) * 0.5)) / float(self.scaleY))
    if jexc_pending[0] and JThrowable.pending != null: return false
    var halfHeight = Math.abs_1(jcN118641)
    if jexc_pending[0] and JThrowable.pending != null: return false
    for vertices in J.jiterable(collisionParts_0()):
        var separated = false
        if true:
            var edge = J.jint(-4)
            var jfor0 = true
            while true:
                if jfor0:
                    jfor0 = false
                else:
                    edge = (((int(edge + 2) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                if not (((edge < J.jlen(vertices)))): break
                var next = (0 if ((((int(edge + 2) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) == J.jlen(vertices)) else (((int(edge + 2) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
                var nx = (float(((1 if (edge == J.jint(-4)) else 0))) if (edge < 0) else (vertices[(((int(next + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)] - vertices[(((int(edge + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)]))
                var ny = (float(((1 if (edge == J.jint(-2)) else 0))) if (edge < 0) else (vertices[edge] - vertices[next]))
                if ((nx == 0.0) and (ny == 0.0)):
                    continue
                var radius = ((halfWidth * Math.abs_1(nx)) + (halfHeight * Math.abs_1(ny)))
                if jexc_pending[0] and JThrowable.pending != null: return false
                var min = Double.POSITIVE_INFINITY
                var max = Double.NEGATIVE_INFINITY
                if true:
                    var point = 0
                    while ((point < J.jlen(vertices))):
                        var distance = ((((vertices[point] - cx)) * nx) + (((vertices[(((int(point + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)] - cy)) * ny))
                        min = Math.min_2(min, distance)
                        if jexc_pending[0] and JThrowable.pending != null: return false
                        max = Math.max_2(max, distance)
                        if jexc_pending[0] and JThrowable.pending != null: return false
                        point = (((int(point + 2) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                if jexc_pending[0] and JThrowable.pending != null: return false
                if ((min > radius) or (max < (-radius))):
                    separated = true
                    break
        if jexc_pending[0] and JThrowable.pending != null: return false
        if (not separated):
            return true
    if jexc_pending[0] and JThrowable.pending != null: return false
    return false

func rotateAboutOrigin_2(originX, originY):
    self.centerAtOrigin_pGDObject = true
    var jcN120095 = Angle_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    var radians = Math.toRadians_1(float(jcN120095))
    if jexc_pending[0] and JThrowable.pending != null: return
    var cosine = Math.cos_1(radians)
    if jexc_pending[0] and JThrowable.pending != null: return
    var sine = Math.sin_1(radians)
    if jexc_pending[0] and JThrowable.pending != null: return
    var x = ((float(self.width) * 0.5) - originX)
    var y = ((float(self.height) * 0.5) - originY)
    self.boxOriginX = ((float(self.width) * 0.5) - (((x * cosine) - (y * sine))))
    self.boxOriginY = ((float(self.height) * 0.5) - (((x * sine) + (y * cosine))))

func CenterX_0():
    return (X_0() if self.centerAtOrigin_pGDObject else (((int((((int(X_0() + J.jdiv(self.width, 2)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) - J.jd2i(((float(self.width) * self.maskAnchorX)))) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))

func CenterY_0():
    return (Y_0() if self.centerAtOrigin_pGDObject else (((int((((int(Y_0() + J.jdiv(self.height, 2)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) - J.jd2i(((float(self.height) * self.maskAnchorY)))) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))

func X2_0():
    return (((int(self.xP + self.width) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)

func Y2_0():
    return (((int(self.yP + self.height) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)

func PointX_1(point):
    var adjustedAngle = self.angleP
    while ((adjustedAngle > 359)):
        adjustedAngle = (((int(adjustedAngle - 360) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
    while ((adjustedAngle < 0)):
        adjustedAngle = (((int(adjustedAngle + 360) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
    var jcN121262 = self.noDecimalTrigTable_pGDObject.cos_1(adjustedAngle)
    if jexc_pending[0] and JThrowable.pending != null: return 0
    var jcN121303 = point.getX_0()
    if jexc_pending[0] and JThrowable.pending != null: return 0
    var x = J.jdiv(J.jd2i(((jcN121262 * ((((int((((int(jcN121303 - self.halfWidth_pGDObject) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) - (J.jdiv(self.halfWidth_pGDObject, 2))) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))))), self.noDecimalTrigTable_pGDObject.SCALE)
    if jexc_pending[0] and JThrowable.pending != null: return 0
    return J.jd2i(((J.jtofloat(J.jtofloat(self.xP) + (J.jtofloat(J.jtofloat(x) * self.offsetX_pGDObject))) + self.offsetBehavior_pGDObject.PointX_1(self.halfWidth_pGDObject))))

func PointY_1(point):
    var adjustedAngle = self.angleP
    while ((adjustedAngle > 359)):
        adjustedAngle = (((int(adjustedAngle - 360) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
    while ((adjustedAngle < 0)):
        adjustedAngle = (((int(adjustedAngle + 360) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
    if ((point.getX_0() > self.halfWidth_pGDObject)) and not (jexc_pending[0] and JThrowable.pending != null):
        var jcN122019 = self.noDecimalTrigTable_pGDObject.sin_1(adjustedAngle)
        if jexc_pending[0] and JThrowable.pending != null: return 0
        var jcN122056 = point.getY_0()
        if jexc_pending[0] and JThrowable.pending != null: return 0
        var y = J.jdiv(J.jd2i(((jcN122019 * ((((int(jcN122056 - (J.jdiv(self.halfHeight_pGDObject, 2))) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))))), self.noDecimalTrigTable_pGDObject.SCALE)
        if jexc_pending[0] and JThrowable.pending != null: return 0
        return J.jd2i(((J.jtofloat(J.jtofloat(self.yP) + (J.jtofloat(J.jtofloat(y) * self.offsetY_pGDObject))) + self.offsetBehavior_pGDObject.PointY_1(self.halfHeight_pGDObject))))
    elif jexc_pending[0] and JThrowable.pending != null: return 0
    else:
        var jcN121759 = self.noDecimalTrigTable_pGDObject.sin_1(adjustedAngle)
        if jexc_pending[0] and JThrowable.pending != null: return 0
        var jcN121800 = point.getY_0()
        if jexc_pending[0] and JThrowable.pending != null: return 0
        var y = J.jdiv(J.jd2i(((jcN121759 * J.jint(-((((int(jcN121800 - (J.jdiv(self.halfHeight_pGDObject, 2))) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)))))), self.noDecimalTrigTable_pGDObject.SCALE)
        if jexc_pending[0] and JThrowable.pending != null: return 0
        return J.jd2i(((J.jtofloat(J.jtofloat(self.yP) + (J.jtofloat(J.jtofloat(y) * self.offsetY_pGDObject))) + self.offsetBehavior_pGDObject.PointY_1(self.halfHeight_pGDObject))))
    if jexc_pending[0] and JThrowable.pending != null: return 0

func setAngle_1(angle):
    self.angleP = angle

func setAngle_2(angle, gameLayer):
    self.updateSinceSetAngle = false
    var adjustedAngle = angle
    while ((adjustedAngle > 359)):
        adjustedAngle = J.jshort((((int(adjustedAngle - 360) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
    while ((adjustedAngle < 0)):
        adjustedAngle = J.jshort((((int(adjustedAngle + 360) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
    var change = J.jshort(((((int(adjustedAngle - self.angleP) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)))
    self.angleP = adjustedAngle
    gameLayer.setRotation_1(change)
    if jexc_pending[0] and JThrowable.pending != null: return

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
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    var gdObjectStrings = GDObjectStrings.getInstance_0()
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    var positionStrings = PositionStrings.getInstance_0()
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    var commonLabels = CommonLabels.getInstance_0()
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    var stringBuilder = StringMaker.new().jinit_StringMaker_0()
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    var jrN123628 = gdObjectStrings.GDOBJECT
    var jcN123655 = CommonSeps.getInstance_0()
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    var jcN123576 = stringBuilder.append_1(jrN123628).append_1(jcN123655.COLON).append_1(self.name).append_1(commonSeps.SPACE).append_1(positionStrings.X_LABEL).appendint_1(self.xP)
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    var jcN123562 = jcN123576.append_1(positionStrings.Y_LABEL).appendint_1(self.yP)
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    var jcN123548 = jcN123562.append_1(commonLabels.WIDTH_LABEL).appendint_1(self.width)
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    var jcN123534 = jcN123548.append_1(commonLabels.HEIGHT_LABEL).appendint_1(self.height)
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    return J.d_toString_0(jcN123534)

func toString_0():
    var commonSeps = CommonSeps.getInstance_0()
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    var graphicsStrings = GraphicsStrings.getInstance_0()
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    var positionStrings = PositionStrings.getInstance_0()
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    var commonLabels = CommonLabels.getInstance_0()
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    var gdObjectStrings = GDObjectStrings.getInstance_0()
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    var stringBuilder = StringMaker.new().jinit_StringMaker_0()
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    var jrN124503 = gdObjectStrings.GDOBJECT
    var jcN124530 = CommonSeps.getInstance_0()
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    var jcN124566 = hashCode_0()
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    var jcN124465 = stringBuilder.append_1(jrN124503).append_1(jcN124530.COLON).append_1(self.name).appendint_1(jcN124566)
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    var jcN124444 = jcN124465.append_1(commonSeps.SPACE).append_1(positionStrings.X_LABEL).appendint_1(self.xP)
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    var jcN124430 = jcN124444.append_1(positionStrings.Y_LABEL).appendint_1(self.yP)
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    var jcN124409 = jcN124430.append_1(commonSeps.SPACE).append_1(positionStrings.Z_LABEL).appendint_1(self.zOrder)
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    var jcN124383 = jcN124409.append_1(commonSeps.SPACE).append_1(commonLabels.WIDTH_LABEL).appendint_1(self.width)
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    var jcN124362 = jcN124383.append_1(commonSeps.SPACE).append_1(commonLabels.HEIGHT_LABEL).appendint_1(self.height)
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    var jcN124341 = jcN124362.append_1(commonSeps.SPACE).append_1(commonLabels.WIDTH_LABEL).appendint_1(self.halfWidth_pGDObject)
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    var jcN124320 = jcN124341.append_1(commonSeps.SPACE).append_1(commonLabels.HEIGHT_LABEL).appendint_1(self.halfHeight_pGDObject)
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    var jcN124299 = jcN124320.append_1(commonSeps.SPACE).append_1(graphicsStrings.ANIMATION).appendint_1(self.animation)
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    var jcN124271 = jcN124299.append_1(commonSeps.SPACE).append_1(graphicsStrings.ANGLE).append_1(commonSeps.COLON).appendint_1(self.angleP)
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    var jcN124243 = jcN124271.append_1(commonSeps.SPACE).append_1(graphicsStrings.MOVEMENT_ANGLE).append_1(commonSeps.COLON).appendint_1(self.movement_angle)
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    var jcN124215 = jcN124243.append_1(commonSeps.SPACE).append_1(graphicsStrings.ROTATION).append_1(commonSeps.COLON).appendfloat_1(self.rotationP)
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    var jcN124187 = jcN124215.append_1(commonSeps.SPACE).append_1(graphicsStrings.OPACITY).append_1(commonSeps.COLON).appendfloat_1(self.opacity)
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    return J.d_toString_0(jcN124187)

