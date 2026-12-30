# Generated Code Do Not Modify
# package org.allbinary.game.canvas

from __future__ import annotations

import math
from java.lang.JavaRuntimeStatic import java_equals
from java.lang.JavaRuntimeStatic import java_predicate
from java.lang.JavaRuntimeStatic import java_divide
from java.lang.JavaRuntimeStatic import java_str, java_float_str, java_double_str, java_idiv, java_ldiv, java_irem, java_fdiv, java_frem, java_d2i, java_d2l, java_string_hash, java_compare_to, java_box_same, java_box_hash, java_unbox, java_round
from java.lang.JavaRuntimeStatic import java_substring, java_last_index_of, java_split, java_get_bytes, java_new_string, java_int_to_string
from java.lang.JavaRuntimeStatic import java_index_of, java_trim, java_new_string, java_string_call, java_parse_int
from java.lang.JavaRuntimeStatic import java_fmax, java_fmin
from java.lang.JavaRuntimeStatic import lazy_static


# Local queued dialogue and choices. The event sheet owns the results of each choice. 
class GDDialogueBox:
    EMPTY: GDDialogueBox = None
    WIDTH: int = 0
    HEIGHT: int = 1
    BODY_LEFT: int = 2
    BODY_TOP: int = 3
    BODY_WIDTH: int = 4
    FULL_LEFT: int = 5
    BUTTON_WIDTH: int = 6
    BUTTON_HEIGHT: int = 7
    SIDE_MARGIN: int = 8
    MINIMUM_WIDTH: int = 9
    GAP: int = 10
    class Line:

        def _init_fields(self) -> None:
            if "speaker" not in vars(self): self.speaker: str = None
            if "body" not in vars(self): self.body: str = None
            if "portrait" not in vars(self): self.portrait: str = None
        

        def __init__(self, speaker: str, body: str, portrait: str) -> None:
            __class__._init_fields(self)
            self.speaker = speaker
            self.body = body
            self.portrait = portrait

    def _init_fields(self) -> None:
        from java.util.ArrayList import ArrayList
        self.lines: ArrayList[Line] = ArrayList()
        self.ids: ArrayList[str] = ArrayList()
        self.labels: ArrayList[str] = ArrayList()
        self.starts: ArrayList[int] = ArrayList()
        self.ends: ArrayList[int] = ArrayList()
        if "initialSpeed" not in vars(self): self.initialSpeed: float = 0.0
        if "openOnAdd" not in vars(self): self.openOnAdd: bool = False
        if "anywhere" not in vars(self): self.anywhere: bool = False
        if "initialPause" not in vars(self): self.initialPause: bool = False
        if "escape" not in vars(self): self.escape: bool = False
        if "initialPortrait" not in vars(self): self.initialPortrait: bool = False
        if "closeAtEnd" not in vars(self): self.closeAtEnd: bool = False
        if "controls" not in vars(self): self.controls: bool = False
        if "widthMode" not in vars(self): self.widthMode: str = None
        if "spacing" not in vars(self): self.spacing: int = 0
        if "style" not in vars(self): self.style: list[int] = None
        self.bounds: list[int] = [0] * (0)
        if "current" not in vars(self): self.current: int = 0
        if "focused" not in vars(self): self.focused: int = 0
        if "speed" not in vars(self): self.speed: float = 0.0
        if "revealed" not in vars(self): self.revealed: float = 0.0
        self.priorScale: float = 1.0
        if "open_field" not in vars(self): self.open_field: bool = False
        if "pause" not in vars(self): self.pause: bool = False
        if "portrait_field" not in vars(self): self.portrait_field: bool = False
        if "pendingClose" not in vars(self): self.pendingClose: bool = False
        if "layoutDirty" not in vars(self): self.layoutDirty: bool = False
        self.picked_field: str = ""
        self.inputFrame: int = -1
        self.openedFrame: int = -1
        self.pickedFrame: int = -1
        self.advancedFrame: int = -1
        self.typedFrame: int = -1
        self.finishedFrame: int = -1
    

    def __init__(self, speed: float, openOnAdd: bool, anywhere: bool, pause: bool, escape: bool, portrait: bool, closeAtEnd: bool, controls: bool, widthMode: str, spacing: int, style: list[int]) -> None:
        __class__._init_fields(self)
        self.initialSpeed = speed
        self.openOnAdd = openOnAdd
        self.anywhere = anywhere
        self.initialPause = pause
        self.escape = escape
        self.initialPortrait = portrait
        self.closeAtEnd = closeAtEnd
        self.controls = controls
        self.widthMode = widthMode
        self.spacing = spacing
        self.style = style
        self.reset()
    

    def reset(self) -> None:
        self.clear()
        self.open_field = False
        self.pause = self.initialPause
        self.portrait_field = self.initialPortrait
        self.speed = self.initialSpeed
        self.inputFrame = -1
        self.openedFrame = -1
        self.pickedFrame = -1
        self.finishedFrame = -1
        self.advancedFrame = -1
        self.typedFrame = -1
        self.picked_field = ""
    

    def clear(self) -> None:
        self.lines.clear()
        self.ids.clear()
        self.labels.clear()
        self.current = 0
        self.focused = 0
        self.revealed = 0.0
        self.layoutDirty = True
        self.bounds = [0] * (0)
    

    def setPause(self, state: GDInstructionState, pause: bool) -> None:
        if self.open_field and self.pause != pause:
            if pause:
                self.priorScale = state.timeScale
                state.timeScale = 0.0
            else:
                state.timeScale = self.priorScale
        self.pause = pause
    

    def setPortrait(self, portrait: bool) -> None:
        self.portrait_field = portrait
        self.layoutDirty = True
    

    def setSpeed(self, speed: float) -> None:
        self.speed = speed
        if speed <= 0.0:
            self.skip()
    

    def open(self, state: GDInstructionState) -> None:
        if not (self.open_field) and self.pause:
            self.priorScale = state.timeScale
            state.timeScale = 0.0
        self.open_field = True
        self.openedFrame = state.frameIndex()
        self.inputFrame = self.openedFrame
        self.pendingClose = False
        self.current = 0
        self.loadLine()
    

    def close(self, state: GDInstructionState) -> None:
        if self.open_field and self.pause:
            state.timeScale = self.priorScale
        self.open_field = False
        self.pendingClose = False
    

    def addLine(self, state: GDInstructionState, speaker: str, body: str, portrait: str, replace: bool) -> None:
        if replace:
            self.clear()
        self.lines.add(GDDialogueBox.Line(speaker, body, portrait))
        self.pendingClose = False
        if not (self.open_field) and (self.openOnAdd or replace):
            self.open(state)
        elif self.lines.size() == 1:
            self.loadLine()
    

    def addChoice(self, id: str, label: str) -> None:
        self.ids.add(id)
        self.labels.add(label)
        self.layoutDirty = True
    

    def loadLine(self) -> None:
        self.focused = 0
        self.revealed = 0.0
        self.layoutDirty = True
        if self.speed <= 0.0:
            self.skip()
    

    def skip(self) -> None:
        if self.current < self.lines.size():
            self.revealed = float(__import__("java.lang.JavaRuntimeStatic", fromlist=["java_length"]).java_length(self.lines.get(self.current).body))
    

    def typing(self) -> bool:
        return self.open_field and self.current < self.lines.size() and self.revealed < float(__import__("java.lang.JavaRuntimeStatic", fromlist=["java_length"]).java_length(self.lines.get(self.current).body))
    

    def waiting(self) -> bool:
        return self.open_field and not (self.typing()) and (_jw if (_jw := self.current + 1) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000) == self.lines.size() and not (java_predicate(self.ids, "isEmpty"))
    

    def isOpen(self) -> bool:
        return self.open_field
    

    def finished(self, frame: long) -> bool:
        return self.finishedFrame == frame
    

    def advanced(self, frame: long) -> bool:
        return self.advancedFrame == frame
    

    def typed(self, frame: long) -> bool:
        return self.typedFrame == frame
    

    def chose(self, frame: long) -> bool:
        return self.pickedFrame == frame
    

    def picked(self, frame: long) -> str:
        return (self.picked_field if self.chose(frame) else "")
    

    def focusedChoice(self) -> str:
        return (self.ids.get(self.focused) if self.waiting() else "")
    

    def speaker(self) -> str:
        return ("" if java_predicate(self.lines, "isEmpty") else self.lines.get(self.current).speaker)
    

    def portrait(self) -> str:
        return ("" if java_predicate(self.lines, "isEmpty") else self.lines.get(self.current).portrait)
    

    def lineIndex(self) -> int:
        return self.current
    

    def lineCount(self) -> int:
        return self.lines.size()
    

    def advance(self, state: GDInstructionState) -> None:
        if not (self.open_field) or java_predicate(self.lines, "isEmpty"):
            return
        if self.typing():
            self.skip()
        elif self.waiting():
            self.picked_field = self.ids.get(self.focused)
            self.pickedFrame = state.frameIndex()
            self.clear()
            self.pendingClose = self.closeAtEnd
        elif (_jw if (_jw := self.current + 1) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000) < self.lines.size():
            self.current = self.current + 1 if self.current != 2147483647 else -2147483648
            self.advancedFrame = state.frameIndex()
            self.loadLine()
        else:
            self.finishedFrame = state.frameIndex()
            self.clear()
            if self.closeAtEnd:
                self.close(state)
    

    def input(self, state: GDInstructionState, layer: GDGameLayer) -> None:
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        frame: int = state.frameIndex()
        if not (self.open_field) or self.inputFrame == frame:
            return
        self.inputFrame = frame
        if self.pendingClose:
            self.close(state)
            return
        if self.typing():
            before: int = java_d2i(self.revealed)
            self.revealed = java_fmin(__import__("java.lang.JavaRuntimeStatic", fromlist=["java_length"]).java_length(self.lines.get(self.current).body), self.revealed + self.speed * state.dialogueDelta)
            if java_d2i(self.revealed) > before:
                self.typedFrame = frame
        if not (self.controls) or not (java_predicate(layer, "isVisible")) or not (state.layerVisible(layer.gdObject.gdLayerName)) or (_jw if (_jw := frame - self.openedFrame) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x8000000000000000) & 0xFFFFFFFFFFFFFFFF) - 0x8000000000000000) < 2:
            return
        if self.escape and state.justPressed("Escape"):
            self.close(state)
            return
        if self.waiting():
            if len(self.bounds) != (_jw if (_jw := 2 + 4 * self.ids.size()) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000):
                self.choiceBounds(layer.getYP(), [0] * (0))
            hit: int = state.titleHit(layer, self.bounds)
            if hit >= 0:
                self.focused = hit
                self.advance(state)
                return
            if state.justPressed("Up") or state.justPressed("w"):
                self.focused = java_irem(((_jw if (_jw := self.focused + self.ids.size() - 1) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)), self.ids.size())
            elif state.justPressed("Down") or state.justPressed("s"):
                self.focused = java_irem(((_jw if (_jw := self.focused + 1) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)), self.ids.size())
        elif (java_predicate(state, "hasDialogueClick") if self.anywhere else state.clicked(layer)):
            self.advance(state)
            return
        if state.justPressed("Space") or state.justPressed("Return"):
            self.advance(state)
    

    def choiceBounds(self, originY: int, measured: list[int]) -> None:
        width: int = self.style[GDDialogueBox.WIDTH]
        height: int = self.style[GDDialogueBox.HEIGHT]
        margin: int = self.style[GDDialogueBox.SIDE_MARGIN]
        h: int = self.style[GDDialogueBox.BUTTON_HEIGHT]
        stack: int = (_jw if (_jw := self.ids.size() * (h + self.spacing) - self.spacing) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        gap: int = self.style[GDDialogueBox.GAP]
        top: int = ((_jw if (_jw := (_jw if (_jw := -stack) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000) - gap) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000) if originY >= (_jw if (_jw := stack + gap + 8) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000) else (_jw if (_jw := height + gap) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
        shape: list[int] = [0] * (((((2 + 4 * self.ids.size()) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
        shape[0] = width
        shape[1] = height
        widest: int = 0
        for label in measured:
            widest = max(widest, label)
        for i in range(0, self.ids.size()):
            w: int = self.style[GDDialogueBox.BUTTON_WIDTH]
            if i < len(measured) and self.widthMode.startswith("Fit to"):
                text: int = (measured[i] if java_equals(self.widthMode, "Fit to each label") else widest)
                w = min((_jw if (_jw := width - 2 * margin) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), max(self.style[GDDialogueBox.MINIMUM_WIDTH], (_jw if (_jw := text + h) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)))
            start: int = (_jw if (_jw := 2 + i * 4) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            shape[start] = (_jw if (_jw := width - margin - w) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            shape[start + 1] = (_jw if (_jw := top + i * (h + self.spacing)) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            shape[start + 2] = w
            shape[start + 3] = h
        self.bounds = shape
    

    def layoutBodyText(self, text: str, font: Font, width: int) -> None:
        from javax.microedition.lcdui.Font import Font
        self.starts.clear()
        self.ends.clear()
        first: int = 0
        while first < len(text):
            end: int = first
            space: int = -1
            while end < len(text) and text[end] != '\n':
                if end > first and font.stringWidth(java_substring(text, first, (_jw if (_jw := end + 1) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))) > width:
                    break
                if text[end] == ' ':
                    space = end
                end = end + 1 if end != 2147483647 else -2147483648
            if end < len(text) and text[end] != '\n' and space > first:
                end = space
            self.starts.add(first)
            self.ends.add(end)
            first = end
            while first < len(text) and text[first] == ' ':
                first = first + 1 if first != 2147483647 else -2147483648
            if first < len(text) and text[first] == '\n':
                first = first + 1 if first != 2147483647 else -2147483648
    

    def paint(self, graphics: Graphics, x: int, y: int, width: int, height: int) -> None:
        from org.allbinary.game.canvas.GDSettingsDialog import GDSettingsDialog
        from org.allbinary.game.canvas.GDSettingsDialog import GDSettingsDialog
        from org.allbinary.game.canvas.GDSettingsDialog import GDSettingsDialog
        from org.allbinary.game.canvas.GDSettingsDialog import GDSettingsDialog
        from org.allbinary.game.canvas.GDSettingsDialog import GDSettingsDialog
        from org.allbinary.game.canvas.GDSettingsDialog import GDSettingsDialog
        from org.allbinary.game.canvas.GDSettingsDialog import GDSettingsDialog
        from org.allbinary.game.canvas.GDSettingsDialog import GDSettingsDialog
        from org.allbinary.game.canvas.GDSettingsDialog import GDSettingsDialog
        from org.allbinary.game.canvas.GDSettingsDialog import GDSettingsDialog
        from javax.microedition.lcdui.Font import Font
        from javax.microedition.lcdui.Graphics import Graphics
        if not (self.open_field) or java_predicate(self.lines, "isEmpty") or width <= 0 or height <= 0:
            return
        line: Line = self.lines.get(self.current)
        previous: Font = graphics.getFont()
        color: int = graphics.getColor()
        sx: float = java_fdiv(float(width), float(self.style[GDDialogueBox.WIDTH]))
        sy: float = java_fdiv(float(height), float(self.style[GDDialogueBox.HEIGHT]))
        hasPortrait: bool = self.portrait_field and not (java_predicate(line.portrait, "isEmpty")) and self.style[GDDialogueBox.FULL_LEFT] < self.style[GDDialogueBox.BODY_LEFT]
        left: int = (self.style[GDDialogueBox.BODY_LEFT] if hasPortrait else self.style[GDDialogueBox.FULL_LEFT])
        textWidth: int = max(1, java_d2i((float(((_jw if (_jw := self.style[GDDialogueBox.BODY_WIDTH] + self.style[GDDialogueBox.BODY_LEFT] - left) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))) * sx)))
        top: int = (_jw if (_jw := y + java_d2i((float(self.style[GDDialogueBox.BODY_TOP]) * sy))) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        accent: int = (0x296451 if self.style[GDDialogueBox.WIDTH] > 800 else 0x246181)
        try:
            normal: Font = Font.getFont(Font.FACE_SYSTEM, Font.STYLE_PLAIN, max(10, java_idiv(height, 11)))
            bold: Font = Font.getFont(Font.FACE_SYSTEM, Font.STYLE_BOLD, max(10, java_idiv(height, 11)))
            if self.layoutDirty:
                self.layoutBodyText(line.body, normal, textWidth)
                widths: list[int] = [0] * (self.labels.size())
                for i in range(0, len(widths)):
                    widths[i] = java_d2i(math.ceil(java_fdiv(bold.stringWidth(self.labels.get(i)), sx)))
                self.choiceBounds(java_d2i(((float(y) / sy if sy else java_fdiv(float(y), sy)))), widths)
                self.layoutDirty = False
            GDSettingsDialog.box(graphics, x, (_jw if (_jw := y + java_idiv(height, 8)) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), width, java_idiv((_jw if (_jw := height * 7) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 8), accent)
            GDSettingsDialog.box(graphics, (_jw if (_jw := x + 4) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (_jw if (_jw := y + java_idiv(height, 8) + 4) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (_jw if (_jw := width - 8) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (_jw if (_jw := java_idiv((_jw if (_jw := height * 7) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 8) - 8) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 0x162338)
            graphics.setFont(bold)
            if not (java_predicate(line.speaker, "isEmpty")):
                plate: int = min(java_idiv((_jw if (_jw := width * 4) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 5), max(java_idiv(width, 4), bold.stringWidth(line.speaker) + 40))
                GDSettingsDialog.box(graphics, (_jw if (_jw := x + java_idiv(width, 16)) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), y, plate, java_idiv(height, 4), accent)
                GDSettingsDialog.center(graphics, line.speaker, (_jw if (_jw := x + java_idiv(width, 16) + java_idiv(plate, 2)) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (_jw if (_jw := y + java_idiv(height, 8)) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
            if hasPortrait:
                inset: int = (_jw if (_jw := x + java_d2i((float(self.style[GDDialogueBox.FULL_LEFT]) * sx))) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                size: int = (_jw if (_jw := java_d2i((float(((_jw if (_jw := left - self.style[GDDialogueBox.FULL_LEFT]) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))) * sx)) - 14) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                GDSettingsDialog.box(graphics, inset, top, size, size, accent)
                GDSettingsDialog.center(graphics, line.portrait, (_jw if (_jw := inset + java_idiv(size, 2)) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (_jw if (_jw := top + java_idiv(size, 2)) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
            graphics.setFont(normal)
            for i in range(0, self.starts.size()):
                start: int = self.starts.get(i)
                end: int = min(self.ends.get(i), java_d2i(self.revealed))
                if end <= start:
                    continue
                GDSettingsDialog.text(graphics, java_substring(line.body, start, end), (_jw if (_jw := x + java_d2i((float(left) * sx))) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), top + i * normal.getHeight() + java_divide(normal.getHeight(), 2), 0xffffff)
            if self.waiting():
                graphics.setFont(bold)
                for i in range(0, self.ids.size()):
                    start: int = (_jw if (_jw := 2 + 4 * i) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                    bx: int = (_jw if (_jw := x + java_d2i((float(self.bounds[start]) * sx))) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                    by: int = (_jw if (_jw := y + java_d2i((float(self.bounds[start + 1]) * sy))) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                    w: int = java_d2i((float(self.bounds[start + 2]) * sx))
                    h: int = java_d2i((float(self.bounds[start + 3]) * sy))
                    GDSettingsDialog.box(graphics, bx, by, w, h, (0x8c5b26 if i == self.focused else accent))
                    GDSettingsDialog.center(graphics, self.labels.get(i), (_jw if (_jw := bx + java_idiv(w, 2)) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (_jw if (_jw := by + java_idiv(h, 2)) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
            elif not (self.typing()):
                GDSettingsDialog.text(graphics, ">", (_jw if (_jw := x + width - 46) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (_jw if (_jw := y + height - 34) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 0xffdc84)
        finally:
            graphics.setFont(previous)
            graphics.setColor(color)
# from java.util.ArrayList import ArrayList
# from javax.microedition.lcdui.Font import Font
# from javax.microedition.lcdui.Graphics import Graphics
# from org.allbinary.game.layer.GDGameLayer import GDGameLayer


def _GDDialogueBox_EMPTY() -> object:
    return GDDialogueBox(0.0, False, False, False, False, False, False, False, "", 0, [0] * (0))

lazy_static(GDDialogueBox, "EMPTY", _GDDialogueBox_EMPTY)

