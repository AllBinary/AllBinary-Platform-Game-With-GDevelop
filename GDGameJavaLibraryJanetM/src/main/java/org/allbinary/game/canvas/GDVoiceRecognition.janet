# Generated Code Do Not Modify
# package org.allbinary.game.canvas

(import ../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))

# The host decides whether and how to provide speech recognition. 
# Java class GDVoiceRecognition
(var jproto nil)
(var jnew_0 nil)
(var jm_listen nil)
(var jm_begin nil)
(var jm_reject nil)
(var jm_recognized nil)
(var jm_success nil)
(var jm_failed nil)
(var jm_status nil)
(var jm_error nil)
(var jm_result nil)

(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "GDVoiceRecognition" :jname "org.allbinary.game.canvas.GDVoiceRecognition" :f_status nil :f_error nil :f_result nil :f_success false :f_failed false} jproto))
    (put this :f_status "")
    (put this :f_error "")
    (put this :f_result "")
    
    
    this))

    
(set jm_listen (fn jm_listen [this _language]
        (JR/invoke this :jm_reject "Speech recognition unavailable")))
    
(set jm_begin (fn jm_begin [this _message]
        (set (this :f_success) false)
        (set (this :f_failed) false)
        (set (this :f_error) "")
        (set (this :f_result) "")
        (set (this :f_status) _message)))
    
(set jm_reject (fn jm_reject [this _message]
        (JR/invoke this :jm_begin _message)
        (set (this :f_error) _message)
        (set (this :f_failed) true)))
    
(set jm_recognized (fn jm_recognized [this _text]
        (JR/invoke this :jm_begin "Recognized")
        (set (this :f_result) _text)
        (set (this :f_success) true)))
    
(set jm_success (fn jm_success [this]
        (this :f_success)))
    
(set jm_failed (fn jm_failed [this]
        (this :f_failed)))
    
(set jm_status (fn jm_status [this]
        (this :f_status)))
    
(set jm_error (fn jm_error [this]
        (this :f_error)))
    
(set jm_result (fn jm_result [this]
        (this :f_result)))

(set jproto @{:java-type "GDVoiceRecognition" :java-interfaces [] :jm_listen jm_listen :types_jm_listen_1 ["Any" "String" ]  :jm_listen_1 jm_listen :jm_begin jm_begin :types_jm_begin_1 ["Any" "String" ]  :jm_begin_1 jm_begin :jm_reject jm_reject :types_jm_reject_1 ["Any" "String" ]  :jm_reject_1 jm_reject :jm_recognized jm_recognized :types_jm_recognized_1 ["Any" "String" ]  :jm_recognized_1 jm_recognized :jm_success jm_success :jm_success_0 jm_success :jm_failed jm_failed :jm_failed_0 jm_failed :jm_status jm_status :jm_status_0 jm_status :jm_error jm_error :jm_error_0 jm_error :jm_result jm_result :jm_result_0 jm_result})


