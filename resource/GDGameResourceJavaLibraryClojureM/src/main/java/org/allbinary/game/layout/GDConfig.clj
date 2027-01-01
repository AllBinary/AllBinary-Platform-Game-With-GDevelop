;; 
;; AllBinary Open License Version 1 
;; Copyright (c) 2026 AllBinary 
;;  
;; By agreeing to this license you and any business entity you represent are 
;; legally bound to the AllBinary Open License Version 1 legal agreement. 
;;  
;; You may obtain the AllBinary Open License Version 1 legal agreement from 
;; AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
;;  
;; Created By: Travis Berthelot 
;;   
;; Generated Code Do Not Modify
;; package org.allbinary.game.layout

(ns GDConfig)

(JR/register 'GDConfig nil '[])

(def jsv_instance (atom nil))
(def jclinit-state (atom 0))
(declare jclinit)
(defn jstatic_instance [] (JR/ensure-init jclinit-state jclinit) @jsv_instance)
(defn jstatic_set_instance [v] (JR/ensure-init jclinit-state jclinit) (reset! jsv_instance v))

(defn jclinit_p1 []
  (let [this nil]
    (reset! jsv_instance (GDConfig/jnew_0))
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :fingerControls false)
  (JR/fdefault this :exactText false)
  this)

(defn jinit_0 [this]
  nil
  (jinitfields this))

(defn jnew_0 []
  (let [o (JR/alloc 'GDConfig)] (jinit_0 o) o))

    
(defn jm_getInstance_0 []
  (let [this nil]
        (GDConfig/jstatic_instance)))

    
(defn jm_getScale_0 [this]
  (let []
        (if (JR/scall 'AndroidUtil :jm_isAndroid_0)
            (do
            0.75)
            (do
            1.0))))

    
(defn jm_getScale2_0 [this]
  (let []
        (if (JR/scall 'AndroidUtil :jm_isAndroid_0)
            (do
            0.75)
            (do
            2.0))))

    
(defn jm_getInverseScale_0 [this]
  (let []
        (if (JR/scall 'AndroidUtil :jm_isAndroid_0)
            (do
            1.0)
            (do
            0.75))))

    
(defn jm_getScaleHack_0 [this]
  (let []
        (if (or (JR/sget 'SWTUtil "isSWT") (JR/scall 'AndroidUtil :jm_isAndroid_0))
            (do
            2)
            (do
            3))))

    
(defn jm_getFontScale_1 [this p_fontSize]
  (let [ l_fontSize p_fontSize]
        (if (JR/scall 'AndroidUtil :jm_isAndroid_0)
            (do
            l_fontSize)
            (do
            (/ (double l_fontSize) 2.0)))))
(JR/signature 'GDConfig :jm_getFontScale_1 "F" 'jm_getFontScale_1)

    
(defn jm_getGameScale_3 [this p_androidScale p_htmlScale p_j2seScale]
  (let [ l_androidScale p_androidScale l_htmlScale p_htmlScale l_j2seScale p_j2seScale]
        (if (JR/scall 'AndroidUtil :jm_isAndroid_0)
            (do
            l_androidScale)
            (do
            (if (JR/scall 'J2MEUtil :jm_isHTML_0)
                (do
                l_htmlScale)
                (do
                l_j2seScale))))))
(JR/signature 'GDConfig :jm_getGameScale_3 "FFF" 'jm_getGameScale_3)

    
(defn jm_setFingerControls_1 [this p_fingerControls]
  (let [ l_fingerControls p_fingerControls]
        (JR/fset this :fingerControls l_fingerControls)))
(JR/signature 'GDConfig :jm_setFingerControls_1 "Z" 'jm_setFingerControls_1)

    
(defn jm_isFingerControls_0 [this]
  (let []
        (JR/fget this :fingerControls)))

    
(defn jm_setExactText_1 [this p_exactText]
  (let [ l_exactText p_exactText]
        (JR/fset this :exactText l_exactText)))
(JR/signature 'GDConfig :jm_setExactText_1 "Z" 'jm_setExactText_1)

    
(defn jm_getTextScale_1 [this p_layoutScale]
  (let [ l_layoutScale p_layoutScale]
        (if (JR/fget this :exactText) 1.0 (JR/invoke this :jm_getScaleThreed_1 l_layoutScale))))
(JR/signature 'GDConfig :jm_getTextScale_1 "F" 'jm_getTextScale_1)

    
(defn jm_getScaleThreed_1 [this p_layoutScale]
  (let [ l_layoutScale p_layoutScale l_features (volatile! nil) l_openGLFeatureFactory (volatile! nil) l_isThreed (volatile! nil)]
        (vreset! l_features (JR/scall 'Features :jm_getInstance_0))
        (vreset! l_openGLFeatureFactory (JR/scall 'OpenGLFeatureFactory :jm_getInstance_0))
        (vreset! l_isThreed false)
        (if (or (JR/invoke @l_features :jm_isFeature_1 (JR/fget @l_openGLFeatureFactory :OPENGL_2D_AND_3D)) (JR/invoke @l_features :jm_isFeature_1 (JR/fget @l_openGLFeatureFactory :OPENGL_3D)))
            (do
            (vreset! l_isThreed true)))
        (if (and (JR/scall 'AndroidUtil :jm_isAndroid_0) @l_isThreed)
            (do
            l_layoutScale)
            (do
            1.0))))
(JR/signature 'GDConfig :jm_getScaleThreed_1 "F" 'jm_getScaleThreed_1)



