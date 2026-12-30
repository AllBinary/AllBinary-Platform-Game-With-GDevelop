# Generated Code Do Not Modify
# package org.allbinary.game.layer

from __future__ import annotations

import math
import random
from java.lang.JavaRuntimeStatic import java_predicate
from java.lang.JavaRuntimeStatic import java_divide
from java.lang.JavaRuntimeStatic import java_str, java_float_str, java_double_str, java_idiv, java_ldiv, java_irem, java_fdiv, java_frem, java_d2i, java_d2l, java_string_hash, java_compare_to, java_box_same, java_box_hash, java_unbox, java_round
from java.lang.JavaRuntimeStatic import java_fmax, java_fmin


# Software particles in scene coordinates. Active particles occupy the start of the array. 
class GDParticleEmitter:
    class Particle:

        def _init_fields(self) -> None:
            if "x" not in vars(self): self.x: float = 0.0
            if "y" not in vars(self): self.y: float = 0.0
            if "vx" not in vars(self): self.vx: float = 0.0
            if "vy" not in vars(self): self.vy: float = 0.0
            if "age" not in vars(self): self.age: float = 0.0
            if "life" not in vars(self): self.life: float = 0.0
            if "spin" not in vars(self): self.spin: float = 0.0
            if "bearing" not in vars(self): self.bearing: float = 0.0

        def __init__(self) -> None:
            __class__._init_fields(self)

    def _init_fields(self) -> None:
        if "particles" not in vars(self): self.particles: list[Particle] = None
        self.random: random.Random = random.Random()
        if "count" not in vars(self): self.count: int = 0
        if "remaining" not in vars(self): self.remaining: int = 0
        if "credit" not in vars(self): self.credit: float = 0.0
        if "flow" not in vars(self): self.flow: float = 0.0
        if "autoDestroy" not in vars(self): self.autoDestroy: bool = False
        if "radius" not in vars(self): self.radius: float = 0.0
        if "angle" not in vars(self): self.angle: float = 0.0
        if "arc" not in vars(self): self.arc: float = 0.0
        if "force" not in vars(self): self.force: float = 0.0
        if "forceRange" not in vars(self): self.forceRange: float = 0.0
        if "lifetime" not in vars(self): self.lifetime: float = 0.0
        if "lifeRange" not in vars(self): self.lifeRange: float = 0.0
        if "gravityX" not in vars(self): self.gravityX: float = 0.0
        if "gravityY" not in vars(self): self.gravityY: float = 0.0
        if "start" not in vars(self): self.start: list[int] = None
        if "end" not in vars(self): self.end: list[int] = None
        if "additive" not in vars(self): self.additive: bool = False
        if "line" not in vars(self): self.line: bool = False
        if "width" not in vars(self): self.width: float = 0.0
        if "height" not in vars(self): self.height: float = 0.0
        if "initialSize" not in vars(self): self.initialSize: float = 0.0
        if "sizeChange" not in vars(self): self.sizeChange: float = 0.0
        self.texture: list[int] = [-1]
        self.textureWidth: int = 1
        self.textureHeight: int = 1
        self.pixels: list[int] = [0] * (0)
        if "disk" not in vars(self): self.disk: bool = False
        if "minSpin" not in vars(self): self.minSpin: float = 0.0
        if "spinRange" not in vars(self): self.spinRange: float = 0.0
    

    def __init__(self, capacity: int, tank: int, flow: float, autoDestroy: bool, radius: float, fromAngle: float, toAngle: float, minForce: float, maxForce: float, minLife: float, maxLife: float, gravityX: float, gravityY: float, start: list[int], end: list[int], additive: bool, line: bool, width: float, height: float, initialSize: float, finalSize: float, resource: str) -> None:
        from org.allbinary.game.layer.GDWorldImage import GDWorldImage
        from javax.microedition.lcdui.Image import Image
        __class__._init_fields(self)
        self.particles = [None] * (max(1, capacity))
        self.flow = flow
        self.autoDestroy = autoDestroy
        self.radius = radius
        self.angle = fromAngle
        self.arc = toAngle - fromAngle
        self.force = minForce
        self.forceRange = maxForce - minForce
        self.lifetime = minLife
        self.lifeRange = maxLife - minLife
        self.gravityX = gravityX
        self.gravityY = gravityY
        self.start = start
        self.end = end
        self.additive = additive
        self.line = line
        self.width = width
        self.height = height
        self.initialSize = initialSize * 0.01
        self.sizeChange = (finalSize - initialSize) * 0.01
        if not (line) and not (java_predicate(resource, "isEmpty")):
            image: Image = GDWorldImage.load(resource)
            self.textureWidth = image.getWidth()
            self.textureHeight = image.getHeight()
            self.texture = [0] * (((((self.textureWidth * self.textureHeight) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
            image.getRGB(self.texture, 0, self.textureWidth, 0, 0, self.textureWidth, self.textureHeight)
        self.remaining = tank
    

    def configureRendering(self, disk: bool, minSpin: float, maxSpin: float) -> None:
        self.disk = disk
        self.minSpin = math.radians(minSpin)
        self.spinRange = math.radians(maxSpin - minSpin)
    

    def size(self) -> int:
        return self.count
    

    def emit(self) -> None:
        if self.particles[self.count] is None:
            self.particles.__setitem__(self.count, GDParticleEmitter.Particle())
        particle: Particle = self.particles[(setattr(self, "count", _jo0 + 1 if (_jo0 := self.count) < 1073741823 else (_jo0 + 1 if _jo0 != 2147483647 else -2147483648)) or _jo0)]
        direction: float = math.radians(self.angle + self.arc * self.random.random())
        speed: float = self.force + self.forceRange * self.random.random()
        distance: float = self.radius * math.sqrt(self.random.random())
        bearing: float = self.random.random() * 2.0 * math.pi
        particle.x = distance * math.cos(bearing)
        particle.y = distance * math.sin(bearing)
        particle.vx = speed * math.cos(direction)
        particle.vy = speed * math.sin(direction)
        particle.age = 0.0
        particle.spin = self.minSpin + self.spinRange * self.random.random()
        particle.bearing = direction
        particle.life = java_fmax(0.001, self.lifetime + self.lifeRange * self.random.random())
        if self.remaining > 0:
            self.remaining = self.remaining - 1 if self.remaining != -2147483648 else 2147483647
    

    def step(self, elapsed: long) -> bool:
        seconds: float = float(elapsed) * 0.001
        for i in range((_jw if (_jw := self.count - 1) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 0 - 1, -1):
            particle: Particle = self.particles[i]
            particle.age += seconds
            if particle.age >= particle.life:
                self.particles.__setitem__(i, self.particles[(setattr(self, "count", (_jv1 := self.count - 1 if self.count > -1073741823 else (self.count - 1 if self.count != -2147483648 else 2147483647))) or _jv1)])
                self.particles[self.count] = particle
                continue
            particle.x += (particle.vx + self.gravityX * seconds * 0.5) * seconds
            particle.y += (particle.vy + self.gravityY * seconds * 0.5) * seconds
            particle.vx += self.gravityX * seconds
            particle.vy += self.gravityY * seconds
        self.credit += (len(self.particles) if self.flow < 0.0 else self.flow * seconds)
        requested: int = java_d2i(self.credit)
        self.credit -= float(requested)
        i = 0
        while i < requested and self.remaining != 0 and self.count < len(self.particles):
            self.emit()
            i += 1
        return self.autoDestroy and self.remaining == 0 and self.count == 0
    

    def channel(self, index: int, t: float) -> int:
        return max(0, min(255, java_d2i((float(self.start[index]) + float(((_jw if (_jw := self.end[index] - self.start[index]) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))) * t))))
    

    def blend(self, index: int, alpha: int, red: int, green: int, blue: int) -> None:
        if alpha == 0:
            return
        previous: int = self.pixels[index]
        weight: int = (255 if self.additive else (_jw if (_jw := 255 - alpha) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
        a: int = min(255, (_jw if (_jw := alpha + java_idiv((_jw if (_jw := ((_jw if (_jw := ((previous) % 0x100000000) >> ((24) & 31)) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)) * weight) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 255)) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
        r: int = min(255, java_idiv(((_jw if (_jw := red * alpha + (((_jw if (_jw := ((previous) % 0x100000000) >> ((16) & 31)) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)) & 255) * weight) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)), 255))
        g: int = min(255, java_idiv(((_jw if (_jw := green * alpha + (((_jw if (_jw := ((previous) % 0x100000000) >> ((8) & 31)) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)) & 255) * weight) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)), 255))
        b: int = min(255, java_idiv(((_jw if (_jw := blue * alpha + (previous & 255) * weight) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)), 255))
        self.pixels[index] = (((((a) << ((24) & 31)) + 0x80000000) % 0x100000000 - 0x80000000)) | (((((r) << ((16) & 31)) + 0x80000000) % 0x100000000 - 0x80000000)) | (((((g) << ((8) & 31)) + 0x80000000) % 0x100000000 - 0x80000000)) | b
    

    def paint(self, graphics: Graphics, x: int, y: int) -> None:
        from javax.microedition.lcdui.Graphics import Graphics
        if self.count == 0:
            return
        left: int = 2147483647
        top: int = 2147483647
        right: int = -2147483648
        bottom: int = -2147483648
        pad: int = (_jw if (_jw := 2 + java_d2i(math.ceil((self.width + self.height) * java_fmax(self.initialSize, self.initialSize + self.sizeChange)))) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        for i in range(0, self.count):
            p: Particle = self.particles[i]
            left = min(left, (_jw if (_jw := java_d2i(p.x) - pad) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
            right = max(right, (_jw if (_jw := java_d2i(p.x) + pad) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
            top = min(top, (_jw if (_jw := java_d2i(p.y) - pad) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
            bottom = max(bottom, (_jw if (_jw := java_d2i(p.y) + pad) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
        left = max(left, graphics.getClipX() - x)
        top = max(top, graphics.getClipY() - y)
        right = min(right, graphics.getClipX() + graphics.getClipWidth() - x)
        bottom = min(bottom, graphics.getClipY() + graphics.getClipHeight() - y)
        stride: int = (_jw if (_jw := right - left) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        rows: int = (_jw if (_jw := bottom - top) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        if stride <= 0 or rows <= 0:
            return
        length: int = (_jw if (_jw := stride * rows) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        if len(self.pixels) < length:
            self.pixels = [0] * (((((length + java_idiv(length, 4)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
        Arrays.fill(self.pixels, 0, length, 0)
        for i in range(0, self.count):
            p: Particle = self.particles[i]
            t: float = java_fdiv(p.age, p.life)
            alpha: int = self.channel(3, t)
            red: int = self.channel(0, t)
            green: int = self.channel(1, t)
            blue: int = self.channel(2, t)
            scale: float = self.initialSize + t * self.sizeChange
            w: int = max(1, (_jw if (_jw := java_round(self.width * scale)) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
            h: int = max(1, (_jw if (_jw := java_round(self.height * scale)) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
            cx: int = (_jw if (_jw := (_jw if (_jw := java_round(p.x)) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000) - left) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            cy: int = (_jw if (_jw := (_jw if (_jw := java_round(p.y)) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000) - top) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            if self.disk:
                for dy in range(max((_jw if (_jw := -w) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (_jw if (_jw := -cy) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)), min(w, (_jw if (_jw := rows - 1 - cy) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)) + 1):
                    extent: int = java_d2i(math.sqrt(float(w) * float(w) - dy * dy))
                    for dx in range(max((_jw if (_jw := -extent) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (_jw if (_jw := -cx) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)), min(extent, (_jw if (_jw := stride - 1 - cx) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)) + 1):
                        self.blend((float(cy) + dy) * float(stride) + float(cx) + dx, alpha, red, green, blue)
            elif self.line:
                direction: float = (math.atan2(p.vy, p.vx) if p.spin == 0.0 and (p.vx != 0.0 or p.vy != 0.0) else p.bearing + p.age * p.spin)
                cos: float = math.cos(direction)
                sin: float = math.sin(direction)
                for j in range(java_idiv((_jw if (_jw := -w) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 2), (_jw if (_jw := w - java_idiv(w, 2)) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)):
                    for k in range(java_idiv((_jw if (_jw := -h) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 2), (_jw if (_jw := h - java_idiv(h, 2)) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)):
                        px: int = (_jw if (_jw := cx + (_jw if (_jw := java_round(cos * float(j) - sin * float(k))) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                        py: int = (_jw if (_jw := cy + (_jw if (_jw := java_round(sin * float(j) + cos * float(k))) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                        if px >= 0 and py >= 0 and px < stride and py < rows:
                            self.blend((_jw if (_jw := py * stride + px) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), alpha, red, green, blue)
            elif p.spin != 0.0:
                cos: float = math.cos(p.age * p.spin)
                sin: float = math.sin(p.age * p.spin)
                radius: int = java_d2i(math.ceil(java_divide(math.hypot(w, h), 2)))
                for py in range(max(0, (_jw if (_jw := cy - radius) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)), min(rows, (_jw if (_jw := cy + radius) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))):
                    for px in range(max(0, (_jw if (_jw := cx - radius) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)), min(stride, (_jw if (_jw := cx + radius) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))):
                        dx: float = float((_jw if (_jw := px - cx) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)) + 0.5
                        dy: float = float((_jw if (_jw := py - cy) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)) + 0.5
                        sx: int = java_d2i(math.floor((0.5 + ((dx * cos + dy * sin) / float(w) if float(w) else java_fdiv((dx * cos + dy * sin), float(w)))) * float(self.textureWidth)))
                        sy: int = java_d2i(math.floor((0.5 + ((dy * cos - dx * sin) / float(h) if float(h) else java_fdiv((dy * cos - dx * sin), float(h)))) * float(self.textureHeight)))
                        if sx < 0 or sy < 0 or sx >= self.textureWidth or sy >= self.textureHeight:
                            continue
                        sample: int = self.texture[sy * self.textureWidth + sx]
                        self.blend((_jw if (_jw := py * stride + px) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), java_idiv((_jw if (_jw := alpha * ((_jw if (_jw := ((sample) % 0x100000000) >> ((24) & 31)) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 255), java_idiv((_jw if (_jw := red * (((_jw if (_jw := ((sample) % 0x100000000) >> ((16) & 31)) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)) & 255)) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 255), java_idiv((_jw if (_jw := green * (((_jw if (_jw := ((sample) % 0x100000000) >> ((8) & 31)) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)) & 255)) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 255), java_idiv((_jw if (_jw := blue * (sample & 255)) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 255))
            else:
                ox: int = (_jw if (_jw := cx - java_idiv(w, 2)) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                oy: int = (_jw if (_jw := cy - java_idiv(h, 2)) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                for py in range(max(0, oy), min(rows, (_jw if (_jw := oy + h) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))):
                    sy: int = java_idiv((_jw if (_jw := (py - oy) * self.textureHeight) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), h)
                    for px in range(max(0, ox), min(stride, (_jw if (_jw := ox + w) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))):
                        sample: int = self.texture[sy * self.textureWidth + java_idiv((_jw if (_jw := (px - ox) * self.textureWidth) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), w)]
                        self.blend((_jw if (_jw := py * stride + px) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), java_idiv((_jw if (_jw := alpha * ((_jw if (_jw := ((sample) % 0x100000000) >> ((24) & 31)) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 255), java_idiv((_jw if (_jw := red * (((_jw if (_jw := ((sample) % 0x100000000) >> ((16) & 31)) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)) & 255)) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 255), java_idiv((_jw if (_jw := green * (((_jw if (_jw := ((sample) % 0x100000000) >> ((8) & 31)) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)) & 255)) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 255), java_idiv((_jw if (_jw := blue * (sample & 255)) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 255))
        for i in range(0, length):
            pixel: int = self.pixels[i]
            alpha: int = (_jw if (_jw := ((pixel) % 0x100000000) >> ((24) & 31)) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            if alpha > 0 and alpha < 255:
                self.pixels[i] = (((((alpha) << ((24) & 31)) + 0x80000000) % 0x100000000 - 0x80000000)) | ((((((java_idiv((((_jw if (_jw := ((pixel) % 0x100000000) >> ((16) & 31)) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)) & 255) * 255, alpha))) << ((16) & 31)) + 0x80000000) % 0x100000000 - 0x80000000)) | ((((((java_idiv((((_jw if (_jw := ((pixel) % 0x100000000) >> ((8) & 31)) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)) & 255) * 255, alpha))) << ((8) & 31)) + 0x80000000) % 0x100000000 - 0x80000000)) | (java_idiv((pixel & 255) * 255, alpha))
        graphics.drawRGB(self.pixels, 0, stride, (_jw if (_jw := x + left) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (_jw if (_jw := y + top) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), stride, rows, True)
# from java.util.Arrays import Arrays
# from java.util.Random import Random
# from javax.microedition.lcdui.Graphics import Graphics
# from javax.microedition.lcdui.Image import Image


