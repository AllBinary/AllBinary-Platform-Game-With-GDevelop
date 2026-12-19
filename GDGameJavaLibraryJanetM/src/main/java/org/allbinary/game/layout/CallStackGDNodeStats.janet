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
(defn- CommonStrings/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/string/CommonStrings" "jm_getInstance" args))
(defn- LogUtil/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/logic/communication/log/LogUtil" "jm_getInstance" args))
(defn- CommonSeps/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/string/CommonSeps" "jm_getInstance" args))

# Java class CallStackGDNodeStats
(var jproto nil)
(var jnew_0 nil)
(var jm_reset nil)
(var jm_push nil)
(var jm_log nil)

(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "CallStackGDNodeStats" :jname "org.allbinary.game.layout.CallStackGDNodeStats" :f_logUtil nil :f_SIZE 0 :f_callStack nil :f_total 0} jproto))
    (put this :f_logUtil (LogUtil/jm_getInstance))
    (put this :f_SIZE 16)
    (put this :f_callStack (seq [jindex1 :range [0 (this :f_SIZE)]] (array/new-filled 6000 0)))
    (put this :f_total 0)
    this))

    
(set jm_reset (fn jm_reset [this]
        (do
            (var _index2 0)
            (while (< _index2 (this :f_SIZE))
                (do
            (do
                (var _index 0)
                (while (< _index (this :f_total))
                    (do
                (set (((this :f_callStack) _index2) _index) 0))
                    (do (set _index (JR/i32 (+ _index 1)))))))
                (do (set _index2 (JR/i32 (+ _index2 1))))))
        (set (this :f_total) 0)))
    
(set jm_push (fn jm_push [this _index _name]
        (set (((this :f_callStack) _index) (do (def jold (this :f_total)) (set (this :f_total) (JR/i32 (+ (this :f_total) 1))) jold)) _name)))
    
(set jm_log (fn jm_log [this _stringBuilder _anyType]
        (var _commonStrings (CommonStrings/jm_getInstance))
        (var _commonSeps (CommonSeps/jm_getInstance))
        (JR/invoke _stringBuilder :jm_delete 0 (JR/invoke _stringBuilder :jm_length))
        (do
            (var _index2 0)
            (while (< _index2 (this :f_total))
                (do
            (do
                (var _index 0)
                (while (< _index (this :f_SIZE))
                    (do
                (if (not= (((this :f_callStack) _index) _index2) 0)
                    (do
                    (JR/invoke _stringBuilder :jm_appendint _index2)
                    (JR/invoke _stringBuilder :jm_append (_commonSeps :f_COLON))
                    (JR/invoke _stringBuilder :jm_appendint _index)
                    (JR/invoke _stringBuilder :jm_append (_commonSeps :f_COLON))
                    (JR/invoke _stringBuilder :jm_appendint (((this :f_callStack) _index) _index2))
                    (JR/invoke _stringBuilder :jm_append (_commonSeps :f_SEMICOLON))
                    (if (> (JR/invoke _stringBuilder :jm_length) 256)
                        (do
                        (JR/invoke (this :f_logUtil) :jm_putF (JR/invoke _stringBuilder :jm_toString) _anyType (_commonStrings :f_PROCESS))
                        (JR/invoke _stringBuilder :jm_delete 0 (JR/invoke _stringBuilder :jm_length)))))))
                    (do (set _index (JR/i32 (+ _index 1)))))))
                (do (set _index2 (JR/i32 (+ _index2 1))))))
        (if (> (JR/invoke _stringBuilder :jm_length) 0)
            (do
            (JR/invoke (this :f_logUtil) :jm_putF (JR/invoke _stringBuilder :jm_toString) _anyType (_commonStrings :f_PROCESS))))))

(set jproto @{:java-type "CallStackGDNodeStats" :java-interfaces [] :jm_reset jm_reset :jm_reset_0 jm_reset :jm_push jm_push :jm_push_2 jm_push :jm_log jm_log :types_jm_log_2 ["Any" "StringMaker" "Any" ]  :jm_log_2 jm_log})


