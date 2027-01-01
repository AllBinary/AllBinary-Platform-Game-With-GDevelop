# 
# GDevelop to AllBinary Core 
# Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
# reserved. This project is released under the MIT License.  
# Generated Code Do Not Modify
# package org.allbinary.gdevelop.json.resource

(import ../../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- CommonStrings/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/string/CommonStrings" "jm_getInstance" args))
(defn- LogUtil/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/logic/communication/log/LogUtil" "jm_getInstance" args))
(defn- GDResource/jnew_2 [& args] (JR/call jfile "./GDResource" "jnew_2" args))
(defn- GDBitmapFontResource/jnew_2 [& args] (JR/call jfile "./GDBitmapFontResource" "jnew_2" args))
(defn- GDJsonResource/jnew_2 [& args] (JR/call jfile "./GDJsonResource" "jnew_2" args))
(defn- GDVideoResource/jnew_2 [& args] (JR/call jfile "./GDVideoResource" "jnew_2" args))
(defn- GDFontResource/jnew_2 [& args] (JR/call jfile "./GDFontResource" "jnew_2" args))
(defn- GDAudioResource/jnew_2 [& args] (JR/call jfile "./GDAudioResource" "jnew_2" args))
(defn- GDImageResource/jnew_2 [& args] (JR/call jfile "./GDImageResource" "jnew_2" args))

# Java class GDResourceFactory
(var jproto nil)
(var jcell_instance :jnone)
(var jstatic_instance nil)
(var jsetstatic_instance nil)
(var jnew_0 nil)
(var jm_getInstance nil)
(var jm_get nil)
(var jm_create nil)

(set jstatic_instance (fn jstatic_instance []
  (when (= jcell_instance :jnone) (set jcell_instance (jnew_0)))
  jcell_instance))
(set jsetstatic_instance (fn jsetstatic_instance [value] (set jcell_instance value)))

(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "GDResourceFactory" :jname "org.allbinary.gdevelop.json.resource.GDResourceFactory" :f_logUtil nil :f_KIND nil :f_IMAGE nil :f_AUDIO nil :f_ATLAS nil :f_SPINE nil :f_MODEL_3D nil :f_FONT nil :f_VIDEO nil :f_JSON nil :f_BITMAP_FONT nil :f_TILE_MAP nil :f_TILE_SET nil} jproto))
    (put this :f_logUtil (LogUtil/jm_getInstance))
    (put this :f_KIND "kind")
    (put this :f_IMAGE "image")
    (put this :f_AUDIO "audio")
    (put this :f_ATLAS "atlas")
    (put this :f_SPINE "spine")
    (put this :f_MODEL_3D "model3D")
    (put this :f_FONT "font")
    (put this :f_VIDEO "video")
    (put this :f_JSON "json")
    (put this :f_BITMAP_FONT "bitmapFont")
    (put this :f_TILE_MAP "tilemap")
    (put this :f_TILE_SET "tileset")
    this))

    
(set jm_getInstance (fn jm_getInstance []
        (jstatic_instance)))
    
(set jm_get (fn jm_get [this _kind]
        (if (= (this :f_ATLAS) _kind)
            (do
            (break (this :f_ATLAS))))
        (if (= (this :f_SPINE) _kind)
            (do
            (break (this :f_SPINE))))
        (if (= (this :f_MODEL_3D) _kind)
            (do
            (break (this :f_MODEL_3D))))
        (if (= (JR/compareTo _kind (this :f_IMAGE)) 0)
            (do
            (break (this :f_IMAGE)))
            (if (= (JR/compareTo _kind (this :f_AUDIO)) 0)
            (do
            (break (this :f_AUDIO)))
            (if (= (JR/compareTo _kind (this :f_FONT)) 0)
            (do
            (break (this :f_FONT)))
            (if (= (JR/compareTo _kind (this :f_VIDEO)) 0)
            (do
            (break (this :f_VIDEO)))
            (if (= (JR/compareTo _kind (this :f_JSON)) 0)
            (do
            (break (this :f_JSON)))
            (if (= (JR/compareTo _kind (this :f_TILE_MAP)) 0)
            (do
            (break (this :f_TILE_MAP)))
            (if (= (JR/compareTo _kind (this :f_TILE_SET)) 0)
            (do
            (break (this :f_TILE_SET)))
            (if (= (JR/compareTo _kind (this :f_BITMAP_FONT)) 0)
            (do
            (break (this :f_BITMAP_FONT)))
            (do
            (var _commonStrings (CommonStrings/jm_getInstance))
            (JR/invoke (this :f_logUtil) :jm_putF _kind this (_commonStrings :f_CONSTRUCTOR))
            (error (JR/newException "RuntimeException" _kind)))))))))))))
    
(set jm_create (fn jm_create [this _jsonObject]
        (var _kind (JR/invoke this :jm_get (JR/invoke _jsonObject :jm_getString (this :f_KIND))))
        (if (or (or (= _kind (this :f_ATLAS)) (= _kind (this :f_SPINE))) (= _kind (this :f_MODEL_3D)))
            (do
            (break (GDResource/jnew_2 _kind _jsonObject))))
        (if (= _kind (this :f_IMAGE))
            (do
            (break (GDImageResource/jnew_2 _kind _jsonObject)))
            (if (= _kind (this :f_AUDIO))
            (do
            (break (GDAudioResource/jnew_2 _kind _jsonObject)))
            (if (= _kind (this :f_FONT))
            (do
            (break (GDFontResource/jnew_2 _kind _jsonObject)))
            (if (= _kind (this :f_VIDEO))
            (do
            (break (GDVideoResource/jnew_2 _kind _jsonObject)))
            (if (= _kind (this :f_JSON))
            (do
            (break (GDJsonResource/jnew_2 _kind _jsonObject)))
            (if (= _kind (this :f_TILE_MAP))
            (do
            (break (GDJsonResource/jnew_2 _kind _jsonObject)))
            (if (= _kind (this :f_TILE_SET))
            (do
            (break (GDJsonResource/jnew_2 _kind _jsonObject)))
            (if (= _kind (this :f_BITMAP_FONT))
            (do
            (break (GDBitmapFontResource/jnew_2 _kind _jsonObject)))
            (do
            (error (JR/newException "RuntimeException" _kind)))))))))))))

(set jproto @{:java-type "GDResourceFactory" :java-interfaces [] :jm_get jm_get :types_jm_get_1 ["Any" "String" ]  :jm_get_1 jm_get :jm_create jm_create :types_jm_create_1 ["Any" "JSONObject" ]  :jm_create_1 jm_create})


