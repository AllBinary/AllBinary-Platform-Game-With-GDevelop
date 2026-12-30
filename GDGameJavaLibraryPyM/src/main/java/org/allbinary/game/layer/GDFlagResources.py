# 
# To change this template, choose Tools | Templates 
# and open the template in the editor.  
# Generated Code Do Not Modify
# package org.allbinary.game.layer

from __future__ import annotations

from java.lang.JavaRuntimeStatic import java_super_call
from java.lang.JavaRuntimeStatic import java_inherited_overloads
from java.lang.JavaRuntimeStatic import java_str, java_float_str, java_double_str, java_idiv, java_ldiv, java_irem, java_fdiv, java_frem, java_d2i, java_d2l, java_string_hash, java_compare_to, java_box_same, java_box_hash, java_unbox, java_round
from java.lang.JavaRuntimeStatic import lazy_static
from org.allbinary.game.layer.waypoint.FlagGameResources import FlagGameResources


@java_inherited_overloads
class GDFlagResources(FlagGameResources):
    instance: object = None
    

    @staticmethod
    def getInstance() -> FlagGameResources:
        from org.allbinary.logic.NullUtil import NullUtil
        if GDFlagResources.instance is NullUtil.getInstance().NULL_OBJECT:
            GDFlagResources.instance = GDFlagResources()
        return GDFlagResources.instance
    

    def __init__(self) -> None:
        super().__init__()
        ROOT: str = "/gd_flag"
        SMALL: str = "_64_by_64.png"
        MEDIUM: str = SMALL
        SIZE_FOUR: str = SMALL
        SIZE_FIVE: str = SMALL
        SIZE_SIX: str = SMALL
        SIZE: list[str] = [SMALL, MEDIUM, SIZE_FOUR, SIZE_FIVE, SIZE_SIX]
        java_super_call(super(), "init", ROOT, SIZE)
        self.NAME = "Player Waypoint"
# from org.allbinary.logic.NullUtil import NullUtil


def _GDFlagResources_instance() -> object:
    from org.allbinary.logic.NullUtil import NullUtil
    return NullUtil.getInstance().NULL_OBJECT

lazy_static(GDFlagResources, "instance", _GDFlagResources_instance)

