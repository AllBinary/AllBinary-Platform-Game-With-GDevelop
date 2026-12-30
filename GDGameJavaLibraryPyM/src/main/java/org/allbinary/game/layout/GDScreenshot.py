# Generated Code Do Not Modify
# package org.allbinary.game.layout

from __future__ import annotations

from java.lang.System import System
from java.lang.JavaRuntimeStatic import java_str, java_float_str, java_double_str, java_idiv, java_ldiv, java_irem, java_fdiv, java_frem, java_d2i, java_d2l, java_string_hash, java_compare_to, java_box_same, java_box_hash, java_unbox, java_round
import os
import platform
from java.lang.JavaRuntimeStatic import lazy_static


# Capture the game's published frame through the current rendering backend. 
class GDScreenshot:
    backend: GDScreenshot = None
    

    @staticmethod
    def install(service: GDScreenshot) -> None:
        GDScreenshot.backend = service
    

    @staticmethod
    def getInstance() -> GDScreenshot:
        return GDScreenshot.backend
    

    def desktopPath(self) -> str:
        from java.io.File import File
        return File(System.getProperty("user.home"), "Desktop").getPath()
    

    # throws Exception
    def save(self, filename: str) -> None:
        raise NotImplementedError("No screenshot backend installed")
# from java.io.File import File


def _GDScreenshot_backend() -> object:
    return GDScreenshot()

lazy_static(GDScreenshot, "backend", _GDScreenshot_backend)

