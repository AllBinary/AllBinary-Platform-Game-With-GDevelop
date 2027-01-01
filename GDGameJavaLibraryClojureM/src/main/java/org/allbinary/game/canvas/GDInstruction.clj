;; Generated Code Do Not Modify
;; package org.allbinary.game.canvas

;; One generated instruction. Parameter indices follow the original JSON, including code-only slots. 
(ns GDInstruction)

(JR/register 'GDInstruction 'GDInstructionOperands '[])

(def jsv_NO_PICK (atom nil))
(def jsv_NO_ORBIT (atom nil))
(def jsv_NO_RECOLOR_IMAGES (atom nil))
(def jsv_NO_RECOLOR_NAMES (atom nil))
(def jsv_NO_SAVE_BINDINGS (atom nil))
(def jsv_NO_TESTER_CONTROLS (atom nil))
(def jsv_NO_DEFAULTS (atom nil))
(def jsv_NO_HEALTH_DEFAULTS (atom nil))
(def jsv_NO_CONTACT (atom nil))
(def jsv_BOMB_CELL (atom 0))
(def jsv_BOMB_CLEARANCE (atom 0))
(def jsv_BOMB_DEPTH (atom 0))
(def jsv_NO_MASKS (atom nil))
(def jclinit-state (atom 0))
(declare jclinit)
(defn jstatic_NO_PICK [] (JR/ensure-init jclinit-state jclinit) @jsv_NO_PICK)
(defn jstatic_set_NO_PICK [v] (JR/ensure-init jclinit-state jclinit) (reset! jsv_NO_PICK v))
(defn jstatic_NO_ORBIT [] (JR/ensure-init jclinit-state jclinit) @jsv_NO_ORBIT)
(defn jstatic_set_NO_ORBIT [v] (JR/ensure-init jclinit-state jclinit) (reset! jsv_NO_ORBIT v))
(defn jstatic_NO_RECOLOR_IMAGES [] (JR/ensure-init jclinit-state jclinit) @jsv_NO_RECOLOR_IMAGES)
(defn jstatic_set_NO_RECOLOR_IMAGES [v] (JR/ensure-init jclinit-state jclinit) (reset! jsv_NO_RECOLOR_IMAGES v))
(defn jstatic_NO_RECOLOR_NAMES [] (JR/ensure-init jclinit-state jclinit) @jsv_NO_RECOLOR_NAMES)
(defn jstatic_set_NO_RECOLOR_NAMES [v] (JR/ensure-init jclinit-state jclinit) (reset! jsv_NO_RECOLOR_NAMES v))
(defn jstatic_NO_SAVE_BINDINGS [] (JR/ensure-init jclinit-state jclinit) @jsv_NO_SAVE_BINDINGS)
(defn jstatic_set_NO_SAVE_BINDINGS [v] (JR/ensure-init jclinit-state jclinit) (reset! jsv_NO_SAVE_BINDINGS v))
(defn jstatic_NO_TESTER_CONTROLS [] (JR/ensure-init jclinit-state jclinit) @jsv_NO_TESTER_CONTROLS)
(defn jstatic_set_NO_TESTER_CONTROLS [v] (JR/ensure-init jclinit-state jclinit) (reset! jsv_NO_TESTER_CONTROLS v))
(defn jstatic_NO_DEFAULTS [] (JR/ensure-init jclinit-state jclinit) @jsv_NO_DEFAULTS)
(defn jstatic_set_NO_DEFAULTS [v] (JR/ensure-init jclinit-state jclinit) (reset! jsv_NO_DEFAULTS v))
(defn jstatic_NO_HEALTH_DEFAULTS [] (JR/ensure-init jclinit-state jclinit) @jsv_NO_HEALTH_DEFAULTS)
(defn jstatic_set_NO_HEALTH_DEFAULTS [v] (JR/ensure-init jclinit-state jclinit) (reset! jsv_NO_HEALTH_DEFAULTS v))
(defn jstatic_NO_CONTACT [] (JR/ensure-init jclinit-state jclinit) @jsv_NO_CONTACT)
(defn jstatic_set_NO_CONTACT [v] (JR/ensure-init jclinit-state jclinit) (reset! jsv_NO_CONTACT v))
(defn jstatic_BOMB_CELL [] (JR/ensure-init jclinit-state jclinit) @jsv_BOMB_CELL)
(defn jstatic_set_BOMB_CELL [v] (JR/ensure-init jclinit-state jclinit) (reset! jsv_BOMB_CELL v))
(defn jstatic_BOMB_CLEARANCE [] (JR/ensure-init jclinit-state jclinit) @jsv_BOMB_CLEARANCE)
(defn jstatic_set_BOMB_CLEARANCE [v] (JR/ensure-init jclinit-state jclinit) (reset! jsv_BOMB_CLEARANCE v))
(defn jstatic_BOMB_DEPTH [] (JR/ensure-init jclinit-state jclinit) @jsv_BOMB_DEPTH)
(defn jstatic_set_BOMB_DEPTH [v] (JR/ensure-init jclinit-state jclinit) (reset! jsv_BOMB_DEPTH v))
(defn jstatic_NO_MASKS [] (JR/ensure-init jclinit-state jclinit) @jsv_NO_MASKS)
(defn jstatic_set_NO_MASKS [v] (JR/ensure-init jclinit-state jclinit) (reset! jsv_NO_MASKS v))

(defn jclinit_p1 []
  (let [this nil]
    (reset! jsv_NO_PICK (JR/anew "Object" 1 0))
    (reset! jsv_NO_ORBIT (GDInstructionState_Orbit/jnew_0))
    (reset! jsv_NO_RECOLOR_IMAGES (JR/anew "Object" 2 0 0))
    (reset! jsv_NO_RECOLOR_NAMES (JR/anew "String" 2 0 0))
    (reset! jsv_NO_SAVE_BINDINGS (GDSceneSave_Definition/jnew_0))
    (reset! jsv_NO_TESTER_CONTROLS (JR/anew "String" 2 0 0))
    (reset! jsv_NO_DEFAULTS (JR/anew "String" 1 0))
    (reset! jsv_NO_HEALTH_DEFAULTS (JR/anew "String" 2 0 0))
    (reset! jsv_NO_CONTACT (JR/anew "DOUBLE" 1 0))
    (reset! jsv_BOMB_CELL 48)
    (reset! jsv_BOMB_CLEARANCE 59)
    (reset! jsv_BOMB_DEPTH 10)
    (reset! jsv_NO_MASKS (JR/anew "Object" 1 0))
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :type nil)
  (JR/fdefault this :parameters nil)
  (JR/fdefault this :inverted false)
  (JR/fdefault this :channels nil)
  (JR/fdefault this :seenSubmissions 0)
  (JR/fdefault this :creationBindings nil)
  (JR/fdefault this :orbitDefaults nil)
  (JR/fdefault this :namedObjects nil)
  (JR/fdefault this :dungeonImages nil)
  (JR/fdefault this :sliceImages nil)
  (JR/fdefault this :recolorImages nil)
  (JR/fdefault this :recolorNames nil)
  (JR/fdefault this :targetCollision 0)
  (JR/fdefault this :maskAnchorX 0.0)
  (JR/fdefault this :maskAnchorY 0.0)
  (JR/fdefault this :collisionContext nil)
  (JR/fdefault this :createSource nil)
  (JR/fdefault this :collisionActionOffset 0)
  (JR/fdefault this :choiceBounds nil)
  (JR/fdefault this :choiceName nil)
  (JR/fdefault this :selectionBoxes nil)
  (JR/fdefault this :boxColor 0)
  (JR/fdefault this :drawingStyle false)
  (JR/fdefault this :roomView false)
  (JR/fdefault this :initialMotionSetting 0.0)
  (JR/fdefault this :floodTiles nil)
  (JR/fdefault this :bubble nil)
  (JR/fdefault this :bubbleText nil)
  (JR/fdefault this :bubbleInitial nil)
  (JR/fdefault this :resultNode 0)
  (JR/fdefault this :saveBindings nil)
  (JR/fdefault this :sceneConditionArguments 0)
  (JR/fdefault this :noticeDistance 0.0)
  (JR/fdefault this :noticeSeconds 0.0)
  (JR/fdefault this :directoryResult nil)
  (JR/fdefault this :testerControls nil)
  (JR/fdefault this :testerWidth 0)
  (JR/fdefault this :testerHeight 0)
  (JR/fdefault this :testerSceneWidth 0)
  (JR/fdefault this :testerSceneHeight 0)
  (JR/fdefault this :absorptionSource 0)
  (JR/fdefault this :absorptionTarget 0)
  (JR/fdefault this :numberFilters nil)
  (JR/fdefault this :stringFilters nil)
  (JR/fdefault this :captionFilters nil)
  (JR/fdefault this :behaviorExpressions nil)
  (JR/fdefault this :behaviorAction false)
  (JR/fdefault this :behaviorDefaults nil)
  (JR/fdefault this :accumulatedForce false)
  (JR/fdefault this :healthDefaults nil)
  (JR/fdefault this :swipeSeconds 0.0)
  (JR/fdefault this :swipeDistance 0.0)
  (JR/fdefault this :pointerFilter false)
  (JR/fdefault this :buttonFilter nil)
  (JR/fdefault this :buttonInverted false)
  (JR/fdefault this :originX 0.0)
  (JR/fdefault this :originY 0.0)
  (JR/fdefault this :objectSlot 0)
  (JR/fdefault this :createdOrbitTarget false)
  (JR/fdefault this :fieldCellWidth 0)
  (JR/fdefault this :fieldCellHeight 0)
  (JR/fdefault this :newestStackMember false)
  (JR/fdefault this :platformCollisionSelection false)
  (JR/fdefault this :collisionSlot 0)
  (JR/fdefault this :iteratedCollisionTarget false)
  (JR/fdefault this :pairSelection false)
  (JR/fdefault this :movingPair false)
  (JR/fdefault this :pairFrame 0)
  (JR/fdefault this :previousPairX 0)
  (JR/fdefault this :previousPairY 0)
  (JR/fdefault this :unlinkOnDelete false)
  (JR/fdefault this :cameraPointer 0)
  (JR/fdefault this :previousPointerX 0)
  (JR/fdefault this :previousPointerY 0)
  (JR/fdefault this :distanceTargets false)
  (JR/fdefault this :spawnTarget nil)
  (JR/fdefault this :rayMasks nil)
    (JR/fset this :creationBindings (JR/jvm-new java.util.ArrayList))
    (JR/fset this :orbitDefaults (GDInstruction/jstatic_NO_ORBIT))
    (JR/fset this :namedObjects (JR/jvm-new java.util.HashMap))
    (JR/fset this :dungeonImages (JR/jvm-new java.util.HashMap))
    (JR/fset this :sliceImages (JR/jvm-new java.util.HashMap))
    (JR/fset this :recolorImages (GDInstruction/jstatic_NO_RECOLOR_IMAGES))
    (JR/fset this :recolorNames (GDInstruction/jstatic_NO_RECOLOR_NAMES))
    (JR/fset this :targetCollision (unchecked-int (unchecked-negate (JR/c2i 1))))
    (JR/fset this :collisionContext (GDInstruction/jstatic_NO_PICK))
    (JR/fset this :createSource (GDInstruction/jstatic_NO_PICK))
    (JR/fset this :collisionActionOffset (unchecked-int (unchecked-negate (JR/c2i 1))))
    (JR/fset this :choiceBounds (JR/anew "INT" 1 0))
    (JR/fset this :choiceName "")
    (JR/fset this :selectionBoxes (JR/anew "Object" 1 0))
    (JR/fset this :floodTiles (JR/anew "Object" 1 0))
    (JR/fset this :bubble (JR/sget 'GDChatBubble "NONE"))
    (JR/fset this :bubbleText (JR/anew "Object" 1 0))
    (JR/fset this :bubbleInitial (JR/anew "String" 1 0))
    (JR/fset this :resultNode (unchecked-int (unchecked-negate (JR/c2i 1))))
    (JR/fset this :saveBindings (GDInstruction/jstatic_NO_SAVE_BINDINGS))
    (JR/fset this :sceneConditionArguments (unchecked-int (unchecked-negate (JR/c2i 1))))
    (JR/fset this :directoryResult "")
    (JR/fset this :testerControls (GDInstruction/jstatic_NO_TESTER_CONTROLS))
    (JR/fset this :absorptionSource (unchecked-int (unchecked-negate (JR/c2i 1))))
    (JR/fset this :absorptionTarget (unchecked-int (unchecked-negate (JR/c2i 1))))
    (JR/fset this :numberFilters (JR/jvm-new java.util.ArrayList))
    (JR/fset this :stringFilters (JR/jvm-new java.util.ArrayList))
    (JR/fset this :captionFilters (JR/jvm-new java.util.ArrayList))
    (JR/fset this :behaviorExpressions (JR/jvm-new java.util.HashMap))
    (JR/fset this :behaviorDefaults (GDInstruction/jstatic_NO_DEFAULTS))
    (JR/fset this :healthDefaults (GDInstruction/jstatic_NO_HEALTH_DEFAULTS))
    (JR/fset this :buttonFilter "")
    (JR/fset this :objectSlot (unchecked-int (unchecked-negate (JR/c2i 1))))
    (JR/fset this :collisionSlot (unchecked-int (unchecked-negate (JR/c2i 1))))
    (JR/fset this :pairFrame (unchecked-int (unchecked-negate (JR/c2i 1))))
    (JR/fset this :cameraPointer (unchecked-int (unchecked-negate (JR/c2i 1))))
    (JR/fset this :spawnTarget (JR/anew "Object" 1 1))
    (JR/fset this :rayMasks (GDInstruction/jstatic_NO_MASKS))
  this)

    
(defn jinit_6 [this p_scene p_game p_channels p_type p_inverted p_parameters]
  (let [ l_scene p_scene l_game p_game l_channels p_channels l_type p_type l_inverted p_inverted l_parameters p_parameters]
        (GDInstructionOperands/jinit_2 this l_scene l_game) (jinitfields this)
        (JR/fset this :type l_type)
        (if (or (or (or (or (or (JR/sequals "DialogueTree::KeyPressed" l_type) (JR/sequals "DialogueTree::KeyReleased" l_type)) (JR/sequals "KeyFromTextPressed" l_type)) (JR/sequals "KeyFromTextReleased" l_type)) (JR/sequals "AnyKeyPressed" l_type)) (JR/sequals "AnyKeyReleased" l_type))
            (do
            (JR/scall 'GDGameInputProcessor :jm_registerLetterInput_1 l_scene)))
        (JR/fset this :inverted l_inverted)
        (JR/fset this :channels l_channels)
        (JR/fset this :parameters l_parameters))
  this)

(defn jnew_6 [p_scene p_game p_channels p_type p_inverted p_parameters ]
  (let [o (JR/alloc 'GDInstruction)] (jinit_6 o p_scene p_game p_channels p_type p_inverted p_parameters) o))

    
(defn jm_isSubmitted_1 [this p_layer]
  (let [ l_layer p_layer l_submissions (volatile! nil) l_submitted (volatile! nil)]
        (vreset! l_submissions (JR/invoke (JR/scall 'GDTextInputFocus :jm_getInstance_0) :jm_submissions_1 l_layer))
        (vreset! l_submitted (> @l_submissions (JR/fget this :seenSubmissions)))
        (JR/fset this :seenSubmissions @l_submissions)
        @l_submitted))
(JR/signature 'GDInstruction :jm_isSubmitted_1 "Lorg/allbinary/game/layer/GDGameLayer;" 'jm_isSubmitted_1)

    
(defn jm_withDungeonObject_3 [this p_name p_image p_binding]
  (let [ l_name p_name l_image p_image l_binding p_binding]
        (JR/invoke (JR/fget this :dungeonImages) :jm_put_2 l_name l_image)
        (GDInstruction/jm_withNamedObject_2 this l_name l_binding)))
(JR/signature 'GDInstruction :jm_withDungeonObject_3 "Ljava/lang/String;Ljava/lang/String;Lorg/allbinary/game/canvas/GDExtensionObjectList;" 'jm_withDungeonObject_3)

    
(defn jm_withRecolorFrames_1 [this p_names]
  (let [ l_names p_names]
        (JR/fset this :recolorNames l_names)
        this))
(JR/signature 'GDInstruction :jm_withRecolorFrames_1 "[[Ljava/lang/String;" 'jm_withRecolorFrames_1)

    
(defn jm_recolor_1 [this p_layer]
  (let [ l_layer p_layer l_images (volatile! nil) l_names (volatile! nil) l_j (volatile! nil) l_i (volatile! nil) l_from (volatile! nil) l_to (volatile! nil)]
        (if (== (JR/alen (JR/fget this :recolorImages)) 0)
            (do
            (if (== (JR/alen (JR/fget this :recolorNames)) 0)
                (do
                (JR/jthrow (JR/jvm-new java.lang.IllegalStateException (str (JR/s "Missing Recolorizer frames ") (JR/s (JR/fget (JR/fget l_layer :gdObject) :name)))))))
            (vreset! l_images (JR/anew "Object" 2 (JR/alen (JR/fget this :recolorNames))))
            (do (vreset! l_i 0)
                (JR/jfor false false (< @l_i (JR/alen (JR/fget this :recolorNames))) (do (JR/vinc l_i 1 :int false))
                (vreset! l_names (JR/aget* (JR/fget this :recolorNames) @l_i))
                (if (== (JR/alen @l_names) 0)
                    (do
                    (JR/jthrow (JR/jvm-new java.lang.IllegalStateException (str (JR/s "Empty Recolorizer animation ") (JR/s @l_i))))))
                (JR/aset* @l_images @l_i (JR/anew "Object" 1 (JR/alen @l_names)))
                (do (vreset! l_j 0)
                    (JR/jfor false false (< @l_j (JR/alen @l_names)) (do (JR/vinc l_j 1 :int false))
                    (JR/aset* (JR/aget* @l_images @l_i) @l_j (JR/aget* (JR/invoke (JR/fget this :state) :jm_worldImage_1 (JR/aget* @l_names @l_j)) 0))))))
            (JR/fset this :recolorImages @l_images)))
        (vreset! l_from (GDInstruction/jm_tintColor_1 (GDInstruction/jm_s_1 this 2)))
        (vreset! l_to (if (JR/invoke (GDInstruction/jm_p_1 this 3) :jm_contains_1 "RandomColor::") (JR/invoke (JR/fget this :util) :jm_Random_1 (unchecked-int 0xffffff)) (GDInstruction/jm_tintColor_1 (GDInstruction/jm_s_1 this 3))))
        (JR/fset l_layer :recolorizer (GDRecolorizer/jnew_3 (JR/fget l_layer :recolorizer) (JR/fget this :recolorImages) (GDRecolorizer_Rule/jnew_5 @l_from @l_to (GDInstruction/jm_n_1 this 4) (GDInstruction/jm_n_1 this 5) (GDInstruction/jm_n_1 this 6))))))
(JR/signature 'GDInstruction :jm_recolor_1 "Lorg/allbinary/game/layer/GDGameLayer;" 'jm_recolor_1)

    
(defn jm_withSliceSource_2 [this p_name p_resource]
  (let [ l_name p_name l_resource p_resource]
        (JR/invoke (JR/fget this :sliceImages) :jm_put_2 l_name l_resource)
        this))
(JR/signature 'GDInstruction :jm_withSliceSource_2 "Ljava/lang/String;Ljava/lang/String;" 'jm_withSliceSource_2)

    
(defn jm_sliceObjects_1 [this p_picked]
  (let [ l_picked p_picked l_factory (volatile! nil) l_source (volatile! nil) l_path (volatile! nil) l_image (volatile! nil) l_width (volatile! nil) l_height (volatile! nil) l_columns (volatile! nil) l_rows (volatile! nil) l_dx (volatile! nil) l_dy (volatile! nil) l_pixels (volatile! nil) l_surface (volatile! nil) l_created (volatile! nil) l_h (volatile! nil) l_scan (volatile! nil) l_w (volatile! nil) l_pixel (volatile! nil) l_part (volatile! nil) l_x (volatile! nil) l_y (volatile! nil)](JR/method
        (vreset! l_factory (JR/invoke (JR/fget this :namedObjects) :jm_get_1 (GDInstruction/jm_p_1 this 2)))
        (if (nil? @l_factory)
            (do
            (JR/jreturn false)))
        (JR/invoke this :jm_collect_2 (GDInstruction/jm_p_1 this 1) (JR/fget this :selection))
        (if (JR/invoke (JR/fget this :selection) :jm_isEmpty_0)
            (do
            (JR/jreturn false)))
        (vreset! l_source (JR/invoke this :jm_sourceLayer_1 (JR/fget this :selection)))
        (if (or (nil? @l_source) (not (JR/invoke @l_source :jm_isVisible_0)))
            (do
            (JR/jreturn false)))
        (vreset! l_path (JR/invoke (JR/fget this :sliceImages) :jm_get_1 (JR/fget (JR/fget @l_source :gdObject) :name)))
        (if (or (nil? @l_path) (JR/invoke @l_path :jm_isEmpty_0))
            (do
            (JR/jreturn false)))
        (vreset! l_image (JR/scall 'GDWorldImage :jm_load_1 @l_path))
        (vreset! l_width (JR/fget (JR/fget @l_source :gdObject) :width))
        (vreset! l_height (JR/fget (JR/fget @l_source :gdObject) :height))
        (vreset! l_columns (max 1 (JR/d2i (GDInstruction/jm_n_1 this 3))))
        (vreset! l_rows (max 1 (JR/d2i (GDInstruction/jm_n_1 this (if (JR/invoke (GDInstruction/jm_p_1 this 6) :jm_isEmpty_0) 4 6)))))
        (vreset! l_dx (max 1 (java.lang.Math/round (double (/ (double (JR/f32 @l_width)) (JR/f32 @l_columns))))))
        (vreset! l_dy (max 1 (java.lang.Math/round (double (/ (double (JR/f32 @l_height)) (JR/f32 @l_rows))))))
        (vreset! l_pixels (JR/anew "INT" 1 (unchecked-int (unchecked-multiply (JR/invoke @l_image :jm_getWidth_0) (JR/invoke @l_image :jm_getHeight_0)))))
        (JR/invoke @l_image :jm_getRGB_7 @l_pixels 0 (JR/invoke @l_image :jm_getWidth_0) 0 0 (JR/invoke @l_image :jm_getWidth_0) (JR/invoke @l_image :jm_getHeight_0))
        (vreset! l_surface (JR/afrom "Object" 1 [(GDWorldImage/jnew_1 (JR/scall 'Image :jm_createRGBImage_4 (JR/afrom "INT" 1 [(unchecked-int 0xffffffff)]) 1 1 true))]))
        (vreset! l_created false)
        (do (vreset! l_y 0)
            (JR/jfor false false (< @l_y @l_height) (do (vreset! l_y (unchecked-int (unchecked-add @l_y @l_dy))))
            (vreset! l_h (min (unchecked-int (unchecked-subtract @l_height @l_y)) @l_dy))
            (vreset! l_scan (unchecked-int (unchecked-multiply (JR/idiv (unchecked-int (unchecked-multiply (unchecked-int (unchecked-add @l_y (JR/idiv @l_h 2))) (JR/invoke @l_image :jm_getHeight_0))) @l_height) (JR/invoke @l_image :jm_getWidth_0))))
            (do (vreset! l_x 0)
                (JR/jfor false true (< @l_x @l_width) (do (vreset! l_x (unchecked-int (unchecked-add @l_x @l_dx))))
                (vreset! l_w (min (unchecked-int (unchecked-subtract @l_width @l_x)) @l_dx))
                (vreset! l_pixel (JR/aget* @l_pixels (unchecked-int (unchecked-add @l_scan (JR/idiv (unchecked-int (unchecked-multiply (unchecked-int (unchecked-add @l_x (JR/idiv @l_w 2))) (JR/invoke @l_image :jm_getWidth_0))) @l_width)))))
                (if (== (JR/urshift @l_pixel 24) 0)
                    (do
                    (JR/jcontinue)))
                (vreset! l_part (JR/invoke @l_factory :jm_create_4 (JR/fget this :state) (unchecked-int (unchecked-add (JR/invoke (JR/fget @l_source :gdObject) :jm_X_0) @l_x)) (unchecked-int (unchecked-add (JR/invoke (JR/fget @l_source :gdObject) :jm_Y_0) @l_y)) (JR/fget (JR/fget @l_source :gdObject) :gdLayerName)))
                (JR/invoke (JR/fget @l_part :gdObject) :jm_updateSize_2 @l_w @l_h)
                (JR/invoke @l_part :jm_updateSize_0)
                (JR/fset @l_part :worldImage @l_surface)
                (JR/fset (JR/fget @l_part :gdObject) :basicColor (JR/invoke (JR/fget this :util) :jm_createTint_1 @l_pixel))
                (JR/invoke @l_part :jm_setBasicColor_1 (JR/fget (JR/fget @l_part :gdObject) :basicColor))
                (JR/invoke (JR/fget @l_part :linkedGDGameLayerList) :jm_add_1 @l_source)
                (JR/invoke (JR/fget @l_source :linkedGDGameLayerList) :jm_add_1 @l_part)
                (GDInstruction/jm_pick_2 this l_picked @l_part)
                (vreset! l_created true)))))
        @l_created)))
(JR/signature 'GDInstruction :jm_sliceObjects_1 "[Lorg/allbinary/game/layer/GDGameLayer;" 'jm_sliceObjects_1)

    
(defn jm_withNamedObject_2 [this p_name p_binding]
  (let [ l_name p_name l_binding p_binding]
        (JR/invoke (JR/fget this :namedObjects) :jm_put_2 l_name l_binding)
        this))
(JR/signature 'GDInstruction :jm_withNamedObject_2 "Ljava/lang/String;Lorg/allbinary/game/canvas/GDExtensionObjectList;" 'jm_withNamedObject_2)

    
(defn jm_withMaskAnchor_2 [this p_x p_y]
  (let [ l_x p_x l_y p_y]
        (JR/fset this :maskAnchorX l_x)
        (JR/fset this :maskAnchorY l_y)
        this))
(JR/signature 'GDInstruction :jm_withMaskAnchor_2 "DD" 'jm_withMaskAnchor_2)

    
(defn jm_withCreateSource_1 [this p_context]
  (let [ l_context p_context]
        (JR/fset this :createSource l_context)
        this))
(JR/signature 'GDInstruction :jm_withCreateSource_1 "[Lorg/allbinary/game/layer/GDGameLayer;" 'jm_withCreateSource_1)

    
(defn jm_withCollisionActionContext_2 [this p_context p_secondOffset]
  (let [ l_context p_context l_secondOffset p_secondOffset]
        (JR/fset this :collisionContext l_context)
        (JR/fset this :collisionActionOffset l_secondOffset)
        this))
(JR/signature 'GDInstruction :jm_withCollisionActionContext_2 "[Lorg/allbinary/game/layer/GDGameLayer;I" 'jm_withCollisionActionContext_2)

    
(defn jm_withCollisionTargets_2 [this p_node p_context]
  (let [ l_node p_node l_context p_context]
        (JR/fset this :targetCollision l_node)
        (JR/fset this :collisionContext l_context)
        this))
(JR/signature 'GDInstruction :jm_withCollisionTargets_2 "I[Lorg/allbinary/game/layer/GDGameLayer;" 'jm_withCollisionTargets_2)

    
(defn jm_withChoices_2 [this p_name p_bounds]
  (let [ l_name p_name l_bounds p_bounds]
        (JR/fset this :choiceName l_name)
        (JR/fset this :choiceBounds l_bounds)
        this))
(JR/signature 'GDInstruction :jm_withChoices_2 "Ljava/lang/String;[I" 'jm_withChoices_2)

    
(defn jm_withDrawingStyle_0 [this]
  (let []
        (JR/fset this :drawingStyle true)
        this))

    
(defn jm_withSelectionBox_2 [this p_binding p_color]
  (let [ l_binding p_binding l_color p_color]
        (JR/fset this :selectionBoxes (JR/afrom "Object" 1 [l_binding]))
        (JR/fset this :boxColor l_color)
        this))
(JR/signature 'GDInstruction :jm_withSelectionBox_2 "Lorg/allbinary/game/canvas/GDExtensionObjectList;I" 'jm_withSelectionBox_2)

    
(defn jm_gridCell_0 [this]
  (let [ l_snap (volatile! nil) l_remove (volatile! nil) l_cursorIndex (volatile! nil) l_maps (volatile! nil) l_map (volatile! nil) l_cursor (volatile! nil) l_cell (volatile! nil)](JR/method
        (vreset! l_snap (JR/sequals (JR/fget this :type) "TileMapTools::SnapOnTile"))
        (vreset! l_remove (JR/sequals (JR/fget this :type) "TileMapTools::RemoveTileAtObject"))
        (vreset! l_cursorIndex (if (or @l_snap @l_remove) 1 3))
        (JR/invoke this :jm_collect_2 (GDInstruction/jm_p_1 this @l_cursorIndex) (JR/fget this :selection))
        (vreset! l_maps (JR/jvm-new java.util.ArrayList))
        (JR/invoke this :jm_collect_2 (GDInstruction/jm_p_1 this (unchecked-int (unchecked-add @l_cursorIndex 1))) @l_maps)
        (if (or (JR/invoke @l_maps :jm_isEmpty_0) (JR/invoke (JR/fget this :selection) :jm_isEmpty_0))
            (do
            (JR/jreturn false)))
        (vreset! l_map (JR/invoke @l_maps :jm_get_1 0))
        (vreset! l_cursor (JR/invoke this :jm_sourceLayer_1 (JR/fget this :selection)))
        (vreset! l_cell (JR/invoke (JR/fget @l_map :grid) :jm_at_2 @l_map @l_cursor))
        (if @l_snap
            (do
            (JR/invoke (JR/fget @l_map :grid) :jm_snap_3 @l_map @l_cursor @l_cell))
            (if @l_remove
            (do
            (JR/invoke (JR/fget @l_map :grid) :jm_set_3 @l_map @l_cell (unchecked-int (unchecked-negate (JR/c2i 1)))))
            (if (JR/sequals (JR/fget this :type) "TileMapTools::TileIdAtObject")
            (do
            (JR/jreturn (not= (JR/fget this :inverted) (and (>= @l_cell 0) (GDInstruction/jm_matches_2 this (JR/invoke (JR/fget @l_map :grid) :jm_id_1 @l_cell) 1)))))
            (do
            (JR/invoke (JR/fget @l_map :grid) :jm_set_3 @l_map @l_cell (JR/d2i (GDInstruction/jm_adjusted_2 this (JR/invoke (JR/fget @l_map :grid) :jm_id_1 @l_cell) 1)))))))
        true)))

    
(defn jm_withMotionSetting_1 [this p_initial]
  (let [ l_initial p_initial]
        (JR/fset this :initialMotionSetting l_initial)
        this))
(JR/signature 'GDInstruction :jm_withMotionSetting_1 "D" 'jm_withMotionSetting_1)

    
(defn jm_withRoomView_0 [this]
  (let []
        (JR/fset this :roomView true)
        this))

    
(defn jm_withFloodTiles_1 [this p_tiles]
  (let [ l_tiles p_tiles]
        (JR/fset this :floodTiles (JR/afrom "Object" 1 [l_tiles]))
        this))
(JR/signature 'GDInstruction :jm_withFloodTiles_1 "Lorg/allbinary/game/canvas/GDExtensionObjectList;" 'jm_withFloodTiles_1)

    
(defn jm_withBubbleText_2 [this p_binding p_initial]
  (let [ l_binding p_binding l_initial p_initial l_count (volatile! nil) l_labels (volatile! nil) l_initialValues (volatile! nil)]
        (vreset! l_count (JR/alen (JR/fget this :bubbleText)))
        (vreset! l_labels (JR/anew "Object" 1 (unchecked-int (unchecked-add @l_count 1))))
        (vreset! l_initialValues (JR/anew "String" 1 (unchecked-int (unchecked-add @l_count 1))))
        (JR/arraycopy (JR/fget this :bubbleText) 0 @l_labels 0 @l_count)
        (JR/arraycopy (JR/fget this :bubbleInitial) 0 @l_initialValues 0 @l_count)
        (JR/aset* @l_labels @l_count l_binding)
        (JR/aset* @l_initialValues @l_count l_initial)
        (JR/fset this :bubbleText @l_labels)
        (JR/fset this :bubbleInitial @l_initialValues)
        this))
(JR/signature 'GDInstruction :jm_withBubbleText_2 "Lorg/allbinary/game/canvas/GDExtensionObjectList;Ljava/lang/String;" 'jm_withBubbleText_2)

    
(defn jm_withBubbleColor_2 [this p_background p_tag]
  (let [ l_background p_background l_tag p_tag]
        (JR/fset this :bubble (GDChatBubble/jnew_2 l_background l_tag))
        this))
(JR/signature 'GDInstruction :jm_withBubbleColor_2 "Ljava/lang/String;Ljava/lang/String;" 'jm_withBubbleColor_2)

    
(defn jm_bubbleString_1 [this p_index]
  (let [ l_index p_index l_label (volatile! nil) l_layer (volatile! nil)](JR/method
        (if (>= l_index (JR/alen (JR/fget this :bubbleText)))
            (do
            (JR/jreturn "")))
        (vreset! l_label (JR/aget* (JR/fget this :bubbleText) l_index))
        (if (== (JR/invoke (JR/fget @l_label :instances) :jm_size_0) 0)
            (do
            (vreset! l_layer (JR/invoke @l_label :jm_create_4 (JR/fget this :state) 0 0 (GDInstruction/jm_s_1 this 5)))
            (JR/invoke @l_layer :jm_setText_1 (JR/aget* (JR/fget this :bubbleInitial) l_index))))
        (vreset! l_layer (JR/invoke (JR/fget @l_label :instances) :jm_get_1 0))
        (if (== l_index 0)
            (do
            (JR/fset @l_layer :chatBubble (JR/fget this :bubble)))
            (do
            (JR/invoke (JR/fget this :bubble) :jm_nameLayer_1 @l_layer)
            (JR/invoke (JR/fget @l_layer :gdObject) :jm_setX_1 (- (- (JR/fget (JR/fget @l_layer :gdObject) :width)) 32))
            (JR/invoke @l_layer :jm_updatePosition_0)))
        (JR/invoke @l_layer :jm_Text_0))))
(JR/signature 'GDInstruction :jm_bubbleString_1 "I" 'jm_bubbleString_1)

    
(defn jm_withSatellite_1 [this p_binding]
  (let [ l_binding p_binding]
        (JR/invoke (JR/fget this :creationBindings) :jm_add_1 l_binding)
        this))
(JR/signature 'GDInstruction :jm_withSatellite_1 "Lorg/allbinary/game/canvas/GDExtensionObjectList;" 'jm_withSatellite_1)

    
(defn jm_withOrbit_8 [this p_quantity p_speed p_radiusX p_radiusY p_spin p_offset p_depth p_fillGap]
  (let [ l_quantity p_quantity l_speed p_speed l_radiusX p_radiusX l_radiusY p_radiusY l_spin p_spin l_offset p_offset l_depth p_depth l_fillGap p_fillGap l_defaults (volatile! nil)]
        (vreset! l_defaults (GDInstructionState_Orbit/jnew_0))
        (JR/fset @l_defaults :quantity l_quantity)
        (JR/fset @l_defaults :speed l_speed)
        (JR/fset @l_defaults :radiusX l_radiusX)
        (JR/fset @l_defaults :radiusY l_radiusY)
        (JR/fset @l_defaults :spin l_spin)
        (JR/fset @l_defaults :angle l_offset)
        (JR/fset @l_defaults :depth (JR/d2i l_depth))
        (JR/fset @l_defaults :fillGap l_fillGap)
        (JR/fset this :orbitDefaults @l_defaults)
        this))
(JR/signature 'GDInstruction :jm_withOrbit_8 "DDDDDDDZ" 'jm_withOrbit_8)

    
(defn jm_orbit_1 [this p_layer]
  (let [ l_layer p_layer l_behaviors (volatile! nil) l_name (volatile! nil) l_defaults (volatile! nil) l_initial (volatile! nil) l_orbit (volatile! nil)]
        (if (not (JR/invoke (JR/fget (JR/fget this :state) :orbits) :jm_containsKey_1 l_layer))
            (do
            (JR/invoke (JR/fget (JR/fget this :state) :orbits) :jm_put_2 l_layer (JR/jvm-new java.util.HashMap))))
        (vreset! l_behaviors (JR/invoke (JR/fget (JR/fget this :state) :orbits) :jm_get_1 l_layer))
        (vreset! l_name (GDInstruction/jm_p_1 this 1))
        (if (not (JR/invoke @l_behaviors :jm_containsKey_1 @l_name))
            (do
            (vreset! l_defaults (JR/fget this :orbitDefaults))
            (vreset! l_initial (GDInstructionState_Orbit/jnew_0))
            (JR/fset @l_initial :quantity (JR/fget @l_defaults :quantity))
            (JR/fset @l_initial :speed (JR/fget @l_defaults :speed))
            (JR/fset @l_initial :radiusX (JR/fget @l_defaults :radiusX))
            (JR/fset @l_initial :radiusY (JR/fget @l_defaults :radiusY))
            (JR/fset @l_initial :spin (JR/fget @l_defaults :spin))
            (JR/fset @l_initial :angle (JR/fget @l_defaults :angle))
            (JR/fset @l_initial :depth (JR/fget @l_defaults :depth))
            (JR/fset @l_initial :fillGap (JR/fget @l_defaults :fillGap))
            (JR/invoke @l_behaviors :jm_put_2 @l_name @l_initial)))
        (vreset! l_orbit (JR/invoke @l_behaviors :jm_get_1 @l_name))
        (let [jswitch (JR/invoke (JR/fget this :type) :jm_substring_1 (unchecked-int (unchecked-add (JR/invoke (JR/fget this :type) :jm_lastIndexOf_1 "::") 2)))]
            (cond
            (or (JR/case-eq jswitch "SetRadiusX")) (do
                (JR/fset @l_orbit :radiusX (GDInstruction/jm_adjusted_2 this (JR/fget @l_orbit :radiusX) 2))
                nil)
            (or (JR/case-eq jswitch "SetRadiusY")) (do
                (JR/fset @l_orbit :radiusY (GDInstruction/jm_adjusted_2 this (JR/fget @l_orbit :radiusY) 2))
                nil)
            (or (JR/case-eq jswitch "SetQuantity")) (do
                (JR/fset @l_orbit :quantity (GDInstruction/jm_adjusted_2 this (JR/fget @l_orbit :quantity) 2))
                nil)
            (or (JR/case-eq jswitch "SetOrbitAngularSpeed")) (do
                (JR/fset @l_orbit :speed (GDInstruction/jm_adjusted_2 this (JR/fget @l_orbit :speed) 2))
                nil)
            (or (JR/case-eq jswitch "SetSpiningSpeed")) (do
                (JR/fset @l_orbit :spin (GDInstruction/jm_adjusted_2 this (JR/fget @l_orbit :spin) 2))
                nil)
            (or (JR/case-eq jswitch "AnimateOrbitingObjects")) (do
                (if (not (JR/invoke (JR/fget this :creationBindings) :jm_isEmpty_0))
                    (do
                    (JR/invoke @l_orbit :jm_animate_4 (JR/fget this :state) l_layer (JR/invoke (JR/fget this :creationBindings) :jm_get_1 0) (JR/invoke (JR/fget this :util) :jm_TimeDelta_0))))
                nil)
            :else (do
                (JR/jthrow (JR/jvm-new java.lang.IllegalArgumentException (JR/fget this :type))))))))
(JR/signature 'GDInstruction :jm_orbit_1 "Lorg/allbinary/game/layer/GDGameLayer;" 'jm_orbit_1)

    
(defn jm_withJoystick_1 [this p_binding]
  (let [ l_binding p_binding]
        (JR/invoke (JR/fget this :creationBindings) :jm_add_1 l_binding)
        this))
(JR/signature 'GDInstruction :jm_withJoystick_1 "Lorg/allbinary/game/canvas/GDExtensionObjectList;" 'jm_withJoystick_1)

    
(defn jm_withPoint_2 [this p_x p_y]
  (let [ l_x p_x l_y p_y]
        (JR/fset this :pointOffsetX l_x)
        (JR/fset this :pointOffsetY l_y)
        this))
(JR/signature 'GDInstruction :jm_withPoint_2 "II" 'jm_withPoint_2)

    
(defn jm_withInstanceFilters_2 [this p_outputNode p_inputs]
  (let [ l_outputNode p_outputNode l_inputs p_inputs l_combined (volatile! nil)]
        (if (>= l_outputNode 0)
            (do
            (JR/fset this :resultNode l_outputNode)))
        (if (== (JR/alen (JR/fget this :instanceFilters)) 0)
            (do
            (JR/fset this :instanceFilters l_inputs))
            (if (> (JR/alen l_inputs) 0)
            (do
            (vreset! l_combined (JR/anew "INT" 1 (unchecked-int (unchecked-add (JR/alen (JR/fget this :instanceFilters)) (JR/alen l_inputs)))))
            (JR/arraycopy (JR/fget this :instanceFilters) 0 @l_combined 0 (JR/alen (JR/fget this :instanceFilters)))
            (JR/arraycopy l_inputs 0 @l_combined (JR/alen (JR/fget this :instanceFilters)) (JR/alen l_inputs))
            (JR/fset this :instanceFilters @l_combined))))
        this))
(JR/signature 'GDInstruction :jm_withInstanceFilters_2 "I[I" 'jm_withInstanceFilters_2)

    
(defn jm_withPositionFilter_5 [this p_target p_horizontal p_op p_threshold p_inverted]
  (let [ l_target p_target l_horizontal p_horizontal l_op p_op l_threshold p_threshold l_inverted p_inverted]
        (JR/invoke this :jm_addPositionFilter_5 l_target l_horizontal l_op l_threshold l_inverted)
        this))
(JR/signature 'GDInstruction :jm_withPositionFilter_5 "Ljava/lang/String;ZLjava/lang/String;Ljava/lang/String;Z" 'jm_withPositionFilter_5)

    
(defn jm_parameterCount_0 [this]
  (let []
        (JR/alen (JR/fget this :parameters))))

    
(defn jm_p_1 [this p_index]
  (let [ l_index p_index l_value (volatile! nil)](JR/method
        (vreset! l_value (if (< l_index (JR/alen (JR/fget this :parameters))) (JR/aget* (JR/fget this :parameters) l_index) ""))
        (if (and (JR/invoke @l_value :jm_isEmpty_0) (< l_index (JR/alen (JR/fget this :behaviorDefaults))))
            (do
            (JR/jreturn (JR/aget* (JR/fget this :behaviorDefaults) l_index))))
        @l_value)))
(JR/signature 'GDInstruction :jm_p_1 "I" 'jm_p_1)

    
(defn jm_n_1 [this p_index]
  (let [ l_index p_index]
        (JR/invoke this :jm_number_1 (GDInstruction/jm_p_1 this l_index))))
(JR/signature 'GDInstruction :jm_n_1 "I" 'jm_n_1)

    
(defn jm_s_1 [this p_index]
  (let [ l_index p_index l_expression (volatile! nil) l_comma (volatile! nil) l_source (volatile! nil) l_path (volatile! nil) l_layers (volatile! nil) l_anyType (volatile! nil) l_wrapper (volatile! nil) l_encoded (volatile! nil)](JR/method
        (vreset! l_expression (GDInstruction/jm_p_1 this l_index))
        (if (and (or (JR/invoke @l_expression :jm_startsWith_1 "ObjectVarToJSON(") (JR/invoke @l_expression :jm_startsWith_1 "this.gdUtil.ObjectVarToJSON(")) (JR/invoke @l_expression :jm_endsWith_1 ")"))
            (do
            (vreset! l_comma (JR/invoke @l_expression :jm_indexOf_1 \,))
            (if (> @l_comma 0)
                (do
                (vreset! l_source (JR/invoke this :jm_structurePath_1 (JR/invoke @l_expression :jm_substring_2 (unchecked-int (unchecked-add (JR/invoke @l_expression :jm_indexOf_1 \() 1)) @l_comma)))
                (vreset! l_path (JR/invoke this :jm_structurePath_1 (JR/invoke @l_expression :jm_substring_2 (unchecked-int (unchecked-add @l_comma 1)) (unchecked-int (unchecked-subtract (JR/slength @l_expression) 1)))))
                (vreset! l_layers (JR/jvm-new java.util.ArrayList))
                (JR/invoke this :jm_collect_2 @l_source @l_layers)
                (if (JR/invoke @l_layers :jm_isEmpty_0)
                    (do
                    (JR/jreturn "")))
                (vreset! l_anyType (JR/fget (JR/invoke this :jm_sourceLayer_1 @l_layers) :gdObject))
                (if (not (JR/invoke (JR/fget this :variables) :jm_has_2 @l_anyType @l_path))
                    (do
                    (JR/jreturn "")))
                (vreset! l_wrapper (JSONArray/jnew_0))
                (JR/invoke @l_wrapper :jm_put_1 (GDInstruction/jm_storageJson_1 this (JR/invoke (JR/fget this :variables) :jm_get_2 @l_anyType @l_path)))
                (vreset! l_encoded (JR/to-string-of @l_wrapper))
                (JR/jreturn (JR/invoke @l_encoded :jm_substring_2 1 (unchecked-int (unchecked-subtract (JR/slength @l_encoded) 1))))))))
        (if (and (or (JR/invoke @l_expression :jm_startsWith_1 "GlobalVarToJSON(") (JR/invoke @l_expression :jm_startsWith_1 "this.gdUtil.GlobalVarToJSON(")) (JR/invoke @l_expression :jm_endsWith_1 ")"))
            (do
            (vreset! l_path (JR/invoke this :jm_structurePath_1 (JR/invoke @l_expression :jm_substring_2 (unchecked-int (unchecked-add (JR/invoke @l_expression :jm_indexOf_1 \() 1)) (unchecked-int (unchecked-subtract (JR/slength @l_expression) 1)))))
            (JR/jreturn (if (JR/invoke (JR/fget this :variables) :jm_has_2 (JR/fget this :game) @l_path) (JR/scall 'GDInstructionOperands :jm_stringValue_1 (GDInstruction/jm_storageJson_1 this (JR/invoke (JR/fget this :variables) :jm_get_2 (JR/fget this :game) @l_path))) ""))))
        (JR/invoke this :jm_text_1 @l_expression))))
(JR/signature 'GDInstruction :jm_s_1 "I" 'jm_s_1)

    
(defn jm_executeAwaited_1 [this p_continuation]
  (let [ l_continuation p_continuation]
        (JR/invoke (JR/fget this :state) :jm_request_7 (GDInstruction/jm_s_1 this 0) (GDInstruction/jm_s_1 this 1) (GDInstruction/jm_s_1 this 2) (GDInstruction/jm_s_1 this 3) (GDInstruction/jm_p_1 this 4) (GDInstruction/jm_p_1 this 5) l_continuation)
        true))
(JR/signature 'GDInstruction :jm_executeAwaited_1 "[Lorg/allbinary/game/layout/GDNode;" 'jm_executeAwaited_1)

    
(defn jm_execute_0 [this]
  (let []
        (GDInstruction/jm_execute_2 this (unchecked-int (unchecked-negate (JR/c2i 1))) (GDInstruction/jstatic_NO_PICK))))

    
(defn jm_executeIndex_1 [this p_index]
  (let [ l_index p_index]
        (GDInstruction/jm_execute_2 this l_index (GDInstruction/jstatic_NO_PICK))))
(JR/signature 'GDInstruction :jm_executeIndex_1 "I" 'jm_executeIndex_1)

    
(defn jm_executePicked_1 [this p_picked]
  (let [ l_picked p_picked]
        (GDInstruction/jm_execute_2 this (unchecked-int (unchecked-negate (JR/c2i 1))) l_picked)))
(JR/signature 'GDInstruction :jm_executePicked_1 "[Lorg/allbinary/game/layer/GDGameLayer;" 'jm_executePicked_1)

    
(defn jm_executeLinkSource_2 [this p_picked p_slot]
  (let [ l_picked p_picked l_slot p_slot](JR/method
        (if (or (or (or (< l_slot 0) (>= l_slot (JR/alen l_picked))) (nil? (JR/aget* l_picked l_slot))) (JR/invoke (JR/aget* l_picked l_slot) :jm_isDestroyed_0))
            (do
            (JR/jreturn false)))
        (GDInstruction/jm_execute_2 this (unchecked-int (unchecked-negate (JR/c2i 1))) (JR/afrom "Object" 1 [(JR/aget* l_picked l_slot)])))))
(JR/signature 'GDInstruction :jm_executeLinkSource_2 "[Lorg/allbinary/game/layer/GDGameLayer;I" 'jm_executeLinkSource_2)

    
(defn jm_linkCreated_2 [this p_created p_source]
  (let [ l_created p_created l_source p_source](JR/method
        (if (or (or (or (nil? l_created) (nil? l_source)) (JR/invoke l_created :jm_isDestroyed_0)) (JR/invoke l_source :jm_isDestroyed_0))
            (do
            (JR/jreturn false)))
        (GDInstruction/jm_link_2 l_created l_source)
        true)))
(JR/signature 'GDInstruction :jm_linkCreated_2 "Lorg/allbinary/game/layer/GDGameLayer;Lorg/allbinary/game/layer/GDGameLayer;" 'jm_linkCreated_2)

    
(defn jm_scaleCreatedText_1 [this p_created]
  (let [ l_created p_created l_ (volatile! nil) l_layer (volatile! nil)]
        (JR/fset this :context (GDInstruction/jstatic_NO_PICK))
        (JR/invoke (JR/fget this :selection) :jm_clear_0)
        (let [jfe_N130746 l_created jfi_N130746 (volatile! 0)]
            (JR/jfor false false (< @jfi_N130746 (JR/alen jfe_N130746)) (vswap! jfi_N130746 inc) (vreset! l_layer (JR/aget* jfe_N130746 @jfi_N130746))
            (if (and (some? @l_layer) (not (JR/invoke @l_layer :jm_isDestroyed_0)))
                (do
                (JR/invoke (JR/fget this :selection) :jm_add_1 @l_layer)))))
        (do (JR/fset this :selected 0)
            (JR/jfor false false (< (JR/fget this :selected) (JR/invoke (JR/fget this :selection) :jm_size_0)) (do (JR/finc this :selected 1 :any false))
            (GDInstruction/jm_change_1 this (JR/invoke (JR/fget this :selection) :jm_get_1 (JR/fget this :selected)))))
        (not (JR/invoke (JR/fget this :selection) :jm_isEmpty_0))))
(JR/signature 'GDInstruction :jm_scaleCreatedText_1 "[Lorg/allbinary/game/layer/GDGameLayer;" 'jm_scaleCreatedText_1)

    
(defn jm_executeExtension_5 [this p_names p_objects p_ints p_longs p_floats]
  (let [ l_names p_names l_objects p_objects l_ints p_ints l_longs p_longs l_floats p_floats l_first (volatile! nil) l_argument (volatile! nil) l_length (volatile! nil) l_copy (volatile! nil) l_i (volatile! nil)](JR/method
        (JR/invoke (JR/fget this :arguments) :jm_clear_0)
        (vreset! l_first (if (and (> (JR/alen l_names) 0) (JR/invoke (JR/aget* l_names 0) :jm_isEmpty_0)) 1 0))
        (if (JR/sequals (JR/fget this :type) "BuiltinAsync::ResolveAsyncEventsFunction")
            (do
            (if (and (and (and (== @l_first 1) (some? l_objects)) (> (JR/alen l_objects) 0)) (JR/instance-of (JR/aget* l_objects 0) java.lang.Runnable))
                (do
                (JR/invoke (JR/aget* l_objects 0) :jm_run_0)))
            (JR/jreturn true)))
        (do (vreset! l_i @l_first)
            (JR/jfor false false (< @l_i (JR/alen l_names)) (do (JR/vinc l_i 1 :int false))
            (if (and (and (some? l_objects) (< @l_i (JR/alen l_objects))) (some? (JR/aget* l_objects @l_i)))
                (do
                (vreset! l_argument (JR/aget* l_objects @l_i))
                (if (and (JR/sequals (JR/fget this :type) "CopyArgumentToVariable2") (JR/invoke (JR/class-name @l_argument) :jm_isArray_0))
                    (do
                    (vreset! l_length (java.lang.reflect.Array/getLength @l_argument))
                    (vreset! l_copy (java.lang.reflect.Array/newInstance (JR/invoke (JR/class-name @l_argument) :jm_getComponentType_0) @l_length))
                    (JR/arraycopy @l_argument 0 @l_copy 0 @l_length)
                    (JR/invoke (JR/fget this :arguments) :jm_put_2 (JR/aget* l_names @l_i) @l_copy))
                    (do
                    (JR/invoke (JR/fget this :arguments) :jm_put_2 (JR/aget* l_names @l_i) @l_argument))))
                (if (and (some? l_ints) (< @l_i (JR/alen l_ints)))
                (do
                (JR/invoke (JR/fget this :arguments) :jm_put_2 (JR/aget* l_names @l_i) (JR/aget* l_ints @l_i)))
                (if (and (some? l_floats) (< @l_i (JR/alen l_floats)))
                (do
                (JR/invoke (JR/fget this :arguments) :jm_put_2 (JR/aget* l_names @l_i) (JR/aget* l_floats @l_i)))
                (if (and (some? l_longs) (< @l_i (JR/alen l_longs)))
                (do
                (JR/invoke (JR/fget this :arguments) :jm_put_2 (JR/aget* l_names @l_i) (JR/aget* l_longs @l_i)))))))))
        (GDInstruction/jm_execute_0 this))))
(JR/signature 'GDInstruction :jm_executeExtension_5 "[Ljava/lang/String;[Ljava/lang/Object;[I[J[F" 'jm_executeExtension_5)

    
(defn jm_storagePicked_2 [this p_client p_layers]
  (let [ l_client p_client l_layers p_layers](JR/method
        (JR/fset this :context l_layers)
        (try (do
            (JR/jreturn (GDInstruction/jm_storage_1 this l_client)))
            (finally
            (JR/fset this :context (GDInstruction/jstatic_NO_PICK)))))))
(JR/signature 'GDInstruction :jm_storagePicked_2 "Ljava/lang/Object;[Lorg/allbinary/game/layer/GDGameLayer;" 'jm_storagePicked_2)

    
(defn jm_storageExists_1 [this p_client]
  (let [ l_client p_client]
        (GDInstruction/jm_storagePicked_2 this l_client (GDInstruction/jstatic_NO_PICK))))
(JR/signature 'GDInstruction :jm_storageExists_1 "Ljava/lang/Object;" 'jm_storageExists_1)

    
(defn jm_withSavedVariable_2 [this p_name p_global]
  (let [ l_name p_name l_global p_global]
        (if (JR/eq (JR/fget this :saveBindings) (GDInstruction/jstatic_NO_SAVE_BINDINGS))
            (do
            (JR/fset this :saveBindings (GDSceneSave_Definition/jnew_0))))
        (JR/invoke (JR/fget this :saveBindings) :jm_variable_2 l_name l_global)
        this))
(JR/signature 'GDInstruction :jm_withSavedVariable_2 "Ljava/lang/String;Z" 'jm_withSavedVariable_2)

    
(defn jm_withSavedSprite_4 [this p_name p_factory p_standard p_profiles]
  (let [ l_name p_name l_factory p_factory l_standard p_standard l_profiles p_profiles]
        (if (JR/eq (JR/fget this :saveBindings) (GDInstruction/jstatic_NO_SAVE_BINDINGS))
            (do
            (JR/fset this :saveBindings (GDSceneSave_Definition/jnew_0))))
        (JR/invoke (JR/fget this :saveBindings) :jm_anyType_4 l_name l_factory l_standard l_profiles)
        this))
(JR/signature 'GDInstruction :jm_withSavedSprite_4 "Ljava/lang/String;Lorg/allbinary/game/canvas/GDExtensionObjectList;ZLjava/lang/String;" 'jm_withSavedSprite_4)

    
(defn jm_storage_1 [this p_client]
  (let [ l_client p_client l_cache (volatile! nil) l_record (volatile! nil) l_current (volatile! nil) l_key (volatile! nil) l_split (volatile! nil) l_group (volatile! nil) l_text (volatile! nil) l_serialized (volatile! nil) l_path (volatile! nil)](JR/method
        (if (or (JR/sequals "SaveState::CreateGameSaveStateInStorage" (JR/fget this :type)) (JR/sequals "SaveState::RestoreGameSaveStateFromStorage" (JR/fget this :type)))
            (do
            (JR/invoke (JR/fget (JR/fget this :state) :saves) :jm_run_8 (JR/fget this :state) (JR/fget this :scene) (JR/fget this :game) (JR/fget this :saveBindings) (GDInstruction/jm_s_1 this 1) (GDInstruction/jm_s_1 this 2) (JR/sequals "SaveState::CreateGameSaveStateInStorage" (JR/fget this :type)) l_client)
            (JR/jreturn true)))
        (if (JR/sequals "DeleteFichier" (JR/fget this :type))
            (do
            (JR/invoke (JR/fget this :state) :jm_deleteStorage_2 (GDInstruction/jm_s_1 this 0) l_client)
            (JR/jreturn true)))
        (vreset! l_cache (JR/sequals (JR/fget this :type) "LoadFile"))
        (vreset! l_record (JR/invoke (JR/fget this :state) :jm_load_3 (GDInstruction/jm_s_1 this 0) l_client @l_cache))
        (if (JR/sequals "GroupExists" (JR/fget this :type))
            (do
            (vreset! l_current @l_record)
            (vreset! l_key (GDInstruction/jm_s_1 this 1))
            (JR/jwhile false false (not (JR/invoke @l_current :jm_has_1 @l_key))
                (vreset! l_split (JR/invoke @l_key :jm_indexOf_1 \/))
                (if (< @l_split 0)
                    (do
                    (JR/jreturn false)))
                (vreset! l_group (JR/invoke @l_key :jm_substring_2 0 @l_split))
                (if (or (not (JR/invoke @l_current :jm_has_1 @l_group)) (not (JR/instance-of (JR/invoke @l_current :jm_get_1 @l_group) 'JSONObject)))
                    (do
                    (JR/jreturn false)))
                (vreset! l_current (JR/invoke @l_current :jm_getJSONObject_1 @l_group))
                (vreset! l_key (JR/invoke @l_key :jm_substring_1 (unchecked-int (unchecked-add @l_split 1)))))
            (JR/jreturn true)))
        (if (JR/sequals "EcrireFichierExp" (JR/fget this :type))
            (do
            (JR/invoke (JR/fget this :state) :jm_storeValue_5 (GDInstruction/jm_s_1 this 0) @l_record (GDInstruction/jm_s_1 this 1) (GDInstruction/jm_n_1 this 2) l_client)
            (JR/jreturn true)))
        (if (JR/sequals "EcrireFichierTxt" (JR/fget this :type))
            (do
            (vreset! l_text (GDInstruction/jm_p_1 this 2))
            (vreset! l_serialized nil)
            (if (and (or (JR/invoke @l_text :jm_startsWith_1 "ToJSON(") (JR/invoke @l_text :jm_startsWith_1 "this.gdUtil.ToJSON(")) (JR/invoke @l_text :jm_endsWith_1 ")"))
                (do
                (vreset! l_path (JR/invoke this :jm_structurePath_1 (JR/invoke @l_text :jm_substring_2 (unchecked-int (unchecked-add (JR/invoke @l_text :jm_indexOf_1 \() 1)) (unchecked-int (unchecked-subtract (JR/slength @l_text) 1)))))
                (vreset! l_serialized (JR/to-string-of (GDInstruction/jm_storageJson_1 this (JR/invoke (JR/fget this :variables) :jm_get_2 (JR/invoke this :jm_owner_1 @l_path) @l_path)))))
                (do
                (vreset! l_serialized (GDInstruction/jm_s_1 this 2))))
            (JR/invoke (JR/fget this :state) :jm_storeValue_5 (GDInstruction/jm_s_1 this 0) @l_record (GDInstruction/jm_s_1 this 1) @l_serialized l_client)
            (JR/jreturn true)))
        (or @l_cache (GDInstruction/jm_readNumber_2 this @l_record (GDInstruction/jm_s_1 this 1))))))
(JR/signature 'GDInstruction :jm_storage_1 "Lorg/allbinary/logic/system/security/licensing/AbeClientInformationInterface;" 'jm_storage_1)

    
(defn jm_storageJson_1 [this p_value]
  (let [ l_value p_value l_fields (volatile! nil) l_ (volatile! nil) l_entry (volatile! nil) l_items (volatile! nil) l_index (volatile! nil) l_key (volatile! nil) l_ (volatile! nil) l_field (volatile! nil) l_ (volatile! nil) l_member (volatile! nil)](JR/method
        (if (nil? l_value)
            (do
            (JR/jreturn 0)))
        (if (JR/instance-of l_value java.util.Map)
            (do
            (vreset! l_fields (JSONObject/jnew_0))
            (let [jfe_N135473 (JR/invoke (JR/invoke l_value :jm_entrySet_0) :jm_iterator_0)]
                (JR/jwhile false false (JR/invoke jfe_N135473 :jm_hasNext_0) (vreset! l_entry (JR/invoke jfe_N135473 :jm_next_0))
                (JR/invoke @l_fields :jm_put_2 (JR/to-string-of (JR/invoke @l_entry :jm_getKey_0)) (GDInstruction/jm_storageJson_1 this (JR/invoke @l_entry :jm_getValue_0)))))
            (JR/jreturn @l_fields)))
        (if (JR/invoke (JR/class-name l_value) :jm_isArray_0)
            (do
            (vreset! l_items (JSONArray/jnew_0))
            (do (vreset! l_index 0)
                (JR/jfor false false (< @l_index (java.lang.reflect.Array/getLength l_value)) (do (JR/vinc l_index 1 :int false))
                (JR/invoke @l_items :jm_put_1 (GDInstruction/jm_storageJson_1 this (java.lang.reflect.Array/get l_value @l_index)))))
            (JR/jreturn @l_items)))
        (if (JR/instance-of l_value 'GDStructure)
            (do
            (vreset! l_fields (JSONObject/jnew_0))
            (let [jfe_N135996 (JR/invoke (JR/class-name l_value) :jm_getDeclaredFields_0) jfi_N135996 (volatile! 0)]
                (JR/jfor false true (< @jfi_N135996 (JR/alen jfe_N135996)) (vswap! jfi_N135996 inc) (vreset! l_field (JR/aget* jfe_N135996 @jfi_N135996))
                (vreset! l_key (JR/invoke @l_field :jm_getName_0))
                (if (or (or (or (not (java.lang.reflect.Modifier/isPublic (JR/invoke @l_field :jm_getModifiers_0))) (java.lang.reflect.Modifier/isStatic (JR/invoke @l_field :jm_getModifiers_0))) (JR/invoke @l_field :jm_isSynthetic_0)) (and (JR/invoke @l_key :jm_endsWith_1 "Index") (JR/invoke (JR/fget this :variables) :jm_has_2 l_value (JR/invoke @l_key :jm_substring_2 0 (unchecked-int (unchecked-subtract (JR/slength @l_key) 5))))))
                    (do
                    (JR/jcontinue)))
                (if (and (not (JR/invoke @l_key :jm_endsWith_1 "JSONObject")) (not (JR/invoke @l_key :jm_endsWith_1 "JSONArray")))
                    (do
                    (JR/invoke @l_fields :jm_put_2 @l_key (GDInstruction/jm_storageJson_1 this (JR/invoke @l_field :jm_get_1 l_value)))))))
            (let [jfe_N136485 (JR/invoke (JR/invoke (JR/fget this :variables) :jm_structureKeys_2 l_value (JR/anew "String" 1 0)) :jm_iterator_0)]
                (JR/jwhile false false (JR/invoke jfe_N136485 :jm_hasNext_0) (vreset! l_member (JR/invoke jfe_N136485 :jm_next_0))
                (if (not (JR/invoke @l_fields :jm_has_1 @l_member))
                    (do
                    (JR/invoke @l_fields :jm_put_2 @l_member (GDInstruction/jm_storageJson_1 this (JR/invoke (JR/fget this :variables) :jm_get_2 l_value @l_member)))))))
            (JR/jreturn @l_fields)))
        l_value)))
(JR/signature 'GDInstruction :jm_storageJson_1 "Ljava/lang/Object;" 'jm_storageJson_1)

    
(defn jm_readNumber_2 [this p_record p_path]
  (let [ l_record p_record l_path p_path l_current (volatile! nil) l_key (volatile! nil) l_slash (volatile! nil) l_segment (volatile! nil) l_value (volatile! nil) l_number (volatile! nil) l_invalid (volatile! nil)](JR/method
        (vreset! l_current l_record)
        (vreset! l_key l_path)
        (JR/jwhile false false (not (JR/invoke @l_current :jm_has_1 @l_key))
            (vreset! l_slash (JR/invoke @l_key :jm_indexOf_1 \/))
            (if (< @l_slash 0)
                (do
                (JR/jreturn false)))
            (vreset! l_segment (JR/invoke @l_key :jm_substring_2 0 @l_slash))
            (if (or (not (JR/invoke @l_current :jm_has_1 @l_segment)) (not (JR/instance-of (JR/invoke @l_current :jm_get_1 @l_segment) 'JSONObject)))
                (do
                (JR/jreturn false)))
            (vreset! l_current (JR/invoke @l_current :jm_getJSONObject_1 @l_segment))
            (vreset! l_key (JR/invoke @l_key :jm_substring_1 (unchecked-int (unchecked-add @l_slash 1)))))
        (if (JR/instance-of (JR/invoke @l_current :jm_get_1 @l_key) 'JSONObject)
            (do
            (vreset! l_current (JR/invoke @l_current :jm_getJSONObject_1 @l_key))
            (vreset! l_key "value")
            (if (not (JR/invoke @l_current :jm_has_1 @l_key))
                (do
                (JR/jreturn false)))))
        (vreset! l_value (JR/invoke @l_current :jm_get_1 @l_key))
        (if (or (JR/sequals "ReadStringFromStorage" (JR/fget this :type)) (JR/sequals "LireFichierTxt" (JR/fget this :type)))
            (do
            (JR/invoke (JR/fget this :variables) :jm_set_3 (JR/invoke this :jm_owner_1 (GDInstruction/jm_p_1 this 3)) (GDInstruction/jm_p_1 this 3) (JR/to-string-of @l_value))
            (JR/jreturn true)))
        (if (and (not (JR/instance-of @l_value java.lang.Number)) (not (string? @l_value)))
            (do
            (JR/jreturn false)))
        (vreset! l_number 0.0)
        (try (do
            (vreset! l_number (java.lang.Double/parseDouble (JR/to-string-of @l_value))))
            (catch Throwable jt (let [je (JR/caught jt)] (cond
                (JR/instance-of je java.lang.NumberFormatException) (do (vreset! l_invalid je)
            (JR/jreturn false)) :else (throw jt)))))
        (if (or (java.lang.Double/isNaN @l_number) (java.lang.Double/isInfinite @l_number))
            (do
            (JR/jreturn false)))
        (JR/invoke (JR/fget this :variables) :jm_set_3 (JR/fget this :scene) (GDInstruction/jm_p_1 this 3) @l_number)
        true)))
(JR/signature 'GDInstruction :jm_readNumber_2 "Lorg/json/me/JSONObject;Ljava/lang/String;" 'jm_readNumber_2)

    
(defn jm_copyValue_1 [p_source]
  (let [this nil l_source p_source l_result (volatile! nil) l_values (volatile! nil) l_ (volatile! nil) l_key (volatile! nil) l_copy (volatile! nil) l_ (volatile! nil) l_child (volatile! nil) l_length (volatile! nil) l_component (volatile! nil) l_i (volatile! nil)](JR/method
        (if (JR/instance-of l_source java.util.Map)
            (do
            (vreset! l_result (JR/jvm-new java.util.HashMap))
            (vreset! l_values l_source)
            (let [jfe_N138285 (JR/invoke (JR/invoke @l_values :jm_keySet_0) :jm_iterator_0)]
                (JR/jwhile false false (JR/invoke jfe_N138285 :jm_hasNext_0) (vreset! l_key (JR/invoke jfe_N138285 :jm_next_0))
                (JR/invoke @l_result :jm_put_2 (JR/to-string-of @l_key) (GDInstruction/jm_copyValue_1 (JR/invoke @l_values :jm_get_1 @l_key)))))
            (JR/jreturn @l_result)))
        (if (JR/instance-of l_source java.util.ArrayList)
            (do
            (vreset! l_copy (JR/jvm-new java.util.ArrayList))
            (let [jfe_N138529 (JR/invoke l_source :jm_iterator_0)]
                (JR/jwhile false false (JR/invoke jfe_N138529 :jm_hasNext_0) (vreset! l_child (JR/invoke jfe_N138529 :jm_next_0))
                (JR/invoke @l_copy :jm_add_1 (GDInstruction/jm_copyValue_1 @l_child))))
            (JR/jreturn @l_copy)))
        (if (JR/invoke (JR/class-name l_source) :jm_isArray_0)
            (do
            (vreset! l_length (java.lang.reflect.Array/getLength l_source))
            (vreset! l_component (JR/invoke (JR/class-name l_source) :jm_getComponentType_0))
            (vreset! l_copy (java.lang.reflect.Array/newInstance @l_component @l_length))
            (if (JR/invoke @l_component :jm_isPrimitive_0)
                (do
                (JR/arraycopy l_source 0 @l_copy 0 @l_length))
                (do
                (do (vreset! l_i 0)
                    (JR/jfor false false (< @l_i @l_length) (do (JR/vinc l_i 1 :int false))
                    (vreset! l_child (java.lang.reflect.Array/get l_source @l_i))
                    (if (some? @l_child)
                        (do
                        (java.lang.reflect.Array/set @l_copy @l_i (GDInstruction/jm_copyValue_1 @l_child))))))))
            (JR/jreturn @l_copy)))
        l_source)))

    
(defn jm_copyToArgument_2 [this p_argument p_source]
  (let [ l_argument p_argument l_source p_source l_target (volatile! nil) l_owner (volatile! nil) l_copy (volatile! nil) l_path (volatile! nil) l_destination (volatile! nil)](JR/method
        (vreset! l_target (JR/invoke (JR/fget this :arguments) :jm_get_1 (JR/scall 'GDInstructionOperands :jm_unquote_1 l_argument)))
        (if (nil? @l_target)
            (do
            (JR/jreturn false)))
        (vreset! l_owner (if (JR/sequals (JR/fget this :type) "CopyVariableToArgument") (JR/fget this :scene) (JR/invoke this :jm_owner_1 l_source)))
        (if (not (JR/invoke (JR/fget this :variables) :jm_has_2 @l_owner l_source))
            (do
            (JR/jreturn false)))
        (vreset! l_copy (GDInstruction/jm_copyValue_1 (JR/invoke (JR/fget this :variables) :jm_get_2 @l_owner l_source)))
        (if (string? @l_target)
            (do
            (vreset! l_path @l_target)
            (JR/invoke (JR/fget this :variables) :jm_set_3 (JR/invoke this :jm_owner_1 @l_path) @l_path @l_copy)
            (JR/jreturn true)))
        (if (and (JR/instance-of @l_target java.util.Map) (JR/instance-of @l_copy java.util.Map))
            (do
            (vreset! l_destination @l_target)
            (JR/invoke @l_destination :jm_clear_0)
            (JR/invoke @l_destination :jm_putAll_1 @l_copy)
            (JR/jreturn true)))
        (if (and (JR/instance-of @l_target java.util.ArrayList) (JR/instance-of @l_copy java.util.ArrayList))
            (do
            (vreset! l_destination @l_target)
            (JR/invoke @l_destination :jm_clear_0)
            (JR/invoke @l_destination :jm_addAll_1 @l_copy)
            (JR/jreturn true)))
        (if (and (and (JR/eq (JR/class-name @l_target) (JR/class-name @l_copy)) (JR/invoke (JR/class-name @l_target) :jm_isArray_0)) (JR/eq (java.lang.reflect.Array/getLength @l_target) (java.lang.reflect.Array/getLength @l_copy)))
            (do
            (JR/arraycopy @l_copy 0 @l_target 0 (java.lang.reflect.Array/getLength @l_copy))
            (JR/jreturn true)))
        false)))
(JR/signature 'GDInstruction :jm_copyToArgument_2 "Ljava/lang/String;Ljava/lang/String;" 'jm_copyToArgument_2)

    
(defn jm_adjusted_1 [this p_original]
  (let [ l_original p_original]
        (GDInstruction/jm_adjusted_2 this l_original 2)))
(JR/signature 'GDInstruction :jm_adjusted_1 "D" 'jm_adjusted_1)

    
(defn jm_adjusted_2 [this p_original p_operator]
  (let [ l_original p_original l_operator p_operator l_delta (volatile! nil)](JR/method
        (vreset! l_delta (GDInstruction/jm_n_1 this (unchecked-int (unchecked-add l_operator 1))))
        (let [jswitch (GDInstruction/jm_p_1 this l_operator)]
            (cond
            (or (JR/case-eq jswitch "+")) (do
                (JR/jreturn (JR/add l_original @l_delta)))
            (or (JR/case-eq jswitch "-")) (do
                (JR/jreturn (- l_original @l_delta)))
            (or (JR/case-eq jswitch "*")) (do
                (JR/jreturn (* l_original @l_delta)))
            (or (JR/case-eq jswitch "/")) (do
                (JR/jreturn (if (== @l_delta 0.0) l_original (/ (double l_original) @l_delta))))
            (or (JR/case-eq jswitch "=")) (do
                (JR/jreturn @l_delta))
            :else (do
                (JR/jthrow (JR/jvm-new java.lang.IllegalArgumentException (str (JR/s "Audio operator ") (JR/s (GDInstruction/jm_p_1 this l_operator)))))))))))
(JR/signature 'GDInstruction :jm_adjusted_2 "DI" 'jm_adjusted_2)

    
(defn jm_adjustAudioChannel_0 [this]
  (let [ l_index (volatile! nil) l_channel (volatile! nil) l_music (volatile! nil) l_volume (volatile! nil) l_rounded (volatile! nil) l_position (volatile! nil)](JR/method
        (vreset! l_index (JR/d2i (GDInstruction/jm_n_1 this 1)))
        (vreset! l_channel (JR/invoke (if (or (or (JR/sequals "ModPlayingOffsetSoundChannel" (JR/fget this :type)) (JR/sequals "SetSoundChannelPitch" (JR/fget this :type))) (JR/sequals "SetSoundChannelVolume" (JR/fget this :type))) (JR/fget (JR/fget this :game) :soundChannels) (JR/fget (JR/fget this :game) :musicChannels)) :jm_get_1 @l_index))
        (if (nil? @l_channel)
            (do
            (JR/jreturn false)))
        (if (or (JR/sequals "ModPitchMusicChannel" (JR/fget this :type)) (JR/sequals "SetSoundChannelPitch" (JR/fget this :type)))
            (do
            (JR/scall 'GDGlobals :jm_applyPitch_2 (JR/fget @l_channel :player) (GDInstruction/jm_adjusted_1 this (JR/scall 'GDGlobals :jm_pitch_1 @l_channel))))
            (if (JR/invoke (JR/fget this :type) :jm_startsWith_1 "ModPlayingOffset")
            (do
            (vreset! l_position (GDInstruction/jm_adjusted_1 this (/ (double (double (JR/c2i (JR/invoke (JR/fget @l_channel :player) :jm_getMediaTime_0)))) 1000000.0)))
            (JR/invoke (JR/fget @l_channel :player) :jm_setMediaTime_1 (long (JR/c2i (* (max 0 @l_position) 1000000)))))
            (do
            (vreset! l_music @l_channel)
            (vreset! l_volume (max 0 (min 100 (GDInstruction/jm_adjusted_1 this (JR/add (double (JR/c2i (JR/fget @l_music :volume))) (JR/fget @l_music :volumeFraction))))))
            (vreset! l_rounded (JR/i32 (java.lang.Math/round (double @l_volume))))
            (if (not (== @l_rounded (JR/fget @l_music :volume)))
                (do
                (JR/invoke @l_music :jm_setVolume_1 @l_rounded)))
            (JR/fset @l_music :volume @l_rounded)
            (JR/fset @l_music :volumeFraction (- @l_volume (double (JR/c2i @l_rounded)))))))
        true)))

    
(defn jm_flag_1 [this p_current]
  (let [ l_current p_current]
        (if (JR/sequals "Toggle" (GDInstruction/jm_p_1 this 1)) (not l_current) (java.lang.Boolean/parseBoolean (GDInstruction/jm_p_1 this 1)))))
(JR/signature 'GDInstruction :jm_flag_1 "Z" 'jm_flag_1)

    
(defn jm_toggle_2 [this p_owner p_path]
  (let [ l_owner p_owner l_path p_path]
        (JR/invoke (JR/fget this :variables) :jm_set_3 l_owner l_path (not (JR/invoke true :jm_equals_1 (JR/invoke (JR/fget this :variables) :jm_get_2 l_owner l_path))))))
(JR/signature 'GDInstruction :jm_toggle_2 "Ljava/lang/Object;Ljava/lang/String;" 'jm_toggle_2)

    
(defn jm_matches_2 [this p_left p_op]
  (let [ l_left p_left l_op p_op]
        (JR/scall 'GDInstructionOperands :jm_compare_3 l_left (GDInstruction/jm_p_1 this l_op) (GDInstruction/jm_n_1 this (unchecked-int (unchecked-add l_op 1))))))
(JR/signature 'GDInstruction :jm_matches_2 "DI" 'jm_matches_2)

    
(defn jm_readStructure_2 [this p_destination p_source]
  (let [ l_destination p_destination l_source p_source l_child (volatile! nil) l_value (volatile! nil) l_nested (volatile! nil) l_ (volatile! nil) l_key (volatile! nil)]
        (let [jfe_N142729 (JR/invoke (JR/invoke l_source :jm_keysAsArray_0) :jm_iterator_0)]
            (JR/jwhile false true (JR/invoke jfe_N142729 :jm_hasNext_0) (vreset! l_key (JR/invoke jfe_N142729 :jm_next_0))
            (vreset! l_child (JR/to-string-of @l_key))
            (vreset! l_value (JR/invoke l_source :jm_get_1 @l_child))
            (if (and (JR/instance-of @l_value 'JSONObject) (JR/invoke (JR/fget this :variables) :jm_has_2 l_destination @l_child))
                (do
                (vreset! l_nested (JR/invoke (JR/fget this :variables) :jm_get_2 l_destination @l_child))
                (if (and (and (not (string? @l_nested)) (not (JR/instance-of @l_nested java.lang.Number))) (not (JR/instance-of @l_nested java.lang.Boolean)))
                    (do
                    (GDInstruction/jm_readStructure_2 this @l_nested @l_value)
                    (JR/jcontinue)))))
            (JR/invoke (JR/fget this :variables) :jm_set_3 l_destination @l_child (GDInstruction/jm_jsonValue_1 this @l_value))))))
(JR/signature 'GDInstruction :jm_readStructure_2 "Ljava/lang/Object;Lorg/json/me/JSONObject;" 'jm_readStructure_2)

    
(defn jm_jsonValue_1 [this p_item]
  (let [ l_item p_item l_structure (volatile! nil) l_array (volatile! nil) l_values (volatile! nil) l_i (volatile! nil)](JR/method
        (if (JR/eq l_item (JR/sget 'JSONObject "NULL"))
            (do
            (JR/jreturn "")))
        (if (JR/instance-of l_item 'JSONObject)
            (do
            (vreset! l_structure (JR/jvm-new java.util.HashMap))
            (GDInstruction/jm_readStructure_2 this @l_structure l_item)
            (JR/jreturn @l_structure)))
        (if (JR/instance-of l_item 'JSONArray)
            (do
            (vreset! l_array l_item)
            (vreset! l_values (JR/anew "Object" 1 (JR/invoke @l_array :jm_length_0)))
            (do (vreset! l_i 0)
                (JR/jfor false false (< @l_i (JR/invoke @l_array :jm_length_0)) (do (JR/vinc l_i 1 :int false))
                (JR/aset* @l_values @l_i (GDInstruction/jm_jsonValue_1 this (JR/invoke @l_array :jm_get_1 @l_i)))))
            (JR/jreturn @l_values)))
        l_item)))
(JR/signature 'GDInstruction :jm_jsonValue_1 "Ljava/lang/Object;" 'jm_jsonValue_1)

    
(defn jm_followGroup_0 [this]
  (let [ l_layerName (volatile! nil) l_left (volatile! nil) l_top (volatile! nil) l_right (volatile! nil) l_bottom (volatile! nil) l_anyType (volatile! nil) l_ (volatile! nil) l_layer (volatile! nil) l_width (volatile! nil) l_height (volatile! nil) l_wrapper (volatile! nil) l_maximum (volatile! nil) l_speed (volatile! nil) l_ratio (volatile! nil) l_screenWidth (volatile! nil) l_screenHeight (volatile! nil) l_targetZoom (volatile! nil)](JR/method
        (JR/invoke this :jm_collect_2 (GDInstruction/jm_p_1 this 1) (JR/fget this :selection))
        (if (JR/invoke (JR/fget this :selection) :jm_isEmpty_0)
            (do
            (JR/jreturn false)))
        (vreset! l_layerName (JR/fget (JR/fget (JR/invoke (JR/fget this :selection) :jm_get_1 0) :gdObject) :gdLayerName))
        (vreset! l_left java.lang.Double/POSITIVE_INFINITY)
        (vreset! l_top java.lang.Double/POSITIVE_INFINITY)
        (vreset! l_right java.lang.Double/NEGATIVE_INFINITY)
        (vreset! l_bottom java.lang.Double/NEGATIVE_INFINITY)
        (let [jfe_N144275 (JR/invoke (JR/fget this :selection) :jm_iterator_0)]
            (JR/jwhile false true (JR/invoke jfe_N144275 :jm_hasNext_0) (vreset! l_layer (JR/invoke jfe_N144275 :jm_next_0))
            (if (JR/invoke @l_layer :jm_isDestroyed_0)
                (do
                (JR/jcontinue)))
            (vreset! l_anyType (JR/fget @l_layer :gdObject))
            (vreset! l_left (min @l_left (JR/scall 'GDInstructionOperands :jm_property_2 @l_anyType "BoundingBoxLeft")))
            (vreset! l_top (min @l_top (JR/scall 'GDInstructionOperands :jm_property_2 @l_anyType "BoundingBoxTop")))
            (vreset! l_right (max @l_right (JR/scall 'GDInstructionOperands :jm_property_2 @l_anyType "BoundingBoxRight")))
            (vreset! l_bottom (max @l_bottom (JR/scall 'GDInstructionOperands :jm_property_2 @l_anyType "BoundingBoxBottom")))))
        (if (not (java.lang.Double/isFinite @l_left))
            (do
            (JR/jreturn false)))
        (vreset! l_width (JR/add (- @l_right @l_left) (* 2.0 (GDInstruction/jm_n_1 this 2))))
        (vreset! l_height (JR/add (- @l_bottom @l_top) (* 2.0 (GDInstruction/jm_n_1 this 3))))
        (vreset! l_wrapper (JR/sequals (JR/fget this :type) "FollowObjectsWithCamera::FollowObjectsWithCamera"))
        (vreset! l_maximum (GDInstruction/jm_n_1 this (if @l_wrapper 5 4)))
        (vreset! l_speed (GDInstruction/jm_n_1 this (if @l_wrapper 8 5)))
        (vreset! l_ratio (if (> @l_speed 0.0) @l_speed 0.05))
        (vreset! l_screenWidth (JR/invoke (JR/fget this :util) :jm_SceneWindowWidth_0))
        (vreset! l_screenHeight (JR/invoke (JR/fget this :util) :jm_SceneWindowHeight_0))
        (vreset! l_targetZoom (min (if (== @l_maximum 0.0) 1 @l_maximum) (min (JR/div @l_screenWidth (max 1 @l_width)) (JR/div @l_screenHeight (max 1 @l_height)))))
        (JR/invoke (JR/fget this :variables) :jm_set_3 (JR/fget this :scene) "__FollowObjects.CameraWidth" @l_width)
        (JR/invoke (JR/fget this :variables) :jm_set_3 (JR/fget this :scene) "__FollowObjects.CameraHeight" @l_height)
        (JR/invoke (JR/fget this :variables) :jm_set_3 (JR/fget this :scene) "__FollowObjects.CameraZoom" @l_targetZoom)
        (JR/invoke (JR/fget this :state) :jm_easeView_5 @l_layerName (/ (double (- (JR/add @l_left @l_right) (double (JR/c2i @l_screenWidth)))) 2.0) (/ (double (- (JR/add @l_top @l_bottom) (double (JR/c2i @l_screenHeight)))) 2.0) @l_targetZoom @l_ratio)
        true)))

    
(defn jm_copyView_0 [this]
  (let [ l_source (volatile! nil) l_destination (volatile! nil) l_left (volatile! nil) l_top (volatile! nil)]
        (vreset! l_source (GDInstruction/jm_s_1 this 1))
        (vreset! l_destination (GDInstruction/jm_s_1 this 3))
        (vreset! l_left (if (GDInstruction/jm_copySetting_1 this 5) (JR/invoke (JR/fget this :state) :jm_cameraLeft_1 @l_source) (JR/invoke (JR/fget this :state) :jm_cameraLeft_1 @l_destination)))
        (vreset! l_top (if (GDInstruction/jm_copySetting_1 this 6) (JR/invoke (JR/fget this :state) :jm_cameraTop_1 @l_source) (JR/invoke (JR/fget this :state) :jm_cameraTop_1 @l_destination)))
        (JR/invoke (JR/fget this :state) :jm_centerWorldView_3 @l_destination @l_left @l_top)
        (if (GDInstruction/jm_copySetting_1 this 7)
            (do
            (JR/invoke (JR/fget this :state) :jm_setCameraZoom_2 @l_destination (JR/invoke (JR/fget this :state) :jm_cameraZoom_1 @l_source))))
        (if (GDInstruction/jm_copySetting_1 this 8)
            (do
            (JR/invoke (JR/fget (JR/fget this :state) :cameraAngles) :jm_put_2 @l_destination (JR/invoke (JR/fget (JR/fget this :state) :cameraAngles) :jm_getOrDefault_2 @l_source 0.0))))
        true))

    
(defn jm_copySetting_1 [this p_index]
  (let [ l_index p_index l_flag (volatile! nil)]
        (vreset! l_flag (GDInstruction/jm_p_1 this l_index))
        (or (or (or (JR/invoke @l_flag :jm_isEmpty_0) (JR/invoke "yes" :jm_equalsIgnoreCase_1 @l_flag)) (JR/invoke "true" :jm_equalsIgnoreCase_1 @l_flag)) (JR/invoke "oui" :jm_equalsIgnoreCase_1 @l_flag))))
(JR/signature 'GDInstruction :jm_copySetting_1 "I" 'jm_copySetting_1)

    
(defn jm_travel_2 [this p_index p_picked]
  (let [ l_index p_index l_picked p_picked l_actor (volatile! nil) l_minimum (volatile! nil) l_maximum (volatile! nil) l_distance (volatile! nil) l_spread (volatile! nil) l_direction (volatile! nil)](JR/method
        (JR/invoke this :jm_collect_2 (GDInstruction/jm_p_1 this 1) (JR/fget this :selection))
        (if (JR/invoke (JR/fget this :selection) :jm_isEmpty_0)
            (do
            (JR/jreturn false)))
        (do (JR/fset this :selected 0)
            (JR/jfor false true (< (JR/fget this :selected) (JR/invoke (JR/fget this :selection) :jm_size_0)) (do (JR/finc this :selected 1 :any false))
            (vreset! l_actor (JR/invoke (JR/fget this :selection) :jm_get_1 (JR/fget this :selected)))
            (if (and (>= l_index 0) (not (JR/eq l_index (JR/fget this :selected))))
                (do
                (JR/jcontinue)))
            (if (and (> (JR/alen l_picked) 0) (not (JR/eq @l_actor (GDInstruction/jm_sourceLayerForTravel_1 this l_picked))))
                (do
                (JR/jcontinue)))
            (if (or (> (JR/invoke (JR/fget (JR/fget this :state) :paths) :jm_speed_1 @l_actor) 0.0) (JR/invoke (JR/fget (JR/fget this :state) :paths) :jm_found_1 @l_actor))
                (do
                (JR/jcontinue)))
            (vreset! l_minimum (JR/i32 (abs (GDInstruction/jm_n_1 this 3))))
            (vreset! l_maximum (JR/i32 (abs (GDInstruction/jm_n_1 this 4))))
            (vreset! l_distance (JR/invoke (JR/fget this :util) :jm_RandomInRange_2 (if (== @l_minimum 0) 100 @l_minimum) (if (== @l_maximum 0) 200 @l_maximum)))
            (vreset! l_spread (JR/d2i (* 180.0 (- 1.0 (GDInstruction/jm_n_1 this 6)))))
            (vreset! l_direction (java.lang.Math/toRadians (double (JR/add (GDInstruction/jm_n_1 this 5) (double (JR/c2i (JR/invoke (JR/fget this :util) :jm_RandomInRange_2 (unchecked-int (unchecked-negate (JR/c2i @l_spread))) @l_spread)))))))
            (JR/invoke (JR/fget (JR/fget this :state) :paths) :jm_destination_3 @l_actor (unchecked-int (unchecked-add (JR/invoke @l_actor :jm_getXP_0) (JR/i32 (java.lang.Math/round (double (* (double (JR/c2i @l_distance)) (java.lang.Math/cos (double @l_direction)))))))) (unchecked-int (unchecked-add (JR/invoke @l_actor :jm_getYP_0) (JR/i32 (java.lang.Math/round (double (* (double (JR/c2i @l_distance)) (java.lang.Math/sin (double @l_direction)))))))))))
        true)))
(JR/signature 'GDInstruction :jm_travel_2 "I[Lorg/allbinary/game/layer/GDGameLayer;" 'jm_travel_2)

    
(defn jm_sourceLayerForTravel_1 [this p_picked]
  (let [ l_picked p_picked l_ (volatile! nil) l_layer (volatile! nil)](JR/method
        (let [jfe_N147895 l_picked jfi_N147895 (volatile! 0)]
            (JR/jfor false false (< @jfi_N147895 (JR/alen jfe_N147895)) (vswap! jfi_N147895 inc) (vreset! l_layer (JR/aget* jfe_N147895 @jfi_N147895))
            (if (and (some? @l_layer) (JR/invoke (JR/fget this :selection) :jm_contains_1 @l_layer))
                (do
                (JR/jreturn @l_layer)))))
        (JR/invoke (JR/fget this :selection) :jm_get_1 (JR/fget this :selected)))))
(JR/signature 'GDInstruction :jm_sourceLayerForTravel_1 "[Lorg/allbinary/game/layer/GDGameLayer;" 'jm_sourceLayerForTravel_1)

    
(defn jm_withSceneCondition_2 [this p_node p_count]
  (let [ l_node p_node l_count p_count]
        (JR/invoke (JR/fget this :behaviorExpressions) :jm_put_2 (JR/fget this :type) l_node)
        (JR/fset this :sceneConditionArguments l_count)
        this))
(JR/signature 'GDInstruction :jm_withSceneCondition_2 "Lorg/allbinary/game/layout/GDNode;I" 'jm_withSceneCondition_2)

    
(defn jm_evaluateSceneCondition_2 [this p_index p_picked]
  (let [ l_index p_index l_picked p_picked l_node (volatile! nil) l_layer (volatile! nil) l_i (volatile! nil)](JR/method
        (vreset! l_node (JR/invoke (JR/fget this :behaviorExpressions) :jm_get_1 (JR/fget this :type)))
        (if (== (JR/fget this :sceneConditionArguments) 0)
            (do
            (JR/invoke @l_node :jm_processExtensionParams_4 (JR/anew "Object" 1 1) (JR/anew "INT" 1 1) (JR/anew "LONG" 1 1) (JR/anew "FLOAT" 1 1))
            (JR/jreturn (not= (JR/fget this :inverted) (JR/invoke true :jm_equals_1 (JR/invoke @l_node :jm_getReturnValue_0))))))
        (JR/invoke this :jm_collect_2 (GDInstruction/jm_p_1 this 1) (JR/fget this :selection))
        (do (vreset! l_i 0)
            (JR/jfor false true (< @l_i (JR/invoke (JR/fget this :selection) :jm_size_0)) (do (JR/vinc l_i 1 :int false))
            (vreset! l_layer (JR/invoke (JR/fget this :selection) :jm_get_1 @l_i))
            (if (and (>= l_index 0) (not (== l_index @l_i)))
                (do
                (JR/jcontinue)))
            (if (and (> (JR/alen l_picked) 0) (not (JR/eq (JR/invoke this :jm_sourceLayer_1 (JR/fget this :selection)) @l_layer)))
                (do
                (JR/jcontinue)))
            (JR/invoke @l_node :jm_processExtensionParams_4 (JR/afrom "Object" 1 ["" @l_layer]) (JR/anew "INT" 1 2) (JR/anew "LONG" 1 2) (JR/anew "FLOAT" 1 2))
            (if (JR/invoke true :jm_equals_1 (JR/invoke @l_node :jm_getReturnValue_0))
                (do
                (JR/jreturn (not (JR/fget this :inverted)))))))
        (JR/fget this :inverted))))
(JR/signature 'GDInstruction :jm_evaluateSceneCondition_2 "I[Lorg/allbinary/game/layer/GDGameLayer;" 'jm_evaluateSceneCondition_2)

    
(defn jm_withSettingsClient_1 [this p_client]
  (let [ l_client p_client]
        (JR/invoke (JR/fget (JR/fget this :state) :dialogs) :jm_bind_1 l_client)
        this))
(JR/signature 'GDInstruction :jm_withSettingsClient_1 "Lorg/allbinary/logic/system/security/licensing/AbeClientInformationInterface;" 'jm_withSettingsClient_1)

    
(defn jm_withFloatingLabel_2 [this p_distance p_seconds]
  (let [ l_distance p_distance l_seconds p_seconds]
        (JR/fset this :noticeDistance l_distance)
        (JR/fset this :noticeSeconds l_seconds)
        this))
(JR/signature 'GDInstruction :jm_withFloatingLabel_2 "DD" 'jm_withFloatingLabel_2)

    
(defn jm_afterDirectoryCreation_1 [this p_result]
  (let [ l_result p_result]
        (JR/fset this :directoryResult l_result)
        this))
(JR/signature 'GDInstruction :jm_afterDirectoryCreation_1 "Ljava/lang/String;" 'jm_afterDirectoryCreation_1)

    
(defn jm_transition_1 [this p_start]
  (let [ l_start p_start l_matched (volatile! nil) l_color (volatile! nil) l_ (volatile! nil) l_layer (volatile! nil)]
        (JR/invoke this :jm_collect_2 (GDInstruction/jm_p_1 this 0) (JR/fget this :selection))
        (vreset! l_matched false)
        (let [jfe_N149697 (JR/invoke (JR/fget this :selection) :jm_iterator_0)]
            (JR/jwhile false true (JR/invoke jfe_N149697 :jm_hasNext_0) (vreset! l_layer (JR/invoke jfe_N149697 :jm_next_0))
            (if (JR/invoke @l_layer :jm_isDestroyed_0)
                (do
                (JR/jcontinue)))
            (if (not l_start)
                (do
                (vreset! l_matched (or @l_matched (and (not (== (JR/alen (JR/fget @l_layer :transition)) 0)) (JR/invoke (JR/aget* (JR/fget @l_layer :transition) 0) :jm_ended_0)))))
                (if (or (== (JR/alen (JR/fget @l_layer :transition)) 0) (JR/invoke (JR/aget* (JR/fget @l_layer :transition) 0) :jm_ended_0))
                (do
                (vreset! l_color (GDInstruction/jm_s_1 this 2))
                (JR/fset @l_layer :transition (JR/afrom "Object" 1 [(GDFlashTransition/jnew_6 (JR/fget this :state) (if (JR/invoke @l_color :jm_isEmpty_0) 0 (JR/scall 'GDRichText :jm_rgb_1 @l_color)) (GDInstruction/jm_n_1 this 3) (GDInstruction/jm_s_1 this 4) (GDInstruction/jm_s_1 this 5) (if (JR/invoke (GDInstruction/jm_p_1 this 6) :jm_isEmpty_0) 255 (JR/d2i (GDInstruction/jm_n_1 this 6))))]))
                (vreset! l_matched true))))))
        (not= (JR/fget this :inverted) @l_matched)))
(JR/signature 'GDInstruction :jm_transition_1 "Z" 'jm_transition_1)

    
(defn jm_dialogueBox_0 [this]
  (let [ l_operation (volatile! nil) l_frame (volatile! nil) l_matches (volatile! nil) l_box (volatile! nil) l_ (volatile! nil) l_layer (volatile! nil)](JR/method
        (JR/invoke this :jm_collect_2 (GDInstruction/jm_p_1 this 0) (JR/fget this :selection))
        (vreset! l_operation (JR/invoke (JR/fget this :type) :jm_substring_1 (unchecked-int (unchecked-add (JR/invoke (JR/fget this :type) :jm_lastIndexOf_1 "::") 2))))
        (vreset! l_frame (JR/invoke (JR/fget this :state) :jm_frameIndex_0))
        (vreset! l_matches false)
        (let [jfe_N150587 (JR/invoke (JR/fget this :selection) :jm_iterator_0)]
            (JR/jwhile false true (JR/invoke jfe_N150587 :jm_hasNext_0) (vreset! l_layer (JR/invoke jfe_N150587 :jm_next_0))
            (vreset! l_box (JR/fget @l_layer :dialogueBox))
            (if (JR/eq @l_box (JR/sget 'GDDialogueBox "EMPTY"))
                (do
                (JR/jcontinue)))
            (JR/invoke @l_box :jm_input_2 (JR/fget this :state) @l_layer)
            (let [jswitch @l_operation]
                (cond
                (or (JR/case-eq jswitch "IsOpen")) (do
                    (vreset! l_matches (or @l_matches (JR/invoke @l_box :jm_isOpen_0)))
                    (JR/jcontinue))
                (or (JR/case-eq jswitch "IsTyping")) (do
                    (vreset! l_matches (or @l_matches (JR/invoke @l_box :jm_typing_0)))
                    (JR/jcontinue))
                (or (JR/case-eq jswitch "IsWaitingForChoice")) (do
                    (vreset! l_matches (or @l_matches (JR/invoke @l_box :jm_waiting_0)))
                    (JR/jcontinue))
                (or (JR/case-eq jswitch "WasFinished")) (do
                    (vreset! l_matches (or @l_matches (JR/invoke @l_box :jm_finished_1 @l_frame)))
                    (JR/jcontinue))
                (or (JR/case-eq jswitch "HasJustAdvanced")) (do
                    (vreset! l_matches (or @l_matches (JR/invoke @l_box :jm_advanced_1 @l_frame)))
                    (JR/jcontinue))
                (or (JR/case-eq jswitch "WasTypedCharacter")) (do
                    (vreset! l_matches (or @l_matches (JR/invoke @l_box :jm_typed_1 @l_frame)))
                    (JR/jcontinue))
                (or (JR/case-eq jswitch "WasChoicePicked")) (do
                    (vreset! l_matches (or @l_matches (JR/invoke @l_box :jm_chose_1 @l_frame)))
                    (JR/jcontinue))
                (or (JR/case-eq jswitch "IsChoicePicked")) (do
                    (vreset! l_matches (or @l_matches (and (JR/invoke @l_box :jm_chose_1 @l_frame) (JR/invoke (JR/invoke @l_box :jm_picked_1 @l_frame) :jm_equals_1 (GDInstruction/jm_s_1 this 1)))))
                    (JR/jcontinue))
                (or (JR/case-eq jswitch "Open")) (do
                    (JR/invoke @l_box :jm_open_1 (JR/fget this :state))
                    nil)
                (or (JR/case-eq jswitch "Close")) (do
                    (JR/invoke @l_box :jm_close_1 (JR/fget this :state))
                    nil)
                (or (JR/case-eq jswitch "Clear")) (do
                    (JR/invoke @l_box :jm_clear_0)
                    nil)
                (or (JR/case-eq jswitch "SkipTyping")) (do
                    (JR/invoke @l_box :jm_skip_0)
                    nil)
                (or (JR/case-eq jswitch "Advance")) (do
                    (JR/invoke @l_box :jm_advance_1 (JR/fget this :state))
                    nil)
                (or (JR/case-eq jswitch "AddLine") (JR/case-eq jswitch "ShowLine")) (do
                    (JR/invoke @l_box :jm_addLine_5 (JR/fget this :state) (GDInstruction/jm_s_1 this 1) (GDInstruction/jm_s_1 this 2) (GDInstruction/jm_s_1 this 3) (JR/sequals @l_operation "ShowLine"))
                    nil)
                (or (JR/case-eq jswitch "AddChoice")) (do
                    (JR/invoke @l_box :jm_addChoice_2 (GDInstruction/jm_s_1 this 1) (GDInstruction/jm_s_1 this 2))
                    nil)
                (or (JR/case-eq jswitch "SetTypingSpeed")) (do
                    (JR/invoke @l_box :jm_setSpeed_1 (GDInstruction/jm_n_1 this 1))
                    nil)
                (or (JR/case-eq jswitch "SetShouldPauseGame")) (do
                    (JR/invoke @l_box :jm_setPause_2 (JR/fget this :state) (or (JR/invoke "yes" :jm_equalsIgnoreCase_1 (GDInstruction/jm_p_1 this 1)) (java.lang.Boolean/parseBoolean (GDInstruction/jm_p_1 this 1))))
                    nil)
                (or (JR/case-eq jswitch "SetShouldShowPortrait")) (do
                    (JR/invoke @l_box :jm_setPortrait_1 (or (JR/invoke "yes" :jm_equalsIgnoreCase_1 (GDInstruction/jm_p_1 this 1)) (java.lang.Boolean/parseBoolean (GDInstruction/jm_p_1 this 1))))
                    nil)
                :else (do
                    (JR/jreturn false))))
            (vreset! l_matches true)))
        (not= (JR/fget this :inverted) @l_matches))))

    
(defn jm_withGamepadTester_5 [this p_controls p_width p_height p_sceneWidth p_sceneHeight]
  (let [ l_controls p_controls l_width p_width l_height p_height l_sceneWidth p_sceneWidth l_sceneHeight p_sceneHeight]
        (JR/fset this :testerControls l_controls)
        (JR/fset this :testerWidth l_width)
        (JR/fset this :testerHeight l_height)
        (JR/fset this :testerSceneWidth l_sceneWidth)
        (JR/fset this :testerSceneHeight l_sceneHeight)
        this))
(JR/signature 'GDInstruction :jm_withGamepadTester_5 "[[Ljava/lang/String;IIII" 'jm_withGamepadTester_5)

    
(defn jm_weaponHud_0 [this]
  (let [ l_operation (volatile! nil) l_matched (volatile! nil) l_hud (volatile! nil) l_ (volatile! nil) l_layer (volatile! nil)](JR/method
        (JR/invoke this :jm_collect_2 (GDInstruction/jm_p_1 this 0) (JR/fget this :selection))
        (vreset! l_operation (JR/invoke (JR/fget this :type) :jm_substring_1 (unchecked-int (unchecked-add (JR/invoke (JR/fget this :type) :jm_lastIndexOf_1 "::") 2))))
        (vreset! l_matched false)
        (let [jfe_N152885 (JR/invoke (JR/fget this :selection) :jm_iterator_0)]
            (JR/jwhile false true (JR/invoke jfe_N152885 :jm_hasNext_0) (vreset! l_layer (JR/invoke jfe_N152885 :jm_next_0))
            (vreset! l_hud (JR/fget @l_layer :weaponHud))
            (if (JR/eq @l_hud (JR/sget 'GDWeaponHud "EMPTY"))
                (do
                (JR/jcontinue)))
            (let [jswitch @l_operation]
                (cond
                (or (JR/case-eq jswitch "WasWeaponChanged")) (do
                    (vreset! l_matched (or @l_matched (JR/invoke @l_hud :jm_changed_2 (JR/fget this :state) @l_layer)))
                    (JR/jcontinue))
                (or (JR/case-eq jswitch "SetSlot")) (do
                    (JR/invoke @l_hud :jm_setSlot_6 (JR/d2i (GDInstruction/jm_n_1 this 1)) (GDInstruction/jm_s_1 this 3) (JR/d2i (GDInstruction/jm_n_1 this 5)) (JR/d2i (GDInstruction/jm_n_1 this 6)) (JR/d2i (GDInstruction/jm_n_1 this 7)) (or (JR/sequals "yes" (GDInstruction/jm_p_1 this 8)) (java.lang.Boolean/parseBoolean (GDInstruction/jm_p_1 this 8))))
                    nil)
                (or (JR/case-eq jswitch "SelectSlot")) (do
                    (JR/invoke @l_hud :jm_select_2 (JR/d2i (GDInstruction/jm_n_1 this 1)) (JR/invoke (JR/fget this :state) :jm_frameIndex_0))
                    nil)
                (or (JR/case-eq jswitch "SetAmmo")) (do
                    (JR/invoke @l_hud :jm_ammo_3 (JR/d2i (GDInstruction/jm_n_1 this 1)) (JR/d2i (GDInstruction/jm_n_1 this 2)) (JR/d2i (GDInstruction/jm_n_1 this 3)))
                    nil)
                (or (JR/case-eq jswitch "SetReloadTimeLeft")) (do
                    (JR/invoke @l_hud :jm_reload_2 (GDInstruction/jm_n_1 this 1) (GDInstruction/jm_n_1 this 2))
                    nil)
                (or (JR/case-eq jswitch "TriggerFireFlash") (JR/case-eq jswitch "TriggerEmptyFlash")) (do
                    (JR/invoke @l_hud :jm_flash_2 (java.lang.System/currentTimeMillis) (JR/sequals @l_operation "TriggerEmptyFlash"))
                    nil)
                :else (do
                    (JR/jreturn false))))
            (vreset! l_matched true)))
        (not= (JR/fget this :inverted) @l_matched))))

    
(defn jm_upgradePicker_0 [this]
  (let [ l_operation (volatile! nil) l_frame (volatile! nil) l_matches (volatile! nil) l_picker (volatile! nil) l_ (volatile! nil) l_layer (volatile! nil)](JR/method
        (JR/invoke this :jm_collect_2 (GDInstruction/jm_p_1 this 0) (JR/fget this :selection))
        (vreset! l_operation (JR/invoke (JR/fget this :type) :jm_substring_1 (unchecked-int (unchecked-add (JR/invoke (JR/fget this :type) :jm_lastIndexOf_1 "::") 2))))
        (vreset! l_frame (JR/invoke (JR/fget this :state) :jm_frameIndex_0))
        (vreset! l_matches false)
        (let [jfe_N154054 (JR/invoke (JR/fget this :selection) :jm_iterator_0)]
            (JR/jwhile false true (JR/invoke jfe_N154054 :jm_hasNext_0) (vreset! l_layer (JR/invoke jfe_N154054 :jm_next_0))
            (vreset! l_picker (JR/fget @l_layer :upgradePicker))
            (if (JR/eq @l_picker (JR/sget 'GDUpgradePicker "EMPTY"))
                (do
                (JR/jcontinue)))
            (JR/invoke @l_picker :jm_input_2 (JR/fget this :state) @l_layer)
            (let [jswitch @l_operation]
                (cond
                (or (JR/case-eq jswitch "IsOpen")) (do
                    (vreset! l_matches (or @l_matches (JR/invoke @l_picker :jm_isOpen_0)))
                    (JR/jcontinue))
                (or (JR/case-eq jswitch "WasCardPicked")) (do
                    (vreset! l_matches (or @l_matches (JR/invoke @l_picker :jm_wasPicked_1 @l_frame)))
                    (JR/jcontinue))
                (or (JR/case-eq jswitch "IsCardPicked")) (do
                    (vreset! l_matches (or @l_matches (JR/invoke @l_picker :jm_picked_2 @l_frame (GDInstruction/jm_s_1 this 1))))
                    (JR/jcontinue))
                (or (JR/case-eq jswitch "WasRerolled")) (do
                    (vreset! l_matches (or @l_matches (JR/invoke @l_picker :jm_rerolled_1 @l_frame)))
                    (JR/jcontinue))
                (or (JR/case-eq jswitch "Clear")) (do
                    (JR/invoke @l_picker :jm_clear_0)
                    nil)
                (or (JR/case-eq jswitch "AddCard")) (do
                    (JR/invoke @l_picker :jm_add_7 (GDInstruction/jm_s_1 this 1) (GDInstruction/jm_s_1 this 2) (GDInstruction/jm_s_1 this 3) (GDInstruction/jm_s_1 this 4) (GDInstruction/jm_s_1 this 5) (GDInstruction/jm_s_1 this 6) (GDInstruction/jm_s_1 this 7))
                    nil)
                (or (JR/case-eq jswitch "SetTitle")) (do
                    (JR/fset @l_picker :title (GDInstruction/jm_s_1 this 1))
                    nil)
                (or (JR/case-eq jswitch "SetSubtitle")) (do
                    (JR/fset @l_picker :subtitle (GDInstruction/jm_s_1 this 1))
                    nil)
                (or (JR/case-eq jswitch "SetRerollText")) (do
                    (JR/fset @l_picker :rerollText (GDInstruction/jm_s_1 this 1))
                    nil)
                (or (JR/case-eq jswitch "SetRerollCount")) (do
                    (JR/fset @l_picker :rerolls (max 0 (JR/d2i (GDInstruction/jm_n_1 this 1))))
                    nil)
                (or (JR/case-eq jswitch "Open")) (do
                    (JR/invoke @l_picker :jm_open_1 (JR/fget this :state))
                    nil)
                (or (JR/case-eq jswitch "Close")) (do
                    (JR/invoke @l_picker :jm_close_1 (JR/fget this :state))
                    nil)
                :else (do
                    (JR/jreturn false))))
            (vreset! l_matches true)))
        (not= (JR/fget this :inverted) @l_matches))))

    
(defn jm_inventory_0 [this]
  (let [ l_op (volatile! nil) l_matched (volatile! nil) l_shop (volatile! nil) l_source (volatile! nil) l_values (volatile! nil) l_row (volatile! nil) l_i (volatile! nil) l_path (volatile! nil) l_id (volatile! nil) l_item (volatile! nil) l_ (volatile! nil) l_layer (volatile! nil)](JR/method
        (JR/invoke this :jm_collect_2 (GDInstruction/jm_p_1 this 0) (JR/fget this :selection))
        (vreset! l_op (JR/invoke (JR/fget this :type) :jm_substring_1 (unchecked-int (unchecked-add (JR/invoke (JR/fget this :type) :jm_lastIndexOf_1 "::") 2))))
        (vreset! l_matched false)
        (let [jfe_N155375 (JR/invoke (JR/fget this :selection) :jm_iterator_0)]
            (JR/jwhile false true (JR/invoke jfe_N155375 :jm_hasNext_0) (vreset! l_layer (JR/invoke jfe_N155375 :jm_next_0))
            (vreset! l_shop (JR/fget @l_layer :shop))
            (if (JR/eq @l_shop (JR/sget 'GDShopDialog "EMPTY"))
                (do
                (JR/jcontinue)))
            (JR/invoke @l_shop :jm_input_2 (JR/fget this :state) @l_layer)
            (let [jswitch @l_op]
                (cond
                (or (JR/case-eq jswitch "IsOpen")) (do
                    (vreset! l_matched (or @l_matched (JR/invoke @l_layer :jm_isVisible_0)))
                    (JR/jcontinue))
                (or (JR/case-eq jswitch "IsItemBought")) (do
                    (vreset! l_matched (or @l_matched (not (JR/invoke (JR/invoke @l_shop :jm_bought_0) :jm_isEmpty_0))))
                    (JR/jcontinue))
                (or (JR/case-eq jswitch "WasItemBought")) (do
                    (vreset! l_matched (or @l_matched (JR/invoke (JR/invoke @l_shop :jm_bought_0) :jm_equals_1 (GDInstruction/jm_s_1 this 1))))
                    (JR/jcontinue))
                (or (JR/case-eq jswitch "IsPurchaseFailed")) (do
                    (vreset! l_matched (or @l_matched (not (JR/invoke (JR/invoke @l_shop :jm_failure_0) :jm_isEmpty_0))))
                    (JR/jcontinue))
                (or (JR/case-eq jswitch "WasClosed")) (do
                    (vreset! l_matched (or @l_matched (JR/invoke @l_shop :jm_closed_1 (JR/invoke (JR/fget this :state) :jm_frameIndex_0))))
                    (JR/jcontinue))
                (or (JR/case-eq jswitch "IsItemLocked")) (do
                    (vreset! l_matched (or @l_matched (and (JR/invoke @l_shop :jm_known_1 (GDInstruction/jm_s_1 this 1)) (JR/fget (JR/invoke @l_shop :jm_item_1 (GDInstruction/jm_s_1 this 1)) :locked))))
                    (JR/jcontinue))
                (or (JR/case-eq jswitch "Open")) (do
                    (JR/invoke @l_shop :jm_open_2 @l_layer (JR/invoke (JR/fget this :state) :jm_frameIndex_0))
                    nil)
                (or (JR/case-eq jswitch "Amount")) (do
                    (vreset! l_matched (or @l_matched (GDInstruction/jm_matches_2 this (JR/invoke @l_shop :jm_amount_0) 1)))
                    (JR/jcontinue))
                (or (JR/case-eq jswitch "SetAmount")) (do
                    (JR/invoke @l_shop :jm_amount_1 (JR/d2i (GDInstruction/jm_adjusted_2 this (JR/invoke @l_shop :jm_amount_0) 1)))
                    nil)
                (or (JR/case-eq jswitch "SetAmountInstantly")) (do
                    (JR/invoke @l_shop :jm_amount_1 (JR/d2i (GDInstruction/jm_n_1 this 1)))
                    nil)
                (or (JR/case-eq jswitch "SetMoney")) (do
                    (JR/invoke @l_shop :jm_money_2 (GDInstruction/jm_s_1 this 1) (JR/d2i (GDInstruction/jm_n_1 this 2)))
                    nil)
                (or (JR/case-eq jswitch "AddItem")) (do
                    (JR/invoke @l_shop :jm_add_6 (GDInstruction/jm_s_1 this 1) (GDInstruction/jm_s_1 this 2) (GDInstruction/jm_s_1 this 3) (JR/d2i (GDInstruction/jm_n_1 this 4)) (GDInstruction/jm_s_1 this 5) (GDInstruction/jm_s_1 this 6))
                    nil)
                (or (JR/case-eq jswitch "AddItemsFromVariable")) (do
                    (vreset! l_source (GDInstruction/jm_p_1 this 1))
                    (vreset! l_values (JR/invoke (JR/fget this :variables) :jm_get_2 (JR/invoke this :jm_owner_1 @l_source) @l_source))
                    (do (vreset! l_i 0)
                        (JR/jfor false false (JR/invoke (JR/fget this :variables) :jm_has_2 @l_values (JR/s @l_i)) (do (JR/vinc l_i 1 :int false))
                        (vreset! l_row (JR/invoke (JR/fget this :variables) :jm_get_2 @l_values (JR/s @l_i)))
                        (JR/invoke @l_shop :jm_add_6 (JR/to-string-of (JR/invoke (JR/fget this :variables) :jm_get_2 @l_row "Id")) (JR/to-string-of (JR/invoke (JR/fget this :variables) :jm_get_2 @l_row "Title")) (JR/to-string-of (JR/invoke (JR/fget this :variables) :jm_get_2 @l_row "Description")) (JR/d2i (JR/invoke this :jm_numericVariable_2 @l_row "Price")) (JR/to-string-of (JR/invoke (JR/fget this :variables) :jm_get_2 @l_row "Icon")) (JR/to-string-of (JR/invoke (JR/fget this :variables) :jm_get_2 @l_row "Category")))))
                    nil)
                (or (JR/case-eq jswitch "SaveToVariable") (JR/case-eq jswitch "LoadFromVariable")) (do
                    (vreset! l_path (str (JR/s (GDInstruction/jm_p_1 this 1)) (JR/s ".ShopInventory")))
                    (if (JR/sequals "SaveToVariable" @l_op)
                        (do
                        (JR/invoke (JR/fget this :variables) :jm_set_3 (JR/invoke this :jm_owner_1 @l_path) @l_path (JR/invoke @l_shop :jm_save_0)))
                        (if (JR/invoke (JR/fget this :variables) :jm_has_2 (JR/invoke this :jm_owner_1 @l_path) @l_path)
                        (do
                        (JR/invoke @l_shop :jm_load_1 (JR/to-string-of (JR/invoke (JR/fget this :variables) :jm_get_2 (JR/invoke this :jm_owner_1 @l_path) @l_path))))))
                    nil)
                :else (do
                    (vreset! l_id (GDInstruction/jm_s_1 this 1))
                    (if (not (JR/invoke @l_shop :jm_known_1 @l_id))
                        (do
                        (JR/jcontinue)))
                    (vreset! l_item (JR/invoke @l_shop :jm_item_1 @l_id))
                    (let [jswitch @l_op]
                        (cond
                        (or (JR/case-eq jswitch "SetItemMaxLevel")) (do
                            (JR/fset @l_item :max (max 0 (JR/d2i (GDInstruction/jm_n_1 this 2))))
                            nil)
                        (or (JR/case-eq jswitch "SetItemLevel")) (do
                            (JR/fset @l_item :level (max 0 (JR/d2i (GDInstruction/jm_n_1 this 2))))
                            nil)
                        (or (JR/case-eq jswitch "SetItemPriceMultiplier")) (do
                            (JR/fset @l_item :multiplier (max 0 (GDInstruction/jm_n_1 this 2)))
                            nil)
                        (or (JR/case-eq jswitch "SetItemCurrency")) (do
                            (JR/fset @l_item :currency (GDInstruction/jm_s_1 this 2))
                            nil)
                        (or (JR/case-eq jswitch "SetItemCanBeEquipped")) (do
                            (JR/fset @l_item :equip (or (JR/sequals "yes" (GDInstruction/jm_p_1 this 2)) (java.lang.Boolean/parseBoolean (GDInstruction/jm_p_1 this 2))))
                            nil)
                        (or (JR/case-eq jswitch "EquipItem")) (do
                            (JR/invoke @l_shop :jm_equip_1 @l_item)
                            nil)
                        (or (JR/case-eq jswitch "LockItem")) (do
                            (JR/fset @l_item :locked (or (JR/sequals "yes" (GDInstruction/jm_p_1 this 2)) (java.lang.Boolean/parseBoolean (GDInstruction/jm_p_1 this 2))))
                            (JR/fset @l_item :lockReason (GDInstruction/jm_s_1 this 3))
                            nil)
                        :else (do
                            (JR/jreturn false))))
                    nil)))
            (vreset! l_matched true)))
        (not= (JR/fget this :inverted) @l_matched))))

    
(defn jm_dialog_0 [this]
  (let [ l_operation (volatile! nil) l_matched (volatile! nil) l_dialog (volatile! nil) l_ (volatile! nil) l_layer (volatile! nil)](JR/method
        (if (JR/sequals (JR/fget this :type) "SettingsDialog::IsToggleOn")
            (do
            (JR/jreturn (not= (JR/fget this :inverted) (>= (JR/invoke (JR/fget (JR/fget this :state) :dialogs) :jm_number_1 (GDInstruction/jm_s_1 this 1)) 0.5)))))
        (if (JR/sequals (JR/fget this :type) "SettingsDialog::ChoiceValue")
            (do
            (JR/jreturn (not= (JR/fget this :inverted) (JR/scall 'GDInstructionOperands :jm_compare_3 (JR/invoke (JR/invoke (JR/fget (JR/fget this :state) :dialogs) :jm_label_1 (GDInstruction/jm_s_1 this 3)) :jm_compareTo_1 (GDInstruction/jm_s_1 this 2)) (GDInstruction/jm_p_1 this 1) 0)))))
        (JR/invoke this :jm_collect_2 (GDInstruction/jm_p_1 this 0) (JR/fget this :selection))
        (vreset! l_operation (JR/invoke (JR/fget this :type) :jm_substring_1 (unchecked-int (unchecked-add (JR/invoke (JR/fget this :type) :jm_lastIndexOf_1 "::") 2))))
        (vreset! l_matched false)
        (let [jfe_N158961 (JR/invoke (JR/fget this :selection) :jm_iterator_0)]
            (JR/jwhile false true (JR/invoke jfe_N158961 :jm_hasNext_0) (vreset! l_layer (JR/invoke jfe_N158961 :jm_next_0))
            (vreset! l_dialog (JR/fget @l_layer :dialog))
            (if (JR/eq @l_dialog (JR/sget 'GDSettingsDialog "EMPTY"))
                (do
                (JR/jcontinue)))
            (JR/invoke @l_dialog :jm_input_2 (JR/fget this :state) @l_layer)
            (let [jswitch @l_operation]
                (cond
                (or (JR/case-eq jswitch "AddSlider")) (do
                    (JR/invoke @l_dialog :jm_slider_9 (JR/fget this :state) (GDInstruction/jm_s_1 this 1) (GDInstruction/jm_s_1 this 2) (GDInstruction/jm_n_1 this 3) (GDInstruction/jm_n_1 this 4) (GDInstruction/jm_n_1 this 5) (GDInstruction/jm_n_1 this 6) (GDInstruction/jm_s_1 this 7) (GDInstruction/jm_s_1 this 8))
                    nil)
                (or (JR/case-eq jswitch "AddChoice")) (do
                    (JR/invoke @l_dialog :jm_choice_6 (JR/fget this :state) (GDInstruction/jm_s_1 this 1) (GDInstruction/jm_s_1 this 2) (GDInstruction/jm_s_1 this 3) (JR/d2i (GDInstruction/jm_n_1 this 4)) (GDInstruction/jm_s_1 this 5))
                    nil)
                (or (JR/case-eq jswitch "AddToggle")) (do
                    (JR/invoke @l_dialog :jm_toggle_5 (JR/fget this :state) (GDInstruction/jm_s_1 this 1) (GDInstruction/jm_s_1 this 2) (or (JR/invoke "yes" :jm_equalsIgnoreCase_1 (GDInstruction/jm_p_1 this 3)) (java.lang.Boolean/parseBoolean (GDInstruction/jm_p_1 this 3))) (GDInstruction/jm_s_1 this 4))
                    nil)
                (or (JR/case-eq jswitch "SetDescription")) (do
                    (JR/invoke @l_dialog :jm_describe_2 (GDInstruction/jm_s_1 this 1) (GDInstruction/jm_s_1 this 2))
                    nil)
                (or (JR/case-eq jswitch "Open")) (do
                    (JR/invoke @l_dialog :jm_open_2 (JR/fget this :state) @l_layer)
                    nil)
                (or (JR/case-eq jswitch "IsOpen")) (do
                    (vreset! l_matched (or @l_matched (JR/invoke @l_layer :jm_isVisible_0)))
                    (JR/jcontinue))
                (or (JR/case-eq jswitch "WasClosed")) (do
                    (vreset! l_matched (or @l_matched (JR/invoke @l_dialog :jm_wasClosed_1 (JR/invoke (JR/fget this :state) :jm_frameIndex_0))))
                    (JR/jcontinue))
                (or (JR/case-eq jswitch "WasAnySettingChanged")) (do
                    (vreset! l_matched (or @l_matched (JR/invoke @l_dialog :jm_changed_1 (JR/invoke (JR/fget this :state) :jm_frameIndex_0))))
                    (JR/jcontinue))
                (or (JR/case-eq jswitch "IsSelectionMoved")) (do
                    (vreset! l_matched (or @l_matched (JR/invoke @l_dialog :jm_moved_1 (JR/invoke (JR/fget this :state) :jm_frameIndex_0))))
                    (JR/jcontinue))
                (or (JR/case-eq jswitch "IsButtonClicked")) (do
                    (vreset! l_matched (or @l_matched (JR/invoke @l_dialog :jm_clicked_1 (GDInstruction/jm_s_1 this 1))))
                    (JR/jcontinue))
                :else (do
                    (JR/jreturn false))))
            (vreset! l_matched true)))
        (not= (JR/fget this :inverted) @l_matched))))

    
(defn jm_withAbsorptionSlots_2 [this p_source p_target]
  (let [ l_source p_source l_target p_target]
        (JR/fset this :absorptionSource l_source)
        (JR/fset this :absorptionTarget l_target)
        this))
(JR/signature 'GDInstruction :jm_withAbsorptionSlots_2 "II" 'jm_withAbsorptionSlots_2)

    
(defn jm_execute_2 [this p_index p_picked]
  (let [ l_index p_index l_picked p_picked l_operation (volatile! nil) l_key (volatile! nil) l_value (volatile! nil) l_ (volatile! nil) l_bird (volatile! nil) l_radius (volatile! nil) l_weight (volatile! nil) l_obstacles (volatile! nil) l_ (volatile! nil) l_obstacle (volatile! nil) l_ (volatile! nil) l_x (volatile! nil) l_y (volatile! nil) l_ (volatile! nil) l_target (volatile! nil) l_ (volatile! nil) l_accepted (volatile! nil) l_gameOver (volatile! nil) l_ (volatile! nil) l_dialogLayer (volatile! nil) l_matched (volatile! nil) l_ (volatile! nil) l_layer (volatile! nil) l_label (volatile! nil) l_name (volatile! nil) l_check (volatile! nil) l_clicked (volatile! nil) l_menu (volatile! nil) l_ (volatile! nil) l_ (volatile! nil) l_choice (volatile! nil) l_pending (volatile! nil) l_ (volatile! nil) l_unit (volatile! nil) l_candidate (volatile! nil) l_i (volatile! nil) l_requested (volatile! nil) l_created (volatile! nil) l_boxes (volatile! nil) l_painter (volatile! nil) l_triggers (volatile! nil) l_save (volatile! nil) l_exists (volatile! nil) l_horizontal (volatile! nil) l_vertical (volatile! nil) l_selectedOwner (volatile! nil) l_ (volatile! nil) l_ (volatile! nil) l_owner (volatile! nil) l_present (volatile! nil) l_targets (volatile! nil) l_ (volatile! nil) l_copies (volatile! nil) l_ (volatile! nil) l_rectangle (volatile! nil) l_masks (volatile! nil) l_ (volatile! nil) l_masked (volatile! nil) l_painters (volatile! nil) l_ (volatile! nil) l_beforeFlag (volatile! nil) l_sceneFlag (volatile! nil) l_flagValue (volatile! nil) l_actualFlag (volatile! nil) l_ (volatile! nil) l_targetLayer (volatile! nil) l_children (volatile! nil) l_destination (volatile! nil) l_globalFlag (volatile! nil) l_activeFlag (volatile! nil) l_ (volatile! nil) l_button (volatile! nil) l_ (volatile! nil) l_otherButton (volatile! nil) l_ (volatile! nil) l_ (volatile! nil) l_playback (volatile! nil) l_channel (volatile! nil) l_music (volatile! nil) l_angleLayer (volatile! nil) l_previousAngle (volatile! nil) l_angleValue (volatile! nil) l_soundIndex (volatile! nil) l_reference (volatile! nil) l_left (volatile! nil) l_stringField (volatile! nil) l_stringOwner (volatile! nil) l_currentText (volatile! nil) l_serialized (volatile! nil) l_parsed (volatile! nil) l_destinationPath (volatile! nil) l_destinationOwner (volatile! nil) l_globalTextPath (volatile! nil) l_fieldDot (volatile! nil) l_rootField (volatile! nil) l_textPath (volatile! nil) l_textPrefix (volatile! nil) l_numericPath (volatile! nil) l_next (volatile! nil) l_accumulate (volatile! nil) l_stored (volatile! nil) l_prior (volatile! nil) l_result (volatile! nil) l_written (volatile! nil) l_field (volatile! nil) l_root (volatile! nil) l_priorChildValue (volatile! nil) l_path (volatile! nil) l_variableOwner (volatile! nil) l_oldValue (volatile! nil) l_previous (volatile! nil) l_operand (volatile! nil) l_touchScreenFactory (volatile! nil) l_end (volatile! nil) l_animationIndex (volatile! nil) l_frame (volatile! nil) l_ (volatile! nil) l_player (volatile! nil) l_controllerPlayer (volatile! nil) l_controllerType (volatile! nil) l_controllerName (volatile! nil) l_length (volatile! nil) l_offset (volatile! nil) l_requireHit (volatile! nil) l_pointX (volatile! nil) l_pointY (volatile! nil) l_ (volatile! nil) l_matchRequired (volatile! nil) l_visibleOnly (volatile! nil) l_ (volatile! nil) l_joystickPressed (volatile! nil) l_ (volatile! nil) l_joystick (volatile! nil) l_swipe (volatile! nil) l_ (volatile! nil) l_booleanOwner (volatile! nil) l_current (volatile! nil) l_variable (volatile! nil) l_ (volatile! nil) l_item (volatile! nil) l_itemCount (volatile! nil) l_first (volatile! nil) l_parents (volatile! nil) l_matches (volatile! nil) l_found (volatile! nil) l_attached (volatile! nil) l_ (volatile! nil) l_parent (volatile! nil) l_ (volatile! nil) l_child (volatile! nil) l_ (volatile! nil) l_ (volatile! nil) l_destinationsForDistance (volatile! nil) l_distanceLimit (volatile! nil) l_dx (volatile! nil) l_dy (volatile! nil) l_ (volatile! nil) l_to (volatile! nil) l_ (volatile! nil) l_from (volatile! nil) l_sources (volatile! nil) l_source (volatile! nil) l_linked (volatile! nil) l_foundLink (volatile! nil) l_ (volatile! nil) l_ (volatile! nil) l_linkedPartners (volatile! nil) l_ (volatile! nil) l_partner (volatile! nil) l_ (volatile! nil) l_ (volatile! nil) l_ (volatile! nil) l_linkedOwner (volatile! nil) l_partners (volatile! nil) l_nearest (volatile! nil) l_ (volatile! nil) l_second (volatile! nil) l_ (volatile! nil) l_sprites (volatile! nil) l_canvas (volatile! nil) l_focus (volatile! nil) l_camera (volatile! nil) l_width (volatile! nil) l_height (volatile! nil) l_top (volatile! nil) l_physicsTarget (volatile! nil) l_sign (volatile! nil) l_scale (volatile! nil) l_layerScale (volatile! nil)](JR/method
        (JR/fset this :context l_picked)
        (JR/invoke (JR/fget this :selection) :jm_clear_0)
        (JR/fset this :selected 0)
        (if (and (not (JR/invoke (JR/fget this :directoryResult) :jm_isEmpty_0)) (not (JR/invoke (JR/sget 'GDDirectories "OK") :jm_equals_1 (JR/invoke (JR/fget this :variables) :jm_get_2 (JR/fget this :scene) (JR/fget this :directoryResult)))))
            (do
            (JR/jreturn false)))
        (if (or (or (or (JR/sequals (JR/fget this :type) "Absorbus::PlaceImage") (JR/sequals (JR/fget this :type) "Absorbus::RemoveWithImage")) (JR/sequals (JR/fget this :type) "Absorbus::Absorb")) (JR/sequals (JR/fget this :type) "Absorbus::AreGoingNearer"))
            (do
            (JR/jreturn (not= (JR/fget this :inverted) (JR/scall 'GDAbsorbus :jm_execute_5 this (JR/fget this :type) l_picked (JR/fget this :absorptionSource) (JR/fget this :absorptionTarget))))))
        (if (JR/invoke (JR/fget this :type) :jm_startsWith_1 "JointConnector::")
            (do
            (JR/jreturn (JR/scall 'GDJointConnector :jm_execute_4 this (JR/fget this :type) l_picked l_index))))
        (if (or (JR/sequals (JR/fget this :type) "DungeonGenerator::GenerateDungeonRooms") (JR/sequals (JR/fget this :type) "DungeonGenerator::GenerateDungeonCave"))
            (do
            (JR/jreturn (JR/scall 'GDDungeonGenerator :jm_generate_4 this (JR/invoke (JR/fget this :type) :jm_endsWith_1 "Cave") (JR/fget this :namedObjects) (JR/fget this :dungeonImages)))))
        (if (JR/sequals (JR/fget this :type) "DungeonGenerator::IsRoomEntrance")
            (do
            (JR/invoke this :jm_collect_2 (GDInstruction/jm_p_1 this 1) (JR/fget this :selection))
            (JR/jreturn (not= (JR/fget this :inverted) (and (not (JR/invoke (JR/fget this :selection) :jm_isEmpty_0)) (not (== (JR/invoke this :jm_numericVariable_2 (JR/fget (JR/invoke this :jm_sourceLayer_1 (JR/fget this :selection)) :gdObject) "__DungeonGenerator.IsRoomEntrance") 0.0)))))))
        (if (JR/invoke (JR/fget this :type) :jm_startsWith_1 "DialogueTree::")
            (do
            (JR/jreturn (not= (JR/fget this :inverted) (JR/invoke (JR/fget (JR/fget this :state) :dialogue) :jm_execute_3 this (JR/invoke (JR/fget this :type) :jm_substring_1 (JR/slength "DialogueTree::")) (JR/invoke (JR/fget this :state) :jm_frameIndex_0))))))
        (if (JR/invoke (JR/fget this :type) :jm_startsWith_1 "BoidsMovement::BoidsMovement::")
            (do
            (vreset! l_operation (JR/invoke (JR/fget this :type) :jm_substring_1 (unchecked-int (unchecked-add (JR/invoke (JR/fget this :type) :jm_lastIndexOf_1 "::") 2))))
            (if (JR/sequals "MoveToObject" @l_operation)
                (do
                (JR/invoke this :jm_collect_2 (GDInstruction/jm_p_1 this 2) (JR/fget this :selection))
                (if (JR/invoke (JR/fget this :selection) :jm_isEmpty_0)
                    (do
                    (JR/jreturn false)))
                (vreset! l_target (JR/invoke (JR/fget this :selection) :jm_get_1 0))
                (JR/invoke this :jm_collect_2 (GDInstruction/jm_p_1 this 0) (JR/fget this :selection))
                (vreset! l_weight (GDInstruction/jm_n_1 this 3))
                (let [jfe_N163026 (JR/invoke (JR/fget this :selection) :jm_iterator_0)]
                    (JR/jwhile false false (JR/invoke jfe_N163026 :jm_hasNext_0) (vreset! l_bird (JR/invoke jfe_N163026 :jm_next_0))
                    (JR/invoke (JR/fget (JR/fget this :state) :flock) :jm_seek_3 @l_bird @l_target @l_weight))))
                (if (JR/sequals "MoveToPosition" @l_operation)
                (do
                (vreset! l_x (GDInstruction/jm_n_1 this 2))
                (vreset! l_y (GDInstruction/jm_n_1 this 3))
                (vreset! l_weight (GDInstruction/jm_n_1 this 4))
                (JR/invoke this :jm_collect_2 (GDInstruction/jm_p_1 this 0) (JR/fget this :selection))
                (let [jfe_N162660 (JR/invoke (JR/fget this :selection) :jm_iterator_0)]
                    (JR/jwhile false false (JR/invoke jfe_N162660 :jm_hasNext_0) (vreset! l_bird (JR/invoke jfe_N162660 :jm_next_0))
                    (JR/invoke (JR/fget (JR/fget this :state) :flock) :jm_seek_4 @l_bird @l_x @l_y @l_weight))))
                (if (JR/sequals "AvoidObject" @l_operation)
                (do
                (vreset! l_radius (GDInstruction/jm_n_1 this 3))
                (vreset! l_weight (GDInstruction/jm_n_1 this 4))
                (vreset! l_obstacles (JR/jvm-new java.util.ArrayList))
                (JR/invoke this :jm_collect_2 (GDInstruction/jm_p_1 this 2) @l_obstacles)
                (JR/invoke this :jm_collect_2 (GDInstruction/jm_p_1 this 0) (JR/fget this :selection))
                (let [jfe_N162222 (JR/invoke (JR/fget this :selection) :jm_iterator_0)]
                    (JR/jwhile false false (JR/invoke jfe_N162222 :jm_hasNext_0) (vreset! l_bird (JR/invoke jfe_N162222 :jm_next_0))
                    (let [jfe_N162230 (JR/invoke @l_obstacles :jm_iterator_0)]
                        (JR/jwhile false false (JR/invoke jfe_N162230 :jm_hasNext_0) (vreset! l_obstacle (JR/invoke jfe_N162230 :jm_next_0))
                        (if (not (JR/eq @l_bird @l_obstacle))
                            (do
                            (JR/invoke (JR/fget (JR/fget this :state) :flock) :jm_avoid_5 @l_bird (JR/invoke (JR/fget @l_obstacle :gdObject) :jm_CenterX_0) (JR/invoke (JR/fget @l_obstacle :gdObject) :jm_CenterY_0) @l_radius @l_weight))))))))
                (if (JR/invoke @l_operation :jm_startsWith_1 "Set")
                (do
                (JR/invoke this :jm_collect_2 (GDInstruction/jm_p_1 this 0) (JR/fget this :selection))
                (vreset! l_key (JR/invoke @l_operation :jm_substring_1 3))
                (vreset! l_value (GDInstruction/jm_n_1 this 2))
                (let [jfe_N161858 (JR/invoke (JR/fget this :selection) :jm_iterator_0)]
                    (JR/jwhile false false (JR/invoke jfe_N161858 :jm_hasNext_0) (vreset! l_bird (JR/invoke jfe_N161858 :jm_next_0))
                    (JR/invoke (JR/fget (JR/fget this :state) :flock) :jm_set_3 @l_bird @l_key @l_value))))))))
            (JR/jreturn true)))
        (if (or (JR/sequals (JR/fget this :type) "GameOverDialog::GameOverDialog::SetScore") (JR/sequals (JR/fget this :type) "GameOverDialog::GameOverDialog::IsRetryClicked"))
            (do
            (JR/invoke this :jm_collect_2 (GDInstruction/jm_p_1 this 0) (JR/fget this :selection))
            (vreset! l_accepted false)
            (let [jfe_N163289 (JR/invoke (JR/fget this :selection) :jm_iterator_0)]
                (JR/jwhile false true (JR/invoke jfe_N163289 :jm_hasNext_0) (vreset! l_dialogLayer (JR/invoke jfe_N163289 :jm_next_0))
                (vreset! l_gameOver (JR/fget @l_dialogLayer :gameOverDialog))
                (if (JR/eq @l_gameOver (JR/sget 'GDGameOverDialog "EMPTY"))
                    (do
                    (JR/jcontinue)))
                (if (JR/invoke (JR/fget this :type) :jm_endsWith_1 "::SetScore")
                    (do
                    (JR/invoke @l_gameOver :jm_setScore_1 (JR/d2i (GDInstruction/jm_n_1 this 1)))
                    (vreset! l_accepted true))
                    (do
                    (vreset! l_accepted (or @l_accepted (JR/invoke @l_gameOver :jm_retryClicked_2 (JR/fget this :state) @l_dialogLayer)))))))
            (JR/jreturn (not= (JR/fget this :inverted) @l_accepted))))
        (if (and (JR/fget (JR/fget (JR/fget this :state) :quests) :enabled) (or (or (or (or (or (or (JR/invoke (JR/fget this :type) :jm_startsWith_1 "InventoryUI::") (JR/invoke (JR/fget this :type) :jm_startsWith_1 "Objectives::")) (JR/invoke (JR/fget this :type) :jm_startsWith_1 "ObjectiveMarker::")) (JR/invoke (JR/fget this :type) :jm_startsWith_1 "PauseMenu::PauseDialog::")) (JR/sequals (JR/fget this :type) "Inventories::SetItemCount")) (JR/sequals (JR/fget this :type) "Inventories::SetIsItemEquipped")) (JR/sequals (JR/fget this :type) "Inventories::RemoveItem")))
            (do
            (JR/jreturn (not= (JR/fget this :inverted) (JR/invoke (JR/fget (JR/fget this :state) :quests) :jm_process_2 this (JR/fget this :type))))))
        (if (JR/invoke (JR/fget this :type) :jm_startsWith_1 "CharacterSelector::CharacterSelector::")
            (do
            (JR/invoke this :jm_collect_2 (GDInstruction/jm_p_1 this 0) (JR/fget this :selection))
            (vreset! l_operation (JR/invoke (JR/fget this :type) :jm_substring_1 (unchecked-int (unchecked-add (JR/invoke (JR/fget this :type) :jm_lastIndexOf_1 "::") 2))))
            (vreset! l_matched false)
            (let [jfe_N164156 (JR/invoke (JR/fget this :selection) :jm_iterator_0)]
                (JR/jwhile false false (JR/invoke jfe_N164156 :jm_hasNext_0) (vreset! l_layer (JR/invoke jfe_N164156 :jm_next_0))
                (if (not (JR/eq (JR/fget @l_layer :characterSelector) (JR/sget 'GDCharacterSelector "EMPTY")))
                    (do
                    (vreset! l_matched (or @l_matched (JR/invoke (JR/fget @l_layer :characterSelector) :jm_process_3 this @l_layer @l_operation)))))))
            (JR/jreturn (not= (JR/fget this :inverted) @l_matched))))
        (if (JR/invoke (JR/fget this :type) :jm_startsWith_1 "WeaponHUD::WeaponHUD::")
            (do
            (JR/jreturn (GDInstruction/jm_weaponHud_0 this))))
        (if (JR/invoke (JR/fget this :type) :jm_startsWith_1 "UpgradePicker::UpgradePicker::")
            (do
            (JR/jreturn (GDInstruction/jm_upgradePicker_0 this))))
        (if (JR/invoke (JR/fget this :type) :jm_startsWith_1 "DialogueBox::DialogueBox::")
            (do
            (JR/jreturn (GDInstruction/jm_dialogueBox_0 this))))
        (if (JR/sequals (JR/fget this :type) "FlashTransitionPainter::FlashTransitionPainter::PaintEffect")
            (do
            (JR/jreturn (GDInstruction/jm_transition_1 this true))))
        (if (JR/sequals (JR/fget this :type) "FlashTransitionPainter::FlashTransitionPainter::PaintEffectIsEnd")
            (do
            (JR/jreturn (GDInstruction/jm_transition_1 this false))))
        (if (or (JR/invoke (JR/fget this :type) :jm_startsWith_1 "Shop::ShopDialog::") (JR/invoke (JR/fget this :type) :jm_startsWith_1 "Shop::CurrencyCounter::"))
            (do
            (JR/jreturn (GDInstruction/jm_inventory_0 this))))
        (if (JR/sequals (JR/fget this :type) "FloatingText::FloatingText::SetText")
            (do
            (JR/invoke this :jm_collect_2 (GDInstruction/jm_p_1 this 0) (JR/fget this :selection))
            (if (JR/invoke (JR/fget this :selection) :jm_isEmpty_0)
                (do
                (JR/jreturn false)))
            (vreset! l_label (JR/invoke (JR/fget this :selection) :jm_get_1 (unchecked-int (unchecked-subtract (JR/invoke (JR/fget this :selection) :jm_size_0) 1))))
            (JR/fset @l_label :floatingLabel (GDInstruction/jm_s_1 this 2))
            (JR/invoke (JR/fget (JR/fget this :state) :tweens) :jm_start_8 @l_label "Notice" false (- (double (JR/c2i (JR/invoke @l_label :jm_getYP_0))) (JR/fget this :noticeDistance)) "easeOutQuad" (JR/invoke (JR/fget this :state) :jm_sceneTime_0) (JR/d2l (* 1000.0 (JR/fget this :noticeSeconds))) true)
            (JR/jreturn true)))
        (if (or (JR/invoke (JR/fget this :type) :jm_startsWith_1 "SettingsDialog::") (JR/invoke (JR/fget this :type) :jm_startsWith_1 "PauseMenu::PauseDialog::"))
            (do
            (JR/jreturn (GDInstruction/jm_dialog_0 this))))
        (if (JR/invoke (JR/fget this :type) :jm_startsWith_1 "TitleMenu::TitleMenu::")
            (do
            (vreset! l_name (GDInstruction/jm_p_1 this 0))
            (JR/invoke this :jm_collect_2 @l_name (JR/fget this :selection))
            (vreset! l_check (JR/invoke (JR/fget this :type) :jm_endsWith_1 "::WasAnyButtonClicked"))
            (vreset! l_clicked false)
            (let [jfe_N165394 (JR/invoke (JR/fget this :selection) :jm_iterator_0)]
                (JR/jwhile false true (JR/invoke jfe_N165394 :jm_hasNext_0) (vreset! l_layer (JR/invoke jfe_N165394 :jm_next_0))
                (vreset! l_menu (JR/fget @l_layer :titleMenu))
                (if (JR/eq @l_menu (JR/sget 'GDTitleMenu "EMPTY"))
                    (do
                    (JR/jcontinue)))
                (if (and @l_check (JR/invoke @l_menu :jm_input_2 (JR/fget this :state) @l_layer))
                    (do
                    (JR/invoke (JR/fget (JR/fget this :state) :titleClicks) :jm_put_2 @l_name (JR/invoke @l_menu :jm_clicked_0))
                    (vreset! l_clicked true))
                    (if (JR/invoke (JR/fget this :type) :jm_endsWith_1 "::SetButtonEnabled")
                    (do
                    (JR/invoke @l_menu :jm_enable_2 (GDInstruction/jm_s_1 this 1) (or (JR/invoke "yes" :jm_equalsIgnoreCase_1 (GDInstruction/jm_p_1 this 2)) (JR/invoke "true" :jm_equalsIgnoreCase_1 (GDInstruction/jm_p_1 this 2)))))
                    (if (or (JR/invoke (JR/fget this :type) :jm_endsWith_1 "::ShowMenu") (JR/invoke (JR/fget this :type) :jm_endsWith_1 "::HideMenu"))
                    (do
                    (JR/invoke @l_menu :jm_show_2 @l_layer (JR/invoke (JR/fget this :type) :jm_endsWith_1 "::ShowMenu"))))))))
            (if (and @l_check (not @l_clicked))
                (do
                (JR/invoke (JR/fget (JR/fget this :state) :titleClicks) :jm_remove_1 @l_name)))
            (JR/jreturn (or (not @l_check) (not= (JR/fget this :inverted) @l_clicked)))))
        (if (> (JR/alen (JR/fget this :choiceBounds)) 0)
            (do
            (JR/invoke this :jm_collect_2 (JR/fget this :choiceName) (JR/fget this :selection))
            (let [jfe_N166158 (JR/invoke (JR/fget this :selection) :jm_iterator_0)]
                (JR/jwhile false false (JR/invoke jfe_N166158 :jm_hasNext_0) (vreset! l_choice (JR/invoke jfe_N166158 :jm_next_0))
                (if (JR/invoke (JR/fget this :state) :jm_choiceClicked_2 @l_choice (JR/fget this :choiceBounds))
                    (do
                    (JR/jreturn (not (JR/fget this :inverted)))))))
            (JR/jreturn (JR/fget this :inverted))))
        (if (or (JR/sequals "RTSUnitSelection::IsSelected" (JR/fget this :type)) (JR/sequals "RTSUnitSelection::IsPreSelected" (JR/fget this :type)))
            (do
            (JR/invoke this :jm_collect_2 (GDInstruction/jm_p_1 this 1) (JR/fget this :selection))
            (vreset! l_pending (JR/invoke (JR/fget this :type) :jm_endsWith_1 "::IsPreSelected"))
            (let [jfe_N166468 l_picked jfi_N166468 (volatile! 0)]
                (JR/jfor false false (< @jfi_N166468 (JR/alen jfe_N166468)) (vswap! jfi_N166468 inc) (vreset! l_unit (JR/aget* jfe_N166468 @jfi_N166468))
                (if (and (some? @l_unit) (JR/invoke (JR/fget this :selection) :jm_contains_1 @l_unit))
                    (do
                    (JR/jreturn (not= (JR/fget this :inverted) (JR/invoke (JR/fget (JR/fget this :state) :unitSelection) :jm_contains_2 @l_unit @l_pending)))))))
            (do (vreset! l_i 0)
                (JR/jfor false true (< @l_i (JR/invoke (JR/fget this :selection) :jm_size_0)) (do (JR/vinc l_i 1 :int false))
                (vreset! l_candidate (JR/invoke (JR/fget this :selection) :jm_get_1 @l_i))
                (if (and (>= l_index 0) (not (== @l_i l_index)))
                    (do
                    (JR/jcontinue)))
                (if (not= (JR/fget this :inverted) (JR/invoke (JR/fget (JR/fget this :state) :unitSelection) :jm_contains_2 @l_candidate @l_pending))
                    (do
                    (JR/jreturn true)))))
            (JR/jreturn false)))
        (if (JR/sequals (JR/fget this :type) "TileMapTools::TileIdAtObject")
            (do
            (JR/jreturn (GDInstruction/jm_gridCell_0 this))))
        (if (>= (JR/fget this :sceneConditionArguments) 0)
            (do
            (JR/jreturn (GDInstruction/jm_evaluateSceneCondition_2 this l_index l_picked))))
        (vreset! l_name (GDInstruction/jm_p_1 this 0))
        (let [jswitch (JR/fget this :type) jstart (cond (or (JR/case-eq jswitch "ObjectSlicer::SliceObjectIntoPieces")) 0 (or (JR/case-eq jswitch "CreateByName")) 1 (or (JR/case-eq jswitch "TileMapTools::SnapOnTile")) 2 (or (JR/case-eq jswitch "TileMapTools::SetTileIdAtObject")) 3 (or (JR/case-eq jswitch "TileMapTools::RemoveTileAtObject")) 4 (or (JR/case-eq jswitch "RTSUnitSelection::RTSUnitSelection")) 5 (or (JR/case-eq jswitch "RoomBasedCameraMovement::ActiveRoomChanged")) 6 (or (JR/case-eq jswitch "RoomBasedCameraMovement::IsCameraMoving")) 7 (or (JR/case-eq jswitch "RoomBasedCameraMovement::IsCameraZooming")) 8 (or (JR/case-eq jswitch "RoomBasedCameraMovement::MoveCameraToActiveRoom")) 9 (or (JR/case-eq jswitch "Noise::Create")) 10 (or (JR/case-eq jswitch "Noise::SetSeed")) 11 (or (JR/case-eq jswitch "Noise::SetFrequency")) 12 (or (JR/case-eq jswitch "Noise::SetOctaves")) 13 (or (JR/case-eq jswitch "Noise::SetPersistence")) 14 (or (JR/case-eq jswitch "Noise::SetLacunarity")) 15 (or (JR/case-eq jswitch "Checkpoints::SaveCheckpoint")) 16 (or (JR/case-eq jswitch "Checkpoints::CheckpointExist")) 17 (or (JR/case-eq jswitch "Checkpoints::LoadCheckpoint")) 18 (or (JR/case-eq jswitch "CreateMultipleCopiesOfObject::CreateMultipleCopiesOfObject")) 19 (or (JR/case-eq jswitch "RectangularFloodFill::RectangularFloodFill")) 20 (or (JR/case-eq jswitch "ChatBubble::ChatBubble::DrawChatBubble")) 21 (or (JR/case-eq jswitch "ChatBubble::ChatBubble::DrawChatBubbleWithNameTag")) 22 (or (JR/case-eq jswitch "SpriteMasking::Mask")) 23 (or (JR/case-eq jswitch "SpriteMasking::MaskWithShapePainter")) 24 (or (JR/case-eq jswitch "CurvedMovement::CreatePathFromSvg")) 25 (or (JR/case-eq jswitch "CurvedMovement::ScalePath")) 26 (or (JR/case-eq jswitch "SetSceneVariableAsBoolean")) 27 (or (JR/case-eq jswitch "SceneVariableAsBoolean")) 28 (or (JR/case-eq jswitch "ToggleSceneVariableAsBoolean")) 29 (or (JR/case-eq jswitch "ToggleGlobalVariableAsBoolean")) 30 (or (JR/case-eq jswitch "PushNumber")) 31 (or (JR/case-eq jswitch "SceneVariablePushNumber")) 32 (or (JR/case-eq jswitch "GlobalVariablePushString")) 33 (or (JR/case-eq jswitch "PushString")) 34 (or (JR/case-eq jswitch "ArrayTools::AppendAll")) 35 (or (JR/case-eq jswitch "ArrayTools::ObjectShuffle")) 36 (or (JR/case-eq jswitch "ArrayTools::Shuffle")) 37 (or (JR/case-eq jswitch "ArrayTools::Sort")) 38 (or (JR/case-eq jswitch "VariableClearChildren")) 39 (or (JR/case-eq jswitch "ClearVariableChildren")) 40 (or (JR/case-eq jswitch "SceneVariableRemoveAt")) 41 (or (JR/case-eq jswitch "GlobalVariableRemoveAt")) 42 (or (JR/case-eq jswitch "SceneVariableChildCount")) 43 (or (JR/case-eq jswitch "RemoveVariableAt")) 44 (or (JR/case-eq jswitch "VariableRemoveChild")) 45 (or (JR/case-eq jswitch "VariableChildExists2")) 46 (or (JR/case-eq jswitch "VariableChildCount")) 47 (or (JR/case-eq jswitch "CompareArgumentAsNumber")) 48 (or (JR/case-eq jswitch "CopyVariableToArgument")) 49 (or (JR/case-eq jswitch "CopyVariableToArgument2")) 50 (or (JR/case-eq jswitch "CopyArgumentToVariable2")) 51 (or (JR/case-eq jswitch "SendAsyncRequest")) 52 (or (JR/case-eq jswitch "UnloadFile")) 53 (or (JR/case-eq jswitch "SpatialSound::SetSoundPosition")) 54 (or (JR/case-eq jswitch "SpatialSound::SetListenerPosition")) 55 (or (JR/case-eq jswitch "GlobalVariableAsBoolean")) 56 (or (JR/case-eq jswitch "SetGlobalVariableAsBoolean")) 57 (or (JR/case-eq jswitch "GlobalVolume")) 58 (or (JR/case-eq jswitch "Toolbar::SelectedTool")) 59 (or (JR/case-eq jswitch "Toolbar::SetTool")) 60 (or (JR/case-eq jswitch "Toolbar::UpdateToolSelection")) 61 (or (JR/case-eq jswitch "SetGlobalVolume")) 62 (or (JR/case-eq jswitch "ModGlobalVolume")) 63 (or (JR/case-eq jswitch "SetSoundChannelPitch")) 64 (or (JR/case-eq jswitch "SetSoundChannelVolume")) 65 (or (JR/case-eq jswitch "SetMusicChannelVolume")) 66 (or (JR/case-eq jswitch "ModVolumeMusicCanal")) 67 (or (JR/case-eq jswitch "ModPitchMusicChannel")) 68 (or (JR/case-eq jswitch "ModPlayingOffsetMusicChannel")) 69 (or (JR/case-eq jswitch "ModPlayingOffsetSoundChannel")) 70 (or (JR/case-eq jswitch "SoundChannelPlayingOffset")) 71 (or (JR/case-eq jswitch "MusicChannelPlayingOffset")) 72 (or (JR/case-eq jswitch "SoundChannelPitch")) 73 (or (JR/case-eq jswitch "StopSoundChannel")) 74 (or (JR/case-eq jswitch "StopMusicChannel")) 75 (or (JR/case-eq jswitch "UnloadAllAudio")) 76 (or (JR/case-eq jswitch "MusicPlaying")) 77 (or (JR/case-eq jswitch "MusicPaused")) 78 (or (JR/case-eq jswitch "SoundChannelVolume")) 79 (or (JR/case-eq jswitch "MusicChannelVolume")) 80 (or (JR/case-eq jswitch "MusicCanalVolume")) 81 (or (JR/case-eq jswitch "FileSystem::MakeDirectory")) 82 (or (JR/case-eq jswitch "FileSystem.MakeDirectory")) 83 (or (JR/case-eq jswitch "Screenshot::TakeScreenshot")) 84 (or (JR/case-eq jswitch "ShowLayer")) 85 (or (JR/case-eq jswitch "HideLayer")) 86 (or (JR/case-eq jswitch "LayerVisible")) 87 (or (JR/case-eq jswitch "SetWindowTitle")) 88 (or (JR/case-eq jswitch "SetAdaptGameResolutionAtRuntime")) 89 (or (JR/case-eq jswitch "SetGameResolutionResizeMode")) 90 (or (JR/case-eq jswitch "HideCursor")) 91 (or (JR/case-eq jswitch "CacheSouris")) 92 (or (JR/case-eq jswitch "ShowCursor")) 93 (or (JR/case-eq jswitch "MontreSouris")) 94 (or (JR/case-eq jswitch "IsMouseInsideCanvas")) 95 (or (JR/case-eq jswitch "CameraBorderLeft")) 96 (or (JR/case-eq jswitch "CameraBorderTop")) 97 (or (JR/case-eq jswitch "CameraBorderRight")) 98 (or (JR/case-eq jswitch "CameraBorderBottom")) 99 (or (JR/case-eq jswitch "CameraAngle")) 100 (or (JR/case-eq jswitch "SetCameraAngle")) 101 (or (JR/case-eq jswitch "RotateCamera")) 102 (or (JR/case-eq jswitch "SetGameResolutionSize")) 103 (or (JR/case-eq jswitch "FollowObjectsWithCamera::FollowObjectsWithCamera")) 104 (or (JR/case-eq jswitch "FollowObjectsWithCamera::FollowMultipleObjectsWithCamera")) 105 (or (JR/case-eq jswitch "CopyCameraSettings::CopyCameraSettings")) 106 (or (JR/case-eq jswitch "TravelToRandomPositions::TravelToRandomPositions")) 107 (or (JR/case-eq jswitch "Tween::TweenSceneVariableNumber3")) 108 (or (JR/case-eq jswitch "Tween::TweenCameraPosition")) 109 (or (JR/case-eq jswitch "ZoomCamera")) 110 (or (JR/case-eq jswitch "SetCameraCenterX")) 111 (or (JR/case-eq jswitch "SetCameraCenterY")) 112 (or (JR/case-eq jswitch "ClampCamera")) 113 (or (JR/case-eq jswitch "DragCameraWithPointer::DragCameraWithPointer")) 114 (or (JR/case-eq jswitch "PauseMusicChannel")) 115 (or (JR/case-eq jswitch "ResumeMusicChannel")) 116 (or (JR/case-eq jswitch "RePlaySoundCanal")) 117 (or (JR/case-eq jswitch "PauseSoundCanal")) 118 (or (JR/case-eq jswitch "FadeMusicVolume")) 119 (or (JR/case-eq jswitch "FadeSoundVolume")) 120 (or (JR/case-eq jswitch "MouseX")) 121 (or (JR/case-eq jswitch "CursorX")) 122 (or (JR/case-eq jswitch "MouseY")) 123 (or (JR/case-eq jswitch "SourisY")) 124 (or (JR/case-eq jswitch "SoundPaused")) 125 (or (JR/case-eq jswitch "SoundStopped")) 126 (or (JR/case-eq jswitch "SoundPlaying")) 127 (or (JR/case-eq jswitch "VarScene")) 128 (or (JR/case-eq jswitch "NumberVariable")) 129 (or (JR/case-eq jswitch "StringVariable")) 130 (or (JR/case-eq jswitch "SetStringVariable")) 131 (or (JR/case-eq jswitch "JSONToVariableStructure2")) 132 (or (JR/case-eq jswitch "JSONToGlobalVariableStructure")) 133 (or (JR/case-eq jswitch "ModVarGlobalTxt")) 134 (or (JR/case-eq jswitch "ModVarGlobal")) 135 (or (JR/case-eq jswitch "ModVarSceneTxt")) 136 (or (JR/case-eq jswitch "ModVarScene")) 137 (or (JR/case-eq jswitch "SetNumberVariable")) 138 (or (JR/case-eq jswitch "PinchGesture::IsPinching")) 139 (or (JR/case-eq jswitch "TouchX")) 140 (or (JR/case-eq jswitch "TouchY")) 141 (or (JR/case-eq jswitch "HasTouchEnded")) 142 (or (JR/case-eq jswitch "SystemInfo::HasTouchScreen")) 143 (or (JR/case-eq jswitch "SystemInfo::IsPreview")) 144 (or (JR/case-eq jswitch "AnyKeyReleased")) 145 (or (JR/case-eq jswitch "VoiceRecognition::StartListening")) 146 (or (JR/case-eq jswitch "VoiceRecognition::OnSuccess")) 147 (or (JR/case-eq jswitch "VoiceRecognition::OnError")) 148 (or (JR/case-eq jswitch "Gamepads::C_Any_Button_pressed")) 149 (or (JR/case-eq jswitch "Gamepads::C_Button_released")) 150 (or (JR/case-eq jswitch "SpriteMultitouchJoystick::StickForce")) 151 (or (JR/case-eq jswitch "SpriteMultitouchJoystick::StickAngle")) 152 (or (JR/case-eq jswitch "Gamepads::StickForce")) 153 (or (JR/case-eq jswitch "Gamepads::IsButtonJustPressed")) 154 (or (JR/case-eq jswitch "Gamepads::C_any_button_released")) 155 (or (JR/case-eq jswitch "SpriteMultitouchJoystick::HasTouchStartedOnScreenSide")) 156 (or (JR/case-eq jswitch "Player::IsSteppingOnFloor")) 157 (or (JR/case-eq jswitch "MousePointerLock::RequestPointerLock")) 158 (or (JR/case-eq jswitch "MousePointerLock::ExitPointerLock")) 159 (or (JR/case-eq jswitch "MousePointerLock::isPointerActuallyLocked")) 160 (or (JR/case-eq jswitch "MousePointerLock::isPointerLockUnavailable")) 161 (or (JR/case-eq jswitch "MousePointerLock::isPointerLocked")) 162 (or (JR/case-eq jswitch "MousePointerLock::isEmulatingPointerLock")) 163 (or (JR/case-eq jswitch "MousePointerLock::IsMoving")) 164 (or (JR/case-eq jswitch "MousePointerLock::MovementX")) 165 (or (JR/case-eq jswitch "MousePointerLock::MovementY")) 166 (or (JR/case-eq jswitch "MousePointerLock::TouchSpeedFactor")) 167 (or (JR/case-eq jswitch "MousePointerLock::SetMovementX")) 168 (or (JR/case-eq jswitch "MousePointerLock::SetMovementY")) 169 (or (JR/case-eq jswitch "MousePointerLock::SetTouchSpeedFactor")) 170 (or (JR/case-eq jswitch "CursorMovement::CursorIsMoving")) 171 (or (JR/case-eq jswitch "CursorMovement::CursorStayStill")) 172 (or (JR/case-eq jswitch "Gamepads::C_Controller_X_is_connected")) 173 (or (JR/case-eq jswitch "Gamepads::C_Controller_type")) 174 (or (JR/case-eq jswitch "Gamepads::C_Axis_pushed")) 175 (or (JR/case-eq jswitch "SpriteMultitouchJoystick::IsDirectionPushed4Way")) 176 (or (JR/case-eq jswitch "Gamepads::C_Button_pressed")) 177 (or (JR/case-eq jswitch "SpriteMultitouchJoystick::IsButtonPressed")) 178 (or (JR/case-eq jswitch "BackButton::onBackButtonPressed")) 179 (or (JR/case-eq jswitch "KeyFromTextPressed")) 180 (or (JR/case-eq jswitch "KeyPressed")) 181 (or (JR/case-eq jswitch "DeviceVibration::StartVibration")) 182 (or (JR/case-eq jswitch "DeviceVibration::StartVibrationPattern")) 183 (or (JR/case-eq jswitch "SaveState::SetVariableSaveConfiguration")) 184 (or (JR/case-eq jswitch "SaveState::SaveJustSucceeded")) 185 (or (JR/case-eq jswitch "SaveState::SaveJustFailed")) 186 (or (JR/case-eq jswitch "SaveState::LoadJustSucceeded")) 187 (or (JR/case-eq jswitch "SaveState::LoadJustFailed")) 188 (or (JR/case-eq jswitch "SaveState::TimeSinceLastSave")) 189 (or (JR/case-eq jswitch "SaveState::TimeSinceLastLoad")) 190 (or (JR/case-eq jswitch "DeviceSensors::ActivateOrientationListener")) 191 (or (JR/case-eq jswitch "DeviceSensors::DeactivateOrientationListener")) 192 (or (JR/case-eq jswitch "DeviceSensors::OrientationSensorActive")) 193 (or (JR/case-eq jswitch "DeviceVibration::StopVibration")) 194 (or (JR/case-eq jswitch "ResetTimer")) 195 (or (JR/case-eq jswitch "NoCollisionPoint")) 196 (or (JR/case-eq jswitch "AnyCollisionPoint")) 197 (or (JR/case-eq jswitch "NoCursorOnVisibleObject")) 198 (or (JR/case-eq jswitch "NoCursorOnObject")) 199 (or (JR/case-eq jswitch "CursorOnAny")) 200 (or (JR/case-eq jswitch "NoJoystickPressed")) 201 (or (JR/case-eq jswitch "SpriteMultitouchJoystick::SpriteMultitouchJoystick::IsPressed")) 202 (or (JR/case-eq jswitch "MouseButtonFromTextPressed")) 203 (or (JR/case-eq jswitch "SourisBouton")) 204 (or (JR/case-eq jswitch "MouseButtonPressed")) 205 (or (JR/case-eq jswitch "SwipeGesture::EnableSwipeDetection")) 206 (or (JR/case-eq jswitch "SwipeGesture::SetLayer")) 207 (or (JR/case-eq jswitch "SwipeGesture::DrawSwipe")) 208 (or (JR/case-eq jswitch "SwipeGesture::IsSwipeInProgress")) 209 (or (JR/case-eq jswitch "SwipeGesture::HasSwipeJustEnded")) 210 (or (JR/case-eq jswitch "SwipeGesture::SwipeDirection_4way")) 211 (or (JR/case-eq jswitch "SwipeGesture::Distance")) 212 (or (JR/case-eq jswitch "SwipeGesture::Duration")) 213 (or (JR/case-eq jswitch "AnyKeyPressed")) 214 (or (JR/case-eq jswitch "NbObjet")) 215 (or (JR/case-eq jswitch "KeyReleased")) 216 (or (JR/case-eq jswitch "MouseButtonReleased")) 217 (or (JR/case-eq jswitch "Physics2::GravityY")) 218 (or (JR/case-eq jswitch "Physics2::PrismaticJointLimitsEnabled")) 219 (or (JR/case-eq jswitch "Physics2::PrismaticJointMotorEnabled")) 220 (or (JR/case-eq jswitch "Physics2::RevoluteJointLimitsEnabled")) 221 (or (JR/case-eq jswitch "Physics2::RevoluteJointMotorEnabled")) 222 (or (JR/case-eq jswitch "Physics2::WheelJointMotorEnabled")) 223 (or (JR/case-eq jswitch "Physics2::DistanceJointDampingRatio")) 224 (or (JR/case-eq jswitch "Physics2::DistanceJointFrequency")) 225 (or (JR/case-eq jswitch "Physics2::DistanceJointLength")) 226 (or (JR/case-eq jswitch "Physics2::EnablePrismaticJointLimits")) 227 (or (JR/case-eq jswitch "Physics2::EnablePrismaticJointMotor")) 228 (or (JR/case-eq jswitch "Physics2::EnableRevoluteJointMotor")) 229 (or (JR/case-eq jswitch "Physics2::EnableWheelJointMotor")) 230 (or (JR/case-eq jswitch "Physics2::FrictionJointMaxForce")) 231 (or (JR/case-eq jswitch "Physics2::FrictionJointMaxTorque")) 232 (or (JR/case-eq jswitch "Physics2::GearJointRatio")) 233 (or (JR/case-eq jswitch "Physics2::MotorJointAngularOffset")) 234 (or (JR/case-eq jswitch "Physics2::MotorJointCorrectionFactor")) 235 (or (JR/case-eq jswitch "Physics2::MotorJointMaxForce")) 236 (or (JR/case-eq jswitch "Physics2::MotorJointMaxTorque")) 237 (or (JR/case-eq jswitch "Physics2::MotorJointOffset")) 238 (or (JR/case-eq jswitch "Physics2::MouseJointDampingRatio")) 239 (or (JR/case-eq jswitch "Physics2::MouseJointFrequency")) 240 (or (JR/case-eq jswitch "Physics2::MouseJointMaxForce")) 241 (or (JR/case-eq jswitch "Physics2::PrismaticJointLimits")) 242 (or (JR/case-eq jswitch "Physics2::PrismaticJointMaxMotorForce")) 243 (or (JR/case-eq jswitch "Physics2::PrismaticJointMotorSpeed")) 244 (or (JR/case-eq jswitch "Physics2::RevoluteJointLimits")) 245 (or (JR/case-eq jswitch "Physics2::RevoluteJointMaxMotorTorque")) 246 (or (JR/case-eq jswitch "Physics2::RopeJointMaxLength")) 247 (or (JR/case-eq jswitch "Physics2::WeldJointDampingRatio")) 248 (or (JR/case-eq jswitch "Physics2::WeldJointFrequency")) 249 (or (JR/case-eq jswitch "Physics2::WheelJointDampingRatio")) 250 (or (JR/case-eq jswitch "Physics2::WheelJointFrequency")) 251 (or (JR/case-eq jswitch "Physics2::RevoluteJointMotorSpeed")) 252 (or (JR/case-eq jswitch "Physics2::EnableRevoluteJointLimits")) 253 (or (JR/case-eq jswitch "Physics2::WheelJointMaxMotorTorque")) 254 (or (JR/case-eq jswitch "Physics2::WheelJointMotorSpeed")) 255 (or (JR/case-eq jswitch "Physics2::Gravity")) 256 (or (JR/case-eq jswitch "Physics2::TimeScale")) 257 (or (JR/case-eq jswitch "Physics2::JointReactionForce")) 258 (or (JR/case-eq jswitch "Physics2::MouseJointTarget")) 259 (or (JR/case-eq jswitch "Physics2::Remove joint")) 260 (or (JR/case-eq jswitch "HasAnyTouchOrMouseStarted")) 261 (or (JR/case-eq jswitch "HasAnyTouchStarted")) 262 (or (JR/case-eq jswitch "KeyFromTextJustPressed")) 263 (or (JR/case-eq jswitch "SetBooleanVariable")) 264 (or (JR/case-eq jswitch "BooleanVariable")) 265 (or (JR/case-eq jswitch "VarGlobalTxt")) 266 (or (JR/case-eq jswitch "BuiltinCommonInstructions::CompareStrings")) 267 (or (JR/case-eq jswitch "TimerPaused")) 268 (or (JR/case-eq jswitch "PauseTimer")) 269 (or (JR/case-eq jswitch "UnPauseTimer")) 270 (or (JR/case-eq jswitch "RepeatEveryXSeconds::Repeat")) 271 (or (JR/case-eq jswitch "Timer")) 272 (or (JR/case-eq jswitch "KeyFromTextReleased")) 273 (or (JR/case-eq jswitch "CompareTimer")) 274 (or (JR/case-eq jswitch "Inventories::HasItem")) 275 (or (JR/case-eq jswitch "Inventories::AddItem")) 276 (or (JR/case-eq jswitch "Inventories::RemoveItem")) 277 (or (JR/case-eq jswitch "Sticker::IsStuck")) 278 (or (JR/case-eq jswitch "Sticker::Sticker::IsStuck")) 279 (or (JR/case-eq jswitch "Distance")) 280 (or (JR/case-eq jswitch "LinkTools::LinkPathFinding::MoveTo")) 281 (or (JR/case-eq jswitch "LinkTools::LinkPathFinding::ForgetPath")) 282 (or (JR/case-eq jswitch "LinkTools::LinkPathFinding::HasReachedNode")) 283 (or (JR/case-eq jswitch "LinkTools::LinkPathFinding::HasReachedDestination")) 284 (or (JR/case-eq jswitch "LinkTools::LinkPathFinding::IsMoving")) 285 (or (JR/case-eq jswitch "LinkTools::CanReach")) 286 (or (JR/case-eq jswitch "LinkTools::CanReachWithMaxWeight")) 287 (or (JR/case-eq jswitch "LinkTools::CanReachWithMaxLength")) 288 (or (JR/case-eq jswitch "Isometry::SnapObjectToIsometricVirtualGrid")) 289 (or (JR/case-eq jswitch "LinkTools::LinkIsometricRectangularNeighbors")) 290 (or (JR/case-eq jswitch "MinesweeperFunctions::CalculateGridNeighbors")) 291 (or (JR/case-eq jswitch "LinkTools::LinkHexagonalNeighbors")) 292 (or (JR/case-eq jswitch "LinkedObjects::PickObjectsLinkedTo")) 293 (or (JR/case-eq jswitch "LinkedObjects::RemoveLinkBetween")) 294 (or (JR/case-eq jswitch "LinkedObjects::RemoveAllLinksOf")) 295 (or (JR/case-eq jswitch "RectangleMovement::MoveToNearestCorner")) 296 (or (JR/case-eq jswitch "RectangleMovement::MoveAlongBorderOfObject")) 297 (or (JR/case-eq jswitch "LinkedObjects::LinkObjects")) 298 (or (JR/case-eq jswitch "CharacterMovement::ChooseAnimationDirection")) 299 (or (JR/case-eq jswitch "PickRandomInstance")) 300 (or (JR/case-eq jswitch "AjoutHasard")) 301 (or (JR/case-eq jswitch "ObjectStack::Contains")) 302 (or (JR/case-eq jswitch "ObjectStack::ContainsAt")) 303 (or (JR/case-eq jswitch "ObjectStack::HasOnTop")) 304 (or (JR/case-eq jswitch "ObjectStack::ContainsBetween")) 305 (or (JR/case-eq jswitch "SnapToGrid::SnapObjectToVirtualGrid")) 306 (or (JR/case-eq jswitch "AjoutObjConcern")) 307 (or (JR/case-eq jswitch "PickAllInstances")) 308 (or (JR/case-eq jswitch "Raycaster3D::RaycastFromCameraCenter")) 309 (or (JR/case-eq jswitch "SceneInstancesCount")) 310 (or (JR/case-eq jswitch "BuiltinCommonInstructions::CompareNumbers")) 311 (or (JR/case-eq jswitch "Egal")) 312 (or (JR/case-eq jswitch "RenderToSprite::RenderObject")) 313 (or (JR/case-eq jswitch "AllBinaryProject::Show")) 314 (or (JR/case-eq jswitch "RenderToSprite::RenderScene")) 315 (or (JR/case-eq jswitch "FixCamera")) 316 (or (JR/case-eq jswitch "CentreCamera")) 317 (or (JR/case-eq jswitch "CenterCameraOnObject")) 318 (or (JR/case-eq jswitch "SceneJustResumed")) 319 (or (JR/case-eq jswitch "WithThreeJS::Rotate3DCameraLikeHead")) 320 (or (JR/case-eq jswitch "ChangeTimeScale")) 321 (or (JR/case-eq jswitch "ChangeLayerTimeScale")) 322 (or (JR/case-eq jswitch "TimeScale")) 323 (or (JR/case-eq jswitch "CameraCenterX")) 324 (or (JR/case-eq jswitch "CameraCenterY")) 325 (or (JR/case-eq jswitch "LayerTimeScale")) 326 :else 327)]
            (JR/catching JR/break-signal (do
            (when (<= jstart 0) (do
                (JR/jreturn (GDInstruction/jm_sliceObjects_1 this l_picked))))
            (when (<= jstart 1) (do
                (do
                    (vreset! l_requested (GDInstruction/jm_s_1 this 2))
                    (if (not (JR/invoke (JR/fget this :namedObjects) :jm_containsKey_1 @l_requested))
                        (do
                        (JR/jreturn false)))
                    (vreset! l_created (JR/invoke (JR/invoke (JR/fget this :namedObjects) :jm_get_1 @l_requested) :jm_create_4 (JR/fget this :state) (JR/d2i (GDInstruction/jm_n_1 this 3)) (JR/d2i (GDInstruction/jm_n_1 this 4)) (GDInstruction/jm_s_1 this 5)))
                    (GDInstruction/jm_pick_2 this l_picked @l_created)
                    (JR/jreturn true))))
            (when (<= jstart 4) (do
                (JR/jreturn (GDInstruction/jm_gridCell_0 this))))
            (when (<= jstart 5) (do
                (do
                    (if (== (JR/alen (JR/fget this :selectionBoxes)) 0)
                        (do
                        (JR/jreturn false)))
                    (vreset! l_boxes (JR/aget* (JR/fget this :selectionBoxes) 0))
                    (if (== (JR/invoke (JR/fget @l_boxes :instances) :jm_size_0) 0)
                        (do
                        (JR/invoke @l_boxes :jm_create_4 (JR/fget this :state) 0 0 (GDInstruction/jm_s_1 this 3))))
                    (vreset! l_painter (JR/invoke (JR/fget @l_boxes :instances) :jm_get_1 0))
                    (JR/fset (JR/fget @l_painter :gdObject) :zOrder (JR/d2i (GDInstruction/jm_n_1 this 4)))
                    (JR/invoke @l_painter :jm_setPosition_3 (JR/invoke @l_painter :jm_getXP_0) (JR/invoke @l_painter :jm_getYP_0) (JR/fget (JR/fget @l_painter :gdObject) :zOrder))
                    (JR/invoke (JR/fget this :state) :jm_updateDepth_1 @l_painter)
                    (JR/invoke this :jm_collect_2 (GDInstruction/jm_p_1 this 1) (JR/fget this :selection))
                    (JR/invoke (JR/fget (JR/fget this :state) :unitSelection) :jm_update_9 (JR/fget this :state) (JR/fget this :selection) @l_painter (JR/invoke (JR/fget this :util) :jm_MouseX_0) (JR/invoke (JR/fget this :util) :jm_MouseY_0) (GDInstruction/jm_p_1 this 7) (GDInstruction/jm_p_1 this 5) (GDInstruction/jm_p_1 this 6) (JR/fget this :boxColor))
                    (JR/jreturn true))))
            (when (<= jstart 6) (do
                (JR/jreturn (not= (JR/fget this :inverted) (JR/fget (JR/fget (JR/fget this :state) :roomCamera) :changed)))))
            (when (<= jstart 7) (do
                (JR/jreturn (not= (JR/fget this :inverted) (JR/fget (JR/fget (JR/fget this :state) :roomCamera) :moving)))))
            (when (<= jstart 8) (do
                (JR/jreturn (not= (JR/fget this :inverted) (JR/fget (JR/fget (JR/fget this :state) :roomCamera) :zooming)))))
            (when (<= jstart 9) (do
                (do
                    (JR/invoke this :jm_collect_2 (GDInstruction/jm_p_1 this 1) (JR/fget this :selection))
                    (vreset! l_triggers (JR/jvm-new java.util.ArrayList))
                    (JR/invoke this :jm_collect_2 (GDInstruction/jm_p_1 this 2) @l_triggers)
                    (if (JR/invoke @l_triggers :jm_isEmpty_0)
                        (do
                        (JR/jreturn false)))
                    (JR/invoke (JR/fget (JR/fget this :state) :roomCamera) :jm_follow_10 (JR/fget this :state) (JR/fget this :selection) (JR/fget (JR/invoke @l_triggers :jm_get_1 0) :gdObject) (GDInstruction/jm_s_1 this 3) (GDInstruction/jm_n_1 this 4) (GDInstruction/jm_n_1 this 5) (GDInstruction/jm_n_1 this 6) (GDInstruction/jm_n_1 this 7) (JR/invoke (JR/fget this :util) :jm_SceneWindowWidth_0) (JR/invoke (JR/fget this :util) :jm_SceneWindowHeight_0))
                    (JR/jreturn true))))
            (when (<= jstart 10) (do
                (JR/invoke (JR/fget (JR/fget this :state) :noiseFrequencies) :jm_putIfAbsent_2 (GDInstruction/jm_s_1 this 1) 1.0)
                (JR/jreturn true)))
            (when (<= jstart 11) (do
                (JR/invoke (JR/fget (JR/fget this :state) :noise) :jm_setSeed_1 (JR/d2i (GDInstruction/jm_n_1 this 1)))
                (JR/jreturn true)))
            (when (<= jstart 12) (do
                (JR/invoke (JR/fget (JR/fget this :state) :noiseFrequencies) :jm_put_2 (GDInstruction/jm_s_1 this 2) (GDInstruction/jm_n_1 this 1))
                (JR/jreturn true)))
            (when (<= jstart 13) (do
                (JR/invoke (JR/fget (JR/fget this :state) :noiseOctaves) :jm_put_2 (GDInstruction/jm_s_1 this 2) (max 1 (JR/d2i (GDInstruction/jm_n_1 this 1))))
                (JR/jreturn true)))
            (when (<= jstart 14) (do
                (JR/invoke (JR/fget (JR/fget this :state) :noisePersistence) :jm_put_2 (GDInstruction/jm_s_1 this 2) (GDInstruction/jm_n_1 this 1))
                (JR/jreturn true)))
            (when (<= jstart 15) (do
                (JR/invoke (JR/fget (JR/fget this :state) :noiseLacunarity) :jm_put_2 (GDInstruction/jm_s_1 this 2) (GDInstruction/jm_n_1 this 1))
                (JR/jreturn true)))
            (when (<= jstart 18) (do
                (do
                    (JR/invoke this :jm_collect_2 (GDInstruction/jm_p_1 this 1) (JR/fget this :selection))
                    (vreset! l_save (JR/invoke (JR/fget this :type) :jm_endsWith_1 "::SaveCheckpoint"))
                    (vreset! l_exists (JR/invoke (JR/fget this :type) :jm_endsWith_1 "::CheckpointExist"))
                    (if (JR/invoke (JR/fget this :selection) :jm_isEmpty_0)
                        (do
                        (JR/jreturn (and @l_exists (JR/fget this :inverted)))))
                    (vreset! l_key (GDInstruction/jm_s_1 this (if @l_save 4 (if @l_exists 2 3))))
                    (vreset! l_horizontal (str (JR/s "__Checkpoints.Position.X") (JR/s @l_key)))
                    (vreset! l_vertical (str (JR/s "__Checkpoints.Position.Y") (JR/s @l_key)))
                    (if @l_save
                        (do
                        (vreset! l_x (GDInstruction/jm_n_1 this 2))
                        (vreset! l_y (GDInstruction/jm_n_1 this 3))
                        (vreset! l_selectedOwner false)
                        (let [jfe_N170030 (JR/invoke (JR/fget this :context) :jm_iterator_0)]
                            (JR/jwhile true false (JR/invoke jfe_N170030 :jm_hasNext_0) (vreset! l_candidate (JR/invoke jfe_N170030 :jm_next_0))
                            (if (JR/invoke (JR/fget this :selection) :jm_contains_1 @l_candidate)
                                (do
                                (vreset! l_selectedOwner true)
                                (JR/jbreak)))))
                        (let [jfe_N170147 (JR/invoke (JR/fget this :selection) :jm_iterator_0)]
                            (JR/jwhile false true (JR/invoke jfe_N170147 :jm_hasNext_0) (vreset! l_owner (JR/invoke jfe_N170147 :jm_next_0))
                            (if (and @l_selectedOwner (not (JR/eq @l_owner (JR/invoke this :jm_sourceLayer_1 (JR/fget this :selection)))))
                                (do
                                (JR/jcontinue)))
                            (JR/invoke (JR/fget this :variables) :jm_set_3 (JR/fget @l_owner :gdObject) @l_horizontal @l_x)
                            (JR/invoke (JR/fget this :variables) :jm_set_3 (JR/fget @l_owner :gdObject) @l_vertical @l_y)))
                        (JR/jreturn true)))
                    (vreset! l_owner (JR/fget (JR/invoke this :jm_sourceLayer_1 (JR/fget this :selection)) :gdObject))
                    (vreset! l_present (and (JR/invoke (JR/fget this :variables) :jm_has_2 @l_owner @l_horizontal) (JR/invoke (JR/fget this :variables) :jm_has_2 @l_owner @l_vertical)))
                    (if @l_exists
                        (do
                        (JR/jreturn (not= (JR/fget this :inverted) @l_present))))
                    (if (and (not @l_present) (or (JR/invoke "yes" :jm_equalsIgnoreCase_1 (GDInstruction/jm_p_1 this 4)) (JR/invoke "true" :jm_equalsIgnoreCase_1 (GDInstruction/jm_p_1 this 4))))
                        (do
                        (JR/jreturn true)))
                    (vreset! l_x (if @l_present (JR/d2i (JR/invoke this :jm_numericVariable_2 @l_owner @l_horizontal)) 0))
                    (vreset! l_y (if @l_present (JR/d2i (JR/invoke this :jm_numericVariable_2 @l_owner @l_vertical)) 0))
                    (vreset! l_targets (JR/jvm-new java.util.ArrayList))
                    (JR/invoke this :jm_collect_2 (GDInstruction/jm_p_1 this 2) @l_targets)
                    (let [jfe_N170999 (JR/invoke @l_targets :jm_iterator_0)]
                        (JR/jwhile false false (JR/invoke jfe_N170999 :jm_hasNext_0) (vreset! l_target (JR/invoke jfe_N170999 :jm_next_0))
                        (JR/invoke @l_target :jm_setPosition_3 @l_x @l_y (JR/invoke @l_target :jm_getZP_0))
                        (JR/invoke @l_target :jm_updateGDObject_1 0)))
                    (JR/jreturn true))))
            (when (<= jstart 19) (do
                (do
                    (vreset! l_copies (JR/invoke (JR/fget this :namedObjects) :jm_get_1 (GDInstruction/jm_p_1 this 1)))
                    (if (nil? @l_copies)
                        (do
                        (JR/jreturn false)))
                    (JR/invoke @l_copies :jm_createGrid_10 (JR/fget this :state) (JR/d2i (GDInstruction/jm_n_1 this 2)) (JR/d2i (GDInstruction/jm_n_1 this 3)) (GDInstruction/jm_n_1 this 4) (GDInstruction/jm_n_1 this 5) (GDInstruction/jm_n_1 this 6) (GDInstruction/jm_n_1 this 7) (GDInstruction/jm_s_1 this 8) (GDInstruction/jm_s_1 this 9) (JR/d2i (GDInstruction/jm_n_1 this 10)))
                    (JR/jreturn true))))
            (when (<= jstart 20) (do
                (do
                    (if (== (JR/alen (JR/fget this :floodTiles)) 0)
                        (do
                        (JR/jreturn false)))
                    (JR/invoke this :jm_collect_2 (GDInstruction/jm_p_1 this 1) (JR/fget this :selection))
                    (let [jfe_N171615 (JR/invoke (JR/fget this :selection) :jm_iterator_0)]
                        (JR/jwhile false false (JR/invoke jfe_N171615 :jm_hasNext_0) (vreset! l_rectangle (JR/invoke jfe_N171615 :jm_next_0))
                        (JR/invoke (JR/aget* (JR/fget this :floodTiles) 0) :jm_fill_6 (JR/fget this :state) (JR/fget @l_rectangle :gdObject) (GDInstruction/jm_n_1 this 3) (GDInstruction/jm_n_1 this 4) (GDInstruction/jm_s_1 this 5) (JR/d2i (GDInstruction/jm_n_1 this 6)))))
                    (JR/jreturn true))))
            (when (<= jstart 22) (do
                (JR/invoke this :jm_collect_2 @l_name (JR/fget this :selection))
                (if (or (JR/invoke (JR/fget this :selection) :jm_isEmpty_0) (JR/eq (JR/fget this :bubble) (JR/sget 'GDChatBubble "NONE")))
                    (do
                    (JR/jreturn false)))
                (JR/invoke (JR/fget this :bubble) :jm_update_4 (JR/d2i (GDInstruction/jm_n_1 this 2)) (JR/d2i (GDInstruction/jm_n_1 this 3)) (GDInstruction/jm_bubbleString_1 this 0) (GDInstruction/jm_bubbleString_1 this 1))
                (JR/jreturn true)))
            (when (<= jstart 23) (do
                (vreset! l_masks (JR/jvm-new java.util.ArrayList))
                (JR/invoke this :jm_collect_2 (GDInstruction/jm_p_1 this 2) @l_masks)
                (if (JR/invoke @l_masks :jm_isEmpty_0)
                    (do
                    (JR/jreturn false)))
                (JR/invoke this :jm_collect_2 (GDInstruction/jm_p_1 this 1) (JR/fget this :selection))
                (let [jfe_N172282 (JR/invoke (JR/fget this :selection) :jm_iterator_0)]
                    (JR/jwhile false false (JR/invoke jfe_N172282 :jm_hasNext_0) (vreset! l_masked (JR/invoke jfe_N172282 :jm_next_0))
                    (JR/invoke @l_masked :jm_clipToSprite_3 (JR/invoke @l_masks :jm_get_1 0) (JR/fget this :maskAnchorX) (JR/fget this :maskAnchorY))))
                (JR/jreturn (not (JR/invoke (JR/fget this :selection) :jm_isEmpty_0)))))
            (when (<= jstart 24) (do
                (vreset! l_painters (JR/jvm-new java.util.ArrayList))
                (JR/invoke this :jm_collect_2 (GDInstruction/jm_p_1 this 2) @l_painters)
                (if (JR/invoke @l_painters :jm_isEmpty_0)
                    (do
                    (JR/jreturn false)))
                (JR/invoke this :jm_collect_2 (GDInstruction/jm_p_1 this 1) (JR/fget this :selection))
                (let [jfe_N172631 (JR/invoke (JR/fget this :selection) :jm_iterator_0)]
                    (JR/jwhile false false (JR/invoke jfe_N172631 :jm_hasNext_0) (vreset! l_masked (JR/invoke jfe_N172631 :jm_next_0))
                    (JR/fset @l_masked :fieldMask (JR/fget (JR/invoke @l_painters :jm_get_1 0) :field))))
                (JR/jreturn (not (JR/invoke (JR/fget this :selection) :jm_isEmpty_0)))))
            (when (<= jstart 25) (do
                (JR/invoke (JR/fget (JR/fget this :state) :curves) :jm_create_2 (GDInstruction/jm_s_1 this 1) (GDInstruction/jm_s_1 this 2))
                (JR/jreturn true)))
            (when (<= jstart 26) (do
                (JR/invoke (JR/fget (JR/fget this :state) :curves) :jm_scale_3 (GDInstruction/jm_s_1 this 1) (GDInstruction/jm_n_1 this 2) (GDInstruction/jm_n_1 this 3))
                (JR/jreturn true)))
            (when (<= jstart 27) (do
                (vreset! l_beforeFlag (if (JR/invoke (JR/fget this :variables) :jm_has_2 (JR/fget this :scene) @l_name) (JR/invoke (JR/fget this :variables) :jm_get_2 (JR/fget this :scene) @l_name) nil))
                (vreset! l_sceneFlag (GDInstruction/jm_flag_1 this (if (JR/instance-of @l_beforeFlag java.lang.Number) (not (== (JR/invoke @l_beforeFlag :jm_doubleValue_0) 0.0)) (JR/invoke true :jm_equals_1 @l_beforeFlag))))
                (if (JR/instance-of @l_beforeFlag java.lang.Number)
                    (do
                    (JR/invoke (JR/fget this :variables) :jm_set_3 (JR/fget this :scene) @l_name (if @l_sceneFlag 1 0)))
                    (do
                    (JR/invoke (JR/fget this :variables) :jm_set_3 (JR/fget this :scene) @l_name @l_sceneFlag)))
                (JR/jreturn true)))
            (when (<= jstart 28) (do
                (vreset! l_flagValue (JR/invoke (JR/fget this :variables) :jm_get_2 (JR/fget this :scene) @l_name))
                (vreset! l_actualFlag (if (JR/instance-of @l_flagValue java.lang.Number) (not (== (JR/invoke @l_flagValue :jm_doubleValue_0) 0.0)) (JR/invoke true :jm_equals_1 @l_flagValue)))
                (JR/jreturn (not= (JR/fget this :inverted) (= @l_actualFlag (java.lang.Boolean/parseBoolean (GDInstruction/jm_p_1 this 1)))))))
            (when (<= jstart 29) (do
                (GDInstruction/jm_toggle_2 this (JR/fget this :scene) @l_name)
                (JR/jreturn true)))
            (when (<= jstart 30) (do
                (GDInstruction/jm_toggle_2 this (JR/fget this :game) @l_name)
                (JR/jreturn true)))
            (when (<= jstart 32) (do
                (JR/invoke (JR/fget this :variables) :jm_resize_5 (if (JR/sequals (JR/fget this :type) "PushNumber") (JR/invoke this :jm_owner_1 @l_name) (JR/fget this :scene)) @l_name 0 (GDInstruction/jm_n_1 this 1) true)
                (JR/jreturn true)))
            (when (<= jstart 34) (do
                (JR/invoke (JR/fget this :variables) :jm_pushString_3 (if (JR/sequals (JR/fget this :type) "GlobalVariablePushString") (JR/fget this :game) (JR/invoke this :jm_owner_1 @l_name)) @l_name (GDInstruction/jm_s_1 this 1))
                (JR/jreturn true)))
            (when (<= jstart 35) (do
                (JR/invoke (JR/fget this :variables) :jm_appendAll_3 (JR/fget this :scene) (GDInstruction/jm_p_1 this 1) (GDInstruction/jm_p_1 this 2))
                (JR/jreturn true)))
            (when (<= jstart 36) (do
                (JR/invoke this :jm_collect_2 (GDInstruction/jm_p_1 this 1) (JR/fget this :selection))
                (let [jfe_N174309 (JR/invoke (JR/fget this :selection) :jm_iterator_0)]
                    (JR/jwhile false false (JR/invoke jfe_N174309 :jm_hasNext_0) (vreset! l_targetLayer (JR/invoke jfe_N174309 :jm_next_0))
                    (JR/invoke (JR/fget this :variables) :jm_reorder_3 (JR/fget @l_targetLayer :gdObject) (GDInstruction/jm_p_1 this 2) true)))
                (JR/jreturn true)))
            (when (<= jstart 38) (do
                (JR/invoke (JR/fget this :variables) :jm_reorder_3 (JR/fget this :scene) (GDInstruction/jm_p_1 this 1) (JR/sequals (JR/fget this :type) "ArrayTools::Shuffle"))
                (JR/jreturn true)))
            (when (<= jstart 40) (do
                (vreset! l_owner (JR/invoke this :jm_owner_1 @l_name))
                (vreset! l_children (JR/invoke (JR/fget this :variables) :jm_get_2 @l_owner @l_name))
                (if (let [ja @l_children] (and (some? ja) (.isArray (class ja)) (not (.isPrimitive (.getComponentType (class ja))))))
                    (do
                    (JR/invoke (JR/fget this :variables) :jm_set_3 @l_owner @l_name (JR/anew "String" 2 0 0)))
                    (if (and (some? @l_children) (JR/invoke (JR/class-name @l_children) :jm_isArray_0))
                    (do
                    (JR/invoke (JR/fget this :variables) :jm_set_3 @l_owner @l_name (java.lang.reflect.Array/newInstance (JR/invoke (JR/class-name @l_children) :jm_getComponentType_0) 0)))
                    (if (JR/instance-of @l_children java.util.HashMap)
                    (do
                    (JR/invoke @l_children :jm_clear_0)))))
                (JR/jreturn true)))
            (when (<= jstart 42) (do
                (JR/invoke (JR/fget this :variables) :jm_removeAt_3 (if (JR/sequals (JR/fget this :type) "GlobalVariableRemoveAt") (JR/fget this :game) (JR/fget this :scene)) @l_name (JR/d2i (GDInstruction/jm_n_1 this 1)))
                (JR/jreturn true)))
            (when (<= jstart 43) (do
                (JR/jreturn (not= (JR/fget this :inverted) (GDInstruction/jm_matches_2 this (JR/invoke (JR/fget this :variables) :jm_count_2 (JR/fget this :scene) @l_name) 1)))))
            (when (<= jstart 44) (do
                (JR/invoke (JR/fget this :variables) :jm_resize_5 (JR/invoke this :jm_owner_1 @l_name) @l_name (JR/d2i (GDInstruction/jm_n_1 this 1)) 0 false)
                (JR/jreturn true)))
            (when (<= jstart 45) (do
                (JR/invoke (JR/fget this :variables) :jm_removeChild_3 (JR/invoke this :jm_owner_1 @l_name) @l_name (GDInstruction/jm_s_1 this 1))
                (JR/jreturn true)))
            (when (<= jstart 46) (do
                (JR/jreturn (not= (JR/fget this :inverted) (JR/invoke (JR/fget this :variables) :jm_has_2 (JR/invoke this :jm_owner_1 @l_name) (str (JR/s (str (JR/s @l_name) (JR/s "."))) (JR/s (GDInstruction/jm_s_1 this 1))))))))
            (when (<= jstart 47) (do
                (JR/jreturn (not= (JR/fget this :inverted) (GDInstruction/jm_matches_2 this (JR/invoke (JR/fget this :variables) :jm_count_2 (JR/invoke this :jm_owner_1 @l_name) @l_name) 1)))))
            (when (<= jstart 48) (do
                (JR/jreturn (not= (JR/fget this :inverted) (GDInstruction/jm_matches_2 this (JR/invoke this :jm_number_1 (JR/scall 'GDInstructionOperands :jm_unquote_1 @l_name)) 1)))))
            (when (<= jstart 50) (do
                (JR/jreturn (GDInstruction/jm_copyToArgument_2 this @l_name (JR/invoke this :jm_structurePath_1 (GDInstruction/jm_p_1 this 1))))))
            (when (<= jstart 51) (do
                (vreset! l_key (JR/scall 'GDInstructionOperands :jm_unquote_1 @l_name))
                (if (not (JR/invoke (JR/fget this :arguments) :jm_containsKey_1 @l_key))
                    (do
                    (JR/jreturn false)))
                (vreset! l_destination (JR/invoke this :jm_structurePath_1 (GDInstruction/jm_p_1 this 1)))
                (JR/invoke (JR/fget this :variables) :jm_set_3 (JR/invoke this :jm_owner_1 @l_destination) @l_destination (GDInstruction/jm_copyValue_1 (JR/invoke (JR/fget this :arguments) :jm_get_1 @l_key)))
                (JR/jreturn true)))
            (when (<= jstart 52) (do
                (JR/invoke (JR/fget this :state) :jm_request_7 (GDInstruction/jm_s_1 this 0) (GDInstruction/jm_s_1 this 1) (GDInstruction/jm_s_1 this 2) (GDInstruction/jm_s_1 this 3) (GDInstruction/jm_p_1 this 4) (GDInstruction/jm_p_1 this 5) (JR/anew "Object" 1 0))
                (JR/jreturn true)))
            (when (<= jstart 53) (do
                (JR/invoke (JR/fget this :state) :jm_unloadStorage_1 (GDInstruction/jm_s_1 this 0))
                (JR/jreturn true)))
            (when (<= jstart 54) (do
                (JR/invoke (JR/fget this :game) :jm_positionSound_4 (JR/d2i (GDInstruction/jm_n_1 this 1)) (GDInstruction/jm_n_1 this 2) (GDInstruction/jm_n_1 this 3) (GDInstruction/jm_n_1 this 4))
                (JR/jreturn true)))
            (when (<= jstart 55) (do
                (JR/invoke (JR/fget this :game) :jm_moveListener_3 (GDInstruction/jm_n_1 this 0) (GDInstruction/jm_n_1 this 1) (GDInstruction/jm_n_1 this 2))
                (JR/jreturn true)))
            (when (<= jstart 56) (do
                (vreset! l_globalFlag (JR/invoke (JR/fget this :variables) :jm_get_2 (JR/fget this :game) @l_name))
                (vreset! l_activeFlag (if (JR/instance-of @l_globalFlag java.lang.Number) (not (== (JR/invoke @l_globalFlag :jm_doubleValue_0) 0.0)) (JR/invoke true :jm_equals_1 @l_globalFlag)))
                (JR/jreturn (not= (JR/fget this :inverted) (= @l_activeFlag (java.lang.Boolean/parseBoolean (GDInstruction/jm_p_1 this 1)))))))
            (when (<= jstart 57) (do
                (JR/invoke (JR/fget this :variables) :jm_set_3 (JR/fget this :game) @l_name (java.lang.Boolean/parseBoolean (GDInstruction/jm_p_1 this 1)))
                (JR/jreturn true)))
            (when (<= jstart 58) (do
                (JR/jreturn (not= (JR/fget this :inverted) (GDInstruction/jm_matches_2 this (JR/invoke (JR/fget this :game) :jm_masterVolume_0) 1)))))
            (when (<= jstart 59) (do
                (JR/jreturn (not= (JR/fget this :inverted) (JR/scall 'GDInstructionOperands :jm_compare_3 (JR/invoke (JR/fget (JR/fget this :state) :selectedTool) :jm_compareTo_1 (GDInstruction/jm_s_1 this 2)) (GDInstruction/jm_p_1 this 1) 0)))))
            (when (<= jstart 60) (do
                (JR/fset (JR/fget this :state) :selectedTool (GDInstruction/jm_s_1 this 2))
                (JR/invoke this :jm_collect_2 (GDInstruction/jm_p_1 this 1) (JR/fget this :selection))
                (let [jfe_N177416 (JR/invoke (JR/fget this :selection) :jm_iterator_0)]
                    (JR/jwhile false false (JR/invoke jfe_N177416 :jm_hasNext_0) (vreset! l_button (JR/invoke jfe_N177416 :jm_next_0))
                    (JR/invoke (JR/fget this :state) :jm_setSwitch_2 @l_button (JR/invoke (JR/fget (JR/fget this :state) :selectedTool) :jm_equals_1 (JR/invoke (JR/fget this :variables) :jm_get_2 (JR/fget @l_button :gdObject) "BuildingName")))))
                (JR/jreturn true)))
            (when (<= jstart 61) (do
                (JR/invoke this :jm_collect_2 (GDInstruction/jm_p_1 this 1) (JR/fget this :selection))
                (let [jfe_N177645 (JR/invoke (JR/fget this :selection) :jm_iterator_0)]
                    (JR/jwhile true false (JR/invoke jfe_N177645 :jm_hasNext_0) (vreset! l_button (JR/invoke jfe_N177645 :jm_next_0))
                    (if (JR/invoke (JR/fget this :state) :jm_justSwitched_2 @l_button true)
                        (do
                        (let [jfe_N177695 (JR/invoke (JR/fget this :selection) :jm_iterator_0)]
                            (JR/jwhile false false (JR/invoke jfe_N177695 :jm_hasNext_0) (vreset! l_otherButton (JR/invoke jfe_N177695 :jm_next_0))
                            (if (not (JR/eq @l_otherButton @l_button))
                                (do
                                (JR/invoke (JR/fget this :state) :jm_setSwitch_2 @l_otherButton false)))))
                        (JR/jbreak)))))
                (JR/fset (JR/fget this :state) :selectedTool "None")
                (let [jfe_N177899 (JR/invoke (JR/fget this :selection) :jm_iterator_0)]
                    (JR/jwhile true false (JR/invoke jfe_N177899 :jm_hasNext_0) (vreset! l_button (JR/invoke jfe_N177899 :jm_next_0))
                    (if (JR/invoke (JR/fget this :state) :jm_checked_1 @l_button)
                        (do
                        (JR/fset (JR/fget this :state) :selectedTool (JR/s (JR/invoke (JR/fget this :variables) :jm_get_2 (JR/fget @l_button :gdObject) "BuildingName")))
                        (JR/jbreak)))))
                (JR/jreturn true)))
            (when (<= jstart 63) (do
                (JR/invoke (JR/fget this :game) :jm_setMasterVolume_1 (GDInstruction/jm_adjusted_2 this (JR/invoke (JR/fget this :game) :jm_masterVolume_0) 1))
                (JR/jreturn true)))
            (when (<= jstart 70) (do
                (JR/jreturn (GDInstruction/jm_adjustAudioChannel_0 this))))
            (when (<= jstart 72) (do
                (vreset! l_playback (JR/invoke (if (JR/sequals "SoundChannelPlayingOffset" (JR/fget this :type)) (JR/fget (JR/fget this :game) :soundChannels) (JR/fget (JR/fget this :game) :musicChannels)) :jm_get_1 (JR/d2i (GDInstruction/jm_n_1 this 1))))
                (JR/jreturn (not= (JR/fget this :inverted) (GDInstruction/jm_matches_2 this (if (nil? @l_playback) 0 (/ (double (double (JR/c2i (JR/invoke (JR/fget @l_playback :player) :jm_getMediaTime_0)))) 1000000.0)) 2)))))
            (when (<= jstart 73) (do
                (JR/jreturn (not= (JR/fget this :inverted) (GDInstruction/jm_matches_2 this (JR/scall 'GDGlobals :jm_pitch_1 (JR/invoke (JR/fget (JR/fget this :game) :soundChannels) :jm_get_1 (JR/d2i (GDInstruction/jm_n_1 this 1)))) 2)))))
            (when (<= jstart 74) (do
                (JR/invoke (JR/fget this :game) :jm_stopSoundChannel_1 (JR/d2i (GDInstruction/jm_n_1 this 1)))
                (JR/jreturn true)))
            (when (<= jstart 75) (do
                (JR/invoke (JR/fget this :game) :jm_stopMusicChannel_1 (JR/d2i (GDInstruction/jm_n_1 this 1)))
                (JR/jreturn true)))
            (when (<= jstart 76) (do
                (JR/invoke (JR/fget this :game) :jm_unloadAllAudio_1 (JR/fget this :channels))
                (JR/jreturn true)))
            (when (<= jstart 77) (do
                (JR/jreturn (not= (JR/fget this :inverted) (JR/invoke (JR/fget this :game) :jm_musicPlaying_1 (JR/d2i (GDInstruction/jm_n_1 this 1)))))))
            (when (<= jstart 78) (do
                (JR/jreturn (not= (JR/fget this :inverted) (JR/invoke (JR/fget this :game) :jm_musicPaused_1 (JR/d2i (GDInstruction/jm_n_1 this 1)))))))
            (when (<= jstart 79) (do
                (do
                    (vreset! l_channel (JR/invoke (JR/fget (JR/fget this :game) :soundChannels) :jm_get_1 (JR/d2i (GDInstruction/jm_n_1 this 1))))
                    (JR/jreturn (not= (JR/fget this :inverted) (GDInstruction/jm_matches_2 this (if (nil? @l_channel) 0 (JR/add (double (JR/c2i (JR/fget @l_channel :volume))) (JR/fget @l_channel :volumeFraction))) 2))))))
            (when (<= jstart 81) (do
                (vreset! l_music (JR/invoke (JR/fget (JR/fget this :game) :musicChannels) :jm_get_1 (JR/d2i (GDInstruction/jm_n_1 this 1))))
                (JR/jreturn (not= (JR/fget this :inverted) (GDInstruction/jm_matches_2 this (if (nil? @l_music) 0 (JR/add (double (JR/c2i (JR/fget @l_music :volume))) (JR/fget @l_music :volumeFraction))) 2)))))
            (when (<= jstart 83) (do
                (do
                    (vreset! l_created (JR/invoke (JR/scall 'GDDirectories :jm_getInstance_0) :jm_makeDirectory_1 (GDInstruction/jm_s_1 this 0)))
                    (if (not (JR/invoke (GDInstruction/jm_p_1 this 1) :jm_isEmpty_0))
                        (do
                        (JR/invoke (JR/fget this :variables) :jm_set_3 (JR/fget this :scene) (GDInstruction/jm_p_1 this 1) (if @l_created (JR/sget 'GDDirectories "OK") (JR/sget 'GDDirectories "ERROR")))))
                    (JR/jreturn @l_created))))
            (when (<= jstart 84) (do
                (JR/invoke (JR/scall 'GDScreenshot :jm_getInstance_0) :jm_save_1 (GDInstruction/jm_s_1 this 1))
                (JR/jreturn true)))
            (when (<= jstart 86) (do
                (JR/invoke (JR/fget this :state) :jm_setLayerVisible_2 (GDInstruction/jm_s_1 this 1) (JR/sequals (JR/fget this :type) "ShowLayer"))
                (JR/jreturn true)))
            (when (<= jstart 87) (do
                (JR/jreturn (not= (JR/fget this :inverted) (JR/invoke (JR/fget this :state) :jm_layerVisible_1 (GDInstruction/jm_s_1 this 1))))))
            (when (<= jstart 88) (do
                (JR/invoke (JR/fget (JR/scall 'ABToGBUtil :jm_getInstance_0) :abCanvas) :jm_setTitle_1 (GDInstruction/jm_s_1 this 1))
                (JR/jreturn true)))
            (when (<= jstart 89) (do
                (JR/invoke (JR/fget this :util) :jm_setAdaptResolution_3 (or (or (JR/sequals "yes" (GDInstruction/jm_p_1 this 1)) (JR/sequals "oui" (GDInstruction/jm_p_1 this 1))) (java.lang.Boolean/parseBoolean (GDInstruction/jm_p_1 this 1))) (if (>= (JR/alen (JR/fget this :parameters)) 4) (JR/d2i (GDInstruction/jm_n_1 this 2)) 0) (if (>= (JR/alen (JR/fget this :parameters)) 4) (JR/d2i (GDInstruction/jm_n_1 this 3)) 0))
                (JR/jreturn true)))
            (when (<= jstart 90) (do
                (JR/invoke (JR/fget this :util) :jm_setResizeMode_1 (GDInstruction/jm_s_1 this 1))
                (JR/jreturn true)))
            (when (<= jstart 92) (do
                (JR/invoke (JR/scall 'GDPointer :jm_getInstance_0) :jm_setVisible_1 false)
                (JR/jreturn true)))
            (when (<= jstart 94) (do
                (JR/invoke (JR/scall 'GDPointer :jm_getInstance_0) :jm_setVisible_1 true)
                (JR/jreturn true)))
            (when (<= jstart 95) (do
                (JR/jreturn (not= (JR/fget this :inverted) (JR/invoke (JR/fget this :util) :jm_mouseInsideCanvas_0)))))
            (when (<= jstart 96) (do
                (JR/jreturn (not= (JR/fget this :inverted) (GDInstruction/jm_matches_2 this (JR/invoke (JR/fget this :state) :jm_cameraLeft_1 (GDInstruction/jm_s_1 this 1)) 3)))))
            (when (<= jstart 97) (do
                (JR/jreturn (not= (JR/fget this :inverted) (GDInstruction/jm_matches_2 this (JR/invoke (JR/fget this :state) :jm_cameraTop_1 (GDInstruction/jm_s_1 this 1)) 3)))))
            (when (<= jstart 98) (do
                (JR/jreturn (not= (JR/fget this :inverted) (GDInstruction/jm_matches_2 this (unchecked-int (unchecked-add (JR/invoke (JR/fget this :state) :jm_cameraLeft_1 (GDInstruction/jm_s_1 this 1)) (JR/invoke (JR/fget this :util) :jm_SceneWindowWidth_0))) 3)))))
            (when (<= jstart 99) (do
                (JR/jreturn (not= (JR/fget this :inverted) (GDInstruction/jm_matches_2 this (unchecked-int (unchecked-add (JR/invoke (JR/fget this :state) :jm_cameraTop_1 (GDInstruction/jm_s_1 this 1)) (JR/invoke (JR/fget this :util) :jm_SceneWindowHeight_0))) 3)))))
            (when (<= jstart 100) (do
                (JR/jreturn (not= (JR/fget this :inverted) (GDInstruction/jm_matches_2 this (JR/invoke (JR/fget (JR/fget this :state) :cameraAngles) :jm_getOrDefault_2 (GDInstruction/jm_s_1 this 3) 0.0) 1)))))
            (when (<= jstart 102) (do
                (vreset! l_angleLayer (GDInstruction/jm_s_1 this 3))
                (vreset! l_previousAngle (JR/invoke (JR/fget (JR/fget this :state) :cameraAngles) :jm_getOrDefault_2 @l_angleLayer 0.0))
                (vreset! l_angleValue (GDInstruction/jm_n_1 this 2))
                (let [jswitch (GDInstruction/jm_p_1 this 1)]
                    (cond
                    (or (JR/case-eq jswitch "+")) (do
                        (vreset! l_angleValue (JR/add @l_previousAngle @l_angleValue))
                        nil)
                    (or (JR/case-eq jswitch "-")) (do
                        (vreset! l_angleValue (- @l_previousAngle @l_angleValue))
                        nil)
                    (or (JR/case-eq jswitch "*")) (do
                        (vreset! l_angleValue (* @l_previousAngle @l_angleValue))
                        nil)
                    (or (JR/case-eq jswitch "/")) (do
                        (if (== @l_angleValue 0.0)
                            (do
                            (JR/jreturn false)))
                        (vreset! l_angleValue (/ (double @l_previousAngle) @l_angleValue))
                        nil)
                    (or (JR/case-eq jswitch "=") (JR/case-eq jswitch "")) (do
                        nil)
                    :else (do
                        (JR/jthrow (JR/jvm-new java.lang.IllegalArgumentException (str (JR/s "Camera rotation operator ") (JR/s (GDInstruction/jm_p_1 this 1))))))))
                (JR/invoke (JR/fget (JR/fget this :state) :cameraAngles) :jm_put_2 @l_angleLayer @l_angleValue)
                (JR/jreturn true)))
            (when (<= jstart 103) (do
                (JR/invoke (JR/fget this :util) :jm_setResolution_2 (JR/d2i (GDInstruction/jm_n_1 this 1)) (JR/d2i (GDInstruction/jm_n_1 this 2)))
                (JR/jreturn true)))
            (when (<= jstart 105) (do
                (JR/jreturn (GDInstruction/jm_followGroup_0 this))))
            (when (<= jstart 106) (do
                (JR/jreturn (GDInstruction/jm_copyView_0 this))))
            (when (<= jstart 107) (do
                (JR/jreturn (GDInstruction/jm_travel_2 this l_index l_picked))))
            (when (<= jstart 108) (do
                (JR/invoke (JR/fget (JR/fget this :state) :tweens) :jm_startSceneVariable_8 (JR/fget this :scene) (JR/fget this :variables) (GDInstruction/jm_s_1 this 1) (JR/invoke this :jm_structurePath_1 (GDInstruction/jm_p_1 this 2)) (GDInstruction/jm_n_1 this 3) (GDInstruction/jm_s_1 this 4) (JR/invoke (JR/fget this :state) :jm_sceneTime_0) (java.lang.Math/round (double (* 1000.0 (GDInstruction/jm_n_1 this 5)))))
                (JR/jreturn true)))
            (when (<= jstart 109) (do
                (JR/invoke (JR/fget (JR/fget this :state) :tweens) :jm_startCamera_7 (JR/fget this :state) (GDInstruction/jm_s_1 this 1) (GDInstruction/jm_s_1 this 4) (- (GDInstruction/jm_n_1 this 2) (/ (double (double (JR/c2i (JR/invoke (JR/fget this :util) :jm_SceneWindowWidth_0)))) 2.0)) (- (GDInstruction/jm_n_1 this 3) (/ (double (double (JR/c2i (JR/invoke (JR/fget this :util) :jm_SceneWindowHeight_0)))) 2.0)) (GDInstruction/jm_s_1 this 6) (java.lang.Math/round (double (GDInstruction/jm_n_1 this 5))))
                (JR/jreturn true)))
            (when (<= jstart 110) (do
                (JR/invoke (JR/fget this :state) :jm_setCameraZoom_2 (GDInstruction/jm_s_1 this 2) (GDInstruction/jm_n_1 this 1))
                (JR/jreturn true)))
            (when (<= jstart 111) (do
                (JR/jreturn (GDInstruction/jm_moveCamera_1 this true))))
            (when (<= jstart 112) (do
                (JR/jreturn (GDInstruction/jm_moveCamera_1 this false))))
            (when (<= jstart 113) (do
                (GDInstruction/jm_clampCamera_0 this)
                (JR/jreturn true)))
            (when (<= jstart 114) (do
                (GDInstruction/jm_dragCamera_0 this)
                (JR/jreturn true)))
            (when (<= jstart 120) (do
                (vreset! l_channel (JR/d2i (GDInstruction/jm_n_1 this 1)))
                (if (>= @l_channel 0)
                    (do
                    (JR/invoke (JR/fget this :state) :jm_channel_5 (JR/fget this :game) @l_channel (JR/fget this :type) (JR/d2i (GDInstruction/jm_n_1 this 2)) (GDInstruction/jm_n_1 this 3))))
                (JR/jreturn true)))
            (when (<= jstart 122) (do
                (JR/jreturn (not= (JR/fget this :inverted) (GDInstruction/jm_matches_2 this (JR/add (JR/invoke (JR/fget this :util) :jm_MouseX_0) (JR/invoke (JR/fget (JR/fget this :state) :cameraX) :jm_getOrDefault_2 (GDInstruction/jm_s_1 this 3) 0)) 1)))))
            (when (<= jstart 124) (do
                (JR/jreturn (not= (JR/fget this :inverted) (GDInstruction/jm_matches_2 this (JR/add (JR/invoke (JR/fget this :util) :jm_MouseY_0) (JR/invoke (JR/fget (JR/fget this :state) :cameraY) :jm_getOrDefault_2 (GDInstruction/jm_s_1 this 3) 0)) 1)))))
            (when (<= jstart 125) (do
                (JR/jreturn (not= (JR/fget this :inverted) (JR/invoke (JR/fget this :game) :jm_soundPaused_1 (JR/d2i (GDInstruction/jm_n_1 this 1)))))))
            (when (<= jstart 126) (do
                (JR/jreturn (not= (JR/fget this :inverted) (JR/invoke (JR/fget this :game) :jm_soundStopped_1 (JR/d2i (GDInstruction/jm_n_1 this 1)))))))
            (when (<= jstart 127) (do
                (vreset! l_soundIndex (JR/d2i (GDInstruction/jm_n_1 this 1)))
                (JR/jreturn (not= (JR/fget this :inverted) (and (not (JR/invoke (JR/fget this :game) :jm_soundPaused_1 @l_soundIndex)) (not (JR/invoke (JR/fget this :game) :jm_soundStopped_1 @l_soundIndex)))))))
            (when (<= jstart 128) (do
                (if (JR/invoke @l_name :jm_contains_1 "[")
                    (do
                    (vreset! l_reference (JR/invoke this :jm_structurePath_1 @l_name))
                    (vreset! l_left (if (JR/invoke (JR/fget this :variables) :jm_has_2 (JR/fget this :scene) @l_reference) (JR/invoke (JR/invoke (JR/fget this :variables) :jm_get_2 (JR/fget this :scene) @l_reference) :jm_doubleValue_0) 0))
                    (JR/jreturn (not= (JR/fget this :inverted) (GDInstruction/jm_matches_2 this @l_left 1)))))))
            (when (<= jstart 129) (do
                (JR/jreturn (not= (JR/fget this :inverted) (GDInstruction/jm_matches_2 this (JR/invoke this :jm_number_1 @l_name) 1)))))
            (when (<= jstart 130) (do
                (vreset! l_stringField (if (JR/invoke @l_name :jm_contains_1 "].") (JR/invoke this :jm_structurePath_1 @l_name) @l_name))
                (vreset! l_stringOwner (JR/invoke this :jm_owner_1 @l_stringField))
                (vreset! l_currentText (if (JR/invoke (JR/fget this :variables) :jm_has_2 @l_stringOwner @l_stringField) (JR/to-string-of (JR/invoke (JR/fget this :variables) :jm_get_2 @l_stringOwner @l_stringField)) ""))
                (JR/jreturn (not= (JR/fget this :inverted) (JR/scall 'GDInstructionOperands :jm_compare_3 (JR/invoke @l_currentText :jm_compareTo_1 (GDInstruction/jm_s_1 this 2)) (GDInstruction/jm_p_1 this 1) 0)))))
            (when (<= jstart 131) (do
                (JR/invoke (JR/fget this :variables) :jm_set_3 (JR/invoke this :jm_owner_1 @l_name) (if (JR/invoke @l_name :jm_contains_1 "].") (JR/invoke this :jm_structurePath_1 @l_name) @l_name) (GDInstruction/jm_s_1 this 2))
                (JR/jreturn true)))
            (when (<= jstart 133) (do
                (vreset! l_serialized (GDInstruction/jm_s_1 this 0))
                (if (JR/invoke @l_serialized :jm_isEmpty_0)
                    (do
                    (JR/jreturn false)))
                (vreset! l_parsed (JSONObject/jnew_1 @l_serialized))
                (vreset! l_destinationPath (GDInstruction/jm_p_1 this 1))
                (vreset! l_destinationOwner (if (JR/sequals (JR/fget this :type) "JSONToVariableStructure2") (JR/fget this :scene) (JR/fget this :game)))
                (if (JR/invoke (JR/fget this :variables) :jm_has_2 @l_destinationOwner @l_destinationPath)
                    (do
                    (GDInstruction/jm_readStructure_2 this (JR/invoke (JR/fget this :variables) :jm_get_2 @l_destinationOwner @l_destinationPath) @l_parsed))
                    (do
                    (JR/invoke (JR/fget this :variables) :jm_set_3 @l_destinationOwner @l_destinationPath (GDInstruction/jm_jsonValue_1 this @l_parsed))))
                (JR/jreturn true)))
            (when (<= jstart 134) (do
                (vreset! l_globalTextPath (JR/invoke this :jm_structurePath_1 @l_name))
                (vreset! l_fieldDot (JR/invoke @l_globalTextPath :jm_indexOf_1 \.))
                (vreset! l_rootField (if (> @l_fieldDot 0) (JR/invoke @l_globalTextPath :jm_substring_2 0 @l_fieldDot) @l_globalTextPath))
                (if (or (JR/invoke (JR/fget (JR/fget this :game) :implicitStructureStrings) :jm_containsKey_1 @l_globalTextPath) (not (JR/invoke (JR/fget this :variables) :jm_has_2 (JR/fget this :game) @l_rootField)))
                    (do
                    (JR/invoke (JR/fget (JR/fget this :game) :implicitStructureStrings) :jm_put_2 @l_globalTextPath (GDInstruction/jm_s_1 this 2))
                    (JR/jreturn true)))
                (JR/invoke (JR/fget this :variables) :jm_set_3 (JR/fget this :game) @l_globalTextPath (GDInstruction/jm_s_1 this 2))
                (JR/jreturn true)))
            (when (<= jstart 135) (do
                (JR/invoke (JR/fget this :variables) :jm_set_3 (JR/fget this :game) @l_name (GDInstruction/jm_adjusted_2 this (JR/invoke this :jm_numericVariable_2 (JR/fget this :game) @l_name) 1))
                (JR/jreturn true)))
            (when (<= jstart 136) (do
                (vreset! l_textPath (JR/invoke this :jm_structurePath_1 @l_name))
                (vreset! l_textPrefix (if (and (JR/sequals "+" (GDInstruction/jm_p_1 this 1)) (JR/invoke (JR/fget this :variables) :jm_has_2 (JR/fget this :scene) @l_textPath)) (JR/s (JR/invoke (JR/fget this :variables) :jm_get_2 (JR/fget this :scene) @l_textPath)) ""))
                (JR/invoke (JR/fget this :variables) :jm_set_3 (JR/fget this :scene) @l_textPath (str (JR/s @l_textPrefix) (JR/s (GDInstruction/jm_s_1 this 2))))
                (JR/jreturn true)))
            (when (<= jstart 137) (do
                (vreset! l_numericPath (JR/invoke this :jm_structurePath_1 @l_name))
                (vreset! l_next (GDInstruction/jm_n_1 this 2))
                (vreset! l_accumulate (and (JR/invoke (GDInstruction/jm_p_1 this 2) :jm_contains_1 "TimeDelta(") (or (JR/sequals "+" (GDInstruction/jm_p_1 this 1)) (JR/sequals "-" (GDInstruction/jm_p_1 this 1)))))
                (vreset! l_stored (if (or (JR/sequals "=" (GDInstruction/jm_p_1 this 1)) (not (JR/invoke (JR/fget this :variables) :jm_has_2 (JR/fget this :scene) @l_numericPath))) 0 (JR/invoke (JR/invoke (JR/fget this :variables) :jm_get_2 (JR/fget this :scene) @l_numericPath) :jm_doubleValue_0)))
                (vreset! l_prior (if @l_accumulate (JR/add @l_stored (JR/invoke (JR/fget (JR/fget this :state) :sceneFractions) :jm_getOrDefault_2 @l_numericPath 0.0)) @l_stored))
                (vreset! l_result 0.0)
                (let [jswitch (GDInstruction/jm_p_1 this 1)]
                    (cond
                    (or (JR/case-eq jswitch "+")) (do
                        (vreset! l_result (JR/add @l_prior @l_next))
                        nil)
                    (or (JR/case-eq jswitch "-")) (do
                        (vreset! l_result (- @l_prior @l_next))
                        nil)
                    (or (JR/case-eq jswitch "*")) (do
                        (vreset! l_result (* @l_prior @l_next))
                        nil)
                    (or (JR/case-eq jswitch "/")) (do
                        (vreset! l_result (/ (double @l_prior) @l_next))
                        nil)
                    :else (do
                        (vreset! l_result @l_next))))
                (JR/invoke (JR/fget this :variables) :jm_set_3 (JR/fget this :scene) @l_numericPath @l_result)
                (if (or (JR/invoke (GDInstruction/jm_p_1 this 2) :jm_contains_1 ".DraggableSliderControl::") (and (and (JR/sequals "=" (GDInstruction/jm_p_1 this 1)) (or (JR/invoke (GDInstruction/jm_p_1 this 2) :jm_contains_1 "/") (JR/invoke (GDInstruction/jm_p_1 this 2) :jm_contains_1 "ExtendedMath::"))) (not (== @l_result (java.lang.Math/rint (double @l_result))))))
                    (do
                    (JR/invoke (JR/fget (JR/fget this :state) :sliderNumbers) :jm_put_2 @l_numericPath @l_result))
                    (do
                    (JR/invoke (JR/fget (JR/fget this :state) :sliderNumbers) :jm_remove_1 @l_numericPath)))
                (if @l_accumulate
                    (do
                    (vreset! l_written (JR/invoke (JR/invoke (JR/fget this :variables) :jm_get_2 (JR/fget this :scene) @l_numericPath) :jm_doubleValue_0))
                    (JR/invoke (JR/fget (JR/fget this :state) :sceneFractions) :jm_put_2 @l_numericPath (- @l_result @l_written)))
                    (do
                    (JR/invoke (JR/fget (JR/fget this :state) :sceneFractions) :jm_remove_1 @l_numericPath)))
                (JR/jreturn true)))
            (when (<= jstart 138) (do
                (if (and (JR/invoke @l_name :jm_contains_1 "].") (> (JR/invoke @l_name :jm_indexOf_1 \[) 0))
                    (do
                    (vreset! l_field (JR/invoke this :jm_structurePath_1 @l_name))
                    (vreset! l_root (JR/invoke this :jm_owner_1 @l_field))
                    (vreset! l_priorChildValue (if (JR/sequals "=" (GDInstruction/jm_p_1 this 1)) 0 (JR/invoke this :jm_numericVariable_2 @l_root @l_field)))
                    (JR/invoke (JR/fget this :variables) :jm_set_3 @l_root @l_field (GDInstruction/jm_adjusted_2 this @l_priorChildValue 1))
                    (JR/jreturn true)))
                (if (or (and (and (JR/invoke @l_name :jm_contains_1 ".") (not (JR/invoke @l_name :jm_startsWith_1 "this."))) (JR/invoke (JR/fget this :variables) :jm_has_2 (JR/invoke this :jm_owner_1 @l_name) (JR/invoke @l_name :jm_substring_2 0 (JR/invoke @l_name :jm_indexOf_1 \.)))) (and (and (> (JR/invoke @l_name :jm_indexOf_1 \[) 0) (JR/invoke @l_name :jm_endsWith_1 "]")) (JR/invoke (JR/fget this :variables) :jm_has_2 (JR/invoke this :jm_owner_1 @l_name) (JR/invoke @l_name :jm_substring_2 0 (JR/invoke @l_name :jm_indexOf_1 \[)))))
                    (do
                    (vreset! l_path (JR/invoke this :jm_structurePath_1 @l_name))
                    (vreset! l_variableOwner (JR/invoke this :jm_owner_1 @l_path))
                    (vreset! l_oldValue (if (JR/sequals "=" (GDInstruction/jm_p_1 this 1)) 0 (JR/invoke this :jm_numericVariable_2 @l_variableOwner @l_path)))
                    (JR/invoke (JR/fget this :variables) :jm_set_3 @l_variableOwner @l_path (GDInstruction/jm_adjusted_2 this @l_oldValue 1))
                    (JR/jreturn true)))
                (if (and (JR/sequals "=" (GDInstruction/jm_p_1 this 1)) (JR/invoke (JR/fget this :variables) :jm_has_2 (JR/invoke this :jm_owner_1 @l_name) @l_name))
                    (do
                    (JR/invoke (JR/fget this :variables) :jm_set_3 (JR/invoke this :jm_owner_1 @l_name) @l_name (GDInstruction/jm_n_1 this 2))
                    (JR/jreturn true)))
                (vreset! l_previous (JR/invoke (JR/fget (JR/fget this :state) :eventNumbers) :jm_getOrDefault_2 @l_name 0.0))
                (vreset! l_operand (GDInstruction/jm_n_1 this 2))
                (let [jswitch (GDInstruction/jm_p_1 this 1)]
                    (cond
                    (or (JR/case-eq jswitch "+")) (do
                        (JR/invoke (JR/fget (JR/fget this :state) :eventNumbers) :jm_put_2 @l_name (JR/add @l_previous @l_operand))
                        nil)
                    (or (JR/case-eq jswitch "-")) (do
                        (JR/invoke (JR/fget (JR/fget this :state) :eventNumbers) :jm_put_2 @l_name (- @l_previous @l_operand))
                        nil)
                    (or (JR/case-eq jswitch "*")) (do
                        (JR/invoke (JR/fget (JR/fget this :state) :eventNumbers) :jm_put_2 @l_name (* @l_previous @l_operand))
                        nil)
                    (or (JR/case-eq jswitch "/")) (do
                        (JR/invoke (JR/fget (JR/fget this :state) :eventNumbers) :jm_put_2 @l_name (/ (double @l_previous) @l_operand))
                        nil)
                    :else (do
                        (JR/invoke (JR/fget (JR/fget this :state) :eventNumbers) :jm_put_2 @l_name @l_operand))))
                (JR/jreturn true)))
            (when (<= jstart 139) (do
                (JR/jreturn (not= (JR/fget this :inverted) (JR/invoke (JR/fget this :state) :jm_pinching_0)))))
            (when (<= jstart 141) (do
                (vreset! l_horizontal (JR/sequals (JR/fget this :type) "TouchX"))
                (JR/jreturn (not= (JR/fget this :inverted) (GDInstruction/jm_matches_2 this (unchecked-int (unchecked-add (JR/invoke (JR/fget this :state) :jm_touchCoordinate_2 (JR/d2i (GDInstruction/jm_n_1 this 1)) @l_horizontal) (if @l_horizontal (JR/invoke (JR/fget this :state) :jm_cameraLeft_1 (GDInstruction/jm_s_1 this 4)) (JR/invoke (JR/fget this :state) :jm_cameraTop_1 (GDInstruction/jm_s_1 this 4))))) 2)))))
            (when (<= jstart 142) (do
                (JR/jreturn (not= (JR/fget this :inverted) (JR/invoke (JR/fget this :state) :jm_ended_1 (JR/d2i (GDInstruction/jm_n_1 this 1)))))))
            (when (<= jstart 143) (do
                (vreset! l_touchScreenFactory (JR/scall 'TouchScreenFactory :jm_getInstance_0))
                (JR/jreturn (not= (JR/fget this :inverted) (and (JR/invoke @l_touchScreenFactory :jm_isTouch_0) (or (not (JR/invoke (JR/scall 'GDConfig :jm_getInstance_0) :jm_isFingerControls_0)) (not (JR/eq (JR/invoke @l_touchScreenFactory :jm_getTouchScreenType_0) (JR/fget (JR/scall 'TouchScreenTypesFactory :jm_getInstance_0) :NOTOUCH)))))))))
            (when (<= jstart 144) (do
                (JR/jreturn (JR/fget this :inverted))))
            (when (<= jstart 145) (do
                (JR/jreturn (not= (JR/fget this :inverted) (JR/invoke (JR/fget this :state) :jm_anyKeyReleased_0)))))
            (when (<= jstart 146) (do
                (JR/invoke (JR/fget (JR/fget this :state) :voiceRecognition) :jm_listen_1 (GDInstruction/jm_s_1 this 1))
                (JR/jreturn true)))
            (when (<= jstart 147) (do
                (JR/jreturn (not= (JR/fget this :inverted) (JR/invoke (JR/fget (JR/fget this :state) :voiceRecognition) :jm_success_0)))))
            (when (<= jstart 148) (do
                (JR/jreturn (not= (JR/fget this :inverted) (JR/invoke (JR/fget (JR/fget this :state) :voiceRecognition) :jm_failed_0)))))
            (when (<= jstart 149) (do
                (JR/jreturn (not= (JR/fget this :inverted) (JR/invoke (JR/fget this :state) :jm_buttonHeld_2 (JR/d2i (GDInstruction/jm_n_1 this 1)) "")))))
            (when (<= jstart 150) (do
                (JR/jreturn (not= (JR/fget this :inverted) (JR/invoke (JR/fget this :state) :jm_buttonReleased_2 (JR/d2i (GDInstruction/jm_n_1 this 1)) (GDInstruction/jm_s_1 this 2))))))
            (when (<= jstart 152) (do
                (JR/jreturn (not= (JR/fget this :inverted) (JR/scall 'GDInstructionOperands :jm_compare_3 (JR/invoke (JR/fget this :state) :jm_touchStick_3 (JR/d2i (GDInstruction/jm_n_1 this 3)) (GDInstruction/jm_s_1 this 4) (JR/invoke (JR/fget this :type) :jm_endsWith_1 "StickAngle")) (GDInstruction/jm_p_1 this 1) (GDInstruction/jm_n_1 this 2))))))
            (when (<= jstart 153) (do
                (JR/jreturn (not= (JR/fget this :inverted) (JR/scall 'GDInstructionOperands :jm_compare_3 (JR/invoke (JR/fget this :state) :jm_stick_3 (JR/d2i (GDInstruction/jm_n_1 this 3)) (GDInstruction/jm_s_1 this 4) false) (GDInstruction/jm_p_1 this 1) (GDInstruction/jm_n_1 this 2))))))
            (when (<= jstart 154) (do
                (JR/jreturn (not= (JR/fget this :inverted) (JR/invoke (JR/fget this :state) :jm_gamepadJustPressed_2 (JR/d2i (GDInstruction/jm_n_1 this 1)) (GDInstruction/jm_s_1 this 2))))))
            (when (<= jstart 155) (do
                (JR/jreturn (not= (JR/fget this :inverted) (JR/invoke (JR/fget this :state) :jm_anyGamepadButtonReleased_1 (JR/d2i (GDInstruction/jm_n_1 this 1)))))))
            (when (<= jstart 156) (do
                (JR/jreturn (not= (JR/fget this :inverted) (JR/invoke (JR/fget this :state) :jm_touchBeganOnSide_2 (JR/invoke "Left" :jm_equalsIgnoreCase_1 (GDInstruction/jm_s_1 this 2)) (JR/invoke (JR/fget this :util) :jm_SceneWindowWidth_0))))))
            (when (<= jstart 157) (do
                (do
                    (vreset! l_end (unchecked-int (unchecked-subtract (JR/alen (JR/fget this :parameters)) 1)))
                    (vreset! l_animationIndex (java.lang.Integer/parseInt (GDInstruction/jm_p_1 this @l_end)))
                    (JR/invoke this :jm_collect_2 (GDInstruction/jm_p_1 this 1) (JR/fget this :selection))
                    (let [jfe_N191167 (JR/invoke (JR/fget this :selection) :jm_iterator_0)]
                        (JR/jwhile false true (JR/invoke jfe_N191167 :jm_hasNext_0) (vreset! l_player (JR/invoke jfe_N191167 :jm_next_0))
                        (if (or (not (JR/invoke (JR/fget (JR/fget this :state) :platforms) :jm_grounded_1 @l_player)) (not (JR/sequals (GDInstruction/jm_p_1 this @l_animationIndex) (JR/invoke (JR/fget @l_player :gdObject) :jm_getAnimationFromIndex_1 (JR/fget (JR/fget @l_player :gdObject) :animation)))))
                            (do
                            (JR/jcontinue)))
                        (vreset! l_frame (JR/invoke (JR/invoke @l_player :jm_getIndexedAnimationInterface_0) :jm_getFrame_0))
                        (do (vreset! l_i (unchecked-int (unchecked-add @l_animationIndex 1)))
                            (JR/jfor false false (< @l_i @l_end) (do (JR/vinc l_i 1 :int false))
                            (if (== @l_frame (java.lang.Integer/parseInt (GDInstruction/jm_p_1 this @l_i)))
                                (do
                                (JR/jreturn (not (JR/fget this :inverted)))))))))
                    (JR/jreturn (JR/fget this :inverted)))))
            (when (<= jstart 158) (do
                (JR/invoke (JR/fget (JR/fget this :state) :relativePointer) :jm_request_2 (JR/invoke (JR/fget this :util) :jm_MouseX_0) (JR/invoke (JR/fget this :util) :jm_MouseY_0))
                (JR/jreturn true)))
            (when (<= jstart 159) (do
                (JR/invoke (JR/fget (JR/fget this :state) :relativePointer) :jm_exit_0)
                (JR/jreturn true)))
            (when (<= jstart 160) (do
                (JR/jreturn (JR/fget this :inverted))))
            (when (<= jstart 161) (do
                (JR/jreturn (not (JR/fget this :inverted)))))
            (when (<= jstart 163) (do
                (JR/jreturn (not= (JR/fget this :inverted) (JR/invoke (JR/fget (JR/fget this :state) :relativePointer) :jm_active_0)))))
            (when (<= jstart 164) (do
                (JR/invoke (JR/fget (JR/fget this :state) :relativePointer) :jm_hover_2 (JR/invoke (JR/fget this :util) :jm_MouseX_0) (JR/invoke (JR/fget this :util) :jm_MouseY_0))
                (JR/jreturn (not= (JR/fget this :inverted) (or (not (== (JR/fget (JR/fget (JR/fget this :state) :relativePointer) :dx) 0.0)) (not (== (JR/fget (JR/fget (JR/fget this :state) :relativePointer) :dy) 0.0)))))))
            (when (<= jstart 166) (do
                (JR/invoke (JR/fget (JR/fget this :state) :relativePointer) :jm_hover_2 (JR/invoke (JR/fget this :util) :jm_MouseX_0) (JR/invoke (JR/fget this :util) :jm_MouseY_0))
                (JR/jreturn (not= (JR/fget this :inverted) (GDInstruction/jm_matches_2 this (if (JR/invoke (JR/fget this :type) :jm_endsWith_1 "MovementX") (JR/fget (JR/fget (JR/fget this :state) :relativePointer) :dx) (JR/fget (JR/fget (JR/fget this :state) :relativePointer) :dy)) 1)))))
            (when (<= jstart 167) (do
                (JR/jreturn (not= (JR/fget this :inverted) (GDInstruction/jm_matches_2 this (JR/fget (JR/fget (JR/fget this :state) :relativePointer) :touchSpeed) 1)))))
            (when (<= jstart 168) (do
                (JR/fset (JR/fget (JR/fget this :state) :relativePointer) :dx (GDInstruction/jm_adjusted_2 this (JR/fget (JR/fget (JR/fget this :state) :relativePointer) :dx) 1))
                (JR/jreturn true)))
            (when (<= jstart 169) (do
                (JR/fset (JR/fget (JR/fget this :state) :relativePointer) :dy (GDInstruction/jm_adjusted_2 this (JR/fget (JR/fget (JR/fget this :state) :relativePointer) :dy) 1))
                (JR/jreturn true)))
            (when (<= jstart 170) (do
                (JR/fset (JR/fget (JR/fget this :state) :relativePointer) :touchSpeed (GDInstruction/jm_adjusted_2 this (JR/fget (JR/fget (JR/fget this :state) :relativePointer) :touchSpeed) 1))
                (JR/jreturn true)))
            (when (<= jstart 171) (do
                (JR/jreturn (not= (JR/fget this :inverted) (JR/invoke (JR/fget this :state) :jm_cursorMoving_2 (JR/invoke (JR/fget this :util) :jm_MouseX_0) (JR/invoke (JR/fget this :util) :jm_MouseY_0))))))
            (when (<= jstart 172) (do
                (JR/jreturn (not= (JR/fget this :inverted) (JR/invoke (JR/fget this :state) :jm_cursorStill_3 (JR/invoke (JR/fget this :util) :jm_MouseX_0) (JR/invoke (JR/fget this :util) :jm_MouseY_0) (GDInstruction/jm_n_1 this 1))))))
            (when (<= jstart 173) (do
                (JR/jreturn (not= (JR/fget this :inverted) (not (JR/invoke (JR/invoke (JR/fget this :state) :jm_gamepadType_1 (JR/d2i (GDInstruction/jm_n_1 this 1))) :jm_isEmpty_0))))))
            (when (<= jstart 174) (do
                (do
                    (vreset! l_controllerPlayer (GDInstruction/jm_n_1 this 1))
                    (vreset! l_controllerType (GDInstruction/jm_s_1 this 2))
                    (if (or (or (or (< @l_controllerPlayer 1.0) (> @l_controllerPlayer 5.0)) (not (== @l_controllerPlayer (double (JR/c2i (JR/d2i @l_controllerPlayer)))))) (JR/invoke @l_controllerType :jm_isEmpty_0))
                        (do
                        (JR/jreturn (JR/fget this :inverted))))
                    (vreset! l_controllerName (JR/invoke (JR/fget this :state) :jm_gamepadType_1 (JR/d2i @l_controllerPlayer)))
                    (vreset! l_length (JR/slength @l_controllerType))
                    (do (vreset! l_offset 0)
                        (JR/jfor false false (<= @l_offset (unchecked-int (unchecked-subtract (JR/slength @l_controllerName) @l_length))) (do (JR/vinc l_offset 1 :int false))
                        (if (JR/invoke @l_controllerName :jm_regionMatches_5 true @l_offset @l_controllerType 0 @l_length)
                            (do
                            (JR/jreturn (not (JR/fget this :inverted)))))))
                    (JR/jreturn (JR/fget this :inverted)))))
            (when (<= jstart 176) (do
                (JR/jreturn (not= (JR/fget this :inverted) (JR/invoke (JR/fget this :state) :jm_held_1 (GDInstruction/jm_s_1 this 3))))))
            (when (<= jstart 177) (do
                (if (> (JR/invoke (JR/fget this :state) :jm_gamepadCount_0) 0)
                    (do
                    (JR/jreturn (not= (JR/fget this :inverted) (JR/invoke (JR/fget this :state) :jm_buttonHeld_2 (JR/d2i (GDInstruction/jm_n_1 this 1)) (GDInstruction/jm_s_1 this 2))))))
                (JR/jreturn (not= (JR/fget this :inverted) (JR/invoke (JR/fget this :state) :jm_held_1 (GDInstruction/jm_s_1 this 2))))))
            (when (<= jstart 178) (do
                (JR/jreturn (not= (JR/fget this :inverted) (JR/invoke (JR/fget this :state) :jm_held_1 (GDInstruction/jm_s_1 this 2))))))
            (when (<= jstart 179) (do
                (JR/jreturn (not= (JR/fget this :inverted) (JR/invoke (JR/fget this :state) :jm_justPressed_1 "Escape")))))
            (when (<= jstart 181) (do
                (JR/jreturn (not= (JR/fget this :inverted) (JR/invoke (JR/fget this :state) :jm_held_1 (GDInstruction/jm_s_1 this 1))))))
            (when (<= jstart 182) (do
                (JR/invoke (JR/fget (JR/fget this :state) :vibration) :jm_start_1 (JR/d2i (GDInstruction/jm_n_1 this 0)))
                (JR/jreturn true)))
            (when (<= jstart 183) (do
                (JR/invoke (JR/fget (JR/fget this :state) :vibration) :jm_startPattern_1 (GDInstruction/jm_s_1 this 0))
                (JR/jreturn true)))
            (when (<= jstart 184) (do
                (JR/invoke (JR/fget (JR/fget this :state) :saves) :jm_configure_3 (GDInstruction/jm_p_1 this 1) (or (JR/invoke "yes" :jm_equalsIgnoreCase_1 (GDInstruction/jm_p_1 this 2)) (java.lang.Boolean/parseBoolean (GDInstruction/jm_p_1 this 2))) (GDInstruction/jm_s_1 this 3))
                (JR/jreturn true)))
            (when (<= jstart 188) (do
                (JR/jreturn (not= (JR/fget this :inverted) (JR/invoke (JR/fget (JR/fget this :state) :saves) :jm_completed_3 (JR/invoke (JR/fget this :type) :jm_startsWith_1 "SaveState::Save") (JR/invoke (JR/fget this :type) :jm_endsWith_1 "Succeeded") (JR/invoke (JR/fget this :state) :jm_frameIndex_0))))))
            (when (<= jstart 190) (do
                (JR/jreturn (not= (JR/fget this :inverted) (GDInstruction/jm_matches_2 this (JR/invoke (JR/fget (JR/fget this :state) :saves) :jm_elapsed_2 (JR/invoke (JR/fget this :type) :jm_endsWith_1 "Save") (JR/invoke (JR/fget this :state) :jm_sceneTime_0)) 1)))))
            (when (<= jstart 191) (do
                (JR/invoke (JR/fget this :state) :jm_listenForOrientation_1 true)
                (JR/jreturn true)))
            (when (<= jstart 192) (do
                (JR/invoke (JR/fget this :state) :jm_listenForOrientation_1 false)
                (JR/jreturn true)))
            (when (<= jstart 193) (do
                (JR/jreturn (not= (JR/fget this :inverted) (JR/invoke (JR/fget this :state) :jm_orientationActive_0)))))
            (when (<= jstart 194) (do
                (JR/invoke (JR/fget (JR/fget this :state) :vibration) :jm_stop_0)
                (JR/jreturn true)))
            (when (<= jstart 195) (do
                (JR/invoke (JR/fget this :state) :jm_resetTimer_1 (GDInstruction/jm_s_1 this 1))
                (JR/jreturn true)))
            (when (<= jstart 197) (do
                (do
                    (vreset! l_requireHit (JR/sequals (JR/fget this :type) "AnyCollisionPoint"))
                    (vreset! l_pointX (GDInstruction/jm_n_1 this 1))
                    (vreset! l_pointY (GDInstruction/jm_n_1 this 2))
                    (JR/invoke this :jm_collect_2 @l_name (JR/fget this :selection))
                    (let [jfe_N195256 (JR/invoke (JR/fget this :selection) :jm_iterator_0)]
                        (JR/jwhile false false (JR/invoke jfe_N195256 :jm_hasNext_0) (vreset! l_candidate (JR/invoke jfe_N195256 :jm_next_0))
                        (if (and (not (JR/invoke @l_candidate :jm_isDestroyed_0)) (JR/invoke (JR/fget (JR/fget this :state) :platforms) :jm_contains_3 @l_candidate (JR/i32 (java.lang.Math/round (double (JR/add @l_pointX (* (JR/fget this :originX) (abs (JR/fget (JR/fget @l_candidate :gdObject) :scaleX))))))) (JR/i32 (java.lang.Math/round (double (JR/add @l_pointY (* (JR/fget this :originY) (abs (JR/fget (JR/fget @l_candidate :gdObject) :scaleY)))))))))
                            (do
                            (JR/jreturn (not= (JR/fget this :inverted) @l_requireHit))))))
                    (JR/jreturn (= (JR/fget this :inverted) @l_requireHit)))))
            (when (<= jstart 200) (do
                (vreset! l_matchRequired (JR/sequals (JR/fget this :type) "CursorOnAny"))
                (vreset! l_visibleOnly (JR/sequals (JR/fget this :type) "NoCursorOnVisibleObject"))
                (JR/invoke this :jm_collect_2 @l_name (JR/fget this :selection))
                (let [jfe_N195830 (JR/invoke (JR/fget this :selection) :jm_iterator_0)]
                    (JR/jwhile false true (JR/invoke jfe_N195830 :jm_hasNext_0) (vreset! l_candidate (JR/invoke jfe_N195830 :jm_next_0))
                    (if (and @l_visibleOnly (not (JR/invoke @l_candidate :jm_isVisible_0)))
                        (do
                        (JR/jcontinue)))
                    (if (and (not (JR/invoke @l_candidate :jm_isDestroyed_0)) (JR/invoke (JR/fget this :state) :jm_overPointer_3 @l_candidate (JR/invoke (JR/fget this :util) :jm_MouseX_0) (JR/invoke (JR/fget this :util) :jm_MouseY_0)))
                        (do
                        (JR/jreturn (not= (JR/fget this :inverted) @l_matchRequired))))))
                (JR/jreturn (= (JR/fget this :inverted) @l_matchRequired))))
            (when (<= jstart 202) (do
                (JR/invoke this :jm_collect_2 @l_name (JR/fget this :selection))
                (vreset! l_joystickPressed false)
                (let [jfe_N196184 (JR/invoke (JR/fget this :selection) :jm_iterator_0)]
                    (JR/jwhile true false (JR/invoke jfe_N196184 :jm_hasNext_0) (vreset! l_joystick (JR/invoke jfe_N196184 :jm_next_0))
                    (if (JR/invoke (JR/fget this :state) :jm_pressing_1 @l_joystick)
                        (do
                        (vreset! l_joystickPressed true)
                        (JR/jbreak)))))
                (JR/jreturn (not= (JR/fget this :inverted) (if (JR/sequals "NoJoystickPressed" (JR/fget this :type)) (not @l_joystickPressed) @l_joystickPressed)))))
            (when (<= jstart 205) (do
                (JR/jreturn (not= (JR/fget this :inverted) (JR/invoke (JR/fget this :state) :jm_pointerDown_1 (GDInstruction/jm_s_1 this 1))))))
            (when (<= jstart 206) (do
                (JR/fset (JR/fget (JR/fget this :state) :swipe) :enabled (java.lang.Boolean/parseBoolean (GDInstruction/jm_p_1 this 1)))
                (if (not (JR/fget (JR/fget (JR/fget this :state) :swipe) :enabled))
                    (do
                    (JR/fset (JR/fget (JR/fget this :state) :swipe) :active false)))
                (JR/jreturn true)))
            (when (<= jstart 207) (do
                (JR/fset (JR/fget (JR/fget this :state) :swipe) :layer (GDInstruction/jm_s_1 this 2))
                (JR/jreturn true)))
            (when (<= jstart 208) (do
                (JR/invoke this :jm_collect_2 (GDInstruction/jm_p_1 this 1) (JR/fget this :selection))
                (if (JR/fget (JR/fget (JR/fget this :state) :swipe) :active)
                    (do
                    (let [jfe_N196834 (JR/invoke (JR/fget this :selection) :jm_iterator_0)]
                        (JR/jwhile false false (JR/invoke jfe_N196834 :jm_hasNext_0) (vreset! l_painter (JR/invoke jfe_N196834 :jm_next_0))
                        (if (JR/instance-of (JR/fget @l_painter :primitiveDrawing) 'GDPrimitiveDrawing)
                            (do
                            (vreset! l_swipe (JR/fget (JR/fget this :state) :swipe))
                            (JR/invoke (JR/fget @l_painter :primitiveDrawing) :jm_draw_6 false (unchecked-int (unchecked-subtract (JR/fget @l_swipe :x) (JR/invoke @l_painter :jm_getXP_0))) (unchecked-int (unchecked-subtract (JR/fget @l_swipe :y) (JR/invoke @l_painter :jm_getYP_0))) (unchecked-int (unchecked-subtract (JR/fget @l_swipe :lastX) (JR/invoke @l_painter :jm_getXP_0))) (unchecked-int (unchecked-subtract (JR/fget @l_swipe :lastY) (JR/invoke @l_painter :jm_getYP_0))) (JR/d2i (GDInstruction/jm_n_1 this 2)))))))))
                (JR/jreturn true)))
            (when (<= jstart 209) (do
                (JR/jreturn (not= (JR/fget this :inverted) (JR/fget (JR/fget (JR/fget this :state) :swipe) :active)))))
            (when (<= jstart 210) (do
                (JR/jreturn (not= (JR/fget this :inverted) (== (JR/invoke (JR/fget this :state) :jm_frameIndex_0) (JR/fget (JR/fget (JR/fget this :state) :swipe) :endFrame))))))
            (when (<= jstart 211) (do
                (JR/jreturn (not= (JR/fget this :inverted) (JR/invoke (JR/fget (JR/fget this :state) :swipe) :jm_direction_1 (GDInstruction/jm_s_1 this 1))))))
            (when (<= jstart 213) (do
                (JR/jreturn (not= (JR/fget this :inverted) (GDInstruction/jm_matches_2 this (JR/invoke (JR/fget (JR/fget this :state) :swipe) :jm_value_2 (JR/fget this :type) (JR/invoke (JR/fget this :state) :jm_sceneTime_0)) 1)))))
            (when (<= jstart 214) (do
                (JR/jreturn (not= (JR/fget this :inverted) (JR/invoke (JR/fget this :state) :jm_anyKeyPressed_0)))))
            (when (<= jstart 215) (do
                (JR/jreturn (not= (JR/fget this :inverted) (GDInstruction/jm_matches_2 this (JR/invoke this :jm_countInstances_2 @l_name (> (JR/alen (JR/fget this :instanceFilters)) 0)) 1)))))
            (when (<= jstart 216) (do
                (JR/jreturn (not= (JR/fget this :inverted) (JR/invoke (JR/fget this :state) :jm_justReleased_1 (GDInstruction/jm_s_1 this 1))))))
            (when (<= jstart 217) (do
                (JR/jreturn (not= (JR/fget this :inverted) (JR/invoke (JR/fget this :state) :jm_pointerReleased_1 (GDInstruction/jm_s_1 this 1))))))
            (when (<= jstart 218) (do
                (JR/invoke (JR/invoke (JR/fget this :state) :jm_physics_0) :jm_changeGravityY_1 this)
                (JR/jreturn true)))
            (when (<= jstart 223) (do
                (JR/jreturn (not= (JR/fget this :inverted) (not (== (JR/invoke (JR/invoke (JR/fget this :state) :jm_physics_0) :jm_jointValue_2 (JR/invoke (JR/fget this :type) :jm_substring_1 (JR/slength "Physics2::")) (JR/d2i (GDInstruction/jm_n_1 this 2))) 0.0))))))
            (when (<= jstart 255) (do
                (JR/invoke (JR/invoke (JR/fget this :state) :jm_physics_0) :jm_adjustJoint_2 (JR/fget this :type) this)
                (JR/jreturn true)))
            (when (<= jstart 256) (do
                (JR/invoke (JR/invoke (JR/fget this :state) :jm_physics_0) :jm_gravity_2 (GDInstruction/jm_n_1 this 2) (GDInstruction/jm_n_1 this 3))
                (JR/jreturn true)))
            (when (<= jstart 257) (do
                (JR/invoke (JR/invoke (JR/fget this :state) :jm_physics_0) :jm_timeScale_1 (GDInstruction/jm_n_1 this 2))
                (JR/jreturn true)))
            (when (<= jstart 258) (do
                (JR/jreturn (not= (JR/fget this :inverted) (GDInstruction/jm_matches_2 this (JR/invoke (JR/invoke (JR/fget this :state) :jm_physics_0) :jm_reactionForce_1 (JR/d2i (GDInstruction/jm_n_1 this 2))) 3)))))
            (when (<= jstart 259) (do
                (JR/invoke (JR/invoke (JR/fget this :state) :jm_physics_0) :jm_target_3 (JR/d2i (GDInstruction/jm_n_1 this 2)) (GDInstruction/jm_n_1 this 3) (GDInstruction/jm_n_1 this 4))
                (JR/jreturn true)))
            (when (<= jstart 260) (do
                (JR/invoke (JR/invoke (JR/fget this :state) :jm_physics_0) :jm_remove_1 (JR/d2i (GDInstruction/jm_n_1 this 2)))
                (JR/jreturn true)))
            (when (<= jstart 262) (do
                (JR/jreturn (not= (JR/fget this :inverted) (JR/fget (JR/fget this :state) :touchStarted)))))
            (when (<= jstart 263) (do
                (JR/jreturn (not= (JR/fget this :inverted) (JR/invoke (JR/fget this :state) :jm_justPressed_1 (GDInstruction/jm_s_1 this 1))))))
            (when (<= jstart 264) (do
                (if (JR/invoke @l_name :jm_contains_1 ".")
                    (do
                    (vreset! l_booleanOwner (JR/invoke this :jm_owner_1 @l_name))
                    (vreset! l_current (and (JR/invoke (JR/fget this :variables) :jm_has_2 @l_booleanOwner @l_name) (JR/invoke true :jm_equals_1 (JR/invoke (JR/fget this :variables) :jm_get_2 @l_booleanOwner @l_name))))
                    (JR/invoke (JR/fget this :variables) :jm_set_3 @l_booleanOwner @l_name (GDInstruction/jm_flag_1 this @l_current))
                    (JR/jreturn true)))
                (JR/invoke (JR/fget (JR/fget this :state) :eventNumbers) :jm_put_2 @l_name (if (GDInstruction/jm_flag_1 this (not (JR/eq (JR/invoke (JR/fget (JR/fget this :state) :eventNumbers) :jm_getOrDefault_2 @l_name 0.0) 0))) 1.0 0.0))
                (JR/jreturn true)))
            (when (<= jstart 265) (do
                (if (JR/invoke @l_name :jm_contains_1 ".")
                    (do
                    (vreset! l_booleanOwner (JR/invoke this :jm_owner_1 @l_name))
                    (vreset! l_current (and (JR/invoke (JR/fget this :variables) :jm_has_2 @l_booleanOwner @l_name) (JR/invoke true :jm_equals_1 (JR/invoke (JR/fget this :variables) :jm_get_2 @l_booleanOwner @l_name))))
                    (JR/jreturn (not= (JR/fget this :inverted) (= @l_current (java.lang.Boolean/parseBoolean (GDInstruction/jm_p_1 this 1)))))))
                (JR/jreturn (not= (JR/fget this :inverted) (= (not (JR/eq (JR/invoke (JR/fget (JR/fget this :state) :eventNumbers) :jm_getOrDefault_2 @l_name 0.0) 0)) (java.lang.Boolean/parseBoolean (GDInstruction/jm_p_1 this 1)))))))
            (when (<= jstart 266) (do
                (do
                    (vreset! l_variable (JR/invoke this :jm_structurePath_1 @l_name))
                    (vreset! l_value (if (JR/invoke (JR/fget this :variables) :jm_has_2 (JR/fget this :game) @l_variable) (JR/s (JR/invoke (JR/fget this :variables) :jm_get_2 (JR/fget this :game) @l_variable)) (JR/invoke (JR/fget (JR/fget this :game) :implicitStructureStrings) :jm_getOrDefault_2 @l_variable "")))
                    (JR/jreturn (not= (JR/fget this :inverted) (JR/scall 'GDInstructionOperands :jm_compare_3 (JR/invoke @l_value :jm_compareTo_1 (GDInstruction/jm_s_1 this 2)) (GDInstruction/jm_p_1 this 1) 0))))))
            (when (<= jstart 267) (do
                (if (and (JR/invoke @l_name :jm_endsWith_1 ".ObjectName()") (JR/invoke (JR/fget this :state) :jm_hasPointerInput_0))
                    (do
                    (JR/invoke this :jm_collect_2 (JR/invoke @l_name :jm_substring_2 0 (unchecked-int (unchecked-subtract (JR/slength @l_name) (JR/slength ".ObjectName()")))) (JR/fget this :selection))
                    (let [jfe_N200649 (JR/invoke (JR/fget this :selection) :jm_iterator_0)]
                        (JR/jwhile false false (JR/invoke jfe_N200649 :jm_hasNext_0) (vreset! l_candidate (JR/invoke jfe_N200649 :jm_next_0))
                        (if (and (or (JR/invoke (JR/fget this :state) :jm_pressing_1 @l_candidate) (JR/invoke (JR/fget this :state) :jm_clicked_1 @l_candidate)) (JR/scall 'GDInstructionOperands :jm_compare_3 (JR/invoke (JR/fget (JR/fget @l_candidate :gdObject) :name) :jm_compareTo_1 (GDInstruction/jm_s_1 this 2)) (GDInstruction/jm_p_1 this 1) 0))
                            (do
                            (JR/jreturn (not (JR/fget this :inverted)))))))
                    (JR/jreturn (JR/fget this :inverted))))
                (JR/jreturn (not= (JR/fget this :inverted) (JR/scall 'GDInstructionOperands :jm_compare_3 (JR/invoke (GDInstruction/jm_s_1 this 0) :jm_compareTo_1 (GDInstruction/jm_s_1 this 2)) (GDInstruction/jm_p_1 this 1) 0)))))
            (when (<= jstart 268) (do
                (JR/jreturn (not= (JR/fget this :inverted) (JR/invoke (JR/fget this :state) :jm_timerPaused_1 (GDInstruction/jm_s_1 this 1))))))
            (when (<= jstart 269) (do
                (JR/invoke (JR/fget this :state) :jm_pauseTimer_2 (GDInstruction/jm_s_1 this 1) true)
                (JR/jreturn true)))
            (when (<= jstart 270) (do
                (JR/invoke (JR/fget this :state) :jm_pauseTimer_2 (GDInstruction/jm_s_1 this 1) false)
                (JR/jreturn true)))
            (when (<= jstart 271) (do
                (JR/jreturn (not= (JR/fget this :inverted) (JR/invoke (JR/fget this :state) :jm_repeatEvery_2 (GDInstruction/jm_s_1 this 1) (GDInstruction/jm_n_1 this 2))))))
            (when (<= jstart 272) (do
                (JR/jreturn (not= (JR/fget this :inverted) (>= (JR/invoke (JR/fget this :state) :jm_timerSeconds_1 (GDInstruction/jm_s_1 this 2)) (GDInstruction/jm_n_1 this 1))))))
            (when (<= jstart 273) (do
                (JR/jreturn (not= (JR/fget this :inverted) (JR/invoke (JR/fget this :state) :jm_justReleased_1 (GDInstruction/jm_s_1 this 1))))))
            (when (<= jstart 274) (do
                (JR/jreturn (not= (JR/fget this :inverted) (GDInstruction/jm_matches_2 this (JR/invoke (JR/fget this :state) :jm_timerSeconds_1 (GDInstruction/jm_s_1 this 1)) 2)))))
            (when (<= jstart 275) (do
                (vreset! l_item (GDInstruction/jm_s_1 this 2))
                (vreset! l_itemCount (str (JR/s (str (JR/s (str (JR/s (str (JR/s "Inventories.") (JR/s (GDInstruction/jm_s_1 this 1)))) (JR/s "."))) (JR/s @l_item))) (JR/s ".Count")))
                (JR/jreturn (not= (JR/fget this :inverted) (and (and (not (JR/invoke @l_item :jm_isEmpty_0)) (JR/invoke (JR/fget this :variables) :jm_has_2 (JR/fget this :scene) @l_itemCount)) (> (JR/invoke (JR/invoke (JR/fget this :variables) :jm_get_2 (JR/fget this :scene) @l_itemCount) :jm_doubleValue_0) 0.0))))))
            (when (<= jstart 277) (do
                (JR/jreturn (JR/invoke (JR/invoke (JR/fget this :behaviorExpressions) :jm_get_1 (JR/fget this :type)) :jm_processExtensionParams_4 (JR/afrom "Object" 1 ["" (GDInstruction/jm_s_1 this 1) (GDInstruction/jm_s_1 this 2)]) (JR/anew "INT" 1 3) (JR/anew "LONG" 1 3) (JR/anew "FLOAT" 1 3)))))
            (when (<= jstart 279) (do
                (do
                    (vreset! l_first (if (JR/sequals (JR/fget this :type) "Sticker::IsStuck") 1 0))
                    (JR/invoke this :jm_collect_2 (GDInstruction/jm_p_1 this @l_first) (JR/fget this :selection))
                    (vreset! l_parents (JR/jvm-new java.util.ArrayList))
                    (JR/invoke this :jm_collect_2 (GDInstruction/jm_p_1 this (unchecked-int (unchecked-add @l_first 2))) @l_parents)
                    (if (>= (JR/fget this :resultNode) 0)
                        (do
                        (vreset! l_matches (JR/invoke (JR/fget this :state) :jm_picks_1 (JR/fget this :resultNode)))
                        (JR/invoke @l_matches :jm_reset_0)
                        (vreset! l_found false)
                        (let [jfe_N202553 (JR/invoke (JR/fget this :selection) :jm_iterator_0)]
                            (JR/jwhile false false (JR/invoke jfe_N202553 :jm_hasNext_0) (vreset! l_child (JR/invoke jfe_N202553 :jm_next_0))
                            (JR/invoke @l_matches :jm_consider_1 @l_child)
                            (vreset! l_attached false)
                            (let [jfe_N202619 (JR/invoke @l_parents :jm_iterator_0)]
                                (JR/jwhile true false (JR/invoke jfe_N202619 :jm_hasNext_0) (vreset! l_parent (JR/invoke jfe_N202619 :jm_next_0))
                                (if (JR/invoke (JR/fget this :state) :jm_attached_2 @l_child @l_parent)
                                    (do
                                    (vreset! l_attached true)
                                    (JR/jbreak)))))
                            (if (not= @l_attached (JR/fget this :inverted))
                                (do
                                (JR/invoke @l_matches :jm_include_1 @l_child)
                                (vreset! l_found true)))))
                        (JR/jreturn @l_found)))
                    (let [jfe_N202887 (JR/invoke (JR/fget this :selection) :jm_iterator_0)]
                        (JR/jwhile false false (JR/invoke jfe_N202887 :jm_hasNext_0) (vreset! l_child (JR/invoke jfe_N202887 :jm_next_0))
                        (let [jfe_N202895 (JR/invoke @l_parents :jm_iterator_0)]
                            (JR/jwhile false false (JR/invoke jfe_N202895 :jm_hasNext_0) (vreset! l_parent (JR/invoke jfe_N202895 :jm_next_0))
                            (if (JR/invoke (JR/fget this :state) :jm_attached_2 @l_child @l_parent)
                                (do
                                (JR/jreturn (not (JR/fget this :inverted)))))))))
                    (JR/jreturn (JR/fget this :inverted)))))
            (when (<= jstart 280) (do
                (if (JR/fget this :distanceTargets)
                    (do
                    (JR/jreturn (GDInstruction/jm_selectDistanceTargets_0 this))))
                (if (>= (JR/fget this :resultNode) 0)
                    (do
                    (JR/jreturn (GDInstruction/jm_objects_3 this @l_name l_index l_picked))))
                (JR/invoke this :jm_collect_2 @l_name (JR/fget this :selection))
                (vreset! l_destinationsForDistance (JR/jvm-new java.util.ArrayList))
                (JR/invoke this :jm_collect_2 (GDInstruction/jm_p_1 this 1) @l_destinationsForDistance)
                (vreset! l_distanceLimit (GDInstruction/jm_n_1 this 2))
                (let [jfe_N203388 (JR/invoke (JR/fget this :selection) :jm_iterator_0)]
                    (JR/jwhile false true (JR/invoke jfe_N203388 :jm_hasNext_0) (vreset! l_from (JR/invoke jfe_N203388 :jm_next_0))
                    (if (JR/invoke @l_from :jm_isDestroyed_0)
                        (do
                        (JR/jcontinue)))
                    (let [jfe_N203426 (JR/invoke @l_destinationsForDistance :jm_iterator_0)]
                        (JR/jwhile false true (JR/invoke jfe_N203426 :jm_hasNext_0) (vreset! l_to (JR/invoke jfe_N203426 :jm_next_0))
                        (if (or (JR/eq @l_from @l_to) (JR/invoke @l_to :jm_isDestroyed_0))
                            (do
                            (JR/jcontinue)))
                        (vreset! l_dx (double (JR/c2i (unchecked-int (unchecked-subtract (JR/invoke (JR/fget @l_to :gdObject) :jm_CenterX_0) (JR/invoke (JR/fget @l_from :gdObject) :jm_CenterX_0))))))
                        (vreset! l_dy (double (JR/c2i (unchecked-int (unchecked-subtract (JR/invoke (JR/fget @l_to :gdObject) :jm_CenterY_0) (JR/invoke (JR/fget @l_from :gdObject) :jm_CenterY_0))))))
                        (if (not= (JR/fget this :inverted) (< (java.lang.Math/sqrt (double (JR/add (* @l_dx @l_dx) (* @l_dy @l_dy)))) @l_distanceLimit))
                            (do
                            (GDInstruction/jm_pick_2 this l_picked @l_from)
                            (JR/jreturn true)))))))
                (JR/jreturn false)))
            (when (<= jstart 285) (do
                (JR/jreturn (not= (JR/fget this :inverted) (JR/scall 'GDLinkedGrid :jm_pathAction_2 this (JR/invoke (JR/fget this :type) :jm_substring_1 (unchecked-int (unchecked-add (JR/invoke (JR/fget this :type) :jm_lastIndexOf_1 "::") 2))))))))
            (when (<= jstart 286) (do
                (JR/jreturn (GDInstruction/jm_canReach_1 this l_picked))))
            (when (<= jstart 288) (do
                (JR/jreturn (not= (JR/fget this :inverted) (JR/scall 'GDLinkedGrid :jm_reach_3 this (JR/fget this :resultNode) (JR/sequals (JR/fget this :type) "LinkTools::CanReachWithMaxWeight"))))))
            (when (<= jstart 289) (do
                (JR/jreturn (JR/scall 'GDLinkedGrid :jm_snap_1 this))))
            (when (<= jstart 290) (do
                (JR/jreturn (JR/scall 'GDLinkedGrid :jm_linkIsometric_1 this))))
            (when (<= jstart 291) (do
                (JR/jreturn (GDInstruction/jm_calculateGridNeighbors_0 this))))
            (when (<= jstart 292) (do
                (JR/jreturn (GDInstruction/jm_linkHexagonalNeighbors_1 this l_picked))))
            (when (<= jstart 293) (do
                (JR/invoke this :jm_collect_2 (GDInstruction/jm_p_1 this 1) (JR/fget this :selection))
                (vreset! l_sources (JR/jvm-new java.util.ArrayList))
                (JR/invoke this :jm_collect_2 (GDInstruction/jm_p_1 this 2) @l_sources)
                (if (and (not (JR/invoke @l_sources :jm_isEmpty_0)) (> (JR/alen l_picked) 0))
                    (do
                    (vreset! l_source (JR/invoke this :jm_sourceLayer_1 @l_sources))
                    (JR/invoke @l_sources :jm_clear_0)
                    (JR/invoke @l_sources :jm_add_1 @l_source)))
                (vreset! l_linked (JR/invoke (JR/fget this :state) :jm_picks_1 (JR/fget this :resultNode)))
                (JR/invoke @l_linked :jm_reset_0)
                (vreset! l_foundLink false)
                (let [jfe_N204824 (JR/invoke (JR/fget this :selection) :jm_iterator_0)]
                    (JR/jwhile false false (JR/invoke jfe_N204824 :jm_hasNext_0) (vreset! l_candidate (JR/invoke jfe_N204824 :jm_next_0))
                    (JR/invoke @l_linked :jm_consider_1 @l_candidate)
                    (let [jfe_N204863 (JR/invoke @l_sources :jm_iterator_0)]
                        (JR/jwhile true false (JR/invoke jfe_N204863 :jm_hasNext_0) (vreset! l_source (JR/invoke jfe_N204863 :jm_next_0))
                        (if (or (JR/invoke (JR/fget @l_candidate :linkedGDGameLayerList) :jm_contains_1 @l_source) (JR/invoke (JR/fget @l_source :linkedGDGameLayerList) :jm_contains_1 @l_candidate))
                            (do
                            (JR/invoke @l_linked :jm_include_1 @l_candidate)
                            (if (not @l_foundLink)
                                (do
                                (GDInstruction/jm_pick_2 this l_picked @l_candidate)))
                            (vreset! l_foundLink true)
                            (JR/jbreak)))))))
                (JR/jreturn (not= (JR/fget this :inverted) @l_foundLink))))
            (when (<= jstart 294) (do
                (JR/invoke this :jm_collect_2 (GDInstruction/jm_p_1 this 1) (JR/fget this :selection))
                (vreset! l_linkedPartners (JR/jvm-new java.util.ArrayList))
                (JR/invoke this :jm_collect_2 (GDInstruction/jm_p_1 this 2) @l_linkedPartners)
                (let [jfe_N205349 (JR/invoke (JR/fget this :selection) :jm_iterator_0)]
                    (JR/jwhile false false (JR/invoke jfe_N205349 :jm_hasNext_0) (vreset! l_source (JR/invoke jfe_N205349 :jm_next_0))
                    (let [jfe_N205357 (JR/invoke @l_linkedPartners :jm_iterator_0)]
                        (JR/jwhile false false (JR/invoke jfe_N205357 :jm_hasNext_0) (vreset! l_partner (JR/invoke jfe_N205357 :jm_next_0))
                        (JR/invoke (JR/fget @l_source :linkedGDGameLayerList) :jm_remove_1 @l_partner)
                        (JR/invoke (JR/fget @l_partner :linkedGDGameLayerList) :jm_remove_1 @l_source)))))
                (JR/jreturn true)))
            (when (<= jstart 295) (do
                (JR/invoke this :jm_collect_2 (GDInstruction/jm_p_1 this 1) (JR/fget this :selection))
                (let [jfe_N205599 l_picked jfi_N205599 (volatile! 0)]
                    (JR/jfor true false (< @jfi_N205599 (JR/alen jfe_N205599)) (vswap! jfi_N205599 inc) (vreset! l_selectedOwner (JR/aget* jfe_N205599 @jfi_N205599))
                    (if (and (some? @l_selectedOwner) (JR/invoke (JR/fget this :selection) :jm_contains_1 @l_selectedOwner))
                        (do
                        (JR/invoke (JR/fget this :selection) :jm_clear_0)
                        (JR/invoke (JR/fget this :selection) :jm_add_1 @l_selectedOwner)
                        (JR/jbreak)))))
                (let [jfe_N205770 (JR/invoke (JR/fget this :selection) :jm_iterator_0)]
                    (JR/jwhile false false (JR/invoke jfe_N205770 :jm_hasNext_0) (vreset! l_linkedOwner (JR/invoke jfe_N205770 :jm_next_0))
                    (GDInstruction/jm_unlinkAll_1 @l_linkedOwner)))
                (JR/jreturn true)))
            (when (<= jstart 297) (do
                (JR/jreturn (GDInstruction/jm_followRectangleBorder_1 this l_picked))))
            (when (<= jstart 298) (do
                (JR/invoke this :jm_collect_2 (GDInstruction/jm_p_1 this 1) (JR/fget this :selection))
                (if (and (JR/fget this :createdOrbitTarget) (> (JR/invoke (JR/fget this :selection) :jm_size_0) 1))
                    (do
                    (JR/invoke (JR/invoke (JR/fget this :selection) :jm_subList_2 0 (unchecked-int (unchecked-subtract (JR/invoke (JR/fget this :selection) :jm_size_0) 1))) :jm_clear_0)))
                (vreset! l_partners (JR/jvm-new java.util.ArrayList))
                (JR/invoke this :jm_collect_2 (GDInstruction/jm_p_1 this 2) @l_partners)
                (if (and (> (JR/alen (JR/fget this :instanceFilters)) 0) (== (JR/alen l_picked) 1))
                    (do
                    (GDInstruction/jm_restrictLinkSource_2 (JR/fget this :selection) (JR/aget* l_picked 0))
                    (GDInstruction/jm_restrictLinkSource_2 @l_partners (JR/aget* l_picked 0))))
                (if (and (>= (JR/fget this :nearestNode) 0) (JR/invoke (JR/fget (JR/fget this :state) :nearestByNode) :jm_containsKey_1 (JR/fget this :nearestNode)))
                    (do
                    (vreset! l_nearest (JR/invoke (JR/fget (JR/fget this :state) :nearestByNode) :jm_get_1 (JR/fget this :nearestNode)))
                    (if (JR/invoke (JR/fget this :selection) :jm_contains_1 @l_nearest)
                        (do
                        (JR/invoke (JR/fget this :selection) :jm_clear_0)
                        (JR/invoke (JR/fget this :selection) :jm_add_1 @l_nearest)))
                    (if (JR/invoke @l_partners :jm_contains_1 @l_nearest)
                        (do
                        (JR/invoke @l_partners :jm_clear_0)
                        (JR/invoke @l_partners :jm_add_1 @l_nearest)))))
                (let [jfe_N206712 (JR/invoke (JR/fget this :selection) :jm_iterator_0)]
                    (JR/jwhile false false (JR/invoke jfe_N206712 :jm_hasNext_0) (vreset! l_first (JR/invoke jfe_N206712 :jm_next_0))
                    (let [jfe_N206720 (JR/invoke @l_partners :jm_iterator_0)]
                        (JR/jwhile false false (JR/invoke jfe_N206720 :jm_hasNext_0) (vreset! l_second (JR/invoke jfe_N206720 :jm_next_0))
                        (GDInstruction/jm_link_2 @l_first @l_second)))))
                (JR/jreturn true)))
            (when (<= jstart 299) (do
                (JR/jreturn (GDInstruction/jm_objects_3 this (GDInstruction/jm_p_1 this 1) l_index l_picked))))
            (when (<= jstart 301) (do
                (JR/jreturn (GDInstruction/jm_objects_3 this (if (JR/invoke (GDInstruction/jm_p_1 this 1) :jm_isEmpty_0) @l_name (GDInstruction/jm_p_1 this 1)) l_index l_picked))))
            (when (<= jstart 305) (do
                (JR/jreturn (GDInstruction/jm_objects_3 this (GDInstruction/jm_p_1 this 3) l_index l_picked))))
            (when (<= jstart 306) (do
                (JR/jreturn (GDInstruction/jm_objects_3 this (GDInstruction/jm_p_1 this 1) l_index l_picked))))
            (when (<= jstart 308) (do
                (JR/invoke this :jm_collect_2 (if (JR/invoke (GDInstruction/jm_p_1 this 1) :jm_isEmpty_0) @l_name (GDInstruction/jm_p_1 this 1)) (JR/fget this :selection))
                (JR/jreturn (not (JR/fget this :inverted)))))
            (when (<= jstart 309) (do
                (JR/jreturn (not= (JR/fget this :inverted) (GDInstruction/jm_castViewRay_1 this l_picked)))))
            (when (<= jstart 310) (do
                (JR/jreturn (not= (JR/fget this :inverted) (GDInstruction/jm_matches_2 this (JR/invoke this :jm_countInstances_2 (GDInstruction/jm_p_1 this 1) false) 2)))))
            (when (<= jstart 312) (do
                (JR/jreturn (not= (JR/fget this :inverted) (GDInstruction/jm_matches_2 this (GDInstruction/jm_n_1 this 0) 1)))))
            (when (<= jstart 313) (do
                (do
                    (JR/invoke this :jm_collect_2 (GDInstruction/jm_p_1 this 1) (JR/fget this :selection))
                    (if (JR/invoke (JR/fget this :selection) :jm_isEmpty_0)
                        (do
                        (JR/jreturn false)))
                    (vreset! l_sprites (JR/jvm-new java.util.ArrayList))
                    (JR/invoke this :jm_collect_2 (GDInstruction/jm_p_1 this 2) @l_sprites)
                    (if (JR/invoke @l_sprites :jm_isEmpty_0)
                        (do
                        (JR/jreturn false)))
                    (vreset! l_target (if (JR/fget this :createdOrbitTarget) (JR/invoke @l_sprites :jm_get_1 (unchecked-int (unchecked-subtract (JR/invoke @l_sprites :jm_size_0) 1))) (JR/invoke this :jm_sourceLayer_1 @l_sprites)))
                    (JR/jreturn (JR/invoke (JR/fget this :state) :jm_renderStroke_2 (JR/invoke this :jm_sourceLayer_1 (JR/fget this :selection)) @l_target)))))
            (when (<= jstart 314) (do
                (do
                    (JR/invoke this :jm_collect_2 (GDInstruction/jm_p_1 this 1) (JR/fget this :selection))
                    (if (JR/invoke (JR/fget this :selection) :jm_isEmpty_0)
                        (do
                        (JR/jreturn true)))
                    (vreset! l_canvas (GDInstruction/jm_pickedViewLayer_0 this))
                    (if (JR/eq (JR/fget @l_canvas :renderView) (JR/sget 'GDRenderView "EMPTY"))
                        (do
                        (JR/fset @l_canvas :renderView (GDRenderView/jnew_0))))
                    (JR/invoke (JR/fget @l_canvas :renderView) :jm_showProject_3 (GDInstruction/jm_s_1 this 2) (JR/d2i (GDInstruction/jm_n_1 this 3)) (JR/d2i (GDInstruction/jm_n_1 this 4)))
                    (JR/jreturn true))))
            (when (<= jstart 315) (do
                (do
                    (JR/invoke this :jm_collect_2 (GDInstruction/jm_p_1 this 1) (JR/fget this :selection))
                    (if (JR/invoke (JR/fget this :selection) :jm_isEmpty_0)
                        (do
                        (JR/jreturn true)))
                    (vreset! l_target (GDInstruction/jm_pickedViewLayer_0 this))
                    (if (JR/eq (JR/fget @l_target :renderView) (JR/sget 'GDRenderView "EMPTY"))
                        (do
                        (JR/fset @l_target :renderView (GDRenderView/jnew_0))))
                    (JR/invoke (JR/fget @l_target :renderView) :jm_capture_6 (JR/fget (JR/fget this :state) :layerManager) (JR/invoke (JR/fget this :state) :jm_cameraLeft_1 "") (JR/invoke (JR/fget this :state) :jm_cameraTop_1 "") (JR/invoke (JR/fget this :util) :jm_SceneWindowWidth_0) (JR/invoke (JR/fget this :util) :jm_SceneWindowHeight_0) (GDInstruction/jm_p_1 this 2))
                    (JR/jreturn true))))
            (when (<= jstart 316) (do
                (do
                    (JR/invoke this :jm_collect_2 (GDInstruction/jm_p_1 this 1) (JR/fget this :selection))
                    (if (JR/invoke (JR/fget this :selection) :jm_isEmpty_0)
                        (do
                        (JR/jreturn true)))
                    (vreset! l_focus (JR/fget (GDInstruction/jm_pickedViewLayer_0 this) :gdObject))
                    (vreset! l_camera (GDInstruction/jm_s_1 this 6))
                    (vreset! l_width (JR/invoke (JR/fget this :util) :jm_SceneWindowWidth_0))
                    (vreset! l_height (JR/invoke (JR/fget this :util) :jm_SceneWindowHeight_0))
                    (vreset! l_left (max (JR/d2i (GDInstruction/jm_n_1 this 2)) (min (unchecked-int (unchecked-subtract (JR/d2i (GDInstruction/jm_n_1 this 4)) @l_width)) (unchecked-int (unchecked-add (JR/invoke @l_focus :jm_X_0) (JR/idiv (unchecked-int (unchecked-subtract (JR/fget @l_focus :width) @l_width)) 2))))))
                    (vreset! l_top (max (JR/d2i (GDInstruction/jm_n_1 this 3)) (min (unchecked-int (unchecked-subtract (JR/d2i (GDInstruction/jm_n_1 this 5)) @l_height)) (unchecked-int (unchecked-add (JR/invoke @l_focus :jm_Y_0) (JR/idiv (unchecked-int (unchecked-subtract (JR/fget @l_focus :height) @l_height)) 2))))))
                    (JR/invoke (JR/fget this :state) :jm_centerWorldView_3 @l_camera @l_left @l_top)
                    (JR/jreturn true))))
            (when (<= jstart 318) (do
                (JR/invoke this :jm_collect_2 (GDInstruction/jm_p_1 this 1) (JR/fget this :selection))
                (if (not (JR/invoke (JR/fget this :selection) :jm_isEmpty_0))
                    (do
                    (vreset! l_focus (JR/fget (JR/invoke (JR/fget this :selection) :jm_get_1 0) :gdObject))
                    (vreset! l_camera (GDInstruction/jm_s_1 this 3))
                    (vreset! l_left (unchecked-int (unchecked-subtract (unchecked-int (unchecked-add (JR/invoke @l_focus :jm_X_0) (JR/idiv (JR/fget @l_focus :width) 2))) (JR/idiv (JR/invoke (JR/fget this :util) :jm_SceneWindowWidth_0) 2))))
                    (vreset! l_top (unchecked-int (unchecked-subtract (unchecked-int (unchecked-add (JR/invoke @l_focus :jm_Y_0) (JR/idiv (JR/fget @l_focus :height) 2))) (JR/idiv (JR/invoke (JR/fget this :util) :jm_SceneWindowHeight_0) 2))))
                    (if (JR/fget this :roomView)
                        (do
                        (JR/invoke (JR/fget this :state) :jm_centerWorldView_3 @l_camera @l_left @l_top)
                        (JR/jreturn true)))
                    (vreset! l_physicsTarget (and (JR/invoke (JR/fget this :state) :jm_hasPhysics_0) (JR/invoke (JR/invoke (JR/fget this :state) :jm_physics_0) :jm_hasAnchor_2 (JR/invoke (JR/fget this :selection) :jm_get_1 0) "Center")))
                    (if (and @l_physicsTarget (or (JR/invoke "yes" :jm_equalsIgnoreCase_1 (GDInstruction/jm_p_1 this 2)) (JR/invoke "true" :jm_equalsIgnoreCase_1 (GDInstruction/jm_p_1 this 2))))
                        (do
                        (JR/invoke (JR/invoke (JR/fget this :state) :jm_physics_0) :jm_followCamera_2 @l_camera (JR/invoke (JR/fget this :selection) :jm_get_1 0))))
                    (if (or (or (or (JR/invoke (JR/fget this :state) :jm_usesGroupCamera_1 @l_camera) (JR/invoke (JR/fget (JR/fget this :state) :platforms) :jm_hasBodies_0)) (JR/invoke (JR/fget (JR/fget this :state) :topDown) :jm_usesGrid_1 (JR/invoke (JR/fget this :selection) :jm_get_1 0))) (JR/invoke (JR/fget this :state) :jm_hasPhysics_0))
                        (do
                        (JR/invoke (JR/fget this :state) :jm_centerWorldView_3 @l_camera @l_left @l_top))
                        (do
                        (GDInstruction/jm_setCameraOrigin_3 this @l_camera (JR/add (double (JR/c2i (JR/invoke (JR/fget this :state) :jm_cameraLeft_1 @l_camera))) @l_left) (unchecked-int (unchecked-add (JR/invoke (JR/fget this :state) :jm_cameraTop_1 @l_camera) @l_top)))))))
                (JR/jreturn true)))
            (when (<= jstart 319) (do
                (JR/jreturn (not= (JR/fget this :inverted) (JR/fget (JR/fget this :state) :resumed)))))
            (when (<= jstart 320) (do
                (vreset! l_sign (if (JR/sequals "-" (GDInstruction/jm_p_1 this 1)) (unchecked-int (unchecked-negate (JR/c2i 1))) 1))
                (if (JR/sequals "=" (GDInstruction/jm_p_1 this 1))
                    (do
                    (JR/fset (JR/fget this :state) :cameraPitch 0.0)
                    (JR/fset (JR/fget this :state) :cameraYaw 0.0)))
                (if (not (JR/invoke (GDInstruction/jm_p_1 this 2) :jm_isEmpty_0))
                    (do
                    (JR/fset (JR/fget this :state) :cameraPitch (JR/add (JR/fget (JR/fget this :state) :cameraPitch) (* (double (JR/c2i @l_sign)) (GDInstruction/jm_n_1 this 2))))))
                (if (not (JR/invoke (GDInstruction/jm_p_1 this 3) :jm_isEmpty_0))
                    (do
                    (JR/fset (JR/fget this :state) :cameraYaw (JR/add (JR/fget (JR/fget this :state) :cameraYaw) (* (double (JR/c2i @l_sign)) (GDInstruction/jm_n_1 this 3))))))
                (JR/jreturn true)))
            (when (<= jstart 321) (do
                (vreset! l_scale (GDInstruction/jm_n_1 this 1))
                (if (and (>= @l_scale 0.0) (java.lang.Double/isFinite @l_scale))
                    (do
                    (JR/fset (JR/fget this :state) :timeScale @l_scale)))
                (JR/jreturn true)))
            (when (<= jstart 322) (do
                (vreset! l_layerScale (GDInstruction/jm_n_1 this 2))
                (if (and (>= @l_layerScale 0.0) (java.lang.Double/isFinite @l_layerScale))
                    (do
                    (JR/invoke (JR/fget (JR/fget this :state) :layerTimeScale) :jm_put_2 (GDInstruction/jm_s_1 this 1) @l_layerScale)))
                (JR/jreturn true)))
            (when (<= jstart 323) (do
                (JR/jreturn (not= (JR/fget this :inverted) (GDInstruction/jm_matches_2 this (JR/fget (JR/fget this :state) :timeScale) 1)))))
            (when (<= jstart 324) (do
                (JR/jreturn (not= (JR/fget this :inverted) (GDInstruction/jm_matches_2 this (JR/add (double (JR/c2i (JR/invoke (JR/fget this :state) :jm_cameraLeft_1 (GDInstruction/jm_s_1 this 3)))) (/ (double (double (JR/c2i (JR/invoke (JR/fget this :util) :jm_SceneWindowWidth_0)))) 2.0)) 1)))))
            (when (<= jstart 325) (do
                (JR/jreturn (not= (JR/fget this :inverted) (GDInstruction/jm_matches_2 this (JR/add (double (JR/c2i (JR/invoke (JR/fget this :state) :jm_cameraTop_1 (GDInstruction/jm_s_1 this 3)))) (/ (double (double (JR/c2i (JR/invoke (JR/fget this :util) :jm_SceneWindowHeight_0)))) 2.0)) 1)))))
            (when (<= jstart 326) (do
                (JR/jreturn (not= (JR/fget this :inverted) (GDInstruction/jm_matches_2 this (JR/invoke (JR/fget (JR/fget this :state) :layerTimeScale) :jm_getOrDefault_2 (GDInstruction/jm_s_1 this 1) 1.0) 2)))))
            (when (<= jstart 327) (do
                (JR/jreturn (GDInstruction/jm_objects_3 this @l_name l_index l_picked)))) nil))))))
(JR/signature 'GDInstruction :jm_execute_2 "I[Lorg/allbinary/game/layer/GDGameLayer;" 'jm_execute_2)

    
(defn jm_withNumberFilter_4 [this p_name p_operator p_value p_inverted]
  (let [ l_name p_name l_operator p_operator l_value p_value l_inverted p_inverted]
        (JR/invoke (JR/fget this :numberFilters) :jm_add_1 (JR/afrom "String" 1 [l_name l_operator l_value (JR/s l_inverted)]))
        this))
(JR/signature 'GDInstruction :jm_withNumberFilter_4 "Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z" 'jm_withNumberFilter_4)

    
(defn jm_matchesNumbers_1 [this p_anyType]
  (let [ l_anyType p_anyType l_value (volatile! nil) l_ (volatile! nil) l_filter (volatile! nil)](JR/method
        (let [jfe_N212378 (JR/invoke (JR/fget this :numberFilters) :jm_iterator_0)]
            (JR/jwhile false false (JR/invoke jfe_N212378 :jm_hasNext_0) (vreset! l_filter (JR/invoke jfe_N212378 :jm_next_0))
            (vreset! l_value (JR/invoke this :jm_numericVariable_2 l_anyType (JR/aget* @l_filter 0)))
            (if (= (java.lang.Boolean/parseBoolean (JR/aget* @l_filter 3)) (JR/scall 'GDInstructionOperands :jm_compare_3 @l_value (JR/aget* @l_filter 1) (JR/invoke this :jm_number_1 (JR/aget* @l_filter 2))))
                (do
                (JR/jreturn false)))))
        true)))
(JR/signature 'GDInstruction :jm_matchesNumbers_1 "Lorg/allbinary/game/layout/GDObject;" 'jm_matchesNumbers_1)

    
(defn jm_withStringFilter_4 [this p_name p_operator p_text p_inverted]
  (let [ l_name p_name l_operator p_operator l_text p_text l_inverted p_inverted]
        (JR/invoke (JR/fget this :stringFilters) :jm_add_1 (JR/afrom "String" 1 [l_name l_operator l_text (JR/s l_inverted)]))
        this))
(JR/signature 'GDInstruction :jm_withStringFilter_4 "Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z" 'jm_withStringFilter_4)

    
(defn jm_withCaptionFilter_3 [this p_operator p_text p_inverted]
  (let [ l_operator p_operator l_text p_text l_inverted p_inverted]
        (JR/invoke (JR/fget this :captionFilters) :jm_add_1 (JR/afrom "String" 1 [l_operator l_text (JR/s l_inverted)]))
        this))
(JR/signature 'GDInstruction :jm_withCaptionFilter_3 "Ljava/lang/String;Ljava/lang/String;Z" 'jm_withCaptionFilter_3)

    
(defn jm_matchesCaptions_1 [this p_layer]
  (let [ l_layer p_layer l_comparison (volatile! nil) l_ (volatile! nil) l_filter (volatile! nil)](JR/method
        (let [jfe_N213271 (JR/invoke (JR/fget this :captionFilters) :jm_iterator_0)]
            (JR/jwhile false false (JR/invoke jfe_N213271 :jm_hasNext_0) (vreset! l_filter (JR/invoke jfe_N213271 :jm_next_0))
            (vreset! l_comparison (JR/invoke (JR/invoke l_layer :jm_Text_0) :jm_compareTo_1 (JR/invoke this :jm_text_1 (JR/aget* @l_filter 1))))
            (if (= (java.lang.Boolean/parseBoolean (JR/aget* @l_filter 2)) (JR/scall 'GDInstructionOperands :jm_compare_3 @l_comparison (JR/aget* @l_filter 0) 0))
                (do
                (JR/jreturn false)))))
        true)))
(JR/signature 'GDInstruction :jm_matchesCaptions_1 "Lorg/allbinary/game/layer/GDGameLayer;" 'jm_matchesCaptions_1)

    
(defn jm_matchesStrings_1 [this p_anyType]
  (let [ l_anyType p_anyType l_stored (volatile! nil) l_ (volatile! nil) l_filter (volatile! nil)](JR/method
        (let [jfe_N213593 (JR/invoke (JR/fget this :stringFilters) :jm_iterator_0)]
            (JR/jwhile false false (JR/invoke jfe_N213593 :jm_hasNext_0) (vreset! l_filter (JR/invoke jfe_N213593 :jm_next_0))
            (vreset! l_stored (if (JR/invoke (JR/fget this :variables) :jm_has_2 l_anyType (JR/aget* @l_filter 0)) (JR/to-string-of (JR/invoke (JR/fget this :variables) :jm_get_2 l_anyType (JR/aget* @l_filter 0))) ""))
            (if (= (java.lang.Boolean/parseBoolean (JR/aget* @l_filter 3)) (JR/scall 'GDInstructionOperands :jm_compare_3 (JR/invoke @l_stored :jm_compareTo_1 (JR/invoke this :jm_text_1 (JR/aget* @l_filter 2))) (JR/aget* @l_filter 1) 0))
                (do
                (JR/jreturn false)))))
        true)))
(JR/signature 'GDInstruction :jm_matchesStrings_1 "Lorg/allbinary/game/layout/GDObject;" 'jm_matchesStrings_1)

    
(defn jm_withAccumulatedForce_0 [this]
  (let []
        (JR/fset this :accumulatedForce true)
        this))

    
(defn jm_withBehaviorAction_2 [this p_node p_defaults]
  (let [ l_node p_node l_defaults p_defaults]
        (JR/fset this :behaviorAction true)
        (JR/invoke (JR/fget this :behaviorExpressions) :jm_put_2 (JR/fget this :type) l_node)
        (JR/fset this :behaviorDefaults l_defaults)
        this))
(JR/signature 'GDInstruction :jm_withBehaviorAction_2 "Lorg/allbinary/game/layout/GDNode;Ljava/lang/String;" 'jm_withBehaviorAction_2)

    
(defn jm_withHealthDefaults_2 [this p_initial p_maximum]
  (let [ l_initial p_initial l_maximum p_maximum]
        (JR/fset this :healthDefaults (JR/afrom "String" 2 [(JR/afrom "String" 1 ["Health" "Number" l_initial]) (JR/afrom "String" 1 ["CurrentHealth" "Number" l_initial]) (JR/afrom "String" 1 ["MaxHealth" "Number" l_maximum])]))
        this))
(JR/signature 'GDInstruction :jm_withHealthDefaults_2 "Ljava/lang/String;Ljava/lang/String;" 'jm_withHealthDefaults_2)

    
(defn jm_withSwipe_2 [this p_seconds p_distance]
  (let [ l_seconds p_seconds l_distance p_distance]
        (JR/fset this :swipeSeconds l_seconds)
        (JR/fset this :swipeDistance l_distance)
        this))
(JR/signature 'GDInstruction :jm_withSwipe_2 "DD" 'jm_withSwipe_2)

    
(defn jm_withBehaviorExpression_2 [this p_function p_node]
  (let [ l_function p_function l_node p_node]
        (JR/invoke (JR/fget this :behaviorExpressions) :jm_put_2 l_function l_node)
        this))
(JR/signature 'GDInstruction :jm_withBehaviorExpression_2 "Ljava/lang/String;Lorg/allbinary/game/layout/GDNode;" 'jm_withBehaviorExpression_2)

    
(defn jm_behaviorValue_3 [this p_layer p_function p_argument]
  (let [ l_layer p_layer l_function p_function l_argument p_argument l_name (volatile! nil) l_elements (volatile! nil) l_stack (volatile! nil) l_expression (volatile! nil) l_behavior (volatile! nil) l_arguments (volatile! nil)](JR/method
        (vreset! l_name (JR/invoke l_function :jm_replace_2 "::this.gdUtil." "::"))
        (if (JR/invoke @l_name :jm_endsWith_1 "::JoystickAngle")
            (do
            (JR/jreturn (JR/invoke (JR/fget this :state) :jm_joystick_2 l_layer true))))
        (if (JR/invoke @l_name :jm_endsWith_1 "::JoystickForce")
            (do
            (JR/jreturn (JR/invoke (JR/fget this :state) :jm_joystick_2 l_layer false))))
        (if (JR/invoke @l_name :jm_endsWith_1 ".ObjectStack::Height")
            (do
            (JR/jreturn (double (JR/c2i (JR/invoke (JR/invoke (JR/fget this :state) :jm_stack_1 l_layer) :jm_size_0))))))
        (if (JR/invoke @l_name :jm_endsWith_1 ".ObjectStack::HeightOf")
            (do
            (vreset! l_elements (JR/jvm-new java.util.ArrayList))
            (JR/invoke this :jm_collect_2 (JR/invoke l_argument :jm_trim_0) @l_elements)
            (if (JR/invoke @l_elements :jm_isEmpty_0)
                (do
                (JR/jreturn (double (JR/c2i (unchecked-int (unchecked-negate (JR/c2i 1))))))))
            (vreset! l_stack (JR/invoke (JR/fget this :state) :jm_stack_1 l_layer))
            (if (and (< (JR/fget this :selected) (JR/invoke (JR/fget this :selection) :jm_size_0)) (JR/invoke @l_elements :jm_contains_1 (JR/invoke (JR/fget this :selection) :jm_get_1 (JR/fget this :selected))))
                (do
                (JR/jreturn (double (JR/c2i (JR/invoke @l_stack :jm_indexOf_1 (JR/invoke (JR/fget this :selection) :jm_get_1 (JR/fget this :selected))))))))
            (JR/jreturn (double (JR/c2i (JR/invoke @l_stack :jm_indexOf_1 (JR/invoke this :jm_sourceLayer_1 @l_elements)))))))
        (if (JR/invoke @l_name :jm_endsWith_1 ".ObjectSpawner::SpawnerCapacity")
            (do
            (JR/jreturn (double (JR/c2i (JR/fget (JR/invoke (JR/fget this :state) :jm_spawner_1 l_layer) :capacity))))))
        (if (JR/invoke @l_name :jm_endsWith_1 ".ObjectSpawner::SpawnPeriod")
            (do
            (JR/jreturn (JR/fget (JR/invoke (JR/fget this :state) :jm_spawner_1 l_layer) :period))))
        (if (or (JR/invoke @l_name :jm_endsWith_1 "::AimingAngle") (JR/invoke @l_name :jm_contains_1 ".PlayingCard::"))
            (do
            (JR/jreturn (JR/invoke-super 'GDInstructionOperands this :jm_behaviorValue_3 l_layer l_function l_argument))))
        (vreset! l_expression (JR/invoke (JR/fget this :behaviorExpressions) :jm_get_1 @l_name))
        (if (nil? @l_expression)
            (do
            (JR/jreturn (JR/invoke-super 'GDInstructionOperands this :jm_behaviorValue_3 l_layer l_function l_argument))))
        (vreset! l_behavior (JR/invoke @l_name :jm_substring_2 (unchecked-int (unchecked-add (JR/invoke @l_name :jm_indexOf_1 \.) 1)) (JR/invoke @l_name :jm_indexOf_1 "::")))
        (vreset! l_arguments (if (JR/invoke l_argument :jm_isEmpty_0) (JR/afrom "Object" 1 ["" l_layer @l_behavior]) (JR/afrom "Object" 1 ["" l_layer @l_behavior (JR/invoke this :jm_number_1 l_argument)])))
        (JR/invoke @l_expression :jm_processExtensionParams_4 @l_arguments (JR/anew "INT" 1 (JR/alen @l_arguments)) (JR/anew "LONG" 1 (JR/alen @l_arguments)) (JR/anew "FLOAT" 1 (JR/alen @l_arguments)))
        (JR/invoke (JR/invoke @l_expression :jm_getReturnValue_0) :jm_doubleValue_0))))
(JR/signature 'GDInstruction :jm_behaviorValue_3 "Lorg/allbinary/game/layer/GDGameLayer;Ljava/lang/String;Ljava/lang/String;" 'jm_behaviorValue_3)

    
(defn jm_withButtonFilter_2 [this p_type p_inverted]
  (let [ l_type p_type l_inverted p_inverted]
        (JR/fset this :buttonFilter l_type)
        (JR/fset this :buttonInverted l_inverted)
        this))
(JR/signature 'GDInstruction :jm_withButtonFilter_2 "Ljava/lang/String;Z" 'jm_withButtonFilter_2)

    
(defn jm_buttonMatches_2 [this p_layer p_type]
  (let [ l_layer p_layer l_type p_type l_over (volatile! nil)](JR/method
        (if (not (JR/invoke (JR/fget this :state) :jm_layerVisible_1 (JR/fget (JR/fget l_layer :gdObject) :gdLayerName)))
            (do
            (JR/jreturn false)))
        (if (JR/invoke l_type :jm_endsWith_1 "::IsClicked")
            (do
            (JR/jreturn (JR/invoke (JR/fget this :state) :jm_clicked_1 l_layer))))
        (if (JR/invoke l_type :jm_endsWith_1 "::IsPressed")
            (do
            (JR/jreturn (JR/invoke (JR/fget this :state) :jm_pressing_1 l_layer))))
        (if (JR/invoke l_type :jm_endsWith_1 "::IsPressedOutside")
            (do
            (JR/jreturn (JR/invoke (JR/fget this :state) :jm_pressedOutside_1 l_layer))))
        (vreset! l_over (JR/invoke (JR/fget this :state) :jm_hovered_3 l_layer (JR/invoke (JR/fget this :util) :jm_MouseX_0) (JR/invoke (JR/fget this :util) :jm_MouseY_0)))
        (if (JR/invoke l_type :jm_endsWith_1 "::IsHovered")
            (do
            (JR/jreturn (and @l_over (not (JR/invoke (JR/fget this :state) :jm_pressing_1 l_layer))))))
        (and (and (not @l_over) (not (JR/invoke (JR/fget this :state) :jm_pressing_1 l_layer))) (not (JR/invoke (JR/fget this :state) :jm_pressedOutside_1 l_layer))))))
(JR/signature 'GDInstruction :jm_buttonMatches_2 "Lorg/allbinary/game/layer/GDGameLayer;Ljava/lang/String;" 'jm_buttonMatches_2)

    
(defn jm_withPointerSelection_1 [this p_name]
  (let [ l_name p_name]
        (JR/fset this :pointerSelection l_name)
        this))
(JR/signature 'GDInstruction :jm_withPointerSelection_1 "Ljava/lang/String;" 'jm_withPointerSelection_1)

    
(defn jm_withCollisionOrigin_2 [this p_x p_y]
  (let [ l_x p_x l_y p_y]
        (JR/fset this :originX l_x)
        (JR/fset this :originY l_y)
        this))
(JR/signature 'GDInstruction :jm_withCollisionOrigin_2 "DD" 'jm_withCollisionOrigin_2)

    
(defn jm_withPointerSource_0 [this]
  (let []
        (JR/fset this :pointerSource true)
        this))

    
(defn jm_withPointerFilter_0 [this]
  (let []
        (JR/fset this :pointerFilter true)
        this))

    
(defn jm_withCreatedMarchingField_2 [this p_width p_height]
  (let [ l_width p_width l_height p_height]
        (JR/fset this :fieldCellWidth l_width)
        (JR/fset this :fieldCellHeight l_height)
        (GDInstruction/jm_withNewestInstance_0 this)))
(JR/signature 'GDInstruction :jm_withCreatedMarchingField_2 "II" 'jm_withCreatedMarchingField_2)

    
(defn jm_withNewestStackMember_0 [this]
  (let []
        (JR/fset this :newestStackMember true)
        this))

    
(defn jm_withCreatedOrbitTarget_0 [this]
  (let []
        (GDInstruction/jm_withNewestInstance_0 this)))

    
(defn jm_withNewestInstance_0 [this]
  (let []
        (JR/fset this :createdOrbitTarget true)
        this))

    
(defn jm_withPlatformCollisionSelection_0 [this]
  (let []
        (JR/fset this :platformCollisionSelection true)
        this))

    
(defn jm_withIteratedCollisionTarget_0 [this]
  (let []
        (JR/fset this :iteratedCollisionTarget true)
        this))

    
(defn jm_withCollisionSlot_1 [this p_slot]
  (let [ l_slot p_slot]
        (JR/fset this :collisionSlot l_slot)
        this))
(JR/signature 'GDInstruction :jm_withCollisionSlot_1 "I" 'jm_withCollisionSlot_1)

    
(defn jm_tileOverlap_5 [p_map p_left p_top p_right p_bottom]
  (let [this nil l_map p_map l_left p_left l_top p_top l_right p_right l_bottom p_bottom l_surfaces (volatile! nil) l_i (volatile! nil)](JR/method
        (vreset! l_surfaces (JR/fget l_map :tileSurfaces))
        (do (vreset! l_i 0)
            (JR/jfor false false (< @l_i (JR/alen @l_surfaces)) (do (vreset! l_i (unchecked-int (unchecked-add @l_i 4))))
            (if (and (and (and (> l_right (double (JR/c2i (unchecked-int (unchecked-add (JR/invoke l_map :jm_getXP_0) (JR/aget* @l_surfaces @l_i)))))) (> l_bottom (double (JR/c2i (unchecked-int (unchecked-add (JR/invoke l_map :jm_getYP_0) (JR/aget* @l_surfaces (unchecked-int (unchecked-add @l_i 1))))))))) (< l_left (double (JR/c2i (unchecked-int (unchecked-add (JR/invoke l_map :jm_getXP_0) (JR/aget* @l_surfaces (unchecked-int (unchecked-add @l_i 2))))))))) (< l_top (double (JR/c2i (unchecked-int (unchecked-add (JR/invoke l_map :jm_getYP_0) (JR/aget* @l_surfaces (unchecked-int (unchecked-add @l_i 3)))))))))
                (do
                (JR/jreturn true)))))
        false)))

    
(defn jm_intersectsTiles_2 [p_map p_other]
  (let [this nil l_map p_map l_other p_other l_surfaces (volatile! nil) l_i (volatile! nil)](JR/method
        (vreset! l_surfaces (JR/fget l_other :tileSurfaces))
        (if (JR/eq @l_surfaces (JR/sget 'GDGameLayer "NO_TILE_SURFACES"))
            (do
            (JR/jreturn (GDInstruction/jm_tileOverlap_5 l_map (JR/scall 'GDInstructionOperands :jm_property_2 (JR/fget l_other :gdObject) "BoundingBoxLeft") (JR/scall 'GDInstructionOperands :jm_property_2 (JR/fget l_other :gdObject) "BoundingBoxTop") (JR/scall 'GDInstructionOperands :jm_property_2 (JR/fget l_other :gdObject) "BoundingBoxRight") (JR/scall 'GDInstructionOperands :jm_property_2 (JR/fget l_other :gdObject) "BoundingBoxBottom")))))
        (do (vreset! l_i 0)
            (JR/jfor false false (< @l_i (JR/alen @l_surfaces)) (do (vreset! l_i (unchecked-int (unchecked-add @l_i 4))))
            (if (GDInstruction/jm_tileOverlap_5 l_map (unchecked-int (unchecked-add (JR/invoke l_other :jm_getXP_0) (JR/aget* @l_surfaces @l_i))) (unchecked-int (unchecked-add (JR/invoke l_other :jm_getYP_0) (JR/aget* @l_surfaces (unchecked-int (unchecked-add @l_i 1))))) (unchecked-int (unchecked-add (JR/invoke l_other :jm_getXP_0) (JR/aget* @l_surfaces (unchecked-int (unchecked-add @l_i 2))))) (unchecked-int (unchecked-add (JR/invoke l_other :jm_getYP_0) (JR/aget* @l_surfaces (unchecked-int (unchecked-add @l_i 3))))))
                (do
                (JR/jreturn true)))))
        false)))

    
(defn jm_orbitContact_3 [p_surface p_moving p_contact]
  (let [this nil l_surface p_surface l_moving p_moving l_contact p_contact l_angle (volatile! nil) l_cos (volatile! nil) l_sin (volatile! nil) l_dx (volatile! nil) l_dy (volatile! nil) l_c (volatile! nil) l_s (volatile! nil) l_u (volatile! nil) l_v (volatile! nil) l_along (volatile! nil) l_across (volatile! nil) l_sign (volatile! nil)](JR/method
        (vreset! l_angle (java.lang.Math/toRadians (double (JR/invoke l_surface :jm_Angle_0))))
        (vreset! l_cos (java.lang.Math/cos (double @l_angle)))
        (vreset! l_sin (java.lang.Math/sin (double @l_angle)))
        (vreset! l_dx (double (JR/c2i (unchecked-int (unchecked-subtract (JR/invoke l_moving :jm_CenterX_0) (JR/invoke l_surface :jm_CenterX_0))))))
        (vreset! l_dy (double (JR/c2i (unchecked-int (unchecked-subtract (JR/invoke l_moving :jm_CenterY_0) (JR/invoke l_surface :jm_CenterY_0))))))
        (vreset! l_c (abs @l_cos))
        (vreset! l_s (abs @l_sin))
        (if (or (> (* 2 (abs @l_dx)) (JR/add (JR/add (double (JR/c2i (JR/fget l_moving :width))) (* @l_c (double (JR/c2i (JR/fget l_surface :width))))) (* @l_s (double (JR/c2i (JR/fget l_surface :height)))))) (> (* 2 (abs @l_dy)) (JR/add (JR/add (double (JR/c2i (JR/fget l_moving :height))) (* @l_s (double (JR/c2i (JR/fget l_surface :width))))) (* @l_c (double (JR/c2i (JR/fget l_surface :height)))))))
            (do
            (JR/jreturn false)))
        (vreset! l_u (JR/add (* @l_dx @l_cos) (* @l_dy @l_sin)))
        (vreset! l_v (- (* @l_dy @l_cos) (* @l_dx @l_sin)))
        (vreset! l_along (- (* (JR/add (JR/add (double (JR/c2i (JR/fget l_surface :width))) (* @l_c (double (JR/c2i (JR/fget l_moving :width))))) (* @l_s (double (JR/c2i (JR/fget l_moving :height))))) 0.5) (abs @l_u)))
        (vreset! l_across (- (* (JR/add (JR/add (double (JR/c2i (JR/fget l_surface :height))) (* @l_s (double (JR/c2i (JR/fget l_moving :width))))) (* @l_c (double (JR/c2i (JR/fget l_moving :height))))) 0.5) (abs @l_v)))
        (if (or (< @l_along 0.0) (< @l_across 0.0))
            (do
            (JR/jreturn false)))
        (if (== (JR/alen l_contact) 3)
            (do
            (vreset! l_sign (java.lang.Math/copySign (double 1.0) (double (if (< @l_along @l_across) @l_u @l_v))))
            (JR/aset* l_contact 0 (* @l_sign (if (< @l_along @l_across) @l_cos (- @l_sin))))
            (JR/aset* l_contact 1 (* @l_sign (if (< @l_along @l_across) @l_sin @l_cos)))
            (JR/aset* l_contact 2 (JR/add (min @l_along @l_across) 1))))
        true)))

    
(defn jm_fieldContact_3 [p_field p_body p_displacement]
  (let [this nil l_field p_field l_body p_body l_displacement p_displacement l_left (volatile! nil) l_right (volatile! nil) l_top (volatile! nil) l_bottom (volatile! nil) l_west (volatile! nil) l_east (volatile! nil) l_north (volatile! nil) l_south (volatile! nil) l_bounds (volatile! nil) l_x (volatile! nil) l_y (volatile! nil) l_endX (volatile! nil) l_endY (volatile! nil) l_i (volatile! nil) l_dx (volatile! nil) l_dy (volatile! nil)](JR/method
        (vreset! l_left (JR/scall 'GDInstructionOperands :jm_edgeCoordinate_2 l_body "BoundingBoxLeft"))
        (vreset! l_right (JR/scall 'GDInstructionOperands :jm_edgeCoordinate_2 l_body "BoundingBoxRight"))
        (vreset! l_top (JR/scall 'GDInstructionOperands :jm_edgeCoordinate_2 l_body "BoundingBoxTop"))
        (vreset! l_bottom (JR/scall 'GDInstructionOperands :jm_edgeCoordinate_2 l_body "BoundingBoxBottom"))
        (vreset! l_west 0.0)
        (vreset! l_east 0.0)
        (vreset! l_north 0.0)
        (vreset! l_south 0.0)
        (vreset! l_bounds (JR/invoke l_field :jm_hitboxes_0))
        (do (vreset! l_i 0)
            (JR/jfor false true (< @l_i (JR/alen @l_bounds)) (do (vreset! l_i (unchecked-int (unchecked-add @l_i 4))))
            (vreset! l_x (JR/aget* @l_bounds @l_i))
            (vreset! l_y (JR/aget* @l_bounds (unchecked-int (unchecked-add @l_i 1))))
            (vreset! l_endX (unchecked-int (unchecked-add @l_x (JR/aget* @l_bounds (unchecked-int (unchecked-add @l_i 2))))))
            (vreset! l_endY (unchecked-int (unchecked-add @l_y (JR/aget* @l_bounds (unchecked-int (unchecked-add @l_i 3))))))
            (if (or (or (or (<= @l_right (double (JR/c2i @l_x))) (>= @l_left (double (JR/c2i @l_endX)))) (>= @l_top (double (JR/c2i @l_endY)))) (<= @l_bottom (double (JR/c2i @l_y))))
                (do
                (JR/jcontinue)))
            (if (== (JR/alen l_displacement) 0)
                (do
                (JR/jreturn true)))
            (vreset! l_west (max @l_west (- @l_right (double (JR/c2i @l_x)))))
            (vreset! l_east (max @l_east (- (double (JR/c2i @l_endX)) @l_left)))
            (vreset! l_north (max @l_north (- @l_bottom (double (JR/c2i @l_y)))))
            (vreset! l_south (max @l_south (- (double (JR/c2i @l_endY)) @l_top)))))
        (if (== @l_west 0.0)
            (do
            (JR/jreturn false)))
        (vreset! l_dx (if (< @l_west @l_east) (- (java.lang.Math/ceil (double @l_west))) (java.lang.Math/ceil (double @l_east))))
        (vreset! l_dy (if (< @l_north @l_south) (- (java.lang.Math/ceil (double @l_north))) (java.lang.Math/ceil (double @l_south))))
        (JR/aset* l_displacement 0 (if (< (abs @l_dx) (abs @l_dy)) @l_dx 0))
        (JR/aset* l_displacement 1 (if (< (abs @l_dx) (abs @l_dy)) 0 @l_dy))
        true)))

    
(defn jm_intersects_2 [p_first p_second]
  (let [this nil l_first p_first l_second p_second l_a (volatile! nil) l_b (volatile! nil)](JR/method
        (if (or (or (JR/eq l_first l_second) (JR/invoke l_first :jm_isDestroyed_0)) (JR/invoke l_second :jm_isDestroyed_0))
            (do
            (JR/jreturn false)))
        (if (not (JR/eq (JR/fget l_first :field) (JR/sget 'GDMarchingField "EMPTY")))
            (do
            (JR/jreturn (GDInstruction/jm_fieldContact_3 (JR/fget l_first :field) l_second (GDInstruction/jstatic_NO_CONTACT)))))
        (if (not (JR/eq (JR/fget l_second :field) (JR/sget 'GDMarchingField "EMPTY")))
            (do
            (JR/jreturn (GDInstruction/jm_fieldContact_3 (JR/fget l_second :field) l_first (GDInstruction/jstatic_NO_CONTACT)))))
        (if (and (JR/invoke l_first :jm_hasPathBox_0) (JR/invoke l_second :jm_hasPathBox_0))
            (do
            (JR/jreturn (JR/invoke l_first :jm_pathContact_1 l_second))))
        (vreset! l_a (JR/fget l_first :gdObject))
        (vreset! l_b (JR/fget l_second :gdObject))
        (if (and (JR/fget @l_b :orbitSurface) (== (JR/invoke @l_a :jm_Angle_0) 0))
            (do
            (JR/jreturn (GDInstruction/jm_orbitContact_3 @l_b @l_a (GDInstruction/jstatic_NO_CONTACT)))))
        (if (and (JR/fget @l_a :orbitSurface) (== (JR/invoke @l_b :jm_Angle_0) 0))
            (do
            (JR/jreturn (GDInstruction/jm_orbitContact_3 @l_a @l_b (GDInstruction/jstatic_NO_CONTACT)))))
        (if (and (and (and (and (and (== (JR/invoke @l_a :jm_Angle_0) 0) (== (JR/invoke @l_b :jm_Angle_0) 0)) (> (JR/fget @l_a :width) 0)) (> (JR/fget @l_a :height) 0)) (> (JR/fget @l_b :width) 0)) (> (JR/fget @l_b :height) 0))
            (do
            (if (and (> (JR/alen (JR/invoke @l_a :jm_collisionParts_0)) 0) (== (JR/alen (JR/invoke @l_b :jm_collisionParts_0)) 0))
                (do
                (JR/jreturn (JR/invoke @l_a :jm_intersectsCenteredParts_1 @l_b))))
            (if (and (> (JR/alen (JR/invoke @l_b :jm_collisionParts_0)) 0) (== (JR/alen (JR/invoke @l_a :jm_collisionParts_0)) 0))
                (do
                (JR/jreturn (JR/invoke @l_b :jm_intersectsCenteredParts_1 @l_a))))))
        (if (and (and (and (and (> (JR/fget @l_a :width) 0) (> (JR/fget @l_b :width) 0)) (> (JR/fget @l_a :height) 0)) (> (JR/fget @l_b :height) 0)) (or (or (or (< (JR/scall 'GDInstructionOperands :jm_property_2 @l_a "BoundingBoxRight") (JR/scall 'GDInstructionOperands :jm_property_2 @l_b "BoundingBoxLeft")) (< (JR/scall 'GDInstructionOperands :jm_property_2 @l_b "BoundingBoxRight") (JR/scall 'GDInstructionOperands :jm_property_2 @l_a "BoundingBoxLeft"))) (< (JR/scall 'GDInstructionOperands :jm_property_2 @l_a "BoundingBoxBottom") (JR/scall 'GDInstructionOperands :jm_property_2 @l_b "BoundingBoxTop"))) (< (JR/scall 'GDInstructionOperands :jm_property_2 @l_b "BoundingBoxBottom") (JR/scall 'GDInstructionOperands :jm_property_2 @l_a "BoundingBoxTop"))))
            (do
            (JR/jreturn false)))
        (if (not (JR/eq (JR/fget l_first :tileSurfaces) (JR/sget 'GDGameLayer "NO_TILE_SURFACES")))
            (do
            (JR/jreturn (GDInstruction/jm_intersectsTiles_2 l_first l_second))))
        (if (not (JR/eq (JR/fget l_second :tileSurfaces) (JR/sget 'GDGameLayer "NO_TILE_SURFACES")))
            (do
            (JR/jreturn (GDInstruction/jm_intersectsTiles_2 l_second l_first))))
        (if (and (and (and (== (JR/fget @l_b :width) 0) (== (JR/fget @l_b :height) 0)) (> (JR/fget @l_a :width) 0)) (> (JR/fget @l_a :height) 0))
            (do
            (JR/jreturn (JR/invoke (JR/invoke l_second :jm_getCollidableInferface_0) :jm_isCollision_2 l_second l_first))))
        (JR/invoke (JR/invoke l_first :jm_getCollidableInferface_0) :jm_isCollision_2 l_first l_second))))

    
(defn jm_restrictLinkSource_2 [p_layers p_source]
  (let [this nil l_layers p_layers l_source p_source]
        (if (JR/invoke l_layers :jm_contains_1 l_source)
            (do
            (JR/invoke l_layers :jm_clear_0)
            (JR/invoke l_layers :jm_add_1 l_source)))))

    
(defn jm_followRectangleBorder_1 [this p_picked]
  (let [ l_picked p_picked l_centers (volatile! nil) l_chooseCorner (volatile! nil) l_selectedCenter (volatile! nil) l_distance (volatile! nil) l_center (volatile! nil) l_nextDistance (volatile! nil) l_i (volatile! nil) l_path (volatile! nil) l_ (volatile! nil) l_moving (volatile! nil)]
        (JR/invoke this :jm_collect_2 (GDInstruction/jm_p_1 this 1) (JR/fget this :selection))
        (if (== (JR/alen l_picked) 1)
            (do
            (GDInstruction/jm_restrictLinkSource_2 (JR/fget this :selection) (JR/aget* l_picked 0))))
        (vreset! l_centers (JR/jvm-new java.util.ArrayList))
        (JR/invoke this :jm_collect_2 (GDInstruction/jm_p_1 this 3) @l_centers)
        (vreset! l_chooseCorner (JR/sequals (JR/fget this :type) "RectangleMovement::MoveToNearestCorner"))
        (let [jfe_N226280 (JR/invoke (JR/fget this :selection) :jm_iterator_0)]
            (JR/jwhile false true (JR/invoke jfe_N226280 :jm_hasNext_0) (vreset! l_moving (JR/invoke jfe_N226280 :jm_next_0))
            (if (or (JR/invoke @l_moving :jm_isDestroyed_0) (JR/eq (JR/fget @l_moving :rectanglePath) (JR/sget 'GDRectanglePath "EMPTY")))
                (do
                (JR/jcontinue)))
            (vreset! l_selectedCenter (unchecked-int (unchecked-negate (JR/c2i 1))))
            (vreset! l_distance java.lang.Double/POSITIVE_INFINITY)
            (do (vreset! l_i 0)
                (JR/jfor true true (< @l_i (JR/invoke @l_centers :jm_size_0)) (do (JR/vinc l_i 1 :int false))
                (vreset! l_center (JR/invoke @l_centers :jm_get_1 @l_i))
                (if (or (JR/eq @l_moving @l_center) (JR/invoke @l_center :jm_isDestroyed_0))
                    (do
                    (JR/jcontinue)))
                (if (JR/invoke (JR/fget @l_moving :linkedGDGameLayerList) :jm_contains_1 @l_center)
                    (do
                    (vreset! l_selectedCenter @l_i)
                    (JR/jbreak)))
                (vreset! l_nextDistance (JR/scall 'GDInstructionOperands :jm_distanceToClosestEdge_2 @l_center @l_moving))
                (if (< @l_nextDistance @l_distance)
                    (do
                    (vreset! l_distance @l_nextDistance)
                    (vreset! l_selectedCenter @l_i)))))
            (if (< @l_selectedCenter 0)
                (do
                (JR/jcontinue)))
            (vreset! l_center (JR/invoke @l_centers :jm_get_1 @l_selectedCenter))
            (if (not (JR/invoke (JR/fget @l_moving :linkedGDGameLayerList) :jm_contains_1 @l_center))
                (do
                (GDInstruction/jm_link_2 @l_moving @l_center)
                (JR/invoke (JR/fget this :variables) :jm_set_3 (JR/fget @l_moving :gdObject) "__RectangleMovement.Linked" true)
                (JR/invoke (JR/fget this :variables) :jm_set_3 (JR/fget @l_moving :gdObject) "__RectangleMovement.DistanceToClosestEdge" @l_distance)))
            (vreset! l_path (JR/fget @l_moving :rectanglePath))
            (JR/invoke @l_path :jm_set_2 "SetLeft" (JR/scall 'GDInstructionOperands :jm_edgeCoordinate_2 @l_center "BoundingBoxLeft"))
            (JR/invoke @l_path :jm_set_2 "SetRight" (JR/scall 'GDInstructionOperands :jm_edgeCoordinate_2 @l_center "BoundingBoxRight"))
            (JR/invoke @l_path :jm_set_2 "SetTop" (JR/scall 'GDInstructionOperands :jm_edgeCoordinate_2 @l_center "BoundingBoxTop"))
            (JR/invoke @l_path :jm_set_2 "SetBottom" (JR/scall 'GDInstructionOperands :jm_edgeCoordinate_2 @l_center "BoundingBoxBottom"))
            (if @l_chooseCorner
                (do
                (JR/invoke @l_path :jm_nearestCorner_2 (JR/scall 'GDInstructionOperands :jm_movingCenter_2 @l_moving true) (JR/scall 'GDInstructionOperands :jm_movingCenter_2 @l_moving false))))))
        true))
(JR/signature 'GDInstruction :jm_followRectangleBorder_1 "[Lorg/allbinary/game/layer/GDGameLayer;" 'jm_followRectangleBorder_1)

    
(defn jm_withUnlinkOnDelete_0 [this]
  (let []
        (JR/fset this :unlinkOnDelete true)
        this))

    
(defn jm_unlinkAll_1 [p_owner]
  (let [this nil l_owner p_owner l_links (volatile! nil) l_partner (volatile! nil) l_n (volatile! nil)]
        (vreset! l_links (JR/fget l_owner :linkedGDGameLayerList))
        (do (vreset! l_n (unchecked-int (unchecked-subtract (JR/invoke @l_links :jm_size_0) 1)))
            (JR/jfor false false (>= @l_n 0) (do (JR/vinc l_n -1 :int false))
            (vreset! l_partner (JR/invoke @l_links :jm_get_1 @l_n))
            (JR/invoke (JR/fget @l_partner :linkedGDGameLayerList) :jm_remove_1 l_owner)))
        (JR/invoke @l_links :jm_clear_0)))

    
(defn jm_link_2 [p_first p_second]
  (let [this nil l_first p_first l_second p_second](JR/method
        (if (or (or (JR/eq l_first l_second) (JR/invoke l_first :jm_isDestroyed_0)) (JR/invoke l_second :jm_isDestroyed_0))
            (do
            (JR/jreturn)))
        (if (not (JR/invoke (JR/fget l_first :linkedGDGameLayerList) :jm_contains_1 l_second))
            (do
            (JR/invoke (JR/fget l_first :linkedGDGameLayerList) :jm_add_1 l_second)))
        (if (not (JR/invoke (JR/fget l_second :linkedGDGameLayerList) :jm_contains_1 l_first))
            (do
            (JR/invoke (JR/fget l_second :linkedGDGameLayerList) :jm_add_1 l_first))))))

    
(defn jm_bombCoordinate_1 [p_position]
  (let [this nil l_position p_position]
        (unchecked-int (unchecked-multiply (JR/i32 (java.lang.Math/round (double (/ (double (double (JR/c2i l_position))) (double (JR/c2i (GDInstruction/jstatic_BOMB_CELL))))))) (GDInstruction/jstatic_BOMB_CELL)))))

    
(defn jm_canPutBomb_1 [this p_player]
  (let [ l_player p_player l_settings (volatile! nil) l_capacity (volatile! nil) l_id (volatile! nil) l_x (volatile! nil) l_y (volatile! nil) l_owned (volatile! nil) l_ (volatile! nil) l_bomb (volatile! nil)](JR/method
        (vreset! l_settings (str (JR/s (str (JR/s "__behavior.") (JR/s (GDInstruction/jm_p_1 this 1)))) (JR/s ".")))
        (vreset! l_capacity (JR/d2i (JR/invoke this :jm_numericVariable_2 (JR/fget l_player :gdObject) (str (JR/s @l_settings) (JR/s "BombCapacity")))))
        (vreset! l_id (JR/d2i (JR/invoke this :jm_numericVariable_2 (JR/fget l_player :gdObject) (str (JR/s @l_settings) (JR/s "Id")))))
        (vreset! l_x (GDInstruction/jm_bombCoordinate_1 (JR/invoke (JR/fget l_player :gdObject) :jm_X_0)))
        (vreset! l_y (GDInstruction/jm_bombCoordinate_1 (JR/invoke (JR/fget l_player :gdObject) :jm_Y_0)))
        (JR/invoke this :jm_collectScene_2 (GDInstruction/jm_p_1 this 2) (JR/fget (JR/fget this :state) :bombCandidates))
        (vreset! l_owned 0)
        (let [jfe_N229143 (JR/invoke (JR/fget (JR/fget this :state) :bombCandidates) :jm_iterator_0)]
            (JR/jwhile false true (JR/invoke jfe_N229143 :jm_hasNext_0) (vreset! l_bomb (JR/invoke jfe_N229143 :jm_next_0))
            (if (JR/invoke @l_bomb :jm_isDestroyed_0)
                (do
                (JR/jcontinue)))
            (if (and (== (JR/invoke (JR/fget @l_bomb :gdObject) :jm_X_0) @l_x) (== (JR/invoke (JR/fget @l_bomb :gdObject) :jm_Y_0) @l_y))
                (do
                (JR/jreturn false)))
            (if (== (JR/invoke this :jm_numericVariable_2 (JR/fget @l_bomb :gdObject) (str (JR/s (str (JR/s "__behavior.") (JR/s (GDInstruction/jm_p_1 this 3)))) (JR/s ".PlayerId"))) (double (JR/c2i @l_id)))
                (do
                (JR/vinc l_owned 1 :int false)))))
        (< @l_owned @l_capacity))))
(JR/signature 'GDInstruction :jm_canPutBomb_1 "Lorg/allbinary/game/layer/GDGameLayer;" 'jm_canPutBomb_1)

    
(defn jm_putBomb_1 [this p_player]
  (let [ l_player p_player l_factory (volatile! nil) l_settings (volatile! nil) l_id (volatile! nil) l_range (volatile! nil) l_x (volatile! nil) l_y (volatile! nil) l_bomb (volatile! nil) l_behavior (volatile! nil)](JR/method
        (vreset! l_factory (JR/invoke (JR/fget this :namedObjects) :jm_get_1 (GDInstruction/jm_p_1 this 2)))
        (if (or (nil? @l_factory) (not (GDInstruction/jm_canPutBomb_1 this l_player)))
            (do
            (JR/jreturn)))
        (vreset! l_settings (str (JR/s (str (JR/s "__behavior.") (JR/s (GDInstruction/jm_p_1 this 1)))) (JR/s ".")))
        (vreset! l_id (JR/d2i (JR/invoke this :jm_numericVariable_2 (JR/fget l_player :gdObject) (str (JR/s @l_settings) (JR/s "Id")))))
        (vreset! l_range (JR/d2i (JR/invoke this :jm_numericVariable_2 (JR/fget l_player :gdObject) (str (JR/s @l_settings) (JR/s "BombRange")))))
        (vreset! l_x (GDInstruction/jm_bombCoordinate_1 (JR/invoke (JR/fget l_player :gdObject) :jm_X_0)))
        (vreset! l_y (GDInstruction/jm_bombCoordinate_1 (JR/invoke (JR/fget l_player :gdObject) :jm_Y_0)))
        (vreset! l_bomb (JR/invoke @l_factory :jm_create_4 (JR/fget this :state) @l_x @l_y ""))
        (vreset! l_behavior (str (JR/s (str (JR/s "__behavior.") (JR/s (GDInstruction/jm_p_1 this 3)))) (JR/s ".")))
        (JR/invoke (JR/fget this :variables) :jm_set_3 (JR/fget @l_bomb :gdObject) (str (JR/s @l_behavior) (JR/s "PlayerId")) @l_id)
        (JR/invoke (JR/fget this :variables) :jm_set_3 (JR/fget @l_bomb :gdObject) (str (JR/s (GDInstruction/jm_p_1 this 3)) (JR/s "::PlayerId")) @l_id)
        (JR/invoke (JR/fget this :variables) :jm_set_3 (JR/fget @l_bomb :gdObject) (str (JR/s @l_behavior) (JR/s "ExplosionRange")) @l_range)
        (JR/invoke (JR/fget this :variables) :jm_set_3 (JR/fget @l_bomb :gdObject) (str (JR/s "IsOverlaping.") (JR/s @l_id)) true)
        (JR/invoke (JR/fget this :state) :jm_resetObjectTimer_2 @l_bomb "Detonator")
        (JR/fset (JR/fget @l_bomb :gdObject) :zOrder (unchecked-int (unchecked-add (unchecked-int (unchecked-add (JR/fget (JR/fget @l_bomb :gdObject) :placementDepthBase) @l_y)) (GDInstruction/jstatic_BOMB_DEPTH))))
        (JR/invoke @l_bomb :jm_moveDXYZ_3 0 0 (unchecked-int (unchecked-subtract (JR/fget (JR/fget @l_bomb :gdObject) :zOrder) (JR/invoke @l_bomb :jm_getZP_0))))
        (JR/invoke (JR/fget this :state) :jm_updateDepth_1 @l_bomb))))
(JR/signature 'GDInstruction :jm_putBomb_1 "Lorg/allbinary/game/layer/GDGameLayer;" 'jm_putBomb_1)

    
(defn jm_bombContact_2 [this p_player p_allow]
  (let [ l_player p_player l_allow p_allow l_key (volatile! nil) l_touching (volatile! nil) l_distance (volatile! nil) l_ (volatile! nil) l_bomb (volatile! nil)]
        (vreset! l_key (str (JR/s "IsOverlaping.") (JR/s (JR/d2i (JR/invoke this :jm_numericVariable_2 (JR/fget l_player :gdObject) (str (JR/s (str (JR/s "__behavior.") (JR/s (GDInstruction/jm_p_1 this 1)))) (JR/s ".Id")))))))
        (JR/invoke this :jm_collectScene_2 (GDInstruction/jm_p_1 this 2) (JR/fget (JR/fget this :state) :bombCandidates))
        (let [jfe_N230951 (JR/invoke (JR/fget (JR/fget this :state) :bombCandidates) :jm_iterator_0)]
            (JR/jwhile false true (JR/invoke jfe_N230951 :jm_hasNext_0) (vreset! l_bomb (JR/invoke jfe_N230951 :jm_next_0))
            (if (JR/invoke @l_bomb :jm_isDestroyed_0)
                (do
                (JR/jcontinue)))
            (vreset! l_touching (GDInstruction/jm_intersects_2 l_player @l_bomb))
            (if l_allow
                (do
                (if @l_touching
                    (do
                    (JR/invoke (JR/fget this :variables) :jm_set_3 (JR/fget @l_bomb :gdObject) @l_key true)))
                (JR/jcontinue)))
            (if (JR/invoke true :jm_equals_1 (JR/invoke (JR/fget this :variables) :jm_get_2 (JR/fget @l_bomb :gdObject) @l_key))
                (do
                (vreset! l_distance (java.lang.Math/hypot (double (unchecked-int (unchecked-subtract (JR/invoke (JR/fget l_player :gdObject) :jm_CenterX_0) (JR/invoke (JR/fget @l_bomb :gdObject) :jm_CenterX_0)))) (double (unchecked-int (unchecked-subtract (JR/invoke (JR/fget l_player :gdObject) :jm_CenterY_0) (JR/invoke (JR/fget @l_bomb :gdObject) :jm_CenterY_0))))))
                (if (<= @l_distance (double (JR/c2i (GDInstruction/jstatic_BOMB_CLEARANCE))))
                    (do
                    (JR/jcontinue)))
                (JR/invoke (JR/fget this :variables) :jm_set_3 (JR/fget @l_bomb :gdObject) @l_key false)))
            (if @l_touching
                (do
                (JR/invoke (JR/fget (JR/fget this :state) :topDown) :jm_separate_2 l_player @l_bomb)))))))
(JR/signature 'GDInstruction :jm_bombContact_2 "Lorg/allbinary/game/layer/GDGameLayer;Z" 'jm_bombContact_2)

    
(defn jm_calculateGridNeighbors_0 [this]
  (let [ l_neighbors (volatile! nil) l_tile (volatile! nil) l_centerX (volatile! nil) l_centerY (volatile! nil) l_count (volatile! nil) l_x (volatile! nil) l_y (volatile! nil) l_ (volatile! nil) l_neighbor (volatile! nil) l_column (volatile! nil) l_row (volatile! nil) l_ (volatile! nil) l_cell (volatile! nil)]
        (JR/invoke this :jm_collect_2 (GDInstruction/jm_p_1 this 1) (JR/fget this :selection))
        (vreset! l_neighbors (JR/jvm-new java.util.ArrayList))
        (JR/invoke this :jm_collect_2 (GDInstruction/jm_p_1 this 2) @l_neighbors)
        (let [jfe_N231839 (JR/invoke (JR/fget this :selection) :jm_iterator_0)]
            (JR/jwhile false true (JR/invoke jfe_N231839 :jm_hasNext_0) (vreset! l_cell (JR/invoke jfe_N231839 :jm_next_0))
            (if (JR/invoke @l_cell :jm_isDestroyed_0)
                (do
                (JR/jcontinue)))
            (vreset! l_tile (JR/fget @l_cell :gdObject))
            (vreset! l_centerX (JR/invoke @l_tile :jm_CenterX_0))
            (vreset! l_centerY (JR/invoke @l_tile :jm_CenterY_0))
            (vreset! l_count 0)
            (do (vreset! l_row (unchecked-int (unchecked-negate (JR/c2i 1))))
                (JR/jfor false false (<= @l_row 1) (do (JR/vinc l_row 1 :int false))
                (do (vreset! l_column (unchecked-int (unchecked-negate (JR/c2i 1))))
                    (JR/jfor false false (<= @l_column 1) (do (JR/vinc l_column 1 :int false))
                    (vreset! l_x (unchecked-int (unchecked-add @l_centerX (unchecked-int (unchecked-multiply @l_column (JR/fget @l_tile :width))))))
                    (vreset! l_y (unchecked-int (unchecked-add @l_centerY (unchecked-int (unchecked-multiply @l_row (JR/fget @l_tile :width))))))
                    (let [jfe_N232206 (JR/invoke @l_neighbors :jm_iterator_0)]
                        (JR/jwhile true true (JR/invoke jfe_N232206 :jm_hasNext_0) (vreset! l_neighbor (JR/invoke jfe_N232206 :jm_next_0))
                        (if (or (JR/eq @l_neighbor @l_cell) (JR/invoke @l_neighbor :jm_isDestroyed_0))
                            (do
                            (JR/jcontinue)))
                        (if (GDInstruction/jm_linkPoint_3 this @l_neighbor (JR/add @l_x (* (JR/fget this :originX) (abs (JR/fget (JR/fget @l_neighbor :gdObject) :scaleX)))) (JR/add @l_y (* (JR/fget this :originY) (abs (JR/fget (JR/fget @l_neighbor :gdObject) :scaleY)))))
                            (do
                            (JR/vinc l_count 1 :int false)
                            (JR/jbreak)))))))))
            (JR/invoke (JR/fget this :variables) :jm_set_3 @l_tile (JR/sget 'GDInstructionOperands "GRID_NEIGHBORS") @l_count)))
        true))

    
(defn jm_linkHexagonalNeighbors_1 [this p_picked]
  (let [ l_picked p_picked l_neighbors (volatile! nil) l_width (volatile! nil) l_row (volatile! nil) l_x (volatile! nil) l_y (volatile! nil) l_ (volatile! nil) l_neighbor (volatile! nil) l_ (volatile! nil) l_source (volatile! nil)]
        (JR/invoke this :jm_collect_2 (GDInstruction/jm_p_1 this 1) (JR/fget this :selection))
        (if (== (JR/alen l_picked) 1)
            (do
            (GDInstruction/jm_restrictLinkSource_2 (JR/fget this :selection) (JR/aget* l_picked 0))))
        (vreset! l_neighbors (JR/jvm-new java.util.ArrayList))
        (JR/invoke this :jm_collect_2 (GDInstruction/jm_p_1 this 2) @l_neighbors)
        (vreset! l_width (GDInstruction/jm_n_1 this 3))
        (vreset! l_row (* (GDInstruction/jm_n_1 this 4) 0.75))
        (let [jfe_N233134 (JR/invoke (JR/fget this :selection) :jm_iterator_0)]
            (JR/jwhile false true (JR/invoke jfe_N233134 :jm_hasNext_0) (vreset! l_source (JR/invoke jfe_N233134 :jm_next_0))
            (if (JR/invoke @l_source :jm_isDestroyed_0)
                (do
                (JR/jcontinue)))
            (let [jfe_N233172 (JR/invoke @l_neighbors :jm_iterator_0)]
                (JR/jwhile false true (JR/invoke jfe_N233172 :jm_hasNext_0) (vreset! l_neighbor (JR/invoke jfe_N233172 :jm_next_0))
                (if (or (JR/eq @l_neighbor @l_source) (JR/invoke @l_neighbor :jm_isDestroyed_0))
                    (do
                    (JR/jcontinue)))
                (vreset! l_x (JR/add (JR/invoke (JR/fget @l_source :gdObject) :jm_X_0) (* (JR/fget this :originX) (abs (JR/fget (JR/fget @l_neighbor :gdObject) :scaleX)))))
                (vreset! l_y (JR/add (JR/invoke (JR/fget @l_source :gdObject) :jm_Y_0) (* (JR/fget this :originY) (abs (JR/fget (JR/fget @l_neighbor :gdObject) :scaleY)))))
                (if (or (or (or (or (or (GDInstruction/jm_linkPoint_3 this @l_neighbor (JR/add @l_x @l_width) @l_y) (GDInstruction/jm_linkPoint_3 this @l_neighbor (- @l_x @l_width) @l_y)) (GDInstruction/jm_linkPoint_3 this @l_neighbor (JR/add @l_x (/ (double @l_width) 2.0)) (JR/add @l_y @l_row))) (GDInstruction/jm_linkPoint_3 this @l_neighbor (- @l_x (/ (double @l_width) 2.0)) (JR/add @l_y @l_row))) (GDInstruction/jm_linkPoint_3 this @l_neighbor (JR/add @l_x (/ (double @l_width) 2.0)) (- @l_y @l_row))) (GDInstruction/jm_linkPoint_3 this @l_neighbor (- @l_x (/ (double @l_width) 2.0)) (- @l_y @l_row)))
                    (do
                    (GDInstruction/jm_link_2 @l_source @l_neighbor)))))))
        true))
(JR/signature 'GDInstruction :jm_linkHexagonalNeighbors_1 "[Lorg/allbinary/game/layer/GDGameLayer;" 'jm_linkHexagonalNeighbors_1)

    
(defn jm_linkPoint_3 [this p_neighbor p_x p_y]
  (let [ l_neighbor p_neighbor l_x p_x l_y p_y]
        (JR/invoke (JR/fget (JR/fget this :state) :platforms) :jm_contains_3 l_neighbor (JR/i32 (java.lang.Math/round (double l_x))) (JR/i32 (java.lang.Math/round (double l_y))))))
(JR/signature 'GDInstruction :jm_linkPoint_3 "Lorg/allbinary/game/layer/GDGameLayer;DD" 'jm_linkPoint_3)

    
(defn jm_canReach_1 [this p_picked]
  (let [ l_picked p_picked l_result (volatile! nil) l_ (volatile! nil) l_candidate (volatile! nil) l_remaining (volatile! nil) l_ (volatile! nil) l_queue (volatile! nil) l_head (volatile! nil) l_distance (volatile! nil) l_found (volatile! nil) l_end (volatile! nil) l_source (volatile! nil) l_links (volatile! nil) l_adjacent (volatile! nil) l_i (volatile! nil)]
        (vreset! l_result (JR/invoke (JR/fget this :state) :jm_picks_1 (JR/fget this :resultNode)))
        (JR/invoke @l_result :jm_reset_0)
        (JR/invoke this :jm_collectScene_2 (GDInstruction/jm_p_1 this 1) (JR/fget this :selection))
        (let [jfe_N234442 (JR/invoke (JR/fget this :selection) :jm_iterator_0)]
            (JR/jwhile false false (JR/invoke jfe_N234442 :jm_hasNext_0) (vreset! l_candidate (JR/invoke jfe_N234442 :jm_next_0))
            (JR/invoke @l_result :jm_consider_1 @l_candidate)))
        (JR/invoke this :jm_collect_2 (GDInstruction/jm_p_1 this 1) (JR/fget this :selection))
        (vreset! l_remaining (JR/jvm-new java.util.IdentityHashMap))
        (let [jfe_N234639 (JR/invoke (JR/fget this :selection) :jm_iterator_0)]
            (JR/jwhile false false (JR/invoke jfe_N234639 :jm_hasNext_0) (vreset! l_candidate (JR/invoke jfe_N234639 :jm_next_0))
            (if (not (JR/invoke @l_candidate :jm_isDestroyed_0))
                (do
                (JR/invoke @l_remaining :jm_put_2 @l_candidate true)))))
        (vreset! l_queue (JR/jvm-new java.util.ArrayList))
        (JR/invoke this :jm_collect_2 (GDInstruction/jm_p_1 this 2) @l_queue)
        (vreset! l_head 0)
        (vreset! l_distance 0)
        (vreset! l_found false)
        (JR/jwhile false false (< @l_head (JR/invoke @l_queue :jm_size_0))
            (vreset! l_end (JR/invoke @l_queue :jm_size_0))
            (JR/jwhile false true (< @l_head @l_end)
                (vreset! l_source (JR/invoke @l_queue :jm_get_1 (JR/vinc l_head 1 :int true)))
                (if (JR/invoke @l_source :jm_isDestroyed_0)
                    (do
                    (JR/jcontinue)))
                (if (== @l_distance 0)
                    (do
                    (JR/invoke (JR/fget this :variables) :jm_set_3 (JR/fget @l_source :gdObject) "__linkTools.weightSum" 0)))
                (vreset! l_links (JR/fget @l_source :linkedGDGameLayerList))
                (do (vreset! l_i 0)
                    (JR/jfor false true (< @l_i (JR/invoke @l_links :jm_size_0)) (do (JR/vinc l_i 1 :int false))
                    (vreset! l_adjacent (JR/invoke @l_links :jm_get_1 @l_i))
                    (if (nil? (JR/invoke @l_remaining :jm_remove_1 @l_adjacent))
                        (do
                        (JR/jcontinue)))
                    (JR/invoke @l_result :jm_include_1 @l_adjacent)
                    (JR/invoke (JR/fget this :variables) :jm_set_3 (JR/fget @l_adjacent :gdObject) "__linkTools.weightSum" (unchecked-int (unchecked-add @l_distance 1)))
                    (JR/invoke @l_queue :jm_add_1 @l_adjacent)
                    (if (not @l_found)
                        (do
                        (GDInstruction/jm_pick_2 this l_picked @l_adjacent)))
                    (vreset! l_found true))))
            (JR/vinc l_distance 1 :int false))
        (not= (JR/fget this :inverted) @l_found)))
(JR/signature 'GDInstruction :jm_canReach_1 "[Lorg/allbinary/game/layer/GDGameLayer;" 'jm_canReach_1)

    
(defn jm_withCollisionPair_2 [this p_output p_moving]
  (let [ l_output p_output l_moving p_moving]
        (JR/fset this :resultNode l_output)
        (JR/fset this :pairSelection true)
        (JR/fset this :movingPair l_moving)
        this))
(JR/signature 'GDInstruction :jm_withCollisionPair_2 "IZ" 'jm_withCollisionPair_2)

    
(defn jm_selectPhysicsPairs_0 [this]
  (let [ l_matches (volatile! nil) l_targets (volatile! nil) l_started (volatile! nil) l_ (volatile! nil) l_layer (volatile! nil) l_ (volatile! nil) l_target (volatile! nil) l_found (volatile! nil) l_hit (volatile! nil) l_ (volatile! nil) l_ (volatile! nil)]
        (vreset! l_matches (JR/invoke (JR/fget this :state) :jm_picks_1 (JR/fget this :resultNode)))
        (JR/invoke @l_matches :jm_reset_0)
        (vreset! l_targets (JR/jvm-new java.util.ArrayList))
        (JR/invoke this :jm_collect_2 (GDInstruction/jm_p_1 this 2) @l_targets)
        (vreset! l_started (JR/sequals (JR/fget this :type) "Physics2::CollisionStarted"))
        (let [jfe_N236228 (JR/invoke (JR/fget this :selection) :jm_iterator_0)]
            (JR/jwhile false false (JR/invoke jfe_N236228 :jm_hasNext_0) (vreset! l_layer (JR/invoke jfe_N236228 :jm_next_0))
            (JR/invoke @l_matches :jm_consider_1 @l_layer)))
        (if (not (JR/fget this :inverted))
            (do
            (let [jfe_N236335 (JR/invoke @l_targets :jm_iterator_0)]
                (JR/jwhile false false (JR/invoke jfe_N236335 :jm_hasNext_0) (vreset! l_target (JR/invoke jfe_N236335 :jm_next_0))
                (JR/invoke @l_matches :jm_consider_1 @l_target)))))
        (vreset! l_found false)
        (let [jfe_N236445 (JR/invoke (JR/fget this :selection) :jm_iterator_0)]
            (JR/jwhile false true (JR/invoke jfe_N236445 :jm_hasNext_0) (vreset! l_layer (JR/invoke jfe_N236445 :jm_next_0))
            (if (JR/invoke @l_layer :jm_isDestroyed_0)
                (do
                (JR/jcontinue)))
            (vreset! l_hit false)
            (let [jfe_N236510 (JR/invoke @l_targets :jm_iterator_0)]
                (JR/jwhile false false (JR/invoke jfe_N236510 :jm_hasNext_0) (vreset! l_target (JR/invoke jfe_N236510 :jm_next_0))
                (if (and (and (not (JR/eq @l_layer @l_target)) (not (JR/invoke @l_target :jm_isDestroyed_0))) (JR/invoke (JR/invoke (JR/fget this :state) :jm_physics_0) :jm_touching_3 @l_layer @l_target @l_started))
                    (do
                    (vreset! l_hit true)
                    (if (not (JR/fget this :inverted))
                        (do
                        (JR/invoke @l_matches :jm_include_1 @l_target)))))))
            (if (not= @l_hit (JR/fget this :inverted))
                (do
                (JR/invoke @l_matches :jm_include_1 @l_layer)
                (vreset! l_found true)))))
        @l_found))

    
(defn jm_selectPair_0 [this]
  (let [ l_matches (volatile! nil) l_targets (volatile! nil) l_ (volatile! nil) l_layer (volatile! nil) l_ (volatile! nil) l_found (volatile! nil) l_blocked (volatile! nil) l_a (volatile! nil) l_b (volatile! nil) l_x (volatile! nil) l_y (volatile! nil) l_u (volatile! nil) l_v (volatile! nil) l_ (volatile! nil) l_target (volatile! nil) l_ (volatile! nil) l_source (volatile! nil)](JR/method
        (vreset! l_matches (JR/invoke (JR/fget this :state) :jm_picks_1 (JR/fget this :resultNode)))
        (JR/invoke @l_matches :jm_reset_0)
        (vreset! l_targets (JR/jvm-new java.util.ArrayList))
        (JR/invoke this :jm_collect_2 (GDInstruction/jm_p_1 this 1) @l_targets)
        (let [jfe_N237125 (JR/invoke (JR/fget this :selection) :jm_iterator_0)]
            (JR/jwhile false false (JR/invoke jfe_N237125 :jm_hasNext_0) (vreset! l_layer (JR/invoke jfe_N237125 :jm_next_0))
            (JR/invoke @l_matches :jm_consider_1 @l_layer)))
        (let [jfe_N237208 (JR/invoke @l_targets :jm_iterator_0)]
            (JR/jwhile false false (JR/invoke jfe_N237208 :jm_hasNext_0) (vreset! l_layer (JR/invoke jfe_N237208 :jm_next_0))
            (JR/invoke @l_matches :jm_consider_1 @l_layer)))
        (vreset! l_found false)
        (let [jfe_N237315 (JR/invoke (JR/fget this :selection) :jm_iterator_0)]
            (JR/jwhile false true (JR/invoke jfe_N237315 :jm_hasNext_0) (vreset! l_source (JR/invoke jfe_N237315 :jm_next_0))
            (if (JR/invoke @l_source :jm_isDestroyed_0)
                (do
                (JR/jcontinue)))
            (vreset! l_blocked false)
            (let [jfe_N237380 (JR/invoke @l_targets :jm_iterator_0)]
                (JR/jwhile true true (JR/invoke jfe_N237380 :jm_hasNext_0) (vreset! l_target (JR/invoke jfe_N237380 :jm_next_0))
                (if (or (JR/eq @l_source @l_target) (JR/invoke @l_target :jm_isDestroyed_0))
                    (do
                    (JR/jcontinue)))
                (vreset! l_a (JR/fget @l_source :gdObject))
                (vreset! l_b (JR/fget @l_target :gdObject))
                (vreset! l_x (- (JR/invoke @l_a :jm_X_0) (* (JR/fget @l_a :boxOriginX) (abs (JR/fget @l_a :scaleX)))))
                (vreset! l_y (- (JR/invoke @l_a :jm_Y_0) (* (JR/fget @l_a :boxOriginY) (abs (JR/fget @l_a :scaleY)))))
                (vreset! l_u (- (JR/invoke @l_b :jm_X_0) (* (JR/fget @l_b :boxOriginX) (abs (JR/fget @l_b :scaleX)))))
                (vreset! l_v (- (JR/invoke @l_b :jm_Y_0) (* (JR/fget @l_b :boxOriginY) (abs (JR/fget @l_b :scaleY)))))
                (if (or (or (or (<= (JR/add @l_x (double (JR/c2i (JR/fget @l_a :width)))) @l_u) (>= @l_x (JR/add @l_u (double (JR/c2i (JR/fget @l_b :width)))))) (<= (JR/add @l_y (double (JR/c2i (JR/fget @l_a :height)))) @l_v)) (>= @l_y (JR/add @l_v (double (JR/c2i (JR/fget @l_b :height))))))
                    (do
                    (JR/jcontinue)))
                (if (JR/fget this :inverted)
                    (do
                    (vreset! l_blocked true)
                    (JR/jbreak)))
                (if (JR/fget this :movingPair)
                    (do
                    (if (and (and (== (JR/fget this :pairFrame) (JR/invoke (JR/fget this :state) :jm_frameIndex_0)) (== (JR/fget this :previousPairX) (JR/invoke @l_a :jm_X_0))) (== (JR/fget this :previousPairY) (JR/invoke @l_a :jm_Y_0)))
                        (do
                        (JR/jthrow (JR/jvm-new java.lang.IllegalStateException (str (JR/s "Collision loop did not move ") (JR/s (JR/fget @l_a :name)))))))
                    (JR/fset this :pairFrame (JR/invoke (JR/fget this :state) :jm_frameIndex_0))
                    (JR/fset this :previousPairX (JR/invoke @l_a :jm_X_0))
                    (JR/fset this :previousPairY (JR/invoke @l_a :jm_Y_0))))
                (JR/invoke @l_matches :jm_include_1 @l_source)
                (JR/invoke @l_matches :jm_include_1 @l_target)
                (JR/jreturn true)))
            (if (and (JR/fget this :inverted) (not @l_blocked))
                (do
                (JR/invoke @l_matches :jm_include_1 @l_source)
                (vreset! l_found true)))))
        @l_found)))

    
(defn jm_saveActionPair_2 [this p_source p_target]
  (let [ l_source p_source l_target p_target l_targetIndex (volatile! nil)]
        (JR/aset* (JR/fget this :collisionContext) 0 l_source)
        (JR/aset* (JR/fget this :collisionContext) 1 l_target)
        (GDInstruction/jm_pick_2 this (JR/fget this :collisionContext) l_source)
        (vreset! l_targetIndex (unchecked-int (unchecked-add (JR/fget this :collisionActionOffset) (JR/fget this :collisionSlot))))
        (if (and (>= (JR/fget this :collisionSlot) 0) (< @l_targetIndex (JR/alen (JR/fget this :collisionContext))))
            (do
            (JR/aset* (JR/fget this :collisionContext) @l_targetIndex l_target)))))
(JR/signature 'GDInstruction :jm_saveActionPair_2 "Lorg/allbinary/game/layer/GDGameLayer;Lorg/allbinary/game/layer/GDGameLayer;" 'jm_saveActionPair_2)

    
(defn jm_filteredContact_2 [this p_source p_target]
  (let [ l_source p_source l_target p_target l_a (volatile! nil) l_b (volatile! nil) l_tolerance (volatile! nil)](JR/method
        (vreset! l_a (JR/fget l_source :gdObject))
        (vreset! l_b (JR/fget l_target :gdObject))
        (if (and (and (> (JR/alen (JR/fget this :parameters)) 4) (== (JR/invoke @l_a :jm_Angle_0) 0)) (== (JR/invoke @l_b :jm_Angle_0) 0))
            (do
            (vreset! l_tolerance (if (JR/sequals "yes" (GDInstruction/jm_p_1 this 4)) 1 0))
            (JR/jreturn (and (and (and (>= (unchecked-int (unchecked-add (JR/invoke @l_a :jm_X_0) (JR/fget @l_a :width))) (unchecked-int (unchecked-add (JR/invoke @l_b :jm_X_0) @l_tolerance))) (>= (unchecked-int (unchecked-add (JR/invoke @l_b :jm_X_0) (JR/fget @l_b :width))) (unchecked-int (unchecked-add (JR/invoke @l_a :jm_X_0) @l_tolerance)))) (>= (unchecked-int (unchecked-add (JR/invoke @l_a :jm_Y_0) (JR/fget @l_a :height))) (unchecked-int (unchecked-add (JR/invoke @l_b :jm_Y_0) @l_tolerance)))) (>= (unchecked-int (unchecked-add (JR/invoke @l_b :jm_Y_0) (JR/fget @l_b :height))) (unchecked-int (unchecked-add (JR/invoke @l_a :jm_Y_0) @l_tolerance)))))))
        (GDInstruction/jm_intersects_2 l_source l_target))))
(JR/signature 'GDInstruction :jm_filteredContact_2 "Lorg/allbinary/game/layer/GDGameLayer;Lorg/allbinary/game/layer/GDGameLayer;" 'jm_filteredContact_2)

    
(defn jm_collisionSelection_1 [this p_picked]
  (let [ l_picked p_picked l_targets (volatile! nil) l_filter (volatile! nil) l_selection (volatile! nil) l_matched (volatile! nil) l_overlap (volatile! nil) l_ (volatile! nil) l_target (volatile! nil) l_ (volatile! nil) l_source (volatile! nil)](JR/method
        (vreset! l_targets (JR/jvm-new java.util.ArrayList))
        (JR/invoke this :jm_collect_2 (GDInstruction/jm_p_1 this 1) @l_targets)
        (vreset! l_filter (JR/sequals (JR/fget this :type) "CollisionNP"))
        (vreset! l_selection (JR/invoke (JR/fget this :state) :jm_picks_1 (JR/fget this :resultNode)))
        (if @l_filter
            (do
            (JR/invoke @l_selection :jm_reset_0)))
        (vreset! l_matched false)
        (let [jfe_N240154 (JR/invoke (JR/fget this :selection) :jm_iterator_0)]
            (JR/jwhile false true (JR/invoke jfe_N240154 :jm_hasNext_0) (vreset! l_source (JR/invoke jfe_N240154 :jm_next_0))
            (if (JR/invoke @l_source :jm_isDestroyed_0)
                (do
                (JR/jcontinue)))
            (vreset! l_overlap false)
            (let [jfe_N240219 (JR/invoke @l_targets :jm_iterator_0)]
                (JR/jwhile true true (JR/invoke jfe_N240219 :jm_hasNext_0) (vreset! l_target (JR/invoke jfe_N240219 :jm_next_0))
                (if (or (JR/eq @l_source @l_target) (JR/invoke @l_target :jm_isDestroyed_0))
                    (do
                    (JR/jcontinue)))
                (vreset! l_overlap (if @l_filter (GDInstruction/jm_filteredContact_2 this @l_source @l_target) (GDInstruction/jm_intersects_2 @l_source @l_target)))
                (if @l_overlap
                    (do
                    (if (and (and (and @l_filter (not @l_matched)) (not (JR/fget this :inverted))) (>= (JR/fget this :collisionActionOffset) 0))
                        (do
                        (GDInstruction/jm_saveActionPair_2 this @l_source @l_target)))
                    (JR/jbreak)))))
            (if @l_filter
                (do
                (JR/invoke @l_selection :jm_consider_1 @l_source)
                (if (not= (JR/fget this :inverted) @l_overlap)
                    (do
                    (if (not @l_matched)
                        (do
                        (GDInstruction/jm_pick_2 this l_picked @l_source)
                        (GDInstruction/jm_pick_2 this (JR/fget this :createSource) @l_source)))
                    (JR/invoke @l_selection :jm_include_1 @l_source)
                    (vreset! l_matched true))))
                (if (not= @l_overlap (JR/sequals (JR/fget this :type) "AllCollide"))
                (do
                (JR/jreturn (JR/fget this :inverted)))))))
        (if @l_filter @l_matched (not (JR/fget this :inverted))))))
(JR/signature 'GDInstruction :jm_collisionSelection_1 "[Lorg/allbinary/game/layer/GDGameLayer;" 'jm_collisionSelection_1)

    
(defn jm_colliding_1 [this p_picked]
  (let [ l_picked p_picked l_candidates (volatile! nil) l_iteration (volatile! nil) l_hits (volatile! nil) l_found (volatile! nil) l_contact (volatile! nil) l_ (volatile! nil) l_first (volatile! nil) l_ (volatile! nil) l_second (volatile! nil) l_ (volatile! nil) l_ (volatile! nil)](JR/method
        (vreset! l_candidates (JR/jvm-new java.util.ArrayList))
        (JR/invoke this :jm_collect_2 (GDInstruction/jm_p_1 this 1) @l_candidates)
        (if (and (and (JR/fget this :iteratedCollisionTarget) (>= (JR/fget this :collisionSlot) 0)) (< (JR/fget this :collisionSlot) (JR/alen l_picked)))
            (do
            (vreset! l_iteration (JR/aget* l_picked (JR/fget this :collisionSlot)))
            (if (not (JR/invoke @l_candidates :jm_contains_1 @l_iteration))
                (do
                (JR/jreturn (JR/fget this :inverted))))
            (JR/invoke @l_candidates :jm_clear_0)
            (JR/invoke @l_candidates :jm_add_1 @l_iteration)))
        (if (>= (JR/fget this :targetCollision) 0)
            (do
            (vreset! l_hits (JR/invoke (JR/fget this :state) :jm_picks_1 (JR/fget this :targetCollision)))
            (JR/invoke @l_hits :jm_reset_0)
            (vreset! l_found false)
            (let [jfe_N241506 (JR/invoke @l_candidates :jm_iterator_0)]
                (JR/jwhile false true (JR/invoke jfe_N241506 :jm_hasNext_0) (vreset! l_second (JR/invoke jfe_N241506 :jm_next_0))
                (JR/invoke @l_hits :jm_consider_1 @l_second)
                (if (JR/invoke @l_second :jm_isDestroyed_0)
                    (do
                    (JR/jcontinue)))
                (vreset! l_contact false)
                (let [jfe_N241602 (JR/invoke (JR/fget this :selection) :jm_iterator_0)]
                    (JR/jwhile true false (JR/invoke jfe_N241602 :jm_hasNext_0) (vreset! l_first (JR/invoke jfe_N241602 :jm_next_0))
                    (if (and (and (not (JR/eq @l_first @l_second)) (not (JR/invoke @l_first :jm_isDestroyed_0))) (GDInstruction/jm_filteredContact_2 this @l_first @l_second))
                        (do
                        (vreset! l_contact true)
                        (if (>= (JR/fget this :collisionActionOffset) 0)
                            (do
                            (GDInstruction/jm_saveActionPair_2 this @l_first @l_second))
                            (do
                            (GDInstruction/jm_pick_2 this (JR/fget this :collisionContext) @l_first)))
                        (if (and (>= (JR/fget this :collisionSlot) 0) (< (JR/fget this :collisionSlot) (JR/alen (JR/fget this :collisionContext))))
                            (do
                            (JR/aset* (JR/fget this :collisionContext) (JR/fget this :collisionSlot) @l_second)))
                        (JR/jbreak)))))
                (if (not= @l_contact (JR/fget this :inverted))
                    (do
                    (JR/invoke @l_hits :jm_include_1 @l_second)
                    (vreset! l_found true)))))
            (JR/jreturn @l_found)))
        (let [jfe_N242137 (JR/invoke (JR/fget this :selection) :jm_iterator_0)]
            (JR/jwhile false true (JR/invoke jfe_N242137 :jm_hasNext_0) (vreset! l_first (JR/invoke jfe_N242137 :jm_next_0))
            (if (JR/invoke @l_first :jm_isDestroyed_0)
                (do
                (JR/jcontinue)))
            (let [jfe_N242175 (JR/invoke @l_candidates :jm_iterator_0)]
                (JR/jwhile false true (JR/invoke jfe_N242175 :jm_hasNext_0) (vreset! l_second (JR/invoke jfe_N242175 :jm_next_0))
                (if (or (JR/eq @l_first @l_second) (JR/invoke @l_second :jm_isDestroyed_0))
                    (do
                    (JR/jcontinue)))
                (if (GDInstruction/jm_intersects_2 @l_first @l_second)
                    (do
                    (if (JR/fget this :inverted)
                        (do
                        (JR/jreturn false)))
                    (if (>= (JR/fget this :collisionActionOffset) 0)
                        (do
                        (GDInstruction/jm_saveActionPair_2 this @l_first @l_second)))
                    (GDInstruction/jm_pick_2 this l_picked @l_first)
                    (if (and (>= (JR/fget this :collisionSlot) 0) (< (JR/fget this :collisionSlot) (JR/alen l_picked)))
                        (do
                        (JR/aset* l_picked (JR/fget this :collisionSlot) @l_second)))
                    (JR/jreturn true)))))))
        (JR/fget this :inverted))))
(JR/signature 'GDInstruction :jm_colliding_1 "[Lorg/allbinary/game/layer/GDGameLayer;" 'jm_colliding_1)

    
(defn jm_dragCamera_0 [this]
  (let [ l_name (volatile! nil) l_direction (volatile! nil) l_x (volatile! nil) l_y (volatile! nil) l_dx (volatile! nil) l_dy (volatile! nil) l_zoom (volatile! nil)](JR/method
        (if (and (> (JR/invoke (JR/fget this :state) :jm_startedTouches_0) 0) (not (JR/invoke (JR/fget this :state) :jm_hasPointer_1 (JR/fget this :cameraPointer))))
            (do
            (JR/fset this :cameraPointer (JR/invoke (JR/fget this :state) :jm_startedId_1 0))
            (JR/fset this :previousPointerX (JR/invoke (JR/fget this :state) :jm_touchCoordinate_2 (JR/fget this :cameraPointer) true))
            (JR/fset this :previousPointerY (JR/invoke (JR/fget this :state) :jm_touchCoordinate_2 (JR/fget this :cameraPointer) false))))
        (if (not (JR/invoke (JR/fget this :state) :jm_hasPointer_1 (JR/fget this :cameraPointer)))
            (do
            (JR/fset this :cameraPointer (unchecked-int (unchecked-negate (JR/c2i 1))))
            (JR/jreturn)))
        (vreset! l_name (GDInstruction/jm_s_1 this 2))
        (vreset! l_direction (GDInstruction/jm_s_1 this 3))
        (vreset! l_x (JR/invoke (JR/fget this :state) :jm_touchCoordinate_2 (JR/fget this :cameraPointer) true))
        (vreset! l_y (JR/invoke (JR/fget this :state) :jm_touchCoordinate_2 (JR/fget this :cameraPointer) false))
        (vreset! l_dx (if (JR/sequals @l_direction "vertical") 0 (unchecked-int (unchecked-subtract (JR/fget this :previousPointerX) @l_x))))
        (vreset! l_dy (if (JR/sequals @l_direction "horizontal") 0 (unchecked-int (unchecked-subtract (JR/fget this :previousPointerY) @l_y))))
        (JR/fset this :previousPointerX @l_x)
        (JR/fset this :previousPointerY @l_y)
        (if (JR/fget this :roomView)
            (do
            (vreset! l_zoom (JR/invoke (JR/fget this :state) :jm_cameraZoom_1 @l_name))
            (JR/invoke (JR/fget this :state) :jm_centerWorldView_3 @l_name (unchecked-int (unchecked-add (JR/invoke (JR/fget this :state) :jm_cameraLeft_1 @l_name) (JR/i32 (java.lang.Math/round (double (/ (double (double (JR/c2i @l_dx))) @l_zoom)))))) (unchecked-int (unchecked-add (JR/invoke (JR/fget this :state) :jm_cameraTop_1 @l_name) (JR/i32 (java.lang.Math/round (double (/ (double (double (JR/c2i @l_dy))) @l_zoom)))))))
            (JR/jreturn)))
        (GDInstruction/jm_setCameraOrigin_3 this @l_name (unchecked-int (unchecked-add (JR/invoke (JR/fget this :state) :jm_cameraLeft_1 @l_name) @l_dx)) (unchecked-int (unchecked-add (JR/invoke (JR/fget this :state) :jm_cameraTop_1 @l_name) @l_dy))))))

    
(defn jm_withDistanceTargets_1 [this p_output]
  (let [ l_output p_output]
        (JR/fset this :distanceTargets true)
        (JR/fset this :resultNode l_output)
        this))
(JR/signature 'GDInstruction :jm_withDistanceTargets_1 "I" 'jm_withDistanceTargets_1)

    
(defn jm_selectDistanceTargets_0 [this]
  (let [ l_result (volatile! nil) l_nearest (volatile! nil) l_matched (volatile! nil) l_target (volatile! nil) l_dx (volatile! nil) l_dy (volatile! nil)]
        (vreset! l_result (JR/invoke (JR/fget this :state) :jm_picks_1 (JR/fget this :resultNode)))
        (JR/invoke @l_result :jm_reset_0)
        (JR/invoke this :jm_collect_2 (GDInstruction/jm_p_1 this 1) (JR/fget this :selection))
        (vreset! l_nearest (JR/invoke (JR/fget (JR/fget this :state) :nearestByNode) :jm_get_1 (JR/fget this :nearestNode)))
        (vreset! l_matched false)
        (do (JR/fset this :selected 0)
            (JR/jfor false true (< (JR/fget this :selected) (JR/invoke (JR/fget this :selection) :jm_size_0)) (do (JR/finc this :selected 1 :any false))
            (vreset! l_target (JR/invoke (JR/fget this :selection) :jm_get_1 (JR/fget this :selected)))
            (JR/invoke @l_result :jm_consider_1 @l_target)
            (if (or (or (or (nil? @l_nearest) (JR/eq @l_nearest @l_target)) (JR/invoke @l_nearest :jm_isDestroyed_0)) (JR/invoke @l_target :jm_isDestroyed_0))
                (do
                (JR/jcontinue)))
            (vreset! l_dx (double (JR/c2i (unchecked-int (unchecked-subtract (JR/invoke (JR/fget @l_target :gdObject) :jm_CenterX_0) (JR/invoke (JR/fget @l_nearest :gdObject) :jm_CenterX_0))))))
            (vreset! l_dy (double (JR/c2i (unchecked-int (unchecked-subtract (JR/invoke (JR/fget @l_target :gdObject) :jm_CenterY_0) (JR/invoke (JR/fget @l_nearest :gdObject) :jm_CenterY_0))))))
            (if (not= (JR/fget this :inverted) (< (java.lang.Math/hypot (double @l_dx) (double @l_dy)) (GDInstruction/jm_n_1 this 2)))
                (do
                (JR/invoke @l_result :jm_include_1 @l_target)
                (vreset! l_matched true)))))
        @l_matched))

    
(defn jm_withNearestNode_1 [this p_node]
  (let [ l_node p_node]
        (JR/fset this :nearestNode l_node)
        this))
(JR/signature 'GDInstruction :jm_withNearestNode_1 "I" 'jm_withNearestNode_1)

    
(defn jm_withObjectSlot_1 [this p_slot]
  (let [ l_slot p_slot]
        (JR/fset this :objectSlot l_slot)
        this))
(JR/signature 'GDInstruction :jm_withObjectSlot_1 "I" 'jm_withObjectSlot_1)

    
(defn jm_pick_2 [this p_picked p_layer]
  (let [ l_picked p_picked l_layer p_layer]
        (if (and (>= (JR/fget this :objectSlot) 0) (< (JR/fget this :objectSlot) (JR/alen l_picked)))
            (do
            (JR/aset* l_picked (JR/fget this :objectSlot) l_layer)))))
(JR/signature 'GDInstruction :jm_pick_2 "[Lorg/allbinary/game/layer/GDGameLayer;Lorg/allbinary/game/layer/GDGameLayer;" 'jm_pick_2)

    
(defn jm_objects_3 [this p_name p_index p_picked]
  (let [ l_name p_name l_index p_index l_picked p_picked l_sceneIndex (volatile! nil) l_ (volatile! nil) l_layer (volatile! nil) l_ (volatile! nil) l_node (volatile! nil) l_action (volatile! nil) l_i (volatile! nil) l_matches (volatile! nil) l_chosen (volatile! nil) l_targets (volatile! nil) l_found (volatile! nil) l_x (volatile! nil) l_y (volatile! nil) l_nearest (volatile! nil) l_best (volatile! nil) l_distance (volatile! nil) l_ (volatile! nil) l_candidate (volatile! nil) l_end (volatile! nil)](JR/method
        (vreset! l_sceneIndex (and (and (>= l_index 0) (JR/sequals l_name (JR/fget this :pointerSelection))) (not (JR/invoke l_name :jm_isEmpty_0))))
        (if (JR/instance-of (JR/invoke (JR/fget this :arguments) :jm_get_1 l_name) 'GDGameLayer)
            (do
            (JR/invoke (JR/fget this :selection) :jm_add_1 (JR/invoke (JR/fget this :arguments) :jm_get_1 l_name)))
            (if @l_sceneIndex
            (do
            (JR/invoke this :jm_collectScene_2 l_name (JR/fget this :selection)))
            (do
            (JR/invoke this :jm_collect_2 l_name (JR/fget this :selection)))))
        (if (or (or (or (or (or (or (or (or (and (and (JR/sequals (JR/fget this :type) "VarObjet") (JR/invoke (GDInstruction/jm_p_1 this 3) :jm_contains_1 ".Variable(")) (not (JR/invoke (GDInstruction/jm_p_1 this 3) :jm_startsWith_1 (str (JR/s l_name) (JR/s "."))))) (JR/fget this :platformCollisionSelection)) (JR/sequals (JR/fget this :type) "Raycast")) (JR/sequals (JR/fget this :type) "RaycastToPosition")) (JR/sequals (JR/fget this :type) "CollisionPoint")) (JR/sequals (JR/fget this :type) "PickRandomInstance")) (JR/sequals (JR/fget this :type) "AjoutHasard")) (JR/invoke (JR/fget this :type) :jm_startsWith_1 "ObjectStack::Contains")) (JR/sequals (JR/fget this :type) "ObjectStack::HasOnTop"))
            (do
            nil)
            (if (and (>= (JR/fget this :objectSlot) 0) (< (JR/fget this :objectSlot) (JR/alen l_picked)))
            (do
            (vreset! l_layer (JR/aget* l_picked (JR/fget this :objectSlot)))
            (if (and (and (and (some? @l_layer) (> (JR/alen (JR/fget this :instanceFilters)) 0)) (JR/sequals l_name (JR/fget (JR/fget @l_layer :gdObject) :name))) (not (JR/invoke (JR/fget this :selection) :jm_contains_1 @l_layer)))
                (do
                (JR/jreturn false)))
            (if (and (some? @l_layer) (or (JR/sequals l_name (JR/fget (JR/fget @l_layer :gdObject) :name)) (JR/invoke (JR/fget this :selection) :jm_contains_1 @l_layer)))
                (do
                (JR/invoke (JR/fget this :selection) :jm_clear_0)
                (JR/invoke (JR/fget this :selection) :jm_add_1 @l_layer))))
            (do
            (let [jfe_N246143 l_picked jfi_N246143 (volatile! 0)]
                (JR/jfor true false (< @jfi_N246143 (JR/alen jfe_N246143)) (vswap! jfi_N246143 inc) (vreset! l_layer (JR/aget* jfe_N246143 @jfi_N246143))
                (if (and (and (and (some? @l_layer) (> (JR/alen (JR/fget this :instanceFilters)) 0)) (JR/sequals l_name (JR/fget (JR/fget @l_layer :gdObject) :name))) (not (JR/invoke (JR/fget this :selection) :jm_contains_1 @l_layer)))
                    (do
                    (JR/jreturn false)))
                (if (and (some? @l_layer) (or (JR/sequals l_name (JR/fget (JR/fget @l_layer :gdObject) :name)) (JR/invoke (JR/fget this :selection) :jm_contains_1 @l_layer)))
                    (do
                    (JR/invoke (JR/fget this :selection) :jm_clear_0)
                    (JR/invoke (JR/fget this :selection) :jm_add_1 @l_layer)
                    (JR/jbreak))))))))
        (if (and (and (JR/fget this :createdOrbitTarget) (< l_index 0)) (> (JR/invoke (JR/fget this :selection) :jm_size_0) 1))
            (do
            (JR/invoke (JR/invoke (JR/fget this :selection) :jm_subList_2 0 (unchecked-int (unchecked-subtract (JR/invoke (JR/fget this :selection) :jm_size_0) 1))) :jm_clear_0)))
        (if (>= l_index 0)
            (do
            (if (>= l_index (JR/invoke (JR/fget this :selection) :jm_size_0))
                (do
                (JR/invoke (JR/fget this :selection) :jm_clear_0))
                (do
                (vreset! l_layer (JR/invoke (JR/fget this :selection) :jm_get_1 l_index))
                (JR/invoke (JR/fget this :selection) :jm_clear_0)
                (if (or (not @l_sceneIndex) (JR/invoke (JR/fget this :state) :jm_overPointer_3 @l_layer (JR/invoke (JR/fget this :util) :jm_MouseX_0) (JR/invoke (JR/fget this :util) :jm_MouseY_0)))
                    (do
                    (JR/invoke (JR/fget this :selection) :jm_add_1 @l_layer)
                    (if @l_sceneIndex
                        (do
                        (let [jfe_N247367 (JR/invoke (JR/fget this :instanceFilters) :jm_iterator_0)]
                            (JR/jwhile false false (JR/invoke jfe_N247367 :jm_hasNext_0) (vreset! l_node (JR/invoke jfe_N247367 :jm_next_0))
                            (JR/invoke (JR/invoke (JR/fget this :state) :jm_picks_1 @l_node) :jm_restrict_1 (JR/fget this :selection))))))))))))
        (if (JR/fget this :behaviorAction)
            (do
            (vreset! l_action (JR/invoke (JR/fget this :behaviorExpressions) :jm_get_1 (JR/fget this :type)))
            (do (vreset! l_i 0)
                (JR/jfor false false (< @l_i (JR/invoke (JR/fget this :selection) :jm_size_0)) (do (JR/vinc l_i 1 :int false))
                (JR/fset this :selected @l_i)
                (JR/invoke @l_action :jm_applyTo_3 this (JR/invoke (JR/fget this :selection) :jm_get_1 @l_i) (JR/fget this :healthDefaults))))
            (JR/jreturn true)))
        (if (JR/fget this :pairSelection)
            (do
            (JR/jreturn (GDInstruction/jm_selectPair_0 this))))
        (if (and (>= (JR/fget this :resultNode) 0) (or (JR/sequals (JR/fget this :type) "Physics2::Collision") (JR/sequals (JR/fget this :type) "Physics2::CollisionStarted")))
            (do
            (JR/jreturn (GDInstruction/jm_selectPhysicsPairs_0 this))))
        (if (or (or (JR/sequals (JR/fget this :type) "NoneCollide") (JR/sequals (JR/fget this :type) "AllCollide")) (and (JR/sequals (JR/fget this :type) "CollisionNP") (>= (JR/fget this :resultNode) 0)))
            (do
            (JR/jreturn (GDInstruction/jm_collisionSelection_1 this l_picked))))
        (if (JR/sequals (JR/fget this :type) "CollisionNP")
            (do
            (JR/jreturn (GDInstruction/jm_colliding_1 this l_picked))))
        (if (or (JR/sequals (JR/fget this :type) "RaycastToPosition") (JR/sequals (JR/fget this :type) "Raycast"))
            (do
            (if (>= (JR/fget this :resultNode) 0)
                (do
                (JR/invoke (JR/invoke (JR/fget this :state) :jm_picks_1 (JR/fget this :resultNode)) :jm_reset_0)))
            (JR/jreturn (GDInstruction/jm_raycast_1 this l_picked))))
        (if (or (or (or (>= (JR/fget this :resultNode) 0) (JR/sequals (JR/fget this :type) "PickRandomInstance")) (JR/sequals (JR/fget this :type) "AjoutHasard")) (JR/sequals (JR/fget this :type) "EstTourne"))
            (do
            (vreset! l_matches (JR/invoke (JR/fget this :state) :jm_picks_1 (JR/fget this :resultNode)))
            (JR/invoke @l_matches :jm_reset_0)
            (if (or (JR/sequals (JR/fget this :type) "PickRandomInstance") (JR/sequals (JR/fget this :type) "AjoutHasard"))
                (do
                (vreset! l_chosen (JR/invoke @l_matches :jm_choose_2 (JR/fget this :selection) (JR/fget (JR/fget this :state) :instanceRandom)))
                (if (and @l_chosen (not (JR/fget this :inverted)))
                    (do
                    (JR/invoke @l_matches :jm_restrict_1 (JR/fget this :selection))
                    (GDInstruction/jm_pick_2 this l_picked (JR/invoke (JR/fget this :selection) :jm_get_1 0))))
                (JR/jreturn (not= (JR/fget this :inverted) @l_chosen))))
            (if (JR/sequals (JR/fget this :type) "EstTourne")
                (do
                (vreset! l_targets (JR/jvm-new java.util.ArrayList))
                (JR/invoke this :jm_collect_2 (GDInstruction/jm_p_1 this 1) @l_targets)
                (JR/jreturn (JR/invoke @l_matches :jm_facing_4 (JR/fget this :selection) @l_targets (GDInstruction/jm_n_1 this 2) (JR/fget this :inverted)))))
            (vreset! l_found false)
            (do (JR/fset this :selected 0)
                (JR/jfor false false (< (JR/fget this :selected) (JR/invoke (JR/fget this :selection) :jm_size_0)) (do (JR/finc this :selected 1 :any false))
                (vreset! l_layer (JR/invoke (JR/fget this :selection) :jm_get_1 (JR/fget this :selected)))
                (JR/invoke @l_matches :jm_consider_1 @l_layer)
                (if (and (not (JR/invoke @l_layer :jm_isDestroyed_0)) (not= (JR/fget this :inverted) (GDInstruction/jm_test_1 this @l_layer)))
                    (do
                    (JR/invoke @l_matches :jm_include_1 @l_layer)
                    (if (not @l_found)
                        (do
                        (if (JR/sequals "CollisionPoint" (JR/fget this :type))
                            (do
                            (GDInstruction/jm_pick_2 this l_picked @l_layer)))
                        (GDInstruction/jm_pick_2 this (JR/fget this :createSource) @l_layer)))
                    (vreset! l_found true)))))
            (JR/jreturn @l_found)))
        (if (JR/sequals (JR/fget this :type) "PickNearest")
            (do
            (JR/invoke (JR/fget (JR/fget this :state) :nearestByNode) :jm_remove_1 (JR/fget this :nearestNode))
            (if (JR/invoke (JR/fget this :selection) :jm_isEmpty_0)
                (do
                (JR/jreturn false)))
            (vreset! l_x (GDInstruction/jm_n_1 this 1))
            (vreset! l_y (GDInstruction/jm_n_1 this 2))
            (vreset! l_nearest (JR/invoke (JR/fget this :selection) :jm_get_1 0))
            (vreset! l_best (java.lang.Math/hypot (double (- (double (JR/c2i (JR/invoke (JR/fget @l_nearest :gdObject) :jm_CenterX_0))) @l_x)) (double (- (double (JR/c2i (JR/invoke (JR/fget @l_nearest :gdObject) :jm_CenterY_0))) @l_y))))
            (let [jfe_N249927 (JR/invoke (JR/fget this :selection) :jm_iterator_0)]
                (JR/jwhile false false (JR/invoke jfe_N249927 :jm_hasNext_0) (vreset! l_candidate (JR/invoke jfe_N249927 :jm_next_0))
                (vreset! l_distance (java.lang.Math/hypot (double (- (double (JR/c2i (JR/invoke (JR/fget @l_candidate :gdObject) :jm_CenterX_0))) @l_x)) (double (- (double (JR/c2i (JR/invoke (JR/fget @l_candidate :gdObject) :jm_CenterY_0))) @l_y))))
                (if (if (JR/fget this :inverted) (> @l_distance @l_best) (< @l_distance @l_best))
                    (do
                    (vreset! l_nearest @l_candidate)
                    (vreset! l_best @l_distance)))))
            (GDInstruction/jm_pick_2 this l_picked @l_nearest)
            (if (>= (JR/fget this :nearestNode) 0)
                (do
                (JR/invoke (JR/fget (JR/fget this :state) :nearestByNode) :jm_put_2 (JR/fget this :nearestNode) @l_nearest)))
            (JR/jreturn true)))
        (if (and (>= (JR/fget this :nearestNode) 0) (JR/invoke (JR/fget this :selection) :jm_contains_1 (JR/invoke (JR/fget (JR/fget this :state) :nearestByNode) :jm_get_1 (JR/fget this :nearestNode))))
            (do
            (JR/invoke (JR/fget this :selection) :jm_clear_0)
            (JR/invoke (JR/fget this :selection) :jm_add_1 (JR/invoke (JR/fget (JR/fget this :state) :nearestByNode) :jm_get_1 (JR/fget this :nearestNode)))))
        (if (JR/sequals (JR/fget this :type) "PickedInstancesCount")
            (do
            (JR/jreturn (not= (JR/fget this :inverted) (GDInstruction/jm_matches_2 this (JR/invoke this :jm_pickedCount_2 l_name (JR/fget this :selection)) 1)))))
        (vreset! l_action (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (and (JR/invoke (JR/fget this :type) :jm_startsWith_1 "LevelSelector::LevelSelector::") (not (JR/invoke (JR/fget this :type) :jm_endsWith_1 "::IsAnyLevelChosen"))) (not (JR/eq (JR/fget this :orbitDefaults) (GDInstruction/jstatic_NO_ORBIT)))) (JR/sequals (JR/fget this :type) "ObjectStack::ObjectStack::AddOnTop")) (JR/sequals (JR/fget this :type) "ObjectStack::ObjectStack::Remove")) (JR/sequals (JR/fget this :type) "ObjectStack::ObjectStack::Clear")) (JR/invoke (JR/fget this :type) :jm_startsWith_1 "Recolorizer::")) (JR/sequals (JR/fget this :type) "PlayingCard::PlayingCard::SetCardId")) (JR/sequals (JR/fget this :type) "GamepadTester::GamepadTester::SetPlayerId")) (JR/sequals (JR/fget this :type) "CancellableDraggable::CancellableDraggable::CancelLastDragging")) (JR/sequals (JR/fget this :type) "CancellableDraggable::CancellableDraggable::CancelLastDraggingS")) (JR/sequals (JR/fget this :type) "Sticker::Sticker::Unstick")) (JR/sequals (JR/fget this :type) "ObjectStack::ObjectStack::MoveInto")) (JR/sequals (JR/fget this :type) "ObjectStack::ObjectStack::Shuffle")) (JR/sequals (JR/fget this :type) "ThreeDFlip::ThreeDFlip::Flip")) (JR/sequals (JR/fget this :type) "Territory::Territory::Initialize")) (JR/sequals (JR/fget this :type) "PathPainter::PathPainter::Abort")) (JR/sequals (JR/fget this :type) "PathPainter::PathPainter::Reset")) (JR/sequals (JR/fget this :type) "PathPainter::PathPainter::DrawPathOnField")) (JR/sequals (JR/fget this :type) "SpriteToggleSwitch::SpriteToggleSwitch::ToggleChecked")) (and (JR/invoke (JR/fget this :type) :jm_startsWith_1 "Turret::Turret::") (not (JR/sequals (JR/fget this :type) "Turret::Turret::IsMoving")))) (JR/sequals (JR/fget this :type) "ThreeDFlip::ThreeDFlip::FlipToSecond")) (and (JR/invoke (JR/fget this :type) :jm_startsWith_1 "Flash::Flash") (not (JR/invoke (JR/fget this :type) :jm_endsWith_1 "::IsFlashing")))) (JR/sequals (JR/fget this :type) "ObjectSpawner::ObjectSpawner::SetSpawnerCapacity")) (JR/invoke (JR/fget this :type) :jm_startsWith_1 "VideoAction::")) (JR/sequals (JR/fget this :type) "ObjectSpawner::ObjectSpawner::SetSpawnPeriod")) (JR/sequals (JR/fget this :type) "ObjectSpawner::ObjectSpawner::SpawnObject")) (and (and (and (JR/invoke (JR/fget this :type) :jm_startsWith_1 "MarchingSquares::MarchingSquaresBehavior::") (not (JR/invoke (JR/fget this :type) :jm_endsWith_1 "::ContainsPoint"))) (not (JR/invoke (JR/fget this :type) :jm_endsWith_1 "::CheckFieldValue"))) (not (JR/invoke (JR/fget this :type) :jm_endsWith_1 "::CheckFillOutside")))) (JR/invoke (JR/fget this :type) :jm_startsWith_1 "PrimitiveDrawing::")) (and (JR/invoke (JR/fget this :type) :jm_startsWith_1 "Physics2::Add") (JR/invoke (JR/fget this :type) :jm_contains_1 "Joint"))) (JR/sequals (JR/fget this :type) "Physics2::SetFixedRotation")) (JR/sequals (JR/fget this :type) "Physics2::SetDynamic")) (JR/sequals (JR/fget this :type) "Physics2::ApplyImpulse")) (JR/sequals (JR/fget this :type) "Physics2::ApplyForceTowardPosition")) (JR/sequals (JR/fget this :type) "Physics2::SetStatic")) (JR/sequals (JR/fget this :type) "Physics2::LinearVelocityX")) (JR/sequals (JR/fget this :type) "Physics2::LinearVelocityY")) (JR/sequals (JR/fget this :type) "Physics2::LinearVelocityAngle")) (JR/sequals (JR/fget this :type) "Physics2::LinearDamping")) (JR/sequals (JR/fget this :type) "Physics2::ApplyForce")) (JR/sequals (JR/fget this :type) "Physics2::ApplyImpulseTowardPosition")) (JR/sequals (JR/fget this :type) "Physics2::ApplyPolarImpulse")) (JR/sequals (JR/fget this :type) "Physics2::ApplyPolarForce")) (JR/sequals (JR/fget this :type) "Physics2::ApplyTorque")) (JR/sequals (JR/fget this :type) "ModVarObjet")) (JR/sequals (JR/fget this :type) "OpacityCapability::OpacityBehavior::SetValue")) (JR/sequals (JR/fget this :type) "Player::PlayerBehavior::PutBomb")) (JR/sequals (JR/fget this :type) "Player::PlayerBehavior::AllowToWalkOnBomb")) (JR/sequals (JR/fget this :type) "Player::PlayerBehavior::SeparateFromBomb")) (JR/sequals (JR/fget this :type) "PauseObjectTimer")) (JR/sequals (JR/fget this :type) "UnPauseObjectTimer")) (JR/sequals (JR/fget this :type) "RemoveObjectTimer")) (JR/sequals (JR/fget this :type) "Delete")) (JR/sequals (JR/fget this :type) "ResetObjectTimer")) (JR/sequals (JR/fget this :type) "SetNumberObjectVariable")) (JR/sequals (JR/fget this :type) "Tween::TweenBehavior::AddObjectPositionTween2")) (JR/sequals (JR/fget this :type) "Tween::TweenBehavior::AddObjectOpacityTween2")) (JR/sequals (JR/fget this :type) "Tween::AddObjectOpacityTween")) (JR/sequals (JR/fget this :type) "Tween::AddObjectScaleTween")) (JR/sequals (JR/fget this :type) "Tween::AddObjectAngleTween")) (JR/sequals (JR/fget this :type) "Tween::AddObjectPositionTween")) (JR/sequals (JR/fget this :type) "Tween::AddObjectPositionXTween")) (JR/sequals (JR/fget this :type) "Tween::AddObjectPositionYTween")) (JR/sequals (JR/fget this :type) "Tween::TweenBehavior::AddObjectPositionXTween2")) (JR/sequals (JR/fget this :type) "Tween::TweenBehavior::AddObjectPositionYTween2")) (JR/sequals (JR/fget this :type) "Tween::TweenBehavior::AddObjectScaleTween2")) (JR/sequals (JR/fget this :type) "SetCenter")) (JR/sequals (JR/fget this :type) "SetCenterX")) (JR/sequals (JR/fget this :type) "SetCenterY")) (JR/sequals (JR/fget this :type) "FlippableCapability::FlippableBehavior::FlipY")) (JR/sequals (JR/fget this :type) "FlippableCapability::FlippableBehavior::FlipX")) (JR/sequals (JR/fget this :type) "SpriteMultitouchJoystick::SpriteMultitouchJoystick::TeleportAndPress")) (JR/sequals (JR/fget this :type) "SpriteMultitouchJoystick::SpriteMultitouchJoystick::ActivateControl")) (JR/sequals (JR/fget this :type) "ActivateBehavior")) (JR/invoke (JR/fget this :type) :jm_startsWith_1 "TopDownMovementBehavior::Simulate")) (JR/sequals (JR/fget this :type) "AdvancedJump::HorizontalDash::SimulateDashKey")) (JR/sequals (JR/fget this :type) "AdvancedJump::DiveDash::SimulateDiveKey")) (JR/invoke (JR/fget this :type) :jm_startsWith_1 "HedgehogPlatformer::HedgehogCharacter::Simulate")) (JR/sequals (JR/fget this :type) "HedgehogPlatformer::HedgehogCharacterRolling::SimulateSpindashOrJumpKey")) (JR/sequals (JR/fget this :type) "PlatformBehavior::SimulateLeftKey")) (JR/sequals (JR/fget this :type) "PlatformBehavior::SimulateRightKey")) (JR/sequals (JR/fget this :type) "PlatformBehavior::SimulateJumpKey")) (JR/sequals (JR/fget this :type) "PlatformBehavior::SimulateUpKey")) (JR/sequals (JR/fget this :type) "PlatformBehavior::SimulateDownKey")) (JR/sequals (JR/fget this :type) "PlatformBehavior::SimulateLadderKey")) (JR/sequals (JR/fget this :type) "TextContainerCapability::TextContainerBehavior::SetValue")) (JR/sequals (JR/fget this :type) "TextInput::TextInputObject::SetText")) (JR/sequals (JR/fget this :type) "TextInput::TextInputObject::Focus")) (JR/sequals (JR/fget this :type) "TextObject::String")) (JR/sequals (JR/fget this :type) "EnableEffect")) (JR/sequals (JR/fget this :type) "SetEffectStringParameter")) (JR/sequals (JR/fget this :type) "SetEffectDoubleParameter")) (JR/sequals (JR/fget this :type) "SnapToGrid::SnapObjectToVirtualGrid")) (JR/sequals (JR/fget this :type) "SetStringObjectVariable")) (JR/sequals (JR/fget this :type) "SetBooleanObjectVariable")) (JR/sequals (JR/fget this :type) "SetObjectVariableAsBoolean")) (JR/sequals (JR/fget this :type) "Sticker::Sticker::Stick")) (JR/sequals (JR/fget this :type) "ToggleObjectVariableAsBoolean")) (JR/sequals (JR/fget this :type) "PushStringToObjectVariable")) (JR/sequals (JR/fget this :type) "PushNumberToObjectVariable")) (JR/sequals (JR/fget this :type) "ObjectVariableRemoveAt")) (JR/sequals (JR/fget this :type) "PlatformBehavior::SetCanJump")) (JR/sequals (JR/fget this :type) "PlatformBehavior::JumpSpeed")) (JR/sequals (JR/fget this :type) "PlatformBehavior::SimulateControl")) (JR/sequals (JR/fget this :type) "PlatformBehavior::JumpSustainTime")) (JR/sequals (JR/fget this :type) "PlatformBehavior::Gravity")) (JR/sequals (JR/fget this :type) "PlatformBehavior::MaxFallingSpeed")) (JR/sequals (JR/fget this :type) "PlatformerTrajectory::PlatformerEvaluator::SetJumpHeight")) (JR/sequals (JR/fget this :type) "PlatformerTrajectory::PlatformerEvaluator::DrawJump")) (JR/sequals (JR/fget this :type) "SetX")) (JR/sequals (JR/fget this :type) "SetY")) (JR/sequals (JR/fget this :type) "Show")) (JR/sequals (JR/fget this :type) "Hide")) (JR/sequals (JR/fget this :type) "BehaviorRemapper::RemapForPlatformer::SetCustom")) (JR/sequals (JR/fget this :type) "PauseAnimation")) (JR/sequals (JR/fget this :type) "PlayAnimation")) (JR/sequals (JR/fget this :type) "AnimatableCapability::AnimatableBehavior::PauseAnimation")) (JR/sequals (JR/fget this :type) "AnimatableCapability::AnimatableBehavior::PlayAnimation")) (JR/sequals (JR/fget this :type) "BBText::SetWrappingWidth")) (JR/sequals (JR/fget this :type) "BBText::SetColor")) (JR/sequals (JR/fget this :type) "TextObject::Text::SetFontSize")) (JR/sequals (JR/fget this :type) "TextObject::Scale")) (JR/sequals (JR/fget this :type) "TextObject::WrappingWidth")) (JR/sequals (JR/fget this :type) "ResourceBar::ResourceBar::SetValue")) (JR/sequals (JR/fget this :type) "PanelSpriteContinuousBar::PanelSpriteContinuousBar::SetValue")) (JR/sequals (JR/fget this :type) "PanelSpriteContinuousBar::PanelSpriteContinuousBar::SetMaxValue")) (JR/sequals (JR/fget this :type) "Tween::StopTween")) (JR/sequals (JR/fget this :type) "Tween::TweenBehavior::AddObjectVariableTween3")) (JR/sequals (JR/fget this :type) "Tween::TweenBehavior::AddObjectOpacityTween3")) (and (JR/invoke (JR/fget this :type) :jm_startsWith_1 "AbilityBar::AbilityBar::") (not (JR/invoke (JR/fget this :type) :jm_endsWith_1 "::WasTriggered")))) (JR/sequals (JR/fget this :type) "ScoreCounter::ScoreCounter::SetScore")) (JR/sequals (JR/fget this :type) "PanelSpriteButton::PanelSpriteButton::SetLabelText")) (JR/sequals (JR/fget this :type) "PanelSpriteButton::PanelSpriteButton::SetOpacity")) (JR/sequals (JR/fget this :type) "PanelSpriteButton::PanelSpriteButton::Activate")) (JR/sequals (JR/fget this :type) "TopDownMovementBehavior::MaxSpeed")) (JR/sequals (JR/fget this :type) "TopDownMovementBehavior::Deceleration")) (JR/invoke (JR/fget this :type) :jm_startsWith_1 "TileMap::Set")) (JR/sequals (JR/fget this :type) "TopDownMovementBehavior::IgnoreDefaultControls")) (JR/sequals (JR/fget this :type) "ChangeLayer")) (JR/sequals (JR/fget this :type) "ChangeScaleWidth")) (JR/sequals (JR/fget this :type) "ChangeScaleHeight")) (JR/sequals (JR/fget this :type) "SetXY")) (JR/sequals (JR/fget this :type) "MettreXY")) (JR/sequals (JR/fget this :type) "MettreX")) (JR/sequals (JR/fget this :type) "MettreY")) (JR/sequals (JR/fget this :type) "Health::Health::Hit")) (JR/sequals (JR/fget this :type) "Health::Health::SetHealth")) (JR/sequals (JR/fget this :type) "MagneticEffect::MagneticEffect::Attraction")) (JR/sequals (JR/fget this :type) "MagneticEffect::MagneticEffect::StopAttraction")) (and (JR/invoke (JR/fget this :type) :jm_startsWith_1 "RectangleMovement::RectangleMovement::") (not (JR/invoke (JR/fget this :type) :jm_contains_1 "::Is")))) (JR/sequals (JR/fget this :type) "CurvedMovement::SpeedPathMovement::SetPath")) (JR/sequals (JR/fget this :type) "CurvedMovement::SpeedPathMovement::SetPositionOnPath")) (JR/sequals (JR/fget this :type) "CurvedMovement::SpeedPathMovement::AccelarateAt")) (JR/sequals (JR/fget this :type) "AddForceVers")) (JR/sequals (JR/fget this :type) "AddForceTowardObject")) (JR/sequals (JR/fget this :type) "PutAroundPosition")) (JR/sequals (JR/fget this :type) "PutAroundObject")) (JR/sequals (JR/fget this :type) "AddForceAL")) (JR/sequals (JR/fget this :type) "AddForceXY")) (JR/sequals (JR/fget this :type) "ChangeScale")) (JR/sequals (JR/fget this :type) "ChangePlan")) (JR/sequals (JR/fget this :type) "SetZOrder")) (JR/sequals (JR/fget this :type) "AnimatableCapability::AnimatableBehavior::SetSpeedScale")) (JR/sequals (JR/fget this :type) "SpineObject::SpineObject::SetAnimation")) (JR/sequals (JR/fget this :type) "ChangeAnimationSpeedScale")) (JR/sequals (JR/fget this :type) "PlatformBehavior::MaxSpeed")) (JR/sequals (JR/fget this :type) "FlipX")) (JR/sequals (JR/fget this :type) "AnimatableCapability::AnimatableBehavior::SetName")) (JR/invoke (JR/fget this :type) :jm_startsWith_1 "Bounce::Bounce::BounceOff")) (JR/sequals (JR/fget this :type) "SpriteToggleSwitch::SpriteToggleSwitch::SetChecked")) (JR/sequals (JR/fget this :type) "DraggablePhysics::DraggablePhysics::SetMaxForce")) (JR/sequals (JR/fget this :type) "DraggablePhysics::DraggablePhysics::SetMouseButton")) (JR/sequals (JR/fget this :type) "DraggablePhysics::DraggablePhysics::SetFrequency")) (JR/sequals (JR/fget this :type) "DraggablePhysics::DraggablePhysics::SetDamping")) (JR/sequals (JR/fget this :type) "DraggablePhysics::DraggablePhysics::ReleaseDrag")) (JR/sequals (JR/fget this :type) "PanelSpriteSlider::PanelSpriteSlider::SetValue")) (JR/sequals (JR/fget this :type) "PanelSpriteSlider::PanelSpriteSlider::Activate")) (JR/sequals (JR/fget this :type) "ScalableCapability::ScalableBehavior::SetX")) (JR/sequals (JR/fget this :type) "ScalableCapability::ScalableBehavior::SetY")) (JR/sequals (JR/fget this :type) "ResizableCapability::ResizableBehavior::SetWidth")) (JR/sequals (JR/fget this :type) "ResizableCapability::ResizableBehavior::SetHeight")) (JR/sequals (JR/fget this :type) "FaceForward::FaceForward::SetRotationSpeed")) (JR/sequals (JR/fget this :type) "Checkbox::Checkbox::SetChecked")) (JR/sequals (JR/fget this :type) "DraggableSliderControl::DraggableSliderControl::SetValue")) (JR/sequals (JR/fget this :type) "DraggableSliderControl::DraggableSliderControl::SetValueMax")) (JR/sequals (JR/fget this :type) "BitmapText::SetTint")) (JR/sequals (JR/fget this :type) "BitmapText::BitmapTextObject::SetText")) (JR/sequals (JR/fget this :type) "BitmapText::BitmapTextObject::SetOpacity")) (JR/sequals (JR/fget this :type) "ScalableCapability::ScalableBehavior::SetValue")) (JR/sequals (JR/fget this :type) "ChangeColor")) (JR/sequals (JR/fget this :type) "Opacity")) (JR/sequals (JR/fget this :type) "Rotate")) (JR/sequals (JR/fget this :type) "RotateTowardPosition")) (JR/sequals (JR/fget this :type) "TourneVersPos")) (JR/sequals (JR/fget this :type) "TourneVers")) (JR/sequals (JR/fget this :type) "MultitouchJoystick::MultitouchJoystick::ActivateJoystick")) (JR/sequals (JR/fget this :type) "RotateTowardAngle")) (JR/sequals (JR/fget this :type) "TiledUnitsBar::TiledUnitsBar::SetValue")) (JR/sequals (JR/fget this :type) "TiledSpriteObject::Width")) (JR/sequals (JR/fget this :type) "TiledSpriteObject::SetOpacity")) (JR/sequals (JR/fget this :type) "TiledSpriteObject::XOffset")) (JR/sequals (JR/fget this :type) "TiledSpriteObject::YOffset")) (JR/sequals (JR/fget this :type) "SeparateFromObjects")) (JR/sequals (JR/fget this :type) "AddForceTowardPosition")) (JR/sequals (JR/fget this :type) "PathfindingBehavior::MaxSpeed")) (JR/sequals (JR/fget this :type) "PathfindingBehavior::SetDestination")) (JR/sequals (JR/fget this :type) "NavMeshPathfinding::MoveTo")) (JR/sequals (JR/fget this :type) "CharacterMovement::ChooseAnimationDirection")) (JR/sequals (JR/fget this :type) "DrawPathfinding::DrawPathfinding::DrawPathfinding")) (JR/sequals (JR/fget this :type) "SetAngle")) (JR/sequals (JR/fget this :type) "ChangeDirection")) (JR/sequals (JR/fget this :type) "Arreter")) (JR/sequals (JR/fget this :type) "ClearForces")) (JR/sequals (JR/fget this :type) "ChangeSprite")) (JR/sequals (JR/fget this :type) "ChangeAnimation")) (JR/sequals (JR/fget this :type) "SetAnimationName")) (JR/sequals (JR/fget this :type) "AnimatableCapability::AnimatableBehavior::SetIndex")))
        (vreset! l_end (JR/invoke (JR/fget this :selection) :jm_size_0))
        (do (JR/fset this :selected 0)
            (JR/jfor false true (< (JR/fget this :selected) @l_end) (do (JR/finc this :selected 1 :any false))
            (vreset! l_layer (JR/invoke (JR/fget this :selection) :jm_get_1 (JR/fget this :selected)))
            (if @l_action
                (do
                (if (and (not (JR/invoke (JR/fget this :buttonFilter) :jm_isEmpty_0)) (= (JR/fget this :buttonInverted) (GDInstruction/jm_buttonMatches_2 this @l_layer (JR/fget this :buttonFilter))))
                    (do
                    (JR/jcontinue)))
                (if (and (and (GDInstruction/jm_matchesNumbers_1 this (JR/fget @l_layer :gdObject)) (GDInstruction/jm_matchesStrings_1 this (JR/fget @l_layer :gdObject))) (GDInstruction/jm_matchesCaptions_1 this @l_layer))
                    (do
                    (GDInstruction/jm_change_1 this @l_layer))))
                (if (and (JR/fget this :pointerFilter) (not (JR/invoke (JR/fget this :state) :jm_overPointer_3 @l_layer (JR/invoke (JR/fget this :util) :jm_MouseX_0) (JR/invoke (JR/fget this :util) :jm_MouseY_0))))
                (do
                (JR/jcontinue))
                (if (not= (JR/fget this :inverted) (GDInstruction/jm_test_1 this @l_layer))
                (do
                (GDInstruction/jm_pick_2 this l_picked @l_layer)
                (JR/jreturn true)))))))
        @l_action)))
(JR/signature 'GDInstruction :jm_objects_3 "Ljava/lang/String;I[Lorg/allbinary/game/layer/GDGameLayer;" 'jm_objects_3)

    
(defn jm_test_1 [this p_layer]
  (let [ l_layer p_layer l_path (volatile! nil) l_x (volatile! nil) l_y (volatile! nil) l_fields (volatile! nil) l_ (volatile! nil) l_field (volatile! nil) l_anyType (volatile! nil) l_buttonBehavior (volatile! nil) l_owners (volatile! nil) l_ (volatile! nil) l_candidate (volatile! nil) l_interval (volatile! nil) l_at (volatile! nil) l_low (volatile! nil) l_high (volatile! nil) l_stack (volatile! nil) l_position (volatile! nil) l_ (volatile! nil) l_owner (volatile! nil) l_gesture (volatile! nil) l_kind (volatile! nil) l_node (volatile! nil) l_args (volatile! nil) l_others (volatile! nil) l_p (volatile! nil) l_result (volatile! nil) l_stick (volatile! nil) l_stickX (volatile! nil) l_stickY (volatile! nil) l_vertical (volatile! nil) l_horizontal (volatile! nil) l_pushed (volatile! nil) l_distanceTargets (volatile! nil) l_limit (volatile! nil) l_ (volatile! nil) l_otherLayer (volatile! nil) l_videoControls (volatile! nil) l_ (volatile! nil) l_button (volatile! nil) l_ (volatile! nil) l_control (volatile! nil) l_booleanPath (volatile! nil) l_objectNumber (volatile! nil) l_value (volatile! nil) l_effect (volatile! nil) l_colliders (volatile! nil) l_vx (volatile! nil) l_vy (volatile! nil) l_angle (volatile! nil)](JR/method
        (if (JR/sequals "GamepadTester::GamepadTester::PlayerId" (JR/fget this :type))
            (do
            (JR/jreturn (and (> (JR/alen (JR/fget l_layer :gamepadTester)) 0) (GDInstruction/jm_matches_2 this (JR/fget (JR/aget* (JR/fget l_layer :gamepadTester) 0) :player) 1)))))
        (if (JR/sequals "ResizableCapability::ResizableBehavior::Width" (JR/fget this :type))
            (do
            (JR/jreturn (GDInstruction/jm_matches_2 this (if (JR/eq (JR/fget l_layer :strokeSurface) (JR/sget 'GDStrokeSurface "EMPTY")) (JR/fget (JR/fget l_layer :gdObject) :width) (JR/invoke (JR/fget l_layer :strokeSurface) :jm_width_0)) 2))))
        (if (JR/sequals "ResizableCapability::ResizableBehavior::Height" (JR/fget this :type))
            (do
            (JR/jreturn (GDInstruction/jm_matches_2 this (if (JR/eq (JR/fget l_layer :strokeSurface) (JR/sget 'GDStrokeSurface "EMPTY")) (JR/fget (JR/fget l_layer :gdObject) :height) (JR/invoke (JR/fget l_layer :strokeSurface) :jm_height_0)) 2))))
        (if (JR/invoke (JR/fget this :type) :jm_startsWith_1 "PathPainter::PathPainter::")
            (do
            (if (not (JR/invoke (JR/fget (JR/fget this :state) :fieldPaths) :jm_containsKey_1 l_layer))
                (do
                (JR/jreturn false)))
            (vreset! l_path (JR/invoke (JR/fget (JR/fget this :state) :fieldPaths) :jm_get_1 l_layer))
            (vreset! l_x (JR/invoke this :jm_number_1 "CursorX()"))
            (vreset! l_y (JR/invoke this :jm_number_1 "CursorY()"))
            (if (JR/invoke @l_path :jm_step_4 (JR/invoke (JR/fget this :state) :jm_frameIndex_0) (JR/invoke (JR/fget this :state) :jm_pointerDown_1 "Left") @l_x @l_y)
                (do
                (JR/invoke @l_path :jm_display_3 l_layer @l_x @l_y)))
            (if (JR/invoke (JR/fget this :type) :jm_endsWith_1 "::HasIntersectionWithBall")
                (do
                (vreset! l_fields (JR/jvm-new java.util.ArrayList))
                (JR/invoke this :jm_collect_2 (GDInstruction/jm_p_1 this 2) @l_fields)
                (let [jfe_N259436 (JR/invoke @l_fields :jm_iterator_0)]
                    (JR/jwhile false false (JR/invoke jfe_N259436 :jm_hasNext_0) (vreset! l_field (JR/invoke jfe_N259436 :jm_next_0))
                    (if (and (not (JR/invoke @l_field :jm_isDestroyed_0)) (JR/invoke @l_path :jm_intersects_3 (JR/fget @l_field :field) @l_x @l_y))
                        (do
                        (JR/jreturn true)))))
                (JR/jreturn false)))
            (JR/jreturn (JR/invoke @l_path :jm_condition_1 (JR/fget this :type)))))
        (vreset! l_anyType (JR/fget l_layer :gdObject))
        (if (JR/invoke (JR/fget this :type) :jm_startsWith_1 "PlayingCard::PlayingCard::Check")
            (do
            (JR/jreturn (JR/invoke this :jm_checkCard_4 l_layer (JR/fget this :type) (GDInstruction/jm_p_1 this 1) (GDInstruction/jm_p_1 this 2)))))
        (if (JR/sequals "ObjectStack::ObjectStack::CheckHeight" (JR/fget this :type))
            (do
            (JR/jreturn (== (double (JR/c2i (JR/invoke (JR/invoke (JR/fget this :state) :jm_stack_1 l_layer) :jm_size_0))) (GDInstruction/jm_n_1 this 2)))))
        (if (JR/sequals "MarchingSquares::MarchingSquaresBehavior::ContainsPoint" (JR/fget this :type))
            (do
            (JR/jreturn (JR/invoke (JR/fget l_layer :field) :jm_contains_2 (GDInstruction/jm_n_1 this 2) (GDInstruction/jm_n_1 this 3)))))
        (if (JR/sequals "MarchingSquares::MarchingSquaresBehavior::CheckFieldValue" (JR/fget this :type))
            (do
            (JR/jreturn (> (JR/invoke (JR/fget l_layer :field) :jm_valueAt_2 (GDInstruction/jm_n_1 this 2) (GDInstruction/jm_n_1 this 3)) (GDInstruction/jm_n_1 this 4)))))
        (if (JR/sequals "MarchingSquares::MarchingSquaresBehavior::CheckFillOutside" (JR/fget this :type))
            (do
            (JR/jreturn (= (JR/invoke (JR/fget l_layer :field) :jm_fillOutside_0) (GDInstruction/jm_copySetting_1 this 2)))))
        (if (JR/sequals "ToggleSwitch::ToggleSwitch::IsChecked" (JR/fget this :type))
            (do
            (JR/jreturn (JR/invoke (JR/invoke l_layer :jm_control_0) :jm_checked_0))))
        (if (JR/sequals "SpriteToggleSwitch::SpriteToggleSwitch::HasJustBeenToggled" (JR/fget this :type))
            (do
            (JR/jreturn (JR/invoke (JR/fget this :state) :jm_justSwitched_2 l_layer (JR/invoke (JR/fget this :state) :jm_checked_1 l_layer)))))
        (if (JR/sequals "PanelSpriteButton::PanelSpriteButton::IsActivated" (JR/fget this :type))
            (do
            (JR/jreturn (JR/invoke (JR/fget this :state) :jm_enabled_2 l_layer "ButtonFSM"))))
        (if (and (or (JR/invoke (JR/fget this :type) :jm_startsWith_1 "ButtonStates::ButtonFSM::") (JR/invoke (JR/fget this :type) :jm_startsWith_1 "PanelSpriteButton::PanelSpriteButton::")) (or (or (or (or (JR/invoke (JR/fget this :type) :jm_endsWith_1 "::IsIdle") (JR/invoke (JR/fget this :type) :jm_endsWith_1 "::IsClicked")) (JR/invoke (JR/fget this :type) :jm_endsWith_1 "::IsPressed")) (JR/invoke (JR/fget this :type) :jm_endsWith_1 "::IsPressedOutside")) (JR/invoke (JR/fget this :type) :jm_endsWith_1 "::IsHovered")))
            (do
            (vreset! l_buttonBehavior (if (JR/invoke (JR/fget this :type) :jm_startsWith_1 "PanelSpriteButton::") "ButtonFSM" (GDInstruction/jm_p_1 this 1)))
            (JR/jreturn (and (JR/invoke (JR/fget this :state) :jm_enabled_2 l_layer @l_buttonBehavior) (GDInstruction/jm_buttonMatches_2 this l_layer (JR/fget this :type))))))
        (if (JR/sequals (JR/fget this :type) "ObjectSpawner::ObjectSpawner::ObjectWasJustSpawned")
            (do
            (JR/jreturn (JR/fget (JR/invoke (JR/fget this :state) :jm_spawner_1 l_layer) :spawned))))
        (if (JR/sequals "SpriteToggleSwitch::SpriteToggleSwitch::IsChecked" (JR/fget this :type))
            (do
            (JR/jreturn (JR/invoke (JR/fget this :state) :jm_checked_1 l_layer))))
        (if (JR/sequals "SpriteToggleSwitch::SpriteToggleSwitch::HasJustBeenChecked" (JR/fget this :type))
            (do
            (JR/jreturn (JR/invoke (JR/fget this :state) :jm_justSwitched_2 l_layer true))))
        (if (JR/sequals "SpriteToggleSwitch::SpriteToggleSwitch::HasJustBeenUnchecked" (JR/fget this :type))
            (do
            (JR/jreturn (JR/invoke (JR/fget this :state) :jm_justSwitched_2 l_layer false))))
        (if (JR/sequals "SpriteToggleSwitch::SpriteToggleSwitch::IsHovered" (JR/fget this :type))
            (do
            (JR/jreturn (and (JR/invoke l_layer :jm_isVisible_0) (JR/invoke (JR/fget this :state) :jm_hovered_3 l_layer (JR/invoke (JR/fget this :util) :jm_MouseX_0) (JR/invoke (JR/fget this :util) :jm_MouseY_0))))))
        (if (JR/sequals "DraggablePhysics::DraggablePhysics::IsBeingDragged" (JR/fget this :type))
            (do
            (JR/jreturn (JR/invoke (JR/invoke (JR/fget this :state) :jm_physics_0) :jm_dragging_1 l_layer))))
        (if (or (JR/sequals "MultitouchJoystick::MultitouchJoystick::IsPressed" (JR/fget this :type)) (JR/sequals "MultitouchJoystick::MultitouchButton::IsPressed" (JR/fget this :type)))
            (do
            (JR/jreturn (JR/invoke (JR/fget this :state) :jm_pressing_1 l_layer))))
        (if (JR/sequals "MultitouchJoystick::MultitouchButton::IsReleased" (JR/fget this :type))
            (do
            (JR/jreturn (JR/invoke (JR/fget this :state) :jm_clicked_1 l_layer))))
        (if (JR/sequals "ObjectStack::ObjectStack::Height" (JR/fget this :type))
            (do
            (JR/jreturn (GDInstruction/jm_matches_2 this (JR/invoke (JR/invoke (JR/fget this :state) :jm_stack_1 l_layer) :jm_size_0) 2))))
        (if (JR/sequals "ObjectStack::ObjectStack::IsEmpty" (JR/fget this :type))
            (do
            (JR/jreturn (JR/invoke (JR/invoke (JR/fget this :state) :jm_stack_1 l_layer) :jm_isEmpty_0))))
        (if (or (or (or (JR/sequals "ObjectStack::Contains" (JR/fget this :type)) (JR/sequals "ObjectStack::ContainsAt" (JR/fget this :type))) (JR/sequals "ObjectStack::HasOnTop" (JR/fget this :type))) (JR/sequals "ObjectStack::ContainsBetween" (JR/fget this :type)))
            (do
            (vreset! l_owners (JR/jvm-new java.util.ArrayList))
            (JR/invoke this :jm_collect_2 (GDInstruction/jm_p_1 this 1) @l_owners)
            (let [jfe_N261936 (JR/invoke (JR/fget this :context) :jm_iterator_0)]
                (JR/jwhile true false (JR/invoke jfe_N261936 :jm_hasNext_0) (vreset! l_candidate (JR/invoke jfe_N261936 :jm_next_0))
                (if (and (some? @l_candidate) (JR/invoke @l_owners :jm_contains_1 @l_candidate))
                    (do
                    (JR/invoke @l_owners :jm_clear_0)
                    (JR/invoke @l_owners :jm_add_1 @l_candidate)
                    (JR/jbreak)))))
            (vreset! l_interval (JR/sequals (JR/fget this :type) "ObjectStack::ContainsBetween"))
            (vreset! l_at (JR/sequals (JR/fget this :type) "ObjectStack::ContainsAt"))
            (vreset! l_low (if (or @l_interval @l_at) (JR/d2i (GDInstruction/jm_n_1 this 4)) 0))
            (vreset! l_high (if @l_interval (JR/d2i (GDInstruction/jm_n_1 this 5)) (if @l_at @l_low java.lang.Integer/MAX_VALUE)))
            (let [jfe_N262406 (JR/invoke @l_owners :jm_iterator_0)]
                (JR/jwhile false true (JR/invoke jfe_N262406 :jm_hasNext_0) (vreset! l_owner (JR/invoke jfe_N262406 :jm_next_0))
                (vreset! l_stack (JR/invoke (JR/fget this :state) :jm_stack_1 @l_owner))
                (vreset! l_position (JR/invoke @l_stack :jm_indexOf_1 l_layer))
                (if (< @l_position 0)
                    (do
                    (JR/jcontinue)))
                (if (JR/sequals (JR/fget this :type) "ObjectStack::HasOnTop")
                    (do
                    (if (== @l_position (unchecked-int (unchecked-subtract (JR/invoke @l_stack :jm_size_0) 1)))
                        (do
                        (JR/jreturn true))))
                    (if (and (>= @l_position @l_low) (<= @l_position @l_high))
                    (do
                    (JR/jreturn true))))))
            (JR/jreturn false)))
        (if (JR/sequals "ThreeDFlip::ThreeDFlip::IsFlipped" (JR/fget this :type))
            (do
            (JR/jreturn (JR/invoke (JR/fget this :state) :jm_flipped_1 l_layer))))
        (if (JR/sequals "AdvancedJump::AdvancedJump::CanCoyoteJump" (JR/fget this :type))
            (do
            (JR/jreturn (JR/invoke (JR/fget (JR/fget this :state) :platforms) :jm_canCoyoteJump_1 l_layer))))
        (if (JR/sequals "AbilityBar::AbilityBar::WasTriggered" (JR/fget this :type))
            (do
            (JR/jreturn (JR/invoke (JR/fget l_layer :abilities) :jm_triggered_1 (GDInstruction/jm_s_1 this 1)))))
        (if (JR/sequals "ScoreCounter::ScoreCounter::Score" (JR/fget this :type))
            (do
            (JR/jreturn (GDInstruction/jm_matches_2 this (JR/invoke l_layer :jm_score_0) 1))))
        (if (JR/sequals (JR/fget this :type) "Swipe::Swipe::IsDone")
            (do
            (vreset! l_gesture (JR/fget (JR/fget this :state) :objectSwipe))
            (JR/fset @l_gesture :enabled true)
            (JR/jreturn (and (and (== (JR/fget @l_gesture :endFrame) (JR/invoke (JR/fget this :state) :jm_frameIndex_0)) (<= (double (JR/c2i (unchecked-subtract (JR/fget @l_gesture :end) (JR/fget @l_gesture :start)))) (* (JR/fget this :swipeSeconds) 1000.0))) (>= (JR/invoke @l_gesture :jm_measure_1 "Length") (JR/fget this :swipeDistance))))))
        (if (and (JR/sequals "DraggableSliderControl::DraggableSliderControl::IsBeingDragged" (JR/fget this :type)) (JR/invoke (JR/fget this :state) :jm_hasViewControl_1 l_layer))
            (do
            (JR/jreturn (JR/invoke (JR/fget this :state) :jm_draggingControl_1 l_layer))))
        (if (JR/invoke (JR/fget this :type) :jm_startsWith_1 "RectangleMovement::RectangleMovement::Is")
            (do
            (JR/jreturn (JR/invoke (JR/fget l_layer :rectanglePath) :jm_matches_1 (JR/invoke (JR/fget this :type) :jm_substring_1 (unchecked-int (unchecked-add (JR/invoke (JR/fget this :type) :jm_lastIndexOf_1 \:) 1)))))))
        (if (and (JR/invoke (JR/fget this :type) :jm_startsWith_1 "Flash::Flash") (JR/invoke (JR/fget this :type) :jm_endsWith_1 "::IsFlashing"))
            (do
            (vreset! l_kind (JR/invoke (JR/fget this :type) :jm_substring_2 7 (JR/invoke (JR/fget this :type) :jm_lastIndexOf_1 "::")))
            (JR/jreturn (JR/invoke (JR/invoke (JR/fget this :state) :jm_flash_4 l_layer (GDInstruction/jm_p_1 this 1) @l_kind 0.1) :jm_running_0))))
        (if (JR/sequals (JR/fget this :type) "CurvedMovement::SpeedPathMovement::Speed")
            (do
            (JR/jreturn (GDInstruction/jm_matches_2 this (JR/invoke (JR/fget (JR/fget this :state) :curves) :jm_speed_1 l_layer) 2))))
        (if (JR/sequals (JR/fget this :type) "Player::PlayerBehavior::CanPutBomb")
            (do
            (JR/jreturn (GDInstruction/jm_canPutBomb_1 this l_layer))))
        (if (JR/invoke (JR/fget this :behaviorExpressions) :jm_containsKey_1 (JR/fget this :type))
            (do
            (vreset! l_node (JR/invoke (JR/fget this :behaviorExpressions) :jm_get_1 (JR/fget this :type)))
            (vreset! l_args (JR/anew "Object" 1 (unchecked-int (unchecked-add (JR/alen (JR/fget this :parameters)) 1))))
            (JR/aset* @l_args 1 l_layer)
            (JR/aset* @l_args 2 (GDInstruction/jm_p_1 this 1))
            (vreset! l_others (JR/jvm-new java.util.ArrayList))
            (do (vreset! l_p 2)
                (JR/jfor false false (< @l_p (JR/alen (JR/fget this :parameters))) (do (JR/vinc l_p 1 :int false))
                (JR/invoke this :jm_collect_2 (GDInstruction/jm_p_1 this @l_p) @l_others)
                (JR/aset* @l_args (unchecked-int (unchecked-add @l_p 1)) (if (JR/invoke @l_others :jm_isEmpty_0) (GDInstruction/jm_s_1 this @l_p) (JR/invoke @l_others :jm_get_1 0)))))
            (JR/invoke @l_node :jm_processExtensionParams_4 @l_args (JR/anew "INT" 1 (JR/alen @l_args)) (JR/anew "LONG" 1 (JR/alen @l_args)) (JR/anew "FLOAT" 1 (JR/alen @l_args)))
            (vreset! l_result (JR/invoke @l_node :jm_getReturnValue_0))
            (if (and (string? @l_result) (>= (JR/alen (JR/fget this :parameters)) 4))
                (do
                (JR/jreturn (JR/scall 'GDInstructionOperands :jm_compare_3 (JR/invoke @l_result :jm_compareTo_1 (GDInstruction/jm_s_1 this 3)) (GDInstruction/jm_p_1 this 2) 0))))
            (if (and (and (JR/instance-of @l_result java.lang.Number) (>= (JR/alen (JR/fget this :parameters)) 4)) (or (or (or (JR/sequals "=" (GDInstruction/jm_p_1 this 2)) (JR/sequals "!=" (GDInstruction/jm_p_1 this 2))) (JR/invoke (GDInstruction/jm_p_1 this 2) :jm_startsWith_1 "<")) (JR/invoke (GDInstruction/jm_p_1 this 2) :jm_startsWith_1 ">")))
                (do
                (JR/jreturn (GDInstruction/jm_matches_2 this (JR/invoke @l_result :jm_doubleValue_0) 2))))
            (JR/jreturn (JR/invoke true :jm_equals_1 @l_result))))
        (let [jswitch (JR/fget this :type) jstart (cond (or (JR/case-eq jswitch "Tween::Exists")) 0 (or (JR/case-eq jswitch "Tween::HasFinished")) 1 (or (JR/case-eq jswitch "Tween::IsPlaying")) 2 (or (JR/case-eq jswitch "CompareObjectTimer")) 3 (or (JR/case-eq jswitch "AnimatableCapability::AnimatableBehavior::Index")) 4 (or (JR/case-eq jswitch "OpacityCapability::OpacityBehavior::Value")) 5 (or (JR/case-eq jswitch "SpriteMultitouchJoystick::SpriteMultitouchJoystick::IsDirectionPushed4Way")) 6 (or (JR/case-eq jswitch "SpriteMultitouchJoystick::SpriteMultitouchJoystick::IsDirectionPushed8Way")) 7 (or (JR/case-eq jswitch "TopDownMovementBehavior::TopDownMovementBehavior::IsMovementAngleAround")) 8 (or (JR/case-eq jswitch "TopDownMovementBehavior::IsMoving")) 9 (or (JR/case-eq jswitch "Distance")) 10 (or (JR/case-eq jswitch "ZOrder")) 11 (or (JR/case-eq jswitch "Plan")) 12 (or (JR/case-eq jswitch "TileMap::TilemapJsonFile")) 13 (or (JR/case-eq jswitch "TileMap::DisplayMode")) 14 (or (JR/case-eq jswitch "TileMap::LayerIndex")) 15 (or (JR/case-eq jswitch "Sprite")) 16 (or (JR/case-eq jswitch "PathfindingBehavior::PathfindingBehavior::MovementAngleIsAround")) 17 (or (JR/case-eq jswitch "PathfindingBehavior::Speed")) 18 (or (JR/case-eq jswitch "BehaviorActivated")) 19 (or (JR/case-eq jswitch "CharacterMovement::IsMoving")) 20 (or (JR/case-eq jswitch "NavMeshPathfinding::DestinationReached")) 21 (or (JR/case-eq jswitch "NavMeshPathfinding::PathFound")) 22 (or (JR/case-eq jswitch "Physics2::IsSleeping")) 23 (or (JR/case-eq jswitch "Physics2::JointFirstObject")) 24 (or (JR/case-eq jswitch "PathfindingBehavior::PathFound")) 25 (or (JR/case-eq jswitch "ScalableCapability::ScalableBehavior::X")) 26 (or (JR/case-eq jswitch "ScalableCapability::ScalableBehavior::Y")) 27 (or (JR/case-eq jswitch "ResizableCapability::ResizableBehavior::Width")) 28 (or (JR/case-eq jswitch "ResizableCapability::ResizableBehavior::Height")) 29 (or (JR/case-eq jswitch "ScaleWidth")) 30 (or (JR/case-eq jswitch "BBText::IsWrappingWidth")) 31 (or (JR/case-eq jswitch "Video::ToggleRequested")) 32 (or (JR/case-eq jswitch "Video::WasPlaying")) 33 (or (JR/case-eq jswitch "Video::WasPaused")) 34 (or (JR/case-eq jswitch "Video::Play")) 35 (or (JR/case-eq jswitch "Video::Pause")) 36 (or (JR/case-eq jswitch "Video::Mute")) 37 (or (JR/case-eq jswitch "Video::Loop")) 38 (or (JR/case-eq jswitch "Video::Volume")) 39 (or (JR/case-eq jswitch "Video::CurrentTime")) 40 (or (JR/case-eq jswitch "Opacity")) 41 (or (JR/case-eq jswitch "CompareOpacity")) 42 (or (JR/case-eq jswitch "TextObject::Opacity")) 43 (or (JR/case-eq jswitch "PosX")) 44 (or (JR/case-eq jswitch "PosY")) 45 (or (JR/case-eq jswitch "ObjectVariableChildCount")) 46 (or (JR/case-eq jswitch "BooleanObjectVariable")) 47 (or (JR/case-eq jswitch "ObjectVariableAsBoolean")) 48 (or (JR/case-eq jswitch "TextInput::TextInputObject::IsInputSubmitted")) 49 (or (JR/case-eq jswitch "TextInput::TextInputObject::Focused")) 50 (or (JR/case-eq jswitch "CompareObjectText")) 51 (or (JR/case-eq jswitch "TextInput::TextInputObject::Text")) 52 (or (JR/case-eq jswitch "TextContainerCapability::TextContainerBehavior::Value")) 53 (or (JR/case-eq jswitch "VarObjet")) 54 (or (JR/case-eq jswitch "NumberObjectVariable")) 55 (or (JR/case-eq jswitch "StringObjectVariable")) 56 (or (JR/case-eq jswitch "IsEffectEnabled")) 57 (or (JR/case-eq jswitch "Checkbox::Checkbox::IsChecked")) 58 (or (JR/case-eq jswitch "PanelSpriteSlider::PanelSpriteSlider::IsBeingDragged")) 59 (or (JR/case-eq jswitch "LevelSelector::LevelSelector::IsAnyLevelChosen")) 60 (or (JR/case-eq jswitch "TopDownMovementBehavior::XVelocity")) 61 (or (JR/case-eq jswitch "TopDownMovementBehavior::YVelocity")) 62 (or (JR/case-eq jswitch "Visible")) 63 (or (JR/case-eq jswitch "Invisible")) 64 (or (JR/case-eq jswitch "Arret")) 65 (or (JR/case-eq jswitch "Animation")) 66 (or (JR/case-eq jswitch "PlatformBehavior::CanJump")) 67 (or (JR/case-eq jswitch "PlatformBehavior::IsJumping")) 68 (or (JR/case-eq jswitch "Turret::Turret::IsMoving")) 69 (or (JR/case-eq jswitch "PlatformBehavior::IsMoving")) 70 (or (JR/case-eq jswitch "PlatformBehavior::PlatformerObjectBehavior::IsMovingEvenALittle")) 71 (or (JR/case-eq jswitch "PlatformBehavior::IsFalling")) 72 (or (JR/case-eq jswitch "PlatformBehavior::IsOnLadder")) 73 (or (JR/case-eq jswitch "PlatformBehavior::IsOnFloor")) 74 (or (JR/case-eq jswitch "PanelSpriteButton::PanelSpriteButton::IsClicked")) 75 (or (JR/case-eq jswitch "ButtonStates::ButtonFSM::IsClicked")) 76 (or (JR/case-eq jswitch "ObjectTimerPaused")) 77 (or (JR/case-eq jswitch "ObjectTimer")) 78 (or (JR/case-eq jswitch "ButtonStates::ButtonFSM::IsHovered")) 79 (or (JR/case-eq jswitch "PanelSpriteButton::PanelSpriteButton::IsPressed")) 80 (or (JR/case-eq jswitch "ButtonStates::ButtonFSM::IsPressed")) 81 (or (JR/case-eq jswitch "FlippableCapability::FlippableBehavior::FlippedX")) 82 (or (JR/case-eq jswitch "FlippableCapability::FlippableBehavior::FlippedY")) 83 (or (JR/case-eq jswitch "HasNoForces")) 84 (or (JR/case-eq jswitch "DraggableBehavior::Dragged")) 85 (or (JR/case-eq jswitch "CancellableDraggable::CancellableDraggable::DraggingIsCancelled")) 86 (or (JR/case-eq jswitch "DraggableBehavior::Dropped")) 87 (or (JR/case-eq jswitch "Physics2::IsStatic")) 88 (or (JR/case-eq jswitch "Physics2::LinearVelocityLength")) 89 (or (JR/case-eq jswitch "Physics2::CollisionStarted")) 90 (or (JR/case-eq jswitch "Physics2::Collision")) 91 (or (JR/case-eq jswitch "CollisionPoint")) 92 (or (JR/case-eq jswitch "SpineObject::SpineObject::Animation")) 93 (or (JR/case-eq jswitch "AnimatableCapability::AnimatableBehavior::Name")) 94 (or (JR/case-eq jswitch "AnimationName")) 95 (or (JR/case-eq jswitch "SourisSurObjet")) 96 (or (JR/case-eq jswitch "IsCursorOnObject")) 97 (or (JR/case-eq jswitch "AnimatableCapability::AnimatableBehavior::HasAnimationEnded")) 98 (or (JR/case-eq jswitch "AnimationEnded")) 99 (or (JR/case-eq jswitch "AnimationEnded2")) 100 (or (JR/case-eq jswitch "AngleOfDisplacement")) 101 (or (JR/case-eq jswitch "IsTotalForceAngleAround")) 102 :else 103)]
            (JR/catching JR/break-signal (do
            (when (<= jstart 1) (do
                (JR/jreturn (JR/invoke (JR/fget (JR/fget this :state) :tweens) :jm_finished_2 l_layer (GDInstruction/jm_s_1 this 2)))))
            (when (<= jstart 2) (do
                (JR/jreturn (JR/invoke (JR/fget (JR/fget this :state) :tweens) :jm_playing_2 l_layer (GDInstruction/jm_s_1 this 2)))))
            (when (<= jstart 3) (do
                (JR/jreturn (GDInstruction/jm_matches_2 this (JR/invoke (JR/fget this :state) :jm_objectSeconds_2 l_layer (GDInstruction/jm_s_1 this 1)) 2))))
            (when (<= jstart 4) (do
                (JR/jreturn (GDInstruction/jm_matches_2 this (JR/fget @l_anyType :animation) 2))))
            (when (<= jstart 5) (do
                (JR/jreturn (GDInstruction/jm_matches_2 this (JR/fget @l_anyType :opacity) 2))))
            (when (<= jstart 7) (do
                (if (or (not (JR/instance-of @l_anyType 'SoftJoystickInterface)) (not (JR/invoke (JR/fget this :state) :jm_pointerDown_0)))
                    (do
                    (JR/jreturn false)))
                (vreset! l_stick @l_anyType)
                (if (not (JR/invoke (JR/fget this :state) :jm_hasPointer_1 (JR/invoke @l_stick :jm_getId_0)))
                    (do
                    (JR/jreturn false)))
                (vreset! l_stickX (double (JR/c2i (JR/invoke @l_stick :jm_StickForceX_0))))
                (vreset! l_stickY (double (JR/c2i (JR/invoke @l_stick :jm_StickForceY_0))))
                (if (< (max (abs @l_stickX) (abs @l_stickY)) 0.1)
                    (do
                    (JR/jreturn false)))
                (if (JR/invoke (JR/fget this :type) :jm_endsWith_1 "8Way")
                    (do
                    (vreset! l_vertical (if (> (abs @l_stickY) (* 0.4142 (abs @l_stickX))) (if (< @l_stickY 0.0) "Down" "Up") ""))
                    (vreset! l_horizontal (if (> (abs @l_stickX) (* 0.4142 (abs @l_stickY))) (if (< @l_stickX 0.0) "Left" "Right") ""))
                    (JR/jreturn (JR/invoke (str (JR/s @l_vertical) (JR/s @l_horizontal)) :jm_equalsIgnoreCase_1 (GDInstruction/jm_s_1 this 1)))))
                (vreset! l_pushed (if (> (abs @l_stickX) (abs @l_stickY)) (if (< @l_stickX 0.0) "Left" "Right") (if (< @l_stickY 0.0) "Down" "Up")))
                (JR/jreturn (JR/invoke @l_pushed :jm_equalsIgnoreCase_1 (GDInstruction/jm_s_1 this 1)))))
            (when (<= jstart 8) (do
                (JR/jreturn (JR/invoke (JR/fget (JR/fget this :state) :topDown) :jm_movingAround_3 l_layer (GDInstruction/jm_n_1 this 2) (GDInstruction/jm_n_1 this 3)))))
            (when (<= jstart 9) (do
                (JR/jreturn (or (or (JR/invoke (JR/fget (JR/fget this :state) :topDown) :jm_moving_1 l_layer) (not (JR/eq (JR/invoke (JR/invoke (JR/invoke l_layer :jm_getVelocityProperties_0) :jm_getVelocityXBasicDecimalP_0) :jm_getUnscaled_0) 0))) (not (JR/eq (JR/invoke (JR/invoke (JR/invoke l_layer :jm_getVelocityProperties_0) :jm_getVelocityYBasicDecimalP_0) :jm_getUnscaled_0) 0))))))
            (when (<= jstart 10) (do
                (vreset! l_distanceTargets (JR/jvm-new java.util.ArrayList))
                (JR/invoke this :jm_collect_2 (GDInstruction/jm_p_1 this 1) @l_distanceTargets)
                (vreset! l_limit (GDInstruction/jm_n_1 this 2))
                (let [jfe_N267004 (JR/invoke @l_distanceTargets :jm_iterator_0)]
                    (JR/jwhile false false (JR/invoke jfe_N267004 :jm_hasNext_0) (vreset! l_otherLayer (JR/invoke jfe_N267004 :jm_next_0))
                    (if (and (and (not (JR/eq l_layer @l_otherLayer)) (not (JR/invoke @l_otherLayer :jm_isDestroyed_0))) (< (java.lang.Math/hypot (double (unchecked-int (unchecked-subtract (JR/invoke (JR/fget @l_otherLayer :gdObject) :jm_CenterX_0) (JR/invoke @l_anyType :jm_CenterX_0)))) (double (unchecked-int (unchecked-subtract (JR/invoke (JR/fget @l_otherLayer :gdObject) :jm_CenterY_0) (JR/invoke @l_anyType :jm_CenterY_0))))) @l_limit))
                        (do
                        (JR/jreturn true)))))
                (JR/jreturn false)))
            (when (<= jstart 12) (do
                (JR/jreturn (GDInstruction/jm_matches_2 this (unchecked-int (unchecked-subtract (JR/fget @l_anyType :zOrder) (JR/fget @l_anyType :placementDepthBase))) 1))))
            (when (<= jstart 13) (do
                (JR/jreturn (JR/invoke (JR/fget (JR/fget l_layer :tiledScene) :file) :jm_equals_1 (GDInstruction/jm_p_1 this 1)))))
            (when (<= jstart 14) (do
                (JR/jreturn (JR/invoke (JR/fget (JR/fget l_layer :tiledScene) :mode) :jm_equals_1 (GDInstruction/jm_s_1 this 1)))))
            (when (<= jstart 15) (do
                (JR/jreturn (GDInstruction/jm_matches_2 this (JR/fget (JR/fget l_layer :tiledScene) :index) 1))))
            (when (<= jstart 16) (do
                (JR/jreturn (GDInstruction/jm_matches_2 this (JR/invoke (JR/invoke l_layer :jm_getIndexedAnimationInterface_0) :jm_getFrame_0) 1))))
            (when (<= jstart 17) (do
                (JR/jreturn (JR/invoke (JR/fget (JR/fget this :state) :paths) :jm_movingAround_3 l_layer (GDInstruction/jm_n_1 this 2) (GDInstruction/jm_n_1 this 3)))))
            (when (<= jstart 18) (do
                (JR/jreturn (GDInstruction/jm_matches_2 this (JR/invoke (JR/fget (JR/fget this :state) :paths) :jm_speed_1 l_layer) 2))))
            (when (<= jstart 19) (do
                (JR/jreturn (JR/invoke (JR/fget this :state) :jm_enabled_2 l_layer (GDInstruction/jm_p_1 this 1)))))
            (when (<= jstart 20) (do
                (JR/jreturn (or (JR/invoke (JR/fget (JR/fget this :state) :topDown) :jm_moving_1 l_layer) (and (JR/invoke (JR/fget this :state) :jm_enabled_2 l_layer (GDInstruction/jm_p_1 this 2)) (> (JR/invoke (JR/fget (JR/fget this :state) :navigation) :jm_distanceSquared_1 l_layer) 9))))))
            (when (<= jstart 21) (do
                (JR/jreturn (JR/invoke (JR/fget (JR/fget this :state) :navigation) :jm_reached_1 l_layer))))
            (when (<= jstart 22) (do
                (JR/jreturn (JR/invoke (JR/fget (JR/fget this :state) :navigation) :jm_found_1 l_layer))))
            (when (<= jstart 23) (do
                (JR/jreturn (JR/invoke (JR/invoke (JR/fget this :state) :jm_physics_0) :jm_sleeping_1 l_layer))))
            (when (<= jstart 24) (do
                (JR/jreturn (JR/invoke (JR/invoke (JR/fget this :state) :jm_physics_0) :jm_firstJointBody_2 l_layer (JR/d2i (GDInstruction/jm_n_1 this 2))))))
            (when (<= jstart 25) (do
                (JR/jreturn (JR/invoke (JR/fget (JR/fget this :state) :paths) :jm_found_1 l_layer))))
            (when (<= jstart 26) (do
                (JR/jreturn (GDInstruction/jm_matches_2 this (JR/fget @l_anyType :scaleX) 2))))
            (when (<= jstart 27) (do
                (JR/jreturn (GDInstruction/jm_matches_2 this (JR/fget @l_anyType :scaleY) 2))))
            (when (<= jstart 28) (do
                (JR/jreturn (GDInstruction/jm_matches_2 this (JR/fget @l_anyType :width) 2))))
            (when (<= jstart 29) (do
                (JR/jreturn (GDInstruction/jm_matches_2 this (JR/fget @l_anyType :height) 2))))
            (when (<= jstart 30) (do
                (JR/jreturn (GDInstruction/jm_matches_2 this (JR/fget @l_anyType :scaleX) 1))))
            (when (<= jstart 31) (do
                (JR/jreturn (GDInstruction/jm_matches_2 this (JR/fget (JR/invoke l_layer :jm_textStyle_0) :wrap) 1))))
            (when (<= jstart 32) (do
                (do
                    (if (not (JR/invoke (JR/fget this :state) :jm_overPointer_3 l_layer (JR/invoke (JR/fget this :util) :jm_MouseX_0) (JR/invoke (JR/fget this :util) :jm_MouseY_0)))
                        (do
                        (JR/jreturn (JR/invoke (JR/fget @l_anyType :video) :jm_toggleRequested_1 false))))
                    (if (JR/invoke (JR/fget this :state) :jm_held_1 "Space")
                        (do
                        (JR/jreturn (JR/invoke (JR/fget @l_anyType :video) :jm_toggleRequested_1 true))))
                    (if (not (JR/invoke (JR/fget this :state) :jm_pointerReleased_1 "Left"))
                        (do
                        (JR/jreturn (JR/invoke (JR/fget @l_anyType :video) :jm_toggleRequested_1 false))))
                    (vreset! l_videoControls (JR/jvm-new java.util.ArrayList))
                    (JR/invoke this :jm_collect_2 (GDInstruction/jm_p_1 this 1) @l_videoControls)
                    (let [jfe_N269053 (JR/invoke @l_videoControls :jm_iterator_0)]
                        (JR/jwhile false false (JR/invoke jfe_N269053 :jm_hasNext_0) (vreset! l_button (JR/invoke jfe_N269053 :jm_next_0))
                        (if (JR/invoke (JR/fget this :state) :jm_clicked_1 @l_button)
                            (do
                            (JR/jreturn (JR/invoke (JR/fget @l_anyType :video) :jm_toggleRequested_1 true))))))
                    (JR/invoke this :jm_collect_2 (GDInstruction/jm_p_1 this 2) @l_videoControls)
                    (let [jfe_N269222 (JR/invoke @l_videoControls :jm_iterator_0)]
                        (JR/jwhile false false (JR/invoke jfe_N269222 :jm_hasNext_0) (vreset! l_control (JR/invoke jfe_N269222 :jm_next_0))
                        (if (JR/invoke (JR/fget this :state) :jm_clicked_1 @l_control)
                            (do
                            (JR/jreturn (JR/invoke (JR/fget @l_anyType :video) :jm_toggleRequested_1 false))))))
                    (JR/jreturn (JR/invoke (JR/fget @l_anyType :video) :jm_toggleRequested_1 (JR/invoke (JR/fget this :state) :jm_clicked_1 l_layer))))))
            (when (<= jstart 33) (do
                (JR/jreturn (JR/invoke (JR/fget @l_anyType :video) :jm_wasPlaying_0))))
            (when (<= jstart 34) (do
                (JR/jreturn (not (JR/invoke (JR/fget @l_anyType :video) :jm_wasPlaying_0)))))
            (when (<= jstart 35) (do
                (JR/jreturn (JR/invoke (JR/fget @l_anyType :video) :jm_playing_0))))
            (when (<= jstart 36) (do
                (JR/jreturn (not (JR/invoke (JR/fget @l_anyType :video) :jm_playing_0)))))
            (when (<= jstart 37) (do
                (JR/jreturn (JR/invoke (JR/fget @l_anyType :video) :jm_muted_0))))
            (when (<= jstart 38) (do
                (JR/jreturn (JR/invoke (JR/fget @l_anyType :video) :jm_looping_0))))
            (when (<= jstart 39) (do
                (JR/jreturn (GDInstruction/jm_matches_2 this (JR/invoke (JR/fget @l_anyType :video) :jm_volume_0) 1))))
            (when (<= jstart 40) (do
                (JR/jreturn (GDInstruction/jm_matches_2 this (JR/invoke (JR/fget @l_anyType :video) :jm_time_0) 1))))
            (when (<= jstart 43) (do
                (JR/jreturn (GDInstruction/jm_matches_2 this (JR/fget @l_anyType :opacity) 1))))
            (when (<= jstart 44) (do
                (JR/jreturn (GDInstruction/jm_matches_2 this (JR/invoke @l_anyType :jm_X_0) 1))))
            (when (<= jstart 45) (do
                (JR/jreturn (GDInstruction/jm_matches_2 this (JR/invoke @l_anyType :jm_Y_0) 1))))
            (when (<= jstart 46) (do
                (JR/jreturn (GDInstruction/jm_matches_2 this (JR/invoke (JR/fget this :variables) :jm_count_2 @l_anyType (JR/invoke this :jm_structurePath_1 (GDInstruction/jm_p_1 this 1))) 2))))
            (when (<= jstart 47) (do
                (vreset! l_booleanPath (if (JR/invoke (GDInstruction/jm_p_1 this 1) :jm_contains_1 "[") (JR/invoke this :jm_structurePath_1 (GDInstruction/jm_p_1 this 1)) (GDInstruction/jm_p_1 this 1)))
                (JR/jreturn (= (and (JR/invoke (JR/fget this :variables) :jm_has_2 @l_anyType @l_booleanPath) (JR/invoke true :jm_equals_1 (JR/invoke (JR/fget this :variables) :jm_get_2 @l_anyType @l_booleanPath))) (java.lang.Boolean/parseBoolean (GDInstruction/jm_p_1 this 2))))))
            (when (<= jstart 48) (do
                (JR/jreturn (= (JR/invoke true :jm_equals_1 (JR/invoke (JR/fget this :variables) :jm_get_2 @l_anyType (GDInstruction/jm_p_1 this 1))) (java.lang.Boolean/parseBoolean (GDInstruction/jm_p_1 this 2))))))
            (when (<= jstart 49) (do
                (JR/jreturn (GDInstruction/jm_isSubmitted_1 this l_layer))))
            (when (<= jstart 50) (do
                (JR/jreturn (JR/invoke (JR/invoke (JR/invoke l_layer :jm_getDimensionalBehavior_0) :jm_getAnimationBehavior_0) :jm_hasFocus_0))))
            (when (<= jstart 52) (do
                (JR/jreturn (JR/scall 'GDInstructionOperands :jm_compare_3 (JR/invoke (JR/invoke l_layer :jm_Text_0) :jm_compareTo_1 (GDInstruction/jm_s_1 this 2)) (GDInstruction/jm_p_1 this 1) 0))))
            (when (<= jstart 53) (do
                (JR/jreturn (JR/scall 'GDInstructionOperands :jm_compare_3 (JR/invoke (JR/invoke l_layer :jm_Text_0) :jm_compareTo_1 (GDInstruction/jm_s_1 this 3)) (GDInstruction/jm_p_1 this 2) 0))))
            (when (<= jstart 54) (do
                (if (or (JR/invoke (GDInstruction/jm_p_1 this 3) :jm_contains_1 ".Variable(") (string? (JR/invoke (JR/fget this :variables) :jm_get_2 @l_anyType (GDInstruction/jm_p_1 this 1))))
                    (do
                    (JR/jreturn (GDInstruction/jm_matches_2 this (JR/invoke this :jm_numericVariable_2 @l_anyType (GDInstruction/jm_p_1 this 1)) 2))))))
            (when (<= jstart 55) (do
                (vreset! l_objectNumber (JR/invoke (JR/fget this :variables) :jm_get_2 @l_anyType (GDInstruction/jm_p_1 this 1)))
                (JR/jreturn (GDInstruction/jm_matches_2 this (if (JR/instance-of @l_objectNumber java.lang.Number) (JR/invoke @l_objectNumber :jm_doubleValue_0) 0) 2))))
            (when (<= jstart 56) (do
                (vreset! l_value (if (JR/invoke (JR/fget this :variables) :jm_has_2 @l_anyType (GDInstruction/jm_p_1 this 1)) (JR/to-string-of (JR/invoke (JR/fget this :variables) :jm_get_2 @l_anyType (GDInstruction/jm_p_1 this 1))) ""))
                (JR/jreturn (JR/scall 'GDInstructionOperands :jm_compare_3 (JR/invoke @l_value :jm_compareTo_1 (GDInstruction/jm_s_1 this 3)) (GDInstruction/jm_p_1 this 2) 0))))
            (when (<= jstart 57) (do
                (vreset! l_effect (GDInstruction/jm_s_1 this 1))
                (JR/jreturn (and (JR/invoke @l_anyType :jm_hasEffect_1 @l_effect) (not (JR/sequals "false" (JR/invoke (JR/invoke (JR/fget this :state) :jm_effects_1 l_layer) :jm_get_1 @l_effect)))))))
            (when (<= jstart 58) (do
                (JR/jreturn (JR/invoke (JR/invoke l_layer :jm_control_0) :jm_checked_0))))
            (when (<= jstart 59) (do
                (JR/jreturn (and (JR/invoke (JR/fget this :state) :jm_enabled_2 l_layer "PanelSpriteSlider") (JR/invoke (JR/fget this :state) :jm_pressing_1 l_layer)))))
            (when (<= jstart 60) (do
                (JR/jreturn (> (JR/fget (JR/fget l_layer :selector) :chosen) 0))))
            (when (<= jstart 61) (do
                (JR/jreturn (GDInstruction/jm_matches_2 this (JR/invoke (JR/fget (JR/fget this :state) :topDown) :jm_velocity_2 l_layer true) 2))))
            (when (<= jstart 62) (do
                (JR/jreturn (GDInstruction/jm_matches_2 this (JR/invoke (JR/fget (JR/fget this :state) :topDown) :jm_velocity_2 l_layer false) 2))))
            (when (<= jstart 63) (do
                (JR/jreturn (JR/invoke l_layer :jm_isVisible_0))))
            (when (<= jstart 64) (do
                (JR/jreturn (not (JR/invoke l_layer :jm_isVisible_0)))))
            (when (<= jstart 65) (do
                (JR/jreturn (and (and (JR/eq (JR/invoke (JR/invoke (JR/invoke l_layer :jm_getVelocityProperties_0) :jm_getVelocityXBasicDecimalP_0) :jm_getUnscaled_0) 0) (JR/eq (JR/invoke (JR/invoke (JR/invoke l_layer :jm_getVelocityProperties_0) :jm_getVelocityYBasicDecimalP_0) :jm_getUnscaled_0) 0)) (JR/eq (JR/invoke (JR/invoke (JR/invoke l_layer :jm_getVelocityProperties_0) :jm_getVelocityZBasicDecimalP_0) :jm_getUnscaled_0) 0)))))
            (when (<= jstart 66) (do
                (JR/jreturn (GDInstruction/jm_matches_2 this (JR/fget @l_anyType :animation) 1))))
            (when (<= jstart 67) (do
                (JR/jreturn (JR/invoke (JR/fget (JR/fget this :state) :platforms) :jm_canJump_1 l_layer))))
            (when (<= jstart 68) (do
                (JR/jreturn (JR/invoke (JR/fget (JR/fget this :state) :platforms) :jm_jumping_1 l_layer))))
            (when (<= jstart 69) (do
                (JR/jreturn (JR/invoke (JR/invoke (JR/fget l_layer :gdObject) :jm_turret_1 (GDInstruction/jm_p_1 this 1)) :jm_moving_0))))
            (when (<= jstart 70) (do
                (JR/jreturn (JR/invoke (JR/fget (JR/fget this :state) :platforms) :jm_moving_1 l_layer))))
            (when (<= jstart 71) (do
                (JR/jreturn (JR/invoke (JR/fget (JR/fget this :state) :platforms) :jm_movingEvenALittle_1 l_layer))))
            (when (<= jstart 72) (do
                (JR/jreturn (JR/invoke (JR/fget (JR/fget this :state) :platforms) :jm_falling_1 l_layer))))
            (when (<= jstart 73) (do
                (JR/jreturn (JR/invoke (JR/fget (JR/fget this :state) :platforms) :jm_onLadder_1 l_layer))))
            (when (<= jstart 74) (do
                (JR/jreturn (JR/invoke (JR/fget (JR/fget this :state) :platforms) :jm_grounded_1 l_layer))))
            (when (<= jstart 76) (do
                (JR/jreturn (JR/invoke (JR/fget this :state) :jm_clicked_1 l_layer))))
            (when (<= jstart 77) (do
                (JR/jreturn (JR/invoke (JR/fget this :state) :jm_objectTimerPaused_2 l_layer (GDInstruction/jm_s_1 this 1)))))
            (when (<= jstart 78) (do
                (JR/jreturn (JR/invoke (JR/fget this :state) :jm_objectTimerReached_3 l_layer (GDInstruction/jm_s_1 this 1) (GDInstruction/jm_n_1 this 2)))))
            (when (<= jstart 79) (do
                (JR/jreturn (JR/invoke (JR/fget this :state) :jm_hovered_3 l_layer (JR/invoke (JR/fget this :util) :jm_MouseX_0) (JR/invoke (JR/fget this :util) :jm_MouseY_0)))))
            (when (<= jstart 81) (do
                (JR/jreturn (JR/invoke (JR/fget this :state) :jm_pressing_1 l_layer))))
            (when (<= jstart 82) (do
                (JR/jreturn (< (JR/fget @l_anyType :scaleX) 0.0))))
            (when (<= jstart 83) (do
                (JR/jreturn (< (JR/fget @l_anyType :scaleY) 0.0))))
            (when (<= jstart 84) (do
                (JR/jreturn (and (and (== (JR/invoke (JR/fget (JR/fget this :state) :eventForces) :jm_speed_1 l_layer) 0.0) (== (JR/invoke l_layer :jm_isMovingX_0) 0)) (== (JR/invoke l_layer :jm_isMovingY_0) 0)))))
            (when (<= jstart 85) (do
                (JR/jreturn (JR/invoke (JR/fget this :state) :jm_dragging_2 l_layer (GDInstruction/jm_p_1 this 1)))))
            (when (<= jstart 86) (do
                (JR/jreturn (JR/invoke (JR/fget this :state) :jm_dragCancelled_1 l_layer))))
            (when (<= jstart 87) (do
                (JR/jreturn (JR/invoke (JR/fget this :state) :jm_dropped_1 l_layer))))
            (when (<= jstart 88) (do
                (JR/jreturn (JR/invoke (JR/invoke (JR/fget this :state) :jm_physics_0) :jm_stationary_1 l_layer))))
            (when (<= jstart 89) (do
                (JR/jreturn (GDInstruction/jm_matches_2 this (java.lang.Math/hypot (double (JR/invoke (JR/invoke (JR/fget this :state) :jm_physics_0) :jm_velocity_2 l_layer true)) (double (JR/invoke (JR/invoke (JR/fget this :state) :jm_physics_0) :jm_velocity_2 l_layer false))) 2))))
            (when (<= jstart 91) (do
                (vreset! l_colliders (JR/jvm-new java.util.ArrayList))
                (JR/invoke this :jm_collect_2 (GDInstruction/jm_p_1 this 2) @l_colliders)
                (JR/jreturn (JR/invoke (JR/invoke (JR/fget this :state) :jm_physics_0) :jm_touching_3 l_layer @l_colliders (JR/sequals "Physics2::CollisionStarted" (JR/fget this :type))))))
            (when (<= jstart 92) (do
                (JR/jreturn (JR/invoke (JR/fget (JR/fget this :state) :platforms) :jm_contains_3 l_layer (JR/i32 (java.lang.Math/round (double (JR/add (GDInstruction/jm_n_1 this 1) (* (JR/fget this :originX) (abs (JR/fget @l_anyType :scaleX))))))) (JR/i32 (java.lang.Math/round (double (JR/add (GDInstruction/jm_n_1 this 2) (* (JR/fget this :originY) (abs (JR/fget @l_anyType :scaleY)))))))))))
            (when (<= jstart 93) (do
                (JR/jreturn (JR/scall 'GDInstructionOperands :jm_compare_3 (JR/fget @l_anyType :animationMixingDuration) (GDInstruction/jm_p_1 this 1) (JR/f32 (GDInstruction/jm_n_1 this 2))))))
            (when (<= jstart 94) (do
                (JR/jreturn (JR/scall 'GDInstructionOperands :jm_compare_3 (JR/invoke (JR/invoke @l_anyType :jm_getAnimationFromIndex_1 (JR/fget @l_anyType :animation)) :jm_compareTo_1 (GDInstruction/jm_s_1 this 3)) (GDInstruction/jm_p_1 this 2) 0))))
            (when (<= jstart 95) (do
                (JR/jreturn (JR/sequals (GDInstruction/jm_s_1 this 1) (JR/invoke @l_anyType :jm_getAnimationFromIndex_1 (JR/fget @l_anyType :animation))))))
            (when (<= jstart 97) (do
                (JR/jreturn (JR/invoke (JR/fget this :state) :jm_hovered_3 l_layer (JR/invoke (JR/fget this :util) :jm_MouseX_0) (JR/invoke (JR/fget this :util) :jm_MouseY_0)))))
            (when (<= jstart 98) (do
                (JR/jreturn (or (JR/invoke l_layer :jm_singleFrameEnded_0) (JR/invoke l_layer :jm_hasAnimationEnded_0)))))
            (when (<= jstart 100) (do
                (JR/jreturn (JR/invoke l_layer :jm_hasAnimationEnded_0))))
            (when (<= jstart 102) (do
                (vreset! l_vx (JR/invoke (JR/invoke (JR/invoke l_layer :jm_getVelocityProperties_0) :jm_getVelocityXBasicDecimalP_0) :jm_getUnscaled_0))
                (vreset! l_vy (JR/invoke (JR/invoke (JR/invoke l_layer :jm_getVelocityProperties_0) :jm_getVelocityYBasicDecimalP_0) :jm_getUnscaled_0))
                (vreset! l_angle (if (> (JR/invoke (JR/fget (JR/fget this :state) :eventForces) :jm_speed_1 l_layer) 0.0) (JR/invoke (JR/fget (JR/fget this :state) :eventForces) :jm_angle_1 l_layer) (java.lang.Math/toDegrees (double (java.lang.Math/atan2 (double @l_vy) (double @l_vx))))))
                (if (JR/sequals "AngleOfDisplacement" (JR/fget this :type))
                    (do
                    (JR/jreturn (< (abs (- (GDInstruction/jm_n_1 this 1) (if (< @l_angle 0.0) (JR/add @l_angle 360.0) @l_angle))) (/ (double (GDInstruction/jm_n_1 this 2)) 2.0)))))
                (JR/jreturn (GDInstruction/jm_around_3 @l_angle (GDInstruction/jm_n_1 this 1) (GDInstruction/jm_n_1 this 2)))))
            (when (<= jstart 103) (do
                (JR/jreturn (GDInstruction/jm_matches_2 this (JR/scall 'GDInstructionOperands :jm_property_2 @l_anyType (JR/fget this :type)) 1)))) nil))))))
(JR/signature 'GDInstruction :jm_test_1 "Lorg/allbinary/game/layer/GDGameLayer;" 'jm_test_1)

    
(defn jm_around_3 [p_angle p_target p_tolerance]
  (let [this nil l_angle p_angle l_target p_target l_tolerance p_tolerance]
        (<= (abs (java.lang.Math/IEEEremainder (double (- l_angle l_target)) (double 360))) l_tolerance)))

    
(defn jm_centerPosition_3 [this p_position p_size p_op]
  (let [ l_position p_position l_size p_size l_op p_op l_center (volatile! nil) l_value (volatile! nil)](JR/method
        (vreset! l_center (JR/add (double (JR/c2i l_position)) (* (double (JR/c2i l_size)) 0.5)))
        (vreset! l_value (GDInstruction/jm_n_1 this (unchecked-int (unchecked-add l_op 1))))
        (let [jswitch (GDInstruction/jm_p_1 this l_op)]
            (cond
            (or (JR/case-eq jswitch "+")) (do
                (JR/jreturn (unchecked-int (unchecked-add l_position (JR/d2i @l_value)))))
            (or (JR/case-eq jswitch "-")) (do
                (JR/jreturn (unchecked-int (unchecked-subtract l_position (JR/d2i @l_value)))))
            (or (JR/case-eq jswitch "*")) (do
                (JR/jreturn (JR/d2i (- (* @l_center @l_value) (* (double (JR/c2i l_size)) 0.5)))))
            (or (JR/case-eq jswitch "/")) (do
                (JR/jreturn (if (== @l_value 0.0) l_position (JR/d2i (- (/ (double @l_center) @l_value) (* (double (JR/c2i l_size)) 0.5))))))
            :else (do
                (JR/jreturn (JR/d2i (- @l_value (* (double (JR/c2i l_size)) 0.5))))))))))
(JR/signature 'GDInstruction :jm_centerPosition_3 "III" 'jm_centerPosition_3)

    
(defn jm_reflect_1 [this p_factory]
  (let [ l_factory p_factory l_surface (volatile! nil) l_source (volatile! nil) l_copies (volatile! nil) l_target (volatile! nil) l_x (volatile! nil) l_y (volatile! nil) l_mirror (volatile! nil)](JR/method
        (JR/invoke this :jm_collect_2 (GDInstruction/jm_p_1 this 5) (JR/fget this :selection))
        (if (JR/invoke (JR/fget this :selection) :jm_isEmpty_0)
            (do
            (JR/jreturn false)))
        (vreset! l_surface (JR/invoke (JR/invoke (JR/fget this :selection) :jm_get_1 0) :jm_getYP_0))
        (JR/invoke this :jm_collect_2 (GDInstruction/jm_p_1 this 2) (JR/fget this :selection))
        (do (JR/fset this :selected 0)
            (JR/jfor false true (< (JR/fget this :selected) (JR/invoke (JR/fget this :selection) :jm_size_0)) (do (JR/finc this :selected 1 :any false))
            (vreset! l_source (JR/invoke (JR/fget this :selection) :jm_get_1 (JR/fget this :selected)))
            (if (JR/invoke @l_source :jm_isDestroyed_0)
                (do
                (JR/jcontinue)))
            (if (not (JR/invoke (JR/fget (JR/fget this :state) :reflections) :jm_containsKey_1 @l_source))
                (do
                (JR/invoke (JR/fget (JR/fget this :state) :reflections) :jm_put_2 @l_source (JR/jvm-new java.util.HashMap))))
            (vreset! l_copies (JR/invoke (JR/fget (JR/fget this :state) :reflections) :jm_get_1 @l_source))
            (vreset! l_target (GDInstruction/jm_p_1 this 1))
            (vreset! l_x (JR/invoke @l_source :jm_getXP_0))
            (vreset! l_y (JR/add (- (unchecked-int (unchecked-subtract (unchecked-int (unchecked-multiply 2 @l_surface)) (JR/invoke @l_source :jm_getYP_0))) (JR/fget (JR/fget @l_source :gdObject) :height)) (JR/d2i (GDInstruction/jm_n_1 this 3))))
            (if (or (not (JR/invoke @l_copies :jm_containsKey_1 @l_target)) (JR/invoke (JR/invoke @l_copies :jm_get_1 @l_target) :jm_isDestroyed_0))
                (do
                (JR/invoke @l_copies :jm_put_2 @l_target (JR/invoke l_factory :jm_create_4 (JR/fget this :state) @l_x @l_y (GDInstruction/jm_s_1 this 7)))))
            (vreset! l_mirror (JR/invoke @l_copies :jm_get_1 @l_target))
            (if (or (JR/sequals "yes" (GDInstruction/jm_p_1 this 8)) (JR/sequals "true" (GDInstruction/jm_p_1 this 8)))
                (do
                (JR/invoke @l_mirror :jm_setDestroyed_1 true)
                (JR/invoke @l_copies :jm_remove_1 @l_target)
                (JR/jcontinue)))
            (JR/invoke @l_mirror :jm_setVisible_1 (and (JR/invoke @l_source :jm_isVisible_0) (>= (double (JR/c2i @l_y)) (JR/add (double (JR/c2i (JR/invoke @l_source :jm_getYP_0))) (GDInstruction/jm_n_1 this 9)))))
            (JR/invoke @l_mirror :jm_reflect_4 @l_source @l_x @l_y (JR/d2i (GDInstruction/jm_n_1 this 4)))))
        true)))
(JR/signature 'GDInstruction :jm_reflect_1 "Lorg/allbinary/game/canvas/GDExtensionObjectList;" 'jm_reflect_1)

    
(defn jm_bounce_1 [this p_layer]
  (let [ l_layer p_layer l_obstacles (volatile! nil) l_shift (volatile! nil) l_horizontal (volatile! nil) l_sign (volatile! nil) l_value (volatile! nil) l_contact (volatile! nil) l_dx (volatile! nil) l_dy (volatile! nil) l_x (volatile! nil) l_y (volatile! nil) l_ (volatile! nil) l_obstacle (volatile! nil)]
        (vreset! l_obstacles (JR/jvm-new java.util.ArrayList))
        (JR/invoke this :jm_collect_2 (GDInstruction/jm_p_1 this 2) @l_obstacles)
        (let [jfe_N277663 (JR/invoke @l_obstacles :jm_iterator_0)]
            (JR/jwhile true true (JR/invoke jfe_N277663 :jm_hasNext_0) (vreset! l_obstacle (JR/invoke jfe_N277663 :jm_next_0))
            (if (or (JR/eq @l_obstacle l_layer) (JR/invoke @l_obstacle :jm_isDestroyed_0))
                (do
                (JR/jcontinue)))
            (if (not (JR/eq (JR/fget @l_obstacle :field) (JR/sget 'GDMarchingField "EMPTY")))
                (do
                (vreset! l_shift (JR/anew "DOUBLE" 1 2))
                (if (not (GDInstruction/jm_fieldContact_3 (JR/fget @l_obstacle :field) l_layer @l_shift))
                    (do
                    (JR/jcontinue)))
                (vreset! l_horizontal (not (== (JR/aget* @l_shift 0) 0.0)))
                (vreset! l_sign (if (< (if @l_horizontal (JR/aget* @l_shift 0) (JR/aget* @l_shift 1)) 0.0) (unchecked-int (unchecked-negate (JR/c2i 1))) 1))
                (if @l_horizontal
                    (do
                    (vreset! l_value (JR/invoke (JR/invoke (JR/invoke l_layer :jm_getVelocityProperties_0) :jm_getVelocityXBasicDecimalP_0) :jm_getUnscaled_0))
                    (JR/invoke (JR/invoke (JR/invoke l_layer :jm_getVelocityProperties_0) :jm_getVelocityXBasicDecimalP_0) :jm_setint_1 (unchecked-int (unchecked-multiply @l_sign (JR/i32 (abs @l_value))))))
                    (do
                    (vreset! l_value (JR/invoke (JR/invoke (JR/invoke l_layer :jm_getVelocityProperties_0) :jm_getVelocityYBasicDecimalP_0) :jm_getUnscaled_0))
                    (JR/invoke (JR/invoke (JR/invoke l_layer :jm_getVelocityProperties_0) :jm_getVelocityYBasicDecimalP_0) :jm_setint_1 (unchecked-int (unchecked-multiply @l_sign (JR/i32 (abs @l_value)))))))
                (JR/invoke (JR/fget (JR/fget this :state) :eventForces) :jm_reflect_3 l_layer @l_horizontal @l_sign)
                (JR/invoke l_layer :jm_setPosition_3 (unchecked-int (unchecked-add (JR/invoke l_layer :jm_getXP_0) (JR/d2i (JR/aget* @l_shift 0)))) (unchecked-int (unchecked-add (JR/invoke l_layer :jm_getYP_0) (JR/d2i (JR/aget* @l_shift 1)))) (JR/invoke l_layer :jm_getZP_0))
                (JR/fset (JR/fget l_layer :gdObject) :forceAngle (JR/invoke l_layer :jm_linearVelocityAngle_0))
                (JR/invoke l_layer :jm_updateGDObject_1 0)
                (JR/jbreak)))
            (if (and (and (and (JR/fget (JR/fget @l_obstacle :gdObject) :orbitSurface) (== (JR/invoke (JR/fget l_layer :gdObject) :jm_Angle_0) 0)) (> (JR/invoke (JR/fget (JR/fget this :state) :eventForces) :jm_speed_1 l_layer) 0.0)) (JR/sequals (JR/fget this :type) "Bounce::Bounce::BounceOff"))
                (do
                (vreset! l_contact (JR/anew "DOUBLE" 1 3))
                (if (not (GDInstruction/jm_orbitContact_3 (JR/fget @l_obstacle :gdObject) (JR/fget l_layer :gdObject) @l_contact))
                    (do
                    (JR/jcontinue)))
                (JR/invoke (JR/fget (JR/fget this :state) :eventForces) :jm_reflectNormal_3 l_layer (JR/aget* @l_contact 0) (JR/aget* @l_contact 1))
                (JR/invoke l_layer :jm_setPosition_3 (unchecked-int (unchecked-add (JR/invoke l_layer :jm_getXP_0) (JR/i32 (java.lang.Math/round (double (* (JR/aget* @l_contact 0) (JR/aget* @l_contact 2))))))) (unchecked-int (unchecked-add (JR/invoke l_layer :jm_getYP_0) (JR/i32 (java.lang.Math/round (double (* (JR/aget* @l_contact 1) (JR/aget* @l_contact 2))))))) (JR/invoke l_layer :jm_getZP_0))
                (JR/invoke l_layer :jm_updateGDObject_1 0)
                (JR/jbreak)))
            (vreset! l_dx (- (min (JR/invoke l_layer :jm_getX2_0) (JR/invoke @l_obstacle :jm_getX2_0)) (max (JR/invoke l_layer :jm_getXP_0) (JR/invoke @l_obstacle :jm_getXP_0))))
            (vreset! l_dy (- (min (JR/invoke l_layer :jm_getY2_0) (JR/invoke @l_obstacle :jm_getY2_0)) (max (JR/invoke l_layer :jm_getYP_0) (JR/invoke @l_obstacle :jm_getYP_0))))
            (if (or (< @l_dx 0) (< @l_dy 0))
                (do
                (JR/jcontinue)))
            (vreset! l_horizontal (or (JR/invoke (JR/fget this :type) :jm_endsWith_1 "Horizontally") (and (not (JR/invoke (JR/fget this :type) :jm_endsWith_1 "Vertically")) (< @l_dx @l_dy))))
            (vreset! l_x (JR/invoke l_layer :jm_getXP_0))
            (vreset! l_y (JR/invoke l_layer :jm_getYP_0))
            (if @l_horizontal
                (do
                (vreset! l_sign (if (< (unchecked-int (unchecked-add @l_x (JR/invoke l_layer :jm_getX2_0))) (unchecked-int (unchecked-add (JR/invoke @l_obstacle :jm_getXP_0) (JR/invoke @l_obstacle :jm_getX2_0)))) (unchecked-int (unchecked-negate (JR/c2i 1))) 1))
                (vreset! l_value (JR/invoke (JR/invoke (JR/invoke l_layer :jm_getVelocityProperties_0) :jm_getVelocityXBasicDecimalP_0) :jm_getUnscaled_0))
                (JR/invoke (JR/invoke (JR/invoke l_layer :jm_getVelocityProperties_0) :jm_getVelocityXBasicDecimalP_0) :jm_setint_1 (unchecked-int (unchecked-multiply @l_sign (JR/i32 (abs @l_value)))))
                (JR/invoke (JR/fget (JR/fget this :state) :eventForces) :jm_reflect_3 l_layer true @l_sign)
                (JR/invoke l_layer :jm_setPosition_3 (unchecked-int (unchecked-add @l_x (unchecked-int (unchecked-multiply @l_sign (unchecked-int (unchecked-add @l_dx 1)))))) @l_y (JR/invoke l_layer :jm_getZP_0)))
                (do
                (vreset! l_sign (if (< (unchecked-int (unchecked-add @l_y (JR/invoke l_layer :jm_getY2_0))) (unchecked-int (unchecked-add (JR/invoke @l_obstacle :jm_getYP_0) (JR/invoke @l_obstacle :jm_getY2_0)))) (unchecked-int (unchecked-negate (JR/c2i 1))) 1))
                (vreset! l_value (JR/invoke (JR/invoke (JR/invoke l_layer :jm_getVelocityProperties_0) :jm_getVelocityYBasicDecimalP_0) :jm_getUnscaled_0))
                (JR/invoke (JR/invoke (JR/invoke l_layer :jm_getVelocityProperties_0) :jm_getVelocityYBasicDecimalP_0) :jm_setint_1 (unchecked-int (unchecked-multiply @l_sign (JR/i32 (abs @l_value)))))
                (JR/invoke (JR/fget (JR/fget this :state) :eventForces) :jm_reflect_3 l_layer false @l_sign)
                (JR/invoke l_layer :jm_setPosition_3 @l_x (unchecked-int (unchecked-add @l_y (unchecked-int (unchecked-multiply @l_sign (unchecked-int (unchecked-add @l_dy 1)))))) (JR/invoke l_layer :jm_getZP_0))))
            (JR/fset (JR/fget l_layer :gdObject) :forceAngle (JR/invoke l_layer :jm_linearVelocityAngle_0))
            (JR/invoke l_layer :jm_updateGDObject_1 0)
            (JR/jbreak)))))
(JR/signature 'GDInstruction :jm_bounce_1 "Lorg/allbinary/game/layer/GDGameLayer;" 'jm_bounce_1)

    
(defn jm_speedValue_2 [this p_current p_operator]
  (let [ l_current p_current l_operator p_operator l_operand (volatile! nil)](JR/method
        (vreset! l_operand (GDInstruction/jm_n_1 this (unchecked-int (unchecked-add l_operator 1))))
        (let [jswitch (GDInstruction/jm_p_1 this l_operator)]
            (cond
            (or (JR/case-eq jswitch "+")) (do
                (JR/jreturn (JR/add l_current @l_operand)))
            (or (JR/case-eq jswitch "-")) (do
                (JR/jreturn (- l_current @l_operand)))
            (or (JR/case-eq jswitch "*")) (do
                (JR/jreturn (* l_current @l_operand)))
            (or (JR/case-eq jswitch "/")) (do
                (JR/jreturn (if (== @l_operand 0.0) l_current (/ (double l_current) @l_operand))))
            :else (do
                (JR/jreturn @l_operand)))))))
(JR/signature 'GDInstruction :jm_speedValue_2 "DI" 'jm_speedValue_2)

    
(defn jm_spawn_3 [this p_index p_picked p_target]
  (let [ l_index p_index l_picked p_picked l_target p_target]
        (JR/aset* (JR/fget this :spawnTarget) 0 l_target)
        (GDInstruction/jm_execute_2 this l_index l_picked)))
(JR/signature 'GDInstruction :jm_spawn_3 "I[Lorg/allbinary/game/layer/GDGameLayer;Lorg/allbinary/game/canvas/GDExtensionObjectList;" 'jm_spawn_3)

    
(defn jm_moveStackRange_5 [p_destination p_height p_source p_lower p_upper]
  (let [this nil l_destination p_destination l_height p_height l_source p_source l_lower p_lower l_upper p_upper l_first (volatile! nil) l_last (volatile! nil) l_position (volatile! nil) l_moved (volatile! nil)](JR/method
        (vreset! l_first (max 0 l_lower))
        (vreset! l_last (min l_upper (unchecked-int (unchecked-subtract (JR/invoke l_source :jm_size_0) 1))))
        (if (> @l_first @l_last)
            (do
            (JR/jreturn)))
        (vreset! l_position (if (< l_height 0) (max 0 (unchecked-int (unchecked-add (JR/invoke l_destination :jm_size_0) l_height))) (min l_height (JR/invoke l_destination :jm_size_0))))
        (vreset! l_moved (JR/jvm-new java.util.ArrayList (JR/invoke l_source :jm_subList_2 @l_first (unchecked-int (unchecked-add @l_last 1)))))
        (JR/invoke (JR/invoke l_source :jm_subList_2 @l_first (unchecked-int (unchecked-add @l_last 1))) :jm_clear_0)
        (JR/invoke l_destination :jm_addAll_2 (min @l_position (JR/invoke l_destination :jm_size_0)) @l_moved))))

    
(defn jm_change_1 [this p_layer]
  (let [ l_layer p_layer l_surface (volatile! nil) l_x (volatile! nil) l_y (volatile! nil) l_start (volatile! nil) l_priorX (volatile! nil) l_priorY (volatile! nil) l_centerX (volatile! nil) l_centerY (volatile! nil) l_kind (volatile! nil) l_flash (volatile! nil) l_opacity (volatile! nil) l_priorId (volatile! nil) l_playerId (volatile! nil) l_sources (volatile! nil) l_height (volatile! nil) l_lower (volatile! nil) l_upper (volatile! nil) l_ (volatile! nil) l_source (volatile! nil) l_additions (volatile! nil) l_stack (volatile! nil) l_ (volatile! nil) l_addition (volatile! nil) l_removals (volatile! nil) l_cards (volatile! nil) l_otherIndex (volatile! nil) l_card (volatile! nil) l_i (volatile! nil) l_owner (volatile! nil) l_legacyFlip (volatile! nil) l_flip (volatile! nil) l_fields (volatile! nil) l_operation (volatile! nil) l_ (volatile! nil) l_field (volatile! nil) l_ (volatile! nil) l_path (volatile! nil) l_cursorX (volatile! nil) l_cursorY (volatile! nil) l_diskX (volatile! nil) l_diskY (volatile! nil) l_cellWidth (volatile! nil) l_cellHeight (volatile! nil) l_offsetX (volatile! nil) l_offsetY (volatile! nil) l_outline (volatile! nil) l_outlines (volatile! nil) l_rectangles (volatile! nil) l_ox (volatile! nil) l_oy (volatile! nil) l_absolute (volatile! nil) l_shiftX (volatile! nil) l_shiftY (volatile! nil) l_painter (volatile! nil) l_drawing (volatile! nil) l_originX (volatile! nil) l_originY (volatile! nil) l_circle (volatile! nil) l_rgb (volatile! nil) l_jointId (volatile! nil) l_partners (volatile! nil) l_output (volatile! nil) l_handle (volatile! nil) l_joint (volatile! nil) l_physics (volatile! nil) l_velocityX (volatile! nil) l_v (volatile! nil) l_radians (volatile! nil) l_velocity (volatile! nil) l_forceAngleRadians (volatile! nil) l_magnitude (volatile! nil) l_enabled (volatile! nil) l_id (volatile! nil) l_speedSetting (volatile! nil) l_motionSetting (volatile! nil) l_duration (volatile! nil) l_animationOperand (volatile! nil) l_oldAnimation (volatile! nil) l_change (volatile! nil) l_nextAnimation (volatile! nil) l_nameIndex (volatile! nil) l_jumpPainters (volatile! nil) l_ (volatile! nil) l_jumpPainter (volatile! nil) l_destination (volatile! nil) l_anyType (volatile! nil) l_offset (volatile! nil) l_logical (volatile! nil) l_nextX (volatile! nil) l_nextY (volatile! nil) l_horizontal (volatile! nil) l_current (volatile! nil) l_operand (volatile! nil) l_result (volatile! nil) l_number (volatile! nil) l_priorNumber (volatile! nil) l_updated (volatile! nil) l_scaleValue (volatile! nil) l_starPath (volatile! nil) l_stars (volatile! nil) l_operandZ (volatile! nil) l_hitArgs (volatile! nil) l_healthArgs (volatile! nil) l_centers (volatile! nil) l_pivot (volatile! nil) l_radius (volatile! nil) l_bearing (volatile! nil) l_magnets (volatile! nil) l_magnet (volatile! nil) l_magneticX (volatile! nil) l_magneticY (volatile! nil) l_separation (volatile! nil) l_speed (volatile! nil) l_destinations (volatile! nil) l_target (volatile! nil) l_heading (volatile! nil) l_forceX (volatile! nil) l_forceY (volatile! nil) l_walking (volatile! nil) l_navigating (volatile! nil) l_fromAngle (volatile! nil) l_angleDistance (volatile! nil) l_turnLimit (volatile! nil) l_barriers (volatile! nil) l_ (volatile! nil) l_barrier (volatile! nil) l_aimX (volatile! nil) l_aimY (volatile! nil) l_targetHeading (volatile! nil) l_dx (volatile! nil) l_dy (volatile! nil) l_limit (volatile! nil) l_rotation (volatile! nil) l_angle (volatile! nil) l_setting (volatile! nil) l_inputValue (volatile! nil) l_maximum (volatile! nil) l_tint (volatile! nil) l_changeWidth (volatile! nil) l_dimension (volatile! nil) l_operatorIndex (volatile! nil) l_value (volatile! nil) l_scale (volatile! nil) l_delta (volatile! nil) l_previous (volatile! nil) l_prefix (volatile! nil) l_milliseconds (volatile! nil) l_bases (volatile! nil) l_base (volatile! nil) l_ (volatile! nil) l_candidate (volatile! nil) l_effect (volatile! nil) l_effects (volatile! nil)](JR/method
        (if (and (not (JR/eq (JR/fget l_layer :strokeSurface) (JR/sget 'GDStrokeSurface "EMPTY"))) (JR/invoke (JR/fget this :type) :jm_startsWith_1 "PrimitiveDrawing::"))
            (do
            (vreset! l_surface (JR/fget l_layer :strokeSurface))
            (let [jswitch (JR/fget this :type)]
                (cond
                (or (JR/case-eq jswitch "PrimitiveDrawing::Drawer::ClearShapes")) (do
                    (JR/invoke @l_surface :jm_clear_0)
                    (JR/jreturn))
                (or (JR/case-eq jswitch "PrimitiveDrawing::OutlineColor") (JR/case-eq jswitch "PrimitiveDrawing::FillColor")) (do
                    (JR/invoke @l_surface :jm_setColor_1 (JR/scall 'GDRichText :jm_rgb_1 (GDInstruction/jm_s_1 this 1)))
                    (JR/jreturn))
                (or (JR/case-eq jswitch "PrimitiveDrawing::LineV2")) (do
                    (do
                        (vreset! l_x (GDInstruction/jm_n_1 this 3))
                        (vreset! l_y (GDInstruction/jm_n_1 this 4))
                        (vreset! l_start (and (== (JR/invoke @l_surface :jm_width_0) 0) (> (JR/invoke (JR/fget this :state) :jm_pressNumber_0) 0)))
                        (vreset! l_priorX (if @l_start @l_x (GDInstruction/jm_n_1 this 1)))
                        (vreset! l_priorY (if @l_start @l_y (GDInstruction/jm_n_1 this 2)))
                        (JR/invoke @l_surface :jm_stroke_5 (- @l_priorX (double (JR/c2i (JR/invoke l_layer :jm_getXP_0)))) (- @l_priorY (double (JR/c2i (JR/invoke l_layer :jm_getYP_0)))) (- @l_x (double (JR/c2i (JR/invoke l_layer :jm_getXP_0)))) (- @l_y (double (JR/c2i (JR/invoke l_layer :jm_getYP_0)))) (GDInstruction/jm_n_1 this 5))
                        (JR/jreturn)))
                (or (JR/case-eq jswitch "PrimitiveDrawing::Circle")) (do
                    (vreset! l_centerX (- (GDInstruction/jm_n_1 this 1) (double (JR/c2i (JR/invoke l_layer :jm_getXP_0)))))
                    (vreset! l_centerY (- (GDInstruction/jm_n_1 this 2) (double (JR/c2i (JR/invoke l_layer :jm_getYP_0)))))
                    (JR/invoke @l_surface :jm_stroke_5 @l_centerX @l_centerY @l_centerX @l_centerY (* 2.0 (GDInstruction/jm_n_1 this 3)))
                    (JR/jreturn))
                :else (do
                    nil)))))
        (if (and (> (JR/fget this :fieldCellWidth) 0) (JR/eq (JR/fget l_layer :field) (JR/sget 'GDMarchingField "EMPTY")))
            (do
            (JR/invoke l_layer :jm_initField_4 (JR/invoke (JR/fget this :util) :jm_SceneWindowWidth_0) (JR/invoke (JR/fget this :util) :jm_SceneWindowHeight_0) (JR/fget this :fieldCellWidth) (JR/fget this :fieldCellHeight))
            (JR/invoke (JR/fget l_layer :field) :jm_setInterpolated_1 true)
            (JR/invoke (JR/fget l_layer :field) :jm_setFill_4 255 255 255 255)))
        (if (JR/invoke (JR/fget this :type) :jm_startsWith_1 "Flash::Flash")
            (do
            (vreset! l_kind (JR/invoke (JR/fget this :type) :jm_substring_2 7 (JR/invoke (JR/fget this :type) :jm_lastIndexOf_1 "::")))
            (vreset! l_flash (JR/invoke (JR/fget this :state) :jm_flash_4 l_layer (GDInstruction/jm_p_1 this 1) @l_kind 0.1))
            (if (JR/invoke (JR/fget this :type) :jm_endsWith_1 "::Stop")
                (do
                (JR/invoke @l_flash :jm_stop_2 l_layer (JR/fget this :state)))
                (if (JR/invoke (JR/fget this :type) :jm_endsWith_1 "::SetHalfPeriodTime")
                (do
                (JR/invoke @l_flash :jm_period_1 (GDInstruction/jm_adjusted_2 this (JR/invoke @l_flash :jm_period_0) 2)))
                (if (JR/invoke (JR/fget this :type) :jm_endsWith_1 "::Flash")
                (do
                (vreset! l_opacity (JR/sequals @l_kind "FlashOpacity"))
                (JR/invoke @l_flash :jm_start_6 l_layer (JR/fget this :state) (GDInstruction/jm_n_1 this (if @l_opacity 3 2)) (if (JR/sequals @l_kind "FlashColor") (JR/invoke (JR/fget this :util) :jm_createTint_1 (GDInstruction/jm_tintColor_1 (GDInstruction/jm_s_1 this 3))) (JR/fget (JR/fget l_layer :gdObject) :basicColor)) (if @l_opacity (GDInstruction/jm_n_1 this 4) 0) (if (JR/sequals @l_kind "FlashEffect") (GDInstruction/jm_s_1 this 3) ""))))))
            (JR/jreturn)))
        (let [jswitch (JR/fget this :type) jstart (cond (or (JR/case-eq jswitch "PlayingCard::PlayingCard::SetCardId")) 0 (or (JR/case-eq jswitch "GamepadTester::GamepadTester::SetPlayerId")) 1 (or (JR/case-eq jswitch "Player::PlayerBehavior::PutBomb")) 2 (or (JR/case-eq jswitch "Player::PlayerBehavior::AllowToWalkOnBomb")) 3 (or (JR/case-eq jswitch "Player::PlayerBehavior::SeparateFromBomb")) 4 (or (JR/case-eq jswitch "ObjectStack::ObjectStack::MoveInto")) 5 (or (JR/case-eq jswitch "ObjectStack::ObjectStack::AddOnTop")) 6 (or (JR/case-eq jswitch "ObjectStack::ObjectStack::Remove")) 7 (or (JR/case-eq jswitch "ObjectStack::ObjectStack::Clear")) 8 (or (JR/case-eq jswitch "ObjectStack::ObjectStack::Shuffle")) 9 (or (JR/case-eq jswitch "ThreeDFlip::ThreeDFlip::Flip")) 10 (or (JR/case-eq jswitch "ThreeDFlip::ThreeDFlip::FlipToSecond")) 11 (or (JR/case-eq jswitch "ObjectSpawner::ObjectSpawner::SetSpawnerCapacity")) 12 (or (JR/case-eq jswitch "ObjectSpawner::ObjectSpawner::SetSpawnPeriod")) 13 (or (JR/case-eq jswitch "ObjectSpawner::ObjectSpawner::SpawnObject")) 14 (or (JR/case-eq jswitch "FlipX")) 15 (or (JR/case-eq jswitch "FlippableCapability::FlippableBehavior::FlipX")) 16 (or (JR/case-eq jswitch "FlippableCapability::FlippableBehavior::FlipY")) 17 (or (JR/case-eq jswitch "MarchingSquares::MarchingSquaresBehavior::ClearField")) 18 (or (JR/case-eq jswitch "MarchingSquares::MarchingSquaresBehavior::SetCellWidth")) 19 (or (JR/case-eq jswitch "MarchingSquares::MarchingSquaresBehavior::SetCellHeight")) 20 (or (JR/case-eq jswitch "MarchingSquares::MarchingSquaresBehavior::SetFillOutside")) 21 (or (JR/case-eq jswitch "MarchingSquares::MarchingSquaresBehavior::SetThreshold")) 22 (or (JR/case-eq jswitch "MarchingSquares::MarchingSquaresBehavior::MergeField")) 23 (or (JR/case-eq jswitch "MarchingSquares::MarchingSquaresBehavior::TransformField")) 24 (or (JR/case-eq jswitch "MarchingSquares::MarchingSquaresBehavior::FloodFrom")) 25 (or (JR/case-eq jswitch "MarchingSquares::MarchingSquaresBehavior::UpsidedownFloodFrom")) 26 (or (JR/case-eq jswitch "Territory::Territory::Initialize")) 27 (or (JR/case-eq jswitch "PathPainter::PathPainter::DrawPathOnField")) 28 (or (JR/case-eq jswitch "PathPainter::PathPainter::Abort")) 29 (or (JR/case-eq jswitch "PathPainter::PathPainter::Reset")) 30 (or (JR/case-eq jswitch "SpriteToggleSwitch::SpriteToggleSwitch::ToggleChecked")) 31 (or (JR/case-eq jswitch "MarchingSquares::MarchingSquaresBehavior::ClampField")) 32 (or (JR/case-eq jswitch "MarchingSquares::MarchingSquaresBehavior::SetGridValue")) 33 (or (JR/case-eq jswitch "MarchingSquares::MarchingSquaresBehavior::AddHill")) 34 (or (JR/case-eq jswitch "MarchingSquares::MarchingSquaresBehavior::AddLine")) 35 (or (JR/case-eq jswitch "MarchingSquares::MarchingSquaresBehavior::AddDisk")) 36 (or (JR/case-eq jswitch "MarchingSquares::MarchingSquaresBehavior::MaskDisk")) 37 (or (JR/case-eq jswitch "MarchingSquares::MarchingSquaresBehavior::DrawField")) 38 (or (JR/case-eq jswitch "MarchingSquares::MarchingSquaresBehavior::UpdateHitboxes")) 39 (or (JR/case-eq jswitch "SnapToGrid::SnapObjectToVirtualGrid")) 40 (or (JR/case-eq jswitch "PrimitiveDrawing::OutlineOpacity")) 41 (or (JR/case-eq jswitch "PrimitiveDrawing::OutlineSize")) 42 (or (JR/case-eq jswitch "PrimitiveDrawing::Rectangle")) 43 (or (JR/case-eq jswitch "PrimitiveDrawing::FillOpacity")) 44 (or (JR/case-eq jswitch "PrimitiveDrawing::OutlineColor")) 45 (or (JR/case-eq jswitch "PrimitiveDrawing::FillColor")) 46 (or (JR/case-eq jswitch "PrimitiveDrawing::LineV2")) 47 (or (JR/case-eq jswitch "PrimitiveDrawing::Line")) 48 (or (JR/case-eq jswitch "PrimitiveDrawing::Circle")) 49 (or (JR/case-eq jswitch "Physics2::AddDistanceJoint")) 50 (or (JR/case-eq jswitch "Physics2::AddRevoluteJointBetweenTwoBodies")) 51 (or (JR/case-eq jswitch "Physics2::AddPrismaticJoint")) 52 (or (JR/case-eq jswitch "Physics2::AddPulleyJoint")) 53 (or (JR/case-eq jswitch "Physics2::AddGearJoint")) 54 (or (JR/case-eq jswitch "Physics2::AddWheelJoint")) 55 (or (JR/case-eq jswitch "Physics2::AddWeldJoint")) 56 (or (JR/case-eq jswitch "Physics2::AddRopeJoint")) 57 (or (JR/case-eq jswitch "Physics2::AddFrictionJoint")) 58 (or (JR/case-eq jswitch "Physics2::AddMotorJoint")) 59 (or (JR/case-eq jswitch "Physics2::AddMouseJoint")) 60 (or (JR/case-eq jswitch "Physics2::AddRevoluteJoint")) 61 (or (JR/case-eq jswitch "Physics2::SetFixedRotation")) 62 (or (JR/case-eq jswitch "Physics2::SetDynamic")) 63 (or (JR/case-eq jswitch "Physics2::SetStatic")) 64 (or (JR/case-eq jswitch "Physics2::LinearVelocityX")) 65 (or (JR/case-eq jswitch "Physics2::LinearVelocityY")) 66 (or (JR/case-eq jswitch "Physics2::LinearVelocityAngle")) 67 (or (JR/case-eq jswitch "Physics2::LinearDamping")) 68 (or (JR/case-eq jswitch "Physics2::ApplyForce")) 69 (or (JR/case-eq jswitch "Physics2::ApplyPolarImpulse")) 70 (or (JR/case-eq jswitch "Physics2::ApplyPolarForce")) 71 (or (JR/case-eq jswitch "Physics2::ApplyTorque")) 72 (or (JR/case-eq jswitch "Physics2::ApplyImpulse")) 73 (or (JR/case-eq jswitch "Physics2::ApplyImpulseTowardPosition")) 74 (or (JR/case-eq jswitch "Physics2::ApplyForceTowardPosition")) 75 (or (JR/case-eq jswitch "ActivateBehavior")) 76 (or (JR/case-eq jswitch "PanelSpriteButton::PanelSpriteButton::Activate")) 77 (or (JR/case-eq jswitch "SpriteMultitouchJoystick::SpriteMultitouchJoystick::ActivateControl")) 78 (or (JR/case-eq jswitch "SpriteMultitouchJoystick::SpriteMultitouchJoystick::TeleportAndPress")) 79 (or (JR/case-eq jswitch "TileMap::SetAnimationSpeedScale")) 80 (or (JR/case-eq jswitch "TileMap::SetDisplayMode")) 81 (or (JR/case-eq jswitch "TileMap::SetLayerIndex")) 82 (or (JR/case-eq jswitch "TileMap::SetTilemapJsonFile")) 83 (or (JR/case-eq jswitch "TopDownMovementBehavior::IgnoreDefaultControls")) 84 (or (JR/case-eq jswitch "TopDownMovementBehavior::MaxSpeed")) 85 (or (JR/case-eq jswitch "TopDownMovementBehavior::Deceleration")) 86 (or (JR/case-eq jswitch "TopDownMovementBehavior::SimulateLeftKey")) 87 (or (JR/case-eq jswitch "TopDownMovementBehavior::SimulateRightKey")) 88 (or (JR/case-eq jswitch "TopDownMovementBehavior::SimulateUpKey")) 89 (or (JR/case-eq jswitch "TopDownMovementBehavior::SimulateDownKey")) 90 (or (JR/case-eq jswitch "TopDownMovementBehavior::SimulateControl")) 91 (or (JR/case-eq jswitch "AdvancedJump::HorizontalDash::SimulateDashKey")) 92 (or (JR/case-eq jswitch "AdvancedJump::DiveDash::SimulateDiveKey")) 93 (or (JR/case-eq jswitch "HedgehogPlatformer::HedgehogCharacter::SimulateLeftKey")) 94 (or (JR/case-eq jswitch "HedgehogPlatformer::HedgehogCharacter::SimulateRightKey")) 95 (or (JR/case-eq jswitch "HedgehogPlatformer::HedgehogCharacter::SimulateJumpKey")) 96 (or (JR/case-eq jswitch "HedgehogPlatformer::HedgehogCharacterRolling::SimulateSpindashOrJumpKey")) 97 (or (JR/case-eq jswitch "PlatformBehavior::SimulateLeftKey")) 98 (or (JR/case-eq jswitch "PlatformBehavior::SimulateRightKey")) 99 (or (JR/case-eq jswitch "PlatformBehavior::SimulateUpKey")) 100 (or (JR/case-eq jswitch "PlatformBehavior::SimulateDownKey")) 101 (or (JR/case-eq jswitch "PlatformBehavior::SimulateLadderKey")) 102 (or (JR/case-eq jswitch "PlatformBehavior::SimulateJumpKey")) 103 (or (JR/case-eq jswitch "Tween::StopTween")) 104 (or (JR/case-eq jswitch "Tween::TweenBehavior::AddObjectVariableTween3")) 105 (or (JR/case-eq jswitch "Tween::TweenBehavior::AddObjectOpacityTween3")) 106 (or (JR/case-eq jswitch "Tween::TweenBehavior::AddObjectOpacityTween2")) 107 (or (JR/case-eq jswitch "Tween::AddObjectOpacityTween")) 108 (or (JR/case-eq jswitch "Tween::TweenBehavior::AddObjectScaleTween2")) 109 (or (JR/case-eq jswitch "Tween::AddObjectScaleTween")) 110 (or (JR/case-eq jswitch "Tween::AddObjectAngleTween")) 111 (or (JR/case-eq jswitch "Tween::TweenBehavior::AddObjectPositionTween2")) 112 (or (JR/case-eq jswitch "Tween::AddObjectPositionTween")) 113 (or (JR/case-eq jswitch "Tween::TweenBehavior::AddObjectPositionXTween2")) 114 (or (JR/case-eq jswitch "Tween::TweenBehavior::AddObjectPositionYTween2")) 115 (or (JR/case-eq jswitch "Tween::AddObjectPositionXTween")) 116 (or (JR/case-eq jswitch "Tween::AddObjectPositionYTween")) 117 (or (JR/case-eq jswitch "SetCenter")) 118 (or (JR/case-eq jswitch "SetCenterX")) 119 (or (JR/case-eq jswitch "SetCenterY")) 120 (or (JR/case-eq jswitch "PlatformBehavior::MaxSpeed")) 121 (or (JR/case-eq jswitch "SpineObject::SpineObject::SetAnimation")) 122 (or (JR/case-eq jswitch "ChangeAnimationSpeedScale")) 123 (or (JR/case-eq jswitch "AnimatableCapability::AnimatableBehavior::SetSpeedScale")) 124 (or (JR/case-eq jswitch "Show")) 125 (or (JR/case-eq jswitch "Hide")) 126 (or (JR/case-eq jswitch "PauseAnimation")) 127 (or (JR/case-eq jswitch "AnimatableCapability::AnimatableBehavior::PauseAnimation")) 128 (or (JR/case-eq jswitch "PlayAnimation")) 129 (or (JR/case-eq jswitch "AnimatableCapability::AnimatableBehavior::PlayAnimation")) 130 (or (JR/case-eq jswitch "ChangeSprite")) 131 (or (JR/case-eq jswitch "ChangeAnimation")) 132 (or (JR/case-eq jswitch "AnimatableCapability::AnimatableBehavior::SetIndex")) 133 (or (JR/case-eq jswitch "AnimatableCapability::AnimatableBehavior::SetName")) 134 (or (JR/case-eq jswitch "SetAnimationName")) 135 (or (JR/case-eq jswitch "TextContainerCapability::TextContainerBehavior::SetValue")) 136 (or (JR/case-eq jswitch "TextInput::TextInputObject::Focus")) 137 (or (JR/case-eq jswitch "TextInput::TextInputObject::SetText")) 138 (or (JR/case-eq jswitch "TextObject::String")) 139 (or (JR/case-eq jswitch "PlatformBehavior::JumpSpeed")) 140 (or (JR/case-eq jswitch "PlatformBehavior::Gravity")) 141 (or (JR/case-eq jswitch "PlatformBehavior::MaxFallingSpeed")) 142 (or (JR/case-eq jswitch "PlatformBehavior::JumpSustainTime")) 143 (or (JR/case-eq jswitch "PlatformerTrajectory::PlatformerEvaluator::SetJumpHeight")) 144 (or (JR/case-eq jswitch "PlatformerTrajectory::PlatformerEvaluator::DrawJump")) 145 (or (JR/case-eq jswitch "PrimitiveDrawing::Drawer::ClearShapes")) 146 (or (JR/case-eq jswitch "PlatformBehavior::SetCanJump")) 147 (or (JR/case-eq jswitch "PlatformBehavior::SimulateControl")) 148 (or (JR/case-eq jswitch "ChangeLayer")) 149 (or (JR/case-eq jswitch "SetXY")) 150 (or (JR/case-eq jswitch "MettreXY")) 151 (or (JR/case-eq jswitch "SetX")) 152 (or (JR/case-eq jswitch "SetY")) 153 (or (JR/case-eq jswitch "MettreX")) 154 (or (JR/case-eq jswitch "MettreY")) 155 (or (JR/case-eq jswitch "VideoAction::Play")) 156 (or (JR/case-eq jswitch "VideoAction::Pause")) 157 (or (JR/case-eq jswitch "VideoAction::Mute")) 158 (or (JR/case-eq jswitch "VideoAction::Loop")) 159 (or (JR/case-eq jswitch "VideoAction::SetVolume")) 160 (or (JR/case-eq jswitch "VideoAction::SetTime")) 161 (or (JR/case-eq jswitch "ModVarObjet")) 162 (or (JR/case-eq jswitch "SetNumberObjectVariable")) 163 (or (JR/case-eq jswitch "Bounce::Bounce::BounceOff")) 164 (or (JR/case-eq jswitch "Bounce::Bounce::BounceOffHorizontally")) 165 (or (JR/case-eq jswitch "Bounce::Bounce::BounceOffVertically")) 166 (or (JR/case-eq jswitch "PanelSpriteContinuousBar::PanelSpriteContinuousBar::SetMaxValue")) 167 (or (JR/case-eq jswitch "PanelSpriteContinuousBar::PanelSpriteContinuousBar::SetValue")) 168 (or (JR/case-eq jswitch "ResourceBar::ResourceBar::SetValue")) 169 (or (JR/case-eq jswitch "AbilityBar::AbilityBar::AddAbility")) 170 (or (JR/case-eq jswitch "AbilityBar::AbilityBar::SetLocked")) 171 (or (JR/case-eq jswitch "AbilityBar::AbilityBar::SetHighlighted")) 172 (or (JR/case-eq jswitch "AbilityBar::AbilityBar::ResetAllCooldowns")) 173 (or (JR/case-eq jswitch "ScoreCounter::ScoreCounter::SetScore")) 174 (or (JR/case-eq jswitch "PanelSpriteButton::PanelSpriteButton::SetLabelText")) 175 (or (JR/case-eq jswitch "TextObject::Text::SetFontSize")) 176 (or (JR/case-eq jswitch "TextObject::Scale")) 177 (or (JR/case-eq jswitch "TextObject::WrappingWidth")) 178 (or (JR/case-eq jswitch "BBText::SetWrappingWidth")) 179 (or (JR/case-eq jswitch "BBText::SetColor")) 180 (or (JR/case-eq jswitch "OrbitingObjects::OrbitingObjectEmitter::SetRadiusX")) 181 (or (JR/case-eq jswitch "OrbitingObjects::OrbitingObjectEmitter::SetRadiusY")) 182 (or (JR/case-eq jswitch "OrbitingObjects::OrbitingObjectEmitter::SetQuantity")) 183 (or (JR/case-eq jswitch "OrbitingObjects::OrbitingObjectEmitter::SetOrbitAngularSpeed")) 184 (or (JR/case-eq jswitch "OrbitingObjects::OrbitingObjectEmitter::SetSpiningSpeed")) 185 (or (JR/case-eq jswitch "OrbitingObjects::OrbitingObjectEmitter::AnimateOrbitingObjects")) 186 (or (JR/case-eq jswitch "ScalableCapability::ScalableBehavior::SetY")) 187 (or (JR/case-eq jswitch "ChangeScaleHeight")) 188 (or (JR/case-eq jswitch "ScalableCapability::ScalableBehavior::SetX")) 189 (or (JR/case-eq jswitch "ChangeScaleWidth")) 190 (or (JR/case-eq jswitch "ChangeScale")) 191 (or (JR/case-eq jswitch "LevelSelector::LevelSelector::SetUnlockedLevelCount")) 192 (or (JR/case-eq jswitch "LevelSelector::LevelSelector::SetStarsFromArray")) 193 (or (JR/case-eq jswitch "LevelSelector::LevelSelector::GoToPageOfLevel")) 194 (or (JR/case-eq jswitch "SetZOrder")) 195 (or (JR/case-eq jswitch "ChangePlan")) 196 (or (JR/case-eq jswitch "Health::Health::Hit")) 197 (or (JR/case-eq jswitch "Health::Health::SetHealth")) 198 (or (JR/case-eq jswitch "Turret::Turret::MoveClockwise")) 199 (or (JR/case-eq jswitch "Turret::Turret::MoveCounterClockwise")) 200 (or (JR/case-eq jswitch "Turret::Turret::MoveToward")) 201 (or (JR/case-eq jswitch "Turret::Turret::SetAimingAngleToward")) 202 (or (JR/case-eq jswitch "Turret::Turret::SetAimingAngle")) 203 (or (JR/case-eq jswitch "PutAroundObject")) 204 (or (JR/case-eq jswitch "PutAroundPosition")) 205 (or (JR/case-eq jswitch "MagneticEffect::MagneticEffect::StopAttraction")) 206 (or (JR/case-eq jswitch "MagneticEffect::MagneticEffect::Attraction")) 207 (or (JR/case-eq jswitch "RectangleMovement::RectangleMovement::ToogleClockwise")) 208 (or (JR/case-eq jswitch "RectangleMovement::RectangleMovement::TeleportToCorner")) 209 (or (JR/case-eq jswitch "RectangleMovement::RectangleMovement::SetLeft")) 210 (or (JR/case-eq jswitch "RectangleMovement::RectangleMovement::SetRight")) 211 (or (JR/case-eq jswitch "RectangleMovement::RectangleMovement::SetTop")) 212 (or (JR/case-eq jswitch "RectangleMovement::RectangleMovement::SetBottom")) 213 (or (JR/case-eq jswitch "RectangleMovement::RectangleMovement::SetHorizontalEdgeDuration")) 214 (or (JR/case-eq jswitch "RectangleMovement::RectangleMovement::SetVerticalEdgeDuration")) 215 (or (JR/case-eq jswitch "CurvedMovement::SpeedPathMovement::SetPath")) 216 (or (JR/case-eq jswitch "CurvedMovement::SpeedPathMovement::SetPositionOnPath")) 217 (or (JR/case-eq jswitch "CurvedMovement::SpeedPathMovement::AccelarateAt")) 218 (or (JR/case-eq jswitch "TourneVers")) 219 (or (JR/case-eq jswitch "AddForceTowardObject")) 220 (or (JR/case-eq jswitch "AddForceVers")) 221 (or (JR/case-eq jswitch "AddForceAL")) 222 (or (JR/case-eq jswitch "AddForceXY")) 223 (or (JR/case-eq jswitch "Delete")) 224 (or (JR/case-eq jswitch "PauseObjectTimer")) 225 (or (JR/case-eq jswitch "UnPauseObjectTimer")) 226 (or (JR/case-eq jswitch "RemoveObjectTimer")) 227 (or (JR/case-eq jswitch "ResetObjectTimer")) 228 (or (JR/case-eq jswitch "DrawPathfinding::DrawPathfinding::DrawPathfinding")) 229 (or (JR/case-eq jswitch "PathfindingBehavior::MaxSpeed")) 230 (or (JR/case-eq jswitch "CharacterMovement::ChooseAnimationDirection")) 231 (or (JR/case-eq jswitch "NavMeshPathfinding::MoveTo")) 232 (or (JR/case-eq jswitch "PathfindingBehavior::SetDestination")) 233 (or (JR/case-eq jswitch "MultitouchJoystick::MultitouchJoystick::ActivateJoystick")) 234 (or (JR/case-eq jswitch "RotateTowardAngle")) 235 (or (JR/case-eq jswitch "TiledUnitsBar::TiledUnitsBar::SetValue")) 236 (or (JR/case-eq jswitch "TiledSpriteObject::XOffset")) 237 (or (JR/case-eq jswitch "TiledSpriteObject::YOffset")) 238 (or (JR/case-eq jswitch "SeparateFromObjects")) 239 (or (JR/case-eq jswitch "AddForceTowardPosition")) 240 (or (JR/case-eq jswitch "TourneVersPos")) 241 (or (JR/case-eq jswitch "RotateTowardPosition")) 242 (or (JR/case-eq jswitch "SpriteToggleSwitch::SpriteToggleSwitch::SetChecked")) 243 (or (JR/case-eq jswitch "DraggablePhysics::DraggablePhysics::SetMouseButton")) 244 (or (JR/case-eq jswitch "DraggablePhysics::DraggablePhysics::ReleaseDrag")) 245 (or (JR/case-eq jswitch "DraggablePhysics::DraggablePhysics::SetMaxForce")) 246 (or (JR/case-eq jswitch "DraggablePhysics::DraggablePhysics::SetFrequency")) 247 (or (JR/case-eq jswitch "DraggablePhysics::DraggablePhysics::SetDamping")) 248 (or (JR/case-eq jswitch "FaceForward::FaceForward::SetRotationSpeed")) 249 (or (JR/case-eq jswitch "PanelSpriteSlider::PanelSpriteSlider::SetValue")) 250 (or (JR/case-eq jswitch "PanelSpriteSlider::PanelSpriteSlider::Activate")) 251 (or (JR/case-eq jswitch "Checkbox::Checkbox::SetChecked")) 252 (or (JR/case-eq jswitch "DraggableSliderControl::DraggableSliderControl::SetValue")) 253 (or (JR/case-eq jswitch "DraggableSliderControl::DraggableSliderControl::SetValueMax")) 254 (or (JR/case-eq jswitch "BitmapText::SetTint")) 255 (or (JR/case-eq jswitch "BitmapText::BitmapTextObject::SetText")) 256 (or (JR/case-eq jswitch "BehaviorRemapper::RemapForPlatformer::SetCustom")) 257 (or (JR/case-eq jswitch "Recolorizer::SpriteRecolorizer::Recolorize")) 258 (or (JR/case-eq jswitch "Recolorizer::PanelSpriteRecolorizer::Recolorize")) 259 (or (JR/case-eq jswitch "Recolorizer::TiledSpriteRecolorizer::Recolorize")) 260 (or (JR/case-eq jswitch "Recolorizer::SpriteRecolorizer::ResetColor")) 261 (or (JR/case-eq jswitch "Recolorizer::PanelSpriteRecolorizer::ResetColor")) 262 (or (JR/case-eq jswitch "Recolorizer::TiledSpriteRecolorizer::ResetColor")) 263 (or (JR/case-eq jswitch "ChangeColor")) 264 (or (JR/case-eq jswitch "ResizableCapability::ResizableBehavior::SetWidth")) 265 (or (JR/case-eq jswitch "ResizableCapability::ResizableBehavior::SetHeight")) 266 (or (JR/case-eq jswitch "TiledSpriteObject::Width")) 267 (or (JR/case-eq jswitch "OpacityCapability::OpacityBehavior::SetValue")) 268 (or (JR/case-eq jswitch "TiledSpriteObject::SetOpacity")) 269 (or (JR/case-eq jswitch "PanelSpriteButton::PanelSpriteButton::SetOpacity")) 270 (or (JR/case-eq jswitch "BitmapText::BitmapTextObject::SetOpacity")) 271 (or (JR/case-eq jswitch "Opacity")) 272 (or (JR/case-eq jswitch "ScalableCapability::ScalableBehavior::SetValue")) 273 (or (JR/case-eq jswitch "Rotate")) 274 (or (JR/case-eq jswitch "ChangeDirection")) 275 (or (JR/case-eq jswitch "SetAngle")) 276 (or (JR/case-eq jswitch "Arreter")) 277 (or (JR/case-eq jswitch "ClearForces")) 278 (or (JR/case-eq jswitch "SetStringObjectVariable")) 279 (or (JR/case-eq jswitch "CancellableDraggable::CancellableDraggable::CancelLastDragging")) 280 (or (JR/case-eq jswitch "CancellableDraggable::CancellableDraggable::CancelLastDraggingS")) 281 (or (JR/case-eq jswitch "Sticker::Sticker::Unstick")) 282 (or (JR/case-eq jswitch "Sticker::Sticker::Stick")) 283 (or (JR/case-eq jswitch "SetObjectVariableAsBoolean")) 284 (or (JR/case-eq jswitch "SetBooleanObjectVariable")) 285 (or (JR/case-eq jswitch "ToggleObjectVariableAsBoolean")) 286 (or (JR/case-eq jswitch "PushStringToObjectVariable")) 287 (or (JR/case-eq jswitch "ObjectVariableRemoveAt")) 288 (or (JR/case-eq jswitch "PushNumberToObjectVariable")) 289 :else 290)]
            (JR/catching JR/break-signal (do
            (when (<= jstart 0) (do
                (JR/invoke this :jm_setCardId_3 l_layer (GDInstruction/jm_p_1 this 1) (GDInstruction/jm_n_1 this 2))
                (JR/jbreak)))
            (when (<= jstart 1) (do
                (vreset! l_priorId (if (== (JR/alen (JR/fget l_layer :gamepadTester)) 0) 1 (JR/fget (JR/aget* (JR/fget l_layer :gamepadTester) 0) :player)))
                (vreset! l_playerId (JR/d2i (GDInstruction/jm_adjusted_2 this @l_priorId 1)))
                (JR/fset l_layer :gamepadTester (JR/afrom "Object" 1 [(GDGamepadTester/jnew_7 (JR/fget this :state) @l_playerId (JR/fget this :testerControls) (JR/fget this :testerWidth) (JR/fget this :testerHeight) (JR/fget this :testerSceneWidth) (JR/fget this :testerSceneHeight))]))
                (JR/invoke l_layer :jm_setTextGeometry_2 (JR/fget this :testerWidth) (JR/fget this :testerHeight))
                (JR/jbreak)))
            (when (<= jstart 2) (do
                (GDInstruction/jm_putBomb_1 this l_layer)
                (JR/jbreak)))
            (when (<= jstart 3) (do
                (GDInstruction/jm_bombContact_2 this l_layer true)
                (JR/jbreak)))
            (when (<= jstart 4) (do
                (GDInstruction/jm_bombContact_2 this l_layer false)
                (JR/jbreak)))
            (when (<= jstart 5) (do
                (do
                    (vreset! l_sources (JR/jvm-new java.util.ArrayList))
                    (JR/invoke this :jm_collect_2 (GDInstruction/jm_p_1 this 3) @l_sources)
                    (vreset! l_height (JR/d2i (GDInstruction/jm_n_1 this 2)))
                    (vreset! l_lower (JR/d2i (GDInstruction/jm_n_1 this 5)))
                    (vreset! l_upper (JR/d2i (GDInstruction/jm_n_1 this 6)))
                    (let [jfe_N285095 (JR/invoke @l_sources :jm_iterator_0)]
                        (JR/jwhile false false (JR/invoke jfe_N285095 :jm_hasNext_0) (vreset! l_source (JR/invoke jfe_N285095 :jm_next_0))
                        (GDInstruction/jm_moveStackRange_5 (JR/invoke (JR/fget this :state) :jm_stack_1 l_layer) @l_height (JR/invoke (JR/fget this :state) :jm_stack_1 @l_source) @l_lower @l_upper)))
                    (JR/jbreak))))
            (when (<= jstart 6) (do
                (vreset! l_additions (JR/jvm-new java.util.ArrayList))
                (JR/invoke this :jm_collect_2 (GDInstruction/jm_p_1 this 2) @l_additions)
                (if (and (JR/fget this :newestStackMember) (> (JR/invoke @l_additions :jm_size_0) 1))
                    (do
                    (JR/invoke (JR/invoke @l_additions :jm_subList_2 0 (unchecked-int (unchecked-subtract (JR/invoke @l_additions :jm_size_0) 1))) :jm_clear_0)))
                (vreset! l_stack (JR/invoke (JR/fget this :state) :jm_stack_1 l_layer))
                (let [jfe_N285562 (JR/invoke @l_additions :jm_iterator_0)]
                    (JR/jwhile false false (JR/invoke jfe_N285562 :jm_hasNext_0) (vreset! l_addition (JR/invoke jfe_N285562 :jm_next_0))
                    (if (not (JR/invoke @l_stack :jm_contains_1 @l_addition))
                        (do
                        (JR/invoke @l_stack :jm_add_1 @l_addition)))))
                (JR/jbreak)))
            (when (<= jstart 7) (do
                (vreset! l_removals (JR/jvm-new java.util.ArrayList))
                (JR/invoke this :jm_collect_2 (GDInstruction/jm_p_1 this 2) @l_removals)
                (JR/invoke (JR/invoke (JR/fget this :state) :jm_stack_1 l_layer) :jm_removeAll_1 @l_removals)
                (JR/jbreak)))
            (when (<= jstart 8) (do
                (JR/invoke (JR/invoke (JR/fget this :state) :jm_stack_1 l_layer) :jm_clear_0)
                (JR/jbreak)))
            (when (<= jstart 9) (do
                (do
                    (vreset! l_cards (JR/invoke (JR/fget this :state) :jm_stack_1 l_layer))
                    (do (vreset! l_i (unchecked-int (unchecked-subtract (JR/invoke @l_cards :jm_size_0) 1)))
                        (JR/jfor false false (> @l_i 0) (do (JR/vinc l_i -1 :int false))
                        (vreset! l_otherIndex (JR/d2i (* (java.lang.Math/random) (double (JR/c2i (unchecked-int (unchecked-add @l_i 1)))))))
                        (vreset! l_card (JR/invoke @l_cards :jm_get_1 @l_i))
                        (JR/invoke @l_cards :jm_set_2 @l_i (JR/invoke @l_cards :jm_get_1 @l_otherIndex))
                        (JR/invoke @l_cards :jm_set_2 @l_otherIndex @l_card)))
                    (JR/jbreak))))
            (when (<= jstart 10) (do
                (JR/fset (JR/fget l_layer :gdObject) :scaleX (- (JR/fget (JR/fget l_layer :gdObject) :scaleX)))
                (JR/jbreak)))
            (when (<= jstart 11) (do
                (JR/invoke (JR/fget this :state) :jm_flip_2 l_layer (or (JR/sequals "yes" (GDInstruction/jm_p_1 this 2)) (JR/sequals "true" (GDInstruction/jm_p_1 this 2))))
                (JR/jbreak)))
            (when (<= jstart 12) (do
                (vreset! l_owner (JR/invoke (JR/fget this :state) :jm_spawner_1 l_layer))
                (JR/fset @l_owner :capacity (JR/d2i (GDInstruction/jm_adjusted_2 this (JR/fget @l_owner :capacity) 2)))
                (JR/jbreak)))
            (when (<= jstart 13) (do
                (JR/fset (JR/invoke (JR/fget this :state) :jm_spawner_1 l_layer) :period (max 0 (GDInstruction/jm_n_1 this 2)))
                (JR/jbreak)))
            (when (<= jstart 14) (do
                (JR/invoke (JR/invoke (JR/fget this :state) :jm_spawner_1 l_layer) :jm_spawn_3 (JR/fget this :state) l_layer (JR/aget* (JR/fget this :spawnTarget) 0))
                (JR/jbreak)))
            (when (<= jstart 15) (do
                (vreset! l_legacyFlip (or (or (JR/sequals "yes" (GDInstruction/jm_p_1 this 1)) (JR/sequals "oui" (GDInstruction/jm_p_1 this 1))) (java.lang.Boolean/parseBoolean (GDInstruction/jm_p_1 this 1))))
                (JR/fset (JR/fget l_layer :gdObject) :scaleX (* (abs (JR/fget (JR/fget l_layer :gdObject) :scaleX)) (if @l_legacyFlip (unchecked-int (unchecked-negate (JR/c2i 1))) 1)))
                (JR/jbreak)))
            (when (<= jstart 17) (do
                (vreset! l_flip (or (or (JR/sequals "yes" (GDInstruction/jm_p_1 this 2)) (JR/sequals "oui" (GDInstruction/jm_p_1 this 2))) (java.lang.Boolean/parseBoolean (GDInstruction/jm_p_1 this 2))))
                (if (JR/invoke (JR/fget this :type) :jm_endsWith_1 "FlipY")
                    (do
                    (JR/fset (JR/fget l_layer :gdObject) :scaleY (* (abs (JR/fget (JR/fget l_layer :gdObject) :scaleY)) (if @l_flip (unchecked-int (unchecked-negate (JR/c2i 1))) 1))))
                    (do
                    (JR/fset (JR/fget l_layer :gdObject) :scaleX (* (abs (JR/fget (JR/fget l_layer :gdObject) :scaleX)) (if @l_flip (unchecked-int (unchecked-negate (JR/c2i 1))) 1)))))
                (JR/jbreak)))
            (when (<= jstart 18) (do
                (JR/invoke (JR/fget l_layer :field) :jm_clear_0)
                (JR/jbreak)))
            (when (<= jstart 19) (do
                (JR/invoke (JR/fget l_layer :field) :jm_setCellSize_2 (GDInstruction/jm_n_1 this 2) (JR/invoke (JR/fget l_layer :field) :jm_cellHeight_0))
                (JR/jbreak)))
            (when (<= jstart 20) (do
                (JR/invoke (JR/fget l_layer :field) :jm_setCellSize_2 (JR/invoke (JR/fget l_layer :field) :jm_cellWidth_0) (GDInstruction/jm_n_1 this 2))
                (JR/jbreak)))
            (when (<= jstart 21) (do
                (JR/invoke (JR/fget l_layer :field) :jm_setFillOutside_1 (GDInstruction/jm_copySetting_1 this 2))
                (JR/jbreak)))
            (when (<= jstart 22) (do
                (JR/invoke (JR/fget l_layer :field) :jm_setThreshold_1 (GDInstruction/jm_n_1 this 2))
                (JR/jbreak)))
            (when (<= jstart 23) (do
                (do
                    (vreset! l_fields (JR/jvm-new java.util.ArrayList))
                    (JR/invoke this :jm_collect_2 (GDInstruction/jm_p_1 this 2) @l_fields)
                    (vreset! l_operation (GDInstruction/jm_s_1 this 4))
                    (let [jfe_N288176 (JR/invoke @l_fields :jm_iterator_0)]
                        (JR/jwhile false false (JR/invoke jfe_N288176 :jm_hasNext_0) (vreset! l_field (JR/invoke jfe_N288176 :jm_next_0))
                        (if (not (JR/invoke @l_field :jm_isDestroyed_0))
                            (do
                            (JR/invoke (JR/fget l_layer :field) :jm_merge_2 (JR/fget @l_field :field) @l_operation)))))
                    (JR/jbreak))))
            (when (<= jstart 24) (do
                (JR/invoke (JR/fget l_layer :field) :jm_transform_2 (GDInstruction/jm_n_1 this 2) (GDInstruction/jm_n_1 this 3))
                (JR/jbreak)))
            (when (<= jstart 26) (do
                (JR/invoke (JR/fget l_layer :field) :jm_flood_6 (GDInstruction/jm_n_1 this 2) (GDInstruction/jm_n_1 this 3) (GDInstruction/jm_n_1 this 4) (GDInstruction/jm_n_1 this 5) (if (JR/invoke (GDInstruction/jm_p_1 this 6) :jm_isEmpty_0) 0 (GDInstruction/jm_n_1 this 6)) (JR/invoke (JR/fget this :type) :jm_endsWith_1 "::UpsidedownFloodFrom"))
                (JR/jbreak)))
            (when (<= jstart 27) (do
                (JR/invoke (JR/fget l_layer :field) :jm_initializeTerritory_1 19)
                (JR/jbreak)))
            (when (<= jstart 28) (do
                (do
                    (if (not (JR/invoke (JR/fget (JR/fget this :state) :fieldPaths) :jm_containsKey_1 l_layer))
                        (do
                        (JR/jbreak)))
                    (vreset! l_fields (JR/jvm-new java.util.ArrayList))
                    (JR/invoke this :jm_collect_2 (GDInstruction/jm_p_1 this 2) @l_fields)
                    (let [jfe_N288851 (JR/invoke @l_fields :jm_iterator_0)]
                        (JR/jwhile false false (JR/invoke jfe_N288851 :jm_hasNext_0) (vreset! l_field (JR/invoke jfe_N288851 :jm_next_0))
                        (if (not (JR/invoke @l_field :jm_isDestroyed_0))
                            (do
                            (JR/invoke (JR/invoke (JR/fget (JR/fget this :state) :fieldPaths) :jm_get_1 l_layer) :jm_deposit_1 (JR/fget @l_field :field))))))
                    (JR/jbreak))))
            (when (<= jstart 30) (do
                (do
                    (if (not (JR/invoke (JR/fget (JR/fget this :state) :fieldPaths) :jm_containsKey_1 l_layer))
                        (do
                        (JR/jbreak)))
                    (vreset! l_path (JR/invoke (JR/fget (JR/fget this :state) :fieldPaths) :jm_get_1 l_layer))
                    (vreset! l_cursorX (JR/invoke this :jm_number_1 "CursorX()"))
                    (vreset! l_cursorY (JR/invoke this :jm_number_1 "CursorY()"))
                    (JR/invoke @l_path :jm_reset_3 (and (JR/invoke (JR/fget this :type) :jm_endsWith_1 "::Reset") (JR/invoke (JR/fget this :state) :jm_pointerDown_1 "Left")) @l_cursorX @l_cursorY)
                    (JR/invoke @l_path :jm_display_3 l_layer @l_cursorX @l_cursorY)
                    (JR/jbreak))))
            (when (<= jstart 31) (do
                (JR/invoke (JR/fget this :state) :jm_setSwitch_2 l_layer (not (JR/invoke (JR/fget this :state) :jm_checked_1 l_layer)))
                (JR/jbreak)))
            (when (<= jstart 32) (do
                (JR/invoke (JR/fget l_layer :field) :jm_clamp_2 (GDInstruction/jm_n_1 this 2) (GDInstruction/jm_n_1 this 3))
                (JR/jbreak)))
            (when (<= jstart 33) (do
                (JR/invoke (JR/fget l_layer :field) :jm_setGridValue_3 (JR/d2i (GDInstruction/jm_n_1 this 2)) (JR/d2i (GDInstruction/jm_n_1 this 3)) (GDInstruction/jm_n_1 this 4))
                (JR/jbreak)))
            (when (<= jstart 34) (do
                (JR/invoke (JR/fget l_layer :field) :jm_hill_7 (GDInstruction/jm_n_1 this 2) (GDInstruction/jm_n_1 this 3) (GDInstruction/jm_n_1 this 4) (GDInstruction/jm_n_1 this 5) (GDInstruction/jm_n_1 this 6) (GDInstruction/jm_n_1 this 7) (GDInstruction/jm_s_1 this 8))
                (JR/jbreak)))
            (when (<= jstart 35) (do
                (JR/invoke (JR/fget l_layer :field) :jm_stroke_7 (GDInstruction/jm_n_1 this 2) (GDInstruction/jm_n_1 this 3) (GDInstruction/jm_n_1 this 4) (GDInstruction/jm_n_1 this 5) (GDInstruction/jm_n_1 this 6) (GDInstruction/jm_n_1 this 7) false)
                (JR/jbreak)))
            (when (<= jstart 37) (do
                (vreset! l_diskX (GDInstruction/jm_n_1 this 2))
                (vreset! l_diskY (GDInstruction/jm_n_1 this 3))
                (JR/invoke (JR/fget l_layer :field) :jm_stroke_8 @l_diskX @l_diskY @l_diskX @l_diskY (GDInstruction/jm_n_1 this 4) (GDInstruction/jm_n_1 this 5) (JR/invoke (JR/fget this :type) :jm_endsWith_1 "MaskDisk") (and (JR/invoke (JR/fget this :type) :jm_endsWith_1 "AddDisk") (JR/sequals "Addition" (GDInstruction/jm_s_1 this 6))))
                (JR/jbreak)))
            (when (<= jstart 38) (do
                (JR/invoke (JR/fget l_layer :field) :jm_draw_0)
                (JR/jbreak)))
            (when (<= jstart 39) (do
                (JR/invoke (JR/fget l_layer :field) :jm_updateHitboxes_0)
                (JR/jbreak)))
            (when (<= jstart 40) (do
                (do
                    (vreset! l_cellWidth (GDInstruction/jm_n_1 this 2))
                    (vreset! l_cellHeight (GDInstruction/jm_n_1 this 3))
                    (if (or (<= @l_cellWidth 0.0) (<= @l_cellHeight 0.0))
                        (do
                        (JR/jbreak)))
                    (vreset! l_offsetX (GDInstruction/jm_n_1 this 4))
                    (vreset! l_offsetY (GDInstruction/jm_n_1 this 5))
                    (vreset! l_x (JR/i32 (java.lang.Math/round (double (JR/add (* @l_cellWidth (java.lang.Math/floor (double (JR/add (/ (double (- (double (JR/c2i (JR/invoke (JR/fget l_layer :gdObject) :jm_X_0))) @l_offsetX)) @l_cellWidth) 0.5)))) @l_offsetX)))))
                    (vreset! l_y (JR/i32 (java.lang.Math/round (double (JR/add (* @l_cellHeight (java.lang.Math/floor (double (JR/add (/ (double (- (double (JR/c2i (JR/invoke (JR/fget l_layer :gdObject) :jm_Y_0))) @l_offsetY)) @l_cellHeight) 0.5)))) @l_offsetY)))))
                    (JR/invoke l_layer :jm_setPosition_3 @l_x @l_y (JR/invoke l_layer :jm_getZP_0))
                    (JR/invoke l_layer :jm_updateGDObject_1 0)
                    (JR/jbreak))))
            (when (<= jstart 41) (do
                (if (JR/instance-of (JR/fget l_layer :primitiveDrawing) 'GDPrimitiveDrawing)
                    (do
                    (vreset! l_outline (JR/fget l_layer :primitiveDrawing))
                    (JR/fset @l_outline :outlineOpacity (max 0 (min 255 (JR/d2i (GDInstruction/jm_adjusted_2 this (JR/fget @l_outline :outlineOpacity) 1)))))))
                (JR/jbreak)))
            (when (<= jstart 42) (do
                (if (and (JR/fget this :drawingStyle) (JR/instance-of (JR/fget l_layer :primitiveDrawing) 'GDPrimitiveDrawing))
                    (do
                    (vreset! l_outlines (JR/fget l_layer :primitiveDrawing))
                    (JR/fset @l_outlines :outlineSize (max 0 (JR/d2i (GDInstruction/jm_adjusted_2 this (JR/fget @l_outlines :outlineSize) 1))))
                    (JR/jbreak)))
                (JR/fset (JR/invoke l_layer :jm_control_0) :thickness (max 0 (JR/i32 (java.lang.Math/round (double (GDInstruction/jm_adjusted_2 this (JR/fget (JR/invoke l_layer :jm_control_0) :thickness) 1))))))
                (JR/jbreak)))
            (when (<= jstart 43) (do
                (if (and (JR/fget this :drawingStyle) (JR/instance-of (JR/fget l_layer :primitiveDrawing) 'GDPrimitiveDrawing))
                    (do
                    (vreset! l_rectangles (JR/fget l_layer :primitiveDrawing))
                    (vreset! l_ox (if (JR/fget @l_rectangles :absolute) (JR/invoke l_layer :jm_getXP_0) 0))
                    (vreset! l_oy (if (JR/fget @l_rectangles :absolute) (JR/invoke l_layer :jm_getYP_0) 0))
                    (JR/invoke @l_rectangles :jm_rectangle_4 (unchecked-int (unchecked-subtract (JR/d2i (GDInstruction/jm_n_1 this 1)) @l_ox)) (unchecked-int (unchecked-subtract (JR/d2i (GDInstruction/jm_n_1 this 2)) @l_oy)) (unchecked-int (unchecked-subtract (JR/d2i (GDInstruction/jm_n_1 this 3)) @l_ox)) (unchecked-int (unchecked-subtract (JR/d2i (GDInstruction/jm_n_1 this 4)) @l_oy)))
                    (JR/jbreak)))
                (JR/invoke (JR/fget this :state) :jm_addViewControl_1 l_layer)
                (vreset! l_absolute (and (JR/instance-of (JR/fget l_layer :primitiveDrawing) 'GDPrimitiveDrawing) (JR/fget (JR/fget l_layer :primitiveDrawing) :absolute)))
                (vreset! l_shiftX (if @l_absolute (JR/invoke l_layer :jm_getXP_0) 0))
                (vreset! l_shiftY (if @l_absolute (JR/invoke l_layer :jm_getYP_0) 0))
                (JR/invoke (JR/invoke l_layer :jm_control_0) :jm_rectangle_5 (unchecked-int (unchecked-subtract (JR/d2i (GDInstruction/jm_n_1 this 1)) @l_shiftX)) (unchecked-int (unchecked-subtract (JR/d2i (GDInstruction/jm_n_1 this 2)) @l_shiftY)) (unchecked-int (unchecked-subtract (JR/d2i (GDInstruction/jm_n_1 this 3)) @l_shiftX)) (unchecked-int (unchecked-subtract (JR/d2i (GDInstruction/jm_n_1 this 4)) @l_shiftY)) (JR/fget (JR/invoke l_layer :jm_control_0) :outline))
                (JR/jbreak)))
            (when (<= jstart 44) (do
                (if (not (JR/eq (JR/fget l_layer :field) (JR/sget 'GDMarchingField "EMPTY")))
                    (do
                    (JR/invoke (JR/fget l_layer :field) :jm_setFillOpacity_1 (JR/d2i (GDInstruction/jm_adjusted_2 this (JR/invoke (JR/fget l_layer :field) :jm_fillOpacity_0) 1)))))
                (if (JR/instance-of (JR/fget l_layer :primitiveDrawing) 'GDPrimitiveDrawing)
                    (do
                    (vreset! l_painter (JR/fget l_layer :primitiveDrawing))
                    (JR/fset @l_painter :fillOpacity (max 0 (min 255 (JR/d2i (GDInstruction/jm_adjusted_2 this (JR/fget @l_painter :fillOpacity) 1)))))))
                (JR/jbreak)))
            (when (<= jstart 49) (do
                (if (and (not (JR/eq (JR/fget l_layer :field) (JR/sget 'GDMarchingField "EMPTY"))) (JR/sequals (JR/fget this :type) "PrimitiveDrawing::FillColor"))
                    (do
                    (JR/invoke (JR/fget l_layer :field) :jm_setFillColor_1 (JR/scall 'GDRichText :jm_rgb_1 (GDInstruction/jm_s_1 this 1)))
                    (JR/jbreak)))
                (if (JR/instance-of (JR/fget l_layer :primitiveDrawing) 'GDPrimitiveDrawing)
                    (do
                    (vreset! l_drawing (JR/fget l_layer :primitiveDrawing))
                    (if (JR/invoke (JR/fget this :type) :jm_endsWith_1 "Color")
                        (do
                        (vreset! l_rgb (GDInstruction/jm_s_1 this 1))
                        (JR/invoke @l_drawing :jm_color_2 (JR/invoke (JR/fget this :type) :jm_endsWith_1 "FillColor") (if (JR/sequals ";;" @l_rgb) 0 (JR/scall 'GDRichText :jm_rgb_1 @l_rgb))))
                        (do
                        (vreset! l_originX (if (JR/fget @l_drawing :absolute) (JR/invoke l_layer :jm_getXP_0) 0))
                        (vreset! l_originY (if (JR/fget @l_drawing :absolute) (JR/invoke l_layer :jm_getYP_0) 0))
                        (vreset! l_circle (JR/invoke (JR/fget this :type) :jm_endsWith_1 "Circle"))
                        (JR/invoke @l_drawing :jm_draw_6 @l_circle (unchecked-int (unchecked-subtract (JR/i32 (java.lang.Math/round (double (GDInstruction/jm_n_1 this 1)))) @l_originX)) (unchecked-int (unchecked-subtract (JR/i32 (java.lang.Math/round (double (GDInstruction/jm_n_1 this 2)))) @l_originY)) (if @l_circle 0 (unchecked-int (unchecked-subtract (JR/i32 (java.lang.Math/round (double (GDInstruction/jm_n_1 this 3)))) @l_originX))) (if @l_circle 0 (unchecked-int (unchecked-subtract (JR/i32 (java.lang.Math/round (double (GDInstruction/jm_n_1 this 4)))) @l_originY))) (JR/i32 (java.lang.Math/round (double (GDInstruction/jm_n_1 this (if @l_circle 3 5))))))))))
                (JR/jbreak)))
            (when (<= jstart 59) (do
                (vreset! l_jointId 0)
                (if (JR/sequals "Physics2::AddGearJoint" (JR/fget this :type))
                    (do
                    (vreset! l_jointId (JR/invoke (JR/invoke (JR/fget this :state) :jm_physics_0) :jm_gear_1 this)))
                    (do
                    (vreset! l_partners (JR/jvm-new java.util.ArrayList))
                    (JR/invoke this :jm_collect_2 (GDInstruction/jm_p_1 this (if (JR/sequals "Physics2::AddMotorJoint" (JR/fget this :type)) 2 4)) @l_partners)
                    (if (JR/invoke @l_partners :jm_isEmpty_0)
                        (do
                        (JR/jbreak)))
                    (vreset! l_jointId (JR/invoke (JR/invoke (JR/fget this :state) :jm_physics_0) :jm_connect_4 (JR/fget this :type) l_layer (JR/invoke this :jm_sourceLayer_1 @l_partners) this))))
                (vreset! l_output (GDInstruction/jm_p_1 this (unchecked-int (unchecked-subtract (JR/alen (JR/fget this :parameters)) 1))))
                (if (and (> @l_jointId 0) (not (JR/invoke @l_output :jm_isEmpty_0)))
                    (do
                    (JR/invoke (JR/fget this :variables) :jm_set_3 (JR/fget this :scene) @l_output @l_jointId)))
                (JR/jbreak)))
            (when (<= jstart 60) (do
                (vreset! l_handle (JR/invoke (JR/invoke (JR/fget this :state) :jm_physics_0) :jm_mouse_6 l_layer (GDInstruction/jm_n_1 this 2) (GDInstruction/jm_n_1 this 3) (if (JR/invoke (GDInstruction/jm_p_1 this 4) :jm_isEmpty_0) 500 (GDInstruction/jm_n_1 this 4)) (if (JR/invoke (GDInstruction/jm_p_1 this 5) :jm_isEmpty_0) 10 (GDInstruction/jm_n_1 this 5)) (if (JR/invoke (GDInstruction/jm_p_1 this 6) :jm_isEmpty_0) 1 (GDInstruction/jm_n_1 this 6))))
                (if (not (JR/invoke (GDInstruction/jm_p_1 this 7) :jm_isEmpty_0))
                    (do
                    (JR/invoke (JR/fget this :variables) :jm_set_3 (JR/fget this :scene) (GDInstruction/jm_p_1 this 7) @l_handle)))
                (JR/jbreak)))
            (when (<= jstart 61) (do
                (if (not (JR/invoke (JR/invoke (JR/fget this :state) :jm_physics_0) :jm_ready_0))
                    (do
                    (JR/invoke (JR/fget this :state) :jm_afterSeconds_2 0 (let [ jthis (JR/anon java.lang.Runnable this {
                        :jm_run_0 (fn [jthis] (let [ l_error (volatile! nil)]
                            (try (do
                                (JR/invoke (JR/enclosing jthis 'GDInstruction) :jm_execute_0))
                                (catch Throwable jt (let [je (JR/caught jt)] (cond
                                    (JR/instance-of je java.lang.Exception) (do (vreset! l_error je)
                                (JR/jthrow (JR/jvm-new java.lang.IllegalStateException @l_error))) :else (throw jt)))))))} [])] jthis))
                    (JR/jbreak)))
                (vreset! l_joint (JR/invoke (JR/invoke (JR/fget this :state) :jm_physics_0) :jm_pivot_10 l_layer (GDInstruction/jm_n_1 this 2) (GDInstruction/jm_n_1 this 3) (JR/sequals "yes" (GDInstruction/jm_p_1 this 4)) (GDInstruction/jm_n_1 this 5) (GDInstruction/jm_n_1 this 6) (GDInstruction/jm_n_1 this 7) (JR/sequals "yes" (GDInstruction/jm_p_1 this 8)) (GDInstruction/jm_n_1 this 9) (GDInstruction/jm_n_1 this 10)))
                (if (not (JR/invoke (GDInstruction/jm_p_1 this 11) :jm_isEmpty_0))
                    (do
                    (JR/invoke (JR/fget this :variables) :jm_set_3 (JR/fget this :scene) (GDInstruction/jm_p_1 this 11) @l_joint)))
                (JR/jbreak)))
            (when (<= jstart 62) (do
                (JR/invoke (JR/invoke (JR/fget this :state) :jm_physics_0) :jm_fixedRotation_2 l_layer (or (JR/sequals "yes" (GDInstruction/jm_p_1 this 2)) (java.lang.Boolean/parseBoolean (GDInstruction/jm_p_1 this 2))))
                (JR/jbreak)))
            (when (<= jstart 63) (do
                (JR/invoke (JR/invoke (JR/fget this :state) :jm_physics_0) :jm_dynamic_1 l_layer)
                (JR/jbreak)))
            (when (<= jstart 64) (do
                (JR/invoke (JR/invoke (JR/fget this :state) :jm_physics_0) :jm_stationaryMode_1 l_layer)
                (JR/jbreak)))
            (when (<= jstart 66) (do
                (vreset! l_physics (JR/invoke (JR/fget this :state) :jm_physics_0))
                (vreset! l_velocityX (JR/invoke (JR/fget this :type) :jm_endsWith_1 "X"))
                (vreset! l_v (GDInstruction/jm_speedValue_2 this (JR/invoke @l_physics :jm_velocity_2 l_layer @l_velocityX) 2))
                (JR/invoke @l_physics :jm_velocity_3 l_layer (if @l_velocityX @l_v (JR/invoke @l_physics :jm_velocity_2 l_layer true)) (if @l_velocityX (JR/invoke @l_physics :jm_velocity_2 l_layer false) @l_v))
                (JR/jbreak)))
            (when (<= jstart 67) (do
                (vreset! l_radians (java.lang.Math/toRadians (double (GDInstruction/jm_n_1 this 2))))
                (vreset! l_velocity (GDInstruction/jm_n_1 this 3))
                (JR/invoke (JR/invoke (JR/fget this :state) :jm_physics_0) :jm_velocity_3 l_layer (* @l_velocity (java.lang.Math/cos (double @l_radians))) (* @l_velocity (java.lang.Math/sin (double @l_radians))))
                (JR/jbreak)))
            (when (<= jstart 68) (do
                (JR/invoke (JR/invoke (JR/fget this :state) :jm_physics_0) :jm_damping_2 l_layer (GDInstruction/jm_speedValue_2 this (JR/invoke (JR/invoke (JR/fget this :state) :jm_physics_0) :jm_damping_1 l_layer) 2))
                (JR/jbreak)))
            (when (<= jstart 69) (do
                (JR/invoke (JR/invoke (JR/fget this :state) :jm_physics_0) :jm_forceAt_5 l_layer (GDInstruction/jm_n_1 this 2) (GDInstruction/jm_n_1 this 3) (GDInstruction/jm_n_1 this 4) (GDInstruction/jm_n_1 this 5))
                (JR/jbreak)))
            (when (<= jstart 71) (do
                (vreset! l_forceAngleRadians (java.lang.Math/toRadians (double (GDInstruction/jm_n_1 this 2))))
                (vreset! l_magnitude (GDInstruction/jm_n_1 this 3))
                (if (JR/sequals (JR/fget this :type) "Physics2::ApplyPolarImpulse")
                    (do
                    (JR/invoke (JR/invoke (JR/fget this :state) :jm_physics_0) :jm_impulseAt_5 l_layer (* (java.lang.Math/cos (double @l_forceAngleRadians)) @l_magnitude) (* (java.lang.Math/sin (double @l_forceAngleRadians)) @l_magnitude) (GDInstruction/jm_n_1 this 4) (GDInstruction/jm_n_1 this 5)))
                    (do
                    (JR/invoke (JR/invoke (JR/fget this :state) :jm_physics_0) :jm_forceAt_5 l_layer (* (java.lang.Math/cos (double @l_forceAngleRadians)) @l_magnitude) (* (java.lang.Math/sin (double @l_forceAngleRadians)) @l_magnitude) (GDInstruction/jm_n_1 this 4) (GDInstruction/jm_n_1 this 5))))
                (JR/jbreak)))
            (when (<= jstart 72) (do
                (JR/invoke (JR/invoke (JR/fget this :state) :jm_physics_0) :jm_torque_2 l_layer (GDInstruction/jm_n_1 this 2))
                (JR/jbreak)))
            (when (<= jstart 73) (do
                (JR/invoke (JR/invoke (JR/fget this :state) :jm_physics_0) :jm_impulseAt_5 l_layer (GDInstruction/jm_n_1 this 2) (GDInstruction/jm_n_1 this 3) (GDInstruction/jm_n_1 this 4) (GDInstruction/jm_n_1 this 5))
                (JR/jbreak)))
            (when (<= jstart 74) (do
                (JR/invoke (JR/invoke (JR/fget this :state) :jm_physics_0) :jm_impulseToward_6 l_layer (GDInstruction/jm_n_1 this 2) (GDInstruction/jm_n_1 this 3) (GDInstruction/jm_n_1 this 4) (GDInstruction/jm_n_1 this 5) (GDInstruction/jm_n_1 this 6))
                (JR/jbreak)))
            (when (<= jstart 75) (do
                (JR/invoke (JR/invoke (JR/fget this :state) :jm_physics_0) :jm_force_6 l_layer (GDInstruction/jm_n_1 this 2) (GDInstruction/jm_n_1 this 3) (GDInstruction/jm_n_1 this 4) (GDInstruction/jm_n_1 this 5) (GDInstruction/jm_n_1 this 6))
                (JR/jbreak)))
            (when (<= jstart 76) (do
                (vreset! l_enabled (or (or (JR/sequals "yes" (GDInstruction/jm_p_1 this 2)) (JR/sequals "oui" (GDInstruction/jm_p_1 this 2))) (java.lang.Boolean/parseBoolean (GDInstruction/jm_p_1 this 2))))
                (if (JR/sequals "PlatformerObject" (GDInstruction/jm_p_1 this 1))
                    (do
                    (JR/invoke (JR/fget (JR/fget this :state) :platforms) :jm_active_2 l_layer @l_enabled))
                    (do
                    (JR/invoke (JR/fget this :state) :jm_enableBehavior_3 l_layer (GDInstruction/jm_p_1 this 1) @l_enabled)))
                (JR/jbreak)))
            (when (<= jstart 77) (do
                (JR/invoke (JR/fget this :state) :jm_enableBehavior_3 l_layer "ButtonFSM" (or (or (JR/sequals "yes" (GDInstruction/jm_p_1 this 1)) (JR/sequals "oui" (GDInstruction/jm_p_1 this 1))) (java.lang.Boolean/parseBoolean (GDInstruction/jm_p_1 this 1))))
                (JR/jbreak)))
            (when (<= jstart 78) (do
                (JR/invoke (JR/fget this :state) :jm_enableBehavior_3 l_layer "Joystick" (or (JR/sequals "yes" (GDInstruction/jm_p_1 this 1)) (java.lang.Boolean/parseBoolean (GDInstruction/jm_p_1 this 1))))
                (JR/jbreak)))
            (when (<= jstart 79) (do
                (if (and (JR/instance-of (JR/fget l_layer :gdObject) 'SoftJoystickInterface) (> (JR/invoke (JR/fget this :state) :jm_startedTouches_0) 0))
                    (do
                    (vreset! l_id (JR/invoke (JR/fget this :state) :jm_startedId_1 0))
                    (JR/invoke (JR/fget l_layer :gdObject) :jm_setId_1 @l_id)
                    (JR/invoke l_layer :jm_setPosition_3 (- (JR/invoke (JR/fget this :state) :jm_touchCoordinate_2 @l_id true) (JR/div (JR/fget (JR/fget l_layer :gdObject) :width) 2)) (- (JR/invoke (JR/fget this :state) :jm_touchCoordinate_2 @l_id false) (JR/div (JR/fget (JR/fget l_layer :gdObject) :height) 2)) (JR/invoke l_layer :jm_getZP_0))
                    (JR/invoke l_layer :jm_updateGDObject_1 0)
                    (JR/invoke (JR/fget this :state) :jm_enableBehavior_3 l_layer "Joystick" true)))
                (JR/jbreak)))
            (when (<= jstart 80) (do
                (JR/fset (JR/fget l_layer :tiledScene) :speed (GDInstruction/jm_adjusted_2 this (JR/fget (JR/fget l_layer :tiledScene) :speed) 1))
                (JR/jbreak)))
            (when (<= jstart 81) (do
                (JR/fset (JR/fget l_layer :tiledScene) :mode (GDInstruction/jm_s_1 this 1))
                (JR/jbreak)))
            (when (<= jstart 82) (do
                (JR/fset (JR/fget l_layer :tiledScene) :index (JR/d2i (GDInstruction/jm_adjusted_2 this (JR/fget (JR/fget l_layer :tiledScene) :index) 1)))
                (JR/jbreak)))
            (when (<= jstart 83) (do
                (JR/fset (JR/fget l_layer :tiledScene) :file (GDInstruction/jm_p_1 this 1))
                (JR/jbreak)))
            (when (<= jstart 84) (do
                (JR/invoke (JR/fget (JR/fget this :state) :topDown) :jm_ignoreDefaultControls_2 l_layer (or (JR/sequals "yes" (GDInstruction/jm_p_1 this 2)) (JR/invoke "true" :jm_equalsIgnoreCase_1 (GDInstruction/jm_p_1 this 2))))
                (JR/jbreak)))
            (when (<= jstart 86) (do
                (vreset! l_speedSetting (JR/invoke (JR/fget this :type) :jm_endsWith_1 "::MaxSpeed"))
                (vreset! l_motionSetting (JR/invoke (JR/fget (JR/fget this :state) :topDown) :jm_setting_3 l_layer @l_speedSetting (JR/fget this :initialMotionSetting)))
                (JR/invoke (JR/fget (JR/fget this :state) :topDown) :jm_configure_3 l_layer @l_speedSetting (GDInstruction/jm_adjusted_2 this @l_motionSetting 2))
                (JR/jbreak)))
            (when (<= jstart 87) (do
                (JR/invoke (JR/fget (JR/fget this :state) :topDown) :jm_control_2 l_layer "Left")
                (JR/jbreak)))
            (when (<= jstart 88) (do
                (JR/invoke (JR/fget (JR/fget this :state) :topDown) :jm_control_2 l_layer "Right")
                (JR/jbreak)))
            (when (<= jstart 89) (do
                (JR/invoke (JR/fget (JR/fget this :state) :topDown) :jm_control_2 l_layer "Up")
                (JR/jbreak)))
            (when (<= jstart 90) (do
                (JR/invoke (JR/fget (JR/fget this :state) :topDown) :jm_control_2 l_layer "Down")
                (JR/jbreak)))
            (when (<= jstart 91) (do
                (JR/invoke (JR/fget (JR/fget this :state) :topDown) :jm_control_2 l_layer (GDInstruction/jm_s_1 this 2))
                (JR/jbreak)))
            (when (<= jstart 92) (do
                (if (JR/invoke (JR/fget this :state) :jm_enabled_2 l_layer (GDInstruction/jm_p_1 this 1))
                    (do
                    (JR/invoke (JR/fget (JR/fget this :state) :platforms) :jm_dash_1 l_layer)))
                (JR/jbreak)))
            (when (<= jstart 93) (do
                (if (JR/invoke (JR/fget this :state) :jm_enabled_2 l_layer (GDInstruction/jm_p_1 this 1))
                    (do
                    (JR/invoke (JR/fget (JR/fget this :state) :platforms) :jm_dive_1 l_layer)))
                (JR/jbreak)))
            (when (<= jstart 94) (do
                (JR/invoke (JR/fget (JR/fget this :state) :hedgehog) :jm_control_2 l_layer "Left")
                (JR/jbreak)))
            (when (<= jstart 95) (do
                (JR/invoke (JR/fget (JR/fget this :state) :hedgehog) :jm_control_2 l_layer "Right")
                (JR/jbreak)))
            (when (<= jstart 97) (do
                (JR/invoke (JR/fget (JR/fget this :state) :hedgehog) :jm_control_2 l_layer "Jump")
                (JR/jbreak)))
            (when (<= jstart 98) (do
                (JR/invoke (JR/fget (JR/fget this :state) :platforms) :jm_control_2 l_layer "Left")
                (JR/jbreak)))
            (when (<= jstart 99) (do
                (JR/invoke (JR/fget (JR/fget this :state) :platforms) :jm_control_2 l_layer "Right")
                (JR/jbreak)))
            (when (<= jstart 100) (do
                (JR/invoke (JR/fget (JR/fget this :state) :platforms) :jm_control_2 l_layer "Up")
                (JR/jbreak)))
            (when (<= jstart 101) (do
                (JR/invoke (JR/fget (JR/fget this :state) :platforms) :jm_control_2 l_layer "Down")
                (JR/jbreak)))
            (when (<= jstart 102) (do
                (JR/invoke (JR/fget (JR/fget this :state) :platforms) :jm_control_2 l_layer "Ladder")
                (JR/jbreak)))
            (when (<= jstart 103) (do
                (JR/invoke (JR/fget (JR/fget this :state) :platforms) :jm_control_2 l_layer "Jump")
                (JR/jbreak)))
            (when (<= jstart 104) (do
                (JR/invoke (JR/fget (JR/fget this :state) :tweens) :jm_stop_3 l_layer (GDInstruction/jm_s_1 this 2) (or (JR/sequals "yes" (GDInstruction/jm_p_1 this 3)) (java.lang.Boolean/parseBoolean (GDInstruction/jm_p_1 this 3))))
                (JR/jbreak)))
            (when (<= jstart 105) (do
                (JR/invoke (JR/fget (JR/fget this :state) :tweens) :jm_startVariable_9 l_layer (GDInstruction/jm_s_1 this 2) (JR/invoke this :jm_structurePath_1 (GDInstruction/jm_p_1 this 3)) (JR/fget this :variables) (GDInstruction/jm_n_1 this 4) (GDInstruction/jm_s_1 this 5) (JR/invoke (JR/fget this :state) :jm_sceneTime_0) (JR/d2l (* 1000.0 (GDInstruction/jm_n_1 this 6))) (or (JR/sequals "yes" (GDInstruction/jm_p_1 this 7)) (java.lang.Boolean/parseBoolean (GDInstruction/jm_p_1 this 7))))
                (JR/jbreak)))
            (when (<= jstart 106) (do
                (JR/invoke (JR/fget (JR/fget this :state) :tweens) :jm_startOpacity_7 l_layer (GDInstruction/jm_s_1 this 3) (GDInstruction/jm_n_1 this 4) (GDInstruction/jm_s_1 this 5) (JR/invoke (JR/fget this :state) :jm_sceneTime_0) (JR/d2l (* 1000.0 (GDInstruction/jm_n_1 this 6))) (or (JR/sequals "yes" (GDInstruction/jm_p_1 this 7)) (java.lang.Boolean/parseBoolean (GDInstruction/jm_p_1 this 7))))
                (JR/jbreak)))
            (when (<= jstart 108) (do
                (JR/invoke (JR/fget (JR/fget this :state) :tweens) :jm_startOpacity_7 l_layer (GDInstruction/jm_s_1 this 2) (GDInstruction/jm_n_1 this 3) (GDInstruction/jm_s_1 this 4) (JR/invoke (JR/fget this :state) :jm_sceneTime_0) (JR/d2l (* (GDInstruction/jm_n_1 this 5) (double (JR/c2i (if (JR/invoke (JR/fget this :type) :jm_endsWith_1 "Tween2") 1000 1))))) (or (or (JR/sequals "yes" (GDInstruction/jm_p_1 this 6)) (JR/sequals "oui" (GDInstruction/jm_p_1 this 6))) (java.lang.Boolean/parseBoolean (GDInstruction/jm_p_1 this 6))))
                (JR/jbreak)))
            (when (<= jstart 110) (do
                (JR/invoke (JR/fget (JR/fget this :state) :tweens) :jm_startScale_8 l_layer (GDInstruction/jm_s_1 this 2) (GDInstruction/jm_n_1 this 3) (GDInstruction/jm_n_1 this 4) (GDInstruction/jm_s_1 this 5) (JR/invoke (JR/fget this :state) :jm_sceneTime_0) (java.lang.Math/round (double (* (GDInstruction/jm_n_1 this 6) (double (JR/c2i (if (JR/invoke (JR/fget this :type) :jm_endsWith_1 "Tween2") 1000 1)))))) (or (or (JR/sequals "yes" (GDInstruction/jm_p_1 this 7)) (JR/sequals "oui" (GDInstruction/jm_p_1 this 7))) (java.lang.Boolean/parseBoolean (GDInstruction/jm_p_1 this 7))))
                (JR/jbreak)))
            (when (<= jstart 111) (do
                (JR/invoke (JR/fget (JR/fget this :state) :tweens) :jm_startAngle_7 l_layer (GDInstruction/jm_s_1 this 2) (GDInstruction/jm_n_1 this 3) (GDInstruction/jm_s_1 this 4) (JR/invoke (JR/fget this :state) :jm_sceneTime_0) (JR/d2l (GDInstruction/jm_n_1 this 5)) (or (JR/sequals "yes" (GDInstruction/jm_p_1 this 6)) (JR/sequals "oui" (GDInstruction/jm_p_1 this 6))))
                (JR/jbreak)))
            (when (<= jstart 113) (do
                (JR/invoke (JR/fget (JR/fget this :state) :tweens) :jm_startPosition_8 l_layer (GDInstruction/jm_s_1 this 2) (GDInstruction/jm_n_1 this 3) (GDInstruction/jm_n_1 this 4) (GDInstruction/jm_s_1 this 5) (JR/invoke (JR/fget this :state) :jm_sceneTime_0) (JR/d2l (* (GDInstruction/jm_n_1 this 6) (double (JR/c2i (if (JR/invoke (JR/fget this :type) :jm_endsWith_1 "Tween2") 1000 1))))) (or (JR/sequals "yes" (GDInstruction/jm_p_1 this 7)) (JR/sequals "oui" (GDInstruction/jm_p_1 this 7))))
                (JR/jbreak)))
            (when (<= jstart 115) (do
                (JR/invoke (JR/fget (JR/fget this :state) :tweens) :jm_start_8 l_layer (GDInstruction/jm_s_1 this 2) (JR/invoke (JR/fget this :type) :jm_endsWith_1 "XTween2") (GDInstruction/jm_n_1 this 3) (GDInstruction/jm_s_1 this 4) (JR/invoke (JR/fget this :state) :jm_sceneTime_0) (JR/d2l (* (GDInstruction/jm_n_1 this 5) 1000.0)) (or (or (JR/sequals "yes" (GDInstruction/jm_p_1 this 6)) (JR/sequals "oui" (GDInstruction/jm_p_1 this 6))) (java.lang.Boolean/parseBoolean (GDInstruction/jm_p_1 this 6))))
                (JR/jbreak)))
            (when (<= jstart 117) (do
                (JR/invoke (JR/fget (JR/fget this :state) :tweens) :jm_start_8 l_layer (GDInstruction/jm_s_1 this 2) (JR/invoke (JR/fget this :type) :jm_endsWith_1 "XTween") (GDInstruction/jm_n_1 this 3) (GDInstruction/jm_s_1 this 4) (JR/invoke (JR/fget this :state) :jm_sceneTime_0) (JR/d2l (GDInstruction/jm_n_1 this 5)) (or (JR/sequals "yes" (GDInstruction/jm_p_1 this 6)) (JR/sequals "oui" (GDInstruction/jm_p_1 this 6))))
                (JR/jbreak)))
            (when (<= jstart 120) (do
                (vreset! l_x (if (JR/sequals (JR/fget this :type) "SetCenterY") (JR/invoke l_layer :jm_getXP_0) (GDInstruction/jm_centerPosition_3 this (JR/invoke l_layer :jm_getXP_0) (JR/fget (JR/fget l_layer :gdObject) :width) 1)))
                (vreset! l_y (if (JR/sequals (JR/fget this :type) "SetCenterX") (JR/invoke l_layer :jm_getYP_0) (GDInstruction/jm_centerPosition_3 this (JR/invoke l_layer :jm_getYP_0) (JR/fget (JR/fget l_layer :gdObject) :height) (if (JR/sequals (JR/fget this :type) "SetCenter") 3 1))))
                (JR/invoke l_layer :jm_setPosition_3 @l_x @l_y (JR/invoke l_layer :jm_getZP_0))
                (JR/invoke l_layer :jm_updateGDObject_1 0)
                (JR/jbreak)))
            (when (<= jstart 121) (do
                (JR/invoke (JR/fget (JR/fget this :state) :platforms) :jm_setMaximumSpeed_2 l_layer (GDInstruction/jm_speedValue_2 this (JR/invoke (JR/fget (JR/fget this :state) :platforms) :jm_maximumSpeed_1 l_layer) 2))
                (JR/jbreak)))
            (when (<= jstart 122) (do
                (vreset! l_duration (JR/f32 (GDInstruction/jm_adjusted_2 this (JR/fget (JR/fget l_layer :gdObject) :animationMixingDuration) 1)))
                (if (java.lang.Float/isFinite @l_duration)
                    (do
                    (JR/fset (JR/fget l_layer :gdObject) :animationMixingDuration (max 0.0 @l_duration))))
                (JR/jbreak)))
            (when (<= jstart 124) (do
                (JR/fset (JR/fget l_layer :gdObject) :timeScale (JR/f32 (GDInstruction/jm_speedValue_2 this (JR/fget (JR/fget l_layer :gdObject) :timeScale) (if (JR/sequals "ChangeAnimationSpeedScale" (JR/fget this :type)) 1 2))))
                (JR/jbreak)))
            (when (<= jstart 126) (do
                (JR/invoke l_layer :jm_setVisible_1 (JR/sequals (JR/fget this :type) "Show"))
                (JR/jbreak)))
            (when (<= jstart 128) (do
                (JR/invoke l_layer :jm_pauseAnimation_0)
                (JR/jbreak)))
            (when (<= jstart 130) (do
                (JR/fset l_layer :animationPaused false)
                (JR/jbreak)))
            (when (<= jstart 131) (do
                (JR/invoke l_layer :jm_changeFrame_1 (JR/d2i (GDInstruction/jm_n_1 this 2)))
                (JR/jbreak)))
            (when (<= jstart 133) (do
                (vreset! l_animationOperand (if (JR/sequals "ChangeAnimation" (JR/fget this :type)) 2 3))
                (if (and (JR/sequals "=" (GDInstruction/jm_p_1 this (unchecked-int (unchecked-subtract @l_animationOperand 1)))) (JR/invoke (GDInstruction/jm_p_1 this @l_animationOperand) :jm_startsWith_1 "\""))
                    (do
                    (if (JR/invoke (JR/fget l_layer :gdObject) :jm_setAnimation_1 (JR/invoke (JR/fget l_layer :gdObject) :jm_getAnimation_1 (GDInstruction/jm_s_1 this @l_animationOperand)))
                        (do
                        (JR/invoke l_layer :jm_resetAnimation_0)))
                    (JR/jbreak)))
                (vreset! l_oldAnimation (JR/fget (JR/fget l_layer :gdObject) :animation))
                (vreset! l_change (JR/d2i (GDInstruction/jm_n_1 this @l_animationOperand)))
                (vreset! l_nextAnimation 0)
                (let [jswitch (GDInstruction/jm_p_1 this (unchecked-int (unchecked-subtract @l_animationOperand 1)))]
                    (cond
                    (or (JR/case-eq jswitch "+")) (do
                        (vreset! l_nextAnimation (unchecked-int (unchecked-add @l_oldAnimation @l_change)))
                        nil)
                    (or (JR/case-eq jswitch "-")) (do
                        (vreset! l_nextAnimation (unchecked-int (unchecked-subtract @l_oldAnimation @l_change)))
                        nil)
                    (or (JR/case-eq jswitch "*")) (do
                        (vreset! l_nextAnimation (unchecked-int (unchecked-multiply @l_oldAnimation @l_change)))
                        nil)
                    (or (JR/case-eq jswitch "/")) (do
                        (if (== @l_change 0)
                            (do
                            (JR/jreturn)))
                        (vreset! l_nextAnimation (JR/idiv @l_oldAnimation @l_change))
                        nil)
                    :else (do
                        (vreset! l_nextAnimation @l_change))))
                (if (JR/invoke (JR/fget l_layer :gdObject) :jm_setAnimationByIndex_1 @l_nextAnimation)
                    (do
                    (JR/invoke l_layer :jm_resetAnimation_0)))
                (JR/jbreak)))
            (when (<= jstart 135) (do
                (vreset! l_nameIndex (if (JR/sequals (JR/fget this :type) "SetAnimationName") 1 3))
                (if (JR/invoke (JR/fget l_layer :gdObject) :jm_setAnimation_1 (JR/invoke (JR/fget l_layer :gdObject) :jm_getAnimation_1 (GDInstruction/jm_s_1 this @l_nameIndex)))
                    (do
                    (JR/invoke l_layer :jm_resetAnimation_0)))
                (JR/jbreak)))
            (when (<= jstart 136) (do
                (JR/invoke l_layer :jm_setText_1 (GDInstruction/jm_s_1 this 3))
                (JR/jbreak)))
            (when (<= jstart 137) (do
                (JR/invoke (JR/scall 'GDTextInputFocus :jm_getInstance_0) :jm_focus_1 l_layer)
                (JR/jbreak)))
            (when (<= jstart 139) (do
                (JR/invoke l_layer :jm_setText_1 (if (JR/sequals "+" (GDInstruction/jm_p_1 this 1)) (str (JR/s (JR/invoke l_layer :jm_Text_0)) (JR/s (GDInstruction/jm_s_1 this 2))) (GDInstruction/jm_s_1 this 2)))
                (JR/jbreak)))
            (when (<= jstart 140) (do
                (JR/invoke (JR/fget (JR/fget this :state) :platforms) :jm_jumpSpeed_2 l_layer (GDInstruction/jm_adjusted_2 this (JR/invoke (JR/fget (JR/fget this :state) :platforms) :jm_jumpSpeed_1 l_layer) 2))
                (JR/jbreak)))
            (when (<= jstart 141) (do
                (JR/invoke (JR/fget (JR/fget this :state) :platforms) :jm_gravity_2 l_layer (GDInstruction/jm_adjusted_2 this (JR/invoke (JR/fget (JR/fget this :state) :platforms) :jm_gravity_1 l_layer) 2))
                (JR/jbreak)))
            (when (<= jstart 142) (do
                (JR/invoke (JR/fget (JR/fget this :state) :platforms) :jm_maxFall_2 l_layer (GDInstruction/jm_adjusted_2 this (JR/invoke (JR/fget (JR/fget this :state) :platforms) :jm_maxFall_1 l_layer) 2))
                (JR/jbreak)))
            (when (<= jstart 143) (do
                (JR/invoke (JR/fget (JR/fget this :state) :platforms) :jm_sustain_2 l_layer (GDInstruction/jm_adjusted_2 this (JR/invoke (JR/fget (JR/fget this :state) :platforms) :jm_sustain_1 l_layer) 2))
                (JR/jbreak)))
            (when (<= jstart 144) (do
                (JR/invoke (JR/fget (JR/fget this :state) :platforms) :jm_jumpHeight_2 l_layer (GDInstruction/jm_n_1 this 2))
                (JR/jbreak)))
            (when (<= jstart 145) (do
                (do
                    (vreset! l_jumpPainters (JR/jvm-new java.util.ArrayList))
                    (JR/invoke this :jm_collect_2 (GDInstruction/jm_p_1 this 2) @l_jumpPainters)
                    (let [jfe_N306592 (JR/invoke @l_jumpPainters :jm_iterator_0)]
                        (JR/jwhile false false (JR/invoke jfe_N306592 :jm_hasNext_0) (vreset! l_jumpPainter (JR/invoke jfe_N306592 :jm_next_0))
                        (if (JR/instance-of (JR/fget @l_jumpPainter :primitiveDrawing) 'GDPrimitiveDrawing)
                            (do
                            (JR/invoke (JR/fget (JR/fget this :state) :platforms) :jm_drawJump_2 l_layer (JR/fget @l_jumpPainter :primitiveDrawing))))))
                    (JR/jbreak))))
            (when (<= jstart 146) (do
                (if (JR/instance-of (JR/fget l_layer :primitiveDrawing) 'GDPrimitiveDrawing)
                    (do
                    (JR/invoke (JR/fget l_layer :primitiveDrawing) :jm_clearShapes_0)))
                (JR/jbreak)))
            (when (<= jstart 147) (do
                (JR/invoke (JR/fget (JR/fget this :state) :platforms) :jm_allowJump_1 l_layer)
                (JR/jbreak)))
            (when (<= jstart 148) (do
                (JR/invoke (JR/fget (JR/fget this :state) :platforms) :jm_control_2 l_layer (GDInstruction/jm_s_1 this 2))
                (JR/jbreak)))
            (when (<= jstart 149) (do
                (do
                    (vreset! l_destination (GDInstruction/jm_s_1 this 1))
                    (vreset! l_anyType (JR/fget l_layer :gdObject))
                    (if (JR/sequals @l_destination (JR/fget @l_anyType :gdLayerName))
                        (do
                        (JR/jbreak)))
                    (vreset! l_offset (JR/invoke (JR/fget this :state) :jm_layerDepthOffset_1 @l_destination))
                    (JR/fset @l_anyType :gdLayerName @l_destination)
                    (if (or (> @l_offset 200) (> (JR/fget @l_anyType :placementDepthBase) 200))
                        (do
                        (vreset! l_logical (unchecked-int (unchecked-subtract (JR/fget @l_anyType :zOrder) (JR/fget @l_anyType :placementDepthBase))))
                        (JR/fset @l_anyType :placementDepthBase @l_offset)
                        (JR/fset @l_anyType :zOrder (unchecked-int (unchecked-add @l_logical @l_offset)))
                        (if (not (== (JR/invoke l_layer :jm_getZP_0) (JR/fget @l_anyType :zOrder)))
                            (do
                            (JR/invoke l_layer :jm_setPosition_3 (JR/invoke l_layer :jm_getXP_0) (JR/invoke l_layer :jm_getYP_0) (JR/fget @l_anyType :zOrder))
                            (JR/invoke (JR/fget this :state) :jm_updateDepth_1 l_layer)))))
                    (JR/jbreak))))
            (when (<= jstart 151) (do
                (if (and (JR/sequals "+" (GDInstruction/jm_p_1 this 1)) (JR/sequals "+" (GDInstruction/jm_p_1 this 3)))
                    (do
                    (JR/invoke (JR/fget (JR/fget this :state) :eventForces) :jm_moveBy_4 l_layer (GDInstruction/jm_n_1 this 2) (GDInstruction/jm_n_1 this 4) (JR/fget (JR/fget (JR/fget this :util) :globalsGameTickTimeDelayHelper) :timeDelta))
                    (JR/jbreak)))
                (vreset! l_nextX (JR/d2i (* (GDInstruction/jm_n_1 this 2) (double (JR/c2i (if (JR/sequals "*" (GDInstruction/jm_p_1 this 1)) (JR/invoke (JR/fget l_layer :gdObject) :jm_X_0) 1))))))
                (vreset! l_nextY (JR/d2i (* (GDInstruction/jm_n_1 this 4) (double (JR/c2i (if (JR/sequals "*" (GDInstruction/jm_p_1 this 3)) (JR/invoke (JR/fget l_layer :gdObject) :jm_Y_0) 1))))))
                (JR/invoke (JR/fget l_layer :gdObject) :jm_setX_1 @l_nextX)
                (JR/invoke (JR/fget l_layer :gdObject) :jm_setY_1 @l_nextY)
                (JR/invoke l_layer :jm_updatePosition_0)
                (JR/jbreak)))
            (when (<= jstart 155) (do
                (vreset! l_horizontal (or (JR/sequals (JR/fget this :type) "MettreX") (JR/sequals (JR/fget this :type) "SetX")))
                (vreset! l_current (if @l_horizontal (JR/invoke (JR/fget l_layer :gdObject) :jm_X_0) (JR/invoke (JR/fget l_layer :gdObject) :jm_Y_0)))
                (vreset! l_operand (GDInstruction/jm_n_1 this 2))
                (vreset! l_result 0)
                (let [jswitch (GDInstruction/jm_p_1 this 1)]
                    (cond
                    (or (JR/case-eq jswitch "=") (JR/case-eq jswitch "")) (do
                        (vreset! l_result (JR/d2i @l_operand))
                        nil)
                    (or (JR/case-eq jswitch "+")) (do
                        (vreset! l_result (JR/d2i (JR/add (double (JR/c2i @l_current)) @l_operand)))
                        nil)
                    (or (JR/case-eq jswitch "-")) (do
                        (vreset! l_result (JR/d2i (- (double (JR/c2i @l_current)) @l_operand)))
                        nil)
                    (or (JR/case-eq jswitch "*")) (do
                        (vreset! l_result (JR/d2i (* (double (JR/c2i @l_current)) @l_operand)))
                        nil)
                    (or (JR/case-eq jswitch "/")) (do
                        (if (== @l_operand 0.0)
                            (do
                            (JR/jreturn)))
                        (vreset! l_result (JR/d2i (/ (double (double (JR/c2i @l_current))) @l_operand)))
                        nil)
                    :else (do
                        (JR/jthrow (JR/jvm-new java.lang.IllegalArgumentException (GDInstruction/jm_p_1 this 1))))))
                (if @l_horizontal
                    (do
                    (JR/invoke (JR/fget l_layer :gdObject) :jm_setX_1 @l_result))
                    (do
                    (JR/invoke (JR/fget l_layer :gdObject) :jm_setY_1 @l_result)))
                (JR/invoke l_layer :jm_updatePosition_0)
                (JR/jbreak)))
            (when (<= jstart 156) (do
                (JR/invoke (JR/fget (JR/fget l_layer :gdObject) :video) :jm_play_0)
                (JR/jbreak)))
            (when (<= jstart 157) (do
                (JR/invoke (JR/fget (JR/fget l_layer :gdObject) :video) :jm_pause_0)
                (JR/jbreak)))
            (when (<= jstart 158) (do
                (JR/invoke (JR/fget (JR/fget l_layer :gdObject) :video) :jm_mute_1 (or (JR/invoke "yes" :jm_equalsIgnoreCase_1 (GDInstruction/jm_p_1 this 1)) (JR/invoke "true" :jm_equalsIgnoreCase_1 (GDInstruction/jm_p_1 this 1))))
                (JR/jbreak)))
            (when (<= jstart 159) (do
                (JR/invoke (JR/fget (JR/fget l_layer :gdObject) :video) :jm_loop_1 (or (JR/invoke "yes" :jm_equalsIgnoreCase_1 (GDInstruction/jm_p_1 this 1)) (JR/invoke "true" :jm_equalsIgnoreCase_1 (GDInstruction/jm_p_1 this 1))))
                (JR/jbreak)))
            (when (<= jstart 160) (do
                (JR/invoke (JR/fget (JR/fget l_layer :gdObject) :video) :jm_volume_1 (GDInstruction/jm_adjusted_2 this (JR/invoke (JR/fget (JR/fget l_layer :gdObject) :video) :jm_volume_0) 1))
                (JR/jbreak)))
            (when (<= jstart 161) (do
                (JR/invoke (JR/fget (JR/fget l_layer :gdObject) :video) :jm_seek_1 (GDInstruction/jm_adjusted_2 this (JR/invoke (JR/fget (JR/fget l_layer :gdObject) :video) :jm_time_0) 1))
                (JR/jbreak)))
            (when (<= jstart 163) (do
                (vreset! l_field (if (JR/invoke (GDInstruction/jm_p_1 this 1) :jm_contains_1 "[") (JR/invoke this :jm_structurePath_1 (GDInstruction/jm_p_1 this 1)) (GDInstruction/jm_p_1 this 1)))
                (vreset! l_number (GDInstruction/jm_n_1 this 3))
                (vreset! l_priorNumber (if (or (JR/sequals "=" (GDInstruction/jm_p_1 this 2)) (not (JR/invoke (JR/fget this :variables) :jm_has_2 (JR/fget l_layer :gdObject) @l_field))) 0 (JR/invoke (JR/invoke (JR/fget this :variables) :jm_get_2 (JR/fget l_layer :gdObject) @l_field) :jm_doubleValue_0)))
                (vreset! l_updated 0.0)
                (let [jswitch (GDInstruction/jm_p_1 this 2)]
                    (cond
                    (or (JR/case-eq jswitch "+")) (do
                        (vreset! l_updated (JR/add @l_priorNumber @l_number))
                        nil)
                    (or (JR/case-eq jswitch "-")) (do
                        (vreset! l_updated (- @l_priorNumber @l_number))
                        nil)
                    (or (JR/case-eq jswitch "*")) (do
                        (vreset! l_updated (* @l_priorNumber @l_number))
                        nil)
                    (or (JR/case-eq jswitch "/")) (do
                        (if (== @l_number 0.0)
                            (do
                            (JR/jreturn)))
                        (vreset! l_updated (/ (double @l_priorNumber) @l_number))
                        nil)
                    :else (do
                        (vreset! l_updated @l_number))))
                (JR/invoke (JR/fget this :variables) :jm_set_3 (JR/fget l_layer :gdObject) @l_field @l_updated)
                (JR/jbreak)))
            (when (<= jstart 166) (do
                (GDInstruction/jm_bounce_1 this l_layer)
                (JR/jbreak)))
            (when (<= jstart 167) (do
                (JR/invoke (JR/invoke l_layer :jm_control_0) :jm_setMaximum_1 (GDInstruction/jm_adjusted_2 this (JR/invoke (JR/invoke l_layer :jm_control_0) :jm_maximum_0) 1))
                (JR/jbreak)))
            (when (<= jstart 168) (do
                (if (JR/invoke (JR/fget l_layer :viewControl) :jm_isMeter_0)
                    (do
                    (JR/invoke (JR/invoke l_layer :jm_control_0) :jm_setValue_1 (GDInstruction/jm_adjusted_2 this (JR/invoke (JR/invoke l_layer :jm_control_0) :jm_value_0) 1))
                    (JR/jbreak)))
                (JR/invoke l_layer :jm_setBarValue_1 (GDInstruction/jm_adjusted_2 this (JR/invoke l_layer :jm_barValue_0) 1))
                (JR/jbreak)))
            (when (<= jstart 169) (do
                (JR/invoke l_layer :jm_setBarValue_1 (GDInstruction/jm_adjusted_2 this (JR/invoke l_layer :jm_barValue_0) 1))
                (JR/jbreak)))
            (when (<= jstart 170) (do
                (JR/invoke (JR/fget l_layer :abilities) :jm_add_6 (GDInstruction/jm_s_1 this 1) (GDInstruction/jm_s_1 this 2) (GDInstruction/jm_s_1 this 3) (GDInstruction/jm_s_1 this 4) (GDInstruction/jm_n_1 this 5) (JR/d2i (GDInstruction/jm_n_1 this 6)))
                (JR/jbreak)))
            (when (<= jstart 171) (do
                (JR/invoke (JR/fget l_layer :abilities) :jm_lock_2 (GDInstruction/jm_s_1 this 1) (or (or (JR/sequals "yes" (GDInstruction/jm_p_1 this 2)) (JR/sequals "oui" (GDInstruction/jm_p_1 this 2))) (java.lang.Boolean/parseBoolean (GDInstruction/jm_p_1 this 2))))
                (JR/jbreak)))
            (when (<= jstart 172) (do
                (JR/invoke (JR/fget l_layer :abilities) :jm_highlight_2 (GDInstruction/jm_s_1 this 1) (or (or (JR/sequals "yes" (GDInstruction/jm_p_1 this 2)) (JR/sequals "oui" (GDInstruction/jm_p_1 this 2))) (java.lang.Boolean/parseBoolean (GDInstruction/jm_p_1 this 2))))
                (JR/jbreak)))
            (when (<= jstart 173) (do
                (JR/invoke (JR/fget l_layer :abilities) :jm_reset_0)
                (JR/jbreak)))
            (when (<= jstart 174) (do
                (JR/invoke l_layer :jm_setScore_1 (GDInstruction/jm_adjusted_2 this (JR/invoke l_layer :jm_score_0) 1))
                (JR/jbreak)))
            (when (<= jstart 175) (do
                (if (JR/invoke (JR/fget l_layer :gdObject) :jm_setAnimation_1 (JR/invoke (JR/fget l_layer :gdObject) :jm_getAnimation_1 (GDInstruction/jm_s_1 this 1)))
                    (do
                    (JR/invoke l_layer :jm_resetAnimation_0)))
                (JR/jbreak)))
            (when (<= jstart 176) (do
                (JR/fset (JR/invoke l_layer :jm_textStyle_0) :fontPixels (GDInstruction/jm_adjusted_2 this (JR/fget (JR/invoke l_layer :jm_textStyle_0) :fontPixels) 1))
                (JR/invoke (JR/invoke l_layer :jm_textStyle_0) :jm_refreshDimensions_0)
                (JR/jbreak)))
            (when (<= jstart 177) (do
                (JR/fset (JR/invoke l_layer :jm_textStyle_0) :fontScale (abs (GDInstruction/jm_adjusted_2 this (JR/fget (JR/invoke l_layer :jm_textStyle_0) :fontScale) 1)))
                (JR/invoke (JR/invoke l_layer :jm_textStyle_0) :jm_refreshDimensions_0)
                (JR/jbreak)))
            (when (<= jstart 178) (do
                (JR/fset (JR/invoke l_layer :jm_textStyle_0) :naturalWrap (GDInstruction/jm_adjusted_2 this (JR/fget (JR/invoke l_layer :jm_textStyle_0) :naturalWrap) 1))
                (JR/invoke (JR/invoke l_layer :jm_textStyle_0) :jm_refreshDimensions_0)
                (JR/jbreak)))
            (when (<= jstart 179) (do
                (JR/fset (JR/invoke l_layer :jm_textStyle_0) :wrap (max 0 (JR/d2i (GDInstruction/jm_adjusted_2 this (JR/fget (JR/invoke l_layer :jm_textStyle_0) :wrap) 1))))
                (JR/jbreak)))
            (when (<= jstart 180) (do
                (JR/fset (JR/invoke l_layer :jm_textStyle_0) :color (JR/scall 'GDRichText :jm_rgb_1 (GDInstruction/jm_s_1 this 1)))
                (JR/jbreak)))
            (when (<= jstart 186) (do
                (GDInstruction/jm_orbit_1 this l_layer)
                (JR/jbreak)))
            (when (<= jstart 188) (do
                (JR/fset (JR/fget l_layer :gdObject) :scaleY (JR/f32 (max 0 (GDInstruction/jm_adjusted_2 this (JR/fget (JR/fget l_layer :gdObject) :scaleY) (if (JR/sequals (JR/fget this :type) "ChangeScaleHeight") 1 2)))))
                (JR/invoke l_layer :jm_setScalable_0)
                (JR/invoke l_layer :jm_updateGDObject_1 0)
                (JR/invoke l_layer :jm_updateSize_0)
                (JR/jbreak)))
            (when (<= jstart 190) (do
                (JR/invoke l_layer :jm_setScaleWidth_1 (JR/f32 (max 0 (GDInstruction/jm_adjusted_2 this (JR/fget (JR/fget l_layer :gdObject) :scaleX) (if (JR/sequals (JR/fget this :type) "ChangeScaleWidth") 1 2)))))
                (JR/jbreak)))
            (when (<= jstart 191) (do
                (vreset! l_scaleValue (JR/f32 (GDInstruction/jm_n_1 this 2)))
                (JR/fset (JR/fget l_layer :gdObject) :scaleX @l_scaleValue)
                (JR/fset (JR/fget l_layer :gdObject) :scaleY @l_scaleValue)
                (JR/invoke l_layer :jm_updateSize_0)
                (JR/jbreak)))
            (when (<= jstart 192) (do
                (JR/fset (JR/fget l_layer :selector) :unlocked (JR/d2i (GDInstruction/jm_adjusted_2 this (JR/fget (JR/fget l_layer :selector) :unlocked) 1)))
                (JR/jbreak)))
            (when (<= jstart 193) (do
                (vreset! l_starPath (JR/invoke this :jm_structurePath_1 (GDInstruction/jm_p_1 this 1)))
                (vreset! l_stars (JR/invoke (JR/fget this :variables) :jm_get_2 (JR/invoke this :jm_owner_1 @l_starPath) @l_starPath))
                (if (let [ja @l_stars] (and (some? ja) (.isArray (class ja)) (not (.isPrimitive (.getComponentType (class ja))))))
                    (do
                    (JR/invoke (JR/fget l_layer :selector) :jm_setStars_1 @l_stars)))
                (JR/jbreak)))
            (when (<= jstart 194) (do
                (JR/invoke (JR/fget l_layer :selector) :jm_goToLevel_1 (JR/d2i (GDInstruction/jm_n_1 this 1)))
                (JR/jbreak)))
            (when (<= jstart 196) (do
                (vreset! l_operandZ (GDInstruction/jm_n_1 this 2))
                (JR/fset (JR/fget l_layer :gdObject) :zOrder (JR/d2i (if (JR/sequals "+" (GDInstruction/jm_p_1 this 1)) (JR/add (double (JR/c2i (JR/fget (JR/fget l_layer :gdObject) :zOrder))) @l_operandZ) (if (JR/sequals "-" (GDInstruction/jm_p_1 this 1)) (- (double (JR/c2i (JR/fget (JR/fget l_layer :gdObject) :zOrder))) @l_operandZ) @l_operandZ))))
                (if (JR/sequals "=" (GDInstruction/jm_p_1 this 1))
                    (do
                    (JR/fset (JR/fget l_layer :gdObject) :zOrder (unchecked-int (unchecked-add (JR/fget (JR/fget l_layer :gdObject) :zOrder) (JR/fget (JR/fget l_layer :gdObject) :placementDepthBase))))))
                (if (not (== (JR/invoke l_layer :jm_getZP_0) (JR/fget (JR/fget l_layer :gdObject) :zOrder)))
                    (do
                    (JR/invoke l_layer :jm_moveDXYZ_3 0 0 (unchecked-int (unchecked-subtract (JR/fget (JR/fget l_layer :gdObject) :zOrder) (JR/invoke l_layer :jm_getZP_0))))
                    (JR/invoke (JR/fget this :state) :jm_updateDepth_1 l_layer)))
                (JR/jbreak)))
            (when (<= jstart 197) (do
                (vreset! l_hitArgs (JR/afrom "Object" 1 [(JR/fget this :healthDefaults) l_layer (GDInstruction/jm_p_1 this 1) (GDInstruction/jm_n_1 this 2) (GDInstruction/jm_p_1 this 3) (GDInstruction/jm_p_1 this 4)]))
                (JR/invoke (JR/invoke (JR/fget this :behaviorExpressions) :jm_get_1 (JR/fget this :type)) :jm_processExtensionParams_4 @l_hitArgs (JR/anew "INT" 1 6) (JR/anew "LONG" 1 6) (JR/anew "FLOAT" 1 6))
                (JR/jbreak)))
            (when (<= jstart 198) (do
                (vreset! l_healthArgs (JR/afrom "Object" 1 ["" l_layer (GDInstruction/jm_p_1 this 1) (GDInstruction/jm_n_1 this 2)]))
                (JR/invoke (JR/invoke (JR/fget this :behaviorExpressions) :jm_get_1 (JR/fget this :type)) :jm_processExtensionParams_4 @l_healthArgs (JR/anew "INT" 1 4) (JR/anew "LONG" 1 4) (JR/anew "FLOAT" 1 4))
                (JR/jbreak)))
            (when (<= jstart 199) (do
                (JR/invoke (JR/invoke (JR/fget l_layer :gdObject) :jm_turret_1 (GDInstruction/jm_p_1 this 1)) :jm_moveClockwise_0)
                (JR/jbreak)))
            (when (<= jstart 200) (do
                (JR/invoke (JR/invoke (JR/fget l_layer :gdObject) :jm_turret_1 (GDInstruction/jm_p_1 this 1)) :jm_moveCounterClockwise_0)
                (JR/jbreak)))
            (when (<= jstart 201) (do
                (JR/invoke (JR/invoke (JR/fget l_layer :gdObject) :jm_turret_1 (GDInstruction/jm_p_1 this 1)) :jm_moveToward_4 (JR/fget l_layer :gdObject) (GDInstruction/jm_n_1 this 2) (GDInstruction/jm_n_1 this 3) (GDInstruction/jm_n_1 this 4))
                (JR/jbreak)))
            (when (<= jstart 202) (do
                (JR/invoke (JR/invoke (JR/fget l_layer :gdObject) :jm_turret_1 (GDInstruction/jm_p_1 this 1)) :jm_aimToward_3 l_layer (GDInstruction/jm_n_1 this 2) (GDInstruction/jm_n_1 this 3))
                (JR/jbreak)))
            (when (<= jstart 203) (do
                (JR/invoke (JR/invoke (JR/fget l_layer :gdObject) :jm_turret_1 (GDInstruction/jm_p_1 this 1)) :jm_aim_2 l_layer (GDInstruction/jm_n_1 this 2))
                (JR/jbreak)))
            (when (<= jstart 204) (do
                (do
                    (vreset! l_centers (JR/jvm-new java.util.ArrayList))
                    (JR/invoke this :jm_collect_2 (GDInstruction/jm_p_1 this 1) @l_centers)
                    (if (JR/invoke @l_centers :jm_isEmpty_0)
                        (do
                        (JR/jbreak)))
                    (vreset! l_pivot (JR/fget (JR/invoke this :jm_sourceLayer_1 @l_centers) :gdObject))
                    (vreset! l_radius (GDInstruction/jm_n_1 this 2))
                    (vreset! l_bearing (java.lang.Math/toRadians (double (GDInstruction/jm_n_1 this 3))))
                    (JR/invoke l_layer :jm_setPosition_3 (- (JR/i32 (java.lang.Math/round (double (JR/add (double (JR/c2i (JR/invoke @l_pivot :jm_CenterX_0))) (* @l_radius (java.lang.Math/cos (double @l_bearing))))))) (JR/div (JR/fget (JR/fget l_layer :gdObject) :width) 2)) (- (JR/i32 (java.lang.Math/round (double (JR/add (double (JR/c2i (JR/invoke @l_pivot :jm_CenterY_0))) (* @l_radius (java.lang.Math/sin (double @l_bearing))))))) (JR/div (JR/fget (JR/fget l_layer :gdObject) :height) 2)) (JR/invoke l_layer :jm_getZP_0))
                    (JR/invoke l_layer :jm_updateGDObject_1 0)
                    (JR/jbreak))))
            (when (<= jstart 205) (do
                (do
                    (vreset! l_radius (GDInstruction/jm_n_1 this 3))
                    (vreset! l_bearing (java.lang.Math/toRadians (double (GDInstruction/jm_n_1 this 4))))
                    (JR/invoke l_layer :jm_setPosition_3 (- (JR/i32 (java.lang.Math/round (double (JR/add (GDInstruction/jm_n_1 this 1) (* @l_radius (java.lang.Math/cos (double @l_bearing))))))) (JR/div (JR/fget (JR/fget l_layer :gdObject) :width) 2)) (- (JR/i32 (java.lang.Math/round (double (JR/add (GDInstruction/jm_n_1 this 2) (* @l_radius (java.lang.Math/sin (double @l_bearing))))))) (JR/div (JR/fget (JR/fget l_layer :gdObject) :height) 2)) (JR/invoke l_layer :jm_getZP_0))
                    (JR/invoke l_layer :jm_updateGDObject_1 0)
                    (JR/jbreak))))
            (when (<= jstart 206) (do
                (JR/invoke (JR/fget (JR/fget this :state) :attracted) :jm_remove_1 l_layer)
                (JR/jbreak)))
            (when (<= jstart 207) (do
                (vreset! l_magnets (JR/jvm-new java.util.ArrayList))
                (JR/invoke this :jm_collect_2 (GDInstruction/jm_p_1 this 2) @l_magnets)
                (if (JR/invoke @l_magnets :jm_isEmpty_0)
                    (do
                    (JR/jbreak)))
                (vreset! l_magnet (JR/invoke this :jm_sourceLayer_1 @l_magnets))
                (vreset! l_magneticX (double (JR/c2i (unchecked-int (unchecked-subtract (JR/invoke (JR/fget @l_magnet :gdObject) :jm_CenterX_0) (JR/invoke (JR/fget l_layer :gdObject) :jm_CenterX_0))))))
                (vreset! l_magneticY (double (JR/c2i (unchecked-int (unchecked-subtract (JR/invoke (JR/fget @l_magnet :gdObject) :jm_CenterY_0) (JR/invoke (JR/fget l_layer :gdObject) :jm_CenterY_0))))))
                (vreset! l_separation (java.lang.Math/hypot (double @l_magneticX) (double @l_magneticY)))
                (if (< @l_separation (GDInstruction/jm_n_1 this 3))
                    (do
                    (JR/invoke (JR/fget (JR/fget this :state) :attracted) :jm_put_2 l_layer true)))
                (if (JR/invoke (JR/fget (JR/fget this :state) :attracted) :jm_containsKey_1 l_layer)
                    (do
                    (if (or (== @l_separation 0.0) (GDInstruction/jm_intersects_2 l_layer @l_magnet))
                        (do
                        (JR/invoke (JR/fget (JR/fget this :state) :eventForces) :jm_stop_1 l_layer))
                        (do
                        (vreset! l_speed (GDInstruction/jm_n_1 this 4))
                        (if (java.lang.Double/isFinite @l_speed)
                            (do
                            (JR/invoke (JR/fget (JR/fget this :state) :eventForces) :jm_impulse_4 l_layer (java.lang.Math/toDegrees (double (java.lang.Math/atan2 (double @l_magneticY) (double @l_magneticX)))) @l_speed (JR/fget (JR/fget (JR/fget this :util) :globalsGameTickTimeDelayHelper) :timeDelta))))))
                    (if (and (and (not (JR/sequals "yes" (GDInstruction/jm_p_1 this 5))) (not (java.lang.Boolean/parseBoolean (GDInstruction/jm_p_1 this 5)))) (>= @l_separation (GDInstruction/jm_n_1 this 3)))
                        (do
                        (JR/invoke (JR/fget (JR/fget this :state) :attracted) :jm_remove_1 l_layer)))))
                (JR/jbreak)))
            (when (<= jstart 208) (do
                (JR/invoke (JR/fget l_layer :rectanglePath) :jm_toggle_0)
                (JR/jbreak)))
            (when (<= jstart 209) (do
                (JR/invoke (JR/fget l_layer :rectanglePath) :jm_corner_1 (GDInstruction/jm_s_1 this 2))
                (JR/jbreak)))
            (when (<= jstart 215) (do
                (JR/invoke (JR/fget l_layer :rectanglePath) :jm_set_2 (JR/invoke (JR/fget this :type) :jm_substring_1 (unchecked-int (unchecked-add (JR/invoke (JR/fget this :type) :jm_lastIndexOf_1 \:) 1))) (GDInstruction/jm_n_1 this 2))
                (JR/jbreak)))
            (when (<= jstart 216) (do
                (JR/invoke (JR/fget (JR/fget this :state) :curves) :jm_assign_3 l_layer (GDInstruction/jm_s_1 this 2) (or (JR/sequals "yes" (GDInstruction/jm_p_1 this 4)) (JR/sequals "true" (GDInstruction/jm_p_1 this 4))))
                (JR/jbreak)))
            (when (<= jstart 217) (do
                (JR/invoke (JR/fget (JR/fget this :state) :curves) :jm_position_2 l_layer (GDInstruction/jm_n_1 this 3))
                (JR/jbreak)))
            (when (<= jstart 218) (do
                (JR/invoke (JR/fget (JR/fget this :state) :curves) :jm_accelerate_3 l_layer (GDInstruction/jm_n_1 this 2) (GDInstruction/jm_n_1 this 3))
                (JR/jbreak)))
            (when (<= jstart 221) (do
                (vreset! l_destinations (JR/jvm-new java.util.ArrayList))
                (JR/invoke this :jm_collect_2 (GDInstruction/jm_p_1 this 1) @l_destinations)
                (if (JR/invoke @l_destinations :jm_isEmpty_0)
                    (do
                    (JR/jbreak)))
                (vreset! l_target (JR/fget (JR/invoke @l_destinations :jm_get_1 0) :gdObject))
                (vreset! l_heading (java.lang.Math/toDegrees (double (java.lang.Math/atan2 (double (unchecked-int (unchecked-subtract (JR/invoke @l_target :jm_CenterY_0) (JR/invoke (JR/fget l_layer :gdObject) :jm_CenterY_0)))) (double (unchecked-int (unchecked-subtract (JR/invoke @l_target :jm_CenterX_0) (JR/invoke (JR/fget l_layer :gdObject) :jm_CenterX_0))))))))
                (if (JR/sequals "TourneVers" (JR/fget this :type))
                    (do
                    (if (or (not (== (JR/invoke @l_target :jm_CenterX_0) (JR/invoke (JR/fget l_layer :gdObject) :jm_CenterX_0))) (not (== (JR/invoke @l_target :jm_CenterY_0) (JR/invoke (JR/fget l_layer :gdObject) :jm_CenterY_0))))
                        (do
                        (JR/invoke (JR/fget l_layer :gdObject) :jm_setAngle_2 (JR/i16 (java.lang.Math/round (double @l_heading))) l_layer)))
                    (JR/jbreak)))
                (if (== (GDInstruction/jm_n_1 this 3) 0.0)
                    (do
                    (JR/invoke (JR/fget (JR/fget this :state) :eventForces) :jm_impulse_4 l_layer @l_heading (GDInstruction/jm_n_1 this 2) (JR/fget (JR/fget (JR/fget this :util) :globalsGameTickTimeDelayHelper) :timeDelta)))
                    (if (and (JR/sequals (JR/fget this :type) "AddForceTowardObject") (JR/sequals "1" (GDInstruction/jm_p_1 this 3)))
                    (do
                    (JR/invoke (JR/fget (JR/fget this :state) :eventForces) :jm_add_3 l_layer @l_heading (GDInstruction/jm_n_1 this 2)))
                    (do
                    (JR/invoke l_layer :jm_AddForceUsingPolarCoordinates_3 @l_heading (GDInstruction/jm_n_1 this 2) (GDInstruction/jm_n_1 this 3)))))
                (JR/jbreak)))
            (when (<= jstart 222) (do
                (if (and (or (or (JR/fget this :accumulatedForce) (JR/fget this :createdOrbitTarget)) (JR/invoke (GDInstruction/jm_p_1 this 2) :jm_contains_1 ".Value(")) (not (== (GDInstruction/jm_n_1 this 3) 0.0)))
                    (do
                    (JR/invoke (JR/fget (JR/fget this :state) :eventForces) :jm_add_3 l_layer (GDInstruction/jm_n_1 this 1) (GDInstruction/jm_n_1 this 2)))
                    (if (and (== (GDInstruction/jm_n_1 this 3) 0.0) (not (JR/invoke (GDInstruction/jm_p_1 this 1) :jm_contains_1 "LinearVelocityAngle(")))
                    (do
                    (JR/invoke (JR/fget (JR/fget this :state) :eventForces) :jm_impulse_4 l_layer (GDInstruction/jm_n_1 this 1) (GDInstruction/jm_n_1 this 2) (JR/fget (JR/fget (JR/fget this :util) :globalsGameTickTimeDelayHelper) :timeDelta)))
                    (do
                    (JR/invoke l_layer :jm_AddForceUsingPolarCoordinates_3 (if (JR/invoke (GDInstruction/jm_p_1 this 1) :jm_contains_1 "LinearVelocityAngle(") (JR/invoke l_layer :jm_linearVelocityAngle_0) (GDInstruction/jm_n_1 this 1)) (GDInstruction/jm_n_1 this 2) (GDInstruction/jm_n_1 this 3)))))
                (JR/jbreak)))
            (when (<= jstart 223) (do
                (vreset! l_forceX (GDInstruction/jm_n_1 this 1))
                (vreset! l_forceY (GDInstruction/jm_n_1 this 2))
                (if (JR/sequals "1" (GDInstruction/jm_p_1 this 3))
                    (do
                    (JR/invoke (JR/fget (JR/fget this :state) :eventForces) :jm_setVelocity_3 l_layer @l_forceX @l_forceY))
                    (do
                    (JR/invoke (JR/fget (JR/fget this :state) :eventForces) :jm_impulseXY_5 l_layer @l_forceX @l_forceY (JR/fget (JR/fget (JR/fget this :util) :globalsGameTickTimeDelayHelper) :timeDelta) (JR/invoke (JR/fget this :state) :jm_frameIndex_0))))
                (JR/jbreak)))
            (when (<= jstart 224) (do
                (if (JR/fget this :unlinkOnDelete)
                    (do
                    (GDInstruction/jm_unlinkAll_1 l_layer)))
                (JR/invoke (JR/fget this :state) :jm_forgetStroke_1 l_layer)
                (JR/invoke (JR/fget (JR/fget this :state) :flock) :jm_remove_1 l_layer)
                (JR/invoke l_layer :jm_setDestroyed_1 true)
                (JR/jbreak)))
            (when (<= jstart 226) (do
                (JR/invoke (JR/fget this :state) :jm_pauseObjectTimer_3 l_layer (GDInstruction/jm_s_1 this 1) (JR/sequals "PauseObjectTimer" (JR/fget this :type)))
                (JR/jbreak)))
            (when (<= jstart 227) (do
                (JR/invoke (JR/fget this :state) :jm_removeObjectTimer_2 l_layer (GDInstruction/jm_s_1 this 1))
                (JR/jbreak)))
            (when (<= jstart 228) (do
                (JR/invoke (JR/fget this :state) :jm_resetObjectTimer_2 l_layer (GDInstruction/jm_s_1 this 1))
                (JR/jbreak)))
            (when (<= jstart 229) (do
                (JR/fset l_layer :pathOverlay (JR/fget (JR/fget this :state) :paths))
                (JR/jbreak)))
            (when (<= jstart 230) (do
                (JR/invoke (JR/fget (JR/fget this :state) :paths) :jm_setSpeedLimit_2 l_layer (GDInstruction/jm_adjusted_2 this (JR/invoke (JR/fget (JR/fget this :state) :paths) :jm_limit_1 l_layer) 2))
                (JR/jbreak)))
            (when (<= jstart 231) (do
                (vreset! l_walking (JR/invoke (JR/fget (JR/fget this :state) :topDown) :jm_moving_1 l_layer))
                (vreset! l_navigating (and (JR/invoke (JR/fget this :state) :jm_enabled_2 l_layer (GDInstruction/jm_p_1 this 2)) (> (JR/invoke (JR/fget (JR/fget this :state) :navigation) :jm_distanceSquared_1 l_layer) 9)))
                (JR/invoke (JR/fget this :state) :jm_enableBehavior_3 l_layer (GDInstruction/jm_p_1 this 4) @l_walking)
                (JR/invoke (JR/fget this :state) :jm_enableBehavior_3 l_layer (GDInstruction/jm_p_1 this 5) @l_navigating)
                (if (and (and (not @l_walking) (not @l_navigating)) (JR/invoke (JR/fget l_layer :gdObject) :jm_setAnimation_1 (JR/invoke (JR/fget l_layer :gdObject) :jm_getAnimation_1 "Idle")))
                    (do
                    (JR/invoke l_layer :jm_resetAnimation_0)))
                (JR/jbreak)))
            (when (<= jstart 232) (do
                (if (JR/invoke (JR/fget this :state) :jm_enabled_2 l_layer (GDInstruction/jm_p_1 this 1))
                    (do
                    (JR/invoke (JR/fget (JR/fget this :state) :navigation) :jm_destination_3 l_layer (JR/i32 (java.lang.Math/round (double (GDInstruction/jm_n_1 this 2)))) (JR/i32 (java.lang.Math/round (double (GDInstruction/jm_n_1 this 3)))))))
                (JR/jbreak)))
            (when (<= jstart 233) (do
                (JR/invoke (JR/fget (JR/fget this :state) :paths) :jm_destination_3 l_layer (JR/d2i (GDInstruction/jm_n_1 this 3)) (JR/d2i (GDInstruction/jm_n_1 this 4)))
                (JR/jbreak)))
            (when (<= jstart 234) (do
                (if (not (JR/invoke (JR/fget this :creationBindings) :jm_isEmpty_0))
                    (do
                    (JR/invoke (JR/fget this :state) :jm_activateJoystick_2 l_layer (JR/invoke (JR/fget this :creationBindings) :jm_get_1 0))))
                (JR/jbreak)))
            (when (<= jstart 235) (do
                (vreset! l_fromAngle (double (JR/c2i (JR/invoke (JR/fget l_layer :gdObject) :jm_Angle_0))))
                (vreset! l_angleDistance (java.lang.Math/IEEEremainder (double (- (GDInstruction/jm_n_1 this 1) @l_fromAngle)) (double 360)))
                (vreset! l_turnLimit (if (== (GDInstruction/jm_n_1 this 2) 0.0) 180 (* (abs (GDInstruction/jm_n_1 this 2)) (JR/invoke (JR/fget this :util) :jm_TimeDelta_0))))
                (JR/invoke (JR/fget l_layer :gdObject) :jm_setAngle_2 (JR/i16 (java.lang.Math/round (double (JR/add @l_fromAngle (max (- @l_turnLimit) (min @l_turnLimit @l_angleDistance)))))) l_layer)
                (JR/jbreak)))
            (when (<= jstart 236) (do
                (JR/invoke l_layer :jm_setUnits_1 (GDInstruction/jm_n_1 this 2))
                (JR/jbreak)))
            (when (<= jstart 237) (do
                (JR/fset l_layer :textureOffsetX (GDInstruction/jm_adjusted_2 this (JR/fget l_layer :textureOffsetX) 1))
                (JR/jbreak)))
            (when (<= jstart 238) (do
                (JR/fset l_layer :textureOffsetY (GDInstruction/jm_adjusted_2 this (JR/fget l_layer :textureOffsetY) 1))
                (JR/jbreak)))
            (when (<= jstart 239) (do
                (vreset! l_barriers (JR/jvm-new java.util.ArrayList))
                (JR/invoke this :jm_collect_2 (GDInstruction/jm_p_1 this 1) @l_barriers)
                (let [jfe_N321991 (JR/invoke @l_barriers :jm_iterator_0)]
                    (JR/jwhile false false (JR/invoke jfe_N321991 :jm_hasNext_0) (vreset! l_barrier (JR/invoke jfe_N321991 :jm_next_0))
                    (if (and (not (JR/eq @l_barrier l_layer)) (not (JR/invoke @l_barrier :jm_isDestroyed_0)))
                        (do
                        (if (JR/invoke (JR/fget (JR/fget this :state) :navigation) :jm_containsObstacle_1 @l_barrier)
                            (do
                            (JR/invoke (JR/fget (JR/fget this :state) :topDown) :jm_useNavigationCollision_1 l_layer))
                            (do
                            (JR/invoke (JR/fget (JR/fget this :state) :topDown) :jm_separate_2 l_layer @l_barrier)))))))
                (JR/jbreak)))
            (when (<= jstart 240) (do
                (vreset! l_aimX (- (GDInstruction/jm_n_1 this 1) (double (JR/c2i (JR/invoke (JR/fget l_layer :gdObject) :jm_CenterX_0)))))
                (vreset! l_aimY (- (GDInstruction/jm_n_1 this 2) (double (JR/c2i (JR/invoke (JR/fget l_layer :gdObject) :jm_CenterY_0)))))
                (if (or (not (== @l_aimX 0.0)) (not (== @l_aimY 0.0)))
                    (do
                    (vreset! l_targetHeading (java.lang.Math/toDegrees (double (java.lang.Math/atan2 (double @l_aimY) (double @l_aimX)))))
                    (if (JR/sequals "1" (GDInstruction/jm_p_1 this 4))
                        (do
                        (JR/invoke (JR/fget (JR/fget this :state) :eventForces) :jm_add_3 l_layer @l_targetHeading (GDInstruction/jm_n_1 this 3)))
                        (do
                        (JR/invoke (JR/fget (JR/fget this :state) :eventForces) :jm_impulse_4 l_layer @l_targetHeading (GDInstruction/jm_n_1 this 3) (JR/fget (JR/fget (JR/fget this :util) :globalsGameTickTimeDelayHelper) :timeDelta))))))
                (JR/jbreak)))
            (when (<= jstart 242) (do
                (vreset! l_dx (- (- (GDInstruction/jm_n_1 this 1) (double (JR/c2i (JR/invoke (JR/fget l_layer :gdObject) :jm_X_0)))) (* (JR/fget (JR/fget l_layer :gdObject) :width) 0.5)))
                (vreset! l_dy (- (- (GDInstruction/jm_n_1 this 2) (double (JR/c2i (JR/invoke (JR/fget l_layer :gdObject) :jm_Y_0)))) (* (JR/fget (JR/fget l_layer :gdObject) :height) 0.5)))
                (if (or (not (== @l_dx 0.0)) (not (== @l_dy 0.0)))
                    (do
                    (vreset! l_destination (java.lang.Math/toDegrees (double (java.lang.Math/atan2 (double @l_dy) (double @l_dx)))))
                    (vreset! l_speed (abs (GDInstruction/jm_n_1 this 3)))
                    (vreset! l_limit (if (== @l_speed 0.0) 180 (* @l_speed (JR/invoke (JR/fget this :util) :jm_TimeDelta_0))))
                    (vreset! l_rotation (java.lang.Math/IEEEremainder (double (- @l_destination (JR/invoke (JR/fget l_layer :gdObject) :jm_Angle_0))) (double 360)))
                    (vreset! l_angle (JR/add (JR/invoke (JR/fget l_layer :gdObject) :jm_Angle_0) (max (- @l_limit) (min @l_limit @l_rotation))))
                    (JR/invoke (JR/fget l_layer :gdObject) :jm_setAngle_2 (JR/i16 (java.lang.Math/round (double @l_angle))) l_layer)))
                (JR/jbreak)))
            (when (<= jstart 243) (do
                (vreset! l_setting (if (and (> (JR/alen (JR/fget this :parameters)) 2) (not (JR/invoke (GDInstruction/jm_p_1 this 2) :jm_isEmpty_0))) (GDInstruction/jm_p_1 this 2) (GDInstruction/jm_p_1 this 1)))
                (JR/invoke (JR/fget this :state) :jm_setSwitch_2 l_layer (or (JR/invoke "yes" :jm_equalsIgnoreCase_1 @l_setting) (java.lang.Boolean/parseBoolean @l_setting)))
                (JR/jbreak)))
            (when (<= jstart 244) (do
                (JR/invoke (JR/invoke (JR/fget this :state) :jm_physics_0) :jm_dragButton_2 l_layer (GDInstruction/jm_s_1 this 3))
                (JR/jbreak)))
            (when (<= jstart 245) (do
                (JR/invoke (JR/invoke (JR/fget this :state) :jm_physics_0) :jm_release_1 l_layer)
                (JR/jbreak)))
            (when (<= jstart 248) (do
                (JR/invoke (JR/invoke (JR/fget this :state) :jm_physics_0) :jm_dragSetting_3 l_layer (JR/invoke (JR/fget this :type) :jm_substring_1 (unchecked-int (unchecked-add (JR/invoke (JR/fget this :type) :jm_lastIndexOf_1 "::") 2))) (GDInstruction/jm_n_1 this 3))
                (JR/jbreak)))
            (when (<= jstart 249) (do
                (JR/invoke (JR/fget this :variables) :jm_set_3 (JR/fget l_layer :gdObject) (str (JR/s (str (JR/s "__behavior.") (JR/s (GDInstruction/jm_p_1 this 1)))) (JR/s ".RotationSpeed")) (GDInstruction/jm_n_1 this 2))
                (JR/jbreak)))
            (when (<= jstart 250) (do
                (JR/invoke (JR/fget (JR/fget this :state) :panelControls) :jm_set_2 l_layer (GDInstruction/jm_n_1 this 2))
                (JR/jbreak)))
            (when (<= jstart 251) (do
                (JR/invoke (JR/fget this :state) :jm_enableBehavior_3 l_layer "PanelSpriteSlider" (or (or (JR/sequals "yes" (GDInstruction/jm_p_1 this 1)) (JR/sequals "oui" (GDInstruction/jm_p_1 this 1))) (java.lang.Boolean/parseBoolean (GDInstruction/jm_p_1 this 1))))
                (JR/jbreak)))
            (when (<= jstart 252) (do
                (JR/invoke (JR/invoke l_layer :jm_control_0) :jm_setChecked_1 (GDInstruction/jm_copySetting_1 this 2))
                (JR/jbreak)))
            (when (<= jstart 253) (do
                (vreset! l_inputValue (min (GDInstruction/jm_n_1 this 2) (JR/invoke (JR/fget (JR/fget this :state) :sliderMaximum) :jm_getOrDefault_2 l_layer java.lang.Double/MAX_VALUE)))
                (JR/invoke (JR/fget (JR/fget this :state) :sliderValues) :jm_put_2 l_layer @l_inputValue)
                (if (JR/invoke (JR/fget this :state) :jm_hasViewControl_1 l_layer)
                    (do
                    (JR/invoke (JR/invoke l_layer :jm_control_0) :jm_setValue_1 @l_inputValue)))
                (JR/jbreak)))
            (when (<= jstart 254) (do
                (do
                    (vreset! l_maximum (GDInstruction/jm_n_1 this 2))
                    (JR/invoke (JR/fget (JR/fget this :state) :sliderMaximum) :jm_put_2 l_layer @l_maximum)
                    (JR/invoke (JR/fget (JR/fget this :state) :sliderValues) :jm_put_2 l_layer (min @l_maximum (JR/invoke (JR/fget (JR/fget this :state) :sliderValues) :jm_getOrDefault_2 l_layer 0.0)))
                    (if (JR/invoke (JR/fget this :state) :jm_hasViewControl_1 l_layer)
                        (do
                        (JR/invoke (JR/invoke l_layer :jm_control_0) :jm_setMaximum_1 @l_maximum)))
                    (JR/jbreak))))
            (when (<= jstart 255) (do
                (JR/invoke (JR/fget l_layer :bitmapText) :jm_setTint_1 (GDInstruction/jm_tintColor_1 (GDInstruction/jm_s_1 this 1)))
                (JR/jbreak)))
            (when (<= jstart 256) (do
                (JR/invoke (JR/fget l_layer :bitmapText) :jm_setText_1 (JR/add (if (JR/sequals "+" (GDInstruction/jm_p_1 this 1)) (JR/invoke (JR/fget l_layer :bitmapText) :jm_text_0) "") (GDInstruction/jm_s_1 this 2)))
                (JR/jbreak)))
            (when (<= jstart 257) (do
                (JR/invoke (JR/fget (JR/fget this :state) :platforms) :jm_mapControls_6 l_layer (GDInstruction/jm_p_1 this 2) (GDInstruction/jm_p_1 this 3) (GDInstruction/jm_p_1 this 4) (GDInstruction/jm_p_1 this 5) (GDInstruction/jm_p_1 this 6))
                (JR/jbreak)))
            (when (<= jstart 260) (do
                (GDInstruction/jm_recolor_1 this l_layer)
                (JR/jbreak)))
            (when (<= jstart 263) (do
                (JR/fset l_layer :recolorizer (JR/sget 'GDRecolorizer "EMPTY"))
                (JR/jbreak)))
            (when (<= jstart 264) (do
                (vreset! l_tint (if (JR/invoke (GDInstruction/jm_p_1 this 1) :jm_contains_1 "RandomColor::") (bit-or (unchecked-int 0xff000000) (JR/invoke (JR/fget this :util) :jm_Random_1 (unchecked-int 0xffffff))) (GDInstruction/jm_tintColor_1 (GDInstruction/jm_s_1 this 1))))
                (JR/fset (JR/fget l_layer :gdObject) :basicColor (JR/invoke (JR/fget this :util) :jm_createTint_1 @l_tint))
                (JR/invoke l_layer :jm_setBasicColor_1 (JR/fget (JR/fget l_layer :gdObject) :basicColor))
                (JR/jbreak)))
            (when (<= jstart 266) (do
                (vreset! l_changeWidth (JR/invoke (JR/fget this :type) :jm_endsWith_1 "::SetWidth"))
                (vreset! l_dimension (max 0 (JR/i32 (java.lang.Math/round (double (GDInstruction/jm_adjusted_2 this (if @l_changeWidth (JR/fget (JR/fget l_layer :gdObject) :width) (JR/fget (JR/fget l_layer :gdObject) :height)) 2))))))
                (JR/invoke (JR/fget l_layer :gdObject) :jm_updateSize_2 (if @l_changeWidth @l_dimension (JR/fget (JR/fget l_layer :gdObject) :width)) (if @l_changeWidth (JR/fget (JR/fget l_layer :gdObject) :height) @l_dimension))
                (JR/invoke l_layer :jm_updateSize_0)
                (JR/jbreak)))
            (when (<= jstart 267) (do
                (JR/invoke (JR/fget l_layer :gdObject) :jm_updateSize_2 (max 0 (JR/i32 (java.lang.Math/round (double (GDInstruction/jm_adjusted_2 this (JR/fget (JR/fget l_layer :gdObject) :width) 1))))) (JR/fget (JR/fget l_layer :gdObject) :height))
                (JR/invoke l_layer :jm_updateSize_0)
                (JR/jbreak)))
            (when (<= jstart 272) (do
                (vreset! l_operatorIndex (if (JR/sequals (JR/fget this :type) "OpacityCapability::OpacityBehavior::SetValue") 2 1))
                (vreset! l_value (GDInstruction/jm_n_1 this (unchecked-int (unchecked-add @l_operatorIndex 1))))
                (vreset! l_opacity 0.0)
                (let [jswitch (GDInstruction/jm_p_1 this @l_operatorIndex)]
                    (cond
                    (or (JR/case-eq jswitch "+")) (do
                        (vreset! l_opacity (JR/add (JR/fget (JR/fget l_layer :gdObject) :opacity) @l_value))
                        nil)
                    (or (JR/case-eq jswitch "-")) (do
                        (vreset! l_opacity (- (JR/fget (JR/fget l_layer :gdObject) :opacity) @l_value))
                        nil)
                    (or (JR/case-eq jswitch "*")) (do
                        (vreset! l_opacity (* (JR/fget (JR/fget l_layer :gdObject) :opacity) @l_value))
                        nil)
                    (or (JR/case-eq jswitch "/")) (do
                        (vreset! l_opacity (if (== @l_value 0.0) (JR/fget (JR/fget l_layer :gdObject) :opacity) (/ (double (JR/fget (JR/fget l_layer :gdObject) :opacity)) @l_value)))
                        nil)
                    :else (do
                        (vreset! l_opacity @l_value))))
                (JR/fset (JR/fget l_layer :gdObject) :opacity (JR/f32 (max 0 (min 255 @l_opacity))))
                (JR/invoke l_layer :jm_updateGDObject_1 (JR/fget (JR/fget (JR/fget this :util) :globalsGameTickTimeDelayHelper) :timeDelta))
                (JR/jbreak)))
            (when (<= jstart 273) (do
                (vreset! l_scale (JR/f32 (GDInstruction/jm_adjusted_2 this (JR/fget (JR/fget l_layer :gdObject) :scaleX) 2)))
                (JR/fset (JR/fget l_layer :gdObject) :scaleX @l_scale)
                (JR/fset (JR/fget l_layer :gdObject) :scaleY @l_scale)
                (JR/invoke l_layer :jm_setScalable_0)
                (JR/invoke l_layer :jm_updateGDObject_1 (JR/fget (JR/fget (JR/fget this :util) :globalsGameTickTimeDelayHelper) :timeDelta))
                (JR/jbreak)))
            (when (<= jstart 274) (do
                (JR/invoke (JR/fget (JR/fget this :state) :eventForces) :jm_rotate_2 l_layer (* (GDInstruction/jm_n_1 this 1) (JR/invoke (JR/fget this :util) :jm_TimeDelta_0)))
                (JR/jbreak)))
            (when (<= jstart 276) (do
                (vreset! l_delta (GDInstruction/jm_n_1 this 2))
                (vreset! l_previous (JR/invoke (JR/fget l_layer :gdObject) :jm_Angle_0))
                (JR/invoke (JR/fget l_layer :gdObject) :jm_setAngle_2 (JR/i16 (JR/d2i (if (JR/sequals "+" (GDInstruction/jm_p_1 this 1)) (JR/add (double (JR/c2i @l_previous)) @l_delta) (if (JR/sequals "-" (GDInstruction/jm_p_1 this 1)) (- (double (JR/c2i @l_previous)) @l_delta) @l_delta)))) l_layer)
                (JR/jbreak)))
            (when (<= jstart 278) (do
                (JR/invoke (JR/fget (JR/fget this :state) :eventForces) :jm_stop_1 l_layer)
                (JR/jbreak)))
            (when (<= jstart 279) (do
                (vreset! l_prefix (if (and (JR/sequals "+" (GDInstruction/jm_p_1 this 2)) (JR/invoke (JR/fget this :variables) :jm_has_2 (JR/fget l_layer :gdObject) (GDInstruction/jm_p_1 this 1))) (JR/to-string-of (JR/invoke (JR/fget this :variables) :jm_get_2 (JR/fget l_layer :gdObject) (GDInstruction/jm_p_1 this 1))) ""))
                (JR/invoke (JR/fget this :variables) :jm_set_3 (JR/fget l_layer :gdObject) (GDInstruction/jm_p_1 this 1) (str (JR/s @l_prefix) (JR/s (GDInstruction/jm_s_1 this 3))))
                (JR/jbreak)))
            (when (<= jstart 281) (do
                (if (or (== (JR/invoke (JR/fget this :selection) :jm_size_0) 1) (JR/invoke (JR/fget this :state) :jm_dropped_1 l_layer))
                    (do
                    (vreset! l_milliseconds (* (GDInstruction/jm_n_1 this 2) (double (JR/c2i (if (JR/invoke (JR/fget this :type) :jm_endsWith_1 "DraggingS") 1000 1)))))
                    (JR/invoke (JR/fget this :state) :jm_cancelDrag_3 l_layer (java.lang.Math/round (double @l_milliseconds)) (GDInstruction/jm_s_1 this 3))))
                (JR/jbreak)))
            (when (<= jstart 282) (do
                (JR/invoke (JR/fget this :state) :jm_unstick_1 l_layer)
                (JR/jbreak)))
            (when (<= jstart 283) (do
                (vreset! l_bases (JR/jvm-new java.util.ArrayList))
                (JR/invoke this :jm_collect_2 (GDInstruction/jm_p_1 this 2) @l_bases)
                (if (not (JR/invoke @l_bases :jm_isEmpty_0))
                    (do
                    (vreset! l_base (JR/invoke this :jm_sourceLayer_1 @l_bases))
                    (if (and (> (JR/alen (JR/fget this :instanceFilters)) 0) (> (JR/invoke @l_bases :jm_size_0) 1))
                        (do
                        (let [jfe_N328973 (JR/invoke @l_bases :jm_iterator_0)]
                            (JR/jwhile true false (JR/invoke jfe_N328973 :jm_hasNext_0) (vreset! l_candidate (JR/invoke jfe_N328973 :jm_next_0))
                            (if (GDInstruction/jm_intersects_2 l_layer @l_candidate)
                                (do
                                (vreset! l_base @l_candidate)
                                (JR/jbreak)))))))
                    (JR/invoke (JR/fget this :state) :jm_stick_2 l_layer @l_base)))
                (JR/jbreak)))
            (when (<= jstart 285) (do
                (if (JR/invoke "Toggle" :jm_equalsIgnoreCase_1 (GDInstruction/jm_p_1 this 2))
                    (do
                    (GDInstruction/jm_toggle_2 this (JR/fget l_layer :gdObject) (GDInstruction/jm_p_1 this 1)))
                    (do
                    (JR/invoke (JR/fget this :variables) :jm_set_3 (JR/fget l_layer :gdObject) (GDInstruction/jm_p_1 this 1) (or (java.lang.Boolean/parseBoolean (GDInstruction/jm_p_1 this 2)) (JR/sequals "yes" (GDInstruction/jm_p_1 this 2))))))
                (JR/jbreak)))
            (when (<= jstart 286) (do
                (GDInstruction/jm_toggle_2 this (JR/fget l_layer :gdObject) (GDInstruction/jm_p_1 this 1))
                (JR/jbreak)))
            (when (<= jstart 287) (do
                (JR/invoke (JR/fget this :variables) :jm_pushString_3 (JR/fget l_layer :gdObject) (GDInstruction/jm_p_1 this 1) (GDInstruction/jm_s_1 this 2))
                (JR/jbreak)))
            (when (<= jstart 288) (do
                (JR/invoke (JR/fget this :variables) :jm_resize_5 (JR/fget l_layer :gdObject) (GDInstruction/jm_p_1 this 1) (JR/d2i (GDInstruction/jm_n_1 this 2)) 0 false)
                (JR/jbreak)))
            (when (<= jstart 289) (do
                (JR/invoke (JR/fget this :variables) :jm_resize_5 (JR/fget l_layer :gdObject) (GDInstruction/jm_p_1 this 1) 0 (GDInstruction/jm_n_1 this 2) true)
                (JR/jbreak)))
            (when (<= jstart 290) (do
                (vreset! l_effect (GDInstruction/jm_s_1 this 1))
                (if (not (JR/invoke (JR/fget l_layer :gdObject) :jm_hasEffect_1 @l_effect))
                    (do
                    (JR/jreturn)))
                (vreset! l_effects (JR/invoke (JR/fget this :state) :jm_effects_1 l_layer))
                (if (JR/sequals (JR/fget this :type) "EnableEffect")
                    (do
                    (JR/invoke @l_effects :jm_put_2 @l_effect (JR/s (or (JR/sequals "yes" (GDInstruction/jm_p_1 this 2)) (JR/sequals "oui" (GDInstruction/jm_p_1 this 2))))))
                    (do
                    (JR/invoke @l_effects :jm_put_2 (str (JR/s (str (JR/s @l_effect) (JR/s "/"))) (JR/s (GDInstruction/jm_s_1 this 2))) (if (JR/sequals (JR/fget this :type) "SetEffectDoubleParameter") (JR/s (GDInstruction/jm_n_1 this 3)) (GDInstruction/jm_s_1 this 3)))))
                (GDInstruction/jm_applyEffectColor_3 this l_layer @l_effect @l_effects))) nil))))))
(JR/signature 'GDInstruction :jm_change_1 "Lorg/allbinary/game/layer/GDGameLayer;" 'jm_change_1)

    
(defn jm_tintColor_1 [p_color]
  (let [this nil l_color p_color l_first (volatile! nil) l_last (volatile! nil)](JR/method
        (if (and (== (JR/slength l_color) 7) (JR/invoke l_color :jm_startsWith_1 "#"))
            (do
            (JR/jreturn (bit-or (unchecked-int 0xff000000) (java.lang.Integer/parseInt (JR/invoke l_color :jm_substring_1 1) 16)))))
        (vreset! l_first (JR/invoke l_color :jm_indexOf_1 \;))
        (vreset! l_last (JR/invoke l_color :jm_lastIndexOf_1 \;))
        (if (or (< @l_first 1) (<= @l_last @l_first))
            (do
            (JR/jthrow (JR/jvm-new java.lang.NumberFormatException l_color))))
        (JR/invoke (JR/scall 'BasicColorUtil :jm_getInstance_0) :jm_getARGB_4 255 (java.lang.Integer/parseInt (JR/invoke (JR/invoke l_color :jm_substring_2 0 @l_first) :jm_trim_0)) (java.lang.Integer/parseInt (JR/invoke (JR/invoke l_color :jm_substring_2 (unchecked-int (unchecked-add @l_first 1)) @l_last) :jm_trim_0)) (java.lang.Integer/parseInt (JR/invoke (JR/invoke l_color :jm_substring_1 (unchecked-int (unchecked-add @l_last 1))) :jm_trim_0))))))

    
(defn jm_applyEffectColor_3 [this p_layer p_effect p_effects]
  (let [ l_layer p_layer l_effect p_effect l_effects p_effects l_color (volatile! nil) l_argb (volatile! nil) l_invalidColor (volatile! nil)](JR/method
        (vreset! l_color (JR/invoke l_effects :jm_getOrDefault_2 (str (JR/s l_effect) (JR/s "/color")) ""))
        (if (JR/sequals "false" (JR/invoke l_effects :jm_get_1 l_effect))
            (do
            (if (and (JR/sequals l_effect (JR/invoke l_effects :jm_get_1 "/activeColor")) (JR/invoke (JR/fget (JR/fget this :state) :originalColors) :jm_containsKey_1 l_layer))
                (do
                (JR/fset (JR/fget l_layer :gdObject) :basicColor (JR/invoke (JR/fget (JR/fget this :state) :originalColors) :jm_remove_1 l_layer))
                (JR/invoke l_layer :jm_setBasicColor_1 (JR/fget (JR/fget l_layer :gdObject) :basicColor))
                (JR/invoke l_effects :jm_remove_1 "/activeColor")))
            (JR/jreturn)))
        (if (JR/invoke @l_color :jm_isEmpty_0)
            (do
            (JR/jreturn)))
        (vreset! l_argb 0)
        (try (do
            (vreset! l_argb (GDInstruction/jm_tintColor_1 @l_color)))
            (catch Throwable jt (let [je (JR/caught jt)] (cond
                (JR/instance-of je java.lang.NumberFormatException) (do (vreset! l_invalidColor je)
            (JR/jreturn)) :else (throw jt)))))
        (if (not (JR/invoke (JR/fget (JR/fget this :state) :originalColors) :jm_containsKey_1 l_layer))
            (do
            (JR/invoke (JR/fget (JR/fget this :state) :originalColors) :jm_put_2 l_layer (JR/fget (JR/fget l_layer :gdObject) :basicColor))))
        (JR/invoke l_effects :jm_put_2 "/activeColor" l_effect)
        (JR/fset (JR/fget l_layer :gdObject) :basicColor (JR/invoke (JR/scall 'SmallBasicColorCacheFactory :jm_getInstance_0) :jm_getAndOrCreate_1 @l_argb))
        (JR/invoke l_layer :jm_setBasicColor_1 (JR/fget (JR/fget l_layer :gdObject) :basicColor)))))
(JR/signature 'GDInstruction :jm_applyEffectColor_3 "Lorg/allbinary/game/layer/GDGameLayer;Ljava/lang/String;Ljava/util/HashMap;" 'jm_applyEffectColor_3)

    
(defn jm_clamp_4 [p_offset p_min p_max p_size]
  (let [this nil l_offset p_offset l_min p_min l_max p_max l_size p_size](JR/method
        (if (< (unchecked-int (unchecked-subtract l_max l_min)) l_size)
            (do
            (JR/jreturn (unchecked-int (unchecked-add l_min (JR/idiv (unchecked-int (unchecked-subtract (unchecked-int (unchecked-subtract l_max l_min)) l_size)) 2))))))
        (max l_min (min l_offset (unchecked-int (unchecked-subtract l_max l_size)))))))

    
(defn jm_expressionProperty_2 [this p_anyType p_name]
  (let [ l_anyType p_anyType l_name p_name](JR/method
        (if (or (or (JR/sequals "ClampCamera" (JR/fget this :type)) (JR/sequals "SetCameraCenterX" (JR/fget this :type))) (JR/sequals "SetCameraCenterY" (JR/fget this :type)))
            (do
            (if (JR/sequals "X" l_name)
                (do
                (JR/jreturn (double (JR/c2i (unchecked-int (unchecked-subtract (unchecked-int (unchecked-add (JR/invoke l_anyType :jm_X_0) (JR/invoke (JR/fget this :state) :jm_cameraLeft_1 (JR/fget l_anyType :gdLayerName)))) (JR/invoke (JR/fget this :state) :jm_projectedOrigin_2 (JR/fget l_anyType :gdLayerName) true))))))))
            (if (JR/sequals "Y" l_name)
                (do
                (JR/jreturn (double (JR/c2i (unchecked-int (unchecked-subtract (unchecked-int (unchecked-add (JR/invoke l_anyType :jm_Y_0) (JR/invoke (JR/fget this :state) :jm_cameraTop_1 (JR/fget l_anyType :gdLayerName)))) (JR/invoke (JR/fget this :state) :jm_projectedOrigin_2 (JR/fget l_anyType :gdLayerName) false))))))))))
        (JR/invoke-super 'GDInstructionOperands this :jm_expressionProperty_2 l_anyType l_name))))
(JR/signature 'GDInstruction :jm_expressionProperty_2 "Lorg/allbinary/game/layout/GDObject;Ljava/lang/String;" 'jm_expressionProperty_2)

    
(defn jm_pickedViewLayer_0 [this]
  (let [ l_ (volatile! nil) l_layer (volatile! nil)](JR/method
        (let [jfe_N332736 (JR/invoke (JR/fget this :context) :jm_iterator_0)]
            (JR/jwhile false false (JR/invoke jfe_N332736 :jm_hasNext_0) (vreset! l_layer (JR/invoke jfe_N332736 :jm_next_0))
            (if (and (some? @l_layer) (JR/invoke (JR/fget this :selection) :jm_contains_1 @l_layer))
                (do
                (JR/jreturn @l_layer)))))
        (JR/invoke (JR/fget this :selection) :jm_get_1 0))))

    
(defn jm_clampCamera_0 [this]
  (let [ l_name (volatile! nil) l_width (volatile! nil) l_height (volatile! nil) l_zoom (volatile! nil) l_visibleWidth (volatile! nil) l_visibleHeight (volatile! nil) l_dx (volatile! nil) l_dy (volatile! nil) l_left (volatile! nil) l_top (volatile! nil) l_right (volatile! nil) l_bottom (volatile! nil)]
        (vreset! l_name (GDInstruction/jm_s_1 this 5))
        (vreset! l_width (JR/invoke (JR/fget this :util) :jm_SceneWindowWidth_0))
        (vreset! l_height (JR/invoke (JR/fget this :util) :jm_SceneWindowHeight_0))
        (vreset! l_zoom (JR/invoke (JR/fget this :state) :jm_cameraZoom_1 @l_name))
        (vreset! l_visibleWidth (max 1 (JR/i32 (java.lang.Math/round (double (/ (double (double (JR/c2i @l_width))) @l_zoom))))))
        (vreset! l_visibleHeight (max 1 (JR/i32 (java.lang.Math/round (double (/ (double (double (JR/c2i @l_height))) @l_zoom))))))
        (vreset! l_dx (JR/idiv (unchecked-int (unchecked-subtract @l_width @l_visibleWidth)) 2))
        (vreset! l_dy (JR/idiv (unchecked-int (unchecked-subtract @l_height @l_visibleHeight)) 2))
        (vreset! l_left (unchecked-int (unchecked-subtract (JR/d2i (GDInstruction/jm_n_1 this 1)) @l_dx)))
        (vreset! l_top (unchecked-int (unchecked-subtract (JR/d2i (GDInstruction/jm_n_1 this 2)) @l_dy)))
        (vreset! l_right (unchecked-int (unchecked-subtract (JR/d2i (GDInstruction/jm_n_1 this 3)) @l_dx)))
        (vreset! l_bottom (unchecked-int (unchecked-subtract (JR/d2i (GDInstruction/jm_n_1 this 4)) @l_dy)))
        (JR/invoke (JR/fget this :state) :jm_limitFollow_7 @l_name @l_left @l_top @l_right @l_bottom @l_visibleWidth @l_visibleHeight)
        (GDInstruction/jm_setCameraOrigin_3 this @l_name (GDInstruction/jm_clamp_4 (JR/invoke (JR/fget this :state) :jm_cameraLeft_1 @l_name) @l_left @l_right @l_visibleWidth) (GDInstruction/jm_clamp_4 (JR/invoke (JR/fget this :state) :jm_cameraTop_1 @l_name) @l_top @l_bottom @l_visibleHeight))))

    
(defn jm_moveCamera_1 [this p_horizontal]
  (let [ l_horizontal p_horizontal l_name (volatile! nil) l_left (volatile! nil) l_top (volatile! nil) l_halfSize (volatile! nil) l_center (volatile! nil) l_operand (volatile! nil) l_next (volatile! nil)](JR/method
        (vreset! l_name (GDInstruction/jm_s_1 this 3))
        (vreset! l_left (JR/invoke (JR/fget this :state) :jm_cameraLeft_1 @l_name))
        (vreset! l_top (JR/invoke (JR/fget this :state) :jm_cameraTop_1 @l_name))
        (vreset! l_halfSize (JR/idiv (if l_horizontal (JR/invoke (JR/fget this :util) :jm_SceneWindowWidth_0) (JR/invoke (JR/fget this :util) :jm_SceneWindowHeight_0)) 2))
        (vreset! l_center (unchecked-int (unchecked-add (if l_horizontal @l_left @l_top) @l_halfSize)))
        (vreset! l_operand (GDInstruction/jm_n_1 this 2))
        (vreset! l_next 0)
        (let [jswitch (GDInstruction/jm_p_1 this 1)]
            (cond
            (or (JR/case-eq jswitch "+")) (do
                (vreset! l_next (JR/d2i (JR/add (double (JR/c2i @l_center)) @l_operand)))
                nil)
            (or (JR/case-eq jswitch "-")) (do
                (vreset! l_next (JR/d2i (- (double (JR/c2i @l_center)) @l_operand)))
                nil)
            (or (JR/case-eq jswitch "*")) (do
                (vreset! l_next (JR/d2i (* (double (JR/c2i @l_center)) @l_operand)))
                nil)
            (or (JR/case-eq jswitch "/")) (do
                (if (== @l_operand 0.0)
                    (do
                    (JR/jreturn false)))
                (vreset! l_next (JR/d2i (/ (double (double (JR/c2i @l_center))) @l_operand)))
                nil)
            (or (JR/case-eq jswitch "=") (JR/case-eq jswitch "")) (do
                (vreset! l_next (JR/d2i @l_operand))
                nil)
            :else (do
                (JR/jthrow (JR/jvm-new java.lang.IllegalArgumentException (str (JR/s "Camera operator ") (JR/s (GDInstruction/jm_p_1 this 1))))))))
        (if (JR/fget this :roomView)
            (do
            (JR/invoke (JR/fget this :state) :jm_centerWorldView_3 @l_name (if l_horizontal (unchecked-int (unchecked-subtract @l_next @l_halfSize)) @l_left) (if l_horizontal @l_top (unchecked-int (unchecked-subtract @l_next @l_halfSize)))))
            (do
            (GDInstruction/jm_setCameraOrigin_3 this @l_name (if l_horizontal (unchecked-int (unchecked-subtract @l_next @l_halfSize)) @l_left) (if l_horizontal @l_top (unchecked-int (unchecked-subtract @l_next @l_halfSize))))))
        true)))
(JR/signature 'GDInstruction :jm_moveCamera_1 "Z" 'jm_moveCamera_1)

    
(defn jm_setCameraOrigin_3 [this p_name p_nextX p_nextY]
  (let [ l_name p_name l_nextX p_nextX l_nextY p_nextY l_deltaX (volatile! nil) l_deltaY (volatile! nil) l_manager (volatile! nil) l_layer (volatile! nil) l_i (volatile! nil)](JR/method
        (if (or (JR/invoke (JR/fget this :state) :jm_hasPhysics_0) (JR/invoke (JR/fget (JR/fget this :state) :platforms) :jm_hasBodies_0))
            (do
            (JR/invoke (JR/fget this :state) :jm_centerWorldView_3 l_name l_nextX l_nextY)
            (JR/jreturn)))
        (vreset! l_deltaX (unchecked-int (unchecked-subtract (JR/invoke (JR/fget this :state) :jm_cameraLeft_1 l_name) l_nextX)))
        (vreset! l_deltaY (unchecked-int (unchecked-subtract (JR/invoke (JR/fget this :state) :jm_cameraTop_1 l_name) l_nextY)))
        (if (and (== @l_deltaX 0) (== @l_deltaY 0))
            (do
            (JR/jreturn)))
        (vreset! l_manager (JR/fget (JR/fget this :state) :layerManager))
        (if (some? @l_manager)
            (do
            (do (vreset! l_i 0)
                (JR/jfor false false (< @l_i (JR/invoke @l_manager :jm_getSize_0)) (do (JR/vinc l_i 1 :int false))
                (if (JR/instance-of (JR/invoke @l_manager :jm_getLayerAt_1 @l_i) 'GDGameLayer)
                    (do
                    (vreset! l_layer (JR/invoke @l_manager :jm_getLayerAt_1 @l_i))
                    (if (JR/sequals l_name (JR/fget (JR/fget @l_layer :gdObject) :gdLayerName))
                        (do
                        (JR/invoke @l_layer :jm_setPosition_3 (unchecked-int (unchecked-add (JR/invoke @l_layer :jm_getXP_0) @l_deltaX)) (unchecked-int (unchecked-add (JR/invoke @l_layer :jm_getYP_0) @l_deltaY)) (JR/invoke @l_layer :jm_getZP_0))
                        (JR/invoke @l_layer :jm_updateGDObject_1 (JR/fget (JR/fget (JR/fget this :util) :globalsGameTickTimeDelayHelper) :timeDelta))))))))))
        (JR/invoke (JR/fget (JR/fget this :state) :cameraX) :jm_put_2 l_name l_nextX)
        (JR/invoke (JR/fget (JR/fget this :state) :cameraY) :jm_put_2 l_name l_nextY))))
(JR/signature 'GDInstruction :jm_setCameraOrigin_3 "Ljava/lang/String;II" 'jm_setCameraOrigin_3)

    
(defn jm_hit_9 [p_x p_y p_dx p_dy p_left p_top p_right p_bottom p_far]
  (let [this nil l_x p_x l_y p_y l_dx p_dx l_dy p_dy l_left p_left l_top p_top l_right p_right l_bottom p_bottom l_far p_far l_enter (volatile! nil) l_exit (volatile! nil)](JR/method
        (vreset! l_enter 0.0)
        (vreset! l_exit 1.0)
        (if (== l_dx 0.0)
            (do
            (if (or (< l_x l_left) (> l_x l_right))
                (do
                (JR/jreturn java.lang.Double/NaN))))
            (do
            (vreset! l_enter (max @l_enter (/ (double (- (if (> l_dx 0.0) l_left l_right) l_x)) l_dx)))
            (vreset! l_exit (min @l_exit (/ (double (- (if (> l_dx 0.0) l_right l_left) l_x)) l_dx)))))
        (if (== l_dy 0.0)
            (do
            (if (or (< l_y l_top) (> l_y l_bottom))
                (do
                (JR/jreturn java.lang.Double/NaN))))
            (do
            (vreset! l_enter (max @l_enter (/ (double (- (if (> l_dy 0.0) l_top l_bottom) l_y)) l_dy)))
            (vreset! l_exit (min @l_exit (/ (double (- (if (> l_dy 0.0) l_bottom l_top) l_y)) l_dy)))))
        (if (> @l_enter @l_exit) java.lang.Double/NaN (if l_far @l_exit @l_enter)))))

    
(defn jm_boxHit_8 [p_state p_distance p_left p_top p_right p_bottom p_z p_depth]
  (let [this nil l_state p_state l_distance p_distance l_left p_left l_top p_top l_right p_right l_bottom p_bottom l_z p_z l_depth p_depth l_dx (volatile! nil) l_dy (volatile! nil) l_entry (volatile! nil) l_exit (volatile! nil) l_dz (volatile! nil)](JR/method
        (vreset! l_dx (* (JR/fget l_state :rayDX) l_distance))
        (vreset! l_dy (* (JR/fget l_state :rayDY) l_distance))
        (vreset! l_entry (GDInstruction/jm_hit_9 (JR/fget l_state :rayX) (JR/fget l_state :rayY) @l_dx @l_dy l_left l_top l_right l_bottom false))
        (vreset! l_exit (GDInstruction/jm_hit_9 (JR/fget l_state :rayX) (JR/fget l_state :rayY) @l_dx @l_dy l_left l_top l_right l_bottom true))
        (vreset! l_dz (* (JR/fget l_state :rayDZ) l_distance))
        (if (== @l_dz 0.0)
            (do
            (if (or (< (JR/fget l_state :rayZ) l_z) (> (JR/fget l_state :rayZ) (JR/add l_z l_depth)))
                (do
                (JR/jreturn java.lang.Double/NaN))))
            (do
            (vreset! l_entry (max @l_entry (/ (double (- (if (> @l_dz 0.0) l_z (JR/add l_z l_depth)) (JR/fget l_state :rayZ))) @l_dz)))
            (vreset! l_exit (min @l_exit (/ (double (- (if (> @l_dz 0.0) (JR/add l_z l_depth) l_z) (JR/fget l_state :rayZ))) @l_dz)))))
        (if (<= @l_entry @l_exit) (* @l_entry l_distance) java.lang.Double/NaN))))

    
(defn jm_castViewRay_1 [this p_picked]
  (let [ l_picked p_picked l_range (volatile! nil) l_best (volatile! nil) l_nearest (volatile! nil) l_layer (volatile! nil) l_anyType (volatile! nil) l_z (volatile! nil) l_depth (volatile! nil) l_hit (volatile! nil) l_index (volatile! nil)](JR/method
        (if (not (JR/fget (JR/fget this :state) :hasViewRay))
            (do
            (JR/jthrow (JR/jvm-new java.lang.IllegalStateException "Camera view ray unavailable"))))
        (vreset! l_range (GDInstruction/jm_n_1 this 2))
        (if (not (> @l_range 0.0))
            (do
            (JR/jreturn false)))
        (JR/invoke this :jm_collect_2 (GDInstruction/jm_p_1 this 1) (JR/fget this :selection))
        (vreset! l_best (unchecked-int (unchecked-negate (JR/c2i 1))))
        (vreset! l_nearest java.lang.Double/POSITIVE_INFINITY)
        (do (vreset! l_index 0)
            (JR/jfor false true (< @l_index (JR/invoke (JR/fget this :selection) :jm_size_0)) (do (JR/vinc l_index 1 :int false))
            (vreset! l_layer (JR/invoke (JR/fget this :selection) :jm_get_1 @l_index))
            (if (JR/invoke @l_layer :jm_isDestroyed_0)
                (do
                (JR/jcontinue)))
            (vreset! l_anyType (JR/fget @l_layer :gdObject))
            (if (not (JR/invoke (JR/fget this :variables) :jm_has_2 @l_anyType "ProjectionDepth"))
                (do
                (JR/jcontinue)))
            (vreset! l_z (JR/invoke (JR/invoke (JR/fget this :variables) :jm_get_2 @l_anyType "ProjectionZ") :jm_doubleValue_0))
            (vreset! l_depth (JR/invoke (JR/invoke (JR/fget this :variables) :jm_get_2 @l_anyType "ProjectionDepth") :jm_doubleValue_0))
            (vreset! l_hit (GDInstruction/jm_boxHit_8 (JR/fget this :state) @l_range (JR/invoke @l_anyType :jm_X_0) (JR/invoke @l_anyType :jm_Y_0) (JR/invoke @l_anyType :jm_X2_0) (JR/invoke @l_anyType :jm_Y2_0) @l_z @l_depth))
            (if (< @l_hit @l_nearest)
                (do
                (vreset! l_nearest @l_hit)
                (vreset! l_best @l_index)))))
        (if (< @l_best 0)
            (do
            (JR/jreturn false)))
        (JR/fset (JR/fget this :state) :intersectionX (JR/add (JR/fget (JR/fget this :state) :rayX) (* @l_nearest (JR/fget (JR/fget this :state) :rayDX))))
        (JR/fset (JR/fget this :state) :intersectionY (JR/add (JR/fget (JR/fget this :state) :rayY) (* @l_nearest (JR/fget (JR/fget this :state) :rayDY))))
        (GDInstruction/jm_pick_2 this l_picked (JR/invoke (JR/fget this :selection) :jm_get_1 @l_best))
        true)))
(JR/signature 'GDInstruction :jm_castViewRay_1 "[Lorg/allbinary/game/layer/GDGameLayer;" 'jm_castViewRay_1)

    
(defn jm_withRayMask_3 [this p_name p_animation p_polygons]
  (let [ l_name p_name l_animation p_animation l_polygons p_polygons l_masks (volatile! nil)]
        (vreset! l_masks (JR/anew "Object" 1 (unchecked-int (unchecked-add (JR/alen (JR/fget this :rayMasks)) 1))))
        (JR/arraycopy (JR/fget this :rayMasks) 0 @l_masks 0 (JR/alen (JR/fget this :rayMasks)))
        (JR/aset* @l_masks (JR/alen (JR/fget this :rayMasks)) (GDInstruction_RayMask/jnew_3 l_name l_animation l_polygons))
        (JR/fset this :rayMasks @l_masks)
        this))
(JR/signature 'GDInstruction :jm_withRayMask_3 "Ljava/lang/String;I[[D" 'jm_withRayMask_3)

    
(defn jm_hitPolygon_6 [p_points p_x p_y p_dx p_dy p_far]
  (let [this nil l_points p_points l_x p_x l_y p_y l_dx p_dx l_dy p_dy l_far p_far l_best (volatile! nil) l_next (volatile! nil) l_edgeX (volatile! nil) l_edgeY (volatile! nil) l_cross (volatile! nil) l_px (volatile! nil) l_py (volatile! nil) l_t (volatile! nil) l_u (volatile! nil) l_i (volatile! nil)]
        (vreset! l_best java.lang.Double/NaN)
        (do (vreset! l_i 0)
            (JR/jfor false true (< @l_i (JR/alen l_points)) (do (vreset! l_i (unchecked-int (unchecked-add @l_i 2))))
            (vreset! l_next (rem (unchecked-int (unchecked-add @l_i 2)) (JR/alen l_points)))
            (vreset! l_edgeX (- (JR/aget* l_points @l_next) (JR/aget* l_points @l_i)))
            (vreset! l_edgeY (- (JR/aget* l_points (unchecked-int (unchecked-add @l_next 1))) (JR/aget* l_points (unchecked-int (unchecked-add @l_i 1)))))
            (vreset! l_cross (- (* l_dx @l_edgeY) (* l_dy @l_edgeX)))
            (if (< (abs @l_cross) 1e-10)
                (do
                (JR/jcontinue)))
            (vreset! l_px (- (JR/aget* l_points @l_i) l_x))
            (vreset! l_py (- (JR/aget* l_points (unchecked-int (unchecked-add @l_i 1))) l_y))
            (vreset! l_t (/ (double (- (* @l_px @l_edgeY) (* @l_py @l_edgeX))) @l_cross))
            (vreset! l_u (/ (double (- (* @l_px l_dy) (* @l_py l_dx))) @l_cross))
            (if (or (or (or (< @l_u 0.0) (> @l_u 1.0)) (< @l_t 0.0)) (> @l_t 1.0))
                (do
                (JR/jcontinue)))
            (if (or (java.lang.Double/isNaN @l_best) (if l_far (> @l_t @l_best) (< @l_t @l_best)))
                (do
                (vreset! l_best @l_t)))))
        @l_best))

    
(defn jm_spriteHit_6 [this p_anyType p_x p_y p_dx p_dy p_far]
  (let [ l_anyType p_anyType l_x p_x l_y p_y l_dx p_dx l_dy p_dy l_far p_far l_originX (volatile! nil) l_originY (volatile! nil) l_best (volatile! nil) l_t (volatile! nil) l_ (volatile! nil) l_polygon (volatile! nil) l_ (volatile! nil) l_mask (volatile! nil)](JR/method
        (let [jfe_N341657 (JR/fget this :rayMasks) jfi_N341657 (volatile! 0)]
            (JR/jfor false true (< @jfi_N341657 (JR/alen jfe_N341657)) (vswap! jfi_N341657 inc) (vreset! l_mask (JR/aget* jfe_N341657 @jfi_N341657))
            (if (or (not (JR/invoke (JR/fget @l_mask :name) :jm_equals_1 (JR/fget l_anyType :name))) (not (JR/eq (JR/fget @l_mask :animation) (JR/fget l_anyType :animation))))
                (do
                (JR/jcontinue)))
            (if (or (== (JR/fget l_anyType :scaleX) 0.0) (== (JR/fget l_anyType :scaleY) 0.0))
                (do
                (JR/jreturn java.lang.Double/NaN)))
            (vreset! l_originX (double (JR/c2i (if (< (JR/fget l_anyType :scaleX) 0.0) (JR/invoke l_anyType :jm_X2_0) (JR/invoke l_anyType :jm_X_0)))))
            (vreset! l_originY (double (JR/c2i (if (< (JR/fget l_anyType :scaleY) 0.0) (JR/invoke l_anyType :jm_Y2_0) (JR/invoke l_anyType :jm_Y_0)))))
            (vreset! l_best java.lang.Double/NaN)
            (let [jfe_N342076 (JR/fget @l_mask :polygons) jfi_N342076 (volatile! 0)]
                (JR/jfor false false (< @jfi_N342076 (JR/alen jfe_N342076)) (vswap! jfi_N342076 inc) (vreset! l_polygon (JR/aget* jfe_N342076 @jfi_N342076))
                (vreset! l_t (GDInstruction/jm_hitPolygon_6 @l_polygon (/ (double (- l_x @l_originX)) (double (JR/c2i (JR/fget l_anyType :scaleX)))) (/ (double (- l_y @l_originY)) (double (JR/c2i (JR/fget l_anyType :scaleY)))) (/ (double l_dx) (double (JR/c2i (JR/fget l_anyType :scaleX)))) (/ (double l_dy) (double (JR/c2i (JR/fget l_anyType :scaleY)))) l_far))
                (if (or (java.lang.Double/isNaN @l_best) (if l_far (> @l_t @l_best) (< @l_t @l_best)))
                    (do
                    (vreset! l_best @l_t)))))
            (JR/jreturn @l_best)))
        (GDInstruction/jm_hit_9 l_x l_y l_dx l_dy (JR/invoke l_anyType :jm_X_0) (JR/invoke l_anyType :jm_Y_0) (JR/invoke l_anyType :jm_X2_0) (JR/invoke l_anyType :jm_Y2_0) l_far))))
(JR/signature 'GDInstruction :jm_spriteHit_6 "Lorg/allbinary/game/layout/GDObject;DDDDZ" 'jm_spriteHit_6)

    
(defn jm_raycast_1 [this p_picked]
  (let [ l_picked p_picked l_x (volatile! nil) l_y (volatile! nil) l_polar (volatile! nil) l_first (volatile! nil) l_second (volatile! nil) l_dx (volatile! nil) l_dy (volatile! nil) l_far (volatile! nil) l_best (volatile! nil) l_found (volatile! nil) l_anyType (volatile! nil) l_radians (volatile! nil) l_cos (volatile! nil) l_sin (volatile! nil) l_ox (volatile! nil) l_oy (volatile! nil) l_fraction (volatile! nil) l_i (volatile! nil) l_hits (volatile! nil) l_ (volatile! nil) l_target (volatile! nil)](JR/method
        (vreset! l_x (GDInstruction/jm_n_1 this 1))
        (vreset! l_y (GDInstruction/jm_n_1 this 2))
        (vreset! l_polar (JR/sequals (JR/fget this :type) "Raycast"))
        (vreset! l_first (GDInstruction/jm_n_1 this 3))
        (vreset! l_second (GDInstruction/jm_n_1 this 4))
        (vreset! l_dx (if @l_polar (* (java.lang.Math/cos (double (java.lang.Math/toRadians (double @l_first)))) @l_second) (- @l_first @l_x)))
        (vreset! l_dy (if @l_polar (* (java.lang.Math/sin (double (java.lang.Math/toRadians (double @l_first)))) @l_second) (- @l_second @l_y)))
        (vreset! l_far (JR/fget this :inverted))
        (vreset! l_best (double (JR/c2i (if @l_far (unchecked-int (unchecked-negate (JR/c2i 1))) 2))))
        (vreset! l_found (unchecked-int (unchecked-negate (JR/c2i 1))))
        (do (vreset! l_i 0)
            (JR/jfor false false (< @l_i (JR/invoke (JR/fget this :selection) :jm_size_0)) (do (JR/vinc l_i 1 :int false))
            (vreset! l_anyType (JR/fget (JR/invoke (JR/fget this :selection) :jm_get_1 @l_i) :gdObject))
            (vreset! l_radians (java.lang.Math/toRadians (double (if @l_polar (JR/invoke @l_anyType :jm_Angle_0) 0))))
            (vreset! l_cos (java.lang.Math/cos (double @l_radians)))
            (vreset! l_sin (java.lang.Math/sin (double @l_radians)))
            (vreset! l_ox (- (JR/add @l_x (* (JR/fget this :originX) (abs (JR/fget @l_anyType :scaleX)))) (JR/invoke @l_anyType :jm_CenterX_0)))
            (vreset! l_oy (- (JR/add @l_y (* (JR/fget this :originY) (abs (JR/fget @l_anyType :scaleY)))) (JR/invoke @l_anyType :jm_CenterY_0)))
            (vreset! l_fraction (GDInstruction/jm_spriteHit_6 this @l_anyType (JR/add (JR/add (double (JR/c2i (JR/invoke @l_anyType :jm_CenterX_0))) (* @l_ox @l_cos)) (* @l_oy @l_sin)) (- (JR/add (double (JR/c2i (JR/invoke @l_anyType :jm_CenterY_0))) (* @l_oy @l_cos)) (* @l_ox @l_sin)) (JR/add (* @l_dx @l_cos) (* @l_dy @l_sin)) (- (* @l_dy @l_cos) (* @l_dx @l_sin)) @l_far))
            (if (if @l_far (>= @l_fraction @l_best) (<= @l_fraction @l_best))
                (do
                (vreset! l_best @l_fraction)
                (vreset! l_found @l_i)))))
        (if (< @l_found 0)
            (do
            (JR/jreturn false)))
        (JR/invoke (JR/fget this :variables) :jm_set_3 (JR/fget this :scene) (GDInstruction/jm_p_1 this 5) (JR/add @l_x (* @l_best @l_dx)))
        (JR/invoke (JR/fget this :variables) :jm_set_3 (JR/fget this :scene) (GDInstruction/jm_p_1 this 6) (JR/add @l_y (* @l_best @l_dy)))
        (if (>= (JR/fget this :resultNode) 0)
            (do
            (vreset! l_hits (JR/invoke (JR/fget this :state) :jm_picks_1 (JR/fget this :resultNode)))
            (let [jfe_N344728 (JR/invoke (JR/fget this :selection) :jm_iterator_0)]
                (JR/jwhile false false (JR/invoke jfe_N344728 :jm_hasNext_0) (vreset! l_target (JR/invoke jfe_N344728 :jm_next_0))
                (JR/invoke @l_hits :jm_consider_1 @l_target)))
            (JR/invoke @l_hits :jm_include_1 (JR/invoke (JR/fget this :selection) :jm_get_1 @l_found))))
        (GDInstruction/jm_pick_2 this l_picked (JR/invoke (JR/fget this :selection) :jm_get_1 @l_found))
        true)))
(JR/signature 'GDInstruction :jm_raycast_1 "[Lorg/allbinary/game/layer/GDGameLayer;" 'jm_raycast_1)


(ns GDInstruction_RayMask)

(JR/register 'GDInstruction_RayMask nil '[])

(def jclinit-state (atom 0))
(declare jclinit)

(defn jclinit_p1 []
  (let [this nil]
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :name nil)
  (JR/fdefault this :animation 0)
  (JR/fdefault this :polygons nil)
  this)

        
(defn jinit_3 [this p_name p_animation p_polygons]
  (let [ l_name p_name l_animation p_animation l_polygons p_polygons]
    nil (jinitfields this)
            (JR/fset this :name l_name)
            (JR/fset this :animation l_animation)
            (JR/fset this :polygons l_polygons))
  this)

(defn jnew_3 [p_name p_animation p_polygons ]
  (let [o (JR/alloc 'GDInstruction_RayMask)] (jinit_3 o p_name p_animation p_polygons) o))



