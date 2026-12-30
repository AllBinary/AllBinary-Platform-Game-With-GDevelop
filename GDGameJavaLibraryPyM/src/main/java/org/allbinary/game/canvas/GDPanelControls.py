# Generated Code Do Not Modify
# package org.allbinary.game.canvas

from __future__ import annotations

import math
from java.lang.JavaRuntimeStatic import java_divide
from java.lang.JavaRuntimeStatic import java_str, java_float_str, java_double_str, java_idiv, java_ldiv, java_irem, java_fdiv, java_frem, java_d2i, java_d2l, java_string_hash, java_compare_to, java_box_same, java_box_hash, java_unbox, java_round
from java.lang.JavaRuntimeStatic import java_fmax, java_fmin


# Translate panel slider limits and steps to the native 0..100 thumb position. 
class GDPanelControls:
    class Range:

        def _init_fields(self) -> None:
            if "min" not in vars(self): self.min: float = 0.0
            if "max" not in vars(self): self.max: float = 0.0
            if "step" not in vars(self): self.step: float = 0.0
            if "value" not in vars(self): self.value: float = 0.0
            if "percent" not in vars(self): self.percent: int = 0
        

        def __init__(self, min: float, max: float, step: float) -> None:
            __class__._init_fields(self)
            self.min = min
            self.max = max
            self.step = step
        

        def assign(self, layer: GDGameLayer, input: float) -> None:
            from org.allbinary.game.layer.GDGameLayer import GDGameLayer
            normalized: float = (self.min + float(java_round(((input - self.min) / self.step if self.step else java_fdiv((input - self.min), self.step)))) * self.step if self.step > 0.0 else input)
            self.value = __import__("builtins").max(self.min, __import__("builtins").min(self.max, normalized))
            self.percent = ((_jw if (_jw := java_round(java_fdiv((self.value - self.min) * 100.0, (self.max - self.min)))) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000) if self.max > self.min else 0)
            layer.setValue(self.percent)

    def _init_fields(self) -> None:
        from java.util.WeakHashMap import WeakHashMap
        self.values: WeakHashMap[GDGameLayer, Range] = WeakHashMap()
        self.pending: WeakHashMap[GDGameLayer, float] = WeakHashMap()

    def __init__(self) -> None:
        __class__._init_fields(self)
    

    def update(self, state: GDInstructionState, sliders: BasicArrayList, min: float, max: float, step: float, initial: float) -> None:
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        from org.allbinary.util.BasicArrayList import BasicArrayList
        i = 0
        while i < sliders.size():
            slider: GDGameLayer = sliders.get(i)
            if not (self.values.containsKey(slider)):
                range: Range = GDPanelControls.Range(min, max, step)
                self.values.put(slider, range)
                range.assign(slider, (self.pending.remove(slider) if self.pending.containsKey(slider) else initial))
            range: Range = self.values.get(slider)
            if not (state.enabled(slider, "PanelSpriteSlider")):
                if slider.Value() != range.percent:
                    slider.setValue(range.percent)
                i += 1; continue
            if state.pressing(slider):
                x: int = state.pressingX(slider)
                width: int = __import__("builtins").max(1, slider.getX2() - slider.getXP())
                range.assign(slider, min + java_divide((max - min) * (x - slider.getXP()), width))
            elif slider.Value() != range.percent:
                range.assign(slider, min + java_fdiv((max - min) * slider.Value(), 100.0))
            i += 1
    

    def set(self, layer: GDGameLayer, value: float) -> None:
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        if self.values.containsKey(layer):
            self.values.get(layer).assign(layer, value)
        else:
            self.pending.put(layer, value)
    

    def get(self, layer: GDGameLayer) -> float:
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        return (self.values.get(layer).value if self.values.containsKey(layer) else layer.Value())
    

    def reset(self) -> None:
        self.values.clear()
        self.pending.clear()
# from java.util.WeakHashMap import WeakHashMap
# from org.allbinary.game.layer.GDGameLayer import GDGameLayer
# from org.allbinary.util.BasicArrayList import BasicArrayList


