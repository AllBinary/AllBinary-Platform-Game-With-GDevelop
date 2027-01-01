;; Generated Code Do Not Modify
;; package org.allbinary.game.canvas

;; Host capability to preview the game of a GDevelop JSON file. A host without it does nothing. 
(ns GDPreview)

(JR/register 'GDPreview nil '[])

(def jsv_service (atom nil))
(def jclinit-state (atom 0))
(declare jclinit)
(defn jstatic_service [] (JR/ensure-init jclinit-state jclinit) @jsv_service)
(defn jstatic_set_service [v] (JR/ensure-init jclinit-state jclinit) (reset! jsv_service v))

(defn jclinit_p1 []
  (let [this nil]
    (reset! jsv_service (GDPreview/jnew_0))
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  this)

(defn jinit_0 [this]
  nil
  (jinitfields this))

(defn jnew_0 []
  (let [o (JR/alloc 'GDPreview)] (jinit_0 o) o))

    
(defn jm_install_1 [p_service]
  (let [this nil l_service p_service]
        (GDPreview/jstatic_set_service l_service)))

    
(defn jm_getInstance_0 []
  (let [this nil]
        (GDPreview/jstatic_service)))

    
(defn jm_load_1 [this p_path]
  (let [ l_path p_path]
        nil))
(JR/signature 'GDPreview :jm_load_1 "Ljava/lang/String;" 'jm_load_1)

    
(defn jm_show_0 [this]
  (let []
        nil))

    
(defn jm_show_2 [this p_path p_text]
  (let [ l_path p_path l_text p_text]
        nil))
(JR/signature 'GDPreview :jm_show_2 "Ljava/lang/String;Ljava/lang/String;" 'jm_show_2)



