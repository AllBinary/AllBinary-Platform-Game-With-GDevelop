# 
# AllBinary Open License Version 1 
# Copyright (c) 2022 AllBinary 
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
# package org.allbinary.game.layout

(import ../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- NullRunnable/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/thread/NullRunnable" "jm_getInstance" args))
(defn- BasicArrayListD/jnew_0 [& args] (JR/call jfile "../../../../org/allbinary/util/BasicArrayListD" "jnew_0" args))

# Java class GDNodes
(var jproto nil)
(var jnew_0 nil)
(var jm_process nil)
(var jm_clear nil)

(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "GDNodes" :jname "org.allbinary.game.layout.GDNodes" :f_runnableList nil} jproto))
    (put this :f_runnableList (BasicArrayListD/jnew_0))
    this))

    
(set jm_process (fn jm_process [this]
        (var _gdNode nil)
        (var _size2 (JR/invoke (this :f_runnableList) :jm_size))
        (do
            (var _index 0)
            (while (< _index _size2)
                (do
            (set _gdNode (JR/invoke (this :f_runnableList) :jm_get _index))
            (JR/invoke (_gdNode :f_currentRunnable) :jm_run))
                (do (set _index (JR/i32 (+ _index 1))))))))
    
(set jm_clear (fn jm_clear [this]
        (var _gdNode nil)
        (var _size2 (JR/invoke (this :f_runnableList) :jm_size))
        (do
            (var _index 0)
            (while (< _index _size2)
                (do
            (set _gdNode (JR/invoke (this :f_runnableList) :jm_get _index))
            (set (_gdNode :f_currentRunnable) (NullRunnable/jm_getInstance)))
                (do (set _index (JR/i32 (+ _index 1))))))))

(set jproto @{:java-type "GDNodes" :java-interfaces [] :jm_process jm_process :jm_process_0 jm_process :jm_clear jm_clear :jm_clear_0 jm_clear})


