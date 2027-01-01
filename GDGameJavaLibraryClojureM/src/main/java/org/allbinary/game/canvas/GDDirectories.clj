;; Generated Code Do Not Modify
;; package org.allbinary.game.canvas

;; Host capability for the synchronous, single-directory GDevelop action. 
(ns GDDirectories)

(JR/register 'GDDirectories nil '[])

(def jsv_OK (atom nil))
(def jsv_ERROR (atom nil))
(def jsv_service (atom nil))
(def jclinit-state (atom 0))
(declare jclinit)
(defn jstatic_OK [] (JR/ensure-init jclinit-state jclinit) @jsv_OK)
(defn jstatic_set_OK [v] (JR/ensure-init jclinit-state jclinit) (reset! jsv_OK v))
(defn jstatic_ERROR [] (JR/ensure-init jclinit-state jclinit) @jsv_ERROR)
(defn jstatic_set_ERROR [v] (JR/ensure-init jclinit-state jclinit) (reset! jsv_ERROR v))
(defn jstatic_service [] (JR/ensure-init jclinit-state jclinit) @jsv_service)
(defn jstatic_set_service [v] (JR/ensure-init jclinit-state jclinit) (reset! jsv_service v))

(defn jclinit_p1 []
  (let [this nil]
    (reset! jsv_OK "ok")
    (reset! jsv_ERROR "error")
    (reset! jsv_service (GDDirectories/jnew_0))
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  this)

(defn jinit_0 [this]
  nil
  (jinitfields this))

(defn jnew_0 []
  (let [o (JR/alloc 'GDDirectories)] (jinit_0 o) o))

    
(defn jm_install_1 [p_service]
  (let [this nil l_service p_service]
        (GDDirectories/jstatic_set_service l_service)))

    
(defn jm_getInstance_0 []
  (let [this nil]
        (GDDirectories/jstatic_service)))

    
(defn jm_desktopPath_0 [this]
  (let []
        (JR/scall 'FileSystem :jm_DesktopPath_0)))

    
(defn jm_documentsPath_0 [this]
  (let []
        ""))

    
(defn jm_makeDirectory_1 [this p_path]
  (let [ l_path p_path]
        false))
(JR/signature 'GDDirectories :jm_makeDirectory_1 "Ljava/lang/String;" 'jm_makeDirectory_1)



