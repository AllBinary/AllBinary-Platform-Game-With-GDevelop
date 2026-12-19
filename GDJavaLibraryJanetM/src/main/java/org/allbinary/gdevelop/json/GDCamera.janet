# 
# GDevelop to AllBinary Core 
# Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
# reserved. This project is released under the MIT License.  
# Generated Code Do Not Modify
# package org.allbinary.gdevelop.json

(import ../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- GDProjectStrings/jm_getInstance [& args] (JR/call jfile "./GDProjectStrings" "jm_getInstance" args))

# Java class GDCamera
(var jproto nil)
(var jnew_1 nil)

    
(set jnew_1 (fn jnew_1 [_jsonObject]
    (var this (JR/constructorTable @{:jclass "GDCamera" :jname "org.allbinary.gdevelop.json.GDCamera" :f_defaultSize false :f_defaultViewport false :f_x1 0.0 :f_y1 0.0 :f_x2 0.0 :f_y2 0.0 :f_width 0.0 :f_height 0.0} jproto))
    
    
    
    
    
    
    
    
        (var _gdProjectStrings (GDProjectStrings/jm_getInstance))
        (set (this :f_defaultSize) (JR/invoke _jsonObject :jm_getBoolean (_gdProjectStrings :f_DEFAULT_SIZE)))
        (set (this :f_defaultViewport) (JR/invoke _jsonObject :jm_getBoolean (_gdProjectStrings :f_DEFAULT_VIEWPORT)))
        (set (this :f_width) (JR/invoke _jsonObject :jm_getDouble (_gdProjectStrings :f_WIDTH)))
        (set (this :f_height) (JR/invoke _jsonObject :jm_getDouble (_gdProjectStrings :f_HEIGHT)))
        (set (this :f_x1) (JR/invoke _jsonObject :jm_getDouble (_gdProjectStrings :f_VIEWPORT_LEFT)))
        (set (this :f_y1) (JR/invoke _jsonObject :jm_getDouble (_gdProjectStrings :f_VIEWPORT_TOP)))
        (set (this :f_x2) (JR/invoke _jsonObject :jm_getDouble (_gdProjectStrings :f_VIEWPORT_RIGHT)))
        (set (this :f_y2) (JR/invoke _jsonObject :jm_getDouble (_gdProjectStrings :f_VIEWPORT_BOTTOM)))
    this))

(set jproto @{:java-type "GDCamera" :java-interfaces [] })


