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
# package org.allbinary.game

(import ../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- DemoGameMidletEvent/jnew_2 [& args] (JR/call jfile "../../../org/allbinary/game/midlet/DemoGameMidletEvent" "jnew_2" args))
(defn- DemoGameMidletEventHandler/jm_getInstance [& args] (JR/call jfile "../../../org/allbinary/game/midlet/DemoGameMidletEventHandler" "jm_getInstance" args))
(defn- DemoGameMidletStateFactory/jm_getInstance [& args] (JR/call jfile "../../../org/allbinary/game/midlet/DemoGameMidletStateFactory" "jm_getInstance" args))
(defn- CommonStrings/jm_getInstance [& args] (JR/call jfile "../../../org/allbinary/string/CommonStrings" "jm_getInstance" args))
(defn- LogUtil/jm_getInstance [& args] (JR/call jfile "../../../org/allbinary/logic/communication/log/LogUtil" "jm_getInstance" args))
(defn- ProgressCanvasFactory/jm_getInstance [& args] (JR/call jfile "../../../org/allbinary/graphics/canvas/transition/progress/ProgressCanvasFactory" "jm_getInstance" args))
(defn- MyCommandsFactory/jm_getInstance [& args] (JR/call jfile "../../../org/allbinary/graphics/displayable/command/MyCommandsFactory" "jm_getInstance" args))
(defn- CommonLabels/jm_getInstance [& args] (JR/call jfile "../../../org/allbinary/string/CommonLabels" "jm_getInstance" args))
(import ../../../java/lang/Runnable :as Runnable)

#Similar to DemoRunnable
# Java class StartRunnable
(var jproto nil)
(var jnew_1 nil)
(var jm_run nil)

    
(set jnew_1 (fn jnew_1 [_demoGameMidlet]
    (var this (JR/constructorTable @{:jclass "StartRunnable" :jname "org.allbinary.game.StartRunnable" :f_logUtil nil :f_commonStrings nil :f_demoGameMidlet nil :f_startDemoGameMidletEvent nil} jproto))
    (put this :f_logUtil (LogUtil/jm_getInstance))
    (put this :f_commonStrings (CommonStrings/jm_getInstance))
    
    
        (set (this :f_demoGameMidlet) _demoGameMidlet)
        (set (this :f_startDemoGameMidletEvent) (DemoGameMidletEvent/jnew_2 (this :f_demoGameMidlet) ((DemoGameMidletStateFactory/jm_getInstance) :f_START_DEMO)))
    this))
    
(set jm_run (fn jm_run [this]
        (try
            (do
            (JR/invoke (this :f_logUtil) :jm_putF (string (JR/str ((CommonLabels/jm_getInstance) :f_START_LABEL)) "GameCanvasRunnableInterface") this ((this :f_commonStrings) :f_RUN))
            (JR/invoke (this :f_demoGameMidlet) :jm_commandAction ((MyCommandsFactory/jm_getInstance) :f_SET_DISPLAYABLE) (ProgressCanvasFactory/jm_getInstance))
            (JR/invoke (this :f_demoGameMidlet) :jm_setGameCanvasRunnableInterface (JR/invoke (this :f_demoGameMidlet) :jm_createDemoGameCanvasRunnableInterface))
            (JR/invoke (this :f_demoGameMidlet) :jm_demoSetup)
            (JR/invoke (DemoGameMidletEventHandler/jm_getInstance) :jm_fireEvent (this :f_startDemoGameMidletEvent))
            (JR/invoke (this :f_demoGameMidlet) :jm_startGameCanvasRunnableInterface)
            (JR/invoke (this :f_demoGameMidlet) :jm_postDemoSetup)
            (JR/invoke (this :f_logUtil) :jm_putF ((this :f_commonStrings) :f_END_RUNNABLE) this ((this :f_commonStrings) :f_RUN)))
            ([_e jfiber] (do (unless (and (table? _e) (get _e :jclass)) (propagate _e jfiber))
            (JR/invoke (this :f_logUtil) :jm_put ((this :f_commonStrings) :f_EXCEPTION) this ((this :f_commonStrings) :f_RUN) _e))))))

(set jproto @{:java-type "StartRunnable" :java-interfaces ["Runnable" ] :jm_run jm_run :jm_run_0 jm_run})


