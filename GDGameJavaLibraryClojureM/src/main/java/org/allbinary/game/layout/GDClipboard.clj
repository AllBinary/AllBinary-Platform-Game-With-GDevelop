;; Generated Code Do Not Modify
;; package org.allbinary.game.layout

;; Host capability to edit text inputs with all keys of the keyboard and the clipboard. A host without it does nothing. 
(ns GDClipboard)

(JR/register 'GDClipboard nil '[])

(def jsv_instance (atom nil))
(def jclinit-state (atom 0))
(declare jclinit)
(defn jstatic_instance [] (JR/ensure-init jclinit-state jclinit) @jsv_instance)
(defn jstatic_set_instance [v] (JR/ensure-init jclinit-state jclinit) (reset! jsv_instance v))

(defn jclinit_p1 []
  (let [this nil]
    (reset! jsv_instance (GDClipboard/jnew_0))
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  this)

(defn jinit_0 [this]
  nil
  (jinitfields this))

(defn jnew_0 []
  (let [o (JR/alloc 'GDClipboard)] (jinit_0 o) o))

    
(defn jm_getInstance_0 []
  (let [this nil]
        (GDClipboard/jstatic_instance)))

    
(defn jm_install_1 [p_clipboard]
  (let [this nil l_clipboard p_clipboard]
        (GDClipboard/jstatic_set_instance l_clipboard)))

    
(defn jm_watchPaste_0 [this]
  (let []
        nil))



