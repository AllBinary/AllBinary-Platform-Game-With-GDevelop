;;
;; AllBinary Open License Version 1
;; Copyright (c) 2011 AllBinary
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

(ns GDObject)

(JR/register 'GDObject nil '[])

(def jsv_NO_SHARED_FRAME (atom nil))
(def jsv_NO_TURRETS (atom nil))
(def jsv_NO_PARTS (atom nil))
(def jsv_NO_ANIMATION_PARTS (atom nil))
(def jclinit-state (atom 0))
(declare jclinit)
(defn jstatic_NO_SHARED_FRAME [] (JR/ensure-init jclinit-state jclinit) @jsv_NO_SHARED_FRAME)
(defn jstatic_set_NO_SHARED_FRAME [v] (JR/ensure-init jclinit-state jclinit) (reset! jsv_NO_SHARED_FRAME v))
(defn jstatic_NO_TURRETS [] (JR/ensure-init jclinit-state jclinit) @jsv_NO_TURRETS)
(defn jstatic_set_NO_TURRETS [v] (JR/ensure-init jclinit-state jclinit) (reset! jsv_NO_TURRETS v))
(defn jstatic_NO_PARTS [] (JR/ensure-init jclinit-state jclinit) @jsv_NO_PARTS)
(defn jstatic_set_NO_PARTS [v] (JR/ensure-init jclinit-state jclinit) (reset! jsv_NO_PARTS v))
(defn jstatic_NO_ANIMATION_PARTS [] (JR/ensure-init jclinit-state jclinit) @jsv_NO_ANIMATION_PARTS)
(defn jstatic_set_NO_ANIMATION_PARTS [v] (JR/ensure-init jclinit-state jclinit) (reset! jsv_NO_ANIMATION_PARTS v))

(defn jclinit_p1 []
  (let [this nil]
    (reset! jsv_NO_SHARED_FRAME (JR/anew "Object" 1 0))
    (reset! jsv_NO_TURRETS (JR/anew "Object" 1 0))
    (reset! jsv_NO_PARTS (JR/anew "DOUBLE" 2 0))
    (reset! jsv_NO_ANIMATION_PARTS (JR/anew "DOUBLE" 3 0))
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :logUtil nil)
  (JR/fdefault this :noDecimalTrigTable nil)
  (JR/fdefault this :initialVariables nil)
  (JR/fdefault this :name nil)
  (JR/fdefault this :type nil)
  (JR/fdefault this :behaviorArray nil)
  (JR/fdefault this :isBehaviorEnabledArray nil)
  (JR/fdefault this :hasBehaviorArray nil)
  (JR/fdefault this :offsetBehavior nil)
  (JR/fdefault this :xP 0)
  (JR/fdefault this :yP 0)
  (JR/fdefault this :zOrder 0)
  (JR/fdefault this :placementDepthBase 0)
  (JR/fdefault this :gdLayerName nil)
  (JR/fdefault this :sharedFrame nil)
  (JR/fdefault this :rotationP 0.0)
  (JR/fdefault this :rotationZP 0.0)
  (JR/fdefault this :angleP 0)
  (JR/fdefault this :movement_angle 0)
  (JR/fdefault this :scaleX 0.0)
  (JR/fdefault this :scaleY 0.0)
  (JR/fdefault this :initScaleX 0.0)
  (JR/fdefault this :initScaleY 0.0)
  (JR/fdefault this :customScale 0.0)
  (JR/fdefault this :maskAnchorX 0.0)
  (JR/fdefault this :maskAnchorY 0.0)
  (JR/fdefault this :animation 0)
  (JR/fdefault this :video nil)
  (JR/fdefault this :turrets nil)
  (JR/fdefault this :timeScale 0.0)
  (JR/fdefault this :animationMixingDuration 0.0)
  (JR/fdefault this :opacity 0.0)
  (JR/fdefault this :basicColor nil)
  (JR/fdefault this :widthAtInitialScale 0)
  (JR/fdefault this :heightAtInitialScale 0)
  (JR/fdefault this :width 0)
  (JR/fdefault this :height 0)
  (JR/fdefault this :halfWidth 0)
  (JR/fdefault this :halfHeight 0)
  (JR/fdefault this :updateSinceSetAngle false)
  (JR/fdefault this :forceAngle 0)
  (JR/fdefault this :remainderX 0.0)
  (JR/fdefault this :remainderY 0.0)
  (JR/fdefault this :centeredParts nil)
  (JR/fdefault this :animationParts nil)
  (JR/fdefault this :orbitSurface false)
  (JR/fdefault this :boxOriginX 0.0)
  (JR/fdefault this :boxOriginY 0.0)
  (JR/fdefault this :centerAtOrigin false)
  (JR/fdefault this :offsetX 0.0)
  (JR/fdefault this :offsetY 0.0)
    (JR/fset this :logUtil (JR/scall 'LogUtil :jm_getInstance_0))
    (JR/fset this :noDecimalTrigTable (JR/scall 'NoDecimalTrigTable :jm_getInstance_0))
    (JR/fset this :initialVariables (JR/scall 'GDInitialVariables :jm_getInstance_0))
    (JR/fset this :behaviorArray (JR/anew "Object" 1 (JR/fget (JR/scall 'GDBehaviorUtil :jm_getInstance_0) :MAX)))
    (JR/fset this :isBehaviorEnabledArray (JR/anew "BOOLEAN" 1 10))
    (JR/fset this :hasBehaviorArray (JR/anew "BOOLEAN" 1 10))
    (JR/fset this :gdLayerName "")
    (JR/fset this :sharedFrame (GDObject/jstatic_NO_SHARED_FRAME))
    (JR/fset this :scaleX 1.0)
    (JR/fset this :scaleY 1.0)
    (JR/fset this :initScaleX 1.0)
    (JR/fset this :initScaleY 1.0)
    (JR/fset this :customScale 1.0)
    (JR/fset this :video (JR/sget 'GDVideoTimeline "EMPTY"))
    (JR/fset this :turrets (GDObject/jstatic_NO_TURRETS))
    (JR/fset this :timeScale 1.0)
    (JR/fset this :opacity 255.0)
    (JR/fset this :basicColor (JR/fget (JR/scall 'BasicColorFactory :jm_getInstance_0) :NULL_COLOR))
    (JR/fset this :forceAngle 0)
    (JR/fset this :centeredParts (GDObject/jstatic_NO_PARTS))
    (JR/fset this :animationParts (GDObject/jstatic_NO_ANIMATION_PARTS))
    (JR/fset this :offsetX (JR/invoke (JR/scall 'GDConfig :jm_getInstance_0) :jm_getInverseScale_0))
    (JR/fset this :offsetY 1.00)
  this)

    
(defn jm_configureTurret_7 [this p_name p_minimum p_maximum p_speedMax p_acceleration p_deceleration p_rotate]
  (let [ l_name p_name l_minimum p_minimum l_maximum p_maximum l_speedMax p_speedMax l_acceleration p_acceleration l_deceleration p_deceleration l_rotate p_rotate l_configured (volatile! nil)]
        (vreset! l_configured (JR/anew "Object" 1 (unchecked-int (unchecked-add (JR/alen (JR/fget this :turrets)) 1))))
        (JR/arraycopy (JR/fget this :turrets) 0 @l_configured 0 (JR/alen (JR/fget this :turrets)))
        (JR/aset* @l_configured (JR/alen (JR/fget this :turrets)) (GDTurret/jnew_7 l_name l_minimum l_maximum l_speedMax l_acceleration l_deceleration l_rotate))
        (JR/fset this :turrets @l_configured)))
(JR/signature 'GDObject :jm_configureTurret_7 "Ljava/lang/String;DDDDDZ" 'jm_configureTurret_7)

    
(defn jm_turret_1 [this p_name]
  (let [ l_name p_name l_ (volatile! nil) l_turret (volatile! nil)](JR/method
        (let [jfe_N85801 (JR/fget this :turrets) jfi_N85801 (volatile! 0)]
            (JR/jfor false false (< @jfi_N85801 (JR/alen jfe_N85801)) (vswap! jfi_N85801 inc) (vreset! l_turret (JR/aget* jfe_N85801 @jfi_N85801))
            (if (JR/invoke (JR/fget @l_turret :name) :jm_equals_1 l_name)
                (do
                (JR/jreturn @l_turret)))))
        (JR/jthrow (JR/jvm-new java.lang.IllegalArgumentException (str (JR/s "Unknown turret ") (JR/s l_name)))))))
(JR/signature 'GDObject :jm_turret_1 "Ljava/lang/String;" 'jm_turret_1)

    
(defn jm_configureClip_5 [this p_frames p_strip p_rate p_loop p_volume]
  (let [ l_frames p_frames l_strip p_strip l_rate p_rate l_loop p_loop l_volume p_volume]
        (JR/fset this :video (GDVideoTimeline/jnew_5 l_frames l_strip l_rate l_loop l_volume))))
(JR/signature 'GDObject :jm_configureClip_5 "IIDZD" 'jm_configureClip_5)

    
(defn jinit_4 [this p_width p_height p_name p_type]
  (let [ l_width p_width l_height p_height l_name p_name l_type p_type l_features (volatile! nil) l_openGLFeatureFactory (volatile! nil)]
    nil (jinitfields this)
        (JR/fset this :name l_name)
        (JR/fset this :type l_type)
        (JR/invoke this :jm_updateSize_2 l_width l_height)
        (vreset! l_features (JR/scall 'Features :jm_getInstance_0))
        (vreset! l_openGLFeatureFactory (JR/scall 'OpenGLFeatureFactory :jm_getInstance_0))
        (if (or (JR/invoke @l_features :jm_isFeature_1 (JR/fget @l_openGLFeatureFactory :OPENGL_2D_AND_3D)) (JR/invoke @l_features :jm_isFeature_1 (JR/fget @l_openGLFeatureFactory :OPENGL_3D)))
            (do
            (JR/fset this :offsetBehavior (JR/scall 'BaseOffsetBehavior :jm_getInstance_0)))
            (do
            (JR/fset this :offsetBehavior (JR/scall 'OffsetBehavior :jm_getInstance_0)))))
  this)

(defn jnew_4 [p_width p_height p_name p_type ]
  (let [o (JR/alloc 'GDObject)] (jinit_4 o p_width p_height p_name p_type) o))

    
(defn jm_set_4_oLjava_lang_String_DDI [this p_unknown p_x p_y p_zOrder]
  (let [ l_unknown p_unknown l_x p_x l_y p_y l_zOrder p_zOrder]
        (JR/invoke this :jm_set_4 l_unknown (JR/d2i l_x) (JR/d2i l_y) l_zOrder)))
(JR/signature 'GDObject :jm_set_4 "Ljava/lang/String;DDI" 'jm_set_4_oLjava_lang_String_DDI)

(declare jm_set_4_oLjava_lang_String_DDI jm_set_4_oLjava_lang_String_III)
(defn jm_set_4 [& jargs]
  (JR/overload "jm_set_4" [["Ljava/lang/String;DDI" jm_set_4_oLjava_lang_String_DDI]["Ljava/lang/String;III" jm_set_4_oLjava_lang_String_III]] (rest jargs) jargs))

    
(defn jm_set_4_oLjava_lang_String_III [this p_unknown p_x p_y p_zOrder]
  (let [ l_unknown p_unknown l_x p_x l_y p_y l_zOrder p_zOrder]
        (JR/fset this :xP l_x)
        (JR/fset this :yP l_y)
        (JR/fset this :remainderX 0.0)
        (JR/fset this :remainderY 0.0)
        (JR/fset this :zOrder l_zOrder)
        (JR/fset this :placementDepthBase 0)))
(JR/signature 'GDObject :jm_set_4 "Ljava/lang/String;III" 'jm_set_4_oLjava_lang_String_III)

    
(defn jm_updateScale_2 [this p_scaleX p_scaleY]
  (let [ l_scaleX p_scaleX l_scaleY p_scaleY]
        (JR/fset this :initScaleX l_scaleX)
        (JR/fset this :initScaleY l_scaleY)
        (JR/invoke this :jm_updateSize_2 (JR/d2i (* (JR/f32 (JR/fget this :width)) l_scaleX)) (JR/d2i (* (JR/f32 (JR/fget this :height)) l_scaleY)))))
(JR/signature 'GDObject :jm_updateScale_2 "FF" 'jm_updateScale_2)

    
(defn jm_updateSize_2 [this p_width p_height]
  (let [ l_width p_width l_height p_height]
        (JR/fset this :width l_width)
        (JR/fset this :height l_height)
        (JR/fset this :halfWidth (JR/idiv l_width 2))
        (JR/fset this :halfHeight (JR/idiv l_height 2))))
(JR/signature 'GDObject :jm_updateSize_2 "II" 'jm_updateSize_2)

    
(defn jm_hasEffect_1 [this p_name]
  (let [ l_name p_name]
        false))
(JR/signature 'GDObject :jm_hasEffect_1 "Ljava/lang/String;" 'jm_hasEffect_1)

    
(defn jm_usesMultipleDirections_0 [this]
  (let []
        false))

    
(defn jm_Direction_0 [this]
  (let []
        (JR/invoke this :jm_directionOrAngle_0)))

    
(defn jm_Animation_0 [this]
  (let []
        (JR/fget this :animation)))

    
(defn jm_directionOrAngle_0 [this]
  (let [ l_angle (volatile! nil) l_normalized (volatile! nil)](JR/method
        (vreset! l_angle (JR/invoke this :jm_Angle_0))
        (if (JR/invoke this :jm_usesMultipleDirections_0)
            (do
            (vreset! l_normalized (rem (unchecked-int (unchecked-add (rem @l_angle 360) 360)) 360))
            (JR/jreturn (rem (JR/idiv (unchecked-int (unchecked-add @l_normalized 22)) 45) 8))))
        @l_angle)))

    
(defn jm_ForceAngle_0 [this]
  (let []
        (JR/fget this :forceAngle)))

    
(defn jm_animationFrameCount_0 [this]
  (let []
        0))

    
(defn jm_setAnimationByIndex_1 [this p_index]
  (let [ l_index p_index]
        (JR/invoke this :jm_setAnimation_1 (JR/invoke this :jm_getAnimationFromIndex_1 l_index))))
(JR/signature 'GDObject :jm_setAnimationByIndex_1 "I" 'jm_setAnimationByIndex_1)

    
(defn jm_getAnimationFromIndex_1 [this p_index]
  (let [ l_index p_index]
        (JR/fget (JR/scall 'StringUtil :jm_getInstance_0) :EMPTY_STRING)))
(JR/signature 'GDObject :jm_getAnimationFromIndex_1 "I" 'jm_getAnimationFromIndex_1)

    
(defn jm_getAnimation_1 [this p_animationName]
  (let [ l_animationName p_animationName]
        (JR/jthrow (JR/jvm-new java.lang.RuntimeException))))
(JR/signature 'GDObject :jm_getAnimation_1 "Ljava/lang/String;" 'jm_getAnimation_1)

    
(defn jm_setAnimation_1 [this p_animationName]
  (let [ l_animationName p_animationName]
        false))
(JR/signature 'GDObject :jm_setAnimation_1 "Ljava/lang/String;" 'jm_setAnimation_1)

    
(defn jm_Width_1 [this p_graphicsCanBeNull]
  (let [ l_graphicsCanBeNull p_graphicsCanBeNull]
        (JR/fget this :width)))
(JR/signature 'GDObject :jm_Width_1 "Ljavax/microedition/lcdui/Graphics;" 'jm_Width_1)

    
(defn jm_Height_1 [this p_graphicsCanBeNull]
  (let [ l_graphicsCanBeNull p_graphicsCanBeNull]
        (JR/fget this :height)))
(JR/signature 'GDObject :jm_Height_1 "Ljavax/microedition/lcdui/Graphics;" 'jm_Height_1)

    
(defn jm_addX_1 [this p_change]
  (let [ l_change p_change l_delta (volatile! nil)]
        (JR/fset this :remainderX (JR/add (JR/fget this :remainderX) l_change))
        (vreset! l_delta (JR/i32 (java.lang.Math/round (double (JR/fget this :remainderX)))))
        (JR/fset this :remainderX (- (JR/fget this :remainderX) (double (JR/c2i @l_delta))))
        (JR/fset this :xP (unchecked-int (unchecked-add (JR/fget this :xP) @l_delta)))))
(JR/signature 'GDObject :jm_addX_1 "D" 'jm_addX_1)

    
(defn jm_setX_1_oD [this p_x]
  (let [ l_x p_x]
        (JR/invoke this :jm_setX_1 (JR/d2i l_x))))
(JR/signature 'GDObject :jm_setX_1 "D" 'jm_setX_1_oD)

(declare jm_setX_1_oD jm_setX_1_oI)
(defn jm_setX_1 [& jargs]
  (JR/overload "jm_setX_1" [["D" jm_setX_1_oD]["I" jm_setX_1_oI]] (rest jargs) jargs))

    
(defn jm_setX_1_oI [this p_x]
  (let [ l_x p_x]
        (JR/fset this :xP l_x)))
(JR/signature 'GDObject :jm_setX_1 "I" 'jm_setX_1_oI)

    
(defn jm_addY_1 [this p_change]
  (let [ l_change p_change l_delta (volatile! nil)]
        (JR/fset this :remainderY (JR/add (JR/fget this :remainderY) l_change))
        (vreset! l_delta (JR/i32 (java.lang.Math/round (double (JR/fget this :remainderY)))))
        (JR/fset this :remainderY (- (JR/fget this :remainderY) (double (JR/c2i @l_delta))))
        (JR/fset this :yP (unchecked-int (unchecked-add (JR/fget this :yP) @l_delta)))))
(JR/signature 'GDObject :jm_addY_1 "D" 'jm_addY_1)

    
(defn jm_setY_1_oD [this p_y]
  (let [ l_y p_y]
        (JR/invoke this :jm_setY_1 (JR/d2i l_y))))
(JR/signature 'GDObject :jm_setY_1 "D" 'jm_setY_1_oD)

(declare jm_setY_1_oD jm_setY_1_oI)
(defn jm_setY_1 [& jargs]
  (JR/overload "jm_setY_1" [["D" jm_setY_1_oD]["I" jm_setY_1_oI]] (rest jargs) jargs))

    
(defn jm_setY_1_oI [this p_y]
  (let [ l_y p_y]
        (JR/fset this :yP l_y)))
(JR/signature 'GDObject :jm_setY_1 "I" 'jm_setY_1_oI)

    
(defn jm_X_0 [this]
  (let []
        (JR/fget this :xP)))

    
(defn jm_Y_0 [this]
  (let []
        (JR/fget this :yP)))

    
(defn jm_AngleToObject_1 [this p_other]
  (let [ l_other p_other]
        (JR/invoke this :jm_AngleToPosition_2 (JR/invoke l_other :jm_CenterX_0) (JR/invoke l_other :jm_CenterY_0))))
(JR/signature 'GDObject :jm_AngleToObject_1 "Lorg/allbinary/game/layout/GDObject;" 'jm_AngleToObject_1)

    
(defn jm_AngleToPosition_2 [this p_x p_y]
  (let [ l_x p_x l_y p_y]
        (JR/i32 (java.lang.Math/round (double (java.lang.Math/toDegrees (double (java.lang.Math/atan2 (double (unchecked-int (unchecked-subtract l_y (JR/invoke this :jm_CenterY_0)))) (double (unchecked-int (unchecked-subtract l_x (JR/invoke this :jm_CenterX_0))))))))))))
(JR/signature 'GDObject :jm_AngleToPosition_2 "II" 'jm_AngleToPosition_2)

    
(defn jm_BoundingBoxLeft_0 [this]
  (let []
        (JR/invoke this :jm_X_0)))

    
(defn jm_BoundingBoxBottom_0 [this]
  (let []
        (JR/invoke this :jm_Y2_0)))

    
(defn jm_BoundingBoxTop_0 [this]
  (let []
        (JR/invoke this :jm_Y_0)))

    
(defn jm_XFromAngleAndDistance_2 [this p_degrees p_distance]
  (let [ l_degrees p_degrees l_distance p_distance]
        (JR/add (double (JR/c2i (JR/invoke this :jm_CenterX_0))) (* l_distance (java.lang.Math/cos (double (java.lang.Math/toRadians (double l_degrees))))))))
(JR/signature 'GDObject :jm_XFromAngleAndDistance_2 "DD" 'jm_XFromAngleAndDistance_2)

    
(defn jm_YFromAngleAndDistance_2 [this p_degrees p_distance]
  (let [ l_degrees p_degrees l_distance p_distance]
        (JR/add (double (JR/c2i (JR/invoke this :jm_CenterY_0))) (* l_distance (java.lang.Math/sin (double (java.lang.Math/toRadians (double l_degrees))))))))
(JR/signature 'GDObject :jm_YFromAngleAndDistance_2 "DD" 'jm_YFromAngleAndDistance_2)

    
(defn jm_BoundingBoxCenterX_0 [this]
  (let []
        (JR/invoke this :jm_CenterX_0)))

    
(defn jm_BoundingBoxCenterY_0 [this]
  (let []
        (JR/invoke this :jm_CenterY_0)))

    
(defn jm_BoundingBoxRight_0 [this]
  (let []
        (JR/invoke this :jm_X2_0)))

    
(defn jm_ScaleX_0 [this]
  (let []
        (JR/fget this :scaleX)))

    
(defn jm_ScaleY_0 [this]
  (let []
        (JR/fget this :scaleY)))

    
(defn jm_collisionParts_0 [this]
  (let []
        (if (and (>= (JR/fget this :animation) 0) (< (JR/fget this :animation) (JR/alen (JR/fget this :animationParts)))) (JR/aget* (JR/fget this :animationParts) (JR/fget this :animation)) (JR/fget this :centeredParts))))

    
(defn jm_intersectsCenteredParts_1 [this p_box]
  (let [ l_box p_box l_cx (volatile! nil) l_cy (volatile! nil) l_halfWidth (volatile! nil) l_halfHeight (volatile! nil) l_separated (volatile! nil) l_next (volatile! nil) l_nx (volatile! nil) l_ny (volatile! nil) l_radius (volatile! nil) l_min (volatile! nil) l_max (volatile! nil) l_distance (volatile! nil) l_point (volatile! nil) l_edge (volatile! nil) l_ (volatile! nil) l_vertices (volatile! nil)](JR/method
        (if (or (== (JR/fget this :scaleX) 0.0) (== (JR/fget this :scaleY) 0.0))
            (do
            (JR/jreturn false)))
        (vreset! l_cx (/ (double (- (- (JR/add (JR/invoke l_box :jm_X_0) (* (JR/fget l_box :width) 0.5)) (* (JR/fget l_box :boxOriginX) (abs (JR/fget l_box :scaleX)))) (JR/invoke this :jm_X_0))) (JR/fget this :scaleX)))
        (vreset! l_cy (/ (double (- (- (JR/add (JR/invoke l_box :jm_Y_0) (* (JR/fget l_box :height) 0.5)) (* (JR/fget l_box :boxOriginY) (abs (JR/fget l_box :scaleY)))) (JR/invoke this :jm_Y_0))) (JR/fget this :scaleY)))
        (vreset! l_halfWidth (abs (/ (double (* (JR/fget l_box :width) 0.5)) (JR/fget this :scaleX))))
        (vreset! l_halfHeight (abs (/ (double (* (JR/fget l_box :height) 0.5)) (JR/fget this :scaleY))))
        (let [jfe_N91643 (JR/invoke this :jm_collisionParts_0) jfi_N91643 (volatile! 0)]
            (JR/jfor false false (< @jfi_N91643 (JR/alen jfe_N91643)) (vswap! jfi_N91643 inc) (vreset! l_vertices (JR/aget* jfe_N91643 @jfi_N91643))
            (vreset! l_separated false)
            (do (vreset! l_edge (unchecked-int (unchecked-negate (JR/c2i 4))))
                (JR/jfor true true (< @l_edge (JR/alen @l_vertices)) (do (vreset! l_edge (unchecked-int (unchecked-add @l_edge 2))))
                (vreset! l_next (if (== (unchecked-int (unchecked-add @l_edge 2)) (JR/alen @l_vertices)) 0 (unchecked-int (unchecked-add @l_edge 2))))
                (vreset! l_nx (if (< @l_edge 0) (if (== @l_edge (unchecked-int (unchecked-negate (JR/c2i 4)))) 1 0) (- (JR/aget* @l_vertices (unchecked-int (unchecked-add @l_next 1))) (JR/aget* @l_vertices (unchecked-int (unchecked-add @l_edge 1))))))
                (vreset! l_ny (if (< @l_edge 0) (if (== @l_edge (unchecked-int (unchecked-negate (JR/c2i 2)))) 1 0) (- (JR/aget* @l_vertices @l_edge) (JR/aget* @l_vertices @l_next))))
                (if (and (== @l_nx 0.0) (== @l_ny 0.0))
                    (do
                    (JR/jcontinue)))
                (vreset! l_radius (JR/add (* @l_halfWidth (abs @l_nx)) (* @l_halfHeight (abs @l_ny))))
                (vreset! l_min java.lang.Double/POSITIVE_INFINITY)
                (vreset! l_max java.lang.Double/NEGATIVE_INFINITY)
                (do (vreset! l_point 0)
                    (JR/jfor false false (< @l_point (JR/alen @l_vertices)) (do (vreset! l_point (unchecked-int (unchecked-add @l_point 2))))
                    (vreset! l_distance (JR/add (* (- (JR/aget* @l_vertices @l_point) @l_cx) @l_nx) (* (- (JR/aget* @l_vertices (unchecked-int (unchecked-add @l_point 1))) @l_cy) @l_ny)))
                    (vreset! l_min (min @l_min @l_distance))
                    (vreset! l_max (max @l_max @l_distance))))
                (if (or (> @l_min @l_radius) (< @l_max (- @l_radius)))
                    (do
                    (vreset! l_separated true)
                    (JR/jbreak)))))
            (if (not @l_separated)
                (do
                (JR/jreturn true)))))
        false)))
(JR/signature 'GDObject :jm_intersectsCenteredParts_1 "Lorg/allbinary/game/layout/GDObject;" 'jm_intersectsCenteredParts_1)

    
(defn jm_rotateAboutOrigin_2 [this p_originX p_originY]
  (let [ l_originX p_originX l_originY p_originY l_radians (volatile! nil) l_cosine (volatile! nil) l_sine (volatile! nil) l_x (volatile! nil) l_y (volatile! nil)]
        (JR/fset this :centerAtOrigin true)
        (vreset! l_radians (java.lang.Math/toRadians (double (JR/invoke this :jm_Angle_0))))
        (vreset! l_cosine (java.lang.Math/cos (double @l_radians)))
        (vreset! l_sine (java.lang.Math/sin (double @l_radians)))
        (vreset! l_x (- (* (double (JR/c2i (JR/fget this :width))) 0.5) l_originX))
        (vreset! l_y (- (* (double (JR/c2i (JR/fget this :height))) 0.5) l_originY))
        (JR/fset this :boxOriginX (- (* (double (JR/c2i (JR/fget this :width))) 0.5) (- (* @l_x @l_cosine) (* @l_y @l_sine))))
        (JR/fset this :boxOriginY (- (* (double (JR/c2i (JR/fget this :height))) 0.5) (JR/add (* @l_x @l_sine) (* @l_y @l_cosine))))))
(JR/signature 'GDObject :jm_rotateAboutOrigin_2 "DD" 'jm_rotateAboutOrigin_2)

    
(defn jm_CenterX_0 [this]
  (let []
        (if (JR/fget this :centerAtOrigin) (JR/invoke this :jm_X_0) (unchecked-int (unchecked-subtract (unchecked-int (unchecked-add (JR/invoke this :jm_X_0) (JR/idiv (JR/fget this :width) 2))) (JR/d2i (* (double (JR/c2i (JR/fget this :width))) (JR/fget this :maskAnchorX))))))))

    
(defn jm_CenterY_0 [this]
  (let []
        (if (JR/fget this :centerAtOrigin) (JR/invoke this :jm_Y_0) (unchecked-int (unchecked-subtract (unchecked-int (unchecked-add (JR/invoke this :jm_Y_0) (JR/idiv (JR/fget this :height) 2))) (JR/d2i (* (double (JR/c2i (JR/fget this :height))) (JR/fget this :maskAnchorY))))))))

    
(defn jm_X2_0 [this]
  (let []
        (unchecked-int (unchecked-add (JR/fget this :xP) (JR/fget this :width)))))

    
(defn jm_Y2_0 [this]
  (let []
        (unchecked-int (unchecked-add (JR/fget this :yP) (JR/fget this :height)))))

    
(defn jm_PointX_1 [this p_point]
  (let [ l_point p_point l_adjustedAngle (volatile! nil) l_x (volatile! nil)]
        (vreset! l_adjustedAngle (JR/fget this :angleP))
        (JR/jwhile false false (> @l_adjustedAngle 359)
            (vreset! l_adjustedAngle (unchecked-int (unchecked-subtract @l_adjustedAngle 360))))
        (JR/jwhile false false (< @l_adjustedAngle 0)
            (vreset! l_adjustedAngle (unchecked-int (unchecked-add @l_adjustedAngle 360))))
        (vreset! l_x (JR/idiv (JR/i32 (* (JR/invoke (JR/fget this :noDecimalTrigTable) :jm_cos_1 @l_adjustedAngle) (unchecked-int (unchecked-subtract (unchecked-int (unchecked-subtract (JR/invoke l_point :jm_getX_0) (JR/fget this :halfWidth))) (JR/idiv (JR/fget this :halfWidth) 2))))) (JR/fget (JR/fget this :noDecimalTrigTable) :SCALE)))
        (JR/i32 (JR/add (JR/add (JR/f32 (JR/fget this :xP)) (* (JR/f32 @l_x) (JR/fget this :offsetX))) (JR/invoke (JR/fget this :offsetBehavior) :jm_PointX_1 (JR/fget this :halfWidth))))))
(JR/signature 'GDObject :jm_PointX_1 "Lorg/allbinary/graphics/GPoint;" 'jm_PointX_1)

    
(defn jm_PointY_1 [this p_point]
  (let [ l_point p_point l_adjustedAngle (volatile! nil) l_y (volatile! nil)]
        (vreset! l_adjustedAngle (JR/fget this :angleP))
        (JR/jwhile false false (> @l_adjustedAngle 359)
            (vreset! l_adjustedAngle (unchecked-int (unchecked-subtract @l_adjustedAngle 360))))
        (JR/jwhile false false (< @l_adjustedAngle 0)
            (vreset! l_adjustedAngle (unchecked-int (unchecked-add @l_adjustedAngle 360))))
        (if (> (JR/invoke l_point :jm_getX_0) (JR/fget this :halfWidth))
            (do
            (vreset! l_y (JR/idiv (JR/i32 (* (JR/invoke (JR/fget this :noDecimalTrigTable) :jm_sin_1 @l_adjustedAngle) (unchecked-int (unchecked-subtract (JR/invoke l_point :jm_getY_0) (JR/idiv (JR/fget this :halfHeight) 2))))) (JR/fget (JR/fget this :noDecimalTrigTable) :SCALE)))
            (JR/i32 (JR/add (JR/add (JR/f32 (JR/fget this :yP)) (* (JR/f32 @l_y) (JR/fget this :offsetY))) (JR/invoke (JR/fget this :offsetBehavior) :jm_PointY_1 (JR/fget this :halfHeight)))))
            (do
            (vreset! l_y (JR/idiv (JR/i32 (* (JR/invoke (JR/fget this :noDecimalTrigTable) :jm_sin_1 @l_adjustedAngle) (unchecked-int (unchecked-negate (JR/c2i (unchecked-int (unchecked-subtract (JR/invoke l_point :jm_getY_0) (JR/idiv (JR/fget this :halfHeight) 2)))))))) (JR/fget (JR/fget this :noDecimalTrigTable) :SCALE)))
            (JR/i32 (JR/add (JR/add (JR/f32 (JR/fget this :yP)) (* (JR/f32 @l_y) (JR/fget this :offsetY))) (JR/invoke (JR/fget this :offsetBehavior) :jm_PointY_1 (JR/fget this :halfHeight))))))))
(JR/signature 'GDObject :jm_PointY_1 "Lorg/allbinary/graphics/GPoint;" 'jm_PointY_1)

    
(defn jm_setAngle_1 [this p_angle]
  (let [ l_angle p_angle]
        (JR/fset this :angleP l_angle)))
(JR/signature 'GDObject :jm_setAngle_1 "S" 'jm_setAngle_1)

    
(defn jm_setAngle_2 [this p_angle p_gameLayer]
  (let [ l_angle p_angle l_gameLayer p_gameLayer l_adjustedAngle (volatile! nil) l_change (volatile! nil)]
        (JR/fset this :updateSinceSetAngle false)
        (vreset! l_adjustedAngle l_angle)
        (JR/jwhile false false (> @l_adjustedAngle 359)
            (vreset! l_adjustedAngle (JR/i16 (unchecked-int (unchecked-subtract @l_adjustedAngle 360)))))
        (JR/jwhile false false (< @l_adjustedAngle 0)
            (vreset! l_adjustedAngle (JR/i16 (unchecked-int (unchecked-add @l_adjustedAngle 360)))))
        (vreset! l_change (JR/i16 (unchecked-int (unchecked-subtract @l_adjustedAngle (JR/fget this :angleP)))))
        (JR/fset this :angleP @l_adjustedAngle)
        (JR/invoke l_gameLayer :jm_setRotation_1 @l_change)))
(JR/signature 'GDObject :jm_setAngle_2 "SLorg/allbinary/game/layer/GDGameLayer;" 'jm_setAngle_2)

    
(defn jm_Angle_1 [this p_gameLayer]
  (let [ l_gameLayer p_gameLayer]
        (JR/fget this :angleP)))
(JR/signature 'GDObject :jm_Angle_1 "Lorg/allbinary/game/layer/GDGameLayer;" 'jm_Angle_1)

    
(defn jm_Angle_0 [this]
  (let []
        (JR/fget this :angleP)))

    
(defn jm_Variable_1_oI [this p_value]
  (let [ l_value p_value]
        l_value))
(JR/signature 'GDObject :jm_Variable_1 "I" 'jm_Variable_1_oI)

(declare jm_Variable_1_oI jm_Variable_1_oF)
(defn jm_Variable_1 [& jargs]
  (JR/overload "jm_Variable_1" [["I" jm_Variable_1_oI]["F" jm_Variable_1_oF]] (rest jargs) jargs))

    
(defn jm_Variable_1_oF [this p_value]
  (let [ l_value p_value]
        l_value))
(JR/signature 'GDObject :jm_Variable_1 "F" 'jm_Variable_1_oF)

    
(defn jm_VariableChildCount_1_oAI [this p_array]
  (let [ l_array p_array]
        (JR/alen l_array)))
(JR/signature 'GDObject :jm_VariableChildCount_1 "[I" 'jm_VariableChildCount_1_oAI)

(declare jm_VariableChildCount_1_oAI jm_VariableChildCount_1_oALjava_lang_String_)
(defn jm_VariableChildCount_1 [& jargs]
  (JR/overload "jm_VariableChildCount_1" [["[I" jm_VariableChildCount_1_oAI]["[Ljava/lang/String;" jm_VariableChildCount_1_oALjava_lang_String_]] (rest jargs) jargs))

    
(defn jm_VariableChildCount_1_oALjava_lang_String_ [this p_array]
  (let [ l_array p_array]
        (JR/alen l_array)))
(JR/signature 'GDObject :jm_VariableChildCount_1 "[Ljava/lang/String;" 'jm_VariableChildCount_1_oALjava_lang_String_)

    
(defn jm_ObjectName_0 [this]
  (let []
        (JR/fget this :name)))

    
(defn jm_reset_0 [this]
  (let []
        nil))

    
(defn jm_getBehavior_1 [this p_index]
  (let [ l_index p_index]
        (JR/aget* (JR/fget this :behaviorArray) l_index)))
(JR/signature 'GDObject :jm_getBehavior_1 "I" 'jm_getBehavior_1)

    
(defn jm_toShortString_0 [this]
  (let [ l_commonSeps (volatile! nil) l_gdObjectStrings (volatile! nil) l_positionStrings (volatile! nil) l_commonLabels (volatile! nil) l_stringBuilder (volatile! nil)]
        (vreset! l_commonSeps (JR/scall 'CommonSeps :jm_getInstance_0))
        (vreset! l_gdObjectStrings (JR/scall 'GDObjectStrings :jm_getInstance_0))
        (vreset! l_positionStrings (JR/scall 'PositionStrings :jm_getInstance_0))
        (vreset! l_commonLabels (JR/scall 'CommonLabels :jm_getInstance_0))
        (vreset! l_stringBuilder (StringMaker/jnew_0))
        (JR/to-string-of (JR/invoke (JR/invoke (JR/invoke (JR/invoke (JR/invoke (JR/invoke (JR/invoke (JR/invoke (JR/invoke (JR/invoke (JR/invoke (JR/invoke @l_stringBuilder :jm_append_1 (JR/fget @l_gdObjectStrings :GDOBJECT)) :jm_append_1 (JR/fget (JR/scall 'CommonSeps :jm_getInstance_0) :COLON)) :jm_append_1 (JR/fget this :name)) :jm_append_1 (JR/fget @l_commonSeps :SPACE)) :jm_append_1 (JR/fget @l_positionStrings :X_LABEL)) :jm_appendint_1 (JR/fget this :xP)) :jm_append_1 (JR/fget @l_positionStrings :Y_LABEL)) :jm_appendint_1 (JR/fget this :yP)) :jm_append_1 (JR/fget @l_commonLabels :WIDTH_LABEL)) :jm_appendint_1 (JR/fget this :width)) :jm_append_1 (JR/fget @l_commonLabels :HEIGHT_LABEL)) :jm_appendint_1 (JR/fget this :height)))))

    
(defn jm_toString_0 [this]
  (let [ l_commonSeps (volatile! nil) l_graphicsStrings (volatile! nil) l_positionStrings (volatile! nil) l_commonLabels (volatile! nil) l_gdObjectStrings (volatile! nil) l_stringBuilder (volatile! nil)]
        (vreset! l_commonSeps (JR/scall 'CommonSeps :jm_getInstance_0))
        (vreset! l_graphicsStrings (JR/scall 'GraphicsStrings :jm_getInstance_0))
        (vreset! l_positionStrings (JR/scall 'PositionStrings :jm_getInstance_0))
        (vreset! l_commonLabels (JR/scall 'CommonLabels :jm_getInstance_0))
        (vreset! l_gdObjectStrings (JR/scall 'GDObjectStrings :jm_getInstance_0))
        (vreset! l_stringBuilder (StringMaker/jnew_0))
        (JR/to-string-of (JR/invoke (JR/invoke (JR/invoke (JR/invoke (JR/invoke (JR/invoke (JR/invoke (JR/invoke (JR/invoke (JR/invoke (JR/invoke (JR/invoke (JR/invoke (JR/invoke (JR/invoke (JR/invoke (JR/invoke (JR/invoke (JR/invoke (JR/invoke (JR/invoke (JR/invoke (JR/invoke (JR/invoke (JR/invoke (JR/invoke (JR/invoke (JR/invoke (JR/invoke (JR/invoke (JR/invoke (JR/invoke (JR/invoke (JR/invoke (JR/invoke (JR/invoke (JR/invoke (JR/invoke (JR/invoke (JR/invoke (JR/invoke (JR/invoke (JR/invoke @l_stringBuilder :jm_append_1 (JR/fget @l_gdObjectStrings :GDOBJECT)) :jm_append_1 (JR/fget (JR/scall 'CommonSeps :jm_getInstance_0) :COLON)) :jm_append_1 (JR/fget this :name)) :jm_appendint_1 (JR/invoke this :jm_hashCode_0)) :jm_append_1 (JR/fget @l_commonSeps :SPACE)) :jm_append_1 (JR/fget @l_positionStrings :X_LABEL)) :jm_appendint_1 (JR/fget this :xP)) :jm_append_1 (JR/fget @l_positionStrings :Y_LABEL)) :jm_appendint_1 (JR/fget this :yP)) :jm_append_1 (JR/fget @l_commonSeps :SPACE)) :jm_append_1 (JR/fget @l_positionStrings :Z_LABEL)) :jm_appendint_1 (JR/fget this :zOrder)) :jm_append_1 (JR/fget @l_commonSeps :SPACE)) :jm_append_1 (JR/fget @l_commonLabels :WIDTH_LABEL)) :jm_appendint_1 (JR/fget this :width)) :jm_append_1 (JR/fget @l_commonSeps :SPACE)) :jm_append_1 (JR/fget @l_commonLabels :HEIGHT_LABEL)) :jm_appendint_1 (JR/fget this :height)) :jm_append_1 (JR/fget @l_commonSeps :SPACE)) :jm_append_1 (JR/fget @l_commonLabels :WIDTH_LABEL)) :jm_appendint_1 (JR/fget this :halfWidth)) :jm_append_1 (JR/fget @l_commonSeps :SPACE)) :jm_append_1 (JR/fget @l_commonLabels :HEIGHT_LABEL)) :jm_appendint_1 (JR/fget this :halfHeight)) :jm_append_1 (JR/fget @l_commonSeps :SPACE)) :jm_append_1 (JR/fget @l_graphicsStrings :ANIMATION)) :jm_appendint_1 (JR/fget this :animation)) :jm_append_1 (JR/fget @l_commonSeps :SPACE)) :jm_append_1 (JR/fget @l_graphicsStrings :ANGLE)) :jm_append_1 (JR/fget @l_commonSeps :COLON)) :jm_appendint_1 (JR/fget this :angleP)) :jm_append_1 (JR/fget @l_commonSeps :SPACE)) :jm_append_1 (JR/fget @l_graphicsStrings :MOVEMENT_ANGLE)) :jm_append_1 (JR/fget @l_commonSeps :COLON)) :jm_appendint_1 (JR/fget this :movement_angle)) :jm_append_1 (JR/fget @l_commonSeps :SPACE)) :jm_append_1 (JR/fget @l_graphicsStrings :ROTATION)) :jm_append_1 (JR/fget @l_commonSeps :COLON)) :jm_appendfloat_1 (JR/fget this :rotationP)) :jm_append_1 (JR/fget @l_commonSeps :SPACE)) :jm_append_1 (JR/fget @l_graphicsStrings :OPACITY)) :jm_append_1 (JR/fget @l_commonSeps :COLON)) :jm_appendfloat_1 (JR/fget this :opacity)))))



