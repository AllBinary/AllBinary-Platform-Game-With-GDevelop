;; 
;; GDevelop to AllBinary Core 
;; Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
;; reserved. This project is released under the MIT License.  
;; Generated Code Do Not Modify
;; package org.allbinary.gdevelop.json.resource

(ns GDResourceFactory)

(JR/register 'GDResourceFactory nil '[])

(def jsv_instance (atom nil))
(def jclinit-state (atom 0))
(declare jclinit)
(defn jstatic_instance [] (JR/ensure-init jclinit-state jclinit) @jsv_instance)
(defn jstatic_set_instance [v] (JR/ensure-init jclinit-state jclinit) (reset! jsv_instance v))

(defn jclinit_p1 []
  (let [this nil]
    (reset! jsv_instance (GDResourceFactory/jnew_0))
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :logUtil nil)
  (JR/fdefault this :KIND nil)
  (JR/fdefault this :IMAGE nil)
  (JR/fdefault this :AUDIO nil)
  (JR/fdefault this :ATLAS nil)
  (JR/fdefault this :SPINE nil)
  (JR/fdefault this :MODEL_3D nil)
  (JR/fdefault this :FONT nil)
  (JR/fdefault this :VIDEO nil)
  (JR/fdefault this :JSON nil)
  (JR/fdefault this :BITMAP_FONT nil)
  (JR/fdefault this :TILE_MAP nil)
  (JR/fdefault this :TILE_SET nil)
    (JR/fset this :logUtil (JR/scall 'LogUtil :jm_getInstance_0))
    (JR/fset this :KIND "kind")
    (JR/fset this :IMAGE "image")
    (JR/fset this :AUDIO "audio")
    (JR/fset this :ATLAS "atlas")
    (JR/fset this :SPINE "spine")
    (JR/fset this :MODEL_3D "model3D")
    (JR/fset this :FONT "font")
    (JR/fset this :VIDEO "video")
    (JR/fset this :JSON "json")
    (JR/fset this :BITMAP_FONT "bitmapFont")
    (JR/fset this :TILE_MAP "tilemap")
    (JR/fset this :TILE_SET "tileset")
  this)

(defn jinit_0 [this]
  nil
  (jinitfields this))

(defn jnew_0 []
  (let [o (JR/alloc 'GDResourceFactory)] (jinit_0 o) o))

    
(defn jm_getInstance_0 []
  (let [this nil]
        (GDResourceFactory/jstatic_instance)))

    
(defn jm_get_1 [this p_kind]
  (let [ l_kind p_kind l_commonStrings (volatile! nil)](JR/method
        (if (JR/sequals (JR/fget this :ATLAS) l_kind)
            (do
            (JR/jreturn (JR/fget this :ATLAS))))
        (if (JR/sequals (JR/fget this :SPINE) l_kind)
            (do
            (JR/jreturn (JR/fget this :SPINE))))
        (if (JR/sequals (JR/fget this :MODEL_3D) l_kind)
            (do
            (JR/jreturn (JR/fget this :MODEL_3D))))
        (if (== (JR/invoke l_kind :jm_compareTo_1 (JR/fget this :IMAGE)) 0)
            (do
            (JR/fget this :IMAGE))
            (if (== (JR/invoke l_kind :jm_compareTo_1 (JR/fget this :AUDIO)) 0)
            (do
            (JR/fget this :AUDIO))
            (if (== (JR/invoke l_kind :jm_compareTo_1 (JR/fget this :FONT)) 0)
            (do
            (JR/fget this :FONT))
            (if (== (JR/invoke l_kind :jm_compareTo_1 (JR/fget this :VIDEO)) 0)
            (do
            (JR/fget this :VIDEO))
            (if (== (JR/invoke l_kind :jm_compareTo_1 (JR/fget this :JSON)) 0)
            (do
            (JR/fget this :JSON))
            (if (== (JR/invoke l_kind :jm_compareTo_1 (JR/fget this :TILE_MAP)) 0)
            (do
            (JR/fget this :TILE_MAP))
            (if (== (JR/invoke l_kind :jm_compareTo_1 (JR/fget this :TILE_SET)) 0)
            (do
            (JR/fget this :TILE_SET))
            (if (== (JR/invoke l_kind :jm_compareTo_1 (JR/fget this :BITMAP_FONT)) 0)
            (do
            (JR/fget this :BITMAP_FONT))
            (do
            (vreset! l_commonStrings (JR/scall 'CommonStrings :jm_getInstance_0))
            (JR/invoke (JR/fget this :logUtil) :jm_putF_3 l_kind this (JR/fget @l_commonStrings :CONSTRUCTOR))
            (JR/jthrow (JR/jvm-new java.lang.RuntimeException l_kind))))))))))))))
(JR/signature 'GDResourceFactory :jm_get_1 "Ljava/lang/String;" 'jm_get_1)

    
(defn jm_create_1 [this p_jsonObject]
  (let [ l_jsonObject p_jsonObject l_kind (volatile! nil)](JR/method
        (vreset! l_kind (JR/invoke this :jm_get_1 (JR/invoke l_jsonObject :jm_getString_1 (JR/fget this :KIND))))
        (if (or (or (JR/eq @l_kind (JR/fget this :ATLAS)) (JR/eq @l_kind (JR/fget this :SPINE))) (JR/eq @l_kind (JR/fget this :MODEL_3D)))
            (do
            (JR/jreturn (GDResource/jnew_2 @l_kind l_jsonObject))))
        (if (JR/eq @l_kind (JR/fget this :IMAGE))
            (do
            (GDImageResource/jnew_2 @l_kind l_jsonObject))
            (if (JR/eq @l_kind (JR/fget this :AUDIO))
            (do
            (GDAudioResource/jnew_2 @l_kind l_jsonObject))
            (if (JR/eq @l_kind (JR/fget this :FONT))
            (do
            (GDFontResource/jnew_2 @l_kind l_jsonObject))
            (if (JR/eq @l_kind (JR/fget this :VIDEO))
            (do
            (GDVideoResource/jnew_2 @l_kind l_jsonObject))
            (if (JR/eq @l_kind (JR/fget this :JSON))
            (do
            (GDJsonResource/jnew_2 @l_kind l_jsonObject))
            (if (JR/eq @l_kind (JR/fget this :TILE_MAP))
            (do
            (GDJsonResource/jnew_2 @l_kind l_jsonObject))
            (if (JR/eq @l_kind (JR/fget this :TILE_SET))
            (do
            (GDJsonResource/jnew_2 @l_kind l_jsonObject))
            (if (JR/eq @l_kind (JR/fget this :BITMAP_FONT))
            (do
            (GDBitmapFontResource/jnew_2 @l_kind l_jsonObject))
            (do
            (JR/jthrow (JR/jvm-new java.lang.RuntimeException @l_kind))))))))))))))
(JR/signature 'GDResourceFactory :jm_create_1 "Lorg/json/JSONObject;" 'jm_create_1)



