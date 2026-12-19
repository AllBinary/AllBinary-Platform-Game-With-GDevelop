#
# AllBinary Open License Version 1
# Copyright (c) 2011 AllBinary
# 
# By agreeing to this license you and any business entity you represent are
# legally bound to the AllBinary Open License Version 1 legal agreement.
# 
# You may obtain the AllBinary Open License Version 1 legal agreement from
# AllBinary or the root directory of AllBinary's AllBinary Platform repository.
# 
# Created By: Travis Berthelot
#  
# Generated Code Do Not Modify
# package org.allbinary.logic.system.security.licensing

(import ../../../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(import ./ClientInformationFactory :as ClientInformationFactory)
(defn- GDGamePCClientInformation/jstatic_instance [& args] (JR/call jfile "./GDGamePCClientInformation" "jstatic_instance" args))

# Java class GDGameClientInformationInterfaceFactory
(var jproto nil)
(var jcell_instance :jnone)
(var jstatic_instance nil)
(var jsetstatic_instance nil)
(var jnew_0 nil)
(var jm_getFactoryInstance nil)
(var jm_getInstance nil)

(set jstatic_instance (fn jstatic_instance []
  (when (= jcell_instance :jnone) (set jcell_instance (jnew_0)))
  jcell_instance))
(set jsetstatic_instance (fn jsetstatic_instance [value] (set jcell_instance value)))

(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "GDGameClientInformationInterfaceFactory" :jname "org.allbinary.logic.system.security.licensing.GDGameClientInformationInterfaceFactory"} jproto))
    (JR/initReceiver this ClientInformationFactory/jproto ClientInformationFactory/jnew_0)
    this))

    
(set jm_getFactoryInstance (fn jm_getFactoryInstance []
        (jstatic_instance)))
    
(set jm_getInstance (fn jm_getInstance [this]
        (GDGamePCClientInformation/jstatic_instance)))

(set jproto (table/setproto @{:java-type "GDGameClientInformationInterfaceFactory" :java-interfaces [] :jm_getInstance jm_getInstance :jm_getInstance_0 jm_getInstance} ClientInformationFactory/jproto))


