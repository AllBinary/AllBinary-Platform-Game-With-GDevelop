;; Generated Code Do Not Modify
;; package org.allbinary.game.layout

;; Capture the game's published frame through the current rendering backend. 
(ns GDScreenshot)

(JR/register 'GDScreenshot nil '[])

(def jsv_backend (atom nil))
(def jclinit-state (atom 0))
(declare jclinit)
(defn jstatic_backend [] (JR/ensure-init jclinit-state jclinit) @jsv_backend)
(defn jstatic_set_backend [v] (JR/ensure-init jclinit-state jclinit) (reset! jsv_backend v))

(defn jclinit_p1 []
  (let [this nil]
    (reset! jsv_backend (GDScreenshot/jnew_0))
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  this)

(defn jinit_0 [this]
  nil
  (jinitfields this))

(defn jnew_0 []
  (let [o (JR/alloc 'GDScreenshot)] (jinit_0 o) o))

    
(defn jm_install_1 [p_service]
  (let [this nil l_service p_service]
        (GDScreenshot/jstatic_set_backend l_service)))

    
(defn jm_getInstance_0 []
  (let [this nil]
        (GDScreenshot/jstatic_backend)))

    
(defn jm_desktopPath_0 [this]
  (let []
        (JR/invoke (JR/jvm-new java.io.File (java.lang.System/getProperty "user.home") "Desktop") :jm_getPath_0)))

    
(defn jm_save_1 [this p_filename]
  (let [ l_filename p_filename]
        (JR/jthrow (JR/jvm-new java.lang.UnsupportedOperationException "No screenshot backend installed"))))
(JR/signature 'GDScreenshot :jm_save_1 "Ljava/lang/String;" 'jm_save_1)



