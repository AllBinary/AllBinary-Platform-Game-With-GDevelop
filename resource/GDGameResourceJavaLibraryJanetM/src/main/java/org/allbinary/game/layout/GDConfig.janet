# 
# AllBinary Open License Version 1 
# Copyright (c) 2026 AllBinary 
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
(defn- AndroidUtil/jm_isAndroid [& args] (JR/call jfile "../../../../org/allbinary/AndroidUtil" "jm_isAndroid" args))
(defn- J2MEUtil/jm_isHTML [& args] (JR/call jfile "../../../../org/allbinary/J2MEUtil" "jm_isHTML" args))
(defn- Features/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/game/configuration/feature/Features" "jm_getInstance" args))
(defn- SWTUtil/jstatic_isSWT [& args] (JR/call jfile "../../../../org/allbinary/game/layer/SWTUtil" "jstatic_isSWT" args))
(defn- OpenGLFeatureFactory/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/graphics/opengles/OpenGLFeatureFactory" "jm_getInstance" args))

# Java class GDConfig
(var jproto nil)
(var jcell_instance :jnone)
(var jstatic_instance nil)
(var jsetstatic_instance nil)
(var jnew_0 nil)
(var jm_getInstance nil)
(var jm_getScale nil)
(var jm_getScale2 nil)
(var jm_getInverseScale nil)
(var jm_getScaleHack nil)
(var jm_getFontScale nil)
(var jm_getGameScale nil)
(var jm_setFingerControls nil)
(var jm_isFingerControls nil)
(var jm_setExactText nil)
(var jm_getTextScale nil)
(var jm_getScaleThreed nil)

(set jstatic_instance (fn jstatic_instance []
  (when (= jcell_instance :jnone) (set jcell_instance (jnew_0)))
  jcell_instance))
(set jsetstatic_instance (fn jsetstatic_instance [value] (set jcell_instance value)))

(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "GDConfig" :jname "org.allbinary.game.layout.GDConfig" :f_fingerControls false :f_exactText false} jproto))
    
    
    this))

    
(set jm_getInstance (fn jm_getInstance []
        (jstatic_instance)))
    
(set jm_getScale (fn jm_getScale [this]
        (if (AndroidUtil/jm_isAndroid)
            (do
            (break 0.75))
            (do
            (break 1.0)))))
    
(set jm_getScale2 (fn jm_getScale2 [this]
        (if (AndroidUtil/jm_isAndroid)
            (do
            (break 0.75))
            (do
            (break 2.0)))))
    
(set jm_getInverseScale (fn jm_getInverseScale [this]
        (if (AndroidUtil/jm_isAndroid)
            (do
            (break 1.0))
            (do
            (break 0.75)))))
    
(set jm_getScaleHack (fn jm_getScaleHack [this]
        (if (or (SWTUtil/jstatic_isSWT) (AndroidUtil/jm_isAndroid))
            (do
            (break 2))
            (do
            (break 3)))))
    
(set jm_getFontScale (fn jm_getFontScale [this _fontSize]
        (if (AndroidUtil/jm_isAndroid)
            (do
            (break _fontSize))
            (do
            (break (/ _fontSize 2))))))
    
(set jm_getGameScale (fn jm_getGameScale [this _androidScale _htmlScale _j2seScale]
        (if (AndroidUtil/jm_isAndroid)
            (do
            (break _androidScale))
            (do
            (if (J2MEUtil/jm_isHTML)
                (do
                (break _htmlScale))
                (do
                (break _j2seScale)))))))
    
(set jm_setFingerControls (fn jm_setFingerControls [this _fingerControls]
        (set (this :f_fingerControls) _fingerControls)))
    
(set jm_isFingerControls (fn jm_isFingerControls [this]
        (this :f_fingerControls)))
    
(set jm_setExactText (fn jm_setExactText [this _exactText]
        (set (this :f_exactText) _exactText)))
    
(set jm_getTextScale (fn jm_getTextScale [this _layoutScale]
        (if (this :f_exactText) 1.0 (JR/invoke this :jm_getScaleThreed _layoutScale))))
    
(set jm_getScaleThreed (fn jm_getScaleThreed [this _layoutScale]
        (var _features (Features/jm_getInstance))
        (var _openGLFeatureFactory (OpenGLFeatureFactory/jm_getInstance))
        (var _isThreed false)
        (if (or (JR/invoke _features :jm_isFeature (_openGLFeatureFactory :f_OPENGL_2D_AND_3D)) (JR/invoke _features :jm_isFeature (_openGLFeatureFactory :f_OPENGL_3D)))
            (do
            (set _isThreed true)))
        (if (and (AndroidUtil/jm_isAndroid) _isThreed)
            (do
            (break _layoutScale))
            (do
            (break 1.0)))))

(set jproto @{:java-type "GDConfig" :java-interfaces [] :jm_getScale jm_getScale :jm_getScale_0 jm_getScale :jm_getScale2 jm_getScale2 :jm_getScale2_0 jm_getScale2 :jm_getInverseScale jm_getInverseScale :jm_getInverseScale_0 jm_getInverseScale :jm_getScaleHack jm_getScaleHack :jm_getScaleHack_0 jm_getScaleHack :jm_getFontScale jm_getFontScale :jm_getFontScale_1 jm_getFontScale :jm_getGameScale jm_getGameScale :jm_getGameScale_3 jm_getGameScale :jm_setFingerControls jm_setFingerControls :jm_setFingerControls_1 jm_setFingerControls :jm_isFingerControls jm_isFingerControls :jm_isFingerControls_0 jm_isFingerControls :jm_setExactText jm_setExactText :jm_setExactText_1 jm_setExactText :jm_getTextScale jm_getTextScale :jm_getTextScale_1 jm_getTextScale :jm_getScaleThreed jm_getScaleThreed :jm_getScaleThreed_1 jm_getScaleThreed})


