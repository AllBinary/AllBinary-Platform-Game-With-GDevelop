#lang racket/base
;; Generated Code Do Not Modify
;; package org.allbinary.game.canvas

(require racket/class (only-in racket/class [this janonThis]) racket/lazy-require
  "../../../../allbinary_java.rkt"
  "../../../../java/util/HashMap.rkt"
  "../../../../java/util/IdentityHashMap.rkt"
  "../../../../java/util/Map.rkt"
  "../../../../java/util/ArrayList.rkt"
  "../../../../java/lang/System.rkt"
  "../../../../java/lang/Integer.rkt"
  "../../../../java/lang/Float.rkt"
  "../../../../java/lang/Double.rkt"
  "../../../../java/lang/Boolean.rkt"
  "../../../../java/lang/Runnable.rkt"
  "./GDInstructionOperands.rkt")
(lazy-require ["../../../../org/allbinary/game/configuration/persistance/GDStructure.rkt" (GDStructure.jclassValue)])
(lazy-require ["../../../../org/allbinary/game/layer/GDGameLayer.rkt" (GDGameLayer.jstatic_NO_TILE_SURFACES GDGameLayer.jclassValue)])
(lazy-require ["../../../../org/allbinary/game/layer/GDMarchingField.rkt" (GDMarchingField.jstatic_EMPTY)])
(lazy-require ["../../../../org/allbinary/game/layer/GDRectanglePath.rkt" (GDRectanglePath.jstatic_EMPTY)])
(lazy-require ["../../../../org/allbinary/game/layer/GDStrokeSurface.rkt" (GDStrokeSurface.jstatic_EMPTY)])
(lazy-require ["../../../../org/allbinary/game/layer/GDWorldImage.rkt" (GDWorldImage.jnew_1 GDWorldImage.jm_load_1)])
(lazy-require ["../../../../javax/microedition/lcdui/Image.rkt" (Image.jm_createRGBImage_4)])
(lazy-require ["../../../../org/allbinary/game/layer/GDRenderView.rkt" (GDRenderView.jnew_0 GDRenderView.jstatic_EMPTY)])
(lazy-require ["../../../../org/allbinary/game/layer/GDChatBubble.rkt" (GDChatBubble.jnew_2 GDChatBubble.jstatic_NONE)])
(lazy-require ["../../../../org/allbinary/game/layer/GDRichText.rkt" (GDRichText.jm_rgb_1)])
(lazy-require ["../../../../org/allbinary/game/layer/GDPrimitiveDrawing.rkt" (GDPrimitiveDrawing.jclassValue)])
(lazy-require ["../../../../org/allbinary/game/layer/SoftJoystickInterface.rkt" (SoftJoystickInterface.jclassValue)])
(lazy-require ["../../../../org/allbinary/game/layout/GDScreenshot.rkt" (GDScreenshot.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/game/layout/GDPointer.rkt" (GDPointer.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/game/layout/GDConfig.rkt" (GDConfig.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/input/motion/button/TouchScreenFactory.rkt" (TouchScreenFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/input/motion/button/TouchScreenTypesFactory.rkt" (TouchScreenTypesFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/graphics/color/BasicColorUtil.rkt" (BasicColorUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/graphics/color/SmallBasicColorCacheFactory.rkt" (SmallBasicColorCacheFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/json/me/JSONArray.rkt" (JSONArray.jnew_0 JSONArray.jclassValue)])
(lazy-require ["../../../../org/json/me/JSONObject.rkt" (JSONObject.jnew_0 JSONObject.jnew_1 JSONObject.jstatic_NULL JSONObject.jclassValue)])
(lazy-require ["./GDGameInputProcessor.rkt" (GDGameInputProcessor.jm_registerLetterInput_1)])
(lazy-require ["./GDGlobals.rkt" (GDGlobals.jm_applyPitch_2 GDGlobals.jm_pitch_1)])
(lazy-require ["./GDInstructionState.rkt" (GDInstructionState_Orbit.jnew_0)])
(lazy-require ["./GDRecolorizer.rkt" (GDRecolorizer.jnew_3 GDRecolorizer.jstatic_EMPTY)])
(lazy-require ["./GDRecolorizer.rkt" (GDRecolorizer_Rule.jnew_5)])
(lazy-require ["./GDSceneSave.rkt" (GDSceneSave_Definition.jnew_0)])
(lazy-require ["./GDFlashTransition.rkt" (GDFlashTransition.jnew_6)])
(lazy-require ["./GDDialogueBox.rkt" (GDDialogueBox.jstatic_EMPTY)])
(lazy-require ["./GDWeaponHud.rkt" (GDWeaponHud.jstatic_EMPTY)])
(lazy-require ["./GDUpgradePicker.rkt" (GDUpgradePicker.jstatic_EMPTY)])
(lazy-require ["./GDShopDialog.rkt" (GDShopDialog.jstatic_EMPTY)])
(lazy-require ["./GDSettingsDialog.rkt" (GDSettingsDialog.jstatic_EMPTY)])
(lazy-require ["./GDDirectories.rkt" (GDDirectories.jm_getInstance_0 GDDirectories.jstatic_ERROR GDDirectories.jstatic_OK)])
(lazy-require ["./GDAbsorbus.rkt" (GDAbsorbus.jm_execute_5)])
(lazy-require ["./GDJointConnector.rkt" (GDJointConnector.jm_execute_4)])
(lazy-require ["./GDDungeonGenerator.rkt" (GDDungeonGenerator.jm_generate_4)])
(lazy-require ["./GDGameOverDialog.rkt" (GDGameOverDialog.jstatic_EMPTY)])
(lazy-require ["./GDCharacterSelector.rkt" (GDCharacterSelector.jstatic_EMPTY)])
(lazy-require ["./GDTitleMenu.rkt" (GDTitleMenu.jstatic_EMPTY)])
(lazy-require ["./ABToGBUtil.rkt" (ABToGBUtil.jm_getInstance_0)])
(lazy-require ["./GDLinkedGrid.rkt" (GDLinkedGrid.jm_pathAction_2 GDLinkedGrid.jm_reach_3 GDLinkedGrid.jm_snap_1 GDLinkedGrid.jm_linkIsometric_1)])
(lazy-require ["./GDGamepadTester.rkt" (GDGamepadTester.jnew_7)])
(provide (all-defined-out))
(provide (all-from-out "./GDInstructionOperands.rkt"))

; One generated instruction. Parameter indices follow the original JSON, including code-only slots. 
(define GDInstruction%
  (class GDInstructionOperands%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.canvas.GDInstruction")
    (field [f_type JR.null])
    (field [f_parameters JR.null])
    (field [f_inverted #f])
    (field [f_channels JR.null])
    (field [f_creationBindings JR.null])
    (field [f_orbitDefaults JR.null])
    (field [f_namedObjects JR.null])
    (field [f_dungeonImages JR.null])
    (field [f_sliceImages JR.null])
    (field [f_recolorImages JR.null])
    (field [f_recolorNames JR.null])
    (field [f_targetCollision 0])
    (field [f_maskAnchorX 0.0])
    (field [f_maskAnchorY 0.0])
    (field [f_collisionContext JR.null])
    (field [f_createSource JR.null])
    (field [f_collisionActionOffset 0])
    (field [f_choiceBounds JR.null])
    (field [f_choiceName JR.null])
    (field [f_selectionBoxes JR.null])
    (field [f_boxColor 0])
    (field [f_drawingStyle #f])
    (field [f_roomView #f])
    (field [f_initialMotionSetting 0.0])
    (field [f_floodTiles JR.null])
    (field [f_bubble JR.null])
    (field [f_bubbleText JR.null])
    (field [f_bubbleInitial JR.null])
    (field [f_resultNode 0])
    (field [f_saveBindings JR.null])
    (field [f_sceneConditionArguments 0])
    (field [f_noticeDistance 0.0])
    (field [f_noticeSeconds 0.0])
    (field [f_directoryResult JR.null])
    (field [f_testerControls JR.null])
    (field [f_testerWidth 0])
    (field [f_testerHeight 0])
    (field [f_testerSceneWidth 0])
    (field [f_testerSceneHeight 0])
    (field [f_absorptionSource 0])
    (field [f_absorptionTarget 0])
    (field [f_numberFilters JR.null])
    (field [f_stringFilters JR.null])
    (field [f_captionFilters JR.null])
    (field [f_behaviorExpressions JR.null])
    (field [f_behaviorAction #f])
    (field [f_behaviorDefaults JR.null])
    (field [f_accumulatedForce #f])
    (field [f_healthDefaults JR.null])
    (field [f_swipeSeconds 0.0])
    (field [f_swipeDistance 0.0])
    (field [f_pointerFilter #f])
    (field [f_buttonFilter JR.null])
    (field [f_buttonInverted #f])
    (field [f_originX 0.0])
    (field [f_originY 0.0])
    (field [f_objectSlot 0])
    (field [f_createdOrbitTarget #f])
    (field [f_fieldCellWidth 0])
    (field [f_fieldCellHeight 0])
    (field [f_newestStackMember #f])
    (field [f_platformCollisionSelection #f])
    (field [f_collisionSlot 0])
    (field [f_iteratedCollisionTarget #f])
    (field [f_pairSelection #f])
    (field [f_movingPair #f])
    (field [f_pairFrame 0])
    (field [f_previousPairX 0])
    (field [f_previousPairY 0])
    (field [f_unlinkOnDelete #f])
    (field [f_cameraPointer 0])
    (field [f_previousPointerX 0])
    (field [f_previousPointerY 0])
    (field [f_distanceTargets #f])
    (field [f_spawnTarget JR.null])
    (field [f_rayMasks JR.null])
    (define/public (jm_withDungeonObject_3 _name _image _binding)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_dungeonImages this) jm_put_2 _name _image)
        (jreturn (JR.send this jm_withNamedObject_2 _name _binding)))))
    (define/public (jm_withRecolorFrames_1 _names)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_recolorNames this _names)
        (jreturn this))))
    (define/public (jm_recolor_1 _layer)
    (let ([_images JR.null][_names JR.null][_j JR.null][_i JR.null][_from JR.null][_to JR.null])
      (let/ec jreturn
        (when (= (JR.length (JR.get-field f_recolorImages this)) 0)
            (begin
            (when (= (JR.length (JR.get-field f_recolorNames this)) 0)
                (begin
                (raise (JR.newException "IllegalStateException" (JR.concat "Missing Recolorizer frames " (JR.str (JR.get-field f_name (JR.get-field f_gdObject _layer))))))))
            (set! _images (JR.newArray JR.null (JR.length (JR.get-field f_recolorNames this))))
            (begin
                (set! _i 0)
                (let/ec jbreak (let jloop () (when (< _i (JR.length (JR.get-field f_recolorNames this)))
                    (let/ec jcontinue
                (set! _names (vector-ref (JR.get-field f_recolorNames this) _i))
                (when (= (JR.length _names) 0)
                    (begin
                    (raise (JR.newException "IllegalStateException" (JR.concat "Empty Recolorizer animation " (JR.str _i))))))
                (vector-set! _images _i (JR.newArray JR.null (JR.length _names)))
                (begin
                    (set! _j 0)
                    (let/ec jbreak (let jloop () (when (< _j (JR.length _names))
                        (let/ec jcontinue
                    (vector-set! (vector-ref _images _i) _j (vector-ref (JR.send (JR.get-field f_state this) jm_worldImage_1 (vector-ref _names _j)) 0)))
                        (set! _j (JR.i32 (+ _j 1))) (jloop))))))
                    (set! _i (JR.i32 (+ _i 1))) (jloop)))))
            (JR.set-field! f_recolorImages this _images)))
        (set! _from (GDInstruction.jm_tintColor_1 (JR.send this jm_s_1 2)))
        (set! _to (if (JR.contains (JR.send this jm_p_1 3) "RandomColor::") (JR.send (JR.get-field f_util this) jm_Random_1 #xffffff) (GDInstruction.jm_tintColor_1 (JR.send this jm_s_1 3))))
        (JR.set-field! f_recolorizer _layer (GDRecolorizer.jnew_3 (JR.get-field f_recolorizer _layer) (JR.get-field f_recolorImages this) (GDRecolorizer_Rule.jnew_5 _from _to (JR.send this jm_n_1 4) (JR.send this jm_n_1 5) (JR.send this jm_n_1 6)))))))
    (define/public (jm_withSliceSource_2 _name _resource)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_sliceImages this) jm_put_2 _name _resource)
        (jreturn this))))
    (define/public (jm_sliceObjects_1 _picked)
    (let ([_factory JR.null][_source JR.null][_path JR.null][_image JR.null][_width JR.null][_height JR.null][_columns JR.null][_rows JR.null][_dx JR.null][_dy JR.null][_pixels JR.null][_surface JR.null][_created JR.null][_h JR.null][_scan JR.null][_w JR.null][_pixel JR.null][_part JR.null][_x JR.null][_y JR.null])
      (let/ec jreturn
        (set! _factory (JR.send (JR.get-field f_namedObjects this) jm_get_1 (JR.send this jm_p_1 2)))
        (when (JR.null? _factory)
            (begin
            (jreturn #f)))
        (JR.send this jm_collect_2 (JR.send this jm_p_1 1) (JR.get-field f_selection this))
        (when (JR.send (JR.get-field f_selection this) jm_isEmpty_0)
            (begin
            (jreturn #f)))
        (set! _source (JR.send this jm_sourceLayer_1 (JR.get-field f_selection this)))
        (when (or (JR.null? _source) (not (JR.send _source jm_isVisible_0)))
            (begin
            (jreturn #f)))
        (set! _path (JR.send (JR.get-field f_sliceImages this) jm_get_1 (JR.get-field f_name (JR.get-field f_gdObject _source))))
        (when (or (JR.null? _path) (= (string-length _path) 0))
            (begin
            (jreturn #f)))
        (set! _image (GDWorldImage.jm_load_1 _path))
        (set! _width (JR.get-field f_width (JR.get-field f_gdObject _source)))
        (set! _height (JR.get-field f_height (JR.get-field f_gdObject _source)))
        (set! _columns (max 1 (JR.castIntegral 'INT (JR.send this jm_n_1 3))))
        (set! _rows (max 1 (JR.castIntegral 'INT (JR.send this jm_n_1 (if (= (string-length (JR.send this jm_p_1 6)) 0) 4 6)))))
        (set! _dx (max 1 (JR.round JR.d2i (JR.f32 (JR.fdiv (JR.f32 _width) (JR.f32 _columns))))))
        (set! _dy (max 1 (JR.round JR.d2i (JR.f32 (JR.fdiv (JR.f32 _height) (JR.f32 _rows))))))
        (set! _pixels (JR.newTypedArray #\I 0 (JR.i32 (* (JR.send _image jm_getWidth_0) (JR.send _image jm_getHeight_0)))))
        (JR.send _image jm_getRGB_7 _pixels 0 (JR.send _image jm_getWidth_0) 0 0 (JR.send _image jm_getWidth_0) (JR.send _image jm_getHeight_0))
        (set! _surface (vector (GDWorldImage.jnew_1 (Image.jm_createRGBImage_4 (JR.typedArray #\I (vector (JR.i32 #xffffffff))) 1 1 #t))))
        (set! _created #f)
        (begin
            (set! _y 0)
            (let/ec jbreak (let jloop () (when (< _y _height)
                (let/ec jcontinue
            (set! _h (min (JR.i32 (- _height _y)) _dy))
            (set! _scan (JR.i32 (* (JR.idiv (JR.i32 (* (JR.i32 (+ _y (JR.idiv _h 2))) (JR.send _image jm_getHeight_0))) _height) (JR.send _image jm_getWidth_0))))
            (begin
                (set! _x 0)
                (let/ec jbreak (let jloop () (when (< _x _width)
                    (let/ec jcontinue
                (set! _w (min (JR.i32 (- _width _x)) _dx))
                (set! _pixel (vector-ref _pixels (JR.i32 (+ _scan (JR.idiv (JR.i32 (* (JR.i32 (+ _x (JR.idiv _w 2))) (JR.send _image jm_getWidth_0))) _width)))))
                (when (= (JR.urshift _pixel 24) 0)
                    (begin
                    (jcontinue (void))))
                (set! _part (JR.send _factory jm_create_4 (JR.get-field f_state this) (JR.i32 (+ (JR.send (JR.get-field f_gdObject _source) jm_X_0) _x)) (JR.i32 (+ (JR.send (JR.get-field f_gdObject _source) jm_Y_0) _y)) (JR.get-field f_gdLayerName (JR.get-field f_gdObject _source))))
                (JR.send (JR.get-field f_gdObject _part) jm_updateSize_2 _w _h)
                (JR.send _part jm_updateSize_0)
                (JR.set-field! f_worldImage _part _surface)
                (JR.set-field! f_basicColor (JR.get-field f_gdObject _part) (JR.send (JR.get-field f_util this) jm_createTint_1 _pixel))
                (JR.send _part jm_setBasicColor_1 (JR.get-field f_basicColor (JR.get-field f_gdObject _part)))
                (JR.send (JR.get-field f_linkedGDGameLayerList _part) jm_add_1 _source)
                (JR.send (JR.get-field f_linkedGDGameLayerList _source) jm_add_1 _part)
                (JR.send this jm_pick_2 _picked _part)
                (set! _created #t))
                    (set! _x (JR.i32 (+ _x _dx))) (jloop))))))
                (set! _y (JR.i32 (+ _y _dy))) (jloop)))))
        (jreturn _created))))
    (define/public (jm_withNamedObject_2 _name _binding)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_namedObjects this) jm_put_2 _name _binding)
        (jreturn this))))
    (define/public (jm_withMaskAnchor_2 _x _y)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_maskAnchorX this _x)
        (JR.set-field! f_maskAnchorY this _y)
        (jreturn this))))
    (define/public (jm_withCreateSource_1 _context)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_createSource this _context)
        (jreturn this))))
    (define/public (jm_withCollisionActionContext_2 _context _secondOffset)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_collisionContext this _context)
        (JR.set-field! f_collisionActionOffset this _secondOffset)
        (jreturn this))))
    (define/public (jm_withCollisionTargets_2 _node _context)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_targetCollision this _node)
        (JR.set-field! f_collisionContext this _context)
        (jreturn this))))
    (define/public (jm_withChoices_2 _name _bounds)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_choiceName this _name)
        (JR.set-field! f_choiceBounds this _bounds)
        (jreturn this))))
    (define/public (jm_withDrawingStyle_0)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_drawingStyle this #t)
        (jreturn this))))
    (define/public (jm_withSelectionBox_2 _binding _color)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_selectionBoxes this (vector _binding))
        (JR.set-field! f_boxColor this _color)
        (jreturn this))))
    (define/public (jm_gridCell_0)
    (let ([_snap JR.null][_remove JR.null][_cursorIndex JR.null][_maps JR.null][_map JR.null][_cursor JR.null][_cell JR.null])
      (let/ec jreturn
        (set! _snap (equal? (JR.get-field f_type this) "TileMapTools::SnapOnTile"))
        (set! _remove (equal? (JR.get-field f_type this) "TileMapTools::RemoveTileAtObject"))
        (set! _cursorIndex (if (or _snap _remove) 1 3))
        (JR.send this jm_collect_2 (JR.send this jm_p_1 _cursorIndex) (JR.get-field f_selection this))
        (set! _maps (ArrayList.jnew_0))
        (JR.send this jm_collect_2 (JR.send this jm_p_1 (JR.i32 (+ _cursorIndex 1))) _maps)
        (when (or (JR.send _maps jm_isEmpty_0) (JR.send (JR.get-field f_selection this) jm_isEmpty_0))
            (begin
            (jreturn #f)))
        (set! _map (JR.send _maps jm_get_1 0))
        (set! _cursor (JR.send this jm_sourceLayer_1 (JR.get-field f_selection this)))
        (set! _cell (JR.send (JR.get-field f_grid _map) jm_at_2 _map _cursor))
        (if _snap
            (begin
            (JR.send (JR.get-field f_grid _map) jm_snap_3 _map _cursor _cell))
            (if _remove
            (begin
            (JR.send (JR.get-field f_grid _map) jm_set_3 _map _cell (JR.i32 (- 1))))
            (if (equal? (JR.get-field f_type this) "TileMapTools::TileIdAtObject")
            (begin
            (jreturn (not (eq? (JR.get-field f_inverted this) (and (>= _cell 0) (JR.send this jm_matches_2 (JR.send (JR.get-field f_grid _map) jm_id_1 _cell) 1))))))
            (begin
            (JR.send (JR.get-field f_grid _map) jm_set_3 _map _cell (JR.castIntegral 'INT (JR.send this jm_adjusted_2 (JR.send (JR.get-field f_grid _map) jm_id_1 _cell) 1)))))))
        (jreturn #t))))
    (define/public (jm_withMotionSetting_1 _initial)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_initialMotionSetting this _initial)
        (jreturn this))))
    (define/public (jm_withRoomView_0)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_roomView this #t)
        (jreturn this))))
    (define/public (jm_withFloodTiles_1 _tiles)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_floodTiles this (vector _tiles))
        (jreturn this))))
    (define/public (jm_withBubbleText_2 _binding _initial)
    (let ([_count JR.null][_labels JR.null][_initialValues JR.null])
      (let/ec jreturn
        (set! _count (JR.length (JR.get-field f_bubbleText this)))
        (set! _labels (JR.newArray JR.null (JR.i32 (+ _count 1))))
        (set! _initialValues (JR.newArray JR.null (JR.i32 (+ _count 1))))
        (JR.arraycopy (JR.get-field f_bubbleText this) 0 _labels 0 _count)
        (JR.arraycopy (JR.get-field f_bubbleInitial this) 0 _initialValues 0 _count)
        (vector-set! _labels _count _binding)
        (vector-set! _initialValues _count _initial)
        (JR.set-field! f_bubbleText this _labels)
        (JR.set-field! f_bubbleInitial this _initialValues)
        (jreturn this))))
    (define/public (jm_withBubbleColor_2 _background _tag)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_bubble this (GDChatBubble.jnew_2 _background _tag))
        (jreturn this))))
    (define/public (jm_bubbleString_1 _index)
    (let ([_label JR.null][_layer JR.null])
      (let/ec jreturn
        (when (>= _index (JR.length (JR.get-field f_bubbleText this)))
            (begin
            (jreturn "")))
        (set! _label (vector-ref (JR.get-field f_bubbleText this) _index))
        (when (= (JR.send (JR.get-field f_instances _label) jm_size_0) 0)
            (begin
            (set! _layer (JR.send _label jm_create_4 (JR.get-field f_state this) 0 0 (JR.send this jm_s_1 5)))
            (JR.send _layer jm_setText_1 (vector-ref (JR.get-field f_bubbleInitial this) _index))))
        (set! _layer (JR.send (JR.get-field f_instances _label) jm_get_1 0))
        (if (= _index 0)
            (begin
            (JR.set-field! f_chatBubble _layer (JR.get-field f_bubble this)))
            (begin
            (JR.send (JR.get-field f_bubble this) jm_nameLayer_1 _layer)
            (JR.send (JR.get-field f_gdObject _layer) jm_setX_1 (JR.i32 (- (JR.i32 (- (JR.get-field f_width (JR.get-field f_gdObject _layer)))) 32)))
            (JR.send _layer jm_updatePosition_0)))
        (jreturn (JR.send _layer jm_Text_0)))))
    (define/public (jm_withSatellite_1 _binding)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_creationBindings this) jm_add_1 _binding)
        (jreturn this))))
    (define/public (jm_withOrbit_8 _quantity _speed _radiusX _radiusY _spin _offset _depth _fillGap)
    (let ([_defaults JR.null])
      (let/ec jreturn
        (set! _defaults (GDInstructionState_Orbit.jnew_0))
        (JR.set-field! f_quantity _defaults _quantity)
        (JR.set-field! f_speed _defaults _speed)
        (JR.set-field! f_radiusX _defaults _radiusX)
        (JR.set-field! f_radiusY _defaults _radiusY)
        (JR.set-field! f_spin _defaults _spin)
        (JR.set-field! f_angle _defaults _offset)
        (JR.set-field! f_depth _defaults (JR.castIntegral 'INT _depth))
        (JR.set-field! f_fillGap _defaults _fillGap)
        (JR.set-field! f_orbitDefaults this _defaults)
        (jreturn this))))
    (define/public (jm_orbit_1 _layer)
    (let ([_behaviors JR.null][_name JR.null][_defaults JR.null][_initial JR.null][_orbit JR.null])
      (let/ec jreturn
        (when (not (JR.send (JR.get-field f_orbits (JR.get-field f_state this)) jm_containsKey_1 _layer))
            (begin
            (JR.send (JR.get-field f_orbits (JR.get-field f_state this)) jm_put_2 _layer (HashMap.jnew_0))))
        (set! _behaviors (JR.send (JR.get-field f_orbits (JR.get-field f_state this)) jm_get_1 _layer))
        (set! _name (JR.send this jm_p_1 1))
        (when (not (JR.send _behaviors jm_containsKey_1 _name))
            (begin
            (set! _defaults (JR.get-field f_orbitDefaults this))
            (set! _initial (GDInstructionState_Orbit.jnew_0))
            (JR.set-field! f_quantity _initial (JR.get-field f_quantity _defaults))
            (JR.set-field! f_speed _initial (JR.get-field f_speed _defaults))
            (JR.set-field! f_radiusX _initial (JR.get-field f_radiusX _defaults))
            (JR.set-field! f_radiusY _initial (JR.get-field f_radiusY _defaults))
            (JR.set-field! f_spin _initial (JR.get-field f_spin _defaults))
            (JR.set-field! f_angle _initial (JR.get-field f_angle _defaults))
            (JR.set-field! f_depth _initial (JR.get-field f_depth _defaults))
            (JR.set-field! f_fillGap _initial (JR.get-field f_fillGap _defaults))
            (JR.send _behaviors jm_put_2 _name _initial)))
        (set! _orbit (JR.send _behaviors jm_get_1 _name))
        (let ([jswitch (JR.substring (JR.get-field f_type this) (JR.i32 (+ (JR.lastIndexOf (JR.get-field f_type this) "::") 2)))]) (let/ec jbreak (letrec (
        [jcase1 (lambda () (void)
                (JR.set-field! f_radiusX _orbit (JR.send this jm_adjusted_2 (JR.get-field f_radiusX _orbit) 2))
                (jbreak (void)) (jcase2))]
        [jcase2 (lambda () (void)
                (JR.set-field! f_radiusY _orbit (JR.send this jm_adjusted_2 (JR.get-field f_radiusY _orbit) 2))
                (jbreak (void)) (jcase3))]
        [jcase3 (lambda () (void)
                (JR.set-field! f_quantity _orbit (JR.send this jm_adjusted_2 (JR.get-field f_quantity _orbit) 2))
                (jbreak (void)) (jcase4))]
        [jcase4 (lambda () (void)
                (JR.set-field! f_speed _orbit (JR.send this jm_adjusted_2 (JR.get-field f_speed _orbit) 2))
                (jbreak (void)) (jcase5))]
        [jcase5 (lambda () (void)
                (JR.set-field! f_spin _orbit (JR.send this jm_adjusted_2 (JR.get-field f_spin _orbit) 2))
                (jbreak (void)) (jcase6))]
        [jcase6 (lambda () (void)
                (when (not (JR.send (JR.get-field f_creationBindings this) jm_isEmpty_0))
                    (begin
                    (JR.send _orbit jm_animate_4 (JR.get-field f_state this) _layer (JR.send (JR.get-field f_creationBindings this) jm_get_1 0) (JR.send (JR.get-field f_util this) jm_TimeDelta_0))))
                (jbreak (void)) (jcase7))]
        [jcase7 (lambda () (void)
                (raise (JR.newException "IllegalArgumentException" (JR.get-field f_type this))))]) (cond
        [(or (equal? jswitch "SetRadiusX")) (jcase1)]
        [(or (equal? jswitch "SetRadiusY")) (jcase2)]
        [(or (equal? jswitch "SetQuantity")) (jcase3)]
        [(or (equal? jswitch "SetOrbitAngularSpeed")) (jcase4)]
        [(or (equal? jswitch "SetSpiningSpeed")) (jcase5)]
        [(or (equal? jswitch "AnimateOrbitingObjects")) (jcase6)] [else (jcase7)])))))))
    (define/public (jm_withJoystick_1 _binding)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_creationBindings this) jm_add_1 _binding)
        (jreturn this))))
    (define/public (jm_withPoint_2 _x _y)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_pointOffsetX this _x)
        (JR.set-field! f_pointOffsetY this _y)
        (jreturn this))))
    (define/public (jm_withInstanceFilters_2 _outputNode _inputs)
    (let ([_combined JR.null])
      (let/ec jreturn
        (when (>= _outputNode 0)
            (begin
            (JR.set-field! f_resultNode this _outputNode)))
        (if (= (JR.length (JR.get-field f_instanceFilters this)) 0)
            (begin
            (JR.set-field! f_instanceFilters this _inputs))
            (when (> (JR.length _inputs) 0)
            (begin
            (set! _combined (JR.newTypedArray #\I 0 (JR.i32 (+ (JR.length (JR.get-field f_instanceFilters this)) (JR.length _inputs)))))
            (JR.arraycopy (JR.get-field f_instanceFilters this) 0 _combined 0 (JR.length (JR.get-field f_instanceFilters this)))
            (JR.arraycopy _inputs 0 _combined (JR.length (JR.get-field f_instanceFilters this)) (JR.length _inputs))
            (JR.set-field! f_instanceFilters this _combined))))
        (jreturn this))))
    (define/public (jm_withPositionFilter_5 _target _horizontal _op _threshold _inverted)
    (let ()
      (let/ec jreturn
        (JR.send this jm_addPositionFilter_5 _target _horizontal _op _threshold _inverted)
        (jreturn this))))
    (define/public (jm_parameterCount_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.length (JR.get-field f_parameters this))))))
    (define/public (jm_p_1 _index)
    (let ([_value JR.null])
      (let/ec jreturn
        (set! _value (if (< _index (JR.length (JR.get-field f_parameters this))) (vector-ref (JR.get-field f_parameters this) _index) ""))
        (when (and (= (string-length _value) 0) (< _index (JR.length (JR.get-field f_behaviorDefaults this))))
            (begin
            (jreturn (vector-ref (JR.get-field f_behaviorDefaults this) _index))))
        (jreturn _value))))
    (define/public (jm_n_1 _index)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send this jm_number_1 (JR.send this jm_p_1 _index))))))
    (define/public (jm_s_1 _index)
    (let ([_expression JR.null][_comma JR.null][_source JR.null][_path JR.null][_layers JR.null][_anyType JR.null][_wrapper JR.null][_encoded JR.null])
      (let/ec jreturn
        (set! _expression (JR.send this jm_p_1 _index))
        (when (and (or (JR.startsWith _expression "ObjectVarToJSON(") (JR.startsWith _expression "this.gdUtil.ObjectVarToJSON(")) (JR.endsWith _expression ")"))
            (begin
            (set! _comma (JR.indexOf _expression (char->integer #\,)))
            (when (> _comma 0)
                (begin
                (set! _source (JR.send this jm_structurePath_1 (JR.substring _expression (JR.i32 (+ (JR.indexOf _expression (char->integer #\()) 1)) _comma)))
                (set! _path (JR.send this jm_structurePath_1 (JR.substring _expression (JR.i32 (+ _comma 1)) (JR.i32 (- (string-length _expression) 1)))))
                (set! _layers (ArrayList.jnew_0))
                (JR.send this jm_collect_2 _source _layers)
                (when (JR.send _layers jm_isEmpty_0)
                    (begin
                    (jreturn "")))
                (set! _anyType (JR.get-field f_gdObject (JR.send this jm_sourceLayer_1 _layers)))
                (when (not (JR.send (JR.get-field f_variables this) jm_has_2 _anyType _path))
                    (begin
                    (jreturn "")))
                (set! _wrapper (JSONArray.jnew_0))
                (JR.send _wrapper jm_put_1 (JR.send this jm_storageJson_1 (JR.send (JR.get-field f_variables this) jm_get_2 _anyType _path)))
                (set! _encoded (JR.send _wrapper jm_toString_0))
                (jreturn (JR.substring _encoded 1 (JR.i32 (- (string-length _encoded) 1))))))))
        (jreturn (JR.send this jm_text_1 _expression)))))
    (define/public (jm_executeAwaited_1 _continuation)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_state this) jm_request_7 (JR.send this jm_s_1 0) (JR.send this jm_s_1 1) (JR.send this jm_s_1 2) (JR.send this jm_s_1 3) (JR.send this jm_p_1 4) (JR.send this jm_p_1 5) _continuation)
        (jreturn #t))))
    (define/public (jm_execute_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send this jm_execute_2 (JR.i32 (- 1)) (GDInstruction.jstatic_NO_PICK))))))
    (define/public (jm_executeIndex_1 _index)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send this jm_execute_2 _index (GDInstruction.jstatic_NO_PICK))))))
    (define/public (jm_executePicked_1 _picked)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send this jm_execute_2 (JR.i32 (- 1)) _picked)))))
    (define/public (jm_executeLinkSource_2 _picked _slot)
    (let ()
      (let/ec jreturn
        (when (or (or (or (< _slot 0) (>= _slot (JR.length _picked))) (JR.null? (vector-ref _picked _slot))) (JR.send (vector-ref _picked _slot) jm_isDestroyed_0))
            (begin
            (jreturn #f)))
        (jreturn (JR.send this jm_execute_2 (JR.i32 (- 1)) (vector (vector-ref _picked _slot)))))))
    (define/public (jm_linkCreated_2 _created _source)
    (let ()
      (let/ec jreturn
        (when (or (or (or (JR.null? _created) (JR.null? _source)) (JR.send _created jm_isDestroyed_0)) (JR.send _source jm_isDestroyed_0))
            (begin
            (jreturn #f)))
        (GDInstruction.jm_link_2 _created _source)
        (jreturn #t))))
    (define/public (jm_scaleCreatedText_1 _created)
    (let ([_layer JR.null])
      (let/ec jreturn
        (JR.set-field! f_context this (GDInstruction.jstatic_NO_PICK))
        (JR.send (JR.get-field f_selection this) jm_clear_0)
        (let/ec jbreak (JR.forEach _created (lambda (_layer)
                (let/ec jcontinue
            (when (and (not (JR.null? _layer)) (not (JR.send _layer jm_isDestroyed_0)))
                (begin
                (JR.send (JR.get-field f_selection this) jm_add_1 _layer)))))))
        (begin
            (JR.set-field! f_selected this 0)
            (let/ec jbreak (let jloop () (when (< (JR.get-field f_selected this) (JR.send (JR.get-field f_selection this) jm_size_0))
                (let/ec jcontinue
            (JR.send this jm_change_1 (JR.send (JR.get-field f_selection this) jm_get_1 (JR.get-field f_selected this))))
                (JR.update! (JR.get-field f_selected this) jold (JR.i32 (+ jold 1))) (jloop)))))
        (jreturn (not (JR.send (JR.get-field f_selection this) jm_isEmpty_0))))))
    (define/public (jm_executeExtension_5 _names _objects _ints _longs _floats)
    (let ([_first JR.null][_argument JR.null][_length JR.null][_copy JR.null][_i JR.null])
      (let/ec jreturn
        (JR.send (JR.get-field f_arguments this) jm_clear_0)
        (set! _first (if (and (> (JR.length _names) 0) (JR.send (vector-ref _names 0) jm_isEmpty_0)) 1 0))
        (when (equal? (JR.get-field f_type this) "BuiltinAsync::ResolveAsyncEventsFunction")
            (begin
            (when (and (and (and (= _first 1) (not (JR.null? _objects))) (> (JR.length _objects) 0)) (is-a? (vector-ref _objects 0) Runnable%))
                (begin
                (JR.send (vector-ref _objects 0) jm_run_0)))
            (jreturn #t)))
        (begin
            (set! _i _first)
            (let/ec jbreak (let jloop () (when (< _i (JR.length _names))
                (let/ec jcontinue
            (if (and (and (not (JR.null? _objects)) (< _i (JR.length _objects))) (not (JR.null? (vector-ref _objects _i))))
                (begin
                (set! _argument (vector-ref _objects _i))
                (if (and (equal? (JR.get-field f_type this) "CopyArgumentToVariable2") (JR.send (JR.javaClass _argument) jm_isArray_0))
                    (begin
                    (set! _length (Array.jm_getLength_1 _argument))
                    (set! _copy (Array.jm_newInstance_2 (JR.send (JR.javaClass _argument) jm_getComponentType_0) _length))
                    (JR.arraycopy _argument 0 _copy 0 _length)
                    (JR.send (JR.get-field f_arguments this) jm_put_2 (vector-ref _names _i) _copy))
                    (begin
                    (JR.send (JR.get-field f_arguments this) jm_put_2 (vector-ref _names _i) _argument))))
                (if (and (not (JR.null? _ints)) (< _i (JR.length _ints)))
                (begin
                (JR.send (JR.get-field f_arguments this) jm_put_2 (vector-ref _names _i) (vector-ref _ints _i)))
                (if (and (not (JR.null? _floats)) (< _i (JR.length _floats)))
                (begin
                (JR.send (JR.get-field f_arguments this) jm_put_2 (vector-ref _names _i) (vector-ref _floats _i)))
                (when (and (not (JR.null? _longs)) (< _i (JR.length _longs)))
                (begin
                (JR.send (JR.get-field f_arguments this) jm_put_2 (vector-ref _names _i) (vector-ref _longs _i))))))))
                (set! _i (JR.i32 (+ _i 1))) (jloop)))))
        (jreturn (JR.send this jm_execute_0)))))
    (define/public (jm_storagePicked_2 _client _layers)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_context this _layers)
        (dynamic-wind void (lambda () (begin
            (jreturn (JR.send this jm_storage_1 _client))))
            (lambda ()
            (JR.set-field! f_context this (GDInstruction.jstatic_NO_PICK)))))))
    (define/public (jm_storageExists_1 _client)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send this jm_storagePicked_2 _client (GDInstruction.jstatic_NO_PICK))))))
    (define/public (jm_withSavedVariable_2 _name _global)
    (let ()
      (let/ec jreturn
        (when (eq? (JR.get-field f_saveBindings this) (GDInstruction.jstatic_NO_SAVE_BINDINGS))
            (begin
            (JR.set-field! f_saveBindings this (GDSceneSave_Definition.jnew_0))))
        (JR.send (JR.get-field f_saveBindings this) jm_variable_2 _name _global)
        (jreturn this))))
    (define/public (jm_withSavedSprite_4 _name _factory _standard _profiles)
    (let ()
      (let/ec jreturn
        (when (eq? (JR.get-field f_saveBindings this) (GDInstruction.jstatic_NO_SAVE_BINDINGS))
            (begin
            (JR.set-field! f_saveBindings this (GDSceneSave_Definition.jnew_0))))
        (JR.send (JR.get-field f_saveBindings this) jm_anyType_4 _name _factory _standard _profiles)
        (jreturn this))))
    (define/public (jm_storage_1 _client)
    (let ([_cache JR.null][_record JR.null][_current JR.null][_key JR.null][_split JR.null][_group JR.null][_text JR.null][_serialized JR.null][_path JR.null])
      (let/ec jreturn
        (when (or (equal? "SaveState::CreateGameSaveStateInStorage" (JR.get-field f_type this)) (equal? "SaveState::RestoreGameSaveStateFromStorage" (JR.get-field f_type this)))
            (begin
            (JR.send (JR.get-field f_saves (JR.get-field f_state this)) jm_run_8 (JR.get-field f_state this) (JR.get-field f_scene this) (JR.get-field f_game this) (JR.get-field f_saveBindings this) (JR.send this jm_s_1 1) (JR.send this jm_s_1 2) (equal? "SaveState::CreateGameSaveStateInStorage" (JR.get-field f_type this)) _client)
            (jreturn #t)))
        (when (equal? "DeleteFichier" (JR.get-field f_type this))
            (begin
            (JR.send (JR.get-field f_state this) jm_deleteStorage_2 (JR.send this jm_s_1 0) _client)
            (jreturn #t)))
        (set! _cache (equal? (JR.get-field f_type this) "LoadFile"))
        (set! _record (JR.send (JR.get-field f_state this) jm_load_3 (JR.send this jm_s_1 0) _client _cache))
        (when (equal? "GroupExists" (JR.get-field f_type this))
            (begin
            (set! _current _record)
            (set! _key (JR.send this jm_s_1 1))
            (let/ec jbreak (let jloop () (when (not (JR.send _current jm_has_1 _key))
                    (let/ec jcontinue
                (set! _split (JR.indexOf _key (char->integer #\/)))
                (when (< _split 0)
                    (begin
                    (jreturn #f)))
                (set! _group (JR.substring _key 0 _split))
                (when (or (not (JR.send _current jm_has_1 _group)) (not (is-a? (JR.send _current jm_get_1 _group) (JSONObject.jclassValue))))
                    (begin
                    (jreturn #f)))
                (set! _current (JR.send _current jm_getJSONObject_1 _group))
                (set! _key (JR.substring _key (JR.i32 (+ _split 1))))) (jloop))))
            (jreturn #t)))
        (when (equal? "EcrireFichierExp" (JR.get-field f_type this))
            (begin
            (JR.send (JR.get-field f_state this) jm_storeValue_5 (JR.send this jm_s_1 0) _record (JR.send this jm_s_1 1) (JR.send this jm_n_1 2) _client)
            (jreturn #t)))
        (when (equal? "EcrireFichierTxt" (JR.get-field f_type this))
            (begin
            (set! _text (JR.send this jm_p_1 2))
            (set! _serialized JR.null)
            (if (and (or (JR.startsWith _text "ToJSON(") (JR.startsWith _text "this.gdUtil.ToJSON(")) (JR.endsWith _text ")"))
                (begin
                (set! _path (JR.send this jm_structurePath_1 (JR.substring _text (JR.i32 (+ (JR.indexOf _text (char->integer #\()) 1)) (JR.i32 (- (string-length _text) 1)))))
                (set! _serialized (JR.toString (JR.send this jm_storageJson_1 (JR.send (JR.get-field f_variables this) jm_get_2 (JR.send this jm_owner_1 _path) _path)))))
                (begin
                (set! _serialized (JR.send this jm_s_1 2))))
            (JR.send (JR.get-field f_state this) jm_storeValue_5 (JR.send this jm_s_1 0) _record (JR.send this jm_s_1 1) _serialized _client)
            (jreturn #t)))
        (jreturn (or _cache (JR.send this jm_readNumber_2 _record (JR.send this jm_s_1 1)))))))
    (define/public (jm_storageJson_1 _value)
    (let ([_fields JR.null][_entry JR.null][_items JR.null][_index JR.null][_key JR.null][_field JR.null][_member JR.null])
      (let/ec jreturn
        (when (JR.null? _value)
            (begin
            (jreturn 0)))
        (when (is-a? _value Map%)
            (begin
            (set! _fields (JSONObject.jnew_0))
            (let/ec jbreak (JR.forEach (JR.send _value jm_entrySet_0) (lambda (_entry)
                    (let/ec jcontinue
                (JR.send _fields jm_put_2 (JR.toString (JR.send _entry jm_getKey_0)) (JR.send this jm_storageJson_1 (JR.send _entry jm_getValue_0)))))))
            (jreturn _fields)))
        (when (JR.send (JR.javaClass _value) jm_isArray_0)
            (begin
            (set! _items (JSONArray.jnew_0))
            (begin
                (set! _index 0)
                (let/ec jbreak (let jloop () (when (< _index (Array.jm_getLength_1 _value))
                    (let/ec jcontinue
                (JR.send _items jm_put_1 (JR.send this jm_storageJson_1 (Array.jm_get_2 _value _index))))
                    (set! _index (JR.i32 (+ _index 1))) (jloop)))))
            (jreturn _items)))
        (when (is-a? _value (GDStructure.jclassValue))
            (begin
            (set! _fields (JSONObject.jnew_0))
            (let/ec jbreak (JR.forEach (JR.send (JR.javaClass _value) jm_getDeclaredFields_0) (lambda (_field)
                    (let/ec jcontinue
                (set! _key (JR.send _field jm_getName_0))
                (when (or (or (or (not (Modifier.jm_isPublic_1 (JR.send _field jm_getModifiers_0))) (Modifier.jm_isStatic_1 (JR.send _field jm_getModifiers_0))) (JR.send _field jm_isSynthetic_0)) (and (JR.endsWith _key "Index") (JR.send (JR.get-field f_variables this) jm_has_2 _value (JR.substring _key 0 (JR.i32 (- (string-length _key) 5))))))
                    (begin
                    (jcontinue (void))))
                (when (and (not (JR.endsWith _key "JSONObject")) (not (JR.endsWith _key "JSONArray")))
                    (begin
                    (JR.send _fields jm_put_2 _key (JR.send this jm_storageJson_1 (JR.send _field jm_get_1 _value)))))))))
            (let/ec jbreak (JR.forEach (JR.send (JR.get-field f_variables this) jm_structureKeys_2 _value (JR.newArray JR.null 0)) (lambda (_member)
                    (let/ec jcontinue
                (when (not (JR.send _fields jm_has_1 _member))
                    (begin
                    (JR.send _fields jm_put_2 _member (JR.send this jm_storageJson_1 (JR.send (JR.get-field f_variables this) jm_get_2 _value _member)))))))))
            (jreturn _fields)))
        (jreturn _value))))
    (define/public (jm_readNumber_2 _record _path)
    (let ([_current JR.null][_key JR.null][_slash JR.null][_segment JR.null][_value JR.null][_number JR.null])
      (let/ec jreturn
        (set! _current _record)
        (set! _key _path)
        (let/ec jbreak (let jloop () (when (not (JR.send _current jm_has_1 _key))
                (let/ec jcontinue
            (set! _slash (JR.indexOf _key (char->integer #\/)))
            (when (< _slash 0)
                (begin
                (jreturn #f)))
            (set! _segment (JR.substring _key 0 _slash))
            (when (or (not (JR.send _current jm_has_1 _segment)) (not (is-a? (JR.send _current jm_get_1 _segment) (JSONObject.jclassValue))))
                (begin
                (jreturn #f)))
            (set! _current (JR.send _current jm_getJSONObject_1 _segment))
            (set! _key (JR.substring _key (JR.i32 (+ _slash 1))))) (jloop))))
        (when (is-a? (JR.send _current jm_get_1 _key) (JSONObject.jclassValue))
            (begin
            (set! _current (JR.send _current jm_getJSONObject_1 _key))
            (set! _key "value")
            (when (not (JR.send _current jm_has_1 _key))
                (begin
                (jreturn #f)))))
        (set! _value (JR.send _current jm_get_1 _key))
        (when (or (equal? "ReadStringFromStorage" (JR.get-field f_type this)) (equal? "LireFichierTxt" (JR.get-field f_type this)))
            (begin
            (JR.send (JR.get-field f_variables this) jm_set_3 (JR.send this jm_owner_1 (JR.send this jm_p_1 3)) (JR.send this jm_p_1 3) (JR.toString _value))
            (jreturn #t)))
        (when (and (not (real? _value)) (not (string? _value)))
            (begin
            (jreturn #f)))
        (set! _number 0.0)
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "NumberFormatException")) (lambda (jerror) (let ([_invalid (JR.caughtThrowable jerror)])
            (jreturn #f)))])
            (set! _number (Double.jm_parseDouble_1 (JR.toString _value))))
        (when (or (Double.jm_isNaN_1 _number) (Double.jm_isInfinite_1 _number))
            (begin
            (jreturn #f)))
        (JR.send (JR.get-field f_variables this) jm_set_3 (JR.get-field f_scene this) (JR.send this jm_p_1 3) _number)
        (jreturn #t))))
    (define/public (jm_copyToArgument_2 _argument _source)
    (let ([_target JR.null][_owner JR.null][_copy JR.null][_path JR.null][_destination JR.null])
      (let/ec jreturn
        (set! _target (JR.send (JR.get-field f_arguments this) jm_get_1 (GDInstructionOperands.jm_unquote_1 _argument)))
        (when (JR.null? _target)
            (begin
            (jreturn #f)))
        (set! _owner (if (equal? (JR.get-field f_type this) "CopyVariableToArgument") (JR.get-field f_scene this) (JR.send this jm_owner_1 _source)))
        (when (not (JR.send (JR.get-field f_variables this) jm_has_2 _owner _source))
            (begin
            (jreturn #f)))
        (set! _copy (GDInstruction.jm_copyValue_1 (JR.send (JR.get-field f_variables this) jm_get_2 _owner _source)))
        (when (string? _target)
            (begin
            (set! _path _target)
            (JR.send (JR.get-field f_variables this) jm_set_3 (JR.send this jm_owner_1 _path) _path _copy)
            (jreturn #t)))
        (when (and (is-a? _target Map%) (is-a? _copy Map%))
            (begin
            (set! _destination _target)
            (JR.send _destination jm_clear_0)
            (JR.send _destination jm_putAll_1 _copy)
            (jreturn #t)))
        (when (and (is-a? _target ArrayList%) (is-a? _copy ArrayList%))
            (begin
            (set! _destination _target)
            (JR.send _destination jm_clear_0)
            (JR.send _destination jm_addAll_1 _copy)
            (jreturn #t)))
        (when (and (and (eq? (JR.javaClass _target) (JR.javaClass _copy)) (JR.send (JR.javaClass _target) jm_isArray_0)) (eq? (Array.jm_getLength_1 _target) (Array.jm_getLength_1 _copy)))
            (begin
            (JR.arraycopy _copy 0 _target 0 (Array.jm_getLength_1 _copy))
            (jreturn #t)))
        (jreturn #f))))
    (define/public (jm_adjusted_1 _original)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send this jm_adjusted_2 _original 2)))))
    (define/public (jm_adjusted_2 _original _operator)
    (let ([_delta JR.null])
      (let/ec jreturn
        (set! _delta (JR.send this jm_n_1 (JR.i32 (+ _operator 1))))
        (let ([jswitch (JR.send this jm_p_1 _operator)]) (let/ec jbreak (letrec (
        [jcase1 (lambda () (void)
                (jreturn (+ _original _delta)) (jcase2))]
        [jcase2 (lambda () (void)
                (jreturn (- _original _delta)) (jcase3))]
        [jcase3 (lambda () (void)
                (jreturn (* _original _delta)) (jcase4))]
        [jcase4 (lambda () (void)
                (jreturn (if (= _delta 0.0) _original (JR.fdiv _original _delta))) (jcase5))]
        [jcase5 (lambda () (void)
                (jreturn _delta) (jcase6))]
        [jcase6 (lambda () (void)
                (raise (JR.newException "IllegalArgumentException" (JR.concat "Audio operator " (JR.str (JR.send this jm_p_1 _operator))))))]) (cond
        [(or (equal? jswitch "+")) (jcase1)]
        [(or (equal? jswitch "-")) (jcase2)]
        [(or (equal? jswitch "*")) (jcase3)]
        [(or (equal? jswitch "/")) (jcase4)]
        [(or (equal? jswitch "=")) (jcase5)] [else (jcase6)])))))))
    (define/public (jm_adjustAudioChannel_0)
    (let ([_index JR.null][_channel JR.null][_music JR.null][_volume JR.null][_rounded JR.null][_position JR.null])
      (let/ec jreturn
        (set! _index (JR.castIntegral 'INT (JR.send this jm_n_1 1)))
        (set! _channel (JR.send (if (or (or (equal? "ModPlayingOffsetSoundChannel" (JR.get-field f_type this)) (equal? "SetSoundChannelPitch" (JR.get-field f_type this))) (equal? "SetSoundChannelVolume" (JR.get-field f_type this))) (JR.get-field f_soundChannels (JR.get-field f_game this)) (JR.get-field f_musicChannels (JR.get-field f_game this))) jm_get_1 _index))
        (when (JR.null? _channel)
            (begin
            (jreturn #f)))
        (if (or (equal? "ModPitchMusicChannel" (JR.get-field f_type this)) (equal? "SetSoundChannelPitch" (JR.get-field f_type this)))
            (begin
            (GDGlobals.jm_applyPitch_2 (JR.get-field f_player _channel) (JR.send this jm_adjusted_1 (GDGlobals.jm_pitch_1 _channel))))
            (if (JR.startsWith (JR.get-field f_type this) "ModPlayingOffset")
            (begin
            (set! _position (JR.send this jm_adjusted_1 (/ (JR.toDouble (JR.send (JR.get-field f_player _channel) jm_getMediaTime_0)) 1000000.0)))
            (JR.send (JR.get-field f_player _channel) jm_setMediaTime_1 (JR.castIntegral 'LONG (JR.i32 (* (max 0 _position) 1000000)))))
            (begin
            (set! _music _channel)
            (set! _volume (max 0 (min 100 (JR.send this jm_adjusted_1 (+ (JR.get-field f_volume _music) (JR.get-field f_volumeFraction _music))))))
            (set! _rounded (JR.castIntegral 'INT (JR.round JR.d2l _volume)))
            (when (not (= _rounded (JR.get-field f_volume _music)))
                (begin
                (JR.send _music jm_setVolume_1 _rounded)))
            (JR.set-field! f_volume _music _rounded)
            (JR.set-field! f_volumeFraction _music (- _volume (JR.toDouble _rounded))))))
        (jreturn #t))))
    (define/public (jm_toggle_2 _owner _path)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_variables this) jm_set_3 _owner _path (not (JR.equals #t (JR.send (JR.get-field f_variables this) jm_get_2 _owner _path)))))))
    (define/public (jm_matches_2 _left _op)
    (let ()
      (let/ec jreturn
        (jreturn (GDInstructionOperands.jm_compare_3 _left (JR.send this jm_p_1 _op) (JR.send this jm_n_1 (JR.i32 (+ _op 1))))))))
    (define/public (jm_readStructure_2 _destination _source)
    (let ([_child JR.null][_value JR.null][_nested JR.null][_key JR.null])
      (let/ec jreturn
        (let/ec jbreak (JR.forEach (JR.send _source jm_keysAsArray_0) (lambda (_key)
                (let/ec jcontinue
            (set! _child (JR.toString _key))
            (set! _value (JR.send _source jm_get_1 _child))
            (when (and (is-a? _value (JSONObject.jclassValue)) (JR.send (JR.get-field f_variables this) jm_has_2 _destination _child))
                (begin
                (set! _nested (JR.send (JR.get-field f_variables this) jm_get_2 _destination _child))
                (when (and (and (not (string? _nested)) (not (real? _nested))) (not (boolean? _nested)))
                    (begin
                    (JR.send this jm_readStructure_2 _nested _value)
                    (jcontinue (void))))))
            (JR.send (JR.get-field f_variables this) jm_set_3 _destination _child (JR.send this jm_jsonValue_1 _value)))))))))
    (define/public (jm_jsonValue_1 _item)
    (let ([_structure JR.null][_array JR.null][_values JR.null][_i JR.null])
      (let/ec jreturn
        (when (eq? _item (JSONObject.jstatic_NULL))
            (begin
            (jreturn "")))
        (when (is-a? _item (JSONObject.jclassValue))
            (begin
            (set! _structure (HashMap.jnew_0))
            (JR.send this jm_readStructure_2 _structure _item)
            (jreturn _structure)))
        (when (is-a? _item (JSONArray.jclassValue))
            (begin
            (set! _array _item)
            (set! _values (JR.newArray JR.null (JR.valueCall _array 'jm_length_0)))
            (begin
                (set! _i 0)
                (let/ec jbreak (let jloop () (when (< _i (JR.valueCall _array 'jm_length_0))
                    (let/ec jcontinue
                (vector-set! _values _i (JR.send this jm_jsonValue_1 (JR.send _array jm_get_1 _i))))
                    (set! _i (JR.i32 (+ _i 1))) (jloop)))))
            (jreturn _values)))
        (jreturn _item))))
    (define/public (jm_followGroup_0)
    (let ([_layerName JR.null][_left JR.null][_top JR.null][_right JR.null][_bottom JR.null][_anyType JR.null][_layer JR.null][_width JR.null][_height JR.null][_wrapper JR.null][_maximum JR.null][_speed JR.null][_ratio JR.null][_screenWidth JR.null][_screenHeight JR.null][_targetZoom JR.null])
      (let/ec jreturn
        (JR.send this jm_collect_2 (JR.send this jm_p_1 1) (JR.get-field f_selection this))
        (when (JR.send (JR.get-field f_selection this) jm_isEmpty_0)
            (begin
            (jreturn #f)))
        (set! _layerName (JR.get-field f_gdLayerName (JR.get-field f_gdObject (JR.send (JR.get-field f_selection this) jm_get_1 0))))
        (set! _left (Double.jstatic_POSITIVE_INFINITY))
        (set! _top (Double.jstatic_POSITIVE_INFINITY))
        (set! _right (Double.jstatic_NEGATIVE_INFINITY))
        (set! _bottom (Double.jstatic_NEGATIVE_INFINITY))
        (let/ec jbreak (JR.forEach (JR.get-field f_selection this) (lambda (_layer)
                (let/ec jcontinue
            (when (JR.send _layer jm_isDestroyed_0)
                (begin
                (jcontinue (void))))
            (set! _anyType (JR.get-field f_gdObject _layer))
            (set! _left (min _left (GDInstructionOperands.jm_property_2 _anyType "BoundingBoxLeft")))
            (set! _top (min _top (GDInstructionOperands.jm_property_2 _anyType "BoundingBoxTop")))
            (set! _right (max _right (GDInstructionOperands.jm_property_2 _anyType "BoundingBoxRight")))
            (set! _bottom (max _bottom (GDInstructionOperands.jm_property_2 _anyType "BoundingBoxBottom")))))))
        (when (not (Double.jm_isFinite_1 _left))
            (begin
            (jreturn #f)))
        (set! _width (+ (- _right _left) (* 2.0 (JR.send this jm_n_1 2))))
        (set! _height (+ (- _bottom _top) (* 2.0 (JR.send this jm_n_1 3))))
        (set! _wrapper (equal? (JR.get-field f_type this) "FollowObjectsWithCamera::FollowObjectsWithCamera"))
        (set! _maximum (JR.send this jm_n_1 (if _wrapper 5 4)))
        (set! _speed (JR.send this jm_n_1 (if _wrapper 8 5)))
        (set! _ratio (if (> _speed 0.0) _speed 0.05))
        (set! _screenWidth (JR.send (JR.get-field f_util this) jm_SceneWindowWidth_0))
        (set! _screenHeight (JR.send (JR.get-field f_util this) jm_SceneWindowHeight_0))
        (set! _targetZoom (min (if (= _maximum 0.0) (JR.toDouble 1) _maximum) (min (JR.idiv _screenWidth (max 1 _width)) (JR.idiv _screenHeight (max 1 _height)))))
        (JR.send (JR.get-field f_variables this) jm_set_3 (JR.get-field f_scene this) "__FollowObjects.CameraWidth" _width)
        (JR.send (JR.get-field f_variables this) jm_set_3 (JR.get-field f_scene this) "__FollowObjects.CameraHeight" _height)
        (JR.send (JR.get-field f_variables this) jm_set_3 (JR.get-field f_scene this) "__FollowObjects.CameraZoom" _targetZoom)
        (JR.send (JR.get-field f_state this) jm_easeView_5 _layerName (/ (- (+ _left _right) (JR.toDouble _screenWidth)) 2.0) (/ (- (+ _top _bottom) (JR.toDouble _screenHeight)) 2.0) _targetZoom _ratio)
        (jreturn #t))))
    (define/public (jm_copyView_0)
    (let ([_source JR.null][_destination JR.null][_left JR.null][_top JR.null])
      (let/ec jreturn
        (set! _source (JR.send this jm_s_1 1))
        (set! _destination (JR.send this jm_s_1 3))
        (set! _left (if (JR.send this jm_copySetting_1 5) (JR.send (JR.get-field f_state this) jm_cameraLeft_1 _source) (JR.send (JR.get-field f_state this) jm_cameraLeft_1 _destination)))
        (set! _top (if (JR.send this jm_copySetting_1 6) (JR.send (JR.get-field f_state this) jm_cameraTop_1 _source) (JR.send (JR.get-field f_state this) jm_cameraTop_1 _destination)))
        (JR.send (JR.get-field f_state this) jm_centerWorldView_3 _destination _left _top)
        (when (JR.send this jm_copySetting_1 7)
            (begin
            (JR.send (JR.get-field f_state this) jm_setCameraZoom_2 _destination (JR.send (JR.get-field f_state this) jm_cameraZoom_1 _source))))
        (when (JR.send this jm_copySetting_1 8)
            (begin
            (JR.send (JR.get-field f_cameraAngles (JR.get-field f_state this)) jm_put_2 _destination (JR.send (JR.get-field f_cameraAngles (JR.get-field f_state this)) jm_getOrDefault_2 _source 0.0))))
        (jreturn #t))))
    (define/public (jm_copySetting_1 _index)
    (let ([_flag JR.null])
      (let/ec jreturn
        (set! _flag (JR.send this jm_p_1 _index))
        (jreturn (or (or (or (= (string-length _flag) 0) (JR.equalsIgnoreCase "yes" _flag)) (JR.equalsIgnoreCase "true" _flag)) (JR.equalsIgnoreCase "oui" _flag))))))
    (define/public (jm_travel_2 _index _picked)
    (let ([_actor JR.null][_minimum JR.null][_maximum JR.null][_distance JR.null][_spread JR.null][_direction JR.null])
      (let/ec jreturn
        (JR.send this jm_collect_2 (JR.send this jm_p_1 1) (JR.get-field f_selection this))
        (when (JR.send (JR.get-field f_selection this) jm_isEmpty_0)
            (begin
            (jreturn #f)))
        (begin
            (JR.set-field! f_selected this 0)
            (let/ec jbreak (let jloop () (when (< (JR.get-field f_selected this) (JR.send (JR.get-field f_selection this) jm_size_0))
                (let/ec jcontinue
            (set! _actor (JR.send (JR.get-field f_selection this) jm_get_1 (JR.get-field f_selected this)))
            (when (and (>= _index 0) (not (= _index (JR.get-field f_selected this))))
                (begin
                (jcontinue (void))))
            (when (and (> (JR.length _picked) 0) (not (eq? _actor (JR.send this jm_sourceLayerForTravel_1 _picked))))
                (begin
                (jcontinue (void))))
            (when (or (> (JR.send (JR.get-field f_paths (JR.get-field f_state this)) jm_speed_1 _actor) 0.0) (JR.send (JR.get-field f_paths (JR.get-field f_state this)) jm_found_1 _actor))
                (begin
                (jcontinue (void))))
            (set! _minimum (JR.castIntegral 'INT (abs (JR.send this jm_n_1 3))))
            (set! _maximum (JR.castIntegral 'INT (abs (JR.send this jm_n_1 4))))
            (set! _distance (JR.send (JR.get-field f_util this) jm_RandomInRange_2 (if (= _minimum 0) 100 _minimum) (if (= _maximum 0) 200 _maximum)))
            (set! _spread (JR.castIntegral 'INT (* 180.0 (- 1.0 (JR.send this jm_n_1 6)))))
            (set! _direction (toRadians (+ (JR.send this jm_n_1 5) (JR.toDouble (JR.send (JR.get-field f_util this) jm_RandomInRange_2 (JR.i32 (- _spread)) _spread)))))
            (JR.send (JR.get-field f_paths (JR.get-field f_state this)) jm_destination_3 _actor (JR.i32 (+ (JR.send _actor jm_getXP_0) (JR.castIntegral 'INT (JR.round JR.d2l (* (JR.toDouble _distance) (cos _direction)))))) (JR.i32 (+ (JR.send _actor jm_getYP_0) (JR.castIntegral 'INT (JR.round JR.d2l (* (JR.toDouble _distance) (sin _direction))))))))
                (JR.update! (JR.get-field f_selected this) jold (JR.i32 (+ jold 1))) (jloop)))))
        (jreturn #t))))
    (define/public (jm_sourceLayerForTravel_1 _picked)
    (let ([_layer JR.null])
      (let/ec jreturn
        (let/ec jbreak (JR.forEach _picked (lambda (_layer)
                (let/ec jcontinue
            (when (and (not (JR.null? _layer)) (JR.send (JR.get-field f_selection this) jm_contains_1 _layer))
                (begin
                (jreturn _layer)))))))
        (jreturn (JR.send (JR.get-field f_selection this) jm_get_1 (JR.get-field f_selected this))))))
    (define/public (jm_withSceneCondition_2 _node _count)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_behaviorExpressions this) jm_put_2 (JR.get-field f_type this) _node)
        (JR.set-field! f_sceneConditionArguments this _count)
        (jreturn this))))
    (define/public (jm_evaluateSceneCondition_2 _index _picked)
    (let ([_node JR.null][_layer JR.null][_i JR.null])
      (let/ec jreturn
        (set! _node (JR.send (JR.get-field f_behaviorExpressions this) jm_get_1 (JR.get-field f_type this)))
        (when (= (JR.get-field f_sceneConditionArguments this) 0)
            (begin
            (JR.send _node jm_processExtensionParams_4 (JR.newArray JR.null 1) (JR.newTypedArray #\I 0 1) (JR.newTypedArray #\J 0 1) (JR.newTypedArray #\F 0.0 1))
            (jreturn (not (eq? (JR.get-field f_inverted this) (JR.equals #t (JR.send _node jm_getReturnValue_0)))))))
        (JR.send this jm_collect_2 (JR.send this jm_p_1 1) (JR.get-field f_selection this))
        (begin
            (set! _i 0)
            (let/ec jbreak (let jloop () (when (< _i (JR.send (JR.get-field f_selection this) jm_size_0))
                (let/ec jcontinue
            (set! _layer (JR.send (JR.get-field f_selection this) jm_get_1 _i))
            (when (and (>= _index 0) (not (= _index _i)))
                (begin
                (jcontinue (void))))
            (when (and (> (JR.length _picked) 0) (not (eq? (JR.send this jm_sourceLayer_1 (JR.get-field f_selection this)) _layer)))
                (begin
                (jcontinue (void))))
            (JR.send _node jm_processExtensionParams_4 (vector "" _layer) (JR.newTypedArray #\I 0 2) (JR.newTypedArray #\J 0 2) (JR.newTypedArray #\F 0.0 2))
            (when (JR.equals #t (JR.send _node jm_getReturnValue_0))
                (begin
                (jreturn (not (JR.get-field f_inverted this))))))
                (set! _i (JR.i32 (+ _i 1))) (jloop)))))
        (jreturn (JR.get-field f_inverted this)))))
    (define/public (jm_withSettingsClient_1 _client)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_dialogs (JR.get-field f_state this)) jm_bind_1 _client)
        (jreturn this))))
    (define/public (jm_withFloatingLabel_2 _distance _seconds)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_noticeDistance this _distance)
        (JR.set-field! f_noticeSeconds this _seconds)
        (jreturn this))))
    (define/public (jm_afterDirectoryCreation_1 _result)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_directoryResult this _result)
        (jreturn this))))
    (define/public (jm_transition_1 _start)
    (let ([_matched JR.null][_color JR.null][_layer JR.null])
      (let/ec jreturn
        (JR.send this jm_collect_2 (JR.send this jm_p_1 0) (JR.get-field f_selection this))
        (set! _matched #f)
        (let/ec jbreak (JR.forEach (JR.get-field f_selection this) (lambda (_layer)
                (let/ec jcontinue
            (when (JR.send _layer jm_isDestroyed_0)
                (begin
                (jcontinue (void))))
            (if (not _start)
                (begin
                (set! _matched (JR.bor _matched (and (not (= (JR.length (JR.get-field f_transition _layer)) 0)) (JR.send (vector-ref (JR.get-field f_transition _layer) 0) jm_ended_0)))))
                (when (or (= (JR.length (JR.get-field f_transition _layer)) 0) (JR.send (vector-ref (JR.get-field f_transition _layer) 0) jm_ended_0))
                (begin
                (set! _color (JR.send this jm_s_1 2))
                (JR.set-field! f_transition _layer (vector (GDFlashTransition.jnew_6 (JR.get-field f_state this) (if (= (string-length _color) 0) 0 (GDRichText.jm_rgb_1 _color)) (JR.send this jm_n_1 3) (JR.send this jm_s_1 4) (JR.send this jm_s_1 5) (if (= (string-length (JR.send this jm_p_1 6)) 0) 255 (JR.castIntegral 'INT (JR.send this jm_n_1 6))))))
                (set! _matched #t))))))))
        (jreturn (not (eq? (JR.get-field f_inverted this) _matched))))))
    (define/public (jm_dialogueBox_0)
    (let ([_operation JR.null][_frame JR.null][_matches JR.null][_box JR.null][_layer JR.null])
      (let/ec jreturn
        (JR.send this jm_collect_2 (JR.send this jm_p_1 0) (JR.get-field f_selection this))
        (set! _operation (JR.substring (JR.get-field f_type this) (JR.i32 (+ (JR.lastIndexOf (JR.get-field f_type this) "::") 2))))
        (set! _frame (JR.send (JR.get-field f_state this) jm_frameIndex_0))
        (set! _matches #f)
        (let/ec jbreak (JR.forEach (JR.get-field f_selection this) (lambda (_layer)
                (let/ec jcontinue
            (set! _box (JR.get-field f_dialogueBox _layer))
            (when (eq? _box (GDDialogueBox.jstatic_EMPTY))
                (begin
                (jcontinue (void))))
            (JR.send _box jm_input_2 (JR.get-field f_state this) _layer)
            (let ([jswitch _operation]) (let/ec jbreak (letrec (
            [jcase1 (lambda () (void)
                    (set! _matches (JR.bor _matches (JR.send _box jm_isOpen_0)))
                    (jcontinue (void)) (jcase2))]
            [jcase2 (lambda () (void)
                    (set! _matches (JR.bor _matches (JR.send _box jm_typing_0)))
                    (jcontinue (void)) (jcase3))]
            [jcase3 (lambda () (void)
                    (set! _matches (JR.bor _matches (JR.send _box jm_waiting_0)))
                    (jcontinue (void)) (jcase4))]
            [jcase4 (lambda () (void)
                    (set! _matches (JR.bor _matches (JR.send _box jm_finished_1 _frame)))
                    (jcontinue (void)) (jcase5))]
            [jcase5 (lambda () (void)
                    (set! _matches (JR.bor _matches (JR.send _box jm_advanced_1 _frame)))
                    (jcontinue (void)) (jcase6))]
            [jcase6 (lambda () (void)
                    (set! _matches (JR.bor _matches (JR.send _box jm_typed_1 _frame)))
                    (jcontinue (void)) (jcase7))]
            [jcase7 (lambda () (void)
                    (set! _matches (JR.bor _matches (JR.send _box jm_chose_1 _frame)))
                    (jcontinue (void)) (jcase8))]
            [jcase8 (lambda () (void)
                    (set! _matches (JR.bor _matches (and (JR.send _box jm_chose_1 _frame) (JR.equals (JR.send _box jm_picked_1 _frame) (JR.send this jm_s_1 1)))))
                    (jcontinue (void)) (jcase9))]
            [jcase9 (lambda () (void)
                    (JR.send _box jm_open_1 (JR.get-field f_state this))
                    (jbreak (void)) (jcase10))]
            [jcase10 (lambda () (void)
                    (JR.send _box jm_close_1 (JR.get-field f_state this))
                    (jbreak (void)) (jcase11))]
            [jcase11 (lambda () (void)
                    (JR.send _box jm_clear_0)
                    (jbreak (void)) (jcase12))]
            [jcase12 (lambda () (void)
                    (JR.send _box jm_skip_0)
                    (jbreak (void)) (jcase13))]
            [jcase13 (lambda () (void)
                    (JR.send _box jm_advance_1 (JR.get-field f_state this))
                    (jbreak (void)) (jcase14))]
            [jcase14 (lambda () (void)
                (void) (jcase15))]
            [jcase15 (lambda () (void)
                    (JR.send _box jm_addLine_5 (JR.get-field f_state this) (JR.send this jm_s_1 1) (JR.send this jm_s_1 2) (JR.send this jm_s_1 3) (equal? _operation "ShowLine"))
                    (jbreak (void)) (jcase16))]
            [jcase16 (lambda () (void)
                    (JR.send _box jm_addChoice_2 (JR.send this jm_s_1 1) (JR.send this jm_s_1 2))
                    (jbreak (void)) (jcase17))]
            [jcase17 (lambda () (void)
                    (JR.send _box jm_setSpeed_1 (JR.send this jm_n_1 1))
                    (jbreak (void)) (jcase18))]
            [jcase18 (lambda () (void)
                    (JR.send _box jm_setPause_2 (JR.get-field f_state this) (or (JR.equalsIgnoreCase "yes" (JR.send this jm_p_1 1)) (Boolean.jm_parseBoolean_1 (JR.send this jm_p_1 1))))
                    (jbreak (void)) (jcase19))]
            [jcase19 (lambda () (void)
                    (JR.send _box jm_setPortrait_1 (or (JR.equalsIgnoreCase "yes" (JR.send this jm_p_1 1)) (Boolean.jm_parseBoolean_1 (JR.send this jm_p_1 1))))
                    (jbreak (void)) (jcase20))]
            [jcase20 (lambda () (void)
                    (jreturn #f))]) (cond
            [(or (equal? jswitch "IsOpen")) (jcase1)]
            [(or (equal? jswitch "IsTyping")) (jcase2)]
            [(or (equal? jswitch "IsWaitingForChoice")) (jcase3)]
            [(or (equal? jswitch "WasFinished")) (jcase4)]
            [(or (equal? jswitch "HasJustAdvanced")) (jcase5)]
            [(or (equal? jswitch "WasTypedCharacter")) (jcase6)]
            [(or (equal? jswitch "WasChoicePicked")) (jcase7)]
            [(or (equal? jswitch "IsChoicePicked")) (jcase8)]
            [(or (equal? jswitch "Open")) (jcase9)]
            [(or (equal? jswitch "Close")) (jcase10)]
            [(or (equal? jswitch "Clear")) (jcase11)]
            [(or (equal? jswitch "SkipTyping")) (jcase12)]
            [(or (equal? jswitch "Advance")) (jcase13)]
            [(or (equal? jswitch "AddLine")) (jcase14)]
            [(or (equal? jswitch "ShowLine")) (jcase15)]
            [(or (equal? jswitch "AddChoice")) (jcase16)]
            [(or (equal? jswitch "SetTypingSpeed")) (jcase17)]
            [(or (equal? jswitch "SetShouldPauseGame")) (jcase18)]
            [(or (equal? jswitch "SetShouldShowPortrait")) (jcase19)] [else (jcase20)]))))
            (set! _matches #t)))))
        (jreturn (not (eq? (JR.get-field f_inverted this) _matches))))))
    (define/public (jm_withGamepadTester_5 _controls _width _height _sceneWidth _sceneHeight)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_testerControls this _controls)
        (JR.set-field! f_testerWidth this _width)
        (JR.set-field! f_testerHeight this _height)
        (JR.set-field! f_testerSceneWidth this _sceneWidth)
        (JR.set-field! f_testerSceneHeight this _sceneHeight)
        (jreturn this))))
    (define/public (jm_weaponHud_0)
    (let ([_operation JR.null][_matched JR.null][_hud JR.null][_layer JR.null])
      (let/ec jreturn
        (JR.send this jm_collect_2 (JR.send this jm_p_1 0) (JR.get-field f_selection this))
        (set! _operation (JR.substring (JR.get-field f_type this) (JR.i32 (+ (JR.lastIndexOf (JR.get-field f_type this) "::") 2))))
        (set! _matched #f)
        (let/ec jbreak (JR.forEach (JR.get-field f_selection this) (lambda (_layer)
                (let/ec jcontinue
            (set! _hud (JR.get-field f_weaponHud _layer))
            (when (eq? _hud (GDWeaponHud.jstatic_EMPTY))
                (begin
                (jcontinue (void))))
            (let ([jswitch _operation]) (let/ec jbreak (letrec (
            [jcase1 (lambda () (void)
                    (set! _matched (JR.bor _matched (JR.send _hud jm_changed_2 (JR.get-field f_state this) _layer)))
                    (jcontinue (void)) (jcase2))]
            [jcase2 (lambda () (void)
                    (JR.send _hud jm_setSlot_6 (JR.castIntegral 'INT (JR.send this jm_n_1 1)) (JR.send this jm_s_1 3) (JR.castIntegral 'INT (JR.send this jm_n_1 5)) (JR.castIntegral 'INT (JR.send this jm_n_1 6)) (JR.castIntegral 'INT (JR.send this jm_n_1 7)) (or (equal? "yes" (JR.send this jm_p_1 8)) (Boolean.jm_parseBoolean_1 (JR.send this jm_p_1 8))))
                    (jbreak (void)) (jcase3))]
            [jcase3 (lambda () (void)
                    (JR.send _hud jm_select_2 (JR.castIntegral 'INT (JR.send this jm_n_1 1)) (JR.send (JR.get-field f_state this) jm_frameIndex_0))
                    (jbreak (void)) (jcase4))]
            [jcase4 (lambda () (void)
                    (JR.send _hud jm_ammo_3 (JR.castIntegral 'INT (JR.send this jm_n_1 1)) (JR.castIntegral 'INT (JR.send this jm_n_1 2)) (JR.castIntegral 'INT (JR.send this jm_n_1 3)))
                    (jbreak (void)) (jcase5))]
            [jcase5 (lambda () (void)
                    (JR.send _hud jm_reload_2 (JR.send this jm_n_1 1) (JR.send this jm_n_1 2))
                    (jbreak (void)) (jcase6))]
            [jcase6 (lambda () (void)
                (void) (jcase7))]
            [jcase7 (lambda () (void)
                    (JR.send _hud jm_flash_2 (JR.currentTimeMillis) (equal? _operation "TriggerEmptyFlash"))
                    (jbreak (void)) (jcase8))]
            [jcase8 (lambda () (void)
                    (jreturn #f))]) (cond
            [(or (equal? jswitch "WasWeaponChanged")) (jcase1)]
            [(or (equal? jswitch "SetSlot")) (jcase2)]
            [(or (equal? jswitch "SelectSlot")) (jcase3)]
            [(or (equal? jswitch "SetAmmo")) (jcase4)]
            [(or (equal? jswitch "SetReloadTimeLeft")) (jcase5)]
            [(or (equal? jswitch "TriggerFireFlash")) (jcase6)]
            [(or (equal? jswitch "TriggerEmptyFlash")) (jcase7)] [else (jcase8)]))))
            (set! _matched #t)))))
        (jreturn (not (eq? (JR.get-field f_inverted this) _matched))))))
    (define/public (jm_upgradePicker_0)
    (let ([_operation JR.null][_frame JR.null][_matches JR.null][_picker JR.null][_layer JR.null])
      (let/ec jreturn
        (JR.send this jm_collect_2 (JR.send this jm_p_1 0) (JR.get-field f_selection this))
        (set! _operation (JR.substring (JR.get-field f_type this) (JR.i32 (+ (JR.lastIndexOf (JR.get-field f_type this) "::") 2))))
        (set! _frame (JR.send (JR.get-field f_state this) jm_frameIndex_0))
        (set! _matches #f)
        (let/ec jbreak (JR.forEach (JR.get-field f_selection this) (lambda (_layer)
                (let/ec jcontinue
            (set! _picker (JR.get-field f_upgradePicker _layer))
            (when (eq? _picker (GDUpgradePicker.jstatic_EMPTY))
                (begin
                (jcontinue (void))))
            (JR.send _picker jm_input_2 (JR.get-field f_state this) _layer)
            (let ([jswitch _operation]) (let/ec jbreak (letrec (
            [jcase1 (lambda () (void)
                    (set! _matches (JR.bor _matches (JR.send _picker jm_isOpen_0)))
                    (jcontinue (void)) (jcase2))]
            [jcase2 (lambda () (void)
                    (set! _matches (JR.bor _matches (JR.send _picker jm_wasPicked_1 _frame)))
                    (jcontinue (void)) (jcase3))]
            [jcase3 (lambda () (void)
                    (set! _matches (JR.bor _matches (JR.send _picker jm_picked_2 _frame (JR.send this jm_s_1 1))))
                    (jcontinue (void)) (jcase4))]
            [jcase4 (lambda () (void)
                    (set! _matches (JR.bor _matches (JR.send _picker jm_rerolled_1 _frame)))
                    (jcontinue (void)) (jcase5))]
            [jcase5 (lambda () (void)
                    (JR.send _picker jm_clear_0)
                    (jbreak (void)) (jcase6))]
            [jcase6 (lambda () (void)
                    (JR.send _picker jm_add_7 (JR.send this jm_s_1 1) (JR.send this jm_s_1 2) (JR.send this jm_s_1 3) (JR.send this jm_s_1 4) (JR.send this jm_s_1 5) (JR.send this jm_s_1 6) (JR.send this jm_s_1 7))
                    (jbreak (void)) (jcase7))]
            [jcase7 (lambda () (void)
                    (JR.set-field! f_title _picker (JR.send this jm_s_1 1))
                    (jbreak (void)) (jcase8))]
            [jcase8 (lambda () (void)
                    (JR.set-field! f_subtitle _picker (JR.send this jm_s_1 1))
                    (jbreak (void)) (jcase9))]
            [jcase9 (lambda () (void)
                    (JR.set-field! f_rerollText _picker (JR.send this jm_s_1 1))
                    (jbreak (void)) (jcase10))]
            [jcase10 (lambda () (void)
                    (JR.set-field! f_rerolls _picker (max 0 (JR.castIntegral 'INT (JR.send this jm_n_1 1))))
                    (jbreak (void)) (jcase11))]
            [jcase11 (lambda () (void)
                    (JR.send _picker jm_open_1 (JR.get-field f_state this))
                    (jbreak (void)) (jcase12))]
            [jcase12 (lambda () (void)
                    (JR.send _picker jm_close_1 (JR.get-field f_state this))
                    (jbreak (void)) (jcase13))]
            [jcase13 (lambda () (void)
                    (jreturn #f))]) (cond
            [(or (equal? jswitch "IsOpen")) (jcase1)]
            [(or (equal? jswitch "WasCardPicked")) (jcase2)]
            [(or (equal? jswitch "IsCardPicked")) (jcase3)]
            [(or (equal? jswitch "WasRerolled")) (jcase4)]
            [(or (equal? jswitch "Clear")) (jcase5)]
            [(or (equal? jswitch "AddCard")) (jcase6)]
            [(or (equal? jswitch "SetTitle")) (jcase7)]
            [(or (equal? jswitch "SetSubtitle")) (jcase8)]
            [(or (equal? jswitch "SetRerollText")) (jcase9)]
            [(or (equal? jswitch "SetRerollCount")) (jcase10)]
            [(or (equal? jswitch "Open")) (jcase11)]
            [(or (equal? jswitch "Close")) (jcase12)] [else (jcase13)]))))
            (set! _matches #t)))))
        (jreturn (not (eq? (JR.get-field f_inverted this) _matches))))))
    (define/public (jm_inventory_0)
    (let ([_op JR.null][_matched JR.null][_shop JR.null][_source JR.null][_values JR.null][_row JR.null][_i JR.null][_path JR.null][_id JR.null][_item JR.null][_layer JR.null])
      (let/ec jreturn
        (JR.send this jm_collect_2 (JR.send this jm_p_1 0) (JR.get-field f_selection this))
        (set! _op (JR.substring (JR.get-field f_type this) (JR.i32 (+ (JR.lastIndexOf (JR.get-field f_type this) "::") 2))))
        (set! _matched #f)
        (let/ec jbreak (JR.forEach (JR.get-field f_selection this) (lambda (_layer)
                (let/ec jcontinue
            (set! _shop (JR.get-field f_shop _layer))
            (when (eq? _shop (GDShopDialog.jstatic_EMPTY))
                (begin
                (jcontinue (void))))
            (JR.send _shop jm_input_2 (JR.get-field f_state this) _layer)
            (let ([jswitch _op]) (let/ec jbreak (letrec (
            [jcase1 (lambda () (void)
                    (set! _matched (JR.bor _matched (JR.send _layer jm_isVisible_0)))
                    (jcontinue (void)) (jcase2))]
            [jcase2 (lambda () (void)
                    (set! _matched (JR.bor _matched (not (JR.send (JR.send _shop jm_bought_0) jm_isEmpty_0))))
                    (jcontinue (void)) (jcase3))]
            [jcase3 (lambda () (void)
                    (set! _matched (JR.bor _matched (JR.equals (JR.send _shop jm_bought_0) (JR.send this jm_s_1 1))))
                    (jcontinue (void)) (jcase4))]
            [jcase4 (lambda () (void)
                    (set! _matched (JR.bor _matched (not (JR.send (JR.send _shop jm_failure_0) jm_isEmpty_0))))
                    (jcontinue (void)) (jcase5))]
            [jcase5 (lambda () (void)
                    (set! _matched (JR.bor _matched (JR.send _shop jm_closed_1 (JR.send (JR.get-field f_state this) jm_frameIndex_0))))
                    (jcontinue (void)) (jcase6))]
            [jcase6 (lambda () (void)
                    (set! _matched (JR.bor _matched (and (JR.send _shop jm_known_1 (JR.send this jm_s_1 1)) (JR.get-field f_locked (JR.send _shop jm_item_1 (JR.send this jm_s_1 1))))))
                    (jcontinue (void)) (jcase7))]
            [jcase7 (lambda () (void)
                    (JR.send _shop jm_open_2 _layer (JR.send (JR.get-field f_state this) jm_frameIndex_0))
                    (jbreak (void)) (jcase8))]
            [jcase8 (lambda () (void)
                    (set! _matched (JR.bor _matched (JR.send this jm_matches_2 (JR.send _shop jm_amount_0) 1)))
                    (jcontinue (void)) (jcase9))]
            [jcase9 (lambda () (void)
                    (JR.send _shop jm_amount_1 (JR.castIntegral 'INT (JR.send this jm_adjusted_2 (JR.send _shop jm_amount_0) 1)))
                    (jbreak (void)) (jcase10))]
            [jcase10 (lambda () (void)
                    (JR.send _shop jm_amount_1 (JR.castIntegral 'INT (JR.send this jm_n_1 1)))
                    (jbreak (void)) (jcase11))]
            [jcase11 (lambda () (void)
                    (JR.send _shop jm_money_2 (JR.send this jm_s_1 1) (JR.castIntegral 'INT (JR.send this jm_n_1 2)))
                    (jbreak (void)) (jcase12))]
            [jcase12 (lambda () (void)
                    (JR.send _shop jm_add_6 (JR.send this jm_s_1 1) (JR.send this jm_s_1 2) (JR.send this jm_s_1 3) (JR.castIntegral 'INT (JR.send this jm_n_1 4)) (JR.send this jm_s_1 5) (JR.send this jm_s_1 6))
                    (jbreak (void)) (jcase13))]
            [jcase13 (lambda () (void)
                    (set! _source (JR.send this jm_p_1 1))
                    (set! _values (JR.send (JR.get-field f_variables this) jm_get_2 (JR.send this jm_owner_1 _source) _source))
                    (begin
                        (set! _i 0)
                        (let/ec jbreak (let jloop () (when (JR.send (JR.get-field f_variables this) jm_has_2 _values (JR.str _i))
                            (let/ec jcontinue
                        (set! _row (JR.send (JR.get-field f_variables this) jm_get_2 _values (JR.str _i)))
                        (JR.send _shop jm_add_6 (JR.toString (JR.send (JR.get-field f_variables this) jm_get_2 _row "Id")) (JR.toString (JR.send (JR.get-field f_variables this) jm_get_2 _row "Title")) (JR.toString (JR.send (JR.get-field f_variables this) jm_get_2 _row "Description")) (JR.castIntegral 'INT (JR.send this jm_numericVariable_2 _row "Price")) (JR.toString (JR.send (JR.get-field f_variables this) jm_get_2 _row "Icon")) (JR.toString (JR.send (JR.get-field f_variables this) jm_get_2 _row "Category"))))
                            (set! _i (JR.i32 (+ _i 1))) (jloop)))))
                    (jbreak (void)) (jcase14))]
            [jcase14 (lambda () (void)
                (void) (jcase15))]
            [jcase15 (lambda () (void)
                    (set! _path (JR.concat (JR.str (JR.send this jm_p_1 1)) ".ShopInventory"))
                    (if (equal? "SaveToVariable" _op)
                        (begin
                        (JR.send (JR.get-field f_variables this) jm_set_3 (JR.send this jm_owner_1 _path) _path (JR.send _shop jm_save_0)))
                        (when (JR.send (JR.get-field f_variables this) jm_has_2 (JR.send this jm_owner_1 _path) _path)
                        (begin
                        (JR.send _shop jm_load_1 (JR.toString (JR.send (JR.get-field f_variables this) jm_get_2 (JR.send this jm_owner_1 _path) _path))))))
                    (jbreak (void)) (jcase16))]
            [jcase16 (lambda () (void)
                    (set! _id (JR.send this jm_s_1 1))
                    (when (not (JR.send _shop jm_known_1 _id))
                        (begin
                        (jcontinue (void))))
                    (set! _item (JR.send _shop jm_item_1 _id))
                    (let ([jswitch _op]) (let/ec jbreak (letrec (
                    [jcase1 (lambda () (void)
                            (JR.set-field! f_max _item (max 0 (JR.castIntegral 'INT (JR.send this jm_n_1 2))))
                            (jbreak (void)) (jcase2))]
                    [jcase2 (lambda () (void)
                            (JR.set-field! f_level _item (max 0 (JR.castIntegral 'INT (JR.send this jm_n_1 2))))
                            (jbreak (void)) (jcase3))]
                    [jcase3 (lambda () (void)
                            (JR.set-field! f_multiplier _item (max 0 (JR.send this jm_n_1 2)))
                            (jbreak (void)) (jcase4))]
                    [jcase4 (lambda () (void)
                            (JR.set-field! f_currency _item (JR.send this jm_s_1 2))
                            (jbreak (void)) (jcase5))]
                    [jcase5 (lambda () (void)
                            (JR.set-field! f_equip _item (or (equal? "yes" (JR.send this jm_p_1 2)) (Boolean.jm_parseBoolean_1 (JR.send this jm_p_1 2))))
                            (jbreak (void)) (jcase6))]
                    [jcase6 (lambda () (void)
                            (JR.send _shop jm_equip_1 _item)
                            (jbreak (void)) (jcase7))]
                    [jcase7 (lambda () (void)
                            (JR.set-field! f_locked _item (or (equal? "yes" (JR.send this jm_p_1 2)) (Boolean.jm_parseBoolean_1 (JR.send this jm_p_1 2))))
                            (JR.set-field! f_lockReason _item (JR.send this jm_s_1 3))
                            (jbreak (void)) (jcase8))]
                    [jcase8 (lambda () (void)
                            (jreturn #f))]) (cond
                    [(or (equal? jswitch "SetItemMaxLevel")) (jcase1)]
                    [(or (equal? jswitch "SetItemLevel")) (jcase2)]
                    [(or (equal? jswitch "SetItemPriceMultiplier")) (jcase3)]
                    [(or (equal? jswitch "SetItemCurrency")) (jcase4)]
                    [(or (equal? jswitch "SetItemCanBeEquipped")) (jcase5)]
                    [(or (equal? jswitch "EquipItem")) (jcase6)]
                    [(or (equal? jswitch "LockItem")) (jcase7)] [else (jcase8)]))))
                    (jbreak (void)))]) (cond
            [(or (equal? jswitch "IsOpen")) (jcase1)]
            [(or (equal? jswitch "IsItemBought")) (jcase2)]
            [(or (equal? jswitch "WasItemBought")) (jcase3)]
            [(or (equal? jswitch "IsPurchaseFailed")) (jcase4)]
            [(or (equal? jswitch "WasClosed")) (jcase5)]
            [(or (equal? jswitch "IsItemLocked")) (jcase6)]
            [(or (equal? jswitch "Open")) (jcase7)]
            [(or (equal? jswitch "Amount")) (jcase8)]
            [(or (equal? jswitch "SetAmount")) (jcase9)]
            [(or (equal? jswitch "SetAmountInstantly")) (jcase10)]
            [(or (equal? jswitch "SetMoney")) (jcase11)]
            [(or (equal? jswitch "AddItem")) (jcase12)]
            [(or (equal? jswitch "AddItemsFromVariable")) (jcase13)]
            [(or (equal? jswitch "SaveToVariable")) (jcase14)]
            [(or (equal? jswitch "LoadFromVariable")) (jcase15)] [else (jcase16)]))))
            (set! _matched #t)))))
        (jreturn (not (eq? (JR.get-field f_inverted this) _matched))))))
    (define/public (jm_dialog_0)
    (let ([_operation JR.null][_matched JR.null][_dialog JR.null][_layer JR.null])
      (let/ec jreturn
        (when (equal? (JR.get-field f_type this) "SettingsDialog::IsToggleOn")
            (begin
            (jreturn (not (eq? (JR.get-field f_inverted this) (>= (JR.send (JR.get-field f_dialogs (JR.get-field f_state this)) jm_number_1 (JR.send this jm_s_1 1)) 0.5))))))
        (when (equal? (JR.get-field f_type this) "SettingsDialog::ChoiceValue")
            (begin
            (jreturn (not (eq? (JR.get-field f_inverted this) (GDInstructionOperands.jm_compare_3 (JR.send (JR.send (JR.get-field f_dialogs (JR.get-field f_state this)) jm_label_1 (JR.send this jm_s_1 3)) jm_compareTo_1 (JR.send this jm_s_1 2)) (JR.send this jm_p_1 1) 0))))))
        (JR.send this jm_collect_2 (JR.send this jm_p_1 0) (JR.get-field f_selection this))
        (set! _operation (JR.substring (JR.get-field f_type this) (JR.i32 (+ (JR.lastIndexOf (JR.get-field f_type this) "::") 2))))
        (set! _matched #f)
        (let/ec jbreak (JR.forEach (JR.get-field f_selection this) (lambda (_layer)
                (let/ec jcontinue
            (set! _dialog (JR.get-field f_dialog _layer))
            (when (eq? _dialog (GDSettingsDialog.jstatic_EMPTY))
                (begin
                (jcontinue (void))))
            (JR.send _dialog jm_input_2 (JR.get-field f_state this) _layer)
            (let ([jswitch _operation]) (let/ec jbreak (letrec (
            [jcase1 (lambda () (void)
                    (JR.send _dialog jm_slider_9 (JR.get-field f_state this) (JR.send this jm_s_1 1) (JR.send this jm_s_1 2) (JR.send this jm_n_1 3) (JR.send this jm_n_1 4) (JR.send this jm_n_1 5) (JR.send this jm_n_1 6) (JR.send this jm_s_1 7) (JR.send this jm_s_1 8))
                    (jbreak (void)) (jcase2))]
            [jcase2 (lambda () (void)
                    (JR.send _dialog jm_choice_6 (JR.get-field f_state this) (JR.send this jm_s_1 1) (JR.send this jm_s_1 2) (JR.send this jm_s_1 3) (JR.castIntegral 'INT (JR.send this jm_n_1 4)) (JR.send this jm_s_1 5))
                    (jbreak (void)) (jcase3))]
            [jcase3 (lambda () (void)
                    (JR.send _dialog jm_toggle_5 (JR.get-field f_state this) (JR.send this jm_s_1 1) (JR.send this jm_s_1 2) (or (JR.equalsIgnoreCase "yes" (JR.send this jm_p_1 3)) (Boolean.jm_parseBoolean_1 (JR.send this jm_p_1 3))) (JR.send this jm_s_1 4))
                    (jbreak (void)) (jcase4))]
            [jcase4 (lambda () (void)
                    (JR.send _dialog jm_describe_2 (JR.send this jm_s_1 1) (JR.send this jm_s_1 2))
                    (jbreak (void)) (jcase5))]
            [jcase5 (lambda () (void)
                    (JR.send _dialog jm_open_2 (JR.get-field f_state this) _layer)
                    (jbreak (void)) (jcase6))]
            [jcase6 (lambda () (void)
                    (set! _matched (JR.bor _matched (JR.send _layer jm_isVisible_0)))
                    (jcontinue (void)) (jcase7))]
            [jcase7 (lambda () (void)
                    (set! _matched (JR.bor _matched (JR.send _dialog jm_wasClosed_1 (JR.send (JR.get-field f_state this) jm_frameIndex_0))))
                    (jcontinue (void)) (jcase8))]
            [jcase8 (lambda () (void)
                    (set! _matched (JR.bor _matched (JR.send _dialog jm_changed_1 (JR.send (JR.get-field f_state this) jm_frameIndex_0))))
                    (jcontinue (void)) (jcase9))]
            [jcase9 (lambda () (void)
                    (set! _matched (JR.bor _matched (JR.send _dialog jm_moved_1 (JR.send (JR.get-field f_state this) jm_frameIndex_0))))
                    (jcontinue (void)) (jcase10))]
            [jcase10 (lambda () (void)
                    (set! _matched (JR.bor _matched (JR.send _dialog jm_clicked_1 (JR.send this jm_s_1 1))))
                    (jcontinue (void)) (jcase11))]
            [jcase11 (lambda () (void)
                    (jreturn #f))]) (cond
            [(or (equal? jswitch "AddSlider")) (jcase1)]
            [(or (equal? jswitch "AddChoice")) (jcase2)]
            [(or (equal? jswitch "AddToggle")) (jcase3)]
            [(or (equal? jswitch "SetDescription")) (jcase4)]
            [(or (equal? jswitch "Open")) (jcase5)]
            [(or (equal? jswitch "IsOpen")) (jcase6)]
            [(or (equal? jswitch "WasClosed")) (jcase7)]
            [(or (equal? jswitch "WasAnySettingChanged")) (jcase8)]
            [(or (equal? jswitch "IsSelectionMoved")) (jcase9)]
            [(or (equal? jswitch "IsButtonClicked")) (jcase10)] [else (jcase11)]))))
            (set! _matched #t)))))
        (jreturn (not (eq? (JR.get-field f_inverted this) _matched))))))
    (define/public (jm_withAbsorptionSlots_2 _source _target)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_absorptionSource this _source)
        (JR.set-field! f_absorptionTarget this _target)
        (jreturn this))))
    (define/public (jm_execute_2 _index _picked)
    (let ([_operation JR.null][_key JR.null][_value JR.null][_bird JR.null][_radius JR.null][_weight JR.null][_obstacles JR.null][_obstacle JR.null][_x JR.null][_y JR.null][_target JR.null][_accepted JR.null][_gameOver JR.null][_dialogLayer JR.null][_matched JR.null][_layer JR.null][_label JR.null][_name JR.null][_check JR.null][_clicked JR.null][_menu JR.null][_choice JR.null][_pending JR.null][_unit JR.null][_candidate JR.null][_i JR.null][_requested JR.null][_created JR.null][_boxes JR.null][_painter JR.null][_triggers JR.null][_save JR.null][_exists JR.null][_horizontal JR.null][_vertical JR.null][_selectedOwner JR.null][_owner JR.null][_present JR.null][_targets JR.null][_copies JR.null][_rectangle JR.null][_masks JR.null][_masked JR.null][_painters JR.null][_sceneFlag JR.null][_flagValue JR.null][_actualFlag JR.null][_targetLayer JR.null][_children JR.null][_destination JR.null][_globalFlag JR.null][_activeFlag JR.null][_button JR.null][_otherButton JR.null][_playback JR.null][_channel JR.null][_music JR.null][_angleLayer JR.null][_previousAngle JR.null][_angleValue JR.null][_soundIndex JR.null][_reference JR.null][_left JR.null][_stringField JR.null][_stringOwner JR.null][_currentText JR.null][_serialized JR.null][_parsed JR.null][_destinationPath JR.null][_destinationOwner JR.null][_globalTextPath JR.null][_fieldDot JR.null][_rootField JR.null][_textPath JR.null][_textPrefix JR.null][_numericPath JR.null][_next JR.null][_accumulate JR.null][_stored JR.null][_prior JR.null][_result JR.null][_written JR.null][_field JR.null][_root JR.null][_priorChildValue JR.null][_path JR.null][_variableOwner JR.null][_oldValue JR.null][_previous JR.null][_operand JR.null][_touchScreenFactory JR.null][_end JR.null][_animationIndex JR.null][_frame JR.null][_player JR.null][_controllerPlayer JR.null][_controllerType JR.null][_controllerName JR.null][_length JR.null][_offset JR.null][_requireHit JR.null][_pointX JR.null][_pointY JR.null][_matchRequired JR.null][_visibleOnly JR.null][_joystickPressed JR.null][_joystick JR.null][_swipe JR.null][_booleanOwner JR.null][_current JR.null][_variable JR.null][_item JR.null][_itemCount JR.null][_first JR.null][_parents JR.null][_matches JR.null][_found JR.null][_attached JR.null][_parent JR.null][_child JR.null][_destinationsForDistance JR.null][_distanceLimit JR.null][_dx JR.null][_dy JR.null][_to JR.null][_from JR.null][_sources JR.null][_source JR.null][_linked JR.null][_foundLink JR.null][_linkedPartners JR.null][_partner JR.null][_linkedOwner JR.null][_partners JR.null][_nearest JR.null][_second JR.null][_sprites JR.null][_focus JR.null][_camera JR.null][_width JR.null][_height JR.null][_top JR.null][_physicsTarget JR.null][_sign JR.null][_scale JR.null][_layerScale JR.null])
      (let/ec jreturn
        (JR.set-field! f_context this _picked)
        (JR.send (JR.get-field f_selection this) jm_clear_0)
        (JR.set-field! f_selected this 0)
        (when (and (not (= (string-length (JR.get-field f_directoryResult this)) 0)) (not (JR.equals (GDDirectories.jstatic_OK) (JR.send (JR.get-field f_variables this) jm_get_2 (JR.get-field f_scene this) (JR.get-field f_directoryResult this)))))
            (begin
            (jreturn #f)))
        (when (or (or (or (equal? (JR.get-field f_type this) "Absorbus::PlaceImage") (equal? (JR.get-field f_type this) "Absorbus::RemoveWithImage")) (equal? (JR.get-field f_type this) "Absorbus::Absorb")) (equal? (JR.get-field f_type this) "Absorbus::AreGoingNearer"))
            (begin
            (jreturn (not (eq? (JR.get-field f_inverted this) (GDAbsorbus.jm_execute_5 this (JR.get-field f_type this) _picked (JR.get-field f_absorptionSource this) (JR.get-field f_absorptionTarget this)))))))
        (when (JR.startsWith (JR.get-field f_type this) "JointConnector::")
            (begin
            (jreturn (GDJointConnector.jm_execute_4 this (JR.get-field f_type this) _picked _index))))
        (when (or (equal? (JR.get-field f_type this) "DungeonGenerator::GenerateDungeonRooms") (equal? (JR.get-field f_type this) "DungeonGenerator::GenerateDungeonCave"))
            (begin
            (jreturn (GDDungeonGenerator.jm_generate_4 this (JR.endsWith (JR.get-field f_type this) "Cave") (JR.get-field f_namedObjects this) (JR.get-field f_dungeonImages this)))))
        (when (equal? (JR.get-field f_type this) "DungeonGenerator::IsRoomEntrance")
            (begin
            (JR.send this jm_collect_2 (JR.send this jm_p_1 1) (JR.get-field f_selection this))
            (jreturn (not (eq? (JR.get-field f_inverted this) (and (not (JR.send (JR.get-field f_selection this) jm_isEmpty_0)) (not (= (JR.send this jm_numericVariable_2 (JR.get-field f_gdObject (JR.send this jm_sourceLayer_1 (JR.get-field f_selection this))) "__DungeonGenerator.IsRoomEntrance") 0.0))))))))
        (when (JR.startsWith (JR.get-field f_type this) "DialogueTree::")
            (begin
            (jreturn (not (eq? (JR.get-field f_inverted this) (JR.send (JR.get-field f_dialogue (JR.get-field f_state this)) jm_execute_3 this (JR.substring (JR.get-field f_type this) (string-length "DialogueTree::")) (JR.send (JR.get-field f_state this) jm_frameIndex_0)))))))
        (when (JR.startsWith (JR.get-field f_type this) "BoidsMovement::BoidsMovement::")
            (begin
            (set! _operation (JR.substring (JR.get-field f_type this) (JR.i32 (+ (JR.lastIndexOf (JR.get-field f_type this) "::") 2))))
            (if (equal? "MoveToObject" _operation)
                (begin
                (JR.send this jm_collect_2 (JR.send this jm_p_1 2) (JR.get-field f_selection this))
                (when (JR.send (JR.get-field f_selection this) jm_isEmpty_0)
                    (begin
                    (jreturn #f)))
                (set! _target (JR.send (JR.get-field f_selection this) jm_get_1 0))
                (JR.send this jm_collect_2 (JR.send this jm_p_1 0) (JR.get-field f_selection this))
                (set! _weight (JR.send this jm_n_1 3))
                (let/ec jbreak (JR.forEach (JR.get-field f_selection this) (lambda (_bird)
                        (let/ec jcontinue
                    (JR.send (JR.get-field f_flock (JR.get-field f_state this)) jm_seek_3 _bird _target _weight))))))
                (if (equal? "MoveToPosition" _operation)
                (begin
                (set! _x (JR.send this jm_n_1 2))
                (set! _y (JR.send this jm_n_1 3))
                (set! _weight (JR.send this jm_n_1 4))
                (JR.send this jm_collect_2 (JR.send this jm_p_1 0) (JR.get-field f_selection this))
                (let/ec jbreak (JR.forEach (JR.get-field f_selection this) (lambda (_bird)
                        (let/ec jcontinue
                    (JR.send (JR.get-field f_flock (JR.get-field f_state this)) jm_seek_4 _bird _x _y _weight))))))
                (if (equal? "AvoidObject" _operation)
                (begin
                (set! _radius (JR.send this jm_n_1 3))
                (set! _weight (JR.send this jm_n_1 4))
                (set! _obstacles (ArrayList.jnew_0))
                (JR.send this jm_collect_2 (JR.send this jm_p_1 2) _obstacles)
                (JR.send this jm_collect_2 (JR.send this jm_p_1 0) (JR.get-field f_selection this))
                (let/ec jbreak (JR.forEach (JR.get-field f_selection this) (lambda (_bird)
                        (let/ec jcontinue
                    (let/ec jbreak (JR.forEach _obstacles (lambda (_obstacle)
                            (let/ec jcontinue
                        (when (not (eq? _bird _obstacle))
                            (begin
                            (JR.send (JR.get-field f_flock (JR.get-field f_state this)) jm_avoid_5 _bird (JR.send (JR.get-field f_gdObject _obstacle) jm_CenterX_0) (JR.send (JR.get-field f_gdObject _obstacle) jm_CenterY_0) _radius _weight))))))))))))
                (when (JR.startsWith _operation "Set")
                (begin
                (JR.send this jm_collect_2 (JR.send this jm_p_1 0) (JR.get-field f_selection this))
                (set! _key (JR.substring _operation 3))
                (set! _value (JR.send this jm_n_1 2))
                (let/ec jbreak (JR.forEach (JR.get-field f_selection this) (lambda (_bird)
                        (let/ec jcontinue
                    (JR.send (JR.get-field f_flock (JR.get-field f_state this)) jm_set_3 _bird _key _value))))))))))
            (jreturn #t)))
        (when (or (equal? (JR.get-field f_type this) "GameOverDialog::GameOverDialog::SetScore") (equal? (JR.get-field f_type this) "GameOverDialog::GameOverDialog::IsRetryClicked"))
            (begin
            (JR.send this jm_collect_2 (JR.send this jm_p_1 0) (JR.get-field f_selection this))
            (set! _accepted #f)
            (let/ec jbreak (JR.forEach (JR.get-field f_selection this) (lambda (_dialogLayer)
                    (let/ec jcontinue
                (set! _gameOver (JR.get-field f_gameOverDialog _dialogLayer))
                (when (eq? _gameOver (GDGameOverDialog.jstatic_EMPTY))
                    (begin
                    (jcontinue (void))))
                (if (JR.endsWith (JR.get-field f_type this) "::SetScore")
                    (begin
                    (JR.send _gameOver jm_setScore_1 (JR.castIntegral 'INT (JR.send this jm_n_1 1)))
                    (set! _accepted #t))
                    (begin
                    (set! _accepted (JR.bor _accepted (JR.send _gameOver jm_retryClicked_2 (JR.get-field f_state this) _dialogLayer)))))))))
            (jreturn (not (eq? (JR.get-field f_inverted this) _accepted)))))
        (when (and (JR.get-field f_enabled (JR.get-field f_quests (JR.get-field f_state this))) (or (or (or (or (or (or (JR.startsWith (JR.get-field f_type this) "InventoryUI::") (JR.startsWith (JR.get-field f_type this) "Objectives::")) (JR.startsWith (JR.get-field f_type this) "ObjectiveMarker::")) (JR.startsWith (JR.get-field f_type this) "PauseMenu::PauseDialog::")) (equal? (JR.get-field f_type this) "Inventories::SetItemCount")) (equal? (JR.get-field f_type this) "Inventories::SetIsItemEquipped")) (equal? (JR.get-field f_type this) "Inventories::RemoveItem")))
            (begin
            (jreturn (not (eq? (JR.get-field f_inverted this) (JR.send (JR.get-field f_quests (JR.get-field f_state this)) jm_process_2 this (JR.get-field f_type this)))))))
        (when (JR.startsWith (JR.get-field f_type this) "CharacterSelector::CharacterSelector::")
            (begin
            (JR.send this jm_collect_2 (JR.send this jm_p_1 0) (JR.get-field f_selection this))
            (set! _operation (JR.substring (JR.get-field f_type this) (JR.i32 (+ (JR.lastIndexOf (JR.get-field f_type this) "::") 2))))
            (set! _matched #f)
            (let/ec jbreak (JR.forEach (JR.get-field f_selection this) (lambda (_layer)
                    (let/ec jcontinue
                (when (not (eq? (JR.get-field f_characterSelector _layer) (GDCharacterSelector.jstatic_EMPTY)))
                    (begin
                    (set! _matched (JR.bor _matched (JR.send (JR.get-field f_characterSelector _layer) jm_process_3 this _layer _operation)))))))))
            (jreturn (not (eq? (JR.get-field f_inverted this) _matched)))))
        (when (JR.startsWith (JR.get-field f_type this) "WeaponHUD::WeaponHUD::")
            (begin
            (jreturn (JR.send this jm_weaponHud_0))))
        (when (JR.startsWith (JR.get-field f_type this) "UpgradePicker::UpgradePicker::")
            (begin
            (jreturn (JR.send this jm_upgradePicker_0))))
        (when (JR.startsWith (JR.get-field f_type this) "DialogueBox::DialogueBox::")
            (begin
            (jreturn (JR.send this jm_dialogueBox_0))))
        (when (equal? (JR.get-field f_type this) "FlashTransitionPainter::FlashTransitionPainter::PaintEffect")
            (begin
            (jreturn (JR.send this jm_transition_1 #t))))
        (when (equal? (JR.get-field f_type this) "FlashTransitionPainter::FlashTransitionPainter::PaintEffectIsEnd")
            (begin
            (jreturn (JR.send this jm_transition_1 #f))))
        (when (or (JR.startsWith (JR.get-field f_type this) "Shop::ShopDialog::") (JR.startsWith (JR.get-field f_type this) "Shop::CurrencyCounter::"))
            (begin
            (jreturn (JR.send this jm_inventory_0))))
        (when (equal? (JR.get-field f_type this) "FloatingText::FloatingText::SetText")
            (begin
            (JR.send this jm_collect_2 (JR.send this jm_p_1 0) (JR.get-field f_selection this))
            (when (JR.send (JR.get-field f_selection this) jm_isEmpty_0)
                (begin
                (jreturn #f)))
            (set! _label (JR.send (JR.get-field f_selection this) jm_get_1 (JR.i32 (- (JR.send (JR.get-field f_selection this) jm_size_0) 1))))
            (JR.set-field! f_floatingLabel _label (JR.send this jm_s_1 2))
            (JR.send (JR.get-field f_tweens (JR.get-field f_state this)) jm_start_8 _label "Notice" #f (- (JR.toDouble (JR.send _label jm_getYP_0)) (JR.get-field f_noticeDistance this)) "easeOutQuad" (JR.send (JR.get-field f_state this) jm_sceneTime_0) (JR.castIntegral 'LONG (* 1000.0 (JR.get-field f_noticeSeconds this))) #t)
            (jreturn #t)))
        (when (or (JR.startsWith (JR.get-field f_type this) "SettingsDialog::") (JR.startsWith (JR.get-field f_type this) "PauseMenu::PauseDialog::"))
            (begin
            (jreturn (JR.send this jm_dialog_0))))
        (when (JR.startsWith (JR.get-field f_type this) "TitleMenu::TitleMenu::")
            (begin
            (set! _name (JR.send this jm_p_1 0))
            (JR.send this jm_collect_2 _name (JR.get-field f_selection this))
            (set! _check (JR.endsWith (JR.get-field f_type this) "::WasAnyButtonClicked"))
            (set! _clicked #f)
            (let/ec jbreak (JR.forEach (JR.get-field f_selection this) (lambda (_layer)
                    (let/ec jcontinue
                (set! _menu (JR.get-field f_titleMenu _layer))
                (when (eq? _menu (GDTitleMenu.jstatic_EMPTY))
                    (begin
                    (jcontinue (void))))
                (if (and _check (JR.send _menu jm_input_2 (JR.get-field f_state this) _layer))
                    (begin
                    (JR.send (JR.get-field f_titleClicks (JR.get-field f_state this)) jm_put_2 _name (JR.send _menu jm_clicked_0))
                    (set! _clicked #t))
                    (if (JR.endsWith (JR.get-field f_type this) "::SetButtonEnabled")
                    (begin
                    (JR.send _menu jm_enable_2 (JR.send this jm_s_1 1) (or (JR.equalsIgnoreCase "yes" (JR.send this jm_p_1 2)) (JR.equalsIgnoreCase "true" (JR.send this jm_p_1 2)))))
                    (when (or (JR.endsWith (JR.get-field f_type this) "::ShowMenu") (JR.endsWith (JR.get-field f_type this) "::HideMenu"))
                    (begin
                    (JR.send _menu jm_show_2 _layer (JR.endsWith (JR.get-field f_type this) "::ShowMenu"))))))))))
            (when (and _check (not _clicked))
                (begin
                (JR.send (JR.get-field f_titleClicks (JR.get-field f_state this)) jm_remove_1 _name)))
            (jreturn (or (not _check) (not (eq? (JR.get-field f_inverted this) _clicked))))))
        (when (> (JR.length (JR.get-field f_choiceBounds this)) 0)
            (begin
            (JR.send this jm_collect_2 (JR.get-field f_choiceName this) (JR.get-field f_selection this))
            (let/ec jbreak (JR.forEach (JR.get-field f_selection this) (lambda (_choice)
                    (let/ec jcontinue
                (when (JR.send (JR.get-field f_state this) jm_choiceClicked_2 _choice (JR.get-field f_choiceBounds this))
                    (begin
                    (jreturn (not (JR.get-field f_inverted this)))))))))
            (jreturn (JR.get-field f_inverted this))))
        (when (or (equal? "RTSUnitSelection::IsSelected" (JR.get-field f_type this)) (equal? "RTSUnitSelection::IsPreSelected" (JR.get-field f_type this)))
            (begin
            (JR.send this jm_collect_2 (JR.send this jm_p_1 1) (JR.get-field f_selection this))
            (set! _pending (JR.endsWith (JR.get-field f_type this) "::IsPreSelected"))
            (let/ec jbreak (JR.forEach _picked (lambda (_unit)
                    (let/ec jcontinue
                (when (and (not (JR.null? _unit)) (JR.send (JR.get-field f_selection this) jm_contains_1 _unit))
                    (begin
                    (jreturn (not (eq? (JR.get-field f_inverted this) (JR.send (JR.get-field f_unitSelection (JR.get-field f_state this)) jm_contains_2 _unit _pending))))))))))
            (begin
                (set! _i 0)
                (let/ec jbreak (let jloop () (when (< _i (JR.send (JR.get-field f_selection this) jm_size_0))
                    (let/ec jcontinue
                (set! _candidate (JR.send (JR.get-field f_selection this) jm_get_1 _i))
                (when (and (>= _index 0) (not (= _i _index)))
                    (begin
                    (jcontinue (void))))
                (when (not (eq? (JR.get-field f_inverted this) (JR.send (JR.get-field f_unitSelection (JR.get-field f_state this)) jm_contains_2 _candidate _pending)))
                    (begin
                    (jreturn #t))))
                    (set! _i (JR.i32 (+ _i 1))) (jloop)))))
            (jreturn #f)))
        (when (equal? (JR.get-field f_type this) "TileMapTools::TileIdAtObject")
            (begin
            (jreturn (JR.send this jm_gridCell_0))))
        (when (>= (JR.get-field f_sceneConditionArguments this) 0)
            (begin
            (jreturn (JR.send this jm_evaluateSceneCondition_2 _index _picked))))
        (set! _name (JR.send this jm_p_1 0))
        (let ([jswitch (JR.get-field f_type this)]) (let/ec jbreak (letrec (
        [jcase1 (lambda () (void)
                (jreturn (JR.send this jm_sliceObjects_1 _picked)) (jcase2))]
        [jcase2 (lambda () (void)
                (begin
                    (set! _requested (JR.send this jm_s_1 2))
                    (when (not (JR.send (JR.get-field f_namedObjects this) jm_containsKey_1 _requested))
                        (begin
                        (jreturn #f)))
                    (set! _created (JR.send (JR.send (JR.get-field f_namedObjects this) jm_get_1 _requested) jm_create_4 (JR.get-field f_state this) (JR.castIntegral 'INT (JR.send this jm_n_1 3)) (JR.castIntegral 'INT (JR.send this jm_n_1 4)) (JR.send this jm_s_1 5)))
                    (JR.send this jm_pick_2 _picked _created)
                    (jreturn #t)) (jcase3))]
        [jcase3 (lambda () (void)
            (void) (jcase4))]
        [jcase4 (lambda () (void)
            (void) (jcase5))]
        [jcase5 (lambda () (void)
                (jreturn (JR.send this jm_gridCell_0)) (jcase6))]
        [jcase6 (lambda () (void)
                (begin
                    (when (= (JR.length (JR.get-field f_selectionBoxes this)) 0)
                        (begin
                        (jreturn #f)))
                    (set! _boxes (vector-ref (JR.get-field f_selectionBoxes this) 0))
                    (when (= (JR.send (JR.get-field f_instances _boxes) jm_size_0) 0)
                        (begin
                        (JR.send _boxes jm_create_4 (JR.get-field f_state this) 0 0 (JR.send this jm_s_1 3))))
                    (set! _painter (JR.send (JR.get-field f_instances _boxes) jm_get_1 0))
                    (JR.set-field! f_zOrder (JR.get-field f_gdObject _painter) (JR.castIntegral 'INT (JR.send this jm_n_1 4)))
                    (JR.send _painter jm_setPosition_3 (JR.send _painter jm_getXP_0) (JR.send _painter jm_getYP_0) (JR.get-field f_zOrder (JR.get-field f_gdObject _painter)))
                    (JR.send (JR.get-field f_state this) jm_updateDepth_1 _painter)
                    (JR.send this jm_collect_2 (JR.send this jm_p_1 1) (JR.get-field f_selection this))
                    (JR.send (JR.get-field f_unitSelection (JR.get-field f_state this)) jm_update_9 (JR.get-field f_state this) (JR.get-field f_selection this) _painter (JR.send (JR.get-field f_util this) jm_MouseX_0) (JR.send (JR.get-field f_util this) jm_MouseY_0) (JR.send this jm_p_1 7) (JR.send this jm_p_1 5) (JR.send this jm_p_1 6) (JR.get-field f_boxColor this))
                    (jreturn #t)) (jcase7))]
        [jcase7 (lambda () (void)
                (jreturn (not (eq? (JR.get-field f_inverted this) (JR.get-field f_changed (JR.get-field f_roomCamera (JR.get-field f_state this)))))) (jcase8))]
        [jcase8 (lambda () (void)
                (jreturn (not (eq? (JR.get-field f_inverted this) (JR.get-field f_moving (JR.get-field f_roomCamera (JR.get-field f_state this)))))) (jcase9))]
        [jcase9 (lambda () (void)
                (jreturn (not (eq? (JR.get-field f_inverted this) (JR.get-field f_zooming (JR.get-field f_roomCamera (JR.get-field f_state this)))))) (jcase10))]
        [jcase10 (lambda () (void)
                (begin
                    (JR.send this jm_collect_2 (JR.send this jm_p_1 1) (JR.get-field f_selection this))
                    (set! _triggers (ArrayList.jnew_0))
                    (JR.send this jm_collect_2 (JR.send this jm_p_1 2) _triggers)
                    (when (JR.send _triggers jm_isEmpty_0)
                        (begin
                        (jreturn #f)))
                    (JR.send (JR.get-field f_roomCamera (JR.get-field f_state this)) jm_follow_10 (JR.get-field f_state this) (JR.get-field f_selection this) (JR.get-field f_gdObject (JR.send _triggers jm_get_1 0)) (JR.send this jm_s_1 3) (JR.send this jm_n_1 4) (JR.send this jm_n_1 5) (JR.send this jm_n_1 6) (JR.send this jm_n_1 7) (JR.send (JR.get-field f_util this) jm_SceneWindowWidth_0) (JR.send (JR.get-field f_util this) jm_SceneWindowHeight_0))
                    (jreturn #t)) (jcase11))]
        [jcase11 (lambda () (void)
                (JR.send (JR.get-field f_noiseFrequencies (JR.get-field f_state this)) jm_putIfAbsent_2 (JR.send this jm_s_1 1) 1.0)
                (jreturn #t) (jcase12))]
        [jcase12 (lambda () (void)
                (JR.send (JR.get-field f_noise (JR.get-field f_state this)) jm_setSeed_1 (JR.castIntegral 'INT (JR.send this jm_n_1 1)))
                (jreturn #t) (jcase13))]
        [jcase13 (lambda () (void)
                (JR.send (JR.get-field f_noiseFrequencies (JR.get-field f_state this)) jm_put_2 (JR.send this jm_s_1 2) (JR.send this jm_n_1 1))
                (jreturn #t) (jcase14))]
        [jcase14 (lambda () (void)
                (JR.send (JR.get-field f_noiseOctaves (JR.get-field f_state this)) jm_put_2 (JR.send this jm_s_1 2) (max 1 (JR.castIntegral 'INT (JR.send this jm_n_1 1))))
                (jreturn #t) (jcase15))]
        [jcase15 (lambda () (void)
                (JR.send (JR.get-field f_noisePersistence (JR.get-field f_state this)) jm_put_2 (JR.send this jm_s_1 2) (JR.send this jm_n_1 1))
                (jreturn #t) (jcase16))]
        [jcase16 (lambda () (void)
                (JR.send (JR.get-field f_noiseLacunarity (JR.get-field f_state this)) jm_put_2 (JR.send this jm_s_1 2) (JR.send this jm_n_1 1))
                (jreturn #t) (jcase17))]
        [jcase17 (lambda () (void)
            (void) (jcase18))]
        [jcase18 (lambda () (void)
            (void) (jcase19))]
        [jcase19 (lambda () (void)
                (begin
                    (JR.send this jm_collect_2 (JR.send this jm_p_1 1) (JR.get-field f_selection this))
                    (set! _save (JR.endsWith (JR.get-field f_type this) "::SaveCheckpoint"))
                    (set! _exists (JR.endsWith (JR.get-field f_type this) "::CheckpointExist"))
                    (when (JR.send (JR.get-field f_selection this) jm_isEmpty_0)
                        (begin
                        (jreturn (and _exists (JR.get-field f_inverted this)))))
                    (set! _key (JR.send this jm_s_1 (if _save 4 (if _exists 2 3))))
                    (set! _horizontal (JR.concat "__Checkpoints.Position.X" _key))
                    (set! _vertical (JR.concat "__Checkpoints.Position.Y" _key))
                    (when _save
                        (begin
                        (set! _x (JR.send this jm_n_1 2))
                        (set! _y (JR.send this jm_n_1 3))
                        (set! _selectedOwner #f)
                        (let/ec jbreak (JR.forEach (JR.get-field f_context this) (lambda (_candidate)
                                (let/ec jcontinue
                            (when (JR.send (JR.get-field f_selection this) jm_contains_1 _candidate)
                                (begin
                                (set! _selectedOwner #t)
                                (jbreak (void))))))))
                        (let/ec jbreak (JR.forEach (JR.get-field f_selection this) (lambda (_owner)
                                (let/ec jcontinue
                            (when (and _selectedOwner (not (eq? _owner (JR.send this jm_sourceLayer_1 (JR.get-field f_selection this)))))
                                (begin
                                (jcontinue (void))))
                            (JR.send (JR.get-field f_variables this) jm_set_3 (JR.get-field f_gdObject _owner) _horizontal _x)
                            (JR.send (JR.get-field f_variables this) jm_set_3 (JR.get-field f_gdObject _owner) _vertical _y)))))
                        (jreturn #t)))
                    (set! _owner (JR.get-field f_gdObject (JR.send this jm_sourceLayer_1 (JR.get-field f_selection this))))
                    (set! _present (and (JR.send (JR.get-field f_variables this) jm_has_2 _owner _horizontal) (JR.send (JR.get-field f_variables this) jm_has_2 _owner _vertical)))
                    (when _exists
                        (begin
                        (jreturn (not (eq? (JR.get-field f_inverted this) _present)))))
                    (when (and (not _present) (or (JR.equalsIgnoreCase "yes" (JR.send this jm_p_1 4)) (JR.equalsIgnoreCase "true" (JR.send this jm_p_1 4))))
                        (begin
                        (jreturn #t)))
                    (set! _x (if _present (JR.castIntegral 'INT (JR.send this jm_numericVariable_2 _owner _horizontal)) 0))
                    (set! _y (if _present (JR.castIntegral 'INT (JR.send this jm_numericVariable_2 _owner _vertical)) 0))
                    (set! _targets (ArrayList.jnew_0))
                    (JR.send this jm_collect_2 (JR.send this jm_p_1 2) _targets)
                    (let/ec jbreak (JR.forEach _targets (lambda (_target)
                            (let/ec jcontinue
                        (JR.send _target jm_setPosition_3 _x _y (JR.send _target jm_getZP_0))
                        (JR.send _target jm_updateGDObject_1 0)))))
                    (jreturn #t)) (jcase20))]
        [jcase20 (lambda () (void)
                (begin
                    (set! _copies (JR.send (JR.get-field f_namedObjects this) jm_get_1 (JR.send this jm_p_1 1)))
                    (when (JR.null? _copies)
                        (begin
                        (jreturn #f)))
                    (JR.send _copies jm_createGrid_10 (JR.get-field f_state this) (JR.castIntegral 'INT (JR.send this jm_n_1 2)) (JR.castIntegral 'INT (JR.send this jm_n_1 3)) (JR.send this jm_n_1 4) (JR.send this jm_n_1 5) (JR.send this jm_n_1 6) (JR.send this jm_n_1 7) (JR.send this jm_s_1 8) (JR.send this jm_s_1 9) (JR.castIntegral 'INT (JR.send this jm_n_1 10)))
                    (jreturn #t)) (jcase21))]
        [jcase21 (lambda () (void)
                (begin
                    (when (= (JR.length (JR.get-field f_floodTiles this)) 0)
                        (begin
                        (jreturn #f)))
                    (JR.send this jm_collect_2 (JR.send this jm_p_1 1) (JR.get-field f_selection this))
                    (let/ec jbreak (JR.forEach (JR.get-field f_selection this) (lambda (_rectangle)
                            (let/ec jcontinue
                        (JR.send (vector-ref (JR.get-field f_floodTiles this) 0) jm_fill_6 (JR.get-field f_state this) (JR.get-field f_gdObject _rectangle) (JR.send this jm_n_1 3) (JR.send this jm_n_1 4) (JR.send this jm_s_1 5) (JR.castIntegral 'INT (JR.send this jm_n_1 6)))))))
                    (jreturn #t)) (jcase22))]
        [jcase22 (lambda () (void)
            (void) (jcase23))]
        [jcase23 (lambda () (void)
                (JR.send this jm_collect_2 _name (JR.get-field f_selection this))
                (when (or (JR.send (JR.get-field f_selection this) jm_isEmpty_0) (eq? (JR.get-field f_bubble this) (GDChatBubble.jstatic_NONE)))
                    (begin
                    (jreturn #f)))
                (JR.send (JR.get-field f_bubble this) jm_update_4 (JR.castIntegral 'INT (JR.send this jm_n_1 2)) (JR.castIntegral 'INT (JR.send this jm_n_1 3)) (JR.send this jm_bubbleString_1 0) (JR.send this jm_bubbleString_1 1))
                (jreturn #t) (jcase24))]
        [jcase24 (lambda () (void)
                (set! _masks (ArrayList.jnew_0))
                (JR.send this jm_collect_2 (JR.send this jm_p_1 2) _masks)
                (when (JR.send _masks jm_isEmpty_0)
                    (begin
                    (jreturn #f)))
                (JR.send this jm_collect_2 (JR.send this jm_p_1 1) (JR.get-field f_selection this))
                (let/ec jbreak (JR.forEach (JR.get-field f_selection this) (lambda (_masked)
                        (let/ec jcontinue
                    (JR.send _masked jm_clipToSprite_3 (JR.send _masks jm_get_1 0) (JR.get-field f_maskAnchorX this) (JR.get-field f_maskAnchorY this))))))
                (jreturn (not (JR.send (JR.get-field f_selection this) jm_isEmpty_0))) (jcase25))]
        [jcase25 (lambda () (void)
                (set! _painters (ArrayList.jnew_0))
                (JR.send this jm_collect_2 (JR.send this jm_p_1 2) _painters)
                (when (JR.send _painters jm_isEmpty_0)
                    (begin
                    (jreturn #f)))
                (JR.send this jm_collect_2 (JR.send this jm_p_1 1) (JR.get-field f_selection this))
                (let/ec jbreak (JR.forEach (JR.get-field f_selection this) (lambda (_masked)
                        (let/ec jcontinue
                    (JR.set-field! f_fieldMask _masked (JR.get-field f_field (JR.send _painters jm_get_1 0)))))))
                (jreturn (not (JR.send (JR.get-field f_selection this) jm_isEmpty_0))) (jcase26))]
        [jcase26 (lambda () (void)
                (JR.send (JR.get-field f_curves (JR.get-field f_state this)) jm_create_2 (JR.send this jm_s_1 1) (JR.send this jm_s_1 2))
                (jreturn #t) (jcase27))]
        [jcase27 (lambda () (void)
                (JR.send (JR.get-field f_curves (JR.get-field f_state this)) jm_scale_3 (JR.send this jm_s_1 1) (JR.send this jm_n_1 2) (JR.send this jm_n_1 3))
                (jreturn #t) (jcase28))]
        [jcase28 (lambda () (void)
                (set! _sceneFlag (Boolean.jm_parseBoolean_1 (JR.send this jm_p_1 1)))
                (if (and (JR.send (JR.get-field f_variables this) jm_has_2 (JR.get-field f_scene this) _name) (real? (JR.send (JR.get-field f_variables this) jm_get_2 (JR.get-field f_scene this) _name)))
                    (begin
                    (JR.send (JR.get-field f_variables this) jm_set_3 (JR.get-field f_scene this) _name (if _sceneFlag 1 0)))
                    (begin
                    (JR.send (JR.get-field f_variables this) jm_set_3 (JR.get-field f_scene this) _name _sceneFlag)))
                (jreturn #t) (jcase29))]
        [jcase29 (lambda () (void)
                (set! _flagValue (JR.send (JR.get-field f_variables this) jm_get_2 (JR.get-field f_scene this) _name))
                (set! _actualFlag (if (real? _flagValue) (not (eq? (JR.toDouble _flagValue) 0)) (JR.equals #t _flagValue)))
                (jreturn (not (eq? (JR.get-field f_inverted this) (eq? _actualFlag (Boolean.jm_parseBoolean_1 (JR.send this jm_p_1 1)))))) (jcase30))]
        [jcase30 (lambda () (void)
                (JR.send this jm_toggle_2 (JR.get-field f_scene this) _name)
                (jreturn #t) (jcase31))]
        [jcase31 (lambda () (void)
                (JR.send this jm_toggle_2 (JR.get-field f_game this) _name)
                (jreturn #t) (jcase32))]
        [jcase32 (lambda () (void)
            (void) (jcase33))]
        [jcase33 (lambda () (void)
                (JR.send (JR.get-field f_variables this) jm_resize_5 (if (equal? (JR.get-field f_type this) "PushNumber") (JR.send this jm_owner_1 _name) (JR.get-field f_scene this)) _name 0 (JR.send this jm_n_1 1) #t)
                (jreturn #t) (jcase34))]
        [jcase34 (lambda () (void)
            (void) (jcase35))]
        [jcase35 (lambda () (void)
                (JR.send (JR.get-field f_variables this) jm_pushString_3 (if (equal? (JR.get-field f_type this) "GlobalVariablePushString") (JR.get-field f_game this) (JR.send this jm_owner_1 _name)) _name (JR.send this jm_s_1 1))
                (jreturn #t) (jcase36))]
        [jcase36 (lambda () (void)
                (JR.send (JR.get-field f_variables this) jm_appendAll_3 (JR.get-field f_scene this) (JR.send this jm_p_1 1) (JR.send this jm_p_1 2))
                (jreturn #t) (jcase37))]
        [jcase37 (lambda () (void)
                (JR.send this jm_collect_2 (JR.send this jm_p_1 1) (JR.get-field f_selection this))
                (let/ec jbreak (JR.forEach (JR.get-field f_selection this) (lambda (_targetLayer)
                        (let/ec jcontinue
                    (JR.send (JR.get-field f_variables this) jm_reorder_3 (JR.get-field f_gdObject _targetLayer) (JR.send this jm_p_1 2) #t)))))
                (jreturn #t) (jcase38))]
        [jcase38 (lambda () (void)
            (void) (jcase39))]
        [jcase39 (lambda () (void)
                (JR.send (JR.get-field f_variables this) jm_reorder_3 (JR.get-field f_scene this) (JR.send this jm_p_1 1) (equal? (JR.get-field f_type this) "ArrayTools::Shuffle"))
                (jreturn #t) (jcase40))]
        [jcase40 (lambda () (void)
            (void) (jcase41))]
        [jcase41 (lambda () (void)
                (set! _owner (JR.send this jm_owner_1 _name))
                (set! _children (JR.send (JR.get-field f_variables this) jm_get_2 _owner _name))
                (if (vector? _children)
                    (begin
                    (JR.send (JR.get-field f_variables this) jm_set_3 _owner _name (JR.newArray JR.null 0 0)))
                    (if (and (not (JR.null? _children)) (JR.send (JR.javaClass _children) jm_isArray_0))
                    (begin
                    (JR.send (JR.get-field f_variables this) jm_set_3 _owner _name (Array.jm_newInstance_2 (JR.send (JR.javaClass _children) jm_getComponentType_0) 0)))
                    (when (is-a? _children HashMap%)
                    (begin
                    (JR.send _children jm_clear_0)))))
                (jreturn #t) (jcase42))]
        [jcase42 (lambda () (void)
            (void) (jcase43))]
        [jcase43 (lambda () (void)
                (JR.send (JR.get-field f_variables this) jm_removeAt_3 (if (equal? (JR.get-field f_type this) "GlobalVariableRemoveAt") (JR.get-field f_game this) (JR.get-field f_scene this)) _name (JR.castIntegral 'INT (JR.send this jm_n_1 1)))
                (jreturn #t) (jcase44))]
        [jcase44 (lambda () (void)
                (jreturn (not (eq? (JR.get-field f_inverted this) (JR.send this jm_matches_2 (JR.send (JR.get-field f_variables this) jm_count_2 (JR.get-field f_scene this) _name) 1)))) (jcase45))]
        [jcase45 (lambda () (void)
                (JR.send (JR.get-field f_variables this) jm_resize_5 (JR.send this jm_owner_1 _name) _name (JR.castIntegral 'INT (JR.send this jm_n_1 1)) 0 #f)
                (jreturn #t) (jcase46))]
        [jcase46 (lambda () (void)
                (JR.send (JR.get-field f_variables this) jm_removeChild_3 (JR.send this jm_owner_1 _name) _name (JR.send this jm_s_1 1))
                (jreturn #t) (jcase47))]
        [jcase47 (lambda () (void)
                (jreturn (not (eq? (JR.get-field f_inverted this) (JR.send (JR.get-field f_variables this) jm_has_2 (JR.send this jm_owner_1 _name) (JR.concat (JR.concat _name ".") (JR.str (JR.send this jm_s_1 1))))))) (jcase48))]
        [jcase48 (lambda () (void)
                (jreturn (not (eq? (JR.get-field f_inverted this) (JR.send this jm_matches_2 (JR.send (JR.get-field f_variables this) jm_count_2 (JR.send this jm_owner_1 _name) _name) 1)))) (jcase49))]
        [jcase49 (lambda () (void)
                (jreturn (not (eq? (JR.get-field f_inverted this) (JR.send this jm_matches_2 (JR.send this jm_number_1 (GDInstructionOperands.jm_unquote_1 _name)) 1)))) (jcase50))]
        [jcase50 (lambda () (void)
            (void) (jcase51))]
        [jcase51 (lambda () (void)
                (jreturn (JR.send this jm_copyToArgument_2 _name (JR.send this jm_structurePath_1 (JR.send this jm_p_1 1)))) (jcase52))]
        [jcase52 (lambda () (void)
                (set! _key (GDInstructionOperands.jm_unquote_1 _name))
                (when (not (JR.send (JR.get-field f_arguments this) jm_containsKey_1 _key))
                    (begin
                    (jreturn #f)))
                (set! _destination (JR.send this jm_structurePath_1 (JR.send this jm_p_1 1)))
                (JR.send (JR.get-field f_variables this) jm_set_3 (JR.send this jm_owner_1 _destination) _destination (GDInstruction.jm_copyValue_1 (JR.send (JR.get-field f_arguments this) jm_get_1 _key)))
                (jreturn #t) (jcase53))]
        [jcase53 (lambda () (void)
                (JR.send (JR.get-field f_state this) jm_request_7 (JR.send this jm_s_1 0) (JR.send this jm_s_1 1) (JR.send this jm_s_1 2) (JR.send this jm_s_1 3) (JR.send this jm_p_1 4) (JR.send this jm_p_1 5) (JR.newArray JR.null 0))
                (jreturn #t) (jcase54))]
        [jcase54 (lambda () (void)
                (JR.send (JR.get-field f_state this) jm_unloadStorage_1 (JR.send this jm_s_1 0))
                (jreturn #t) (jcase55))]
        [jcase55 (lambda () (void)
                (JR.send (JR.get-field f_game this) jm_positionSound_4 (JR.castIntegral 'INT (JR.send this jm_n_1 1)) (JR.send this jm_n_1 2) (JR.send this jm_n_1 3) (JR.send this jm_n_1 4))
                (jreturn #t) (jcase56))]
        [jcase56 (lambda () (void)
                (JR.send (JR.get-field f_game this) jm_moveListener_3 (JR.send this jm_n_1 0) (JR.send this jm_n_1 1) (JR.send this jm_n_1 2))
                (jreturn #t) (jcase57))]
        [jcase57 (lambda () (void)
                (set! _globalFlag (JR.send (JR.get-field f_variables this) jm_get_2 (JR.get-field f_game this) _name))
                (set! _activeFlag (if (real? _globalFlag) (not (eq? (JR.toDouble _globalFlag) 0)) (JR.equals #t _globalFlag)))
                (jreturn (not (eq? (JR.get-field f_inverted this) (eq? _activeFlag (Boolean.jm_parseBoolean_1 (JR.send this jm_p_1 1)))))) (jcase58))]
        [jcase58 (lambda () (void)
                (JR.send (JR.get-field f_variables this) jm_set_3 (JR.get-field f_game this) _name (Boolean.jm_parseBoolean_1 (JR.send this jm_p_1 1)))
                (jreturn #t) (jcase59))]
        [jcase59 (lambda () (void)
                (jreturn (not (eq? (JR.get-field f_inverted this) (JR.send this jm_matches_2 (JR.send (JR.get-field f_game this) jm_masterVolume_0) 1)))) (jcase60))]
        [jcase60 (lambda () (void)
                (jreturn (not (eq? (JR.get-field f_inverted this) (GDInstructionOperands.jm_compare_3 (JR.send (JR.get-field f_selectedTool (JR.get-field f_state this)) jm_compareTo_1 (JR.send this jm_s_1 2)) (JR.send this jm_p_1 1) 0)))) (jcase61))]
        [jcase61 (lambda () (void)
                (JR.set-field! f_selectedTool (JR.get-field f_state this) (JR.send this jm_s_1 2))
                (JR.send this jm_collect_2 (JR.send this jm_p_1 1) (JR.get-field f_selection this))
                (let/ec jbreak (JR.forEach (JR.get-field f_selection this) (lambda (_button)
                        (let/ec jcontinue
                    (JR.send (JR.get-field f_state this) jm_setSwitch_2 _button (JR.equals (JR.get-field f_selectedTool (JR.get-field f_state this)) (JR.send (JR.get-field f_variables this) jm_get_2 (JR.get-field f_gdObject _button) "BuildingName")))))))
                (jreturn #t) (jcase62))]
        [jcase62 (lambda () (void)
                (JR.send this jm_collect_2 (JR.send this jm_p_1 1) (JR.get-field f_selection this))
                (let/ec jbreak (JR.forEach (JR.get-field f_selection this) (lambda (_button)
                        (let/ec jcontinue
                    (when (JR.send (JR.get-field f_state this) jm_justSwitched_2 _button #t)
                        (begin
                        (let/ec jbreak (JR.forEach (JR.get-field f_selection this) (lambda (_otherButton)
                                (let/ec jcontinue
                            (when (not (eq? _otherButton _button))
                                (begin
                                (JR.send (JR.get-field f_state this) jm_setSwitch_2 _otherButton #f)))))))
                        (jbreak (void))))))))
                (JR.set-field! f_selectedTool (JR.get-field f_state this) "None")
                (let/ec jbreak (JR.forEach (JR.get-field f_selection this) (lambda (_button)
                        (let/ec jcontinue
                    (when (JR.send (JR.get-field f_state this) jm_checked_1 _button)
                        (begin
                        (JR.set-field! f_selectedTool (JR.get-field f_state this) (JR.str (JR.send (JR.get-field f_variables this) jm_get_2 (JR.get-field f_gdObject _button) "BuildingName")))
                        (jbreak (void))))))))
                (jreturn #t) (jcase63))]
        [jcase63 (lambda () (void)
            (void) (jcase64))]
        [jcase64 (lambda () (void)
                (JR.send (JR.get-field f_game this) jm_setMasterVolume_1 (JR.send this jm_adjusted_2 (JR.send (JR.get-field f_game this) jm_masterVolume_0) 1))
                (jreturn #t) (jcase65))]
        [jcase65 (lambda () (void)
            (void) (jcase66))]
        [jcase66 (lambda () (void)
            (void) (jcase67))]
        [jcase67 (lambda () (void)
            (void) (jcase68))]
        [jcase68 (lambda () (void)
            (void) (jcase69))]
        [jcase69 (lambda () (void)
            (void) (jcase70))]
        [jcase70 (lambda () (void)
            (void) (jcase71))]
        [jcase71 (lambda () (void)
                (jreturn (JR.send this jm_adjustAudioChannel_0)) (jcase72))]
        [jcase72 (lambda () (void)
            (void) (jcase73))]
        [jcase73 (lambda () (void)
                (set! _playback (JR.send (if (equal? "SoundChannelPlayingOffset" (JR.get-field f_type this)) (JR.get-field f_soundChannels (JR.get-field f_game this)) (JR.get-field f_musicChannels (JR.get-field f_game this))) jm_get_1 (JR.castIntegral 'INT (JR.send this jm_n_1 1))))
                (jreturn (not (eq? (JR.get-field f_inverted this) (JR.send this jm_matches_2 (if (JR.null? _playback) (JR.toDouble 0) (/ (JR.toDouble (JR.send (JR.get-field f_player _playback) jm_getMediaTime_0)) 1000000.0)) 2)))) (jcase74))]
        [jcase74 (lambda () (void)
                (jreturn (not (eq? (JR.get-field f_inverted this) (JR.send this jm_matches_2 (GDGlobals.jm_pitch_1 (JR.send (JR.get-field f_soundChannels (JR.get-field f_game this)) jm_get_1 (JR.castIntegral 'INT (JR.send this jm_n_1 1)))) 2)))) (jcase75))]
        [jcase75 (lambda () (void)
                (JR.send (JR.get-field f_game this) jm_stopSoundChannel_1 (JR.castIntegral 'INT (JR.send this jm_n_1 1)))
                (jreturn #t) (jcase76))]
        [jcase76 (lambda () (void)
                (JR.send (JR.get-field f_game this) jm_stopMusicChannel_1 (JR.castIntegral 'INT (JR.send this jm_n_1 1)))
                (jreturn #t) (jcase77))]
        [jcase77 (lambda () (void)
                (JR.send (JR.get-field f_game this) jm_unloadAllAudio_1 (JR.get-field f_channels this))
                (jreturn #t) (jcase78))]
        [jcase78 (lambda () (void)
                (jreturn (not (eq? (JR.get-field f_inverted this) (JR.send (JR.get-field f_game this) jm_musicPlaying_1 (JR.castIntegral 'INT (JR.send this jm_n_1 1)))))) (jcase79))]
        [jcase79 (lambda () (void)
                (jreturn (not (eq? (JR.get-field f_inverted this) (JR.send (JR.get-field f_game this) jm_musicPaused_1 (JR.castIntegral 'INT (JR.send this jm_n_1 1)))))) (jcase80))]
        [jcase80 (lambda () (void)
                (begin
                    (set! _channel (JR.send (JR.get-field f_soundChannels (JR.get-field f_game this)) jm_get_1 (JR.castIntegral 'INT (JR.send this jm_n_1 1))))
                    (jreturn (not (eq? (JR.get-field f_inverted this) (JR.send this jm_matches_2 (if (JR.null? _channel) 0 (+ (JR.get-field f_volume _channel) (JR.get-field f_volumeFraction _channel))) 2))))) (jcase81))]
        [jcase81 (lambda () (void)
            (void) (jcase82))]
        [jcase82 (lambda () (void)
                (set! _music (JR.send (JR.get-field f_musicChannels (JR.get-field f_game this)) jm_get_1 (JR.castIntegral 'INT (JR.send this jm_n_1 1))))
                (jreturn (not (eq? (JR.get-field f_inverted this) (JR.send this jm_matches_2 (if (JR.null? _music) 0 (+ (JR.get-field f_volume _music) (JR.get-field f_volumeFraction _music))) 2)))) (jcase83))]
        [jcase83 (lambda () (void)
            (void) (jcase84))]
        [jcase84 (lambda () (void)
                (begin
                    (set! _created (JR.send (GDDirectories.jm_getInstance_0) jm_makeDirectory_1 (JR.send this jm_s_1 0)))
                    (when (not (= (string-length (JR.send this jm_p_1 1)) 0))
                        (begin
                        (JR.send (JR.get-field f_variables this) jm_set_3 (JR.get-field f_scene this) (JR.send this jm_p_1 1) (if _created (GDDirectories.jstatic_OK) (GDDirectories.jstatic_ERROR)))))
                    (jreturn _created)) (jcase85))]
        [jcase85 (lambda () (void)
                (JR.send (GDScreenshot.jm_getInstance_0) jm_save_1 (JR.send this jm_s_1 1))
                (jreturn #t) (jcase86))]
        [jcase86 (lambda () (void)
            (void) (jcase87))]
        [jcase87 (lambda () (void)
                (JR.send (JR.get-field f_state this) jm_setLayerVisible_2 (JR.send this jm_s_1 1) (equal? (JR.get-field f_type this) "ShowLayer"))
                (jreturn #t) (jcase88))]
        [jcase88 (lambda () (void)
                (jreturn (not (eq? (JR.get-field f_inverted this) (JR.send (JR.get-field f_state this) jm_layerVisible_1 (JR.send this jm_s_1 1))))) (jcase89))]
        [jcase89 (lambda () (void)
                (JR.send (JR.get-field f_abCanvas (ABToGBUtil.jm_getInstance_0)) jm_setTitle_1 (JR.send this jm_s_1 1))
                (jreturn #t) (jcase90))]
        [jcase90 (lambda () (void)
                (JR.send (JR.get-field f_util this) jm_setAdaptResolution_3 (or (or (equal? "yes" (JR.send this jm_p_1 1)) (equal? "oui" (JR.send this jm_p_1 1))) (Boolean.jm_parseBoolean_1 (JR.send this jm_p_1 1))) (if (>= (JR.length (JR.get-field f_parameters this)) 4) (JR.castIntegral 'INT (JR.send this jm_n_1 2)) 0) (if (>= (JR.length (JR.get-field f_parameters this)) 4) (JR.castIntegral 'INT (JR.send this jm_n_1 3)) 0))
                (jreturn #t) (jcase91))]
        [jcase91 (lambda () (void)
                (JR.send (JR.get-field f_util this) jm_setResizeMode_1 (JR.send this jm_s_1 1))
                (jreturn #t) (jcase92))]
        [jcase92 (lambda () (void)
            (void) (jcase93))]
        [jcase93 (lambda () (void)
                (JR.send (GDPointer.jm_getInstance_0) jm_setVisible_1 #f)
                (jreturn #t) (jcase94))]
        [jcase94 (lambda () (void)
            (void) (jcase95))]
        [jcase95 (lambda () (void)
                (JR.send (GDPointer.jm_getInstance_0) jm_setVisible_1 #t)
                (jreturn #t) (jcase96))]
        [jcase96 (lambda () (void)
                (jreturn (not (eq? (JR.get-field f_inverted this) (JR.send (JR.get-field f_util this) jm_mouseInsideCanvas_0)))) (jcase97))]
        [jcase97 (lambda () (void)
                (jreturn (not (eq? (JR.get-field f_inverted this) (JR.send this jm_matches_2 (JR.send (JR.get-field f_state this) jm_cameraLeft_1 (JR.send this jm_s_1 1)) 3)))) (jcase98))]
        [jcase98 (lambda () (void)
                (jreturn (not (eq? (JR.get-field f_inverted this) (JR.send this jm_matches_2 (JR.send (JR.get-field f_state this) jm_cameraTop_1 (JR.send this jm_s_1 1)) 3)))) (jcase99))]
        [jcase99 (lambda () (void)
                (jreturn (not (eq? (JR.get-field f_inverted this) (JR.send this jm_matches_2 (JR.i32 (+ (JR.send (JR.get-field f_state this) jm_cameraLeft_1 (JR.send this jm_s_1 1)) (JR.send (JR.get-field f_util this) jm_SceneWindowWidth_0))) 3)))) (jcase100))]
        [jcase100 (lambda () (void)
                (jreturn (not (eq? (JR.get-field f_inverted this) (JR.send this jm_matches_2 (JR.i32 (+ (JR.send (JR.get-field f_state this) jm_cameraTop_1 (JR.send this jm_s_1 1)) (JR.send (JR.get-field f_util this) jm_SceneWindowHeight_0))) 3)))) (jcase101))]
        [jcase101 (lambda () (void)
                (jreturn (not (eq? (JR.get-field f_inverted this) (JR.send this jm_matches_2 (JR.send (JR.get-field f_cameraAngles (JR.get-field f_state this)) jm_getOrDefault_2 (JR.send this jm_s_1 3) 0.0) 1)))) (jcase102))]
        [jcase102 (lambda () (void)
            (void) (jcase103))]
        [jcase103 (lambda () (void)
                (set! _angleLayer (JR.send this jm_s_1 3))
                (set! _previousAngle (JR.send (JR.get-field f_cameraAngles (JR.get-field f_state this)) jm_getOrDefault_2 _angleLayer 0.0))
                (set! _angleValue (JR.send this jm_n_1 2))
                (let ([jswitch (JR.send this jm_p_1 1)]) (let/ec jbreak (letrec (
                [jcase1 (lambda () (void)
                        (set! _angleValue (+ _previousAngle _angleValue))
                        (jbreak (void)) (jcase2))]
                [jcase2 (lambda () (void)
                        (set! _angleValue (- _previousAngle _angleValue))
                        (jbreak (void)) (jcase3))]
                [jcase3 (lambda () (void)
                        (set! _angleValue (* _previousAngle _angleValue))
                        (jbreak (void)) (jcase4))]
                [jcase4 (lambda () (void)
                        (when (= _angleValue 0.0)
                            (begin
                            (jreturn #f)))
                        (set! _angleValue (JR.fdiv _previousAngle _angleValue))
                        (jbreak (void)) (jcase5))]
                [jcase5 (lambda () (void)
                    (void) (jcase6))]
                [jcase6 (lambda () (void)
                        (jbreak (void)) (jcase7))]
                [jcase7 (lambda () (void)
                        (raise (JR.newException "IllegalArgumentException" (JR.concat "Camera rotation operator " (JR.str (JR.send this jm_p_1 1))))))]) (cond
                [(or (equal? jswitch "+")) (jcase1)]
                [(or (equal? jswitch "-")) (jcase2)]
                [(or (equal? jswitch "*")) (jcase3)]
                [(or (equal? jswitch "/")) (jcase4)]
                [(or (equal? jswitch "=")) (jcase5)]
                [(or (equal? jswitch "")) (jcase6)] [else (jcase7)]))))
                (JR.send (JR.get-field f_cameraAngles (JR.get-field f_state this)) jm_put_2 _angleLayer _angleValue)
                (jreturn #t) (jcase104))]
        [jcase104 (lambda () (void)
                (JR.send (JR.get-field f_util this) jm_setResolution_2 (JR.castIntegral 'INT (JR.send this jm_n_1 1)) (JR.castIntegral 'INT (JR.send this jm_n_1 2)))
                (jreturn #t) (jcase105))]
        [jcase105 (lambda () (void)
            (void) (jcase106))]
        [jcase106 (lambda () (void)
                (jreturn (JR.send this jm_followGroup_0)) (jcase107))]
        [jcase107 (lambda () (void)
                (jreturn (JR.send this jm_copyView_0)) (jcase108))]
        [jcase108 (lambda () (void)
                (jreturn (JR.send this jm_travel_2 _index _picked)) (jcase109))]
        [jcase109 (lambda () (void)
                (JR.send (JR.get-field f_tweens (JR.get-field f_state this)) jm_startSceneVariable_8 (JR.get-field f_scene this) (JR.get-field f_variables this) (JR.send this jm_s_1 1) (JR.send this jm_structurePath_1 (JR.send this jm_p_1 2)) (JR.send this jm_n_1 3) (JR.send this jm_s_1 4) (JR.send (JR.get-field f_state this) jm_sceneTime_0) (JR.round JR.d2l (* 1000.0 (JR.send this jm_n_1 5))))
                (jreturn #t) (jcase110))]
        [jcase110 (lambda () (void)
                (JR.send (JR.get-field f_tweens (JR.get-field f_state this)) jm_startCamera_7 (JR.get-field f_state this) (JR.send this jm_s_1 1) (JR.send this jm_s_1 4) (- (JR.send this jm_n_1 2) (/ (JR.toDouble (JR.send (JR.get-field f_util this) jm_SceneWindowWidth_0)) 2.0)) (- (JR.send this jm_n_1 3) (/ (JR.toDouble (JR.send (JR.get-field f_util this) jm_SceneWindowHeight_0)) 2.0)) (JR.send this jm_s_1 6) (JR.round JR.d2l (JR.send this jm_n_1 5)))
                (jreturn #t) (jcase111))]
        [jcase111 (lambda () (void)
                (JR.send (JR.get-field f_state this) jm_setCameraZoom_2 (JR.send this jm_s_1 2) (JR.send this jm_n_1 1))
                (jreturn #t) (jcase112))]
        [jcase112 (lambda () (void)
                (jreturn (JR.send this jm_moveCamera_1 #t)) (jcase113))]
        [jcase113 (lambda () (void)
                (jreturn (JR.send this jm_moveCamera_1 #f)) (jcase114))]
        [jcase114 (lambda () (void)
                (JR.send this jm_clampCamera_0)
                (jreturn #t) (jcase115))]
        [jcase115 (lambda () (void)
                (JR.send this jm_dragCamera_0)
                (jreturn #t) (jcase116))]
        [jcase116 (lambda () (void)
            (void) (jcase117))]
        [jcase117 (lambda () (void)
            (void) (jcase118))]
        [jcase118 (lambda () (void)
            (void) (jcase119))]
        [jcase119 (lambda () (void)
            (void) (jcase120))]
        [jcase120 (lambda () (void)
            (void) (jcase121))]
        [jcase121 (lambda () (void)
                (set! _channel (JR.castIntegral 'INT (JR.send this jm_n_1 1)))
                (when (>= _channel 0)
                    (begin
                    (JR.send (JR.get-field f_state this) jm_channel_5 (JR.get-field f_game this) _channel (JR.get-field f_type this) (JR.castIntegral 'INT (JR.send this jm_n_1 2)) (JR.send this jm_n_1 3))))
                (jreturn #t) (jcase122))]
        [jcase122 (lambda () (void)
            (void) (jcase123))]
        [jcase123 (lambda () (void)
                (jreturn (not (eq? (JR.get-field f_inverted this) (JR.send this jm_matches_2 (JR.i32 (+ (JR.send (JR.get-field f_util this) jm_MouseX_0) (JR.send (JR.get-field f_cameraX (JR.get-field f_state this)) jm_getOrDefault_2 (JR.send this jm_s_1 3) 0))) 1)))) (jcase124))]
        [jcase124 (lambda () (void)
            (void) (jcase125))]
        [jcase125 (lambda () (void)
                (jreturn (not (eq? (JR.get-field f_inverted this) (JR.send this jm_matches_2 (JR.i32 (+ (JR.send (JR.get-field f_util this) jm_MouseY_0) (JR.send (JR.get-field f_cameraY (JR.get-field f_state this)) jm_getOrDefault_2 (JR.send this jm_s_1 3) 0))) 1)))) (jcase126))]
        [jcase126 (lambda () (void)
                (jreturn (not (eq? (JR.get-field f_inverted this) (JR.send (JR.get-field f_game this) jm_soundPaused_1 (JR.castIntegral 'INT (JR.send this jm_n_1 1)))))) (jcase127))]
        [jcase127 (lambda () (void)
                (jreturn (not (eq? (JR.get-field f_inverted this) (JR.send (JR.get-field f_game this) jm_soundStopped_1 (JR.castIntegral 'INT (JR.send this jm_n_1 1)))))) (jcase128))]
        [jcase128 (lambda () (void)
                (set! _soundIndex (JR.castIntegral 'INT (JR.send this jm_n_1 1)))
                (jreturn (not (eq? (JR.get-field f_inverted this) (and (not (JR.send (JR.get-field f_game this) jm_soundPaused_1 _soundIndex)) (not (JR.send (JR.get-field f_game this) jm_soundStopped_1 _soundIndex)))))) (jcase129))]
        [jcase129 (lambda () (void)
                (when (JR.contains _name "[")
                    (begin
                    (set! _reference (JR.send this jm_structurePath_1 _name))
                    (set! _left (if (JR.send (JR.get-field f_variables this) jm_has_2 (JR.get-field f_scene this) _reference) (JR.toDouble (JR.send (JR.get-field f_variables this) jm_get_2 (JR.get-field f_scene this) _reference)) 0))
                    (jreturn (not (eq? (JR.get-field f_inverted this) (JR.send this jm_matches_2 _left 1)))))) (jcase130))]
        [jcase130 (lambda () (void)
                (jreturn (not (eq? (JR.get-field f_inverted this) (JR.send this jm_matches_2 (JR.send this jm_number_1 _name) 1)))) (jcase131))]
        [jcase131 (lambda () (void)
                (set! _stringField (if (JR.contains _name "].") (JR.send this jm_structurePath_1 _name) _name))
                (set! _stringOwner (JR.send this jm_owner_1 _stringField))
                (set! _currentText (if (JR.send (JR.get-field f_variables this) jm_has_2 _stringOwner _stringField) (JR.toString (JR.send (JR.get-field f_variables this) jm_get_2 _stringOwner _stringField)) ""))
                (jreturn (not (eq? (JR.get-field f_inverted this) (GDInstructionOperands.jm_compare_3 (JR.compareTo _currentText (JR.send this jm_s_1 2)) (JR.send this jm_p_1 1) 0)))) (jcase132))]
        [jcase132 (lambda () (void)
                (JR.send (JR.get-field f_variables this) jm_set_3 (JR.send this jm_owner_1 _name) (if (JR.contains _name "].") (JR.send this jm_structurePath_1 _name) _name) (JR.send this jm_s_1 2))
                (jreturn #t) (jcase133))]
        [jcase133 (lambda () (void)
            (void) (jcase134))]
        [jcase134 (lambda () (void)
                (set! _serialized (JR.send this jm_s_1 0))
                (when (= (string-length _serialized) 0)
                    (begin
                    (jreturn #f)))
                (set! _parsed (JSONObject.jnew_1 _serialized))
                (set! _destinationPath (JR.send this jm_p_1 1))
                (set! _destinationOwner (if (equal? (JR.get-field f_type this) "JSONToVariableStructure2") (JR.get-field f_scene this) (JR.get-field f_game this)))
                (if (JR.send (JR.get-field f_variables this) jm_has_2 _destinationOwner _destinationPath)
                    (begin
                    (JR.send this jm_readStructure_2 (JR.send (JR.get-field f_variables this) jm_get_2 _destinationOwner _destinationPath) _parsed))
                    (begin
                    (JR.send (JR.get-field f_variables this) jm_set_3 _destinationOwner _destinationPath (JR.send this jm_jsonValue_1 _parsed))))
                (jreturn #t) (jcase135))]
        [jcase135 (lambda () (void)
                (set! _globalTextPath (JR.send this jm_structurePath_1 _name))
                (set! _fieldDot (JR.indexOf _globalTextPath (char->integer #\.)))
                (set! _rootField (if (> _fieldDot 0) (JR.substring _globalTextPath 0 _fieldDot) _globalTextPath))
                (when (or (JR.send (JR.get-field f_implicitStructureStrings (JR.get-field f_game this)) jm_containsKey_1 _globalTextPath) (not (JR.send (JR.get-field f_variables this) jm_has_2 (JR.get-field f_game this) _rootField)))
                    (begin
                    (JR.send (JR.get-field f_implicitStructureStrings (JR.get-field f_game this)) jm_put_2 _globalTextPath (JR.send this jm_s_1 2))
                    (jreturn #t)))
                (JR.send (JR.get-field f_variables this) jm_set_3 (JR.get-field f_game this) _globalTextPath (JR.send this jm_s_1 2))
                (jreturn #t) (jcase136))]
        [jcase136 (lambda () (void)
                (JR.send (JR.get-field f_variables this) jm_set_3 (JR.get-field f_game this) _name (JR.send this jm_adjusted_2 (JR.send this jm_numericVariable_2 (JR.get-field f_game this) _name) 1))
                (jreturn #t) (jcase137))]
        [jcase137 (lambda () (void)
                (set! _textPath (JR.send this jm_structurePath_1 _name))
                (set! _textPrefix (if (and (equal? "+" (JR.send this jm_p_1 1)) (JR.send (JR.get-field f_variables this) jm_has_2 (JR.get-field f_scene this) _textPath)) (JR.str (JR.send (JR.get-field f_variables this) jm_get_2 (JR.get-field f_scene this) _textPath)) ""))
                (JR.send (JR.get-field f_variables this) jm_set_3 (JR.get-field f_scene this) _textPath (JR.concat _textPrefix (JR.str (JR.send this jm_s_1 2))))
                (jreturn #t) (jcase138))]
        [jcase138 (lambda () (void)
                (set! _numericPath (JR.send this jm_structurePath_1 _name))
                (set! _next (JR.send this jm_n_1 2))
                (set! _accumulate (and (JR.contains (JR.send this jm_p_1 2) "TimeDelta(") (or (equal? "+" (JR.send this jm_p_1 1)) (equal? "-" (JR.send this jm_p_1 1)))))
                (set! _stored (if (or (equal? "=" (JR.send this jm_p_1 1)) (not (JR.send (JR.get-field f_variables this) jm_has_2 (JR.get-field f_scene this) _numericPath))) 0 (JR.toDouble (JR.send (JR.get-field f_variables this) jm_get_2 (JR.get-field f_scene this) _numericPath))))
                (set! _prior (if _accumulate (+ _stored (JR.send (JR.get-field f_sceneFractions (JR.get-field f_state this)) jm_getOrDefault_2 _numericPath 0.0)) _stored))
                (set! _result 0.0)
                (let ([jswitch (JR.send this jm_p_1 1)]) (let/ec jbreak (letrec (
                [jcase1 (lambda () (void)
                        (set! _result (+ _prior _next))
                        (jbreak (void)) (jcase2))]
                [jcase2 (lambda () (void)
                        (set! _result (- _prior _next))
                        (jbreak (void)) (jcase3))]
                [jcase3 (lambda () (void)
                        (set! _result (* _prior _next))
                        (jbreak (void)) (jcase4))]
                [jcase4 (lambda () (void)
                        (set! _result (JR.fdiv _prior _next))
                        (jbreak (void)) (jcase5))]
                [jcase5 (lambda () (void)
                        (set! _result _next))]) (cond
                [(or (equal? jswitch "+")) (jcase1)]
                [(or (equal? jswitch "-")) (jcase2)]
                [(or (equal? jswitch "*")) (jcase3)]
                [(or (equal? jswitch "/")) (jcase4)] [else (jcase5)]))))
                (JR.send (JR.get-field f_variables this) jm_set_3 (JR.get-field f_scene this) _numericPath _result)
                (if (or (JR.contains (JR.send this jm_p_1 2) ".DraggableSliderControl::") (and (and (equal? "=" (JR.send this jm_p_1 1)) (or (JR.contains (JR.send this jm_p_1 2) "/") (JR.contains (JR.send this jm_p_1 2) "ExtendedMath::"))) (not (= _result (rint _result)))))
                    (begin
                    (JR.send (JR.get-field f_sliderNumbers (JR.get-field f_state this)) jm_put_2 _numericPath _result))
                    (begin
                    (JR.send (JR.get-field f_sliderNumbers (JR.get-field f_state this)) jm_remove_1 _numericPath)))
                (if _accumulate
                    (begin
                    (set! _written (JR.toDouble (JR.send (JR.get-field f_variables this) jm_get_2 (JR.get-field f_scene this) _numericPath)))
                    (JR.send (JR.get-field f_sceneFractions (JR.get-field f_state this)) jm_put_2 _numericPath (- _result _written)))
                    (begin
                    (JR.send (JR.get-field f_sceneFractions (JR.get-field f_state this)) jm_remove_1 _numericPath)))
                (jreturn #t) (jcase139))]
        [jcase139 (lambda () (void)
                (when (and (JR.contains _name "].") (> (JR.indexOf _name (char->integer #\[)) 0))
                    (begin
                    (set! _field (JR.send this jm_structurePath_1 _name))
                    (set! _root (JR.send this jm_owner_1 _field))
                    (set! _priorChildValue (if (equal? "=" (JR.send this jm_p_1 1)) (JR.toDouble 0) (JR.send this jm_numericVariable_2 _root _field)))
                    (JR.send (JR.get-field f_variables this) jm_set_3 _root _field (JR.send this jm_adjusted_2 _priorChildValue 1))
                    (jreturn #t)))
                (when (or (and (and (JR.contains _name ".") (not (JR.startsWith _name "this."))) (JR.send (JR.get-field f_variables this) jm_has_2 (JR.send this jm_owner_1 _name) (JR.substring _name 0 (JR.indexOf _name (char->integer #\.))))) (and (and (> (JR.indexOf _name (char->integer #\[)) 0) (JR.endsWith _name "]")) (JR.send (JR.get-field f_variables this) jm_has_2 (JR.send this jm_owner_1 _name) (JR.substring _name 0 (JR.indexOf _name (char->integer #\[))))))
                    (begin
                    (set! _path (JR.send this jm_structurePath_1 _name))
                    (set! _variableOwner (JR.send this jm_owner_1 _path))
                    (set! _oldValue (if (equal? "=" (JR.send this jm_p_1 1)) (JR.toDouble 0) (JR.send this jm_numericVariable_2 _variableOwner _path)))
                    (JR.send (JR.get-field f_variables this) jm_set_3 _variableOwner _path (JR.send this jm_adjusted_2 _oldValue 1))
                    (jreturn #t)))
                (when (and (equal? "=" (JR.send this jm_p_1 1)) (JR.send (JR.get-field f_variables this) jm_has_2 (JR.send this jm_owner_1 _name) _name))
                    (begin
                    (JR.send (JR.get-field f_variables this) jm_set_3 (JR.send this jm_owner_1 _name) _name (JR.send this jm_n_1 2))
                    (jreturn #t)))
                (set! _previous (JR.send (JR.get-field f_eventNumbers (JR.get-field f_state this)) jm_getOrDefault_2 _name 0.0))
                (set! _operand (JR.send this jm_n_1 2))
                (let ([jswitch (JR.send this jm_p_1 1)]) (let/ec jbreak (letrec (
                [jcase1 (lambda () (void)
                        (JR.send (JR.get-field f_eventNumbers (JR.get-field f_state this)) jm_put_2 _name (+ _previous _operand))
                        (jbreak (void)) (jcase2))]
                [jcase2 (lambda () (void)
                        (JR.send (JR.get-field f_eventNumbers (JR.get-field f_state this)) jm_put_2 _name (- _previous _operand))
                        (jbreak (void)) (jcase3))]
                [jcase3 (lambda () (void)
                        (JR.send (JR.get-field f_eventNumbers (JR.get-field f_state this)) jm_put_2 _name (* _previous _operand))
                        (jbreak (void)) (jcase4))]
                [jcase4 (lambda () (void)
                        (JR.send (JR.get-field f_eventNumbers (JR.get-field f_state this)) jm_put_2 _name (JR.fdiv _previous _operand))
                        (jbreak (void)) (jcase5))]
                [jcase5 (lambda () (void)
                        (JR.send (JR.get-field f_eventNumbers (JR.get-field f_state this)) jm_put_2 _name _operand))]) (cond
                [(or (equal? jswitch "+")) (jcase1)]
                [(or (equal? jswitch "-")) (jcase2)]
                [(or (equal? jswitch "*")) (jcase3)]
                [(or (equal? jswitch "/")) (jcase4)] [else (jcase5)]))))
                (jreturn #t) (jcase140))]
        [jcase140 (lambda () (void)
                (jreturn (not (eq? (JR.get-field f_inverted this) (JR.send (JR.get-field f_state this) jm_pinching_0)))) (jcase141))]
        [jcase141 (lambda () (void)
            (void) (jcase142))]
        [jcase142 (lambda () (void)
                (set! _horizontal (equal? (JR.get-field f_type this) "TouchX"))
                (jreturn (not (eq? (JR.get-field f_inverted this) (JR.send this jm_matches_2 (JR.i32 (+ (JR.send (JR.get-field f_state this) jm_touchCoordinate_2 (JR.castIntegral 'INT (JR.send this jm_n_1 1)) _horizontal) (if _horizontal (JR.send (JR.get-field f_state this) jm_cameraLeft_1 (JR.send this jm_s_1 4)) (JR.send (JR.get-field f_state this) jm_cameraTop_1 (JR.send this jm_s_1 4))))) 2)))) (jcase143))]
        [jcase143 (lambda () (void)
                (jreturn (not (eq? (JR.get-field f_inverted this) (JR.send (JR.get-field f_state this) jm_ended_1 (JR.castIntegral 'INT (JR.send this jm_n_1 1)))))) (jcase144))]
        [jcase144 (lambda () (void)
                (set! _touchScreenFactory (TouchScreenFactory.jm_getInstance_0))
                (jreturn (not (eq? (JR.get-field f_inverted this) (and (JR.send _touchScreenFactory jm_isTouch_0) (or (not (JR.send (GDConfig.jm_getInstance_0) jm_isFingerControls_0)) (not (eq? (JR.send _touchScreenFactory jm_getTouchScreenType_0) (JR.get-field f_NOTOUCH (TouchScreenTypesFactory.jm_getInstance_0))))))))) (jcase145))]
        [jcase145 (lambda () (void)
                (jreturn (JR.get-field f_inverted this)) (jcase146))]
        [jcase146 (lambda () (void)
                (jreturn (not (eq? (JR.get-field f_inverted this) (JR.send (JR.get-field f_state this) jm_anyKeyReleased_0)))) (jcase147))]
        [jcase147 (lambda () (void)
                (JR.send (JR.get-field f_voiceRecognition (JR.get-field f_state this)) jm_listen_1 (JR.send this jm_s_1 1))
                (jreturn #t) (jcase148))]
        [jcase148 (lambda () (void)
                (jreturn (not (eq? (JR.get-field f_inverted this) (JR.send (JR.get-field f_voiceRecognition (JR.get-field f_state this)) jm_success_0)))) (jcase149))]
        [jcase149 (lambda () (void)
                (jreturn (not (eq? (JR.get-field f_inverted this) (JR.send (JR.get-field f_voiceRecognition (JR.get-field f_state this)) jm_failed_0)))) (jcase150))]
        [jcase150 (lambda () (void)
                (jreturn (not (eq? (JR.get-field f_inverted this) (JR.send (JR.get-field f_state this) jm_buttonHeld_2 (JR.castIntegral 'INT (JR.send this jm_n_1 1)) "")))) (jcase151))]
        [jcase151 (lambda () (void)
                (jreturn (not (eq? (JR.get-field f_inverted this) (JR.send (JR.get-field f_state this) jm_buttonReleased_2 (JR.castIntegral 'INT (JR.send this jm_n_1 1)) (JR.send this jm_s_1 2))))) (jcase152))]
        [jcase152 (lambda () (void)
            (void) (jcase153))]
        [jcase153 (lambda () (void)
                (jreturn (not (eq? (JR.get-field f_inverted this) (GDInstructionOperands.jm_compare_3 (JR.send (JR.get-field f_state this) jm_touchStick_3 (JR.castIntegral 'INT (JR.send this jm_n_1 3)) (JR.send this jm_s_1 4) (JR.endsWith (JR.get-field f_type this) "StickAngle")) (JR.send this jm_p_1 1) (JR.send this jm_n_1 2))))) (jcase154))]
        [jcase154 (lambda () (void)
                (jreturn (not (eq? (JR.get-field f_inverted this) (GDInstructionOperands.jm_compare_3 (JR.send (JR.get-field f_state this) jm_stick_3 (JR.castIntegral 'INT (JR.send this jm_n_1 3)) (JR.send this jm_s_1 4) #f) (JR.send this jm_p_1 1) (JR.send this jm_n_1 2))))) (jcase155))]
        [jcase155 (lambda () (void)
                (jreturn (not (eq? (JR.get-field f_inverted this) (JR.send (JR.get-field f_state this) jm_gamepadJustPressed_2 (JR.castIntegral 'INT (JR.send this jm_n_1 1)) (JR.send this jm_s_1 2))))) (jcase156))]
        [jcase156 (lambda () (void)
                (jreturn (not (eq? (JR.get-field f_inverted this) (JR.send (JR.get-field f_state this) jm_anyGamepadButtonReleased_1 (JR.castIntegral 'INT (JR.send this jm_n_1 1)))))) (jcase157))]
        [jcase157 (lambda () (void)
                (jreturn (not (eq? (JR.get-field f_inverted this) (JR.send (JR.get-field f_state this) jm_touchBeganOnSide_2 (JR.equalsIgnoreCase "Left" (JR.send this jm_s_1 2)) (JR.send (JR.get-field f_util this) jm_SceneWindowWidth_0))))) (jcase158))]
        [jcase158 (lambda () (void)
                (begin
                    (set! _end (JR.i32 (- (JR.length (JR.get-field f_parameters this)) 1)))
                    (set! _animationIndex (Integer.jm_parseInt_1 (JR.send this jm_p_1 _end)))
                    (JR.send this jm_collect_2 (JR.send this jm_p_1 1) (JR.get-field f_selection this))
                    (let/ec jbreak (JR.forEach (JR.get-field f_selection this) (lambda (_player)
                            (let/ec jcontinue
                        (when (or (not (JR.send (JR.get-field f_platforms (JR.get-field f_state this)) jm_grounded_1 _player)) (not (equal? (JR.send this jm_p_1 _animationIndex) (JR.send (JR.get-field f_gdObject _player) jm_getAnimationFromIndex_1 (JR.get-field f_animation (JR.get-field f_gdObject _player))))))
                            (begin
                            (jcontinue (void))))
                        (set! _frame (JR.send (JR.send _player jm_getIndexedAnimationInterface_0) jm_getFrame_0))
                        (begin
                            (set! _i (JR.i32 (+ _animationIndex 1)))
                            (let/ec jbreak (let jloop () (when (< _i _end)
                                (let/ec jcontinue
                            (when (= _frame (Integer.jm_parseInt_1 (JR.send this jm_p_1 _i)))
                                (begin
                                (jreturn (not (JR.get-field f_inverted this))))))
                                (set! _i (JR.i32 (+ _i 1))) (jloop)))))))))
                    (jreturn (JR.get-field f_inverted this))) (jcase159))]
        [jcase159 (lambda () (void)
                (JR.send (JR.get-field f_relativePointer (JR.get-field f_state this)) jm_request_2 (JR.send (JR.get-field f_util this) jm_MouseX_0) (JR.send (JR.get-field f_util this) jm_MouseY_0))
                (jreturn #t) (jcase160))]
        [jcase160 (lambda () (void)
                (JR.send (JR.get-field f_relativePointer (JR.get-field f_state this)) jm_exit_0)
                (jreturn #t) (jcase161))]
        [jcase161 (lambda () (void)
                (jreturn (JR.get-field f_inverted this)) (jcase162))]
        [jcase162 (lambda () (void)
                (jreturn (not (JR.get-field f_inverted this))) (jcase163))]
        [jcase163 (lambda () (void)
            (void) (jcase164))]
        [jcase164 (lambda () (void)
                (jreturn (not (eq? (JR.get-field f_inverted this) (JR.send (JR.get-field f_relativePointer (JR.get-field f_state this)) jm_active_0)))) (jcase165))]
        [jcase165 (lambda () (void)
                (JR.send (JR.get-field f_relativePointer (JR.get-field f_state this)) jm_hover_2 (JR.send (JR.get-field f_util this) jm_MouseX_0) (JR.send (JR.get-field f_util this) jm_MouseY_0))
                (jreturn (not (eq? (JR.get-field f_inverted this) (or (not (= (JR.get-field f_dx (JR.get-field f_relativePointer (JR.get-field f_state this))) 0.0)) (not (= (JR.get-field f_dy (JR.get-field f_relativePointer (JR.get-field f_state this))) 0.0)))))) (jcase166))]
        [jcase166 (lambda () (void)
            (void) (jcase167))]
        [jcase167 (lambda () (void)
                (JR.send (JR.get-field f_relativePointer (JR.get-field f_state this)) jm_hover_2 (JR.send (JR.get-field f_util this) jm_MouseX_0) (JR.send (JR.get-field f_util this) jm_MouseY_0))
                (jreturn (not (eq? (JR.get-field f_inverted this) (JR.send this jm_matches_2 (if (JR.endsWith (JR.get-field f_type this) "MovementX") (JR.get-field f_dx (JR.get-field f_relativePointer (JR.get-field f_state this))) (JR.get-field f_dy (JR.get-field f_relativePointer (JR.get-field f_state this)))) 1)))) (jcase168))]
        [jcase168 (lambda () (void)
                (jreturn (not (eq? (JR.get-field f_inverted this) (JR.send this jm_matches_2 (JR.get-field f_touchSpeed (JR.get-field f_relativePointer (JR.get-field f_state this))) 1)))) (jcase169))]
        [jcase169 (lambda () (void)
                (JR.set-field! f_dx (JR.get-field f_relativePointer (JR.get-field f_state this)) (JR.send this jm_adjusted_2 (JR.get-field f_dx (JR.get-field f_relativePointer (JR.get-field f_state this))) 1))
                (jreturn #t) (jcase170))]
        [jcase170 (lambda () (void)
                (JR.set-field! f_dy (JR.get-field f_relativePointer (JR.get-field f_state this)) (JR.send this jm_adjusted_2 (JR.get-field f_dy (JR.get-field f_relativePointer (JR.get-field f_state this))) 1))
                (jreturn #t) (jcase171))]
        [jcase171 (lambda () (void)
                (JR.set-field! f_touchSpeed (JR.get-field f_relativePointer (JR.get-field f_state this)) (JR.send this jm_adjusted_2 (JR.get-field f_touchSpeed (JR.get-field f_relativePointer (JR.get-field f_state this))) 1))
                (jreturn #t) (jcase172))]
        [jcase172 (lambda () (void)
                (jreturn (not (eq? (JR.get-field f_inverted this) (JR.send (JR.get-field f_state this) jm_cursorMoving_2 (JR.send (JR.get-field f_util this) jm_MouseX_0) (JR.send (JR.get-field f_util this) jm_MouseY_0))))) (jcase173))]
        [jcase173 (lambda () (void)
                (jreturn (not (eq? (JR.get-field f_inverted this) (JR.send (JR.get-field f_state this) jm_cursorStill_3 (JR.send (JR.get-field f_util this) jm_MouseX_0) (JR.send (JR.get-field f_util this) jm_MouseY_0) (JR.send this jm_n_1 1))))) (jcase174))]
        [jcase174 (lambda () (void)
                (jreturn (not (eq? (JR.get-field f_inverted this) (not (JR.send (JR.send (JR.get-field f_state this) jm_gamepadType_1 (JR.castIntegral 'INT (JR.send this jm_n_1 1))) jm_isEmpty_0))))) (jcase175))]
        [jcase175 (lambda () (void)
                (begin
                    (set! _controllerPlayer (JR.send this jm_n_1 1))
                    (set! _controllerType (JR.send this jm_s_1 2))
                    (when (or (or (or (< _controllerPlayer 1.0) (> _controllerPlayer 5.0)) (not (= _controllerPlayer (JR.toDouble (JR.castIntegral 'INT _controllerPlayer))))) (= (string-length _controllerType) 0))
                        (begin
                        (jreturn (JR.get-field f_inverted this))))
                    (set! _controllerName (JR.send (JR.get-field f_state this) jm_gamepadType_1 (JR.castIntegral 'INT _controllerPlayer)))
                    (set! _length (string-length _controllerType))
                    (begin
                        (set! _offset 0)
                        (let/ec jbreak (let jloop () (when (<= _offset (JR.i32 (- (string-length _controllerName) _length)))
                            (let/ec jcontinue
                        (when (JR.regionMatches _controllerName #t _offset _controllerType 0 _length)
                            (begin
                            (jreturn (not (JR.get-field f_inverted this))))))
                            (set! _offset (JR.i32 (+ _offset 1))) (jloop)))))
                    (jreturn (JR.get-field f_inverted this))) (jcase176))]
        [jcase176 (lambda () (void)
            (void) (jcase177))]
        [jcase177 (lambda () (void)
                (jreturn (not (eq? (JR.get-field f_inverted this) (JR.send (JR.get-field f_state this) jm_held_1 (JR.send this jm_s_1 3))))) (jcase178))]
        [jcase178 (lambda () (void)
                (when (> (JR.send (JR.get-field f_state this) jm_gamepadCount_0) 0)
                    (begin
                    (jreturn (not (eq? (JR.get-field f_inverted this) (JR.send (JR.get-field f_state this) jm_buttonHeld_2 (JR.castIntegral 'INT (JR.send this jm_n_1 1)) (JR.send this jm_s_1 2)))))))
                (jreturn (not (eq? (JR.get-field f_inverted this) (JR.send (JR.get-field f_state this) jm_held_1 (JR.send this jm_s_1 2))))) (jcase179))]
        [jcase179 (lambda () (void)
                (jreturn (not (eq? (JR.get-field f_inverted this) (JR.send (JR.get-field f_state this) jm_held_1 (JR.send this jm_s_1 2))))) (jcase180))]
        [jcase180 (lambda () (void)
                (jreturn (not (eq? (JR.get-field f_inverted this) (JR.send (JR.get-field f_state this) jm_justPressed_1 "Escape")))) (jcase181))]
        [jcase181 (lambda () (void)
            (void) (jcase182))]
        [jcase182 (lambda () (void)
                (jreturn (not (eq? (JR.get-field f_inverted this) (JR.send (JR.get-field f_state this) jm_held_1 (JR.send this jm_s_1 1))))) (jcase183))]
        [jcase183 (lambda () (void)
                (JR.send (JR.get-field f_vibration (JR.get-field f_state this)) jm_start_1 (JR.castIntegral 'INT (JR.send this jm_n_1 0)))
                (jreturn #t) (jcase184))]
        [jcase184 (lambda () (void)
                (JR.send (JR.get-field f_vibration (JR.get-field f_state this)) jm_startPattern_1 (JR.send this jm_s_1 0))
                (jreturn #t) (jcase185))]
        [jcase185 (lambda () (void)
                (JR.send (JR.get-field f_saves (JR.get-field f_state this)) jm_configure_3 (JR.send this jm_p_1 1) (or (JR.equalsIgnoreCase "yes" (JR.send this jm_p_1 2)) (Boolean.jm_parseBoolean_1 (JR.send this jm_p_1 2))) (JR.send this jm_s_1 3))
                (jreturn #t) (jcase186))]
        [jcase186 (lambda () (void)
            (void) (jcase187))]
        [jcase187 (lambda () (void)
            (void) (jcase188))]
        [jcase188 (lambda () (void)
            (void) (jcase189))]
        [jcase189 (lambda () (void)
                (jreturn (not (eq? (JR.get-field f_inverted this) (JR.send (JR.get-field f_saves (JR.get-field f_state this)) jm_completed_3 (JR.startsWith (JR.get-field f_type this) "SaveState::Save") (JR.endsWith (JR.get-field f_type this) "Succeeded") (JR.send (JR.get-field f_state this) jm_frameIndex_0))))) (jcase190))]
        [jcase190 (lambda () (void)
            (void) (jcase191))]
        [jcase191 (lambda () (void)
                (jreturn (not (eq? (JR.get-field f_inverted this) (JR.send this jm_matches_2 (JR.send (JR.get-field f_saves (JR.get-field f_state this)) jm_elapsed_2 (JR.endsWith (JR.get-field f_type this) "Save") (JR.send (JR.get-field f_state this) jm_sceneTime_0)) 1)))) (jcase192))]
        [jcase192 (lambda () (void)
                (JR.send (JR.get-field f_state this) jm_listenForOrientation_1 #t)
                (jreturn #t) (jcase193))]
        [jcase193 (lambda () (void)
                (JR.send (JR.get-field f_state this) jm_listenForOrientation_1 #f)
                (jreturn #t) (jcase194))]
        [jcase194 (lambda () (void)
                (jreturn (not (eq? (JR.get-field f_inverted this) (JR.send (JR.get-field f_state this) jm_orientationActive_0)))) (jcase195))]
        [jcase195 (lambda () (void)
                (JR.send (JR.get-field f_vibration (JR.get-field f_state this)) jm_stop_0)
                (jreturn #t) (jcase196))]
        [jcase196 (lambda () (void)
                (JR.send (JR.get-field f_state this) jm_resetTimer_1 (JR.send this jm_s_1 1))
                (jreturn #t) (jcase197))]
        [jcase197 (lambda () (void)
            (void) (jcase198))]
        [jcase198 (lambda () (void)
                (begin
                    (set! _requireHit (equal? (JR.get-field f_type this) "AnyCollisionPoint"))
                    (set! _pointX (JR.send this jm_n_1 1))
                    (set! _pointY (JR.send this jm_n_1 2))
                    (JR.send this jm_collect_2 _name (JR.get-field f_selection this))
                    (let/ec jbreak (JR.forEach (JR.get-field f_selection this) (lambda (_candidate)
                            (let/ec jcontinue
                        (when (and (not (JR.send _candidate jm_isDestroyed_0)) (JR.send (JR.get-field f_platforms (JR.get-field f_state this)) jm_contains_3 _candidate (JR.castIntegral 'INT (JR.round JR.d2i (+ _pointX (* (JR.get-field f_originX this) (abs (JR.get-field f_scaleX (JR.get-field f_gdObject _candidate))))))) (JR.castIntegral 'INT (JR.round JR.d2i (+ _pointY (* (JR.get-field f_originY this) (abs (JR.get-field f_scaleY (JR.get-field f_gdObject _candidate)))))))))
                            (begin
                            (jreturn (not (eq? (JR.get-field f_inverted this) _requireHit)))))))))
                    (jreturn (eq? (JR.get-field f_inverted this) _requireHit))) (jcase199))]
        [jcase199 (lambda () (void)
            (void) (jcase200))]
        [jcase200 (lambda () (void)
            (void) (jcase201))]
        [jcase201 (lambda () (void)
                (set! _matchRequired (equal? (JR.get-field f_type this) "CursorOnAny"))
                (set! _visibleOnly (equal? (JR.get-field f_type this) "NoCursorOnVisibleObject"))
                (JR.send this jm_collect_2 _name (JR.get-field f_selection this))
                (let/ec jbreak (JR.forEach (JR.get-field f_selection this) (lambda (_candidate)
                        (let/ec jcontinue
                    (when (and _visibleOnly (not (JR.send _candidate jm_isVisible_0)))
                        (begin
                        (jcontinue (void))))
                    (when (and (not (JR.send _candidate jm_isDestroyed_0)) (JR.send (JR.get-field f_state this) jm_overPointer_3 _candidate (JR.send (JR.get-field f_util this) jm_MouseX_0) (JR.send (JR.get-field f_util this) jm_MouseY_0)))
                        (begin
                        (jreturn (not (eq? (JR.get-field f_inverted this) _matchRequired)))))))))
                (jreturn (eq? (JR.get-field f_inverted this) _matchRequired)) (jcase202))]
        [jcase202 (lambda () (void)
            (void) (jcase203))]
        [jcase203 (lambda () (void)
                (JR.send this jm_collect_2 _name (JR.get-field f_selection this))
                (set! _joystickPressed #f)
                (let/ec jbreak (JR.forEach (JR.get-field f_selection this) (lambda (_joystick)
                        (let/ec jcontinue
                    (when (JR.send (JR.get-field f_state this) jm_pressing_1 _joystick)
                        (begin
                        (set! _joystickPressed #t)
                        (jbreak (void))))))))
                (jreturn (not (eq? (JR.get-field f_inverted this) (if (equal? "NoJoystickPressed" (JR.get-field f_type this)) (not _joystickPressed) _joystickPressed)))) (jcase204))]
        [jcase204 (lambda () (void)
            (void) (jcase205))]
        [jcase205 (lambda () (void)
            (void) (jcase206))]
        [jcase206 (lambda () (void)
                (jreturn (not (eq? (JR.get-field f_inverted this) (JR.send (JR.get-field f_state this) jm_pointerDown_1 (JR.send this jm_s_1 1))))) (jcase207))]
        [jcase207 (lambda () (void)
                (JR.set-field! f_enabled (JR.get-field f_swipe (JR.get-field f_state this)) (Boolean.jm_parseBoolean_1 (JR.send this jm_p_1 1)))
                (when (not (JR.get-field f_enabled (JR.get-field f_swipe (JR.get-field f_state this))))
                    (begin
                    (JR.set-field! f_active (JR.get-field f_swipe (JR.get-field f_state this)) #f)))
                (jreturn #t) (jcase208))]
        [jcase208 (lambda () (void)
                (JR.set-field! f_layer (JR.get-field f_swipe (JR.get-field f_state this)) (JR.send this jm_s_1 2))
                (jreturn #t) (jcase209))]
        [jcase209 (lambda () (void)
                (JR.send this jm_collect_2 (JR.send this jm_p_1 1) (JR.get-field f_selection this))
                (when (JR.get-field f_active (JR.get-field f_swipe (JR.get-field f_state this)))
                    (begin
                    (let/ec jbreak (JR.forEach (JR.get-field f_selection this) (lambda (_painter)
                            (let/ec jcontinue
                        (when (is-a? (JR.get-field f_primitiveDrawing _painter) (GDPrimitiveDrawing.jclassValue))
                            (begin
                            (set! _swipe (JR.get-field f_swipe (JR.get-field f_state this)))
                            (JR.send (JR.get-field f_primitiveDrawing _painter) jm_draw_6 #f (JR.i32 (- (JR.get-field f_x _swipe) (JR.send _painter jm_getXP_0))) (JR.i32 (- (JR.get-field f_y _swipe) (JR.send _painter jm_getYP_0))) (JR.i32 (- (JR.get-field f_lastX _swipe) (JR.send _painter jm_getXP_0))) (JR.i32 (- (JR.get-field f_lastY _swipe) (JR.send _painter jm_getYP_0))) (JR.castIntegral 'INT (JR.send this jm_n_1 2)))))))))))
                (jreturn #t) (jcase210))]
        [jcase210 (lambda () (void)
                (jreturn (not (eq? (JR.get-field f_inverted this) (JR.get-field f_active (JR.get-field f_swipe (JR.get-field f_state this)))))) (jcase211))]
        [jcase211 (lambda () (void)
                (jreturn (not (eq? (JR.get-field f_inverted this) (= (JR.send (JR.get-field f_state this) jm_frameIndex_0) (JR.get-field f_endFrame (JR.get-field f_swipe (JR.get-field f_state this))))))) (jcase212))]
        [jcase212 (lambda () (void)
                (jreturn (not (eq? (JR.get-field f_inverted this) (JR.send (JR.get-field f_swipe (JR.get-field f_state this)) jm_direction_1 (JR.send this jm_s_1 1))))) (jcase213))]
        [jcase213 (lambda () (void)
            (void) (jcase214))]
        [jcase214 (lambda () (void)
                (jreturn (not (eq? (JR.get-field f_inverted this) (JR.send this jm_matches_2 (JR.send (JR.get-field f_swipe (JR.get-field f_state this)) jm_value_2 (JR.get-field f_type this) (JR.send (JR.get-field f_state this) jm_sceneTime_0)) 1)))) (jcase215))]
        [jcase215 (lambda () (void)
                (jreturn (not (eq? (JR.get-field f_inverted this) (JR.send (JR.get-field f_state this) jm_anyKeyPressed_0)))) (jcase216))]
        [jcase216 (lambda () (void)
                (jreturn (not (eq? (JR.get-field f_inverted this) (JR.send this jm_matches_2 (JR.send this jm_countInstances_2 _name (> (JR.length (JR.get-field f_instanceFilters this)) 0)) 1)))) (jcase217))]
        [jcase217 (lambda () (void)
                (jreturn (not (eq? (JR.get-field f_inverted this) (JR.send (JR.get-field f_state this) jm_justReleased_1 (JR.send this jm_s_1 1))))) (jcase218))]
        [jcase218 (lambda () (void)
                (jreturn (not (eq? (JR.get-field f_inverted this) (JR.send (JR.get-field f_state this) jm_pointerReleased_1 (JR.send this jm_s_1 1))))) (jcase219))]
        [jcase219 (lambda () (void)
                (JR.send (JR.send (JR.get-field f_state this) jm_physics_0) jm_changeGravityY_1 this)
                (jreturn #t) (jcase220))]
        [jcase220 (lambda () (void)
            (void) (jcase221))]
        [jcase221 (lambda () (void)
            (void) (jcase222))]
        [jcase222 (lambda () (void)
            (void) (jcase223))]
        [jcase223 (lambda () (void)
            (void) (jcase224))]
        [jcase224 (lambda () (void)
                (jreturn (not (eq? (JR.get-field f_inverted this) (not (= (JR.send (JR.send (JR.get-field f_state this) jm_physics_0) jm_jointValue_2 (JR.substring (JR.get-field f_type this) (string-length "Physics2::")) (JR.castIntegral 'INT (JR.send this jm_n_1 2))) 0.0))))) (jcase225))]
        [jcase225 (lambda () (void)
            (void) (jcase226))]
        [jcase226 (lambda () (void)
            (void) (jcase227))]
        [jcase227 (lambda () (void)
            (void) (jcase228))]
        [jcase228 (lambda () (void)
            (void) (jcase229))]
        [jcase229 (lambda () (void)
            (void) (jcase230))]
        [jcase230 (lambda () (void)
            (void) (jcase231))]
        [jcase231 (lambda () (void)
            (void) (jcase232))]
        [jcase232 (lambda () (void)
            (void) (jcase233))]
        [jcase233 (lambda () (void)
            (void) (jcase234))]
        [jcase234 (lambda () (void)
            (void) (jcase235))]
        [jcase235 (lambda () (void)
            (void) (jcase236))]
        [jcase236 (lambda () (void)
            (void) (jcase237))]
        [jcase237 (lambda () (void)
            (void) (jcase238))]
        [jcase238 (lambda () (void)
            (void) (jcase239))]
        [jcase239 (lambda () (void)
            (void) (jcase240))]
        [jcase240 (lambda () (void)
            (void) (jcase241))]
        [jcase241 (lambda () (void)
            (void) (jcase242))]
        [jcase242 (lambda () (void)
            (void) (jcase243))]
        [jcase243 (lambda () (void)
            (void) (jcase244))]
        [jcase244 (lambda () (void)
            (void) (jcase245))]
        [jcase245 (lambda () (void)
            (void) (jcase246))]
        [jcase246 (lambda () (void)
            (void) (jcase247))]
        [jcase247 (lambda () (void)
            (void) (jcase248))]
        [jcase248 (lambda () (void)
            (void) (jcase249))]
        [jcase249 (lambda () (void)
            (void) (jcase250))]
        [jcase250 (lambda () (void)
            (void) (jcase251))]
        [jcase251 (lambda () (void)
            (void) (jcase252))]
        [jcase252 (lambda () (void)
            (void) (jcase253))]
        [jcase253 (lambda () (void)
            (void) (jcase254))]
        [jcase254 (lambda () (void)
            (void) (jcase255))]
        [jcase255 (lambda () (void)
            (void) (jcase256))]
        [jcase256 (lambda () (void)
                (JR.send (JR.send (JR.get-field f_state this) jm_physics_0) jm_adjustJoint_2 (JR.get-field f_type this) this)
                (jreturn #t) (jcase257))]
        [jcase257 (lambda () (void)
                (JR.send (JR.send (JR.get-field f_state this) jm_physics_0) jm_gravity_2 (JR.send this jm_n_1 2) (JR.send this jm_n_1 3))
                (jreturn #t) (jcase258))]
        [jcase258 (lambda () (void)
                (JR.send (JR.send (JR.get-field f_state this) jm_physics_0) jm_timeScale_1 (JR.send this jm_n_1 2))
                (jreturn #t) (jcase259))]
        [jcase259 (lambda () (void)
                (jreturn (not (eq? (JR.get-field f_inverted this) (JR.send this jm_matches_2 (JR.send (JR.send (JR.get-field f_state this) jm_physics_0) jm_reactionForce_1 (JR.castIntegral 'INT (JR.send this jm_n_1 2))) 3)))) (jcase260))]
        [jcase260 (lambda () (void)
                (JR.send (JR.send (JR.get-field f_state this) jm_physics_0) jm_target_3 (JR.castIntegral 'INT (JR.send this jm_n_1 2)) (JR.send this jm_n_1 3) (JR.send this jm_n_1 4))
                (jreturn #t) (jcase261))]
        [jcase261 (lambda () (void)
                (JR.send (JR.send (JR.get-field f_state this) jm_physics_0) jm_remove_1 (JR.castIntegral 'INT (JR.send this jm_n_1 2)))
                (jreturn #t) (jcase262))]
        [jcase262 (lambda () (void)
            (void) (jcase263))]
        [jcase263 (lambda () (void)
                (jreturn (not (eq? (JR.get-field f_inverted this) (JR.get-field f_touchStarted (JR.get-field f_state this))))) (jcase264))]
        [jcase264 (lambda () (void)
                (jreturn (not (eq? (JR.get-field f_inverted this) (JR.send (JR.get-field f_state this) jm_justPressed_1 (JR.send this jm_s_1 1))))) (jcase265))]
        [jcase265 (lambda () (void)
                (when (JR.contains _name ".")
                    (begin
                    (set! _booleanOwner (JR.send this jm_owner_1 _name))
                    (set! _current (and (JR.send (JR.get-field f_variables this) jm_has_2 _booleanOwner _name) (JR.equals #t (JR.send (JR.get-field f_variables this) jm_get_2 _booleanOwner _name))))
                    (JR.send (JR.get-field f_variables this) jm_set_3 _booleanOwner _name (if (equal? "Toggle" (JR.send this jm_p_1 1)) (not _current) (Boolean.jm_parseBoolean_1 (JR.send this jm_p_1 1))))
                    (jreturn #t)))
                (JR.send (JR.get-field f_eventNumbers (JR.get-field f_state this)) jm_put_2 _name (if (Boolean.jm_parseBoolean_1 (JR.send this jm_p_1 1)) 1.0 0.0))
                (jreturn #t) (jcase266))]
        [jcase266 (lambda () (void)
                (when (JR.contains _name ".")
                    (begin
                    (set! _booleanOwner (JR.send this jm_owner_1 _name))
                    (set! _current (and (JR.send (JR.get-field f_variables this) jm_has_2 _booleanOwner _name) (JR.equals #t (JR.send (JR.get-field f_variables this) jm_get_2 _booleanOwner _name))))
                    (jreturn (not (eq? (JR.get-field f_inverted this) (eq? _current (Boolean.jm_parseBoolean_1 (JR.send this jm_p_1 1))))))))
                (jreturn (not (eq? (JR.get-field f_inverted this) (eq? (not (eq? (JR.send (JR.get-field f_eventNumbers (JR.get-field f_state this)) jm_getOrDefault_2 _name 0.0) 0)) (Boolean.jm_parseBoolean_1 (JR.send this jm_p_1 1)))))) (jcase267))]
        [jcase267 (lambda () (void)
                (begin
                    (set! _variable (JR.send this jm_structurePath_1 _name))
                    (set! _value (if (JR.send (JR.get-field f_variables this) jm_has_2 (JR.get-field f_game this) _variable) (JR.str (JR.send (JR.get-field f_variables this) jm_get_2 (JR.get-field f_game this) _variable)) (JR.send (JR.get-field f_implicitStructureStrings (JR.get-field f_game this)) jm_getOrDefault_2 _variable "")))
                    (jreturn (not (eq? (JR.get-field f_inverted this) (GDInstructionOperands.jm_compare_3 (JR.compareTo _value (JR.send this jm_s_1 2)) (JR.send this jm_p_1 1) 0))))) (jcase268))]
        [jcase268 (lambda () (void)
                (when (and (JR.endsWith _name ".ObjectName()") (JR.send (JR.get-field f_state this) jm_hasPointerInput_0))
                    (begin
                    (JR.send this jm_collect_2 (JR.substring _name 0 (JR.i32 (- (string-length _name) (string-length ".ObjectName()")))) (JR.get-field f_selection this))
                    (let/ec jbreak (JR.forEach (JR.get-field f_selection this) (lambda (_candidate)
                            (let/ec jcontinue
                        (when (and (or (JR.send (JR.get-field f_state this) jm_pressing_1 _candidate) (JR.send (JR.get-field f_state this) jm_clicked_1 _candidate)) (GDInstructionOperands.jm_compare_3 (JR.send (JR.get-field f_name (JR.get-field f_gdObject _candidate)) jm_compareTo_1 (JR.send this jm_s_1 2)) (JR.send this jm_p_1 1) 0))
                            (begin
                            (jreturn (not (JR.get-field f_inverted this)))))))))
                    (jreturn (JR.get-field f_inverted this))))
                (jreturn (not (eq? (JR.get-field f_inverted this) (GDInstructionOperands.jm_compare_3 (JR.compareTo (JR.send this jm_s_1 0) (JR.send this jm_s_1 2)) (JR.send this jm_p_1 1) 0)))) (jcase269))]
        [jcase269 (lambda () (void)
                (jreturn (not (eq? (JR.get-field f_inverted this) (JR.send (JR.get-field f_state this) jm_timerPaused_1 (JR.send this jm_s_1 1))))) (jcase270))]
        [jcase270 (lambda () (void)
                (JR.send (JR.get-field f_state this) jm_pauseTimer_2 (JR.send this jm_s_1 1) #t)
                (jreturn #t) (jcase271))]
        [jcase271 (lambda () (void)
                (JR.send (JR.get-field f_state this) jm_pauseTimer_2 (JR.send this jm_s_1 1) #f)
                (jreturn #t) (jcase272))]
        [jcase272 (lambda () (void)
                (jreturn (not (eq? (JR.get-field f_inverted this) (JR.send (JR.get-field f_state this) jm_repeatEvery_2 (JR.send this jm_s_1 1) (JR.send this jm_n_1 2))))) (jcase273))]
        [jcase273 (lambda () (void)
                (jreturn (not (eq? (JR.get-field f_inverted this) (>= (JR.send (JR.get-field f_state this) jm_timerSeconds_1 (JR.send this jm_s_1 2)) (JR.send this jm_n_1 1))))) (jcase274))]
        [jcase274 (lambda () (void)
                (jreturn (not (eq? (JR.get-field f_inverted this) (JR.send (JR.get-field f_state this) jm_justReleased_1 (JR.send this jm_s_1 1))))) (jcase275))]
        [jcase275 (lambda () (void)
                (jreturn (not (eq? (JR.get-field f_inverted this) (JR.send this jm_matches_2 (JR.send (JR.get-field f_state this) jm_timerSeconds_1 (JR.send this jm_s_1 1)) 2)))) (jcase276))]
        [jcase276 (lambda () (void)
                (set! _item (JR.send this jm_s_1 2))
                (set! _itemCount (JR.concat (JR.concat (JR.concat (JR.concat "Inventories." (JR.str (JR.send this jm_s_1 1))) ".") _item) ".Count"))
                (jreturn (not (eq? (JR.get-field f_inverted this) (and (and (not (= (string-length _item) 0)) (JR.send (JR.get-field f_variables this) jm_has_2 (JR.get-field f_scene this) _itemCount)) (> (JR.toDouble (JR.send (JR.get-field f_variables this) jm_get_2 (JR.get-field f_scene this) _itemCount)) 0))))) (jcase277))]
        [jcase277 (lambda () (void)
            (void) (jcase278))]
        [jcase278 (lambda () (void)
                (jreturn (JR.send (JR.send (JR.get-field f_behaviorExpressions this) jm_get_1 (JR.get-field f_type this)) jm_processExtensionParams_4 (vector "" (JR.send this jm_s_1 1) (JR.send this jm_s_1 2)) (JR.newTypedArray #\I 0 3) (JR.newTypedArray #\J 0 3) (JR.newTypedArray #\F 0.0 3))) (jcase279))]
        [jcase279 (lambda () (void)
            (void) (jcase280))]
        [jcase280 (lambda () (void)
                (begin
                    (set! _first (if (equal? (JR.get-field f_type this) "Sticker::IsStuck") 1 0))
                    (JR.send this jm_collect_2 (JR.send this jm_p_1 _first) (JR.get-field f_selection this))
                    (set! _parents (ArrayList.jnew_0))
                    (JR.send this jm_collect_2 (JR.send this jm_p_1 (JR.i32 (+ _first 2))) _parents)
                    (when (>= (JR.get-field f_resultNode this) 0)
                        (begin
                        (set! _matches (JR.send (JR.get-field f_state this) jm_picks_1 (JR.get-field f_resultNode this)))
                        (JR.send _matches jm_reset_0)
                        (set! _found #f)
                        (let/ec jbreak (JR.forEach (JR.get-field f_selection this) (lambda (_child)
                                (let/ec jcontinue
                            (JR.send _matches jm_consider_1 _child)
                            (set! _attached #f)
                            (let/ec jbreak (JR.forEach _parents (lambda (_parent)
                                    (let/ec jcontinue
                                (when (JR.send (JR.get-field f_state this) jm_attached_2 _child _parent)
                                    (begin
                                    (set! _attached #t)
                                    (jbreak (void))))))))
                            (when (not (eq? _attached (JR.get-field f_inverted this)))
                                (begin
                                (JR.send _matches jm_include_1 _child)
                                (set! _found #t)))))))
                        (jreturn _found)))
                    (let/ec jbreak (JR.forEach (JR.get-field f_selection this) (lambda (_child)
                            (let/ec jcontinue
                        (let/ec jbreak (JR.forEach _parents (lambda (_parent)
                                (let/ec jcontinue
                            (when (JR.send (JR.get-field f_state this) jm_attached_2 _child _parent)
                                (begin
                                (jreturn (not (JR.get-field f_inverted this)))))))))))))
                    (jreturn (JR.get-field f_inverted this))) (jcase281))]
        [jcase281 (lambda () (void)
                (when (JR.get-field f_distanceTargets this)
                    (begin
                    (jreturn (JR.send this jm_selectDistanceTargets_0))))
                (when (>= (JR.get-field f_resultNode this) 0)
                    (begin
                    (jreturn (JR.send this jm_objects_3 _name _index _picked))))
                (JR.send this jm_collect_2 _name (JR.get-field f_selection this))
                (set! _destinationsForDistance (ArrayList.jnew_0))
                (JR.send this jm_collect_2 (JR.send this jm_p_1 1) _destinationsForDistance)
                (set! _distanceLimit (JR.send this jm_n_1 2))
                (let/ec jbreak (JR.forEach (JR.get-field f_selection this) (lambda (_from)
                        (let/ec jcontinue
                    (when (JR.send _from jm_isDestroyed_0)
                        (begin
                        (jcontinue (void))))
                    (let/ec jbreak (JR.forEach _destinationsForDistance (lambda (_to)
                            (let/ec jcontinue
                        (when (or (eq? _from _to) (JR.send _to jm_isDestroyed_0))
                            (begin
                            (jcontinue (void))))
                        (set! _dx (JR.toDouble (JR.i32 (- (JR.send (JR.get-field f_gdObject _to) jm_CenterX_0) (JR.send (JR.get-field f_gdObject _from) jm_CenterX_0)))))
                        (set! _dy (JR.toDouble (JR.i32 (- (JR.send (JR.get-field f_gdObject _to) jm_CenterY_0) (JR.send (JR.get-field f_gdObject _from) jm_CenterY_0)))))
                        (when (not (eq? (JR.get-field f_inverted this) (< (sqrt (+ (* _dx _dx) (* _dy _dy))) _distanceLimit)))
                            (begin
                            (JR.send this jm_pick_2 _picked _from)
                            (jreturn #t)))))))))))
                (jreturn #f) (jcase282))]
        [jcase282 (lambda () (void)
            (void) (jcase283))]
        [jcase283 (lambda () (void)
            (void) (jcase284))]
        [jcase284 (lambda () (void)
            (void) (jcase285))]
        [jcase285 (lambda () (void)
            (void) (jcase286))]
        [jcase286 (lambda () (void)
                (jreturn (not (eq? (JR.get-field f_inverted this) (GDLinkedGrid.jm_pathAction_2 this (JR.substring (JR.get-field f_type this) (JR.i32 (+ (JR.lastIndexOf (JR.get-field f_type this) "::") 2))))))) (jcase287))]
        [jcase287 (lambda () (void)
                (jreturn (JR.send this jm_canReach_1 _picked)) (jcase288))]
        [jcase288 (lambda () (void)
            (void) (jcase289))]
        [jcase289 (lambda () (void)
                (jreturn (not (eq? (JR.get-field f_inverted this) (GDLinkedGrid.jm_reach_3 this (JR.get-field f_resultNode this) (equal? (JR.get-field f_type this) "LinkTools::CanReachWithMaxWeight"))))) (jcase290))]
        [jcase290 (lambda () (void)
                (jreturn (GDLinkedGrid.jm_snap_1 this)) (jcase291))]
        [jcase291 (lambda () (void)
                (jreturn (GDLinkedGrid.jm_linkIsometric_1 this)) (jcase292))]
        [jcase292 (lambda () (void)
                (jreturn (JR.send this jm_calculateGridNeighbors_0)) (jcase293))]
        [jcase293 (lambda () (void)
                (jreturn (JR.send this jm_linkHexagonalNeighbors_1 _picked)) (jcase294))]
        [jcase294 (lambda () (void)
                (JR.send this jm_collect_2 (JR.send this jm_p_1 1) (JR.get-field f_selection this))
                (set! _sources (ArrayList.jnew_0))
                (JR.send this jm_collect_2 (JR.send this jm_p_1 2) _sources)
                (when (and (not (JR.send _sources jm_isEmpty_0)) (> (JR.length _picked) 0))
                    (begin
                    (set! _source (JR.send this jm_sourceLayer_1 _sources))
                    (JR.send _sources jm_clear_0)
                    (JR.send _sources jm_add_1 _source)))
                (set! _linked (JR.send (JR.get-field f_state this) jm_picks_1 (JR.get-field f_resultNode this)))
                (JR.send _linked jm_reset_0)
                (set! _foundLink #f)
                (let/ec jbreak (JR.forEach (JR.get-field f_selection this) (lambda (_candidate)
                        (let/ec jcontinue
                    (JR.send _linked jm_consider_1 _candidate)
                    (let/ec jbreak (JR.forEach _sources (lambda (_source)
                            (let/ec jcontinue
                        (when (or (JR.send (JR.get-field f_linkedGDGameLayerList _candidate) jm_contains_1 _source) (JR.send (JR.get-field f_linkedGDGameLayerList _source) jm_contains_1 _candidate))
                            (begin
                            (JR.send _linked jm_include_1 _candidate)
                            (when (not _foundLink)
                                (begin
                                (JR.send this jm_pick_2 _picked _candidate)))
                            (set! _foundLink #t)
                            (jbreak (void))))))))))))
                (jreturn (not (eq? (JR.get-field f_inverted this) _foundLink))) (jcase295))]
        [jcase295 (lambda () (void)
                (JR.send this jm_collect_2 (JR.send this jm_p_1 1) (JR.get-field f_selection this))
                (set! _linkedPartners (ArrayList.jnew_0))
                (JR.send this jm_collect_2 (JR.send this jm_p_1 2) _linkedPartners)
                (let/ec jbreak (JR.forEach (JR.get-field f_selection this) (lambda (_source)
                        (let/ec jcontinue
                    (let/ec jbreak (JR.forEach _linkedPartners (lambda (_partner)
                            (let/ec jcontinue
                        (JR.send (JR.get-field f_linkedGDGameLayerList _source) jm_remove_1 _partner)
                        (JR.send (JR.get-field f_linkedGDGameLayerList _partner) jm_remove_1 _source)))))))))
                (jreturn #t) (jcase296))]
        [jcase296 (lambda () (void)
                (JR.send this jm_collect_2 (JR.send this jm_p_1 1) (JR.get-field f_selection this))
                (let/ec jbreak (JR.forEach _picked (lambda (_selectedOwner)
                        (let/ec jcontinue
                    (when (and (not (JR.null? _selectedOwner)) (JR.send (JR.get-field f_selection this) jm_contains_1 _selectedOwner))
                        (begin
                        (JR.send (JR.get-field f_selection this) jm_clear_0)
                        (JR.send (JR.get-field f_selection this) jm_add_1 _selectedOwner)
                        (jbreak (void))))))))
                (let/ec jbreak (JR.forEach (JR.get-field f_selection this) (lambda (_linkedOwner)
                        (let/ec jcontinue
                    (GDInstruction.jm_unlinkAll_1 _linkedOwner)))))
                (jreturn #t) (jcase297))]
        [jcase297 (lambda () (void)
            (void) (jcase298))]
        [jcase298 (lambda () (void)
                (jreturn (JR.send this jm_followRectangleBorder_1 _picked)) (jcase299))]
        [jcase299 (lambda () (void)
                (JR.send this jm_collect_2 (JR.send this jm_p_1 1) (JR.get-field f_selection this))
                (when (and (JR.get-field f_createdOrbitTarget this) (> (JR.send (JR.get-field f_selection this) jm_size_0) 1))
                    (begin
                    (JR.send (JR.send (JR.get-field f_selection this) jm_subList_2 0 (JR.i32 (- (JR.send (JR.get-field f_selection this) jm_size_0) 1))) jm_clear_0)))
                (set! _partners (ArrayList.jnew_0))
                (JR.send this jm_collect_2 (JR.send this jm_p_1 2) _partners)
                (when (and (> (JR.length (JR.get-field f_instanceFilters this)) 0) (= (JR.length _picked) 1))
                    (begin
                    (GDInstruction.jm_restrictLinkSource_2 (JR.get-field f_selection this) (vector-ref _picked 0))
                    (GDInstruction.jm_restrictLinkSource_2 _partners (vector-ref _picked 0))))
                (when (and (>= (JR.get-field f_nearestNode this) 0) (JR.send (JR.get-field f_nearestByNode (JR.get-field f_state this)) jm_containsKey_1 (JR.get-field f_nearestNode this)))
                    (begin
                    (set! _nearest (JR.send (JR.get-field f_nearestByNode (JR.get-field f_state this)) jm_get_1 (JR.get-field f_nearestNode this)))
                    (when (JR.send (JR.get-field f_selection this) jm_contains_1 _nearest)
                        (begin
                        (JR.send (JR.get-field f_selection this) jm_clear_0)
                        (JR.send (JR.get-field f_selection this) jm_add_1 _nearest)))
                    (when (JR.send _partners jm_contains_1 _nearest)
                        (begin
                        (JR.send _partners jm_clear_0)
                        (JR.send _partners jm_add_1 _nearest)))))
                (let/ec jbreak (JR.forEach (JR.get-field f_selection this) (lambda (_first)
                        (let/ec jcontinue
                    (let/ec jbreak (JR.forEach _partners (lambda (_second)
                            (let/ec jcontinue
                        (GDInstruction.jm_link_2 _first _second)))))))))
                (jreturn #t) (jcase300))]
        [jcase300 (lambda () (void)
                (jreturn (JR.send this jm_objects_3 (JR.send this jm_p_1 1) _index _picked)) (jcase301))]
        [jcase301 (lambda () (void)
            (void) (jcase302))]
        [jcase302 (lambda () (void)
                (jreturn (JR.send this jm_objects_3 (if (= (string-length (JR.send this jm_p_1 1)) 0) _name (JR.send this jm_p_1 1)) _index _picked)) (jcase303))]
        [jcase303 (lambda () (void)
            (void) (jcase304))]
        [jcase304 (lambda () (void)
            (void) (jcase305))]
        [jcase305 (lambda () (void)
            (void) (jcase306))]
        [jcase306 (lambda () (void)
                (jreturn (JR.send this jm_objects_3 (JR.send this jm_p_1 3) _index _picked)) (jcase307))]
        [jcase307 (lambda () (void)
                (jreturn (JR.send this jm_objects_3 (JR.send this jm_p_1 1) _index _picked)) (jcase308))]
        [jcase308 (lambda () (void)
            (void) (jcase309))]
        [jcase309 (lambda () (void)
                (JR.send this jm_collect_2 (if (= (string-length (JR.send this jm_p_1 1)) 0) _name (JR.send this jm_p_1 1)) (JR.get-field f_selection this))
                (jreturn (not (JR.get-field f_inverted this))) (jcase310))]
        [jcase310 (lambda () (void)
                (jreturn (not (eq? (JR.get-field f_inverted this) (JR.send this jm_castViewRay_1 _picked)))) (jcase311))]
        [jcase311 (lambda () (void)
                (jreturn (not (eq? (JR.get-field f_inverted this) (JR.send this jm_matches_2 (JR.send this jm_countInstances_2 (JR.send this jm_p_1 1) #f) 2)))) (jcase312))]
        [jcase312 (lambda () (void)
            (void) (jcase313))]
        [jcase313 (lambda () (void)
                (jreturn (not (eq? (JR.get-field f_inverted this) (JR.send this jm_matches_2 (JR.send this jm_n_1 0) 1)))) (jcase314))]
        [jcase314 (lambda () (void)
                (begin
                    (JR.send this jm_collect_2 (JR.send this jm_p_1 1) (JR.get-field f_selection this))
                    (when (JR.send (JR.get-field f_selection this) jm_isEmpty_0)
                        (begin
                        (jreturn #f)))
                    (set! _sprites (ArrayList.jnew_0))
                    (JR.send this jm_collect_2 (JR.send this jm_p_1 2) _sprites)
                    (when (JR.send _sprites jm_isEmpty_0)
                        (begin
                        (jreturn #f)))
                    (set! _target (if (JR.get-field f_createdOrbitTarget this) (JR.send _sprites jm_get_1 (JR.i32 (- (JR.send _sprites jm_size_0) 1))) (JR.send this jm_sourceLayer_1 _sprites)))
                    (jreturn (JR.send (JR.get-field f_state this) jm_renderStroke_2 (JR.send this jm_sourceLayer_1 (JR.get-field f_selection this)) _target))) (jcase315))]
        [jcase315 (lambda () (void)
                (begin
                    (JR.send this jm_collect_2 (JR.send this jm_p_1 1) (JR.get-field f_selection this))
                    (when (JR.send (JR.get-field f_selection this) jm_isEmpty_0)
                        (begin
                        (jreturn #t)))
                    (set! _target (JR.send this jm_pickedViewLayer_0))
                    (when (eq? (JR.get-field f_renderView _target) (GDRenderView.jstatic_EMPTY))
                        (begin
                        (JR.set-field! f_renderView _target (GDRenderView.jnew_0))))
                    (JR.send (JR.get-field f_renderView _target) jm_capture_6 (JR.get-field f_layerManager (JR.get-field f_state this)) (JR.send (JR.get-field f_state this) jm_cameraLeft_1 "") (JR.send (JR.get-field f_state this) jm_cameraTop_1 "") (JR.send (JR.get-field f_util this) jm_SceneWindowWidth_0) (JR.send (JR.get-field f_util this) jm_SceneWindowHeight_0) (JR.send this jm_p_1 2))
                    (jreturn #t)) (jcase316))]
        [jcase316 (lambda () (void)
                (begin
                    (JR.send this jm_collect_2 (JR.send this jm_p_1 1) (JR.get-field f_selection this))
                    (when (JR.send (JR.get-field f_selection this) jm_isEmpty_0)
                        (begin
                        (jreturn #t)))
                    (set! _focus (JR.get-field f_gdObject (JR.send this jm_pickedViewLayer_0)))
                    (set! _camera (JR.send this jm_s_1 6))
                    (set! _width (JR.send (JR.get-field f_util this) jm_SceneWindowWidth_0))
                    (set! _height (JR.send (JR.get-field f_util this) jm_SceneWindowHeight_0))
                    (set! _left (max (JR.castIntegral 'INT (JR.send this jm_n_1 2)) (min (JR.i32 (- (JR.castIntegral 'INT (JR.send this jm_n_1 4)) _width)) (JR.i32 (+ (JR.send _focus jm_X_0) (JR.idiv (JR.i32 (- (JR.get-field f_width _focus) _width)) 2))))))
                    (set! _top (max (JR.castIntegral 'INT (JR.send this jm_n_1 3)) (min (JR.i32 (- (JR.castIntegral 'INT (JR.send this jm_n_1 5)) _height)) (JR.i32 (+ (JR.send _focus jm_Y_0) (JR.idiv (JR.i32 (- (JR.get-field f_height _focus) _height)) 2))))))
                    (JR.send (JR.get-field f_state this) jm_centerWorldView_3 _camera _left _top)
                    (jreturn #t)) (jcase317))]
        [jcase317 (lambda () (void)
            (void) (jcase318))]
        [jcase318 (lambda () (void)
                (JR.send this jm_collect_2 (JR.send this jm_p_1 1) (JR.get-field f_selection this))
                (when (not (JR.send (JR.get-field f_selection this) jm_isEmpty_0))
                    (begin
                    (set! _focus (JR.get-field f_gdObject (JR.send (JR.get-field f_selection this) jm_get_1 0)))
                    (set! _camera (JR.send this jm_s_1 3))
                    (set! _left (JR.i32 (- (JR.i32 (+ (JR.send _focus jm_X_0) (JR.idiv (JR.get-field f_width _focus) 2))) (JR.idiv (JR.send (JR.get-field f_util this) jm_SceneWindowWidth_0) 2))))
                    (set! _top (JR.i32 (- (JR.i32 (+ (JR.send _focus jm_Y_0) (JR.idiv (JR.get-field f_height _focus) 2))) (JR.idiv (JR.send (JR.get-field f_util this) jm_SceneWindowHeight_0) 2))))
                    (when (JR.get-field f_roomView this)
                        (begin
                        (JR.send (JR.get-field f_state this) jm_centerWorldView_3 _camera _left _top)
                        (jreturn #t)))
                    (set! _physicsTarget (and (JR.send (JR.get-field f_state this) jm_hasPhysics_0) (JR.send (JR.send (JR.get-field f_state this) jm_physics_0) jm_hasAnchor_2 (JR.send (JR.get-field f_selection this) jm_get_1 0) "Center")))
                    (when (and _physicsTarget (or (JR.equalsIgnoreCase "yes" (JR.send this jm_p_1 2)) (JR.equalsIgnoreCase "true" (JR.send this jm_p_1 2))))
                        (begin
                        (JR.send (JR.send (JR.get-field f_state this) jm_physics_0) jm_followCamera_2 _camera (JR.send (JR.get-field f_selection this) jm_get_1 0))))
                    (if (or (or (or (JR.send (JR.get-field f_state this) jm_usesGroupCamera_1 _camera) (JR.send (JR.get-field f_platforms (JR.get-field f_state this)) jm_hasBodies_0)) (JR.send (JR.get-field f_topDown (JR.get-field f_state this)) jm_usesGrid_1 (JR.send (JR.get-field f_selection this) jm_get_1 0))) (JR.send (JR.get-field f_state this) jm_hasPhysics_0))
                        (begin
                        (JR.send (JR.get-field f_state this) jm_centerWorldView_3 _camera _left _top))
                        (begin
                        (JR.send this jm_setCameraOrigin_3 _camera (+ (JR.toDouble (JR.send (JR.get-field f_state this) jm_cameraLeft_1 _camera)) _left) (JR.i32 (+ (JR.send (JR.get-field f_state this) jm_cameraTop_1 _camera) _top)))))))
                (jreturn #t) (jcase319))]
        [jcase319 (lambda () (void)
                (jreturn (not (eq? (JR.get-field f_inverted this) (JR.get-field f_resumed (JR.get-field f_state this))))) (jcase320))]
        [jcase320 (lambda () (void)
                (set! _sign (if (equal? "-" (JR.send this jm_p_1 1)) (JR.i32 (- 1)) 1))
                (when (equal? "=" (JR.send this jm_p_1 1))
                    (begin
                    (JR.set-field! f_cameraPitch (JR.get-field f_state this) 0.0)
                    (JR.set-field! f_cameraYaw (JR.get-field f_state this) 0.0)))
                (when (not (= (string-length (JR.send this jm_p_1 2)) 0))
                    (begin
                    (JR.update! (JR.get-field f_cameraPitch (JR.get-field f_state this)) jold (+ jold (* (JR.toDouble _sign) (JR.send this jm_n_1 2))))))
                (when (not (= (string-length (JR.send this jm_p_1 3)) 0))
                    (begin
                    (JR.update! (JR.get-field f_cameraYaw (JR.get-field f_state this)) jold (+ jold (* (JR.toDouble _sign) (JR.send this jm_n_1 3))))))
                (jreturn #t) (jcase321))]
        [jcase321 (lambda () (void)
                (set! _scale (JR.send this jm_n_1 1))
                (when (and (>= _scale 0.0) (Double.jm_isFinite_1 _scale))
                    (begin
                    (JR.set-field! f_timeScale (JR.get-field f_state this) _scale)))
                (jreturn #t) (jcase322))]
        [jcase322 (lambda () (void)
                (set! _layerScale (JR.send this jm_n_1 2))
                (when (and (>= _layerScale 0.0) (Double.jm_isFinite_1 _layerScale))
                    (begin
                    (JR.send (JR.get-field f_layerTimeScale (JR.get-field f_state this)) jm_put_2 (JR.send this jm_s_1 1) _layerScale)))
                (jreturn #t) (jcase323))]
        [jcase323 (lambda () (void)
                (jreturn (not (eq? (JR.get-field f_inverted this) (JR.send this jm_matches_2 (JR.get-field f_timeScale (JR.get-field f_state this)) 1)))) (jcase324))]
        [jcase324 (lambda () (void)
                (jreturn (not (eq? (JR.get-field f_inverted this) (JR.send this jm_matches_2 (+ (JR.toDouble (JR.send (JR.get-field f_state this) jm_cameraLeft_1 (JR.send this jm_s_1 3))) (/ (JR.toDouble (JR.send (JR.get-field f_util this) jm_SceneWindowWidth_0)) 2.0)) 1)))) (jcase325))]
        [jcase325 (lambda () (void)
                (jreturn (not (eq? (JR.get-field f_inverted this) (JR.send this jm_matches_2 (+ (JR.toDouble (JR.send (JR.get-field f_state this) jm_cameraTop_1 (JR.send this jm_s_1 3))) (/ (JR.toDouble (JR.send (JR.get-field f_util this) jm_SceneWindowHeight_0)) 2.0)) 1)))) (jcase326))]
        [jcase326 (lambda () (void)
                (jreturn (not (eq? (JR.get-field f_inverted this) (JR.send this jm_matches_2 (JR.send (JR.get-field f_layerTimeScale (JR.get-field f_state this)) jm_getOrDefault_2 (JR.send this jm_s_1 1) 1.0) 2)))) (jcase327))]
        [jcase327 (lambda () (void)
                (jreturn (JR.send this jm_objects_3 _name _index _picked)))]) (cond
        [(or (equal? jswitch "ObjectSlicer::SliceObjectIntoPieces")) (jcase1)]
        [(or (equal? jswitch "CreateByName")) (jcase2)]
        [(or (equal? jswitch "TileMapTools::SnapOnTile")) (jcase3)]
        [(or (equal? jswitch "TileMapTools::SetTileIdAtObject")) (jcase4)]
        [(or (equal? jswitch "TileMapTools::RemoveTileAtObject")) (jcase5)]
        [(or (equal? jswitch "RTSUnitSelection::RTSUnitSelection")) (jcase6)]
        [(or (equal? jswitch "RoomBasedCameraMovement::ActiveRoomChanged")) (jcase7)]
        [(or (equal? jswitch "RoomBasedCameraMovement::IsCameraMoving")) (jcase8)]
        [(or (equal? jswitch "RoomBasedCameraMovement::IsCameraZooming")) (jcase9)]
        [(or (equal? jswitch "RoomBasedCameraMovement::MoveCameraToActiveRoom")) (jcase10)]
        [(or (equal? jswitch "Noise::Create")) (jcase11)]
        [(or (equal? jswitch "Noise::SetSeed")) (jcase12)]
        [(or (equal? jswitch "Noise::SetFrequency")) (jcase13)]
        [(or (equal? jswitch "Noise::SetOctaves")) (jcase14)]
        [(or (equal? jswitch "Noise::SetPersistence")) (jcase15)]
        [(or (equal? jswitch "Noise::SetLacunarity")) (jcase16)]
        [(or (equal? jswitch "Checkpoints::SaveCheckpoint")) (jcase17)]
        [(or (equal? jswitch "Checkpoints::CheckpointExist")) (jcase18)]
        [(or (equal? jswitch "Checkpoints::LoadCheckpoint")) (jcase19)]
        [(or (equal? jswitch "CreateMultipleCopiesOfObject::CreateMultipleCopiesOfObject")) (jcase20)]
        [(or (equal? jswitch "RectangularFloodFill::RectangularFloodFill")) (jcase21)]
        [(or (equal? jswitch "ChatBubble::ChatBubble::DrawChatBubble")) (jcase22)]
        [(or (equal? jswitch "ChatBubble::ChatBubble::DrawChatBubbleWithNameTag")) (jcase23)]
        [(or (equal? jswitch "SpriteMasking::Mask")) (jcase24)]
        [(or (equal? jswitch "SpriteMasking::MaskWithShapePainter")) (jcase25)]
        [(or (equal? jswitch "CurvedMovement::CreatePathFromSvg")) (jcase26)]
        [(or (equal? jswitch "CurvedMovement::ScalePath")) (jcase27)]
        [(or (equal? jswitch "SetSceneVariableAsBoolean")) (jcase28)]
        [(or (equal? jswitch "SceneVariableAsBoolean")) (jcase29)]
        [(or (equal? jswitch "ToggleSceneVariableAsBoolean")) (jcase30)]
        [(or (equal? jswitch "ToggleGlobalVariableAsBoolean")) (jcase31)]
        [(or (equal? jswitch "PushNumber")) (jcase32)]
        [(or (equal? jswitch "SceneVariablePushNumber")) (jcase33)]
        [(or (equal? jswitch "GlobalVariablePushString")) (jcase34)]
        [(or (equal? jswitch "PushString")) (jcase35)]
        [(or (equal? jswitch "ArrayTools::AppendAll")) (jcase36)]
        [(or (equal? jswitch "ArrayTools::ObjectShuffle")) (jcase37)]
        [(or (equal? jswitch "ArrayTools::Shuffle")) (jcase38)]
        [(or (equal? jswitch "ArrayTools::Sort")) (jcase39)]
        [(or (equal? jswitch "VariableClearChildren")) (jcase40)]
        [(or (equal? jswitch "ClearVariableChildren")) (jcase41)]
        [(or (equal? jswitch "SceneVariableRemoveAt")) (jcase42)]
        [(or (equal? jswitch "GlobalVariableRemoveAt")) (jcase43)]
        [(or (equal? jswitch "SceneVariableChildCount")) (jcase44)]
        [(or (equal? jswitch "RemoveVariableAt")) (jcase45)]
        [(or (equal? jswitch "VariableRemoveChild")) (jcase46)]
        [(or (equal? jswitch "VariableChildExists2")) (jcase47)]
        [(or (equal? jswitch "VariableChildCount")) (jcase48)]
        [(or (equal? jswitch "CompareArgumentAsNumber")) (jcase49)]
        [(or (equal? jswitch "CopyVariableToArgument")) (jcase50)]
        [(or (equal? jswitch "CopyVariableToArgument2")) (jcase51)]
        [(or (equal? jswitch "CopyArgumentToVariable2")) (jcase52)]
        [(or (equal? jswitch "SendAsyncRequest")) (jcase53)]
        [(or (equal? jswitch "UnloadFile")) (jcase54)]
        [(or (equal? jswitch "SpatialSound::SetSoundPosition")) (jcase55)]
        [(or (equal? jswitch "SpatialSound::SetListenerPosition")) (jcase56)]
        [(or (equal? jswitch "GlobalVariableAsBoolean")) (jcase57)]
        [(or (equal? jswitch "SetGlobalVariableAsBoolean")) (jcase58)]
        [(or (equal? jswitch "GlobalVolume")) (jcase59)]
        [(or (equal? jswitch "Toolbar::SelectedTool")) (jcase60)]
        [(or (equal? jswitch "Toolbar::SetTool")) (jcase61)]
        [(or (equal? jswitch "Toolbar::UpdateToolSelection")) (jcase62)]
        [(or (equal? jswitch "SetGlobalVolume")) (jcase63)]
        [(or (equal? jswitch "ModGlobalVolume")) (jcase64)]
        [(or (equal? jswitch "SetSoundChannelPitch")) (jcase65)]
        [(or (equal? jswitch "SetSoundChannelVolume")) (jcase66)]
        [(or (equal? jswitch "SetMusicChannelVolume")) (jcase67)]
        [(or (equal? jswitch "ModVolumeMusicCanal")) (jcase68)]
        [(or (equal? jswitch "ModPitchMusicChannel")) (jcase69)]
        [(or (equal? jswitch "ModPlayingOffsetMusicChannel")) (jcase70)]
        [(or (equal? jswitch "ModPlayingOffsetSoundChannel")) (jcase71)]
        [(or (equal? jswitch "SoundChannelPlayingOffset")) (jcase72)]
        [(or (equal? jswitch "MusicChannelPlayingOffset")) (jcase73)]
        [(or (equal? jswitch "SoundChannelPitch")) (jcase74)]
        [(or (equal? jswitch "StopSoundChannel")) (jcase75)]
        [(or (equal? jswitch "StopMusicChannel")) (jcase76)]
        [(or (equal? jswitch "UnloadAllAudio")) (jcase77)]
        [(or (equal? jswitch "MusicPlaying")) (jcase78)]
        [(or (equal? jswitch "MusicPaused")) (jcase79)]
        [(or (equal? jswitch "SoundChannelVolume")) (jcase80)]
        [(or (equal? jswitch "MusicChannelVolume")) (jcase81)]
        [(or (equal? jswitch "MusicCanalVolume")) (jcase82)]
        [(or (equal? jswitch "FileSystem::MakeDirectory")) (jcase83)]
        [(or (equal? jswitch "FileSystem.MakeDirectory")) (jcase84)]
        [(or (equal? jswitch "Screenshot::TakeScreenshot")) (jcase85)]
        [(or (equal? jswitch "ShowLayer")) (jcase86)]
        [(or (equal? jswitch "HideLayer")) (jcase87)]
        [(or (equal? jswitch "LayerVisible")) (jcase88)]
        [(or (equal? jswitch "SetWindowTitle")) (jcase89)]
        [(or (equal? jswitch "SetAdaptGameResolutionAtRuntime")) (jcase90)]
        [(or (equal? jswitch "SetGameResolutionResizeMode")) (jcase91)]
        [(or (equal? jswitch "HideCursor")) (jcase92)]
        [(or (equal? jswitch "CacheSouris")) (jcase93)]
        [(or (equal? jswitch "ShowCursor")) (jcase94)]
        [(or (equal? jswitch "MontreSouris")) (jcase95)]
        [(or (equal? jswitch "IsMouseInsideCanvas")) (jcase96)]
        [(or (equal? jswitch "CameraBorderLeft")) (jcase97)]
        [(or (equal? jswitch "CameraBorderTop")) (jcase98)]
        [(or (equal? jswitch "CameraBorderRight")) (jcase99)]
        [(or (equal? jswitch "CameraBorderBottom")) (jcase100)]
        [(or (equal? jswitch "CameraAngle")) (jcase101)]
        [(or (equal? jswitch "SetCameraAngle")) (jcase102)]
        [(or (equal? jswitch "RotateCamera")) (jcase103)]
        [(or (equal? jswitch "SetGameResolutionSize")) (jcase104)]
        [(or (equal? jswitch "FollowObjectsWithCamera::FollowObjectsWithCamera")) (jcase105)]
        [(or (equal? jswitch "FollowObjectsWithCamera::FollowMultipleObjectsWithCamera")) (jcase106)]
        [(or (equal? jswitch "CopyCameraSettings::CopyCameraSettings")) (jcase107)]
        [(or (equal? jswitch "TravelToRandomPositions::TravelToRandomPositions")) (jcase108)]
        [(or (equal? jswitch "Tween::TweenSceneVariableNumber3")) (jcase109)]
        [(or (equal? jswitch "Tween::TweenCameraPosition")) (jcase110)]
        [(or (equal? jswitch "ZoomCamera")) (jcase111)]
        [(or (equal? jswitch "SetCameraCenterX")) (jcase112)]
        [(or (equal? jswitch "SetCameraCenterY")) (jcase113)]
        [(or (equal? jswitch "ClampCamera")) (jcase114)]
        [(or (equal? jswitch "DragCameraWithPointer::DragCameraWithPointer")) (jcase115)]
        [(or (equal? jswitch "PauseMusicChannel")) (jcase116)]
        [(or (equal? jswitch "ResumeMusicChannel")) (jcase117)]
        [(or (equal? jswitch "RePlaySoundCanal")) (jcase118)]
        [(or (equal? jswitch "PauseSoundCanal")) (jcase119)]
        [(or (equal? jswitch "FadeMusicVolume")) (jcase120)]
        [(or (equal? jswitch "FadeSoundVolume")) (jcase121)]
        [(or (equal? jswitch "MouseX")) (jcase122)]
        [(or (equal? jswitch "CursorX")) (jcase123)]
        [(or (equal? jswitch "MouseY")) (jcase124)]
        [(or (equal? jswitch "SourisY")) (jcase125)]
        [(or (equal? jswitch "SoundPaused")) (jcase126)]
        [(or (equal? jswitch "SoundStopped")) (jcase127)]
        [(or (equal? jswitch "SoundPlaying")) (jcase128)]
        [(or (equal? jswitch "VarScene")) (jcase129)]
        [(or (equal? jswitch "NumberVariable")) (jcase130)]
        [(or (equal? jswitch "StringVariable")) (jcase131)]
        [(or (equal? jswitch "SetStringVariable")) (jcase132)]
        [(or (equal? jswitch "JSONToVariableStructure2")) (jcase133)]
        [(or (equal? jswitch "JSONToGlobalVariableStructure")) (jcase134)]
        [(or (equal? jswitch "ModVarGlobalTxt")) (jcase135)]
        [(or (equal? jswitch "ModVarGlobal")) (jcase136)]
        [(or (equal? jswitch "ModVarSceneTxt")) (jcase137)]
        [(or (equal? jswitch "ModVarScene")) (jcase138)]
        [(or (equal? jswitch "SetNumberVariable")) (jcase139)]
        [(or (equal? jswitch "PinchGesture::IsPinching")) (jcase140)]
        [(or (equal? jswitch "TouchX")) (jcase141)]
        [(or (equal? jswitch "TouchY")) (jcase142)]
        [(or (equal? jswitch "HasTouchEnded")) (jcase143)]
        [(or (equal? jswitch "SystemInfo::HasTouchScreen")) (jcase144)]
        [(or (equal? jswitch "SystemInfo::IsPreview")) (jcase145)]
        [(or (equal? jswitch "AnyKeyReleased")) (jcase146)]
        [(or (equal? jswitch "VoiceRecognition::StartListening")) (jcase147)]
        [(or (equal? jswitch "VoiceRecognition::OnSuccess")) (jcase148)]
        [(or (equal? jswitch "VoiceRecognition::OnError")) (jcase149)]
        [(or (equal? jswitch "Gamepads::C_Any_Button_pressed")) (jcase150)]
        [(or (equal? jswitch "Gamepads::C_Button_released")) (jcase151)]
        [(or (equal? jswitch "SpriteMultitouchJoystick::StickForce")) (jcase152)]
        [(or (equal? jswitch "SpriteMultitouchJoystick::StickAngle")) (jcase153)]
        [(or (equal? jswitch "Gamepads::StickForce")) (jcase154)]
        [(or (equal? jswitch "Gamepads::IsButtonJustPressed")) (jcase155)]
        [(or (equal? jswitch "Gamepads::C_any_button_released")) (jcase156)]
        [(or (equal? jswitch "SpriteMultitouchJoystick::HasTouchStartedOnScreenSide")) (jcase157)]
        [(or (equal? jswitch "Player::IsSteppingOnFloor")) (jcase158)]
        [(or (equal? jswitch "MousePointerLock::RequestPointerLock")) (jcase159)]
        [(or (equal? jswitch "MousePointerLock::ExitPointerLock")) (jcase160)]
        [(or (equal? jswitch "MousePointerLock::isPointerActuallyLocked")) (jcase161)]
        [(or (equal? jswitch "MousePointerLock::isPointerLockUnavailable")) (jcase162)]
        [(or (equal? jswitch "MousePointerLock::isPointerLocked")) (jcase163)]
        [(or (equal? jswitch "MousePointerLock::isEmulatingPointerLock")) (jcase164)]
        [(or (equal? jswitch "MousePointerLock::IsMoving")) (jcase165)]
        [(or (equal? jswitch "MousePointerLock::MovementX")) (jcase166)]
        [(or (equal? jswitch "MousePointerLock::MovementY")) (jcase167)]
        [(or (equal? jswitch "MousePointerLock::TouchSpeedFactor")) (jcase168)]
        [(or (equal? jswitch "MousePointerLock::SetMovementX")) (jcase169)]
        [(or (equal? jswitch "MousePointerLock::SetMovementY")) (jcase170)]
        [(or (equal? jswitch "MousePointerLock::SetTouchSpeedFactor")) (jcase171)]
        [(or (equal? jswitch "CursorMovement::CursorIsMoving")) (jcase172)]
        [(or (equal? jswitch "CursorMovement::CursorStayStill")) (jcase173)]
        [(or (equal? jswitch "Gamepads::C_Controller_X_is_connected")) (jcase174)]
        [(or (equal? jswitch "Gamepads::C_Controller_type")) (jcase175)]
        [(or (equal? jswitch "Gamepads::C_Axis_pushed")) (jcase176)]
        [(or (equal? jswitch "SpriteMultitouchJoystick::IsDirectionPushed4Way")) (jcase177)]
        [(or (equal? jswitch "Gamepads::C_Button_pressed")) (jcase178)]
        [(or (equal? jswitch "SpriteMultitouchJoystick::IsButtonPressed")) (jcase179)]
        [(or (equal? jswitch "BackButton::onBackButtonPressed")) (jcase180)]
        [(or (equal? jswitch "KeyFromTextPressed")) (jcase181)]
        [(or (equal? jswitch "KeyPressed")) (jcase182)]
        [(or (equal? jswitch "DeviceVibration::StartVibration")) (jcase183)]
        [(or (equal? jswitch "DeviceVibration::StartVibrationPattern")) (jcase184)]
        [(or (equal? jswitch "SaveState::SetVariableSaveConfiguration")) (jcase185)]
        [(or (equal? jswitch "SaveState::SaveJustSucceeded")) (jcase186)]
        [(or (equal? jswitch "SaveState::SaveJustFailed")) (jcase187)]
        [(or (equal? jswitch "SaveState::LoadJustSucceeded")) (jcase188)]
        [(or (equal? jswitch "SaveState::LoadJustFailed")) (jcase189)]
        [(or (equal? jswitch "SaveState::TimeSinceLastSave")) (jcase190)]
        [(or (equal? jswitch "SaveState::TimeSinceLastLoad")) (jcase191)]
        [(or (equal? jswitch "DeviceSensors::ActivateOrientationListener")) (jcase192)]
        [(or (equal? jswitch "DeviceSensors::DeactivateOrientationListener")) (jcase193)]
        [(or (equal? jswitch "DeviceSensors::OrientationSensorActive")) (jcase194)]
        [(or (equal? jswitch "DeviceVibration::StopVibration")) (jcase195)]
        [(or (equal? jswitch "ResetTimer")) (jcase196)]
        [(or (equal? jswitch "NoCollisionPoint")) (jcase197)]
        [(or (equal? jswitch "AnyCollisionPoint")) (jcase198)]
        [(or (equal? jswitch "NoCursorOnVisibleObject")) (jcase199)]
        [(or (equal? jswitch "NoCursorOnObject")) (jcase200)]
        [(or (equal? jswitch "CursorOnAny")) (jcase201)]
        [(or (equal? jswitch "NoJoystickPressed")) (jcase202)]
        [(or (equal? jswitch "SpriteMultitouchJoystick::SpriteMultitouchJoystick::IsPressed")) (jcase203)]
        [(or (equal? jswitch "MouseButtonFromTextPressed")) (jcase204)]
        [(or (equal? jswitch "SourisBouton")) (jcase205)]
        [(or (equal? jswitch "MouseButtonPressed")) (jcase206)]
        [(or (equal? jswitch "SwipeGesture::EnableSwipeDetection")) (jcase207)]
        [(or (equal? jswitch "SwipeGesture::SetLayer")) (jcase208)]
        [(or (equal? jswitch "SwipeGesture::DrawSwipe")) (jcase209)]
        [(or (equal? jswitch "SwipeGesture::IsSwipeInProgress")) (jcase210)]
        [(or (equal? jswitch "SwipeGesture::HasSwipeJustEnded")) (jcase211)]
        [(or (equal? jswitch "SwipeGesture::SwipeDirection_4way")) (jcase212)]
        [(or (equal? jswitch "SwipeGesture::Distance")) (jcase213)]
        [(or (equal? jswitch "SwipeGesture::Duration")) (jcase214)]
        [(or (equal? jswitch "AnyKeyPressed")) (jcase215)]
        [(or (equal? jswitch "NbObjet")) (jcase216)]
        [(or (equal? jswitch "KeyReleased")) (jcase217)]
        [(or (equal? jswitch "MouseButtonReleased")) (jcase218)]
        [(or (equal? jswitch "Physics2::GravityY")) (jcase219)]
        [(or (equal? jswitch "Physics2::PrismaticJointLimitsEnabled")) (jcase220)]
        [(or (equal? jswitch "Physics2::PrismaticJointMotorEnabled")) (jcase221)]
        [(or (equal? jswitch "Physics2::RevoluteJointLimitsEnabled")) (jcase222)]
        [(or (equal? jswitch "Physics2::RevoluteJointMotorEnabled")) (jcase223)]
        [(or (equal? jswitch "Physics2::WheelJointMotorEnabled")) (jcase224)]
        [(or (equal? jswitch "Physics2::DistanceJointDampingRatio")) (jcase225)]
        [(or (equal? jswitch "Physics2::DistanceJointFrequency")) (jcase226)]
        [(or (equal? jswitch "Physics2::DistanceJointLength")) (jcase227)]
        [(or (equal? jswitch "Physics2::EnablePrismaticJointLimits")) (jcase228)]
        [(or (equal? jswitch "Physics2::EnablePrismaticJointMotor")) (jcase229)]
        [(or (equal? jswitch "Physics2::EnableRevoluteJointMotor")) (jcase230)]
        [(or (equal? jswitch "Physics2::EnableWheelJointMotor")) (jcase231)]
        [(or (equal? jswitch "Physics2::FrictionJointMaxForce")) (jcase232)]
        [(or (equal? jswitch "Physics2::FrictionJointMaxTorque")) (jcase233)]
        [(or (equal? jswitch "Physics2::GearJointRatio")) (jcase234)]
        [(or (equal? jswitch "Physics2::MotorJointAngularOffset")) (jcase235)]
        [(or (equal? jswitch "Physics2::MotorJointCorrectionFactor")) (jcase236)]
        [(or (equal? jswitch "Physics2::MotorJointMaxForce")) (jcase237)]
        [(or (equal? jswitch "Physics2::MotorJointMaxTorque")) (jcase238)]
        [(or (equal? jswitch "Physics2::MotorJointOffset")) (jcase239)]
        [(or (equal? jswitch "Physics2::MouseJointDampingRatio")) (jcase240)]
        [(or (equal? jswitch "Physics2::MouseJointFrequency")) (jcase241)]
        [(or (equal? jswitch "Physics2::MouseJointMaxForce")) (jcase242)]
        [(or (equal? jswitch "Physics2::PrismaticJointLimits")) (jcase243)]
        [(or (equal? jswitch "Physics2::PrismaticJointMaxMotorForce")) (jcase244)]
        [(or (equal? jswitch "Physics2::PrismaticJointMotorSpeed")) (jcase245)]
        [(or (equal? jswitch "Physics2::RevoluteJointLimits")) (jcase246)]
        [(or (equal? jswitch "Physics2::RevoluteJointMaxMotorTorque")) (jcase247)]
        [(or (equal? jswitch "Physics2::RopeJointMaxLength")) (jcase248)]
        [(or (equal? jswitch "Physics2::WeldJointDampingRatio")) (jcase249)]
        [(or (equal? jswitch "Physics2::WeldJointFrequency")) (jcase250)]
        [(or (equal? jswitch "Physics2::WheelJointDampingRatio")) (jcase251)]
        [(or (equal? jswitch "Physics2::WheelJointFrequency")) (jcase252)]
        [(or (equal? jswitch "Physics2::RevoluteJointMotorSpeed")) (jcase253)]
        [(or (equal? jswitch "Physics2::EnableRevoluteJointLimits")) (jcase254)]
        [(or (equal? jswitch "Physics2::WheelJointMaxMotorTorque")) (jcase255)]
        [(or (equal? jswitch "Physics2::WheelJointMotorSpeed")) (jcase256)]
        [(or (equal? jswitch "Physics2::Gravity")) (jcase257)]
        [(or (equal? jswitch "Physics2::TimeScale")) (jcase258)]
        [(or (equal? jswitch "Physics2::JointReactionForce")) (jcase259)]
        [(or (equal? jswitch "Physics2::MouseJointTarget")) (jcase260)]
        [(or (equal? jswitch "Physics2::Remove joint")) (jcase261)]
        [(or (equal? jswitch "HasAnyTouchOrMouseStarted")) (jcase262)]
        [(or (equal? jswitch "HasAnyTouchStarted")) (jcase263)]
        [(or (equal? jswitch "KeyFromTextJustPressed")) (jcase264)]
        [(or (equal? jswitch "SetBooleanVariable")) (jcase265)]
        [(or (equal? jswitch "BooleanVariable")) (jcase266)]
        [(or (equal? jswitch "VarGlobalTxt")) (jcase267)]
        [(or (equal? jswitch "BuiltinCommonInstructions::CompareStrings")) (jcase268)]
        [(or (equal? jswitch "TimerPaused")) (jcase269)]
        [(or (equal? jswitch "PauseTimer")) (jcase270)]
        [(or (equal? jswitch "UnPauseTimer")) (jcase271)]
        [(or (equal? jswitch "RepeatEveryXSeconds::Repeat")) (jcase272)]
        [(or (equal? jswitch "Timer")) (jcase273)]
        [(or (equal? jswitch "KeyFromTextReleased")) (jcase274)]
        [(or (equal? jswitch "CompareTimer")) (jcase275)]
        [(or (equal? jswitch "Inventories::HasItem")) (jcase276)]
        [(or (equal? jswitch "Inventories::AddItem")) (jcase277)]
        [(or (equal? jswitch "Inventories::RemoveItem")) (jcase278)]
        [(or (equal? jswitch "Sticker::IsStuck")) (jcase279)]
        [(or (equal? jswitch "Sticker::Sticker::IsStuck")) (jcase280)]
        [(or (equal? jswitch "Distance")) (jcase281)]
        [(or (equal? jswitch "LinkTools::LinkPathFinding::MoveTo")) (jcase282)]
        [(or (equal? jswitch "LinkTools::LinkPathFinding::ForgetPath")) (jcase283)]
        [(or (equal? jswitch "LinkTools::LinkPathFinding::HasReachedNode")) (jcase284)]
        [(or (equal? jswitch "LinkTools::LinkPathFinding::HasReachedDestination")) (jcase285)]
        [(or (equal? jswitch "LinkTools::LinkPathFinding::IsMoving")) (jcase286)]
        [(or (equal? jswitch "LinkTools::CanReach")) (jcase287)]
        [(or (equal? jswitch "LinkTools::CanReachWithMaxWeight")) (jcase288)]
        [(or (equal? jswitch "LinkTools::CanReachWithMaxLength")) (jcase289)]
        [(or (equal? jswitch "Isometry::SnapObjectToIsometricVirtualGrid")) (jcase290)]
        [(or (equal? jswitch "LinkTools::LinkIsometricRectangularNeighbors")) (jcase291)]
        [(or (equal? jswitch "MinesweeperFunctions::CalculateGridNeighbors")) (jcase292)]
        [(or (equal? jswitch "LinkTools::LinkHexagonalNeighbors")) (jcase293)]
        [(or (equal? jswitch "LinkedObjects::PickObjectsLinkedTo")) (jcase294)]
        [(or (equal? jswitch "LinkedObjects::RemoveLinkBetween")) (jcase295)]
        [(or (equal? jswitch "LinkedObjects::RemoveAllLinksOf")) (jcase296)]
        [(or (equal? jswitch "RectangleMovement::MoveToNearestCorner")) (jcase297)]
        [(or (equal? jswitch "RectangleMovement::MoveAlongBorderOfObject")) (jcase298)]
        [(or (equal? jswitch "LinkedObjects::LinkObjects")) (jcase299)]
        [(or (equal? jswitch "CharacterMovement::ChooseAnimationDirection")) (jcase300)]
        [(or (equal? jswitch "PickRandomInstance")) (jcase301)]
        [(or (equal? jswitch "AjoutHasard")) (jcase302)]
        [(or (equal? jswitch "ObjectStack::Contains")) (jcase303)]
        [(or (equal? jswitch "ObjectStack::ContainsAt")) (jcase304)]
        [(or (equal? jswitch "ObjectStack::HasOnTop")) (jcase305)]
        [(or (equal? jswitch "ObjectStack::ContainsBetween")) (jcase306)]
        [(or (equal? jswitch "SnapToGrid::SnapObjectToVirtualGrid")) (jcase307)]
        [(or (equal? jswitch "AjoutObjConcern")) (jcase308)]
        [(or (equal? jswitch "PickAllInstances")) (jcase309)]
        [(or (equal? jswitch "Raycaster3D::RaycastFromCameraCenter")) (jcase310)]
        [(or (equal? jswitch "SceneInstancesCount")) (jcase311)]
        [(or (equal? jswitch "BuiltinCommonInstructions::CompareNumbers")) (jcase312)]
        [(or (equal? jswitch "Egal")) (jcase313)]
        [(or (equal? jswitch "RenderToSprite::RenderObject")) (jcase314)]
        [(or (equal? jswitch "RenderToSprite::RenderScene")) (jcase315)]
        [(or (equal? jswitch "FixCamera")) (jcase316)]
        [(or (equal? jswitch "CentreCamera")) (jcase317)]
        [(or (equal? jswitch "CenterCameraOnObject")) (jcase318)]
        [(or (equal? jswitch "SceneJustResumed")) (jcase319)]
        [(or (equal? jswitch "WithThreeJS::Rotate3DCameraLikeHead")) (jcase320)]
        [(or (equal? jswitch "ChangeTimeScale")) (jcase321)]
        [(or (equal? jswitch "ChangeLayerTimeScale")) (jcase322)]
        [(or (equal? jswitch "TimeScale")) (jcase323)]
        [(or (equal? jswitch "CameraCenterX")) (jcase324)]
        [(or (equal? jswitch "CameraCenterY")) (jcase325)]
        [(or (equal? jswitch "LayerTimeScale")) (jcase326)] [else (jcase327)])))))))
    (define/public (jm_withNumberFilter_4 _name _operator _value _inverted)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_numberFilters this) jm_add_1 (vector _name _operator _value (JR.boolean _inverted)))
        (jreturn this))))
    (define/public (jm_matchesNumbers_1 _anyType)
    (let ([_value JR.null][_filter JR.null])
      (let/ec jreturn
        (let/ec jbreak (JR.forEach (JR.get-field f_numberFilters this) (lambda (_filter)
                (let/ec jcontinue
            (set! _value (JR.send this jm_numericVariable_2 _anyType (vector-ref _filter 0)))
            (when (eq? (Boolean.jm_parseBoolean_1 (vector-ref _filter 3)) (GDInstructionOperands.jm_compare_3 _value (vector-ref _filter 1) (JR.send this jm_number_1 (vector-ref _filter 2))))
                (begin
                (jreturn #f)))))))
        (jreturn #t))))
    (define/public (jm_withStringFilter_4 _name _operator _text _inverted)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_stringFilters this) jm_add_1 (vector _name _operator _text (JR.boolean _inverted)))
        (jreturn this))))
    (define/public (jm_withCaptionFilter_3 _operator _text _inverted)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_captionFilters this) jm_add_1 (vector _operator _text (JR.boolean _inverted)))
        (jreturn this))))
    (define/public (jm_matchesCaptions_1 _layer)
    (let ([_comparison JR.null][_filter JR.null])
      (let/ec jreturn
        (let/ec jbreak (JR.forEach (JR.get-field f_captionFilters this) (lambda (_filter)
                (let/ec jcontinue
            (set! _comparison (JR.send (JR.send _layer jm_Text_0) jm_compareTo_1 (JR.send this jm_text_1 (vector-ref _filter 1))))
            (when (eq? (Boolean.jm_parseBoolean_1 (vector-ref _filter 2)) (GDInstructionOperands.jm_compare_3 _comparison (vector-ref _filter 0) 0))
                (begin
                (jreturn #f)))))))
        (jreturn #t))))
    (define/public (jm_matchesStrings_1 _anyType)
    (let ([_stored JR.null][_filter JR.null])
      (let/ec jreturn
        (let/ec jbreak (JR.forEach (JR.get-field f_stringFilters this) (lambda (_filter)
                (let/ec jcontinue
            (set! _stored (if (JR.send (JR.get-field f_variables this) jm_has_2 _anyType (vector-ref _filter 0)) (JR.toString (JR.send (JR.get-field f_variables this) jm_get_2 _anyType (vector-ref _filter 0))) ""))
            (when (eq? (Boolean.jm_parseBoolean_1 (vector-ref _filter 3)) (GDInstructionOperands.jm_compare_3 (JR.compareTo _stored (JR.send this jm_text_1 (vector-ref _filter 2))) (vector-ref _filter 1) 0))
                (begin
                (jreturn #f)))))))
        (jreturn #t))))
    (define/public (jm_withAccumulatedForce_0)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_accumulatedForce this #t)
        (jreturn this))))
    (define/public (jm_withBehaviorAction_2 _node _defaults)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_behaviorAction this #t)
        (JR.send (JR.get-field f_behaviorExpressions this) jm_put_2 (JR.get-field f_type this) _node)
        (JR.set-field! f_behaviorDefaults this _defaults)
        (jreturn this))))
    (define/public (jm_withHealthDefaults_2 _initial _maximum)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_healthDefaults this (vector (vector "Health" "Number" _initial) (vector "CurrentHealth" "Number" _initial) (vector "MaxHealth" "Number" _maximum)))
        (jreturn this))))
    (define/public (jm_withSwipe_2 _seconds _distance)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_swipeSeconds this _seconds)
        (JR.set-field! f_swipeDistance this _distance)
        (jreturn this))))
    (define/public (jm_withBehaviorExpression_2 _function _node)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_behaviorExpressions this) jm_put_2 _function _node)
        (jreturn this))))
    (define/override (jm_behaviorValue_3 _layer _function _argument)
    (let ([_name JR.null][_elements JR.null][_stack JR.null][_expression JR.null][_behavior JR.null][_arguments JR.null])
      (let/ec jreturn
        (set! _name (JR.replace _function "::this.gdUtil." "::"))
        (when (JR.endsWith _name "::JoystickAngle")
            (begin
            (jreturn (JR.send (JR.get-field f_state this) jm_joystick_2 _layer #t))))
        (when (JR.endsWith _name "::JoystickForce")
            (begin
            (jreturn (JR.send (JR.get-field f_state this) jm_joystick_2 _layer #f))))
        (when (JR.endsWith _name ".ObjectStack::Height")
            (begin
            (jreturn (JR.toDouble (JR.send (JR.send (JR.get-field f_state this) jm_stack_1 _layer) jm_size_0)))))
        (when (JR.endsWith _name ".ObjectStack::HeightOf")
            (begin
            (set! _elements (ArrayList.jnew_0))
            (JR.send this jm_collect_2 (JR.trim _argument) _elements)
            (when (JR.send _elements jm_isEmpty_0)
                (begin
                (jreturn (JR.toDouble (JR.i32 (- 1))))))
            (set! _stack (JR.send (JR.get-field f_state this) jm_stack_1 _layer))
            (when (and (< (JR.get-field f_selected this) (JR.send (JR.get-field f_selection this) jm_size_0)) (JR.send _elements jm_contains_1 (JR.send (JR.get-field f_selection this) jm_get_1 (JR.get-field f_selected this))))
                (begin
                (jreturn (JR.toDouble (JR.send _stack jm_indexOf_1 (JR.send (JR.get-field f_selection this) jm_get_1 (JR.get-field f_selected this)))))))
            (jreturn (JR.toDouble (JR.send _stack jm_indexOf_1 (JR.send this jm_sourceLayer_1 _elements))))))
        (when (JR.endsWith _name ".ObjectSpawner::SpawnerCapacity")
            (begin
            (jreturn (JR.toDouble (JR.get-field f_capacity (JR.send (JR.get-field f_state this) jm_spawner_1 _layer))))))
        (when (JR.endsWith _name ".ObjectSpawner::SpawnPeriod")
            (begin
            (jreturn (JR.get-field f_period (JR.send (JR.get-field f_state this) jm_spawner_1 _layer)))))
        (when (or (JR.endsWith _name "::AimingAngle") (JR.contains _name ".PlayingCard::"))
            (begin
            (jreturn (super jm_behaviorValue_3 _layer _function _argument))))
        (set! _expression (JR.send (JR.get-field f_behaviorExpressions this) jm_get_1 _name))
        (when (JR.null? _expression)
            (begin
            (jreturn (super jm_behaviorValue_3 _layer _function _argument))))
        (set! _behavior (JR.substring _name (JR.i32 (+ (JR.indexOf _name (char->integer #\.)) 1)) (JR.indexOf _name "::")))
        (set! _arguments (if (= (string-length _argument) 0) (vector "" _layer _behavior) (vector "" _layer _behavior (JR.send this jm_number_1 _argument))))
        (JR.send _expression jm_processExtensionParams_4 _arguments (JR.newTypedArray #\I 0 (JR.length _arguments)) (JR.newTypedArray #\J 0 (JR.length _arguments)) (JR.newTypedArray #\F 0.0 (JR.length _arguments)))
        (jreturn (JR.toDouble (JR.send _expression jm_getReturnValue_0))))))
    (define/public (jm_withButtonFilter_2 _type _inverted)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_buttonFilter this _type)
        (JR.set-field! f_buttonInverted this _inverted)
        (jreturn this))))
    (define/public (jm_buttonMatches_2 _layer _type)
    (let ([_over JR.null])
      (let/ec jreturn
        (when (not (JR.send (JR.get-field f_state this) jm_layerVisible_1 (JR.get-field f_gdLayerName (JR.get-field f_gdObject _layer))))
            (begin
            (jreturn #f)))
        (when (JR.endsWith _type "::IsClicked")
            (begin
            (jreturn (JR.send (JR.get-field f_state this) jm_clicked_1 _layer))))
        (when (JR.endsWith _type "::IsPressed")
            (begin
            (jreturn (JR.send (JR.get-field f_state this) jm_pressing_1 _layer))))
        (when (JR.endsWith _type "::IsPressedOutside")
            (begin
            (jreturn (JR.send (JR.get-field f_state this) jm_pressedOutside_1 _layer))))
        (set! _over (JR.send (JR.get-field f_state this) jm_hovered_3 _layer (JR.send (JR.get-field f_util this) jm_MouseX_0) (JR.send (JR.get-field f_util this) jm_MouseY_0)))
        (when (JR.endsWith _type "::IsHovered")
            (begin
            (jreturn (and _over (not (JR.send (JR.get-field f_state this) jm_pressing_1 _layer))))))
        (jreturn (and (and (not _over) (not (JR.send (JR.get-field f_state this) jm_pressing_1 _layer))) (not (JR.send (JR.get-field f_state this) jm_pressedOutside_1 _layer)))))))
    (define/public (jm_withPointerSelection_1 _name)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_pointerSelection this _name)
        (jreturn this))))
    (define/public (jm_withCollisionOrigin_2 _x _y)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_originX this _x)
        (JR.set-field! f_originY this _y)
        (jreturn this))))
    (define/public (jm_withPointerSource_0)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_pointerSource this #t)
        (jreturn this))))
    (define/public (jm_withPointerFilter_0)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_pointerFilter this #t)
        (jreturn this))))
    (define/public (jm_withCreatedMarchingField_2 _width _height)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_fieldCellWidth this _width)
        (JR.set-field! f_fieldCellHeight this _height)
        (jreturn (JR.send this jm_withNewestInstance_0)))))
    (define/public (jm_withNewestStackMember_0)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_newestStackMember this #t)
        (jreturn this))))
    (define/public (jm_withCreatedOrbitTarget_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send this jm_withNewestInstance_0)))))
    (define/public (jm_withNewestInstance_0)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_createdOrbitTarget this #t)
        (jreturn this))))
    (define/public (jm_withPlatformCollisionSelection_0)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_platformCollisionSelection this #t)
        (jreturn this))))
    (define/public (jm_withIteratedCollisionTarget_0)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_iteratedCollisionTarget this #t)
        (jreturn this))))
    (define/public (jm_withCollisionSlot_1 _slot)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_collisionSlot this _slot)
        (jreturn this))))
    (define/public (jm_followRectangleBorder_1 _picked)
    (let ([_centers JR.null][_chooseCorner JR.null][_selectedCenter JR.null][_distance JR.null][_center JR.null][_nextDistance JR.null][_i JR.null][_path JR.null][_moving JR.null])
      (let/ec jreturn
        (JR.send this jm_collect_2 (JR.send this jm_p_1 1) (JR.get-field f_selection this))
        (when (= (JR.length _picked) 1)
            (begin
            (GDInstruction.jm_restrictLinkSource_2 (JR.get-field f_selection this) (vector-ref _picked 0))))
        (set! _centers (ArrayList.jnew_0))
        (JR.send this jm_collect_2 (JR.send this jm_p_1 3) _centers)
        (set! _chooseCorner (equal? (JR.get-field f_type this) "RectangleMovement::MoveToNearestCorner"))
        (let/ec jbreak (JR.forEach (JR.get-field f_selection this) (lambda (_moving)
                (let/ec jcontinue
            (when (or (JR.send _moving jm_isDestroyed_0) (eq? (JR.get-field f_rectanglePath _moving) (GDRectanglePath.jstatic_EMPTY)))
                (begin
                (jcontinue (void))))
            (set! _selectedCenter (JR.i32 (- 1)))
            (set! _distance (Double.jstatic_POSITIVE_INFINITY))
            (begin
                (set! _i 0)
                (let/ec jbreak (let jloop () (when (< _i (JR.send _centers jm_size_0))
                    (let/ec jcontinue
                (set! _center (JR.send _centers jm_get_1 _i))
                (when (or (eq? _moving _center) (JR.send _center jm_isDestroyed_0))
                    (begin
                    (jcontinue (void))))
                (when (JR.send (JR.get-field f_linkedGDGameLayerList _moving) jm_contains_1 _center)
                    (begin
                    (set! _selectedCenter _i)
                    (jbreak (void))))
                (set! _nextDistance (GDInstructionOperands.jm_distanceToClosestEdge_2 _center _moving))
                (when (< _nextDistance _distance)
                    (begin
                    (set! _distance _nextDistance)
                    (set! _selectedCenter _i))))
                    (set! _i (JR.i32 (+ _i 1))) (jloop)))))
            (when (< _selectedCenter 0)
                (begin
                (jcontinue (void))))
            (set! _center (JR.send _centers jm_get_1 _selectedCenter))
            (when (not (JR.send (JR.get-field f_linkedGDGameLayerList _moving) jm_contains_1 _center))
                (begin
                (GDInstruction.jm_link_2 _moving _center)
                (JR.send (JR.get-field f_variables this) jm_set_3 (JR.get-field f_gdObject _moving) "__RectangleMovement.Linked" #t)
                (JR.send (JR.get-field f_variables this) jm_set_3 (JR.get-field f_gdObject _moving) "__RectangleMovement.DistanceToClosestEdge" _distance)))
            (set! _path (JR.get-field f_rectanglePath _moving))
            (JR.send _path jm_set_2 "SetLeft" (GDInstructionOperands.jm_edgeCoordinate_2 _center "BoundingBoxLeft"))
            (JR.send _path jm_set_2 "SetRight" (GDInstructionOperands.jm_edgeCoordinate_2 _center "BoundingBoxRight"))
            (JR.send _path jm_set_2 "SetTop" (GDInstructionOperands.jm_edgeCoordinate_2 _center "BoundingBoxTop"))
            (JR.send _path jm_set_2 "SetBottom" (GDInstructionOperands.jm_edgeCoordinate_2 _center "BoundingBoxBottom"))
            (when _chooseCorner
                (begin
                (JR.send _path jm_nearestCorner_2 (GDInstructionOperands.jm_movingCenter_2 _moving #t) (GDInstructionOperands.jm_movingCenter_2 _moving #f))))))))
        (jreturn #t))))
    (define/public (jm_withUnlinkOnDelete_0)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_unlinkOnDelete this #t)
        (jreturn this))))
    (define/public (jm_canPutBomb_1 _player)
    (let ([_settings JR.null][_capacity JR.null][_id JR.null][_x JR.null][_y JR.null][_owned JR.null][_bomb JR.null])
      (let/ec jreturn
        (set! _settings (JR.concat (JR.concat "__behavior." (JR.str (JR.send this jm_p_1 1))) "."))
        (set! _capacity (JR.castIntegral 'INT (JR.send this jm_numericVariable_2 (JR.get-field f_gdObject _player) (JR.concat _settings "BombCapacity"))))
        (set! _id (JR.castIntegral 'INT (JR.send this jm_numericVariable_2 (JR.get-field f_gdObject _player) (JR.concat _settings "Id"))))
        (set! _x (GDInstruction.jm_bombCoordinate_1 (JR.send (JR.get-field f_gdObject _player) jm_X_0)))
        (set! _y (GDInstruction.jm_bombCoordinate_1 (JR.send (JR.get-field f_gdObject _player) jm_Y_0)))
        (JR.send this jm_collectScene_2 (JR.send this jm_p_1 2) (JR.get-field f_bombCandidates (JR.get-field f_state this)))
        (set! _owned 0)
        (let/ec jbreak (JR.forEach (JR.get-field f_bombCandidates (JR.get-field f_state this)) (lambda (_bomb)
                (let/ec jcontinue
            (when (JR.send _bomb jm_isDestroyed_0)
                (begin
                (jcontinue (void))))
            (when (and (= (JR.send (JR.get-field f_gdObject _bomb) jm_X_0) _x) (= (JR.send (JR.get-field f_gdObject _bomb) jm_Y_0) _y))
                (begin
                (jreturn #f)))
            (when (= (JR.send this jm_numericVariable_2 (JR.get-field f_gdObject _bomb) (JR.concat (JR.concat "__behavior." (JR.str (JR.send this jm_p_1 3))) ".PlayerId")) (JR.toDouble _id))
                (begin
                (set! _owned (JR.i32 (+ _owned 1)))))))))
        (jreturn (< _owned _capacity)))))
    (define/public (jm_putBomb_1 _player)
    (let ([_factory JR.null][_settings JR.null][_id JR.null][_range JR.null][_x JR.null][_y JR.null][_bomb JR.null][_behavior JR.null])
      (let/ec jreturn
        (set! _factory (JR.send (JR.get-field f_namedObjects this) jm_get_1 (JR.send this jm_p_1 2)))
        (when (or (JR.null? _factory) (not (JR.send this jm_canPutBomb_1 _player)))
            (begin
            (jreturn (void))))
        (set! _settings (JR.concat (JR.concat "__behavior." (JR.str (JR.send this jm_p_1 1))) "."))
        (set! _id (JR.castIntegral 'INT (JR.send this jm_numericVariable_2 (JR.get-field f_gdObject _player) (JR.concat _settings "Id"))))
        (set! _range (JR.castIntegral 'INT (JR.send this jm_numericVariable_2 (JR.get-field f_gdObject _player) (JR.concat _settings "BombRange"))))
        (set! _x (GDInstruction.jm_bombCoordinate_1 (JR.send (JR.get-field f_gdObject _player) jm_X_0)))
        (set! _y (GDInstruction.jm_bombCoordinate_1 (JR.send (JR.get-field f_gdObject _player) jm_Y_0)))
        (set! _bomb (JR.send _factory jm_create_4 (JR.get-field f_state this) _x _y ""))
        (set! _behavior (JR.concat (JR.concat "__behavior." (JR.str (JR.send this jm_p_1 3))) "."))
        (JR.send (JR.get-field f_variables this) jm_set_3 (JR.get-field f_gdObject _bomb) (JR.concat _behavior "PlayerId") _id)
        (JR.send (JR.get-field f_variables this) jm_set_3 (JR.get-field f_gdObject _bomb) (JR.concat (JR.str (JR.send this jm_p_1 3)) "::PlayerId") _id)
        (JR.send (JR.get-field f_variables this) jm_set_3 (JR.get-field f_gdObject _bomb) (JR.concat _behavior "ExplosionRange") _range)
        (JR.send (JR.get-field f_variables this) jm_set_3 (JR.get-field f_gdObject _bomb) (JR.concat "IsOverlaping." (JR.str _id)) #t)
        (JR.send (JR.get-field f_state this) jm_resetObjectTimer_2 _bomb "Detonator")
        (JR.set-field! f_zOrder (JR.get-field f_gdObject _bomb) (JR.i32 (+ (JR.i32 (+ (JR.get-field f_placementDepthBase (JR.get-field f_gdObject _bomb)) _y)) (GDInstruction.jstatic_BOMB_DEPTH))))
        (JR.send _bomb jm_moveDXYZ_3 0 0 (JR.i32 (- (JR.get-field f_zOrder (JR.get-field f_gdObject _bomb)) (JR.send _bomb jm_getZP_0))))
        (JR.send (JR.get-field f_state this) jm_updateDepth_1 _bomb))))
    (define/public (jm_bombContact_2 _player _allow)
    (let ([_key JR.null][_touching JR.null][_distance JR.null][_bomb JR.null])
      (let/ec jreturn
        (set! _key (JR.concat "IsOverlaping." (JR.str (JR.castIntegral 'INT (JR.send this jm_numericVariable_2 (JR.get-field f_gdObject _player) (JR.concat (JR.concat "__behavior." (JR.str (JR.send this jm_p_1 1))) ".Id"))))))
        (JR.send this jm_collectScene_2 (JR.send this jm_p_1 2) (JR.get-field f_bombCandidates (JR.get-field f_state this)))
        (let/ec jbreak (JR.forEach (JR.get-field f_bombCandidates (JR.get-field f_state this)) (lambda (_bomb)
                (let/ec jcontinue
            (when (JR.send _bomb jm_isDestroyed_0)
                (begin
                (jcontinue (void))))
            (set! _touching (GDInstruction.jm_intersects_2 _player _bomb))
            (when _allow
                (begin
                (when _touching
                    (begin
                    (JR.send (JR.get-field f_variables this) jm_set_3 (JR.get-field f_gdObject _bomb) _key #t)))
                (jcontinue (void))))
            (when (JR.equals #t (JR.send (JR.get-field f_variables this) jm_get_2 (JR.get-field f_gdObject _bomb) _key))
                (begin
                (set! _distance (hypot (JR.i32 (- (JR.send (JR.get-field f_gdObject _player) jm_CenterX_0) (JR.send (JR.get-field f_gdObject _bomb) jm_CenterX_0))) (JR.i32 (- (JR.send (JR.get-field f_gdObject _player) jm_CenterY_0) (JR.send (JR.get-field f_gdObject _bomb) jm_CenterY_0)))))
                (when (<= _distance (JR.toDouble (GDInstruction.jstatic_BOMB_CLEARANCE)))
                    (begin
                    (jcontinue (void))))
                (JR.send (JR.get-field f_variables this) jm_set_3 (JR.get-field f_gdObject _bomb) _key #f)))
            (when _touching
                (begin
                (JR.send (JR.get-field f_topDown (JR.get-field f_state this)) jm_separate_2 _player _bomb))))))))))
    (define/public (jm_calculateGridNeighbors_0)
    (let ([_neighbors JR.null][_tile JR.null][_centerX JR.null][_centerY JR.null][_count JR.null][_x JR.null][_y JR.null][_neighbor JR.null][_column JR.null][_row JR.null][_cell JR.null])
      (let/ec jreturn
        (JR.send this jm_collect_2 (JR.send this jm_p_1 1) (JR.get-field f_selection this))
        (set! _neighbors (ArrayList.jnew_0))
        (JR.send this jm_collect_2 (JR.send this jm_p_1 2) _neighbors)
        (let/ec jbreak (JR.forEach (JR.get-field f_selection this) (lambda (_cell)
                (let/ec jcontinue
            (when (JR.send _cell jm_isDestroyed_0)
                (begin
                (jcontinue (void))))
            (set! _tile (JR.get-field f_gdObject _cell))
            (set! _centerX (JR.send _tile jm_CenterX_0))
            (set! _centerY (JR.send _tile jm_CenterY_0))
            (set! _count 0)
            (begin
                (set! _row (JR.i32 (- 1)))
                (let/ec jbreak (let jloop () (when (<= _row 1)
                    (let/ec jcontinue
                (begin
                    (set! _column (JR.i32 (- 1)))
                    (let/ec jbreak (let jloop () (when (<= _column 1)
                        (let/ec jcontinue
                    (set! _x (JR.i32 (+ _centerX (JR.i32 (* _column (JR.get-field f_width _tile))))))
                    (set! _y (JR.i32 (+ _centerY (JR.i32 (* _row (JR.get-field f_width _tile))))))
                    (let/ec jbreak (JR.forEach _neighbors (lambda (_neighbor)
                            (let/ec jcontinue
                        (when (or (eq? _neighbor _cell) (JR.send _neighbor jm_isDestroyed_0))
                            (begin
                            (jcontinue (void))))
                        (when (JR.send this jm_linkPoint_3 _neighbor (JR.i32 (+ _x (* (JR.get-field f_originX this) (abs (JR.get-field f_scaleX (JR.get-field f_gdObject _neighbor)))))) (JR.i32 (+ _y (* (JR.get-field f_originY this) (abs (JR.get-field f_scaleY (JR.get-field f_gdObject _neighbor)))))))
                            (begin
                            (set! _count (JR.i32 (+ _count 1)))
                            (jbreak (void)))))))))
                        (set! _column (JR.i32 (+ _column 1))) (jloop))))))
                    (set! _row (JR.i32 (+ _row 1))) (jloop)))))
            (JR.send (JR.get-field f_variables this) jm_set_3 _tile (GDInstructionOperands.jstatic_GRID_NEIGHBORS) _count)))))
        (jreturn #t))))
    (define/public (jm_linkHexagonalNeighbors_1 _picked)
    (let ([_neighbors JR.null][_width JR.null][_row JR.null][_x JR.null][_y JR.null][_neighbor JR.null][_source JR.null])
      (let/ec jreturn
        (JR.send this jm_collect_2 (JR.send this jm_p_1 1) (JR.get-field f_selection this))
        (when (= (JR.length _picked) 1)
            (begin
            (GDInstruction.jm_restrictLinkSource_2 (JR.get-field f_selection this) (vector-ref _picked 0))))
        (set! _neighbors (ArrayList.jnew_0))
        (JR.send this jm_collect_2 (JR.send this jm_p_1 2) _neighbors)
        (set! _width (JR.send this jm_n_1 3))
        (set! _row (* (JR.send this jm_n_1 4) 0.75))
        (let/ec jbreak (JR.forEach (JR.get-field f_selection this) (lambda (_source)
                (let/ec jcontinue
            (when (JR.send _source jm_isDestroyed_0)
                (begin
                (jcontinue (void))))
            (let/ec jbreak (JR.forEach _neighbors (lambda (_neighbor)
                    (let/ec jcontinue
                (when (or (eq? _neighbor _source) (JR.send _neighbor jm_isDestroyed_0))
                    (begin
                    (jcontinue (void))))
                (set! _x (JR.i32 (+ (JR.send (JR.get-field f_gdObject _source) jm_X_0) (* (JR.get-field f_originX this) (abs (JR.get-field f_scaleX (JR.get-field f_gdObject _neighbor)))))))
                (set! _y (JR.i32 (+ (JR.send (JR.get-field f_gdObject _source) jm_Y_0) (* (JR.get-field f_originY this) (abs (JR.get-field f_scaleY (JR.get-field f_gdObject _neighbor)))))))
                (when (or (or (or (or (or (JR.send this jm_linkPoint_3 _neighbor (+ _x _width) _y) (JR.send this jm_linkPoint_3 _neighbor (- _x _width) _y)) (JR.send this jm_linkPoint_3 _neighbor (+ _x (/ _width 2.0)) (+ _y _row))) (JR.send this jm_linkPoint_3 _neighbor (- _x (/ _width 2.0)) (+ _y _row))) (JR.send this jm_linkPoint_3 _neighbor (+ _x (/ _width 2.0)) (- _y _row))) (JR.send this jm_linkPoint_3 _neighbor (- _x (/ _width 2.0)) (- _y _row)))
                    (begin
                    (GDInstruction.jm_link_2 _source _neighbor)))))))))))
        (jreturn #t))))
    (define/public (jm_linkPoint_3 _neighbor _x _y)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (JR.get-field f_platforms (JR.get-field f_state this)) jm_contains_3 _neighbor (JR.castIntegral 'INT (JR.round JR.d2l _x)) (JR.castIntegral 'INT (JR.round JR.d2l _y)))))))
    (define/public (jm_canReach_1 _picked)
    (let ([_result JR.null][_candidate JR.null][_remaining JR.null][_queue JR.null][_head JR.null][_distance JR.null][_found JR.null][_end JR.null][_source JR.null][_links JR.null][_adjacent JR.null][_i JR.null])
      (let/ec jreturn
        (set! _result (JR.send (JR.get-field f_state this) jm_picks_1 (JR.get-field f_resultNode this)))
        (JR.send _result jm_reset_0)
        (JR.send this jm_collectScene_2 (JR.send this jm_p_1 1) (JR.get-field f_selection this))
        (let/ec jbreak (JR.forEach (JR.get-field f_selection this) (lambda (_candidate)
                (let/ec jcontinue
            (JR.send _result jm_consider_1 _candidate)))))
        (JR.send this jm_collect_2 (JR.send this jm_p_1 1) (JR.get-field f_selection this))
        (set! _remaining (IdentityHashMap.jnew_0))
        (let/ec jbreak (JR.forEach (JR.get-field f_selection this) (lambda (_candidate)
                (let/ec jcontinue
            (when (not (JR.send _candidate jm_isDestroyed_0))
                (begin
                (JR.send _remaining jm_put_2 _candidate #t)))))))
        (set! _queue (ArrayList.jnew_0))
        (JR.send this jm_collect_2 (JR.send this jm_p_1 2) _queue)
        (set! _head 0)
        (set! _distance 0)
        (set! _found #f)
        (let/ec jbreak (let jloop () (when (< _head (JR.send _queue jm_size_0))
                (let/ec jcontinue
            (set! _end (JR.send _queue jm_size_0))
            (let/ec jbreak (let jloop () (when (< _head _end)
                    (let/ec jcontinue
                (set! _source (JR.send _queue jm_get_1 (let ([jvalue _head]) (set! _head (JR.i32 (+ _head 1))) jvalue)))
                (when (JR.send _source jm_isDestroyed_0)
                    (begin
                    (jcontinue (void))))
                (when (= _distance 0)
                    (begin
                    (JR.send (JR.get-field f_variables this) jm_set_3 (JR.get-field f_gdObject _source) "__linkTools.weightSum" 0)))
                (set! _links (JR.get-field f_linkedGDGameLayerList _source))
                (begin
                    (set! _i 0)
                    (let/ec jbreak (let jloop () (when (< _i (JR.send _links jm_size_0))
                        (let/ec jcontinue
                    (set! _adjacent (JR.send _links jm_get_1 _i))
                    (when (JR.null? (JR.send _remaining jm_remove_1 _adjacent))
                        (begin
                        (jcontinue (void))))
                    (JR.send _result jm_include_1 _adjacent)
                    (JR.send (JR.get-field f_variables this) jm_set_3 (JR.get-field f_gdObject _adjacent) "__linkTools.weightSum" (JR.i32 (+ _distance 1)))
                    (JR.send _queue jm_add_1 _adjacent)
                    (when (not _found)
                        (begin
                        (JR.send this jm_pick_2 _picked _adjacent)))
                    (set! _found #t))
                        (set! _i (JR.i32 (+ _i 1))) (jloop)))))) (jloop))))
            (set! _distance (JR.i32 (+ _distance 1)))) (jloop))))
        (jreturn (not (eq? (JR.get-field f_inverted this) _found))))))
    (define/public (jm_withCollisionPair_2 _output _moving)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_resultNode this _output)
        (JR.set-field! f_pairSelection this #t)
        (JR.set-field! f_movingPair this _moving)
        (jreturn this))))
    (define/public (jm_selectPhysicsPairs_0)
    (let ([_matches JR.null][_targets JR.null][_started JR.null][_layer JR.null][_target JR.null][_found JR.null][_hit JR.null])
      (let/ec jreturn
        (set! _matches (JR.send (JR.get-field f_state this) jm_picks_1 (JR.get-field f_resultNode this)))
        (JR.send _matches jm_reset_0)
        (set! _targets (ArrayList.jnew_0))
        (JR.send this jm_collect_2 (JR.send this jm_p_1 2) _targets)
        (set! _started (equal? (JR.get-field f_type this) "Physics2::CollisionStarted"))
        (let/ec jbreak (JR.forEach (JR.get-field f_selection this) (lambda (_layer)
                (let/ec jcontinue
            (JR.send _matches jm_consider_1 _layer)))))
        (when (not (JR.get-field f_inverted this))
            (begin
            (let/ec jbreak (JR.forEach _targets (lambda (_target)
                    (let/ec jcontinue
                (JR.send _matches jm_consider_1 _target)))))))
        (set! _found #f)
        (let/ec jbreak (JR.forEach (JR.get-field f_selection this) (lambda (_layer)
                (let/ec jcontinue
            (when (JR.send _layer jm_isDestroyed_0)
                (begin
                (jcontinue (void))))
            (set! _hit #f)
            (let/ec jbreak (JR.forEach _targets (lambda (_target)
                    (let/ec jcontinue
                (when (and (and (not (eq? _layer _target)) (not (JR.send _target jm_isDestroyed_0))) (JR.send (JR.send (JR.get-field f_state this) jm_physics_0) jm_touching_3 _layer _target _started))
                    (begin
                    (set! _hit #t)
                    (when (not (JR.get-field f_inverted this))
                        (begin
                        (JR.send _matches jm_include_1 _target)))))))))
            (when (not (eq? _hit (JR.get-field f_inverted this)))
                (begin
                (JR.send _matches jm_include_1 _layer)
                (set! _found #t)))))))
        (jreturn _found))))
    (define/public (jm_selectPair_0)
    (let ([_matches JR.null][_targets JR.null][_layer JR.null][_found JR.null][_blocked JR.null][_a JR.null][_b JR.null][_x JR.null][_y JR.null][_u JR.null][_v JR.null][_target JR.null][_source JR.null])
      (let/ec jreturn
        (set! _matches (JR.send (JR.get-field f_state this) jm_picks_1 (JR.get-field f_resultNode this)))
        (JR.send _matches jm_reset_0)
        (set! _targets (ArrayList.jnew_0))
        (JR.send this jm_collect_2 (JR.send this jm_p_1 1) _targets)
        (let/ec jbreak (JR.forEach (JR.get-field f_selection this) (lambda (_layer)
                (let/ec jcontinue
            (JR.send _matches jm_consider_1 _layer)))))
        (let/ec jbreak (JR.forEach _targets (lambda (_layer)
                (let/ec jcontinue
            (JR.send _matches jm_consider_1 _layer)))))
        (set! _found #f)
        (let/ec jbreak (JR.forEach (JR.get-field f_selection this) (lambda (_source)
                (let/ec jcontinue
            (when (JR.send _source jm_isDestroyed_0)
                (begin
                (jcontinue (void))))
            (set! _blocked #f)
            (let/ec jbreak (JR.forEach _targets (lambda (_target)
                    (let/ec jcontinue
                (when (or (eq? _source _target) (JR.send _target jm_isDestroyed_0))
                    (begin
                    (jcontinue (void))))
                (set! _a (JR.get-field f_gdObject _source))
                (set! _b (JR.get-field f_gdObject _target))
                (set! _x (JR.i32 (- (JR.send _a jm_X_0) (* (JR.get-field f_boxOriginX _a) (abs (JR.get-field f_scaleX _a))))))
                (set! _y (JR.i32 (- (JR.send _a jm_Y_0) (* (JR.get-field f_boxOriginY _a) (abs (JR.get-field f_scaleY _a))))))
                (set! _u (JR.i32 (- (JR.send _b jm_X_0) (* (JR.get-field f_boxOriginX _b) (abs (JR.get-field f_scaleX _b))))))
                (set! _v (JR.i32 (- (JR.send _b jm_Y_0) (* (JR.get-field f_boxOriginY _b) (abs (JR.get-field f_scaleY _b))))))
                (when (or (or (or (<= (+ _x (JR.toDouble (JR.get-field f_width _a))) _u) (>= _x (+ _u (JR.toDouble (JR.get-field f_width _b))))) (<= (+ _y (JR.toDouble (JR.get-field f_height _a))) _v)) (>= _y (+ _v (JR.toDouble (JR.get-field f_height _b)))))
                    (begin
                    (jcontinue (void))))
                (when (JR.get-field f_inverted this)
                    (begin
                    (set! _blocked #t)
                    (jbreak (void))))
                (when (JR.get-field f_movingPair this)
                    (begin
                    (when (and (and (= (JR.get-field f_pairFrame this) (JR.send (JR.get-field f_state this) jm_frameIndex_0)) (= (JR.get-field f_previousPairX this) (JR.send _a jm_X_0))) (= (JR.get-field f_previousPairY this) (JR.send _a jm_Y_0)))
                        (begin
                        (raise (JR.newException "IllegalStateException" (JR.concat "Collision loop did not move " (JR.str (JR.get-field f_name _a)))))))
                    (JR.set-field! f_pairFrame this (JR.send (JR.get-field f_state this) jm_frameIndex_0))
                    (JR.set-field! f_previousPairX this (JR.send _a jm_X_0))
                    (JR.set-field! f_previousPairY this (JR.send _a jm_Y_0))))
                (JR.send _matches jm_include_1 _source)
                (JR.send _matches jm_include_1 _target)
                (jreturn #t)))))
            (when (and (JR.get-field f_inverted this) (not _blocked))
                (begin
                (JR.send _matches jm_include_1 _source)
                (set! _found #t)))))))
        (jreturn _found))))
    (define/public (jm_saveActionPair_2 _source _target)
    (let ([_targetIndex JR.null])
      (let/ec jreturn
        (vector-set! (JR.get-field f_collisionContext this) 0 _source)
        (vector-set! (JR.get-field f_collisionContext this) 1 _target)
        (JR.send this jm_pick_2 (JR.get-field f_collisionContext this) _source)
        (set! _targetIndex (JR.i32 (+ (JR.get-field f_collisionActionOffset this) (JR.get-field f_collisionSlot this))))
        (when (and (>= (JR.get-field f_collisionSlot this) 0) (< _targetIndex (JR.length (JR.get-field f_collisionContext this))))
            (begin
            (vector-set! (JR.get-field f_collisionContext this) _targetIndex _target))))))
    (define/public (jm_filteredContact_2 _source _target)
    (let ([_a JR.null][_b JR.null][_tolerance JR.null])
      (let/ec jreturn
        (set! _a (JR.get-field f_gdObject _source))
        (set! _b (JR.get-field f_gdObject _target))
        (when (and (and (> (JR.length (JR.get-field f_parameters this)) 4) (= (JR.send _a jm_Angle_0) 0)) (= (JR.send _b jm_Angle_0) 0))
            (begin
            (set! _tolerance (if (equal? "yes" (JR.send this jm_p_1 4)) 1 0))
            (jreturn (and (and (and (>= (JR.i32 (+ (JR.send _a jm_X_0) (JR.get-field f_width _a))) (JR.i32 (+ (JR.send _b jm_X_0) _tolerance))) (>= (JR.i32 (+ (JR.send _b jm_X_0) (JR.get-field f_width _b))) (JR.i32 (+ (JR.send _a jm_X_0) _tolerance)))) (>= (JR.i32 (+ (JR.send _a jm_Y_0) (JR.get-field f_height _a))) (JR.i32 (+ (JR.send _b jm_Y_0) _tolerance)))) (>= (JR.i32 (+ (JR.send _b jm_Y_0) (JR.get-field f_height _b))) (JR.i32 (+ (JR.send _a jm_Y_0) _tolerance)))))))
        (jreturn (GDInstruction.jm_intersects_2 _source _target)))))
    (define/public (jm_collisionSelection_1 _picked)
    (let ([_targets JR.null][_filter JR.null][_selection JR.null][_matched JR.null][_overlap JR.null][_target JR.null][_source JR.null])
      (let/ec jreturn
        (set! _targets (ArrayList.jnew_0))
        (JR.send this jm_collect_2 (JR.send this jm_p_1 1) _targets)
        (set! _filter (equal? (JR.get-field f_type this) "CollisionNP"))
        (set! _selection (JR.send (JR.get-field f_state this) jm_picks_1 (JR.get-field f_resultNode this)))
        (when _filter
            (begin
            (JR.send _selection jm_reset_0)))
        (set! _matched #f)
        (let/ec jbreak (JR.forEach (JR.get-field f_selection this) (lambda (_source)
                (let/ec jcontinue
            (when (JR.send _source jm_isDestroyed_0)
                (begin
                (jcontinue (void))))
            (set! _overlap #f)
            (let/ec jbreak (JR.forEach _targets (lambda (_target)
                    (let/ec jcontinue
                (when (or (eq? _source _target) (JR.send _target jm_isDestroyed_0))
                    (begin
                    (jcontinue (void))))
                (set! _overlap (if _filter (JR.send this jm_filteredContact_2 _source _target) (GDInstruction.jm_intersects_2 _source _target)))
                (when _overlap
                    (begin
                    (when (and (and (and _filter (not _matched)) (not (JR.get-field f_inverted this))) (>= (JR.get-field f_collisionActionOffset this) 0))
                        (begin
                        (JR.send this jm_saveActionPair_2 _source _target)))
                    (jbreak (void))))))))
            (if _filter
                (begin
                (JR.send _selection jm_consider_1 _source)
                (when (not (eq? (JR.get-field f_inverted this) _overlap))
                    (begin
                    (when (not _matched)
                        (begin
                        (JR.send this jm_pick_2 _picked _source)
                        (JR.send this jm_pick_2 (JR.get-field f_createSource this) _source)))
                    (JR.send _selection jm_include_1 _source)
                    (set! _matched #t))))
                (when (not (eq? _overlap (equal? (JR.get-field f_type this) "AllCollide")))
                (begin
                (jreturn (JR.get-field f_inverted this)))))))))
        (jreturn (if _filter _matched (not (JR.get-field f_inverted this)))))))
    (define/public (jm_colliding_1 _picked)
    (let ([_candidates JR.null][_iteration JR.null][_hits JR.null][_found JR.null][_contact JR.null][_first JR.null][_second JR.null])
      (let/ec jreturn
        (set! _candidates (ArrayList.jnew_0))
        (JR.send this jm_collect_2 (JR.send this jm_p_1 1) _candidates)
        (when (and (and (JR.get-field f_iteratedCollisionTarget this) (>= (JR.get-field f_collisionSlot this) 0)) (< (JR.get-field f_collisionSlot this) (JR.length _picked)))
            (begin
            (set! _iteration (vector-ref _picked (JR.get-field f_collisionSlot this)))
            (when (not (JR.send _candidates jm_contains_1 _iteration))
                (begin
                (jreturn (JR.get-field f_inverted this))))
            (JR.send _candidates jm_clear_0)
            (JR.send _candidates jm_add_1 _iteration)))
        (when (>= (JR.get-field f_targetCollision this) 0)
            (begin
            (set! _hits (JR.send (JR.get-field f_state this) jm_picks_1 (JR.get-field f_targetCollision this)))
            (JR.send _hits jm_reset_0)
            (set! _found #f)
            (let/ec jbreak (JR.forEach _candidates (lambda (_second)
                    (let/ec jcontinue
                (JR.send _hits jm_consider_1 _second)
                (when (JR.send _second jm_isDestroyed_0)
                    (begin
                    (jcontinue (void))))
                (set! _contact #f)
                (let/ec jbreak (JR.forEach (JR.get-field f_selection this) (lambda (_first)
                        (let/ec jcontinue
                    (when (and (and (not (eq? _first _second)) (not (JR.send _first jm_isDestroyed_0))) (JR.send this jm_filteredContact_2 _first _second))
                        (begin
                        (set! _contact #t)
                        (if (>= (JR.get-field f_collisionActionOffset this) 0)
                            (begin
                            (JR.send this jm_saveActionPair_2 _first _second))
                            (begin
                            (JR.send this jm_pick_2 (JR.get-field f_collisionContext this) _first)))
                        (when (and (>= (JR.get-field f_collisionSlot this) 0) (< (JR.get-field f_collisionSlot this) (JR.length (JR.get-field f_collisionContext this))))
                            (begin
                            (vector-set! (JR.get-field f_collisionContext this) (JR.get-field f_collisionSlot this) _second)))
                        (jbreak (void))))))))
                (when (not (eq? _contact (JR.get-field f_inverted this)))
                    (begin
                    (JR.send _hits jm_include_1 _second)
                    (set! _found #t)))))))
            (jreturn _found)))
        (let/ec jbreak (JR.forEach (JR.get-field f_selection this) (lambda (_first)
                (let/ec jcontinue
            (when (JR.send _first jm_isDestroyed_0)
                (begin
                (jcontinue (void))))
            (let/ec jbreak (JR.forEach _candidates (lambda (_second)
                    (let/ec jcontinue
                (when (or (eq? _first _second) (JR.send _second jm_isDestroyed_0))
                    (begin
                    (jcontinue (void))))
                (when (GDInstruction.jm_intersects_2 _first _second)
                    (begin
                    (when (JR.get-field f_inverted this)
                        (begin
                        (jreturn #f)))
                    (when (>= (JR.get-field f_collisionActionOffset this) 0)
                        (begin
                        (JR.send this jm_saveActionPair_2 _first _second)))
                    (JR.send this jm_pick_2 _picked _first)
                    (when (and (>= (JR.get-field f_collisionSlot this) 0) (< (JR.get-field f_collisionSlot this) (JR.length _picked)))
                        (begin
                        (vector-set! _picked (JR.get-field f_collisionSlot this) _second)))
                    (jreturn #t)))))))))))
        (jreturn (JR.get-field f_inverted this)))))
    (define/public (jm_dragCamera_0)
    (let ([_name JR.null][_direction JR.null][_x JR.null][_y JR.null][_dx JR.null][_dy JR.null][_zoom JR.null])
      (let/ec jreturn
        (when (and (> (JR.send (JR.get-field f_state this) jm_startedTouches_0) 0) (not (JR.send (JR.get-field f_state this) jm_hasPointer_1 (JR.get-field f_cameraPointer this))))
            (begin
            (JR.set-field! f_cameraPointer this (JR.send (JR.get-field f_state this) jm_startedId_1 0))
            (JR.set-field! f_previousPointerX this (JR.send (JR.get-field f_state this) jm_touchCoordinate_2 (JR.get-field f_cameraPointer this) #t))
            (JR.set-field! f_previousPointerY this (JR.send (JR.get-field f_state this) jm_touchCoordinate_2 (JR.get-field f_cameraPointer this) #f))))
        (when (not (JR.send (JR.get-field f_state this) jm_hasPointer_1 (JR.get-field f_cameraPointer this)))
            (begin
            (JR.set-field! f_cameraPointer this (JR.i32 (- 1)))
            (jreturn (void))))
        (set! _name (JR.send this jm_s_1 2))
        (set! _direction (JR.send this jm_s_1 3))
        (set! _x (JR.send (JR.get-field f_state this) jm_touchCoordinate_2 (JR.get-field f_cameraPointer this) #t))
        (set! _y (JR.send (JR.get-field f_state this) jm_touchCoordinate_2 (JR.get-field f_cameraPointer this) #f))
        (set! _dx (if (equal? _direction "vertical") 0 (JR.i32 (- (JR.get-field f_previousPointerX this) _x))))
        (set! _dy (if (equal? _direction "horizontal") 0 (JR.i32 (- (JR.get-field f_previousPointerY this) _y))))
        (JR.set-field! f_previousPointerX this _x)
        (JR.set-field! f_previousPointerY this _y)
        (when (JR.get-field f_roomView this)
            (begin
            (set! _zoom (JR.send (JR.get-field f_state this) jm_cameraZoom_1 _name))
            (JR.send (JR.get-field f_state this) jm_centerWorldView_3 _name (JR.i32 (+ (JR.send (JR.get-field f_state this) jm_cameraLeft_1 _name) (JR.castIntegral 'INT (JR.round JR.d2l (JR.fdiv (JR.toDouble _dx) _zoom))))) (JR.i32 (+ (JR.send (JR.get-field f_state this) jm_cameraTop_1 _name) (JR.castIntegral 'INT (JR.round JR.d2l (JR.fdiv (JR.toDouble _dy) _zoom))))))
            (jreturn (void))))
        (JR.send this jm_setCameraOrigin_3 _name (JR.i32 (+ (JR.send (JR.get-field f_state this) jm_cameraLeft_1 _name) _dx)) (JR.i32 (+ (JR.send (JR.get-field f_state this) jm_cameraTop_1 _name) _dy))))))
    (define/public (jm_withDistanceTargets_1 _output)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_distanceTargets this #t)
        (JR.set-field! f_resultNode this _output)
        (jreturn this))))
    (define/public (jm_selectDistanceTargets_0)
    (let ([_result JR.null][_nearest JR.null][_matched JR.null][_target JR.null][_dx JR.null][_dy JR.null])
      (let/ec jreturn
        (set! _result (JR.send (JR.get-field f_state this) jm_picks_1 (JR.get-field f_resultNode this)))
        (JR.send _result jm_reset_0)
        (JR.send this jm_collect_2 (JR.send this jm_p_1 1) (JR.get-field f_selection this))
        (set! _nearest (JR.send (JR.get-field f_nearestByNode (JR.get-field f_state this)) jm_get_1 (JR.get-field f_nearestNode this)))
        (set! _matched #f)
        (begin
            (JR.set-field! f_selected this 0)
            (let/ec jbreak (let jloop () (when (< (JR.get-field f_selected this) (JR.send (JR.get-field f_selection this) jm_size_0))
                (let/ec jcontinue
            (set! _target (JR.send (JR.get-field f_selection this) jm_get_1 (JR.get-field f_selected this)))
            (JR.send _result jm_consider_1 _target)
            (when (or (or (or (JR.null? _nearest) (eq? _nearest _target)) (JR.send _nearest jm_isDestroyed_0)) (JR.send _target jm_isDestroyed_0))
                (begin
                (jcontinue (void))))
            (set! _dx (JR.toDouble (JR.i32 (- (JR.send (JR.get-field f_gdObject _target) jm_CenterX_0) (JR.send (JR.get-field f_gdObject _nearest) jm_CenterX_0)))))
            (set! _dy (JR.toDouble (JR.i32 (- (JR.send (JR.get-field f_gdObject _target) jm_CenterY_0) (JR.send (JR.get-field f_gdObject _nearest) jm_CenterY_0)))))
            (when (not (eq? (JR.get-field f_inverted this) (< (hypot _dx _dy) (JR.send this jm_n_1 2))))
                (begin
                (JR.send _result jm_include_1 _target)
                (set! _matched #t))))
                (JR.update! (JR.get-field f_selected this) jold (JR.i32 (+ jold 1))) (jloop)))))
        (jreturn _matched))))
    (define/public (jm_withNearestNode_1 _node)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_nearestNode this _node)
        (jreturn this))))
    (define/public (jm_withObjectSlot_1 _slot)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_objectSlot this _slot)
        (jreturn this))))
    (define/public (jm_pick_2 _picked _layer)
    (let ()
      (let/ec jreturn
        (when (and (>= (JR.get-field f_objectSlot this) 0) (< (JR.get-field f_objectSlot this) (JR.length _picked)))
            (begin
            (vector-set! _picked (JR.get-field f_objectSlot this) _layer))))))
    (define/public (jm_objects_3 _name _index _picked)
    (let ([_sceneIndex JR.null][_layer JR.null][_node JR.null][_action JR.null][_i JR.null][_matches JR.null][_chosen JR.null][_targets JR.null][_found JR.null][_x JR.null][_y JR.null][_nearest JR.null][_best JR.null][_distance JR.null][_candidate JR.null][_end JR.null])
      (let/ec jreturn
        (set! _sceneIndex (and (and (>= _index 0) (equal? _name (JR.get-field f_pointerSelection this))) (not (= (string-length _name) 0))))
        (if (is-a? (JR.send (JR.get-field f_arguments this) jm_get_1 _name) (GDGameLayer.jclassValue))
            (begin
            (JR.send (JR.get-field f_selection this) jm_add_1 (JR.send (JR.get-field f_arguments this) jm_get_1 _name)))
            (if _sceneIndex
            (begin
            (JR.send this jm_collectScene_2 _name (JR.get-field f_selection this)))
            (begin
            (JR.send this jm_collect_2 _name (JR.get-field f_selection this)))))
        (if (or (or (or (or (or (or (or (or (and (and (equal? (JR.get-field f_type this) "VarObjet") (JR.contains (JR.send this jm_p_1 3) ".Variable(")) (not (JR.startsWith (JR.send this jm_p_1 3) (JR.concat _name ".")))) (JR.get-field f_platformCollisionSelection this)) (equal? (JR.get-field f_type this) "Raycast")) (equal? (JR.get-field f_type this) "RaycastToPosition")) (equal? (JR.get-field f_type this) "CollisionPoint")) (equal? (JR.get-field f_type this) "PickRandomInstance")) (equal? (JR.get-field f_type this) "AjoutHasard")) (JR.startsWith (JR.get-field f_type this) "ObjectStack::Contains")) (equal? (JR.get-field f_type this) "ObjectStack::HasOnTop"))
            (begin
            (void))
            (if (and (>= (JR.get-field f_objectSlot this) 0) (< (JR.get-field f_objectSlot this) (JR.length _picked)))
            (begin
            (set! _layer (vector-ref _picked (JR.get-field f_objectSlot this)))
            (when (and (and (and (not (JR.null? _layer)) (> (JR.length (JR.get-field f_instanceFilters this)) 0)) (equal? _name (JR.get-field f_name (JR.get-field f_gdObject _layer)))) (not (JR.send (JR.get-field f_selection this) jm_contains_1 _layer)))
                (begin
                (jreturn #f)))
            (when (and (not (JR.null? _layer)) (or (equal? _name (JR.get-field f_name (JR.get-field f_gdObject _layer))) (JR.send (JR.get-field f_selection this) jm_contains_1 _layer)))
                (begin
                (JR.send (JR.get-field f_selection this) jm_clear_0)
                (JR.send (JR.get-field f_selection this) jm_add_1 _layer))))
            (begin
            (let/ec jbreak (JR.forEach _picked (lambda (_layer)
                    (let/ec jcontinue
                (when (and (and (and (not (JR.null? _layer)) (> (JR.length (JR.get-field f_instanceFilters this)) 0)) (equal? _name (JR.get-field f_name (JR.get-field f_gdObject _layer)))) (not (JR.send (JR.get-field f_selection this) jm_contains_1 _layer)))
                    (begin
                    (jreturn #f)))
                (when (and (not (JR.null? _layer)) (or (equal? _name (JR.get-field f_name (JR.get-field f_gdObject _layer))) (JR.send (JR.get-field f_selection this) jm_contains_1 _layer)))
                    (begin
                    (JR.send (JR.get-field f_selection this) jm_clear_0)
                    (JR.send (JR.get-field f_selection this) jm_add_1 _layer)
                    (jbreak (void)))))))))))
        (when (and (and (JR.get-field f_createdOrbitTarget this) (< _index 0)) (> (JR.send (JR.get-field f_selection this) jm_size_0) 1))
            (begin
            (JR.send (JR.send (JR.get-field f_selection this) jm_subList_2 0 (JR.i32 (- (JR.send (JR.get-field f_selection this) jm_size_0) 1))) jm_clear_0)))
        (when (>= _index 0)
            (begin
            (if (>= _index (JR.send (JR.get-field f_selection this) jm_size_0))
                (begin
                (JR.send (JR.get-field f_selection this) jm_clear_0))
                (begin
                (set! _layer (JR.send (JR.get-field f_selection this) jm_get_1 _index))
                (JR.send (JR.get-field f_selection this) jm_clear_0)
                (when (or (not _sceneIndex) (JR.send (JR.get-field f_state this) jm_overPointer_3 _layer (JR.send (JR.get-field f_util this) jm_MouseX_0) (JR.send (JR.get-field f_util this) jm_MouseY_0)))
                    (begin
                    (JR.send (JR.get-field f_selection this) jm_add_1 _layer)
                    (when _sceneIndex
                        (begin
                        (let/ec jbreak (JR.forEach (JR.get-field f_instanceFilters this) (lambda (_node)
                                (let/ec jcontinue
                            (JR.send (JR.send (JR.get-field f_state this) jm_picks_1 _node) jm_restrict_1 (JR.get-field f_selection this))))))))))))))
        (when (JR.get-field f_behaviorAction this)
            (begin
            (set! _action (JR.send (JR.get-field f_behaviorExpressions this) jm_get_1 (JR.get-field f_type this)))
            (begin
                (set! _i 0)
                (let/ec jbreak (let jloop () (when (< _i (JR.send (JR.get-field f_selection this) jm_size_0))
                    (let/ec jcontinue
                (JR.set-field! f_selected this _i)
                (JR.send _action jm_applyTo_3 this (JR.send (JR.get-field f_selection this) jm_get_1 _i) (JR.get-field f_healthDefaults this)))
                    (set! _i (JR.i32 (+ _i 1))) (jloop)))))
            (jreturn #t)))
        (when (JR.get-field f_pairSelection this)
            (begin
            (jreturn (JR.send this jm_selectPair_0))))
        (when (and (>= (JR.get-field f_resultNode this) 0) (or (equal? (JR.get-field f_type this) "Physics2::Collision") (equal? (JR.get-field f_type this) "Physics2::CollisionStarted")))
            (begin
            (jreturn (JR.send this jm_selectPhysicsPairs_0))))
        (when (or (or (equal? (JR.get-field f_type this) "NoneCollide") (equal? (JR.get-field f_type this) "AllCollide")) (and (equal? (JR.get-field f_type this) "CollisionNP") (>= (JR.get-field f_resultNode this) 0)))
            (begin
            (jreturn (JR.send this jm_collisionSelection_1 _picked))))
        (when (equal? (JR.get-field f_type this) "CollisionNP")
            (begin
            (jreturn (JR.send this jm_colliding_1 _picked))))
        (when (or (equal? (JR.get-field f_type this) "RaycastToPosition") (equal? (JR.get-field f_type this) "Raycast"))
            (begin
            (when (>= (JR.get-field f_resultNode this) 0)
                (begin
                (JR.send (JR.send (JR.get-field f_state this) jm_picks_1 (JR.get-field f_resultNode this)) jm_reset_0)))
            (jreturn (JR.send this jm_raycast_1 _picked))))
        (when (or (or (or (>= (JR.get-field f_resultNode this) 0) (equal? (JR.get-field f_type this) "PickRandomInstance")) (equal? (JR.get-field f_type this) "AjoutHasard")) (equal? (JR.get-field f_type this) "EstTourne"))
            (begin
            (set! _matches (JR.send (JR.get-field f_state this) jm_picks_1 (JR.get-field f_resultNode this)))
            (JR.send _matches jm_reset_0)
            (when (or (equal? (JR.get-field f_type this) "PickRandomInstance") (equal? (JR.get-field f_type this) "AjoutHasard"))
                (begin
                (set! _chosen (JR.send _matches jm_choose_2 (JR.get-field f_selection this) (JR.get-field f_instanceRandom (JR.get-field f_state this))))
                (when (and _chosen (not (JR.get-field f_inverted this)))
                    (begin
                    (JR.send _matches jm_restrict_1 (JR.get-field f_selection this))
                    (JR.send this jm_pick_2 _picked (JR.send (JR.get-field f_selection this) jm_get_1 0))))
                (jreturn (not (eq? (JR.get-field f_inverted this) _chosen)))))
            (when (equal? (JR.get-field f_type this) "EstTourne")
                (begin
                (set! _targets (ArrayList.jnew_0))
                (JR.send this jm_collect_2 (JR.send this jm_p_1 1) _targets)
                (jreturn (JR.send _matches jm_facing_4 (JR.get-field f_selection this) _targets (JR.send this jm_n_1 2) (JR.get-field f_inverted this)))))
            (set! _found #f)
            (begin
                (JR.set-field! f_selected this 0)
                (let/ec jbreak (let jloop () (when (< (JR.get-field f_selected this) (JR.send (JR.get-field f_selection this) jm_size_0))
                    (let/ec jcontinue
                (set! _layer (JR.send (JR.get-field f_selection this) jm_get_1 (JR.get-field f_selected this)))
                (JR.send _matches jm_consider_1 _layer)
                (when (and (not (JR.send _layer jm_isDestroyed_0)) (not (eq? (JR.get-field f_inverted this) (JR.send this jm_test_1 _layer))))
                    (begin
                    (JR.send _matches jm_include_1 _layer)
                    (when (not _found)
                        (begin
                        (when (equal? "CollisionPoint" (JR.get-field f_type this))
                            (begin
                            (JR.send this jm_pick_2 _picked _layer)))
                        (JR.send this jm_pick_2 (JR.get-field f_createSource this) _layer)))
                    (set! _found #t))))
                    (JR.update! (JR.get-field f_selected this) jold (JR.i32 (+ jold 1))) (jloop)))))
            (jreturn _found)))
        (when (equal? (JR.get-field f_type this) "PickNearest")
            (begin
            (JR.send (JR.get-field f_nearestByNode (JR.get-field f_state this)) jm_remove_1 (JR.get-field f_nearestNode this))
            (when (JR.send (JR.get-field f_selection this) jm_isEmpty_0)
                (begin
                (jreturn #f)))
            (set! _x (JR.send this jm_n_1 1))
            (set! _y (JR.send this jm_n_1 2))
            (set! _nearest (JR.send (JR.get-field f_selection this) jm_get_1 0))
            (set! _best (hypot (- (JR.toDouble (JR.send (JR.get-field f_gdObject _nearest) jm_CenterX_0)) _x) (- (JR.toDouble (JR.send (JR.get-field f_gdObject _nearest) jm_CenterY_0)) _y)))
            (let/ec jbreak (JR.forEach (JR.get-field f_selection this) (lambda (_candidate)
                    (let/ec jcontinue
                (set! _distance (hypot (- (JR.toDouble (JR.send (JR.get-field f_gdObject _candidate) jm_CenterX_0)) _x) (- (JR.toDouble (JR.send (JR.get-field f_gdObject _candidate) jm_CenterY_0)) _y)))
                (when (if (JR.get-field f_inverted this) (> _distance _best) (< _distance _best))
                    (begin
                    (set! _nearest _candidate)
                    (set! _best _distance)))))))
            (JR.send this jm_pick_2 _picked _nearest)
            (when (>= (JR.get-field f_nearestNode this) 0)
                (begin
                (JR.send (JR.get-field f_nearestByNode (JR.get-field f_state this)) jm_put_2 (JR.get-field f_nearestNode this) _nearest)))
            (jreturn #t)))
        (when (and (>= (JR.get-field f_nearestNode this) 0) (JR.send (JR.get-field f_selection this) jm_contains_1 (JR.send (JR.get-field f_nearestByNode (JR.get-field f_state this)) jm_get_1 (JR.get-field f_nearestNode this))))
            (begin
            (JR.send (JR.get-field f_selection this) jm_clear_0)
            (JR.send (JR.get-field f_selection this) jm_add_1 (JR.send (JR.get-field f_nearestByNode (JR.get-field f_state this)) jm_get_1 (JR.get-field f_nearestNode this)))))
        (when (equal? (JR.get-field f_type this) "PickedInstancesCount")
            (begin
            (jreturn (not (eq? (JR.get-field f_inverted this) (JR.send this jm_matches_2 (JR.send this jm_pickedCount_2 _name (JR.get-field f_selection this)) 1))))))
        (set! _action (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (or (and (JR.startsWith (JR.get-field f_type this) "LevelSelector::LevelSelector::") (not (JR.endsWith (JR.get-field f_type this) "::IsAnyLevelChosen"))) (not (eq? (JR.get-field f_orbitDefaults this) (GDInstruction.jstatic_NO_ORBIT)))) (equal? (JR.get-field f_type this) "ObjectStack::ObjectStack::AddOnTop")) (equal? (JR.get-field f_type this) "ObjectStack::ObjectStack::Remove")) (equal? (JR.get-field f_type this) "ObjectStack::ObjectStack::Clear")) (JR.startsWith (JR.get-field f_type this) "Recolorizer::")) (equal? (JR.get-field f_type this) "PlayingCard::PlayingCard::SetCardId")) (equal? (JR.get-field f_type this) "GamepadTester::GamepadTester::SetPlayerId")) (equal? (JR.get-field f_type this) "CancellableDraggable::CancellableDraggable::CancelLastDragging")) (equal? (JR.get-field f_type this) "CancellableDraggable::CancellableDraggable::CancelLastDraggingS")) (equal? (JR.get-field f_type this) "Sticker::Sticker::Unstick")) (equal? (JR.get-field f_type this) "ObjectStack::ObjectStack::MoveInto")) (equal? (JR.get-field f_type this) "ObjectStack::ObjectStack::Shuffle")) (equal? (JR.get-field f_type this) "ThreeDFlip::ThreeDFlip::Flip")) (equal? (JR.get-field f_type this) "Territory::Territory::Initialize")) (equal? (JR.get-field f_type this) "PathPainter::PathPainter::Abort")) (equal? (JR.get-field f_type this) "PathPainter::PathPainter::Reset")) (equal? (JR.get-field f_type this) "PathPainter::PathPainter::DrawPathOnField")) (equal? (JR.get-field f_type this) "SpriteToggleSwitch::SpriteToggleSwitch::ToggleChecked")) (and (JR.startsWith (JR.get-field f_type this) "Turret::Turret::") (not (equal? (JR.get-field f_type this) "Turret::Turret::IsMoving")))) (equal? (JR.get-field f_type this) "ThreeDFlip::ThreeDFlip::FlipToSecond")) (and (JR.startsWith (JR.get-field f_type this) "Flash::Flash") (not (JR.endsWith (JR.get-field f_type this) "::IsFlashing")))) (equal? (JR.get-field f_type this) "ObjectSpawner::ObjectSpawner::SetSpawnerCapacity")) (JR.startsWith (JR.get-field f_type this) "VideoAction::")) (equal? (JR.get-field f_type this) "ObjectSpawner::ObjectSpawner::SetSpawnPeriod")) (equal? (JR.get-field f_type this) "ObjectSpawner::ObjectSpawner::SpawnObject")) (and (and (and (JR.startsWith (JR.get-field f_type this) "MarchingSquares::MarchingSquaresBehavior::") (not (JR.endsWith (JR.get-field f_type this) "::ContainsPoint"))) (not (JR.endsWith (JR.get-field f_type this) "::CheckFieldValue"))) (not (JR.endsWith (JR.get-field f_type this) "::CheckFillOutside")))) (JR.startsWith (JR.get-field f_type this) "PrimitiveDrawing::")) (and (JR.startsWith (JR.get-field f_type this) "Physics2::Add") (JR.contains (JR.get-field f_type this) "Joint"))) (equal? (JR.get-field f_type this) "Physics2::SetFixedRotation")) (equal? (JR.get-field f_type this) "Physics2::SetDynamic")) (equal? (JR.get-field f_type this) "Physics2::ApplyImpulse")) (equal? (JR.get-field f_type this) "Physics2::ApplyForceTowardPosition")) (equal? (JR.get-field f_type this) "Physics2::SetStatic")) (equal? (JR.get-field f_type this) "Physics2::LinearVelocityX")) (equal? (JR.get-field f_type this) "Physics2::LinearVelocityY")) (equal? (JR.get-field f_type this) "Physics2::LinearVelocityAngle")) (equal? (JR.get-field f_type this) "Physics2::LinearDamping")) (equal? (JR.get-field f_type this) "Physics2::ApplyForce")) (equal? (JR.get-field f_type this) "Physics2::ApplyImpulseTowardPosition")) (equal? (JR.get-field f_type this) "Physics2::ApplyPolarImpulse")) (equal? (JR.get-field f_type this) "Physics2::ApplyPolarForce")) (equal? (JR.get-field f_type this) "Physics2::ApplyTorque")) (equal? (JR.get-field f_type this) "ModVarObjet")) (equal? (JR.get-field f_type this) "OpacityCapability::OpacityBehavior::SetValue")) (equal? (JR.get-field f_type this) "Player::PlayerBehavior::PutBomb")) (equal? (JR.get-field f_type this) "Player::PlayerBehavior::AllowToWalkOnBomb")) (equal? (JR.get-field f_type this) "Player::PlayerBehavior::SeparateFromBomb")) (equal? (JR.get-field f_type this) "PauseObjectTimer")) (equal? (JR.get-field f_type this) "UnPauseObjectTimer")) (equal? (JR.get-field f_type this) "RemoveObjectTimer")) (equal? (JR.get-field f_type this) "Delete")) (equal? (JR.get-field f_type this) "ResetObjectTimer")) (equal? (JR.get-field f_type this) "SetNumberObjectVariable")) (equal? (JR.get-field f_type this) "Tween::TweenBehavior::AddObjectPositionTween2")) (equal? (JR.get-field f_type this) "Tween::TweenBehavior::AddObjectOpacityTween2")) (equal? (JR.get-field f_type this) "Tween::AddObjectOpacityTween")) (equal? (JR.get-field f_type this) "Tween::AddObjectScaleTween")) (equal? (JR.get-field f_type this) "Tween::AddObjectAngleTween")) (equal? (JR.get-field f_type this) "Tween::AddObjectPositionTween")) (equal? (JR.get-field f_type this) "Tween::AddObjectPositionXTween")) (equal? (JR.get-field f_type this) "Tween::AddObjectPositionYTween")) (equal? (JR.get-field f_type this) "Tween::TweenBehavior::AddObjectPositionXTween2")) (equal? (JR.get-field f_type this) "Tween::TweenBehavior::AddObjectPositionYTween2")) (equal? (JR.get-field f_type this) "Tween::TweenBehavior::AddObjectScaleTween2")) (equal? (JR.get-field f_type this) "SetCenter")) (equal? (JR.get-field f_type this) "SetCenterX")) (equal? (JR.get-field f_type this) "SetCenterY")) (equal? (JR.get-field f_type this) "FlippableCapability::FlippableBehavior::FlipY")) (equal? (JR.get-field f_type this) "FlippableCapability::FlippableBehavior::FlipX")) (equal? (JR.get-field f_type this) "SpriteMultitouchJoystick::SpriteMultitouchJoystick::TeleportAndPress")) (equal? (JR.get-field f_type this) "SpriteMultitouchJoystick::SpriteMultitouchJoystick::ActivateControl")) (equal? (JR.get-field f_type this) "ActivateBehavior")) (JR.startsWith (JR.get-field f_type this) "TopDownMovementBehavior::Simulate")) (equal? (JR.get-field f_type this) "AdvancedJump::HorizontalDash::SimulateDashKey")) (equal? (JR.get-field f_type this) "AdvancedJump::DiveDash::SimulateDiveKey")) (JR.startsWith (JR.get-field f_type this) "HedgehogPlatformer::HedgehogCharacter::Simulate")) (equal? (JR.get-field f_type this) "HedgehogPlatformer::HedgehogCharacterRolling::SimulateSpindashOrJumpKey")) (equal? (JR.get-field f_type this) "PlatformBehavior::SimulateLeftKey")) (equal? (JR.get-field f_type this) "PlatformBehavior::SimulateRightKey")) (equal? (JR.get-field f_type this) "PlatformBehavior::SimulateJumpKey")) (equal? (JR.get-field f_type this) "PlatformBehavior::SimulateUpKey")) (equal? (JR.get-field f_type this) "PlatformBehavior::SimulateDownKey")) (equal? (JR.get-field f_type this) "PlatformBehavior::SimulateLadderKey")) (equal? (JR.get-field f_type this) "TextContainerCapability::TextContainerBehavior::SetValue")) (equal? (JR.get-field f_type this) "TextInput::TextInputObject::SetText")) (equal? (JR.get-field f_type this) "TextObject::String")) (equal? (JR.get-field f_type this) "EnableEffect")) (equal? (JR.get-field f_type this) "SetEffectStringParameter")) (equal? (JR.get-field f_type this) "SetEffectDoubleParameter")) (equal? (JR.get-field f_type this) "SnapToGrid::SnapObjectToVirtualGrid")) (equal? (JR.get-field f_type this) "SetStringObjectVariable")) (equal? (JR.get-field f_type this) "SetBooleanObjectVariable")) (equal? (JR.get-field f_type this) "SetObjectVariableAsBoolean")) (equal? (JR.get-field f_type this) "Sticker::Sticker::Stick")) (equal? (JR.get-field f_type this) "ToggleObjectVariableAsBoolean")) (equal? (JR.get-field f_type this) "PushStringToObjectVariable")) (equal? (JR.get-field f_type this) "PushNumberToObjectVariable")) (equal? (JR.get-field f_type this) "ObjectVariableRemoveAt")) (equal? (JR.get-field f_type this) "PlatformBehavior::SetCanJump")) (equal? (JR.get-field f_type this) "PlatformBehavior::JumpSpeed")) (equal? (JR.get-field f_type this) "PlatformBehavior::SimulateControl")) (equal? (JR.get-field f_type this) "PlatformBehavior::JumpSustainTime")) (equal? (JR.get-field f_type this) "PlatformBehavior::Gravity")) (equal? (JR.get-field f_type this) "PlatformBehavior::MaxFallingSpeed")) (equal? (JR.get-field f_type this) "PlatformerTrajectory::PlatformerEvaluator::SetJumpHeight")) (equal? (JR.get-field f_type this) "PlatformerTrajectory::PlatformerEvaluator::DrawJump")) (equal? (JR.get-field f_type this) "SetX")) (equal? (JR.get-field f_type this) "SetY")) (equal? (JR.get-field f_type this) "Show")) (equal? (JR.get-field f_type this) "Hide")) (equal? (JR.get-field f_type this) "BehaviorRemapper::RemapForPlatformer::SetCustom")) (equal? (JR.get-field f_type this) "PauseAnimation")) (equal? (JR.get-field f_type this) "PlayAnimation")) (equal? (JR.get-field f_type this) "AnimatableCapability::AnimatableBehavior::PauseAnimation")) (equal? (JR.get-field f_type this) "AnimatableCapability::AnimatableBehavior::PlayAnimation")) (equal? (JR.get-field f_type this) "BBText::SetWrappingWidth")) (equal? (JR.get-field f_type this) "BBText::SetColor")) (equal? (JR.get-field f_type this) "TextObject::Text::SetFontSize")) (equal? (JR.get-field f_type this) "TextObject::Scale")) (equal? (JR.get-field f_type this) "TextObject::WrappingWidth")) (equal? (JR.get-field f_type this) "ResourceBar::ResourceBar::SetValue")) (equal? (JR.get-field f_type this) "PanelSpriteContinuousBar::PanelSpriteContinuousBar::SetValue")) (equal? (JR.get-field f_type this) "PanelSpriteContinuousBar::PanelSpriteContinuousBar::SetMaxValue")) (equal? (JR.get-field f_type this) "Tween::StopTween")) (equal? (JR.get-field f_type this) "Tween::TweenBehavior::AddObjectVariableTween3")) (equal? (JR.get-field f_type this) "Tween::TweenBehavior::AddObjectOpacityTween3")) (and (JR.startsWith (JR.get-field f_type this) "AbilityBar::AbilityBar::") (not (JR.endsWith (JR.get-field f_type this) "::WasTriggered")))) (equal? (JR.get-field f_type this) "ScoreCounter::ScoreCounter::SetScore")) (equal? (JR.get-field f_type this) "PanelSpriteButton::PanelSpriteButton::SetLabelText")) (equal? (JR.get-field f_type this) "PanelSpriteButton::PanelSpriteButton::SetOpacity")) (equal? (JR.get-field f_type this) "PanelSpriteButton::PanelSpriteButton::Activate")) (equal? (JR.get-field f_type this) "TopDownMovementBehavior::MaxSpeed")) (equal? (JR.get-field f_type this) "TopDownMovementBehavior::Deceleration")) (JR.startsWith (JR.get-field f_type this) "TileMap::Set")) (equal? (JR.get-field f_type this) "TopDownMovementBehavior::IgnoreDefaultControls")) (equal? (JR.get-field f_type this) "ChangeLayer")) (equal? (JR.get-field f_type this) "ChangeScaleWidth")) (equal? (JR.get-field f_type this) "ChangeScaleHeight")) (equal? (JR.get-field f_type this) "SetXY")) (equal? (JR.get-field f_type this) "MettreXY")) (equal? (JR.get-field f_type this) "MettreX")) (equal? (JR.get-field f_type this) "MettreY")) (equal? (JR.get-field f_type this) "Health::Health::Hit")) (equal? (JR.get-field f_type this) "Health::Health::SetHealth")) (equal? (JR.get-field f_type this) "MagneticEffect::MagneticEffect::Attraction")) (equal? (JR.get-field f_type this) "MagneticEffect::MagneticEffect::StopAttraction")) (and (JR.startsWith (JR.get-field f_type this) "RectangleMovement::RectangleMovement::") (not (JR.contains (JR.get-field f_type this) "::Is")))) (equal? (JR.get-field f_type this) "CurvedMovement::SpeedPathMovement::SetPath")) (equal? (JR.get-field f_type this) "CurvedMovement::SpeedPathMovement::SetPositionOnPath")) (equal? (JR.get-field f_type this) "CurvedMovement::SpeedPathMovement::AccelarateAt")) (equal? (JR.get-field f_type this) "AddForceVers")) (equal? (JR.get-field f_type this) "AddForceTowardObject")) (equal? (JR.get-field f_type this) "PutAroundPosition")) (equal? (JR.get-field f_type this) "PutAroundObject")) (equal? (JR.get-field f_type this) "AddForceAL")) (equal? (JR.get-field f_type this) "AddForceXY")) (equal? (JR.get-field f_type this) "ChangeScale")) (equal? (JR.get-field f_type this) "ChangePlan")) (equal? (JR.get-field f_type this) "SetZOrder")) (equal? (JR.get-field f_type this) "AnimatableCapability::AnimatableBehavior::SetSpeedScale")) (equal? (JR.get-field f_type this) "SpineObject::SpineObject::SetAnimation")) (equal? (JR.get-field f_type this) "ChangeAnimationSpeedScale")) (equal? (JR.get-field f_type this) "PlatformBehavior::MaxSpeed")) (equal? (JR.get-field f_type this) "FlipX")) (equal? (JR.get-field f_type this) "AnimatableCapability::AnimatableBehavior::SetName")) (JR.startsWith (JR.get-field f_type this) "Bounce::Bounce::BounceOff")) (equal? (JR.get-field f_type this) "SpriteToggleSwitch::SpriteToggleSwitch::SetChecked")) (equal? (JR.get-field f_type this) "DraggablePhysics::DraggablePhysics::SetMaxForce")) (equal? (JR.get-field f_type this) "DraggablePhysics::DraggablePhysics::SetMouseButton")) (equal? (JR.get-field f_type this) "DraggablePhysics::DraggablePhysics::SetFrequency")) (equal? (JR.get-field f_type this) "DraggablePhysics::DraggablePhysics::SetDamping")) (equal? (JR.get-field f_type this) "DraggablePhysics::DraggablePhysics::ReleaseDrag")) (equal? (JR.get-field f_type this) "PanelSpriteSlider::PanelSpriteSlider::SetValue")) (equal? (JR.get-field f_type this) "PanelSpriteSlider::PanelSpriteSlider::Activate")) (equal? (JR.get-field f_type this) "ScalableCapability::ScalableBehavior::SetX")) (equal? (JR.get-field f_type this) "ScalableCapability::ScalableBehavior::SetY")) (equal? (JR.get-field f_type this) "ResizableCapability::ResizableBehavior::SetWidth")) (equal? (JR.get-field f_type this) "ResizableCapability::ResizableBehavior::SetHeight")) (equal? (JR.get-field f_type this) "FaceForward::FaceForward::SetRotationSpeed")) (equal? (JR.get-field f_type this) "Checkbox::Checkbox::SetChecked")) (equal? (JR.get-field f_type this) "DraggableSliderControl::DraggableSliderControl::SetValue")) (equal? (JR.get-field f_type this) "DraggableSliderControl::DraggableSliderControl::SetValueMax")) (equal? (JR.get-field f_type this) "BitmapText::SetTint")) (equal? (JR.get-field f_type this) "BitmapText::BitmapTextObject::SetText")) (equal? (JR.get-field f_type this) "BitmapText::BitmapTextObject::SetOpacity")) (equal? (JR.get-field f_type this) "ScalableCapability::ScalableBehavior::SetValue")) (equal? (JR.get-field f_type this) "ChangeColor")) (equal? (JR.get-field f_type this) "Opacity")) (equal? (JR.get-field f_type this) "Rotate")) (equal? (JR.get-field f_type this) "RotateTowardPosition")) (equal? (JR.get-field f_type this) "TourneVersPos")) (equal? (JR.get-field f_type this) "TourneVers")) (equal? (JR.get-field f_type this) "MultitouchJoystick::MultitouchJoystick::ActivateJoystick")) (equal? (JR.get-field f_type this) "RotateTowardAngle")) (equal? (JR.get-field f_type this) "TiledUnitsBar::TiledUnitsBar::SetValue")) (equal? (JR.get-field f_type this) "TiledSpriteObject::Width")) (equal? (JR.get-field f_type this) "TiledSpriteObject::SetOpacity")) (equal? (JR.get-field f_type this) "TiledSpriteObject::XOffset")) (equal? (JR.get-field f_type this) "TiledSpriteObject::YOffset")) (equal? (JR.get-field f_type this) "SeparateFromObjects")) (equal? (JR.get-field f_type this) "AddForceTowardPosition")) (equal? (JR.get-field f_type this) "PathfindingBehavior::MaxSpeed")) (equal? (JR.get-field f_type this) "PathfindingBehavior::SetDestination")) (equal? (JR.get-field f_type this) "NavMeshPathfinding::MoveTo")) (equal? (JR.get-field f_type this) "CharacterMovement::ChooseAnimationDirection")) (equal? (JR.get-field f_type this) "DrawPathfinding::DrawPathfinding::DrawPathfinding")) (equal? (JR.get-field f_type this) "SetAngle")) (equal? (JR.get-field f_type this) "ChangeDirection")) (equal? (JR.get-field f_type this) "Arreter")) (equal? (JR.get-field f_type this) "ClearForces")) (equal? (JR.get-field f_type this) "ChangeSprite")) (equal? (JR.get-field f_type this) "ChangeAnimation")) (equal? (JR.get-field f_type this) "SetAnimationName")) (equal? (JR.get-field f_type this) "AnimatableCapability::AnimatableBehavior::SetIndex")))
        (set! _end (JR.send (JR.get-field f_selection this) jm_size_0))
        (begin
            (JR.set-field! f_selected this 0)
            (let/ec jbreak (let jloop () (when (< (JR.get-field f_selected this) _end)
                (let/ec jcontinue
            (set! _layer (JR.send (JR.get-field f_selection this) jm_get_1 (JR.get-field f_selected this)))
            (if _action
                (begin
                (when (and (not (= (string-length (JR.get-field f_buttonFilter this)) 0)) (eq? (JR.get-field f_buttonInverted this) (JR.send this jm_buttonMatches_2 _layer (JR.get-field f_buttonFilter this))))
                    (begin
                    (jcontinue (void))))
                (when (and (and (JR.send this jm_matchesNumbers_1 (JR.get-field f_gdObject _layer)) (JR.send this jm_matchesStrings_1 (JR.get-field f_gdObject _layer))) (JR.send this jm_matchesCaptions_1 _layer))
                    (begin
                    (JR.send this jm_change_1 _layer))))
                (if (and (JR.get-field f_pointerFilter this) (not (JR.send (JR.get-field f_state this) jm_overPointer_3 _layer (JR.send (JR.get-field f_util this) jm_MouseX_0) (JR.send (JR.get-field f_util this) jm_MouseY_0))))
                (begin
                (jcontinue (void)))
                (when (not (eq? (JR.get-field f_inverted this) (JR.send this jm_test_1 _layer)))
                (begin
                (JR.send this jm_pick_2 _picked _layer)
                (jreturn #t))))))
                (JR.update! (JR.get-field f_selected this) jold (JR.i32 (+ jold 1))) (jloop)))))
        (jreturn _action))))
    (define/public (jm_test_1 _layer)
    (let ([_path JR.null][_x JR.null][_y JR.null][_fields JR.null][_field JR.null][_anyType JR.null][_buttonBehavior JR.null][_owners JR.null][_candidate JR.null][_interval JR.null][_at JR.null][_low JR.null][_high JR.null][_stack JR.null][_position JR.null][_owner JR.null][_gesture JR.null][_kind JR.null][_node JR.null][_args JR.null][_others JR.null][_p JR.null][_result JR.null][_stick JR.null][_stickX JR.null][_stickY JR.null][_vertical JR.null][_horizontal JR.null][_pushed JR.null][_distanceTargets JR.null][_limit JR.null][_otherLayer JR.null][_videoControls JR.null][_button JR.null][_control JR.null][_booleanPath JR.null][_objectNumber JR.null][_value JR.null][_effect JR.null][_colliders JR.null][_vx JR.null][_vy JR.null][_angle JR.null])
      (let/ec jreturn
        (when (equal? "GamepadTester::GamepadTester::PlayerId" (JR.get-field f_type this))
            (begin
            (jreturn (and (> (JR.length (JR.get-field f_gamepadTester _layer)) 0) (JR.send this jm_matches_2 (JR.get-field f_player (vector-ref (JR.get-field f_gamepadTester _layer) 0)) 1)))))
        (when (equal? "ResizableCapability::ResizableBehavior::Width" (JR.get-field f_type this))
            (begin
            (jreturn (JR.send this jm_matches_2 (if (eq? (JR.get-field f_strokeSurface _layer) (GDStrokeSurface.jstatic_EMPTY)) (JR.get-field f_width (JR.get-field f_gdObject _layer)) (JR.send (JR.get-field f_strokeSurface _layer) jm_width_0)) 2))))
        (when (equal? "ResizableCapability::ResizableBehavior::Height" (JR.get-field f_type this))
            (begin
            (jreturn (JR.send this jm_matches_2 (if (eq? (JR.get-field f_strokeSurface _layer) (GDStrokeSurface.jstatic_EMPTY)) (JR.get-field f_height (JR.get-field f_gdObject _layer)) (JR.send (JR.get-field f_strokeSurface _layer) jm_height_0)) 2))))
        (when (JR.startsWith (JR.get-field f_type this) "PathPainter::PathPainter::")
            (begin
            (when (not (JR.send (JR.get-field f_fieldPaths (JR.get-field f_state this)) jm_containsKey_1 _layer))
                (begin
                (jreturn #f)))
            (set! _path (JR.send (JR.get-field f_fieldPaths (JR.get-field f_state this)) jm_get_1 _layer))
            (set! _x (JR.send this jm_number_1 "CursorX()"))
            (set! _y (JR.send this jm_number_1 "CursorY()"))
            (when (JR.send _path jm_step_4 (JR.send (JR.get-field f_state this) jm_frameIndex_0) (JR.send (JR.get-field f_state this) jm_pointerDown_1 "Left") _x _y)
                (begin
                (JR.send _path jm_display_3 _layer _x _y)))
            (when (JR.endsWith (JR.get-field f_type this) "::HasIntersectionWithBall")
                (begin
                (set! _fields (ArrayList.jnew_0))
                (JR.send this jm_collect_2 (JR.send this jm_p_1 2) _fields)
                (let/ec jbreak (JR.forEach _fields (lambda (_field)
                        (let/ec jcontinue
                    (when (and (not (JR.send _field jm_isDestroyed_0)) (JR.send _path jm_intersects_3 (JR.get-field f_field _field) _x _y))
                        (begin
                        (jreturn #t)))))))
                (jreturn #f)))
            (jreturn (JR.send _path jm_condition_1 (JR.get-field f_type this)))))
        (set! _anyType (JR.get-field f_gdObject _layer))
        (when (JR.startsWith (JR.get-field f_type this) "PlayingCard::PlayingCard::Check")
            (begin
            (jreturn (JR.send this jm_checkCard_4 _layer (JR.get-field f_type this) (JR.send this jm_p_1 1) (JR.send this jm_p_1 2)))))
        (when (equal? "ObjectStack::ObjectStack::CheckHeight" (JR.get-field f_type this))
            (begin
            (jreturn (= (JR.toDouble (JR.send (JR.send (JR.get-field f_state this) jm_stack_1 _layer) jm_size_0)) (JR.send this jm_n_1 2)))))
        (when (equal? "MarchingSquares::MarchingSquaresBehavior::ContainsPoint" (JR.get-field f_type this))
            (begin
            (jreturn (JR.send (JR.get-field f_field _layer) jm_contains_2 (JR.send this jm_n_1 2) (JR.send this jm_n_1 3)))))
        (when (equal? "MarchingSquares::MarchingSquaresBehavior::CheckFieldValue" (JR.get-field f_type this))
            (begin
            (jreturn (> (JR.send (JR.get-field f_field _layer) jm_valueAt_2 (JR.send this jm_n_1 2) (JR.send this jm_n_1 3)) (JR.send this jm_n_1 4)))))
        (when (equal? "MarchingSquares::MarchingSquaresBehavior::CheckFillOutside" (JR.get-field f_type this))
            (begin
            (jreturn (eq? (JR.send (JR.get-field f_field _layer) jm_fillOutside_0) (JR.send this jm_copySetting_1 2)))))
        (when (equal? "ToggleSwitch::ToggleSwitch::IsChecked" (JR.get-field f_type this))
            (begin
            (jreturn (JR.send (JR.send _layer jm_control_0) jm_checked_0))))
        (when (equal? "SpriteToggleSwitch::SpriteToggleSwitch::HasJustBeenToggled" (JR.get-field f_type this))
            (begin
            (jreturn (JR.send (JR.get-field f_state this) jm_justSwitched_2 _layer (JR.send (JR.get-field f_state this) jm_checked_1 _layer)))))
        (when (equal? "PanelSpriteButton::PanelSpriteButton::IsActivated" (JR.get-field f_type this))
            (begin
            (jreturn (JR.send (JR.get-field f_state this) jm_enabled_2 _layer "ButtonFSM"))))
        (when (and (or (JR.startsWith (JR.get-field f_type this) "ButtonStates::ButtonFSM::") (JR.startsWith (JR.get-field f_type this) "PanelSpriteButton::PanelSpriteButton::")) (or (or (or (or (JR.endsWith (JR.get-field f_type this) "::IsIdle") (JR.endsWith (JR.get-field f_type this) "::IsClicked")) (JR.endsWith (JR.get-field f_type this) "::IsPressed")) (JR.endsWith (JR.get-field f_type this) "::IsPressedOutside")) (JR.endsWith (JR.get-field f_type this) "::IsHovered")))
            (begin
            (set! _buttonBehavior (if (JR.startsWith (JR.get-field f_type this) "PanelSpriteButton::") "ButtonFSM" (JR.send this jm_p_1 1)))
            (jreturn (and (JR.send (JR.get-field f_state this) jm_enabled_2 _layer _buttonBehavior) (JR.send this jm_buttonMatches_2 _layer (JR.get-field f_type this))))))
        (when (equal? (JR.get-field f_type this) "ObjectSpawner::ObjectSpawner::ObjectWasJustSpawned")
            (begin
            (jreturn (JR.get-field f_spawned (JR.send (JR.get-field f_state this) jm_spawner_1 _layer)))))
        (when (equal? "SpriteToggleSwitch::SpriteToggleSwitch::IsChecked" (JR.get-field f_type this))
            (begin
            (jreturn (JR.send (JR.get-field f_state this) jm_checked_1 _layer))))
        (when (equal? "SpriteToggleSwitch::SpriteToggleSwitch::HasJustBeenChecked" (JR.get-field f_type this))
            (begin
            (jreturn (JR.send (JR.get-field f_state this) jm_justSwitched_2 _layer #t))))
        (when (equal? "SpriteToggleSwitch::SpriteToggleSwitch::HasJustBeenUnchecked" (JR.get-field f_type this))
            (begin
            (jreturn (JR.send (JR.get-field f_state this) jm_justSwitched_2 _layer #f))))
        (when (equal? "SpriteToggleSwitch::SpriteToggleSwitch::IsHovered" (JR.get-field f_type this))
            (begin
            (jreturn (and (JR.send _layer jm_isVisible_0) (JR.send (JR.get-field f_state this) jm_hovered_3 _layer (JR.send (JR.get-field f_util this) jm_MouseX_0) (JR.send (JR.get-field f_util this) jm_MouseY_0))))))
        (when (equal? "DraggablePhysics::DraggablePhysics::IsBeingDragged" (JR.get-field f_type this))
            (begin
            (jreturn (JR.send (JR.send (JR.get-field f_state this) jm_physics_0) jm_dragging_1 _layer))))
        (when (or (equal? "MultitouchJoystick::MultitouchJoystick::IsPressed" (JR.get-field f_type this)) (equal? "MultitouchJoystick::MultitouchButton::IsPressed" (JR.get-field f_type this)))
            (begin
            (jreturn (JR.send (JR.get-field f_state this) jm_pressing_1 _layer))))
        (when (equal? "MultitouchJoystick::MultitouchButton::IsReleased" (JR.get-field f_type this))
            (begin
            (jreturn (JR.send (JR.get-field f_state this) jm_clicked_1 _layer))))
        (when (equal? "ObjectStack::ObjectStack::Height" (JR.get-field f_type this))
            (begin
            (jreturn (JR.send this jm_matches_2 (JR.send (JR.send (JR.get-field f_state this) jm_stack_1 _layer) jm_size_0) 2))))
        (when (equal? "ObjectStack::ObjectStack::IsEmpty" (JR.get-field f_type this))
            (begin
            (jreturn (JR.send (JR.send (JR.get-field f_state this) jm_stack_1 _layer) jm_isEmpty_0))))
        (when (or (or (or (equal? "ObjectStack::Contains" (JR.get-field f_type this)) (equal? "ObjectStack::ContainsAt" (JR.get-field f_type this))) (equal? "ObjectStack::HasOnTop" (JR.get-field f_type this))) (equal? "ObjectStack::ContainsBetween" (JR.get-field f_type this)))
            (begin
            (set! _owners (ArrayList.jnew_0))
            (JR.send this jm_collect_2 (JR.send this jm_p_1 1) _owners)
            (let/ec jbreak (JR.forEach (JR.get-field f_context this) (lambda (_candidate)
                    (let/ec jcontinue
                (when (and (not (JR.null? _candidate)) (JR.send _owners jm_contains_1 _candidate))
                    (begin
                    (JR.send _owners jm_clear_0)
                    (JR.send _owners jm_add_1 _candidate)
                    (jbreak (void))))))))
            (set! _interval (equal? (JR.get-field f_type this) "ObjectStack::ContainsBetween"))
            (set! _at (equal? (JR.get-field f_type this) "ObjectStack::ContainsAt"))
            (set! _low (if (or _interval _at) (JR.castIntegral 'INT (JR.send this jm_n_1 4)) 0))
            (set! _high (if _interval (JR.castIntegral 'INT (JR.send this jm_n_1 5)) (if _at _low (Integer.jstatic_MAX_VALUE))))
            (let/ec jbreak (JR.forEach _owners (lambda (_owner)
                    (let/ec jcontinue
                (set! _stack (JR.send (JR.get-field f_state this) jm_stack_1 _owner))
                (set! _position (JR.send _stack jm_indexOf_1 _layer))
                (when (< _position 0)
                    (begin
                    (jcontinue (void))))
                (if (equal? (JR.get-field f_type this) "ObjectStack::HasOnTop")
                    (begin
                    (when (= _position (JR.i32 (- (JR.send _stack jm_size_0) 1)))
                        (begin
                        (jreturn #t))))
                    (when (and (>= _position _low) (<= _position _high))
                    (begin
                    (jreturn #t))))))))
            (jreturn #f)))
        (when (equal? "ThreeDFlip::ThreeDFlip::IsFlipped" (JR.get-field f_type this))
            (begin
            (jreturn (JR.send (JR.get-field f_state this) jm_flipped_1 _layer))))
        (when (equal? "AdvancedJump::AdvancedJump::CanCoyoteJump" (JR.get-field f_type this))
            (begin
            (jreturn (JR.send (JR.get-field f_platforms (JR.get-field f_state this)) jm_canCoyoteJump_1 _layer))))
        (when (equal? "AbilityBar::AbilityBar::WasTriggered" (JR.get-field f_type this))
            (begin
            (jreturn (JR.send (JR.get-field f_abilities _layer) jm_triggered_1 (JR.send this jm_s_1 1)))))
        (when (equal? "ScoreCounter::ScoreCounter::Score" (JR.get-field f_type this))
            (begin
            (jreturn (JR.send this jm_matches_2 (JR.send _layer jm_score_0) 1))))
        (when (equal? (JR.get-field f_type this) "Swipe::Swipe::IsDone")
            (begin
            (set! _gesture (JR.get-field f_objectSwipe (JR.get-field f_state this)))
            (JR.set-field! f_enabled _gesture #t)
            (jreturn (and (and (= (JR.get-field f_endFrame _gesture) (JR.send (JR.get-field f_state this) jm_frameIndex_0)) (<= (JR.i32 (- (JR.get-field f_end _gesture) (JR.get-field f_start _gesture))) (* (JR.get-field f_swipeSeconds this) 1000.0))) (>= (JR.send _gesture jm_measure_1 "Length") (JR.get-field f_swipeDistance this))))))
        (when (and (equal? "DraggableSliderControl::DraggableSliderControl::IsBeingDragged" (JR.get-field f_type this)) (JR.send (JR.get-field f_state this) jm_hasViewControl_1 _layer))
            (begin
            (jreturn (JR.send (JR.get-field f_state this) jm_draggingControl_1 _layer))))
        (when (JR.startsWith (JR.get-field f_type this) "RectangleMovement::RectangleMovement::Is")
            (begin
            (jreturn (JR.send (JR.get-field f_rectanglePath _layer) jm_matches_1 (JR.substring (JR.get-field f_type this) (JR.i32 (+ (JR.lastIndexOf (JR.get-field f_type this) (char->integer #\:)) 1)))))))
        (when (and (JR.startsWith (JR.get-field f_type this) "Flash::Flash") (JR.endsWith (JR.get-field f_type this) "::IsFlashing"))
            (begin
            (set! _kind (JR.substring (JR.get-field f_type this) 7 (JR.lastIndexOf (JR.get-field f_type this) "::")))
            (jreturn (JR.send (JR.send (JR.get-field f_state this) jm_flash_4 _layer (JR.send this jm_p_1 1) _kind 0.1) jm_running_0))))
        (when (equal? (JR.get-field f_type this) "CurvedMovement::SpeedPathMovement::Speed")
            (begin
            (jreturn (JR.send this jm_matches_2 (JR.send (JR.get-field f_curves (JR.get-field f_state this)) jm_speed_1 _layer) 2))))
        (when (equal? (JR.get-field f_type this) "Player::PlayerBehavior::CanPutBomb")
            (begin
            (jreturn (JR.send this jm_canPutBomb_1 _layer))))
        (when (JR.send (JR.get-field f_behaviorExpressions this) jm_containsKey_1 (JR.get-field f_type this))
            (begin
            (set! _node (JR.send (JR.get-field f_behaviorExpressions this) jm_get_1 (JR.get-field f_type this)))
            (set! _args (JR.newArray JR.null (JR.i32 (+ (JR.length (JR.get-field f_parameters this)) 1))))
            (vector-set! _args 1 _layer)
            (vector-set! _args 2 (JR.send this jm_p_1 1))
            (set! _others (ArrayList.jnew_0))
            (begin
                (set! _p 2)
                (let/ec jbreak (let jloop () (when (< _p (JR.length (JR.get-field f_parameters this)))
                    (let/ec jcontinue
                (JR.send this jm_collect_2 (JR.send this jm_p_1 _p) _others)
                (vector-set! _args (JR.i32 (+ _p 1)) (if (JR.send _others jm_isEmpty_0) (JR.send this jm_s_1 _p) (JR.send _others jm_get_1 0))))
                    (set! _p (JR.i32 (+ _p 1))) (jloop)))))
            (JR.send _node jm_processExtensionParams_4 _args (JR.newTypedArray #\I 0 (JR.length _args)) (JR.newTypedArray #\J 0 (JR.length _args)) (JR.newTypedArray #\F 0.0 (JR.length _args)))
            (set! _result (JR.send _node jm_getReturnValue_0))
            (when (and (string? _result) (>= (JR.length (JR.get-field f_parameters this)) 4))
                (begin
                (jreturn (GDInstructionOperands.jm_compare_3 (JR.compareTo _result (JR.send this jm_s_1 3)) (JR.send this jm_p_1 2) 0))))
            (when (and (and (real? _result) (>= (JR.length (JR.get-field f_parameters this)) 4)) (or (or (or (equal? "=" (JR.send this jm_p_1 2)) (equal? "!=" (JR.send this jm_p_1 2))) (JR.startsWith (JR.send this jm_p_1 2) "<")) (JR.startsWith (JR.send this jm_p_1 2) ">")))
                (begin
                (jreturn (JR.send this jm_matches_2 (JR.toDouble _result) 2))))
            (jreturn (JR.equals #t _result))))
        (let ([jswitch (JR.get-field f_type this)]) (let/ec jbreak (letrec (
        [jcase1 (lambda () (void)
            (void) (jcase2))]
        [jcase2 (lambda () (void)
                (jreturn (JR.send (JR.get-field f_tweens (JR.get-field f_state this)) jm_finished_2 _layer (JR.send this jm_s_1 2))) (jcase3))]
        [jcase3 (lambda () (void)
                (jreturn (JR.send (JR.get-field f_tweens (JR.get-field f_state this)) jm_playing_2 _layer (JR.send this jm_s_1 2))) (jcase4))]
        [jcase4 (lambda () (void)
                (jreturn (JR.send this jm_matches_2 (JR.send (JR.get-field f_state this) jm_objectSeconds_2 _layer (JR.send this jm_s_1 1)) 2)) (jcase5))]
        [jcase5 (lambda () (void)
                (jreturn (JR.send this jm_matches_2 (JR.get-field f_animation _anyType) 2)) (jcase6))]
        [jcase6 (lambda () (void)
                (jreturn (JR.send this jm_matches_2 (JR.get-field f_opacity _anyType) 2)) (jcase7))]
        [jcase7 (lambda () (void)
            (void) (jcase8))]
        [jcase8 (lambda () (void)
                (when (or (not (is-a? _anyType (SoftJoystickInterface.jclassValue))) (not (JR.send (JR.get-field f_state this) jm_pointerDown_0)))
                    (begin
                    (jreturn #f)))
                (set! _stick _anyType)
                (when (not (JR.send (JR.get-field f_state this) jm_hasPointer_1 (JR.send _stick jm_getId_0)))
                    (begin
                    (jreturn #f)))
                (set! _stickX (JR.send _stick jm_StickForceX_0))
                (set! _stickY (JR.send _stick jm_StickForceY_0))
                (when (< (max (abs _stickX) (abs _stickY)) 0.1)
                    (begin
                    (jreturn #f)))
                (when (JR.endsWith (JR.get-field f_type this) "8Way")
                    (begin
                    (set! _vertical (if (> (abs _stickY) (* 0.4142 (abs _stickX))) (if (< _stickY 0.0) "Down" "Up") ""))
                    (set! _horizontal (if (> (abs _stickX) (* 0.4142 (abs _stickY))) (if (< _stickX 0.0) "Left" "Right") ""))
                    (jreturn (JR.send (JR.concat _vertical _horizontal) jm_equalsIgnoreCase_1 (JR.send this jm_s_1 1)))))
                (set! _pushed (if (> (abs _stickX) (abs _stickY)) (if (< _stickX 0.0) "Left" "Right") (if (< _stickY 0.0) "Down" "Up")))
                (jreturn (JR.equalsIgnoreCase _pushed (JR.send this jm_s_1 1))) (jcase9))]
        [jcase9 (lambda () (void)
                (jreturn (JR.send (JR.get-field f_topDown (JR.get-field f_state this)) jm_movingAround_3 _layer (JR.send this jm_n_1 2) (JR.send this jm_n_1 3))) (jcase10))]
        [jcase10 (lambda () (void)
                (jreturn (or (or (JR.send (JR.get-field f_topDown (JR.get-field f_state this)) jm_moving_1 _layer) (not (eq? (JR.send (JR.send (JR.send _layer jm_getVelocityProperties_0) jm_getVelocityXBasicDecimalP_0) jm_getUnscaled_0) 0))) (not (eq? (JR.send (JR.send (JR.send _layer jm_getVelocityProperties_0) jm_getVelocityYBasicDecimalP_0) jm_getUnscaled_0) 0)))) (jcase11))]
        [jcase11 (lambda () (void)
                (set! _distanceTargets (ArrayList.jnew_0))
                (JR.send this jm_collect_2 (JR.send this jm_p_1 1) _distanceTargets)
                (set! _limit (JR.send this jm_n_1 2))
                (let/ec jbreak (JR.forEach _distanceTargets (lambda (_otherLayer)
                        (let/ec jcontinue
                    (when (and (and (not (eq? _layer _otherLayer)) (not (JR.send _otherLayer jm_isDestroyed_0))) (< (hypot (JR.i32 (- (JR.send (JR.get-field f_gdObject _otherLayer) jm_CenterX_0) (JR.send _anyType jm_CenterX_0))) (JR.i32 (- (JR.send (JR.get-field f_gdObject _otherLayer) jm_CenterY_0) (JR.send _anyType jm_CenterY_0)))) _limit))
                        (begin
                        (jreturn #t)))))))
                (jreturn #f) (jcase12))]
        [jcase12 (lambda () (void)
            (void) (jcase13))]
        [jcase13 (lambda () (void)
                (jreturn (JR.send this jm_matches_2 (JR.i32 (- (JR.get-field f_zOrder _anyType) (JR.get-field f_placementDepthBase _anyType))) 1)) (jcase14))]
        [jcase14 (lambda () (void)
                (jreturn (JR.equals (JR.get-field f_file (JR.get-field f_tiledScene _layer)) (JR.send this jm_p_1 1))) (jcase15))]
        [jcase15 (lambda () (void)
                (jreturn (JR.equals (JR.get-field f_mode (JR.get-field f_tiledScene _layer)) (JR.send this jm_s_1 1))) (jcase16))]
        [jcase16 (lambda () (void)
                (jreturn (JR.send this jm_matches_2 (JR.get-field f_index (JR.get-field f_tiledScene _layer)) 1)) (jcase17))]
        [jcase17 (lambda () (void)
                (jreturn (JR.send this jm_matches_2 (JR.send (JR.send _layer jm_getIndexedAnimationInterface_0) jm_getFrame_0) 1)) (jcase18))]
        [jcase18 (lambda () (void)
                (jreturn (JR.send (JR.get-field f_paths (JR.get-field f_state this)) jm_movingAround_3 _layer (JR.send this jm_n_1 2) (JR.send this jm_n_1 3))) (jcase19))]
        [jcase19 (lambda () (void)
                (jreturn (JR.send this jm_matches_2 (JR.send (JR.get-field f_paths (JR.get-field f_state this)) jm_speed_1 _layer) 2)) (jcase20))]
        [jcase20 (lambda () (void)
                (jreturn (JR.send (JR.get-field f_state this) jm_enabled_2 _layer (JR.send this jm_p_1 1))) (jcase21))]
        [jcase21 (lambda () (void)
                (jreturn (or (JR.send (JR.get-field f_topDown (JR.get-field f_state this)) jm_moving_1 _layer) (and (JR.send (JR.get-field f_state this) jm_enabled_2 _layer (JR.send this jm_p_1 2)) (> (JR.send (JR.get-field f_navigation (JR.get-field f_state this)) jm_distanceSquared_1 _layer) 9)))) (jcase22))]
        [jcase22 (lambda () (void)
                (jreturn (JR.send (JR.get-field f_navigation (JR.get-field f_state this)) jm_reached_1 _layer)) (jcase23))]
        [jcase23 (lambda () (void)
                (jreturn (JR.send (JR.get-field f_navigation (JR.get-field f_state this)) jm_found_1 _layer)) (jcase24))]
        [jcase24 (lambda () (void)
                (jreturn (JR.send (JR.send (JR.get-field f_state this) jm_physics_0) jm_sleeping_1 _layer)) (jcase25))]
        [jcase25 (lambda () (void)
                (jreturn (JR.send (JR.send (JR.get-field f_state this) jm_physics_0) jm_firstJointBody_2 _layer (JR.castIntegral 'INT (JR.send this jm_n_1 2)))) (jcase26))]
        [jcase26 (lambda () (void)
                (jreturn (JR.send (JR.get-field f_paths (JR.get-field f_state this)) jm_found_1 _layer)) (jcase27))]
        [jcase27 (lambda () (void)
                (jreturn (JR.send this jm_matches_2 (JR.get-field f_scaleX _anyType) 2)) (jcase28))]
        [jcase28 (lambda () (void)
                (jreturn (JR.send this jm_matches_2 (JR.get-field f_scaleY _anyType) 2)) (jcase29))]
        [jcase29 (lambda () (void)
                (jreturn (JR.send this jm_matches_2 (JR.get-field f_width _anyType) 2)) (jcase30))]
        [jcase30 (lambda () (void)
                (jreturn (JR.send this jm_matches_2 (JR.get-field f_height _anyType) 2)) (jcase31))]
        [jcase31 (lambda () (void)
                (jreturn (JR.send this jm_matches_2 (JR.get-field f_scaleX _anyType) 1)) (jcase32))]
        [jcase32 (lambda () (void)
                (jreturn (JR.send this jm_matches_2 (JR.get-field f_wrap (JR.send _layer jm_textStyle_0)) 1)) (jcase33))]
        [jcase33 (lambda () (void)
                (begin
                    (when (not (JR.send (JR.get-field f_state this) jm_overPointer_3 _layer (JR.send (JR.get-field f_util this) jm_MouseX_0) (JR.send (JR.get-field f_util this) jm_MouseY_0)))
                        (begin
                        (jreturn (JR.send (JR.get-field f_video _anyType) jm_toggleRequested_1 #f))))
                    (when (JR.send (JR.get-field f_state this) jm_held_1 "Space")
                        (begin
                        (jreturn (JR.send (JR.get-field f_video _anyType) jm_toggleRequested_1 #t))))
                    (when (not (JR.send (JR.get-field f_state this) jm_pointerReleased_1 "Left"))
                        (begin
                        (jreturn (JR.send (JR.get-field f_video _anyType) jm_toggleRequested_1 #f))))
                    (set! _videoControls (ArrayList.jnew_0))
                    (JR.send this jm_collect_2 (JR.send this jm_p_1 1) _videoControls)
                    (let/ec jbreak (JR.forEach _videoControls (lambda (_button)
                            (let/ec jcontinue
                        (when (JR.send (JR.get-field f_state this) jm_clicked_1 _button)
                            (begin
                            (jreturn (JR.send (JR.get-field f_video _anyType) jm_toggleRequested_1 #t))))))))
                    (JR.send this jm_collect_2 (JR.send this jm_p_1 2) _videoControls)
                    (let/ec jbreak (JR.forEach _videoControls (lambda (_control)
                            (let/ec jcontinue
                        (when (JR.send (JR.get-field f_state this) jm_clicked_1 _control)
                            (begin
                            (jreturn (JR.send (JR.get-field f_video _anyType) jm_toggleRequested_1 #f))))))))
                    (jreturn (JR.send (JR.get-field f_video _anyType) jm_toggleRequested_1 (JR.send (JR.get-field f_state this) jm_clicked_1 _layer)))) (jcase34))]
        [jcase34 (lambda () (void)
                (jreturn (JR.send (JR.get-field f_video _anyType) jm_wasPlaying_0)) (jcase35))]
        [jcase35 (lambda () (void)
                (jreturn (not (JR.send (JR.get-field f_video _anyType) jm_wasPlaying_0))) (jcase36))]
        [jcase36 (lambda () (void)
                (jreturn (JR.send (JR.get-field f_video _anyType) jm_playing_0)) (jcase37))]
        [jcase37 (lambda () (void)
                (jreturn (not (JR.send (JR.get-field f_video _anyType) jm_playing_0))) (jcase38))]
        [jcase38 (lambda () (void)
                (jreturn (JR.send (JR.get-field f_video _anyType) jm_muted_0)) (jcase39))]
        [jcase39 (lambda () (void)
                (jreturn (JR.send (JR.get-field f_video _anyType) jm_looping_0)) (jcase40))]
        [jcase40 (lambda () (void)
                (jreturn (JR.send this jm_matches_2 (JR.send (JR.get-field f_video _anyType) jm_volume_0) 1)) (jcase41))]
        [jcase41 (lambda () (void)
                (jreturn (JR.send this jm_matches_2 (JR.send (JR.get-field f_video _anyType) jm_time_0) 1)) (jcase42))]
        [jcase42 (lambda () (void)
            (void) (jcase43))]
        [jcase43 (lambda () (void)
            (void) (jcase44))]
        [jcase44 (lambda () (void)
                (jreturn (JR.send this jm_matches_2 (JR.get-field f_opacity _anyType) 1)) (jcase45))]
        [jcase45 (lambda () (void)
                (jreturn (JR.send this jm_matches_2 (JR.send _anyType jm_X_0) 1)) (jcase46))]
        [jcase46 (lambda () (void)
                (jreturn (JR.send this jm_matches_2 (JR.send _anyType jm_Y_0) 1)) (jcase47))]
        [jcase47 (lambda () (void)
                (jreturn (JR.send this jm_matches_2 (JR.send (JR.get-field f_variables this) jm_count_2 _anyType (JR.send this jm_structurePath_1 (JR.send this jm_p_1 1))) 2)) (jcase48))]
        [jcase48 (lambda () (void)
                (set! _booleanPath (if (JR.contains (JR.send this jm_p_1 1) "[") (JR.send this jm_structurePath_1 (JR.send this jm_p_1 1)) (JR.send this jm_p_1 1)))
                (jreturn (eq? (and (JR.send (JR.get-field f_variables this) jm_has_2 _anyType _booleanPath) (JR.equals #t (JR.send (JR.get-field f_variables this) jm_get_2 _anyType _booleanPath))) (Boolean.jm_parseBoolean_1 (JR.send this jm_p_1 2)))) (jcase49))]
        [jcase49 (lambda () (void)
                (jreturn (eq? (JR.equals #t (JR.send (JR.get-field f_variables this) jm_get_2 _anyType (JR.send this jm_p_1 1))) (Boolean.jm_parseBoolean_1 (JR.send this jm_p_1 2)))) (jcase50))]
        [jcase50 (lambda () (void)
                (jreturn (JR.send (JR.send (JR.send _layer jm_getDimensionalBehavior_0) jm_getAnimationBehavior_0) jm_hasFocus_0)) (jcase51))]
        [jcase51 (lambda () (void)
            (void) (jcase52))]
        [jcase52 (lambda () (void)
                (jreturn (GDInstructionOperands.jm_compare_3 (JR.send (JR.send _layer jm_Text_0) jm_compareTo_1 (JR.send this jm_s_1 2)) (JR.send this jm_p_1 1) 0)) (jcase53))]
        [jcase53 (lambda () (void)
                (jreturn (GDInstructionOperands.jm_compare_3 (JR.send (JR.send _layer jm_Text_0) jm_compareTo_1 (JR.send this jm_s_1 3)) (JR.send this jm_p_1 2) 0)) (jcase54))]
        [jcase54 (lambda () (void)
                (when (or (JR.contains (JR.send this jm_p_1 3) ".Variable(") (string? (JR.send (JR.get-field f_variables this) jm_get_2 _anyType (JR.send this jm_p_1 1))))
                    (begin
                    (jreturn (JR.send this jm_matches_2 (JR.send this jm_numericVariable_2 _anyType (JR.send this jm_p_1 1)) 2)))) (jcase55))]
        [jcase55 (lambda () (void)
                (set! _objectNumber (JR.send (JR.get-field f_variables this) jm_get_2 _anyType (JR.send this jm_p_1 1)))
                (jreturn (JR.send this jm_matches_2 (if (real? _objectNumber) (JR.toDouble _objectNumber) 0) 2)) (jcase56))]
        [jcase56 (lambda () (void)
                (set! _value (if (JR.send (JR.get-field f_variables this) jm_has_2 _anyType (JR.send this jm_p_1 1)) (JR.toString (JR.send (JR.get-field f_variables this) jm_get_2 _anyType (JR.send this jm_p_1 1))) ""))
                (jreturn (GDInstructionOperands.jm_compare_3 (JR.compareTo _value (JR.send this jm_s_1 3)) (JR.send this jm_p_1 2) 0)) (jcase57))]
        [jcase57 (lambda () (void)
                (set! _effect (JR.send this jm_s_1 1))
                (jreturn (and (JR.send _anyType jm_hasEffect_1 _effect) (not (equal? "false" (JR.send (JR.send (JR.get-field f_state this) jm_effects_1 _layer) jm_get_1 _effect))))) (jcase58))]
        [jcase58 (lambda () (void)
                (jreturn (JR.send (JR.send _layer jm_control_0) jm_checked_0)) (jcase59))]
        [jcase59 (lambda () (void)
                (jreturn (and (JR.send (JR.get-field f_state this) jm_enabled_2 _layer "PanelSpriteSlider") (JR.send (JR.get-field f_state this) jm_pressing_1 _layer))) (jcase60))]
        [jcase60 (lambda () (void)
                (jreturn (> (JR.get-field f_chosen (JR.get-field f_selector _layer)) 0)) (jcase61))]
        [jcase61 (lambda () (void)
                (jreturn (JR.send this jm_matches_2 (JR.send (JR.get-field f_topDown (JR.get-field f_state this)) jm_velocity_2 _layer #t) 2)) (jcase62))]
        [jcase62 (lambda () (void)
                (jreturn (JR.send this jm_matches_2 (JR.send (JR.get-field f_topDown (JR.get-field f_state this)) jm_velocity_2 _layer #f) 2)) (jcase63))]
        [jcase63 (lambda () (void)
                (jreturn (JR.send _layer jm_isVisible_0)) (jcase64))]
        [jcase64 (lambda () (void)
                (jreturn (not (JR.send _layer jm_isVisible_0))) (jcase65))]
        [jcase65 (lambda () (void)
                (jreturn (and (and (eq? (JR.send (JR.send (JR.send _layer jm_getVelocityProperties_0) jm_getVelocityXBasicDecimalP_0) jm_getUnscaled_0) 0) (eq? (JR.send (JR.send (JR.send _layer jm_getVelocityProperties_0) jm_getVelocityYBasicDecimalP_0) jm_getUnscaled_0) 0)) (eq? (JR.send (JR.send (JR.send _layer jm_getVelocityProperties_0) jm_getVelocityZBasicDecimalP_0) jm_getUnscaled_0) 0))) (jcase66))]
        [jcase66 (lambda () (void)
                (jreturn (JR.send this jm_matches_2 (JR.get-field f_animation _anyType) 1)) (jcase67))]
        [jcase67 (lambda () (void)
                (jreturn (JR.send (JR.get-field f_platforms (JR.get-field f_state this)) jm_canJump_1 _layer)) (jcase68))]
        [jcase68 (lambda () (void)
                (jreturn (JR.send (JR.get-field f_platforms (JR.get-field f_state this)) jm_jumping_1 _layer)) (jcase69))]
        [jcase69 (lambda () (void)
                (jreturn (JR.send (JR.send (JR.get-field f_gdObject _layer) jm_turret_1 (JR.send this jm_p_1 1)) jm_moving_0)) (jcase70))]
        [jcase70 (lambda () (void)
                (jreturn (JR.send (JR.get-field f_platforms (JR.get-field f_state this)) jm_moving_1 _layer)) (jcase71))]
        [jcase71 (lambda () (void)
                (jreturn (JR.send (JR.get-field f_platforms (JR.get-field f_state this)) jm_movingEvenALittle_1 _layer)) (jcase72))]
        [jcase72 (lambda () (void)
                (jreturn (JR.send (JR.get-field f_platforms (JR.get-field f_state this)) jm_falling_1 _layer)) (jcase73))]
        [jcase73 (lambda () (void)
                (jreturn (JR.send (JR.get-field f_platforms (JR.get-field f_state this)) jm_onLadder_1 _layer)) (jcase74))]
        [jcase74 (lambda () (void)
                (jreturn (JR.send (JR.get-field f_platforms (JR.get-field f_state this)) jm_grounded_1 _layer)) (jcase75))]
        [jcase75 (lambda () (void)
            (void) (jcase76))]
        [jcase76 (lambda () (void)
                (jreturn (JR.send (JR.get-field f_state this) jm_clicked_1 _layer)) (jcase77))]
        [jcase77 (lambda () (void)
                (jreturn (JR.send (JR.get-field f_state this) jm_objectTimerPaused_2 _layer (JR.send this jm_s_1 1))) (jcase78))]
        [jcase78 (lambda () (void)
                (jreturn (JR.send (JR.get-field f_state this) jm_objectTimerReached_3 _layer (JR.send this jm_s_1 1) (JR.send this jm_n_1 2))) (jcase79))]
        [jcase79 (lambda () (void)
                (jreturn (JR.send (JR.get-field f_state this) jm_hovered_3 _layer (JR.send (JR.get-field f_util this) jm_MouseX_0) (JR.send (JR.get-field f_util this) jm_MouseY_0))) (jcase80))]
        [jcase80 (lambda () (void)
            (void) (jcase81))]
        [jcase81 (lambda () (void)
                (jreturn (JR.send (JR.get-field f_state this) jm_pressing_1 _layer)) (jcase82))]
        [jcase82 (lambda () (void)
                (jreturn (< (JR.get-field f_scaleX _anyType) 0.0)) (jcase83))]
        [jcase83 (lambda () (void)
                (jreturn (< (JR.get-field f_scaleY _anyType) 0.0)) (jcase84))]
        [jcase84 (lambda () (void)
                (jreturn (and (and (= (JR.send (JR.get-field f_eventForces (JR.get-field f_state this)) jm_speed_1 _layer) 0.0) (= (JR.send _layer jm_isMovingX_0) 0)) (= (JR.send _layer jm_isMovingY_0) 0))) (jcase85))]
        [jcase85 (lambda () (void)
                (jreturn (JR.send (JR.get-field f_state this) jm_dragging_2 _layer (JR.send this jm_p_1 1))) (jcase86))]
        [jcase86 (lambda () (void)
                (jreturn (JR.send (JR.get-field f_state this) jm_dragCancelled_1 _layer)) (jcase87))]
        [jcase87 (lambda () (void)
                (jreturn (JR.send (JR.get-field f_state this) jm_dropped_1 _layer)) (jcase88))]
        [jcase88 (lambda () (void)
                (jreturn (JR.send (JR.send (JR.get-field f_state this) jm_physics_0) jm_stationary_1 _layer)) (jcase89))]
        [jcase89 (lambda () (void)
                (jreturn (JR.send this jm_matches_2 (hypot (JR.send (JR.send (JR.get-field f_state this) jm_physics_0) jm_velocity_2 _layer #t) (JR.send (JR.send (JR.get-field f_state this) jm_physics_0) jm_velocity_2 _layer #f)) 2)) (jcase90))]
        [jcase90 (lambda () (void)
            (void) (jcase91))]
        [jcase91 (lambda () (void)
                (set! _colliders (ArrayList.jnew_0))
                (JR.send this jm_collect_2 (JR.send this jm_p_1 2) _colliders)
                (jreturn (JR.send (JR.send (JR.get-field f_state this) jm_physics_0) jm_touching_3 _layer _colliders (equal? "Physics2::CollisionStarted" (JR.get-field f_type this)))) (jcase92))]
        [jcase92 (lambda () (void)
                (jreturn (JR.send (JR.get-field f_platforms (JR.get-field f_state this)) jm_contains_3 _layer (JR.castIntegral 'INT (JR.round JR.d2i (+ (JR.send this jm_n_1 1) (* (JR.get-field f_originX this) (abs (JR.get-field f_scaleX _anyType)))))) (JR.castIntegral 'INT (JR.round JR.d2i (+ (JR.send this jm_n_1 2) (* (JR.get-field f_originY this) (abs (JR.get-field f_scaleY _anyType)))))))) (jcase93))]
        [jcase93 (lambda () (void)
                (jreturn (GDInstructionOperands.jm_compare_3 (JR.get-field f_animationMixingDuration _anyType) (JR.send this jm_p_1 1) (JR.f32 (JR.send this jm_n_1 2)))) (jcase94))]
        [jcase94 (lambda () (void)
                (jreturn (GDInstructionOperands.jm_compare_3 (JR.send (JR.send _anyType jm_getAnimationFromIndex_1 (JR.get-field f_animation _anyType)) jm_compareTo_1 (JR.send this jm_s_1 3)) (JR.send this jm_p_1 2) 0)) (jcase95))]
        [jcase95 (lambda () (void)
                (jreturn (equal? (JR.send this jm_s_1 1) (JR.send _anyType jm_getAnimationFromIndex_1 (JR.get-field f_animation _anyType)))) (jcase96))]
        [jcase96 (lambda () (void)
            (void) (jcase97))]
        [jcase97 (lambda () (void)
                (jreturn (JR.send (JR.get-field f_state this) jm_hovered_3 _layer (JR.send (JR.get-field f_util this) jm_MouseX_0) (JR.send (JR.get-field f_util this) jm_MouseY_0))) (jcase98))]
        [jcase98 (lambda () (void)
                (jreturn (or (JR.send _layer jm_singleFrameEnded_0) (JR.send _layer jm_hasAnimationEnded_0))) (jcase99))]
        [jcase99 (lambda () (void)
            (void) (jcase100))]
        [jcase100 (lambda () (void)
                (jreturn (JR.send _layer jm_hasAnimationEnded_0)) (jcase101))]
        [jcase101 (lambda () (void)
            (void) (jcase102))]
        [jcase102 (lambda () (void)
                (set! _vx (JR.send (JR.send (JR.send _layer jm_getVelocityProperties_0) jm_getVelocityXBasicDecimalP_0) jm_getUnscaled_0))
                (set! _vy (JR.send (JR.send (JR.send _layer jm_getVelocityProperties_0) jm_getVelocityYBasicDecimalP_0) jm_getUnscaled_0))
                (set! _angle (if (> (JR.send (JR.get-field f_eventForces (JR.get-field f_state this)) jm_speed_1 _layer) 0.0) (JR.send (JR.get-field f_eventForces (JR.get-field f_state this)) jm_angle_1 _layer) (toDegrees (atan2 _vy _vx))))
                (when (equal? "AngleOfDisplacement" (JR.get-field f_type this))
                    (begin
                    (jreturn (< (abs (- (JR.send this jm_n_1 1) (if (< _angle 0.0) (+ _angle 360.0) _angle))) (/ (JR.send this jm_n_1 2) 2.0)))))
                (jreturn (GDInstruction.jm_around_3 _angle (JR.send this jm_n_1 1) (JR.send this jm_n_1 2))) (jcase103))]
        [jcase103 (lambda () (void)
                (jreturn (JR.send this jm_matches_2 (GDInstructionOperands.jm_property_2 _anyType (JR.get-field f_type this)) 1)))]) (cond
        [(or (equal? jswitch "Tween::Exists")) (jcase1)]
        [(or (equal? jswitch "Tween::HasFinished")) (jcase2)]
        [(or (equal? jswitch "Tween::IsPlaying")) (jcase3)]
        [(or (equal? jswitch "CompareObjectTimer")) (jcase4)]
        [(or (equal? jswitch "AnimatableCapability::AnimatableBehavior::Index")) (jcase5)]
        [(or (equal? jswitch "OpacityCapability::OpacityBehavior::Value")) (jcase6)]
        [(or (equal? jswitch "SpriteMultitouchJoystick::SpriteMultitouchJoystick::IsDirectionPushed4Way")) (jcase7)]
        [(or (equal? jswitch "SpriteMultitouchJoystick::SpriteMultitouchJoystick::IsDirectionPushed8Way")) (jcase8)]
        [(or (equal? jswitch "TopDownMovementBehavior::TopDownMovementBehavior::IsMovementAngleAround")) (jcase9)]
        [(or (equal? jswitch "TopDownMovementBehavior::IsMoving")) (jcase10)]
        [(or (equal? jswitch "Distance")) (jcase11)]
        [(or (equal? jswitch "ZOrder")) (jcase12)]
        [(or (equal? jswitch "Plan")) (jcase13)]
        [(or (equal? jswitch "TileMap::TilemapJsonFile")) (jcase14)]
        [(or (equal? jswitch "TileMap::DisplayMode")) (jcase15)]
        [(or (equal? jswitch "TileMap::LayerIndex")) (jcase16)]
        [(or (equal? jswitch "Sprite")) (jcase17)]
        [(or (equal? jswitch "PathfindingBehavior::PathfindingBehavior::MovementAngleIsAround")) (jcase18)]
        [(or (equal? jswitch "PathfindingBehavior::Speed")) (jcase19)]
        [(or (equal? jswitch "BehaviorActivated")) (jcase20)]
        [(or (equal? jswitch "CharacterMovement::IsMoving")) (jcase21)]
        [(or (equal? jswitch "NavMeshPathfinding::DestinationReached")) (jcase22)]
        [(or (equal? jswitch "NavMeshPathfinding::PathFound")) (jcase23)]
        [(or (equal? jswitch "Physics2::IsSleeping")) (jcase24)]
        [(or (equal? jswitch "Physics2::JointFirstObject")) (jcase25)]
        [(or (equal? jswitch "PathfindingBehavior::PathFound")) (jcase26)]
        [(or (equal? jswitch "ScalableCapability::ScalableBehavior::X")) (jcase27)]
        [(or (equal? jswitch "ScalableCapability::ScalableBehavior::Y")) (jcase28)]
        [(or (equal? jswitch "ResizableCapability::ResizableBehavior::Width")) (jcase29)]
        [(or (equal? jswitch "ResizableCapability::ResizableBehavior::Height")) (jcase30)]
        [(or (equal? jswitch "ScaleWidth")) (jcase31)]
        [(or (equal? jswitch "BBText::IsWrappingWidth")) (jcase32)]
        [(or (equal? jswitch "Video::ToggleRequested")) (jcase33)]
        [(or (equal? jswitch "Video::WasPlaying")) (jcase34)]
        [(or (equal? jswitch "Video::WasPaused")) (jcase35)]
        [(or (equal? jswitch "Video::Play")) (jcase36)]
        [(or (equal? jswitch "Video::Pause")) (jcase37)]
        [(or (equal? jswitch "Video::Mute")) (jcase38)]
        [(or (equal? jswitch "Video::Loop")) (jcase39)]
        [(or (equal? jswitch "Video::Volume")) (jcase40)]
        [(or (equal? jswitch "Video::CurrentTime")) (jcase41)]
        [(or (equal? jswitch "Opacity")) (jcase42)]
        [(or (equal? jswitch "CompareOpacity")) (jcase43)]
        [(or (equal? jswitch "TextObject::Opacity")) (jcase44)]
        [(or (equal? jswitch "PosX")) (jcase45)]
        [(or (equal? jswitch "PosY")) (jcase46)]
        [(or (equal? jswitch "ObjectVariableChildCount")) (jcase47)]
        [(or (equal? jswitch "BooleanObjectVariable")) (jcase48)]
        [(or (equal? jswitch "ObjectVariableAsBoolean")) (jcase49)]
        [(or (equal? jswitch "TextInput::TextInputObject::Focused")) (jcase50)]
        [(or (equal? jswitch "CompareObjectText")) (jcase51)]
        [(or (equal? jswitch "TextInput::TextInputObject::Text")) (jcase52)]
        [(or (equal? jswitch "TextContainerCapability::TextContainerBehavior::Value")) (jcase53)]
        [(or (equal? jswitch "VarObjet")) (jcase54)]
        [(or (equal? jswitch "NumberObjectVariable")) (jcase55)]
        [(or (equal? jswitch "StringObjectVariable")) (jcase56)]
        [(or (equal? jswitch "IsEffectEnabled")) (jcase57)]
        [(or (equal? jswitch "Checkbox::Checkbox::IsChecked")) (jcase58)]
        [(or (equal? jswitch "PanelSpriteSlider::PanelSpriteSlider::IsBeingDragged")) (jcase59)]
        [(or (equal? jswitch "LevelSelector::LevelSelector::IsAnyLevelChosen")) (jcase60)]
        [(or (equal? jswitch "TopDownMovementBehavior::XVelocity")) (jcase61)]
        [(or (equal? jswitch "TopDownMovementBehavior::YVelocity")) (jcase62)]
        [(or (equal? jswitch "Visible")) (jcase63)]
        [(or (equal? jswitch "Invisible")) (jcase64)]
        [(or (equal? jswitch "Arret")) (jcase65)]
        [(or (equal? jswitch "Animation")) (jcase66)]
        [(or (equal? jswitch "PlatformBehavior::CanJump")) (jcase67)]
        [(or (equal? jswitch "PlatformBehavior::IsJumping")) (jcase68)]
        [(or (equal? jswitch "Turret::Turret::IsMoving")) (jcase69)]
        [(or (equal? jswitch "PlatformBehavior::IsMoving")) (jcase70)]
        [(or (equal? jswitch "PlatformBehavior::PlatformerObjectBehavior::IsMovingEvenALittle")) (jcase71)]
        [(or (equal? jswitch "PlatformBehavior::IsFalling")) (jcase72)]
        [(or (equal? jswitch "PlatformBehavior::IsOnLadder")) (jcase73)]
        [(or (equal? jswitch "PlatformBehavior::IsOnFloor")) (jcase74)]
        [(or (equal? jswitch "PanelSpriteButton::PanelSpriteButton::IsClicked")) (jcase75)]
        [(or (equal? jswitch "ButtonStates::ButtonFSM::IsClicked")) (jcase76)]
        [(or (equal? jswitch "ObjectTimerPaused")) (jcase77)]
        [(or (equal? jswitch "ObjectTimer")) (jcase78)]
        [(or (equal? jswitch "ButtonStates::ButtonFSM::IsHovered")) (jcase79)]
        [(or (equal? jswitch "PanelSpriteButton::PanelSpriteButton::IsPressed")) (jcase80)]
        [(or (equal? jswitch "ButtonStates::ButtonFSM::IsPressed")) (jcase81)]
        [(or (equal? jswitch "FlippableCapability::FlippableBehavior::FlippedX")) (jcase82)]
        [(or (equal? jswitch "FlippableCapability::FlippableBehavior::FlippedY")) (jcase83)]
        [(or (equal? jswitch "HasNoForces")) (jcase84)]
        [(or (equal? jswitch "DraggableBehavior::Dragged")) (jcase85)]
        [(or (equal? jswitch "CancellableDraggable::CancellableDraggable::DraggingIsCancelled")) (jcase86)]
        [(or (equal? jswitch "DraggableBehavior::Dropped")) (jcase87)]
        [(or (equal? jswitch "Physics2::IsStatic")) (jcase88)]
        [(or (equal? jswitch "Physics2::LinearVelocityLength")) (jcase89)]
        [(or (equal? jswitch "Physics2::CollisionStarted")) (jcase90)]
        [(or (equal? jswitch "Physics2::Collision")) (jcase91)]
        [(or (equal? jswitch "CollisionPoint")) (jcase92)]
        [(or (equal? jswitch "SpineObject::SpineObject::Animation")) (jcase93)]
        [(or (equal? jswitch "AnimatableCapability::AnimatableBehavior::Name")) (jcase94)]
        [(or (equal? jswitch "AnimationName")) (jcase95)]
        [(or (equal? jswitch "SourisSurObjet")) (jcase96)]
        [(or (equal? jswitch "IsCursorOnObject")) (jcase97)]
        [(or (equal? jswitch "AnimatableCapability::AnimatableBehavior::HasAnimationEnded")) (jcase98)]
        [(or (equal? jswitch "AnimationEnded")) (jcase99)]
        [(or (equal? jswitch "AnimationEnded2")) (jcase100)]
        [(or (equal? jswitch "AngleOfDisplacement")) (jcase101)]
        [(or (equal? jswitch "IsTotalForceAngleAround")) (jcase102)] [else (jcase103)])))))))
    (define/public (jm_centerPosition_3 _position _size _op)
    (let ([_center JR.null][_value JR.null])
      (let/ec jreturn
        (set! _center (+ (JR.toDouble _position) (* (JR.toDouble _size) 0.5)))
        (set! _value (JR.send this jm_n_1 (JR.i32 (+ _op 1))))
        (let ([jswitch (JR.send this jm_p_1 _op)]) (let/ec jbreak (letrec (
        [jcase1 (lambda () (void)
                (jreturn (JR.i32 (+ _position (JR.castIntegral 'INT _value)))) (jcase2))]
        [jcase2 (lambda () (void)
                (jreturn (JR.i32 (- _position (JR.castIntegral 'INT _value)))) (jcase3))]
        [jcase3 (lambda () (void)
                (jreturn (JR.castIntegral 'INT (- (* _center _value) (* (JR.toDouble _size) 0.5)))) (jcase4))]
        [jcase4 (lambda () (void)
                (jreturn (if (= _value 0.0) _position (JR.castIntegral 'INT (- (JR.fdiv _center _value) (* (JR.toDouble _size) 0.5))))) (jcase5))]
        [jcase5 (lambda () (void)
                (jreturn (JR.castIntegral 'INT (- _value (* (JR.toDouble _size) 0.5)))))]) (cond
        [(or (equal? jswitch "+")) (jcase1)]
        [(or (equal? jswitch "-")) (jcase2)]
        [(or (equal? jswitch "*")) (jcase3)]
        [(or (equal? jswitch "/")) (jcase4)] [else (jcase5)])))))))
    (define/public (jm_reflect_1 _factory)
    (let ([_surface JR.null][_source JR.null][_copies JR.null][_target JR.null][_x JR.null][_y JR.null][_mirror JR.null])
      (let/ec jreturn
        (JR.send this jm_collect_2 (JR.send this jm_p_1 5) (JR.get-field f_selection this))
        (when (JR.send (JR.get-field f_selection this) jm_isEmpty_0)
            (begin
            (jreturn #f)))
        (set! _surface (JR.send (JR.send (JR.get-field f_selection this) jm_get_1 0) jm_getYP_0))
        (JR.send this jm_collect_2 (JR.send this jm_p_1 2) (JR.get-field f_selection this))
        (begin
            (JR.set-field! f_selected this 0)
            (let/ec jbreak (let jloop () (when (< (JR.get-field f_selected this) (JR.send (JR.get-field f_selection this) jm_size_0))
                (let/ec jcontinue
            (set! _source (JR.send (JR.get-field f_selection this) jm_get_1 (JR.get-field f_selected this)))
            (when (JR.send _source jm_isDestroyed_0)
                (begin
                (jcontinue (void))))
            (when (not (JR.send (JR.get-field f_reflections (JR.get-field f_state this)) jm_containsKey_1 _source))
                (begin
                (JR.send (JR.get-field f_reflections (JR.get-field f_state this)) jm_put_2 _source (HashMap.jnew_0))))
            (set! _copies (JR.send (JR.get-field f_reflections (JR.get-field f_state this)) jm_get_1 _source))
            (set! _target (JR.send this jm_p_1 1))
            (set! _x (JR.send _source jm_getXP_0))
            (set! _y (JR.i32 (+ (JR.i32 (- (JR.i32 (- (JR.i32 (* 2 _surface)) (JR.send _source jm_getYP_0))) (JR.get-field f_height (JR.get-field f_gdObject _source)))) (JR.castIntegral 'INT (JR.send this jm_n_1 3)))))
            (when (or (not (JR.send _copies jm_containsKey_1 _target)) (JR.send (JR.send _copies jm_get_1 _target) jm_isDestroyed_0))
                (begin
                (JR.send _copies jm_put_2 _target (JR.send _factory jm_create_4 (JR.get-field f_state this) _x _y (JR.send this jm_s_1 7)))))
            (set! _mirror (JR.send _copies jm_get_1 _target))
            (when (or (equal? "yes" (JR.send this jm_p_1 8)) (equal? "true" (JR.send this jm_p_1 8)))
                (begin
                (JR.send _mirror jm_setDestroyed_1 #t)
                (JR.send _copies jm_remove_1 _target)
                (jcontinue (void))))
            (JR.send _mirror jm_setVisible_1 (and (JR.send _source jm_isVisible_0) (>= (JR.toDouble _y) (+ (JR.toDouble (JR.send _source jm_getYP_0)) (JR.send this jm_n_1 9)))))
            (JR.send _mirror jm_reflect_4 _source _x _y (JR.castIntegral 'INT (JR.send this jm_n_1 4))))
                (JR.update! (JR.get-field f_selected this) jold (JR.i32 (+ jold 1))) (jloop)))))
        (jreturn #t))))
    (define/public (jm_bounce_1 _layer)
    (let ([_obstacles JR.null][_shift JR.null][_horizontal JR.null][_sign JR.null][_value JR.null][_contact JR.null][_dx JR.null][_dy JR.null][_x JR.null][_y JR.null][_obstacle JR.null])
      (let/ec jreturn
        (set! _obstacles (ArrayList.jnew_0))
        (JR.send this jm_collect_2 (JR.send this jm_p_1 2) _obstacles)
        (let/ec jbreak (JR.forEach _obstacles (lambda (_obstacle)
                (let/ec jcontinue
            (when (or (eq? _obstacle _layer) (JR.send _obstacle jm_isDestroyed_0))
                (begin
                (jcontinue (void))))
            (when (not (eq? (JR.get-field f_field _obstacle) (GDMarchingField.jstatic_EMPTY)))
                (begin
                (set! _shift (JR.newTypedArray #\D 0.0 2))
                (when (not (GDInstruction.jm_fieldContact_3 (JR.get-field f_field _obstacle) _layer _shift))
                    (begin
                    (jcontinue (void))))
                (set! _horizontal (not (= (vector-ref _shift 0) 0.0)))
                (set! _sign (if (< (if _horizontal (vector-ref _shift 0) (vector-ref _shift 1)) 0.0) (JR.i32 (- 1)) 1))
                (if _horizontal
                    (begin
                    (set! _value (JR.send (JR.send (JR.send _layer jm_getVelocityProperties_0) jm_getVelocityXBasicDecimalP_0) jm_getUnscaled_0))
                    (JR.send (JR.send (JR.send _layer jm_getVelocityProperties_0) jm_getVelocityXBasicDecimalP_0) jm_setint_1 (JR.i32 (* _sign (JR.castIntegral 'INT (JR.i64 (abs _value)))))))
                    (begin
                    (set! _value (JR.send (JR.send (JR.send _layer jm_getVelocityProperties_0) jm_getVelocityYBasicDecimalP_0) jm_getUnscaled_0))
                    (JR.send (JR.send (JR.send _layer jm_getVelocityProperties_0) jm_getVelocityYBasicDecimalP_0) jm_setint_1 (JR.i32 (* _sign (JR.castIntegral 'INT (JR.i64 (abs _value))))))))
                (JR.send (JR.get-field f_eventForces (JR.get-field f_state this)) jm_reflect_3 _layer _horizontal _sign)
                (JR.send _layer jm_setPosition_3 (JR.i32 (+ (JR.send _layer jm_getXP_0) (JR.castIntegral 'INT (vector-ref _shift 0)))) (JR.i32 (+ (JR.send _layer jm_getYP_0) (JR.castIntegral 'INT (vector-ref _shift 1)))) (JR.send _layer jm_getZP_0))
                (JR.set-field! f_forceAngle (JR.get-field f_gdObject _layer) (JR.send _layer jm_linearVelocityAngle_0))
                (JR.send _layer jm_updateGDObject_1 0)
                (jbreak (void))))
            (when (and (and (and (JR.get-field f_orbitSurface (JR.get-field f_gdObject _obstacle)) (= (JR.send (JR.get-field f_gdObject _layer) jm_Angle_0) 0)) (> (JR.send (JR.get-field f_eventForces (JR.get-field f_state this)) jm_speed_1 _layer) 0.0)) (equal? (JR.get-field f_type this) "Bounce::Bounce::BounceOff"))
                (begin
                (set! _contact (JR.newTypedArray #\D 0.0 3))
                (when (not (GDInstruction.jm_orbitContact_3 (JR.get-field f_gdObject _obstacle) (JR.get-field f_gdObject _layer) _contact))
                    (begin
                    (jcontinue (void))))
                (JR.send (JR.get-field f_eventForces (JR.get-field f_state this)) jm_reflectNormal_3 _layer (vector-ref _contact 0) (vector-ref _contact 1))
                (JR.send _layer jm_setPosition_3 (JR.i32 (+ (JR.send _layer jm_getXP_0) (JR.castIntegral 'INT (JR.round JR.d2l (* (vector-ref _contact 0) (vector-ref _contact 2)))))) (JR.i32 (+ (JR.send _layer jm_getYP_0) (JR.castIntegral 'INT (JR.round JR.d2l (* (vector-ref _contact 1) (vector-ref _contact 2)))))) (JR.send _layer jm_getZP_0))
                (JR.send _layer jm_updateGDObject_1 0)
                (jbreak (void))))
            (set! _dx (JR.i32 (- (min (JR.send _layer jm_getX2_0) (JR.send _obstacle jm_getX2_0)) (max (JR.send _layer jm_getXP_0) (JR.send _obstacle jm_getXP_0)))))
            (set! _dy (JR.i32 (- (min (JR.send _layer jm_getY2_0) (JR.send _obstacle jm_getY2_0)) (max (JR.send _layer jm_getYP_0) (JR.send _obstacle jm_getYP_0)))))
            (when (or (< _dx 0) (< _dy 0))
                (begin
                (jcontinue (void))))
            (set! _horizontal (or (JR.endsWith (JR.get-field f_type this) "Horizontally") (and (not (JR.endsWith (JR.get-field f_type this) "Vertically")) (< _dx _dy))))
            (set! _x (JR.send _layer jm_getXP_0))
            (set! _y (JR.send _layer jm_getYP_0))
            (if _horizontal
                (begin
                (set! _sign (if (< (JR.i32 (+ _x (JR.send _layer jm_getX2_0))) (JR.i32 (+ (JR.send _obstacle jm_getXP_0) (JR.send _obstacle jm_getX2_0)))) (JR.i32 (- 1)) 1))
                (set! _value (JR.send (JR.send (JR.send _layer jm_getVelocityProperties_0) jm_getVelocityXBasicDecimalP_0) jm_getUnscaled_0))
                (JR.send (JR.send (JR.send _layer jm_getVelocityProperties_0) jm_getVelocityXBasicDecimalP_0) jm_setint_1 (JR.i32 (* _sign (JR.castIntegral 'INT (JR.i64 (abs _value))))))
                (JR.send (JR.get-field f_eventForces (JR.get-field f_state this)) jm_reflect_3 _layer #t _sign)
                (JR.send _layer jm_setPosition_3 (JR.i32 (+ _x (JR.i32 (* _sign (JR.i32 (+ _dx 1)))))) _y (JR.send _layer jm_getZP_0)))
                (begin
                (set! _sign (if (< (JR.i32 (+ _y (JR.send _layer jm_getY2_0))) (JR.i32 (+ (JR.send _obstacle jm_getYP_0) (JR.send _obstacle jm_getY2_0)))) (JR.i32 (- 1)) 1))
                (set! _value (JR.send (JR.send (JR.send _layer jm_getVelocityProperties_0) jm_getVelocityYBasicDecimalP_0) jm_getUnscaled_0))
                (JR.send (JR.send (JR.send _layer jm_getVelocityProperties_0) jm_getVelocityYBasicDecimalP_0) jm_setint_1 (JR.i32 (* _sign (JR.castIntegral 'INT (JR.i64 (abs _value))))))
                (JR.send (JR.get-field f_eventForces (JR.get-field f_state this)) jm_reflect_3 _layer #f _sign)
                (JR.send _layer jm_setPosition_3 _x (JR.i32 (+ _y (JR.i32 (* _sign (JR.i32 (+ _dy 1)))))) (JR.send _layer jm_getZP_0))))
            (JR.set-field! f_forceAngle (JR.get-field f_gdObject _layer) (JR.send _layer jm_linearVelocityAngle_0))
            (JR.send _layer jm_updateGDObject_1 0)
            (jbreak (void)))))))))
    (define/public (jm_speedValue_2 _current _operator)
    (let ([_operand JR.null])
      (let/ec jreturn
        (set! _operand (JR.send this jm_n_1 (JR.i32 (+ _operator 1))))
        (let ([jswitch (JR.send this jm_p_1 _operator)]) (let/ec jbreak (letrec (
        [jcase1 (lambda () (void)
                (jreturn (+ _current _operand)) (jcase2))]
        [jcase2 (lambda () (void)
                (jreturn (- _current _operand)) (jcase3))]
        [jcase3 (lambda () (void)
                (jreturn (* _current _operand)) (jcase4))]
        [jcase4 (lambda () (void)
                (jreturn (if (= _operand 0.0) _current (JR.fdiv _current _operand))) (jcase5))]
        [jcase5 (lambda () (void)
                (jreturn _operand))]) (cond
        [(or (equal? jswitch "+")) (jcase1)]
        [(or (equal? jswitch "-")) (jcase2)]
        [(or (equal? jswitch "*")) (jcase3)]
        [(or (equal? jswitch "/")) (jcase4)] [else (jcase5)])))))))
    (define/public (jm_spawn_3 _index _picked _target)
    (let ()
      (let/ec jreturn
        (vector-set! (JR.get-field f_spawnTarget this) 0 _target)
        (jreturn (JR.send this jm_execute_2 _index _picked)))))
    (define/public (jm_change_1 _layer)
    (let ([_surface JR.null][_x JR.null][_y JR.null][_start JR.null][_priorX JR.null][_priorY JR.null][_centerX JR.null][_centerY JR.null][_kind JR.null][_flash JR.null][_opacity JR.null][_priorId JR.null][_playerId JR.null][_sources JR.null][_height JR.null][_lower JR.null][_upper JR.null][_source JR.null][_additions JR.null][_stack JR.null][_addition JR.null][_removals JR.null][_cards JR.null][_otherIndex JR.null][_card JR.null][_i JR.null][_owner JR.null][_legacyFlip JR.null][_flip JR.null][_fields JR.null][_operation JR.null][_field JR.null][_path JR.null][_cursorX JR.null][_cursorY JR.null][_diskX JR.null][_diskY JR.null][_cellWidth JR.null][_cellHeight JR.null][_offsetX JR.null][_offsetY JR.null][_outline JR.null][_outlines JR.null][_rectangles JR.null][_ox JR.null][_oy JR.null][_absolute JR.null][_shiftX JR.null][_shiftY JR.null][_painter JR.null][_drawing JR.null][_originX JR.null][_originY JR.null][_circle JR.null][_rgb JR.null][_jointId JR.null][_partners JR.null][_output JR.null][_handle JR.null][_joint JR.null][_physics JR.null][_velocityX JR.null][_v JR.null][_radians JR.null][_velocity JR.null][_forceAngleRadians JR.null][_magnitude JR.null][_enabled JR.null][_id JR.null][_speedSetting JR.null][_motionSetting JR.null][_duration JR.null][_animationOperand JR.null][_oldAnimation JR.null][_change JR.null][_nextAnimation JR.null][_nameIndex JR.null][_jumpPainters JR.null][_jumpPainter JR.null][_destination JR.null][_anyType JR.null][_offset JR.null][_logical JR.null][_nextX JR.null][_nextY JR.null][_horizontal JR.null][_current JR.null][_operand JR.null][_result JR.null][_number JR.null][_priorNumber JR.null][_updated JR.null][_scaleValue JR.null][_starPath JR.null][_stars JR.null][_operandZ JR.null][_hitArgs JR.null][_healthArgs JR.null][_centers JR.null][_pivot JR.null][_radius JR.null][_bearing JR.null][_magnets JR.null][_magnet JR.null][_magneticX JR.null][_magneticY JR.null][_separation JR.null][_speed JR.null][_destinations JR.null][_target JR.null][_heading JR.null][_forceX JR.null][_forceY JR.null][_walking JR.null][_navigating JR.null][_fromAngle JR.null][_angleDistance JR.null][_turnLimit JR.null][_barriers JR.null][_barrier JR.null][_aimX JR.null][_aimY JR.null][_targetHeading JR.null][_dx JR.null][_dy JR.null][_limit JR.null][_rotation JR.null][_angle JR.null][_setting JR.null][_inputValue JR.null][_maximum JR.null][_tint JR.null][_changeWidth JR.null][_dimension JR.null][_operatorIndex JR.null][_value JR.null][_scale JR.null][_delta JR.null][_previous JR.null][_prefix JR.null][_milliseconds JR.null][_bases JR.null][_base JR.null][_candidate JR.null][_effect JR.null][_effects JR.null])
      (let/ec jreturn
        (when (and (not (eq? (JR.get-field f_strokeSurface _layer) (GDStrokeSurface.jstatic_EMPTY))) (JR.startsWith (JR.get-field f_type this) "PrimitiveDrawing::"))
            (begin
            (set! _surface (JR.get-field f_strokeSurface _layer))
            (let ([jswitch (JR.get-field f_type this)]) (let/ec jbreak (letrec (
            [jcase1 (lambda () (void)
                    (JR.send _surface jm_clear_0)
                    (jreturn (void)) (jcase2))]
            [jcase2 (lambda () (void)
                (void) (jcase3))]
            [jcase3 (lambda () (void)
                    (JR.send _surface jm_setColor_1 (GDRichText.jm_rgb_1 (JR.send this jm_s_1 1)))
                    (jreturn (void)) (jcase4))]
            [jcase4 (lambda () (void)
                    (begin
                        (set! _x (JR.send this jm_n_1 3))
                        (set! _y (JR.send this jm_n_1 4))
                        (set! _start (and (= (JR.send _surface jm_width_0) 0) (> (JR.send (JR.get-field f_state this) jm_pressNumber_0) 0)))
                        (set! _priorX (if _start _x (JR.send this jm_n_1 1)))
                        (set! _priorY (if _start _y (JR.send this jm_n_1 2)))
                        (JR.send _surface jm_stroke_5 (- _priorX (JR.toDouble (JR.send _layer jm_getXP_0))) (- _priorY (JR.toDouble (JR.send _layer jm_getYP_0))) (- _x (JR.toDouble (JR.send _layer jm_getXP_0))) (- _y (JR.toDouble (JR.send _layer jm_getYP_0))) (JR.send this jm_n_1 5))
                        (jreturn (void))) (jcase5))]
            [jcase5 (lambda () (void)
                    (set! _centerX (- (JR.send this jm_n_1 1) (JR.toDouble (JR.send _layer jm_getXP_0))))
                    (set! _centerY (- (JR.send this jm_n_1 2) (JR.toDouble (JR.send _layer jm_getYP_0))))
                    (JR.send _surface jm_stroke_5 _centerX _centerY _centerX _centerY (* 2.0 (JR.send this jm_n_1 3)))
                    (jreturn (void)) (jcase6))]
            [jcase6 (lambda () (void)
                    (jbreak (void)))]) (cond
            [(or (equal? jswitch "PrimitiveDrawing::Drawer::ClearShapes")) (jcase1)]
            [(or (equal? jswitch "PrimitiveDrawing::OutlineColor")) (jcase2)]
            [(or (equal? jswitch "PrimitiveDrawing::FillColor")) (jcase3)]
            [(or (equal? jswitch "PrimitiveDrawing::LineV2")) (jcase4)]
            [(or (equal? jswitch "PrimitiveDrawing::Circle")) (jcase5)] [else (jcase6)]))))))
        (when (and (> (JR.get-field f_fieldCellWidth this) 0) (eq? (JR.get-field f_field _layer) (GDMarchingField.jstatic_EMPTY)))
            (begin
            (JR.send _layer jm_initField_4 (JR.send (JR.get-field f_util this) jm_SceneWindowWidth_0) (JR.send (JR.get-field f_util this) jm_SceneWindowHeight_0) (JR.get-field f_fieldCellWidth this) (JR.get-field f_fieldCellHeight this))
            (JR.send (JR.get-field f_field _layer) jm_setInterpolated_1 #t)
            (JR.send (JR.get-field f_field _layer) jm_setFill_4 255 255 255 255)))
        (when (JR.startsWith (JR.get-field f_type this) "Flash::Flash")
            (begin
            (set! _kind (JR.substring (JR.get-field f_type this) 7 (JR.lastIndexOf (JR.get-field f_type this) "::")))
            (set! _flash (JR.send (JR.get-field f_state this) jm_flash_4 _layer (JR.send this jm_p_1 1) _kind 0.1))
            (if (JR.endsWith (JR.get-field f_type this) "::Stop")
                (begin
                (JR.send _flash jm_stop_2 _layer (JR.get-field f_state this)))
                (if (JR.endsWith (JR.get-field f_type this) "::SetHalfPeriodTime")
                (begin
                (JR.send _flash jm_period_1 (JR.send this jm_adjusted_2 (JR.send _flash jm_period_0) 2)))
                (when (JR.endsWith (JR.get-field f_type this) "::Flash")
                (begin
                (set! _opacity (equal? _kind "FlashOpacity"))
                (JR.send _flash jm_start_6 _layer (JR.get-field f_state this) (JR.send this jm_n_1 (if _opacity 3 2)) (if (equal? _kind "FlashColor") (JR.send (JR.get-field f_util this) jm_createTint_1 (GDInstruction.jm_tintColor_1 (JR.send this jm_s_1 3))) (JR.get-field f_basicColor (JR.get-field f_gdObject _layer))) (if _opacity (JR.send this jm_n_1 4) (JR.toDouble 0)) (if (equal? _kind "FlashEffect") (JR.send this jm_s_1 3) ""))))))
            (jreturn (void))))
        (let ([jswitch (JR.get-field f_type this)]) (let/ec jbreak (letrec (
        [jcase1 (lambda () (void)
                (JR.send this jm_setCardId_3 _layer (JR.send this jm_p_1 1) (JR.send this jm_n_1 2))
                (jbreak (void)) (jcase2))]
        [jcase2 (lambda () (void)
                (set! _priorId (if (= (JR.length (JR.get-field f_gamepadTester _layer)) 0) 1 (JR.get-field f_player (vector-ref (JR.get-field f_gamepadTester _layer) 0))))
                (set! _playerId (JR.castIntegral 'INT (JR.send this jm_adjusted_2 _priorId 1)))
                (JR.set-field! f_gamepadTester _layer (vector (GDGamepadTester.jnew_7 (JR.get-field f_state this) _playerId (JR.get-field f_testerControls this) (JR.get-field f_testerWidth this) (JR.get-field f_testerHeight this) (JR.get-field f_testerSceneWidth this) (JR.get-field f_testerSceneHeight this))))
                (JR.send _layer jm_setTextGeometry_2 (JR.get-field f_testerWidth this) (JR.get-field f_testerHeight this))
                (jbreak (void)) (jcase3))]
        [jcase3 (lambda () (void)
                (JR.send this jm_putBomb_1 _layer)
                (jbreak (void)) (jcase4))]
        [jcase4 (lambda () (void)
                (JR.send this jm_bombContact_2 _layer #t)
                (jbreak (void)) (jcase5))]
        [jcase5 (lambda () (void)
                (JR.send this jm_bombContact_2 _layer #f)
                (jbreak (void)) (jcase6))]
        [jcase6 (lambda () (void)
                (begin
                    (set! _sources (ArrayList.jnew_0))
                    (JR.send this jm_collect_2 (JR.send this jm_p_1 3) _sources)
                    (set! _height (JR.castIntegral 'INT (JR.send this jm_n_1 2)))
                    (set! _lower (JR.castIntegral 'INT (JR.send this jm_n_1 5)))
                    (set! _upper (JR.castIntegral 'INT (JR.send this jm_n_1 6)))
                    (let/ec jbreak (JR.forEach _sources (lambda (_source)
                            (let/ec jcontinue
                        (GDInstruction.jm_moveStackRange_5 (JR.send (JR.get-field f_state this) jm_stack_1 _layer) _height (JR.send (JR.get-field f_state this) jm_stack_1 _source) _lower _upper)))))
                    (jbreak (void))) (jcase7))]
        [jcase7 (lambda () (void)
                (set! _additions (ArrayList.jnew_0))
                (JR.send this jm_collect_2 (JR.send this jm_p_1 2) _additions)
                (when (and (JR.get-field f_newestStackMember this) (> (JR.send _additions jm_size_0) 1))
                    (begin
                    (JR.send (JR.send _additions jm_subList_2 0 (JR.i32 (- (JR.send _additions jm_size_0) 1))) jm_clear_0)))
                (set! _stack (JR.send (JR.get-field f_state this) jm_stack_1 _layer))
                (let/ec jbreak (JR.forEach _additions (lambda (_addition)
                        (let/ec jcontinue
                    (when (not (JR.send _stack jm_contains_1 _addition))
                        (begin
                        (JR.send _stack jm_add_1 _addition)))))))
                (jbreak (void)) (jcase8))]
        [jcase8 (lambda () (void)
                (set! _removals (ArrayList.jnew_0))
                (JR.send this jm_collect_2 (JR.send this jm_p_1 2) _removals)
                (JR.send (JR.send (JR.get-field f_state this) jm_stack_1 _layer) jm_removeAll_1 _removals)
                (jbreak (void)) (jcase9))]
        [jcase9 (lambda () (void)
                (JR.send (JR.send (JR.get-field f_state this) jm_stack_1 _layer) jm_clear_0)
                (jbreak (void)) (jcase10))]
        [jcase10 (lambda () (void)
                (begin
                    (set! _cards (JR.send (JR.get-field f_state this) jm_stack_1 _layer))
                    (begin
                        (set! _i (JR.i32 (- (JR.send _cards jm_size_0) 1)))
                        (let/ec jbreak (let jloop () (when (> _i 0)
                            (let/ec jcontinue
                        (set! _otherIndex (JR.castIntegral 'INT (* (random) (JR.toDouble (JR.i32 (+ _i 1))))))
                        (set! _card (JR.send _cards jm_get_1 _i))
                        (JR.send _cards jm_set_2 _i (JR.send _cards jm_get_1 _otherIndex))
                        (JR.send _cards jm_set_2 _otherIndex _card))
                            (set! _i (JR.i32 (- _i 1))) (jloop)))))
                    (jbreak (void))) (jcase11))]
        [jcase11 (lambda () (void)
                (JR.set-field! f_scaleX (JR.get-field f_gdObject _layer) (- (JR.get-field f_scaleX (JR.get-field f_gdObject _layer))))
                (jbreak (void)) (jcase12))]
        [jcase12 (lambda () (void)
                (JR.send (JR.get-field f_state this) jm_flip_2 _layer (or (equal? "yes" (JR.send this jm_p_1 2)) (equal? "true" (JR.send this jm_p_1 2))))
                (jbreak (void)) (jcase13))]
        [jcase13 (lambda () (void)
                (set! _owner (JR.send (JR.get-field f_state this) jm_spawner_1 _layer))
                (JR.set-field! f_capacity _owner (JR.castIntegral 'INT (JR.send this jm_adjusted_2 (JR.get-field f_capacity _owner) 2)))
                (jbreak (void)) (jcase14))]
        [jcase14 (lambda () (void)
                (JR.set-field! f_period (JR.send (JR.get-field f_state this) jm_spawner_1 _layer) (max 0 (JR.send this jm_n_1 2)))
                (jbreak (void)) (jcase15))]
        [jcase15 (lambda () (void)
                (JR.send (JR.send (JR.get-field f_state this) jm_spawner_1 _layer) jm_spawn_3 (JR.get-field f_state this) _layer (vector-ref (JR.get-field f_spawnTarget this) 0))
                (jbreak (void)) (jcase16))]
        [jcase16 (lambda () (void)
                (set! _legacyFlip (or (or (equal? "yes" (JR.send this jm_p_1 1)) (equal? "oui" (JR.send this jm_p_1 1))) (Boolean.jm_parseBoolean_1 (JR.send this jm_p_1 1))))
                (JR.set-field! f_scaleX (JR.get-field f_gdObject _layer) (JR.i32 (* (abs (JR.get-field f_scaleX (JR.get-field f_gdObject _layer))) (if _legacyFlip (JR.i32 (- 1)) 1))))
                (jbreak (void)) (jcase17))]
        [jcase17 (lambda () (void)
            (void) (jcase18))]
        [jcase18 (lambda () (void)
                (set! _flip (or (or (equal? "yes" (JR.send this jm_p_1 2)) (equal? "oui" (JR.send this jm_p_1 2))) (Boolean.jm_parseBoolean_1 (JR.send this jm_p_1 2))))
                (if (JR.endsWith (JR.get-field f_type this) "FlipY")
                    (begin
                    (JR.set-field! f_scaleY (JR.get-field f_gdObject _layer) (JR.i32 (* (abs (JR.get-field f_scaleY (JR.get-field f_gdObject _layer))) (if _flip (JR.i32 (- 1)) 1)))))
                    (begin
                    (JR.set-field! f_scaleX (JR.get-field f_gdObject _layer) (JR.i32 (* (abs (JR.get-field f_scaleX (JR.get-field f_gdObject _layer))) (if _flip (JR.i32 (- 1)) 1))))))
                (jbreak (void)) (jcase19))]
        [jcase19 (lambda () (void)
                (JR.send (JR.get-field f_field _layer) jm_clear_0)
                (jbreak (void)) (jcase20))]
        [jcase20 (lambda () (void)
                (JR.send (JR.get-field f_field _layer) jm_setCellSize_2 (JR.send this jm_n_1 2) (JR.send (JR.get-field f_field _layer) jm_cellHeight_0))
                (jbreak (void)) (jcase21))]
        [jcase21 (lambda () (void)
                (JR.send (JR.get-field f_field _layer) jm_setCellSize_2 (JR.send (JR.get-field f_field _layer) jm_cellWidth_0) (JR.send this jm_n_1 2))
                (jbreak (void)) (jcase22))]
        [jcase22 (lambda () (void)
                (JR.send (JR.get-field f_field _layer) jm_setFillOutside_1 (JR.send this jm_copySetting_1 2))
                (jbreak (void)) (jcase23))]
        [jcase23 (lambda () (void)
                (JR.send (JR.get-field f_field _layer) jm_setThreshold_1 (JR.send this jm_n_1 2))
                (jbreak (void)) (jcase24))]
        [jcase24 (lambda () (void)
                (begin
                    (set! _fields (ArrayList.jnew_0))
                    (JR.send this jm_collect_2 (JR.send this jm_p_1 2) _fields)
                    (set! _operation (JR.send this jm_s_1 4))
                    (let/ec jbreak (JR.forEach _fields (lambda (_field)
                            (let/ec jcontinue
                        (when (not (JR.send _field jm_isDestroyed_0))
                            (begin
                            (JR.send (JR.get-field f_field _layer) jm_merge_2 (JR.get-field f_field _field) _operation)))))))
                    (jbreak (void))) (jcase25))]
        [jcase25 (lambda () (void)
                (JR.send (JR.get-field f_field _layer) jm_transform_2 (JR.send this jm_n_1 2) (JR.send this jm_n_1 3))
                (jbreak (void)) (jcase26))]
        [jcase26 (lambda () (void)
            (void) (jcase27))]
        [jcase27 (lambda () (void)
                (JR.send (JR.get-field f_field _layer) jm_flood_6 (JR.send this jm_n_1 2) (JR.send this jm_n_1 3) (JR.send this jm_n_1 4) (JR.send this jm_n_1 5) (if (= (string-length (JR.send this jm_p_1 6)) 0) (JR.toDouble 0) (JR.send this jm_n_1 6)) (JR.endsWith (JR.get-field f_type this) "::UpsidedownFloodFrom"))
                (jbreak (void)) (jcase28))]
        [jcase28 (lambda () (void)
                (JR.send (JR.get-field f_field _layer) jm_initializeTerritory_1 19)
                (jbreak (void)) (jcase29))]
        [jcase29 (lambda () (void)
                (begin
                    (when (not (JR.send (JR.get-field f_fieldPaths (JR.get-field f_state this)) jm_containsKey_1 _layer))
                        (begin
                        (jbreak (void))))
                    (set! _fields (ArrayList.jnew_0))
                    (JR.send this jm_collect_2 (JR.send this jm_p_1 2) _fields)
                    (let/ec jbreak (JR.forEach _fields (lambda (_field)
                            (let/ec jcontinue
                        (when (not (JR.send _field jm_isDestroyed_0))
                            (begin
                            (JR.send (JR.send (JR.get-field f_fieldPaths (JR.get-field f_state this)) jm_get_1 _layer) jm_deposit_1 (JR.get-field f_field _field))))))))
                    (jbreak (void))) (jcase30))]
        [jcase30 (lambda () (void)
            (void) (jcase31))]
        [jcase31 (lambda () (void)
                (begin
                    (when (not (JR.send (JR.get-field f_fieldPaths (JR.get-field f_state this)) jm_containsKey_1 _layer))
                        (begin
                        (jbreak (void))))
                    (set! _path (JR.send (JR.get-field f_fieldPaths (JR.get-field f_state this)) jm_get_1 _layer))
                    (set! _cursorX (JR.send this jm_number_1 "CursorX()"))
                    (set! _cursorY (JR.send this jm_number_1 "CursorY()"))
                    (JR.send _path jm_reset_3 (and (JR.endsWith (JR.get-field f_type this) "::Reset") (JR.send (JR.get-field f_state this) jm_pointerDown_1 "Left")) _cursorX _cursorY)
                    (JR.send _path jm_display_3 _layer _cursorX _cursorY)
                    (jbreak (void))) (jcase32))]
        [jcase32 (lambda () (void)
                (JR.send (JR.get-field f_state this) jm_setSwitch_2 _layer (not (JR.send (JR.get-field f_state this) jm_checked_1 _layer)))
                (jbreak (void)) (jcase33))]
        [jcase33 (lambda () (void)
                (JR.send (JR.get-field f_field _layer) jm_clamp_2 (JR.send this jm_n_1 2) (JR.send this jm_n_1 3))
                (jbreak (void)) (jcase34))]
        [jcase34 (lambda () (void)
                (JR.send (JR.get-field f_field _layer) jm_setGridValue_3 (JR.castIntegral 'INT (JR.send this jm_n_1 2)) (JR.castIntegral 'INT (JR.send this jm_n_1 3)) (JR.send this jm_n_1 4))
                (jbreak (void)) (jcase35))]
        [jcase35 (lambda () (void)
                (JR.send (JR.get-field f_field _layer) jm_hill_7 (JR.send this jm_n_1 2) (JR.send this jm_n_1 3) (JR.send this jm_n_1 4) (JR.send this jm_n_1 5) (JR.send this jm_n_1 6) (JR.send this jm_n_1 7) (JR.send this jm_s_1 8))
                (jbreak (void)) (jcase36))]
        [jcase36 (lambda () (void)
                (JR.send (JR.get-field f_field _layer) jm_stroke_7 (JR.send this jm_n_1 2) (JR.send this jm_n_1 3) (JR.send this jm_n_1 4) (JR.send this jm_n_1 5) (JR.send this jm_n_1 6) (JR.send this jm_n_1 7) #f)
                (jbreak (void)) (jcase37))]
        [jcase37 (lambda () (void)
            (void) (jcase38))]
        [jcase38 (lambda () (void)
                (set! _diskX (JR.send this jm_n_1 2))
                (set! _diskY (JR.send this jm_n_1 3))
                (JR.send (JR.get-field f_field _layer) jm_stroke_8 _diskX _diskY _diskX _diskY (JR.send this jm_n_1 4) (JR.send this jm_n_1 5) (JR.endsWith (JR.get-field f_type this) "MaskDisk") (and (JR.endsWith (JR.get-field f_type this) "AddDisk") (equal? "Addition" (JR.send this jm_s_1 6))))
                (jbreak (void)) (jcase39))]
        [jcase39 (lambda () (void)
                (JR.send (JR.get-field f_field _layer) jm_draw_0)
                (jbreak (void)) (jcase40))]
        [jcase40 (lambda () (void)
                (JR.send (JR.get-field f_field _layer) jm_updateHitboxes_0)
                (jbreak (void)) (jcase41))]
        [jcase41 (lambda () (void)
                (begin
                    (set! _cellWidth (JR.send this jm_n_1 2))
                    (set! _cellHeight (JR.send this jm_n_1 3))
                    (when (or (<= _cellWidth 0.0) (<= _cellHeight 0.0))
                        (begin
                        (jbreak (void))))
                    (set! _offsetX (JR.send this jm_n_1 4))
                    (set! _offsetY (JR.send this jm_n_1 5))
                    (set! _x (JR.castIntegral 'INT (JR.round JR.d2l (+ (* _cellWidth (floor (+ (JR.fdiv (- (JR.toDouble (JR.send (JR.get-field f_gdObject _layer) jm_X_0)) _offsetX) _cellWidth) 0.5))) _offsetX))))
                    (set! _y (JR.castIntegral 'INT (JR.round JR.d2l (+ (* _cellHeight (floor (+ (JR.fdiv (- (JR.toDouble (JR.send (JR.get-field f_gdObject _layer) jm_Y_0)) _offsetY) _cellHeight) 0.5))) _offsetY))))
                    (JR.send _layer jm_setPosition_3 _x _y (JR.send _layer jm_getZP_0))
                    (JR.send _layer jm_updateGDObject_1 0)
                    (jbreak (void))) (jcase42))]
        [jcase42 (lambda () (void)
                (when (is-a? (JR.get-field f_primitiveDrawing _layer) (GDPrimitiveDrawing.jclassValue))
                    (begin
                    (set! _outline (JR.get-field f_primitiveDrawing _layer))
                    (JR.set-field! f_outlineOpacity _outline (max 0 (min 255 (JR.castIntegral 'INT (JR.send this jm_adjusted_2 (JR.get-field f_outlineOpacity _outline) 1)))))))
                (jbreak (void)) (jcase43))]
        [jcase43 (lambda () (void)
                (when (and (JR.get-field f_drawingStyle this) (is-a? (JR.get-field f_primitiveDrawing _layer) (GDPrimitiveDrawing.jclassValue)))
                    (begin
                    (set! _outlines (JR.get-field f_primitiveDrawing _layer))
                    (JR.set-field! f_outlineSize _outlines (max 0 (JR.castIntegral 'INT (JR.send this jm_adjusted_2 (JR.get-field f_outlineSize _outlines) 1))))
                    (jbreak (void))))
                (JR.set-field! f_thickness (JR.send _layer jm_control_0) (max 0 (JR.castIntegral 'INT (JR.round JR.d2l (JR.send this jm_adjusted_2 (JR.get-field f_thickness (JR.send _layer jm_control_0)) 1)))))
                (jbreak (void)) (jcase44))]
        [jcase44 (lambda () (void)
                (when (and (JR.get-field f_drawingStyle this) (is-a? (JR.get-field f_primitiveDrawing _layer) (GDPrimitiveDrawing.jclassValue)))
                    (begin
                    (set! _rectangles (JR.get-field f_primitiveDrawing _layer))
                    (set! _ox (if (JR.get-field f_absolute _rectangles) (JR.send _layer jm_getXP_0) 0))
                    (set! _oy (if (JR.get-field f_absolute _rectangles) (JR.send _layer jm_getYP_0) 0))
                    (JR.send _rectangles jm_rectangle_4 (JR.i32 (- (JR.castIntegral 'INT (JR.send this jm_n_1 1)) _ox)) (JR.i32 (- (JR.castIntegral 'INT (JR.send this jm_n_1 2)) _oy)) (JR.i32 (- (JR.castIntegral 'INT (JR.send this jm_n_1 3)) _ox)) (JR.i32 (- (JR.castIntegral 'INT (JR.send this jm_n_1 4)) _oy)))
                    (jbreak (void))))
                (JR.send (JR.get-field f_state this) jm_addViewControl_1 _layer)
                (set! _absolute (and (is-a? (JR.get-field f_primitiveDrawing _layer) (GDPrimitiveDrawing.jclassValue)) (JR.get-field f_absolute (JR.get-field f_primitiveDrawing _layer))))
                (set! _shiftX (if _absolute (JR.send _layer jm_getXP_0) 0))
                (set! _shiftY (if _absolute (JR.send _layer jm_getYP_0) 0))
                (JR.send (JR.send _layer jm_control_0) jm_rectangle_5 (JR.i32 (- (JR.castIntegral 'INT (JR.send this jm_n_1 1)) _shiftX)) (JR.i32 (- (JR.castIntegral 'INT (JR.send this jm_n_1 2)) _shiftY)) (JR.i32 (- (JR.castIntegral 'INT (JR.send this jm_n_1 3)) _shiftX)) (JR.i32 (- (JR.castIntegral 'INT (JR.send this jm_n_1 4)) _shiftY)) (JR.get-field f_outline (JR.send _layer jm_control_0)))
                (jbreak (void)) (jcase45))]
        [jcase45 (lambda () (void)
                (when (not (eq? (JR.get-field f_field _layer) (GDMarchingField.jstatic_EMPTY)))
                    (begin
                    (JR.send (JR.get-field f_field _layer) jm_setFillOpacity_1 (JR.castIntegral 'INT (JR.send this jm_adjusted_2 (JR.send (JR.get-field f_field _layer) jm_fillOpacity_0) 1)))))
                (when (is-a? (JR.get-field f_primitiveDrawing _layer) (GDPrimitiveDrawing.jclassValue))
                    (begin
                    (set! _painter (JR.get-field f_primitiveDrawing _layer))
                    (JR.set-field! f_fillOpacity _painter (max 0 (min 255 (JR.castIntegral 'INT (JR.send this jm_adjusted_2 (JR.get-field f_fillOpacity _painter) 1)))))))
                (jbreak (void)) (jcase46))]
        [jcase46 (lambda () (void)
            (void) (jcase47))]
        [jcase47 (lambda () (void)
            (void) (jcase48))]
        [jcase48 (lambda () (void)
            (void) (jcase49))]
        [jcase49 (lambda () (void)
            (void) (jcase50))]
        [jcase50 (lambda () (void)
                (when (and (not (eq? (JR.get-field f_field _layer) (GDMarchingField.jstatic_EMPTY))) (equal? (JR.get-field f_type this) "PrimitiveDrawing::FillColor"))
                    (begin
                    (JR.send (JR.get-field f_field _layer) jm_setFillColor_1 (GDRichText.jm_rgb_1 (JR.send this jm_s_1 1)))
                    (jbreak (void))))
                (when (is-a? (JR.get-field f_primitiveDrawing _layer) (GDPrimitiveDrawing.jclassValue))
                    (begin
                    (set! _drawing (JR.get-field f_primitiveDrawing _layer))
                    (if (JR.endsWith (JR.get-field f_type this) "Color")
                        (begin
                        (set! _rgb (JR.send this jm_s_1 1))
                        (JR.send _drawing jm_color_2 (JR.endsWith (JR.get-field f_type this) "FillColor") (if (equal? ";;" _rgb) 0 (GDRichText.jm_rgb_1 _rgb))))
                        (begin
                        (set! _originX (if (JR.get-field f_absolute _drawing) (JR.send _layer jm_getXP_0) 0))
                        (set! _originY (if (JR.get-field f_absolute _drawing) (JR.send _layer jm_getYP_0) 0))
                        (set! _circle (JR.endsWith (JR.get-field f_type this) "Circle"))
                        (JR.send _drawing jm_draw_6 _circle (JR.i32 (- (JR.castIntegral 'INT (JR.round JR.d2l (JR.send this jm_n_1 1))) _originX)) (JR.i32 (- (JR.castIntegral 'INT (JR.round JR.d2l (JR.send this jm_n_1 2))) _originY)) (if _circle 0 (JR.i32 (- (JR.castIntegral 'INT (JR.round JR.d2l (JR.send this jm_n_1 3))) _originX))) (if _circle 0 (JR.i32 (- (JR.castIntegral 'INT (JR.round JR.d2l (JR.send this jm_n_1 4))) _originY))) (JR.castIntegral 'INT (JR.round JR.d2l (JR.send this jm_n_1 (if _circle 3 5)))))))))
                (jbreak (void)) (jcase51))]
        [jcase51 (lambda () (void)
            (void) (jcase52))]
        [jcase52 (lambda () (void)
            (void) (jcase53))]
        [jcase53 (lambda () (void)
            (void) (jcase54))]
        [jcase54 (lambda () (void)
            (void) (jcase55))]
        [jcase55 (lambda () (void)
            (void) (jcase56))]
        [jcase56 (lambda () (void)
            (void) (jcase57))]
        [jcase57 (lambda () (void)
            (void) (jcase58))]
        [jcase58 (lambda () (void)
            (void) (jcase59))]
        [jcase59 (lambda () (void)
            (void) (jcase60))]
        [jcase60 (lambda () (void)
                (set! _jointId 0)
                (if (equal? "Physics2::AddGearJoint" (JR.get-field f_type this))
                    (begin
                    (set! _jointId (JR.send (JR.send (JR.get-field f_state this) jm_physics_0) jm_gear_1 this)))
                    (begin
                    (set! _partners (ArrayList.jnew_0))
                    (JR.send this jm_collect_2 (JR.send this jm_p_1 (if (equal? "Physics2::AddMotorJoint" (JR.get-field f_type this)) 2 4)) _partners)
                    (when (JR.send _partners jm_isEmpty_0)
                        (begin
                        (jbreak (void))))
                    (set! _jointId (JR.send (JR.send (JR.get-field f_state this) jm_physics_0) jm_connect_4 (JR.get-field f_type this) _layer (JR.send this jm_sourceLayer_1 _partners) this))))
                (set! _output (JR.send this jm_p_1 (JR.i32 (- (JR.length (JR.get-field f_parameters this)) 1))))
                (when (and (> _jointId 0) (not (= (string-length _output) 0)))
                    (begin
                    (JR.send (JR.get-field f_variables this) jm_set_3 (JR.get-field f_scene this) _output _jointId)))
                (jbreak (void)) (jcase61))]
        [jcase61 (lambda () (void)
                (set! _handle (JR.send (JR.send (JR.get-field f_state this) jm_physics_0) jm_mouse_6 _layer (JR.send this jm_n_1 2) (JR.send this jm_n_1 3) (if (= (string-length (JR.send this jm_p_1 4)) 0) (JR.toDouble 500) (JR.send this jm_n_1 4)) (if (= (string-length (JR.send this jm_p_1 5)) 0) (JR.toDouble 10) (JR.send this jm_n_1 5)) (if (= (string-length (JR.send this jm_p_1 6)) 0) (JR.toDouble 1) (JR.send this jm_n_1 6))))
                (when (not (= (string-length (JR.send this jm_p_1 7)) 0))
                    (begin
                    (JR.send (JR.get-field f_variables this) jm_set_3 (JR.get-field f_scene this) (JR.send this jm_p_1 7) _handle)))
                (jbreak (void)) (jcase62))]
        [jcase62 (lambda () (void)
                (when (not (JR.send (JR.send (JR.get-field f_state this) jm_physics_0) jm_ready_0))
                    (begin
                    (JR.send (JR.get-field f_state this) jm_afterSeconds_2 0 (let* (
      [janon_m1 (lambda (janonSelf)
    (let ()
      (let/ec jreturn
                            (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_error (JR.caughtThrowable jerror)])
                                (raise (JR.newException "IllegalStateException" _error))))])
                                (send this jm_execute_0)))))]
      [janon (new (class Runnable% (super-new)
        (define/public (jm_run_0) (janon_m1 janonThis))) [jclass "Runnable"])])
    janon))
                    (jbreak (void))))
                (set! _joint (JR.send (JR.send (JR.get-field f_state this) jm_physics_0) jm_pivot_10 _layer (JR.send this jm_n_1 2) (JR.send this jm_n_1 3) (equal? "yes" (JR.send this jm_p_1 4)) (JR.send this jm_n_1 5) (JR.send this jm_n_1 6) (JR.send this jm_n_1 7) (equal? "yes" (JR.send this jm_p_1 8)) (JR.send this jm_n_1 9) (JR.send this jm_n_1 10)))
                (when (not (= (string-length (JR.send this jm_p_1 11)) 0))
                    (begin
                    (JR.send (JR.get-field f_variables this) jm_set_3 (JR.get-field f_scene this) (JR.send this jm_p_1 11) _joint)))
                (jbreak (void)) (jcase63))]
        [jcase63 (lambda () (void)
                (JR.send (JR.send (JR.get-field f_state this) jm_physics_0) jm_fixedRotation_2 _layer (or (equal? "yes" (JR.send this jm_p_1 2)) (Boolean.jm_parseBoolean_1 (JR.send this jm_p_1 2))))
                (jbreak (void)) (jcase64))]
        [jcase64 (lambda () (void)
                (JR.send (JR.send (JR.get-field f_state this) jm_physics_0) jm_dynamic_1 _layer)
                (jbreak (void)) (jcase65))]
        [jcase65 (lambda () (void)
                (JR.send (JR.send (JR.get-field f_state this) jm_physics_0) jm_stationaryMode_1 _layer)
                (jbreak (void)) (jcase66))]
        [jcase66 (lambda () (void)
            (void) (jcase67))]
        [jcase67 (lambda () (void)
                (set! _physics (JR.send (JR.get-field f_state this) jm_physics_0))
                (set! _velocityX (JR.endsWith (JR.get-field f_type this) "X"))
                (set! _v (JR.send this jm_speedValue_2 (JR.send _physics jm_velocity_2 _layer _velocityX) 2))
                (JR.send _physics jm_velocity_3 _layer (if _velocityX _v (JR.send _physics jm_velocity_2 _layer #t)) (if _velocityX (JR.send _physics jm_velocity_2 _layer #f) _v))
                (jbreak (void)) (jcase68))]
        [jcase68 (lambda () (void)
                (set! _radians (toRadians (JR.send this jm_n_1 2)))
                (set! _velocity (JR.send this jm_n_1 3))
                (JR.send (JR.send (JR.get-field f_state this) jm_physics_0) jm_velocity_3 _layer (* _velocity (cos _radians)) (* _velocity (sin _radians)))
                (jbreak (void)) (jcase69))]
        [jcase69 (lambda () (void)
                (JR.send (JR.send (JR.get-field f_state this) jm_physics_0) jm_damping_2 _layer (JR.send this jm_speedValue_2 (JR.send (JR.send (JR.get-field f_state this) jm_physics_0) jm_damping_1 _layer) 2))
                (jbreak (void)) (jcase70))]
        [jcase70 (lambda () (void)
                (JR.send (JR.send (JR.get-field f_state this) jm_physics_0) jm_forceAt_5 _layer (JR.send this jm_n_1 2) (JR.send this jm_n_1 3) (JR.send this jm_n_1 4) (JR.send this jm_n_1 5))
                (jbreak (void)) (jcase71))]
        [jcase71 (lambda () (void)
            (void) (jcase72))]
        [jcase72 (lambda () (void)
                (set! _forceAngleRadians (toRadians (JR.send this jm_n_1 2)))
                (set! _magnitude (JR.send this jm_n_1 3))
                (if (equal? (JR.get-field f_type this) "Physics2::ApplyPolarImpulse")
                    (begin
                    (JR.send (JR.send (JR.get-field f_state this) jm_physics_0) jm_impulseAt_5 _layer (* (cos _forceAngleRadians) _magnitude) (* (sin _forceAngleRadians) _magnitude) (JR.send this jm_n_1 4) (JR.send this jm_n_1 5)))
                    (begin
                    (JR.send (JR.send (JR.get-field f_state this) jm_physics_0) jm_forceAt_5 _layer (* (cos _forceAngleRadians) _magnitude) (* (sin _forceAngleRadians) _magnitude) (JR.send this jm_n_1 4) (JR.send this jm_n_1 5))))
                (jbreak (void)) (jcase73))]
        [jcase73 (lambda () (void)
                (JR.send (JR.send (JR.get-field f_state this) jm_physics_0) jm_torque_2 _layer (JR.send this jm_n_1 2))
                (jbreak (void)) (jcase74))]
        [jcase74 (lambda () (void)
                (JR.send (JR.send (JR.get-field f_state this) jm_physics_0) jm_impulseAt_5 _layer (JR.send this jm_n_1 2) (JR.send this jm_n_1 3) (JR.send this jm_n_1 4) (JR.send this jm_n_1 5))
                (jbreak (void)) (jcase75))]
        [jcase75 (lambda () (void)
                (JR.send (JR.send (JR.get-field f_state this) jm_physics_0) jm_impulseToward_6 _layer (JR.send this jm_n_1 2) (JR.send this jm_n_1 3) (JR.send this jm_n_1 4) (JR.send this jm_n_1 5) (JR.send this jm_n_1 6))
                (jbreak (void)) (jcase76))]
        [jcase76 (lambda () (void)
                (JR.send (JR.send (JR.get-field f_state this) jm_physics_0) jm_force_6 _layer (JR.send this jm_n_1 2) (JR.send this jm_n_1 3) (JR.send this jm_n_1 4) (JR.send this jm_n_1 5) (JR.send this jm_n_1 6))
                (jbreak (void)) (jcase77))]
        [jcase77 (lambda () (void)
                (set! _enabled (or (or (equal? "yes" (JR.send this jm_p_1 2)) (equal? "oui" (JR.send this jm_p_1 2))) (Boolean.jm_parseBoolean_1 (JR.send this jm_p_1 2))))
                (if (equal? "PlatformerObject" (JR.send this jm_p_1 1))
                    (begin
                    (JR.send (JR.get-field f_platforms (JR.get-field f_state this)) jm_active_2 _layer _enabled))
                    (begin
                    (JR.send (JR.get-field f_state this) jm_enableBehavior_3 _layer (JR.send this jm_p_1 1) _enabled)))
                (jbreak (void)) (jcase78))]
        [jcase78 (lambda () (void)
                (JR.send (JR.get-field f_state this) jm_enableBehavior_3 _layer "ButtonFSM" (or (or (equal? "yes" (JR.send this jm_p_1 1)) (equal? "oui" (JR.send this jm_p_1 1))) (Boolean.jm_parseBoolean_1 (JR.send this jm_p_1 1))))
                (jbreak (void)) (jcase79))]
        [jcase79 (lambda () (void)
                (JR.send (JR.get-field f_state this) jm_enableBehavior_3 _layer "Joystick" (or (equal? "yes" (JR.send this jm_p_1 1)) (Boolean.jm_parseBoolean_1 (JR.send this jm_p_1 1))))
                (jbreak (void)) (jcase80))]
        [jcase80 (lambda () (void)
                (when (and (is-a? (JR.get-field f_gdObject _layer) (SoftJoystickInterface.jclassValue)) (> (JR.send (JR.get-field f_state this) jm_startedTouches_0) 0))
                    (begin
                    (set! _id (JR.send (JR.get-field f_state this) jm_startedId_1 0))
                    (JR.send (JR.get-field f_gdObject _layer) jm_setId_1 _id)
                    (JR.send _layer jm_setPosition_3 (JR.i32 (- (JR.send (JR.get-field f_state this) jm_touchCoordinate_2 _id #t) (JR.idiv (JR.get-field f_width (JR.get-field f_gdObject _layer)) 2))) (JR.i32 (- (JR.send (JR.get-field f_state this) jm_touchCoordinate_2 _id #f) (JR.idiv (JR.get-field f_height (JR.get-field f_gdObject _layer)) 2))) (JR.send _layer jm_getZP_0))
                    (JR.send _layer jm_updateGDObject_1 0)
                    (JR.send (JR.get-field f_state this) jm_enableBehavior_3 _layer "Joystick" #t)))
                (jbreak (void)) (jcase81))]
        [jcase81 (lambda () (void)
                (JR.set-field! f_speed (JR.get-field f_tiledScene _layer) (JR.send this jm_adjusted_2 (JR.get-field f_speed (JR.get-field f_tiledScene _layer)) 1))
                (jbreak (void)) (jcase82))]
        [jcase82 (lambda () (void)
                (JR.set-field! f_mode (JR.get-field f_tiledScene _layer) (JR.send this jm_s_1 1))
                (jbreak (void)) (jcase83))]
        [jcase83 (lambda () (void)
                (JR.set-field! f_index (JR.get-field f_tiledScene _layer) (JR.castIntegral 'INT (JR.send this jm_adjusted_2 (JR.get-field f_index (JR.get-field f_tiledScene _layer)) 1)))
                (jbreak (void)) (jcase84))]
        [jcase84 (lambda () (void)
                (JR.set-field! f_file (JR.get-field f_tiledScene _layer) (JR.send this jm_p_1 1))
                (jbreak (void)) (jcase85))]
        [jcase85 (lambda () (void)
                (JR.send (JR.get-field f_topDown (JR.get-field f_state this)) jm_ignoreDefaultControls_2 _layer (or (equal? "yes" (JR.send this jm_p_1 2)) (JR.equalsIgnoreCase "true" (JR.send this jm_p_1 2))))
                (jbreak (void)) (jcase86))]
        [jcase86 (lambda () (void)
            (void) (jcase87))]
        [jcase87 (lambda () (void)
                (set! _speedSetting (JR.endsWith (JR.get-field f_type this) "::MaxSpeed"))
                (set! _motionSetting (JR.send (JR.get-field f_topDown (JR.get-field f_state this)) jm_setting_3 _layer _speedSetting (JR.get-field f_initialMotionSetting this)))
                (JR.send (JR.get-field f_topDown (JR.get-field f_state this)) jm_configure_3 _layer _speedSetting (JR.send this jm_adjusted_2 _motionSetting 2))
                (jbreak (void)) (jcase88))]
        [jcase88 (lambda () (void)
                (JR.send (JR.get-field f_topDown (JR.get-field f_state this)) jm_control_2 _layer "Left")
                (jbreak (void)) (jcase89))]
        [jcase89 (lambda () (void)
                (JR.send (JR.get-field f_topDown (JR.get-field f_state this)) jm_control_2 _layer "Right")
                (jbreak (void)) (jcase90))]
        [jcase90 (lambda () (void)
                (JR.send (JR.get-field f_topDown (JR.get-field f_state this)) jm_control_2 _layer "Up")
                (jbreak (void)) (jcase91))]
        [jcase91 (lambda () (void)
                (JR.send (JR.get-field f_topDown (JR.get-field f_state this)) jm_control_2 _layer "Down")
                (jbreak (void)) (jcase92))]
        [jcase92 (lambda () (void)
                (JR.send (JR.get-field f_topDown (JR.get-field f_state this)) jm_control_2 _layer (JR.send this jm_s_1 2))
                (jbreak (void)) (jcase93))]
        [jcase93 (lambda () (void)
                (when (JR.send (JR.get-field f_state this) jm_enabled_2 _layer (JR.send this jm_p_1 1))
                    (begin
                    (JR.send (JR.get-field f_platforms (JR.get-field f_state this)) jm_dash_1 _layer)))
                (jbreak (void)) (jcase94))]
        [jcase94 (lambda () (void)
                (when (JR.send (JR.get-field f_state this) jm_enabled_2 _layer (JR.send this jm_p_1 1))
                    (begin
                    (JR.send (JR.get-field f_platforms (JR.get-field f_state this)) jm_dive_1 _layer)))
                (jbreak (void)) (jcase95))]
        [jcase95 (lambda () (void)
                (JR.send (JR.get-field f_hedgehog (JR.get-field f_state this)) jm_control_2 _layer "Left")
                (jbreak (void)) (jcase96))]
        [jcase96 (lambda () (void)
                (JR.send (JR.get-field f_hedgehog (JR.get-field f_state this)) jm_control_2 _layer "Right")
                (jbreak (void)) (jcase97))]
        [jcase97 (lambda () (void)
            (void) (jcase98))]
        [jcase98 (lambda () (void)
                (JR.send (JR.get-field f_hedgehog (JR.get-field f_state this)) jm_control_2 _layer "Jump")
                (jbreak (void)) (jcase99))]
        [jcase99 (lambda () (void)
                (JR.send (JR.get-field f_platforms (JR.get-field f_state this)) jm_control_2 _layer "Left")
                (jbreak (void)) (jcase100))]
        [jcase100 (lambda () (void)
                (JR.send (JR.get-field f_platforms (JR.get-field f_state this)) jm_control_2 _layer "Right")
                (jbreak (void)) (jcase101))]
        [jcase101 (lambda () (void)
                (JR.send (JR.get-field f_platforms (JR.get-field f_state this)) jm_control_2 _layer "Up")
                (jbreak (void)) (jcase102))]
        [jcase102 (lambda () (void)
                (JR.send (JR.get-field f_platforms (JR.get-field f_state this)) jm_control_2 _layer "Down")
                (jbreak (void)) (jcase103))]
        [jcase103 (lambda () (void)
                (JR.send (JR.get-field f_platforms (JR.get-field f_state this)) jm_control_2 _layer "Ladder")
                (jbreak (void)) (jcase104))]
        [jcase104 (lambda () (void)
                (JR.send (JR.get-field f_platforms (JR.get-field f_state this)) jm_control_2 _layer "Jump")
                (jbreak (void)) (jcase105))]
        [jcase105 (lambda () (void)
                (JR.send (JR.get-field f_tweens (JR.get-field f_state this)) jm_stop_3 _layer (JR.send this jm_s_1 2) (or (equal? "yes" (JR.send this jm_p_1 3)) (Boolean.jm_parseBoolean_1 (JR.send this jm_p_1 3))))
                (jbreak (void)) (jcase106))]
        [jcase106 (lambda () (void)
                (JR.send (JR.get-field f_tweens (JR.get-field f_state this)) jm_startVariable_9 _layer (JR.send this jm_s_1 2) (JR.send this jm_structurePath_1 (JR.send this jm_p_1 3)) (JR.get-field f_variables this) (JR.send this jm_n_1 4) (JR.send this jm_s_1 5) (JR.send (JR.get-field f_state this) jm_sceneTime_0) (JR.castIntegral 'LONG (* 1000.0 (JR.send this jm_n_1 6))) (or (equal? "yes" (JR.send this jm_p_1 7)) (Boolean.jm_parseBoolean_1 (JR.send this jm_p_1 7))))
                (jbreak (void)) (jcase107))]
        [jcase107 (lambda () (void)
                (JR.send (JR.get-field f_tweens (JR.get-field f_state this)) jm_startOpacity_7 _layer (JR.send this jm_s_1 3) (JR.send this jm_n_1 4) (JR.send this jm_s_1 5) (JR.send (JR.get-field f_state this) jm_sceneTime_0) (JR.castIntegral 'LONG (* 1000.0 (JR.send this jm_n_1 6))) (or (equal? "yes" (JR.send this jm_p_1 7)) (Boolean.jm_parseBoolean_1 (JR.send this jm_p_1 7))))
                (jbreak (void)) (jcase108))]
        [jcase108 (lambda () (void)
            (void) (jcase109))]
        [jcase109 (lambda () (void)
                (JR.send (JR.get-field f_tweens (JR.get-field f_state this)) jm_startOpacity_7 _layer (JR.send this jm_s_1 2) (JR.send this jm_n_1 3) (JR.send this jm_s_1 4) (JR.send (JR.get-field f_state this) jm_sceneTime_0) (JR.castIntegral 'LONG (* (JR.send this jm_n_1 5) (JR.toDouble (if (JR.endsWith (JR.get-field f_type this) "Tween2") 1000 1)))) (or (or (equal? "yes" (JR.send this jm_p_1 6)) (equal? "oui" (JR.send this jm_p_1 6))) (Boolean.jm_parseBoolean_1 (JR.send this jm_p_1 6))))
                (jbreak (void)) (jcase110))]
        [jcase110 (lambda () (void)
            (void) (jcase111))]
        [jcase111 (lambda () (void)
                (JR.send (JR.get-field f_tweens (JR.get-field f_state this)) jm_startScale_8 _layer (JR.send this jm_s_1 2) (JR.send this jm_n_1 3) (JR.send this jm_n_1 4) (JR.send this jm_s_1 5) (JR.send (JR.get-field f_state this) jm_sceneTime_0) (JR.round JR.d2l (* (JR.send this jm_n_1 6) (JR.toDouble (if (JR.endsWith (JR.get-field f_type this) "Tween2") 1000 1)))) (or (or (equal? "yes" (JR.send this jm_p_1 7)) (equal? "oui" (JR.send this jm_p_1 7))) (Boolean.jm_parseBoolean_1 (JR.send this jm_p_1 7))))
                (jbreak (void)) (jcase112))]
        [jcase112 (lambda () (void)
                (JR.send (JR.get-field f_tweens (JR.get-field f_state this)) jm_startAngle_7 _layer (JR.send this jm_s_1 2) (JR.send this jm_n_1 3) (JR.send this jm_s_1 4) (JR.send (JR.get-field f_state this) jm_sceneTime_0) (JR.castIntegral 'LONG (JR.send this jm_n_1 5)) (or (equal? "yes" (JR.send this jm_p_1 6)) (equal? "oui" (JR.send this jm_p_1 6))))
                (jbreak (void)) (jcase113))]
        [jcase113 (lambda () (void)
            (void) (jcase114))]
        [jcase114 (lambda () (void)
                (JR.send (JR.get-field f_tweens (JR.get-field f_state this)) jm_startPosition_8 _layer (JR.send this jm_s_1 2) (JR.send this jm_n_1 3) (JR.send this jm_n_1 4) (JR.send this jm_s_1 5) (JR.send (JR.get-field f_state this) jm_sceneTime_0) (JR.castIntegral 'LONG (* (JR.send this jm_n_1 6) (JR.toDouble (if (JR.endsWith (JR.get-field f_type this) "Tween2") 1000 1)))) (or (equal? "yes" (JR.send this jm_p_1 7)) (equal? "oui" (JR.send this jm_p_1 7))))
                (jbreak (void)) (jcase115))]
        [jcase115 (lambda () (void)
            (void) (jcase116))]
        [jcase116 (lambda () (void)
                (JR.send (JR.get-field f_tweens (JR.get-field f_state this)) jm_start_8 _layer (JR.send this jm_s_1 2) (JR.endsWith (JR.get-field f_type this) "XTween2") (JR.send this jm_n_1 3) (JR.send this jm_s_1 4) (JR.send (JR.get-field f_state this) jm_sceneTime_0) (JR.castIntegral 'LONG (* (JR.send this jm_n_1 5) 1000.0)) (or (or (equal? "yes" (JR.send this jm_p_1 6)) (equal? "oui" (JR.send this jm_p_1 6))) (Boolean.jm_parseBoolean_1 (JR.send this jm_p_1 6))))
                (jbreak (void)) (jcase117))]
        [jcase117 (lambda () (void)
            (void) (jcase118))]
        [jcase118 (lambda () (void)
                (JR.send (JR.get-field f_tweens (JR.get-field f_state this)) jm_start_8 _layer (JR.send this jm_s_1 2) (JR.endsWith (JR.get-field f_type this) "XTween") (JR.send this jm_n_1 3) (JR.send this jm_s_1 4) (JR.send (JR.get-field f_state this) jm_sceneTime_0) (JR.castIntegral 'LONG (JR.send this jm_n_1 5)) (or (equal? "yes" (JR.send this jm_p_1 6)) (equal? "oui" (JR.send this jm_p_1 6))))
                (jbreak (void)) (jcase119))]
        [jcase119 (lambda () (void)
            (void) (jcase120))]
        [jcase120 (lambda () (void)
            (void) (jcase121))]
        [jcase121 (lambda () (void)
                (set! _x (if (equal? (JR.get-field f_type this) "SetCenterY") (JR.send _layer jm_getXP_0) (JR.send this jm_centerPosition_3 (JR.send _layer jm_getXP_0) (JR.get-field f_width (JR.get-field f_gdObject _layer)) 1)))
                (set! _y (if (equal? (JR.get-field f_type this) "SetCenterX") (JR.send _layer jm_getYP_0) (JR.send this jm_centerPosition_3 (JR.send _layer jm_getYP_0) (JR.get-field f_height (JR.get-field f_gdObject _layer)) (if (equal? (JR.get-field f_type this) "SetCenter") 3 1))))
                (JR.send _layer jm_setPosition_3 _x _y (JR.send _layer jm_getZP_0))
                (JR.send _layer jm_updateGDObject_1 0)
                (jbreak (void)) (jcase122))]
        [jcase122 (lambda () (void)
                (JR.send (JR.get-field f_platforms (JR.get-field f_state this)) jm_setMaximumSpeed_2 _layer (JR.send this jm_speedValue_2 (JR.send (JR.get-field f_platforms (JR.get-field f_state this)) jm_maximumSpeed_1 _layer) 2))
                (jbreak (void)) (jcase123))]
        [jcase123 (lambda () (void)
                (set! _duration (JR.f32 (JR.send this jm_adjusted_2 (JR.get-field f_animationMixingDuration (JR.get-field f_gdObject _layer)) 1)))
                (when (Float.jm_isFinite_1 _duration)
                    (begin
                    (JR.set-field! f_animationMixingDuration (JR.get-field f_gdObject _layer) (max (JR.f32 0.0) _duration))))
                (jbreak (void)) (jcase124))]
        [jcase124 (lambda () (void)
            (void) (jcase125))]
        [jcase125 (lambda () (void)
                (JR.set-field! f_timeScale (JR.get-field f_gdObject _layer) (JR.f32 (JR.send this jm_speedValue_2 (JR.get-field f_timeScale (JR.get-field f_gdObject _layer)) (if (equal? "ChangeAnimationSpeedScale" (JR.get-field f_type this)) 1 2))))
                (jbreak (void)) (jcase126))]
        [jcase126 (lambda () (void)
            (void) (jcase127))]
        [jcase127 (lambda () (void)
                (JR.send _layer jm_setVisible_1 (equal? (JR.get-field f_type this) "Show"))
                (jbreak (void)) (jcase128))]
        [jcase128 (lambda () (void)
            (void) (jcase129))]
        [jcase129 (lambda () (void)
                (JR.send _layer jm_pauseAnimation_0)
                (jbreak (void)) (jcase130))]
        [jcase130 (lambda () (void)
            (void) (jcase131))]
        [jcase131 (lambda () (void)
                (JR.set-field! f_animationPaused _layer #f)
                (jbreak (void)) (jcase132))]
        [jcase132 (lambda () (void)
                (JR.send _layer jm_changeFrame_1 (JR.castIntegral 'INT (JR.send this jm_n_1 2)))
                (jbreak (void)) (jcase133))]
        [jcase133 (lambda () (void)
            (void) (jcase134))]
        [jcase134 (lambda () (void)
                (set! _animationOperand (if (equal? "ChangeAnimation" (JR.get-field f_type this)) 2 3))
                (when (and (equal? "=" (JR.send this jm_p_1 (JR.i32 (- _animationOperand 1)))) (JR.startsWith (JR.send this jm_p_1 _animationOperand) "\""))
                    (begin
                    (when (JR.send (JR.get-field f_gdObject _layer) jm_setAnimation_1 (JR.send (JR.get-field f_gdObject _layer) jm_getAnimation_1 (JR.send this jm_s_1 _animationOperand)))
                        (begin
                        (JR.send _layer jm_resetAnimation_0)))
                    (jbreak (void))))
                (set! _oldAnimation (JR.get-field f_animation (JR.get-field f_gdObject _layer)))
                (set! _change (JR.castIntegral 'INT (JR.send this jm_n_1 _animationOperand)))
                (set! _nextAnimation 0)
                (let ([jswitch (JR.send this jm_p_1 (JR.i32 (- _animationOperand 1)))]) (let/ec jbreak (letrec (
                [jcase1 (lambda () (void)
                        (set! _nextAnimation (JR.i32 (+ _oldAnimation _change)))
                        (jbreak (void)) (jcase2))]
                [jcase2 (lambda () (void)
                        (set! _nextAnimation (JR.i32 (- _oldAnimation _change)))
                        (jbreak (void)) (jcase3))]
                [jcase3 (lambda () (void)
                        (set! _nextAnimation (JR.i32 (* _oldAnimation _change)))
                        (jbreak (void)) (jcase4))]
                [jcase4 (lambda () (void)
                        (when (= _change 0)
                            (begin
                            (jreturn (void))))
                        (set! _nextAnimation (JR.idiv _oldAnimation _change))
                        (jbreak (void)) (jcase5))]
                [jcase5 (lambda () (void)
                        (set! _nextAnimation _change))]) (cond
                [(or (equal? jswitch "+")) (jcase1)]
                [(or (equal? jswitch "-")) (jcase2)]
                [(or (equal? jswitch "*")) (jcase3)]
                [(or (equal? jswitch "/")) (jcase4)] [else (jcase5)]))))
                (when (JR.send (JR.get-field f_gdObject _layer) jm_setAnimationByIndex_1 _nextAnimation)
                    (begin
                    (JR.send _layer jm_resetAnimation_0)))
                (jbreak (void)) (jcase135))]
        [jcase135 (lambda () (void)
            (void) (jcase136))]
        [jcase136 (lambda () (void)
                (set! _nameIndex (if (equal? (JR.get-field f_type this) "SetAnimationName") 1 3))
                (when (JR.send (JR.get-field f_gdObject _layer) jm_setAnimation_1 (JR.send (JR.get-field f_gdObject _layer) jm_getAnimation_1 (JR.send this jm_s_1 _nameIndex)))
                    (begin
                    (JR.send _layer jm_resetAnimation_0)))
                (jbreak (void)) (jcase137))]
        [jcase137 (lambda () (void)
                (JR.send _layer jm_setText_1 (JR.send this jm_s_1 3))
                (jbreak (void)) (jcase138))]
        [jcase138 (lambda () (void)
            (void) (jcase139))]
        [jcase139 (lambda () (void)
                (JR.send _layer jm_setText_1 (if (equal? "+" (JR.send this jm_p_1 1)) (JR.concat (JR.send _layer jm_Text_0) (JR.str (JR.send this jm_s_1 2))) (JR.send this jm_s_1 2)))
                (jbreak (void)) (jcase140))]
        [jcase140 (lambda () (void)
                (JR.send (JR.get-field f_platforms (JR.get-field f_state this)) jm_jumpSpeed_2 _layer (JR.send this jm_adjusted_2 (JR.send (JR.get-field f_platforms (JR.get-field f_state this)) jm_jumpSpeed_1 _layer) 2))
                (jbreak (void)) (jcase141))]
        [jcase141 (lambda () (void)
                (JR.send (JR.get-field f_platforms (JR.get-field f_state this)) jm_gravity_2 _layer (JR.send this jm_adjusted_2 (JR.send (JR.get-field f_platforms (JR.get-field f_state this)) jm_gravity_1 _layer) 2))
                (jbreak (void)) (jcase142))]
        [jcase142 (lambda () (void)
                (JR.send (JR.get-field f_platforms (JR.get-field f_state this)) jm_maxFall_2 _layer (JR.send this jm_adjusted_2 (JR.send (JR.get-field f_platforms (JR.get-field f_state this)) jm_maxFall_1 _layer) 2))
                (jbreak (void)) (jcase143))]
        [jcase143 (lambda () (void)
                (JR.send (JR.get-field f_platforms (JR.get-field f_state this)) jm_sustain_2 _layer (JR.send this jm_adjusted_2 (JR.send (JR.get-field f_platforms (JR.get-field f_state this)) jm_sustain_1 _layer) 2))
                (jbreak (void)) (jcase144))]
        [jcase144 (lambda () (void)
                (JR.send (JR.get-field f_platforms (JR.get-field f_state this)) jm_jumpHeight_2 _layer (JR.send this jm_n_1 2))
                (jbreak (void)) (jcase145))]
        [jcase145 (lambda () (void)
                (begin
                    (set! _jumpPainters (ArrayList.jnew_0))
                    (JR.send this jm_collect_2 (JR.send this jm_p_1 2) _jumpPainters)
                    (let/ec jbreak (JR.forEach _jumpPainters (lambda (_jumpPainter)
                            (let/ec jcontinue
                        (when (is-a? (JR.get-field f_primitiveDrawing _jumpPainter) (GDPrimitiveDrawing.jclassValue))
                            (begin
                            (JR.send (JR.get-field f_platforms (JR.get-field f_state this)) jm_drawJump_2 _layer (JR.get-field f_primitiveDrawing _jumpPainter))))))))
                    (jbreak (void))) (jcase146))]
        [jcase146 (lambda () (void)
                (when (is-a? (JR.get-field f_primitiveDrawing _layer) (GDPrimitiveDrawing.jclassValue))
                    (begin
                    (JR.send (JR.get-field f_primitiveDrawing _layer) jm_clearShapes_0)))
                (jbreak (void)) (jcase147))]
        [jcase147 (lambda () (void)
                (JR.send (JR.get-field f_platforms (JR.get-field f_state this)) jm_allowJump_1 _layer)
                (jbreak (void)) (jcase148))]
        [jcase148 (lambda () (void)
                (JR.send (JR.get-field f_platforms (JR.get-field f_state this)) jm_control_2 _layer (JR.send this jm_s_1 2))
                (jbreak (void)) (jcase149))]
        [jcase149 (lambda () (void)
                (begin
                    (set! _destination (JR.send this jm_s_1 1))
                    (set! _anyType (JR.get-field f_gdObject _layer))
                    (when (equal? _destination (JR.get-field f_gdLayerName _anyType))
                        (begin
                        (jbreak (void))))
                    (set! _offset (JR.send (JR.get-field f_state this) jm_layerDepthOffset_1 _destination))
                    (JR.set-field! f_gdLayerName _anyType _destination)
                    (when (or (> _offset 200) (> (JR.get-field f_placementDepthBase _anyType) 200))
                        (begin
                        (set! _logical (JR.i32 (- (JR.get-field f_zOrder _anyType) (JR.get-field f_placementDepthBase _anyType))))
                        (JR.set-field! f_placementDepthBase _anyType _offset)
                        (JR.set-field! f_zOrder _anyType (JR.i32 (+ _logical _offset)))
                        (when (not (= (JR.send _layer jm_getZP_0) (JR.get-field f_zOrder _anyType)))
                            (begin
                            (JR.send _layer jm_setPosition_3 (JR.send _layer jm_getXP_0) (JR.send _layer jm_getYP_0) (JR.get-field f_zOrder _anyType))
                            (JR.send (JR.get-field f_state this) jm_updateDepth_1 _layer)))))
                    (jbreak (void))) (jcase150))]
        [jcase150 (lambda () (void)
            (void) (jcase151))]
        [jcase151 (lambda () (void)
                (when (and (equal? "+" (JR.send this jm_p_1 1)) (equal? "+" (JR.send this jm_p_1 3)))
                    (begin
                    (JR.send (JR.get-field f_eventForces (JR.get-field f_state this)) jm_moveBy_4 _layer (JR.send this jm_n_1 2) (JR.send this jm_n_1 4) (JR.get-field f_timeDelta (JR.get-field f_globalsGameTickTimeDelayHelper (JR.get-field f_util this))))
                    (jbreak (void))))
                (set! _nextX (JR.castIntegral 'INT (* (JR.send this jm_n_1 2) (JR.toDouble (if (equal? "*" (JR.send this jm_p_1 1)) (JR.send (JR.get-field f_gdObject _layer) jm_X_0) 1)))))
                (set! _nextY (JR.castIntegral 'INT (* (JR.send this jm_n_1 4) (JR.toDouble (if (equal? "*" (JR.send this jm_p_1 3)) (JR.send (JR.get-field f_gdObject _layer) jm_Y_0) 1)))))
                (JR.send (JR.get-field f_gdObject _layer) jm_setX_1 _nextX)
                (JR.send (JR.get-field f_gdObject _layer) jm_setY_1 _nextY)
                (JR.send _layer jm_updatePosition_0)
                (jbreak (void)) (jcase152))]
        [jcase152 (lambda () (void)
            (void) (jcase153))]
        [jcase153 (lambda () (void)
            (void) (jcase154))]
        [jcase154 (lambda () (void)
            (void) (jcase155))]
        [jcase155 (lambda () (void)
                (set! _horizontal (or (equal? (JR.get-field f_type this) "MettreX") (equal? (JR.get-field f_type this) "SetX")))
                (set! _current (if _horizontal (JR.send (JR.get-field f_gdObject _layer) jm_X_0) (JR.send (JR.get-field f_gdObject _layer) jm_Y_0)))
                (set! _operand (JR.send this jm_n_1 2))
                (set! _result 0)
                (let ([jswitch (JR.send this jm_p_1 1)]) (let/ec jbreak (letrec (
                [jcase1 (lambda () (void)
                    (void) (jcase2))]
                [jcase2 (lambda () (void)
                        (set! _result (JR.castIntegral 'INT _operand))
                        (jbreak (void)) (jcase3))]
                [jcase3 (lambda () (void)
                        (set! _result (JR.castIntegral 'INT (+ (JR.toDouble _current) _operand)))
                        (jbreak (void)) (jcase4))]
                [jcase4 (lambda () (void)
                        (set! _result (JR.castIntegral 'INT (- (JR.toDouble _current) _operand)))
                        (jbreak (void)) (jcase5))]
                [jcase5 (lambda () (void)
                        (set! _result (JR.castIntegral 'INT (* (JR.toDouble _current) _operand)))
                        (jbreak (void)) (jcase6))]
                [jcase6 (lambda () (void)
                        (when (= _operand 0.0)
                            (begin
                            (jreturn (void))))
                        (set! _result (JR.castIntegral 'INT (JR.fdiv (JR.toDouble _current) _operand)))
                        (jbreak (void)) (jcase7))]
                [jcase7 (lambda () (void)
                        (raise (JR.newException "IllegalArgumentException" (JR.send this jm_p_1 1))))]) (cond
                [(or (equal? jswitch "=")) (jcase1)]
                [(or (equal? jswitch "")) (jcase2)]
                [(or (equal? jswitch "+")) (jcase3)]
                [(or (equal? jswitch "-")) (jcase4)]
                [(or (equal? jswitch "*")) (jcase5)]
                [(or (equal? jswitch "/")) (jcase6)] [else (jcase7)]))))
                (if _horizontal
                    (begin
                    (JR.send (JR.get-field f_gdObject _layer) jm_setX_1 _result))
                    (begin
                    (JR.send (JR.get-field f_gdObject _layer) jm_setY_1 _result)))
                (JR.send _layer jm_updatePosition_0)
                (jbreak (void)) (jcase156))]
        [jcase156 (lambda () (void)
                (JR.send (JR.get-field f_video (JR.get-field f_gdObject _layer)) jm_play_0)
                (jbreak (void)) (jcase157))]
        [jcase157 (lambda () (void)
                (JR.send (JR.get-field f_video (JR.get-field f_gdObject _layer)) jm_pause_0)
                (jbreak (void)) (jcase158))]
        [jcase158 (lambda () (void)
                (JR.send (JR.get-field f_video (JR.get-field f_gdObject _layer)) jm_mute_1 (or (JR.equalsIgnoreCase "yes" (JR.send this jm_p_1 1)) (JR.equalsIgnoreCase "true" (JR.send this jm_p_1 1))))
                (jbreak (void)) (jcase159))]
        [jcase159 (lambda () (void)
                (JR.send (JR.get-field f_video (JR.get-field f_gdObject _layer)) jm_loop_1 (or (JR.equalsIgnoreCase "yes" (JR.send this jm_p_1 1)) (JR.equalsIgnoreCase "true" (JR.send this jm_p_1 1))))
                (jbreak (void)) (jcase160))]
        [jcase160 (lambda () (void)
                (JR.send (JR.get-field f_video (JR.get-field f_gdObject _layer)) jm_volume_1 (JR.send this jm_adjusted_2 (JR.send (JR.get-field f_video (JR.get-field f_gdObject _layer)) jm_volume_0) 1))
                (jbreak (void)) (jcase161))]
        [jcase161 (lambda () (void)
                (JR.send (JR.get-field f_video (JR.get-field f_gdObject _layer)) jm_seek_1 (JR.send this jm_adjusted_2 (JR.send (JR.get-field f_video (JR.get-field f_gdObject _layer)) jm_time_0) 1))
                (jbreak (void)) (jcase162))]
        [jcase162 (lambda () (void)
            (void) (jcase163))]
        [jcase163 (lambda () (void)
                (set! _field (if (JR.contains (JR.send this jm_p_1 1) "[") (JR.send this jm_structurePath_1 (JR.send this jm_p_1 1)) (JR.send this jm_p_1 1)))
                (set! _number (JR.send this jm_n_1 3))
                (set! _priorNumber (if (or (equal? "=" (JR.send this jm_p_1 2)) (not (JR.send (JR.get-field f_variables this) jm_has_2 (JR.get-field f_gdObject _layer) _field))) 0 (JR.toDouble (JR.send (JR.get-field f_variables this) jm_get_2 (JR.get-field f_gdObject _layer) _field))))
                (set! _updated 0.0)
                (let ([jswitch (JR.send this jm_p_1 2)]) (let/ec jbreak (letrec (
                [jcase1 (lambda () (void)
                        (set! _updated (+ _priorNumber _number))
                        (jbreak (void)) (jcase2))]
                [jcase2 (lambda () (void)
                        (set! _updated (- _priorNumber _number))
                        (jbreak (void)) (jcase3))]
                [jcase3 (lambda () (void)
                        (set! _updated (* _priorNumber _number))
                        (jbreak (void)) (jcase4))]
                [jcase4 (lambda () (void)
                        (when (= _number 0.0)
                            (begin
                            (jreturn (void))))
                        (set! _updated (JR.fdiv _priorNumber _number))
                        (jbreak (void)) (jcase5))]
                [jcase5 (lambda () (void)
                        (set! _updated _number))]) (cond
                [(or (equal? jswitch "+")) (jcase1)]
                [(or (equal? jswitch "-")) (jcase2)]
                [(or (equal? jswitch "*")) (jcase3)]
                [(or (equal? jswitch "/")) (jcase4)] [else (jcase5)]))))
                (JR.send (JR.get-field f_variables this) jm_set_3 (JR.get-field f_gdObject _layer) _field _updated)
                (jbreak (void)) (jcase164))]
        [jcase164 (lambda () (void)
            (void) (jcase165))]
        [jcase165 (lambda () (void)
            (void) (jcase166))]
        [jcase166 (lambda () (void)
                (JR.send this jm_bounce_1 _layer)
                (jbreak (void)) (jcase167))]
        [jcase167 (lambda () (void)
                (JR.send (JR.send _layer jm_control_0) jm_setMaximum_1 (JR.send this jm_adjusted_2 (JR.send (JR.send _layer jm_control_0) jm_maximum_0) 1))
                (jbreak (void)) (jcase168))]
        [jcase168 (lambda () (void)
                (when (JR.send (JR.get-field f_viewControl _layer) jm_isMeter_0)
                    (begin
                    (JR.send (JR.send _layer jm_control_0) jm_setValue_1 (JR.send this jm_adjusted_2 (JR.send (JR.send _layer jm_control_0) jm_value_0) 1))
                    (jbreak (void))))
                (JR.send _layer jm_setBarValue_1 (JR.send this jm_adjusted_2 (JR.send _layer jm_barValue_0) 1))
                (jbreak (void)) (jcase169))]
        [jcase169 (lambda () (void)
                (JR.send _layer jm_setBarValue_1 (JR.send this jm_adjusted_2 (JR.send _layer jm_barValue_0) 1))
                (jbreak (void)) (jcase170))]
        [jcase170 (lambda () (void)
                (JR.send (JR.get-field f_abilities _layer) jm_add_6 (JR.send this jm_s_1 1) (JR.send this jm_s_1 2) (JR.send this jm_s_1 3) (JR.send this jm_s_1 4) (JR.send this jm_n_1 5) (JR.castIntegral 'INT (JR.send this jm_n_1 6)))
                (jbreak (void)) (jcase171))]
        [jcase171 (lambda () (void)
                (JR.send (JR.get-field f_abilities _layer) jm_lock_2 (JR.send this jm_s_1 1) (or (or (equal? "yes" (JR.send this jm_p_1 2)) (equal? "oui" (JR.send this jm_p_1 2))) (Boolean.jm_parseBoolean_1 (JR.send this jm_p_1 2))))
                (jbreak (void)) (jcase172))]
        [jcase172 (lambda () (void)
                (JR.send (JR.get-field f_abilities _layer) jm_highlight_2 (JR.send this jm_s_1 1) (or (or (equal? "yes" (JR.send this jm_p_1 2)) (equal? "oui" (JR.send this jm_p_1 2))) (Boolean.jm_parseBoolean_1 (JR.send this jm_p_1 2))))
                (jbreak (void)) (jcase173))]
        [jcase173 (lambda () (void)
                (JR.send (JR.get-field f_abilities _layer) jm_reset_0)
                (jbreak (void)) (jcase174))]
        [jcase174 (lambda () (void)
                (JR.send _layer jm_setScore_1 (JR.send this jm_adjusted_2 (JR.send _layer jm_score_0) 1))
                (jbreak (void)) (jcase175))]
        [jcase175 (lambda () (void)
                (when (JR.send (JR.get-field f_gdObject _layer) jm_setAnimation_1 (JR.send (JR.get-field f_gdObject _layer) jm_getAnimation_1 (JR.send this jm_s_1 1)))
                    (begin
                    (JR.send _layer jm_resetAnimation_0)))
                (jbreak (void)) (jcase176))]
        [jcase176 (lambda () (void)
                (JR.set-field! f_fontPixels (JR.send _layer jm_textStyle_0) (JR.send this jm_adjusted_2 (JR.get-field f_fontPixels (JR.send _layer jm_textStyle_0)) 1))
                (JR.send (JR.send _layer jm_textStyle_0) jm_refreshDimensions_0)
                (jbreak (void)) (jcase177))]
        [jcase177 (lambda () (void)
                (JR.set-field! f_fontScale (JR.send _layer jm_textStyle_0) (abs (JR.send this jm_adjusted_2 (JR.get-field f_fontScale (JR.send _layer jm_textStyle_0)) 1)))
                (JR.send (JR.send _layer jm_textStyle_0) jm_refreshDimensions_0)
                (jbreak (void)) (jcase178))]
        [jcase178 (lambda () (void)
                (JR.set-field! f_naturalWrap (JR.send _layer jm_textStyle_0) (JR.send this jm_adjusted_2 (JR.get-field f_naturalWrap (JR.send _layer jm_textStyle_0)) 1))
                (JR.send (JR.send _layer jm_textStyle_0) jm_refreshDimensions_0)
                (jbreak (void)) (jcase179))]
        [jcase179 (lambda () (void)
                (JR.set-field! f_wrap (JR.send _layer jm_textStyle_0) (max 0 (JR.castIntegral 'INT (JR.send this jm_adjusted_2 (JR.get-field f_wrap (JR.send _layer jm_textStyle_0)) 1))))
                (jbreak (void)) (jcase180))]
        [jcase180 (lambda () (void)
                (JR.set-field! f_color (JR.send _layer jm_textStyle_0) (GDRichText.jm_rgb_1 (JR.send this jm_s_1 1)))
                (jbreak (void)) (jcase181))]
        [jcase181 (lambda () (void)
            (void) (jcase182))]
        [jcase182 (lambda () (void)
            (void) (jcase183))]
        [jcase183 (lambda () (void)
            (void) (jcase184))]
        [jcase184 (lambda () (void)
            (void) (jcase185))]
        [jcase185 (lambda () (void)
            (void) (jcase186))]
        [jcase186 (lambda () (void)
                (JR.send this jm_orbit_1 _layer)
                (jbreak (void)) (jcase187))]
        [jcase187 (lambda () (void)
            (void) (jcase188))]
        [jcase188 (lambda () (void)
                (JR.set-field! f_scaleY (JR.get-field f_gdObject _layer) (JR.f32 (max 0 (JR.send this jm_adjusted_2 (JR.get-field f_scaleY (JR.get-field f_gdObject _layer)) (if (equal? (JR.get-field f_type this) "ChangeScaleHeight") 1 2)))))
                (JR.send _layer jm_setScalable_0)
                (JR.send _layer jm_updateGDObject_1 0)
                (JR.send _layer jm_updateSize_0)
                (jbreak (void)) (jcase189))]
        [jcase189 (lambda () (void)
            (void) (jcase190))]
        [jcase190 (lambda () (void)
                (JR.send _layer jm_setScaleWidth_1 (JR.f32 (max 0 (JR.send this jm_adjusted_2 (JR.get-field f_scaleX (JR.get-field f_gdObject _layer)) (if (equal? (JR.get-field f_type this) "ChangeScaleWidth") 1 2)))))
                (jbreak (void)) (jcase191))]
        [jcase191 (lambda () (void)
                (set! _scaleValue (JR.f32 (JR.send this jm_n_1 2)))
                (JR.set-field! f_scaleX (JR.get-field f_gdObject _layer) _scaleValue)
                (JR.set-field! f_scaleY (JR.get-field f_gdObject _layer) _scaleValue)
                (JR.send _layer jm_updateSize_0)
                (jbreak (void)) (jcase192))]
        [jcase192 (lambda () (void)
                (JR.set-field! f_unlocked (JR.get-field f_selector _layer) (JR.castIntegral 'INT (JR.send this jm_adjusted_2 (JR.get-field f_unlocked (JR.get-field f_selector _layer)) 1)))
                (jbreak (void)) (jcase193))]
        [jcase193 (lambda () (void)
                (set! _starPath (JR.send this jm_structurePath_1 (JR.send this jm_p_1 1)))
                (set! _stars (JR.send (JR.get-field f_variables this) jm_get_2 (JR.send this jm_owner_1 _starPath) _starPath))
                (when (vector? _stars)
                    (begin
                    (JR.send (JR.get-field f_selector _layer) jm_setStars_1 _stars)))
                (jbreak (void)) (jcase194))]
        [jcase194 (lambda () (void)
                (JR.send (JR.get-field f_selector _layer) jm_goToLevel_1 (JR.castIntegral 'INT (JR.send this jm_n_1 1)))
                (jbreak (void)) (jcase195))]
        [jcase195 (lambda () (void)
            (void) (jcase196))]
        [jcase196 (lambda () (void)
                (set! _operandZ (JR.send this jm_n_1 2))
                (JR.set-field! f_zOrder (JR.get-field f_gdObject _layer) (JR.castIntegral 'INT (if (equal? "+" (JR.send this jm_p_1 1)) (+ (JR.toDouble (JR.get-field f_zOrder (JR.get-field f_gdObject _layer))) _operandZ) (if (equal? "-" (JR.send this jm_p_1 1)) (- (JR.toDouble (JR.get-field f_zOrder (JR.get-field f_gdObject _layer))) _operandZ) _operandZ))))
                (when (equal? "=" (JR.send this jm_p_1 1))
                    (begin
                    (JR.update! (JR.get-field f_zOrder (JR.get-field f_gdObject _layer)) jold (JR.i32 (+ jold (JR.get-field f_placementDepthBase (JR.get-field f_gdObject _layer)))))))
                (when (not (= (JR.send _layer jm_getZP_0) (JR.get-field f_zOrder (JR.get-field f_gdObject _layer))))
                    (begin
                    (JR.send _layer jm_moveDXYZ_3 0 0 (JR.i32 (- (JR.get-field f_zOrder (JR.get-field f_gdObject _layer)) (JR.send _layer jm_getZP_0))))
                    (JR.send (JR.get-field f_state this) jm_updateDepth_1 _layer)))
                (jbreak (void)) (jcase197))]
        [jcase197 (lambda () (void)
                (set! _hitArgs (vector (JR.get-field f_healthDefaults this) _layer (JR.send this jm_p_1 1) (JR.send this jm_n_1 2) (JR.send this jm_p_1 3) (JR.send this jm_p_1 4)))
                (JR.send (JR.send (JR.get-field f_behaviorExpressions this) jm_get_1 (JR.get-field f_type this)) jm_processExtensionParams_4 _hitArgs (JR.newTypedArray #\I 0 6) (JR.newTypedArray #\J 0 6) (JR.newTypedArray #\F 0.0 6))
                (jbreak (void)) (jcase198))]
        [jcase198 (lambda () (void)
                (set! _healthArgs (vector "" _layer (JR.send this jm_p_1 1) (JR.send this jm_n_1 2)))
                (JR.send (JR.send (JR.get-field f_behaviorExpressions this) jm_get_1 (JR.get-field f_type this)) jm_processExtensionParams_4 _healthArgs (JR.newTypedArray #\I 0 4) (JR.newTypedArray #\J 0 4) (JR.newTypedArray #\F 0.0 4))
                (jbreak (void)) (jcase199))]
        [jcase199 (lambda () (void)
                (JR.send (JR.send (JR.get-field f_gdObject _layer) jm_turret_1 (JR.send this jm_p_1 1)) jm_moveClockwise_0)
                (jbreak (void)) (jcase200))]
        [jcase200 (lambda () (void)
                (JR.send (JR.send (JR.get-field f_gdObject _layer) jm_turret_1 (JR.send this jm_p_1 1)) jm_moveCounterClockwise_0)
                (jbreak (void)) (jcase201))]
        [jcase201 (lambda () (void)
                (JR.send (JR.send (JR.get-field f_gdObject _layer) jm_turret_1 (JR.send this jm_p_1 1)) jm_moveToward_4 (JR.get-field f_gdObject _layer) (JR.send this jm_n_1 2) (JR.send this jm_n_1 3) (JR.send this jm_n_1 4))
                (jbreak (void)) (jcase202))]
        [jcase202 (lambda () (void)
                (JR.send (JR.send (JR.get-field f_gdObject _layer) jm_turret_1 (JR.send this jm_p_1 1)) jm_aimToward_3 _layer (JR.send this jm_n_1 2) (JR.send this jm_n_1 3))
                (jbreak (void)) (jcase203))]
        [jcase203 (lambda () (void)
                (JR.send (JR.send (JR.get-field f_gdObject _layer) jm_turret_1 (JR.send this jm_p_1 1)) jm_aim_2 _layer (JR.send this jm_n_1 2))
                (jbreak (void)) (jcase204))]
        [jcase204 (lambda () (void)
                (begin
                    (set! _centers (ArrayList.jnew_0))
                    (JR.send this jm_collect_2 (JR.send this jm_p_1 1) _centers)
                    (when (JR.send _centers jm_isEmpty_0)
                        (begin
                        (jbreak (void))))
                    (set! _pivot (JR.get-field f_gdObject (JR.send this jm_sourceLayer_1 _centers)))
                    (set! _radius (JR.send this jm_n_1 2))
                    (set! _bearing (toRadians (JR.send this jm_n_1 3)))
                    (JR.send _layer jm_setPosition_3 (JR.i32 (- (JR.castIntegral 'INT (JR.round JR.d2l (+ (JR.toDouble (JR.send _pivot jm_CenterX_0)) (* _radius (cos _bearing))))) (JR.idiv (JR.get-field f_width (JR.get-field f_gdObject _layer)) 2))) (JR.i32 (- (JR.castIntegral 'INT (JR.round JR.d2l (+ (JR.toDouble (JR.send _pivot jm_CenterY_0)) (* _radius (sin _bearing))))) (JR.idiv (JR.get-field f_height (JR.get-field f_gdObject _layer)) 2))) (JR.send _layer jm_getZP_0))
                    (JR.send _layer jm_updateGDObject_1 0)
                    (jbreak (void))) (jcase205))]
        [jcase205 (lambda () (void)
                (begin
                    (set! _radius (JR.send this jm_n_1 3))
                    (set! _bearing (toRadians (JR.send this jm_n_1 4)))
                    (JR.send _layer jm_setPosition_3 (JR.i32 (- (JR.castIntegral 'INT (JR.round JR.d2l (+ (JR.send this jm_n_1 1) (* _radius (cos _bearing))))) (JR.idiv (JR.get-field f_width (JR.get-field f_gdObject _layer)) 2))) (JR.i32 (- (JR.castIntegral 'INT (JR.round JR.d2l (+ (JR.send this jm_n_1 2) (* _radius (sin _bearing))))) (JR.idiv (JR.get-field f_height (JR.get-field f_gdObject _layer)) 2))) (JR.send _layer jm_getZP_0))
                    (JR.send _layer jm_updateGDObject_1 0)
                    (jbreak (void))) (jcase206))]
        [jcase206 (lambda () (void)
                (JR.send (JR.get-field f_attracted (JR.get-field f_state this)) jm_remove_1 _layer)
                (jbreak (void)) (jcase207))]
        [jcase207 (lambda () (void)
                (set! _magnets (ArrayList.jnew_0))
                (JR.send this jm_collect_2 (JR.send this jm_p_1 2) _magnets)
                (when (JR.send _magnets jm_isEmpty_0)
                    (begin
                    (jbreak (void))))
                (set! _magnet (JR.send this jm_sourceLayer_1 _magnets))
                (set! _magneticX (JR.toDouble (JR.i32 (- (JR.send (JR.get-field f_gdObject _magnet) jm_CenterX_0) (JR.send (JR.get-field f_gdObject _layer) jm_CenterX_0)))))
                (set! _magneticY (JR.toDouble (JR.i32 (- (JR.send (JR.get-field f_gdObject _magnet) jm_CenterY_0) (JR.send (JR.get-field f_gdObject _layer) jm_CenterY_0)))))
                (set! _separation (hypot _magneticX _magneticY))
                (when (< _separation (JR.send this jm_n_1 3))
                    (begin
                    (JR.send (JR.get-field f_attracted (JR.get-field f_state this)) jm_put_2 _layer #t)))
                (when (JR.send (JR.get-field f_attracted (JR.get-field f_state this)) jm_containsKey_1 _layer)
                    (begin
                    (if (or (= _separation 0.0) (GDInstruction.jm_intersects_2 _layer _magnet))
                        (begin
                        (JR.send (JR.get-field f_eventForces (JR.get-field f_state this)) jm_stop_1 _layer))
                        (begin
                        (set! _speed (JR.send this jm_n_1 4))
                        (when (Double.jm_isFinite_1 _speed)
                            (begin
                            (JR.send (JR.get-field f_eventForces (JR.get-field f_state this)) jm_impulse_4 _layer (toDegrees (atan2 _magneticY _magneticX)) _speed (JR.get-field f_timeDelta (JR.get-field f_globalsGameTickTimeDelayHelper (JR.get-field f_util this))))))))
                    (when (and (and (not (equal? "yes" (JR.send this jm_p_1 5))) (not (Boolean.jm_parseBoolean_1 (JR.send this jm_p_1 5)))) (>= _separation (JR.send this jm_n_1 3)))
                        (begin
                        (JR.send (JR.get-field f_attracted (JR.get-field f_state this)) jm_remove_1 _layer)))))
                (jbreak (void)) (jcase208))]
        [jcase208 (lambda () (void)
                (JR.send (JR.get-field f_rectanglePath _layer) jm_toggle_0)
                (jbreak (void)) (jcase209))]
        [jcase209 (lambda () (void)
                (JR.send (JR.get-field f_rectanglePath _layer) jm_corner_1 (JR.send this jm_s_1 2))
                (jbreak (void)) (jcase210))]
        [jcase210 (lambda () (void)
            (void) (jcase211))]
        [jcase211 (lambda () (void)
            (void) (jcase212))]
        [jcase212 (lambda () (void)
            (void) (jcase213))]
        [jcase213 (lambda () (void)
            (void) (jcase214))]
        [jcase214 (lambda () (void)
            (void) (jcase215))]
        [jcase215 (lambda () (void)
                (JR.send (JR.get-field f_rectanglePath _layer) jm_set_2 (JR.substring (JR.get-field f_type this) (JR.i32 (+ (JR.lastIndexOf (JR.get-field f_type this) (char->integer #\:)) 1))) (JR.send this jm_n_1 2))
                (jbreak (void)) (jcase216))]
        [jcase216 (lambda () (void)
                (JR.send (JR.get-field f_curves (JR.get-field f_state this)) jm_assign_3 _layer (JR.send this jm_s_1 2) (or (equal? "yes" (JR.send this jm_p_1 4)) (equal? "true" (JR.send this jm_p_1 4))))
                (jbreak (void)) (jcase217))]
        [jcase217 (lambda () (void)
                (JR.send (JR.get-field f_curves (JR.get-field f_state this)) jm_position_2 _layer (JR.send this jm_n_1 3))
                (jbreak (void)) (jcase218))]
        [jcase218 (lambda () (void)
                (JR.send (JR.get-field f_curves (JR.get-field f_state this)) jm_accelerate_3 _layer (JR.send this jm_n_1 2) (JR.send this jm_n_1 3))
                (jbreak (void)) (jcase219))]
        [jcase219 (lambda () (void)
            (void) (jcase220))]
        [jcase220 (lambda () (void)
            (void) (jcase221))]
        [jcase221 (lambda () (void)
                (set! _destinations (ArrayList.jnew_0))
                (JR.send this jm_collect_2 (JR.send this jm_p_1 1) _destinations)
                (when (JR.send _destinations jm_isEmpty_0)
                    (begin
                    (jbreak (void))))
                (set! _target (JR.get-field f_gdObject (JR.send _destinations jm_get_1 0)))
                (set! _heading (toDegrees (atan2 (JR.i32 (- (JR.send _target jm_CenterY_0) (JR.send (JR.get-field f_gdObject _layer) jm_CenterY_0))) (JR.i32 (- (JR.send _target jm_CenterX_0) (JR.send (JR.get-field f_gdObject _layer) jm_CenterX_0))))))
                (when (equal? "TourneVers" (JR.get-field f_type this))
                    (begin
                    (when (or (not (= (JR.send _target jm_CenterX_0) (JR.send (JR.get-field f_gdObject _layer) jm_CenterX_0))) (not (= (JR.send _target jm_CenterY_0) (JR.send (JR.get-field f_gdObject _layer) jm_CenterY_0))))
                        (begin
                        (JR.send (JR.get-field f_gdObject _layer) jm_setAngle_2 (JR.castIntegral 'SHORT (JR.round JR.d2l _heading)) _layer)))
                    (jbreak (void))))
                (if (= (JR.send this jm_n_1 3) 0.0)
                    (begin
                    (JR.send (JR.get-field f_eventForces (JR.get-field f_state this)) jm_impulse_4 _layer _heading (JR.send this jm_n_1 2) (JR.get-field f_timeDelta (JR.get-field f_globalsGameTickTimeDelayHelper (JR.get-field f_util this)))))
                    (if (and (equal? (JR.get-field f_type this) "AddForceTowardObject") (equal? "1" (JR.send this jm_p_1 3)))
                    (begin
                    (JR.send (JR.get-field f_eventForces (JR.get-field f_state this)) jm_add_3 _layer _heading (JR.send this jm_n_1 2)))
                    (begin
                    (JR.send _layer jm_AddForceUsingPolarCoordinates_3 _heading (JR.send this jm_n_1 2) (JR.send this jm_n_1 3)))))
                (jbreak (void)) (jcase222))]
        [jcase222 (lambda () (void)
                (if (and (or (or (JR.get-field f_accumulatedForce this) (JR.get-field f_createdOrbitTarget this)) (JR.contains (JR.send this jm_p_1 2) ".Value(")) (not (= (JR.send this jm_n_1 3) 0.0)))
                    (begin
                    (JR.send (JR.get-field f_eventForces (JR.get-field f_state this)) jm_add_3 _layer (JR.send this jm_n_1 1) (JR.send this jm_n_1 2)))
                    (if (and (= (JR.send this jm_n_1 3) 0.0) (not (JR.contains (JR.send this jm_p_1 1) "LinearVelocityAngle(")))
                    (begin
                    (JR.send (JR.get-field f_eventForces (JR.get-field f_state this)) jm_impulse_4 _layer (JR.send this jm_n_1 1) (JR.send this jm_n_1 2) (JR.get-field f_timeDelta (JR.get-field f_globalsGameTickTimeDelayHelper (JR.get-field f_util this)))))
                    (begin
                    (JR.send _layer jm_AddForceUsingPolarCoordinates_3 (if (JR.contains (JR.send this jm_p_1 1) "LinearVelocityAngle(") (JR.toDouble (JR.send _layer jm_linearVelocityAngle_0)) (JR.send this jm_n_1 1)) (JR.send this jm_n_1 2) (JR.send this jm_n_1 3)))))
                (jbreak (void)) (jcase223))]
        [jcase223 (lambda () (void)
                (set! _forceX (JR.send this jm_n_1 1))
                (set! _forceY (JR.send this jm_n_1 2))
                (if (equal? "1" (JR.send this jm_p_1 3))
                    (begin
                    (JR.send (JR.get-field f_eventForces (JR.get-field f_state this)) jm_setVelocity_3 _layer _forceX _forceY))
                    (begin
                    (JR.send (JR.get-field f_eventForces (JR.get-field f_state this)) jm_impulseXY_5 _layer _forceX _forceY (JR.get-field f_timeDelta (JR.get-field f_globalsGameTickTimeDelayHelper (JR.get-field f_util this))) (JR.send (JR.get-field f_state this) jm_frameIndex_0))))
                (jbreak (void)) (jcase224))]
        [jcase224 (lambda () (void)
                (when (JR.get-field f_unlinkOnDelete this)
                    (begin
                    (GDInstruction.jm_unlinkAll_1 _layer)))
                (JR.send (JR.get-field f_state this) jm_forgetStroke_1 _layer)
                (JR.send (JR.get-field f_flock (JR.get-field f_state this)) jm_remove_1 _layer)
                (JR.send _layer jm_setDestroyed_1 #t)
                (jbreak (void)) (jcase225))]
        [jcase225 (lambda () (void)
            (void) (jcase226))]
        [jcase226 (lambda () (void)
                (JR.send (JR.get-field f_state this) jm_pauseObjectTimer_3 _layer (JR.send this jm_s_1 1) (equal? "PauseObjectTimer" (JR.get-field f_type this)))
                (jbreak (void)) (jcase227))]
        [jcase227 (lambda () (void)
                (JR.send (JR.get-field f_state this) jm_removeObjectTimer_2 _layer (JR.send this jm_s_1 1))
                (jbreak (void)) (jcase228))]
        [jcase228 (lambda () (void)
                (JR.send (JR.get-field f_state this) jm_resetObjectTimer_2 _layer (JR.send this jm_s_1 1))
                (jbreak (void)) (jcase229))]
        [jcase229 (lambda () (void)
                (JR.set-field! f_pathOverlay _layer (JR.get-field f_paths (JR.get-field f_state this)))
                (jbreak (void)) (jcase230))]
        [jcase230 (lambda () (void)
                (JR.send (JR.get-field f_paths (JR.get-field f_state this)) jm_setSpeedLimit_2 _layer (JR.send this jm_adjusted_2 (JR.send (JR.get-field f_paths (JR.get-field f_state this)) jm_limit_1 _layer) 2))
                (jbreak (void)) (jcase231))]
        [jcase231 (lambda () (void)
                (set! _walking (JR.send (JR.get-field f_topDown (JR.get-field f_state this)) jm_moving_1 _layer))
                (set! _navigating (and (JR.send (JR.get-field f_state this) jm_enabled_2 _layer (JR.send this jm_p_1 2)) (> (JR.send (JR.get-field f_navigation (JR.get-field f_state this)) jm_distanceSquared_1 _layer) 9)))
                (JR.send (JR.get-field f_state this) jm_enableBehavior_3 _layer (JR.send this jm_p_1 4) _walking)
                (JR.send (JR.get-field f_state this) jm_enableBehavior_3 _layer (JR.send this jm_p_1 5) _navigating)
                (when (and (and (not _walking) (not _navigating)) (JR.send (JR.get-field f_gdObject _layer) jm_setAnimation_1 (JR.send (JR.get-field f_gdObject _layer) jm_getAnimation_1 "Idle")))
                    (begin
                    (JR.send _layer jm_resetAnimation_0)))
                (jbreak (void)) (jcase232))]
        [jcase232 (lambda () (void)
                (when (JR.send (JR.get-field f_state this) jm_enabled_2 _layer (JR.send this jm_p_1 1))
                    (begin
                    (JR.send (JR.get-field f_navigation (JR.get-field f_state this)) jm_destination_3 _layer (JR.castIntegral 'INT (JR.round JR.d2l (JR.send this jm_n_1 2))) (JR.castIntegral 'INT (JR.round JR.d2l (JR.send this jm_n_1 3))))))
                (jbreak (void)) (jcase233))]
        [jcase233 (lambda () (void)
                (JR.send (JR.get-field f_paths (JR.get-field f_state this)) jm_destination_3 _layer (JR.castIntegral 'INT (JR.send this jm_n_1 3)) (JR.castIntegral 'INT (JR.send this jm_n_1 4)))
                (jbreak (void)) (jcase234))]
        [jcase234 (lambda () (void)
                (when (not (JR.send (JR.get-field f_creationBindings this) jm_isEmpty_0))
                    (begin
                    (JR.send (JR.get-field f_state this) jm_activateJoystick_2 _layer (JR.send (JR.get-field f_creationBindings this) jm_get_1 0))))
                (jbreak (void)) (jcase235))]
        [jcase235 (lambda () (void)
                (set! _fromAngle (JR.toDouble (JR.send (JR.get-field f_gdObject _layer) jm_Angle_0)))
                (set! _angleDistance (IEEEremainder (- (JR.send this jm_n_1 1) _fromAngle) 360))
                (set! _turnLimit (if (= (JR.send this jm_n_1 2) 0.0) 180 (* (abs (JR.send this jm_n_1 2)) (JR.send (JR.get-field f_util this) jm_TimeDelta_0))))
                (JR.send (JR.get-field f_gdObject _layer) jm_setAngle_2 (JR.castIntegral 'SHORT (JR.round JR.d2i (+ _fromAngle (max (- _turnLimit) (min _turnLimit _angleDistance))))) _layer)
                (jbreak (void)) (jcase236))]
        [jcase236 (lambda () (void)
                (JR.send _layer jm_setUnits_1 (JR.send this jm_n_1 2))
                (jbreak (void)) (jcase237))]
        [jcase237 (lambda () (void)
                (JR.set-field! f_textureOffsetX _layer (JR.send this jm_adjusted_2 (JR.get-field f_textureOffsetX _layer) 1))
                (jbreak (void)) (jcase238))]
        [jcase238 (lambda () (void)
                (JR.set-field! f_textureOffsetY _layer (JR.send this jm_adjusted_2 (JR.get-field f_textureOffsetY _layer) 1))
                (jbreak (void)) (jcase239))]
        [jcase239 (lambda () (void)
                (set! _barriers (ArrayList.jnew_0))
                (JR.send this jm_collect_2 (JR.send this jm_p_1 1) _barriers)
                (let/ec jbreak (JR.forEach _barriers (lambda (_barrier)
                        (let/ec jcontinue
                    (when (and (not (eq? _barrier _layer)) (not (JR.send _barrier jm_isDestroyed_0)))
                        (begin
                        (if (JR.send (JR.get-field f_navigation (JR.get-field f_state this)) jm_containsObstacle_1 _barrier)
                            (begin
                            (JR.send (JR.get-field f_topDown (JR.get-field f_state this)) jm_useNavigationCollision_1 _layer))
                            (begin
                            (JR.send (JR.get-field f_topDown (JR.get-field f_state this)) jm_separate_2 _layer _barrier)))))))))
                (jbreak (void)) (jcase240))]
        [jcase240 (lambda () (void)
                (set! _aimX (- (JR.send this jm_n_1 1) (JR.toDouble (JR.send (JR.get-field f_gdObject _layer) jm_CenterX_0))))
                (set! _aimY (- (JR.send this jm_n_1 2) (JR.toDouble (JR.send (JR.get-field f_gdObject _layer) jm_CenterY_0))))
                (when (or (not (= _aimX 0.0)) (not (= _aimY 0.0)))
                    (begin
                    (set! _targetHeading (toDegrees (atan2 _aimY _aimX)))
                    (if (equal? "1" (JR.send this jm_p_1 4))
                        (begin
                        (JR.send (JR.get-field f_eventForces (JR.get-field f_state this)) jm_add_3 _layer _targetHeading (JR.send this jm_n_1 3)))
                        (begin
                        (JR.send (JR.get-field f_eventForces (JR.get-field f_state this)) jm_impulse_4 _layer _targetHeading (JR.send this jm_n_1 3) (JR.get-field f_timeDelta (JR.get-field f_globalsGameTickTimeDelayHelper (JR.get-field f_util this))))))))
                (jbreak (void)) (jcase241))]
        [jcase241 (lambda () (void)
            (void) (jcase242))]
        [jcase242 (lambda () (void)
                (set! _dx (- (- (JR.send this jm_n_1 1) (JR.toDouble (JR.send (JR.get-field f_gdObject _layer) jm_X_0))) (* (JR.get-field f_width (JR.get-field f_gdObject _layer)) 0.5)))
                (set! _dy (- (- (JR.send this jm_n_1 2) (JR.toDouble (JR.send (JR.get-field f_gdObject _layer) jm_Y_0))) (* (JR.get-field f_height (JR.get-field f_gdObject _layer)) 0.5)))
                (when (or (not (= _dx 0.0)) (not (= _dy 0.0)))
                    (begin
                    (set! _destination (toDegrees (atan2 _dy _dx)))
                    (set! _speed (abs (JR.send this jm_n_1 3)))
                    (set! _limit (if (= _speed 0.0) (JR.toDouble 180) (* _speed (JR.send (JR.get-field f_util this) jm_TimeDelta_0))))
                    (set! _rotation (IEEEremainder (JR.i32 (- _destination (JR.send (JR.get-field f_gdObject _layer) jm_Angle_0))) 360))
                    (set! _angle (JR.i32 (+ (JR.send (JR.get-field f_gdObject _layer) jm_Angle_0) (max (- _limit) (min _limit _rotation)))))
                    (JR.send (JR.get-field f_gdObject _layer) jm_setAngle_2 (JR.castIntegral 'SHORT (JR.round JR.d2l _angle)) _layer)))
                (jbreak (void)) (jcase243))]
        [jcase243 (lambda () (void)
                (set! _setting (if (and (> (JR.length (JR.get-field f_parameters this)) 2) (not (= (string-length (JR.send this jm_p_1 2)) 0))) (JR.send this jm_p_1 2) (JR.send this jm_p_1 1)))
                (JR.send (JR.get-field f_state this) jm_setSwitch_2 _layer (or (JR.equalsIgnoreCase "yes" _setting) (Boolean.jm_parseBoolean_1 _setting)))
                (jbreak (void)) (jcase244))]
        [jcase244 (lambda () (void)
                (JR.send (JR.send (JR.get-field f_state this) jm_physics_0) jm_dragButton_2 _layer (JR.send this jm_s_1 3))
                (jbreak (void)) (jcase245))]
        [jcase245 (lambda () (void)
                (JR.send (JR.send (JR.get-field f_state this) jm_physics_0) jm_release_1 _layer)
                (jbreak (void)) (jcase246))]
        [jcase246 (lambda () (void)
            (void) (jcase247))]
        [jcase247 (lambda () (void)
            (void) (jcase248))]
        [jcase248 (lambda () (void)
                (JR.send (JR.send (JR.get-field f_state this) jm_physics_0) jm_dragSetting_3 _layer (JR.substring (JR.get-field f_type this) (JR.i32 (+ (JR.lastIndexOf (JR.get-field f_type this) "::") 2))) (JR.send this jm_n_1 3))
                (jbreak (void)) (jcase249))]
        [jcase249 (lambda () (void)
                (JR.send (JR.get-field f_variables this) jm_set_3 (JR.get-field f_gdObject _layer) (JR.concat (JR.concat "__behavior." (JR.str (JR.send this jm_p_1 1))) ".RotationSpeed") (JR.send this jm_n_1 2))
                (jbreak (void)) (jcase250))]
        [jcase250 (lambda () (void)
                (JR.send (JR.get-field f_panelControls (JR.get-field f_state this)) jm_set_2 _layer (JR.send this jm_n_1 2))
                (jbreak (void)) (jcase251))]
        [jcase251 (lambda () (void)
                (JR.send (JR.get-field f_state this) jm_enableBehavior_3 _layer "PanelSpriteSlider" (or (or (equal? "yes" (JR.send this jm_p_1 1)) (equal? "oui" (JR.send this jm_p_1 1))) (Boolean.jm_parseBoolean_1 (JR.send this jm_p_1 1))))
                (jbreak (void)) (jcase252))]
        [jcase252 (lambda () (void)
                (JR.send (JR.send _layer jm_control_0) jm_setChecked_1 (JR.send this jm_copySetting_1 2))
                (jbreak (void)) (jcase253))]
        [jcase253 (lambda () (void)
                (set! _inputValue (min (JR.send this jm_n_1 2) (JR.send (JR.get-field f_sliderMaximum (JR.get-field f_state this)) jm_getOrDefault_2 _layer (Double.jstatic_MAX_VALUE))))
                (JR.send (JR.get-field f_sliderValues (JR.get-field f_state this)) jm_put_2 _layer _inputValue)
                (when (JR.send (JR.get-field f_state this) jm_hasViewControl_1 _layer)
                    (begin
                    (JR.send (JR.send _layer jm_control_0) jm_setValue_1 _inputValue)))
                (jbreak (void)) (jcase254))]
        [jcase254 (lambda () (void)
                (begin
                    (set! _maximum (JR.send this jm_n_1 2))
                    (JR.send (JR.get-field f_sliderMaximum (JR.get-field f_state this)) jm_put_2 _layer _maximum)
                    (JR.send (JR.get-field f_sliderValues (JR.get-field f_state this)) jm_put_2 _layer (min _maximum (JR.send (JR.get-field f_sliderValues (JR.get-field f_state this)) jm_getOrDefault_2 _layer 0.0)))
                    (when (JR.send (JR.get-field f_state this) jm_hasViewControl_1 _layer)
                        (begin
                        (JR.send (JR.send _layer jm_control_0) jm_setMaximum_1 _maximum)))
                    (jbreak (void))) (jcase255))]
        [jcase255 (lambda () (void)
                (JR.send (JR.get-field f_bitmapText _layer) jm_setTint_1 (GDInstruction.jm_tintColor_1 (JR.send this jm_s_1 1)))
                (jbreak (void)) (jcase256))]
        [jcase256 (lambda () (void)
                (JR.send (JR.get-field f_bitmapText _layer) jm_setText_1 (JR.concat (if (equal? "+" (JR.send this jm_p_1 1)) (JR.send (JR.get-field f_bitmapText _layer) jm_text_0) "") (JR.send this jm_s_1 2)))
                (jbreak (void)) (jcase257))]
        [jcase257 (lambda () (void)
                (JR.send (JR.get-field f_platforms (JR.get-field f_state this)) jm_mapControls_6 _layer (JR.send this jm_p_1 2) (JR.send this jm_p_1 3) (JR.send this jm_p_1 4) (JR.send this jm_p_1 5) (JR.send this jm_p_1 6))
                (jbreak (void)) (jcase258))]
        [jcase258 (lambda () (void)
            (void) (jcase259))]
        [jcase259 (lambda () (void)
            (void) (jcase260))]
        [jcase260 (lambda () (void)
                (JR.send this jm_recolor_1 _layer)
                (jbreak (void)) (jcase261))]
        [jcase261 (lambda () (void)
            (void) (jcase262))]
        [jcase262 (lambda () (void)
            (void) (jcase263))]
        [jcase263 (lambda () (void)
                (JR.set-field! f_recolorizer _layer (GDRecolorizer.jstatic_EMPTY))
                (jbreak (void)) (jcase264))]
        [jcase264 (lambda () (void)
                (set! _tint (if (JR.contains (JR.send this jm_p_1 1) "RandomColor::") (bitwise-ior (JR.i32 #xff000000) (JR.send (JR.get-field f_util this) jm_Random_1 #xffffff)) (GDInstruction.jm_tintColor_1 (JR.send this jm_s_1 1))))
                (JR.set-field! f_basicColor (JR.get-field f_gdObject _layer) (JR.send (JR.get-field f_util this) jm_createTint_1 _tint))
                (JR.send _layer jm_setBasicColor_1 (JR.get-field f_basicColor (JR.get-field f_gdObject _layer)))
                (jbreak (void)) (jcase265))]
        [jcase265 (lambda () (void)
            (void) (jcase266))]
        [jcase266 (lambda () (void)
                (set! _changeWidth (JR.endsWith (JR.get-field f_type this) "::SetWidth"))
                (set! _dimension (max 0 (JR.castIntegral 'INT (JR.round JR.d2l (JR.send this jm_adjusted_2 (if _changeWidth (JR.get-field f_width (JR.get-field f_gdObject _layer)) (JR.get-field f_height (JR.get-field f_gdObject _layer))) 2)))))
                (JR.send (JR.get-field f_gdObject _layer) jm_updateSize_2 (if _changeWidth _dimension (JR.get-field f_width (JR.get-field f_gdObject _layer))) (if _changeWidth (JR.get-field f_height (JR.get-field f_gdObject _layer)) _dimension))
                (JR.send _layer jm_updateSize_0)
                (jbreak (void)) (jcase267))]
        [jcase267 (lambda () (void)
                (JR.send (JR.get-field f_gdObject _layer) jm_updateSize_2 (max 0 (JR.castIntegral 'INT (JR.round JR.d2l (JR.send this jm_adjusted_2 (JR.get-field f_width (JR.get-field f_gdObject _layer)) 1)))) (JR.get-field f_height (JR.get-field f_gdObject _layer)))
                (JR.send _layer jm_updateSize_0)
                (jbreak (void)) (jcase268))]
        [jcase268 (lambda () (void)
            (void) (jcase269))]
        [jcase269 (lambda () (void)
            (void) (jcase270))]
        [jcase270 (lambda () (void)
            (void) (jcase271))]
        [jcase271 (lambda () (void)
            (void) (jcase272))]
        [jcase272 (lambda () (void)
                (set! _operatorIndex (if (equal? (JR.get-field f_type this) "OpacityCapability::OpacityBehavior::SetValue") 2 1))
                (set! _value (JR.send this jm_n_1 (JR.i32 (+ _operatorIndex 1))))
                (set! _opacity 0.0)
                (let ([jswitch (JR.send this jm_p_1 _operatorIndex)]) (let/ec jbreak (letrec (
                [jcase1 (lambda () (void)
                        (set! _opacity (+ (JR.get-field f_opacity (JR.get-field f_gdObject _layer)) _value))
                        (jbreak (void)) (jcase2))]
                [jcase2 (lambda () (void)
                        (set! _opacity (- (JR.get-field f_opacity (JR.get-field f_gdObject _layer)) _value))
                        (jbreak (void)) (jcase3))]
                [jcase3 (lambda () (void)
                        (set! _opacity (* (JR.get-field f_opacity (JR.get-field f_gdObject _layer)) _value))
                        (jbreak (void)) (jcase4))]
                [jcase4 (lambda () (void)
                        (set! _opacity (if (= _value 0.0) (JR.get-field f_opacity (JR.get-field f_gdObject _layer)) (JR.fdiv (JR.get-field f_opacity (JR.get-field f_gdObject _layer)) _value)))
                        (jbreak (void)) (jcase5))]
                [jcase5 (lambda () (void)
                        (set! _opacity _value))]) (cond
                [(or (equal? jswitch "+")) (jcase1)]
                [(or (equal? jswitch "-")) (jcase2)]
                [(or (equal? jswitch "*")) (jcase3)]
                [(or (equal? jswitch "/")) (jcase4)] [else (jcase5)]))))
                (JR.set-field! f_opacity (JR.get-field f_gdObject _layer) (JR.f32 (max 0 (min 255 _opacity))))
                (JR.send _layer jm_updateGDObject_1 (JR.get-field f_timeDelta (JR.get-field f_globalsGameTickTimeDelayHelper (JR.get-field f_util this))))
                (jbreak (void)) (jcase273))]
        [jcase273 (lambda () (void)
                (set! _scale (JR.f32 (JR.send this jm_adjusted_2 (JR.get-field f_scaleX (JR.get-field f_gdObject _layer)) 2)))
                (JR.set-field! f_scaleX (JR.get-field f_gdObject _layer) _scale)
                (JR.set-field! f_scaleY (JR.get-field f_gdObject _layer) _scale)
                (JR.send _layer jm_setScalable_0)
                (JR.send _layer jm_updateGDObject_1 (JR.get-field f_timeDelta (JR.get-field f_globalsGameTickTimeDelayHelper (JR.get-field f_util this))))
                (jbreak (void)) (jcase274))]
        [jcase274 (lambda () (void)
                (JR.send (JR.get-field f_eventForces (JR.get-field f_state this)) jm_rotate_2 _layer (* (JR.send this jm_n_1 1) (JR.send (JR.get-field f_util this) jm_TimeDelta_0)))
                (jbreak (void)) (jcase275))]
        [jcase275 (lambda () (void)
            (void) (jcase276))]
        [jcase276 (lambda () (void)
                (set! _delta (JR.send this jm_n_1 2))
                (set! _previous (JR.send (JR.get-field f_gdObject _layer) jm_Angle_0))
                (JR.send (JR.get-field f_gdObject _layer) jm_setAngle_2 (JR.castIntegral 'SHORT (if (equal? "+" (JR.send this jm_p_1 1)) (+ (JR.toDouble _previous) _delta) (if (equal? "-" (JR.send this jm_p_1 1)) (- (JR.toDouble _previous) _delta) _delta))) _layer)
                (jbreak (void)) (jcase277))]
        [jcase277 (lambda () (void)
            (void) (jcase278))]
        [jcase278 (lambda () (void)
                (JR.send (JR.get-field f_eventForces (JR.get-field f_state this)) jm_stop_1 _layer)
                (jbreak (void)) (jcase279))]
        [jcase279 (lambda () (void)
                (set! _prefix (if (and (equal? "+" (JR.send this jm_p_1 2)) (JR.send (JR.get-field f_variables this) jm_has_2 (JR.get-field f_gdObject _layer) (JR.send this jm_p_1 1))) (JR.toString (JR.send (JR.get-field f_variables this) jm_get_2 (JR.get-field f_gdObject _layer) (JR.send this jm_p_1 1))) ""))
                (JR.send (JR.get-field f_variables this) jm_set_3 (JR.get-field f_gdObject _layer) (JR.send this jm_p_1 1) (JR.concat _prefix (JR.str (JR.send this jm_s_1 3))))
                (jbreak (void)) (jcase280))]
        [jcase280 (lambda () (void)
            (void) (jcase281))]
        [jcase281 (lambda () (void)
                (when (or (= (JR.send (JR.get-field f_selection this) jm_size_0) 1) (JR.send (JR.get-field f_state this) jm_dropped_1 _layer))
                    (begin
                    (set! _milliseconds (* (JR.send this jm_n_1 2) (JR.toDouble (if (JR.endsWith (JR.get-field f_type this) "DraggingS") 1000 1))))
                    (JR.send (JR.get-field f_state this) jm_cancelDrag_3 _layer (JR.round JR.d2l _milliseconds) (JR.send this jm_s_1 3))))
                (jbreak (void)) (jcase282))]
        [jcase282 (lambda () (void)
                (JR.send (JR.get-field f_state this) jm_unstick_1 _layer)
                (jbreak (void)) (jcase283))]
        [jcase283 (lambda () (void)
                (set! _bases (ArrayList.jnew_0))
                (JR.send this jm_collect_2 (JR.send this jm_p_1 2) _bases)
                (when (not (JR.send _bases jm_isEmpty_0))
                    (begin
                    (set! _base (JR.send this jm_sourceLayer_1 _bases))
                    (when (and (> (JR.length (JR.get-field f_instanceFilters this)) 0) (> (JR.send _bases jm_size_0) 1))
                        (begin
                        (let/ec jbreak (JR.forEach _bases (lambda (_candidate)
                                (let/ec jcontinue
                            (when (GDInstruction.jm_intersects_2 _layer _candidate)
                                (begin
                                (set! _base _candidate)
                                (jbreak (void))))))))))
                    (JR.send (JR.get-field f_state this) jm_stick_2 _layer _base)))
                (jbreak (void)) (jcase284))]
        [jcase284 (lambda () (void)
            (void) (jcase285))]
        [jcase285 (lambda () (void)
                (if (JR.equalsIgnoreCase "Toggle" (JR.send this jm_p_1 2))
                    (begin
                    (JR.send this jm_toggle_2 (JR.get-field f_gdObject _layer) (JR.send this jm_p_1 1)))
                    (begin
                    (JR.send (JR.get-field f_variables this) jm_set_3 (JR.get-field f_gdObject _layer) (JR.send this jm_p_1 1) (or (Boolean.jm_parseBoolean_1 (JR.send this jm_p_1 2)) (equal? "yes" (JR.send this jm_p_1 2))))))
                (jbreak (void)) (jcase286))]
        [jcase286 (lambda () (void)
                (JR.send this jm_toggle_2 (JR.get-field f_gdObject _layer) (JR.send this jm_p_1 1))
                (jbreak (void)) (jcase287))]
        [jcase287 (lambda () (void)
                (JR.send (JR.get-field f_variables this) jm_pushString_3 (JR.get-field f_gdObject _layer) (JR.send this jm_p_1 1) (JR.send this jm_s_1 2))
                (jbreak (void)) (jcase288))]
        [jcase288 (lambda () (void)
                (JR.send (JR.get-field f_variables this) jm_resize_5 (JR.get-field f_gdObject _layer) (JR.send this jm_p_1 1) (JR.castIntegral 'INT (JR.send this jm_n_1 2)) 0 #f)
                (jbreak (void)) (jcase289))]
        [jcase289 (lambda () (void)
                (JR.send (JR.get-field f_variables this) jm_resize_5 (JR.get-field f_gdObject _layer) (JR.send this jm_p_1 1) 0 (JR.send this jm_n_1 2) #t)
                (jbreak (void)) (jcase290))]
        [jcase290 (lambda () (void)
                (set! _effect (JR.send this jm_s_1 1))
                (when (not (JR.send (JR.get-field f_gdObject _layer) jm_hasEffect_1 _effect))
                    (begin
                    (jreturn (void))))
                (set! _effects (JR.send (JR.get-field f_state this) jm_effects_1 _layer))
                (if (equal? (JR.get-field f_type this) "EnableEffect")
                    (begin
                    (JR.send _effects jm_put_2 _effect (JR.boolean (or (equal? "yes" (JR.send this jm_p_1 2)) (equal? "oui" (JR.send this jm_p_1 2))))))
                    (begin
                    (JR.send _effects jm_put_2 (JR.concat (JR.concat _effect "/") (JR.str (JR.send this jm_s_1 2))) (if (equal? (JR.get-field f_type this) "SetEffectDoubleParameter") (JR.float (JR.send this jm_n_1 3)) (JR.send this jm_s_1 3)))))
                (JR.send this jm_applyEffectColor_3 _layer _effect _effects))]) (cond
        [(or (equal? jswitch "PlayingCard::PlayingCard::SetCardId")) (jcase1)]
        [(or (equal? jswitch "GamepadTester::GamepadTester::SetPlayerId")) (jcase2)]
        [(or (equal? jswitch "Player::PlayerBehavior::PutBomb")) (jcase3)]
        [(or (equal? jswitch "Player::PlayerBehavior::AllowToWalkOnBomb")) (jcase4)]
        [(or (equal? jswitch "Player::PlayerBehavior::SeparateFromBomb")) (jcase5)]
        [(or (equal? jswitch "ObjectStack::ObjectStack::MoveInto")) (jcase6)]
        [(or (equal? jswitch "ObjectStack::ObjectStack::AddOnTop")) (jcase7)]
        [(or (equal? jswitch "ObjectStack::ObjectStack::Remove")) (jcase8)]
        [(or (equal? jswitch "ObjectStack::ObjectStack::Clear")) (jcase9)]
        [(or (equal? jswitch "ObjectStack::ObjectStack::Shuffle")) (jcase10)]
        [(or (equal? jswitch "ThreeDFlip::ThreeDFlip::Flip")) (jcase11)]
        [(or (equal? jswitch "ThreeDFlip::ThreeDFlip::FlipToSecond")) (jcase12)]
        [(or (equal? jswitch "ObjectSpawner::ObjectSpawner::SetSpawnerCapacity")) (jcase13)]
        [(or (equal? jswitch "ObjectSpawner::ObjectSpawner::SetSpawnPeriod")) (jcase14)]
        [(or (equal? jswitch "ObjectSpawner::ObjectSpawner::SpawnObject")) (jcase15)]
        [(or (equal? jswitch "FlipX")) (jcase16)]
        [(or (equal? jswitch "FlippableCapability::FlippableBehavior::FlipX")) (jcase17)]
        [(or (equal? jswitch "FlippableCapability::FlippableBehavior::FlipY")) (jcase18)]
        [(or (equal? jswitch "MarchingSquares::MarchingSquaresBehavior::ClearField")) (jcase19)]
        [(or (equal? jswitch "MarchingSquares::MarchingSquaresBehavior::SetCellWidth")) (jcase20)]
        [(or (equal? jswitch "MarchingSquares::MarchingSquaresBehavior::SetCellHeight")) (jcase21)]
        [(or (equal? jswitch "MarchingSquares::MarchingSquaresBehavior::SetFillOutside")) (jcase22)]
        [(or (equal? jswitch "MarchingSquares::MarchingSquaresBehavior::SetThreshold")) (jcase23)]
        [(or (equal? jswitch "MarchingSquares::MarchingSquaresBehavior::MergeField")) (jcase24)]
        [(or (equal? jswitch "MarchingSquares::MarchingSquaresBehavior::TransformField")) (jcase25)]
        [(or (equal? jswitch "MarchingSquares::MarchingSquaresBehavior::FloodFrom")) (jcase26)]
        [(or (equal? jswitch "MarchingSquares::MarchingSquaresBehavior::UpsidedownFloodFrom")) (jcase27)]
        [(or (equal? jswitch "Territory::Territory::Initialize")) (jcase28)]
        [(or (equal? jswitch "PathPainter::PathPainter::DrawPathOnField")) (jcase29)]
        [(or (equal? jswitch "PathPainter::PathPainter::Abort")) (jcase30)]
        [(or (equal? jswitch "PathPainter::PathPainter::Reset")) (jcase31)]
        [(or (equal? jswitch "SpriteToggleSwitch::SpriteToggleSwitch::ToggleChecked")) (jcase32)]
        [(or (equal? jswitch "MarchingSquares::MarchingSquaresBehavior::ClampField")) (jcase33)]
        [(or (equal? jswitch "MarchingSquares::MarchingSquaresBehavior::SetGridValue")) (jcase34)]
        [(or (equal? jswitch "MarchingSquares::MarchingSquaresBehavior::AddHill")) (jcase35)]
        [(or (equal? jswitch "MarchingSquares::MarchingSquaresBehavior::AddLine")) (jcase36)]
        [(or (equal? jswitch "MarchingSquares::MarchingSquaresBehavior::AddDisk")) (jcase37)]
        [(or (equal? jswitch "MarchingSquares::MarchingSquaresBehavior::MaskDisk")) (jcase38)]
        [(or (equal? jswitch "MarchingSquares::MarchingSquaresBehavior::DrawField")) (jcase39)]
        [(or (equal? jswitch "MarchingSquares::MarchingSquaresBehavior::UpdateHitboxes")) (jcase40)]
        [(or (equal? jswitch "SnapToGrid::SnapObjectToVirtualGrid")) (jcase41)]
        [(or (equal? jswitch "PrimitiveDrawing::OutlineOpacity")) (jcase42)]
        [(or (equal? jswitch "PrimitiveDrawing::OutlineSize")) (jcase43)]
        [(or (equal? jswitch "PrimitiveDrawing::Rectangle")) (jcase44)]
        [(or (equal? jswitch "PrimitiveDrawing::FillOpacity")) (jcase45)]
        [(or (equal? jswitch "PrimitiveDrawing::OutlineColor")) (jcase46)]
        [(or (equal? jswitch "PrimitiveDrawing::FillColor")) (jcase47)]
        [(or (equal? jswitch "PrimitiveDrawing::LineV2")) (jcase48)]
        [(or (equal? jswitch "PrimitiveDrawing::Line")) (jcase49)]
        [(or (equal? jswitch "PrimitiveDrawing::Circle")) (jcase50)]
        [(or (equal? jswitch "Physics2::AddDistanceJoint")) (jcase51)]
        [(or (equal? jswitch "Physics2::AddRevoluteJointBetweenTwoBodies")) (jcase52)]
        [(or (equal? jswitch "Physics2::AddPrismaticJoint")) (jcase53)]
        [(or (equal? jswitch "Physics2::AddPulleyJoint")) (jcase54)]
        [(or (equal? jswitch "Physics2::AddGearJoint")) (jcase55)]
        [(or (equal? jswitch "Physics2::AddWheelJoint")) (jcase56)]
        [(or (equal? jswitch "Physics2::AddWeldJoint")) (jcase57)]
        [(or (equal? jswitch "Physics2::AddRopeJoint")) (jcase58)]
        [(or (equal? jswitch "Physics2::AddFrictionJoint")) (jcase59)]
        [(or (equal? jswitch "Physics2::AddMotorJoint")) (jcase60)]
        [(or (equal? jswitch "Physics2::AddMouseJoint")) (jcase61)]
        [(or (equal? jswitch "Physics2::AddRevoluteJoint")) (jcase62)]
        [(or (equal? jswitch "Physics2::SetFixedRotation")) (jcase63)]
        [(or (equal? jswitch "Physics2::SetDynamic")) (jcase64)]
        [(or (equal? jswitch "Physics2::SetStatic")) (jcase65)]
        [(or (equal? jswitch "Physics2::LinearVelocityX")) (jcase66)]
        [(or (equal? jswitch "Physics2::LinearVelocityY")) (jcase67)]
        [(or (equal? jswitch "Physics2::LinearVelocityAngle")) (jcase68)]
        [(or (equal? jswitch "Physics2::LinearDamping")) (jcase69)]
        [(or (equal? jswitch "Physics2::ApplyForce")) (jcase70)]
        [(or (equal? jswitch "Physics2::ApplyPolarImpulse")) (jcase71)]
        [(or (equal? jswitch "Physics2::ApplyPolarForce")) (jcase72)]
        [(or (equal? jswitch "Physics2::ApplyTorque")) (jcase73)]
        [(or (equal? jswitch "Physics2::ApplyImpulse")) (jcase74)]
        [(or (equal? jswitch "Physics2::ApplyImpulseTowardPosition")) (jcase75)]
        [(or (equal? jswitch "Physics2::ApplyForceTowardPosition")) (jcase76)]
        [(or (equal? jswitch "ActivateBehavior")) (jcase77)]
        [(or (equal? jswitch "PanelSpriteButton::PanelSpriteButton::Activate")) (jcase78)]
        [(or (equal? jswitch "SpriteMultitouchJoystick::SpriteMultitouchJoystick::ActivateControl")) (jcase79)]
        [(or (equal? jswitch "SpriteMultitouchJoystick::SpriteMultitouchJoystick::TeleportAndPress")) (jcase80)]
        [(or (equal? jswitch "TileMap::SetAnimationSpeedScale")) (jcase81)]
        [(or (equal? jswitch "TileMap::SetDisplayMode")) (jcase82)]
        [(or (equal? jswitch "TileMap::SetLayerIndex")) (jcase83)]
        [(or (equal? jswitch "TileMap::SetTilemapJsonFile")) (jcase84)]
        [(or (equal? jswitch "TopDownMovementBehavior::IgnoreDefaultControls")) (jcase85)]
        [(or (equal? jswitch "TopDownMovementBehavior::MaxSpeed")) (jcase86)]
        [(or (equal? jswitch "TopDownMovementBehavior::Deceleration")) (jcase87)]
        [(or (equal? jswitch "TopDownMovementBehavior::SimulateLeftKey")) (jcase88)]
        [(or (equal? jswitch "TopDownMovementBehavior::SimulateRightKey")) (jcase89)]
        [(or (equal? jswitch "TopDownMovementBehavior::SimulateUpKey")) (jcase90)]
        [(or (equal? jswitch "TopDownMovementBehavior::SimulateDownKey")) (jcase91)]
        [(or (equal? jswitch "TopDownMovementBehavior::SimulateControl")) (jcase92)]
        [(or (equal? jswitch "AdvancedJump::HorizontalDash::SimulateDashKey")) (jcase93)]
        [(or (equal? jswitch "AdvancedJump::DiveDash::SimulateDiveKey")) (jcase94)]
        [(or (equal? jswitch "HedgehogPlatformer::HedgehogCharacter::SimulateLeftKey")) (jcase95)]
        [(or (equal? jswitch "HedgehogPlatformer::HedgehogCharacter::SimulateRightKey")) (jcase96)]
        [(or (equal? jswitch "HedgehogPlatformer::HedgehogCharacter::SimulateJumpKey")) (jcase97)]
        [(or (equal? jswitch "HedgehogPlatformer::HedgehogCharacterRolling::SimulateSpindashOrJumpKey")) (jcase98)]
        [(or (equal? jswitch "PlatformBehavior::SimulateLeftKey")) (jcase99)]
        [(or (equal? jswitch "PlatformBehavior::SimulateRightKey")) (jcase100)]
        [(or (equal? jswitch "PlatformBehavior::SimulateUpKey")) (jcase101)]
        [(or (equal? jswitch "PlatformBehavior::SimulateDownKey")) (jcase102)]
        [(or (equal? jswitch "PlatformBehavior::SimulateLadderKey")) (jcase103)]
        [(or (equal? jswitch "PlatformBehavior::SimulateJumpKey")) (jcase104)]
        [(or (equal? jswitch "Tween::StopTween")) (jcase105)]
        [(or (equal? jswitch "Tween::TweenBehavior::AddObjectVariableTween3")) (jcase106)]
        [(or (equal? jswitch "Tween::TweenBehavior::AddObjectOpacityTween3")) (jcase107)]
        [(or (equal? jswitch "Tween::TweenBehavior::AddObjectOpacityTween2")) (jcase108)]
        [(or (equal? jswitch "Tween::AddObjectOpacityTween")) (jcase109)]
        [(or (equal? jswitch "Tween::TweenBehavior::AddObjectScaleTween2")) (jcase110)]
        [(or (equal? jswitch "Tween::AddObjectScaleTween")) (jcase111)]
        [(or (equal? jswitch "Tween::AddObjectAngleTween")) (jcase112)]
        [(or (equal? jswitch "Tween::TweenBehavior::AddObjectPositionTween2")) (jcase113)]
        [(or (equal? jswitch "Tween::AddObjectPositionTween")) (jcase114)]
        [(or (equal? jswitch "Tween::TweenBehavior::AddObjectPositionXTween2")) (jcase115)]
        [(or (equal? jswitch "Tween::TweenBehavior::AddObjectPositionYTween2")) (jcase116)]
        [(or (equal? jswitch "Tween::AddObjectPositionXTween")) (jcase117)]
        [(or (equal? jswitch "Tween::AddObjectPositionYTween")) (jcase118)]
        [(or (equal? jswitch "SetCenter")) (jcase119)]
        [(or (equal? jswitch "SetCenterX")) (jcase120)]
        [(or (equal? jswitch "SetCenterY")) (jcase121)]
        [(or (equal? jswitch "PlatformBehavior::MaxSpeed")) (jcase122)]
        [(or (equal? jswitch "SpineObject::SpineObject::SetAnimation")) (jcase123)]
        [(or (equal? jswitch "ChangeAnimationSpeedScale")) (jcase124)]
        [(or (equal? jswitch "AnimatableCapability::AnimatableBehavior::SetSpeedScale")) (jcase125)]
        [(or (equal? jswitch "Show")) (jcase126)]
        [(or (equal? jswitch "Hide")) (jcase127)]
        [(or (equal? jswitch "PauseAnimation")) (jcase128)]
        [(or (equal? jswitch "AnimatableCapability::AnimatableBehavior::PauseAnimation")) (jcase129)]
        [(or (equal? jswitch "PlayAnimation")) (jcase130)]
        [(or (equal? jswitch "AnimatableCapability::AnimatableBehavior::PlayAnimation")) (jcase131)]
        [(or (equal? jswitch "ChangeSprite")) (jcase132)]
        [(or (equal? jswitch "ChangeAnimation")) (jcase133)]
        [(or (equal? jswitch "AnimatableCapability::AnimatableBehavior::SetIndex")) (jcase134)]
        [(or (equal? jswitch "AnimatableCapability::AnimatableBehavior::SetName")) (jcase135)]
        [(or (equal? jswitch "SetAnimationName")) (jcase136)]
        [(or (equal? jswitch "TextContainerCapability::TextContainerBehavior::SetValue")) (jcase137)]
        [(or (equal? jswitch "TextInput::TextInputObject::SetText")) (jcase138)]
        [(or (equal? jswitch "TextObject::String")) (jcase139)]
        [(or (equal? jswitch "PlatformBehavior::JumpSpeed")) (jcase140)]
        [(or (equal? jswitch "PlatformBehavior::Gravity")) (jcase141)]
        [(or (equal? jswitch "PlatformBehavior::MaxFallingSpeed")) (jcase142)]
        [(or (equal? jswitch "PlatformBehavior::JumpSustainTime")) (jcase143)]
        [(or (equal? jswitch "PlatformerTrajectory::PlatformerEvaluator::SetJumpHeight")) (jcase144)]
        [(or (equal? jswitch "PlatformerTrajectory::PlatformerEvaluator::DrawJump")) (jcase145)]
        [(or (equal? jswitch "PrimitiveDrawing::Drawer::ClearShapes")) (jcase146)]
        [(or (equal? jswitch "PlatformBehavior::SetCanJump")) (jcase147)]
        [(or (equal? jswitch "PlatformBehavior::SimulateControl")) (jcase148)]
        [(or (equal? jswitch "ChangeLayer")) (jcase149)]
        [(or (equal? jswitch "SetXY")) (jcase150)]
        [(or (equal? jswitch "MettreXY")) (jcase151)]
        [(or (equal? jswitch "SetX")) (jcase152)]
        [(or (equal? jswitch "SetY")) (jcase153)]
        [(or (equal? jswitch "MettreX")) (jcase154)]
        [(or (equal? jswitch "MettreY")) (jcase155)]
        [(or (equal? jswitch "VideoAction::Play")) (jcase156)]
        [(or (equal? jswitch "VideoAction::Pause")) (jcase157)]
        [(or (equal? jswitch "VideoAction::Mute")) (jcase158)]
        [(or (equal? jswitch "VideoAction::Loop")) (jcase159)]
        [(or (equal? jswitch "VideoAction::SetVolume")) (jcase160)]
        [(or (equal? jswitch "VideoAction::SetTime")) (jcase161)]
        [(or (equal? jswitch "ModVarObjet")) (jcase162)]
        [(or (equal? jswitch "SetNumberObjectVariable")) (jcase163)]
        [(or (equal? jswitch "Bounce::Bounce::BounceOff")) (jcase164)]
        [(or (equal? jswitch "Bounce::Bounce::BounceOffHorizontally")) (jcase165)]
        [(or (equal? jswitch "Bounce::Bounce::BounceOffVertically")) (jcase166)]
        [(or (equal? jswitch "PanelSpriteContinuousBar::PanelSpriteContinuousBar::SetMaxValue")) (jcase167)]
        [(or (equal? jswitch "PanelSpriteContinuousBar::PanelSpriteContinuousBar::SetValue")) (jcase168)]
        [(or (equal? jswitch "ResourceBar::ResourceBar::SetValue")) (jcase169)]
        [(or (equal? jswitch "AbilityBar::AbilityBar::AddAbility")) (jcase170)]
        [(or (equal? jswitch "AbilityBar::AbilityBar::SetLocked")) (jcase171)]
        [(or (equal? jswitch "AbilityBar::AbilityBar::SetHighlighted")) (jcase172)]
        [(or (equal? jswitch "AbilityBar::AbilityBar::ResetAllCooldowns")) (jcase173)]
        [(or (equal? jswitch "ScoreCounter::ScoreCounter::SetScore")) (jcase174)]
        [(or (equal? jswitch "PanelSpriteButton::PanelSpriteButton::SetLabelText")) (jcase175)]
        [(or (equal? jswitch "TextObject::Text::SetFontSize")) (jcase176)]
        [(or (equal? jswitch "TextObject::Scale")) (jcase177)]
        [(or (equal? jswitch "TextObject::WrappingWidth")) (jcase178)]
        [(or (equal? jswitch "BBText::SetWrappingWidth")) (jcase179)]
        [(or (equal? jswitch "BBText::SetColor")) (jcase180)]
        [(or (equal? jswitch "OrbitingObjects::OrbitingObjectEmitter::SetRadiusX")) (jcase181)]
        [(or (equal? jswitch "OrbitingObjects::OrbitingObjectEmitter::SetRadiusY")) (jcase182)]
        [(or (equal? jswitch "OrbitingObjects::OrbitingObjectEmitter::SetQuantity")) (jcase183)]
        [(or (equal? jswitch "OrbitingObjects::OrbitingObjectEmitter::SetOrbitAngularSpeed")) (jcase184)]
        [(or (equal? jswitch "OrbitingObjects::OrbitingObjectEmitter::SetSpiningSpeed")) (jcase185)]
        [(or (equal? jswitch "OrbitingObjects::OrbitingObjectEmitter::AnimateOrbitingObjects")) (jcase186)]
        [(or (equal? jswitch "ScalableCapability::ScalableBehavior::SetY")) (jcase187)]
        [(or (equal? jswitch "ChangeScaleHeight")) (jcase188)]
        [(or (equal? jswitch "ScalableCapability::ScalableBehavior::SetX")) (jcase189)]
        [(or (equal? jswitch "ChangeScaleWidth")) (jcase190)]
        [(or (equal? jswitch "ChangeScale")) (jcase191)]
        [(or (equal? jswitch "LevelSelector::LevelSelector::SetUnlockedLevelCount")) (jcase192)]
        [(or (equal? jswitch "LevelSelector::LevelSelector::SetStarsFromArray")) (jcase193)]
        [(or (equal? jswitch "LevelSelector::LevelSelector::GoToPageOfLevel")) (jcase194)]
        [(or (equal? jswitch "SetZOrder")) (jcase195)]
        [(or (equal? jswitch "ChangePlan")) (jcase196)]
        [(or (equal? jswitch "Health::Health::Hit")) (jcase197)]
        [(or (equal? jswitch "Health::Health::SetHealth")) (jcase198)]
        [(or (equal? jswitch "Turret::Turret::MoveClockwise")) (jcase199)]
        [(or (equal? jswitch "Turret::Turret::MoveCounterClockwise")) (jcase200)]
        [(or (equal? jswitch "Turret::Turret::MoveToward")) (jcase201)]
        [(or (equal? jswitch "Turret::Turret::SetAimingAngleToward")) (jcase202)]
        [(or (equal? jswitch "Turret::Turret::SetAimingAngle")) (jcase203)]
        [(or (equal? jswitch "PutAroundObject")) (jcase204)]
        [(or (equal? jswitch "PutAroundPosition")) (jcase205)]
        [(or (equal? jswitch "MagneticEffect::MagneticEffect::StopAttraction")) (jcase206)]
        [(or (equal? jswitch "MagneticEffect::MagneticEffect::Attraction")) (jcase207)]
        [(or (equal? jswitch "RectangleMovement::RectangleMovement::ToogleClockwise")) (jcase208)]
        [(or (equal? jswitch "RectangleMovement::RectangleMovement::TeleportToCorner")) (jcase209)]
        [(or (equal? jswitch "RectangleMovement::RectangleMovement::SetLeft")) (jcase210)]
        [(or (equal? jswitch "RectangleMovement::RectangleMovement::SetRight")) (jcase211)]
        [(or (equal? jswitch "RectangleMovement::RectangleMovement::SetTop")) (jcase212)]
        [(or (equal? jswitch "RectangleMovement::RectangleMovement::SetBottom")) (jcase213)]
        [(or (equal? jswitch "RectangleMovement::RectangleMovement::SetHorizontalEdgeDuration")) (jcase214)]
        [(or (equal? jswitch "RectangleMovement::RectangleMovement::SetVerticalEdgeDuration")) (jcase215)]
        [(or (equal? jswitch "CurvedMovement::SpeedPathMovement::SetPath")) (jcase216)]
        [(or (equal? jswitch "CurvedMovement::SpeedPathMovement::SetPositionOnPath")) (jcase217)]
        [(or (equal? jswitch "CurvedMovement::SpeedPathMovement::AccelarateAt")) (jcase218)]
        [(or (equal? jswitch "TourneVers")) (jcase219)]
        [(or (equal? jswitch "AddForceTowardObject")) (jcase220)]
        [(or (equal? jswitch "AddForceVers")) (jcase221)]
        [(or (equal? jswitch "AddForceAL")) (jcase222)]
        [(or (equal? jswitch "AddForceXY")) (jcase223)]
        [(or (equal? jswitch "Delete")) (jcase224)]
        [(or (equal? jswitch "PauseObjectTimer")) (jcase225)]
        [(or (equal? jswitch "UnPauseObjectTimer")) (jcase226)]
        [(or (equal? jswitch "RemoveObjectTimer")) (jcase227)]
        [(or (equal? jswitch "ResetObjectTimer")) (jcase228)]
        [(or (equal? jswitch "DrawPathfinding::DrawPathfinding::DrawPathfinding")) (jcase229)]
        [(or (equal? jswitch "PathfindingBehavior::MaxSpeed")) (jcase230)]
        [(or (equal? jswitch "CharacterMovement::ChooseAnimationDirection")) (jcase231)]
        [(or (equal? jswitch "NavMeshPathfinding::MoveTo")) (jcase232)]
        [(or (equal? jswitch "PathfindingBehavior::SetDestination")) (jcase233)]
        [(or (equal? jswitch "MultitouchJoystick::MultitouchJoystick::ActivateJoystick")) (jcase234)]
        [(or (equal? jswitch "RotateTowardAngle")) (jcase235)]
        [(or (equal? jswitch "TiledUnitsBar::TiledUnitsBar::SetValue")) (jcase236)]
        [(or (equal? jswitch "TiledSpriteObject::XOffset")) (jcase237)]
        [(or (equal? jswitch "TiledSpriteObject::YOffset")) (jcase238)]
        [(or (equal? jswitch "SeparateFromObjects")) (jcase239)]
        [(or (equal? jswitch "AddForceTowardPosition")) (jcase240)]
        [(or (equal? jswitch "TourneVersPos")) (jcase241)]
        [(or (equal? jswitch "RotateTowardPosition")) (jcase242)]
        [(or (equal? jswitch "SpriteToggleSwitch::SpriteToggleSwitch::SetChecked")) (jcase243)]
        [(or (equal? jswitch "DraggablePhysics::DraggablePhysics::SetMouseButton")) (jcase244)]
        [(or (equal? jswitch "DraggablePhysics::DraggablePhysics::ReleaseDrag")) (jcase245)]
        [(or (equal? jswitch "DraggablePhysics::DraggablePhysics::SetMaxForce")) (jcase246)]
        [(or (equal? jswitch "DraggablePhysics::DraggablePhysics::SetFrequency")) (jcase247)]
        [(or (equal? jswitch "DraggablePhysics::DraggablePhysics::SetDamping")) (jcase248)]
        [(or (equal? jswitch "FaceForward::FaceForward::SetRotationSpeed")) (jcase249)]
        [(or (equal? jswitch "PanelSpriteSlider::PanelSpriteSlider::SetValue")) (jcase250)]
        [(or (equal? jswitch "PanelSpriteSlider::PanelSpriteSlider::Activate")) (jcase251)]
        [(or (equal? jswitch "Checkbox::Checkbox::SetChecked")) (jcase252)]
        [(or (equal? jswitch "DraggableSliderControl::DraggableSliderControl::SetValue")) (jcase253)]
        [(or (equal? jswitch "DraggableSliderControl::DraggableSliderControl::SetValueMax")) (jcase254)]
        [(or (equal? jswitch "BitmapText::SetTint")) (jcase255)]
        [(or (equal? jswitch "BitmapText::BitmapTextObject::SetText")) (jcase256)]
        [(or (equal? jswitch "BehaviorRemapper::RemapForPlatformer::SetCustom")) (jcase257)]
        [(or (equal? jswitch "Recolorizer::SpriteRecolorizer::Recolorize")) (jcase258)]
        [(or (equal? jswitch "Recolorizer::PanelSpriteRecolorizer::Recolorize")) (jcase259)]
        [(or (equal? jswitch "Recolorizer::TiledSpriteRecolorizer::Recolorize")) (jcase260)]
        [(or (equal? jswitch "Recolorizer::SpriteRecolorizer::ResetColor")) (jcase261)]
        [(or (equal? jswitch "Recolorizer::PanelSpriteRecolorizer::ResetColor")) (jcase262)]
        [(or (equal? jswitch "Recolorizer::TiledSpriteRecolorizer::ResetColor")) (jcase263)]
        [(or (equal? jswitch "ChangeColor")) (jcase264)]
        [(or (equal? jswitch "ResizableCapability::ResizableBehavior::SetWidth")) (jcase265)]
        [(or (equal? jswitch "ResizableCapability::ResizableBehavior::SetHeight")) (jcase266)]
        [(or (equal? jswitch "TiledSpriteObject::Width")) (jcase267)]
        [(or (equal? jswitch "OpacityCapability::OpacityBehavior::SetValue")) (jcase268)]
        [(or (equal? jswitch "TiledSpriteObject::SetOpacity")) (jcase269)]
        [(or (equal? jswitch "PanelSpriteButton::PanelSpriteButton::SetOpacity")) (jcase270)]
        [(or (equal? jswitch "BitmapText::BitmapTextObject::SetOpacity")) (jcase271)]
        [(or (equal? jswitch "Opacity")) (jcase272)]
        [(or (equal? jswitch "ScalableCapability::ScalableBehavior::SetValue")) (jcase273)]
        [(or (equal? jswitch "Rotate")) (jcase274)]
        [(or (equal? jswitch "ChangeDirection")) (jcase275)]
        [(or (equal? jswitch "SetAngle")) (jcase276)]
        [(or (equal? jswitch "Arreter")) (jcase277)]
        [(or (equal? jswitch "ClearForces")) (jcase278)]
        [(or (equal? jswitch "SetStringObjectVariable")) (jcase279)]
        [(or (equal? jswitch "CancellableDraggable::CancellableDraggable::CancelLastDragging")) (jcase280)]
        [(or (equal? jswitch "CancellableDraggable::CancellableDraggable::CancelLastDraggingS")) (jcase281)]
        [(or (equal? jswitch "Sticker::Sticker::Unstick")) (jcase282)]
        [(or (equal? jswitch "Sticker::Sticker::Stick")) (jcase283)]
        [(or (equal? jswitch "SetObjectVariableAsBoolean")) (jcase284)]
        [(or (equal? jswitch "SetBooleanObjectVariable")) (jcase285)]
        [(or (equal? jswitch "ToggleObjectVariableAsBoolean")) (jcase286)]
        [(or (equal? jswitch "PushStringToObjectVariable")) (jcase287)]
        [(or (equal? jswitch "ObjectVariableRemoveAt")) (jcase288)]
        [(or (equal? jswitch "PushNumberToObjectVariable")) (jcase289)] [else (jcase290)])))))))
    (define/public (jm_applyEffectColor_3 _layer _effect _effects)
    (let ([_color JR.null][_argb JR.null])
      (let/ec jreturn
        (set! _color (JR.send _effects jm_getOrDefault_2 (JR.concat _effect "/color") ""))
        (when (equal? "false" (JR.send _effects jm_get_1 _effect))
            (begin
            (when (and (equal? _effect (JR.send _effects jm_get_1 "/activeColor")) (JR.send (JR.get-field f_originalColors (JR.get-field f_state this)) jm_containsKey_1 _layer))
                (begin
                (JR.set-field! f_basicColor (JR.get-field f_gdObject _layer) (JR.send (JR.get-field f_originalColors (JR.get-field f_state this)) jm_remove_1 _layer))
                (JR.send _layer jm_setBasicColor_1 (JR.get-field f_basicColor (JR.get-field f_gdObject _layer)))
                (JR.send _effects jm_remove_1 "/activeColor")))
            (jreturn (void))))
        (when (= (string-length _color) 0)
            (begin
            (jreturn (void))))
        (set! _argb 0)
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "NumberFormatException")) (lambda (jerror) (let ([_invalidColor (JR.caughtThrowable jerror)])
            (jreturn (void))))])
            (set! _argb (GDInstruction.jm_tintColor_1 _color)))
        (when (not (JR.send (JR.get-field f_originalColors (JR.get-field f_state this)) jm_containsKey_1 _layer))
            (begin
            (JR.send (JR.get-field f_originalColors (JR.get-field f_state this)) jm_put_2 _layer (JR.get-field f_basicColor (JR.get-field f_gdObject _layer)))))
        (JR.send _effects jm_put_2 "/activeColor" _effect)
        (JR.set-field! f_basicColor (JR.get-field f_gdObject _layer) (JR.send (SmallBasicColorCacheFactory.jm_getInstance_0) jm_getAndOrCreate_1 _argb))
        (JR.send _layer jm_setBasicColor_1 (JR.get-field f_basicColor (JR.get-field f_gdObject _layer))))))
    (define/override (jm_expressionProperty_2 _anyType _name)
    (let ()
      (let/ec jreturn
        (when (or (or (equal? "ClampCamera" (JR.get-field f_type this)) (equal? "SetCameraCenterX" (JR.get-field f_type this))) (equal? "SetCameraCenterY" (JR.get-field f_type this)))
            (begin
            (when (equal? "X" _name)
                (begin
                (jreturn (JR.toDouble (JR.i32 (- (JR.i32 (+ (JR.send _anyType jm_X_0) (JR.send (JR.get-field f_state this) jm_cameraLeft_1 (JR.get-field f_gdLayerName _anyType)))) (JR.send (JR.get-field f_state this) jm_projectedOrigin_2 (JR.get-field f_gdLayerName _anyType) #t)))))))
            (when (equal? "Y" _name)
                (begin
                (jreturn (JR.toDouble (JR.i32 (- (JR.i32 (+ (JR.send _anyType jm_Y_0) (JR.send (JR.get-field f_state this) jm_cameraTop_1 (JR.get-field f_gdLayerName _anyType)))) (JR.send (JR.get-field f_state this) jm_projectedOrigin_2 (JR.get-field f_gdLayerName _anyType) #f)))))))))
        (jreturn (super jm_expressionProperty_2 _anyType _name)))))
    (define/public (jm_pickedViewLayer_0)
    (let ([_layer JR.null])
      (let/ec jreturn
        (let/ec jbreak (JR.forEach (JR.get-field f_context this) (lambda (_layer)
                (let/ec jcontinue
            (when (and (not (JR.null? _layer)) (JR.send (JR.get-field f_selection this) jm_contains_1 _layer))
                (begin
                (jreturn _layer)))))))
        (jreturn (JR.send (JR.get-field f_selection this) jm_get_1 0)))))
    (define/public (jm_clampCamera_0)
    (let ([_name JR.null][_width JR.null][_height JR.null][_zoom JR.null][_visibleWidth JR.null][_visibleHeight JR.null][_dx JR.null][_dy JR.null][_left JR.null][_top JR.null][_right JR.null][_bottom JR.null])
      (let/ec jreturn
        (set! _name (JR.send this jm_s_1 5))
        (set! _width (JR.send (JR.get-field f_util this) jm_SceneWindowWidth_0))
        (set! _height (JR.send (JR.get-field f_util this) jm_SceneWindowHeight_0))
        (set! _zoom (JR.send (JR.get-field f_state this) jm_cameraZoom_1 _name))
        (set! _visibleWidth (max 1 (JR.castIntegral 'INT (JR.round JR.d2l (JR.fdiv (JR.toDouble _width) _zoom)))))
        (set! _visibleHeight (max 1 (JR.castIntegral 'INT (JR.round JR.d2l (JR.fdiv (JR.toDouble _height) _zoom)))))
        (set! _dx (JR.idiv (JR.i32 (- _width _visibleWidth)) 2))
        (set! _dy (JR.idiv (JR.i32 (- _height _visibleHeight)) 2))
        (set! _left (JR.i32 (- (JR.castIntegral 'INT (JR.send this jm_n_1 1)) _dx)))
        (set! _top (JR.i32 (- (JR.castIntegral 'INT (JR.send this jm_n_1 2)) _dy)))
        (set! _right (JR.i32 (- (JR.castIntegral 'INT (JR.send this jm_n_1 3)) _dx)))
        (set! _bottom (JR.i32 (- (JR.castIntegral 'INT (JR.send this jm_n_1 4)) _dy)))
        (JR.send (JR.get-field f_state this) jm_limitFollow_7 _name _left _top _right _bottom _visibleWidth _visibleHeight)
        (JR.send this jm_setCameraOrigin_3 _name (GDInstruction.jm_clamp_4 (JR.send (JR.get-field f_state this) jm_cameraLeft_1 _name) _left _right _visibleWidth) (GDInstruction.jm_clamp_4 (JR.send (JR.get-field f_state this) jm_cameraTop_1 _name) _top _bottom _visibleHeight)))))
    (define/public (jm_moveCamera_1 _horizontal)
    (let ([_name JR.null][_left JR.null][_top JR.null][_halfSize JR.null][_center JR.null][_operand JR.null][_next JR.null])
      (let/ec jreturn
        (set! _name (JR.send this jm_s_1 3))
        (set! _left (JR.send (JR.get-field f_state this) jm_cameraLeft_1 _name))
        (set! _top (JR.send (JR.get-field f_state this) jm_cameraTop_1 _name))
        (set! _halfSize (JR.idiv (if _horizontal (JR.send (JR.get-field f_util this) jm_SceneWindowWidth_0) (JR.send (JR.get-field f_util this) jm_SceneWindowHeight_0)) 2))
        (set! _center (JR.i32 (+ (if _horizontal _left _top) _halfSize)))
        (set! _operand (JR.send this jm_n_1 2))
        (set! _next 0)
        (let ([jswitch (JR.send this jm_p_1 1)]) (let/ec jbreak (letrec (
        [jcase1 (lambda () (void)
                (set! _next (JR.castIntegral 'INT (+ (JR.toDouble _center) _operand)))
                (jbreak (void)) (jcase2))]
        [jcase2 (lambda () (void)
                (set! _next (JR.castIntegral 'INT (- (JR.toDouble _center) _operand)))
                (jbreak (void)) (jcase3))]
        [jcase3 (lambda () (void)
                (set! _next (JR.castIntegral 'INT (* (JR.toDouble _center) _operand)))
                (jbreak (void)) (jcase4))]
        [jcase4 (lambda () (void)
                (when (= _operand 0.0)
                    (begin
                    (jreturn #f)))
                (set! _next (JR.castIntegral 'INT (JR.fdiv (JR.toDouble _center) _operand)))
                (jbreak (void)) (jcase5))]
        [jcase5 (lambda () (void)
            (void) (jcase6))]
        [jcase6 (lambda () (void)
                (set! _next (JR.castIntegral 'INT _operand))
                (jbreak (void)) (jcase7))]
        [jcase7 (lambda () (void)
                (raise (JR.newException "IllegalArgumentException" (JR.concat "Camera operator " (JR.str (JR.send this jm_p_1 1))))))]) (cond
        [(or (equal? jswitch "+")) (jcase1)]
        [(or (equal? jswitch "-")) (jcase2)]
        [(or (equal? jswitch "*")) (jcase3)]
        [(or (equal? jswitch "/")) (jcase4)]
        [(or (equal? jswitch "=")) (jcase5)]
        [(or (equal? jswitch "")) (jcase6)] [else (jcase7)]))))
        (if (JR.get-field f_roomView this)
            (begin
            (JR.send (JR.get-field f_state this) jm_centerWorldView_3 _name (if _horizontal (JR.i32 (- _next _halfSize)) _left) (if _horizontal _top (JR.i32 (- _next _halfSize)))))
            (begin
            (JR.send this jm_setCameraOrigin_3 _name (if _horizontal (JR.i32 (- _next _halfSize)) _left) (if _horizontal _top (JR.i32 (- _next _halfSize))))))
        (jreturn #t))))
    (define/public (jm_setCameraOrigin_3 _name _nextX _nextY)
    (let ([_deltaX JR.null][_deltaY JR.null][_manager JR.null][_layer JR.null][_i JR.null])
      (let/ec jreturn
        (when (or (JR.send (JR.get-field f_state this) jm_hasPhysics_0) (JR.send (JR.get-field f_platforms (JR.get-field f_state this)) jm_hasBodies_0))
            (begin
            (JR.send (JR.get-field f_state this) jm_centerWorldView_3 _name _nextX _nextY)
            (jreturn (void))))
        (set! _deltaX (JR.i32 (- (JR.send (JR.get-field f_state this) jm_cameraLeft_1 _name) _nextX)))
        (set! _deltaY (JR.i32 (- (JR.send (JR.get-field f_state this) jm_cameraTop_1 _name) _nextY)))
        (when (and (= _deltaX 0) (= _deltaY 0))
            (begin
            (jreturn (void))))
        (set! _manager (JR.get-field f_layerManager (JR.get-field f_state this)))
        (when (not (JR.null? _manager))
            (begin
            (begin
                (set! _i 0)
                (let/ec jbreak (let jloop () (when (< _i (JR.send _manager jm_getSize_0))
                    (let/ec jcontinue
                (when (is-a? (JR.send _manager jm_getLayerAt_1 _i) (GDGameLayer.jclassValue))
                    (begin
                    (set! _layer (JR.send _manager jm_getLayerAt_1 _i))
                    (when (equal? _name (JR.get-field f_gdLayerName (JR.get-field f_gdObject _layer)))
                        (begin
                        (JR.send _layer jm_setPosition_3 (JR.i32 (+ (JR.send _layer jm_getXP_0) _deltaX)) (JR.i32 (+ (JR.send _layer jm_getYP_0) _deltaY)) (JR.send _layer jm_getZP_0))
                        (JR.send _layer jm_updateGDObject_1 (JR.get-field f_timeDelta (JR.get-field f_globalsGameTickTimeDelayHelper (JR.get-field f_util this)))))))))
                    (set! _i (JR.i32 (+ _i 1))) (jloop)))))))
        (JR.send (JR.get-field f_cameraX (JR.get-field f_state this)) jm_put_2 _name _nextX)
        (JR.send (JR.get-field f_cameraY (JR.get-field f_state this)) jm_put_2 _name _nextY))))
    (define/public (jm_castViewRay_1 _picked)
    (let ([_range JR.null][_best JR.null][_nearest JR.null][_layer JR.null][_anyType JR.null][_z JR.null][_depth JR.null][_hit JR.null][_index JR.null])
      (let/ec jreturn
        (when (not (JR.get-field f_hasViewRay (JR.get-field f_state this)))
            (begin
            (raise (JR.newException "IllegalStateException" "Camera view ray unavailable"))))
        (set! _range (JR.send this jm_n_1 2))
        (when (not (> _range 0.0))
            (begin
            (jreturn #f)))
        (JR.send this jm_collect_2 (JR.send this jm_p_1 1) (JR.get-field f_selection this))
        (set! _best (JR.i32 (- 1)))
        (set! _nearest (Double.jstatic_POSITIVE_INFINITY))
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (< _index (JR.send (JR.get-field f_selection this) jm_size_0))
                (let/ec jcontinue
            (set! _layer (JR.send (JR.get-field f_selection this) jm_get_1 _index))
            (when (JR.send _layer jm_isDestroyed_0)
                (begin
                (jcontinue (void))))
            (set! _anyType (JR.get-field f_gdObject _layer))
            (when (not (JR.send (JR.get-field f_variables this) jm_has_2 _anyType "ProjectionDepth"))
                (begin
                (jcontinue (void))))
            (set! _z (JR.toDouble (JR.send (JR.get-field f_variables this) jm_get_2 _anyType "ProjectionZ")))
            (set! _depth (JR.toDouble (JR.send (JR.get-field f_variables this) jm_get_2 _anyType "ProjectionDepth")))
            (set! _hit (GDInstruction.jm_boxHit_8 (JR.get-field f_state this) _range (JR.send _anyType jm_X_0) (JR.send _anyType jm_Y_0) (JR.send _anyType jm_X2_0) (JR.send _anyType jm_Y2_0) _z _depth))
            (when (< _hit _nearest)
                (begin
                (set! _nearest _hit)
                (set! _best _index))))
                (set! _index (JR.i32 (+ _index 1))) (jloop)))))
        (when (< _best 0)
            (begin
            (jreturn #f)))
        (JR.set-field! f_intersectionX (JR.get-field f_state this) (+ (JR.get-field f_rayX (JR.get-field f_state this)) (* _nearest (JR.get-field f_rayDX (JR.get-field f_state this)))))
        (JR.set-field! f_intersectionY (JR.get-field f_state this) (+ (JR.get-field f_rayY (JR.get-field f_state this)) (* _nearest (JR.get-field f_rayDY (JR.get-field f_state this)))))
        (JR.send this jm_pick_2 _picked (JR.send (JR.get-field f_selection this) jm_get_1 _best))
        (jreturn #t))))
    (define/public (jm_withRayMask_3 _name _animation _polygons)
    (let ([_masks JR.null])
      (let/ec jreturn
        (set! _masks (JR.newArray JR.null (JR.i32 (+ (JR.length (JR.get-field f_rayMasks this)) 1))))
        (JR.arraycopy (JR.get-field f_rayMasks this) 0 _masks 0 (JR.length (JR.get-field f_rayMasks this)))
        (vector-set! _masks (JR.length (JR.get-field f_rayMasks this)) (GDInstruction_RayMask.jnew_3 _name _animation _polygons))
        (JR.set-field! f_rayMasks this _masks)
        (jreturn this))))
    (define/public (jm_spriteHit_6 _anyType _x _y _dx _dy _far)
    (let ([_originX JR.null][_originY JR.null][_best JR.null][_t JR.null][_polygon JR.null][_mask JR.null])
      (let/ec jreturn
        (let/ec jbreak (JR.forEach (JR.get-field f_rayMasks this) (lambda (_mask)
                (let/ec jcontinue
            (when (or (not (JR.equals (JR.get-field f_name _mask) (JR.get-field f_name _anyType))) (not (= (JR.get-field f_animation _mask) (JR.get-field f_animation _anyType))))
                (begin
                (jcontinue (void))))
            (when (or (= (JR.get-field f_scaleX _anyType) 0.0) (= (JR.get-field f_scaleY _anyType) 0.0))
                (begin
                (jreturn (Double.jstatic_NaN))))
            (set! _originX (JR.toDouble (if (< (JR.get-field f_scaleX _anyType) 0.0) (JR.send _anyType jm_X2_0) (JR.send _anyType jm_X_0))))
            (set! _originY (JR.toDouble (if (< (JR.get-field f_scaleY _anyType) 0.0) (JR.send _anyType jm_Y2_0) (JR.send _anyType jm_Y_0))))
            (set! _best (Double.jstatic_NaN))
            (let/ec jbreak (JR.forEach (JR.get-field f_polygons _mask) (lambda (_polygon)
                    (let/ec jcontinue
                (set! _t (GDInstruction.jm_hitPolygon_6 _polygon (JR.fdiv (- _x _originX) (JR.get-field f_scaleX _anyType)) (JR.fdiv (- _y _originY) (JR.get-field f_scaleY _anyType)) (JR.fdiv _dx (JR.get-field f_scaleX _anyType)) (JR.fdiv _dy (JR.get-field f_scaleY _anyType)) _far))
                (when (or (Double.jm_isNaN_1 _best) (if _far (> _t _best) (< _t _best)))
                    (begin
                    (set! _best _t)))))))
            (jreturn _best)))))
        (jreturn (GDInstruction.jm_hit_9 _x _y _dx _dy (JR.send _anyType jm_X_0) (JR.send _anyType jm_Y_0) (JR.send _anyType jm_X2_0) (JR.send _anyType jm_Y2_0) _far)))))
    (define/public (jm_raycast_1 _picked)
    (let ([_x JR.null][_y JR.null][_polar JR.null][_first JR.null][_second JR.null][_dx JR.null][_dy JR.null][_far JR.null][_best JR.null][_found JR.null][_anyType JR.null][_radians JR.null][_cos JR.null][_sin JR.null][_ox JR.null][_oy JR.null][_fraction JR.null][_i JR.null][_hits JR.null][_target JR.null])
      (let/ec jreturn
        (set! _x (JR.send this jm_n_1 1))
        (set! _y (JR.send this jm_n_1 2))
        (set! _polar (equal? (JR.get-field f_type this) "Raycast"))
        (set! _first (JR.send this jm_n_1 3))
        (set! _second (JR.send this jm_n_1 4))
        (set! _dx (if _polar (* (cos (toRadians _first)) _second) (- _first _x)))
        (set! _dy (if _polar (* (sin (toRadians _first)) _second) (- _second _y)))
        (set! _far (JR.get-field f_inverted this))
        (set! _best (JR.toDouble (if _far (JR.i32 (- 1)) 2)))
        (set! _found (JR.i32 (- 1)))
        (begin
            (set! _i 0)
            (let/ec jbreak (let jloop () (when (< _i (JR.send (JR.get-field f_selection this) jm_size_0))
                (let/ec jcontinue
            (set! _anyType (JR.get-field f_gdObject (JR.send (JR.get-field f_selection this) jm_get_1 _i)))
            (set! _radians (toRadians (if _polar (JR.send _anyType jm_Angle_0) 0)))
            (set! _cos (cos _radians))
            (set! _sin (sin _radians))
            (set! _ox (JR.i32 (- (+ _x (* (JR.get-field f_originX this) (abs (JR.get-field f_scaleX _anyType)))) (JR.send _anyType jm_CenterX_0))))
            (set! _oy (JR.i32 (- (+ _y (* (JR.get-field f_originY this) (abs (JR.get-field f_scaleY _anyType)))) (JR.send _anyType jm_CenterY_0))))
            (set! _fraction (JR.send this jm_spriteHit_6 _anyType (+ (+ (JR.toDouble (JR.send _anyType jm_CenterX_0)) (* _ox _cos)) (* _oy _sin)) (- (+ (JR.toDouble (JR.send _anyType jm_CenterY_0)) (* _oy _cos)) (* _ox _sin)) (+ (* _dx _cos) (* _dy _sin)) (- (* _dy _cos) (* _dx _sin)) _far))
            (when (if _far (>= _fraction _best) (<= _fraction _best))
                (begin
                (set! _best _fraction)
                (set! _found _i))))
                (set! _i (JR.i32 (+ _i 1))) (jloop)))))
        (when (< _found 0)
            (begin
            (jreturn #f)))
        (JR.send (JR.get-field f_variables this) jm_set_3 (JR.get-field f_scene this) (JR.send this jm_p_1 5) (+ _x (* _best _dx)))
        (JR.send (JR.get-field f_variables this) jm_set_3 (JR.get-field f_scene this) (JR.send this jm_p_1 6) (+ _y (* _best _dy)))
        (when (>= (JR.get-field f_resultNode this) 0)
            (begin
            (set! _hits (JR.send (JR.get-field f_state this) jm_picks_1 (JR.get-field f_resultNode this)))
            (let/ec jbreak (JR.forEach (JR.get-field f_selection this) (lambda (_target)
                    (let/ec jcontinue
                (JR.send _hits jm_consider_1 _target)))))
            (JR.send _hits jm_include_1 (JR.send (JR.get-field f_selection this) jm_get_1 _found))))
        (JR.send this jm_pick_2 _picked (JR.send (JR.get-field f_selection this) jm_get_1 _found))
        (jreturn #t))))))
(define (GDInstruction.jclassValue) GDInstruction%)
(JR.registerType "GDInstruction" GDInstruction%)

(JR.registerClass! GDInstruction% GDInstructionOperands% #f)

(define GDInstruction.jcell_NO_PICK 'jnone)
(define (GDInstruction.jstatic_NO_PICK)
  (JR.clinitChain GDInstructionOperands%)
  (when (eq? GDInstruction.jcell_NO_PICK 'jnone) (set! GDInstruction.jcell_NO_PICK (JR.newArray JR.null 0)))
  GDInstruction.jcell_NO_PICK)
(define (GDInstruction.jsetstatic_NO_PICK value)
  (JR.clinitChain GDInstructionOperands%) (set! GDInstruction.jcell_NO_PICK value))

(define GDInstruction.jcell_NO_ORBIT 'jnone)
(define (GDInstruction.jstatic_NO_ORBIT)
  (JR.clinitChain GDInstructionOperands%)
  (when (eq? GDInstruction.jcell_NO_ORBIT 'jnone) (set! GDInstruction.jcell_NO_ORBIT (GDInstructionState_Orbit.jnew_0)))
  GDInstruction.jcell_NO_ORBIT)
(define (GDInstruction.jsetstatic_NO_ORBIT value)
  (JR.clinitChain GDInstructionOperands%) (set! GDInstruction.jcell_NO_ORBIT value))

(define GDInstruction.jcell_NO_RECOLOR_IMAGES 'jnone)
(define (GDInstruction.jstatic_NO_RECOLOR_IMAGES)
  (JR.clinitChain GDInstructionOperands%)
  (when (eq? GDInstruction.jcell_NO_RECOLOR_IMAGES 'jnone) (set! GDInstruction.jcell_NO_RECOLOR_IMAGES (JR.newArray JR.null 0 0)))
  GDInstruction.jcell_NO_RECOLOR_IMAGES)
(define (GDInstruction.jsetstatic_NO_RECOLOR_IMAGES value)
  (JR.clinitChain GDInstructionOperands%) (set! GDInstruction.jcell_NO_RECOLOR_IMAGES value))

(define GDInstruction.jcell_NO_RECOLOR_NAMES 'jnone)
(define (GDInstruction.jstatic_NO_RECOLOR_NAMES)
  (JR.clinitChain GDInstructionOperands%)
  (when (eq? GDInstruction.jcell_NO_RECOLOR_NAMES 'jnone) (set! GDInstruction.jcell_NO_RECOLOR_NAMES (JR.newArray JR.null 0 0)))
  GDInstruction.jcell_NO_RECOLOR_NAMES)
(define (GDInstruction.jsetstatic_NO_RECOLOR_NAMES value)
  (JR.clinitChain GDInstructionOperands%) (set! GDInstruction.jcell_NO_RECOLOR_NAMES value))

(define GDInstruction.jcell_NO_SAVE_BINDINGS 'jnone)
(define (GDInstruction.jstatic_NO_SAVE_BINDINGS)
  (JR.clinitChain GDInstructionOperands%)
  (when (eq? GDInstruction.jcell_NO_SAVE_BINDINGS 'jnone) (set! GDInstruction.jcell_NO_SAVE_BINDINGS (GDSceneSave_Definition.jnew_0)))
  GDInstruction.jcell_NO_SAVE_BINDINGS)
(define (GDInstruction.jsetstatic_NO_SAVE_BINDINGS value)
  (JR.clinitChain GDInstructionOperands%) (set! GDInstruction.jcell_NO_SAVE_BINDINGS value))

(define GDInstruction.jcell_NO_TESTER_CONTROLS 'jnone)
(define (GDInstruction.jstatic_NO_TESTER_CONTROLS)
  (JR.clinitChain GDInstructionOperands%)
  (when (eq? GDInstruction.jcell_NO_TESTER_CONTROLS 'jnone) (set! GDInstruction.jcell_NO_TESTER_CONTROLS (JR.newArray JR.null 0 0)))
  GDInstruction.jcell_NO_TESTER_CONTROLS)
(define (GDInstruction.jsetstatic_NO_TESTER_CONTROLS value)
  (JR.clinitChain GDInstructionOperands%) (set! GDInstruction.jcell_NO_TESTER_CONTROLS value))

(define GDInstruction.jcell_NO_DEFAULTS 'jnone)
(define (GDInstruction.jstatic_NO_DEFAULTS)
  (JR.clinitChain GDInstructionOperands%)
  (when (eq? GDInstruction.jcell_NO_DEFAULTS 'jnone) (set! GDInstruction.jcell_NO_DEFAULTS (JR.newArray JR.null 0)))
  GDInstruction.jcell_NO_DEFAULTS)
(define (GDInstruction.jsetstatic_NO_DEFAULTS value)
  (JR.clinitChain GDInstructionOperands%) (set! GDInstruction.jcell_NO_DEFAULTS value))

(define GDInstruction.jcell_NO_HEALTH_DEFAULTS 'jnone)
(define (GDInstruction.jstatic_NO_HEALTH_DEFAULTS)
  (JR.clinitChain GDInstructionOperands%)
  (when (eq? GDInstruction.jcell_NO_HEALTH_DEFAULTS 'jnone) (set! GDInstruction.jcell_NO_HEALTH_DEFAULTS (JR.newArray JR.null 0 0)))
  GDInstruction.jcell_NO_HEALTH_DEFAULTS)
(define (GDInstruction.jsetstatic_NO_HEALTH_DEFAULTS value)
  (JR.clinitChain GDInstructionOperands%) (set! GDInstruction.jcell_NO_HEALTH_DEFAULTS value))

(define GDInstruction.jcell_NO_CONTACT 'jnone)
(define (GDInstruction.jstatic_NO_CONTACT)
  (JR.clinitChain GDInstructionOperands%)
  (when (eq? GDInstruction.jcell_NO_CONTACT 'jnone) (set! GDInstruction.jcell_NO_CONTACT (JR.newTypedArray #\D 0.0 0)))
  GDInstruction.jcell_NO_CONTACT)
(define (GDInstruction.jsetstatic_NO_CONTACT value)
  (JR.clinitChain GDInstructionOperands%) (set! GDInstruction.jcell_NO_CONTACT value))

(define GDInstruction.jcell_BOMB_CELL 'jnone)
(define (GDInstruction.jstatic_BOMB_CELL)
  (when (eq? GDInstruction.jcell_BOMB_CELL 'jnone) (set! GDInstruction.jcell_BOMB_CELL 48))
  GDInstruction.jcell_BOMB_CELL)
(define (GDInstruction.jsetstatic_BOMB_CELL value)
  (JR.clinitChain GDInstructionOperands%) (set! GDInstruction.jcell_BOMB_CELL value))

(define GDInstruction.jcell_BOMB_CLEARANCE 'jnone)
(define (GDInstruction.jstatic_BOMB_CLEARANCE)
  (when (eq? GDInstruction.jcell_BOMB_CLEARANCE 'jnone) (set! GDInstruction.jcell_BOMB_CLEARANCE 59))
  GDInstruction.jcell_BOMB_CLEARANCE)
(define (GDInstruction.jsetstatic_BOMB_CLEARANCE value)
  (JR.clinitChain GDInstructionOperands%) (set! GDInstruction.jcell_BOMB_CLEARANCE value))

(define GDInstruction.jcell_BOMB_DEPTH 'jnone)
(define (GDInstruction.jstatic_BOMB_DEPTH)
  (when (eq? GDInstruction.jcell_BOMB_DEPTH 'jnone) (set! GDInstruction.jcell_BOMB_DEPTH 10))
  GDInstruction.jcell_BOMB_DEPTH)
(define (GDInstruction.jsetstatic_BOMB_DEPTH value)
  (JR.clinitChain GDInstructionOperands%) (set! GDInstruction.jcell_BOMB_DEPTH value))

(define GDInstruction.jcell_NO_MASKS 'jnone)
(define (GDInstruction.jstatic_NO_MASKS)
  (JR.clinitChain GDInstructionOperands%)
  (when (eq? GDInstruction.jcell_NO_MASKS 'jnone) (set! GDInstruction.jcell_NO_MASKS (JR.newArray JR.null 0)))
  GDInstruction.jcell_NO_MASKS)
(define (GDInstruction.jsetstatic_NO_MASKS value)
  (JR.clinitChain GDInstructionOperands%) (set! GDInstruction.jcell_NO_MASKS value))

(define (GDInstruction.jinit_6 this _scene _game _channels _type _inverted _parameters)
  (GDInstructionOperands.jinit_2 this _scene _game)
    
    
    
    
    (set-field! f_creationBindings this (ArrayList.jnew_0))
    (set-field! f_orbitDefaults this (GDInstruction.jstatic_NO_ORBIT))
    (set-field! f_namedObjects this (HashMap.jnew_0))
    (set-field! f_dungeonImages this (HashMap.jnew_0))
    (set-field! f_sliceImages this (HashMap.jnew_0))
    (set-field! f_recolorImages this (GDInstruction.jstatic_NO_RECOLOR_IMAGES))
    (set-field! f_recolorNames this (GDInstruction.jstatic_NO_RECOLOR_NAMES))
    (set-field! f_targetCollision this (JR.i32 (- 1)))
    
    
    (set-field! f_collisionContext this (GDInstruction.jstatic_NO_PICK))
    (set-field! f_createSource this (GDInstruction.jstatic_NO_PICK))
    (set-field! f_collisionActionOffset this (JR.i32 (- 1)))
    (set-field! f_choiceBounds this (JR.newTypedArray #\I 0 0))
    (set-field! f_choiceName this "")
    (set-field! f_selectionBoxes this (JR.newArray JR.null 0))
    
    
    
    
    (set-field! f_floodTiles this (JR.newArray JR.null 0))
    (set-field! f_bubble this (GDChatBubble.jstatic_NONE))
    (set-field! f_bubbleText this (JR.newArray JR.null 0))
    (set-field! f_bubbleInitial this (JR.newArray JR.null 0))
    (set-field! f_resultNode this (JR.i32 (- 1)))
    (set-field! f_saveBindings this (GDInstruction.jstatic_NO_SAVE_BINDINGS))
    (set-field! f_sceneConditionArguments this (JR.i32 (- 1)))
    
    
    (set-field! f_directoryResult this "")
    (set-field! f_testerControls this (GDInstruction.jstatic_NO_TESTER_CONTROLS))
    
    
    
    
    (set-field! f_absorptionSource this (JR.i32 (- 1)))
    (set-field! f_absorptionTarget this (JR.i32 (- 1)))
    (set-field! f_numberFilters this (ArrayList.jnew_0))
    (set-field! f_stringFilters this (ArrayList.jnew_0))
    (set-field! f_captionFilters this (ArrayList.jnew_0))
    (set-field! f_behaviorExpressions this (HashMap.jnew_0))
    
    (set-field! f_behaviorDefaults this (GDInstruction.jstatic_NO_DEFAULTS))
    
    (set-field! f_healthDefaults this (GDInstruction.jstatic_NO_HEALTH_DEFAULTS))
    
    
    
    (set-field! f_buttonFilter this "")
    
    
    
    (set-field! f_objectSlot this (JR.i32 (- 1)))
    
    
    
    
    
    (set-field! f_collisionSlot this (JR.i32 (- 1)))
    
    
    
    (set-field! f_pairFrame this (JR.i32 (- 1)))
    
    
    
    (set-field! f_cameraPointer this (JR.i32 (- 1)))
    
    
    
    (set-field! f_spawnTarget this (JR.newArray JR.null 1))
    (set-field! f_rayMasks this (GDInstruction.jstatic_NO_MASKS))
    (let ()
      (let/ec jreturn
        (void)
        (JR.set-field! f_type this _type)
        (when (or (or (or (or (or (equal? "DialogueTree::KeyPressed" _type) (equal? "DialogueTree::KeyReleased" _type)) (equal? "KeyFromTextPressed" _type)) (equal? "KeyFromTextReleased" _type)) (equal? "AnyKeyPressed" _type)) (equal? "AnyKeyReleased" _type))
            (begin
            (GDGameInputProcessor.jm_registerLetterInput_1 _scene)))
        (JR.set-field! f_inverted this _inverted)
        (JR.set-field! f_channels this _channels)
        (JR.set-field! f_parameters this _parameters))))
(define (GDInstruction.jnew_6 _scene _game _channels _type _inverted _parameters)
  (JR.clinitChain GDInstructionOperands%)
  (define this (new GDInstruction% [jclass "GDInstruction"]))
  (GDInstruction.jinit_6 this _scene _game _channels _type _inverted _parameters)
  this)

(define (GDInstruction.jm_copyValue_1 _source)
  (JR.clinitChain GDInstructionOperands%)
    (let ([_result JR.null][_values JR.null][_key JR.null][_copy JR.null][_child JR.null][_length JR.null][_component JR.null][_i JR.null])
      (let/ec jreturn
        (when (is-a? _source Map%)
            (begin
            (set! _result (HashMap.jnew_0))
            (set! _values _source)
            (let/ec jbreak (JR.forEach (JR.send _values jm_keySet_0) (lambda (_key)
                    (let/ec jcontinue
                (JR.send _result jm_put_2 (JR.toString _key) (GDInstruction.jm_copyValue_1 (JR.send _values jm_get_1 _key)))))))
            (jreturn _result)))
        (when (is-a? _source ArrayList%)
            (begin
            (set! _copy (ArrayList.jnew_0))
            (let/ec jbreak (JR.forEach _source (lambda (_child)
                    (let/ec jcontinue
                (JR.send _copy jm_add_1 (GDInstruction.jm_copyValue_1 _child))))))
            (jreturn _copy)))
        (when (JR.send (JR.javaClass _source) jm_isArray_0)
            (begin
            (set! _length (Array.jm_getLength_1 _source))
            (set! _component (JR.send (JR.javaClass _source) jm_getComponentType_0))
            (set! _copy (Array.jm_newInstance_2 _component _length))
            (if (JR.send _component jm_isPrimitive_0)
                (begin
                (JR.arraycopy _source 0 _copy 0 _length))
                (begin
                (begin
                    (set! _i 0)
                    (let/ec jbreak (let jloop () (when (< _i _length)
                        (let/ec jcontinue
                    (set! _child (Array.jm_get_2 _source _i))
                    (when (not (JR.null? _child))
                        (begin
                        (Array.jm_set_3 _copy _i (GDInstruction.jm_copyValue_1 _child)))))
                        (set! _i (JR.i32 (+ _i 1))) (jloop)))))))
            (jreturn _copy)))
        (jreturn _source))))

(define (GDInstruction.jm_tileOverlap_5 _map _left _top _right _bottom)
  (JR.clinitChain GDInstructionOperands%)
    (let ([_surfaces JR.null][_i JR.null])
      (let/ec jreturn
        (set! _surfaces (JR.get-field f_tileSurfaces _map))
        (begin
            (set! _i 0)
            (let/ec jbreak (let jloop () (when (< _i (JR.length _surfaces))
                (let/ec jcontinue
            (when (and (and (and (> _right (JR.toDouble (JR.i32 (+ (JR.send _map jm_getXP_0) (vector-ref _surfaces _i))))) (> _bottom (JR.toDouble (JR.i32 (+ (JR.send _map jm_getYP_0) (vector-ref _surfaces (JR.i32 (+ _i 1)))))))) (< _left (JR.toDouble (JR.i32 (+ (JR.send _map jm_getXP_0) (vector-ref _surfaces (JR.i32 (+ _i 2)))))))) (< _top (JR.toDouble (JR.i32 (+ (JR.send _map jm_getYP_0) (vector-ref _surfaces (JR.i32 (+ _i 3))))))))
                (begin
                (jreturn #t))))
                (set! _i (JR.i32 (+ _i 4))) (jloop)))))
        (jreturn #f))))

(define (GDInstruction.jm_intersectsTiles_2 _map _other)
  (JR.clinitChain GDInstructionOperands%)
    (let ([_surfaces JR.null][_i JR.null])
      (let/ec jreturn
        (set! _surfaces (JR.get-field f_tileSurfaces _other))
        (when (eq? _surfaces (GDGameLayer.jstatic_NO_TILE_SURFACES))
            (begin
            (jreturn (GDInstruction.jm_tileOverlap_5 _map (GDInstructionOperands.jm_property_2 (JR.get-field f_gdObject _other) "BoundingBoxLeft") (GDInstructionOperands.jm_property_2 (JR.get-field f_gdObject _other) "BoundingBoxTop") (GDInstructionOperands.jm_property_2 (JR.get-field f_gdObject _other) "BoundingBoxRight") (GDInstructionOperands.jm_property_2 (JR.get-field f_gdObject _other) "BoundingBoxBottom")))))
        (begin
            (set! _i 0)
            (let/ec jbreak (let jloop () (when (< _i (JR.length _surfaces))
                (let/ec jcontinue
            (when (GDInstruction.jm_tileOverlap_5 _map (JR.i32 (+ (JR.send _other jm_getXP_0) (vector-ref _surfaces _i))) (JR.i32 (+ (JR.send _other jm_getYP_0) (vector-ref _surfaces (JR.i32 (+ _i 1))))) (JR.i32 (+ (JR.send _other jm_getXP_0) (vector-ref _surfaces (JR.i32 (+ _i 2))))) (JR.i32 (+ (JR.send _other jm_getYP_0) (vector-ref _surfaces (JR.i32 (+ _i 3))))))
                (begin
                (jreturn #t))))
                (set! _i (JR.i32 (+ _i 4))) (jloop)))))
        (jreturn #f))))

(define (GDInstruction.jm_orbitContact_3 _surface _moving _contact)
  (JR.clinitChain GDInstructionOperands%)
    (let ([_angle JR.null][_cos JR.null][_sin JR.null][_dx JR.null][_dy JR.null][_c JR.null][_s JR.null][_u JR.null][_v JR.null][_along JR.null][_across JR.null][_sign JR.null])
      (let/ec jreturn
        (set! _angle (toRadians (JR.send _surface jm_Angle_0)))
        (set! _cos (cos _angle))
        (set! _sin (sin _angle))
        (set! _dx (JR.toDouble (JR.i32 (- (JR.send _moving jm_CenterX_0) (JR.send _surface jm_CenterX_0)))))
        (set! _dy (JR.toDouble (JR.i32 (- (JR.send _moving jm_CenterY_0) (JR.send _surface jm_CenterY_0)))))
        (set! _c (abs _cos))
        (set! _s (abs _sin))
        (when (or (> (JR.i32 (* 2 (abs _dx))) (+ (+ (JR.toDouble (JR.get-field f_width _moving)) (* _c (JR.toDouble (JR.get-field f_width _surface)))) (* _s (JR.toDouble (JR.get-field f_height _surface))))) (> (JR.i32 (* 2 (abs _dy))) (+ (+ (JR.toDouble (JR.get-field f_height _moving)) (* _s (JR.toDouble (JR.get-field f_width _surface)))) (* _c (JR.toDouble (JR.get-field f_height _surface))))))
            (begin
            (jreturn #f)))
        (set! _u (+ (* _dx _cos) (* _dy _sin)))
        (set! _v (- (* _dy _cos) (* _dx _sin)))
        (set! _along (- (* (+ (+ (JR.toDouble (JR.get-field f_width _surface)) (* _c (JR.toDouble (JR.get-field f_width _moving)))) (* _s (JR.toDouble (JR.get-field f_height _moving)))) 0.5) (abs _u)))
        (set! _across (- (* (+ (+ (JR.toDouble (JR.get-field f_height _surface)) (* _s (JR.toDouble (JR.get-field f_width _moving)))) (* _c (JR.toDouble (JR.get-field f_height _moving)))) 0.5) (abs _v)))
        (when (or (< _along 0.0) (< _across 0.0))
            (begin
            (jreturn #f)))
        (when (= (JR.length _contact) 3)
            (begin
            (set! _sign (copySign 1.0 (if (< _along _across) _u _v)))
            (vector-set! _contact 0 (* _sign (if (< _along _across) _cos (- _sin))))
            (vector-set! _contact 1 (* _sign (if (< _along _across) _sin _cos)))
            (vector-set! _contact 2 (JR.i32 (+ (min _along _across) 1)))))
        (jreturn #t))))

(define (GDInstruction.jm_fieldContact_3 _field _body _displacement)
  (JR.clinitChain GDInstructionOperands%)
    (let ([_left JR.null][_right JR.null][_top JR.null][_bottom JR.null][_west JR.null][_east JR.null][_north JR.null][_south JR.null][_bounds JR.null][_x JR.null][_y JR.null][_endX JR.null][_endY JR.null][_i JR.null][_dx JR.null][_dy JR.null])
      (let/ec jreturn
        (set! _left (GDInstructionOperands.jm_edgeCoordinate_2 _body "BoundingBoxLeft"))
        (set! _right (GDInstructionOperands.jm_edgeCoordinate_2 _body "BoundingBoxRight"))
        (set! _top (GDInstructionOperands.jm_edgeCoordinate_2 _body "BoundingBoxTop"))
        (set! _bottom (GDInstructionOperands.jm_edgeCoordinate_2 _body "BoundingBoxBottom"))
        (set! _west 0.0)
        (set! _east 0.0)
        (set! _north 0.0)
        (set! _south 0.0)
        (set! _bounds (JR.send _field jm_hitboxes_0))
        (begin
            (set! _i 0)
            (let/ec jbreak (let jloop () (when (< _i (JR.length _bounds))
                (let/ec jcontinue
            (set! _x (vector-ref _bounds _i))
            (set! _y (vector-ref _bounds (JR.i32 (+ _i 1))))
            (set! _endX (JR.i32 (+ _x (vector-ref _bounds (JR.i32 (+ _i 2))))))
            (set! _endY (JR.i32 (+ _y (vector-ref _bounds (JR.i32 (+ _i 3))))))
            (when (or (or (or (<= _right (JR.toDouble _x)) (>= _left (JR.toDouble _endX))) (>= _top (JR.toDouble _endY))) (<= _bottom (JR.toDouble _y)))
                (begin
                (jcontinue (void))))
            (when (= (JR.length _displacement) 0)
                (begin
                (jreturn #t)))
            (set! _west (max _west (- _right (JR.toDouble _x))))
            (set! _east (max _east (- (JR.toDouble _endX) _left)))
            (set! _north (max _north (- _bottom (JR.toDouble _y))))
            (set! _south (max _south (- (JR.toDouble _endY) _top))))
                (set! _i (JR.i32 (+ _i 4))) (jloop)))))
        (when (= _west 0.0)
            (begin
            (jreturn #f)))
        (set! _dx (if (< _west _east) (- (ceil _west)) (ceil _east)))
        (set! _dy (if (< _north _south) (- (ceil _north)) (ceil _south)))
        (vector-set! _displacement 0 (if (< (abs _dx) (abs _dy)) _dx (JR.toDouble 0)))
        (vector-set! _displacement 1 (if (< (abs _dx) (abs _dy)) (JR.toDouble 0) _dy))
        (jreturn #t))))

(define (GDInstruction.jm_intersects_2 _first _second)
  (JR.clinitChain GDInstructionOperands%)
    (let ([_a JR.null][_b JR.null])
      (let/ec jreturn
        (when (or (or (eq? _first _second) (JR.send _first jm_isDestroyed_0)) (JR.send _second jm_isDestroyed_0))
            (begin
            (jreturn #f)))
        (when (not (eq? (JR.get-field f_field _first) (GDMarchingField.jstatic_EMPTY)))
            (begin
            (jreturn (GDInstruction.jm_fieldContact_3 (JR.get-field f_field _first) _second (GDInstruction.jstatic_NO_CONTACT)))))
        (when (not (eq? (JR.get-field f_field _second) (GDMarchingField.jstatic_EMPTY)))
            (begin
            (jreturn (GDInstruction.jm_fieldContact_3 (JR.get-field f_field _second) _first (GDInstruction.jstatic_NO_CONTACT)))))
        (when (and (JR.send _first jm_hasPathBox_0) (JR.send _second jm_hasPathBox_0))
            (begin
            (jreturn (JR.send _first jm_pathContact_1 _second))))
        (set! _a (JR.get-field f_gdObject _first))
        (set! _b (JR.get-field f_gdObject _second))
        (when (and (JR.get-field f_orbitSurface _b) (= (JR.send _a jm_Angle_0) 0))
            (begin
            (jreturn (GDInstruction.jm_orbitContact_3 _b _a (GDInstruction.jstatic_NO_CONTACT)))))
        (when (and (JR.get-field f_orbitSurface _a) (= (JR.send _b jm_Angle_0) 0))
            (begin
            (jreturn (GDInstruction.jm_orbitContact_3 _a _b (GDInstruction.jstatic_NO_CONTACT)))))
        (when (and (and (and (and (and (= (JR.send _a jm_Angle_0) 0) (= (JR.send _b jm_Angle_0) 0)) (> (JR.get-field f_width _a) 0)) (> (JR.get-field f_height _a) 0)) (> (JR.get-field f_width _b) 0)) (> (JR.get-field f_height _b) 0))
            (begin
            (when (and (> (JR.length (JR.send _a jm_collisionParts_0)) 0) (= (JR.length (JR.send _b jm_collisionParts_0)) 0))
                (begin
                (jreturn (JR.send _a jm_intersectsCenteredParts_1 _b))))
            (when (and (> (JR.length (JR.send _b jm_collisionParts_0)) 0) (= (JR.length (JR.send _a jm_collisionParts_0)) 0))
                (begin
                (jreturn (JR.send _b jm_intersectsCenteredParts_1 _a))))))
        (when (and (and (and (and (> (JR.get-field f_width _a) 0) (> (JR.get-field f_width _b) 0)) (> (JR.get-field f_height _a) 0)) (> (JR.get-field f_height _b) 0)) (or (or (or (< (GDInstructionOperands.jm_property_2 _a "BoundingBoxRight") (GDInstructionOperands.jm_property_2 _b "BoundingBoxLeft")) (< (GDInstructionOperands.jm_property_2 _b "BoundingBoxRight") (GDInstructionOperands.jm_property_2 _a "BoundingBoxLeft"))) (< (GDInstructionOperands.jm_property_2 _a "BoundingBoxBottom") (GDInstructionOperands.jm_property_2 _b "BoundingBoxTop"))) (< (GDInstructionOperands.jm_property_2 _b "BoundingBoxBottom") (GDInstructionOperands.jm_property_2 _a "BoundingBoxTop"))))
            (begin
            (jreturn #f)))
        (when (not (eq? (JR.get-field f_tileSurfaces _first) (GDGameLayer.jstatic_NO_TILE_SURFACES)))
            (begin
            (jreturn (GDInstruction.jm_intersectsTiles_2 _first _second))))
        (when (not (eq? (JR.get-field f_tileSurfaces _second) (GDGameLayer.jstatic_NO_TILE_SURFACES)))
            (begin
            (jreturn (GDInstruction.jm_intersectsTiles_2 _second _first))))
        (when (and (and (and (= (JR.get-field f_width _b) 0) (= (JR.get-field f_height _b) 0)) (> (JR.get-field f_width _a) 0)) (> (JR.get-field f_height _a) 0))
            (begin
            (jreturn (JR.send (JR.send _second jm_getCollidableInferface_0) jm_isCollision_2 _second _first))))
        (jreturn (JR.send (JR.send _first jm_getCollidableInferface_0) jm_isCollision_2 _first _second)))))

(define (GDInstruction.jm_restrictLinkSource_2 _layers _source)
  (JR.clinitChain GDInstructionOperands%)
    (let ()
      (let/ec jreturn
        (when (JR.send _layers jm_contains_1 _source)
            (begin
            (JR.send _layers jm_clear_0)
            (JR.send _layers jm_add_1 _source))))))

(define (GDInstruction.jm_unlinkAll_1 _owner)
  (JR.clinitChain GDInstructionOperands%)
    (let ([_links JR.null][_partner JR.null][_n JR.null])
      (let/ec jreturn
        (set! _links (JR.get-field f_linkedGDGameLayerList _owner))
        (begin
            (set! _n (JR.i32 (- (JR.send _links jm_size_0) 1)))
            (let/ec jbreak (let jloop () (when (>= _n 0)
                (let/ec jcontinue
            (set! _partner (JR.send _links jm_get_1 _n))
            (JR.send (JR.get-field f_linkedGDGameLayerList _partner) jm_remove_1 _owner))
                (set! _n (JR.i32 (- _n 1))) (jloop)))))
        (JR.send _links jm_clear_0))))

(define (GDInstruction.jm_link_2 _first _second)
  (JR.clinitChain GDInstructionOperands%)
    (let ()
      (let/ec jreturn
        (when (or (or (eq? _first _second) (JR.send _first jm_isDestroyed_0)) (JR.send _second jm_isDestroyed_0))
            (begin
            (jreturn (void))))
        (when (not (JR.send (JR.get-field f_linkedGDGameLayerList _first) jm_contains_1 _second))
            (begin
            (JR.send (JR.get-field f_linkedGDGameLayerList _first) jm_add_1 _second)))
        (when (not (JR.send (JR.get-field f_linkedGDGameLayerList _second) jm_contains_1 _first))
            (begin
            (JR.send (JR.get-field f_linkedGDGameLayerList _second) jm_add_1 _first))))))

(define (GDInstruction.jm_bombCoordinate_1 _position)
  (JR.clinitChain GDInstructionOperands%)
    (let ()
      (let/ec jreturn
        (jreturn (JR.i32 (* (JR.castIntegral 'INT (JR.round JR.d2l (JR.fdiv (JR.toDouble _position) (JR.toDouble (GDInstruction.jstatic_BOMB_CELL))))) (GDInstruction.jstatic_BOMB_CELL)))))))

(define (GDInstruction.jm_around_3 _angle _target _tolerance)
  (JR.clinitChain GDInstructionOperands%)
    (let ()
      (let/ec jreturn
        (jreturn (<= (abs (IEEEremainder (- _angle _target) 360)) _tolerance)))))

(define (GDInstruction.jm_moveStackRange_5 _destination _height _source _lower _upper)
  (JR.clinitChain GDInstructionOperands%)
    (let ([_first JR.null][_last JR.null][_position JR.null][_moved JR.null])
      (let/ec jreturn
        (set! _first (max 0 _lower))
        (set! _last (min _upper (JR.i32 (- (JR.send _source jm_size_0) 1))))
        (when (> _first _last)
            (begin
            (jreturn (void))))
        (set! _position (if (< _height 0) (max 0 (JR.i32 (+ (JR.send _destination jm_size_0) _height))) (min _height (JR.send _destination jm_size_0))))
        (set! _moved (ArrayList.jnew_1 (JR.send _source jm_subList_2 _first (JR.i32 (+ _last 1)))))
        (JR.send (JR.send _source jm_subList_2 _first (JR.i32 (+ _last 1))) jm_clear_0)
        (JR.send _destination jm_addAll_2 (min _position (JR.send _destination jm_size_0)) _moved))))

(define (GDInstruction.jm_tintColor_1 _color)
  (JR.clinitChain GDInstructionOperands%)
    (let ([_first JR.null][_last JR.null])
      (let/ec jreturn
        (when (and (= (string-length _color) 7) (JR.startsWith _color "#"))
            (begin
            (jreturn (bitwise-ior (JR.i32 #xff000000) (Integer.jm_parseInt_2 (JR.substring _color 1) 16)))))
        (set! _first (JR.indexOf _color (char->integer #\;)))
        (set! _last (JR.lastIndexOf _color (char->integer #\;)))
        (when (or (< _first 1) (<= _last _first))
            (begin
            (raise (JR.newException "NumberFormatException" _color))))
        (jreturn (JR.send (BasicColorUtil.jm_getInstance_0) jm_getARGB_4 255 (Integer.jm_parseInt_1 (JR.trim (JR.substring _color 0 _first))) (Integer.jm_parseInt_1 (JR.trim (JR.substring _color (JR.i32 (+ _first 1)) _last))) (Integer.jm_parseInt_1 (JR.trim (JR.substring _color (JR.i32 (+ _last 1))))))))))

(define (GDInstruction.jm_clamp_4 _offset _min _max _size)
  (JR.clinitChain GDInstructionOperands%)
    (let ()
      (let/ec jreturn
        (when (< (JR.i32 (- _max _min)) _size)
            (begin
            (jreturn (JR.i32 (+ _min (JR.idiv (JR.i32 (- (JR.i32 (- _max _min)) _size)) 2))))))
        (jreturn (max _min (min _offset (JR.i32 (- _max _size))))))))

(define (GDInstruction.jm_hit_9 _x _y _dx _dy _left _top _right _bottom _far)
  (JR.clinitChain GDInstructionOperands%)
    (let ([_enter JR.null][_exit JR.null])
      (let/ec jreturn
        (set! _enter 0.0)
        (set! _exit 1.0)
        (if (= _dx 0.0)
            (begin
            (when (or (< _x _left) (> _x _right))
                (begin
                (jreturn (Double.jstatic_NaN)))))
            (begin
            (set! _enter (max _enter (JR.fdiv (- (if (> _dx 0.0) _left _right) _x) _dx)))
            (set! _exit (min _exit (JR.fdiv (- (if (> _dx 0.0) _right _left) _x) _dx)))))
        (if (= _dy 0.0)
            (begin
            (when (or (< _y _top) (> _y _bottom))
                (begin
                (jreturn (Double.jstatic_NaN)))))
            (begin
            (set! _enter (max _enter (JR.fdiv (- (if (> _dy 0.0) _top _bottom) _y) _dy)))
            (set! _exit (min _exit (JR.fdiv (- (if (> _dy 0.0) _bottom _top) _y) _dy)))))
        (jreturn (if (> _enter _exit) (Double.jstatic_NaN) (if _far _exit _enter))))))

(define (GDInstruction.jm_boxHit_8 _state _distance _left _top _right _bottom _z _depth)
  (JR.clinitChain GDInstructionOperands%)
    (let ([_dx JR.null][_dy JR.null][_entry JR.null][_exit JR.null][_dz JR.null])
      (let/ec jreturn
        (set! _dx (* (JR.get-field f_rayDX _state) _distance))
        (set! _dy (* (JR.get-field f_rayDY _state) _distance))
        (set! _entry (GDInstruction.jm_hit_9 (JR.get-field f_rayX _state) (JR.get-field f_rayY _state) _dx _dy _left _top _right _bottom #f))
        (set! _exit (GDInstruction.jm_hit_9 (JR.get-field f_rayX _state) (JR.get-field f_rayY _state) _dx _dy _left _top _right _bottom #t))
        (set! _dz (* (JR.get-field f_rayDZ _state) _distance))
        (if (= _dz 0.0)
            (begin
            (when (or (< (JR.get-field f_rayZ _state) _z) (> (JR.get-field f_rayZ _state) (+ _z _depth)))
                (begin
                (jreturn (Double.jstatic_NaN)))))
            (begin
            (set! _entry (max _entry (JR.fdiv (- (if (> _dz 0.0) _z (+ _z _depth)) (JR.get-field f_rayZ _state)) _dz)))
            (set! _exit (min _exit (JR.fdiv (- (if (> _dz 0.0) (+ _z _depth) _z) (JR.get-field f_rayZ _state)) _dz)))))
        (jreturn (if (<= _entry _exit) (* _entry _distance) (Double.jstatic_NaN))))))

(define (GDInstruction.jm_hitPolygon_6 _points _x _y _dx _dy _far)
  (JR.clinitChain GDInstructionOperands%)
    (let ([_best JR.null][_next JR.null][_edgeX JR.null][_edgeY JR.null][_cross JR.null][_px JR.null][_py JR.null][_t JR.null][_u JR.null][_i JR.null])
      (let/ec jreturn
        (set! _best (Double.jstatic_NaN))
        (begin
            (set! _i 0)
            (let/ec jbreak (let jloop () (when (< _i (JR.length _points))
                (let/ec jcontinue
            (set! _next (JR.irem (JR.i32 (+ _i 2)) (JR.length _points)))
            (set! _edgeX (- (vector-ref _points _next) (vector-ref _points _i)))
            (set! _edgeY (- (vector-ref _points (JR.i32 (+ _next 1))) (vector-ref _points (JR.i32 (+ _i 1)))))
            (set! _cross (- (* _dx _edgeY) (* _dy _edgeX)))
            (when (< (abs _cross) 1e-10)
                (begin
                (jcontinue (void))))
            (set! _px (- (vector-ref _points _i) _x))
            (set! _py (- (vector-ref _points (JR.i32 (+ _i 1))) _y))
            (set! _t (JR.fdiv (- (* _px _edgeY) (* _py _edgeX)) _cross))
            (set! _u (JR.fdiv (- (* _px _dy) (* _py _dx)) _cross))
            (when (or (or (or (< _u 0.0) (> _u 1.0)) (< _t 0.0)) (> _t 1.0))
                (begin
                (jcontinue (void))))
            (when (or (Double.jm_isNaN_1 _best) (if _far (> _t _best) (< _t _best)))
                (begin
                (set! _best _t))))
                (set! _i (JR.i32 (+ _i 2))) (jloop)))))
        (jreturn _best))))

(define GDInstruction_RayMask%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.canvas.GDInstruction_RayMask")
    (field [f_name JR.null])
    (field [f_animation 0])
    (field [f_polygons JR.null])))
(define (GDInstruction_RayMask.jclassValue) GDInstruction_RayMask%)
(JR.registerType "GDInstruction_RayMask" GDInstruction_RayMask%)

(define (GDInstruction_RayMask.jinit_3 this _name _animation _polygons)
        
        
        
    (let ()
      (let/ec jreturn
            (JR.set-field! f_name this _name)
            (JR.set-field! f_animation this _animation)
            (JR.set-field! f_polygons this _polygons))))
(define (GDInstruction_RayMask.jnew_3 _name _animation _polygons)
  (define this (new GDInstruction_RayMask% [jclass "GDInstruction_RayMask"]))
  (GDInstruction_RayMask.jinit_3 this _name _animation _polygons)
  this)




