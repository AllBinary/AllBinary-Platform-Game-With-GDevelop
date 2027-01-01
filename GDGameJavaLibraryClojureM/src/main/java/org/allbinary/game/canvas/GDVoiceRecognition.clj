;; Generated Code Do Not Modify
;; package org.allbinary.game.canvas

;; The host decides whether and how to provide speech recognition. 
(ns GDVoiceRecognition)

(JR/register 'GDVoiceRecognition nil '[])

(def jclinit-state (atom 0))
(declare jclinit)

(defn jclinit_p1 []
  (let [this nil]
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :status nil)
  (JR/fdefault this :error nil)
  (JR/fdefault this :result nil)
  (JR/fdefault this :success false)
  (JR/fdefault this :failed false)
    (JR/fset this :status "")
    (JR/fset this :error "")
    (JR/fset this :result "")
  this)

(defn jinit_0 [this]
  nil
  (jinitfields this))

(defn jnew_0 []
  (let [o (JR/alloc 'GDVoiceRecognition)] (jinit_0 o) o))

    
(defn jm_listen_1 [this p_language]
  (let [ l_language p_language]
        (GDVoiceRecognition/jm_reject_1 this "Speech recognition unavailable")))
(JR/signature 'GDVoiceRecognition :jm_listen_1 "Ljava/lang/String;" 'jm_listen_1)

    
(defn jm_begin_1 [this p_message]
  (let [ l_message p_message]
        (JR/fset this :success false)
        (JR/fset this :failed false)
        (JR/fset this :error "")
        (JR/fset this :result "")
        (JR/fset this :status l_message)))
(JR/signature 'GDVoiceRecognition :jm_begin_1 "Ljava/lang/String;" 'jm_begin_1)

    
(defn jm_reject_1 [this p_message]
  (let [ l_message p_message]
        (GDVoiceRecognition/jm_begin_1 this l_message)
        (JR/fset this :error l_message)
        (JR/fset this :failed true)))
(JR/signature 'GDVoiceRecognition :jm_reject_1 "Ljava/lang/String;" 'jm_reject_1)

    
(defn jm_recognized_1 [this p_text]
  (let [ l_text p_text]
        (GDVoiceRecognition/jm_begin_1 this "Recognized")
        (JR/fset this :result l_text)
        (JR/fset this :success true)))
(JR/signature 'GDVoiceRecognition :jm_recognized_1 "Ljava/lang/String;" 'jm_recognized_1)

    
(defn jm_success_0 [this]
  (let []
        (JR/fget this :success)))

    
(defn jm_failed_0 [this]
  (let []
        (JR/fget this :failed)))

    
(defn jm_status_0 [this]
  (let []
        (JR/fget this :status)))

    
(defn jm_error_0 [this]
  (let []
        (JR/fget this :error)))

    
(defn jm_result_0 [this]
  (let []
        (JR/fget this :result)))



