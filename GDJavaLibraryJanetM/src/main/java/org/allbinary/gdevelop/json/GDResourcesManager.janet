# 
# GDevelop to AllBinary Core 
# Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
# reserved. This project is released under the MIT License.  
# Generated Code Do Not Modify
# package org.allbinary.gdevelop.json

(import ../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- GDResourceFactory/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/gdevelop/json/resource/GDResourceFactory" "jm_getInstance" args))
(defn- CommonStrings/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/string/CommonStrings" "jm_getInstance" args))
(defn- LogUtil/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/logic/communication/log/LogUtil" "jm_getInstance" args))
(defn- BasicArrayListD/jnew_0 [& args] (JR/call jfile "../../../../org/allbinary/util/BasicArrayListD" "jnew_0" args))
(defn- JSONObject/jstatic_NULL_JSONOBJECT [& args] (JR/call jfile "../../../../org/json/JSONObject" "jstatic_NULL_JSONOBJECT" args))
(defn- GDProjectStrings/jm_getInstance [& args] (JR/call jfile "./GDProjectStrings" "jm_getInstance" args))

# Java class GDResourcesManager
(var jproto nil)
(var jcell_NULL_GDRESOURCEMANAGER :jnone)
(var jstatic_NULL_GDRESOURCEMANAGER nil)
(var jsetstatic_NULL_GDRESOURCEMANAGER nil)
(var jnew_1 nil)

(set jstatic_NULL_GDRESOURCEMANAGER (fn jstatic_NULL_GDRESOURCEMANAGER []
  (when (= jcell_NULL_GDRESOURCEMANAGER :jnone) (set jcell_NULL_GDRESOURCEMANAGER (jnew_1 (JSONObject/jstatic_NULL_JSONOBJECT))))
  jcell_NULL_GDRESOURCEMANAGER))
(set jsetstatic_NULL_GDRESOURCEMANAGER (fn jsetstatic_NULL_GDRESOURCEMANAGER [value] (set jcell_NULL_GDRESOURCEMANAGER value)))

    
(set jnew_1 (fn jnew_1 [_jsonObject]
    (var this (JR/constructorTable @{:jclass "GDResourcesManager" :jname "org.allbinary.gdevelop.json.GDResourcesManager" :f_logUtil nil :f_RESOURCES nil :f_resourceList nil} jproto))
    (put this :f_logUtil (LogUtil/jm_getInstance))
    (put this :f_RESOURCES "GDResources: ")
    (put this :f_resourceList (BasicArrayListD/jnew_0))
        (if (= _jsonObject (JSONObject/jstatic_NULL_JSONOBJECT))
            (do
            nil)
            (do
            (var _commonStrings (CommonStrings/jm_getInstance))
            (var _gdProjectStrings (GDProjectStrings/jm_getInstance))
            (var _resourceFactory (GDResourceFactory/jm_getInstance))
            (var _conditionJSONArray (JR/invoke _jsonObject :jm_getJSONArray (_gdProjectStrings :f_RESOURCES)))
            (var _size (JR/invoke _conditionJSONArray :jm_length))
            (var _nextJSONObject nil)
            (do
                (var _index 0)
                (while (< _index _size)
                    (do
                (set _nextJSONObject (JR/invoke _conditionJSONArray :jm_getJSONObject _index))
                (JR/invoke (this :f_resourceList) :jm_add (JR/invoke _resourceFactory :jm_create _nextJSONObject)))
                    (do (set _index (JR/i32 (+ _index 1))))))
            (JR/invoke (this :f_logUtil) :jm_putF (string (this :f_RESOURCES) (JR/str (JR/invoke (this :f_resourceList) :jm_size))) this (_commonStrings :f_CONSTRUCTOR))))
    this))

(set jproto @{:java-type "GDResourcesManager" :java-interfaces [] })


