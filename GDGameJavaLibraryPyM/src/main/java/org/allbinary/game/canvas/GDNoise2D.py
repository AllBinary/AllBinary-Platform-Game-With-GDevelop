# Generated Code Do Not Modify
# package org.allbinary.game.canvas

from __future__ import annotations

import math
import random as _java_random
from java.lang.JavaRuntimeStatic import java_divide
from java.lang.JavaRuntimeStatic import java_str, java_float_str, java_double_str, java_idiv, java_ldiv, java_irem, java_fdiv, java_frem, java_d2i, java_d2l, java_string_hash, java_compare_to, java_box_same, java_box_hash, java_unbox, java_round
from java.lang.JavaRuntimeStatic import java_fmax, java_fmin
from java.lang.JavaRuntimeStatic import lazy_static


# Scene-local 2D simplex noise for procedural terrain expressions. 
class GDNoise2D:
    SKEW: float = None
    UNSKEW: float = None
    X: list[int] = [1, -1, 1, -1, 1, -1, 1, -1, 0, 0, 0, 0]
    Y: list[int] = [1, 1, -1, -1, 0, 0, 0, 0, 1, -1, 1, -1]

    def _init_fields(self) -> None:
        self.permutation: list[int] = [0] * (256)
        if "seed_field" not in vars(self): self.seed_field: int = 0
    

    def __init__(self) -> None:
        __class__._init_fields(self)
        self.setSeed(0)
    

    def seed(self) -> int:
        return self.seed_field
    

    def setSeed(self, seed: int) -> None:
        self.seed_field = seed
        random: _java_random.Random = _java_random.Random(seed)
        for i in range(0, len(self.permutation)):
            j: int = random.randrange((_jw if (_jw := i + 1) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
            self.permutation[i] = self.permutation[j]
            self.permutation[j] = i
    

    def contribution(self, i: int, j: int, x: float, y: float) -> float:
        weight: float = 0.5 - x * x - y * y
        if weight <= 0.0:
            return 0.0
        gradient: int = java_irem(self.permutation[(i + self.permutation[j & 255]) & 255], len(GDNoise2D.X))
        square: float = weight * weight
        return square * square * (x * float(GDNoise2D.X[gradient]) + y * float(GDNoise2D.Y[gradient]))
    

    def value(self, x: float, y: float) -> float:
        skew: float = (x + y) * GDNoise2D.SKEW
        i: int = java_d2i(math.floor(x + skew))
        j: int = java_d2i(math.floor(y + skew))
        unskew: float = float(((_jw if (_jw := i + j) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))) * GDNoise2D.UNSKEW
        a: float = x - float(i) + unskew
        b: float = y - float(j) + unskew
        stepX: int = (1 if a > b else 0)
        stepY: int = (_jw if (_jw := 1 - stepX) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        far: float = 2.0 * GDNoise2D.UNSKEW - 1.0
        total: float = self.contribution(i, j, a, b) + self.contribution((_jw if (_jw := i + stepX) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (_jw if (_jw := j + stepY) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), a - float(stepX) + GDNoise2D.UNSKEW, b - float(stepY) + GDNoise2D.UNSKEW) + self.contribution((_jw if (_jw := i + 1) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (_jw if (_jw := j + 1) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), a + far, b + far)
        return java_fmax(-1.0, java_fmin(1.0, 70.0 * total))
# from java.util.Random import Random


def _GDNoise2D_SKEW() -> object:
    return (math.sqrt(3) - 1.0) / 2.0

lazy_static(GDNoise2D, "SKEW", _GDNoise2D_SKEW)

def _GDNoise2D_UNSKEW() -> object:
    return (3.0 - math.sqrt(3)) / 6.0

lazy_static(GDNoise2D, "UNSKEW", _GDNoise2D_UNSKEW)

