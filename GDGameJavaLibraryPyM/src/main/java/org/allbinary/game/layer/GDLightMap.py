# Generated Code Do Not Modify
# package org.allbinary.game.layer

from __future__ import annotations

import math
from java.lang.JavaRuntimeStatic import java_predicate
from java.lang.JavaRuntimeStatic import java_divide
from java.lang.JavaRuntimeStatic import java_str, java_float_str, java_double_str, java_idiv, java_ldiv, java_irem, java_fdiv, java_frem, java_d2i, java_d2l, java_string_hash, java_compare_to, java_box_same, java_box_hash, java_unbox, java_round
from java.lang.JavaRuntimeStatic import java_fmax, java_fmin
import threading
from java.lang.JavaRuntimeStatic import lazy_static


# Additive colored lights with a polar depth buffer for polygon shadows. 
class GDLightMap:
    NONE: GDLightMap = None
    RAYS: int = 1024
    ANGLE: float = None
    _lock = threading.RLock()
    class Light:
        _lock = threading.RLock()

        def _init_fields(self) -> None:
            if "layer" not in vars(self): self.layer: GDGameLayer = None
            if "textured" not in vars(self): self.textured: bool = False
            if "radius" not in vars(self): self.radius: int = 0
            if "tint" not in vars(self): self.tint: list[int] = None
            if "ray" not in vars(self): self.ray: list[int] = None
            self.reach: list[float] = [0.0] * (GDLightMap.RAYS)
            self.dx: list[float] = [0.0] * (GDLightMap.RAYS)
            self.dy: list[float] = [0.0] * (GDLightMap.RAYS)
        

        def __init__(self, layer: GDGameLayer, radius: int, red: int, green: int, blue: int, texture: str) -> None:
            from org.allbinary.game.layer.GDWorldImage import GDWorldImage
            from javax.microedition.lcdui.Image import Image
            __class__._init_fields(self)
            self.layer = layer
            self.textured = not (java_predicate(texture, "isEmpty"))
            self.radius = radius
            side: int = (_jw if (_jw := radius * 2) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            self.tint = [0] * (((((side * side) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
            self.ray = [0] * (((((side * side) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
            width: int = 1
            height: int = 1
            source: list[int] = [-1]
            if not (java_predicate(texture, "isEmpty")):
                image: Image = GDWorldImage.load(texture)
                width = image.getWidth()
                height = image.getHeight()
                source = [0] * (((((width * height) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
                image.getRGB(source, 0, width, 0, 0, width, height)
            for i in range(0, GDLightMap.RAYS):
                self.dx.__setitem__(i, math.cos(float(i) * GDLightMap.ANGLE))
                self.dy.__setitem__(i, math.sin(float(i) * GDLightMap.ANGLE))
            for y in range(0, side):
                for x in range(0, side):
                    index: int = (_jw if (_jw := y * side + x) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                    distance: float = math.hypot((_jw if (_jw := x - radius) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (_jw if (_jw := y - radius) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
                    if distance >= float(radius):
                        continue
                    angle: float = math.atan2((_jw if (_jw := y - radius) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (_jw if (_jw := x - radius) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
                    self.ray.__setitem__(index, ((int(((_jw if (_jw := java_round(java_fdiv(angle, GDLightMap.ANGLE))) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000) & ((_jw if (_jw := GDLightMap.RAYS - 1) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)))) + 32768) % 65536 - 32768))
                    pixel: int = source[(java_idiv((_jw if (_jw := y * height) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), side)) * width + java_idiv((_jw if (_jw := x * width) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), side)]
                    strength: float = (1.0 - (distance / float(radius) if float(radius) else java_fdiv(distance, float(radius)))) * float(((_jw if (_jw := ((pixel) % 0x100000000) >> ((24) & 31)) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))) * float((pixel & 255)) / 65025.0
                    self.tint[index] = (((((java_d2i((float(red) * strength))) << ((16) & 31)) + 0x80000000) % 0x100000000 - 0x80000000)) | (((((java_d2i((float(green) * strength))) << ((8) & 31)) + 0x80000000) % 0x100000000 - 0x80000000)) | java_d2i((float(blue) * strength))
        

        def shadow(self, points: list[float]) -> None:
            x: int = self.layer.getXP()
            y: int = self.layer.getYP()
            for i in range(0, len(points), 2):
                j: int = java_irem(((_jw if (_jw := i + 2) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)), len(points))
                ax: float = points[i] - float(x)
                ay: float = points[i + 1] - float(y)
                ex: float = points[j] - points[i]
                ey: float = points[j + 1] - points[i + 1]
                cross: float = ax * ey - ay * ex
                for rayIndex in range(0, GDLightMap.RAYS):
                    determinant: float = self.dx[rayIndex] * ey - self.dy[rayIndex] * ex
                    if abs(determinant) < 0.000001:
                        continue
                    distance: float = (cross / determinant if determinant else java_fdiv(cross, determinant))
                    if distance < 0.0 or distance * distance >= self.reach[rayIndex]:
                        continue
                    position: float = ((ax * self.dy[rayIndex] - ay * self.dx[rayIndex]) / determinant if determinant else java_fdiv((ax * self.dy[rayIndex] - ay * self.dx[rayIndex]), determinant))
                    if position >= 0.0 and position <= 1.0:
                        self.reach[rayIndex] = distance * distance
    class Obstacle:
        _lock = threading.RLock()

        def _init_fields(self) -> None:
            if "layer" not in vars(self): self.layer: GDGameLayer = None
            if "vertices" not in vars(self): self.vertices: list[float] = None
            if "world" not in vars(self): self.world: list[float] = None
            if "width" not in vars(self): self.width: float = 0.0
            if "height" not in vars(self): self.height: float = 0.0
        

        def __init__(self, layer: GDGameLayer, width: float, height: float, vertices: list[float]) -> None:
            __class__._init_fields(self)
            self.layer = layer
            self.width = width
            self.height = height
            self.vertices = vertices
            self.world = [0.0] * (len(vertices))
        

        def update(self) -> None:
            angle: float = math.radians(self.layer.gdObject.Angle())
            cos: float = math.cos(angle)
            sin: float = math.sin(angle)
            w: int = self.layer.gdObject.width
            h: int = self.layer.gdObject.height
            for i in range(0, len(self.vertices), 2):
                x: float = ((self.vertices[i] / self.width if self.width else java_fdiv(self.vertices[i], self.width)) - 0.5) * float(w)
                y: float = ((self.vertices[i + 1] / self.height if self.height else java_fdiv(self.vertices[i + 1], self.height)) - 0.5) * float(h)
                self.world.__setitem__(i, self.layer.getXP() + float(w) * 0.5 + cos * x - sin * y)
                self.world.__setitem__(i + 1, self.layer.getYP() + float(h) * 0.5 + sin * x + cos * y)

    def _init_fields(self) -> None:
        from java.util.ArrayList import ArrayList
        self.lights: ArrayList[Light] = ArrayList()
        self.obstacles: ArrayList[Obstacle] = ArrayList()
        self.pixels: list[int] = [0] * (0)
        self.colors: list[int] = [0] * (0)
        if "width" not in vars(self): self.width: int = 0
        if "height" not in vars(self): self.height: int = 0
        if "ambient" not in vars(self): self.ambient: int = 0
        if "ready" not in vars(self): self.ready: bool = False

    def __init__(self) -> None:
        __class__._init_fields(self)
    

    def reset(self) -> None:
        with self._lock:
            return __class__.__dict__["_reset_unlocked"].__get__(self, __class__)()

    def _reset_unlocked(self) -> None:
        self.ready = False
        self.lights.clear()
        self.obstacles.clear()
        self.width = 0
    

    def initialized(self) -> bool:
        return self.width > 0
    

    def begin(self, width: int, height: int, red: int, green: int, blue: int) -> None:
        self.width = width
        self.height = height
        self.ambient = (((((red) << ((16) & 31)) + 0x80000000) % 0x100000000 - 0x80000000)) | (((((green) << ((8) & 31)) + 0x80000000) % 0x100000000 - 0x80000000)) | blue
        self.pixels = [0] * (((((width * height) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
        self.colors = [0] * (((((width * height) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
    

    # throws Exception
    def addLight(self, layers: BasicArrayList, radius: int, red: int, green: int, blue: int, texture: str) -> None:
        from org.allbinary.util.BasicArrayList import BasicArrayList
        i = 0
        while i < layers.size():
            layer: GDGameLayer = layers.get(i)
            if java_predicate(self.lights, "isEmpty"):
                layer.lightMap = self
            self.lights.add(GDLightMap.Light(layer, radius, red, green, blue, texture))
            i += 1
    

    def addObstacle(self, layers: BasicArrayList, width: float, height: float, points: list[float]) -> None:
        from org.allbinary.util.BasicArrayList import BasicArrayList
        i = 0
        while i < layers.size():
            self.obstacles.add(GDLightMap.Obstacle(layers.get(i), width, height, points))
            i += 1
    

    def finish(self) -> None:
        self.ready = True
    

    def paint(self, graphics: Graphics) -> None:
        with self._lock:
            return __class__.__dict__["_paint_unlocked"].__get__(self, __class__)(graphics)

    def _paint_unlocked(self, graphics: Graphics) -> None:
        from org.allbinary.game.layer.GDCameraProjection import GDCameraProjection
        from javax.microedition.lcdui.Graphics import Graphics
        if not (self.ready) or self.width == 0 or not (GDCameraProjection.getInstance().readFrame(graphics, self.pixels, self.width, self.height)):
            return
        Arrays.fill(self.colors, self.ambient)
        for obstacle in self.obstacles:
            obstacle.update()
        for light in self.lights:
            if not (java_predicate(light.layer, "isVisible")) or not (light.layer.sceneLayerVisible):
                continue
            radius: int = light.radius
            Arrays.fill(light.reach, (_jw if (_jw := radius * radius) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
            for obstacle in self.obstacles:
                if java_predicate(obstacle.layer, "isVisible") and obstacle.layer.sceneLayerVisible:
                    light.shadow(obstacle.world)
            cx: int = light.layer.getXP()
            cy: int = light.layer.getYP()
            angle: int = (light.layer.gdObject.Angle() if light.textured else 0)
            cos: float = math.cos(math.radians(angle))
            sin: float = math.sin(math.radians(angle))
            right: int = min((_jw if (_jw := cx + radius) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), self.width)
            bottom: int = min((_jw if (_jw := cy + radius) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), self.height)
            left: int = max(0, (_jw if (_jw := cx - radius) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
            for y in range(max(0, (_jw if (_jw := cy - radius) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)), bottom):
                dy: int = (_jw if (_jw := y - cy) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                index: int = (_jw if (_jw := y * self.width + left) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                sample: int = (_jw if (_jw := (dy + radius) * radius * 2 + left - cx + radius) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                x = left
                while x < right:
                    dx: int = (_jw if (_jw := x - cx) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                    rgb: int = 0
                    if angle == 0:
                        rgb = light.tint[sample]
                    else:
                        u: int = (_jw if (_jw := radius + (_jw if (_jw := java_round(float(dx) * cos + float(dy) * sin)) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                        v: int = (_jw if (_jw := radius + (_jw if (_jw := java_round(float(dy) * cos - float(dx) * sin)) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                        if u < 0 or v < 0 or u >= (_jw if (_jw := radius * 2) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000) or v >= (_jw if (_jw := radius * 2) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000):
                            x += 1; index += 1; sample += 1; continue
                        rgb = light.tint[v * radius * 2 + u]
                    if rgb == 0 or float((_jw if (_jw := dx * dx + dy * dy) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)) > light.reach[light.ray[sample]]:
                        x += 1; index += 1; sample += 1; continue
                    old: int = self.colors[index]
                    self.colors.__setitem__(index, (((((min(255, (_jw if (_jw := (int(old) >> (int(16) & 31)) + (int(rgb) >> (int(16) & 31))) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))) << ((16) & 31)) + 0x80000000) % 0x100000000 - 0x80000000)) | (((((min(255, ((int(old) >> (int(8) & 31)) & 255) + ((int(rgb) >> (int(8) & 31)) & 255))) << ((8) & 31)) + 0x80000000) % 0x100000000 - 0x80000000)) | min(255, (old & 255) + (rgb & 255)))
                    x += 1
                    index += 1
                    sample += 1
        for index in range(0, len(self.pixels)):
            pixel: int = self.pixels[index]
            color: int = self.colors[index]
            self.pixels[index] = (0xff000000 - 0x100000000) | ((((((java_idiv((_jw if (_jw := (int(pixel) >> (int(16) & 31) & 255) * (int(color) >> (int(16) & 31))) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 255))) << ((16) & 31)) + 0x80000000) % 0x100000000 - 0x80000000)) | ((((((java_idiv((int(pixel) >> (int(8) & 31) & 255) * (int(color) >> (int(8) & 31) & 255), 255))) << ((8) & 31)) + 0x80000000) % 0x100000000 - 0x80000000)) | java_idiv((pixel & 255) * (color & 255), 255)
        graphics.drawRGB(self.pixels, 0, self.width, 0, 0, self.width, self.height, False)
# from java.util.ArrayList import ArrayList
# from java.util.Arrays import Arrays
# from javax.microedition.lcdui.Graphics import Graphics
# from javax.microedition.lcdui.Image import Image
# from org.allbinary.util.BasicArrayList import BasicArrayList


def _GDLightMap_NONE() -> object:
    return GDLightMap()

lazy_static(GDLightMap, "NONE", _GDLightMap_NONE)

def _GDLightMap_ANGLE() -> object:
    return java_divide(2 * math.pi, GDLightMap.RAYS)

lazy_static(GDLightMap, "ANGLE", _GDLightMap_ANGLE)

