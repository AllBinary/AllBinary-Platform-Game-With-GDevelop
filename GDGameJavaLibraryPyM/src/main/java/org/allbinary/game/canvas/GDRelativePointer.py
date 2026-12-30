# Generated Code Do Not Modify
# package org.allbinary.game.canvas

from __future__ import annotations

from java.lang.JavaRuntimeStatic import java_str, java_float_str, java_double_str, java_idiv, java_ldiv, java_irem, java_fdiv, java_frem, java_d2i, java_d2l, java_string_hash, java_compare_to, java_box_same, java_box_hash, java_unbox, java_round


# Relative movement from the input already delivered to a scene. Never captures or warps the system cursor. 
class GDRelativePointer:
    DEFAULT_TOUCH_SPEED: float = 2.0

    def _init_fields(self) -> None:
        if "active_field" not in vars(self): self.active_field: bool = False
        if "contact" not in vars(self): self.contact: bool = False
        if "releaseWithContact" not in vars(self): self.releaseWithContact: bool = False
        if "contactId" not in vars(self): self.contactId: int = 0
        if "x" not in vars(self): self.x: int = 0
        if "y" not in vars(self): self.y: int = 0
        if "sampled" not in vars(self): self.sampled: bool = False
        if "dx" not in vars(self): self.dx: float = 0.0
        if "dy" not in vars(self): self.dy: float = 0.0
        self.touchSpeed: float = GDRelativePointer.DEFAULT_TOUCH_SPEED

    def __init__(self) -> None:
        __class__._init_fields(self)
    

    def active(self) -> bool:
        return self.active_field
    

    def request(self, mouseX: int, mouseY: int) -> None:
        if self.active_field:
            return
        self.active_field = True
        self.releaseWithContact = self.contact
        if not (self.contact):
            self.x = mouseX
            self.y = mouseY
        self.sampled = True
        self.dx = 0.0
        self.dy = 0.0
    

    def exit(self) -> None:
        self.active_field = False
        self.releaseWithContact = False
        self.dx = 0.0
        self.dy = 0.0
    

    def reset(self) -> None:
        self.exit()
        self.contact = False
        self.sampled = False
        self.touchSpeed = GDRelativePointer.DEFAULT_TOUCH_SPEED
    

    def pressed(self, id: int, point: GPoint) -> None:
        from org.allbinary.graphics.GPoint import GPoint
        if self.contact and self.contactId != id:
            return
        self.contact = True
        self.contactId = id
        self.x = point.getX()
        self.y = point.getY()
        self.sampled = True
    

    def moved(self, id: int, point: GPoint, ended: bool) -> None:
        from org.allbinary.graphics.GPoint import GPoint
        if not (self.contact) or id != self.contactId:
            return
        if self.active_field:
            self.dx += (point.getX() - self.x) * self.touchSpeed
            self.dy += (point.getY() - self.y) * self.touchSpeed
        self.x = point.getX()
        self.y = point.getY()
        self.sampled = True
        if ended:
            self.contact = False
            if self.releaseWithContact:
                self.exit()
    

    def hover(self, mouseX: int, mouseY: int) -> None:
        if not (self.active_field) or self.contact or self.sampled:
            return
        self.dx += float((_jw if (_jw := mouseX - self.x) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
        self.dy += float((_jw if (_jw := mouseY - self.y) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
        self.x = mouseX
        self.y = mouseY
        self.sampled = True
    

    def finishFrame(self) -> None:
        self.sampled = False
        self.dx = 0.0
        self.dy = 0.0
# from org.allbinary.graphics.GPoint import GPoint


