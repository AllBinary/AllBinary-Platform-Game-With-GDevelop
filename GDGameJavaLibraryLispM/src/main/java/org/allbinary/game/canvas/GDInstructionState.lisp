;;;; Generated Code Do Not Modify
;;;; package org.allbinary.game.canvas

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

; Mutable state shared by the instruction nodes of one scene. 
(defclass GDInstructionState (JObject)
  ((f_dialogue :initform nil)
   (f_layerManager :initform nil)
   (f_variables :initform nil)
   (f_quests :initform nil)
   (f_layerTimeScale :initform nil)
   (f_cameraZooms :initform nil)
   (f_dungeonLayers :initform nil)
   (f_cameraAngles :initform nil)
   (f_cameraX :initform nil)
   (f_cameraY :initform nil)
   (f_originalColors :initform nil)
   (f_effects :initform nil)
   (f_storage :initform nil)
   (f_down :initform nil)
   (f_pressed :initform nil)
   (f_released :initform nil)
   (f_releasedControllers :initform nil)
   (f_voiceRecognition :initform nil)
   (f_controllerPresses :initform nil)
   (f_controllerReleases :initform nil)
   (f_heldButtons :initform nil)
   (f_controllerDown :initform nil)
   (f_sceneStarted :initform nil)
   (f_fades :initform nil)
   (f_responses :initform nil)
   (f_heldEvents :initform nil)
   (f_opened :initform nil)
   (f_resumed :initform nil)
   (f_touchStarted :initform nil)
   (f_attracted :initform nil)
   (f_curves :initform nil)
   (f_swipe :initform nil)
   (f_objectSwipe :initform nil)
   (f_touchStarts :initform nil)
   (f_touchEnds :initform nil)
   (f_layerListMap :initform nil)
   (f_touchPoints :initform nil)
   (f_structureStrings :initform nil)
   (f_clickedObject :initform nil)
   (f_pressedPoints :initform nil)
   (f_clickStarts :initform nil)
   (f_clickEnds :initform nil)
   (f_layersVisible :initform nil)
   (f_disabledBehaviors :initform nil)
   (f_bombCandidates :initform nil)
   (f_stacks :initform nil)
   (f_flipNames :initform nil)
   (f_spritePoints :initform nil)
   (f_reflections :initform nil)
   (f_pressedButton :initform 0)
   (f_pressNumber :initform 0)
   (f_randomIndex :initform 0)
   (f_selectorStart :initform 0)
   (f_switches :initform nil)
   (f_previousSwitches :initform nil)
   (f_selectedTool :initform nil)
   (f_shadows :initform nil)
   (f_panelControls :initform nil)
   (f_eventForces :initform nil)
   (f_joystickPads :initform nil)
   (f_stickAngles :initform nil)
   (f_touchSticks :initform nil)
   (f_idlePoint :initform nil)
   (f_dialogs :initform nil)
   (f_titleClicks :initform nil)
   (f_orbits :initform nil)
   (f_sceneFractions :initform nil)
   (f_eventNumbers :initform nil)
   (f_groupCamera :initform nil)
   (f_drags :initform nil)
   (f_dropped :initform nil)
   (f_dragOrigins :initform nil)
   (f_dragReturns :initform nil)
   (f_cancelledDrags :initform nil)
   (f_spawners :initform nil)
   (f_linkMotion :initform nil)
   (f_sliderValues :initform nil)
   (f_sliderMaximum :initform nil)
   (f_viewControls :initform nil)
   (f_controlPointers :initform nil)
   (f_sampledX :initform 0)
   (f_sampledY :initform 0)
   (f_sampledColor :initform 0)
   (f_sampled :initform nil)
   (f_strokeLayers :initform nil)
   (f_strokeBackground :initform 0)
   (f_displayImageUnavailable :initform nil)
   (f_noise :initform nil)
   (f_fieldPaths :initform nil)
   (f_noiseFrequencies :initform nil)
   (f_noiseOctaves :initform nil)
   (f_noisePersistence :initform nil)
   (f_noiseLacunarity :initform nil)
   (f_rayX :initform 0.0d0)
   (f_rayY :initform 0.0d0)
   (f_rayZ :initform 0.0d0)
   (f_rayDX :initform 0.0d0)
   (f_rayDY :initform 0.0d0)
   (f_rayDZ :initform 0.0d0)
   (f_intersectionX :initform 0.0d0)
   (f_intersectionY :initform 0.0d0)
   (f_hasViewRay :initform nil)
   (f_cameraPitch :initform 0.0d0)
   (f_cameraYaw :initform 0.0d0)
   (f_relativePointer :initform nil)
   (f_timeScale :initform 0.0d0)
   (f_dialogueDelta :initform 0.0d0)
   (f_orientationListening :initform nil)
   (f_orientationAvailable :initform nil)
   (f_orientationFromDevice :initform nil)
   (f_alpha :initform 0.0d0)
   (f_beta :initform 0.0d0)
   (f_gamma :initform 0.0d0)
   (f_saves :initform nil)
   (f_flock :initform nil)
   (f_vibration :initform nil)
   (f_sceneMillis :initform 0)
   (f_objectTimers :initform nil)
   (f_tweens :initform nil)
   (f_cursorSampleFrame :initform 0)
   (f_lastCursorMotion :initform 0)
   (f_cursorX :initform 0)
   (f_cursorY :initform 0)
   (f_movedCursor :initform nil)
   (f_deferred :initform nil)
   (f_timerStarts :initform nil)
   (f_pausedTimers :initform nil)
   (f_sceneRemainder :initform 0.0d0)
   (f_layerRemainders :initform nil)
   (f_layerDeltas :initform nil)
   (f_frameTimes :initform nil)
   (f_framesPerSecond :initform 0.0d0)
   (f_frameIndex :initform 0)
   (f_generation :initform 0)
   (f_lights :initform nil)
   (f_topDown :initform nil)
   (f_roomCamera :initform nil)
   (f_unitSelection :initform nil)
   (f_sliderNumbers :initform nil)
   (f_paths :initform nil)
   (f_navigation :initform nil)
   (f_flashes :initform nil)
   (f_platforms :initform nil)
   (f_hedgehog :initform nil)
   (f_worlds :initform nil)
   (f_jointConnectors :initform nil)
   (f_externalX :initform 0)
   (f_externalY :initform 0)
   (f_worldImages :initform nil)
   (f_followedViews :initform nil)
   (f_followLimits :initform nil)
   (f_lastPressedCode :initform 0)
   (f_keySeen :initform nil)
   (f_polledLetters :initform 0)
   (f_controllerNames :initform nil)
   (f_controllerButtons :initform nil)
   (f_lastButtonIds :initform nil)
   (f_stickPositions :initform nil)
   (f_pollsSpace :initform nil)
   (f_pollsControl :initform nil)
   (f_releasedGroups :initform nil)
   (f_linkedPresses :initform nil)
   (f_nearestByNode :initform nil)
   (f_instanceRandom :initform nil)
   (f_instancePicks :initform nil)
   (f_oscillations :initform nil)
   (f_attachments :initform nil)
   (f_depthOffsets :initform nil)
   (f_creationDepths :initform nil)
   (f_initialDepthPending :initform nil)
   (f_initialDepthChecked :initform nil)))

; The SwipeGesture extension tracks a single left button or touch in scene time.
(defclass GDInstructionState_Swipe (JObject)
  ((f_enabled :initform nil)
   (f_active :initform nil)
   (f_pointer :initform 0)
   (f_start :initform 0)
   (f_end :initform 0)
   (f_endFrame :initform 0)
   (f_x :initform 0)
   (f_y :initform 0)
   (f_lastX :initform 0)
   (f_lastY :initform 0)
   (f_layer :initform nil)))

(defun GDInstructionState_Swipe.jnew_0 ()
  (let ((this (make-instance 'GDInstructionState_Swipe)))
    (JR.rememberOuter this)
    (GDInstructionState_Swipe.jinit_0 this)
    this))

(defun GDInstructionState_Swipe.jinit_0 (this)
        
        
        
        
        
        (setf (slot-value this 'f_endFrame) (JR.i64 (JR.i32 (- 1))))
        
        
        
        
        (setf (slot-value this 'f_layer) "")
  this)

        
(unless (fboundp 'jm_begin_3) (defgeneric jm_begin_3 (this p1 p2 p3)))
(defmethod jm_begin_3 ((this GDInstructionState_Swipe) _pointer _point _now)
  (declare (ignorable this _pointer _point _now))
  (let ()
    (block jreturn
            (if (or (not (JR.lexicalField this 'f_enabled)) (JR.lexicalField this 'f_active))
                (progn
                (return-from jreturn)))
            (setf (JR.lexicalField this 'f_active) t)
            (setf (JR.lexicalField this 'f_pointer) _pointer)
            (setf (JR.lexicalField this 'f_start) _now)
            (setf (JR.lexicalField this 'f_x) (jm_getX_0 _point))
            (setf (JR.lexicalField this 'f_y) (jm_getY_0 _point))
            (setf (JR.lexicalField this 'f_lastX) (JR.lexicalField this 'f_x))
            (setf (JR.lexicalField this 'f_lastY) (JR.lexicalField this 'f_y)))))

        
(unless (fboundp 'jm_move_5) (defgeneric jm_move_5 (this p1 p2 p3 p4 p5)))
(defmethod jm_move_5 ((this GDInstructionState_Swipe) _pointer _point _ended _now _frame)
  (declare (ignorable this _pointer _point _ended _now _frame))
  (let ()
    (block jreturn
            (if (or (not (JR.lexicalField this 'f_active)) (/= _pointer (JR.lexicalField this 'f_pointer)))
                (progn
                (return-from jreturn)))
            (setf (JR.lexicalField this 'f_lastX) (jm_getX_0 _point))
            (setf (JR.lexicalField this 'f_lastY) (jm_getY_0 _point))
            (if _ended
                (progn
                (setf (JR.lexicalField this 'f_active) nil)
                (setf (JR.lexicalField this 'f_end) _now)
                (setf (JR.lexicalField this 'f_endFrame) _frame))))))

        
(unless (fboundp 'jm_measure_1) (defgeneric jm_measure_1 (this p1)))
(defmethod jm_measure_1 ((this GDInstructionState_Swipe) _expression)
  (declare (ignorable this _expression))
  (let (_dx _dy _length)
  (declare (ignorable _dx _dy _length))
    (block jreturn
            (setf _dx (JR.i32 (- (JR.lexicalField this 'f_lastX) (JR.lexicalField this 'f_x))))
            (setf _dy (JR.i32 (- (JR.lexicalField this 'f_lastY) (JR.lexicalField this 'f_y))))
            (setf _length (fceiling (JR.hypot _dx _dy)))
            (let ((jswitch (JR.replace (JR.replace (JR.substring _expression (JR.i32 (+ (JR.lastIndexOf _expression (char-code #\:)) 1))) "this.gdUtil." "") "()" "")))
                (cond
                    ((or (equal jswitch "StartPointX"))
                    (return-from jreturn (coerce (JR.lexicalField this 'f_x) 'double-float)))
                    ((or (equal jswitch "StartPointY"))
                    (return-from jreturn (coerce (JR.lexicalField this 'f_y) 'double-float)))
                    ((or (equal jswitch "EndPointX"))
                    (return-from jreturn (JR.lexicalField this 'f_lastX)))
                    ((or (equal jswitch "EndPointY"))
                    (return-from jreturn (JR.lexicalField this 'f_lastY)))
                    ((or (equal jswitch "DirectionX"))
                    (return-from jreturn (coerce _dx 'double-float)))
                    ((or (equal jswitch "DirectionY"))
                    (return-from jreturn (coerce _dy 'double-float)))
                    ((or (equal jswitch "DirectionNormX"))
                    (return-from jreturn (if (= _length 0.0d0) 0 (/ (coerce _dx 'double-float) _length))))
                    ((or (equal jswitch "DirectionNormY"))
                    (return-from jreturn (if (= _length 0.0d0) 0 (/ (coerce _dy 'double-float) _length))))
                    ((or (equal jswitch "Length"))
                    (return-from jreturn _length))
                    ((or (equal jswitch "Angle"))
                    (return-from jreturn (JR.toDegrees (atan _dy _dx))))
                    (t
                    (JR.throw (JR.newException "IllegalArgumentException" _expression))))))))

        
(unless (fboundp 'jm_average_1) (defgeneric jm_average_1 (this p1)))
(defmethod jm_average_1 ((this GDInstructionState_Swipe) _diagonal)
  (declare (ignorable this _diagonal))
  (let (_index)
  (declare (ignorable _index))
    (block jreturn
            (setf _index (JR.floorMod (JR.i32 (ffloor (+ (/ (jm_measure_1 this "Angle") (coerce (if _diagonal 45 90) 'double-float)) 0.5d0))) (if _diagonal 8 4)))
            (return-from jreturn (if _diagonal (aref (vector "RIGHT" "DOWN-RIGHT" "DOWN" "DOWN-LEFT" "LEFT" "UP-LEFT" "UP" "UP-RIGHT") _index) (aref (vector "RIGHT" "DOWN" "LEFT" "UP") _index))))))

        
(unless (fboundp 'jm_value_2) (defgeneric jm_value_2 (this p1 p2)))
(defmethod jm_value_2 ((this GDInstructionState_Swipe) _function _now)
  (declare (ignorable this _function _now))
  (let (_dx _dy)
  (declare (ignorable _dx _dy))
    (block jreturn
            (setf _dx (JR.i32 (- (JR.lexicalField this 'f_lastX) (JR.lexicalField this 'f_x))))
            (setf _dy (JR.i32 (- (JR.lexicalField this 'f_lastY) (JR.lexicalField this 'f_y))))
            (let ((jswitch (JR.replace (JR.substring _function (JR.i32 (+ (JR.lastIndexOf _function (char-code #\:)) 1))) "this.gdUtil." "")))
                (cond
                    ((or (equal jswitch "StartX"))
                    (return-from jreturn (coerce (JR.lexicalField this 'f_x) 'double-float)))
                    ((or (equal jswitch "StartY"))
                    (return-from jreturn (coerce (JR.lexicalField this 'f_y) 'double-float)))
                    ((or (equal jswitch "EndX"))
                    (return-from jreturn (if (JR.lexicalField this 'f_active) 0 (JR.lexicalField this 'f_lastX))))
                    ((or (equal jswitch "EndY"))
                    (return-from jreturn (if (JR.lexicalField this 'f_active) 0 (JR.lexicalField this 'f_lastY))))
                    ((or (equal jswitch "DistanceX"))
                    (return-from jreturn (abs _dx)))
                    ((or (equal jswitch "DistanceY"))
                    (return-from jreturn (abs _dy)))
                    ((or (equal jswitch "Distance"))
                    (return-from jreturn (sqrt (+ (* (coerce _dx 'double-float) (coerce _dx 'double-float)) (* (coerce _dy 'double-float) (coerce _dy 'double-float))))))
                    ((or (equal jswitch "Angle"))
                    (return-from jreturn (JR.toDegrees (atan _dy _dx))))
                    ((or (equal jswitch "Duration"))
                    (return-from jreturn (* (JR.i64 (- (if (JR.lexicalField this 'f_active) _now (JR.lexicalField this 'f_end)) (JR.lexicalField this 'f_start))) 0.001d0)))
                    (t
                    (JR.throw (JR.newException "IllegalArgumentException" _function))))))))

        
(unless (fboundp 'jm_direction_1) (defgeneric jm_direction_1 (this p1)))
(defmethod jm_direction_1 ((this GDInstructionState_Swipe) _expected)
  (declare (ignorable this _expected))
  (let (_dx _dy)
  (declare (ignorable _dx _dy))
    (block jreturn
            (setf _dx (JR.i32 (- (JR.lexicalField this 'f_lastX) (JR.lexicalField this 'f_x))))
            (setf _dy (JR.i32 (- (JR.lexicalField this 'f_lastY) (JR.lexicalField this 'f_y))))
            (return-from jreturn (equal _expected (if (> (abs _dx) (abs _dy)) (if (< _dx 0) "Left" "Right") (if (< _dy 0) "Up" "Down")))))))


(defclass GDInstructionState_Orbit (JObject)
  ((f_quantity :initform 0.0d0)
   (f_speed :initform 0.0d0)
   (f_radiusX :initform 0.0d0)
   (f_radiusY :initform 0.0d0)
   (f_spin :initform 0.0d0)
   (f_angle :initform 0.0d0)
   (f_depth :initform 0)
   (f_fillGap :initform nil)
   (f_offsets :initform nil)))

(defun GDInstructionState_Orbit.jnew_0 ()
  (let ((this (make-instance 'GDInstructionState_Orbit)))
    (JR.rememberOuter this)
    (GDInstructionState_Orbit.jinit_0 this)
    this))

(defun GDInstructionState_Orbit.jinit_0 (this)
        
        
        
        
        
        
        
        
        (setf (slot-value this 'f_offsets) (WeakHashMap.jnew_0))
  this)

        
(unless (fboundp 'jm_animate_4) (defgeneric jm_animate_4 (this p1 p2 p3 p4)))
(defmethod jm_animate_4 ((this GDInstructionState_Orbit) _state _center _factory _seconds)
  (declare (ignorable this _state _center _factory _seconds))
  (let (_children _child _index _count _changed _removed _radians _x _y _z _reorder)
  (declare (ignorable _children _child _index _count _changed _removed _radians _x _y _z _reorder))
    (block jreturn
            (setf _children (ArrayList.jnew_0))
            (progn
                (setf _index 0)
                (block jbreak (loop while (< _index (jm_size_0 (slot-value _factory 'f_instances))) do
                    (block jcontinue
                (setf _child (jm_get_1 (slot-value _factory 'f_instances) _index))
                (if (and (not (jm_isDestroyed_0 _child)) (jm_contains_1 (slot-value _center 'f_linkedGDGameLayerList) _child))
                    (progn
                    (jm_add_1 _children _child))))
                    (setf _index (JR.i32 (+ _index 1))))))
            (setf _count (max 0 (JR.i32 (JR.lexicalField this 'f_quantity))))
            (setf _changed (/= _count (jm_size_0 _children)))
            (block jbreak (loop while (> (jm_size_0 _children) _count) do
                    (block jcontinue
                (setf _removed (jm_remove_1 _children (JR.i32 (- (jm_size_0 _children) 1))))
                (jm_remove_1 (slot-value _center 'f_linkedGDGameLayerList) _removed)
                (jm_remove_1 (slot-value _removed 'f_linkedGDGameLayerList) _center)
                (jm_remove_1 (JR.lexicalField this 'f_offsets) _removed)
                (jm_setDestroyed_1 _removed t))))
            (block jbreak (loop while (< (jm_size_0 _children) _count) do
                    (block jcontinue
                (setf _child (jm_create_4 _factory _state (jm_getXP_0 _center) (jm_getYP_0 _center) (slot-value (slot-value _center 'f_gdObject) 'f_gdLayerName)))
                (jm_add_1 (slot-value _center 'f_linkedGDGameLayerList) _child)
                (jm_add_1 (slot-value _child 'f_linkedGDGameLayerList) _center)
                (jm_add_1 _children _child))))
            (setf (JR.lexicalField this 'f_angle) (rem (+ (JR.lexicalField this 'f_angle) (* (JR.lexicalField this 'f_speed) _seconds)) 360.0d0))
            (progn
                (setf _index 0)
                (block jbreak (loop while (< _index _count) do
                    (block jcontinue
                (setf _child (jm_get_1 _children _index))
                (if (or (not (jm_containsKey_1 (JR.lexicalField this 'f_offsets) _child)) (and _changed (JR.lexicalField this 'f_fillGap)))
                    (progn
                    (jm_put_2 (JR.lexicalField this 'f_offsets) _child (/ (* 360.0d0 (coerce (JR.i32 (+ _index 1)) 'double-float)) (coerce _count 'double-float)))))
                (setf _radians (JR.toRadians (+ (JR.lexicalField this 'f_angle) (jm_get_1 (JR.lexicalField this 'f_offsets) _child))))
                (setf _x (JR.i32 (+ (jm_getXP_0 _center) (JR.i32 (JR.round (+ (* (JR.i32 (- (slot-value (slot-value _center 'f_gdObject) 'f_width) (slot-value (slot-value _child 'f_gdObject) 'f_width))) 0.5d0) (* (JR.lexicalField this 'f_radiusX) (cos _radians))))))))
                (setf _y (JR.i32 (+ (jm_getYP_0 _center) (JR.i32 (JR.round (+ (* (JR.i32 (- (slot-value (slot-value _center 'f_gdObject) 'f_height) (slot-value (slot-value _child 'f_gdObject) 'f_height))) 0.5d0) (* (JR.lexicalField this 'f_radiusY) (sin _radians))))))))
                (setf _z (JR.i32 (+ (jm_getZP_0 _center) (JR.lexicalField this 'f_depth))))
                (setf _reorder (/= (jm_getZP_0 _child) _z))
                (jm_setPosition_3 _child _x _y _z)
                (setf (slot-value (slot-value _child 'f_gdObject) 'f_zOrder) _z)
                (jm_updateGDObject_1 _child 0)
                (if _reorder
                    (progn
                    (jm_updateDepth_1 _state _child)))
                (if (/= (JR.lexicalField this 'f_spin) 0.0d0)
                    (progn
                    (jm_rotate_2 (slot-value _state 'f_eventForces) _child (* (JR.lexicalField this 'f_spin) _seconds)))))
                    (setf _index (JR.i32 (+ _index 1)))))))))


(defclass GDInstructionState_Drag (JObject)
  ((f_layer :initform nil)
   (f_behavior :initform nil)
   (f_offsetX :initform 0)
   (f_offsetY :initform 0)))

        
(defun GDInstructionState_Drag.jnew_4 (_layer _behavior _x _y)
  (declare (ignorable _layer _behavior _x _y))
  (let ((this (make-instance 'GDInstructionState_Drag)))
    (JR.rememberOuter this)
    (GDInstructionState_Drag.jinit_4 this _layer _behavior _x _y)
    this))

(defun GDInstructionState_Drag.jinit_4 (this _layer _behavior _x _y)
  (declare (ignorable this _layer _behavior _x _y))
        
        
        
        
  (let ()
    (block jreturn
            (setf (JR.lexicalField this 'f_layer) _layer)
            (setf (JR.lexicalField this 'f_behavior) _behavior)
            (setf (JR.lexicalField this 'f_offsetX) (JR.i32 (- _x (jm_getXP_0 _layer))))
            (setf (JR.lexicalField this 'f_offsetY) (JR.i32 (- _y (jm_getYP_0 _layer))))))
  this)


(defclass GDInstructionState_DragOrigin (JObject)
  ((f_anyType :initform nil)
   (f_behavior :initform nil)
   (f_x :initform 0)
   (f_y :initform 0)))

        
(defun GDInstructionState_DragOrigin.jnew_2 (_layer _behavior)
  (declare (ignorable _layer _behavior))
  (let ((this (make-instance 'GDInstructionState_DragOrigin)))
    (JR.rememberOuter this)
    (GDInstructionState_DragOrigin.jinit_2 this _layer _behavior)
    this))

(defun GDInstructionState_DragOrigin.jinit_2 (this _layer _behavior)
  (declare (ignorable this _layer _behavior))
        
        
        
        
  (let ()
    (block jreturn
            (setf (JR.lexicalField this 'f_anyType) (slot-value _layer 'f_gdObject))
            (setf (JR.lexicalField this 'f_behavior) _behavior)
            (setf (JR.lexicalField this 'f_x) (jm_getXP_0 _layer))
            (setf (JR.lexicalField this 'f_y) (jm_getYP_0 _layer))))
  this)


(defclass GDInstructionState_OrientationSource (JObject)
  ())

(defun GDInstructionState_OrientationSource.jnew_0 ()
  (let ((this (make-instance 'GDInstructionState_OrientationSource)))
    (JR.rememberOuter this)
    (GDInstructionState_OrientationSource.jinit_0 this)
    this))

(defun GDInstructionState_OrientationSource.jinit_0 (this)
  this)

        
(unless (fboundp 'jm_update_2) (defgeneric jm_update_2 (this p1 p2)))
(defmethod jm_update_2 ((this GDInstructionState_OrientationSource) _state _listening)
  (declare (ignorable this _state _listening))
  (let ()
    (block jreturn nil)))


(defclass GDInstructionState_ObjectTimer (JObject)
  ((f_start :initform 0)
   (f_pausedAt :initform 0)))

        
(defun GDInstructionState_ObjectTimer.jnew_1 (_now)
  (declare (ignorable _now))
  (let ((this (make-instance 'GDInstructionState_ObjectTimer)))
    (JR.rememberOuter this)
    (GDInstructionState_ObjectTimer.jinit_1 this _now)
    this))

(defun GDInstructionState_ObjectTimer.jinit_1 (this _now)
  (declare (ignorable this _now))
        
        (setf (slot-value this 'f_pausedAt) (JR.i64 (JR.i32 (- 1))))
  (let ()
    (block jreturn
            (setf (JR.lexicalField this 'f_start) _now)))
  this)

        
(unless (fboundp 'jm_elapsed_1) (defgeneric jm_elapsed_1 (this p1)))
(defmethod jm_elapsed_1 ((this GDInstructionState_ObjectTimer) _now)
  (declare (ignorable this _now))
  (let ()
    (block jreturn
            (return-from jreturn (JR.i64 (- (if (< (JR.lexicalField this 'f_pausedAt) 0) _now (JR.lexicalField this 'f_pausedAt)) (JR.lexicalField this 'f_start)))))))


(defclass GDInstructionState_DeferredCall (JObject)
  ((f_due :initform 0)
   (f_action :initform nil)))

        
(defun GDInstructionState_DeferredCall.jnew_2 (_due _action)
  (declare (ignorable _due _action))
  (let ((this (make-instance 'GDInstructionState_DeferredCall)))
    (JR.rememberOuter this)
    (GDInstructionState_DeferredCall.jinit_2 this _due _action)
    this))

(defun GDInstructionState_DeferredCall.jinit_2 (this _due _action)
  (declare (ignorable this _due _action))
        
        
  (let ()
    (block jreturn
            (setf (JR.lexicalField this 'f_due) _due)
            (setf (JR.lexicalField this 'f_action) _action)))
  this)


(defclass GDInstructionState_LinkedPress (JObject)
  ((f_slots :initform nil)
   (f_sourceSlot :initform 0)
   (f_targetSlot :initform 0)
   (f_previousSource :initform nil)
   (f_previousTarget :initform nil)
   (f_previousPicks :initform nil)))

        
(defun GDInstructionState_LinkedPress.jnew_4 (_slots _sourceSlot _targetSlot _picks)
  (declare (ignorable _slots _sourceSlot _targetSlot _picks))
  (let ((this (make-instance 'GDInstructionState_LinkedPress)))
    (JR.rememberOuter this)
    (GDInstructionState_LinkedPress.jinit_4 this _slots _sourceSlot _targetSlot _picks)
    this))

(defun GDInstructionState_LinkedPress.jinit_4 (this _slots _sourceSlot _targetSlot _picks)
  (declare (ignorable this _slots _sourceSlot _targetSlot _picks))
        
        
        
        
        
        
  (let ()
    (block jreturn
            (setf (JR.lexicalField this 'f_slots) _slots)
            (setf (JR.lexicalField this 'f_sourceSlot) _sourceSlot)
            (setf (JR.lexicalField this 'f_targetSlot) _targetSlot)
            (setf (JR.lexicalField this 'f_previousSource) (aref _slots _sourceSlot))
            (setf (JR.lexicalField this 'f_previousTarget) (aref _slots _targetSlot))
            (setf (JR.lexicalField this 'f_previousPicks) (HashMap.jnew_1 _picks))))
  this)


(defclass GDInstructionState_Attachment (JObject)
  ((f_base :initform nil)
   (f_dx :initform 0)
   (f_dy :initform 0)
   (f_start :initform 0)
   (f_offset :initform 0)
   (f_baseX :initform 0.0f0)
   (f_baseY :initform 0.0f0)
   (f_lastX :initform 0.0f0)
   (f_lastY :initform 0.0f0)))

        
(defun GDInstructionState_Attachment.jnew_2 (_child _base)
  (declare (ignorable _child _base))
  (let ((this (make-instance 'GDInstructionState_Attachment)))
    (JR.rememberOuter this)
    (GDInstructionState_Attachment.jinit_2 this _child _base)
    this))

(defun GDInstructionState_Attachment.jinit_2 (this _child _base)
  (declare (ignorable this _child _base))
        
        
        
        
        
        
        
        
        
  (let ()
    (block jreturn
            (setf (JR.lexicalField this 'f_base) _base)
            (setf (JR.lexicalField this 'f_start) (jm_Angle_0 (slot-value _base 'f_gdObject)))
            (setf (JR.lexicalField this 'f_baseX) (max 0.0001f0 (abs (slot-value (slot-value _base 'f_gdObject) 'f_scaleX))))
            (setf (JR.lexicalField this 'f_baseY) (max 0.0001f0 (abs (slot-value (slot-value _base 'f_gdObject) 'f_scaleY))))
            (setf (JR.lexicalField this 'f_lastX) (JR.lexicalField this 'f_baseX))
            (setf (JR.lexicalField this 'f_lastY) (JR.lexicalField this 'f_baseY))
            (setf (JR.lexicalField this 'f_offset) (JR.i32 (- (jm_Angle_0 (slot-value _child 'f_gdObject)) (JR.lexicalField this 'f_start))))
            (setf (JR.lexicalField this 'f_dx) (JR.i32 (- (jm_CenterX_0 (slot-value _child 'f_gdObject)) (jm_CenterX_0 (slot-value _base 'f_gdObject)))))
            (setf (JR.lexicalField this 'f_dy) (JR.i32 (- (jm_CenterY_0 (slot-value _child 'f_gdObject)) (jm_CenterY_0 (slot-value _base 'f_gdObject)))))))
  this)

        
(unless (fboundp 'jm_apply_1) (defgeneric jm_apply_1 (this p1)))
(defmethod jm_apply_1 ((this GDInstructionState_Attachment) _child)
  (declare (ignorable this _child))
  (let (_angle _radians _cos _sin _sx _sy _dx _dy)
  (declare (ignorable _angle _radians _cos _sin _sx _sy _dx _dy))
    (block jreturn
            (setf _angle (JR.i32 (jm_Angle_0 (slot-value (JR.lexicalField this 'f_base) 'f_gdObject))))
            (setf _radians (JR.toRadians (JR.i32 (- _angle (JR.lexicalField this 'f_start)))))
            (setf _cos (cos _radians))
            (setf _sin (sin _radians))
            (setf _sx (max 0.0001f0 (abs (slot-value (slot-value (JR.lexicalField this 'f_base) 'f_gdObject) 'f_scaleX))))
            (setf _sy (max 0.0001f0 (abs (slot-value (slot-value (JR.lexicalField this 'f_base) 'f_gdObject) 'f_scaleY))))
            (setf _dx (coerce (/ (* (coerce (JR.lexicalField this 'f_dx) 'single-float) _sx) (JR.lexicalField this 'f_baseX)) 'double-float))
            (setf _dy (coerce (/ (* (coerce (JR.lexicalField this 'f_dy) 'single-float) _sy) (JR.lexicalField this 'f_baseY)) 'double-float))
            (if (or (/= _sx (JR.lexicalField this 'f_lastX)) (/= _sy (JR.lexicalField this 'f_lastY)))
                (progn
                (setf (slot-value (slot-value _child 'f_gdObject) 'f_scaleX) (JR.i32 (* (slot-value (slot-value _child 'f_gdObject) 'f_scaleX) (/ _sx (JR.lexicalField this 'f_lastX)))))
                (setf (slot-value (slot-value _child 'f_gdObject) 'f_scaleY) (JR.i32 (* (slot-value (slot-value _child 'f_gdObject) 'f_scaleY) (/ _sy (JR.lexicalField this 'f_lastY)))))
                (jm_updateSize_0 _child)
                (setf (JR.lexicalField this 'f_lastX) _sx)
                (setf (JR.lexicalField this 'f_lastY) _sy)))
            (jm_setPosition_3 _child (JR.i32 (- (JR.i32 (+ (jm_CenterX_0 (slot-value (JR.lexicalField this 'f_base) 'f_gdObject)) (JR.i32 (JR.round (- (* _dx _cos) (* _dy _sin)))))) (JR.idiv (slot-value (slot-value _child 'f_gdObject) 'f_width) 2))) (JR.i32 (- (JR.i32 (+ (jm_CenterY_0 (slot-value (JR.lexicalField this 'f_base) 'f_gdObject)) (JR.i32 (JR.round (+ (* _dx _sin) (* _dy _cos)))))) (JR.idiv (slot-value (slot-value _child 'f_gdObject) 'f_height) 2))) (jm_getZP_0 _child))
            (jm_setAngle_2 (slot-value _child 'f_gdObject) (JR.i16 (JR.i32 (+ _angle (JR.lexicalField this 'f_offset)))) _child)
            (jm_updateGDObject_1 _child 0))))


(defclass GDInstructionState_Fade (JObject)
  ((f_channels :initform nil)
   (f_index :initform 0)
   (f_channel :initform nil)
   (f_initial :initform 0)
   (f_target :initform 0)
   (f_start :initform 0)
   (f_duration :initform 0)))

        
(defun GDInstructionState_Fade.jnew_4 (_channels _index _target _duration)
  (declare (ignorable _channels _index _target _duration))
  (let ((this (make-instance 'GDInstructionState_Fade)))
    (JR.rememberOuter this)
    (GDInstructionState_Fade.jinit_4 this _channels _index _target _duration)
    this))

(defun GDInstructionState_Fade.jinit_4 (this _channels _index _target _duration)
  (declare (ignorable this _channels _index _target _duration))
        
        
        
        
        
        (setf (slot-value this 'f_start) (JR.currentTimeMillis))
        
  (let ()
    (block jreturn
            (setf (JR.lexicalField this 'f_channels) _channels)
            (setf (JR.lexicalField this 'f_index) _index)
            (setf (JR.lexicalField this 'f_channel) (jm_get_1 _channels _index))
            (setf (JR.lexicalField this 'f_initial) (JR.i32 (slot-value (JR.lexicalField this 'f_channel) 'f_volume)))
            (setf (JR.lexicalField this 'f_target) (max 0 (min 100 _target)))
            (setf (JR.lexicalField this 'f_duration) _duration)))
  this)

        
(unless (fboundp 'jm_step_1) (defgeneric jm_step_1 (this p1)))
(defmethod jm_step_1 ((this GDInstructionState_Fade) _now)
  (declare (ignorable this _now))
  (let (_ratio _volume)
  (declare (ignorable _ratio _volume))
    (block jreturn
            (if (not (eq (jm_get_1 (JR.lexicalField this 'f_channels) (JR.lexicalField this 'f_index)) (JR.lexicalField this 'f_channel)))
                (progn
                (return-from jreturn t)))
            (setf _ratio (if (<= (JR.lexicalField this 'f_duration) 0) 1 (min 1 (/ (max 0 (JR.i64 (- _now (JR.lexicalField this 'f_start)))) (coerce (JR.lexicalField this 'f_duration) 'double-float)))))
            (setf _volume (JR.i32 (JR.round (+ (coerce (JR.lexicalField this 'f_initial) 'double-float) (* (coerce (JR.i32 (- (JR.lexicalField this 'f_target) (JR.lexicalField this 'f_initial))) 'double-float) _ratio)))))
            (jm_setVolume_1 (JR.lexicalField this 'f_channel) _volume)
            (setf (slot-value (JR.lexicalField this 'f_channel) 'f_volumeFraction) 0)
            (return-from jreturn (>= _ratio 1.0d0)))))


(defclass GDInstructionState_Response (JObject)
  ((f_generation :initform 0)
   (f_destination :initform nil)
   (f_body :initform nil)
   (f_continuation :initform nil)))

        
(defun GDInstructionState_Response.jnew_4 (_generation _destination _body _continuation)
  (declare (ignorable _generation _destination _body _continuation))
  (let ((this (make-instance 'GDInstructionState_Response)))
    (JR.rememberOuter this)
    (GDInstructionState_Response.jinit_4 this _generation _destination _body _continuation)
    this))

(defun GDInstructionState_Response.jinit_4 (this _generation _destination _body _continuation)
  (declare (ignorable this _generation _destination _body _continuation))
        
        
        
        
  (let ()
    (block jreturn
            (setf (JR.lexicalField this 'f_continuation) _continuation)
            (setf (JR.lexicalField this 'f_generation) _generation)
            (setf (JR.lexicalField this 'f_destination) _destination)
            (setf (JR.lexicalField this 'f_body) _body)))
  this)


(defvar GDInstructionState.jcell_RETURN_TWEEN :jnone)
(defun GDInstructionState.jstatic_RETURN_TWEEN ()
  (when (eq GDInstructionState.jcell_RETURN_TWEEN :jnone) (setf GDInstructionState.jcell_RETURN_TWEEN "__CancellableDraggable"))
  GDInstructionState.jcell_RETURN_TWEEN)
(defun (setf GDInstructionState.jstatic_RETURN_TWEEN) (value) (setf GDInstructionState.jcell_RETURN_TWEEN value))

(defvar GDInstructionState.jcell_orientationSource :jnone)
(defun GDInstructionState.jstatic_orientationSource ()
  (when (eq GDInstructionState.jcell_orientationSource :jnone) (setf GDInstructionState.jcell_orientationSource (GDInstructionState_OrientationSource.jnew_0)))
  GDInstructionState.jcell_orientationSource)
(defun (setf GDInstructionState.jstatic_orientationSource) (value) (setf GDInstructionState.jcell_orientationSource value))

(defvar GDInstructionState.jcell_NO_PHYSICS_POINTER :jnone)
(defun GDInstructionState.jstatic_NO_PHYSICS_POINTER ()
  (when (eq GDInstructionState.jcell_NO_PHYSICS_POINTER :jnone) (setf GDInstructionState.jcell_NO_PHYSICS_POINTER (Integer.jstatic_MIN_VALUE)))
  GDInstructionState.jcell_NO_PHYSICS_POINTER)
(defun (setf GDInstructionState.jstatic_NO_PHYSICS_POINTER) (value) (setf GDInstructionState.jcell_NO_PHYSICS_POINTER value))

(defun GDInstructionState.jnew_0 ()
  (let ((this (make-instance 'GDInstructionState)))
    (GDInstructionState.jinit_0 this)
    this))

(defun GDInstructionState.jinit_0 (this)
    (setf (slot-value this 'f_dialogue) (GDDialogueTree.jnew_0))
    (setf (slot-value this 'f_layerManager) (AllBinaryGameLayerManager.jm_getNullInstance_0))
    (setf (slot-value this 'f_variables) (GDInstructionVariables.jnew_0))
    (setf (slot-value this 'f_quests) (GDQuestUI.jnew_0))
    (setf (slot-value this 'f_layerTimeScale) (HashMap.jnew_0))
    (setf (slot-value this 'f_cameraZooms) (HashMap.jnew_0))
    (setf (slot-value this 'f_dungeonLayers) (HashSet.jnew_0))
    (setf (slot-value this 'f_cameraAngles) (HashMap.jnew_0))
    (setf (slot-value this 'f_cameraX) (HashMap.jnew_0))
    (setf (slot-value this 'f_cameraY) (HashMap.jnew_0))
    (setf (slot-value this 'f_originalColors) (WeakHashMap.jnew_0))
    (setf (slot-value this 'f_effects) (WeakHashMap.jnew_0))
    (setf (slot-value this 'f_storage) (HashMap.jnew_0))
    (setf (slot-value this 'f_down) (HashSet.jnew_0))
    (setf (slot-value this 'f_pressed) (HashSet.jnew_0))
    (setf (slot-value this 'f_released) (HashSet.jnew_0))
    (setf (slot-value this 'f_releasedControllers) (HashSet.jnew_0))
    (setf (slot-value this 'f_voiceRecognition) (GDVoiceRecognition.jnew_0))
    (setf (slot-value this 'f_controllerPresses) (HashMap.jnew_0))
    (setf (slot-value this 'f_controllerReleases) (HashMap.jnew_0))
    (setf (slot-value this 'f_heldButtons) (HashMap.jnew_0))
    (setf (slot-value this 'f_controllerDown) (HashMap.jnew_0))
    
    (setf (slot-value this 'f_fades) (ArrayList.jnew_0))
    (setf (slot-value this 'f_responses) (ConcurrentLinkedQueue.jnew_0))
    (setf (slot-value this 'f_heldEvents) (HashSet.jnew_0))
    
    
    
    (setf (slot-value this 'f_attracted) (WeakHashMap.jnew_0))
    (setf (slot-value this 'f_curves) (GDCurvePath.jnew_0))
    (setf (slot-value this 'f_swipe) (let ((*JR.enclosingInstance* this)) (GDInstructionState_Swipe.jnew_0)))
    (setf (slot-value this 'f_objectSwipe) (let ((*JR.enclosingInstance* this)) (GDInstructionState_Swipe.jnew_0)))
    (setf (slot-value this 'f_touchStarts) (ArrayList.jnew_0))
    (setf (slot-value this 'f_touchEnds) (HashSet.jnew_0))
    (setf (slot-value this 'f_layerListMap) (HashMap.jnew_0))
    (setf (slot-value this 'f_touchPoints) (HashMap.jnew_0))
    (setf (slot-value this 'f_structureStrings) (HashMap.jnew_0))
    (setf (slot-value this 'f_clickedObject) "")
    (setf (slot-value this 'f_pressedPoints) (HashMap.jnew_0))
    (setf (slot-value this 'f_clickStarts) (ArrayList.jnew_0))
    (setf (slot-value this 'f_clickEnds) (ArrayList.jnew_0))
    (setf (slot-value this 'f_layersVisible) (HashMap.jnew_0))
    (setf (slot-value this 'f_disabledBehaviors) (WeakHashMap.jnew_0))
    (setf (slot-value this 'f_bombCandidates) (ArrayList.jnew_0))
    (setf (slot-value this 'f_stacks) (WeakHashMap.jnew_0))
    (setf (slot-value this 'f_flipNames) (WeakHashMap.jnew_0))
    (setf (slot-value this 'f_spritePoints) (HashMap.jnew_0))
    (setf (slot-value this 'f_reflections) (WeakHashMap.jnew_0))
    (setf (slot-value this 'f_pressedButton) 1)
    
    
    (setf (slot-value this 'f_selectorStart) (JR.i64 (JR.i32 (- 1))))
    (setf (slot-value this 'f_switches) (WeakHashMap.jnew_0))
    (setf (slot-value this 'f_previousSwitches) (WeakHashMap.jnew_0))
    (setf (slot-value this 'f_selectedTool) "None")
    (setf (slot-value this 'f_shadows) (HashMap.jnew_0))
    (setf (slot-value this 'f_panelControls) (GDPanelControls.jnew_0))
    (setf (slot-value this 'f_eventForces) (GDEventForces.jnew_0))
    (setf (slot-value this 'f_joystickPads) (HashMap.jnew_0))
    (setf (slot-value this 'f_stickAngles) (HashMap.jnew_0))
    (setf (slot-value this 'f_touchSticks) (HashMap.jnew_0))
    (setf (slot-value this 'f_idlePoint) (GPoint.jnew_3 0 0 0))
    (setf (slot-value this 'f_dialogs) (let ((*JR.enclosingInstance* this)) (GDSettingsDialog_Values.jnew_0)))
    (setf (slot-value this 'f_titleClicks) (HashMap.jnew_0))
    (setf (slot-value this 'f_orbits) (WeakHashMap.jnew_0))
    (setf (slot-value this 'f_sceneFractions) (HashMap.jnew_0))
    (setf (slot-value this 'f_eventNumbers) (HashMap.jnew_0))
    
    (setf (slot-value this 'f_drags) (HashMap.jnew_0))
    (setf (slot-value this 'f_dropped) (HashSet.jnew_0))
    (setf (slot-value this 'f_dragOrigins) (WeakHashMap.jnew_0))
    (setf (slot-value this 'f_dragReturns) (HashMap.jnew_0))
    (setf (slot-value this 'f_cancelledDrags) (HashSet.jnew_0))
    (setf (slot-value this 'f_spawners) (WeakHashMap.jnew_0))
    (setf (slot-value this 'f_linkMotion) (WeakHashMap.jnew_0))
    (setf (slot-value this 'f_sliderValues) (WeakHashMap.jnew_0))
    (setf (slot-value this 'f_sliderMaximum) (WeakHashMap.jnew_0))
    (setf (slot-value this 'f_viewControls) (ArrayList.jnew_0))
    (setf (slot-value this 'f_controlPointers) (HashMap.jnew_0))
    
    
    
    
    (setf (slot-value this 'f_strokeLayers) (ArrayList.jnew_0))
    
    
    (setf (slot-value this 'f_noise) (GDNoise2D.jnew_0))
    (setf (slot-value this 'f_fieldPaths) (WeakHashMap.jnew_0))
    (setf (slot-value this 'f_noiseFrequencies) (HashMap.jnew_0))
    (setf (slot-value this 'f_noiseOctaves) (HashMap.jnew_0))
    (setf (slot-value this 'f_noisePersistence) (HashMap.jnew_0))
    (setf (slot-value this 'f_noiseLacunarity) (HashMap.jnew_0))
    
    
    
    
    
    
    
    
    
    
    
    (setf (slot-value this 'f_relativePointer) (GDRelativePointer.jnew_0))
    (setf (slot-value this 'f_timeScale) 1.0d0)
    
    
    
    
    
    
    
    (setf (slot-value this 'f_saves) (GDSceneSave.jnew_0))
    (setf (slot-value this 'f_flock) (GDFlock.jnew_0))
    (setf (slot-value this 'f_vibration) (GDDeviceVibration.jnew_0))
    
    (setf (slot-value this 'f_objectTimers) (WeakHashMap.jnew_0))
    (setf (slot-value this 'f_tweens) (GDPositionTweens.jnew_0))
    (setf (slot-value this 'f_cursorSampleFrame) (JR.i64 (JR.i32 (- 1))))
    
    
    
    
    (setf (slot-value this 'f_deferred) (ArrayList.jnew_0))
    (setf (slot-value this 'f_timerStarts) (HashMap.jnew_0))
    (setf (slot-value this 'f_pausedTimers) (HashMap.jnew_0))
    
    (setf (slot-value this 'f_layerRemainders) (HashMap.jnew_0))
    (setf (slot-value this 'f_layerDeltas) (HashMap.jnew_0))
    (setf (slot-value this 'f_frameTimes) (ArrayDeque.jnew_0))
    
    
    
    (setf (slot-value this 'f_lights) (GDLightMap.jnew_0))
    (setf (slot-value this 'f_topDown) (GDTopDownMotion.jnew_0))
    (setf (slot-value this 'f_roomCamera) (GDRoomCamera.jnew_0))
    (setf (slot-value this 'f_unitSelection) (GDRtsSelection.jnew_0))
    (setf (slot-value this 'f_sliderNumbers) (HashMap.jnew_0))
    (setf (slot-value this 'f_paths) (GDPathMotion.jnew_0))
    (setf (slot-value this 'f_navigation) (GDPathMotion.jnew_0))
    (setf (slot-value this 'f_flashes) (WeakHashMap.jnew_0))
    (setf (slot-value this 'f_platforms) (GDPlatformMotion.jnew_0))
    (setf (slot-value this 'f_hedgehog) (GDHedgehogMotion.jnew_0))
    (setf (slot-value this 'f_worlds) (ArrayList.jnew_1 1))
    (setf (slot-value this 'f_jointConnectors) (WeakHashMap.jnew_0))
    
    
    (setf (slot-value this 'f_worldImages) (HashMap.jnew_0))
    (setf (slot-value this 'f_followedViews) (HashMap.jnew_0))
    (setf (slot-value this 'f_followLimits) (HashMap.jnew_0))
    
    
    
    (setf (slot-value this 'f_controllerNames) (HashMap.jnew_0))
    (setf (slot-value this 'f_controllerButtons) (HashMap.jnew_0))
    (setf (slot-value this 'f_lastButtonIds) (HashMap.jnew_0))
    (setf (slot-value this 'f_stickPositions) (HashMap.jnew_0))
    
    
    (setf (slot-value this 'f_releasedGroups) (HashMap.jnew_0))
    (setf (slot-value this 'f_linkedPresses) (ArrayDeque.jnew_0))
    (setf (slot-value this 'f_nearestByNode) (HashMap.jnew_0))
    (setf (slot-value this 'f_instanceRandom) (Random.jnew_0))
    (setf (slot-value this 'f_instancePicks) (HashMap.jnew_0))
    (setf (slot-value this 'f_oscillations) (WeakHashMap.jnew_0))
    (setf (slot-value this 'f_attachments) (WeakHashMap.jnew_0))
    (setf (slot-value this 'f_depthOffsets) (HashMap.jnew_0))
    (setf (slot-value this 'f_creationDepths) (HashMap.jnew_0))
    
    
  this)

    
(unless (fboundp 'jm_cameraZoom_1) (defgeneric jm_cameraZoom_1 (this p1)))
(defmethod jm_cameraZoom_1 ((this GDInstructionState) _layer)
  (declare (ignorable this _layer))
  (let ()
    (block jreturn
        (return-from jreturn (jm_getOrDefault_2 (JR.lexicalField this 'f_cameraZooms) _layer 1.0d0)))))

    
(unless (fboundp 'jm_setCameraZoom_2) (defgeneric jm_setCameraZoom_2 (this p1 p2)))
(defmethod jm_setCameraZoom_2 ((this GDInstructionState) _layer _zoom)
  (declare (ignorable this _layer _zoom))
  (let ()
    (block jreturn
        (if (and (> _zoom 0.0d0) (Double.jm_isFinite_1 _zoom))
            (progn
            (jm_put_2 (JR.lexicalField this 'f_cameraZooms) _layer _zoom)
            (if (jm_contains_1 (JR.lexicalField this 'f_dungeonLayers) _layer)
                (progn
                (jm_projectView_3 this _layer (jm_cameraLeft_1 this _layer) (jm_cameraTop_1 this _layer)))))))))

    
(unless (fboundp 'jm_copyCameraAngle_2) (defgeneric jm_copyCameraAngle_2 (this p1 p2)))
(defmethod jm_copyCameraAngle_2 ((this GDInstructionState) _source _destination)
  (declare (ignorable this _source _destination))
  (let ()
    (block jreturn
        (jm_put_2 (JR.lexicalField this 'f_cameraAngles) _destination (jm_getOrDefault_2 (JR.lexicalField this 'f_cameraAngles) _source 0.0d0)))))

    
(unless (fboundp 'jm_cameraLeft_1) (defgeneric jm_cameraLeft_1 (this p1)))
(defmethod jm_cameraLeft_1 ((this GDInstructionState) _layer)
  (declare (ignorable this _layer))
  (let ()
    (block jreturn
        (return-from jreturn (jm_getOrDefault_2 (JR.lexicalField this 'f_cameraX) _layer 0)))))

    
(unless (fboundp 'jm_cameraTop_1) (defgeneric jm_cameraTop_1 (this p1)))
(defmethod jm_cameraTop_1 ((this GDInstructionState) _layer)
  (declare (ignorable this _layer))
  (let ()
    (block jreturn
        (return-from jreturn (jm_getOrDefault_2 (JR.lexicalField this 'f_cameraY) _layer 0)))))

    
(unless (fboundp 'jm_installVoiceRecognition_1) (defgeneric jm_installVoiceRecognition_1 (this p1)))
(defmethod jm_installVoiceRecognition_1 ((this GDInstructionState) _service)
  (declare (ignorable this _service))
  (let ()
    (block jreturn
        (setf (JR.lexicalField this 'f_voiceRecognition) _service))))

    
(unless (fboundp 'jm_firstMatch_2) (defgeneric jm_firstMatch_2 (this p1 p2)))
(defmethod jm_firstMatch_2 ((this GDInstructionState) _event _active)
  (declare (ignorable this _event _active))
  (let ()
    (block jreturn
        (if _active
            (progn
            (return-from jreturn (jm_add_1 (JR.lexicalField this 'f_heldEvents) _event))))
        (jm_remove_1 (JR.lexicalField this 'f_heldEvents) _event)
        (return-from jreturn nil))))

    
(unless (fboundp 'jm_booleanArgument_3) (defgeneric jm_booleanArgument_3 (this p1 p2 p3)))
(defmethod jm_booleanArgument_3 ((this GDInstructionState) _values _numbers _index)
  (declare (ignorable this _values _numbers _index))
  (let (_value)
  (declare (ignorable _value))
    (block jreturn
        (if (and (and (not (null _values)) (< _index (length _values))) (not (null (aref _values _index))))
            (progn
            (setf _value (JR.toString (aref _values _index)))
            (return-from jreturn (or (or (Boolean.jm_parseBoolean_1 _value) (equal "1" _value)) (JR.equalsIgnoreCase "yes" _value)))))
        (return-from jreturn (and (and (not (null _numbers)) (< _index (length _numbers))) (/= (aref _numbers _index) 0))))))

    
(unless (fboundp 'jm_swipePoint_1) (defgeneric jm_swipePoint_1 (this p1)))
(defmethod jm_swipePoint_1 ((this GDInstructionState) _expression)
  (declare (ignorable this _expression))
  (let ()
    (block jreturn
        (return-from jreturn (JR.i32 (jm_measure_1 (JR.lexicalField this 'f_objectSwipe) _expression))))))

    
(unless (fboundp 'jm_layerVisible_1) (defgeneric jm_layerVisible_1 (this p1)))
(defmethod jm_layerVisible_1 ((this GDInstructionState) _name)
  (declare (ignorable this _name))
  (let ()
    (block jreturn
        (return-from jreturn (jm_getOrDefault_2 (JR.lexicalField this 'f_layersVisible) _name t)))))

    
(unless (fboundp 'jm_setLayerVisible_2) (defgeneric jm_setLayerVisible_2 (this p1 p2)))
(defmethod jm_setLayerVisible_2 ((this GDInstructionState) _name _visible)
  (declare (ignorable this _name _visible))
  (let ()
    (block jreturn
        (jm_put_2 (JR.lexicalField this 'f_layersVisible) _name _visible))))

    
(unless (fboundp 'jm_initiallyHidden_1) (defgeneric jm_initiallyHidden_1 (this p1)))
(defmethod jm_initiallyHidden_1 ((this GDInstructionState) _name)
  (declare (ignorable this _name))
  (let ()
    (block jreturn
        (jm_putIfAbsent_2 (JR.lexicalField this 'f_layersVisible) _name nil))))

    
(unless (fboundp 'jm_inside_2) (defgeneric jm_inside_2 (this p1 p2)))
(defmethod jm_inside_2 ((this GDInstructionState) _layer _point)
  (declare (ignorable this _layer _point))
  (let ()
    (block jreturn
        (return-from jreturn (jm_inside_3 this _layer (jm_groupCoordinate_3 this _layer (jm_getX_0 _point) t) (jm_groupCoordinate_3 this _layer (jm_getY_0 _point) nil))))))

    
(unless (fboundp 'jm_inside_3) (defgeneric jm_inside_3 (this p1 p2 p3)))
(defmethod jm_inside_3 ((this GDInstructionState) _layer _x _y)
  (declare (ignorable this _layer _x _y))
  (let ()
    (block jreturn
        (if (not (jm_layerVisible_1 this (slot-value (slot-value _layer 'f_gdObject) 'f_gdLayerName)))
            (progn
            (return-from jreturn nil)))
        (if (jm_hasPathOrigin_0 _layer)
            (progn
            (return-from jreturn (jm_pathContains_2 _layer _x _y))))
        (return-from jreturn (jm_isInside_6 (RectangleCollisionUtil.jm_getInstance_0) (jm_getXP_0 _layer) (jm_hitTop_0 _layer) (jm_getX2_0 _layer) (jm_hitBottom_0 _layer) (jm_sliderCoordinate_3 _layer _x _y t) (jm_sliderCoordinate_3 _layer _x _y nil))))))

    
(unless (fboundp 'jm_enableBehavior_3) (defgeneric jm_enableBehavior_3 (this p1 p2 p3)))
(defmethod jm_enableBehavior_3 ((this GDInstructionState) _layer _behavior _enabled)
  (declare (ignorable this _layer _behavior _enabled))
  (let ()
    (block jreturn
        (if _enabled
            (progn
            (if (jm_containsKey_1 (JR.lexicalField this 'f_disabledBehaviors) _layer)
                (progn
                (jm_remove_1 (jm_get_1 (JR.lexicalField this 'f_disabledBehaviors) _layer) _behavior))))
            (progn
            (if (not (jm_containsKey_1 (JR.lexicalField this 'f_disabledBehaviors) _layer))
                (progn
                (jm_put_2 (JR.lexicalField this 'f_disabledBehaviors) _layer (HashSet.jnew_0))))
            (jm_add_1 (jm_get_1 (JR.lexicalField this 'f_disabledBehaviors) _layer) _behavior))))))

    
(unless (fboundp 'jm_initializeBombPlayer_6) (defgeneric jm_initializeBombPlayer_6 (this p1 p2 p3 p4 p5 p6)))
(defmethod jm_initializeBombPlayer_6 ((this GDInstructionState) _layer _behavior _id _capacity _range _bombKey)
  (declare (ignorable this _layer _behavior _id _capacity _range _bombKey))
  (let (_prefix)
  (declare (ignorable _prefix))
    (block jreturn
        (setf _prefix (JR.concat (JR.concat "__behavior." _behavior) "."))
        (jm_set_3 (JR.lexicalField this 'f_variables) (slot-value _layer 'f_gdObject) (JR.concat _prefix "Id") _id)
        (jm_set_3 (JR.lexicalField this 'f_variables) (slot-value _layer 'f_gdObject) (JR.concat _prefix "InitialBombCapacity") _capacity)
        (jm_set_3 (JR.lexicalField this 'f_variables) (slot-value _layer 'f_gdObject) (JR.concat _prefix "InitialBombRange") _range)
        (jm_set_3 (JR.lexicalField this 'f_variables) (slot-value _layer 'f_gdObject) (JR.concat _prefix "BombCapacity") _capacity)
        (jm_set_3 (JR.lexicalField this 'f_variables) (slot-value _layer 'f_gdObject) (JR.concat _prefix "BombRange") _range)
        (jm_set_3 (JR.lexicalField this 'f_variables) (slot-value _layer 'f_gdObject) (JR.concat _prefix "IsDead") nil)
        (if (not (= (length _bombKey) 0))
            (progn
            (jm_set_3 (JR.lexicalField this 'f_variables) (slot-value _layer 'f_gdObject) "Keys.Bomb" _bombKey))))))

    
(unless (fboundp 'jm_enabled_2) (defgeneric jm_enabled_2 (this p1 p2)))
(defmethod jm_enabled_2 ((this GDInstructionState) _layer _behavior)
  (declare (ignorable this _layer _behavior))
  (let ()
    (block jreturn
        (return-from jreturn (or (not (jm_containsKey_1 (JR.lexicalField this 'f_disabledBehaviors) _layer)) (not (jm_contains_1 (jm_get_1 (JR.lexicalField this 'f_disabledBehaviors) _layer) _behavior)))))))

    
(unless (fboundp 'jm_stack_1) (defgeneric jm_stack_1 (this p1)))
(defmethod jm_stack_1 ((this GDInstructionState) _owner)
  (declare (ignorable this _owner))
  (let (_stack _i)
  (declare (ignorable _stack _i))
    (block jreturn
        (if (not (jm_containsKey_1 (JR.lexicalField this 'f_stacks) _owner))
            (progn
            (jm_put_2 (JR.lexicalField this 'f_stacks) _owner (ArrayList.jnew_0))))
        (setf _stack (jm_get_1 (JR.lexicalField this 'f_stacks) _owner))
        (progn
            (setf _i (JR.i32 (- (jm_size_0 _stack) 1)))
            (block jbreak (loop while (>= _i 0) do
                (block jcontinue
            (if (jm_isDestroyed_0 (jm_get_1 _stack _i))
                (progn
                (jm_remove_1 _stack _i))))
                (setf _i (JR.i32 (- _i 1))))))
        (return-from jreturn _stack))))

    
(unless (fboundp 'jm_configureFlip_3) (defgeneric jm_configureFlip_3 (this p1 p2 p3)))
(defmethod jm_configureFlip_3 ((this GDInstructionState) _layer _front _back)
  (declare (ignorable this _layer _front _back))
  (let ()
    (block jreturn
        (if (not (jm_containsKey_1 (JR.lexicalField this 'f_flipNames) _layer))
            (progn
            (jm_put_2 (JR.lexicalField this 'f_flipNames) _layer (vector _front _back)))))))

    
(unless (fboundp 'jm_flipped_1) (defgeneric jm_flipped_1 (this p1)))
(defmethod jm_flipped_1 ((this GDInstructionState) _layer)
  (declare (ignorable this _layer))
  (let ()
    (block jreturn
        (return-from jreturn (and (jm_containsKey_1 (JR.lexicalField this 'f_flipNames) _layer) (jm_equals_1 (aref (jm_get_1 (JR.lexicalField this 'f_flipNames) _layer) 1) (jm_getAnimationFromIndex_1 (slot-value _layer 'f_gdObject) (slot-value (slot-value _layer 'f_gdObject) 'f_animation))))))))

    
(unless (fboundp 'jm_flip_2) (defgeneric jm_flip_2 (this p1 p2)))
(defmethod jm_flip_2 ((this GDInstructionState) _layer _back)
  (declare (ignorable this _layer _back))
  (let (_name)
  (declare (ignorable _name))
    (block jreturn
        (if (jm_containsKey_1 (JR.lexicalField this 'f_flipNames) _layer)
            (progn
            (setf _name (aref (jm_get_1 (JR.lexicalField this 'f_flipNames) _layer) (if _back 1 0)))
            (if (jm_setAnimation_1 (slot-value _layer 'f_gdObject) (jm_getAnimation_1 (slot-value _layer 'f_gdObject) _name))
                (progn
                (jm_resetAnimation_0 _layer))))))))

    
(unless (fboundp 'jm_needsSpritePoints_0) (defgeneric jm_needsSpritePoints_0 (this)))
(defmethod jm_needsSpritePoints_0 ((this GDInstructionState))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (jm_isEmpty_0 (JR.lexicalField this 'f_spritePoints))))))

    
(unless (fboundp 'jm_registerPoint_5) (defgeneric jm_registerPoint_5 (this p1 p2 p3 p4 p5)))
(defmethod jm_registerPoint_5 ((this GDInstructionState) _name _animation _point _x _y)
  (declare (ignorable this _name _animation _point _x _y))
  (let ()
    (block jreturn
        (jm_registerPoint_7 this _name _animation _point _x _y 0 0))))

    
(unless (fboundp 'jm_registerPoint_7) (defgeneric jm_registerPoint_7 (this p1 p2 p3 p4 p5 p6 p7)))
(defmethod jm_registerPoint_7 ((this GDInstructionState) _name _animation _point _x _y _originX _originY)
  (declare (ignorable this _name _animation _point _x _y _originX _originY))
  (let ()
    (block jreturn
        (jm_put_2 (JR.lexicalField this 'f_spritePoints) (JR.concat (JR.concat (JR.concat (JR.concat _name "/") (JR.str _animation)) "/") _point) (vector _x _y _originX _originY)))))

    
(unless (fboundp 'jm_hasOffsetOrigin_2) (defgeneric jm_hasOffsetOrigin_2 (this p1 p2)))
(defmethod jm_hasOffsetOrigin_2 ((this GDInstructionState) _anyType _point)
  (declare (ignorable this _anyType _point))
  (let (_xy)
  (declare (ignorable _xy))
    (block jreturn
        (setf _xy (jm_get_1 (JR.lexicalField this 'f_spritePoints) (JR.concat (JR.concat (JR.concat (JR.concat (JR.str (slot-value _anyType 'f_name)) "/") (JR.str (slot-value _anyType 'f_animation))) "/") _point)))
        (return-from jreturn (and (not (null _xy)) (or (/= (aref _xy 2) 0) (/= (aref _xy 3) 0)))))))

    
(unless (fboundp 'jm_spriteWorldPoint_3) (defgeneric jm_spriteWorldPoint_3 (this p1 p2 p3)))
(defmethod jm_spriteWorldPoint_3 ((this GDInstructionState) _anyType _point _horizontal)
  (declare (ignorable this _anyType _point _horizontal))
  (let (_xy _base _x _y _angle _offset)
  (declare (ignorable _xy _base _x _y _angle _offset))
    (block jreturn
        (setf _xy (jm_get_1 (JR.lexicalField this 'f_spritePoints) (JR.concat (JR.concat (JR.concat (JR.concat (JR.str (slot-value _anyType 'f_name)) "/") (JR.str (slot-value _anyType 'f_animation))) "/") _point)))
        (setf _base (if _horizontal (jm_X_0 _anyType) (jm_Y_0 _anyType)))
        (if (null _xy)
            (progn
            (return-from jreturn _base)))
        (setf _x (coerce (* (coerce (JR.i32 (- (aref _xy 0) (aref _xy 2))) 'single-float) (slot-value _anyType 'f_scaleX)) 'double-float))
        (setf _y (coerce (* (coerce (JR.i32 (- (aref _xy 1) (aref _xy 3))) 'single-float) (slot-value _anyType 'f_scaleY)) 'double-float))
        (setf _angle (JR.toRadians (jm_Angle_0 _anyType)))
        (setf _offset (if _horizontal (- (* _x (cos _angle)) (* _y (sin _angle))) (+ (* _x (sin _angle)) (* _y (cos _angle)))))
        (return-from jreturn (JR.i32 (+ _base (JR.i32 (JR.round _offset))))))))

    
(unless (fboundp 'jm_pointOffset_4) (defgeneric jm_pointOffset_4 (this p1 p2 p3 p4)))
(defmethod jm_pointOffset_4 ((this GDInstructionState) _layer _point _axis _fallback)
  (declare (ignorable this _layer _point _axis _fallback))
  (let (_key)
  (declare (ignorable _key))
    (block jreturn
        (if (jm_isEmpty_0 (JR.lexicalField this 'f_spritePoints))
            (progn
            (return-from jreturn _fallback)))
        (setf _key (JR.concat (JR.concat (JR.concat (JR.concat (JR.str (slot-value (slot-value _layer 'f_gdObject) 'f_name)) "/") (JR.str (slot-value (slot-value _layer 'f_gdObject) 'f_animation))) "/") _point))
        (return-from jreturn (if (jm_containsKey_1 (JR.lexicalField this 'f_spritePoints) _key) (aref (jm_get_1 (JR.lexicalField this 'f_spritePoints) _key) _axis) _fallback)))))

    
(unless (fboundp 'jm_pointerDown_1) (defgeneric jm_pointerDown_1 (this p1)))
(defmethod jm_pointerDown_1 ((this GDInstructionState) _name)
  (declare (ignorable this _name))
  (let (_code)
  (declare (ignorable _code))
    (block jreturn
        (setf _code (if (JR.equalsIgnoreCase "Right" _name) 3 (if (JR.equalsIgnoreCase "Middle" _name) 2 1)))
        (return-from jreturn (and (jm_pointerDown_0 this) (= (JR.lexicalField this 'f_pressedButton) _code))))))

    
(unless (fboundp 'jm_pressNumber_0) (defgeneric jm_pressNumber_0 (this)))
(defmethod jm_pressNumber_0 ((this GDInstructionState))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (JR.lexicalField this 'f_pressNumber)))))

    
(unless (fboundp 'jm_touchBeganOnSide_2) (defgeneric jm_touchBeganOnSide_2 (this p1 p2)))
(defmethod jm_touchBeganOnSide_2 ((this GDInstructionState) _left _width)
  (declare (ignorable this _left _width))
  (let (_id)
  (declare (ignorable _id))
    (block jreturn
        (let* ((jitems (JR.lexicalField this 'f_touchStarts)) (jcursor (unless (vectorp jitems) (jm_iterator_0 jitems))) (joffset 0))
        (block jbreak (loop while (if jcursor (jm_hasNext_0 jcursor) (< joffset (length jitems))) do (let ((_id (if jcursor (jm_next_0 jcursor) (prog1 (aref jitems joffset) (incf joffset)))))
                (block jcontinue
            (if (and (jm_containsKey_1 (JR.lexicalField this 'f_pressedPoints) _id) (eq (< (jm_getX_0 (jm_get_1 (JR.lexicalField this 'f_pressedPoints) _id)) (JR.idiv _width 2)) _left))
                (progn
                (return-from jreturn t))))))))
        (return-from jreturn nil))))

    
(unless (fboundp 'jm_pointerDown_0) (defgeneric jm_pointerDown_0 (this)))
(defmethod jm_pointerDown_0 ((this GDInstructionState))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (not (jm_isEmpty_0 (JR.lexicalField this 'f_pressedPoints)))))))

    
(unless (fboundp 'jm_randomIndex_0) (defgeneric jm_randomIndex_0 (this)))
(defmethod jm_randomIndex_0 ((this GDInstructionState))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (JR.lexicalField this 'f_randomIndex)))))

    
(unless (fboundp 'jm_chooseRandom_2) (defgeneric jm_chooseRandom_2 (this p1 p2)))
(defmethod jm_chooseRandom_2 ((this GDInstructionState) _layers _visibility)
  (declare (ignorable this _layers _visibility))
  (let (_count _layer _index)
  (declare (ignorable _count _layer _index))
    (block jreturn
        (setf _count 0)
        (setf (JR.lexicalField this 'f_randomIndex) 0)
        (progn
            (setf _index 0)
            (block jbreak (loop while (< _index (jm_size_0 _layers)) do
                (block jcontinue
            (setf _layer (jm_get_1 _layers _index))
            (if (or (jm_isDestroyed_0 _layer) (and (/= _visibility 0) (not (eq (> _visibility 0) (jm_isVisible_0 _layer)))))
                (progn
                (return-from jcontinue)))
            (setf _count (JR.i32 (+ _count 1)))
            (if (< (* (random 1d0) (coerce _count 'double-float)) 1.0d0)
                (progn
                (setf (JR.lexicalField this 'f_randomIndex) _index))))
                (setf _index (JR.i32 (+ _index 1))))))
        (return-from jreturn (> _count 0)))))

    
(unless (fboundp 'jm_pressedCenter_3) (defgeneric jm_pressedCenter_3 (this p1 p2 p3)))
(defmethod jm_pressedCenter_3 ((this GDInstructionState) _objects _horizontal _fallback)
  (declare (ignorable this _objects _horizontal _fallback))
  (let (_layer _index)
  (declare (ignorable _layer _index))
    (block jreturn
        (progn
            (setf _index 0)
            (block jbreak (loop while (< _index (jm_size_0 _objects)) do
                (block jcontinue
            (setf _layer (jm_get_1 _objects _index))
            (if (jm_pressing_1 this _layer)
                (progn
                (return-from jreturn (if _horizontal (jm_CenterX_0 (slot-value _layer 'f_gdObject)) (jm_CenterY_0 (slot-value _layer 'f_gdObject)))))))
                (setf _index (JR.i32 (+ _index 1))))))
        (return-from jreturn _fallback))))

    
(unless (fboundp 'jm_startingSelectors_0) (defgeneric jm_startingSelectors_0 (this)))
(defmethod jm_startingSelectors_0 ((this GDInstructionState))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (and (>= (JR.lexicalField this 'f_selectorStart) 0) (= (JR.lexicalField this 'f_selectorStart) (JR.lexicalField this 'f_frameIndex)))))))

    
(unless (fboundp 'jm_updateSelector_1) (defgeneric jm_updateSelector_1 (this p1)))
(defmethod jm_updateSelector_1 ((this GDInstructionState) _layer)
  (declare (ignorable this _layer))
  (let (_point _index)
  (declare (ignorable _point _index))
    (block jreturn
        (if (< (JR.lexicalField this 'f_selectorStart) 0)
            (progn
            (setf (JR.lexicalField this 'f_selectorStart) (JR.lexicalField this 'f_frameIndex))))
        (setf (slot-value (slot-value _layer 'f_selector) 'f_chosen) 0)
        (progn
            (setf _index 0)
            (block jbreak (loop while (< _index (jm_size_0 (JR.lexicalField this 'f_clickEnds))) do
                (block jcontinue
            (setf _point (jm_get_1 (JR.lexicalField this 'f_clickEnds) _index))
            (if (and (jm_inside_2 this _layer (jm_get_1 (JR.lexicalField this 'f_clickStarts) _index)) (jm_inside_2 this _layer _point))
                (progn
                (jm_click_2 (slot-value _layer 'f_selector) (JR.i32 (- (jm_getX_0 _point) (jm_getXP_0 _layer))) (JR.i32 (- (jm_getY_0 _point) (jm_getYP_0 _layer)))))))
                (setf _index (JR.i32 (+ _index 1)))))))))

    
(unless (fboundp 'jm_pressingAny_1) (defgeneric jm_pressingAny_1 (this p1)))
(defmethod jm_pressingAny_1 ((this GDInstructionState) _objects)
  (declare (ignorable this _objects))
  (let (_i)
  (declare (ignorable _i))
    (block jreturn
        (progn
            (setf _i 0)
            (block jbreak (loop while (< _i (jm_size_0 _objects)) do
                (block jcontinue
            (if (jm_pressing_1 this (jm_get_1 _objects _i))
                (progn
                (return-from jreturn t))))
                (setf _i (JR.i32 (+ _i 1))))))
        (return-from jreturn nil))))

    
(unless (fboundp 'jm_hasPointerInput_0) (defgeneric jm_hasPointerInput_0 (this)))
(defmethod jm_hasPointerInput_0 ((this GDInstructionState))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (or (not (jm_isEmpty_0 (JR.lexicalField this 'f_pressedPoints))) (not (jm_isEmpty_0 (JR.lexicalField this 'f_clickEnds))))))))

    
(unless (fboundp 'jm_updateSwitch_2) (defgeneric jm_updateSwitch_2 (this p1 p2)))
(defmethod jm_updateSwitch_2 ((this GDInstructionState) _layer _initial)
  (declare (ignorable this _layer _initial))
  (let (_value)
  (declare (ignorable _value))
    (block jreturn
        (setf _value (jm_getOrDefault_2 (JR.lexicalField this 'f_switches) _layer _initial))
        (jm_put_2 (JR.lexicalField this 'f_previousSwitches) _layer _value)
        (if (not (jm_containsKey_1 (JR.lexicalField this 'f_switches) _layer))
            (progn
            (jm_setSwitch_2 this _layer _value)))
        (if (jm_clicked_1 this _layer)
            (progn
            (jm_setSwitch_2 this _layer (not _value)))))))

    
(unless (fboundp 'jm_setSwitch_2) (defgeneric jm_setSwitch_2 (this p1 p2)))
(defmethod jm_setSwitch_2 ((this GDInstructionState) _layer _checked)
  (declare (ignorable this _layer _checked))
  (let ()
    (block jreturn
        (jm_put_2 (JR.lexicalField this 'f_switches) _layer _checked)
        (if (jm_setAnimation_1 (slot-value _layer 'f_gdObject) (jm_getAnimationFromIndex_1 (slot-value _layer 'f_gdObject) (if _checked 1 0)))
            (progn
            (jm_resetAnimation_0 _layer))))))

    
(unless (fboundp 'jm_checked_1) (defgeneric jm_checked_1 (this p1)))
(defmethod jm_checked_1 ((this GDInstructionState) _layer)
  (declare (ignorable this _layer))
  (let ()
    (block jreturn
        (return-from jreturn (jm_getOrDefault_2 (JR.lexicalField this 'f_switches) _layer nil)))))

    
(unless (fboundp 'jm_justSwitched_2) (defgeneric jm_justSwitched_2 (this p1 p2)))
(defmethod jm_justSwitched_2 ((this GDInstructionState) _layer _value)
  (declare (ignorable this _layer _value))
  (let ()
    (block jreturn
        (return-from jreturn (and (eq (jm_checked_1 this _layer) _value) (not (eq (jm_getOrDefault_2 (JR.lexicalField this 'f_previousSwitches) _layer nil) _value)))))))

    
(unless (fboundp 'jm_registerTouchStick_3) (defgeneric jm_registerTouchStick_3 (this p1 p2 p3)))
(defmethod jm_registerTouchStick_3 ((this GDInstructionState) _player _identifier _layers)
  (declare (ignorable this _player _identifier _layers))
  (let ()
    (block jreturn
        (jm_put_2 (JR.lexicalField this 'f_touchSticks) (JR.concat (JR.concat (JR.str _player) ":") _identifier) _layers))))

    
(unless (fboundp 'jm_touchStick_3) (defgeneric jm_touchStick_3 (this p1 p2 p3)))
(defmethod jm_touchStick_3 ((this GDInstructionState) _player _identifier _angle)
  (declare (ignorable this _player _identifier _angle))
  (let (_layers _layer _index)
  (declare (ignorable _layers _layer _index))
    (block jreturn
        (setf _layers (jm_get_1 (JR.lexicalField this 'f_touchSticks) (JR.concat (JR.concat (JR.str _player) ":") _identifier)))
        (if (or (null _layers) (= (jm_size_0 _layers) 0))
            (progn
            (return-from jreturn 0.0d0)))
        (progn
            (setf _index 0)
            (block jbreak (loop while (< _index (jm_size_0 _layers)) do
                (block jcontinue
            (setf _layer (jm_get_1 _layers _index))
            (if (not (eq (jm_stickPosition_1 this _layer) (JR.lexicalField this 'f_idlePoint)))
                (progn
                (return-from jreturn (jm_joystick_2 this _layer _angle)))))
                (setf _index (JR.i32 (+ _index 1))))))
        (return-from jreturn (if _angle (jm_joystick_2 this (jm_get_1 _layers 0) t) 0)))))

    
(unless (fboundp 'jm_stickPosition_1) (defgeneric jm_stickPosition_1 (this p1)))
(defmethod jm_stickPosition_1 ((this GDInstructionState) _layer)
  (declare (ignorable this _layer))
  (let (_id)
  (declare (ignorable _id))
    (block jreturn
        (let* ((jitems (jm_keySet_0 (JR.lexicalField this 'f_pressedPoints))) (jcursor (unless (vectorp jitems) (jm_iterator_0 jitems))) (joffset 0))
        (block jbreak (loop while (if jcursor (jm_hasNext_0 jcursor) (< joffset (length jitems))) do (let ((_id (if jcursor (jm_next_0 jcursor) (prog1 (aref jitems joffset) (incf joffset)))))
                (block jcontinue
            (if (and (jm_inside_2 this _layer (jm_get_1 (JR.lexicalField this 'f_pressedPoints) _id)) (jm_containsKey_1 (JR.lexicalField this 'f_touchPoints) _id))
                (progn
                (return-from jreturn (jm_get_1 (JR.lexicalField this 'f_touchPoints) _id)))))))))
        (return-from jreturn (JR.lexicalField this 'f_idlePoint)))))

    
(unless (fboundp 'jm_joystick_2) (defgeneric jm_joystick_2 (this p1 p2)))
(defmethod jm_joystick_2 ((this GDInstructionState) _layer _angle)
  (declare (ignorable this _layer _angle))
  (let (_point _x _y _radius)
  (declare (ignorable _point _x _y _radius))
    (block jreturn
        (setf _point (jm_stickPosition_1 this _layer))
        (if (eq _point (JR.lexicalField this 'f_idlePoint))
            (progn
            (return-from jreturn (if _angle (jm_getOrDefault_2 (JR.lexicalField this 'f_stickAngles) _layer 0.0d0) 0))))
        (setf _x (coerce (JR.i32 (- (jm_getX_0 _point) (jm_CenterX_0 (slot-value _layer 'f_gdObject)))) 'double-float))
        (setf _y (coerce (JR.i32 (- (jm_getY_0 _point) (jm_CenterY_0 (slot-value _layer 'f_gdObject)))) 'double-float))
        (setf _radius (max 1 (* (min (slot-value (slot-value _layer 'f_gdObject) 'f_width) (slot-value (slot-value _layer 'f_gdObject) 'f_height)) 0.5d0)))
        (if (or (/= _x 0.0d0) (/= _y 0.0d0))
            (progn
            (jm_put_2 (JR.lexicalField this 'f_stickAngles) _layer (JR.toDegrees (atan _y _x)))))
        (return-from jreturn (if _angle (jm_getOrDefault_2 (JR.lexicalField this 'f_stickAngles) _layer 0.0d0) (min 1 (/ (JR.hypot _x _y) _radius)))))))

    
(unless (fboundp 'jm_activateJoystick_2) (defgeneric jm_activateJoystick_2 (this p1 p2)))
(defmethod jm_activateJoystick_2 ((this GDInstructionState) _layer _pad)
  (declare (ignorable this _layer _pad))
  (let (_handle _radians _distance _x _y)
  (declare (ignorable _handle _radians _distance _x _y))
    (block jreturn
        (if (not (jm_containsKey_1 (JR.lexicalField this 'f_joystickPads) _layer))
            (progn
            (jm_put_2 (JR.lexicalField this 'f_joystickPads) _layer (jm_create_4 _pad this (jm_getXP_0 _layer) (jm_getYP_0 _layer) (slot-value (slot-value _layer 'f_gdObject) 'f_gdLayerName)))))
        (setf _handle (jm_get_1 (JR.lexicalField this 'f_joystickPads) _layer))
        (setf _radians (JR.toRadians (jm_joystick_2 this _layer t)))
        (setf _distance (* (* (jm_joystick_2 this _layer nil) (min (slot-value (slot-value _layer 'f_gdObject) 'f_width) (slot-value (slot-value _layer 'f_gdObject) 'f_height))) 0.5d0))
        (setf _x (JR.i32 (+ (JR.i32 (- (jm_CenterX_0 (slot-value _layer 'f_gdObject)) (JR.idiv (slot-value (slot-value _handle 'f_gdObject) 'f_width) 2))) (JR.i32 (JR.round (* _distance (cos _radians)))))))
        (setf _y (JR.i32 (+ (JR.i32 (- (jm_CenterY_0 (slot-value _layer 'f_gdObject)) (JR.idiv (slot-value (slot-value _handle 'f_gdObject) 'f_height) 2))) (JR.i32 (JR.round (* _distance (sin _radians)))))))
        (jm_setPosition_3 _handle _x _y (JR.i32 (+ (jm_getZP_0 _layer) 1)))
        (jm_updateGDObject_1 _handle 0))))

    
(unless (fboundp 'jm_pressingX_1) (defgeneric jm_pressingX_1 (this p1)))
(defmethod jm_pressingX_1 ((this GDInstructionState) _layer)
  (declare (ignorable this _layer))
  (let (_point _id)
  (declare (ignorable _point _id))
    (block jreturn
        (let* ((jitems (jm_keySet_0 (JR.lexicalField this 'f_pressedPoints))) (jcursor (unless (vectorp jitems) (jm_iterator_0 jitems))) (joffset 0))
        (block jbreak (loop while (if jcursor (jm_hasNext_0 jcursor) (< joffset (length jitems))) do (let ((_id (if jcursor (jm_next_0 jcursor) (prog1 (aref jitems joffset) (incf joffset)))))
                (block jcontinue
            (if (and (jm_inside_2 this _layer (jm_get_1 (JR.lexicalField this 'f_pressedPoints) _id)) (jm_containsKey_1 (JR.lexicalField this 'f_touchPoints) _id))
                (progn
                (setf _point (jm_get_1 (JR.lexicalField this 'f_touchPoints) _id))
                (return-from jreturn (jm_sliderCoordinate_3 _layer (jm_getX_0 _point) (jm_getY_0 _point) t)))))))))
        (return-from jreturn (jm_getXP_0 _layer)))))

    
(unless (fboundp 'jm_pressedOutside_1) (defgeneric jm_pressedOutside_1 (this p1)))
(defmethod jm_pressedOutside_1 ((this GDInstructionState) _layer)
  (declare (ignorable this _layer))
  (let (_id)
  (declare (ignorable _id))
    (block jreturn
        (let* ((jitems (jm_keySet_0 (JR.lexicalField this 'f_pressedPoints))) (jcursor (unless (vectorp jitems) (jm_iterator_0 jitems))) (joffset 0))
        (block jbreak (loop while (if jcursor (jm_hasNext_0 jcursor) (< joffset (length jitems))) do (let ((_id (if jcursor (jm_next_0 jcursor) (prog1 (aref jitems joffset) (incf joffset)))))
                (block jcontinue
            (if (and (and (jm_inside_2 this _layer (jm_get_1 (JR.lexicalField this 'f_pressedPoints) _id)) (jm_containsKey_1 (JR.lexicalField this 'f_touchPoints) _id)) (not (jm_inside_2 this _layer (jm_get_1 (JR.lexicalField this 'f_touchPoints) _id))))
                (progn
                (return-from jreturn t))))))))
        (return-from jreturn nil))))

    
(unless (fboundp 'jm_pressing_1) (defgeneric jm_pressing_1 (this p1)))
(defmethod jm_pressing_1 ((this GDInstructionState) _layer)
  (declare (ignorable this _layer))
  (let (_id)
  (declare (ignorable _id))
    (block jreturn
        (let* ((jitems (jm_keySet_0 (JR.lexicalField this 'f_pressedPoints))) (jcursor (unless (vectorp jitems) (jm_iterator_0 jitems))) (joffset 0))
        (block jbreak (loop while (if jcursor (jm_hasNext_0 jcursor) (< joffset (length jitems))) do (let ((_id (if jcursor (jm_next_0 jcursor) (prog1 (aref jitems joffset) (incf joffset)))))
                (block jcontinue
            (if (and (jm_inside_2 this _layer (jm_get_1 (JR.lexicalField this 'f_pressedPoints) _id)) (jm_inside_2 this _layer (jm_get_1 (JR.lexicalField this 'f_touchPoints) _id)))
                (progn
                (return-from jreturn t))))))))
        (return-from jreturn nil))))

    
(unless (fboundp 'jm_overPointer_3) (defgeneric jm_overPointer_3 (this p1 p2 p3)))
(defmethod jm_overPointer_3 ((this GDInstructionState) _layer _x _y)
  (declare (ignorable this _layer _x _y))
  (let (_point)
  (declare (ignorable _point))
    (block jreturn
        (let* ((jitems (JR.lexicalField this 'f_clickEnds)) (jcursor (unless (vectorp jitems) (jm_iterator_0 jitems))) (joffset 0))
        (block jbreak (loop while (if jcursor (jm_hasNext_0 jcursor) (< joffset (length jitems))) do (let ((_point (if jcursor (jm_next_0 jcursor) (prog1 (aref jitems joffset) (incf joffset)))))
                (block jcontinue
            (if (jm_inside_2 this _layer _point)
                (progn
                (return-from jreturn t))))))))
        (if (not (jm_isEmpty_0 (JR.lexicalField this 'f_clickEnds)))
            (progn
            (return-from jreturn nil)))
        (return-from jreturn (jm_hovered_3 this _layer _x _y)))))

    
(unless (fboundp 'jm_hovered_3) (defgeneric jm_hovered_3 (this p1 p2 p3)))
(defmethod jm_hovered_3 ((this GDInstructionState) _layer _x _y)
  (declare (ignorable this _layer _x _y))
  (let (_point)
  (declare (ignorable _point))
    (block jreturn
        (if (not (jm_layerVisible_1 this (slot-value (slot-value _layer 'f_gdObject) 'f_gdLayerName)))
            (progn
            (return-from jreturn nil)))
        (let* ((jitems (jm_values_0 (JR.lexicalField this 'f_touchPoints))) (jcursor (unless (vectorp jitems) (jm_iterator_0 jitems))) (joffset 0))
        (block jbreak (loop while (if jcursor (jm_hasNext_0 jcursor) (< joffset (length jitems))) do (let ((_point (if jcursor (jm_next_0 jcursor) (prog1 (aref jitems joffset) (incf joffset)))))
                (block jcontinue
            (if (jm_inside_2 this _layer _point)
                (progn
                (return-from jreturn t))))))))
        (if (jm_hasPathOrigin_0 _layer)
            (progn
            (return-from jreturn (jm_pathContains_2 _layer _x _y))))
        (return-from jreturn (jm_isInside_6 (RectangleCollisionUtil.jm_getInstance_0) (jm_getXP_0 _layer) (jm_hitTop_0 _layer) (jm_getX2_0 _layer) (jm_hitBottom_0 _layer) _x _y)))))

    
(unless (fboundp 'jm_clickedIndex_1) (defgeneric jm_clickedIndex_1 (this p1)))
(defmethod jm_clickedIndex_1 ((this GDInstructionState) _layers)
  (declare (ignorable this _layers))
  (let (_layer _i)
  (declare (ignorable _layer _i))
    (block jreturn
        (progn
            (setf _i 0)
            (block jbreak (loop while (< _i (jm_size_0 _layers)) do
                (block jcontinue
            (setf _layer (jm_get_1 _layers _i))
            (if (and (not (jm_isDestroyed_0 _layer)) (jm_clicked_1 this _layer))
                (progn
                (return-from jreturn _i))))
                (setf _i (JR.i32 (+ _i 1))))))
        (return-from jreturn (JR.i32 (- 1))))))

    
(unless (fboundp 'jm_updateInputFocus_1) (defgeneric jm_updateInputFocus_1 (this p1)))
(defmethod jm_updateInputFocus_1 ((this GDInstructionState) _layer)
  (declare (ignorable this _layer))
  (let (_last _focused)
  (declare (ignorable _last _focused))
    (block jreturn
        (if (not (jm_isEmpty_0 (JR.lexicalField this 'f_clickEnds)))
            (progn
            (setf _last (JR.i32 (- (jm_size_0 (JR.lexicalField this 'f_clickEnds)) 1)))
            (setf _focused (and (and (and (jm_isVisible_0 _layer) (slot-value _layer 'f_sceneLayerVisible)) (jm_inside_2 this _layer (jm_get_1 (JR.lexicalField this 'f_clickStarts) _last))) (jm_inside_2 this _layer (jm_get_1 (JR.lexicalField this 'f_clickEnds) _last))))
            (jm_click_2 (GDTextInputFocus.jm_getInstance_0) _layer _focused)
            (if _focused
                (progn
                (jm_press_2 (GDTextInputFocus.jm_getInstance_0) _layer (JR.i32 (- (jm_getX_0 (jm_get_1 (JR.lexicalField this 'f_clickEnds) _last)) (jm_getXP_0 _layer)))))))))))

    
(defun GDInstructionState.jm_insideChoice_4 (_layer _point _bounds _start)
  (declare (ignorable _layer _point _bounds _start))
  (let (_x _y _width _height)
  (declare (ignorable _x _y _width _height))
    (block jreturn
        (setf _x (JR.i32 (* (JR.i32 (- (jm_getX_0 _point) (jm_getXP_0 _layer))) (aref _bounds 0))))
        (setf _y (JR.i32 (* (JR.i32 (- (jm_getY_0 _point) (jm_getYP_0 _layer))) (aref _bounds 1))))
        (setf _width (slot-value (slot-value _layer 'f_gdObject) 'f_width))
        (setf _height (slot-value (slot-value _layer 'f_gdObject) 'f_height))
        (return-from jreturn (and (and (and (>= _x (JR.i32 (* (aref _bounds _start) _width))) (< _x (JR.i32 (* (JR.i32 (+ (aref _bounds _start) (aref _bounds (JR.i32 (+ _start 2))))) _width)))) (>= _y (JR.i32 (* (aref _bounds (JR.i32 (+ _start 1))) _height)))) (< _y (JR.i32 (* (JR.i32 (+ (aref _bounds (JR.i32 (+ _start 1))) (aref _bounds (JR.i32 (+ _start 3))))) _height))))))))

    
(unless (fboundp 'jm_dialogCoordinate_2) (defgeneric jm_dialogCoordinate_2 (this p1 p2)))
(defmethod jm_dialogCoordinate_2 ((this GDInstructionState) _layer _horizontal)
  (declare (ignorable this _layer _horizontal))
  (let (_index _start _end)
  (declare (ignorable _index _start _end))
    (block jreturn
        (if (jm_isEmpty_0 (JR.lexicalField this 'f_clickEnds))
            (progn
            (return-from jreturn (JR.i32 (- 1)))))
        (setf _index (JR.i32 (- (jm_size_0 (JR.lexicalField this 'f_clickEnds)) 1)))
        (setf _start (jm_get_1 (JR.lexicalField this 'f_clickStarts) _index))
        (if (or (or (or (< (jm_getX_0 _start) (jm_getXP_0 _layer)) (>= (jm_getX_0 _start) (jm_getX2_0 _layer))) (< (jm_getY_0 _start) (jm_getYP_0 _layer))) (>= (jm_getY_0 _start) (jm_getY2_0 _layer)))
            (progn
            (return-from jreturn (JR.i32 (- 1)))))
        (setf _end (jm_get_1 (JR.lexicalField this 'f_clickEnds) _index))
        (return-from jreturn (if _horizontal (JR.i32 (- (jm_getX_0 _end) (jm_getXP_0 _layer))) (JR.i32 (- (jm_getY_0 _end) (jm_getYP_0 _layer))))))))

    
(unless (fboundp 'jm_titleHit_2) (defgeneric jm_titleHit_2 (this p1 p2)))
(defmethod jm_titleHit_2 ((this GDInstructionState) _layer _bounds)
  (declare (ignorable this _layer _bounds))
  (let (_start _i)
  (declare (ignorable _start _i))
    (block jreturn
        (if (not (jm_layerVisible_1 this (slot-value (slot-value _layer 'f_gdObject) 'f_gdLayerName)))
            (progn
            (return-from jreturn (JR.i32 (- 1)))))
        (progn
            (setf _i 0)
            (block jbreak (loop while (< _i (jm_size_0 (JR.lexicalField this 'f_clickEnds))) do
                (block jcontinue
            (progn
                (setf _start 2)
                (block jbreak (loop while (< (JR.i32 (+ _start 3)) (length _bounds)) do
                    (block jcontinue
                (if (and (GDInstructionState.jm_insideChoice_4 _layer (jm_get_1 (JR.lexicalField this 'f_clickStarts) _i) _bounds _start) (GDInstructionState.jm_insideChoice_4 _layer (jm_get_1 (JR.lexicalField this 'f_clickEnds) _i) _bounds _start))
                    (progn
                    (return-from jreturn (JR.idiv (JR.i32 (- _start 2)) 4)))))
                    (setf _start (JR.i32 (+ _start 4)))))))
                (setf _i (JR.i32 (+ _i 1))))))
        (return-from jreturn (JR.i32 (- 1))))))

    
(unless (fboundp 'jm_choiceClicked_2) (defgeneric jm_choiceClicked_2 (this p1 p2)))
(defmethod jm_choiceClicked_2 ((this GDInstructionState) _layer _bounds)
  (declare (ignorable this _layer _bounds))
  (let (_start _i)
  (declare (ignorable _start _i))
    (block jreturn
        (if (not (jm_layerVisible_1 this (slot-value (slot-value _layer 'f_gdObject) 'f_gdLayerName)))
            (progn
            (return-from jreturn nil)))
        (progn
            (setf _i 0)
            (block jbreak (loop while (< _i (jm_size_0 (JR.lexicalField this 'f_clickEnds))) do
                (block jcontinue
            (progn
                (setf _start 2)
                (block jbreak (loop while (< (JR.i32 (+ _start 3)) (length _bounds)) do
                    (block jcontinue
                (if (and (GDInstructionState.jm_insideChoice_4 _layer (jm_get_1 (JR.lexicalField this 'f_clickStarts) _i) _bounds _start) (GDInstructionState.jm_insideChoice_4 _layer (jm_get_1 (JR.lexicalField this 'f_clickEnds) _i) _bounds _start))
                    (progn
                    (return-from jreturn t))))
                    (setf _start (JR.i32 (+ _start 4)))))))
                (setf _i (JR.i32 (+ _i 1))))))
        (return-from jreturn nil))))

    
(unless (fboundp 'jm_hasDialogueClick_0) (defgeneric jm_hasDialogueClick_0 (this)))
(defmethod jm_hasDialogueClick_0 ((this GDInstructionState))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (not (jm_isEmpty_0 (JR.lexicalField this 'f_clickEnds)))))))

    
(unless (fboundp 'jm_clicked_1) (defgeneric jm_clicked_1 (this p1)))
(defmethod jm_clicked_1 ((this GDInstructionState) _layer)
  (declare (ignorable this _layer))
  (let (_i)
  (declare (ignorable _i))
    (block jreturn
        (progn
            (setf _i 0)
            (block jbreak (loop while (< _i (jm_size_0 (JR.lexicalField this 'f_clickEnds))) do
                (block jcontinue
            (if (and (jm_inside_2 this _layer (jm_get_1 (JR.lexicalField this 'f_clickStarts) _i)) (jm_inside_2 this _layer (jm_get_1 (JR.lexicalField this 'f_clickEnds) _i)))
                (progn
                (setf (JR.lexicalField this 'f_clickedObject) (slot-value (slot-value _layer 'f_gdObject) 'f_name))
                (return-from jreturn t))))
                (setf _i (JR.i32 (+ _i 1))))))
        (return-from jreturn nil))))

    
(unless (fboundp 'jm_groupCoordinate_3) (defgeneric jm_groupCoordinate_3 (this p1 p2 p3)))
(defmethod jm_groupCoordinate_3 ((this GDInstructionState) _layer _pixel _horizontal)
  (declare (ignorable this _layer _pixel _horizontal))
  (let (_name _util _center)
  (declare (ignorable _name _util _center))
    (block jreturn
        (setf _name (slot-value (slot-value _layer 'f_gdObject) 'f_gdLayerName))
        (if (or (not (JR.lexicalField this 'f_groupCamera)) (not (jm_containsKey_1 (JR.lexicalField this 'f_followedViews) _name)))
            (progn
            (return-from jreturn _pixel)))
        (setf _util (GDUtil.jm_getInstance_0))
        (setf _center (JR.idiv (if _horizontal (jm_SceneWindowWidth_0 _util) (jm_SceneWindowHeight_0 _util)) 2))
        (return-from jreturn (JR.i32 (+ (JR.i32 (+ (jm_projectedOrigin_2 this _name _horizontal) _center)) (JR.i32 (JR.round (/ (coerce (JR.i32 (- _pixel _center)) 'double-float) (jm_cameraZoom_1 this _name))))))))))

    
(unless (fboundp 'jm_overNamedObjects_4) (defgeneric jm_overNamedObjects_4 (this p1 p2 p3 p4)))
(defmethod jm_overNamedObjects_4 ((this GDInstructionState) _scene _game _name _point)
  (declare (ignorable this _scene _game _name _point))
  (let (_members _x _y _item)
  (declare (ignorable _members _x _y _item))
    (block jreturn
        (setf _members (ArrayList.jnew_0))
        (jm_collect_3 (JR.lexicalField this 'f_variables) _scene _name _members)
        (if (jm_isEmpty_0 _members)
            (progn
            (jm_collect_3 (JR.lexicalField this 'f_variables) _game _name _members)))
        (let* ((jitems _members) (jcursor (unless (vectorp jitems) (jm_iterator_0 jitems))) (joffset 0))
        (block jbreak (loop while (if jcursor (jm_hasNext_0 jcursor) (< joffset (length jitems))) do (let ((_item (if jcursor (jm_next_0 jcursor) (prog1 (aref jitems joffset) (incf joffset)))))
                (block jcontinue
            (if (or (or (jm_isDestroyed_0 _item) (not (jm_isVisible_0 _item))) (not (jm_layerVisible_1 this (slot-value (slot-value _item 'f_gdObject) 'f_gdLayerName))))
                (progn
                (return-from jcontinue)))
            (setf _x (jm_groupCoordinate_3 this _item (jm_getX_0 _point) t))
            (setf _y (jm_groupCoordinate_3 this _item (jm_getY_0 _point) nil))
            (if (not (eq (slot-value _item 'f_viewControl) (GDViewControl.jstatic_EMPTY)))
                (progn
                (if (jm_contains_2 (slot-value _item 'f_viewControl) (JR.i32 (- _x (jm_getXP_0 _item))) (JR.i32 (- _y (jm_getYP_0 _item))))
                    (progn
                    (return-from jreturn t))))
                (if (and (and (and (>= _x (jm_getXP_0 _item)) (< _x (jm_getX2_0 _item))) (>= _y (jm_getYP_0 _item))) (< _y (jm_getY2_0 _item)))
                (progn
                (return-from jreturn t)))))))))
        (return-from jreturn nil))))

    
(unless (fboundp 'jm_usesGroupCamera_1) (defgeneric jm_usesGroupCamera_1 (this p1)))
(defmethod jm_usesGroupCamera_1 ((this GDInstructionState) _layer)
  (declare (ignorable this _layer))
  (let ()
    (block jreturn
        (return-from jreturn (and (JR.lexicalField this 'f_groupCamera) (jm_containsKey_1 (JR.lexicalField this 'f_followedViews) _layer))))))

    
(unless (fboundp 'jm_dragCancelled_1) (defgeneric jm_dragCancelled_1 (this p1)))
(defmethod jm_dragCancelled_1 ((this GDInstructionState) _layer)
  (declare (ignorable this _layer))
  (let ()
    (block jreturn
        (return-from jreturn (jm_contains_1 (JR.lexicalField this 'f_cancelledDrags) _layer)))))

    
(unless (fboundp 'jm_cancelDrag_3) (defgeneric jm_cancelDrag_3 (this p1 p2 p3)))
(defmethod jm_cancelDrag_3 ((this GDInstructionState) _layer _duration _easing)
  (declare (ignorable this _layer _duration _easing))
  (let (_origin)
  (declare (ignorable _origin))
    (block jreturn
        (setf _origin (jm_get_1 (JR.lexicalField this 'f_dragOrigins) _layer))
        (if (or (or (or (or (null _origin) (not (eq (slot-value _origin 'f_anyType) (slot-value _layer 'f_gdObject)))) (jm_isDestroyed_0 _layer)) (jm_dragging_2 this _layer (slot-value _origin 'f_behavior))) (jm_containsKey_1 (JR.lexicalField this 'f_dragReturns) _layer))
            (progn
            (return-from jreturn)))
        (jm_startPosition_8 (JR.lexicalField this 'f_tweens) _layer (GDInstructionState.jstatic_RETURN_TWEEN) (slot-value _origin 'f_x) (slot-value _origin 'f_y) _easing (jm_sceneTime_0 this) (max 0 _duration) nil)
        (jm_enableBehavior_3 this _layer (slot-value _origin 'f_behavior) nil)
        (jm_put_2 (JR.lexicalField this 'f_dragReturns) _layer _origin)
        (jm_remove_1 (JR.lexicalField this 'f_dragOrigins) _layer))))

    
(unless (fboundp 'jm_finishDragReturns_0) (defgeneric jm_finishDragReturns_0 (this)))
(defmethod jm_finishDragReturns_0 ((this GDInstructionState))
  (declare (ignorable this))
  (let (_layers _layer _origin)
  (declare (ignorable _layers _layer _origin))
    (block jreturn
        (if (jm_isEmpty_0 (JR.lexicalField this 'f_dragReturns))
            (progn
            (return-from jreturn)))
        (setf _layers (jm_iterator_0 (jm_keySet_0 (JR.lexicalField this 'f_dragReturns))))
        (block jbreak (loop while (jm_hasNext_0 _layers) do
                (block jcontinue
            (setf _layer (jm_next_0 _layers))
            (setf _origin (jm_get_1 (JR.lexicalField this 'f_dragReturns) _layer))
            (if (or (jm_isDestroyed_0 _layer) (not (eq (slot-value _layer 'f_gdObject) (slot-value _origin 'f_anyType))))
                (progn
                (jm_remove_0 _layers))
                (if (jm_finished_2 (JR.lexicalField this 'f_tweens) _layer (GDInstructionState.jstatic_RETURN_TWEEN))
                (progn
                (jm_enableBehavior_3 this _layer (slot-value _origin 'f_behavior) t)
                (jm_add_1 (JR.lexicalField this 'f_cancelledDrags) _layer)
                (jm_remove_0 _layers))))))))))

    
(unless (fboundp 'jm_dragging_2) (defgeneric jm_dragging_2 (this p1 p2)))
(defmethod jm_dragging_2 ((this GDInstructionState) _layer _behavior)
  (declare (ignorable this _layer _behavior))
  (let (_drag)
  (declare (ignorable _drag))
    (block jreturn
        (let* ((jitems (jm_values_0 (JR.lexicalField this 'f_drags))) (jcursor (unless (vectorp jitems) (jm_iterator_0 jitems))) (joffset 0))
        (block jbreak (loop while (if jcursor (jm_hasNext_0 jcursor) (< joffset (length jitems))) do (let ((_drag (if jcursor (jm_next_0 jcursor) (prog1 (aref jitems joffset) (incf joffset)))))
                (block jcontinue
            (if (and (eq (slot-value _drag 'f_layer) _layer) (equal _behavior (slot-value _drag 'f_behavior)))
                (progn
                (return-from jreturn t))))))))
        (return-from jreturn nil))))

    
(unless (fboundp 'jm_dropped_1) (defgeneric jm_dropped_1 (this p1)))
(defmethod jm_dropped_1 ((this GDInstructionState) _layer)
  (declare (ignorable this _layer))
  (let ()
    (block jreturn
        (return-from jreturn (jm_contains_1 (JR.lexicalField this 'f_dropped) _layer)))))

    
(unless (fboundp 'jm_beginDrag_5) (defgeneric jm_beginDrag_5 (this p1 p2 p3 p4 p5)))
(defmethod jm_beginDrag_5 ((this GDInstructionState) _id _candidates _behavior _originX _originY)
  (declare (ignorable this _id _candidates _behavior _originX _originY))
  (let (_point _selected _layer _active)
  (declare (ignorable _point _selected _layer _active))
    (block jreturn
        (if (not (jm_containsKey_1 (JR.lexicalField this 'f_pressedPoints) _id))
            (progn
            (return-from jreturn)))
        (setf _point (jm_get_1 (JR.lexicalField this 'f_pressedPoints) _id))
        (setf _selected (jm_pickAt_3 this _candidates (JR.i32 (+ (jm_getX_0 _point) (JR.i32 (JR.round _originX)))) (JR.i32 (+ (jm_getY_0 _point) (JR.i32 (JR.round _originY))))))
        (if (< _selected 0)
            (progn
            (return-from jreturn)))
        (setf _layer (jm_get_1 _candidates _selected))
        (if (or (not (jm_enabled_2 this _layer _behavior)) (not (jm_isVisible_0 _layer)))
            (progn
            (return-from jreturn)))
        (if (and (jm_containsKey_1 (JR.lexicalField this 'f_drags) _id) (> (jm_getZP_0 (slot-value (jm_get_1 (JR.lexicalField this 'f_drags) _id) 'f_layer)) (jm_getZP_0 _layer)))
            (progn
            (return-from jreturn)))
        (let* ((jitems (jm_values_0 (JR.lexicalField this 'f_drags))) (jcursor (unless (vectorp jitems) (jm_iterator_0 jitems))) (joffset 0))
        (block jbreak (loop while (if jcursor (jm_hasNext_0 jcursor) (< joffset (length jitems))) do (let ((_active (if jcursor (jm_next_0 jcursor) (prog1 (aref jitems joffset) (incf joffset)))))
                (block jcontinue
            (if (eq (slot-value _active 'f_layer) _layer)
                (progn
                (return-from jreturn))))))))
        (jm_put_2 (JR.lexicalField this 'f_dragOrigins) _layer (let ((*JR.enclosingInstance* this)) (GDInstructionState_DragOrigin.jnew_2 _layer _behavior)))
        (jm_put_2 (JR.lexicalField this 'f_drags) _id (let ((*JR.enclosingInstance* this)) (GDInstructionState_Drag.jnew_4 _layer _behavior (jm_groupCoordinate_3 this _layer (jm_getX_0 _point) t) (jm_groupCoordinate_3 this _layer (jm_getY_0 _point) nil)))))))

    
(unless (fboundp 'jm_startTouch_2) (defgeneric jm_startTouch_2 (this p1 p2)))
(defmethod jm_startTouch_2 ((this GDInstructionState) _id _point)
  (declare (ignorable this _id _point))
  (let ()
    (block jreturn
        (jm_pressed_2 (JR.lexicalField this 'f_relativePointer) _id _point)
        (jm_remove_1 (JR.lexicalField this 'f_drags) _id)
        (setf (JR.lexicalField this 'f_pressedButton) (jm_latestButton_0 (GDPointer.jm_getInstance_0)))
        (if (= (JR.lexicalField this 'f_pressedButton) 1)
            (progn
            (jm_controlInput_4 this _id _point t nil)))
        (setf (JR.lexicalField this 'f_pressNumber) (JR.i64 (+ (JR.lexicalField this 'f_pressNumber) 1)))
        (setf (JR.lexicalField this 'f_touchStarted) t)
        (if (= (JR.lexicalField this 'f_pressedButton) 1)
            (progn
            (jm_begin_3 (JR.lexicalField this 'f_swipe) _id _point (JR.lexicalField this 'f_sceneMillis))
            (jm_begin_3 (JR.lexicalField this 'f_objectSwipe) _id _point (JR.lexicalField this 'f_sceneMillis))))
        (jm_add_1 (JR.lexicalField this 'f_touchStarts) _id)
        (jm_put_2 (JR.lexicalField this 'f_pressedPoints) _id _point)
        (jm_put_2 (JR.lexicalField this 'f_touchPoints) _id _point))))

    
(unless (fboundp 'jm_moveTouch_3) (defgeneric jm_moveTouch_3 (this p1 p2 p3)))
(defmethod jm_moveTouch_3 ((this GDInstructionState) _id _point _ended)
  (declare (ignorable this _id _point _ended))
  (let (_drag _previous)
  (declare (ignorable _drag _previous))
    (block jreturn
        (jm_controlInput_4 this _id _point nil _ended)
        (jm_move_5 (JR.lexicalField this 'f_swipe) _id _point _ended (JR.lexicalField this 'f_sceneMillis) (JR.lexicalField this 'f_frameIndex))
        (jm_move_5 (JR.lexicalField this 'f_objectSwipe) _id _point _ended (JR.lexicalField this 'f_sceneMillis) (JR.lexicalField this 'f_frameIndex))
        (if (jm_containsKey_1 (JR.lexicalField this 'f_drags) _id)
            (progn
            (setf _drag (jm_get_1 (JR.lexicalField this 'f_drags) _id))
            (if (and (not (jm_isDestroyed_0 (slot-value _drag 'f_layer))) (jm_enabled_2 this (slot-value _drag 'f_layer) (slot-value _drag 'f_behavior)))
                (progn
                (setf _previous (jm_getOrDefault_2 (JR.lexicalField this 'f_touchPoints) _id _point))
                (if (or (or (not _ended) (/= (jm_getX_0 _previous) (jm_getX_0 _point))) (/= (jm_getY_0 _previous) (jm_getY_0 _point)))
                    (progn
                    (jm_setPosition_3 (slot-value _drag 'f_layer) (JR.i32 (- (jm_groupCoordinate_3 this (slot-value _drag 'f_layer) (jm_getX_0 _point) t) (slot-value _drag 'f_offsetX))) (JR.i32 (- (jm_groupCoordinate_3 this (slot-value _drag 'f_layer) (jm_getY_0 _point) nil) (slot-value _drag 'f_offsetY))) (jm_getZP_0 (slot-value _drag 'f_layer)))
                    (jm_updateGDObject_1 (slot-value _drag 'f_layer) 0)))
                (if _ended
                    (progn
                    (jm_add_1 (JR.lexicalField this 'f_dropped) (slot-value _drag 'f_layer)))))
                (progn
                (jm_remove_1 (JR.lexicalField this 'f_drags) _id)))
            (if _ended
                (progn
                (jm_remove_1 (JR.lexicalField this 'f_drags) _id)))))
        (jm_moved_3 (JR.lexicalField this 'f_relativePointer) _id _point _ended)
        (if _ended
            (progn
            (jm_add_1 (JR.lexicalField this 'f_touchEnds) _id)
            (if (jm_containsKey_1 (JR.lexicalField this 'f_pressedPoints) _id)
                (progn
                (jm_add_1 (JR.lexicalField this 'f_clickStarts) (jm_remove_1 (JR.lexicalField this 'f_pressedPoints) _id))
                (jm_add_1 (JR.lexicalField this 'f_clickEnds) _point)))
            (jm_remove_1 (JR.lexicalField this 'f_touchPoints) _id))
            (if (jm_containsKey_1 (JR.lexicalField this 'f_touchPoints) _id)
            (progn
            (jm_put_2 (JR.lexicalField this 'f_touchPoints) _id _point)))))))

    
(unless (fboundp 'jm_updateButton_14) (defgeneric jm_updateButton_14 (this p1 p2 p3 p4 p5 p6 p7 p8 p9 p10 p11 p12 p13 p14)))
(defmethod jm_updateButton_14 ((this GDInstructionState) _layer _type _asset _idle _focused _pressed _easeIn _easeOut _fadeIn _fadeOut _thickness _outline _x _y)
  (declare (ignorable this _layer _type _asset _idle _focused _pressed _easeIn _easeOut _fadeIn _fadeOut _thickness _outline _x _y))
  (let (_down _over _active _effect)
  (declare (ignorable _down _over _active _effect))
    (block jreturn
        (if (or (not (slot-value _layer 'f_sceneLayerVisible)) (jm_isDestroyed_0 _layer))
            (progn
            (return-from jreturn)))
        (if (and (and (and (not (eq (slot-value _layer 'f_bitmapText) (GDBitmapText.jstatic_EMPTY))) (> (jm_width_0 (slot-value _layer 'f_bitmapText)) 0)) (> (jm_height_0 (slot-value _layer 'f_bitmapText)) 0)) (or (or (or (not (eq (slot-value (slot-value _layer 'f_gdObject) 'f_width) (jm_width_0 (slot-value _layer 'f_bitmapText)))) (not (eq (slot-value (slot-value _layer 'f_gdObject) 'f_height) (jm_height_0 (slot-value _layer 'f_bitmapText))))) (/= (jm_getWidth_0 _layer) (jm_width_0 (slot-value _layer 'f_bitmapText)))) (/= (jm_getHeight_0 _layer) (jm_height_0 (slot-value _layer 'f_bitmapText)))))
            (progn
            (jm_setTextGeometry_2 _layer (jm_width_0 (slot-value _layer 'f_bitmapText)) (jm_height_0 (slot-value _layer 'f_bitmapText)))))
        (setf _down (jm_pressing_1 this _layer))
        (setf _over (and (not (jm_pressedOutside_1 this _layer)) (jm_hovered_3 this _layer _x _y)))
        (setf _active (or _down _over))
        (if (not (eq (slot-value _layer 'f_bitmapText) (GDBitmapText.jstatic_EMPTY)))
            (progn
            (setf _effect (if _down _pressed (if _over _focused _idle)))
            (if (JR.endsWith _type "ButtonObjectEffects")
                (progn
                (jm_buttonOutline_2 (slot-value _layer 'f_bitmapText) (if (= (length _effect) 0) 0 _thickness) _outline))
                (if (and (JR.endsWith _type "ButtonColorTintTween") (not (= (length _effect) 0)))
                (progn
                (jm_setTint_1 (slot-value _layer 'f_bitmapText) (GDRichText.jm_rgb_1 _effect)))))
            (return-from jreturn)))
        (if (eq (slot-value _layer 'f_buttonEffect) (GDButtonEffect.jstatic_EMPTY))
            (progn
            (setf (slot-value _layer 'f_buttonEffect) (GDButtonEffect.jnew_4 _type _asset _thickness _outline))))
        (jm_update_6 (slot-value _layer 'f_buttonEffect) _layer (if _down "Pressed" (if _over "Focused" "Idle")) (if _down _pressed (if _over _focused _idle)) (jm_sceneTime_0 this) (if _active _easeIn _easeOut) (if _active _fadeIn _fadeOut)))))

    
(unless (fboundp 'jm_spawner_1) (defgeneric jm_spawner_1 (this p1)))
(defmethod jm_spawner_1 ((this GDInstructionState) _layer)
  (declare (ignorable this _layer))
  (let ()
    (block jreturn
        (if (not (jm_containsKey_1 (JR.lexicalField this 'f_spawners) _layer))
            (progn
            (jm_put_2 (JR.lexicalField this 'f_spawners) _layer (GDObjectSpawner.jnew_0))))
        (return-from jreturn (jm_get_1 (JR.lexicalField this 'f_spawners) _layer)))))

    
(unless (fboundp 'jm_stepLinkedPaths_8) (defgeneric jm_stepLinkedPaths_8 (this p1 p2 p3 p4 p5 p6 p7 p8)))
(defmethod jm_stepLinkedPaths_8 ((this GDInstructionState) _layers _behavior _elapsed _acceleration _maximum _rotate _rotationSpeed _offset)
  (declare (ignorable this _layers _behavior _elapsed _acceleration _maximum _rotate _rotationSpeed _offset))
  (let (_actor _i)
  (declare (ignorable _actor _i))
    (block jreturn
        (progn
            (setf _i 0)
            (block jbreak (loop while (< _i (jm_size_0 _layers)) do
                (block jcontinue
            (setf _actor (jm_get_1 _layers _i))
            (if (jm_isDestroyed_0 _actor)
                (progn
                (jm_remove_1 (JR.lexicalField this 'f_linkMotion) _actor))
                (if (and (jm_containsKey_1 (JR.lexicalField this 'f_linkMotion) _actor) (jm_enabled_2 this _actor _behavior))
                (progn
                (jm_step_7 (jm_get_1 (JR.lexicalField this 'f_linkMotion) _actor) _actor (jm_layerDelta_2 this (slot-value (slot-value _actor 'f_gdObject) 'f_gdLayerName) _elapsed) _acceleration _maximum _rotate _rotationSpeed _offset)))))
                (setf _i (JR.i32 (+ _i 1)))))))))

    
(unless (fboundp 'jm_stepTurrets_3) (defgeneric jm_stepTurrets_3 (this p1 p2 p3)))
(defmethod jm_stepTurrets_3 ((this GDInstructionState) _layers _name _elapsed)
  (declare (ignorable this _layers _name _elapsed))
  (let (_layer _i)
  (declare (ignorable _layer _i))
    (block jreturn
        (progn
            (setf _i 0)
            (block jbreak (loop while (< _i (jm_size_0 _layers)) do
                (block jcontinue
            (setf _layer (jm_get_1 _layers _i))
            (if (and (not (jm_isDestroyed_0 _layer)) (jm_enabled_2 this _layer _name))
                (progn
                (jm_step_2 (jm_turret_1 (slot-value _layer 'f_gdObject) _name) _layer (jm_layerDelta_2 this (slot-value (slot-value _layer 'f_gdObject) 'f_gdLayerName) _elapsed)))))
                (setf _i (JR.i32 (+ _i 1)))))))))

    
(unless (fboundp 'jm_updateAbilities_1) (defgeneric jm_updateAbilities_1 (this p1)))
(defmethod jm_updateAbilities_1 ((this GDInstructionState) _layer)
  (declare (ignorable this _layer))
  (let (_key _index _down _up)
  (declare (ignorable _key _index _down _up))
    (block jreturn
        (jm_begin_1 (slot-value _layer 'f_abilities) (jm_sceneTime_0 this))
        (if (or (or (jm_isDestroyed_0 _layer) (not (slot-value _layer 'f_sceneLayerVisible))) (not (jm_isVisible_0 _layer)))
            (progn
            (return-from jreturn)))
        (if (jm_keys_0 (slot-value _layer 'f_abilities))
            (progn
            (progn
                (setf _index 0)
                (block jbreak (loop while (< _index (jm_count_0 (slot-value _layer 'f_abilities))) do
                    (block jcontinue
                (setf _key (jm_key_1 (slot-value _layer 'f_abilities) _index))
                (if (not (= (length _key) 0))
                    (progn
                    (jm_input_3 (slot-value _layer 'f_abilities) _index (jm_held_1 this _key) (jm_justPressed_1 this _key)))))
                    (setf _index (JR.i32 (+ _index 1))))))))
        (progn
            (setf _index 0)
            (block jbreak (loop while (< _index (jm_size_0 (JR.lexicalField this 'f_clickStarts))) do
                (block jcontinue
            (setf _down (jm_get_1 (JR.lexicalField this 'f_clickStarts) _index))
            (setf _up (jm_get_1 (JR.lexicalField this 'f_clickEnds) _index))
            (jm_click_4 (slot-value _layer 'f_abilities) (JR.i32 (- (jm_getX_0 _down) (jm_getXP_0 _layer))) (JR.i32 (- (jm_getY_0 _down) (jm_getYP_0 _layer))) (JR.i32 (- (jm_getX_0 _up) (jm_getXP_0 _layer))) (JR.i32 (- (jm_getY_0 _up) (jm_getYP_0 _layer)))))
                (setf _index (JR.i32 (+ _index 1)))))))))

    
(unless (fboundp 'jm_updateScroll_1) (defgeneric jm_updateScroll_1 (this p1)))
(defmethod jm_updateScroll_1 ((this GDInstructionState) _layer)
  (declare (ignorable this _layer))
  (let (_x _y _start _id _i)
  (declare (ignorable _x _y _start _id _i))
    (block jreturn
        (if (or (not (slot-value _layer 'f_sceneLayerVisible)) (jm_isDestroyed_0 _layer))
            (progn
            (jm_end_0 (slot-value _layer 'f_scrollView))
            (return-from jreturn)))
        (setf _x (jm_getXP_0 _layer))
        (setf _y (jm_getYP_0 _layer))
        (let* ((jitems (jm_keySet_0 (JR.lexicalField this 'f_pressedPoints))) (jcursor (unless (vectorp jitems) (jm_iterator_0 jitems))) (joffset 0))
        (block jbreak (loop while (if jcursor (jm_hasNext_0 jcursor) (< joffset (length jitems))) do (let ((_id (if jcursor (jm_next_0 jcursor) (prog1 (aref jitems joffset) (incf joffset)))))
                (block jcontinue
            (setf _start (jm_get_1 (JR.lexicalField this 'f_pressedPoints) _id))
            (if (jm_containsKey_1 (JR.lexicalField this 'f_touchPoints) _id)
                (progn
                (jm_drag_5 (slot-value _layer 'f_scrollView) _id (JR.i32 (- (jm_getX_0 _start) _x)) (JR.i32 (- (jm_getY_0 _start) _y)) (JR.i32 (- (jm_getY_0 (jm_get_1 (JR.lexicalField this 'f_touchPoints) _id)) _y)) nil))))))))
        (progn
            (setf _i 0)
            (block jbreak (loop while (< _i (jm_size_0 (JR.lexicalField this 'f_clickStarts))) do
                (block jcontinue
            (setf _start (jm_get_1 (JR.lexicalField this 'f_clickStarts) _i))
            (jm_drag_5 (slot-value _layer 'f_scrollView) 0 (JR.i32 (- (jm_getX_0 _start) _x)) (JR.i32 (- (jm_getY_0 _start) _y)) (JR.i32 (- (jm_getY_0 (jm_get_1 (JR.lexicalField this 'f_clickEnds) _i)) _y)) t))
                (setf _i (JR.i32 (+ _i 1))))))
        (if (jm_isEmpty_0 (JR.lexicalField this 'f_pressedPoints))
            (progn
            (jm_end_0 (slot-value _layer 'f_scrollView)))))))

    
(unless (fboundp 'jm_pinching_0) (defgeneric jm_pinching_0 (this)))
(defmethod jm_pinching_0 ((this GDInstructionState))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (= (jm_size_0 (JR.lexicalField this 'f_touchPoints)) 2)))))

    
(unless (fboundp 'jm_pinchCenter_2) (defgeneric jm_pinchCenter_2 (this p1 p2)))
(defmethod jm_pinchCenter_2 ((this GDInstructionState) _horizontal _layer)
  (declare (ignorable this _horizontal _layer))
  (let (_sum _point)
  (declare (ignorable _sum _point))
    (block jreturn
        (if (not (jm_pinching_0 this))
            (progn
            (return-from jreturn 0.0d0)))
        (setf _sum 0.0d0)
        (let* ((jitems (jm_values_0 (JR.lexicalField this 'f_touchPoints))) (jcursor (unless (vectorp jitems) (jm_iterator_0 jitems))) (joffset 0))
        (block jbreak (loop while (if jcursor (jm_hasNext_0 jcursor) (< joffset (length jitems))) do (let ((_point (if jcursor (jm_next_0 jcursor) (prog1 (aref jitems joffset) (incf joffset)))))
                (block jcontinue
            (setf _sum (+ _sum (coerce (if _horizontal (jm_getX_0 _point) (jm_getY_0 _point)) 'double-float))))))))
        (return-from jreturn (+ (/ _sum 2.0d0) (coerce (if _horizontal (jm_cameraLeft_1 this _layer) (jm_cameraTop_1 this _layer)) 'double-float))))))

    
(unless (fboundp 'jm_startedTouches_0) (defgeneric jm_startedTouches_0 (this)))
(defmethod jm_startedTouches_0 ((this GDInstructionState))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (jm_size_0 (JR.lexicalField this 'f_touchStarts))))))

    
(unless (fboundp 'jm_hasPointer_1) (defgeneric jm_hasPointer_1 (this p1)))
(defmethod jm_hasPointer_1 ((this GDInstructionState) _id)
  (declare (ignorable this _id))
  (let ()
    (block jreturn
        (return-from jreturn (jm_containsKey_1 (JR.lexicalField this 'f_touchPoints) _id)))))

    
(unless (fboundp 'jm_startedId_1) (defgeneric jm_startedId_1 (this p1)))
(defmethod jm_startedId_1 ((this GDInstructionState) _index)
  (declare (ignorable this _index))
  (let ()
    (block jreturn
        (if (or (< _index 0) (>= _index (jm_size_0 (JR.lexicalField this 'f_touchStarts))))
            (progn
            (return-from jreturn (JR.i32 (- 1)))))
        (return-from jreturn (jm_get_1 (JR.lexicalField this 'f_touchStarts) _index)))))

    
(unless (fboundp 'jm_hasTouchEnded_0) (defgeneric jm_hasTouchEnded_0 (this)))
(defmethod jm_hasTouchEnded_0 ((this GDInstructionState))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (not (jm_isEmpty_0 (JR.lexicalField this 'f_touchEnds)))))))

    
(unless (fboundp 'jm_ended_1) (defgeneric jm_ended_1 (this p1)))
(defmethod jm_ended_1 ((this GDInstructionState) _id)
  (declare (ignorable this _id))
  (let ()
    (block jreturn
        (return-from jreturn (jm_contains_1 (JR.lexicalField this 'f_touchEnds) _id)))))

    
(unless (fboundp 'jm_touchCoordinate_2) (defgeneric jm_touchCoordinate_2 (this p1 p2)))
(defmethod jm_touchCoordinate_2 ((this GDInstructionState) _id _horizontal)
  (declare (ignorable this _id _horizontal))
  (let (_point)
  (declare (ignorable _point))
    (block jreturn
        (if (not (jm_containsKey_1 (JR.lexicalField this 'f_touchPoints) _id))
            (progn
            (return-from jreturn 0)))
        (setf _point (jm_get_1 (JR.lexicalField this 'f_touchPoints) _id))
        (return-from jreturn (if _horizontal (jm_getX_0 _point) (jm_getY_0 _point))))))

    
(unless (fboundp 'jm_draggingControl_1) (defgeneric jm_draggingControl_1 (this p1)))
(defmethod jm_draggingControl_1 ((this GDInstructionState) _layer)
  (declare (ignorable this _layer))
  (let ()
    (block jreturn
        (return-from jreturn (jm_containsValue_1 (JR.lexicalField this 'f_controlPointers) _layer)))))

    
(unless (fboundp 'jm_hasViewControl_1) (defgeneric jm_hasViewControl_1 (this p1)))
(defmethod jm_hasViewControl_1 ((this GDInstructionState) _layer)
  (declare (ignorable this _layer))
  (let ()
    (block jreturn
        (return-from jreturn (jm_contains_1 (JR.lexicalField this 'f_viewControls) _layer)))))

    
(unless (fboundp 'jm_addViewControl_1) (defgeneric jm_addViewControl_1 (this p1)))
(defmethod jm_addViewControl_1 ((this GDInstructionState) _layer)
  (declare (ignorable this _layer))
  (let ()
    (block jreturn
        (if (not (jm_contains_1 (JR.lexicalField this 'f_viewControls) _layer))
            (progn
            (jm_add_1 (JR.lexicalField this 'f_viewControls) _layer))))))

    
(unless (fboundp 'jm_controlInput_4) (defgeneric jm_controlInput_4 (this p1 p2 p3 p4)))
(defmethod jm_controlInput_4 ((this GDInstructionState) _id _point _press _ended)
  (declare (ignorable this _id _point _press _ended))
  (let (_control)
  (declare (ignorable _control))
    (block jreturn
        (if _press
            (progn
            (jm_remove_1 (JR.lexicalField this 'f_controlPointers) _id)
            (let* ((jitems (JR.lexicalField this 'f_viewControls)) (jcursor (unless (vectorp jitems) (jm_iterator_0 jitems))) (joffset 0))
            (block jbreak (loop while (if jcursor (jm_hasNext_0 jcursor) (< joffset (length jitems))) do (let ((_control (if jcursor (jm_next_0 jcursor) (prog1 (aref jitems joffset) (incf joffset)))))
                    (block jcontinue
                (if (and (and (and (jm_isVisible_0 _control) (not (jm_isDestroyed_0 _control))) (jm_layerVisible_1 this (slot-value (slot-value _control 'f_gdObject) 'f_gdLayerName))) (jm_contains_2 (slot-value _control 'f_viewControl) (JR.i32 (- (jm_getX_0 _point) (jm_getXP_0 _control))) (JR.i32 (- (jm_getY_0 _point) (jm_getYP_0 _control)))))
                    (progn
                    (jm_put_2 (JR.lexicalField this 'f_controlPointers) _id _control)
                    (return-from jbreak))))))))))
        (if (jm_containsKey_1 (JR.lexicalField this 'f_controlPointers) _id)
            (progn
            (setf _control (jm_get_1 (JR.lexicalField this 'f_controlPointers) _id))
            (jm_input_2 (slot-value _control 'f_viewControl) (JR.i32 (- (jm_getX_0 _point) (jm_getXP_0 _control))) _press)
            (jm_put_2 (JR.lexicalField this 'f_sliderValues) _control (jm_value_0 (slot-value _control 'f_viewControl)))
            (if _ended
                (progn
                (jm_remove_1 (JR.lexicalField this 'f_controlPointers) _id))))))))

    
(unless (fboundp 'jm_addStrokeSurface_5) (defgeneric jm_addStrokeSurface_5 (this p1 p2 p3 p4 p5)))
(defmethod jm_addStrokeSurface_5 ((this GDInstructionState) _layer _width _height _background _color)
  (declare (ignorable this _layer _width _height _background _color))
  (let ()
    (block jreturn
        (if (or (<= _width 0) (<= _height 0))
            (progn
            (return-from jreturn)))
        (setf (slot-value _layer 'f_strokeSurface) (GDStrokeSurface.jnew_2 _width _height))
        (jm_setColor_1 (slot-value _layer 'f_strokeSurface) _color)
        (setf (JR.lexicalField this 'f_strokeBackground) (logior (JR.i32 #xff000000) _background))
        (if (not (jm_contains_1 (JR.lexicalField this 'f_strokeLayers) _layer))
            (progn
            (jm_add_1 (JR.lexicalField this 'f_strokeLayers) _layer))))))

    
(unless (fboundp 'jm_renderStroke_2) (defgeneric jm_renderStroke_2 (this p1 p2)))
(defmethod jm_renderStroke_2 ((this GDInstructionState) _source _target)
  (declare (ignorable this _source _target))
  (let (_copy)
  (declare (ignorable _copy))
    (block jreturn
        (if (or (= (jm_width_0 (slot-value _source 'f_strokeSurface)) 0) (eq _source _target))
            (progn
            (return-from jreturn nil)))
        (setf _copy (jm_snapshot_0 (slot-value _source 'f_strokeSurface)))
        (setf (slot-value _target 'f_strokeSurface) _copy)
        (jm_setX_1 (slot-value _target 'f_gdObject) (JR.i32 (+ (jm_getXP_0 _source) (jm_left_0 (slot-value _source 'f_strokeSurface)))))
        (jm_setY_1 (slot-value _target 'f_gdObject) (JR.i32 (+ (jm_getYP_0 _source) (jm_top_0 (slot-value _source 'f_strokeSurface)))))
        (jm_updateSize_2 (slot-value _target 'f_gdObject) (jm_width_0 _copy) (jm_height_0 _copy))
        (jm_updateSize_0 _target)
        (jm_updatePosition_0 _target)
        (jm_remove_1 (JR.lexicalField this 'f_strokeLayers) _target)
        (jm_add_1 (JR.lexicalField this 'f_strokeLayers) _target)
        (return-from jreturn t))))

    
(unless (fboundp 'jm_forgetStroke_1) (defgeneric jm_forgetStroke_1 (this p1)))
(defmethod jm_forgetStroke_1 ((this GDInstructionState) _layer)
  (declare (ignorable this _layer))
  (let ()
    (block jreturn
        (if (not (eq (slot-value _layer 'f_strokeSurface) (GDStrokeSurface.jstatic_EMPTY)))
            (progn
            (jm_remove_1 (JR.lexicalField this 'f_strokeLayers) _layer))))))

    
(unless (fboundp 'jm_strokePixel_2) (defgeneric jm_strokePixel_2 (this p1 p2)))
(defmethod jm_strokePixel_2 ((this GDInstructionState) _x _y)
  (declare (ignorable this _x _y))
  (let (_color _depth _layer _sample _i)
  (declare (ignorable _color _depth _layer _sample _i))
    (block jreturn
        (setf _color (JR.lexicalField this 'f_strokeBackground))
        (setf _depth (Integer.jstatic_MIN_VALUE))
        (progn
            (setf _i (JR.i32 (- (jm_size_0 (JR.lexicalField this 'f_strokeLayers)) 1)))
            (block jbreak (loop while (>= _i 0) do
                (block jcontinue
            (setf _layer (jm_get_1 (JR.lexicalField this 'f_strokeLayers) _i))
            (if (or (jm_isDestroyed_0 _layer) (eq (slot-value _layer 'f_strokeSurface) (GDStrokeSurface.jstatic_EMPTY)))
                (progn
                (jm_remove_1 (JR.lexicalField this 'f_strokeLayers) _i)
                (return-from jcontinue)))
            (if (or (or (not (jm_isVisible_0 _layer)) (not (jm_layerVisible_1 this (slot-value (slot-value _layer 'f_gdObject) 'f_gdLayerName)))) (<= (jm_getZP_0 _layer) _depth))
                (progn
                (return-from jcontinue)))
            (setf _sample (jm_pixel_2 (slot-value _layer 'f_strokeSurface) (JR.i32 (- _x (jm_getXP_0 _layer))) (JR.i32 (- _y (jm_getYP_0 _layer)))))
            (if (/= (JR.urshift _sample 24) 0)
                (progn
                (setf _color _sample)
                (setf _depth (jm_getZP_0 _layer)))))
                (setf _i (JR.i32 (- _i 1))))))
        (return-from jreturn _color))))

    
(unless (fboundp 'jm_channel_3) (defgeneric jm_channel_3 (this p1 p2 p3)))
(defmethod jm_channel_3 ((this GDInstructionState) _function _x _y)
  (declare (ignorable this _function _x _y))
  (let (_component _frame _device _display _image _data _type _pixel _palette _rgb _alpha _shift)
  (declare (ignorable _component _frame _device _display _image _data _type _pixel _palette _rgb _alpha _shift))
    (block jreturn
        (if (not (jm_isEmpty_0 (JR.lexicalField this 'f_strokeLayers)))
            (progn
            (setf _component (if (JR.endsWith _function "Alpha") 24 (if (JR.endsWith _function "Red") 16 (if (JR.endsWith _function "Green") 8 0))))
            (return-from jreturn (logand (JR.urshift (jm_strokePixel_2 this _x _y) _component) 255))))
        (if (JR.lexicalField this 'f_displayImageUnavailable)
            (progn
            (return-from jreturn 0)))
        (if (or (or (not (JR.lexicalField this 'f_sampled)) (/= (JR.lexicalField this 'f_sampledX) _x)) (/= (JR.lexicalField this 'f_sampledY) _y))
            (progn
            (setf _frame nil)
            (handler-case (progn
                (setf _device (jm_invoke_1 (jm_getMethod_1 (Class.jm_forName_1 "org.microemu.device.DeviceFactory") "getDevice") nil))
                (setf _display (jm_invoke_1 (jm_getMethod_1 (JR.className _device) "getDeviceDisplay") _device))
                (setf _frame (jm_invoke_1 (jm_getMethod_1 (JR.className _display) "getDisplayImage") _display))) (error (jcaught) (cond
 ((JR.catchMatches jcaught (quote (ClassNotFoundException ))) (let ((_unavailable (JR.caught jcaught))) (declare (ignorable _unavailable))
                (setf (JR.lexicalField this 'f_displayImageUnavailable) t)
                (return-from jreturn 0)))
 ((JR.catchMatches jcaught (quote (NoSuchMethodException ))) (let ((_unavailable (JR.caught jcaught))) (declare (ignorable _unavailable))
                (setf (JR.lexicalField this 'f_displayImageUnavailable) t)
                (return-from jreturn 0))) (t (error jcaught)))))
            (setf _image (jm_get_1 (jm_getField_1 (JR.className _frame) "image") _frame))
            (setf _data (jm_invoke_1 (jm_getMethod_1 (JR.className _image) "getImageData") _image))
            (setf _type (JR.className _data))
            (if (or (or (or (< _x 0) (< _y 0)) (>= _x (jm_getInt_1 (jm_getField_1 _type "width") _data))) (>= _y (jm_getInt_1 (jm_getField_1 _type "height") _data)))
                (progn
                (return-from jreturn 0)))
            (setf _pixel (jm_invoke_3 (jm_getMethod_3 _type "getPixel" (Integer.jstatic_TYPE) (Integer.jstatic_TYPE)) _data _x _y))
            (setf _palette (jm_get_1 (jm_getField_1 _type "palette") _data))
            (setf _rgb (jm_invoke_2 (jm_getMethod_2 (JR.className _palette) "getRGB" (Integer.jstatic_TYPE)) _palette _pixel))
            (setf _alpha (jm_invoke_3 (jm_getMethod_3 _type "getAlpha" (Integer.jstatic_TYPE) (Integer.jstatic_TYPE)) _data _x _y))
            (setf (JR.lexicalField this 'f_sampledColor) (logior (logior (logior (JR.i32 (ash _alpha (logand 24 31))) (JR.i32 (ash (jm_getInt_1 (jm_getField_1 (JR.className _rgb) "red") _rgb) (logand 16 31)))) (JR.i32 (ash (jm_getInt_1 (jm_getField_1 (JR.className _rgb) "green") _rgb) (logand 8 31)))) (jm_getInt_1 (jm_getField_1 (JR.className _rgb) "blue") _rgb)))
            (setf (JR.lexicalField this 'f_sampledX) _x)
            (setf (JR.lexicalField this 'f_sampledY) _y)
            (setf (JR.lexicalField this 'f_sampled) t)))
        (setf _shift (if (JR.endsWith _function "Alpha") 24 (if (JR.endsWith _function "Red") 16 (if (JR.endsWith _function "Green") 8 0))))
        (return-from jreturn (logand (JR.urshift (JR.lexicalField this 'f_sampledColor) _shift) 255)))))

    
(unless (fboundp 'jm_addFieldPath_4) (defgeneric jm_addFieldPath_4 (this p1 p2 p3 p4)))
(defmethod jm_addFieldPath_4 ((this GDInstructionState) _layer _width _height _minimumLength)
  (declare (ignorable this _layer _width _height _minimumLength))
  (let ()
    (block jreturn
        (jm_put_2 (JR.lexicalField this 'f_fieldPaths) _layer (GDFieldPath.jnew_3 _width _height _minimumLength)))))

    
(unless (fboundp 'jm_noise2d_3) (defgeneric jm_noise2d_3 (this p1 p2 p3)))
(defmethod jm_noise2d_3 ((this GDInstructionState) _generator _x _y)
  (declare (ignorable this _generator _x _y))
  (let (_frequency _persistence _lacunarity _octaves _amplitude _weights _total _i)
  (declare (ignorable _frequency _persistence _lacunarity _octaves _amplitude _weights _total _i))
    (block jreturn
        (setf _frequency (jm_getOrDefault_2 (JR.lexicalField this 'f_noiseFrequencies) _generator 1.0d0))
        (setf _persistence (jm_getOrDefault_2 (JR.lexicalField this 'f_noisePersistence) _generator 0.5d0))
        (setf _lacunarity (jm_getOrDefault_2 (JR.lexicalField this 'f_noiseLacunarity) _generator 2.0d0))
        (setf _octaves (jm_getOrDefault_2 (JR.lexicalField this 'f_noiseOctaves) _generator 1))
        (setf _amplitude 1.0d0)
        (setf _weights 0.0d0)
        (setf _total 0.0d0)
        (progn
            (setf _i 0)
            (block jbreak (loop while (< _i _octaves) do
                (block jcontinue
            (setf _total (+ _total (* _amplitude (jm_value_2 (JR.lexicalField this 'f_noise) (* _x _frequency) (* _y _frequency)))))
            (setf _weights (+ _weights (abs _amplitude)))
            (setf _amplitude (* _amplitude _persistence))
            (setf _frequency (* _frequency _lacunarity)))
                (setf _i (JR.i32 (+ _i 1))))))
        (return-from jreturn (if (= _weights 0.0d0) 0 (/ _total _weights))))))

    
(unless (fboundp 'jm_setViewRay_6) (defgeneric jm_setViewRay_6 (this p1 p2 p3 p4 p5 p6)))
(defmethod jm_setViewRay_6 ((this GDInstructionState) _x _y _z _dx _dy _dz)
  (declare (ignorable this _x _y _z _dx _dy _dz))
  (let (_length)
  (declare (ignorable _length))
    (block jreturn
        (setf _length (sqrt (+ (+ (* _dx _dx) (* _dy _dy)) (* _dz _dz))))
        (if (or (not (> _length 0.0d0)) (not (Double.jm_isFinite_1 _length)))
            (progn
            (JR.throw (JR.newException "IllegalArgumentException" "Invalid view direction"))))
        (setf (JR.lexicalField this 'f_rayX) _x)
        (setf (JR.lexicalField this 'f_rayY) _y)
        (setf (JR.lexicalField this 'f_rayZ) _z)
        (setf (JR.lexicalField this 'f_rayDX) (/ _dx _length))
        (setf (JR.lexicalField this 'f_rayDY) (/ _dy _length))
        (setf (JR.lexicalField this 'f_rayDZ) (/ _dz _length))
        (setf (JR.lexicalField this 'f_hasViewRay) t))))

    
(unless (fboundp 'jm_listenForOrientation_1) (defgeneric jm_listenForOrientation_1 (this p1)))
(defmethod jm_listenForOrientation_1 ((this GDInstructionState) _enabled)
  (declare (ignorable this _enabled))
  (let ()
    (block jreturn
        (setf (JR.lexicalField this 'f_orientationListening) _enabled)
        (if (not _enabled)
            (progn
            (setf (JR.lexicalField this 'f_orientationAvailable) nil)
            (setf (JR.lexicalField this 'f_orientationFromDevice) nil)
            (setf (JR.lexicalField this 'f_alpha) 0.0d0)
            (setf (JR.lexicalField this 'f_beta) 0.0d0)
            (setf (JR.lexicalField this 'f_gamma) 0.0d0))))))

    
(unless (fboundp 'jm_orientationActive_0) (defgeneric jm_orientationActive_0 (this)))
(defmethod jm_orientationActive_0 ((this GDInstructionState))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (and (JR.lexicalField this 'f_orientationListening) (JR.lexicalField this 'f_orientationAvailable))))))

    
(unless (fboundp 'jm_orientationSample_3) (defgeneric jm_orientationSample_3 (this p1 p2 p3)))
(defmethod jm_orientationSample_3 ((this GDInstructionState) _heading _pitch _roll)
  (declare (ignorable this _heading _pitch _roll))
  (let ()
    (block jreturn
        (if (or (or (or (not (JR.lexicalField this 'f_orientationListening)) (not (Double.jm_isFinite_1 _heading))) (not (Double.jm_isFinite_1 _pitch))) (not (Double.jm_isFinite_1 _roll)))
            (progn
            (return-from jreturn)))
        (setf (JR.lexicalField this 'f_orientationFromDevice) t)
        (setf (JR.lexicalField this 'f_alpha) (rem (+ (rem _heading 360.0d0) 360.0d0) 360.0d0))
        (setf (JR.lexicalField this 'f_beta) _pitch)
        (setf (JR.lexicalField this 'f_gamma) _roll)
        (setf (JR.lexicalField this 'f_orientationAvailable) t))))

    
(unless (fboundp 'jm_keyboardOrientation_1) (defgeneric jm_keyboardOrientation_1 (this p1)))
(defmethod jm_keyboardOrientation_1 ((this GDInstructionState) _elapsed)
  (declare (ignorable this _elapsed))
  (let (_spin _roll _pitch)
  (declare (ignorable _spin _roll _pitch))
    (block jreturn
        (if (or (not (JR.lexicalField this 'f_orientationListening)) (JR.lexicalField this 'f_orientationFromDevice))
            (progn
            (return-from jreturn)))
        (setf _spin (JR.i32 (- (if (jm_held_1 this "E") 1 0) (if (jm_held_1 this "Q") 1 0))))
        (setf _roll (JR.i32 (- (if (jm_held_1 this "Right") 1 0) (if (jm_held_1 this "Left") 1 0))))
        (setf _pitch (JR.i32 (- (if (jm_held_1 this "Down") 1 0) (if (jm_held_1 this "Up") 1 0))))
        (if (or (or (/= _spin 0) (/= _roll 0)) (/= _pitch 0))
            (progn
            (setf (JR.lexicalField this 'f_orientationAvailable) t)))
        (setf (JR.lexicalField this 'f_alpha) (rem (+ (+ (JR.lexicalField this 'f_alpha) 360.0d0) (* (JR.i32 (* _spin (min 100 _elapsed))) 0.12d0)) 360))
        (setf (JR.lexicalField this 'f_beta) (coerce (JR.i32 (* 20 _pitch)) 'double-float))
        (setf (JR.lexicalField this 'f_gamma) (coerce (JR.i32 (* 20 _roll)) 'double-float)))))

    
(unless (fboundp 'jm_orientationAlpha_0) (defgeneric jm_orientationAlpha_0 (this)))
(defmethod jm_orientationAlpha_0 ((this GDInstructionState))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (JR.lexicalField this 'f_alpha)))))

    
(unless (fboundp 'jm_orientationBeta_0) (defgeneric jm_orientationBeta_0 (this)))
(defmethod jm_orientationBeta_0 ((this GDInstructionState))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (JR.lexicalField this 'f_beta)))))

    
(unless (fboundp 'jm_orientationGamma_0) (defgeneric jm_orientationGamma_0 (this)))
(defmethod jm_orientationGamma_0 ((this GDInstructionState))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (JR.lexicalField this 'f_gamma)))))

    
(unless (fboundp 'jm_objectTimer_2) (defgeneric jm_objectTimer_2 (this p1 p2)))
(defmethod jm_objectTimer_2 ((this GDInstructionState) _layer _name)
  (declare (ignorable this _layer _name))
  (let (_clocks)
  (declare (ignorable _clocks))
    (block jreturn
        (if (not (jm_containsKey_1 (JR.lexicalField this 'f_objectTimers) (slot-value _layer 'f_gdObject)))
            (progn
            (jm_put_2 (JR.lexicalField this 'f_objectTimers) (slot-value _layer 'f_gdObject) (HashMap.jnew_0))))
        (setf _clocks (jm_get_1 (JR.lexicalField this 'f_objectTimers) (slot-value _layer 'f_gdObject)))
        (if (not (jm_containsKey_1 _clocks _name))
            (progn
            (jm_put_2 _clocks _name (let ((*JR.enclosingInstance* this)) (GDInstructionState_ObjectTimer.jnew_1 (JR.lexicalField this 'f_sceneMillis))))))
        (return-from jreturn (jm_get_1 _clocks _name)))))

    
(unless (fboundp 'jm_resetObjectTimer_2) (defgeneric jm_resetObjectTimer_2 (this p1 p2)))
(defmethod jm_resetObjectTimer_2 ((this GDInstructionState) _layer _name)
  (declare (ignorable this _layer _name))
  (let (_clock)
  (declare (ignorable _clock))
    (block jreturn
        (setf _clock (jm_objectTimer_2 this _layer _name))
        (setf (slot-value _clock 'f_start) (JR.lexicalField this 'f_sceneMillis))
        (if (>= (slot-value _clock 'f_pausedAt) 0)
            (progn
            (setf (slot-value _clock 'f_pausedAt) (slot-value _clock 'f_start)))))))

    
(unless (fboundp 'jm_pauseObjectTimer_3) (defgeneric jm_pauseObjectTimer_3 (this p1 p2 p3)))
(defmethod jm_pauseObjectTimer_3 ((this GDInstructionState) _layer _name _paused)
  (declare (ignorable this _layer _name _paused))
  (let (_clock)
  (declare (ignorable _clock))
    (block jreturn
        (setf _clock (jm_objectTimer_2 this _layer _name))
        (if (and _paused (< (slot-value _clock 'f_pausedAt) 0))
            (progn
            (setf (slot-value _clock 'f_pausedAt) (JR.lexicalField this 'f_sceneMillis)))
            (if (and (not _paused) (>= (slot-value _clock 'f_pausedAt) 0))
            (progn
            (setf (slot-value _clock 'f_start) (JR.i32 (+ (slot-value _clock 'f_start) (JR.i64 (- (JR.lexicalField this 'f_sceneMillis) (slot-value _clock 'f_pausedAt))))))
            (setf (slot-value _clock 'f_pausedAt) (JR.i32 (- 1)))))))))

    
(unless (fboundp 'jm_hasObjectTimer_2) (defgeneric jm_hasObjectTimer_2 (this p1 p2)))
(defmethod jm_hasObjectTimer_2 ((this GDInstructionState) _layer _name)
  (declare (ignorable this _layer _name))
  (let ()
    (block jreturn
        (return-from jreturn (and (jm_containsKey_1 (JR.lexicalField this 'f_objectTimers) (slot-value _layer 'f_gdObject)) (jm_containsKey_1 (jm_get_1 (JR.lexicalField this 'f_objectTimers) (slot-value _layer 'f_gdObject)) _name))))))

    
(unless (fboundp 'jm_objectTimerPaused_2) (defgeneric jm_objectTimerPaused_2 (this p1 p2)))
(defmethod jm_objectTimerPaused_2 ((this GDInstructionState) _layer _name)
  (declare (ignorable this _layer _name))
  (let ()
    (block jreturn
        (return-from jreturn (and (jm_hasObjectTimer_2 this _layer _name) (>= (slot-value (jm_get_1 (jm_get_1 (JR.lexicalField this 'f_objectTimers) (slot-value _layer 'f_gdObject)) _name) 'f_pausedAt) 0))))))

    
(unless (fboundp 'jm_objectTimerReached_3) (defgeneric jm_objectTimerReached_3 (this p1 p2 p3)))
(defmethod jm_objectTimerReached_3 ((this GDInstructionState) _layer _name _seconds)
  (declare (ignorable this _layer _name _seconds))
  (let ()
    (block jreturn
        (if (not (jm_hasObjectTimer_2 this _layer _name))
            (progn
            (jm_resetObjectTimer_2 this _layer _name)
            (return-from jreturn nil)))
        (return-from jreturn (>= (jm_objectSeconds_2 this _layer _name) _seconds)))))

    
(unless (fboundp 'jm_readObjectTimer_2) (defgeneric jm_readObjectTimer_2 (this p1 p2)))
(defmethod jm_readObjectTimer_2 ((this GDInstructionState) _layer _name)
  (declare (ignorable this _layer _name))
  (let ()
    (block jreturn
        (return-from jreturn (if (jm_hasObjectTimer_2 this _layer _name) (jm_objectSeconds_2 this _layer _name) 0)))))

    
(unless (fboundp 'jm_removeObjectTimer_2) (defgeneric jm_removeObjectTimer_2 (this p1 p2)))
(defmethod jm_removeObjectTimer_2 ((this GDInstructionState) _layer _name)
  (declare (ignorable this _layer _name))
  (let ()
    (block jreturn
        (if (jm_containsKey_1 (JR.lexicalField this 'f_objectTimers) (slot-value _layer 'f_gdObject))
            (progn
            (jm_remove_1 (jm_get_1 (JR.lexicalField this 'f_objectTimers) (slot-value _layer 'f_gdObject)) _name))))))

    
(unless (fboundp 'jm_objectSeconds_2) (defgeneric jm_objectSeconds_2 (this p1 p2)))
(defmethod jm_objectSeconds_2 ((this GDInstructionState) _layer _name)
  (declare (ignorable this _layer _name))
  (let ()
    (block jreturn
        (return-from jreturn (* (jm_elapsed_1 (jm_objectTimer_2 this _layer _name) (JR.lexicalField this 'f_sceneMillis)) 0.001d0)))))

    
(unless (fboundp 'jm_sceneTime_0) (defgeneric jm_sceneTime_0 (this)))
(defmethod jm_sceneTime_0 ((this GDInstructionState))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (JR.lexicalField this 'f_sceneMillis)))))

    
(unless (fboundp 'jm_cursorMoving_2) (defgeneric jm_cursorMoving_2 (this p1 p2)))
(defmethod jm_cursorMoving_2 ((this GDInstructionState) _x _y)
  (declare (ignorable this _x _y))
  (let ()
    (block jreturn
        (if (/= (JR.lexicalField this 'f_cursorSampleFrame) (JR.lexicalField this 'f_frameIndex))
            (progn
            (setf (JR.lexicalField this 'f_cursorSampleFrame) (JR.lexicalField this 'f_frameIndex))
            (setf (JR.lexicalField this 'f_movedCursor) (or (/= (JR.lexicalField this 'f_cursorX) _x) (/= (JR.lexicalField this 'f_cursorY) _y)))
            (setf (JR.lexicalField this 'f_cursorX) _x)
            (setf (JR.lexicalField this 'f_cursorY) _y)
            (if (JR.lexicalField this 'f_movedCursor)
                (progn
                (setf (JR.lexicalField this 'f_lastCursorMotion) (JR.lexicalField this 'f_sceneMillis))))))
        (return-from jreturn (JR.lexicalField this 'f_movedCursor)))))

    
(unless (fboundp 'jm_cursorStill_3) (defgeneric jm_cursorStill_3 (this p1 p2 p3)))
(defmethod jm_cursorStill_3 ((this GDInstructionState) _x _y _seconds)
  (declare (ignorable this _x _y _seconds))
  (let ()
    (block jreturn
        (return-from jreturn (and (not (jm_cursorMoving_2 this _x _y)) (>= (coerce (JR.i64 (- (JR.lexicalField this 'f_sceneMillis) (JR.lexicalField this 'f_lastCursorMotion))) 'double-float) (* _seconds 1000.0d0)))))))

    
(JR.defmethod jm_afterSeconds_2 ((this GDInstructionState) _seconds _action)
  (JR.overload (list
    (list (lambda ( _seconds _action) 
  (let ()
    (block jreturn
        (jm_add_1 (JR.lexicalField this 'f_deferred) (let ((*JR.enclosingInstance* this)) (GDInstructionState_DeferredCall.jnew_2 (JR.i64 (+ (JR.lexicalField this 'f_sceneMillis) (max 0 (JR.round (* _seconds 1000.0d0))))) _action)))))) (list "D" "L:Runnable"))
    (list (lambda ( _seconds _action) 
  (let ()
    (block jreturn
        (jm_afterSeconds_2 this _seconds (let ((janon (make-instance 'JAnonymous_org_allbinary_game_canvas_GDInstructionState_1))) (setf (slot-value janon 'jcallbacks) (vector (lambda (janonSelf) (declare (ignorable janonSelf)) 
  (let ()
    (block jreturn
                (handler-case (progn
                    (jm_process_0 _action)) (error (jcaught) (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((_failure (JR.caught jcaught))) (declare (ignorable _failure))
                    (JR.throw (JR.newException "IllegalStateException" _failure)))) (t (error jcaught)))))))))) (JR.superInit "Runnable" 0 janon ) janon))))) (list "D" "L:GDNode"))) _seconds _action))

    
    
(unless (fboundp 'jm_resumeDueCalls_0) (defgeneric jm_resumeDueCalls_0 (this)))
(defmethod jm_resumeDueCalls_0 ((this GDInstructionState))
  (declare (ignorable this))
  (let (_ready _i _call)
  (declare (ignorable _ready _i _call))
    (block jreturn
        (setf _ready nil)
        (JR.withMonitor (this)
            (if (jm_isEmpty_0 (JR.lexicalField this 'f_deferred))
                (progn
                (return-from jreturn)))
            (setf _ready (ArrayList.jnew_0))
            (progn
                (setf _i 0)
                (block jbreak (loop while (< _i (jm_size_0 (JR.lexicalField this 'f_deferred))) do
                    (block jcontinue
                (if (<= (slot-value (jm_get_1 (JR.lexicalField this 'f_deferred) _i) 'f_due) (JR.lexicalField this 'f_sceneMillis))
                    (progn
                    (jm_add_1 _ready (jm_remove_1 (JR.lexicalField this 'f_deferred) _i)))
                    (progn
                    (setf _i (JR.i32 (+ _i 1))))))))))
        (let* ((jitems _ready) (jcursor (unless (vectorp jitems) (jm_iterator_0 jitems))) (joffset 0))
        (block jbreak (loop while (if jcursor (jm_hasNext_0 jcursor) (< joffset (length jitems))) do (let ((_call (if jcursor (jm_next_0 jcursor) (prog1 (aref jitems joffset) (incf joffset)))))
                (block jcontinue
            (jm_run_0 (slot-value _call 'f_action))))))))))

    
(unless (fboundp 'jm_removeTimer_1) (defgeneric jm_removeTimer_1 (this p1)))
(defmethod jm_removeTimer_1 ((this GDInstructionState) _timer)
  (declare (ignorable this _timer))
  (let ()
    (block jreturn
        (jm_remove_1 (JR.lexicalField this 'f_timerStarts) _timer)
        (jm_remove_1 (JR.lexicalField this 'f_pausedTimers) _timer))))

    
(unless (fboundp 'jm_timerPaused_1) (defgeneric jm_timerPaused_1 (this p1)))
(defmethod jm_timerPaused_1 ((this GDInstructionState) _timer)
  (declare (ignorable this _timer))
  (let ()
    (block jreturn
        (return-from jreturn (jm_containsKey_1 (JR.lexicalField this 'f_pausedTimers) _timer)))))

    
(unless (fboundp 'jm_pauseTimer_2) (defgeneric jm_pauseTimer_2 (this p1 p2)))
(defmethod jm_pauseTimer_2 ((this GDInstructionState) _timer _paused)
  (declare (ignorable this _timer _paused))
  (let (_duration)
  (declare (ignorable _duration))
    (block jreturn
        (if _paused
            (progn
            (jm_putIfAbsent_2 (JR.lexicalField this 'f_pausedTimers) _timer (JR.lexicalField this 'f_sceneMillis)))
            (if (jm_containsKey_1 (JR.lexicalField this 'f_pausedTimers) _timer)
            (progn
            (setf _duration (JR.i64 (- (JR.lexicalField this 'f_sceneMillis) (jm_remove_1 (JR.lexicalField this 'f_pausedTimers) _timer))))
            (jm_put_2 (JR.lexicalField this 'f_timerStarts) _timer (JR.i64 (+ (jm_getOrDefault_2 (JR.lexicalField this 'f_timerStarts) _timer 0) _duration)))))))))

    
(unless (fboundp 'jm_resetTimer_1) (defgeneric jm_resetTimer_1 (this p1)))
(defmethod jm_resetTimer_1 ((this GDInstructionState) _timer)
  (declare (ignorable this _timer))
  (let ()
    (block jreturn
        (jm_remove_1 (JR.lexicalField this 'f_pausedTimers) _timer)
        (jm_put_2 (JR.lexicalField this 'f_timerStarts) _timer (JR.lexicalField this 'f_sceneMillis)))))

    
(unless (fboundp 'jm_repeatEvery_2) (defgeneric jm_repeatEvery_2 (this p1 p2)))
(defmethod jm_repeatEvery_2 ((this GDInstructionState) _timer _interval)
  (declare (ignorable this _timer _interval))
  (let ()
    (block jreturn
        (jm_putIfAbsent_2 (JR.lexicalField this 'f_timerStarts) _timer (JR.lexicalField this 'f_sceneMillis))
        (if (< (jm_timerSeconds_1 this _timer) _interval)
            (progn
            (return-from jreturn nil)))
        (jm_resetTimer_1 this _timer)
        (return-from jreturn t))))

    
(unless (fboundp 'jm_timerSeconds_1) (defgeneric jm_timerSeconds_1 (this p1)))
(defmethod jm_timerSeconds_1 ((this GDInstructionState) _timer)
  (declare (ignorable this _timer))
  (let ()
    (block jreturn
        (return-from jreturn (* (JR.i32 (- (jm_getOrDefault_2 (JR.lexicalField this 'f_pausedTimers) _timer (JR.lexicalField this 'f_sceneMillis)) (jm_getOrDefault_2 (JR.lexicalField this 'f_timerStarts) _timer 0))) 0.001d0)))))

    
(unless (fboundp 'jm_recordFrame_1) (defgeneric jm_recordFrame_1 (this p1)))
(defmethod jm_recordFrame_1 ((this GDInstructionState) _now)
  (declare (ignorable this _now))
  (let (_duration)
  (declare (ignorable _duration))
    (block jreturn
        (if (and (not (jm_isEmpty_0 (JR.lexicalField this 'f_frameTimes))) (< _now (jm_getLast_0 (JR.lexicalField this 'f_frameTimes))))
            (progn
            (jm_clear_0 (JR.lexicalField this 'f_frameTimes))))
        (setf _duration (if (jm_isEmpty_0 (JR.lexicalField this 'f_frameTimes)) 0 (JR.i64 (- _now (jm_getFirst_0 (JR.lexicalField this 'f_frameTimes))))))
        (if (> _duration 0)
            (progn
            (setf (JR.lexicalField this 'f_framesPerSecond) (/ (* (coerce (jm_size_0 (JR.lexicalField this 'f_frameTimes)) 'double-float) 1000.0d0) (coerce _duration 'double-float)))))
        (block jbreak (loop while (and (not (jm_isEmpty_0 (JR.lexicalField this 'f_frameTimes))) (< (jm_getFirst_0 (JR.lexicalField this 'f_frameTimes)) (JR.i64 (- _now 1000)))) do
                (block jcontinue
            (jm_removeFirst_0 (JR.lexicalField this 'f_frameTimes)))))
        (jm_addLast_1 (JR.lexicalField this 'f_frameTimes) _now))))

    
(unless (fboundp 'jm_frameRate_0) (defgeneric jm_frameRate_0 (this)))
(defmethod jm_frameRate_0 ((this GDInstructionState))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (JR.lexicalField this 'f_framesPerSecond)))))

    
(unless (fboundp 'jm_showFrameRate_3) (defgeneric jm_showFrameRate_3 (this p1 p2 p3)))
(defmethod jm_showFrameRate_3 ((this GDInstructionState) _labels _prefix _decimals)
  (declare (ignorable this _labels _prefix _decimals))
  (let (_factor _rounded _value _text _label _i)
  (declare (ignorable _factor _rounded _value _text _label _i))
    (block jreturn
        (setf _factor (JR.pow 10 (max 0 _decimals)))
        (setf _rounded (/ (JR.round (* (JR.lexicalField this 'f_framesPerSecond) _factor)) _factor))
        (setf _value (if (<= _decimals 0) (JR.str (JR.d2l _rounded)) (JR.float _rounded)))
        (if (and (> _decimals 0) (>= (JR.indexOf _value (char-code #\.)) 0))
            (progn
            (block jbreak (loop while (< (JR.i32 (- (JR.i32 (- (length _value) (JR.indexOf _value (char-code #\.)))) 1)) _decimals) do
                    (block jcontinue
                (setf _value (JR.concat _value (JR.str "0"))))))))
        (setf _text (JR.concat _prefix _value))
        (progn
            (setf _i 0)
            (block jbreak (loop while (< _i (jm_size_0 _labels)) do
                (block jcontinue
            (setf _label (jm_get_1 _labels _i))
            (if (not (equal _text (jm_Text_0 _label)))
                (progn
                (jm_setText_1 _label _text))))
                (setf _i (JR.i32 (+ _i 1)))))))))

    
(unless (fboundp 'jm_frameIndex_0) (defgeneric jm_frameIndex_0 (this)))
(defmethod jm_frameIndex_0 ((this GDInstructionState))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (JR.lexicalField this 'f_frameIndex)))))

    
(unless (fboundp 'jm_beginFrame_1) (defgeneric jm_beginFrame_1 (this p1)))
(defmethod jm_beginFrame_1 ((this GDInstructionState) _elapsed)
  (declare (ignorable this _elapsed))
  (let ()
    (block jreturn
        (return-from jreturn (jm_beginFrame_2 this _elapsed 0)))))

    
(unless (fboundp 'jm_beginFrame_2) (defgeneric jm_beginFrame_2 (this p1 p2)))
(defmethod jm_beginFrame_2 ((this GDInstructionState) _elapsed _minimumFPS)
  (declare (ignorable this _elapsed _minimumFPS))
  (let (_control _bounded _scaled _delta)
  (declare (ignorable _control _bounded _scaled _delta))
    (block jreturn
        (setf (JR.lexicalField this 'f_frameIndex) (JR.i64 (+ (JR.lexicalField this 'f_frameIndex) 1)))
        (setf (JR.lexicalField this 'f_dialogueDelta) (/ (max 0 (min _elapsed 100)) 1000.0d0))
        (let* ((jitems (JR.lexicalField this 'f_viewControls)) (jcursor (unless (vectorp jitems) (jm_iterator_0 jitems))) (joffset 0))
        (block jbreak (loop while (if jcursor (jm_hasNext_0 jcursor) (< joffset (length jitems))) do (let ((_control (if jcursor (jm_next_0 jcursor) (prog1 (aref jitems joffset) (incf joffset)))))
                (block jcontinue
            (jm_beginFrame_0 (slot-value _control 'f_viewControl)))))))
        (setf (JR.lexicalField this 'f_sampled) nil)
        (jm_clear_0 (JR.lexicalField this 'f_layerDeltas))
        (setf _bounded (if (> _minimumFPS 0) (min _elapsed (/ 1000.0d0 (coerce _minimumFPS 'double-float))) _elapsed))
        (setf _scaled (+ (* _bounded (JR.lexicalField this 'f_timeScale)) (JR.lexicalField this 'f_sceneRemainder)))
        (setf _delta (JR.d2l _scaled))
        (setf (JR.lexicalField this 'f_sceneRemainder) (- _scaled (coerce _delta 'double-float)))
        (setf (JR.lexicalField this 'f_sceneMillis) (JR.i64 (+ (JR.lexicalField this 'f_sceneMillis) _delta)))
        (jm_advance_1 (JR.lexicalField this 'f_vibration) _elapsed)
        (jm_update_2 (GDInstructionState.jstatic_orientationSource) this (JR.lexicalField this 'f_orientationListening))
        (jm_keyboardOrientation_1 this _elapsed)
        (return-from jreturn _delta))))

    
(unless (fboundp 'jm_layerDelta_2) (defgeneric jm_layerDelta_2 (this p1 p2)))
(defmethod jm_layerDelta_2 ((this GDInstructionState) _layer _elapsed)
  (declare (ignorable this _layer _elapsed))
  (let (_scaled _delta)
  (declare (ignorable _scaled _delta))
    (block jreturn
        (if (not (jm_containsKey_1 (JR.lexicalField this 'f_layerTimeScale) _layer))
            (progn
            (return-from jreturn _elapsed)))
        (if (not (jm_containsKey_1 (JR.lexicalField this 'f_layerDeltas) _layer))
            (progn
            (setf _scaled (JR.i32 (+ (JR.i64 (* _elapsed (jm_get_1 (JR.lexicalField this 'f_layerTimeScale) _layer))) (jm_getOrDefault_2 (JR.lexicalField this 'f_layerRemainders) _layer 0.0d0))))
            (setf _delta (JR.d2l _scaled))
            (jm_put_2 (JR.lexicalField this 'f_layerRemainders) _layer (- _scaled (coerce _delta 'double-float)))
            (jm_put_2 (JR.lexicalField this 'f_layerDeltas) _layer _delta)))
        (return-from jreturn (jm_get_1 (JR.lexicalField this 'f_layerDeltas) _layer)))))

    
(unless (fboundp 'jm_open_0) (defgeneric jm_open_0 (this)))
(defmethod jm_open_0 ((this GDInstructionState))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (jm_watchButtons_0 (GDPointer.jm_getInstance_0))
        (setf (JR.lexicalField this 'f_sceneStarted) (not (JR.lexicalField this 'f_opened)))
        (setf (JR.lexicalField this 'f_resumed) (JR.lexicalField this 'f_opened))
        (setf (JR.lexicalField this 'f_opened) t))))

    
(unless (fboundp 'jm_flash_4) (defgeneric jm_flash_4 (this p1 p2 p3 p4)))
(defmethod jm_flash_4 ((this GDInstructionState) _layer _behavior _kind _period)
  (declare (ignorable this _layer _behavior _kind _period))
  (let (_group)
  (declare (ignorable _group))
    (block jreturn
        (if (not (jm_containsKey_1 (JR.lexicalField this 'f_flashes) _layer))
            (progn
            (jm_put_2 (JR.lexicalField this 'f_flashes) _layer (HashMap.jnew_0))))
        (setf _group (jm_get_1 (JR.lexicalField this 'f_flashes) _layer))
        (if (not (jm_containsKey_1 _group _behavior))
            (progn
            (jm_put_2 _group _behavior (GDFlash.jnew_2 _kind _period))))
        (return-from jreturn (jm_get_1 _group _behavior)))))

    
(unless (fboundp 'jm_updateFlash_5) (defgeneric jm_updateFlash_5 (this p1 p2 p3 p4 p5)))
(defmethod jm_updateFlash_5 ((this GDInstructionState) _layer _behavior _kind _period _delta)
  (declare (ignorable this _layer _behavior _kind _period _delta))
  (let ()
    (block jreturn
        (jm_step_3 (jm_flash_4 this _layer _behavior _kind _period) _layer this _delta))))

    
(unless (fboundp 'jm_childKeys_2) (defgeneric jm_childKeys_2 (this p1 p2)))
(defmethod jm_childKeys_2 ((this GDInstructionState) _scene _path)
  (declare (ignorable this _scene _path))
  (let ()
    (block jreturn
        (return-from jreturn (jm_childKeys_2 (JR.lexicalField this 'f_variables) _scene _path)))))

    
(unless (fboundp 'jm_bindNestedChild_5) (defgeneric jm_bindNestedChild_5 (this p1 p2 p3 p4 p5)))
(defmethod jm_bindNestedChild_5 ((this GDInstructionState) _scene _path _key _keyVariable _valueVariable)
  (declare (ignorable this _scene _path _key _keyVariable _valueVariable))
  (let ()
    (block jreturn
        (return-from jreturn (jm_bindChild_5 this _scene (jm_get_2 (JR.lexicalField this 'f_variables) _scene _path) _key _keyVariable _valueVariable)))))

    
(unless (fboundp 'jm_structureKeys_2) (defgeneric jm_structureKeys_2 (this p1 p2)))
(defmethod jm_structureKeys_2 ((this GDInstructionState) _structure _declared)
  (declare (ignorable this _structure _declared))
  (let ()
    (block jreturn
        (return-from jreturn (jm_structureKeys_2 (JR.lexicalField this 'f_variables) _structure _declared)))))

    
(unless (fboundp 'jm_childCount_2) (defgeneric jm_childCount_2 (this p1 p2)))
(defmethod jm_childCount_2 ((this GDInstructionState) _scene _name)
  (declare (ignorable this _scene _name))
  (let ()
    (block jreturn
        (return-from jreturn (jm_count_2 (JR.lexicalField this 'f_variables) _scene _name)))))

    
(unless (fboundp 'jm_bindArrayChild_5) (defgeneric jm_bindArrayChild_5 (this p1 p2 p3 p4 p5)))
(defmethod jm_bindArrayChild_5 ((this GDInstructionState) _scene _name _index _keyVariable _valueVariable)
  (declare (ignorable this _scene _name _index _keyVariable _valueVariable))
  (let (_children _key)
  (declare (ignorable _children _key))
    (block jreturn
        (setf _children (jm_get_2 (JR.lexicalField this 'f_variables) _scene _name))
        (setf _key (JR.str _index))
        (if (not (jm_has_2 (JR.lexicalField this 'f_variables) _children _key))
            (progn
            (return-from jreturn nil)))
        (if (not (= (length _keyVariable) 0))
            (progn
            (jm_set_3 (JR.lexicalField this 'f_variables) _scene _keyVariable _index)))
        (if (not (= (length _valueVariable) 0))
            (progn
            (jm_set_3 (JR.lexicalField this 'f_variables) _scene _valueVariable (jm_get_2 (JR.lexicalField this 'f_variables) _children _key))))
        (return-from jreturn t))))

    
(unless (fboundp 'jm_bindChild_5) (defgeneric jm_bindChild_5 (this p1 p2 p3 p4 p5)))
(defmethod jm_bindChild_5 ((this GDInstructionState) _scene _structure _key _keyVariable _valueVariable)
  (declare (ignorable this _scene _structure _key _keyVariable _valueVariable))
  (let ()
    (block jreturn
        (if (not (jm_has_2 (JR.lexicalField this 'f_variables) _structure _key))
            (progn
            (return-from jreturn nil)))
        (jm_set_3 (JR.lexicalField this 'f_variables) _scene _keyVariable _key)
        (jm_set_3 (JR.lexicalField this 'f_variables) _scene _valueVariable (jm_get_2 (JR.lexicalField this 'f_variables) _structure _key))
        (return-from jreturn t))))

    
(unless (fboundp 'jm_hasPhysics_0) (defgeneric jm_hasPhysics_0 (this)))
(defmethod jm_hasPhysics_0 ((this GDInstructionState))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (not (jm_isEmpty_0 (JR.lexicalField this 'f_worlds)))))))

    
(unless (fboundp 'jm_jointConnector_1) (defgeneric jm_jointConnector_1 (this p1)))
(defmethod jm_jointConnector_1 ((this GDInstructionState) _marker)
  (declare (ignorable this _marker))
  (let ()
    (block jreturn
        (if (not (jm_containsKey_1 (JR.lexicalField this 'f_jointConnectors) _marker))
            (progn
            (jm_put_2 (JR.lexicalField this 'f_jointConnectors) _marker (GDJointConnector.jnew_0))))
        (return-from jreturn (jm_get_1 (JR.lexicalField this 'f_jointConnectors) _marker)))))

    
(unless (fboundp 'jm_placeExternalLayout_5) (defgeneric jm_placeExternalLayout_5 (this p1 p2 p3 p4 p5)))
(defmethod jm_placeExternalLayout_5 ((this GDInstructionState) _scene _game _layout _x _y)
  (declare (ignorable this _scene _game _layout _x _y))
  (let (_priorX _priorY)
  (declare (ignorable _priorX _priorY))
    (block jreturn
        (setf _priorX (JR.lexicalField this 'f_externalX))
        (setf _priorY (JR.lexicalField this 'f_externalY))
        (unwind-protect (progn
            (setf (JR.lexicalField this 'f_externalX) (JR.i32 (JR.round (jm_readDecimal_3 this _scene _game _x))))
            (setf (JR.lexicalField this 'f_externalY) (JR.i32 (JR.round (jm_readDecimal_3 this _scene _game _y))))
            (jm_process_0 _layout))
            (progn
            (setf (JR.lexicalField this 'f_externalX) _priorX)
            (setf (JR.lexicalField this 'f_externalY) _priorY))))))

    
(unless (fboundp 'jm_offsetExternalObject_1) (defgeneric jm_offsetExternalObject_1 (this p1)))
(defmethod jm_offsetExternalObject_1 ((this GDInstructionState) _anyType)
  (declare (ignorable this _anyType))
  (let ()
    (block jreturn
        (jm_setX_1 _anyType (JR.i32 (+ (jm_X_0 _anyType) (JR.lexicalField this 'f_externalX))))
        (jm_setY_1 _anyType (JR.i32 (+ (jm_Y_0 _anyType) (JR.lexicalField this 'f_externalY)))))))

    
(unless (fboundp 'jm_physics_0) (defgeneric jm_physics_0 (this)))
(defmethod jm_physics_0 ((this GDInstructionState))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (if (jm_isEmpty_0 (JR.lexicalField this 'f_worlds))
            (progn
            (jm_add_1 (JR.lexicalField this 'f_worlds) (GDPhysicsWorld.jnew_0))))
        (return-from jreturn (jm_get_1 (JR.lexicalField this 'f_worlds) 0)))))

    
(unless (fboundp 'jm_physicsCoordinate_3) (defgeneric jm_physicsCoordinate_3 (this p1 p2 p3)))
(defmethod jm_physicsCoordinate_3 ((this GDInstructionState) _layer _point _horizontal)
  (declare (ignorable this _layer _point _horizontal))
  (let (_pixel _origin _util _center)
  (declare (ignorable _pixel _origin _util _center))
    (block jreturn
        (setf _pixel (if _horizontal (jm_getX_0 _point) (jm_getY_0 _point)))
        (setf _origin (if _horizontal (slot-value _layer 'f_viewOriginX) (slot-value _layer 'f_viewOriginY)))
        (if (= (slot-value _layer 'f_viewZoom) 1.0d0)
            (progn
            (return-from jreturn (coerce (JR.i32 (+ _origin _pixel)) 'double-float))))
        (setf _util (GDUtil.jm_getInstance_0))
        (setf _center (* (coerce (if _horizontal (jm_SceneWindowWidth_0 _util) (jm_SceneWindowHeight_0 _util)) 'double-float) 0.5d0))
        (return-from jreturn (+ (+ (coerce _origin 'double-float) _center) (/ (- (coerce _pixel 'double-float) _center) (slot-value _layer 'f_viewZoom)))))))

    
(unless (fboundp 'jm_physicsPress_1) (defgeneric jm_physicsPress_1 (this p1)))
(defmethod jm_physicsPress_1 ((this GDInstructionState) _layer)
  (declare (ignorable this _layer))
  (let (_start _x _y _id)
  (declare (ignorable _start _x _y _id))
    (block jreturn
        (let* ((jitems (JR.lexicalField this 'f_touchStarts)) (jcursor (unless (vectorp jitems) (jm_iterator_0 jitems))) (joffset 0))
        (block jbreak (loop while (if jcursor (jm_hasNext_0 jcursor) (< joffset (length jitems))) do (let ((_id (if jcursor (jm_next_0 jcursor) (prog1 (aref jitems joffset) (incf joffset)))))
                (block jcontinue
            (if (not (jm_containsKey_1 (JR.lexicalField this 'f_touchPoints) _id))
                (progn
                (return-from jcontinue)))
            (setf _start (jm_get_1 (JR.lexicalField this 'f_pressedPoints) _id))
            (setf _x (JR.i32 (JR.round (jm_physicsCoordinate_3 this _layer _start t))))
            (setf _y (JR.i32 (JR.round (jm_physicsCoordinate_3 this _layer _start nil))))
            (if (jm_inside_3 this _layer _x _y)
                (progn
                (return-from jreturn _id))))))))
        (return-from jreturn (GDInstructionState.jstatic_NO_PHYSICS_POINTER)))))

    
(unless (fboundp 'jm_physicsHeld_1) (defgeneric jm_physicsHeld_1 (this p1)))
(defmethod jm_physicsHeld_1 ((this GDInstructionState) _id)
  (declare (ignorable this _id))
  (let ()
    (block jreturn
        (return-from jreturn (jm_containsKey_1 (JR.lexicalField this 'f_touchPoints) _id)))))

    
(unless (fboundp 'jm_physicsPointer_4) (defgeneric jm_physicsPointer_4 (this p1 p2 p3 p4)))
(defmethod jm_physicsPointer_4 ((this GDInstructionState) _layer _id _start _horizontal)
  (declare (ignorable this _layer _id _start _horizontal))
  (let ()
    (block jreturn
        (return-from jreturn (jm_physicsCoordinate_3 this _layer (if _start (jm_get_1 (JR.lexicalField this 'f_pressedPoints) _id) (jm_get_1 (JR.lexicalField this 'f_touchPoints) _id)) _horizontal)))))

    
(unless (fboundp 'jm_pointerReleased_1) (defgeneric jm_pointerReleased_1 (this p1)))
(defmethod jm_pointerReleased_1 ((this GDInstructionState) _button)
  (declare (ignorable this _button))
  (let (_code)
  (declare (ignorable _code))
    (block jreturn
        (setf _code (if (JR.equalsIgnoreCase "Right" _button) 3 (if (JR.equalsIgnoreCase "Middle" _button) 2 1)))
        (return-from jreturn (and (jm_hasTouchEnded_0 this) (= (JR.lexicalField this 'f_pressedButton) _code))))))

    
(defun GDInstructionState.jm_followAxis_4 (_current _desired _rate _elapsed)
  (declare (ignorable _current _desired _rate _elapsed))
  (let (_speed)
  (declare (ignorable _speed))
    (block jreturn
        (setf _speed (max 0 (min 1 _rate)))
        (return-from jreturn (+ _desired (* (- _current _desired) (JR.pow (- 1.0d0 _speed) (* (coerce _elapsed 'double-float) 0.001d0))))))))

    
(unless (fboundp 'jm_worldImage_1) (defgeneric jm_worldImage_1 (this p1)))
(defmethod jm_worldImage_1 ((this GDInstructionState) _resource)
  (declare (ignorable this _resource))
  (let ()
    (block jreturn
        (if (not (jm_containsKey_1 (JR.lexicalField this 'f_worldImages) _resource))
            (progn
            (jm_put_2 (JR.lexicalField this 'f_worldImages) _resource (vector (GDWorldImage.jnew_1 _resource)))))
        (return-from jreturn (jm_get_1 (JR.lexicalField this 'f_worldImages) _resource)))))

    
(unless (fboundp 'jm_spriteEffect_6) (defgeneric jm_spriteEffect_6 (this p1 p2 p3 p4 p5 p6)))
(defmethod jm_spriteEffect_6 ((this GDInstructionState) _layer _resource _name _type _size _color)
  (declare (ignorable this _layer _resource _name _type _size _color))
  (let (_base _key)
  (declare (ignorable _base _key))
    (block jreturn
        (setf _base (jm_worldImage_1 this _resource))
        (if (not (Boolean.jm_parseBoolean_1 (jm_getOrDefault_2 (jm_effects_1 this _layer) _name "false")))
            (progn
            (setf (slot-value _layer 'f_worldImage) _base)
            (return-from jreturn)))
        (setf _key (JR.concat (JR.concat (JR.concat (JR.concat (JR.concat (JR.concat _resource "/") _type) "/") (JR.float _size)) "/") _color))
        (if (not (jm_containsKey_1 (JR.lexicalField this 'f_worldImages) _key))
            (progn
            (jm_put_2 (JR.lexicalField this 'f_worldImages) _key (vector (jm_filter_3 (aref _base 0) _type (JR.i32 (JR.round _size)) (GDInstruction.jm_tintColor_1 _color))))))
        (setf (slot-value _layer 'f_worldImage) (jm_get_1 (JR.lexicalField this 'f_worldImages) _key)))))

    
(unless (fboundp 'jm_limitFollow_7) (defgeneric jm_limitFollow_7 (this p1 p2 p3 p4 p5 p6 p7)))
(defmethod jm_limitFollow_7 ((this GDInstructionState) _layer _left _top _right _bottom _width _height)
  (declare (ignorable this _layer _left _top _right _bottom _width _height))
  (let (_limits)
  (declare (ignorable _limits))
    (block jreturn
        (if (not (jm_containsKey_1 (JR.lexicalField this 'f_followLimits) _layer))
            (progn
            (jm_put_2 (JR.lexicalField this 'f_followLimits) _layer (JR.tagArray "I" (JR.newArray 0 7)))))
        (setf _limits (jm_get_1 (JR.lexicalField this 'f_followLimits) _layer))
        (setf (aref _limits 0) _left)
        (setf (aref _limits 1) _top)
        (setf (aref _limits 2) _right)
        (setf (aref _limits 3) _bottom)
        (setf (aref _limits 4) _width)
        (setf (aref _limits 5) _height)
        (setf (aref _limits 6) (JR.i32 (JR.lexicalField this 'f_frameIndex))))))

    
(unless (fboundp 'jm_projectedOrigin_2) (defgeneric jm_projectedOrigin_2 (this p1 p2)))
(defmethod jm_projectedOrigin_2 ((this GDInstructionState) _layer _horizontal)
  (declare (ignorable this _layer _horizontal))
  (let ()
    (block jreturn
        (if (not (jm_containsKey_1 (JR.lexicalField this 'f_followedViews) _layer))
            (progn
            (return-from jreturn 0)))
        (return-from jreturn (if _horizontal (jm_cameraLeft_1 this _layer) (jm_cameraTop_1 this _layer))))))

    
(unless (fboundp 'jm_follow_12) (defgeneric jm_follow_12 (this p1 p2 p3 p4 p5 p6 p7 p8 p9 p10 p11 p12)))
(defmethod jm_follow_12 ((this GDInstructionState) _layers _halfWidth _halfHeight _elapsed _horizontal _vertical _offsetX _offsetY _left _right _up _down)
  (declare (ignorable this _layers _halfWidth _halfHeight _elapsed _horizontal _vertical _offsetX _offsetY _left _right _up _down))
  (let (_target _name _x _y _view _limits)
  (declare (ignorable _target _name _x _y _view _limits))
    (block jreturn
        (if (= (jm_size_0 _layers) 0)
            (progn
            (return-from jreturn)))
        (setf _target (jm_get_1 _layers 0))
        (setf _name (slot-value (slot-value _target 'f_gdObject) 'f_gdLayerName))
        (setf _x (if _horizontal (- (+ (coerce (jm_CenterX_0 (slot-value _target 'f_gdObject)) 'double-float) _offsetX) (coerce _halfWidth 'double-float)) 0))
        (setf _y (if _vertical (- (+ (coerce (jm_CenterY_0 (slot-value _target 'f_gdObject)) 'double-float) _offsetY) (coerce _halfHeight 'double-float)) 0))
        (if (not (jm_containsKey_1 (JR.lexicalField this 'f_followedViews) _name))
            (progn
            (jm_put_2 (JR.lexicalField this 'f_followedViews) _name (vector _x _y))))
        (setf _view (jm_get_1 (JR.lexicalField this 'f_followedViews) _name))
        (setf (aref _view 0) (GDInstructionState.jm_followAxis_4 (aref _view 0) _x (if (> (aref _view 0) _x) _left _right) _elapsed))
        (setf (aref _view 1) (GDInstructionState.jm_followAxis_4 (aref _view 1) _y (if (> (aref _view 1) _y) _up _down) _elapsed))
        (if (and (jm_containsKey_1 (JR.lexicalField this 'f_followLimits) _name) (eq (aref (jm_get_1 (JR.lexicalField this 'f_followLimits) _name) 6) (JR.i32 (JR.lexicalField this 'f_frameIndex))))
            (progn
            (setf _limits (jm_get_1 (JR.lexicalField this 'f_followLimits) _name))
            (setf (aref _view 0) (coerce (GDInstruction.jm_clamp_4 (JR.i32 (JR.round (aref _view 0))) (aref _limits 0) (aref _limits 2) (aref _limits 4)) 'double-float))
            (setf (aref _view 1) (coerce (GDInstruction.jm_clamp_4 (JR.i32 (JR.round (aref _view 1))) (aref _limits 1) (aref _limits 3) (aref _limits 5)) 'double-float))))
        (jm_projectView_3 this _name (JR.i32 (JR.round (aref _view 0))) (JR.i32 (JR.round (aref _view 1)))))))

    
(unless (fboundp 'jm_easeView_5) (defgeneric jm_easeView_5 (this p1 p2 p3 p4 p5)))
(defmethod jm_easeView_5 ((this GDInstructionState) _name _left _top _targetZoom _ratio)
  (declare (ignorable this _name _left _top _targetZoom _ratio))
  (let (_view _zoom)
  (declare (ignorable _view _zoom))
    (block jreturn
        (setf (JR.lexicalField this 'f_groupCamera) t)
        (if (not (jm_containsKey_1 (JR.lexicalField this 'f_followedViews) _name))
            (progn
            (jm_put_2 (JR.lexicalField this 'f_followedViews) _name (vector (coerce (jm_cameraLeft_1 this _name) 'double-float) (coerce (jm_cameraTop_1 this _name) 'double-float)))))
        (setf _view (jm_get_1 (JR.lexicalField this 'f_followedViews) _name))
        (setf (aref _view 0) (+ (aref _view 0) (* (- _left (aref _view 0)) _ratio)))
        (setf (aref _view 1) (+ (aref _view 1) (* (- _top (aref _view 1)) _ratio)))
        (jm_projectView_3 this _name (JR.i32 (JR.round (aref _view 0))) (JR.i32 (JR.round (aref _view 1))))
        (setf _zoom (jm_cameraZoom_1 this _name))
        (jm_setCameraZoom_2 this _name (+ _zoom (* (- _targetZoom _zoom) _ratio))))))

    
(unless (fboundp 'jm_centerWorldView_3) (defgeneric jm_centerWorldView_3 (this p1 p2 p3)))
(defmethod jm_centerWorldView_3 ((this GDInstructionState) _name _x _y)
  (declare (ignorable this _name _x _y))
  (let (_view)
  (declare (ignorable _view))
    (block jreturn
        (if (not (jm_containsKey_1 (JR.lexicalField this 'f_followedViews) _name))
            (progn
            (jm_put_2 (JR.lexicalField this 'f_followedViews) _name (JR.tagArray "D" (JR.newArray 0.0d0 2)))))
        (setf _view (jm_get_1 (JR.lexicalField this 'f_followedViews) _name))
        (setf (aref _view 0) (coerce _x 'double-float))
        (setf (aref _view 1) (coerce _y 'double-float))
        (jm_projectView_3 this _name _x _y))))

    
(unless (fboundp 'jm_projectView_3) (defgeneric jm_projectView_3 (this p1 p2 p3)))
(defmethod jm_projectView_3 ((this GDInstructionState) _name _originX _originY)
  (declare (ignorable this _name _originX _originY))
  (let (_item _index)
  (declare (ignorable _item _index))
    (block jreturn
        (jm_put_2 (JR.lexicalField this 'f_cameraX) _name _originX)
        (jm_put_2 (JR.lexicalField this 'f_cameraY) _name _originY)
        (progn
            (setf _index 0)
            (block jbreak (loop while (< _index (jm_getSize_0 (JR.lexicalField this 'f_layerManager))) do
                (block jcontinue
            (if (typep (jm_getLayerAt_1 (JR.lexicalField this 'f_layerManager) _index) 'GDGameLayer)
                (progn
                (setf _item (jm_getLayerAt_1 (JR.lexicalField this 'f_layerManager) _index))
                (if (equal _name (slot-value (slot-value _item 'f_gdObject) 'f_gdLayerName))
                    (progn
                    (setf (slot-value _item 'f_viewOriginX) _originX)
                    (setf (slot-value _item 'f_viewOriginY) _originY)
                    (if (jm_contains_1 (JR.lexicalField this 'f_dungeonLayers) _name)
                        (progn
                        (setf (slot-value _item 'f_viewZoom) (jm_cameraZoom_1 this _name)))))))))
                (setf _index (JR.i32 (+ _index 1)))))))))

    
(unless (fboundp 'jm_reset_0) (defgeneric jm_reset_0 (this)))
(defmethod jm_reset_0 ((this GDInstructionState))
  (declare (ignorable this))
  (let (_layer)
  (declare (ignorable _layer))
    (block jreturn
        (setf (JR.lexicalField this 'f_frameIndex) (JR.i64 (+ (JR.lexicalField this 'f_frameIndex) 1)))
        (jm_clear_0 (JR.lexicalField this 'f_touchSticks))
        (setf (JR.lexicalField this 'f_initialDepthChecked) nil)
        (setf (JR.lexicalField this 'f_initialDepthPending) nil)
        (setf (JR.lexicalField this 'f_selectorStart) (JR.i64 (JR.i32 (- 1))))
        (jm_reset_0 (JR.lexicalField this 'f_quests))
        (jm_clear_0 (JR.lexicalField this 'f_orbits))
        (jm_clear_0 (JR.lexicalField this 'f_sceneFractions))
        (jm_clear_0 (JR.lexicalField this 'f_attachments))
        (jm_clear_0 (JR.lexicalField this 'f_oscillations))
        (setf (slot-value (JR.lexicalField this 'f_objectSwipe) 'f_enabled) nil)
        (setf (slot-value (JR.lexicalField this 'f_objectSwipe) 'f_active) nil)
        (setf (slot-value (JR.lexicalField this 'f_objectSwipe) 'f_endFrame) (JR.i32 (- 1)))
        (jm_clear_0 (JR.lexicalField this 'f_attracted))
        (setf (slot-value (JR.lexicalField this 'f_swipe) 'f_enabled) nil)
        (setf (slot-value (JR.lexicalField this 'f_swipe) 'f_active) nil)
        (setf (slot-value (JR.lexicalField this 'f_swipe) 'f_endFrame) (JR.i32 (- 1)))
        (setf (slot-value (JR.lexicalField this 'f_swipe) 'f_start) 0)
        (setf (slot-value (JR.lexicalField this 'f_swipe) 'f_end) 0)
        (setf (slot-value (JR.lexicalField this 'f_swipe) 'f_lastX) 0)
        (setf (slot-value (JR.lexicalField this 'f_swipe) 'f_x) (slot-value (JR.lexicalField this 'f_swipe) 'f_lastX))
        (setf (slot-value (JR.lexicalField this 'f_swipe) 'f_lastY) 0)
        (setf (slot-value (JR.lexicalField this 'f_swipe) 'f_y) (slot-value (JR.lexicalField this 'f_swipe) 'f_lastY))
        (setf (slot-value (JR.lexicalField this 'f_swipe) 'f_layer) "")
        (setf (JR.lexicalField this 'f_groupCamera) nil)
        (jm_clear_0 (JR.lexicalField this 'f_followedViews))
        (jm_clear_0 (JR.lexicalField this 'f_followLimits))
        (jm_clear_0 (JR.lexicalField this 'f_worldImages))
        (jm_setSeed_1 (JR.lexicalField this 'f_noise) 0)
        (jm_clear_0 (JR.lexicalField this 'f_noiseFrequencies))
        (jm_clear_0 (JR.lexicalField this 'f_noiseOctaves))
        (jm_clear_0 (JR.lexicalField this 'f_fieldPaths))
        (jm_clear_0 (JR.lexicalField this 'f_strokeLayers))
        (jm_clear_0 (JR.lexicalField this 'f_noisePersistence))
        (jm_clear_0 (JR.lexicalField this 'f_noiseLacunarity))
        (setf (JR.lexicalField this 'f_cameraPitch) 0.0d0)
        (setf (JR.lexicalField this 'f_cameraYaw) 0.0d0)
        (setf (JR.lexicalField this 'f_hasViewRay) nil)
        (jm_clear_0 (JR.lexicalField this 'f_switches))
        (jm_clear_0 (JR.lexicalField this 'f_previousSwitches))
        (setf (JR.lexicalField this 'f_selectedTool) "None")
        (jm_clear_0 (JR.lexicalField this 'f_shadows))
        (jm_reset_0 (JR.lexicalField this 'f_panelControls))
        (jm_clear_0 (JR.lexicalField this 'f_joystickPads))
        (jm_clear_0 (JR.lexicalField this 'f_stickAngles))
        (jm_reset_0 (JR.lexicalField this 'f_eventForces))
        (jm_clear_0 (JR.lexicalField this 'f_sliderValues))
        (jm_clear_0 (JR.lexicalField this 'f_sliderMaximum))
        (jm_clear_0 (JR.lexicalField this 'f_controlPointers))
        (jm_clear_0 (JR.lexicalField this 'f_viewControls))
        (setf (JR.lexicalField this 'f_sampled) nil)
        (jm_clear_0 (JR.lexicalField this 'f_disabledBehaviors))
        (jm_reset_0 (JR.lexicalField this 'f_lights))
        (jm_reset_0 (JR.lexicalField this 'f_topDown))
        (jm_reset_0 (JR.lexicalField this 'f_roomCamera))
        (jm_reset_0 (JR.lexicalField this 'f_unitSelection))
        (jm_clear_0 (JR.lexicalField this 'f_sliderNumbers))
        (jm_clear_0 (JR.lexicalField this 'f_paths))
        (jm_clear_0 (JR.lexicalField this 'f_navigation))
        (jm_clear_0 (JR.lexicalField this 'f_spritePoints))
        (jm_clear_0 (JR.lexicalField this 'f_reflections))
        (jm_clear_0 (JR.lexicalField this 'f_releasedGroups))
        (jm_clear_0 (JR.lexicalField this 'f_stacks))
        (jm_clear_0 (JR.lexicalField this 'f_dialogs))
        (jm_clear_0 (JR.lexicalField this 'f_bombCandidates))
        (jm_clear_0 (JR.lexicalField this 'f_flipNames))
        (jm_clear_0 (JR.lexicalField this 'f_flashes))
        (jm_reset_0 (JR.lexicalField this 'f_platforms))
        (jm_reset_0 (JR.lexicalField this 'f_hedgehog))
        (jm_clear_0 (JR.lexicalField this 'f_worlds))
        (setf (JR.lexicalField this 'f_generation) (JR.i32 (+ (JR.lexicalField this 'f_generation) 1)))
        (setf (JR.lexicalField this 'f_opened) nil)
        (setf (JR.lexicalField this 'f_resumed) nil)
        (setf (JR.lexicalField this 'f_touchStarted) nil)
        (jm_clear_0 (JR.lexicalField this 'f_touchStarts))
        (jm_clear_0 (JR.lexicalField this 'f_touchEnds))
        (jm_clear_0 (JR.lexicalField this 'f_dropped))
        (jm_clear_0 (JR.lexicalField this 'f_eventNumbers))
        (jm_clear_0 (JR.lexicalField this 'f_clickStarts))
        (jm_clear_0 (JR.lexicalField this 'f_clickEnds))
        (setf (JR.lexicalField this 'f_clickedObject) "")
        (setf (JR.lexicalField this 'f_timeScale) 1.0d0)
        (jm_clear_0 (JR.lexicalField this 'f_drags))
        (jm_clear_0 (JR.lexicalField this 'f_dragOrigins))
        (jm_clear_0 (JR.lexicalField this 'f_dragReturns))
        (jm_clear_0 (JR.lexicalField this 'f_cancelledDrags))
        (jm_clear_0 (JR.lexicalField this 'f_touchPoints))
        (jm_reset_0 (JR.lexicalField this 'f_relativePointer))
        (jm_clear_0 (JR.lexicalField this 'f_down))
        (jm_clear_0 (JR.lexicalField this 'f_heldEvents))
        (jm_clear_0 (JR.lexicalField this 'f_pressed))
        (jm_clear_0 (JR.lexicalField this 'f_released))
        (jm_clear_0 (JR.lexicalField this 'f_releasedControllers))
        (jm_clear_0 (JR.lexicalField this 'f_controllerPresses))
        (jm_clear_0 (JR.lexicalField this 'f_controllerReleases))
        (jm_clear_0 (JR.lexicalField this 'f_heldButtons))
        (jm_clear_0 (JR.lexicalField this 'f_controllerDown))
        (setf (JR.lexicalField this 'f_sceneStarted) nil)
        (let* ((jitems (jm_keySet_0 (JR.lexicalField this 'f_originalColors))) (jcursor (unless (vectorp jitems) (jm_iterator_0 jitems))) (joffset 0))
        (block jbreak (loop while (if jcursor (jm_hasNext_0 jcursor) (< joffset (length jitems))) do (let ((_layer (if jcursor (jm_next_0 jcursor) (prog1 (aref jitems joffset) (incf joffset)))))
                (block jcontinue
            (setf (slot-value (slot-value _layer 'f_gdObject) 'f_basicColor) (jm_get_1 (JR.lexicalField this 'f_originalColors) _layer))
            (jm_setBasicColor_1 _layer (slot-value (slot-value _layer 'f_gdObject) 'f_basicColor)))))))
        (jm_clear_0 (JR.lexicalField this 'f_originalColors))
        (jm_clear_0 (JR.lexicalField this 'f_effects))
        (jm_clear_0 (JR.lexicalField this 'f_cameraZooms))
        (jm_clear_0 (JR.lexicalField this 'f_dungeonLayers))
        (jm_clear_0 (JR.lexicalField this 'f_layersVisible))
        (jm_clear_0 (JR.lexicalField this 'f_spawners))
        (jm_clear_0 (JR.lexicalField this 'f_linkMotion))
        (jm_clear_0 (JR.lexicalField this 'f_cameraAngles))
        (jm_clear_0 (JR.lexicalField this 'f_cameraX))
        (jm_clear_0 (JR.lexicalField this 'f_cameraY))
        (jm_clear_0 (JR.lexicalField this 'f_tweens))
        (jm_clear_0 (JR.lexicalField this 'f_layerTimeScale))
        (jm_clear_0 (JR.lexicalField this 'f_layerDeltas))
        (jm_clear_0 (JR.lexicalField this 'f_layerRemainders))
        (setf (JR.lexicalField this 'f_sceneRemainder) 0.0d0)
        (jm_listenForOrientation_1 this nil)
        (jm_clear_0 (JR.lexicalField this 'f_saves))
        (jm_clear_0 (JR.lexicalField this 'f_flock))
        (jm_clear_0 (JR.lexicalField this 'f_titleClicks))
        (jm_stop_0 (JR.lexicalField this 'f_vibration))
        (setf (JR.lexicalField this 'f_sceneMillis) 0)
        (jm_clear_0 (JR.lexicalField this 'f_jointConnectors))
        (setf (JR.lexicalField this 'f_cursorSampleFrame) (JR.i64 (JR.i32 (- 1))))
        (setf (JR.lexicalField this 'f_lastCursorMotion) 0)
        (setf (JR.lexicalField this 'f_cursorX) 0)
        (setf (JR.lexicalField this 'f_cursorY) 0)
        (jm_clear_0 (JR.lexicalField this 'f_frameTimes))
        (setf (JR.lexicalField this 'f_framesPerSecond) 0.0d0)
        (JR.withMonitor (this)
            (jm_clear_0 (JR.lexicalField this 'f_deferred)))
        (jm_clear_0 (JR.lexicalField this 'f_timerStarts))
        (jm_clear_0 (JR.lexicalField this 'f_pausedTimers))
        (jm_clear_0 (JR.lexicalField this 'f_pressedPoints))
        (jm_clear_0 (JR.lexicalField this 'f_objectTimers))
        (jm_clear_0 (JR.lexicalField this 'f_storage))
        (jm_clear_0 (JR.lexicalField this 'f_fades))
        (jm_clear_0 (JR.lexicalField this 'f_responses))
        (jm_reset_0 (JR.lexicalField this 'f_variables)))))

    
(unless (fboundp 'jm_polledLetterMask_0) (defgeneric jm_polledLetterMask_0 (this)))
(defmethod jm_polledLetterMask_0 ((this GDInstructionState))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (JR.lexicalField this 'f_polledLetters)))))

    
(unless (fboundp 'jm_lastPressedKey_0) (defgeneric jm_lastPressedKey_0 (this)))
(defmethod jm_lastPressedKey_0 ((this GDInstructionState))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (setf (JR.lexicalField this 'f_polledLetters) (JR.i32 (- (JR.i32 (ash 1 (logand 26 31))) 1)))
        (if (not (JR.lexicalField this 'f_keySeen))
            (progn
            (return-from jreturn "")))
        (if (= (JR.lexicalField this 'f_lastPressedCode) (Canvas.jstatic_UP))
            (progn
            (return-from jreturn "Up")))
        (if (= (JR.lexicalField this 'f_lastPressedCode) (Canvas.jstatic_DOWN))
            (progn
            (return-from jreturn "Down")))
        (if (= (JR.lexicalField this 'f_lastPressedCode) (Canvas.jstatic_LEFT))
            (progn
            (return-from jreturn "Left")))
        (if (= (JR.lexicalField this 'f_lastPressedCode) (Canvas.jstatic_RIGHT))
            (progn
            (return-from jreturn "Right")))
        (if (= (JR.lexicalField this 'f_lastPressedCode) 32)
            (progn
            (return-from jreturn "Space")))
        (if (not (null (slot-value (ABToGBUtil.jm_getInstance_0) 'f_abCanvas)))
            (progn
            (handler-case (progn
                (return-from jreturn (jm_getKeyName_1 (slot-value (ABToGBUtil.jm_getInstance_0) 'f_abCanvas) (JR.lexicalField this 'f_lastPressedCode)))) (error (jcaught) (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((_unmapped (JR.caught jcaught))) (declare (ignorable _unmapped))
                nil)) (t (error jcaught)))))))
        (return-from jreturn (JR.charString (JR.char16 (JR.lexicalField this 'f_lastPressedCode)))))))

    
(unless (fboundp 'jm_gamepadButtonState_6) (defgeneric jm_gamepadButtonState_6 (this p1 p2 p3 p4 p5 p6)))
(defmethod jm_gamepadButtonState_6 ((this GDInstructionState) _player _controller _layout _button _id _held)
  (declare (ignorable this _player _controller _layout _button _id _held))
  (let ()
    (block jreturn
        (if _held
            (progn
            (jm_gamepadButton_5 this _player _controller _layout _button _id))
            (if (and (jm_containsKey_1 (JR.lexicalField this 'f_controllerDown) _player) (jm_remove_1 (jm_get_1 (JR.lexicalField this 'f_controllerDown) _player) _id))
            (progn
            (jm_add_1 (JR.lexicalField this 'f_releasedControllers) _player)
            (jm_remove_1 (jm_get_1 (JR.lexicalField this 'f_heldButtons) _player) _button)
            (if (not (jm_containsKey_1 (JR.lexicalField this 'f_controllerReleases) _player))
                (progn
                (jm_put_2 (JR.lexicalField this 'f_controllerReleases) _player (HashSet.jnew_0))))
            (jm_add_1 (jm_get_1 (JR.lexicalField this 'f_controllerReleases) _player) _button)))))))

    
(unless (fboundp 'jm_gamepadCount_0) (defgeneric jm_gamepadCount_0 (this)))
(defmethod jm_gamepadCount_0 ((this GDInstructionState))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (jm_size_0 (JR.lexicalField this 'f_controllerNames))))))

    
(unless (fboundp 'jm_buttonHeld_2) (defgeneric jm_buttonHeld_2 (this p1 p2)))
(defmethod jm_buttonHeld_2 ((this GDInstructionState) _player _button)
  (declare (ignorable this _player _button))
  (let ()
    (block jreturn
        (return-from jreturn (and (jm_containsKey_1 (JR.lexicalField this 'f_heldButtons) _player) (if (= (length _button) 0) (not (jm_isEmpty_0 (jm_get_1 (JR.lexicalField this 'f_heldButtons) _player))) (jm_contains_1 (jm_get_1 (JR.lexicalField this 'f_heldButtons) _player) _button)))))))

    
(unless (fboundp 'jm_buttonReleased_2) (defgeneric jm_buttonReleased_2 (this p1 p2)))
(defmethod jm_buttonReleased_2 ((this GDInstructionState) _player _button)
  (declare (ignorable this _player _button))
  (let ()
    (block jreturn
        (return-from jreturn (and (jm_containsKey_1 (JR.lexicalField this 'f_controllerReleases) _player) (jm_contains_1 (jm_get_1 (JR.lexicalField this 'f_controllerReleases) _player) _button))))))

    
(unless (fboundp 'jm_stick_3) (defgeneric jm_stick_3 (this p1 p2 p3)))
(defmethod jm_stick_3 ((this GDInstructionState) _player _name _angle)
  (declare (ignorable this _player _name _angle))
  (let (_x _y)
  (declare (ignorable _x _y))
    (block jreturn
        (setf _x (coerce (jm_axisValue_3 this _player _name "Horizontal") 'double-float))
        (setf _y (coerce (jm_axisValue_3 this _player _name "Vertical") 'double-float))
        (return-from jreturn (if _angle (JR.toDegrees (atan _y _x)) (min 1 (sqrt (+ (* _x _x) (* _y _y)))))))))

    
(unless (fboundp 'jm_anyGamepadButtonReleased_1) (defgeneric jm_anyGamepadButtonReleased_1 (this p1)))
(defmethod jm_anyGamepadButtonReleased_1 ((this GDInstructionState) _player)
  (declare (ignorable this _player))
  (let ()
    (block jreturn
        (return-from jreturn (jm_contains_1 (JR.lexicalField this 'f_releasedControllers) _player)))))

    
(unless (fboundp 'jm_gamepadJustPressed_2) (defgeneric jm_gamepadJustPressed_2 (this p1 p2)))
(defmethod jm_gamepadJustPressed_2 ((this GDInstructionState) _player _button)
  (declare (ignorable this _player _button))
  (let ()
    (block jreturn
        (return-from jreturn (and (jm_containsKey_1 (JR.lexicalField this 'f_controllerPresses) _player) (jm_contains_1 (jm_get_1 (JR.lexicalField this 'f_controllerPresses) _player) _button))))))

    
(unless (fboundp 'jm_gamepadButton_5) (defgeneric jm_gamepadButton_5 (this p1 p2 p3 p4 p5)))
(defmethod jm_gamepadButton_5 ((this GDInstructionState) _player _controller _layout _button _id)
  (declare (ignorable this _player _controller _layout _button _id))
  (let ()
    (block jreturn
        (jm_gamepadButton_4 this _player _controller _layout _button)
        (jm_put_2 (JR.lexicalField this 'f_lastButtonIds) _player _id)
        (if (not (jm_containsKey_1 (JR.lexicalField this 'f_controllerDown) _player))
            (progn
            (jm_put_2 (JR.lexicalField this 'f_controllerDown) _player (HashSet.jnew_0))))
        (if (jm_add_1 (jm_get_1 (JR.lexicalField this 'f_controllerDown) _player) _id)
            (progn
            (if (not (jm_containsKey_1 (JR.lexicalField this 'f_heldButtons) _player))
                (progn
                (jm_put_2 (JR.lexicalField this 'f_heldButtons) _player (HashSet.jnew_0))))
            (jm_add_1 (jm_get_1 (JR.lexicalField this 'f_heldButtons) _player) _button)
            (if (not (jm_containsKey_1 (JR.lexicalField this 'f_controllerPresses) _player))
                (progn
                (jm_put_2 (JR.lexicalField this 'f_controllerPresses) _player (HashSet.jnew_0))))
            (jm_add_1 (jm_get_1 (JR.lexicalField this 'f_controllerPresses) _player) _button))))))

    
(unless (fboundp 'jm_lastButtonId_1) (defgeneric jm_lastButtonId_1 (this p1)))
(defmethod jm_lastButtonId_1 ((this GDInstructionState) _player)
  (declare (ignorable this _player))
  (let ()
    (block jreturn
        (return-from jreturn (jm_getOrDefault_2 (JR.lexicalField this 'f_lastButtonIds) _player (JR.i32 (- 1)))))))

    
(unless (fboundp 'jm_gamepadStick_5) (defgeneric jm_gamepadStick_5 (this p1 p2 p3 p4 p5)))
(defmethod jm_gamepadStick_5 ((this GDInstructionState) _player _controller _right _x _y)
  (declare (ignorable this _player _controller _right _x _y))
  (let (_axes _index)
  (declare (ignorable _axes _index))
    (block jreturn
        (jm_put_2 (JR.lexicalField this 'f_controllerNames) _player _controller)
        (if (not (jm_containsKey_1 (JR.lexicalField this 'f_stickPositions) _player))
            (progn
            (jm_put_2 (JR.lexicalField this 'f_stickPositions) _player (JR.tagArray "F" (JR.newArray 0.0f0 4)))))
        (setf _axes (jm_get_1 (JR.lexicalField this 'f_stickPositions) _player))
        (setf _index (if _right 2 0))
        (setf (aref _axes _index) (max (JR.i32 (- 1)) (min 1 _x)))
        (setf (aref _axes (JR.i32 (+ _index 1))) (max (JR.i32 (- 1)) (min 1 _y))))))

    
(unless (fboundp 'jm_axisValue_3) (defgeneric jm_axisValue_3 (this p1 p2 p3)))
(defmethod jm_axisValue_3 ((this GDInstructionState) _player _stick _direction)
  (declare (ignorable this _player _stick _direction))
  (let (_axes _index)
  (declare (ignorable _axes _index))
    (block jreturn
        (if (not (jm_containsKey_1 (JR.lexicalField this 'f_stickPositions) _player))
            (progn
            (return-from jreturn 0.0f0)))
        (setf _axes (jm_get_1 (JR.lexicalField this 'f_stickPositions) _player))
        (setf _index (if (JR.equalsIgnoreCase "right" _stick) 2 0))
        (if (JR.equalsIgnoreCase "horizontal" _direction)
            (progn
            (return-from jreturn (aref _axes _index))))
        (if (JR.equalsIgnoreCase "vertical" _direction)
            (progn
            (return-from jreturn (aref _axes (JR.i32 (+ _index 1))))))
        (if (JR.equalsIgnoreCase "left" _direction)
            (progn
            (return-from jreturn (max 0 (- (aref _axes _index))))))
        (if (JR.equalsIgnoreCase "right" _direction)
            (progn
            (return-from jreturn (max 0 (aref _axes _index)))))
        (if (JR.equalsIgnoreCase "up" _direction)
            (progn
            (return-from jreturn (max 0 (- (aref _axes (JR.i32 (+ _index 1))))))))
        (if (JR.equalsIgnoreCase "down" _direction)
            (progn
            (return-from jreturn (max 0 (aref _axes (JR.i32 (+ _index 1)))))))
        (return-from jreturn 0.0f0))))

    
(unless (fboundp 'jm_gamepadButton_4) (defgeneric jm_gamepadButton_4 (this p1 p2 p3 p4)))
(defmethod jm_gamepadButton_4 ((this GDInstructionState) _player _controller _layout _button)
  (declare (ignorable this _player _controller _layout _button))
  (let ()
    (block jreturn
        (jm_put_2 (JR.lexicalField this 'f_controllerNames) _player _controller)
        (if (not (jm_containsKey_1 (JR.lexicalField this 'f_controllerButtons) _player))
            (progn
            (jm_put_2 (JR.lexicalField this 'f_controllerButtons) _player (HashMap.jnew_0))))
        (jm_put_2 (jm_get_1 (JR.lexicalField this 'f_controllerButtons) _player) _layout _button))))

    
(unless (fboundp 'jm_disconnectGamepad_1) (defgeneric jm_disconnectGamepad_1 (this p1)))
(defmethod jm_disconnectGamepad_1 ((this GDInstructionState) _player)
  (declare (ignorable this _player))
  (let ()
    (block jreturn
        (jm_remove_1 (JR.lexicalField this 'f_lastButtonIds) _player)
        (jm_remove_1 (JR.lexicalField this 'f_controllerDown) _player)
        (jm_remove_1 (JR.lexicalField this 'f_controllerPresses) _player)
        (jm_remove_1 (JR.lexicalField this 'f_controllerReleases) _player)
        (jm_remove_1 (JR.lexicalField this 'f_heldButtons) _player)
        (jm_remove_1 (JR.lexicalField this 'f_releasedControllers) _player)
        (jm_remove_1 (JR.lexicalField this 'f_stickPositions) _player)
        (jm_remove_1 (JR.lexicalField this 'f_controllerNames) _player)
        (jm_remove_1 (JR.lexicalField this 'f_controllerButtons) _player))))

    
(unless (fboundp 'jm_gamepadType_1) (defgeneric jm_gamepadType_1 (this p1)))
(defmethod jm_gamepadType_1 ((this GDInstructionState) _player)
  (declare (ignorable this _player))
  (let ()
    (block jreturn
        (return-from jreturn (jm_getOrDefault_2 (JR.lexicalField this 'f_controllerNames) _player "")))))

    
(unless (fboundp 'jm_lastGamepadButton_2) (defgeneric jm_lastGamepadButton_2 (this p1 p2)))
(defmethod jm_lastGamepadButton_2 ((this GDInstructionState) _player _layout)
  (declare (ignorable this _player _layout))
  (let ()
    (block jreturn
        (if (not (jm_containsKey_1 (JR.lexicalField this 'f_controllerButtons) _player))
            (progn
            (return-from jreturn "")))
        (return-from jreturn (jm_getOrDefault_2 (jm_get_1 (JR.lexicalField this 'f_controllerButtons) _player) _layout "")))))

    
(unless (fboundp 'jm_updateTextEntries_1) (defgeneric jm_updateTextEntries_1 (this p1)))
(defmethod jm_updateTextEntries_1 ((this GDInstructionState) _entries)
  (declare (ignorable this _entries))
  (let (_entry _code _index)
  (declare (ignorable _entry _code _index))
    (block jreturn
        (progn
            (setf _index 0)
            (block jbreak (loop while (< _index (jm_size_0 _entries)) do
                (block jcontinue
            (setf _entry (jm_get_1 _entries _index))
            (if (not (slot-value _entry 'f_textEntryActive))
                (progn
                (setf (slot-value _entry 'f_textEntryActive) t)
                (setf (slot-value _entry 'f_textEntryValue) "")
                (return-from jcontinue)))
            (let* ((jitems (JR.lexicalField this 'f_pressed)) (jcursor (unless (vectorp jitems) (jm_iterator_0 jitems))) (joffset 0))
            (block jbreak (loop while (if jcursor (jm_hasNext_0 jcursor) (< joffset (length jitems))) do (let ((_code (if jcursor (jm_next_0 jcursor) (prog1 (aref jitems joffset) (incf joffset)))))
                    (block jcontinue
                (if (and (= _code 8) (not (jm_isEmpty_0 (slot-value _entry 'f_textEntryValue))))
                    (progn
                    (setf (slot-value _entry 'f_textEntryValue) (jm_substring_2 (slot-value _entry 'f_textEntryValue) 0 (JR.i32 (- (jm_length_0 (slot-value _entry 'f_textEntryValue)) 1)))))
                    (if (and (>= _code 32) (<= _code 126))
                    (progn
                    (setf (slot-value _entry 'f_textEntryValue) (JR.concat (slot-value _entry 'f_textEntryValue) (JR.str (JR.char16 _code)))))))))))))
                (setf _index (JR.i32 (+ _index 1)))))))))

    
(unless (fboundp 'jm_key_2) (defgeneric jm_key_2 (this p1 p2)))
(defmethod jm_key_2 ((this GDInstructionState) _code _held)
  (declare (ignorable this _code _held))
  (let ()
    (block jreturn
        (if _held
            (progn
            (if (jm_add_1 (JR.lexicalField this 'f_down) _code)
                (progn
                (jm_add_1 (JR.lexicalField this 'f_pressed) _code)
                (setf (JR.lexicalField this 'f_lastPressedCode) _code)
                (setf (JR.lexicalField this 'f_keySeen) t))))
            (progn
            (if (jm_remove_1 (JR.lexicalField this 'f_down) _code)
                (progn
                (jm_add_1 (JR.lexicalField this 'f_released) _code))))))))

    
(unless (fboundp 'jm_justPressed_1) (defgeneric jm_justPressed_1 (this p1)))
(defmethod jm_justPressed_1 ((this GDInstructionState) _name)
  (declare (ignorable this _name))
  (let ()
    (block jreturn
        (return-from jreturn (jm_hasKey_2 this (JR.lexicalField this 'f_pressed) _name)))))

    
(unless (fboundp 'jm_held_1) (defgeneric jm_held_1 (this p1)))
(defmethod jm_held_1 ((this GDInstructionState) _name)
  (declare (ignorable this _name))
  (let ()
    (block jreturn
        (return-from jreturn (jm_hasKey_2 this (JR.lexicalField this 'f_down) _name)))))

    
(unless (fboundp 'jm_anyKeyPressed_0) (defgeneric jm_anyKeyPressed_0 (this)))
(defmethod jm_anyKeyPressed_0 ((this GDInstructionState))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (not (jm_isEmpty_0 (JR.lexicalField this 'f_down)))))))

    
(unless (fboundp 'jm_anyKeyReleased_0) (defgeneric jm_anyKeyReleased_0 (this)))
(defmethod jm_anyKeyReleased_0 ((this GDInstructionState))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (not (jm_isEmpty_0 (JR.lexicalField this 'f_released)))))))

    
(unless (fboundp 'jm_justReleased_1) (defgeneric jm_justReleased_1 (this p1)))
(defmethod jm_justReleased_1 ((this GDInstructionState) _name)
  (declare (ignorable this _name))
  (let ()
    (block jreturn
        (return-from jreturn (jm_hasKey_2 this (JR.lexicalField this 'f_released) _name)))))

    
(unless (fboundp 'jm_pollsPhysicalKey_1) (defgeneric jm_pollsPhysicalKey_1 (this p1)))
(defmethod jm_pollsPhysicalKey_1 ((this GDInstructionState) _code)
  (declare (ignorable this _code))
  (let ()
    (block jreturn
        (return-from jreturn (or (and (= _code 32) (JR.lexicalField this 'f_pollsSpace)) (and (= _code 17) (JR.lexicalField this 'f_pollsControl)))))))

    
(unless (fboundp 'jm_hasKey_2) (defgeneric jm_hasKey_2 (this p1 p2)))
(defmethod jm_hasKey_2 ((this GDInstructionState) _keys _name)
  (declare (ignorable this _keys _name))
  (let (_letter _code)
  (declare (ignorable _letter _code))
    (block jreturn
        (if (= (length _name) 1)
            (progn
            (setf _letter (Character.jm_toUpperCase_1 (JR.charAt _name 0)))
            (if (and (>= _letter (char-code #\A)) (<= _letter (char-code #\Z)))
                (progn
                (setf (JR.lexicalField this 'f_polledLetters) (logior (JR.lexicalField this 'f_polledLetters) (JR.i32 (ash 1 (logand (JR.i32 (- _letter (char-code #\A))) 31)))))))))
        (if (JR.equalsIgnoreCase "Add" _name)
            (progn
            (return-from jreturn (or (jm_contains_1 _keys 107) (jm_contains_1 _keys 43)))))
        (if (JR.equalsIgnoreCase "Subtract" _name)
            (progn
            (return-from jreturn (or (jm_contains_1 _keys 109) (jm_contains_1 _keys 45)))))
        (if (or (JR.equalsIgnoreCase "LShift" _name) (JR.equalsIgnoreCase "RShift" _name))
            (progn
            (return-from jreturn (jm_contains_1 _keys 16))))
        (if (JR.equalsIgnoreCase "LControl" _name)
            (progn
            (setf (JR.lexicalField this 'f_pollsControl) t)
            (return-from jreturn (jm_contains_1 _keys 17))))
        (if (or (JR.equalsIgnoreCase "Back" _name) (JR.equalsIgnoreCase "Backspace" _name))
            (progn
            (return-from jreturn (jm_contains_1 _keys 8))))
        (if (and (and (= (length _name) 4) (JR.startsWith _name "Num")) (Character.jm_isDigit_1 (JR.charAt _name 3)))
            (progn
            (return-from jreturn (jm_contains_1 _keys (JR.i32 (JR.charAt _name 3))))))
        (if (and (and (= (length _name) 7) (JR.startsWith _name "Numpad")) (Character.jm_isDigit_1 (JR.charAt _name 6)))
            (progn
            (return-from jreturn (jm_contains_1 _keys (JR.i32 (JR.charAt _name 6))))))
        (if (JR.equalsIgnoreCase "Escape" _name)
            (progn
            (return-from jreturn (jm_contains_1 _keys 27))))
        (if (JR.equalsIgnoreCase "Delete" _name)
            (progn
            (return-from jreturn (jm_contains_1 _keys 127))))
        (if (JR.equalsIgnoreCase "Space" _name)
            (progn
            (setf (JR.lexicalField this 'f_pollsSpace) t)
            (return-from jreturn (jm_contains_1 _keys 32))))
        (if (JR.equalsIgnoreCase "Up" _name)
            (progn
            (return-from jreturn (jm_contains_1 _keys (Canvas.jstatic_UP)))))
        (if (JR.equalsIgnoreCase "Down" _name)
            (progn
            (return-from jreturn (jm_contains_1 _keys (Canvas.jstatic_DOWN)))))
        (if (JR.equalsIgnoreCase "Left" _name)
            (progn
            (return-from jreturn (jm_contains_1 _keys (Canvas.jstatic_LEFT)))))
        (if (JR.equalsIgnoreCase "Right" _name)
            (progn
            (return-from jreturn (jm_contains_1 _keys (Canvas.jstatic_RIGHT)))))
        (if (or (or (JR.equalsIgnoreCase "Return" _name) (JR.equalsIgnoreCase "NumpadReturn" _name)) (JR.equalsIgnoreCase "Fire" _name))
            (progn
            (return-from jreturn (jm_contains_1 _keys (Canvas.jstatic_KEY_NUM0)))))
        (let* ((jitems _keys) (jcursor (unless (vectorp jitems) (jm_iterator_0 jitems))) (joffset 0))
        (block jbreak (loop while (if jcursor (jm_hasNext_0 jcursor) (< joffset (length jitems))) do (let ((_code (if jcursor (jm_next_0 jcursor) (prog1 (aref jitems joffset) (incf joffset)))))
                (block jcontinue
            (if (and (= (length _name) 1) (= (Character.jm_toLowerCase_1 (JR.char16 (jm_intValue_0 _code))) (Character.jm_toLowerCase_1 (JR.charAt _name 0))))
                (progn
                (return-from jreturn t)))
            (if (and (and (= (length _name) 1) (>= _code 32)) (<= _code 126))
                (progn
                (return-from jcontinue)))
            (handler-case (progn
                (if (and (not (null (slot-value (ABToGBUtil.jm_getInstance_0) 'f_abCanvas))) (JR.equalsIgnoreCase _name (jm_getKeyName_1 (slot-value (ABToGBUtil.jm_getInstance_0) 'f_abCanvas) _code)))
                    (progn
                    (return-from jreturn t)))) (error (jcaught) (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((_unmapped (JR.caught jcaught))) (declare (ignorable _unmapped))
                nil)) (t (error jcaught))))))))))
        (return-from jreturn nil))))

    
(unless (fboundp 'jm_beginLinkedPress_7) (defgeneric jm_beginLinkedPress_7 (this p1 p2 p3 p4 p5 p6 p7)))
(defmethod jm_beginLinkedPress_7 ((this GDInstructionState) _scene _sourceName _targetName _pointerId _slots _sourceSlot _targetSlot)
  (declare (ignorable this _scene _sourceName _targetName _pointerId _slots _sourceSlot _targetSlot))
  (let (_sources _targets _source _target _index)
  (declare (ignorable _sources _targets _source _target _index))
    (block jreturn
        (if (or (not (jm_containsKey_1 (JR.lexicalField this 'f_pressedPoints) _pointerId)) (not (jm_containsKey_1 (JR.lexicalField this 'f_touchPoints) _pointerId)))
            (progn
            (return-from jreturn nil)))
        (setf _sources (ArrayList.jnew_0))
        (jm_collect_3 (JR.lexicalField this 'f_variables) _scene _sourceName _sources)
        (setf _targets (ArrayList.jnew_0))
        (jm_collect_3 (JR.lexicalField this 'f_variables) _scene _targetName _targets)
        (progn
            (setf _index (JR.i32 (- (jm_size_0 _sources) 1)))
            (block jbreak (loop while (>= _index 0) do
                (block jcontinue
            (setf _source (jm_get_1 _sources _index))
            (if (or (or (or (or (jm_isDestroyed_0 _source) (not (jm_isVisible_0 _source))) (not (slot-value _source 'f_sceneLayerVisible))) (not (jm_inside_2 this _source (jm_get_1 (JR.lexicalField this 'f_pressedPoints) _pointerId)))) (not (jm_inside_2 this _source (jm_get_1 (JR.lexicalField this 'f_touchPoints) _pointerId))))
                (progn
                (return-from jcontinue)))
            (let* ((jitems _targets) (jcursor (unless (vectorp jitems) (jm_iterator_0 jitems))) (joffset 0))
            (block jbreak (loop while (if jcursor (jm_hasNext_0 jcursor) (< joffset (length jitems))) do (let ((_target (if jcursor (jm_next_0 jcursor) (prog1 (aref jitems joffset) (incf joffset)))))
                    (block jcontinue
                (if (or (jm_isDestroyed_0 _target) (not (or (jm_contains_1 (slot-value _source 'f_linkedGDGameLayerList) _target) (jm_contains_1 (slot-value _target 'f_linkedGDGameLayerList) _source))))
                    (progn
                    (return-from jcontinue)))
                (jm_push_1 (JR.lexicalField this 'f_linkedPresses) (let ((*JR.enclosingInstance* this)) (GDInstructionState_LinkedPress.jnew_4 _slots _sourceSlot _targetSlot (JR.lexicalField this 'f_releasedGroups))))
                (jm_put_2 (JR.lexicalField this 'f_releasedGroups) _sourceName _source)
                (jm_put_2 (JR.lexicalField this 'f_releasedGroups) _targetName _target)
                (setf (aref _slots _sourceSlot) _source)
                (setf (aref _slots _targetSlot) _target)
                (return-from jreturn t))))))
            (return-from jreturn nil))
                (setf _index (JR.i32 (- _index 1))))))
        (return-from jreturn nil))))

    
(unless (fboundp 'jm_endLinkedPress_0) (defgeneric jm_endLinkedPress_0 (this)))
(defmethod jm_endLinkedPress_0 ((this GDInstructionState))
  (declare (ignorable this))
  (let (_saved)
  (declare (ignorable _saved))
    (block jreturn
        (setf _saved (jm_pop_0 (JR.lexicalField this 'f_linkedPresses)))
        (setf (aref (slot-value _saved 'f_slots) (slot-value _saved 'f_sourceSlot)) (slot-value _saved 'f_previousSource))
        (setf (aref (slot-value _saved 'f_slots) (slot-value _saved 'f_targetSlot)) (slot-value _saved 'f_previousTarget))
        (jm_clear_0 (JR.lexicalField this 'f_releasedGroups))
        (jm_putAll_1 (JR.lexicalField this 'f_releasedGroups) (slot-value _saved 'f_previousPicks)))))

    
(unless (fboundp 'jm_pickPressedGroup_4) (defgeneric jm_pickPressedGroup_4 (this p1 p2 p3 p4)))
(defmethod jm_pickPressedGroup_4 ((this GDInstructionState) _scene _game _group _button)
  (declare (ignorable this _scene _game _group _button))
  (let (_start)
  (declare (ignorable _start))
    (block jreturn
        (if (not (jm_pointerDown_1 this _button))
            (progn
            (return-from jreturn nil)))
        (let* ((jitems (jm_values_0 (JR.lexicalField this 'f_pressedPoints))) (jcursor (unless (vectorp jitems) (jm_iterator_0 jitems))) (joffset 0))
        (block jbreak (loop while (if jcursor (jm_hasNext_0 jcursor) (< joffset (length jitems))) do (let ((_start (if jcursor (jm_next_0 jcursor) (prog1 (aref jitems joffset) (incf joffset)))))
                (block jcontinue
            (if (jm_pickGroupAt_5 this _scene _game _group (jm_getX_0 _start) (jm_getY_0 _start))
                (progn
                (return-from jreturn t))))))))
        (return-from jreturn nil))))

    
(unless (fboundp 'jm_pickGroupAt_5) (defgeneric jm_pickGroupAt_5 (this p1 p2 p3 p4 p5)))
(defmethod jm_pickGroupAt_5 ((this GDInstructionState) _scene _game _group _x _y)
  (declare (ignorable this _scene _game _group _x _y))
  (let (_objects _rectangles _anyType _index)
  (declare (ignorable _objects _rectangles _anyType _index))
    (block jreturn
        (setf _objects (ArrayList.jnew_0))
        (jm_collect_3 (JR.lexicalField this 'f_variables) _scene _group _objects)
        (if (jm_isEmpty_0 _objects)
            (progn
            (jm_collect_3 (JR.lexicalField this 'f_variables) _game _group _objects)))
        (setf _rectangles (RectangleCollisionUtil.jm_getInstance_0))
        (progn
            (setf _index (JR.i32 (- (jm_size_0 _objects) 1)))
            (block jbreak (loop while (>= _index 0) do
                (block jcontinue
            (setf _anyType (jm_get_1 _objects _index))
            (if (and (and (and (not (jm_isDestroyed_0 _anyType)) (jm_layerVisible_1 this (slot-value (slot-value _anyType 'f_gdObject) 'f_gdLayerName))) (jm_isInside_6 _rectangles (jm_getXP_0 _anyType) (jm_getYP_0 _anyType) (jm_getX2_0 _anyType) (jm_getY2_0 _anyType) (jm_groupCoordinate_3 this _anyType _x t) (jm_groupCoordinate_3 this _anyType _y nil))) (or (not (jm_containsKey_1 (JR.lexicalField this 'f_releasedGroups) _group)) (< (jm_getZP_0 (jm_get_1 (JR.lexicalField this 'f_releasedGroups) _group)) (jm_getZP_0 _anyType))))
                (progn
                (jm_put_2 (JR.lexicalField this 'f_releasedGroups) _group _anyType))))
                (setf _index (JR.i32 (- _index 1))))))
        (return-from jreturn (jm_containsKey_1 (JR.lexicalField this 'f_releasedGroups) _group)))))

    
(unless (fboundp 'jm_groupPick_1) (defgeneric jm_groupPick_1 (this p1)))
(defmethod jm_groupPick_1 ((this GDInstructionState) _group)
  (declare (ignorable this _group))
  (let ()
    (block jreturn
        (return-from jreturn (jm_get_1 (JR.lexicalField this 'f_releasedGroups) _group)))))

    
(unless (fboundp 'jm_endGroupPick_1) (defgeneric jm_endGroupPick_1 (this p1)))
(defmethod jm_endGroupPick_1 ((this GDInstructionState) _group)
  (declare (ignorable this _group))
  (let ()
    (block jreturn
        (jm_remove_1 (JR.lexicalField this 'f_releasedGroups) _group))))

    
(unless (fboundp 'jm_deleteGroupPick_1) (defgeneric jm_deleteGroupPick_1 (this p1)))
(defmethod jm_deleteGroupPick_1 ((this GDInstructionState) _group)
  (declare (ignorable this _group))
  (let (_picked)
  (declare (ignorable _picked))
    (block jreturn
        (if (not (jm_containsKey_1 (JR.lexicalField this 'f_releasedGroups) _group))
            (progn
            (return-from jreturn nil)))
        (setf _picked (jm_get_1 (JR.lexicalField this 'f_releasedGroups) _group))
        (if (not (jm_isDestroyed_0 _picked))
            (progn
            (jm_setDestroyed_1 _picked t)))
        (return-from jreturn t))))

    
(unless (fboundp 'jm_pickAt_3) (defgeneric jm_pickAt_3 (this p1 p2 p3)))
(defmethod jm_pickAt_3 ((this GDInstructionState) _layers _x _y)
  (declare (ignorable this _layers _x _y))
  (let (_rectangles _selected _top _layer _i)
  (declare (ignorable _rectangles _selected _top _layer _i))
    (block jreturn
        (setf _rectangles (RectangleCollisionUtil.jm_getInstance_0))
        (setf _selected (JR.i32 (- 1)))
        (setf _top (Integer.jstatic_MIN_VALUE))
        (progn
            (setf _i (JR.i32 (- (jm_size_0 _layers) 1)))
            (block jbreak (loop while (>= _i 0) do
                (block jcontinue
            (setf _layer (jm_get_1 _layers _i))
            (if (and (and (and (jm_layerVisible_1 this (slot-value (slot-value _layer 'f_gdObject) 'f_gdLayerName)) (or (< _selected 0) (> (jm_getZP_0 _layer) _top))) (not (jm_isDestroyed_0 _layer))) (jm_isInside_6 _rectangles (jm_getXP_0 _layer) (jm_hitTop_0 _layer) (jm_getX2_0 _layer) (jm_hitBottom_0 _layer) (jm_groupCoordinate_3 this _layer _x t) (jm_groupCoordinate_3 this _layer _y nil)))
                (progn
                (setf _selected _i)
                (setf _top (jm_getZP_0 _layer)))))
                (setf _i (JR.i32 (- _i 1))))))
        (return-from jreturn _selected))))

    
(unless (fboundp 'jm_selectedLayers_3) (defgeneric jm_selectedLayers_3 (this p1 p2 p3)))
(defmethod jm_selectedLayers_3 ((this GDInstructionState) _scene _name _node)
  (declare (ignorable this _scene _name _node))
  (let (_layers)
  (declare (ignorable _layers))
    (block jreturn
        (setf _layers (ArrayList.jnew_0))
        (jm_collect_3 (JR.lexicalField this 'f_variables) _scene _name _layers)
        (jm_restrict_1 (jm_picks_1 this _node) _layers)
        (return-from jreturn (jm_toArray_1 _layers (JR.newArray nil 0))))))

    
(unless (fboundp 'jm_picks_1) (defgeneric jm_picks_1 (this p1)))
(defmethod jm_picks_1 ((this GDInstructionState) _node)
  (declare (ignorable this _node))
  (let ()
    (block jreturn
        (if (not (jm_containsKey_1 (JR.lexicalField this 'f_instancePicks) _node))
            (progn
            (jm_put_2 (JR.lexicalField this 'f_instancePicks) _node (GDInstanceSelection.jnew_0))))
        (return-from jreturn (jm_get_1 (JR.lexicalField this 'f_instancePicks) _node)))))

    
(unless (fboundp 'jm_isPicked_2) (defgeneric jm_isPicked_2 (this p1 p2)))
(defmethod jm_isPicked_2 ((this GDInstructionState) _node _layer)
  (declare (ignorable this _node _layer))
  (let ()
    (block jreturn
        (return-from jreturn (jm_includes_1 (jm_picks_1 this _node) _layer)))))

    
(unless (fboundp 'jm_pickedLayer_3) (defgeneric jm_pickedLayer_3 (this p1 p2 p3)))
(defmethod jm_pickedLayer_3 ((this GDInstructionState) _scene _name _node)
  (declare (ignorable this _scene _name _node))
  (let (_candidates _layer)
  (declare (ignorable _candidates _layer))
    (block jreturn
        (setf _candidates (ArrayList.jnew_0))
        (jm_collect_3 (JR.lexicalField this 'f_variables) _scene _name _candidates)
        (let* ((jitems _candidates) (jcursor (unless (vectorp jitems) (jm_iterator_0 jitems))) (joffset 0))
        (block jbreak (loop while (if jcursor (jm_hasNext_0 jcursor) (< joffset (length jitems))) do (let ((_layer (if jcursor (jm_next_0 jcursor) (prog1 (aref jitems joffset) (incf joffset)))))
                (block jcontinue
            (if (jm_isPicked_2 this _node _layer)
                (progn
                (return-from jreturn _layer))))))))
        (JR.throw (JR.newException "IllegalStateException" (JR.concat "No selected instance of " _name))))))

    
(unless (fboundp 'jm_finishFrame_0) (defgeneric jm_finishFrame_0 (this)))
(defmethod jm_finishFrame_0 ((this GDInstructionState))
  (declare (ignorable this))
  (let (_selection)
  (declare (ignorable _selection))
    (block jreturn
        (jm_clear_0 (JR.lexicalField this 'f_cancelledDrags))
        (jm_finishFrame_0 (JR.lexicalField this 'f_relativePointer))
        (jm_clear_0 (JR.lexicalField this 'f_nearestByNode))
        (let* ((jitems (jm_values_0 (JR.lexicalField this 'f_instancePicks))) (jcursor (unless (vectorp jitems) (jm_iterator_0 jitems))) (joffset 0))
        (block jbreak (loop while (if jcursor (jm_hasNext_0 jcursor) (< joffset (length jitems))) do (let ((_selection (if jcursor (jm_next_0 jcursor) (prog1 (aref jitems joffset) (incf joffset)))))
                (block jcontinue
            (jm_reset_0 _selection))))))
        (setf (JR.lexicalField this 'f_touchStarted) nil)
        (jm_clear_0 (JR.lexicalField this 'f_touchStarts))
        (jm_clear_0 (JR.lexicalField this 'f_touchEnds))
        (jm_clear_0 (JR.lexicalField this 'f_dropped))
        (jm_clear_0 (JR.lexicalField this 'f_eventNumbers))
        (jm_clear_0 (JR.lexicalField this 'f_clickStarts))
        (jm_clear_0 (JR.lexicalField this 'f_clickEnds))
        (setf (JR.lexicalField this 'f_clickedObject) "")
        (setf (JR.lexicalField this 'f_resumed) nil)
        (jm_clear_0 (JR.lexicalField this 'f_pressed))
        (jm_clear_0 (JR.lexicalField this 'f_released))
        (jm_clear_0 (JR.lexicalField this 'f_releasedControllers))
        (jm_clear_0 (JR.lexicalField this 'f_controllerPresses))
        (jm_clear_0 (JR.lexicalField this 'f_controllerReleases))
        (setf (JR.lexicalField this 'f_sceneStarted) nil))))

    
(unless (fboundp 'jm_setLoopIndex_2) (defgeneric jm_setLoopIndex_2 (this p1 p2)))
(defmethod jm_setLoopIndex_2 ((this GDInstructionState) _key _index)
  (declare (ignorable this _key _index))
  (let ()
    (block jreturn
        (jm_put_2 (JR.lexicalField this 'f_eventNumbers) _key (coerce _index 'double-float)))))

    
(unless (fboundp 'jm_eventNumber_1) (defgeneric jm_eventNumber_1 (this p1)))
(defmethod jm_eventNumber_1 ((this GDInstructionState) _key)
  (declare (ignorable this _key))
  (let ()
    (block jreturn
        (return-from jreturn (jm_intValue_0 (jm_getOrDefault_2 (JR.lexicalField this 'f_eventNumbers) _key 0.0d0))))))

    
(unless (fboundp 'jm_structureNumber_3) (defgeneric jm_structureNumber_3 (this p1 p2 p3)))
(defmethod jm_structureNumber_3 ((this GDInstructionState) _array _index _key)
  (declare (ignorable this _array _index _key))
  (let (_path)
  (declare (ignorable _path))
    (block jreturn
        (setf _path (JR.concat (JR.concat (JR.concat (JR.concat _array "[") (JR.str (jm_eventNumber_1 this _index))) "].") _key))
        (return-from jreturn (JR.i32 (Double.jm_parseDouble_1 (jm_getOrDefault_2 (JR.lexicalField this 'f_structureStrings) _path "0")))))))

    
(unless (fboundp 'jm_readText_3) (defgeneric jm_readText_3 (this p1 p2 p3)))
(defmethod jm_readText_3 ((this GDInstructionState) _scene _game _expression)
  (declare (ignorable this _scene _game _expression))
  (let ()
    (block jreturn
        (return-from jreturn (jm_text_1 (GDInstructionOperands.jnew_2 _scene _game) _expression)))))

    
(unless (fboundp 'jm_readColor_3) (defgeneric jm_readColor_3 (this p1 p2 p3)))
(defmethod jm_readColor_3 ((this GDInstructionState) _scene _game _expression)
  (declare (ignorable this _scene _game _expression))
  (let ()
    (block jreturn
        (return-from jreturn (logior (JR.i32 #xff000000) (GDRichText.jm_rgb_1 (jm_readText_3 this _scene _game _expression)))))))

    
(unless (fboundp 'jm_readNumber_3) (defgeneric jm_readNumber_3 (this p1 p2 p3)))
(defmethod jm_readNumber_3 ((this GDInstructionState) _scene _game _expression)
  (declare (ignorable this _scene _game _expression))
  (let ()
    (block jreturn
        (return-from jreturn (JR.i32 (jm_readDecimal_3 this _scene _game _expression))))))

    
(unless (fboundp 'jm_readDecimal_3) (defgeneric jm_readDecimal_3 (this p1 p2 p3)))
(defmethod jm_readDecimal_3 ((this GDInstructionState) _scene _game _expression)
  (declare (ignorable this _scene _game _expression))
  (let ()
    (block jreturn
        (return-from jreturn (jm_number_1 (GDInstructionOperands.jnew_2 _scene _game) _expression)))))

    
(unless (fboundp 'jm_repeatExtensionCount_4) (defgeneric jm_repeatExtensionCount_4 (this p1 p2 p3 p4)))
(defmethod jm_repeatExtensionCount_4 ((this GDInstructionState) _scene _game _expression _argument)
  (declare (ignorable this _scene _game _expression _argument))
  (let (_operands _args)
  (declare (ignorable _operands _args))
    (block jreturn
        (setf _operands (GDInstructionOperands.jnew_2 _scene _game))
        (setf _args (if (= (length _argument) 0) (JR.newArray nil 1) (vector "" (jm_number_1 _operands _argument))))
        (jm_processExtensionParams_4 _expression _args (JR.tagArray "I" (JR.newArray 0 (length _args))) (JR.tagArray "J" (JR.newArray 0 (length _args))) (JR.tagArray "F" (JR.newArray 0.0f0 (length _args))))
        (return-from jreturn (jm_intValue_0 (jm_getReturnValue_0 _expression))))))

    
(unless (fboundp 'jm_repeatCount_3) (defgeneric jm_repeatCount_3 (this p1 p2 p3)))
(defmethod jm_repeatCount_3 ((this GDInstructionState) _scene _game _expression)
  (declare (ignorable this _scene _game _expression))
  (let ()
    (block jreturn
        (return-from jreturn (JR.i32 (jm_number_1 (GDInstructionOperands.jnew_2 _scene _game) _expression))))))

    
(unless (fboundp 'jm_sineMotion_11) (defgeneric jm_sineMotion_11 (this p1 p2 p3 p4 p5 p6 p7 p8 p9 p10 p11)))
(defmethod jm_sineMotion_11 ((this GDInstructionState) _layers _behavior _x _y _horizontal _vertical _speedX _speedY _phaseX _phaseY _elapsed)
  (declare (ignorable this _layers _behavior _x _y _horizontal _vertical _speedX _speedY _phaseX _phaseY _elapsed))
  (let (_layer _initial _location _left _top _i)
  (declare (ignorable _layer _initial _location _left _top _i))
    (block jreturn
        (progn
            (setf _i 0)
            (block jbreak (loop while (< _i (jm_size_0 _layers)) do
                (block jcontinue
            (setf _layer (jm_get_1 _layers _i))
            (if (or (jm_isDestroyed_0 _layer) (not (jm_enabled_2 this _layer _behavior)))
                (progn
                (return-from jcontinue)))
            (if (not (jm_containsKey_1 (JR.lexicalField this 'f_oscillations) _layer))
                (progn
                (setf _initial (and (= _x 0.0d0) (= _y 0.0d0)))
                (jm_put_2 (JR.lexicalField this 'f_oscillations) _layer (vector (if _initial (jm_X_0 (slot-value _layer 'f_gdObject)) _x) (if _initial (jm_Y_0 (slot-value _layer 'f_gdObject)) _y) _phaseX _phaseY))))
            (setf _location (jm_get_1 (JR.lexicalField this 'f_oscillations) _layer))
            (setf _left (if (= _horizontal 0.0d0) (jm_X_0 (slot-value _layer 'f_gdObject)) (JR.i32 (JR.round (+ (aref _location 0) (* (cos (JR.toRadians (aref _location 2))) _horizontal))))))
            (setf _top (if (= _vertical 0.0d0) (jm_Y_0 (slot-value _layer 'f_gdObject)) (JR.i32 (JR.round (+ (aref _location 1) (* (sin (JR.toRadians (aref _location 3))) _vertical))))))
            (jm_setPosition_3 _layer _left _top (jm_getZP_0 _layer))
            (jm_updateGDObject_1 _layer 0)
            (setf (aref _location 2) (rem (+ (aref _location 2) (* (* _speedX (coerce _elapsed 'double-float)) 0.001d0)) 360.0d0))
            (setf (aref _location 3) (rem (+ (aref _location 3) (* (* _speedY (coerce _elapsed 'double-float)) 0.001d0)) 360.0d0)))
                (setf _i (JR.i32 (+ _i 1)))))))))

    
(unless (fboundp 'jm_attached_2) (defgeneric jm_attached_2 (this p1 p2)))
(defmethod jm_attached_2 ((this GDInstructionState) _child _base)
  (declare (ignorable this _child _base))
  (let ()
    (block jreturn
        (return-from jreturn (and (and (jm_containsKey_1 (JR.lexicalField this 'f_attachments) _child) (eq (slot-value (jm_get_1 (JR.lexicalField this 'f_attachments) _child) 'f_base) _base)) (not (jm_isDestroyed_0 _base)))))))

    
(unless (fboundp 'jm_stick_2) (defgeneric jm_stick_2 (this p1 p2)))
(defmethod jm_stick_2 ((this GDInstructionState) _child _base)
  (declare (ignorable this _child _base))
  (let ()
    (block jreturn
        (if (not (eq _child _base))
            (progn
            (jm_put_2 (JR.lexicalField this 'f_attachments) _child (let ((*JR.enclosingInstance* this)) (GDInstructionState_Attachment.jnew_2 _child _base))))))))

    
(unless (fboundp 'jm_unstick_1) (defgeneric jm_unstick_1 (this p1)))
(defmethod jm_unstick_1 ((this GDInstructionState) _child)
  (declare (ignorable this _child))
  (let ()
    (block jreturn
        (jm_remove_1 (JR.lexicalField this 'f_attachments) _child))))

    
(unless (fboundp 'jm_updateAttachments_0) (defgeneric jm_updateAttachments_0 (this)))
(defmethod jm_updateAttachments_0 ((this GDInstructionState))
  (declare (ignorable this))
  (let (_attachment _child)
  (declare (ignorable _attachment _child))
    (block jreturn
        (if (not (jm_isEmpty_0 (JR.lexicalField this 'f_attachments)))
            (progn
            (let* ((jitems (jm_keySet_0 (JR.lexicalField this 'f_attachments))) (jcursor (unless (vectorp jitems) (jm_iterator_0 jitems))) (joffset 0))
            (block jbreak (loop while (if jcursor (jm_hasNext_0 jcursor) (< joffset (length jitems))) do (let ((_child (if jcursor (jm_next_0 jcursor) (prog1 (aref jitems joffset) (incf joffset)))))
                    (block jcontinue
                (setf _attachment (jm_get_1 (JR.lexicalField this 'f_attachments) _child))
                (if (and (not (jm_isDestroyed_0 _child)) (not (jm_isDestroyed_0 (slot-value _attachment 'f_base))))
                    (progn
                    (jm_apply_1 _attachment _child)))))))))))))

    
(unless (fboundp 'jm_registerPlacementDepth_3) (defgeneric jm_registerPlacementDepth_3 (this p1 p2 p3)))
(defmethod jm_registerPlacementDepth_3 ((this GDInstructionState) _anyType _logicalDepth _zeroDefault)
  (declare (ignorable this _anyType _logicalDepth _zeroDefault))
  (let (_layer _offset _next)
  (declare (ignorable _layer _offset _next))
    (block jreturn
        (setf _layer (slot-value _anyType 'f_gdLayerName))
        (setf _offset (JR.i32 (- (slot-value _anyType 'f_zOrder) _logicalDepth)))
        (setf (slot-value _anyType 'f_placementDepthBase) _offset)
        (jm_put_2 (JR.lexicalField this 'f_depthOffsets) _layer _offset)
        (setf _next (if _zeroDefault _offset (if (= (slot-value _anyType 'f_zOrder) (Integer.jstatic_MAX_VALUE)) (Integer.jstatic_MAX_VALUE) (JR.i32 (+ (slot-value _anyType 'f_zOrder) 1)))))
        (if (or (not (jm_containsKey_1 (JR.lexicalField this 'f_creationDepths) _layer)) (> _next (jm_get_1 (JR.lexicalField this 'f_creationDepths) _layer)))
            (progn
            (jm_put_2 (JR.lexicalField this 'f_creationDepths) _layer _next))))))

    
(unless (fboundp 'jm_layerDepthOffset_1) (defgeneric jm_layerDepthOffset_1 (this p1)))
(defmethod jm_layerDepthOffset_1 ((this GDInstructionState) _layer)
  (declare (ignorable this _layer))
  (let ()
    (block jreturn
        (return-from jreturn (jm_getOrDefault_2 (JR.lexicalField this 'f_depthOffsets) _layer (if (= (length _layer) 0) 200 0))))))

    
(unless (fboundp 'jm_creationDepth_1) (defgeneric jm_creationDepth_1 (this p1)))
(defmethod jm_creationDepth_1 ((this GDInstructionState) _layer)
  (declare (ignorable this _layer))
  (let ()
    (block jreturn
        (return-from jreturn (jm_getOrDefault_2 (JR.lexicalField this 'f_creationDepths) _layer (jm_layerDepthOffset_1 this _layer))))))

    
(unless (fboundp 'jm_sortByY_1) (defgeneric jm_sortByY_1 (this p1)))
(defmethod jm_sortByY_1 ((this GDInstructionState) _layer)
  (declare (ignorable this _layer))
  (let (_depth)
  (declare (ignorable _depth))
    (block jreturn
        (setf _depth (JR.i32 (+ (slot-value (slot-value _layer 'f_gdObject) 'f_placementDepthBase) (jm_getYP_0 _layer))))
        (if (/= _depth (jm_getZP_0 _layer))
            (progn
            (setf (slot-value (slot-value _layer 'f_gdObject) 'f_zOrder) _depth)
            (jm_setPosition_3 _layer (jm_getXP_0 _layer) (jm_getYP_0 _layer) _depth)
            (jm_updateDepth_1 this _layer))))))

    
(unless (fboundp 'jm_updateDepth_1) (defgeneric jm_updateDepth_1 (this p1)))
(defmethod jm_updateDepth_1 ((this GDInstructionState) _layer)
  (declare (ignorable this _layer))
  (let ()
    (block jreturn
        (if (not (JR.lexicalField this 'f_initialDepthChecked))
            (progn
            (setf (JR.lexicalField this 'f_initialDepthPending) t)))
        (jm_update_1 (JR.lexicalField this 'f_layerManager) _layer))))

    
(unless (fboundp 'jm_initializeDepthOrder_0) (defgeneric jm_initializeDepthOrder_0 (this)))
(defmethod jm_initializeDepthOrder_0 ((this GDInstructionState))
  (declare (ignorable this))
  (let (_count _previous _item _i)
  (declare (ignorable _count _previous _item _i))
    (block jreturn
        (setf _count (jm_getSize_0 (JR.lexicalField this 'f_layerManager)))
        (if (= _count 0)
            (progn
            (return-from jreturn)))
        (setf _previous (Integer.jstatic_MAX_VALUE))
        (progn
            (setf _i 0)
            (block jbreak (loop while (< _i _count) do
                (block jcontinue
            (if (typep (jm_getLayerAt_1 (JR.lexicalField this 'f_layerManager) _i) 'AllBinaryLayer)
                (progn
                (setf _item (jm_getLayerAt_1 (JR.lexicalField this 'f_layerManager) _i))
                (if (> (jm_getZP_0 _item) _previous)
                    (progn
                    (jm_update_1 (JR.lexicalField this 'f_layerManager) _item))
                    (progn
                    (setf _previous (jm_getZP_0 _item)))))))
                (setf _i (JR.i32 (+ _i 1))))))
        (setf (JR.lexicalField this 'f_initialDepthChecked) t)
        (setf (JR.lexicalField this 'f_initialDepthPending) nil))))

    
(unless (fboundp 'jm_update_1) (defgeneric jm_update_1 (this p1)))
(defmethod jm_update_1 ((this GDInstructionState) _scene)
  (declare (ignorable this _scene))
  (let (_trails _now _i _response _action)
  (declare (ignorable _trails _now _i _response _action))
    (block jreturn
        (if (not (jm_isEmpty_0 (JR.lexicalField this 'f_shadows)))
            (progn
            (setf _trails (jm_iterator_0 (jm_values_0 (JR.lexicalField this 'f_shadows))))
            (block jbreak (loop while (jm_hasNext_0 _trails) do
                    (block jcontinue
                (if (jm_expired_0 (jm_next_0 _trails))
                    (progn
                    (jm_remove_0 _trails))))))))
        (if (JR.lexicalField this 'f_initialDepthPending)
            (progn
            (jm_initializeDepthOrder_0 this)))
        (jm_resumeDueCalls_0 this)
        (jm_update_1 (JR.lexicalField this 'f_tweens) (JR.lexicalField this 'f_sceneMillis))
        (jm_finishDragReturns_0 this)
        (setf _now (JR.currentTimeMillis))
        (progn
            (setf _i (JR.i32 (- (jm_size_0 (JR.lexicalField this 'f_fades)) 1)))
            (block jbreak (loop while (>= _i 0) do
                (block jcontinue
            (if (jm_step_1 (jm_get_1 (JR.lexicalField this 'f_fades) _i) _now)
                (progn
                (jm_remove_1 (JR.lexicalField this 'f_fades) _i))))
                (setf _i (JR.i32 (- _i 1))))))
        (setf _response nil)
        (block jbreak (loop while (not (null (setf _response (jm_poll_0 (JR.lexicalField this 'f_responses))))) do
                (block jcontinue
            (if (eq (slot-value _response 'f_generation) (JR.lexicalField this 'f_generation))
                (progn
                (jm_set_3 (JR.lexicalField this 'f_variables) _scene (slot-value _response 'f_destination) (slot-value _response 'f_body))
                (let* ((jitems (slot-value _response 'f_continuation)) (jcursor (unless (vectorp jitems) (jm_iterator_0 jitems))) (joffset 0))
                (block jbreak (loop while (if jcursor (jm_hasNext_0 jcursor) (< joffset (length jitems))) do (let ((_action (if jcursor (jm_next_0 jcursor) (prog1 (aref jitems joffset) (incf joffset)))))
                        (block jcontinue
                    (jm_process_0 _action))))))))))))))

    
(unless (fboundp 'jm_channel_5) (defgeneric jm_channel_5 (this p1 p2 p3 p4 p5)))
(defmethod jm_channel_5 ((this GDInstructionState) _game _index _action _volume _seconds)
  (declare (ignorable this _game _index _action _volume _seconds))
  (let (_channels _current _j _fade _music _sound _pausedAt)
  (declare (ignorable _channels _current _j _fade _music _sound _pausedAt))
    (block jreturn
        (if (or (equal "FadeMusicVolume" _action) (equal "FadeSoundVolume" _action))
            (progn
            (setf _channels (if (equal "FadeSoundVolume" _action) (slot-value _game 'f_soundChannels) (slot-value _game 'f_musicChannels)))
            (if (not (jm_containsKey_1 _channels _index))
                (progn
                (return-from jreturn)))
            (progn
                (setf _j (JR.i32 (- (jm_size_0 (JR.lexicalField this 'f_fades)) 1)))
                (block jbreak (loop while (>= _j 0) do
                    (block jcontinue
                (setf _current (jm_get_1 (JR.lexicalField this 'f_fades) _j))
                (if (and (eq (slot-value _current 'f_channels) _channels) (eq (slot-value _current 'f_index) _index))
                    (progn
                    (jm_remove_1 (JR.lexicalField this 'f_fades) _j))))
                    (setf _j (JR.i32 (- _j 1))))))
            (setf _fade (let ((*JR.enclosingInstance* this)) (GDInstructionState_Fade.jnew_4 _channels _index _volume (JR.d2l (* _seconds 1000.0d0)))))
            (if (not (jm_step_1 _fade (JR.currentTimeMillis)))
                (progn
                (jm_add_1 (JR.lexicalField this 'f_fades) _fade)))
            (return-from jreturn)))
        (setf _music (or (equal "PauseMusicChannel" _action) (equal "ResumeMusicChannel" _action)))
        (setf _sound (jm_get_1 (if _music (slot-value _game 'f_musicChannels) (slot-value _game 'f_soundChannels)) _index))
        (if (null _sound)
            (progn
            (return-from jreturn)))
        (if (or (equal "PauseSoundCanal" _action) (equal "PauseMusicChannel" _action))
            (progn
            (if (not (slot-value _sound 'f_paused))
                (progn
                (jm_stop_0 (slot-value _sound 'f_player))
                (setf (slot-value _sound 'f_paused) t))))
            (if (slot-value _sound 'f_paused)
            (progn
            (setf _pausedAt (jm_getMediaTime_0 (slot-value _sound 'f_player)))
            (if (> _pausedAt 0)
                (progn
                (jm_setMediaTime_1 (slot-value _sound 'f_player) _pausedAt)
                (jm_start_0 (jm_getPlayerP_0 (slot-value _sound 'f_player))))
                (progn
                (jm_start_0 (slot-value _sound 'f_player))))
            (setf (slot-value _sound 'f_paused) nil)))))))

    
(unless (fboundp 'jm_effects_1) (defgeneric jm_effects_1 (this p1)))
(defmethod jm_effects_1 ((this GDInstructionState) _layer)
  (declare (ignorable this _layer))
  (let ()
    (block jreturn
        (if (not (jm_containsKey_1 (JR.lexicalField this 'f_effects) _layer))
            (progn
            (jm_put_2 (JR.lexicalField this 'f_effects) _layer (HashMap.jnew_0))))
        (return-from jreturn (jm_get_1 (JR.lexicalField this 'f_effects) _layer)))))

    
(unless (fboundp 'jm_deleteStorage_2) (defgeneric jm_deleteStorage_2 (this p1 p2)))
(defmethod jm_deleteStorage_2 ((this GDInstructionState) _name _client)
  (declare (ignorable this _name _client))
  (let (_storageFile)
  (declare (ignorable _storageFile))
    (block jreturn
        (setf _storageFile (JSONPersistance.jnew_1 _name))
        (jm_loadAll_1 _storageFile _client)
        (jm_deleteAll_1 _storageFile _client)
        (jm_unloadStorage_1 this _name))))

    
(unless (fboundp 'jm_unloadStorage_1) (defgeneric jm_unloadStorage_1 (this p1)))
(defmethod jm_unloadStorage_1 ((this GDInstructionState) _name)
  (declare (ignorable this _name))
  (let ()
    (block jreturn
        (jm_remove_1 (JR.lexicalField this 'f_storage) _name))))

    
(unless (fboundp 'jm_storeValue_5) (defgeneric jm_storeValue_5 (this p1 p2 p3 p4 p5)))
(defmethod jm_storeValue_5 ((this GDInstructionState) _name _record _path _value _client)
  (declare (ignorable this _name _record _path _value _client))
  (let (_parent _begin _slash _key)
  (declare (ignorable _parent _begin _slash _key))
    (block jreturn
        (setf _parent _record)
        (setf _begin 0)
        (setf _slash (JR.indexOf _path (char-code #\/)))
        (block jbreak (loop while (>= _slash 0) do
                (block jcontinue
            (setf _key (JR.substring _path _begin _slash))
            (if (not (jm_has_1 _parent _key))
                (progn
                (jm_put_2 _parent _key (JSONObject.jnew_0))))
            (setf _parent (jm_getJSONObject_1 _parent _key))
            (setf _begin (JR.i32 (+ _slash 1)))
            (setf _slash (JR.indexOf _path (char-code #\/) _begin)))))
        (setf _key (JR.substring _path _begin))
        (if (and (jm_has_1 _parent _key) (not (typep (jm_get_1 _parent _key) 'JSONObject)))
            (progn
            (jm_put_2 _parent _key _value))
            (progn
            (if (not (jm_has_1 _parent _key))
                (progn
                (jm_put_2 _parent _key (JSONObject.jnew_0))))
            (jm_put_2 (jm_getJSONObject_1 _parent _key) "value" _value)))
        (jm_save_2 (JSONPersistance.jnew_1 _name) _client (jm_toString_0 _record))
        (jm_refreshStorage_2 this _name _record))))

    
(unless (fboundp 'jm_refreshStorage_2) (defgeneric jm_refreshStorage_2 (this p1 p2)))
(defmethod jm_refreshStorage_2 ((this GDInstructionState) _name _record)
  (declare (ignorable this _name _record))
  (let ()
    (block jreturn
        (if (jm_containsKey_1 (JR.lexicalField this 'f_storage) _name)
            (progn
            (jm_put_2 (JR.lexicalField this 'f_storage) _name _record))))))

    
(unless (fboundp 'jm_load_3) (defgeneric jm_load_3 (this p1 p2 p3)))
(defmethod jm_load_3 ((this GDInstructionState) _name _client _cache)
  (declare (ignorable this _name _client _cache))
  (let (_persistence _json _result)
  (declare (ignorable _persistence _json _result))
    (block jreturn
        (if (and (not _cache) (jm_containsKey_1 (JR.lexicalField this 'f_storage) _name))
            (progn
            (return-from jreturn (jm_get_1 (JR.lexicalField this 'f_storage) _name))))
        (setf _persistence (JSONPersistance.jnew_1 _name))
        (jm_loadAll_1 _persistence _client)
        (setf _json (jm_getJSONAsString_0 _persistence))
        (setf _result (if (= (length _json) 0) (JSONObject.jnew_0) (jm_nextValue_0 (JSONTokener.jnew_1 _json))))
        (if _cache
            (progn
            (jm_put_2 (JR.lexicalField this 'f_storage) _name _result)))
        (return-from jreturn _result))))

    
(unless (fboundp 'jm_request_7) (defgeneric jm_request_7 (this p1 p2 p3 p4 p5 p6 p7)))
(defmethod jm_request_7 ((this GDInstructionState) _url _body _method _contentType _result _error _continuation)
  (declare (ignorable this _url _body _method _contentType _result _error _continuation))
  (let (_token _connection _output _input _data _buffer _length _worker)
  (declare (ignorable _token _connection _output _input _data _buffer _length _worker))
    (block jreturn
        (setf _token (JR.lexicalField this 'f_generation))
        (setf _worker (Thread.jnew_2 (let ((janon (make-instance 'JAnonymous_org_allbinary_game_canvas_GDInstructionState_2))) (setf (slot-value janon 'jcallbacks) (vector (lambda (janonSelf) (declare (ignorable janonSelf)) 
  (let (_connection _output _input _data _buffer _length)
  (declare (ignorable _connection _output _input _data _buffer _length))
    (block jreturn
                (handler-case (progn
                    (setf _connection (jm_openConnection_0 (URL.jnew_1 _url)))
                    (unwind-protect (progn
                        (jm_setConnectTimeout_1 _connection 10000)
                        (jm_setReadTimeout_1 _connection 15000)
                        (jm_setRequestMethod_1 _connection (if (= (length _method) 0) "GET" _method))
                        (jm_setRequestProperty_2 _connection "Content-Type" (if (= (length _contentType) 0) "application/x-www-form-urlencoded" _contentType))
                        (if (and (/= (length _body) 0) (not (JR.equalsIgnoreCase "GET" (jm_getRequestMethod_0 _connection))))
                            (progn
                            (jm_setDoOutput_1 _connection t)
                            (setf _output (jm_getOutputStream_0 _connection))
                            (unwind-protect (progn
                                (jm_write_1 _output (JR.getBytes _body "UTF-8")))
                                (progn
                                (jm_close_0 _output)))))
                        (setf _input (jm_getInputStream_0 _connection))
                        (unwind-protect (progn
                            (setf _data (ByteArrayOutputStream.jnew_0))
                            (setf _buffer (JR.tagArray "B" (JR.newArray 0 4096)))
                            (setf _length 0)
                            (block jbreak (loop while (not (eq (setf _length (jm_read_1 _input _buffer)) (JR.i32 (- 1)))) do
                                    (block jcontinue
                                (jm_write_3 _data _buffer 0 _length))))
                            (jm_add_1 (slot-value (JR.enclosing this 'GDInstructionState) 'f_responses) (let ((*JR.enclosingInstance* this)) (GDInstructionState_Response.jnew_4 _token _result (jm_toString_1 _data "UTF-8") _continuation))))
                            (progn
                            (jm_close_0 _input))))
                        (progn
                        (jm_disconnect_0 _connection)))) (error (jcaught) (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((_problem (JR.caught jcaught))) (declare (ignorable _problem))
                    (jm_add_1 (slot-value (JR.enclosing this 'GDInstructionState) 'f_responses) (let ((*JR.enclosingInstance* this)) (GDInstructionState_Response.jnew_4 _token _error (JR.toString _problem) _continuation))))) (t (error jcaught)))))))))) (JR.superInit "Runnable" 0 janon ) janon) "GD request"))
        (jm_setDaemon_1 _worker t)
        (jm_start_0 _worker))))


(JR.classPackage "GDInstructionState" "org.allbinary.game.canvas")

(defclass JAnonymous_org_allbinary_game_canvas_GDInstructionState_1 (Runnable) ((jcallbacks :initform #())))
(JR.defmethod jm_run_0 ((this JAnonymous_org_allbinary_game_canvas_GDInstructionState_1)) (funcall (aref (slot-value this 'jcallbacks) 0) this))

(defclass JAnonymous_org_allbinary_game_canvas_GDInstructionState_2 (Runnable) ((jcallbacks :initform #())))
(JR.defmethod jm_run_0 ((this JAnonymous_org_allbinary_game_canvas_GDInstructionState_2)) (funcall (aref (slot-value this 'jcallbacks) 0) this))

