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

# Java class CallCountGDNodeStats
(var jproto nil)
(var jnew_0 nil)
(var jm_reset nil)
(var jm_push nil)
(var jm_log nil)

(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "CallCountGDNodeStats" :jname "org.allbinary.game.layout.CallCountGDNodeStats" :f_logUtil nil :f_TOTAL_CALLS nil :f_SIZE 0 :f_totalCalls nil} jproto))
    (put this :f_logUtil (LogUtil/jm_getInstance))
    (put this :f_TOTAL_CALLS "total calls: ")
    (put this :f_SIZE 16)
    (put this :f_totalCalls (seq [jindex1 :range [0 (this :f_SIZE)]] (array/new-filled 15000 0)))
    this))

    
(set jm_reset (fn jm_reset [this]
        (do
            (var _index2 0)
            (while (< _index2 (this :f_SIZE))
                (do
            (do
                (var _index 0)
                (while (< _index 15000)
                    (do
                (set (((this :f_totalCalls) _index2) _index) 0))
                    (do (set _index (JR/i32 (+ _index 1)))))))
                (do (set _index2 (JR/i32 (+ _index2 1))))))))
    
(set jm_push (fn jm_push [this _index _name]
        (set (((this :f_totalCalls) _index) _name) (JR/i32 (+ (((this :f_totalCalls) _index) _name) 1)))))
    
(set jm_log (fn jm_log [this _stringBuilder]
        (var _commonStrings (CommonStrings/jm_getInstance))
        (var _commonSeps (CommonSeps/jm_getInstance))
        (JR/invoke _stringBuilder :jm_delete 0 (JR/invoke _stringBuilder :jm_length))
        (JR/invoke _stringBuilder :jm_append (this :f_TOTAL_CALLS))
        (do
            (var _index 0)
            (while (< _index (this :f_SIZE))
                (do
            (do
                (var _index2 0)
                (while (< _index2 15000)
                    (do
                (if (> (((this :f_totalCalls) _index) _index2) 20)
                    (do
                    (JR/invoke _stringBuilder :jm_appendint _index)
                    (JR/invoke _stringBuilder :jm_append (_commonSeps :f_COLON))
                    (JR/invoke _stringBuilder :jm_appendint _index2)
                    (JR/invoke _stringBuilder :jm_append (_commonSeps :f_COLON))
                    (JR/invoke _stringBuilder :jm_appendlong (((this :f_totalCalls) _index) _index2)))))
                    (do (set _index2 (JR/i32 (+ _index2 1)))))))
                (do (set _index (JR/i32 (+ _index 1))))))
        (JR/invoke _stringBuilder :jm_append (_commonSeps :f_NEW_LINE))
        (if (> (JR/invoke _stringBuilder :jm_length) (JR/i32 (+ (length (this :f_TOTAL_CALLS)) 1)))
            (do
            (JR/invoke (this :f_logUtil) :jm_putF (JR/invoke _stringBuilder :jm_toString) this (_commonStrings :f_PROCESS))))))

(set jproto @{:java-type "CallCountGDNodeStats" :java-interfaces [] :jm_reset jm_reset :jm_reset_0 jm_reset :jm_push jm_push :jm_push_2 jm_push :jm_log jm_log :types_jm_log_1 ["Any" "StringMaker" ]  :jm_log_1 jm_log})


