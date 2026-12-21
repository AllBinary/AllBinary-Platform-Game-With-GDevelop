;; 
;; AllBinary Open License Version 1 
;; Copyright (c) 2025 AllBinary 
;;  
;; By agreeing to this license you and any business entity you represent are 
;; legally bound to the AllBinary Open License Version 1 legal agreement. 
;;  
;; You may obtain the AllBinary Open License Version 1 legal agreement from 
;; AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
;;  
;; Created By: Travis Berthelot 
;;   
;; Generated Code Do Not Modify
;; package org.allbinary.game.gd.layer.resources

(ns AppShaderResources)

(JR/register 'AppShaderResources nil '[])

(def jsv_instance (atom nil))
(def jclinit-state (atom 0))
(declare jclinit)
(defn jstatic_instance [] (JR/ensure-init jclinit-state jclinit) @jsv_instance)
(defn jstatic_set_instance [v] (JR/ensure-init jclinit-state jclinit) (reset! jsv_instance v))

(defn jclinit_p1 []
  (let [this nil]
    (reset! jsv_instance (AppShaderResources/jnew_0))
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :LIKE2_FIXED_PIPLINE_LIGHTING_VERTEX_SHADER nil)
  (JR/fdefault this :LIKE2_FIXED_PIPLINE_LIGHTING_FRAGMENT_SHADER nil)
  (JR/fdefault this :VERTEX_ARRAY nil)
  (JR/fdefault this :FRAGMENT_ARRAY nil)
    (JR/fset this :LIKE2_FIXED_PIPLINE_LIGHTING_VERTEX_SHADER "like2_fixed_pipeline_lighting_vertex_shader_glsl")
    (JR/fset this :LIKE2_FIXED_PIPLINE_LIGHTING_FRAGMENT_SHADER "like2_fixed_pipeline_lighting_fragment_shader_glsl")
    (JR/fset this :VERTEX_ARRAY (JR/afrom "String" 1 [(JR/fget this :LIKE2_FIXED_PIPLINE_LIGHTING_VERTEX_SHADER)]))
    (JR/fset this :FRAGMENT_ARRAY (JR/afrom "String" 1 [(JR/fget this :LIKE2_FIXED_PIPLINE_LIGHTING_FRAGMENT_SHADER)]))
  this)

(defn jinit_0 [this]
  nil
  (jinitfields this))

(defn jnew_0 []
  (let [o (JR/alloc 'AppShaderResources)] (jinit_0 o) o))

    
(defn jm_getInstance_0 []
  (let [this nil]
        (AppShaderResources/jstatic_instance)))

    
(defn jm_getVertexShader_1 [this p_shaderIndex]
  (let [ l_shaderIndex p_shaderIndex]
        (JR/aget* (JR/fget this :VERTEX_ARRAY) l_shaderIndex)))
(JR/signature 'AppShaderResources :jm_getVertexShader_1 "I" 'jm_getVertexShader_1)

    
(defn jm_getFragmentShader_1 [this p_shaderIndex]
  (let [ l_shaderIndex p_shaderIndex]
        (JR/aget* (JR/fget this :FRAGMENT_ARRAY) l_shaderIndex)))
(JR/signature 'AppShaderResources :jm_getFragmentShader_1 "I" 'jm_getFragmentShader_1)



