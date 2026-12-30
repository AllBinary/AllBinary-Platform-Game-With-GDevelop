# Generated Code Do Not Modify
# package org.allbinary.game.canvas

from __future__ import annotations

import math
import random
import time
from java.lang.JavaMonitor import java_monitor, java_wait
from java.lang.JavaRuntimeStatic import java_equals
from java.lang.Number import Number
from java.lang.NoSuchMethodException import NoSuchMethodException
from java.lang.JavaBoxes import Integer
from java.lang.JavaThread import JavaThread
from java.lang.JavaRuntimeStatic import java_predicate
from java.lang.JavaRuntimeStatic import java_divide
from java.lang.JavaRuntimeStatic import java_str, java_float_str, java_double_str, java_idiv, java_ldiv, java_irem, java_fdiv, java_frem, java_d2i, java_d2l, java_string_hash, java_compare_to, java_box_same, java_box_hash, java_unbox, java_round
from java.lang.JavaRuntimeStatic import java_substring, java_last_index_of, java_split, java_get_bytes, java_new_string, java_int_to_string
from java.lang.JavaRuntimeStatic import java_index_of, java_trim, java_new_string, java_string_call, java_parse_int
from java.lang.JavaRuntimeStatic import java_fmax, java_fmin
import threading
from java.lang.JavaRuntimeStatic import lazy_static


# Mutable state shared by the instruction nodes of one scene. 
class GDInstructionState:
    RETURN_TWEEN: str = "__CancellableDraggable"
    orientationSource: OrientationSource = None
    NO_PHYSICS_POINTER: int = -2147483648
    _lock = threading.RLock()
    # The SwipeGesture extension tracks a single left button or touch in scene time.
    class Swipe:
        _lock = threading.RLock()

        def _init_fields(self) -> None:
            if "enabled" not in vars(self): self.enabled: bool = False
            if "active" not in vars(self): self.active: bool = False
            if "pointer" not in vars(self): self.pointer: int = 0
            if "start" not in vars(self): self.start: int = 0
            if "end" not in vars(self): self.end: int = 0
            self.endFrame: int = -1
            if "x" not in vars(self): self.x: int = 0
            if "y" not in vars(self): self.y: int = 0
            if "lastX" not in vars(self): self.lastX: int = 0
            if "lastY" not in vars(self): self.lastY: int = 0
            self.layer: str = ""

        def __init__(self) -> None:
            __class__._init_fields(self)
        

        def begin(self, pointer: int, point: GPoint, now: long) -> None:
            from org.allbinary.graphics.GPoint import GPoint
            if not (self.enabled) or self.active:
                return
            self.active = True
            self.pointer = pointer
            self.start = now
            self.x = point.getX()
            self.y = point.getY()
            self.lastX = self.x
            self.lastY = self.y
        

        def move(self, pointer: int, point: GPoint, ended: bool, now: long, frame: long) -> None:
            from org.allbinary.graphics.GPoint import GPoint
            if not (self.active) or pointer != self.pointer:
                return
            self.lastX = point.getX()
            self.lastY = point.getY()
            if ended:
                self.active = False
                self.end = now
                self.endFrame = frame
        

        def measure(self, expression: str) -> float:
            dx: int = (_jw if (_jw := self.lastX - self.x) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            dy: int = (_jw if (_jw := self.lastY - self.y) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            length: float = math.ceil(math.hypot(dx, dy))
            switch_value = java_substring(expression, expression.rfind(':') + 1).replace("this.gdUtil.", "").replace("()", "")
            if switch_value in ("StartPointX",):
                    return float(self.x)
            elif switch_value in ("StartPointY",):
                    return float(self.y)
            elif switch_value in ("EndPointX",):
                    return float(self.lastX)
            elif switch_value in ("EndPointY",):
                    return float(self.lastY)
            elif switch_value in ("DirectionX",):
                    return float(dx)
            elif switch_value in ("DirectionY",):
                    return float(dy)
            elif switch_value in ("DirectionNormX",):
                    return (0 if length == 0.0 else (float(dx) / length if length else java_fdiv(float(dx), length)))
            elif switch_value in ("DirectionNormY",):
                    return (0 if length == 0.0 else (float(dy) / length if length else java_fdiv(float(dy), length)))
            elif switch_value in ("Length",):
                    return length
            elif switch_value in ("Angle",):
                    return math.degrees(math.atan2(dy, dx))
            else:
                    raise ValueError(expression)
        

        def average(self, diagonal: bool) -> str:
            index: int = math.floorMod(java_d2i(math.floor(java_fdiv(self.measure("Angle"), float(((45 if diagonal else 90)))) + 0.5)), (8 if diagonal else 4))
            return (["RIGHT", "DOWN-RIGHT", "DOWN", "DOWN-LEFT", "LEFT", "UP-LEFT", "UP", "UP-RIGHT"][index] if diagonal else ["RIGHT", "DOWN", "LEFT", "UP"][index])
        

        def value(self, function: str, now: long) -> float:
            dx: int = (_jw if (_jw := self.lastX - self.x) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            dy: int = (_jw if (_jw := self.lastY - self.y) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            switch_value = java_substring(function, function.rfind(':') + 1).replace("this.gdUtil.", "")
            if switch_value in ("StartX",):
                    return float(self.x)
            elif switch_value in ("StartY",):
                    return float(self.y)
            elif switch_value in ("EndX",):
                    return float((0 if self.active else self.lastX))
            elif switch_value in ("EndY",):
                    return float((0 if self.active else self.lastY))
            elif switch_value in ("DistanceX",):
                    return float((dx if dx == -2147483648 else abs(dx)))
            elif switch_value in ("DistanceY",):
                    return float((dy if dy == -2147483648 else abs(dy)))
            elif switch_value in ("Distance",):
                    return math.sqrt(float(dx) * float(dx) + float(dy) * float(dy))
            elif switch_value in ("Angle",):
                    return math.degrees(math.atan2(dy, dx))
            elif switch_value in ("Duration",):
                    return float(((_jw if (_jw := ((now if self.active else self.end)) - self.start) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x8000000000000000) & 0xFFFFFFFFFFFFFFFF) - 0x8000000000000000))) * 0.001
            else:
                    raise ValueError(function)
        

        def direction(self, expected: str) -> bool:
            dx: int = (_jw if (_jw := self.lastX - self.x) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            dy: int = (_jw if (_jw := self.lastY - self.y) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            return java_equals(expected, ((("Left" if dx < 0 else "Right")) if (dx if dx == -2147483648 else abs(dx)) > (dy if dy == -2147483648 else abs(dy)) else (("Up" if dy < 0 else "Down"))))
    class Orbit:
        _lock = threading.RLock()

        def _init_fields(self) -> None:
            from java.util.WeakHashMap import WeakHashMap
            if "quantity" not in vars(self): self.quantity: float = 0.0
            if "speed" not in vars(self): self.speed: float = 0.0
            if "radiusX" not in vars(self): self.radiusX: float = 0.0
            if "radiusY" not in vars(self): self.radiusY: float = 0.0
            if "spin" not in vars(self): self.spin: float = 0.0
            if "angle" not in vars(self): self.angle: float = 0.0
            if "depth" not in vars(self): self.depth: int = 0
            if "fillGap" not in vars(self): self.fillGap: bool = False
            self.offsets: WeakHashMap[GDGameLayer, float] = WeakHashMap()

        def __init__(self) -> None:
            __class__._init_fields(self)
        

        # throws Exception
        def animate(self, state: GDInstructionState, center: GDGameLayer, factory: GDExtensionObjectList, seconds: float) -> None:
            from java.util.ArrayList import ArrayList
            from org.allbinary.game.layer.GDGameLayer import GDGameLayer
            children: ArrayList[GDGameLayer] = ArrayList()
            index = 0
            while index < factory.instances.size():
                child: GDGameLayer = factory.instances.get(index)
                if not (java_predicate(child, "isDestroyed")) and center.linkedGDGameLayerList.contains(child):
                    children.add(child)
                index += 1
            count: int = max(0, java_d2i(self.quantity))
            changed: bool = count != children.size()
            while children.size() > count:
                removed: GDGameLayer = children.remove((_jw if (_jw := children.size() - 1) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
                center.linkedGDGameLayerList.remove(removed)
                removed.linkedGDGameLayerList.remove(center)
                self.offsets.remove(removed)
                removed.setDestroyed(True)
            while children.size() < count:
                child: GDGameLayer = factory.create(state, center.getXP(), center.getYP(), center.gdObject.gdLayerName)
                center.linkedGDGameLayerList.add(child)
                child.linkedGDGameLayerList.add(center)
                children.add(child)
            self.angle = java_frem((self.angle + self.speed * seconds), 360.0)
            for index in range(0, count):
                child: GDGameLayer = children.get(index)
                if not (self.offsets.containsKey(child)) or (changed and self.fillGap):
                    self.offsets.put(child, (360.0 * float(((_jw if (_jw := index + 1) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))) / float(count) if float(count) else java_fdiv(360.0 * float(((_jw if (_jw := index + 1) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))), float(count))))
                radians: float = math.radians(self.angle + self.offsets.get(child))
                x: int = center.getXP() + (_jw if (_jw := java_round(float(((_jw if (_jw := center.gdObject.width - child.gdObject.width) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))) * 0.5 + self.radiusX * math.cos(radians))) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                y: int = center.getYP() + (_jw if (_jw := java_round(float(((_jw if (_jw := center.gdObject.height - child.gdObject.height) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))) * 0.5 + self.radiusY * math.sin(radians))) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                z: int = center.getZP() + self.depth
                reorder: bool = child.getZP() != z
                child.setPosition(x, y, z)
                child.gdObject.zOrder = z
                child.updateGDObject(0)
                if reorder:
                    state.updateDepth(child)
                if self.spin != 0.0:
                    state.eventForces.rotate(child, self.spin * seconds)
    class Drag:
        _lock = threading.RLock()

        def _init_fields(self) -> None:
            if "layer" not in vars(self): self.layer: GDGameLayer = None
            if "behavior" not in vars(self): self.behavior: str = None
            if "offsetX" not in vars(self): self.offsetX: int = 0
            if "offsetY" not in vars(self): self.offsetY: int = 0
        

        def __init__(self, layer: GDGameLayer, behavior: str, x: int, y: int) -> None:
            from org.allbinary.game.layer.GDGameLayer import GDGameLayer
            __class__._init_fields(self)
            self.layer = layer
            self.behavior = behavior
            self.offsetX = x - layer.getXP()
            self.offsetY = y - layer.getYP()
    class DragOrigin:
        _lock = threading.RLock()

        def _init_fields(self) -> None:
            if "anyType" not in vars(self): self.anyType: GDObject = None
            if "behavior" not in vars(self): self.behavior: str = None
            if "x" not in vars(self): self.x: int = 0
            if "y" not in vars(self): self.y: int = 0
        

        def __init__(self, layer: GDGameLayer, behavior: str) -> None:
            from org.allbinary.game.layer.GDGameLayer import GDGameLayer
            __class__._init_fields(self)
            self.anyType = layer.gdObject
            self.behavior = behavior
            self.x = layer.getXP()
            self.y = layer.getYP()
    class OrientationSource:
        _lock = threading.RLock()
        

        def update(self, state: GDInstructionState, listening: bool) -> None:
            pass
    class ObjectTimer:
        _lock = threading.RLock()

        def _init_fields(self) -> None:
            if "start" not in vars(self): self.start: int = 0
            self.pausedAt: int = -1
        

        def __init__(self, now: long) -> None:
            __class__._init_fields(self)
            self.start = now
        

        def elapsed(self, now: long) -> int:
            return (_jw if (_jw := ((now if self.pausedAt < 0 else self.pausedAt)) - self.start) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x8000000000000000) & 0xFFFFFFFFFFFFFFFF) - 0x8000000000000000)
    class DeferredCall:
        _lock = threading.RLock()

        def _init_fields(self) -> None:
            if "due" not in vars(self): self.due: int = 0
            if "action" not in vars(self): self.action: object = None
        

        def __init__(self, due: long, action: object) -> None:
            __class__._init_fields(self)
            self.due = due
            self.action = action
    class LinkedPress:
        _lock = threading.RLock()

        def _init_fields(self) -> None:
            if "slots" not in vars(self): self.slots: list[GDGameLayer] = None
            if "sourceSlot" not in vars(self): self.sourceSlot: int = 0
            if "targetSlot" not in vars(self): self.targetSlot: int = 0
            if "previousSource" not in vars(self): self.previousSource: GDGameLayer = None
            if "previousTarget" not in vars(self): self.previousTarget: GDGameLayer = None
            if "previousPicks" not in vars(self): self.previousPicks: HashMap[str, GDGameLayer] = None
        

        def __init__(self, slots: list[GDGameLayer], sourceSlot: int, targetSlot: int, picks: HashMap[str, GDGameLayer]) -> None:
            from java.util.HashMap import HashMap
            from org.allbinary.game.layer.GDGameLayer import GDGameLayer
            __class__._init_fields(self)
            self.slots = slots
            self.sourceSlot = sourceSlot
            self.targetSlot = targetSlot
            self.previousSource = slots[sourceSlot]
            self.previousTarget = slots[targetSlot]
            self.previousPicks = HashMap(picks)
    class Attachment:
        _lock = threading.RLock()

        def _init_fields(self) -> None:
            if "base" not in vars(self): self.base: GDGameLayer = None
            if "dx" not in vars(self): self.dx: int = 0
            if "dy" not in vars(self): self.dy: int = 0
            if "start" not in vars(self): self.start: int = 0
            if "offset" not in vars(self): self.offset: int = 0
            if "baseX" not in vars(self): self.baseX: float = 0.0
            if "baseY" not in vars(self): self.baseY: float = 0.0
            if "lastX" not in vars(self): self.lastX: float = 0.0
            if "lastY" not in vars(self): self.lastY: float = 0.0
        

        def __init__(self, child: GDGameLayer, base: GDGameLayer) -> None:
            from org.allbinary.game.layer.GDGameLayer import GDGameLayer
            __class__._init_fields(self)
            self.base = base
            self.start = base.gdObject.Angle()
            self.baseX = java_fmax(0.0001, abs(base.gdObject.scaleX))
            self.baseY = java_fmax(0.0001, abs(base.gdObject.scaleY))
            self.lastX = self.baseX
            self.lastY = self.baseY
            self.offset = child.gdObject.Angle() - self.start
            self.dx = child.gdObject.CenterX() - base.gdObject.CenterX()
            self.dy = child.gdObject.CenterY() - base.gdObject.CenterY()
        

        # throws Exception
        def apply(self, child: GDGameLayer) -> None:
            from org.allbinary.game.layer.GDGameLayer import GDGameLayer
            angle: int = self.base.gdObject.Angle()
            radians: float = math.radians((_jw if (_jw := angle - self.start) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
            cos: float = math.cos(radians)
            sin: float = math.sin(radians)
            sx: float = java_fmax(0.0001, abs(self.base.gdObject.scaleX))
            sy: float = java_fmax(0.0001, abs(self.base.gdObject.scaleY))
            dx: float = (float(self.dx) * sx / self.baseX if self.baseX else java_fdiv(float(self.dx) * sx, self.baseX))
            dy: float = (float(self.dy) * sy / self.baseY if self.baseY else java_fdiv(float(self.dy) * sy, self.baseY))
            if sx != self.lastX or sy != self.lastY:
                child.gdObject.scaleX *= (sx / self.lastX if self.lastX else java_fdiv(sx, self.lastX))
                child.gdObject.scaleY *= (sy / self.lastY if self.lastY else java_fdiv(sy, self.lastY))
                child.updateSize()
                self.lastX = sx
                self.lastY = sy
            child.setPosition(self.base.gdObject.CenterX() + (_jw if (_jw := java_round(dx * cos - dy * sin)) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000) - java_idiv(child.gdObject.width, 2), self.base.gdObject.CenterY() + (_jw if (_jw := java_round(dx * sin + dy * cos)) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000) - java_idiv(child.gdObject.height, 2), child.getZP())
            child.gdObject.setAngle(((int((angle + self.offset)) + 32768) % 65536 - 32768), child)
            child.updateGDObject(0)
    class Fade:
        _lock = threading.RLock()

        def _init_fields(self) -> None:
            if "channels" not in vars(self): self.channels: HashMap[int, Channel] = None
            if "index" not in vars(self): self.index: int = 0
            if "channel" not in vars(self): self.channel: Channel = None
            if "initial" not in vars(self): self.initial: int = 0
            if "target" not in vars(self): self.target: int = 0
            self.start: int = int(time.time() * 1000)
            if "duration" not in vars(self): self.duration: int = 0
        

        def __init__(self, channels: HashMap[int, Channel], index: int, target: int, duration: long) -> None:
            from java.util.HashMap import HashMap
            __class__._init_fields(self)
            self.channels = channels
            self.index = index
            self.channel = channels.get(index)
            self.initial = self.channel.volume
            self.target = max(0, min(100, target))
            self.duration = duration
        

        def step(self, now: long) -> bool:
            if self.channels.get(self.index) != self.channel:
                return True
            ratio: float = (1 if self.duration <= 0 else java_fmin(1, java_fdiv(float(max(0, (_jw if (_jw := now - self.start) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x8000000000000000) & 0xFFFFFFFFFFFFFFFF) - 0x8000000000000000))), float(self.duration))))
            volume: int = (_jw if (_jw := java_round(float(self.initial) + float(((_jw if (_jw := self.target - self.initial) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))) * ratio)) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            self.channel.setVolume(volume)
            self.channel.volumeFraction = 0
            return ratio >= 1.0
    class Response:
        _lock = threading.RLock()

        def _init_fields(self) -> None:
            if "generation" not in vars(self): self.generation: int = 0
            if "destination" not in vars(self): self.destination: str = None
            if "body" not in vars(self): self.body: str = None
            if "continuation" not in vars(self): self.continuation: list[GDNode] = None
        

        def __init__(self, generation: int, destination: str, body: str, continuation: list[GDNode]) -> None:
            from org.allbinary.game.layout.GDNode import GDNode
            __class__._init_fields(self)
            self.continuation = continuation
            self.generation = generation
            self.destination = destination
            self.body = body

    def _init_fields(self) -> None:
        from java.util.ArrayList import ArrayList
        from java.util.ArrayDeque import ArrayDeque
        from java.util.HashMap import HashMap
        from java.util.HashSet import HashSet
        from java.util.WeakHashMap import WeakHashMap
        from java.util.concurrent.ConcurrentLinkedQueue import ConcurrentLinkedQueue
        from org.allbinary.game.layer.GDLightMap import GDLightMap
        from org.allbinary.graphics.GPoint import GPoint
        from org.allbinary.game.layer.AllBinaryGameLayerManager import AllBinaryGameLayerManager
        self.dialogue: GDDialogueTree = GDDialogueTree()
        self.layerManager: AllBinaryGameLayerManager = AllBinaryGameLayerManager.getNullInstance()
        self.variables: GDInstructionVariables = GDInstructionVariables()
        self.quests: GDQuestUI = GDQuestUI()
        self.layerTimeScale: HashMap[str, float] = HashMap()
        self.cameraZooms: HashMap[str, float] = HashMap()
        self.dungeonLayers: HashSet[str] = HashSet()
        self.cameraAngles: HashMap[str, float] = HashMap()
        self.cameraX: HashMap[str, int] = HashMap()
        self.cameraY: HashMap[str, int] = HashMap()
        self.originalColors: WeakHashMap[GDGameLayer, BasicColor] = WeakHashMap()
        self.effects_field: WeakHashMap[GDGameLayer, HashMap[str, str]] = WeakHashMap()
        self.storage: HashMap[str, JSONObject] = HashMap()
        self.down: HashSet[int] = HashSet()
        self.pressed: HashSet[int] = HashSet()
        self.released: HashSet[int] = HashSet()
        self.releasedControllers: HashSet[int] = HashSet()
        self.voiceRecognition: GDVoiceRecognition = GDVoiceRecognition()
        self.controllerPresses: HashMap[int, HashSet[str]] = HashMap()
        self.controllerReleases: HashMap[int, HashSet[str]] = HashMap()
        self.heldButtons: HashMap[int, HashSet[str]] = HashMap()
        self.controllerDown: HashMap[int, HashSet[int]] = HashMap()
        if "sceneStarted" not in vars(self): self.sceneStarted: bool = False
        self.fades: ArrayList[Fade] = ArrayList()
        self.responses: ConcurrentLinkedQueue[Response] = ConcurrentLinkedQueue()
        self.heldEvents: HashSet[int] = HashSet()
        if "opened" not in vars(self): self.opened: bool = False
        if "resumed" not in vars(self): self.resumed: bool = False
        if "touchStarted" not in vars(self): self.touchStarted: bool = False
        self.attracted: WeakHashMap[GDGameLayer, bool] = WeakHashMap()
        self.curves: GDCurvePath = GDCurvePath()
        self.swipe: Swipe = GDInstructionState.Swipe()
        self.objectSwipe: Swipe = GDInstructionState.Swipe()
        self.touchStarts: ArrayList[int] = ArrayList()
        self.touchEnds: HashSet[int] = HashSet()
        self.layerListMap: HashMap[str, BasicArrayList] = HashMap()
        self.touchPoints: HashMap[int, GPoint] = HashMap()
        self.structureStrings: HashMap[str, str] = HashMap()
        self.clickedObject: str = ""
        self.pressedPoints: HashMap[int, GPoint] = HashMap()
        self.clickStarts: ArrayList[GPoint] = ArrayList()
        self.clickEnds: ArrayList[GPoint] = ArrayList()
        self.layersVisible: HashMap[str, bool] = HashMap()
        self.disabledBehaviors: WeakHashMap[GDGameLayer, HashSet[str]] = WeakHashMap()
        self.bombCandidates: ArrayList[GDGameLayer] = ArrayList()
        self.stacks: WeakHashMap[GDGameLayer, ArrayList[GDGameLayer]] = WeakHashMap()
        self.flipNames: WeakHashMap[GDGameLayer, list[str]] = WeakHashMap()
        self.spritePoints: HashMap[str, list[int]] = HashMap()
        self.reflections: WeakHashMap[GDGameLayer, HashMap[str, GDGameLayer]] = WeakHashMap()
        self.pressedButton: int = 1
        if "pressNumber_field" not in vars(self): self.pressNumber_field: int = 0
        if "randomIndex_field" not in vars(self): self.randomIndex_field: int = 0
        self.selectorStart: int = -1
        self.switches: WeakHashMap[GDGameLayer, bool] = WeakHashMap()
        self.previousSwitches: WeakHashMap[GDGameLayer, bool] = WeakHashMap()
        self.selectedTool: str = "None"
        self.shadows: HashMap[GDGameLayer, GDShadowClones] = HashMap()
        self.panelControls: GDPanelControls = GDPanelControls()
        self.eventForces: GDEventForces = GDEventForces()
        self.joystickPads: HashMap[GDGameLayer, GDGameLayer] = HashMap()
        self.stickAngles: HashMap[GDGameLayer, float] = HashMap()
        self.touchSticks: HashMap[str, BasicArrayList] = HashMap()
        self.idlePoint: GPoint = GPoint(0, 0, 0)
        self.dialogs: Values = GDSettingsDialog.Values()
        self.titleClicks: HashMap[str, str] = HashMap()
        self.orbits: WeakHashMap[GDGameLayer, HashMap[str, Orbit]] = WeakHashMap()
        self.sceneFractions: HashMap[str, float] = HashMap()
        self.eventNumbers: HashMap[str, float] = HashMap()
        if "groupCamera" not in vars(self): self.groupCamera: bool = False
        self.drags: HashMap[int, Drag] = HashMap()
        self.dropped_field: HashSet[GDGameLayer] = HashSet()
        self.dragOrigins: WeakHashMap[GDGameLayer, DragOrigin] = WeakHashMap()
        self.dragReturns: HashMap[GDGameLayer, DragOrigin] = HashMap()
        self.cancelledDrags: HashSet[GDGameLayer] = HashSet()
        self.spawners: WeakHashMap[GDGameLayer, GDObjectSpawner] = WeakHashMap()
        self.linkMotion: WeakHashMap[GDGameLayer, Motion] = WeakHashMap()
        self.sliderValues: WeakHashMap[GDGameLayer, float] = WeakHashMap()
        self.sliderMaximum: WeakHashMap[GDGameLayer, float] = WeakHashMap()
        self.viewControls: ArrayList[GDGameLayer] = ArrayList()
        self.controlPointers: HashMap[int, GDGameLayer] = HashMap()
        if "sampledX" not in vars(self): self.sampledX: int = 0
        if "sampledY" not in vars(self): self.sampledY: int = 0
        if "sampledColor" not in vars(self): self.sampledColor: int = 0
        if "sampled" not in vars(self): self.sampled: bool = False
        self.strokeLayers: ArrayList[GDGameLayer] = ArrayList()
        if "strokeBackground" not in vars(self): self.strokeBackground: int = 0
        if "displayImageUnavailable" not in vars(self): self.displayImageUnavailable: bool = False
        self.noise: GDNoise2D = GDNoise2D()
        self.fieldPaths: WeakHashMap[GDGameLayer, GDFieldPath] = WeakHashMap()
        self.noiseFrequencies: HashMap[str, float] = HashMap()
        self.noiseOctaves: HashMap[str, int] = HashMap()
        self.noisePersistence: HashMap[str, float] = HashMap()
        self.noiseLacunarity: HashMap[str, float] = HashMap()
        if "rayX" not in vars(self): self.rayX: float = 0.0
        if "rayY" not in vars(self): self.rayY: float = 0.0
        if "rayZ" not in vars(self): self.rayZ: float = 0.0
        if "rayDX" not in vars(self): self.rayDX: float = 0.0
        if "rayDY" not in vars(self): self.rayDY: float = 0.0
        if "rayDZ" not in vars(self): self.rayDZ: float = 0.0
        if "intersectionX" not in vars(self): self.intersectionX: float = 0.0
        if "intersectionY" not in vars(self): self.intersectionY: float = 0.0
        if "hasViewRay" not in vars(self): self.hasViewRay: bool = False
        if "cameraPitch" not in vars(self): self.cameraPitch: float = 0.0
        if "cameraYaw" not in vars(self): self.cameraYaw: float = 0.0
        self.relativePointer: GDRelativePointer = GDRelativePointer()
        self.timeScale: float = 1.0
        if "dialogueDelta" not in vars(self): self.dialogueDelta: float = 0.0
        if "orientationListening" not in vars(self): self.orientationListening: bool = False
        if "orientationAvailable" not in vars(self): self.orientationAvailable: bool = False
        if "orientationFromDevice" not in vars(self): self.orientationFromDevice: bool = False
        if "alpha" not in vars(self): self.alpha: float = 0.0
        if "beta" not in vars(self): self.beta: float = 0.0
        if "gamma" not in vars(self): self.gamma: float = 0.0
        self.saves: GDSceneSave = GDSceneSave()
        self.flock: GDFlock = GDFlock()
        self.vibration: GDDeviceVibration = GDDeviceVibration()
        if "sceneMillis" not in vars(self): self.sceneMillis: int = 0
        self.objectTimers: WeakHashMap[GDObject, HashMap[str, ObjectTimer]] = WeakHashMap()
        self.tweens: GDPositionTweens = GDPositionTweens()
        self.cursorSampleFrame: int = -1
        if "lastCursorMotion" not in vars(self): self.lastCursorMotion: int = 0
        if "cursorX" not in vars(self): self.cursorX: int = 0
        if "cursorY" not in vars(self): self.cursorY: int = 0
        if "movedCursor" not in vars(self): self.movedCursor: bool = False
        self.deferred: ArrayList[DeferredCall] = ArrayList()
        self.timerStarts: HashMap[str, int] = HashMap()
        self.pausedTimers: HashMap[str, int] = HashMap()
        if "sceneRemainder" not in vars(self): self.sceneRemainder: float = 0.0
        self.layerRemainders: HashMap[str, float] = HashMap()
        self.layerDeltas: HashMap[str, int] = HashMap()
        self.frameTimes: ArrayDeque[int] = ArrayDeque()
        if "framesPerSecond" not in vars(self): self.framesPerSecond: float = 0.0
        if "frameIndex_field" not in vars(self): self.frameIndex_field: int = 0
        if "generation" not in vars(self): self.generation: int = 0
        self.lights: GDLightMap = GDLightMap()
        self.topDown: GDTopDownMotion = GDTopDownMotion()
        self.roomCamera: GDRoomCamera = GDRoomCamera()
        self.unitSelection: GDRtsSelection = GDRtsSelection()
        self.sliderNumbers: HashMap[str, float] = HashMap()
        self.paths: GDPathMotion = GDPathMotion()
        self.navigation: GDPathMotion = GDPathMotion()
        self.flashes: WeakHashMap[GDGameLayer, HashMap[str, GDFlash]] = WeakHashMap()
        self.platforms: GDPlatformMotion = GDPlatformMotion()
        self.hedgehog: GDHedgehogMotion = GDHedgehogMotion()
        self.worlds: ArrayList[GDPhysicsWorld] = ArrayList(1)
        self.jointConnectors: WeakHashMap[GDGameLayer, GDJointConnector] = WeakHashMap()
        if "externalX" not in vars(self): self.externalX: int = 0
        if "externalY" not in vars(self): self.externalY: int = 0
        self.worldImages: HashMap[str, list[GDWorldImage]] = HashMap()
        self.followedViews: HashMap[str, list[float]] = HashMap()
        self.followLimits: HashMap[str, list[int]] = HashMap()
        if "lastPressedCode" not in vars(self): self.lastPressedCode: int = 0
        if "keySeen" not in vars(self): self.keySeen: bool = False
        if "polledLetters" not in vars(self): self.polledLetters: int = 0
        self.controllerNames: HashMap[int, str] = HashMap()
        self.controllerButtons: HashMap[int, HashMap[str, str]] = HashMap()
        self.lastButtonIds: HashMap[int, int] = HashMap()
        self.stickPositions: HashMap[int, list[float]] = HashMap()
        if "pollsSpace" not in vars(self): self.pollsSpace: bool = False
        if "pollsControl" not in vars(self): self.pollsControl: bool = False
        self.releasedGroups: HashMap[str, GDGameLayer] = HashMap()
        self.linkedPresses: ArrayDeque[LinkedPress] = ArrayDeque()
        self.nearestByNode: HashMap[int, GDGameLayer] = HashMap()
        self.instanceRandom: random.Random = random.Random()
        self.instancePicks: HashMap[int, GDInstanceSelection] = HashMap()
        self.oscillations: WeakHashMap[GDGameLayer, list[float]] = WeakHashMap()
        self.attachments: WeakHashMap[GDGameLayer, Attachment] = WeakHashMap()
        self.depthOffsets: HashMap[str, int] = HashMap()
        self.creationDepths: HashMap[str, int] = HashMap()
        if "initialDepthPending" not in vars(self): self.initialDepthPending: bool = False
        if "initialDepthChecked" not in vars(self): self.initialDepthChecked: bool = False

    def __init__(self) -> None:
        __class__._init_fields(self)
    

    def cameraZoom(self, layer: str) -> float:
        return self.cameraZooms.getOrDefault(layer, 1.0)
    

    def setCameraZoom(self, layer: str, zoom: float) -> None:
        if zoom > 0.0 and Double.isFinite(zoom):
            self.cameraZooms.put(layer, zoom)
            if self.dungeonLayers.contains(layer):
                self.projectView(layer, self.cameraLeft(layer), self.cameraTop(layer))
    

    def copyCameraAngle(self, source: str, destination: str) -> None:
        self.cameraAngles.put(destination, self.cameraAngles.getOrDefault(source, 0.0))
    

    def cameraLeft(self, layer: str) -> int:
        return self.cameraX.getOrDefault(layer, 0)
    

    def cameraTop(self, layer: str) -> int:
        return self.cameraY.getOrDefault(layer, 0)
    

    def installVoiceRecognition(self, service: GDVoiceRecognition) -> None:
        self.voiceRecognition = service
    

    def firstMatch(self, event: int, active: bool) -> bool:
        if active:
            return self.heldEvents.add(event)
        self.heldEvents.remove(event)
        return False
    

    def booleanArgument(self, values: list[object], numbers: list[int], index: int) -> bool:
        if values is not None and index < len(values) and values[index] is not None:
            value: str = str(values[index])
            return (str(value).lower() == "true") or java_equals("1", value) or ("yes".lower() == str(value).lower())
        return numbers is not None and index < len(numbers) and numbers[index] != 0
    

    def swipePoint(self, expression: str) -> int:
        return java_d2i(self.objectSwipe.measure(expression))
    

    def layerVisible(self, name: str) -> bool:
        return self.layersVisible.getOrDefault(name, True)
    

    def setLayerVisible(self, name: str, visible: bool) -> None:
        self.layersVisible.put(name, visible)
    

    def initiallyHidden(self, name: str) -> None:
        self.layersVisible.putIfAbsent(name, False)
    

    def inside_j2(self, layer: GDGameLayer, point: GPoint) -> bool:
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        from org.allbinary.graphics.GPoint import GPoint
        return self.inside(layer, self.groupCoordinate(layer, point.getX(), True), self.groupCoordinate(layer, point.getY(), False))
    

    def inside_j3(self, layer: GDGameLayer, x: int, y: int) -> bool:
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        from org.allbinary.math.RectangleCollisionUtil import RectangleCollisionUtil
        if not (self.layerVisible(layer.gdObject.gdLayerName)):
            return False
        if java_predicate(layer, "hasPathOrigin"):
            return layer.pathContains(x, y)
        return RectangleCollisionUtil.getInstance().isInside(layer.getXP(), layer.hitTop(), layer.getX2(), layer.hitBottom(), layer.sliderCoordinate(x, y, True), layer.sliderCoordinate(x, y, False))

    def inside(self, *args):
        implementation = __class__.__dict__.get("inside_j" + str(len(args)))
        if implementation is not None: return implementation.__get__(self, __class__)(*args)
        return super().inside(*args)
    

    def enableBehavior(self, layer: GDGameLayer, behavior: str, enabled: bool) -> None:
        from java.util.HashSet import HashSet
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        if enabled:
            if self.disabledBehaviors.containsKey(layer):
                self.disabledBehaviors.get(layer).remove(behavior)
        else:
            if not (self.disabledBehaviors.containsKey(layer)):
                self.disabledBehaviors.put(layer, HashSet())
            self.disabledBehaviors.get(layer).add(behavior)
    

    # throws Exception
    def initializeBombPlayer(self, layer: GDGameLayer, behavior: str, id: float, capacity: float, range: float, bombKey: str) -> None:
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        prefix: str = "__behavior." + (behavior if behavior is not None else "null") + "."
        self.variables.set(layer.gdObject, (prefix if prefix is not None else "null") + "Id", id)
        self.variables.set(layer.gdObject, (prefix if prefix is not None else "null") + "InitialBombCapacity", capacity)
        self.variables.set(layer.gdObject, (prefix if prefix is not None else "null") + "InitialBombRange", range)
        self.variables.set(layer.gdObject, (prefix if prefix is not None else "null") + "BombCapacity", capacity)
        self.variables.set(layer.gdObject, (prefix if prefix is not None else "null") + "BombRange", range)
        self.variables.set(layer.gdObject, (prefix if prefix is not None else "null") + "IsDead", False)
        if not (java_predicate(bombKey, "isEmpty")):
            self.variables.set(layer.gdObject, "Keys.Bomb", bombKey)
    

    def enabled(self, layer: GDGameLayer, behavior: str) -> bool:
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        return not (self.disabledBehaviors.containsKey(layer)) or not (self.disabledBehaviors.get(layer).contains(behavior))
    

    # throws Exception
    def stack(self, owner: GDGameLayer) -> ArrayList[GDGameLayer]:
        from java.util.ArrayList import ArrayList
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        if not (self.stacks.containsKey(owner)):
            self.stacks.put(owner, ArrayList())
        stack: ArrayList[GDGameLayer] = self.stacks.get(owner)
        for i in range((_jw if (_jw := stack.size() - 1) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 0 - 1, -1):
            if java_predicate(stack.get(i), "isDestroyed"):
                stack.remove(i)
        return stack
    

    def configureFlip(self, layer: GDGameLayer, front: str, back: str) -> None:
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        if not (self.flipNames.containsKey(layer)):
            self.flipNames.put(layer, [front, back])
    

    def flipped(self, layer: GDGameLayer) -> bool:
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        return self.flipNames.containsKey(layer) and java_equals(self.flipNames.get(layer)[1], layer.gdObject.getAnimationFromIndex(layer.gdObject.animation))
    

    # throws Exception
    def flip(self, layer: GDGameLayer, back: bool) -> None:
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        if self.flipNames.containsKey(layer):
            name: str = self.flipNames.get(layer)[(1 if back else 0)]
            if layer.gdObject.setAnimation(layer.gdObject.getAnimation(name)):
                layer.resetAnimation()
    

    def needsSpritePoints(self) -> bool:
        return java_predicate(self.spritePoints, "isEmpty")
    

    def registerPoint_j5(self, name: str, animation: int, point: str, x: int, y: int) -> None:
        self.registerPoint(name, animation, point, x, y, 0, 0)
    

    def registerPoint_j7(self, name: str, animation: int, point: str, x: int, y: int, originX: int, originY: int) -> None:
        self.spritePoints.put((name if name is not None else "null") + "/" + str(animation) + "/" + (point if point is not None else "null"), [x, y, originX, originY])

    def registerPoint(self, *args):
        implementation = __class__.__dict__.get("registerPoint_j" + str(len(args)))
        if implementation is not None: return implementation.__get__(self, __class__)(*args)
        return super().registerPoint(*args)
    

    def hasOffsetOrigin(self, anyType: GDObject, point: str) -> bool:
        from org.allbinary.game.layout.GDObject import GDObject
        xy: list[int] = self.spritePoints.get((anyType.name if anyType.name is not None else "null") + "/" + str(anyType.animation) + "/" + (point if point is not None else "null"))
        return xy is not None and (xy[2] != 0 or xy[3] != 0)
    

    def spriteWorldPoint(self, anyType: GDObject, point: str, horizontal: bool) -> int:
        from org.allbinary.game.layout.GDObject import GDObject
        xy: list[int] = self.spritePoints.get((anyType.name if anyType.name is not None else "null") + "/" + str(anyType.animation) + "/" + (point if point is not None else "null"))
        base: int = (anyType.X() if horizontal else anyType.Y())
        if xy is None:
            return base
        x: float = float(((_jw if (_jw := xy[0] - xy[2]) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))) * anyType.scaleX
        y: float = float(((_jw if (_jw := xy[1] - xy[3]) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))) * anyType.scaleY
        angle: float = math.radians(anyType.Angle())
        offset: float = (x * math.cos(angle) - y * math.sin(angle) if horizontal else x * math.sin(angle) + y * math.cos(angle))
        return (_jw if (_jw := base + (_jw if (_jw := java_round(offset)) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
    

    def pointOffset(self, layer: GDGameLayer, point: str, axis: int, fallback: int) -> int:
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        if java_predicate(self.spritePoints, "isEmpty"):
            return fallback
        key: str = (layer.gdObject.name if layer.gdObject.name is not None else "null") + "/" + str(layer.gdObject.animation) + "/" + (point if point is not None else "null")
        return (self.spritePoints.get(key)[axis] if self.spritePoints.containsKey(key) else fallback)
    

    def pointerDown_j1(self, name: str) -> bool:
        code: int = (3 if ("Right".lower() == str(name).lower()) else (2 if ("Middle".lower() == str(name).lower()) else 1))
        return self.pointerDown() and self.pressedButton == code
    

    def pressNumber(self) -> int:
        return self.pressNumber_field
    

    def touchBeganOnSide(self, left: bool, width: int) -> bool:
        for id in self.touchStarts:
            if self.pressedPoints.containsKey(id) and (self.pressedPoints.get(id).getX() < java_idiv(width, 2)) == left:
                return True
        return False
    

    def pointerDown_j0(self) -> bool:
        return not (java_predicate(self.pressedPoints, "isEmpty"))

    def pointerDown(self, *args):
        implementation = __class__.__dict__.get("pointerDown_j" + str(len(args)))
        if implementation is not None: return implementation.__get__(self, __class__)(*args)
        return super().pointerDown(*args)
    

    def randomIndex(self) -> int:
        return self.randomIndex_field
    

    # throws Exception
    def chooseRandom(self, layers: BasicArrayList, visibility: int) -> bool:
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        from org.allbinary.util.BasicArrayList import BasicArrayList
        count: int = 0
        self.randomIndex_field = 0
        for index in range(0, layers.size()):
            layer: GDGameLayer = layers.get(index)
            if java_predicate(layer, "isDestroyed") or (visibility != 0 and (visibility > 0) != java_predicate(layer, "isVisible")):
                continue
            count = count + 1 if count != 2147483647 else -2147483648
            if random.random() * float(count) < 1.0:
                self.randomIndex_field = index
        return count > 0
    

    def pressedCenter(self, objects: BasicArrayList, horizontal: bool, fallback: int) -> int:
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        from org.allbinary.util.BasicArrayList import BasicArrayList
        for index in range(0, objects.size()):
            layer: GDGameLayer = objects.get(index)
            if self.pressing(layer):
                return (layer.gdObject.CenterX() if horizontal else layer.gdObject.CenterY())
        return fallback
    

    def startingSelectors(self) -> bool:
        return self.selectorStart >= 0 and self.selectorStart == self.frameIndex_field
    

    def updateSelector(self, layer: GDGameLayer) -> None:
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        from org.allbinary.graphics.GPoint import GPoint
        if self.selectorStart < 0:
            self.selectorStart = self.frameIndex_field
        layer.selector.chosen = 0
        for index in range(0, self.clickEnds.size()):
            point: GPoint = self.clickEnds.get(index)
            if self.inside(layer, self.clickStarts.get(index)) and self.inside(layer, point):
                layer.selector.click(point.getX() - layer.getXP(), point.getY() - layer.getYP())
    

    def pressingAny(self, objects: BasicArrayList) -> bool:
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        from org.allbinary.util.BasicArrayList import BasicArrayList
        for i in range(0, objects.size()):
            if self.pressing(objects.get(i)):
                return True
        return False
    

    def hasPointerInput(self) -> bool:
        return not (java_predicate(self.pressedPoints, "isEmpty")) or not (java_predicate(self.clickEnds, "isEmpty"))
    

    # throws Exception
    def updateSwitch(self, layer: GDGameLayer, initial: bool) -> None:
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        value: bool = self.switches.getOrDefault(layer, initial)
        self.previousSwitches.put(layer, value)
        if not (self.switches.containsKey(layer)):
            self.setSwitch(layer, value)
        if self.clicked(layer):
            self.setSwitch(layer, not (value))
    

    # throws Exception
    def setSwitch(self, layer: GDGameLayer, checked: bool) -> None:
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        self.switches.put(layer, checked)
        if layer.gdObject.setAnimation(layer.gdObject.getAnimationFromIndex((1 if checked else 0))):
            layer.resetAnimation()
    

    def checked(self, layer: GDGameLayer) -> bool:
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        return self.switches.getOrDefault(layer, False)
    

    def justSwitched(self, layer: GDGameLayer, value: bool) -> bool:
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        return self.checked(layer) == value and self.previousSwitches.getOrDefault(layer, False) != value
    

    def registerTouchStick(self, player: int, identifier: str, layers: BasicArrayList) -> None:
        from org.allbinary.util.BasicArrayList import BasicArrayList
        self.touchSticks.put(str(player) + ":" + (identifier if identifier is not None else "null"), layers)
    

    def touchStick(self, player: int, identifier: str, angle: bool) -> float:
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        from org.allbinary.util.BasicArrayList import BasicArrayList
        layers: BasicArrayList = self.touchSticks.get(str(player) + ":" + (identifier if identifier is not None else "null"))
        if layers is None or layers.size() == 0:
            return 0.0
        for index in range(0, layers.size()):
            layer: GDGameLayer = layers.get(index)
            if self.stickPosition(layer) is not self.idlePoint:
                return self.joystick(layer, angle)
        return (self.joystick(layers.get(0), True) if angle else 0)
    

    def stickPosition(self, layer: GDGameLayer) -> GPoint:
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        from org.allbinary.graphics.GPoint import GPoint
        for id in self.pressedPoints.keySet():
            if self.inside(layer, self.pressedPoints.get(id)) and self.touchPoints.containsKey(id):
                return self.touchPoints.get(id)
        return self.idlePoint
    

    def joystick(self, layer: GDGameLayer, angle: bool) -> float:
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        from org.allbinary.graphics.GPoint import GPoint
        point: GPoint = self.stickPosition(layer)
        if point is self.idlePoint:
            return (self.stickAngles.getOrDefault(layer, 0.0) if angle else 0)
        x: float = point.getX() - layer.gdObject.CenterX()
        y: float = point.getY() - layer.gdObject.CenterY()
        radius: float = java_fmax(1, float(min(layer.gdObject.width, layer.gdObject.height)) * 0.5)
        if x != 0.0 or y != 0.0:
            self.stickAngles.put(layer, math.degrees(math.atan2(y, x)))
        return (self.stickAngles.getOrDefault(layer, 0.0) if angle else min(1, java_fdiv(math.hypot(x, y), radius)))
    

    # throws Exception
    def activateJoystick(self, layer: GDGameLayer, pad: GDExtensionObjectList) -> None:
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        if not (self.joystickPads.containsKey(layer)):
            self.joystickPads.put(layer, pad.create(self, layer.getXP(), layer.getYP(), layer.gdObject.gdLayerName))
        handle: GDGameLayer = self.joystickPads.get(layer)
        radians: float = math.radians(self.joystick(layer, True))
        distance: float = self.joystick(layer, False) * float(min(layer.gdObject.width, layer.gdObject.height)) * 0.5
        x: int = layer.gdObject.CenterX() - java_idiv(handle.gdObject.width, 2) + (_jw if (_jw := java_round(distance * math.cos(radians))) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        y: int = layer.gdObject.CenterY() - java_idiv(handle.gdObject.height, 2) + (_jw if (_jw := java_round(distance * math.sin(radians))) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        handle.setPosition(x, y, layer.getZP() + 1)
        handle.updateGDObject(0)
    

    def pressingX(self, layer: GDGameLayer) -> int:
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        from org.allbinary.graphics.GPoint import GPoint
        for id in self.pressedPoints.keySet():
            if self.inside(layer, self.pressedPoints.get(id)) and self.touchPoints.containsKey(id):
                point: GPoint = self.touchPoints.get(id)
                return layer.sliderCoordinate(point.getX(), point.getY(), True)
        return layer.getXP()
    

    def pressedOutside(self, layer: GDGameLayer) -> bool:
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        for id in self.pressedPoints.keySet():
            if self.inside(layer, self.pressedPoints.get(id)) and self.touchPoints.containsKey(id) and not (self.inside(layer, self.touchPoints.get(id))):
                return True
        return False
    

    def pressing(self, layer: GDGameLayer) -> bool:
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        for id in self.pressedPoints.keySet():
            if self.inside(layer, self.pressedPoints.get(id)) and self.inside(layer, self.touchPoints.get(id)):
                return True
        return False
    

    def overPointer(self, layer: GDGameLayer, x: int, y: int) -> bool:
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        from org.allbinary.graphics.GPoint import GPoint
        for point in self.clickEnds:
            if self.inside(layer, point):
                return True
        if not (java_predicate(self.clickEnds, "isEmpty")):
            return False
        return self.hovered(layer, x, y)
    

    def hovered(self, layer: GDGameLayer, x: int, y: int) -> bool:
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        from org.allbinary.graphics.GPoint import GPoint
        from org.allbinary.math.RectangleCollisionUtil import RectangleCollisionUtil
        if not (self.layerVisible(layer.gdObject.gdLayerName)):
            return False
        for point in self.touchPoints.values():
            if self.inside(layer, point):
                return True
        if java_predicate(layer, "hasPathOrigin"):
            return layer.pathContains(x, y)
        return RectangleCollisionUtil.getInstance().isInside(layer.getXP(), layer.hitTop(), layer.getX2(), layer.hitBottom(), x, y)
    

    # throws Exception
    def clickedIndex(self, layers: BasicArrayList) -> int:
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        from org.allbinary.util.BasicArrayList import BasicArrayList
        for i in range(0, layers.size()):
            layer: GDGameLayer = layers.get(i)
            if not (java_predicate(layer, "isDestroyed")) and self.clicked(layer):
                return i
        return -1
    

    def updateInputFocus(self, layer: GDGameLayer) -> None:
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        if not (java_predicate(self.clickEnds, "isEmpty")):
            last: int = (_jw if (_jw := self.clickEnds.size() - 1) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            focused: bool = java_predicate(layer, "isVisible") and layer.sceneLayerVisible and self.inside(layer, self.clickStarts.get(last)) and self.inside(layer, self.clickEnds.get(last))
            layer.getDimensionalBehavior().getAnimationBehavior().setFocus(focused)
    

    @staticmethod
    def insideChoice(layer: GDGameLayer, point: GPoint, bounds: list[int], start: int) -> bool:
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        from org.allbinary.graphics.GPoint import GPoint
        x: int = (point.getX() - layer.getXP()) * bounds[0]
        y: int = (point.getY() - layer.getYP()) * bounds[1]
        width: int = layer.gdObject.width
        height: int = layer.gdObject.height
        return x >= (_jw if (_jw := bounds[start] * width) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000) and x < (_jw if (_jw := (bounds[start] + bounds[start + 2]) * width) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000) and y >= (_jw if (_jw := bounds[start + 1] * height) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000) and y < (_jw if (_jw := (bounds[start + 1] + bounds[start + 3]) * height) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
    

    def dialogCoordinate(self, layer: GDGameLayer, horizontal: bool) -> int:
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        from org.allbinary.graphics.GPoint import GPoint
        if java_predicate(self.clickEnds, "isEmpty"):
            return -1
        index: int = (_jw if (_jw := self.clickEnds.size() - 1) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        start: GPoint = self.clickStarts.get(index)
        if start.getX() < layer.getXP() or start.getX() >= layer.getX2() or start.getY() < layer.getYP() or start.getY() >= layer.getY2():
            return -1
        end: GPoint = self.clickEnds.get(index)
        return (end.getX() - layer.getXP() if horizontal else end.getY() - layer.getYP())
    

    def titleHit(self, layer: GDGameLayer, bounds: list[int]) -> int:
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        if not (self.layerVisible(layer.gdObject.gdLayerName)):
            return -1
        for i in range(0, self.clickEnds.size()):
            start = 2
            while (_jw if (_jw := start + 3) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000) < len(bounds):
                if GDInstructionState.insideChoice(layer, self.clickStarts.get(i), bounds, start) and GDInstructionState.insideChoice(layer, self.clickEnds.get(i), bounds, start):
                    return java_idiv(((_jw if (_jw := start - 2) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)), 4)
                start += 4
        return -1
    

    def choiceClicked(self, layer: GDGameLayer, bounds: list[int]) -> bool:
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        if not (self.layerVisible(layer.gdObject.gdLayerName)):
            return False
        for i in range(0, self.clickEnds.size()):
            start = 2
            while (_jw if (_jw := start + 3) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000) < len(bounds):
                if GDInstructionState.insideChoice(layer, self.clickStarts.get(i), bounds, start) and GDInstructionState.insideChoice(layer, self.clickEnds.get(i), bounds, start):
                    return True
                start += 4
        return False
    

    def hasDialogueClick(self) -> bool:
        return not (java_predicate(self.clickEnds, "isEmpty"))
    

    def clicked(self, layer: GDGameLayer) -> bool:
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        for i in range(0, self.clickEnds.size()):
            if self.inside(layer, self.clickStarts.get(i)) and self.inside(layer, self.clickEnds.get(i)):
                self.clickedObject = layer.gdObject.name
                return True
        return False
    

    def groupCoordinate(self, layer: GDGameLayer, pixel: int, horizontal: bool) -> int:
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        from org.allbinary.game.layout.GDUtil import GDUtil
        name: str = layer.gdObject.gdLayerName
        if not (self.groupCamera) or not (self.followedViews.containsKey(name)):
            return pixel
        util: GDUtil = GDUtil.getInstance()
        center: int = java_divide(((util.SceneWindowWidth() if horizontal else util.SceneWindowHeight())), 2)
        return (_jw if (_jw := self.projectedOrigin(name, horizontal) + center + (_jw if (_jw := java_round(java_fdiv(float(((_jw if (_jw := pixel - center) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))), self.cameraZoom(name)))) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
    

    # throws Exception
    def overNamedObjects(self, scene: GDSceneGlobals, game: GDGlobals, name: str, point: GPoint) -> bool:
        from java.util.ArrayList import ArrayList
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        from org.allbinary.game.layer.GDViewControl import GDViewControl
        from org.allbinary.graphics.GPoint import GPoint
        members: ArrayList[GDGameLayer] = ArrayList()
        self.variables.collect(scene, name, members)
        if java_predicate(members, "isEmpty"):
            self.variables.collect(game, name, members)
        for item in members:
            if java_predicate(item, "isDestroyed") or not (java_predicate(item, "isVisible")) or not (self.layerVisible(item.gdObject.gdLayerName)):
                continue
            x: int = self.groupCoordinate(item, point.getX(), True)
            y: int = self.groupCoordinate(item, point.getY(), False)
            if item.viewControl is not GDViewControl.EMPTY:
                if item.viewControl.contains(x - item.getXP(), y - item.getYP()):
                    return True
            elif x >= item.getXP() and x < item.getX2() and y >= item.getYP() and y < item.getY2():
                return True
        return False
    

    def usesGroupCamera(self, layer: str) -> bool:
        return self.groupCamera and self.followedViews.containsKey(layer)
    

    def dragCancelled(self, layer: GDGameLayer) -> bool:
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        return self.cancelledDrags.contains(layer)
    

    # throws Exception
    def cancelDrag(self, layer: GDGameLayer, duration: long, easing: str) -> None:
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        origin: DragOrigin = self.dragOrigins.get(layer)
        if origin is None or origin.anyType is not layer.gdObject or java_predicate(layer, "isDestroyed") or self.dragging(layer, origin.behavior) or self.dragReturns.containsKey(layer):
            return
        self.tweens.startPosition(layer, GDInstructionState.RETURN_TWEEN, float(origin.x), float(origin.y), easing, self.sceneTime(), max(0, duration), False)
        self.enableBehavior(layer, origin.behavior, False)
        self.dragReturns.put(layer, origin)
        self.dragOrigins.remove(layer)
    

    # throws Exception
    def finishDragReturns(self) -> None:
        from java.util.Iterator import Iterator
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        if java_predicate(self.dragReturns, "isEmpty"):
            return
        layers: Iterator[GDGameLayer] = self.dragReturns.keySet().iterator()
        while java_predicate(layers, "hasNext"):
            layer: GDGameLayer = layers.next()
            origin: DragOrigin = self.dragReturns.get(layer)
            if java_predicate(layer, "isDestroyed") or layer.gdObject is not origin.anyType:
                layers.remove()
            elif self.tweens.finished(layer, GDInstructionState.RETURN_TWEEN):
                self.enableBehavior(layer, origin.behavior, True)
                self.cancelledDrags.add(layer)
                layers.remove()
    

    def dragging(self, layer: GDGameLayer, behavior: str) -> bool:
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        for drag in self.drags.values():
            if drag.layer is layer and java_equals(behavior, drag.behavior):
                return True
        return False
    

    def dropped(self, layer: GDGameLayer) -> bool:
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        return self.dropped_field.contains(layer)
    

    # throws Exception
    def beginDrag(self, id: int, candidates: BasicArrayList, behavior: str, originX: float, originY: float) -> None:
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        from org.allbinary.graphics.GPoint import GPoint
        from org.allbinary.util.BasicArrayList import BasicArrayList
        if not (self.pressedPoints.containsKey(id)):
            return
        point: GPoint = self.pressedPoints.get(id)
        selected: int = self.pickAt(candidates, point.getX() + (_jw if (_jw := java_round(originX)) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), point.getY() + (_jw if (_jw := java_round(originY)) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
        if selected < 0:
            return
        layer: GDGameLayer = candidates.get(selected)
        if not (self.enabled(layer, behavior)) or not (java_predicate(layer, "isVisible")):
            return
        if self.drags.containsKey(id) and self.drags.get(id).layer.getZP() > layer.getZP():
            return
        for active in self.drags.values():
            if active.layer is layer:
                return
        self.dragOrigins.put(layer, GDInstructionState.DragOrigin(layer, behavior))
        self.drags.put(id, GDInstructionState.Drag(layer, behavior, self.groupCoordinate(layer, point.getX(), True), self.groupCoordinate(layer, point.getY(), False)))
    

    # throws Exception
    def startTouch(self, id: int, point: GPoint) -> None:
        from org.allbinary.game.layout.GDPointer import GDPointer
        from org.allbinary.graphics.GPoint import GPoint
        self.relativePointer.pressed(id, point)
        self.drags.remove(id)
        self.pressedButton = GDPointer.getInstance().latestButton()
        if self.pressedButton == 1:
            self.controlInput(id, point, True, False)
        self.pressNumber_field = self.pressNumber_field + 1 if self.pressNumber_field != 9223372036854775807 else -9223372036854775808
        self.touchStarted = True
        if self.pressedButton == 1:
            self.swipe.begin(id, point, self.sceneMillis)
            self.objectSwipe.begin(id, point, self.sceneMillis)
        self.touchStarts.add(id)
        self.pressedPoints.put(id, point)
        self.touchPoints.put(id, point)
    

    # throws Exception
    def moveTouch(self, id: int, point: GPoint, ended: bool) -> None:
        from org.allbinary.graphics.GPoint import GPoint
        self.controlInput(id, point, False, ended)
        self.swipe.move(id, point, ended, self.sceneMillis, self.frameIndex_field)
        self.objectSwipe.move(id, point, ended, self.sceneMillis, self.frameIndex_field)
        if self.drags.containsKey(id):
            drag: Drag = self.drags.get(id)
            if not (java_predicate(drag.layer, "isDestroyed")) and self.enabled(drag.layer, drag.behavior):
                previous: GPoint = self.touchPoints.getOrDefault(id, point)
                if not (ended) or previous.getX() != point.getX() or previous.getY() != point.getY():
                    drag.layer.setPosition((_jw if (_jw := self.groupCoordinate(drag.layer, point.getX(), True) - drag.offsetX) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (_jw if (_jw := self.groupCoordinate(drag.layer, point.getY(), False) - drag.offsetY) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), drag.layer.getZP())
                    drag.layer.updateGDObject(0)
                if ended:
                    self.dropped_field.add(drag.layer)
            else:
                self.drags.remove(id)
            if ended:
                self.drags.remove(id)
        self.relativePointer.moved(id, point, ended)
        if ended:
            self.touchEnds.add(id)
            if self.pressedPoints.containsKey(id):
                self.clickStarts.add(self.pressedPoints.remove(id))
                self.clickEnds.add(point)
            self.touchPoints.remove(id)
        elif self.touchPoints.containsKey(id):
            self.touchPoints.put(id, point)
    

    # throws Exception
    def updateButton(self, layer: GDGameLayer, type_: str, asset: str, idle: str, focused: str, pressed: str, easeIn: str, easeOut: str, fadeIn: long, fadeOut: long, thickness: int, outline: str, x: int, y: int) -> None:
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        from org.allbinary.game.layer.GDRichText import GDRichText
        from org.allbinary.game.layer.GDButtonEffect import GDButtonEffect
        from org.allbinary.game.layer.GDBitmapText import GDBitmapText
        if not (layer.sceneLayerVisible) or java_predicate(layer, "isDestroyed"):
            return
        if layer.bitmapText is not GDBitmapText.EMPTY and layer.bitmapText.width() > 0 and layer.bitmapText.height() > 0 and (layer.gdObject.width != layer.bitmapText.width() or layer.gdObject.height != layer.bitmapText.height() or layer.getWidth() != layer.bitmapText.width() or layer.getHeight() != layer.bitmapText.height()):
            layer.setTextGeometry(layer.bitmapText.width(), layer.bitmapText.height())
        down: bool = self.pressing(layer)
        over: bool = not (self.pressedOutside(layer)) and self.hovered(layer, x, y)
        active: bool = down or over
        if layer.bitmapText is not GDBitmapText.EMPTY:
            effect: str = (pressed if down else (focused if over else idle))
            if type_.endswith("ButtonObjectEffects"):
                layer.bitmapText.buttonOutline((0 if java_predicate(effect, "isEmpty") else thickness), outline)
            elif type_.endswith("ButtonColorTintTween") and not (java_predicate(effect, "isEmpty")):
                layer.bitmapText.setTint(GDRichText.rgb(effect))
            return
        if layer.buttonEffect is GDButtonEffect.EMPTY:
            layer.buttonEffect = GDButtonEffect(type_, asset, thickness, outline)
        layer.buttonEffect.update(layer, ("Pressed" if down else ("Focused" if over else "Idle")), (pressed if down else (focused if over else idle)), self.sceneTime(), (easeIn if active else easeOut), (fadeIn if active else fadeOut))
    

    def spawner(self, layer: GDGameLayer) -> GDObjectSpawner:
        from org.allbinary.game.canvas.GDObjectSpawner import GDObjectSpawner
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        if not (self.spawners.containsKey(layer)):
            self.spawners.put(layer, GDObjectSpawner())
        return self.spawners.get(layer)
    

    # throws Exception
    def stepLinkedPaths(self, layers: BasicArrayList, behavior: str, elapsed: long, acceleration: float, maximum: float, rotate: bool, rotationSpeed: float, offset: float) -> None:
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        from org.allbinary.util.BasicArrayList import BasicArrayList
        i = 0
        while i < layers.size():
            actor: GDGameLayer = layers.get(i)
            if java_predicate(actor, "isDestroyed"):
                self.linkMotion.remove(actor)
            elif self.linkMotion.containsKey(actor) and self.enabled(actor, behavior):
                self.linkMotion.get(actor).step(actor, self.layerDelta(actor.gdObject.gdLayerName, elapsed), acceleration, maximum, rotate, rotationSpeed, offset)
            i += 1
    

    # throws Exception
    def stepTurrets(self, layers: BasicArrayList, name: str, elapsed: long) -> None:
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        from org.allbinary.util.BasicArrayList import BasicArrayList
        for i in range(0, layers.size()):
            layer: GDGameLayer = layers.get(i)
            if not (java_predicate(layer, "isDestroyed")) and self.enabled(layer, name):
                layer.gdObject.turret(name).step(layer, self.layerDelta(layer.gdObject.gdLayerName, elapsed))
    

    # throws Exception
    def updateAbilities(self, layer: GDGameLayer) -> None:
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        from org.allbinary.graphics.GPoint import GPoint
        layer.abilities.begin(self.sceneTime())
        if java_predicate(layer, "isDestroyed") or not (layer.sceneLayerVisible) or not (java_predicate(layer, "isVisible")):
            return
        if layer.abilities.keys():
            for index in range(0, layer.abilities.count()):
                key: str = layer.abilities.key(index)
                if not (java_predicate(key, "isEmpty")):
                    layer.abilities.input(index, self.held(key), self.justPressed(key))
        for index in range(0, self.clickStarts.size()):
            down: GPoint = self.clickStarts.get(index)
            up: GPoint = self.clickEnds.get(index)
            layer.abilities.click(down.getX() - layer.getXP(), down.getY() - layer.getYP(), up.getX() - layer.getXP(), up.getY() - layer.getYP())
    

    # throws Exception
    def updateScroll(self, layer: GDGameLayer) -> None:
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        from org.allbinary.graphics.GPoint import GPoint
        if not (layer.sceneLayerVisible) or java_predicate(layer, "isDestroyed"):
            layer.scrollView.end()
            return
        x: int = layer.getXP()
        y: int = layer.getYP()
        for id in self.pressedPoints.keySet():
            start: GPoint = self.pressedPoints.get(id)
            if self.touchPoints.containsKey(id):
                layer.scrollView.drag(id, start.getX() - x, start.getY() - y, self.touchPoints.get(id).getY() - y, False)
        for i in range(0, self.clickStarts.size()):
            start: GPoint = self.clickStarts.get(i)
            layer.scrollView.drag(0, start.getX() - x, start.getY() - y, self.clickEnds.get(i).getY() - y, True)
        if java_predicate(self.pressedPoints, "isEmpty"):
            layer.scrollView.end()
    

    def pinching(self) -> bool:
        return self.touchPoints.size() == 2
    

    def pinchCenter(self, horizontal: bool, layer: str) -> float:
        from org.allbinary.graphics.GPoint import GPoint
        if not (self.pinching()):
            return 0.0
        sum: float = 0.0
        for point in self.touchPoints.values():
            sum += (point.getX() if horizontal else point.getY())
        return sum / 2.0 + float(((self.cameraLeft(layer) if horizontal else self.cameraTop(layer))))
    

    def startedTouches(self) -> int:
        return self.touchStarts.size()
    

    def hasPointer(self, id: int) -> bool:
        return self.touchPoints.containsKey(id)
    

    def startedId(self, index: int) -> int:
        if index < 0 or index >= self.touchStarts.size():
            return -1
        return self.touchStarts.get(index)
    

    def hasTouchEnded(self) -> bool:
        return not (java_predicate(self.touchEnds, "isEmpty"))
    

    def ended(self, id: int) -> bool:
        return self.touchEnds.contains(id)
    

    def touchCoordinate(self, id: int, horizontal: bool) -> int:
        from org.allbinary.graphics.GPoint import GPoint
        if not (self.touchPoints.containsKey(id)):
            return 0
        point: GPoint = self.touchPoints.get(id)
        return (point.getX() if horizontal else point.getY())
    

    def draggingControl(self, layer: GDGameLayer) -> bool:
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        return self.controlPointers.containsValue(layer)
    

    def hasViewControl(self, layer: GDGameLayer) -> bool:
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        return self.viewControls.contains(layer)
    

    def addViewControl(self, layer: GDGameLayer) -> None:
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        if not (self.viewControls.contains(layer)):
            self.viewControls.add(layer)
    

    # throws Exception
    def controlInput(self, id: int, point: GPoint, press: bool, ended: bool) -> None:
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        from org.allbinary.graphics.GPoint import GPoint
        if press:
            self.controlPointers.remove(id)
            for control in self.viewControls:
                if java_predicate(control, "isVisible") and not (java_predicate(control, "isDestroyed")) and self.layerVisible(control.gdObject.gdLayerName) and control.viewControl.contains(point.getX() - control.getXP(), point.getY() - control.getYP()):
                    self.controlPointers.put(id, control)
                    break
        if self.controlPointers.containsKey(id):
            control: GDGameLayer = self.controlPointers.get(id)
            control.viewControl.input(point.getX() - control.getXP(), press)
            self.sliderValues.put(control, control.viewControl.value())
            if ended:
                self.controlPointers.remove(id)
    

    def addStrokeSurface(self, layer: GDGameLayer, width: int, height: int, background: int, color: int) -> None:
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        from org.allbinary.game.layer.GDStrokeSurface import GDStrokeSurface
        if width <= 0 or height <= 0:
            return
        layer.strokeSurface = GDStrokeSurface(width, height)
        layer.strokeSurface.setColor(color)
        self.strokeBackground = (0xff000000 - 0x100000000) | background
        if not (self.strokeLayers.contains(layer)):
            self.strokeLayers.add(layer)
    

    # throws Exception
    def renderStroke(self, source: GDGameLayer, target: GDGameLayer) -> bool:
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        from org.allbinary.game.layer.GDStrokeSurface import GDStrokeSurface
        if source.strokeSurface.width() == 0 or source is target:
            return False
        copy: GDStrokeSurface = source.strokeSurface.snapshot()
        target.strokeSurface = copy
        target.gdObject.setX(source.getXP() + source.strokeSurface.left())
        target.gdObject.setY(source.getYP() + source.strokeSurface.top())
        target.gdObject.updateSize(copy.width(), copy.height())
        target.updateSize()
        target.updatePosition()
        self.strokeLayers.remove(target)
        self.strokeLayers.add(target)
        return True
    

    def forgetStroke(self, layer: GDGameLayer) -> None:
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        from org.allbinary.game.layer.GDStrokeSurface import GDStrokeSurface
        if layer.strokeSurface is not GDStrokeSurface.EMPTY:
            self.strokeLayers.remove(layer)
    

    # throws Exception
    def strokePixel(self, x: int, y: int) -> int:
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        from org.allbinary.game.layer.GDStrokeSurface import GDStrokeSurface
        color: int = self.strokeBackground
        depth: int = -2147483648
        for i in range((_jw if (_jw := self.strokeLayers.size() - 1) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 0 - 1, -1):
            layer: GDGameLayer = self.strokeLayers.get(i)
            if java_predicate(layer, "isDestroyed") or layer.strokeSurface is GDStrokeSurface.EMPTY:
                self.strokeLayers.remove(i)
                continue
            if not (java_predicate(layer, "isVisible")) or not (self.layerVisible(layer.gdObject.gdLayerName)) or layer.getZP() <= depth:
                continue
            sample: int = layer.strokeSurface.pixel(x - layer.getXP(), y - layer.getYP())
            if ((_jw if (_jw := ((sample) % 0x100000000) >> ((24) & 31)) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)) != 0:
                color = sample
                depth = layer.getZP()
        return color
    

    # throws Exception
    def channel_j3(self, function: str, x: int, y: int) -> int:
        if not (java_predicate(self.strokeLayers, "isEmpty")):
            component: int = (24 if function.endswith("Alpha") else (16 if function.endswith("Red") else (8 if function.endswith("Green") else 0)))
            return ((_jw if (_jw := ((self.strokePixel(x, y)) % 0x100000000) >> ((component) & 31)) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)) & 255
        if self.displayImageUnavailable:
            return 0
        if not (self.sampled) or self.sampledX != x or self.sampledY != y:
            frame: object = None
            try:
                device: object = (lambda jname: getattr(__import__(jname, fromlist=["*"]), jname.rsplit(".", 1)[-1]))("org.microemu.device.DeviceFactory").getMethod("getDevice").invoke(None)
                display: object = type(device).getMethod("getDeviceDisplay").invoke(device)
                frame = type(display).getMethod("getDisplayImage").invoke(display)
            except ImportError as unavailable:
                self.displayImageUnavailable = True
                return 0
            except NoSuchMethodException as unavailable:
                self.displayImageUnavailable = True
                return 0
            image: object = type(frame).getField("image").get(frame)
            data: object = type(image).getMethod("getImageData").invoke(image)
            type_: type = type(data)
            if x < 0 or y < 0 or x >= type_.getField("width").getInt(data) or y >= type_.getField("height").getInt(data):
                return 0
            pixel: int = type_.getMethod("getPixel", Integer.TYPE, Integer.TYPE).invoke(data, x, y)
            palette: object = type_.getField("palette").get(data)
            rgb: object = type(palette).getMethod("getRGB", Integer.TYPE).invoke(palette, pixel)
            alpha: int = type_.getMethod("getAlpha", Integer.TYPE, Integer.TYPE).invoke(data, x, y)
            self.sampledColor = (((((alpha) << ((24) & 31)) + 0x80000000) % 0x100000000 - 0x80000000)) | (type(rgb).getField("red").getInt(rgb) << 16) | (type(rgb).getField("green").getInt(rgb) << 8) | type(rgb).getField("blue").getInt(rgb)
            self.sampledX = x
            self.sampledY = y
            self.sampled = True
        shift: int = (24 if function.endswith("Alpha") else (16 if function.endswith("Red") else (8 if function.endswith("Green") else 0)))
        return ((_jw if (_jw := ((self.sampledColor) % 0x100000000) >> ((shift) & 31)) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)) & 255
    

    def addFieldPath(self, layer: GDGameLayer, width: float, height: float, minimumLength: float) -> None:
        from org.allbinary.game.canvas.GDFieldPath import GDFieldPath
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        self.fieldPaths.put(layer, GDFieldPath(width, height, minimumLength))
    

    def noise2d(self, generator: str, x: float, y: float) -> float:
        frequency: float = self.noiseFrequencies.getOrDefault(generator, 1.0)
        persistence: float = self.noisePersistence.getOrDefault(generator, 0.5)
        lacunarity: float = self.noiseLacunarity.getOrDefault(generator, 2.0)
        octaves: int = self.noiseOctaves.getOrDefault(generator, 1)
        amplitude: float = 1.0
        weights: float = 0.0
        total: float = 0.0
        for i in range(0, octaves):
            total += amplitude * self.noise.value(x * frequency, y * frequency)
            weights += abs(amplitude)
            amplitude *= persistence
            frequency *= lacunarity
        return (0 if weights == 0.0 else (total / weights if weights else java_fdiv(total, weights)))
    

    def setViewRay(self, x: float, y: float, z: float, dx: float, dy: float, dz: float) -> None:
        length: float = math.sqrt(dx * dx + dy * dy + dz * dz)
        if not (length > 0.0) or not (Double.isFinite(length)):
            raise ValueError("Invalid view direction")
        self.rayX = x
        self.rayY = y
        self.rayZ = z
        self.rayDX = (dx / length if length else java_fdiv(dx, length))
        self.rayDY = (dy / length if length else java_fdiv(dy, length))
        self.rayDZ = (dz / length if length else java_fdiv(dz, length))
        self.hasViewRay = True
    

    def listenForOrientation(self, enabled: bool) -> None:
        self.orientationListening = enabled
        if not (enabled):
            self.orientationAvailable = False
            self.orientationFromDevice = False
            self.alpha = 0.0
            self.beta = 0.0
            self.gamma = 0.0
    

    def orientationActive(self) -> bool:
        return self.orientationListening and self.orientationAvailable
    

    def orientationSample(self, heading: float, pitch: float, roll: float) -> None:
        if not (self.orientationListening) or not (Double.isFinite(heading)) or not (Double.isFinite(pitch)) or not (Double.isFinite(roll)):
            return
        self.orientationFromDevice = True
        self.alpha = java_frem(((java_frem(heading, 360.0)) + 360.0), 360.0)
        self.beta = pitch
        self.gamma = roll
        self.orientationAvailable = True
    

    def keyboardOrientation(self, elapsed: long) -> None:
        if not (self.orientationListening) or self.orientationFromDevice:
            return
        spin: int = (_jw if (_jw := ((1 if self.held("E") else 0)) - ((1 if self.held("Q") else 0))) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        roll: int = (_jw if (_jw := ((1 if self.held("Right") else 0)) - ((1 if self.held("Left") else 0))) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        pitch: int = (_jw if (_jw := ((1 if self.held("Down") else 0)) - ((1 if self.held("Up") else 0))) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        if spin != 0 or roll != 0 or pitch != 0:
            self.orientationAvailable = True
        self.alpha = java_frem((self.alpha + 360.0 + float((_jw if (_jw := spin * min(100, elapsed)) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x8000000000000000) & 0xFFFFFFFFFFFFFFFF) - 0x8000000000000000)) * 0.12), 360.0)
        self.beta = float((_jw if (_jw := 20 * pitch) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
        self.gamma = float((_jw if (_jw := 20 * roll) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
    

    def orientationAlpha(self) -> float:
        return self.alpha
    

    def orientationBeta(self) -> float:
        return self.beta
    

    def orientationGamma(self) -> float:
        return self.gamma
    

    def objectTimer(self, layer: GDGameLayer, name: str) -> ObjectTimer:
        from java.util.HashMap import HashMap
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        if not (self.objectTimers.containsKey(layer.gdObject)):
            self.objectTimers.put(layer.gdObject, HashMap())
        clocks: HashMap[str, ObjectTimer] = self.objectTimers.get(layer.gdObject)
        if not (clocks.containsKey(name)):
            clocks.put(name, GDInstructionState.ObjectTimer(self.sceneMillis))
        return clocks.get(name)
    

    def resetObjectTimer(self, layer: GDGameLayer, name: str) -> None:
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        clock: ObjectTimer = self.objectTimer(layer, name)
        clock.start = self.sceneMillis
        if clock.pausedAt >= 0:
            clock.pausedAt = clock.start
    

    def pauseObjectTimer(self, layer: GDGameLayer, name: str, paused: bool) -> None:
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        clock: ObjectTimer = self.objectTimer(layer, name)
        if paused and clock.pausedAt < 0:
            clock.pausedAt = self.sceneMillis
        elif not (paused) and clock.pausedAt >= 0:
            clock.start = (_jw if (_jw := clock.start + self.sceneMillis - clock.pausedAt) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x8000000000000000) & 0xFFFFFFFFFFFFFFFF) - 0x8000000000000000)
            clock.pausedAt = -1
    

    def hasObjectTimer(self, layer: GDGameLayer, name: str) -> bool:
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        return self.objectTimers.containsKey(layer.gdObject) and self.objectTimers.get(layer.gdObject).containsKey(name)
    

    def objectTimerPaused(self, layer: GDGameLayer, name: str) -> bool:
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        return self.hasObjectTimer(layer, name) and self.objectTimers.get(layer.gdObject).get(name).pausedAt >= 0
    

    def objectTimerReached(self, layer: GDGameLayer, name: str, seconds: float) -> bool:
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        if not (self.hasObjectTimer(layer, name)):
            self.resetObjectTimer(layer, name)
            return False
        return self.objectSeconds(layer, name) >= seconds
    

    def readObjectTimer(self, layer: GDGameLayer, name: str) -> float:
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        return (self.objectSeconds(layer, name) if self.hasObjectTimer(layer, name) else 0)
    

    def removeObjectTimer(self, layer: GDGameLayer, name: str) -> None:
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        if self.objectTimers.containsKey(layer.gdObject):
            self.objectTimers.get(layer.gdObject).remove(name)
    

    def objectSeconds(self, layer: GDGameLayer, name: str) -> float:
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        return float(self.objectTimer(layer, name).elapsed(self.sceneMillis)) * 0.001
    

    def sceneTime(self) -> int:
        return self.sceneMillis
    

    def cursorMoving(self, x: int, y: int) -> bool:
        if self.cursorSampleFrame != self.frameIndex_field:
            self.cursorSampleFrame = self.frameIndex_field
            self.movedCursor = self.cursorX != x or self.cursorY != y
            self.cursorX = x
            self.cursorY = y
            if self.movedCursor:
                self.lastCursorMotion = self.sceneMillis
        return self.movedCursor
    

    def cursorStill(self, x: int, y: int, seconds: float) -> bool:
        return not (self.cursorMoving(x, y)) and float((_jw if (_jw := self.sceneMillis - self.lastCursorMotion) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x8000000000000000) & 0xFFFFFFFFFFFFFFFF) - 0x8000000000000000)) >= seconds * 1000.0
    

    # Java overloaded method with the same parameter count: Python keeps the last definition
    def afterSeconds_j2_1(self, seconds: float, action: object) -> None:
        with self._lock:
            return __class__.__dict__["_afterSeconds_j2_1_unlocked"].__get__(self, __class__)(seconds, action)

    def _afterSeconds_j2_1_unlocked(self, seconds: float, action: object) -> None:
        self.deferred.add(GDInstructionState.DeferredCall((_jw if (_jw := self.sceneMillis + max(0, java_round(seconds * 1000.0))) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x8000000000000000) & 0xFFFFFFFFFFFFFFFF) - 0x8000000000000000), action))
    

    # Java overloaded method with the same parameter count: Python keeps the last definition
    def afterSeconds_j2_2(self, seconds: float, action: GDNode) -> None:
        from org.allbinary.game.layout.GDNode import GDNode
        _java_listener_owner = self
        class _JavaListenerN120133(object):
            
            

            def run(self) -> None:
                try:
                    action.process()
                except Exception as failure:
                    raise RuntimeError(failure)
        self.afterSeconds(seconds, _JavaListenerN120133()
            )

    def afterSeconds(self, *args):
        if len(args) == 2 and True and isinstance(args[0], (int, float)) and not isinstance(args[0], bool) and not isinstance(args[1], (str, list, int, float)):
            return __class__.__dict__["afterSeconds_j2_1"].__get__(self, __class__)(*args)
        if len(args) == 2:
            return __class__.__dict__["afterSeconds_j2_2"].__get__(self, __class__)(*args)
        implementation = __class__.__dict__.get("afterSeconds_j" + str(len(args)))
        if implementation is not None: return implementation.__get__(self, __class__)(*args)
        return super().afterSeconds(*args)
    

    def resumeDueCalls(self) -> None:
        from java.util.ArrayList import ArrayList
        ready: ArrayList[DeferredCall] = None
        with java_monitor(self):
            if java_predicate(self.deferred, "isEmpty"):
                return
            ready = ArrayList()
            i = 0
            while i < self.deferred.size():
                if self.deferred.get(i).due <= self.sceneMillis:
                    ready.add(self.deferred.remove(i))
                else:
                    i = i + 1 if i != 2147483647 else -2147483648
        for call in ready:
            call.action.run()
    

    def removeTimer(self, timer: str) -> None:
        self.timerStarts.remove(timer)
        self.pausedTimers.remove(timer)
    

    def timerPaused(self, timer: str) -> bool:
        return self.pausedTimers.containsKey(timer)
    

    def pauseTimer(self, timer: str, paused: bool) -> None:
        if paused:
            self.pausedTimers.putIfAbsent(timer, self.sceneMillis)
        elif self.pausedTimers.containsKey(timer):
            duration: int = self.sceneMillis - self.pausedTimers.remove(timer)
            self.timerStarts.put(timer, self.timerStarts.getOrDefault(timer, 0) + duration)
    

    def resetTimer(self, timer: str) -> None:
        self.pausedTimers.remove(timer)
        self.timerStarts.put(timer, self.sceneMillis)
    

    def repeatEvery(self, timer: str, interval: float) -> bool:
        self.timerStarts.putIfAbsent(timer, self.sceneMillis)
        if self.timerSeconds(timer) < interval:
            return False
        self.resetTimer(timer)
        return True
    

    def timerSeconds(self, timer: str) -> float:
        return (self.pausedTimers.getOrDefault(timer, self.sceneMillis) - self.timerStarts.getOrDefault(timer, 0)) * 0.001
    

    def recordFrame(self, now: long) -> None:
        if not (java_predicate(self.frameTimes, "isEmpty")) and now < self.frameTimes.getLast():
            self.frameTimes.clear()
        duration: int = (0 if java_predicate(self.frameTimes, "isEmpty") else now - self.frameTimes.getFirst())
        if duration > 0:
            self.framesPerSecond = (float(self.frameTimes.size()) * 1000.0 / float(duration) if float(duration) else java_fdiv(float(self.frameTimes.size()) * 1000.0, float(duration)))
        while not (java_predicate(self.frameTimes, "isEmpty")) and self.frameTimes.getFirst() < (_jw if (_jw := now - 1000) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x8000000000000000) & 0xFFFFFFFFFFFFFFFF) - 0x8000000000000000):
            self.frameTimes.removeFirst()
        self.frameTimes.addLast(now)
    

    def frameRate(self) -> float:
        return self.framesPerSecond
    

    # throws Exception
    def showFrameRate(self, labels: BasicArrayList, prefix: str, decimals: int) -> None:
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        from org.allbinary.util.BasicArrayList import BasicArrayList
        factor: float = math.pow(10, max(0, decimals))
        rounded: float = (float(java_round(self.framesPerSecond * factor)) / factor if factor else java_fdiv(float(java_round(self.framesPerSecond * factor)), factor))
        value: str = (str(java_d2l(rounded)) if decimals <= 0 else java_double_str(rounded))
        if decimals > 0 and value.find('.') >= 0:
            while len(value) - value.find('.') - 1 < decimals:
                value = value if value is not None else "null"; value += "0"
        text: str = (prefix if prefix is not None else "null") + (value if value is not None else "null")
        for i in range(0, labels.size()):
            label: GDGameLayer = labels.get(i)
            if not (java_equals(text, label.Text())):
                (getattr(label, "setText_j1_2", label.setText) if type(label).__name__ == "GDGameLayer" else label.setText)(text)
    

    def frameIndex(self) -> int:
        return self.frameIndex_field
    

    def beginFrame_j1(self, elapsed: long) -> int:
        return self.beginFrame(elapsed, 0)
    

    def beginFrame_j2(self, elapsed: long, minimumFPS: int) -> int:
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        self.frameIndex_field = self.frameIndex_field + 1 if self.frameIndex_field != 9223372036854775807 else -9223372036854775808
        self.dialogueDelta = float(max(0, min(elapsed, 100))) / 1000.0
        for control in self.viewControls:
            control.viewControl.beginFrame()
        self.sampled = False
        self.layerDeltas.clear()
        bounded: float = (java_fmin(elapsed, (1000.0 / float(minimumFPS) if float(minimumFPS) else java_fdiv(1000.0, float(minimumFPS)))) if minimumFPS > 0 else elapsed)
        scaled: float = bounded * self.timeScale + self.sceneRemainder
        delta: int = java_d2l(scaled)
        self.sceneRemainder = scaled - float(delta)
        self.sceneMillis = (_jw if (_jw := self.sceneMillis + delta) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x8000000000000000) & 0xFFFFFFFFFFFFFFFF) - 0x8000000000000000)
        self.vibration.advance(elapsed)
        GDInstructionState.orientationSource.update(self, self.orientationListening)
        self.keyboardOrientation(elapsed)
        return delta

    def beginFrame(self, *args):
        implementation = __class__.__dict__.get("beginFrame_j" + str(len(args)))
        if implementation is not None: return implementation.__get__(self, __class__)(*args)
        return super().beginFrame(*args)
    

    def layerDelta(self, layer: str, elapsed: long) -> int:
        if not (self.layerTimeScale.containsKey(layer)):
            return elapsed
        if not (self.layerDeltas.containsKey(layer)):
            scaled: float = elapsed * self.layerTimeScale.get(layer) + self.layerRemainders.getOrDefault(layer, 0.0)
            delta: int = java_d2l(scaled)
            self.layerRemainders.put(layer, scaled - float(delta))
            self.layerDeltas.put(layer, delta)
        return self.layerDeltas.get(layer)
    

    def open(self) -> None:
        from org.allbinary.game.layout.GDPointer import GDPointer
        GDPointer.getInstance().watchButtons()
        self.sceneStarted = not (self.opened)
        self.resumed = self.opened
        self.opened = True
    

    def flash(self, layer: GDGameLayer, behavior: str, kind: str, period: float) -> GDFlash:
        from org.allbinary.game.canvas.GDFlash import GDFlash
        from java.util.HashMap import HashMap
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        if not (self.flashes.containsKey(layer)):
            self.flashes.put(layer, HashMap())
        group: HashMap[str, GDFlash] = self.flashes.get(layer)
        if not (group.containsKey(behavior)):
            group.put(behavior, GDFlash(kind, period))
        return group.get(behavior)
    

    # throws Exception
    def updateFlash(self, layer: GDGameLayer, behavior: str, kind: str, period: float, delta: long) -> None:
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        self.flash(layer, behavior, kind, period).step(layer, self, delta)
    

    # throws Exception
    def childKeys(self, scene: GDSceneGlobals, path: str) -> list[str]:
        return self.variables.childKeys(scene, path)
    

    # throws Exception
    def bindNestedChild(self, scene: GDSceneGlobals, path: str, key: str, keyVariable: str, valueVariable: str) -> bool:
        return self.bindChild(scene, self.variables.get(scene, path), key, keyVariable, valueVariable)
    

    # throws Exception
    def structureKeys(self, structure: object, declared: list[str]) -> list[str]:
        return self.variables.structureKeys(structure, declared)
    

    # throws Exception
    def childCount(self, scene: GDSceneGlobals, name: str) -> int:
        return self.variables.count(scene, name)
    

    # throws Exception
    def bindArrayChild(self, scene: GDSceneGlobals, name: str, index: int, keyVariable: str, valueVariable: str) -> bool:
        children: object = self.variables.get(scene, name)
        key: str = java_str(index)
        if not (self.variables.has(children, key)):
            return False
        if not (java_predicate(keyVariable, "isEmpty")):
            self.variables.set(scene, keyVariable, index)
        if not (java_predicate(valueVariable, "isEmpty")):
            self.variables.set(scene, valueVariable, self.variables.get(children, key))
        return True
    

    # throws Exception
    def bindChild(self, scene: GDSceneGlobals, structure: object, key: str, keyVariable: str, valueVariable: str) -> bool:
        if not (self.variables.has(structure, key)):
            return False
        self.variables.set(scene, keyVariable, key)
        self.variables.set(scene, valueVariable, self.variables.get(structure, key))
        return True
    

    def hasPhysics(self) -> bool:
        return not (java_predicate(self.worlds, "isEmpty"))
    

    def jointConnector(self, marker: GDGameLayer) -> GDJointConnector:
        from org.allbinary.game.canvas.GDJointConnector import GDJointConnector
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        if not (self.jointConnectors.containsKey(marker)):
            self.jointConnectors.put(marker, GDJointConnector())
        return self.jointConnectors.get(marker)
    

    # throws Exception
    def placeExternalLayout(self, scene: GDSceneGlobals, game: GDGlobals, layout: GDNode, x: str, y: str) -> None:
        from org.allbinary.game.layout.GDNode import GDNode
        priorX: int = self.externalX
        priorY: int = self.externalY
        try:
            self.externalX = (_jw if (_jw := java_round(self.readDecimal(scene, game, x))) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            self.externalY = (_jw if (_jw := java_round(self.readDecimal(scene, game, y))) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            layout.process()
        finally:
            self.externalX = priorX
            self.externalY = priorY
    

    def offsetExternalObject(self, anyType: GDObject) -> None:
        from org.allbinary.game.layout.GDObject import GDObject
        anyType.setX(anyType.X() + self.externalX)
        anyType.setY(anyType.Y() + self.externalY)
    

    def physics(self) -> GDPhysicsWorld:
        from org.allbinary.game.canvas.GDPhysicsWorld import GDPhysicsWorld
        if java_predicate(self.worlds, "isEmpty"):
            self.worlds.add(GDPhysicsWorld())
        return self.worlds.get(0)
    

    def physicsCoordinate(self, layer: GDGameLayer, point: GPoint, horizontal: bool) -> float:
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        from org.allbinary.game.layout.GDUtil import GDUtil
        from org.allbinary.graphics.GPoint import GPoint
        pixel: int = (point.getX() if horizontal else point.getY())
        origin: int = (layer.viewOriginX if horizontal else layer.viewOriginY)
        if layer.viewZoom == 1.0:
            return float((_jw if (_jw := origin + pixel) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
        util: GDUtil = GDUtil.getInstance()
        center: float = ((util.SceneWindowWidth() if horizontal else util.SceneWindowHeight())) * 0.5
        return float(origin) + center + java_fdiv((float(pixel) - center), layer.viewZoom)
    

    def physicsPress(self, layer: GDGameLayer) -> int:
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        from org.allbinary.graphics.GPoint import GPoint
        for id in self.touchStarts:
            if not (self.touchPoints.containsKey(id)):
                continue
            start: GPoint = self.pressedPoints.get(id)
            x: int = (_jw if (_jw := java_round(self.physicsCoordinate(layer, start, True))) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            y: int = (_jw if (_jw := java_round(self.physicsCoordinate(layer, start, False))) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            if self.inside(layer, x, y):
                return id
        return GDInstructionState.NO_PHYSICS_POINTER
    

    def physicsHeld(self, id: int) -> bool:
        return self.touchPoints.containsKey(id)
    

    def physicsPointer(self, layer: GDGameLayer, id: int, start: bool, horizontal: bool) -> float:
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        return self.physicsCoordinate(layer, (self.pressedPoints.get(id) if start else self.touchPoints.get(id)), horizontal)
    

    def pointerReleased(self, button: str) -> bool:
        code: int = (3 if ("Right".lower() == str(button).lower()) else (2 if ("Middle".lower() == str(button).lower()) else 1))
        return java_predicate(self, "hasTouchEnded") and self.pressedButton == code
    

    @staticmethod
    def followAxis(current: float, desired: float, rate: float, elapsed: long) -> float:
        speed: float = java_fmax(0, java_fmin(1, rate))
        return desired + (current - desired) * math.pow(1.0 - speed, float(elapsed) * 0.001)
    

    # throws Exception
    def worldImage(self, resource: str) -> list[GDWorldImage]:
        from org.allbinary.game.layer.GDWorldImage import GDWorldImage
        if not (self.worldImages.containsKey(resource)):
            self.worldImages.put(resource, [GDWorldImage(resource)])
        return self.worldImages.get(resource)
    

    # throws Exception
    def spriteEffect(self, layer: GDGameLayer, resource: str, name: str, type_: str, size: float, color: str) -> None:
        from org.allbinary.game.canvas.GDInstruction import GDInstruction
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        from org.allbinary.game.layer.GDWorldImage import GDWorldImage
        base: list[GDWorldImage] = self.worldImage(resource)
        if not ((str(self.effects(layer).getOrDefault(name, "false")).lower() == "true")):
            layer.worldImage = base
            return
        key: str = (resource if resource is not None else "null") + "/" + (type_ if type_ is not None else "null") + "/" + java_double_str(size) + "/" + (color if color is not None else "null")
        if not (self.worldImages.containsKey(key)):
            self.worldImages.put(key, [base[0].filter(type_, ((((java_round(size)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), GDInstruction.tintColor(color))])
        layer.worldImage = self.worldImages.get(key)
    

    def limitFollow(self, layer: str, left: int, top: int, right: int, bottom: int, width: int, height: int) -> None:
        if not (self.followLimits.containsKey(layer)):
            self.followLimits.put(layer, [0] * (7))
        limits: list[int] = self.followLimits.get(layer)
        limits[0] = left
        limits[1] = top
        limits[2] = right
        limits[3] = bottom
        limits[4] = width
        limits[5] = height
        limits[6] = (_jw if (_jw := self.frameIndex_field) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
    

    def projectedOrigin(self, layer: str, horizontal: bool) -> int:
        if not (self.followedViews.containsKey(layer)):
            return 0
        return (self.cameraLeft(layer) if horizontal else self.cameraTop(layer))
    

    # throws Exception
    def follow(self, layers: BasicArrayList, halfWidth: int, halfHeight: int, elapsed: long, horizontal: bool, vertical: bool, offsetX: float, offsetY: float, left: float, right: float, up: float, down: float) -> None:
        from org.allbinary.game.canvas.GDInstruction import GDInstruction
        from org.allbinary.game.canvas.GDInstruction import GDInstruction
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        from org.allbinary.util.BasicArrayList import BasicArrayList
        if layers.size() == 0:
            return
        target: GDGameLayer = layers.get(0)
        name: str = target.gdObject.gdLayerName
        x: float = (target.gdObject.CenterX() + offsetX - halfWidth if horizontal else 0)
        y: float = (target.gdObject.CenterY() + offsetY - halfHeight if vertical else 0)
        if not (self.followedViews.containsKey(name)):
            self.followedViews.put(name, [x, y])
        view: list[float] = self.followedViews.get(name)
        view[0] = GDInstructionState.followAxis(view[0], x, (left if view[0] > x else right), elapsed)
        view[1] = GDInstructionState.followAxis(view[1], y, (up if view[1] > y else down), elapsed)
        if self.followLimits.containsKey(name) and self.followLimits.get(name)[6] == (_jw if (_jw := self.frameIndex_field) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000):
            limits: list[int] = self.followLimits.get(name)
            view[0] = GDInstruction.clamp((_jw if (_jw := java_round(view[0])) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), limits[0], limits[2], limits[4])
            view[1] = GDInstruction.clamp((_jw if (_jw := java_round(view[1])) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), limits[1], limits[3], limits[5])
        self.projectView(name, (_jw if (_jw := java_round(view[0])) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (_jw if (_jw := java_round(view[1])) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
    

    def easeView(self, name: str, left: float, top: float, targetZoom: float, ratio: float) -> None:
        self.groupCamera = True
        if not (self.followedViews.containsKey(name)):
            self.followedViews.put(name, [float(self.cameraLeft(name)), float(self.cameraTop(name))])
        view: list[float] = self.followedViews.get(name)
        view[0] += (left - view[0]) * ratio
        view[1] += (top - view[1]) * ratio
        self.projectView(name, (_jw if (_jw := java_round(view[0])) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (_jw if (_jw := java_round(view[1])) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
        zoom: float = self.cameraZoom(name)
        self.setCameraZoom(name, zoom + (targetZoom - zoom) * ratio)
    

    def centerWorldView(self, name: str, x: int, y: int) -> None:
        if not (self.followedViews.containsKey(name)):
            self.followedViews.put(name, [0.0] * (2))
        view: list[float] = self.followedViews.get(name)
        view[0] = float(x)
        view[1] = float(y)
        self.projectView(name, x, y)
    

    def projectView(self, name: str, originX: int, originY: int) -> None:
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        self.cameraX.put(name, originX)
        self.cameraY.put(name, originY)
        for index in range(0, self.layerManager.getSize()):
            if isinstance(self.layerManager.getLayerAt(index), GDGameLayer):
                item: GDGameLayer = self.layerManager.getLayerAt(index)
                if java_equals(name, item.gdObject.gdLayerName):
                    item.viewOriginX = originX
                    item.viewOriginY = originY
                    if self.dungeonLayers.contains(name):
                        item.viewZoom = self.cameraZoom(name)
    

    def reset(self) -> None:
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        self.frameIndex_field = self.frameIndex_field + 1 if self.frameIndex_field != 9223372036854775807 else -9223372036854775808
        self.touchSticks.clear()
        self.initialDepthChecked = False
        self.initialDepthPending = False
        self.selectorStart = -1
        self.quests.reset()
        self.orbits.clear()
        self.sceneFractions.clear()
        self.attachments.clear()
        self.oscillations.clear()
        self.objectSwipe.enabled = False
        self.objectSwipe.active = False
        self.objectSwipe.endFrame = -1
        self.attracted.clear()
        self.swipe.enabled = False
        self.swipe.active = False
        self.swipe.endFrame = -1
        self.swipe.start = 0
        self.swipe.end = 0
        setattr(self.swipe, "x", (setattr(self.swipe, "lastX", (_jv1 := 0)) or _jv1))
        setattr(self.swipe, "y", (setattr(self.swipe, "lastY", (_jv1 := 0)) or _jv1))
        self.swipe.layer = ""
        self.groupCamera = False
        self.followedViews.clear()
        self.followLimits.clear()
        self.worldImages.clear()
        self.noise.setSeed(0)
        self.noiseFrequencies.clear()
        self.noiseOctaves.clear()
        self.fieldPaths.clear()
        self.strokeLayers.clear()
        self.noisePersistence.clear()
        self.noiseLacunarity.clear()
        self.cameraPitch = 0.0
        self.cameraYaw = 0.0
        self.hasViewRay = False
        self.switches.clear()
        self.previousSwitches.clear()
        self.selectedTool = "None"
        self.shadows.clear()
        self.panelControls.reset()
        self.joystickPads.clear()
        self.stickAngles.clear()
        self.eventForces.reset()
        self.sliderValues.clear()
        self.sliderMaximum.clear()
        self.controlPointers.clear()
        self.viewControls.clear()
        self.sampled = False
        self.disabledBehaviors.clear()
        self.lights.reset()
        self.topDown.reset()
        self.roomCamera.reset()
        self.unitSelection.reset()
        self.sliderNumbers.clear()
        self.paths.clear()
        self.navigation.clear()
        self.spritePoints.clear()
        self.reflections.clear()
        self.releasedGroups.clear()
        self.stacks.clear()
        self.dialogs.clear()
        self.bombCandidates.clear()
        self.flipNames.clear()
        self.flashes.clear()
        self.platforms.reset()
        self.hedgehog.reset()
        self.worlds.clear()
        self.generation = self.generation + 1 if self.generation != 2147483647 else -2147483648
        self.opened = False
        self.resumed = False
        self.touchStarted = False
        self.touchStarts.clear()
        self.touchEnds.clear()
        self.dropped_field.clear()
        self.eventNumbers.clear()
        self.clickStarts.clear()
        self.clickEnds.clear()
        self.clickedObject = ""
        self.timeScale = 1.0
        self.drags.clear()
        self.dragOrigins.clear()
        self.dragReturns.clear()
        self.cancelledDrags.clear()
        self.touchPoints.clear()
        self.relativePointer.reset()
        self.down.clear()
        self.heldEvents.clear()
        self.pressed.clear()
        self.released.clear()
        self.releasedControllers.clear()
        self.controllerPresses.clear()
        self.controllerReleases.clear()
        self.heldButtons.clear()
        self.controllerDown.clear()
        self.sceneStarted = False
        for layer in self.originalColors.keySet():
            setattr(layer.gdObject, "basicColor", self.originalColors.get(layer))
            layer.setBasicColor(layer.gdObject.basicColor)
        self.originalColors.clear()
        self.effects_field.clear()
        self.cameraZooms.clear()
        self.dungeonLayers.clear()
        self.layersVisible.clear()
        self.spawners.clear()
        self.linkMotion.clear()
        self.cameraAngles.clear()
        self.cameraX.clear()
        self.cameraY.clear()
        self.tweens.clear()
        self.layerTimeScale.clear()
        self.layerDeltas.clear()
        self.layerRemainders.clear()
        self.sceneRemainder = 0.0
        self.listenForOrientation(False)
        self.saves.clear()
        self.flock.clear()
        self.titleClicks.clear()
        self.vibration.stop()
        self.sceneMillis = 0
        self.jointConnectors.clear()
        self.cursorSampleFrame = -1
        self.lastCursorMotion = 0
        self.cursorX = 0
        self.cursorY = 0
        self.frameTimes.clear()
        self.framesPerSecond = 0.0
        with java_monitor(self):
            self.deferred.clear()
        self.timerStarts.clear()
        self.pausedTimers.clear()
        self.pressedPoints.clear()
        self.objectTimers.clear()
        self.storage.clear()
        self.fades.clear()
        self.responses.clear()
        self.variables.reset()
    

    def polledLetterMask(self) -> int:
        return self.polledLetters
    

    def lastPressedKey(self) -> str:
        from org.allbinary.game.canvas.ABToGBUtil import ABToGBUtil
        from org.allbinary.game.canvas.ABToGBUtil import ABToGBUtil
        from javax.microedition.lcdui.Canvas import Canvas
        self.polledLetters = (_jw if (_jw := (((((1) << ((26) & 31)) + 0x80000000) % 0x100000000 - 0x80000000)) - 1) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        if not (self.keySeen):
            return ""
        if self.lastPressedCode == Canvas.UP:
            return "Up"
        if self.lastPressedCode == Canvas.DOWN:
            return "Down"
        if self.lastPressedCode == Canvas.LEFT:
            return "Left"
        if self.lastPressedCode == Canvas.RIGHT:
            return "Right"
        if self.lastPressedCode == 32:
            return "Space"
        if ABToGBUtil.getInstance().abCanvas is not None:
            try:
                return ABToGBUtil.getInstance().abCanvas.getKeyName(self.lastPressedCode)
            except Exception as unmapped:
                pass
        return java_str(chr((self.lastPressedCode) & 0xFFFF))
    

    def gamepadButtonState(self, player: int, controller: str, layout: str, button: str, id: int, held: bool) -> None:
        from java.util.HashSet import HashSet
        if held:
            self.gamepadButton(player, controller, layout, button, id)
        elif self.controllerDown.containsKey(player) and self.controllerDown.get(player).remove(id):
            self.releasedControllers.add(player)
            self.heldButtons.get(player).remove(button)
            if not (self.controllerReleases.containsKey(player)):
                self.controllerReleases.put(player, HashSet())
            self.controllerReleases.get(player).add(button)
    

    def gamepadCount(self) -> int:
        return self.controllerNames.size()
    

    def buttonHeld(self, player: int, button: str) -> bool:
        return self.heldButtons.containsKey(player) and ((not (java_predicate(self.heldButtons.get(player), "isEmpty")) if java_predicate(button, "isEmpty") else self.heldButtons.get(player).contains(button)))
    

    def buttonReleased(self, player: int, button: str) -> bool:
        return self.controllerReleases.containsKey(player) and self.controllerReleases.get(player).contains(button)
    

    def stick_j3(self, player: int, name: str, angle: bool) -> float:
        x: float = self.axisValue(player, name, "Horizontal")
        y: float = self.axisValue(player, name, "Vertical")
        return (math.degrees(math.atan2(y, x)) if angle else java_fmin(1, math.sqrt(x * x + y * y)))
    

    def anyGamepadButtonReleased(self, player: int) -> bool:
        return self.releasedControllers.contains(player)
    

    def gamepadJustPressed(self, player: int, button: str) -> bool:
        return self.controllerPresses.containsKey(player) and self.controllerPresses.get(player).contains(button)
    

    def gamepadButton_j5(self, player: int, controller: str, layout: str, button: str, id: int) -> None:
        from java.util.HashSet import HashSet
        self.gamepadButton(player, controller, layout, button)
        self.lastButtonIds.put(player, id)
        if not (self.controllerDown.containsKey(player)):
            self.controllerDown.put(player, HashSet())
        if self.controllerDown.get(player).add(id):
            if not (self.heldButtons.containsKey(player)):
                self.heldButtons.put(player, HashSet())
            self.heldButtons.get(player).add(button)
            if not (self.controllerPresses.containsKey(player)):
                self.controllerPresses.put(player, HashSet())
            self.controllerPresses.get(player).add(button)
    

    def lastButtonId(self, player: int) -> int:
        return self.lastButtonIds.getOrDefault(player, -1)
    

    def gamepadStick(self, player: int, controller: str, right: bool, x: float, y: float) -> None:
        self.controllerNames.put(player, controller)
        if not (self.stickPositions.containsKey(player)):
            self.stickPositions.put(player, [0.0] * (4))
        axes: list[float] = self.stickPositions.get(player)
        index: int = (2 if right else 0)
        axes[index] = java_fmax(-1, java_fmin(1, x))
        axes[index + 1] = java_fmax(-1, java_fmin(1, y))
    

    def axisValue(self, player: int, stick: str, direction: str) -> float:
        if not (self.stickPositions.containsKey(player)):
            return 0.0
        axes: list[float] = self.stickPositions.get(player)
        index: int = (2 if ("right".lower() == str(stick).lower()) else 0)
        if ("horizontal".lower() == str(direction).lower()):
            return axes[index]
        if ("vertical".lower() == str(direction).lower()):
            return axes[index + 1]
        if ("left".lower() == str(direction).lower()):
            return java_fmax(0, -axes[index])
        if ("right".lower() == str(direction).lower()):
            return java_fmax(0, axes[index])
        if ("up".lower() == str(direction).lower()):
            return java_fmax(0, -axes[index + 1])
        if ("down".lower() == str(direction).lower()):
            return java_fmax(0, axes[index + 1])
        return 0.0
    

    def gamepadButton_j4(self, player: int, controller: str, layout: str, button: str) -> None:
        from java.util.HashMap import HashMap
        self.controllerNames.put(player, controller)
        if not (self.controllerButtons.containsKey(player)):
            self.controllerButtons.put(player, HashMap())
        self.controllerButtons.get(player).put(layout, button)

    def gamepadButton(self, *args):
        implementation = __class__.__dict__.get("gamepadButton_j" + str(len(args)))
        if implementation is not None: return implementation.__get__(self, __class__)(*args)
        return super().gamepadButton(*args)
    

    def disconnectGamepad(self, player: int) -> None:
        self.lastButtonIds.remove(player)
        self.controllerDown.remove(player)
        self.controllerPresses.remove(player)
        self.controllerReleases.remove(player)
        self.heldButtons.remove(player)
        self.releasedControllers.remove(player)
        self.stickPositions.remove(player)
        self.controllerNames.remove(player)
        self.controllerButtons.remove(player)
    

    def gamepadType(self, player: int) -> str:
        return self.controllerNames.getOrDefault(player, "")
    

    def lastGamepadButton(self, player: int, layout: str) -> str:
        if not (self.controllerButtons.containsKey(player)):
            return ""
        return self.controllerButtons.get(player).getOrDefault(layout, "")
    

    def updateTextEntries(self, entries: BasicArrayList) -> None:
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        from org.allbinary.util.BasicArrayList import BasicArrayList
        for index in range(0, entries.size()):
            entry: GDGameLayer = entries.get(index)
            if not (entry.textEntryActive):
                entry.textEntryActive = True
                entry.textEntryValue = ""
                continue
            for code in self.pressed:
                if code == 8 and not (java_predicate(entry.textEntryValue, "isEmpty")):
                    entry.textEntryValue = java_substring(entry.textEntryValue, 0, (_jw if (_jw := len(entry.textEntryValue) - 1) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
                elif code >= 32 and code <= 126:
                    entry.textEntryValue = entry.textEntryValue if entry.textEntryValue is not None else "null"; entry.textEntryValue += chr((code) & 0xFFFF)
    

    def key(self, code: int, held: bool) -> None:
        if held:
            if self.down.add(code):
                self.pressed.add(code)
                self.lastPressedCode = code
                self.keySeen = True
        else:
            if self.down.remove(code):
                self.released.add(code)
    

    def justPressed(self, name: str) -> bool:
        return self.hasKey(self.pressed, name)
    

    def held(self, name: str) -> bool:
        return self.hasKey(self.down, name)
    

    def anyKeyPressed(self) -> bool:
        return not (java_predicate(self.down, "isEmpty"))
    

    def anyKeyReleased(self) -> bool:
        return not (java_predicate(self.released, "isEmpty"))
    

    def justReleased(self, name: str) -> bool:
        return self.hasKey(self.released, name)
    

    def pollsPhysicalKey(self, code: int) -> bool:
        return (code == 32 and self.pollsSpace) or (code == 17 and self.pollsControl)
    

    def hasKey(self, keys: HashSet[int], name: str) -> bool:
        from org.allbinary.game.canvas.ABToGBUtil import ABToGBUtil
        from org.allbinary.game.canvas.ABToGBUtil import ABToGBUtil
        from java.util.HashSet import HashSet
        from javax.microedition.lcdui.Canvas import Canvas
        if len(name) == 1:
            letter: str = name[0].upper()
            if letter >= 'A' and letter <= 'Z':
                self.polledLetters |= ((((1) << (((ord(letter) - ord('A'))) & 31)) + 0x80000000) % 0x100000000 - 0x80000000)
        if ("Add".lower() == str(name).lower()):
            return keys.contains(107) or keys.contains(43)
        if ("Subtract".lower() == str(name).lower()):
            return keys.contains(109) or keys.contains(45)
        if ("LShift".lower() == str(name).lower()) or ("RShift".lower() == str(name).lower()):
            return keys.contains(16)
        if ("LControl".lower() == str(name).lower()):
            self.pollsControl = True
            return keys.contains(17)
        if ("Back".lower() == str(name).lower()) or ("Backspace".lower() == str(name).lower()):
            return keys.contains(8)
        if len(name) == 4 and name.startswith("Num") and name[3].isdigit():
            return keys.contains(ord(name[3]))
        if len(name) == 7 and name.startswith("Numpad") and name[6].isdigit():
            return keys.contains(ord(name[6]))
        if ("Escape".lower() == str(name).lower()):
            return keys.contains(27)
        if ("Delete".lower() == str(name).lower()):
            return keys.contains(127)
        if ("Space".lower() == str(name).lower()):
            self.pollsSpace = True
            return keys.contains(32)
        if ("Up".lower() == str(name).lower()):
            return keys.contains(Canvas.UP)
        if ("Down".lower() == str(name).lower()):
            return keys.contains(Canvas.DOWN)
        if ("Left".lower() == str(name).lower()):
            return keys.contains(Canvas.LEFT)
        if ("Right".lower() == str(name).lower()):
            return keys.contains(Canvas.RIGHT)
        if ("Return".lower() == str(name).lower()) or ("NumpadReturn".lower() == str(name).lower()) or ("Fire".lower() == str(name).lower()):
            return keys.contains(Canvas.KEY_NUM0)
        for code in keys:
            if len(name) == 1 and chr((int(code)) & 0xFFFF).lower() == name[0].lower():
                return True
            if len(name) == 1 and code >= 32 and code <= 126:
                continue
            try:
                if ABToGBUtil.getInstance().abCanvas is not None and (name.lower() == str(ABToGBUtil.getInstance().abCanvas.getKeyName(code)).lower()):
                    return True
            except Exception as unmapped:
                pass
        return False
    

    # throws Exception
    def beginLinkedPress(self, scene: GDSceneGlobals, sourceName: str, targetName: str, pointerId: int, slots: list[GDGameLayer], sourceSlot: int, targetSlot: int) -> bool:
        from java.util.ArrayList import ArrayList
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        if not (self.pressedPoints.containsKey(pointerId)) or not (self.touchPoints.containsKey(pointerId)):
            return False
        sources: ArrayList[GDGameLayer] = ArrayList()
        self.variables.collect(scene, sourceName, sources)
        targets: ArrayList[GDGameLayer] = ArrayList()
        self.variables.collect(scene, targetName, targets)
        for index in range((_jw if (_jw := sources.size() - 1) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 0 - 1, -1):
            source: GDGameLayer = sources.get(index)
            if java_predicate(source, "isDestroyed") or not (java_predicate(source, "isVisible")) or not (source.sceneLayerVisible) or not (self.inside(source, self.pressedPoints.get(pointerId))) or not (self.inside(source, self.touchPoints.get(pointerId))):
                continue
            for target in targets:
                if java_predicate(target, "isDestroyed") or not (source.linkedGDGameLayerList.contains(target) or target.linkedGDGameLayerList.contains(source)):
                    continue
                self.linkedPresses.push(GDInstructionState.LinkedPress(slots, sourceSlot, targetSlot, self.releasedGroups))
                self.releasedGroups.put(sourceName, source)
                self.releasedGroups.put(targetName, target)
                slots[sourceSlot] = source
                slots[targetSlot] = target
                return True
            return False
        return False
    

    def endLinkedPress(self) -> None:
        saved: LinkedPress = self.linkedPresses.pop()
        saved.slots[saved.sourceSlot] = saved.previousSource
        saved.slots[saved.targetSlot] = saved.previousTarget
        self.releasedGroups.clear()
        self.releasedGroups.putAll(saved.previousPicks)
    

    # throws Exception
    def pickPressedGroup(self, scene: GDSceneGlobals, game: GDGlobals, group: str, button: str) -> bool:
        from org.allbinary.graphics.GPoint import GPoint
        if not (self.pointerDown(button)):
            return False
        for start in self.pressedPoints.values():
            if self.pickGroupAt(scene, game, group, start.getX(), start.getY()):
                return True
        return False
    

    # throws Exception
    def pickGroupAt(self, scene: GDSceneGlobals, game: GDGlobals, group: str, x: int, y: int) -> bool:
        from java.util.ArrayList import ArrayList
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        from org.allbinary.math.RectangleCollisionUtil import RectangleCollisionUtil
        objects: ArrayList[GDGameLayer] = ArrayList()
        self.variables.collect(scene, group, objects)
        if java_predicate(objects, "isEmpty"):
            self.variables.collect(game, group, objects)
        rectangles: RectangleCollisionUtil = RectangleCollisionUtil.getInstance()
        for index in range((_jw if (_jw := objects.size() - 1) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 0 - 1, -1):
            anyType: GDGameLayer = objects.get(index)
            if not (java_predicate(anyType, "isDestroyed")) and self.layerVisible(anyType.gdObject.gdLayerName) and rectangles.isInside(anyType.getXP(), anyType.getYP(), anyType.getX2(), anyType.getY2(), self.groupCoordinate(anyType, x, True), self.groupCoordinate(anyType, y, False)) and (not (self.releasedGroups.containsKey(group)) or self.releasedGroups.get(group).getZP() < anyType.getZP()):
                self.releasedGroups.put(group, anyType)
        return self.releasedGroups.containsKey(group)
    

    def groupPick(self, group: str) -> GDGameLayer:
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        return self.releasedGroups.get(group)
    

    def endGroupPick(self, group: str) -> None:
        self.releasedGroups.remove(group)
    

    # throws Exception
    def deleteGroupPick(self, group: str) -> bool:
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        if not (self.releasedGroups.containsKey(group)):
            return False
        picked: GDGameLayer = self.releasedGroups.get(group)
        if not (java_predicate(picked, "isDestroyed")):
            picked.setDestroyed(True)
        return True
    

    # throws Exception
    def pickAt(self, layers: BasicArrayList, x: int, y: int) -> int:
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        from org.allbinary.math.RectangleCollisionUtil import RectangleCollisionUtil
        from org.allbinary.util.BasicArrayList import BasicArrayList
        rectangles: RectangleCollisionUtil = RectangleCollisionUtil.getInstance()
        selected: int = -1
        top: int = -2147483648
        for i in range((_jw if (_jw := layers.size() - 1) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 0 - 1, -1):
            layer: GDGameLayer = layers.get(i)
            if self.layerVisible(layer.gdObject.gdLayerName) and (selected < 0 or layer.getZP() > top) and not (java_predicate(layer, "isDestroyed")) and rectangles.isInside(layer.getXP(), layer.hitTop(), layer.getX2(), layer.hitBottom(), self.groupCoordinate(layer, x, True), self.groupCoordinate(layer, y, False)):
                selected = i
                top = layer.getZP()
        return selected
    

    # throws Exception
    def selectedLayers(self, scene: GDSceneGlobals, name: str, node: int) -> list[GDGameLayer]:
        from java.util.ArrayList import ArrayList
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        layers: ArrayList[GDGameLayer] = ArrayList()
        self.variables.collect(scene, name, layers)
        self.picks(node).restrict(layers)
        return layers.toArray([None] * (0))
    

    def picks(self, node: int) -> GDInstanceSelection:
        from org.allbinary.game.canvas.GDInstanceSelection import GDInstanceSelection
        if not (self.instancePicks.containsKey(node)):
            self.instancePicks.put(node, GDInstanceSelection())
        return self.instancePicks.get(node)
    

    def isPicked(self, node: int, layer: GDGameLayer) -> bool:
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        return self.picks(node).includes(layer)
    

    # throws Exception
    def pickedLayer(self, scene: GDSceneGlobals, name: str, node: int) -> GDGameLayer:
        from java.util.ArrayList import ArrayList
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        candidates: ArrayList[GDGameLayer] = ArrayList()
        self.variables.collect(scene, name, candidates)
        for layer in candidates:
            if self.isPicked(node, layer):
                return layer
        raise RuntimeError("No selected instance of " + (name if name is not None else "null"))
    

    def finishFrame(self) -> None:
        self.cancelledDrags.clear()
        self.relativePointer.finishFrame()
        self.nearestByNode.clear()
        for selection in self.instancePicks.values():
            selection.reset()
        self.touchStarted = False
        self.touchStarts.clear()
        self.touchEnds.clear()
        self.dropped_field.clear()
        self.eventNumbers.clear()
        self.clickStarts.clear()
        self.clickEnds.clear()
        self.clickedObject = ""
        self.resumed = False
        self.pressed.clear()
        self.released.clear()
        self.releasedControllers.clear()
        self.controllerPresses.clear()
        self.controllerReleases.clear()
        self.sceneStarted = False
    

    def setLoopIndex(self, key: str, index: int) -> None:
        self.eventNumbers.put(key, float(index))
    

    def eventNumber(self, key: str) -> int:
        return int(self.eventNumbers.getOrDefault(key, 0.0))
    

    def structureNumber(self, array: str, index: str, key: str) -> int:
        path: str = (array if array is not None else "null") + "[" + str(self.eventNumber(index)) + "]." + (key if key is not None else "null")
        return java_d2i(float(self.structureStrings.getOrDefault(path, "0")))
    

    # throws Exception
    def readText(self, scene: GDSceneGlobals, game: GDGlobals, expression: str) -> str:
        from org.allbinary.game.canvas.GDInstructionOperands import GDInstructionOperands
        return GDInstructionOperands(scene, game).text(expression)
    

    # throws Exception
    def readColor(self, scene: GDSceneGlobals, game: GDGlobals, expression: str) -> int:
        from org.allbinary.game.layer.GDRichText import GDRichText
        return (0xff000000 - 0x100000000) | GDRichText.rgb(self.readText(scene, game, expression))
    

    # throws Exception
    def readNumber(self, scene: GDSceneGlobals, game: GDGlobals, expression: str) -> int:
        return java_d2i(self.readDecimal(scene, game, expression))
    

    # throws Exception
    def readDecimal(self, scene: GDSceneGlobals, game: GDGlobals, expression: str) -> float:
        from org.allbinary.game.canvas.GDInstructionOperands import GDInstructionOperands
        return GDInstructionOperands(scene, game).number(expression)
    

    # throws Exception
    def repeatExtensionCount(self, scene: GDSceneGlobals, game: GDGlobals, expression: GDNode, argument: str) -> int:
        from org.allbinary.game.canvas.GDInstructionOperands import GDInstructionOperands
        from org.allbinary.game.layout.GDNode import GDNode
        operands: GDInstructionOperands = GDInstructionOperands(scene, game)
        args: list[object] = ([None] * (1) if java_predicate(argument, "isEmpty") else ["", operands.number(argument)])
        expression.processExtensionParams(args, [0] * (len(args)), [0] * (len(args)), [0.0] * (len(args)))
        return int((expression.getReturnValue()))
    

    # throws Exception
    def repeatCount(self, scene: GDSceneGlobals, game: GDGlobals, expression: str) -> int:
        from org.allbinary.game.canvas.GDInstructionOperands import GDInstructionOperands
        return int(GDInstructionOperands(scene, game).number(expression))
    

    # throws Exception
    def sineMotion(self, layers: BasicArrayList, behavior: str, x: float, y: float, horizontal: float, vertical: float, speedX: float, speedY: float, phaseX: float, phaseY: float, elapsed: long) -> None:
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        from org.allbinary.util.BasicArrayList import BasicArrayList
        i = 0
        while i < layers.size():
            layer: GDGameLayer = layers.get(i)
            if java_predicate(layer, "isDestroyed") or not (self.enabled(layer, behavior)):
                i += 1; continue
            if not (self.oscillations.containsKey(layer)):
                initial: bool = x == 0.0 and y == 0.0
                self.oscillations.put(layer, [(layer.gdObject.X() if initial else x), (layer.gdObject.Y() if initial else y), phaseX, phaseY])
            location: list[float] = self.oscillations.get(layer)
            left: int = (layer.gdObject.X() if horizontal == 0.0 else (_jw if (_jw := java_round(location[0] + math.cos(math.radians(location[2])) * horizontal)) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
            top: int = (layer.gdObject.Y() if vertical == 0.0 else (_jw if (_jw := java_round(location[1] + math.sin(math.radians(location[3])) * vertical)) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
            layer.setPosition(left, top, layer.getZP())
            layer.updateGDObject(0)
            location[2] = java_frem((location[2] + speedX * float(elapsed) * 0.001), 360.0)
            location[3] = java_frem((location[3] + speedY * float(elapsed) * 0.001), 360.0)
            i += 1
    

    # throws Exception
    def attached(self, child: GDGameLayer, base: GDGameLayer) -> bool:
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        return self.attachments.containsKey(child) and self.attachments.get(child).base == base and not (java_predicate(base, "isDestroyed"))
    

    def stick_j2(self, child: GDGameLayer, base: GDGameLayer) -> None:
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        if child is not base:
            self.attachments.put(child, GDInstructionState.Attachment(child, base))

    def stick(self, *args):
        implementation = __class__.__dict__.get("stick_j" + str(len(args)))
        if implementation is not None: return implementation.__get__(self, __class__)(*args)
        return super().stick(*args)
    

    def unstick(self, child: GDGameLayer) -> None:
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        self.attachments.remove(child)
    

    # throws Exception
    def updateAttachments(self) -> None:
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        if not (java_predicate(self.attachments, "isEmpty")):
            for child in self.attachments.keySet():
                attachment: Attachment = self.attachments.get(child)
                if not (java_predicate(child, "isDestroyed")) and not (java_predicate(attachment.base, "isDestroyed")):
                    attachment.apply(child)
    

    def registerPlacementDepth(self, anyType: GDObject, logicalDepth: int, zeroDefault: bool) -> None:
        from org.allbinary.game.layout.GDObject import GDObject
        layer: str = anyType.gdLayerName
        offset: int = (_jw if (_jw := anyType.zOrder - logicalDepth) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        anyType.placementDepthBase = offset
        self.depthOffsets.put(layer, offset)
        next: int = (offset if zeroDefault else (2147483647 if anyType.zOrder == 2147483647 else (_jw if (_jw := anyType.zOrder + 1) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)))
        if not (self.creationDepths.containsKey(layer)) or next > self.creationDepths.get(layer):
            self.creationDepths.put(layer, next)
    

    def layerDepthOffset(self, layer: str) -> int:
        return self.depthOffsets.getOrDefault(layer, (200 if java_predicate(layer, "isEmpty") else 0))
    

    def creationDepth(self, layer: str) -> int:
        return self.creationDepths.getOrDefault(layer, self.layerDepthOffset(layer))
    

    # throws Exception
    def sortByY(self, layer: GDGameLayer) -> None:
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        depth: int = layer.gdObject.placementDepthBase + layer.getYP()
        if depth != layer.getZP():
            layer.gdObject.zOrder = depth
            layer.setPosition(layer.getXP(), layer.getYP(), depth)
            self.updateDepth(layer)
    

    # throws Exception
    def updateDepth(self, layer: GDGameLayer) -> None:
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        if not (self.initialDepthChecked):
            self.initialDepthPending = True
        self.layerManager.update(layer)
    

    # throws Exception
    def initializeDepthOrder(self) -> None:
        from org.allbinary.layer.AllBinaryLayer import AllBinaryLayer
        count: int = self.layerManager.getSize()
        if count == 0:
            return
        previous: int = 2147483647
        for i in range(0, count):
            if isinstance(self.layerManager.getLayerAt(i), AllBinaryLayer):
                item: AllBinaryLayer = self.layerManager.getLayerAt(i)
                if item.getZP() > previous:
                    self.layerManager.update(item)
                else:
                    previous = item.getZP()
        self.initialDepthChecked = True
        self.initialDepthPending = False
    

    # throws Exception
    def update(self, scene: GDSceneGlobals) -> None:
        from java.util.Iterator import Iterator
        from org.allbinary.game.layout.GDNode import GDNode
        if not (java_predicate(self.shadows, "isEmpty")):
            trails: Iterator[GDShadowClones] = self.shadows.values().iterator()
            while java_predicate(trails, "hasNext"):
                if trails.next().expired():
                    trails.remove()
        if self.initialDepthPending:
            self.initializeDepthOrder()
        self.resumeDueCalls()
        self.tweens.update(self.sceneMillis)
        self.finishDragReturns()
        now: int = int(time.time() * 1000)
        for i in range((_jw if (_jw := self.fades.size() - 1) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 0 - 1, -1):
            if self.fades.get(i).step(now):
                self.fades.remove(i)
        response: Response = None
        while ((response := self.responses.poll())) is not None:
            if response.generation == self.generation:
                self.variables.set(scene, response.destination, response.body)
                for action in response.continuation:
                    action.process()
    

    # throws Exception
    def channel_j5(self, game: GDGlobals, index: int, action: str, volume: int, seconds: float) -> None:
        from java.util.HashMap import HashMap
        if java_equals("FadeMusicVolume", action) or java_equals("FadeSoundVolume", action):
            channels: HashMap[int, Channel] = (game.soundChannels if java_equals("FadeSoundVolume", action) else game.musicChannels)
            if not (channels.containsKey(index)):
                return
            for j in range((_jw if (_jw := self.fades.size() - 1) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 0 - 1, -1):
                current: Fade = self.fades.get(j)
                if current.channels is channels and current.index == index:
                    self.fades.remove(j)
            fade: Fade = GDInstructionState.Fade(channels, index, volume, java_d2l((seconds * 1000.0)))
            if not (fade.step(int(time.time() * 1000))):
                self.fades.add(fade)
            return
        music: bool = java_equals("PauseMusicChannel", action) or java_equals("ResumeMusicChannel", action)
        sound: Channel = ((game.musicChannels if music else game.soundChannels)).get(index)
        if sound is None:
            return
        if java_equals("PauseSoundCanal", action) or java_equals("PauseMusicChannel", action):
            if not (sound.paused):
                sound.player.stop()
                sound.paused = True
        elif sound.paused:
            pausedAt: int = sound.player.getMediaTime()
            if pausedAt > 0:
                sound.player.setMediaTime(pausedAt)
                sound.player.getPlayerP().start()
            else:
                sound.player.start()
            sound.paused = False

    def channel(self, *args):
        implementation = __class__.__dict__.get("channel_j" + str(len(args)))
        if implementation is not None: return implementation.__get__(self, __class__)(*args)
        return super().channel(*args)
    

    def effects(self, layer: GDGameLayer) -> HashMap[str, str]:
        from java.util.HashMap import HashMap
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        if not (self.effects_field.containsKey(layer)):
            self.effects_field.put(layer, HashMap())
        return self.effects_field.get(layer)
    

    # throws Exception
    def deleteStorage(self, name: str, client: AbeClientInformationInterface) -> None:
        from org.allbinary.game.configuration.persistance.JSONPersistance import JSONPersistance
        from org.allbinary.logic.system.security.licensing.AbeClientInformationInterface import AbeClientInformationInterface
        storageFile: JSONPersistance = JSONPersistance(name)
        storageFile.loadAll(client)
        storageFile.deleteAll(client)
        self.unloadStorage(name)
    

    def unloadStorage(self, name: str) -> None:
        self.storage.remove(name)
    

    # throws Exception
    def storeValue(self, name: str, record: JSONObject, path: str, value: object, client: AbeClientInformationInterface) -> None:
        from org.allbinary.game.configuration.persistance.JSONPersistance import JSONPersistance
        from org.allbinary.logic.system.security.licensing.AbeClientInformationInterface import AbeClientInformationInterface
        from org.json.me.JSONObject import JSONObject
        parent: JSONObject = record
        begin: int = 0
        slash: int = path.find('/')
        while slash >= 0:
            key: str = java_substring(path, begin, slash)
            if not (parent.has(key)):
                (getattr(parent, "put_j2_7", parent.put) if type(parent).__name__ == "JSONObject" else parent.put)(key, JSONObject())
            parent = parent.getJSONObject(key)
            begin = (_jw if (_jw := slash + 1) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            slash = java_index_of(path, '/', begin)
        key: str = java_substring(path, begin)
        if parent.has(key) and not (isinstance(parent.get(key), JSONObject)):
            (getattr(parent, "put_j2_7", parent.put) if type(parent).__name__ == "JSONObject" else parent.put)(key, value)
        else:
            if not (parent.has(key)):
                (getattr(parent, "put_j2_7", parent.put) if type(parent).__name__ == "JSONObject" else parent.put)(key, JSONObject())
            parent.getJSONObject(key).put("value", value)
        JSONPersistance(name).save(client, str(record))
        self.refreshStorage(name, record)
    

    def refreshStorage(self, name: str, record: JSONObject) -> None:
        from org.json.me.JSONObject import JSONObject
        if self.storage.containsKey(name):
            self.storage.put(name, record)
    

    # throws Exception
    def load(self, name: str, client: AbeClientInformationInterface, cache: bool) -> JSONObject:
        from org.allbinary.game.configuration.persistance.JSONPersistance import JSONPersistance
        from org.allbinary.logic.system.security.licensing.AbeClientInformationInterface import AbeClientInformationInterface
        from org.json.me.JSONObject import JSONObject
        from org.json.me.JSONTokener import JSONTokener
        if not (cache) and self.storage.containsKey(name):
            return self.storage.get(name)
        persistence: JSONPersistance = JSONPersistance(name)
        persistence.loadAll(client)
        json: str = persistence.getJSONAsString()
        result: JSONObject = (JSONObject() if java_predicate(json, "isEmpty") else JSONTokener(json).nextValue())
        if cache:
            self.storage.put(name, result)
        return result
    

    def request(self, url: str, body: str, method: str, contentType: str, result: str, error: str, continuation: list[GDNode]) -> None:
        from java.io.ByteArrayOutputStream import ByteArrayOutputStream
        from java.io.InputStream import InputStream
        from java.io.OutputStream import OutputStream
        from java.net.URL import URL
        from org.allbinary.game.layout.GDNode import GDNode
        token: int = self.generation
        _java_listener_owner = self
        class _JavaListenerN169357(object):
            
            

            def run(self) -> None:
                from java.io.ByteArrayOutputStream import ByteArrayOutputStream
                from java.io.InputStream import InputStream
                from java.io.OutputStream import OutputStream
                from java.net.URL import URL
                try:
                    connection: HttpURLConnection = URL(url).openConnection()
                    try:
                        connection.setConnectTimeout(10000)
                        connection.setReadTimeout(15000)
                        connection.setRequestMethod(("GET" if java_predicate(method, "isEmpty") else method))
                        connection.setRequestProperty("Content-Type", ("application/x-www-form-urlencoded" if java_predicate(contentType, "isEmpty") else contentType))
                        if not (java_predicate(body, "isEmpty")) and not (("GET".lower() == str(connection.getRequestMethod()).lower())):
                            connection.setDoOutput(True)
                            output = None
                            with __import__("java.lang.JavaRuntimeStatic", fromlist=["JavaResources"]).JavaResources() as _jr:
                                output = _jr.add(connection.getOutputStream())
                                output.write(list(body.encode()))
                        input = None
                        with __import__("java.lang.JavaRuntimeStatic", fromlist=["JavaResources"]).JavaResources() as _jr:
                            input = _jr.add(connection.getInputStream())
                            data: ByteArrayOutputStream = ByteArrayOutputStream()
                            buffer: list[int] = [0] * (4096)
                            length: int = 0
                            while ((length := input.read(buffer))) != -1:
                                data.write(buffer, 0, length)
                            _java_listener_owner.responses.add(GDInstructionState.Response(token, result, data.toString("UTF-8"), continuation))
                    finally:
                        connection.disconnect()
                except Exception as problem:
                    _java_listener_owner.responses.add(GDInstructionState.Response(token, error, str(problem), continuation))
        worker: JavaThread = JavaThread(target=_JavaListenerN169357()
            .run, name="GD request")
        worker.setDaemon(True)
        worker.start()
# from java.io.ByteArrayOutputStream import ByteArrayOutputStream
# from java.io.InputStream import InputStream
# from java.io.OutputStream import OutputStream
# from java.net.HttpURLConnection import HttpURLConnection
# from java.net.URL import URL
# from java.util.ArrayList import ArrayList
# from java.util.ArrayDeque import ArrayDeque
# from java.util.HashMap import HashMap
# from java.util.Iterator import Iterator
# from java.util.HashSet import HashSet
# from java.util.Random import Random
# from java.util.WeakHashMap import WeakHashMap
# from java.util.concurrent.ConcurrentLinkedQueue import ConcurrentLinkedQueue
# from javax.microedition.lcdui.Canvas import Canvas
# from org.allbinary.game.configuration.persistance.JSONPersistance import JSONPersistance
# from org.allbinary.game.layer.GDGameLayer import GDGameLayer
# from org.allbinary.game.layer.GDStrokeSurface import GDStrokeSurface
# from org.allbinary.game.layer.GDLightMap import GDLightMap
# from org.allbinary.game.layer.GDRichText import GDRichText
# from org.allbinary.layer.AllBinaryLayer import AllBinaryLayer
# from org.allbinary.game.layer.GDViewControl import GDViewControl
# from org.allbinary.game.layout.GDUtil import GDUtil
# from org.allbinary.game.layout.GDObject import GDObject
# from org.allbinary.game.layer.GDWorldImage import GDWorldImage
# from org.allbinary.game.layer.GDButtonEffect import GDButtonEffect
# from org.allbinary.game.layer.GDBitmapText import GDBitmapText
# from org.allbinary.game.layout.GDNode import GDNode
# from org.allbinary.game.layout.GDPointer import GDPointer
# from org.allbinary.graphics.GPoint import GPoint
# from org.allbinary.math.RectangleCollisionUtil import RectangleCollisionUtil
# from org.allbinary.util.BasicArrayList import BasicArrayList
# from org.allbinary.game.layer.AllBinaryGameLayerManager import AllBinaryGameLayerManager
# from org.allbinary.graphics.color.BasicColor import BasicColor
# from org.allbinary.logic.system.security.licensing.AbeClientInformationInterface import AbeClientInformationInterface
# from org.json.me.JSONObject import JSONObject
# from org.json.me.JSONTokener import JSONTokener
from org.allbinary.game.canvas.GDDialogueTree import GDDialogueTree
from org.allbinary.game.canvas.GDInstructionVariables import GDInstructionVariables
from org.allbinary.game.canvas.GDQuestUI import GDQuestUI
from org.allbinary.game.canvas.GDVoiceRecognition import GDVoiceRecognition
from org.allbinary.game.canvas.GDCurvePath import GDCurvePath
from org.allbinary.game.canvas.GDPanelControls import GDPanelControls
from org.allbinary.game.canvas.GDEventForces import GDEventForces
from org.allbinary.game.canvas.GDSettingsDialog import GDSettingsDialog
from org.allbinary.game.canvas.GDNoise2D import GDNoise2D
from org.allbinary.game.canvas.GDRelativePointer import GDRelativePointer
from org.allbinary.game.canvas.GDSceneSave import GDSceneSave
from org.allbinary.game.canvas.GDFlock import GDFlock
from org.allbinary.game.canvas.GDDeviceVibration import GDDeviceVibration
from org.allbinary.game.canvas.GDPositionTweens import GDPositionTweens
from org.allbinary.game.canvas.GDTopDownMotion import GDTopDownMotion
from org.allbinary.game.canvas.GDRoomCamera import GDRoomCamera
from org.allbinary.game.canvas.GDRtsSelection import GDRtsSelection
from org.allbinary.game.canvas.GDPathMotion import GDPathMotion
from org.allbinary.game.canvas.GDPlatformMotion import GDPlatformMotion
from org.allbinary.game.canvas.GDHedgehogMotion import GDHedgehogMotion


def _GDInstructionState_orientationSource() -> object:
    return GDInstructionState.OrientationSource()

lazy_static(GDInstructionState, "orientationSource", _GDInstructionState_orientationSource)

