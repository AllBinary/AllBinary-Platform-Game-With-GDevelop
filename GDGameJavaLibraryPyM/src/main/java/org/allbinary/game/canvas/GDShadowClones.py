# Generated Code Do Not Modify
# package org.allbinary.game.canvas

from __future__ import annotations

import math
from java.lang.JavaRuntimeStatic import java_predicate
from java.lang.JavaRuntimeStatic import java_divide
from java.lang.JavaRuntimeStatic import java_str, java_float_str, java_double_str, java_idiv, java_ldiv, java_irem, java_fdiv, java_frem, java_d2i, java_d2l, java_string_hash, java_compare_to, java_box_same, java_box_hash, java_unbox, java_round
from java.lang.JavaRuntimeStatic import java_index_of, java_trim, java_new_string, java_string_call, java_parse_int
from java.lang.JavaRuntimeStatic import java_fmax, java_fmin


# Per-emitter history in update frames, independent of render frequency. 
class GDShadowClones:
    class Pose:

        def _init_fields(self) -> None:
            if "x" not in vars(self): self.x: int = 0
            if "y" not in vars(self): self.y: int = 0
            if "angle" not in vars(self): self.angle: int = 0
            if "scaleX" not in vars(self): self.scaleX: float = 0.0
            if "scaleY" not in vars(self): self.scaleY: float = 0.0
            if "animation" not in vars(self): self.animation: int = 0
            if "frame" not in vars(self): self.frame: int = 0

        def __init__(self) -> None:
            __class__._init_fields(self)
        

        def read(self, owner: GDGameLayer) -> None:
            from org.allbinary.game.layer.GDGameLayer import GDGameLayer
            from org.allbinary.game.layout.GDObject import GDObject
            anyType: GDObject = owner.gdObject
            self.x = anyType.X()
            self.y = anyType.Y()
            self.angle = ((int(anyType.Angle()) + 32768) % 65536 - 32768)
            self.scaleX = anyType.scaleX
            self.scaleY = anyType.scaleY
            self.animation = anyType.animation
            self.frame = owner.getIndexedAnimationInterface().getFrame()

    def _init_fields(self) -> None:
        from java.util.ArrayList import ArrayList
        if "owner" not in vars(self): self.owner: GDGameLayer = None
        self.clones: ArrayList[GDGameLayer] = ArrayList()
        self.history: ArrayList[Pose] = ArrayList()
        if "head" not in vars(self): self.head: int = 0
    

    def __init__(self, owner: GDGameLayer) -> None:
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        __class__._init_fields(self)
        self.owner = owner
    

    # throws Exception
    def trim(self, count: int) -> None:
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        while self.clones.size() > count:
            clone: GDGameLayer = self.clones.remove((_jw if (_jw := self.clones.size() - 1) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
            self.owner.linkedGDGameLayerList.remove(clone)
            clone.linkedGDGameLayerList.remove(self.owner)
            if not (java_predicate(clone, "isDestroyed")):
                clone.setDestroyed(True)
    

    # throws Exception
    def expired(self) -> bool:
        if not (java_predicate(self.owner, "isDestroyed")):
            return False
        self.trim(0)
        return True
    

    @staticmethod
    def scale(value: float, end: float, ratio: float, copyScale: bool, copyFlip: bool) -> float:
        magnitude: float = (abs(value) * (1.0 - ratio) + end * ratio if end != 1.0 else (abs(value) if copyScale else 1))
        return ((-magnitude if copyFlip and value < 0.0 else magnitude))
    

    # throws Exception
    def animate(self, state: GDInstructionState, factory: GDExtensionObjectList, count: int, gap: int, start: float, end: float, targetScale: float, scaleX: bool, scaleY: bool, angle: bool, animation: bool, frame: bool, horizontal: bool, vertical: bool) -> None:
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        from org.allbinary.game.layout.GDObject import GDObject
        if count < 0 or gap < 0 or (_jw if (_jw := count * max(gap, 1)) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x8000000000000000) & 0xFFFFFFFFFFFFFFFF) - 0x8000000000000000) >= 2147483647:
            raise ValueError("Invalid shadow history size")
        source: GDObject = self.owner.gdObject
        size: int = (_jw if (_jw := count * gap + 1) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        if self.history.size() != size:
            self.history.clear()
            self.head = 0
            for i in range(0, size):
                initial: Pose = GDShadowClones.Pose()
                initial.read(self.owner)
                self.history.add(initial)
        self.history.get(self.head).read(self.owner)
        self.trim(count)
        lastOpacity: float = java_fmax(end, java_fdiv((start - end), float(((_jw if (_jw := count + 1) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)))))
        lastScale: float = java_fmax(targetScale, java_fdiv(1.0, float(((_jw if (_jw := count + 1) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)))))
        for i in range(0, count):
            pose: Pose = self.history.get(java_irem(((_jw if (_jw := self.head + size - (i + 1) * gap) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)), size))
            if self.clones.size() == i or java_predicate(self.clones.get(i), "isDestroyed"):
                next: GDGameLayer = factory.create(state, pose.x, pose.y, source.gdLayerName)
                if self.clones.size() == i:
                    self.clones.add(next)
                else:
                    self.owner.linkedGDGameLayerList.remove(self.clones.set(i, next))
                self.owner.linkedGDGameLayerList.add(next)
                next.linkedGDGameLayerList.add(self.owner)
                next.gdObject.zOrder = (_jw if (_jw := source.zOrder - 1) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                next.moveDXYZ(0, 0, next.gdObject.zOrder - next.getZP())
                state.updateDepth(next)
            clone: GDGameLayer = self.clones.get(i)
            anyType: GDObject = clone.gdObject
            ratio: float = ((float(i) + 1.0) / float(count) if float(count) else java_fdiv((float(i) + 1.0), float(count)))
            clone.setPosition(pose.x, pose.y, anyType.zOrder)
            anyType.opacity = (source.opacity * (start * (1.0 - ratio) + lastOpacity * ratio))
            anyType.scaleX = GDShadowClones.scale(pose.scaleX, lastScale, ratio, scaleX, horizontal)
            anyType.scaleY = GDShadowClones.scale(pose.scaleY, lastScale, ratio, scaleY, vertical)
            if angle:
                anyType.setAngle(pose.angle, clone)
            if animation and anyType.setAnimationByIndex(pose.animation):
                clone.resetAnimation()
            if frame:
                clone.pauseAnimation()
                clone.changeFrame(pose.frame)
            clone.updateGDObject(0)
        self.head = java_irem(((_jw if (_jw := self.head + 1) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)), size)
# from java.util.ArrayList import ArrayList
# from org.allbinary.game.layer.GDGameLayer import GDGameLayer
# from org.allbinary.game.layout.GDObject import GDObject


