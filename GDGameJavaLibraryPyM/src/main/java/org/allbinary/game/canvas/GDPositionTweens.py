# Generated Code Do Not Modify
# package org.allbinary.game.canvas

from __future__ import annotations

import math
from java.lang.JavaMonitor import java_monitor, java_wait
from java.lang.JavaRuntimeStatic import java_equals
from java.lang.Number import Number
from java.lang.JavaRuntimeStatic import java_inherited_overloads
from java.lang.JavaRuntimeStatic import java_predicate
from java.lang.JavaRuntimeStatic import java_divide
from java.lang.JavaRuntimeStatic import java_str, java_float_str, java_double_str, java_idiv, java_ldiv, java_irem, java_fdiv, java_frem, java_d2i, java_d2l, java_string_hash, java_compare_to, java_box_same, java_box_hash, java_unbox, java_round
from java.lang.JavaRuntimeStatic import java_fmax, java_fmin
import threading


# Updates position relative to the layer's current position, including camera scrolling. 
class GDPositionTweens:
    _lock = threading.RLock()
    class CameraTransition:

        def _init_fields(self) -> None:
            if "state" not in vars(self): self.state: GDInstructionState = None
            if "name" not in vars(self): self.name: str = None
            if "layer" not in vars(self): self.layer: str = None
            if "easing" not in vars(self): self.easing: str = None
            if "fromX" not in vars(self): self.fromX: int = 0
            if "fromY" not in vars(self): self.fromY: int = 0
            if "toX" not in vars(self): self.toX: float = 0.0
            if "toY" not in vars(self): self.toY: float = 0.0
            if "start" not in vars(self): self.start: int = 0
            if "duration" not in vars(self): self.duration: int = 0
        

        def __init__(self, state: GDInstructionState, name: str, layer: str, x: float, y: float, easing: str, duration: long) -> None:
            __class__._init_fields(self)
            self.state = state
            self.name = name
            self.layer = layer
            self.easing = easing
            self.fromX = state.cameraLeft(layer)
            self.fromY = state.cameraTop(layer)
            self.toX = x
            self.toY = y
            self.start = state.sceneTime()
            self.duration = duration
        

        def update(self, now: long) -> bool:
            t: float = (1 if self.duration <= 0 else java_fmax(0, java_fmin(1, java_fdiv(float(((_jw if (_jw := now - self.start) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x8000000000000000) & 0xFFFFFFFFFFFFFFFF) - 0x8000000000000000))), float(self.duration)))))
            progress: float = (1 if t >= 1.0 else GDPositionTweens.eased(t, self.easing))
            self.state.centerWorldView(self.layer, (_jw if (_jw := java_round(float(self.fromX) + (self.toX - float(self.fromX)) * progress)) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (_jw if (_jw := java_round(float(self.fromY) + (self.toY - float(self.fromY)) * progress)) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
            return t >= 1.0
    class SceneTransition:

        def _init_fields(self) -> None:
            if "scene" not in vars(self): self.scene: GDSceneGlobals = None
            if "variables" not in vars(self): self.variables: GDInstructionVariables = None
            if "name" not in vars(self): self.name: str = None
            if "path" not in vars(self): self.path: str = None
            if "easing" not in vars(self): self.easing: str = None
            if "initial" not in vars(self): self.initial: float = 0.0
            if "target" not in vars(self): self.target: float = 0.0
            if "start" not in vars(self): self.start: int = 0
            if "duration" not in vars(self): self.duration: int = 0
        

        def __init__(self, scene: GDSceneGlobals, variables: GDInstructionVariables, name: str, path: str, target: float, easing: str, start: long, duration: long) -> None:
            __class__._init_fields(self)
            self.scene = scene
            self.variables = variables
            self.name = name
            self.path = path
            self.target = target
            self.easing = easing
            self.start = start
            self.duration = duration
            value: object = variables.get(scene, path)
            self.initial = (float((value)) if isinstance(value, Number) else 0)
        

        # throws Exception
        def update(self, now: long) -> bool:
            t: float = (1 if self.duration <= 0 else java_fmin(1, java_fmax(0, java_fdiv(float(((_jw if (_jw := now - self.start) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x8000000000000000) & 0xFFFFFFFFFFFFFFFF) - 0x8000000000000000))), float(self.duration)))))
            value: float = (self.target if t >= 1.0 else self.initial + (self.target - self.initial) * GDPositionTweens.eased(t, self.easing))
            self.variables.set(self.scene, self.path, value)
            return t >= 1.0
    class Transition:

        def _init_fields(self) -> None:
            if "layer" not in vars(self): self.layer: GDGameLayer = None
            if "owner" not in vars(self): self.owner: GDObject = None
            if "name" not in vars(self): self.name: str = None
            if "horizontal" not in vars(self): self.horizontal: bool = False
            if "distance" not in vars(self): self.distance: float = 0.0
            if "angular" not in vars(self): self.angular: bool = False
            if "resizing" not in vars(self): self.resizing: bool = False
            if "scaling" not in vars(self): self.scaling: bool = False
            if "initialScaleX" not in vars(self): self.initialScaleX: float = 0.0
            if "initialScaleY" not in vars(self): self.initialScaleY: float = 0.0
            if "initialSize" not in vars(self): self.initialSize: int = 0
            if "alpha" not in vars(self): self.alpha: bool = False
            if "initialOpacity" not in vars(self): self.initialOpacity: float = 0.0
            if "initialAngle" not in vars(self): self.initialAngle: int = 0
            if "easing" not in vars(self): self.easing: str = None
            if "start" not in vars(self): self.start: int = 0
            if "duration" not in vars(self): self.duration: int = 0
            if "destroy" not in vars(self): self.destroy: bool = False
            if "advanced" not in vars(self): self.advanced: int = 0
            if "otherDistance" not in vars(self): self.otherDistance: float = 0.0
            if "otherAdvanced" not in vars(self): self.otherAdvanced: int = 0
        

        def __init__(self, layer: GDGameLayer, name: str, horizontal: bool, target: float, easing: str, start: long, duration: long, destroy: bool) -> None:
            from org.allbinary.game.layer.GDGameLayer import GDGameLayer
            __class__._init_fields(self)
            self.layer = layer
            self.owner = layer.gdObject
            self.name = name
            self.horizontal = horizontal
            self.distance = target - ((layer.getXP() if horizontal else layer.getYP()))
            self.easing = easing
            self.start = start
            self.duration = duration
            self.destroy = destroy
        

        def progress(self, now: long) -> float:
            return (1.0 if self.duration <= 0 else java_fmax(0, java_fmin(1, java_fdiv(float(((_jw if (_jw := now - self.start) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x8000000000000000) & 0xFFFFFFFFFFFFFFFF) - 0x8000000000000000))), float(self.duration)))))
        

        # throws Exception
        def update(self, now: long) -> bool:
            if self.layer.gdObject is not self.owner or java_predicate(self.layer, "isDestroyed"):
                return True
            t: float = self.progress(now)
            self.apply(GDPositionTweens.eased(t, self.easing))
            if t >= 1.0 and self.destroy:
                self.layer.setDestroyed(True)
            return t >= 1.0
        

        # throws Exception
        def apply(self, progress: float) -> None:
            amount: int = (_jw if (_jw := java_round(self.distance * progress)) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            delta: int = (_jw if (_jw := amount - self.advanced) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            self.advanced = amount
            otherAmount: int = (_jw if (_jw := java_round(self.otherDistance * progress)) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            otherDelta: int = (_jw if (_jw := otherAmount - self.otherAdvanced) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            self.otherAdvanced = otherAmount
            if self.scaling:
                self.owner.scaleX = (self.initialScaleX + self.distance * progress)
                self.owner.scaleY = (self.initialScaleY + self.otherDistance * progress)
                self.layer.updateGDObject(0)
            elif self.resizing:
                dimension: int = max(0, (_jw if (_jw := self.initialSize + amount) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
                self.layer.gdObject.updateSize((dimension if self.horizontal else self.layer.gdObject.width), (self.layer.gdObject.height if self.horizontal else dimension))
                self.layer.updateSize()
            elif self.alpha:
                self.layer.gdObject.opacity = (self.initialOpacity + self.distance * progress)
                self.layer.updateGDObject(0)
            elif self.angular:
                if delta != 0:
                    self.layer.gdObject.setAngle(((int((self.initialAngle + amount)) + 32768) % 65536 - 32768), self.layer)
            elif delta != 0 or otherDelta != 0:
                self.layer.setPosition(self.layer.getXP() + ((delta if self.horizontal else otherDelta)), self.layer.getYP() + ((otherDelta if self.horizontal else delta)), self.layer.getZP())
                self.layer.updateGDObject(0)
    @java_inherited_overloads
    class VariableTransition(Transition):
        def _java_defaults(self):
            vars(self).setdefault("variables", None)
            vars(self).setdefault("path", None)
            vars(self).setdefault("initial", 0.0)
            vars(self).setdefault("target", 0.0)

        def _init_fields(self) -> None:
            if "variables" not in vars(self): self.variables: GDInstructionVariables = None
            if "path" not in vars(self): self.path: str = None
            if "initial" not in vars(self): self.initial: float = 0.0
            if "target" not in vars(self): self.target: float = 0.0
        

        def __init__(self, layer: GDGameLayer, name: str, path: str, variables: GDInstructionVariables, target: float, easing: str, start: long, duration: long, destroy: bool) -> None:
            __class__._java_defaults(self)
            from org.allbinary.game.layer.GDGameLayer import GDGameLayer
            super().__init__(layer, name, True, layer.getXP(), easing, start, duration, destroy)
            __class__._init_fields(self)
            self.variables = variables
            self.path = path
            self.target = target
            value: object = variables.get(self.owner, path)
            self.initial = (float((value)) if isinstance(value, Number) else 0.0)
        

        # throws Exception
        def apply(self, progress: float) -> None:
            self.variables.set(self.owner, self.path, (self.target if progress == 1.0 else self.initial + (self.target - self.initial) * progress))

    def _init_fields(self) -> None:
        from java.util.ArrayList import ArrayList
        from java.util.WeakHashMap import WeakHashMap
        self.lockObject: object = object()
        self.active: ArrayList[Transition] = ArrayList()
        self.sceneTransitions: ArrayList[SceneTransition] = ArrayList()
        self.cameraTransitions: ArrayList[CameraTransition] = ArrayList()
        self.completed: WeakHashMap[GDObject, HashSet[str]] = WeakHashMap()

    def __init__(self) -> None:
        __class__._init_fields(self)
    

    @staticmethod
    def eased(t: float, easing: str) -> float:
        progress: float = 0.0
        if java_equals("swingFrom", easing) or java_equals("easeInBack", easing):
            progress = t * t * (2.70158 * t - 1.70158)
        elif java_equals("swingTo", easing) or java_equals("easeOutBack", easing):
            u: float = t - 1.0
            progress = u * u * (2.70158 * u + 1.70158) + 1.0
        elif java_equals("bouncePast", easing):
            center: float = (0 if t < 1.0 / 2.75 else (1.5 if t < 2.0 / 2.75 else (2.25 if t < 2.5 / 2.75 else 2.625)))
            distance: float = 2.75 * t - center
            progress = (distance * distance if center == 0.0 else ((1.25 if center == 1.5 else (1.0625 if center == 2.25 else 1.015625))) - distance * distance)
        elif java_equals("easeOutQuad", easing):
            progress = t * (2.0 - t)
        elif java_equals("easeInOutQuad", easing):
            progress = (2.0 * t * t if t < 0.5 else 1.0 - 2.0 * (1.0 - t) * (1.0 - t))
        elif java_equals("easeInOutCubic", easing):
            progress = (4.0 * t * t * t if t < 0.5 else 1.0 - 4.0 * (1.0 - t) * (1.0 - t) * (1.0 - t))
        elif java_equals("easeInOutSine", easing):
            progress = (1.0 - math.cos(t * math.pi)) / 2.0
        elif java_equals("easeOutSine", easing):
            progress = math.sin(java_divide(t * math.pi, 2))
        elif java_equals("easeOutExpo", easing):
            progress = (1 if t >= 1.0 else 1.0 - math.pow(2, float(-10) * t))
        elif java_equals("easeOutCubic", easing):
            inverse: float = 1.0 - t
            progress = 1.0 - inverse * inverse * inverse
        elif java_equals("easeInCirc", easing):
            progress = 1.0 - math.sqrt(java_fmax(0, 1.0 - t * t))
        elif java_equals("easeInCubic", easing):
            progress = t * t * t
        else:
            progress = t
        return progress
    

    def startCamera(self, state: GDInstructionState, name: str, layer: str, x: float, y: float, easing: str, duration: long) -> None:
        with java_monitor(self.lockObject):
            for i in range((_jw if (_jw := self.cameraTransitions.size() - 1) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 0 - 1, -1):
                prior: CameraTransition = self.cameraTransitions.get(i)
                if java_equals(prior.name, name) or java_equals(prior.layer, layer):
                    self.cameraTransitions.remove(i)
            camera: CameraTransition = GDPositionTweens.CameraTransition(state, name, layer, x, y, easing, duration)
            if not (camera.update(camera.start)):
                self.cameraTransitions.add(camera)
    

    # throws Exception
    def startSceneVariable(self, scene: GDSceneGlobals, variables: GDInstructionVariables, name: str, path: str, target: float, easing: str, start: long, duration: long) -> None:
        with java_monitor(self.lockObject):
            for index in range((_jw if (_jw := self.sceneTransitions.size() - 1) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 0 - 1, -1):
                if java_equals(self.sceneTransitions.get(index).name, name):
                    self.sceneTransitions.remove(index)
            transition: SceneTransition = GDPositionTweens.SceneTransition(scene, variables, name, path, target, easing, start, duration)
            if not (transition.update(start)):
                self.sceneTransitions.add(transition)
    

    # throws Exception
    def startVariable(self, layer: GDGameLayer, name: str, path: str, variables: GDInstructionVariables, target: float, easing: str, start: long, duration: long, destroy: bool) -> None:
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        self.schedule(GDPositionTweens.VariableTransition(layer, name, path, variables, target, easing, start, duration, destroy))
    

    # throws Exception
    def stop(self, layer: GDGameLayer, name: str, finish: bool) -> None:
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        with java_monitor(self.lockObject):
            for index in range((_jw if (_jw := self.active.size() - 1) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 0 - 1, -1):
                item: Transition = self.active.get(index)
                if item.layer is layer and java_equals(item.name, name):
                    self.active.remove(index)
                    if finish and item.update((_jw if (_jw := item.start + item.duration) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x8000000000000000) & 0xFFFFFFFFFFFFFFFF) - 0x8000000000000000)):
                        self.complete(item)
    

    def clear(self) -> None:
        with java_monitor(self.lockObject):
            self.active.clear()
            self.sceneTransitions.clear()
            self.cameraTransitions.clear()
            self.completed.clear()
    

    def finished(self, layer: GDGameLayer, name: str) -> bool:
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        with java_monitor(self.lockObject):
            return self.completed.containsKey(layer.gdObject) and self.completed.get(layer.gdObject).contains(name)
    

    # throws Exception
    def complete(self, transition: Transition) -> None:
        from java.util.HashSet import HashSet
        if transition.layer.gdObject is not transition.owner or java_predicate(transition.layer, "isDestroyed"):
            self.completed.remove(transition.owner)
            return
        if not (self.completed.containsKey(transition.layer.gdObject)):
            self.completed.put(transition.layer.gdObject, HashSet())
        self.completed.get(transition.layer.gdObject).add(transition.name)
    

    def progress(self, layer: GDGameLayer, name: str, now: long) -> float:
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        with java_monitor(self.lockObject):
            for item in self.active:
                if item.layer is layer and item.owner is layer.gdObject and java_equals(item.name, name):
                    return item.progress(now)
            return (1.0 if self.finished(layer, name) else 0.0)
    

    def playing(self, layer: GDGameLayer, name: str) -> bool:
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        with java_monitor(self.lockObject):
            for item in self.active:
                if item.layer is layer and item.owner is layer.gdObject and java_equals(item.name, name):
                    return True
            return False
    

    # throws Exception
    def start(self, layer: GDGameLayer, name: str, horizontal: bool, target: float, easing: str, now: long, duration: long, destroy: bool) -> None:
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        self.schedule(GDPositionTweens.Transition(layer, name, horizontal, target, easing, now, duration, destroy))
    

    # throws Exception
    def startSize(self, layer: GDGameLayer, name: str, width: bool, target: float, easing: str, now: long, duration: long, destroy: bool) -> None:
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        item: Transition = GDPositionTweens.Transition(layer, name, width, target, easing, now, duration, destroy)
        item.resizing = True
        item.initialSize = (layer.gdObject.width if width else layer.gdObject.height)
        item.distance = target - float(item.initialSize)
        self.schedule(item)
    

    # throws Exception
    def startOpacity(self, layer: GDGameLayer, name: str, target: float, easing: str, now: long, duration: long, destroy: bool) -> None:
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        transition: Transition = GDPositionTweens.Transition(layer, name, True, layer.getXP(), easing, now, duration, destroy)
        transition.alpha = True
        transition.initialOpacity = layer.gdObject.opacity
        transition.distance = java_fmax(0, java_fmin(255, target)) - transition.initialOpacity
        self.schedule(transition)
    

    # throws Exception
    def startScale(self, layer: GDGameLayer, name: str, x: float, y: float, easing: str, now: long, duration: long, destroy: bool) -> None:
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        transition: Transition = GDPositionTweens.Transition(layer, name, True, layer.getXP(), easing, now, duration, destroy)
        transition.scaling = True
        transition.initialScaleX = layer.gdObject.scaleX
        transition.initialScaleY = layer.gdObject.scaleY
        transition.distance = x - transition.initialScaleX
        transition.otherDistance = y - transition.initialScaleY
        layer.setScalable()
        self.schedule(transition)
    

    # throws Exception
    def startAngle(self, layer: GDGameLayer, name: str, target: float, easing: str, now: long, duration: long, destroy: bool) -> None:
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        transition: Transition = GDPositionTweens.Transition(layer, name, True, layer.getXP(), easing, now, duration, destroy)
        transition.angular = True
        transition.initialAngle = layer.gdObject.Angle()
        transition.distance = target - float(transition.initialAngle)
        self.schedule(transition)
    

    # throws Exception
    def startPosition(self, layer: GDGameLayer, name: str, x: float, y: float, easing: str, now: long, duration: long, destroy: bool) -> None:
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        transition: Transition = GDPositionTweens.Transition(layer, name, True, x, easing, now, duration, destroy)
        transition.otherDistance = y - layer.getYP()
        self.schedule(transition)
    

    # throws Exception
    def schedule(self, next: Transition) -> None:
        with java_monitor(self.lockObject):
            for index in range((_jw if (_jw := self.active.size() - 1) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 0 - 1, -1):
                item: Transition = self.active.get(index)
                if item.layer is next.layer and java_equals(item.name, next.name):
                    self.active.remove(index)
            if self.completed.containsKey(next.layer.gdObject):
                self.completed.get(next.layer.gdObject).remove(next.name)
            if next.update(next.start):
                self.complete(next)
            else:
                self.active.add(next)
    

    # throws Exception
    def update(self, now: long) -> None:
        with java_monitor(self.lockObject):
            for index in range((_jw if (_jw := self.cameraTransitions.size() - 1) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 0 - 1, -1):
                if self.cameraTransitions.get(index).update(now):
                    self.cameraTransitions.remove(index)
            for index in range((_jw if (_jw := self.sceneTransitions.size() - 1) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 0 - 1, -1):
                if self.sceneTransitions.get(index).update(now):
                    self.sceneTransitions.remove(index)
            for index in range((_jw if (_jw := self.active.size() - 1) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 0 - 1, -1):
                transition: Transition = self.active.get(index)
                if transition.update(now):
                    self.active.remove(index)
                    self.complete(transition)
# from java.util.ArrayList import ArrayList
# from java.util.HashSet import HashSet
# from java.util.WeakHashMap import WeakHashMap
# from org.allbinary.game.layer.GDGameLayer import GDGameLayer
# from org.allbinary.game.layout.GDObject import GDObject


