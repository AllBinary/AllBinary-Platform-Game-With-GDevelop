# Generated Code Do Not Modify
# package org.allbinary.game.canvas

from __future__ import annotations

from java.lang.System import System
from java.lang.JavaRuntimeStatic import java_equals
from java.lang.JavaBoxes import Character
from java.lang.JavaRuntimeStatic import java_inherited_overloads
from java.lang.JavaRuntimeStatic import java_predicate
from java.lang.JavaRuntimeStatic import java_str, java_float_str, java_double_str, java_idiv, java_ldiv, java_irem, java_fdiv, java_frem, java_d2i, java_d2l, java_string_hash, java_compare_to, java_box_same, java_box_hash, java_unbox, java_round
from java.lang.JavaRuntimeStatic import java_substring, java_last_index_of, java_split, java_get_bytes, java_new_string, java_int_to_string
from java.lang.JavaRuntimeStatic import java_index_of, java_trim, java_new_string, java_string_call, java_parse_int
import os
import platform
from org.allbinary.game.canvas.GDDirectories import GDDirectories


# Native host opt-in. Only single folder names under existing, trusted roots are writable. 
@java_inherited_overloads
class GDNativeDirectories(GDDirectories):
    def _java_defaults(self):
        vars(self).setdefault("desktop", None)
        vars(self).setdefault("documents", None)

    def _init_fields(self) -> None:
        if "desktop" not in vars(self): self.desktop: File = None
        if "documents" not in vars(self): self.documents: File = None
    

    @staticmethod
    def installConfigured() -> None:
        from org.allbinary.game.canvas.GDDirectories import GDDirectories
        from org.allbinary.game.canvas.GDDirectories import GDDirectories
        from org.allbinary.game.canvas.GDDirectories import GDDirectories
        from java.io.File import File
        root: str = System.getProperty("allbinary.gd.directoryRoot", "")
        if java_predicate(root, "isEmpty"):
            return
        try:
            GDDirectories.install(GDNativeDirectories(File(root)))
        except """Otherwise - type - UnionType""" as invalidRoot:
            GDDirectories.install(GDDirectories())
    

    def __init__(self, root: File) -> None:
        __class__._java_defaults(self)
        from java.io.File import File
        super().__init__()
        __class__._init_fields(self)
        approved: File = GDNativeDirectories.existing(root)
        self.desktop = GDNativeDirectories.existing(File(approved, "Desktop"))
        self.documents = GDNativeDirectories.existing(File(approved, "Documents"))
    

    # throws IOException
    @staticmethod
    def existing(directory: File) -> File:
        from java.io.File import File
        from org.allbinary.logic.io.file.AbFileSystem import AbFileSystem
        if not (java_predicate(directory, "isAbsolute")) or directory.getParentFile() is None or not (AbFileSystem.getInstance().isDirectory(directory.getPath())) or not (java_equals(directory, directory.getCanonicalFile())):
            raise OSError("Expected an existing, canonical directory")
        return directory
    

    def desktopPath(self) -> str:
        return self.desktop.getPath()
    

    def documentsPath(self) -> str:
        return self.documents.getPath()
    

    @staticmethod
    def validLeaf(name: str) -> bool:
        if java_predicate(name, "isEmpty") or len(name) > 255 or not (java_equals(name, java_trim(name))) or name.endswith("."):
            return False
        for index in range(0, len(name)):
            c: str = name[index]
            if not (Character.isLetterOrDigit(c)) and c != ' ' and c != '_' and c != '-' and c != '.':
                return False
        dot: int = name.find('.')
        base: str = java_string_call(((name if dot < 0 else java_substring(name, 0, dot))), "trim")
        if java_predicate(base, "isEmpty") or (base.lower() == str("con").lower()) or (base.lower() == str("prn").lower()) or (base.lower() == str("aux").lower()) or (base.lower() == str("nul").lower()):
            return False
        return len(base) != 4 or not (base[3].isdigit()) or (not (base.regionMatches(True, 0, "com", 0, 3)) and not (base.regionMatches(True, 0, "lpt", 0, 3)))
    

    def makeDirectory(self, path: str) -> bool:
        from java.io.File import File
        from org.allbinary.logic.io.file.AbFileSystem import AbFileSystem
        from org.allbinary.logic.io.file.FileSystem import FileSystem
        try:
            parent: File = None
            if path.startswith((_js if (_js := self.desktopPath()) is not None else "null") + java_str(FileSystem.PathDelimiter())):
                parent = self.desktop
            elif path.startswith((_js if (_js := self.documentsPath()) is not None else "null") + java_str(FileSystem.PathDelimiter())):
                parent = self.documents
            else:
                return False
            leaf: str = java_substring(path, (_jw if (_jw := __import__("java.lang.JavaRuntimeStatic", fromlist=["java_length"]).java_length(parent.getPath()) + 1) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
            if not (GDNativeDirectories.validLeaf(leaf)):
                return False
            child: File = File(GDNativeDirectories.existing(parent), leaf)
            if not (java_equals(child, child.getCanonicalFile())) or AbFileSystem.getInstance().isDirectoryOrFile(child.getPath()):
                return False
            return child.mkdir()
        except """Otherwise - type - UnionType""" as invalidDirectory:
            return False
# from java.io.File import File
# from java.io.IOException import IOException
# from org.allbinary.logic.io.file.AbFileSystem import AbFileSystem
# from org.allbinary.logic.io.file.FileSystem import FileSystem


