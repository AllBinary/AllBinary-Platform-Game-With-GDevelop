# Generated Code Do Not Modify
# package org.allbinary.game.canvas
class_name GDTopDownMotion
extends JObject

const jinterfaces_GDTopDownMotion = " "
const jclassname_GDTopDownMotion = "org.allbinary.game.canvas.GDTopDownMotion"
var motions_pGDTopDownMotion = null
var bounds_pGDTopDownMotion = null

func jfields_GDTopDownMotion():
    self.motions_pGDTopDownMotion = WeakHashMap.new().jinit_WeakHashMap_0()
    self.bounds_pGDTopDownMotion = HashMap.new().jinit_HashMap_0()
    return self

func jinit_GDTopDownMotion_0():
    super.jinit_JObject_0()
    self.jfields_GDTopDownMotion()
    return self

func reset_0():
    self.motions_pGDTopDownMotion.clear_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    self.bounds_pGDTopDownMotion.clear_0()
    if jexc_pending[0] and JThrowable.pending != null: return

func grid_4(layer, cellSize, offsetX, offsetY):
    var motion = motion_1(layer)
    if jexc_pending[0] and JThrowable.pending != null: return
    motion.cellSize = cellSize
    motion.offsetX = offsetX
    motion.offsetY = offsetY

func usesGrid_1(layer):
    var jcN115702 = self.motions_pGDTopDownMotion.containsKey_1(layer)
    if jexc_pending[0] and JThrowable.pending != null: return false
    return (jcN115702 and (self.motions_pGDTopDownMotion.get_1(layer).cellSize > 0))

func velocity_2(layer, horizontal):
    var motion = motion_1(layer)
    if jexc_pending[0] and JThrowable.pending != null: return 0.0
    return (motion.vx if horizontal else motion.vy)

func angle_1(layer):
    return motion_1(layer).movementAngle

static func stoppingCell_5(position, speed, deceleration, cellSize, offset):
    var distance = ((float((speed * Math.abs_1(speed))) / ((2.0 * deceleration))) if (deceleration > 0.0) else float(0))
    if jexc_pending[0] and JThrowable.pending != null: return 0
    var index = (float(((float((((int(position - offset) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)) + distance))) / float(cellSize))
    if jexc_pending[0] and JThrowable.pending != null: return 0
    return (((int(offset + (((int(cellSize * J.jd2i(((Math.floor_1(index) if (speed < 0.0) else Math.ceil_1(index))))) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)

static func arrivalVelocity_4(distance, limit, deceleration, dt):
    if (dt <= 0.0):
        return 0.0
    var speed = (Math.min_2(limit, Math.sqrt_1(((2.0 * deceleration) * float(Math.abs_1(distance))))) if (deceleration > 0.0) else limit)
    if jexc_pending[0] and JThrowable.pending != null: return 0.0
    var jcN116764 = (float(float(Math.abs_1(distance))) / dt)
    if jexc_pending[0] and JThrowable.pending != null: return 0.0
    return Math.copySign_2(Math.min_2(speed, jcN116764), distance)

func animateDirection_4(layer, prefix, directions, offset):
    var body = motion_1(layer)
    if jexc_pending[0] and JThrowable.pending != null: return
    if (((directions < 1) or (not moving_1(layer)))) and not (jexc_pending[0] and JThrowable.pending != null):
        return
    elif jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return
    var degrees = (Math.toDegrees_1(Math.atan2_2(body.vy, body.vx)) - offset)
    if jexc_pending[0] and JThrowable.pending != null: return
    var heading = Math.floorMod_2(J.jd2i(Math.round_1((float((degrees * float(directions))) / 360.0))), directions)
    if jexc_pending[0] and JThrowable.pending != null: return
    var animation = layer.gdObject.getAnimation_1((J.jstrs(prefix) + J.jstr(heading)))
    if jexc_pending[0] and JThrowable.pending != null: return
    if layer.gdObject.setAnimation_1(animation):
        layer.resetAnimation_0()
        if jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return

func active_3(layer, state, behavior):
    if state.enabled_2(layer, behavior):
        return true
    if jexc_pending[0] and JThrowable.pending != null: return false
    var body = motion_1(layer)
    if jexc_pending[0] and JThrowable.pending != null: return false
    body.controls = 0
    body.vx = 0.0
    body.vy = 0.0
    body.remainderX = 0.0
    body.remainderY = 0.0
    body.brakingX = false
    body.brakingY = false
    body.barriers.clear_0()
    if jexc_pending[0] and JThrowable.pending != null: return false
    return false

func usePixelIsometry_1(layer):
    var jcN118015 = motion_1(layer)
    if jexc_pending[0] and JThrowable.pending != null: return
    jcN118015.pixelIsometric = true
    if jexc_pending[0] and JThrowable.pending != null: return

func needsBounds_0():
    return self.bounds_pGDTopDownMotion.isEmpty_0()

func registerBounds_5(name, animation, originX, originY, polygons):
    var rectangles = ArrayList.new().jinit_ArrayList_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    for points in J.jiterable(polygons):
        if (J.jlen(points) < 6):
            continue
        var left = points[0]
        var right = left
        var top = points[1]
        var bottom = top
        if true:
            var i = 2
            while ((i < J.jlen(points))):
                left = Math.min_2(left, points[i])
                if jexc_pending[0] and JThrowable.pending != null: return
                right = Math.max_2(right, points[i])
                if jexc_pending[0] and JThrowable.pending != null: return
                top = Math.min_2(top, points[(((int(i + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)])
                if jexc_pending[0] and JThrowable.pending != null: return
                bottom = Math.max_2(bottom, points[(((int(i + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)])
                if jexc_pending[0] and JThrowable.pending != null: return
                i = (((int(i + 2) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        if jexc_pending[0] and JThrowable.pending != null: return
        if ((right > left) and (bottom > top)):
            rectangles.add_1([J.jd2i(Math.floor_1((left - originX))), J.jd2i(Math.floor_1((top - originY))), J.jd2i(Math.ceil_1((right - originX))), J.jd2i(Math.ceil_1((bottom - originY)))])
            if jexc_pending[0] and JThrowable.pending != null: return
        if jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return
    var jcN119141 = rectangles.toArray_1(J.jnewarray(0, null))
    if jexc_pending[0] and JThrowable.pending != null: return
    self.bounds_pGDTopDownMotion.put_2((J.jstrs((J.jstrs(name) + J.jstrs("/"))) + J.jstr(animation)), jcN119141)
    if jexc_pending[0] and JThrowable.pending != null: return

func motion_1(layer):
    if ((not self.motions_pGDTopDownMotion.containsKey_1(layer))) and not (jexc_pending[0] and JThrowable.pending != null):
        var jcN119401 = Motion.new().jinit_Motion_0()
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        self.motions_pGDTopDownMotion.put_2(layer, jcN119401)
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    elif jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    return self.motions_pGDTopDownMotion.get_1(layer)

func movingAround_3(layer, center, tolerance):
    if ((not moving_1(layer))) and not (jexc_pending[0] and JThrowable.pending != null):
        return false
    elif jexc_pending[0] and JThrowable.pending != null: return false
    if jexc_pending[0] and JThrowable.pending != null: return false
    var body = motion_1(layer)
    if jexc_pending[0] and JThrowable.pending != null: return false
    var delta = (Math.toDegrees_1(Math.atan2_2(body.vy, body.vx)) - center)
    if jexc_pending[0] and JThrowable.pending != null: return false
    return (Math.abs_1(Math.IEEEremainder_2(delta, 360.0)) <= tolerance)

func moving_1(layer):
    var body = self.motions_pGDTopDownMotion.get_1(layer)
    if jexc_pending[0] and JThrowable.pending != null: return false
    return ((body != null) and (((body.vx != 0.0) or (body.vy != 0.0))))

func remappedControls_7(layer, state, behavior, up, left, down, right):
    if ((not state.enabled_2(layer, behavior))) and not (jexc_pending[0] and JThrowable.pending != null):
        return
    elif jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return
    var jcN120137 = J.s_isEmpty_0(up)
    if jexc_pending[0] and JThrowable.pending != null: return
    if (((not jcN120137) and state.held_1(up))) and not (jexc_pending[0] and JThrowable.pending != null):
        control_2(layer, "Up")
        if jexc_pending[0] and JThrowable.pending != null: return
    elif jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return
    var jcN120231 = J.s_isEmpty_0(left)
    if jexc_pending[0] and JThrowable.pending != null: return
    if (((not jcN120231) and state.held_1(left))) and not (jexc_pending[0] and JThrowable.pending != null):
        control_2(layer, "Left")
        if jexc_pending[0] and JThrowable.pending != null: return
    elif jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return
    var jcN120325 = J.s_isEmpty_0(down)
    if jexc_pending[0] and JThrowable.pending != null: return
    if (((not jcN120325) and state.held_1(down))) and not (jexc_pending[0] and JThrowable.pending != null):
        control_2(layer, "Down")
        if jexc_pending[0] and JThrowable.pending != null: return
    elif jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return
    var jcN120419 = J.s_isEmpty_0(right)
    if jexc_pending[0] and JThrowable.pending != null: return
    if (((not jcN120419) and state.held_1(right))) and not (jexc_pending[0] and JThrowable.pending != null):
        control_2(layer, "Right")
        if jexc_pending[0] and JThrowable.pending != null: return
    elif jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return

func control_2(layer, name):
    var body = motion_1(layer)
    if jexc_pending[0] and JThrowable.pending != null: return
    if J.s_equalsIgnoreCase_1("Left", name):
        body.controls = (body.controls | 1)
    if jexc_pending[0] and JThrowable.pending != null: return
    if J.s_equalsIgnoreCase_1("Right", name):
        body.controls = (body.controls | 2)
    if jexc_pending[0] and JThrowable.pending != null: return
    if J.s_equalsIgnoreCase_1("Up", name):
        body.controls = (body.controls | 4)
    if jexc_pending[0] and JThrowable.pending != null: return
    if J.s_equalsIgnoreCase_1("Down", name):
        body.controls = (body.controls | 8)
    if jexc_pending[0] and JThrowable.pending != null: return

func useNavigationCollision_1(layer):
    var jcN121089 = motion_1(layer)
    if jexc_pending[0] and JThrowable.pending != null: return
    jcN121089.navigationCollision = true
    if jexc_pending[0] and JThrowable.pending != null: return

func separate_2(layer, obstacle):
    var body = motion_1(layer)
    if jexc_pending[0] and JThrowable.pending != null: return
    if ((not body.barriers.contains_1(obstacle))) and not (jexc_pending[0] and JThrowable.pending != null):
        body.barriers.add_1(obstacle)
        if jexc_pending[0] and JThrowable.pending != null: return
    elif jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return
    pushOut_3(layer, obstacle, body)
    if jexc_pending[0] and JThrowable.pending != null: return

func pushOut_3(layer, obstacle, body):
    var surfaces = obstacle.tileSurfaces
    if not J.jsame(surfaces, GDGameLayer.jget_NO_TILE_SURFACES()):
        if true:
            var i = 0
            while ((i < J.jlen(surfaces))):
                var jcN121551 = obstacle.getXP_0()
                if jexc_pending[0] and JThrowable.pending != null: return
                var jrN121567 = surfaces[i]
                var jcN121592 = obstacle.getYP_0()
                if jexc_pending[0] and JThrowable.pending != null: return
                var jrN121608 = surfaces[(((int(i + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)]
                var jcN121642 = obstacle.getXP_0()
                if jexc_pending[0] and JThrowable.pending != null: return
                var jrN121658 = surfaces[(((int(i + 2) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)]
                var jcN121692 = obstacle.getYP_0()
                if jexc_pending[0] and JThrowable.pending != null: return
                separateRectangle_6(layer, body, (((int(jcN121551 + jrN121567) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (((int(jcN121592 + jrN121608) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (((int(jcN121642 + jrN121658) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (((int(jcN121692 + surfaces[(((int(i + 3) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)]) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
                if jexc_pending[0] and JThrowable.pending != null: return
                i = (((int(i + 4) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        if jexc_pending[0] and JThrowable.pending != null: return
        return
    if jexc_pending[0] and JThrowable.pending != null: return
    var key = (J.jstrs((J.jstrs(obstacle.gdObject.name) + J.jstrs("/"))) + J.jstr(obstacle.gdObject.animation))
    if self.bounds_pGDTopDownMotion.containsKey_1(key):
        for rectangle in J.jiterable(self.bounds_pGDTopDownMotion.get_1(key)):
            var jcN122165 = obstacle.getXP_0()
            if jexc_pending[0] and JThrowable.pending != null: return
            var jrN122181 = rectangle[0]
            var jcN122202 = obstacle.getYP_0()
            if jexc_pending[0] and JThrowable.pending != null: return
            var jrN122218 = rectangle[1]
            var jcN122239 = obstacle.getXP_0()
            if jexc_pending[0] and JThrowable.pending != null: return
            var jrN122255 = rectangle[2]
            var jcN122276 = obstacle.getYP_0()
            if jexc_pending[0] and JThrowable.pending != null: return
            separateRectangle_6(layer, body, (((int(jcN122165 + jrN122181) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (((int(jcN122202 + jrN122218) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (((int(jcN122239 + jrN122255) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (((int(jcN122276 + rectangle[3]) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
            if jexc_pending[0] and JThrowable.pending != null: return
        if jexc_pending[0] and JThrowable.pending != null: return
    else:
        var jcN121990 = obstacle.getXP_0()
        if jexc_pending[0] and JThrowable.pending != null: return
        var jcN122006 = obstacle.getYP_0()
        if jexc_pending[0] and JThrowable.pending != null: return
        var jcN122026 = obstacle.getXP_0()
        if jexc_pending[0] and JThrowable.pending != null: return
        var jrN122042 = obstacle.gdObject.width
        var jcN122071 = obstacle.getYP_0()
        if jexc_pending[0] and JThrowable.pending != null: return
        separateRectangle_6(layer, body, jcN121990, jcN122006, (((int(jcN122026 + jrN122042) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (((int(jcN122071 + obstacle.gdObject.height) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
        if jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return

func separateRectangle_6(layer, body, minX, minY, maxX, maxY):
    var x = layer.getXP_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    var y = layer.getYP_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    var key = (J.jstrs((J.jstrs(layer.gdObject.name) + J.jstrs("/"))) + J.jstr(layer.gdObject.animation))
    var shapes = self.bounds_pGDTopDownMotion.get_1(key)
    if jexc_pending[0] and JThrowable.pending != null: return
    if (shapes != null):
        for shape in J.jiterable(shapes):
            var jcN122991 = layer.getXP_0()
            if jexc_pending[0] and JThrowable.pending != null: return
            var jrN123007 = shape[2]
            var jcN123049 = layer.getXP_0()
            if jexc_pending[0] and JThrowable.pending != null: return
            var jrN123066 = shape[0]
            var jcN123091 = layer.getYP_0()
            if jexc_pending[0] and JThrowable.pending != null: return
            var jrN123107 = shape[3]
            var jcN123149 = layer.getYP_0()
            if jexc_pending[0] and JThrowable.pending != null: return
            resolveOverlap_6(layer, body, (((int((((int(jcN122991 + jrN123007) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) - minX) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (((int((((int(maxX - jcN123049) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) - jrN123066) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (((int((((int(jcN123091 + jrN123107) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) - minY) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (((int((((int(maxY - jcN123149) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) - shape[1]) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
            if jexc_pending[0] and JThrowable.pending != null: return
        if jexc_pending[0] and JThrowable.pending != null: return
    else:
        resolveOverlap_6(layer, body, (((int((((int(x + layer.gdObject.width) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) - minX) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (((int(maxX - x) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (((int((((int(y + layer.gdObject.height) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) - minY) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (((int(maxY - y) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
        if jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return

func resolveOverlap_6(layer, body, left, right, top, bottom):
    var x = layer.getXP_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    var y = layer.getYP_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    if ((((left <= 0) or (right <= 0)) or (top <= 0)) or (bottom <= 0)):
        return
    if ((Math.min_2(left, right) < Math.min_2(top, bottom))) and not (jexc_pending[0] and JThrowable.pending != null):
        var jcN123929 = layer.getZP_0()
        if jexc_pending[0] and JThrowable.pending != null: return
        layer.setPosition_3((((int(x + ((J.jint(-left) if (left < right) else right))) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), y, jcN123929)
        if jexc_pending[0] and JThrowable.pending != null: return
        body.vx = 0.0
        body.remainderX = 0.0
    elif jexc_pending[0] and JThrowable.pending != null: return
    else:
        var jcN123754 = layer.getZP_0()
        if jexc_pending[0] and JThrowable.pending != null: return
        layer.setPosition_3(x, (((int(y + ((J.jint(-top) if (top < bottom) else bottom))) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), jcN123754)
        if jexc_pending[0] and JThrowable.pending != null: return
        body.vy = 0.0
        body.remainderY = 0.0
    if jexc_pending[0] and JThrowable.pending != null: return
    layer.updateGDObject_1(0)
    if jexc_pending[0] and JThrowable.pending != null: return

func ignoreDefaultControls_2(layer, ignore):
    var jcN124206 = motion_1(layer)
    if jexc_pending[0] and JThrowable.pending != null: return
    jcN124206.defaultControls = (0 if ignore else 1)
    if jexc_pending[0] and JThrowable.pending != null: return

func setting_3(layer, speed, initial):
    var motion = motion_1(layer)
    if jexc_pending[0] and JThrowable.pending != null: return 0.0
    var setting = (motion.speedSetting if speed else motion.decelerationSetting)
    return (initial if (setting < 0.0) else setting)

func configure_3(layer, speed, value):
    if speed:
        var jcN124680 = motion_1(layer)
        if jexc_pending[0] and JThrowable.pending != null: return
        jcN124680.speedSetting = Math.max_2(0, value)
        if jexc_pending[0] and JThrowable.pending != null: return
    else:
        var jcN124603 = motion_1(layer)
        if jexc_pending[0] and JThrowable.pending != null: return
        jcN124603.decelerationSetting = Math.max_2(0, value)
        if jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return

func step_12(layer, state, elapsed, initialControls, diagonals, defaultSpeed, acceleration, defaultDeceleration, rotate, turnRate, offset, movementOffset):
    var body = motion_1(layer)
    if jexc_pending[0] and JThrowable.pending != null: return
    var speed = (defaultSpeed if (body.speedSetting < 0.0) else body.speedSetting)
    var defaults = (initialControls if (body.defaultControls < 0) else (body.defaultControls == 1))
    var deceleration = (defaultDeceleration if (body.decelerationSetting < 0.0) else body.decelerationSetting)
    var dt = (float(Math.max_2(0, elapsed)) * 0.001)
    if jexc_pending[0] and JThrowable.pending != null: return
    var keys = body.controls
    body.controls = 0
    var x = (((int(((1 if ((((keys & 2)) != 0) or (defaults and state.held_1("Right"))) else 0)) - ((1 if ((((keys & 1)) != 0) or (defaults and state.held_1("Left"))) else 0))) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
    if jexc_pending[0] and JThrowable.pending != null: return
    var y = (0 if ((not diagonals) and (x != 0)) else (((int(((1 if ((((keys & 8)) != 0) or (defaults and state.held_1("Down"))) else 0)) - ((1 if ((((keys & 4)) != 0) or (defaults and state.held_1("Up"))) else 0))) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
    if jexc_pending[0] and JThrowable.pending != null: return
    var grid = ((body.cellSize > 0) and (movementOffset == 0.0))
    var brakeX = ((grid and (x == 0)) and (Math.abs_1(body.vx) > 0.00001))
    if jexc_pending[0] and JThrowable.pending != null: return
    var brakeY = ((grid and (y == 0)) and (Math.abs_1(body.vy) > 0.00001))
    if jexc_pending[0] and JThrowable.pending != null: return
    if (brakeX and (not body.brakingX)):
        var jcN126121 = layer.getXP_0()
        if jexc_pending[0] and JThrowable.pending != null: return
        var jcN126104 = GDTopDownMotion.stoppingCell_5(jcN126121, body.vx, deceleration, body.cellSize, body.offsetX)
        if jexc_pending[0] and JThrowable.pending != null: return
        body.targetX = jcN126104
        if jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return
    if (brakeY and (not body.brakingY)):
        var jcN126282 = layer.getYP_0()
        if jexc_pending[0] and JThrowable.pending != null: return
        var jcN126265 = GDTopDownMotion.stoppingCell_5(jcN126282, body.vy, deceleration, body.cellSize, body.offsetY)
        if jexc_pending[0] and JThrowable.pending != null: return
        body.targetY = jcN126265
        if jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return
    body.brakingX = brakeX
    body.brakingY = brakeY
    var active = ((x != 0) or (y != 0))
    var heading = (Math.atan2_2(y, x) + Math.toRadians_1(movementOffset))
    if jexc_pending[0] and JThrowable.pending != null: return
    var goalX = ((speed * Math.cos_1(heading)) if active else float(0))
    if jexc_pending[0] and JThrowable.pending != null: return
    var goalY = ((speed * Math.sin_1(heading)) if active else float(0))
    if jexc_pending[0] and JThrowable.pending != null: return
    var difference = Math.hypot_2((goalX - body.vx), (goalY - body.vy))
    if jexc_pending[0] and JThrowable.pending != null: return
    var limit = (dt * ((acceleration if active else deceleration)))
    if (difference <= limit):
        body.vx = goalX
        body.vy = goalY
    else:
        var jrN126983 = body.vx
        var jcN126999 = (float((((goalX - body.vx)) * limit)) / difference)
        if jexc_pending[0] and JThrowable.pending != null: return
        body.vx = (jrN126983 + jcN126999)
        if jexc_pending[0] and JThrowable.pending != null: return
        var jrN127067 = body.vy
        var jcN127083 = (float((((goalY - body.vy)) * limit)) / difference)
        if jexc_pending[0] and JThrowable.pending != null: return
        body.vy = (jrN127067 + jcN127083)
        if jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return
    if brakeX:
        var jrN127280 = body.targetX
        var jcN127296 = layer.getXP_0()
        if jexc_pending[0] and JThrowable.pending != null: return
        var jcN127259 = GDTopDownMotion.arrivalVelocity_4((((int(jrN127280 - jcN127296) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), speed, deceleration, dt)
        if jexc_pending[0] and JThrowable.pending != null: return
        body.vx = jcN127259
        if jexc_pending[0] and JThrowable.pending != null: return
        if (not diagonals):
            body.vy = 0.0
    if jexc_pending[0] and JThrowable.pending != null: return
    if brakeY:
        var jrN127457 = body.targetY
        var jcN127473 = layer.getYP_0()
        if jexc_pending[0] and JThrowable.pending != null: return
        var jcN127436 = GDTopDownMotion.arrivalVelocity_4((((int(jrN127457 - jcN127473) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), speed, deceleration, dt)
        if jexc_pending[0] and JThrowable.pending != null: return
        body.vy = jcN127436
        if jexc_pending[0] and JThrowable.pending != null: return
        if (not diagonals):
            body.vx = 0.0
    if jexc_pending[0] and JThrowable.pending != null: return
    if ((not moving_1(layer))) and not (jexc_pending[0] and JThrowable.pending != null):
        body.barriers.clear_0()
        if jexc_pending[0] and JThrowable.pending != null: return
        return
    elif jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return
    body.movementAngle = Math.toDegrees_1(Math.atan2_2(body.vy, body.vx))
    if jexc_pending[0] and JThrowable.pending != null: return
    if body.pixelIsometric:
        var projected = (Math.sqrt_1(0.5) * dt)
        if jexc_pending[0] and JThrowable.pending != null: return
        body.remainderX = (body.remainderX + (((body.vx - body.vy)) * projected))
        body.remainderY = (body.remainderY + ((((body.vx + body.vy)) * projected) * 0.5))
    else:
        body.remainderX = (body.remainderX + (body.vx * dt))
        body.remainderY = (body.remainderY + (body.vy * dt))
    if jexc_pending[0] and JThrowable.pending != null: return
    var dx = J.jd2i(body.remainderX)
    var dy = J.jd2i(body.remainderY)
    body.remainderX = (body.remainderX - float(dx))
    body.remainderY = (body.remainderY - float(dy))
    if rotate:
        var jrN128380 = body.vy
        var jrN128396 = body.vx
        var jcN128425 = layer.gdObject.Angle_0()
        if jexc_pending[0] and JThrowable.pending != null: return
        var diff = Math.IEEEremainder_2(((Math.toDegrees_1(Math.atan2_2(jrN128380, jrN128396)) + offset) - float(jcN128425)), 360)
        if jexc_pending[0] and JThrowable.pending != null: return
        body.remainderAngle = (body.remainderAngle + Math.max_2(((-turnRate) * dt), Math.min_2(diff, (turnRate * dt))))
        if jexc_pending[0] and JThrowable.pending != null: return
        var change = J.jd2i(body.remainderAngle)
        body.remainderAngle = (body.remainderAngle - float(change))
        if (change != 0):
            var jrN128708 = layer.gdObject
            var jcN128736 = layer.gdObject.Angle_0()
            if jexc_pending[0] and JThrowable.pending != null: return
            jrN128708.setAngle_2(J.jshort(((((int(jcN128736 + change) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))), layer)
            if jexc_pending[0] and JThrowable.pending != null: return
        if jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return
    if ((brakeX and ((((int(layer.getXP_0() + dx) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) == body.targetX))) and not (jexc_pending[0] and JThrowable.pending != null):
        body.vx = 0.0
        body.remainderX = 0.0
    elif jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return
    if ((brakeY and ((((int(layer.getYP_0() + dy) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) == body.targetY))) and not (jexc_pending[0] and JThrowable.pending != null):
        body.vy = 0.0
        body.remainderY = 0.0
    elif jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return
    var nextX = (((int(layer.getXP_0() + dx) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
    if jexc_pending[0] and JThrowable.pending != null: return
    var nextY = (((int(layer.getYP_0() + dy) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
    if jexc_pending[0] and JThrowable.pending != null: return
    if ((body.navigationCollision and (not state.navigation.traversable_2(nextX, nextY)))) and not (jexc_pending[0] and JThrowable.pending != null):
        var jrN129247 = state.navigation
        var jcN129273 = layer.getYP_0()
        if jexc_pending[0] and JThrowable.pending != null: return
        if (jrN129247.traversable_2(nextX, jcN129273)) and not (jexc_pending[0] and JThrowable.pending != null):
            nextY = layer.getYP_0()
            if jexc_pending[0] and JThrowable.pending != null: return
        elif jexc_pending[0] and JThrowable.pending != null: return
        elif (state.navigation.traversable_2(layer.getXP_0(), nextY)) and not (jexc_pending[0] and JThrowable.pending != null):
            nextX = layer.getXP_0()
            if jexc_pending[0] and JThrowable.pending != null: return
        elif jexc_pending[0] and JThrowable.pending != null: return
        else:
            nextX = layer.getXP_0()
            if jexc_pending[0] and JThrowable.pending != null: return
            nextY = layer.getYP_0()
            if jexc_pending[0] and JThrowable.pending != null: return
        if jexc_pending[0] and JThrowable.pending != null: return
    elif jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return
    body.navigationCollision = false
    var jcN129568 = layer.getZP_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    layer.setPosition_3(nextX, nextY, jcN129568)
    if jexc_pending[0] and JThrowable.pending != null: return
    layer.updateGDObject_1(elapsed)
    if jexc_pending[0] and JThrowable.pending != null: return
    for barrier in J.jiterable(body.barriers):
        if ((not barrier.isDestroyed_0())) and not (jexc_pending[0] and JThrowable.pending != null):
            pushOut_3(layer, barrier, body)
            if jexc_pending[0] and JThrowable.pending != null: return
        elif jexc_pending[0] and JThrowable.pending != null: return
        if jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return
    body.barriers.clear_0()
    if jexc_pending[0] and JThrowable.pending != null: return
class Motion extends JObject:
    const jinterfaces_Motion = " "
    const jclassname_Motion = "org.allbinary.game.canvas.Motion"
    var vx = 0.0
    var vy = 0.0
    var remainderX = 0.0
    var remainderY = 0.0
    var remainderAngle = 0.0
    var movementAngle = 0.0
    var speedSetting = float(J.jint(-1))
    var decelerationSetting = float(J.jint(-1))
    var defaultControls = J.jint(-1)
    var controls = 0
    var cellSize = 0
    var offsetX = 0
    var offsetY = 0
    var brakingX = false
    var brakingY = false
    var pixelIsometric = false
    var navigationCollision = false
    var targetX = 0
    var targetY = 0
    var barriers = null
    
    func jfields_Motion():
        self.barriers = ArrayList.new().jinit_ArrayList_0()
        return self
    
    func jinit_Motion_0():
        super.jinit_JObject_0()
        self.jfields_Motion()
        return self

