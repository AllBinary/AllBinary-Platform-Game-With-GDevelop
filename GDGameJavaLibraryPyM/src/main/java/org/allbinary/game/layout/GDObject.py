#
# AllBinary Open License Version 1
# Copyright (c) 2011 AllBinary
# 
# By agreeing to this license you and any business entity you represent are
# legally bound to the AllBinary Open License Version 1 legal agreement.
# 
# You may obtain the AllBinary Open License Version 1 legal agreement from
# AllBinary or the root directory of AllBinary's AllBinary Platform repository.
# 
# Created By: Travis Berthelot
#   
# Generated Code Do Not Modify
# package org.allbinary.game.layout

from __future__ import annotations

import math
from java.lang.JavaRuntimeStatic import java_equals
from java.lang.JavaRuntimeStatic import java_divide
from java.lang.JavaRuntimeStatic import java_str, java_float_str, java_double_str, java_idiv, java_ldiv, java_irem, java_fdiv, java_frem, java_d2i, java_d2l, java_string_hash, java_compare_to, java_box_same, java_box_hash, java_unbox, java_round
from java.lang.JavaRuntimeStatic import java_substring, java_last_index_of, java_split, java_get_bytes, java_new_string, java_int_to_string
from java.lang.JavaRuntimeStatic import java_fmax, java_fmin
from org.allbinary.game.layer.GDWorldImage import GDWorldImage


class GDObject:
    NO_SHARED_FRAME: list[GDWorldImage] = [None] * (0)
    NO_TURRETS: list[GDTurret] = [None] * (0)
    NO_PARTS: list[list[float]] = [None] * (0)
    NO_ANIMATION_PARTS: list[list[list[float]]] = [None] * (0)

    def _init_fields(self) -> None:
        from org.allbinary.game.layer.behavior.GDBehavior import GDBehavior
        from org.allbinary.game.layer.behavior.GDBehaviorUtil import GDBehaviorUtil
        from org.allbinary.graphics.color.BasicColorFactory import BasicColorFactory
        from org.allbinary.logic.communication.log.LogUtil import LogUtil
        from org.allbinary.math.NoDecimalTrigTable import NoDecimalTrigTable
        self.logUtil: LogUtil = LogUtil.getInstance()
        self.noDecimalTrigTable: NoDecimalTrigTable = NoDecimalTrigTable.getInstance()
        self.initialVariables: GDInitialVariables = GDInitialVariables.getInstance()
        if "name" not in vars(self): self.name: str = None
        if "type_" not in vars(self): self.type_: str = None
        self.behaviorArray: list[GDBehavior] = [None] * (GDBehaviorUtil.getInstance().MAX)
        self.isBehaviorEnabledArray: list[bool] = [False] * (10)
        self.hasBehaviorArray: list[bool] = [False] * (10)
        if "offsetBehavior" not in vars(self): self.offsetBehavior: BaseOffsetBehavior = None
        if "xP" not in vars(self): self.xP: int = 0
        if "yP" not in vars(self): self.yP: int = 0
        if "zOrder" not in vars(self): self.zOrder: int = 0
        if "placementDepthBase" not in vars(self): self.placementDepthBase: int = 0
        self.gdLayerName: str = ""
        self.sharedFrame: list[GDWorldImage] = GDObject.NO_SHARED_FRAME
        if "rotationP" not in vars(self): self.rotationP: float = 0.0
        if "rotationZP" not in vars(self): self.rotationZP: float = 0.0
        if "angleP" not in vars(self): self.angleP: int = 0
        if "movement_angle" not in vars(self): self.movement_angle: int = 0
        self.scaleX: float = 1.0
        self.scaleY: float = 1.0
        self.initScaleX: float = 1.0
        self.initScaleY: float = 1.0
        self.customScale: float = 1.0
        if "maskAnchorX" not in vars(self): self.maskAnchorX: float = 0.0
        if "maskAnchorY" not in vars(self): self.maskAnchorY: float = 0.0
        if "animation" not in vars(self): self.animation: int = 0
        self.video: GDVideoTimeline = GDVideoTimeline.EMPTY
        self.turrets: list[GDTurret] = GDObject.NO_TURRETS
        self.timeScale: float = 1.0
        if "animationMixingDuration" not in vars(self): self.animationMixingDuration: float = 0.0
        self.opacity: float = 255.0
        self.basicColor: BasicColor = BasicColorFactory.getInstance().NULL_COLOR
        if "widthAtInitialScale" not in vars(self): self.widthAtInitialScale: int = 0
        if "heightAtInitialScale" not in vars(self): self.heightAtInitialScale: int = 0
        if "width" not in vars(self): self.width: int = 0
        if "height" not in vars(self): self.height: int = 0
        if "halfWidth" not in vars(self): self.halfWidth: int = 0
        if "halfHeight" not in vars(self): self.halfHeight: int = 0
        if "updateSinceSetAngle" not in vars(self): self.updateSinceSetAngle: bool = False
        self.forceAngle: int = 0
        if "remainderX" not in vars(self): self.remainderX: float = 0.0
        if "remainderY" not in vars(self): self.remainderY: float = 0.0
        self.centeredParts: list[list[float]] = GDObject.NO_PARTS
        self.animationParts: list[list[list[float]]] = GDObject.NO_ANIMATION_PARTS
        if "orbitSurface" not in vars(self): self.orbitSurface: bool = False
        if "boxOriginX" not in vars(self): self.boxOriginX: float = 0.0
        if "boxOriginY" not in vars(self): self.boxOriginY: float = 0.0
        if "centerAtOrigin" not in vars(self): self.centerAtOrigin: bool = False
        self.offsetX: float = GDConfig.getInstance().getInverseScale()
        self.offsetY: float = 1.00
    

    def configureTurret(self, name: str, minimum: float, maximum: float, speedMax: float, acceleration: float, deceleration: float, rotate: bool) -> None:
        from org.allbinary.game.layout.GDTurret import GDTurret
        configured: list[GDTurret] = [None] * (((((len(self.turrets) + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
        __import__("java.lang.System", fromlist=["System"]).System.arraycopy(self.turrets, 0, configured, 0, len(self.turrets))
        configured.__setitem__(len(self.turrets), GDTurret(name, minimum, maximum, speedMax, acceleration, deceleration, rotate))
        self.turrets = configured
    

    def turret(self, name: str) -> GDTurret:
        for turret in self.turrets:
            if java_equals(turret.name, name):
                return turret
        raise ValueError("Unknown turret " + (name if name is not None else "null"))
    

    def configureClip(self, frames: int, strip: int, rate: float, loop: bool, volume: float) -> None:
        from org.allbinary.game.layout.GDVideoTimeline import GDVideoTimeline
        self.video = GDVideoTimeline(frames, strip, rate, loop, volume)
    

    def __init__(self, width: int, height: int, name: str, type_: str) -> None:
        from org.allbinary.game.layout.OffsetBehavior import OffsetBehavior
        from org.allbinary.game.layout.BaseOffsetBehavior import BaseOffsetBehavior
        from org.allbinary.game.configuration.feature.Features import Features
        from org.allbinary.graphics.opengles.OpenGLFeatureFactory import OpenGLFeatureFactory
        __class__._init_fields(self)
        self.name = name
        self.type_ = type_
        self.updateSize(width, height)
        features: Features = Features.getInstance()
        openGLFeatureFactory: OpenGLFeatureFactory = OpenGLFeatureFactory.getInstance()
        if features.isFeature(openGLFeatureFactory.OPENGL_2D_AND_3D) or features.isFeature(openGLFeatureFactory.OPENGL_3D):
            self.offsetBehavior = BaseOffsetBehavior.getInstance()
        else:
            self.offsetBehavior = OffsetBehavior.getInstance()
    

    # Java overloaded method with the same parameter count: Python keeps the last definition
    def set_j4_1(self, unknown: str, x: float, y: float, zOrder: int) -> None:
        (getattr(self, "set_j4_2", self.set) if type(self).__name__ == "GDObject" else self.set)(unknown, java_d2i(x), java_d2i(y), zOrder)
    

    # Java overloaded method with the same parameter count: Python keeps the last definition
    def set_j4_2(self, unknown: str, x: int, y: int, zOrder: int) -> None:
        self.xP = x
        self.yP = y
        self.remainderX = 0.0
        self.remainderY = 0.0
        self.zOrder = zOrder
        self.placementDepthBase = 0

    def set(self, *args):
        if len(args) == 4 and True and (args[0] is None or isinstance(args[0], str)) and isinstance(args[1], int) and not isinstance(args[1], bool) and isinstance(args[2], int) and not isinstance(args[2], bool) and isinstance(args[3], int) and not isinstance(args[3], bool):
            return __class__.__dict__["set_j4_2"].__get__(self, __class__)(*args)
        if len(args) == 4:
            return __class__.__dict__["set_j4_1"].__get__(self, __class__)(*args)
        implementation = __class__.__dict__.get("set_j" + str(len(args)))
        if implementation is not None: return implementation.__get__(self, __class__)(*args)
        return super().set(*args)
    

    def updateScale(self, scaleX: float, scaleY: float) -> None:
        self.initScaleX = scaleX
        self.initScaleY = scaleY
        self.updateSize(java_d2i((float(self.width) * scaleX)), java_d2i((float(self.height) * scaleY)))
    

    def updateSize(self, width: int, height: int) -> None:
        self.width = width
        self.height = height
        self.halfWidth = java_idiv(width, 2)
        self.halfHeight = java_idiv(height, 2)
    

    def hasEffect(self, name: str) -> bool:
        return False
    

    def usesMultipleDirections(self) -> bool:
        return False
    

    def Direction(self) -> int:
        return self.directionOrAngle()
    

    def Animation(self) -> int:
        return self.animation
    

    def directionOrAngle(self) -> int:
        angle: int = self.Angle()
        if self.usesMultipleDirections():
            normalized: int = java_irem((((angle % 360 if angle >= 0 else -(-angle % 360))) + 360), 360)
            return java_irem((java_idiv(((_jw if (_jw := normalized + 22) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)), 45)), 8)
        return angle
    

    def ForceAngle(self) -> int:
        return self.forceAngle
    

    def animationFrameCount(self) -> int:
        return 0
    

    def setAnimationByIndex(self, index: int) -> bool:
        return self.setAnimation(self.getAnimationFromIndex(index))
    

    def getAnimationFromIndex(self, index: int) -> str:
        from org.allbinary.logic.string.StringUtil import StringUtil
        return StringUtil.getInstance().EMPTY_STRING
    

    def getAnimation(self, animationName: str) -> str:
        raise RuntimeError()
    

    def setAnimation(self, animationName: str) -> bool:
        return False
    

    def Width(self, graphicsCanBeNull: Graphics) -> int:
        from javax.microedition.lcdui.Graphics import Graphics
        return self.width
    

    def Height(self, graphicsCanBeNull: Graphics) -> int:
        from javax.microedition.lcdui.Graphics import Graphics
        return self.height
    

    def addX(self, change: float) -> None:
        self.remainderX += change
        delta: int = (_jw if (_jw := java_round(self.remainderX)) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        self.remainderX -= float(delta)
        self.xP = (_jw if (_jw := self.xP + delta) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
    

    # Java overloaded method with the same parameter count: Python keeps the last definition
    def setX_j1_1(self, x: float) -> None:
        (getattr(self, "setX_j1_2", self.setX) if type(self).__name__ == "GDObject" else self.setX)(java_d2i(x))
    

    # Java overloaded method with the same parameter count: Python keeps the last definition
    def setX_j1_2(self, x: int) -> None:
        self.xP = x

    def setX(self, *args):
        if len(args) == 1 and True and isinstance(args[0], int) and not isinstance(args[0], bool):
            return __class__.__dict__["setX_j1_2"].__get__(self, __class__)(*args)
        if len(args) == 1:
            return __class__.__dict__["setX_j1_1"].__get__(self, __class__)(*args)
        implementation = __class__.__dict__.get("setX_j" + str(len(args)))
        if implementation is not None: return implementation.__get__(self, __class__)(*args)
        return super().setX(*args)
    

    def addY(self, change: float) -> None:
        self.remainderY += change
        delta: int = (_jw if (_jw := java_round(self.remainderY)) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        self.remainderY -= float(delta)
        self.yP = (_jw if (_jw := self.yP + delta) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
    

    # Java overloaded method with the same parameter count: Python keeps the last definition
    def setY_j1_1(self, y: float) -> None:
        (getattr(self, "setY_j1_2", self.setY) if type(self).__name__ == "GDObject" else self.setY)(java_d2i(y))
    

    # Java overloaded method with the same parameter count: Python keeps the last definition
    def setY_j1_2(self, y: int) -> None:
        self.yP = y

    def setY(self, *args):
        if len(args) == 1 and True and isinstance(args[0], int) and not isinstance(args[0], bool):
            return __class__.__dict__["setY_j1_2"].__get__(self, __class__)(*args)
        if len(args) == 1:
            return __class__.__dict__["setY_j1_1"].__get__(self, __class__)(*args)
        implementation = __class__.__dict__.get("setY_j" + str(len(args)))
        if implementation is not None: return implementation.__get__(self, __class__)(*args)
        return super().setY(*args)
    

    def X(self) -> int:
        return self.xP
    

    def Y(self) -> int:
        return self.yP
    

    def AngleToObject(self, other: GDObject) -> int:
        return self.AngleToPosition(other.CenterX(), other.CenterY())
    

    def AngleToPosition(self, x: int, y: int) -> int:
        return (_jw if (_jw := java_round(math.degrees(math.atan2((_jw if (_jw := y - self.CenterY()) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (_jw if (_jw := x - self.CenterX()) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))))) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
    

    def BoundingBoxLeft(self) -> int:
        return self.X()
    

    def BoundingBoxBottom(self) -> int:
        return self.Y2()
    

    def BoundingBoxTop(self) -> int:
        return self.Y()
    

    def XFromAngleAndDistance(self, degrees: float, distance: float) -> float:
        return float(self.CenterX()) + distance * math.cos(math.radians(degrees))
    

    def YFromAngleAndDistance(self, degrees: float, distance: float) -> float:
        return float(self.CenterY()) + distance * math.sin(math.radians(degrees))
    

    def BoundingBoxCenterX(self) -> int:
        return self.CenterX()
    

    def BoundingBoxCenterY(self) -> int:
        return self.CenterY()
    

    def BoundingBoxRight(self) -> int:
        return self.X2()
    

    def ScaleX(self) -> float:
        return self.scaleX
    

    def ScaleY(self) -> float:
        return self.scaleY
    

    def collisionParts(self) -> list[list[float]]:
        return (self.animationParts[self.animation] if self.animation >= 0 and self.animation < len(self.animationParts) else self.centeredParts)
    

    def intersectsCenteredParts(self, box: GDObject) -> bool:
        if self.scaleX == 0.0 or self.scaleY == 0.0:
            return False
        cx: float = ((float(box.X()) + float(box.width) * 0.5 - box.boxOriginX * abs(box.scaleX) - float(self.X())) / self.scaleX if self.scaleX else java_fdiv((float(box.X()) + float(box.width) * 0.5 - box.boxOriginX * abs(box.scaleX) - float(self.X())), self.scaleX))
        cy: float = ((float(box.Y()) + float(box.height) * 0.5 - box.boxOriginY * abs(box.scaleY) - float(self.Y())) / self.scaleY if self.scaleY else java_fdiv((float(box.Y()) + float(box.height) * 0.5 - box.boxOriginY * abs(box.scaleY) - float(self.Y())), self.scaleY))
        halfWidth: float = abs((float(box.width) * 0.5 / self.scaleX if self.scaleX else java_fdiv(float(box.width) * 0.5, self.scaleX)))
        halfHeight: float = abs((float(box.height) * 0.5 / self.scaleY if self.scaleY else java_fdiv(float(box.height) * 0.5, self.scaleY)))
        for vertices in self.collisionParts():
            separated: bool = False
            for edge in range(-4, len(vertices), 2):
                next: int = (0 if (_jw if (_jw := edge + 2) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000) == len(vertices) else (_jw if (_jw := edge + 2) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
                nx: float = (((1 if edge == -4 else 0)) if edge < 0 else vertices[next + 1] - vertices[edge + 1])
                ny: float = (((1 if edge == -2 else 0)) if edge < 0 else vertices[edge] - vertices[next])
                if nx == 0.0 and ny == 0.0:
                    continue
                radius: float = halfWidth * abs(nx) + halfHeight * abs(ny)
                min: float = float("inf")
                max: float = float("-inf")
                for point in range(0, len(vertices), 2):
                    distance: float = (vertices[point] - cx) * nx + (vertices[point + 1] - cy) * ny
                    min = __import__("builtins").min(min, distance)
                    max = __import__("builtins").max(max, distance)
                if min > radius or max < -radius:
                    separated = True
                    break
            if not (separated):
                return True
        return False
    

    def rotateAboutOrigin(self, originX: float, originY: float) -> None:
        self.centerAtOrigin = True
        radians: float = math.radians(self.Angle())
        cosine: float = math.cos(radians)
        sine: float = math.sin(radians)
        x: float = float(self.width) * 0.5 - originX
        y: float = float(self.height) * 0.5 - originY
        self.boxOriginX = float(self.width) * 0.5 - (x * cosine - y * sine)
        self.boxOriginY = float(self.height) * 0.5 - (x * sine + y * cosine)
    

    def CenterX(self) -> int:
        return (self.X() if self.centerAtOrigin else (_jw if (_jw := self.X() + java_idiv(self.width, 2) - java_d2i((float(self.width) * self.maskAnchorX))) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
    

    def CenterY(self) -> int:
        return (self.Y() if self.centerAtOrigin else (_jw if (_jw := self.Y() + java_idiv(self.height, 2) - java_d2i((float(self.height) * self.maskAnchorY))) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
    

    def X2(self) -> int:
        return (_jw if (_jw := self.xP + self.width) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
    

    def Y2(self) -> int:
        return (_jw if (_jw := self.yP + self.height) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
    

    def PointX(self, point: GPoint) -> int:
        from org.allbinary.graphics.GPoint import GPoint
        adjustedAngle: int = self.angleP
        while adjustedAngle > 359:
            adjustedAngle = adjustedAngle - 360 if adjustedAngle >= -2147483288 else adjustedAngle + 4294966936
        while adjustedAngle < 0:
            adjustedAngle = adjustedAngle + 360 if adjustedAngle <= 2147483287 else adjustedAngle - 4294966936
        x: int = java_idiv(int((self.noDecimalTrigTable.cos(adjustedAngle) * (point.getX() - self.halfWidth - (java_idiv(self.halfWidth, 2))))), self.noDecimalTrigTable.SCALE)
        return int((float(self.xP) + (float(x) * self.offsetX) + self.offsetBehavior.PointX(self.halfWidth)))
    

    def PointY(self, point: GPoint) -> int:
        from org.allbinary.graphics.GPoint import GPoint
        adjustedAngle: int = self.angleP
        while adjustedAngle > 359:
            adjustedAngle = adjustedAngle - 360 if adjustedAngle >= -2147483288 else adjustedAngle + 4294966936
        while adjustedAngle < 0:
            adjustedAngle = adjustedAngle + 360 if adjustedAngle <= 2147483287 else adjustedAngle - 4294966936
        if point.getX() > self.halfWidth:
            y: int = java_idiv(int((self.noDecimalTrigTable.sin(adjustedAngle) * (point.getY() - (java_idiv(self.halfHeight, 2))))), self.noDecimalTrigTable.SCALE)
            return int((float(self.yP) + (float(y) * self.offsetY) + self.offsetBehavior.PointY(self.halfHeight)))
        else:
            y: int = java_idiv(int((self.noDecimalTrigTable.sin(adjustedAngle) * -point.getY() - (java_idiv(self.halfHeight, 2)))), self.noDecimalTrigTable.SCALE)
            return int((float(self.yP) + (float(y) * self.offsetY) + self.offsetBehavior.PointY(self.halfHeight)))
    

    def setAngle_j1(self, angle: int) -> None:
        self.angleP = angle
    

    def setAngle_j2(self, angle: int, gameLayer: GDGameLayer) -> None:
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        self.updateSinceSetAngle = False
        adjustedAngle: int = angle
        while adjustedAngle > 359:
            adjustedAngle = ((int((_jw if (_jw := adjustedAngle - 360) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)) + 32768) % 65536 - 32768)
        while adjustedAngle < 0:
            adjustedAngle = ((int((_jw if (_jw := adjustedAngle + 360) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)) + 32768) % 65536 - 32768)
        change: int = ((int((adjustedAngle - self.angleP)) + 32768) % 65536 - 32768)
        self.angleP = adjustedAngle
        gameLayer.setRotation(change)

    def setAngle(self, *args):
        implementation = __class__.__dict__.get("setAngle_j" + str(len(args)))
        if implementation is not None: return implementation.__get__(self, __class__)(*args)
        return super().setAngle(*args)
    

    def Angle_j1(self, gameLayer: GDGameLayer) -> int:
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        return self.angleP
    

    def Angle_j0(self) -> int:
        return self.angleP

    def Angle(self, *args):
        implementation = __class__.__dict__.get("Angle_j" + str(len(args)))
        if implementation is not None: return implementation.__get__(self, __class__)(*args)
        return super().Angle(*args)
    

    # Java overloaded method with the same parameter count: Python keeps the last definition
    def Variable_j1_1(self, value: int) -> int:
        return value
    

    # Java overloaded method with the same parameter count: Python keeps the last definition
    def Variable_j1_2(self, value: float) -> float:
        return value

    def Variable(self, *args):
        if len(args) == 1 and True and isinstance(args[0], int) and not isinstance(args[0], bool):
            return __class__.__dict__["Variable_j1_1"].__get__(self, __class__)(*args)
        if len(args) == 1:
            return __class__.__dict__["Variable_j1_2"].__get__(self, __class__)(*args)
        implementation = __class__.__dict__.get("Variable_j" + str(len(args)))
        if implementation is not None: return implementation.__get__(self, __class__)(*args)
        return super().Variable(*args)
    

    # Java overloaded method with the same parameter count: Python keeps the last definition
    def VariableChildCount_j1_1(self, array: list[int]) -> int:
        return len(array)
    

    # Java overloaded method with the same parameter count: Python keeps the last definition
    def VariableChildCount_j1_2(self, array: list[str]) -> int:
        return len(array)

    def VariableChildCount(self, *args):
        if len(args) == 1 and True and (args[0] is None or (isinstance(args[0], list) and (len(args[0]) == 0 or not isinstance(args[0][0], (str, float))))):
            return __class__.__dict__["VariableChildCount_j1_1"].__get__(self, __class__)(*args)
        if len(args) == 1:
            return __class__.__dict__["VariableChildCount_j1_2"].__get__(self, __class__)(*args)
        implementation = __class__.__dict__.get("VariableChildCount_j" + str(len(args)))
        if implementation is not None: return implementation.__get__(self, __class__)(*args)
        return super().VariableChildCount(*args)
    

    def ObjectName(self) -> str:
        return self.name
    

    def reset(self) -> None:
        pass
    

    def getBehavior(self, index: int) -> GDBehavior:
        from org.allbinary.game.layer.behavior.GDBehavior import GDBehavior
        return self.behaviorArray[index]
    

    def toShortString(self) -> str:
        from org.allbinary.game.layout.GDObjectStrings import GDObjectStrings
        from org.allbinary.string.CommonSeps import CommonSeps
        from org.allbinary.logic.string.StringMaker import StringMaker
        from org.allbinary.math.PositionStrings import PositionStrings
        from org.allbinary.string.CommonLabels import CommonLabels
        commonSeps: CommonSeps = CommonSeps.getInstance()
        gdObjectStrings: GDObjectStrings = GDObjectStrings.getInstance()
        positionStrings: PositionStrings = PositionStrings.getInstance()
        commonLabels: CommonLabels = CommonLabels.getInstance()
        stringBuilder: StringMaker = StringMaker()
        return str(stringBuilder.append(gdObjectStrings.GDOBJECT).append(CommonSeps.getInstance().COLON).append(self.name).append(commonSeps.SPACE).append(positionStrings.X_LABEL).appendint(self.xP).append(positionStrings.Y_LABEL).appendint(self.yP).append(commonLabels.WIDTH_LABEL).appendint(self.width).append(commonLabels.HEIGHT_LABEL).appendint(self.height))
    

    def toString(self) -> str:
        from org.allbinary.game.layout.GDObjectStrings import GDObjectStrings
        from org.allbinary.graphics.GraphicsStrings import GraphicsStrings
        from org.allbinary.string.CommonSeps import CommonSeps
        from org.allbinary.logic.string.StringMaker import StringMaker
        from org.allbinary.math.PositionStrings import PositionStrings
        from org.allbinary.string.CommonLabels import CommonLabels
        commonSeps: CommonSeps = CommonSeps.getInstance()
        graphicsStrings: GraphicsStrings = GraphicsStrings.getInstance()
        positionStrings: PositionStrings = PositionStrings.getInstance()
        commonLabels: CommonLabels = CommonLabels.getInstance()
        gdObjectStrings: GDObjectStrings = GDObjectStrings.getInstance()
        stringBuilder: StringMaker = StringMaker()
        return str(stringBuilder.append(gdObjectStrings.GDOBJECT).append(CommonSeps.getInstance().COLON).append(self.name).appendint(hash(self)).append(commonSeps.SPACE).append(positionStrings.X_LABEL).appendint(self.xP).append(positionStrings.Y_LABEL).appendint(self.yP).append(commonSeps.SPACE).append(positionStrings.Z_LABEL).appendint(self.zOrder).append(commonSeps.SPACE).append(commonLabels.WIDTH_LABEL).appendint(self.width).append(commonSeps.SPACE).append(commonLabels.HEIGHT_LABEL).appendint(self.height).append(commonSeps.SPACE).append(commonLabels.WIDTH_LABEL).appendint(self.halfWidth).append(commonSeps.SPACE).append(commonLabels.HEIGHT_LABEL).appendint(self.halfHeight).append(commonSeps.SPACE).append(graphicsStrings.ANIMATION).appendint(self.animation).append(commonSeps.SPACE).append(graphicsStrings.ANGLE).append(commonSeps.COLON).appendint(self.angleP).append(commonSeps.SPACE).append(graphicsStrings.MOVEMENT_ANGLE).append(commonSeps.COLON).appendint(self.movement_angle).append(commonSeps.SPACE).append(graphicsStrings.ROTATION).append(commonSeps.COLON).appendfloat(self.rotationP).append(commonSeps.SPACE).append(graphicsStrings.OPACITY).append(commonSeps.COLON).appendfloat(self.opacity))

    def __str__(self) -> str:
        return self.toString()
# from javax.microedition.lcdui.Graphics import Graphics
# from org.allbinary.AndroidUtil import AndroidUtil
# from org.allbinary.game.configuration.feature.Features import Features
# from org.allbinary.game.layer.GDGameLayer import GDGameLayer
# from org.allbinary.game.layer.behavior.GDBehavior import GDBehavior
# from org.allbinary.game.layer.behavior.GDBehaviorUtil import GDBehaviorUtil
# from org.allbinary.graphics.GPoint import GPoint
# from org.allbinary.graphics.GraphicsStrings import GraphicsStrings
# from org.allbinary.graphics.color.BasicColor import BasicColor
# from org.allbinary.graphics.color.BasicColorFactory import BasicColorFactory
# from org.allbinary.graphics.opengles.OpenGLFeatureFactory import OpenGLFeatureFactory
# from org.allbinary.string.CommonSeps import CommonSeps
# from org.allbinary.logic.communication.log.LogUtil import LogUtil
# from org.allbinary.logic.string.StringMaker import StringMaker
# from org.allbinary.logic.string.StringUtil import StringUtil
# from org.allbinary.math.NoDecimalTrigTable import NoDecimalTrigTable
# from org.allbinary.math.PositionStrings import PositionStrings
# from org.allbinary.string.CommonLabels import CommonLabels
from org.allbinary.game.layout.GDInitialVariables import GDInitialVariables
from org.allbinary.game.layout.GDVideoTimeline import GDVideoTimeline
from org.allbinary.game.layout.GDConfig import GDConfig


