# 
# GDevelop to AllBinary Core 
# Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
# reserved. This project is released under the MIT License.  
# Generated Code Do Not Modify
# package org.allbinary.gdevelop.json

(import ../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- BasicArrayListD/jnew_0 [& args] (JR/call jfile "../../../../org/allbinary/util/BasicArrayListD" "jnew_0" args))
(defn- GDProjectStrings/jm_getInstance [& args] (JR/call jfile "./GDProjectStrings" "jm_getInstance" args))
(defn- GDInitialInstance/jnew_1 [& args] (JR/call jfile "./GDInitialInstance" "jnew_1" args))

# Java class GDExternalLayout
(var jproto nil)
(var jnew_1 nil)

    
(set jnew_1 (fn jnew_1 [_jsonObject]
    (var this (JR/constructorTable @{:jclass "GDExternalLayout" :jname "org.allbinary.gdevelop.json.GDExternalLayout" :f_name nil :f_initialInstanceList nil :f_associatedLayout nil} jproto))
    
    (put this :f_initialInstanceList (BasicArrayListD/jnew_0))
    
        (var _gdProjectStrings (GDProjectStrings/jm_getInstance))
        (set (this :f_name) (JR/invoke _jsonObject :jm_getString (_gdProjectStrings :f_NAME)))
        (var _initialInstancesJSONArray (JR/invoke _jsonObject :jm_getJSONArray (_gdProjectStrings :f_INSTANCES)))
        (var _size (JR/invoke _initialInstancesJSONArray :jm_length))
        (var _nextJSONObject nil)
        (do
            (var _index 0)
            (while (< _index _size)
                (do
            (set _nextJSONObject (JR/invoke _initialInstancesJSONArray :jm_getJSONObject _index))
            (JR/invoke (this :f_initialInstanceList) :jm_add (GDInitialInstance/jnew_1 _nextJSONObject)))
                (do (set _index (JR/i32 (+ _index 1))))))
        (set (this :f_associatedLayout) (JR/invoke _jsonObject :jm_getString (_gdProjectStrings :f_ASSOCIATED_LAYOUT)))
    this))

(set jproto @{:java-type "GDExternalLayout" :java-interfaces [] })


