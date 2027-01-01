;;;; Generated Code Do Not Modify
;;;; package org.allbinary.game.canvas

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

; One generated instruction. Parameter indices follow the original JSON, including code-only slots. 
(defclass GDInstruction (GDInstructionOperands)
  ((f_type :initform nil)
   (f_parameters :initform nil)
   (f_inverted :initform nil)
   (f_channels :initform nil)
   (f_seenSubmissions :initform 0)
   (f_creationBindings :initform nil)
   (f_orbitDefaults :initform nil)
   (f_namedObjects :initform nil)
   (f_dungeonImages :initform nil)
   (f_sliceImages :initform nil)
   (f_recolorImages :initform nil)
   (f_recolorNames :initform nil)
   (f_targetCollision :initform 0)
   (f_maskAnchorX :initform 0.0d0)
   (f_maskAnchorY :initform 0.0d0)
   (f_collisionContext :initform nil)
   (f_createSource :initform nil)
   (f_collisionActionOffset :initform 0)
   (f_choiceBounds :initform nil)
   (f_choiceName :initform nil)
   (f_selectionBoxes :initform nil)
   (f_boxColor :initform 0)
   (f_drawingStyle :initform nil)
   (f_roomView :initform nil)
   (f_initialMotionSetting :initform 0.0d0)
   (f_floodTiles :initform nil)
   (f_bubble :initform nil)
   (f_bubbleText :initform nil)
   (f_bubbleInitial :initform nil)
   (f_resultNode :initform 0)
   (f_saveBindings :initform nil)
   (f_sceneConditionArguments :initform 0)
   (f_noticeDistance :initform 0.0d0)
   (f_noticeSeconds :initform 0.0d0)
   (f_directoryResult :initform nil)
   (f_testerControls :initform nil)
   (f_testerWidth :initform 0)
   (f_testerHeight :initform 0)
   (f_testerSceneWidth :initform 0)
   (f_testerSceneHeight :initform 0)
   (f_absorptionSource :initform 0)
   (f_absorptionTarget :initform 0)
   (f_numberFilters :initform nil)
   (f_stringFilters :initform nil)
   (f_captionFilters :initform nil)
   (f_behaviorExpressions :initform nil)
   (f_behaviorAction :initform nil)
   (f_behaviorDefaults :initform nil)
   (f_accumulatedForce :initform nil)
   (f_healthDefaults :initform nil)
   (f_swipeSeconds :initform 0.0d0)
   (f_swipeDistance :initform 0.0d0)
   (f_pointerFilter :initform nil)
   (f_buttonFilter :initform nil)
   (f_buttonInverted :initform nil)
   (f_originX :initform 0.0d0)
   (f_originY :initform 0.0d0)
   (f_objectSlot :initform 0)
   (f_createdOrbitTarget :initform nil)
   (f_fieldCellWidth :initform 0)
   (f_fieldCellHeight :initform 0)
   (f_newestStackMember :initform nil)
   (f_platformCollisionSelection :initform nil)
   (f_collisionSlot :initform 0)
   (f_iteratedCollisionTarget :initform nil)
   (f_pairSelection :initform nil)
   (f_movingPair :initform nil)
   (f_pairFrame :initform 0)
   (f_previousPairX :initform 0)
   (f_previousPairY :initform 0)
   (f_unlinkOnDelete :initform nil)
   (f_cameraPointer :initform 0)
   (f_previousPointerX :initform 0)
   (f_previousPointerY :initform 0)
   (f_distanceTargets :initform nil)
   (f_spawnTarget :initform nil)
   (f_rayMasks :initform nil)))

(defclass GDInstruction_RayMask (JObject)
  ((f_name :initform nil)
   (f_animation :initform 0)
   (f_polygons :initform nil)))

        
(defun GDInstruction_RayMask.jnew_3 (_name _animation _polygons)
  (declare (ignorable _name _animation _polygons))
  (let ((this (make-instance 'GDInstruction_RayMask)))
    (JR.rememberOuter this)
    (GDInstruction_RayMask.jinit_3 this _name _animation _polygons)
    this))

(defun GDInstruction_RayMask.jinit_3 (this _name _animation _polygons)
  (declare (ignorable this _name _animation _polygons))
        
        
        
  (let ()
    (block jreturn
            (setf (JR.lexicalField this 'f_name) _name)
            (setf (JR.lexicalField this 'f_animation) _animation)
            (setf (JR.lexicalField this 'f_polygons) _polygons)))
  this)


(defvar GDInstruction.jcell_NO_PICK :jnone)
(defun GDInstruction.jstatic_NO_PICK ()
  (when (eq GDInstruction.jcell_NO_PICK :jnone) (setf GDInstruction.jcell_NO_PICK (JR.newArray nil 0)))
  GDInstruction.jcell_NO_PICK)
(defun (setf GDInstruction.jstatic_NO_PICK) (value) (setf GDInstruction.jcell_NO_PICK value))

(defvar GDInstruction.jcell_NO_ORBIT :jnone)
(defun GDInstruction.jstatic_NO_ORBIT ()
  (when (eq GDInstruction.jcell_NO_ORBIT :jnone) (setf GDInstruction.jcell_NO_ORBIT (GDInstructionState_Orbit.jnew_0)))
  GDInstruction.jcell_NO_ORBIT)
(defun (setf GDInstruction.jstatic_NO_ORBIT) (value) (setf GDInstruction.jcell_NO_ORBIT value))

(defvar GDInstruction.jcell_NO_RECOLOR_IMAGES :jnone)
(defun GDInstruction.jstatic_NO_RECOLOR_IMAGES ()
  (when (eq GDInstruction.jcell_NO_RECOLOR_IMAGES :jnone) (setf GDInstruction.jcell_NO_RECOLOR_IMAGES (JR.newArray nil 0 0)))
  GDInstruction.jcell_NO_RECOLOR_IMAGES)
(defun (setf GDInstruction.jstatic_NO_RECOLOR_IMAGES) (value) (setf GDInstruction.jcell_NO_RECOLOR_IMAGES value))

(defvar GDInstruction.jcell_NO_RECOLOR_NAMES :jnone)
(defun GDInstruction.jstatic_NO_RECOLOR_NAMES ()
  (when (eq GDInstruction.jcell_NO_RECOLOR_NAMES :jnone) (setf GDInstruction.jcell_NO_RECOLOR_NAMES (JR.newArray nil 0 0)))
  GDInstruction.jcell_NO_RECOLOR_NAMES)
(defun (setf GDInstruction.jstatic_NO_RECOLOR_NAMES) (value) (setf GDInstruction.jcell_NO_RECOLOR_NAMES value))

(defvar GDInstruction.jcell_NO_SAVE_BINDINGS :jnone)
(defun GDInstruction.jstatic_NO_SAVE_BINDINGS ()
  (when (eq GDInstruction.jcell_NO_SAVE_BINDINGS :jnone) (setf GDInstruction.jcell_NO_SAVE_BINDINGS (GDSceneSave_Definition.jnew_0)))
  GDInstruction.jcell_NO_SAVE_BINDINGS)
(defun (setf GDInstruction.jstatic_NO_SAVE_BINDINGS) (value) (setf GDInstruction.jcell_NO_SAVE_BINDINGS value))

(defvar GDInstruction.jcell_NO_TESTER_CONTROLS :jnone)
(defun GDInstruction.jstatic_NO_TESTER_CONTROLS ()
  (when (eq GDInstruction.jcell_NO_TESTER_CONTROLS :jnone) (setf GDInstruction.jcell_NO_TESTER_CONTROLS (JR.newArray nil 0 0)))
  GDInstruction.jcell_NO_TESTER_CONTROLS)
(defun (setf GDInstruction.jstatic_NO_TESTER_CONTROLS) (value) (setf GDInstruction.jcell_NO_TESTER_CONTROLS value))

(defvar GDInstruction.jcell_NO_DEFAULTS :jnone)
(defun GDInstruction.jstatic_NO_DEFAULTS ()
  (when (eq GDInstruction.jcell_NO_DEFAULTS :jnone) (setf GDInstruction.jcell_NO_DEFAULTS (JR.newArray nil 0)))
  GDInstruction.jcell_NO_DEFAULTS)
(defun (setf GDInstruction.jstatic_NO_DEFAULTS) (value) (setf GDInstruction.jcell_NO_DEFAULTS value))

(defvar GDInstruction.jcell_NO_HEALTH_DEFAULTS :jnone)
(defun GDInstruction.jstatic_NO_HEALTH_DEFAULTS ()
  (when (eq GDInstruction.jcell_NO_HEALTH_DEFAULTS :jnone) (setf GDInstruction.jcell_NO_HEALTH_DEFAULTS (JR.newArray nil 0 0)))
  GDInstruction.jcell_NO_HEALTH_DEFAULTS)
(defun (setf GDInstruction.jstatic_NO_HEALTH_DEFAULTS) (value) (setf GDInstruction.jcell_NO_HEALTH_DEFAULTS value))

(defvar GDInstruction.jcell_NO_CONTACT :jnone)
(defun GDInstruction.jstatic_NO_CONTACT ()
  (when (eq GDInstruction.jcell_NO_CONTACT :jnone) (setf GDInstruction.jcell_NO_CONTACT (JR.tagArray "D" (JR.newArray 0.0d0 0))))
  GDInstruction.jcell_NO_CONTACT)
(defun (setf GDInstruction.jstatic_NO_CONTACT) (value) (setf GDInstruction.jcell_NO_CONTACT value))

(defvar GDInstruction.jcell_BOMB_CELL :jnone)
(defun GDInstruction.jstatic_BOMB_CELL ()
  (when (eq GDInstruction.jcell_BOMB_CELL :jnone) (setf GDInstruction.jcell_BOMB_CELL 48))
  GDInstruction.jcell_BOMB_CELL)
(defun (setf GDInstruction.jstatic_BOMB_CELL) (value) (setf GDInstruction.jcell_BOMB_CELL value))

(defvar GDInstruction.jcell_BOMB_CLEARANCE :jnone)
(defun GDInstruction.jstatic_BOMB_CLEARANCE ()
  (when (eq GDInstruction.jcell_BOMB_CLEARANCE :jnone) (setf GDInstruction.jcell_BOMB_CLEARANCE 59))
  GDInstruction.jcell_BOMB_CLEARANCE)
(defun (setf GDInstruction.jstatic_BOMB_CLEARANCE) (value) (setf GDInstruction.jcell_BOMB_CLEARANCE value))

(defvar GDInstruction.jcell_BOMB_DEPTH :jnone)
(defun GDInstruction.jstatic_BOMB_DEPTH ()
  (when (eq GDInstruction.jcell_BOMB_DEPTH :jnone) (setf GDInstruction.jcell_BOMB_DEPTH 10))
  GDInstruction.jcell_BOMB_DEPTH)
(defun (setf GDInstruction.jstatic_BOMB_DEPTH) (value) (setf GDInstruction.jcell_BOMB_DEPTH value))

(defvar GDInstruction.jcell_NO_MASKS :jnone)
(defun GDInstruction.jstatic_NO_MASKS ()
  (when (eq GDInstruction.jcell_NO_MASKS :jnone) (setf GDInstruction.jcell_NO_MASKS (JR.newArray nil 0)))
  GDInstruction.jcell_NO_MASKS)
(defun (setf GDInstruction.jstatic_NO_MASKS) (value) (setf GDInstruction.jcell_NO_MASKS value))

    
(defun GDInstruction.jnew_6 (_scene _game _channels _type _inverted _parameters)
  (declare (ignorable _scene _game _channels _type _inverted _parameters))
  (let ((this (make-instance 'GDInstruction)))
    (GDInstruction.jinit_6 this _scene _game _channels _type _inverted _parameters)
    this))

(defun GDInstruction.jinit_6 (this _scene _game _channels _type _inverted _parameters)
  (declare (ignorable this _scene _game _channels _type _inverted _parameters))
  (let ()
    (block jreturn
        (progn (JR.superInit "GDInstructionOperands" 2 this _scene _game)
    
    
    
    
    
    (setf (slot-value this 'f_creationBindings) (ArrayList.jnew_0))
    (setf (slot-value this 'f_orbitDefaults) (GDInstruction.jstatic_NO_ORBIT))
    (setf (slot-value this 'f_namedObjects) (HashMap.jnew_0))
    (setf (slot-value this 'f_dungeonImages) (HashMap.jnew_0))
    (setf (slot-value this 'f_sliceImages) (HashMap.jnew_0))
    (setf (slot-value this 'f_recolorImages) (GDInstruction.jstatic_NO_RECOLOR_IMAGES))
    (setf (slot-value this 'f_recolorNames) (GDInstruction.jstatic_NO_RECOLOR_NAMES))
    (setf (slot-value this 'f_targetCollision) (JR.i32 (- 1)))
    
    
    (setf (slot-value this 'f_collisionContext) (GDInstruction.jstatic_NO_PICK))
    (setf (slot-value this 'f_createSource) (GDInstruction.jstatic_NO_PICK))
    (setf (slot-value this 'f_collisionActionOffset) (JR.i32 (- 1)))
    (setf (slot-value this 'f_choiceBounds) (JR.tagArray "I" (JR.newArray 0 0)))
    (setf (slot-value this 'f_choiceName) "")
    (setf (slot-value this 'f_selectionBoxes) (JR.newArray nil 0))
    
    
    
    
    (setf (slot-value this 'f_floodTiles) (JR.newArray nil 0))
    (setf (slot-value this 'f_bubble) (GDChatBubble.jstatic_NONE))
    (setf (slot-value this 'f_bubbleText) (JR.newArray nil 0))
    (setf (slot-value this 'f_bubbleInitial) (JR.newArray nil 0))
    (setf (slot-value this 'f_resultNode) (JR.i32 (- 1)))
    (setf (slot-value this 'f_saveBindings) (GDInstruction.jstatic_NO_SAVE_BINDINGS))
    (setf (slot-value this 'f_sceneConditionArguments) (JR.i32 (- 1)))
    
    
    (setf (slot-value this 'f_directoryResult) "")
    (setf (slot-value this 'f_testerControls) (GDInstruction.jstatic_NO_TESTER_CONTROLS))
    
    
    
    
    (setf (slot-value this 'f_absorptionSource) (JR.i32 (- 1)))
    (setf (slot-value this 'f_absorptionTarget) (JR.i32 (- 1)))
    (setf (slot-value this 'f_numberFilters) (ArrayList.jnew_0))
    (setf (slot-value this 'f_stringFilters) (ArrayList.jnew_0))
    (setf (slot-value this 'f_captionFilters) (ArrayList.jnew_0))
    (setf (slot-value this 'f_behaviorExpressions) (HashMap.jnew_0))
    
    (setf (slot-value this 'f_behaviorDefaults) (GDInstruction.jstatic_NO_DEFAULTS))
    
    (setf (slot-value this 'f_healthDefaults) (GDInstruction.jstatic_NO_HEALTH_DEFAULTS))
    
    
    
    (setf (slot-value this 'f_buttonFilter) "")
    
    
    
    (setf (slot-value this 'f_objectSlot) (JR.i32 (- 1)))
    
    
    
    
    
    (setf (slot-value this 'f_collisionSlot) (JR.i32 (- 1)))
    
    
    
    (setf (slot-value this 'f_pairFrame) (JR.i64 (JR.i32 (- 1))))
    
    
    
    (setf (slot-value this 'f_cameraPointer) (JR.i32 (- 1)))
    
    
    
    (setf (slot-value this 'f_spawnTarget) (JR.newArray nil 1))
    (setf (slot-value this 'f_rayMasks) (GDInstruction.jstatic_NO_MASKS)) nil)
        (setf (JR.lexicalField this 'f_type) _type)
        (if (or (or (or (or (or (equal "DialogueTree::KeyPressed" _type) (equal "DialogueTree::KeyReleased" _type)) (equal "KeyFromTextPressed" _type)) (equal "KeyFromTextReleased" _type)) (equal "AnyKeyPressed" _type)) (equal "AnyKeyReleased" _type))
            (progn
            (GDGameInputProcessor.jm_registerLetterInput_1 _scene)))
        (setf (JR.lexicalField this 'f_inverted) _inverted)
        (setf (JR.lexicalField this 'f_channels) _channels)
        (setf (JR.lexicalField this 'f_parameters) _parameters)))
  this)

    
(unless (fboundp 'jm_isSubmitted_1) (defgeneric jm_isSubmitted_1 (this p1)))
(defmethod jm_isSubmitted_1 ((this GDInstruction) _layer)
  (declare (ignorable this _layer))
  (let (_submissions _submitted)
  (declare (ignorable _submissions _submitted))
    (block jreturn
        (setf _submissions (jm_submissions_1 (GDTextInputFocus.jm_getInstance_0) _layer))
        (setf _submitted (> _submissions (JR.lexicalField this 'f_seenSubmissions)))
        (setf (JR.lexicalField this 'f_seenSubmissions) _submissions)
        (return-from jreturn _submitted))))

    
(unless (fboundp 'jm_withDungeonObject_3) (defgeneric jm_withDungeonObject_3 (this p1 p2 p3)))
(defmethod jm_withDungeonObject_3 ((this GDInstruction) _name _image _binding)
  (declare (ignorable this _name _image _binding))
  (let ()
    (block jreturn
        (jm_put_2 (JR.lexicalField this 'f_dungeonImages) _name _image)
        (return-from jreturn (jm_withNamedObject_2 this _name _binding)))))

    
(unless (fboundp 'jm_withRecolorFrames_1) (defgeneric jm_withRecolorFrames_1 (this p1)))
(defmethod jm_withRecolorFrames_1 ((this GDInstruction) _names)
  (declare (ignorable this _names))
  (let ()
    (block jreturn
        (setf (JR.lexicalField this 'f_recolorNames) _names)
        (return-from jreturn this))))

    
(unless (fboundp 'jm_recolor_1) (defgeneric jm_recolor_1 (this p1)))
(defmethod jm_recolor_1 ((this GDInstruction) _layer)
  (declare (ignorable this _layer))
  (let (_images _names _j _i _from _to)
  (declare (ignorable _images _names _j _i _from _to))
    (block jreturn
        (if (= (length (JR.lexicalField this 'f_recolorImages)) 0)
            (progn
            (if (= (length (JR.lexicalField this 'f_recolorNames)) 0)
                (progn
                (JR.throw (JR.newException "IllegalStateException" (JR.concat "Missing Recolorizer frames " (JR.str (slot-value (slot-value _layer 'f_gdObject) 'f_name)))))))
            (setf _images (JR.newArray nil (length (JR.lexicalField this 'f_recolorNames))))
            (progn
                (setf _i 0)
                (block jbreak (loop while (< _i (length (JR.lexicalField this 'f_recolorNames))) do
                    (block jcontinue
                (setf _names (aref (JR.lexicalField this 'f_recolorNames) _i))
                (if (= (length _names) 0)
                    (progn
                    (JR.throw (JR.newException "IllegalStateException" (JR.concat "Empty Recolorizer animation " (JR.str _i))))))
                (setf (aref _images _i) (JR.newArray nil (length _names)))
                (progn
                    (setf _j 0)
                    (block jbreak (loop while (< _j (length _names)) do
                        (block jcontinue
                    (setf (aref (aref _images _i) _j) (aref (jm_worldImage_1 (JR.lexicalField this 'f_state) (aref _names _j)) 0)))
                        (setf _j (JR.i32 (+ _j 1)))))))
                    (setf _i (JR.i32 (+ _i 1))))))
            (setf (JR.lexicalField this 'f_recolorImages) _images)))
        (setf _from (GDInstruction.jm_tintColor_1 (jm_s_1 this 2)))
        (setf _to (if (JR.contains (jm_p_1 this 3) "RandomColor::") (jm_Random_1 (JR.lexicalField this 'f_util) #xffffff) (GDInstruction.jm_tintColor_1 (jm_s_1 this 3))))
        (setf (slot-value _layer 'f_recolorizer) (GDRecolorizer.jnew_3 (slot-value _layer 'f_recolorizer) (JR.lexicalField this 'f_recolorImages) (let ((*JR.enclosingInstance* this)) (GDRecolorizer_Rule.jnew_5 _from _to (jm_n_1 this 4) (jm_n_1 this 5) (jm_n_1 this 6))))))))

    
(unless (fboundp 'jm_withSliceSource_2) (defgeneric jm_withSliceSource_2 (this p1 p2)))
(defmethod jm_withSliceSource_2 ((this GDInstruction) _name _resource)
  (declare (ignorable this _name _resource))
  (let ()
    (block jreturn
        (jm_put_2 (JR.lexicalField this 'f_sliceImages) _name _resource)
        (return-from jreturn this))))

    
(unless (fboundp 'jm_sliceObjects_1) (defgeneric jm_sliceObjects_1 (this p1)))
(defmethod jm_sliceObjects_1 ((this GDInstruction) _picked)
  (declare (ignorable this _picked))
  (let (_factory _source _path _image _width _height _columns _rows _dx _dy _pixels _surface _created _h _scan _w _pixel _part _x _y)
  (declare (ignorable _factory _source _path _image _width _height _columns _rows _dx _dy _pixels _surface _created _h _scan _w _pixel _part _x _y))
    (block jreturn
        (setf _factory (jm_get_1 (JR.lexicalField this 'f_namedObjects) (jm_p_1 this 2)))
        (if (null _factory)
            (progn
            (return-from jreturn nil)))
        (jm_collect_2 this (jm_p_1 this 1) (JR.lexicalField this 'f_selection))
        (if (jm_isEmpty_0 (JR.lexicalField this 'f_selection))
            (progn
            (return-from jreturn nil)))
        (setf _source (jm_sourceLayer_1 this (JR.lexicalField this 'f_selection)))
        (if (or (null _source) (not (jm_isVisible_0 _source)))
            (progn
            (return-from jreturn nil)))
        (setf _path (jm_get_1 (JR.lexicalField this 'f_sliceImages) (slot-value (slot-value _source 'f_gdObject) 'f_name)))
        (if (or (null _path) (= (length _path) 0))
            (progn
            (return-from jreturn nil)))
        (setf _image (GDWorldImage.jm_load_1 _path))
        (setf _width (slot-value (slot-value _source 'f_gdObject) 'f_width))
        (setf _height (slot-value (slot-value _source 'f_gdObject) 'f_height))
        (setf _columns (max 1 (JR.i32 (jm_n_1 this 3))))
        (setf _rows (max 1 (JR.i32 (jm_n_1 this (if (= (length (jm_p_1 this 6)) 0) 4 6)))))
        (setf _dx (max 1 (JR.round (/ (coerce _width 'single-float) (coerce _columns 'single-float)))))
        (setf _dy (max 1 (JR.round (/ (coerce _height 'single-float) (coerce _rows 'single-float)))))
        (setf _pixels (JR.tagArray "I" (JR.newArray 0 (JR.i32 (* (jm_getWidth_0 _image) (jm_getHeight_0 _image))))))
        (jm_getRGB_7 _image _pixels 0 (jm_getWidth_0 _image) 0 0 (jm_getWidth_0 _image) (jm_getHeight_0 _image))
        (setf _surface (vector (GDWorldImage.jnew_1 (Image.jm_createRGBImage_4 (vector (JR.i32 #xffffffff)) 1 1 t))))
        (setf _created nil)
        (progn
            (setf _y 0)
            (block jbreak (loop while (< _y _height) do
                (block jcontinue
            (setf _h (min (JR.i32 (- _height _y)) _dy))
            (setf _scan (JR.i32 (* (JR.idiv (JR.i32 (* (JR.i32 (+ _y (JR.idiv _h 2))) (jm_getHeight_0 _image))) _height) (jm_getWidth_0 _image))))
            (progn
                (setf _x 0)
                (block jbreak (loop while (< _x _width) do
                    (block jcontinue
                (setf _w (min (JR.i32 (- _width _x)) _dx))
                (setf _pixel (aref _pixels (JR.i32 (+ _scan (JR.idiv (JR.i32 (* (JR.i32 (+ _x (JR.idiv _w 2))) (jm_getWidth_0 _image))) _width)))))
                (if (= (JR.urshift _pixel 24) 0)
                    (progn
                    (return-from jcontinue)))
                (setf _part (jm_create_4 _factory (JR.lexicalField this 'f_state) (JR.i32 (+ (jm_X_0 (slot-value _source 'f_gdObject)) _x)) (JR.i32 (+ (jm_Y_0 (slot-value _source 'f_gdObject)) _y)) (slot-value (slot-value _source 'f_gdObject) 'f_gdLayerName)))
                (jm_updateSize_2 (slot-value _part 'f_gdObject) _w _h)
                (jm_updateSize_0 _part)
                (setf (slot-value _part 'f_worldImage) _surface)
                (setf (slot-value (slot-value _part 'f_gdObject) 'f_basicColor) (jm_createTint_1 (JR.lexicalField this 'f_util) _pixel))
                (jm_setBasicColor_1 _part (slot-value (slot-value _part 'f_gdObject) 'f_basicColor))
                (jm_add_1 (slot-value _part 'f_linkedGDGameLayerList) _source)
                (jm_add_1 (slot-value _source 'f_linkedGDGameLayerList) _part)
                (jm_pick_2 this _picked _part)
                (setf _created t))
                    (setf _x (JR.i32 (+ _x _dx)))))))
                (setf _y (JR.i32 (+ _y _dy))))))
        (return-from jreturn _created))))

    
(unless (fboundp 'jm_withNamedObject_2) (defgeneric jm_withNamedObject_2 (this p1 p2)))
(defmethod jm_withNamedObject_2 ((this GDInstruction) _name _binding)
  (declare (ignorable this _name _binding))
  (let ()
    (block jreturn
        (jm_put_2 (JR.lexicalField this 'f_namedObjects) _name _binding)
        (return-from jreturn this))))

    
(unless (fboundp 'jm_withMaskAnchor_2) (defgeneric jm_withMaskAnchor_2 (this p1 p2)))
(defmethod jm_withMaskAnchor_2 ((this GDInstruction) _x _y)
  (declare (ignorable this _x _y))
  (let ()
    (block jreturn
        (setf (JR.lexicalField this 'f_maskAnchorX) _x)
        (setf (JR.lexicalField this 'f_maskAnchorY) _y)
        (return-from jreturn this))))

    
(unless (fboundp 'jm_withCreateSource_1) (defgeneric jm_withCreateSource_1 (this p1)))
(defmethod jm_withCreateSource_1 ((this GDInstruction) _context)
  (declare (ignorable this _context))
  (let ()
    (block jreturn
        (setf (JR.lexicalField this 'f_createSource) _context)
        (return-from jreturn this))))

    
(unless (fboundp 'jm_withCollisionActionContext_2) (defgeneric jm_withCollisionActionContext_2 (this p1 p2)))
(defmethod jm_withCollisionActionContext_2 ((this GDInstruction) _context _secondOffset)
  (declare (ignorable this _context _secondOffset))
  (let ()
    (block jreturn
        (setf (JR.lexicalField this 'f_collisionContext) _context)
        (setf (JR.lexicalField this 'f_collisionActionOffset) _secondOffset)
        (return-from jreturn this))))

    
(unless (fboundp 'jm_withCollisionTargets_2) (defgeneric jm_withCollisionTargets_2 (this p1 p2)))
(defmethod jm_withCollisionTargets_2 ((this GDInstruction) _node _context)
  (declare (ignorable this _node _context))
  (let ()
    (block jreturn
        (setf (JR.lexicalField this 'f_targetCollision) _node)
        (setf (JR.lexicalField this 'f_collisionContext) _context)
        (return-from jreturn this))))

    
(unless (fboundp 'jm_withChoices_2) (defgeneric jm_withChoices_2 (this p1 p2)))
(defmethod jm_withChoices_2 ((this GDInstruction) _name _bounds)
  (declare (ignorable this _name _bounds))
  (let ()
    (block jreturn
        (setf (JR.lexicalField this 'f_choiceName) _name)
        (setf (JR.lexicalField this 'f_choiceBounds) _bounds)
        (return-from jreturn this))))

    
(unless (fboundp 'jm_withDrawingStyle_0) (defgeneric jm_withDrawingStyle_0 (this)))
(defmethod jm_withDrawingStyle_0 ((this GDInstruction))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (setf (JR.lexicalField this 'f_drawingStyle) t)
        (return-from jreturn this))))

    
(unless (fboundp 'jm_withSelectionBox_2) (defgeneric jm_withSelectionBox_2 (this p1 p2)))
(defmethod jm_withSelectionBox_2 ((this GDInstruction) _binding _color)
  (declare (ignorable this _binding _color))
  (let ()
    (block jreturn
        (setf (JR.lexicalField this 'f_selectionBoxes) (vector _binding))
        (setf (JR.lexicalField this 'f_boxColor) _color)
        (return-from jreturn this))))

    
(unless (fboundp 'jm_gridCell_0) (defgeneric jm_gridCell_0 (this)))
(defmethod jm_gridCell_0 ((this GDInstruction))
  (declare (ignorable this))
  (let (_snap _remove _cursorIndex _maps _map _cursor _cell)
  (declare (ignorable _snap _remove _cursorIndex _maps _map _cursor _cell))
    (block jreturn
        (setf _snap (equal (JR.lexicalField this 'f_type) "TileMapTools::SnapOnTile"))
        (setf _remove (equal (JR.lexicalField this 'f_type) "TileMapTools::RemoveTileAtObject"))
        (setf _cursorIndex (if (or _snap _remove) 1 3))
        (jm_collect_2 this (jm_p_1 this _cursorIndex) (JR.lexicalField this 'f_selection))
        (setf _maps (ArrayList.jnew_0))
        (jm_collect_2 this (jm_p_1 this (JR.i32 (+ _cursorIndex 1))) _maps)
        (if (or (jm_isEmpty_0 _maps) (jm_isEmpty_0 (JR.lexicalField this 'f_selection)))
            (progn
            (return-from jreturn nil)))
        (setf _map (jm_get_1 _maps 0))
        (setf _cursor (jm_sourceLayer_1 this (JR.lexicalField this 'f_selection)))
        (setf _cell (jm_at_2 (slot-value _map 'f_grid) _map _cursor))
        (if _snap
            (progn
            (jm_snap_3 (slot-value _map 'f_grid) _map _cursor _cell))
            (if _remove
            (progn
            (jm_set_3 (slot-value _map 'f_grid) _map _cell (JR.i32 (- 1))))
            (if (equal (JR.lexicalField this 'f_type) "TileMapTools::TileIdAtObject")
            (progn
            (return-from jreturn (not (eq (JR.lexicalField this 'f_inverted) (and (>= _cell 0) (jm_matches_2 this (jm_id_1 (slot-value _map 'f_grid) _cell) 1))))))
            (progn
            (jm_set_3 (slot-value _map 'f_grid) _map _cell (JR.i32 (jm_adjusted_2 this (jm_id_1 (slot-value _map 'f_grid) _cell) 1)))))))
        (return-from jreturn t))))

    
(unless (fboundp 'jm_withMotionSetting_1) (defgeneric jm_withMotionSetting_1 (this p1)))
(defmethod jm_withMotionSetting_1 ((this GDInstruction) _initial)
  (declare (ignorable this _initial))
  (let ()
    (block jreturn
        (setf (JR.lexicalField this 'f_initialMotionSetting) _initial)
        (return-from jreturn this))))

    
(unless (fboundp 'jm_withRoomView_0) (defgeneric jm_withRoomView_0 (this)))
(defmethod jm_withRoomView_0 ((this GDInstruction))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (setf (JR.lexicalField this 'f_roomView) t)
        (return-from jreturn this))))

    
(unless (fboundp 'jm_withFloodTiles_1) (defgeneric jm_withFloodTiles_1 (this p1)))
(defmethod jm_withFloodTiles_1 ((this GDInstruction) _tiles)
  (declare (ignorable this _tiles))
  (let ()
    (block jreturn
        (setf (JR.lexicalField this 'f_floodTiles) (vector _tiles))
        (return-from jreturn this))))

    
(unless (fboundp 'jm_withBubbleText_2) (defgeneric jm_withBubbleText_2 (this p1 p2)))
(defmethod jm_withBubbleText_2 ((this GDInstruction) _binding _initial)
  (declare (ignorable this _binding _initial))
  (let (_count _labels _initialValues)
  (declare (ignorable _count _labels _initialValues))
    (block jreturn
        (setf _count (length (JR.lexicalField this 'f_bubbleText)))
        (setf _labels (JR.newArray nil (JR.i32 (+ _count 1))))
        (setf _initialValues (JR.newArray nil (JR.i32 (+ _count 1))))
        (JR.arraycopy (JR.lexicalField this 'f_bubbleText) 0 _labels 0 _count)
        (JR.arraycopy (JR.lexicalField this 'f_bubbleInitial) 0 _initialValues 0 _count)
        (setf (aref _labels _count) _binding)
        (setf (aref _initialValues _count) _initial)
        (setf (JR.lexicalField this 'f_bubbleText) _labels)
        (setf (JR.lexicalField this 'f_bubbleInitial) _initialValues)
        (return-from jreturn this))))

    
(unless (fboundp 'jm_withBubbleColor_2) (defgeneric jm_withBubbleColor_2 (this p1 p2)))
(defmethod jm_withBubbleColor_2 ((this GDInstruction) _background _tag)
  (declare (ignorable this _background _tag))
  (let ()
    (block jreturn
        (setf (JR.lexicalField this 'f_bubble) (GDChatBubble.jnew_2 _background _tag))
        (return-from jreturn this))))

    
(unless (fboundp 'jm_bubbleString_1) (defgeneric jm_bubbleString_1 (this p1)))
(defmethod jm_bubbleString_1 ((this GDInstruction) _index)
  (declare (ignorable this _index))
  (let (_label _layer)
  (declare (ignorable _label _layer))
    (block jreturn
        (if (>= _index (length (JR.lexicalField this 'f_bubbleText)))
            (progn
            (return-from jreturn "")))
        (setf _label (aref (JR.lexicalField this 'f_bubbleText) _index))
        (if (= (jm_size_0 (slot-value _label 'f_instances)) 0)
            (progn
            (setf _layer (jm_create_4 _label (JR.lexicalField this 'f_state) 0 0 (jm_s_1 this 5)))
            (jm_setText_1 _layer (aref (JR.lexicalField this 'f_bubbleInitial) _index))))
        (setf _layer (jm_get_1 (slot-value _label 'f_instances) 0))
        (if (= _index 0)
            (progn
            (setf (slot-value _layer 'f_chatBubble) (JR.lexicalField this 'f_bubble)))
            (progn
            (jm_nameLayer_1 (JR.lexicalField this 'f_bubble) _layer)
            (jm_setX_1 (slot-value _layer 'f_gdObject) (JR.i32 (- (JR.i32 (- (slot-value (slot-value _layer 'f_gdObject) 'f_width))) 32)))
            (jm_updatePosition_0 _layer)))
        (return-from jreturn (jm_Text_0 _layer)))))

    
(unless (fboundp 'jm_withSatellite_1) (defgeneric jm_withSatellite_1 (this p1)))
(defmethod jm_withSatellite_1 ((this GDInstruction) _binding)
  (declare (ignorable this _binding))
  (let ()
    (block jreturn
        (jm_add_1 (JR.lexicalField this 'f_creationBindings) _binding)
        (return-from jreturn this))))

    
(unless (fboundp 'jm_withOrbit_8) (defgeneric jm_withOrbit_8 (this p1 p2 p3 p4 p5 p6 p7 p8)))
(defmethod jm_withOrbit_8 ((this GDInstruction) _quantity _speed _radiusX _radiusY _spin _offset _depth _fillGap)
  (declare (ignorable this _quantity _speed _radiusX _radiusY _spin _offset _depth _fillGap))
  (let (_defaults)
  (declare (ignorable _defaults))
    (block jreturn
        (setf _defaults (let ((*JR.enclosingInstance* this)) (GDInstructionState_Orbit.jnew_0)))
        (setf (slot-value _defaults 'f_quantity) _quantity)
        (setf (slot-value _defaults 'f_speed) _speed)
        (setf (slot-value _defaults 'f_radiusX) _radiusX)
        (setf (slot-value _defaults 'f_radiusY) _radiusY)
        (setf (slot-value _defaults 'f_spin) _spin)
        (setf (slot-value _defaults 'f_angle) _offset)
        (setf (slot-value _defaults 'f_depth) (JR.i32 _depth))
        (setf (slot-value _defaults 'f_fillGap) _fillGap)
        (setf (JR.lexicalField this 'f_orbitDefaults) _defaults)
        (return-from jreturn this))))

    
(unless (fboundp 'jm_orbit_1) (defgeneric jm_orbit_1 (this p1)))
(defmethod jm_orbit_1 ((this GDInstruction) _layer)
  (declare (ignorable this _layer))
  (let (_behaviors _name _defaults _initial _orbit)
  (declare (ignorable _behaviors _name _defaults _initial _orbit))
    (block jreturn
        (if (not (jm_containsKey_1 (slot-value (JR.lexicalField this 'f_state) 'f_orbits) _layer))
            (progn
            (jm_put_2 (slot-value (JR.lexicalField this 'f_state) 'f_orbits) _layer (HashMap.jnew_0))))
        (setf _behaviors (jm_get_1 (slot-value (JR.lexicalField this 'f_state) 'f_orbits) _layer))
        (setf _name (jm_p_1 this 1))
        (if (not (jm_containsKey_1 _behaviors _name))
            (progn
            (setf _defaults (JR.lexicalField this 'f_orbitDefaults))
            (setf _initial (let ((*JR.enclosingInstance* this)) (GDInstructionState_Orbit.jnew_0)))
            (setf (slot-value _initial 'f_quantity) (slot-value _defaults 'f_quantity))
            (setf (slot-value _initial 'f_speed) (slot-value _defaults 'f_speed))
            (setf (slot-value _initial 'f_radiusX) (slot-value _defaults 'f_radiusX))
            (setf (slot-value _initial 'f_radiusY) (slot-value _defaults 'f_radiusY))
            (setf (slot-value _initial 'f_spin) (slot-value _defaults 'f_spin))
            (setf (slot-value _initial 'f_angle) (slot-value _defaults 'f_angle))
            (setf (slot-value _initial 'f_depth) (slot-value _defaults 'f_depth))
            (setf (slot-value _initial 'f_fillGap) (slot-value _defaults 'f_fillGap))
            (jm_put_2 _behaviors _name _initial)))
        (setf _orbit (jm_get_1 _behaviors _name))
        (let ((jswitch (JR.substring (JR.lexicalField this 'f_type) (JR.i32 (+ (JR.lastIndexOf (JR.lexicalField this 'f_type) "::") 2)))))
            (cond
                ((or (equal jswitch "SetRadiusX"))
                (setf (slot-value _orbit 'f_radiusX) (jm_adjusted_2 this (slot-value _orbit 'f_radiusX) 2))
                nil)
                ((or (equal jswitch "SetRadiusY"))
                (setf (slot-value _orbit 'f_radiusY) (jm_adjusted_2 this (slot-value _orbit 'f_radiusY) 2))
                nil)
                ((or (equal jswitch "SetQuantity"))
                (setf (slot-value _orbit 'f_quantity) (jm_adjusted_2 this (slot-value _orbit 'f_quantity) 2))
                nil)
                ((or (equal jswitch "SetOrbitAngularSpeed"))
                (setf (slot-value _orbit 'f_speed) (jm_adjusted_2 this (slot-value _orbit 'f_speed) 2))
                nil)
                ((or (equal jswitch "SetSpiningSpeed"))
                (setf (slot-value _orbit 'f_spin) (jm_adjusted_2 this (slot-value _orbit 'f_spin) 2))
                nil)
                ((or (equal jswitch "AnimateOrbitingObjects"))
                (if (not (jm_isEmpty_0 (JR.lexicalField this 'f_creationBindings)))
                    (progn
                    (jm_animate_4 _orbit (JR.lexicalField this 'f_state) _layer (jm_get_1 (JR.lexicalField this 'f_creationBindings) 0) (jm_TimeDelta_0 (JR.lexicalField this 'f_util)))))
                nil)
                (t
                (JR.throw (JR.newException "IllegalArgumentException" (JR.lexicalField this 'f_type)))))))))

    
(unless (fboundp 'jm_withJoystick_1) (defgeneric jm_withJoystick_1 (this p1)))
(defmethod jm_withJoystick_1 ((this GDInstruction) _binding)
  (declare (ignorable this _binding))
  (let ()
    (block jreturn
        (jm_add_1 (JR.lexicalField this 'f_creationBindings) _binding)
        (return-from jreturn this))))

    
(unless (fboundp 'jm_withPoint_2) (defgeneric jm_withPoint_2 (this p1 p2)))
(defmethod jm_withPoint_2 ((this GDInstruction) _x _y)
  (declare (ignorable this _x _y))
  (let ()
    (block jreturn
        (setf (JR.lexicalField this 'f_pointOffsetX) _x)
        (setf (JR.lexicalField this 'f_pointOffsetY) _y)
        (return-from jreturn this))))

    
(unless (fboundp 'jm_withInstanceFilters_2) (defgeneric jm_withInstanceFilters_2 (this p1 p2)))
(defmethod jm_withInstanceFilters_2 ((this GDInstruction) _outputNode _inputs)
  (declare (ignorable this _outputNode _inputs))
  (let (_combined)
  (declare (ignorable _combined))
    (block jreturn
        (if (>= _outputNode 0)
            (progn
            (setf (JR.lexicalField this 'f_resultNode) _outputNode)))
        (if (= (length (JR.lexicalField this 'f_instanceFilters)) 0)
            (progn
            (setf (JR.lexicalField this 'f_instanceFilters) _inputs))
            (if (> (length _inputs) 0)
            (progn
            (setf _combined (JR.tagArray "I" (JR.newArray 0 (JR.i32 (+ (length (JR.lexicalField this 'f_instanceFilters)) (length _inputs))))))
            (JR.arraycopy (JR.lexicalField this 'f_instanceFilters) 0 _combined 0 (length (JR.lexicalField this 'f_instanceFilters)))
            (JR.arraycopy _inputs 0 _combined (length (JR.lexicalField this 'f_instanceFilters)) (length _inputs))
            (setf (JR.lexicalField this 'f_instanceFilters) _combined))))
        (return-from jreturn this))))

    
(unless (fboundp 'jm_withPositionFilter_5) (defgeneric jm_withPositionFilter_5 (this p1 p2 p3 p4 p5)))
(defmethod jm_withPositionFilter_5 ((this GDInstruction) _target _horizontal _op _threshold _inverted)
  (declare (ignorable this _target _horizontal _op _threshold _inverted))
  (let ()
    (block jreturn
        (jm_addPositionFilter_5 this _target _horizontal _op _threshold _inverted)
        (return-from jreturn this))))

    
(unless (fboundp 'jm_parameterCount_0) (defgeneric jm_parameterCount_0 (this)))
(defmethod jm_parameterCount_0 ((this GDInstruction))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (length (JR.lexicalField this 'f_parameters))))))

    
(unless (fboundp 'jm_p_1) (defgeneric jm_p_1 (this p1)))
(defmethod jm_p_1 ((this GDInstruction) _index)
  (declare (ignorable this _index))
  (let (_value)
  (declare (ignorable _value))
    (block jreturn
        (setf _value (if (< _index (length (JR.lexicalField this 'f_parameters))) (aref (JR.lexicalField this 'f_parameters) _index) ""))
        (if (and (= (length _value) 0) (< _index (length (JR.lexicalField this 'f_behaviorDefaults))))
            (progn
            (return-from jreturn (aref (JR.lexicalField this 'f_behaviorDefaults) _index))))
        (return-from jreturn _value))))

    
(unless (fboundp 'jm_n_1) (defgeneric jm_n_1 (this p1)))
(defmethod jm_n_1 ((this GDInstruction) _index)
  (declare (ignorable this _index))
  (let ()
    (block jreturn
        (return-from jreturn (jm_number_1 this (jm_p_1 this _index))))))

    
(unless (fboundp 'jm_s_1) (defgeneric jm_s_1 (this p1)))
(defmethod jm_s_1 ((this GDInstruction) _index)
  (declare (ignorable this _index))
  (let (_expression _comma _source _path _layers _anyType _wrapper _encoded)
  (declare (ignorable _expression _comma _source _path _layers _anyType _wrapper _encoded))
    (block jreturn
        (setf _expression (jm_p_1 this _index))
        (if (and (or (JR.startsWith _expression "ObjectVarToJSON(") (JR.startsWith _expression "this.gdUtil.ObjectVarToJSON(")) (JR.endsWith _expression ")"))
            (progn
            (setf _comma (JR.indexOf _expression (char-code #\,)))
            (if (> _comma 0)
                (progn
                (setf _source (jm_structurePath_1 this (JR.substring _expression (JR.i32 (+ (JR.indexOf _expression (char-code #\()) 1)) _comma)))
                (setf _path (jm_structurePath_1 this (JR.substring _expression (JR.i32 (+ _comma 1)) (JR.i32 (- (length _expression) 1)))))
                (setf _layers (ArrayList.jnew_0))
                (jm_collect_2 this _source _layers)
                (if (jm_isEmpty_0 _layers)
                    (progn
                    (return-from jreturn "")))
                (setf _anyType (slot-value (jm_sourceLayer_1 this _layers) 'f_gdObject))
                (if (not (jm_has_2 (JR.lexicalField this 'f_variables) _anyType _path))
                    (progn
                    (return-from jreturn "")))
                (setf _wrapper (JSONArray.jnew_0))
                (jm_put_1 _wrapper (jm_storageJson_1 this (jm_get_2 (JR.lexicalField this 'f_variables) _anyType _path)))
                (setf _encoded (jm_toString_0 _wrapper))
                (return-from jreturn (JR.substring _encoded 1 (JR.i32 (- (length _encoded) 1))))))))
        (if (and (or (JR.startsWith _expression "GlobalVarToJSON(") (JR.startsWith _expression "this.gdUtil.GlobalVarToJSON(")) (JR.endsWith _expression ")"))
            (progn
            (setf _path (jm_structurePath_1 this (JR.substring _expression (JR.i32 (+ (JR.indexOf _expression (char-code #\()) 1)) (JR.i32 (- (length _expression) 1)))))
            (return-from jreturn (if (jm_has_2 (JR.lexicalField this 'f_variables) (JR.lexicalField this 'f_game) _path) (GDInstructionOperands.jm_stringValue_1 (jm_storageJson_1 this (jm_get_2 (JR.lexicalField this 'f_variables) (JR.lexicalField this 'f_game) _path))) ""))))
        (return-from jreturn (jm_text_1 this _expression)))))

    
(unless (fboundp 'jm_executeAwaited_1) (defgeneric jm_executeAwaited_1 (this p1)))
(defmethod jm_executeAwaited_1 ((this GDInstruction) _continuation)
  (declare (ignorable this _continuation))
  (let ()
    (block jreturn
        (jm_request_7 (JR.lexicalField this 'f_state) (jm_s_1 this 0) (jm_s_1 this 1) (jm_s_1 this 2) (jm_s_1 this 3) (jm_p_1 this 4) (jm_p_1 this 5) _continuation)
        (return-from jreturn t))))

    
(unless (fboundp 'jm_execute_0) (defgeneric jm_execute_0 (this)))
(defmethod jm_execute_0 ((this GDInstruction))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (jm_execute_2 this (JR.i32 (- 1)) (GDInstruction.jstatic_NO_PICK))))))

    
(unless (fboundp 'jm_executeIndex_1) (defgeneric jm_executeIndex_1 (this p1)))
(defmethod jm_executeIndex_1 ((this GDInstruction) _index)
  (declare (ignorable this _index))
  (let ()
    (block jreturn
        (return-from jreturn (jm_execute_2 this _index (GDInstruction.jstatic_NO_PICK))))))

    
(unless (fboundp 'jm_executePicked_1) (defgeneric jm_executePicked_1 (this p1)))
(defmethod jm_executePicked_1 ((this GDInstruction) _picked)
  (declare (ignorable this _picked))
  (let ()
    (block jreturn
        (return-from jreturn (jm_execute_2 this (JR.i32 (- 1)) _picked)))))

    
(unless (fboundp 'jm_executeLinkSource_2) (defgeneric jm_executeLinkSource_2 (this p1 p2)))
(defmethod jm_executeLinkSource_2 ((this GDInstruction) _picked _slot)
  (declare (ignorable this _picked _slot))
  (let ()
    (block jreturn
        (if (or (or (or (< _slot 0) (>= _slot (length _picked))) (null (aref _picked _slot))) (jm_isDestroyed_0 (aref _picked _slot)))
            (progn
            (return-from jreturn nil)))
        (return-from jreturn (jm_execute_2 this (JR.i32 (- 1)) (vector (aref _picked _slot)))))))

    
(unless (fboundp 'jm_linkCreated_2) (defgeneric jm_linkCreated_2 (this p1 p2)))
(defmethod jm_linkCreated_2 ((this GDInstruction) _created _source)
  (declare (ignorable this _created _source))
  (let ()
    (block jreturn
        (if (or (or (or (null _created) (null _source)) (jm_isDestroyed_0 _created)) (jm_isDestroyed_0 _source))
            (progn
            (return-from jreturn nil)))
        (GDInstruction.jm_link_2 _created _source)
        (return-from jreturn t))))

    
(unless (fboundp 'jm_scaleCreatedText_1) (defgeneric jm_scaleCreatedText_1 (this p1)))
(defmethod jm_scaleCreatedText_1 ((this GDInstruction) _created)
  (declare (ignorable this _created))
  (let (_layer)
  (declare (ignorable _layer))
    (block jreturn
        (setf (JR.lexicalField this 'f_context) (GDInstruction.jstatic_NO_PICK))
        (jm_clear_0 (JR.lexicalField this 'f_selection))
        (let* ((jitems _created) (jcursor (unless (vectorp jitems) (jm_iterator_0 jitems))) (joffset 0))
        (block jbreak (loop while (if jcursor (jm_hasNext_0 jcursor) (< joffset (length jitems))) do (let ((_layer (if jcursor (jm_next_0 jcursor) (prog1 (aref jitems joffset) (incf joffset)))))
                (block jcontinue
            (if (and (not (null _layer)) (not (jm_isDestroyed_0 _layer)))
                (progn
                (jm_add_1 (JR.lexicalField this 'f_selection) _layer))))))))
        (progn
            (setf (JR.lexicalField this 'f_selected) 0)
            (block jbreak (loop while (< (JR.lexicalField this 'f_selected) (jm_size_0 (JR.lexicalField this 'f_selection))) do
                (block jcontinue
            (jm_change_1 this (jm_get_1 (JR.lexicalField this 'f_selection) (JR.lexicalField this 'f_selected))))
                (setf (JR.lexicalField this 'f_selected) (JR.i32 (+ (JR.lexicalField this 'f_selected) 1))))))
        (return-from jreturn (not (jm_isEmpty_0 (JR.lexicalField this 'f_selection)))))))

    
(unless (fboundp 'jm_executeExtension_5) (defgeneric jm_executeExtension_5 (this p1 p2 p3 p4 p5)))
(defmethod jm_executeExtension_5 ((this GDInstruction) _names _objects _ints _longs _floats)
  (declare (ignorable this _names _objects _ints _longs _floats))
  (let (_first _argument _length _copy _i)
  (declare (ignorable _first _argument _length _copy _i))
    (block jreturn
        (jm_clear_0 (JR.lexicalField this 'f_arguments))
        (setf _first (if (and (> (length _names) 0) (jm_isEmpty_0 (aref _names 0))) 1 0))
        (if (equal (JR.lexicalField this 'f_type) "BuiltinAsync::ResolveAsyncEventsFunction")
            (progn
            (if (and (and (and (= _first 1) (not (null _objects))) (> (length _objects) 0)) (typep (aref _objects 0) 'Runnable))
                (progn
                (jm_run_0 (aref _objects 0))))
            (return-from jreturn t)))
        (progn
            (setf _i _first)
            (block jbreak (loop while (< _i (length _names)) do
                (block jcontinue
            (if (and (and (not (null _objects)) (< _i (length _objects))) (not (null (aref _objects _i))))
                (progn
                (setf _argument (aref _objects _i))
                (if (and (equal (JR.lexicalField this 'f_type) "CopyArgumentToVariable2") (jm_isArray_0 (JR.className _argument)))
                    (progn
                    (setf _length (Array.jm_getLength_1 _argument))
                    (setf _copy (Array.jm_newInstance_2 (jm_getComponentType_0 (JR.className _argument)) _length))
                    (JR.arraycopy _argument 0 _copy 0 _length)
                    (jm_put_2 (JR.lexicalField this 'f_arguments) (aref _names _i) _copy))
                    (progn
                    (jm_put_2 (JR.lexicalField this 'f_arguments) (aref _names _i) _argument))))
                (if (and (not (null _ints)) (< _i (length _ints)))
                (progn
                (jm_put_2 (JR.lexicalField this 'f_arguments) (aref _names _i) (aref _ints _i)))
                (if (and (not (null _floats)) (< _i (length _floats)))
                (progn
                (jm_put_2 (JR.lexicalField this 'f_arguments) (aref _names _i) (aref _floats _i)))
                (if (and (not (null _longs)) (< _i (length _longs)))
                (progn
                (jm_put_2 (JR.lexicalField this 'f_arguments) (aref _names _i) (aref _longs _i))))))))
                (setf _i (JR.i32 (+ _i 1))))))
        (return-from jreturn (jm_execute_0 this)))))

    
(unless (fboundp 'jm_storagePicked_2) (defgeneric jm_storagePicked_2 (this p1 p2)))
(defmethod jm_storagePicked_2 ((this GDInstruction) _client _layers)
  (declare (ignorable this _client _layers))
  (let ()
    (block jreturn
        (setf (JR.lexicalField this 'f_context) _layers)
        (unwind-protect (progn
            (return-from jreturn (jm_storage_1 this _client)))
            (progn
            (setf (JR.lexicalField this 'f_context) (GDInstruction.jstatic_NO_PICK)))))))

    
(unless (fboundp 'jm_storageExists_1) (defgeneric jm_storageExists_1 (this p1)))
(defmethod jm_storageExists_1 ((this GDInstruction) _client)
  (declare (ignorable this _client))
  (let ()
    (block jreturn
        (return-from jreturn (jm_storagePicked_2 this _client (GDInstruction.jstatic_NO_PICK))))))

    
(unless (fboundp 'jm_withSavedVariable_2) (defgeneric jm_withSavedVariable_2 (this p1 p2)))
(defmethod jm_withSavedVariable_2 ((this GDInstruction) _name _global)
  (declare (ignorable this _name _global))
  (let ()
    (block jreturn
        (if (eq (JR.lexicalField this 'f_saveBindings) (GDInstruction.jstatic_NO_SAVE_BINDINGS))
            (progn
            (setf (JR.lexicalField this 'f_saveBindings) (let ((*JR.enclosingInstance* this)) (GDSceneSave_Definition.jnew_0)))))
        (jm_variable_2 (JR.lexicalField this 'f_saveBindings) _name _global)
        (return-from jreturn this))))

    
(unless (fboundp 'jm_withSavedSprite_4) (defgeneric jm_withSavedSprite_4 (this p1 p2 p3 p4)))
(defmethod jm_withSavedSprite_4 ((this GDInstruction) _name _factory _standard _profiles)
  (declare (ignorable this _name _factory _standard _profiles))
  (let ()
    (block jreturn
        (if (eq (JR.lexicalField this 'f_saveBindings) (GDInstruction.jstatic_NO_SAVE_BINDINGS))
            (progn
            (setf (JR.lexicalField this 'f_saveBindings) (let ((*JR.enclosingInstance* this)) (GDSceneSave_Definition.jnew_0)))))
        (jm_anyType_4 (JR.lexicalField this 'f_saveBindings) _name _factory _standard _profiles)
        (return-from jreturn this))))

    
(unless (fboundp 'jm_storage_1) (defgeneric jm_storage_1 (this p1)))
(defmethod jm_storage_1 ((this GDInstruction) _client)
  (declare (ignorable this _client))
  (let (_cache _record _current _key _split _group _text _serialized _path)
  (declare (ignorable _cache _record _current _key _split _group _text _serialized _path))
    (block jreturn
        (if (or (equal "SaveState::CreateGameSaveStateInStorage" (JR.lexicalField this 'f_type)) (equal "SaveState::RestoreGameSaveStateFromStorage" (JR.lexicalField this 'f_type)))
            (progn
            (jm_run_8 (slot-value (JR.lexicalField this 'f_state) 'f_saves) (JR.lexicalField this 'f_state) (JR.lexicalField this 'f_scene) (JR.lexicalField this 'f_game) (JR.lexicalField this 'f_saveBindings) (jm_s_1 this 1) (jm_s_1 this 2) (equal "SaveState::CreateGameSaveStateInStorage" (JR.lexicalField this 'f_type)) _client)
            (return-from jreturn t)))
        (if (equal "DeleteFichier" (JR.lexicalField this 'f_type))
            (progn
            (jm_deleteStorage_2 (JR.lexicalField this 'f_state) (jm_s_1 this 0) _client)
            (return-from jreturn t)))
        (setf _cache (equal (JR.lexicalField this 'f_type) "LoadFile"))
        (setf _record (jm_load_3 (JR.lexicalField this 'f_state) (jm_s_1 this 0) _client _cache))
        (if (equal "GroupExists" (JR.lexicalField this 'f_type))
            (progn
            (setf _current _record)
            (setf _key (jm_s_1 this 1))
            (block jbreak (loop while (not (jm_has_1 _current _key)) do
                    (block jcontinue
                (setf _split (JR.indexOf _key (char-code #\/)))
                (if (< _split 0)
                    (progn
                    (return-from jreturn nil)))
                (setf _group (JR.substring _key 0 _split))
                (if (or (not (jm_has_1 _current _group)) (not (typep (jm_get_1 _current _group) 'JSONObject)))
                    (progn
                    (return-from jreturn nil)))
                (setf _current (jm_getJSONObject_1 _current _group))
                (setf _key (JR.substring _key (JR.i32 (+ _split 1)))))))
            (return-from jreturn t)))
        (if (equal "EcrireFichierExp" (JR.lexicalField this 'f_type))
            (progn
            (jm_storeValue_5 (JR.lexicalField this 'f_state) (jm_s_1 this 0) _record (jm_s_1 this 1) (jm_n_1 this 2) _client)
            (return-from jreturn t)))
        (if (equal "EcrireFichierTxt" (JR.lexicalField this 'f_type))
            (progn
            (setf _text (jm_p_1 this 2))
            (setf _serialized nil)
            (if (and (or (JR.startsWith _text "ToJSON(") (JR.startsWith _text "this.gdUtil.ToJSON(")) (JR.endsWith _text ")"))
                (progn
                (setf _path (jm_structurePath_1 this (JR.substring _text (JR.i32 (+ (JR.indexOf _text (char-code #\()) 1)) (JR.i32 (- (length _text) 1)))))
                (setf _serialized (JR.toString (jm_storageJson_1 this (jm_get_2 (JR.lexicalField this 'f_variables) (jm_owner_1 this _path) _path)))))
                (progn
                (setf _serialized (jm_s_1 this 2))))
            (jm_storeValue_5 (JR.lexicalField this 'f_state) (jm_s_1 this 0) _record (jm_s_1 this 1) _serialized _client)
            (return-from jreturn t)))
        (return-from jreturn (or _cache (jm_readNumber_2 this _record (jm_s_1 this 1)))))))

    
(unless (fboundp 'jm_storageJson_1) (defgeneric jm_storageJson_1 (this p1)))
(defmethod jm_storageJson_1 ((this GDInstruction) _value)
  (declare (ignorable this _value))
  (let (_fields _entry _items _index _key _field _member)
  (declare (ignorable _fields _entry _items _index _key _field _member))
    (block jreturn
        (if (null _value)
            (progn
            (return-from jreturn 0)))
        (if (typep _value 'Map)
            (progn
            (setf _fields (JSONObject.jnew_0))
            (let* ((jitems (jm_entrySet_0 _value)) (jcursor (unless (vectorp jitems) (jm_iterator_0 jitems))) (joffset 0))
            (block jbreak (loop while (if jcursor (jm_hasNext_0 jcursor) (< joffset (length jitems))) do (let ((_entry (if jcursor (jm_next_0 jcursor) (prog1 (aref jitems joffset) (incf joffset)))))
                    (block jcontinue
                (jm_put_2 _fields (JR.toString (jm_getKey_0 _entry)) (jm_storageJson_1 this (jm_getValue_0 _entry))))))))
            (return-from jreturn _fields)))
        (if (jm_isArray_0 (JR.className _value))
            (progn
            (setf _items (JSONArray.jnew_0))
            (progn
                (setf _index 0)
                (block jbreak (loop while (< _index (Array.jm_getLength_1 _value)) do
                    (block jcontinue
                (jm_put_1 _items (jm_storageJson_1 this (Array.jm_get_2 _value _index))))
                    (setf _index (JR.i32 (+ _index 1))))))
            (return-from jreturn _items)))
        (if (typep _value 'GDStructure)
            (progn
            (setf _fields (JSONObject.jnew_0))
            (let* ((jitems (jm_getDeclaredFields_0 (JR.className _value))) (jcursor (unless (vectorp jitems) (jm_iterator_0 jitems))) (joffset 0))
            (block jbreak (loop while (if jcursor (jm_hasNext_0 jcursor) (< joffset (length jitems))) do (let ((_field (if jcursor (jm_next_0 jcursor) (prog1 (aref jitems joffset) (incf joffset)))))
                    (block jcontinue
                (setf _key (jm_getName_0 _field))
                (if (or (or (or (not (Modifier.jm_isPublic_1 (jm_getModifiers_0 _field))) (Modifier.jm_isStatic_1 (jm_getModifiers_0 _field))) (jm_isSynthetic_0 _field)) (and (JR.endsWith _key "Index") (jm_has_2 (JR.lexicalField this 'f_variables) _value (JR.substring _key 0 (JR.i32 (- (length _key) 5))))))
                    (progn
                    (return-from jcontinue)))
                (if (and (not (JR.endsWith _key "JSONObject")) (not (JR.endsWith _key "JSONArray")))
                    (progn
                    (jm_put_2 _fields _key (jm_storageJson_1 this (jm_get_1 _field _value))))))))))
            (let* ((jitems (jm_structureKeys_2 (JR.lexicalField this 'f_variables) _value (JR.newArray nil 0))) (jcursor (unless (vectorp jitems) (jm_iterator_0 jitems))) (joffset 0))
            (block jbreak (loop while (if jcursor (jm_hasNext_0 jcursor) (< joffset (length jitems))) do (let ((_member (if jcursor (jm_next_0 jcursor) (prog1 (aref jitems joffset) (incf joffset)))))
                    (block jcontinue
                (if (not (jm_has_1 _fields _member))
                    (progn
                    (jm_put_2 _fields _member (jm_storageJson_1 this (jm_get_2 (JR.lexicalField this 'f_variables) _value _member))))))))))
            (return-from jreturn _fields)))
        (return-from jreturn _value))))

    
(unless (fboundp 'jm_readNumber_2) (defgeneric jm_readNumber_2 (this p1 p2)))
(defmethod jm_readNumber_2 ((this GDInstruction) _record _path)
  (declare (ignorable this _record _path))
  (let (_current _key _slash _segment _value _number)
  (declare (ignorable _current _key _slash _segment _value _number))
    (block jreturn
        (setf _current _record)
        (setf _key _path)
        (block jbreak (loop while (not (jm_has_1 _current _key)) do
                (block jcontinue
            (setf _slash (JR.indexOf _key (char-code #\/)))
            (if (< _slash 0)
                (progn
                (return-from jreturn nil)))
            (setf _segment (JR.substring _key 0 _slash))
            (if (or (not (jm_has_1 _current _segment)) (not (typep (jm_get_1 _current _segment) 'JSONObject)))
                (progn
                (return-from jreturn nil)))
            (setf _current (jm_getJSONObject_1 _current _segment))
            (setf _key (JR.substring _key (JR.i32 (+ _slash 1)))))))
        (if (typep (jm_get_1 _current _key) 'JSONObject)
            (progn
            (setf _current (jm_getJSONObject_1 _current _key))
            (setf _key "value")
            (if (not (jm_has_1 _current _key))
                (progn
                (return-from jreturn nil)))))
        (setf _value (jm_get_1 _current _key))
        (if (or (equal "ReadStringFromStorage" (JR.lexicalField this 'f_type)) (equal "LireFichierTxt" (JR.lexicalField this 'f_type)))
            (progn
            (jm_set_3 (JR.lexicalField this 'f_variables) (jm_owner_1 this (jm_p_1 this 3)) (jm_p_1 this 3) (JR.toString _value))
            (return-from jreturn t)))
        (if (and (not (numberp _value)) (not (stringp _value)))
            (progn
            (return-from jreturn nil)))
        (setf _number 0.0d0)
        (handler-case (progn
            (setf _number (Double.jm_parseDouble_1 (JR.toString _value)))) (error (jcaught) (cond
 ((JR.catchMatches jcaught (quote (NumberFormatException ))) (let ((_invalid (JR.caught jcaught))) (declare (ignorable _invalid))
            (return-from jreturn nil))) (t (error jcaught)))))
        (if (or (Double.jm_isNaN_1 _number) (Double.jm_isInfinite_1 _number))
            (progn
            (return-from jreturn nil)))
        (jm_set_3 (JR.lexicalField this 'f_variables) (JR.lexicalField this 'f_scene) (jm_p_1 this 3) _number)
        (return-from jreturn t))))

    
(defun GDInstruction.jm_copyValue_1 (_source)
  (declare (ignorable _source))
  (let (_result _values _key _copy _child _length _component _i)
  (declare (ignorable _result _values _key _copy _child _length _component _i))
    (block jreturn
        (if (typep _source 'Map)
            (progn
            (setf _result (HashMap.jnew_0))
            (setf _values _source)
            (let* ((jitems (jm_keySet_0 _values)) (jcursor (unless (vectorp jitems) (jm_iterator_0 jitems))) (joffset 0))
            (block jbreak (loop while (if jcursor (jm_hasNext_0 jcursor) (< joffset (length jitems))) do (let ((_key (if jcursor (jm_next_0 jcursor) (prog1 (aref jitems joffset) (incf joffset)))))
                    (block jcontinue
                (jm_put_2 _result (JR.toString _key) (GDInstruction.jm_copyValue_1 (jm_get_1 _values _key))))))))
            (return-from jreturn _result)))
        (if (typep _source 'ArrayList)
            (progn
            (setf _copy (ArrayList.jnew_0))
            (let* ((jitems _source) (jcursor (unless (vectorp jitems) (jm_iterator_0 jitems))) (joffset 0))
            (block jbreak (loop while (if jcursor (jm_hasNext_0 jcursor) (< joffset (length jitems))) do (let ((_child (if jcursor (jm_next_0 jcursor) (prog1 (aref jitems joffset) (incf joffset)))))
                    (block jcontinue
                (jm_add_1 _copy (GDInstruction.jm_copyValue_1 _child)))))))
            (return-from jreturn _copy)))
        (if (jm_isArray_0 (JR.className _source))
            (progn
            (setf _length (Array.jm_getLength_1 _source))
            (setf _component (jm_getComponentType_0 (JR.className _source)))
            (setf _copy (Array.jm_newInstance_2 _component _length))
            (if (jm_isPrimitive_0 _component)
                (progn
                (JR.arraycopy _source 0 _copy 0 _length))
                (progn
                (progn
                    (setf _i 0)
                    (block jbreak (loop while (< _i _length) do
                        (block jcontinue
                    (setf _child (Array.jm_get_2 _source _i))
                    (if (not (null _child))
                        (progn
                        (Array.jm_set_3 _copy _i (GDInstruction.jm_copyValue_1 _child)))))
                        (setf _i (JR.i32 (+ _i 1))))))))
            (return-from jreturn _copy)))
        (return-from jreturn _source))))

    
(unless (fboundp 'jm_copyToArgument_2) (defgeneric jm_copyToArgument_2 (this p1 p2)))
(defmethod jm_copyToArgument_2 ((this GDInstruction) _argument _source)
  (declare (ignorable this _argument _source))
  (let (_target _owner _copy _path _destination)
  (declare (ignorable _target _owner _copy _path _destination))
    (block jreturn
        (setf _target (jm_get_1 (JR.lexicalField this 'f_arguments) (GDInstructionOperands.jm_unquote_1 _argument)))
        (if (null _target)
            (progn
            (return-from jreturn nil)))
        (setf _owner (if (equal (JR.lexicalField this 'f_type) "CopyVariableToArgument") (JR.lexicalField this 'f_scene) (jm_owner_1 this _source)))
        (if (not (jm_has_2 (JR.lexicalField this 'f_variables) _owner _source))
            (progn
            (return-from jreturn nil)))
        (setf _copy (GDInstruction.jm_copyValue_1 (jm_get_2 (JR.lexicalField this 'f_variables) _owner _source)))
        (if (stringp _target)
            (progn
            (setf _path _target)
            (jm_set_3 (JR.lexicalField this 'f_variables) (jm_owner_1 this _path) _path _copy)
            (return-from jreturn t)))
        (if (and (typep _target 'Map) (typep _copy 'Map))
            (progn
            (setf _destination _target)
            (jm_clear_0 _destination)
            (jm_putAll_1 _destination _copy)
            (return-from jreturn t)))
        (if (and (typep _target 'ArrayList) (typep _copy 'ArrayList))
            (progn
            (setf _destination _target)
            (jm_clear_0 _destination)
            (jm_addAll_1 _destination _copy)
            (return-from jreturn t)))
        (if (and (and (eq (JR.className _target) (JR.className _copy)) (jm_isArray_0 (JR.className _target))) (eq (Array.jm_getLength_1 _target) (Array.jm_getLength_1 _copy)))
            (progn
            (JR.arraycopy _copy 0 _target 0 (Array.jm_getLength_1 _copy))
            (return-from jreturn t)))
        (return-from jreturn nil))))

    
(unless (fboundp 'jm_adjusted_1) (defgeneric jm_adjusted_1 (this p1)))
(defmethod jm_adjusted_1 ((this GDInstruction) _original)
  (declare (ignorable this _original))
  (let ()
    (block jreturn
        (return-from jreturn (jm_adjusted_2 this _original 2)))))

    
(unless (fboundp 'jm_adjusted_2) (defgeneric jm_adjusted_2 (this p1 p2)))
(defmethod jm_adjusted_2 ((this GDInstruction) _original _operator)
  (declare (ignorable this _original _operator))
  (let (_delta)
  (declare (ignorable _delta))
    (block jreturn
        (setf _delta (jm_n_1 this (JR.i32 (+ _operator 1))))
        (let ((jswitch (jm_p_1 this _operator)))
            (cond
                ((or (equal jswitch "+"))
                (return-from jreturn (+ _original _delta)))
                ((or (equal jswitch "-"))
                (return-from jreturn (- _original _delta)))
                ((or (equal jswitch "*"))
                (return-from jreturn (* _original _delta)))
                ((or (equal jswitch "/"))
                (return-from jreturn (if (= _delta 0.0d0) _original (/ _original _delta))))
                ((or (equal jswitch "="))
                (return-from jreturn _delta))
                (t
                (JR.throw (JR.newException "IllegalArgumentException" (JR.concat "Audio operator " (JR.str (jm_p_1 this _operator)))))))))))

    
(unless (fboundp 'jm_adjustAudioChannel_0) (defgeneric jm_adjustAudioChannel_0 (this)))
(defmethod jm_adjustAudioChannel_0 ((this GDInstruction))
  (declare (ignorable this))
  (let (_index _channel _music _volume _rounded _position)
  (declare (ignorable _index _channel _music _volume _rounded _position))
    (block jreturn
        (setf _index (JR.i32 (jm_n_1 this 1)))
        (setf _channel (jm_get_1 (if (or (or (equal "ModPlayingOffsetSoundChannel" (JR.lexicalField this 'f_type)) (equal "SetSoundChannelPitch" (JR.lexicalField this 'f_type))) (equal "SetSoundChannelVolume" (JR.lexicalField this 'f_type))) (slot-value (JR.lexicalField this 'f_game) 'f_soundChannels) (slot-value (JR.lexicalField this 'f_game) 'f_musicChannels)) _index))
        (if (null _channel)
            (progn
            (return-from jreturn nil)))
        (if (or (equal "ModPitchMusicChannel" (JR.lexicalField this 'f_type)) (equal "SetSoundChannelPitch" (JR.lexicalField this 'f_type)))
            (progn
            (GDGlobals.jm_applyPitch_2 (slot-value _channel 'f_player) (jm_adjusted_1 this (GDGlobals.jm_pitch_1 _channel))))
            (if (JR.startsWith (JR.lexicalField this 'f_type) "ModPlayingOffset")
            (progn
            (setf _position (jm_adjusted_1 this (/ (coerce (jm_getMediaTime_0 (slot-value _channel 'f_player)) 'double-float) 1000000.0d0)))
            (jm_setMediaTime_1 (slot-value _channel 'f_player) (JR.i64 (JR.i32 (* (max 0 _position) 1000000)))))
            (progn
            (setf _music _channel)
            (setf _volume (max 0 (min 100 (jm_adjusted_1 this (+ (slot-value _music 'f_volume) (slot-value _music 'f_volumeFraction))))))
            (setf _rounded (JR.i32 (JR.round _volume)))
            (if (/= (coerce _rounded 'double-float) (slot-value _music 'f_volume))
                (progn
                (jm_setVolume_1 _music _rounded)))
            (setf (slot-value _music 'f_volume) (coerce _rounded 'double-float))
            (setf (slot-value _music 'f_volumeFraction) (- _volume (coerce _rounded 'double-float))))))
        (return-from jreturn t))))

    
(unless (fboundp 'jm_flag_1) (defgeneric jm_flag_1 (this p1)))
(defmethod jm_flag_1 ((this GDInstruction) _current)
  (declare (ignorable this _current))
  (let ()
    (block jreturn
        (return-from jreturn (if (equal "Toggle" (jm_p_1 this 1)) (not _current) (Boolean.jm_parseBoolean_1 (jm_p_1 this 1)))))))

    
(unless (fboundp 'jm_toggle_2) (defgeneric jm_toggle_2 (this p1 p2)))
(defmethod jm_toggle_2 ((this GDInstruction) _owner _path)
  (declare (ignorable this _owner _path))
  (let ()
    (block jreturn
        (jm_set_3 (JR.lexicalField this 'f_variables) _owner _path (not (jm_equals_1 t (jm_get_2 (JR.lexicalField this 'f_variables) _owner _path)))))))

    
(unless (fboundp 'jm_matches_2) (defgeneric jm_matches_2 (this p1 p2)))
(defmethod jm_matches_2 ((this GDInstruction) _left _op)
  (declare (ignorable this _left _op))
  (let ()
    (block jreturn
        (return-from jreturn (GDInstructionOperands.jm_compare_3 _left (jm_p_1 this _op) (jm_n_1 this (JR.i32 (+ _op 1))))))))

    
(unless (fboundp 'jm_readStructure_2) (defgeneric jm_readStructure_2 (this p1 p2)))
(defmethod jm_readStructure_2 ((this GDInstruction) _destination _source)
  (declare (ignorable this _destination _source))
  (let (_child _value _nested _key)
  (declare (ignorable _child _value _nested _key))
    (block jreturn
        (let* ((jitems (jm_keysAsArray_0 _source)) (jcursor (unless (vectorp jitems) (jm_iterator_0 jitems))) (joffset 0))
        (block jbreak (loop while (if jcursor (jm_hasNext_0 jcursor) (< joffset (length jitems))) do (let ((_key (if jcursor (jm_next_0 jcursor) (prog1 (aref jitems joffset) (incf joffset)))))
                (block jcontinue
            (setf _child (JR.toString _key))
            (setf _value (jm_get_1 _source _child))
            (if (and (typep _value 'JSONObject) (jm_has_2 (JR.lexicalField this 'f_variables) _destination _child))
                (progn
                (setf _nested (jm_get_2 (JR.lexicalField this 'f_variables) _destination _child))
                (if (and (and (not (stringp _nested)) (not (numberp _nested))) (not (typep _nested 'boolean)))
                    (progn
                    (jm_readStructure_2 this _nested _value)
                    (return-from jcontinue)))))
            (jm_set_3 (JR.lexicalField this 'f_variables) _destination _child (jm_jsonValue_1 this _value))))))))))

    
(unless (fboundp 'jm_jsonValue_1) (defgeneric jm_jsonValue_1 (this p1)))
(defmethod jm_jsonValue_1 ((this GDInstruction) _item)
  (declare (ignorable this _item))
  (let (_structure _array _values _i)
  (declare (ignorable _structure _array _values _i))
    (block jreturn
        (if (eq _item (JSONObject.jstatic_NULL))
            (progn
            (return-from jreturn "")))
        (if (typep _item 'JSONObject)
            (progn
            (setf _structure (HashMap.jnew_0))
            (jm_readStructure_2 this _structure _item)
            (return-from jreturn _structure)))
        (if (typep _item 'JSONArray)
            (progn
            (setf _array _item)
            (setf _values (JR.newArray nil (jm_length_0 _array)))
            (progn
                (setf _i 0)
                (block jbreak (loop while (< _i (jm_length_0 _array)) do
                    (block jcontinue
                (setf (aref _values _i) (jm_jsonValue_1 this (jm_get_1 _array _i))))
                    (setf _i (JR.i32 (+ _i 1))))))
            (return-from jreturn _values)))
        (return-from jreturn _item))))

    
(unless (fboundp 'jm_followGroup_0) (defgeneric jm_followGroup_0 (this)))
(defmethod jm_followGroup_0 ((this GDInstruction))
  (declare (ignorable this))
  (let (_layerName _left _top _right _bottom _anyType _layer _width _height _wrapper _maximum _speed _ratio _screenWidth _screenHeight _targetZoom)
  (declare (ignorable _layerName _left _top _right _bottom _anyType _layer _width _height _wrapper _maximum _speed _ratio _screenWidth _screenHeight _targetZoom))
    (block jreturn
        (jm_collect_2 this (jm_p_1 this 1) (JR.lexicalField this 'f_selection))
        (if (jm_isEmpty_0 (JR.lexicalField this 'f_selection))
            (progn
            (return-from jreturn nil)))
        (setf _layerName (slot-value (slot-value (jm_get_1 (JR.lexicalField this 'f_selection) 0) 'f_gdObject) 'f_gdLayerName))
        (setf _left (Double.jstatic_POSITIVE_INFINITY))
        (setf _top (Double.jstatic_POSITIVE_INFINITY))
        (setf _right (Double.jstatic_NEGATIVE_INFINITY))
        (setf _bottom (Double.jstatic_NEGATIVE_INFINITY))
        (let* ((jitems (JR.lexicalField this 'f_selection)) (jcursor (unless (vectorp jitems) (jm_iterator_0 jitems))) (joffset 0))
        (block jbreak (loop while (if jcursor (jm_hasNext_0 jcursor) (< joffset (length jitems))) do (let ((_layer (if jcursor (jm_next_0 jcursor) (prog1 (aref jitems joffset) (incf joffset)))))
                (block jcontinue
            (if (jm_isDestroyed_0 _layer)
                (progn
                (return-from jcontinue)))
            (setf _anyType (slot-value _layer 'f_gdObject))
            (setf _left (min _left (GDInstructionOperands.jm_property_2 _anyType "BoundingBoxLeft")))
            (setf _top (min _top (GDInstructionOperands.jm_property_2 _anyType "BoundingBoxTop")))
            (setf _right (max _right (GDInstructionOperands.jm_property_2 _anyType "BoundingBoxRight")))
            (setf _bottom (max _bottom (GDInstructionOperands.jm_property_2 _anyType "BoundingBoxBottom"))))))))
        (if (not (Double.jm_isFinite_1 _left))
            (progn
            (return-from jreturn nil)))
        (setf _width (+ (- _right _left) (* 2.0d0 (jm_n_1 this 2))))
        (setf _height (+ (- _bottom _top) (* 2.0d0 (jm_n_1 this 3))))
        (setf _wrapper (equal (JR.lexicalField this 'f_type) "FollowObjectsWithCamera::FollowObjectsWithCamera"))
        (setf _maximum (jm_n_1 this (if _wrapper 5 4)))
        (setf _speed (jm_n_1 this (if _wrapper 8 5)))
        (setf _ratio (if (> _speed 0.0d0) _speed 0.05d0))
        (setf _screenWidth (jm_SceneWindowWidth_0 (JR.lexicalField this 'f_util)))
        (setf _screenHeight (jm_SceneWindowHeight_0 (JR.lexicalField this 'f_util)))
        (setf _targetZoom (min (if (= _maximum 0.0d0) 1 _maximum) (min (JR.idiv _screenWidth (max 1 _width)) (JR.idiv _screenHeight (max 1 _height)))))
        (jm_set_3 (JR.lexicalField this 'f_variables) (JR.lexicalField this 'f_scene) "__FollowObjects.CameraWidth" _width)
        (jm_set_3 (JR.lexicalField this 'f_variables) (JR.lexicalField this 'f_scene) "__FollowObjects.CameraHeight" _height)
        (jm_set_3 (JR.lexicalField this 'f_variables) (JR.lexicalField this 'f_scene) "__FollowObjects.CameraZoom" _targetZoom)
        (jm_easeView_5 (JR.lexicalField this 'f_state) _layerName (/ (- (+ _left _right) (coerce _screenWidth 'double-float)) 2.0d0) (/ (- (+ _top _bottom) (coerce _screenHeight 'double-float)) 2.0d0) _targetZoom _ratio)
        (return-from jreturn t))))

    
(unless (fboundp 'jm_copyView_0) (defgeneric jm_copyView_0 (this)))
(defmethod jm_copyView_0 ((this GDInstruction))
  (declare (ignorable this))
  (let (_source _destination _left _top)
  (declare (ignorable _source _destination _left _top))
    (block jreturn
        (setf _source (jm_s_1 this 1))
        (setf _destination (jm_s_1 this 3))
        (setf _left (if (jm_copySetting_1 this 5) (jm_cameraLeft_1 (JR.lexicalField this 'f_state) _source) (jm_cameraLeft_1 (JR.lexicalField this 'f_state) _destination)))
        (setf _top (if (jm_copySetting_1 this 6) (jm_cameraTop_1 (JR.lexicalField this 'f_state) _source) (jm_cameraTop_1 (JR.lexicalField this 'f_state) _destination)))
        (jm_centerWorldView_3 (JR.lexicalField this 'f_state) _destination _left _top)
        (if (jm_copySetting_1 this 7)
            (progn
            (jm_setCameraZoom_2 (JR.lexicalField this 'f_state) _destination (jm_cameraZoom_1 (JR.lexicalField this 'f_state) _source))))
        (if (jm_copySetting_1 this 8)
            (progn
            (jm_put_2 (slot-value (JR.lexicalField this 'f_state) 'f_cameraAngles) _destination (jm_getOrDefault_2 (slot-value (JR.lexicalField this 'f_state) 'f_cameraAngles) _source 0.0d0))))
        (return-from jreturn t))))

    
(unless (fboundp 'jm_copySetting_1) (defgeneric jm_copySetting_1 (this p1)))
(defmethod jm_copySetting_1 ((this GDInstruction) _index)
  (declare (ignorable this _index))
  (let (_flag)
  (declare (ignorable _flag))
    (block jreturn
        (setf _flag (jm_p_1 this _index))
        (return-from jreturn (or (or (or (= (length _flag) 0) (JR.equalsIgnoreCase "yes" _flag)) (JR.equalsIgnoreCase "true" _flag)) (JR.equalsIgnoreCase "oui" _flag))))))

    
(unless (fboundp 'jm_travel_2) (defgeneric jm_travel_2 (this p1 p2)))
(defmethod jm_travel_2 ((this GDInstruction) _index _picked)
  (declare (ignorable this _index _picked))
  (let (_actor _minimum _maximum _distance _spread _direction)
  (declare (ignorable _actor _minimum _maximum _distance _spread _direction))
    (block jreturn
        (jm_collect_2 this (jm_p_1 this 1) (JR.lexicalField this 'f_selection))
        (if (jm_isEmpty_0 (JR.lexicalField this 'f_selection))
            (progn
            (return-from jreturn nil)))
        (progn
            (setf (JR.lexicalField this 'f_selected) 0)
            (block jbreak (loop while (< (JR.lexicalField this 'f_selected) (jm_size_0 (JR.lexicalField this 'f_selection))) do
                (block jcontinue
            (setf _actor (jm_get_1 (JR.lexicalField this 'f_selection) (JR.lexicalField this 'f_selected)))
            (if (and (>= _index 0) (/= _index (JR.lexicalField this 'f_selected)))
                (progn
                (return-from jcontinue)))
            (if (and (> (length _picked) 0) (not (eq _actor (jm_sourceLayerForTravel_1 this _picked))))
                (progn
                (return-from jcontinue)))
            (if (or (> (jm_speed_1 (slot-value (JR.lexicalField this 'f_state) 'f_paths) _actor) 0.0d0) (jm_found_1 (slot-value (JR.lexicalField this 'f_state) 'f_paths) _actor))
                (progn
                (return-from jcontinue)))
            (setf _minimum (JR.i32 (abs (jm_n_1 this 3))))
            (setf _maximum (JR.i32 (abs (jm_n_1 this 4))))
            (setf _distance (jm_RandomInRange_2 (JR.lexicalField this 'f_util) (if (= _minimum 0) 100 _minimum) (if (= _maximum 0) 200 _maximum)))
            (setf _spread (JR.i32 (* 180.0d0 (- 1.0d0 (jm_n_1 this 6)))))
            (setf _direction (JR.toRadians (+ (jm_n_1 this 5) (coerce (jm_RandomInRange_2 (JR.lexicalField this 'f_util) (JR.i32 (- _spread)) _spread) 'double-float))))
            (jm_destination_3 (slot-value (JR.lexicalField this 'f_state) 'f_paths) _actor (JR.i32 (+ (jm_getXP_0 _actor) (JR.i32 (JR.round (* (coerce _distance 'double-float) (cos _direction)))))) (JR.i32 (+ (jm_getYP_0 _actor) (JR.i32 (JR.round (* (coerce _distance 'double-float) (sin _direction))))))))
                (setf (JR.lexicalField this 'f_selected) (JR.i32 (+ (JR.lexicalField this 'f_selected) 1))))))
        (return-from jreturn t))))

    
(unless (fboundp 'jm_sourceLayerForTravel_1) (defgeneric jm_sourceLayerForTravel_1 (this p1)))
(defmethod jm_sourceLayerForTravel_1 ((this GDInstruction) _picked)
  (declare (ignorable this _picked))
  (let (_layer)
  (declare (ignorable _layer))
    (block jreturn
        (let* ((jitems _picked) (jcursor (unless (vectorp jitems) (jm_iterator_0 jitems))) (joffset 0))
        (block jbreak (loop while (if jcursor (jm_hasNext_0 jcursor) (< joffset (length jitems))) do (let ((_layer (if jcursor (jm_next_0 jcursor) (prog1 (aref jitems joffset) (incf joffset)))))
                (block jcontinue
            (if (and (not (null _layer)) (jm_contains_1 (JR.lexicalField this 'f_selection) _layer))
                (progn
                (return-from jreturn _layer))))))))
        (return-from jreturn (jm_get_1 (JR.lexicalField this 'f_selection) (JR.lexicalField this 'f_selected))))))

    
(unless (fboundp 'jm_withSceneCondition_2) (defgeneric jm_withSceneCondition_2 (this p1 p2)))
(defmethod jm_withSceneCondition_2 ((this GDInstruction) _node _count)
  (declare (ignorable this _node _count))
  (let ()
    (block jreturn
        (jm_put_2 (JR.lexicalField this 'f_behaviorExpressions) (JR.lexicalField this 'f_type) _node)
        (setf (JR.lexicalField this 'f_sceneConditionArguments) _count)
        (return-from jreturn this))))

    
(unless (fboundp 'jm_evaluateSceneCondition_2) (defgeneric jm_evaluateSceneCondition_2 (this p1 p2)))
(defmethod jm_evaluateSceneCondition_2 ((this GDInstruction) _index _picked)
  (declare (ignorable this _index _picked))
  (let (_node _layer _i)
  (declare (ignorable _node _layer _i))
    (block jreturn
        (setf _node (jm_get_1 (JR.lexicalField this 'f_behaviorExpressions) (JR.lexicalField this 'f_type)))
        (if (= (JR.lexicalField this 'f_sceneConditionArguments) 0)
            (progn
            (jm_processExtensionParams_4 _node (JR.newArray nil 1) (JR.tagArray "I" (JR.newArray 0 1)) (JR.tagArray "J" (JR.newArray 0 1)) (JR.tagArray "F" (JR.newArray 0.0f0 1)))
            (return-from jreturn (not (eq (JR.lexicalField this 'f_inverted) (jm_equals_1 t (jm_getReturnValue_0 _node)))))))
        (jm_collect_2 this (jm_p_1 this 1) (JR.lexicalField this 'f_selection))
        (progn
            (setf _i 0)
            (block jbreak (loop while (< _i (jm_size_0 (JR.lexicalField this 'f_selection))) do
                (block jcontinue
            (setf _layer (jm_get_1 (JR.lexicalField this 'f_selection) _i))
            (if (and (>= _index 0) (/= _index _i))
                (progn
                (return-from jcontinue)))
            (if (and (> (length _picked) 0) (not (eq (jm_sourceLayer_1 this (JR.lexicalField this 'f_selection)) _layer)))
                (progn
                (return-from jcontinue)))
            (jm_processExtensionParams_4 _node (vector "" _layer) (JR.tagArray "I" (JR.newArray 0 2)) (JR.tagArray "J" (JR.newArray 0 2)) (JR.tagArray "F" (JR.newArray 0.0f0 2)))
            (if (jm_equals_1 t (jm_getReturnValue_0 _node))
                (progn
                (return-from jreturn (not (JR.lexicalField this 'f_inverted))))))
                (setf _i (JR.i32 (+ _i 1))))))
        (return-from jreturn (JR.lexicalField this 'f_inverted)))))

    
(unless (fboundp 'jm_withSettingsClient_1) (defgeneric jm_withSettingsClient_1 (this p1)))
(defmethod jm_withSettingsClient_1 ((this GDInstruction) _client)
  (declare (ignorable this _client))
  (let ()
    (block jreturn
        (jm_bind_1 (slot-value (JR.lexicalField this 'f_state) 'f_dialogs) _client)
        (return-from jreturn this))))

    
(unless (fboundp 'jm_withFloatingLabel_2) (defgeneric jm_withFloatingLabel_2 (this p1 p2)))
(defmethod jm_withFloatingLabel_2 ((this GDInstruction) _distance _seconds)
  (declare (ignorable this _distance _seconds))
  (let ()
    (block jreturn
        (setf (JR.lexicalField this 'f_noticeDistance) _distance)
        (setf (JR.lexicalField this 'f_noticeSeconds) _seconds)
        (return-from jreturn this))))

    
(unless (fboundp 'jm_afterDirectoryCreation_1) (defgeneric jm_afterDirectoryCreation_1 (this p1)))
(defmethod jm_afterDirectoryCreation_1 ((this GDInstruction) _result)
  (declare (ignorable this _result))
  (let ()
    (block jreturn
        (setf (JR.lexicalField this 'f_directoryResult) _result)
        (return-from jreturn this))))

    
(unless (fboundp 'jm_transition_1) (defgeneric jm_transition_1 (this p1)))
(defmethod jm_transition_1 ((this GDInstruction) _start)
  (declare (ignorable this _start))
  (let (_matched _color _layer)
  (declare (ignorable _matched _color _layer))
    (block jreturn
        (jm_collect_2 this (jm_p_1 this 0) (JR.lexicalField this 'f_selection))
        (setf _matched nil)
        (let* ((jitems (JR.lexicalField this 'f_selection)) (jcursor (unless (vectorp jitems) (jm_iterator_0 jitems))) (joffset 0))
        (block jbreak (loop while (if jcursor (jm_hasNext_0 jcursor) (< joffset (length jitems))) do (let ((_layer (if jcursor (jm_next_0 jcursor) (prog1 (aref jitems joffset) (incf joffset)))))
                (block jcontinue
            (if (jm_isDestroyed_0 _layer)
                (progn
                (return-from jcontinue)))
            (if (not _start)
                (progn
                (setf _matched (or _matched (and (/= (length (slot-value _layer 'f_transition)) 0) (jm_ended_0 (aref (slot-value _layer 'f_transition) 0))))))
                (if (or (= (length (slot-value _layer 'f_transition)) 0) (jm_ended_0 (aref (slot-value _layer 'f_transition) 0)))
                (progn
                (setf _color (jm_s_1 this 2))
                (setf (slot-value _layer 'f_transition) (vector (GDFlashTransition.jnew_6 (JR.lexicalField this 'f_state) (if (= (length _color) 0) 0 (GDRichText.jm_rgb_1 _color)) (jm_n_1 this 3) (jm_s_1 this 4) (jm_s_1 this 5) (if (= (length (jm_p_1 this 6)) 0) 255 (JR.i32 (jm_n_1 this 6))))))
                (setf _matched t)))))))))
        (return-from jreturn (not (eq (JR.lexicalField this 'f_inverted) _matched))))))

    
(unless (fboundp 'jm_dialogueBox_0) (defgeneric jm_dialogueBox_0 (this)))
(defmethod jm_dialogueBox_0 ((this GDInstruction))
  (declare (ignorable this))
  (let (_operation _frame _matches _box _layer)
  (declare (ignorable _operation _frame _matches _box _layer))
    (block jreturn
        (jm_collect_2 this (jm_p_1 this 0) (JR.lexicalField this 'f_selection))
        (setf _operation (JR.substring (JR.lexicalField this 'f_type) (JR.i32 (+ (JR.lastIndexOf (JR.lexicalField this 'f_type) "::") 2))))
        (setf _frame (jm_frameIndex_0 (JR.lexicalField this 'f_state)))
        (setf _matches nil)
        (let* ((jitems (JR.lexicalField this 'f_selection)) (jcursor (unless (vectorp jitems) (jm_iterator_0 jitems))) (joffset 0))
        (block jbreak (loop while (if jcursor (jm_hasNext_0 jcursor) (< joffset (length jitems))) do (let ((_layer (if jcursor (jm_next_0 jcursor) (prog1 (aref jitems joffset) (incf joffset)))))
                (block jcontinue
            (setf _box (slot-value _layer 'f_dialogueBox))
            (if (eq _box (GDDialogueBox.jstatic_EMPTY))
                (progn
                (return-from jcontinue)))
            (jm_input_2 _box (JR.lexicalField this 'f_state) _layer)
            (let ((jswitch _operation))
                (cond
                    ((or (equal jswitch "IsOpen"))
                    (setf _matches (or _matches (jm_isOpen_0 _box)))
                    (return-from jcontinue))
                    ((or (equal jswitch "IsTyping"))
                    (setf _matches (or _matches (jm_typing_0 _box)))
                    (return-from jcontinue))
                    ((or (equal jswitch "IsWaitingForChoice"))
                    (setf _matches (or _matches (jm_waiting_0 _box)))
                    (return-from jcontinue))
                    ((or (equal jswitch "WasFinished"))
                    (setf _matches (or _matches (jm_finished_1 _box _frame)))
                    (return-from jcontinue))
                    ((or (equal jswitch "HasJustAdvanced"))
                    (setf _matches (or _matches (jm_advanced_1 _box _frame)))
                    (return-from jcontinue))
                    ((or (equal jswitch "WasTypedCharacter"))
                    (setf _matches (or _matches (jm_typed_1 _box _frame)))
                    (return-from jcontinue))
                    ((or (equal jswitch "WasChoicePicked"))
                    (setf _matches (or _matches (jm_chose_1 _box _frame)))
                    (return-from jcontinue))
                    ((or (equal jswitch "IsChoicePicked"))
                    (setf _matches (or _matches (and (jm_chose_1 _box _frame) (jm_equals_1 (jm_picked_1 _box _frame) (jm_s_1 this 1)))))
                    (return-from jcontinue))
                    ((or (equal jswitch "Open"))
                    (jm_open_1 _box (JR.lexicalField this 'f_state))
                    nil)
                    ((or (equal jswitch "Close"))
                    (jm_close_1 _box (JR.lexicalField this 'f_state))
                    nil)
                    ((or (equal jswitch "Clear"))
                    (jm_clear_0 _box)
                    nil)
                    ((or (equal jswitch "SkipTyping"))
                    (jm_skip_0 _box)
                    nil)
                    ((or (equal jswitch "Advance"))
                    (jm_advance_1 _box (JR.lexicalField this 'f_state))
                    nil)
                    ((or (equal jswitch "AddLine") (equal jswitch "ShowLine"))
                    (jm_addLine_5 _box (JR.lexicalField this 'f_state) (jm_s_1 this 1) (jm_s_1 this 2) (jm_s_1 this 3) (equal _operation "ShowLine"))
                    nil)
                    ((or (equal jswitch "AddChoice"))
                    (jm_addChoice_2 _box (jm_s_1 this 1) (jm_s_1 this 2))
                    nil)
                    ((or (equal jswitch "SetTypingSpeed"))
                    (jm_setSpeed_1 _box (jm_n_1 this 1))
                    nil)
                    ((or (equal jswitch "SetShouldPauseGame"))
                    (jm_setPause_2 _box (JR.lexicalField this 'f_state) (or (JR.equalsIgnoreCase "yes" (jm_p_1 this 1)) (Boolean.jm_parseBoolean_1 (jm_p_1 this 1))))
                    nil)
                    ((or (equal jswitch "SetShouldShowPortrait"))
                    (jm_setPortrait_1 _box (or (JR.equalsIgnoreCase "yes" (jm_p_1 this 1)) (Boolean.jm_parseBoolean_1 (jm_p_1 this 1))))
                    nil)
                    (t
                    (return-from jreturn nil))))
            (setf _matches t))))))
        (return-from jreturn (not (eq (JR.lexicalField this 'f_inverted) _matches))))))

    
(unless (fboundp 'jm_withGamepadTester_5) (defgeneric jm_withGamepadTester_5 (this p1 p2 p3 p4 p5)))
(defmethod jm_withGamepadTester_5 ((this GDInstruction) _controls _width _height _sceneWidth _sceneHeight)
  (declare (ignorable this _controls _width _height _sceneWidth _sceneHeight))
  (let ()
    (block jreturn
        (setf (JR.lexicalField this 'f_testerControls) _controls)
        (setf (JR.lexicalField this 'f_testerWidth) _width)
        (setf (JR.lexicalField this 'f_testerHeight) _height)
        (setf (JR.lexicalField this 'f_testerSceneWidth) _sceneWidth)
        (setf (JR.lexicalField this 'f_testerSceneHeight) _sceneHeight)
        (return-from jreturn this))))

    
(unless (fboundp 'jm_weaponHud_0) (defgeneric jm_weaponHud_0 (this)))
(defmethod jm_weaponHud_0 ((this GDInstruction))
  (declare (ignorable this))
  (let (_operation _matched _hud _layer)
  (declare (ignorable _operation _matched _hud _layer))
    (block jreturn
        (jm_collect_2 this (jm_p_1 this 0) (JR.lexicalField this 'f_selection))
        (setf _operation (JR.substring (JR.lexicalField this 'f_type) (JR.i32 (+ (JR.lastIndexOf (JR.lexicalField this 'f_type) "::") 2))))
        (setf _matched nil)
        (let* ((jitems (JR.lexicalField this 'f_selection)) (jcursor (unless (vectorp jitems) (jm_iterator_0 jitems))) (joffset 0))
        (block jbreak (loop while (if jcursor (jm_hasNext_0 jcursor) (< joffset (length jitems))) do (let ((_layer (if jcursor (jm_next_0 jcursor) (prog1 (aref jitems joffset) (incf joffset)))))
                (block jcontinue
            (setf _hud (slot-value _layer 'f_weaponHud))
            (if (eq _hud (GDWeaponHud.jstatic_EMPTY))
                (progn
                (return-from jcontinue)))
            (let ((jswitch _operation))
                (cond
                    ((or (equal jswitch "WasWeaponChanged"))
                    (setf _matched (or _matched (jm_changed_2 _hud (JR.lexicalField this 'f_state) _layer)))
                    (return-from jcontinue))
                    ((or (equal jswitch "SetSlot"))
                    (jm_setSlot_6 _hud (JR.i32 (jm_n_1 this 1)) (jm_s_1 this 3) (JR.i32 (jm_n_1 this 5)) (JR.i32 (jm_n_1 this 6)) (JR.i32 (jm_n_1 this 7)) (or (equal "yes" (jm_p_1 this 8)) (Boolean.jm_parseBoolean_1 (jm_p_1 this 8))))
                    nil)
                    ((or (equal jswitch "SelectSlot"))
                    (jm_select_2 _hud (JR.i32 (jm_n_1 this 1)) (jm_frameIndex_0 (JR.lexicalField this 'f_state)))
                    nil)
                    ((or (equal jswitch "SetAmmo"))
                    (jm_ammo_3 _hud (JR.i32 (jm_n_1 this 1)) (JR.i32 (jm_n_1 this 2)) (JR.i32 (jm_n_1 this 3)))
                    nil)
                    ((or (equal jswitch "SetReloadTimeLeft"))
                    (jm_reload_2 _hud (jm_n_1 this 1) (jm_n_1 this 2))
                    nil)
                    ((or (equal jswitch "TriggerFireFlash") (equal jswitch "TriggerEmptyFlash"))
                    (jm_flash_2 _hud (JR.currentTimeMillis) (equal _operation "TriggerEmptyFlash"))
                    nil)
                    (t
                    (return-from jreturn nil))))
            (setf _matched t))))))
        (return-from jreturn (not (eq (JR.lexicalField this 'f_inverted) _matched))))))

    
(unless (fboundp 'jm_upgradePicker_0) (defgeneric jm_upgradePicker_0 (this)))
(defmethod jm_upgradePicker_0 ((this GDInstruction))
  (declare (ignorable this))
  (let (_operation _frame _matches _picker _layer)
  (declare (ignorable _operation _frame _matches _picker _layer))
    (block jreturn
        (jm_collect_2 this (jm_p_1 this 0) (JR.lexicalField this 'f_selection))
        (setf _operation (JR.substring (JR.lexicalField this 'f_type) (JR.i32 (+ (JR.lastIndexOf (JR.lexicalField this 'f_type) "::") 2))))
        (setf _frame (jm_frameIndex_0 (JR.lexicalField this 'f_state)))
        (setf _matches nil)
        (let* ((jitems (JR.lexicalField this 'f_selection)) (jcursor (unless (vectorp jitems) (jm_iterator_0 jitems))) (joffset 0))
        (block jbreak (loop while (if jcursor (jm_hasNext_0 jcursor) (< joffset (length jitems))) do (let ((_layer (if jcursor (jm_next_0 jcursor) (prog1 (aref jitems joffset) (incf joffset)))))
                (block jcontinue
            (setf _picker (slot-value _layer 'f_upgradePicker))
            (if (eq _picker (GDUpgradePicker.jstatic_EMPTY))
                (progn
                (return-from jcontinue)))
            (jm_input_2 _picker (JR.lexicalField this 'f_state) _layer)
            (let ((jswitch _operation))
                (cond
                    ((or (equal jswitch "IsOpen"))
                    (setf _matches (or _matches (jm_isOpen_0 _picker)))
                    (return-from jcontinue))
                    ((or (equal jswitch "WasCardPicked"))
                    (setf _matches (or _matches (jm_wasPicked_1 _picker _frame)))
                    (return-from jcontinue))
                    ((or (equal jswitch "IsCardPicked"))
                    (setf _matches (or _matches (jm_picked_2 _picker _frame (jm_s_1 this 1))))
                    (return-from jcontinue))
                    ((or (equal jswitch "WasRerolled"))
                    (setf _matches (or _matches (jm_rerolled_1 _picker _frame)))
                    (return-from jcontinue))
                    ((or (equal jswitch "Clear"))
                    (jm_clear_0 _picker)
                    nil)
                    ((or (equal jswitch "AddCard"))
                    (jm_add_7 _picker (jm_s_1 this 1) (jm_s_1 this 2) (jm_s_1 this 3) (jm_s_1 this 4) (jm_s_1 this 5) (jm_s_1 this 6) (jm_s_1 this 7))
                    nil)
                    ((or (equal jswitch "SetTitle"))
                    (setf (slot-value _picker 'f_title) (jm_s_1 this 1))
                    nil)
                    ((or (equal jswitch "SetSubtitle"))
                    (setf (slot-value _picker 'f_subtitle) (jm_s_1 this 1))
                    nil)
                    ((or (equal jswitch "SetRerollText"))
                    (setf (slot-value _picker 'f_rerollText) (jm_s_1 this 1))
                    nil)
                    ((or (equal jswitch "SetRerollCount"))
                    (setf (slot-value _picker 'f_rerolls) (max 0 (JR.i32 (jm_n_1 this 1))))
                    nil)
                    ((or (equal jswitch "Open"))
                    (jm_open_1 _picker (JR.lexicalField this 'f_state))
                    nil)
                    ((or (equal jswitch "Close"))
                    (jm_close_1 _picker (JR.lexicalField this 'f_state))
                    nil)
                    (t
                    (return-from jreturn nil))))
            (setf _matches t))))))
        (return-from jreturn (not (eq (JR.lexicalField this 'f_inverted) _matches))))))

    
(unless (fboundp 'jm_inventory_0) (defgeneric jm_inventory_0 (this)))
(defmethod jm_inventory_0 ((this GDInstruction))
  (declare (ignorable this))
  (let (_op _matched _shop _source _values _row _i _path _id _item _layer)
  (declare (ignorable _op _matched _shop _source _values _row _i _path _id _item _layer))
    (block jreturn
        (jm_collect_2 this (jm_p_1 this 0) (JR.lexicalField this 'f_selection))
        (setf _op (JR.substring (JR.lexicalField this 'f_type) (JR.i32 (+ (JR.lastIndexOf (JR.lexicalField this 'f_type) "::") 2))))
        (setf _matched nil)
        (let* ((jitems (JR.lexicalField this 'f_selection)) (jcursor (unless (vectorp jitems) (jm_iterator_0 jitems))) (joffset 0))
        (block jbreak (loop while (if jcursor (jm_hasNext_0 jcursor) (< joffset (length jitems))) do (let ((_layer (if jcursor (jm_next_0 jcursor) (prog1 (aref jitems joffset) (incf joffset)))))
                (block jcontinue
            (setf _shop (slot-value _layer 'f_shop))
            (if (eq _shop (GDShopDialog.jstatic_EMPTY))
                (progn
                (return-from jcontinue)))
            (jm_input_2 _shop (JR.lexicalField this 'f_state) _layer)
            (let ((jswitch _op))
                (cond
                    ((or (equal jswitch "IsOpen"))
                    (setf _matched (or _matched (jm_isVisible_0 _layer)))
                    (return-from jcontinue))
                    ((or (equal jswitch "IsItemBought"))
                    (setf _matched (or _matched (not (jm_isEmpty_0 (jm_bought_0 _shop)))))
                    (return-from jcontinue))
                    ((or (equal jswitch "WasItemBought"))
                    (setf _matched (or _matched (jm_equals_1 (jm_bought_0 _shop) (jm_s_1 this 1))))
                    (return-from jcontinue))
                    ((or (equal jswitch "IsPurchaseFailed"))
                    (setf _matched (or _matched (not (jm_isEmpty_0 (jm_failure_0 _shop)))))
                    (return-from jcontinue))
                    ((or (equal jswitch "WasClosed"))
                    (setf _matched (or _matched (jm_closed_1 _shop (jm_frameIndex_0 (JR.lexicalField this 'f_state)))))
                    (return-from jcontinue))
                    ((or (equal jswitch "IsItemLocked"))
                    (setf _matched (or _matched (and (jm_known_1 _shop (jm_s_1 this 1)) (slot-value (jm_item_1 _shop (jm_s_1 this 1)) 'f_locked))))
                    (return-from jcontinue))
                    ((or (equal jswitch "Open"))
                    (jm_open_2 _shop _layer (jm_frameIndex_0 (JR.lexicalField this 'f_state)))
                    nil)
                    ((or (equal jswitch "Amount"))
                    (setf _matched (or _matched (jm_matches_2 this (jm_amount_0 _shop) 1)))
                    (return-from jcontinue))
                    ((or (equal jswitch "SetAmount"))
                    (jm_amount_1 _shop (JR.i32 (jm_adjusted_2 this (jm_amount_0 _shop) 1)))
                    nil)
                    ((or (equal jswitch "SetAmountInstantly"))
                    (jm_amount_1 _shop (JR.i32 (jm_n_1 this 1)))
                    nil)
                    ((or (equal jswitch "SetMoney"))
                    (jm_money_2 _shop (jm_s_1 this 1) (JR.i32 (jm_n_1 this 2)))
                    nil)
                    ((or (equal jswitch "AddItem"))
                    (jm_add_6 _shop (jm_s_1 this 1) (jm_s_1 this 2) (jm_s_1 this 3) (JR.i32 (jm_n_1 this 4)) (jm_s_1 this 5) (jm_s_1 this 6))
                    nil)
                    ((or (equal jswitch "AddItemsFromVariable"))
                    (setf _source (jm_p_1 this 1))
                    (setf _values (jm_get_2 (JR.lexicalField this 'f_variables) (jm_owner_1 this _source) _source))
                    (progn
                        (setf _i 0)
                        (block jbreak (loop while (jm_has_2 (JR.lexicalField this 'f_variables) _values (JR.str _i)) do
                            (block jcontinue
                        (setf _row (jm_get_2 (JR.lexicalField this 'f_variables) _values (JR.str _i)))
                        (jm_add_6 _shop (JR.toString (jm_get_2 (JR.lexicalField this 'f_variables) _row "Id")) (JR.toString (jm_get_2 (JR.lexicalField this 'f_variables) _row "Title")) (JR.toString (jm_get_2 (JR.lexicalField this 'f_variables) _row "Description")) (JR.i32 (jm_numericVariable_2 this _row "Price")) (JR.toString (jm_get_2 (JR.lexicalField this 'f_variables) _row "Icon")) (JR.toString (jm_get_2 (JR.lexicalField this 'f_variables) _row "Category"))))
                            (setf _i (JR.i32 (+ _i 1))))))
                    nil)
                    ((or (equal jswitch "SaveToVariable") (equal jswitch "LoadFromVariable"))
                    (setf _path (JR.concat (JR.str (jm_p_1 this 1)) ".ShopInventory"))
                    (if (equal "SaveToVariable" _op)
                        (progn
                        (jm_set_3 (JR.lexicalField this 'f_variables) (jm_owner_1 this _path) _path (jm_save_0 _shop)))
                        (if (jm_has_2 (JR.lexicalField this 'f_variables) (jm_owner_1 this _path) _path)
                        (progn
                        (jm_load_1 _shop (JR.toString (jm_get_2 (JR.lexicalField this 'f_variables) (jm_owner_1 this _path) _path))))))
                    nil)
                    (t
                    (setf _id (jm_s_1 this 1))
                    (if (not (jm_known_1 _shop _id))
                        (progn
                        (return-from jcontinue)))
                    (setf _item (jm_item_1 _shop _id))
                    (let ((jswitch _op))
                        (cond
                            ((or (equal jswitch "SetItemMaxLevel"))
                            (setf (slot-value _item 'f_max) (max 0 (JR.i32 (jm_n_1 this 2))))
                            nil)
                            ((or (equal jswitch "SetItemLevel"))
                            (setf (slot-value _item 'f_level) (max 0 (JR.i32 (jm_n_1 this 2))))
                            nil)
                            ((or (equal jswitch "SetItemPriceMultiplier"))
                            (setf (slot-value _item 'f_multiplier) (max 0 (jm_n_1 this 2)))
                            nil)
                            ((or (equal jswitch "SetItemCurrency"))
                            (setf (slot-value _item 'f_currency) (jm_s_1 this 2))
                            nil)
                            ((or (equal jswitch "SetItemCanBeEquipped"))
                            (setf (slot-value _item 'f_equip) (or (equal "yes" (jm_p_1 this 2)) (Boolean.jm_parseBoolean_1 (jm_p_1 this 2))))
                            nil)
                            ((or (equal jswitch "EquipItem"))
                            (jm_equip_1 _shop _item)
                            nil)
                            ((or (equal jswitch "LockItem"))
                            (setf (slot-value _item 'f_locked) (or (equal "yes" (jm_p_1 this 2)) (Boolean.jm_parseBoolean_1 (jm_p_1 this 2))))
                            (setf (slot-value _item 'f_lockReason) (jm_s_1 this 3))
                            nil)
                            (t
                            (return-from jreturn nil))))
                    nil)))
            (setf _matched t))))))
        (return-from jreturn (not (eq (JR.lexicalField this 'f_inverted) _matched))))))

    
(unless (fboundp 'jm_dialog_0) (defgeneric jm_dialog_0 (this)))
(defmethod jm_dialog_0 ((this GDInstruction))
  (declare (ignorable this))
  (let (_operation _matched _dialog _layer)
  (declare (ignorable _operation _matched _dialog _layer))
    (block jreturn
        (if (equal (JR.lexicalField this 'f_type) "SettingsDialog::IsToggleOn")
            (progn
            (return-from jreturn (not (eq (JR.lexicalField this 'f_inverted) (>= (jm_number_1 (slot-value (JR.lexicalField this 'f_state) 'f_dialogs) (jm_s_1 this 1)) 0.5d0))))))
        (if (equal (JR.lexicalField this 'f_type) "SettingsDialog::ChoiceValue")
            (progn
            (return-from jreturn (not (eq (JR.lexicalField this 'f_inverted) (GDInstructionOperands.jm_compare_3 (jm_compareTo_1 (jm_label_1 (slot-value (JR.lexicalField this 'f_state) 'f_dialogs) (jm_s_1 this 3)) (jm_s_1 this 2)) (jm_p_1 this 1) 0))))))
        (jm_collect_2 this (jm_p_1 this 0) (JR.lexicalField this 'f_selection))
        (setf _operation (JR.substring (JR.lexicalField this 'f_type) (JR.i32 (+ (JR.lastIndexOf (JR.lexicalField this 'f_type) "::") 2))))
        (setf _matched nil)
        (let* ((jitems (JR.lexicalField this 'f_selection)) (jcursor (unless (vectorp jitems) (jm_iterator_0 jitems))) (joffset 0))
        (block jbreak (loop while (if jcursor (jm_hasNext_0 jcursor) (< joffset (length jitems))) do (let ((_layer (if jcursor (jm_next_0 jcursor) (prog1 (aref jitems joffset) (incf joffset)))))
                (block jcontinue
            (setf _dialog (slot-value _layer 'f_dialog))
            (if (eq _dialog (GDSettingsDialog.jstatic_EMPTY))
                (progn
                (return-from jcontinue)))
            (jm_input_2 _dialog (JR.lexicalField this 'f_state) _layer)
            (let ((jswitch _operation))
                (cond
                    ((or (equal jswitch "AddSlider"))
                    (jm_slider_9 _dialog (JR.lexicalField this 'f_state) (jm_s_1 this 1) (jm_s_1 this 2) (jm_n_1 this 3) (jm_n_1 this 4) (jm_n_1 this 5) (jm_n_1 this 6) (jm_s_1 this 7) (jm_s_1 this 8))
                    nil)
                    ((or (equal jswitch "AddChoice"))
                    (jm_choice_6 _dialog (JR.lexicalField this 'f_state) (jm_s_1 this 1) (jm_s_1 this 2) (jm_s_1 this 3) (JR.i32 (jm_n_1 this 4)) (jm_s_1 this 5))
                    nil)
                    ((or (equal jswitch "AddToggle"))
                    (jm_toggle_5 _dialog (JR.lexicalField this 'f_state) (jm_s_1 this 1) (jm_s_1 this 2) (or (JR.equalsIgnoreCase "yes" (jm_p_1 this 3)) (Boolean.jm_parseBoolean_1 (jm_p_1 this 3))) (jm_s_1 this 4))
                    nil)
                    ((or (equal jswitch "SetDescription"))
                    (jm_describe_2 _dialog (jm_s_1 this 1) (jm_s_1 this 2))
                    nil)
                    ((or (equal jswitch "Open"))
                    (jm_open_2 _dialog (JR.lexicalField this 'f_state) _layer)
                    nil)
                    ((or (equal jswitch "IsOpen"))
                    (setf _matched (or _matched (jm_isVisible_0 _layer)))
                    (return-from jcontinue))
                    ((or (equal jswitch "WasClosed"))
                    (setf _matched (or _matched (jm_wasClosed_1 _dialog (jm_frameIndex_0 (JR.lexicalField this 'f_state)))))
                    (return-from jcontinue))
                    ((or (equal jswitch "WasAnySettingChanged"))
                    (setf _matched (or _matched (jm_changed_1 _dialog (jm_frameIndex_0 (JR.lexicalField this 'f_state)))))
                    (return-from jcontinue))
                    ((or (equal jswitch "IsSelectionMoved"))
                    (setf _matched (or _matched (jm_moved_1 _dialog (jm_frameIndex_0 (JR.lexicalField this 'f_state)))))
                    (return-from jcontinue))
                    ((or (equal jswitch "IsButtonClicked"))
                    (setf _matched (or _matched (jm_clicked_1 _dialog (jm_s_1 this 1))))
                    (return-from jcontinue))
                    (t
                    (return-from jreturn nil))))
            (setf _matched t))))))
        (return-from jreturn (not (eq (JR.lexicalField this 'f_inverted) _matched))))))

    
(unless (fboundp 'jm_withAbsorptionSlots_2) (defgeneric jm_withAbsorptionSlots_2 (this p1 p2)))
(defmethod jm_withAbsorptionSlots_2 ((this GDInstruction) _source _target)
  (declare (ignorable this _source _target))
  (let ()
    (block jreturn
        (setf (JR.lexicalField this 'f_absorptionSource) _source)
        (setf (JR.lexicalField this 'f_absorptionTarget) _target)
        (return-from jreturn this))))

    
(unless (fboundp 'jm_execute_2) (defgeneric jm_execute_2 (this p1 p2)))
(defmethod jm_execute_2 ((this GDInstruction) _index _picked)
  (declare (ignorable this _index _picked))
  (let (_operation _key _value _bird _radius _weight _obstacles _obstacle _x _y _target _accepted _gameOver _dialogLayer _matched _layer _label _name _check _clicked _menu _choice _pending _unit _candidate _i _requested _created _boxes _painter _triggers _save _exists _horizontal _vertical _selectedOwner _owner _present _targets _copies _rectangle _masks _masked _painters _beforeFlag _sceneFlag _flagValue _actualFlag _targetLayer _children _destination _globalFlag _activeFlag _button _otherButton _playback _channel _music _angleLayer _previousAngle _angleValue _soundIndex _reference _left _stringField _stringOwner _currentText _serialized _parsed _destinationPath _destinationOwner _globalTextPath _fieldDot _rootField _textPath _textPrefix _numericPath _next _accumulate _stored _prior _result _written _field _root _priorChildValue _path _variableOwner _oldValue _previous _operand _touchScreenFactory _end _animationIndex _frame _player _controllerPlayer _controllerType _controllerName _length _offset _requireHit _pointX _pointY _matchRequired _visibleOnly _joystickPressed _joystick _swipe _booleanOwner _current _variable _item _itemCount _first _parents _matches _found _attached _parent _child _destinationsForDistance _distanceLimit _dx _dy _to _from _sources _source _linked _foundLink _linkedPartners _partner _linkedOwner _partners _nearest _second _sprites _canvas _focus _camera _width _height _top _physicsTarget _sign _scale _layerScale)
  (declare (ignorable _operation _key _value _bird _radius _weight _obstacles _obstacle _x _y _target _accepted _gameOver _dialogLayer _matched _layer _label _name _check _clicked _menu _choice _pending _unit _candidate _i _requested _created _boxes _painter _triggers _save _exists _horizontal _vertical _selectedOwner _owner _present _targets _copies _rectangle _masks _masked _painters _beforeFlag _sceneFlag _flagValue _actualFlag _targetLayer _children _destination _globalFlag _activeFlag _button _otherButton _playback _channel _music _angleLayer _previousAngle _angleValue _soundIndex _reference _left _stringField _stringOwner _currentText _serialized _parsed _destinationPath _destinationOwner _globalTextPath _fieldDot _rootField _textPath _textPrefix _numericPath _next _accumulate _stored _prior _result _written _field _root _priorChildValue _path _variableOwner _oldValue _previous _operand _touchScreenFactory _end _animationIndex _frame _player _controllerPlayer _controllerType _controllerName _length _offset _requireHit _pointX _pointY _matchRequired _visibleOnly _joystickPressed _joystick _swipe _booleanOwner _current _variable _item _itemCount _first _parents _matches _found _attached _parent _child _destinationsForDistance _distanceLimit _dx _dy _to _from _sources _source _linked _foundLink _linkedPartners _partner _linkedOwner _partners _nearest _second _sprites _canvas _focus _camera _width _height _top _physicsTarget _sign _scale _layerScale))
    (block jreturn
        (setf (JR.lexicalField this 'f_context) _picked)
        (jm_clear_0 (JR.lexicalField this 'f_selection))
        (setf (JR.lexicalField this 'f_selected) 0)
        (if (and (not (= (length (JR.lexicalField this 'f_directoryResult)) 0)) (not (jm_equals_1 (GDDirectories.jstatic_OK) (jm_get_2 (JR.lexicalField this 'f_variables) (JR.lexicalField this 'f_scene) (JR.lexicalField this 'f_directoryResult)))))
            (progn
            (return-from jreturn nil)))
        (if (or (or (or (equal (JR.lexicalField this 'f_type) "Absorbus::PlaceImage") (equal (JR.lexicalField this 'f_type) "Absorbus::RemoveWithImage")) (equal (JR.lexicalField this 'f_type) "Absorbus::Absorb")) (equal (JR.lexicalField this 'f_type) "Absorbus::AreGoingNearer"))
            (progn
            (return-from jreturn (not (eq (JR.lexicalField this 'f_inverted) (GDAbsorbus.jm_execute_5 this (JR.lexicalField this 'f_type) _picked (JR.lexicalField this 'f_absorptionSource) (JR.lexicalField this 'f_absorptionTarget)))))))
        (if (JR.startsWith (JR.lexicalField this 'f_type) "JointConnector::")
            (progn
            (return-from jreturn (GDJointConnector.jm_execute_4 this (JR.lexicalField this 'f_type) _picked _index))))
        (if (or (equal (JR.lexicalField this 'f_type) "DungeonGenerator::GenerateDungeonRooms") (equal (JR.lexicalField this 'f_type) "DungeonGenerator::GenerateDungeonCave"))
            (progn
            (return-from jreturn (GDDungeonGenerator.jm_generate_4 this (JR.endsWith (JR.lexicalField this 'f_type) "Cave") (JR.lexicalField this 'f_namedObjects) (JR.lexicalField this 'f_dungeonImages)))))
        (if (equal (JR.lexicalField this 'f_type) "DungeonGenerator::IsRoomEntrance")
            (progn
            (jm_collect_2 this (jm_p_1 this 1) (JR.lexicalField this 'f_selection))
            (return-from jreturn (not (eq (JR.lexicalField this 'f_inverted) (and (not (jm_isEmpty_0 (JR.lexicalField this 'f_selection))) (/= (jm_numericVariable_2 this (slot-value (jm_sourceLayer_1 this (JR.lexicalField this 'f_selection)) 'f_gdObject) "__DungeonGenerator.IsRoomEntrance") 0.0d0)))))))
        (if (JR.startsWith (JR.lexicalField this 'f_type) "DialogueTree::")
            (progn
            (return-from jreturn (not (eq (JR.lexicalField this 'f_inverted) (jm_execute_3 (slot-value (JR.lexicalField this 'f_state) 'f_dialogue) this (JR.substring (JR.lexicalField this 'f_type) (length "DialogueTree::")) (jm_frameIndex_0 (JR.lexicalField this 'f_state))))))))
        (if (JR.startsWith (JR.lexicalField this 'f_type) "BoidsMovement::BoidsMovement::")
            (progn
            (setf _operation (JR.substring (JR.lexicalField this 'f_type) (JR.i32 (+ (JR.lastIndexOf (JR.lexicalField this 'f_type) "::") 2))))
            (if (equal "MoveToObject" _operation)
                (progn
                (jm_collect_2 this (jm_p_1 this 2) (JR.lexicalField this 'f_selection))
                (if (jm_isEmpty_0 (JR.lexicalField this 'f_selection))
                    (progn
                    (return-from jreturn nil)))
                (setf _target (jm_get_1 (JR.lexicalField this 'f_selection) 0))
                (jm_collect_2 this (jm_p_1 this 0) (JR.lexicalField this 'f_selection))
                (setf _weight (jm_n_1 this 3))
                (let* ((jitems (JR.lexicalField this 'f_selection)) (jcursor (unless (vectorp jitems) (jm_iterator_0 jitems))) (joffset 0))
                (block jbreak (loop while (if jcursor (jm_hasNext_0 jcursor) (< joffset (length jitems))) do (let ((_bird (if jcursor (jm_next_0 jcursor) (prog1 (aref jitems joffset) (incf joffset)))))
                        (block jcontinue
                    (jm_seek_3 (slot-value (JR.lexicalField this 'f_state) 'f_flock) _bird _target _weight)))))))
                (if (equal "MoveToPosition" _operation)
                (progn
                (setf _x (jm_n_1 this 2))
                (setf _y (jm_n_1 this 3))
                (setf _weight (jm_n_1 this 4))
                (jm_collect_2 this (jm_p_1 this 0) (JR.lexicalField this 'f_selection))
                (let* ((jitems (JR.lexicalField this 'f_selection)) (jcursor (unless (vectorp jitems) (jm_iterator_0 jitems))) (joffset 0))
                (block jbreak (loop while (if jcursor (jm_hasNext_0 jcursor) (< joffset (length jitems))) do (let ((_bird (if jcursor (jm_next_0 jcursor) (prog1 (aref jitems joffset) (incf joffset)))))
                        (block jcontinue
                    (jm_seek_4 (slot-value (JR.lexicalField this 'f_state) 'f_flock) _bird _x _y _weight)))))))
                (if (equal "AvoidObject" _operation)
                (progn
                (setf _radius (jm_n_1 this 3))
                (setf _weight (jm_n_1 this 4))
                (setf _obstacles (ArrayList.jnew_0))
                (jm_collect_2 this (jm_p_1 this 2) _obstacles)
                (jm_collect_2 this (jm_p_1 this 0) (JR.lexicalField this 'f_selection))
                (let* ((jitems (JR.lexicalField this 'f_selection)) (jcursor (unless (vectorp jitems) (jm_iterator_0 jitems))) (joffset 0))
                (block jbreak (loop while (if jcursor (jm_hasNext_0 jcursor) (< joffset (length jitems))) do (let ((_bird (if jcursor (jm_next_0 jcursor) (prog1 (aref jitems joffset) (incf joffset)))))
                        (block jcontinue
                    (let* ((jitems _obstacles) (jcursor (unless (vectorp jitems) (jm_iterator_0 jitems))) (joffset 0))
                    (block jbreak (loop while (if jcursor (jm_hasNext_0 jcursor) (< joffset (length jitems))) do (let ((_obstacle (if jcursor (jm_next_0 jcursor) (prog1 (aref jitems joffset) (incf joffset)))))
                            (block jcontinue
                        (if (not (eq _bird _obstacle))
                            (progn
                            (jm_avoid_5 (slot-value (JR.lexicalField this 'f_state) 'f_flock) _bird (jm_CenterX_0 (slot-value _obstacle 'f_gdObject)) (jm_CenterY_0 (slot-value _obstacle 'f_gdObject)) _radius _weight))))))))))))))
                (if (JR.startsWith _operation "Set")
                (progn
                (jm_collect_2 this (jm_p_1 this 0) (JR.lexicalField this 'f_selection))
                (setf _key (JR.substring _operation 3))
                (setf _value (jm_n_1 this 2))
                (let* ((jitems (JR.lexicalField this 'f_selection)) (jcursor (unless (vectorp jitems) (jm_iterator_0 jitems))) (joffset 0))
                (block jbreak (loop while (if jcursor (jm_hasNext_0 jcursor) (< joffset (length jitems))) do (let ((_bird (if jcursor (jm_next_0 jcursor) (prog1 (aref jitems joffset) (incf joffset)))))
                        (block jcontinue
                    (jm_set_3 (slot-value (JR.lexicalField this 'f_state) 'f_flock) _bird _key _value)))))))))))
            (return-from jreturn t)))
        (if (or (equal (JR.lexicalField this 'f_type) "GameOverDialog::GameOverDialog::SetScore") (equal (JR.lexicalField this 'f_type) "GameOverDialog::GameOverDialog::IsRetryClicked"))
            (progn
            (jm_collect_2 this (jm_p_1 this 0) (JR.lexicalField this 'f_selection))
            (setf _accepted nil)
            (let* ((jitems (JR.lexicalField this 'f_selection)) (jcursor (unless (vectorp jitems) (jm_iterator_0 jitems))) (joffset 0))
            (block jbreak (loop while (if jcursor (jm_hasNext_0 jcursor) (< joffset (length jitems))) do (let ((_dialogLayer (if jcursor (jm_next_0 jcursor) (prog1 (aref jitems joffset) (incf joffset)))))
                    (block jcontinue
                (setf _gameOver (slot-value _dialogLayer 'f_gameOverDialog))
                (if (eq _gameOver (GDGameOverDialog.jstatic_EMPTY))
                    (progn
                    (return-from jcontinue)))
                (if (JR.endsWith (JR.lexicalField this 'f_type) "::SetScore")
                    (progn
                    (jm_setScore_1 _gameOver (JR.i32 (jm_n_1 this 1)))
                    (setf _accepted t))
                    (progn
                    (setf _accepted (or _accepted (jm_retryClicked_2 _gameOver (JR.lexicalField this 'f_state) _dialogLayer))))))))))
            (return-from jreturn (not (eq (JR.lexicalField this 'f_inverted) _accepted)))))
        (if (and (slot-value (slot-value (JR.lexicalField this 'f_state) 'f_quests) 'f_enabled) (or (or (or (or (or (or (JR.startsWith (JR.lexicalField this 'f_type) "InventoryUI::") (JR.startsWith (JR.lexicalField this 'f_type) "Objectives::")) (JR.startsWith (JR.lexicalField this 'f_type) "ObjectiveMarker::")) (JR.startsWith (JR.lexicalField this 'f_type) "PauseMenu::PauseDialog::")) (equal (JR.lexicalField this 'f_type) "Inventories::SetItemCount")) (equal (JR.lexicalField this 'f_type) "Inventories::SetIsItemEquipped")) (equal (JR.lexicalField this 'f_type) "Inventories::RemoveItem")))
            (progn
            (return-from jreturn (not (eq (JR.lexicalField this 'f_inverted) (jm_process_2 (slot-value (JR.lexicalField this 'f_state) 'f_quests) this (JR.lexicalField this 'f_type)))))))
        (if (JR.startsWith (JR.lexicalField this 'f_type) "CharacterSelector::CharacterSelector::")
            (progn
            (jm_collect_2 this (jm_p_1 this 0) (JR.lexicalField this 'f_selection))
            (setf _operation (JR.substring (JR.lexicalField this 'f_type) (JR.i32 (+ (JR.lastIndexOf (JR.lexicalField this 'f_type) "::") 2))))
            (setf _matched nil)
            (let* ((jitems (JR.lexicalField this 'f_selection)) (jcursor (unless (vectorp jitems) (jm_iterator_0 jitems))) (joffset 0))
            (block jbreak (loop while (if jcursor (jm_hasNext_0 jcursor) (< joffset (length jitems))) do (let ((_layer (if jcursor (jm_next_0 jcursor) (prog1 (aref jitems joffset) (incf joffset)))))
                    (block jcontinue
                (if (not (eq (slot-value _layer 'f_characterSelector) (GDCharacterSelector.jstatic_EMPTY)))
                    (progn
                    (setf _matched (or _matched (jm_process_3 (slot-value _layer 'f_characterSelector) this _layer _operation))))))))))
            (return-from jreturn (not (eq (JR.lexicalField this 'f_inverted) _matched)))))
        (if (JR.startsWith (JR.lexicalField this 'f_type) "WeaponHUD::WeaponHUD::")
            (progn
            (return-from jreturn (jm_weaponHud_0 this))))
        (if (JR.startsWith (JR.lexicalField this 'f_type) "UpgradePicker::UpgradePicker::")
            (progn
            (return-from jreturn (jm_upgradePicker_0 this))))
        (if (JR.startsWith (JR.lexicalField this 'f_type) "DialogueBox::DialogueBox::")
            (progn
            (return-from jreturn (jm_dialogueBox_0 this))))
        (if (equal (JR.lexicalField this 'f_type) "FlashTransitionPainter::FlashTransitionPainter::PaintEffect")
            (progn
            (return-from jreturn (jm_transition_1 this t))))
        (if (equal (JR.lexicalField this 'f_type) "FlashTransitionPainter::FlashTransitionPainter::PaintEffectIsEnd")
            (progn
            (return-from jreturn (jm_transition_1 this nil))))
        (if (or (JR.startsWith (JR.lexicalField this 'f_type) "Shop::ShopDialog::") (JR.startsWith (JR.lexicalField this 'f_type) "Shop::CurrencyCounter::"))
            (progn
            (return-from jreturn (jm_inventory_0 this))))
        (if (equal (JR.lexicalField this 'f_type) "FloatingText::FloatingText::SetText")
            (progn
            (jm_collect_2 this (jm_p_1 this 0) (JR.lexicalField this 'f_selection))
            (if (jm_isEmpty_0 (JR.lexicalField this 'f_selection))
                (progn
                (return-from jreturn nil)))
            (setf _label (jm_get_1 (JR.lexicalField this 'f_selection) (JR.i32 (- (jm_size_0 (JR.lexicalField this 'f_selection)) 1))))
            (setf (slot-value _label 'f_floatingLabel) (jm_s_1 this 2))
            (jm_start_8 (slot-value (JR.lexicalField this 'f_state) 'f_tweens) _label "Notice" nil (- (coerce (jm_getYP_0 _label) 'double-float) (JR.lexicalField this 'f_noticeDistance)) "easeOutQuad" (jm_sceneTime_0 (JR.lexicalField this 'f_state)) (JR.d2l (* 1000.0d0 (JR.lexicalField this 'f_noticeSeconds))) t)
            (return-from jreturn t)))
        (if (or (JR.startsWith (JR.lexicalField this 'f_type) "SettingsDialog::") (JR.startsWith (JR.lexicalField this 'f_type) "PauseMenu::PauseDialog::"))
            (progn
            (return-from jreturn (jm_dialog_0 this))))
        (if (JR.startsWith (JR.lexicalField this 'f_type) "TitleMenu::TitleMenu::")
            (progn
            (setf _name (jm_p_1 this 0))
            (jm_collect_2 this _name (JR.lexicalField this 'f_selection))
            (setf _check (JR.endsWith (JR.lexicalField this 'f_type) "::WasAnyButtonClicked"))
            (setf _clicked nil)
            (let* ((jitems (JR.lexicalField this 'f_selection)) (jcursor (unless (vectorp jitems) (jm_iterator_0 jitems))) (joffset 0))
            (block jbreak (loop while (if jcursor (jm_hasNext_0 jcursor) (< joffset (length jitems))) do (let ((_layer (if jcursor (jm_next_0 jcursor) (prog1 (aref jitems joffset) (incf joffset)))))
                    (block jcontinue
                (setf _menu (slot-value _layer 'f_titleMenu))
                (if (eq _menu (GDTitleMenu.jstatic_EMPTY))
                    (progn
                    (return-from jcontinue)))
                (if (and _check (jm_input_2 _menu (JR.lexicalField this 'f_state) _layer))
                    (progn
                    (jm_put_2 (slot-value (JR.lexicalField this 'f_state) 'f_titleClicks) _name (jm_clicked_0 _menu))
                    (setf _clicked t))
                    (if (JR.endsWith (JR.lexicalField this 'f_type) "::SetButtonEnabled")
                    (progn
                    (jm_enable_2 _menu (jm_s_1 this 1) (or (JR.equalsIgnoreCase "yes" (jm_p_1 this 2)) (JR.equalsIgnoreCase "true" (jm_p_1 this 2)))))
                    (if (or (JR.endsWith (JR.lexicalField this 'f_type) "::ShowMenu") (JR.endsWith (JR.lexicalField this 'f_type) "::HideMenu"))
                    (progn
                    (jm_show_2 _menu _layer (JR.endsWith (JR.lexicalField this 'f_type) "::ShowMenu")))))))))))
            (if (and _check (not _clicked))
                (progn
                (jm_remove_1 (slot-value (JR.lexicalField this 'f_state) 'f_titleClicks) _name)))
            (return-from jreturn (or (not _check) (not (eq (JR.lexicalField this 'f_inverted) _clicked))))))
        (if (> (length (JR.lexicalField this 'f_choiceBounds)) 0)
            (progn
            (jm_collect_2 this (JR.lexicalField this 'f_choiceName) (JR.lexicalField this 'f_selection))
            (let* ((jitems (JR.lexicalField this 'f_selection)) (jcursor (unless (vectorp jitems) (jm_iterator_0 jitems))) (joffset 0))
            (block jbreak (loop while (if jcursor (jm_hasNext_0 jcursor) (< joffset (length jitems))) do (let ((_choice (if jcursor (jm_next_0 jcursor) (prog1 (aref jitems joffset) (incf joffset)))))
                    (block jcontinue
                (if (jm_choiceClicked_2 (JR.lexicalField this 'f_state) _choice (JR.lexicalField this 'f_choiceBounds))
                    (progn
                    (return-from jreturn (not (JR.lexicalField this 'f_inverted))))))))))
            (return-from jreturn (JR.lexicalField this 'f_inverted))))
        (if (or (equal "RTSUnitSelection::IsSelected" (JR.lexicalField this 'f_type)) (equal "RTSUnitSelection::IsPreSelected" (JR.lexicalField this 'f_type)))
            (progn
            (jm_collect_2 this (jm_p_1 this 1) (JR.lexicalField this 'f_selection))
            (setf _pending (JR.endsWith (JR.lexicalField this 'f_type) "::IsPreSelected"))
            (let* ((jitems _picked) (jcursor (unless (vectorp jitems) (jm_iterator_0 jitems))) (joffset 0))
            (block jbreak (loop while (if jcursor (jm_hasNext_0 jcursor) (< joffset (length jitems))) do (let ((_unit (if jcursor (jm_next_0 jcursor) (prog1 (aref jitems joffset) (incf joffset)))))
                    (block jcontinue
                (if (and (not (null _unit)) (jm_contains_1 (JR.lexicalField this 'f_selection) _unit))
                    (progn
                    (return-from jreturn (not (eq (JR.lexicalField this 'f_inverted) (jm_contains_2 (slot-value (JR.lexicalField this 'f_state) 'f_unitSelection) _unit _pending)))))))))))
            (progn
                (setf _i 0)
                (block jbreak (loop while (< _i (jm_size_0 (JR.lexicalField this 'f_selection))) do
                    (block jcontinue
                (setf _candidate (jm_get_1 (JR.lexicalField this 'f_selection) _i))
                (if (and (>= _index 0) (/= _i _index))
                    (progn
                    (return-from jcontinue)))
                (if (not (eq (JR.lexicalField this 'f_inverted) (jm_contains_2 (slot-value (JR.lexicalField this 'f_state) 'f_unitSelection) _candidate _pending)))
                    (progn
                    (return-from jreturn t))))
                    (setf _i (JR.i32 (+ _i 1))))))
            (return-from jreturn nil)))
        (if (equal (JR.lexicalField this 'f_type) "TileMapTools::TileIdAtObject")
            (progn
            (return-from jreturn (jm_gridCell_0 this))))
        (if (>= (JR.lexicalField this 'f_sceneConditionArguments) 0)
            (progn
            (return-from jreturn (jm_evaluateSceneCondition_2 this _index _picked))))
        (setf _name (jm_p_1 this 0))
        (let ((jswitch (JR.lexicalField this 'f_type)))
            (cond
                ((or (equal jswitch "ObjectSlicer::SliceObjectIntoPieces"))
                (return-from jreturn (jm_sliceObjects_1 this _picked)))
                ((or (equal jswitch "CreateByName"))
                (progn
                    (setf _requested (jm_s_1 this 2))
                    (if (not (jm_containsKey_1 (JR.lexicalField this 'f_namedObjects) _requested))
                        (progn
                        (return-from jreturn nil)))
                    (setf _created (jm_create_4 (jm_get_1 (JR.lexicalField this 'f_namedObjects) _requested) (JR.lexicalField this 'f_state) (JR.i32 (jm_n_1 this 3)) (JR.i32 (jm_n_1 this 4)) (jm_s_1 this 5)))
                    (jm_pick_2 this _picked _created)
                    (return-from jreturn t)))
                ((or (equal jswitch "TileMapTools::SnapOnTile") (equal jswitch "TileMapTools::SetTileIdAtObject") (equal jswitch "TileMapTools::RemoveTileAtObject"))
                (return-from jreturn (jm_gridCell_0 this)))
                ((or (equal jswitch "RTSUnitSelection::RTSUnitSelection"))
                (progn
                    (if (= (length (JR.lexicalField this 'f_selectionBoxes)) 0)
                        (progn
                        (return-from jreturn nil)))
                    (setf _boxes (aref (JR.lexicalField this 'f_selectionBoxes) 0))
                    (if (= (jm_size_0 (slot-value _boxes 'f_instances)) 0)
                        (progn
                        (jm_create_4 _boxes (JR.lexicalField this 'f_state) 0 0 (jm_s_1 this 3))))
                    (setf _painter (jm_get_1 (slot-value _boxes 'f_instances) 0))
                    (setf (slot-value (slot-value _painter 'f_gdObject) 'f_zOrder) (JR.i32 (jm_n_1 this 4)))
                    (jm_setPosition_3 _painter (jm_getXP_0 _painter) (jm_getYP_0 _painter) (slot-value (slot-value _painter 'f_gdObject) 'f_zOrder))
                    (jm_updateDepth_1 (JR.lexicalField this 'f_state) _painter)
                    (jm_collect_2 this (jm_p_1 this 1) (JR.lexicalField this 'f_selection))
                    (jm_update_9 (slot-value (JR.lexicalField this 'f_state) 'f_unitSelection) (JR.lexicalField this 'f_state) (JR.lexicalField this 'f_selection) _painter (jm_MouseX_0 (JR.lexicalField this 'f_util)) (jm_MouseY_0 (JR.lexicalField this 'f_util)) (jm_p_1 this 7) (jm_p_1 this 5) (jm_p_1 this 6) (JR.lexicalField this 'f_boxColor))
                    (return-from jreturn t)))
                ((or (equal jswitch "RoomBasedCameraMovement::ActiveRoomChanged"))
                (return-from jreturn (not (eq (JR.lexicalField this 'f_inverted) (slot-value (slot-value (JR.lexicalField this 'f_state) 'f_roomCamera) 'f_changed)))))
                ((or (equal jswitch "RoomBasedCameraMovement::IsCameraMoving"))
                (return-from jreturn (not (eq (JR.lexicalField this 'f_inverted) (slot-value (slot-value (JR.lexicalField this 'f_state) 'f_roomCamera) 'f_moving)))))
                ((or (equal jswitch "RoomBasedCameraMovement::IsCameraZooming"))
                (return-from jreturn (not (eq (JR.lexicalField this 'f_inverted) (slot-value (slot-value (JR.lexicalField this 'f_state) 'f_roomCamera) 'f_zooming)))))
                ((or (equal jswitch "RoomBasedCameraMovement::MoveCameraToActiveRoom"))
                (progn
                    (jm_collect_2 this (jm_p_1 this 1) (JR.lexicalField this 'f_selection))
                    (setf _triggers (ArrayList.jnew_0))
                    (jm_collect_2 this (jm_p_1 this 2) _triggers)
                    (if (jm_isEmpty_0 _triggers)
                        (progn
                        (return-from jreturn nil)))
                    (jm_follow_10 (slot-value (JR.lexicalField this 'f_state) 'f_roomCamera) (JR.lexicalField this 'f_state) (JR.lexicalField this 'f_selection) (slot-value (jm_get_1 _triggers 0) 'f_gdObject) (jm_s_1 this 3) (jm_n_1 this 4) (jm_n_1 this 5) (jm_n_1 this 6) (jm_n_1 this 7) (jm_SceneWindowWidth_0 (JR.lexicalField this 'f_util)) (jm_SceneWindowHeight_0 (JR.lexicalField this 'f_util)))
                    (return-from jreturn t)))
                ((or (equal jswitch "Noise::Create"))
                (jm_putIfAbsent_2 (slot-value (JR.lexicalField this 'f_state) 'f_noiseFrequencies) (jm_s_1 this 1) 1.0d0)
                (return-from jreturn t))
                ((or (equal jswitch "Noise::SetSeed"))
                (jm_setSeed_1 (slot-value (JR.lexicalField this 'f_state) 'f_noise) (JR.i32 (jm_n_1 this 1)))
                (return-from jreturn t))
                ((or (equal jswitch "Noise::SetFrequency"))
                (jm_put_2 (slot-value (JR.lexicalField this 'f_state) 'f_noiseFrequencies) (jm_s_1 this 2) (jm_n_1 this 1))
                (return-from jreturn t))
                ((or (equal jswitch "Noise::SetOctaves"))
                (jm_put_2 (slot-value (JR.lexicalField this 'f_state) 'f_noiseOctaves) (jm_s_1 this 2) (max 1 (JR.i32 (jm_n_1 this 1))))
                (return-from jreturn t))
                ((or (equal jswitch "Noise::SetPersistence"))
                (jm_put_2 (slot-value (JR.lexicalField this 'f_state) 'f_noisePersistence) (jm_s_1 this 2) (jm_n_1 this 1))
                (return-from jreturn t))
                ((or (equal jswitch "Noise::SetLacunarity"))
                (jm_put_2 (slot-value (JR.lexicalField this 'f_state) 'f_noiseLacunarity) (jm_s_1 this 2) (jm_n_1 this 1))
                (return-from jreturn t))
                ((or (equal jswitch "Checkpoints::SaveCheckpoint") (equal jswitch "Checkpoints::CheckpointExist") (equal jswitch "Checkpoints::LoadCheckpoint"))
                (progn
                    (jm_collect_2 this (jm_p_1 this 1) (JR.lexicalField this 'f_selection))
                    (setf _save (JR.endsWith (JR.lexicalField this 'f_type) "::SaveCheckpoint"))
                    (setf _exists (JR.endsWith (JR.lexicalField this 'f_type) "::CheckpointExist"))
                    (if (jm_isEmpty_0 (JR.lexicalField this 'f_selection))
                        (progn
                        (return-from jreturn (and _exists (JR.lexicalField this 'f_inverted)))))
                    (setf _key (jm_s_1 this (if _save 4 (if _exists 2 3))))
                    (setf _horizontal (JR.concat "__Checkpoints.Position.X" _key))
                    (setf _vertical (JR.concat "__Checkpoints.Position.Y" _key))
                    (if _save
                        (progn
                        (setf _x (jm_n_1 this 2))
                        (setf _y (jm_n_1 this 3))
                        (setf _selectedOwner nil)
                        (let* ((jitems (JR.lexicalField this 'f_context)) (jcursor (unless (vectorp jitems) (jm_iterator_0 jitems))) (joffset 0))
                        (block jbreak (loop while (if jcursor (jm_hasNext_0 jcursor) (< joffset (length jitems))) do (let ((_candidate (if jcursor (jm_next_0 jcursor) (prog1 (aref jitems joffset) (incf joffset)))))
                                (block jcontinue
                            (if (jm_contains_1 (JR.lexicalField this 'f_selection) _candidate)
                                (progn
                                (setf _selectedOwner t)
                                nil)))))))
                        (let* ((jitems (JR.lexicalField this 'f_selection)) (jcursor (unless (vectorp jitems) (jm_iterator_0 jitems))) (joffset 0))
                        (block jbreak (loop while (if jcursor (jm_hasNext_0 jcursor) (< joffset (length jitems))) do (let ((_owner (if jcursor (jm_next_0 jcursor) (prog1 (aref jitems joffset) (incf joffset)))))
                                (block jcontinue
                            (if (and _selectedOwner (not (eq _owner (jm_sourceLayer_1 this (JR.lexicalField this 'f_selection)))))
                                (progn
                                (return-from jcontinue)))
                            (jm_set_3 (JR.lexicalField this 'f_variables) (slot-value _owner 'f_gdObject) _horizontal _x)
                            (jm_set_3 (JR.lexicalField this 'f_variables) (slot-value _owner 'f_gdObject) _vertical _y))))))
                        (return-from jreturn t)))
                    (setf _owner (slot-value (jm_sourceLayer_1 this (JR.lexicalField this 'f_selection)) 'f_gdObject))
                    (setf _present (and (jm_has_2 (JR.lexicalField this 'f_variables) _owner _horizontal) (jm_has_2 (JR.lexicalField this 'f_variables) _owner _vertical)))
                    (if _exists
                        (progn
                        (return-from jreturn (not (eq (JR.lexicalField this 'f_inverted) _present)))))
                    (if (and (not _present) (or (JR.equalsIgnoreCase "yes" (jm_p_1 this 4)) (JR.equalsIgnoreCase "true" (jm_p_1 this 4))))
                        (progn
                        (return-from jreturn t)))
                    (setf _x (if _present (JR.i32 (jm_numericVariable_2 this _owner _horizontal)) 0))
                    (setf _y (if _present (JR.i32 (jm_numericVariable_2 this _owner _vertical)) 0))
                    (setf _targets (ArrayList.jnew_0))
                    (jm_collect_2 this (jm_p_1 this 2) _targets)
                    (let* ((jitems _targets) (jcursor (unless (vectorp jitems) (jm_iterator_0 jitems))) (joffset 0))
                    (block jbreak (loop while (if jcursor (jm_hasNext_0 jcursor) (< joffset (length jitems))) do (let ((_target (if jcursor (jm_next_0 jcursor) (prog1 (aref jitems joffset) (incf joffset)))))
                            (block jcontinue
                        (jm_setPosition_3 _target _x _y (jm_getZP_0 _target))
                        (jm_updateGDObject_1 _target 0))))))
                    (return-from jreturn t)))
                ((or (equal jswitch "CreateMultipleCopiesOfObject::CreateMultipleCopiesOfObject"))
                (progn
                    (setf _copies (jm_get_1 (JR.lexicalField this 'f_namedObjects) (jm_p_1 this 1)))
                    (if (null _copies)
                        (progn
                        (return-from jreturn nil)))
                    (jm_createGrid_10 _copies (JR.lexicalField this 'f_state) (JR.i32 (jm_n_1 this 2)) (JR.i32 (jm_n_1 this 3)) (jm_n_1 this 4) (jm_n_1 this 5) (jm_n_1 this 6) (jm_n_1 this 7) (jm_s_1 this 8) (jm_s_1 this 9) (JR.i32 (jm_n_1 this 10)))
                    (return-from jreturn t)))
                ((or (equal jswitch "RectangularFloodFill::RectangularFloodFill"))
                (progn
                    (if (= (length (JR.lexicalField this 'f_floodTiles)) 0)
                        (progn
                        (return-from jreturn nil)))
                    (jm_collect_2 this (jm_p_1 this 1) (JR.lexicalField this 'f_selection))
                    (let* ((jitems (JR.lexicalField this 'f_selection)) (jcursor (unless (vectorp jitems) (jm_iterator_0 jitems))) (joffset 0))
                    (block jbreak (loop while (if jcursor (jm_hasNext_0 jcursor) (< joffset (length jitems))) do (let ((_rectangle (if jcursor (jm_next_0 jcursor) (prog1 (aref jitems joffset) (incf joffset)))))
                            (block jcontinue
                        (jm_fill_6 (aref (JR.lexicalField this 'f_floodTiles) 0) (JR.lexicalField this 'f_state) (slot-value _rectangle 'f_gdObject) (jm_n_1 this 3) (jm_n_1 this 4) (jm_s_1 this 5) (JR.i32 (jm_n_1 this 6))))))))
                    (return-from jreturn t)))
                ((or (equal jswitch "ChatBubble::ChatBubble::DrawChatBubble") (equal jswitch "ChatBubble::ChatBubble::DrawChatBubbleWithNameTag"))
                (jm_collect_2 this _name (JR.lexicalField this 'f_selection))
                (if (or (jm_isEmpty_0 (JR.lexicalField this 'f_selection)) (eq (JR.lexicalField this 'f_bubble) (GDChatBubble.jstatic_NONE)))
                    (progn
                    (return-from jreturn nil)))
                (jm_update_4 (JR.lexicalField this 'f_bubble) (JR.i32 (jm_n_1 this 2)) (JR.i32 (jm_n_1 this 3)) (jm_bubbleString_1 this 0) (jm_bubbleString_1 this 1))
                (return-from jreturn t))
                ((or (equal jswitch "SpriteMasking::Mask"))
                (setf _masks (ArrayList.jnew_0))
                (jm_collect_2 this (jm_p_1 this 2) _masks)
                (if (jm_isEmpty_0 _masks)
                    (progn
                    (return-from jreturn nil)))
                (jm_collect_2 this (jm_p_1 this 1) (JR.lexicalField this 'f_selection))
                (let* ((jitems (JR.lexicalField this 'f_selection)) (jcursor (unless (vectorp jitems) (jm_iterator_0 jitems))) (joffset 0))
                (block jbreak (loop while (if jcursor (jm_hasNext_0 jcursor) (< joffset (length jitems))) do (let ((_masked (if jcursor (jm_next_0 jcursor) (prog1 (aref jitems joffset) (incf joffset)))))
                        (block jcontinue
                    (jm_clipToSprite_3 _masked (jm_get_1 _masks 0) (JR.lexicalField this 'f_maskAnchorX) (JR.lexicalField this 'f_maskAnchorY)))))))
                (return-from jreturn (not (jm_isEmpty_0 (JR.lexicalField this 'f_selection)))))
                ((or (equal jswitch "SpriteMasking::MaskWithShapePainter"))
                (setf _painters (ArrayList.jnew_0))
                (jm_collect_2 this (jm_p_1 this 2) _painters)
                (if (jm_isEmpty_0 _painters)
                    (progn
                    (return-from jreturn nil)))
                (jm_collect_2 this (jm_p_1 this 1) (JR.lexicalField this 'f_selection))
                (let* ((jitems (JR.lexicalField this 'f_selection)) (jcursor (unless (vectorp jitems) (jm_iterator_0 jitems))) (joffset 0))
                (block jbreak (loop while (if jcursor (jm_hasNext_0 jcursor) (< joffset (length jitems))) do (let ((_masked (if jcursor (jm_next_0 jcursor) (prog1 (aref jitems joffset) (incf joffset)))))
                        (block jcontinue
                    (setf (slot-value _masked 'f_fieldMask) (slot-value (jm_get_1 _painters 0) 'f_field)))))))
                (return-from jreturn (not (jm_isEmpty_0 (JR.lexicalField this 'f_selection)))))
                ((or (equal jswitch "CurvedMovement::CreatePathFromSvg"))
                (jm_create_2 (slot-value (JR.lexicalField this 'f_state) 'f_curves) (jm_s_1 this 1) (jm_s_1 this 2))
                (return-from jreturn t))
                ((or (equal jswitch "CurvedMovement::ScalePath"))
                (jm_scale_3 (slot-value (JR.lexicalField this 'f_state) 'f_curves) (jm_s_1 this 1) (jm_n_1 this 2) (jm_n_1 this 3))
                (return-from jreturn t))
                ((or (equal jswitch "SetSceneVariableAsBoolean"))
                (setf _beforeFlag (if (jm_has_2 (JR.lexicalField this 'f_variables) (JR.lexicalField this 'f_scene) _name) (jm_get_2 (JR.lexicalField this 'f_variables) (JR.lexicalField this 'f_scene) _name) nil))
                (setf _sceneFlag (jm_flag_1 this (if (numberp _beforeFlag) (/= (jm_doubleValue_0 _beforeFlag) 0.0d0) (jm_equals_1 t _beforeFlag))))
                (if (numberp _beforeFlag)
                    (progn
                    (jm_set_3 (JR.lexicalField this 'f_variables) (JR.lexicalField this 'f_scene) _name (if _sceneFlag 1 0)))
                    (progn
                    (jm_set_3 (JR.lexicalField this 'f_variables) (JR.lexicalField this 'f_scene) _name _sceneFlag)))
                (return-from jreturn t))
                ((or (equal jswitch "SceneVariableAsBoolean"))
                (setf _flagValue (jm_get_2 (JR.lexicalField this 'f_variables) (JR.lexicalField this 'f_scene) _name))
                (setf _actualFlag (if (numberp _flagValue) (/= (jm_doubleValue_0 _flagValue) 0.0d0) (jm_equals_1 t _flagValue)))
                (return-from jreturn (not (eq (JR.lexicalField this 'f_inverted) (eq _actualFlag (Boolean.jm_parseBoolean_1 (jm_p_1 this 1)))))))
                ((or (equal jswitch "ToggleSceneVariableAsBoolean"))
                (jm_toggle_2 this (JR.lexicalField this 'f_scene) _name)
                (return-from jreturn t))
                ((or (equal jswitch "ToggleGlobalVariableAsBoolean"))
                (jm_toggle_2 this (JR.lexicalField this 'f_game) _name)
                (return-from jreturn t))
                ((or (equal jswitch "PushNumber") (equal jswitch "SceneVariablePushNumber"))
                (jm_resize_5 (JR.lexicalField this 'f_variables) (if (equal (JR.lexicalField this 'f_type) "PushNumber") (jm_owner_1 this _name) (JR.lexicalField this 'f_scene)) _name 0 (jm_n_1 this 1) t)
                (return-from jreturn t))
                ((or (equal jswitch "GlobalVariablePushString") (equal jswitch "PushString"))
                (jm_pushString_3 (JR.lexicalField this 'f_variables) (if (equal (JR.lexicalField this 'f_type) "GlobalVariablePushString") (JR.lexicalField this 'f_game) (jm_owner_1 this _name)) _name (jm_s_1 this 1))
                (return-from jreturn t))
                ((or (equal jswitch "ArrayTools::AppendAll"))
                (jm_appendAll_3 (JR.lexicalField this 'f_variables) (JR.lexicalField this 'f_scene) (jm_p_1 this 1) (jm_p_1 this 2))
                (return-from jreturn t))
                ((or (equal jswitch "ArrayTools::ObjectShuffle"))
                (jm_collect_2 this (jm_p_1 this 1) (JR.lexicalField this 'f_selection))
                (let* ((jitems (JR.lexicalField this 'f_selection)) (jcursor (unless (vectorp jitems) (jm_iterator_0 jitems))) (joffset 0))
                (block jbreak (loop while (if jcursor (jm_hasNext_0 jcursor) (< joffset (length jitems))) do (let ((_targetLayer (if jcursor (jm_next_0 jcursor) (prog1 (aref jitems joffset) (incf joffset)))))
                        (block jcontinue
                    (jm_reorder_3 (JR.lexicalField this 'f_variables) (slot-value _targetLayer 'f_gdObject) (jm_p_1 this 2) t))))))
                (return-from jreturn t))
                ((or (equal jswitch "ArrayTools::Shuffle") (equal jswitch "ArrayTools::Sort"))
                (jm_reorder_3 (JR.lexicalField this 'f_variables) (JR.lexicalField this 'f_scene) (jm_p_1 this 1) (equal (JR.lexicalField this 'f_type) "ArrayTools::Shuffle"))
                (return-from jreturn t))
                ((or (equal jswitch "VariableClearChildren") (equal jswitch "ClearVariableChildren"))
                (setf _owner (jm_owner_1 this _name))
                (setf _children (jm_get_2 (JR.lexicalField this 'f_variables) _owner _name))
                (if (vectorp _children)
                    (progn
                    (jm_set_3 (JR.lexicalField this 'f_variables) _owner _name (JR.newArray nil 0 0)))
                    (if (and (not (null _children)) (jm_isArray_0 (JR.className _children)))
                    (progn
                    (jm_set_3 (JR.lexicalField this 'f_variables) _owner _name (Array.jm_newInstance_2 (jm_getComponentType_0 (JR.className _children)) 0)))
                    (if (typep _children 'HashMap)
                    (progn
                    (jm_clear_0 _children)))))
                (return-from jreturn t))
                ((or (equal jswitch "SceneVariableRemoveAt") (equal jswitch "GlobalVariableRemoveAt"))
                (jm_removeAt_3 (JR.lexicalField this 'f_variables) (if (equal (JR.lexicalField this 'f_type) "GlobalVariableRemoveAt") (JR.lexicalField this 'f_game) (JR.lexicalField this 'f_scene)) _name (JR.i32 (jm_n_1 this 1)))
                (return-from jreturn t))
                ((or (equal jswitch "SceneVariableChildCount"))
                (return-from jreturn (not (eq (JR.lexicalField this 'f_inverted) (jm_matches_2 this (jm_count_2 (JR.lexicalField this 'f_variables) (JR.lexicalField this 'f_scene) _name) 1)))))
                ((or (equal jswitch "RemoveVariableAt"))
                (jm_resize_5 (JR.lexicalField this 'f_variables) (jm_owner_1 this _name) _name (JR.i32 (jm_n_1 this 1)) 0 nil)
                (return-from jreturn t))
                ((or (equal jswitch "VariableRemoveChild"))
                (jm_removeChild_3 (JR.lexicalField this 'f_variables) (jm_owner_1 this _name) _name (jm_s_1 this 1))
                (return-from jreturn t))
                ((or (equal jswitch "VariableChildExists2"))
                (return-from jreturn (not (eq (JR.lexicalField this 'f_inverted) (jm_has_2 (JR.lexicalField this 'f_variables) (jm_owner_1 this _name) (JR.concat (JR.concat _name ".") (JR.str (jm_s_1 this 1))))))))
                ((or (equal jswitch "VariableChildCount"))
                (return-from jreturn (not (eq (JR.lexicalField this 'f_inverted) (jm_matches_2 this (jm_count_2 (JR.lexicalField this 'f_variables) (jm_owner_1 this _name) _name) 1)))))
                ((or (equal jswitch "CompareArgumentAsNumber"))
                (return-from jreturn (not (eq (JR.lexicalField this 'f_inverted) (jm_matches_2 this (jm_number_1 this (GDInstructionOperands.jm_unquote_1 _name)) 1)))))
                ((or (equal jswitch "CopyVariableToArgument") (equal jswitch "CopyVariableToArgument2"))
                (return-from jreturn (jm_copyToArgument_2 this _name (jm_structurePath_1 this (jm_p_1 this 1)))))
                ((or (equal jswitch "CopyArgumentToVariable2"))
                (setf _key (GDInstructionOperands.jm_unquote_1 _name))
                (if (not (jm_containsKey_1 (JR.lexicalField this 'f_arguments) _key))
                    (progn
                    (return-from jreturn nil)))
                (setf _destination (jm_structurePath_1 this (jm_p_1 this 1)))
                (jm_set_3 (JR.lexicalField this 'f_variables) (jm_owner_1 this _destination) _destination (GDInstruction.jm_copyValue_1 (jm_get_1 (JR.lexicalField this 'f_arguments) _key)))
                (return-from jreturn t))
                ((or (equal jswitch "SendAsyncRequest"))
                (jm_request_7 (JR.lexicalField this 'f_state) (jm_s_1 this 0) (jm_s_1 this 1) (jm_s_1 this 2) (jm_s_1 this 3) (jm_p_1 this 4) (jm_p_1 this 5) (JR.newArray nil 0))
                (return-from jreturn t))
                ((or (equal jswitch "UnloadFile"))
                (jm_unloadStorage_1 (JR.lexicalField this 'f_state) (jm_s_1 this 0))
                (return-from jreturn t))
                ((or (equal jswitch "SpatialSound::SetSoundPosition"))
                (jm_positionSound_4 (JR.lexicalField this 'f_game) (JR.i32 (jm_n_1 this 1)) (jm_n_1 this 2) (jm_n_1 this 3) (jm_n_1 this 4))
                (return-from jreturn t))
                ((or (equal jswitch "SpatialSound::SetListenerPosition"))
                (jm_moveListener_3 (JR.lexicalField this 'f_game) (jm_n_1 this 0) (jm_n_1 this 1) (jm_n_1 this 2))
                (return-from jreturn t))
                ((or (equal jswitch "GlobalVariableAsBoolean"))
                (setf _globalFlag (jm_get_2 (JR.lexicalField this 'f_variables) (JR.lexicalField this 'f_game) _name))
                (setf _activeFlag (if (numberp _globalFlag) (/= (jm_doubleValue_0 _globalFlag) 0.0d0) (jm_equals_1 t _globalFlag)))
                (return-from jreturn (not (eq (JR.lexicalField this 'f_inverted) (eq _activeFlag (Boolean.jm_parseBoolean_1 (jm_p_1 this 1)))))))
                ((or (equal jswitch "SetGlobalVariableAsBoolean"))
                (jm_set_3 (JR.lexicalField this 'f_variables) (JR.lexicalField this 'f_game) _name (Boolean.jm_parseBoolean_1 (jm_p_1 this 1)))
                (return-from jreturn t))
                ((or (equal jswitch "GlobalVolume"))
                (return-from jreturn (not (eq (JR.lexicalField this 'f_inverted) (jm_matches_2 this (jm_masterVolume_0 (JR.lexicalField this 'f_game)) 1)))))
                ((or (equal jswitch "Toolbar::SelectedTool"))
                (return-from jreturn (not (eq (JR.lexicalField this 'f_inverted) (GDInstructionOperands.jm_compare_3 (jm_compareTo_1 (slot-value (JR.lexicalField this 'f_state) 'f_selectedTool) (jm_s_1 this 2)) (jm_p_1 this 1) 0)))))
                ((or (equal jswitch "Toolbar::SetTool"))
                (setf (slot-value (JR.lexicalField this 'f_state) 'f_selectedTool) (jm_s_1 this 2))
                (jm_collect_2 this (jm_p_1 this 1) (JR.lexicalField this 'f_selection))
                (let* ((jitems (JR.lexicalField this 'f_selection)) (jcursor (unless (vectorp jitems) (jm_iterator_0 jitems))) (joffset 0))
                (block jbreak (loop while (if jcursor (jm_hasNext_0 jcursor) (< joffset (length jitems))) do (let ((_button (if jcursor (jm_next_0 jcursor) (prog1 (aref jitems joffset) (incf joffset)))))
                        (block jcontinue
                    (jm_setSwitch_2 (JR.lexicalField this 'f_state) _button (jm_equals_1 (slot-value (JR.lexicalField this 'f_state) 'f_selectedTool) (jm_get_2 (JR.lexicalField this 'f_variables) (slot-value _button 'f_gdObject) "BuildingName"))))))))
                (return-from jreturn t))
                ((or (equal jswitch "Toolbar::UpdateToolSelection"))
                (jm_collect_2 this (jm_p_1 this 1) (JR.lexicalField this 'f_selection))
                (let* ((jitems (JR.lexicalField this 'f_selection)) (jcursor (unless (vectorp jitems) (jm_iterator_0 jitems))) (joffset 0))
                (block jbreak (loop while (if jcursor (jm_hasNext_0 jcursor) (< joffset (length jitems))) do (let ((_button (if jcursor (jm_next_0 jcursor) (prog1 (aref jitems joffset) (incf joffset)))))
                        (block jcontinue
                    (if (jm_justSwitched_2 (JR.lexicalField this 'f_state) _button t)
                        (progn
                        (let* ((jitems (JR.lexicalField this 'f_selection)) (jcursor (unless (vectorp jitems) (jm_iterator_0 jitems))) (joffset 0))
                        (block jbreak (loop while (if jcursor (jm_hasNext_0 jcursor) (< joffset (length jitems))) do (let ((_otherButton (if jcursor (jm_next_0 jcursor) (prog1 (aref jitems joffset) (incf joffset)))))
                                (block jcontinue
                            (if (not (eq _otherButton _button))
                                (progn
                                (jm_setSwitch_2 (JR.lexicalField this 'f_state) _otherButton nil))))))))
                        nil)))))))
                (setf (slot-value (JR.lexicalField this 'f_state) 'f_selectedTool) "None")
                (let* ((jitems (JR.lexicalField this 'f_selection)) (jcursor (unless (vectorp jitems) (jm_iterator_0 jitems))) (joffset 0))
                (block jbreak (loop while (if jcursor (jm_hasNext_0 jcursor) (< joffset (length jitems))) do (let ((_button (if jcursor (jm_next_0 jcursor) (prog1 (aref jitems joffset) (incf joffset)))))
                        (block jcontinue
                    (if (jm_checked_1 (JR.lexicalField this 'f_state) _button)
                        (progn
                        (setf (slot-value (JR.lexicalField this 'f_state) 'f_selectedTool) (JR.str (jm_get_2 (JR.lexicalField this 'f_variables) (slot-value _button 'f_gdObject) "BuildingName")))
                        nil)))))))
                (return-from jreturn t))
                ((or (equal jswitch "SetGlobalVolume") (equal jswitch "ModGlobalVolume"))
                (jm_setMasterVolume_1 (JR.lexicalField this 'f_game) (jm_adjusted_2 this (jm_masterVolume_0 (JR.lexicalField this 'f_game)) 1))
                (return-from jreturn t))
                ((or (equal jswitch "SetSoundChannelPitch") (equal jswitch "SetSoundChannelVolume") (equal jswitch "SetMusicChannelVolume") (equal jswitch "ModVolumeMusicCanal") (equal jswitch "ModPitchMusicChannel") (equal jswitch "ModPlayingOffsetMusicChannel") (equal jswitch "ModPlayingOffsetSoundChannel"))
                (return-from jreturn (jm_adjustAudioChannel_0 this)))
                ((or (equal jswitch "SoundChannelPlayingOffset") (equal jswitch "MusicChannelPlayingOffset"))
                (setf _playback (jm_get_1 (if (equal "SoundChannelPlayingOffset" (JR.lexicalField this 'f_type)) (slot-value (JR.lexicalField this 'f_game) 'f_soundChannels) (slot-value (JR.lexicalField this 'f_game) 'f_musicChannels)) (JR.i32 (jm_n_1 this 1))))
                (return-from jreturn (not (eq (JR.lexicalField this 'f_inverted) (jm_matches_2 this (if (null _playback) 0 (/ (coerce (jm_getMediaTime_0 (slot-value _playback 'f_player)) 'double-float) 1000000.0d0)) 2)))))
                ((or (equal jswitch "SoundChannelPitch"))
                (return-from jreturn (not (eq (JR.lexicalField this 'f_inverted) (jm_matches_2 this (GDGlobals.jm_pitch_1 (jm_get_1 (slot-value (JR.lexicalField this 'f_game) 'f_soundChannels) (JR.i32 (jm_n_1 this 1)))) 2)))))
                ((or (equal jswitch "StopSoundChannel"))
                (jm_stopSoundChannel_1 (JR.lexicalField this 'f_game) (JR.i32 (jm_n_1 this 1)))
                (return-from jreturn t))
                ((or (equal jswitch "StopMusicChannel"))
                (jm_stopMusicChannel_1 (JR.lexicalField this 'f_game) (JR.i32 (jm_n_1 this 1)))
                (return-from jreturn t))
                ((or (equal jswitch "UnloadAllAudio"))
                (jm_unloadAllAudio_1 (JR.lexicalField this 'f_game) (JR.lexicalField this 'f_channels))
                (return-from jreturn t))
                ((or (equal jswitch "MusicPlaying"))
                (return-from jreturn (not (eq (JR.lexicalField this 'f_inverted) (jm_musicPlaying_1 (JR.lexicalField this 'f_game) (JR.i32 (jm_n_1 this 1)))))))
                ((or (equal jswitch "MusicPaused"))
                (return-from jreturn (not (eq (JR.lexicalField this 'f_inverted) (jm_musicPaused_1 (JR.lexicalField this 'f_game) (JR.i32 (jm_n_1 this 1)))))))
                ((or (equal jswitch "SoundChannelVolume"))
                (progn
                    (setf _channel (jm_get_1 (slot-value (JR.lexicalField this 'f_game) 'f_soundChannels) (JR.i32 (jm_n_1 this 1))))
                    (return-from jreturn (not (eq (JR.lexicalField this 'f_inverted) (jm_matches_2 this (if (null _channel) 0 (+ (slot-value _channel 'f_volume) (slot-value _channel 'f_volumeFraction))) 2))))))
                ((or (equal jswitch "MusicChannelVolume") (equal jswitch "MusicCanalVolume"))
                (setf _music (jm_get_1 (slot-value (JR.lexicalField this 'f_game) 'f_musicChannels) (JR.i32 (jm_n_1 this 1))))
                (return-from jreturn (not (eq (JR.lexicalField this 'f_inverted) (jm_matches_2 this (if (null _music) 0 (+ (slot-value _music 'f_volume) (slot-value _music 'f_volumeFraction))) 2)))))
                ((or (equal jswitch "FileSystem::MakeDirectory") (equal jswitch "FileSystem.MakeDirectory"))
                (progn
                    (setf _created (jm_makeDirectory_1 (GDDirectories.jm_getInstance_0) (jm_s_1 this 0)))
                    (if (not (= (length (jm_p_1 this 1)) 0))
                        (progn
                        (jm_set_3 (JR.lexicalField this 'f_variables) (JR.lexicalField this 'f_scene) (jm_p_1 this 1) (if _created (GDDirectories.jstatic_OK) (GDDirectories.jstatic_ERROR)))))
                    (return-from jreturn _created)))
                ((or (equal jswitch "Screenshot::TakeScreenshot"))
                (jm_save_1 (GDScreenshot.jm_getInstance_0) (jm_s_1 this 1))
                (return-from jreturn t))
                ((or (equal jswitch "ShowLayer") (equal jswitch "HideLayer"))
                (jm_setLayerVisible_2 (JR.lexicalField this 'f_state) (jm_s_1 this 1) (equal (JR.lexicalField this 'f_type) "ShowLayer"))
                (return-from jreturn t))
                ((or (equal jswitch "LayerVisible"))
                (return-from jreturn (not (eq (JR.lexicalField this 'f_inverted) (jm_layerVisible_1 (JR.lexicalField this 'f_state) (jm_s_1 this 1))))))
                ((or (equal jswitch "SetWindowTitle"))
                (jm_setTitle_1 (slot-value (ABToGBUtil.jm_getInstance_0) 'f_abCanvas) (jm_s_1 this 1))
                (return-from jreturn t))
                ((or (equal jswitch "SetAdaptGameResolutionAtRuntime"))
                (jm_setAdaptResolution_3 (JR.lexicalField this 'f_util) (or (or (equal "yes" (jm_p_1 this 1)) (equal "oui" (jm_p_1 this 1))) (Boolean.jm_parseBoolean_1 (jm_p_1 this 1))) (if (>= (length (JR.lexicalField this 'f_parameters)) 4) (JR.i32 (jm_n_1 this 2)) 0) (if (>= (length (JR.lexicalField this 'f_parameters)) 4) (JR.i32 (jm_n_1 this 3)) 0))
                (return-from jreturn t))
                ((or (equal jswitch "SetGameResolutionResizeMode"))
                (jm_setResizeMode_1 (JR.lexicalField this 'f_util) (jm_s_1 this 1))
                (return-from jreturn t))
                ((or (equal jswitch "HideCursor") (equal jswitch "CacheSouris"))
                (jm_setVisible_1 (GDPointer.jm_getInstance_0) nil)
                (return-from jreturn t))
                ((or (equal jswitch "ShowCursor") (equal jswitch "MontreSouris"))
                (jm_setVisible_1 (GDPointer.jm_getInstance_0) t)
                (return-from jreturn t))
                ((or (equal jswitch "IsMouseInsideCanvas"))
                (return-from jreturn (not (eq (JR.lexicalField this 'f_inverted) (jm_mouseInsideCanvas_0 (JR.lexicalField this 'f_util))))))
                ((or (equal jswitch "CameraBorderLeft"))
                (return-from jreturn (not (eq (JR.lexicalField this 'f_inverted) (jm_matches_2 this (jm_cameraLeft_1 (JR.lexicalField this 'f_state) (jm_s_1 this 1)) 3)))))
                ((or (equal jswitch "CameraBorderTop"))
                (return-from jreturn (not (eq (JR.lexicalField this 'f_inverted) (jm_matches_2 this (jm_cameraTop_1 (JR.lexicalField this 'f_state) (jm_s_1 this 1)) 3)))))
                ((or (equal jswitch "CameraBorderRight"))
                (return-from jreturn (not (eq (JR.lexicalField this 'f_inverted) (jm_matches_2 this (JR.i32 (+ (jm_cameraLeft_1 (JR.lexicalField this 'f_state) (jm_s_1 this 1)) (jm_SceneWindowWidth_0 (JR.lexicalField this 'f_util)))) 3)))))
                ((or (equal jswitch "CameraBorderBottom"))
                (return-from jreturn (not (eq (JR.lexicalField this 'f_inverted) (jm_matches_2 this (JR.i32 (+ (jm_cameraTop_1 (JR.lexicalField this 'f_state) (jm_s_1 this 1)) (jm_SceneWindowHeight_0 (JR.lexicalField this 'f_util)))) 3)))))
                ((or (equal jswitch "CameraAngle"))
                (return-from jreturn (not (eq (JR.lexicalField this 'f_inverted) (jm_matches_2 this (jm_getOrDefault_2 (slot-value (JR.lexicalField this 'f_state) 'f_cameraAngles) (jm_s_1 this 3) 0.0d0) 1)))))
                ((or (equal jswitch "SetCameraAngle") (equal jswitch "RotateCamera"))
                (setf _angleLayer (jm_s_1 this 3))
                (setf _previousAngle (jm_getOrDefault_2 (slot-value (JR.lexicalField this 'f_state) 'f_cameraAngles) _angleLayer 0.0d0))
                (setf _angleValue (jm_n_1 this 2))
                (let ((jswitch (jm_p_1 this 1)))
                    (cond
                        ((or (equal jswitch "+"))
                        (setf _angleValue (+ _previousAngle _angleValue))
                        nil)
                        ((or (equal jswitch "-"))
                        (setf _angleValue (- _previousAngle _angleValue))
                        nil)
                        ((or (equal jswitch "*"))
                        (setf _angleValue (* _previousAngle _angleValue))
                        nil)
                        ((or (equal jswitch "/"))
                        (if (= _angleValue 0.0d0)
                            (progn
                            (return-from jreturn nil)))
                        (setf _angleValue (/ _previousAngle _angleValue))
                        nil)
                        ((or (equal jswitch "=") (equal jswitch ""))
                        nil)
                        (t
                        (JR.throw (JR.newException "IllegalArgumentException" (JR.concat "Camera rotation operator " (JR.str (jm_p_1 this 1))))))))
                (jm_put_2 (slot-value (JR.lexicalField this 'f_state) 'f_cameraAngles) _angleLayer _angleValue)
                (return-from jreturn t))
                ((or (equal jswitch "SetGameResolutionSize"))
                (jm_setResolution_2 (JR.lexicalField this 'f_util) (JR.i32 (jm_n_1 this 1)) (JR.i32 (jm_n_1 this 2)))
                (return-from jreturn t))
                ((or (equal jswitch "FollowObjectsWithCamera::FollowObjectsWithCamera") (equal jswitch "FollowObjectsWithCamera::FollowMultipleObjectsWithCamera"))
                (return-from jreturn (jm_followGroup_0 this)))
                ((or (equal jswitch "CopyCameraSettings::CopyCameraSettings"))
                (return-from jreturn (jm_copyView_0 this)))
                ((or (equal jswitch "TravelToRandomPositions::TravelToRandomPositions"))
                (return-from jreturn (jm_travel_2 this _index _picked)))
                ((or (equal jswitch "Tween::TweenSceneVariableNumber3"))
                (jm_startSceneVariable_8 (slot-value (JR.lexicalField this 'f_state) 'f_tweens) (JR.lexicalField this 'f_scene) (JR.lexicalField this 'f_variables) (jm_s_1 this 1) (jm_structurePath_1 this (jm_p_1 this 2)) (jm_n_1 this 3) (jm_s_1 this 4) (jm_sceneTime_0 (JR.lexicalField this 'f_state)) (JR.round (* 1000.0d0 (jm_n_1 this 5))))
                (return-from jreturn t))
                ((or (equal jswitch "Tween::TweenCameraPosition"))
                (jm_startCamera_7 (slot-value (JR.lexicalField this 'f_state) 'f_tweens) (JR.lexicalField this 'f_state) (jm_s_1 this 1) (jm_s_1 this 4) (- (jm_n_1 this 2) (/ (coerce (jm_SceneWindowWidth_0 (JR.lexicalField this 'f_util)) 'double-float) 2.0d0)) (- (jm_n_1 this 3) (/ (coerce (jm_SceneWindowHeight_0 (JR.lexicalField this 'f_util)) 'double-float) 2.0d0)) (jm_s_1 this 6) (JR.round (jm_n_1 this 5)))
                (return-from jreturn t))
                ((or (equal jswitch "ZoomCamera"))
                (jm_setCameraZoom_2 (JR.lexicalField this 'f_state) (jm_s_1 this 2) (jm_n_1 this 1))
                (return-from jreturn t))
                ((or (equal jswitch "SetCameraCenterX"))
                (return-from jreturn (jm_moveCamera_1 this t)))
                ((or (equal jswitch "SetCameraCenterY"))
                (return-from jreturn (jm_moveCamera_1 this nil)))
                ((or (equal jswitch "ClampCamera"))
                (jm_clampCamera_0 this)
                (return-from jreturn t))
                ((or (equal jswitch "DragCameraWithPointer::DragCameraWithPointer"))
                (jm_dragCamera_0 this)
                (return-from jreturn t))
                ((or (equal jswitch "PauseMusicChannel") (equal jswitch "ResumeMusicChannel") (equal jswitch "RePlaySoundCanal") (equal jswitch "PauseSoundCanal") (equal jswitch "FadeMusicVolume") (equal jswitch "FadeSoundVolume"))
                (setf _channel (JR.i32 (jm_n_1 this 1)))
                (if (>= _channel 0)
                    (progn
                    (jm_channel_5 (JR.lexicalField this 'f_state) (JR.lexicalField this 'f_game) _channel (JR.lexicalField this 'f_type) (JR.i32 (jm_n_1 this 2)) (jm_n_1 this 3))))
                (return-from jreturn t))
                ((or (equal jswitch "MouseX") (equal jswitch "CursorX"))
                (return-from jreturn (not (eq (JR.lexicalField this 'f_inverted) (jm_matches_2 this (JR.i32 (+ (jm_MouseX_0 (JR.lexicalField this 'f_util)) (jm_getOrDefault_2 (slot-value (JR.lexicalField this 'f_state) 'f_cameraX) (jm_s_1 this 3) 0))) 1)))))
                ((or (equal jswitch "MouseY") (equal jswitch "SourisY"))
                (return-from jreturn (not (eq (JR.lexicalField this 'f_inverted) (jm_matches_2 this (JR.i32 (+ (jm_MouseY_0 (JR.lexicalField this 'f_util)) (jm_getOrDefault_2 (slot-value (JR.lexicalField this 'f_state) 'f_cameraY) (jm_s_1 this 3) 0))) 1)))))
                ((or (equal jswitch "SoundPaused"))
                (return-from jreturn (not (eq (JR.lexicalField this 'f_inverted) (jm_soundPaused_1 (JR.lexicalField this 'f_game) (JR.i32 (jm_n_1 this 1)))))))
                ((or (equal jswitch "SoundStopped"))
                (return-from jreturn (not (eq (JR.lexicalField this 'f_inverted) (jm_soundStopped_1 (JR.lexicalField this 'f_game) (JR.i32 (jm_n_1 this 1)))))))
                ((or (equal jswitch "SoundPlaying"))
                (setf _soundIndex (JR.i32 (jm_n_1 this 1)))
                (return-from jreturn (not (eq (JR.lexicalField this 'f_inverted) (and (not (jm_soundPaused_1 (JR.lexicalField this 'f_game) _soundIndex)) (not (jm_soundStopped_1 (JR.lexicalField this 'f_game) _soundIndex)))))))
                ((or (equal jswitch "VarScene"))
                (if (JR.contains _name "[")
                    (progn
                    (setf _reference (jm_structurePath_1 this _name))
                    (setf _left (if (jm_has_2 (JR.lexicalField this 'f_variables) (JR.lexicalField this 'f_scene) _reference) (jm_doubleValue_0 (jm_get_2 (JR.lexicalField this 'f_variables) (JR.lexicalField this 'f_scene) _reference)) 0))
                    (return-from jreturn (not (eq (JR.lexicalField this 'f_inverted) (jm_matches_2 this _left 1)))))))
                ((or (equal jswitch "NumberVariable"))
                (return-from jreturn (not (eq (JR.lexicalField this 'f_inverted) (jm_matches_2 this (jm_number_1 this _name) 1)))))
                ((or (equal jswitch "StringVariable"))
                (setf _stringField (if (JR.contains _name "].") (jm_structurePath_1 this _name) _name))
                (setf _stringOwner (jm_owner_1 this _stringField))
                (setf _currentText (if (jm_has_2 (JR.lexicalField this 'f_variables) _stringOwner _stringField) (JR.toString (jm_get_2 (JR.lexicalField this 'f_variables) _stringOwner _stringField)) ""))
                (return-from jreturn (not (eq (JR.lexicalField this 'f_inverted) (GDInstructionOperands.jm_compare_3 (JR.compareTo _currentText (jm_s_1 this 2)) (jm_p_1 this 1) 0)))))
                ((or (equal jswitch "SetStringVariable"))
                (jm_set_3 (JR.lexicalField this 'f_variables) (jm_owner_1 this _name) (if (JR.contains _name "].") (jm_structurePath_1 this _name) _name) (jm_s_1 this 2))
                (return-from jreturn t))
                ((or (equal jswitch "JSONToVariableStructure2") (equal jswitch "JSONToGlobalVariableStructure"))
                (setf _serialized (jm_s_1 this 0))
                (if (= (length _serialized) 0)
                    (progn
                    (return-from jreturn nil)))
                (setf _parsed (JSONObject.jnew_1 _serialized))
                (setf _destinationPath (jm_p_1 this 1))
                (setf _destinationOwner (if (equal (JR.lexicalField this 'f_type) "JSONToVariableStructure2") (JR.lexicalField this 'f_scene) (JR.lexicalField this 'f_game)))
                (if (jm_has_2 (JR.lexicalField this 'f_variables) _destinationOwner _destinationPath)
                    (progn
                    (jm_readStructure_2 this (jm_get_2 (JR.lexicalField this 'f_variables) _destinationOwner _destinationPath) _parsed))
                    (progn
                    (jm_set_3 (JR.lexicalField this 'f_variables) _destinationOwner _destinationPath (jm_jsonValue_1 this _parsed))))
                (return-from jreturn t))
                ((or (equal jswitch "ModVarGlobalTxt"))
                (setf _globalTextPath (jm_structurePath_1 this _name))
                (setf _fieldDot (JR.indexOf _globalTextPath (char-code #\.)))
                (setf _rootField (if (> _fieldDot 0) (JR.substring _globalTextPath 0 _fieldDot) _globalTextPath))
                (if (or (jm_containsKey_1 (slot-value (JR.lexicalField this 'f_game) 'f_implicitStructureStrings) _globalTextPath) (not (jm_has_2 (JR.lexicalField this 'f_variables) (JR.lexicalField this 'f_game) _rootField)))
                    (progn
                    (jm_put_2 (slot-value (JR.lexicalField this 'f_game) 'f_implicitStructureStrings) _globalTextPath (jm_s_1 this 2))
                    (return-from jreturn t)))
                (jm_set_3 (JR.lexicalField this 'f_variables) (JR.lexicalField this 'f_game) _globalTextPath (jm_s_1 this 2))
                (return-from jreturn t))
                ((or (equal jswitch "ModVarGlobal"))
                (jm_set_3 (JR.lexicalField this 'f_variables) (JR.lexicalField this 'f_game) _name (jm_adjusted_2 this (jm_numericVariable_2 this (JR.lexicalField this 'f_game) _name) 1))
                (return-from jreturn t))
                ((or (equal jswitch "ModVarSceneTxt"))
                (setf _textPath (jm_structurePath_1 this _name))
                (setf _textPrefix (if (and (equal "+" (jm_p_1 this 1)) (jm_has_2 (JR.lexicalField this 'f_variables) (JR.lexicalField this 'f_scene) _textPath)) (JR.str (jm_get_2 (JR.lexicalField this 'f_variables) (JR.lexicalField this 'f_scene) _textPath)) ""))
                (jm_set_3 (JR.lexicalField this 'f_variables) (JR.lexicalField this 'f_scene) _textPath (JR.concat _textPrefix (JR.str (jm_s_1 this 2))))
                (return-from jreturn t))
                ((or (equal jswitch "ModVarScene"))
                (setf _numericPath (jm_structurePath_1 this _name))
                (setf _next (jm_n_1 this 2))
                (setf _accumulate (and (JR.contains (jm_p_1 this 2) "TimeDelta(") (or (equal "+" (jm_p_1 this 1)) (equal "-" (jm_p_1 this 1)))))
                (setf _stored (if (or (equal "=" (jm_p_1 this 1)) (not (jm_has_2 (JR.lexicalField this 'f_variables) (JR.lexicalField this 'f_scene) _numericPath))) 0 (jm_doubleValue_0 (jm_get_2 (JR.lexicalField this 'f_variables) (JR.lexicalField this 'f_scene) _numericPath))))
                (setf _prior (if _accumulate (+ _stored (jm_getOrDefault_2 (slot-value (JR.lexicalField this 'f_state) 'f_sceneFractions) _numericPath 0.0d0)) _stored))
                (setf _result 0.0d0)
                (let ((jswitch (jm_p_1 this 1)))
                    (cond
                        ((or (equal jswitch "+"))
                        (setf _result (+ _prior _next))
                        nil)
                        ((or (equal jswitch "-"))
                        (setf _result (- _prior _next))
                        nil)
                        ((or (equal jswitch "*"))
                        (setf _result (* _prior _next))
                        nil)
                        ((or (equal jswitch "/"))
                        (setf _result (/ _prior _next))
                        nil)
                        (t
                        (setf _result _next))))
                (jm_set_3 (JR.lexicalField this 'f_variables) (JR.lexicalField this 'f_scene) _numericPath _result)
                (if (or (JR.contains (jm_p_1 this 2) ".DraggableSliderControl::") (and (and (equal "=" (jm_p_1 this 1)) (or (JR.contains (jm_p_1 this 2) "/") (JR.contains (jm_p_1 this 2) "ExtendedMath::"))) (/= _result (JR.rint _result))))
                    (progn
                    (jm_put_2 (slot-value (JR.lexicalField this 'f_state) 'f_sliderNumbers) _numericPath _result))
                    (progn
                    (jm_remove_1 (slot-value (JR.lexicalField this 'f_state) 'f_sliderNumbers) _numericPath)))
                (if _accumulate
                    (progn
                    (setf _written (jm_doubleValue_0 (jm_get_2 (JR.lexicalField this 'f_variables) (JR.lexicalField this 'f_scene) _numericPath)))
                    (jm_put_2 (slot-value (JR.lexicalField this 'f_state) 'f_sceneFractions) _numericPath (- _result _written)))
                    (progn
                    (jm_remove_1 (slot-value (JR.lexicalField this 'f_state) 'f_sceneFractions) _numericPath)))
                (return-from jreturn t))
                ((or (equal jswitch "SetNumberVariable"))
                (if (and (JR.contains _name "].") (> (JR.indexOf _name (char-code #\[)) 0))
                    (progn
                    (setf _field (jm_structurePath_1 this _name))
                    (setf _root (jm_owner_1 this _field))
                    (setf _priorChildValue (if (equal "=" (jm_p_1 this 1)) 0 (jm_numericVariable_2 this _root _field)))
                    (jm_set_3 (JR.lexicalField this 'f_variables) _root _field (jm_adjusted_2 this _priorChildValue 1))
                    (return-from jreturn t)))
                (if (or (and (and (JR.contains _name ".") (not (JR.startsWith _name "this."))) (jm_has_2 (JR.lexicalField this 'f_variables) (jm_owner_1 this _name) (JR.substring _name 0 (JR.indexOf _name (char-code #\.))))) (and (and (> (JR.indexOf _name (char-code #\[)) 0) (JR.endsWith _name "]")) (jm_has_2 (JR.lexicalField this 'f_variables) (jm_owner_1 this _name) (JR.substring _name 0 (JR.indexOf _name (char-code #\[))))))
                    (progn
                    (setf _path (jm_structurePath_1 this _name))
                    (setf _variableOwner (jm_owner_1 this _path))
                    (setf _oldValue (if (equal "=" (jm_p_1 this 1)) 0 (jm_numericVariable_2 this _variableOwner _path)))
                    (jm_set_3 (JR.lexicalField this 'f_variables) _variableOwner _path (jm_adjusted_2 this _oldValue 1))
                    (return-from jreturn t)))
                (if (and (equal "=" (jm_p_1 this 1)) (jm_has_2 (JR.lexicalField this 'f_variables) (jm_owner_1 this _name) _name))
                    (progn
                    (jm_set_3 (JR.lexicalField this 'f_variables) (jm_owner_1 this _name) _name (jm_n_1 this 2))
                    (return-from jreturn t)))
                (setf _previous (jm_getOrDefault_2 (slot-value (JR.lexicalField this 'f_state) 'f_eventNumbers) _name 0.0d0))
                (setf _operand (jm_n_1 this 2))
                (let ((jswitch (jm_p_1 this 1)))
                    (cond
                        ((or (equal jswitch "+"))
                        (jm_put_2 (slot-value (JR.lexicalField this 'f_state) 'f_eventNumbers) _name (+ _previous _operand))
                        nil)
                        ((or (equal jswitch "-"))
                        (jm_put_2 (slot-value (JR.lexicalField this 'f_state) 'f_eventNumbers) _name (- _previous _operand))
                        nil)
                        ((or (equal jswitch "*"))
                        (jm_put_2 (slot-value (JR.lexicalField this 'f_state) 'f_eventNumbers) _name (* _previous _operand))
                        nil)
                        ((or (equal jswitch "/"))
                        (jm_put_2 (slot-value (JR.lexicalField this 'f_state) 'f_eventNumbers) _name (/ _previous _operand))
                        nil)
                        (t
                        (jm_put_2 (slot-value (JR.lexicalField this 'f_state) 'f_eventNumbers) _name _operand))))
                (return-from jreturn t))
                ((or (equal jswitch "PinchGesture::IsPinching"))
                (return-from jreturn (not (eq (JR.lexicalField this 'f_inverted) (jm_pinching_0 (JR.lexicalField this 'f_state))))))
                ((or (equal jswitch "TouchX") (equal jswitch "TouchY"))
                (setf _horizontal (equal (JR.lexicalField this 'f_type) "TouchX"))
                (return-from jreturn (not (eq (JR.lexicalField this 'f_inverted) (jm_matches_2 this (JR.i32 (+ (jm_touchCoordinate_2 (JR.lexicalField this 'f_state) (JR.i32 (jm_n_1 this 1)) _horizontal) (if _horizontal (jm_cameraLeft_1 (JR.lexicalField this 'f_state) (jm_s_1 this 4)) (jm_cameraTop_1 (JR.lexicalField this 'f_state) (jm_s_1 this 4))))) 2)))))
                ((or (equal jswitch "HasTouchEnded"))
                (return-from jreturn (not (eq (JR.lexicalField this 'f_inverted) (jm_ended_1 (JR.lexicalField this 'f_state) (JR.i32 (jm_n_1 this 1)))))))
                ((or (equal jswitch "SystemInfo::HasTouchScreen"))
                (setf _touchScreenFactory (TouchScreenFactory.jm_getInstance_0))
                (return-from jreturn (not (eq (JR.lexicalField this 'f_inverted) (and (jm_isTouch_0 _touchScreenFactory) (or (not (jm_isFingerControls_0 (GDConfig.jm_getInstance_0))) (not (eq (jm_getTouchScreenType_0 _touchScreenFactory) (slot-value (TouchScreenTypesFactory.jm_getInstance_0) 'f_NOTOUCH)))))))))
                ((or (equal jswitch "SystemInfo::IsPreview"))
                (return-from jreturn (JR.lexicalField this 'f_inverted)))
                ((or (equal jswitch "AnyKeyReleased"))
                (return-from jreturn (not (eq (JR.lexicalField this 'f_inverted) (jm_anyKeyReleased_0 (JR.lexicalField this 'f_state))))))
                ((or (equal jswitch "VoiceRecognition::StartListening"))
                (jm_listen_1 (slot-value (JR.lexicalField this 'f_state) 'f_voiceRecognition) (jm_s_1 this 1))
                (return-from jreturn t))
                ((or (equal jswitch "VoiceRecognition::OnSuccess"))
                (return-from jreturn (not (eq (JR.lexicalField this 'f_inverted) (jm_success_0 (slot-value (JR.lexicalField this 'f_state) 'f_voiceRecognition))))))
                ((or (equal jswitch "VoiceRecognition::OnError"))
                (return-from jreturn (not (eq (JR.lexicalField this 'f_inverted) (jm_failed_0 (slot-value (JR.lexicalField this 'f_state) 'f_voiceRecognition))))))
                ((or (equal jswitch "Gamepads::C_Any_Button_pressed"))
                (return-from jreturn (not (eq (JR.lexicalField this 'f_inverted) (jm_buttonHeld_2 (JR.lexicalField this 'f_state) (JR.i32 (jm_n_1 this 1)) "")))))
                ((or (equal jswitch "Gamepads::C_Button_released"))
                (return-from jreturn (not (eq (JR.lexicalField this 'f_inverted) (jm_buttonReleased_2 (JR.lexicalField this 'f_state) (JR.i32 (jm_n_1 this 1)) (jm_s_1 this 2))))))
                ((or (equal jswitch "SpriteMultitouchJoystick::StickForce") (equal jswitch "SpriteMultitouchJoystick::StickAngle"))
                (return-from jreturn (not (eq (JR.lexicalField this 'f_inverted) (GDInstructionOperands.jm_compare_3 (jm_touchStick_3 (JR.lexicalField this 'f_state) (JR.i32 (jm_n_1 this 3)) (jm_s_1 this 4) (JR.endsWith (JR.lexicalField this 'f_type) "StickAngle")) (jm_p_1 this 1) (jm_n_1 this 2))))))
                ((or (equal jswitch "Gamepads::StickForce"))
                (return-from jreturn (not (eq (JR.lexicalField this 'f_inverted) (GDInstructionOperands.jm_compare_3 (jm_stick_3 (JR.lexicalField this 'f_state) (JR.i32 (jm_n_1 this 3)) (jm_s_1 this 4) nil) (jm_p_1 this 1) (jm_n_1 this 2))))))
                ((or (equal jswitch "Gamepads::IsButtonJustPressed"))
                (return-from jreturn (not (eq (JR.lexicalField this 'f_inverted) (jm_gamepadJustPressed_2 (JR.lexicalField this 'f_state) (JR.i32 (jm_n_1 this 1)) (jm_s_1 this 2))))))
                ((or (equal jswitch "Gamepads::C_any_button_released"))
                (return-from jreturn (not (eq (JR.lexicalField this 'f_inverted) (jm_anyGamepadButtonReleased_1 (JR.lexicalField this 'f_state) (JR.i32 (jm_n_1 this 1)))))))
                ((or (equal jswitch "SpriteMultitouchJoystick::HasTouchStartedOnScreenSide"))
                (return-from jreturn (not (eq (JR.lexicalField this 'f_inverted) (jm_touchBeganOnSide_2 (JR.lexicalField this 'f_state) (JR.equalsIgnoreCase "Left" (jm_s_1 this 2)) (jm_SceneWindowWidth_0 (JR.lexicalField this 'f_util)))))))
                ((or (equal jswitch "Player::IsSteppingOnFloor"))
                (progn
                    (setf _end (JR.i32 (- (length (JR.lexicalField this 'f_parameters)) 1)))
                    (setf _animationIndex (Integer.jm_parseInt_1 (jm_p_1 this _end)))
                    (jm_collect_2 this (jm_p_1 this 1) (JR.lexicalField this 'f_selection))
                    (let* ((jitems (JR.lexicalField this 'f_selection)) (jcursor (unless (vectorp jitems) (jm_iterator_0 jitems))) (joffset 0))
                    (block jbreak (loop while (if jcursor (jm_hasNext_0 jcursor) (< joffset (length jitems))) do (let ((_player (if jcursor (jm_next_0 jcursor) (prog1 (aref jitems joffset) (incf joffset)))))
                            (block jcontinue
                        (if (or (not (jm_grounded_1 (slot-value (JR.lexicalField this 'f_state) 'f_platforms) _player)) (not (equal (jm_p_1 this _animationIndex) (jm_getAnimationFromIndex_1 (slot-value _player 'f_gdObject) (slot-value (slot-value _player 'f_gdObject) 'f_animation)))))
                            (progn
                            (return-from jcontinue)))
                        (setf _frame (jm_getFrame_0 (jm_getIndexedAnimationInterface_0 _player)))
                        (progn
                            (setf _i (JR.i32 (+ _animationIndex 1)))
                            (block jbreak (loop while (< _i _end) do
                                (block jcontinue
                            (if (= _frame (Integer.jm_parseInt_1 (jm_p_1 this _i)))
                                (progn
                                (return-from jreturn (not (JR.lexicalField this 'f_inverted))))))
                                (setf _i (JR.i32 (+ _i 1)))))))))))
                    (return-from jreturn (JR.lexicalField this 'f_inverted))))
                ((or (equal jswitch "MousePointerLock::RequestPointerLock"))
                (jm_request_2 (slot-value (JR.lexicalField this 'f_state) 'f_relativePointer) (jm_MouseX_0 (JR.lexicalField this 'f_util)) (jm_MouseY_0 (JR.lexicalField this 'f_util)))
                (return-from jreturn t))
                ((or (equal jswitch "MousePointerLock::ExitPointerLock"))
                (jm_exit_0 (slot-value (JR.lexicalField this 'f_state) 'f_relativePointer))
                (return-from jreturn t))
                ((or (equal jswitch "MousePointerLock::isPointerActuallyLocked"))
                (return-from jreturn (JR.lexicalField this 'f_inverted)))
                ((or (equal jswitch "MousePointerLock::isPointerLockUnavailable"))
                (return-from jreturn (not (JR.lexicalField this 'f_inverted))))
                ((or (equal jswitch "MousePointerLock::isPointerLocked") (equal jswitch "MousePointerLock::isEmulatingPointerLock"))
                (return-from jreturn (not (eq (JR.lexicalField this 'f_inverted) (jm_active_0 (slot-value (JR.lexicalField this 'f_state) 'f_relativePointer))))))
                ((or (equal jswitch "MousePointerLock::IsMoving"))
                (jm_hover_2 (slot-value (JR.lexicalField this 'f_state) 'f_relativePointer) (jm_MouseX_0 (JR.lexicalField this 'f_util)) (jm_MouseY_0 (JR.lexicalField this 'f_util)))
                (return-from jreturn (not (eq (JR.lexicalField this 'f_inverted) (or (/= (slot-value (slot-value (JR.lexicalField this 'f_state) 'f_relativePointer) 'f_dx) 0.0d0) (/= (slot-value (slot-value (JR.lexicalField this 'f_state) 'f_relativePointer) 'f_dy) 0.0d0))))))
                ((or (equal jswitch "MousePointerLock::MovementX") (equal jswitch "MousePointerLock::MovementY"))
                (jm_hover_2 (slot-value (JR.lexicalField this 'f_state) 'f_relativePointer) (jm_MouseX_0 (JR.lexicalField this 'f_util)) (jm_MouseY_0 (JR.lexicalField this 'f_util)))
                (return-from jreturn (not (eq (JR.lexicalField this 'f_inverted) (jm_matches_2 this (if (JR.endsWith (JR.lexicalField this 'f_type) "MovementX") (slot-value (slot-value (JR.lexicalField this 'f_state) 'f_relativePointer) 'f_dx) (slot-value (slot-value (JR.lexicalField this 'f_state) 'f_relativePointer) 'f_dy)) 1)))))
                ((or (equal jswitch "MousePointerLock::TouchSpeedFactor"))
                (return-from jreturn (not (eq (JR.lexicalField this 'f_inverted) (jm_matches_2 this (slot-value (slot-value (JR.lexicalField this 'f_state) 'f_relativePointer) 'f_touchSpeed) 1)))))
                ((or (equal jswitch "MousePointerLock::SetMovementX"))
                (setf (slot-value (slot-value (JR.lexicalField this 'f_state) 'f_relativePointer) 'f_dx) (jm_adjusted_2 this (slot-value (slot-value (JR.lexicalField this 'f_state) 'f_relativePointer) 'f_dx) 1))
                (return-from jreturn t))
                ((or (equal jswitch "MousePointerLock::SetMovementY"))
                (setf (slot-value (slot-value (JR.lexicalField this 'f_state) 'f_relativePointer) 'f_dy) (jm_adjusted_2 this (slot-value (slot-value (JR.lexicalField this 'f_state) 'f_relativePointer) 'f_dy) 1))
                (return-from jreturn t))
                ((or (equal jswitch "MousePointerLock::SetTouchSpeedFactor"))
                (setf (slot-value (slot-value (JR.lexicalField this 'f_state) 'f_relativePointer) 'f_touchSpeed) (jm_adjusted_2 this (slot-value (slot-value (JR.lexicalField this 'f_state) 'f_relativePointer) 'f_touchSpeed) 1))
                (return-from jreturn t))
                ((or (equal jswitch "CursorMovement::CursorIsMoving"))
                (return-from jreturn (not (eq (JR.lexicalField this 'f_inverted) (jm_cursorMoving_2 (JR.lexicalField this 'f_state) (jm_MouseX_0 (JR.lexicalField this 'f_util)) (jm_MouseY_0 (JR.lexicalField this 'f_util)))))))
                ((or (equal jswitch "CursorMovement::CursorStayStill"))
                (return-from jreturn (not (eq (JR.lexicalField this 'f_inverted) (jm_cursorStill_3 (JR.lexicalField this 'f_state) (jm_MouseX_0 (JR.lexicalField this 'f_util)) (jm_MouseY_0 (JR.lexicalField this 'f_util)) (jm_n_1 this 1))))))
                ((or (equal jswitch "Gamepads::C_Controller_X_is_connected"))
                (return-from jreturn (not (eq (JR.lexicalField this 'f_inverted) (not (jm_isEmpty_0 (jm_gamepadType_1 (JR.lexicalField this 'f_state) (JR.i32 (jm_n_1 this 1)))))))))
                ((or (equal jswitch "Gamepads::C_Controller_type"))
                (progn
                    (setf _controllerPlayer (jm_n_1 this 1))
                    (setf _controllerType (jm_s_1 this 2))
                    (if (or (or (or (< _controllerPlayer 1.0d0) (> _controllerPlayer 5.0d0)) (/= _controllerPlayer (coerce (JR.i32 _controllerPlayer) 'double-float))) (= (length _controllerType) 0))
                        (progn
                        (return-from jreturn (JR.lexicalField this 'f_inverted))))
                    (setf _controllerName (jm_gamepadType_1 (JR.lexicalField this 'f_state) (JR.i32 _controllerPlayer)))
                    (setf _length (length _controllerType))
                    (progn
                        (setf _offset 0)
                        (block jbreak (loop while (<= _offset (JR.i32 (- (length _controllerName) _length))) do
                            (block jcontinue
                        (if (JR.regionMatches _controllerName t _offset _controllerType 0 _length)
                            (progn
                            (return-from jreturn (not (JR.lexicalField this 'f_inverted))))))
                            (setf _offset (JR.i32 (+ _offset 1))))))
                    (return-from jreturn (JR.lexicalField this 'f_inverted))))
                ((or (equal jswitch "Gamepads::C_Axis_pushed") (equal jswitch "SpriteMultitouchJoystick::IsDirectionPushed4Way"))
                (return-from jreturn (not (eq (JR.lexicalField this 'f_inverted) (jm_held_1 (JR.lexicalField this 'f_state) (jm_s_1 this 3))))))
                ((or (equal jswitch "Gamepads::C_Button_pressed"))
                (if (> (jm_gamepadCount_0 (JR.lexicalField this 'f_state)) 0)
                    (progn
                    (return-from jreturn (not (eq (JR.lexicalField this 'f_inverted) (jm_buttonHeld_2 (JR.lexicalField this 'f_state) (JR.i32 (jm_n_1 this 1)) (jm_s_1 this 2)))))))
                (return-from jreturn (not (eq (JR.lexicalField this 'f_inverted) (jm_held_1 (JR.lexicalField this 'f_state) (jm_s_1 this 2))))))
                ((or (equal jswitch "SpriteMultitouchJoystick::IsButtonPressed"))
                (return-from jreturn (not (eq (JR.lexicalField this 'f_inverted) (jm_held_1 (JR.lexicalField this 'f_state) (jm_s_1 this 2))))))
                ((or (equal jswitch "BackButton::onBackButtonPressed"))
                (return-from jreturn (not (eq (JR.lexicalField this 'f_inverted) (jm_justPressed_1 (JR.lexicalField this 'f_state) "Escape")))))
                ((or (equal jswitch "KeyFromTextPressed") (equal jswitch "KeyPressed"))
                (return-from jreturn (not (eq (JR.lexicalField this 'f_inverted) (jm_held_1 (JR.lexicalField this 'f_state) (jm_s_1 this 1))))))
                ((or (equal jswitch "DeviceVibration::StartVibration"))
                (jm_start_1 (slot-value (JR.lexicalField this 'f_state) 'f_vibration) (JR.i32 (jm_n_1 this 0)))
                (return-from jreturn t))
                ((or (equal jswitch "DeviceVibration::StartVibrationPattern"))
                (jm_startPattern_1 (slot-value (JR.lexicalField this 'f_state) 'f_vibration) (jm_s_1 this 0))
                (return-from jreturn t))
                ((or (equal jswitch "SaveState::SetVariableSaveConfiguration"))
                (jm_configure_3 (slot-value (JR.lexicalField this 'f_state) 'f_saves) (jm_p_1 this 1) (or (JR.equalsIgnoreCase "yes" (jm_p_1 this 2)) (Boolean.jm_parseBoolean_1 (jm_p_1 this 2))) (jm_s_1 this 3))
                (return-from jreturn t))
                ((or (equal jswitch "SaveState::SaveJustSucceeded") (equal jswitch "SaveState::SaveJustFailed") (equal jswitch "SaveState::LoadJustSucceeded") (equal jswitch "SaveState::LoadJustFailed"))
                (return-from jreturn (not (eq (JR.lexicalField this 'f_inverted) (jm_completed_3 (slot-value (JR.lexicalField this 'f_state) 'f_saves) (JR.startsWith (JR.lexicalField this 'f_type) "SaveState::Save") (JR.endsWith (JR.lexicalField this 'f_type) "Succeeded") (jm_frameIndex_0 (JR.lexicalField this 'f_state)))))))
                ((or (equal jswitch "SaveState::TimeSinceLastSave") (equal jswitch "SaveState::TimeSinceLastLoad"))
                (return-from jreturn (not (eq (JR.lexicalField this 'f_inverted) (jm_matches_2 this (jm_elapsed_2 (slot-value (JR.lexicalField this 'f_state) 'f_saves) (JR.endsWith (JR.lexicalField this 'f_type) "Save") (jm_sceneTime_0 (JR.lexicalField this 'f_state))) 1)))))
                ((or (equal jswitch "DeviceSensors::ActivateOrientationListener"))
                (jm_listenForOrientation_1 (JR.lexicalField this 'f_state) t)
                (return-from jreturn t))
                ((or (equal jswitch "DeviceSensors::DeactivateOrientationListener"))
                (jm_listenForOrientation_1 (JR.lexicalField this 'f_state) nil)
                (return-from jreturn t))
                ((or (equal jswitch "DeviceSensors::OrientationSensorActive"))
                (return-from jreturn (not (eq (JR.lexicalField this 'f_inverted) (jm_orientationActive_0 (JR.lexicalField this 'f_state))))))
                ((or (equal jswitch "DeviceVibration::StopVibration"))
                (jm_stop_0 (slot-value (JR.lexicalField this 'f_state) 'f_vibration))
                (return-from jreturn t))
                ((or (equal jswitch "ResetTimer"))
                (jm_resetTimer_1 (JR.lexicalField this 'f_state) (jm_s_1 this 1))
                (return-from jreturn t))
                ((or (equal jswitch "NoCollisionPoint") (equal jswitch "AnyCollisionPoint"))
                (progn
                    (setf _requireHit (equal (JR.lexicalField this 'f_type) "AnyCollisionPoint"))
                    (setf _pointX (jm_n_1 this 1))
                    (setf _pointY (jm_n_1 this 2))
                    (jm_collect_2 this _name (JR.lexicalField this 'f_selection))
                    (let* ((jitems (JR.lexicalField this 'f_selection)) (jcursor (unless (vectorp jitems) (jm_iterator_0 jitems))) (joffset 0))
                    (block jbreak (loop while (if jcursor (jm_hasNext_0 jcursor) (< joffset (length jitems))) do (let ((_candidate (if jcursor (jm_next_0 jcursor) (prog1 (aref jitems joffset) (incf joffset)))))
                            (block jcontinue
                        (if (and (not (jm_isDestroyed_0 _candidate)) (jm_contains_3 (slot-value (JR.lexicalField this 'f_state) 'f_platforms) _candidate (JR.i32 (JR.round (+ _pointX (* (JR.lexicalField this 'f_originX) (abs (slot-value (slot-value _candidate 'f_gdObject) 'f_scaleX)))))) (JR.i32 (JR.round (+ _pointY (* (JR.lexicalField this 'f_originY) (abs (slot-value (slot-value _candidate 'f_gdObject) 'f_scaleY))))))))
                            (progn
                            (return-from jreturn (not (eq (JR.lexicalField this 'f_inverted) _requireHit))))))))))
                    (return-from jreturn (eq (JR.lexicalField this 'f_inverted) _requireHit))))
                ((or (equal jswitch "NoCursorOnVisibleObject") (equal jswitch "NoCursorOnObject") (equal jswitch "CursorOnAny"))
                (setf _matchRequired (equal (JR.lexicalField this 'f_type) "CursorOnAny"))
                (setf _visibleOnly (equal (JR.lexicalField this 'f_type) "NoCursorOnVisibleObject"))
                (jm_collect_2 this _name (JR.lexicalField this 'f_selection))
                (let* ((jitems (JR.lexicalField this 'f_selection)) (jcursor (unless (vectorp jitems) (jm_iterator_0 jitems))) (joffset 0))
                (block jbreak (loop while (if jcursor (jm_hasNext_0 jcursor) (< joffset (length jitems))) do (let ((_candidate (if jcursor (jm_next_0 jcursor) (prog1 (aref jitems joffset) (incf joffset)))))
                        (block jcontinue
                    (if (and _visibleOnly (not (jm_isVisible_0 _candidate)))
                        (progn
                        (return-from jcontinue)))
                    (if (and (not (jm_isDestroyed_0 _candidate)) (jm_overPointer_3 (JR.lexicalField this 'f_state) _candidate (jm_MouseX_0 (JR.lexicalField this 'f_util)) (jm_MouseY_0 (JR.lexicalField this 'f_util))))
                        (progn
                        (return-from jreturn (not (eq (JR.lexicalField this 'f_inverted) _matchRequired))))))))))
                (return-from jreturn (eq (JR.lexicalField this 'f_inverted) _matchRequired)))
                ((or (equal jswitch "NoJoystickPressed") (equal jswitch "SpriteMultitouchJoystick::SpriteMultitouchJoystick::IsPressed"))
                (jm_collect_2 this _name (JR.lexicalField this 'f_selection))
                (setf _joystickPressed nil)
                (let* ((jitems (JR.lexicalField this 'f_selection)) (jcursor (unless (vectorp jitems) (jm_iterator_0 jitems))) (joffset 0))
                (block jbreak (loop while (if jcursor (jm_hasNext_0 jcursor) (< joffset (length jitems))) do (let ((_joystick (if jcursor (jm_next_0 jcursor) (prog1 (aref jitems joffset) (incf joffset)))))
                        (block jcontinue
                    (if (jm_pressing_1 (JR.lexicalField this 'f_state) _joystick)
                        (progn
                        (setf _joystickPressed t)
                        nil)))))))
                (return-from jreturn (not (eq (JR.lexicalField this 'f_inverted) (if (equal "NoJoystickPressed" (JR.lexicalField this 'f_type)) (not _joystickPressed) _joystickPressed)))))
                ((or (equal jswitch "MouseButtonFromTextPressed") (equal jswitch "SourisBouton") (equal jswitch "MouseButtonPressed"))
                (return-from jreturn (not (eq (JR.lexicalField this 'f_inverted) (jm_pointerDown_1 (JR.lexicalField this 'f_state) (jm_s_1 this 1))))))
                ((or (equal jswitch "SwipeGesture::EnableSwipeDetection"))
                (setf (slot-value (slot-value (JR.lexicalField this 'f_state) 'f_swipe) 'f_enabled) (Boolean.jm_parseBoolean_1 (jm_p_1 this 1)))
                (if (not (slot-value (slot-value (JR.lexicalField this 'f_state) 'f_swipe) 'f_enabled))
                    (progn
                    (setf (slot-value (slot-value (JR.lexicalField this 'f_state) 'f_swipe) 'f_active) nil)))
                (return-from jreturn t))
                ((or (equal jswitch "SwipeGesture::SetLayer"))
                (setf (slot-value (slot-value (JR.lexicalField this 'f_state) 'f_swipe) 'f_layer) (jm_s_1 this 2))
                (return-from jreturn t))
                ((or (equal jswitch "SwipeGesture::DrawSwipe"))
                (jm_collect_2 this (jm_p_1 this 1) (JR.lexicalField this 'f_selection))
                (if (slot-value (slot-value (JR.lexicalField this 'f_state) 'f_swipe) 'f_active)
                    (progn
                    (let* ((jitems (JR.lexicalField this 'f_selection)) (jcursor (unless (vectorp jitems) (jm_iterator_0 jitems))) (joffset 0))
                    (block jbreak (loop while (if jcursor (jm_hasNext_0 jcursor) (< joffset (length jitems))) do (let ((_painter (if jcursor (jm_next_0 jcursor) (prog1 (aref jitems joffset) (incf joffset)))))
                            (block jcontinue
                        (if (typep (slot-value _painter 'f_primitiveDrawing) 'GDPrimitiveDrawing)
                            (progn
                            (setf _swipe (slot-value (JR.lexicalField this 'f_state) 'f_swipe))
                            (jm_draw_6 (slot-value _painter 'f_primitiveDrawing) nil (JR.i32 (- (slot-value _swipe 'f_x) (jm_getXP_0 _painter))) (JR.i32 (- (slot-value _swipe 'f_y) (jm_getYP_0 _painter))) (JR.i32 (- (slot-value _swipe 'f_lastX) (jm_getXP_0 _painter))) (JR.i32 (- (slot-value _swipe 'f_lastY) (jm_getYP_0 _painter))) (JR.i32 (jm_n_1 this 2))))))))))))
                (return-from jreturn t))
                ((or (equal jswitch "SwipeGesture::IsSwipeInProgress"))
                (return-from jreturn (not (eq (JR.lexicalField this 'f_inverted) (slot-value (slot-value (JR.lexicalField this 'f_state) 'f_swipe) 'f_active)))))
                ((or (equal jswitch "SwipeGesture::HasSwipeJustEnded"))
                (return-from jreturn (not (eq (JR.lexicalField this 'f_inverted) (= (jm_frameIndex_0 (JR.lexicalField this 'f_state)) (slot-value (slot-value (JR.lexicalField this 'f_state) 'f_swipe) 'f_endFrame))))))
                ((or (equal jswitch "SwipeGesture::SwipeDirection_4way"))
                (return-from jreturn (not (eq (JR.lexicalField this 'f_inverted) (jm_direction_1 (slot-value (JR.lexicalField this 'f_state) 'f_swipe) (jm_s_1 this 1))))))
                ((or (equal jswitch "SwipeGesture::Distance") (equal jswitch "SwipeGesture::Duration"))
                (return-from jreturn (not (eq (JR.lexicalField this 'f_inverted) (jm_matches_2 this (jm_value_2 (slot-value (JR.lexicalField this 'f_state) 'f_swipe) (JR.lexicalField this 'f_type) (jm_sceneTime_0 (JR.lexicalField this 'f_state))) 1)))))
                ((or (equal jswitch "AnyKeyPressed"))
                (return-from jreturn (not (eq (JR.lexicalField this 'f_inverted) (jm_anyKeyPressed_0 (JR.lexicalField this 'f_state))))))
                ((or (equal jswitch "NbObjet"))
                (return-from jreturn (not (eq (JR.lexicalField this 'f_inverted) (jm_matches_2 this (jm_countInstances_2 this _name (> (length (JR.lexicalField this 'f_instanceFilters)) 0)) 1)))))
                ((or (equal jswitch "KeyReleased"))
                (return-from jreturn (not (eq (JR.lexicalField this 'f_inverted) (jm_justReleased_1 (JR.lexicalField this 'f_state) (jm_s_1 this 1))))))
                ((or (equal jswitch "MouseButtonReleased"))
                (return-from jreturn (not (eq (JR.lexicalField this 'f_inverted) (jm_pointerReleased_1 (JR.lexicalField this 'f_state) (jm_s_1 this 1))))))
                ((or (equal jswitch "Physics2::GravityY"))
                (jm_changeGravityY_1 (jm_physics_0 (JR.lexicalField this 'f_state)) this)
                (return-from jreturn t))
                ((or (equal jswitch "Physics2::PrismaticJointLimitsEnabled") (equal jswitch "Physics2::PrismaticJointMotorEnabled") (equal jswitch "Physics2::RevoluteJointLimitsEnabled") (equal jswitch "Physics2::RevoluteJointMotorEnabled") (equal jswitch "Physics2::WheelJointMotorEnabled"))
                (return-from jreturn (not (eq (JR.lexicalField this 'f_inverted) (/= (jm_jointValue_2 (jm_physics_0 (JR.lexicalField this 'f_state)) (JR.substring (JR.lexicalField this 'f_type) (length "Physics2::")) (JR.i32 (jm_n_1 this 2))) 0.0d0)))))
                ((or (equal jswitch "Physics2::DistanceJointDampingRatio") (equal jswitch "Physics2::DistanceJointFrequency") (equal jswitch "Physics2::DistanceJointLength") (equal jswitch "Physics2::EnablePrismaticJointLimits") (equal jswitch "Physics2::EnablePrismaticJointMotor") (equal jswitch "Physics2::EnableRevoluteJointMotor") (equal jswitch "Physics2::EnableWheelJointMotor") (equal jswitch "Physics2::FrictionJointMaxForce") (equal jswitch "Physics2::FrictionJointMaxTorque") (equal jswitch "Physics2::GearJointRatio") (equal jswitch "Physics2::MotorJointAngularOffset") (equal jswitch "Physics2::MotorJointCorrectionFactor") (equal jswitch "Physics2::MotorJointMaxForce") (equal jswitch "Physics2::MotorJointMaxTorque") (equal jswitch "Physics2::MotorJointOffset") (equal jswitch "Physics2::MouseJointDampingRatio") (equal jswitch "Physics2::MouseJointFrequency") (equal jswitch "Physics2::MouseJointMaxForce") (equal jswitch "Physics2::PrismaticJointLimits") (equal jswitch "Physics2::PrismaticJointMaxMotorForce") (equal jswitch "Physics2::PrismaticJointMotorSpeed") (equal jswitch "Physics2::RevoluteJointLimits") (equal jswitch "Physics2::RevoluteJointMaxMotorTorque") (equal jswitch "Physics2::RopeJointMaxLength") (equal jswitch "Physics2::WeldJointDampingRatio") (equal jswitch "Physics2::WeldJointFrequency") (equal jswitch "Physics2::WheelJointDampingRatio") (equal jswitch "Physics2::WheelJointFrequency") (equal jswitch "Physics2::RevoluteJointMotorSpeed") (equal jswitch "Physics2::EnableRevoluteJointLimits") (equal jswitch "Physics2::WheelJointMaxMotorTorque") (equal jswitch "Physics2::WheelJointMotorSpeed"))
                (jm_adjustJoint_2 (jm_physics_0 (JR.lexicalField this 'f_state)) (JR.lexicalField this 'f_type) this)
                (return-from jreturn t))
                ((or (equal jswitch "Physics2::Gravity"))
                (jm_gravity_2 (jm_physics_0 (JR.lexicalField this 'f_state)) (jm_n_1 this 2) (jm_n_1 this 3))
                (return-from jreturn t))
                ((or (equal jswitch "Physics2::TimeScale"))
                (jm_timeScale_1 (jm_physics_0 (JR.lexicalField this 'f_state)) (jm_n_1 this 2))
                (return-from jreturn t))
                ((or (equal jswitch "Physics2::JointReactionForce"))
                (return-from jreturn (not (eq (JR.lexicalField this 'f_inverted) (jm_matches_2 this (jm_reactionForce_1 (jm_physics_0 (JR.lexicalField this 'f_state)) (JR.i32 (jm_n_1 this 2))) 3)))))
                ((or (equal jswitch "Physics2::MouseJointTarget"))
                (jm_target_3 (jm_physics_0 (JR.lexicalField this 'f_state)) (JR.i32 (jm_n_1 this 2)) (jm_n_1 this 3) (jm_n_1 this 4))
                (return-from jreturn t))
                ((or (equal jswitch "Physics2::Remove joint"))
                (jm_remove_1 (jm_physics_0 (JR.lexicalField this 'f_state)) (JR.i32 (jm_n_1 this 2)))
                (return-from jreturn t))
                ((or (equal jswitch "HasAnyTouchOrMouseStarted") (equal jswitch "HasAnyTouchStarted"))
                (return-from jreturn (not (eq (JR.lexicalField this 'f_inverted) (slot-value (JR.lexicalField this 'f_state) 'f_touchStarted)))))
                ((or (equal jswitch "KeyFromTextJustPressed"))
                (return-from jreturn (not (eq (JR.lexicalField this 'f_inverted) (jm_justPressed_1 (JR.lexicalField this 'f_state) (jm_s_1 this 1))))))
                ((or (equal jswitch "SetBooleanVariable"))
                (if (JR.contains _name ".")
                    (progn
                    (setf _booleanOwner (jm_owner_1 this _name))
                    (setf _current (and (jm_has_2 (JR.lexicalField this 'f_variables) _booleanOwner _name) (jm_equals_1 t (jm_get_2 (JR.lexicalField this 'f_variables) _booleanOwner _name))))
                    (jm_set_3 (JR.lexicalField this 'f_variables) _booleanOwner _name (jm_flag_1 this _current))
                    (return-from jreturn t)))
                (jm_put_2 (slot-value (JR.lexicalField this 'f_state) 'f_eventNumbers) _name (if (jm_flag_1 this (not (eq (jm_getOrDefault_2 (slot-value (JR.lexicalField this 'f_state) 'f_eventNumbers) _name 0.0d0) 0))) 1.0d0 0.0d0))
                (return-from jreturn t))
                ((or (equal jswitch "BooleanVariable"))
                (if (JR.contains _name ".")
                    (progn
                    (setf _booleanOwner (jm_owner_1 this _name))
                    (setf _current (and (jm_has_2 (JR.lexicalField this 'f_variables) _booleanOwner _name) (jm_equals_1 t (jm_get_2 (JR.lexicalField this 'f_variables) _booleanOwner _name))))
                    (return-from jreturn (not (eq (JR.lexicalField this 'f_inverted) (eq _current (Boolean.jm_parseBoolean_1 (jm_p_1 this 1))))))))
                (return-from jreturn (not (eq (JR.lexicalField this 'f_inverted) (eq (not (eq (jm_getOrDefault_2 (slot-value (JR.lexicalField this 'f_state) 'f_eventNumbers) _name 0.0d0) 0)) (Boolean.jm_parseBoolean_1 (jm_p_1 this 1)))))))
                ((or (equal jswitch "VarGlobalTxt"))
                (progn
                    (setf _variable (jm_structurePath_1 this _name))
                    (setf _value (if (jm_has_2 (JR.lexicalField this 'f_variables) (JR.lexicalField this 'f_game) _variable) (JR.str (jm_get_2 (JR.lexicalField this 'f_variables) (JR.lexicalField this 'f_game) _variable)) (jm_getOrDefault_2 (slot-value (JR.lexicalField this 'f_game) 'f_implicitStructureStrings) _variable "")))
                    (return-from jreturn (not (eq (JR.lexicalField this 'f_inverted) (GDInstructionOperands.jm_compare_3 (jm_compareTo_1 _value (jm_s_1 this 2)) (jm_p_1 this 1) 0))))))
                ((or (equal jswitch "BuiltinCommonInstructions::CompareStrings"))
                (if (and (JR.endsWith _name ".ObjectName()") (jm_hasPointerInput_0 (JR.lexicalField this 'f_state)))
                    (progn
                    (jm_collect_2 this (JR.substring _name 0 (JR.i32 (- (length _name) (length ".ObjectName()")))) (JR.lexicalField this 'f_selection))
                    (let* ((jitems (JR.lexicalField this 'f_selection)) (jcursor (unless (vectorp jitems) (jm_iterator_0 jitems))) (joffset 0))
                    (block jbreak (loop while (if jcursor (jm_hasNext_0 jcursor) (< joffset (length jitems))) do (let ((_candidate (if jcursor (jm_next_0 jcursor) (prog1 (aref jitems joffset) (incf joffset)))))
                            (block jcontinue
                        (if (and (or (jm_pressing_1 (JR.lexicalField this 'f_state) _candidate) (jm_clicked_1 (JR.lexicalField this 'f_state) _candidate)) (GDInstructionOperands.jm_compare_3 (jm_compareTo_1 (slot-value (slot-value _candidate 'f_gdObject) 'f_name) (jm_s_1 this 2)) (jm_p_1 this 1) 0))
                            (progn
                            (return-from jreturn (not (JR.lexicalField this 'f_inverted))))))))))
                    (return-from jreturn (JR.lexicalField this 'f_inverted))))
                (return-from jreturn (not (eq (JR.lexicalField this 'f_inverted) (GDInstructionOperands.jm_compare_3 (JR.compareTo (jm_s_1 this 0) (jm_s_1 this 2)) (jm_p_1 this 1) 0)))))
                ((or (equal jswitch "TimerPaused"))
                (return-from jreturn (not (eq (JR.lexicalField this 'f_inverted) (jm_timerPaused_1 (JR.lexicalField this 'f_state) (jm_s_1 this 1))))))
                ((or (equal jswitch "PauseTimer"))
                (jm_pauseTimer_2 (JR.lexicalField this 'f_state) (jm_s_1 this 1) t)
                (return-from jreturn t))
                ((or (equal jswitch "UnPauseTimer"))
                (jm_pauseTimer_2 (JR.lexicalField this 'f_state) (jm_s_1 this 1) nil)
                (return-from jreturn t))
                ((or (equal jswitch "RepeatEveryXSeconds::Repeat"))
                (return-from jreturn (not (eq (JR.lexicalField this 'f_inverted) (jm_repeatEvery_2 (JR.lexicalField this 'f_state) (jm_s_1 this 1) (jm_n_1 this 2))))))
                ((or (equal jswitch "Timer"))
                (return-from jreturn (not (eq (JR.lexicalField this 'f_inverted) (>= (jm_timerSeconds_1 (JR.lexicalField this 'f_state) (jm_s_1 this 2)) (jm_n_1 this 1))))))
                ((or (equal jswitch "KeyFromTextReleased"))
                (return-from jreturn (not (eq (JR.lexicalField this 'f_inverted) (jm_justReleased_1 (JR.lexicalField this 'f_state) (jm_s_1 this 1))))))
                ((or (equal jswitch "CompareTimer"))
                (return-from jreturn (not (eq (JR.lexicalField this 'f_inverted) (jm_matches_2 this (jm_timerSeconds_1 (JR.lexicalField this 'f_state) (jm_s_1 this 1)) 2)))))
                ((or (equal jswitch "Inventories::HasItem"))
                (setf _item (jm_s_1 this 2))
                (setf _itemCount (JR.concat (JR.concat (JR.concat (JR.concat "Inventories." (JR.str (jm_s_1 this 1))) ".") _item) ".Count"))
                (return-from jreturn (not (eq (JR.lexicalField this 'f_inverted) (and (and (not (= (length _item) 0)) (jm_has_2 (JR.lexicalField this 'f_variables) (JR.lexicalField this 'f_scene) _itemCount)) (> (jm_doubleValue_0 (jm_get_2 (JR.lexicalField this 'f_variables) (JR.lexicalField this 'f_scene) _itemCount)) 0.0d0))))))
                ((or (equal jswitch "Inventories::AddItem") (equal jswitch "Inventories::RemoveItem"))
                (return-from jreturn (jm_processExtensionParams_4 (jm_get_1 (JR.lexicalField this 'f_behaviorExpressions) (JR.lexicalField this 'f_type)) (vector "" (jm_s_1 this 1) (jm_s_1 this 2)) (JR.tagArray "I" (JR.newArray 0 3)) (JR.tagArray "J" (JR.newArray 0 3)) (JR.tagArray "F" (JR.newArray 0.0f0 3)))))
                ((or (equal jswitch "Sticker::IsStuck") (equal jswitch "Sticker::Sticker::IsStuck"))
                (progn
                    (setf _first (if (equal (JR.lexicalField this 'f_type) "Sticker::IsStuck") 1 0))
                    (jm_collect_2 this (jm_p_1 this _first) (JR.lexicalField this 'f_selection))
                    (setf _parents (ArrayList.jnew_0))
                    (jm_collect_2 this (jm_p_1 this (JR.i32 (+ _first 2))) _parents)
                    (if (>= (JR.lexicalField this 'f_resultNode) 0)
                        (progn
                        (setf _matches (jm_picks_1 (JR.lexicalField this 'f_state) (JR.lexicalField this 'f_resultNode)))
                        (jm_reset_0 _matches)
                        (setf _found nil)
                        (let* ((jitems (JR.lexicalField this 'f_selection)) (jcursor (unless (vectorp jitems) (jm_iterator_0 jitems))) (joffset 0))
                        (block jbreak (loop while (if jcursor (jm_hasNext_0 jcursor) (< joffset (length jitems))) do (let ((_child (if jcursor (jm_next_0 jcursor) (prog1 (aref jitems joffset) (incf joffset)))))
                                (block jcontinue
                            (jm_consider_1 _matches _child)
                            (setf _attached nil)
                            (let* ((jitems _parents) (jcursor (unless (vectorp jitems) (jm_iterator_0 jitems))) (joffset 0))
                            (block jbreak (loop while (if jcursor (jm_hasNext_0 jcursor) (< joffset (length jitems))) do (let ((_parent (if jcursor (jm_next_0 jcursor) (prog1 (aref jitems joffset) (incf joffset)))))
                                    (block jcontinue
                                (if (jm_attached_2 (JR.lexicalField this 'f_state) _child _parent)
                                    (progn
                                    (setf _attached t)
                                    nil)))))))
                            (if (not (eq _attached (JR.lexicalField this 'f_inverted)))
                                (progn
                                (jm_include_1 _matches _child)
                                (setf _found t))))))))
                        (return-from jreturn _found)))
                    (let* ((jitems (JR.lexicalField this 'f_selection)) (jcursor (unless (vectorp jitems) (jm_iterator_0 jitems))) (joffset 0))
                    (block jbreak (loop while (if jcursor (jm_hasNext_0 jcursor) (< joffset (length jitems))) do (let ((_child (if jcursor (jm_next_0 jcursor) (prog1 (aref jitems joffset) (incf joffset)))))
                            (block jcontinue
                        (let* ((jitems _parents) (jcursor (unless (vectorp jitems) (jm_iterator_0 jitems))) (joffset 0))
                        (block jbreak (loop while (if jcursor (jm_hasNext_0 jcursor) (< joffset (length jitems))) do (let ((_parent (if jcursor (jm_next_0 jcursor) (prog1 (aref jitems joffset) (incf joffset)))))
                                (block jcontinue
                            (if (jm_attached_2 (JR.lexicalField this 'f_state) _child _parent)
                                (progn
                                (return-from jreturn (not (JR.lexicalField this 'f_inverted)))))))))))))))
                    (return-from jreturn (JR.lexicalField this 'f_inverted))))
                ((or (equal jswitch "Distance"))
                (if (JR.lexicalField this 'f_distanceTargets)
                    (progn
                    (return-from jreturn (jm_selectDistanceTargets_0 this))))
                (if (>= (JR.lexicalField this 'f_resultNode) 0)
                    (progn
                    (return-from jreturn (jm_objects_3 this _name _index _picked))))
                (jm_collect_2 this _name (JR.lexicalField this 'f_selection))
                (setf _destinationsForDistance (ArrayList.jnew_0))
                (jm_collect_2 this (jm_p_1 this 1) _destinationsForDistance)
                (setf _distanceLimit (jm_n_1 this 2))
                (let* ((jitems (JR.lexicalField this 'f_selection)) (jcursor (unless (vectorp jitems) (jm_iterator_0 jitems))) (joffset 0))
                (block jbreak (loop while (if jcursor (jm_hasNext_0 jcursor) (< joffset (length jitems))) do (let ((_from (if jcursor (jm_next_0 jcursor) (prog1 (aref jitems joffset) (incf joffset)))))
                        (block jcontinue
                    (if (jm_isDestroyed_0 _from)
                        (progn
                        (return-from jcontinue)))
                    (let* ((jitems _destinationsForDistance) (jcursor (unless (vectorp jitems) (jm_iterator_0 jitems))) (joffset 0))
                    (block jbreak (loop while (if jcursor (jm_hasNext_0 jcursor) (< joffset (length jitems))) do (let ((_to (if jcursor (jm_next_0 jcursor) (prog1 (aref jitems joffset) (incf joffset)))))
                            (block jcontinue
                        (if (or (eq _from _to) (jm_isDestroyed_0 _to))
                            (progn
                            (return-from jcontinue)))
                        (setf _dx (coerce (JR.i32 (- (jm_CenterX_0 (slot-value _to 'f_gdObject)) (jm_CenterX_0 (slot-value _from 'f_gdObject)))) 'double-float))
                        (setf _dy (coerce (JR.i32 (- (jm_CenterY_0 (slot-value _to 'f_gdObject)) (jm_CenterY_0 (slot-value _from 'f_gdObject)))) 'double-float))
                        (if (not (eq (JR.lexicalField this 'f_inverted) (< (sqrt (+ (* _dx _dx) (* _dy _dy))) _distanceLimit)))
                            (progn
                            (jm_pick_2 this _picked _from)
                            (return-from jreturn t)))))))))))))
                (return-from jreturn nil))
                ((or (equal jswitch "LinkTools::LinkPathFinding::MoveTo") (equal jswitch "LinkTools::LinkPathFinding::ForgetPath") (equal jswitch "LinkTools::LinkPathFinding::HasReachedNode") (equal jswitch "LinkTools::LinkPathFinding::HasReachedDestination") (equal jswitch "LinkTools::LinkPathFinding::IsMoving"))
                (return-from jreturn (not (eq (JR.lexicalField this 'f_inverted) (GDLinkedGrid.jm_pathAction_2 this (JR.substring (JR.lexicalField this 'f_type) (JR.i32 (+ (JR.lastIndexOf (JR.lexicalField this 'f_type) "::") 2))))))))
                ((or (equal jswitch "LinkTools::CanReach"))
                (return-from jreturn (jm_canReach_1 this _picked)))
                ((or (equal jswitch "LinkTools::CanReachWithMaxWeight") (equal jswitch "LinkTools::CanReachWithMaxLength"))
                (return-from jreturn (not (eq (JR.lexicalField this 'f_inverted) (GDLinkedGrid.jm_reach_3 this (JR.lexicalField this 'f_resultNode) (equal (JR.lexicalField this 'f_type) "LinkTools::CanReachWithMaxWeight"))))))
                ((or (equal jswitch "Isometry::SnapObjectToIsometricVirtualGrid"))
                (return-from jreturn (GDLinkedGrid.jm_snap_1 this)))
                ((or (equal jswitch "LinkTools::LinkIsometricRectangularNeighbors"))
                (return-from jreturn (GDLinkedGrid.jm_linkIsometric_1 this)))
                ((or (equal jswitch "MinesweeperFunctions::CalculateGridNeighbors"))
                (return-from jreturn (jm_calculateGridNeighbors_0 this)))
                ((or (equal jswitch "LinkTools::LinkHexagonalNeighbors"))
                (return-from jreturn (jm_linkHexagonalNeighbors_1 this _picked)))
                ((or (equal jswitch "LinkedObjects::PickObjectsLinkedTo"))
                (jm_collect_2 this (jm_p_1 this 1) (JR.lexicalField this 'f_selection))
                (setf _sources (ArrayList.jnew_0))
                (jm_collect_2 this (jm_p_1 this 2) _sources)
                (if (and (not (jm_isEmpty_0 _sources)) (> (length _picked) 0))
                    (progn
                    (setf _source (jm_sourceLayer_1 this _sources))
                    (jm_clear_0 _sources)
                    (jm_add_1 _sources _source)))
                (setf _linked (jm_picks_1 (JR.lexicalField this 'f_state) (JR.lexicalField this 'f_resultNode)))
                (jm_reset_0 _linked)
                (setf _foundLink nil)
                (let* ((jitems (JR.lexicalField this 'f_selection)) (jcursor (unless (vectorp jitems) (jm_iterator_0 jitems))) (joffset 0))
                (block jbreak (loop while (if jcursor (jm_hasNext_0 jcursor) (< joffset (length jitems))) do (let ((_candidate (if jcursor (jm_next_0 jcursor) (prog1 (aref jitems joffset) (incf joffset)))))
                        (block jcontinue
                    (jm_consider_1 _linked _candidate)
                    (let* ((jitems _sources) (jcursor (unless (vectorp jitems) (jm_iterator_0 jitems))) (joffset 0))
                    (block jbreak (loop while (if jcursor (jm_hasNext_0 jcursor) (< joffset (length jitems))) do (let ((_source (if jcursor (jm_next_0 jcursor) (prog1 (aref jitems joffset) (incf joffset)))))
                            (block jcontinue
                        (if (or (jm_contains_1 (slot-value _candidate 'f_linkedGDGameLayerList) _source) (jm_contains_1 (slot-value _source 'f_linkedGDGameLayerList) _candidate))
                            (progn
                            (jm_include_1 _linked _candidate)
                            (if (not _foundLink)
                                (progn
                                (jm_pick_2 this _picked _candidate)))
                            (setf _foundLink t)
                            nil))))))))))))
                (return-from jreturn (not (eq (JR.lexicalField this 'f_inverted) _foundLink))))
                ((or (equal jswitch "LinkedObjects::RemoveLinkBetween"))
                (jm_collect_2 this (jm_p_1 this 1) (JR.lexicalField this 'f_selection))
                (setf _linkedPartners (ArrayList.jnew_0))
                (jm_collect_2 this (jm_p_1 this 2) _linkedPartners)
                (let* ((jitems (JR.lexicalField this 'f_selection)) (jcursor (unless (vectorp jitems) (jm_iterator_0 jitems))) (joffset 0))
                (block jbreak (loop while (if jcursor (jm_hasNext_0 jcursor) (< joffset (length jitems))) do (let ((_source (if jcursor (jm_next_0 jcursor) (prog1 (aref jitems joffset) (incf joffset)))))
                        (block jcontinue
                    (let* ((jitems _linkedPartners) (jcursor (unless (vectorp jitems) (jm_iterator_0 jitems))) (joffset 0))
                    (block jbreak (loop while (if jcursor (jm_hasNext_0 jcursor) (< joffset (length jitems))) do (let ((_partner (if jcursor (jm_next_0 jcursor) (prog1 (aref jitems joffset) (incf joffset)))))
                            (block jcontinue
                        (jm_remove_1 (slot-value _source 'f_linkedGDGameLayerList) _partner)
                        (jm_remove_1 (slot-value _partner 'f_linkedGDGameLayerList) _source)))))))))))
                (return-from jreturn t))
                ((or (equal jswitch "LinkedObjects::RemoveAllLinksOf"))
                (jm_collect_2 this (jm_p_1 this 1) (JR.lexicalField this 'f_selection))
                (let* ((jitems _picked) (jcursor (unless (vectorp jitems) (jm_iterator_0 jitems))) (joffset 0))
                (block jbreak (loop while (if jcursor (jm_hasNext_0 jcursor) (< joffset (length jitems))) do (let ((_selectedOwner (if jcursor (jm_next_0 jcursor) (prog1 (aref jitems joffset) (incf joffset)))))
                        (block jcontinue
                    (if (and (not (null _selectedOwner)) (jm_contains_1 (JR.lexicalField this 'f_selection) _selectedOwner))
                        (progn
                        (jm_clear_0 (JR.lexicalField this 'f_selection))
                        (jm_add_1 (JR.lexicalField this 'f_selection) _selectedOwner)
                        nil)))))))
                (let* ((jitems (JR.lexicalField this 'f_selection)) (jcursor (unless (vectorp jitems) (jm_iterator_0 jitems))) (joffset 0))
                (block jbreak (loop while (if jcursor (jm_hasNext_0 jcursor) (< joffset (length jitems))) do (let ((_linkedOwner (if jcursor (jm_next_0 jcursor) (prog1 (aref jitems joffset) (incf joffset)))))
                        (block jcontinue
                    (GDInstruction.jm_unlinkAll_1 _linkedOwner))))))
                (return-from jreturn t))
                ((or (equal jswitch "RectangleMovement::MoveToNearestCorner") (equal jswitch "RectangleMovement::MoveAlongBorderOfObject"))
                (return-from jreturn (jm_followRectangleBorder_1 this _picked)))
                ((or (equal jswitch "LinkedObjects::LinkObjects"))
                (jm_collect_2 this (jm_p_1 this 1) (JR.lexicalField this 'f_selection))
                (if (and (JR.lexicalField this 'f_createdOrbitTarget) (> (jm_size_0 (JR.lexicalField this 'f_selection)) 1))
                    (progn
                    (jm_clear_0 (jm_subList_2 (JR.lexicalField this 'f_selection) 0 (JR.i32 (- (jm_size_0 (JR.lexicalField this 'f_selection)) 1))))))
                (setf _partners (ArrayList.jnew_0))
                (jm_collect_2 this (jm_p_1 this 2) _partners)
                (if (and (> (length (JR.lexicalField this 'f_instanceFilters)) 0) (= (length _picked) 1))
                    (progn
                    (GDInstruction.jm_restrictLinkSource_2 (JR.lexicalField this 'f_selection) (aref _picked 0))
                    (GDInstruction.jm_restrictLinkSource_2 _partners (aref _picked 0))))
                (if (and (>= (JR.lexicalField this 'f_nearestNode) 0) (jm_containsKey_1 (slot-value (JR.lexicalField this 'f_state) 'f_nearestByNode) (JR.lexicalField this 'f_nearestNode)))
                    (progn
                    (setf _nearest (jm_get_1 (slot-value (JR.lexicalField this 'f_state) 'f_nearestByNode) (JR.lexicalField this 'f_nearestNode)))
                    (if (jm_contains_1 (JR.lexicalField this 'f_selection) _nearest)
                        (progn
                        (jm_clear_0 (JR.lexicalField this 'f_selection))
                        (jm_add_1 (JR.lexicalField this 'f_selection) _nearest)))
                    (if (jm_contains_1 _partners _nearest)
                        (progn
                        (jm_clear_0 _partners)
                        (jm_add_1 _partners _nearest)))))
                (let* ((jitems (JR.lexicalField this 'f_selection)) (jcursor (unless (vectorp jitems) (jm_iterator_0 jitems))) (joffset 0))
                (block jbreak (loop while (if jcursor (jm_hasNext_0 jcursor) (< joffset (length jitems))) do (let ((_first (if jcursor (jm_next_0 jcursor) (prog1 (aref jitems joffset) (incf joffset)))))
                        (block jcontinue
                    (let* ((jitems _partners) (jcursor (unless (vectorp jitems) (jm_iterator_0 jitems))) (joffset 0))
                    (block jbreak (loop while (if jcursor (jm_hasNext_0 jcursor) (< joffset (length jitems))) do (let ((_second (if jcursor (jm_next_0 jcursor) (prog1 (aref jitems joffset) (incf joffset)))))
                            (block jcontinue
                        (GDInstruction.jm_link_2 _first _second)))))))))))
                (return-from jreturn t))
                ((or (equal jswitch "CharacterMovement::ChooseAnimationDirection"))
                (return-from jreturn (jm_objects_3 this (jm_p_1 this 1) _index _picked)))
                ((or (equal jswitch "PickRandomInstance") (equal jswitch "AjoutHasard"))
                (return-from jreturn (jm_objects_3 this (if (= (length (jm_p_1 this 1)) 0) _name (jm_p_1 this 1)) _index _picked)))
                ((or (equal jswitch "ObjectStack::Contains") (equal jswitch "ObjectStack::ContainsAt") (equal jswitch "ObjectStack::HasOnTop") (equal jswitch "ObjectStack::ContainsBetween"))
                (return-from jreturn (jm_objects_3 this (jm_p_1 this 3) _index _picked)))
                ((or (equal jswitch "SnapToGrid::SnapObjectToVirtualGrid"))
                (return-from jreturn (jm_objects_3 this (jm_p_1 this 1) _index _picked)))
                ((or (equal jswitch "AjoutObjConcern") (equal jswitch "PickAllInstances"))
                (jm_collect_2 this (if (= (length (jm_p_1 this 1)) 0) _name (jm_p_1 this 1)) (JR.lexicalField this 'f_selection))
                (return-from jreturn (not (JR.lexicalField this 'f_inverted))))
                ((or (equal jswitch "Raycaster3D::RaycastFromCameraCenter"))
                (return-from jreturn (not (eq (JR.lexicalField this 'f_inverted) (jm_castViewRay_1 this _picked)))))
                ((or (equal jswitch "SceneInstancesCount"))
                (return-from jreturn (not (eq (JR.lexicalField this 'f_inverted) (jm_matches_2 this (jm_countInstances_2 this (jm_p_1 this 1) nil) 2)))))
                ((or (equal jswitch "BuiltinCommonInstructions::CompareNumbers") (equal jswitch "Egal"))
                (return-from jreturn (not (eq (JR.lexicalField this 'f_inverted) (jm_matches_2 this (jm_n_1 this 0) 1)))))
                ((or (equal jswitch "RenderToSprite::RenderObject"))
                (progn
                    (jm_collect_2 this (jm_p_1 this 1) (JR.lexicalField this 'f_selection))
                    (if (jm_isEmpty_0 (JR.lexicalField this 'f_selection))
                        (progn
                        (return-from jreturn nil)))
                    (setf _sprites (ArrayList.jnew_0))
                    (jm_collect_2 this (jm_p_1 this 2) _sprites)
                    (if (jm_isEmpty_0 _sprites)
                        (progn
                        (return-from jreturn nil)))
                    (setf _target (if (JR.lexicalField this 'f_createdOrbitTarget) (jm_get_1 _sprites (JR.i32 (- (jm_size_0 _sprites) 1))) (jm_sourceLayer_1 this _sprites)))
                    (return-from jreturn (jm_renderStroke_2 (JR.lexicalField this 'f_state) (jm_sourceLayer_1 this (JR.lexicalField this 'f_selection)) _target))))
                ((or (equal jswitch "AllBinaryProject::Show"))
                (progn
                    (jm_collect_2 this (jm_p_1 this 1) (JR.lexicalField this 'f_selection))
                    (if (jm_isEmpty_0 (JR.lexicalField this 'f_selection))
                        (progn
                        (return-from jreturn t)))
                    (setf _canvas (jm_pickedViewLayer_0 this))
                    (if (eq (slot-value _canvas 'f_renderView) (GDRenderView.jstatic_EMPTY))
                        (progn
                        (setf (slot-value _canvas 'f_renderView) (GDRenderView.jnew_0))))
                    (jm_showProject_3 (slot-value _canvas 'f_renderView) (jm_s_1 this 2) (JR.i32 (jm_n_1 this 3)) (JR.i32 (jm_n_1 this 4)))
                    (return-from jreturn t)))
                ((or (equal jswitch "RenderToSprite::RenderScene"))
                (progn
                    (jm_collect_2 this (jm_p_1 this 1) (JR.lexicalField this 'f_selection))
                    (if (jm_isEmpty_0 (JR.lexicalField this 'f_selection))
                        (progn
                        (return-from jreturn t)))
                    (setf _target (jm_pickedViewLayer_0 this))
                    (if (eq (slot-value _target 'f_renderView) (GDRenderView.jstatic_EMPTY))
                        (progn
                        (setf (slot-value _target 'f_renderView) (GDRenderView.jnew_0))))
                    (jm_capture_6 (slot-value _target 'f_renderView) (slot-value (JR.lexicalField this 'f_state) 'f_layerManager) (jm_cameraLeft_1 (JR.lexicalField this 'f_state) "") (jm_cameraTop_1 (JR.lexicalField this 'f_state) "") (jm_SceneWindowWidth_0 (JR.lexicalField this 'f_util)) (jm_SceneWindowHeight_0 (JR.lexicalField this 'f_util)) (jm_p_1 this 2))
                    (return-from jreturn t)))
                ((or (equal jswitch "FixCamera"))
                (progn
                    (jm_collect_2 this (jm_p_1 this 1) (JR.lexicalField this 'f_selection))
                    (if (jm_isEmpty_0 (JR.lexicalField this 'f_selection))
                        (progn
                        (return-from jreturn t)))
                    (setf _focus (slot-value (jm_pickedViewLayer_0 this) 'f_gdObject))
                    (setf _camera (jm_s_1 this 6))
                    (setf _width (jm_SceneWindowWidth_0 (JR.lexicalField this 'f_util)))
                    (setf _height (jm_SceneWindowHeight_0 (JR.lexicalField this 'f_util)))
                    (setf _left (max (JR.i32 (jm_n_1 this 2)) (min (JR.i32 (- (JR.i32 (jm_n_1 this 4)) _width)) (JR.i32 (+ (jm_X_0 _focus) (JR.idiv (JR.i32 (- (slot-value _focus 'f_width) _width)) 2))))))
                    (setf _top (max (JR.i32 (jm_n_1 this 3)) (min (JR.i32 (- (JR.i32 (jm_n_1 this 5)) _height)) (JR.i32 (+ (jm_Y_0 _focus) (JR.idiv (JR.i32 (- (slot-value _focus 'f_height) _height)) 2))))))
                    (jm_centerWorldView_3 (JR.lexicalField this 'f_state) _camera _left _top)
                    (return-from jreturn t)))
                ((or (equal jswitch "CentreCamera") (equal jswitch "CenterCameraOnObject"))
                (jm_collect_2 this (jm_p_1 this 1) (JR.lexicalField this 'f_selection))
                (if (not (jm_isEmpty_0 (JR.lexicalField this 'f_selection)))
                    (progn
                    (setf _focus (slot-value (jm_get_1 (JR.lexicalField this 'f_selection) 0) 'f_gdObject))
                    (setf _camera (jm_s_1 this 3))
                    (setf _left (JR.i32 (- (JR.i32 (+ (jm_X_0 _focus) (JR.idiv (slot-value _focus 'f_width) 2))) (JR.idiv (jm_SceneWindowWidth_0 (JR.lexicalField this 'f_util)) 2))))
                    (setf _top (JR.i32 (- (JR.i32 (+ (jm_Y_0 _focus) (JR.idiv (slot-value _focus 'f_height) 2))) (JR.idiv (jm_SceneWindowHeight_0 (JR.lexicalField this 'f_util)) 2))))
                    (if (JR.lexicalField this 'f_roomView)
                        (progn
                        (jm_centerWorldView_3 (JR.lexicalField this 'f_state) _camera _left _top)
                        (return-from jreturn t)))
                    (setf _physicsTarget (and (jm_hasPhysics_0 (JR.lexicalField this 'f_state)) (jm_hasAnchor_2 (jm_physics_0 (JR.lexicalField this 'f_state)) (jm_get_1 (JR.lexicalField this 'f_selection) 0) "Center")))
                    (if (and _physicsTarget (or (JR.equalsIgnoreCase "yes" (jm_p_1 this 2)) (JR.equalsIgnoreCase "true" (jm_p_1 this 2))))
                        (progn
                        (jm_followCamera_2 (jm_physics_0 (JR.lexicalField this 'f_state)) _camera (jm_get_1 (JR.lexicalField this 'f_selection) 0))))
                    (if (or (or (or (jm_usesGroupCamera_1 (JR.lexicalField this 'f_state) _camera) (jm_hasBodies_0 (slot-value (JR.lexicalField this 'f_state) 'f_platforms))) (jm_usesGrid_1 (slot-value (JR.lexicalField this 'f_state) 'f_topDown) (jm_get_1 (JR.lexicalField this 'f_selection) 0))) (jm_hasPhysics_0 (JR.lexicalField this 'f_state)))
                        (progn
                        (jm_centerWorldView_3 (JR.lexicalField this 'f_state) _camera _left _top))
                        (progn
                        (jm_setCameraOrigin_3 this _camera (+ (coerce (jm_cameraLeft_1 (JR.lexicalField this 'f_state) _camera) 'double-float) _left) (JR.i32 (+ (jm_cameraTop_1 (JR.lexicalField this 'f_state) _camera) _top)))))))
                (return-from jreturn t))
                ((or (equal jswitch "SceneJustResumed"))
                (return-from jreturn (not (eq (JR.lexicalField this 'f_inverted) (slot-value (JR.lexicalField this 'f_state) 'f_resumed)))))
                ((or (equal jswitch "WithThreeJS::Rotate3DCameraLikeHead"))
                (setf _sign (if (equal "-" (jm_p_1 this 1)) (JR.i32 (- 1)) 1))
                (if (equal "=" (jm_p_1 this 1))
                    (progn
                    (setf (slot-value (JR.lexicalField this 'f_state) 'f_cameraPitch) 0.0d0)
                    (setf (slot-value (JR.lexicalField this 'f_state) 'f_cameraYaw) 0.0d0)))
                (if (not (= (length (jm_p_1 this 2)) 0))
                    (progn
                    (setf (slot-value (JR.lexicalField this 'f_state) 'f_cameraPitch) (+ (slot-value (JR.lexicalField this 'f_state) 'f_cameraPitch) (* (coerce _sign 'double-float) (jm_n_1 this 2))))))
                (if (not (= (length (jm_p_1 this 3)) 0))
                    (progn
                    (setf (slot-value (JR.lexicalField this 'f_state) 'f_cameraYaw) (+ (slot-value (JR.lexicalField this 'f_state) 'f_cameraYaw) (* (coerce _sign 'double-float) (jm_n_1 this 3))))))
                (return-from jreturn t))
                ((or (equal jswitch "ChangeTimeScale"))
                (setf _scale (jm_n_1 this 1))
                (if (and (>= _scale 0.0d0) (Double.jm_isFinite_1 _scale))
                    (progn
                    (setf (slot-value (JR.lexicalField this 'f_state) 'f_timeScale) _scale)))
                (return-from jreturn t))
                ((or (equal jswitch "ChangeLayerTimeScale"))
                (setf _layerScale (jm_n_1 this 2))
                (if (and (>= _layerScale 0.0d0) (Double.jm_isFinite_1 _layerScale))
                    (progn
                    (jm_put_2 (slot-value (JR.lexicalField this 'f_state) 'f_layerTimeScale) (jm_s_1 this 1) _layerScale)))
                (return-from jreturn t))
                ((or (equal jswitch "TimeScale"))
                (return-from jreturn (not (eq (JR.lexicalField this 'f_inverted) (jm_matches_2 this (slot-value (JR.lexicalField this 'f_state) 'f_timeScale) 1)))))
                ((or (equal jswitch "CameraCenterX"))
                (return-from jreturn (not (eq (JR.lexicalField this 'f_inverted) (jm_matches_2 this (+ (coerce (jm_cameraLeft_1 (JR.lexicalField this 'f_state) (jm_s_1 this 3)) 'double-float) (/ (coerce (jm_SceneWindowWidth_0 (JR.lexicalField this 'f_util)) 'double-float) 2.0d0)) 1)))))
                ((or (equal jswitch "CameraCenterY"))
                (return-from jreturn (not (eq (JR.lexicalField this 'f_inverted) (jm_matches_2 this (+ (coerce (jm_cameraTop_1 (JR.lexicalField this 'f_state) (jm_s_1 this 3)) 'double-float) (/ (coerce (jm_SceneWindowHeight_0 (JR.lexicalField this 'f_util)) 'double-float) 2.0d0)) 1)))))
                ((or (equal jswitch "LayerTimeScale"))
                (return-from jreturn (not (eq (JR.lexicalField this 'f_inverted) (jm_matches_2 this (jm_getOrDefault_2 (slot-value (JR.lexicalField this 'f_state) 'f_layerTimeScale) (jm_s_1 this 1) 1.0d0) 2)))))
                (t
                (return-from jreturn (jm_objects_3 this _name _index _picked))))))))

    
(unless (fboundp 'jm_withNumberFilter_4) (defgeneric jm_withNumberFilter_4 (this p1 p2 p3 p4)))
(defmethod jm_withNumberFilter_4 ((this GDInstruction) _name _operator _value _inverted)
  (declare (ignorable this _name _operator _value _inverted))
  (let ()
    (block jreturn
        (jm_add_1 (JR.lexicalField this 'f_numberFilters) (vector _name _operator _value (JR.boolean _inverted)))
        (return-from jreturn this))))

    
(unless (fboundp 'jm_matchesNumbers_1) (defgeneric jm_matchesNumbers_1 (this p1)))
(defmethod jm_matchesNumbers_1 ((this GDInstruction) _anyType)
  (declare (ignorable this _anyType))
  (let (_value _filter)
  (declare (ignorable _value _filter))
    (block jreturn
        (let* ((jitems (JR.lexicalField this 'f_numberFilters)) (jcursor (unless (vectorp jitems) (jm_iterator_0 jitems))) (joffset 0))
        (block jbreak (loop while (if jcursor (jm_hasNext_0 jcursor) (< joffset (length jitems))) do (let ((_filter (if jcursor (jm_next_0 jcursor) (prog1 (aref jitems joffset) (incf joffset)))))
                (block jcontinue
            (setf _value (jm_numericVariable_2 this _anyType (aref _filter 0)))
            (if (eq (Boolean.jm_parseBoolean_1 (aref _filter 3)) (GDInstructionOperands.jm_compare_3 _value (aref _filter 1) (jm_number_1 this (aref _filter 2))))
                (progn
                (return-from jreturn nil))))))))
        (return-from jreturn t))))

    
(unless (fboundp 'jm_withStringFilter_4) (defgeneric jm_withStringFilter_4 (this p1 p2 p3 p4)))
(defmethod jm_withStringFilter_4 ((this GDInstruction) _name _operator _text _inverted)
  (declare (ignorable this _name _operator _text _inverted))
  (let ()
    (block jreturn
        (jm_add_1 (JR.lexicalField this 'f_stringFilters) (vector _name _operator _text (JR.boolean _inverted)))
        (return-from jreturn this))))

    
(unless (fboundp 'jm_withCaptionFilter_3) (defgeneric jm_withCaptionFilter_3 (this p1 p2 p3)))
(defmethod jm_withCaptionFilter_3 ((this GDInstruction) _operator _text _inverted)
  (declare (ignorable this _operator _text _inverted))
  (let ()
    (block jreturn
        (jm_add_1 (JR.lexicalField this 'f_captionFilters) (vector _operator _text (JR.boolean _inverted)))
        (return-from jreturn this))))

    
(unless (fboundp 'jm_matchesCaptions_1) (defgeneric jm_matchesCaptions_1 (this p1)))
(defmethod jm_matchesCaptions_1 ((this GDInstruction) _layer)
  (declare (ignorable this _layer))
  (let (_comparison _filter)
  (declare (ignorable _comparison _filter))
    (block jreturn
        (let* ((jitems (JR.lexicalField this 'f_captionFilters)) (jcursor (unless (vectorp jitems) (jm_iterator_0 jitems))) (joffset 0))
        (block jbreak (loop while (if jcursor (jm_hasNext_0 jcursor) (< joffset (length jitems))) do (let ((_filter (if jcursor (jm_next_0 jcursor) (prog1 (aref jitems joffset) (incf joffset)))))
                (block jcontinue
            (setf _comparison (jm_compareTo_1 (jm_Text_0 _layer) (jm_text_1 this (aref _filter 1))))
            (if (eq (Boolean.jm_parseBoolean_1 (aref _filter 2)) (GDInstructionOperands.jm_compare_3 _comparison (aref _filter 0) 0))
                (progn
                (return-from jreturn nil))))))))
        (return-from jreturn t))))

    
(unless (fboundp 'jm_matchesStrings_1) (defgeneric jm_matchesStrings_1 (this p1)))
(defmethod jm_matchesStrings_1 ((this GDInstruction) _anyType)
  (declare (ignorable this _anyType))
  (let (_stored _filter)
  (declare (ignorable _stored _filter))
    (block jreturn
        (let* ((jitems (JR.lexicalField this 'f_stringFilters)) (jcursor (unless (vectorp jitems) (jm_iterator_0 jitems))) (joffset 0))
        (block jbreak (loop while (if jcursor (jm_hasNext_0 jcursor) (< joffset (length jitems))) do (let ((_filter (if jcursor (jm_next_0 jcursor) (prog1 (aref jitems joffset) (incf joffset)))))
                (block jcontinue
            (setf _stored (if (jm_has_2 (JR.lexicalField this 'f_variables) _anyType (aref _filter 0)) (JR.toString (jm_get_2 (JR.lexicalField this 'f_variables) _anyType (aref _filter 0))) ""))
            (if (eq (Boolean.jm_parseBoolean_1 (aref _filter 3)) (GDInstructionOperands.jm_compare_3 (JR.compareTo _stored (jm_text_1 this (aref _filter 2))) (aref _filter 1) 0))
                (progn
                (return-from jreturn nil))))))))
        (return-from jreturn t))))

    
(unless (fboundp 'jm_withAccumulatedForce_0) (defgeneric jm_withAccumulatedForce_0 (this)))
(defmethod jm_withAccumulatedForce_0 ((this GDInstruction))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (setf (JR.lexicalField this 'f_accumulatedForce) t)
        (return-from jreturn this))))

    
(unless (fboundp 'jm_withBehaviorAction_2) (defgeneric jm_withBehaviorAction_2 (this p1 p2)))
(defmethod jm_withBehaviorAction_2 ((this GDInstruction) _node _defaults)
  (declare (ignorable this _node _defaults))
  (let ()
    (block jreturn
        (setf (JR.lexicalField this 'f_behaviorAction) t)
        (jm_put_2 (JR.lexicalField this 'f_behaviorExpressions) (JR.lexicalField this 'f_type) _node)
        (setf (JR.lexicalField this 'f_behaviorDefaults) _defaults)
        (return-from jreturn this))))

    
(unless (fboundp 'jm_withHealthDefaults_2) (defgeneric jm_withHealthDefaults_2 (this p1 p2)))
(defmethod jm_withHealthDefaults_2 ((this GDInstruction) _initial _maximum)
  (declare (ignorable this _initial _maximum))
  (let ()
    (block jreturn
        (setf (JR.lexicalField this 'f_healthDefaults) (vector (vector "Health" "Number" _initial) (vector "CurrentHealth" "Number" _initial) (vector "MaxHealth" "Number" _maximum)))
        (return-from jreturn this))))

    
(unless (fboundp 'jm_withSwipe_2) (defgeneric jm_withSwipe_2 (this p1 p2)))
(defmethod jm_withSwipe_2 ((this GDInstruction) _seconds _distance)
  (declare (ignorable this _seconds _distance))
  (let ()
    (block jreturn
        (setf (JR.lexicalField this 'f_swipeSeconds) _seconds)
        (setf (JR.lexicalField this 'f_swipeDistance) _distance)
        (return-from jreturn this))))

    
(unless (fboundp 'jm_withBehaviorExpression_2) (defgeneric jm_withBehaviorExpression_2 (this p1 p2)))
(defmethod jm_withBehaviorExpression_2 ((this GDInstruction) _function _node)
  (declare (ignorable this _function _node))
  (let ()
    (block jreturn
        (jm_put_2 (JR.lexicalField this 'f_behaviorExpressions) _function _node)
        (return-from jreturn this))))

    
(unless (fboundp 'jm_behaviorValue_3) (defgeneric jm_behaviorValue_3 (this p1 p2 p3)))
(defmethod jm_behaviorValue_3 ((this GDInstruction) _layer _function _argument)
  (declare (ignorable this _layer _function _argument))
  (when (and _layer (next-method-p) (find-class 'GDGameLayer nil) (not (typep _layer 'GDGameLayer))) (return-from jm_behaviorValue_3 (call-next-method)))
  (let (_name _elements _stack _expression _behavior _arguments)
  (declare (ignorable _name _elements _stack _expression _behavior _arguments))
    (block jreturn
        (setf _name (JR.replace _function "::this.gdUtil." "::"))
        (if (JR.endsWith _name "::JoystickAngle")
            (progn
            (return-from jreturn (jm_joystick_2 (JR.lexicalField this 'f_state) _layer t))))
        (if (JR.endsWith _name "::JoystickForce")
            (progn
            (return-from jreturn (jm_joystick_2 (JR.lexicalField this 'f_state) _layer nil))))
        (if (JR.endsWith _name ".ObjectStack::Height")
            (progn
            (return-from jreturn (coerce (jm_size_0 (jm_stack_1 (JR.lexicalField this 'f_state) _layer)) 'double-float))))
        (if (JR.endsWith _name ".ObjectStack::HeightOf")
            (progn
            (setf _elements (ArrayList.jnew_0))
            (jm_collect_2 this (JR.trim _argument) _elements)
            (if (jm_isEmpty_0 _elements)
                (progn
                (return-from jreturn (coerce (JR.i32 (- 1)) 'double-float))))
            (setf _stack (jm_stack_1 (JR.lexicalField this 'f_state) _layer))
            (if (and (< (JR.lexicalField this 'f_selected) (jm_size_0 (JR.lexicalField this 'f_selection))) (jm_contains_1 _elements (jm_get_1 (JR.lexicalField this 'f_selection) (JR.lexicalField this 'f_selected))))
                (progn
                (return-from jreturn (coerce (jm_indexOf_1 _stack (jm_get_1 (JR.lexicalField this 'f_selection) (JR.lexicalField this 'f_selected))) 'double-float))))
            (return-from jreturn (coerce (jm_indexOf_1 _stack (jm_sourceLayer_1 this _elements)) 'double-float))))
        (if (JR.endsWith _name ".ObjectSpawner::SpawnerCapacity")
            (progn
            (return-from jreturn (coerce (slot-value (jm_spawner_1 (JR.lexicalField this 'f_state) _layer) 'f_capacity) 'double-float))))
        (if (JR.endsWith _name ".ObjectSpawner::SpawnPeriod")
            (progn
            (return-from jreturn (slot-value (jm_spawner_1 (JR.lexicalField this 'f_state) _layer) 'f_period))))
        (if (or (JR.endsWith _name "::AimingAngle") (JR.contains _name ".PlayingCard::"))
            (progn
            (return-from jreturn (JR.superCall (quote GDInstructionOperands) (function jm_behaviorValue_3) this _layer _function _argument))))
        (setf _expression (jm_get_1 (JR.lexicalField this 'f_behaviorExpressions) _name))
        (if (null _expression)
            (progn
            (return-from jreturn (JR.superCall (quote GDInstructionOperands) (function jm_behaviorValue_3) this _layer _function _argument))))
        (setf _behavior (JR.substring _name (JR.i32 (+ (JR.indexOf _name (char-code #\.)) 1)) (JR.indexOf _name "::")))
        (setf _arguments (if (= (length _argument) 0) (vector "" _layer _behavior) (vector "" _layer _behavior (jm_number_1 this _argument))))
        (jm_processExtensionParams_4 _expression _arguments (JR.tagArray "I" (JR.newArray 0 (length _arguments))) (JR.tagArray "J" (JR.newArray 0 (length _arguments))) (JR.tagArray "F" (JR.newArray 0.0f0 (length _arguments))))
        (return-from jreturn (jm_doubleValue_0 (jm_getReturnValue_0 _expression))))))

    
(unless (fboundp 'jm_withButtonFilter_2) (defgeneric jm_withButtonFilter_2 (this p1 p2)))
(defmethod jm_withButtonFilter_2 ((this GDInstruction) _type _inverted)
  (declare (ignorable this _type _inverted))
  (let ()
    (block jreturn
        (setf (JR.lexicalField this 'f_buttonFilter) _type)
        (setf (JR.lexicalField this 'f_buttonInverted) _inverted)
        (return-from jreturn this))))

    
(unless (fboundp 'jm_buttonMatches_2) (defgeneric jm_buttonMatches_2 (this p1 p2)))
(defmethod jm_buttonMatches_2 ((this GDInstruction) _layer _type)
  (declare (ignorable this _layer _type))
  (let (_over)
  (declare (ignorable _over))
    (block jreturn
        (if (not (jm_layerVisible_1 (JR.lexicalField this 'f_state) (slot-value (slot-value _layer 'f_gdObject) 'f_gdLayerName)))
            (progn
            (return-from jreturn nil)))
        (if (JR.endsWith _type "::IsClicked")
            (progn
            (return-from jreturn (jm_clicked_1 (JR.lexicalField this 'f_state) _layer))))
        (if (JR.endsWith _type "::IsPressed")
            (progn
            (return-from jreturn (jm_pressing_1 (JR.lexicalField this 'f_state) _layer))))
        (if (JR.endsWith _type "::IsPressedOutside")
            (progn
            (return-from jreturn (jm_pressedOutside_1 (JR.lexicalField this 'f_state) _layer))))
        (setf _over (jm_hovered_3 (JR.lexicalField this 'f_state) _layer (jm_MouseX_0 (JR.lexicalField this 'f_util)) (jm_MouseY_0 (JR.lexicalField this 'f_util))))
        (if (JR.endsWith _type "::IsHovered")
            (progn
            (return-from jreturn (and _over (not (jm_pressing_1 (JR.lexicalField this 'f_state) _layer))))))
        (return-from jreturn (and (and (not _over) (not (jm_pressing_1 (JR.lexicalField this 'f_state) _layer))) (not (jm_pressedOutside_1 (JR.lexicalField this 'f_state) _layer)))))))

    
(unless (fboundp 'jm_withPointerSelection_1) (defgeneric jm_withPointerSelection_1 (this p1)))
(defmethod jm_withPointerSelection_1 ((this GDInstruction) _name)
  (declare (ignorable this _name))
  (let ()
    (block jreturn
        (setf (JR.lexicalField this 'f_pointerSelection) _name)
        (return-from jreturn this))))

    
(unless (fboundp 'jm_withCollisionOrigin_2) (defgeneric jm_withCollisionOrigin_2 (this p1 p2)))
(defmethod jm_withCollisionOrigin_2 ((this GDInstruction) _x _y)
  (declare (ignorable this _x _y))
  (let ()
    (block jreturn
        (setf (JR.lexicalField this 'f_originX) _x)
        (setf (JR.lexicalField this 'f_originY) _y)
        (return-from jreturn this))))

    
(unless (fboundp 'jm_withPointerSource_0) (defgeneric jm_withPointerSource_0 (this)))
(defmethod jm_withPointerSource_0 ((this GDInstruction))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (setf (JR.lexicalField this 'f_pointerSource) t)
        (return-from jreturn this))))

    
(unless (fboundp 'jm_withPointerFilter_0) (defgeneric jm_withPointerFilter_0 (this)))
(defmethod jm_withPointerFilter_0 ((this GDInstruction))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (setf (JR.lexicalField this 'f_pointerFilter) t)
        (return-from jreturn this))))

    
(unless (fboundp 'jm_withCreatedMarchingField_2) (defgeneric jm_withCreatedMarchingField_2 (this p1 p2)))
(defmethod jm_withCreatedMarchingField_2 ((this GDInstruction) _width _height)
  (declare (ignorable this _width _height))
  (let ()
    (block jreturn
        (setf (JR.lexicalField this 'f_fieldCellWidth) _width)
        (setf (JR.lexicalField this 'f_fieldCellHeight) _height)
        (return-from jreturn (jm_withNewestInstance_0 this)))))

    
(unless (fboundp 'jm_withNewestStackMember_0) (defgeneric jm_withNewestStackMember_0 (this)))
(defmethod jm_withNewestStackMember_0 ((this GDInstruction))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (setf (JR.lexicalField this 'f_newestStackMember) t)
        (return-from jreturn this))))

    
(unless (fboundp 'jm_withCreatedOrbitTarget_0) (defgeneric jm_withCreatedOrbitTarget_0 (this)))
(defmethod jm_withCreatedOrbitTarget_0 ((this GDInstruction))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (jm_withNewestInstance_0 this)))))

    
(unless (fboundp 'jm_withNewestInstance_0) (defgeneric jm_withNewestInstance_0 (this)))
(defmethod jm_withNewestInstance_0 ((this GDInstruction))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (setf (JR.lexicalField this 'f_createdOrbitTarget) t)
        (return-from jreturn this))))

    
(unless (fboundp 'jm_withPlatformCollisionSelection_0) (defgeneric jm_withPlatformCollisionSelection_0 (this)))
(defmethod jm_withPlatformCollisionSelection_0 ((this GDInstruction))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (setf (JR.lexicalField this 'f_platformCollisionSelection) t)
        (return-from jreturn this))))

    
(unless (fboundp 'jm_withIteratedCollisionTarget_0) (defgeneric jm_withIteratedCollisionTarget_0 (this)))
(defmethod jm_withIteratedCollisionTarget_0 ((this GDInstruction))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (setf (JR.lexicalField this 'f_iteratedCollisionTarget) t)
        (return-from jreturn this))))

    
(unless (fboundp 'jm_withCollisionSlot_1) (defgeneric jm_withCollisionSlot_1 (this p1)))
(defmethod jm_withCollisionSlot_1 ((this GDInstruction) _slot)
  (declare (ignorable this _slot))
  (let ()
    (block jreturn
        (setf (JR.lexicalField this 'f_collisionSlot) _slot)
        (return-from jreturn this))))

    
(defun GDInstruction.jm_tileOverlap_5 (_map _left _top _right _bottom)
  (declare (ignorable _map _left _top _right _bottom))
  (let (_surfaces _i)
  (declare (ignorable _surfaces _i))
    (block jreturn
        (setf _surfaces (slot-value _map 'f_tileSurfaces))
        (progn
            (setf _i 0)
            (block jbreak (loop while (< _i (length _surfaces)) do
                (block jcontinue
            (if (and (and (and (> _right (coerce (JR.i32 (+ (jm_getXP_0 _map) (aref _surfaces _i))) 'double-float)) (> _bottom (coerce (JR.i32 (+ (jm_getYP_0 _map) (aref _surfaces (JR.i32 (+ _i 1))))) 'double-float))) (< _left (coerce (JR.i32 (+ (jm_getXP_0 _map) (aref _surfaces (JR.i32 (+ _i 2))))) 'double-float))) (< _top (coerce (JR.i32 (+ (jm_getYP_0 _map) (aref _surfaces (JR.i32 (+ _i 3))))) 'double-float)))
                (progn
                (return-from jreturn t))))
                (setf _i (JR.i32 (+ _i 4))))))
        (return-from jreturn nil))))

    
(defun GDInstruction.jm_intersectsTiles_2 (_map _other)
  (declare (ignorable _map _other))
  (let (_surfaces _i)
  (declare (ignorable _surfaces _i))
    (block jreturn
        (setf _surfaces (slot-value _other 'f_tileSurfaces))
        (if (eq _surfaces (GDGameLayer.jstatic_NO_TILE_SURFACES))
            (progn
            (return-from jreturn (GDInstruction.jm_tileOverlap_5 _map (GDInstructionOperands.jm_property_2 (slot-value _other 'f_gdObject) "BoundingBoxLeft") (GDInstructionOperands.jm_property_2 (slot-value _other 'f_gdObject) "BoundingBoxTop") (GDInstructionOperands.jm_property_2 (slot-value _other 'f_gdObject) "BoundingBoxRight") (GDInstructionOperands.jm_property_2 (slot-value _other 'f_gdObject) "BoundingBoxBottom")))))
        (progn
            (setf _i 0)
            (block jbreak (loop while (< _i (length _surfaces)) do
                (block jcontinue
            (if (GDInstruction.jm_tileOverlap_5 _map (JR.i32 (+ (jm_getXP_0 _other) (aref _surfaces _i))) (JR.i32 (+ (jm_getYP_0 _other) (aref _surfaces (JR.i32 (+ _i 1))))) (JR.i32 (+ (jm_getXP_0 _other) (aref _surfaces (JR.i32 (+ _i 2))))) (JR.i32 (+ (jm_getYP_0 _other) (aref _surfaces (JR.i32 (+ _i 3))))))
                (progn
                (return-from jreturn t))))
                (setf _i (JR.i32 (+ _i 4))))))
        (return-from jreturn nil))))

    
(defun GDInstruction.jm_orbitContact_3 (_surface _moving _contact)
  (declare (ignorable _surface _moving _contact))
  (let (_angle _cos _sin _dx _dy _c _s _u _v _along _across _sign)
  (declare (ignorable _angle _cos _sin _dx _dy _c _s _u _v _along _across _sign))
    (block jreturn
        (setf _angle (JR.toRadians (jm_Angle_0 _surface)))
        (setf _cos (cos _angle))
        (setf _sin (sin _angle))
        (setf _dx (coerce (JR.i32 (- (jm_CenterX_0 _moving) (jm_CenterX_0 _surface))) 'double-float))
        (setf _dy (coerce (JR.i32 (- (jm_CenterY_0 _moving) (jm_CenterY_0 _surface))) 'double-float))
        (setf _c (abs _cos))
        (setf _s (abs _sin))
        (if (or (> (JR.i32 (* 2 (abs _dx))) (+ (+ (coerce (slot-value _moving 'f_width) 'double-float) (* _c (coerce (slot-value _surface 'f_width) 'double-float))) (* _s (coerce (slot-value _surface 'f_height) 'double-float)))) (> (JR.i32 (* 2 (abs _dy))) (+ (+ (coerce (slot-value _moving 'f_height) 'double-float) (* _s (coerce (slot-value _surface 'f_width) 'double-float))) (* _c (coerce (slot-value _surface 'f_height) 'double-float)))))
            (progn
            (return-from jreturn nil)))
        (setf _u (+ (* _dx _cos) (* _dy _sin)))
        (setf _v (- (* _dy _cos) (* _dx _sin)))
        (setf _along (- (* (+ (+ (coerce (slot-value _surface 'f_width) 'double-float) (* _c (coerce (slot-value _moving 'f_width) 'double-float))) (* _s (coerce (slot-value _moving 'f_height) 'double-float))) 0.5d0) (abs _u)))
        (setf _across (- (* (+ (+ (coerce (slot-value _surface 'f_height) 'double-float) (* _s (coerce (slot-value _moving 'f_width) 'double-float))) (* _c (coerce (slot-value _moving 'f_height) 'double-float))) 0.5d0) (abs _v)))
        (if (or (< _along 0.0d0) (< _across 0.0d0))
            (progn
            (return-from jreturn nil)))
        (if (= (length _contact) 3)
            (progn
            (setf _sign (JR.copySign 1.0d0 (if (< _along _across) _u _v)))
            (setf (aref _contact 0) (* _sign (if (< _along _across) _cos (- _sin))))
            (setf (aref _contact 1) (* _sign (if (< _along _across) _sin _cos)))
            (setf (aref _contact 2) (JR.i32 (+ (min _along _across) 1)))))
        (return-from jreturn t))))

    
(defun GDInstruction.jm_fieldContact_3 (_field _body _displacement)
  (declare (ignorable _field _body _displacement))
  (let (_left _right _top _bottom _west _east _north _south _bounds _x _y _endX _endY _i _dx _dy)
  (declare (ignorable _left _right _top _bottom _west _east _north _south _bounds _x _y _endX _endY _i _dx _dy))
    (block jreturn
        (setf _left (GDInstructionOperands.jm_edgeCoordinate_2 _body "BoundingBoxLeft"))
        (setf _right (GDInstructionOperands.jm_edgeCoordinate_2 _body "BoundingBoxRight"))
        (setf _top (GDInstructionOperands.jm_edgeCoordinate_2 _body "BoundingBoxTop"))
        (setf _bottom (GDInstructionOperands.jm_edgeCoordinate_2 _body "BoundingBoxBottom"))
        (setf _west 0.0d0)
        (setf _east 0.0d0)
        (setf _north 0.0d0)
        (setf _south 0.0d0)
        (setf _bounds (jm_hitboxes_0 _field))
        (progn
            (setf _i 0)
            (block jbreak (loop while (< _i (length _bounds)) do
                (block jcontinue
            (setf _x (aref _bounds _i))
            (setf _y (aref _bounds (JR.i32 (+ _i 1))))
            (setf _endX (JR.i32 (+ _x (aref _bounds (JR.i32 (+ _i 2))))))
            (setf _endY (JR.i32 (+ _y (aref _bounds (JR.i32 (+ _i 3))))))
            (if (or (or (or (<= _right (coerce _x 'double-float)) (>= _left (coerce _endX 'double-float))) (>= _top (coerce _endY 'double-float))) (<= _bottom (coerce _y 'double-float)))
                (progn
                (return-from jcontinue)))
            (if (= (length _displacement) 0)
                (progn
                (return-from jreturn t)))
            (setf _west (max _west (- _right (coerce _x 'double-float))))
            (setf _east (max _east (- (coerce _endX 'double-float) _left)))
            (setf _north (max _north (- _bottom (coerce _y 'double-float))))
            (setf _south (max _south (- (coerce _endY 'double-float) _top))))
                (setf _i (JR.i32 (+ _i 4))))))
        (if (= _west 0.0d0)
            (progn
            (return-from jreturn nil)))
        (setf _dx (if (< _west _east) (- (fceiling _west)) (fceiling _east)))
        (setf _dy (if (< _north _south) (- (fceiling _north)) (fceiling _south)))
        (setf (aref _displacement 0) (if (< (abs _dx) (abs _dy)) _dx 0))
        (setf (aref _displacement 1) (if (< (abs _dx) (abs _dy)) 0 _dy))
        (return-from jreturn t))))

    
(defun GDInstruction.jm_intersects_2 (_first _second)
  (declare (ignorable _first _second))
  (let (_a _b)
  (declare (ignorable _a _b))
    (block jreturn
        (if (or (or (eq _first _second) (jm_isDestroyed_0 _first)) (jm_isDestroyed_0 _second))
            (progn
            (return-from jreturn nil)))
        (if (not (eq (slot-value _first 'f_field) (GDMarchingField.jstatic_EMPTY)))
            (progn
            (return-from jreturn (GDInstruction.jm_fieldContact_3 (slot-value _first 'f_field) _second (GDInstruction.jstatic_NO_CONTACT)))))
        (if (not (eq (slot-value _second 'f_field) (GDMarchingField.jstatic_EMPTY)))
            (progn
            (return-from jreturn (GDInstruction.jm_fieldContact_3 (slot-value _second 'f_field) _first (GDInstruction.jstatic_NO_CONTACT)))))
        (if (and (jm_hasPathBox_0 _first) (jm_hasPathBox_0 _second))
            (progn
            (return-from jreturn (jm_pathContact_1 _first _second))))
        (setf _a (slot-value _first 'f_gdObject))
        (setf _b (slot-value _second 'f_gdObject))
        (if (and (slot-value _b 'f_orbitSurface) (= (JR.i32 (jm_Angle_0 _a)) 0))
            (progn
            (return-from jreturn (GDInstruction.jm_orbitContact_3 _b _a (GDInstruction.jstatic_NO_CONTACT)))))
        (if (and (slot-value _a 'f_orbitSurface) (= (JR.i32 (jm_Angle_0 _b)) 0))
            (progn
            (return-from jreturn (GDInstruction.jm_orbitContact_3 _a _b (GDInstruction.jstatic_NO_CONTACT)))))
        (if (and (and (and (and (and (= (JR.i32 (jm_Angle_0 _a)) 0) (= (JR.i32 (jm_Angle_0 _b)) 0)) (> (slot-value _a 'f_width) 0)) (> (slot-value _a 'f_height) 0)) (> (slot-value _b 'f_width) 0)) (> (slot-value _b 'f_height) 0))
            (progn
            (if (and (> (length (jm_collisionParts_0 _a)) 0) (= (length (jm_collisionParts_0 _b)) 0))
                (progn
                (return-from jreturn (jm_intersectsCenteredParts_1 _a _b))))
            (if (and (> (length (jm_collisionParts_0 _b)) 0) (= (length (jm_collisionParts_0 _a)) 0))
                (progn
                (return-from jreturn (jm_intersectsCenteredParts_1 _b _a))))))
        (if (and (and (and (and (> (slot-value _a 'f_width) 0) (> (slot-value _b 'f_width) 0)) (> (slot-value _a 'f_height) 0)) (> (slot-value _b 'f_height) 0)) (or (or (or (< (GDInstructionOperands.jm_property_2 _a "BoundingBoxRight") (GDInstructionOperands.jm_property_2 _b "BoundingBoxLeft")) (< (GDInstructionOperands.jm_property_2 _b "BoundingBoxRight") (GDInstructionOperands.jm_property_2 _a "BoundingBoxLeft"))) (< (GDInstructionOperands.jm_property_2 _a "BoundingBoxBottom") (GDInstructionOperands.jm_property_2 _b "BoundingBoxTop"))) (< (GDInstructionOperands.jm_property_2 _b "BoundingBoxBottom") (GDInstructionOperands.jm_property_2 _a "BoundingBoxTop"))))
            (progn
            (return-from jreturn nil)))
        (if (not (eq (slot-value _first 'f_tileSurfaces) (GDGameLayer.jstatic_NO_TILE_SURFACES)))
            (progn
            (return-from jreturn (GDInstruction.jm_intersectsTiles_2 _first _second))))
        (if (not (eq (slot-value _second 'f_tileSurfaces) (GDGameLayer.jstatic_NO_TILE_SURFACES)))
            (progn
            (return-from jreturn (GDInstruction.jm_intersectsTiles_2 _second _first))))
        (if (and (and (and (= (slot-value _b 'f_width) 0) (= (slot-value _b 'f_height) 0)) (> (slot-value _a 'f_width) 0)) (> (slot-value _a 'f_height) 0))
            (progn
            (return-from jreturn (jm_isCollision_2 (jm_getCollidableInferface_0 _second) _second _first))))
        (return-from jreturn (jm_isCollision_2 (jm_getCollidableInferface_0 _first) _first _second)))))

    
(defun GDInstruction.jm_restrictLinkSource_2 (_layers _source)
  (declare (ignorable _layers _source))
  (let ()
    (block jreturn
        (if (jm_contains_1 _layers _source)
            (progn
            (jm_clear_0 _layers)
            (jm_add_1 _layers _source))))))

    
(unless (fboundp 'jm_followRectangleBorder_1) (defgeneric jm_followRectangleBorder_1 (this p1)))
(defmethod jm_followRectangleBorder_1 ((this GDInstruction) _picked)
  (declare (ignorable this _picked))
  (let (_centers _chooseCorner _selectedCenter _distance _center _nextDistance _i _path _moving)
  (declare (ignorable _centers _chooseCorner _selectedCenter _distance _center _nextDistance _i _path _moving))
    (block jreturn
        (jm_collect_2 this (jm_p_1 this 1) (JR.lexicalField this 'f_selection))
        (if (= (length _picked) 1)
            (progn
            (GDInstruction.jm_restrictLinkSource_2 (JR.lexicalField this 'f_selection) (aref _picked 0))))
        (setf _centers (ArrayList.jnew_0))
        (jm_collect_2 this (jm_p_1 this 3) _centers)
        (setf _chooseCorner (equal (JR.lexicalField this 'f_type) "RectangleMovement::MoveToNearestCorner"))
        (let* ((jitems (JR.lexicalField this 'f_selection)) (jcursor (unless (vectorp jitems) (jm_iterator_0 jitems))) (joffset 0))
        (block jbreak (loop while (if jcursor (jm_hasNext_0 jcursor) (< joffset (length jitems))) do (let ((_moving (if jcursor (jm_next_0 jcursor) (prog1 (aref jitems joffset) (incf joffset)))))
                (block jcontinue
            (if (or (jm_isDestroyed_0 _moving) (eq (slot-value _moving 'f_rectanglePath) (GDRectanglePath.jstatic_EMPTY)))
                (progn
                (return-from jcontinue)))
            (setf _selectedCenter (JR.i32 (- 1)))
            (setf _distance (Double.jstatic_POSITIVE_INFINITY))
            (progn
                (setf _i 0)
                (block jbreak (loop while (< _i (jm_size_0 _centers)) do
                    (block jcontinue
                (setf _center (jm_get_1 _centers _i))
                (if (or (eq _moving _center) (jm_isDestroyed_0 _center))
                    (progn
                    (return-from jcontinue)))
                (if (jm_contains_1 (slot-value _moving 'f_linkedGDGameLayerList) _center)
                    (progn
                    (setf _selectedCenter _i)
                    (return-from jbreak)))
                (setf _nextDistance (GDInstructionOperands.jm_distanceToClosestEdge_2 _center _moving))
                (if (< _nextDistance _distance)
                    (progn
                    (setf _distance _nextDistance)
                    (setf _selectedCenter _i))))
                    (setf _i (JR.i32 (+ _i 1))))))
            (if (< _selectedCenter 0)
                (progn
                (return-from jcontinue)))
            (setf _center (jm_get_1 _centers _selectedCenter))
            (if (not (jm_contains_1 (slot-value _moving 'f_linkedGDGameLayerList) _center))
                (progn
                (GDInstruction.jm_link_2 _moving _center)
                (jm_set_3 (JR.lexicalField this 'f_variables) (slot-value _moving 'f_gdObject) "__RectangleMovement.Linked" t)
                (jm_set_3 (JR.lexicalField this 'f_variables) (slot-value _moving 'f_gdObject) "__RectangleMovement.DistanceToClosestEdge" _distance)))
            (setf _path (slot-value _moving 'f_rectanglePath))
            (jm_set_2 _path "SetLeft" (GDInstructionOperands.jm_edgeCoordinate_2 _center "BoundingBoxLeft"))
            (jm_set_2 _path "SetRight" (GDInstructionOperands.jm_edgeCoordinate_2 _center "BoundingBoxRight"))
            (jm_set_2 _path "SetTop" (GDInstructionOperands.jm_edgeCoordinate_2 _center "BoundingBoxTop"))
            (jm_set_2 _path "SetBottom" (GDInstructionOperands.jm_edgeCoordinate_2 _center "BoundingBoxBottom"))
            (if _chooseCorner
                (progn
                (jm_nearestCorner_2 _path (GDInstructionOperands.jm_movingCenter_2 _moving t) (GDInstructionOperands.jm_movingCenter_2 _moving nil)))))))))
        (return-from jreturn t))))

    
(unless (fboundp 'jm_withUnlinkOnDelete_0) (defgeneric jm_withUnlinkOnDelete_0 (this)))
(defmethod jm_withUnlinkOnDelete_0 ((this GDInstruction))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (setf (JR.lexicalField this 'f_unlinkOnDelete) t)
        (return-from jreturn this))))

    
(defun GDInstruction.jm_unlinkAll_1 (_owner)
  (declare (ignorable _owner))
  (let (_links _partner _n)
  (declare (ignorable _links _partner _n))
    (block jreturn
        (setf _links (slot-value _owner 'f_linkedGDGameLayerList))
        (progn
            (setf _n (JR.i32 (- (jm_size_0 _links) 1)))
            (block jbreak (loop while (>= _n 0) do
                (block jcontinue
            (setf _partner (jm_get_1 _links _n))
            (jm_remove_1 (slot-value _partner 'f_linkedGDGameLayerList) _owner))
                (setf _n (JR.i32 (- _n 1))))))
        (jm_clear_0 _links))))

    
(defun GDInstruction.jm_link_2 (_first _second)
  (declare (ignorable _first _second))
  (let ()
    (block jreturn
        (if (or (or (eq _first _second) (jm_isDestroyed_0 _first)) (jm_isDestroyed_0 _second))
            (progn
            (return-from jreturn)))
        (if (not (jm_contains_1 (slot-value _first 'f_linkedGDGameLayerList) _second))
            (progn
            (jm_add_1 (slot-value _first 'f_linkedGDGameLayerList) _second)))
        (if (not (jm_contains_1 (slot-value _second 'f_linkedGDGameLayerList) _first))
            (progn
            (jm_add_1 (slot-value _second 'f_linkedGDGameLayerList) _first))))))

    
(defun GDInstruction.jm_bombCoordinate_1 (_position)
  (declare (ignorable _position))
  (let ()
    (block jreturn
        (return-from jreturn (JR.i32 (* (JR.i32 (JR.round (/ (coerce _position 'double-float) (coerce (GDInstruction.jstatic_BOMB_CELL) 'double-float)))) (GDInstruction.jstatic_BOMB_CELL)))))))

    
(unless (fboundp 'jm_canPutBomb_1) (defgeneric jm_canPutBomb_1 (this p1)))
(defmethod jm_canPutBomb_1 ((this GDInstruction) _player)
  (declare (ignorable this _player))
  (let (_settings _capacity _id _x _y _owned _bomb)
  (declare (ignorable _settings _capacity _id _x _y _owned _bomb))
    (block jreturn
        (setf _settings (JR.concat (JR.concat "__behavior." (JR.str (jm_p_1 this 1))) "."))
        (setf _capacity (JR.i32 (jm_numericVariable_2 this (slot-value _player 'f_gdObject) (JR.concat _settings "BombCapacity"))))
        (setf _id (JR.i32 (jm_numericVariable_2 this (slot-value _player 'f_gdObject) (JR.concat _settings "Id"))))
        (setf _x (GDInstruction.jm_bombCoordinate_1 (jm_X_0 (slot-value _player 'f_gdObject))))
        (setf _y (GDInstruction.jm_bombCoordinate_1 (jm_Y_0 (slot-value _player 'f_gdObject))))
        (jm_collectScene_2 this (jm_p_1 this 2) (slot-value (JR.lexicalField this 'f_state) 'f_bombCandidates))
        (setf _owned 0)
        (let* ((jitems (slot-value (JR.lexicalField this 'f_state) 'f_bombCandidates)) (jcursor (unless (vectorp jitems) (jm_iterator_0 jitems))) (joffset 0))
        (block jbreak (loop while (if jcursor (jm_hasNext_0 jcursor) (< joffset (length jitems))) do (let ((_bomb (if jcursor (jm_next_0 jcursor) (prog1 (aref jitems joffset) (incf joffset)))))
                (block jcontinue
            (if (jm_isDestroyed_0 _bomb)
                (progn
                (return-from jcontinue)))
            (if (and (= (jm_X_0 (slot-value _bomb 'f_gdObject)) _x) (= (jm_Y_0 (slot-value _bomb 'f_gdObject)) _y))
                (progn
                (return-from jreturn nil)))
            (if (= (jm_numericVariable_2 this (slot-value _bomb 'f_gdObject) (JR.concat (JR.concat "__behavior." (JR.str (jm_p_1 this 3))) ".PlayerId")) (coerce _id 'double-float))
                (progn
                (setf _owned (JR.i32 (+ _owned 1))))))))))
        (return-from jreturn (< _owned _capacity)))))

    
(unless (fboundp 'jm_putBomb_1) (defgeneric jm_putBomb_1 (this p1)))
(defmethod jm_putBomb_1 ((this GDInstruction) _player)
  (declare (ignorable this _player))
  (let (_factory _settings _id _range _x _y _bomb _behavior)
  (declare (ignorable _factory _settings _id _range _x _y _bomb _behavior))
    (block jreturn
        (setf _factory (jm_get_1 (JR.lexicalField this 'f_namedObjects) (jm_p_1 this 2)))
        (if (or (null _factory) (not (jm_canPutBomb_1 this _player)))
            (progn
            (return-from jreturn)))
        (setf _settings (JR.concat (JR.concat "__behavior." (JR.str (jm_p_1 this 1))) "."))
        (setf _id (JR.i32 (jm_numericVariable_2 this (slot-value _player 'f_gdObject) (JR.concat _settings "Id"))))
        (setf _range (JR.i32 (jm_numericVariable_2 this (slot-value _player 'f_gdObject) (JR.concat _settings "BombRange"))))
        (setf _x (GDInstruction.jm_bombCoordinate_1 (jm_X_0 (slot-value _player 'f_gdObject))))
        (setf _y (GDInstruction.jm_bombCoordinate_1 (jm_Y_0 (slot-value _player 'f_gdObject))))
        (setf _bomb (jm_create_4 _factory (JR.lexicalField this 'f_state) _x _y ""))
        (setf _behavior (JR.concat (JR.concat "__behavior." (JR.str (jm_p_1 this 3))) "."))
        (jm_set_3 (JR.lexicalField this 'f_variables) (slot-value _bomb 'f_gdObject) (JR.concat _behavior "PlayerId") _id)
        (jm_set_3 (JR.lexicalField this 'f_variables) (slot-value _bomb 'f_gdObject) (JR.concat (JR.str (jm_p_1 this 3)) "::PlayerId") _id)
        (jm_set_3 (JR.lexicalField this 'f_variables) (slot-value _bomb 'f_gdObject) (JR.concat _behavior "ExplosionRange") _range)
        (jm_set_3 (JR.lexicalField this 'f_variables) (slot-value _bomb 'f_gdObject) (JR.concat "IsOverlaping." (JR.str _id)) t)
        (jm_resetObjectTimer_2 (JR.lexicalField this 'f_state) _bomb "Detonator")
        (setf (slot-value (slot-value _bomb 'f_gdObject) 'f_zOrder) (JR.i32 (+ (JR.i32 (+ (slot-value (slot-value _bomb 'f_gdObject) 'f_placementDepthBase) _y)) (GDInstruction.jstatic_BOMB_DEPTH))))
        (jm_moveDXYZ_3 _bomb 0 0 (JR.i32 (- (slot-value (slot-value _bomb 'f_gdObject) 'f_zOrder) (jm_getZP_0 _bomb))))
        (jm_updateDepth_1 (JR.lexicalField this 'f_state) _bomb))))

    
(unless (fboundp 'jm_bombContact_2) (defgeneric jm_bombContact_2 (this p1 p2)))
(defmethod jm_bombContact_2 ((this GDInstruction) _player _allow)
  (declare (ignorable this _player _allow))
  (let (_key _touching _distance _bomb)
  (declare (ignorable _key _touching _distance _bomb))
    (block jreturn
        (setf _key (JR.concat "IsOverlaping." (JR.str (JR.i32 (jm_numericVariable_2 this (slot-value _player 'f_gdObject) (JR.concat (JR.concat "__behavior." (JR.str (jm_p_1 this 1))) ".Id"))))))
        (jm_collectScene_2 this (jm_p_1 this 2) (slot-value (JR.lexicalField this 'f_state) 'f_bombCandidates))
        (let* ((jitems (slot-value (JR.lexicalField this 'f_state) 'f_bombCandidates)) (jcursor (unless (vectorp jitems) (jm_iterator_0 jitems))) (joffset 0))
        (block jbreak (loop while (if jcursor (jm_hasNext_0 jcursor) (< joffset (length jitems))) do (let ((_bomb (if jcursor (jm_next_0 jcursor) (prog1 (aref jitems joffset) (incf joffset)))))
                (block jcontinue
            (if (jm_isDestroyed_0 _bomb)
                (progn
                (return-from jcontinue)))
            (setf _touching (GDInstruction.jm_intersects_2 _player _bomb))
            (if _allow
                (progn
                (if _touching
                    (progn
                    (jm_set_3 (JR.lexicalField this 'f_variables) (slot-value _bomb 'f_gdObject) _key t)))
                (return-from jcontinue)))
            (if (jm_equals_1 t (jm_get_2 (JR.lexicalField this 'f_variables) (slot-value _bomb 'f_gdObject) _key))
                (progn
                (setf _distance (JR.hypot (JR.i32 (- (jm_CenterX_0 (slot-value _player 'f_gdObject)) (jm_CenterX_0 (slot-value _bomb 'f_gdObject)))) (JR.i32 (- (jm_CenterY_0 (slot-value _player 'f_gdObject)) (jm_CenterY_0 (slot-value _bomb 'f_gdObject))))))
                (if (<= _distance (coerce (GDInstruction.jstatic_BOMB_CLEARANCE) 'double-float))
                    (progn
                    (return-from jcontinue)))
                (jm_set_3 (JR.lexicalField this 'f_variables) (slot-value _bomb 'f_gdObject) _key nil)))
            (if _touching
                (progn
                (jm_separate_2 (slot-value (JR.lexicalField this 'f_state) 'f_topDown) _player _bomb)))))))))))

    
(unless (fboundp 'jm_calculateGridNeighbors_0) (defgeneric jm_calculateGridNeighbors_0 (this)))
(defmethod jm_calculateGridNeighbors_0 ((this GDInstruction))
  (declare (ignorable this))
  (let (_neighbors _tile _centerX _centerY _count _x _y _neighbor _column _row _cell)
  (declare (ignorable _neighbors _tile _centerX _centerY _count _x _y _neighbor _column _row _cell))
    (block jreturn
        (jm_collect_2 this (jm_p_1 this 1) (JR.lexicalField this 'f_selection))
        (setf _neighbors (ArrayList.jnew_0))
        (jm_collect_2 this (jm_p_1 this 2) _neighbors)
        (let* ((jitems (JR.lexicalField this 'f_selection)) (jcursor (unless (vectorp jitems) (jm_iterator_0 jitems))) (joffset 0))
        (block jbreak (loop while (if jcursor (jm_hasNext_0 jcursor) (< joffset (length jitems))) do (let ((_cell (if jcursor (jm_next_0 jcursor) (prog1 (aref jitems joffset) (incf joffset)))))
                (block jcontinue
            (if (jm_isDestroyed_0 _cell)
                (progn
                (return-from jcontinue)))
            (setf _tile (slot-value _cell 'f_gdObject))
            (setf _centerX (jm_CenterX_0 _tile))
            (setf _centerY (jm_CenterY_0 _tile))
            (setf _count 0)
            (progn
                (setf _row (JR.i32 (- 1)))
                (block jbreak (loop while (<= _row 1) do
                    (block jcontinue
                (progn
                    (setf _column (JR.i32 (- 1)))
                    (block jbreak (loop while (<= _column 1) do
                        (block jcontinue
                    (setf _x (JR.i32 (+ _centerX (JR.i32 (* _column (slot-value _tile 'f_width))))))
                    (setf _y (JR.i32 (+ _centerY (JR.i32 (* _row (slot-value _tile 'f_width))))))
                    (let* ((jitems _neighbors) (jcursor (unless (vectorp jitems) (jm_iterator_0 jitems))) (joffset 0))
                    (block jbreak (loop while (if jcursor (jm_hasNext_0 jcursor) (< joffset (length jitems))) do (let ((_neighbor (if jcursor (jm_next_0 jcursor) (prog1 (aref jitems joffset) (incf joffset)))))
                            (block jcontinue
                        (if (or (eq _neighbor _cell) (jm_isDestroyed_0 _neighbor))
                            (progn
                            (return-from jcontinue)))
                        (if (jm_linkPoint_3 this _neighbor (JR.i32 (+ _x (* (JR.lexicalField this 'f_originX) (abs (slot-value (slot-value _neighbor 'f_gdObject) 'f_scaleX))))) (JR.i32 (+ _y (* (JR.lexicalField this 'f_originY) (abs (slot-value (slot-value _neighbor 'f_gdObject) 'f_scaleY))))))
                            (progn
                            (setf _count (JR.i32 (+ _count 1)))
                            (return-from jbreak)))))))))
                        (setf _column (JR.i32 (+ _column 1)))))))
                    (setf _row (JR.i32 (+ _row 1))))))
            (jm_set_3 (JR.lexicalField this 'f_variables) _tile (GDInstructionOperands.jstatic_GRID_NEIGHBORS) _count))))))
        (return-from jreturn t))))

    
(unless (fboundp 'jm_linkHexagonalNeighbors_1) (defgeneric jm_linkHexagonalNeighbors_1 (this p1)))
(defmethod jm_linkHexagonalNeighbors_1 ((this GDInstruction) _picked)
  (declare (ignorable this _picked))
  (let (_neighbors _width _row _x _y _neighbor _source)
  (declare (ignorable _neighbors _width _row _x _y _neighbor _source))
    (block jreturn
        (jm_collect_2 this (jm_p_1 this 1) (JR.lexicalField this 'f_selection))
        (if (= (length _picked) 1)
            (progn
            (GDInstruction.jm_restrictLinkSource_2 (JR.lexicalField this 'f_selection) (aref _picked 0))))
        (setf _neighbors (ArrayList.jnew_0))
        (jm_collect_2 this (jm_p_1 this 2) _neighbors)
        (setf _width (jm_n_1 this 3))
        (setf _row (* (jm_n_1 this 4) 0.75d0))
        (let* ((jitems (JR.lexicalField this 'f_selection)) (jcursor (unless (vectorp jitems) (jm_iterator_0 jitems))) (joffset 0))
        (block jbreak (loop while (if jcursor (jm_hasNext_0 jcursor) (< joffset (length jitems))) do (let ((_source (if jcursor (jm_next_0 jcursor) (prog1 (aref jitems joffset) (incf joffset)))))
                (block jcontinue
            (if (jm_isDestroyed_0 _source)
                (progn
                (return-from jcontinue)))
            (let* ((jitems _neighbors) (jcursor (unless (vectorp jitems) (jm_iterator_0 jitems))) (joffset 0))
            (block jbreak (loop while (if jcursor (jm_hasNext_0 jcursor) (< joffset (length jitems))) do (let ((_neighbor (if jcursor (jm_next_0 jcursor) (prog1 (aref jitems joffset) (incf joffset)))))
                    (block jcontinue
                (if (or (eq _neighbor _source) (jm_isDestroyed_0 _neighbor))
                    (progn
                    (return-from jcontinue)))
                (setf _x (JR.i32 (+ (jm_X_0 (slot-value _source 'f_gdObject)) (* (JR.lexicalField this 'f_originX) (abs (slot-value (slot-value _neighbor 'f_gdObject) 'f_scaleX))))))
                (setf _y (JR.i32 (+ (jm_Y_0 (slot-value _source 'f_gdObject)) (* (JR.lexicalField this 'f_originY) (abs (slot-value (slot-value _neighbor 'f_gdObject) 'f_scaleY))))))
                (if (or (or (or (or (or (jm_linkPoint_3 this _neighbor (+ _x _width) _y) (jm_linkPoint_3 this _neighbor (- _x _width) _y)) (jm_linkPoint_3 this _neighbor (+ _x (/ _width 2.0d0)) (+ _y _row))) (jm_linkPoint_3 this _neighbor (- _x (/ _width 2.0d0)) (+ _y _row))) (jm_linkPoint_3 this _neighbor (+ _x (/ _width 2.0d0)) (- _y _row))) (jm_linkPoint_3 this _neighbor (- _x (/ _width 2.0d0)) (- _y _row)))
                    (progn
                    (GDInstruction.jm_link_2 _source _neighbor)))))))))))))
        (return-from jreturn t))))

    
(unless (fboundp 'jm_linkPoint_3) (defgeneric jm_linkPoint_3 (this p1 p2 p3)))
(defmethod jm_linkPoint_3 ((this GDInstruction) _neighbor _x _y)
  (declare (ignorable this _neighbor _x _y))
  (let ()
    (block jreturn
        (return-from jreturn (jm_contains_3 (slot-value (JR.lexicalField this 'f_state) 'f_platforms) _neighbor (JR.i32 (JR.round _x)) (JR.i32 (JR.round _y)))))))

    
(unless (fboundp 'jm_canReach_1) (defgeneric jm_canReach_1 (this p1)))
(defmethod jm_canReach_1 ((this GDInstruction) _picked)
  (declare (ignorable this _picked))
  (let (_result _candidate _remaining _queue _head _distance _found _end _source _links _adjacent _i)
  (declare (ignorable _result _candidate _remaining _queue _head _distance _found _end _source _links _adjacent _i))
    (block jreturn
        (setf _result (jm_picks_1 (JR.lexicalField this 'f_state) (JR.lexicalField this 'f_resultNode)))
        (jm_reset_0 _result)
        (jm_collectScene_2 this (jm_p_1 this 1) (JR.lexicalField this 'f_selection))
        (let* ((jitems (JR.lexicalField this 'f_selection)) (jcursor (unless (vectorp jitems) (jm_iterator_0 jitems))) (joffset 0))
        (block jbreak (loop while (if jcursor (jm_hasNext_0 jcursor) (< joffset (length jitems))) do (let ((_candidate (if jcursor (jm_next_0 jcursor) (prog1 (aref jitems joffset) (incf joffset)))))
                (block jcontinue
            (jm_consider_1 _result _candidate))))))
        (jm_collect_2 this (jm_p_1 this 1) (JR.lexicalField this 'f_selection))
        (setf _remaining (IdentityHashMap.jnew_0))
        (let* ((jitems (JR.lexicalField this 'f_selection)) (jcursor (unless (vectorp jitems) (jm_iterator_0 jitems))) (joffset 0))
        (block jbreak (loop while (if jcursor (jm_hasNext_0 jcursor) (< joffset (length jitems))) do (let ((_candidate (if jcursor (jm_next_0 jcursor) (prog1 (aref jitems joffset) (incf joffset)))))
                (block jcontinue
            (if (not (jm_isDestroyed_0 _candidate))
                (progn
                (jm_put_2 _remaining _candidate t))))))))
        (setf _queue (ArrayList.jnew_0))
        (jm_collect_2 this (jm_p_1 this 2) _queue)
        (setf _head 0)
        (setf _distance 0)
        (setf _found nil)
        (block jbreak (loop while (< _head (jm_size_0 _queue)) do
                (block jcontinue
            (setf _end (jm_size_0 _queue))
            (block jbreak (loop while (< _head _end) do
                    (block jcontinue
                (setf _source (jm_get_1 _queue (prog1 _head (setf _head (JR.i32 (+ _head 1))))))
                (if (jm_isDestroyed_0 _source)
                    (progn
                    (return-from jcontinue)))
                (if (= _distance 0)
                    (progn
                    (jm_set_3 (JR.lexicalField this 'f_variables) (slot-value _source 'f_gdObject) "__linkTools.weightSum" 0)))
                (setf _links (slot-value _source 'f_linkedGDGameLayerList))
                (progn
                    (setf _i 0)
                    (block jbreak (loop while (< _i (jm_size_0 _links)) do
                        (block jcontinue
                    (setf _adjacent (jm_get_1 _links _i))
                    (if (null (jm_remove_1 _remaining _adjacent))
                        (progn
                        (return-from jcontinue)))
                    (jm_include_1 _result _adjacent)
                    (jm_set_3 (JR.lexicalField this 'f_variables) (slot-value _adjacent 'f_gdObject) "__linkTools.weightSum" (JR.i32 (+ _distance 1)))
                    (jm_add_1 _queue _adjacent)
                    (if (not _found)
                        (progn
                        (jm_pick_2 this _picked _adjacent)))
                    (setf _found t))
                        (setf _i (JR.i32 (+ _i 1)))))))))
            (setf _distance (JR.i32 (+ _distance 1))))))
        (return-from jreturn (not (eq (JR.lexicalField this 'f_inverted) _found))))))

    
(unless (fboundp 'jm_withCollisionPair_2) (defgeneric jm_withCollisionPair_2 (this p1 p2)))
(defmethod jm_withCollisionPair_2 ((this GDInstruction) _output _moving)
  (declare (ignorable this _output _moving))
  (let ()
    (block jreturn
        (setf (JR.lexicalField this 'f_resultNode) _output)
        (setf (JR.lexicalField this 'f_pairSelection) t)
        (setf (JR.lexicalField this 'f_movingPair) _moving)
        (return-from jreturn this))))

    
(unless (fboundp 'jm_selectPhysicsPairs_0) (defgeneric jm_selectPhysicsPairs_0 (this)))
(defmethod jm_selectPhysicsPairs_0 ((this GDInstruction))
  (declare (ignorable this))
  (let (_matches _targets _started _layer _target _found _hit)
  (declare (ignorable _matches _targets _started _layer _target _found _hit))
    (block jreturn
        (setf _matches (jm_picks_1 (JR.lexicalField this 'f_state) (JR.lexicalField this 'f_resultNode)))
        (jm_reset_0 _matches)
        (setf _targets (ArrayList.jnew_0))
        (jm_collect_2 this (jm_p_1 this 2) _targets)
        (setf _started (equal (JR.lexicalField this 'f_type) "Physics2::CollisionStarted"))
        (let* ((jitems (JR.lexicalField this 'f_selection)) (jcursor (unless (vectorp jitems) (jm_iterator_0 jitems))) (joffset 0))
        (block jbreak (loop while (if jcursor (jm_hasNext_0 jcursor) (< joffset (length jitems))) do (let ((_layer (if jcursor (jm_next_0 jcursor) (prog1 (aref jitems joffset) (incf joffset)))))
                (block jcontinue
            (jm_consider_1 _matches _layer))))))
        (if (not (JR.lexicalField this 'f_inverted))
            (progn
            (let* ((jitems _targets) (jcursor (unless (vectorp jitems) (jm_iterator_0 jitems))) (joffset 0))
            (block jbreak (loop while (if jcursor (jm_hasNext_0 jcursor) (< joffset (length jitems))) do (let ((_target (if jcursor (jm_next_0 jcursor) (prog1 (aref jitems joffset) (incf joffset)))))
                    (block jcontinue
                (jm_consider_1 _matches _target))))))))
        (setf _found nil)
        (let* ((jitems (JR.lexicalField this 'f_selection)) (jcursor (unless (vectorp jitems) (jm_iterator_0 jitems))) (joffset 0))
        (block jbreak (loop while (if jcursor (jm_hasNext_0 jcursor) (< joffset (length jitems))) do (let ((_layer (if jcursor (jm_next_0 jcursor) (prog1 (aref jitems joffset) (incf joffset)))))
                (block jcontinue
            (if (jm_isDestroyed_0 _layer)
                (progn
                (return-from jcontinue)))
            (setf _hit nil)
            (let* ((jitems _targets) (jcursor (unless (vectorp jitems) (jm_iterator_0 jitems))) (joffset 0))
            (block jbreak (loop while (if jcursor (jm_hasNext_0 jcursor) (< joffset (length jitems))) do (let ((_target (if jcursor (jm_next_0 jcursor) (prog1 (aref jitems joffset) (incf joffset)))))
                    (block jcontinue
                (if (and (and (not (eq _layer _target)) (not (jm_isDestroyed_0 _target))) (jm_touching_3 (jm_physics_0 (JR.lexicalField this 'f_state)) _layer _target _started))
                    (progn
                    (setf _hit t)
                    (if (not (JR.lexicalField this 'f_inverted))
                        (progn
                        (jm_include_1 _matches _target))))))))))
            (if (not (eq _hit (JR.lexicalField this 'f_inverted)))
                (progn
                (jm_include_1 _matches _layer)
                (setf _found t))))))))
        (return-from jreturn _found))))

    
(unless (fboundp 'jm_selectPair_0) (defgeneric jm_selectPair_0 (this)))
(defmethod jm_selectPair_0 ((this GDInstruction))
  (declare (ignorable this))
  (let (_matches _targets _layer _found _blocked _a _b _x _y _u _v _target _source)
  (declare (ignorable _matches _targets _layer _found _blocked _a _b _x _y _u _v _target _source))
    (block jreturn
        (setf _matches (jm_picks_1 (JR.lexicalField this 'f_state) (JR.lexicalField this 'f_resultNode)))
        (jm_reset_0 _matches)
        (setf _targets (ArrayList.jnew_0))
        (jm_collect_2 this (jm_p_1 this 1) _targets)
        (let* ((jitems (JR.lexicalField this 'f_selection)) (jcursor (unless (vectorp jitems) (jm_iterator_0 jitems))) (joffset 0))
        (block jbreak (loop while (if jcursor (jm_hasNext_0 jcursor) (< joffset (length jitems))) do (let ((_layer (if jcursor (jm_next_0 jcursor) (prog1 (aref jitems joffset) (incf joffset)))))
                (block jcontinue
            (jm_consider_1 _matches _layer))))))
        (let* ((jitems _targets) (jcursor (unless (vectorp jitems) (jm_iterator_0 jitems))) (joffset 0))
        (block jbreak (loop while (if jcursor (jm_hasNext_0 jcursor) (< joffset (length jitems))) do (let ((_layer (if jcursor (jm_next_0 jcursor) (prog1 (aref jitems joffset) (incf joffset)))))
                (block jcontinue
            (jm_consider_1 _matches _layer))))))
        (setf _found nil)
        (let* ((jitems (JR.lexicalField this 'f_selection)) (jcursor (unless (vectorp jitems) (jm_iterator_0 jitems))) (joffset 0))
        (block jbreak (loop while (if jcursor (jm_hasNext_0 jcursor) (< joffset (length jitems))) do (let ((_source (if jcursor (jm_next_0 jcursor) (prog1 (aref jitems joffset) (incf joffset)))))
                (block jcontinue
            (if (jm_isDestroyed_0 _source)
                (progn
                (return-from jcontinue)))
            (setf _blocked nil)
            (let* ((jitems _targets) (jcursor (unless (vectorp jitems) (jm_iterator_0 jitems))) (joffset 0))
            (block jbreak (loop while (if jcursor (jm_hasNext_0 jcursor) (< joffset (length jitems))) do (let ((_target (if jcursor (jm_next_0 jcursor) (prog1 (aref jitems joffset) (incf joffset)))))
                    (block jcontinue
                (if (or (eq _source _target) (jm_isDestroyed_0 _target))
                    (progn
                    (return-from jcontinue)))
                (setf _a (slot-value _source 'f_gdObject))
                (setf _b (slot-value _target 'f_gdObject))
                (setf _x (JR.i32 (- (jm_X_0 _a) (* (slot-value _a 'f_boxOriginX) (abs (slot-value _a 'f_scaleX))))))
                (setf _y (JR.i32 (- (jm_Y_0 _a) (* (slot-value _a 'f_boxOriginY) (abs (slot-value _a 'f_scaleY))))))
                (setf _u (JR.i32 (- (jm_X_0 _b) (* (slot-value _b 'f_boxOriginX) (abs (slot-value _b 'f_scaleX))))))
                (setf _v (JR.i32 (- (jm_Y_0 _b) (* (slot-value _b 'f_boxOriginY) (abs (slot-value _b 'f_scaleY))))))
                (if (or (or (or (<= (+ _x (coerce (slot-value _a 'f_width) 'double-float)) _u) (>= _x (+ _u (coerce (slot-value _b 'f_width) 'double-float)))) (<= (+ _y (coerce (slot-value _a 'f_height) 'double-float)) _v)) (>= _y (+ _v (coerce (slot-value _b 'f_height) 'double-float))))
                    (progn
                    (return-from jcontinue)))
                (if (JR.lexicalField this 'f_inverted)
                    (progn
                    (setf _blocked t)
                    (return-from jbreak)))
                (if (JR.lexicalField this 'f_movingPair)
                    (progn
                    (if (and (and (= (JR.lexicalField this 'f_pairFrame) (jm_frameIndex_0 (JR.lexicalField this 'f_state))) (= (JR.lexicalField this 'f_previousPairX) (jm_X_0 _a))) (= (JR.lexicalField this 'f_previousPairY) (jm_Y_0 _a)))
                        (progn
                        (JR.throw (JR.newException "IllegalStateException" (JR.concat "Collision loop did not move " (JR.str (slot-value _a 'f_name)))))))
                    (setf (JR.lexicalField this 'f_pairFrame) (jm_frameIndex_0 (JR.lexicalField this 'f_state)))
                    (setf (JR.lexicalField this 'f_previousPairX) (jm_X_0 _a))
                    (setf (JR.lexicalField this 'f_previousPairY) (jm_Y_0 _a))))
                (jm_include_1 _matches _source)
                (jm_include_1 _matches _target)
                (return-from jreturn t))))))
            (if (and (JR.lexicalField this 'f_inverted) (not _blocked))
                (progn
                (jm_include_1 _matches _source)
                (setf _found t))))))))
        (return-from jreturn _found))))

    
(unless (fboundp 'jm_saveActionPair_2) (defgeneric jm_saveActionPair_2 (this p1 p2)))
(defmethod jm_saveActionPair_2 ((this GDInstruction) _source _target)
  (declare (ignorable this _source _target))
  (let (_targetIndex)
  (declare (ignorable _targetIndex))
    (block jreturn
        (setf (aref (JR.lexicalField this 'f_collisionContext) 0) _source)
        (setf (aref (JR.lexicalField this 'f_collisionContext) 1) _target)
        (jm_pick_2 this (JR.lexicalField this 'f_collisionContext) _source)
        (setf _targetIndex (JR.i32 (+ (JR.lexicalField this 'f_collisionActionOffset) (JR.lexicalField this 'f_collisionSlot))))
        (if (and (>= (JR.lexicalField this 'f_collisionSlot) 0) (< _targetIndex (length (JR.lexicalField this 'f_collisionContext))))
            (progn
            (setf (aref (JR.lexicalField this 'f_collisionContext) _targetIndex) _target))))))

    
(unless (fboundp 'jm_filteredContact_2) (defgeneric jm_filteredContact_2 (this p1 p2)))
(defmethod jm_filteredContact_2 ((this GDInstruction) _source _target)
  (declare (ignorable this _source _target))
  (let (_a _b _tolerance)
  (declare (ignorable _a _b _tolerance))
    (block jreturn
        (setf _a (slot-value _source 'f_gdObject))
        (setf _b (slot-value _target 'f_gdObject))
        (if (and (and (> (length (JR.lexicalField this 'f_parameters)) 4) (= (JR.i32 (jm_Angle_0 _a)) 0)) (= (JR.i32 (jm_Angle_0 _b)) 0))
            (progn
            (setf _tolerance (if (equal "yes" (jm_p_1 this 4)) 1 0))
            (return-from jreturn (and (and (and (>= (JR.i32 (+ (jm_X_0 _a) (slot-value _a 'f_width))) (JR.i32 (+ (jm_X_0 _b) _tolerance))) (>= (JR.i32 (+ (jm_X_0 _b) (slot-value _b 'f_width))) (JR.i32 (+ (jm_X_0 _a) _tolerance)))) (>= (JR.i32 (+ (jm_Y_0 _a) (slot-value _a 'f_height))) (JR.i32 (+ (jm_Y_0 _b) _tolerance)))) (>= (JR.i32 (+ (jm_Y_0 _b) (slot-value _b 'f_height))) (JR.i32 (+ (jm_Y_0 _a) _tolerance)))))))
        (return-from jreturn (GDInstruction.jm_intersects_2 _source _target)))))

    
(unless (fboundp 'jm_collisionSelection_1) (defgeneric jm_collisionSelection_1 (this p1)))
(defmethod jm_collisionSelection_1 ((this GDInstruction) _picked)
  (declare (ignorable this _picked))
  (let (_targets _filter _selection _matched _overlap _target _source)
  (declare (ignorable _targets _filter _selection _matched _overlap _target _source))
    (block jreturn
        (setf _targets (ArrayList.jnew_0))
        (jm_collect_2 this (jm_p_1 this 1) _targets)
        (setf _filter (equal (JR.lexicalField this 'f_type) "CollisionNP"))
        (setf _selection (jm_picks_1 (JR.lexicalField this 'f_state) (JR.lexicalField this 'f_resultNode)))
        (if _filter
            (progn
            (jm_reset_0 _selection)))
        (setf _matched nil)
        (let* ((jitems (JR.lexicalField this 'f_selection)) (jcursor (unless (vectorp jitems) (jm_iterator_0 jitems))) (joffset 0))
        (block jbreak (loop while (if jcursor (jm_hasNext_0 jcursor) (< joffset (length jitems))) do (let ((_source (if jcursor (jm_next_0 jcursor) (prog1 (aref jitems joffset) (incf joffset)))))
                (block jcontinue
            (if (jm_isDestroyed_0 _source)
                (progn
                (return-from jcontinue)))
            (setf _overlap nil)
            (let* ((jitems _targets) (jcursor (unless (vectorp jitems) (jm_iterator_0 jitems))) (joffset 0))
            (block jbreak (loop while (if jcursor (jm_hasNext_0 jcursor) (< joffset (length jitems))) do (let ((_target (if jcursor (jm_next_0 jcursor) (prog1 (aref jitems joffset) (incf joffset)))))
                    (block jcontinue
                (if (or (eq _source _target) (jm_isDestroyed_0 _target))
                    (progn
                    (return-from jcontinue)))
                (setf _overlap (if _filter (jm_filteredContact_2 this _source _target) (GDInstruction.jm_intersects_2 _source _target)))
                (if _overlap
                    (progn
                    (if (and (and (and _filter (not _matched)) (not (JR.lexicalField this 'f_inverted))) (>= (JR.lexicalField this 'f_collisionActionOffset) 0))
                        (progn
                        (jm_saveActionPair_2 this _source _target)))
                    (return-from jbreak))))))))
            (if _filter
                (progn
                (jm_consider_1 _selection _source)
                (if (not (eq (JR.lexicalField this 'f_inverted) _overlap))
                    (progn
                    (if (not _matched)
                        (progn
                        (jm_pick_2 this _picked _source)
                        (jm_pick_2 this (JR.lexicalField this 'f_createSource) _source)))
                    (jm_include_1 _selection _source)
                    (setf _matched t))))
                (if (not (eq _overlap (equal (JR.lexicalField this 'f_type) "AllCollide")))
                (progn
                (return-from jreturn (JR.lexicalField this 'f_inverted))))))))))
        (return-from jreturn (if _filter _matched (not (JR.lexicalField this 'f_inverted)))))))

    
(unless (fboundp 'jm_colliding_1) (defgeneric jm_colliding_1 (this p1)))
(defmethod jm_colliding_1 ((this GDInstruction) _picked)
  (declare (ignorable this _picked))
  (let (_candidates _iteration _hits _found _contact _first _second)
  (declare (ignorable _candidates _iteration _hits _found _contact _first _second))
    (block jreturn
        (setf _candidates (ArrayList.jnew_0))
        (jm_collect_2 this (jm_p_1 this 1) _candidates)
        (if (and (and (JR.lexicalField this 'f_iteratedCollisionTarget) (>= (JR.lexicalField this 'f_collisionSlot) 0)) (< (JR.lexicalField this 'f_collisionSlot) (length _picked)))
            (progn
            (setf _iteration (aref _picked (JR.lexicalField this 'f_collisionSlot)))
            (if (not (jm_contains_1 _candidates _iteration))
                (progn
                (return-from jreturn (JR.lexicalField this 'f_inverted))))
            (jm_clear_0 _candidates)
            (jm_add_1 _candidates _iteration)))
        (if (>= (JR.lexicalField this 'f_targetCollision) 0)
            (progn
            (setf _hits (jm_picks_1 (JR.lexicalField this 'f_state) (JR.lexicalField this 'f_targetCollision)))
            (jm_reset_0 _hits)
            (setf _found nil)
            (let* ((jitems _candidates) (jcursor (unless (vectorp jitems) (jm_iterator_0 jitems))) (joffset 0))
            (block jbreak (loop while (if jcursor (jm_hasNext_0 jcursor) (< joffset (length jitems))) do (let ((_second (if jcursor (jm_next_0 jcursor) (prog1 (aref jitems joffset) (incf joffset)))))
                    (block jcontinue
                (jm_consider_1 _hits _second)
                (if (jm_isDestroyed_0 _second)
                    (progn
                    (return-from jcontinue)))
                (setf _contact nil)
                (let* ((jitems (JR.lexicalField this 'f_selection)) (jcursor (unless (vectorp jitems) (jm_iterator_0 jitems))) (joffset 0))
                (block jbreak (loop while (if jcursor (jm_hasNext_0 jcursor) (< joffset (length jitems))) do (let ((_first (if jcursor (jm_next_0 jcursor) (prog1 (aref jitems joffset) (incf joffset)))))
                        (block jcontinue
                    (if (and (and (not (eq _first _second)) (not (jm_isDestroyed_0 _first))) (jm_filteredContact_2 this _first _second))
                        (progn
                        (setf _contact t)
                        (if (>= (JR.lexicalField this 'f_collisionActionOffset) 0)
                            (progn
                            (jm_saveActionPair_2 this _first _second))
                            (progn
                            (jm_pick_2 this (JR.lexicalField this 'f_collisionContext) _first)))
                        (if (and (>= (JR.lexicalField this 'f_collisionSlot) 0) (< (JR.lexicalField this 'f_collisionSlot) (length (JR.lexicalField this 'f_collisionContext))))
                            (progn
                            (setf (aref (JR.lexicalField this 'f_collisionContext) (JR.lexicalField this 'f_collisionSlot)) _second)))
                        (return-from jbreak))))))))
                (if (not (eq _contact (JR.lexicalField this 'f_inverted)))
                    (progn
                    (jm_include_1 _hits _second)
                    (setf _found t))))))))
            (return-from jreturn _found)))
        (let* ((jitems (JR.lexicalField this 'f_selection)) (jcursor (unless (vectorp jitems) (jm_iterator_0 jitems))) (joffset 0))
        (block jbreak (loop while (if jcursor (jm_hasNext_0 jcursor) (< joffset (length jitems))) do (let ((_first (if jcursor (jm_next_0 jcursor) (prog1 (aref jitems joffset) (incf joffset)))))
                (block jcontinue
            (if (jm_isDestroyed_0 _first)
                (progn
                (return-from jcontinue)))
            (let* ((jitems _candidates) (jcursor (unless (vectorp jitems) (jm_iterator_0 jitems))) (joffset 0))
            (block jbreak (loop while (if jcursor (jm_hasNext_0 jcursor) (< joffset (length jitems))) do (let ((_second (if jcursor (jm_next_0 jcursor) (prog1 (aref jitems joffset) (incf joffset)))))
                    (block jcontinue
                (if (or (eq _first _second) (jm_isDestroyed_0 _second))
                    (progn
                    (return-from jcontinue)))
                (if (GDInstruction.jm_intersects_2 _first _second)
                    (progn
                    (if (JR.lexicalField this 'f_inverted)
                        (progn
                        (return-from jreturn nil)))
                    (if (>= (JR.lexicalField this 'f_collisionActionOffset) 0)
                        (progn
                        (jm_saveActionPair_2 this _first _second)))
                    (jm_pick_2 this _picked _first)
                    (if (and (>= (JR.lexicalField this 'f_collisionSlot) 0) (< (JR.lexicalField this 'f_collisionSlot) (length _picked)))
                        (progn
                        (setf (aref _picked (JR.lexicalField this 'f_collisionSlot)) _second)))
                    (return-from jreturn t)))))))))))))
        (return-from jreturn (JR.lexicalField this 'f_inverted)))))

    
(unless (fboundp 'jm_dragCamera_0) (defgeneric jm_dragCamera_0 (this)))
(defmethod jm_dragCamera_0 ((this GDInstruction))
  (declare (ignorable this))
  (let (_name _direction _x _y _dx _dy _zoom)
  (declare (ignorable _name _direction _x _y _dx _dy _zoom))
    (block jreturn
        (if (and (> (jm_startedTouches_0 (JR.lexicalField this 'f_state)) 0) (not (jm_hasPointer_1 (JR.lexicalField this 'f_state) (JR.lexicalField this 'f_cameraPointer))))
            (progn
            (setf (JR.lexicalField this 'f_cameraPointer) (jm_startedId_1 (JR.lexicalField this 'f_state) 0))
            (setf (JR.lexicalField this 'f_previousPointerX) (jm_touchCoordinate_2 (JR.lexicalField this 'f_state) (JR.lexicalField this 'f_cameraPointer) t))
            (setf (JR.lexicalField this 'f_previousPointerY) (jm_touchCoordinate_2 (JR.lexicalField this 'f_state) (JR.lexicalField this 'f_cameraPointer) nil))))
        (if (not (jm_hasPointer_1 (JR.lexicalField this 'f_state) (JR.lexicalField this 'f_cameraPointer)))
            (progn
            (setf (JR.lexicalField this 'f_cameraPointer) (JR.i32 (- 1)))
            (return-from jreturn)))
        (setf _name (jm_s_1 this 2))
        (setf _direction (jm_s_1 this 3))
        (setf _x (jm_touchCoordinate_2 (JR.lexicalField this 'f_state) (JR.lexicalField this 'f_cameraPointer) t))
        (setf _y (jm_touchCoordinate_2 (JR.lexicalField this 'f_state) (JR.lexicalField this 'f_cameraPointer) nil))
        (setf _dx (if (equal _direction "vertical") 0 (JR.i32 (- (JR.lexicalField this 'f_previousPointerX) _x))))
        (setf _dy (if (equal _direction "horizontal") 0 (JR.i32 (- (JR.lexicalField this 'f_previousPointerY) _y))))
        (setf (JR.lexicalField this 'f_previousPointerX) _x)
        (setf (JR.lexicalField this 'f_previousPointerY) _y)
        (if (JR.lexicalField this 'f_roomView)
            (progn
            (setf _zoom (jm_cameraZoom_1 (JR.lexicalField this 'f_state) _name))
            (jm_centerWorldView_3 (JR.lexicalField this 'f_state) _name (JR.i32 (+ (jm_cameraLeft_1 (JR.lexicalField this 'f_state) _name) (JR.i32 (JR.round (/ (coerce _dx 'double-float) _zoom))))) (JR.i32 (+ (jm_cameraTop_1 (JR.lexicalField this 'f_state) _name) (JR.i32 (JR.round (/ (coerce _dy 'double-float) _zoom))))))
            (return-from jreturn)))
        (jm_setCameraOrigin_3 this _name (JR.i32 (+ (jm_cameraLeft_1 (JR.lexicalField this 'f_state) _name) _dx)) (JR.i32 (+ (jm_cameraTop_1 (JR.lexicalField this 'f_state) _name) _dy))))))

    
(unless (fboundp 'jm_withDistanceTargets_1) (defgeneric jm_withDistanceTargets_1 (this p1)))
(defmethod jm_withDistanceTargets_1 ((this GDInstruction) _output)
  (declare (ignorable this _output))
  (let ()
    (block jreturn
        (setf (JR.lexicalField this 'f_distanceTargets) t)
        (setf (JR.lexicalField this 'f_resultNode) _output)
        (return-from jreturn this))))

    
(unless (fboundp 'jm_selectDistanceTargets_0) (defgeneric jm_selectDistanceTargets_0 (this)))
(defmethod jm_selectDistanceTargets_0 ((this GDInstruction))
  (declare (ignorable this))
  (let (_result _nearest _matched _target _dx _dy)
  (declare (ignorable _result _nearest _matched _target _dx _dy))
    (block jreturn
        (setf _result (jm_picks_1 (JR.lexicalField this 'f_state) (JR.lexicalField this 'f_resultNode)))
        (jm_reset_0 _result)
        (jm_collect_2 this (jm_p_1 this 1) (JR.lexicalField this 'f_selection))
        (setf _nearest (jm_get_1 (slot-value (JR.lexicalField this 'f_state) 'f_nearestByNode) (JR.lexicalField this 'f_nearestNode)))
        (setf _matched nil)
        (progn
            (setf (JR.lexicalField this 'f_selected) 0)
            (block jbreak (loop while (< (JR.lexicalField this 'f_selected) (jm_size_0 (JR.lexicalField this 'f_selection))) do
                (block jcontinue
            (setf _target (jm_get_1 (JR.lexicalField this 'f_selection) (JR.lexicalField this 'f_selected)))
            (jm_consider_1 _result _target)
            (if (or (or (or (null _nearest) (eq _nearest _target)) (jm_isDestroyed_0 _nearest)) (jm_isDestroyed_0 _target))
                (progn
                (return-from jcontinue)))
            (setf _dx (coerce (JR.i32 (- (jm_CenterX_0 (slot-value _target 'f_gdObject)) (jm_CenterX_0 (slot-value _nearest 'f_gdObject)))) 'double-float))
            (setf _dy (coerce (JR.i32 (- (jm_CenterY_0 (slot-value _target 'f_gdObject)) (jm_CenterY_0 (slot-value _nearest 'f_gdObject)))) 'double-float))
            (if (not (eq (JR.lexicalField this 'f_inverted) (< (JR.hypot _dx _dy) (jm_n_1 this 2))))
                (progn
                (jm_include_1 _result _target)
                (setf _matched t))))
                (setf (JR.lexicalField this 'f_selected) (JR.i32 (+ (JR.lexicalField this 'f_selected) 1))))))
        (return-from jreturn _matched))))

    
(unless (fboundp 'jm_withNearestNode_1) (defgeneric jm_withNearestNode_1 (this p1)))
(defmethod jm_withNearestNode_1 ((this GDInstruction) _node)
  (declare (ignorable this _node))
  (let ()
    (block jreturn
        (setf (JR.lexicalField this 'f_nearestNode) _node)
        (return-from jreturn this))))

    
(unless (fboundp 'jm_withObjectSlot_1) (defgeneric jm_withObjectSlot_1 (this p1)))
(defmethod jm_withObjectSlot_1 ((this GDInstruction) _slot)
  (declare (ignorable this _slot))
  (let ()
    (block jreturn
        (setf (JR.lexicalField this 'f_objectSlot) _slot)
        (return-from jreturn this))))

    
(unless (fboundp 'jm_pick_2) (defgeneric jm_pick_2 (this p1 p2)))
(defmethod jm_pick_2 ((this GDInstruction) _picked _layer)
  (declare (ignorable this _picked _layer))
  (let ()
    (block jreturn
        (if (and (>= (JR.lexicalField this 'f_objectSlot) 0) (< (JR.lexicalField this 'f_objectSlot) (length _picked)))
            (progn
            (setf (aref _picked (JR.lexicalField this 'f_objectSlot)) _layer))))))

    
(unless (fboundp 'jm_objects_3) (defgeneric jm_objects_3 (this p1 p2 p3)))
(defmethod jm_objects_3 ((this GDInstruction) _name _index _picked)
  (declare (ignorable this _name _index _picked))
  (let (_sceneIndex _layer _node _action _i _matches _chosen _targets _found _x _y _nearest _best _distance _candidate _end)
  (declare (ignorable _sceneIndex _layer _node _action _i _matches _chosen _targets _found _x _y _nearest _best _distance _candidate _end))
    (block jreturn
        (setf _sceneIndex (and (and (>= _index 0) (equal _name (JR.lexicalField this 'f_pointerSelection))) (not (= (length _name) 0))))
        (if (typep (jm_get_1 (JR.lexicalField this 'f_arguments) _name) 'GDGameLayer)
            (progn
            (jm_add_1 (JR.lexicalField this 'f_selection) (jm_get_1 (JR.lexicalField this 'f_arguments) _name)))
            (if _sceneIndex
            (progn
            (jm_collectScene_2 this _name (JR.lexicalField this 'f_selection)))
            (progn
            (jm_collect_2 this _name (JR.lexicalField this 'f_selection)))))
        (if (or (or (or (or (or (or (or (or (and (and (equal (JR.lexicalField this 'f_type) "VarObjet") (JR.contains (jm_p_1 this 3) ".Variable(")) (not (JR.startsWith (jm_p_1 this 3) (JR.concat _name ".")))) (JR.lexicalField this 'f_platformCollisionSelection)) (equal (JR.lexicalField this 'f_type) "Raycast")) (equal (JR.lexicalField this 'f_type) "RaycastToPosition")) (equal (JR.lexicalField this 'f_type) "CollisionPoint")) (equal (JR.lexicalField this 'f_type) "PickRandomInstance")) (equal (JR.lexicalField this 'f_type) "AjoutHasard")) (JR.startsWith (JR.lexicalField this 'f_type) "ObjectStack::Contains")) (equal (JR.lexicalField this 'f_type) "ObjectStack::HasOnTop"))
            (progn
            nil)
            (if (and (>= (JR.lexicalField this 'f_objectSlot) 0) (< (JR.lexicalField this 'f_objectSlot) (length _picked)))
            (progn
            (setf _layer (aref _picked (JR.lexicalField this 'f_objectSlot)))
            (if (and (and (and (not (null _layer)) (> (length (JR.lexicalField this 'f_instanceFilters)) 0)) (equal _name (slot-value (slot-value _layer 'f_gdObject) 'f_name))) (not (jm_contains_1 (JR.lexicalField this 'f_selection) _layer)))
                (progn
                (return-from jreturn nil)))
            (if (and (not (null _layer)) (or (equal _name (slot-value (slot-value _layer 'f_gdObject) 'f_name)) (jm_contains_1 (JR.lexicalField this 'f_selection) _layer)))
                (progn
                (jm_clear_0 (JR.lexicalField this 'f_selection))
                (jm_add_1 (JR.lexicalField this 'f_selection) _layer))))
            (progn
            (let* ((jitems _picked) (jcursor (unless (vectorp jitems) (jm_iterator_0 jitems))) (joffset 0))
            (block jbreak (loop while (if jcursor (jm_hasNext_0 jcursor) (< joffset (length jitems))) do (let ((_layer (if jcursor (jm_next_0 jcursor) (prog1 (aref jitems joffset) (incf joffset)))))
                    (block jcontinue
                (if (and (and (and (not (null _layer)) (> (length (JR.lexicalField this 'f_instanceFilters)) 0)) (equal _name (slot-value (slot-value _layer 'f_gdObject) 'f_name))) (not (jm_contains_1 (JR.lexicalField this 'f_selection) _layer)))
                    (progn
                    (return-from jreturn nil)))
                (if (and (not (null _layer)) (or (equal _name (slot-value (slot-value _layer 'f_gdObject) 'f_name)) (jm_contains_1 (JR.lexicalField this 'f_selection) _layer)))
                    (progn
                    (jm_clear_0 (JR.lexicalField this 'f_selection))
                    (jm_add_1 (JR.lexicalField this 'f_selection) _layer)
                    (return-from jbreak)))))))))))
        (if (and (and (JR.lexicalField this 'f_createdOrbitTarget) (< _index 0)) (> (jm_size_0 (JR.lexicalField this 'f_selection)) 1))
            (progn
            (jm_clear_0 (jm_subList_2 (JR.lexicalField this 'f_selection) 0 (JR.i32 (- (jm_size_0 (JR.lexicalField this 'f_selection)) 1))))))
        (if (>= _index 0)
            (progn
            (if (>= _index (jm_size_0 (JR.lexicalField this 'f_selection)))
                (progn
                (jm_clear_0 (JR.lexicalField this 'f_selection)))
                (progn
                (setf _layer (jm_get_1 (JR.lexicalField this 'f_selection) _index))
                (jm_clear_0 (JR.lexicalField this 'f_selection))
                (if (or (not _sceneIndex) (jm_overPointer_3 (JR.lexicalField this 'f_state) _layer (jm_MouseX_0 (JR.lexicalField this 'f_util)) (jm_MouseY_0 (JR.lexicalField this 'f_util))))
                    (progn
                    (jm_add_1 (JR.lexicalField this 'f_selection) _layer)
                    (if _sceneIndex
                        (progn
                        (let* ((jitems (JR.lexicalField this 'f_instanceFilters)) (jcursor (unless (vectorp jitems) (jm_iterator_0 jitems))) (joffset 0))
                        (block jbreak (loop while (if jcursor (jm_hasNext_0 jcursor) (< joffset (length jitems))) do (let ((_node (if jcursor (jm_next_0 jcursor) (prog1 (aref jitems joffset) (incf joffset)))))
                                (block jcontinue
                            (jm_restrict_1 (jm_picks_1 (JR.lexicalField this 'f_state) _node) (JR.lexicalField this 'f_selection)))))))))))))))
        (if (JR.lexicalField this 'f_behaviorAction)
            (progn
            (setf _action (jm_get_1 (JR.lexicalField this 'f_behaviorExpressions) (JR.lexicalField this 'f_type)))
            (progn
                (setf _i 0)
                (block jbreak (loop while (< _i (jm_size_0 (JR.lexicalField this 'f_selection))) do
                    (block jcontinue
                (setf (JR.lexicalField this 'f_selected) _i)
                (jm_applyTo_3 _action this (jm_get_1 (JR.lexicalField this 'f_selection) _i) (JR.lexicalField this 'f_healthDefaults)))
                    (setf _i (JR.i32 (+ _i 1))))))
            (return-from jreturn t)))
        (if (JR.lexicalField this 'f_pairSelection)
            (progn
            (return-from jreturn (jm_selectPair_0 this))))
        (if (and (>= (JR.lexicalField this 'f_resultNode) 0) (or (equal (JR.lexicalField this 'f_type) "Physics2::Collision") (equal (JR.lexicalField this 'f_type) "Physics2::CollisionStarted")))
            (progn
            (return-from jreturn (jm_selectPhysicsPairs_0 this))))
        (if (or (or (equal (JR.lexicalField this 'f_type) "NoneCollide") (equal (JR.lexicalField this 'f_type) "AllCollide")) (and (equal (JR.lexicalField this 'f_type) "CollisionNP") (>= (JR.lexicalField this 'f_resultNode) 0)))
            (progn
            (return-from jreturn (jm_collisionSelection_1 this _picked))))
        (if (equal (JR.lexicalField this 'f_type) "CollisionNP")
            (progn
            (return-from jreturn (jm_colliding_1 this _picked))))
        (if (or (equal (JR.lexicalField this 'f_type) "RaycastToPosition") (equal (JR.lexicalField this 'f_type) "Raycast"))
            (progn
            (if (>= (JR.lexicalField this 'f_resultNode) 0)
                (progn
                (jm_reset_0 (jm_picks_1 (JR.lexicalField this 'f_state) (JR.lexicalField this 'f_resultNode)))))
            (return-from jreturn (jm_raycast_1 this _picked))))
        (if (or (or (or (>= (JR.lexicalField this 'f_resultNode) 0) (equal (JR.lexicalField this 'f_type) "PickRandomInstance")) (equal (JR.lexicalField this 'f_type) "AjoutHasard")) (equal (JR.lexicalField this 'f_type) "EstTourne"))
            (progn
            (setf _matches (jm_picks_1 (JR.lexicalField this 'f_state) (JR.lexicalField this 'f_resultNode)))
            (jm_reset_0 _matches)
            (if (or (equal (JR.lexicalField this 'f_type) "PickRandomInstance") (equal (JR.lexicalField this 'f_type) "AjoutHasard"))
                (progn
                (setf _chosen (jm_choose_2 _matches (JR.lexicalField this 'f_selection) (slot-value (JR.lexicalField this 'f_state) 'f_instanceRandom)))
                (if (and _chosen (not (JR.lexicalField this 'f_inverted)))
                    (progn
                    (jm_restrict_1 _matches (JR.lexicalField this 'f_selection))
                    (jm_pick_2 this _picked (jm_get_1 (JR.lexicalField this 'f_selection) 0))))
                (return-from jreturn (not (eq (JR.lexicalField this 'f_inverted) _chosen)))))
            (if (equal (JR.lexicalField this 'f_type) "EstTourne")
                (progn
                (setf _targets (ArrayList.jnew_0))
                (jm_collect_2 this (jm_p_1 this 1) _targets)
                (return-from jreturn (jm_facing_4 _matches (JR.lexicalField this 'f_selection) _targets (jm_n_1 this 2) (JR.lexicalField this 'f_inverted)))))
            (setf _found nil)
            (progn
                (setf (JR.lexicalField this 'f_selected) 0)
                (block jbreak (loop while (< (JR.lexicalField this 'f_selected) (jm_size_0 (JR.lexicalField this 'f_selection))) do
                    (block jcontinue
                (setf _layer (jm_get_1 (JR.lexicalField this 'f_selection) (JR.lexicalField this 'f_selected)))
                (jm_consider_1 _matches _layer)
                (if (and (not (jm_isDestroyed_0 _layer)) (not (eq (JR.lexicalField this 'f_inverted) (jm_test_1 this _layer))))
                    (progn
                    (jm_include_1 _matches _layer)
                    (if (not _found)
                        (progn
                        (if (equal "CollisionPoint" (JR.lexicalField this 'f_type))
                            (progn
                            (jm_pick_2 this _picked _layer)))
                        (jm_pick_2 this (JR.lexicalField this 'f_createSource) _layer)))
                    (setf _found t))))
                    (setf (JR.lexicalField this 'f_selected) (JR.i32 (+ (JR.lexicalField this 'f_selected) 1))))))
            (return-from jreturn _found)))
        (if (equal (JR.lexicalField this 'f_type) "PickNearest")
            (progn
            (jm_remove_1 (slot-value (JR.lexicalField this 'f_state) 'f_nearestByNode) (JR.lexicalField this 'f_nearestNode))
            (if (jm_isEmpty_0 (JR.lexicalField this 'f_selection))
                (progn
                (return-from jreturn nil)))
            (setf _x (jm_n_1 this 1))
            (setf _y (jm_n_1 this 2))
            (setf _nearest (jm_get_1 (JR.lexicalField this 'f_selection) 0))
            (setf _best (JR.hypot (- (coerce (jm_CenterX_0 (slot-value _nearest 'f_gdObject)) 'double-float) _x) (- (coerce (jm_CenterY_0 (slot-value _nearest 'f_gdObject)) 'double-float) _y)))
            (let* ((jitems (JR.lexicalField this 'f_selection)) (jcursor (unless (vectorp jitems) (jm_iterator_0 jitems))) (joffset 0))
            (block jbreak (loop while (if jcursor (jm_hasNext_0 jcursor) (< joffset (length jitems))) do (let ((_candidate (if jcursor (jm_next_0 jcursor) (prog1 (aref jitems joffset) (incf joffset)))))
                    (block jcontinue
                (setf _distance (JR.hypot (- (coerce (jm_CenterX_0 (slot-value _candidate 'f_gdObject)) 'double-float) _x) (- (coerce (jm_CenterY_0 (slot-value _candidate 'f_gdObject)) 'double-float) _y)))
                (if (if (JR.lexicalField this 'f_inverted) (> _distance _best) (< _distance _best))
                    (progn
                    (setf _nearest _candidate)
                    (setf _best _distance))))))))
            (jm_pick_2 this _picked _nearest)
            (if (>= (JR.lexicalField this 'f_nearestNode) 0)
                (progn
                (jm_put_2 (slot-value (JR.lexicalField this 'f_state) 'f_nearestByNode) (JR.lexicalField this 'f_nearestNode) _nearest)))
            (return-from jreturn t)))
        (if (and (>= (JR.lexicalField this 'f_nearestNode) 0) (jm_contains_1 (JR.lexicalField this 'f_selection) (jm_get_1 (slot-value (JR.lexicalField this 'f_state) 'f_nearestByNode) (JR.lexicalField this 'f_nearestNode))))
            (progn
            (jm_clear_0 (JR.lexicalField this 'f_selection))
            (jm_add_1 (JR.lexicalField this 'f_selection) (jm_get_1 (slot-value (JR.lexicalField this 'f_state) 'f_nearestByNode) (JR.lexicalField this 'f_nearestNode)))))
        (if (equal (JR.lexicalField this 'f_type) "PickedInstancesCount")
            (progn
            (return-from jreturn (not (eq (JR.lexicalField this 'f_inverted) (jm_matches_2 this (jm_pickedCount_2 this _name (JR.lexicalField this 'f_selection)) 1))))))
        (setf _action (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (and (JR.startsWith (JR.lexicalField this 'f_type) "LevelSelector::LevelSelector::") (not (JR.endsWith (JR.lexicalField this 'f_type) "::IsAnyLevelChosen"))) (not (eq (JR.lexicalField this 'f_orbitDefaults) (GDInstruction.jstatic_NO_ORBIT)))) (equal (JR.lexicalField this 'f_type) "ObjectStack::ObjectStack::AddOnTop")) (equal (JR.lexicalField this 'f_type) "ObjectStack::ObjectStack::Remove")) (equal (JR.lexicalField this 'f_type) "ObjectStack::ObjectStack::Clear")) (JR.startsWith (JR.lexicalField this 'f_type) "Recolorizer::")) (equal (JR.lexicalField this 'f_type) "PlayingCard::PlayingCard::SetCardId")) (equal (JR.lexicalField this 'f_type) "GamepadTester::GamepadTester::SetPlayerId")) (equal (JR.lexicalField this 'f_type) "CancellableDraggable::CancellableDraggable::CancelLastDragging")) (equal (JR.lexicalField this 'f_type) "CancellableDraggable::CancellableDraggable::CancelLastDraggingS")) (equal (JR.lexicalField this 'f_type) "Sticker::Sticker::Unstick")) (equal (JR.lexicalField this 'f_type) "ObjectStack::ObjectStack::MoveInto")) (equal (JR.lexicalField this 'f_type) "ObjectStack::ObjectStack::Shuffle")) (equal (JR.lexicalField this 'f_type) "ThreeDFlip::ThreeDFlip::Flip")) (equal (JR.lexicalField this 'f_type) "Territory::Territory::Initialize")) (equal (JR.lexicalField this 'f_type) "PathPainter::PathPainter::Abort")) (equal (JR.lexicalField this 'f_type) "PathPainter::PathPainter::Reset")) (equal (JR.lexicalField this 'f_type) "PathPainter::PathPainter::DrawPathOnField")) (equal (JR.lexicalField this 'f_type) "SpriteToggleSwitch::SpriteToggleSwitch::ToggleChecked")) (and (JR.startsWith (JR.lexicalField this 'f_type) "Turret::Turret::") (not (equal (JR.lexicalField this 'f_type) "Turret::Turret::IsMoving")))) (equal (JR.lexicalField this 'f_type) "ThreeDFlip::ThreeDFlip::FlipToSecond")) (and (JR.startsWith (JR.lexicalField this 'f_type) "Flash::Flash") (not (JR.endsWith (JR.lexicalField this 'f_type) "::IsFlashing")))) (equal (JR.lexicalField this 'f_type) "ObjectSpawner::ObjectSpawner::SetSpawnerCapacity")) (JR.startsWith (JR.lexicalField this 'f_type) "VideoAction::")) (equal (JR.lexicalField this 'f_type) "ObjectSpawner::ObjectSpawner::SetSpawnPeriod")) (equal (JR.lexicalField this 'f_type) "ObjectSpawner::ObjectSpawner::SpawnObject")) (and (and (and (JR.startsWith (JR.lexicalField this 'f_type) "MarchingSquares::MarchingSquaresBehavior::") (not (JR.endsWith (JR.lexicalField this 'f_type) "::ContainsPoint"))) (not (JR.endsWith (JR.lexicalField this 'f_type) "::CheckFieldValue"))) (not (JR.endsWith (JR.lexicalField this 'f_type) "::CheckFillOutside")))) (JR.startsWith (JR.lexicalField this 'f_type) "PrimitiveDrawing::")) (and (JR.startsWith (JR.lexicalField this 'f_type) "Physics2::Add") (JR.contains (JR.lexicalField this 'f_type) "Joint"))) (equal (JR.lexicalField this 'f_type) "Physics2::SetFixedRotation")) (equal (JR.lexicalField this 'f_type) "Physics2::SetDynamic")) (equal (JR.lexicalField this 'f_type) "Physics2::ApplyImpulse")) (equal (JR.lexicalField this 'f_type) "Physics2::ApplyForceTowardPosition")) (equal (JR.lexicalField this 'f_type) "Physics2::SetStatic")) (equal (JR.lexicalField this 'f_type) "Physics2::LinearVelocityX")) (equal (JR.lexicalField this 'f_type) "Physics2::LinearVelocityY")) (equal (JR.lexicalField this 'f_type) "Physics2::LinearVelocityAngle")) (equal (JR.lexicalField this 'f_type) "Physics2::LinearDamping")) (equal (JR.lexicalField this 'f_type) "Physics2::ApplyForce")) (equal (JR.lexicalField this 'f_type) "Physics2::ApplyImpulseTowardPosition")) (equal (JR.lexicalField this 'f_type) "Physics2::ApplyPolarImpulse")) (equal (JR.lexicalField this 'f_type) "Physics2::ApplyPolarForce")) (equal (JR.lexicalField this 'f_type) "Physics2::ApplyTorque")) (equal (JR.lexicalField this 'f_type) "ModVarObjet")) (equal (JR.lexicalField this 'f_type) "OpacityCapability::OpacityBehavior::SetValue")) (equal (JR.lexicalField this 'f_type) "Player::PlayerBehavior::PutBomb")) (equal (JR.lexicalField this 'f_type) "Player::PlayerBehavior::AllowToWalkOnBomb")) (equal (JR.lexicalField this 'f_type) "Player::PlayerBehavior::SeparateFromBomb")) (equal (JR.lexicalField this 'f_type) "PauseObjectTimer")) (equal (JR.lexicalField this 'f_type) "UnPauseObjectTimer")) (equal (JR.lexicalField this 'f_type) "RemoveObjectTimer")) (equal (JR.lexicalField this 'f_type) "Delete")) (equal (JR.lexicalField this 'f_type) "ResetObjectTimer")) (equal (JR.lexicalField this 'f_type) "SetNumberObjectVariable")) (equal (JR.lexicalField this 'f_type) "Tween::TweenBehavior::AddObjectPositionTween2")) (equal (JR.lexicalField this 'f_type) "Tween::TweenBehavior::AddObjectOpacityTween2")) (equal (JR.lexicalField this 'f_type) "Tween::AddObjectOpacityTween")) (equal (JR.lexicalField this 'f_type) "Tween::AddObjectScaleTween")) (equal (JR.lexicalField this 'f_type) "Tween::AddObjectAngleTween")) (equal (JR.lexicalField this 'f_type) "Tween::AddObjectPositionTween")) (equal (JR.lexicalField this 'f_type) "Tween::AddObjectPositionXTween")) (equal (JR.lexicalField this 'f_type) "Tween::AddObjectPositionYTween")) (equal (JR.lexicalField this 'f_type) "Tween::TweenBehavior::AddObjectPositionXTween2")) (equal (JR.lexicalField this 'f_type) "Tween::TweenBehavior::AddObjectPositionYTween2")) (equal (JR.lexicalField this 'f_type) "Tween::TweenBehavior::AddObjectScaleTween2")) (equal (JR.lexicalField this 'f_type) "SetCenter")) (equal (JR.lexicalField this 'f_type) "SetCenterX")) (equal (JR.lexicalField this 'f_type) "SetCenterY")) (equal (JR.lexicalField this 'f_type) "FlippableCapability::FlippableBehavior::FlipY")) (equal (JR.lexicalField this 'f_type) "FlippableCapability::FlippableBehavior::FlipX")) (equal (JR.lexicalField this 'f_type) "SpriteMultitouchJoystick::SpriteMultitouchJoystick::TeleportAndPress")) (equal (JR.lexicalField this 'f_type) "SpriteMultitouchJoystick::SpriteMultitouchJoystick::ActivateControl")) (equal (JR.lexicalField this 'f_type) "ActivateBehavior")) (JR.startsWith (JR.lexicalField this 'f_type) "TopDownMovementBehavior::Simulate")) (equal (JR.lexicalField this 'f_type) "AdvancedJump::HorizontalDash::SimulateDashKey")) (equal (JR.lexicalField this 'f_type) "AdvancedJump::DiveDash::SimulateDiveKey")) (JR.startsWith (JR.lexicalField this 'f_type) "HedgehogPlatformer::HedgehogCharacter::Simulate")) (equal (JR.lexicalField this 'f_type) "HedgehogPlatformer::HedgehogCharacterRolling::SimulateSpindashOrJumpKey")) (equal (JR.lexicalField this 'f_type) "PlatformBehavior::SimulateLeftKey")) (equal (JR.lexicalField this 'f_type) "PlatformBehavior::SimulateRightKey")) (equal (JR.lexicalField this 'f_type) "PlatformBehavior::SimulateJumpKey")) (equal (JR.lexicalField this 'f_type) "PlatformBehavior::SimulateUpKey")) (equal (JR.lexicalField this 'f_type) "PlatformBehavior::SimulateDownKey")) (equal (JR.lexicalField this 'f_type) "PlatformBehavior::SimulateLadderKey")) (equal (JR.lexicalField this 'f_type) "TextContainerCapability::TextContainerBehavior::SetValue")) (equal (JR.lexicalField this 'f_type) "TextInput::TextInputObject::SetText")) (equal (JR.lexicalField this 'f_type) "TextInput::TextInputObject::Focus")) (equal (JR.lexicalField this 'f_type) "TextObject::String")) (equal (JR.lexicalField this 'f_type) "EnableEffect")) (equal (JR.lexicalField this 'f_type) "SetEffectStringParameter")) (equal (JR.lexicalField this 'f_type) "SetEffectDoubleParameter")) (equal (JR.lexicalField this 'f_type) "SnapToGrid::SnapObjectToVirtualGrid")) (equal (JR.lexicalField this 'f_type) "SetStringObjectVariable")) (equal (JR.lexicalField this 'f_type) "SetBooleanObjectVariable")) (equal (JR.lexicalField this 'f_type) "SetObjectVariableAsBoolean")) (equal (JR.lexicalField this 'f_type) "Sticker::Sticker::Stick")) (equal (JR.lexicalField this 'f_type) "ToggleObjectVariableAsBoolean")) (equal (JR.lexicalField this 'f_type) "PushStringToObjectVariable")) (equal (JR.lexicalField this 'f_type) "PushNumberToObjectVariable")) (equal (JR.lexicalField this 'f_type) "ObjectVariableRemoveAt")) (equal (JR.lexicalField this 'f_type) "PlatformBehavior::SetCanJump")) (equal (JR.lexicalField this 'f_type) "PlatformBehavior::JumpSpeed")) (equal (JR.lexicalField this 'f_type) "PlatformBehavior::SimulateControl")) (equal (JR.lexicalField this 'f_type) "PlatformBehavior::JumpSustainTime")) (equal (JR.lexicalField this 'f_type) "PlatformBehavior::Gravity")) (equal (JR.lexicalField this 'f_type) "PlatformBehavior::MaxFallingSpeed")) (equal (JR.lexicalField this 'f_type) "PlatformerTrajectory::PlatformerEvaluator::SetJumpHeight")) (equal (JR.lexicalField this 'f_type) "PlatformerTrajectory::PlatformerEvaluator::DrawJump")) (equal (JR.lexicalField this 'f_type) "SetX")) (equal (JR.lexicalField this 'f_type) "SetY")) (equal (JR.lexicalField this 'f_type) "Show")) (equal (JR.lexicalField this 'f_type) "Hide")) (equal (JR.lexicalField this 'f_type) "BehaviorRemapper::RemapForPlatformer::SetCustom")) (equal (JR.lexicalField this 'f_type) "PauseAnimation")) (equal (JR.lexicalField this 'f_type) "PlayAnimation")) (equal (JR.lexicalField this 'f_type) "AnimatableCapability::AnimatableBehavior::PauseAnimation")) (equal (JR.lexicalField this 'f_type) "AnimatableCapability::AnimatableBehavior::PlayAnimation")) (equal (JR.lexicalField this 'f_type) "BBText::SetWrappingWidth")) (equal (JR.lexicalField this 'f_type) "BBText::SetColor")) (equal (JR.lexicalField this 'f_type) "TextObject::Text::SetFontSize")) (equal (JR.lexicalField this 'f_type) "TextObject::Scale")) (equal (JR.lexicalField this 'f_type) "TextObject::WrappingWidth")) (equal (JR.lexicalField this 'f_type) "ResourceBar::ResourceBar::SetValue")) (equal (JR.lexicalField this 'f_type) "PanelSpriteContinuousBar::PanelSpriteContinuousBar::SetValue")) (equal (JR.lexicalField this 'f_type) "PanelSpriteContinuousBar::PanelSpriteContinuousBar::SetMaxValue")) (equal (JR.lexicalField this 'f_type) "Tween::StopTween")) (equal (JR.lexicalField this 'f_type) "Tween::TweenBehavior::AddObjectVariableTween3")) (equal (JR.lexicalField this 'f_type) "Tween::TweenBehavior::AddObjectOpacityTween3")) (and (JR.startsWith (JR.lexicalField this 'f_type) "AbilityBar::AbilityBar::") (not (JR.endsWith (JR.lexicalField this 'f_type) "::WasTriggered")))) (equal (JR.lexicalField this 'f_type) "ScoreCounter::ScoreCounter::SetScore")) (equal (JR.lexicalField this 'f_type) "PanelSpriteButton::PanelSpriteButton::SetLabelText")) (equal (JR.lexicalField this 'f_type) "PanelSpriteButton::PanelSpriteButton::SetOpacity")) (equal (JR.lexicalField this 'f_type) "PanelSpriteButton::PanelSpriteButton::Activate")) (equal (JR.lexicalField this 'f_type) "TopDownMovementBehavior::MaxSpeed")) (equal (JR.lexicalField this 'f_type) "TopDownMovementBehavior::Deceleration")) (JR.startsWith (JR.lexicalField this 'f_type) "TileMap::Set")) (equal (JR.lexicalField this 'f_type) "TopDownMovementBehavior::IgnoreDefaultControls")) (equal (JR.lexicalField this 'f_type) "ChangeLayer")) (equal (JR.lexicalField this 'f_type) "ChangeScaleWidth")) (equal (JR.lexicalField this 'f_type) "ChangeScaleHeight")) (equal (JR.lexicalField this 'f_type) "SetXY")) (equal (JR.lexicalField this 'f_type) "MettreXY")) (equal (JR.lexicalField this 'f_type) "MettreX")) (equal (JR.lexicalField this 'f_type) "MettreY")) (equal (JR.lexicalField this 'f_type) "Health::Health::Hit")) (equal (JR.lexicalField this 'f_type) "Health::Health::SetHealth")) (equal (JR.lexicalField this 'f_type) "MagneticEffect::MagneticEffect::Attraction")) (equal (JR.lexicalField this 'f_type) "MagneticEffect::MagneticEffect::StopAttraction")) (and (JR.startsWith (JR.lexicalField this 'f_type) "RectangleMovement::RectangleMovement::") (not (JR.contains (JR.lexicalField this 'f_type) "::Is")))) (equal (JR.lexicalField this 'f_type) "CurvedMovement::SpeedPathMovement::SetPath")) (equal (JR.lexicalField this 'f_type) "CurvedMovement::SpeedPathMovement::SetPositionOnPath")) (equal (JR.lexicalField this 'f_type) "CurvedMovement::SpeedPathMovement::AccelarateAt")) (equal (JR.lexicalField this 'f_type) "AddForceVers")) (equal (JR.lexicalField this 'f_type) "AddForceTowardObject")) (equal (JR.lexicalField this 'f_type) "PutAroundPosition")) (equal (JR.lexicalField this 'f_type) "PutAroundObject")) (equal (JR.lexicalField this 'f_type) "AddForceAL")) (equal (JR.lexicalField this 'f_type) "AddForceXY")) (equal (JR.lexicalField this 'f_type) "ChangeScale")) (equal (JR.lexicalField this 'f_type) "ChangePlan")) (equal (JR.lexicalField this 'f_type) "SetZOrder")) (equal (JR.lexicalField this 'f_type) "AnimatableCapability::AnimatableBehavior::SetSpeedScale")) (equal (JR.lexicalField this 'f_type) "SpineObject::SpineObject::SetAnimation")) (equal (JR.lexicalField this 'f_type) "ChangeAnimationSpeedScale")) (equal (JR.lexicalField this 'f_type) "PlatformBehavior::MaxSpeed")) (equal (JR.lexicalField this 'f_type) "FlipX")) (equal (JR.lexicalField this 'f_type) "AnimatableCapability::AnimatableBehavior::SetName")) (JR.startsWith (JR.lexicalField this 'f_type) "Bounce::Bounce::BounceOff")) (equal (JR.lexicalField this 'f_type) "SpriteToggleSwitch::SpriteToggleSwitch::SetChecked")) (equal (JR.lexicalField this 'f_type) "DraggablePhysics::DraggablePhysics::SetMaxForce")) (equal (JR.lexicalField this 'f_type) "DraggablePhysics::DraggablePhysics::SetMouseButton")) (equal (JR.lexicalField this 'f_type) "DraggablePhysics::DraggablePhysics::SetFrequency")) (equal (JR.lexicalField this 'f_type) "DraggablePhysics::DraggablePhysics::SetDamping")) (equal (JR.lexicalField this 'f_type) "DraggablePhysics::DraggablePhysics::ReleaseDrag")) (equal (JR.lexicalField this 'f_type) "PanelSpriteSlider::PanelSpriteSlider::SetValue")) (equal (JR.lexicalField this 'f_type) "PanelSpriteSlider::PanelSpriteSlider::Activate")) (equal (JR.lexicalField this 'f_type) "ScalableCapability::ScalableBehavior::SetX")) (equal (JR.lexicalField this 'f_type) "ScalableCapability::ScalableBehavior::SetY")) (equal (JR.lexicalField this 'f_type) "ResizableCapability::ResizableBehavior::SetWidth")) (equal (JR.lexicalField this 'f_type) "ResizableCapability::ResizableBehavior::SetHeight")) (equal (JR.lexicalField this 'f_type) "FaceForward::FaceForward::SetRotationSpeed")) (equal (JR.lexicalField this 'f_type) "Checkbox::Checkbox::SetChecked")) (equal (JR.lexicalField this 'f_type) "DraggableSliderControl::DraggableSliderControl::SetValue")) (equal (JR.lexicalField this 'f_type) "DraggableSliderControl::DraggableSliderControl::SetValueMax")) (equal (JR.lexicalField this 'f_type) "BitmapText::SetTint")) (equal (JR.lexicalField this 'f_type) "BitmapText::BitmapTextObject::SetText")) (equal (JR.lexicalField this 'f_type) "BitmapText::BitmapTextObject::SetOpacity")) (equal (JR.lexicalField this 'f_type) "ScalableCapability::ScalableBehavior::SetValue")) (equal (JR.lexicalField this 'f_type) "ChangeColor")) (equal (JR.lexicalField this 'f_type) "Opacity")) (equal (JR.lexicalField this 'f_type) "Rotate")) (equal (JR.lexicalField this 'f_type) "RotateTowardPosition")) (equal (JR.lexicalField this 'f_type) "TourneVersPos")) (equal (JR.lexicalField this 'f_type) "TourneVers")) (equal (JR.lexicalField this 'f_type) "MultitouchJoystick::MultitouchJoystick::ActivateJoystick")) (equal (JR.lexicalField this 'f_type) "RotateTowardAngle")) (equal (JR.lexicalField this 'f_type) "TiledUnitsBar::TiledUnitsBar::SetValue")) (equal (JR.lexicalField this 'f_type) "TiledSpriteObject::Width")) (equal (JR.lexicalField this 'f_type) "TiledSpriteObject::SetOpacity")) (equal (JR.lexicalField this 'f_type) "TiledSpriteObject::XOffset")) (equal (JR.lexicalField this 'f_type) "TiledSpriteObject::YOffset")) (equal (JR.lexicalField this 'f_type) "SeparateFromObjects")) (equal (JR.lexicalField this 'f_type) "AddForceTowardPosition")) (equal (JR.lexicalField this 'f_type) "PathfindingBehavior::MaxSpeed")) (equal (JR.lexicalField this 'f_type) "PathfindingBehavior::SetDestination")) (equal (JR.lexicalField this 'f_type) "NavMeshPathfinding::MoveTo")) (equal (JR.lexicalField this 'f_type) "CharacterMovement::ChooseAnimationDirection")) (equal (JR.lexicalField this 'f_type) "DrawPathfinding::DrawPathfinding::DrawPathfinding")) (equal (JR.lexicalField this 'f_type) "SetAngle")) (equal (JR.lexicalField this 'f_type) "ChangeDirection")) (equal (JR.lexicalField this 'f_type) "Arreter")) (equal (JR.lexicalField this 'f_type) "ClearForces")) (equal (JR.lexicalField this 'f_type) "ChangeSprite")) (equal (JR.lexicalField this 'f_type) "ChangeAnimation")) (equal (JR.lexicalField this 'f_type) "SetAnimationName")) (equal (JR.lexicalField this 'f_type) "AnimatableCapability::AnimatableBehavior::SetIndex")))
        (setf _end (jm_size_0 (JR.lexicalField this 'f_selection)))
        (progn
            (setf (JR.lexicalField this 'f_selected) 0)
            (block jbreak (loop while (< (JR.lexicalField this 'f_selected) _end) do
                (block jcontinue
            (setf _layer (jm_get_1 (JR.lexicalField this 'f_selection) (JR.lexicalField this 'f_selected)))
            (if _action
                (progn
                (if (and (not (= (length (JR.lexicalField this 'f_buttonFilter)) 0)) (eq (JR.lexicalField this 'f_buttonInverted) (jm_buttonMatches_2 this _layer (JR.lexicalField this 'f_buttonFilter))))
                    (progn
                    (return-from jcontinue)))
                (if (and (and (jm_matchesNumbers_1 this (slot-value _layer 'f_gdObject)) (jm_matchesStrings_1 this (slot-value _layer 'f_gdObject))) (jm_matchesCaptions_1 this _layer))
                    (progn
                    (jm_change_1 this _layer))))
                (if (and (JR.lexicalField this 'f_pointerFilter) (not (jm_overPointer_3 (JR.lexicalField this 'f_state) _layer (jm_MouseX_0 (JR.lexicalField this 'f_util)) (jm_MouseY_0 (JR.lexicalField this 'f_util)))))
                (progn
                (return-from jcontinue))
                (if (not (eq (JR.lexicalField this 'f_inverted) (jm_test_1 this _layer)))
                (progn
                (jm_pick_2 this _picked _layer)
                (return-from jreturn t))))))
                (setf (JR.lexicalField this 'f_selected) (JR.i32 (+ (JR.lexicalField this 'f_selected) 1))))))
        (return-from jreturn _action))))

    
(unless (fboundp 'jm_test_1) (defgeneric jm_test_1 (this p1)))
(defmethod jm_test_1 ((this GDInstruction) _layer)
  (declare (ignorable this _layer))
  (let (_path _x _y _fields _field _anyType _buttonBehavior _owners _candidate _interval _at _low _high _stack _position _owner _gesture _kind _node _args _others _p _result _stick _stickX _stickY _vertical _horizontal _pushed _distanceTargets _limit _otherLayer _videoControls _button _control _booleanPath _objectNumber _value _effect _colliders _vx _vy _angle)
  (declare (ignorable _path _x _y _fields _field _anyType _buttonBehavior _owners _candidate _interval _at _low _high _stack _position _owner _gesture _kind _node _args _others _p _result _stick _stickX _stickY _vertical _horizontal _pushed _distanceTargets _limit _otherLayer _videoControls _button _control _booleanPath _objectNumber _value _effect _colliders _vx _vy _angle))
    (block jreturn
        (if (equal "GamepadTester::GamepadTester::PlayerId" (JR.lexicalField this 'f_type))
            (progn
            (return-from jreturn (and (> (length (slot-value _layer 'f_gamepadTester)) 0) (jm_matches_2 this (slot-value (aref (slot-value _layer 'f_gamepadTester) 0) 'f_player) 1)))))
        (if (equal "ResizableCapability::ResizableBehavior::Width" (JR.lexicalField this 'f_type))
            (progn
            (return-from jreturn (jm_matches_2 this (if (eq (slot-value _layer 'f_strokeSurface) (GDStrokeSurface.jstatic_EMPTY)) (slot-value (slot-value _layer 'f_gdObject) 'f_width) (jm_width_0 (slot-value _layer 'f_strokeSurface))) 2))))
        (if (equal "ResizableCapability::ResizableBehavior::Height" (JR.lexicalField this 'f_type))
            (progn
            (return-from jreturn (jm_matches_2 this (if (eq (slot-value _layer 'f_strokeSurface) (GDStrokeSurface.jstatic_EMPTY)) (slot-value (slot-value _layer 'f_gdObject) 'f_height) (jm_height_0 (slot-value _layer 'f_strokeSurface))) 2))))
        (if (JR.startsWith (JR.lexicalField this 'f_type) "PathPainter::PathPainter::")
            (progn
            (if (not (jm_containsKey_1 (slot-value (JR.lexicalField this 'f_state) 'f_fieldPaths) _layer))
                (progn
                (return-from jreturn nil)))
            (setf _path (jm_get_1 (slot-value (JR.lexicalField this 'f_state) 'f_fieldPaths) _layer))
            (setf _x (jm_number_1 this "CursorX()"))
            (setf _y (jm_number_1 this "CursorY()"))
            (if (jm_step_4 _path (jm_frameIndex_0 (JR.lexicalField this 'f_state)) (jm_pointerDown_1 (JR.lexicalField this 'f_state) "Left") _x _y)
                (progn
                (jm_display_3 _path _layer _x _y)))
            (if (JR.endsWith (JR.lexicalField this 'f_type) "::HasIntersectionWithBall")
                (progn
                (setf _fields (ArrayList.jnew_0))
                (jm_collect_2 this (jm_p_1 this 2) _fields)
                (let* ((jitems _fields) (jcursor (unless (vectorp jitems) (jm_iterator_0 jitems))) (joffset 0))
                (block jbreak (loop while (if jcursor (jm_hasNext_0 jcursor) (< joffset (length jitems))) do (let ((_field (if jcursor (jm_next_0 jcursor) (prog1 (aref jitems joffset) (incf joffset)))))
                        (block jcontinue
                    (if (and (not (jm_isDestroyed_0 _field)) (jm_intersects_3 _path (slot-value _field 'f_field) _x _y))
                        (progn
                        (return-from jreturn t))))))))
                (return-from jreturn nil)))
            (return-from jreturn (jm_condition_1 _path (JR.lexicalField this 'f_type)))))
        (setf _anyType (slot-value _layer 'f_gdObject))
        (if (JR.startsWith (JR.lexicalField this 'f_type) "PlayingCard::PlayingCard::Check")
            (progn
            (return-from jreturn (jm_checkCard_4 this _layer (JR.lexicalField this 'f_type) (jm_p_1 this 1) (jm_p_1 this 2)))))
        (if (equal "ObjectStack::ObjectStack::CheckHeight" (JR.lexicalField this 'f_type))
            (progn
            (return-from jreturn (= (coerce (jm_size_0 (jm_stack_1 (JR.lexicalField this 'f_state) _layer)) 'double-float) (jm_n_1 this 2)))))
        (if (equal "MarchingSquares::MarchingSquaresBehavior::ContainsPoint" (JR.lexicalField this 'f_type))
            (progn
            (return-from jreturn (jm_contains_2 (slot-value _layer 'f_field) (jm_n_1 this 2) (jm_n_1 this 3)))))
        (if (equal "MarchingSquares::MarchingSquaresBehavior::CheckFieldValue" (JR.lexicalField this 'f_type))
            (progn
            (return-from jreturn (> (jm_valueAt_2 (slot-value _layer 'f_field) (jm_n_1 this 2) (jm_n_1 this 3)) (jm_n_1 this 4)))))
        (if (equal "MarchingSquares::MarchingSquaresBehavior::CheckFillOutside" (JR.lexicalField this 'f_type))
            (progn
            (return-from jreturn (eq (jm_fillOutside_0 (slot-value _layer 'f_field)) (jm_copySetting_1 this 2)))))
        (if (equal "ToggleSwitch::ToggleSwitch::IsChecked" (JR.lexicalField this 'f_type))
            (progn
            (return-from jreturn (jm_checked_0 (jm_control_0 _layer)))))
        (if (equal "SpriteToggleSwitch::SpriteToggleSwitch::HasJustBeenToggled" (JR.lexicalField this 'f_type))
            (progn
            (return-from jreturn (jm_justSwitched_2 (JR.lexicalField this 'f_state) _layer (jm_checked_1 (JR.lexicalField this 'f_state) _layer)))))
        (if (equal "PanelSpriteButton::PanelSpriteButton::IsActivated" (JR.lexicalField this 'f_type))
            (progn
            (return-from jreturn (jm_enabled_2 (JR.lexicalField this 'f_state) _layer "ButtonFSM"))))
        (if (and (or (JR.startsWith (JR.lexicalField this 'f_type) "ButtonStates::ButtonFSM::") (JR.startsWith (JR.lexicalField this 'f_type) "PanelSpriteButton::PanelSpriteButton::")) (or (or (or (or (JR.endsWith (JR.lexicalField this 'f_type) "::IsIdle") (JR.endsWith (JR.lexicalField this 'f_type) "::IsClicked")) (JR.endsWith (JR.lexicalField this 'f_type) "::IsPressed")) (JR.endsWith (JR.lexicalField this 'f_type) "::IsPressedOutside")) (JR.endsWith (JR.lexicalField this 'f_type) "::IsHovered")))
            (progn
            (setf _buttonBehavior (if (JR.startsWith (JR.lexicalField this 'f_type) "PanelSpriteButton::") "ButtonFSM" (jm_p_1 this 1)))
            (return-from jreturn (and (jm_enabled_2 (JR.lexicalField this 'f_state) _layer _buttonBehavior) (jm_buttonMatches_2 this _layer (JR.lexicalField this 'f_type))))))
        (if (equal (JR.lexicalField this 'f_type) "ObjectSpawner::ObjectSpawner::ObjectWasJustSpawned")
            (progn
            (return-from jreturn (slot-value (jm_spawner_1 (JR.lexicalField this 'f_state) _layer) 'f_spawned))))
        (if (equal "SpriteToggleSwitch::SpriteToggleSwitch::IsChecked" (JR.lexicalField this 'f_type))
            (progn
            (return-from jreturn (jm_checked_1 (JR.lexicalField this 'f_state) _layer))))
        (if (equal "SpriteToggleSwitch::SpriteToggleSwitch::HasJustBeenChecked" (JR.lexicalField this 'f_type))
            (progn
            (return-from jreturn (jm_justSwitched_2 (JR.lexicalField this 'f_state) _layer t))))
        (if (equal "SpriteToggleSwitch::SpriteToggleSwitch::HasJustBeenUnchecked" (JR.lexicalField this 'f_type))
            (progn
            (return-from jreturn (jm_justSwitched_2 (JR.lexicalField this 'f_state) _layer nil))))
        (if (equal "SpriteToggleSwitch::SpriteToggleSwitch::IsHovered" (JR.lexicalField this 'f_type))
            (progn
            (return-from jreturn (and (jm_isVisible_0 _layer) (jm_hovered_3 (JR.lexicalField this 'f_state) _layer (jm_MouseX_0 (JR.lexicalField this 'f_util)) (jm_MouseY_0 (JR.lexicalField this 'f_util)))))))
        (if (equal "DraggablePhysics::DraggablePhysics::IsBeingDragged" (JR.lexicalField this 'f_type))
            (progn
            (return-from jreturn (jm_dragging_1 (jm_physics_0 (JR.lexicalField this 'f_state)) _layer))))
        (if (or (equal "MultitouchJoystick::MultitouchJoystick::IsPressed" (JR.lexicalField this 'f_type)) (equal "MultitouchJoystick::MultitouchButton::IsPressed" (JR.lexicalField this 'f_type)))
            (progn
            (return-from jreturn (jm_pressing_1 (JR.lexicalField this 'f_state) _layer))))
        (if (equal "MultitouchJoystick::MultitouchButton::IsReleased" (JR.lexicalField this 'f_type))
            (progn
            (return-from jreturn (jm_clicked_1 (JR.lexicalField this 'f_state) _layer))))
        (if (equal "ObjectStack::ObjectStack::Height" (JR.lexicalField this 'f_type))
            (progn
            (return-from jreturn (jm_matches_2 this (jm_size_0 (jm_stack_1 (JR.lexicalField this 'f_state) _layer)) 2))))
        (if (equal "ObjectStack::ObjectStack::IsEmpty" (JR.lexicalField this 'f_type))
            (progn
            (return-from jreturn (jm_isEmpty_0 (jm_stack_1 (JR.lexicalField this 'f_state) _layer)))))
        (if (or (or (or (equal "ObjectStack::Contains" (JR.lexicalField this 'f_type)) (equal "ObjectStack::ContainsAt" (JR.lexicalField this 'f_type))) (equal "ObjectStack::HasOnTop" (JR.lexicalField this 'f_type))) (equal "ObjectStack::ContainsBetween" (JR.lexicalField this 'f_type)))
            (progn
            (setf _owners (ArrayList.jnew_0))
            (jm_collect_2 this (jm_p_1 this 1) _owners)
            (let* ((jitems (JR.lexicalField this 'f_context)) (jcursor (unless (vectorp jitems) (jm_iterator_0 jitems))) (joffset 0))
            (block jbreak (loop while (if jcursor (jm_hasNext_0 jcursor) (< joffset (length jitems))) do (let ((_candidate (if jcursor (jm_next_0 jcursor) (prog1 (aref jitems joffset) (incf joffset)))))
                    (block jcontinue
                (if (and (not (null _candidate)) (jm_contains_1 _owners _candidate))
                    (progn
                    (jm_clear_0 _owners)
                    (jm_add_1 _owners _candidate)
                    (return-from jbreak))))))))
            (setf _interval (equal (JR.lexicalField this 'f_type) "ObjectStack::ContainsBetween"))
            (setf _at (equal (JR.lexicalField this 'f_type) "ObjectStack::ContainsAt"))
            (setf _low (if (or _interval _at) (JR.i32 (jm_n_1 this 4)) 0))
            (setf _high (if _interval (JR.i32 (jm_n_1 this 5)) (if _at _low (Integer.jstatic_MAX_VALUE))))
            (let* ((jitems _owners) (jcursor (unless (vectorp jitems) (jm_iterator_0 jitems))) (joffset 0))
            (block jbreak (loop while (if jcursor (jm_hasNext_0 jcursor) (< joffset (length jitems))) do (let ((_owner (if jcursor (jm_next_0 jcursor) (prog1 (aref jitems joffset) (incf joffset)))))
                    (block jcontinue
                (setf _stack (jm_stack_1 (JR.lexicalField this 'f_state) _owner))
                (setf _position (jm_indexOf_1 _stack _layer))
                (if (< _position 0)
                    (progn
                    (return-from jcontinue)))
                (if (equal (JR.lexicalField this 'f_type) "ObjectStack::HasOnTop")
                    (progn
                    (if (= _position (JR.i32 (- (jm_size_0 _stack) 1)))
                        (progn
                        (return-from jreturn t))))
                    (if (and (>= _position _low) (<= _position _high))
                    (progn
                    (return-from jreturn t)))))))))
            (return-from jreturn nil)))
        (if (equal "ThreeDFlip::ThreeDFlip::IsFlipped" (JR.lexicalField this 'f_type))
            (progn
            (return-from jreturn (jm_flipped_1 (JR.lexicalField this 'f_state) _layer))))
        (if (equal "AdvancedJump::AdvancedJump::CanCoyoteJump" (JR.lexicalField this 'f_type))
            (progn
            (return-from jreturn (jm_canCoyoteJump_1 (slot-value (JR.lexicalField this 'f_state) 'f_platforms) _layer))))
        (if (equal "AbilityBar::AbilityBar::WasTriggered" (JR.lexicalField this 'f_type))
            (progn
            (return-from jreturn (jm_triggered_1 (slot-value _layer 'f_abilities) (jm_s_1 this 1)))))
        (if (equal "ScoreCounter::ScoreCounter::Score" (JR.lexicalField this 'f_type))
            (progn
            (return-from jreturn (jm_matches_2 this (jm_score_0 _layer) 1))))
        (if (equal (JR.lexicalField this 'f_type) "Swipe::Swipe::IsDone")
            (progn
            (setf _gesture (slot-value (JR.lexicalField this 'f_state) 'f_objectSwipe))
            (setf (slot-value _gesture 'f_enabled) t)
            (return-from jreturn (and (and (= (slot-value _gesture 'f_endFrame) (jm_frameIndex_0 (JR.lexicalField this 'f_state))) (<= (JR.i32 (- (slot-value _gesture 'f_end) (slot-value _gesture 'f_start))) (* (JR.lexicalField this 'f_swipeSeconds) 1000.0d0))) (>= (jm_measure_1 _gesture "Length") (JR.lexicalField this 'f_swipeDistance))))))
        (if (and (equal "DraggableSliderControl::DraggableSliderControl::IsBeingDragged" (JR.lexicalField this 'f_type)) (jm_hasViewControl_1 (JR.lexicalField this 'f_state) _layer))
            (progn
            (return-from jreturn (jm_draggingControl_1 (JR.lexicalField this 'f_state) _layer))))
        (if (JR.startsWith (JR.lexicalField this 'f_type) "RectangleMovement::RectangleMovement::Is")
            (progn
            (return-from jreturn (jm_matches_1 (slot-value _layer 'f_rectanglePath) (JR.substring (JR.lexicalField this 'f_type) (JR.i32 (+ (JR.lastIndexOf (JR.lexicalField this 'f_type) (char-code #\:)) 1)))))))
        (if (and (JR.startsWith (JR.lexicalField this 'f_type) "Flash::Flash") (JR.endsWith (JR.lexicalField this 'f_type) "::IsFlashing"))
            (progn
            (setf _kind (JR.substring (JR.lexicalField this 'f_type) 7 (JR.lastIndexOf (JR.lexicalField this 'f_type) "::")))
            (return-from jreturn (jm_running_0 (jm_flash_4 (JR.lexicalField this 'f_state) _layer (jm_p_1 this 1) _kind 0.1d0)))))
        (if (equal (JR.lexicalField this 'f_type) "CurvedMovement::SpeedPathMovement::Speed")
            (progn
            (return-from jreturn (jm_matches_2 this (jm_speed_1 (slot-value (JR.lexicalField this 'f_state) 'f_curves) _layer) 2))))
        (if (equal (JR.lexicalField this 'f_type) "Player::PlayerBehavior::CanPutBomb")
            (progn
            (return-from jreturn (jm_canPutBomb_1 this _layer))))
        (if (jm_containsKey_1 (JR.lexicalField this 'f_behaviorExpressions) (JR.lexicalField this 'f_type))
            (progn
            (setf _node (jm_get_1 (JR.lexicalField this 'f_behaviorExpressions) (JR.lexicalField this 'f_type)))
            (setf _args (JR.newArray nil (JR.i32 (+ (length (JR.lexicalField this 'f_parameters)) 1))))
            (setf (aref _args 1) _layer)
            (setf (aref _args 2) (jm_p_1 this 1))
            (setf _others (ArrayList.jnew_0))
            (progn
                (setf _p 2)
                (block jbreak (loop while (< _p (length (JR.lexicalField this 'f_parameters))) do
                    (block jcontinue
                (jm_collect_2 this (jm_p_1 this _p) _others)
                (setf (aref _args (JR.i32 (+ _p 1))) (if (jm_isEmpty_0 _others) (jm_s_1 this _p) (jm_get_1 _others 0))))
                    (setf _p (JR.i32 (+ _p 1))))))
            (jm_processExtensionParams_4 _node _args (JR.tagArray "I" (JR.newArray 0 (length _args))) (JR.tagArray "J" (JR.newArray 0 (length _args))) (JR.tagArray "F" (JR.newArray 0.0f0 (length _args))))
            (setf _result (jm_getReturnValue_0 _node))
            (if (and (stringp _result) (>= (length (JR.lexicalField this 'f_parameters)) 4))
                (progn
                (return-from jreturn (GDInstructionOperands.jm_compare_3 (JR.compareTo _result (jm_s_1 this 3)) (jm_p_1 this 2) 0))))
            (if (and (and (numberp _result) (>= (length (JR.lexicalField this 'f_parameters)) 4)) (or (or (or (equal "=" (jm_p_1 this 2)) (equal "!=" (jm_p_1 this 2))) (JR.startsWith (jm_p_1 this 2) "<")) (JR.startsWith (jm_p_1 this 2) ">")))
                (progn
                (return-from jreturn (jm_matches_2 this (jm_doubleValue_0 _result) 2))))
            (return-from jreturn (jm_equals_1 t _result))))
        (let ((jswitch (JR.lexicalField this 'f_type)))
            (cond
                ((or (equal jswitch "Tween::Exists") (equal jswitch "Tween::HasFinished"))
                (return-from jreturn (jm_finished_2 (slot-value (JR.lexicalField this 'f_state) 'f_tweens) _layer (jm_s_1 this 2))))
                ((or (equal jswitch "Tween::IsPlaying"))
                (return-from jreturn (jm_playing_2 (slot-value (JR.lexicalField this 'f_state) 'f_tweens) _layer (jm_s_1 this 2))))
                ((or (equal jswitch "CompareObjectTimer"))
                (return-from jreturn (jm_matches_2 this (jm_objectSeconds_2 (JR.lexicalField this 'f_state) _layer (jm_s_1 this 1)) 2)))
                ((or (equal jswitch "AnimatableCapability::AnimatableBehavior::Index"))
                (return-from jreturn (jm_matches_2 this (slot-value _anyType 'f_animation) 2)))
                ((or (equal jswitch "OpacityCapability::OpacityBehavior::Value"))
                (return-from jreturn (jm_matches_2 this (slot-value _anyType 'f_opacity) 2)))
                ((or (equal jswitch "SpriteMultitouchJoystick::SpriteMultitouchJoystick::IsDirectionPushed4Way") (equal jswitch "SpriteMultitouchJoystick::SpriteMultitouchJoystick::IsDirectionPushed8Way"))
                (if (or (not (typep _anyType 'SoftJoystickInterface)) (not (jm_pointerDown_0 (JR.lexicalField this 'f_state))))
                    (progn
                    (return-from jreturn nil)))
                (setf _stick _anyType)
                (if (not (jm_hasPointer_1 (JR.lexicalField this 'f_state) (jm_getId_0 _stick)))
                    (progn
                    (return-from jreturn nil)))
                (setf _stickX (coerce (jm_StickForceX_0 _stick) 'double-float))
                (setf _stickY (coerce (jm_StickForceY_0 _stick) 'double-float))
                (if (< (max (abs _stickX) (abs _stickY)) 0.1d0)
                    (progn
                    (return-from jreturn nil)))
                (if (JR.endsWith (JR.lexicalField this 'f_type) "8Way")
                    (progn
                    (setf _vertical (if (> (abs _stickY) (* 0.4142d0 (abs _stickX))) (if (< _stickY 0.0d0) "Down" "Up") ""))
                    (setf _horizontal (if (> (abs _stickX) (* 0.4142d0 (abs _stickY))) (if (< _stickX 0.0d0) "Left" "Right") ""))
                    (return-from jreturn (jm_equalsIgnoreCase_1 (JR.concat _vertical _horizontal) (jm_s_1 this 1)))))
                (setf _pushed (if (> (abs _stickX) (abs _stickY)) (if (< _stickX 0.0d0) "Left" "Right") (if (< _stickY 0.0d0) "Down" "Up")))
                (return-from jreturn (JR.equalsIgnoreCase _pushed (jm_s_1 this 1))))
                ((or (equal jswitch "TopDownMovementBehavior::TopDownMovementBehavior::IsMovementAngleAround"))
                (return-from jreturn (jm_movingAround_3 (slot-value (JR.lexicalField this 'f_state) 'f_topDown) _layer (jm_n_1 this 2) (jm_n_1 this 3))))
                ((or (equal jswitch "TopDownMovementBehavior::IsMoving"))
                (return-from jreturn (or (or (jm_moving_1 (slot-value (JR.lexicalField this 'f_state) 'f_topDown) _layer) (not (eq (jm_getUnscaled_0 (jm_getVelocityXBasicDecimalP_0 (jm_getVelocityProperties_0 _layer))) 0))) (not (eq (jm_getUnscaled_0 (jm_getVelocityYBasicDecimalP_0 (jm_getVelocityProperties_0 _layer))) 0)))))
                ((or (equal jswitch "Distance"))
                (setf _distanceTargets (ArrayList.jnew_0))
                (jm_collect_2 this (jm_p_1 this 1) _distanceTargets)
                (setf _limit (jm_n_1 this 2))
                (let* ((jitems _distanceTargets) (jcursor (unless (vectorp jitems) (jm_iterator_0 jitems))) (joffset 0))
                (block jbreak (loop while (if jcursor (jm_hasNext_0 jcursor) (< joffset (length jitems))) do (let ((_otherLayer (if jcursor (jm_next_0 jcursor) (prog1 (aref jitems joffset) (incf joffset)))))
                        (block jcontinue
                    (if (and (and (not (eq _layer _otherLayer)) (not (jm_isDestroyed_0 _otherLayer))) (< (JR.hypot (JR.i32 (- (jm_CenterX_0 (slot-value _otherLayer 'f_gdObject)) (jm_CenterX_0 _anyType))) (JR.i32 (- (jm_CenterY_0 (slot-value _otherLayer 'f_gdObject)) (jm_CenterY_0 _anyType)))) _limit))
                        (progn
                        (return-from jreturn t))))))))
                (return-from jreturn nil))
                ((or (equal jswitch "ZOrder") (equal jswitch "Plan"))
                (return-from jreturn (jm_matches_2 this (JR.i32 (- (slot-value _anyType 'f_zOrder) (slot-value _anyType 'f_placementDepthBase))) 1)))
                ((or (equal jswitch "TileMap::TilemapJsonFile"))
                (return-from jreturn (jm_equals_1 (slot-value (slot-value _layer 'f_tiledScene) 'f_file) (jm_p_1 this 1))))
                ((or (equal jswitch "TileMap::DisplayMode"))
                (return-from jreturn (jm_equals_1 (slot-value (slot-value _layer 'f_tiledScene) 'f_mode) (jm_s_1 this 1))))
                ((or (equal jswitch "TileMap::LayerIndex"))
                (return-from jreturn (jm_matches_2 this (slot-value (slot-value _layer 'f_tiledScene) 'f_index) 1)))
                ((or (equal jswitch "Sprite"))
                (return-from jreturn (jm_matches_2 this (jm_getFrame_0 (jm_getIndexedAnimationInterface_0 _layer)) 1)))
                ((or (equal jswitch "PathfindingBehavior::PathfindingBehavior::MovementAngleIsAround"))
                (return-from jreturn (jm_movingAround_3 (slot-value (JR.lexicalField this 'f_state) 'f_paths) _layer (jm_n_1 this 2) (jm_n_1 this 3))))
                ((or (equal jswitch "PathfindingBehavior::Speed"))
                (return-from jreturn (jm_matches_2 this (jm_speed_1 (slot-value (JR.lexicalField this 'f_state) 'f_paths) _layer) 2)))
                ((or (equal jswitch "BehaviorActivated"))
                (return-from jreturn (jm_enabled_2 (JR.lexicalField this 'f_state) _layer (jm_p_1 this 1))))
                ((or (equal jswitch "CharacterMovement::IsMoving"))
                (return-from jreturn (or (jm_moving_1 (slot-value (JR.lexicalField this 'f_state) 'f_topDown) _layer) (and (jm_enabled_2 (JR.lexicalField this 'f_state) _layer (jm_p_1 this 2)) (> (jm_distanceSquared_1 (slot-value (JR.lexicalField this 'f_state) 'f_navigation) _layer) 9)))))
                ((or (equal jswitch "NavMeshPathfinding::DestinationReached"))
                (return-from jreturn (jm_reached_1 (slot-value (JR.lexicalField this 'f_state) 'f_navigation) _layer)))
                ((or (equal jswitch "NavMeshPathfinding::PathFound"))
                (return-from jreturn (jm_found_1 (slot-value (JR.lexicalField this 'f_state) 'f_navigation) _layer)))
                ((or (equal jswitch "Physics2::IsSleeping"))
                (return-from jreturn (jm_sleeping_1 (jm_physics_0 (JR.lexicalField this 'f_state)) _layer)))
                ((or (equal jswitch "Physics2::JointFirstObject"))
                (return-from jreturn (jm_firstJointBody_2 (jm_physics_0 (JR.lexicalField this 'f_state)) _layer (JR.i32 (jm_n_1 this 2)))))
                ((or (equal jswitch "PathfindingBehavior::PathFound"))
                (return-from jreturn (jm_found_1 (slot-value (JR.lexicalField this 'f_state) 'f_paths) _layer)))
                ((or (equal jswitch "ScalableCapability::ScalableBehavior::X"))
                (return-from jreturn (jm_matches_2 this (slot-value _anyType 'f_scaleX) 2)))
                ((or (equal jswitch "ScalableCapability::ScalableBehavior::Y"))
                (return-from jreturn (jm_matches_2 this (slot-value _anyType 'f_scaleY) 2)))
                ((or (equal jswitch "ResizableCapability::ResizableBehavior::Width"))
                (return-from jreturn (jm_matches_2 this (slot-value _anyType 'f_width) 2)))
                ((or (equal jswitch "ResizableCapability::ResizableBehavior::Height"))
                (return-from jreturn (jm_matches_2 this (slot-value _anyType 'f_height) 2)))
                ((or (equal jswitch "ScaleWidth"))
                (return-from jreturn (jm_matches_2 this (slot-value _anyType 'f_scaleX) 1)))
                ((or (equal jswitch "BBText::IsWrappingWidth"))
                (return-from jreturn (jm_matches_2 this (slot-value (jm_textStyle_0 _layer) 'f_wrap) 1)))
                ((or (equal jswitch "Video::ToggleRequested"))
                (progn
                    (if (not (jm_overPointer_3 (JR.lexicalField this 'f_state) _layer (jm_MouseX_0 (JR.lexicalField this 'f_util)) (jm_MouseY_0 (JR.lexicalField this 'f_util))))
                        (progn
                        (return-from jreturn (jm_toggleRequested_1 (slot-value _anyType 'f_video) nil))))
                    (if (jm_held_1 (JR.lexicalField this 'f_state) "Space")
                        (progn
                        (return-from jreturn (jm_toggleRequested_1 (slot-value _anyType 'f_video) t))))
                    (if (not (jm_pointerReleased_1 (JR.lexicalField this 'f_state) "Left"))
                        (progn
                        (return-from jreturn (jm_toggleRequested_1 (slot-value _anyType 'f_video) nil))))
                    (setf _videoControls (ArrayList.jnew_0))
                    (jm_collect_2 this (jm_p_1 this 1) _videoControls)
                    (let* ((jitems _videoControls) (jcursor (unless (vectorp jitems) (jm_iterator_0 jitems))) (joffset 0))
                    (block jbreak (loop while (if jcursor (jm_hasNext_0 jcursor) (< joffset (length jitems))) do (let ((_button (if jcursor (jm_next_0 jcursor) (prog1 (aref jitems joffset) (incf joffset)))))
                            (block jcontinue
                        (if (jm_clicked_1 (JR.lexicalField this 'f_state) _button)
                            (progn
                            (return-from jreturn (jm_toggleRequested_1 (slot-value _anyType 'f_video) t)))))))))
                    (jm_collect_2 this (jm_p_1 this 2) _videoControls)
                    (let* ((jitems _videoControls) (jcursor (unless (vectorp jitems) (jm_iterator_0 jitems))) (joffset 0))
                    (block jbreak (loop while (if jcursor (jm_hasNext_0 jcursor) (< joffset (length jitems))) do (let ((_control (if jcursor (jm_next_0 jcursor) (prog1 (aref jitems joffset) (incf joffset)))))
                            (block jcontinue
                        (if (jm_clicked_1 (JR.lexicalField this 'f_state) _control)
                            (progn
                            (return-from jreturn (jm_toggleRequested_1 (slot-value _anyType 'f_video) nil)))))))))
                    (return-from jreturn (jm_toggleRequested_1 (slot-value _anyType 'f_video) (jm_clicked_1 (JR.lexicalField this 'f_state) _layer)))))
                ((or (equal jswitch "Video::WasPlaying"))
                (return-from jreturn (jm_wasPlaying_0 (slot-value _anyType 'f_video))))
                ((or (equal jswitch "Video::WasPaused"))
                (return-from jreturn (not (jm_wasPlaying_0 (slot-value _anyType 'f_video)))))
                ((or (equal jswitch "Video::Play"))
                (return-from jreturn (jm_playing_0 (slot-value _anyType 'f_video))))
                ((or (equal jswitch "Video::Pause"))
                (return-from jreturn (not (jm_playing_0 (slot-value _anyType 'f_video)))))
                ((or (equal jswitch "Video::Mute"))
                (return-from jreturn (jm_muted_0 (slot-value _anyType 'f_video))))
                ((or (equal jswitch "Video::Loop"))
                (return-from jreturn (jm_looping_0 (slot-value _anyType 'f_video))))
                ((or (equal jswitch "Video::Volume"))
                (return-from jreturn (jm_matches_2 this (jm_volume_0 (slot-value _anyType 'f_video)) 1)))
                ((or (equal jswitch "Video::CurrentTime"))
                (return-from jreturn (jm_matches_2 this (jm_time_0 (slot-value _anyType 'f_video)) 1)))
                ((or (equal jswitch "Opacity") (equal jswitch "CompareOpacity") (equal jswitch "TextObject::Opacity"))
                (return-from jreturn (jm_matches_2 this (slot-value _anyType 'f_opacity) 1)))
                ((or (equal jswitch "PosX"))
                (return-from jreturn (jm_matches_2 this (jm_X_0 _anyType) 1)))
                ((or (equal jswitch "PosY"))
                (return-from jreturn (jm_matches_2 this (jm_Y_0 _anyType) 1)))
                ((or (equal jswitch "ObjectVariableChildCount"))
                (return-from jreturn (jm_matches_2 this (jm_count_2 (JR.lexicalField this 'f_variables) _anyType (jm_structurePath_1 this (jm_p_1 this 1))) 2)))
                ((or (equal jswitch "BooleanObjectVariable"))
                (setf _booleanPath (if (JR.contains (jm_p_1 this 1) "[") (jm_structurePath_1 this (jm_p_1 this 1)) (jm_p_1 this 1)))
                (return-from jreturn (eq (and (jm_has_2 (JR.lexicalField this 'f_variables) _anyType _booleanPath) (jm_equals_1 t (jm_get_2 (JR.lexicalField this 'f_variables) _anyType _booleanPath))) (Boolean.jm_parseBoolean_1 (jm_p_1 this 2)))))
                ((or (equal jswitch "ObjectVariableAsBoolean"))
                (return-from jreturn (eq (jm_equals_1 t (jm_get_2 (JR.lexicalField this 'f_variables) _anyType (jm_p_1 this 1))) (Boolean.jm_parseBoolean_1 (jm_p_1 this 2)))))
                ((or (equal jswitch "TextInput::TextInputObject::IsInputSubmitted"))
                (return-from jreturn (jm_isSubmitted_1 this _layer)))
                ((or (equal jswitch "TextInput::TextInputObject::Focused"))
                (return-from jreturn (jm_hasFocus_0 (jm_getAnimationBehavior_0 (jm_getDimensionalBehavior_0 _layer)))))
                ((or (equal jswitch "CompareObjectText") (equal jswitch "TextInput::TextInputObject::Text"))
                (return-from jreturn (GDInstructionOperands.jm_compare_3 (jm_compareTo_1 (jm_Text_0 _layer) (jm_s_1 this 2)) (jm_p_1 this 1) 0)))
                ((or (equal jswitch "TextContainerCapability::TextContainerBehavior::Value"))
                (return-from jreturn (GDInstructionOperands.jm_compare_3 (jm_compareTo_1 (jm_Text_0 _layer) (jm_s_1 this 3)) (jm_p_1 this 2) 0)))
                ((or (equal jswitch "VarObjet"))
                (if (or (JR.contains (jm_p_1 this 3) ".Variable(") (stringp (jm_get_2 (JR.lexicalField this 'f_variables) _anyType (jm_p_1 this 1))))
                    (progn
                    (return-from jreturn (jm_matches_2 this (jm_numericVariable_2 this _anyType (jm_p_1 this 1)) 2)))))
                ((or (equal jswitch "NumberObjectVariable"))
                (setf _objectNumber (jm_get_2 (JR.lexicalField this 'f_variables) _anyType (jm_p_1 this 1)))
                (return-from jreturn (jm_matches_2 this (if (numberp _objectNumber) (jm_doubleValue_0 _objectNumber) 0) 2)))
                ((or (equal jswitch "StringObjectVariable"))
                (setf _value (if (jm_has_2 (JR.lexicalField this 'f_variables) _anyType (jm_p_1 this 1)) (JR.toString (jm_get_2 (JR.lexicalField this 'f_variables) _anyType (jm_p_1 this 1))) ""))
                (return-from jreturn (GDInstructionOperands.jm_compare_3 (JR.compareTo _value (jm_s_1 this 3)) (jm_p_1 this 2) 0)))
                ((or (equal jswitch "IsEffectEnabled"))
                (setf _effect (jm_s_1 this 1))
                (return-from jreturn (and (jm_hasEffect_1 _anyType _effect) (not (equal "false" (jm_get_1 (jm_effects_1 (JR.lexicalField this 'f_state) _layer) _effect))))))
                ((or (equal jswitch "Checkbox::Checkbox::IsChecked"))
                (return-from jreturn (jm_checked_0 (jm_control_0 _layer))))
                ((or (equal jswitch "PanelSpriteSlider::PanelSpriteSlider::IsBeingDragged"))
                (return-from jreturn (and (jm_enabled_2 (JR.lexicalField this 'f_state) _layer "PanelSpriteSlider") (jm_pressing_1 (JR.lexicalField this 'f_state) _layer))))
                ((or (equal jswitch "LevelSelector::LevelSelector::IsAnyLevelChosen"))
                (return-from jreturn (> (slot-value (slot-value _layer 'f_selector) 'f_chosen) 0)))
                ((or (equal jswitch "TopDownMovementBehavior::XVelocity"))
                (return-from jreturn (jm_matches_2 this (jm_velocity_2 (slot-value (JR.lexicalField this 'f_state) 'f_topDown) _layer t) 2)))
                ((or (equal jswitch "TopDownMovementBehavior::YVelocity"))
                (return-from jreturn (jm_matches_2 this (jm_velocity_2 (slot-value (JR.lexicalField this 'f_state) 'f_topDown) _layer nil) 2)))
                ((or (equal jswitch "Visible"))
                (return-from jreturn (jm_isVisible_0 _layer)))
                ((or (equal jswitch "Invisible"))
                (return-from jreturn (not (jm_isVisible_0 _layer))))
                ((or (equal jswitch "Arret"))
                (return-from jreturn (and (and (eq (jm_getUnscaled_0 (jm_getVelocityXBasicDecimalP_0 (jm_getVelocityProperties_0 _layer))) 0) (eq (jm_getUnscaled_0 (jm_getVelocityYBasicDecimalP_0 (jm_getVelocityProperties_0 _layer))) 0)) (eq (jm_getUnscaled_0 (jm_getVelocityZBasicDecimalP_0 (jm_getVelocityProperties_0 _layer))) 0))))
                ((or (equal jswitch "Animation"))
                (return-from jreturn (jm_matches_2 this (slot-value _anyType 'f_animation) 1)))
                ((or (equal jswitch "PlatformBehavior::CanJump"))
                (return-from jreturn (jm_canJump_1 (slot-value (JR.lexicalField this 'f_state) 'f_platforms) _layer)))
                ((or (equal jswitch "PlatformBehavior::IsJumping"))
                (return-from jreturn (jm_jumping_1 (slot-value (JR.lexicalField this 'f_state) 'f_platforms) _layer)))
                ((or (equal jswitch "Turret::Turret::IsMoving"))
                (return-from jreturn (jm_moving_0 (jm_turret_1 (slot-value _layer 'f_gdObject) (jm_p_1 this 1)))))
                ((or (equal jswitch "PlatformBehavior::IsMoving"))
                (return-from jreturn (jm_moving_1 (slot-value (JR.lexicalField this 'f_state) 'f_platforms) _layer)))
                ((or (equal jswitch "PlatformBehavior::PlatformerObjectBehavior::IsMovingEvenALittle"))
                (return-from jreturn (jm_movingEvenALittle_1 (slot-value (JR.lexicalField this 'f_state) 'f_platforms) _layer)))
                ((or (equal jswitch "PlatformBehavior::IsFalling"))
                (return-from jreturn (jm_falling_1 (slot-value (JR.lexicalField this 'f_state) 'f_platforms) _layer)))
                ((or (equal jswitch "PlatformBehavior::IsOnLadder"))
                (return-from jreturn (jm_onLadder_1 (slot-value (JR.lexicalField this 'f_state) 'f_platforms) _layer)))
                ((or (equal jswitch "PlatformBehavior::IsOnFloor"))
                (return-from jreturn (jm_grounded_1 (slot-value (JR.lexicalField this 'f_state) 'f_platforms) _layer)))
                ((or (equal jswitch "PanelSpriteButton::PanelSpriteButton::IsClicked") (equal jswitch "ButtonStates::ButtonFSM::IsClicked"))
                (return-from jreturn (jm_clicked_1 (JR.lexicalField this 'f_state) _layer)))
                ((or (equal jswitch "ObjectTimerPaused"))
                (return-from jreturn (jm_objectTimerPaused_2 (JR.lexicalField this 'f_state) _layer (jm_s_1 this 1))))
                ((or (equal jswitch "ObjectTimer"))
                (return-from jreturn (jm_objectTimerReached_3 (JR.lexicalField this 'f_state) _layer (jm_s_1 this 1) (jm_n_1 this 2))))
                ((or (equal jswitch "ButtonStates::ButtonFSM::IsHovered"))
                (return-from jreturn (jm_hovered_3 (JR.lexicalField this 'f_state) _layer (jm_MouseX_0 (JR.lexicalField this 'f_util)) (jm_MouseY_0 (JR.lexicalField this 'f_util)))))
                ((or (equal jswitch "PanelSpriteButton::PanelSpriteButton::IsPressed") (equal jswitch "ButtonStates::ButtonFSM::IsPressed"))
                (return-from jreturn (jm_pressing_1 (JR.lexicalField this 'f_state) _layer)))
                ((or (equal jswitch "FlippableCapability::FlippableBehavior::FlippedX"))
                (return-from jreturn (< (slot-value _anyType 'f_scaleX) 0.0f0)))
                ((or (equal jswitch "FlippableCapability::FlippableBehavior::FlippedY"))
                (return-from jreturn (< (slot-value _anyType 'f_scaleY) 0.0f0)))
                ((or (equal jswitch "HasNoForces"))
                (return-from jreturn (and (and (= (jm_speed_1 (slot-value (JR.lexicalField this 'f_state) 'f_eventForces) _layer) 0.0d0) (= (jm_isMovingX_0 _layer) 0)) (= (jm_isMovingY_0 _layer) 0))))
                ((or (equal jswitch "DraggableBehavior::Dragged"))
                (return-from jreturn (jm_dragging_2 (JR.lexicalField this 'f_state) _layer (jm_p_1 this 1))))
                ((or (equal jswitch "CancellableDraggable::CancellableDraggable::DraggingIsCancelled"))
                (return-from jreturn (jm_dragCancelled_1 (JR.lexicalField this 'f_state) _layer)))
                ((or (equal jswitch "DraggableBehavior::Dropped"))
                (return-from jreturn (jm_dropped_1 (JR.lexicalField this 'f_state) _layer)))
                ((or (equal jswitch "Physics2::IsStatic"))
                (return-from jreturn (jm_stationary_1 (jm_physics_0 (JR.lexicalField this 'f_state)) _layer)))
                ((or (equal jswitch "Physics2::LinearVelocityLength"))
                (return-from jreturn (jm_matches_2 this (JR.hypot (jm_velocity_2 (jm_physics_0 (JR.lexicalField this 'f_state)) _layer t) (jm_velocity_2 (jm_physics_0 (JR.lexicalField this 'f_state)) _layer nil)) 2)))
                ((or (equal jswitch "Physics2::CollisionStarted") (equal jswitch "Physics2::Collision"))
                (setf _colliders (ArrayList.jnew_0))
                (jm_collect_2 this (jm_p_1 this 2) _colliders)
                (return-from jreturn (jm_touching_3 (jm_physics_0 (JR.lexicalField this 'f_state)) _layer _colliders (equal "Physics2::CollisionStarted" (JR.lexicalField this 'f_type)))))
                ((or (equal jswitch "CollisionPoint"))
                (return-from jreturn (jm_contains_3 (slot-value (JR.lexicalField this 'f_state) 'f_platforms) _layer (JR.i32 (JR.round (+ (jm_n_1 this 1) (* (JR.lexicalField this 'f_originX) (abs (slot-value _anyType 'f_scaleX)))))) (JR.i32 (JR.round (+ (jm_n_1 this 2) (* (JR.lexicalField this 'f_originY) (abs (slot-value _anyType 'f_scaleY)))))))))
                ((or (equal jswitch "SpineObject::SpineObject::Animation"))
                (return-from jreturn (GDInstructionOperands.jm_compare_3 (slot-value _anyType 'f_animationMixingDuration) (jm_p_1 this 1) (coerce (jm_n_1 this 2) 'single-float))))
                ((or (equal jswitch "AnimatableCapability::AnimatableBehavior::Name"))
                (return-from jreturn (GDInstructionOperands.jm_compare_3 (jm_compareTo_1 (jm_getAnimationFromIndex_1 _anyType (slot-value _anyType 'f_animation)) (jm_s_1 this 3)) (jm_p_1 this 2) 0)))
                ((or (equal jswitch "AnimationName"))
                (return-from jreturn (equal (jm_s_1 this 1) (jm_getAnimationFromIndex_1 _anyType (slot-value _anyType 'f_animation)))))
                ((or (equal jswitch "SourisSurObjet") (equal jswitch "IsCursorOnObject"))
                (return-from jreturn (jm_hovered_3 (JR.lexicalField this 'f_state) _layer (jm_MouseX_0 (JR.lexicalField this 'f_util)) (jm_MouseY_0 (JR.lexicalField this 'f_util)))))
                ((or (equal jswitch "AnimatableCapability::AnimatableBehavior::HasAnimationEnded"))
                (return-from jreturn (or (jm_singleFrameEnded_0 _layer) (jm_hasAnimationEnded_0 _layer))))
                ((or (equal jswitch "AnimationEnded") (equal jswitch "AnimationEnded2"))
                (return-from jreturn (jm_hasAnimationEnded_0 _layer)))
                ((or (equal jswitch "AngleOfDisplacement") (equal jswitch "IsTotalForceAngleAround"))
                (setf _vx (jm_getUnscaled_0 (jm_getVelocityXBasicDecimalP_0 (jm_getVelocityProperties_0 _layer))))
                (setf _vy (jm_getUnscaled_0 (jm_getVelocityYBasicDecimalP_0 (jm_getVelocityProperties_0 _layer))))
                (setf _angle (if (> (jm_speed_1 (slot-value (JR.lexicalField this 'f_state) 'f_eventForces) _layer) 0.0d0) (jm_angle_1 (slot-value (JR.lexicalField this 'f_state) 'f_eventForces) _layer) (JR.toDegrees (atan _vy _vx))))
                (if (equal "AngleOfDisplacement" (JR.lexicalField this 'f_type))
                    (progn
                    (return-from jreturn (< (abs (- (jm_n_1 this 1) (if (< _angle 0.0d0) (+ _angle 360.0d0) _angle))) (/ (jm_n_1 this 2) 2.0d0)))))
                (return-from jreturn (GDInstruction.jm_around_3 _angle (jm_n_1 this 1) (jm_n_1 this 2))))
                (t
                (return-from jreturn (jm_matches_2 this (GDInstructionOperands.jm_property_2 _anyType (JR.lexicalField this 'f_type)) 1))))))))

    
(defun GDInstruction.jm_around_3 (_angle _target _tolerance)
  (declare (ignorable _angle _target _tolerance))
  (let ()
    (block jreturn
        (return-from jreturn (<= (abs (JR.IEEEremainder (- _angle _target) 360)) _tolerance)))))

    
(unless (fboundp 'jm_centerPosition_3) (defgeneric jm_centerPosition_3 (this p1 p2 p3)))
(defmethod jm_centerPosition_3 ((this GDInstruction) _position _size _op)
  (declare (ignorable this _position _size _op))
  (let (_center _value)
  (declare (ignorable _center _value))
    (block jreturn
        (setf _center (+ (coerce _position 'double-float) (* (coerce _size 'double-float) 0.5d0)))
        (setf _value (jm_n_1 this (JR.i32 (+ _op 1))))
        (let ((jswitch (jm_p_1 this _op)))
            (cond
                ((or (equal jswitch "+"))
                (return-from jreturn (JR.i32 (+ _position (JR.i32 _value)))))
                ((or (equal jswitch "-"))
                (return-from jreturn (JR.i32 (- _position (JR.i32 _value)))))
                ((or (equal jswitch "*"))
                (return-from jreturn (JR.i32 (- (* _center _value) (* (coerce _size 'double-float) 0.5d0)))))
                ((or (equal jswitch "/"))
                (return-from jreturn (if (= _value 0.0d0) _position (JR.i32 (- (/ _center _value) (* (coerce _size 'double-float) 0.5d0))))))
                (t
                (return-from jreturn (JR.i32 (- _value (* (coerce _size 'double-float) 0.5d0))))))))))

    
(unless (fboundp 'jm_reflect_1) (defgeneric jm_reflect_1 (this p1)))
(defmethod jm_reflect_1 ((this GDInstruction) _factory)
  (declare (ignorable this _factory))
  (let (_surface _source _copies _target _x _y _mirror)
  (declare (ignorable _surface _source _copies _target _x _y _mirror))
    (block jreturn
        (jm_collect_2 this (jm_p_1 this 5) (JR.lexicalField this 'f_selection))
        (if (jm_isEmpty_0 (JR.lexicalField this 'f_selection))
            (progn
            (return-from jreturn nil)))
        (setf _surface (jm_getYP_0 (jm_get_1 (JR.lexicalField this 'f_selection) 0)))
        (jm_collect_2 this (jm_p_1 this 2) (JR.lexicalField this 'f_selection))
        (progn
            (setf (JR.lexicalField this 'f_selected) 0)
            (block jbreak (loop while (< (JR.lexicalField this 'f_selected) (jm_size_0 (JR.lexicalField this 'f_selection))) do
                (block jcontinue
            (setf _source (jm_get_1 (JR.lexicalField this 'f_selection) (JR.lexicalField this 'f_selected)))
            (if (jm_isDestroyed_0 _source)
                (progn
                (return-from jcontinue)))
            (if (not (jm_containsKey_1 (slot-value (JR.lexicalField this 'f_state) 'f_reflections) _source))
                (progn
                (jm_put_2 (slot-value (JR.lexicalField this 'f_state) 'f_reflections) _source (HashMap.jnew_0))))
            (setf _copies (jm_get_1 (slot-value (JR.lexicalField this 'f_state) 'f_reflections) _source))
            (setf _target (jm_p_1 this 1))
            (setf _x (jm_getXP_0 _source))
            (setf _y (JR.i32 (+ (JR.i32 (- (JR.i32 (- (JR.i32 (* 2 _surface)) (jm_getYP_0 _source))) (slot-value (slot-value _source 'f_gdObject) 'f_height))) (JR.i32 (jm_n_1 this 3)))))
            (if (or (not (jm_containsKey_1 _copies _target)) (jm_isDestroyed_0 (jm_get_1 _copies _target)))
                (progn
                (jm_put_2 _copies _target (jm_create_4 _factory (JR.lexicalField this 'f_state) _x _y (jm_s_1 this 7)))))
            (setf _mirror (jm_get_1 _copies _target))
            (if (or (equal "yes" (jm_p_1 this 8)) (equal "true" (jm_p_1 this 8)))
                (progn
                (jm_setDestroyed_1 _mirror t)
                (jm_remove_1 _copies _target)
                (return-from jcontinue)))
            (jm_setVisible_1 _mirror (and (jm_isVisible_0 _source) (>= (coerce _y 'double-float) (+ (coerce (jm_getYP_0 _source) 'double-float) (jm_n_1 this 9)))))
            (jm_reflect_4 _mirror _source _x _y (JR.i32 (jm_n_1 this 4))))
                (setf (JR.lexicalField this 'f_selected) (JR.i32 (+ (JR.lexicalField this 'f_selected) 1))))))
        (return-from jreturn t))))

    
(unless (fboundp 'jm_bounce_1) (defgeneric jm_bounce_1 (this p1)))
(defmethod jm_bounce_1 ((this GDInstruction) _layer)
  (declare (ignorable this _layer))
  (let (_obstacles _shift _horizontal _sign _value _contact _dx _dy _x _y _obstacle)
  (declare (ignorable _obstacles _shift _horizontal _sign _value _contact _dx _dy _x _y _obstacle))
    (block jreturn
        (setf _obstacles (ArrayList.jnew_0))
        (jm_collect_2 this (jm_p_1 this 2) _obstacles)
        (let* ((jitems _obstacles) (jcursor (unless (vectorp jitems) (jm_iterator_0 jitems))) (joffset 0))
        (block jbreak (loop while (if jcursor (jm_hasNext_0 jcursor) (< joffset (length jitems))) do (let ((_obstacle (if jcursor (jm_next_0 jcursor) (prog1 (aref jitems joffset) (incf joffset)))))
                (block jcontinue
            (if (or (eq _obstacle _layer) (jm_isDestroyed_0 _obstacle))
                (progn
                (return-from jcontinue)))
            (if (not (eq (slot-value _obstacle 'f_field) (GDMarchingField.jstatic_EMPTY)))
                (progn
                (setf _shift (JR.tagArray "D" (JR.newArray 0.0d0 2)))
                (if (not (GDInstruction.jm_fieldContact_3 (slot-value _obstacle 'f_field) _layer _shift))
                    (progn
                    (return-from jcontinue)))
                (setf _horizontal (/= (aref _shift 0) 0.0d0))
                (setf _sign (if (< (if _horizontal (aref _shift 0) (aref _shift 1)) 0.0d0) (JR.i32 (- 1)) 1))
                (if _horizontal
                    (progn
                    (setf _value (jm_getUnscaled_0 (jm_getVelocityXBasicDecimalP_0 (jm_getVelocityProperties_0 _layer))))
                    (jm_setint_1 (jm_getVelocityXBasicDecimalP_0 (jm_getVelocityProperties_0 _layer)) (JR.i32 (* _sign (JR.i32 (abs _value))))))
                    (progn
                    (setf _value (jm_getUnscaled_0 (jm_getVelocityYBasicDecimalP_0 (jm_getVelocityProperties_0 _layer))))
                    (jm_setint_1 (jm_getVelocityYBasicDecimalP_0 (jm_getVelocityProperties_0 _layer)) (JR.i32 (* _sign (JR.i32 (abs _value)))))))
                (jm_reflect_3 (slot-value (JR.lexicalField this 'f_state) 'f_eventForces) _layer _horizontal _sign)
                (jm_setPosition_3 _layer (JR.i32 (+ (jm_getXP_0 _layer) (JR.i32 (aref _shift 0)))) (JR.i32 (+ (jm_getYP_0 _layer) (JR.i32 (aref _shift 1)))) (jm_getZP_0 _layer))
                (setf (slot-value (slot-value _layer 'f_gdObject) 'f_forceAngle) (jm_linearVelocityAngle_0 _layer))
                (jm_updateGDObject_1 _layer 0)
                (return-from jbreak)))
            (if (and (and (and (slot-value (slot-value _obstacle 'f_gdObject) 'f_orbitSurface) (= (JR.i32 (jm_Angle_0 (slot-value _layer 'f_gdObject))) 0)) (> (jm_speed_1 (slot-value (JR.lexicalField this 'f_state) 'f_eventForces) _layer) 0.0d0)) (equal (JR.lexicalField this 'f_type) "Bounce::Bounce::BounceOff"))
                (progn
                (setf _contact (JR.tagArray "D" (JR.newArray 0.0d0 3)))
                (if (not (GDInstruction.jm_orbitContact_3 (slot-value _obstacle 'f_gdObject) (slot-value _layer 'f_gdObject) _contact))
                    (progn
                    (return-from jcontinue)))
                (jm_reflectNormal_3 (slot-value (JR.lexicalField this 'f_state) 'f_eventForces) _layer (aref _contact 0) (aref _contact 1))
                (jm_setPosition_3 _layer (JR.i32 (+ (jm_getXP_0 _layer) (JR.i32 (JR.round (* (aref _contact 0) (aref _contact 2)))))) (JR.i32 (+ (jm_getYP_0 _layer) (JR.i32 (JR.round (* (aref _contact 1) (aref _contact 2)))))) (jm_getZP_0 _layer))
                (jm_updateGDObject_1 _layer 0)
                (return-from jbreak)))
            (setf _dx (JR.i32 (- (min (jm_getX2_0 _layer) (jm_getX2_0 _obstacle)) (max (jm_getXP_0 _layer) (jm_getXP_0 _obstacle)))))
            (setf _dy (JR.i32 (- (min (jm_getY2_0 _layer) (jm_getY2_0 _obstacle)) (max (jm_getYP_0 _layer) (jm_getYP_0 _obstacle)))))
            (if (or (< _dx 0) (< _dy 0))
                (progn
                (return-from jcontinue)))
            (setf _horizontal (or (JR.endsWith (JR.lexicalField this 'f_type) "Horizontally") (and (not (JR.endsWith (JR.lexicalField this 'f_type) "Vertically")) (< _dx _dy))))
            (setf _x (jm_getXP_0 _layer))
            (setf _y (jm_getYP_0 _layer))
            (if _horizontal
                (progn
                (setf _sign (if (< (JR.i32 (+ _x (jm_getX2_0 _layer))) (JR.i32 (+ (jm_getXP_0 _obstacle) (jm_getX2_0 _obstacle)))) (JR.i32 (- 1)) 1))
                (setf _value (jm_getUnscaled_0 (jm_getVelocityXBasicDecimalP_0 (jm_getVelocityProperties_0 _layer))))
                (jm_setint_1 (jm_getVelocityXBasicDecimalP_0 (jm_getVelocityProperties_0 _layer)) (JR.i32 (* _sign (JR.i32 (abs _value)))))
                (jm_reflect_3 (slot-value (JR.lexicalField this 'f_state) 'f_eventForces) _layer t _sign)
                (jm_setPosition_3 _layer (JR.i32 (+ _x (JR.i32 (* _sign (JR.i32 (+ _dx 1)))))) _y (jm_getZP_0 _layer)))
                (progn
                (setf _sign (if (< (JR.i32 (+ _y (jm_getY2_0 _layer))) (JR.i32 (+ (jm_getYP_0 _obstacle) (jm_getY2_0 _obstacle)))) (JR.i32 (- 1)) 1))
                (setf _value (jm_getUnscaled_0 (jm_getVelocityYBasicDecimalP_0 (jm_getVelocityProperties_0 _layer))))
                (jm_setint_1 (jm_getVelocityYBasicDecimalP_0 (jm_getVelocityProperties_0 _layer)) (JR.i32 (* _sign (JR.i32 (abs _value)))))
                (jm_reflect_3 (slot-value (JR.lexicalField this 'f_state) 'f_eventForces) _layer nil _sign)
                (jm_setPosition_3 _layer _x (JR.i32 (+ _y (JR.i32 (* _sign (JR.i32 (+ _dy 1)))))) (jm_getZP_0 _layer))))
            (setf (slot-value (slot-value _layer 'f_gdObject) 'f_forceAngle) (jm_linearVelocityAngle_0 _layer))
            (jm_updateGDObject_1 _layer 0)
            (return-from jbreak)))))))))

    
(unless (fboundp 'jm_speedValue_2) (defgeneric jm_speedValue_2 (this p1 p2)))
(defmethod jm_speedValue_2 ((this GDInstruction) _current _operator)
  (declare (ignorable this _current _operator))
  (let (_operand)
  (declare (ignorable _operand))
    (block jreturn
        (setf _operand (jm_n_1 this (JR.i32 (+ _operator 1))))
        (let ((jswitch (jm_p_1 this _operator)))
            (cond
                ((or (equal jswitch "+"))
                (return-from jreturn (+ _current _operand)))
                ((or (equal jswitch "-"))
                (return-from jreturn (- _current _operand)))
                ((or (equal jswitch "*"))
                (return-from jreturn (* _current _operand)))
                ((or (equal jswitch "/"))
                (return-from jreturn (if (= _operand 0.0d0) _current (/ _current _operand))))
                (t
                (return-from jreturn _operand)))))))

    
(unless (fboundp 'jm_spawn_3) (defgeneric jm_spawn_3 (this p1 p2 p3)))
(defmethod jm_spawn_3 ((this GDInstruction) _index _picked _target)
  (declare (ignorable this _index _picked _target))
  (let ()
    (block jreturn
        (setf (aref (JR.lexicalField this 'f_spawnTarget) 0) _target)
        (return-from jreturn (jm_execute_2 this _index _picked)))))

    
(defun GDInstruction.jm_moveStackRange_5 (_destination _height _source _lower _upper)
  (declare (ignorable _destination _height _source _lower _upper))
  (let (_first _last _position _moved)
  (declare (ignorable _first _last _position _moved))
    (block jreturn
        (setf _first (max 0 _lower))
        (setf _last (min _upper (JR.i32 (- (jm_size_0 _source) 1))))
        (if (> _first _last)
            (progn
            (return-from jreturn)))
        (setf _position (if (< _height 0) (max 0 (JR.i32 (+ (jm_size_0 _destination) _height))) (min _height (jm_size_0 _destination))))
        (setf _moved (ArrayList.jnew_1 (jm_subList_2 _source _first (JR.i32 (+ _last 1)))))
        (jm_clear_0 (jm_subList_2 _source _first (JR.i32 (+ _last 1))))
        (jm_addAll_2 _destination (min _position (jm_size_0 _destination)) _moved))))

    
(unless (fboundp 'jm_change_1) (defgeneric jm_change_1 (this p1)))
(defmethod jm_change_1 ((this GDInstruction) _layer)
  (declare (ignorable this _layer))
  (let (_surface _x _y _start _priorX _priorY _centerX _centerY _kind _flash _opacity _priorId _playerId _sources _height _lower _upper _source _additions _stack _addition _removals _cards _otherIndex _card _i _owner _legacyFlip _flip _fields _operation _field _path _cursorX _cursorY _diskX _diskY _cellWidth _cellHeight _offsetX _offsetY _outline _outlines _rectangles _ox _oy _absolute _shiftX _shiftY _painter _drawing _originX _originY _circle _rgb _jointId _partners _output _handle _joint _physics _velocityX _v _radians _velocity _forceAngleRadians _magnitude _enabled _id _speedSetting _motionSetting _duration _animationOperand _oldAnimation _change _nextAnimation _nameIndex _jumpPainters _jumpPainter _destination _anyType _offset _logical _nextX _nextY _horizontal _current _operand _result _number _priorNumber _updated _scaleValue _starPath _stars _operandZ _hitArgs _healthArgs _centers _pivot _radius _bearing _magnets _magnet _magneticX _magneticY _separation _speed _destinations _target _heading _forceX _forceY _walking _navigating _fromAngle _angleDistance _turnLimit _barriers _barrier _aimX _aimY _targetHeading _dx _dy _limit _rotation _angle _setting _inputValue _maximum _tint _changeWidth _dimension _operatorIndex _value _scale _delta _previous _prefix _milliseconds _bases _base _candidate _effect _effects)
  (declare (ignorable _surface _x _y _start _priorX _priorY _centerX _centerY _kind _flash _opacity _priorId _playerId _sources _height _lower _upper _source _additions _stack _addition _removals _cards _otherIndex _card _i _owner _legacyFlip _flip _fields _operation _field _path _cursorX _cursorY _diskX _diskY _cellWidth _cellHeight _offsetX _offsetY _outline _outlines _rectangles _ox _oy _absolute _shiftX _shiftY _painter _drawing _originX _originY _circle _rgb _jointId _partners _output _handle _joint _physics _velocityX _v _radians _velocity _forceAngleRadians _magnitude _enabled _id _speedSetting _motionSetting _duration _animationOperand _oldAnimation _change _nextAnimation _nameIndex _jumpPainters _jumpPainter _destination _anyType _offset _logical _nextX _nextY _horizontal _current _operand _result _number _priorNumber _updated _scaleValue _starPath _stars _operandZ _hitArgs _healthArgs _centers _pivot _radius _bearing _magnets _magnet _magneticX _magneticY _separation _speed _destinations _target _heading _forceX _forceY _walking _navigating _fromAngle _angleDistance _turnLimit _barriers _barrier _aimX _aimY _targetHeading _dx _dy _limit _rotation _angle _setting _inputValue _maximum _tint _changeWidth _dimension _operatorIndex _value _scale _delta _previous _prefix _milliseconds _bases _base _candidate _effect _effects))
    (block jreturn
        (if (and (not (eq (slot-value _layer 'f_strokeSurface) (GDStrokeSurface.jstatic_EMPTY))) (JR.startsWith (JR.lexicalField this 'f_type) "PrimitiveDrawing::"))
            (progn
            (setf _surface (slot-value _layer 'f_strokeSurface))
            (let ((jswitch (JR.lexicalField this 'f_type)))
                (cond
                    ((or (equal jswitch "PrimitiveDrawing::Drawer::ClearShapes"))
                    (jm_clear_0 _surface)
                    (return-from jreturn))
                    ((or (equal jswitch "PrimitiveDrawing::OutlineColor") (equal jswitch "PrimitiveDrawing::FillColor"))
                    (jm_setColor_1 _surface (GDRichText.jm_rgb_1 (jm_s_1 this 1)))
                    (return-from jreturn))
                    ((or (equal jswitch "PrimitiveDrawing::LineV2"))
                    (progn
                        (setf _x (jm_n_1 this 3))
                        (setf _y (jm_n_1 this 4))
                        (setf _start (and (= (jm_width_0 _surface) 0) (> (jm_pressNumber_0 (JR.lexicalField this 'f_state)) 0)))
                        (setf _priorX (if _start _x (jm_n_1 this 1)))
                        (setf _priorY (if _start _y (jm_n_1 this 2)))
                        (jm_stroke_5 _surface (- _priorX (coerce (jm_getXP_0 _layer) 'double-float)) (- _priorY (coerce (jm_getYP_0 _layer) 'double-float)) (- _x (coerce (jm_getXP_0 _layer) 'double-float)) (- _y (coerce (jm_getYP_0 _layer) 'double-float)) (jm_n_1 this 5))
                        (return-from jreturn)))
                    ((or (equal jswitch "PrimitiveDrawing::Circle"))
                    (setf _centerX (- (jm_n_1 this 1) (coerce (jm_getXP_0 _layer) 'double-float)))
                    (setf _centerY (- (jm_n_1 this 2) (coerce (jm_getYP_0 _layer) 'double-float)))
                    (jm_stroke_5 _surface _centerX _centerY _centerX _centerY (* 2.0d0 (jm_n_1 this 3)))
                    (return-from jreturn))
                    (t
                    nil)))))
        (if (and (> (JR.lexicalField this 'f_fieldCellWidth) 0) (eq (slot-value _layer 'f_field) (GDMarchingField.jstatic_EMPTY)))
            (progn
            (jm_initField_4 _layer (jm_SceneWindowWidth_0 (JR.lexicalField this 'f_util)) (jm_SceneWindowHeight_0 (JR.lexicalField this 'f_util)) (JR.lexicalField this 'f_fieldCellWidth) (JR.lexicalField this 'f_fieldCellHeight))
            (jm_setInterpolated_1 (slot-value _layer 'f_field) t)
            (jm_setFill_4 (slot-value _layer 'f_field) 255 255 255 255)))
        (if (JR.startsWith (JR.lexicalField this 'f_type) "Flash::Flash")
            (progn
            (setf _kind (JR.substring (JR.lexicalField this 'f_type) 7 (JR.lastIndexOf (JR.lexicalField this 'f_type) "::")))
            (setf _flash (jm_flash_4 (JR.lexicalField this 'f_state) _layer (jm_p_1 this 1) _kind 0.1d0))
            (if (JR.endsWith (JR.lexicalField this 'f_type) "::Stop")
                (progn
                (jm_stop_2 _flash _layer (JR.lexicalField this 'f_state)))
                (if (JR.endsWith (JR.lexicalField this 'f_type) "::SetHalfPeriodTime")
                (progn
                (jm_period_1 _flash (jm_adjusted_2 this (jm_period_0 _flash) 2)))
                (if (JR.endsWith (JR.lexicalField this 'f_type) "::Flash")
                (progn
                (setf _opacity (equal _kind "FlashOpacity"))
                (jm_start_6 _flash _layer (JR.lexicalField this 'f_state) (jm_n_1 this (if _opacity 3 2)) (if (equal _kind "FlashColor") (jm_createTint_1 (JR.lexicalField this 'f_util) (GDInstruction.jm_tintColor_1 (jm_s_1 this 3))) (slot-value (slot-value _layer 'f_gdObject) 'f_basicColor)) (if _opacity (jm_n_1 this 4) 0) (if (equal _kind "FlashEffect") (jm_s_1 this 3) ""))))))
            (return-from jreturn)))
        (let ((jswitch (JR.lexicalField this 'f_type)))
            (cond
                ((or (equal jswitch "PlayingCard::PlayingCard::SetCardId"))
                (jm_setCardId_3 this _layer (jm_p_1 this 1) (jm_n_1 this 2))
                nil)
                ((or (equal jswitch "GamepadTester::GamepadTester::SetPlayerId"))
                (setf _priorId (if (= (length (slot-value _layer 'f_gamepadTester)) 0) 1 (slot-value (aref (slot-value _layer 'f_gamepadTester) 0) 'f_player)))
                (setf _playerId (JR.i32 (jm_adjusted_2 this _priorId 1)))
                (setf (slot-value _layer 'f_gamepadTester) (vector (GDGamepadTester.jnew_7 (JR.lexicalField this 'f_state) _playerId (JR.lexicalField this 'f_testerControls) (JR.lexicalField this 'f_testerWidth) (JR.lexicalField this 'f_testerHeight) (JR.lexicalField this 'f_testerSceneWidth) (JR.lexicalField this 'f_testerSceneHeight))))
                (jm_setTextGeometry_2 _layer (JR.lexicalField this 'f_testerWidth) (JR.lexicalField this 'f_testerHeight))
                nil)
                ((or (equal jswitch "Player::PlayerBehavior::PutBomb"))
                (jm_putBomb_1 this _layer)
                nil)
                ((or (equal jswitch "Player::PlayerBehavior::AllowToWalkOnBomb"))
                (jm_bombContact_2 this _layer t)
                nil)
                ((or (equal jswitch "Player::PlayerBehavior::SeparateFromBomb"))
                (jm_bombContact_2 this _layer nil)
                nil)
                ((or (equal jswitch "ObjectStack::ObjectStack::MoveInto"))
                (progn
                    (setf _sources (ArrayList.jnew_0))
                    (jm_collect_2 this (jm_p_1 this 3) _sources)
                    (setf _height (JR.i32 (jm_n_1 this 2)))
                    (setf _lower (JR.i32 (jm_n_1 this 5)))
                    (setf _upper (JR.i32 (jm_n_1 this 6)))
                    (let* ((jitems _sources) (jcursor (unless (vectorp jitems) (jm_iterator_0 jitems))) (joffset 0))
                    (block jbreak (loop while (if jcursor (jm_hasNext_0 jcursor) (< joffset (length jitems))) do (let ((_source (if jcursor (jm_next_0 jcursor) (prog1 (aref jitems joffset) (incf joffset)))))
                            (block jcontinue
                        (GDInstruction.jm_moveStackRange_5 (jm_stack_1 (JR.lexicalField this 'f_state) _layer) _height (jm_stack_1 (JR.lexicalField this 'f_state) _source) _lower _upper))))))
                    nil))
                ((or (equal jswitch "ObjectStack::ObjectStack::AddOnTop"))
                (setf _additions (ArrayList.jnew_0))
                (jm_collect_2 this (jm_p_1 this 2) _additions)
                (if (and (JR.lexicalField this 'f_newestStackMember) (> (jm_size_0 _additions) 1))
                    (progn
                    (jm_clear_0 (jm_subList_2 _additions 0 (JR.i32 (- (jm_size_0 _additions) 1))))))
                (setf _stack (jm_stack_1 (JR.lexicalField this 'f_state) _layer))
                (let* ((jitems _additions) (jcursor (unless (vectorp jitems) (jm_iterator_0 jitems))) (joffset 0))
                (block jbreak (loop while (if jcursor (jm_hasNext_0 jcursor) (< joffset (length jitems))) do (let ((_addition (if jcursor (jm_next_0 jcursor) (prog1 (aref jitems joffset) (incf joffset)))))
                        (block jcontinue
                    (if (not (jm_contains_1 _stack _addition))
                        (progn
                        (jm_add_1 _stack _addition))))))))
                nil)
                ((or (equal jswitch "ObjectStack::ObjectStack::Remove"))
                (setf _removals (ArrayList.jnew_0))
                (jm_collect_2 this (jm_p_1 this 2) _removals)
                (jm_removeAll_1 (jm_stack_1 (JR.lexicalField this 'f_state) _layer) _removals)
                nil)
                ((or (equal jswitch "ObjectStack::ObjectStack::Clear"))
                (jm_clear_0 (jm_stack_1 (JR.lexicalField this 'f_state) _layer))
                nil)
                ((or (equal jswitch "ObjectStack::ObjectStack::Shuffle"))
                (progn
                    (setf _cards (jm_stack_1 (JR.lexicalField this 'f_state) _layer))
                    (progn
                        (setf _i (JR.i32 (- (jm_size_0 _cards) 1)))
                        (block jbreak (loop while (> _i 0) do
                            (block jcontinue
                        (setf _otherIndex (JR.i32 (* (random 1d0) (coerce (JR.i32 (+ _i 1)) 'double-float))))
                        (setf _card (jm_get_1 _cards _i))
                        (jm_set_2 _cards _i (jm_get_1 _cards _otherIndex))
                        (jm_set_2 _cards _otherIndex _card))
                            (setf _i (JR.i32 (- _i 1))))))
                    nil))
                ((or (equal jswitch "ThreeDFlip::ThreeDFlip::Flip"))
                (setf (slot-value (slot-value _layer 'f_gdObject) 'f_scaleX) (JR.i32 (- (slot-value (slot-value _layer 'f_gdObject) 'f_scaleX))))
                nil)
                ((or (equal jswitch "ThreeDFlip::ThreeDFlip::FlipToSecond"))
                (jm_flip_2 (JR.lexicalField this 'f_state) _layer (or (equal "yes" (jm_p_1 this 2)) (equal "true" (jm_p_1 this 2))))
                nil)
                ((or (equal jswitch "ObjectSpawner::ObjectSpawner::SetSpawnerCapacity"))
                (setf _owner (jm_spawner_1 (JR.lexicalField this 'f_state) _layer))
                (setf (slot-value _owner 'f_capacity) (JR.i32 (jm_adjusted_2 this (slot-value _owner 'f_capacity) 2)))
                nil)
                ((or (equal jswitch "ObjectSpawner::ObjectSpawner::SetSpawnPeriod"))
                (setf (slot-value (jm_spawner_1 (JR.lexicalField this 'f_state) _layer) 'f_period) (max 0 (jm_n_1 this 2)))
                nil)
                ((or (equal jswitch "ObjectSpawner::ObjectSpawner::SpawnObject"))
                (jm_spawn_3 (jm_spawner_1 (JR.lexicalField this 'f_state) _layer) (JR.lexicalField this 'f_state) _layer (aref (JR.lexicalField this 'f_spawnTarget) 0))
                nil)
                ((or (equal jswitch "FlipX"))
                (setf _legacyFlip (or (or (equal "yes" (jm_p_1 this 1)) (equal "oui" (jm_p_1 this 1))) (Boolean.jm_parseBoolean_1 (jm_p_1 this 1))))
                (setf (slot-value (slot-value _layer 'f_gdObject) 'f_scaleX) (JR.i32 (* (abs (slot-value (slot-value _layer 'f_gdObject) 'f_scaleX)) (if _legacyFlip (JR.i32 (- 1)) 1))))
                nil)
                ((or (equal jswitch "FlippableCapability::FlippableBehavior::FlipX") (equal jswitch "FlippableCapability::FlippableBehavior::FlipY"))
                (setf _flip (or (or (equal "yes" (jm_p_1 this 2)) (equal "oui" (jm_p_1 this 2))) (Boolean.jm_parseBoolean_1 (jm_p_1 this 2))))
                (if (JR.endsWith (JR.lexicalField this 'f_type) "FlipY")
                    (progn
                    (setf (slot-value (slot-value _layer 'f_gdObject) 'f_scaleY) (JR.i32 (* (abs (slot-value (slot-value _layer 'f_gdObject) 'f_scaleY)) (if _flip (JR.i32 (- 1)) 1)))))
                    (progn
                    (setf (slot-value (slot-value _layer 'f_gdObject) 'f_scaleX) (JR.i32 (* (abs (slot-value (slot-value _layer 'f_gdObject) 'f_scaleX)) (if _flip (JR.i32 (- 1)) 1))))))
                nil)
                ((or (equal jswitch "MarchingSquares::MarchingSquaresBehavior::ClearField"))
                (jm_clear_0 (slot-value _layer 'f_field))
                nil)
                ((or (equal jswitch "MarchingSquares::MarchingSquaresBehavior::SetCellWidth"))
                (jm_setCellSize_2 (slot-value _layer 'f_field) (jm_n_1 this 2) (jm_cellHeight_0 (slot-value _layer 'f_field)))
                nil)
                ((or (equal jswitch "MarchingSquares::MarchingSquaresBehavior::SetCellHeight"))
                (jm_setCellSize_2 (slot-value _layer 'f_field) (jm_cellWidth_0 (slot-value _layer 'f_field)) (jm_n_1 this 2))
                nil)
                ((or (equal jswitch "MarchingSquares::MarchingSquaresBehavior::SetFillOutside"))
                (jm_setFillOutside_1 (slot-value _layer 'f_field) (jm_copySetting_1 this 2))
                nil)
                ((or (equal jswitch "MarchingSquares::MarchingSquaresBehavior::SetThreshold"))
                (jm_setThreshold_1 (slot-value _layer 'f_field) (jm_n_1 this 2))
                nil)
                ((or (equal jswitch "MarchingSquares::MarchingSquaresBehavior::MergeField"))
                (progn
                    (setf _fields (ArrayList.jnew_0))
                    (jm_collect_2 this (jm_p_1 this 2) _fields)
                    (setf _operation (jm_s_1 this 4))
                    (let* ((jitems _fields) (jcursor (unless (vectorp jitems) (jm_iterator_0 jitems))) (joffset 0))
                    (block jbreak (loop while (if jcursor (jm_hasNext_0 jcursor) (< joffset (length jitems))) do (let ((_field (if jcursor (jm_next_0 jcursor) (prog1 (aref jitems joffset) (incf joffset)))))
                            (block jcontinue
                        (if (not (jm_isDestroyed_0 _field))
                            (progn
                            (jm_merge_2 (slot-value _layer 'f_field) (slot-value _field 'f_field) _operation))))))))
                    nil))
                ((or (equal jswitch "MarchingSquares::MarchingSquaresBehavior::TransformField"))
                (jm_transform_2 (slot-value _layer 'f_field) (jm_n_1 this 2) (jm_n_1 this 3))
                nil)
                ((or (equal jswitch "MarchingSquares::MarchingSquaresBehavior::FloodFrom") (equal jswitch "MarchingSquares::MarchingSquaresBehavior::UpsidedownFloodFrom"))
                (jm_flood_6 (slot-value _layer 'f_field) (jm_n_1 this 2) (jm_n_1 this 3) (jm_n_1 this 4) (jm_n_1 this 5) (if (= (length (jm_p_1 this 6)) 0) 0 (jm_n_1 this 6)) (JR.endsWith (JR.lexicalField this 'f_type) "::UpsidedownFloodFrom"))
                nil)
                ((or (equal jswitch "Territory::Territory::Initialize"))
                (jm_initializeTerritory_1 (slot-value _layer 'f_field) 19)
                nil)
                ((or (equal jswitch "PathPainter::PathPainter::DrawPathOnField"))
                (progn
                    (if (not (jm_containsKey_1 (slot-value (JR.lexicalField this 'f_state) 'f_fieldPaths) _layer))
                        (progn
                        nil))
                    (setf _fields (ArrayList.jnew_0))
                    (jm_collect_2 this (jm_p_1 this 2) _fields)
                    (let* ((jitems _fields) (jcursor (unless (vectorp jitems) (jm_iterator_0 jitems))) (joffset 0))
                    (block jbreak (loop while (if jcursor (jm_hasNext_0 jcursor) (< joffset (length jitems))) do (let ((_field (if jcursor (jm_next_0 jcursor) (prog1 (aref jitems joffset) (incf joffset)))))
                            (block jcontinue
                        (if (not (jm_isDestroyed_0 _field))
                            (progn
                            (jm_deposit_1 (jm_get_1 (slot-value (JR.lexicalField this 'f_state) 'f_fieldPaths) _layer) (slot-value _field 'f_field)))))))))
                    nil))
                ((or (equal jswitch "PathPainter::PathPainter::Abort") (equal jswitch "PathPainter::PathPainter::Reset"))
                (progn
                    (if (not (jm_containsKey_1 (slot-value (JR.lexicalField this 'f_state) 'f_fieldPaths) _layer))
                        (progn
                        nil))
                    (setf _path (jm_get_1 (slot-value (JR.lexicalField this 'f_state) 'f_fieldPaths) _layer))
                    (setf _cursorX (jm_number_1 this "CursorX()"))
                    (setf _cursorY (jm_number_1 this "CursorY()"))
                    (jm_reset_3 _path (and (JR.endsWith (JR.lexicalField this 'f_type) "::Reset") (jm_pointerDown_1 (JR.lexicalField this 'f_state) "Left")) _cursorX _cursorY)
                    (jm_display_3 _path _layer _cursorX _cursorY)
                    nil))
                ((or (equal jswitch "SpriteToggleSwitch::SpriteToggleSwitch::ToggleChecked"))
                (jm_setSwitch_2 (JR.lexicalField this 'f_state) _layer (not (jm_checked_1 (JR.lexicalField this 'f_state) _layer)))
                nil)
                ((or (equal jswitch "MarchingSquares::MarchingSquaresBehavior::ClampField"))
                (jm_clamp_2 (slot-value _layer 'f_field) (jm_n_1 this 2) (jm_n_1 this 3))
                nil)
                ((or (equal jswitch "MarchingSquares::MarchingSquaresBehavior::SetGridValue"))
                (jm_setGridValue_3 (slot-value _layer 'f_field) (JR.i32 (jm_n_1 this 2)) (JR.i32 (jm_n_1 this 3)) (jm_n_1 this 4))
                nil)
                ((or (equal jswitch "MarchingSquares::MarchingSquaresBehavior::AddHill"))
                (jm_hill_7 (slot-value _layer 'f_field) (jm_n_1 this 2) (jm_n_1 this 3) (jm_n_1 this 4) (jm_n_1 this 5) (jm_n_1 this 6) (jm_n_1 this 7) (jm_s_1 this 8))
                nil)
                ((or (equal jswitch "MarchingSquares::MarchingSquaresBehavior::AddLine"))
                (jm_stroke_7 (slot-value _layer 'f_field) (jm_n_1 this 2) (jm_n_1 this 3) (jm_n_1 this 4) (jm_n_1 this 5) (jm_n_1 this 6) (jm_n_1 this 7) nil)
                nil)
                ((or (equal jswitch "MarchingSquares::MarchingSquaresBehavior::AddDisk") (equal jswitch "MarchingSquares::MarchingSquaresBehavior::MaskDisk"))
                (setf _diskX (jm_n_1 this 2))
                (setf _diskY (jm_n_1 this 3))
                (jm_stroke_8 (slot-value _layer 'f_field) _diskX _diskY _diskX _diskY (jm_n_1 this 4) (jm_n_1 this 5) (JR.endsWith (JR.lexicalField this 'f_type) "MaskDisk") (and (JR.endsWith (JR.lexicalField this 'f_type) "AddDisk") (equal "Addition" (jm_s_1 this 6))))
                nil)
                ((or (equal jswitch "MarchingSquares::MarchingSquaresBehavior::DrawField"))
                (jm_draw_0 (slot-value _layer 'f_field))
                nil)
                ((or (equal jswitch "MarchingSquares::MarchingSquaresBehavior::UpdateHitboxes"))
                (jm_updateHitboxes_0 (slot-value _layer 'f_field))
                nil)
                ((or (equal jswitch "SnapToGrid::SnapObjectToVirtualGrid"))
                (progn
                    (setf _cellWidth (jm_n_1 this 2))
                    (setf _cellHeight (jm_n_1 this 3))
                    (if (or (<= _cellWidth 0.0d0) (<= _cellHeight 0.0d0))
                        (progn
                        nil))
                    (setf _offsetX (jm_n_1 this 4))
                    (setf _offsetY (jm_n_1 this 5))
                    (setf _x (JR.i32 (JR.round (+ (* _cellWidth (ffloor (+ (/ (- (coerce (jm_X_0 (slot-value _layer 'f_gdObject)) 'double-float) _offsetX) _cellWidth) 0.5d0))) _offsetX))))
                    (setf _y (JR.i32 (JR.round (+ (* _cellHeight (ffloor (+ (/ (- (coerce (jm_Y_0 (slot-value _layer 'f_gdObject)) 'double-float) _offsetY) _cellHeight) 0.5d0))) _offsetY))))
                    (jm_setPosition_3 _layer _x _y (jm_getZP_0 _layer))
                    (jm_updateGDObject_1 _layer 0)
                    nil))
                ((or (equal jswitch "PrimitiveDrawing::OutlineOpacity"))
                (if (typep (slot-value _layer 'f_primitiveDrawing) 'GDPrimitiveDrawing)
                    (progn
                    (setf _outline (slot-value _layer 'f_primitiveDrawing))
                    (setf (slot-value _outline 'f_outlineOpacity) (max 0 (min 255 (JR.i32 (jm_adjusted_2 this (slot-value _outline 'f_outlineOpacity) 1)))))))
                nil)
                ((or (equal jswitch "PrimitiveDrawing::OutlineSize"))
                (if (and (JR.lexicalField this 'f_drawingStyle) (typep (slot-value _layer 'f_primitiveDrawing) 'GDPrimitiveDrawing))
                    (progn
                    (setf _outlines (slot-value _layer 'f_primitiveDrawing))
                    (setf (slot-value _outlines 'f_outlineSize) (max 0 (JR.i32 (jm_adjusted_2 this (slot-value _outlines 'f_outlineSize) 1))))
                    nil))
                (setf (slot-value (jm_control_0 _layer) 'f_thickness) (max 0 (JR.i32 (JR.round (jm_adjusted_2 this (slot-value (jm_control_0 _layer) 'f_thickness) 1)))))
                nil)
                ((or (equal jswitch "PrimitiveDrawing::Rectangle"))
                (if (and (JR.lexicalField this 'f_drawingStyle) (typep (slot-value _layer 'f_primitiveDrawing) 'GDPrimitiveDrawing))
                    (progn
                    (setf _rectangles (slot-value _layer 'f_primitiveDrawing))
                    (setf _ox (if (slot-value _rectangles 'f_absolute) (jm_getXP_0 _layer) 0))
                    (setf _oy (if (slot-value _rectangles 'f_absolute) (jm_getYP_0 _layer) 0))
                    (jm_rectangle_4 _rectangles (JR.i32 (- (JR.i32 (jm_n_1 this 1)) _ox)) (JR.i32 (- (JR.i32 (jm_n_1 this 2)) _oy)) (JR.i32 (- (JR.i32 (jm_n_1 this 3)) _ox)) (JR.i32 (- (JR.i32 (jm_n_1 this 4)) _oy)))
                    nil))
                (jm_addViewControl_1 (JR.lexicalField this 'f_state) _layer)
                (setf _absolute (and (typep (slot-value _layer 'f_primitiveDrawing) 'GDPrimitiveDrawing) (slot-value (slot-value _layer 'f_primitiveDrawing) 'f_absolute)))
                (setf _shiftX (if _absolute (jm_getXP_0 _layer) 0))
                (setf _shiftY (if _absolute (jm_getYP_0 _layer) 0))
                (jm_rectangle_5 (jm_control_0 _layer) (JR.i32 (- (JR.i32 (jm_n_1 this 1)) _shiftX)) (JR.i32 (- (JR.i32 (jm_n_1 this 2)) _shiftY)) (JR.i32 (- (JR.i32 (jm_n_1 this 3)) _shiftX)) (JR.i32 (- (JR.i32 (jm_n_1 this 4)) _shiftY)) (slot-value (jm_control_0 _layer) 'f_outline))
                nil)
                ((or (equal jswitch "PrimitiveDrawing::FillOpacity"))
                (if (not (eq (slot-value _layer 'f_field) (GDMarchingField.jstatic_EMPTY)))
                    (progn
                    (jm_setFillOpacity_1 (slot-value _layer 'f_field) (JR.i32 (jm_adjusted_2 this (jm_fillOpacity_0 (slot-value _layer 'f_field)) 1)))))
                (if (typep (slot-value _layer 'f_primitiveDrawing) 'GDPrimitiveDrawing)
                    (progn
                    (setf _painter (slot-value _layer 'f_primitiveDrawing))
                    (setf (slot-value _painter 'f_fillOpacity) (max 0 (min 255 (JR.i32 (jm_adjusted_2 this (slot-value _painter 'f_fillOpacity) 1)))))))
                nil)
                ((or (equal jswitch "PrimitiveDrawing::OutlineColor") (equal jswitch "PrimitiveDrawing::FillColor") (equal jswitch "PrimitiveDrawing::LineV2") (equal jswitch "PrimitiveDrawing::Line") (equal jswitch "PrimitiveDrawing::Circle"))
                (if (and (not (eq (slot-value _layer 'f_field) (GDMarchingField.jstatic_EMPTY))) (equal (JR.lexicalField this 'f_type) "PrimitiveDrawing::FillColor"))
                    (progn
                    (jm_setFillColor_1 (slot-value _layer 'f_field) (GDRichText.jm_rgb_1 (jm_s_1 this 1)))
                    nil))
                (if (typep (slot-value _layer 'f_primitiveDrawing) 'GDPrimitiveDrawing)
                    (progn
                    (setf _drawing (slot-value _layer 'f_primitiveDrawing))
                    (if (JR.endsWith (JR.lexicalField this 'f_type) "Color")
                        (progn
                        (setf _rgb (jm_s_1 this 1))
                        (jm_color_2 _drawing (JR.endsWith (JR.lexicalField this 'f_type) "FillColor") (if (equal ";;" _rgb) 0 (GDRichText.jm_rgb_1 _rgb))))
                        (progn
                        (setf _originX (if (slot-value _drawing 'f_absolute) (jm_getXP_0 _layer) 0))
                        (setf _originY (if (slot-value _drawing 'f_absolute) (jm_getYP_0 _layer) 0))
                        (setf _circle (JR.endsWith (JR.lexicalField this 'f_type) "Circle"))
                        (jm_draw_6 _drawing _circle (JR.i32 (- (JR.i32 (JR.round (jm_n_1 this 1))) _originX)) (JR.i32 (- (JR.i32 (JR.round (jm_n_1 this 2))) _originY)) (if _circle 0 (JR.i32 (- (JR.i32 (JR.round (jm_n_1 this 3))) _originX))) (if _circle 0 (JR.i32 (- (JR.i32 (JR.round (jm_n_1 this 4))) _originY))) (JR.i32 (JR.round (jm_n_1 this (if _circle 3 5)))))))))
                nil)
                ((or (equal jswitch "Physics2::AddDistanceJoint") (equal jswitch "Physics2::AddRevoluteJointBetweenTwoBodies") (equal jswitch "Physics2::AddPrismaticJoint") (equal jswitch "Physics2::AddPulleyJoint") (equal jswitch "Physics2::AddGearJoint") (equal jswitch "Physics2::AddWheelJoint") (equal jswitch "Physics2::AddWeldJoint") (equal jswitch "Physics2::AddRopeJoint") (equal jswitch "Physics2::AddFrictionJoint") (equal jswitch "Physics2::AddMotorJoint"))
                (setf _jointId 0)
                (if (equal "Physics2::AddGearJoint" (JR.lexicalField this 'f_type))
                    (progn
                    (setf _jointId (jm_gear_1 (jm_physics_0 (JR.lexicalField this 'f_state)) this)))
                    (progn
                    (setf _partners (ArrayList.jnew_0))
                    (jm_collect_2 this (jm_p_1 this (if (equal "Physics2::AddMotorJoint" (JR.lexicalField this 'f_type)) 2 4)) _partners)
                    (if (jm_isEmpty_0 _partners)
                        (progn
                        nil))
                    (setf _jointId (jm_connect_4 (jm_physics_0 (JR.lexicalField this 'f_state)) (JR.lexicalField this 'f_type) _layer (jm_sourceLayer_1 this _partners) this))))
                (setf _output (jm_p_1 this (JR.i32 (- (length (JR.lexicalField this 'f_parameters)) 1))))
                (if (and (> _jointId 0) (not (= (length _output) 0)))
                    (progn
                    (jm_set_3 (JR.lexicalField this 'f_variables) (JR.lexicalField this 'f_scene) _output _jointId)))
                nil)
                ((or (equal jswitch "Physics2::AddMouseJoint"))
                (setf _handle (jm_mouse_6 (jm_physics_0 (JR.lexicalField this 'f_state)) _layer (jm_n_1 this 2) (jm_n_1 this 3) (if (= (length (jm_p_1 this 4)) 0) 500 (jm_n_1 this 4)) (if (= (length (jm_p_1 this 5)) 0) 10 (jm_n_1 this 5)) (if (= (length (jm_p_1 this 6)) 0) 1 (jm_n_1 this 6))))
                (if (not (= (length (jm_p_1 this 7)) 0))
                    (progn
                    (jm_set_3 (JR.lexicalField this 'f_variables) (JR.lexicalField this 'f_scene) (jm_p_1 this 7) _handle)))
                nil)
                ((or (equal jswitch "Physics2::AddRevoluteJoint"))
                (if (not (jm_ready_0 (jm_physics_0 (JR.lexicalField this 'f_state))))
                    (progn
                    (jm_afterSeconds_2 (JR.lexicalField this 'f_state) 0 (let ((janon (make-instance 'JAnonymous_org_allbinary_game_canvas_GDInstruction_1))) (setf (slot-value janon 'jcallbacks) (vector (lambda (janonSelf) (declare (ignorable janonSelf)) 
  (let ()
    (block jreturn
                            (handler-case (progn
                                (jm_execute_0 (JR.enclosing this 'GDInstruction))) (error (jcaught) (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((_error (JR.caught jcaught))) (declare (ignorable _error))
                                (JR.throw (JR.newException "IllegalStateException" _error)))) (t (error jcaught)))))))))) (JR.superInit "Runnable" 0 janon ) janon))
                    nil))
                (setf _joint (jm_pivot_10 (jm_physics_0 (JR.lexicalField this 'f_state)) _layer (jm_n_1 this 2) (jm_n_1 this 3) (equal "yes" (jm_p_1 this 4)) (jm_n_1 this 5) (jm_n_1 this 6) (jm_n_1 this 7) (equal "yes" (jm_p_1 this 8)) (jm_n_1 this 9) (jm_n_1 this 10)))
                (if (not (= (length (jm_p_1 this 11)) 0))
                    (progn
                    (jm_set_3 (JR.lexicalField this 'f_variables) (JR.lexicalField this 'f_scene) (jm_p_1 this 11) _joint)))
                nil)
                ((or (equal jswitch "Physics2::SetFixedRotation"))
                (jm_fixedRotation_2 (jm_physics_0 (JR.lexicalField this 'f_state)) _layer (or (equal "yes" (jm_p_1 this 2)) (Boolean.jm_parseBoolean_1 (jm_p_1 this 2))))
                nil)
                ((or (equal jswitch "Physics2::SetDynamic"))
                (jm_dynamic_1 (jm_physics_0 (JR.lexicalField this 'f_state)) _layer)
                nil)
                ((or (equal jswitch "Physics2::SetStatic"))
                (jm_stationaryMode_1 (jm_physics_0 (JR.lexicalField this 'f_state)) _layer)
                nil)
                ((or (equal jswitch "Physics2::LinearVelocityX") (equal jswitch "Physics2::LinearVelocityY"))
                (setf _physics (jm_physics_0 (JR.lexicalField this 'f_state)))
                (setf _velocityX (JR.endsWith (JR.lexicalField this 'f_type) "X"))
                (setf _v (jm_speedValue_2 this (jm_velocity_2 _physics _layer _velocityX) 2))
                (jm_velocity_3 _physics _layer (if _velocityX _v (jm_velocity_2 _physics _layer t)) (if _velocityX (jm_velocity_2 _physics _layer nil) _v))
                nil)
                ((or (equal jswitch "Physics2::LinearVelocityAngle"))
                (setf _radians (JR.toRadians (jm_n_1 this 2)))
                (setf _velocity (jm_n_1 this 3))
                (jm_velocity_3 (jm_physics_0 (JR.lexicalField this 'f_state)) _layer (* _velocity (cos _radians)) (* _velocity (sin _radians)))
                nil)
                ((or (equal jswitch "Physics2::LinearDamping"))
                (jm_damping_2 (jm_physics_0 (JR.lexicalField this 'f_state)) _layer (jm_speedValue_2 this (jm_damping_1 (jm_physics_0 (JR.lexicalField this 'f_state)) _layer) 2))
                nil)
                ((or (equal jswitch "Physics2::ApplyForce"))
                (jm_forceAt_5 (jm_physics_0 (JR.lexicalField this 'f_state)) _layer (jm_n_1 this 2) (jm_n_1 this 3) (jm_n_1 this 4) (jm_n_1 this 5))
                nil)
                ((or (equal jswitch "Physics2::ApplyPolarImpulse") (equal jswitch "Physics2::ApplyPolarForce"))
                (setf _forceAngleRadians (JR.toRadians (jm_n_1 this 2)))
                (setf _magnitude (jm_n_1 this 3))
                (if (equal (JR.lexicalField this 'f_type) "Physics2::ApplyPolarImpulse")
                    (progn
                    (jm_impulseAt_5 (jm_physics_0 (JR.lexicalField this 'f_state)) _layer (* (cos _forceAngleRadians) _magnitude) (* (sin _forceAngleRadians) _magnitude) (jm_n_1 this 4) (jm_n_1 this 5)))
                    (progn
                    (jm_forceAt_5 (jm_physics_0 (JR.lexicalField this 'f_state)) _layer (* (cos _forceAngleRadians) _magnitude) (* (sin _forceAngleRadians) _magnitude) (jm_n_1 this 4) (jm_n_1 this 5))))
                nil)
                ((or (equal jswitch "Physics2::ApplyTorque"))
                (jm_torque_2 (jm_physics_0 (JR.lexicalField this 'f_state)) _layer (jm_n_1 this 2))
                nil)
                ((or (equal jswitch "Physics2::ApplyImpulse"))
                (jm_impulseAt_5 (jm_physics_0 (JR.lexicalField this 'f_state)) _layer (jm_n_1 this 2) (jm_n_1 this 3) (jm_n_1 this 4) (jm_n_1 this 5))
                nil)
                ((or (equal jswitch "Physics2::ApplyImpulseTowardPosition"))
                (jm_impulseToward_6 (jm_physics_0 (JR.lexicalField this 'f_state)) _layer (jm_n_1 this 2) (jm_n_1 this 3) (jm_n_1 this 4) (jm_n_1 this 5) (jm_n_1 this 6))
                nil)
                ((or (equal jswitch "Physics2::ApplyForceTowardPosition"))
                (jm_force_6 (jm_physics_0 (JR.lexicalField this 'f_state)) _layer (jm_n_1 this 2) (jm_n_1 this 3) (jm_n_1 this 4) (jm_n_1 this 5) (jm_n_1 this 6))
                nil)
                ((or (equal jswitch "ActivateBehavior"))
                (setf _enabled (or (or (equal "yes" (jm_p_1 this 2)) (equal "oui" (jm_p_1 this 2))) (Boolean.jm_parseBoolean_1 (jm_p_1 this 2))))
                (if (equal "PlatformerObject" (jm_p_1 this 1))
                    (progn
                    (jm_active_2 (slot-value (JR.lexicalField this 'f_state) 'f_platforms) _layer _enabled))
                    (progn
                    (jm_enableBehavior_3 (JR.lexicalField this 'f_state) _layer (jm_p_1 this 1) _enabled)))
                nil)
                ((or (equal jswitch "PanelSpriteButton::PanelSpriteButton::Activate"))
                (jm_enableBehavior_3 (JR.lexicalField this 'f_state) _layer "ButtonFSM" (or (or (equal "yes" (jm_p_1 this 1)) (equal "oui" (jm_p_1 this 1))) (Boolean.jm_parseBoolean_1 (jm_p_1 this 1))))
                nil)
                ((or (equal jswitch "SpriteMultitouchJoystick::SpriteMultitouchJoystick::ActivateControl"))
                (jm_enableBehavior_3 (JR.lexicalField this 'f_state) _layer "Joystick" (or (equal "yes" (jm_p_1 this 1)) (Boolean.jm_parseBoolean_1 (jm_p_1 this 1))))
                nil)
                ((or (equal jswitch "SpriteMultitouchJoystick::SpriteMultitouchJoystick::TeleportAndPress"))
                (if (and (typep (slot-value _layer 'f_gdObject) 'SoftJoystickInterface) (> (jm_startedTouches_0 (JR.lexicalField this 'f_state)) 0))
                    (progn
                    (setf _id (jm_startedId_1 (JR.lexicalField this 'f_state) 0))
                    (jm_setId_1 (slot-value _layer 'f_gdObject) _id)
                    (jm_setPosition_3 _layer (JR.i32 (- (jm_touchCoordinate_2 (JR.lexicalField this 'f_state) _id t) (JR.idiv (slot-value (slot-value _layer 'f_gdObject) 'f_width) 2))) (JR.i32 (- (jm_touchCoordinate_2 (JR.lexicalField this 'f_state) _id nil) (JR.idiv (slot-value (slot-value _layer 'f_gdObject) 'f_height) 2))) (jm_getZP_0 _layer))
                    (jm_updateGDObject_1 _layer 0)
                    (jm_enableBehavior_3 (JR.lexicalField this 'f_state) _layer "Joystick" t)))
                nil)
                ((or (equal jswitch "TileMap::SetAnimationSpeedScale"))
                (setf (slot-value (slot-value _layer 'f_tiledScene) 'f_speed) (jm_adjusted_2 this (slot-value (slot-value _layer 'f_tiledScene) 'f_speed) 1))
                nil)
                ((or (equal jswitch "TileMap::SetDisplayMode"))
                (setf (slot-value (slot-value _layer 'f_tiledScene) 'f_mode) (jm_s_1 this 1))
                nil)
                ((or (equal jswitch "TileMap::SetLayerIndex"))
                (setf (slot-value (slot-value _layer 'f_tiledScene) 'f_index) (JR.i32 (jm_adjusted_2 this (slot-value (slot-value _layer 'f_tiledScene) 'f_index) 1)))
                nil)
                ((or (equal jswitch "TileMap::SetTilemapJsonFile"))
                (setf (slot-value (slot-value _layer 'f_tiledScene) 'f_file) (jm_p_1 this 1))
                nil)
                ((or (equal jswitch "TopDownMovementBehavior::IgnoreDefaultControls"))
                (jm_ignoreDefaultControls_2 (slot-value (JR.lexicalField this 'f_state) 'f_topDown) _layer (or (equal "yes" (jm_p_1 this 2)) (JR.equalsIgnoreCase "true" (jm_p_1 this 2))))
                nil)
                ((or (equal jswitch "TopDownMovementBehavior::MaxSpeed") (equal jswitch "TopDownMovementBehavior::Deceleration"))
                (setf _speedSetting (JR.endsWith (JR.lexicalField this 'f_type) "::MaxSpeed"))
                (setf _motionSetting (jm_setting_3 (slot-value (JR.lexicalField this 'f_state) 'f_topDown) _layer _speedSetting (JR.lexicalField this 'f_initialMotionSetting)))
                (jm_configure_3 (slot-value (JR.lexicalField this 'f_state) 'f_topDown) _layer _speedSetting (jm_adjusted_2 this _motionSetting 2))
                nil)
                ((or (equal jswitch "TopDownMovementBehavior::SimulateLeftKey"))
                (jm_control_2 (slot-value (JR.lexicalField this 'f_state) 'f_topDown) _layer "Left")
                nil)
                ((or (equal jswitch "TopDownMovementBehavior::SimulateRightKey"))
                (jm_control_2 (slot-value (JR.lexicalField this 'f_state) 'f_topDown) _layer "Right")
                nil)
                ((or (equal jswitch "TopDownMovementBehavior::SimulateUpKey"))
                (jm_control_2 (slot-value (JR.lexicalField this 'f_state) 'f_topDown) _layer "Up")
                nil)
                ((or (equal jswitch "TopDownMovementBehavior::SimulateDownKey"))
                (jm_control_2 (slot-value (JR.lexicalField this 'f_state) 'f_topDown) _layer "Down")
                nil)
                ((or (equal jswitch "TopDownMovementBehavior::SimulateControl"))
                (jm_control_2 (slot-value (JR.lexicalField this 'f_state) 'f_topDown) _layer (jm_s_1 this 2))
                nil)
                ((or (equal jswitch "AdvancedJump::HorizontalDash::SimulateDashKey"))
                (if (jm_enabled_2 (JR.lexicalField this 'f_state) _layer (jm_p_1 this 1))
                    (progn
                    (jm_dash_1 (slot-value (JR.lexicalField this 'f_state) 'f_platforms) _layer)))
                nil)
                ((or (equal jswitch "AdvancedJump::DiveDash::SimulateDiveKey"))
                (if (jm_enabled_2 (JR.lexicalField this 'f_state) _layer (jm_p_1 this 1))
                    (progn
                    (jm_dive_1 (slot-value (JR.lexicalField this 'f_state) 'f_platforms) _layer)))
                nil)
                ((or (equal jswitch "HedgehogPlatformer::HedgehogCharacter::SimulateLeftKey"))
                (jm_control_2 (slot-value (JR.lexicalField this 'f_state) 'f_hedgehog) _layer "Left")
                nil)
                ((or (equal jswitch "HedgehogPlatformer::HedgehogCharacter::SimulateRightKey"))
                (jm_control_2 (slot-value (JR.lexicalField this 'f_state) 'f_hedgehog) _layer "Right")
                nil)
                ((or (equal jswitch "HedgehogPlatformer::HedgehogCharacter::SimulateJumpKey") (equal jswitch "HedgehogPlatformer::HedgehogCharacterRolling::SimulateSpindashOrJumpKey"))
                (jm_control_2 (slot-value (JR.lexicalField this 'f_state) 'f_hedgehog) _layer "Jump")
                nil)
                ((or (equal jswitch "PlatformBehavior::SimulateLeftKey"))
                (jm_control_2 (slot-value (JR.lexicalField this 'f_state) 'f_platforms) _layer "Left")
                nil)
                ((or (equal jswitch "PlatformBehavior::SimulateRightKey"))
                (jm_control_2 (slot-value (JR.lexicalField this 'f_state) 'f_platforms) _layer "Right")
                nil)
                ((or (equal jswitch "PlatformBehavior::SimulateUpKey"))
                (jm_control_2 (slot-value (JR.lexicalField this 'f_state) 'f_platforms) _layer "Up")
                nil)
                ((or (equal jswitch "PlatformBehavior::SimulateDownKey"))
                (jm_control_2 (slot-value (JR.lexicalField this 'f_state) 'f_platforms) _layer "Down")
                nil)
                ((or (equal jswitch "PlatformBehavior::SimulateLadderKey"))
                (jm_control_2 (slot-value (JR.lexicalField this 'f_state) 'f_platforms) _layer "Ladder")
                nil)
                ((or (equal jswitch "PlatformBehavior::SimulateJumpKey"))
                (jm_control_2 (slot-value (JR.lexicalField this 'f_state) 'f_platforms) _layer "Jump")
                nil)
                ((or (equal jswitch "Tween::StopTween"))
                (jm_stop_3 (slot-value (JR.lexicalField this 'f_state) 'f_tweens) _layer (jm_s_1 this 2) (or (equal "yes" (jm_p_1 this 3)) (Boolean.jm_parseBoolean_1 (jm_p_1 this 3))))
                nil)
                ((or (equal jswitch "Tween::TweenBehavior::AddObjectVariableTween3"))
                (jm_startVariable_9 (slot-value (JR.lexicalField this 'f_state) 'f_tweens) _layer (jm_s_1 this 2) (jm_structurePath_1 this (jm_p_1 this 3)) (JR.lexicalField this 'f_variables) (jm_n_1 this 4) (jm_s_1 this 5) (jm_sceneTime_0 (JR.lexicalField this 'f_state)) (JR.d2l (* 1000.0d0 (jm_n_1 this 6))) (or (equal "yes" (jm_p_1 this 7)) (Boolean.jm_parseBoolean_1 (jm_p_1 this 7))))
                nil)
                ((or (equal jswitch "Tween::TweenBehavior::AddObjectOpacityTween3"))
                (jm_startOpacity_7 (slot-value (JR.lexicalField this 'f_state) 'f_tweens) _layer (jm_s_1 this 3) (jm_n_1 this 4) (jm_s_1 this 5) (jm_sceneTime_0 (JR.lexicalField this 'f_state)) (JR.d2l (* 1000.0d0 (jm_n_1 this 6))) (or (equal "yes" (jm_p_1 this 7)) (Boolean.jm_parseBoolean_1 (jm_p_1 this 7))))
                nil)
                ((or (equal jswitch "Tween::TweenBehavior::AddObjectOpacityTween2") (equal jswitch "Tween::AddObjectOpacityTween"))
                (jm_startOpacity_7 (slot-value (JR.lexicalField this 'f_state) 'f_tweens) _layer (jm_s_1 this 2) (jm_n_1 this 3) (jm_s_1 this 4) (jm_sceneTime_0 (JR.lexicalField this 'f_state)) (JR.d2l (* (jm_n_1 this 5) (coerce (if (JR.endsWith (JR.lexicalField this 'f_type) "Tween2") 1000 1) 'double-float))) (or (or (equal "yes" (jm_p_1 this 6)) (equal "oui" (jm_p_1 this 6))) (Boolean.jm_parseBoolean_1 (jm_p_1 this 6))))
                nil)
                ((or (equal jswitch "Tween::TweenBehavior::AddObjectScaleTween2") (equal jswitch "Tween::AddObjectScaleTween"))
                (jm_startScale_8 (slot-value (JR.lexicalField this 'f_state) 'f_tweens) _layer (jm_s_1 this 2) (jm_n_1 this 3) (jm_n_1 this 4) (jm_s_1 this 5) (jm_sceneTime_0 (JR.lexicalField this 'f_state)) (JR.round (* (jm_n_1 this 6) (coerce (if (JR.endsWith (JR.lexicalField this 'f_type) "Tween2") 1000 1) 'double-float))) (or (or (equal "yes" (jm_p_1 this 7)) (equal "oui" (jm_p_1 this 7))) (Boolean.jm_parseBoolean_1 (jm_p_1 this 7))))
                nil)
                ((or (equal jswitch "Tween::AddObjectAngleTween"))
                (jm_startAngle_7 (slot-value (JR.lexicalField this 'f_state) 'f_tweens) _layer (jm_s_1 this 2) (jm_n_1 this 3) (jm_s_1 this 4) (jm_sceneTime_0 (JR.lexicalField this 'f_state)) (JR.d2l (jm_n_1 this 5)) (or (equal "yes" (jm_p_1 this 6)) (equal "oui" (jm_p_1 this 6))))
                nil)
                ((or (equal jswitch "Tween::TweenBehavior::AddObjectPositionTween2") (equal jswitch "Tween::AddObjectPositionTween"))
                (jm_startPosition_8 (slot-value (JR.lexicalField this 'f_state) 'f_tweens) _layer (jm_s_1 this 2) (jm_n_1 this 3) (jm_n_1 this 4) (jm_s_1 this 5) (jm_sceneTime_0 (JR.lexicalField this 'f_state)) (JR.d2l (* (jm_n_1 this 6) (coerce (if (JR.endsWith (JR.lexicalField this 'f_type) "Tween2") 1000 1) 'double-float))) (or (equal "yes" (jm_p_1 this 7)) (equal "oui" (jm_p_1 this 7))))
                nil)
                ((or (equal jswitch "Tween::TweenBehavior::AddObjectPositionXTween2") (equal jswitch "Tween::TweenBehavior::AddObjectPositionYTween2"))
                (jm_start_8 (slot-value (JR.lexicalField this 'f_state) 'f_tweens) _layer (jm_s_1 this 2) (JR.endsWith (JR.lexicalField this 'f_type) "XTween2") (jm_n_1 this 3) (jm_s_1 this 4) (jm_sceneTime_0 (JR.lexicalField this 'f_state)) (JR.d2l (* (jm_n_1 this 5) 1000.0d0)) (or (or (equal "yes" (jm_p_1 this 6)) (equal "oui" (jm_p_1 this 6))) (Boolean.jm_parseBoolean_1 (jm_p_1 this 6))))
                nil)
                ((or (equal jswitch "Tween::AddObjectPositionXTween") (equal jswitch "Tween::AddObjectPositionYTween"))
                (jm_start_8 (slot-value (JR.lexicalField this 'f_state) 'f_tweens) _layer (jm_s_1 this 2) (JR.endsWith (JR.lexicalField this 'f_type) "XTween") (jm_n_1 this 3) (jm_s_1 this 4) (jm_sceneTime_0 (JR.lexicalField this 'f_state)) (JR.d2l (jm_n_1 this 5)) (or (equal "yes" (jm_p_1 this 6)) (equal "oui" (jm_p_1 this 6))))
                nil)
                ((or (equal jswitch "SetCenter") (equal jswitch "SetCenterX") (equal jswitch "SetCenterY"))
                (setf _x (if (equal (JR.lexicalField this 'f_type) "SetCenterY") (jm_getXP_0 _layer) (jm_centerPosition_3 this (jm_getXP_0 _layer) (slot-value (slot-value _layer 'f_gdObject) 'f_width) 1)))
                (setf _y (if (equal (JR.lexicalField this 'f_type) "SetCenterX") (jm_getYP_0 _layer) (jm_centerPosition_3 this (jm_getYP_0 _layer) (slot-value (slot-value _layer 'f_gdObject) 'f_height) (if (equal (JR.lexicalField this 'f_type) "SetCenter") 3 1))))
                (jm_setPosition_3 _layer _x _y (jm_getZP_0 _layer))
                (jm_updateGDObject_1 _layer 0)
                nil)
                ((or (equal jswitch "PlatformBehavior::MaxSpeed"))
                (jm_setMaximumSpeed_2 (slot-value (JR.lexicalField this 'f_state) 'f_platforms) _layer (jm_speedValue_2 this (jm_maximumSpeed_1 (slot-value (JR.lexicalField this 'f_state) 'f_platforms) _layer) 2))
                nil)
                ((or (equal jswitch "SpineObject::SpineObject::SetAnimation"))
                (setf _duration (coerce (jm_adjusted_2 this (slot-value (slot-value _layer 'f_gdObject) 'f_animationMixingDuration) 1) 'single-float))
                (if (Float.jm_isFinite_1 _duration)
                    (progn
                    (setf (slot-value (slot-value _layer 'f_gdObject) 'f_animationMixingDuration) (max 0f0 _duration))))
                nil)
                ((or (equal jswitch "ChangeAnimationSpeedScale") (equal jswitch "AnimatableCapability::AnimatableBehavior::SetSpeedScale"))
                (setf (slot-value (slot-value _layer 'f_gdObject) 'f_timeScale) (coerce (jm_speedValue_2 this (slot-value (slot-value _layer 'f_gdObject) 'f_timeScale) (if (equal "ChangeAnimationSpeedScale" (JR.lexicalField this 'f_type)) 1 2)) 'single-float))
                nil)
                ((or (equal jswitch "Show") (equal jswitch "Hide"))
                (jm_setVisible_1 _layer (equal (JR.lexicalField this 'f_type) "Show"))
                nil)
                ((or (equal jswitch "PauseAnimation") (equal jswitch "AnimatableCapability::AnimatableBehavior::PauseAnimation"))
                (jm_pauseAnimation_0 _layer)
                nil)
                ((or (equal jswitch "PlayAnimation") (equal jswitch "AnimatableCapability::AnimatableBehavior::PlayAnimation"))
                (setf (slot-value _layer 'f_animationPaused) nil)
                nil)
                ((or (equal jswitch "ChangeSprite"))
                (jm_changeFrame_1 _layer (JR.i32 (jm_n_1 this 2)))
                nil)
                ((or (equal jswitch "ChangeAnimation") (equal jswitch "AnimatableCapability::AnimatableBehavior::SetIndex"))
                (setf _animationOperand (if (equal "ChangeAnimation" (JR.lexicalField this 'f_type)) 2 3))
                (if (and (equal "=" (jm_p_1 this (JR.i32 (- _animationOperand 1)))) (JR.startsWith (jm_p_1 this _animationOperand) (JR.unescape "\\\"")))
                    (progn
                    (if (jm_setAnimation_1 (slot-value _layer 'f_gdObject) (jm_getAnimation_1 (slot-value _layer 'f_gdObject) (jm_s_1 this _animationOperand)))
                        (progn
                        (jm_resetAnimation_0 _layer)))
                    nil))
                (setf _oldAnimation (slot-value (slot-value _layer 'f_gdObject) 'f_animation))
                (setf _change (JR.i32 (jm_n_1 this _animationOperand)))
                (setf _nextAnimation 0)
                (let ((jswitch (jm_p_1 this (JR.i32 (- _animationOperand 1)))))
                    (cond
                        ((or (equal jswitch "+"))
                        (setf _nextAnimation (JR.i32 (+ _oldAnimation _change)))
                        nil)
                        ((or (equal jswitch "-"))
                        (setf _nextAnimation (JR.i32 (- _oldAnimation _change)))
                        nil)
                        ((or (equal jswitch "*"))
                        (setf _nextAnimation (JR.i32 (* _oldAnimation _change)))
                        nil)
                        ((or (equal jswitch "/"))
                        (if (= _change 0)
                            (progn
                            (return-from jreturn)))
                        (setf _nextAnimation (JR.idiv _oldAnimation _change))
                        nil)
                        (t
                        (setf _nextAnimation _change))))
                (if (jm_setAnimationByIndex_1 (slot-value _layer 'f_gdObject) _nextAnimation)
                    (progn
                    (jm_resetAnimation_0 _layer)))
                nil)
                ((or (equal jswitch "AnimatableCapability::AnimatableBehavior::SetName") (equal jswitch "SetAnimationName"))
                (setf _nameIndex (if (equal (JR.lexicalField this 'f_type) "SetAnimationName") 1 3))
                (if (jm_setAnimation_1 (slot-value _layer 'f_gdObject) (jm_getAnimation_1 (slot-value _layer 'f_gdObject) (jm_s_1 this _nameIndex)))
                    (progn
                    (jm_resetAnimation_0 _layer)))
                nil)
                ((or (equal jswitch "TextContainerCapability::TextContainerBehavior::SetValue"))
                (jm_setText_1 _layer (jm_s_1 this 3))
                nil)
                ((or (equal jswitch "TextInput::TextInputObject::Focus"))
                (jm_focus_1 (GDTextInputFocus.jm_getInstance_0) _layer)
                nil)
                ((or (equal jswitch "TextInput::TextInputObject::SetText") (equal jswitch "TextObject::String"))
                (jm_setText_1 _layer (if (equal "+" (jm_p_1 this 1)) (JR.concat (jm_Text_0 _layer) (JR.str (jm_s_1 this 2))) (jm_s_1 this 2)))
                nil)
                ((or (equal jswitch "PlatformBehavior::JumpSpeed"))
                (jm_jumpSpeed_2 (slot-value (JR.lexicalField this 'f_state) 'f_platforms) _layer (jm_adjusted_2 this (jm_jumpSpeed_1 (slot-value (JR.lexicalField this 'f_state) 'f_platforms) _layer) 2))
                nil)
                ((or (equal jswitch "PlatformBehavior::Gravity"))
                (jm_gravity_2 (slot-value (JR.lexicalField this 'f_state) 'f_platforms) _layer (jm_adjusted_2 this (jm_gravity_1 (slot-value (JR.lexicalField this 'f_state) 'f_platforms) _layer) 2))
                nil)
                ((or (equal jswitch "PlatformBehavior::MaxFallingSpeed"))
                (jm_maxFall_2 (slot-value (JR.lexicalField this 'f_state) 'f_platforms) _layer (jm_adjusted_2 this (jm_maxFall_1 (slot-value (JR.lexicalField this 'f_state) 'f_platforms) _layer) 2))
                nil)
                ((or (equal jswitch "PlatformBehavior::JumpSustainTime"))
                (jm_sustain_2 (slot-value (JR.lexicalField this 'f_state) 'f_platforms) _layer (jm_adjusted_2 this (jm_sustain_1 (slot-value (JR.lexicalField this 'f_state) 'f_platforms) _layer) 2))
                nil)
                ((or (equal jswitch "PlatformerTrajectory::PlatformerEvaluator::SetJumpHeight"))
                (jm_jumpHeight_2 (slot-value (JR.lexicalField this 'f_state) 'f_platforms) _layer (jm_n_1 this 2))
                nil)
                ((or (equal jswitch "PlatformerTrajectory::PlatformerEvaluator::DrawJump"))
                (progn
                    (setf _jumpPainters (ArrayList.jnew_0))
                    (jm_collect_2 this (jm_p_1 this 2) _jumpPainters)
                    (let* ((jitems _jumpPainters) (jcursor (unless (vectorp jitems) (jm_iterator_0 jitems))) (joffset 0))
                    (block jbreak (loop while (if jcursor (jm_hasNext_0 jcursor) (< joffset (length jitems))) do (let ((_jumpPainter (if jcursor (jm_next_0 jcursor) (prog1 (aref jitems joffset) (incf joffset)))))
                            (block jcontinue
                        (if (typep (slot-value _jumpPainter 'f_primitiveDrawing) 'GDPrimitiveDrawing)
                            (progn
                            (jm_drawJump_2 (slot-value (JR.lexicalField this 'f_state) 'f_platforms) _layer (slot-value _jumpPainter 'f_primitiveDrawing)))))))))
                    nil))
                ((or (equal jswitch "PrimitiveDrawing::Drawer::ClearShapes"))
                (if (typep (slot-value _layer 'f_primitiveDrawing) 'GDPrimitiveDrawing)
                    (progn
                    (jm_clearShapes_0 (slot-value _layer 'f_primitiveDrawing))))
                nil)
                ((or (equal jswitch "PlatformBehavior::SetCanJump"))
                (jm_allowJump_1 (slot-value (JR.lexicalField this 'f_state) 'f_platforms) _layer)
                nil)
                ((or (equal jswitch "PlatformBehavior::SimulateControl"))
                (jm_control_2 (slot-value (JR.lexicalField this 'f_state) 'f_platforms) _layer (jm_s_1 this 2))
                nil)
                ((or (equal jswitch "ChangeLayer"))
                (progn
                    (setf _destination (jm_s_1 this 1))
                    (setf _anyType (slot-value _layer 'f_gdObject))
                    (if (equal _destination (slot-value _anyType 'f_gdLayerName))
                        (progn
                        nil))
                    (setf _offset (jm_layerDepthOffset_1 (JR.lexicalField this 'f_state) _destination))
                    (setf (slot-value _anyType 'f_gdLayerName) _destination)
                    (if (or (> _offset 200) (> (slot-value _anyType 'f_placementDepthBase) 200))
                        (progn
                        (setf _logical (JR.i32 (- (slot-value _anyType 'f_zOrder) (slot-value _anyType 'f_placementDepthBase))))
                        (setf (slot-value _anyType 'f_placementDepthBase) _offset)
                        (setf (slot-value _anyType 'f_zOrder) (JR.i32 (+ _logical _offset)))
                        (if (/= (jm_getZP_0 _layer) (slot-value _anyType 'f_zOrder))
                            (progn
                            (jm_setPosition_3 _layer (jm_getXP_0 _layer) (jm_getYP_0 _layer) (slot-value _anyType 'f_zOrder))
                            (jm_updateDepth_1 (JR.lexicalField this 'f_state) _layer)))))
                    nil))
                ((or (equal jswitch "SetXY") (equal jswitch "MettreXY"))
                (if (and (equal "+" (jm_p_1 this 1)) (equal "+" (jm_p_1 this 3)))
                    (progn
                    (jm_moveBy_4 (slot-value (JR.lexicalField this 'f_state) 'f_eventForces) _layer (jm_n_1 this 2) (jm_n_1 this 4) (slot-value (slot-value (JR.lexicalField this 'f_util) 'f_globalsGameTickTimeDelayHelper) 'f_timeDelta))
                    nil))
                (setf _nextX (JR.i32 (* (jm_n_1 this 2) (coerce (if (equal "*" (jm_p_1 this 1)) (jm_X_0 (slot-value _layer 'f_gdObject)) 1) 'double-float))))
                (setf _nextY (JR.i32 (* (jm_n_1 this 4) (coerce (if (equal "*" (jm_p_1 this 3)) (jm_Y_0 (slot-value _layer 'f_gdObject)) 1) 'double-float))))
                (jm_setX_1 (slot-value _layer 'f_gdObject) _nextX)
                (jm_setY_1 (slot-value _layer 'f_gdObject) _nextY)
                (jm_updatePosition_0 _layer)
                nil)
                ((or (equal jswitch "SetX") (equal jswitch "SetY") (equal jswitch "MettreX") (equal jswitch "MettreY"))
                (setf _horizontal (or (equal (JR.lexicalField this 'f_type) "MettreX") (equal (JR.lexicalField this 'f_type) "SetX")))
                (setf _current (if _horizontal (jm_X_0 (slot-value _layer 'f_gdObject)) (jm_Y_0 (slot-value _layer 'f_gdObject))))
                (setf _operand (jm_n_1 this 2))
                (setf _result 0)
                (let ((jswitch (jm_p_1 this 1)))
                    (cond
                        ((or (equal jswitch "=") (equal jswitch ""))
                        (setf _result (JR.i32 _operand))
                        nil)
                        ((or (equal jswitch "+"))
                        (setf _result (JR.i32 (+ (coerce _current 'double-float) _operand)))
                        nil)
                        ((or (equal jswitch "-"))
                        (setf _result (JR.i32 (- (coerce _current 'double-float) _operand)))
                        nil)
                        ((or (equal jswitch "*"))
                        (setf _result (JR.i32 (* (coerce _current 'double-float) _operand)))
                        nil)
                        ((or (equal jswitch "/"))
                        (if (= _operand 0.0d0)
                            (progn
                            (return-from jreturn)))
                        (setf _result (JR.i32 (/ (coerce _current 'double-float) _operand)))
                        nil)
                        (t
                        (JR.throw (JR.newException "IllegalArgumentException" (jm_p_1 this 1))))))
                (if _horizontal
                    (progn
                    (jm_setX_1 (slot-value _layer 'f_gdObject) _result))
                    (progn
                    (jm_setY_1 (slot-value _layer 'f_gdObject) _result)))
                (jm_updatePosition_0 _layer)
                nil)
                ((or (equal jswitch "VideoAction::Play"))
                (jm_play_0 (slot-value (slot-value _layer 'f_gdObject) 'f_video))
                nil)
                ((or (equal jswitch "VideoAction::Pause"))
                (jm_pause_0 (slot-value (slot-value _layer 'f_gdObject) 'f_video))
                nil)
                ((or (equal jswitch "VideoAction::Mute"))
                (jm_mute_1 (slot-value (slot-value _layer 'f_gdObject) 'f_video) (or (JR.equalsIgnoreCase "yes" (jm_p_1 this 1)) (JR.equalsIgnoreCase "true" (jm_p_1 this 1))))
                nil)
                ((or (equal jswitch "VideoAction::Loop"))
                (jm_loop_1 (slot-value (slot-value _layer 'f_gdObject) 'f_video) (or (JR.equalsIgnoreCase "yes" (jm_p_1 this 1)) (JR.equalsIgnoreCase "true" (jm_p_1 this 1))))
                nil)
                ((or (equal jswitch "VideoAction::SetVolume"))
                (jm_volume_1 (slot-value (slot-value _layer 'f_gdObject) 'f_video) (jm_adjusted_2 this (jm_volume_0 (slot-value (slot-value _layer 'f_gdObject) 'f_video)) 1))
                nil)
                ((or (equal jswitch "VideoAction::SetTime"))
                (jm_seek_1 (slot-value (slot-value _layer 'f_gdObject) 'f_video) (jm_adjusted_2 this (jm_time_0 (slot-value (slot-value _layer 'f_gdObject) 'f_video)) 1))
                nil)
                ((or (equal jswitch "ModVarObjet") (equal jswitch "SetNumberObjectVariable"))
                (setf _field (if (JR.contains (jm_p_1 this 1) "[") (jm_structurePath_1 this (jm_p_1 this 1)) (jm_p_1 this 1)))
                (setf _number (jm_n_1 this 3))
                (setf _priorNumber (if (or (equal "=" (jm_p_1 this 2)) (not (jm_has_2 (JR.lexicalField this 'f_variables) (slot-value _layer 'f_gdObject) _field))) 0 (jm_doubleValue_0 (jm_get_2 (JR.lexicalField this 'f_variables) (slot-value _layer 'f_gdObject) _field))))
                (setf _updated 0.0d0)
                (let ((jswitch (jm_p_1 this 2)))
                    (cond
                        ((or (equal jswitch "+"))
                        (setf _updated (+ _priorNumber _number))
                        nil)
                        ((or (equal jswitch "-"))
                        (setf _updated (- _priorNumber _number))
                        nil)
                        ((or (equal jswitch "*"))
                        (setf _updated (* _priorNumber _number))
                        nil)
                        ((or (equal jswitch "/"))
                        (if (= _number 0.0d0)
                            (progn
                            (return-from jreturn)))
                        (setf _updated (/ _priorNumber _number))
                        nil)
                        (t
                        (setf _updated _number))))
                (jm_set_3 (JR.lexicalField this 'f_variables) (slot-value _layer 'f_gdObject) _field _updated)
                nil)
                ((or (equal jswitch "Bounce::Bounce::BounceOff") (equal jswitch "Bounce::Bounce::BounceOffHorizontally") (equal jswitch "Bounce::Bounce::BounceOffVertically"))
                (jm_bounce_1 this _layer)
                nil)
                ((or (equal jswitch "PanelSpriteContinuousBar::PanelSpriteContinuousBar::SetMaxValue"))
                (jm_setMaximum_1 (jm_control_0 _layer) (jm_adjusted_2 this (jm_maximum_0 (jm_control_0 _layer)) 1))
                nil)
                ((or (equal jswitch "PanelSpriteContinuousBar::PanelSpriteContinuousBar::SetValue"))
                (if (jm_isMeter_0 (slot-value _layer 'f_viewControl))
                    (progn
                    (jm_setValue_1 (jm_control_0 _layer) (jm_adjusted_2 this (jm_value_0 (jm_control_0 _layer)) 1))
                    nil))
                (jm_setBarValue_1 _layer (jm_adjusted_2 this (jm_barValue_0 _layer) 1))
                nil)
                ((or (equal jswitch "ResourceBar::ResourceBar::SetValue"))
                (jm_setBarValue_1 _layer (jm_adjusted_2 this (jm_barValue_0 _layer) 1))
                nil)
                ((or (equal jswitch "AbilityBar::AbilityBar::AddAbility"))
                (jm_add_6 (slot-value _layer 'f_abilities) (jm_s_1 this 1) (jm_s_1 this 2) (jm_s_1 this 3) (jm_s_1 this 4) (jm_n_1 this 5) (JR.i32 (jm_n_1 this 6)))
                nil)
                ((or (equal jswitch "AbilityBar::AbilityBar::SetLocked"))
                (jm_lock_2 (slot-value _layer 'f_abilities) (jm_s_1 this 1) (or (or (equal "yes" (jm_p_1 this 2)) (equal "oui" (jm_p_1 this 2))) (Boolean.jm_parseBoolean_1 (jm_p_1 this 2))))
                nil)
                ((or (equal jswitch "AbilityBar::AbilityBar::SetHighlighted"))
                (jm_highlight_2 (slot-value _layer 'f_abilities) (jm_s_1 this 1) (or (or (equal "yes" (jm_p_1 this 2)) (equal "oui" (jm_p_1 this 2))) (Boolean.jm_parseBoolean_1 (jm_p_1 this 2))))
                nil)
                ((or (equal jswitch "AbilityBar::AbilityBar::ResetAllCooldowns"))
                (jm_reset_0 (slot-value _layer 'f_abilities))
                nil)
                ((or (equal jswitch "ScoreCounter::ScoreCounter::SetScore"))
                (jm_setScore_1 _layer (jm_adjusted_2 this (jm_score_0 _layer) 1))
                nil)
                ((or (equal jswitch "PanelSpriteButton::PanelSpriteButton::SetLabelText"))
                (if (jm_setAnimation_1 (slot-value _layer 'f_gdObject) (jm_getAnimation_1 (slot-value _layer 'f_gdObject) (jm_s_1 this 1)))
                    (progn
                    (jm_resetAnimation_0 _layer)))
                nil)
                ((or (equal jswitch "TextObject::Text::SetFontSize"))
                (setf (slot-value (jm_textStyle_0 _layer) 'f_fontPixels) (jm_adjusted_2 this (slot-value (jm_textStyle_0 _layer) 'f_fontPixels) 1))
                (jm_refreshDimensions_0 (jm_textStyle_0 _layer))
                nil)
                ((or (equal jswitch "TextObject::Scale"))
                (setf (slot-value (jm_textStyle_0 _layer) 'f_fontScale) (abs (jm_adjusted_2 this (slot-value (jm_textStyle_0 _layer) 'f_fontScale) 1)))
                (jm_refreshDimensions_0 (jm_textStyle_0 _layer))
                nil)
                ((or (equal jswitch "TextObject::WrappingWidth"))
                (setf (slot-value (jm_textStyle_0 _layer) 'f_naturalWrap) (jm_adjusted_2 this (slot-value (jm_textStyle_0 _layer) 'f_naturalWrap) 1))
                (jm_refreshDimensions_0 (jm_textStyle_0 _layer))
                nil)
                ((or (equal jswitch "BBText::SetWrappingWidth"))
                (setf (slot-value (jm_textStyle_0 _layer) 'f_wrap) (max 0 (JR.i32 (jm_adjusted_2 this (slot-value (jm_textStyle_0 _layer) 'f_wrap) 1))))
                nil)
                ((or (equal jswitch "BBText::SetColor"))
                (setf (slot-value (jm_textStyle_0 _layer) 'f_color) (GDRichText.jm_rgb_1 (jm_s_1 this 1)))
                nil)
                ((or (equal jswitch "OrbitingObjects::OrbitingObjectEmitter::SetRadiusX") (equal jswitch "OrbitingObjects::OrbitingObjectEmitter::SetRadiusY") (equal jswitch "OrbitingObjects::OrbitingObjectEmitter::SetQuantity") (equal jswitch "OrbitingObjects::OrbitingObjectEmitter::SetOrbitAngularSpeed") (equal jswitch "OrbitingObjects::OrbitingObjectEmitter::SetSpiningSpeed") (equal jswitch "OrbitingObjects::OrbitingObjectEmitter::AnimateOrbitingObjects"))
                (jm_orbit_1 this _layer)
                nil)
                ((or (equal jswitch "ScalableCapability::ScalableBehavior::SetY") (equal jswitch "ChangeScaleHeight"))
                (setf (slot-value (slot-value _layer 'f_gdObject) 'f_scaleY) (coerce (max 0 (jm_adjusted_2 this (slot-value (slot-value _layer 'f_gdObject) 'f_scaleY) (if (equal (JR.lexicalField this 'f_type) "ChangeScaleHeight") 1 2))) 'single-float))
                (jm_setScalable_0 _layer)
                (jm_updateGDObject_1 _layer 0)
                (jm_updateSize_0 _layer)
                nil)
                ((or (equal jswitch "ScalableCapability::ScalableBehavior::SetX") (equal jswitch "ChangeScaleWidth"))
                (jm_setScaleWidth_1 _layer (coerce (max 0 (jm_adjusted_2 this (slot-value (slot-value _layer 'f_gdObject) 'f_scaleX) (if (equal (JR.lexicalField this 'f_type) "ChangeScaleWidth") 1 2))) 'single-float))
                nil)
                ((or (equal jswitch "ChangeScale"))
                (setf _scaleValue (coerce (jm_n_1 this 2) 'single-float))
                (setf (slot-value (slot-value _layer 'f_gdObject) 'f_scaleX) _scaleValue)
                (setf (slot-value (slot-value _layer 'f_gdObject) 'f_scaleY) _scaleValue)
                (jm_updateSize_0 _layer)
                nil)
                ((or (equal jswitch "LevelSelector::LevelSelector::SetUnlockedLevelCount"))
                (setf (slot-value (slot-value _layer 'f_selector) 'f_unlocked) (JR.i32 (jm_adjusted_2 this (slot-value (slot-value _layer 'f_selector) 'f_unlocked) 1)))
                nil)
                ((or (equal jswitch "LevelSelector::LevelSelector::SetStarsFromArray"))
                (setf _starPath (jm_structurePath_1 this (jm_p_1 this 1)))
                (setf _stars (jm_get_2 (JR.lexicalField this 'f_variables) (jm_owner_1 this _starPath) _starPath))
                (if (vectorp _stars)
                    (progn
                    (jm_setStars_1 (slot-value _layer 'f_selector) _stars)))
                nil)
                ((or (equal jswitch "LevelSelector::LevelSelector::GoToPageOfLevel"))
                (jm_goToLevel_1 (slot-value _layer 'f_selector) (JR.i32 (jm_n_1 this 1)))
                nil)
                ((or (equal jswitch "SetZOrder") (equal jswitch "ChangePlan"))
                (setf _operandZ (jm_n_1 this 2))
                (setf (slot-value (slot-value _layer 'f_gdObject) 'f_zOrder) (JR.i32 (if (equal "+" (jm_p_1 this 1)) (+ (coerce (slot-value (slot-value _layer 'f_gdObject) 'f_zOrder) 'double-float) _operandZ) (if (equal "-" (jm_p_1 this 1)) (- (coerce (slot-value (slot-value _layer 'f_gdObject) 'f_zOrder) 'double-float) _operandZ) _operandZ))))
                (if (equal "=" (jm_p_1 this 1))
                    (progn
                    (setf (slot-value (slot-value _layer 'f_gdObject) 'f_zOrder) (JR.i32 (+ (slot-value (slot-value _layer 'f_gdObject) 'f_zOrder) (slot-value (slot-value _layer 'f_gdObject) 'f_placementDepthBase))))))
                (if (/= (jm_getZP_0 _layer) (slot-value (slot-value _layer 'f_gdObject) 'f_zOrder))
                    (progn
                    (jm_moveDXYZ_3 _layer 0 0 (JR.i32 (- (slot-value (slot-value _layer 'f_gdObject) 'f_zOrder) (jm_getZP_0 _layer))))
                    (jm_updateDepth_1 (JR.lexicalField this 'f_state) _layer)))
                nil)
                ((or (equal jswitch "Health::Health::Hit"))
                (setf _hitArgs (vector (JR.lexicalField this 'f_healthDefaults) _layer (jm_p_1 this 1) (jm_n_1 this 2) (jm_p_1 this 3) (jm_p_1 this 4)))
                (jm_processExtensionParams_4 (jm_get_1 (JR.lexicalField this 'f_behaviorExpressions) (JR.lexicalField this 'f_type)) _hitArgs (JR.tagArray "I" (JR.newArray 0 6)) (JR.tagArray "J" (JR.newArray 0 6)) (JR.tagArray "F" (JR.newArray 0.0f0 6)))
                nil)
                ((or (equal jswitch "Health::Health::SetHealth"))
                (setf _healthArgs (vector "" _layer (jm_p_1 this 1) (jm_n_1 this 2)))
                (jm_processExtensionParams_4 (jm_get_1 (JR.lexicalField this 'f_behaviorExpressions) (JR.lexicalField this 'f_type)) _healthArgs (JR.tagArray "I" (JR.newArray 0 4)) (JR.tagArray "J" (JR.newArray 0 4)) (JR.tagArray "F" (JR.newArray 0.0f0 4)))
                nil)
                ((or (equal jswitch "Turret::Turret::MoveClockwise"))
                (jm_moveClockwise_0 (jm_turret_1 (slot-value _layer 'f_gdObject) (jm_p_1 this 1)))
                nil)
                ((or (equal jswitch "Turret::Turret::MoveCounterClockwise"))
                (jm_moveCounterClockwise_0 (jm_turret_1 (slot-value _layer 'f_gdObject) (jm_p_1 this 1)))
                nil)
                ((or (equal jswitch "Turret::Turret::MoveToward"))
                (jm_moveToward_4 (jm_turret_1 (slot-value _layer 'f_gdObject) (jm_p_1 this 1)) (slot-value _layer 'f_gdObject) (jm_n_1 this 2) (jm_n_1 this 3) (jm_n_1 this 4))
                nil)
                ((or (equal jswitch "Turret::Turret::SetAimingAngleToward"))
                (jm_aimToward_3 (jm_turret_1 (slot-value _layer 'f_gdObject) (jm_p_1 this 1)) _layer (jm_n_1 this 2) (jm_n_1 this 3))
                nil)
                ((or (equal jswitch "Turret::Turret::SetAimingAngle"))
                (jm_aim_2 (jm_turret_1 (slot-value _layer 'f_gdObject) (jm_p_1 this 1)) _layer (jm_n_1 this 2))
                nil)
                ((or (equal jswitch "PutAroundObject"))
                (progn
                    (setf _centers (ArrayList.jnew_0))
                    (jm_collect_2 this (jm_p_1 this 1) _centers)
                    (if (jm_isEmpty_0 _centers)
                        (progn
                        nil))
                    (setf _pivot (slot-value (jm_sourceLayer_1 this _centers) 'f_gdObject))
                    (setf _radius (jm_n_1 this 2))
                    (setf _bearing (JR.toRadians (jm_n_1 this 3)))
                    (jm_setPosition_3 _layer (JR.i32 (- (JR.i32 (JR.round (+ (coerce (jm_CenterX_0 _pivot) 'double-float) (* _radius (cos _bearing))))) (JR.idiv (slot-value (slot-value _layer 'f_gdObject) 'f_width) 2))) (JR.i32 (- (JR.i32 (JR.round (+ (coerce (jm_CenterY_0 _pivot) 'double-float) (* _radius (sin _bearing))))) (JR.idiv (slot-value (slot-value _layer 'f_gdObject) 'f_height) 2))) (jm_getZP_0 _layer))
                    (jm_updateGDObject_1 _layer 0)
                    nil))
                ((or (equal jswitch "PutAroundPosition"))
                (progn
                    (setf _radius (jm_n_1 this 3))
                    (setf _bearing (JR.toRadians (jm_n_1 this 4)))
                    (jm_setPosition_3 _layer (JR.i32 (- (JR.i32 (JR.round (+ (jm_n_1 this 1) (* _radius (cos _bearing))))) (JR.idiv (slot-value (slot-value _layer 'f_gdObject) 'f_width) 2))) (JR.i32 (- (JR.i32 (JR.round (+ (jm_n_1 this 2) (* _radius (sin _bearing))))) (JR.idiv (slot-value (slot-value _layer 'f_gdObject) 'f_height) 2))) (jm_getZP_0 _layer))
                    (jm_updateGDObject_1 _layer 0)
                    nil))
                ((or (equal jswitch "MagneticEffect::MagneticEffect::StopAttraction"))
                (jm_remove_1 (slot-value (JR.lexicalField this 'f_state) 'f_attracted) _layer)
                nil)
                ((or (equal jswitch "MagneticEffect::MagneticEffect::Attraction"))
                (setf _magnets (ArrayList.jnew_0))
                (jm_collect_2 this (jm_p_1 this 2) _magnets)
                (if (jm_isEmpty_0 _magnets)
                    (progn
                    nil))
                (setf _magnet (jm_sourceLayer_1 this _magnets))
                (setf _magneticX (coerce (JR.i32 (- (jm_CenterX_0 (slot-value _magnet 'f_gdObject)) (jm_CenterX_0 (slot-value _layer 'f_gdObject)))) 'double-float))
                (setf _magneticY (coerce (JR.i32 (- (jm_CenterY_0 (slot-value _magnet 'f_gdObject)) (jm_CenterY_0 (slot-value _layer 'f_gdObject)))) 'double-float))
                (setf _separation (JR.hypot _magneticX _magneticY))
                (if (< _separation (jm_n_1 this 3))
                    (progn
                    (jm_put_2 (slot-value (JR.lexicalField this 'f_state) 'f_attracted) _layer t)))
                (if (jm_containsKey_1 (slot-value (JR.lexicalField this 'f_state) 'f_attracted) _layer)
                    (progn
                    (if (or (= _separation 0.0d0) (GDInstruction.jm_intersects_2 _layer _magnet))
                        (progn
                        (jm_stop_1 (slot-value (JR.lexicalField this 'f_state) 'f_eventForces) _layer))
                        (progn
                        (setf _speed (jm_n_1 this 4))
                        (if (Double.jm_isFinite_1 _speed)
                            (progn
                            (jm_impulse_4 (slot-value (JR.lexicalField this 'f_state) 'f_eventForces) _layer (JR.toDegrees (atan _magneticY _magneticX)) _speed (slot-value (slot-value (JR.lexicalField this 'f_util) 'f_globalsGameTickTimeDelayHelper) 'f_timeDelta))))))
                    (if (and (and (not (equal "yes" (jm_p_1 this 5))) (not (Boolean.jm_parseBoolean_1 (jm_p_1 this 5)))) (>= _separation (jm_n_1 this 3)))
                        (progn
                        (jm_remove_1 (slot-value (JR.lexicalField this 'f_state) 'f_attracted) _layer)))))
                nil)
                ((or (equal jswitch "RectangleMovement::RectangleMovement::ToogleClockwise"))
                (jm_toggle_0 (slot-value _layer 'f_rectanglePath))
                nil)
                ((or (equal jswitch "RectangleMovement::RectangleMovement::TeleportToCorner"))
                (jm_corner_1 (slot-value _layer 'f_rectanglePath) (jm_s_1 this 2))
                nil)
                ((or (equal jswitch "RectangleMovement::RectangleMovement::SetLeft") (equal jswitch "RectangleMovement::RectangleMovement::SetRight") (equal jswitch "RectangleMovement::RectangleMovement::SetTop") (equal jswitch "RectangleMovement::RectangleMovement::SetBottom") (equal jswitch "RectangleMovement::RectangleMovement::SetHorizontalEdgeDuration") (equal jswitch "RectangleMovement::RectangleMovement::SetVerticalEdgeDuration"))
                (jm_set_2 (slot-value _layer 'f_rectanglePath) (JR.substring (JR.lexicalField this 'f_type) (JR.i32 (+ (JR.lastIndexOf (JR.lexicalField this 'f_type) (char-code #\:)) 1))) (jm_n_1 this 2))
                nil)
                ((or (equal jswitch "CurvedMovement::SpeedPathMovement::SetPath"))
                (jm_assign_3 (slot-value (JR.lexicalField this 'f_state) 'f_curves) _layer (jm_s_1 this 2) (or (equal "yes" (jm_p_1 this 4)) (equal "true" (jm_p_1 this 4))))
                nil)
                ((or (equal jswitch "CurvedMovement::SpeedPathMovement::SetPositionOnPath"))
                (jm_position_2 (slot-value (JR.lexicalField this 'f_state) 'f_curves) _layer (jm_n_1 this 3))
                nil)
                ((or (equal jswitch "CurvedMovement::SpeedPathMovement::AccelarateAt"))
                (jm_accelerate_3 (slot-value (JR.lexicalField this 'f_state) 'f_curves) _layer (jm_n_1 this 2) (jm_n_1 this 3))
                nil)
                ((or (equal jswitch "TourneVers") (equal jswitch "AddForceTowardObject") (equal jswitch "AddForceVers"))
                (setf _destinations (ArrayList.jnew_0))
                (jm_collect_2 this (jm_p_1 this 1) _destinations)
                (if (jm_isEmpty_0 _destinations)
                    (progn
                    nil))
                (setf _target (slot-value (jm_get_1 _destinations 0) 'f_gdObject))
                (setf _heading (JR.toDegrees (atan (JR.i32 (- (jm_CenterY_0 _target) (jm_CenterY_0 (slot-value _layer 'f_gdObject)))) (JR.i32 (- (jm_CenterX_0 _target) (jm_CenterX_0 (slot-value _layer 'f_gdObject)))))))
                (if (equal "TourneVers" (JR.lexicalField this 'f_type))
                    (progn
                    (if (or (/= (jm_CenterX_0 _target) (jm_CenterX_0 (slot-value _layer 'f_gdObject))) (/= (jm_CenterY_0 _target) (jm_CenterY_0 (slot-value _layer 'f_gdObject))))
                        (progn
                        (jm_setAngle_2 (slot-value _layer 'f_gdObject) (JR.i16 (JR.round _heading)) _layer)))
                    nil))
                (if (= (jm_n_1 this 3) 0.0d0)
                    (progn
                    (jm_impulse_4 (slot-value (JR.lexicalField this 'f_state) 'f_eventForces) _layer _heading (jm_n_1 this 2) (slot-value (slot-value (JR.lexicalField this 'f_util) 'f_globalsGameTickTimeDelayHelper) 'f_timeDelta)))
                    (if (and (equal (JR.lexicalField this 'f_type) "AddForceTowardObject") (equal "1" (jm_p_1 this 3)))
                    (progn
                    (jm_add_3 (slot-value (JR.lexicalField this 'f_state) 'f_eventForces) _layer _heading (jm_n_1 this 2)))
                    (progn
                    (jm_AddForceUsingPolarCoordinates_3 _layer _heading (jm_n_1 this 2) (jm_n_1 this 3)))))
                nil)
                ((or (equal jswitch "AddForceAL"))
                (if (and (or (or (JR.lexicalField this 'f_accumulatedForce) (JR.lexicalField this 'f_createdOrbitTarget)) (JR.contains (jm_p_1 this 2) ".Value(")) (/= (jm_n_1 this 3) 0.0d0))
                    (progn
                    (jm_add_3 (slot-value (JR.lexicalField this 'f_state) 'f_eventForces) _layer (jm_n_1 this 1) (jm_n_1 this 2)))
                    (if (and (= (jm_n_1 this 3) 0.0d0) (not (JR.contains (jm_p_1 this 1) "LinearVelocityAngle(")))
                    (progn
                    (jm_impulse_4 (slot-value (JR.lexicalField this 'f_state) 'f_eventForces) _layer (jm_n_1 this 1) (jm_n_1 this 2) (slot-value (slot-value (JR.lexicalField this 'f_util) 'f_globalsGameTickTimeDelayHelper) 'f_timeDelta)))
                    (progn
                    (jm_AddForceUsingPolarCoordinates_3 _layer (if (JR.contains (jm_p_1 this 1) "LinearVelocityAngle(") (jm_linearVelocityAngle_0 _layer) (jm_n_1 this 1)) (jm_n_1 this 2) (jm_n_1 this 3)))))
                nil)
                ((or (equal jswitch "AddForceXY"))
                (setf _forceX (jm_n_1 this 1))
                (setf _forceY (jm_n_1 this 2))
                (if (equal "1" (jm_p_1 this 3))
                    (progn
                    (jm_setVelocity_3 (slot-value (JR.lexicalField this 'f_state) 'f_eventForces) _layer _forceX _forceY))
                    (progn
                    (jm_impulseXY_5 (slot-value (JR.lexicalField this 'f_state) 'f_eventForces) _layer _forceX _forceY (slot-value (slot-value (JR.lexicalField this 'f_util) 'f_globalsGameTickTimeDelayHelper) 'f_timeDelta) (jm_frameIndex_0 (JR.lexicalField this 'f_state)))))
                nil)
                ((or (equal jswitch "Delete"))
                (if (JR.lexicalField this 'f_unlinkOnDelete)
                    (progn
                    (GDInstruction.jm_unlinkAll_1 _layer)))
                (jm_forgetStroke_1 (JR.lexicalField this 'f_state) _layer)
                (jm_remove_1 (slot-value (JR.lexicalField this 'f_state) 'f_flock) _layer)
                (jm_setDestroyed_1 _layer t)
                nil)
                ((or (equal jswitch "PauseObjectTimer") (equal jswitch "UnPauseObjectTimer"))
                (jm_pauseObjectTimer_3 (JR.lexicalField this 'f_state) _layer (jm_s_1 this 1) (equal "PauseObjectTimer" (JR.lexicalField this 'f_type)))
                nil)
                ((or (equal jswitch "RemoveObjectTimer"))
                (jm_removeObjectTimer_2 (JR.lexicalField this 'f_state) _layer (jm_s_1 this 1))
                nil)
                ((or (equal jswitch "ResetObjectTimer"))
                (jm_resetObjectTimer_2 (JR.lexicalField this 'f_state) _layer (jm_s_1 this 1))
                nil)
                ((or (equal jswitch "DrawPathfinding::DrawPathfinding::DrawPathfinding"))
                (setf (slot-value _layer 'f_pathOverlay) (slot-value (JR.lexicalField this 'f_state) 'f_paths))
                nil)
                ((or (equal jswitch "PathfindingBehavior::MaxSpeed"))
                (jm_setSpeedLimit_2 (slot-value (JR.lexicalField this 'f_state) 'f_paths) _layer (jm_adjusted_2 this (jm_limit_1 (slot-value (JR.lexicalField this 'f_state) 'f_paths) _layer) 2))
                nil)
                ((or (equal jswitch "CharacterMovement::ChooseAnimationDirection"))
                (setf _walking (jm_moving_1 (slot-value (JR.lexicalField this 'f_state) 'f_topDown) _layer))
                (setf _navigating (and (jm_enabled_2 (JR.lexicalField this 'f_state) _layer (jm_p_1 this 2)) (> (jm_distanceSquared_1 (slot-value (JR.lexicalField this 'f_state) 'f_navigation) _layer) 9)))
                (jm_enableBehavior_3 (JR.lexicalField this 'f_state) _layer (jm_p_1 this 4) _walking)
                (jm_enableBehavior_3 (JR.lexicalField this 'f_state) _layer (jm_p_1 this 5) _navigating)
                (if (and (and (not _walking) (not _navigating)) (jm_setAnimation_1 (slot-value _layer 'f_gdObject) (jm_getAnimation_1 (slot-value _layer 'f_gdObject) "Idle")))
                    (progn
                    (jm_resetAnimation_0 _layer)))
                nil)
                ((or (equal jswitch "NavMeshPathfinding::MoveTo"))
                (if (jm_enabled_2 (JR.lexicalField this 'f_state) _layer (jm_p_1 this 1))
                    (progn
                    (jm_destination_3 (slot-value (JR.lexicalField this 'f_state) 'f_navigation) _layer (JR.i32 (JR.round (jm_n_1 this 2))) (JR.i32 (JR.round (jm_n_1 this 3))))))
                nil)
                ((or (equal jswitch "PathfindingBehavior::SetDestination"))
                (jm_destination_3 (slot-value (JR.lexicalField this 'f_state) 'f_paths) _layer (JR.i32 (jm_n_1 this 3)) (JR.i32 (jm_n_1 this 4)))
                nil)
                ((or (equal jswitch "MultitouchJoystick::MultitouchJoystick::ActivateJoystick"))
                (if (not (jm_isEmpty_0 (JR.lexicalField this 'f_creationBindings)))
                    (progn
                    (jm_activateJoystick_2 (JR.lexicalField this 'f_state) _layer (jm_get_1 (JR.lexicalField this 'f_creationBindings) 0))))
                nil)
                ((or (equal jswitch "RotateTowardAngle"))
                (setf _fromAngle (coerce (jm_Angle_0 (slot-value _layer 'f_gdObject)) 'double-float))
                (setf _angleDistance (JR.IEEEremainder (- (jm_n_1 this 1) _fromAngle) 360))
                (setf _turnLimit (if (= (jm_n_1 this 2) 0.0d0) 180 (* (abs (jm_n_1 this 2)) (jm_TimeDelta_0 (JR.lexicalField this 'f_util)))))
                (jm_setAngle_2 (slot-value _layer 'f_gdObject) (JR.i16 (JR.round (+ _fromAngle (max (- _turnLimit) (min _turnLimit _angleDistance))))) _layer)
                nil)
                ((or (equal jswitch "TiledUnitsBar::TiledUnitsBar::SetValue"))
                (jm_setUnits_1 _layer (jm_n_1 this 2))
                nil)
                ((or (equal jswitch "TiledSpriteObject::XOffset"))
                (setf (slot-value _layer 'f_textureOffsetX) (jm_adjusted_2 this (slot-value _layer 'f_textureOffsetX) 1))
                nil)
                ((or (equal jswitch "TiledSpriteObject::YOffset"))
                (setf (slot-value _layer 'f_textureOffsetY) (jm_adjusted_2 this (slot-value _layer 'f_textureOffsetY) 1))
                nil)
                ((or (equal jswitch "SeparateFromObjects"))
                (setf _barriers (ArrayList.jnew_0))
                (jm_collect_2 this (jm_p_1 this 1) _barriers)
                (let* ((jitems _barriers) (jcursor (unless (vectorp jitems) (jm_iterator_0 jitems))) (joffset 0))
                (block jbreak (loop while (if jcursor (jm_hasNext_0 jcursor) (< joffset (length jitems))) do (let ((_barrier (if jcursor (jm_next_0 jcursor) (prog1 (aref jitems joffset) (incf joffset)))))
                        (block jcontinue
                    (if (and (not (eq _barrier _layer)) (not (jm_isDestroyed_0 _barrier)))
                        (progn
                        (if (jm_containsObstacle_1 (slot-value (JR.lexicalField this 'f_state) 'f_navigation) _barrier)
                            (progn
                            (jm_useNavigationCollision_1 (slot-value (JR.lexicalField this 'f_state) 'f_topDown) _layer))
                            (progn
                            (jm_separate_2 (slot-value (JR.lexicalField this 'f_state) 'f_topDown) _layer _barrier))))))))))
                nil)
                ((or (equal jswitch "AddForceTowardPosition"))
                (setf _aimX (- (jm_n_1 this 1) (coerce (jm_CenterX_0 (slot-value _layer 'f_gdObject)) 'double-float)))
                (setf _aimY (- (jm_n_1 this 2) (coerce (jm_CenterY_0 (slot-value _layer 'f_gdObject)) 'double-float)))
                (if (or (/= _aimX 0.0d0) (/= _aimY 0.0d0))
                    (progn
                    (setf _targetHeading (JR.toDegrees (atan _aimY _aimX)))
                    (if (equal "1" (jm_p_1 this 4))
                        (progn
                        (jm_add_3 (slot-value (JR.lexicalField this 'f_state) 'f_eventForces) _layer _targetHeading (jm_n_1 this 3)))
                        (progn
                        (jm_impulse_4 (slot-value (JR.lexicalField this 'f_state) 'f_eventForces) _layer _targetHeading (jm_n_1 this 3) (slot-value (slot-value (JR.lexicalField this 'f_util) 'f_globalsGameTickTimeDelayHelper) 'f_timeDelta))))))
                nil)
                ((or (equal jswitch "TourneVersPos") (equal jswitch "RotateTowardPosition"))
                (setf _dx (- (- (jm_n_1 this 1) (coerce (jm_X_0 (slot-value _layer 'f_gdObject)) 'double-float)) (* (slot-value (slot-value _layer 'f_gdObject) 'f_width) 0.5d0)))
                (setf _dy (- (- (jm_n_1 this 2) (coerce (jm_Y_0 (slot-value _layer 'f_gdObject)) 'double-float)) (* (slot-value (slot-value _layer 'f_gdObject) 'f_height) 0.5d0)))
                (if (or (/= _dx 0.0d0) (/= _dy 0.0d0))
                    (progn
                    (setf _destination (JR.toDegrees (atan _dy _dx)))
                    (setf _speed (abs (jm_n_1 this 3)))
                    (setf _limit (if (= _speed 0.0d0) 180 (* _speed (jm_TimeDelta_0 (JR.lexicalField this 'f_util)))))
                    (setf _rotation (JR.IEEEremainder (JR.i32 (- _destination (jm_Angle_0 (slot-value _layer 'f_gdObject)))) 360))
                    (setf _angle (JR.i32 (+ (jm_Angle_0 (slot-value _layer 'f_gdObject)) (max (- _limit) (min _limit _rotation)))))
                    (jm_setAngle_2 (slot-value _layer 'f_gdObject) (JR.i16 (JR.round _angle)) _layer)))
                nil)
                ((or (equal jswitch "SpriteToggleSwitch::SpriteToggleSwitch::SetChecked"))
                (setf _setting (if (and (> (length (JR.lexicalField this 'f_parameters)) 2) (not (= (length (jm_p_1 this 2)) 0))) (jm_p_1 this 2) (jm_p_1 this 1)))
                (jm_setSwitch_2 (JR.lexicalField this 'f_state) _layer (or (JR.equalsIgnoreCase "yes" _setting) (Boolean.jm_parseBoolean_1 _setting)))
                nil)
                ((or (equal jswitch "DraggablePhysics::DraggablePhysics::SetMouseButton"))
                (jm_dragButton_2 (jm_physics_0 (JR.lexicalField this 'f_state)) _layer (jm_s_1 this 3))
                nil)
                ((or (equal jswitch "DraggablePhysics::DraggablePhysics::ReleaseDrag"))
                (jm_release_1 (jm_physics_0 (JR.lexicalField this 'f_state)) _layer)
                nil)
                ((or (equal jswitch "DraggablePhysics::DraggablePhysics::SetMaxForce") (equal jswitch "DraggablePhysics::DraggablePhysics::SetFrequency") (equal jswitch "DraggablePhysics::DraggablePhysics::SetDamping"))
                (jm_dragSetting_3 (jm_physics_0 (JR.lexicalField this 'f_state)) _layer (JR.substring (JR.lexicalField this 'f_type) (JR.i32 (+ (JR.lastIndexOf (JR.lexicalField this 'f_type) "::") 2))) (jm_n_1 this 3))
                nil)
                ((or (equal jswitch "FaceForward::FaceForward::SetRotationSpeed"))
                (jm_set_3 (JR.lexicalField this 'f_variables) (slot-value _layer 'f_gdObject) (JR.concat (JR.concat "__behavior." (JR.str (jm_p_1 this 1))) ".RotationSpeed") (jm_n_1 this 2))
                nil)
                ((or (equal jswitch "PanelSpriteSlider::PanelSpriteSlider::SetValue"))
                (jm_set_2 (slot-value (JR.lexicalField this 'f_state) 'f_panelControls) _layer (jm_n_1 this 2))
                nil)
                ((or (equal jswitch "PanelSpriteSlider::PanelSpriteSlider::Activate"))
                (jm_enableBehavior_3 (JR.lexicalField this 'f_state) _layer "PanelSpriteSlider" (or (or (equal "yes" (jm_p_1 this 1)) (equal "oui" (jm_p_1 this 1))) (Boolean.jm_parseBoolean_1 (jm_p_1 this 1))))
                nil)
                ((or (equal jswitch "Checkbox::Checkbox::SetChecked"))
                (jm_setChecked_1 (jm_control_0 _layer) (jm_copySetting_1 this 2))
                nil)
                ((or (equal jswitch "DraggableSliderControl::DraggableSliderControl::SetValue"))
                (setf _inputValue (min (jm_n_1 this 2) (jm_getOrDefault_2 (slot-value (JR.lexicalField this 'f_state) 'f_sliderMaximum) _layer (Double.jstatic_MAX_VALUE))))
                (jm_put_2 (slot-value (JR.lexicalField this 'f_state) 'f_sliderValues) _layer _inputValue)
                (if (jm_hasViewControl_1 (JR.lexicalField this 'f_state) _layer)
                    (progn
                    (jm_setValue_1 (jm_control_0 _layer) _inputValue)))
                nil)
                ((or (equal jswitch "DraggableSliderControl::DraggableSliderControl::SetValueMax"))
                (progn
                    (setf _maximum (jm_n_1 this 2))
                    (jm_put_2 (slot-value (JR.lexicalField this 'f_state) 'f_sliderMaximum) _layer _maximum)
                    (jm_put_2 (slot-value (JR.lexicalField this 'f_state) 'f_sliderValues) _layer (min _maximum (jm_getOrDefault_2 (slot-value (JR.lexicalField this 'f_state) 'f_sliderValues) _layer 0.0d0)))
                    (if (jm_hasViewControl_1 (JR.lexicalField this 'f_state) _layer)
                        (progn
                        (jm_setMaximum_1 (jm_control_0 _layer) _maximum)))
                    nil))
                ((or (equal jswitch "BitmapText::SetTint"))
                (jm_setTint_1 (slot-value _layer 'f_bitmapText) (GDInstruction.jm_tintColor_1 (jm_s_1 this 1)))
                nil)
                ((or (equal jswitch "BitmapText::BitmapTextObject::SetText"))
                (jm_setText_1 (slot-value _layer 'f_bitmapText) (JR.concat (JR.str (if (equal "+" (jm_p_1 this 1)) (jm_text_0 (slot-value _layer 'f_bitmapText)) "")) (JR.str (jm_s_1 this 2))))
                nil)
                ((or (equal jswitch "BehaviorRemapper::RemapForPlatformer::SetCustom"))
                (jm_mapControls_6 (slot-value (JR.lexicalField this 'f_state) 'f_platforms) _layer (jm_p_1 this 2) (jm_p_1 this 3) (jm_p_1 this 4) (jm_p_1 this 5) (jm_p_1 this 6))
                nil)
                ((or (equal jswitch "Recolorizer::SpriteRecolorizer::Recolorize") (equal jswitch "Recolorizer::PanelSpriteRecolorizer::Recolorize") (equal jswitch "Recolorizer::TiledSpriteRecolorizer::Recolorize"))
                (jm_recolor_1 this _layer)
                nil)
                ((or (equal jswitch "Recolorizer::SpriteRecolorizer::ResetColor") (equal jswitch "Recolorizer::PanelSpriteRecolorizer::ResetColor") (equal jswitch "Recolorizer::TiledSpriteRecolorizer::ResetColor"))
                (setf (slot-value _layer 'f_recolorizer) (GDRecolorizer.jstatic_EMPTY))
                nil)
                ((or (equal jswitch "ChangeColor"))
                (setf _tint (if (JR.contains (jm_p_1 this 1) "RandomColor::") (logior (JR.i32 #xff000000) (jm_Random_1 (JR.lexicalField this 'f_util) #xffffff)) (GDInstruction.jm_tintColor_1 (jm_s_1 this 1))))
                (setf (slot-value (slot-value _layer 'f_gdObject) 'f_basicColor) (jm_createTint_1 (JR.lexicalField this 'f_util) _tint))
                (jm_setBasicColor_1 _layer (slot-value (slot-value _layer 'f_gdObject) 'f_basicColor))
                nil)
                ((or (equal jswitch "ResizableCapability::ResizableBehavior::SetWidth") (equal jswitch "ResizableCapability::ResizableBehavior::SetHeight"))
                (setf _changeWidth (JR.endsWith (JR.lexicalField this 'f_type) "::SetWidth"))
                (setf _dimension (max 0 (JR.i32 (JR.round (jm_adjusted_2 this (if _changeWidth (slot-value (slot-value _layer 'f_gdObject) 'f_width) (slot-value (slot-value _layer 'f_gdObject) 'f_height)) 2)))))
                (jm_updateSize_2 (slot-value _layer 'f_gdObject) (if _changeWidth _dimension (slot-value (slot-value _layer 'f_gdObject) 'f_width)) (if _changeWidth (slot-value (slot-value _layer 'f_gdObject) 'f_height) _dimension))
                (jm_updateSize_0 _layer)
                nil)
                ((or (equal jswitch "TiledSpriteObject::Width"))
                (jm_updateSize_2 (slot-value _layer 'f_gdObject) (max 0 (JR.i32 (JR.round (jm_adjusted_2 this (slot-value (slot-value _layer 'f_gdObject) 'f_width) 1)))) (slot-value (slot-value _layer 'f_gdObject) 'f_height))
                (jm_updateSize_0 _layer)
                nil)
                ((or (equal jswitch "OpacityCapability::OpacityBehavior::SetValue") (equal jswitch "TiledSpriteObject::SetOpacity") (equal jswitch "PanelSpriteButton::PanelSpriteButton::SetOpacity") (equal jswitch "BitmapText::BitmapTextObject::SetOpacity") (equal jswitch "Opacity"))
                (setf _operatorIndex (if (equal (JR.lexicalField this 'f_type) "OpacityCapability::OpacityBehavior::SetValue") 2 1))
                (setf _value (jm_n_1 this (JR.i32 (+ _operatorIndex 1))))
                (setf _opacity 0.0d0)
                (let ((jswitch (jm_p_1 this _operatorIndex)))
                    (cond
                        ((or (equal jswitch "+"))
                        (setf _opacity (+ (slot-value (slot-value _layer 'f_gdObject) 'f_opacity) _value))
                        nil)
                        ((or (equal jswitch "-"))
                        (setf _opacity (- (slot-value (slot-value _layer 'f_gdObject) 'f_opacity) _value))
                        nil)
                        ((or (equal jswitch "*"))
                        (setf _opacity (* (slot-value (slot-value _layer 'f_gdObject) 'f_opacity) _value))
                        nil)
                        ((or (equal jswitch "/"))
                        (setf _opacity (if (= _value 0.0d0) (slot-value (slot-value _layer 'f_gdObject) 'f_opacity) (/ (slot-value (slot-value _layer 'f_gdObject) 'f_opacity) _value)))
                        nil)
                        (t
                        (setf _opacity _value))))
                (setf (slot-value (slot-value _layer 'f_gdObject) 'f_opacity) (coerce (max 0 (min 255 _opacity)) 'single-float))
                (jm_updateGDObject_1 _layer (slot-value (slot-value (JR.lexicalField this 'f_util) 'f_globalsGameTickTimeDelayHelper) 'f_timeDelta))
                nil)
                ((or (equal jswitch "ScalableCapability::ScalableBehavior::SetValue"))
                (setf _scale (coerce (jm_adjusted_2 this (slot-value (slot-value _layer 'f_gdObject) 'f_scaleX) 2) 'single-float))
                (setf (slot-value (slot-value _layer 'f_gdObject) 'f_scaleX) _scale)
                (setf (slot-value (slot-value _layer 'f_gdObject) 'f_scaleY) _scale)
                (jm_setScalable_0 _layer)
                (jm_updateGDObject_1 _layer (slot-value (slot-value (JR.lexicalField this 'f_util) 'f_globalsGameTickTimeDelayHelper) 'f_timeDelta))
                nil)
                ((or (equal jswitch "Rotate"))
                (jm_rotate_2 (slot-value (JR.lexicalField this 'f_state) 'f_eventForces) _layer (* (jm_n_1 this 1) (jm_TimeDelta_0 (JR.lexicalField this 'f_util))))
                nil)
                ((or (equal jswitch "ChangeDirection") (equal jswitch "SetAngle"))
                (setf _delta (jm_n_1 this 2))
                (setf _previous (jm_Angle_0 (slot-value _layer 'f_gdObject)))
                (jm_setAngle_2 (slot-value _layer 'f_gdObject) (JR.i16 (JR.d2i (if (equal "+" (jm_p_1 this 1)) (+ (coerce _previous 'double-float) _delta) (if (equal "-" (jm_p_1 this 1)) (- (coerce _previous 'double-float) _delta) _delta)))) _layer)
                nil)
                ((or (equal jswitch "Arreter") (equal jswitch "ClearForces"))
                (jm_stop_1 (slot-value (JR.lexicalField this 'f_state) 'f_eventForces) _layer)
                nil)
                ((or (equal jswitch "SetStringObjectVariable"))
                (setf _prefix (if (and (equal "+" (jm_p_1 this 2)) (jm_has_2 (JR.lexicalField this 'f_variables) (slot-value _layer 'f_gdObject) (jm_p_1 this 1))) (JR.toString (jm_get_2 (JR.lexicalField this 'f_variables) (slot-value _layer 'f_gdObject) (jm_p_1 this 1))) ""))
                (jm_set_3 (JR.lexicalField this 'f_variables) (slot-value _layer 'f_gdObject) (jm_p_1 this 1) (JR.concat _prefix (JR.str (jm_s_1 this 3))))
                nil)
                ((or (equal jswitch "CancellableDraggable::CancellableDraggable::CancelLastDragging") (equal jswitch "CancellableDraggable::CancellableDraggable::CancelLastDraggingS"))
                (if (or (= (jm_size_0 (JR.lexicalField this 'f_selection)) 1) (jm_dropped_1 (JR.lexicalField this 'f_state) _layer))
                    (progn
                    (setf _milliseconds (* (jm_n_1 this 2) (coerce (if (JR.endsWith (JR.lexicalField this 'f_type) "DraggingS") 1000 1) 'double-float)))
                    (jm_cancelDrag_3 (JR.lexicalField this 'f_state) _layer (JR.round _milliseconds) (jm_s_1 this 3))))
                nil)
                ((or (equal jswitch "Sticker::Sticker::Unstick"))
                (jm_unstick_1 (JR.lexicalField this 'f_state) _layer)
                nil)
                ((or (equal jswitch "Sticker::Sticker::Stick"))
                (setf _bases (ArrayList.jnew_0))
                (jm_collect_2 this (jm_p_1 this 2) _bases)
                (if (not (jm_isEmpty_0 _bases))
                    (progn
                    (setf _base (jm_sourceLayer_1 this _bases))
                    (if (and (> (length (JR.lexicalField this 'f_instanceFilters)) 0) (> (jm_size_0 _bases) 1))
                        (progn
                        (let* ((jitems _bases) (jcursor (unless (vectorp jitems) (jm_iterator_0 jitems))) (joffset 0))
                        (block jbreak (loop while (if jcursor (jm_hasNext_0 jcursor) (< joffset (length jitems))) do (let ((_candidate (if jcursor (jm_next_0 jcursor) (prog1 (aref jitems joffset) (incf joffset)))))
                                (block jcontinue
                            (if (GDInstruction.jm_intersects_2 _layer _candidate)
                                (progn
                                (setf _base _candidate)
                                nil)))))))))
                    (jm_stick_2 (JR.lexicalField this 'f_state) _layer _base)))
                nil)
                ((or (equal jswitch "SetObjectVariableAsBoolean") (equal jswitch "SetBooleanObjectVariable"))
                (if (JR.equalsIgnoreCase "Toggle" (jm_p_1 this 2))
                    (progn
                    (jm_toggle_2 this (slot-value _layer 'f_gdObject) (jm_p_1 this 1)))
                    (progn
                    (jm_set_3 (JR.lexicalField this 'f_variables) (slot-value _layer 'f_gdObject) (jm_p_1 this 1) (or (Boolean.jm_parseBoolean_1 (jm_p_1 this 2)) (equal "yes" (jm_p_1 this 2))))))
                nil)
                ((or (equal jswitch "ToggleObjectVariableAsBoolean"))
                (jm_toggle_2 this (slot-value _layer 'f_gdObject) (jm_p_1 this 1))
                nil)
                ((or (equal jswitch "PushStringToObjectVariable"))
                (jm_pushString_3 (JR.lexicalField this 'f_variables) (slot-value _layer 'f_gdObject) (jm_p_1 this 1) (jm_s_1 this 2))
                nil)
                ((or (equal jswitch "ObjectVariableRemoveAt"))
                (jm_resize_5 (JR.lexicalField this 'f_variables) (slot-value _layer 'f_gdObject) (jm_p_1 this 1) (JR.i32 (jm_n_1 this 2)) 0 nil)
                nil)
                ((or (equal jswitch "PushNumberToObjectVariable"))
                (jm_resize_5 (JR.lexicalField this 'f_variables) (slot-value _layer 'f_gdObject) (jm_p_1 this 1) 0 (jm_n_1 this 2) t)
                nil)
                (t
                (setf _effect (jm_s_1 this 1))
                (if (not (jm_hasEffect_1 (slot-value _layer 'f_gdObject) _effect))
                    (progn
                    (return-from jreturn)))
                (setf _effects (jm_effects_1 (JR.lexicalField this 'f_state) _layer))
                (if (equal (JR.lexicalField this 'f_type) "EnableEffect")
                    (progn
                    (jm_put_2 _effects _effect (JR.boolean (or (equal "yes" (jm_p_1 this 2)) (equal "oui" (jm_p_1 this 2))))))
                    (progn
                    (jm_put_2 _effects (JR.concat (JR.concat _effect "/") (JR.str (jm_s_1 this 2))) (if (equal (JR.lexicalField this 'f_type) "SetEffectDoubleParameter") (JR.float (jm_n_1 this 3)) (jm_s_1 this 3)))))
                (jm_applyEffectColor_3 this _layer _effect _effects)))))))

    
(defun GDInstruction.jm_tintColor_1 (_color)
  (declare (ignorable _color))
  (let (_first _last)
  (declare (ignorable _first _last))
    (block jreturn
        (if (and (= (length _color) 7) (JR.startsWith _color "#"))
            (progn
            (return-from jreturn (logior (JR.i32 #xff000000) (Integer.jm_parseInt_2 (JR.substring _color 1) 16)))))
        (setf _first (JR.indexOf _color (char-code #\;)))
        (setf _last (JR.lastIndexOf _color (char-code #\;)))
        (if (or (< _first 1) (<= _last _first))
            (progn
            (JR.throw (JR.newException "NumberFormatException" _color))))
        (return-from jreturn (jm_getARGB_4 (BasicColorUtil.jm_getInstance_0) 255 (Integer.jm_parseInt_1 (JR.trim (JR.substring _color 0 _first))) (Integer.jm_parseInt_1 (JR.trim (JR.substring _color (JR.i32 (+ _first 1)) _last))) (Integer.jm_parseInt_1 (JR.trim (JR.substring _color (JR.i32 (+ _last 1))))))))))

    
(unless (fboundp 'jm_applyEffectColor_3) (defgeneric jm_applyEffectColor_3 (this p1 p2 p3)))
(defmethod jm_applyEffectColor_3 ((this GDInstruction) _layer _effect _effects)
  (declare (ignorable this _layer _effect _effects))
  (let (_color _argb)
  (declare (ignorable _color _argb))
    (block jreturn
        (setf _color (jm_getOrDefault_2 _effects (JR.concat _effect "/color") ""))
        (if (equal "false" (jm_get_1 _effects _effect))
            (progn
            (if (and (equal _effect (jm_get_1 _effects "/activeColor")) (jm_containsKey_1 (slot-value (JR.lexicalField this 'f_state) 'f_originalColors) _layer))
                (progn
                (setf (slot-value (slot-value _layer 'f_gdObject) 'f_basicColor) (jm_remove_1 (slot-value (JR.lexicalField this 'f_state) 'f_originalColors) _layer))
                (jm_setBasicColor_1 _layer (slot-value (slot-value _layer 'f_gdObject) 'f_basicColor))
                (jm_remove_1 _effects "/activeColor")))
            (return-from jreturn)))
        (if (= (length _color) 0)
            (progn
            (return-from jreturn)))
        (setf _argb 0)
        (handler-case (progn
            (setf _argb (GDInstruction.jm_tintColor_1 _color))) (error (jcaught) (cond
 ((JR.catchMatches jcaught (quote (NumberFormatException ))) (let ((_invalidColor (JR.caught jcaught))) (declare (ignorable _invalidColor))
            (return-from jreturn))) (t (error jcaught)))))
        (if (not (jm_containsKey_1 (slot-value (JR.lexicalField this 'f_state) 'f_originalColors) _layer))
            (progn
            (jm_put_2 (slot-value (JR.lexicalField this 'f_state) 'f_originalColors) _layer (slot-value (slot-value _layer 'f_gdObject) 'f_basicColor))))
        (jm_put_2 _effects "/activeColor" _effect)
        (setf (slot-value (slot-value _layer 'f_gdObject) 'f_basicColor) (jm_getAndOrCreate_1 (SmallBasicColorCacheFactory.jm_getInstance_0) _argb))
        (jm_setBasicColor_1 _layer (slot-value (slot-value _layer 'f_gdObject) 'f_basicColor)))))

    
(defun GDInstruction.jm_clamp_4 (_offset _min _max _size)
  (declare (ignorable _offset _min _max _size))
  (let ()
    (block jreturn
        (if (< (JR.i32 (- _max _min)) _size)
            (progn
            (return-from jreturn (JR.i32 (+ _min (JR.idiv (JR.i32 (- (JR.i32 (- _max _min)) _size)) 2))))))
        (return-from jreturn (max _min (min _offset (JR.i32 (- _max _size))))))))

    
(unless (fboundp 'jm_expressionProperty_2) (defgeneric jm_expressionProperty_2 (this p1 p2)))
(defmethod jm_expressionProperty_2 ((this GDInstruction) _anyType _name)
  (declare (ignorable this _anyType _name))
  (when (and _anyType (next-method-p) (find-class 'GDObject nil) (not (typep _anyType 'GDObject))) (return-from jm_expressionProperty_2 (call-next-method)))
  (let ()
    (block jreturn
        (if (or (or (equal "ClampCamera" (JR.lexicalField this 'f_type)) (equal "SetCameraCenterX" (JR.lexicalField this 'f_type))) (equal "SetCameraCenterY" (JR.lexicalField this 'f_type)))
            (progn
            (if (equal "X" _name)
                (progn
                (return-from jreturn (coerce (JR.i32 (- (JR.i32 (+ (jm_X_0 _anyType) (jm_cameraLeft_1 (JR.lexicalField this 'f_state) (slot-value _anyType 'f_gdLayerName)))) (jm_projectedOrigin_2 (JR.lexicalField this 'f_state) (slot-value _anyType 'f_gdLayerName) t))) 'double-float))))
            (if (equal "Y" _name)
                (progn
                (return-from jreturn (coerce (JR.i32 (- (JR.i32 (+ (jm_Y_0 _anyType) (jm_cameraTop_1 (JR.lexicalField this 'f_state) (slot-value _anyType 'f_gdLayerName)))) (jm_projectedOrigin_2 (JR.lexicalField this 'f_state) (slot-value _anyType 'f_gdLayerName) nil))) 'double-float))))))
        (return-from jreturn (JR.superCall (quote GDInstructionOperands) (function jm_expressionProperty_2) this _anyType _name)))))

    
(unless (fboundp 'jm_pickedViewLayer_0) (defgeneric jm_pickedViewLayer_0 (this)))
(defmethod jm_pickedViewLayer_0 ((this GDInstruction))
  (declare (ignorable this))
  (let (_layer)
  (declare (ignorable _layer))
    (block jreturn
        (let* ((jitems (JR.lexicalField this 'f_context)) (jcursor (unless (vectorp jitems) (jm_iterator_0 jitems))) (joffset 0))
        (block jbreak (loop while (if jcursor (jm_hasNext_0 jcursor) (< joffset (length jitems))) do (let ((_layer (if jcursor (jm_next_0 jcursor) (prog1 (aref jitems joffset) (incf joffset)))))
                (block jcontinue
            (if (and (not (null _layer)) (jm_contains_1 (JR.lexicalField this 'f_selection) _layer))
                (progn
                (return-from jreturn _layer))))))))
        (return-from jreturn (jm_get_1 (JR.lexicalField this 'f_selection) 0)))))

    
(unless (fboundp 'jm_clampCamera_0) (defgeneric jm_clampCamera_0 (this)))
(defmethod jm_clampCamera_0 ((this GDInstruction))
  (declare (ignorable this))
  (let (_name _width _height _zoom _visibleWidth _visibleHeight _dx _dy _left _top _right _bottom)
  (declare (ignorable _name _width _height _zoom _visibleWidth _visibleHeight _dx _dy _left _top _right _bottom))
    (block jreturn
        (setf _name (jm_s_1 this 5))
        (setf _width (jm_SceneWindowWidth_0 (JR.lexicalField this 'f_util)))
        (setf _height (jm_SceneWindowHeight_0 (JR.lexicalField this 'f_util)))
        (setf _zoom (jm_cameraZoom_1 (JR.lexicalField this 'f_state) _name))
        (setf _visibleWidth (max 1 (JR.i32 (JR.round (/ (coerce _width 'double-float) _zoom)))))
        (setf _visibleHeight (max 1 (JR.i32 (JR.round (/ (coerce _height 'double-float) _zoom)))))
        (setf _dx (JR.idiv (JR.i32 (- _width _visibleWidth)) 2))
        (setf _dy (JR.idiv (JR.i32 (- _height _visibleHeight)) 2))
        (setf _left (JR.i32 (- (JR.i32 (jm_n_1 this 1)) _dx)))
        (setf _top (JR.i32 (- (JR.i32 (jm_n_1 this 2)) _dy)))
        (setf _right (JR.i32 (- (JR.i32 (jm_n_1 this 3)) _dx)))
        (setf _bottom (JR.i32 (- (JR.i32 (jm_n_1 this 4)) _dy)))
        (jm_limitFollow_7 (JR.lexicalField this 'f_state) _name _left _top _right _bottom _visibleWidth _visibleHeight)
        (jm_setCameraOrigin_3 this _name (GDInstruction.jm_clamp_4 (jm_cameraLeft_1 (JR.lexicalField this 'f_state) _name) _left _right _visibleWidth) (GDInstruction.jm_clamp_4 (jm_cameraTop_1 (JR.lexicalField this 'f_state) _name) _top _bottom _visibleHeight)))))

    
(unless (fboundp 'jm_moveCamera_1) (defgeneric jm_moveCamera_1 (this p1)))
(defmethod jm_moveCamera_1 ((this GDInstruction) _horizontal)
  (declare (ignorable this _horizontal))
  (let (_name _left _top _halfSize _center _operand _next)
  (declare (ignorable _name _left _top _halfSize _center _operand _next))
    (block jreturn
        (setf _name (jm_s_1 this 3))
        (setf _left (jm_cameraLeft_1 (JR.lexicalField this 'f_state) _name))
        (setf _top (jm_cameraTop_1 (JR.lexicalField this 'f_state) _name))
        (setf _halfSize (JR.idiv (if _horizontal (jm_SceneWindowWidth_0 (JR.lexicalField this 'f_util)) (jm_SceneWindowHeight_0 (JR.lexicalField this 'f_util))) 2))
        (setf _center (JR.i32 (+ (if _horizontal _left _top) _halfSize)))
        (setf _operand (jm_n_1 this 2))
        (setf _next 0)
        (let ((jswitch (jm_p_1 this 1)))
            (cond
                ((or (equal jswitch "+"))
                (setf _next (JR.i32 (+ (coerce _center 'double-float) _operand)))
                nil)
                ((or (equal jswitch "-"))
                (setf _next (JR.i32 (- (coerce _center 'double-float) _operand)))
                nil)
                ((or (equal jswitch "*"))
                (setf _next (JR.i32 (* (coerce _center 'double-float) _operand)))
                nil)
                ((or (equal jswitch "/"))
                (if (= _operand 0.0d0)
                    (progn
                    (return-from jreturn nil)))
                (setf _next (JR.i32 (/ (coerce _center 'double-float) _operand)))
                nil)
                ((or (equal jswitch "=") (equal jswitch ""))
                (setf _next (JR.i32 _operand))
                nil)
                (t
                (JR.throw (JR.newException "IllegalArgumentException" (JR.concat "Camera operator " (JR.str (jm_p_1 this 1))))))))
        (if (JR.lexicalField this 'f_roomView)
            (progn
            (jm_centerWorldView_3 (JR.lexicalField this 'f_state) _name (if _horizontal (JR.i32 (- _next _halfSize)) _left) (if _horizontal _top (JR.i32 (- _next _halfSize)))))
            (progn
            (jm_setCameraOrigin_3 this _name (if _horizontal (JR.i32 (- _next _halfSize)) _left) (if _horizontal _top (JR.i32 (- _next _halfSize))))))
        (return-from jreturn t))))

    
(unless (fboundp 'jm_setCameraOrigin_3) (defgeneric jm_setCameraOrigin_3 (this p1 p2 p3)))
(defmethod jm_setCameraOrigin_3 ((this GDInstruction) _name _nextX _nextY)
  (declare (ignorable this _name _nextX _nextY))
  (let (_deltaX _deltaY _manager _layer _i)
  (declare (ignorable _deltaX _deltaY _manager _layer _i))
    (block jreturn
        (if (or (jm_hasPhysics_0 (JR.lexicalField this 'f_state)) (jm_hasBodies_0 (slot-value (JR.lexicalField this 'f_state) 'f_platforms)))
            (progn
            (jm_centerWorldView_3 (JR.lexicalField this 'f_state) _name _nextX _nextY)
            (return-from jreturn)))
        (setf _deltaX (JR.i32 (- (jm_cameraLeft_1 (JR.lexicalField this 'f_state) _name) _nextX)))
        (setf _deltaY (JR.i32 (- (jm_cameraTop_1 (JR.lexicalField this 'f_state) _name) _nextY)))
        (if (and (= _deltaX 0) (= _deltaY 0))
            (progn
            (return-from jreturn)))
        (setf _manager (slot-value (JR.lexicalField this 'f_state) 'f_layerManager))
        (if (not (null _manager))
            (progn
            (progn
                (setf _i 0)
                (block jbreak (loop while (< _i (jm_getSize_0 _manager)) do
                    (block jcontinue
                (if (typep (jm_getLayerAt_1 _manager _i) 'GDGameLayer)
                    (progn
                    (setf _layer (jm_getLayerAt_1 _manager _i))
                    (if (equal _name (slot-value (slot-value _layer 'f_gdObject) 'f_gdLayerName))
                        (progn
                        (jm_setPosition_3 _layer (JR.i32 (+ (jm_getXP_0 _layer) _deltaX)) (JR.i32 (+ (jm_getYP_0 _layer) _deltaY)) (jm_getZP_0 _layer))
                        (jm_updateGDObject_1 _layer (slot-value (slot-value (JR.lexicalField this 'f_util) 'f_globalsGameTickTimeDelayHelper) 'f_timeDelta)))))))
                    (setf _i (JR.i32 (+ _i 1))))))))
        (jm_put_2 (slot-value (JR.lexicalField this 'f_state) 'f_cameraX) _name _nextX)
        (jm_put_2 (slot-value (JR.lexicalField this 'f_state) 'f_cameraY) _name _nextY))))

    
(defun GDInstruction.jm_hit_9 (_x _y _dx _dy _left _top _right _bottom _far)
  (declare (ignorable _x _y _dx _dy _left _top _right _bottom _far))
  (let (_enter _exit)
  (declare (ignorable _enter _exit))
    (block jreturn
        (setf _enter 0.0d0)
        (setf _exit 1.0d0)
        (if (= _dx 0.0d0)
            (progn
            (if (or (< _x _left) (> _x _right))
                (progn
                (return-from jreturn (Double.jstatic_NaN)))))
            (progn
            (setf _enter (max _enter (/ (- (if (> _dx 0.0d0) _left _right) _x) _dx)))
            (setf _exit (min _exit (/ (- (if (> _dx 0.0d0) _right _left) _x) _dx)))))
        (if (= _dy 0.0d0)
            (progn
            (if (or (< _y _top) (> _y _bottom))
                (progn
                (return-from jreturn (Double.jstatic_NaN)))))
            (progn
            (setf _enter (max _enter (/ (- (if (> _dy 0.0d0) _top _bottom) _y) _dy)))
            (setf _exit (min _exit (/ (- (if (> _dy 0.0d0) _bottom _top) _y) _dy)))))
        (return-from jreturn (if (> _enter _exit) (Double.jstatic_NaN) (if _far _exit _enter))))))

    
(defun GDInstruction.jm_boxHit_8 (_state _distance _left _top _right _bottom _z _depth)
  (declare (ignorable _state _distance _left _top _right _bottom _z _depth))
  (let (_dx _dy _entry _exit _dz)
  (declare (ignorable _dx _dy _entry _exit _dz))
    (block jreturn
        (setf _dx (* (slot-value _state 'f_rayDX) _distance))
        (setf _dy (* (slot-value _state 'f_rayDY) _distance))
        (setf _entry (GDInstruction.jm_hit_9 (slot-value _state 'f_rayX) (slot-value _state 'f_rayY) _dx _dy _left _top _right _bottom nil))
        (setf _exit (GDInstruction.jm_hit_9 (slot-value _state 'f_rayX) (slot-value _state 'f_rayY) _dx _dy _left _top _right _bottom t))
        (setf _dz (* (slot-value _state 'f_rayDZ) _distance))
        (if (= _dz 0.0d0)
            (progn
            (if (or (< (slot-value _state 'f_rayZ) _z) (> (slot-value _state 'f_rayZ) (+ _z _depth)))
                (progn
                (return-from jreturn (Double.jstatic_NaN)))))
            (progn
            (setf _entry (max _entry (/ (- (if (> _dz 0.0d0) _z (+ _z _depth)) (slot-value _state 'f_rayZ)) _dz)))
            (setf _exit (min _exit (/ (- (if (> _dz 0.0d0) (+ _z _depth) _z) (slot-value _state 'f_rayZ)) _dz)))))
        (return-from jreturn (if (<= _entry _exit) (* _entry _distance) (Double.jstatic_NaN))))))

    
(unless (fboundp 'jm_castViewRay_1) (defgeneric jm_castViewRay_1 (this p1)))
(defmethod jm_castViewRay_1 ((this GDInstruction) _picked)
  (declare (ignorable this _picked))
  (let (_range _best _nearest _layer _anyType _z _depth _hit _index)
  (declare (ignorable _range _best _nearest _layer _anyType _z _depth _hit _index))
    (block jreturn
        (if (not (slot-value (JR.lexicalField this 'f_state) 'f_hasViewRay))
            (progn
            (JR.throw (JR.newException "IllegalStateException" "Camera view ray unavailable"))))
        (setf _range (jm_n_1 this 2))
        (if (not (> _range 0.0d0))
            (progn
            (return-from jreturn nil)))
        (jm_collect_2 this (jm_p_1 this 1) (JR.lexicalField this 'f_selection))
        (setf _best (JR.i32 (- 1)))
        (setf _nearest (Double.jstatic_POSITIVE_INFINITY))
        (progn
            (setf _index 0)
            (block jbreak (loop while (< _index (jm_size_0 (JR.lexicalField this 'f_selection))) do
                (block jcontinue
            (setf _layer (jm_get_1 (JR.lexicalField this 'f_selection) _index))
            (if (jm_isDestroyed_0 _layer)
                (progn
                (return-from jcontinue)))
            (setf _anyType (slot-value _layer 'f_gdObject))
            (if (not (jm_has_2 (JR.lexicalField this 'f_variables) _anyType "ProjectionDepth"))
                (progn
                (return-from jcontinue)))
            (setf _z (jm_doubleValue_0 (jm_get_2 (JR.lexicalField this 'f_variables) _anyType "ProjectionZ")))
            (setf _depth (jm_doubleValue_0 (jm_get_2 (JR.lexicalField this 'f_variables) _anyType "ProjectionDepth")))
            (setf _hit (GDInstruction.jm_boxHit_8 (JR.lexicalField this 'f_state) _range (jm_X_0 _anyType) (jm_Y_0 _anyType) (jm_X2_0 _anyType) (jm_Y2_0 _anyType) _z _depth))
            (if (< _hit _nearest)
                (progn
                (setf _nearest _hit)
                (setf _best _index))))
                (setf _index (JR.i32 (+ _index 1))))))
        (if (< _best 0)
            (progn
            (return-from jreturn nil)))
        (setf (slot-value (JR.lexicalField this 'f_state) 'f_intersectionX) (+ (slot-value (JR.lexicalField this 'f_state) 'f_rayX) (* _nearest (slot-value (JR.lexicalField this 'f_state) 'f_rayDX))))
        (setf (slot-value (JR.lexicalField this 'f_state) 'f_intersectionY) (+ (slot-value (JR.lexicalField this 'f_state) 'f_rayY) (* _nearest (slot-value (JR.lexicalField this 'f_state) 'f_rayDY))))
        (jm_pick_2 this _picked (jm_get_1 (JR.lexicalField this 'f_selection) _best))
        (return-from jreturn t))))

    
(unless (fboundp 'jm_withRayMask_3) (defgeneric jm_withRayMask_3 (this p1 p2 p3)))
(defmethod jm_withRayMask_3 ((this GDInstruction) _name _animation _polygons)
  (declare (ignorable this _name _animation _polygons))
  (let (_masks)
  (declare (ignorable _masks))
    (block jreturn
        (setf _masks (JR.newArray nil (JR.i32 (+ (length (JR.lexicalField this 'f_rayMasks)) 1))))
        (JR.arraycopy (JR.lexicalField this 'f_rayMasks) 0 _masks 0 (length (JR.lexicalField this 'f_rayMasks)))
        (setf (aref _masks (length (JR.lexicalField this 'f_rayMasks))) (let ((*JR.enclosingInstance* this)) (GDInstruction_RayMask.jnew_3 _name _animation _polygons)))
        (setf (JR.lexicalField this 'f_rayMasks) _masks)
        (return-from jreturn this))))

    
(defun GDInstruction.jm_hitPolygon_6 (_points _x _y _dx _dy _far)
  (declare (ignorable _points _x _y _dx _dy _far))
  (let (_best _next _edgeX _edgeY _cross _px _py _t _u _i)
  (declare (ignorable _best _next _edgeX _edgeY _cross _px _py _t _u _i))
    (block jreturn
        (setf _best (Double.jstatic_NaN))
        (progn
            (setf _i 0)
            (block jbreak (loop while (< _i (length _points)) do
                (block jcontinue
            (setf _next (rem (JR.i32 (+ _i 2)) (length _points)))
            (setf _edgeX (- (aref _points _next) (aref _points _i)))
            (setf _edgeY (- (aref _points (JR.i32 (+ _next 1))) (aref _points (JR.i32 (+ _i 1)))))
            (setf _cross (- (* _dx _edgeY) (* _dy _edgeX)))
            (if (< (abs _cross) 1d-10)
                (progn
                (return-from jcontinue)))
            (setf _px (- (aref _points _i) _x))
            (setf _py (- (aref _points (JR.i32 (+ _i 1))) _y))
            (setf _t (/ (- (* _px _edgeY) (* _py _edgeX)) _cross))
            (setf _u (/ (- (* _px _dy) (* _py _dx)) _cross))
            (if (or (or (or (< _u 0.0d0) (> _u 1.0d0)) (< _t 0.0d0)) (> _t 1.0d0))
                (progn
                (return-from jcontinue)))
            (if (or (Double.jm_isNaN_1 _best) (if _far (> _t _best) (< _t _best)))
                (progn
                (setf _best _t))))
                (setf _i (JR.i32 (+ _i 2))))))
        (return-from jreturn _best))))

    
(unless (fboundp 'jm_spriteHit_6) (defgeneric jm_spriteHit_6 (this p1 p2 p3 p4 p5 p6)))
(defmethod jm_spriteHit_6 ((this GDInstruction) _anyType _x _y _dx _dy _far)
  (declare (ignorable this _anyType _x _y _dx _dy _far))
  (let (_originX _originY _best _t _polygon _mask)
  (declare (ignorable _originX _originY _best _t _polygon _mask))
    (block jreturn
        (let* ((jitems (JR.lexicalField this 'f_rayMasks)) (jcursor (unless (vectorp jitems) (jm_iterator_0 jitems))) (joffset 0))
        (block jbreak (loop while (if jcursor (jm_hasNext_0 jcursor) (< joffset (length jitems))) do (let ((_mask (if jcursor (jm_next_0 jcursor) (prog1 (aref jitems joffset) (incf joffset)))))
                (block jcontinue
            (if (or (not (jm_equals_1 (slot-value _mask 'f_name) (slot-value _anyType 'f_name))) (not (eq (slot-value _mask 'f_animation) (slot-value _anyType 'f_animation))))
                (progn
                (return-from jcontinue)))
            (if (or (= (slot-value _anyType 'f_scaleX) 0.0f0) (= (slot-value _anyType 'f_scaleY) 0.0f0))
                (progn
                (return-from jreturn (Double.jstatic_NaN))))
            (setf _originX (coerce (if (< (slot-value _anyType 'f_scaleX) 0.0f0) (jm_X2_0 _anyType) (jm_X_0 _anyType)) 'double-float))
            (setf _originY (coerce (if (< (slot-value _anyType 'f_scaleY) 0.0f0) (jm_Y2_0 _anyType) (jm_Y_0 _anyType)) 'double-float))
            (setf _best (Double.jstatic_NaN))
            (let* ((jitems (slot-value _mask 'f_polygons)) (jcursor (unless (vectorp jitems) (jm_iterator_0 jitems))) (joffset 0))
            (block jbreak (loop while (if jcursor (jm_hasNext_0 jcursor) (< joffset (length jitems))) do (let ((_polygon (if jcursor (jm_next_0 jcursor) (prog1 (aref jitems joffset) (incf joffset)))))
                    (block jcontinue
                (setf _t (GDInstruction.jm_hitPolygon_6 _polygon (/ (- _x _originX) (coerce (slot-value _anyType 'f_scaleX) 'double-float)) (/ (- _y _originY) (coerce (slot-value _anyType 'f_scaleY) 'double-float)) (/ _dx (coerce (slot-value _anyType 'f_scaleX) 'double-float)) (/ _dy (coerce (slot-value _anyType 'f_scaleY) 'double-float)) _far))
                (if (or (Double.jm_isNaN_1 _best) (if _far (> _t _best) (< _t _best)))
                    (progn
                    (setf _best _t))))))))
            (return-from jreturn _best))))))
        (return-from jreturn (GDInstruction.jm_hit_9 _x _y _dx _dy (jm_X_0 _anyType) (jm_Y_0 _anyType) (jm_X2_0 _anyType) (jm_Y2_0 _anyType) _far)))))

    
(unless (fboundp 'jm_raycast_1) (defgeneric jm_raycast_1 (this p1)))
(defmethod jm_raycast_1 ((this GDInstruction) _picked)
  (declare (ignorable this _picked))
  (let (_x _y _polar _first _second _dx _dy _far _best _found _anyType _radians _cos _sin _ox _oy _fraction _i _hits _target)
  (declare (ignorable _x _y _polar _first _second _dx _dy _far _best _found _anyType _radians _cos _sin _ox _oy _fraction _i _hits _target))
    (block jreturn
        (setf _x (jm_n_1 this 1))
        (setf _y (jm_n_1 this 2))
        (setf _polar (equal (JR.lexicalField this 'f_type) "Raycast"))
        (setf _first (jm_n_1 this 3))
        (setf _second (jm_n_1 this 4))
        (setf _dx (if _polar (* (cos (JR.toRadians _first)) _second) (- _first _x)))
        (setf _dy (if _polar (* (sin (JR.toRadians _first)) _second) (- _second _y)))
        (setf _far (JR.lexicalField this 'f_inverted))
        (setf _best (coerce (if _far (JR.i32 (- 1)) 2) 'double-float))
        (setf _found (JR.i32 (- 1)))
        (progn
            (setf _i 0)
            (block jbreak (loop while (< _i (jm_size_0 (JR.lexicalField this 'f_selection))) do
                (block jcontinue
            (setf _anyType (slot-value (jm_get_1 (JR.lexicalField this 'f_selection) _i) 'f_gdObject))
            (setf _radians (JR.toRadians (if _polar (jm_Angle_0 _anyType) 0)))
            (setf _cos (cos _radians))
            (setf _sin (sin _radians))
            (setf _ox (JR.i32 (- (+ _x (* (JR.lexicalField this 'f_originX) (abs (slot-value _anyType 'f_scaleX)))) (jm_CenterX_0 _anyType))))
            (setf _oy (JR.i32 (- (+ _y (* (JR.lexicalField this 'f_originY) (abs (slot-value _anyType 'f_scaleY)))) (jm_CenterY_0 _anyType))))
            (setf _fraction (jm_spriteHit_6 this _anyType (+ (+ (coerce (jm_CenterX_0 _anyType) 'double-float) (* _ox _cos)) (* _oy _sin)) (- (+ (coerce (jm_CenterY_0 _anyType) 'double-float) (* _oy _cos)) (* _ox _sin)) (+ (* _dx _cos) (* _dy _sin)) (- (* _dy _cos) (* _dx _sin)) _far))
            (if (if _far (>= _fraction _best) (<= _fraction _best))
                (progn
                (setf _best _fraction)
                (setf _found _i))))
                (setf _i (JR.i32 (+ _i 1))))))
        (if (< _found 0)
            (progn
            (return-from jreturn nil)))
        (jm_set_3 (JR.lexicalField this 'f_variables) (JR.lexicalField this 'f_scene) (jm_p_1 this 5) (+ _x (* _best _dx)))
        (jm_set_3 (JR.lexicalField this 'f_variables) (JR.lexicalField this 'f_scene) (jm_p_1 this 6) (+ _y (* _best _dy)))
        (if (>= (JR.lexicalField this 'f_resultNode) 0)
            (progn
            (setf _hits (jm_picks_1 (JR.lexicalField this 'f_state) (JR.lexicalField this 'f_resultNode)))
            (let* ((jitems (JR.lexicalField this 'f_selection)) (jcursor (unless (vectorp jitems) (jm_iterator_0 jitems))) (joffset 0))
            (block jbreak (loop while (if jcursor (jm_hasNext_0 jcursor) (< joffset (length jitems))) do (let ((_target (if jcursor (jm_next_0 jcursor) (prog1 (aref jitems joffset) (incf joffset)))))
                    (block jcontinue
                (jm_consider_1 _hits _target))))))
            (jm_include_1 _hits (jm_get_1 (JR.lexicalField this 'f_selection) _found))))
        (jm_pick_2 this _picked (jm_get_1 (JR.lexicalField this 'f_selection) _found))
        (return-from jreturn t))))
(JR.inheritStatics "GDInstruction" "GDInstructionOperands")


(JR.classPackage "GDInstruction" "org.allbinary.game.canvas")

(defclass JAnonymous_org_allbinary_game_canvas_GDInstruction_1 (Runnable) ((jcallbacks :initform #())))
(JR.defmethod jm_run_0 ((this JAnonymous_org_allbinary_game_canvas_GDInstruction_1)) (funcall (aref (slot-value this 'jcallbacks) 0) this))

