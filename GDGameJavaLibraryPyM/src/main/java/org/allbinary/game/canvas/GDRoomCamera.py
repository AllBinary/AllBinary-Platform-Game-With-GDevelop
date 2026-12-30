# Generated Code Do Not Modify
# package org.allbinary.game.canvas

from __future__ import annotations

import math
from java.lang.JavaRuntimeStatic import java_predicate
from java.lang.JavaRuntimeStatic import java_divide
from java.lang.JavaRuntimeStatic import java_str, java_float_str, java_double_str, java_idiv, java_ldiv, java_irem, java_fdiv, java_frem, java_d2i, java_d2l, java_string_hash, java_compare_to, java_box_same, java_box_hash, java_unbox, java_round
from java.lang.JavaRuntimeStatic import java_fmax, java_fmin


# State for the RoomBasedCameraMovement extension in one scene. 
class GDRoomCamera:

    def _init_fields(self) -> None:
        from java.util.ArrayList import ArrayList
        self.active: ArrayList[GDGameLayer] = ArrayList()
        if "centerX" not in vars(self): self.centerX: float = 0.0
        if "centerY" not in vars(self): self.centerY: float = 0.0
        if "changed" not in vars(self): self.changed: bool = False
        if "moving" not in vars(self): self.moving: bool = False
        if "zooming" not in vars(self): self.zooming: bool = False

    def __init__(self) -> None:
        __class__._init_fields(self)
    

    def reset(self) -> None:
        self.active.clear()
        self.changed = False
        self.moving = False
        self.zooming = False
    

    @staticmethod
    def target(position: float, start: int, size: int, view: int, margin: float) -> float:
        if float(size) + 2.0 * margin <= float(view):
            return float(start) + float(size) * 0.5
        return java_fmax(float(start) - margin + float(view) * 0.5, java_fmin(position, float((_jw if (_jw := start + size) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)) + margin - float(view) * 0.5))
    

    # throws Exception
    def follow(self, state: GDInstructionState, rooms: ArrayList[GDGameLayer], trigger: GDObject, camera: str, speed: float, maxZoom: float, minZoom: float, margin: float, width: int, height: int) -> None:
        from java.util.ArrayList import ArrayList
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        from org.allbinary.game.layout.GDObject import GDObject
        self.changed = False
        self.moving = False
        self.zooming = False
        x: int = trigger.CenterX()
        y: int = trigger.CenterY()
        for layer in rooms:
            room: GDObject = layer.gdObject
            if java_predicate(layer, "isDestroyed") or x < room.X() or x >= room.X() + room.width or y < room.Y() or y >= room.Y() + room.height:
                continue
            if java_predicate(self.active, "isEmpty"):
                self.centerX = state.cameraLeft(camera) + float(width) * 0.5
                self.centerY = state.cameraTop(camera) + float(height) * 0.5
            elif self.active.get(0) != layer:
                self.changed = True
            self.active.clear()
            self.active.add(layer)
            goalX: float = GDRoomCamera.target(float(x), room.X(), room.width, width, margin)
            goalY: float = GDRoomCamera.target(float(y), room.Y(), room.height, height, margin)
            fit: float = java_fmin(java_fdiv(float(width), (float(room.width) + 2.0 * margin)), java_fdiv(float(height), (float(room.height) + 2.0 * margin)))
            goalZoom: float = java_fmax(minZoom, java_fmin((maxZoom if maxZoom > 0.0 else 1), fit))
            ratio: float = (speed if speed > 0.0 else 0.1)
            zoom: float = state.cameraZoom(camera)
            nextZoom: float = math.ceil((zoom + (goalZoom - zoom) * ratio) * 1000.0) / 1000.0
            nextX: float = math.ceil((self.centerX + (goalX - self.centerX) * ratio) * 100.0) / 100.0
            nextY: float = math.ceil((self.centerY + (goalY - self.centerY) * ratio) * 100.0) / 100.0
            self.moving = nextX != self.centerX or nextY != self.centerY
            self.zooming = nextZoom != zoom
            self.centerX = nextX
            self.centerY = nextY
            state.easeView(camera, nextX - float(width) * 0.5, nextY - float(height) * 0.5, nextZoom, 1.0)
            return
# from java.util.ArrayList import ArrayList
# from org.allbinary.game.layer.GDGameLayer import GDGameLayer
# from org.allbinary.game.layout.GDObject import GDObject


