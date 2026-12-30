# Generated Code Do Not Modify
# package org.allbinary.game.layout

from __future__ import annotations

import math
from java.lang.JavaRuntimeStatic import java_divide
from java.lang.JavaRuntimeStatic import java_str, java_float_str, java_double_str, java_idiv, java_ldiv, java_irem, java_fdiv, java_frem, java_d2i, java_d2l, java_string_hash, java_compare_to, java_box_same, java_box_hash, java_unbox, java_round
from java.lang.JavaRuntimeStatic import java_fmax, java_fmin
from java.lang.JavaRuntimeStatic import lazy_static


# Playback clock for an imported silent clip with equally sized strips of video frames. 
class GDVideoTimeline:
    EMPTY: GDVideoTimeline = None

    def _init_fields(self) -> None:
        if "frames" not in vars(self): self.frames: int = 0
        if "stripSize" not in vars(self): self.stripSize: int = 0
        if "rate" not in vars(self): self.rate: float = 0.0
        if "time_field" not in vars(self): self.time_field: float = 0.0
        if "playing_field" not in vars(self): self.playing_field: bool = False
        if "loop_field" not in vars(self): self.loop_field: bool = False
        if "muted_field" not in vars(self): self.muted_field: bool = False
        if "toggleHeld" not in vars(self): self.toggleHeld: bool = False
        if "playingAtToggle" not in vars(self): self.playingAtToggle: bool = False
        if "volume_field" not in vars(self): self.volume_field: float = 0.0
    

    def __init__(self, frames: int, stripSize: int, rate: float, loop: bool, volume: float) -> None:
        __class__._init_fields(self)
        if frames < 0 or stripSize < 1 or not (rate > 0.0):
            raise ValueError("Invalid video dimensions")
        self.frames = frames
        self.stripSize = stripSize
        self.rate = rate
        self.loop_field = loop
        self.volume_field = java_fmax(0, java_fmin(100, volume))
    

    def toggleRequested(self, down: bool) -> bool:
        edge: bool = down and not (self.toggleHeld) and self.frames > 0
        if edge:
            self.playingAtToggle = self.playing_field
        self.toggleHeld = down and self.frames > 0
        return edge
    

    def play(self) -> None:
        if self.frames == 0:
            return
        if self.time_field >= self.duration():
            self.time_field = 0.0
        self.playing_field = True
    

    def pause(self) -> None:
        self.playing_field = False
    

    def playing(self) -> bool:
        return self.playing_field
    

    def wasPlaying(self) -> bool:
        return self.playingAtToggle
    

    def looping(self) -> bool:
        return self.loop_field
    

    def muted(self) -> bool:
        return self.muted_field
    

    def loop(self, enabled: bool) -> None:
        if self.frames > 0:
            self.loop_field = enabled
    

    def mute(self, enabled: bool) -> None:
        if self.frames > 0:
            self.muted_field = enabled
    

    def volume_j1(self, value: float) -> None:
        if self.frames > 0:
            self.volume_field = java_fmax(0, java_fmin(100, value))
    

    def volume_j0(self) -> float:
        return self.volume_field

    def volume(self, *args):
        implementation = __class__.__dict__.get("volume_j" + str(len(args)))
        if implementation is not None: return implementation.__get__(self, __class__)(*args)
        return super().volume(*args)
    

    def duration(self) -> float:
        return (float(self.frames) / self.rate if self.rate else java_fdiv(float(self.frames), self.rate))
    

    def time(self) -> float:
        return self.time_field
    

    def seek(self, seconds: float) -> None:
        if self.frames > 0 and not (math.isnan(seconds)):
            self.time_field = java_fmax(0, java_fmin(self.duration(), seconds))
    

    def advance(self, milliseconds: long) -> None:
        if not (self.playing_field) or milliseconds <= 0:
            return
        self.time_field += float(milliseconds) * 0.001
        if self.time_field >= self.duration():
            if self.loop_field:
                self.time_field %= self.duration()
            else:
                self.time_field = self.duration()
                self.playing_field = False
    

    def frame(self) -> int:
        return max(0, min((_jw if (_jw := self.frames - 1) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), java_d2i((self.time_field * self.rate))))
    

    def strip(self) -> int:
        return java_idiv(self.frame(), self.stripSize)
    

    def offset(self) -> int:
        return java_irem(self.frame(), self.stripSize)


def _GDVideoTimeline_EMPTY() -> object:
    return GDVideoTimeline(0, 1, 1.0, False, 0.0)

lazy_static(GDVideoTimeline, "EMPTY", _GDVideoTimeline_EMPTY)

