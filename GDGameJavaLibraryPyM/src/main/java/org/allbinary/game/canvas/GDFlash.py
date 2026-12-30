# Generated Code Do Not Modify
# package org.allbinary.game.canvas

from __future__ import annotations

import math
from java.lang.JavaRuntimeStatic import java_equals
from java.lang.JavaRuntimeStatic import java_predicate
from java.lang.JavaRuntimeStatic import java_divide
from java.lang.JavaRuntimeStatic import java_str, java_float_str, java_double_str, java_idiv, java_ldiv, java_irem, java_fdiv, java_frem, java_d2i, java_d2l, java_string_hash, java_compare_to, java_box_same, java_box_hash, java_unbox, java_round
from java.lang.JavaRuntimeStatic import java_substring, java_last_index_of, java_split, java_get_bytes, java_new_string, java_int_to_string
from java.lang.JavaRuntimeStatic import java_fmax, java_fmin
from java.lang.JavaRuntimeStatic import JavaSwitchBreak, JAVA_SWITCH_BREAK


# One running flash per behavior and object, advanced in layer time. 
class GDFlash:

    def _init_fields(self) -> None:
        if "kind" not in vars(self): self.kind: str = None
        if "halfPeriod" not in vars(self): self.halfPeriod: float = 0.0
        if "elapsed" not in vars(self): self.elapsed: int = 0
        if "duration" not in vars(self): self.duration: int = 0
        if "running_field" not in vars(self): self.running_field: bool = False
        if "original" not in vars(self): self.original: bool = False
        if "opacity" not in vars(self): self.opacity: float = 0.0
        if "target" not in vars(self): self.target: float = 0.0
        if "color" not in vars(self): self.color: BasicColor = None
        if "tint" not in vars(self): self.tint: BasicColor = None
        self.effect: str = ""
    

    def __init__(self, kind: str, period: float) -> None:
        __class__._init_fields(self)
        self.kind = kind
        self.halfPeriod = period
    

    def running(self) -> bool:
        return self.running_field
    

    def period_j0(self) -> float:
        return self.halfPeriod
    

    def period_j1(self, seconds: float) -> None:
        self.halfPeriod = java_fmax(0.001, seconds)

    def period(self, *args):
        implementation = __class__.__dict__.get("period_j" + str(len(args)))
        if implementation is not None: return implementation.__get__(self, __class__)(*args)
        return super().period(*args)
    

    # throws Exception
    def start(self, layer: GDGameLayer, state: GDInstructionState, seconds: float, tint: BasicColor, target: float, effect: str) -> None:
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        from org.allbinary.graphics.color.BasicColor import BasicColor
        if self.running_field and not (java_equals(self.effect, effect)):
            self.stop(layer, state)
        if not (self.running_field):
            self.color = layer.gdObject.basicColor
            self.opacity = layer.gdObject.opacity
            self.original = ((str(state.effects(layer).getOrDefault(effect, "false")).lower() == "true") if java_equals(self.kind, "FlashEffect") else java_predicate(layer, "isVisible"))
            self.running_field = True
            self.elapsed = 0
        self.tint = tint
        self.effect = effect
        self.target = java_fmax(0, java_fmin(255, target))
        self.duration = ((_jw if (_jw := self.elapsed + max(1, java_round(seconds * 1000.0))) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x8000000000000000) & 0xFFFFFFFFFFFFFFFF) - 0x8000000000000000) if seconds > 0.0 else 0)
        self.step(layer, state, 0)
    

    # throws Exception
    def stop(self, layer: GDGameLayer, state: GDInstructionState) -> None:
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        if self.running_field:
            self.running_field = False
            self.apply(layer, state, False, 0.0)
    

    # throws Exception
    def step(self, layer: GDGameLayer, state: GDInstructionState, delta: long) -> None:
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        if not (self.running_field):
            return
        self.elapsed = (_jw if (_jw := self.elapsed + delta) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x8000000000000000) & 0xFFFFFFFFFFFFFFFF) - 0x8000000000000000)
        if self.duration > 0 and self.elapsed >= self.duration:
            self.stop(layer, state)
            return
        phase: float = java_frem(java_fdiv(float(self.elapsed), java_fmax(1.0, 1000.0 * self.halfPeriod)), 2.0)
        t: float = (phase if phase <= 1.0 else 2.0 - phase)
        ease: float = (4.0 * t * t * t if t < 0.5 else 1.0 - 4.0 * (1.0 - t) * (1.0 - t) * (1.0 - t))
        self.apply(layer, state, phase < 1.0, ease)
    

    # throws Exception
    def apply(self, layer: GDGameLayer, state: GDInstructionState, on: bool, ease: float) -> None:
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        switch_value = self.kind
        try:
            if switch_value in ("Flash",):
                    layer.setVisible(on != self.original)
                    raise JAVA_SWITCH_BREAK
            elif switch_value in ("FlashColor",):
                    layer.gdObject.basicColor = (self.tint if on else self.color)
                    layer.setBasicColor(layer.gdObject.basicColor)
                    raise JAVA_SWITCH_BREAK
            elif switch_value in ("FlashOpacity",):
                    layer.gdObject.opacity = (self.opacity + (self.target - self.opacity) * ease)
                    layer.updateGDObject(0)
                    raise JAVA_SWITCH_BREAK
            elif switch_value in ("FlashEffect",):
                    state.effects(layer).put(self.effect, java_str(on != self.original))
                    raise JAVA_SWITCH_BREAK
        except JavaSwitchBreak:
            pass
# from org.allbinary.game.layer.GDGameLayer import GDGameLayer
# from org.allbinary.graphics.color.BasicColor import BasicColor


