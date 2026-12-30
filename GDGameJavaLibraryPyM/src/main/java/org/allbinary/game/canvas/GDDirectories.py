# Generated Code Do Not Modify
# package org.allbinary.game.canvas

from __future__ import annotations

from java.lang.JavaRuntimeStatic import java_str, java_float_str, java_double_str, java_idiv, java_ldiv, java_irem, java_fdiv, java_frem, java_d2i, java_d2l, java_string_hash, java_compare_to, java_box_same, java_box_hash, java_unbox, java_round
from java.lang.JavaRuntimeStatic import lazy_static


# Host capability for the synchronous, single-directory GDevelop action. 
class GDDirectories:
    OK: str = "ok"
    ERROR: str = "error"
    service: GDDirectories = None
    

    @staticmethod
    def install(service: GDDirectories) -> None:
        GDDirectories.service = service
    

    @staticmethod
    def getInstance() -> GDDirectories:
        return GDDirectories.service
    

    def desktopPath(self) -> str:
        from org.allbinary.logic.io.file.FileSystem import FileSystem
        return FileSystem.DesktopPath()
    

    def documentsPath(self) -> str:
        return ""
    

    def makeDirectory(self, path: str) -> bool:
        return False
# from org.allbinary.logic.io.file.FileSystem import FileSystem


def _GDDirectories_service() -> object:
    return GDDirectories()

lazy_static(GDDirectories, "service", _GDDirectories_service)

