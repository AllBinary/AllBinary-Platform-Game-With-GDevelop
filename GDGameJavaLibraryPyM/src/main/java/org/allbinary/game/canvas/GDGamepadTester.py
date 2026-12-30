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


# Passive GamepadTester row. Only the local input adapter updates controller state. 
class GDGamepadTester:
    NONE: list[GDGamepadTester] = [None] * (0)
    CELL: int = 100
    MARKER: int = 16
    TRAVEL: int = 34
    WHITE: int = 0xffffff
    class Control:

        def _init_fields(self) -> None:
            if "name" not in vars(self): self.name: str = None
            if "frame" not in vars(self): self.frame: str = None
            if "button" not in vars(self): self.button: str = None
            if "x" not in vars(self): self.x: int = 0
            if "y" not in vars(self): self.y: int = 0
            if "image" not in vars(self): self.image: GDWorldImage = None
        

        def __init__(self, state: GDInstructionState, spec: list[str]) -> None:
            __class__._init_fields(self)
            self.name = spec[0]
            self.frame = spec[1]
            self.image = state.worldImage(spec[2])[0]
            self.x = java_d2i(float(spec[3]))
            self.y = java_d2i(float(spec[4]))
            if self.name.endswith("_Button"):
                self.button = java_substring(self.name, 0, (_jw if (_jw := len(self.name) - 7) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
            elif java_equals("LeftTrigger", self.name):
                self.button = "LT"
            elif java_equals("RightTrigger", self.name):
                self.button = "RT"
            else:
                self.button = self.name

    def _init_fields(self) -> None:
        from java.util.ArrayList import ArrayList
        if "state" not in vars(self): self.state: GDInstructionState = None
        self.controls: ArrayList[Control] = ArrayList()
        if "sceneWidth" not in vars(self): self.sceneWidth: int = 0
        if "sceneHeight" not in vars(self): self.sceneHeight: int = 0
        if "width" not in vars(self): self.width: int = 0
        if "height" not in vars(self): self.height: int = 0
        if "player" not in vars(self): self.player: int = 0
    

    def __init__(self, state: GDInstructionState, player: int, specs: list[list[str]], width: int, height: int, sceneWidth: int, sceneHeight: int) -> None:
        __class__._init_fields(self)
        self.state = state
        self.player = player
        self.width = width
        self.height = height
        self.sceneWidth = sceneWidth
        self.sceneHeight = sceneHeight
        for spec in specs:
            if len(spec) == 5 and not (java_predicate(spec[2], "isEmpty")):
                self.controls.add(GDGamepadTester.Control(state, spec))
    

    def connected(self) -> bool:
        return not (java_predicate(self.state.gamepadType(self.player), "isEmpty"))
    

    def direction(self) -> str:
        if self.state.buttonHeld(self.player, "Right"):
            return "Right"
        if self.state.buttonHeld(self.player, "Left"):
            return "Left"
        if self.state.buttonHeld(self.player, "Down"):
            return "Down"
        if self.state.buttonHeld(self.player, "Up"):
            return "Up"
        return "Default"
    

    def offset(self, right: bool, vertical: bool) -> int:
        return java_round(GDGamepadTester.TRAVEL * self.state.axisValue(self.player, ("Right" if right else "Left"), ("Vertical" if vertical else "Horizontal")))
    

    def draw(self, graphics: Graphics, control: Control, left: int, top: int, scale: float, alpha: int, direction: str) -> None:
        from javax.microedition.lcdui.Graphics import Graphics
        if java_equals("Dpad", control.name) and not (java_equals(direction, control.frame)):
            return
        down: bool = self.state.buttonHeld(self.player, control.button)
        x: int = control.x
        y: int = control.y
        w: int = GDGamepadTester.CELL
        h: int = GDGamepadTester.CELL
        if java_equals("Cursor", control.frame):
            right: bool = java_equals("RightStick", control.name)
            w = GDGamepadTester.MARKER
            h = GDGamepadTester.MARKER
            x = (_jw if (_jw := x + java_idiv(((_jw if (_jw := GDGamepadTester.CELL - w) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)), 2) + self.offset(right, False)) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            y = (_jw if (_jw := y + java_idiv(((_jw if (_jw := GDGamepadTester.CELL - h) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)), 2) + self.offset(right, True)) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        elif java_equals("Bar", control.frame):
            if not (down):
                return
            x = x + 14 if x <= 2147483633 else x - 4294967282
            y = y + 90 if y <= 2147483557 else y - 4294967206
            w = 72
            h = 6
        screenX: int = (_jw if (_jw := left + (_jw if (_jw := java_round(float(x) * scale)) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        screenY: int = (_jw if (_jw := top + (_jw if (_jw := java_round(float(y) * scale)) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        screenW: int = (_jw if (_jw := java_round(float(w) * scale)) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        screenH: int = (_jw if (_jw := java_round(float(h) * scale)) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        if down and not (java_equals("Bar", control.frame)):
            graphics.setColor((0xfff7bd53 - 0x100000000))
            graphics.fillRect(screenX, screenY, screenW, screenH)
        if alpha == 255 and screenW == control.image.getSource().getWidth() and screenH == control.image.getSource().getHeight():
            graphics.drawImage(control.image.getSource(), screenX, screenY, Graphics.LEFT | Graphics.TOP)
        else:
            control.image.draw(graphics, screenX, screenY, 0, screenW, screenH, ((((alpha) << ((24) & 31)) + 0x80000000) % 0x100000000 - 0x80000000) | GDGamepadTester.WHITE)
    

    def paint(self, graphics: Graphics, layer: GDGameLayer, x: int, y: int) -> None:
        from javax.microedition.lcdui.Font import Font
        from javax.microedition.lcdui.Graphics import Graphics
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        alpha: int = java_d2i(layer.gdObject.opacity)
        if alpha <= 0:
            return
        availableWidth: int = graphics.getClipWidth()
        availableHeight: int = graphics.getClipHeight()
        scale: float = (java_fmin(1.0, java_fmin((float(availableWidth) / float(self.sceneWidth) if float(self.sceneWidth) else java_fdiv(float(availableWidth), float(self.sceneWidth))), (float(availableHeight) / float(self.sceneHeight) if float(self.sceneHeight) else java_fdiv(float(availableHeight), float(self.sceneHeight))))) if self.sceneWidth > 0 and self.sceneHeight > 0 and availableWidth > 0 and availableHeight > 0 else 1)
        left: int = (_jw if (_jw := java_round(float(x) * scale)) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        top: int = (_jw if (_jw := java_round(float(y) * scale)) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        oldColor: int = graphics.getColor()
        oldFont: Font = graphics.getFont()
        try:
            online: bool = self.connected()
            graphics.setColor(((0xff404040 - 0x100000000) if online else (0xff292929 - 0x100000000)))
            graphics.fillRect(left, top, (_jw if (_jw := java_round(float(self.width) * scale)) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (_jw if (_jw := java_round(float(self.height) * scale)) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
            direction: str = self.direction()
            for control in self.controls:
                self.draw(graphics, control, left, top, scale, alpha, direction)
            center: int = (_jw if (_jw := left + (_jw if (_jw := java_round(65.0 * scale)) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            graphics.setColor(((0xffe4e4e4 - 0x100000000) if online else (0xff989898 - 0x100000000)))
            graphics.setFont(Font.getFont(Font.FACE_SYSTEM, Font.STYLE_BOLD, max(12, java_d2i((46.0 * scale)))))
            graphics.drawString("P" + str(self.player), center, (_jw if (_jw := top + java_d2i((53.0 * scale))) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), Graphics.HCENTER | Graphics.TOP)
            graphics.setFont(Font.getFont(Font.FACE_SYSTEM, Font.STYLE_PLAIN, max(9, java_d2i((16.0 * scale)))))
            graphics.drawString(("Connected" if online else "Disconnected"), center, (_jw if (_jw := top + java_d2i((123.0 * scale))) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), Graphics.HCENTER | Graphics.TOP)
        finally:
            graphics.setFont(oldFont)
            graphics.setColor(oldColor)
# from java.util.ArrayList import ArrayList
# from javax.microedition.lcdui.Font import Font
# from javax.microedition.lcdui.Graphics import Graphics
# from org.allbinary.game.layer.GDGameLayer import GDGameLayer
# from org.allbinary.game.layer.GDWorldImage import GDWorldImage


