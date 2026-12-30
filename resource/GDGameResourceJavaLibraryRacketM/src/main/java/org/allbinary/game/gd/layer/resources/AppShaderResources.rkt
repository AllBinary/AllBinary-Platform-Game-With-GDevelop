#lang racket/base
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

(require racket/class racket/lazy-require
  "../../../../../../allbinary_java.rkt")
(provide (all-defined-out))

(define AppShaderResources%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.gd.layer.resources.AppShaderResources")
    (field [f_LIKE2_FIXED_PIPLINE_LIGHTING_VERTEX_SHADER JR.null])
    (field [f_LIKE2_FIXED_PIPLINE_LIGHTING_FRAGMENT_SHADER JR.null])
    (field [f_VERTEX_ARRAY JR.null])
    (field [f_FRAGMENT_ARRAY JR.null])
    (define/public (jm_getVertexShader_1 _shaderIndex)
    (let ()
      (let/ec jreturn
        (jreturn (vector-ref (JR.get-field f_VERTEX_ARRAY this) _shaderIndex)))))
    (define/public (jm_getFragmentShader_1 _shaderIndex)
    (let ()
      (let/ec jreturn
        (jreturn (vector-ref (JR.get-field f_FRAGMENT_ARRAY this) _shaderIndex)))))))
(define (AppShaderResources.jclassValue) AppShaderResources%)
(JR.registerType "AppShaderResources" AppShaderResources%)

(define AppShaderResources.jcell_instance 'jnone)
(define (AppShaderResources.jstatic_instance)
  (when (eq? AppShaderResources.jcell_instance 'jnone) (set! AppShaderResources.jcell_instance (AppShaderResources.jnew_0)))
  AppShaderResources.jcell_instance)
(define (AppShaderResources.jsetstatic_instance value) (set! AppShaderResources.jcell_instance value))

(define (AppShaderResources.jinit_0 this)
    (set-field! f_LIKE2_FIXED_PIPLINE_LIGHTING_VERTEX_SHADER this "like2_fixed_pipeline_lighting_vertex_shader_glsl")
    (set-field! f_LIKE2_FIXED_PIPLINE_LIGHTING_FRAGMENT_SHADER this "like2_fixed_pipeline_lighting_fragment_shader_glsl")
    (set-field! f_VERTEX_ARRAY this (vector (JR.get-field f_LIKE2_FIXED_PIPLINE_LIGHTING_VERTEX_SHADER this)))
    (set-field! f_FRAGMENT_ARRAY this (vector (JR.get-field f_LIKE2_FIXED_PIPLINE_LIGHTING_FRAGMENT_SHADER this)))
  (void))
(define (AppShaderResources.jnew_0)
  (define this (new AppShaderResources% [jclass "AppShaderResources"]))
  (AppShaderResources.jinit_0 this)
  this)

(define (AppShaderResources.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (AppShaderResources.jstatic_instance)))))



