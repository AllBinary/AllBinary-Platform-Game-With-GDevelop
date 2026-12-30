# Generated Code Do Not Modify
# package org.allbinary.game.canvas

from __future__ import annotations

import math
from java.lang.JavaRuntimeStatic import java_str, java_float_str, java_double_str, java_idiv, java_ldiv, java_irem, java_fdiv, java_frem, java_d2i, java_d2l, java_string_hash, java_compare_to, java_box_same, java_box_hash, java_unbox, java_round
from java.lang.JavaRuntimeStatic import java_substring, java_last_index_of, java_split, java_get_bytes, java_new_string, java_int_to_string
from java.lang.JavaRuntimeStatic import java_index_of, java_trim, java_new_string, java_string_call, java_parse_int
from java.lang.JavaRuntimeStatic import java_fmax, java_fmin
from java.lang.JavaRuntimeStatic import lazy_static


# A vibration pattern alternates motor pulses and silent intervals, starting with a pulse. 
class GDDeviceVibration:
    output: Output = None
    platformInstalled: bool = False
    EMPTY: list[int] = [0] * (0)
    class Output:
        

        def vibrate(self, milliseconds: int) -> None:
            pass

    def _init_fields(self) -> None:
        self.pattern: list[int] = GDDeviceVibration.EMPTY
        if "index" not in vars(self): self.index: int = 0
        if "remaining" not in vars(self): self.remaining: int = 0
        if "pulseCount_field" not in vars(self): self.pulseCount_field: int = 0
        if "lastPulse_field" not in vars(self): self.lastPulse_field: int = 0

    def __init__(self) -> None:
        __class__._init_fields(self)
    

    @staticmethod
    def installPlatform(output: Output) -> None:
        GDDeviceVibration.output = output
        GDDeviceVibration.platformInstalled = True
    

    @staticmethod
    def installDisplay(output: Output) -> None:
        if not (GDDeviceVibration.platformInstalled):
            GDDeviceVibration.output = output
    

    def pulseCount(self) -> int:
        return self.pulseCount_field
    

    def lastPulse(self) -> int:
        return self.lastPulse_field
    

    def active(self) -> bool:
        return self.index < len(self.pattern)
    

    def stop(self) -> None:
        if self.active():
            GDDeviceVibration.output.vibrate(0)
        self.pattern = GDDeviceVibration.EMPTY
        self.index = 0
        self.remaining = 0
    

    def start(self, duration: int) -> None:
        self.stop()
        if duration > 0:
            self.play([duration])
    

    def startPattern(self, text: str) -> None:
        parts: list[str] = text.split(",", -1)
        values: list[int] = [0] * (len(parts))
        for i in range(0, len(parts)):
            try:
                values[i] = max(0, java_parse_int(java_trim(parts[i]), 10))
            except ValueError as invalid:
                return
        self.stop()
        self.play(values)
    

    def play(self, values: list[int]) -> None:
        self.pattern = values
        self.remaining = values[0]
        self.advance(0, True)
    

    def advance_j1(self, elapsed: long) -> None:
        if elapsed > 0:
            self.advance(elapsed, False)
    

    def advance_j2(self, elapsed: long, starting: bool) -> None:
        if not (self.active()):
            return
        previous: int = self.index
        delta: int = max(0, elapsed)
        while self.active() and delta >= self.remaining:
            delta = (_jw if (_jw := delta - self.remaining) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x8000000000000000) & 0xFFFFFFFFFFFFFFFF) - 0x8000000000000000)
            self.index = self.index + 1 if self.index != 2147483647 else -2147483648
            if self.active():
                self.remaining = self.pattern[self.index]
        if not (self.active()):
            return
        self.remaining = (_jw if (_jw := self.remaining - (_jw if (_jw := delta) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        if (self.index & 1) == 0 and (previous != self.index or starting):
            self.pulseCount_field = self.pulseCount_field + 1 if self.pulseCount_field != 2147483647 else -2147483648
            self.lastPulse_field = self.pattern[self.index]
            GDDeviceVibration.output.vibrate(self.remaining)

    def advance(self, *args):
        implementation = __class__.__dict__.get("advance_j" + str(len(args)))
        if implementation is not None: return implementation.__get__(self, __class__)(*args)
        return super().advance(*args)


def _GDDeviceVibration_output() -> object:
    return GDDeviceVibration.Output()

lazy_static(GDDeviceVibration, "output", _GDDeviceVibration_output)

