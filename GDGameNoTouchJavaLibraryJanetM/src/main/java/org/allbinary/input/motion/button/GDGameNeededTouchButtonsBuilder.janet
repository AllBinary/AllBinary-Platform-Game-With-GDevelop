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
# package org.allbinary.input.motion.button

(import ../../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(import ../../../../../org/allbinary/input/motion/button/BaseTouchInput :as BaseTouchInput)
(defn- LogUtil/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/logic/communication/log/LogUtil" "jm_getInstance" args))

# Java class GDGameNeededTouchButtonsBuilder
(var jproto nil)
(var jcell_instance :jnone)
(var jstatic_instance nil)
(var jsetstatic_instance nil)
(var jnew_0 nil)
(var jm_getInstance nil)
(var jm_build nil)

(set jstatic_instance (fn jstatic_instance []
  (when (= jcell_instance :jnone) (set jcell_instance (jnew_0)))
  jcell_instance))
(set jsetstatic_instance (fn jsetstatic_instance [value] (set jcell_instance value)))

(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "GDGameNeededTouchButtonsBuilder" :jname "org.allbinary.input.motion.button.GDGameNeededTouchButtonsBuilder" :f_logUtil nil} jproto))
    (JR/initReceiver this BaseTouchInput/jproto BaseTouchInput/jnew_0)
    (put this :f_logUtil (LogUtil/jm_getInstance))
    this))

    
(set jm_getInstance (fn jm_getInstance [_sensorGameUpdateProcessor]
        (jstatic_instance)))
    
(set jm_build (fn jm_build [this]
        (JR/invoke (this :f_logUtil) :jm_putF ((this :f_commonStrings) :f_START) this "build")))

(set jproto (table/setproto @{:java-type "GDGameNeededTouchButtonsBuilder" :java-interfaces [] :jm_build jm_build :jm_build_0 jm_build} BaseTouchInput/jproto))


