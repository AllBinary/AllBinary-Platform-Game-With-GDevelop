;; Generated Code Do Not Modify
;; package org.allbinary.game.canvas

;; Host capability to edit the JSON of GDevelop projects. A host without it does nothing. 
(ns GDProjectEditor)

(JR/register 'GDProjectEditor nil '[])

(def jsv_service (atom nil))
(def jclinit-state (atom 0))
(declare jclinit)
(defn jstatic_service [] (JR/ensure-init jclinit-state jclinit) @jsv_service)
(defn jstatic_set_service [v] (JR/ensure-init jclinit-state jclinit) (reset! jsv_service v))

(defn jclinit_p1 []
  (let [this nil]
    (reset! jsv_service (GDProjectEditor/jnew_0))
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  this)

(defn jinit_0 [this]
  nil
  (jinitfields this))

(defn jnew_0 []
  (let [o (JR/alloc 'GDProjectEditor)] (jinit_0 o) o))

    
(defn jm_install_1 [p_service]
  (let [this nil l_service p_service]
        (GDProjectEditor/jstatic_set_service l_service)))

    
(defn jm_getInstance_0 []
  (let [this nil]
        (GDProjectEditor/jstatic_service)))

    
(defn jm_run_2 [this p_command p_argument]
  (let [ l_command p_command l_argument p_argument]
        ""))
(JR/signature 'GDProjectEditor :jm_run_2 "Ljava/lang/String;Ljava/lang/String;" 'jm_run_2)

    
(defn jm_text_3 [this p_part p_row p_key]
  (let [ l_part p_part l_row p_row l_key p_key]
        ""))
(JR/signature 'GDProjectEditor :jm_text_3 "Ljava/lang/String;ILjava/lang/String;" 'jm_text_3)

    
(defn jm_number_3 [this p_part p_row p_key]
  (let [ l_part p_part l_row p_row l_key p_key]
        0))
(JR/signature 'GDProjectEditor :jm_number_3 "Ljava/lang/String;ILjava/lang/String;" 'jm_number_3)

    
(defn jm_mayClose_0 [this]
  (let []
        true))

    
(defn jm_paintPart_6 [this p_graphics p_part p_x p_y p_width p_height]
  (let [ l_graphics p_graphics l_part p_part l_x p_x l_y p_y l_width p_width l_height p_height]
        nil))
(JR/signature 'GDProjectEditor :jm_paintPart_6 "Ljavax/microedition/lcdui/Graphics;Ljava/lang/String;IIII" 'jm_paintPart_6)



