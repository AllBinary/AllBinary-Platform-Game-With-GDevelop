# Generated Code Do Not Modify
# package org.allbinary.game.canvas
class_name GDRoomCamera
extends JObject

const jinterfaces_GDRoomCamera = " "
const jclassname_GDRoomCamera = "org.allbinary.game.canvas.GDRoomCamera"
var active_pGDRoomCamera = null
var centerX_pGDRoomCamera = 0.0
var centerY_pGDRoomCamera = 0.0
var changed = false
var moving = false
var zooming = false

func jfields_GDRoomCamera():
    self.active_pGDRoomCamera = ArrayList.new().jinit_ArrayList_0()
    return self

func jinit_GDRoomCamera_0():
    super.jinit_JObject_0()
    self.jfields_GDRoomCamera()
    return self

func reset_0():
    self.active_pGDRoomCamera.clear_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    self.changed = false
    self.moving = false
    self.zooming = false

static func target_5(position, start, size, view, margin):
    if ((float(size) + (2.0 * margin)) <= float(view)):
        return (float(start) + (float(size) * 0.5))
    return Math.max_2(((float(start) - margin) + (float(view) * 0.5)), Math.min_2(position, ((float((((int(start + size) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)) + margin) - (float(view) * 0.5))))

func follow_10(state, rooms, trigger, camera, speed, maxZoom, minZoom, margin, width, height):
    self.changed = false
    self.moving = false
    self.zooming = false
    var x = trigger.CenterX_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    var y = trigger.CenterY_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    for layer in J.jiterable(rooms):
        var room = layer.gdObject
        var jcN115665 = layer.isDestroyed_0()
        if jexc_pending[0] and JThrowable.pending != null: return
        if (((((jcN115665 or (x < room.X_0())) or (x >= (((int(room.X_0() + room.width) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))) or (y < room.Y_0())) or (y >= (((int(room.Y_0() + room.height) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)))) and not (jexc_pending[0] and JThrowable.pending != null):
            continue
        elif jexc_pending[0] and JThrowable.pending != null: return
        if jexc_pending[0] and JThrowable.pending != null: return
        if self.active_pGDRoomCamera.isEmpty_0():
            var jcN115977 = state.cameraLeft_1(camera)
            if jexc_pending[0] and JThrowable.pending != null: return
            self.centerX_pGDRoomCamera = (float(jcN115977) + (float(width) * 0.5))
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN116046 = state.cameraTop_1(camera)
            if jexc_pending[0] and JThrowable.pending != null: return
            self.centerY_pGDRoomCamera = (float(jcN116046) + (float(height) * 0.5))
            if jexc_pending[0] and JThrowable.pending != null: return
        elif (not J.jsame(self.active_pGDRoomCamera.get_1(0), layer)) and not (jexc_pending[0] and JThrowable.pending != null):
            self.changed = true
        elif jexc_pending[0] and JThrowable.pending != null: return
        if jexc_pending[0] and JThrowable.pending != null: return
        self.active_pGDRoomCamera.clear_0()
        if jexc_pending[0] and JThrowable.pending != null: return
        self.active_pGDRoomCamera.add_1(layer)
        if jexc_pending[0] and JThrowable.pending != null: return
        var jcN116196 = room.X_0()
        if jexc_pending[0] and JThrowable.pending != null: return
        var goalX = GDRoomCamera.target_5(float(x), jcN116196, room.width, width, margin)
        if jexc_pending[0] and JThrowable.pending != null: return
        var jcN116301 = room.Y_0()
        if jexc_pending[0] and JThrowable.pending != null: return
        var goalY = GDRoomCamera.target_5(float(y), jcN116301, room.height, height, margin)
        if jexc_pending[0] and JThrowable.pending != null: return
        var jrN116417 = room.width
        var jcN116398 = (float(float(width)) / ((float(jrN116417) + (2.0 * margin))))
        if jexc_pending[0] and JThrowable.pending != null: return
        var jcN116453 = (float(float(height)) / ((float(room.height) + (2.0 * margin))))
        if jexc_pending[0] and JThrowable.pending != null: return
        var fit = Math.min_2(jcN116398, jcN116453)
        if jexc_pending[0] and JThrowable.pending != null: return
        var goalZoom = Math.max_2(minZoom, Math.min_2((maxZoom if (maxZoom > 0.0) else float(1)), fit))
        if jexc_pending[0] and JThrowable.pending != null: return
        var ratio = (speed if (speed > 0.0) else 0.1)
        var zoom = state.cameraZoom_1(camera)
        if jexc_pending[0] and JThrowable.pending != null: return
        var nextZoom = (float(Math.ceil_1((((zoom + (((goalZoom - zoom)) * ratio))) * 1000.0))) / 1000.0)
        if jexc_pending[0] and JThrowable.pending != null: return
        var nextX = (float(Math.ceil_1((((self.centerX_pGDRoomCamera + (((goalX - self.centerX_pGDRoomCamera)) * ratio))) * 100.0))) / 100.0)
        if jexc_pending[0] and JThrowable.pending != null: return
        var nextY = (float(Math.ceil_1((((self.centerY_pGDRoomCamera + (((goalY - self.centerY_pGDRoomCamera)) * ratio))) * 100.0))) / 100.0)
        if jexc_pending[0] and JThrowable.pending != null: return
        self.moving = ((nextX != self.centerX_pGDRoomCamera) or (nextY != self.centerY_pGDRoomCamera))
        self.zooming = (nextZoom != zoom)
        self.centerX_pGDRoomCamera = nextX
        self.centerY_pGDRoomCamera = nextY
        state.easeView_5(camera, (nextX - (float(width) * 0.5)), (nextY - (float(height) * 0.5)), nextZoom, 1.0)
        if jexc_pending[0] and JThrowable.pending != null: return
        return
    if jexc_pending[0] and JThrowable.pending != null: return

