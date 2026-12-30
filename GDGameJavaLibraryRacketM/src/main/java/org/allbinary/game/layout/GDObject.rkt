#lang racket/base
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

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt"
  "../../../../java/lang/System.rkt"
  "../../../../java/lang/Double.rkt")
(lazy-require ["../../../../org/allbinary/game/configuration/feature/Features.rkt" (Features.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/game/layer/behavior/GDBehaviorUtil.rkt" (GDBehaviorUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/graphics/GraphicsStrings.rkt" (GraphicsStrings.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/graphics/color/BasicColorFactory.rkt" (BasicColorFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/graphics/opengles/OpenGLFeatureFactory.rkt" (OpenGLFeatureFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/string/CommonSeps.rkt" (CommonSeps.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/string/StringMaker.rkt" (StringMaker.jnew_0)])
(lazy-require ["../../../../org/allbinary/logic/string/StringUtil.rkt" (StringUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/math/NoDecimalTrigTable.rkt" (NoDecimalTrigTable.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/math/PositionStrings.rkt" (PositionStrings.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/string/CommonLabels.rkt" (CommonLabels.jm_getInstance_0)])
(lazy-require ["./GDInitialVariables.rkt" (GDInitialVariables.jm_getInstance_0)])
(lazy-require ["./BaseOffsetBehavior.rkt" (BaseOffsetBehavior.jm_getInstance_0)])
(lazy-require ["./GDVideoTimeline.rkt" (GDVideoTimeline.jnew_5 GDVideoTimeline.jstatic_EMPTY)])
(lazy-require ["./GDTurret.rkt" (GDTurret.jnew_7)])
(lazy-require ["./OffsetBehavior.rkt" (OffsetBehavior.jm_getInstance_0)])
(lazy-require ["./GDConfig.rkt" (GDConfig.jm_getInstance_0)])
(lazy-require ["./GDObjectStrings.rkt" (GDObjectStrings.jm_getInstance_0)])
(provide (all-defined-out))

(define GDObject%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.layout.GDObject")
    (field [f_logUtil JR.null])
    (field [f_noDecimalTrigTable JR.null])
    (field [f_initialVariables JR.null])
    (field [f_name JR.null])
    (field [f_type JR.null])
    (field [f_behaviorArray JR.null])
    (field [f_isBehaviorEnabledArray JR.null])
    (field [f_hasBehaviorArray JR.null])
    (field [f_offsetBehavior JR.null])
    (field [f_xP 0])
    (field [f_yP 0])
    (field [f_zOrder 0])
    (field [f_placementDepthBase 0])
    (field [f_gdLayerName JR.null])
    (field [f_sharedFrame JR.null])
    (field [f_rotationP 0.0])
    (field [f_rotationZP 0.0])
    (field [f_angleP 0])
    (field [f_movement_angle 0])
    (field [f_scaleX 0.0])
    (field [f_scaleY 0.0])
    (field [f_initScaleX 0.0])
    (field [f_initScaleY 0.0])
    (field [f_customScale 0.0])
    (field [f_maskAnchorX 0.0])
    (field [f_maskAnchorY 0.0])
    (field [f_animation 0])
    (field [f_video JR.null])
    (field [f_turrets JR.null])
    (field [f_timeScale 0.0])
    (field [f_animationMixingDuration 0.0])
    (field [f_opacity 0.0])
    (field [f_basicColor JR.null])
    (field [f_widthAtInitialScale 0])
    (field [f_heightAtInitialScale 0])
    (field [f_width 0])
    (field [f_height 0])
    (field [f_halfWidth 0])
    (field [f_halfHeight 0])
    (field [f_updateSinceSetAngle #f])
    (field [f_forceAngle 0])
    (field [f_remainderX 0.0])
    (field [f_remainderY 0.0])
    (field [f_centeredParts JR.null])
    (field [f_animationParts JR.null])
    (field [f_orbitSurface #f])
    (field [f_boxOriginX 0.0])
    (field [f_boxOriginY 0.0])
    (field [f_centerAtOrigin #f])
    (field [f_offsetX 0.0])
    (field [f_offsetY 0.0])
    (define/public (jm_configureTurret_7 _name _minimum _maximum _speedMax _acceleration _deceleration _rotate)
    (let ([_configured JR.null])
      (let/ec jreturn
        (set! _configured (JR.newArray JR.null (JR.i32 (+ (JR.length (JR.get-field f_turrets this)) 1))))
        (JR.arraycopy (JR.get-field f_turrets this) 0 _configured 0 (JR.length (JR.get-field f_turrets this)))
        (vector-set! _configured (JR.length (JR.get-field f_turrets this)) (GDTurret.jnew_7 _name _minimum _maximum _speedMax _acceleration _deceleration _rotate))
        (JR.set-field! f_turrets this _configured))))
    (define/public (jm_turret_1 _name)
    (let ([_turret JR.null])
      (let/ec jreturn
        (let/ec jbreak (JR.forEach (JR.get-field f_turrets this) (lambda (_turret)
                (let/ec jcontinue
            (when (JR.equals (JR.get-field f_name _turret) _name)
                (begin
                (jreturn _turret)))))))
        (raise (JR.newException "IllegalArgumentException" (JR.concat "Unknown turret " _name))))))
    (define/public (jm_configureClip_5 _frames _strip _rate _loop _volume)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_video this (GDVideoTimeline.jnew_5 _frames _strip _rate _loop _volume)))))
    (define/public (jm_set_4 jp1 jp2 jp3 jp4)
      (cond
        [(and (or (JR.null? jp1) (string? jp1)) (exact-integer? jp2) (exact-integer? jp3) (exact-integer? jp4))
         ((lambda (_unknown _x _y _zOrder)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_xP this _x)
        (JR.set-field! f_yP this _y)
        (JR.set-field! f_remainderX this 0.0)
        (JR.set-field! f_remainderY this 0.0)
        (JR.set-field! f_zOrder this _zOrder)
        (JR.set-field! f_placementDepthBase this 0)))) jp1 jp2 jp3 jp4)]
        [else
         ((lambda (_unknown _x _y _zOrder)
    (let ()
      (let/ec jreturn
        (JR.send this jm_set_4 _unknown (JR.castIntegral 'INT _x) (JR.castIntegral 'INT _y) _zOrder)))) jp1 jp2 jp3 jp4)]))
    (define/public (jm_updateScale_2 _scaleX _scaleY)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_initScaleX this _scaleX)
        (JR.set-field! f_initScaleY this _scaleY)
        (JR.send this jm_updateSize_2 (JR.castIntegral 'INT (JR.f32 (* (JR.f32 (JR.get-field f_width this)) _scaleX))) (JR.castIntegral 'INT (JR.f32 (* (JR.f32 (JR.get-field f_height this)) _scaleY)))))))
    (define/public (jm_updateSize_2 _width _height)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_width this _width)
        (JR.set-field! f_height this _height)
        (JR.set-field! f_halfWidth this (JR.idiv _width 2))
        (JR.set-field! f_halfHeight this (JR.idiv _height 2)))))
    (define/public (jm_hasEffect_1 _name)
    (let ()
      (let/ec jreturn
        (jreturn #f))))
    (define/public (jm_usesMultipleDirections_0)
    (let ()
      (let/ec jreturn
        (jreturn #f))))
    (define/public (jm_Direction_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send this jm_directionOrAngle_0)))))
    (define/public (jm_Animation_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_animation this)))))
    (define/public (jm_directionOrAngle_0)
    (let ([_angle JR.null][_normalized JR.null])
      (let/ec jreturn
        (set! _angle (JR.send this jm_Angle_0))
        (when (JR.send this jm_usesMultipleDirections_0)
            (begin
            (set! _normalized (remainder (JR.i32 (+ (remainder _angle 360) 360)) 360))
            (jreturn (remainder (JR.idiv (JR.i32 (+ _normalized 22)) 45) 8))))
        (jreturn _angle))))
    (define/public (jm_ForceAngle_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_forceAngle this)))))
    (define/public (jm_animationFrameCount_0)
    (let ()
      (let/ec jreturn
        (jreturn 0))))
    (define/public (jm_setAnimationByIndex_1 _index)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send this jm_setAnimation_1 (JR.send this jm_getAnimationFromIndex_1 _index))))))
    (define/public (jm_getAnimationFromIndex_1 _index)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_EMPTY_STRING (StringUtil.jm_getInstance_0))))))
    (define/public (jm_getAnimation_1 _animationName)
    (let ()
      (let/ec jreturn
        (raise (JR.newException "RuntimeException")))))
    (define/public (jm_setAnimation_1 _animationName)
    (let ()
      (let/ec jreturn
        (jreturn #f))))
    (define/public (jm_Width_1 _graphicsCanBeNull)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_width this)))))
    (define/public (jm_Height_1 _graphicsCanBeNull)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_height this)))))
    (define/public (jm_addX_1 _change)
    (let ([_delta JR.null])
      (let/ec jreturn
        (JR.update! (JR.get-field f_remainderX this) jold (+ jold _change))
        (set! _delta (JR.castIntegral 'INT (JR.round JR.d2l (JR.get-field f_remainderX this))))
        (JR.update! (JR.get-field f_remainderX this) jold (- jold (JR.toDouble _delta)))
        (JR.update! (JR.get-field f_xP this) jold (JR.i32 (+ jold _delta))))))
    (define/public (jm_setX_1 jp1)
      (cond
        [(and (exact-integer? jp1))
         ((lambda (_x)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_xP this _x)))) jp1)]
        [else
         ((lambda (_x)
    (let ()
      (let/ec jreturn
        (JR.send this jm_setX_1 (JR.castIntegral 'INT _x))))) jp1)]))
    (define/public (jm_addY_1 _change)
    (let ([_delta JR.null])
      (let/ec jreturn
        (JR.update! (JR.get-field f_remainderY this) jold (+ jold _change))
        (set! _delta (JR.castIntegral 'INT (JR.round JR.d2l (JR.get-field f_remainderY this))))
        (JR.update! (JR.get-field f_remainderY this) jold (- jold (JR.toDouble _delta)))
        (JR.update! (JR.get-field f_yP this) jold (JR.i32 (+ jold _delta))))))
    (define/public (jm_setY_1 jp1)
      (cond
        [(and (exact-integer? jp1))
         ((lambda (_y)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_yP this _y)))) jp1)]
        [else
         ((lambda (_y)
    (let ()
      (let/ec jreturn
        (JR.send this jm_setY_1 (JR.castIntegral 'INT _y))))) jp1)]))
    (define/public (jm_X_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_xP this)))))
    (define/public (jm_Y_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_yP this)))))
    (define/public (jm_AngleToObject_1 _other)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send this jm_AngleToPosition_2 (JR.send _other jm_CenterX_0) (JR.send _other jm_CenterY_0))))))
    (define/public (jm_AngleToPosition_2 _x _y)
    (let ()
      (let/ec jreturn
        (jreturn (JR.castIntegral 'INT (JR.round JR.d2l (toDegrees (atan2 (JR.i32 (- _y (JR.send this jm_CenterY_0))) (JR.i32 (- _x (JR.send this jm_CenterX_0)))))))))))
    (define/public (jm_BoundingBoxLeft_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send this jm_X_0)))))
    (define/public (jm_BoundingBoxBottom_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send this jm_Y2_0)))))
    (define/public (jm_BoundingBoxTop_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send this jm_Y_0)))))
    (define/public (jm_XFromAngleAndDistance_2 _degrees _distance)
    (let ()
      (let/ec jreturn
        (jreturn (+ (JR.toDouble (JR.send this jm_CenterX_0)) (* _distance (cos (toRadians _degrees))))))))
    (define/public (jm_YFromAngleAndDistance_2 _degrees _distance)
    (let ()
      (let/ec jreturn
        (jreturn (+ (JR.toDouble (JR.send this jm_CenterY_0)) (* _distance (sin (toRadians _degrees))))))))
    (define/public (jm_BoundingBoxCenterX_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send this jm_CenterX_0)))))
    (define/public (jm_BoundingBoxCenterY_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send this jm_CenterY_0)))))
    (define/public (jm_BoundingBoxRight_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send this jm_X2_0)))))
    (define/public (jm_ScaleX_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_scaleX this)))))
    (define/public (jm_ScaleY_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_scaleY this)))))
    (define/public (jm_collisionParts_0)
    (let ()
      (let/ec jreturn
        (jreturn (if (and (>= (JR.get-field f_animation this) 0) (< (JR.get-field f_animation this) (JR.length (JR.get-field f_animationParts this)))) (vector-ref (JR.get-field f_animationParts this) (JR.get-field f_animation this)) (JR.get-field f_centeredParts this))))))
    (define/public (jm_intersectsCenteredParts_1 _box)
    (let ([_cx JR.null][_cy JR.null][_halfWidth JR.null][_halfHeight JR.null][_separated JR.null][_next JR.null][_nx JR.null][_ny JR.null][_radius JR.null][_min JR.null][_max JR.null][_distance JR.null][_point JR.null][_edge JR.null][_vertices JR.null])
      (let/ec jreturn
        (when (or (= (JR.get-field f_scaleX this) 0.0) (= (JR.get-field f_scaleY this) 0.0))
            (begin
            (jreturn #f)))
        (set! _cx (JR.fdiv (JR.i32 (- (JR.i32 (- (JR.i32 (+ (JR.send _box jm_X_0) (* (JR.get-field f_width _box) 0.5))) (* (JR.get-field f_boxOriginX _box) (abs (JR.get-field f_scaleX _box))))) (JR.send this jm_X_0))) (JR.get-field f_scaleX this)))
        (set! _cy (JR.fdiv (JR.i32 (- (JR.i32 (- (JR.i32 (+ (JR.send _box jm_Y_0) (* (JR.get-field f_height _box) 0.5))) (* (JR.get-field f_boxOriginY _box) (abs (JR.get-field f_scaleY _box))))) (JR.send this jm_Y_0))) (JR.get-field f_scaleY this)))
        (set! _halfWidth (JR.toDouble (abs (JR.fdiv (* (JR.get-field f_width _box) 0.5) (JR.get-field f_scaleX this)))))
        (set! _halfHeight (JR.toDouble (abs (JR.fdiv (* (JR.get-field f_height _box) 0.5) (JR.get-field f_scaleY this)))))
        (let/ec jbreak (JR.forEach (JR.send this jm_collisionParts_0) (lambda (_vertices)
                (let/ec jcontinue
            (set! _separated #f)
            (begin
                (set! _edge (JR.i32 (- 4)))
                (let/ec jbreak (let jloop () (when (< _edge (JR.length _vertices))
                    (let/ec jcontinue
                (set! _next (if (= (JR.i32 (+ _edge 2)) (JR.length _vertices)) 0 (JR.i32 (+ _edge 2))))
                (set! _nx (if (< _edge 0) (JR.toDouble (if (= _edge (JR.i32 (- 4))) 1 0)) (- (vector-ref _vertices (JR.i32 (+ _next 1))) (vector-ref _vertices (JR.i32 (+ _edge 1))))))
                (set! _ny (if (< _edge 0) (JR.toDouble (if (= _edge (JR.i32 (- 2))) 1 0)) (- (vector-ref _vertices _edge) (vector-ref _vertices _next))))
                (when (and (= _nx 0.0) (= _ny 0.0))
                    (begin
                    (jcontinue (void))))
                (set! _radius (+ (* _halfWidth (JR.toDouble (abs _nx))) (* _halfHeight (JR.toDouble (abs _ny)))))
                (set! _min (Double.jstatic_POSITIVE_INFINITY))
                (set! _max (Double.jstatic_NEGATIVE_INFINITY))
                (begin
                    (set! _point 0)
                    (let/ec jbreak (let jloop () (when (< _point (JR.length _vertices))
                        (let/ec jcontinue
                    (set! _distance (+ (* (- (vector-ref _vertices _point) _cx) _nx) (* (- (vector-ref _vertices (JR.i32 (+ _point 1))) _cy) _ny)))
                    (set! _min (JR.toDouble (min _min _distance)))
                    (set! _max (JR.toDouble (max _max _distance))))
                        (set! _point (JR.i32 (+ _point 2))) (jloop)))))
                (when (or (> _min _radius) (< _max (- _radius)))
                    (begin
                    (set! _separated #t)
                    (jbreak (void)))))
                    (set! _edge (JR.i32 (+ _edge 2))) (jloop)))))
            (when (not _separated)
                (begin
                (jreturn #t)))))))
        (jreturn #f))))
    (define/public (jm_rotateAboutOrigin_2 _originX _originY)
    (let ([_radians JR.null][_cosine JR.null][_sine JR.null][_x JR.null][_y JR.null])
      (let/ec jreturn
        (JR.set-field! f_centerAtOrigin this #t)
        (set! _radians (toRadians (JR.send this jm_Angle_0)))
        (set! _cosine (cos _radians))
        (set! _sine (sin _radians))
        (set! _x (- (* (JR.toDouble (JR.get-field f_width this)) 0.5) _originX))
        (set! _y (- (* (JR.toDouble (JR.get-field f_height this)) 0.5) _originY))
        (JR.set-field! f_boxOriginX this (- (* (JR.toDouble (JR.get-field f_width this)) 0.5) (- (* _x _cosine) (* _y _sine))))
        (JR.set-field! f_boxOriginY this (- (* (JR.toDouble (JR.get-field f_height this)) 0.5) (+ (* _x _sine) (* _y _cosine)))))))
    (define/public (jm_CenterX_0)
    (let ()
      (let/ec jreturn
        (jreturn (if (JR.get-field f_centerAtOrigin this) (JR.send this jm_X_0) (JR.i32 (- (JR.i32 (+ (JR.send this jm_X_0) (JR.idiv (JR.get-field f_width this) 2))) (JR.castIntegral 'INT (* (JR.toDouble (JR.get-field f_width this)) (JR.get-field f_maskAnchorX this))))))))))
    (define/public (jm_CenterY_0)
    (let ()
      (let/ec jreturn
        (jreturn (if (JR.get-field f_centerAtOrigin this) (JR.send this jm_Y_0) (JR.i32 (- (JR.i32 (+ (JR.send this jm_Y_0) (JR.idiv (JR.get-field f_height this) 2))) (JR.castIntegral 'INT (* (JR.toDouble (JR.get-field f_height this)) (JR.get-field f_maskAnchorY this))))))))))
    (define/public (jm_X2_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.i32 (+ (JR.get-field f_xP this) (JR.get-field f_width this)))))))
    (define/public (jm_Y2_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.i32 (+ (JR.get-field f_yP this) (JR.get-field f_height this)))))))
    (define/public (jm_PointX_1 _point)
    (let ([_adjustedAngle JR.null][_x JR.null])
      (let/ec jreturn
        (set! _adjustedAngle (JR.get-field f_angleP this))
        (let/ec jbreak (let jloop () (when (> _adjustedAngle 359)
                (let/ec jcontinue
            (set! _adjustedAngle (JR.i32 (- _adjustedAngle 360)))) (jloop))))
        (let/ec jbreak (let jloop () (when (< _adjustedAngle 0)
                (let/ec jcontinue
            (set! _adjustedAngle (JR.i32 (+ _adjustedAngle 360)))) (jloop))))
        (set! _x (JR.idiv (JR.castIntegral 'INT (JR.i64 (* (JR.send (JR.get-field f_noDecimalTrigTable this) jm_cos_1 _adjustedAngle) (JR.i32 (- (JR.i32 (- (JR.send _point jm_getX_0) (JR.get-field f_halfWidth this))) (JR.idiv (JR.get-field f_halfWidth this) 2)))))) (JR.get-field f_SCALE (JR.get-field f_noDecimalTrigTable this))))
        (jreturn (JR.castIntegral 'INT (+ (JR.f32 (+ (JR.f32 (JR.get-field f_xP this)) (JR.f32 (* (JR.f32 _x) (JR.get-field f_offsetX this))))) (JR.send (JR.get-field f_offsetBehavior this) jm_PointX_1 (JR.get-field f_halfWidth this))))))))
    (define/public (jm_PointY_1 _point)
    (let ([_adjustedAngle JR.null][_y JR.null])
      (let/ec jreturn
        (set! _adjustedAngle (JR.get-field f_angleP this))
        (let/ec jbreak (let jloop () (when (> _adjustedAngle 359)
                (let/ec jcontinue
            (set! _adjustedAngle (JR.i32 (- _adjustedAngle 360)))) (jloop))))
        (let/ec jbreak (let jloop () (when (< _adjustedAngle 0)
                (let/ec jcontinue
            (set! _adjustedAngle (JR.i32 (+ _adjustedAngle 360)))) (jloop))))
        (if (> (JR.send _point jm_getX_0) (JR.get-field f_halfWidth this))
            (begin
            (set! _y (JR.idiv (JR.castIntegral 'INT (JR.i64 (* (JR.send (JR.get-field f_noDecimalTrigTable this) jm_sin_1 _adjustedAngle) (JR.i32 (- (JR.send _point jm_getY_0) (JR.idiv (JR.get-field f_halfHeight this) 2)))))) (JR.get-field f_SCALE (JR.get-field f_noDecimalTrigTable this))))
            (jreturn (JR.castIntegral 'INT (+ (JR.f32 (+ (JR.f32 (JR.get-field f_yP this)) (JR.f32 (* (JR.f32 _y) (JR.get-field f_offsetY this))))) (JR.send (JR.get-field f_offsetBehavior this) jm_PointY_1 (JR.get-field f_halfHeight this))))))
            (begin
            (set! _y (JR.idiv (JR.castIntegral 'INT (JR.i64 (* (JR.send (JR.get-field f_noDecimalTrigTable this) jm_sin_1 _adjustedAngle) (JR.i32 (- (JR.i32 (- (JR.send _point jm_getY_0) (JR.idiv (JR.get-field f_halfHeight this) 2)))))))) (JR.get-field f_SCALE (JR.get-field f_noDecimalTrigTable this))))
            (jreturn (JR.castIntegral 'INT (+ (JR.f32 (+ (JR.f32 (JR.get-field f_yP this)) (JR.f32 (* (JR.f32 _y) (JR.get-field f_offsetY this))))) (JR.send (JR.get-field f_offsetBehavior this) jm_PointY_1 (JR.get-field f_halfHeight this))))))))))
    (define/public (jm_setAngle_1 _angle)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_angleP this _angle))))
    (define/public (jm_setAngle_2 _angle _gameLayer)
    (let ([_adjustedAngle JR.null][_change JR.null])
      (let/ec jreturn
        (JR.set-field! f_updateSinceSetAngle this #f)
        (set! _adjustedAngle _angle)
        (let/ec jbreak (let jloop () (when (> _adjustedAngle 359)
                (let/ec jcontinue
            (set! _adjustedAngle (JR.i16 (JR.i32 (- _adjustedAngle 360))))) (jloop))))
        (let/ec jbreak (let jloop () (when (< _adjustedAngle 0)
                (let/ec jcontinue
            (set! _adjustedAngle (JR.i16 (JR.i32 (+ _adjustedAngle 360))))) (jloop))))
        (set! _change (JR.castIntegral 'SHORT (JR.i32 (- _adjustedAngle (JR.get-field f_angleP this)))))
        (JR.set-field! f_angleP this _adjustedAngle)
        (JR.send _gameLayer jm_setRotation_1 _change))))
    (define/public (jm_Angle_1 _gameLayer)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_angleP this)))))
    (define/public (jm_Angle_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_angleP this)))))
    (define/public (jm_Variable_1 jp1)
      (cond
        [(and (exact-integer? jp1))
         ((lambda (_value)
    (let ()
      (let/ec jreturn
        (jreturn _value)))) jp1)]
        [else
         ((lambda (_value)
    (let ()
      (let/ec jreturn
        (jreturn _value)))) jp1)]))
    (define/public (jm_VariableChildCount_1 jp1)
      (cond
        [(and (or (JR.null? jp1) (JR.arrayOf? jp1 #\I)))
         ((lambda (_array)
    (let ()
      (let/ec jreturn
        (jreturn (JR.length _array))))) jp1)]
        [else
         ((lambda (_array)
    (let ()
      (let/ec jreturn
        (jreturn (JR.length _array))))) jp1)]))
    (define/public (jm_ObjectName_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_name this)))))
    (define/public (jm_reset_0)
    (let ()
      (let/ec jreturn (void))))
    (define/public (jm_getBehavior_1 _index)
    (let ()
      (let/ec jreturn
        (jreturn (vector-ref (JR.get-field f_behaviorArray this) _index)))))
    (define/public (jm_toShortString_0)
    (let ([_commonSeps JR.null][_gdObjectStrings JR.null][_positionStrings JR.null][_commonLabels JR.null][_stringBuilder JR.null])
      (let/ec jreturn
        (set! _commonSeps (CommonSeps.jm_getInstance_0))
        (set! _gdObjectStrings (GDObjectStrings.jm_getInstance_0))
        (set! _positionStrings (PositionStrings.jm_getInstance_0))
        (set! _commonLabels (CommonLabels.jm_getInstance_0))
        (set! _stringBuilder (StringMaker.jnew_0))
        (jreturn (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send _stringBuilder jm_append_1 (JR.get-field f_GDOBJECT _gdObjectStrings)) jm_append_1 (JR.get-field f_COLON (CommonSeps.jm_getInstance_0))) jm_append_1 (JR.get-field f_name this)) jm_append_1 (JR.get-field f_SPACE _commonSeps)) jm_append_1 (JR.get-field f_X_LABEL _positionStrings)) jm_appendint_1 (JR.get-field f_xP this)) jm_append_1 (JR.get-field f_Y_LABEL _positionStrings)) jm_appendint_1 (JR.get-field f_yP this)) jm_append_1 (JR.get-field f_WIDTH_LABEL _commonLabels)) jm_appendint_1 (JR.get-field f_width this)) jm_append_1 (JR.get-field f_HEIGHT_LABEL _commonLabels)) jm_appendint_1 (JR.get-field f_height this)) jm_toString_0)))))
    (define/override (jm_toString_0)
    (let ([_commonSeps JR.null][_graphicsStrings JR.null][_positionStrings JR.null][_commonLabels JR.null][_gdObjectStrings JR.null][_stringBuilder JR.null])
      (let/ec jreturn
        (set! _commonSeps (CommonSeps.jm_getInstance_0))
        (set! _graphicsStrings (GraphicsStrings.jm_getInstance_0))
        (set! _positionStrings (PositionStrings.jm_getInstance_0))
        (set! _commonLabels (CommonLabels.jm_getInstance_0))
        (set! _gdObjectStrings (GDObjectStrings.jm_getInstance_0))
        (set! _stringBuilder (StringMaker.jnew_0))
        (jreturn (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send _stringBuilder jm_append_1 (JR.get-field f_GDOBJECT _gdObjectStrings)) jm_append_1 (JR.get-field f_COLON (CommonSeps.jm_getInstance_0))) jm_append_1 (JR.get-field f_name this)) jm_appendint_1 (JR.send this jm_hashCode_0)) jm_append_1 (JR.get-field f_SPACE _commonSeps)) jm_append_1 (JR.get-field f_X_LABEL _positionStrings)) jm_appendint_1 (JR.get-field f_xP this)) jm_append_1 (JR.get-field f_Y_LABEL _positionStrings)) jm_appendint_1 (JR.get-field f_yP this)) jm_append_1 (JR.get-field f_SPACE _commonSeps)) jm_append_1 (JR.get-field f_Z_LABEL _positionStrings)) jm_appendint_1 (JR.get-field f_zOrder this)) jm_append_1 (JR.get-field f_SPACE _commonSeps)) jm_append_1 (JR.get-field f_WIDTH_LABEL _commonLabels)) jm_appendint_1 (JR.get-field f_width this)) jm_append_1 (JR.get-field f_SPACE _commonSeps)) jm_append_1 (JR.get-field f_HEIGHT_LABEL _commonLabels)) jm_appendint_1 (JR.get-field f_height this)) jm_append_1 (JR.get-field f_SPACE _commonSeps)) jm_append_1 (JR.get-field f_WIDTH_LABEL _commonLabels)) jm_appendint_1 (JR.get-field f_halfWidth this)) jm_append_1 (JR.get-field f_SPACE _commonSeps)) jm_append_1 (JR.get-field f_HEIGHT_LABEL _commonLabels)) jm_appendint_1 (JR.get-field f_halfHeight this)) jm_append_1 (JR.get-field f_SPACE _commonSeps)) jm_append_1 (JR.get-field f_ANIMATION _graphicsStrings)) jm_appendint_1 (JR.get-field f_animation this)) jm_append_1 (JR.get-field f_SPACE _commonSeps)) jm_append_1 (JR.get-field f_ANGLE _graphicsStrings)) jm_append_1 (JR.get-field f_COLON _commonSeps)) jm_appendint_1 (JR.get-field f_angleP this)) jm_append_1 (JR.get-field f_SPACE _commonSeps)) jm_append_1 (JR.get-field f_MOVEMENT_ANGLE _graphicsStrings)) jm_append_1 (JR.get-field f_COLON _commonSeps)) jm_appendint_1 (JR.get-field f_movement_angle this)) jm_append_1 (JR.get-field f_SPACE _commonSeps)) jm_append_1 (JR.get-field f_ROTATION _graphicsStrings)) jm_append_1 (JR.get-field f_COLON _commonSeps)) jm_appendfloat_1 (JR.get-field f_rotationP this)) jm_append_1 (JR.get-field f_SPACE _commonSeps)) jm_append_1 (JR.get-field f_OPACITY _graphicsStrings)) jm_append_1 (JR.get-field f_COLON _commonSeps)) jm_appendfloat_1 (JR.get-field f_opacity this)) jm_toString_0)))))))
(define (GDObject.jclassValue) GDObject%)
(JR.registerType "GDObject" GDObject%)

(define GDObject.jcell_NO_SHARED_FRAME 'jnone)
(define (GDObject.jstatic_NO_SHARED_FRAME)
  (when (eq? GDObject.jcell_NO_SHARED_FRAME 'jnone) (set! GDObject.jcell_NO_SHARED_FRAME (JR.newArray JR.null 0)))
  GDObject.jcell_NO_SHARED_FRAME)
(define (GDObject.jsetstatic_NO_SHARED_FRAME value) (set! GDObject.jcell_NO_SHARED_FRAME value))

(define GDObject.jcell_NO_TURRETS 'jnone)
(define (GDObject.jstatic_NO_TURRETS)
  (when (eq? GDObject.jcell_NO_TURRETS 'jnone) (set! GDObject.jcell_NO_TURRETS (JR.newArray JR.null 0)))
  GDObject.jcell_NO_TURRETS)
(define (GDObject.jsetstatic_NO_TURRETS value) (set! GDObject.jcell_NO_TURRETS value))

(define GDObject.jcell_NO_PARTS 'jnone)
(define (GDObject.jstatic_NO_PARTS)
  (when (eq? GDObject.jcell_NO_PARTS 'jnone) (set! GDObject.jcell_NO_PARTS (JR.newArray JR.null 0)))
  GDObject.jcell_NO_PARTS)
(define (GDObject.jsetstatic_NO_PARTS value) (set! GDObject.jcell_NO_PARTS value))

(define GDObject.jcell_NO_ANIMATION_PARTS 'jnone)
(define (GDObject.jstatic_NO_ANIMATION_PARTS)
  (when (eq? GDObject.jcell_NO_ANIMATION_PARTS 'jnone) (set! GDObject.jcell_NO_ANIMATION_PARTS (JR.newArray JR.null 0)))
  GDObject.jcell_NO_ANIMATION_PARTS)
(define (GDObject.jsetstatic_NO_ANIMATION_PARTS value) (set! GDObject.jcell_NO_ANIMATION_PARTS value))

(define (GDObject.jinit_4 this _width _height _name _type)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (set-field! f_noDecimalTrigTable this (NoDecimalTrigTable.jm_getInstance_0))
    (set-field! f_initialVariables this (GDInitialVariables.jm_getInstance_0))
    
    
    (set-field! f_behaviorArray this (JR.newArray JR.null (JR.get-field f_MAX (GDBehaviorUtil.jm_getInstance_0))))
    (set-field! f_isBehaviorEnabledArray this (JR.newTypedArray #\Z #f 10))
    (set-field! f_hasBehaviorArray this (JR.newTypedArray #\Z #f 10))
    
    
    
    
    
    (set-field! f_gdLayerName this "")
    (set-field! f_sharedFrame this (GDObject.jstatic_NO_SHARED_FRAME))
    
    
    
    
    (set-field! f_scaleX this (JR.f32 1.0))
    (set-field! f_scaleY this (JR.f32 1.0))
    (set-field! f_initScaleX this (JR.f32 1.0))
    (set-field! f_initScaleY this (JR.f32 1.0))
    (set-field! f_customScale this (JR.f32 1.0))
    
    
    
    (set-field! f_video this (GDVideoTimeline.jstatic_EMPTY))
    (set-field! f_turrets this (GDObject.jstatic_NO_TURRETS))
    (set-field! f_timeScale this (JR.f32 1.0))
    
    (set-field! f_opacity this 255.0)
    (set-field! f_basicColor this (JR.get-field f_NULL_COLOR (BasicColorFactory.jm_getInstance_0)))
    
    
    
    
    
    
    
    (set-field! f_forceAngle this 0)
    
    
    (set-field! f_centeredParts this (GDObject.jstatic_NO_PARTS))
    (set-field! f_animationParts this (GDObject.jstatic_NO_ANIMATION_PARTS))
    
    
    
    
    (set-field! f_offsetX this (JR.send (GDConfig.jm_getInstance_0) jm_getInverseScale_0))
    (set-field! f_offsetY this (JR.f32 1.00))
    (let ([_features JR.null][_openGLFeatureFactory JR.null])
      (let/ec jreturn
        (JR.set-field! f_name this _name)
        (JR.set-field! f_type this _type)
        (JR.send this jm_updateSize_2 _width _height)
        (set! _features (Features.jm_getInstance_0))
        (set! _openGLFeatureFactory (OpenGLFeatureFactory.jm_getInstance_0))
        (if (or (JR.send _features jm_isFeature_1 (JR.get-field f_OPENGL_2D_AND_3D _openGLFeatureFactory)) (JR.send _features jm_isFeature_1 (JR.get-field f_OPENGL_3D _openGLFeatureFactory)))
            (begin
            (JR.set-field! f_offsetBehavior this (BaseOffsetBehavior.jm_getInstance_0)))
            (begin
            (JR.set-field! f_offsetBehavior this (OffsetBehavior.jm_getInstance_0)))))))
(define (GDObject.jnew_4 _width _height _name _type)
  (define this (new GDObject% [jclass "GDObject"]))
  (GDObject.jinit_4 this _width _height _name _type)
  this)



