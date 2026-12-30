# 
# GDevelop to AllBinary Core 
# Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
# reserved. This project is released under the MIT License.  
# Generated Code Do Not Modify
# package org.allbinary.gdevelop.extensions

from __future__ import annotations

from java.lang.JavaRuntimeStatic import java_inherited_overloads
from java.lang.JavaRuntimeStatic import java_str, java_float_str, java_double_str, java_idiv, java_ldiv, java_irem, java_fdiv, java_frem, java_d2i, java_d2l, java_string_hash, java_compare_to, java_box_same, java_box_hash, java_unbox, java_round
from java.lang.JavaRuntimeStatic import lazy_static
from org.allbinary.gdevelop.extensions.builtin.metadata.GDBehaviorMetadata import GDBehaviorMetadata


@java_inherited_overloads
class GDPlatformExtension(GDBehaviorMetadata):
    instance: GDPlatformExtension = None
    def _java_defaults(self):
        vars(self).setdefault("NAMESPACE_SEP", None)

    def _init_fields(self) -> None:
        self.NAMESPACE_SEP: str = "::"
    

    @staticmethod
    def getInstance() -> GDPlatformExtension:
        return GDPlatformExtension.instance
    

    def __init__(self) -> None:
        __class__._java_defaults(self)
        from org.allbinary.gdevelop.project.GDProjectBehavior import GDProjectBehavior
        from org.allbinary.gdevelop.project.GDProjectBehaviorsSharedData import GDProjectBehaviorsSharedData
        from org.allbinary.logic.string.StringUtil import StringUtil
        super().__init__(StringUtil.getInstance().EMPTY_STRING, StringUtil.getInstance().EMPTY_STRING, StringUtil.getInstance().EMPTY_STRING, StringUtil.getInstance().EMPTY_STRING, StringUtil.getInstance().EMPTY_STRING, StringUtil.getInstance().EMPTY_STRING, StringUtil.getInstance().EMPTY_STRING, StringUtil.getInstance().EMPTY_STRING, GDProjectBehavior.NULL_GDBEHAVIOR, GDProjectBehaviorsSharedData.NULL_GDBEHAVIORSHAREDDATA)
        __class__._init_fields(self)
# from org.allbinary.gdevelop.project.GDProjectBehavior import GDProjectBehavior
# from org.allbinary.gdevelop.project.GDProjectBehaviorsSharedData import GDProjectBehaviorsSharedData
# from org.allbinary.logic.string.StringUtil import StringUtil


def _GDPlatformExtension_instance() -> object:
    return GDPlatformExtension()

lazy_static(GDPlatformExtension, "instance", _GDPlatformExtension_instance)

