# 
# GDevelop to AllBinary Core 
# Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
# reserved. This project is released under the MIT License.  
# Generated Code Do Not Modify
# package org.allbinary.gdevelop.json.event.builtin

(import ../../../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- GDProjectStrings/jm_getInstance [& args] (JR/call jfile "../../../../../../org/allbinary/gdevelop/json/GDProjectStrings" "jm_getInstance" args))
(import ../../../../../../org/allbinary/gdevelop/json/event/GDEvent :as GDEvent)
(defn- CommonStrings/jm_getInstance [& args] (JR/call jfile "../../../../../../org/allbinary/string/CommonStrings" "jm_getInstance" args))
(defn- LogUtil/jm_getInstance [& args] (JR/call jfile "../../../../../../org/allbinary/logic/communication/log/LogUtil" "jm_getInstance" args))
(defn- StringUtil/jm_getInstance [& args] (JR/call jfile "../../../../../../org/allbinary/logic/string/StringUtil" "jm_getInstance" args))
(defn- GDIncludeConfigFactory/jm_getInstance [& args] (JR/call jfile "./GDIncludeConfigFactory" "jm_getInstance" args))

# Java class GDLinkEvent
(var jproto nil)
(var jnew_2 nil)

    
(set jnew_2 (fn jnew_2 [_type _jsonObject]
    (var this (JR/constructorTable @{:jclass "GDLinkEvent" :jname "org.allbinary.gdevelop.json.event.builtin.GDLinkEvent" :f_logUtil nil :f_target nil :f_includeConfig 0 :f_eventsGroupName nil :f_includeStart 0 :f_includeEnd 0 :f_linkWasInvalid false} jproto))
        (JR/initReceiver this GDEvent/jproto GDEvent/jnew_2 _type _jsonObject)
    (put this :f_logUtil (LogUtil/jm_getInstance))
    
    
    
    
    
    
        (var _gdProjectStrings (GDProjectStrings/jm_getInstance))
        (var _includeConfigFactory (GDIncludeConfigFactory/jm_getInstance))
        (var _includeJSONObject (JR/invoke _jsonObject :jm_getJSONObject (_gdProjectStrings :f_INCLUDE)))
        (set (this :f_includeConfig) (JR/invoke _includeJSONObject :jm_getInt (_gdProjectStrings :f_INCLUDE_CONFIG)))
        (set (this :f_target) (JR/invoke _jsonObject :jm_getString (_gdProjectStrings :f_TARGET)))
        (if (= (this :f_includeConfig) (_includeConfigFactory :f_INCLUDE_ALL))
            (do
            (set (this :f_eventsGroupName) ((StringUtil/jm_getInstance) :f_NULL_STRING)))
            (if (= (this :f_includeConfig) (_includeConfigFactory :f_INCLUDE_EVENTS_GROUP))
            (do
            (set (this :f_eventsGroupName) (JR/invoke _includeJSONObject :jm_getString (_gdProjectStrings :f_EVENTS_GROUP))))
            (do
            (set (this :f_eventsGroupName) ((StringUtil/jm_getInstance) :f_NULL_STRING))
            (var _commonStrings (CommonStrings/jm_getInstance))
            (JR/invoke (this :f_logUtil) :jm_put (_commonStrings :f_EXCEPTION) this (_commonStrings :f_CONSTRUCTOR) (JR/newException "Exception")))))
        (set (this :f_includeStart) 0)
        (set (this :f_includeEnd) 0)
        (set (this :f_linkWasInvalid) false)
    this))

(set jproto (table/setproto @{:java-type "GDLinkEvent" :java-interfaces [] } GDEvent/jproto))


