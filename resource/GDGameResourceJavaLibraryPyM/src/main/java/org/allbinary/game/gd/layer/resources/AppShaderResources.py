# 
# AllBinary Open License Version 1 
# Copyright (c) 2025 AllBinary 
#  
# By agreeing to this license you and any business entity you represent are 
# legally bound to the AllBinary Open License Version 1 legal agreement. 
#  
# You may obtain the AllBinary Open License Version 1 legal agreement from 
# AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
#  
# Created By: Travis Berthelot 
#   
# Generated Code Do Not Modify
# package org.allbinary.game.gd.layer.resources

from __future__ import annotations

from java.lang.JavaRuntimeStatic import java_str, java_float_str, java_double_str, java_idiv, java_ldiv, java_irem, java_fdiv, java_frem, java_d2i, java_d2l, java_string_hash, java_compare_to, java_box_same, java_box_hash, java_unbox, java_round
from java.lang.JavaRuntimeStatic import lazy_static


class AppShaderResources:
    instance: AppShaderResources = None

    def _init_fields(self) -> None:
        self.LIKE2_FIXED_PIPLINE_LIGHTING_VERTEX_SHADER: str = "like2_fixed_pipeline_lighting_vertex_shader_glsl"
        self.LIKE2_FIXED_PIPLINE_LIGHTING_FRAGMENT_SHADER: str = "like2_fixed_pipeline_lighting_fragment_shader_glsl"
        self.VERTEX_ARRAY: list[str] = [self.LIKE2_FIXED_PIPLINE_LIGHTING_VERTEX_SHADER]
        self.FRAGMENT_ARRAY: list[str] = [self.LIKE2_FIXED_PIPLINE_LIGHTING_FRAGMENT_SHADER]

    def __init__(self) -> None:
        __class__._init_fields(self)
    

    @staticmethod
    def getInstance() -> AppShaderResources:
        return AppShaderResources.instance
    

    def getVertexShader(self, shaderIndex: int) -> str:
        return self.VERTEX_ARRAY[shaderIndex]
    

    def getFragmentShader(self, shaderIndex: int) -> str:
        return self.FRAGMENT_ARRAY[shaderIndex]


def _AppShaderResources_instance() -> object:
    return AppShaderResources()

lazy_static(AppShaderResources, "instance", _AppShaderResources_instance)

