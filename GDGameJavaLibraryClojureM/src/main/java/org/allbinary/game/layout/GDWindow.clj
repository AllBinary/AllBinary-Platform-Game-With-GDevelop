;; Generated Code Do Not Modify
;; package org.allbinary.game.layout

;; Host capability to ask before the window of the program closes. A host without it closes at once. 
(ns GDWindow)

(JR/register 'GDWindow nil '[])

(def jsv_instance (atom nil))
(def jclinit-state (atom 0))
(declare jclinit)
(defn jstatic_instance [] (JR/ensure-init jclinit-state jclinit) @jsv_instance)
(defn jstatic_set_instance [v] (JR/ensure-init jclinit-state jclinit) (reset! jsv_instance v))

(defn jclinit_p1 []
  (let [this nil]
    (reset! jsv_instance (GDWindow/jnew_0))
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  this)

(defn jinit_0 [this]
  nil
  (jinitfields this))

(defn jnew_0 []
  (let [o (JR/alloc 'GDWindow)] (jinit_0 o) o))

    
(defn jm_getInstance_0 []
  (let [this nil]
        (GDWindow/jstatic_instance)))

    
(defn jm_install_1 [p_window]
  (let [this nil l_window p_window]
        (GDWindow/jstatic_set_instance l_window)))

    
(defn jm_watchClose_0 [this]
  (let []
        nil))

    
(defn jm_close_0 [this]
  (let []
        nil))



