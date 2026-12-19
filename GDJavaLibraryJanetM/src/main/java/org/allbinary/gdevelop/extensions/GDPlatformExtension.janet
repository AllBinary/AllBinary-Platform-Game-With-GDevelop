# 
# GDevelop to AllBinary Core 
# Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
# reserved. This project is released under the MIT License.  
# Generated Code Do Not Modify
# package org.allbinary.gdevelop.extensions

(import ../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(import ../../../../org/allbinary/gdevelop/extensions/builtin/metadata/GDBehaviorMetadata :as GDBehaviorMetadata)
(defn- GDProjectBehavior/jstatic_NULL_GDBEHAVIOR [& args] (JR/call jfile "../../../../org/allbinary/gdevelop/project/GDProjectBehavior" "jstatic_NULL_GDBEHAVIOR" args))
(defn- GDProjectBehaviorsSharedData/jstatic_NULL_GDBEHAVIORSHAREDDATA [& args] (JR/call jfile "../../../../org/allbinary/gdevelop/project/GDProjectBehaviorsSharedData" "jstatic_NULL_GDBEHAVIORSHAREDDATA" args))
(defn- StringUtil/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/logic/string/StringUtil" "jm_getInstance" args))

# Java class GDPlatformExtension
(var jproto nil)
(var jcell_instance :jnone)
(var jstatic_instance nil)
(var jsetstatic_instance nil)
(var jnew_0 nil)
(var jm_getInstance nil)

(set jstatic_instance (fn jstatic_instance []
  (when (= jcell_instance :jnone) (set jcell_instance (jnew_0)))
  jcell_instance))
(set jsetstatic_instance (fn jsetstatic_instance [value] (set jcell_instance value)))

    
(set jm_getInstance (fn jm_getInstance []
        (jstatic_instance)))
    
(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "GDPlatformExtension" :jname "org.allbinary.gdevelop.extensions.GDPlatformExtension" :f_NAMESPACE_SEP nil} jproto))
        (JR/initReceiver this GDBehaviorMetadata/jproto GDBehaviorMetadata/jnew_10 ((StringUtil/jm_getInstance) :f_EMPTY_STRING) ((StringUtil/jm_getInstance) :f_EMPTY_STRING) ((StringUtil/jm_getInstance) :f_EMPTY_STRING) ((StringUtil/jm_getInstance) :f_EMPTY_STRING) ((StringUtil/jm_getInstance) :f_EMPTY_STRING) ((StringUtil/jm_getInstance) :f_EMPTY_STRING) ((StringUtil/jm_getInstance) :f_EMPTY_STRING) ((StringUtil/jm_getInstance) :f_EMPTY_STRING) (GDProjectBehavior/jstatic_NULL_GDBEHAVIOR) (GDProjectBehaviorsSharedData/jstatic_NULL_GDBEHAVIORSHAREDDATA))
    (put this :f_NAMESPACE_SEP "::")
    this))

(set jproto (table/setproto @{:java-type "GDPlatformExtension" :java-interfaces [] } GDBehaviorMetadata/jproto))


