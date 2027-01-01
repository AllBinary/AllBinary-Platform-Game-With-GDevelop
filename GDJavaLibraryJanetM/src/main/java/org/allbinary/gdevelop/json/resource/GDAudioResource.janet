# 
# GDevelop to AllBinary Core 
# Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
# reserved. This project is released under the MIT License.  
# Generated Code Do Not Modify
# package org.allbinary.gdevelop.json.resource

(import ../../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- GDProjectStrings/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/gdevelop/json/GDProjectStrings" "jm_getInstance" args))
(import ./GDResource :as GDResource)

# Java class GDAudioResource
(var jproto nil)
(var jnew_2 nil)

    
(set jnew_2 (fn jnew_2 [_kind _jsonObject]
    (var this (JR/constructorTable @{:jclass "GDAudioResource" :jname "org.allbinary.gdevelop.json.resource.GDAudioResource" :f_preloadAsSound false :f_preloadAsMusic false} jproto))
        (JR/initReceiver this GDResource/jproto GDResource/jnew_2 _kind _jsonObject)
    
    
        (var _gdProjectStrings (GDProjectStrings/jm_getInstance))
        (set (this :f_preloadAsSound) (and (JR/invoke _jsonObject :jm_has (_gdProjectStrings :f_PRELOAD_AS_SOUND)) (JR/invoke _jsonObject :jm_getBoolean (_gdProjectStrings :f_PRELOAD_AS_SOUND))))
        (set (this :f_preloadAsMusic) (and (JR/invoke _jsonObject :jm_has (_gdProjectStrings :f_PRELOAD_AS_MUSIC)) (JR/invoke _jsonObject :jm_getBoolean (_gdProjectStrings :f_PRELOAD_AS_MUSIC))))
    this))

(set jproto (table/setproto @{:java-type "GDAudioResource" :java-interfaces [] } GDResource/jproto))


