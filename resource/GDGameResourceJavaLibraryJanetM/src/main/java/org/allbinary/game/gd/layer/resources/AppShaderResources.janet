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

(import ../../../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))

# Java class AppShaderResources
(var jproto nil)
(var jcell_instance :jnone)
(var jstatic_instance nil)
(var jsetstatic_instance nil)
(var jnew_0 nil)
(var jm_getInstance nil)
(var jm_getVertexShader nil)
(var jm_getFragmentShader nil)

(set jstatic_instance (fn jstatic_instance []
  (when (= jcell_instance :jnone) (set jcell_instance (jnew_0)))
  jcell_instance))
(set jsetstatic_instance (fn jsetstatic_instance [value] (set jcell_instance value)))

(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "AppShaderResources" :jname "org.allbinary.game.gd.layer.resources.AppShaderResources" :f_LIKE2_FIXED_PIPLINE_LIGHTING_VERTEX_SHADER nil :f_LIKE2_FIXED_PIPLINE_LIGHTING_FRAGMENT_SHADER nil :f_VERTEX_ARRAY nil :f_FRAGMENT_ARRAY nil} jproto))
    (put this :f_LIKE2_FIXED_PIPLINE_LIGHTING_VERTEX_SHADER "like2_fixed_pipeline_lighting_vertex_shader_glsl")
    (put this :f_LIKE2_FIXED_PIPLINE_LIGHTING_FRAGMENT_SHADER "like2_fixed_pipeline_lighting_fragment_shader_glsl")
    (put this :f_VERTEX_ARRAY @[(this :f_LIKE2_FIXED_PIPLINE_LIGHTING_VERTEX_SHADER)])
    (put this :f_FRAGMENT_ARRAY @[(this :f_LIKE2_FIXED_PIPLINE_LIGHTING_FRAGMENT_SHADER)])
    this))

    
(set jm_getInstance (fn jm_getInstance []
        (jstatic_instance)))
    
(set jm_getVertexShader (fn jm_getVertexShader [this _shaderIndex]
        ((this :f_VERTEX_ARRAY) _shaderIndex)))
    
(set jm_getFragmentShader (fn jm_getFragmentShader [this _shaderIndex]
        ((this :f_FRAGMENT_ARRAY) _shaderIndex)))

(set jproto @{:java-type "AppShaderResources" :java-interfaces [] :jm_getVertexShader jm_getVertexShader :jm_getVertexShader_1 jm_getVertexShader :jm_getFragmentShader jm_getFragmentShader :jm_getFragmentShader_1 jm_getFragmentShader})


