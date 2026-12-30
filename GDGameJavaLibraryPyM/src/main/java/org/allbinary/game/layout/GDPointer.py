# Generated Code Do Not Modify
# package org.allbinary.game.layout

from __future__ import annotations

from java.lang.JavaRuntimeStatic import java_str, java_float_str, java_double_str, java_idiv, java_ldiv, java_irem, java_fdiv, java_frem, java_d2i, java_d2l, java_string_hash, java_compare_to, java_box_same, java_box_hash, java_unbox, java_round
from java.lang.JavaRuntimeStatic import lazy_static


class GDPointer:
    instance: GDPointer = None

    def _init_fields(self) -> None:
        self.visible: bool = True
        self.latestButton_field: int = 1

    def __init__(self) -> None:
        __class__._init_fields(self)
    

    def watchButtons(self) -> None:
        pass
    

    def recordButton(self, button: int) -> None:
        self.latestButton_field = button
    

    def latestButton(self) -> int:
        return self.latestButton_field
    

    @staticmethod
    def getInstance() -> GDPointer:
        return GDPointer.instance
    

    @staticmethod
    def install(pointer: GDPointer) -> None:
        GDPointer.instance = pointer
    

    def setVisible(self, show: bool) -> None:
        if self.visible != show:
            self.visible = show
            self.updateCursor(show)
    

    def updateCursor(self, show: bool) -> None:
        pass


def _GDPointer_instance() -> object:
    return GDPointer()

lazy_static(GDPointer, "instance", _GDPointer_instance)

