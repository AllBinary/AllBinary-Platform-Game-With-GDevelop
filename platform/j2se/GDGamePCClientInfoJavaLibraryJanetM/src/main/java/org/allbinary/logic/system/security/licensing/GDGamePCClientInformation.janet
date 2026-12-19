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
(defn- CommonSeps/jm_getInstance [& args] (JR/call jfile "../../../../../../org/allbinary/string/CommonSeps" "jm_getInstance" args))
(defn- GDGameSoftwareInfo/jm_getInstance [& args] (JR/call jfile "../../../../../../org/allbinary/game/canvas/GDGameSoftwareInfo" "jm_getInstance" args))
(import ./AbeClientInformation :as AbeClientInformation)

# Java class GDGamePCClientInformation
(var jproto nil)
(var jcell_instance :jnone)
(var jstatic_instance nil)
(var jsetstatic_instance nil)
(var jcell_PC_DESC :jnone)
(var jstatic_PC_DESC nil)
(var jsetstatic_PC_DESC nil)
(var jnew_0 nil)

(set jstatic_instance (fn jstatic_instance []
  (when (= jcell_instance :jnone) (set jcell_instance (jnew_0)))
  jcell_instance))
(set jsetstatic_instance (fn jsetstatic_instance [value] (set jcell_instance value)))

(set jstatic_PC_DESC (fn jstatic_PC_DESC []
  (when (= jcell_PC_DESC :jnone) (set jcell_PC_DESC "PC"))
  jcell_PC_DESC))
(set jsetstatic_PC_DESC (fn jsetstatic_PC_DESC [value] (set jcell_PC_DESC value)))

    
(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "GDGamePCClientInformation" :jname "org.allbinary.logic.system.security.licensing.GDGamePCClientInformation"} jproto))
        (JR/initReceiver this AbeClientInformation/jproto AbeClientInformation/jnew_4 (string (JR/invoke (GDGameSoftwareInfo/jm_getInstance) :jm_getName) (JR/str (jstatic_PC_DESC))) (JR/invoke (GDGameSoftwareInfo/jm_getInstance) :jm_getVersion) (string (string (string (JR/invoke (GDGameSoftwareInfo/jm_getInstance) :jm_getName) (JR/str (jstatic_PC_DESC))) (JR/str ((CommonSeps/jm_getInstance) :f_SPACE))) (JR/str (JR/invoke (GDGameSoftwareInfo/jm_getInstance) :jm_getVersion))) (JR/invoke (GDGameSoftwareInfo/jm_getInstance) :jm_toShortString))
    this))

(set jproto (table/setproto @{:java-type "GDGamePCClientInformation" :java-interfaces [] } AbeClientInformation/jproto))


