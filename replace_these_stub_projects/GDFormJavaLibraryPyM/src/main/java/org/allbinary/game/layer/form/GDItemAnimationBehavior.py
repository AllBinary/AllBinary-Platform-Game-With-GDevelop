# Generated Code Do Not Modify
# package org.allbinary.game.layer.form

from __future__ import annotations

from java.lang.JavaRuntimeStatic import java_inherited_overloads
from java.lang.JavaRuntimeStatic import java_str, java_float_str, java_double_str, java_idiv, java_ldiv, java_irem, java_fdiv, java_frem, java_d2i, java_d2l, java_string_hash, java_compare_to, java_box_same, java_box_hash, java_unbox, java_round
from org.allbinary.game.layer.GDAnimationBehaviorBase import GDAnimationBehaviorBase


@java_inherited_overloads
class GDItemAnimationBehavior(GDAnimationBehaviorBase):
    def _java_defaults(self):
        vars(self).setdefault("gameKeyFactory", None)
        vars(self).setdefault("hasFocus_field", False)

    def _init_fields(self) -> None:
        from org.allbinary.game.input.GameKeyFactory import GameKeyFactory
        self.gameKeyFactory: GameKeyFactory = GameKeyFactory.getInstance()
        if "hasFocus_field" not in vars(self): self.hasFocus_field: bool = False

    def __init__(self) -> None:
        __class__._java_defaults(self)
        super().__init__()
        __class__._init_fields(self)
    

    def select(self, gameKey: GameKey, keyCode: int) -> int:
        from org.allbinary.game.input.GameKey import GameKey
        return 0
    

    def onMotionGestureEvent(self, motionGestureEvent: MotionGestureEvent) -> None:
        from org.allbinary.input.motion.gesture.observer.MotionGestureEvent import MotionGestureEvent
        pass
    

    def keyPressed(self, keyCode: int) -> None:
        pass
    

    def isFocusable(self) -> bool:
        return True
    

    def setFocus(self, hasFocus: bool) -> None:
        self.hasFocus_field = hasFocus
    

    def hasFocus(self) -> bool:
        return self.hasFocus_field
    

    def traverse(self, gameKeyCode: int, top: int, bottom: int, action: bool) -> int:
        return 0
# from org.allbinary.game.input.GameKey import GameKey
# from org.allbinary.game.input.GameKeyFactory import GameKeyFactory
# from org.allbinary.input.motion.gesture.observer.MotionGestureEvent import MotionGestureEvent


