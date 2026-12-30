# Generated Code Do Not Modify
# package org.allbinary.game.canvas

from __future__ import annotations

import math
from java.lang.JavaBoxes import Character
from java.lang.JavaRuntimeStatic import java_predicate
from java.lang.JavaRuntimeStatic import java_divide
from java.lang.JavaRuntimeStatic import java_str, java_float_str, java_double_str, java_idiv, java_ldiv, java_irem, java_fdiv, java_frem, java_d2i, java_d2l, java_string_hash, java_compare_to, java_box_same, java_box_hash, java_unbox, java_round
from java.lang.JavaRuntimeStatic import java_substring, java_last_index_of, java_split, java_get_bytes, java_new_string, java_int_to_string
from java.lang.JavaRuntimeStatic import java_index_of, java_trim, java_new_string, java_string_call, java_parse_int
from java.lang.JavaRuntimeStatic import java_fmax, java_fmin
from java.lang.JavaRuntimeStatic import JavaSwitchBreak, JAVA_SWITCH_BREAK


# Local cubic SVG tracks sampled by arc length for the SpeedPathMovement behavior. 
class GDCurvePath:
    class Track:

        def _init_fields(self) -> None:
            from java.util.ArrayList import ArrayList
            self.points: ArrayList[list[float]] = ArrayList()
            if "length" not in vars(self): self.length: float = 0.0
            if "x" not in vars(self): self.x: float = 0.0
            if "y" not in vars(self): self.y: float = 0.0
            if "cx" not in vars(self): self.cx: float = 0.0
            if "cy" not in vars(self): self.cy: float = 0.0

        def __init__(self) -> None:
            __class__._init_fields(self)
        

        def add(self, x: float, y: float) -> None:
            if not (java_predicate(self.points, "isEmpty")):
                self.length += math.hypot(x - self.x, y - self.y)
            self.x = x
            self.y = y
            self.points.add([x, y, float(self.length)])
        

        def cubic(self, a: float, b: float, c: float, d: float, e: float, f: float) -> None:
            startX: float = self.x
            startY: float = self.y
            for i in range(1, 48 + 1):
                t: float = float(i) / 48.0
                u: float = 1.0 - t
                self.add(u * u * u * startX + 3.0 * u * u * t * a + 3.0 * u * t * t * c + t * t * t * e, u * u * u * startY + 3.0 * u * u * t * b + 3.0 * u * t * t * d + t * t * t * f)
            self.cx = c
            self.cy = d
        

        def parse(self, svg: str) -> None:
            index: int = 0
            mode: str = 'M'
            values: list[float] = [0.0] * (6)
            count: int = 0
            while index < len(svg):
                first: str = svg[index]
                if first.isspace() or first == ',':
                    index = index + 1 if index != 2147483647 else -2147483648
                    continue
                if first.isalpha():
                    mode = first
                    index = index + 1 if index != 2147483647 else -2147483648
                    if mode == 'z' or mode == 'Z':
                        self.add(self.points.get(0)[0], self.points.get(0)[1])
                    continue
                start: int = index
                if first == '-' or first == '+':
                    index = index + 1 if index != 2147483647 else -2147483648
                while index < len(svg) and svg[index].isdigit():
                    index = index + 1 if index != 2147483647 else -2147483648
                if index < len(svg) and svg[index] == '.':
                    index = index + 1 if index != 2147483647 else -2147483648
                    while index < len(svg) and svg[index].isdigit():
                        index = index + 1 if index != 2147483647 else -2147483648
                base: float = (((self.x if (count % 2 if count >= 0 else -(-count % 2)) == 0 else self.y)) if Character.isLowerCase(mode) else 0)
                values[((count := count + 1) - 1 if count < 1073741823 else ((count := count + 1) - 1 if count != 2147483647 else (count := -2147483648) + 4294967295))] = base + float(java_substring(svg, start, index))
                switch_value = mode.upper()
                try:
                    if switch_value in ('M', 'L'):
                            if count == 2:
                                self.add(values[0], values[1])
                                count = 0
                            raise JAVA_SWITCH_BREAK
                    elif switch_value in ('C',):
                            if count == 6:
                                self.cubic(values[0], values[1], values[2], values[3], values[4], values[5])
                                count = 0
                            raise JAVA_SWITCH_BREAK
                    elif switch_value in ('S',):
                            if count == 4:
                                self.cubic(2.0 * self.x - self.cx, 2.0 * self.y - self.cy, values[0], values[1], values[2], values[3])
                                count = 0
                            raise JAVA_SWITCH_BREAK
                    else:
                            raise ValueError("Unsupported SVG command " + mode)
                except JavaSwitchBreak:
                    pass
            if count != 0 or self.length == 0:
                raise ValueError("Incomplete SVG path")
    class Motion:

        def _init_fields(self) -> None:
            if "track" not in vars(self): self.track: Track = None
            if "x" not in vars(self): self.x: float = 0.0
            if "y" not in vars(self): self.y: float = 0.0
            if "repeat" not in vars(self): self.repeat: bool = False
            if "speed" not in vars(self): self.speed: float = 0.0
            if "target" not in vars(self): self.target: float = 0.0
            if "acceleration" not in vars(self): self.acceleration: float = 0.0
            if "offset" not in vars(self): self.offset: float = 0.0
            if "angle" not in vars(self): self.angle: float = 0.0
        

        def __init__(self, track: Track, layer: GDGameLayer, repeat: bool) -> None:
            from org.allbinary.game.layer.GDGameLayer import GDGameLayer
            __class__._init_fields(self)
            self.track = track
            self.x = layer.getXP() - track.points.get(0)[0]
            self.y = layer.getYP() - track.points.get(0)[1]
            self.repeat = repeat

    def _init_fields(self) -> None:
        from java.util.HashMap import HashMap
        from java.util.WeakHashMap import WeakHashMap
        self.paths: HashMap[str, Track] = HashMap()
        self.motions: WeakHashMap[GDGameLayer, Motion] = WeakHashMap()

    def __init__(self) -> None:
        __class__._init_fields(self)
    

    def create(self, name: str, svg: str) -> None:
        track: Track = GDCurvePath.Track()
        track.parse(svg)
        self.paths.put(name, track)
    

    def endpoint(self, name: str, horizontal: bool) -> float:
        if not (self.paths.containsKey(name)):
            return 0.0
        track: Track = self.paths.get(name)
        return (track.x if horizontal else track.y)
    

    def scale(self, name: str, x: float, y: float) -> None:
        result: Track = GDCurvePath.Track()
        for point in self.paths.get(name).points:
            result.add(x * point[0], y * point[1])
        self.paths.put(name, result)
    

    def assign(self, owner: GDGameLayer, name: str, repeat: bool) -> None:
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        self.motions.put(owner, GDCurvePath.Motion(self.paths.get(name), owner, repeat))
    

    def position(self, owner: GDGameLayer, offset: float) -> None:
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        if self.motions.containsKey(owner):
            self.motions.get(owner).offset = offset
    

    def accelerate(self, owner: GDGameLayer, target: float, amount: float) -> None:
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        if not (self.motions.containsKey(owner)):
            return
        motion: Motion = self.motions.get(owner)
        motion.target = target
        motion.acceleration = abs(amount)
    

    def speed(self, owner: GDGameLayer) -> float:
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        return (self.motions.get(owner).speed if self.motions.containsKey(owner) else 0)
    

    def angle(self, owner: GDGameLayer) -> float:
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        return (self.motions.get(owner).angle if self.motions.containsKey(owner) else 0)
    

    # throws Exception
    def step(self, layer: GDGameLayer, delta: long) -> None:
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        if not (self.motions.containsKey(layer)):
            return
        motion: Motion = self.motions.get(layer)
        change: float = motion.acceleration * float(delta) / 1000.0
        motion.speed += java_fmax(-change, java_fmin(change, motion.target - motion.speed))
        track: Track = motion.track
        motion.offset += motion.speed * float(delta) / 1000.0
        if motion.repeat:
            motion.offset -= math.floor(java_fdiv(motion.offset, float(track.length))) * float(track.length)
        else:
            motion.offset = java_fmax(0, java_fmin(track.length, motion.offset))
        high: int = (_jw if (_jw := track.points.size() - 1) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        low: int = 0
        while (_jw if (_jw := high - low) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000) > 1:
            middle: int = java_idiv(((_jw if (_jw := high + low) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)), 2)
            if track.points.get(middle)[2] < motion.offset:
                low = middle
            else:
                high = middle
        a: list[float] = track.points.get(low)
        b: list[float] = track.points.get(high)
        t: float = java_fdiv((motion.offset - a[2]), java_fmax(0.000001, b[2] - a[2]))
        motion.angle = math.degrees(math.atan2(b[1] - a[1], b[0] - a[0])) + float(((180 if motion.speed < 0.0 else 0)))
        if motion.angle < 0.0:
            motion.angle += 360.0
        layer.gdObject.setX((_jw if (_jw := java_round(motion.x + a[0] + (b[0] - a[0]) * t)) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
        layer.gdObject.setY((_jw if (_jw := java_round(motion.y + a[1] + (b[1] - a[1]) * t)) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
        layer.updatePosition()
# from java.util.ArrayList import ArrayList
# from java.util.HashMap import HashMap
# from java.util.WeakHashMap import WeakHashMap
# from org.allbinary.game.layer.GDGameLayer import GDGameLayer


