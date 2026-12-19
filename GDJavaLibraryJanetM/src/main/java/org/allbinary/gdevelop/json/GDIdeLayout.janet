# 
# GDevelop to AllBinary Core 
# Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
# reserved. This project is released under the MIT License.  
# Generated Code Do Not Modify
# package org.allbinary.gdevelop.json

(import ../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- GDEditorSettings/jnew_1 [& args] (JR/call jfile "./GDEditorSettings" "jnew_1" args))
(defn- GDProjectStrings/jm_getInstance [& args] (JR/call jfile "./GDProjectStrings" "jm_getInstance" args))

# Java class GDIdeLayout
(var jproto nil)
(var jnew_1 nil)

    
(set jnew_1 (fn jnew_1 [_jsonObject]
    (var this (JR/constructorTable @{:jclass "GDIdeLayout" :jname "org.allbinary.gdevelop.json.GDIdeLayout" :f_editorSettings nil :f_objectsGroups nil} jproto))
    
    
        (var _gdProjectStrings (GDProjectStrings/jm_getInstance))
        (set (this :f_editorSettings) (GDEditorSettings/jnew_1 (JR/invoke _jsonObject :jm_getJSONObject (_gdProjectStrings :f_EDITOR_SETTINGS))))
        (set (this :f_objectsGroups) (JR/invoke _jsonObject :jm_getJSONArray (_gdProjectStrings :f_OBJECT_GROUPS)))
    this))

(set jproto @{:java-type "GDIdeLayout" :java-interfaces [] })


