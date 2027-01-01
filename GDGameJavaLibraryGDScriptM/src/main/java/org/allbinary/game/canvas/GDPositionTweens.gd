# Generated Code Do Not Modify
# package org.allbinary.game.canvas
class_name GDPositionTweens
extends JObject

const jinterfaces_GDPositionTweens = " "
const jclassname_GDPositionTweens = "org.allbinary.game.canvas.GDPositionTweens"
var lockObject_pGDPositionTweens = null
var active_pGDPositionTweens = null
var sceneTransitions_pGDPositionTweens = null
var cameraTransitions_pGDPositionTweens = null
var completed_pGDPositionTweens = null

func jfields_GDPositionTweens():
    self.lockObject_pGDPositionTweens = JObject.new().jinit_JObject_0()
    self.active_pGDPositionTweens = ArrayList.new().jinit_ArrayList_0()
    self.sceneTransitions_pGDPositionTweens = ArrayList.new().jinit_ArrayList_0()
    self.cameraTransitions_pGDPositionTweens = ArrayList.new().jinit_ArrayList_0()
    self.completed_pGDPositionTweens = WeakHashMap.new().jinit_WeakHashMap_0()
    return self

func jinit_GDPositionTweens_0():
    super.jinit_JObject_0()
    self.jfields_GDPositionTweens()
    return self

static func eased_2(t, easing):
    var progress = 0.0
    var jcN115446 = J.s_equals_1("swingFrom", easing)
    if jexc_pending[0] and JThrowable.pending != null: return 0.0
    if ((jcN115446 or J.s_equals_1("easeInBack", easing))) and not (jexc_pending[0] and JThrowable.pending != null):
        progress = ((t * t) * (((2.70158 * t) - 1.70158)))
    elif jexc_pending[0] and JThrowable.pending != null: return 0.0
    elif ((J.s_equals_1("swingTo", easing) or J.s_equals_1("easeOutBack", easing))) and not (jexc_pending[0] and JThrowable.pending != null):
        var u = (t - 1.0)
        progress = (((u * u) * (((2.70158 * u) + 1.70158))) + 1.0)
    elif jexc_pending[0] and JThrowable.pending != null: return 0.0
    elif J.s_equals_1("bouncePast", easing):
        var center = (float(0) if (t < (float(1.0) / 2.75)) else (1.5 if (t < (float(2.0) / 2.75)) else (2.25 if (t < (float(2.5) / 2.75)) else 2.625)))
        var distance = ((2.75 * t) - center)
        progress = ((distance * distance) if (center == 0.0) else (((1.25 if (center == 1.5) else (1.0625 if (center == 2.25) else 1.015625))) - (distance * distance)))
    elif J.s_equals_1("easeOutQuad", easing):
        progress = (t * ((2.0 - t)))
    elif J.s_equals_1("easeInOutQuad", easing):
        progress = (((2.0 * t) * t) if (t < 0.5) else (1.0 - ((2.0 * ((1.0 - t))) * ((1.0 - t)))))
    elif J.s_equals_1("easeInOutCubic", easing):
        progress = ((((4.0 * t) * t) * t) if (t < 0.5) else (1.0 - (((4.0 * ((1.0 - t))) * ((1.0 - t))) * ((1.0 - t)))))
    elif J.s_equals_1("easeInOutSine", easing):
        progress = (float(((1.0 - Math.cos_1((t * Math.PI_))))) / 2.0)
        if jexc_pending[0] and JThrowable.pending != null: return 0.0
    elif J.s_equals_1("easeOutSine", easing):
        progress = Math.sin_1((float((t * Math.PI_)) / 2.0))
        if jexc_pending[0] and JThrowable.pending != null: return 0.0
    elif J.s_equals_1("easeOutExpo", easing):
        progress = (float(1) if (t >= 1.0) else (1.0 - Math.pow_2(2, (float(J.jint(-10)) * t))))
        if jexc_pending[0] and JThrowable.pending != null: return 0.0
    elif J.s_equals_1("easeOutCubic", easing):
        var inverse = (1.0 - t)
        progress = (1.0 - ((inverse * inverse) * inverse))
    elif J.s_equals_1("easeInCirc", easing):
        progress = (1.0 - Math.sqrt_1(Math.max_2(0, (1.0 - (t * t)))))
        if jexc_pending[0] and JThrowable.pending != null: return 0.0
    elif J.s_equals_1("easeInCubic", easing):
        progress = ((t * t) * t)
    else:
        progress = t
    if jexc_pending[0] and JThrowable.pending != null: return 0.0
    return progress

func startCamera_7(state, name, layer, x, y, easing, duration):
    if true:
        var jguardN118760 = JMonitor.acquire(self.lockObject_pGDPositionTweens)
        if true:
            var i = (((int(self.cameraTransitions_pGDPositionTweens.size_0() - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            if jexc_pending[0] and JThrowable.pending != null: return
            while ((i >= 0)):
                var prior = self.cameraTransitions_pGDPositionTweens.get_1(i)
                if jexc_pending[0] and JThrowable.pending != null: return
                var jcN118847 = J.s_equals_1(prior.name, name)
                if jexc_pending[0] and JThrowable.pending != null: return
                if ((jcN118847 or J.d_equals_1(prior.layer, layer))) and not (jexc_pending[0] and JThrowable.pending != null):
                    self.cameraTransitions_pGDPositionTweens.remove_1(i)
                    if jexc_pending[0] and JThrowable.pending != null: return
                elif jexc_pending[0] and JThrowable.pending != null: return
                if jexc_pending[0] and JThrowable.pending != null: return
                i = J.jint(i - 1)
        if jexc_pending[0] and JThrowable.pending != null: return
        var camera = CameraTransition.new().jinit_CameraTransition_7(state, name, layer, x, y, easing, duration)
        if jexc_pending[0] and JThrowable.pending != null: return
        if ((not camera.update_1(camera.start))) and not (jexc_pending[0] and JThrowable.pending != null):
            self.cameraTransitions_pGDPositionTweens.add_1(camera)
            if jexc_pending[0] and JThrowable.pending != null: return
        elif jexc_pending[0] and JThrowable.pending != null: return
        if jexc_pending[0] and JThrowable.pending != null: return
        jguardN118760.release()
    if jexc_pending[0] and JThrowable.pending != null: return

func startSceneVariable_8(scene, variables, name, path, target, easing, start, duration):
    if true:
        var jguardN120764 = JMonitor.acquire(self.lockObject_pGDPositionTweens)
        if true:
            var index = (((int(self.sceneTransitions_pGDPositionTweens.size_0() - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            if jexc_pending[0] and JThrowable.pending != null: return
            while ((index >= 0)):
                var jcN120797 = self.sceneTransitions_pGDPositionTweens.get_1(index)
                if jexc_pending[0] and JThrowable.pending != null: return
                if (J.s_equals_1(jcN120797.name, name)) and not (jexc_pending[0] and JThrowable.pending != null):
                    self.sceneTransitions_pGDPositionTweens.remove_1(index)
                    if jexc_pending[0] and JThrowable.pending != null: return
                elif jexc_pending[0] and JThrowable.pending != null: return
                if jexc_pending[0] and JThrowable.pending != null: return
                index = J.jint(index - 1)
        if jexc_pending[0] and JThrowable.pending != null: return
        var transition = SceneTransition.new().jinit_SceneTransition_8(scene, variables, name, path, target, easing, start, duration)
        if jexc_pending[0] and JThrowable.pending != null: return
        if ((not transition.update_1(start))) and not (jexc_pending[0] and JThrowable.pending != null):
            self.sceneTransitions_pGDPositionTweens.add_1(transition)
            if jexc_pending[0] and JThrowable.pending != null: return
        elif jexc_pending[0] and JThrowable.pending != null: return
        if jexc_pending[0] and JThrowable.pending != null: return
        jguardN120764.release()
    if jexc_pending[0] and JThrowable.pending != null: return

func startVariable_9(layer, name, path, variables, target, easing, start, duration, destroy):
    var jcN125172 = VariableTransition.new().jinit_VariableTransition_9(layer, name, path, variables, target, easing, start, duration, destroy)
    if jexc_pending[0] and JThrowable.pending != null: return
    schedule_1(jcN125172)
    if jexc_pending[0] and JThrowable.pending != null: return

func stop_3(layer, name, finish):
    if true:
        var jguardN125494 = JMonitor.acquire(self.lockObject_pGDPositionTweens)
        if true:
            var index = (((int(self.active_pGDPositionTweens.size_0() - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            if jexc_pending[0] and JThrowable.pending != null: return
            while ((index >= 0)):
                var item = self.active_pGDPositionTweens.get_1(index)
                if jexc_pending[0] and JThrowable.pending != null: return
                if ((J.jsame(item.layer, layer) and J.s_equals_1(item.name, name))) and not (jexc_pending[0] and JThrowable.pending != null):
                    self.active_pGDPositionTweens.remove_1(index)
                    if jexc_pending[0] and JThrowable.pending != null: return
                    if ((finish and item.update_1((item.start + item.duration)))) and not (jexc_pending[0] and JThrowable.pending != null):
                        complete_1(item)
                        if jexc_pending[0] and JThrowable.pending != null: return
                    elif jexc_pending[0] and JThrowable.pending != null: return
                    if jexc_pending[0] and JThrowable.pending != null: return
                elif jexc_pending[0] and JThrowable.pending != null: return
                if jexc_pending[0] and JThrowable.pending != null: return
                index = J.jint(index - 1)
        if jexc_pending[0] and JThrowable.pending != null: return
        jguardN125494.release()
    if jexc_pending[0] and JThrowable.pending != null: return

func clear_0():
    if true:
        var jguardN126072 = JMonitor.acquire(self.lockObject_pGDPositionTweens)
        self.active_pGDPositionTweens.clear_0()
        if jexc_pending[0] and JThrowable.pending != null: return
        self.sceneTransitions_pGDPositionTweens.clear_0()
        if jexc_pending[0] and JThrowable.pending != null: return
        self.cameraTransitions_pGDPositionTweens.clear_0()
        if jexc_pending[0] and JThrowable.pending != null: return
        self.completed_pGDPositionTweens.clear_0()
        if jexc_pending[0] and JThrowable.pending != null: return
        jguardN126072.release()
    if jexc_pending[0] and JThrowable.pending != null: return

func finished_2(layer, name):
    if true:
        var jguardN126204 = JMonitor.acquire(self.lockObject_pGDPositionTweens)
        var jcN126219 = self.completed_pGDPositionTweens.containsKey_1(layer.gdObject)
        if jexc_pending[0] and JThrowable.pending != null: return false
        return (jcN126219 and self.completed_pGDPositionTweens.get_1(layer.gdObject).contains_1(name))
        jguardN126204.release()
    if jexc_pending[0] and JThrowable.pending != null: return false

func complete_1(transition):
    if ((not J.jsame(transition.layer.gdObject, transition.owner) or transition.layer.isDestroyed_0())) and not (jexc_pending[0] and JThrowable.pending != null):
        self.completed_pGDPositionTweens.remove_1(transition.owner)
        if jexc_pending[0] and JThrowable.pending != null: return
        return
    elif jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return
    if ((not self.completed_pGDPositionTweens.containsKey_1(transition.layer.gdObject))) and not (jexc_pending[0] and JThrowable.pending != null):
        var jrN126612 = transition.layer.gdObject
        var jcN126636 = HashSet.new().jinit_HashSet_0()
        if jexc_pending[0] and JThrowable.pending != null: return
        self.completed_pGDPositionTweens.put_2(jrN126612, jcN126636)
        if jexc_pending[0] and JThrowable.pending != null: return
    elif jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return
    var jcN126666 = self.completed_pGDPositionTweens.get_1(transition.layer.gdObject)
    if jexc_pending[0] and JThrowable.pending != null: return
    jcN126666.add_1(transition.name)
    if jexc_pending[0] and JThrowable.pending != null: return

func progress_3(layer, name, now):
    if true:
        var jguardN126796 = JMonitor.acquire(self.lockObject_pGDPositionTweens)
        for item in J.jiterable(self.active_pGDPositionTweens):
            if (((J.jsame(item.layer, layer) and J.jsame(item.owner, layer.gdObject)) and J.s_equals_1(item.name, name))) and not (jexc_pending[0] and JThrowable.pending != null):
                return item.progress_1(now)
            elif jexc_pending[0] and JThrowable.pending != null: return 0.0
            if jexc_pending[0] and JThrowable.pending != null: return 0.0
        if jexc_pending[0] and JThrowable.pending != null: return 0.0
        return (1.0 if finished_2(layer, name) else 0.0)
        jguardN126796.release()
    if jexc_pending[0] and JThrowable.pending != null: return 0.0

func playing_2(layer, name):
    if true:
        var jguardN127159 = JMonitor.acquire(self.lockObject_pGDPositionTweens)
        for item in J.jiterable(self.active_pGDPositionTweens):
            if (((J.jsame(item.layer, layer) and J.jsame(item.owner, layer.gdObject)) and J.s_equals_1(item.name, name))) and not (jexc_pending[0] and JThrowable.pending != null):
                return true
            elif jexc_pending[0] and JThrowable.pending != null: return false
            if jexc_pending[0] and JThrowable.pending != null: return false
        if jexc_pending[0] and JThrowable.pending != null: return false
        return false
        jguardN127159.release()
    if jexc_pending[0] and JThrowable.pending != null: return false

func start_8(layer, name, horizontal, target, easing, now, duration, destroy):
    var jcN127456 = Transition.new().jinit_Transition_8(layer, name, horizontal, target, easing, now, duration, destroy)
    if jexc_pending[0] and JThrowable.pending != null: return
    schedule_1(jcN127456)
    if jexc_pending[0] and JThrowable.pending != null: return

func startSize_8(layer, name, width, target, easing, now, duration, destroy):
    var item = Transition.new().jinit_Transition_8(layer, name, width, target, easing, now, duration, destroy)
    if jexc_pending[0] and JThrowable.pending != null: return
    item.resizing = true
    item.initialSize = (layer.gdObject.width if width else layer.gdObject.height)
    item.distance = (target - float(item.initialSize))
    schedule_1(item)
    if jexc_pending[0] and JThrowable.pending != null: return

func startOpacity_7(layer, name, target, easing, now, duration, destroy):
    var jcN128304 = layer.getXP_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    var transition = Transition.new().jinit_Transition_8(layer, name, true, float(jcN128304), easing, now, duration, destroy)
    if jexc_pending[0] and JThrowable.pending != null: return
    transition.alpha = true
    transition.initialOpacity = layer.gdObject.opacity
    transition.distance = (Math.max_2(0, Math.min_2(255, target)) - float(transition.initialOpacity))
    if jexc_pending[0] and JThrowable.pending != null: return
    schedule_1(transition)
    if jexc_pending[0] and JThrowable.pending != null: return

func startScale_8(layer, name, x, y, easing, now, duration, destroy):
    var jcN128809 = layer.getXP_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    var transition = Transition.new().jinit_Transition_8(layer, name, true, float(jcN128809), easing, now, duration, destroy)
    if jexc_pending[0] and JThrowable.pending != null: return
    transition.scaling = true
    transition.initialScaleX = layer.gdObject.scaleX
    transition.initialScaleY = layer.gdObject.scaleY
    transition.distance = (x - float(transition.initialScaleX))
    transition.otherDistance = (y - float(transition.initialScaleY))
    layer.setScalable_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    schedule_1(transition)
    if jexc_pending[0] and JThrowable.pending != null: return

func startAngle_7(layer, name, target, easing, now, duration, destroy):
    var jcN129411 = layer.getXP_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    var transition = Transition.new().jinit_Transition_8(layer, name, true, float(jcN129411), easing, now, duration, destroy)
    if jexc_pending[0] and JThrowable.pending != null: return
    transition.angular = true
    var jcN129529 = layer.gdObject.Angle_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    transition.initialAngle = jcN129529
    if jexc_pending[0] and JThrowable.pending != null: return
    transition.distance = (target - float(transition.initialAngle))
    schedule_1(transition)
    if jexc_pending[0] and JThrowable.pending != null: return

func startPosition_8(layer, name, x, y, easing, now, duration, destroy):
    var transition = Transition.new().jinit_Transition_8(layer, name, true, x, easing, now, duration, destroy)
    if jexc_pending[0] and JThrowable.pending != null: return
    var jcN129963 = layer.getYP_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    transition.otherDistance = (y - float(jcN129963))
    if jexc_pending[0] and JThrowable.pending != null: return
    schedule_1(transition)
    if jexc_pending[0] and JThrowable.pending != null: return

func schedule_1(next):
    if true:
        var jguardN130212 = JMonitor.acquire(self.lockObject_pGDPositionTweens)
        if true:
            var index = (((int(self.active_pGDPositionTweens.size_0() - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            if jexc_pending[0] and JThrowable.pending != null: return
            while ((index >= 0)):
                var item = self.active_pGDPositionTweens.get_1(index)
                if jexc_pending[0] and JThrowable.pending != null: return
                if ((J.jsame(item.layer, next.layer) and J.s_equals_1(item.name, next.name))) and not (jexc_pending[0] and JThrowable.pending != null):
                    self.active_pGDPositionTweens.remove_1(index)
                    if jexc_pending[0] and JThrowable.pending != null: return
                elif jexc_pending[0] and JThrowable.pending != null: return
                if jexc_pending[0] and JThrowable.pending != null: return
                index = J.jint(index - 1)
        if jexc_pending[0] and JThrowable.pending != null: return
        if self.completed_pGDPositionTweens.containsKey_1(next.layer.gdObject):
            var jcN130572 = self.completed_pGDPositionTweens.get_1(next.layer.gdObject)
            if jexc_pending[0] and JThrowable.pending != null: return
            jcN130572.remove_1(next.name)
            if jexc_pending[0] and JThrowable.pending != null: return
        if jexc_pending[0] and JThrowable.pending != null: return
        if next.update_1(next.start):
            complete_1(next)
            if jexc_pending[0] and JThrowable.pending != null: return
        else:
            self.active_pGDPositionTweens.add_1(next)
            if jexc_pending[0] and JThrowable.pending != null: return
        if jexc_pending[0] and JThrowable.pending != null: return
        jguardN130212.release()
    if jexc_pending[0] and JThrowable.pending != null: return

func update_1(now):
    if true:
        var jguardN130832 = JMonitor.acquire(self.lockObject_pGDPositionTweens)
        if true:
            var index = (((int(self.cameraTransitions_pGDPositionTweens.size_0() - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            if jexc_pending[0] and JThrowable.pending != null: return
            while ((index >= 0)):
                var jcN130858 = self.cameraTransitions_pGDPositionTweens.get_1(index)
                if jexc_pending[0] and JThrowable.pending != null: return
                if (jcN130858.update_1(now)) and not (jexc_pending[0] and JThrowable.pending != null):
                    self.cameraTransitions_pGDPositionTweens.remove_1(index)
                    if jexc_pending[0] and JThrowable.pending != null: return
                elif jexc_pending[0] and JThrowable.pending != null: return
                if jexc_pending[0] and JThrowable.pending != null: return
                index = J.jint(index - 1)
        if jexc_pending[0] and JThrowable.pending != null: return
        if true:
            var index = (((int(self.sceneTransitions_pGDPositionTweens.size_0() - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            if jexc_pending[0] and JThrowable.pending != null: return
            while ((index >= 0)):
                var jcN131046 = self.sceneTransitions_pGDPositionTweens.get_1(index)
                if jexc_pending[0] and JThrowable.pending != null: return
                if (jcN131046.update_1(now)) and not (jexc_pending[0] and JThrowable.pending != null):
                    self.sceneTransitions_pGDPositionTweens.remove_1(index)
                    if jexc_pending[0] and JThrowable.pending != null: return
                elif jexc_pending[0] and JThrowable.pending != null: return
                if jexc_pending[0] and JThrowable.pending != null: return
                index = J.jint(index - 1)
        if jexc_pending[0] and JThrowable.pending != null: return
        if true:
            var index = (((int(self.active_pGDPositionTweens.size_0() - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            if jexc_pending[0] and JThrowable.pending != null: return
            while ((index >= 0)):
                var transition = self.active_pGDPositionTweens.get_1(index)
                if jexc_pending[0] and JThrowable.pending != null: return
                if transition.update_1(now):
                    self.active_pGDPositionTweens.remove_1(index)
                    if jexc_pending[0] and JThrowable.pending != null: return
                    complete_1(transition)
                    if jexc_pending[0] and JThrowable.pending != null: return
                if jexc_pending[0] and JThrowable.pending != null: return
                index = J.jint(index - 1)
        if jexc_pending[0] and JThrowable.pending != null: return
        jguardN130832.release()
    if jexc_pending[0] and JThrowable.pending != null: return
class CameraTransition extends JObject:
    const jinterfaces_CameraTransition = " "
    const jclassname_CameraTransition = "org.allbinary.game.canvas.CameraTransition"
    var state = null
    var name = null
    var layer = null
    var easing = null
    var fromX = 0
    var fromY = 0
    var toX = 0.0
    var toY = 0.0
    var start = 0
    var duration = 0
    
    func jfields_CameraTransition():
        return self
    
    func jinit_CameraTransition_7(state, name, layer, x, y, easing, duration):
        super.jinit_JObject_0()
        self.jfields_CameraTransition()
        self.state = state
        self.name = name
        self.layer = layer
        self.easing = easing
        var jcN117850 = state.cameraLeft_1(layer)
        if jexc_pending[0] and JThrowable.pending != null: return self
        self.fromX = jcN117850
        if jexc_pending[0] and JThrowable.pending != null: return self
        var jcN117897 = state.cameraTop_1(layer)
        if jexc_pending[0] and JThrowable.pending != null: return self
        self.fromY = jcN117897
        if jexc_pending[0] and JThrowable.pending != null: return self
        self.toX = x
        self.toY = y
        var jcN118000 = state.sceneTime_0()
        if jexc_pending[0] and JThrowable.pending != null: return self
        self.start = jcN118000
        if jexc_pending[0] and JThrowable.pending != null: return self
        self.duration = duration
        return self
    
    func update_1(now):
        var t = (float(1) if (self.duration <= 0) else Math.max_2(0, Math.min_2(1, (float(float(((now - self.start)))) / float(self.duration)))))
        if jexc_pending[0] and JThrowable.pending != null: return false
        var progress = (1 if (t >= 1.0) else GDPositionTweens.eased_2(t, self.easing))
        if jexc_pending[0] and JThrowable.pending != null: return false
        self.state.centerWorldView_3(self.layer, J.jd2i(Math.round_1((float(self.fromX) + (((self.toX - float(self.fromX))) * progress)))), J.jd2i(Math.round_1((float(self.fromY) + (((self.toY - float(self.fromY))) * progress)))))
        if jexc_pending[0] and JThrowable.pending != null: return false
        return (t >= 1.0)
class SceneTransition extends JObject:
    const jinterfaces_SceneTransition = " "
    const jclassname_SceneTransition = "org.allbinary.game.canvas.SceneTransition"
    var scene_pSceneTransition = null
    var variables_pSceneTransition = null
    var name_pSceneTransition = null
    var path_pSceneTransition = null
    var easing_pSceneTransition = null
    var initial_pSceneTransition = 0.0
    var target_pSceneTransition = 0.0
    var start_pSceneTransition = 0
    var duration_pSceneTransition = 0
    
    func jfields_SceneTransition():
        return self
    
    func jinit_SceneTransition_8(scene, variables, name, path, target, easing, start, duration):
        super.jinit_JObject_0()
        self.jfields_SceneTransition()
        self.scene_pSceneTransition = scene
        self.variables_pSceneTransition = variables
        self.name_pSceneTransition = name
        self.path_pSceneTransition = path
        self.target_pSceneTransition = target
        self.easing_pSceneTransition = easing
        self.start_pSceneTransition = start
        self.duration_pSceneTransition = duration
        var value = variables.get_2(scene, path)
        if jexc_pending[0] and JThrowable.pending != null: return self
        self.initial_pSceneTransition = (J.d_doubleValue_0((value)) if J.jinstanceof(value, "Number") else float(0))
        if jexc_pending[0] and JThrowable.pending != null: return self
        return self
    
    func update_1(now):
        var t = (float(1) if (self.duration_pSceneTransition <= 0) else Math.min_2(1, Math.max_2(0, (float(float(((now - self.start_pSceneTransition)))) / float(self.duration_pSceneTransition)))))
        if jexc_pending[0] and JThrowable.pending != null: return false
        var value = (self.target_pSceneTransition if (t >= 1.0) else (self.initial_pSceneTransition + (((self.target_pSceneTransition - self.initial_pSceneTransition)) * GDPositionTweens.eased_2(t, self.easing_pSceneTransition))))
        if jexc_pending[0] and JThrowable.pending != null: return false
        self.variables_pSceneTransition.set_3(self.scene_pSceneTransition, self.path_pSceneTransition, value)
        if jexc_pending[0] and JThrowable.pending != null: return false
        return (t >= 1.0)
class Transition extends JObject:
    const jinterfaces_Transition = " "
    const jclassname_Transition = "org.allbinary.game.canvas.Transition"
    var layer = null
    var owner = null
    var name = null
    var horizontal = false
    var distance = 0.0
    var angular = false
    var resizing = false
    var scaling = false
    var initialScaleX = 0.0
    var initialScaleY = 0.0
    var initialSize = 0
    var alpha = false
    var initialOpacity = 0.0
    var initialAngle = 0
    var easing = null
    var start = 0
    var duration = 0
    var destroy = false
    var advanced = 0
    var otherDistance = 0.0
    var otherAdvanced = 0
    
    func jfields_Transition():
        return self
    
    func jinit_Transition_8(layer, name, horizontal, target, easing, start, duration, destroy):
        super.jinit_JObject_0()
        self.jfields_Transition()
        self.layer = layer
        self.owner = layer.gdObject
        self.name = name
        self.horizontal = horizontal
        self.distance = (target - float(((layer.getXP_0() if horizontal else layer.getYP_0()))))
        if jexc_pending[0] and JThrowable.pending != null: return self
        self.easing = easing
        self.start = start
        self.duration = duration
        self.destroy = destroy
        return self
    
    func progress_1(now):
        return (1.0 if (self.duration <= 0) else Math.max_2(0, Math.min_2(1, (float(float(((now - self.start)))) / float(self.duration)))))
    
    func update_1(now):
        if ((not J.jsame(self.layer.gdObject, self.owner) or self.layer.isDestroyed_0())) and not (jexc_pending[0] and JThrowable.pending != null):
            return true
        elif jexc_pending[0] and JThrowable.pending != null: return false
        if jexc_pending[0] and JThrowable.pending != null: return false
        var t = progress_1(now)
        if jexc_pending[0] and JThrowable.pending != null: return false
        var jcN122685 = GDPositionTweens.eased_2(t, self.easing)
        if jexc_pending[0] and JThrowable.pending != null: return false
        apply_1(jcN122685)
        if jexc_pending[0] and JThrowable.pending != null: return false
        if ((t >= 1.0) and self.destroy):
            self.layer.setDestroyed_1(true)
            if jexc_pending[0] and JThrowable.pending != null: return false
        if jexc_pending[0] and JThrowable.pending != null: return false
        return (t >= 1.0)
    
    func apply_1(progress):
        var amount = J.jd2i(Math.round_1((self.distance * progress)))
        if jexc_pending[0] and JThrowable.pending != null: return
        var delta = (((int(amount - self.advanced) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        self.advanced = amount
        var otherAmount = J.jd2i(Math.round_1((self.otherDistance * progress)))
        if jexc_pending[0] and JThrowable.pending != null: return
        var otherDelta = (((int(otherAmount - self.otherAdvanced) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        self.otherAdvanced = otherAmount
        if self.scaling:
            self.owner.scaleX = J.jtofloat(((float(self.initialScaleX) + (self.distance * progress))))
            self.owner.scaleY = J.jtofloat(((float(self.initialScaleY) + (self.otherDistance * progress))))
            self.layer.updateGDObject_1(0)
            if jexc_pending[0] and JThrowable.pending != null: return
        elif self.resizing:
            var dimension = Math.max_2(0, (((int(self.initialSize + amount) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
            if jexc_pending[0] and JThrowable.pending != null: return
            self.layer.gdObject.updateSize_2((dimension if self.horizontal else self.layer.gdObject.width), (self.layer.gdObject.height if self.horizontal else dimension))
            if jexc_pending[0] and JThrowable.pending != null: return
            self.layer.updateSize_0()
            if jexc_pending[0] and JThrowable.pending != null: return
        elif self.alpha:
            self.layer.gdObject.opacity = J.jtofloat(((float(self.initialOpacity) + (self.distance * progress))))
            self.layer.updateGDObject_1(0)
            if jexc_pending[0] and JThrowable.pending != null: return
        elif self.angular:
            if (delta != 0):
                self.layer.gdObject.setAngle_2(J.jshort(((((int(self.initialAngle + amount) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))), self.layer)
                if jexc_pending[0] and JThrowable.pending != null: return
            if jexc_pending[0] and JThrowable.pending != null: return
        elif ((delta != 0) or (otherDelta != 0)):
            var jcN123330 = self.layer.getXP_0()
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN123389 = self.layer.getYP_0()
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN123444 = self.layer.getZP_0()
            if jexc_pending[0] and JThrowable.pending != null: return
            self.layer.setPosition_3((((int(jcN123330 + ((delta if self.horizontal else otherDelta))) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (((int(jcN123389 + ((otherDelta if self.horizontal else delta))) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), jcN123444)
            if jexc_pending[0] and JThrowable.pending != null: return
            self.layer.updateGDObject_1(0)
            if jexc_pending[0] and JThrowable.pending != null: return
        if jexc_pending[0] and JThrowable.pending != null: return
class VariableTransition extends Transition:
    const jinterfaces_VariableTransition = " "
    const jclassname_VariableTransition = "org.allbinary.game.canvas.VariableTransition"
    var variables_pVariableTransition = null
    var path_pVariableTransition = null
    var initial_pVariableTransition = 0.0
    var target_pVariableTransition = 0.0
    
    func jfields_VariableTransition():
        return self
    
    func jinit_VariableTransition_9(layer, name, path, variables, target, easing, start, duration, destroy):
        var jcN124422 = layer.getXP_0()
        if jexc_pending[0] and JThrowable.pending != null: return self
        super.jinit_Transition_8(layer, name, true, jcN124422, easing, start, duration, destroy)
        self.jfields_VariableTransition()
        if jexc_pending[0] and JThrowable.pending != null: return self
        self.variables_pVariableTransition = variables
        self.path_pVariableTransition = path
        self.target_pVariableTransition = target
        var value = variables.get_2(self.owner, path)
        if jexc_pending[0] and JThrowable.pending != null: return self
        self.initial_pVariableTransition = (J.d_doubleValue_0((value)) if J.jinstanceof(value, "Number") else 0.0)
        if jexc_pending[0] and JThrowable.pending != null: return self
        return self
    
    func apply_1(progress):
        self.variables_pVariableTransition.set_3(self.owner, self.path_pVariableTransition, (self.target_pVariableTransition if (progress == 1.0) else (self.initial_pVariableTransition + (((self.target_pVariableTransition - self.initial_pVariableTransition)) * progress))))
        if jexc_pending[0] and JThrowable.pending != null: return
    func apply_1_double(progress):
        return apply_1(progress)

