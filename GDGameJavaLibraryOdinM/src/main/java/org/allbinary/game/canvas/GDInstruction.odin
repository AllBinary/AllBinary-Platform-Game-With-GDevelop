// Generated Code Do Not Modify
package allbinary
// jpackage org.allbinary.game.canvas
// jimport java.lang.reflect.Array
// jimport java.lang.reflect.Field
// jimport java.lang.reflect.Modifier
// jimport org.allbinary.game.configuration.persistance.GDStructure
// jimport java.util.HashMap
// jimport java.util.IdentityHashMap
// jimport java.util.Map
// jimport java.util.ArrayList
// jimport org.allbinary.game.layer.AllBinaryGameLayerManager
// jimport org.allbinary.game.layer.GDGameLayer
// jimport org.allbinary.game.layer.GDMarchingField
// jimport org.allbinary.game.layer.GDRectanglePath
// jimport org.allbinary.game.layer.GDStrokeSurface
// jimport org.allbinary.game.layer.GDWorldImage
// jimport javax.microedition.lcdui.Image
// jimport org.allbinary.game.layer.GDRenderView
// jimport org.allbinary.game.layer.GDChatBubble
// jimport org.allbinary.game.layer.GDRichText
// jimport org.allbinary.game.layer.GDPrimitiveDrawing
// jimport org.allbinary.game.layer.SoftJoystickInterface
// jimport org.allbinary.game.layout.GDNode
// jimport org.allbinary.game.layout.GDScreenshot
// jimport org.allbinary.game.layout.GDPointer
// jimport org.allbinary.game.layout.GDConfig
// jimport org.allbinary.game.layout.GDObject
// jimport org.allbinary.input.motion.button.TouchScreenFactory
// jimport org.allbinary.input.motion.button.TouchScreenTypesFactory
// jimport org.allbinary.graphics.color.BasicColorUtil
// jimport org.allbinary.graphics.color.SmallBasicColorCacheFactory
// jimport org.allbinary.logic.system.security.licensing.AbeClientInformationInterface
// jimport org.allbinary.util.BasicArrayList
// jimport org.json.me.JSONArray
// jimport org.json.me.JSONObject

// jclass GDInstruction extends GDInstructionOperands
// jfield GDInstruction type parameters inverted channels seenSubmissions creationBindings orbitDefaults namedObjects dungeonImages sliceImages recolorImages recolorNames targetCollision maskAnchorX maskAnchorY collisionContext createSource collisionActionOffset choiceBounds choiceName selectionBoxes boxColor drawingStyle roomView initialMotionSetting floodTiles bubble bubbleText bubbleInitial resultNode saveBindings sceneConditionArguments noticeDistance noticeSeconds directoryResult testerControls testerWidth testerHeight testerSceneWidth testerSceneHeight absorptionSource absorptionTarget numberFilters stringFilters captionFilters behaviorExpressions behaviorAction behaviorDefaults accumulatedForce healthDefaults swipeSeconds swipeDistance pointerFilter buttonFilter buttonInverted originX originY objectSlot createdOrbitTarget fieldCellWidth fieldCellHeight newestStackMember platformCollisionSelection collisionSlot iteratedCollisionTarget pairSelection movingPair pairFrame previousPairX previousPairY unlinkOnDelete cameraPointer previousPointerX previousPointerY distanceTargets spawnTarget rayMasks
// jref GDInstruction type parameters channels creationBindings orbitDefaults namedObjects dungeonImages sliceImages recolorImages recolorNames collisionContext createSource choiceBounds choiceName selectionBoxes floodTiles bubble bubbleText bubbleInitial saveBindings directoryResult testerControls numberFilters stringFilters captionFilters behaviorExpressions behaviorDefaults healthDefaults buttonFilter spawnTarget rayMasks
// jprivate GDInstruction isSubmitted_1
// jprivate GDInstruction recolor_1
// jprivate GDInstruction sliceObjects_1
// jprivate GDInstruction gridCell_0
// jprivate GDInstruction bubbleString_1
// jprivate GDInstruction orbit_1
// jprivate GDInstruction s_1
// jprivate GDInstruction storageJson_1
// jprivate GDInstruction copyToArgument_2
// jprivate GDInstruction adjusted_1
// jprivate GDInstruction adjusted_2
// jprivate GDInstruction adjustAudioChannel_0
// jprivate GDInstruction flag_1
// jprivate GDInstruction toggle_2
// jprivate GDInstruction matches_2
// jprivate GDInstruction readStructure_2
// jprivate GDInstruction jsonValue_1
// jprivate GDInstruction followGroup_0
// jprivate GDInstruction copyView_0
// jprivate GDInstruction copySetting_1
// jprivate GDInstruction travel_2
// jprivate GDInstruction sourceLayerForTravel_1
// jprivate GDInstruction evaluateSceneCondition_2
// jprivate GDInstruction transition_1
// jprivate GDInstruction dialogueBox_0
// jprivate GDInstruction weaponHud_0
// jprivate GDInstruction upgradePicker_0
// jprivate GDInstruction inventory_0
// jprivate GDInstruction dialog_0
// jprivate GDInstruction execute_2
// jprivate GDInstruction matchesNumbers_1
// jprivate GDInstruction matchesCaptions_1
// jprivate GDInstruction matchesStrings_1
// jprivate GDInstruction buttonMatches_2
// jprivate GDInstruction followRectangleBorder_1
// jprivate GDInstruction canPutBomb_1
// jprivate GDInstruction putBomb_1
// jprivate GDInstruction bombContact_2
// jprivate GDInstruction calculateGridNeighbors_0
// jprivate GDInstruction linkHexagonalNeighbors_1
// jprivate GDInstruction linkPoint_3
// jprivate GDInstruction canReach_1
// jprivate GDInstruction selectPhysicsPairs_0
// jprivate GDInstruction selectPair_0
// jprivate GDInstruction saveActionPair_2
// jprivate GDInstruction filteredContact_2
// jprivate GDInstruction collisionSelection_1
// jprivate GDInstruction colliding_1
// jprivate GDInstruction dragCamera_0
// jprivate GDInstruction selectDistanceTargets_0
// jprivate GDInstruction pick_2
// jprivate GDInstruction objects_3
// jprivate GDInstruction test_1
// jprivate GDInstruction centerPosition_3
// jprivate GDInstruction bounce_1
// jprivate GDInstruction change_1
// jprivate GDInstruction applyEffectColor_3
// jprivate GDInstruction pickedViewLayer_0
// jprivate GDInstruction clampCamera_0
// jprivate GDInstruction setCameraOrigin_3
// jprivate GDInstruction castViewRay_1
// jprivate GDInstruction spriteHit_6
// jprivate GDInstruction raycast_1
GDInstruction__sinit: i64 = 0;
GDInstruction__sv_NO_PICK: i64 = 0;
GDInstruction__sget_NO_PICK :: proc() -> i64 { if GDInstruction__sinit != 1 { GDInstruction__clinit(); if jexc != 0 { return 0; } } return jr_hold(GDInstruction__sv_NO_PICK); }
GDInstruction__sset_NO_PICK :: proc(v: i64) -> i64 { if GDInstruction__sinit != 1 { GDInstruction__clinit(); if jexc != 0 { return 0; } } jr_sset(&GDInstruction__sv_NO_PICK, v); return v; }
GDInstruction__sv_NO_ORBIT: i64 = 0;
GDInstruction__sget_NO_ORBIT :: proc() -> i64 { if GDInstruction__sinit != 1 { GDInstruction__clinit(); if jexc != 0 { return 0; } } return jr_hold(GDInstruction__sv_NO_ORBIT); }
GDInstruction__sset_NO_ORBIT :: proc(v: i64) -> i64 { if GDInstruction__sinit != 1 { GDInstruction__clinit(); if jexc != 0 { return 0; } } jr_sset(&GDInstruction__sv_NO_ORBIT, v); return v; }
GDInstruction__sv_NO_RECOLOR_IMAGES: i64 = 0;
GDInstruction__sget_NO_RECOLOR_IMAGES :: proc() -> i64 { if GDInstruction__sinit != 1 { GDInstruction__clinit(); if jexc != 0 { return 0; } } return jr_hold(GDInstruction__sv_NO_RECOLOR_IMAGES); }
GDInstruction__sset_NO_RECOLOR_IMAGES :: proc(v: i64) -> i64 { if GDInstruction__sinit != 1 { GDInstruction__clinit(); if jexc != 0 { return 0; } } jr_sset(&GDInstruction__sv_NO_RECOLOR_IMAGES, v); return v; }
GDInstruction__sv_NO_RECOLOR_NAMES: i64 = 0;
GDInstruction__sget_NO_RECOLOR_NAMES :: proc() -> i64 { if GDInstruction__sinit != 1 { GDInstruction__clinit(); if jexc != 0 { return 0; } } return jr_hold(GDInstruction__sv_NO_RECOLOR_NAMES); }
GDInstruction__sset_NO_RECOLOR_NAMES :: proc(v: i64) -> i64 { if GDInstruction__sinit != 1 { GDInstruction__clinit(); if jexc != 0 { return 0; } } jr_sset(&GDInstruction__sv_NO_RECOLOR_NAMES, v); return v; }
GDInstruction__sv_NO_SAVE_BINDINGS: i64 = 0;
GDInstruction__sget_NO_SAVE_BINDINGS :: proc() -> i64 { if GDInstruction__sinit != 1 { GDInstruction__clinit(); if jexc != 0 { return 0; } } return jr_hold(GDInstruction__sv_NO_SAVE_BINDINGS); }
GDInstruction__sset_NO_SAVE_BINDINGS :: proc(v: i64) -> i64 { if GDInstruction__sinit != 1 { GDInstruction__clinit(); if jexc != 0 { return 0; } } jr_sset(&GDInstruction__sv_NO_SAVE_BINDINGS, v); return v; }
GDInstruction__sv_NO_TESTER_CONTROLS: i64 = 0;
GDInstruction__sget_NO_TESTER_CONTROLS :: proc() -> i64 { if GDInstruction__sinit != 1 { GDInstruction__clinit(); if jexc != 0 { return 0; } } return jr_hold(GDInstruction__sv_NO_TESTER_CONTROLS); }
GDInstruction__sset_NO_TESTER_CONTROLS :: proc(v: i64) -> i64 { if GDInstruction__sinit != 1 { GDInstruction__clinit(); if jexc != 0 { return 0; } } jr_sset(&GDInstruction__sv_NO_TESTER_CONTROLS, v); return v; }
GDInstruction__sv_NO_DEFAULTS: i64 = 0;
GDInstruction__sget_NO_DEFAULTS :: proc() -> i64 { if GDInstruction__sinit != 1 { GDInstruction__clinit(); if jexc != 0 { return 0; } } return jr_hold(GDInstruction__sv_NO_DEFAULTS); }
GDInstruction__sset_NO_DEFAULTS :: proc(v: i64) -> i64 { if GDInstruction__sinit != 1 { GDInstruction__clinit(); if jexc != 0 { return 0; } } jr_sset(&GDInstruction__sv_NO_DEFAULTS, v); return v; }
GDInstruction__sv_NO_HEALTH_DEFAULTS: i64 = 0;
GDInstruction__sget_NO_HEALTH_DEFAULTS :: proc() -> i64 { if GDInstruction__sinit != 1 { GDInstruction__clinit(); if jexc != 0 { return 0; } } return jr_hold(GDInstruction__sv_NO_HEALTH_DEFAULTS); }
GDInstruction__sset_NO_HEALTH_DEFAULTS :: proc(v: i64) -> i64 { if GDInstruction__sinit != 1 { GDInstruction__clinit(); if jexc != 0 { return 0; } } jr_sset(&GDInstruction__sv_NO_HEALTH_DEFAULTS, v); return v; }
GDInstruction__sv_NO_CONTACT: i64 = 0;
GDInstruction__sget_NO_CONTACT :: proc() -> i64 { if GDInstruction__sinit != 1 { GDInstruction__clinit(); if jexc != 0 { return 0; } } return jr_hold(GDInstruction__sv_NO_CONTACT); }
GDInstruction__sset_NO_CONTACT :: proc(v: i64) -> i64 { if GDInstruction__sinit != 1 { GDInstruction__clinit(); if jexc != 0 { return 0; } } jr_sset(&GDInstruction__sv_NO_CONTACT, v); return v; }
GDInstruction__sv_BOMB_CELL: i64 = 0;
GDInstruction__sget_BOMB_CELL :: proc() -> i64 { return 48; }
GDInstruction__sset_BOMB_CELL :: proc(v: i64) -> i64 { if GDInstruction__sinit != 1 { GDInstruction__clinit(); if jexc != 0 { return 0; } } GDInstruction__sv_BOMB_CELL = v; return v; }
GDInstruction__sv_BOMB_CLEARANCE: i64 = 0;
GDInstruction__sget_BOMB_CLEARANCE :: proc() -> i64 { return 59; }
GDInstruction__sset_BOMB_CLEARANCE :: proc(v: i64) -> i64 { if GDInstruction__sinit != 1 { GDInstruction__clinit(); if jexc != 0 { return 0; } } GDInstruction__sv_BOMB_CLEARANCE = v; return v; }
GDInstruction__sv_BOMB_DEPTH: i64 = 0;
GDInstruction__sget_BOMB_DEPTH :: proc() -> i64 { return 10; }
GDInstruction__sset_BOMB_DEPTH :: proc(v: i64) -> i64 { if GDInstruction__sinit != 1 { GDInstruction__clinit(); if jexc != 0 { return 0; } } GDInstruction__sv_BOMB_DEPTH = v; return v; }
GDInstruction__sv_NO_MASKS: i64 = 0;
GDInstruction__sget_NO_MASKS :: proc() -> i64 { if GDInstruction__sinit != 1 { GDInstruction__clinit(); if jexc != 0 { return 0; } } return jr_hold(GDInstruction__sv_NO_MASKS); }
GDInstruction__sset_NO_MASKS :: proc(v: i64) -> i64 { if GDInstruction__sinit != 1 { GDInstruction__clinit(); if jexc != 0 { return 0; } } jr_sset(&GDInstruction__sv_NO_MASKS, v); return v; }
GDInstruction__sbody :: proc() -> i64 {
    jfm := jr_enter();
    jr_sset(&GDInstruction__sv_NO_PICK, jr_newArrayR(0));
    jr_tpop(jfm);
    jr_sset(&GDInstruction__sv_NO_ORBIT, Orbit__new_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    jr_sset(&GDInstruction__sv_NO_RECOLOR_IMAGES, jr_newArray2(0, 0, true));
    jr_tpop(jfm);
    jr_sset(&GDInstruction__sv_NO_RECOLOR_NAMES, jr_newArray2(0, 0, true));
    jr_tpop(jfm);
    jr_sset(&GDInstruction__sv_NO_SAVE_BINDINGS, Definition__new_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    jr_sset(&GDInstruction__sv_NO_TESTER_CONTROLS, jr_newArray2(0, 0, true));
    jr_tpop(jfm);
    jr_sset(&GDInstruction__sv_NO_DEFAULTS, jr_newArrayR(0));
    jr_tpop(jfm);
    jr_sset(&GDInstruction__sv_NO_HEALTH_DEFAULTS, jr_newArray2(0, 0, true));
    jr_tpop(jfm);
    jr_sset(&GDInstruction__sv_NO_CONTACT, jr_newArray(0));
    jr_tpop(jfm);
    GDInstruction__sv_BOMB_CELL = 48;
    jr_tpop(jfm);
    GDInstruction__sv_BOMB_CLEARANCE = 59;
    jr_tpop(jfm);
    GDInstruction__sv_BOMB_DEPTH = 10;
    jr_tpop(jfm);
    jr_sset(&GDInstruction__sv_NO_MASKS, jr_newArrayR(0));
    jr_tpop(jfm);
    return 0;
}
GDInstruction__clinit :: proc() -> i64 {
    if GDInstruction__sinit != 0 { return jr_classInitAgain(GDInstruction__sinit, "org.allbinary.game.canvas.GDInstruction"); }
    GDInstruction__sinit = 1;
    GDInstructionOperands__clinit();
    if jexc != 0 { GDInstruction__sinit = 2; return 0; }
    GDInstruction__sbody();
    if jexc != 0 { GDInstruction__sinit = 2; jr_classInitFailed(); }
    return 0;
}
GDInstruction__initFields :: proc(this: i64) -> i64 {
    jfm := jr_enter();
    GDInstruction__uset_creationBindings(this, ArrayList__new_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    GDInstruction__uset_orbitDefaults(this, GDInstruction__sget_NO_ORBIT());
    jr_tpop(jfm);
    GDInstruction__uset_namedObjects(this, HashMap__new_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    GDInstruction__uset_dungeonImages(this, HashMap__new_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    GDInstruction__uset_sliceImages(this, HashMap__new_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    GDInstruction__uset_recolorImages(this, GDInstruction__sget_NO_RECOLOR_IMAGES());
    jr_tpop(jfm);
    GDInstruction__uset_recolorNames(this, GDInstruction__sget_NO_RECOLOR_NAMES());
    jr_tpop(jfm);
    GDInstruction__uset_targetCollision(this, (-1));
    jr_tpop(jfm);
    GDInstruction__uset_collisionContext(this, GDInstruction__sget_NO_PICK());
    jr_tpop(jfm);
    GDInstruction__uset_createSource(this, GDInstruction__sget_NO_PICK());
    jr_tpop(jfm);
    GDInstruction__uset_collisionActionOffset(this, (-1));
    jr_tpop(jfm);
    GDInstruction__uset_choiceBounds(this, jr_newArray(0));
    jr_tpop(jfm);
    GDInstruction__uset_choiceName(this, jr_str(""));
    jr_tpop(jfm);
    GDInstruction__uset_selectionBoxes(this, jr_newArrayR(0));
    jr_tpop(jfm);
    GDInstruction__uset_floodTiles(this, jr_newArrayR(0));
    jr_tpop(jfm);
    GDInstruction__uset_bubble(this, GDChatBubble__sget_NONE());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    GDInstruction__uset_bubbleText(this, jr_newArrayR(0));
    jr_tpop(jfm);
    GDInstruction__uset_bubbleInitial(this, jr_newArrayR(0));
    jr_tpop(jfm);
    GDInstruction__uset_resultNode(this, (-1));
    jr_tpop(jfm);
    GDInstruction__uset_saveBindings(this, GDInstruction__sget_NO_SAVE_BINDINGS());
    jr_tpop(jfm);
    GDInstruction__uset_sceneConditionArguments(this, (-1));
    jr_tpop(jfm);
    GDInstruction__uset_directoryResult(this, jr_str(""));
    jr_tpop(jfm);
    GDInstruction__uset_testerControls(this, GDInstruction__sget_NO_TESTER_CONTROLS());
    jr_tpop(jfm);
    GDInstruction__uset_absorptionSource(this, (-1));
    jr_tpop(jfm);
    GDInstruction__uset_absorptionTarget(this, (-1));
    jr_tpop(jfm);
    GDInstruction__uset_numberFilters(this, ArrayList__new_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    GDInstruction__uset_stringFilters(this, ArrayList__new_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    GDInstruction__uset_captionFilters(this, ArrayList__new_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    GDInstruction__uset_behaviorExpressions(this, HashMap__new_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    GDInstruction__uset_behaviorDefaults(this, GDInstruction__sget_NO_DEFAULTS());
    jr_tpop(jfm);
    GDInstruction__uset_healthDefaults(this, GDInstruction__sget_NO_HEALTH_DEFAULTS());
    jr_tpop(jfm);
    GDInstruction__uset_buttonFilter(this, jr_str(""));
    jr_tpop(jfm);
    GDInstruction__uset_objectSlot(this, (-1));
    jr_tpop(jfm);
    GDInstruction__uset_collisionSlot(this, (-1));
    jr_tpop(jfm);
    GDInstruction__uset_pairFrame(this, (-1));
    jr_tpop(jfm);
    GDInstruction__uset_cameraPointer(this, (-1));
    jr_tpop(jfm);
    GDInstruction__uset_spawnTarget(this, jr_newArrayR(1));
    jr_tpop(jfm);
    GDInstruction__uset_rayMasks(this, GDInstruction__sget_NO_MASKS());
    jr_tpop(jfm);
    return 0;
}
GDInstruction__init_6 :: proc(this: i64, p_scene: i64, p_game: i64, p_channels: i64, p_type: i64, p_inverted: i64, p_parameters: i64) -> i64 {
    l_scene: i64 = p_scene;
    l_game: i64 = p_game;
    l_channels: i64 = p_channels;
    l_type: i64 = p_type;
    l_inverted: i64 = p_inverted;
    l_parameters: i64 = p_parameters;
    jfm := jr_enter();
    jbody: {
        GDInstructionOperands__init_2(this, l_scene, l_game);
        if jexc != 0 { return 0; }
        GDInstruction__initFields(this);
        if jexc != 0 { return 0; }
        jr_tpop(jfm);
        GDInstruction__uset_type(this, l_type);
        jr_tpop(jfm);
        if jr_tv(jt(jb(jt(jb(jt(jb(jt(jb(jt(jb(jt((jx(jm_equals_1(jr_str("DialogueTree::KeyPressed"), l_type)) or_break jbody)) || jt((jx(jm_equals_1(jr_str("DialogueTree::KeyReleased"), l_type)) or_break jbody)))) || jt((jx(jm_equals_1(jr_str("KeyFromTextPressed"), l_type)) or_break jbody)))) || jt((jx(jm_equals_1(jr_str("KeyFromTextReleased"), l_type)) or_break jbody)))) || jt((jx(jm_equals_1(jr_str("AnyKeyPressed"), l_type)) or_break jbody)))) || jt((jx(jm_equals_1(jr_str("AnyKeyReleased"), l_type)) or_break jbody)))), jfm) {
            GDGameInputProcessor__s_registerLetterInput_1(l_scene);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
        GDInstruction__uset_inverted(this, l_inverted);
        jr_tpop(jfm);
        GDInstruction__uset_channels(this, l_channels);
        jr_tpop(jfm);
        GDInstruction__uset_parameters(this, l_parameters);
        jr_tpop(jfm);
    }
    return 0;
}
GDInstruction__new_6 :: proc(p_scene: i64, p_game: i64, p_channels: i64, p_type: i64, p_inverted: i64, p_parameters: i64) -> i64 {
    if GDInstruction__sinit != 1 { GDInstruction__clinit(); if jexc != 0 { return 0; } }
    this := jnew(jcid_GDInstruction, jsize_GDInstruction);
    GDInstruction__init_6(this, p_scene, p_game, p_channels, p_type, p_inverted, p_parameters);
    if jexc != 0 { return 0; }
    return this;
}
GDInstruction__m_isSubmitted_1 :: proc(this: i64, p_layer: i64) -> i64 {
    l_layer: i64 = p_layer;
    jfm := jr_enter();
    jbody: {
        l_submissions: i64 = jm_submissions_1((jx(GDTextInputFocus__s_getInstance_0()) or_break jbody), l_layer);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_submitted: i64 = jb(l_submissions > GDInstruction__uget_seenSubmissions(this));
        jr_tpop(jfm);
        GDInstruction__uset_seenSubmissions(this, l_submissions);
        jr_tpop(jfm);
        { return jr_tv(l_submitted, jfm); }
    }
    return 0;
}
GDInstruction__m_withDungeonObject_3 :: proc(this: i64, p_name: i64, p_image: i64, p_binding: i64) -> i64 {
    l_name: i64 = p_name;
    l_image: i64 = p_image;
    l_binding: i64 = p_binding;
    jfm := jr_enter();
        jm_put_2(GDInstruction__uget_dungeonImages(this), l_name, l_image);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        { return jr_ret(jm_withNamedObject_2(this, l_name, l_binding), jfm); }
    return 0;
}
GDInstruction__m_withRecolorFrames_1 :: proc(this: i64, p_names: i64) -> i64 {
    l_names: i64 = p_names;
    jfm := jr_enter();
        GDInstruction__uset_recolorNames(this, l_names);
        jr_tpop(jfm);
        { return jr_ret(this, jfm); }
    return 0;
}
GDInstruction__m_recolor_1 :: proc(this: i64, p_layer: i64) -> i64 {
    l_layer: i64 = jr_own(p_layer); defer jr_ldrop(&l_layer);
    jfm := jr_enter();
    jbody: {
        if jr_tv(jt(jb((jx(jr_alen(GDInstruction__uget_recolorImages(this))) or_break jbody) == 0)), jfm) {
            if jr_tv(jt(jb((jx(jr_alen(GDInstruction__uget_recolorNames(this))) or_break jbody) == 0)), jfm) {
                jthrow(IllegalStateException__new_1(jr_concat(jr_str("Missing Recolorizer frames "), (jx(jgetf_name(jgetf_gdObject(l_layer))) or_break jbody))));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
            }
            l_images: i64 = jr_own(jr_newArrayR(jr_alen(GDInstruction__uget_recolorNames(this)))); defer jr_ldrop(&l_images);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            if true {
                l_i: i64 = 0; jr_tpop(jfm);
                jfirst_1 := true;
                for {
                    if !jfirst_1 {
                        l_i = ji(l_i + 1); jr_tpop(jfm);
                    }
                    jfirst_1 = false;
                    if !jr_tv(jt(jb(l_i < (jx(jr_alen(GDInstruction__uget_recolorNames(this))) or_break jbody))), jfm) { break; }
                l_names: i64 = jr_own(jr_aget(GDInstruction__uget_recolorNames(this), l_i)); defer jr_ldrop(&l_names);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                if jr_tv(jt(jb((jx(jr_alen(l_names)) or_break jbody) == 0)), jfm) {
                    jthrow(IllegalStateException__new_1(jr_concat(jr_str("Empty Recolorizer animation "), jr_strOfLong(l_i))));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                }
                jr_aset(l_images, l_i, (jx(jr_newArrayR(jr_alen(l_names))) or_break jbody));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                if true {
                    l_j: i64 = 0; jr_tpop(jfm);
                    jfirst_2 := true;
                    for {
                        if !jfirst_2 {
                            l_j = ji(l_j + 1); jr_tpop(jfm);
                        }
                        jfirst_2 = false;
                        if !jr_tv(jt(jb(l_j < (jx(jr_alen(l_names)) or_break jbody))), jfm) { break; }
                    jr_aset(jr_aget(l_images, l_i), l_j, (jx(jr_aget(jm_worldImage_1(GDInstruction__uget_state(this), (jx(jr_aget(l_names, l_j)) or_break jbody)), 0)) or_break jbody));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    }
                }
                }
            }
            GDInstruction__uset_recolorImages(this, l_images);
            jr_tpop(jfm);
        }
        l_from: i64 = GDInstruction__s_tintColor_1((jx(jm_s_1(this, 2)) or_break jbody));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_to: i64 = (jm_Random_1(GDInstruction__uget_util(this), 0xffffff) if jt((jx(jm_contains_1((jx(jm_p_1(this, 3)) or_break jbody), jr_str("RandomColor::"))) or_break jbody)) else GDInstruction__s_tintColor_1((jx(jm_s_1(this, 3)) or_break jbody)));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jsetf_recolorizer(l_layer, (jx(GDRecolorizer__new_3((jx(jgetf_recolorizer(l_layer)) or_break jbody), GDInstruction__uget_recolorImages(this), (jx(Rule__new_5(l_from, l_to, (jx(jm_n_1(this, 4)) or_break jbody), (jx(jm_n_1(this, 5)) or_break jbody), (jx(jm_n_1(this, 6)) or_break jbody))) or_break jbody))) or_break jbody));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
    }
    return 0;
}
GDInstruction__m_withSliceSource_2 :: proc(this: i64, p_name: i64, p_resource: i64) -> i64 {
    l_name: i64 = p_name;
    l_resource: i64 = p_resource;
    jfm := jr_enter();
        jm_put_2(GDInstruction__uget_sliceImages(this), l_name, l_resource);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        { return jr_ret(this, jfm); }
    return 0;
}
GDInstruction__m_sliceObjects_1 :: proc(this: i64, p_picked: i64) -> i64 {
    l_picked: i64 = p_picked;
    jfm := jr_enter();
    jbody: {
        l_factory: i64 = jr_own(jm_get_1(GDInstruction__uget_namedObjects(this), (jx(jm_p_1(this, 2)) or_break jbody))); defer jr_ldrop(&l_factory);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if jr_tv(jt(jb(l_factory == 0)), jfm) {
            { return 0; }
        }
        jm_collect_2(this, (jx(jm_p_1(this, 1)) or_break jbody), GDInstruction__uget_selection(this));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if jr_tv(jt((jx(jm_isEmpty_0(GDInstruction__uget_selection(this))) or_break jbody)), jfm) {
            { return 0; }
        }
        l_source: i64 = jr_own(jm_sourceLayer_1(this, GDInstruction__uget_selection(this))); defer jr_ldrop(&l_source);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if jr_tv(jt(jb(jt(jb(l_source == 0)) || jt(jnot((jx(jm_isVisible_0(l_source)) or_break jbody))))), jfm) {
            { return 0; }
        }
        l_path: i64 = jr_own(jm_get_1(GDInstruction__uget_sliceImages(this), (jx(jgetf_name(jgetf_gdObject(l_source))) or_break jbody))); defer jr_ldrop(&l_path);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if jr_tv(jt(jb(jt(jb(l_path == 0)) || jt((jx(jm_isEmpty_0(l_path)) or_break jbody)))), jfm) {
            { return 0; }
        }
        l_image: i64 = jr_own(GDWorldImage__s_load_1(l_path)); defer jr_ldrop(&l_image);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_width: i64 = jgetf_width(jgetf_gdObject(l_source));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_height: i64 = jgetf_height(jgetf_gdObject(l_source));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_columns: i64 = jr_lmax(1, jr_d2i(jm_n_1(this, 3)));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_rows: i64 = jr_lmax(1, jr_d2i(jm_n_1(this, (4 if jt((jx(jm_isEmpty_0((jx(jm_p_1(this, 6)) or_break jbody))) or_break jbody)) else 6))));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_dx: i64 = jr_lmax(1, Math__s_roundFloat_1(jd2f(jd(jf(jd2f(jl2d(l_width))) / jf(jd2f(jl2d(l_columns)))))));
        jr_tpop(jfm);
        l_dy: i64 = jr_lmax(1, Math__s_roundFloat_1(jd2f(jd(jf(jd2f(jl2d(l_height))) / jf(jd2f(jl2d(l_rows)))))));
        jr_tpop(jfm);
        l_pixels: i64 = jr_own(jr_newArray(ji((jx(jm_getWidth_0(l_image)) or_break jbody) * jm_getHeight_0(l_image)))); defer jr_ldrop(&l_pixels);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_getRGB_7(l_image, l_pixels, 0, (jx(jm_getWidth_0(l_image)) or_break jbody), 0, 0, (jx(jm_getWidth_0(l_image)) or_break jbody), (jx(jm_getHeight_0(l_image)) or_break jbody));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_surface: i64 = jr_own(jr_arrayOfR([]i64{GDWorldImage__new_b_1((jx(Image__s_createRGBImage_4(jr_arrayOf([]i64{ji(0xffffffff)}), 1, 1, 1)) or_break jbody))})); defer jr_ldrop(&l_surface);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_created: i64 = 0;
        if true {
            l_y: i64 = 0; jr_tpop(jfm);
            jfirst_3 := true;
            for {
                if !jfirst_3 {
                    l_y = ji(l_y + l_dy); jr_tpop(jfm);
                }
                jfirst_3 = false;
                if !jr_tv(jt(jb(l_y < l_height)), jfm) { break; }
            l_h: i64 = jr_lmin(ji(l_height - l_y), l_dy);
            jr_tpop(jfm);
            l_scan: i64 = ji((jx(jidiv(ji((ji(l_y + jidiv(l_h, 2))) * jm_getHeight_0(l_image)), l_height)) or_break jbody) * jm_getWidth_0(l_image));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            if true {
                l_x: i64 = 0; jr_tpop(jfm);
                jfirst_4 := true;
                for {
                    if !jfirst_4 {
                        l_x = ji(l_x + l_dx); jr_tpop(jfm);
                    }
                    jfirst_4 = false;
                    if !jr_tv(jt(jb(l_x < l_width)), jfm) { break; }
                l_w: i64 = jr_lmin(ji(l_width - l_x), l_dx);
                jr_tpop(jfm);
                l_pixel: i64 = jr_aget(l_pixels, ji(l_scan + jidiv(ji((ji(l_x + jidiv(l_w, 2))) * jm_getWidth_0(l_image)), l_width)));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                if jr_tv(jt(jb((jiushr(l_pixel, 24)) == 0)), jfm) {
                    { continue; }
                }
                l_part: i64 = jr_own(jm_create_4(l_factory, GDInstruction__uget_state(this), ji(jm_X_0((jx(jgetf_gdObject(l_source)) or_break jbody)) + l_x), ji(jm_Y_0((jx(jgetf_gdObject(l_source)) or_break jbody)) + l_y), (jx(jgetf_gdLayerName(jgetf_gdObject(l_source))) or_break jbody))); defer jr_ldrop(&l_part);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                jm_updateSize_2((jx(jgetf_gdObject(l_part)) or_break jbody), l_w, l_h);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                jm_updateSize_0(l_part);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                jsetf_worldImage(l_part, l_surface);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                jsetf_basicColor((jx(jgetf_gdObject(l_part)) or_break jbody), (jx(jm_createTint_1(GDInstruction__uget_util(this), l_pixel)) or_break jbody));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                jm_setBasicColor_1(l_part, (jx(jgetf_basicColor(jgetf_gdObject(l_part))) or_break jbody));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                jm_add_1((jx(jgetf_linkedGDGameLayerList(l_part)) or_break jbody), l_source);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                jm_add_1((jx(jgetf_linkedGDGameLayerList(l_source)) or_break jbody), l_part);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                jm_pick_2(this, l_picked, l_part);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                l_created = 1;
                jr_tpop(jfm);
                }
            }
            }
        }
        { return jr_tv(l_created, jfm); }
    }
    return 0;
}
GDInstruction__m_withNamedObject_2 :: proc(this: i64, p_name: i64, p_binding: i64) -> i64 {
    l_name: i64 = p_name;
    l_binding: i64 = p_binding;
    jfm := jr_enter();
        jm_put_2(GDInstruction__uget_namedObjects(this), l_name, l_binding);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        { return jr_ret(this, jfm); }
    return 0;
}
GDInstruction__m_withMaskAnchor_2 :: proc(this: i64, p_x: i64, p_y: i64) -> i64 {
    l_x: i64 = p_x;
    l_y: i64 = p_y;
    jfm := jr_enter();
        GDInstruction__uset_maskAnchorX(this, l_x);
        jr_tpop(jfm);
        GDInstruction__uset_maskAnchorY(this, l_y);
        jr_tpop(jfm);
        { return jr_ret(this, jfm); }
    return 0;
}
GDInstruction__m_withCreateSource_1 :: proc(this: i64, p_context: i64) -> i64 {
    l_context: i64 = p_context;
    jfm := jr_enter();
        GDInstruction__uset_createSource(this, l_context);
        jr_tpop(jfm);
        { return jr_ret(this, jfm); }
    return 0;
}
GDInstruction__m_withCollisionActionContext_2 :: proc(this: i64, p_context: i64, p_secondOffset: i64) -> i64 {
    l_context: i64 = p_context;
    l_secondOffset: i64 = p_secondOffset;
    jfm := jr_enter();
        GDInstruction__uset_collisionContext(this, l_context);
        jr_tpop(jfm);
        GDInstruction__uset_collisionActionOffset(this, l_secondOffset);
        jr_tpop(jfm);
        { return jr_ret(this, jfm); }
    return 0;
}
GDInstruction__m_withCollisionTargets_2 :: proc(this: i64, p_node: i64, p_context: i64) -> i64 {
    l_node: i64 = p_node;
    l_context: i64 = p_context;
    jfm := jr_enter();
        GDInstruction__uset_targetCollision(this, l_node);
        jr_tpop(jfm);
        GDInstruction__uset_collisionContext(this, l_context);
        jr_tpop(jfm);
        { return jr_ret(this, jfm); }
    return 0;
}
GDInstruction__m_withChoices_2 :: proc(this: i64, p_name: i64, p_bounds: i64) -> i64 {
    l_name: i64 = p_name;
    l_bounds: i64 = p_bounds;
    jfm := jr_enter();
        GDInstruction__uset_choiceName(this, l_name);
        jr_tpop(jfm);
        GDInstruction__uset_choiceBounds(this, l_bounds);
        jr_tpop(jfm);
        { return jr_ret(this, jfm); }
    return 0;
}
GDInstruction__m_withDrawingStyle_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
        GDInstruction__uset_drawingStyle(this, 1);
        jr_tpop(jfm);
        { return jr_ret(this, jfm); }
    return 0;
}
GDInstruction__m_withSelectionBox_2 :: proc(this: i64, p_binding: i64, p_color: i64) -> i64 {
    l_binding: i64 = p_binding;
    l_color: i64 = p_color;
    jfm := jr_enter();
        GDInstruction__uset_selectionBoxes(this, jr_arrayOfR([]i64{l_binding}));
        jr_tpop(jfm);
        GDInstruction__uset_boxColor(this, l_color);
        jr_tpop(jfm);
        { return jr_ret(this, jfm); }
    return 0;
}
GDInstruction__m_gridCell_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
    jbody: {
        l_snap: i64 = jm_equals_1(GDInstruction__uget_type(this), jr_str("TileMapTools::SnapOnTile"));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_remove: i64 = jm_equals_1(GDInstruction__uget_type(this), jr_str("TileMapTools::RemoveTileAtObject"));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_cursorIndex: i64 = (1 if jt(jb(jt(l_snap) || jt(l_remove))) else 3);
        jr_tpop(jfm);
        jm_collect_2(this, (jx(jm_p_1(this, l_cursorIndex)) or_break jbody), GDInstruction__uget_selection(this));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_maps: i64 = jr_own(ArrayList__new_0()); defer jr_ldrop(&l_maps);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_collect_2(this, (jx(jm_p_1(this, ji(l_cursorIndex + 1))) or_break jbody), l_maps);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if jr_tv(jt(jb(jt((jx(jm_isEmpty_0(l_maps)) or_break jbody)) || jt((jx(jm_isEmpty_0(GDInstruction__uget_selection(this))) or_break jbody)))), jfm) {
            { return 0; }
        }
        l_map: i64 = jr_own(jm_get_1(l_maps, 0)); defer jr_ldrop(&l_map);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_cursor: i64 = jr_own(jm_sourceLayer_1(this, GDInstruction__uget_selection(this))); defer jr_ldrop(&l_cursor);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_cell: i64 = jm_at_2((jx(jgetf_grid(l_map)) or_break jbody), l_map, l_cursor);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if jr_tv(jt(l_snap), jfm) {
            jm_snap_3((jx(jgetf_grid(l_map)) or_break jbody), l_map, l_cursor, l_cell);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        } else if jr_tv(jt(l_remove), jfm) {
            jm_set_3((jx(jgetf_grid(l_map)) or_break jbody), l_map, l_cell, (-1));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        } else if jr_tv(jt((jx(jm_equals_1(GDInstruction__uget_type(this), jr_str("TileMapTools::TileIdAtObject"))) or_break jbody)), jfm) {
            { return jr_tv(jb(GDInstruction__uget_inverted(this) != (jb(jt(jb(l_cell >= 0)) && jt(jm_matches_2(this, (jx(jl2d(jm_id_1((jx(jgetf_grid(l_map)) or_break jbody), l_cell))) or_break jbody), 1))))), jfm); }
        } else {
            jm_set_3(jgetf_grid(l_map), l_map, l_cell, jr_d2i((jx(jm_adjusted_2(this, (jx(jl2d(jm_id_1((jx(jgetf_grid(l_map)) or_break jbody), l_cell))) or_break jbody), 1)) or_break jbody)));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
        { return 1; }
    }
    return 0;
}
GDInstruction__m_withMotionSetting_1 :: proc(this: i64, p_initial: i64) -> i64 {
    l_initial: i64 = p_initial;
    jfm := jr_enter();
        GDInstruction__uset_initialMotionSetting(this, l_initial);
        jr_tpop(jfm);
        { return jr_ret(this, jfm); }
    return 0;
}
GDInstruction__m_withRoomView_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
        GDInstruction__uset_roomView(this, 1);
        jr_tpop(jfm);
        { return jr_ret(this, jfm); }
    return 0;
}
GDInstruction__m_withFloodTiles_1 :: proc(this: i64, p_tiles: i64) -> i64 {
    l_tiles: i64 = p_tiles;
    jfm := jr_enter();
        GDInstruction__uset_floodTiles(this, jr_arrayOfR([]i64{l_tiles}));
        jr_tpop(jfm);
        { return jr_ret(this, jfm); }
    return 0;
}
GDInstruction__m_withBubbleText_2 :: proc(this: i64, p_binding: i64, p_initial: i64) -> i64 {
    l_binding: i64 = p_binding;
    l_initial: i64 = p_initial;
    jfm := jr_enter();
        l_count: i64 = jr_alen(GDInstruction__uget_bubbleText(this));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_labels: i64 = jr_own(jr_newArrayR(ji(l_count + 1))); defer jr_ldrop(&l_labels);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_initialValues: i64 = jr_own(jr_newArrayR(ji(l_count + 1))); defer jr_ldrop(&l_initialValues);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jr_arraycopy(GDInstruction__uget_bubbleText(this), 0, l_labels, 0, l_count);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jr_arraycopy(GDInstruction__uget_bubbleInitial(this), 0, l_initialValues, 0, l_count);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jr_aset(l_labels, l_count, l_binding);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jr_aset(l_initialValues, l_count, l_initial);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        GDInstruction__uset_bubbleText(this, l_labels);
        jr_tpop(jfm);
        GDInstruction__uset_bubbleInitial(this, l_initialValues);
        jr_tpop(jfm);
        { return jr_ret(this, jfm); }
    return 0;
}
GDInstruction__m_withBubbleColor_2 :: proc(this: i64, p_background: i64, p_tag: i64) -> i64 {
    l_background: i64 = p_background;
    l_tag: i64 = p_tag;
    jfm := jr_enter();
    jbody: {
        GDInstruction__uset_bubble(this, (jx(GDChatBubble__new_2(l_background, l_tag)) or_break jbody));
        jr_tpop(jfm);
        { return jr_ret(this, jfm); }
    }
    return 0;
}
GDInstruction__m_bubbleString_1 :: proc(this: i64, p_index: i64) -> i64 {
    l_index: i64 = p_index;
    jfm := jr_enter();
    jbody: {
        if jr_tv(jt(jb(l_index >= (jx(jr_alen(GDInstruction__uget_bubbleText(this))) or_break jbody))), jfm) {
            { return jr_ret(jr_str(""), jfm); }
        }
        l_label: i64 = jr_own(jr_aget(GDInstruction__uget_bubbleText(this), l_index)); defer jr_ldrop(&l_label);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if jr_tv(jt(jb((jx(jm_size_0((jx(jgetf_instances(l_label)) or_break jbody))) or_break jbody) == 0)), jfm) {
            l_layer: i64 = jr_own(jm_create_4(l_label, GDInstruction__uget_state(this), 0, 0, (jx(jm_s_1(this, 5)) or_break jbody))); defer jr_ldrop(&l_layer);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jm_setText_b_1(l_layer, (jx(jr_aget(GDInstruction__uget_bubbleInitial(this), l_index)) or_break jbody));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
        l_layer: i64 = jr_own(jm_get_1((jx(jgetf_instances(l_label)) or_break jbody), 0)); defer jr_ldrop(&l_layer);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if jr_tv(jt(jb(l_index == 0)), jfm) {
            jsetf_chatBubble(l_layer, GDInstruction__uget_bubble(this));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        } else {
            jm_nameLayer_1(GDInstruction__uget_bubble(this), l_layer);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jm_setX_b_1(jgetf_gdObject(l_layer), ji(ji(0 - (jx(jgetf_width(jgetf_gdObject(l_layer))) or_break jbody)) - 32));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jm_updatePosition_0(l_layer);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
        { return jr_ret(jm_Text_0(l_layer), jfm); }
    }
    return 0;
}
GDInstruction__m_withSatellite_1 :: proc(this: i64, p_binding: i64) -> i64 {
    l_binding: i64 = p_binding;
    jfm := jr_enter();
        jm_add_1(GDInstruction__uget_creationBindings(this), l_binding);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        { return jr_ret(this, jfm); }
    return 0;
}
GDInstruction__m_withOrbit_8 :: proc(this: i64, p_quantity: i64, p_speed: i64, p_radiusX: i64, p_radiusY: i64, p_spin: i64, p_offset: i64, p_depth: i64, p_fillGap: i64) -> i64 {
    l_quantity: i64 = p_quantity;
    l_speed: i64 = p_speed;
    l_radiusX: i64 = p_radiusX;
    l_radiusY: i64 = p_radiusY;
    l_spin: i64 = p_spin;
    l_offset: i64 = p_offset;
    l_depth: i64 = p_depth;
    l_fillGap: i64 = p_fillGap;
    jfm := jr_enter();
        l_defaults: i64 = jr_own(Orbit__new_0()); defer jr_ldrop(&l_defaults);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jsetf_quantity(l_defaults, l_quantity);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jsetf_speed(l_defaults, l_speed);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jsetf_radiusX(l_defaults, l_radiusX);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jsetf_radiusY(l_defaults, l_radiusY);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jsetf_spin(l_defaults, l_spin);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jsetf_angle(l_defaults, l_offset);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jsetf_depth(l_defaults, jr_d2i(l_depth));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jsetf_fillGap(l_defaults, l_fillGap);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        GDInstruction__uset_orbitDefaults(this, l_defaults);
        jr_tpop(jfm);
        { return jr_ret(this, jfm); }
    return 0;
}
GDInstruction__m_orbit_1 :: proc(this: i64, p_layer: i64) -> i64 {
    l_layer: i64 = p_layer;
    jfm := jr_enter();
    jbody: {
        if jr_tv(jt(jnot((jx(jm_containsKey_1((jx(jgetf_orbits(GDInstruction__uget_state(this))) or_break jbody), l_layer)) or_break jbody))), jfm) {
            jm_put_2((jx(jgetf_orbits(GDInstruction__uget_state(this))) or_break jbody), l_layer, (jx(HashMap__new_0()) or_break jbody));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
        l_behaviors: i64 = jr_own(jm_get_1((jx(jgetf_orbits(GDInstruction__uget_state(this))) or_break jbody), l_layer)); defer jr_ldrop(&l_behaviors);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_name: i64 = jr_own(jm_p_1(this, 1)); defer jr_ldrop(&l_name);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if jr_tv(jt(jnot((jx(jm_containsKey_1(l_behaviors, l_name)) or_break jbody))), jfm) {
            l_defaults: i64 = jr_own(GDInstruction__uget_orbitDefaults(this)); defer jr_ldrop(&l_defaults);
            jr_tpop(jfm);
            l_initial: i64 = jr_own(Orbit__new_0()); defer jr_ldrop(&l_initial);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jsetf_quantity(l_initial, (jx(jgetf_quantity(l_defaults)) or_break jbody));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jsetf_speed(l_initial, (jx(jgetf_speed(l_defaults)) or_break jbody));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jsetf_radiusX(l_initial, (jx(jgetf_radiusX(l_defaults)) or_break jbody));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jsetf_radiusY(l_initial, (jx(jgetf_radiusY(l_defaults)) or_break jbody));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jsetf_spin(l_initial, (jx(jgetf_spin(l_defaults)) or_break jbody));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jsetf_angle(l_initial, (jx(jgetf_angle(l_defaults)) or_break jbody));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jsetf_depth(l_initial, (jx(jgetf_depth(l_defaults)) or_break jbody));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jsetf_fillGap(l_initial, (jx(jgetf_fillGap(l_defaults)) or_break jbody));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jm_put_2(l_behaviors, l_name, l_initial);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
        l_orbit: i64 = jr_own(jm_get_1(l_behaviors, l_name)); defer jr_ldrop(&l_orbit);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jsw_5: {
            jswitch_5 := jr_own((jx(jm_substring_1(GDInstruction__uget_type(this), ji((jx(jm_lastIndexOf_1(GDInstruction__uget_type(this), jr_str("::"))) or_break jbody) + 2))) or_break jbody)); defer jr_ldrop(&jswitch_5); jr_tpop(jfm);
            if jr_seq(jswitch_5, jr_str("SetRadiusX")) {
                jsetf_radiusX(l_orbit, (jx(jm_adjusted_2(this, (jx(jgetf_radiusX(l_orbit)) or_break jbody), 2)) or_break jbody));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                { break jsw_5; }
            } else if jr_seq(jswitch_5, jr_str("SetRadiusY")) {
                jsetf_radiusY(l_orbit, (jx(jm_adjusted_2(this, (jx(jgetf_radiusY(l_orbit)) or_break jbody), 2)) or_break jbody));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                { break jsw_5; }
            } else if jr_seq(jswitch_5, jr_str("SetQuantity")) {
                jsetf_quantity(l_orbit, (jx(jm_adjusted_2(this, (jx(jgetf_quantity(l_orbit)) or_break jbody), 2)) or_break jbody));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                { break jsw_5; }
            } else if jr_seq(jswitch_5, jr_str("SetOrbitAngularSpeed")) {
                jsetf_speed(l_orbit, (jx(jm_adjusted_2(this, (jx(jgetf_speed(l_orbit)) or_break jbody), 2)) or_break jbody));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                { break jsw_5; }
            } else if jr_seq(jswitch_5, jr_str("SetSpiningSpeed")) {
                jsetf_spin(l_orbit, (jx(jm_adjusted_2(this, (jx(jgetf_spin(l_orbit)) or_break jbody), 2)) or_break jbody));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                { break jsw_5; }
            } else if jr_seq(jswitch_5, jr_str("AnimateOrbitingObjects")) {
                if jr_tv(jt(jnot((jx(jm_isEmpty_0(GDInstruction__uget_creationBindings(this))) or_break jbody))), jfm) {
                    jm_animate_4(l_orbit, GDInstruction__uget_state(this), l_layer, (jx(jm_get_1(GDInstruction__uget_creationBindings(this), 0)) or_break jbody), (jx(jm_TimeDelta_0(GDInstruction__uget_util(this))) or_break jbody));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                }
                { break jsw_5; }
            } else {
                jthrow(IllegalArgumentException__new_1(GDInstruction__uget_type(this)));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
            }
        }
    }
    return 0;
}
GDInstruction__m_withJoystick_1 :: proc(this: i64, p_binding: i64) -> i64 {
    l_binding: i64 = p_binding;
    jfm := jr_enter();
        jm_add_1(GDInstruction__uget_creationBindings(this), l_binding);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        { return jr_ret(this, jfm); }
    return 0;
}
GDInstruction__m_withPoint_2 :: proc(this: i64, p_x: i64, p_y: i64) -> i64 {
    l_x: i64 = p_x;
    l_y: i64 = p_y;
    jfm := jr_enter();
        GDInstruction__uset_pointOffsetX(this, l_x);
        jr_tpop(jfm);
        GDInstruction__uset_pointOffsetY(this, l_y);
        jr_tpop(jfm);
        { return jr_ret(this, jfm); }
    return 0;
}
GDInstruction__m_withInstanceFilters_2 :: proc(this: i64, p_outputNode: i64, p_inputs: i64) -> i64 {
    l_outputNode: i64 = p_outputNode;
    l_inputs: i64 = p_inputs;
    jfm := jr_enter();
    jbody: {
        if jr_tv(jt(jb(l_outputNode >= 0)), jfm) {
            GDInstruction__uset_resultNode(this, l_outputNode);
            jr_tpop(jfm);
        }
        if jr_tv(jt(jb((jx(jr_alen(GDInstruction__uget_instanceFilters(this))) or_break jbody) == 0)), jfm) {
            GDInstruction__uset_instanceFilters(this, l_inputs);
            jr_tpop(jfm);
        } else if jr_tv(jt(jb((jx(jr_alen(l_inputs)) or_break jbody) > 0)), jfm) {
            l_combined: i64 = jr_own(jr_newArray(ji(jr_alen(GDInstruction__uget_instanceFilters(this)) + jr_alen(l_inputs)))); defer jr_ldrop(&l_combined);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jr_arraycopy(GDInstruction__uget_instanceFilters(this), 0, l_combined, 0, (jx(jr_alen(GDInstruction__uget_instanceFilters(this))) or_break jbody));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jr_arraycopy(l_inputs, 0, l_combined, jr_alen(GDInstruction__uget_instanceFilters(this)), (jx(jr_alen(l_inputs)) or_break jbody));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            GDInstruction__uset_instanceFilters(this, l_combined);
            jr_tpop(jfm);
        }
        { return jr_ret(this, jfm); }
    }
    return 0;
}
GDInstruction__m_withPositionFilter_5 :: proc(this: i64, p_target: i64, p_horizontal: i64, p_op: i64, p_threshold: i64, p_inverted: i64) -> i64 {
    l_target: i64 = p_target;
    l_horizontal: i64 = p_horizontal;
    l_op: i64 = p_op;
    l_threshold: i64 = p_threshold;
    l_inverted: i64 = p_inverted;
    jfm := jr_enter();
        jm_addPositionFilter_5(this, l_target, l_horizontal, l_op, l_threshold, l_inverted);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        { return jr_ret(this, jfm); }
    return 0;
}
GDInstruction__m_parameterCount_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
        { return jr_tv(jr_alen(GDInstruction__uget_parameters(this)), jfm); }
    return 0;
}
GDInstruction__m_p_1 :: proc(this: i64, p_index: i64) -> i64 {
    l_index: i64 = p_index;
    jfm := jr_enter();
    jbody: {
        l_value: i64 = jr_own((jr_aget(GDInstruction__uget_parameters(this), l_index) if jt(jb(l_index < jr_alen(GDInstruction__uget_parameters(this)))) else jr_str(""))); defer jr_ldrop(&l_value);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if jr_tv(jt(jb(jt((jx(jm_isEmpty_0(l_value)) or_break jbody)) && jt(jb(l_index < (jx(jr_alen(GDInstruction__uget_behaviorDefaults(this))) or_break jbody))))), jfm) {
            { return jr_ret(jr_aget(GDInstruction__uget_behaviorDefaults(this), l_index), jfm); }
        }
        { return jr_ret(l_value, jfm); }
    }
    return 0;
}
GDInstruction__m_n_1 :: proc(this: i64, p_index: i64) -> i64 {
    l_index: i64 = p_index;
    jfm := jr_enter();
    jbody: {
        { return jr_tv(jm_number_1(this, (jx(jm_p_1(this, l_index)) or_break jbody)), jfm); }
    }
    return 0;
}
GDInstruction__m_s_1 :: proc(this: i64, p_index: i64) -> i64 {
    l_index: i64 = p_index;
    jfm := jr_enter();
    jbody: {
        l_expression: i64 = jr_own(jm_p_1(this, l_index)); defer jr_ldrop(&l_expression);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if jr_tv(jt(jb(jt((jb(jt((jx(jm_startsWith_1(l_expression, jr_str("ObjectVarToJSON("))) or_break jbody)) || jt((jx(jm_startsWith_1(l_expression, jr_str("this.gdUtil.ObjectVarToJSON("))) or_break jbody))))) && jt((jx(jm_endsWith_1(l_expression, jr_str(")"))) or_break jbody)))), jfm) {
            l_comma: i64 = String__m_indexOfChar_1(l_expression, 44);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            if jr_tv(jt(jb(l_comma > 0)), jfm) {
                l_source: i64 = jr_own(jm_structurePath_1(this, (jx(jm_substring_2(l_expression, ji((jx(String__m_indexOfChar_1(l_expression, 40)) or_break jbody) + 1), l_comma)) or_break jbody))); defer jr_ldrop(&l_source);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                l_path: i64 = jr_own(jm_structurePath_1(this, (jx(jm_substring_2(l_expression, ji(l_comma + 1), ji((jx(jm_length_0(l_expression)) or_break jbody) - 1))) or_break jbody))); defer jr_ldrop(&l_path);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                l_layers: i64 = jr_own(ArrayList__new_0()); defer jr_ldrop(&l_layers);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                jm_collect_2(this, l_source, l_layers);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                if jr_tv(jt((jx(jm_isEmpty_0(l_layers)) or_break jbody)), jfm) {
                    { return jr_ret(jr_str(""), jfm); }
                }
                l_anyType: i64 = jr_own(jgetf_gdObject(jm_sourceLayer_1(this, l_layers))); defer jr_ldrop(&l_anyType);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                if jr_tv(jt(jnot((jx(jm_has_2(GDInstruction__uget_variables(this), l_anyType, l_path)) or_break jbody))), jfm) {
                    { return jr_ret(jr_str(""), jfm); }
                }
                l_wrapper: i64 = jr_own(JSONArray__new_0()); defer jr_ldrop(&l_wrapper);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                jm_put_f_1(l_wrapper, (jx(jm_storageJson_1(this, (jx(jm_get_2(GDInstruction__uget_variables(this), l_anyType, l_path)) or_break jbody))) or_break jbody));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                l_encoded: i64 = jr_own(jm_toString_0(l_wrapper)); defer jr_ldrop(&l_encoded);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                { return jr_ret(jm_substring_2(l_encoded, 1, ji((jx(jm_length_0(l_encoded)) or_break jbody) - 1)), jfm); }
            }
        }
        if jr_tv(jt(jb(jt((jb(jt((jx(jm_startsWith_1(l_expression, jr_str("GlobalVarToJSON("))) or_break jbody)) || jt((jx(jm_startsWith_1(l_expression, jr_str("this.gdUtil.GlobalVarToJSON("))) or_break jbody))))) && jt((jx(jm_endsWith_1(l_expression, jr_str(")"))) or_break jbody)))), jfm) {
            l_path: i64 = jr_own(jm_structurePath_1(this, (jx(jm_substring_2(l_expression, ji((jx(String__m_indexOfChar_1(l_expression, 40)) or_break jbody) + 1), ji((jx(jm_length_0(l_expression)) or_break jbody) - 1))) or_break jbody))); defer jr_ldrop(&l_path);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            { return jr_ret((GDInstructionOperands__s_stringValue_1((jx(jm_storageJson_1(this, (jx(jm_get_2(GDInstruction__uget_variables(this), GDInstruction__uget_game(this), l_path)) or_break jbody))) or_break jbody)) if jt((jx(jm_has_2(GDInstruction__uget_variables(this), GDInstruction__uget_game(this), l_path)) or_break jbody)) else jr_str("")), jfm); }
        }
        { return jr_ret(jm_text_1(this, l_expression), jfm); }
    }
    return 0;
}
GDInstruction__m_executeAwaited_1 :: proc(this: i64, p_continuation: i64) -> i64 {
    l_continuation: i64 = p_continuation;
    jfm := jr_enter();
    jbody: {
        jm_request_7(GDInstruction__uget_state(this), (jx(jm_s_1(this, 0)) or_break jbody), (jx(jm_s_1(this, 1)) or_break jbody), (jx(jm_s_1(this, 2)) or_break jbody), (jx(jm_s_1(this, 3)) or_break jbody), (jx(jm_p_1(this, 4)) or_break jbody), (jx(jm_p_1(this, 5)) or_break jbody), l_continuation);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        { return 1; }
    }
    return 0;
}
GDInstruction__m_execute_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
        { return jr_tv(jm_execute_2(this, (-1), GDInstruction__sget_NO_PICK()), jfm); }
    return 0;
}
GDInstruction__m_executeIndex_1 :: proc(this: i64, p_index: i64) -> i64 {
    l_index: i64 = p_index;
    jfm := jr_enter();
        { return jr_tv(jm_execute_2(this, l_index, GDInstruction__sget_NO_PICK()), jfm); }
    return 0;
}
GDInstruction__m_executePicked_1 :: proc(this: i64, p_picked: i64) -> i64 {
    l_picked: i64 = p_picked;
    jfm := jr_enter();
        { return jr_tv(jm_execute_2(this, (-1), l_picked), jfm); }
    return 0;
}
GDInstruction__m_executeLinkSource_2 :: proc(this: i64, p_picked: i64, p_slot: i64) -> i64 {
    l_picked: i64 = p_picked;
    l_slot: i64 = p_slot;
    jfm := jr_enter();
    jbody: {
        if jr_tv(jt(jb(jt(jb(jt(jb(jt(jb(l_slot < 0)) || jt(jb(l_slot >= (jx(jr_alen(l_picked)) or_break jbody))))) || jt(jb((jx(jr_aget(l_picked, l_slot)) or_break jbody) == 0)))) || jt((jx(jm_isDestroyed_0((jx(jr_aget(l_picked, l_slot)) or_break jbody))) or_break jbody)))), jfm) {
            { return 0; }
        }
        { return jr_tv(jm_execute_2(this, (-1), jr_arrayOfR([]i64{(jx(jr_aget(l_picked, l_slot)) or_break jbody)})), jfm); }
    }
    return 0;
}
GDInstruction__m_linkCreated_2 :: proc(this: i64, p_created: i64, p_source: i64) -> i64 {
    l_created: i64 = p_created;
    l_source: i64 = p_source;
    jfm := jr_enter();
    jbody: {
        if jr_tv(jt(jb(jt(jb(jt(jb(jt(jb(l_created == 0)) || jt(jb(l_source == 0)))) || jt((jx(jm_isDestroyed_0(l_created)) or_break jbody)))) || jt((jx(jm_isDestroyed_0(l_source)) or_break jbody)))), jfm) {
            { return 0; }
        }
        GDInstruction__s_link_2(l_created, l_source);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        { return 1; }
    }
    return 0;
}
GDInstruction__m_scaleCreatedText_1 :: proc(this: i64, p_created: i64) -> i64 {
    l_created: i64 = p_created;
    jfm := jr_enter();
    jbody: {
        GDInstruction__uset_context(this, GDInstruction__sget_NO_PICK());
        jr_tpop(jfm);
        jm_clear_0(GDInstruction__uget_selection(this));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if true {
            jiterable_6 := jr_own(l_created); defer jr_ldrop(&jiterable_6); jr_tpop(jfm);
            jindex_6: i64 = 0;
            for jindex_6 < jr_alen(jiterable_6) {
                l_layer: i64 = jr_own(jr_aget(jiterable_6, jindex_6)); defer jr_ldrop(&l_layer); jr_tpop(jfm);
                jindex_6 += 1;
            if jr_tv(jt(jb(jt(jb(l_layer != 0)) && jt(jnot((jx(jm_isDestroyed_0(l_layer)) or_break jbody))))), jfm) {
                jm_add_1(GDInstruction__uget_selection(this), l_layer);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
            }
            }
        }
        if jexc != 0 { return 0; }
        if true {
            GDInstruction__uset_selected(this, 0); jr_tpop(jfm);
            jfirst_7 := true;
            for {
                if !jfirst_7 {
                    GDInstruction__uset_selected(this, ji(GDInstruction__uget_selected(this) + 1)); jr_tpop(jfm);
                }
                jfirst_7 = false;
                if !jr_tv(jt(jb(GDInstruction__uget_selected(this) < (jx(jm_size_0(GDInstruction__uget_selection(this))) or_break jbody))), jfm) { break; }
            jm_change_1(this, (jx(jm_get_1(GDInstruction__uget_selection(this), GDInstruction__uget_selected(this))) or_break jbody));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            }
        }
        { return jr_tv(jnot(jm_isEmpty_0(GDInstruction__uget_selection(this))), jfm); }
    }
    return 0;
}
GDInstruction__m_executeExtension_5 :: proc(this: i64, p_names: i64, p_objects: i64, p_ints: i64, p_longs: i64, p_floats: i64) -> i64 {
    l_names: i64 = p_names;
    l_objects: i64 = p_objects;
    l_ints: i64 = p_ints;
    l_longs: i64 = p_longs;
    l_floats: i64 = p_floats;
    jfm := jr_enter();
    jbody: {
        jm_clear_0(GDInstruction__uget_arguments(this));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_first: i64 = (1 if jt(jb(jt(jb(jr_alen(l_names) > 0)) && jt(jm_isEmpty_0((jx(jr_aget(l_names, 0)) or_break jbody))))) else 0);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if jr_tv(jt((jx(jm_equals_1(GDInstruction__uget_type(this), jr_str("BuiltinAsync::ResolveAsyncEventsFunction"))) or_break jbody)), jfm) {
            if jr_tv(jt(jb(jt(jb(jt(jb(jt(jb(l_first == 1)) && jt(jb(l_objects != 0)))) && jt(jb((jx(jr_alen(l_objects)) or_break jbody) > 0)))) && jt(jb(jisa(jclass((jx(jr_aget(l_objects, 0)) or_break jbody)), jcid_Runnable))))), jfm) {
                jm_run_0(((jx(jr_aget(l_objects, 0)) or_break jbody)));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
            }
            { return 1; }
        }
        if true {
            l_i: i64 = l_first; jr_tpop(jfm);
            jfirst_8 := true;
            for {
                if !jfirst_8 {
                    l_i = ji(l_i + 1); jr_tpop(jfm);
                }
                jfirst_8 = false;
                if !jr_tv(jt(jb(l_i < (jx(jr_alen(l_names)) or_break jbody))), jfm) { break; }
            if jr_tv(jt(jb(jt(jb(jt(jb(l_objects != 0)) && jt(jb(l_i < (jx(jr_alen(l_objects)) or_break jbody))))) && jt(jb((jx(jr_aget(l_objects, l_i)) or_break jbody) != 0)))), jfm) {
                l_argument: i64 = jr_own(jr_aget(l_objects, l_i)); defer jr_ldrop(&l_argument);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                if jr_tv(jt(jb(jt((jx(jm_equals_1(GDInstruction__uget_type(this), jr_str("CopyArgumentToVariable2"))) or_break jbody)) && jt((jx(jm_isArray_0((jx(Object__m_getClass_0(l_argument)) or_break jbody))) or_break jbody)))), jfm) {
                    l_length: i64 = Array__s_getLength_1(l_argument);
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    l_copy: i64 = jr_own(Array__s_newInstance_2((jx(jm_getComponentType_0((jx(Object__m_getClass_0(l_argument)) or_break jbody))) or_break jbody), l_length)); defer jr_ldrop(&l_copy);
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    jr_arraycopy(l_argument, 0, l_copy, 0, l_length);
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    jm_put_2(GDInstruction__uget_arguments(this), (jx(jr_aget(l_names, l_i)) or_break jbody), l_copy);
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                } else {
                    jm_put_2(GDInstruction__uget_arguments(this), (jx(jr_aget(l_names, l_i)) or_break jbody), l_argument);
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                }
            } else if jr_tv(jt(jb(jt(jb(l_ints != 0)) && jt(jb(l_i < (jx(jr_alen(l_ints)) or_break jbody))))), jfm) {
                jm_put_2(GDInstruction__uget_arguments(this), jr_aget(l_names, l_i), (jx(Integer__s_valueOf_1(jr_aget(l_ints, l_i))) or_break jbody));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
            } else if jr_tv(jt(jb(jt(jb(l_floats != 0)) && jt(jb(l_i < (jx(jr_alen(l_floats)) or_break jbody))))), jfm) {
                jm_put_2(GDInstruction__uget_arguments(this), jr_aget(l_names, l_i), (jx(Float__s_valueOf_1(jr_aget(l_floats, l_i))) or_break jbody));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
            } else if jr_tv(jt(jb(jt(jb(l_longs != 0)) && jt(jb(l_i < (jx(jr_alen(l_longs)) or_break jbody))))), jfm) {
                jm_put_2(GDInstruction__uget_arguments(this), jr_aget(l_names, l_i), (jx(Long__s_valueOf_1(jr_aget(l_longs, l_i))) or_break jbody));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
            }
            }
        }
        { return jr_tv(jm_execute_0(this), jfm); }
    }
    return 0;
}
GDInstruction__m_storagePicked_2 :: proc(this: i64, p_client: i64, p_layers: i64) -> i64 {
    l_client: i64 = p_client;
    l_layers: i64 = p_layers;
    jfm := jr_enter();
        GDInstruction__uset_context(this, l_layers);
        jr_tpop(jfm);
        jgo_9: i64 = 0;
        jret_9: i64 = 0;
        jfin_9: {
        jtry_9: {
            { jret_9 = (jx(jm_storage_1(this, l_client)) or_break jtry_9); jgo_9 = 1; break jfin_9; }
        }
        }
        if true {
            jsave_9 := jr_excTake(); defer jr_ldrop(&jsave_9); jr_tpop(jfm);
            GDInstruction__uset_context(this, GDInstruction__sget_NO_PICK());
            jr_tpop(jfm);
            if jexc == 0 { jexc = jsave_9; jsave_9 = 0; }
        }
        if jexc != 0 { return 0; }
        if jgo_9 == 1 { return jret_9; }
    return 0;
}
GDInstruction__m_storageExists_1 :: proc(this: i64, p_client: i64) -> i64 {
    l_client: i64 = p_client;
    jfm := jr_enter();
        { return jr_tv(jm_storagePicked_2(this, l_client, GDInstruction__sget_NO_PICK()), jfm); }
    return 0;
}
GDInstruction__m_withSavedVariable_2 :: proc(this: i64, p_name: i64, p_global: i64) -> i64 {
    l_name: i64 = p_name;
    l_global: i64 = p_global;
    jfm := jr_enter();
    jbody: {
        if jr_tv(jt(jb(GDInstruction__uget_saveBindings(this) == GDInstruction__sget_NO_SAVE_BINDINGS())), jfm) {
            GDInstruction__uset_saveBindings(this, (jx(Definition__new_0()) or_break jbody));
            jr_tpop(jfm);
        }
        jm_variable_2(GDInstruction__uget_saveBindings(this), l_name, l_global);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        { return jr_ret(this, jfm); }
    }
    return 0;
}
GDInstruction__m_withSavedSprite_4 :: proc(this: i64, p_name: i64, p_factory: i64, p_standard: i64, p_profiles: i64) -> i64 {
    l_name: i64 = p_name;
    l_factory: i64 = p_factory;
    l_standard: i64 = p_standard;
    l_profiles: i64 = p_profiles;
    jfm := jr_enter();
    jbody: {
        if jr_tv(jt(jb(GDInstruction__uget_saveBindings(this) == GDInstruction__sget_NO_SAVE_BINDINGS())), jfm) {
            GDInstruction__uset_saveBindings(this, (jx(Definition__new_0()) or_break jbody));
            jr_tpop(jfm);
        }
        jm_anyType_4(GDInstruction__uget_saveBindings(this), l_name, l_factory, l_standard, l_profiles);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        { return jr_ret(this, jfm); }
    }
    return 0;
}
GDInstruction__m_storage_1 :: proc(this: i64, p_client: i64) -> i64 {
    l_client: i64 = p_client;
    jfm := jr_enter();
    jbody: {
        if jr_tv(jt(jb(jt((jx(jm_equals_1(jr_str("SaveState::CreateGameSaveStateInStorage"), GDInstruction__uget_type(this))) or_break jbody)) || jt((jx(jm_equals_1(jr_str("SaveState::RestoreGameSaveStateFromStorage"), GDInstruction__uget_type(this))) or_break jbody)))), jfm) {
            jm_run_8((jx(jgetf_saves(GDInstruction__uget_state(this))) or_break jbody), GDInstruction__uget_state(this), GDInstruction__uget_scene(this), GDInstruction__uget_game(this), GDInstruction__uget_saveBindings(this), (jx(jm_s_1(this, 1)) or_break jbody), (jx(jm_s_1(this, 2)) or_break jbody), (jx(jm_equals_1(jr_str("SaveState::CreateGameSaveStateInStorage"), GDInstruction__uget_type(this))) or_break jbody), l_client);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            { return 1; }
        }
        if jr_tv(jt((jx(jm_equals_1(jr_str("DeleteFichier"), GDInstruction__uget_type(this))) or_break jbody)), jfm) {
            jm_deleteStorage_2(GDInstruction__uget_state(this), (jx(jm_s_1(this, 0)) or_break jbody), l_client);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            { return 1; }
        }
        l_cache: i64 = jm_equals_1(GDInstruction__uget_type(this), jr_str("LoadFile"));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_record: i64 = jr_own(jm_load_3(GDInstruction__uget_state(this), (jx(jm_s_1(this, 0)) or_break jbody), l_client, l_cache)); defer jr_ldrop(&l_record);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if jr_tv(jt((jx(jm_equals_1(jr_str("GroupExists"), GDInstruction__uget_type(this))) or_break jbody)), jfm) {
            l_current: i64 = jr_own(l_record); defer jr_ldrop(&l_current);
            jr_tpop(jfm);
            l_key: i64 = jr_own(jm_s_1(this, 1)); defer jr_ldrop(&l_key);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            for jr_tv(jt(jnot((jx(jm_has_1(l_current, l_key)) or_break jbody))), jfm) {
                l_split: i64 = String__m_indexOfChar_1(l_key, 47);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                if jr_tv(jt(jb(l_split < 0)), jfm) {
                    { return 0; }
                }
                l_group: i64 = jr_own(jm_substring_2(l_key, 0, l_split)); defer jr_ldrop(&l_group);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                if jr_tv(jt(jb(jt(jnot((jx(jm_has_1(l_current, l_group)) or_break jbody))) || jt(jnot((jb(jisa(jclass((jx(jm_get_1(l_current, l_group)) or_break jbody)), jcid_JSONObject))))))), jfm) {
                    { return 0; }
                }
                jr_lset(&l_current, jm_getJSONObject_1(l_current, l_group));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                jr_lset(&l_key, jm_substring_1(l_key, ji(l_split + 1)));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
            }
            { return 1; }
        }
        if jr_tv(jt((jx(jm_equals_1(jr_str("EcrireFichierExp"), GDInstruction__uget_type(this))) or_break jbody)), jfm) {
            jm_storeValue_5(GDInstruction__uget_state(this), (jx(jm_s_1(this, 0)) or_break jbody), l_record, (jx(jm_s_1(this, 1)) or_break jbody), (jx(Double__s_valueOf_1(jm_n_1(this, 2))) or_break jbody), l_client);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            { return 1; }
        }
        if jr_tv(jt((jx(jm_equals_1(jr_str("EcrireFichierTxt"), GDInstruction__uget_type(this))) or_break jbody)), jfm) {
            l_text: i64 = jr_own(jm_p_1(this, 2)); defer jr_ldrop(&l_text);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            l_serialized: i64 = 0; defer jr_ldrop(&l_serialized);
            if jr_tv(jt(jb(jt((jb(jt((jx(jm_startsWith_1(l_text, jr_str("ToJSON("))) or_break jbody)) || jt((jx(jm_startsWith_1(l_text, jr_str("this.gdUtil.ToJSON("))) or_break jbody))))) && jt((jx(jm_endsWith_1(l_text, jr_str(")"))) or_break jbody)))), jfm) {
                l_path: i64 = jr_own(jm_structurePath_1(this, (jx(jm_substring_2(l_text, ji((jx(String__m_indexOfChar_1(l_text, 40)) or_break jbody) + 1), ji((jx(jm_length_0(l_text)) or_break jbody) - 1))) or_break jbody))); defer jr_ldrop(&l_path);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                jr_lset(&l_serialized, jm_toString_0((jx(jm_storageJson_1(this, (jx(jm_get_2(GDInstruction__uget_variables(this), (jx(jm_owner_1(this, l_path)) or_break jbody), l_path)) or_break jbody))) or_break jbody)));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
            } else {
                jr_lset(&l_serialized, jm_s_1(this, 2));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
            }
            jm_storeValue_5(GDInstruction__uget_state(this), (jx(jm_s_1(this, 0)) or_break jbody), l_record, (jx(jm_s_1(this, 1)) or_break jbody), l_serialized, l_client);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            { return 1; }
        }
        { return jr_tv(jb(jt(l_cache) || jt(jm_readNumber_2(this, l_record, (jx(jm_s_1(this, 1)) or_break jbody)))), jfm); }
    }
    return 0;
}
GDInstruction__m_storageJson_1 :: proc(this: i64, p_value: i64) -> i64 {
    l_value: i64 = p_value;
    jfm := jr_enter();
    jbody: {
        if jr_tv(jt(jb(l_value == 0)), jfm) {
            { return jr_ret(Integer__s_valueOf_1(0), jfm); }
        }
        if jr_tv(jt(jb(jisa(jclass(l_value), jcid_Map))), jfm) {
            l_fields: i64 = jr_own(JSONObject__new_0()); defer jr_ldrop(&l_fields);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            if true {
                jiterable_12 := jr_own((jx(jm_entrySet_0((l_value))) or_break jbody)); defer jr_ldrop(&jiterable_12); jr_tpop(jfm);
                jiterator_12 := jr_own(jm_iterator_0(jiterable_12)); defer jr_ldrop(&jiterator_12); jr_tpop(jfm);
                for jexc == 0 && jr_tv(jm_hasNext_0(jiterator_12), jfm) != 0 {
                    l_entry: i64 = jr_own(jm_next_0(jiterator_12)); defer jr_ldrop(&l_entry); jr_tpop(jfm);
                    if jexc != 0 { break; }
                jm_put_g_2(l_fields, (jx(jm_toString_0((jx(jm_getKey_0(l_entry)) or_break jbody))) or_break jbody), (jx(jm_storageJson_1(this, (jx(jm_getValue_0(l_entry)) or_break jbody))) or_break jbody));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                }
            }
            if jexc != 0 { return 0; }
            { return jr_ret(l_fields, jfm); }
        }
        if jr_tv(jt((jx(jm_isArray_0((jx(Object__m_getClass_0(l_value)) or_break jbody))) or_break jbody)), jfm) {
            l_items: i64 = jr_own(JSONArray__new_0()); defer jr_ldrop(&l_items);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            if true {
                l_index: i64 = 0; jr_tpop(jfm);
                jfirst_13 := true;
                for {
                    if !jfirst_13 {
                        l_index = ji(l_index + 1); jr_tpop(jfm);
                    }
                    jfirst_13 = false;
                    if !jr_tv(jt(jb(l_index < (jx(Array__s_getLength_1(l_value)) or_break jbody))), jfm) { break; }
                jm_put_f_1(l_items, (jx(jm_storageJson_1(this, (jx(Array__s_get_2(l_value, l_index)) or_break jbody))) or_break jbody));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                }
            }
            { return jr_ret(l_items, jfm); }
        }
        if jr_tv(jt(jb(jisa(jclass(l_value), jcid_GDStructure))), jfm) {
            l_fields: i64 = jr_own(JSONObject__new_0()); defer jr_ldrop(&l_fields);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            if true {
                jiterable_14 := jr_own((jx(jm_getDeclaredFields_0((jx(Object__m_getClass_0(l_value)) or_break jbody))) or_break jbody)); defer jr_ldrop(&jiterable_14); jr_tpop(jfm);
                jindex_14: i64 = 0;
                for jindex_14 < jr_alen(jiterable_14) {
                    l_field: i64 = jr_own(jr_aget(jiterable_14, jindex_14)); defer jr_ldrop(&l_field); jr_tpop(jfm);
                    jindex_14 += 1;
                l_key: i64 = jr_own(jm_getName_0(l_field)); defer jr_ldrop(&l_key);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                if jr_tv(jt(jb(jt(jb(jt(jb(jt(jnot((jx(Modifier__s_isPublic_1((jx(jm_getModifiers_0(l_field)) or_break jbody))) or_break jbody))) || jt((jx(Modifier__s_isStatic_1((jx(jm_getModifiers_0(l_field)) or_break jbody))) or_break jbody)))) || jt((jx(jm_isSynthetic_0(l_field)) or_break jbody)))) || jt((jb(jt((jx(jm_endsWith_1(l_key, jr_str("Index"))) or_break jbody)) && jt((jx(jm_has_2(GDInstruction__uget_variables(this), l_value, (jx(jm_substring_2(l_key, 0, ji((jx(jm_length_0(l_key)) or_break jbody) - 5))) or_break jbody))) or_break jbody))))))), jfm) {
                    { continue; }
                }
                if jr_tv(jt(jb(jt(jnot((jx(jm_endsWith_1(l_key, jr_str("JSONObject"))) or_break jbody))) && jt(jnot((jx(jm_endsWith_1(l_key, jr_str("JSONArray"))) or_break jbody))))), jfm) {
                    jm_put_g_2(l_fields, l_key, (jx(jm_storageJson_1(this, (jx(jm_get_1(l_field, l_value)) or_break jbody))) or_break jbody));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                }
                }
            }
            if jexc != 0 { return 0; }
            if true {
                jiterable_15 := jr_own((jx(jm_structureKeys_2(GDInstruction__uget_variables(this), l_value, jr_newArrayR(0))) or_break jbody)); defer jr_ldrop(&jiterable_15); jr_tpop(jfm);
                jindex_15: i64 = 0;
                for jindex_15 < jr_alen(jiterable_15) {
                    l_member: i64 = jr_own(jr_aget(jiterable_15, jindex_15)); defer jr_ldrop(&l_member); jr_tpop(jfm);
                    jindex_15 += 1;
                if jr_tv(jt(jnot((jx(jm_has_1(l_fields, l_member)) or_break jbody))), jfm) {
                    jm_put_g_2(l_fields, l_member, (jx(jm_storageJson_1(this, (jx(jm_get_2(GDInstruction__uget_variables(this), l_value, l_member)) or_break jbody))) or_break jbody));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                }
                }
            }
            if jexc != 0 { return 0; }
            { return jr_ret(l_fields, jfm); }
        }
        { return jr_ret(l_value, jfm); }
    }
    return 0;
}
GDInstruction__m_readNumber_2 :: proc(this: i64, p_record: i64, p_path: i64) -> i64 {
    l_record: i64 = p_record;
    l_path: i64 = p_path;
    jfm := jr_enter();
    jbody: {
        l_current: i64 = jr_own(l_record); defer jr_ldrop(&l_current);
        jr_tpop(jfm);
        l_key: i64 = jr_own(l_path); defer jr_ldrop(&l_key);
        jr_tpop(jfm);
        for jr_tv(jt(jnot((jx(jm_has_1(l_current, l_key)) or_break jbody))), jfm) {
            l_slash: i64 = String__m_indexOfChar_1(l_key, 47);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            if jr_tv(jt(jb(l_slash < 0)), jfm) {
                { return 0; }
            }
            l_segment: i64 = jr_own(jm_substring_2(l_key, 0, l_slash)); defer jr_ldrop(&l_segment);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            if jr_tv(jt(jb(jt(jnot((jx(jm_has_1(l_current, l_segment)) or_break jbody))) || jt(jnot((jb(jisa(jclass((jx(jm_get_1(l_current, l_segment)) or_break jbody)), jcid_JSONObject))))))), jfm) {
                { return 0; }
            }
            jr_lset(&l_current, jm_getJSONObject_1(l_current, l_segment));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jr_lset(&l_key, jm_substring_1(l_key, ji(l_slash + 1)));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
        if jr_tv(jt(jb(jisa(jclass((jx(jm_get_1(l_current, l_key)) or_break jbody)), jcid_JSONObject))), jfm) {
            jr_lset(&l_current, jm_getJSONObject_1(l_current, l_key));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jr_lset(&l_key, jr_str("value"));
            jr_tpop(jfm);
            if jr_tv(jt(jnot((jx(jm_has_1(l_current, l_key)) or_break jbody))), jfm) {
                { return 0; }
            }
        }
        l_value: i64 = jr_own(jm_get_1(l_current, l_key)); defer jr_ldrop(&l_value);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if jr_tv(jt(jb(jt((jx(jm_equals_1(jr_str("ReadStringFromStorage"), GDInstruction__uget_type(this))) or_break jbody)) || jt((jx(jm_equals_1(jr_str("LireFichierTxt"), GDInstruction__uget_type(this))) or_break jbody)))), jfm) {
            jm_set_3(GDInstruction__uget_variables(this), (jx(jm_owner_1(this, (jx(jm_p_1(this, 3)) or_break jbody))) or_break jbody), (jx(jm_p_1(this, 3)) or_break jbody), (jx(jm_toString_0(l_value)) or_break jbody));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            { return 1; }
        }
        if jr_tv(jt(jb(jt(jnot((jb(jisa(jclass(l_value), jcid_Number))))) && jt(jnot((jb(jisa(jclass(l_value), jcid_String))))))), jfm) {
            { return 0; }
        }
        l_number: i64 = 0;
        jtry_17: {
            l_number = (jx(Double__s_parseDouble_1((jx(jm_toString_0(l_value)) or_break jtry_17))) or_break jtry_17);
            jr_tpop(jfm);
        }
        if jexc != 0 && (jr_catch(jcid_NumberFormatException)) {
            l_invalid: i64 = jr_excTake(); defer jr_ldrop(&l_invalid); jr_tpop(jfm);
            { return 0; }
        }
        if jexc != 0 { return 0; }
        if jr_tv(jt(jb(jt((jx(Double__s_isNaN_1(l_number)) or_break jbody)) || jt((jx(Double__s_isInfinite_1(l_number)) or_break jbody)))), jfm) {
            { return 0; }
        }
        jm_set_3(GDInstruction__uget_variables(this), GDInstruction__uget_scene(this), (jx(jm_p_1(this, 3)) or_break jbody), Double__s_valueOf_1(l_number));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        { return 1; }
    }
    return 0;
}
GDInstruction__s_copyValue_1 :: proc(p_source: i64) -> i64 {
    if GDInstruction__sinit != 1 { GDInstruction__clinit(); if jexc != 0 { return 0; } }
    l_source: i64 = p_source;
    jfm := jr_enter();
    jbody: {
        if jr_tv(jt(jb(jisa(jclass(l_source), jcid_Map))), jfm) {
            l_result: i64 = jr_own(HashMap__new_0()); defer jr_ldrop(&l_result);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            l_values: i64 = jr_own(l_source); defer jr_ldrop(&l_values);
            jr_tpop(jfm);
            if true {
                jiterable_19 := jr_own((jx(jm_keySet_0(l_values)) or_break jbody)); defer jr_ldrop(&jiterable_19); jr_tpop(jfm);
                jiterator_19 := jr_own(jm_iterator_0(jiterable_19)); defer jr_ldrop(&jiterator_19); jr_tpop(jfm);
                for jexc == 0 && jr_tv(jm_hasNext_0(jiterator_19), jfm) != 0 {
                    l_key: i64 = jr_own(jm_next_0(jiterator_19)); defer jr_ldrop(&l_key); jr_tpop(jfm);
                    if jexc != 0 { break; }
                jm_put_2(l_result, (jx(jm_toString_0(l_key)) or_break jbody), (jx(GDInstruction__s_copyValue_1((jx(jm_get_1(l_values, l_key)) or_break jbody))) or_break jbody));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                }
            }
            if jexc != 0 { return 0; }
            { return jr_ret(l_result, jfm); }
        }
        if jr_tv(jt(jb(jisa(jclass(l_source), jcid_ArrayList))), jfm) {
            l_copy: i64 = jr_own(ArrayList__new_0()); defer jr_ldrop(&l_copy);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            if true {
                jiterable_20 := jr_own(l_source); defer jr_ldrop(&jiterable_20); jr_tpop(jfm);
                jiterator_20 := jr_own(jm_iterator_0(jiterable_20)); defer jr_ldrop(&jiterator_20); jr_tpop(jfm);
                for jexc == 0 && jr_tv(jm_hasNext_0(jiterator_20), jfm) != 0 {
                    l_child: i64 = jr_own(jm_next_0(jiterator_20)); defer jr_ldrop(&l_child); jr_tpop(jfm);
                    if jexc != 0 { break; }
                jm_add_1(l_copy, (jx(GDInstruction__s_copyValue_1(l_child)) or_break jbody));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                }
            }
            if jexc != 0 { return 0; }
            { return jr_ret(l_copy, jfm); }
        }
        if jr_tv(jt((jx(jm_isArray_0((jx(Object__m_getClass_0(l_source)) or_break jbody))) or_break jbody)), jfm) {
            l_length: i64 = Array__s_getLength_1(l_source);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            l_component: i64 = jr_own(jm_getComponentType_0((jx(Object__m_getClass_0(l_source)) or_break jbody))); defer jr_ldrop(&l_component);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            l_copy: i64 = jr_own(Array__s_newInstance_2(l_component, l_length)); defer jr_ldrop(&l_copy);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            if jr_tv(jt((jx(jm_isPrimitive_0(l_component)) or_break jbody)), jfm) {
                jr_arraycopy(l_source, 0, l_copy, 0, l_length);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
            } else {
                if true {
                    l_i: i64 = 0; jr_tpop(jfm);
                    jfirst_21 := true;
                    for {
                        if !jfirst_21 {
                            l_i = ji(l_i + 1); jr_tpop(jfm);
                        }
                        jfirst_21 = false;
                        if !jr_tv(jt(jb(l_i < l_length)), jfm) { break; }
                    l_child: i64 = jr_own(Array__s_get_2(l_source, l_i)); defer jr_ldrop(&l_child);
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    if jr_tv(jt(jb(l_child != 0)), jfm) {
                        Array__s_set_3(l_copy, l_i, (jx(GDInstruction__s_copyValue_1(l_child)) or_break jbody));
                        jr_tpop(jfm);
                        if jexc != 0 { return 0; }
                    }
                    }
                }
            }
            { return jr_ret(l_copy, jfm); }
        }
        { return jr_ret(l_source, jfm); }
    }
    return 0;
}
GDInstruction__m_copyToArgument_2 :: proc(this: i64, p_argument: i64, p_source: i64) -> i64 {
    l_argument: i64 = p_argument;
    l_source: i64 = p_source;
    jfm := jr_enter();
    jbody: {
        l_target: i64 = jr_own(jm_get_1(GDInstruction__uget_arguments(this), (jx(GDInstructionOperands__s_unquote_1(l_argument)) or_break jbody))); defer jr_ldrop(&l_target);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if jr_tv(jt(jb(l_target == 0)), jfm) {
            { return 0; }
        }
        l_owner: i64 = jr_own((GDInstruction__uget_scene(this) if jt((jx(jm_equals_1(GDInstruction__uget_type(this), jr_str("CopyVariableToArgument"))) or_break jbody)) else jm_owner_1(this, l_source))); defer jr_ldrop(&l_owner);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if jr_tv(jt(jnot((jx(jm_has_2(GDInstruction__uget_variables(this), l_owner, l_source)) or_break jbody))), jfm) {
            { return 0; }
        }
        l_copy: i64 = jr_own(GDInstruction__s_copyValue_1((jx(jm_get_2(GDInstruction__uget_variables(this), l_owner, l_source)) or_break jbody))); defer jr_ldrop(&l_copy);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if jr_tv(jt(jb(jisa(jclass(l_target), jcid_String))), jfm) {
            l_path: i64 = jr_own(l_target); defer jr_ldrop(&l_path);
            jr_tpop(jfm);
            jm_set_3(GDInstruction__uget_variables(this), (jx(jm_owner_1(this, l_path)) or_break jbody), l_path, l_copy);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            { return 1; }
        }
        if jr_tv(jt(jb(jt(jb(jisa(jclass(l_target), jcid_Map))) && jt(jb(jisa(jclass(l_copy), jcid_Map))))), jfm) {
            l_destination: i64 = jr_own(l_target); defer jr_ldrop(&l_destination);
            jr_tpop(jfm);
            jm_clear_0(l_destination);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jm_putAll_1(l_destination, l_copy);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            { return 1; }
        }
        if jr_tv(jt(jb(jt(jb(jisa(jclass(l_target), jcid_ArrayList))) && jt(jb(jisa(jclass(l_copy), jcid_ArrayList))))), jfm) {
            l_destination: i64 = jr_own(l_target); defer jr_ldrop(&l_destination);
            jr_tpop(jfm);
            jm_clear_0(l_destination);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jm_addAll_1(l_destination, l_copy);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            { return 1; }
        }
        if jr_tv(jt(jb(jt(jb(jt(jb((jx(Object__m_getClass_0(l_target)) or_break jbody) == (jx(Object__m_getClass_0(l_copy)) or_break jbody))) && jt((jx(jm_isArray_0((jx(Object__m_getClass_0(l_target)) or_break jbody))) or_break jbody)))) && jt(jb((jx(Array__s_getLength_1(l_target)) or_break jbody) == (jx(Array__s_getLength_1(l_copy)) or_break jbody))))), jfm) {
            jr_arraycopy(l_copy, 0, l_target, 0, (jx(Array__s_getLength_1(l_copy)) or_break jbody));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            { return 1; }
        }
        { return 0; }
    }
    return 0;
}
GDInstruction__m_adjusted_1 :: proc(this: i64, p_original: i64) -> i64 {
    l_original: i64 = p_original;
    jfm := jr_enter();
        { return jr_tv(jm_adjusted_2(this, l_original, 2), jfm); }
    return 0;
}
GDInstruction__m_adjusted_2 :: proc(this: i64, p_original: i64, p_operator: i64) -> i64 {
    l_original: i64 = p_original;
    l_operator: i64 = p_operator;
    jfm := jr_enter();
    jbody: {
        l_delta: i64 = jm_n_1(this, ji(l_operator + 1));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jsw_22: {
            jswitch_22 := jr_own((jx(jm_p_1(this, l_operator)) or_break jbody)); defer jr_ldrop(&jswitch_22); jr_tpop(jfm);
            if jr_seq(jswitch_22, jr_str("+")) {
                { return jr_tv(jd(jf(l_original) + jf(l_delta)), jfm); }
            } else if jr_seq(jswitch_22, jr_str("-")) {
                { return jr_tv(jd(jf(l_original) - jf(l_delta)), jfm); }
            } else if jr_seq(jswitch_22, jr_str("*")) {
                { return jr_tv(jd(jf(l_original) * jf(l_delta)), jfm); }
            } else if jr_seq(jswitch_22, jr_str("/")) {
                { return jr_tv((l_original if jt(jb(jf(l_delta) == jf(jd(0.0)))) else jd(jf(l_original) / jf(l_delta))), jfm); }
            } else if jr_seq(jswitch_22, jr_str("=")) {
                { return jr_tv(l_delta, jfm); }
            } else {
                jthrow(IllegalArgumentException__new_1(jr_concat(jr_str("Audio operator "), (jx(jm_p_1(this, l_operator)) or_break jbody))));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
            }
        }
    }
    return 0;
}
GDInstruction__m_adjustAudioChannel_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
    jbody: {
        l_index: i64 = jr_d2i(jm_n_1(this, 1));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_channel: i64 = jr_own(jm_get_1((((jx(jgetf_soundChannels(GDInstruction__uget_game(this))) or_break jbody) if jt(jb(jt(jb(jt((jx(jm_equals_1(jr_str("ModPlayingOffsetSoundChannel"), GDInstruction__uget_type(this))) or_break jbody)) || jt((jx(jm_equals_1(jr_str("SetSoundChannelPitch"), GDInstruction__uget_type(this))) or_break jbody)))) || jt(jm_equals_1(jr_str("SetSoundChannelVolume"), GDInstruction__uget_type(this))))) else (jx(jgetf_musicChannels(GDInstruction__uget_game(this))) or_break jbody))), Integer__s_valueOf_1(l_index))); defer jr_ldrop(&l_channel);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if jr_tv(jt(jb(l_channel == 0)), jfm) {
            { return 0; }
        }
        if jr_tv(jt(jb(jt((jx(jm_equals_1(jr_str("ModPitchMusicChannel"), GDInstruction__uget_type(this))) or_break jbody)) || jt((jx(jm_equals_1(jr_str("SetSoundChannelPitch"), GDInstruction__uget_type(this))) or_break jbody)))), jfm) {
            GDGlobals__s_applyPitch_2((jx(jgetf_player(l_channel)) or_break jbody), (jx(jm_adjusted_1(this, (jx(GDGlobals__s_pitch_1(l_channel)) or_break jbody))) or_break jbody));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        } else if jr_tv(jt((jx(jm_startsWith_1(GDInstruction__uget_type(this), jr_str("ModPlayingOffset"))) or_break jbody)), jfm) {
            l_position: i64 = jm_adjusted_1(this, jd(jf((jx(jl2d(jm_getMediaTime_0((jx(jgetf_player(l_channel)) or_break jbody)))) or_break jbody)) / jf(jd(1000000.0))));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jm_setMediaTime_1((jx(jgetf_player(l_channel)) or_break jbody), jr_d2l((jd(jf(jr_dmax(jd(0.0), l_position)) * jf(jd(1000000.0))))));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        } else {
            l_music: i64 = jr_own(l_channel); defer jr_ldrop(&l_music);
            jr_tpop(jfm);
            l_volume: i64 = jr_dmax(jd(0.0), jr_dmin(jd(100.0), jm_adjusted_1(this, jd(jf(jl2d(jgetf_volume(l_music))) + jf((jx(jgetf_volumeFraction(l_music)) or_break jbody))))));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            l_rounded: i64 = ji(Math__s_round_1(l_volume));
            jr_tpop(jfm);
            if jr_tv(jt(jb(l_rounded != (jx(jgetf_volume(l_music)) or_break jbody))), jfm) {
                jm_setVolume_1(l_music, l_rounded);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
            }
            jsetf_volume(l_music, l_rounded);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jsetf_volumeFraction(l_music, jd(jf(l_volume) - jf(jl2d(l_rounded))));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
        { return 1; }
    }
    return 0;
}
GDInstruction__m_flag_1 :: proc(this: i64, p_current: i64) -> i64 {
    l_current: i64 = p_current;
    jfm := jr_enter();
    jbody: {
        { return jr_tv((jnot(l_current) if jt((jx(jm_equals_1(jr_str("Toggle"), (jx(jm_p_1(this, 1)) or_break jbody))) or_break jbody)) else Boolean__s_parseBoolean_1((jx(jm_p_1(this, 1)) or_break jbody))), jfm); }
    }
    return 0;
}
GDInstruction__m_toggle_2 :: proc(this: i64, p_owner: i64, p_path: i64) -> i64 {
    l_owner: i64 = p_owner;
    l_path: i64 = p_path;
    jfm := jr_enter();
    jbody: {
        jm_set_3(GDInstruction__uget_variables(this), l_owner, l_path, Boolean__s_valueOf_1(jnot((jx(jm_equals_1(Boolean__sget_TRUE(), (jx(jm_get_2(GDInstruction__uget_variables(this), l_owner, l_path)) or_break jbody))) or_break jbody))));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
    }
    return 0;
}
GDInstruction__m_matches_2 :: proc(this: i64, p_left: i64, p_op: i64) -> i64 {
    l_left: i64 = p_left;
    l_op: i64 = p_op;
    jfm := jr_enter();
    jbody: {
        { return jr_tv(GDInstructionOperands__s_compare_3(l_left, (jx(jm_p_1(this, l_op)) or_break jbody), (jx(jm_n_1(this, ji(l_op + 1))) or_break jbody)), jfm); }
    }
    return 0;
}
GDInstruction__m_readStructure_2 :: proc(this: i64, p_destination: i64, p_source: i64) -> i64 {
    l_destination: i64 = p_destination;
    l_source: i64 = p_source;
    jfm := jr_enter();
    jbody: {
        if true {
            jiterable_23 := jr_own((jx(jm_keysAsArray_0(l_source)) or_break jbody)); defer jr_ldrop(&jiterable_23); jr_tpop(jfm);
            jindex_23: i64 = 0;
            for jindex_23 < jr_alen(jiterable_23) {
                l_key: i64 = jr_own(jr_aget(jiterable_23, jindex_23)); defer jr_ldrop(&l_key); jr_tpop(jfm);
                jindex_23 += 1;
            l_child: i64 = jr_own(jm_toString_0(l_key)); defer jr_ldrop(&l_child);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            l_value: i64 = jr_own(jm_get_1(l_source, l_child)); defer jr_ldrop(&l_value);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            if jr_tv(jt(jb(jt(jb(jisa(jclass(l_value), jcid_JSONObject))) && jt((jx(jm_has_2(GDInstruction__uget_variables(this), l_destination, l_child)) or_break jbody)))), jfm) {
                l_nested: i64 = jr_own(jm_get_2(GDInstruction__uget_variables(this), l_destination, l_child)); defer jr_ldrop(&l_nested);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                if jr_tv(jt(jb(jt(jb(jt(jnot((jb(jisa(jclass(l_nested), jcid_String))))) && jt(jnot((jb(jisa(jclass(l_nested), jcid_Number))))))) && jt(jnot((jb(jisa(jclass(l_nested), jcid_Boolean))))))), jfm) {
                    jm_readStructure_2(this, l_nested, l_value);
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    { continue; }
                }
            }
            jm_set_3(GDInstruction__uget_variables(this), l_destination, l_child, (jx(jm_jsonValue_1(this, l_value)) or_break jbody));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            }
        }
        if jexc != 0 { return 0; }
    }
    return 0;
}
GDInstruction__m_jsonValue_1 :: proc(this: i64, p_item: i64) -> i64 {
    l_item: i64 = p_item;
    jfm := jr_enter();
    jbody: {
        if jr_tv(jt(jb(l_item == (jx(JSONObject__sget_NULL()) or_break jbody))), jfm) {
            { return jr_ret(jr_str(""), jfm); }
        }
        if jr_tv(jt(jb(jisa(jclass(l_item), jcid_JSONObject))), jfm) {
            l_structure: i64 = jr_own(HashMap__new_0()); defer jr_ldrop(&l_structure);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jm_readStructure_2(this, l_structure, l_item);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            { return jr_ret(l_structure, jfm); }
        }
        if jr_tv(jt(jb(jisa(jclass(l_item), jcid_JSONArray))), jfm) {
            l_array: i64 = jr_own(l_item); defer jr_ldrop(&l_array);
            jr_tpop(jfm);
            l_values: i64 = jr_own(jr_newArrayR(jm_length_0(l_array))); defer jr_ldrop(&l_values);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            if true {
                l_i: i64 = 0; jr_tpop(jfm);
                jfirst_24 := true;
                for {
                    if !jfirst_24 {
                        l_i = ji(l_i + 1); jr_tpop(jfm);
                    }
                    jfirst_24 = false;
                    if !jr_tv(jt(jb(l_i < (jx(jm_length_0(l_array)) or_break jbody))), jfm) { break; }
                jr_aset(l_values, l_i, (jx(jm_jsonValue_1(this, (jx(jm_get_1(l_array, l_i)) or_break jbody))) or_break jbody));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                }
            }
            { return jr_ret(l_values, jfm); }
        }
        { return jr_ret(l_item, jfm); }
    }
    return 0;
}
GDInstruction__m_followGroup_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
    jbody: {
        jm_collect_2(this, (jx(jm_p_1(this, 1)) or_break jbody), GDInstruction__uget_selection(this));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if jr_tv(jt((jx(jm_isEmpty_0(GDInstruction__uget_selection(this))) or_break jbody)), jfm) {
            { return 0; }
        }
        l_layerName: i64 = jr_own(jgetf_gdLayerName(jgetf_gdObject(jm_get_1(GDInstruction__uget_selection(this), 0)))); defer jr_ldrop(&l_layerName);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_left: i64 = Double__sget_POSITIVE_INFINITY();
        jr_tpop(jfm);
        l_top: i64 = Double__sget_POSITIVE_INFINITY();
        jr_tpop(jfm);
        l_right: i64 = Double__sget_NEGATIVE_INFINITY();
        jr_tpop(jfm);
        l_bottom: i64 = Double__sget_NEGATIVE_INFINITY();
        jr_tpop(jfm);
        if true {
            jiterable_25 := jr_own(GDInstruction__uget_selection(this)); defer jr_ldrop(&jiterable_25); jr_tpop(jfm);
            jiterator_25 := jr_own(jm_iterator_0(jiterable_25)); defer jr_ldrop(&jiterator_25); jr_tpop(jfm);
            for jexc == 0 && jr_tv(jm_hasNext_0(jiterator_25), jfm) != 0 {
                l_layer: i64 = jr_own(jm_next_0(jiterator_25)); defer jr_ldrop(&l_layer); jr_tpop(jfm);
                if jexc != 0 { break; }
            if jr_tv(jt((jx(jm_isDestroyed_0(l_layer)) or_break jbody)), jfm) {
                { continue; }
            }
            l_anyType: i64 = jr_own(jgetf_gdObject(l_layer)); defer jr_ldrop(&l_anyType);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            l_left = jr_dmin(l_left, GDInstructionOperands__s_property_2(l_anyType, jr_str("BoundingBoxLeft")));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            l_top = jr_dmin(l_top, GDInstructionOperands__s_property_2(l_anyType, jr_str("BoundingBoxTop")));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            l_right = jr_dmax(l_right, GDInstructionOperands__s_property_2(l_anyType, jr_str("BoundingBoxRight")));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            l_bottom = jr_dmax(l_bottom, GDInstructionOperands__s_property_2(l_anyType, jr_str("BoundingBoxBottom")));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            }
        }
        if jexc != 0 { return 0; }
        if jr_tv(jt(jnot((jx(Double__s_isFinite_1(l_left)) or_break jbody))), jfm) {
            { return 0; }
        }
        l_width: i64 = jd(jf(jd(jf(l_right) - jf(l_left))) + jf(jd(jf(jd(2.0)) * jf(jm_n_1(this, 2)))));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_height: i64 = jd(jf(jd(jf(l_bottom) - jf(l_top))) + jf(jd(jf(jd(2.0)) * jf(jm_n_1(this, 3)))));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_wrapper: i64 = jm_equals_1(GDInstruction__uget_type(this), jr_str("FollowObjectsWithCamera::FollowObjectsWithCamera"));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_maximum: i64 = jm_n_1(this, (5 if jt(l_wrapper) else 4));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_speed: i64 = jm_n_1(this, (8 if jt(l_wrapper) else 5));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_ratio: i64 = (l_speed if jt(jb(jf(l_speed) > jf(jd(0.0)))) else jd(0.05));
        jr_tpop(jfm);
        l_screenWidth: i64 = jm_SceneWindowWidth_0(GDInstruction__uget_util(this));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_screenHeight: i64 = jm_SceneWindowHeight_0(GDInstruction__uget_util(this));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_targetZoom: i64 = jr_dmin((jd(1.0) if jt(jb(jf(l_maximum) == jf(jd(0.0)))) else l_maximum), jr_dmin(jd(jf(jl2d(l_screenWidth)) / jf(jr_dmax(jd(1.0), l_width))), jd(jf(jl2d(l_screenHeight)) / jf(jr_dmax(jd(1.0), l_height)))));
        jr_tpop(jfm);
        jm_set_3(GDInstruction__uget_variables(this), GDInstruction__uget_scene(this), jr_str("__FollowObjects.CameraWidth"), Double__s_valueOf_1(l_width));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_set_3(GDInstruction__uget_variables(this), GDInstruction__uget_scene(this), jr_str("__FollowObjects.CameraHeight"), Double__s_valueOf_1(l_height));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_set_3(GDInstruction__uget_variables(this), GDInstruction__uget_scene(this), jr_str("__FollowObjects.CameraZoom"), Double__s_valueOf_1(l_targetZoom));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_easeView_5(GDInstruction__uget_state(this), l_layerName, jd(jf((jd(jf(jd(jf(l_left) + jf(l_right))) - jf(jl2d(l_screenWidth))))) / jf(jd(2.0))), jd(jf((jd(jf(jd(jf(l_top) + jf(l_bottom))) - jf(jl2d(l_screenHeight))))) / jf(jd(2.0))), l_targetZoom, l_ratio);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        { return 1; }
    }
    return 0;
}
GDInstruction__m_copyView_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
    jbody: {
        l_source: i64 = jr_own(jm_s_1(this, 1)); defer jr_ldrop(&l_source);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_destination: i64 = jr_own(jm_s_1(this, 3)); defer jr_ldrop(&l_destination);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_left: i64 = (jm_cameraLeft_1(GDInstruction__uget_state(this), l_source) if jt((jx(jm_copySetting_1(this, 5)) or_break jbody)) else jm_cameraLeft_1(GDInstruction__uget_state(this), l_destination));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_top: i64 = (jm_cameraTop_1(GDInstruction__uget_state(this), l_source) if jt((jx(jm_copySetting_1(this, 6)) or_break jbody)) else jm_cameraTop_1(GDInstruction__uget_state(this), l_destination));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_centerWorldView_3(GDInstruction__uget_state(this), l_destination, l_left, l_top);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if jr_tv(jt((jx(jm_copySetting_1(this, 7)) or_break jbody)), jfm) {
            jm_setCameraZoom_2(GDInstruction__uget_state(this), l_destination, (jx(jm_cameraZoom_1(GDInstruction__uget_state(this), l_source)) or_break jbody));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
        if jr_tv(jt((jx(jm_copySetting_1(this, 8)) or_break jbody)), jfm) {
            jm_put_2(jgetf_cameraAngles(GDInstruction__uget_state(this)), l_destination, (jx(jm_getOrDefault_2((jx(jgetf_cameraAngles(GDInstruction__uget_state(this))) or_break jbody), l_source, Double__s_valueOf_1(jd(0.0)))) or_break jbody));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
        { return 1; }
    }
    return 0;
}
GDInstruction__m_copySetting_1 :: proc(this: i64, p_index: i64) -> i64 {
    l_index: i64 = p_index;
    jfm := jr_enter();
    jbody: {
        l_flag: i64 = jr_own(jm_p_1(this, l_index)); defer jr_ldrop(&l_flag);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        { return jr_tv(jb(jt(jb(jt(jb(jt((jx(jm_isEmpty_0(l_flag)) or_break jbody)) || jt((jx(jm_equalsIgnoreCase_1(jr_str("yes"), l_flag)) or_break jbody)))) || jt((jx(jm_equalsIgnoreCase_1(jr_str("true"), l_flag)) or_break jbody)))) || jt(jm_equalsIgnoreCase_1(jr_str("oui"), l_flag))), jfm); }
    }
    return 0;
}
GDInstruction__m_travel_2 :: proc(this: i64, p_index: i64, p_picked: i64) -> i64 {
    l_index: i64 = p_index;
    l_picked: i64 = p_picked;
    jfm := jr_enter();
    jbody: {
        jm_collect_2(this, (jx(jm_p_1(this, 1)) or_break jbody), GDInstruction__uget_selection(this));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if jr_tv(jt((jx(jm_isEmpty_0(GDInstruction__uget_selection(this))) or_break jbody)), jfm) {
            { return 0; }
        }
        if true {
            GDInstruction__uset_selected(this, 0); jr_tpop(jfm);
            jfirst_26 := true;
            for {
                if !jfirst_26 {
                    GDInstruction__uset_selected(this, ji(GDInstruction__uget_selected(this) + 1)); jr_tpop(jfm);
                }
                jfirst_26 = false;
                if !jr_tv(jt(jb(GDInstruction__uget_selected(this) < (jx(jm_size_0(GDInstruction__uget_selection(this))) or_break jbody))), jfm) { break; }
            l_actor: i64 = jr_own(jm_get_1(GDInstruction__uget_selection(this), GDInstruction__uget_selected(this))); defer jr_ldrop(&l_actor);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            if jr_tv(jt(jb(jt(jb(l_index >= 0)) && jt(jb(l_index != GDInstruction__uget_selected(this))))), jfm) {
                { continue; }
            }
            if jr_tv(jt(jb(jt(jb((jx(jr_alen(l_picked)) or_break jbody) > 0)) && jt(jb(l_actor != (jx(jm_sourceLayerForTravel_1(this, l_picked)) or_break jbody))))), jfm) {
                { continue; }
            }
            if jr_tv(jt(jb(jt(jb(jf((jx(jm_speed_1((jx(jgetf_paths(GDInstruction__uget_state(this))) or_break jbody), l_actor)) or_break jbody)) > jf(jd(0.0)))) || jt((jx(jm_found_1((jx(jgetf_paths(GDInstruction__uget_state(this))) or_break jbody), l_actor)) or_break jbody)))), jfm) {
                { continue; }
            }
            l_minimum: i64 = jr_d2i(jr_dabs(jm_n_1(this, 3)));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            l_maximum: i64 = jr_d2i(jr_dabs(jm_n_1(this, 4)));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            l_distance: i64 = jm_RandomInRange_2(GDInstruction__uget_util(this), (100 if jt(jb(l_minimum == 0)) else l_minimum), (200 if jt(jb(l_maximum == 0)) else l_maximum));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            l_spread: i64 = jr_d2i((jd(jf(jd(180.0)) * jf((jd(jf(jd(1.0)) - jf(jm_n_1(this, 6))))))));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            l_direction: i64 = Math__s_toRadians_1(jd(jf((jx(jm_n_1(this, 5)) or_break jbody)) + jf(jl2d(jm_RandomInRange_2(GDInstruction__uget_util(this), ji(0 - l_spread), l_spread)))));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jm_destination_3((jx(jgetf_paths(GDInstruction__uget_state(this))) or_break jbody), l_actor, ji((jx(jm_getXP_0(l_actor)) or_break jbody) + ji(Math__s_round_1(jd(jf(jl2d(l_distance)) * jf(Math__s_cos_1(l_direction)))))), ji((jx(jm_getYP_0(l_actor)) or_break jbody) + ji(Math__s_round_1(jd(jf(jl2d(l_distance)) * jf(Math__s_sin_1(l_direction)))))));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            }
        }
        { return 1; }
    }
    return 0;
}
GDInstruction__m_sourceLayerForTravel_1 :: proc(this: i64, p_picked: i64) -> i64 {
    l_picked: i64 = p_picked;
    jfm := jr_enter();
    jbody: {
        if true {
            jiterable_27 := jr_own(l_picked); defer jr_ldrop(&jiterable_27); jr_tpop(jfm);
            jindex_27: i64 = 0;
            for jindex_27 < jr_alen(jiterable_27) {
                l_layer: i64 = jr_own(jr_aget(jiterable_27, jindex_27)); defer jr_ldrop(&l_layer); jr_tpop(jfm);
                jindex_27 += 1;
            if jr_tv(jt(jb(jt(jb(l_layer != 0)) && jt((jx(jm_contains_1(GDInstruction__uget_selection(this), l_layer)) or_break jbody)))), jfm) {
                { return jr_ret(l_layer, jfm); }
            }
            }
        }
        if jexc != 0 { return 0; }
        { return jr_ret(jm_get_1(GDInstruction__uget_selection(this), GDInstruction__uget_selected(this)), jfm); }
    }
    return 0;
}
GDInstruction__m_withSceneCondition_2 :: proc(this: i64, p_node: i64, p_count: i64) -> i64 {
    l_node: i64 = p_node;
    l_count: i64 = p_count;
    jfm := jr_enter();
        jm_put_2(GDInstruction__uget_behaviorExpressions(this), GDInstruction__uget_type(this), l_node);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        GDInstruction__uset_sceneConditionArguments(this, l_count);
        jr_tpop(jfm);
        { return jr_ret(this, jfm); }
    return 0;
}
GDInstruction__m_evaluateSceneCondition_2 :: proc(this: i64, p_index: i64, p_picked: i64) -> i64 {
    l_index: i64 = p_index;
    l_picked: i64 = p_picked;
    jfm := jr_enter();
    jbody: {
        l_node: i64 = jr_own(jm_get_1(GDInstruction__uget_behaviorExpressions(this), GDInstruction__uget_type(this))); defer jr_ldrop(&l_node);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if jr_tv(jt(jb(GDInstruction__uget_sceneConditionArguments(this) == 0)), jfm) {
            jm_processExtensionParams_4(l_node, jr_newArrayR(1), jr_newArray(1), jr_newArray(1), jr_newArray(1));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            { return jr_tv(jb(GDInstruction__uget_inverted(this) != jm_equals_1(Boolean__sget_TRUE(), (jx(jm_getReturnValue_0(l_node)) or_break jbody))), jfm); }
        }
        jm_collect_2(this, (jx(jm_p_1(this, 1)) or_break jbody), GDInstruction__uget_selection(this));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if true {
            l_i: i64 = 0; jr_tpop(jfm);
            jfirst_28 := true;
            for {
                if !jfirst_28 {
                    l_i = ji(l_i + 1); jr_tpop(jfm);
                }
                jfirst_28 = false;
                if !jr_tv(jt(jb(l_i < (jx(jm_size_0(GDInstruction__uget_selection(this))) or_break jbody))), jfm) { break; }
            l_layer: i64 = jr_own(jm_get_1(GDInstruction__uget_selection(this), l_i)); defer jr_ldrop(&l_layer);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            if jr_tv(jt(jb(jt(jb(l_index >= 0)) && jt(jb(l_index != l_i)))), jfm) {
                { continue; }
            }
            if jr_tv(jt(jb(jt(jb((jx(jr_alen(l_picked)) or_break jbody) > 0)) && jt(jb((jx(jm_sourceLayer_1(this, GDInstruction__uget_selection(this))) or_break jbody) != l_layer)))), jfm) {
                { continue; }
            }
            jm_processExtensionParams_4(l_node, jr_arrayOfR([]i64{jr_str(""), l_layer}), jr_newArray(2), jr_newArray(2), jr_newArray(2));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            if jr_tv(jt((jx(jm_equals_1(Boolean__sget_TRUE(), (jx(jm_getReturnValue_0(l_node)) or_break jbody))) or_break jbody)), jfm) {
                { return jr_tv(jnot(GDInstruction__uget_inverted(this)), jfm); }
            }
            }
        }
        { return jr_tv(GDInstruction__uget_inverted(this), jfm); }
    }
    return 0;
}
GDInstruction__m_withSettingsClient_1 :: proc(this: i64, p_client: i64) -> i64 {
    l_client: i64 = p_client;
    jfm := jr_enter();
    jbody: {
        jm_bind_1((jx(jgetf_dialogs(GDInstruction__uget_state(this))) or_break jbody), l_client);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        { return jr_ret(this, jfm); }
    }
    return 0;
}
GDInstruction__m_withFloatingLabel_2 :: proc(this: i64, p_distance: i64, p_seconds: i64) -> i64 {
    l_distance: i64 = p_distance;
    l_seconds: i64 = p_seconds;
    jfm := jr_enter();
        GDInstruction__uset_noticeDistance(this, l_distance);
        jr_tpop(jfm);
        GDInstruction__uset_noticeSeconds(this, l_seconds);
        jr_tpop(jfm);
        { return jr_ret(this, jfm); }
    return 0;
}
GDInstruction__m_afterDirectoryCreation_1 :: proc(this: i64, p_result: i64) -> i64 {
    l_result: i64 = p_result;
    jfm := jr_enter();
        GDInstruction__uset_directoryResult(this, l_result);
        jr_tpop(jfm);
        { return jr_ret(this, jfm); }
    return 0;
}
GDInstruction__m_transition_1 :: proc(this: i64, p_start: i64) -> i64 {
    l_start: i64 = p_start;
    jfm := jr_enter();
    jbody: {
        jm_collect_2(this, (jx(jm_p_1(this, 0)) or_break jbody), GDInstruction__uget_selection(this));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_matched: i64 = 0;
        if true {
            jiterable_29 := jr_own(GDInstruction__uget_selection(this)); defer jr_ldrop(&jiterable_29); jr_tpop(jfm);
            jiterator_29 := jr_own(jm_iterator_0(jiterable_29)); defer jr_ldrop(&jiterator_29); jr_tpop(jfm);
            for jexc == 0 && jr_tv(jm_hasNext_0(jiterator_29), jfm) != 0 {
                l_layer: i64 = jr_own(jm_next_0(jiterator_29)); defer jr_ldrop(&l_layer); jr_tpop(jfm);
                if jexc != 0 { break; }
            if jr_tv(jt((jx(jm_isDestroyed_0(l_layer)) or_break jbody)), jfm) {
                { continue; }
            }
            if jr_tv(jt(jnot(l_start)), jfm) {
                l_matched = (l_matched | jb(jt(jb(jr_alen(jgetf_transition(l_layer)) != 0)) && jt(jm_ended_0((jx(jr_aget(jgetf_transition(l_layer), 0)) or_break jbody)))));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
            } else if jr_tv(jt(jb(jt(jb((jx(jr_alen(jgetf_transition(l_layer))) or_break jbody) == 0)) || jt((jx(jm_ended_0((jx(jr_aget(jgetf_transition(l_layer), 0)) or_break jbody))) or_break jbody)))), jfm) {
                l_color: i64 = jr_own(jm_s_1(this, 2)); defer jr_ldrop(&l_color);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                jsetf_transition(l_layer, jr_arrayOfR([]i64{(jx(GDFlashTransition__new_6(GDInstruction__uget_state(this), (0 if jt((jx(jm_isEmpty_0(l_color)) or_break jbody)) else (jx(GDRichText__s_rgb_1(l_color)) or_break jbody)), (jx(jm_n_1(this, 3)) or_break jbody), (jx(jm_s_1(this, 4)) or_break jbody), (jx(jm_s_1(this, 5)) or_break jbody), (255 if jt((jx(jm_isEmpty_0((jx(jm_p_1(this, 6)) or_break jbody))) or_break jbody)) else jr_d2i((jx(jm_n_1(this, 6)) or_break jbody))))) or_break jbody)}));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                l_matched = 1;
                jr_tpop(jfm);
            }
            }
        }
        if jexc != 0 { return 0; }
        { return jr_tv(jb(GDInstruction__uget_inverted(this) != l_matched), jfm); }
    }
    return 0;
}
GDInstruction__m_dialogueBox_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
    jbody: {
        jm_collect_2(this, (jx(jm_p_1(this, 0)) or_break jbody), GDInstruction__uget_selection(this));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_operation: i64 = jr_own(jm_substring_1(GDInstruction__uget_type(this), ji((jx(jm_lastIndexOf_1(GDInstruction__uget_type(this), jr_str("::"))) or_break jbody) + 2))); defer jr_ldrop(&l_operation);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_frame: i64 = jm_frameIndex_0(GDInstruction__uget_state(this));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_matches: i64 = 0;
        if true {
            jiterable_30 := jr_own(GDInstruction__uget_selection(this)); defer jr_ldrop(&jiterable_30); jr_tpop(jfm);
            jiterator_30 := jr_own(jm_iterator_0(jiterable_30)); defer jr_ldrop(&jiterator_30); jr_tpop(jfm);
            for jexc == 0 && jr_tv(jm_hasNext_0(jiterator_30), jfm) != 0 {
                l_layer: i64 = jr_own(jm_next_0(jiterator_30)); defer jr_ldrop(&l_layer); jr_tpop(jfm);
                if jexc != 0 { break; }
            l_box: i64 = jr_own(jgetf_dialogueBox(l_layer)); defer jr_ldrop(&l_box);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            if jr_tv(jt(jb(l_box == (jx(GDDialogueBox__sget_EMPTY()) or_break jbody))), jfm) {
                { continue; }
            }
            jm_input_2(l_box, GDInstruction__uget_state(this), l_layer);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jsw_31: {
                jswitch_31 := jr_own(l_operation); defer jr_ldrop(&jswitch_31); jr_tpop(jfm);
                if jr_seq(jswitch_31, jr_str("IsOpen")) {
                    l_matches = (l_matches | jm_isOpen_0(l_box));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    { continue; }
                } else if jr_seq(jswitch_31, jr_str("IsTyping")) {
                    l_matches = (l_matches | jm_typing_0(l_box));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    { continue; }
                } else if jr_seq(jswitch_31, jr_str("IsWaitingForChoice")) {
                    l_matches = (l_matches | jm_waiting_0(l_box));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    { continue; }
                } else if jr_seq(jswitch_31, jr_str("WasFinished")) {
                    l_matches = (l_matches | jm_finished_1(l_box, l_frame));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    { continue; }
                } else if jr_seq(jswitch_31, jr_str("HasJustAdvanced")) {
                    l_matches = (l_matches | jm_advanced_1(l_box, l_frame));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    { continue; }
                } else if jr_seq(jswitch_31, jr_str("WasTypedCharacter")) {
                    l_matches = (l_matches | jm_typed_1(l_box, l_frame));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    { continue; }
                } else if jr_seq(jswitch_31, jr_str("WasChoicePicked")) {
                    l_matches = (l_matches | jm_chose_1(l_box, l_frame));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    { continue; }
                } else if jr_seq(jswitch_31, jr_str("IsChoicePicked")) {
                    l_matches = (l_matches | jb(jt((jx(jm_chose_1(l_box, l_frame)) or_break jbody)) && jt(jm_equals_1((jx(jm_picked_1(l_box, l_frame)) or_break jbody), (jx(jm_s_1(this, 1)) or_break jbody)))));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    { continue; }
                } else if jr_seq(jswitch_31, jr_str("Open")) {
                    jm_open_1(l_box, GDInstruction__uget_state(this));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    { break jsw_31; }
                } else if jr_seq(jswitch_31, jr_str("Close")) {
                    jm_close_1(l_box, GDInstruction__uget_state(this));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    { break jsw_31; }
                } else if jr_seq(jswitch_31, jr_str("Clear")) {
                    jm_clear_0(l_box);
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    { break jsw_31; }
                } else if jr_seq(jswitch_31, jr_str("SkipTyping")) {
                    jm_skip_0(l_box);
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    { break jsw_31; }
                } else if jr_seq(jswitch_31, jr_str("Advance")) {
                    jm_advance_1(l_box, GDInstruction__uget_state(this));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    { break jsw_31; }
                } else if jr_seq(jswitch_31, jr_str("AddLine")) || jr_seq(jswitch_31, jr_str("ShowLine")) {
                    jm_addLine_5(l_box, GDInstruction__uget_state(this), (jx(jm_s_1(this, 1)) or_break jbody), (jx(jm_s_1(this, 2)) or_break jbody), (jx(jm_s_1(this, 3)) or_break jbody), (jx(jm_equals_1(l_operation, jr_str("ShowLine"))) or_break jbody));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    { break jsw_31; }
                } else if jr_seq(jswitch_31, jr_str("AddChoice")) {
                    jm_addChoice_2(l_box, (jx(jm_s_1(this, 1)) or_break jbody), (jx(jm_s_1(this, 2)) or_break jbody));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    { break jsw_31; }
                } else if jr_seq(jswitch_31, jr_str("SetTypingSpeed")) {
                    jm_setSpeed_1(l_box, (jx(jm_n_1(this, 1)) or_break jbody));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    { break jsw_31; }
                } else if jr_seq(jswitch_31, jr_str("SetShouldPauseGame")) {
                    jm_setPause_2(l_box, GDInstruction__uget_state(this), jb(jt((jx(jm_equalsIgnoreCase_1(jr_str("yes"), (jx(jm_p_1(this, 1)) or_break jbody))) or_break jbody)) || jt((jx(Boolean__s_parseBoolean_1((jx(jm_p_1(this, 1)) or_break jbody))) or_break jbody))));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    { break jsw_31; }
                } else if jr_seq(jswitch_31, jr_str("SetShouldShowPortrait")) {
                    jm_setPortrait_1(l_box, jb(jt((jx(jm_equalsIgnoreCase_1(jr_str("yes"), (jx(jm_p_1(this, 1)) or_break jbody))) or_break jbody)) || jt((jx(Boolean__s_parseBoolean_1((jx(jm_p_1(this, 1)) or_break jbody))) or_break jbody))));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    { break jsw_31; }
                } else {
                    { return 0; }
                }
            }
            l_matches = 1;
            jr_tpop(jfm);
            }
        }
        if jexc != 0 { return 0; }
        { return jr_tv(jb(GDInstruction__uget_inverted(this) != l_matches), jfm); }
    }
    return 0;
}
GDInstruction__m_withGamepadTester_5 :: proc(this: i64, p_controls: i64, p_width: i64, p_height: i64, p_sceneWidth: i64, p_sceneHeight: i64) -> i64 {
    l_controls: i64 = p_controls;
    l_width: i64 = p_width;
    l_height: i64 = p_height;
    l_sceneWidth: i64 = p_sceneWidth;
    l_sceneHeight: i64 = p_sceneHeight;
    jfm := jr_enter();
        GDInstruction__uset_testerControls(this, l_controls);
        jr_tpop(jfm);
        GDInstruction__uset_testerWidth(this, l_width);
        jr_tpop(jfm);
        GDInstruction__uset_testerHeight(this, l_height);
        jr_tpop(jfm);
        GDInstruction__uset_testerSceneWidth(this, l_sceneWidth);
        jr_tpop(jfm);
        GDInstruction__uset_testerSceneHeight(this, l_sceneHeight);
        jr_tpop(jfm);
        { return jr_ret(this, jfm); }
    return 0;
}
GDInstruction__m_weaponHud_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
    jbody: {
        jm_collect_2(this, (jx(jm_p_1(this, 0)) or_break jbody), GDInstruction__uget_selection(this));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_operation: i64 = jr_own(jm_substring_1(GDInstruction__uget_type(this), ji((jx(jm_lastIndexOf_1(GDInstruction__uget_type(this), jr_str("::"))) or_break jbody) + 2))); defer jr_ldrop(&l_operation);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_matched: i64 = 0;
        if true {
            jiterable_32 := jr_own(GDInstruction__uget_selection(this)); defer jr_ldrop(&jiterable_32); jr_tpop(jfm);
            jiterator_32 := jr_own(jm_iterator_0(jiterable_32)); defer jr_ldrop(&jiterator_32); jr_tpop(jfm);
            for jexc == 0 && jr_tv(jm_hasNext_0(jiterator_32), jfm) != 0 {
                l_layer: i64 = jr_own(jm_next_0(jiterator_32)); defer jr_ldrop(&l_layer); jr_tpop(jfm);
                if jexc != 0 { break; }
            l_hud: i64 = jr_own(jgetf_weaponHud(l_layer)); defer jr_ldrop(&l_hud);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            if jr_tv(jt(jb(l_hud == (jx(GDWeaponHud__sget_EMPTY()) or_break jbody))), jfm) {
                { continue; }
            }
            jsw_33: {
                jswitch_33 := jr_own(l_operation); defer jr_ldrop(&jswitch_33); jr_tpop(jfm);
                if jr_seq(jswitch_33, jr_str("WasWeaponChanged")) {
                    l_matched = (l_matched | jm_changed_2(l_hud, GDInstruction__uget_state(this), l_layer));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    { continue; }
                } else if jr_seq(jswitch_33, jr_str("SetSlot")) {
                    jm_setSlot_6(l_hud, jr_d2i((jx(jm_n_1(this, 1)) or_break jbody)), (jx(jm_s_1(this, 3)) or_break jbody), jr_d2i((jx(jm_n_1(this, 5)) or_break jbody)), jr_d2i((jx(jm_n_1(this, 6)) or_break jbody)), jr_d2i((jx(jm_n_1(this, 7)) or_break jbody)), jb(jt((jx(jm_equals_1(jr_str("yes"), (jx(jm_p_1(this, 8)) or_break jbody))) or_break jbody)) || jt((jx(Boolean__s_parseBoolean_1((jx(jm_p_1(this, 8)) or_break jbody))) or_break jbody))));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    { break jsw_33; }
                } else if jr_seq(jswitch_33, jr_str("SelectSlot")) {
                    jm_select_2(l_hud, jr_d2i((jx(jm_n_1(this, 1)) or_break jbody)), (jx(jm_frameIndex_0(GDInstruction__uget_state(this))) or_break jbody));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    { break jsw_33; }
                } else if jr_seq(jswitch_33, jr_str("SetAmmo")) {
                    jm_ammo_3(l_hud, jr_d2i((jx(jm_n_1(this, 1)) or_break jbody)), jr_d2i((jx(jm_n_1(this, 2)) or_break jbody)), jr_d2i((jx(jm_n_1(this, 3)) or_break jbody)));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    { break jsw_33; }
                } else if jr_seq(jswitch_33, jr_str("SetReloadTimeLeft")) {
                    jm_reload_2(l_hud, (jx(jm_n_1(this, 1)) or_break jbody), (jx(jm_n_1(this, 2)) or_break jbody));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    { break jsw_33; }
                } else if jr_seq(jswitch_33, jr_str("TriggerFireFlash")) || jr_seq(jswitch_33, jr_str("TriggerEmptyFlash")) {
                    jm_flash_2(l_hud, System__s_currentTimeMillis_0(), (jx(jm_equals_1(l_operation, jr_str("TriggerEmptyFlash"))) or_break jbody));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    { break jsw_33; }
                } else {
                    { return 0; }
                }
            }
            l_matched = 1;
            jr_tpop(jfm);
            }
        }
        if jexc != 0 { return 0; }
        { return jr_tv(jb(GDInstruction__uget_inverted(this) != l_matched), jfm); }
    }
    return 0;
}
GDInstruction__m_upgradePicker_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
    jbody: {
        jm_collect_2(this, (jx(jm_p_1(this, 0)) or_break jbody), GDInstruction__uget_selection(this));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_operation: i64 = jr_own(jm_substring_1(GDInstruction__uget_type(this), ji((jx(jm_lastIndexOf_1(GDInstruction__uget_type(this), jr_str("::"))) or_break jbody) + 2))); defer jr_ldrop(&l_operation);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_frame: i64 = jm_frameIndex_0(GDInstruction__uget_state(this));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_matches: i64 = 0;
        if true {
            jiterable_34 := jr_own(GDInstruction__uget_selection(this)); defer jr_ldrop(&jiterable_34); jr_tpop(jfm);
            jiterator_34 := jr_own(jm_iterator_0(jiterable_34)); defer jr_ldrop(&jiterator_34); jr_tpop(jfm);
            for jexc == 0 && jr_tv(jm_hasNext_0(jiterator_34), jfm) != 0 {
                l_layer: i64 = jr_own(jm_next_0(jiterator_34)); defer jr_ldrop(&l_layer); jr_tpop(jfm);
                if jexc != 0 { break; }
            l_picker: i64 = jr_own(jgetf_upgradePicker(l_layer)); defer jr_ldrop(&l_picker);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            if jr_tv(jt(jb(l_picker == (jx(GDUpgradePicker__sget_EMPTY()) or_break jbody))), jfm) {
                { continue; }
            }
            jm_input_2(l_picker, GDInstruction__uget_state(this), l_layer);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jsw_35: {
                jswitch_35 := jr_own(l_operation); defer jr_ldrop(&jswitch_35); jr_tpop(jfm);
                if jr_seq(jswitch_35, jr_str("IsOpen")) {
                    l_matches = (l_matches | jm_isOpen_0(l_picker));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    { continue; }
                } else if jr_seq(jswitch_35, jr_str("WasCardPicked")) {
                    l_matches = (l_matches | jm_wasPicked_1(l_picker, l_frame));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    { continue; }
                } else if jr_seq(jswitch_35, jr_str("IsCardPicked")) {
                    l_matches = (l_matches | jm_picked_2(l_picker, l_frame, (jx(jm_s_1(this, 1)) or_break jbody)));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    { continue; }
                } else if jr_seq(jswitch_35, jr_str("WasRerolled")) {
                    l_matches = (l_matches | jm_rerolled_1(l_picker, l_frame));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    { continue; }
                } else if jr_seq(jswitch_35, jr_str("Clear")) {
                    jm_clear_0(l_picker);
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    { break jsw_35; }
                } else if jr_seq(jswitch_35, jr_str("AddCard")) {
                    jm_add_7(l_picker, (jx(jm_s_1(this, 1)) or_break jbody), (jx(jm_s_1(this, 2)) or_break jbody), (jx(jm_s_1(this, 3)) or_break jbody), (jx(jm_s_1(this, 4)) or_break jbody), (jx(jm_s_1(this, 5)) or_break jbody), (jx(jm_s_1(this, 6)) or_break jbody), (jx(jm_s_1(this, 7)) or_break jbody));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    { break jsw_35; }
                } else if jr_seq(jswitch_35, jr_str("SetTitle")) {
                    jsetf_title(l_picker, (jx(jm_s_1(this, 1)) or_break jbody));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    { break jsw_35; }
                } else if jr_seq(jswitch_35, jr_str("SetSubtitle")) {
                    jsetf_subtitle(l_picker, (jx(jm_s_1(this, 1)) or_break jbody));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    { break jsw_35; }
                } else if jr_seq(jswitch_35, jr_str("SetRerollText")) {
                    jsetf_rerollText(l_picker, (jx(jm_s_1(this, 1)) or_break jbody));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    { break jsw_35; }
                } else if jr_seq(jswitch_35, jr_str("SetRerollCount")) {
                    jsetf_rerolls(l_picker, jr_lmax(0, jr_d2i((jx(jm_n_1(this, 1)) or_break jbody))));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    { break jsw_35; }
                } else if jr_seq(jswitch_35, jr_str("Open")) {
                    jm_open_1(l_picker, GDInstruction__uget_state(this));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    { break jsw_35; }
                } else if jr_seq(jswitch_35, jr_str("Close")) {
                    jm_close_1(l_picker, GDInstruction__uget_state(this));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    { break jsw_35; }
                } else {
                    { return 0; }
                }
            }
            l_matches = 1;
            jr_tpop(jfm);
            }
        }
        if jexc != 0 { return 0; }
        { return jr_tv(jb(GDInstruction__uget_inverted(this) != l_matches), jfm); }
    }
    return 0;
}
GDInstruction__m_inventory_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
    jbody: {
        jm_collect_2(this, (jx(jm_p_1(this, 0)) or_break jbody), GDInstruction__uget_selection(this));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_op: i64 = jr_own(jm_substring_1(GDInstruction__uget_type(this), ji((jx(jm_lastIndexOf_1(GDInstruction__uget_type(this), jr_str("::"))) or_break jbody) + 2))); defer jr_ldrop(&l_op);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_matched: i64 = 0;
        if true {
            jiterable_36 := jr_own(GDInstruction__uget_selection(this)); defer jr_ldrop(&jiterable_36); jr_tpop(jfm);
            jiterator_36 := jr_own(jm_iterator_0(jiterable_36)); defer jr_ldrop(&jiterator_36); jr_tpop(jfm);
            for jexc == 0 && jr_tv(jm_hasNext_0(jiterator_36), jfm) != 0 {
                l_layer: i64 = jr_own(jm_next_0(jiterator_36)); defer jr_ldrop(&l_layer); jr_tpop(jfm);
                if jexc != 0 { break; }
            l_shop: i64 = jr_own(jgetf_shop(l_layer)); defer jr_ldrop(&l_shop);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            if jr_tv(jt(jb(l_shop == (jx(GDShopDialog__sget_EMPTY()) or_break jbody))), jfm) {
                { continue; }
            }
            jm_input_2(l_shop, GDInstruction__uget_state(this), l_layer);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jsw_37: {
                jswitch_37 := jr_own(l_op); defer jr_ldrop(&jswitch_37); jr_tpop(jfm);
                l_source: i64 = 0; defer jr_ldrop(&l_source);
                        l_values: i64 = 0; defer jr_ldrop(&l_values);
                        l_path: i64 = 0; defer jr_ldrop(&l_path);
                        l_id: i64 = 0; defer jr_ldrop(&l_id);
                        l_item: i64 = 0; defer jr_ldrop(&l_item);
                        if jr_seq(jswitch_37, jr_str("IsOpen")) {
                    l_matched = (l_matched | jm_isVisible_0(l_layer));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    { continue; }
                } else if jr_seq(jswitch_37, jr_str("IsItemBought")) {
                    l_matched = (l_matched | jnot(jm_isEmpty_0((jx(jm_bought_0(l_shop)) or_break jbody))));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    { continue; }
                } else if jr_seq(jswitch_37, jr_str("WasItemBought")) {
                    l_matched = (l_matched | jm_equals_1((jx(jm_bought_0(l_shop)) or_break jbody), (jx(jm_s_1(this, 1)) or_break jbody)));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    { continue; }
                } else if jr_seq(jswitch_37, jr_str("IsPurchaseFailed")) {
                    l_matched = (l_matched | jnot(jm_isEmpty_0((jx(jm_failure_0(l_shop)) or_break jbody))));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    { continue; }
                } else if jr_seq(jswitch_37, jr_str("WasClosed")) {
                    l_matched = (l_matched | jm_closed_1(l_shop, (jx(jm_frameIndex_0(GDInstruction__uget_state(this))) or_break jbody)));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    { continue; }
                } else if jr_seq(jswitch_37, jr_str("IsItemLocked")) {
                    l_matched = (l_matched | jb(jt((jx(jm_known_1(l_shop, (jx(jm_s_1(this, 1)) or_break jbody))) or_break jbody)) && jt(jgetf_locked(jm_item_1(l_shop, (jx(jm_s_1(this, 1)) or_break jbody))))));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    { continue; }
                } else if jr_seq(jswitch_37, jr_str("Open")) {
                    jm_open_2(l_shop, l_layer, (jx(jm_frameIndex_0(GDInstruction__uget_state(this))) or_break jbody));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    { break jsw_37; }
                } else if jr_seq(jswitch_37, jr_str("Amount")) {
                    l_matched = (l_matched | jm_matches_2(this, (jx(jl2d(jm_amount_0(l_shop))) or_break jbody), 1));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    { continue; }
                } else if jr_seq(jswitch_37, jr_str("SetAmount")) {
                    jm_amount_1(l_shop, jr_d2i((jx(jm_adjusted_2(this, (jx(jl2d(jm_amount_0(l_shop))) or_break jbody), 1)) or_break jbody)));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    { break jsw_37; }
                } else if jr_seq(jswitch_37, jr_str("SetAmountInstantly")) {
                    jm_amount_1(l_shop, jr_d2i((jx(jm_n_1(this, 1)) or_break jbody)));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    { break jsw_37; }
                } else if jr_seq(jswitch_37, jr_str("SetMoney")) {
                    jm_money_2(l_shop, (jx(jm_s_1(this, 1)) or_break jbody), jr_d2i((jx(jm_n_1(this, 2)) or_break jbody)));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    { break jsw_37; }
                } else if jr_seq(jswitch_37, jr_str("AddItem")) {
                    jm_add_6(l_shop, (jx(jm_s_1(this, 1)) or_break jbody), (jx(jm_s_1(this, 2)) or_break jbody), (jx(jm_s_1(this, 3)) or_break jbody), jr_d2i((jx(jm_n_1(this, 4)) or_break jbody)), (jx(jm_s_1(this, 5)) or_break jbody), (jx(jm_s_1(this, 6)) or_break jbody));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    { break jsw_37; }
                } else if jr_seq(jswitch_37, jr_str("AddItemsFromVariable")) {
                    jr_lset(&l_source, jm_p_1(this, 1));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    jr_lset(&l_values, jm_get_2(GDInstruction__uget_variables(this), (jx(jm_owner_1(this, l_source)) or_break jbody), l_source));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    if true {
                        l_i: i64 = 0; jr_tpop(jfm);
                        jfirst_38 := true;
                        for {
                            if !jfirst_38 {
                                l_i = ji(l_i + 1); jr_tpop(jfm);
                            }
                            jfirst_38 = false;
                            if !jr_tv(jt((jx(jm_has_2(GDInstruction__uget_variables(this), l_values, (jx(jr_strOfLong(l_i)) or_break jbody))) or_break jbody)), jfm) { break; }
                        l_row: i64 = jr_own(jm_get_2(GDInstruction__uget_variables(this), l_values, (jx(jr_strOfLong(l_i)) or_break jbody))); defer jr_ldrop(&l_row);
                        jr_tpop(jfm);
                        if jexc != 0 { return 0; }
                        jm_add_6(l_shop, (jx(jm_toString_0((jx(jm_get_2(GDInstruction__uget_variables(this), l_row, jr_str("Id"))) or_break jbody))) or_break jbody), (jx(jm_toString_0((jx(jm_get_2(GDInstruction__uget_variables(this), l_row, jr_str("Title"))) or_break jbody))) or_break jbody), (jx(jm_toString_0((jx(jm_get_2(GDInstruction__uget_variables(this), l_row, jr_str("Description"))) or_break jbody))) or_break jbody), jr_d2i((jx(jm_numericVariable_2(this, l_row, jr_str("Price"))) or_break jbody)), (jx(jm_toString_0((jx(jm_get_2(GDInstruction__uget_variables(this), l_row, jr_str("Icon"))) or_break jbody))) or_break jbody), (jx(jm_toString_0((jx(jm_get_2(GDInstruction__uget_variables(this), l_row, jr_str("Category"))) or_break jbody))) or_break jbody));
                        jr_tpop(jfm);
                        if jexc != 0 { return 0; }
                        }
                    }
                    { break jsw_37; }
                } else if jr_seq(jswitch_37, jr_str("SaveToVariable")) || jr_seq(jswitch_37, jr_str("LoadFromVariable")) {
                    jr_lset(&l_path, jr_concat(jm_p_1(this, 1), jr_str(".ShopInventory")));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    if jr_tv(jt((jx(jm_equals_1(jr_str("SaveToVariable"), l_op)) or_break jbody)), jfm) {
                        jm_set_3(GDInstruction__uget_variables(this), (jx(jm_owner_1(this, l_path)) or_break jbody), l_path, (jx(jm_save_0(l_shop)) or_break jbody));
                        jr_tpop(jfm);
                        if jexc != 0 { return 0; }
                    } else if jr_tv(jt((jx(jm_has_2(GDInstruction__uget_variables(this), (jx(jm_owner_1(this, l_path)) or_break jbody), l_path)) or_break jbody)), jfm) {
                        jm_load_1(l_shop, (jx(jm_toString_0((jx(jm_get_2(GDInstruction__uget_variables(this), (jx(jm_owner_1(this, l_path)) or_break jbody), l_path)) or_break jbody))) or_break jbody));
                        jr_tpop(jfm);
                        if jexc != 0 { return 0; }
                    }
                    { break jsw_37; }
                } else {
                    jr_lset(&l_id, jm_s_1(this, 1));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    if jr_tv(jt(jnot((jx(jm_known_1(l_shop, l_id)) or_break jbody))), jfm) {
                        { continue; }
                    }
                    jr_lset(&l_item, jm_item_1(l_shop, l_id));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    jsw_39: {
                        jswitch_39 := jr_own(l_op); defer jr_ldrop(&jswitch_39); jr_tpop(jfm);
                        if jr_seq(jswitch_39, jr_str("SetItemMaxLevel")) {
                            jsetf_max(l_item, jr_lmax(0, jr_d2i((jx(jm_n_1(this, 2)) or_break jbody))));
                            jr_tpop(jfm);
                            if jexc != 0 { return 0; }
                            { break jsw_39; }
                        } else if jr_seq(jswitch_39, jr_str("SetItemLevel")) {
                            jsetf_level(l_item, jr_lmax(0, jr_d2i((jx(jm_n_1(this, 2)) or_break jbody))));
                            jr_tpop(jfm);
                            if jexc != 0 { return 0; }
                            { break jsw_39; }
                        } else if jr_seq(jswitch_39, jr_str("SetItemPriceMultiplier")) {
                            jsetf_multiplier(l_item, jr_dmax(jd(0.0), (jx(jm_n_1(this, 2)) or_break jbody)));
                            jr_tpop(jfm);
                            if jexc != 0 { return 0; }
                            { break jsw_39; }
                        } else if jr_seq(jswitch_39, jr_str("SetItemCurrency")) {
                            jsetf_currency(l_item, (jx(jm_s_1(this, 2)) or_break jbody));
                            jr_tpop(jfm);
                            if jexc != 0 { return 0; }
                            { break jsw_39; }
                        } else if jr_seq(jswitch_39, jr_str("SetItemCanBeEquipped")) {
                            jsetf_equip(l_item, jb(jt((jx(jm_equals_1(jr_str("yes"), (jx(jm_p_1(this, 2)) or_break jbody))) or_break jbody)) || jt((jx(Boolean__s_parseBoolean_1((jx(jm_p_1(this, 2)) or_break jbody))) or_break jbody))));
                            jr_tpop(jfm);
                            if jexc != 0 { return 0; }
                            { break jsw_39; }
                        } else if jr_seq(jswitch_39, jr_str("EquipItem")) {
                            jm_equip_1(l_shop, l_item);
                            jr_tpop(jfm);
                            if jexc != 0 { return 0; }
                            { break jsw_39; }
                        } else if jr_seq(jswitch_39, jr_str("LockItem")) {
                            jsetf_locked(l_item, jb(jt((jx(jm_equals_1(jr_str("yes"), (jx(jm_p_1(this, 2)) or_break jbody))) or_break jbody)) || jt((jx(Boolean__s_parseBoolean_1((jx(jm_p_1(this, 2)) or_break jbody))) or_break jbody))));
                            jr_tpop(jfm);
                            if jexc != 0 { return 0; }
                            jsetf_lockReason(l_item, (jx(jm_s_1(this, 3)) or_break jbody));
                            jr_tpop(jfm);
                            if jexc != 0 { return 0; }
                            { break jsw_39; }
                        } else {
                            { return 0; }
                        }
                    }
                    { break jsw_37; }
                }
            }
            l_matched = 1;
            jr_tpop(jfm);
            }
        }
        if jexc != 0 { return 0; }
        { return jr_tv(jb(GDInstruction__uget_inverted(this) != l_matched), jfm); }
    }
    return 0;
}
GDInstruction__m_dialog_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
    jbody: {
        if jr_tv(jt((jx(jm_equals_1(GDInstruction__uget_type(this), jr_str("SettingsDialog::IsToggleOn"))) or_break jbody)), jfm) {
            { return jr_tv(jb(GDInstruction__uget_inverted(this) != (jb(jf(jm_number_1((jx(jgetf_dialogs(GDInstruction__uget_state(this))) or_break jbody), (jx(jm_s_1(this, 1)) or_break jbody))) >= jf(jd(0.5))))), jfm); }
        }
        if jr_tv(jt((jx(jm_equals_1(GDInstruction__uget_type(this), jr_str("SettingsDialog::ChoiceValue"))) or_break jbody)), jfm) {
            { return jr_tv(jb(GDInstruction__uget_inverted(this) != GDInstructionOperands__s_compare_3((jx(jl2d(jm_compareTo_1((jx(jm_label_1((jx(jgetf_dialogs(GDInstruction__uget_state(this))) or_break jbody), (jx(jm_s_1(this, 3)) or_break jbody))) or_break jbody), (jx(jm_s_1(this, 2)) or_break jbody)))) or_break jbody), (jx(jm_p_1(this, 1)) or_break jbody), jd(0.0))), jfm); }
        }
        jm_collect_2(this, (jx(jm_p_1(this, 0)) or_break jbody), GDInstruction__uget_selection(this));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_operation: i64 = jr_own(jm_substring_1(GDInstruction__uget_type(this), ji((jx(jm_lastIndexOf_1(GDInstruction__uget_type(this), jr_str("::"))) or_break jbody) + 2))); defer jr_ldrop(&l_operation);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_matched: i64 = 0;
        if true {
            jiterable_40 := jr_own(GDInstruction__uget_selection(this)); defer jr_ldrop(&jiterable_40); jr_tpop(jfm);
            jiterator_40 := jr_own(jm_iterator_0(jiterable_40)); defer jr_ldrop(&jiterator_40); jr_tpop(jfm);
            for jexc == 0 && jr_tv(jm_hasNext_0(jiterator_40), jfm) != 0 {
                l_layer: i64 = jr_own(jm_next_0(jiterator_40)); defer jr_ldrop(&l_layer); jr_tpop(jfm);
                if jexc != 0 { break; }
            l_dialog: i64 = jr_own(jgetf_dialog(l_layer)); defer jr_ldrop(&l_dialog);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            if jr_tv(jt(jb(l_dialog == (jx(GDSettingsDialog__sget_EMPTY()) or_break jbody))), jfm) {
                { continue; }
            }
            jm_input_2(l_dialog, GDInstruction__uget_state(this), l_layer);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jsw_41: {
                jswitch_41 := jr_own(l_operation); defer jr_ldrop(&jswitch_41); jr_tpop(jfm);
                if jr_seq(jswitch_41, jr_str("AddSlider")) {
                    jm_slider_9(l_dialog, GDInstruction__uget_state(this), (jx(jm_s_1(this, 1)) or_break jbody), (jx(jm_s_1(this, 2)) or_break jbody), (jx(jm_n_1(this, 3)) or_break jbody), (jx(jm_n_1(this, 4)) or_break jbody), (jx(jm_n_1(this, 5)) or_break jbody), (jx(jm_n_1(this, 6)) or_break jbody), (jx(jm_s_1(this, 7)) or_break jbody), (jx(jm_s_1(this, 8)) or_break jbody));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    { break jsw_41; }
                } else if jr_seq(jswitch_41, jr_str("AddChoice")) {
                    jm_choice_6(l_dialog, GDInstruction__uget_state(this), (jx(jm_s_1(this, 1)) or_break jbody), (jx(jm_s_1(this, 2)) or_break jbody), (jx(jm_s_1(this, 3)) or_break jbody), jr_d2i((jx(jm_n_1(this, 4)) or_break jbody)), (jx(jm_s_1(this, 5)) or_break jbody));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    { break jsw_41; }
                } else if jr_seq(jswitch_41, jr_str("AddToggle")) {
                    jm_toggle_5(l_dialog, GDInstruction__uget_state(this), (jx(jm_s_1(this, 1)) or_break jbody), (jx(jm_s_1(this, 2)) or_break jbody), jb(jt((jx(jm_equalsIgnoreCase_1(jr_str("yes"), (jx(jm_p_1(this, 3)) or_break jbody))) or_break jbody)) || jt((jx(Boolean__s_parseBoolean_1((jx(jm_p_1(this, 3)) or_break jbody))) or_break jbody))), (jx(jm_s_1(this, 4)) or_break jbody));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    { break jsw_41; }
                } else if jr_seq(jswitch_41, jr_str("SetDescription")) {
                    jm_describe_2(l_dialog, (jx(jm_s_1(this, 1)) or_break jbody), (jx(jm_s_1(this, 2)) or_break jbody));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    { break jsw_41; }
                } else if jr_seq(jswitch_41, jr_str("Open")) {
                    jm_open_2(l_dialog, GDInstruction__uget_state(this), l_layer);
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    { break jsw_41; }
                } else if jr_seq(jswitch_41, jr_str("IsOpen")) {
                    l_matched = (l_matched | jm_isVisible_0(l_layer));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    { continue; }
                } else if jr_seq(jswitch_41, jr_str("WasClosed")) {
                    l_matched = (l_matched | jm_wasClosed_1(l_dialog, (jx(jm_frameIndex_0(GDInstruction__uget_state(this))) or_break jbody)));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    { continue; }
                } else if jr_seq(jswitch_41, jr_str("WasAnySettingChanged")) {
                    l_matched = (l_matched | jm_changed_1(l_dialog, (jx(jm_frameIndex_0(GDInstruction__uget_state(this))) or_break jbody)));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    { continue; }
                } else if jr_seq(jswitch_41, jr_str("IsSelectionMoved")) {
                    l_matched = (l_matched | jm_moved_1(l_dialog, (jx(jm_frameIndex_0(GDInstruction__uget_state(this))) or_break jbody)));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    { continue; }
                } else if jr_seq(jswitch_41, jr_str("IsButtonClicked")) {
                    l_matched = (l_matched | jm_clicked_1(l_dialog, (jx(jm_s_1(this, 1)) or_break jbody)));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    { continue; }
                } else {
                    { return 0; }
                }
            }
            l_matched = 1;
            jr_tpop(jfm);
            }
        }
        if jexc != 0 { return 0; }
        { return jr_tv(jb(GDInstruction__uget_inverted(this) != l_matched), jfm); }
    }
    return 0;
}
GDInstruction__m_withAbsorptionSlots_2 :: proc(this: i64, p_source: i64, p_target: i64) -> i64 {
    l_source: i64 = p_source;
    l_target: i64 = p_target;
    jfm := jr_enter();
        GDInstruction__uset_absorptionSource(this, l_source);
        jr_tpop(jfm);
        GDInstruction__uset_absorptionTarget(this, l_target);
        jr_tpop(jfm);
        { return jr_ret(this, jfm); }
    return 0;
}
GDInstruction__m_execute_2 :: proc(this: i64, p_index: i64, p_picked: i64) -> i64 {
    l_index: i64 = p_index;
    l_picked: i64 = p_picked;
    jfm := jr_enter();
    jbody: {
        GDInstruction__uset_context(this, l_picked);
        jr_tpop(jfm);
        jm_clear_0(GDInstruction__uget_selection(this));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        GDInstruction__uset_selected(this, 0);
        jr_tpop(jfm);
        if jr_tv(jt(jb(jt(jnot((jx(jm_isEmpty_0(GDInstruction__uget_directoryResult(this))) or_break jbody))) && jt(jnot((jx(jm_equals_1(GDDirectories__sget_OK(), (jx(jm_get_2(GDInstruction__uget_variables(this), GDInstruction__uget_scene(this), GDInstruction__uget_directoryResult(this))) or_break jbody))) or_break jbody))))), jfm) {
            { return 0; }
        }
        if jr_tv(jt(jb(jt(jb(jt(jb(jt((jx(jm_equals_1(GDInstruction__uget_type(this), jr_str("Absorbus::PlaceImage"))) or_break jbody)) || jt((jx(jm_equals_1(GDInstruction__uget_type(this), jr_str("Absorbus::RemoveWithImage"))) or_break jbody)))) || jt((jx(jm_equals_1(GDInstruction__uget_type(this), jr_str("Absorbus::Absorb"))) or_break jbody)))) || jt((jx(jm_equals_1(GDInstruction__uget_type(this), jr_str("Absorbus::AreGoingNearer"))) or_break jbody)))), jfm) {
            { return jr_tv(jb(GDInstruction__uget_inverted(this) != GDAbsorbus__s_execute_5(this, GDInstruction__uget_type(this), l_picked, GDInstruction__uget_absorptionSource(this), GDInstruction__uget_absorptionTarget(this))), jfm); }
        }
        if jr_tv(jt((jx(jm_startsWith_1(GDInstruction__uget_type(this), jr_str("JointConnector::"))) or_break jbody)), jfm) {
            { return jr_tv(GDJointConnector__s_execute_4(this, GDInstruction__uget_type(this), l_picked, l_index), jfm); }
        }
        if jr_tv(jt(jb(jt((jx(jm_equals_1(GDInstruction__uget_type(this), jr_str("DungeonGenerator::GenerateDungeonRooms"))) or_break jbody)) || jt((jx(jm_equals_1(GDInstruction__uget_type(this), jr_str("DungeonGenerator::GenerateDungeonCave"))) or_break jbody)))), jfm) {
            { return jr_tv(GDDungeonGenerator__s_generate_4(this, (jx(jm_endsWith_1(GDInstruction__uget_type(this), jr_str("Cave"))) or_break jbody), GDInstruction__uget_namedObjects(this), GDInstruction__uget_dungeonImages(this)), jfm); }
        }
        if jr_tv(jt((jx(jm_equals_1(GDInstruction__uget_type(this), jr_str("DungeonGenerator::IsRoomEntrance"))) or_break jbody)), jfm) {
            jm_collect_2(this, (jx(jm_p_1(this, 1)) or_break jbody), GDInstruction__uget_selection(this));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            { return jr_tv(jb(GDInstruction__uget_inverted(this) != (jb(jt(jnot((jx(jm_isEmpty_0(GDInstruction__uget_selection(this))) or_break jbody))) && jt(jb(jf(jm_numericVariable_2(this, (jx(jgetf_gdObject(jm_sourceLayer_1(this, GDInstruction__uget_selection(this)))) or_break jbody), jr_str("__DungeonGenerator.IsRoomEntrance"))) != jf(jd(0.0))))))), jfm); }
        }
        if jr_tv(jt((jx(jm_startsWith_1(GDInstruction__uget_type(this), jr_str("DialogueTree::"))) or_break jbody)), jfm) {
            { return jr_tv(jb(GDInstruction__uget_inverted(this) != jm_execute_3((jx(jgetf_dialogue(GDInstruction__uget_state(this))) or_break jbody), this, (jx(jm_substring_1(GDInstruction__uget_type(this), (jx(jm_length_0(jr_str("DialogueTree::"))) or_break jbody))) or_break jbody), (jx(jm_frameIndex_0(GDInstruction__uget_state(this))) or_break jbody))), jfm); }
        }
        if jr_tv(jt((jx(jm_startsWith_1(GDInstruction__uget_type(this), jr_str("BoidsMovement::BoidsMovement::"))) or_break jbody)), jfm) {
            l_operation: i64 = jr_own(jm_substring_1(GDInstruction__uget_type(this), ji((jx(jm_lastIndexOf_1(GDInstruction__uget_type(this), jr_str("::"))) or_break jbody) + 2))); defer jr_ldrop(&l_operation);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            if jr_tv(jt((jx(jm_equals_1(jr_str("MoveToObject"), l_operation)) or_break jbody)), jfm) {
                jm_collect_2(this, (jx(jm_p_1(this, 2)) or_break jbody), GDInstruction__uget_selection(this));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                if jr_tv(jt((jx(jm_isEmpty_0(GDInstruction__uget_selection(this))) or_break jbody)), jfm) {
                    { return 0; }
                }
                l_target: i64 = jr_own(jm_get_1(GDInstruction__uget_selection(this), 0)); defer jr_ldrop(&l_target);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                jm_collect_2(this, (jx(jm_p_1(this, 0)) or_break jbody), GDInstruction__uget_selection(this));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                l_weight: i64 = jm_n_1(this, 3);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                if true {
                    jiterable_42 := jr_own(GDInstruction__uget_selection(this)); defer jr_ldrop(&jiterable_42); jr_tpop(jfm);
                    jiterator_42 := jr_own(jm_iterator_0(jiterable_42)); defer jr_ldrop(&jiterator_42); jr_tpop(jfm);
                    for jexc == 0 && jr_tv(jm_hasNext_0(jiterator_42), jfm) != 0 {
                        l_bird: i64 = jr_own(jm_next_0(jiterator_42)); defer jr_ldrop(&l_bird); jr_tpop(jfm);
                        if jexc != 0 { break; }
                    jm_seek_3((jx(jgetf_flock(GDInstruction__uget_state(this))) or_break jbody), l_bird, l_target, l_weight);
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    }
                }
                if jexc != 0 { return 0; }
            } else if jr_tv(jt((jx(jm_equals_1(jr_str("MoveToPosition"), l_operation)) or_break jbody)), jfm) {
                l_x: i64 = jm_n_1(this, 2);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                l_y: i64 = jm_n_1(this, 3);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                l_weight: i64 = jm_n_1(this, 4);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                jm_collect_2(this, (jx(jm_p_1(this, 0)) or_break jbody), GDInstruction__uget_selection(this));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                if true {
                    jiterable_43 := jr_own(GDInstruction__uget_selection(this)); defer jr_ldrop(&jiterable_43); jr_tpop(jfm);
                    jiterator_43 := jr_own(jm_iterator_0(jiterable_43)); defer jr_ldrop(&jiterator_43); jr_tpop(jfm);
                    for jexc == 0 && jr_tv(jm_hasNext_0(jiterator_43), jfm) != 0 {
                        l_bird: i64 = jr_own(jm_next_0(jiterator_43)); defer jr_ldrop(&l_bird); jr_tpop(jfm);
                        if jexc != 0 { break; }
                    jm_seek_4((jx(jgetf_flock(GDInstruction__uget_state(this))) or_break jbody), l_bird, l_x, l_y, l_weight);
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    }
                }
                if jexc != 0 { return 0; }
            } else if jr_tv(jt((jx(jm_equals_1(jr_str("AvoidObject"), l_operation)) or_break jbody)), jfm) {
                l_radius: i64 = jm_n_1(this, 3);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                l_weight: i64 = jm_n_1(this, 4);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                l_obstacles: i64 = jr_own(ArrayList__new_0()); defer jr_ldrop(&l_obstacles);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                jm_collect_2(this, (jx(jm_p_1(this, 2)) or_break jbody), l_obstacles);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                jm_collect_2(this, (jx(jm_p_1(this, 0)) or_break jbody), GDInstruction__uget_selection(this));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                if true {
                    jiterable_44 := jr_own(GDInstruction__uget_selection(this)); defer jr_ldrop(&jiterable_44); jr_tpop(jfm);
                    jiterator_44 := jr_own(jm_iterator_0(jiterable_44)); defer jr_ldrop(&jiterator_44); jr_tpop(jfm);
                    for jexc == 0 && jr_tv(jm_hasNext_0(jiterator_44), jfm) != 0 {
                        l_bird: i64 = jr_own(jm_next_0(jiterator_44)); defer jr_ldrop(&l_bird); jr_tpop(jfm);
                        if jexc != 0 { break; }
                    if true {
                        jiterable_45 := jr_own(l_obstacles); defer jr_ldrop(&jiterable_45); jr_tpop(jfm);
                        jiterator_45 := jr_own(jm_iterator_0(jiterable_45)); defer jr_ldrop(&jiterator_45); jr_tpop(jfm);
                        for jexc == 0 && jr_tv(jm_hasNext_0(jiterator_45), jfm) != 0 {
                            l_obstacle: i64 = jr_own(jm_next_0(jiterator_45)); defer jr_ldrop(&l_obstacle); jr_tpop(jfm);
                            if jexc != 0 { break; }
                        if jr_tv(jt(jb(l_bird != l_obstacle)), jfm) {
                            jm_avoid_5(jgetf_flock(GDInstruction__uget_state(this)), l_bird, jl2d(jm_CenterX_0((jx(jgetf_gdObject(l_obstacle)) or_break jbody))), (jx(jl2d(jm_CenterY_0((jx(jgetf_gdObject(l_obstacle)) or_break jbody)))) or_break jbody), l_radius, l_weight);
                            jr_tpop(jfm);
                            if jexc != 0 { return 0; }
                        }
                        }
                    }
                    if jexc != 0 { return 0; }
                    }
                }
                if jexc != 0 { return 0; }
            } else if jr_tv(jt((jx(jm_startsWith_1(l_operation, jr_str("Set"))) or_break jbody)), jfm) {
                jm_collect_2(this, (jx(jm_p_1(this, 0)) or_break jbody), GDInstruction__uget_selection(this));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                l_key: i64 = jr_own(jm_substring_1(l_operation, 3)); defer jr_ldrop(&l_key);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                l_value: i64 = jm_n_1(this, 2);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                if true {
                    jiterable_46 := jr_own(GDInstruction__uget_selection(this)); defer jr_ldrop(&jiterable_46); jr_tpop(jfm);
                    jiterator_46 := jr_own(jm_iterator_0(jiterable_46)); defer jr_ldrop(&jiterator_46); jr_tpop(jfm);
                    for jexc == 0 && jr_tv(jm_hasNext_0(jiterator_46), jfm) != 0 {
                        l_bird: i64 = jr_own(jm_next_0(jiterator_46)); defer jr_ldrop(&l_bird); jr_tpop(jfm);
                        if jexc != 0 { break; }
                    jm_set_3((jx(jgetf_flock(GDInstruction__uget_state(this))) or_break jbody), l_bird, l_key, l_value);
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    }
                }
                if jexc != 0 { return 0; }
            }
            { return 1; }
        }
        if jr_tv(jt(jb(jt((jx(jm_equals_1(GDInstruction__uget_type(this), jr_str("GameOverDialog::GameOverDialog::SetScore"))) or_break jbody)) || jt((jx(jm_equals_1(GDInstruction__uget_type(this), jr_str("GameOverDialog::GameOverDialog::IsRetryClicked"))) or_break jbody)))), jfm) {
            jm_collect_2(this, (jx(jm_p_1(this, 0)) or_break jbody), GDInstruction__uget_selection(this));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            l_accepted: i64 = 0;
            if true {
                jiterable_47 := jr_own(GDInstruction__uget_selection(this)); defer jr_ldrop(&jiterable_47); jr_tpop(jfm);
                jiterator_47 := jr_own(jm_iterator_0(jiterable_47)); defer jr_ldrop(&jiterator_47); jr_tpop(jfm);
                for jexc == 0 && jr_tv(jm_hasNext_0(jiterator_47), jfm) != 0 {
                    l_dialogLayer: i64 = jr_own(jm_next_0(jiterator_47)); defer jr_ldrop(&l_dialogLayer); jr_tpop(jfm);
                    if jexc != 0 { break; }
                l_gameOver: i64 = jr_own(jgetf_gameOverDialog(l_dialogLayer)); defer jr_ldrop(&l_gameOver);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                if jr_tv(jt(jb(l_gameOver == (jx(GDGameOverDialog__sget_EMPTY()) or_break jbody))), jfm) {
                    { continue; }
                }
                if jr_tv(jt((jx(jm_endsWith_1(GDInstruction__uget_type(this), jr_str("::SetScore"))) or_break jbody)), jfm) {
                    jm_setScore_1(l_gameOver, jr_d2i((jx(jm_n_1(this, 1)) or_break jbody)));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    l_accepted = 1;
                    jr_tpop(jfm);
                } else {
                    l_accepted = (l_accepted | jm_retryClicked_2(l_gameOver, GDInstruction__uget_state(this), l_dialogLayer));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                }
                }
            }
            if jexc != 0 { return 0; }
            { return jr_tv(jb(GDInstruction__uget_inverted(this) != l_accepted), jfm); }
        }
        if jr_tv(jt(jb(jt((jx(jgetf_enabled(jgetf_quests(GDInstruction__uget_state(this)))) or_break jbody)) && jt((jb(jt(jb(jt(jb(jt(jb(jt(jb(jt(jb(jt((jx(jm_startsWith_1(GDInstruction__uget_type(this), jr_str("InventoryUI::"))) or_break jbody)) || jt((jx(jm_startsWith_1(GDInstruction__uget_type(this), jr_str("Objectives::"))) or_break jbody)))) || jt((jx(jm_startsWith_1(GDInstruction__uget_type(this), jr_str("ObjectiveMarker::"))) or_break jbody)))) || jt((jx(jm_startsWith_1(GDInstruction__uget_type(this), jr_str("PauseMenu::PauseDialog::"))) or_break jbody)))) || jt((jx(jm_equals_1(GDInstruction__uget_type(this), jr_str("Inventories::SetItemCount"))) or_break jbody)))) || jt((jx(jm_equals_1(GDInstruction__uget_type(this), jr_str("Inventories::SetIsItemEquipped"))) or_break jbody)))) || jt((jx(jm_equals_1(GDInstruction__uget_type(this), jr_str("Inventories::RemoveItem"))) or_break jbody))))))), jfm) {
            { return jr_tv(jb(GDInstruction__uget_inverted(this) != jm_process_2((jx(jgetf_quests(GDInstruction__uget_state(this))) or_break jbody), this, GDInstruction__uget_type(this))), jfm); }
        }
        if jr_tv(jt((jx(jm_startsWith_1(GDInstruction__uget_type(this), jr_str("CharacterSelector::CharacterSelector::"))) or_break jbody)), jfm) {
            jm_collect_2(this, (jx(jm_p_1(this, 0)) or_break jbody), GDInstruction__uget_selection(this));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            l_operation: i64 = jr_own(jm_substring_1(GDInstruction__uget_type(this), ji((jx(jm_lastIndexOf_1(GDInstruction__uget_type(this), jr_str("::"))) or_break jbody) + 2))); defer jr_ldrop(&l_operation);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            l_matched: i64 = 0;
            if true {
                jiterable_48 := jr_own(GDInstruction__uget_selection(this)); defer jr_ldrop(&jiterable_48); jr_tpop(jfm);
                jiterator_48 := jr_own(jm_iterator_0(jiterable_48)); defer jr_ldrop(&jiterator_48); jr_tpop(jfm);
                for jexc == 0 && jr_tv(jm_hasNext_0(jiterator_48), jfm) != 0 {
                    l_layer: i64 = jr_own(jm_next_0(jiterator_48)); defer jr_ldrop(&l_layer); jr_tpop(jfm);
                    if jexc != 0 { break; }
                if jr_tv(jt(jb((jx(jgetf_characterSelector(l_layer)) or_break jbody) != (jx(GDCharacterSelector__sget_EMPTY()) or_break jbody))), jfm) {
                    l_matched = (l_matched | jm_process_3((jx(jgetf_characterSelector(l_layer)) or_break jbody), this, l_layer, l_operation));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                }
                }
            }
            if jexc != 0 { return 0; }
            { return jr_tv(jb(GDInstruction__uget_inverted(this) != l_matched), jfm); }
        }
        if jr_tv(jt((jx(jm_startsWith_1(GDInstruction__uget_type(this), jr_str("WeaponHUD::WeaponHUD::"))) or_break jbody)), jfm) {
            { return jr_tv(jm_weaponHud_0(this), jfm); }
        }
        if jr_tv(jt((jx(jm_startsWith_1(GDInstruction__uget_type(this), jr_str("UpgradePicker::UpgradePicker::"))) or_break jbody)), jfm) {
            { return jr_tv(jm_upgradePicker_0(this), jfm); }
        }
        if jr_tv(jt((jx(jm_startsWith_1(GDInstruction__uget_type(this), jr_str("DialogueBox::DialogueBox::"))) or_break jbody)), jfm) {
            { return jr_tv(jm_dialogueBox_0(this), jfm); }
        }
        if jr_tv(jt((jx(jm_equals_1(GDInstruction__uget_type(this), jr_str("FlashTransitionPainter::FlashTransitionPainter::PaintEffect"))) or_break jbody)), jfm) {
            { return jr_tv(jm_transition_1(this, 1), jfm); }
        }
        if jr_tv(jt((jx(jm_equals_1(GDInstruction__uget_type(this), jr_str("FlashTransitionPainter::FlashTransitionPainter::PaintEffectIsEnd"))) or_break jbody)), jfm) {
            { return jr_tv(jm_transition_1(this, 0), jfm); }
        }
        if jr_tv(jt(jb(jt((jx(jm_startsWith_1(GDInstruction__uget_type(this), jr_str("Shop::ShopDialog::"))) or_break jbody)) || jt((jx(jm_startsWith_1(GDInstruction__uget_type(this), jr_str("Shop::CurrencyCounter::"))) or_break jbody)))), jfm) {
            { return jr_tv(jm_inventory_0(this), jfm); }
        }
        if jr_tv(jt((jx(jm_equals_1(GDInstruction__uget_type(this), jr_str("FloatingText::FloatingText::SetText"))) or_break jbody)), jfm) {
            jm_collect_2(this, (jx(jm_p_1(this, 0)) or_break jbody), GDInstruction__uget_selection(this));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            if jr_tv(jt((jx(jm_isEmpty_0(GDInstruction__uget_selection(this))) or_break jbody)), jfm) {
                { return 0; }
            }
            l_label: i64 = jr_own(jm_get_1(GDInstruction__uget_selection(this), ji((jx(jm_size_0(GDInstruction__uget_selection(this))) or_break jbody) - 1))); defer jr_ldrop(&l_label);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jsetf_floatingLabel(l_label, (jx(jm_s_1(this, 2)) or_break jbody));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jm_start_8((jx(jgetf_tweens(GDInstruction__uget_state(this))) or_break jbody), l_label, jr_str("Notice"), 0, jd(jf((jx(jl2d(jm_getYP_0(l_label))) or_break jbody)) - jf(GDInstruction__uget_noticeDistance(this))), jr_str("easeOutQuad"), (jx(jm_sceneTime_0(GDInstruction__uget_state(this))) or_break jbody), jr_d2l((jd(jf(jd(1000.0)) * jf(GDInstruction__uget_noticeSeconds(this))))), 1);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            { return 1; }
        }
        if jr_tv(jt(jb(jt((jx(jm_startsWith_1(GDInstruction__uget_type(this), jr_str("SettingsDialog::"))) or_break jbody)) || jt((jx(jm_startsWith_1(GDInstruction__uget_type(this), jr_str("PauseMenu::PauseDialog::"))) or_break jbody)))), jfm) {
            { return jr_tv(jm_dialog_0(this), jfm); }
        }
        if jr_tv(jt((jx(jm_startsWith_1(GDInstruction__uget_type(this), jr_str("TitleMenu::TitleMenu::"))) or_break jbody)), jfm) {
            l_name: i64 = jr_own(jm_p_1(this, 0)); defer jr_ldrop(&l_name);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jm_collect_2(this, l_name, GDInstruction__uget_selection(this));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            l_check: i64 = jm_endsWith_1(GDInstruction__uget_type(this), jr_str("::WasAnyButtonClicked"));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            l_clicked: i64 = 0;
            if true {
                jiterable_49 := jr_own(GDInstruction__uget_selection(this)); defer jr_ldrop(&jiterable_49); jr_tpop(jfm);
                jiterator_49 := jr_own(jm_iterator_0(jiterable_49)); defer jr_ldrop(&jiterator_49); jr_tpop(jfm);
                for jexc == 0 && jr_tv(jm_hasNext_0(jiterator_49), jfm) != 0 {
                    l_layer: i64 = jr_own(jm_next_0(jiterator_49)); defer jr_ldrop(&l_layer); jr_tpop(jfm);
                    if jexc != 0 { break; }
                l_menu: i64 = jr_own(jgetf_titleMenu(l_layer)); defer jr_ldrop(&l_menu);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                if jr_tv(jt(jb(l_menu == (jx(GDTitleMenu__sget_EMPTY()) or_break jbody))), jfm) {
                    { continue; }
                }
                if jr_tv(jt(jb(jt(l_check) && jt((jx(jm_input_2(l_menu, GDInstruction__uget_state(this), l_layer)) or_break jbody)))), jfm) {
                    jm_put_2((jx(jgetf_titleClicks(GDInstruction__uget_state(this))) or_break jbody), l_name, (jx(jm_clicked_0(l_menu)) or_break jbody));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    l_clicked = 1;
                    jr_tpop(jfm);
                } else if jr_tv(jt((jx(jm_endsWith_1(GDInstruction__uget_type(this), jr_str("::SetButtonEnabled"))) or_break jbody)), jfm) {
                    jm_enable_2(l_menu, (jx(jm_s_1(this, 1)) or_break jbody), jb(jt((jx(jm_equalsIgnoreCase_1(jr_str("yes"), (jx(jm_p_1(this, 2)) or_break jbody))) or_break jbody)) || jt((jx(jm_equalsIgnoreCase_1(jr_str("true"), (jx(jm_p_1(this, 2)) or_break jbody))) or_break jbody))));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                } else if jr_tv(jt(jb(jt((jx(jm_endsWith_1(GDInstruction__uget_type(this), jr_str("::ShowMenu"))) or_break jbody)) || jt((jx(jm_endsWith_1(GDInstruction__uget_type(this), jr_str("::HideMenu"))) or_break jbody)))), jfm) {
                    jm_show_2(l_menu, l_layer, (jx(jm_endsWith_1(GDInstruction__uget_type(this), jr_str("::ShowMenu"))) or_break jbody));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                }
                }
            }
            if jexc != 0 { return 0; }
            if jr_tv(jt(jb(jt(l_check) && jt(jnot(l_clicked)))), jfm) {
                jm_remove_1((jx(jgetf_titleClicks(GDInstruction__uget_state(this))) or_break jbody), l_name);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
            }
            { return jr_tv(jb(jt(jnot(l_check)) || jt(jb(GDInstruction__uget_inverted(this) != l_clicked))), jfm); }
        }
        if jr_tv(jt(jb((jx(jr_alen(GDInstruction__uget_choiceBounds(this))) or_break jbody) > 0)), jfm) {
            jm_collect_2(this, GDInstruction__uget_choiceName(this), GDInstruction__uget_selection(this));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            if true {
                jiterable_50 := jr_own(GDInstruction__uget_selection(this)); defer jr_ldrop(&jiterable_50); jr_tpop(jfm);
                jiterator_50 := jr_own(jm_iterator_0(jiterable_50)); defer jr_ldrop(&jiterator_50); jr_tpop(jfm);
                for jexc == 0 && jr_tv(jm_hasNext_0(jiterator_50), jfm) != 0 {
                    l_choice: i64 = jr_own(jm_next_0(jiterator_50)); defer jr_ldrop(&l_choice); jr_tpop(jfm);
                    if jexc != 0 { break; }
                if jr_tv(jt((jx(jm_choiceClicked_2(GDInstruction__uget_state(this), l_choice, GDInstruction__uget_choiceBounds(this))) or_break jbody)), jfm) {
                    { return jr_tv(jnot(GDInstruction__uget_inverted(this)), jfm); }
                }
                }
            }
            if jexc != 0 { return 0; }
            { return jr_tv(GDInstruction__uget_inverted(this), jfm); }
        }
        if jr_tv(jt(jb(jt((jx(jm_equals_1(jr_str("RTSUnitSelection::IsSelected"), GDInstruction__uget_type(this))) or_break jbody)) || jt((jx(jm_equals_1(jr_str("RTSUnitSelection::IsPreSelected"), GDInstruction__uget_type(this))) or_break jbody)))), jfm) {
            jm_collect_2(this, (jx(jm_p_1(this, 1)) or_break jbody), GDInstruction__uget_selection(this));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            l_pending: i64 = jm_endsWith_1(GDInstruction__uget_type(this), jr_str("::IsPreSelected"));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            if true {
                jiterable_51 := jr_own(l_picked); defer jr_ldrop(&jiterable_51); jr_tpop(jfm);
                jindex_51: i64 = 0;
                for jindex_51 < jr_alen(jiterable_51) {
                    l_unit: i64 = jr_own(jr_aget(jiterable_51, jindex_51)); defer jr_ldrop(&l_unit); jr_tpop(jfm);
                    jindex_51 += 1;
                if jr_tv(jt(jb(jt(jb(l_unit != 0)) && jt((jx(jm_contains_1(GDInstruction__uget_selection(this), l_unit)) or_break jbody)))), jfm) {
                    { return jr_tv(jb(GDInstruction__uget_inverted(this) != jm_contains_2((jx(jgetf_unitSelection(GDInstruction__uget_state(this))) or_break jbody), l_unit, l_pending)), jfm); }
                }
                }
            }
            if jexc != 0 { return 0; }
            if true {
                l_i: i64 = 0; jr_tpop(jfm);
                jfirst_52 := true;
                for {
                    if !jfirst_52 {
                        l_i = ji(l_i + 1); jr_tpop(jfm);
                    }
                    jfirst_52 = false;
                    if !jr_tv(jt(jb(l_i < (jx(jm_size_0(GDInstruction__uget_selection(this))) or_break jbody))), jfm) { break; }
                l_candidate: i64 = jr_own(jm_get_1(GDInstruction__uget_selection(this), l_i)); defer jr_ldrop(&l_candidate);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                if jr_tv(jt(jb(jt(jb(l_index >= 0)) && jt(jb(l_i != l_index)))), jfm) {
                    { continue; }
                }
                if jr_tv(jt(jb(GDInstruction__uget_inverted(this) != (jx(jm_contains_2((jx(jgetf_unitSelection(GDInstruction__uget_state(this))) or_break jbody), l_candidate, l_pending)) or_break jbody))), jfm) {
                    { return 1; }
                }
                }
            }
            { return 0; }
        }
        if jr_tv(jt((jx(jm_equals_1(GDInstruction__uget_type(this), jr_str("TileMapTools::TileIdAtObject"))) or_break jbody)), jfm) {
            { return jr_tv(jm_gridCell_0(this), jfm); }
        }
        if jr_tv(jt(jb(GDInstruction__uget_sceneConditionArguments(this) >= 0)), jfm) {
            { return jr_tv(jm_evaluateSceneCondition_2(this, l_index, l_picked), jfm); }
        }
        l_name: i64 = jr_own(jm_p_1(this, 0)); defer jr_ldrop(&l_name);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jsw_53: {
            jswitch_53 := jr_own(GDInstruction__uget_type(this)); defer jr_ldrop(&jswitch_53); jr_tpop(jfm);
            l_masks: i64 = 0; defer jr_ldrop(&l_masks);
                    l_painters: i64 = 0; defer jr_ldrop(&l_painters);
                    l_beforeFlag: i64 = 0; defer jr_ldrop(&l_beforeFlag);
                    l_sceneFlag: i64 = 0;
                    l_flagValue: i64 = 0; defer jr_ldrop(&l_flagValue);
                    l_actualFlag: i64 = 0;
                    l_owner: i64 = 0; defer jr_ldrop(&l_owner);
                    l_children: i64 = 0; defer jr_ldrop(&l_children);
                    l_key: i64 = 0; defer jr_ldrop(&l_key);
                    l_destination: i64 = 0; defer jr_ldrop(&l_destination);
                    l_globalFlag: i64 = 0; defer jr_ldrop(&l_globalFlag);
                    l_activeFlag: i64 = 0;
                    l_playback: i64 = 0; defer jr_ldrop(&l_playback);
                    l_music: i64 = 0; defer jr_ldrop(&l_music);
                    l_angleLayer: i64 = 0; defer jr_ldrop(&l_angleLayer);
                    l_previousAngle: i64 = 0;
                    l_angleValue: i64 = 0;
                    l_channel: i64 = 0;
                    l_soundIndex: i64 = 0;
                    l_stringField: i64 = 0; defer jr_ldrop(&l_stringField);
                    l_stringOwner: i64 = 0; defer jr_ldrop(&l_stringOwner);
                    l_currentText: i64 = 0; defer jr_ldrop(&l_currentText);
                    l_serialized: i64 = 0; defer jr_ldrop(&l_serialized);
                    l_parsed: i64 = 0; defer jr_ldrop(&l_parsed);
                    l_destinationPath: i64 = 0; defer jr_ldrop(&l_destinationPath);
                    l_destinationOwner: i64 = 0; defer jr_ldrop(&l_destinationOwner);
                    l_globalTextPath: i64 = 0; defer jr_ldrop(&l_globalTextPath);
                    l_fieldDot: i64 = 0;
                    l_rootField: i64 = 0; defer jr_ldrop(&l_rootField);
                    l_textPath: i64 = 0; defer jr_ldrop(&l_textPath);
                    l_textPrefix: i64 = 0; defer jr_ldrop(&l_textPrefix);
                    l_numericPath: i64 = 0; defer jr_ldrop(&l_numericPath);
                    l_next: i64 = 0;
                    l_accumulate: i64 = 0;
                    l_stored: i64 = 0;
                    l_prior: i64 = 0;
                    l_result: i64 = 0;
                    l_previous: i64 = 0;
                    l_operand: i64 = 0;
                    l_horizontal: i64 = 0;
                    l_touchScreenFactory: i64 = 0; defer jr_ldrop(&l_touchScreenFactory);
                    l_matchRequired: i64 = 0;
                    l_visibleOnly: i64 = 0;
                    l_joystickPressed: i64 = 0;
                    l_item: i64 = 0; defer jr_ldrop(&l_item);
                    l_itemCount: i64 = 0; defer jr_ldrop(&l_itemCount);
                    l_destinationsForDistance: i64 = 0; defer jr_ldrop(&l_destinationsForDistance);
                    l_distanceLimit: i64 = 0;
                    l_sources: i64 = 0; defer jr_ldrop(&l_sources);
                    l_linked: i64 = 0; defer jr_ldrop(&l_linked);
                    l_foundLink: i64 = 0;
                    l_linkedPartners: i64 = 0; defer jr_ldrop(&l_linkedPartners);
                    l_partners: i64 = 0; defer jr_ldrop(&l_partners);
                    l_sign: i64 = 0;
                    l_scale: i64 = 0;
                    l_layerScale: i64 = 0;
                    jfall_53 := false;
            if jfall_53 || jr_seq(jswitch_53, jr_str("ObjectSlicer::SliceObjectIntoPieces")) {
                { return jr_tv(jm_sliceObjects_1(this, l_picked), jfm); }
            jfall_53 = true; }
            if jfall_53 || jr_seq(jswitch_53, jr_str("CreateByName")) {
                if true {
                    l_requested: i64 = jr_own(jm_s_1(this, 2)); defer jr_ldrop(&l_requested);
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    if jr_tv(jt(jnot((jx(jm_containsKey_1(GDInstruction__uget_namedObjects(this), l_requested)) or_break jbody))), jfm) {
                        { return 0; }
                    }
                    l_created: i64 = jr_own(jm_create_4((jx(jm_get_1(GDInstruction__uget_namedObjects(this), l_requested)) or_break jbody), GDInstruction__uget_state(this), jr_d2i((jx(jm_n_1(this, 3)) or_break jbody)), jr_d2i((jx(jm_n_1(this, 4)) or_break jbody)), (jx(jm_s_1(this, 5)) or_break jbody))); defer jr_ldrop(&l_created);
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    jm_pick_2(this, l_picked, l_created);
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    { return 1; }
                }
            jfall_53 = true; }
            if jfall_53 || jr_seq(jswitch_53, jr_str("TileMapTools::SnapOnTile")) || jr_seq(jswitch_53, jr_str("TileMapTools::SetTileIdAtObject")) || jr_seq(jswitch_53, jr_str("TileMapTools::RemoveTileAtObject")) {
                { return jr_tv(jm_gridCell_0(this), jfm); }
            jfall_53 = true; }
            if jfall_53 || jr_seq(jswitch_53, jr_str("RTSUnitSelection::RTSUnitSelection")) {
                if true {
                    if jr_tv(jt(jb((jx(jr_alen(GDInstruction__uget_selectionBoxes(this))) or_break jbody) == 0)), jfm) {
                        { return 0; }
                    }
                    l_boxes: i64 = jr_own(jr_aget(GDInstruction__uget_selectionBoxes(this), 0)); defer jr_ldrop(&l_boxes);
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    if jr_tv(jt(jb((jx(jm_size_0((jx(jgetf_instances(l_boxes)) or_break jbody))) or_break jbody) == 0)), jfm) {
                        jm_create_4(l_boxes, GDInstruction__uget_state(this), 0, 0, (jx(jm_s_1(this, 3)) or_break jbody));
                        jr_tpop(jfm);
                        if jexc != 0 { return 0; }
                    }
                    l_painter: i64 = jr_own(jm_get_1((jx(jgetf_instances(l_boxes)) or_break jbody), 0)); defer jr_ldrop(&l_painter);
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    jsetf_zOrder((jx(jgetf_gdObject(l_painter)) or_break jbody), jr_d2i((jx(jm_n_1(this, 4)) or_break jbody)));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    jm_setPosition_3(l_painter, (jx(jm_getXP_0(l_painter)) or_break jbody), jm_getYP_0(l_painter), (jx(jgetf_zOrder(jgetf_gdObject(l_painter))) or_break jbody));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    jm_updateDepth_1(GDInstruction__uget_state(this), l_painter);
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    jm_collect_2(this, (jx(jm_p_1(this, 1)) or_break jbody), GDInstruction__uget_selection(this));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    jm_update_9((jx(jgetf_unitSelection(GDInstruction__uget_state(this))) or_break jbody), GDInstruction__uget_state(this), GDInstruction__uget_selection(this), l_painter, (jx(jm_MouseX_0(GDInstruction__uget_util(this))) or_break jbody), (jx(jm_MouseY_0(GDInstruction__uget_util(this))) or_break jbody), (jx(jm_p_1(this, 7)) or_break jbody), (jx(jm_p_1(this, 5)) or_break jbody), (jx(jm_p_1(this, 6)) or_break jbody), GDInstruction__uget_boxColor(this));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    { return 1; }
                }
            jfall_53 = true; }
            if jfall_53 || jr_seq(jswitch_53, jr_str("RoomBasedCameraMovement::ActiveRoomChanged")) {
                { return jr_tv(jb(GDInstruction__uget_inverted(this) != jgetf_changed(jgetf_roomCamera(GDInstruction__uget_state(this)))), jfm); }
            jfall_53 = true; }
            if jfall_53 || jr_seq(jswitch_53, jr_str("RoomBasedCameraMovement::IsCameraMoving")) {
                { return jr_tv(jb(GDInstruction__uget_inverted(this) != jgetf_moving(jgetf_roomCamera(GDInstruction__uget_state(this)))), jfm); }
            jfall_53 = true; }
            if jfall_53 || jr_seq(jswitch_53, jr_str("RoomBasedCameraMovement::IsCameraZooming")) {
                { return jr_tv(jb(GDInstruction__uget_inverted(this) != jgetf_zooming(jgetf_roomCamera(GDInstruction__uget_state(this)))), jfm); }
            jfall_53 = true; }
            if jfall_53 || jr_seq(jswitch_53, jr_str("RoomBasedCameraMovement::MoveCameraToActiveRoom")) {
                if true {
                    jm_collect_2(this, (jx(jm_p_1(this, 1)) or_break jbody), GDInstruction__uget_selection(this));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    l_triggers: i64 = jr_own(ArrayList__new_0()); defer jr_ldrop(&l_triggers);
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    jm_collect_2(this, (jx(jm_p_1(this, 2)) or_break jbody), l_triggers);
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    if jr_tv(jt((jx(jm_isEmpty_0(l_triggers)) or_break jbody)), jfm) {
                        { return 0; }
                    }
                    jm_follow_10((jx(jgetf_roomCamera(GDInstruction__uget_state(this))) or_break jbody), GDInstruction__uget_state(this), GDInstruction__uget_selection(this), (jx(jgetf_gdObject(jm_get_1(l_triggers, 0))) or_break jbody), (jx(jm_s_1(this, 3)) or_break jbody), (jx(jm_n_1(this, 4)) or_break jbody), (jx(jm_n_1(this, 5)) or_break jbody), (jx(jm_n_1(this, 6)) or_break jbody), (jx(jm_n_1(this, 7)) or_break jbody), (jx(jm_SceneWindowWidth_0(GDInstruction__uget_util(this))) or_break jbody), (jx(jm_SceneWindowHeight_0(GDInstruction__uget_util(this))) or_break jbody));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    { return 1; }
                }
            jfall_53 = true; }
            if jfall_53 || jr_seq(jswitch_53, jr_str("Noise::Create")) {
                jm_putIfAbsent_2((jx(jgetf_noiseFrequencies(GDInstruction__uget_state(this))) or_break jbody), (jx(jm_s_1(this, 1)) or_break jbody), Double__s_valueOf_1(jd(1.0)));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                { return 1; }
            jfall_53 = true; }
            if jfall_53 || jr_seq(jswitch_53, jr_str("Noise::SetSeed")) {
                jm_setSeed_1((jx(jgetf_noise(GDInstruction__uget_state(this))) or_break jbody), jr_d2i((jx(jm_n_1(this, 1)) or_break jbody)));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                { return 1; }
            jfall_53 = true; }
            if jfall_53 || jr_seq(jswitch_53, jr_str("Noise::SetFrequency")) {
                jm_put_2((jx(jgetf_noiseFrequencies(GDInstruction__uget_state(this))) or_break jbody), (jx(jm_s_1(this, 2)) or_break jbody), (jx(Double__s_valueOf_1(jm_n_1(this, 1))) or_break jbody));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                { return 1; }
            jfall_53 = true; }
            if jfall_53 || jr_seq(jswitch_53, jr_str("Noise::SetOctaves")) {
                jm_put_2((jx(jgetf_noiseOctaves(GDInstruction__uget_state(this))) or_break jbody), (jx(jm_s_1(this, 2)) or_break jbody), Integer__s_valueOf_1(jr_lmax(1, jr_d2i((jx(jm_n_1(this, 1)) or_break jbody)))));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                { return 1; }
            jfall_53 = true; }
            if jfall_53 || jr_seq(jswitch_53, jr_str("Noise::SetPersistence")) {
                jm_put_2((jx(jgetf_noisePersistence(GDInstruction__uget_state(this))) or_break jbody), (jx(jm_s_1(this, 2)) or_break jbody), (jx(Double__s_valueOf_1(jm_n_1(this, 1))) or_break jbody));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                { return 1; }
            jfall_53 = true; }
            if jfall_53 || jr_seq(jswitch_53, jr_str("Noise::SetLacunarity")) {
                jm_put_2((jx(jgetf_noiseLacunarity(GDInstruction__uget_state(this))) or_break jbody), (jx(jm_s_1(this, 2)) or_break jbody), (jx(Double__s_valueOf_1(jm_n_1(this, 1))) or_break jbody));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                { return 1; }
            jfall_53 = true; }
            if jfall_53 || jr_seq(jswitch_53, jr_str("Checkpoints::SaveCheckpoint")) || jr_seq(jswitch_53, jr_str("Checkpoints::CheckpointExist")) || jr_seq(jswitch_53, jr_str("Checkpoints::LoadCheckpoint")) {
                if true {
                    jm_collect_2(this, (jx(jm_p_1(this, 1)) or_break jbody), GDInstruction__uget_selection(this));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    l_save: i64 = jm_endsWith_1(GDInstruction__uget_type(this), jr_str("::SaveCheckpoint"));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    l_exists: i64 = jm_endsWith_1(GDInstruction__uget_type(this), jr_str("::CheckpointExist"));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    if jr_tv(jt((jx(jm_isEmpty_0(GDInstruction__uget_selection(this))) or_break jbody)), jfm) {
                        { return jr_tv(jb(jt(l_exists) && jt(GDInstruction__uget_inverted(this))), jfm); }
                    }
                    l_key: i64 = jr_own(jm_s_1(this, (4 if jt(l_save) else (2 if jt(l_exists) else 3)))); defer jr_ldrop(&l_key);
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    l_horizontal: i64 = jr_own(jr_concat(jr_str("__Checkpoints.Position.X"), l_key)); defer jr_ldrop(&l_horizontal);
                    jr_tpop(jfm);
                    l_vertical: i64 = jr_own(jr_concat(jr_str("__Checkpoints.Position.Y"), l_key)); defer jr_ldrop(&l_vertical);
                    jr_tpop(jfm);
                    if jr_tv(jt(l_save), jfm) {
                        l_x: i64 = jm_n_1(this, 2);
                        jr_tpop(jfm);
                        if jexc != 0 { return 0; }
                        l_y: i64 = jm_n_1(this, 3);
                        jr_tpop(jfm);
                        if jexc != 0 { return 0; }
                        l_selectedOwner: i64 = 0;
                        if true {
                            jiterable_54 := jr_own(GDInstruction__uget_context(this)); defer jr_ldrop(&jiterable_54); jr_tpop(jfm);
                            jindex_54: i64 = 0;
                            for jindex_54 < jr_alen(jiterable_54) {
                                l_candidate: i64 = jr_own(jr_aget(jiterable_54, jindex_54)); defer jr_ldrop(&l_candidate); jr_tpop(jfm);
                                jindex_54 += 1;
                            if jr_tv(jt((jx(jm_contains_1(GDInstruction__uget_selection(this), l_candidate)) or_break jbody)), jfm) {
                                l_selectedOwner = 1;
                                jr_tpop(jfm);
                                { break; }
                            }
                            }
                        }
                        if jexc != 0 { return 0; }
                        if true {
                            jiterable_55 := jr_own(GDInstruction__uget_selection(this)); defer jr_ldrop(&jiterable_55); jr_tpop(jfm);
                            jiterator_55 := jr_own(jm_iterator_0(jiterable_55)); defer jr_ldrop(&jiterator_55); jr_tpop(jfm);
                            for jexc == 0 && jr_tv(jm_hasNext_0(jiterator_55), jfm) != 0 {
                                l_owner: i64 = jr_own(jm_next_0(jiterator_55)); defer jr_ldrop(&l_owner); jr_tpop(jfm);
                                if jexc != 0 { break; }
                            if jr_tv(jt(jb(jt(l_selectedOwner) && jt(jb(l_owner != (jx(jm_sourceLayer_1(this, GDInstruction__uget_selection(this))) or_break jbody))))), jfm) {
                                { continue; }
                            }
                            jm_set_3(GDInstruction__uget_variables(this), (jx(jgetf_gdObject(l_owner)) or_break jbody), l_horizontal, Double__s_valueOf_1(l_x));
                            jr_tpop(jfm);
                            if jexc != 0 { return 0; }
                            jm_set_3(GDInstruction__uget_variables(this), (jx(jgetf_gdObject(l_owner)) or_break jbody), l_vertical, Double__s_valueOf_1(l_y));
                            jr_tpop(jfm);
                            if jexc != 0 { return 0; }
                            }
                        }
                        if jexc != 0 { return 0; }
                        { return 1; }
                    }
                    l_owner: i64 = jr_own(jgetf_gdObject(jm_sourceLayer_1(this, GDInstruction__uget_selection(this)))); defer jr_ldrop(&l_owner);
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    l_present: i64 = jb(jt((jx(jm_has_2(GDInstruction__uget_variables(this), l_owner, l_horizontal)) or_break jbody)) && jt(jm_has_2(GDInstruction__uget_variables(this), l_owner, l_vertical)));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    if jr_tv(jt(l_exists), jfm) {
                        { return jr_tv(jb(GDInstruction__uget_inverted(this) != l_present), jfm); }
                    }
                    if jr_tv(jt(jb(jt(jnot(l_present)) && jt((jb(jt((jx(jm_equalsIgnoreCase_1(jr_str("yes"), (jx(jm_p_1(this, 4)) or_break jbody))) or_break jbody)) || jt((jx(jm_equalsIgnoreCase_1(jr_str("true"), (jx(jm_p_1(this, 4)) or_break jbody))) or_break jbody))))))), jfm) {
                        { return 1; }
                    }
                    l_x: i64 = (jr_d2i(jm_numericVariable_2(this, l_owner, l_horizontal)) if jt(l_present) else 0);
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    l_y: i64 = (jr_d2i(jm_numericVariable_2(this, l_owner, l_vertical)) if jt(l_present) else 0);
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    l_targets: i64 = jr_own(ArrayList__new_0()); defer jr_ldrop(&l_targets);
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    jm_collect_2(this, (jx(jm_p_1(this, 2)) or_break jbody), l_targets);
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    if true {
                        jiterable_56 := jr_own(l_targets); defer jr_ldrop(&jiterable_56); jr_tpop(jfm);
                        jiterator_56 := jr_own(jm_iterator_0(jiterable_56)); defer jr_ldrop(&jiterator_56); jr_tpop(jfm);
                        for jexc == 0 && jr_tv(jm_hasNext_0(jiterator_56), jfm) != 0 {
                            l_target: i64 = jr_own(jm_next_0(jiterator_56)); defer jr_ldrop(&l_target); jr_tpop(jfm);
                            if jexc != 0 { break; }
                        jm_setPosition_3(l_target, l_x, l_y, (jx(jm_getZP_0(l_target)) or_break jbody));
                        jr_tpop(jfm);
                        if jexc != 0 { return 0; }
                        jm_updateGDObject_1(l_target, 0);
                        jr_tpop(jfm);
                        if jexc != 0 { return 0; }
                        }
                    }
                    if jexc != 0 { return 0; }
                    { return 1; }
                }
            jfall_53 = true; }
            if jfall_53 || jr_seq(jswitch_53, jr_str("CreateMultipleCopiesOfObject::CreateMultipleCopiesOfObject")) {
                if true {
                    l_copies: i64 = jr_own(jm_get_1(GDInstruction__uget_namedObjects(this), (jx(jm_p_1(this, 1)) or_break jbody))); defer jr_ldrop(&l_copies);
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    if jr_tv(jt(jb(l_copies == 0)), jfm) {
                        { return 0; }
                    }
                    jm_createGrid_10(l_copies, GDInstruction__uget_state(this), jr_d2i((jx(jm_n_1(this, 2)) or_break jbody)), jr_d2i((jx(jm_n_1(this, 3)) or_break jbody)), (jx(jm_n_1(this, 4)) or_break jbody), (jx(jm_n_1(this, 5)) or_break jbody), (jx(jm_n_1(this, 6)) or_break jbody), (jx(jm_n_1(this, 7)) or_break jbody), (jx(jm_s_1(this, 8)) or_break jbody), (jx(jm_s_1(this, 9)) or_break jbody), jr_d2i((jx(jm_n_1(this, 10)) or_break jbody)));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    { return 1; }
                }
            jfall_53 = true; }
            if jfall_53 || jr_seq(jswitch_53, jr_str("RectangularFloodFill::RectangularFloodFill")) {
                if true {
                    if jr_tv(jt(jb((jx(jr_alen(GDInstruction__uget_floodTiles(this))) or_break jbody) == 0)), jfm) {
                        { return 0; }
                    }
                    jm_collect_2(this, (jx(jm_p_1(this, 1)) or_break jbody), GDInstruction__uget_selection(this));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    if true {
                        jiterable_57 := jr_own(GDInstruction__uget_selection(this)); defer jr_ldrop(&jiterable_57); jr_tpop(jfm);
                        jiterator_57 := jr_own(jm_iterator_0(jiterable_57)); defer jr_ldrop(&jiterator_57); jr_tpop(jfm);
                        for jexc == 0 && jr_tv(jm_hasNext_0(jiterator_57), jfm) != 0 {
                            l_rectangle: i64 = jr_own(jm_next_0(jiterator_57)); defer jr_ldrop(&l_rectangle); jr_tpop(jfm);
                            if jexc != 0 { break; }
                        jm_fill_6(jr_aget(GDInstruction__uget_floodTiles(this), 0), GDInstruction__uget_state(this), (jx(jgetf_gdObject(l_rectangle)) or_break jbody), (jx(jm_n_1(this, 3)) or_break jbody), (jx(jm_n_1(this, 4)) or_break jbody), (jx(jm_s_1(this, 5)) or_break jbody), jr_d2i((jx(jm_n_1(this, 6)) or_break jbody)));
                        jr_tpop(jfm);
                        if jexc != 0 { return 0; }
                        }
                    }
                    if jexc != 0 { return 0; }
                    { return 1; }
                }
            jfall_53 = true; }
            if jfall_53 || jr_seq(jswitch_53, jr_str("ChatBubble::ChatBubble::DrawChatBubble")) || jr_seq(jswitch_53, jr_str("ChatBubble::ChatBubble::DrawChatBubbleWithNameTag")) {
                jm_collect_2(this, l_name, GDInstruction__uget_selection(this));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                if jr_tv(jt(jb(jt((jx(jm_isEmpty_0(GDInstruction__uget_selection(this))) or_break jbody)) || jt(jb(GDInstruction__uget_bubble(this) == (jx(GDChatBubble__sget_NONE()) or_break jbody))))), jfm) {
                    { return 0; }
                }
                jm_update_4(GDInstruction__uget_bubble(this), jr_d2i((jx(jm_n_1(this, 2)) or_break jbody)), jr_d2i((jx(jm_n_1(this, 3)) or_break jbody)), (jx(jm_bubbleString_1(this, 0)) or_break jbody), (jx(jm_bubbleString_1(this, 1)) or_break jbody));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                { return 1; }
            jfall_53 = true; }
            if jfall_53 || jr_seq(jswitch_53, jr_str("SpriteMasking::Mask")) {
                jr_lset(&l_masks, ArrayList__new_0());
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                jm_collect_2(this, (jx(jm_p_1(this, 2)) or_break jbody), l_masks);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                if jr_tv(jt((jx(jm_isEmpty_0(l_masks)) or_break jbody)), jfm) {
                    { return 0; }
                }
                jm_collect_2(this, (jx(jm_p_1(this, 1)) or_break jbody), GDInstruction__uget_selection(this));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                if true {
                    jiterable_58 := jr_own(GDInstruction__uget_selection(this)); defer jr_ldrop(&jiterable_58); jr_tpop(jfm);
                    jiterator_58 := jr_own(jm_iterator_0(jiterable_58)); defer jr_ldrop(&jiterator_58); jr_tpop(jfm);
                    for jexc == 0 && jr_tv(jm_hasNext_0(jiterator_58), jfm) != 0 {
                        l_masked: i64 = jr_own(jm_next_0(jiterator_58)); defer jr_ldrop(&l_masked); jr_tpop(jfm);
                        if jexc != 0 { break; }
                    jm_clipToSprite_3(l_masked, (jx(jm_get_1(l_masks, 0)) or_break jbody), GDInstruction__uget_maskAnchorX(this), GDInstruction__uget_maskAnchorY(this));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    }
                }
                if jexc != 0 { return 0; }
                { return jr_tv(jnot(jm_isEmpty_0(GDInstruction__uget_selection(this))), jfm); }
            jfall_53 = true; }
            if jfall_53 || jr_seq(jswitch_53, jr_str("SpriteMasking::MaskWithShapePainter")) {
                jr_lset(&l_painters, ArrayList__new_0());
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                jm_collect_2(this, (jx(jm_p_1(this, 2)) or_break jbody), l_painters);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                if jr_tv(jt((jx(jm_isEmpty_0(l_painters)) or_break jbody)), jfm) {
                    { return 0; }
                }
                jm_collect_2(this, (jx(jm_p_1(this, 1)) or_break jbody), GDInstruction__uget_selection(this));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                if true {
                    jiterable_59 := jr_own(GDInstruction__uget_selection(this)); defer jr_ldrop(&jiterable_59); jr_tpop(jfm);
                    jiterator_59 := jr_own(jm_iterator_0(jiterable_59)); defer jr_ldrop(&jiterator_59); jr_tpop(jfm);
                    for jexc == 0 && jr_tv(jm_hasNext_0(jiterator_59), jfm) != 0 {
                        l_masked: i64 = jr_own(jm_next_0(jiterator_59)); defer jr_ldrop(&l_masked); jr_tpop(jfm);
                        if jexc != 0 { break; }
                    jsetf_fieldMask(l_masked, (jx(jgetf_field(jm_get_1(l_painters, 0))) or_break jbody));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    }
                }
                if jexc != 0 { return 0; }
                { return jr_tv(jnot(jm_isEmpty_0(GDInstruction__uget_selection(this))), jfm); }
            jfall_53 = true; }
            if jfall_53 || jr_seq(jswitch_53, jr_str("CurvedMovement::CreatePathFromSvg")) {
                jm_create_2((jx(jgetf_curves(GDInstruction__uget_state(this))) or_break jbody), (jx(jm_s_1(this, 1)) or_break jbody), (jx(jm_s_1(this, 2)) or_break jbody));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                { return 1; }
            jfall_53 = true; }
            if jfall_53 || jr_seq(jswitch_53, jr_str("CurvedMovement::ScalePath")) {
                jm_scale_3((jx(jgetf_curves(GDInstruction__uget_state(this))) or_break jbody), (jx(jm_s_1(this, 1)) or_break jbody), (jx(jm_n_1(this, 2)) or_break jbody), (jx(jm_n_1(this, 3)) or_break jbody));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                { return 1; }
            jfall_53 = true; }
            if jfall_53 || jr_seq(jswitch_53, jr_str("SetSceneVariableAsBoolean")) {
                jr_lset(&l_beforeFlag, (jm_get_2(GDInstruction__uget_variables(this), GDInstruction__uget_scene(this), l_name) if jt((jx(jm_has_2(GDInstruction__uget_variables(this), GDInstruction__uget_scene(this), l_name)) or_break jbody)) else 0));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                l_sceneFlag = jm_flag_1(this, (jb(jf((jx(jm_doubleValue_0((l_beforeFlag))) or_break jbody)) != jf(jd(0.0))) if jt(jb(jisa(jclass(l_beforeFlag), jcid_Number))) else (jx(jm_equals_1(Boolean__sget_TRUE(), l_beforeFlag)) or_break jbody)));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                if jr_tv(jt(jb(jisa(jclass(l_beforeFlag), jcid_Number))), jfm) {
                    jm_set_3(GDInstruction__uget_variables(this), GDInstruction__uget_scene(this), l_name, Integer__s_valueOf_1((1 if jt(l_sceneFlag) else 0)));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                } else {
                    jm_set_3(GDInstruction__uget_variables(this), GDInstruction__uget_scene(this), l_name, Boolean__s_valueOf_1(l_sceneFlag));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                }
                { return 1; }
            jfall_53 = true; }
            if jfall_53 || jr_seq(jswitch_53, jr_str("SceneVariableAsBoolean")) {
                jr_lset(&l_flagValue, jm_get_2(GDInstruction__uget_variables(this), GDInstruction__uget_scene(this), l_name));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                l_actualFlag = (jb(jf(jm_doubleValue_0((l_flagValue))) != jf(jd(0.0))) if jt(jb(jisa(jclass(l_flagValue), jcid_Number))) else jm_equals_1(Boolean__sget_TRUE(), l_flagValue));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                { return jr_tv(jb(GDInstruction__uget_inverted(this) != (jb(l_actualFlag == Boolean__s_parseBoolean_1((jx(jm_p_1(this, 1)) or_break jbody))))), jfm); }
            jfall_53 = true; }
            if jfall_53 || jr_seq(jswitch_53, jr_str("ToggleSceneVariableAsBoolean")) {
                jm_toggle_2(this, GDInstruction__uget_scene(this), l_name);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                { return 1; }
            jfall_53 = true; }
            if jfall_53 || jr_seq(jswitch_53, jr_str("ToggleGlobalVariableAsBoolean")) {
                jm_toggle_2(this, GDInstruction__uget_game(this), l_name);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                { return 1; }
            jfall_53 = true; }
            if jfall_53 || jr_seq(jswitch_53, jr_str("PushNumber")) || jr_seq(jswitch_53, jr_str("SceneVariablePushNumber")) {
                jm_resize_5(GDInstruction__uget_variables(this), ((jx(jm_owner_1(this, l_name)) or_break jbody) if jt((jx(jm_equals_1(GDInstruction__uget_type(this), jr_str("PushNumber"))) or_break jbody)) else GDInstruction__uget_scene(this)), l_name, 0, (jx(jm_n_1(this, 1)) or_break jbody), 1);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                { return 1; }
            jfall_53 = true; }
            if jfall_53 || jr_seq(jswitch_53, jr_str("GlobalVariablePushString")) || jr_seq(jswitch_53, jr_str("PushString")) {
                jm_pushString_3(GDInstruction__uget_variables(this), (GDInstruction__uget_game(this) if jt((jx(jm_equals_1(GDInstruction__uget_type(this), jr_str("GlobalVariablePushString"))) or_break jbody)) else (jx(jm_owner_1(this, l_name)) or_break jbody)), l_name, (jx(jm_s_1(this, 1)) or_break jbody));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                { return 1; }
            jfall_53 = true; }
            if jfall_53 || jr_seq(jswitch_53, jr_str("ArrayTools::AppendAll")) {
                jm_appendAll_3(GDInstruction__uget_variables(this), GDInstruction__uget_scene(this), (jx(jm_p_1(this, 1)) or_break jbody), (jx(jm_p_1(this, 2)) or_break jbody));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                { return 1; }
            jfall_53 = true; }
            if jfall_53 || jr_seq(jswitch_53, jr_str("ArrayTools::ObjectShuffle")) {
                jm_collect_2(this, (jx(jm_p_1(this, 1)) or_break jbody), GDInstruction__uget_selection(this));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                if true {
                    jiterable_60 := jr_own(GDInstruction__uget_selection(this)); defer jr_ldrop(&jiterable_60); jr_tpop(jfm);
                    jiterator_60 := jr_own(jm_iterator_0(jiterable_60)); defer jr_ldrop(&jiterator_60); jr_tpop(jfm);
                    for jexc == 0 && jr_tv(jm_hasNext_0(jiterator_60), jfm) != 0 {
                        l_targetLayer: i64 = jr_own(jm_next_0(jiterator_60)); defer jr_ldrop(&l_targetLayer); jr_tpop(jfm);
                        if jexc != 0 { break; }
                    jm_reorder_3(GDInstruction__uget_variables(this), (jx(jgetf_gdObject(l_targetLayer)) or_break jbody), (jx(jm_p_1(this, 2)) or_break jbody), 1);
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    }
                }
                if jexc != 0 { return 0; }
                { return 1; }
            jfall_53 = true; }
            if jfall_53 || jr_seq(jswitch_53, jr_str("ArrayTools::Shuffle")) || jr_seq(jswitch_53, jr_str("ArrayTools::Sort")) {
                jm_reorder_3(GDInstruction__uget_variables(this), GDInstruction__uget_scene(this), (jx(jm_p_1(this, 1)) or_break jbody), (jx(jm_equals_1(GDInstruction__uget_type(this), jr_str("ArrayTools::Shuffle"))) or_break jbody));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                { return 1; }
            jfall_53 = true; }
            if jfall_53 || jr_seq(jswitch_53, jr_str("VariableClearChildren")) || jr_seq(jswitch_53, jr_str("ClearVariableChildren")) {
                jr_lset(&l_owner, jm_owner_1(this, l_name));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                jr_lset(&l_children, jm_get_2(GDInstruction__uget_variables(this), l_owner, l_name));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                if jr_tv(jt(jb(jisa(jclass(l_children), jcid_JArray))), jfm) {
                    jm_set_3(GDInstruction__uget_variables(this), l_owner, l_name, jr_newArray2(0, 0, true));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                } else if jr_tv(jt(jb(jt(jb(l_children != 0)) && jt((jx(jm_isArray_0((jx(Object__m_getClass_0(l_children)) or_break jbody))) or_break jbody)))), jfm) {
                    jm_set_3(GDInstruction__uget_variables(this), l_owner, l_name, (jx(Array__s_newInstance_2((jx(jm_getComponentType_0((jx(Object__m_getClass_0(l_children)) or_break jbody))) or_break jbody), 0)) or_break jbody));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                } else if jr_tv(jt(jb(jisa(jclass(l_children), jcid_HashMap))), jfm) {
                    jm_clear_0((l_children));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                }
                { return 1; }
            jfall_53 = true; }
            if jfall_53 || jr_seq(jswitch_53, jr_str("SceneVariableRemoveAt")) || jr_seq(jswitch_53, jr_str("GlobalVariableRemoveAt")) {
                jm_removeAt_3(GDInstruction__uget_variables(this), (GDInstruction__uget_game(this) if jt((jx(jm_equals_1(GDInstruction__uget_type(this), jr_str("GlobalVariableRemoveAt"))) or_break jbody)) else GDInstruction__uget_scene(this)), l_name, jr_d2i((jx(jm_n_1(this, 1)) or_break jbody)));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                { return 1; }
            jfall_53 = true; }
            if jfall_53 || jr_seq(jswitch_53, jr_str("SceneVariableChildCount")) {
                { return jr_tv(jb(GDInstruction__uget_inverted(this) != jm_matches_2(this, (jx(jl2d(jm_count_2(GDInstruction__uget_variables(this), GDInstruction__uget_scene(this), l_name))) or_break jbody), 1)), jfm); }
            jfall_53 = true; }
            if jfall_53 || jr_seq(jswitch_53, jr_str("RemoveVariableAt")) {
                jm_resize_5(GDInstruction__uget_variables(this), (jx(jm_owner_1(this, l_name)) or_break jbody), l_name, jr_d2i((jx(jm_n_1(this, 1)) or_break jbody)), jd(0.0), 0);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                { return 1; }
            jfall_53 = true; }
            if jfall_53 || jr_seq(jswitch_53, jr_str("VariableRemoveChild")) {
                jm_removeChild_3(GDInstruction__uget_variables(this), (jx(jm_owner_1(this, l_name)) or_break jbody), l_name, (jx(jm_s_1(this, 1)) or_break jbody));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                { return 1; }
            jfall_53 = true; }
            if jfall_53 || jr_seq(jswitch_53, jr_str("VariableChildExists2")) {
                { return jr_tv(jb(GDInstruction__uget_inverted(this) != jm_has_2(GDInstruction__uget_variables(this), (jx(jm_owner_1(this, l_name)) or_break jbody), jr_concat(jr_concat(l_name, jr_str(".")), (jx(jm_s_1(this, 1)) or_break jbody)))), jfm); }
            jfall_53 = true; }
            if jfall_53 || jr_seq(jswitch_53, jr_str("VariableChildCount")) {
                { return jr_tv(jb(GDInstruction__uget_inverted(this) != jm_matches_2(this, (jx(jl2d(jm_count_2(GDInstruction__uget_variables(this), (jx(jm_owner_1(this, l_name)) or_break jbody), l_name))) or_break jbody), 1)), jfm); }
            jfall_53 = true; }
            if jfall_53 || jr_seq(jswitch_53, jr_str("CompareArgumentAsNumber")) {
                { return jr_tv(jb(GDInstruction__uget_inverted(this) != jm_matches_2(this, (jx(jm_number_1(this, (jx(GDInstructionOperands__s_unquote_1(l_name)) or_break jbody))) or_break jbody), 1)), jfm); }
            jfall_53 = true; }
            if jfall_53 || jr_seq(jswitch_53, jr_str("CopyVariableToArgument")) || jr_seq(jswitch_53, jr_str("CopyVariableToArgument2")) {
                { return jr_tv(jm_copyToArgument_2(this, l_name, (jx(jm_structurePath_1(this, (jx(jm_p_1(this, 1)) or_break jbody))) or_break jbody)), jfm); }
            jfall_53 = true; }
            if jfall_53 || jr_seq(jswitch_53, jr_str("CopyArgumentToVariable2")) {
                jr_lset(&l_key, GDInstructionOperands__s_unquote_1(l_name));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                if jr_tv(jt(jnot((jx(jm_containsKey_1(GDInstruction__uget_arguments(this), l_key)) or_break jbody))), jfm) {
                    { return 0; }
                }
                jr_lset(&l_destination, jm_structurePath_1(this, (jx(jm_p_1(this, 1)) or_break jbody)));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                jm_set_3(GDInstruction__uget_variables(this), (jx(jm_owner_1(this, l_destination)) or_break jbody), l_destination, (jx(GDInstruction__s_copyValue_1((jx(jm_get_1(GDInstruction__uget_arguments(this), l_key)) or_break jbody))) or_break jbody));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                { return 1; }
            jfall_53 = true; }
            if jfall_53 || jr_seq(jswitch_53, jr_str("SendAsyncRequest")) {
                jm_request_7(GDInstruction__uget_state(this), (jx(jm_s_1(this, 0)) or_break jbody), (jx(jm_s_1(this, 1)) or_break jbody), (jx(jm_s_1(this, 2)) or_break jbody), (jx(jm_s_1(this, 3)) or_break jbody), (jx(jm_p_1(this, 4)) or_break jbody), (jx(jm_p_1(this, 5)) or_break jbody), jr_newArrayR(0));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                { return 1; }
            jfall_53 = true; }
            if jfall_53 || jr_seq(jswitch_53, jr_str("UnloadFile")) {
                jm_unloadStorage_1(GDInstruction__uget_state(this), (jx(jm_s_1(this, 0)) or_break jbody));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                { return 1; }
            jfall_53 = true; }
            if jfall_53 || jr_seq(jswitch_53, jr_str("SpatialSound::SetSoundPosition")) {
                jm_positionSound_4(GDInstruction__uget_game(this), jr_d2i((jx(jm_n_1(this, 1)) or_break jbody)), (jx(jm_n_1(this, 2)) or_break jbody), (jx(jm_n_1(this, 3)) or_break jbody), (jx(jm_n_1(this, 4)) or_break jbody));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                { return 1; }
            jfall_53 = true; }
            if jfall_53 || jr_seq(jswitch_53, jr_str("SpatialSound::SetListenerPosition")) {
                jm_moveListener_3(GDInstruction__uget_game(this), (jx(jm_n_1(this, 0)) or_break jbody), (jx(jm_n_1(this, 1)) or_break jbody), (jx(jm_n_1(this, 2)) or_break jbody));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                { return 1; }
            jfall_53 = true; }
            if jfall_53 || jr_seq(jswitch_53, jr_str("GlobalVariableAsBoolean")) {
                jr_lset(&l_globalFlag, jm_get_2(GDInstruction__uget_variables(this), GDInstruction__uget_game(this), l_name));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                l_activeFlag = (jb(jf(jm_doubleValue_0((l_globalFlag))) != jf(jd(0.0))) if jt(jb(jisa(jclass(l_globalFlag), jcid_Number))) else jm_equals_1(Boolean__sget_TRUE(), l_globalFlag));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                { return jr_tv(jb(GDInstruction__uget_inverted(this) != (jb(l_activeFlag == Boolean__s_parseBoolean_1((jx(jm_p_1(this, 1)) or_break jbody))))), jfm); }
            jfall_53 = true; }
            if jfall_53 || jr_seq(jswitch_53, jr_str("SetGlobalVariableAsBoolean")) {
                jm_set_3(GDInstruction__uget_variables(this), GDInstruction__uget_game(this), l_name, (jx(Boolean__s_valueOf_1(Boolean__s_parseBoolean_1((jx(jm_p_1(this, 1)) or_break jbody)))) or_break jbody));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                { return 1; }
            jfall_53 = true; }
            if jfall_53 || jr_seq(jswitch_53, jr_str("GlobalVolume")) {
                { return jr_tv(jb(GDInstruction__uget_inverted(this) != jm_matches_2(this, (jx(jm_masterVolume_0(GDInstruction__uget_game(this))) or_break jbody), 1)), jfm); }
            jfall_53 = true; }
            if jfall_53 || jr_seq(jswitch_53, jr_str("Toolbar::SelectedTool")) {
                { return jr_tv(jb(GDInstruction__uget_inverted(this) != GDInstructionOperands__s_compare_3((jx(jl2d(jm_compareTo_1((jx(jgetf_selectedTool(GDInstruction__uget_state(this))) or_break jbody), (jx(jm_s_1(this, 2)) or_break jbody)))) or_break jbody), (jx(jm_p_1(this, 1)) or_break jbody), jd(0.0))), jfm); }
            jfall_53 = true; }
            if jfall_53 || jr_seq(jswitch_53, jr_str("Toolbar::SetTool")) {
                jsetf_selectedTool(GDInstruction__uget_state(this), (jx(jm_s_1(this, 2)) or_break jbody));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                jm_collect_2(this, (jx(jm_p_1(this, 1)) or_break jbody), GDInstruction__uget_selection(this));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                if true {
                    jiterable_61 := jr_own(GDInstruction__uget_selection(this)); defer jr_ldrop(&jiterable_61); jr_tpop(jfm);
                    jiterator_61 := jr_own(jm_iterator_0(jiterable_61)); defer jr_ldrop(&jiterator_61); jr_tpop(jfm);
                    for jexc == 0 && jr_tv(jm_hasNext_0(jiterator_61), jfm) != 0 {
                        l_button: i64 = jr_own(jm_next_0(jiterator_61)); defer jr_ldrop(&l_button); jr_tpop(jfm);
                        if jexc != 0 { break; }
                    jm_setSwitch_2(GDInstruction__uget_state(this), l_button, (jx(jm_equals_1(jgetf_selectedTool(GDInstruction__uget_state(this)), (jx(jm_get_2(GDInstruction__uget_variables(this), (jx(jgetf_gdObject(l_button)) or_break jbody), jr_str("BuildingName"))) or_break jbody))) or_break jbody));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    }
                }
                if jexc != 0 { return 0; }
                { return 1; }
            jfall_53 = true; }
            if jfall_53 || jr_seq(jswitch_53, jr_str("Toolbar::UpdateToolSelection")) {
                jm_collect_2(this, (jx(jm_p_1(this, 1)) or_break jbody), GDInstruction__uget_selection(this));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                if true {
                    jiterable_62 := jr_own(GDInstruction__uget_selection(this)); defer jr_ldrop(&jiterable_62); jr_tpop(jfm);
                    jiterator_62 := jr_own(jm_iterator_0(jiterable_62)); defer jr_ldrop(&jiterator_62); jr_tpop(jfm);
                    for jexc == 0 && jr_tv(jm_hasNext_0(jiterator_62), jfm) != 0 {
                        l_button: i64 = jr_own(jm_next_0(jiterator_62)); defer jr_ldrop(&l_button); jr_tpop(jfm);
                        if jexc != 0 { break; }
                    if jr_tv(jt((jx(jm_justSwitched_2(GDInstruction__uget_state(this), l_button, 1)) or_break jbody)), jfm) {
                        if true {
                            jiterable_63 := jr_own(GDInstruction__uget_selection(this)); defer jr_ldrop(&jiterable_63); jr_tpop(jfm);
                            jiterator_63 := jr_own(jm_iterator_0(jiterable_63)); defer jr_ldrop(&jiterator_63); jr_tpop(jfm);
                            for jexc == 0 && jr_tv(jm_hasNext_0(jiterator_63), jfm) != 0 {
                                l_otherButton: i64 = jr_own(jm_next_0(jiterator_63)); defer jr_ldrop(&l_otherButton); jr_tpop(jfm);
                                if jexc != 0 { break; }
                            if jr_tv(jt(jb(l_otherButton != l_button)), jfm) {
                                jm_setSwitch_2(GDInstruction__uget_state(this), l_otherButton, 0);
                                jr_tpop(jfm);
                                if jexc != 0 { return 0; }
                            }
                            }
                        }
                        if jexc != 0 { return 0; }
                        { break; }
                    }
                    }
                }
                if jexc != 0 { return 0; }
                jsetf_selectedTool(GDInstruction__uget_state(this), jr_str("None"));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                if true {
                    jiterable_64 := jr_own(GDInstruction__uget_selection(this)); defer jr_ldrop(&jiterable_64); jr_tpop(jfm);
                    jiterator_64 := jr_own(jm_iterator_0(jiterable_64)); defer jr_ldrop(&jiterator_64); jr_tpop(jfm);
                    for jexc == 0 && jr_tv(jm_hasNext_0(jiterator_64), jfm) != 0 {
                        l_button: i64 = jr_own(jm_next_0(jiterator_64)); defer jr_ldrop(&l_button); jr_tpop(jfm);
                        if jexc != 0 { break; }
                    if jr_tv(jt((jx(jm_checked_1(GDInstruction__uget_state(this), l_button)) or_break jbody)), jfm) {
                        jsetf_selectedTool(GDInstruction__uget_state(this), (jx(jr_strOf((jx(jm_get_2(GDInstruction__uget_variables(this), (jx(jgetf_gdObject(l_button)) or_break jbody), jr_str("BuildingName"))) or_break jbody))) or_break jbody));
                        jr_tpop(jfm);
                        if jexc != 0 { return 0; }
                        { break; }
                    }
                    }
                }
                if jexc != 0 { return 0; }
                { return 1; }
            jfall_53 = true; }
            if jfall_53 || jr_seq(jswitch_53, jr_str("SetGlobalVolume")) || jr_seq(jswitch_53, jr_str("ModGlobalVolume")) {
                jm_setMasterVolume_1(GDInstruction__uget_game(this), (jx(jm_adjusted_2(this, (jx(jm_masterVolume_0(GDInstruction__uget_game(this))) or_break jbody), 1)) or_break jbody));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                { return 1; }
            jfall_53 = true; }
            if jfall_53 || jr_seq(jswitch_53, jr_str("SetSoundChannelPitch")) || jr_seq(jswitch_53, jr_str("SetSoundChannelVolume")) || jr_seq(jswitch_53, jr_str("SetMusicChannelVolume")) || jr_seq(jswitch_53, jr_str("ModVolumeMusicCanal")) || jr_seq(jswitch_53, jr_str("ModPitchMusicChannel")) || jr_seq(jswitch_53, jr_str("ModPlayingOffsetMusicChannel")) || jr_seq(jswitch_53, jr_str("ModPlayingOffsetSoundChannel")) {
                { return jr_tv(jm_adjustAudioChannel_0(this), jfm); }
            jfall_53 = true; }
            if jfall_53 || jr_seq(jswitch_53, jr_str("SoundChannelPlayingOffset")) || jr_seq(jswitch_53, jr_str("MusicChannelPlayingOffset")) {
                jr_lset(&l_playback, jm_get_1((((jx(jgetf_soundChannels(GDInstruction__uget_game(this))) or_break jbody) if jt(jm_equals_1(jr_str("SoundChannelPlayingOffset"), GDInstruction__uget_type(this))) else (jx(jgetf_musicChannels(GDInstruction__uget_game(this))) or_break jbody))), Integer__s_valueOf_1(jr_d2i((jx(jm_n_1(this, 1)) or_break jbody)))));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                { return jr_tv(jb(GDInstruction__uget_inverted(this) != jm_matches_2(this, (jd(0.0) if jt(jb(l_playback == 0)) else jd(jf((jx(jl2d(jm_getMediaTime_0((jx(jgetf_player(l_playback)) or_break jbody)))) or_break jbody)) / jf(jd(1000000.0)))), 2)), jfm); }
            jfall_53 = true; }
            if jfall_53 || jr_seq(jswitch_53, jr_str("SoundChannelPitch")) {
                { return jr_tv(jb(GDInstruction__uget_inverted(this) != jm_matches_2(this, (jx(GDGlobals__s_pitch_1((jx(jm_get_1((jx(jgetf_soundChannels(GDInstruction__uget_game(this))) or_break jbody), Integer__s_valueOf_1(jr_d2i((jx(jm_n_1(this, 1)) or_break jbody))))) or_break jbody))) or_break jbody), 2)), jfm); }
            jfall_53 = true; }
            if jfall_53 || jr_seq(jswitch_53, jr_str("StopSoundChannel")) {
                jm_stopSoundChannel_1(GDInstruction__uget_game(this), jr_d2i((jx(jm_n_1(this, 1)) or_break jbody)));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                { return 1; }
            jfall_53 = true; }
            if jfall_53 || jr_seq(jswitch_53, jr_str("StopMusicChannel")) {
                jm_stopMusicChannel_1(GDInstruction__uget_game(this), jr_d2i((jx(jm_n_1(this, 1)) or_break jbody)));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                { return 1; }
            jfall_53 = true; }
            if jfall_53 || jr_seq(jswitch_53, jr_str("UnloadAllAudio")) {
                jm_unloadAllAudio_1(GDInstruction__uget_game(this), GDInstruction__uget_channels(this));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                { return 1; }
            jfall_53 = true; }
            if jfall_53 || jr_seq(jswitch_53, jr_str("MusicPlaying")) {
                { return jr_tv(jb(GDInstruction__uget_inverted(this) != jm_musicPlaying_1(GDInstruction__uget_game(this), jr_d2i((jx(jm_n_1(this, 1)) or_break jbody)))), jfm); }
            jfall_53 = true; }
            if jfall_53 || jr_seq(jswitch_53, jr_str("MusicPaused")) {
                { return jr_tv(jb(GDInstruction__uget_inverted(this) != jm_musicPaused_1(GDInstruction__uget_game(this), jr_d2i((jx(jm_n_1(this, 1)) or_break jbody)))), jfm); }
            jfall_53 = true; }
            if jfall_53 || jr_seq(jswitch_53, jr_str("SoundChannelVolume")) {
                if true {
                    l_channel: i64 = jr_own(jm_get_1((jx(jgetf_soundChannels(GDInstruction__uget_game(this))) or_break jbody), Integer__s_valueOf_1(jr_d2i((jx(jm_n_1(this, 1)) or_break jbody))))); defer jr_ldrop(&l_channel);
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    { return jr_tv(jb(GDInstruction__uget_inverted(this) != jm_matches_2(this, (jd(0.0) if jt(jb(l_channel == 0)) else jd(jf(jl2d(jgetf_volume(l_channel))) + jf((jx(jgetf_volumeFraction(l_channel)) or_break jbody)))), 2)), jfm); }
                }
            jfall_53 = true; }
            if jfall_53 || jr_seq(jswitch_53, jr_str("MusicChannelVolume")) || jr_seq(jswitch_53, jr_str("MusicCanalVolume")) {
                jr_lset(&l_music, jm_get_1((jx(jgetf_musicChannels(GDInstruction__uget_game(this))) or_break jbody), Integer__s_valueOf_1(jr_d2i((jx(jm_n_1(this, 1)) or_break jbody)))));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                { return jr_tv(jb(GDInstruction__uget_inverted(this) != jm_matches_2(this, (jd(0.0) if jt(jb(l_music == 0)) else jd(jf(jl2d(jgetf_volume(l_music))) + jf((jx(jgetf_volumeFraction(l_music)) or_break jbody)))), 2)), jfm); }
            jfall_53 = true; }
            if jfall_53 || jr_seq(jswitch_53, jr_str("FileSystem::MakeDirectory")) || jr_seq(jswitch_53, jr_str("FileSystem.MakeDirectory")) {
                if true {
                    l_created: i64 = jm_makeDirectory_1((jx(GDDirectories__s_getInstance_0()) or_break jbody), (jx(jm_s_1(this, 0)) or_break jbody));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    if jr_tv(jt(jnot((jx(jm_isEmpty_0((jx(jm_p_1(this, 1)) or_break jbody))) or_break jbody))), jfm) {
                        jm_set_3(GDInstruction__uget_variables(this), GDInstruction__uget_scene(this), (jx(jm_p_1(this, 1)) or_break jbody), (GDDirectories__sget_OK() if jt(l_created) else GDDirectories__sget_ERROR()));
                        jr_tpop(jfm);
                        if jexc != 0 { return 0; }
                    }
                    { return jr_tv(l_created, jfm); }
                }
            jfall_53 = true; }
            if jfall_53 || jr_seq(jswitch_53, jr_str("Screenshot::TakeScreenshot")) {
                jm_save_1((jx(GDScreenshot__s_getInstance_0()) or_break jbody), (jx(jm_s_1(this, 1)) or_break jbody));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                { return 1; }
            jfall_53 = true; }
            if jfall_53 || jr_seq(jswitch_53, jr_str("ShowLayer")) || jr_seq(jswitch_53, jr_str("HideLayer")) {
                jm_setLayerVisible_2(GDInstruction__uget_state(this), (jx(jm_s_1(this, 1)) or_break jbody), (jx(jm_equals_1(GDInstruction__uget_type(this), jr_str("ShowLayer"))) or_break jbody));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                { return 1; }
            jfall_53 = true; }
            if jfall_53 || jr_seq(jswitch_53, jr_str("LayerVisible")) {
                { return jr_tv(jb(GDInstruction__uget_inverted(this) != jm_layerVisible_1(GDInstruction__uget_state(this), (jx(jm_s_1(this, 1)) or_break jbody))), jfm); }
            jfall_53 = true; }
            if jfall_53 || jr_seq(jswitch_53, jr_str("SetWindowTitle")) {
                jm_setTitle_1((jx(jgetf_abCanvas(ABToGBUtil__s_getInstance_0())) or_break jbody), (jx(jm_s_1(this, 1)) or_break jbody));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                { return 1; }
            jfall_53 = true; }
            if jfall_53 || jr_seq(jswitch_53, jr_str("SetAdaptGameResolutionAtRuntime")) {
                jm_setAdaptResolution_3(GDInstruction__uget_util(this), jb(jt(jb(jt((jx(jm_equals_1(jr_str("yes"), (jx(jm_p_1(this, 1)) or_break jbody))) or_break jbody)) || jt((jx(jm_equals_1(jr_str("oui"), (jx(jm_p_1(this, 1)) or_break jbody))) or_break jbody)))) || jt(Boolean__s_parseBoolean_1((jx(jm_p_1(this, 1)) or_break jbody)))), (jr_d2i(jm_n_1(this, 2)) if jt(jb((jx(jr_alen(GDInstruction__uget_parameters(this))) or_break jbody) >= 4)) else 0), (jr_d2i((jx(jm_n_1(this, 3)) or_break jbody)) if jt(jb((jx(jr_alen(GDInstruction__uget_parameters(this))) or_break jbody) >= 4)) else 0));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                { return 1; }
            jfall_53 = true; }
            if jfall_53 || jr_seq(jswitch_53, jr_str("SetGameResolutionResizeMode")) {
                jm_setResizeMode_1(GDInstruction__uget_util(this), (jx(jm_s_1(this, 1)) or_break jbody));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                { return 1; }
            jfall_53 = true; }
            if jfall_53 || jr_seq(jswitch_53, jr_str("HideCursor")) || jr_seq(jswitch_53, jr_str("CacheSouris")) {
                jm_setVisible_1((jx(GDPointer__s_getInstance_0()) or_break jbody), 0);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                { return 1; }
            jfall_53 = true; }
            if jfall_53 || jr_seq(jswitch_53, jr_str("ShowCursor")) || jr_seq(jswitch_53, jr_str("MontreSouris")) {
                jm_setVisible_1((jx(GDPointer__s_getInstance_0()) or_break jbody), 1);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                { return 1; }
            jfall_53 = true; }
            if jfall_53 || jr_seq(jswitch_53, jr_str("IsMouseInsideCanvas")) {
                { return jr_tv(jb(GDInstruction__uget_inverted(this) != jm_mouseInsideCanvas_0(GDInstruction__uget_util(this))), jfm); }
            jfall_53 = true; }
            if jfall_53 || jr_seq(jswitch_53, jr_str("CameraBorderLeft")) {
                { return jr_tv(jb(GDInstruction__uget_inverted(this) != jm_matches_2(this, (jx(jl2d(jm_cameraLeft_1(GDInstruction__uget_state(this), (jx(jm_s_1(this, 1)) or_break jbody)))) or_break jbody), 3)), jfm); }
            jfall_53 = true; }
            if jfall_53 || jr_seq(jswitch_53, jr_str("CameraBorderTop")) {
                { return jr_tv(jb(GDInstruction__uget_inverted(this) != jm_matches_2(this, (jx(jl2d(jm_cameraTop_1(GDInstruction__uget_state(this), (jx(jm_s_1(this, 1)) or_break jbody)))) or_break jbody), 3)), jfm); }
            jfall_53 = true; }
            if jfall_53 || jr_seq(jswitch_53, jr_str("CameraBorderRight")) {
                { return jr_tv(jb(GDInstruction__uget_inverted(this) != jm_matches_2(this, jl2d(ji((jx(jm_cameraLeft_1(GDInstruction__uget_state(this), (jx(jm_s_1(this, 1)) or_break jbody))) or_break jbody) + (jx(jm_SceneWindowWidth_0(GDInstruction__uget_util(this))) or_break jbody))), 3)), jfm); }
            jfall_53 = true; }
            if jfall_53 || jr_seq(jswitch_53, jr_str("CameraBorderBottom")) {
                { return jr_tv(jb(GDInstruction__uget_inverted(this) != jm_matches_2(this, jl2d(ji((jx(jm_cameraTop_1(GDInstruction__uget_state(this), (jx(jm_s_1(this, 1)) or_break jbody))) or_break jbody) + (jx(jm_SceneWindowHeight_0(GDInstruction__uget_util(this))) or_break jbody))), 3)), jfm); }
            jfall_53 = true; }
            if jfall_53 || jr_seq(jswitch_53, jr_str("CameraAngle")) {
                { return jr_tv(jb(GDInstruction__uget_inverted(this) != jm_matches_2(this, (jx(jm_doubleValue_0(jm_getOrDefault_2((jx(jgetf_cameraAngles(GDInstruction__uget_state(this))) or_break jbody), (jx(jm_s_1(this, 3)) or_break jbody), Double__s_valueOf_1(jd(0.0))))) or_break jbody), 1)), jfm); }
            jfall_53 = true; }
            if jfall_53 || jr_seq(jswitch_53, jr_str("SetCameraAngle")) || jr_seq(jswitch_53, jr_str("RotateCamera")) {
                jr_lset(&l_angleLayer, jm_s_1(this, 3));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                l_previousAngle = jm_doubleValue_0(jm_getOrDefault_2((jx(jgetf_cameraAngles(GDInstruction__uget_state(this))) or_break jbody), l_angleLayer, Double__s_valueOf_1(jd(0.0))));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                l_angleValue = jm_n_1(this, 2);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                jsw_65: {
                    jswitch_65 := jr_own((jx(jm_p_1(this, 1)) or_break jbody)); defer jr_ldrop(&jswitch_65); jr_tpop(jfm);
                    if jr_seq(jswitch_65, jr_str("+")) {
                        l_angleValue = jd(jf(l_previousAngle) + jf(l_angleValue));
                        jr_tpop(jfm);
                        { break jsw_65; }
                    } else if jr_seq(jswitch_65, jr_str("-")) {
                        l_angleValue = jd(jf(l_previousAngle) - jf(l_angleValue));
                        jr_tpop(jfm);
                        { break jsw_65; }
                    } else if jr_seq(jswitch_65, jr_str("*")) {
                        l_angleValue = jd(jf(l_previousAngle) * jf(l_angleValue));
                        jr_tpop(jfm);
                        { break jsw_65; }
                    } else if jr_seq(jswitch_65, jr_str("/")) {
                        if jr_tv(jt(jb(jf(l_angleValue) == jf(jd(0.0)))), jfm) {
                            { return 0; }
                        }
                        l_angleValue = jd(jf(l_previousAngle) / jf(l_angleValue));
                        jr_tpop(jfm);
                        { break jsw_65; }
                    } else if jr_seq(jswitch_65, jr_str("=")) || jr_seq(jswitch_65, jr_str("")) {
                        { break jsw_65; }
                    } else {
                        jthrow(IllegalArgumentException__new_1(jr_concat(jr_str("Camera rotation operator "), (jx(jm_p_1(this, 1)) or_break jbody))));
                        jr_tpop(jfm);
                        if jexc != 0 { return 0; }
                    }
                }
                jm_put_2((jx(jgetf_cameraAngles(GDInstruction__uget_state(this))) or_break jbody), l_angleLayer, Double__s_valueOf_1(l_angleValue));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                { return 1; }
            jfall_53 = true; }
            if jfall_53 || jr_seq(jswitch_53, jr_str("SetGameResolutionSize")) {
                jm_setResolution_2(GDInstruction__uget_util(this), jr_d2i((jx(jm_n_1(this, 1)) or_break jbody)), jr_d2i((jx(jm_n_1(this, 2)) or_break jbody)));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                { return 1; }
            jfall_53 = true; }
            if jfall_53 || jr_seq(jswitch_53, jr_str("FollowObjectsWithCamera::FollowObjectsWithCamera")) || jr_seq(jswitch_53, jr_str("FollowObjectsWithCamera::FollowMultipleObjectsWithCamera")) {
                { return jr_tv(jm_followGroup_0(this), jfm); }
            jfall_53 = true; }
            if jfall_53 || jr_seq(jswitch_53, jr_str("CopyCameraSettings::CopyCameraSettings")) {
                { return jr_tv(jm_copyView_0(this), jfm); }
            jfall_53 = true; }
            if jfall_53 || jr_seq(jswitch_53, jr_str("TravelToRandomPositions::TravelToRandomPositions")) {
                { return jr_tv(jm_travel_2(this, l_index, l_picked), jfm); }
            jfall_53 = true; }
            if jfall_53 || jr_seq(jswitch_53, jr_str("Tween::TweenSceneVariableNumber3")) {
                jm_startSceneVariable_8((jx(jgetf_tweens(GDInstruction__uget_state(this))) or_break jbody), GDInstruction__uget_scene(this), GDInstruction__uget_variables(this), (jx(jm_s_1(this, 1)) or_break jbody), (jx(jm_structurePath_1(this, (jx(jm_p_1(this, 2)) or_break jbody))) or_break jbody), (jx(jm_n_1(this, 3)) or_break jbody), (jx(jm_s_1(this, 4)) or_break jbody), (jx(jm_sceneTime_0(GDInstruction__uget_state(this))) or_break jbody), Math__s_round_1(jd(jf(jd(1000.0)) * jf((jx(jm_n_1(this, 5)) or_break jbody)))));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                { return 1; }
            jfall_53 = true; }
            if jfall_53 || jr_seq(jswitch_53, jr_str("Tween::TweenCameraPosition")) {
                jm_startCamera_7((jx(jgetf_tweens(GDInstruction__uget_state(this))) or_break jbody), GDInstruction__uget_state(this), (jx(jm_s_1(this, 1)) or_break jbody), (jx(jm_s_1(this, 4)) or_break jbody), jd(jf((jx(jm_n_1(this, 2)) or_break jbody)) - jf(jd(jf((jx(jl2d(jm_SceneWindowWidth_0(GDInstruction__uget_util(this)))) or_break jbody)) / jf(jd(2.0))))), jd(jf((jx(jm_n_1(this, 3)) or_break jbody)) - jf(jd(jf((jx(jl2d(jm_SceneWindowHeight_0(GDInstruction__uget_util(this)))) or_break jbody)) / jf(jd(2.0))))), (jx(jm_s_1(this, 6)) or_break jbody), Math__s_round_1((jx(jm_n_1(this, 5)) or_break jbody)));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                { return 1; }
            jfall_53 = true; }
            if jfall_53 || jr_seq(jswitch_53, jr_str("ZoomCamera")) {
                jm_setCameraZoom_2(GDInstruction__uget_state(this), (jx(jm_s_1(this, 2)) or_break jbody), (jx(jm_n_1(this, 1)) or_break jbody));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                { return 1; }
            jfall_53 = true; }
            if jfall_53 || jr_seq(jswitch_53, jr_str("SetCameraCenterX")) {
                { return jr_tv(jm_moveCamera_1(this, 1), jfm); }
            jfall_53 = true; }
            if jfall_53 || jr_seq(jswitch_53, jr_str("SetCameraCenterY")) {
                { return jr_tv(jm_moveCamera_1(this, 0), jfm); }
            jfall_53 = true; }
            if jfall_53 || jr_seq(jswitch_53, jr_str("ClampCamera")) {
                jm_clampCamera_0(this);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                { return 1; }
            jfall_53 = true; }
            if jfall_53 || jr_seq(jswitch_53, jr_str("DragCameraWithPointer::DragCameraWithPointer")) {
                jm_dragCamera_0(this);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                { return 1; }
            jfall_53 = true; }
            if jfall_53 || jr_seq(jswitch_53, jr_str("PauseMusicChannel")) || jr_seq(jswitch_53, jr_str("ResumeMusicChannel")) || jr_seq(jswitch_53, jr_str("RePlaySoundCanal")) || jr_seq(jswitch_53, jr_str("PauseSoundCanal")) || jr_seq(jswitch_53, jr_str("FadeMusicVolume")) || jr_seq(jswitch_53, jr_str("FadeSoundVolume")) {
                l_channel = jr_d2i(jm_n_1(this, 1));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                if jr_tv(jt(jb(l_channel >= 0)), jfm) {
                    jm_channel_5(GDInstruction__uget_state(this), GDInstruction__uget_game(this), l_channel, GDInstruction__uget_type(this), jr_d2i((jx(jm_n_1(this, 2)) or_break jbody)), (jx(jm_n_1(this, 3)) or_break jbody));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                }
                { return 1; }
            jfall_53 = true; }
            if jfall_53 || jr_seq(jswitch_53, jr_str("MouseX")) || jr_seq(jswitch_53, jr_str("CursorX")) {
                { return jr_tv(jb(GDInstruction__uget_inverted(this) != jm_matches_2(this, jl2d(ji(jm_MouseX_0(GDInstruction__uget_util(this)) + (jx(jm_intValue_0(jm_getOrDefault_2((jx(jgetf_cameraX(GDInstruction__uget_state(this))) or_break jbody), (jx(jm_s_1(this, 3)) or_break jbody), Integer__s_valueOf_1(0)))) or_break jbody))), 1)), jfm); }
            jfall_53 = true; }
            if jfall_53 || jr_seq(jswitch_53, jr_str("MouseY")) || jr_seq(jswitch_53, jr_str("SourisY")) {
                { return jr_tv(jb(GDInstruction__uget_inverted(this) != jm_matches_2(this, jl2d(ji(jm_MouseY_0(GDInstruction__uget_util(this)) + (jx(jm_intValue_0(jm_getOrDefault_2((jx(jgetf_cameraY(GDInstruction__uget_state(this))) or_break jbody), (jx(jm_s_1(this, 3)) or_break jbody), Integer__s_valueOf_1(0)))) or_break jbody))), 1)), jfm); }
            jfall_53 = true; }
            if jfall_53 || jr_seq(jswitch_53, jr_str("SoundPaused")) {
                { return jr_tv(jb(GDInstruction__uget_inverted(this) != jm_soundPaused_1(GDInstruction__uget_game(this), jr_d2i((jx(jm_n_1(this, 1)) or_break jbody)))), jfm); }
            jfall_53 = true; }
            if jfall_53 || jr_seq(jswitch_53, jr_str("SoundStopped")) {
                { return jr_tv(jb(GDInstruction__uget_inverted(this) != jm_soundStopped_1(GDInstruction__uget_game(this), jr_d2i((jx(jm_n_1(this, 1)) or_break jbody)))), jfm); }
            jfall_53 = true; }
            if jfall_53 || jr_seq(jswitch_53, jr_str("SoundPlaying")) {
                l_soundIndex = jr_d2i(jm_n_1(this, 1));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                { return jr_tv(jb(GDInstruction__uget_inverted(this) != (jb(jt(jnot((jx(jm_soundPaused_1(GDInstruction__uget_game(this), l_soundIndex)) or_break jbody))) && jt(jnot(jm_soundStopped_1(GDInstruction__uget_game(this), l_soundIndex)))))), jfm); }
            jfall_53 = true; }
            if jfall_53 || jr_seq(jswitch_53, jr_str("VarScene")) {
                if jr_tv(jt((jx(jm_contains_1(l_name, jr_str("["))) or_break jbody)), jfm) {
                    l_reference: i64 = jr_own(jm_structurePath_1(this, l_name)); defer jr_ldrop(&l_reference);
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    l_left: i64 = (jm_doubleValue_0(((jx(jm_get_2(GDInstruction__uget_variables(this), GDInstruction__uget_scene(this), l_reference)) or_break jbody))) if jt((jx(jm_has_2(GDInstruction__uget_variables(this), GDInstruction__uget_scene(this), l_reference)) or_break jbody)) else jd(0.0));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    { return jr_tv(jb(GDInstruction__uget_inverted(this) != jm_matches_2(this, l_left, 1)), jfm); }
                }
            jfall_53 = true; }
            if jfall_53 || jr_seq(jswitch_53, jr_str("NumberVariable")) {
                { return jr_tv(jb(GDInstruction__uget_inverted(this) != jm_matches_2(this, (jx(jm_number_1(this, l_name)) or_break jbody), 1)), jfm); }
            jfall_53 = true; }
            if jfall_53 || jr_seq(jswitch_53, jr_str("StringVariable")) {
                jr_lset(&l_stringField, (jm_structurePath_1(this, l_name) if jt((jx(jm_contains_1(l_name, jr_str("]."))) or_break jbody)) else l_name));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                jr_lset(&l_stringOwner, jm_owner_1(this, l_stringField));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                jr_lset(&l_currentText, (jm_toString_0((jx(jm_get_2(GDInstruction__uget_variables(this), l_stringOwner, l_stringField)) or_break jbody)) if jt((jx(jm_has_2(GDInstruction__uget_variables(this), l_stringOwner, l_stringField)) or_break jbody)) else jr_str("")));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                { return jr_tv(jb(GDInstruction__uget_inverted(this) != GDInstructionOperands__s_compare_3((jx(jl2d(jm_compareTo_1(l_currentText, (jx(jm_s_1(this, 2)) or_break jbody)))) or_break jbody), (jx(jm_p_1(this, 1)) or_break jbody), jd(0.0))), jfm); }
            jfall_53 = true; }
            if jfall_53 || jr_seq(jswitch_53, jr_str("SetStringVariable")) {
                jm_set_3(GDInstruction__uget_variables(this), (jx(jm_owner_1(this, l_name)) or_break jbody), ((jx(jm_structurePath_1(this, l_name)) or_break jbody) if jt((jx(jm_contains_1(l_name, jr_str("]."))) or_break jbody)) else l_name), (jx(jm_s_1(this, 2)) or_break jbody));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                { return 1; }
            jfall_53 = true; }
            if jfall_53 || jr_seq(jswitch_53, jr_str("JSONToVariableStructure2")) || jr_seq(jswitch_53, jr_str("JSONToGlobalVariableStructure")) {
                jr_lset(&l_serialized, jm_s_1(this, 0));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                if jr_tv(jt((jx(jm_isEmpty_0(l_serialized)) or_break jbody)), jfm) {
                    { return 0; }
                }
                jr_lset(&l_parsed, JSONObject__new_c_1(l_serialized));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                jr_lset(&l_destinationPath, jm_p_1(this, 1));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                jr_lset(&l_destinationOwner, (GDInstruction__uget_scene(this) if jt(jm_equals_1(GDInstruction__uget_type(this), jr_str("JSONToVariableStructure2"))) else GDInstruction__uget_game(this)));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                if jr_tv(jt((jx(jm_has_2(GDInstruction__uget_variables(this), l_destinationOwner, l_destinationPath)) or_break jbody)), jfm) {
                    jm_readStructure_2(this, (jx(jm_get_2(GDInstruction__uget_variables(this), l_destinationOwner, l_destinationPath)) or_break jbody), l_parsed);
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                } else {
                    jm_set_3(GDInstruction__uget_variables(this), l_destinationOwner, l_destinationPath, (jx(jm_jsonValue_1(this, l_parsed)) or_break jbody));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                }
                { return 1; }
            jfall_53 = true; }
            if jfall_53 || jr_seq(jswitch_53, jr_str("ModVarGlobalTxt")) {
                jr_lset(&l_globalTextPath, jm_structurePath_1(this, l_name));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                l_fieldDot = String__m_indexOfChar_1(l_globalTextPath, 46);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                jr_lset(&l_rootField, (jm_substring_2(l_globalTextPath, 0, l_fieldDot) if jt(jb(l_fieldDot > 0)) else l_globalTextPath));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                if jr_tv(jt(jb(jt((jx(jm_containsKey_1((jx(jgetf_implicitStructureStrings(GDInstruction__uget_game(this))) or_break jbody), l_globalTextPath)) or_break jbody)) || jt(jnot((jx(jm_has_2(GDInstruction__uget_variables(this), GDInstruction__uget_game(this), l_rootField)) or_break jbody))))), jfm) {
                    jm_put_2((jx(jgetf_implicitStructureStrings(GDInstruction__uget_game(this))) or_break jbody), l_globalTextPath, (jx(jm_s_1(this, 2)) or_break jbody));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    { return 1; }
                }
                jm_set_3(GDInstruction__uget_variables(this), GDInstruction__uget_game(this), l_globalTextPath, (jx(jm_s_1(this, 2)) or_break jbody));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                { return 1; }
            jfall_53 = true; }
            if jfall_53 || jr_seq(jswitch_53, jr_str("ModVarGlobal")) {
                jm_set_3(GDInstruction__uget_variables(this), GDInstruction__uget_game(this), l_name, (jx(Double__s_valueOf_1(jm_adjusted_2(this, (jx(jm_numericVariable_2(this, GDInstruction__uget_game(this), l_name)) or_break jbody), 1))) or_break jbody));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                { return 1; }
            jfall_53 = true; }
            if jfall_53 || jr_seq(jswitch_53, jr_str("ModVarSceneTxt")) {
                jr_lset(&l_textPath, jm_structurePath_1(this, l_name));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                jr_lset(&l_textPrefix, (jr_strOf((jx(jm_get_2(GDInstruction__uget_variables(this), GDInstruction__uget_scene(this), l_textPath)) or_break jbody)) if jt(jb(jt((jx(jm_equals_1(jr_str("+"), (jx(jm_p_1(this, 1)) or_break jbody))) or_break jbody)) && jt((jx(jm_has_2(GDInstruction__uget_variables(this), GDInstruction__uget_scene(this), l_textPath)) or_break jbody)))) else jr_str("")));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                jm_set_3(GDInstruction__uget_variables(this), GDInstruction__uget_scene(this), l_textPath, jr_concat(l_textPrefix, (jx(jm_s_1(this, 2)) or_break jbody)));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                { return 1; }
            jfall_53 = true; }
            if jfall_53 || jr_seq(jswitch_53, jr_str("ModVarScene")) {
                jr_lset(&l_numericPath, jm_structurePath_1(this, l_name));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                l_next = jm_n_1(this, 2);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                l_accumulate = jb(jt((jx(jm_contains_1((jx(jm_p_1(this, 2)) or_break jbody), jr_str("TimeDelta("))) or_break jbody)) && jt((jb(jt((jx(jm_equals_1(jr_str("+"), (jx(jm_p_1(this, 1)) or_break jbody))) or_break jbody)) || jt(jm_equals_1(jr_str("-"), (jx(jm_p_1(this, 1)) or_break jbody)))))));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                l_stored = (jd(0.0) if jt(jb(jt((jx(jm_equals_1(jr_str("="), (jx(jm_p_1(this, 1)) or_break jbody))) or_break jbody)) || jt(jnot((jx(jm_has_2(GDInstruction__uget_variables(this), GDInstruction__uget_scene(this), l_numericPath)) or_break jbody))))) else jm_doubleValue_0(((jx(jm_get_2(GDInstruction__uget_variables(this), GDInstruction__uget_scene(this), l_numericPath)) or_break jbody))));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                l_prior = (jd(jf(l_stored) + jf(jm_doubleValue_0(jm_getOrDefault_2((jx(jgetf_sceneFractions(GDInstruction__uget_state(this))) or_break jbody), l_numericPath, Double__s_valueOf_1(jd(0.0)))))) if jt(l_accumulate) else l_stored);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                l_result = 0;
                jsw_66: {
                    jswitch_66 := jr_own((jx(jm_p_1(this, 1)) or_break jbody)); defer jr_ldrop(&jswitch_66); jr_tpop(jfm);
                    if jr_seq(jswitch_66, jr_str("+")) {
                        l_result = jd(jf(l_prior) + jf(l_next));
                        jr_tpop(jfm);
                        { break jsw_66; }
                    } else if jr_seq(jswitch_66, jr_str("-")) {
                        l_result = jd(jf(l_prior) - jf(l_next));
                        jr_tpop(jfm);
                        { break jsw_66; }
                    } else if jr_seq(jswitch_66, jr_str("*")) {
                        l_result = jd(jf(l_prior) * jf(l_next));
                        jr_tpop(jfm);
                        { break jsw_66; }
                    } else if jr_seq(jswitch_66, jr_str("/")) {
                        l_result = jd(jf(l_prior) / jf(l_next));
                        jr_tpop(jfm);
                        { break jsw_66; }
                    } else {
                        l_result = l_next;
                        jr_tpop(jfm);
                    }
                }
                jm_set_3(GDInstruction__uget_variables(this), GDInstruction__uget_scene(this), l_numericPath, Double__s_valueOf_1(l_result));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                if jr_tv(jt(jb(jt((jx(jm_contains_1((jx(jm_p_1(this, 2)) or_break jbody), jr_str(".DraggableSliderControl::"))) or_break jbody)) || jt((jb(jt(jb(jt((jx(jm_equals_1(jr_str("="), (jx(jm_p_1(this, 1)) or_break jbody))) or_break jbody)) && jt((jb(jt((jx(jm_contains_1((jx(jm_p_1(this, 2)) or_break jbody), jr_str("/"))) or_break jbody)) || jt((jx(jm_contains_1((jx(jm_p_1(this, 2)) or_break jbody), jr_str("ExtendedMath::"))) or_break jbody))))))) && jt(jb(jf(l_result) != jf(Math__s_rint_1(l_result))))))))), jfm) {
                    jm_put_2((jx(jgetf_sliderNumbers(GDInstruction__uget_state(this))) or_break jbody), l_numericPath, Double__s_valueOf_1(l_result));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                } else {
                    jm_remove_1((jx(jgetf_sliderNumbers(GDInstruction__uget_state(this))) or_break jbody), l_numericPath);
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                }
                if jr_tv(jt(l_accumulate), jfm) {
                    l_written: i64 = jm_doubleValue_0(((jx(jm_get_2(GDInstruction__uget_variables(this), GDInstruction__uget_scene(this), l_numericPath)) or_break jbody)));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    jm_put_2((jx(jgetf_sceneFractions(GDInstruction__uget_state(this))) or_break jbody), l_numericPath, Double__s_valueOf_1(jd(jf(l_result) - jf(l_written))));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                } else {
                    jm_remove_1((jx(jgetf_sceneFractions(GDInstruction__uget_state(this))) or_break jbody), l_numericPath);
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                }
                { return 1; }
            jfall_53 = true; }
            if jfall_53 || jr_seq(jswitch_53, jr_str("SetNumberVariable")) {
                if jr_tv(jt(jb(jt((jx(jm_contains_1(l_name, jr_str("]."))) or_break jbody)) && jt(jb((jx(String__m_indexOfChar_1(l_name, 91)) or_break jbody) > 0)))), jfm) {
                    l_field: i64 = jr_own(jm_structurePath_1(this, l_name)); defer jr_ldrop(&l_field);
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    l_root: i64 = jr_own(jm_owner_1(this, l_field)); defer jr_ldrop(&l_root);
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    l_priorChildValue: i64 = (jd(0.0) if jt((jx(jm_equals_1(jr_str("="), (jx(jm_p_1(this, 1)) or_break jbody))) or_break jbody)) else jm_numericVariable_2(this, l_root, l_field));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    jm_set_3(GDInstruction__uget_variables(this), l_root, l_field, (jx(Double__s_valueOf_1(jm_adjusted_2(this, l_priorChildValue, 1))) or_break jbody));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    { return 1; }
                }
                if jr_tv(jt(jb(jt((jb(jt(jb(jt((jx(jm_contains_1(l_name, jr_str("."))) or_break jbody)) && jt(jnot((jx(jm_startsWith_1(l_name, jr_str("this."))) or_break jbody))))) && jt((jx(jm_has_2(GDInstruction__uget_variables(this), (jx(jm_owner_1(this, l_name)) or_break jbody), (jx(jm_substring_2(l_name, 0, (jx(String__m_indexOfChar_1(l_name, 46)) or_break jbody))) or_break jbody))) or_break jbody))))) || jt((jb(jt(jb(jt(jb((jx(String__m_indexOfChar_1(l_name, 91)) or_break jbody) > 0)) && jt((jx(jm_endsWith_1(l_name, jr_str("]"))) or_break jbody)))) && jt((jx(jm_has_2(GDInstruction__uget_variables(this), (jx(jm_owner_1(this, l_name)) or_break jbody), (jx(jm_substring_2(l_name, 0, (jx(String__m_indexOfChar_1(l_name, 91)) or_break jbody))) or_break jbody))) or_break jbody))))))), jfm) {
                    l_path: i64 = jr_own(jm_structurePath_1(this, l_name)); defer jr_ldrop(&l_path);
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    l_variableOwner: i64 = jr_own(jm_owner_1(this, l_path)); defer jr_ldrop(&l_variableOwner);
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    l_oldValue: i64 = (jd(0.0) if jt((jx(jm_equals_1(jr_str("="), (jx(jm_p_1(this, 1)) or_break jbody))) or_break jbody)) else jm_numericVariable_2(this, l_variableOwner, l_path));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    jm_set_3(GDInstruction__uget_variables(this), l_variableOwner, l_path, (jx(Double__s_valueOf_1(jm_adjusted_2(this, l_oldValue, 1))) or_break jbody));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    { return 1; }
                }
                if jr_tv(jt(jb(jt((jx(jm_equals_1(jr_str("="), (jx(jm_p_1(this, 1)) or_break jbody))) or_break jbody)) && jt((jx(jm_has_2(GDInstruction__uget_variables(this), (jx(jm_owner_1(this, l_name)) or_break jbody), l_name)) or_break jbody)))), jfm) {
                    jm_set_3(GDInstruction__uget_variables(this), (jx(jm_owner_1(this, l_name)) or_break jbody), l_name, (jx(Double__s_valueOf_1(jm_n_1(this, 2))) or_break jbody));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    { return 1; }
                }
                l_previous = jm_doubleValue_0(jm_getOrDefault_2((jx(jgetf_eventNumbers(GDInstruction__uget_state(this))) or_break jbody), l_name, Double__s_valueOf_1(jd(0.0))));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                l_operand = jm_n_1(this, 2);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                jsw_67: {
                    jswitch_67 := jr_own((jx(jm_p_1(this, 1)) or_break jbody)); defer jr_ldrop(&jswitch_67); jr_tpop(jfm);
                    if jr_seq(jswitch_67, jr_str("+")) {
                        jm_put_2((jx(jgetf_eventNumbers(GDInstruction__uget_state(this))) or_break jbody), l_name, Double__s_valueOf_1(jd(jf(l_previous) + jf(l_operand))));
                        jr_tpop(jfm);
                        if jexc != 0 { return 0; }
                        { break jsw_67; }
                    } else if jr_seq(jswitch_67, jr_str("-")) {
                        jm_put_2((jx(jgetf_eventNumbers(GDInstruction__uget_state(this))) or_break jbody), l_name, Double__s_valueOf_1(jd(jf(l_previous) - jf(l_operand))));
                        jr_tpop(jfm);
                        if jexc != 0 { return 0; }
                        { break jsw_67; }
                    } else if jr_seq(jswitch_67, jr_str("*")) {
                        jm_put_2((jx(jgetf_eventNumbers(GDInstruction__uget_state(this))) or_break jbody), l_name, Double__s_valueOf_1(jd(jf(l_previous) * jf(l_operand))));
                        jr_tpop(jfm);
                        if jexc != 0 { return 0; }
                        { break jsw_67; }
                    } else if jr_seq(jswitch_67, jr_str("/")) {
                        jm_put_2((jx(jgetf_eventNumbers(GDInstruction__uget_state(this))) or_break jbody), l_name, Double__s_valueOf_1(jd(jf(l_previous) / jf(l_operand))));
                        jr_tpop(jfm);
                        if jexc != 0 { return 0; }
                        { break jsw_67; }
                    } else {
                        jm_put_2((jx(jgetf_eventNumbers(GDInstruction__uget_state(this))) or_break jbody), l_name, Double__s_valueOf_1(l_operand));
                        jr_tpop(jfm);
                        if jexc != 0 { return 0; }
                    }
                }
                { return 1; }
            jfall_53 = true; }
            if jfall_53 || jr_seq(jswitch_53, jr_str("PinchGesture::IsPinching")) {
                { return jr_tv(jb(GDInstruction__uget_inverted(this) != jm_pinching_0(GDInstruction__uget_state(this))), jfm); }
            jfall_53 = true; }
            if jfall_53 || jr_seq(jswitch_53, jr_str("TouchX")) || jr_seq(jswitch_53, jr_str("TouchY")) {
                l_horizontal = jm_equals_1(GDInstruction__uget_type(this), jr_str("TouchX"));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                { return jr_tv(jb(GDInstruction__uget_inverted(this) != jm_matches_2(this, jl2d(ji((jx(jm_touchCoordinate_2(GDInstruction__uget_state(this), jr_d2i((jx(jm_n_1(this, 1)) or_break jbody)), l_horizontal)) or_break jbody) + (((jx(jm_cameraLeft_1(GDInstruction__uget_state(this), (jx(jm_s_1(this, 4)) or_break jbody))) or_break jbody) if jt(l_horizontal) else (jx(jm_cameraTop_1(GDInstruction__uget_state(this), (jx(jm_s_1(this, 4)) or_break jbody))) or_break jbody))))), 2)), jfm); }
            jfall_53 = true; }
            if jfall_53 || jr_seq(jswitch_53, jr_str("HasTouchEnded")) {
                { return jr_tv(jb(GDInstruction__uget_inverted(this) != jm_ended_1(GDInstruction__uget_state(this), jr_d2i((jx(jm_n_1(this, 1)) or_break jbody)))), jfm); }
            jfall_53 = true; }
            if jfall_53 || jr_seq(jswitch_53, jr_str("SystemInfo::HasTouchScreen")) {
                jr_lset(&l_touchScreenFactory, TouchScreenFactory__s_getInstance_0());
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                { return jr_tv(jb(GDInstruction__uget_inverted(this) != (jb(jt((jx(jm_isTouch_0(l_touchScreenFactory)) or_break jbody)) && jt((jb(jt(jnot((jx(jm_isFingerControls_0((jx(GDConfig__s_getInstance_0()) or_break jbody))) or_break jbody))) || jt(jb((jx(jm_getTouchScreenType_0(l_touchScreenFactory)) or_break jbody) != jgetf_NOTOUCH(TouchScreenTypesFactory__s_getInstance_0()))))))))), jfm); }
            jfall_53 = true; }
            if jfall_53 || jr_seq(jswitch_53, jr_str("SystemInfo::IsPreview")) {
                { return jr_tv(GDInstruction__uget_inverted(this), jfm); }
            jfall_53 = true; }
            if jfall_53 || jr_seq(jswitch_53, jr_str("AnyKeyReleased")) {
                { return jr_tv(jb(GDInstruction__uget_inverted(this) != jm_anyKeyReleased_0(GDInstruction__uget_state(this))), jfm); }
            jfall_53 = true; }
            if jfall_53 || jr_seq(jswitch_53, jr_str("VoiceRecognition::StartListening")) {
                jm_listen_1((jx(jgetf_voiceRecognition(GDInstruction__uget_state(this))) or_break jbody), (jx(jm_s_1(this, 1)) or_break jbody));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                { return 1; }
            jfall_53 = true; }
            if jfall_53 || jr_seq(jswitch_53, jr_str("VoiceRecognition::OnSuccess")) {
                { return jr_tv(jb(GDInstruction__uget_inverted(this) != jm_success_0((jx(jgetf_voiceRecognition(GDInstruction__uget_state(this))) or_break jbody))), jfm); }
            jfall_53 = true; }
            if jfall_53 || jr_seq(jswitch_53, jr_str("VoiceRecognition::OnError")) {
                { return jr_tv(jb(GDInstruction__uget_inverted(this) != jm_failed_0((jx(jgetf_voiceRecognition(GDInstruction__uget_state(this))) or_break jbody))), jfm); }
            jfall_53 = true; }
            if jfall_53 || jr_seq(jswitch_53, jr_str("Gamepads::C_Any_Button_pressed")) {
                { return jr_tv(jb(GDInstruction__uget_inverted(this) != jm_buttonHeld_2(GDInstruction__uget_state(this), jr_d2i((jx(jm_n_1(this, 1)) or_break jbody)), jr_str(""))), jfm); }
            jfall_53 = true; }
            if jfall_53 || jr_seq(jswitch_53, jr_str("Gamepads::C_Button_released")) {
                { return jr_tv(jb(GDInstruction__uget_inverted(this) != jm_buttonReleased_2(GDInstruction__uget_state(this), jr_d2i((jx(jm_n_1(this, 1)) or_break jbody)), (jx(jm_s_1(this, 2)) or_break jbody))), jfm); }
            jfall_53 = true; }
            if jfall_53 || jr_seq(jswitch_53, jr_str("SpriteMultitouchJoystick::StickForce")) || jr_seq(jswitch_53, jr_str("SpriteMultitouchJoystick::StickAngle")) {
                { return jr_tv(jb(GDInstruction__uget_inverted(this) != GDInstructionOperands__s_compare_3((jx(jm_touchStick_3(GDInstruction__uget_state(this), jr_d2i((jx(jm_n_1(this, 3)) or_break jbody)), (jx(jm_s_1(this, 4)) or_break jbody), (jx(jm_endsWith_1(GDInstruction__uget_type(this), jr_str("StickAngle"))) or_break jbody))) or_break jbody), (jx(jm_p_1(this, 1)) or_break jbody), (jx(jm_n_1(this, 2)) or_break jbody))), jfm); }
            jfall_53 = true; }
            if jfall_53 || jr_seq(jswitch_53, jr_str("Gamepads::StickForce")) {
                { return jr_tv(jb(GDInstruction__uget_inverted(this) != GDInstructionOperands__s_compare_3((jx(jm_stick_3(GDInstruction__uget_state(this), jr_d2i((jx(jm_n_1(this, 3)) or_break jbody)), (jx(jm_s_1(this, 4)) or_break jbody), 0)) or_break jbody), (jx(jm_p_1(this, 1)) or_break jbody), (jx(jm_n_1(this, 2)) or_break jbody))), jfm); }
            jfall_53 = true; }
            if jfall_53 || jr_seq(jswitch_53, jr_str("Gamepads::IsButtonJustPressed")) {
                { return jr_tv(jb(GDInstruction__uget_inverted(this) != jm_gamepadJustPressed_2(GDInstruction__uget_state(this), jr_d2i((jx(jm_n_1(this, 1)) or_break jbody)), (jx(jm_s_1(this, 2)) or_break jbody))), jfm); }
            jfall_53 = true; }
            if jfall_53 || jr_seq(jswitch_53, jr_str("Gamepads::C_any_button_released")) {
                { return jr_tv(jb(GDInstruction__uget_inverted(this) != jm_anyGamepadButtonReleased_1(GDInstruction__uget_state(this), jr_d2i((jx(jm_n_1(this, 1)) or_break jbody)))), jfm); }
            jfall_53 = true; }
            if jfall_53 || jr_seq(jswitch_53, jr_str("SpriteMultitouchJoystick::HasTouchStartedOnScreenSide")) {
                { return jr_tv(jb(GDInstruction__uget_inverted(this) != jm_touchBeganOnSide_2(GDInstruction__uget_state(this), (jx(jm_equalsIgnoreCase_1(jr_str("Left"), (jx(jm_s_1(this, 2)) or_break jbody))) or_break jbody), (jx(jm_SceneWindowWidth_0(GDInstruction__uget_util(this))) or_break jbody))), jfm); }
            jfall_53 = true; }
            if jfall_53 || jr_seq(jswitch_53, jr_str("Player::IsSteppingOnFloor")) {
                if true {
                    l_end: i64 = ji(jr_alen(GDInstruction__uget_parameters(this)) - 1);
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    l_animationIndex: i64 = Integer__s_parseInt_1((jx(jm_p_1(this, l_end)) or_break jbody));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    jm_collect_2(this, (jx(jm_p_1(this, 1)) or_break jbody), GDInstruction__uget_selection(this));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    if true {
                        jiterable_68 := jr_own(GDInstruction__uget_selection(this)); defer jr_ldrop(&jiterable_68); jr_tpop(jfm);
                        jiterator_68 := jr_own(jm_iterator_0(jiterable_68)); defer jr_ldrop(&jiterator_68); jr_tpop(jfm);
                        for jexc == 0 && jr_tv(jm_hasNext_0(jiterator_68), jfm) != 0 {
                            l_player: i64 = jr_own(jm_next_0(jiterator_68)); defer jr_ldrop(&l_player); jr_tpop(jfm);
                            if jexc != 0 { break; }
                        if jr_tv(jt(jb(jt(jnot((jx(jm_grounded_1((jx(jgetf_platforms(GDInstruction__uget_state(this))) or_break jbody), l_player)) or_break jbody))) || jt(jnot((jx(jm_equals_1(jm_p_1(this, l_animationIndex), (jx(jm_getAnimationFromIndex_1(jgetf_gdObject(l_player), (jx(jgetf_animation(jgetf_gdObject(l_player))) or_break jbody))) or_break jbody))) or_break jbody))))), jfm) {
                            { continue; }
                        }
                        l_frame: i64 = jm_getFrame_0((jx(jm_getIndexedAnimationInterface_0(l_player)) or_break jbody));
                        jr_tpop(jfm);
                        if jexc != 0 { return 0; }
                        if true {
                            l_i: i64 = ji(l_animationIndex + 1); jr_tpop(jfm);
                            jfirst_69 := true;
                            for {
                                if !jfirst_69 {
                                    l_i = ji(l_i + 1); jr_tpop(jfm);
                                }
                                jfirst_69 = false;
                                if !jr_tv(jt(jb(l_i < l_end)), jfm) { break; }
                            if jr_tv(jt(jb(l_frame == (jx(Integer__s_parseInt_1((jx(jm_p_1(this, l_i)) or_break jbody))) or_break jbody))), jfm) {
                                { return jr_tv(jnot(GDInstruction__uget_inverted(this)), jfm); }
                            }
                            }
                        }
                        }
                    }
                    if jexc != 0 { return 0; }
                    { return jr_tv(GDInstruction__uget_inverted(this), jfm); }
                }
            jfall_53 = true; }
            if jfall_53 || jr_seq(jswitch_53, jr_str("MousePointerLock::RequestPointerLock")) {
                jm_request_2((jx(jgetf_relativePointer(GDInstruction__uget_state(this))) or_break jbody), (jx(jm_MouseX_0(GDInstruction__uget_util(this))) or_break jbody), (jx(jm_MouseY_0(GDInstruction__uget_util(this))) or_break jbody));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                { return 1; }
            jfall_53 = true; }
            if jfall_53 || jr_seq(jswitch_53, jr_str("MousePointerLock::ExitPointerLock")) {
                jm_exit_0((jx(jgetf_relativePointer(GDInstruction__uget_state(this))) or_break jbody));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                { return 1; }
            jfall_53 = true; }
            if jfall_53 || jr_seq(jswitch_53, jr_str("MousePointerLock::isPointerActuallyLocked")) {
                { return jr_tv(GDInstruction__uget_inverted(this), jfm); }
            jfall_53 = true; }
            if jfall_53 || jr_seq(jswitch_53, jr_str("MousePointerLock::isPointerLockUnavailable")) {
                { return jr_tv(jnot(GDInstruction__uget_inverted(this)), jfm); }
            jfall_53 = true; }
            if jfall_53 || jr_seq(jswitch_53, jr_str("MousePointerLock::isPointerLocked")) || jr_seq(jswitch_53, jr_str("MousePointerLock::isEmulatingPointerLock")) {
                { return jr_tv(jb(GDInstruction__uget_inverted(this) != jm_active_0((jx(jgetf_relativePointer(GDInstruction__uget_state(this))) or_break jbody))), jfm); }
            jfall_53 = true; }
            if jfall_53 || jr_seq(jswitch_53, jr_str("MousePointerLock::IsMoving")) {
                jm_hover_2((jx(jgetf_relativePointer(GDInstruction__uget_state(this))) or_break jbody), (jx(jm_MouseX_0(GDInstruction__uget_util(this))) or_break jbody), (jx(jm_MouseY_0(GDInstruction__uget_util(this))) or_break jbody));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                { return jr_tv(jb(GDInstruction__uget_inverted(this) != (jb(jt(jb(jf(jgetf_dx(jgetf_relativePointer(GDInstruction__uget_state(this)))) != jf(jd(0.0)))) || jt(jb(jf(jgetf_dy(jgetf_relativePointer(GDInstruction__uget_state(this)))) != jf(jd(0.0))))))), jfm); }
            jfall_53 = true; }
            if jfall_53 || jr_seq(jswitch_53, jr_str("MousePointerLock::MovementX")) || jr_seq(jswitch_53, jr_str("MousePointerLock::MovementY")) {
                jm_hover_2((jx(jgetf_relativePointer(GDInstruction__uget_state(this))) or_break jbody), (jx(jm_MouseX_0(GDInstruction__uget_util(this))) or_break jbody), (jx(jm_MouseY_0(GDInstruction__uget_util(this))) or_break jbody));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                { return jr_tv(jb(GDInstruction__uget_inverted(this) != jm_matches_2(this, ((jx(jgetf_dx(jgetf_relativePointer(GDInstruction__uget_state(this)))) or_break jbody) if jt(jm_endsWith_1(GDInstruction__uget_type(this), jr_str("MovementX"))) else (jx(jgetf_dy(jgetf_relativePointer(GDInstruction__uget_state(this)))) or_break jbody)), 1)), jfm); }
            jfall_53 = true; }
            if jfall_53 || jr_seq(jswitch_53, jr_str("MousePointerLock::TouchSpeedFactor")) {
                { return jr_tv(jb(GDInstruction__uget_inverted(this) != jm_matches_2(this, (jx(jgetf_touchSpeed(jgetf_relativePointer(GDInstruction__uget_state(this)))) or_break jbody), 1)), jfm); }
            jfall_53 = true; }
            if jfall_53 || jr_seq(jswitch_53, jr_str("MousePointerLock::SetMovementX")) {
                jsetf_dx(jgetf_relativePointer(GDInstruction__uget_state(this)), (jx(jm_adjusted_2(this, (jx(jgetf_dx(jgetf_relativePointer(GDInstruction__uget_state(this)))) or_break jbody), 1)) or_break jbody));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                { return 1; }
            jfall_53 = true; }
            if jfall_53 || jr_seq(jswitch_53, jr_str("MousePointerLock::SetMovementY")) {
                jsetf_dy(jgetf_relativePointer(GDInstruction__uget_state(this)), (jx(jm_adjusted_2(this, (jx(jgetf_dy(jgetf_relativePointer(GDInstruction__uget_state(this)))) or_break jbody), 1)) or_break jbody));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                { return 1; }
            jfall_53 = true; }
            if jfall_53 || jr_seq(jswitch_53, jr_str("MousePointerLock::SetTouchSpeedFactor")) {
                jsetf_touchSpeed(jgetf_relativePointer(GDInstruction__uget_state(this)), (jx(jm_adjusted_2(this, (jx(jgetf_touchSpeed(jgetf_relativePointer(GDInstruction__uget_state(this)))) or_break jbody), 1)) or_break jbody));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                { return 1; }
            jfall_53 = true; }
            if jfall_53 || jr_seq(jswitch_53, jr_str("CursorMovement::CursorIsMoving")) {
                { return jr_tv(jb(GDInstruction__uget_inverted(this) != jm_cursorMoving_2(GDInstruction__uget_state(this), (jx(jm_MouseX_0(GDInstruction__uget_util(this))) or_break jbody), (jx(jm_MouseY_0(GDInstruction__uget_util(this))) or_break jbody))), jfm); }
            jfall_53 = true; }
            if jfall_53 || jr_seq(jswitch_53, jr_str("CursorMovement::CursorStayStill")) {
                { return jr_tv(jb(GDInstruction__uget_inverted(this) != jm_cursorStill_3(GDInstruction__uget_state(this), (jx(jm_MouseX_0(GDInstruction__uget_util(this))) or_break jbody), (jx(jm_MouseY_0(GDInstruction__uget_util(this))) or_break jbody), (jx(jm_n_1(this, 1)) or_break jbody))), jfm); }
            jfall_53 = true; }
            if jfall_53 || jr_seq(jswitch_53, jr_str("Gamepads::C_Controller_X_is_connected")) {
                { return jr_tv(jb(GDInstruction__uget_inverted(this) != jnot(jm_isEmpty_0((jx(jm_gamepadType_1(GDInstruction__uget_state(this), jr_d2i((jx(jm_n_1(this, 1)) or_break jbody)))) or_break jbody)))), jfm); }
            jfall_53 = true; }
            if jfall_53 || jr_seq(jswitch_53, jr_str("Gamepads::C_Controller_type")) {
                if true {
                    l_controllerPlayer: i64 = jm_n_1(this, 1);
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    l_controllerType: i64 = jr_own(jm_s_1(this, 2)); defer jr_ldrop(&l_controllerType);
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    if jr_tv(jt(jb(jt(jb(jt(jb(jt(jb(jf(l_controllerPlayer) < jf(jd(1.0)))) || jt(jb(jf(l_controllerPlayer) > jf(jd(5.0)))))) || jt(jb(jf(l_controllerPlayer) != jf(jl2d(jr_d2i(l_controllerPlayer))))))) || jt((jx(jm_isEmpty_0(l_controllerType)) or_break jbody)))), jfm) {
                        { return jr_tv(GDInstruction__uget_inverted(this), jfm); }
                    }
                    l_controllerName: i64 = jr_own(jm_gamepadType_1(GDInstruction__uget_state(this), jr_d2i(l_controllerPlayer))); defer jr_ldrop(&l_controllerName);
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    l_length: i64 = jm_length_0(l_controllerType);
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    if true {
                        l_offset: i64 = 0; jr_tpop(jfm);
                        jfirst_70 := true;
                        for {
                            if !jfirst_70 {
                                l_offset = ji(l_offset + 1); jr_tpop(jfm);
                            }
                            jfirst_70 = false;
                            if !jr_tv(jt(jb(l_offset <= ji((jx(jm_length_0(l_controllerName)) or_break jbody) - l_length))), jfm) { break; }
                        if jr_tv(jt((jx(jm_regionMatches_5(l_controllerName, 1, l_offset, l_controllerType, 0, l_length)) or_break jbody)), jfm) {
                            { return jr_tv(jnot(GDInstruction__uget_inverted(this)), jfm); }
                        }
                        }
                    }
                    { return jr_tv(GDInstruction__uget_inverted(this), jfm); }
                }
            jfall_53 = true; }
            if jfall_53 || jr_seq(jswitch_53, jr_str("Gamepads::C_Axis_pushed")) || jr_seq(jswitch_53, jr_str("SpriteMultitouchJoystick::IsDirectionPushed4Way")) {
                { return jr_tv(jb(GDInstruction__uget_inverted(this) != jm_held_1(GDInstruction__uget_state(this), (jx(jm_s_1(this, 3)) or_break jbody))), jfm); }
            jfall_53 = true; }
            if jfall_53 || jr_seq(jswitch_53, jr_str("Gamepads::C_Button_pressed")) {
                if jr_tv(jt(jb((jx(jm_gamepadCount_0(GDInstruction__uget_state(this))) or_break jbody) > 0)), jfm) {
                    { return jr_tv(jb(GDInstruction__uget_inverted(this) != jm_buttonHeld_2(GDInstruction__uget_state(this), jr_d2i((jx(jm_n_1(this, 1)) or_break jbody)), (jx(jm_s_1(this, 2)) or_break jbody))), jfm); }
                }
                { return jr_tv(jb(GDInstruction__uget_inverted(this) != jm_held_1(GDInstruction__uget_state(this), (jx(jm_s_1(this, 2)) or_break jbody))), jfm); }
            jfall_53 = true; }
            if jfall_53 || jr_seq(jswitch_53, jr_str("SpriteMultitouchJoystick::IsButtonPressed")) {
                { return jr_tv(jb(GDInstruction__uget_inverted(this) != jm_held_1(GDInstruction__uget_state(this), (jx(jm_s_1(this, 2)) or_break jbody))), jfm); }
            jfall_53 = true; }
            if jfall_53 || jr_seq(jswitch_53, jr_str("BackButton::onBackButtonPressed")) {
                { return jr_tv(jb(GDInstruction__uget_inverted(this) != jm_justPressed_1(GDInstruction__uget_state(this), jr_str("Escape"))), jfm); }
            jfall_53 = true; }
            if jfall_53 || jr_seq(jswitch_53, jr_str("KeyFromTextPressed")) || jr_seq(jswitch_53, jr_str("KeyPressed")) {
                { return jr_tv(jb(GDInstruction__uget_inverted(this) != jm_held_1(GDInstruction__uget_state(this), (jx(jm_s_1(this, 1)) or_break jbody))), jfm); }
            jfall_53 = true; }
            if jfall_53 || jr_seq(jswitch_53, jr_str("DeviceVibration::StartVibration")) {
                jm_start_1((jx(jgetf_vibration(GDInstruction__uget_state(this))) or_break jbody), jr_d2i((jx(jm_n_1(this, 0)) or_break jbody)));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                { return 1; }
            jfall_53 = true; }
            if jfall_53 || jr_seq(jswitch_53, jr_str("DeviceVibration::StartVibrationPattern")) {
                jm_startPattern_1((jx(jgetf_vibration(GDInstruction__uget_state(this))) or_break jbody), (jx(jm_s_1(this, 0)) or_break jbody));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                { return 1; }
            jfall_53 = true; }
            if jfall_53 || jr_seq(jswitch_53, jr_str("SaveState::SetVariableSaveConfiguration")) {
                jm_configure_3((jx(jgetf_saves(GDInstruction__uget_state(this))) or_break jbody), (jx(jm_p_1(this, 1)) or_break jbody), jb(jt((jx(jm_equalsIgnoreCase_1(jr_str("yes"), (jx(jm_p_1(this, 2)) or_break jbody))) or_break jbody)) || jt((jx(Boolean__s_parseBoolean_1((jx(jm_p_1(this, 2)) or_break jbody))) or_break jbody))), (jx(jm_s_1(this, 3)) or_break jbody));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                { return 1; }
            jfall_53 = true; }
            if jfall_53 || jr_seq(jswitch_53, jr_str("SaveState::SaveJustSucceeded")) || jr_seq(jswitch_53, jr_str("SaveState::SaveJustFailed")) || jr_seq(jswitch_53, jr_str("SaveState::LoadJustSucceeded")) || jr_seq(jswitch_53, jr_str("SaveState::LoadJustFailed")) {
                { return jr_tv(jb(GDInstruction__uget_inverted(this) != jm_completed_3((jx(jgetf_saves(GDInstruction__uget_state(this))) or_break jbody), (jx(jm_startsWith_1(GDInstruction__uget_type(this), jr_str("SaveState::Save"))) or_break jbody), (jx(jm_endsWith_1(GDInstruction__uget_type(this), jr_str("Succeeded"))) or_break jbody), (jx(jm_frameIndex_0(GDInstruction__uget_state(this))) or_break jbody))), jfm); }
            jfall_53 = true; }
            if jfall_53 || jr_seq(jswitch_53, jr_str("SaveState::TimeSinceLastSave")) || jr_seq(jswitch_53, jr_str("SaveState::TimeSinceLastLoad")) {
                { return jr_tv(jb(GDInstruction__uget_inverted(this) != jm_matches_2(this, (jx(jm_elapsed_2((jx(jgetf_saves(GDInstruction__uget_state(this))) or_break jbody), (jx(jm_endsWith_1(GDInstruction__uget_type(this), jr_str("Save"))) or_break jbody), (jx(jm_sceneTime_0(GDInstruction__uget_state(this))) or_break jbody))) or_break jbody), 1)), jfm); }
            jfall_53 = true; }
            if jfall_53 || jr_seq(jswitch_53, jr_str("DeviceSensors::ActivateOrientationListener")) {
                jm_listenForOrientation_1(GDInstruction__uget_state(this), 1);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                { return 1; }
            jfall_53 = true; }
            if jfall_53 || jr_seq(jswitch_53, jr_str("DeviceSensors::DeactivateOrientationListener")) {
                jm_listenForOrientation_1(GDInstruction__uget_state(this), 0);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                { return 1; }
            jfall_53 = true; }
            if jfall_53 || jr_seq(jswitch_53, jr_str("DeviceSensors::OrientationSensorActive")) {
                { return jr_tv(jb(GDInstruction__uget_inverted(this) != jm_orientationActive_0(GDInstruction__uget_state(this))), jfm); }
            jfall_53 = true; }
            if jfall_53 || jr_seq(jswitch_53, jr_str("DeviceVibration::StopVibration")) {
                jm_stop_0((jx(jgetf_vibration(GDInstruction__uget_state(this))) or_break jbody));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                { return 1; }
            jfall_53 = true; }
            if jfall_53 || jr_seq(jswitch_53, jr_str("ResetTimer")) {
                jm_resetTimer_1(GDInstruction__uget_state(this), (jx(jm_s_1(this, 1)) or_break jbody));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                { return 1; }
            jfall_53 = true; }
            if jfall_53 || jr_seq(jswitch_53, jr_str("NoCollisionPoint")) || jr_seq(jswitch_53, jr_str("AnyCollisionPoint")) {
                if true {
                    l_requireHit: i64 = jm_equals_1(GDInstruction__uget_type(this), jr_str("AnyCollisionPoint"));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    l_pointX: i64 = jm_n_1(this, 1);
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    l_pointY: i64 = jm_n_1(this, 2);
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    jm_collect_2(this, l_name, GDInstruction__uget_selection(this));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    if true {
                        jiterable_71 := jr_own(GDInstruction__uget_selection(this)); defer jr_ldrop(&jiterable_71); jr_tpop(jfm);
                        jiterator_71 := jr_own(jm_iterator_0(jiterable_71)); defer jr_ldrop(&jiterator_71); jr_tpop(jfm);
                        for jexc == 0 && jr_tv(jm_hasNext_0(jiterator_71), jfm) != 0 {
                            l_candidate: i64 = jr_own(jm_next_0(jiterator_71)); defer jr_ldrop(&l_candidate); jr_tpop(jfm);
                            if jexc != 0 { break; }
                        if jr_tv(jt(jb(jt(jnot((jx(jm_isDestroyed_0(l_candidate)) or_break jbody))) && jt((jx(jm_contains_3(jgetf_platforms(GDInstruction__uget_state(this)), l_candidate, ji(Math__s_round_1(jd(jf(l_pointX) + jf(jd(jf(GDInstruction__uget_originX(this)) * jf(jr_dabs(jgetf_scaleX(jgetf_gdObject(l_candidate))))))))), ji(Math__s_round_1(jd(jf(l_pointY) + jf(jd(jf(GDInstruction__uget_originY(this)) * jf(jr_dabs((jx(jgetf_scaleY(jgetf_gdObject(l_candidate))) or_break jbody)))))))))) or_break jbody)))), jfm) {
                            { return jr_tv(jb(GDInstruction__uget_inverted(this) != l_requireHit), jfm); }
                        }
                        }
                    }
                    if jexc != 0 { return 0; }
                    { return jr_tv(jb(GDInstruction__uget_inverted(this) == l_requireHit), jfm); }
                }
            jfall_53 = true; }
            if jfall_53 || jr_seq(jswitch_53, jr_str("NoCursorOnVisibleObject")) || jr_seq(jswitch_53, jr_str("NoCursorOnObject")) || jr_seq(jswitch_53, jr_str("CursorOnAny")) {
                l_matchRequired = jm_equals_1(GDInstruction__uget_type(this), jr_str("CursorOnAny"));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                l_visibleOnly = jm_equals_1(GDInstruction__uget_type(this), jr_str("NoCursorOnVisibleObject"));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                jm_collect_2(this, l_name, GDInstruction__uget_selection(this));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                if true {
                    jiterable_72 := jr_own(GDInstruction__uget_selection(this)); defer jr_ldrop(&jiterable_72); jr_tpop(jfm);
                    jiterator_72 := jr_own(jm_iterator_0(jiterable_72)); defer jr_ldrop(&jiterator_72); jr_tpop(jfm);
                    for jexc == 0 && jr_tv(jm_hasNext_0(jiterator_72), jfm) != 0 {
                        l_candidate: i64 = jr_own(jm_next_0(jiterator_72)); defer jr_ldrop(&l_candidate); jr_tpop(jfm);
                        if jexc != 0 { break; }
                    if jr_tv(jt(jb(jt(l_visibleOnly) && jt(jnot((jx(jm_isVisible_0(l_candidate)) or_break jbody))))), jfm) {
                        { continue; }
                    }
                    if jr_tv(jt(jb(jt(jnot((jx(jm_isDestroyed_0(l_candidate)) or_break jbody))) && jt((jx(jm_overPointer_3(GDInstruction__uget_state(this), l_candidate, (jx(jm_MouseX_0(GDInstruction__uget_util(this))) or_break jbody), (jx(jm_MouseY_0(GDInstruction__uget_util(this))) or_break jbody))) or_break jbody)))), jfm) {
                        { return jr_tv(jb(GDInstruction__uget_inverted(this) != l_matchRequired), jfm); }
                    }
                    }
                }
                if jexc != 0 { return 0; }
                { return jr_tv(jb(GDInstruction__uget_inverted(this) == l_matchRequired), jfm); }
            jfall_53 = true; }
            if jfall_53 || jr_seq(jswitch_53, jr_str("NoJoystickPressed")) || jr_seq(jswitch_53, jr_str("SpriteMultitouchJoystick::SpriteMultitouchJoystick::IsPressed")) {
                jm_collect_2(this, l_name, GDInstruction__uget_selection(this));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                l_joystickPressed = 0;
                if true {
                    jiterable_73 := jr_own(GDInstruction__uget_selection(this)); defer jr_ldrop(&jiterable_73); jr_tpop(jfm);
                    jiterator_73 := jr_own(jm_iterator_0(jiterable_73)); defer jr_ldrop(&jiterator_73); jr_tpop(jfm);
                    for jexc == 0 && jr_tv(jm_hasNext_0(jiterator_73), jfm) != 0 {
                        l_joystick: i64 = jr_own(jm_next_0(jiterator_73)); defer jr_ldrop(&l_joystick); jr_tpop(jfm);
                        if jexc != 0 { break; }
                    if jr_tv(jt((jx(jm_pressing_1(GDInstruction__uget_state(this), l_joystick)) or_break jbody)), jfm) {
                        l_joystickPressed = 1;
                        jr_tpop(jfm);
                        { break; }
                    }
                    }
                }
                if jexc != 0 { return 0; }
                { return jr_tv(jb(GDInstruction__uget_inverted(this) != ((jnot(l_joystickPressed) if jt(jm_equals_1(jr_str("NoJoystickPressed"), GDInstruction__uget_type(this))) else l_joystickPressed))), jfm); }
            jfall_53 = true; }
            if jfall_53 || jr_seq(jswitch_53, jr_str("MouseButtonFromTextPressed")) || jr_seq(jswitch_53, jr_str("SourisBouton")) || jr_seq(jswitch_53, jr_str("MouseButtonPressed")) {
                { return jr_tv(jb(GDInstruction__uget_inverted(this) != jm_pointerDown_1(GDInstruction__uget_state(this), (jx(jm_s_1(this, 1)) or_break jbody))), jfm); }
            jfall_53 = true; }
            if jfall_53 || jr_seq(jswitch_53, jr_str("SwipeGesture::EnableSwipeDetection")) {
                jsetf_enabled((jx(jgetf_swipe(GDInstruction__uget_state(this))) or_break jbody), (jx(Boolean__s_parseBoolean_1((jx(jm_p_1(this, 1)) or_break jbody))) or_break jbody));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                if jr_tv(jt(jnot((jx(jgetf_enabled(jgetf_swipe(GDInstruction__uget_state(this)))) or_break jbody))), jfm) {
                    jsetf_active((jx(jgetf_swipe(GDInstruction__uget_state(this))) or_break jbody), 0);
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                }
                { return 1; }
            jfall_53 = true; }
            if jfall_53 || jr_seq(jswitch_53, jr_str("SwipeGesture::SetLayer")) {
                jsetf_layer((jx(jgetf_swipe(GDInstruction__uget_state(this))) or_break jbody), (jx(jm_s_1(this, 2)) or_break jbody));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                { return 1; }
            jfall_53 = true; }
            if jfall_53 || jr_seq(jswitch_53, jr_str("SwipeGesture::DrawSwipe")) {
                jm_collect_2(this, (jx(jm_p_1(this, 1)) or_break jbody), GDInstruction__uget_selection(this));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                if jr_tv(jt((jx(jgetf_active(jgetf_swipe(GDInstruction__uget_state(this)))) or_break jbody)), jfm) {
                    if true {
                        jiterable_74 := jr_own(GDInstruction__uget_selection(this)); defer jr_ldrop(&jiterable_74); jr_tpop(jfm);
                        jiterator_74 := jr_own(jm_iterator_0(jiterable_74)); defer jr_ldrop(&jiterator_74); jr_tpop(jfm);
                        for jexc == 0 && jr_tv(jm_hasNext_0(jiterator_74), jfm) != 0 {
                            l_painter: i64 = jr_own(jm_next_0(jiterator_74)); defer jr_ldrop(&l_painter); jr_tpop(jfm);
                            if jexc != 0 { break; }
                        if jr_tv(jt(jb(jisa(jclass((jx(jgetf_primitiveDrawing(l_painter)) or_break jbody)), jcid_GDPrimitiveDrawing))), jfm) {
                            l_swipe: i64 = jr_own(jgetf_swipe(GDInstruction__uget_state(this))); defer jr_ldrop(&l_swipe);
                            jr_tpop(jfm);
                            if jexc != 0 { return 0; }
                            jm_draw_6((jgetf_primitiveDrawing(l_painter)), 0, ji((jx(jgetf_x(l_swipe)) or_break jbody) - jm_getXP_0(l_painter)), ji((jx(jgetf_y(l_swipe)) or_break jbody) - jm_getYP_0(l_painter)), ji((jx(jgetf_lastX(l_swipe)) or_break jbody) - jm_getXP_0(l_painter)), ji((jx(jgetf_lastY(l_swipe)) or_break jbody) - (jx(jm_getYP_0(l_painter)) or_break jbody)), jr_d2i((jx(jm_n_1(this, 2)) or_break jbody)));
                            jr_tpop(jfm);
                            if jexc != 0 { return 0; }
                        }
                        }
                    }
                    if jexc != 0 { return 0; }
                }
                { return 1; }
            jfall_53 = true; }
            if jfall_53 || jr_seq(jswitch_53, jr_str("SwipeGesture::IsSwipeInProgress")) {
                { return jr_tv(jb(GDInstruction__uget_inverted(this) != jgetf_active(jgetf_swipe(GDInstruction__uget_state(this)))), jfm); }
            jfall_53 = true; }
            if jfall_53 || jr_seq(jswitch_53, jr_str("SwipeGesture::HasSwipeJustEnded")) {
                { return jr_tv(jb(GDInstruction__uget_inverted(this) != (jb(jm_frameIndex_0(GDInstruction__uget_state(this)) == jgetf_endFrame(jgetf_swipe(GDInstruction__uget_state(this)))))), jfm); }
            jfall_53 = true; }
            if jfall_53 || jr_seq(jswitch_53, jr_str("SwipeGesture::SwipeDirection_4way")) {
                { return jr_tv(jb(GDInstruction__uget_inverted(this) != jm_direction_1((jx(jgetf_swipe(GDInstruction__uget_state(this))) or_break jbody), (jx(jm_s_1(this, 1)) or_break jbody))), jfm); }
            jfall_53 = true; }
            if jfall_53 || jr_seq(jswitch_53, jr_str("SwipeGesture::Distance")) || jr_seq(jswitch_53, jr_str("SwipeGesture::Duration")) {
                { return jr_tv(jb(GDInstruction__uget_inverted(this) != jm_matches_2(this, (jx(jm_value_2((jx(jgetf_swipe(GDInstruction__uget_state(this))) or_break jbody), GDInstruction__uget_type(this), (jx(jm_sceneTime_0(GDInstruction__uget_state(this))) or_break jbody))) or_break jbody), 1)), jfm); }
            jfall_53 = true; }
            if jfall_53 || jr_seq(jswitch_53, jr_str("AnyKeyPressed")) {
                { return jr_tv(jb(GDInstruction__uget_inverted(this) != jm_anyKeyPressed_0(GDInstruction__uget_state(this))), jfm); }
            jfall_53 = true; }
            if jfall_53 || jr_seq(jswitch_53, jr_str("NbObjet")) {
                { return jr_tv(jb(GDInstruction__uget_inverted(this) != jm_matches_2(this, (jx(jl2d(jm_countInstances_2(this, l_name, jb((jx(jr_alen(GDInstruction__uget_instanceFilters(this))) or_break jbody) > 0)))) or_break jbody), 1)), jfm); }
            jfall_53 = true; }
            if jfall_53 || jr_seq(jswitch_53, jr_str("KeyReleased")) {
                { return jr_tv(jb(GDInstruction__uget_inverted(this) != jm_justReleased_1(GDInstruction__uget_state(this), (jx(jm_s_1(this, 1)) or_break jbody))), jfm); }
            jfall_53 = true; }
            if jfall_53 || jr_seq(jswitch_53, jr_str("MouseButtonReleased")) {
                { return jr_tv(jb(GDInstruction__uget_inverted(this) != jm_pointerReleased_1(GDInstruction__uget_state(this), (jx(jm_s_1(this, 1)) or_break jbody))), jfm); }
            jfall_53 = true; }
            if jfall_53 || jr_seq(jswitch_53, jr_str("Physics2::GravityY")) {
                jm_changeGravityY_1((jx(jm_physics_0(GDInstruction__uget_state(this))) or_break jbody), this);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                { return 1; }
            jfall_53 = true; }
            if jfall_53 || jr_seq(jswitch_53, jr_str("Physics2::PrismaticJointLimitsEnabled")) || jr_seq(jswitch_53, jr_str("Physics2::PrismaticJointMotorEnabled")) || jr_seq(jswitch_53, jr_str("Physics2::RevoluteJointLimitsEnabled")) || jr_seq(jswitch_53, jr_str("Physics2::RevoluteJointMotorEnabled")) || jr_seq(jswitch_53, jr_str("Physics2::WheelJointMotorEnabled")) {
                { return jr_tv(jb(GDInstruction__uget_inverted(this) != (jb(jf(jm_jointValue_2((jx(jm_physics_0(GDInstruction__uget_state(this))) or_break jbody), (jx(jm_substring_1(GDInstruction__uget_type(this), (jx(jm_length_0(jr_str("Physics2::"))) or_break jbody))) or_break jbody), jr_d2i((jx(jm_n_1(this, 2)) or_break jbody)))) != jf(jd(0.0))))), jfm); }
            jfall_53 = true; }
            if jfall_53 || jr_seq(jswitch_53, jr_str("Physics2::DistanceJointDampingRatio")) || jr_seq(jswitch_53, jr_str("Physics2::DistanceJointFrequency")) || jr_seq(jswitch_53, jr_str("Physics2::DistanceJointLength")) || jr_seq(jswitch_53, jr_str("Physics2::EnablePrismaticJointLimits")) || jr_seq(jswitch_53, jr_str("Physics2::EnablePrismaticJointMotor")) || jr_seq(jswitch_53, jr_str("Physics2::EnableRevoluteJointMotor")) || jr_seq(jswitch_53, jr_str("Physics2::EnableWheelJointMotor")) || jr_seq(jswitch_53, jr_str("Physics2::FrictionJointMaxForce")) || jr_seq(jswitch_53, jr_str("Physics2::FrictionJointMaxTorque")) || jr_seq(jswitch_53, jr_str("Physics2::GearJointRatio")) || jr_seq(jswitch_53, jr_str("Physics2::MotorJointAngularOffset")) || jr_seq(jswitch_53, jr_str("Physics2::MotorJointCorrectionFactor")) || jr_seq(jswitch_53, jr_str("Physics2::MotorJointMaxForce")) || jr_seq(jswitch_53, jr_str("Physics2::MotorJointMaxTorque")) || jr_seq(jswitch_53, jr_str("Physics2::MotorJointOffset")) || jr_seq(jswitch_53, jr_str("Physics2::MouseJointDampingRatio")) || jr_seq(jswitch_53, jr_str("Physics2::MouseJointFrequency")) || jr_seq(jswitch_53, jr_str("Physics2::MouseJointMaxForce")) || jr_seq(jswitch_53, jr_str("Physics2::PrismaticJointLimits")) || jr_seq(jswitch_53, jr_str("Physics2::PrismaticJointMaxMotorForce")) || jr_seq(jswitch_53, jr_str("Physics2::PrismaticJointMotorSpeed")) || jr_seq(jswitch_53, jr_str("Physics2::RevoluteJointLimits")) || jr_seq(jswitch_53, jr_str("Physics2::RevoluteJointMaxMotorTorque")) || jr_seq(jswitch_53, jr_str("Physics2::RopeJointMaxLength")) || jr_seq(jswitch_53, jr_str("Physics2::WeldJointDampingRatio")) || jr_seq(jswitch_53, jr_str("Physics2::WeldJointFrequency")) || jr_seq(jswitch_53, jr_str("Physics2::WheelJointDampingRatio")) || jr_seq(jswitch_53, jr_str("Physics2::WheelJointFrequency")) || jr_seq(jswitch_53, jr_str("Physics2::RevoluteJointMotorSpeed")) || jr_seq(jswitch_53, jr_str("Physics2::EnableRevoluteJointLimits")) || jr_seq(jswitch_53, jr_str("Physics2::WheelJointMaxMotorTorque")) || jr_seq(jswitch_53, jr_str("Physics2::WheelJointMotorSpeed")) {
                jm_adjustJoint_2((jx(jm_physics_0(GDInstruction__uget_state(this))) or_break jbody), GDInstruction__uget_type(this), this);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                { return 1; }
            jfall_53 = true; }
            if jfall_53 || jr_seq(jswitch_53, jr_str("Physics2::Gravity")) {
                jm_gravity_2((jx(jm_physics_0(GDInstruction__uget_state(this))) or_break jbody), (jx(jm_n_1(this, 2)) or_break jbody), (jx(jm_n_1(this, 3)) or_break jbody));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                { return 1; }
            jfall_53 = true; }
            if jfall_53 || jr_seq(jswitch_53, jr_str("Physics2::TimeScale")) {
                jm_timeScale_1((jx(jm_physics_0(GDInstruction__uget_state(this))) or_break jbody), (jx(jm_n_1(this, 2)) or_break jbody));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                { return 1; }
            jfall_53 = true; }
            if jfall_53 || jr_seq(jswitch_53, jr_str("Physics2::JointReactionForce")) {
                { return jr_tv(jb(GDInstruction__uget_inverted(this) != jm_matches_2(this, (jx(jm_reactionForce_1((jx(jm_physics_0(GDInstruction__uget_state(this))) or_break jbody), jr_d2i((jx(jm_n_1(this, 2)) or_break jbody)))) or_break jbody), 3)), jfm); }
            jfall_53 = true; }
            if jfall_53 || jr_seq(jswitch_53, jr_str("Physics2::MouseJointTarget")) {
                jm_target_3((jx(jm_physics_0(GDInstruction__uget_state(this))) or_break jbody), jr_d2i((jx(jm_n_1(this, 2)) or_break jbody)), (jx(jm_n_1(this, 3)) or_break jbody), (jx(jm_n_1(this, 4)) or_break jbody));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                { return 1; }
            jfall_53 = true; }
            if jfall_53 || jr_seq(jswitch_53, jr_str("Physics2::Remove joint")) {
                jm_remove_1((jx(jm_physics_0(GDInstruction__uget_state(this))) or_break jbody), jr_d2i((jx(jm_n_1(this, 2)) or_break jbody)));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                { return 1; }
            jfall_53 = true; }
            if jfall_53 || jr_seq(jswitch_53, jr_str("HasAnyTouchOrMouseStarted")) || jr_seq(jswitch_53, jr_str("HasAnyTouchStarted")) {
                { return jr_tv(jb(GDInstruction__uget_inverted(this) != jgetf_touchStarted(GDInstruction__uget_state(this))), jfm); }
            jfall_53 = true; }
            if jfall_53 || jr_seq(jswitch_53, jr_str("KeyFromTextJustPressed")) {
                { return jr_tv(jb(GDInstruction__uget_inverted(this) != jm_justPressed_1(GDInstruction__uget_state(this), (jx(jm_s_1(this, 1)) or_break jbody))), jfm); }
            jfall_53 = true; }
            if jfall_53 || jr_seq(jswitch_53, jr_str("SetBooleanVariable")) {
                if jr_tv(jt((jx(jm_contains_1(l_name, jr_str("."))) or_break jbody)), jfm) {
                    l_booleanOwner: i64 = jr_own(jm_owner_1(this, l_name)); defer jr_ldrop(&l_booleanOwner);
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    l_current: i64 = jb(jt((jx(jm_has_2(GDInstruction__uget_variables(this), l_booleanOwner, l_name)) or_break jbody)) && jt(jm_equals_1(Boolean__sget_TRUE(), (jx(jm_get_2(GDInstruction__uget_variables(this), l_booleanOwner, l_name)) or_break jbody))));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    jm_set_3(GDInstruction__uget_variables(this), l_booleanOwner, l_name, (jx(Boolean__s_valueOf_1(jm_flag_1(this, l_current))) or_break jbody));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    { return 1; }
                }
                jm_put_2(jgetf_eventNumbers(GDInstruction__uget_state(this)), l_name, Double__s_valueOf_1((jd(1.0) if jt((jx(jm_flag_1(this, jb(jf((jx(jm_doubleValue_0(jm_getOrDefault_2((jx(jgetf_eventNumbers(GDInstruction__uget_state(this))) or_break jbody), l_name, Double__s_valueOf_1(jd(0.0))))) or_break jbody)) != jf(jd(0.0))))) or_break jbody)) else jd(0.0))));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                { return 1; }
            jfall_53 = true; }
            if jfall_53 || jr_seq(jswitch_53, jr_str("BooleanVariable")) {
                if jr_tv(jt((jx(jm_contains_1(l_name, jr_str("."))) or_break jbody)), jfm) {
                    l_booleanOwner: i64 = jr_own(jm_owner_1(this, l_name)); defer jr_ldrop(&l_booleanOwner);
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    l_current: i64 = jb(jt((jx(jm_has_2(GDInstruction__uget_variables(this), l_booleanOwner, l_name)) or_break jbody)) && jt(jm_equals_1(Boolean__sget_TRUE(), (jx(jm_get_2(GDInstruction__uget_variables(this), l_booleanOwner, l_name)) or_break jbody))));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    { return jr_tv(jb(GDInstruction__uget_inverted(this) != (jb(l_current == Boolean__s_parseBoolean_1((jx(jm_p_1(this, 1)) or_break jbody))))), jfm); }
                }
                { return jr_tv(jb(GDInstruction__uget_inverted(this) != (jb((jb(jf((jx(jm_doubleValue_0(jm_getOrDefault_2((jx(jgetf_eventNumbers(GDInstruction__uget_state(this))) or_break jbody), l_name, Double__s_valueOf_1(jd(0.0))))) or_break jbody)) != jf(jd(0.0)))) == Boolean__s_parseBoolean_1((jx(jm_p_1(this, 1)) or_break jbody))))), jfm); }
            jfall_53 = true; }
            if jfall_53 || jr_seq(jswitch_53, jr_str("VarGlobalTxt")) {
                if true {
                    l_variable: i64 = jr_own(jm_structurePath_1(this, l_name)); defer jr_ldrop(&l_variable);
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    l_value: i64 = jr_own((jr_strOf((jx(jm_get_2(GDInstruction__uget_variables(this), GDInstruction__uget_game(this), l_variable)) or_break jbody)) if jt((jx(jm_has_2(GDInstruction__uget_variables(this), GDInstruction__uget_game(this), l_variable)) or_break jbody)) else jm_getOrDefault_2((jx(jgetf_implicitStructureStrings(GDInstruction__uget_game(this))) or_break jbody), l_variable, jr_str("")))); defer jr_ldrop(&l_value);
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    { return jr_tv(jb(GDInstruction__uget_inverted(this) != GDInstructionOperands__s_compare_3((jx(jl2d(jm_compareTo_1(l_value, (jx(jm_s_1(this, 2)) or_break jbody)))) or_break jbody), (jx(jm_p_1(this, 1)) or_break jbody), jd(0.0))), jfm); }
                }
            jfall_53 = true; }
            if jfall_53 || jr_seq(jswitch_53, jr_str("BuiltinCommonInstructions::CompareStrings")) {
                if jr_tv(jt(jb(jt((jx(jm_endsWith_1(l_name, jr_str(".ObjectName()"))) or_break jbody)) && jt((jx(jm_hasPointerInput_0(GDInstruction__uget_state(this))) or_break jbody)))), jfm) {
                    jm_collect_2(this, (jx(jm_substring_2(l_name, 0, ji((jx(jm_length_0(l_name)) or_break jbody) - (jx(jm_length_0(jr_str(".ObjectName()"))) or_break jbody)))) or_break jbody), GDInstruction__uget_selection(this));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    if true {
                        jiterable_75 := jr_own(GDInstruction__uget_selection(this)); defer jr_ldrop(&jiterable_75); jr_tpop(jfm);
                        jiterator_75 := jr_own(jm_iterator_0(jiterable_75)); defer jr_ldrop(&jiterator_75); jr_tpop(jfm);
                        for jexc == 0 && jr_tv(jm_hasNext_0(jiterator_75), jfm) != 0 {
                            l_candidate: i64 = jr_own(jm_next_0(jiterator_75)); defer jr_ldrop(&l_candidate); jr_tpop(jfm);
                            if jexc != 0 { break; }
                        if jr_tv(jt(jb(jt((jb(jt((jx(jm_pressing_1(GDInstruction__uget_state(this), l_candidate)) or_break jbody)) || jt((jx(jm_clicked_1(GDInstruction__uget_state(this), l_candidate)) or_break jbody))))) && jt((jx(GDInstructionOperands__s_compare_3((jx(jl2d(jm_compareTo_1((jx(jgetf_name(jgetf_gdObject(l_candidate))) or_break jbody), (jx(jm_s_1(this, 2)) or_break jbody)))) or_break jbody), (jx(jm_p_1(this, 1)) or_break jbody), jd(0.0))) or_break jbody)))), jfm) {
                            { return jr_tv(jnot(GDInstruction__uget_inverted(this)), jfm); }
                        }
                        }
                    }
                    if jexc != 0 { return 0; }
                    { return jr_tv(GDInstruction__uget_inverted(this), jfm); }
                }
                { return jr_tv(jb(GDInstruction__uget_inverted(this) != GDInstructionOperands__s_compare_3((jx(jl2d(jm_compareTo_1((jx(jm_s_1(this, 0)) or_break jbody), (jx(jm_s_1(this, 2)) or_break jbody)))) or_break jbody), (jx(jm_p_1(this, 1)) or_break jbody), jd(0.0))), jfm); }
            jfall_53 = true; }
            if jfall_53 || jr_seq(jswitch_53, jr_str("TimerPaused")) {
                { return jr_tv(jb(GDInstruction__uget_inverted(this) != jm_timerPaused_1(GDInstruction__uget_state(this), (jx(jm_s_1(this, 1)) or_break jbody))), jfm); }
            jfall_53 = true; }
            if jfall_53 || jr_seq(jswitch_53, jr_str("PauseTimer")) {
                jm_pauseTimer_2(GDInstruction__uget_state(this), (jx(jm_s_1(this, 1)) or_break jbody), 1);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                { return 1; }
            jfall_53 = true; }
            if jfall_53 || jr_seq(jswitch_53, jr_str("UnPauseTimer")) {
                jm_pauseTimer_2(GDInstruction__uget_state(this), (jx(jm_s_1(this, 1)) or_break jbody), 0);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                { return 1; }
            jfall_53 = true; }
            if jfall_53 || jr_seq(jswitch_53, jr_str("RepeatEveryXSeconds::Repeat")) {
                { return jr_tv(jb(GDInstruction__uget_inverted(this) != jm_repeatEvery_2(GDInstruction__uget_state(this), (jx(jm_s_1(this, 1)) or_break jbody), (jx(jm_n_1(this, 2)) or_break jbody))), jfm); }
            jfall_53 = true; }
            if jfall_53 || jr_seq(jswitch_53, jr_str("Timer")) {
                { return jr_tv(jb(GDInstruction__uget_inverted(this) != (jb(jf((jx(jm_timerSeconds_1(GDInstruction__uget_state(this), (jx(jm_s_1(this, 2)) or_break jbody))) or_break jbody)) >= jf(jm_n_1(this, 1))))), jfm); }
            jfall_53 = true; }
            if jfall_53 || jr_seq(jswitch_53, jr_str("KeyFromTextReleased")) {
                { return jr_tv(jb(GDInstruction__uget_inverted(this) != jm_justReleased_1(GDInstruction__uget_state(this), (jx(jm_s_1(this, 1)) or_break jbody))), jfm); }
            jfall_53 = true; }
            if jfall_53 || jr_seq(jswitch_53, jr_str("CompareTimer")) {
                { return jr_tv(jb(GDInstruction__uget_inverted(this) != jm_matches_2(this, (jx(jm_timerSeconds_1(GDInstruction__uget_state(this), (jx(jm_s_1(this, 1)) or_break jbody))) or_break jbody), 2)), jfm); }
            jfall_53 = true; }
            if jfall_53 || jr_seq(jswitch_53, jr_str("Inventories::HasItem")) {
                jr_lset(&l_item, jm_s_1(this, 2));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                jr_lset(&l_itemCount, jr_concat(jr_concat(jr_concat(jr_concat(jr_str("Inventories."), jm_s_1(this, 1)), jr_str(".")), l_item), jr_str(".Count")));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                { return jr_tv(jb(GDInstruction__uget_inverted(this) != (jb(jt(jb(jt(jnot((jx(jm_isEmpty_0(l_item)) or_break jbody))) && jt((jx(jm_has_2(GDInstruction__uget_variables(this), GDInstruction__uget_scene(this), l_itemCount)) or_break jbody)))) && jt(jb(jf(jm_doubleValue_0(((jx(jm_get_2(GDInstruction__uget_variables(this), GDInstruction__uget_scene(this), l_itemCount)) or_break jbody)))) > jf(jd(0.0))))))), jfm); }
            jfall_53 = true; }
            if jfall_53 || jr_seq(jswitch_53, jr_str("Inventories::AddItem")) || jr_seq(jswitch_53, jr_str("Inventories::RemoveItem")) {
                { return jr_tv(jm_processExtensionParams_4((jx(jm_get_1(GDInstruction__uget_behaviorExpressions(this), GDInstruction__uget_type(this))) or_break jbody), jr_arrayOfR([]i64{jr_str(""), (jx(jm_s_1(this, 1)) or_break jbody), (jx(jm_s_1(this, 2)) or_break jbody)}), jr_newArray(3), jr_newArray(3), jr_newArray(3)), jfm); }
            jfall_53 = true; }
            if jfall_53 || jr_seq(jswitch_53, jr_str("Sticker::IsStuck")) || jr_seq(jswitch_53, jr_str("Sticker::Sticker::IsStuck")) {
                if true {
                    l_first: i64 = (1 if jt(jm_equals_1(GDInstruction__uget_type(this), jr_str("Sticker::IsStuck"))) else 0);
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    jm_collect_2(this, (jx(jm_p_1(this, l_first)) or_break jbody), GDInstruction__uget_selection(this));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    l_parents: i64 = jr_own(ArrayList__new_0()); defer jr_ldrop(&l_parents);
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    jm_collect_2(this, (jx(jm_p_1(this, ji(l_first + 2))) or_break jbody), l_parents);
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    if jr_tv(jt(jb(GDInstruction__uget_resultNode(this) >= 0)), jfm) {
                        l_matches: i64 = jr_own(jm_picks_1(GDInstruction__uget_state(this), GDInstruction__uget_resultNode(this))); defer jr_ldrop(&l_matches);
                        jr_tpop(jfm);
                        if jexc != 0 { return 0; }
                        jm_reset_0(l_matches);
                        jr_tpop(jfm);
                        if jexc != 0 { return 0; }
                        l_found: i64 = 0;
                        if true {
                            jiterable_76 := jr_own(GDInstruction__uget_selection(this)); defer jr_ldrop(&jiterable_76); jr_tpop(jfm);
                            jiterator_76 := jr_own(jm_iterator_0(jiterable_76)); defer jr_ldrop(&jiterator_76); jr_tpop(jfm);
                            for jexc == 0 && jr_tv(jm_hasNext_0(jiterator_76), jfm) != 0 {
                                l_child: i64 = jr_own(jm_next_0(jiterator_76)); defer jr_ldrop(&l_child); jr_tpop(jfm);
                                if jexc != 0 { break; }
                            jm_consider_1(l_matches, l_child);
                            jr_tpop(jfm);
                            if jexc != 0 { return 0; }
                            l_attached: i64 = 0;
                            if true {
                                jiterable_77 := jr_own(l_parents); defer jr_ldrop(&jiterable_77); jr_tpop(jfm);
                                jiterator_77 := jr_own(jm_iterator_0(jiterable_77)); defer jr_ldrop(&jiterator_77); jr_tpop(jfm);
                                for jexc == 0 && jr_tv(jm_hasNext_0(jiterator_77), jfm) != 0 {
                                    l_parent: i64 = jr_own(jm_next_0(jiterator_77)); defer jr_ldrop(&l_parent); jr_tpop(jfm);
                                    if jexc != 0 { break; }
                                if jr_tv(jt((jx(jm_attached_2(GDInstruction__uget_state(this), l_child, l_parent)) or_break jbody)), jfm) {
                                    l_attached = 1;
                                    jr_tpop(jfm);
                                    { break; }
                                }
                                }
                            }
                            if jexc != 0 { return 0; }
                            if jr_tv(jt(jb(l_attached != GDInstruction__uget_inverted(this))), jfm) {
                                jm_include_1(l_matches, l_child);
                                jr_tpop(jfm);
                                if jexc != 0 { return 0; }
                                l_found = 1;
                                jr_tpop(jfm);
                            }
                            }
                        }
                        if jexc != 0 { return 0; }
                        { return jr_tv(l_found, jfm); }
                    }
                    if true {
                        jiterable_78 := jr_own(GDInstruction__uget_selection(this)); defer jr_ldrop(&jiterable_78); jr_tpop(jfm);
                        jiterator_78 := jr_own(jm_iterator_0(jiterable_78)); defer jr_ldrop(&jiterator_78); jr_tpop(jfm);
                        for jexc == 0 && jr_tv(jm_hasNext_0(jiterator_78), jfm) != 0 {
                            l_child: i64 = jr_own(jm_next_0(jiterator_78)); defer jr_ldrop(&l_child); jr_tpop(jfm);
                            if jexc != 0 { break; }
                        if true {
                            jiterable_79 := jr_own(l_parents); defer jr_ldrop(&jiterable_79); jr_tpop(jfm);
                            jiterator_79 := jr_own(jm_iterator_0(jiterable_79)); defer jr_ldrop(&jiterator_79); jr_tpop(jfm);
                            for jexc == 0 && jr_tv(jm_hasNext_0(jiterator_79), jfm) != 0 {
                                l_parent: i64 = jr_own(jm_next_0(jiterator_79)); defer jr_ldrop(&l_parent); jr_tpop(jfm);
                                if jexc != 0 { break; }
                            if jr_tv(jt((jx(jm_attached_2(GDInstruction__uget_state(this), l_child, l_parent)) or_break jbody)), jfm) {
                                { return jr_tv(jnot(GDInstruction__uget_inverted(this)), jfm); }
                            }
                            }
                        }
                        if jexc != 0 { return 0; }
                        }
                    }
                    if jexc != 0 { return 0; }
                    { return jr_tv(GDInstruction__uget_inverted(this), jfm); }
                }
            jfall_53 = true; }
            if jfall_53 || jr_seq(jswitch_53, jr_str("Distance")) {
                if jr_tv(jt(GDInstruction__uget_distanceTargets(this)), jfm) {
                    { return jr_tv(jm_selectDistanceTargets_0(this), jfm); }
                }
                if jr_tv(jt(jb(GDInstruction__uget_resultNode(this) >= 0)), jfm) {
                    { return jr_tv(jm_objects_3(this, l_name, l_index, l_picked), jfm); }
                }
                jm_collect_2(this, l_name, GDInstruction__uget_selection(this));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                jr_lset(&l_destinationsForDistance, ArrayList__new_0());
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                jm_collect_2(this, (jx(jm_p_1(this, 1)) or_break jbody), l_destinationsForDistance);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                l_distanceLimit = jm_n_1(this, 2);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                if true {
                    jiterable_80 := jr_own(GDInstruction__uget_selection(this)); defer jr_ldrop(&jiterable_80); jr_tpop(jfm);
                    jiterator_80 := jr_own(jm_iterator_0(jiterable_80)); defer jr_ldrop(&jiterator_80); jr_tpop(jfm);
                    for jexc == 0 && jr_tv(jm_hasNext_0(jiterator_80), jfm) != 0 {
                        l_from: i64 = jr_own(jm_next_0(jiterator_80)); defer jr_ldrop(&l_from); jr_tpop(jfm);
                        if jexc != 0 { break; }
                    if jr_tv(jt((jx(jm_isDestroyed_0(l_from)) or_break jbody)), jfm) {
                        { continue; }
                    }
                    if true {
                        jiterable_81 := jr_own(l_destinationsForDistance); defer jr_ldrop(&jiterable_81); jr_tpop(jfm);
                        jiterator_81 := jr_own(jm_iterator_0(jiterable_81)); defer jr_ldrop(&jiterator_81); jr_tpop(jfm);
                        for jexc == 0 && jr_tv(jm_hasNext_0(jiterator_81), jfm) != 0 {
                            l_to: i64 = jr_own(jm_next_0(jiterator_81)); defer jr_ldrop(&l_to); jr_tpop(jfm);
                            if jexc != 0 { break; }
                        if jr_tv(jt(jb(jt(jb(l_from == l_to)) || jt((jx(jm_isDestroyed_0(l_to)) or_break jbody)))), jfm) {
                            { continue; }
                        }
                        l_dx: i64 = jl2d(ji(jm_CenterX_0((jx(jgetf_gdObject(l_to)) or_break jbody)) - jm_CenterX_0((jx(jgetf_gdObject(l_from)) or_break jbody))));
                        jr_tpop(jfm);
                        if jexc != 0 { return 0; }
                        l_dy: i64 = jl2d(ji(jm_CenterY_0((jx(jgetf_gdObject(l_to)) or_break jbody)) - jm_CenterY_0((jx(jgetf_gdObject(l_from)) or_break jbody))));
                        jr_tpop(jfm);
                        if jexc != 0 { return 0; }
                        if jr_tv(jt(jb(GDInstruction__uget_inverted(this) != (jb(jf(Math__s_sqrt_1(jd(jf(jd(jf(l_dx) * jf(l_dx))) + jf(jd(jf(l_dy) * jf(l_dy)))))) < jf(l_distanceLimit))))), jfm) {
                            jm_pick_2(this, l_picked, l_from);
                            jr_tpop(jfm);
                            if jexc != 0 { return 0; }
                            { return 1; }
                        }
                        }
                    }
                    if jexc != 0 { return 0; }
                    }
                }
                if jexc != 0 { return 0; }
                { return 0; }
            jfall_53 = true; }
            if jfall_53 || jr_seq(jswitch_53, jr_str("LinkTools::LinkPathFinding::MoveTo")) || jr_seq(jswitch_53, jr_str("LinkTools::LinkPathFinding::ForgetPath")) || jr_seq(jswitch_53, jr_str("LinkTools::LinkPathFinding::HasReachedNode")) || jr_seq(jswitch_53, jr_str("LinkTools::LinkPathFinding::HasReachedDestination")) || jr_seq(jswitch_53, jr_str("LinkTools::LinkPathFinding::IsMoving")) {
                { return jr_tv(jb(GDInstruction__uget_inverted(this) != GDLinkedGrid__s_pathAction_2(this, (jx(jm_substring_1(GDInstruction__uget_type(this), ji((jx(jm_lastIndexOf_1(GDInstruction__uget_type(this), jr_str("::"))) or_break jbody) + 2))) or_break jbody))), jfm); }
            jfall_53 = true; }
            if jfall_53 || jr_seq(jswitch_53, jr_str("LinkTools::CanReach")) {
                { return jr_tv(jm_canReach_1(this, l_picked), jfm); }
            jfall_53 = true; }
            if jfall_53 || jr_seq(jswitch_53, jr_str("LinkTools::CanReachWithMaxWeight")) || jr_seq(jswitch_53, jr_str("LinkTools::CanReachWithMaxLength")) {
                { return jr_tv(jb(GDInstruction__uget_inverted(this) != GDLinkedGrid__s_reach_3(this, GDInstruction__uget_resultNode(this), (jx(jm_equals_1(GDInstruction__uget_type(this), jr_str("LinkTools::CanReachWithMaxWeight"))) or_break jbody))), jfm); }
            jfall_53 = true; }
            if jfall_53 || jr_seq(jswitch_53, jr_str("Isometry::SnapObjectToIsometricVirtualGrid")) {
                { return jr_tv(GDLinkedGrid__s_snap_1(this), jfm); }
            jfall_53 = true; }
            if jfall_53 || jr_seq(jswitch_53, jr_str("LinkTools::LinkIsometricRectangularNeighbors")) {
                { return jr_tv(GDLinkedGrid__s_linkIsometric_1(this), jfm); }
            jfall_53 = true; }
            if jfall_53 || jr_seq(jswitch_53, jr_str("MinesweeperFunctions::CalculateGridNeighbors")) {
                { return jr_tv(jm_calculateGridNeighbors_0(this), jfm); }
            jfall_53 = true; }
            if jfall_53 || jr_seq(jswitch_53, jr_str("LinkTools::LinkHexagonalNeighbors")) {
                { return jr_tv(jm_linkHexagonalNeighbors_1(this, l_picked), jfm); }
            jfall_53 = true; }
            if jfall_53 || jr_seq(jswitch_53, jr_str("LinkedObjects::PickObjectsLinkedTo")) {
                jm_collect_2(this, (jx(jm_p_1(this, 1)) or_break jbody), GDInstruction__uget_selection(this));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                jr_lset(&l_sources, ArrayList__new_0());
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                jm_collect_2(this, (jx(jm_p_1(this, 2)) or_break jbody), l_sources);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                if jr_tv(jt(jb(jt(jnot((jx(jm_isEmpty_0(l_sources)) or_break jbody))) && jt(jb((jx(jr_alen(l_picked)) or_break jbody) > 0)))), jfm) {
                    l_source: i64 = jr_own(jm_sourceLayer_1(this, l_sources)); defer jr_ldrop(&l_source);
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    jm_clear_0(l_sources);
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    jm_add_1(l_sources, l_source);
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                }
                jr_lset(&l_linked, jm_picks_1(GDInstruction__uget_state(this), GDInstruction__uget_resultNode(this)));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                jm_reset_0(l_linked);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                l_foundLink = 0;
                if true {
                    jiterable_82 := jr_own(GDInstruction__uget_selection(this)); defer jr_ldrop(&jiterable_82); jr_tpop(jfm);
                    jiterator_82 := jr_own(jm_iterator_0(jiterable_82)); defer jr_ldrop(&jiterator_82); jr_tpop(jfm);
                    for jexc == 0 && jr_tv(jm_hasNext_0(jiterator_82), jfm) != 0 {
                        l_candidate: i64 = jr_own(jm_next_0(jiterator_82)); defer jr_ldrop(&l_candidate); jr_tpop(jfm);
                        if jexc != 0 { break; }
                    jm_consider_1(l_linked, l_candidate);
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    if true {
                        jiterable_83 := jr_own(l_sources); defer jr_ldrop(&jiterable_83); jr_tpop(jfm);
                        jiterator_83 := jr_own(jm_iterator_0(jiterable_83)); defer jr_ldrop(&jiterator_83); jr_tpop(jfm);
                        for jexc == 0 && jr_tv(jm_hasNext_0(jiterator_83), jfm) != 0 {
                            l_source: i64 = jr_own(jm_next_0(jiterator_83)); defer jr_ldrop(&l_source); jr_tpop(jfm);
                            if jexc != 0 { break; }
                        if jr_tv(jt(jb(jt((jx(jm_contains_1((jx(jgetf_linkedGDGameLayerList(l_candidate)) or_break jbody), l_source)) or_break jbody)) || jt((jx(jm_contains_1((jx(jgetf_linkedGDGameLayerList(l_source)) or_break jbody), l_candidate)) or_break jbody)))), jfm) {
                            jm_include_1(l_linked, l_candidate);
                            jr_tpop(jfm);
                            if jexc != 0 { return 0; }
                            if jr_tv(jt(jnot(l_foundLink)), jfm) {
                                jm_pick_2(this, l_picked, l_candidate);
                                jr_tpop(jfm);
                                if jexc != 0 { return 0; }
                            }
                            l_foundLink = 1;
                            jr_tpop(jfm);
                            { break; }
                        }
                        }
                    }
                    if jexc != 0 { return 0; }
                    }
                }
                if jexc != 0 { return 0; }
                { return jr_tv(jb(GDInstruction__uget_inverted(this) != l_foundLink), jfm); }
            jfall_53 = true; }
            if jfall_53 || jr_seq(jswitch_53, jr_str("LinkedObjects::RemoveLinkBetween")) {
                jm_collect_2(this, (jx(jm_p_1(this, 1)) or_break jbody), GDInstruction__uget_selection(this));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                jr_lset(&l_linkedPartners, ArrayList__new_0());
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                jm_collect_2(this, (jx(jm_p_1(this, 2)) or_break jbody), l_linkedPartners);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                if true {
                    jiterable_84 := jr_own(GDInstruction__uget_selection(this)); defer jr_ldrop(&jiterable_84); jr_tpop(jfm);
                    jiterator_84 := jr_own(jm_iterator_0(jiterable_84)); defer jr_ldrop(&jiterator_84); jr_tpop(jfm);
                    for jexc == 0 && jr_tv(jm_hasNext_0(jiterator_84), jfm) != 0 {
                        l_source: i64 = jr_own(jm_next_0(jiterator_84)); defer jr_ldrop(&l_source); jr_tpop(jfm);
                        if jexc != 0 { break; }
                    if true {
                        jiterable_85 := jr_own(l_linkedPartners); defer jr_ldrop(&jiterable_85); jr_tpop(jfm);
                        jiterator_85 := jr_own(jm_iterator_0(jiterable_85)); defer jr_ldrop(&jiterator_85); jr_tpop(jfm);
                        for jexc == 0 && jr_tv(jm_hasNext_0(jiterator_85), jfm) != 0 {
                            l_partner: i64 = jr_own(jm_next_0(jiterator_85)); defer jr_ldrop(&l_partner); jr_tpop(jfm);
                            if jexc != 0 { break; }
                        jm_remove_1((jx(jgetf_linkedGDGameLayerList(l_source)) or_break jbody), l_partner);
                        jr_tpop(jfm);
                        if jexc != 0 { return 0; }
                        jm_remove_1((jx(jgetf_linkedGDGameLayerList(l_partner)) or_break jbody), l_source);
                        jr_tpop(jfm);
                        if jexc != 0 { return 0; }
                        }
                    }
                    if jexc != 0 { return 0; }
                    }
                }
                if jexc != 0 { return 0; }
                { return 1; }
            jfall_53 = true; }
            if jfall_53 || jr_seq(jswitch_53, jr_str("LinkedObjects::RemoveAllLinksOf")) {
                jm_collect_2(this, (jx(jm_p_1(this, 1)) or_break jbody), GDInstruction__uget_selection(this));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                if true {
                    jiterable_86 := jr_own(l_picked); defer jr_ldrop(&jiterable_86); jr_tpop(jfm);
                    jindex_86: i64 = 0;
                    for jindex_86 < jr_alen(jiterable_86) {
                        l_selectedOwner: i64 = jr_own(jr_aget(jiterable_86, jindex_86)); defer jr_ldrop(&l_selectedOwner); jr_tpop(jfm);
                        jindex_86 += 1;
                    if jr_tv(jt(jb(jt(jb(l_selectedOwner != 0)) && jt((jx(jm_contains_1(GDInstruction__uget_selection(this), l_selectedOwner)) or_break jbody)))), jfm) {
                        jm_clear_0(GDInstruction__uget_selection(this));
                        jr_tpop(jfm);
                        if jexc != 0 { return 0; }
                        jm_add_1(GDInstruction__uget_selection(this), l_selectedOwner);
                        jr_tpop(jfm);
                        if jexc != 0 { return 0; }
                        { break; }
                    }
                    }
                }
                if jexc != 0 { return 0; }
                if true {
                    jiterable_87 := jr_own(GDInstruction__uget_selection(this)); defer jr_ldrop(&jiterable_87); jr_tpop(jfm);
                    jiterator_87 := jr_own(jm_iterator_0(jiterable_87)); defer jr_ldrop(&jiterator_87); jr_tpop(jfm);
                    for jexc == 0 && jr_tv(jm_hasNext_0(jiterator_87), jfm) != 0 {
                        l_linkedOwner: i64 = jr_own(jm_next_0(jiterator_87)); defer jr_ldrop(&l_linkedOwner); jr_tpop(jfm);
                        if jexc != 0 { break; }
                    GDInstruction__s_unlinkAll_1(l_linkedOwner);
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    }
                }
                if jexc != 0 { return 0; }
                { return 1; }
            jfall_53 = true; }
            if jfall_53 || jr_seq(jswitch_53, jr_str("RectangleMovement::MoveToNearestCorner")) || jr_seq(jswitch_53, jr_str("RectangleMovement::MoveAlongBorderOfObject")) {
                { return jr_tv(jm_followRectangleBorder_1(this, l_picked), jfm); }
            jfall_53 = true; }
            if jfall_53 || jr_seq(jswitch_53, jr_str("LinkedObjects::LinkObjects")) {
                jm_collect_2(this, (jx(jm_p_1(this, 1)) or_break jbody), GDInstruction__uget_selection(this));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                if jr_tv(jt(jb(jt(GDInstruction__uget_createdOrbitTarget(this)) && jt(jb((jx(jm_size_0(GDInstruction__uget_selection(this))) or_break jbody) > 1)))), jfm) {
                    jm_clear_0((jx(jm_subList_2(GDInstruction__uget_selection(this), 0, ji((jx(jm_size_0(GDInstruction__uget_selection(this))) or_break jbody) - 1))) or_break jbody));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                }
                jr_lset(&l_partners, ArrayList__new_0());
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                jm_collect_2(this, (jx(jm_p_1(this, 2)) or_break jbody), l_partners);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                if jr_tv(jt(jb(jt(jb((jx(jr_alen(GDInstruction__uget_instanceFilters(this))) or_break jbody) > 0)) && jt(jb((jx(jr_alen(l_picked)) or_break jbody) == 1)))), jfm) {
                    GDInstruction__s_restrictLinkSource_2(GDInstruction__uget_selection(this), (jx(jr_aget(l_picked, 0)) or_break jbody));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    GDInstruction__s_restrictLinkSource_2(l_partners, (jx(jr_aget(l_picked, 0)) or_break jbody));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                }
                if jr_tv(jt(jb(jt(jb(GDInstruction__uget_nearestNode(this) >= 0)) && jt((jx(jm_containsKey_1((jx(jgetf_nearestByNode(GDInstruction__uget_state(this))) or_break jbody), Integer__s_valueOf_1(GDInstruction__uget_nearestNode(this)))) or_break jbody)))), jfm) {
                    l_nearest: i64 = jr_own(jm_get_1((jx(jgetf_nearestByNode(GDInstruction__uget_state(this))) or_break jbody), Integer__s_valueOf_1(GDInstruction__uget_nearestNode(this)))); defer jr_ldrop(&l_nearest);
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    if jr_tv(jt((jx(jm_contains_1(GDInstruction__uget_selection(this), l_nearest)) or_break jbody)), jfm) {
                        jm_clear_0(GDInstruction__uget_selection(this));
                        jr_tpop(jfm);
                        if jexc != 0 { return 0; }
                        jm_add_1(GDInstruction__uget_selection(this), l_nearest);
                        jr_tpop(jfm);
                        if jexc != 0 { return 0; }
                    }
                    if jr_tv(jt((jx(jm_contains_1(l_partners, l_nearest)) or_break jbody)), jfm) {
                        jm_clear_0(l_partners);
                        jr_tpop(jfm);
                        if jexc != 0 { return 0; }
                        jm_add_1(l_partners, l_nearest);
                        jr_tpop(jfm);
                        if jexc != 0 { return 0; }
                    }
                }
                if true {
                    jiterable_88 := jr_own(GDInstruction__uget_selection(this)); defer jr_ldrop(&jiterable_88); jr_tpop(jfm);
                    jiterator_88 := jr_own(jm_iterator_0(jiterable_88)); defer jr_ldrop(&jiterator_88); jr_tpop(jfm);
                    for jexc == 0 && jr_tv(jm_hasNext_0(jiterator_88), jfm) != 0 {
                        l_first: i64 = jr_own(jm_next_0(jiterator_88)); defer jr_ldrop(&l_first); jr_tpop(jfm);
                        if jexc != 0 { break; }
                    if true {
                        jiterable_89 := jr_own(l_partners); defer jr_ldrop(&jiterable_89); jr_tpop(jfm);
                        jiterator_89 := jr_own(jm_iterator_0(jiterable_89)); defer jr_ldrop(&jiterator_89); jr_tpop(jfm);
                        for jexc == 0 && jr_tv(jm_hasNext_0(jiterator_89), jfm) != 0 {
                            l_second: i64 = jr_own(jm_next_0(jiterator_89)); defer jr_ldrop(&l_second); jr_tpop(jfm);
                            if jexc != 0 { break; }
                        GDInstruction__s_link_2(l_first, l_second);
                        jr_tpop(jfm);
                        if jexc != 0 { return 0; }
                        }
                    }
                    if jexc != 0 { return 0; }
                    }
                }
                if jexc != 0 { return 0; }
                { return 1; }
            jfall_53 = true; }
            if jfall_53 || jr_seq(jswitch_53, jr_str("CharacterMovement::ChooseAnimationDirection")) {
                { return jr_tv(jm_objects_3(this, (jx(jm_p_1(this, 1)) or_break jbody), l_index, l_picked), jfm); }
            jfall_53 = true; }
            if jfall_53 || jr_seq(jswitch_53, jr_str("PickRandomInstance")) || jr_seq(jswitch_53, jr_str("AjoutHasard")) {
                { return jr_tv(jm_objects_3(this, (l_name if jt((jx(jm_isEmpty_0((jx(jm_p_1(this, 1)) or_break jbody))) or_break jbody)) else (jx(jm_p_1(this, 1)) or_break jbody)), l_index, l_picked), jfm); }
            jfall_53 = true; }
            if jfall_53 || jr_seq(jswitch_53, jr_str("ObjectStack::Contains")) || jr_seq(jswitch_53, jr_str("ObjectStack::ContainsAt")) || jr_seq(jswitch_53, jr_str("ObjectStack::HasOnTop")) || jr_seq(jswitch_53, jr_str("ObjectStack::ContainsBetween")) {
                { return jr_tv(jm_objects_3(this, (jx(jm_p_1(this, 3)) or_break jbody), l_index, l_picked), jfm); }
            jfall_53 = true; }
            if jfall_53 || jr_seq(jswitch_53, jr_str("SnapToGrid::SnapObjectToVirtualGrid")) {
                { return jr_tv(jm_objects_3(this, (jx(jm_p_1(this, 1)) or_break jbody), l_index, l_picked), jfm); }
            jfall_53 = true; }
            if jfall_53 || jr_seq(jswitch_53, jr_str("AjoutObjConcern")) || jr_seq(jswitch_53, jr_str("PickAllInstances")) {
                jm_collect_2(this, (l_name if jt((jx(jm_isEmpty_0((jx(jm_p_1(this, 1)) or_break jbody))) or_break jbody)) else (jx(jm_p_1(this, 1)) or_break jbody)), GDInstruction__uget_selection(this));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                { return jr_tv(jnot(GDInstruction__uget_inverted(this)), jfm); }
            jfall_53 = true; }
            if jfall_53 || jr_seq(jswitch_53, jr_str("Raycaster3D::RaycastFromCameraCenter")) {
                { return jr_tv(jb(GDInstruction__uget_inverted(this) != jm_castViewRay_1(this, l_picked)), jfm); }
            jfall_53 = true; }
            if jfall_53 || jr_seq(jswitch_53, jr_str("SceneInstancesCount")) {
                { return jr_tv(jb(GDInstruction__uget_inverted(this) != jm_matches_2(this, (jx(jl2d(jm_countInstances_2(this, (jx(jm_p_1(this, 1)) or_break jbody), 0))) or_break jbody), 2)), jfm); }
            jfall_53 = true; }
            if jfall_53 || jr_seq(jswitch_53, jr_str("BuiltinCommonInstructions::CompareNumbers")) || jr_seq(jswitch_53, jr_str("Egal")) {
                { return jr_tv(jb(GDInstruction__uget_inverted(this) != jm_matches_2(this, (jx(jm_n_1(this, 0)) or_break jbody), 1)), jfm); }
            jfall_53 = true; }
            if jfall_53 || jr_seq(jswitch_53, jr_str("RenderToSprite::RenderObject")) {
                if true {
                    jm_collect_2(this, (jx(jm_p_1(this, 1)) or_break jbody), GDInstruction__uget_selection(this));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    if jr_tv(jt((jx(jm_isEmpty_0(GDInstruction__uget_selection(this))) or_break jbody)), jfm) {
                        { return 0; }
                    }
                    l_sprites: i64 = jr_own(ArrayList__new_0()); defer jr_ldrop(&l_sprites);
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    jm_collect_2(this, (jx(jm_p_1(this, 2)) or_break jbody), l_sprites);
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    if jr_tv(jt((jx(jm_isEmpty_0(l_sprites)) or_break jbody)), jfm) {
                        { return 0; }
                    }
                    l_target: i64 = jr_own((jm_get_1(l_sprites, ji((jx(jm_size_0(l_sprites)) or_break jbody) - 1)) if jt(GDInstruction__uget_createdOrbitTarget(this)) else jm_sourceLayer_1(this, l_sprites))); defer jr_ldrop(&l_target);
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    { return jr_tv(jm_renderStroke_2(GDInstruction__uget_state(this), (jx(jm_sourceLayer_1(this, GDInstruction__uget_selection(this))) or_break jbody), l_target), jfm); }
                }
            jfall_53 = true; }
            if jfall_53 || jr_seq(jswitch_53, jr_str("AllBinaryProject::Show")) {
                if true {
                    jm_collect_2(this, (jx(jm_p_1(this, 1)) or_break jbody), GDInstruction__uget_selection(this));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    if jr_tv(jt((jx(jm_isEmpty_0(GDInstruction__uget_selection(this))) or_break jbody)), jfm) {
                        { return 1; }
                    }
                    l_canvas: i64 = jr_own(jm_pickedViewLayer_0(this)); defer jr_ldrop(&l_canvas);
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    if jr_tv(jt(jb((jx(jgetf_renderView(l_canvas)) or_break jbody) == (jx(GDRenderView__sget_EMPTY()) or_break jbody))), jfm) {
                        jsetf_renderView(l_canvas, (jx(GDRenderView__new_0()) or_break jbody));
                        jr_tpop(jfm);
                        if jexc != 0 { return 0; }
                    }
                    jm_showProject_3((jx(jgetf_renderView(l_canvas)) or_break jbody), (jx(jm_s_1(this, 2)) or_break jbody), jr_d2i((jx(jm_n_1(this, 3)) or_break jbody)), jr_d2i((jx(jm_n_1(this, 4)) or_break jbody)));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    { return 1; }
                }
            jfall_53 = true; }
            if jfall_53 || jr_seq(jswitch_53, jr_str("RenderToSprite::RenderScene")) {
                if true {
                    jm_collect_2(this, (jx(jm_p_1(this, 1)) or_break jbody), GDInstruction__uget_selection(this));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    if jr_tv(jt((jx(jm_isEmpty_0(GDInstruction__uget_selection(this))) or_break jbody)), jfm) {
                        { return 1; }
                    }
                    l_target: i64 = jr_own(jm_pickedViewLayer_0(this)); defer jr_ldrop(&l_target);
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    if jr_tv(jt(jb((jx(jgetf_renderView(l_target)) or_break jbody) == (jx(GDRenderView__sget_EMPTY()) or_break jbody))), jfm) {
                        jsetf_renderView(l_target, (jx(GDRenderView__new_0()) or_break jbody));
                        jr_tpop(jfm);
                        if jexc != 0 { return 0; }
                    }
                    jm_capture_6(jgetf_renderView(l_target), (jx(jgetf_layerManager(GDInstruction__uget_state(this))) or_break jbody), (jx(jm_cameraLeft_1(GDInstruction__uget_state(this), jr_str(""))) or_break jbody), (jx(jm_cameraTop_1(GDInstruction__uget_state(this), jr_str(""))) or_break jbody), (jx(jm_SceneWindowWidth_0(GDInstruction__uget_util(this))) or_break jbody), (jx(jm_SceneWindowHeight_0(GDInstruction__uget_util(this))) or_break jbody), (jx(jm_p_1(this, 2)) or_break jbody));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    { return 1; }
                }
            jfall_53 = true; }
            if jfall_53 || jr_seq(jswitch_53, jr_str("FixCamera")) {
                if true {
                    jm_collect_2(this, (jx(jm_p_1(this, 1)) or_break jbody), GDInstruction__uget_selection(this));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    if jr_tv(jt((jx(jm_isEmpty_0(GDInstruction__uget_selection(this))) or_break jbody)), jfm) {
                        { return 1; }
                    }
                    l_focus: i64 = jr_own(jgetf_gdObject(jm_pickedViewLayer_0(this))); defer jr_ldrop(&l_focus);
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    l_camera: i64 = jr_own(jm_s_1(this, 6)); defer jr_ldrop(&l_camera);
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    l_width: i64 = jm_SceneWindowWidth_0(GDInstruction__uget_util(this));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    l_height: i64 = jm_SceneWindowHeight_0(GDInstruction__uget_util(this));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    l_left: i64 = jr_lmax(jr_d2i((jx(jm_n_1(this, 2)) or_break jbody)), jr_lmin(ji(jr_d2i((jx(jm_n_1(this, 4)) or_break jbody)) - l_width), ji(jm_X_0(l_focus) + jidiv((ji(jgetf_width(l_focus) - l_width)), 2))));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    l_top: i64 = jr_lmax(jr_d2i((jx(jm_n_1(this, 3)) or_break jbody)), jr_lmin(ji(jr_d2i((jx(jm_n_1(this, 5)) or_break jbody)) - l_height), ji(jm_Y_0(l_focus) + jidiv((ji(jgetf_height(l_focus) - l_height)), 2))));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    jm_centerWorldView_3(GDInstruction__uget_state(this), l_camera, l_left, l_top);
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    { return 1; }
                }
            jfall_53 = true; }
            if jfall_53 || jr_seq(jswitch_53, jr_str("CentreCamera")) || jr_seq(jswitch_53, jr_str("CenterCameraOnObject")) {
                jm_collect_2(this, (jx(jm_p_1(this, 1)) or_break jbody), GDInstruction__uget_selection(this));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                if jr_tv(jt(jnot((jx(jm_isEmpty_0(GDInstruction__uget_selection(this))) or_break jbody))), jfm) {
                    l_focus: i64 = jr_own(jgetf_gdObject(jm_get_1(GDInstruction__uget_selection(this), 0))); defer jr_ldrop(&l_focus);
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    l_camera: i64 = jr_own(jm_s_1(this, 3)); defer jr_ldrop(&l_camera);
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    l_left: i64 = ji(ji(jm_X_0(l_focus) + jidiv((jx(jgetf_width(l_focus)) or_break jbody), 2)) - jidiv(jm_SceneWindowWidth_0(GDInstruction__uget_util(this)), 2));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    l_top: i64 = ji(ji(jm_Y_0(l_focus) + jidiv((jx(jgetf_height(l_focus)) or_break jbody), 2)) - jidiv(jm_SceneWindowHeight_0(GDInstruction__uget_util(this)), 2));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    if jr_tv(jt(GDInstruction__uget_roomView(this)), jfm) {
                        jm_centerWorldView_3(GDInstruction__uget_state(this), l_camera, l_left, l_top);
                        jr_tpop(jfm);
                        if jexc != 0 { return 0; }
                        { return 1; }
                    }
                    l_physicsTarget: i64 = jb(jt((jx(jm_hasPhysics_0(GDInstruction__uget_state(this))) or_break jbody)) && jt(jm_hasAnchor_2((jx(jm_physics_0(GDInstruction__uget_state(this))) or_break jbody), (jx(jm_get_1(GDInstruction__uget_selection(this), 0)) or_break jbody), jr_str("Center"))));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    if jr_tv(jt(jb(jt(l_physicsTarget) && jt((jb(jt((jx(jm_equalsIgnoreCase_1(jr_str("yes"), (jx(jm_p_1(this, 2)) or_break jbody))) or_break jbody)) || jt((jx(jm_equalsIgnoreCase_1(jr_str("true"), (jx(jm_p_1(this, 2)) or_break jbody))) or_break jbody))))))), jfm) {
                        jm_followCamera_2((jx(jm_physics_0(GDInstruction__uget_state(this))) or_break jbody), l_camera, (jx(jm_get_1(GDInstruction__uget_selection(this), 0)) or_break jbody));
                        jr_tpop(jfm);
                        if jexc != 0 { return 0; }
                    }
                    if jr_tv(jt(jb(jt(jb(jt(jb(jt((jx(jm_usesGroupCamera_1(GDInstruction__uget_state(this), l_camera)) or_break jbody)) || jt((jx(jm_hasBodies_0((jx(jgetf_platforms(GDInstruction__uget_state(this))) or_break jbody))) or_break jbody)))) || jt((jx(jm_usesGrid_1((jx(jgetf_topDown(GDInstruction__uget_state(this))) or_break jbody), (jx(jm_get_1(GDInstruction__uget_selection(this), 0)) or_break jbody))) or_break jbody)))) || jt((jx(jm_hasPhysics_0(GDInstruction__uget_state(this))) or_break jbody)))), jfm) {
                        jm_centerWorldView_3(GDInstruction__uget_state(this), l_camera, l_left, l_top);
                        jr_tpop(jfm);
                        if jexc != 0 { return 0; }
                    } else {
                        jm_setCameraOrigin_3(this, l_camera, ji((jx(jm_cameraLeft_1(GDInstruction__uget_state(this), l_camera)) or_break jbody) + l_left), ji((jx(jm_cameraTop_1(GDInstruction__uget_state(this), l_camera)) or_break jbody) + l_top));
                        jr_tpop(jfm);
                        if jexc != 0 { return 0; }
                    }
                }
                { return 1; }
            jfall_53 = true; }
            if jfall_53 || jr_seq(jswitch_53, jr_str("SceneJustResumed")) {
                { return jr_tv(jb(GDInstruction__uget_inverted(this) != jgetf_resumed(GDInstruction__uget_state(this))), jfm); }
            jfall_53 = true; }
            if jfall_53 || jr_seq(jswitch_53, jr_str("WithThreeJS::Rotate3DCameraLikeHead")) {
                l_sign = ((-1) if jt(jm_equals_1(jr_str("-"), (jx(jm_p_1(this, 1)) or_break jbody))) else 1);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                if jr_tv(jt((jx(jm_equals_1(jr_str("="), (jx(jm_p_1(this, 1)) or_break jbody))) or_break jbody)), jfm) {
                    jsetf_cameraPitch(GDInstruction__uget_state(this), jd(0.0));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    jsetf_cameraYaw(GDInstruction__uget_state(this), jd(0.0));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                }
                if jr_tv(jt(jnot((jx(jm_isEmpty_0((jx(jm_p_1(this, 2)) or_break jbody))) or_break jbody))), jfm) {
                    jsetf_cameraPitch(GDInstruction__uget_state(this), jd(jf((jx(jgetf_cameraPitch(GDInstruction__uget_state(this))) or_break jbody)) + jf(jd(jf(jl2d(l_sign)) * jf((jx(jm_n_1(this, 2)) or_break jbody))))));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                }
                if jr_tv(jt(jnot((jx(jm_isEmpty_0((jx(jm_p_1(this, 3)) or_break jbody))) or_break jbody))), jfm) {
                    jsetf_cameraYaw(GDInstruction__uget_state(this), jd(jf((jx(jgetf_cameraYaw(GDInstruction__uget_state(this))) or_break jbody)) + jf(jd(jf(jl2d(l_sign)) * jf((jx(jm_n_1(this, 3)) or_break jbody))))));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                }
                { return 1; }
            jfall_53 = true; }
            if jfall_53 || jr_seq(jswitch_53, jr_str("ChangeTimeScale")) {
                l_scale = jm_n_1(this, 1);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                if jr_tv(jt(jb(jt(jb(jf(l_scale) >= jf(jd(0.0)))) && jt((jx(Double__s_isFinite_1(l_scale)) or_break jbody)))), jfm) {
                    jsetf_timeScale(GDInstruction__uget_state(this), l_scale);
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                }
                { return 1; }
            jfall_53 = true; }
            if jfall_53 || jr_seq(jswitch_53, jr_str("ChangeLayerTimeScale")) {
                l_layerScale = jm_n_1(this, 2);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                if jr_tv(jt(jb(jt(jb(jf(l_layerScale) >= jf(jd(0.0)))) && jt((jx(Double__s_isFinite_1(l_layerScale)) or_break jbody)))), jfm) {
                    jm_put_2((jx(jgetf_layerTimeScale(GDInstruction__uget_state(this))) or_break jbody), (jx(jm_s_1(this, 1)) or_break jbody), Double__s_valueOf_1(l_layerScale));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                }
                { return 1; }
            jfall_53 = true; }
            if jfall_53 || jr_seq(jswitch_53, jr_str("TimeScale")) {
                { return jr_tv(jb(GDInstruction__uget_inverted(this) != jm_matches_2(this, (jx(jgetf_timeScale(GDInstruction__uget_state(this))) or_break jbody), 1)), jfm); }
            jfall_53 = true; }
            if jfall_53 || jr_seq(jswitch_53, jr_str("CameraCenterX")) {
                { return jr_tv(jb(GDInstruction__uget_inverted(this) != jm_matches_2(this, jd(jf((jx(jl2d(jm_cameraLeft_1(GDInstruction__uget_state(this), (jx(jm_s_1(this, 3)) or_break jbody)))) or_break jbody)) + jf(jd(jf((jx(jl2d(jm_SceneWindowWidth_0(GDInstruction__uget_util(this)))) or_break jbody)) / jf(jd(2.0))))), 1)), jfm); }
            jfall_53 = true; }
            if jfall_53 || jr_seq(jswitch_53, jr_str("CameraCenterY")) {
                { return jr_tv(jb(GDInstruction__uget_inverted(this) != jm_matches_2(this, jd(jf((jx(jl2d(jm_cameraTop_1(GDInstruction__uget_state(this), (jx(jm_s_1(this, 3)) or_break jbody)))) or_break jbody)) + jf(jd(jf((jx(jl2d(jm_SceneWindowHeight_0(GDInstruction__uget_util(this)))) or_break jbody)) / jf(jd(2.0))))), 1)), jfm); }
            jfall_53 = true; }
            if jfall_53 || jr_seq(jswitch_53, jr_str("LayerTimeScale")) {
                { return jr_tv(jb(GDInstruction__uget_inverted(this) != jm_matches_2(this, (jx(jm_doubleValue_0(jm_getOrDefault_2((jx(jgetf_layerTimeScale(GDInstruction__uget_state(this))) or_break jbody), (jx(jm_s_1(this, 1)) or_break jbody), Double__s_valueOf_1(jd(1.0))))) or_break jbody), 2)), jfm); }
            jfall_53 = true; }
            if jfall_53 || !(jr_seq(jswitch_53, jr_str("ObjectSlicer::SliceObjectIntoPieces")) || jr_seq(jswitch_53, jr_str("CreateByName")) || jr_seq(jswitch_53, jr_str("TileMapTools::SnapOnTile")) || jr_seq(jswitch_53, jr_str("TileMapTools::SetTileIdAtObject")) || jr_seq(jswitch_53, jr_str("TileMapTools::RemoveTileAtObject")) || jr_seq(jswitch_53, jr_str("RTSUnitSelection::RTSUnitSelection")) || jr_seq(jswitch_53, jr_str("RoomBasedCameraMovement::ActiveRoomChanged")) || jr_seq(jswitch_53, jr_str("RoomBasedCameraMovement::IsCameraMoving")) || jr_seq(jswitch_53, jr_str("RoomBasedCameraMovement::IsCameraZooming")) || jr_seq(jswitch_53, jr_str("RoomBasedCameraMovement::MoveCameraToActiveRoom")) || jr_seq(jswitch_53, jr_str("Noise::Create")) || jr_seq(jswitch_53, jr_str("Noise::SetSeed")) || jr_seq(jswitch_53, jr_str("Noise::SetFrequency")) || jr_seq(jswitch_53, jr_str("Noise::SetOctaves")) || jr_seq(jswitch_53, jr_str("Noise::SetPersistence")) || jr_seq(jswitch_53, jr_str("Noise::SetLacunarity")) || jr_seq(jswitch_53, jr_str("Checkpoints::SaveCheckpoint")) || jr_seq(jswitch_53, jr_str("Checkpoints::CheckpointExist")) || jr_seq(jswitch_53, jr_str("Checkpoints::LoadCheckpoint")) || jr_seq(jswitch_53, jr_str("CreateMultipleCopiesOfObject::CreateMultipleCopiesOfObject")) || jr_seq(jswitch_53, jr_str("RectangularFloodFill::RectangularFloodFill")) || jr_seq(jswitch_53, jr_str("ChatBubble::ChatBubble::DrawChatBubble")) || jr_seq(jswitch_53, jr_str("ChatBubble::ChatBubble::DrawChatBubbleWithNameTag")) || jr_seq(jswitch_53, jr_str("SpriteMasking::Mask")) || jr_seq(jswitch_53, jr_str("SpriteMasking::MaskWithShapePainter")) || jr_seq(jswitch_53, jr_str("CurvedMovement::CreatePathFromSvg")) || jr_seq(jswitch_53, jr_str("CurvedMovement::ScalePath")) || jr_seq(jswitch_53, jr_str("SetSceneVariableAsBoolean")) || jr_seq(jswitch_53, jr_str("SceneVariableAsBoolean")) || jr_seq(jswitch_53, jr_str("ToggleSceneVariableAsBoolean")) || jr_seq(jswitch_53, jr_str("ToggleGlobalVariableAsBoolean")) || jr_seq(jswitch_53, jr_str("PushNumber")) || jr_seq(jswitch_53, jr_str("SceneVariablePushNumber")) || jr_seq(jswitch_53, jr_str("GlobalVariablePushString")) || jr_seq(jswitch_53, jr_str("PushString")) || jr_seq(jswitch_53, jr_str("ArrayTools::AppendAll")) || jr_seq(jswitch_53, jr_str("ArrayTools::ObjectShuffle")) || jr_seq(jswitch_53, jr_str("ArrayTools::Shuffle")) || jr_seq(jswitch_53, jr_str("ArrayTools::Sort")) || jr_seq(jswitch_53, jr_str("VariableClearChildren")) || jr_seq(jswitch_53, jr_str("ClearVariableChildren")) || jr_seq(jswitch_53, jr_str("SceneVariableRemoveAt")) || jr_seq(jswitch_53, jr_str("GlobalVariableRemoveAt")) || jr_seq(jswitch_53, jr_str("SceneVariableChildCount")) || jr_seq(jswitch_53, jr_str("RemoveVariableAt")) || jr_seq(jswitch_53, jr_str("VariableRemoveChild")) || jr_seq(jswitch_53, jr_str("VariableChildExists2")) || jr_seq(jswitch_53, jr_str("VariableChildCount")) || jr_seq(jswitch_53, jr_str("CompareArgumentAsNumber")) || jr_seq(jswitch_53, jr_str("CopyVariableToArgument")) || jr_seq(jswitch_53, jr_str("CopyVariableToArgument2")) || jr_seq(jswitch_53, jr_str("CopyArgumentToVariable2")) || jr_seq(jswitch_53, jr_str("SendAsyncRequest")) || jr_seq(jswitch_53, jr_str("UnloadFile")) || jr_seq(jswitch_53, jr_str("SpatialSound::SetSoundPosition")) || jr_seq(jswitch_53, jr_str("SpatialSound::SetListenerPosition")) || jr_seq(jswitch_53, jr_str("GlobalVariableAsBoolean")) || jr_seq(jswitch_53, jr_str("SetGlobalVariableAsBoolean")) || jr_seq(jswitch_53, jr_str("GlobalVolume")) || jr_seq(jswitch_53, jr_str("Toolbar::SelectedTool")) || jr_seq(jswitch_53, jr_str("Toolbar::SetTool")) || jr_seq(jswitch_53, jr_str("Toolbar::UpdateToolSelection")) || jr_seq(jswitch_53, jr_str("SetGlobalVolume")) || jr_seq(jswitch_53, jr_str("ModGlobalVolume")) || jr_seq(jswitch_53, jr_str("SetSoundChannelPitch")) || jr_seq(jswitch_53, jr_str("SetSoundChannelVolume")) || jr_seq(jswitch_53, jr_str("SetMusicChannelVolume")) || jr_seq(jswitch_53, jr_str("ModVolumeMusicCanal")) || jr_seq(jswitch_53, jr_str("ModPitchMusicChannel")) || jr_seq(jswitch_53, jr_str("ModPlayingOffsetMusicChannel")) || jr_seq(jswitch_53, jr_str("ModPlayingOffsetSoundChannel")) || jr_seq(jswitch_53, jr_str("SoundChannelPlayingOffset")) || jr_seq(jswitch_53, jr_str("MusicChannelPlayingOffset")) || jr_seq(jswitch_53, jr_str("SoundChannelPitch")) || jr_seq(jswitch_53, jr_str("StopSoundChannel")) || jr_seq(jswitch_53, jr_str("StopMusicChannel")) || jr_seq(jswitch_53, jr_str("UnloadAllAudio")) || jr_seq(jswitch_53, jr_str("MusicPlaying")) || jr_seq(jswitch_53, jr_str("MusicPaused")) || jr_seq(jswitch_53, jr_str("SoundChannelVolume")) || jr_seq(jswitch_53, jr_str("MusicChannelVolume")) || jr_seq(jswitch_53, jr_str("MusicCanalVolume")) || jr_seq(jswitch_53, jr_str("FileSystem::MakeDirectory")) || jr_seq(jswitch_53, jr_str("FileSystem.MakeDirectory")) || jr_seq(jswitch_53, jr_str("Screenshot::TakeScreenshot")) || jr_seq(jswitch_53, jr_str("ShowLayer")) || jr_seq(jswitch_53, jr_str("HideLayer")) || jr_seq(jswitch_53, jr_str("LayerVisible")) || jr_seq(jswitch_53, jr_str("SetWindowTitle")) || jr_seq(jswitch_53, jr_str("SetAdaptGameResolutionAtRuntime")) || jr_seq(jswitch_53, jr_str("SetGameResolutionResizeMode")) || jr_seq(jswitch_53, jr_str("HideCursor")) || jr_seq(jswitch_53, jr_str("CacheSouris")) || jr_seq(jswitch_53, jr_str("ShowCursor")) || jr_seq(jswitch_53, jr_str("MontreSouris")) || jr_seq(jswitch_53, jr_str("IsMouseInsideCanvas")) || jr_seq(jswitch_53, jr_str("CameraBorderLeft")) || jr_seq(jswitch_53, jr_str("CameraBorderTop")) || jr_seq(jswitch_53, jr_str("CameraBorderRight")) || jr_seq(jswitch_53, jr_str("CameraBorderBottom")) || jr_seq(jswitch_53, jr_str("CameraAngle")) || jr_seq(jswitch_53, jr_str("SetCameraAngle")) || jr_seq(jswitch_53, jr_str("RotateCamera")) || jr_seq(jswitch_53, jr_str("SetGameResolutionSize")) || jr_seq(jswitch_53, jr_str("FollowObjectsWithCamera::FollowObjectsWithCamera")) || jr_seq(jswitch_53, jr_str("FollowObjectsWithCamera::FollowMultipleObjectsWithCamera")) || jr_seq(jswitch_53, jr_str("CopyCameraSettings::CopyCameraSettings")) || jr_seq(jswitch_53, jr_str("TravelToRandomPositions::TravelToRandomPositions")) || jr_seq(jswitch_53, jr_str("Tween::TweenSceneVariableNumber3")) || jr_seq(jswitch_53, jr_str("Tween::TweenCameraPosition")) || jr_seq(jswitch_53, jr_str("ZoomCamera")) || jr_seq(jswitch_53, jr_str("SetCameraCenterX")) || jr_seq(jswitch_53, jr_str("SetCameraCenterY")) || jr_seq(jswitch_53, jr_str("ClampCamera")) || jr_seq(jswitch_53, jr_str("DragCameraWithPointer::DragCameraWithPointer")) || jr_seq(jswitch_53, jr_str("PauseMusicChannel")) || jr_seq(jswitch_53, jr_str("ResumeMusicChannel")) || jr_seq(jswitch_53, jr_str("RePlaySoundCanal")) || jr_seq(jswitch_53, jr_str("PauseSoundCanal")) || jr_seq(jswitch_53, jr_str("FadeMusicVolume")) || jr_seq(jswitch_53, jr_str("FadeSoundVolume")) || jr_seq(jswitch_53, jr_str("MouseX")) || jr_seq(jswitch_53, jr_str("CursorX")) || jr_seq(jswitch_53, jr_str("MouseY")) || jr_seq(jswitch_53, jr_str("SourisY")) || jr_seq(jswitch_53, jr_str("SoundPaused")) || jr_seq(jswitch_53, jr_str("SoundStopped")) || jr_seq(jswitch_53, jr_str("SoundPlaying")) || jr_seq(jswitch_53, jr_str("VarScene")) || jr_seq(jswitch_53, jr_str("NumberVariable")) || jr_seq(jswitch_53, jr_str("StringVariable")) || jr_seq(jswitch_53, jr_str("SetStringVariable")) || jr_seq(jswitch_53, jr_str("JSONToVariableStructure2")) || jr_seq(jswitch_53, jr_str("JSONToGlobalVariableStructure")) || jr_seq(jswitch_53, jr_str("ModVarGlobalTxt")) || jr_seq(jswitch_53, jr_str("ModVarGlobal")) || jr_seq(jswitch_53, jr_str("ModVarSceneTxt")) || jr_seq(jswitch_53, jr_str("ModVarScene")) || jr_seq(jswitch_53, jr_str("SetNumberVariable")) || jr_seq(jswitch_53, jr_str("PinchGesture::IsPinching")) || jr_seq(jswitch_53, jr_str("TouchX")) || jr_seq(jswitch_53, jr_str("TouchY")) || jr_seq(jswitch_53, jr_str("HasTouchEnded")) || jr_seq(jswitch_53, jr_str("SystemInfo::HasTouchScreen")) || jr_seq(jswitch_53, jr_str("SystemInfo::IsPreview")) || jr_seq(jswitch_53, jr_str("AnyKeyReleased")) || jr_seq(jswitch_53, jr_str("VoiceRecognition::StartListening")) || jr_seq(jswitch_53, jr_str("VoiceRecognition::OnSuccess")) || jr_seq(jswitch_53, jr_str("VoiceRecognition::OnError")) || jr_seq(jswitch_53, jr_str("Gamepads::C_Any_Button_pressed")) || jr_seq(jswitch_53, jr_str("Gamepads::C_Button_released")) || jr_seq(jswitch_53, jr_str("SpriteMultitouchJoystick::StickForce")) || jr_seq(jswitch_53, jr_str("SpriteMultitouchJoystick::StickAngle")) || jr_seq(jswitch_53, jr_str("Gamepads::StickForce")) || jr_seq(jswitch_53, jr_str("Gamepads::IsButtonJustPressed")) || jr_seq(jswitch_53, jr_str("Gamepads::C_any_button_released")) || jr_seq(jswitch_53, jr_str("SpriteMultitouchJoystick::HasTouchStartedOnScreenSide")) || jr_seq(jswitch_53, jr_str("Player::IsSteppingOnFloor")) || jr_seq(jswitch_53, jr_str("MousePointerLock::RequestPointerLock")) || jr_seq(jswitch_53, jr_str("MousePointerLock::ExitPointerLock")) || jr_seq(jswitch_53, jr_str("MousePointerLock::isPointerActuallyLocked")) || jr_seq(jswitch_53, jr_str("MousePointerLock::isPointerLockUnavailable")) || jr_seq(jswitch_53, jr_str("MousePointerLock::isPointerLocked")) || jr_seq(jswitch_53, jr_str("MousePointerLock::isEmulatingPointerLock")) || jr_seq(jswitch_53, jr_str("MousePointerLock::IsMoving")) || jr_seq(jswitch_53, jr_str("MousePointerLock::MovementX")) || jr_seq(jswitch_53, jr_str("MousePointerLock::MovementY")) || jr_seq(jswitch_53, jr_str("MousePointerLock::TouchSpeedFactor")) || jr_seq(jswitch_53, jr_str("MousePointerLock::SetMovementX")) || jr_seq(jswitch_53, jr_str("MousePointerLock::SetMovementY")) || jr_seq(jswitch_53, jr_str("MousePointerLock::SetTouchSpeedFactor")) || jr_seq(jswitch_53, jr_str("CursorMovement::CursorIsMoving")) || jr_seq(jswitch_53, jr_str("CursorMovement::CursorStayStill")) || jr_seq(jswitch_53, jr_str("Gamepads::C_Controller_X_is_connected")) || jr_seq(jswitch_53, jr_str("Gamepads::C_Controller_type")) || jr_seq(jswitch_53, jr_str("Gamepads::C_Axis_pushed")) || jr_seq(jswitch_53, jr_str("SpriteMultitouchJoystick::IsDirectionPushed4Way")) || jr_seq(jswitch_53, jr_str("Gamepads::C_Button_pressed")) || jr_seq(jswitch_53, jr_str("SpriteMultitouchJoystick::IsButtonPressed")) || jr_seq(jswitch_53, jr_str("BackButton::onBackButtonPressed")) || jr_seq(jswitch_53, jr_str("KeyFromTextPressed")) || jr_seq(jswitch_53, jr_str("KeyPressed")) || jr_seq(jswitch_53, jr_str("DeviceVibration::StartVibration")) || jr_seq(jswitch_53, jr_str("DeviceVibration::StartVibrationPattern")) || jr_seq(jswitch_53, jr_str("SaveState::SetVariableSaveConfiguration")) || jr_seq(jswitch_53, jr_str("SaveState::SaveJustSucceeded")) || jr_seq(jswitch_53, jr_str("SaveState::SaveJustFailed")) || jr_seq(jswitch_53, jr_str("SaveState::LoadJustSucceeded")) || jr_seq(jswitch_53, jr_str("SaveState::LoadJustFailed")) || jr_seq(jswitch_53, jr_str("SaveState::TimeSinceLastSave")) || jr_seq(jswitch_53, jr_str("SaveState::TimeSinceLastLoad")) || jr_seq(jswitch_53, jr_str("DeviceSensors::ActivateOrientationListener")) || jr_seq(jswitch_53, jr_str("DeviceSensors::DeactivateOrientationListener")) || jr_seq(jswitch_53, jr_str("DeviceSensors::OrientationSensorActive")) || jr_seq(jswitch_53, jr_str("DeviceVibration::StopVibration")) || jr_seq(jswitch_53, jr_str("ResetTimer")) || jr_seq(jswitch_53, jr_str("NoCollisionPoint")) || jr_seq(jswitch_53, jr_str("AnyCollisionPoint")) || jr_seq(jswitch_53, jr_str("NoCursorOnVisibleObject")) || jr_seq(jswitch_53, jr_str("NoCursorOnObject")) || jr_seq(jswitch_53, jr_str("CursorOnAny")) || jr_seq(jswitch_53, jr_str("NoJoystickPressed")) || jr_seq(jswitch_53, jr_str("SpriteMultitouchJoystick::SpriteMultitouchJoystick::IsPressed")) || jr_seq(jswitch_53, jr_str("MouseButtonFromTextPressed")) || jr_seq(jswitch_53, jr_str("SourisBouton")) || jr_seq(jswitch_53, jr_str("MouseButtonPressed")) || jr_seq(jswitch_53, jr_str("SwipeGesture::EnableSwipeDetection")) || jr_seq(jswitch_53, jr_str("SwipeGesture::SetLayer")) || jr_seq(jswitch_53, jr_str("SwipeGesture::DrawSwipe")) || jr_seq(jswitch_53, jr_str("SwipeGesture::IsSwipeInProgress")) || jr_seq(jswitch_53, jr_str("SwipeGesture::HasSwipeJustEnded")) || jr_seq(jswitch_53, jr_str("SwipeGesture::SwipeDirection_4way")) || jr_seq(jswitch_53, jr_str("SwipeGesture::Distance")) || jr_seq(jswitch_53, jr_str("SwipeGesture::Duration")) || jr_seq(jswitch_53, jr_str("AnyKeyPressed")) || jr_seq(jswitch_53, jr_str("NbObjet")) || jr_seq(jswitch_53, jr_str("KeyReleased")) || jr_seq(jswitch_53, jr_str("MouseButtonReleased")) || jr_seq(jswitch_53, jr_str("Physics2::GravityY")) || jr_seq(jswitch_53, jr_str("Physics2::PrismaticJointLimitsEnabled")) || jr_seq(jswitch_53, jr_str("Physics2::PrismaticJointMotorEnabled")) || jr_seq(jswitch_53, jr_str("Physics2::RevoluteJointLimitsEnabled")) || jr_seq(jswitch_53, jr_str("Physics2::RevoluteJointMotorEnabled")) || jr_seq(jswitch_53, jr_str("Physics2::WheelJointMotorEnabled")) || jr_seq(jswitch_53, jr_str("Physics2::DistanceJointDampingRatio")) || jr_seq(jswitch_53, jr_str("Physics2::DistanceJointFrequency")) || jr_seq(jswitch_53, jr_str("Physics2::DistanceJointLength")) || jr_seq(jswitch_53, jr_str("Physics2::EnablePrismaticJointLimits")) || jr_seq(jswitch_53, jr_str("Physics2::EnablePrismaticJointMotor")) || jr_seq(jswitch_53, jr_str("Physics2::EnableRevoluteJointMotor")) || jr_seq(jswitch_53, jr_str("Physics2::EnableWheelJointMotor")) || jr_seq(jswitch_53, jr_str("Physics2::FrictionJointMaxForce")) || jr_seq(jswitch_53, jr_str("Physics2::FrictionJointMaxTorque")) || jr_seq(jswitch_53, jr_str("Physics2::GearJointRatio")) || jr_seq(jswitch_53, jr_str("Physics2::MotorJointAngularOffset")) || jr_seq(jswitch_53, jr_str("Physics2::MotorJointCorrectionFactor")) || jr_seq(jswitch_53, jr_str("Physics2::MotorJointMaxForce")) || jr_seq(jswitch_53, jr_str("Physics2::MotorJointMaxTorque")) || jr_seq(jswitch_53, jr_str("Physics2::MotorJointOffset")) || jr_seq(jswitch_53, jr_str("Physics2::MouseJointDampingRatio")) || jr_seq(jswitch_53, jr_str("Physics2::MouseJointFrequency")) || jr_seq(jswitch_53, jr_str("Physics2::MouseJointMaxForce")) || jr_seq(jswitch_53, jr_str("Physics2::PrismaticJointLimits")) || jr_seq(jswitch_53, jr_str("Physics2::PrismaticJointMaxMotorForce")) || jr_seq(jswitch_53, jr_str("Physics2::PrismaticJointMotorSpeed")) || jr_seq(jswitch_53, jr_str("Physics2::RevoluteJointLimits")) || jr_seq(jswitch_53, jr_str("Physics2::RevoluteJointMaxMotorTorque")) || jr_seq(jswitch_53, jr_str("Physics2::RopeJointMaxLength")) || jr_seq(jswitch_53, jr_str("Physics2::WeldJointDampingRatio")) || jr_seq(jswitch_53, jr_str("Physics2::WeldJointFrequency")) || jr_seq(jswitch_53, jr_str("Physics2::WheelJointDampingRatio")) || jr_seq(jswitch_53, jr_str("Physics2::WheelJointFrequency")) || jr_seq(jswitch_53, jr_str("Physics2::RevoluteJointMotorSpeed")) || jr_seq(jswitch_53, jr_str("Physics2::EnableRevoluteJointLimits")) || jr_seq(jswitch_53, jr_str("Physics2::WheelJointMaxMotorTorque")) || jr_seq(jswitch_53, jr_str("Physics2::WheelJointMotorSpeed")) || jr_seq(jswitch_53, jr_str("Physics2::Gravity")) || jr_seq(jswitch_53, jr_str("Physics2::TimeScale")) || jr_seq(jswitch_53, jr_str("Physics2::JointReactionForce")) || jr_seq(jswitch_53, jr_str("Physics2::MouseJointTarget")) || jr_seq(jswitch_53, jr_str("Physics2::Remove joint")) || jr_seq(jswitch_53, jr_str("HasAnyTouchOrMouseStarted")) || jr_seq(jswitch_53, jr_str("HasAnyTouchStarted")) || jr_seq(jswitch_53, jr_str("KeyFromTextJustPressed")) || jr_seq(jswitch_53, jr_str("SetBooleanVariable")) || jr_seq(jswitch_53, jr_str("BooleanVariable")) || jr_seq(jswitch_53, jr_str("VarGlobalTxt")) || jr_seq(jswitch_53, jr_str("BuiltinCommonInstructions::CompareStrings")) || jr_seq(jswitch_53, jr_str("TimerPaused")) || jr_seq(jswitch_53, jr_str("PauseTimer")) || jr_seq(jswitch_53, jr_str("UnPauseTimer")) || jr_seq(jswitch_53, jr_str("RepeatEveryXSeconds::Repeat")) || jr_seq(jswitch_53, jr_str("Timer")) || jr_seq(jswitch_53, jr_str("KeyFromTextReleased")) || jr_seq(jswitch_53, jr_str("CompareTimer")) || jr_seq(jswitch_53, jr_str("Inventories::HasItem")) || jr_seq(jswitch_53, jr_str("Inventories::AddItem")) || jr_seq(jswitch_53, jr_str("Inventories::RemoveItem")) || jr_seq(jswitch_53, jr_str("Sticker::IsStuck")) || jr_seq(jswitch_53, jr_str("Sticker::Sticker::IsStuck")) || jr_seq(jswitch_53, jr_str("Distance")) || jr_seq(jswitch_53, jr_str("LinkTools::LinkPathFinding::MoveTo")) || jr_seq(jswitch_53, jr_str("LinkTools::LinkPathFinding::ForgetPath")) || jr_seq(jswitch_53, jr_str("LinkTools::LinkPathFinding::HasReachedNode")) || jr_seq(jswitch_53, jr_str("LinkTools::LinkPathFinding::HasReachedDestination")) || jr_seq(jswitch_53, jr_str("LinkTools::LinkPathFinding::IsMoving")) || jr_seq(jswitch_53, jr_str("LinkTools::CanReach")) || jr_seq(jswitch_53, jr_str("LinkTools::CanReachWithMaxWeight")) || jr_seq(jswitch_53, jr_str("LinkTools::CanReachWithMaxLength")) || jr_seq(jswitch_53, jr_str("Isometry::SnapObjectToIsometricVirtualGrid")) || jr_seq(jswitch_53, jr_str("LinkTools::LinkIsometricRectangularNeighbors")) || jr_seq(jswitch_53, jr_str("MinesweeperFunctions::CalculateGridNeighbors")) || jr_seq(jswitch_53, jr_str("LinkTools::LinkHexagonalNeighbors")) || jr_seq(jswitch_53, jr_str("LinkedObjects::PickObjectsLinkedTo")) || jr_seq(jswitch_53, jr_str("LinkedObjects::RemoveLinkBetween")) || jr_seq(jswitch_53, jr_str("LinkedObjects::RemoveAllLinksOf")) || jr_seq(jswitch_53, jr_str("RectangleMovement::MoveToNearestCorner")) || jr_seq(jswitch_53, jr_str("RectangleMovement::MoveAlongBorderOfObject")) || jr_seq(jswitch_53, jr_str("LinkedObjects::LinkObjects")) || jr_seq(jswitch_53, jr_str("CharacterMovement::ChooseAnimationDirection")) || jr_seq(jswitch_53, jr_str("PickRandomInstance")) || jr_seq(jswitch_53, jr_str("AjoutHasard")) || jr_seq(jswitch_53, jr_str("ObjectStack::Contains")) || jr_seq(jswitch_53, jr_str("ObjectStack::ContainsAt")) || jr_seq(jswitch_53, jr_str("ObjectStack::HasOnTop")) || jr_seq(jswitch_53, jr_str("ObjectStack::ContainsBetween")) || jr_seq(jswitch_53, jr_str("SnapToGrid::SnapObjectToVirtualGrid")) || jr_seq(jswitch_53, jr_str("AjoutObjConcern")) || jr_seq(jswitch_53, jr_str("PickAllInstances")) || jr_seq(jswitch_53, jr_str("Raycaster3D::RaycastFromCameraCenter")) || jr_seq(jswitch_53, jr_str("SceneInstancesCount")) || jr_seq(jswitch_53, jr_str("BuiltinCommonInstructions::CompareNumbers")) || jr_seq(jswitch_53, jr_str("Egal")) || jr_seq(jswitch_53, jr_str("RenderToSprite::RenderObject")) || jr_seq(jswitch_53, jr_str("AllBinaryProject::Show")) || jr_seq(jswitch_53, jr_str("RenderToSprite::RenderScene")) || jr_seq(jswitch_53, jr_str("FixCamera")) || jr_seq(jswitch_53, jr_str("CentreCamera")) || jr_seq(jswitch_53, jr_str("CenterCameraOnObject")) || jr_seq(jswitch_53, jr_str("SceneJustResumed")) || jr_seq(jswitch_53, jr_str("WithThreeJS::Rotate3DCameraLikeHead")) || jr_seq(jswitch_53, jr_str("ChangeTimeScale")) || jr_seq(jswitch_53, jr_str("ChangeLayerTimeScale")) || jr_seq(jswitch_53, jr_str("TimeScale")) || jr_seq(jswitch_53, jr_str("CameraCenterX")) || jr_seq(jswitch_53, jr_str("CameraCenterY")) || jr_seq(jswitch_53, jr_str("LayerTimeScale"))) {
                { return jr_tv(jm_objects_3(this, l_name, l_index, l_picked), jfm); }
            jfall_53 = true; }
        }
    }
    return 0;
}
GDInstruction__m_withNumberFilter_4 :: proc(this: i64, p_name: i64, p_operator: i64, p_value: i64, p_inverted: i64) -> i64 {
    l_name: i64 = p_name;
    l_operator: i64 = p_operator;
    l_value: i64 = p_value;
    l_inverted: i64 = p_inverted;
    jfm := jr_enter();
    jbody: {
        jm_add_1(GDInstruction__uget_numberFilters(this), jr_arrayOfR([]i64{l_name, l_operator, l_value, (jx(jr_strOfBool(l_inverted)) or_break jbody)}));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        { return jr_ret(this, jfm); }
    }
    return 0;
}
GDInstruction__m_matchesNumbers_1 :: proc(this: i64, p_anyType: i64) -> i64 {
    l_anyType: i64 = p_anyType;
    jfm := jr_enter();
    jbody: {
        if true {
            jiterable_90 := jr_own(GDInstruction__uget_numberFilters(this)); defer jr_ldrop(&jiterable_90); jr_tpop(jfm);
            jiterator_90 := jr_own(jm_iterator_0(jiterable_90)); defer jr_ldrop(&jiterator_90); jr_tpop(jfm);
            for jexc == 0 && jr_tv(jm_hasNext_0(jiterator_90), jfm) != 0 {
                l_filter: i64 = jr_own(jm_next_0(jiterator_90)); defer jr_ldrop(&l_filter); jr_tpop(jfm);
                if jexc != 0 { break; }
            l_value: i64 = jm_numericVariable_2(this, l_anyType, (jx(jr_aget(l_filter, 0)) or_break jbody));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            if jr_tv(jt(jb(Boolean__s_parseBoolean_1((jx(jr_aget(l_filter, 3)) or_break jbody)) == (jx(GDInstructionOperands__s_compare_3(l_value, jr_aget(l_filter, 1), (jx(jm_number_1(this, (jx(jr_aget(l_filter, 2)) or_break jbody))) or_break jbody))) or_break jbody))), jfm) {
                { return 0; }
            }
            }
        }
        if jexc != 0 { return 0; }
        { return 1; }
    }
    return 0;
}
GDInstruction__m_withStringFilter_4 :: proc(this: i64, p_name: i64, p_operator: i64, p_text: i64, p_inverted: i64) -> i64 {
    l_name: i64 = p_name;
    l_operator: i64 = p_operator;
    l_text: i64 = p_text;
    l_inverted: i64 = p_inverted;
    jfm := jr_enter();
    jbody: {
        jm_add_1(GDInstruction__uget_stringFilters(this), jr_arrayOfR([]i64{l_name, l_operator, l_text, (jx(jr_strOfBool(l_inverted)) or_break jbody)}));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        { return jr_ret(this, jfm); }
    }
    return 0;
}
GDInstruction__m_withCaptionFilter_3 :: proc(this: i64, p_operator: i64, p_text: i64, p_inverted: i64) -> i64 {
    l_operator: i64 = p_operator;
    l_text: i64 = p_text;
    l_inverted: i64 = p_inverted;
    jfm := jr_enter();
    jbody: {
        jm_add_1(GDInstruction__uget_captionFilters(this), jr_arrayOfR([]i64{l_operator, l_text, (jx(jr_strOfBool(l_inverted)) or_break jbody)}));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        { return jr_ret(this, jfm); }
    }
    return 0;
}
GDInstruction__m_matchesCaptions_1 :: proc(this: i64, p_layer: i64) -> i64 {
    l_layer: i64 = p_layer;
    jfm := jr_enter();
    jbody: {
        if true {
            jiterable_91 := jr_own(GDInstruction__uget_captionFilters(this)); defer jr_ldrop(&jiterable_91); jr_tpop(jfm);
            jiterator_91 := jr_own(jm_iterator_0(jiterable_91)); defer jr_ldrop(&jiterator_91); jr_tpop(jfm);
            for jexc == 0 && jr_tv(jm_hasNext_0(jiterator_91), jfm) != 0 {
                l_filter: i64 = jr_own(jm_next_0(jiterator_91)); defer jr_ldrop(&l_filter); jr_tpop(jfm);
                if jexc != 0 { break; }
            l_comparison: i64 = jm_compareTo_1(jm_Text_0(l_layer), (jx(jm_text_1(this, (jx(jr_aget(l_filter, 1)) or_break jbody))) or_break jbody));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            if jr_tv(jt(jb(Boolean__s_parseBoolean_1((jx(jr_aget(l_filter, 2)) or_break jbody)) == (jx(GDInstructionOperands__s_compare_3(jl2d(l_comparison), (jx(jr_aget(l_filter, 0)) or_break jbody), jd(0.0))) or_break jbody))), jfm) {
                { return 0; }
            }
            }
        }
        if jexc != 0 { return 0; }
        { return 1; }
    }
    return 0;
}
GDInstruction__m_matchesStrings_1 :: proc(this: i64, p_anyType: i64) -> i64 {
    l_anyType: i64 = p_anyType;
    jfm := jr_enter();
    jbody: {
        if true {
            jiterable_92 := jr_own(GDInstruction__uget_stringFilters(this)); defer jr_ldrop(&jiterable_92); jr_tpop(jfm);
            jiterator_92 := jr_own(jm_iterator_0(jiterable_92)); defer jr_ldrop(&jiterator_92); jr_tpop(jfm);
            for jexc == 0 && jr_tv(jm_hasNext_0(jiterator_92), jfm) != 0 {
                l_filter: i64 = jr_own(jm_next_0(jiterator_92)); defer jr_ldrop(&l_filter); jr_tpop(jfm);
                if jexc != 0 { break; }
            l_stored: i64 = jr_own((jm_toString_0((jx(jm_get_2(GDInstruction__uget_variables(this), l_anyType, (jx(jr_aget(l_filter, 0)) or_break jbody))) or_break jbody)) if jt(jm_has_2(GDInstruction__uget_variables(this), l_anyType, (jx(jr_aget(l_filter, 0)) or_break jbody))) else jr_str(""))); defer jr_ldrop(&l_stored);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            if jr_tv(jt(jb(Boolean__s_parseBoolean_1((jx(jr_aget(l_filter, 3)) or_break jbody)) == (jx(GDInstructionOperands__s_compare_3(jl2d(jm_compareTo_1(l_stored, (jx(jm_text_1(this, (jx(jr_aget(l_filter, 2)) or_break jbody))) or_break jbody))), (jx(jr_aget(l_filter, 1)) or_break jbody), jd(0.0))) or_break jbody))), jfm) {
                { return 0; }
            }
            }
        }
        if jexc != 0 { return 0; }
        { return 1; }
    }
    return 0;
}
GDInstruction__m_withAccumulatedForce_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
        GDInstruction__uset_accumulatedForce(this, 1);
        jr_tpop(jfm);
        { return jr_ret(this, jfm); }
    return 0;
}
GDInstruction__m_withBehaviorAction_2 :: proc(this: i64, p_node: i64, p_defaults: i64) -> i64 {
    l_node: i64 = p_node;
    l_defaults: i64 = p_defaults;
    jfm := jr_enter();
        GDInstruction__uset_behaviorAction(this, 1);
        jr_tpop(jfm);
        jm_put_2(GDInstruction__uget_behaviorExpressions(this), GDInstruction__uget_type(this), l_node);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        GDInstruction__uset_behaviorDefaults(this, l_defaults);
        jr_tpop(jfm);
        { return jr_ret(this, jfm); }
    return 0;
}
GDInstruction__m_withHealthDefaults_2 :: proc(this: i64, p_initial: i64, p_maximum: i64) -> i64 {
    l_initial: i64 = p_initial;
    l_maximum: i64 = p_maximum;
    jfm := jr_enter();
        GDInstruction__uset_healthDefaults(this, jr_arrayOfR([]i64{jr_arrayOfR([]i64{jr_str("Health"), jr_str("Number"), l_initial}), jr_arrayOfR([]i64{jr_str("CurrentHealth"), jr_str("Number"), l_initial}), jr_arrayOfR([]i64{jr_str("MaxHealth"), jr_str("Number"), l_maximum})}));
        jr_tpop(jfm);
        { return jr_ret(this, jfm); }
    return 0;
}
GDInstruction__m_withSwipe_2 :: proc(this: i64, p_seconds: i64, p_distance: i64) -> i64 {
    l_seconds: i64 = p_seconds;
    l_distance: i64 = p_distance;
    jfm := jr_enter();
        GDInstruction__uset_swipeSeconds(this, l_seconds);
        jr_tpop(jfm);
        GDInstruction__uset_swipeDistance(this, l_distance);
        jr_tpop(jfm);
        { return jr_ret(this, jfm); }
    return 0;
}
GDInstruction__m_withBehaviorExpression_2 :: proc(this: i64, p_function: i64, p_node: i64) -> i64 {
    l_function: i64 = p_function;
    l_node: i64 = p_node;
    jfm := jr_enter();
        jm_put_2(GDInstruction__uget_behaviorExpressions(this), l_function, l_node);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        { return jr_ret(this, jfm); }
    return 0;
}
GDInstruction__m_behaviorValue_3 :: proc(this: i64, p_layer: i64, p_function: i64, p_argument: i64) -> i64 {
    l_layer: i64 = p_layer;
    l_function: i64 = p_function;
    l_argument: i64 = p_argument;
    jfm := jr_enter();
    jbody: {
        l_name: i64 = jr_own(jm_replace_2(l_function, jr_str("::this.gdUtil."), jr_str("::"))); defer jr_ldrop(&l_name);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if jr_tv(jt((jx(jm_endsWith_1(l_name, jr_str("::JoystickAngle"))) or_break jbody)), jfm) {
            { return jr_tv(jm_joystick_2(GDInstruction__uget_state(this), l_layer, 1), jfm); }
        }
        if jr_tv(jt((jx(jm_endsWith_1(l_name, jr_str("::JoystickForce"))) or_break jbody)), jfm) {
            { return jr_tv(jm_joystick_2(GDInstruction__uget_state(this), l_layer, 0), jfm); }
        }
        if jr_tv(jt((jx(jm_endsWith_1(l_name, jr_str(".ObjectStack::Height"))) or_break jbody)), jfm) {
            { return jr_tv(jl2d(jm_size_0((jx(jm_stack_1(GDInstruction__uget_state(this), l_layer)) or_break jbody))), jfm); }
        }
        if jr_tv(jt((jx(jm_endsWith_1(l_name, jr_str(".ObjectStack::HeightOf"))) or_break jbody)), jfm) {
            l_elements: i64 = jr_own(ArrayList__new_0()); defer jr_ldrop(&l_elements);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jm_collect_2(this, (jx(jm_trim_0(l_argument)) or_break jbody), l_elements);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            if jr_tv(jt((jx(jm_isEmpty_0(l_elements)) or_break jbody)), jfm) {
                { return jl2d((-1)); }
            }
            l_stack: i64 = jr_own(jm_stack_1(GDInstruction__uget_state(this), l_layer)); defer jr_ldrop(&l_stack);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            if jr_tv(jt(jb(jt(jb(GDInstruction__uget_selected(this) < (jx(jm_size_0(GDInstruction__uget_selection(this))) or_break jbody))) && jt((jx(jm_contains_1(l_elements, (jx(jm_get_1(GDInstruction__uget_selection(this), GDInstruction__uget_selected(this))) or_break jbody))) or_break jbody)))), jfm) {
                { return jr_tv(jl2d(jm_indexOf_1(l_stack, (jx(jm_get_1(GDInstruction__uget_selection(this), GDInstruction__uget_selected(this))) or_break jbody))), jfm); }
            }
            { return jr_tv(jl2d(jm_indexOf_1(l_stack, (jx(jm_sourceLayer_1(this, l_elements)) or_break jbody))), jfm); }
        }
        if jr_tv(jt((jx(jm_endsWith_1(l_name, jr_str(".ObjectSpawner::SpawnerCapacity"))) or_break jbody)), jfm) {
            { return jr_tv(jl2d(jgetf_capacity(jm_spawner_1(GDInstruction__uget_state(this), l_layer))), jfm); }
        }
        if jr_tv(jt((jx(jm_endsWith_1(l_name, jr_str(".ObjectSpawner::SpawnPeriod"))) or_break jbody)), jfm) {
            { return jr_tv(jgetf_period(jm_spawner_1(GDInstruction__uget_state(this), l_layer)), jfm); }
        }
        if jr_tv(jt(jb(jt((jx(jm_endsWith_1(l_name, jr_str("::AimingAngle"))) or_break jbody)) || jt((jx(jm_contains_1(l_name, jr_str(".PlayingCard::"))) or_break jbody)))), jfm) {
            { return jr_tv(GDInstructionOperands__m_behaviorValue_3(this, l_layer, l_function, l_argument), jfm); }
        }
        l_expression: i64 = jr_own(jm_get_1(GDInstruction__uget_behaviorExpressions(this), l_name)); defer jr_ldrop(&l_expression);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if jr_tv(jt(jb(l_expression == 0)), jfm) {
            { return jr_tv(GDInstructionOperands__m_behaviorValue_3(this, l_layer, l_function, l_argument), jfm); }
        }
        l_behavior: i64 = jr_own(jm_substring_2(l_name, ji((jx(String__m_indexOfChar_1(l_name, 46)) or_break jbody) + 1), (jx(jm_indexOf_1(l_name, jr_str("::"))) or_break jbody))); defer jr_ldrop(&l_behavior);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_arguments: i64 = jr_own((jr_arrayOfR([]i64{jr_str(""), l_layer, l_behavior}) if jt((jx(jm_isEmpty_0(l_argument)) or_break jbody)) else jr_arrayOfR([]i64{jr_str(""), l_layer, l_behavior, Double__s_valueOf_1(jm_number_1(this, l_argument))}))); defer jr_ldrop(&l_arguments);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_processExtensionParams_4(l_expression, l_arguments, jr_newArray(jr_alen(l_arguments)), jr_newArray(jr_alen(l_arguments)), (jx(jr_newArray(jr_alen(l_arguments))) or_break jbody));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        { return jr_tv(jm_doubleValue_0(((jx(jm_getReturnValue_0(l_expression)) or_break jbody))), jfm); }
    }
    return 0;
}
GDInstruction__m_withButtonFilter_2 :: proc(this: i64, p_type: i64, p_inverted: i64) -> i64 {
    l_type: i64 = p_type;
    l_inverted: i64 = p_inverted;
    jfm := jr_enter();
        GDInstruction__uset_buttonFilter(this, l_type);
        jr_tpop(jfm);
        GDInstruction__uset_buttonInverted(this, l_inverted);
        jr_tpop(jfm);
        { return jr_ret(this, jfm); }
    return 0;
}
GDInstruction__m_buttonMatches_2 :: proc(this: i64, p_layer: i64, p_type: i64) -> i64 {
    l_layer: i64 = p_layer;
    l_type: i64 = p_type;
    jfm := jr_enter();
    jbody: {
        if jr_tv(jt(jnot((jx(jm_layerVisible_1(GDInstruction__uget_state(this), (jx(jgetf_gdLayerName(jgetf_gdObject(l_layer))) or_break jbody))) or_break jbody))), jfm) {
            { return 0; }
        }
        if jr_tv(jt((jx(jm_endsWith_1(l_type, jr_str("::IsClicked"))) or_break jbody)), jfm) {
            { return jr_tv(jm_clicked_1(GDInstruction__uget_state(this), l_layer), jfm); }
        }
        if jr_tv(jt((jx(jm_endsWith_1(l_type, jr_str("::IsPressed"))) or_break jbody)), jfm) {
            { return jr_tv(jm_pressing_1(GDInstruction__uget_state(this), l_layer), jfm); }
        }
        if jr_tv(jt((jx(jm_endsWith_1(l_type, jr_str("::IsPressedOutside"))) or_break jbody)), jfm) {
            { return jr_tv(jm_pressedOutside_1(GDInstruction__uget_state(this), l_layer), jfm); }
        }
        l_over: i64 = jm_hovered_3(GDInstruction__uget_state(this), l_layer, (jx(jm_MouseX_0(GDInstruction__uget_util(this))) or_break jbody), (jx(jm_MouseY_0(GDInstruction__uget_util(this))) or_break jbody));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if jr_tv(jt((jx(jm_endsWith_1(l_type, jr_str("::IsHovered"))) or_break jbody)), jfm) {
            { return jr_tv(jb(jt(l_over) && jt(jnot(jm_pressing_1(GDInstruction__uget_state(this), l_layer)))), jfm); }
        }
        { return jr_tv(jb(jt(jb(jt(jnot(l_over)) && jt(jnot((jx(jm_pressing_1(GDInstruction__uget_state(this), l_layer)) or_break jbody))))) && jt(jnot(jm_pressedOutside_1(GDInstruction__uget_state(this), l_layer)))), jfm); }
    }
    return 0;
}
GDInstruction__m_withPointerSelection_1 :: proc(this: i64, p_name: i64) -> i64 {
    l_name: i64 = p_name;
    jfm := jr_enter();
        GDInstruction__uset_pointerSelection(this, l_name);
        jr_tpop(jfm);
        { return jr_ret(this, jfm); }
    return 0;
}
GDInstruction__m_withCollisionOrigin_2 :: proc(this: i64, p_x: i64, p_y: i64) -> i64 {
    l_x: i64 = p_x;
    l_y: i64 = p_y;
    jfm := jr_enter();
        GDInstruction__uset_originX(this, l_x);
        jr_tpop(jfm);
        GDInstruction__uset_originY(this, l_y);
        jr_tpop(jfm);
        { return jr_ret(this, jfm); }
    return 0;
}
GDInstruction__m_withPointerSource_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
        GDInstruction__uset_pointerSource(this, 1);
        jr_tpop(jfm);
        { return jr_ret(this, jfm); }
    return 0;
}
GDInstruction__m_withPointerFilter_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
        GDInstruction__uset_pointerFilter(this, 1);
        jr_tpop(jfm);
        { return jr_ret(this, jfm); }
    return 0;
}
GDInstruction__m_withCreatedMarchingField_2 :: proc(this: i64, p_width: i64, p_height: i64) -> i64 {
    l_width: i64 = p_width;
    l_height: i64 = p_height;
    jfm := jr_enter();
        GDInstruction__uset_fieldCellWidth(this, l_width);
        jr_tpop(jfm);
        GDInstruction__uset_fieldCellHeight(this, l_height);
        jr_tpop(jfm);
        { return jr_ret(jm_withNewestInstance_0(this), jfm); }
    return 0;
}
GDInstruction__m_withNewestStackMember_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
        GDInstruction__uset_newestStackMember(this, 1);
        jr_tpop(jfm);
        { return jr_ret(this, jfm); }
    return 0;
}
GDInstruction__m_withCreatedOrbitTarget_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
        { return jr_ret(jm_withNewestInstance_0(this), jfm); }
    return 0;
}
GDInstruction__m_withNewestInstance_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
        GDInstruction__uset_createdOrbitTarget(this, 1);
        jr_tpop(jfm);
        { return jr_ret(this, jfm); }
    return 0;
}
GDInstruction__m_withPlatformCollisionSelection_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
        GDInstruction__uset_platformCollisionSelection(this, 1);
        jr_tpop(jfm);
        { return jr_ret(this, jfm); }
    return 0;
}
GDInstruction__m_withIteratedCollisionTarget_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
        GDInstruction__uset_iteratedCollisionTarget(this, 1);
        jr_tpop(jfm);
        { return jr_ret(this, jfm); }
    return 0;
}
GDInstruction__m_withCollisionSlot_1 :: proc(this: i64, p_slot: i64) -> i64 {
    l_slot: i64 = p_slot;
    jfm := jr_enter();
        GDInstruction__uset_collisionSlot(this, l_slot);
        jr_tpop(jfm);
        { return jr_ret(this, jfm); }
    return 0;
}
GDInstruction__s_tileOverlap_5 :: proc(p_map: i64, p_left: i64, p_top: i64, p_right: i64, p_bottom: i64) -> i64 {
    if GDInstruction__sinit != 1 { GDInstruction__clinit(); if jexc != 0 { return 0; } }
    l_map: i64 = p_map;
    l_left: i64 = p_left;
    l_top: i64 = p_top;
    l_right: i64 = p_right;
    l_bottom: i64 = p_bottom;
    jfm := jr_enter();
    jbody: {
        l_surfaces: i64 = jr_own(jgetf_tileSurfaces(l_map)); defer jr_ldrop(&l_surfaces);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if true {
            l_i: i64 = 0; jr_tpop(jfm);
            jfirst_93 := true;
            for {
                if !jfirst_93 {
                    l_i = ji(l_i + 4); jr_tpop(jfm);
                }
                jfirst_93 = false;
                if !jr_tv(jt(jb(l_i < (jx(jr_alen(l_surfaces)) or_break jbody))), jfm) { break; }
            if jr_tv(jt(jb(jt(jb(jt(jb(jt(jb(jf(l_right) > jf(jl2d(ji(jm_getXP_0(l_map) + (jx(jr_aget(l_surfaces, l_i)) or_break jbody)))))) && jt(jb(jf(l_bottom) > jf(jl2d(ji(jm_getYP_0(l_map) + (jx(jr_aget(l_surfaces, ji(l_i + 1))) or_break jbody)))))))) && jt(jb(jf(l_left) < jf(jl2d(ji(jm_getXP_0(l_map) + (jx(jr_aget(l_surfaces, ji(l_i + 2))) or_break jbody)))))))) && jt(jb(jf(l_top) < jf(jl2d(ji(jm_getYP_0(l_map) + (jx(jr_aget(l_surfaces, ji(l_i + 3))) or_break jbody)))))))), jfm) {
                { return 1; }
            }
            }
        }
        { return 0; }
    }
    return 0;
}
GDInstruction__s_intersectsTiles_2 :: proc(p_map: i64, p_other: i64) -> i64 {
    if GDInstruction__sinit != 1 { GDInstruction__clinit(); if jexc != 0 { return 0; } }
    l_map: i64 = p_map;
    l_other: i64 = p_other;
    jfm := jr_enter();
    jbody: {
        l_surfaces: i64 = jr_own(jgetf_tileSurfaces(l_other)); defer jr_ldrop(&l_surfaces);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if jr_tv(jt(jb(l_surfaces == (jx(GDGameLayer__sget_NO_TILE_SURFACES()) or_break jbody))), jfm) {
            { return jr_tv(GDInstruction__s_tileOverlap_5(l_map, GDInstructionOperands__s_property_2((jx(jgetf_gdObject(l_other)) or_break jbody), jr_str("BoundingBoxLeft")), GDInstructionOperands__s_property_2((jx(jgetf_gdObject(l_other)) or_break jbody), jr_str("BoundingBoxTop")), GDInstructionOperands__s_property_2((jx(jgetf_gdObject(l_other)) or_break jbody), jr_str("BoundingBoxRight")), (jx(GDInstructionOperands__s_property_2((jx(jgetf_gdObject(l_other)) or_break jbody), jr_str("BoundingBoxBottom"))) or_break jbody)), jfm); }
        }
        if true {
            l_i: i64 = 0; jr_tpop(jfm);
            jfirst_94 := true;
            for {
                if !jfirst_94 {
                    l_i = ji(l_i + 4); jr_tpop(jfm);
                }
                jfirst_94 = false;
                if !jr_tv(jt(jb(l_i < (jx(jr_alen(l_surfaces)) or_break jbody))), jfm) { break; }
            if jr_tv(jt((jx(GDInstruction__s_tileOverlap_5(l_map, jl2d(ji(jm_getXP_0(l_other) + (jx(jr_aget(l_surfaces, l_i)) or_break jbody))), jl2d(ji(jm_getYP_0(l_other) + (jx(jr_aget(l_surfaces, ji(l_i + 1))) or_break jbody))), jl2d(ji(jm_getXP_0(l_other) + (jx(jr_aget(l_surfaces, ji(l_i + 2))) or_break jbody))), jl2d(ji(jm_getYP_0(l_other) + (jx(jr_aget(l_surfaces, ji(l_i + 3))) or_break jbody))))) or_break jbody)), jfm) {
                { return 1; }
            }
            }
        }
        { return 0; }
    }
    return 0;
}
GDInstruction__s_orbitContact_3 :: proc(p_surface: i64, p_moving: i64, p_contact: i64) -> i64 {
    if GDInstruction__sinit != 1 { GDInstruction__clinit(); if jexc != 0 { return 0; } }
    l_surface: i64 = p_surface;
    l_moving: i64 = p_moving;
    l_contact: i64 = jr_own(p_contact); defer jr_ldrop(&l_contact);
    jfm := jr_enter();
    jbody: {
        l_angle: i64 = Math__s_toRadians_1(jl2d(jm_Angle_0(l_surface)));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_cos: i64 = Math__s_cos_1(l_angle);
        jr_tpop(jfm);
        l_sin: i64 = Math__s_sin_1(l_angle);
        jr_tpop(jfm);
        l_dx: i64 = jl2d(ji((jx(jm_CenterX_0(l_moving)) or_break jbody) - jm_CenterX_0(l_surface)));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_dy: i64 = jl2d(ji((jx(jm_CenterY_0(l_moving)) or_break jbody) - jm_CenterY_0(l_surface)));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_c: i64 = jr_dabs(l_cos);
        jr_tpop(jfm);
        l_s: i64 = jr_dabs(l_sin);
        jr_tpop(jfm);
        if jr_tv(jt(jb(jt(jb(jf(jd(jf(jd(2.0)) * jf(jr_dabs(l_dx)))) > jf(jd(jf(jd(jf(jl2d(jgetf_width(l_moving))) + jf(jd(jf(l_c) * jf(jl2d(jgetf_width(l_surface))))))) + jf(jd(jf(l_s) * jf((jx(jl2d(jgetf_height(l_surface))) or_break jbody)))))))) || jt(jb(jf(jd(jf(jd(2.0)) * jf(jr_dabs(l_dy)))) > jf(jd(jf(jd(jf(jl2d(jgetf_height(l_moving))) + jf(jd(jf(l_s) * jf(jl2d(jgetf_width(l_surface))))))) + jf(jd(jf(l_c) * jf((jx(jl2d(jgetf_height(l_surface))) or_break jbody)))))))))), jfm) {
            { return 0; }
        }
        l_u: i64 = jd(jf(jd(jf(l_dx) * jf(l_cos))) + jf(jd(jf(l_dy) * jf(l_sin))));
        jr_tpop(jfm);
        l_v: i64 = jd(jf(jd(jf(l_dy) * jf(l_cos))) - jf(jd(jf(l_dx) * jf(l_sin))));
        jr_tpop(jfm);
        l_along: i64 = jd(jf(jd(jf((jd(jf(jd(jf(jl2d(jgetf_width(l_surface))) + jf(jd(jf(l_c) * jf(jl2d(jgetf_width(l_moving))))))) + jf(jd(jf(l_s) * jf(jl2d(jgetf_height(l_moving)))))))) * jf(jd(0.5)))) - jf(jr_dabs(l_u)));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_across: i64 = jd(jf(jd(jf((jd(jf(jd(jf(jl2d(jgetf_height(l_surface))) + jf(jd(jf(l_s) * jf(jl2d(jgetf_width(l_moving))))))) + jf(jd(jf(l_c) * jf(jl2d(jgetf_height(l_moving)))))))) * jf(jd(0.5)))) - jf(jr_dabs(l_v)));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if jr_tv(jt(jb(jt(jb(jf(l_along) < jf(jd(0.0)))) || jt(jb(jf(l_across) < jf(jd(0.0)))))), jfm) {
            { return 0; }
        }
        if jr_tv(jt(jb((jx(jr_alen(l_contact)) or_break jbody) == 3)), jfm) {
            l_sign: i64 = Math__s_copySign_2(jd(1.0), (l_u if jt(jb(jf(l_along) < jf(l_across))) else l_v));
            jr_tpop(jfm);
            jr_aset(l_contact, 0, jd(jf(l_sign) * jf(((l_cos if jt(jb(jf(l_along) < jf(l_across))) else jd(-jf(l_sin)))))));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jr_aset(l_contact, 1, jd(jf(l_sign) * jf(((l_sin if jt(jb(jf(l_along) < jf(l_across))) else l_cos)))));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jr_aset(l_contact, 2, jd(jf(jr_dmin(l_along, l_across)) + jf(jd(1.0))));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
        { return 1; }
    }
    return 0;
}
GDInstruction__s_fieldContact_3 :: proc(p_field: i64, p_body: i64, p_displacement: i64) -> i64 {
    if GDInstruction__sinit != 1 { GDInstruction__clinit(); if jexc != 0 { return 0; } }
    l_field: i64 = p_field;
    l_body: i64 = p_body;
    l_displacement: i64 = jr_own(p_displacement); defer jr_ldrop(&l_displacement);
    jfm := jr_enter();
    jbody: {
        l_left: i64 = GDInstructionOperands__s_edgeCoordinate_2(l_body, jr_str("BoundingBoxLeft"));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_right: i64 = GDInstructionOperands__s_edgeCoordinate_2(l_body, jr_str("BoundingBoxRight"));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_top: i64 = GDInstructionOperands__s_edgeCoordinate_2(l_body, jr_str("BoundingBoxTop"));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_bottom: i64 = GDInstructionOperands__s_edgeCoordinate_2(l_body, jr_str("BoundingBoxBottom"));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_west: i64 = jd(0.0);
        l_east: i64 = jd(0.0);
        l_north: i64 = jd(0.0);
        l_south: i64 = jd(0.0);
        l_bounds: i64 = jr_own(jm_hitboxes_0(l_field)); defer jr_ldrop(&l_bounds);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if true {
            l_i: i64 = 0; jr_tpop(jfm);
            jfirst_95 := true;
            for {
                if !jfirst_95 {
                    l_i = ji(l_i + 4); jr_tpop(jfm);
                }
                jfirst_95 = false;
                if !jr_tv(jt(jb(l_i < (jx(jr_alen(l_bounds)) or_break jbody))), jfm) { break; }
            l_x: i64 = jr_aget(l_bounds, l_i);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            l_y: i64 = jr_aget(l_bounds, ji(l_i + 1));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            l_endX: i64 = ji(l_x + jr_aget(l_bounds, ji(l_i + 2)));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            l_endY: i64 = ji(l_y + jr_aget(l_bounds, ji(l_i + 3)));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            if jr_tv(jt(jb(jt(jb(jt(jb(jt(jb(jf(l_right) <= jf(jl2d(l_x)))) || jt(jb(jf(l_left) >= jf(jl2d(l_endX)))))) || jt(jb(jf(l_top) >= jf(jl2d(l_endY)))))) || jt(jb(jf(l_bottom) <= jf(jl2d(l_y)))))), jfm) {
                { continue; }
            }
            if jr_tv(jt(jb((jx(jr_alen(l_displacement)) or_break jbody) == 0)), jfm) {
                { return 1; }
            }
            l_west = jr_dmax(l_west, jd(jf(l_right) - jf(jl2d(l_x))));
            jr_tpop(jfm);
            l_east = jr_dmax(l_east, jd(jf(jl2d(l_endX)) - jf(l_left)));
            jr_tpop(jfm);
            l_north = jr_dmax(l_north, jd(jf(l_bottom) - jf(jl2d(l_y))));
            jr_tpop(jfm);
            l_south = jr_dmax(l_south, jd(jf(jl2d(l_endY)) - jf(l_top)));
            jr_tpop(jfm);
            }
        }
        if jr_tv(jt(jb(jf(l_west) == jf(jd(0.0)))), jfm) {
            { return 0; }
        }
        l_dx: i64 = (jd(-jf(Math__s_ceil_1(l_west))) if jt(jb(jf(l_west) < jf(l_east))) else Math__s_ceil_1(l_east));
        jr_tpop(jfm);
        l_dy: i64 = (jd(-jf(Math__s_ceil_1(l_north))) if jt(jb(jf(l_north) < jf(l_south))) else Math__s_ceil_1(l_south));
        jr_tpop(jfm);
        jr_aset(l_displacement, 0, (l_dx if jt(jb(jf(jr_dabs(l_dx)) < jf(jr_dabs(l_dy)))) else jd(0.0)));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jr_aset(l_displacement, 1, (jd(0.0) if jt(jb(jf(jr_dabs(l_dx)) < jf(jr_dabs(l_dy)))) else l_dy));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        { return 1; }
    }
    return 0;
}
GDInstruction__s_intersects_2 :: proc(p_first: i64, p_second: i64) -> i64 {
    if GDInstruction__sinit != 1 { GDInstruction__clinit(); if jexc != 0 { return 0; } }
    l_first: i64 = p_first;
    l_second: i64 = p_second;
    jfm := jr_enter();
    jbody: {
        if jr_tv(jt(jb(jt(jb(jt(jb(l_first == l_second)) || jt((jx(jm_isDestroyed_0(l_first)) or_break jbody)))) || jt((jx(jm_isDestroyed_0(l_second)) or_break jbody)))), jfm) {
            { return 0; }
        }
        if jr_tv(jt(jb((jx(jgetf_field(l_first)) or_break jbody) != (jx(GDMarchingField__sget_EMPTY()) or_break jbody))), jfm) {
            { return jr_tv(GDInstruction__s_fieldContact_3((jx(jgetf_field(l_first)) or_break jbody), l_second, GDInstruction__sget_NO_CONTACT()), jfm); }
        }
        if jr_tv(jt(jb((jx(jgetf_field(l_second)) or_break jbody) != (jx(GDMarchingField__sget_EMPTY()) or_break jbody))), jfm) {
            { return jr_tv(GDInstruction__s_fieldContact_3((jx(jgetf_field(l_second)) or_break jbody), l_first, GDInstruction__sget_NO_CONTACT()), jfm); }
        }
        if jr_tv(jt(jb(jt((jx(jm_hasPathBox_0(l_first)) or_break jbody)) && jt((jx(jm_hasPathBox_0(l_second)) or_break jbody)))), jfm) {
            { return jr_tv(jm_pathContact_1(l_first, l_second), jfm); }
        }
        l_a: i64 = jr_own(jgetf_gdObject(l_first)); defer jr_ldrop(&l_a);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_b: i64 = jr_own(jgetf_gdObject(l_second)); defer jr_ldrop(&l_b);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if jr_tv(jt(jb(jt((jx(jgetf_orbitSurface(l_b)) or_break jbody)) && jt(jb((jx(jm_Angle_0(l_a)) or_break jbody) == 0)))), jfm) {
            { return jr_tv(GDInstruction__s_orbitContact_3(l_b, l_a, GDInstruction__sget_NO_CONTACT()), jfm); }
        }
        if jr_tv(jt(jb(jt((jx(jgetf_orbitSurface(l_a)) or_break jbody)) && jt(jb((jx(jm_Angle_0(l_b)) or_break jbody) == 0)))), jfm) {
            { return jr_tv(GDInstruction__s_orbitContact_3(l_a, l_b, GDInstruction__sget_NO_CONTACT()), jfm); }
        }
        if jr_tv(jt(jb(jt(jb(jt(jb(jt(jb(jt(jb(jt(jb((jx(jm_Angle_0(l_a)) or_break jbody) == 0)) && jt(jb((jx(jm_Angle_0(l_b)) or_break jbody) == 0)))) && jt(jb((jx(jgetf_width(l_a)) or_break jbody) > 0)))) && jt(jb((jx(jgetf_height(l_a)) or_break jbody) > 0)))) && jt(jb((jx(jgetf_width(l_b)) or_break jbody) > 0)))) && jt(jb((jx(jgetf_height(l_b)) or_break jbody) > 0)))), jfm) {
            if jr_tv(jt(jb(jt(jb((jx(jr_alen(jm_collisionParts_0(l_a))) or_break jbody) > 0)) && jt(jb((jx(jr_alen(jm_collisionParts_0(l_b))) or_break jbody) == 0)))), jfm) {
                { return jr_tv(jm_intersectsCenteredParts_1(l_a, l_b), jfm); }
            }
            if jr_tv(jt(jb(jt(jb((jx(jr_alen(jm_collisionParts_0(l_b))) or_break jbody) > 0)) && jt(jb((jx(jr_alen(jm_collisionParts_0(l_a))) or_break jbody) == 0)))), jfm) {
                { return jr_tv(jm_intersectsCenteredParts_1(l_b, l_a), jfm); }
            }
        }
        if jr_tv(jt(jb(jt(jb(jt(jb(jt(jb(jt(jb((jx(jgetf_width(l_a)) or_break jbody) > 0)) && jt(jb((jx(jgetf_width(l_b)) or_break jbody) > 0)))) && jt(jb((jx(jgetf_height(l_a)) or_break jbody) > 0)))) && jt(jb((jx(jgetf_height(l_b)) or_break jbody) > 0)))) && jt((jb(jt(jb(jt(jb(jt(jb(jf((jx(GDInstructionOperands__s_property_2(l_a, jr_str("BoundingBoxRight"))) or_break jbody)) < jf((jx(GDInstructionOperands__s_property_2(l_b, jr_str("BoundingBoxLeft"))) or_break jbody)))) || jt(jb(jf((jx(GDInstructionOperands__s_property_2(l_b, jr_str("BoundingBoxRight"))) or_break jbody)) < jf((jx(GDInstructionOperands__s_property_2(l_a, jr_str("BoundingBoxLeft"))) or_break jbody)))))) || jt(jb(jf((jx(GDInstructionOperands__s_property_2(l_a, jr_str("BoundingBoxBottom"))) or_break jbody)) < jf((jx(GDInstructionOperands__s_property_2(l_b, jr_str("BoundingBoxTop"))) or_break jbody)))))) || jt(jb(jf((jx(GDInstructionOperands__s_property_2(l_b, jr_str("BoundingBoxBottom"))) or_break jbody)) < jf((jx(GDInstructionOperands__s_property_2(l_a, jr_str("BoundingBoxTop"))) or_break jbody))))))))), jfm) {
            { return 0; }
        }
        if jr_tv(jt(jb((jx(jgetf_tileSurfaces(l_first)) or_break jbody) != (jx(GDGameLayer__sget_NO_TILE_SURFACES()) or_break jbody))), jfm) {
            { return jr_tv(GDInstruction__s_intersectsTiles_2(l_first, l_second), jfm); }
        }
        if jr_tv(jt(jb((jx(jgetf_tileSurfaces(l_second)) or_break jbody) != (jx(GDGameLayer__sget_NO_TILE_SURFACES()) or_break jbody))), jfm) {
            { return jr_tv(GDInstruction__s_intersectsTiles_2(l_second, l_first), jfm); }
        }
        if jr_tv(jt(jb(jt(jb(jt(jb(jt(jb((jx(jgetf_width(l_b)) or_break jbody) == 0)) && jt(jb((jx(jgetf_height(l_b)) or_break jbody) == 0)))) && jt(jb((jx(jgetf_width(l_a)) or_break jbody) > 0)))) && jt(jb((jx(jgetf_height(l_a)) or_break jbody) > 0)))), jfm) {
            { return jr_tv(jm_isCollision_2((jx(jm_getCollidableInferface_0(l_second)) or_break jbody), l_second, l_first), jfm); }
        }
        { return jr_tv(jm_isCollision_2((jx(jm_getCollidableInferface_0(l_first)) or_break jbody), l_first, l_second), jfm); }
    }
    return 0;
}
GDInstruction__s_restrictLinkSource_2 :: proc(p_layers: i64, p_source: i64) -> i64 {
    if GDInstruction__sinit != 1 { GDInstruction__clinit(); if jexc != 0 { return 0; } }
    l_layers: i64 = p_layers;
    l_source: i64 = p_source;
    jfm := jr_enter();
    jbody: {
        if jr_tv(jt((jx(jm_contains_1(l_layers, l_source)) or_break jbody)), jfm) {
            jm_clear_0(l_layers);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jm_add_1(l_layers, l_source);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
    }
    return 0;
}
GDInstruction__m_followRectangleBorder_1 :: proc(this: i64, p_picked: i64) -> i64 {
    l_picked: i64 = p_picked;
    jfm := jr_enter();
    jbody: {
        jm_collect_2(this, (jx(jm_p_1(this, 1)) or_break jbody), GDInstruction__uget_selection(this));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if jr_tv(jt(jb((jx(jr_alen(l_picked)) or_break jbody) == 1)), jfm) {
            GDInstruction__s_restrictLinkSource_2(GDInstruction__uget_selection(this), (jx(jr_aget(l_picked, 0)) or_break jbody));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
        l_centers: i64 = jr_own(ArrayList__new_0()); defer jr_ldrop(&l_centers);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_collect_2(this, (jx(jm_p_1(this, 3)) or_break jbody), l_centers);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_chooseCorner: i64 = jm_equals_1(GDInstruction__uget_type(this), jr_str("RectangleMovement::MoveToNearestCorner"));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if true {
            jiterable_96 := jr_own(GDInstruction__uget_selection(this)); defer jr_ldrop(&jiterable_96); jr_tpop(jfm);
            jiterator_96 := jr_own(jm_iterator_0(jiterable_96)); defer jr_ldrop(&jiterator_96); jr_tpop(jfm);
            for jexc == 0 && jr_tv(jm_hasNext_0(jiterator_96), jfm) != 0 {
                l_moving: i64 = jr_own(jm_next_0(jiterator_96)); defer jr_ldrop(&l_moving); jr_tpop(jfm);
                if jexc != 0 { break; }
            if jr_tv(jt(jb(jt((jx(jm_isDestroyed_0(l_moving)) or_break jbody)) || jt(jb((jx(jgetf_rectanglePath(l_moving)) or_break jbody) == (jx(GDRectanglePath__sget_EMPTY()) or_break jbody))))), jfm) {
                { continue; }
            }
            l_selectedCenter: i64 = (-1);
            l_distance: i64 = Double__sget_POSITIVE_INFINITY();
            jr_tpop(jfm);
            if true {
                l_i: i64 = 0; jr_tpop(jfm);
                jfirst_97 := true;
                for {
                    if !jfirst_97 {
                        l_i = ji(l_i + 1); jr_tpop(jfm);
                    }
                    jfirst_97 = false;
                    if !jr_tv(jt(jb(l_i < (jx(jm_size_0(l_centers)) or_break jbody))), jfm) { break; }
                l_center: i64 = jr_own(jm_get_1(l_centers, l_i)); defer jr_ldrop(&l_center);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                if jr_tv(jt(jb(jt(jb(l_moving == l_center)) || jt((jx(jm_isDestroyed_0(l_center)) or_break jbody)))), jfm) {
                    { continue; }
                }
                if jr_tv(jt((jx(jm_contains_1((jx(jgetf_linkedGDGameLayerList(l_moving)) or_break jbody), l_center)) or_break jbody)), jfm) {
                    l_selectedCenter = l_i;
                    jr_tpop(jfm);
                    { break; }
                }
                l_nextDistance: i64 = GDInstructionOperands__s_distanceToClosestEdge_2(l_center, l_moving);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                if jr_tv(jt(jb(jf(l_nextDistance) < jf(l_distance))), jfm) {
                    l_distance = l_nextDistance;
                    jr_tpop(jfm);
                    l_selectedCenter = l_i;
                    jr_tpop(jfm);
                }
                }
            }
            if jr_tv(jt(jb(l_selectedCenter < 0)), jfm) {
                { continue; }
            }
            l_center: i64 = jr_own(jm_get_1(l_centers, l_selectedCenter)); defer jr_ldrop(&l_center);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            if jr_tv(jt(jnot((jx(jm_contains_1((jx(jgetf_linkedGDGameLayerList(l_moving)) or_break jbody), l_center)) or_break jbody))), jfm) {
                GDInstruction__s_link_2(l_moving, l_center);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                jm_set_3(GDInstruction__uget_variables(this), (jx(jgetf_gdObject(l_moving)) or_break jbody), jr_str("__RectangleMovement.Linked"), Boolean__s_valueOf_1(1));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                jm_set_3(GDInstruction__uget_variables(this), (jx(jgetf_gdObject(l_moving)) or_break jbody), jr_str("__RectangleMovement.DistanceToClosestEdge"), Double__s_valueOf_1(l_distance));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
            }
            l_path: i64 = jr_own(jgetf_rectanglePath(l_moving)); defer jr_ldrop(&l_path);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jm_set_2(l_path, jr_str("SetLeft"), (jx(GDInstructionOperands__s_edgeCoordinate_2(l_center, jr_str("BoundingBoxLeft"))) or_break jbody));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jm_set_2(l_path, jr_str("SetRight"), (jx(GDInstructionOperands__s_edgeCoordinate_2(l_center, jr_str("BoundingBoxRight"))) or_break jbody));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jm_set_2(l_path, jr_str("SetTop"), (jx(GDInstructionOperands__s_edgeCoordinate_2(l_center, jr_str("BoundingBoxTop"))) or_break jbody));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jm_set_2(l_path, jr_str("SetBottom"), (jx(GDInstructionOperands__s_edgeCoordinate_2(l_center, jr_str("BoundingBoxBottom"))) or_break jbody));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            if jr_tv(jt(l_chooseCorner), jfm) {
                jm_nearestCorner_2(l_path, (jx(GDInstructionOperands__s_movingCenter_2(l_moving, 1)) or_break jbody), (jx(GDInstructionOperands__s_movingCenter_2(l_moving, 0)) or_break jbody));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
            }
            }
        }
        if jexc != 0 { return 0; }
        { return 1; }
    }
    return 0;
}
GDInstruction__m_withUnlinkOnDelete_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
        GDInstruction__uset_unlinkOnDelete(this, 1);
        jr_tpop(jfm);
        { return jr_ret(this, jfm); }
    return 0;
}
GDInstruction__s_unlinkAll_1 :: proc(p_owner: i64) -> i64 {
    if GDInstruction__sinit != 1 { GDInstruction__clinit(); if jexc != 0 { return 0; } }
    l_owner: i64 = p_owner;
    jfm := jr_enter();
    jbody: {
        l_links: i64 = jr_own(jgetf_linkedGDGameLayerList(l_owner)); defer jr_ldrop(&l_links);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if true {
            l_n: i64 = ji(jm_size_0(l_links) - 1); jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jfirst_98 := true;
            for {
                if !jfirst_98 {
                    l_n = ji(l_n - 1); jr_tpop(jfm);
                }
                jfirst_98 = false;
                if !jr_tv(jt(jb(l_n >= 0)), jfm) { break; }
            l_partner: i64 = jr_own(jm_get_1(l_links, l_n)); defer jr_ldrop(&l_partner);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jm_remove_1((jx(jgetf_linkedGDGameLayerList(l_partner)) or_break jbody), l_owner);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            }
        }
        jm_clear_0(l_links);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
    }
    return 0;
}
GDInstruction__s_link_2 :: proc(p_first: i64, p_second: i64) -> i64 {
    if GDInstruction__sinit != 1 { GDInstruction__clinit(); if jexc != 0 { return 0; } }
    l_first: i64 = p_first;
    l_second: i64 = p_second;
    jfm := jr_enter();
    jbody: {
        if jr_tv(jt(jb(jt(jb(jt(jb(l_first == l_second)) || jt((jx(jm_isDestroyed_0(l_first)) or_break jbody)))) || jt((jx(jm_isDestroyed_0(l_second)) or_break jbody)))), jfm) {
            { return 0; }
        }
        if jr_tv(jt(jnot((jx(jm_contains_1((jx(jgetf_linkedGDGameLayerList(l_first)) or_break jbody), l_second)) or_break jbody))), jfm) {
            jm_add_1((jx(jgetf_linkedGDGameLayerList(l_first)) or_break jbody), l_second);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
        if jr_tv(jt(jnot((jx(jm_contains_1((jx(jgetf_linkedGDGameLayerList(l_second)) or_break jbody), l_first)) or_break jbody))), jfm) {
            jm_add_1((jx(jgetf_linkedGDGameLayerList(l_second)) or_break jbody), l_first);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
    }
    return 0;
}
GDInstruction__s_bombCoordinate_1 :: proc(p_position: i64) -> i64 {
    if GDInstruction__sinit != 1 { GDInstruction__clinit(); if jexc != 0 { return 0; } }
    l_position: i64 = p_position;
    jfm := jr_enter();
        { return jr_tv(ji(ji(Math__s_round_1(jd(jf(jl2d(l_position)) / jf(jl2d(GDInstruction__sget_BOMB_CELL()))))) * GDInstruction__sget_BOMB_CELL()), jfm); }
    return 0;
}
GDInstruction__m_canPutBomb_1 :: proc(this: i64, p_player: i64) -> i64 {
    l_player: i64 = p_player;
    jfm := jr_enter();
    jbody: {
        l_settings: i64 = jr_own(jr_concat(jr_concat(jr_str("__behavior."), jm_p_1(this, 1)), jr_str("."))); defer jr_ldrop(&l_settings);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_capacity: i64 = jr_d2i(jm_numericVariable_2(this, (jx(jgetf_gdObject(l_player)) or_break jbody), jr_concat(l_settings, jr_str("BombCapacity"))));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_id: i64 = jr_d2i(jm_numericVariable_2(this, (jx(jgetf_gdObject(l_player)) or_break jbody), jr_concat(l_settings, jr_str("Id"))));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_x: i64 = GDInstruction__s_bombCoordinate_1((jx(jm_X_0((jx(jgetf_gdObject(l_player)) or_break jbody))) or_break jbody));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_y: i64 = GDInstruction__s_bombCoordinate_1((jx(jm_Y_0((jx(jgetf_gdObject(l_player)) or_break jbody))) or_break jbody));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_collectScene_2(this, jm_p_1(this, 2), (jx(jgetf_bombCandidates(GDInstruction__uget_state(this))) or_break jbody));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_owned: i64 = 0;
        if true {
            jiterable_99 := jr_own((jx(jgetf_bombCandidates(GDInstruction__uget_state(this))) or_break jbody)); defer jr_ldrop(&jiterable_99); jr_tpop(jfm);
            jiterator_99 := jr_own(jm_iterator_0(jiterable_99)); defer jr_ldrop(&jiterator_99); jr_tpop(jfm);
            for jexc == 0 && jr_tv(jm_hasNext_0(jiterator_99), jfm) != 0 {
                l_bomb: i64 = jr_own(jm_next_0(jiterator_99)); defer jr_ldrop(&l_bomb); jr_tpop(jfm);
                if jexc != 0 { break; }
            if jr_tv(jt((jx(jm_isDestroyed_0(l_bomb)) or_break jbody)), jfm) {
                { continue; }
            }
            if jr_tv(jt(jb(jt(jb((jx(jm_X_0((jx(jgetf_gdObject(l_bomb)) or_break jbody))) or_break jbody) == l_x)) && jt(jb((jx(jm_Y_0((jx(jgetf_gdObject(l_bomb)) or_break jbody))) or_break jbody) == l_y)))), jfm) {
                { return 0; }
            }
            if jr_tv(jt(jb(jf((jx(jm_numericVariable_2(this, (jx(jgetf_gdObject(l_bomb)) or_break jbody), jr_concat(jr_concat(jr_str("__behavior."), (jx(jm_p_1(this, 3)) or_break jbody)), jr_str(".PlayerId")))) or_break jbody)) == jf(jl2d(l_id)))), jfm) {
                l_owned = ji(l_owned + 1);
            }
            }
        }
        if jexc != 0 { return 0; }
        { return jr_tv(jb(l_owned < l_capacity), jfm); }
    }
    return 0;
}
GDInstruction__m_putBomb_1 :: proc(this: i64, p_player: i64) -> i64 {
    l_player: i64 = p_player;
    jfm := jr_enter();
    jbody: {
        l_factory: i64 = jr_own(jm_get_1(GDInstruction__uget_namedObjects(this), (jx(jm_p_1(this, 2)) or_break jbody))); defer jr_ldrop(&l_factory);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if jr_tv(jt(jb(jt(jb(l_factory == 0)) || jt(jnot((jx(jm_canPutBomb_1(this, l_player)) or_break jbody))))), jfm) {
            { return 0; }
        }
        l_settings: i64 = jr_own(jr_concat(jr_concat(jr_str("__behavior."), jm_p_1(this, 1)), jr_str("."))); defer jr_ldrop(&l_settings);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_id: i64 = jr_d2i(jm_numericVariable_2(this, (jx(jgetf_gdObject(l_player)) or_break jbody), jr_concat(l_settings, jr_str("Id"))));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_range: i64 = jr_d2i(jm_numericVariable_2(this, (jx(jgetf_gdObject(l_player)) or_break jbody), jr_concat(l_settings, jr_str("BombRange"))));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_x: i64 = GDInstruction__s_bombCoordinate_1((jx(jm_X_0((jx(jgetf_gdObject(l_player)) or_break jbody))) or_break jbody));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_y: i64 = GDInstruction__s_bombCoordinate_1((jx(jm_Y_0((jx(jgetf_gdObject(l_player)) or_break jbody))) or_break jbody));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_bomb: i64 = jr_own(jm_create_4(l_factory, GDInstruction__uget_state(this), l_x, l_y, jr_str(""))); defer jr_ldrop(&l_bomb);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_behavior: i64 = jr_own(jr_concat(jr_concat(jr_str("__behavior."), jm_p_1(this, 3)), jr_str("."))); defer jr_ldrop(&l_behavior);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_set_3(GDInstruction__uget_variables(this), (jx(jgetf_gdObject(l_bomb)) or_break jbody), jr_concat(l_behavior, jr_str("PlayerId")), Integer__s_valueOf_1(l_id));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_set_3(GDInstruction__uget_variables(this), (jx(jgetf_gdObject(l_bomb)) or_break jbody), jr_concat((jx(jm_p_1(this, 3)) or_break jbody), jr_str("::PlayerId")), Integer__s_valueOf_1(l_id));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_set_3(GDInstruction__uget_variables(this), (jx(jgetf_gdObject(l_bomb)) or_break jbody), jr_concat(l_behavior, jr_str("ExplosionRange")), Integer__s_valueOf_1(l_range));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_set_3(GDInstruction__uget_variables(this), (jx(jgetf_gdObject(l_bomb)) or_break jbody), jr_concat(jr_str("IsOverlaping."), jr_strOfLong(l_id)), Boolean__s_valueOf_1(1));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_resetObjectTimer_2(GDInstruction__uget_state(this), l_bomb, jr_str("Detonator"));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jsetf_zOrder(jgetf_gdObject(l_bomb), ji(ji((jx(jgetf_placementDepthBase(jgetf_gdObject(l_bomb))) or_break jbody) + l_y) + GDInstruction__sget_BOMB_DEPTH()));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_moveDXYZ_3(l_bomb, 0, 0, ji((jx(jgetf_zOrder(jgetf_gdObject(l_bomb))) or_break jbody) - (jx(jm_getZP_0(l_bomb)) or_break jbody)));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_updateDepth_1(GDInstruction__uget_state(this), l_bomb);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
    }
    return 0;
}
GDInstruction__m_bombContact_2 :: proc(this: i64, p_player: i64, p_allow: i64) -> i64 {
    l_player: i64 = p_player;
    l_allow: i64 = p_allow;
    jfm := jr_enter();
    jbody: {
        l_key: i64 = jr_own(jr_concat(jr_str("IsOverlaping."), jr_strOfLong(jr_d2i(jm_numericVariable_2(this, (jx(jgetf_gdObject(l_player)) or_break jbody), jr_concat(jr_concat(jr_str("__behavior."), (jx(jm_p_1(this, 1)) or_break jbody)), jr_str(".Id"))))))); defer jr_ldrop(&l_key);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_collectScene_2(this, jm_p_1(this, 2), (jx(jgetf_bombCandidates(GDInstruction__uget_state(this))) or_break jbody));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if true {
            jiterable_100 := jr_own((jx(jgetf_bombCandidates(GDInstruction__uget_state(this))) or_break jbody)); defer jr_ldrop(&jiterable_100); jr_tpop(jfm);
            jiterator_100 := jr_own(jm_iterator_0(jiterable_100)); defer jr_ldrop(&jiterator_100); jr_tpop(jfm);
            for jexc == 0 && jr_tv(jm_hasNext_0(jiterator_100), jfm) != 0 {
                l_bomb: i64 = jr_own(jm_next_0(jiterator_100)); defer jr_ldrop(&l_bomb); jr_tpop(jfm);
                if jexc != 0 { break; }
            if jr_tv(jt((jx(jm_isDestroyed_0(l_bomb)) or_break jbody)), jfm) {
                { continue; }
            }
            l_touching: i64 = GDInstruction__s_intersects_2(l_player, l_bomb);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            if jr_tv(jt(l_allow), jfm) {
                if jr_tv(jt(l_touching), jfm) {
                    jm_set_3(GDInstruction__uget_variables(this), (jx(jgetf_gdObject(l_bomb)) or_break jbody), l_key, Boolean__s_valueOf_1(1));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                }
                { continue; }
            }
            if jr_tv(jt((jx(jm_equals_1(Boolean__sget_TRUE(), (jx(jm_get_2(GDInstruction__uget_variables(this), (jx(jgetf_gdObject(l_bomb)) or_break jbody), l_key)) or_break jbody))) or_break jbody)), jfm) {
                l_distance: i64 = Math__s_hypot_2(jl2d(ji(jm_CenterX_0((jx(jgetf_gdObject(l_player)) or_break jbody)) - jm_CenterX_0((jx(jgetf_gdObject(l_bomb)) or_break jbody)))), jl2d(ji(jm_CenterY_0((jx(jgetf_gdObject(l_player)) or_break jbody)) - jm_CenterY_0((jx(jgetf_gdObject(l_bomb)) or_break jbody)))));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                if jr_tv(jt(jb(jf(l_distance) <= jf(jl2d(GDInstruction__sget_BOMB_CLEARANCE())))), jfm) {
                    { continue; }
                }
                jm_set_3(GDInstruction__uget_variables(this), (jx(jgetf_gdObject(l_bomb)) or_break jbody), l_key, Boolean__s_valueOf_1(0));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
            }
            if jr_tv(jt(l_touching), jfm) {
                jm_separate_2((jx(jgetf_topDown(GDInstruction__uget_state(this))) or_break jbody), l_player, l_bomb);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
            }
            }
        }
        if jexc != 0 { return 0; }
    }
    return 0;
}
GDInstruction__m_calculateGridNeighbors_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
    jbody: {
        jm_collect_2(this, (jx(jm_p_1(this, 1)) or_break jbody), GDInstruction__uget_selection(this));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_neighbors: i64 = jr_own(ArrayList__new_0()); defer jr_ldrop(&l_neighbors);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_collect_2(this, (jx(jm_p_1(this, 2)) or_break jbody), l_neighbors);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if true {
            jiterable_101 := jr_own(GDInstruction__uget_selection(this)); defer jr_ldrop(&jiterable_101); jr_tpop(jfm);
            jiterator_101 := jr_own(jm_iterator_0(jiterable_101)); defer jr_ldrop(&jiterator_101); jr_tpop(jfm);
            for jexc == 0 && jr_tv(jm_hasNext_0(jiterator_101), jfm) != 0 {
                l_cell: i64 = jr_own(jm_next_0(jiterator_101)); defer jr_ldrop(&l_cell); jr_tpop(jfm);
                if jexc != 0 { break; }
            if jr_tv(jt((jx(jm_isDestroyed_0(l_cell)) or_break jbody)), jfm) {
                { continue; }
            }
            l_tile: i64 = jr_own(jgetf_gdObject(l_cell)); defer jr_ldrop(&l_tile);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            l_centerX: i64 = jm_CenterX_0(l_tile);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            l_centerY: i64 = jm_CenterY_0(l_tile);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            l_count: i64 = 0;
            if true {
                l_row: i64 = (-1); jr_tpop(jfm);
                jfirst_102 := true;
                for {
                    if !jfirst_102 {
                        l_row = ji(l_row + 1); jr_tpop(jfm);
                    }
                    jfirst_102 = false;
                    if !jr_tv(jt(jb(l_row <= 1)), jfm) { break; }
                if true {
                    l_column: i64 = (-1); jr_tpop(jfm);
                    jfirst_103 := true;
                    for {
                        if !jfirst_103 {
                            l_column = ji(l_column + 1); jr_tpop(jfm);
                        }
                        jfirst_103 = false;
                        if !jr_tv(jt(jb(l_column <= 1)), jfm) { break; }
                    l_x: i64 = ji(l_centerX + ji(l_column * jgetf_width(l_tile)));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    l_y: i64 = ji(l_centerY + ji(l_row * jgetf_width(l_tile)));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    if true {
                        jiterable_104 := jr_own(l_neighbors); defer jr_ldrop(&jiterable_104); jr_tpop(jfm);
                        jiterator_104 := jr_own(jm_iterator_0(jiterable_104)); defer jr_ldrop(&jiterator_104); jr_tpop(jfm);
                        for jexc == 0 && jr_tv(jm_hasNext_0(jiterator_104), jfm) != 0 {
                            l_neighbor: i64 = jr_own(jm_next_0(jiterator_104)); defer jr_ldrop(&l_neighbor); jr_tpop(jfm);
                            if jexc != 0 { break; }
                        if jr_tv(jt(jb(jt(jb(l_neighbor == l_cell)) || jt((jx(jm_isDestroyed_0(l_neighbor)) or_break jbody)))), jfm) {
                            { continue; }
                        }
                        if jr_tv(jt((jx(jm_linkPoint_3(this, l_neighbor, jd(jf(jl2d(l_x)) + jf(jd(jf(GDInstruction__uget_originX(this)) * jf(jr_dabs(jgetf_scaleX(jgetf_gdObject(l_neighbor))))))), jd(jf(jl2d(l_y)) + jf(jd(jf(GDInstruction__uget_originY(this)) * jf(jr_dabs((jx(jgetf_scaleY(jgetf_gdObject(l_neighbor))) or_break jbody)))))))) or_break jbody)), jfm) {
                            l_count = ji(l_count + 1);
                            { break; }
                        }
                        }
                    }
                    if jexc != 0 { return 0; }
                    }
                }
                }
            }
            jm_set_3(GDInstruction__uget_variables(this), l_tile, GDInstructionOperands__sget_GRID_NEIGHBORS(), Integer__s_valueOf_1(l_count));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            }
        }
        if jexc != 0 { return 0; }
        { return 1; }
    }
    return 0;
}
GDInstruction__m_linkHexagonalNeighbors_1 :: proc(this: i64, p_picked: i64) -> i64 {
    l_picked: i64 = p_picked;
    jfm := jr_enter();
    jbody: {
        jm_collect_2(this, (jx(jm_p_1(this, 1)) or_break jbody), GDInstruction__uget_selection(this));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if jr_tv(jt(jb((jx(jr_alen(l_picked)) or_break jbody) == 1)), jfm) {
            GDInstruction__s_restrictLinkSource_2(GDInstruction__uget_selection(this), (jx(jr_aget(l_picked, 0)) or_break jbody));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
        l_neighbors: i64 = jr_own(ArrayList__new_0()); defer jr_ldrop(&l_neighbors);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_collect_2(this, (jx(jm_p_1(this, 2)) or_break jbody), l_neighbors);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_width: i64 = jm_n_1(this, 3);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_row: i64 = jd(jf(jm_n_1(this, 4)) * jf(jd(0.75)));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if true {
            jiterable_105 := jr_own(GDInstruction__uget_selection(this)); defer jr_ldrop(&jiterable_105); jr_tpop(jfm);
            jiterator_105 := jr_own(jm_iterator_0(jiterable_105)); defer jr_ldrop(&jiterator_105); jr_tpop(jfm);
            for jexc == 0 && jr_tv(jm_hasNext_0(jiterator_105), jfm) != 0 {
                l_source: i64 = jr_own(jm_next_0(jiterator_105)); defer jr_ldrop(&l_source); jr_tpop(jfm);
                if jexc != 0 { break; }
            if jr_tv(jt((jx(jm_isDestroyed_0(l_source)) or_break jbody)), jfm) {
                { continue; }
            }
            if true {
                jiterable_106 := jr_own(l_neighbors); defer jr_ldrop(&jiterable_106); jr_tpop(jfm);
                jiterator_106 := jr_own(jm_iterator_0(jiterable_106)); defer jr_ldrop(&jiterator_106); jr_tpop(jfm);
                for jexc == 0 && jr_tv(jm_hasNext_0(jiterator_106), jfm) != 0 {
                    l_neighbor: i64 = jr_own(jm_next_0(jiterator_106)); defer jr_ldrop(&l_neighbor); jr_tpop(jfm);
                    if jexc != 0 { break; }
                if jr_tv(jt(jb(jt(jb(l_neighbor == l_source)) || jt((jx(jm_isDestroyed_0(l_neighbor)) or_break jbody)))), jfm) {
                    { continue; }
                }
                l_x: i64 = jd(jf(jl2d(jm_X_0((jx(jgetf_gdObject(l_source)) or_break jbody)))) + jf(jd(jf(GDInstruction__uget_originX(this)) * jf(jr_dabs(jgetf_scaleX(jgetf_gdObject(l_neighbor)))))));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                l_y: i64 = jd(jf(jl2d(jm_Y_0((jx(jgetf_gdObject(l_source)) or_break jbody)))) + jf(jd(jf(GDInstruction__uget_originY(this)) * jf(jr_dabs(jgetf_scaleY(jgetf_gdObject(l_neighbor)))))));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                if jr_tv(jt(jb(jt(jb(jt(jb(jt(jb(jt(jb(jt((jx(jm_linkPoint_3(this, l_neighbor, jd(jf(l_x) + jf(l_width)), l_y)) or_break jbody)) || jt((jx(jm_linkPoint_3(this, l_neighbor, jd(jf(l_x) - jf(l_width)), l_y)) or_break jbody)))) || jt((jx(jm_linkPoint_3(this, l_neighbor, jd(jf(l_x) + jf(jd(jf(l_width) / jf(jd(2.0))))), jd(jf(l_y) + jf(l_row)))) or_break jbody)))) || jt((jx(jm_linkPoint_3(this, l_neighbor, jd(jf(l_x) - jf(jd(jf(l_width) / jf(jd(2.0))))), jd(jf(l_y) + jf(l_row)))) or_break jbody)))) || jt((jx(jm_linkPoint_3(this, l_neighbor, jd(jf(l_x) + jf(jd(jf(l_width) / jf(jd(2.0))))), jd(jf(l_y) - jf(l_row)))) or_break jbody)))) || jt((jx(jm_linkPoint_3(this, l_neighbor, jd(jf(l_x) - jf(jd(jf(l_width) / jf(jd(2.0))))), jd(jf(l_y) - jf(l_row)))) or_break jbody)))), jfm) {
                    GDInstruction__s_link_2(l_source, l_neighbor);
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                }
                }
            }
            if jexc != 0 { return 0; }
            }
        }
        if jexc != 0 { return 0; }
        { return 1; }
    }
    return 0;
}
GDInstruction__m_linkPoint_3 :: proc(this: i64, p_neighbor: i64, p_x: i64, p_y: i64) -> i64 {
    l_neighbor: i64 = p_neighbor;
    l_x: i64 = p_x;
    l_y: i64 = p_y;
    jfm := jr_enter();
    jbody: {
        { return jr_tv(jm_contains_3((jx(jgetf_platforms(GDInstruction__uget_state(this))) or_break jbody), l_neighbor, ji(Math__s_round_1(l_x)), ji(Math__s_round_1(l_y))), jfm); }
    }
    return 0;
}
GDInstruction__m_canReach_1 :: proc(this: i64, p_picked: i64) -> i64 {
    l_picked: i64 = p_picked;
    jfm := jr_enter();
    jbody: {
        l_result: i64 = jr_own(jm_picks_1(GDInstruction__uget_state(this), GDInstruction__uget_resultNode(this))); defer jr_ldrop(&l_result);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_reset_0(l_result);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_collectScene_2(this, (jx(jm_p_1(this, 1)) or_break jbody), GDInstruction__uget_selection(this));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if true {
            jiterable_107 := jr_own(GDInstruction__uget_selection(this)); defer jr_ldrop(&jiterable_107); jr_tpop(jfm);
            jiterator_107 := jr_own(jm_iterator_0(jiterable_107)); defer jr_ldrop(&jiterator_107); jr_tpop(jfm);
            for jexc == 0 && jr_tv(jm_hasNext_0(jiterator_107), jfm) != 0 {
                l_candidate: i64 = jr_own(jm_next_0(jiterator_107)); defer jr_ldrop(&l_candidate); jr_tpop(jfm);
                if jexc != 0 { break; }
            jm_consider_1(l_result, l_candidate);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            }
        }
        if jexc != 0 { return 0; }
        jm_collect_2(this, (jx(jm_p_1(this, 1)) or_break jbody), GDInstruction__uget_selection(this));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_remaining: i64 = jr_own(IdentityHashMap__new_0()); defer jr_ldrop(&l_remaining);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if true {
            jiterable_108 := jr_own(GDInstruction__uget_selection(this)); defer jr_ldrop(&jiterable_108); jr_tpop(jfm);
            jiterator_108 := jr_own(jm_iterator_0(jiterable_108)); defer jr_ldrop(&jiterator_108); jr_tpop(jfm);
            for jexc == 0 && jr_tv(jm_hasNext_0(jiterator_108), jfm) != 0 {
                l_candidate: i64 = jr_own(jm_next_0(jiterator_108)); defer jr_ldrop(&l_candidate); jr_tpop(jfm);
                if jexc != 0 { break; }
            if jr_tv(jt(jnot((jx(jm_isDestroyed_0(l_candidate)) or_break jbody))), jfm) {
                jm_put_2(l_remaining, l_candidate, Boolean__sget_TRUE());
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
            }
            }
        }
        if jexc != 0 { return 0; }
        l_queue: i64 = jr_own(ArrayList__new_0()); defer jr_ldrop(&l_queue);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_collect_2(this, (jx(jm_p_1(this, 2)) or_break jbody), l_queue);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_head: i64 = 0;
        l_distance: i64 = 0;
        l_found: i64 = 0;
        for jr_tv(jt(jb(l_head < (jx(jm_size_0(l_queue)) or_break jbody))), jfm) {
            l_end: i64 = jm_size_0(l_queue);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            for jr_tv(jt(jb(l_head < l_end)), jfm) {
                l_source: i64 = jr_own(jm_get_1(l_queue, jr_postinc(&l_head))); defer jr_ldrop(&l_source);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                if jr_tv(jt((jx(jm_isDestroyed_0(l_source)) or_break jbody)), jfm) {
                    { continue; }
                }
                if jr_tv(jt(jb(l_distance == 0)), jfm) {
                    jm_set_3(GDInstruction__uget_variables(this), (jx(jgetf_gdObject(l_source)) or_break jbody), jr_str("__linkTools.weightSum"), Integer__s_valueOf_1(0));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                }
                l_links: i64 = jr_own(jgetf_linkedGDGameLayerList(l_source)); defer jr_ldrop(&l_links);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                if true {
                    l_i: i64 = 0; jr_tpop(jfm);
                    jfirst_111 := true;
                    for {
                        if !jfirst_111 {
                            l_i = ji(l_i + 1); jr_tpop(jfm);
                        }
                        jfirst_111 = false;
                        if !jr_tv(jt(jb(l_i < (jx(jm_size_0(l_links)) or_break jbody))), jfm) { break; }
                    l_adjacent: i64 = jr_own(jm_get_1(l_links, l_i)); defer jr_ldrop(&l_adjacent);
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    if jr_tv(jt(jb((jx(jm_remove_1(l_remaining, l_adjacent)) or_break jbody) == 0)), jfm) {
                        { continue; }
                    }
                    jm_include_1(l_result, l_adjacent);
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    jm_set_3(GDInstruction__uget_variables(this), (jx(jgetf_gdObject(l_adjacent)) or_break jbody), jr_str("__linkTools.weightSum"), Integer__s_valueOf_1(ji(l_distance + 1)));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    jm_add_1(l_queue, l_adjacent);
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    if jr_tv(jt(jnot(l_found)), jfm) {
                        jm_pick_2(this, l_picked, l_adjacent);
                        jr_tpop(jfm);
                        if jexc != 0 { return 0; }
                    }
                    l_found = 1;
                    jr_tpop(jfm);
                    }
                }
            }
            l_distance = ji(l_distance + 1);
        }
        { return jr_tv(jb(GDInstruction__uget_inverted(this) != l_found), jfm); }
    }
    return 0;
}
GDInstruction__m_withCollisionPair_2 :: proc(this: i64, p_output: i64, p_moving: i64) -> i64 {
    l_output: i64 = p_output;
    l_moving: i64 = p_moving;
    jfm := jr_enter();
        GDInstruction__uset_resultNode(this, l_output);
        jr_tpop(jfm);
        GDInstruction__uset_pairSelection(this, 1);
        jr_tpop(jfm);
        GDInstruction__uset_movingPair(this, l_moving);
        jr_tpop(jfm);
        { return jr_ret(this, jfm); }
    return 0;
}
GDInstruction__m_selectPhysicsPairs_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
    jbody: {
        l_matches: i64 = jr_own(jm_picks_1(GDInstruction__uget_state(this), GDInstruction__uget_resultNode(this))); defer jr_ldrop(&l_matches);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_reset_0(l_matches);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_targets: i64 = jr_own(ArrayList__new_0()); defer jr_ldrop(&l_targets);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_collect_2(this, (jx(jm_p_1(this, 2)) or_break jbody), l_targets);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_started: i64 = jm_equals_1(GDInstruction__uget_type(this), jr_str("Physics2::CollisionStarted"));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if true {
            jiterable_112 := jr_own(GDInstruction__uget_selection(this)); defer jr_ldrop(&jiterable_112); jr_tpop(jfm);
            jiterator_112 := jr_own(jm_iterator_0(jiterable_112)); defer jr_ldrop(&jiterator_112); jr_tpop(jfm);
            for jexc == 0 && jr_tv(jm_hasNext_0(jiterator_112), jfm) != 0 {
                l_layer: i64 = jr_own(jm_next_0(jiterator_112)); defer jr_ldrop(&l_layer); jr_tpop(jfm);
                if jexc != 0 { break; }
            jm_consider_1(l_matches, l_layer);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            }
        }
        if jexc != 0 { return 0; }
        if jr_tv(jt(jnot(GDInstruction__uget_inverted(this))), jfm) {
            if true {
                jiterable_113 := jr_own(l_targets); defer jr_ldrop(&jiterable_113); jr_tpop(jfm);
                jiterator_113 := jr_own(jm_iterator_0(jiterable_113)); defer jr_ldrop(&jiterator_113); jr_tpop(jfm);
                for jexc == 0 && jr_tv(jm_hasNext_0(jiterator_113), jfm) != 0 {
                    l_target: i64 = jr_own(jm_next_0(jiterator_113)); defer jr_ldrop(&l_target); jr_tpop(jfm);
                    if jexc != 0 { break; }
                jm_consider_1(l_matches, l_target);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                }
            }
            if jexc != 0 { return 0; }
        }
        l_found: i64 = 0;
        if true {
            jiterable_114 := jr_own(GDInstruction__uget_selection(this)); defer jr_ldrop(&jiterable_114); jr_tpop(jfm);
            jiterator_114 := jr_own(jm_iterator_0(jiterable_114)); defer jr_ldrop(&jiterator_114); jr_tpop(jfm);
            for jexc == 0 && jr_tv(jm_hasNext_0(jiterator_114), jfm) != 0 {
                l_layer: i64 = jr_own(jm_next_0(jiterator_114)); defer jr_ldrop(&l_layer); jr_tpop(jfm);
                if jexc != 0 { break; }
            if jr_tv(jt((jx(jm_isDestroyed_0(l_layer)) or_break jbody)), jfm) {
                { continue; }
            }
            l_hit: i64 = 0;
            if true {
                jiterable_115 := jr_own(l_targets); defer jr_ldrop(&jiterable_115); jr_tpop(jfm);
                jiterator_115 := jr_own(jm_iterator_0(jiterable_115)); defer jr_ldrop(&jiterator_115); jr_tpop(jfm);
                for jexc == 0 && jr_tv(jm_hasNext_0(jiterator_115), jfm) != 0 {
                    l_target: i64 = jr_own(jm_next_0(jiterator_115)); defer jr_ldrop(&l_target); jr_tpop(jfm);
                    if jexc != 0 { break; }
                if jr_tv(jt(jb(jt(jb(jt(jb(l_layer != l_target)) && jt(jnot((jx(jm_isDestroyed_0(l_target)) or_break jbody))))) && jt((jx(jm_touching_b_3((jx(jm_physics_0(GDInstruction__uget_state(this))) or_break jbody), l_layer, l_target, l_started)) or_break jbody)))), jfm) {
                    l_hit = 1;
                    jr_tpop(jfm);
                    if jr_tv(jt(jnot(GDInstruction__uget_inverted(this))), jfm) {
                        jm_include_1(l_matches, l_target);
                        jr_tpop(jfm);
                        if jexc != 0 { return 0; }
                    }
                }
                }
            }
            if jexc != 0 { return 0; }
            if jr_tv(jt(jb(l_hit != GDInstruction__uget_inverted(this))), jfm) {
                jm_include_1(l_matches, l_layer);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                l_found = 1;
                jr_tpop(jfm);
            }
            }
        }
        if jexc != 0 { return 0; }
        { return jr_tv(l_found, jfm); }
    }
    return 0;
}
GDInstruction__m_selectPair_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
    jbody: {
        l_matches: i64 = jr_own(jm_picks_1(GDInstruction__uget_state(this), GDInstruction__uget_resultNode(this))); defer jr_ldrop(&l_matches);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_reset_0(l_matches);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_targets: i64 = jr_own(ArrayList__new_0()); defer jr_ldrop(&l_targets);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_collect_2(this, (jx(jm_p_1(this, 1)) or_break jbody), l_targets);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if true {
            jiterable_116 := jr_own(GDInstruction__uget_selection(this)); defer jr_ldrop(&jiterable_116); jr_tpop(jfm);
            jiterator_116 := jr_own(jm_iterator_0(jiterable_116)); defer jr_ldrop(&jiterator_116); jr_tpop(jfm);
            for jexc == 0 && jr_tv(jm_hasNext_0(jiterator_116), jfm) != 0 {
                l_layer: i64 = jr_own(jm_next_0(jiterator_116)); defer jr_ldrop(&l_layer); jr_tpop(jfm);
                if jexc != 0 { break; }
            jm_consider_1(l_matches, l_layer);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            }
        }
        if jexc != 0 { return 0; }
        if true {
            jiterable_117 := jr_own(l_targets); defer jr_ldrop(&jiterable_117); jr_tpop(jfm);
            jiterator_117 := jr_own(jm_iterator_0(jiterable_117)); defer jr_ldrop(&jiterator_117); jr_tpop(jfm);
            for jexc == 0 && jr_tv(jm_hasNext_0(jiterator_117), jfm) != 0 {
                l_layer: i64 = jr_own(jm_next_0(jiterator_117)); defer jr_ldrop(&l_layer); jr_tpop(jfm);
                if jexc != 0 { break; }
            jm_consider_1(l_matches, l_layer);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            }
        }
        if jexc != 0 { return 0; }
        l_found: i64 = 0;
        if true {
            jiterable_118 := jr_own(GDInstruction__uget_selection(this)); defer jr_ldrop(&jiterable_118); jr_tpop(jfm);
            jiterator_118 := jr_own(jm_iterator_0(jiterable_118)); defer jr_ldrop(&jiterator_118); jr_tpop(jfm);
            for jexc == 0 && jr_tv(jm_hasNext_0(jiterator_118), jfm) != 0 {
                l_source: i64 = jr_own(jm_next_0(jiterator_118)); defer jr_ldrop(&l_source); jr_tpop(jfm);
                if jexc != 0 { break; }
            if jr_tv(jt((jx(jm_isDestroyed_0(l_source)) or_break jbody)), jfm) {
                { continue; }
            }
            l_blocked: i64 = 0;
            if true {
                jiterable_119 := jr_own(l_targets); defer jr_ldrop(&jiterable_119); jr_tpop(jfm);
                jiterator_119 := jr_own(jm_iterator_0(jiterable_119)); defer jr_ldrop(&jiterator_119); jr_tpop(jfm);
                for jexc == 0 && jr_tv(jm_hasNext_0(jiterator_119), jfm) != 0 {
                    l_target: i64 = jr_own(jm_next_0(jiterator_119)); defer jr_ldrop(&l_target); jr_tpop(jfm);
                    if jexc != 0 { break; }
                if jr_tv(jt(jb(jt(jb(l_source == l_target)) || jt((jx(jm_isDestroyed_0(l_target)) or_break jbody)))), jfm) {
                    { continue; }
                }
                l_a: i64 = jr_own(jgetf_gdObject(l_source)); defer jr_ldrop(&l_a);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                l_b: i64 = jr_own(jgetf_gdObject(l_target)); defer jr_ldrop(&l_b);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                l_x: i64 = jd(jf(jl2d(jm_X_0(l_a))) - jf(jd(jf(jgetf_boxOriginX(l_a)) * jf(jr_dabs(jgetf_scaleX(l_a))))));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                l_y: i64 = jd(jf(jl2d(jm_Y_0(l_a))) - jf(jd(jf(jgetf_boxOriginY(l_a)) * jf(jr_dabs(jgetf_scaleY(l_a))))));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                l_u: i64 = jd(jf(jl2d(jm_X_0(l_b))) - jf(jd(jf(jgetf_boxOriginX(l_b)) * jf(jr_dabs(jgetf_scaleX(l_b))))));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                l_v: i64 = jd(jf(jl2d(jm_Y_0(l_b))) - jf(jd(jf(jgetf_boxOriginY(l_b)) * jf(jr_dabs(jgetf_scaleY(l_b))))));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                if jr_tv(jt(jb(jt(jb(jt(jb(jt(jb(jf(jd(jf(l_x) + jf((jx(jl2d(jgetf_width(l_a))) or_break jbody)))) <= jf(l_u))) || jt(jb(jf(l_x) >= jf(jd(jf(l_u) + jf((jx(jl2d(jgetf_width(l_b))) or_break jbody)))))))) || jt(jb(jf(jd(jf(l_y) + jf((jx(jl2d(jgetf_height(l_a))) or_break jbody)))) <= jf(l_v))))) || jt(jb(jf(l_y) >= jf(jd(jf(l_v) + jf((jx(jl2d(jgetf_height(l_b))) or_break jbody)))))))), jfm) {
                    { continue; }
                }
                if jr_tv(jt(GDInstruction__uget_inverted(this)), jfm) {
                    l_blocked = 1;
                    jr_tpop(jfm);
                    { break; }
                }
                if jr_tv(jt(GDInstruction__uget_movingPair(this)), jfm) {
                    if jr_tv(jt(jb(jt(jb(jt(jb(GDInstruction__uget_pairFrame(this) == (jx(jm_frameIndex_0(GDInstruction__uget_state(this))) or_break jbody))) && jt(jb(GDInstruction__uget_previousPairX(this) == (jx(jm_X_0(l_a)) or_break jbody))))) && jt(jb(GDInstruction__uget_previousPairY(this) == (jx(jm_Y_0(l_a)) or_break jbody))))), jfm) {
                        jthrow(IllegalStateException__new_1(jr_concat(jr_str("Collision loop did not move "), (jx(jgetf_name(l_a)) or_break jbody))));
                        jr_tpop(jfm);
                        if jexc != 0 { return 0; }
                    }
                    GDInstruction__uset_pairFrame(this, (jx(jm_frameIndex_0(GDInstruction__uget_state(this))) or_break jbody));
                    jr_tpop(jfm);
                    GDInstruction__uset_previousPairX(this, (jx(jm_X_0(l_a)) or_break jbody));
                    jr_tpop(jfm);
                    GDInstruction__uset_previousPairY(this, (jx(jm_Y_0(l_a)) or_break jbody));
                    jr_tpop(jfm);
                }
                jm_include_1(l_matches, l_source);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                jm_include_1(l_matches, l_target);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                { return 1; }
                }
            }
            if jexc != 0 { return 0; }
            if jr_tv(jt(jb(jt(GDInstruction__uget_inverted(this)) && jt(jnot(l_blocked)))), jfm) {
                jm_include_1(l_matches, l_source);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                l_found = 1;
                jr_tpop(jfm);
            }
            }
        }
        if jexc != 0 { return 0; }
        { return jr_tv(l_found, jfm); }
    }
    return 0;
}
GDInstruction__m_saveActionPair_2 :: proc(this: i64, p_source: i64, p_target: i64) -> i64 {
    l_source: i64 = p_source;
    l_target: i64 = p_target;
    jfm := jr_enter();
    jbody: {
        jr_aset(GDInstruction__uget_collisionContext(this), 0, l_source);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jr_aset(GDInstruction__uget_collisionContext(this), 1, l_target);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_pick_2(this, GDInstruction__uget_collisionContext(this), l_source);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_targetIndex: i64 = ji(GDInstruction__uget_collisionActionOffset(this) + GDInstruction__uget_collisionSlot(this));
        jr_tpop(jfm);
        if jr_tv(jt(jb(jt(jb(GDInstruction__uget_collisionSlot(this) >= 0)) && jt(jb(l_targetIndex < (jx(jr_alen(GDInstruction__uget_collisionContext(this))) or_break jbody))))), jfm) {
            jr_aset(GDInstruction__uget_collisionContext(this), l_targetIndex, l_target);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
    }
    return 0;
}
GDInstruction__m_filteredContact_2 :: proc(this: i64, p_source: i64, p_target: i64) -> i64 {
    l_source: i64 = p_source;
    l_target: i64 = p_target;
    jfm := jr_enter();
    jbody: {
        l_a: i64 = jr_own(jgetf_gdObject(l_source)); defer jr_ldrop(&l_a);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_b: i64 = jr_own(jgetf_gdObject(l_target)); defer jr_ldrop(&l_b);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if jr_tv(jt(jb(jt(jb(jt(jb((jx(jr_alen(GDInstruction__uget_parameters(this))) or_break jbody) > 4)) && jt(jb((jx(jm_Angle_0(l_a)) or_break jbody) == 0)))) && jt(jb((jx(jm_Angle_0(l_b)) or_break jbody) == 0)))), jfm) {
            l_tolerance: i64 = (1 if jt(jm_equals_1(jr_str("yes"), (jx(jm_p_1(this, 4)) or_break jbody))) else 0);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            { return jr_tv(jb(jt(jb(jt(jb(jt(jb(ji(jm_X_0(l_a) + (jx(jgetf_width(l_a)) or_break jbody)) >= ji((jx(jm_X_0(l_b)) or_break jbody) + l_tolerance))) && jt(jb(ji(jm_X_0(l_b) + (jx(jgetf_width(l_b)) or_break jbody)) >= ji((jx(jm_X_0(l_a)) or_break jbody) + l_tolerance))))) && jt(jb(ji(jm_Y_0(l_a) + (jx(jgetf_height(l_a)) or_break jbody)) >= ji((jx(jm_Y_0(l_b)) or_break jbody) + l_tolerance))))) && jt(jb(ji(jm_Y_0(l_b) + (jx(jgetf_height(l_b)) or_break jbody)) >= ji(jm_Y_0(l_a) + l_tolerance)))), jfm); }
        }
        { return jr_tv(GDInstruction__s_intersects_2(l_source, l_target), jfm); }
    }
    return 0;
}
GDInstruction__m_collisionSelection_1 :: proc(this: i64, p_picked: i64) -> i64 {
    l_picked: i64 = p_picked;
    jfm := jr_enter();
    jbody: {
        l_targets: i64 = jr_own(ArrayList__new_0()); defer jr_ldrop(&l_targets);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_collect_2(this, (jx(jm_p_1(this, 1)) or_break jbody), l_targets);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_filter: i64 = jm_equals_1(GDInstruction__uget_type(this), jr_str("CollisionNP"));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_selection: i64 = jr_own(jm_picks_1(GDInstruction__uget_state(this), GDInstruction__uget_resultNode(this))); defer jr_ldrop(&l_selection);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if jr_tv(jt(l_filter), jfm) {
            jm_reset_0(l_selection);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
        l_matched: i64 = 0;
        if true {
            jiterable_120 := jr_own(GDInstruction__uget_selection(this)); defer jr_ldrop(&jiterable_120); jr_tpop(jfm);
            jiterator_120 := jr_own(jm_iterator_0(jiterable_120)); defer jr_ldrop(&jiterator_120); jr_tpop(jfm);
            for jexc == 0 && jr_tv(jm_hasNext_0(jiterator_120), jfm) != 0 {
                l_source: i64 = jr_own(jm_next_0(jiterator_120)); defer jr_ldrop(&l_source); jr_tpop(jfm);
                if jexc != 0 { break; }
            if jr_tv(jt((jx(jm_isDestroyed_0(l_source)) or_break jbody)), jfm) {
                { continue; }
            }
            l_overlap: i64 = 0;
            if true {
                jiterable_121 := jr_own(l_targets); defer jr_ldrop(&jiterable_121); jr_tpop(jfm);
                jiterator_121 := jr_own(jm_iterator_0(jiterable_121)); defer jr_ldrop(&jiterator_121); jr_tpop(jfm);
                for jexc == 0 && jr_tv(jm_hasNext_0(jiterator_121), jfm) != 0 {
                    l_target: i64 = jr_own(jm_next_0(jiterator_121)); defer jr_ldrop(&l_target); jr_tpop(jfm);
                    if jexc != 0 { break; }
                if jr_tv(jt(jb(jt(jb(l_source == l_target)) || jt((jx(jm_isDestroyed_0(l_target)) or_break jbody)))), jfm) {
                    { continue; }
                }
                l_overlap = (jm_filteredContact_2(this, l_source, l_target) if jt(l_filter) else GDInstruction__s_intersects_2(l_source, l_target));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                if jr_tv(jt(l_overlap), jfm) {
                    if jr_tv(jt(jb(jt(jb(jt(jb(jt(l_filter) && jt(jnot(l_matched)))) && jt(jnot(GDInstruction__uget_inverted(this))))) && jt(jb(GDInstruction__uget_collisionActionOffset(this) >= 0)))), jfm) {
                        jm_saveActionPair_2(this, l_source, l_target);
                        jr_tpop(jfm);
                        if jexc != 0 { return 0; }
                    }
                    { break; }
                }
                }
            }
            if jexc != 0 { return 0; }
            if jr_tv(jt(l_filter), jfm) {
                jm_consider_1(l_selection, l_source);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                if jr_tv(jt(jb(GDInstruction__uget_inverted(this) != l_overlap)), jfm) {
                    if jr_tv(jt(jnot(l_matched)), jfm) {
                        jm_pick_2(this, l_picked, l_source);
                        jr_tpop(jfm);
                        if jexc != 0 { return 0; }
                        jm_pick_2(this, GDInstruction__uget_createSource(this), l_source);
                        jr_tpop(jfm);
                        if jexc != 0 { return 0; }
                    }
                    jm_include_1(l_selection, l_source);
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    l_matched = 1;
                    jr_tpop(jfm);
                }
            } else if jr_tv(jt(jb(l_overlap != (jx(jm_equals_1(GDInstruction__uget_type(this), jr_str("AllCollide"))) or_break jbody))), jfm) {
                { return jr_tv(GDInstruction__uget_inverted(this), jfm); }
            }
            }
        }
        if jexc != 0 { return 0; }
        { return jr_tv((l_matched if jt(l_filter) else jnot(GDInstruction__uget_inverted(this))), jfm); }
    }
    return 0;
}
GDInstruction__m_colliding_1 :: proc(this: i64, p_picked: i64) -> i64 {
    l_picked: i64 = jr_own(p_picked); defer jr_ldrop(&l_picked);
    jfm := jr_enter();
    jbody: {
        l_candidates: i64 = jr_own(ArrayList__new_0()); defer jr_ldrop(&l_candidates);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_collect_2(this, (jx(jm_p_1(this, 1)) or_break jbody), l_candidates);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if jr_tv(jt(jb(jt(jb(jt(GDInstruction__uget_iteratedCollisionTarget(this)) && jt(jb(GDInstruction__uget_collisionSlot(this) >= 0)))) && jt(jb(GDInstruction__uget_collisionSlot(this) < (jx(jr_alen(l_picked)) or_break jbody))))), jfm) {
            l_iteration: i64 = jr_own(jr_aget(l_picked, GDInstruction__uget_collisionSlot(this))); defer jr_ldrop(&l_iteration);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            if jr_tv(jt(jnot((jx(jm_contains_1(l_candidates, l_iteration)) or_break jbody))), jfm) {
                { return jr_tv(GDInstruction__uget_inverted(this), jfm); }
            }
            jm_clear_0(l_candidates);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jm_add_1(l_candidates, l_iteration);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
        if jr_tv(jt(jb(GDInstruction__uget_targetCollision(this) >= 0)), jfm) {
            l_hits: i64 = jr_own(jm_picks_1(GDInstruction__uget_state(this), GDInstruction__uget_targetCollision(this))); defer jr_ldrop(&l_hits);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jm_reset_0(l_hits);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            l_found: i64 = 0;
            if true {
                jiterable_122 := jr_own(l_candidates); defer jr_ldrop(&jiterable_122); jr_tpop(jfm);
                jiterator_122 := jr_own(jm_iterator_0(jiterable_122)); defer jr_ldrop(&jiterator_122); jr_tpop(jfm);
                for jexc == 0 && jr_tv(jm_hasNext_0(jiterator_122), jfm) != 0 {
                    l_second: i64 = jr_own(jm_next_0(jiterator_122)); defer jr_ldrop(&l_second); jr_tpop(jfm);
                    if jexc != 0 { break; }
                jm_consider_1(l_hits, l_second);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                if jr_tv(jt((jx(jm_isDestroyed_0(l_second)) or_break jbody)), jfm) {
                    { continue; }
                }
                l_contact: i64 = 0;
                if true {
                    jiterable_123 := jr_own(GDInstruction__uget_selection(this)); defer jr_ldrop(&jiterable_123); jr_tpop(jfm);
                    jiterator_123 := jr_own(jm_iterator_0(jiterable_123)); defer jr_ldrop(&jiterator_123); jr_tpop(jfm);
                    for jexc == 0 && jr_tv(jm_hasNext_0(jiterator_123), jfm) != 0 {
                        l_first: i64 = jr_own(jm_next_0(jiterator_123)); defer jr_ldrop(&l_first); jr_tpop(jfm);
                        if jexc != 0 { break; }
                    if jr_tv(jt(jb(jt(jb(jt(jb(l_first != l_second)) && jt(jnot((jx(jm_isDestroyed_0(l_first)) or_break jbody))))) && jt((jx(jm_filteredContact_2(this, l_first, l_second)) or_break jbody)))), jfm) {
                        l_contact = 1;
                        jr_tpop(jfm);
                        if jr_tv(jt(jb(GDInstruction__uget_collisionActionOffset(this) >= 0)), jfm) {
                            jm_saveActionPair_2(this, l_first, l_second);
                            jr_tpop(jfm);
                            if jexc != 0 { return 0; }
                        } else {
                            jm_pick_2(this, GDInstruction__uget_collisionContext(this), l_first);
                            jr_tpop(jfm);
                            if jexc != 0 { return 0; }
                        }
                        if jr_tv(jt(jb(jt(jb(GDInstruction__uget_collisionSlot(this) >= 0)) && jt(jb(GDInstruction__uget_collisionSlot(this) < (jx(jr_alen(GDInstruction__uget_collisionContext(this))) or_break jbody))))), jfm) {
                            jr_aset(GDInstruction__uget_collisionContext(this), GDInstruction__uget_collisionSlot(this), l_second);
                            jr_tpop(jfm);
                            if jexc != 0 { return 0; }
                        }
                        { break; }
                    }
                    }
                }
                if jexc != 0 { return 0; }
                if jr_tv(jt(jb(l_contact != GDInstruction__uget_inverted(this))), jfm) {
                    jm_include_1(l_hits, l_second);
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    l_found = 1;
                    jr_tpop(jfm);
                }
                }
            }
            if jexc != 0 { return 0; }
            { return jr_tv(l_found, jfm); }
        }
        if true {
            jiterable_124 := jr_own(GDInstruction__uget_selection(this)); defer jr_ldrop(&jiterable_124); jr_tpop(jfm);
            jiterator_124 := jr_own(jm_iterator_0(jiterable_124)); defer jr_ldrop(&jiterator_124); jr_tpop(jfm);
            for jexc == 0 && jr_tv(jm_hasNext_0(jiterator_124), jfm) != 0 {
                l_first: i64 = jr_own(jm_next_0(jiterator_124)); defer jr_ldrop(&l_first); jr_tpop(jfm);
                if jexc != 0 { break; }
            if jr_tv(jt((jx(jm_isDestroyed_0(l_first)) or_break jbody)), jfm) {
                { continue; }
            }
            if true {
                jiterable_125 := jr_own(l_candidates); defer jr_ldrop(&jiterable_125); jr_tpop(jfm);
                jiterator_125 := jr_own(jm_iterator_0(jiterable_125)); defer jr_ldrop(&jiterator_125); jr_tpop(jfm);
                for jexc == 0 && jr_tv(jm_hasNext_0(jiterator_125), jfm) != 0 {
                    l_second: i64 = jr_own(jm_next_0(jiterator_125)); defer jr_ldrop(&l_second); jr_tpop(jfm);
                    if jexc != 0 { break; }
                if jr_tv(jt(jb(jt(jb(l_first == l_second)) || jt((jx(jm_isDestroyed_0(l_second)) or_break jbody)))), jfm) {
                    { continue; }
                }
                if jr_tv(jt((jx(GDInstruction__s_intersects_2(l_first, l_second)) or_break jbody)), jfm) {
                    if jr_tv(jt(GDInstruction__uget_inverted(this)), jfm) {
                        { return 0; }
                    }
                    if jr_tv(jt(jb(GDInstruction__uget_collisionActionOffset(this) >= 0)), jfm) {
                        jm_saveActionPair_2(this, l_first, l_second);
                        jr_tpop(jfm);
                        if jexc != 0 { return 0; }
                    }
                    jm_pick_2(this, l_picked, l_first);
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    if jr_tv(jt(jb(jt(jb(GDInstruction__uget_collisionSlot(this) >= 0)) && jt(jb(GDInstruction__uget_collisionSlot(this) < (jx(jr_alen(l_picked)) or_break jbody))))), jfm) {
                        jr_aset(l_picked, GDInstruction__uget_collisionSlot(this), l_second);
                        jr_tpop(jfm);
                        if jexc != 0 { return 0; }
                    }
                    { return 1; }
                }
                }
            }
            if jexc != 0 { return 0; }
            }
        }
        if jexc != 0 { return 0; }
        { return jr_tv(GDInstruction__uget_inverted(this), jfm); }
    }
    return 0;
}
GDInstruction__m_dragCamera_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
    jbody: {
        if jr_tv(jt(jb(jt(jb((jx(jm_startedTouches_0(GDInstruction__uget_state(this))) or_break jbody) > 0)) && jt(jnot((jx(jm_hasPointer_1(GDInstruction__uget_state(this), GDInstruction__uget_cameraPointer(this))) or_break jbody))))), jfm) {
            GDInstruction__uset_cameraPointer(this, (jx(jm_startedId_1(GDInstruction__uget_state(this), 0)) or_break jbody));
            jr_tpop(jfm);
            GDInstruction__uset_previousPointerX(this, (jx(jm_touchCoordinate_2(GDInstruction__uget_state(this), GDInstruction__uget_cameraPointer(this), 1)) or_break jbody));
            jr_tpop(jfm);
            GDInstruction__uset_previousPointerY(this, (jx(jm_touchCoordinate_2(GDInstruction__uget_state(this), GDInstruction__uget_cameraPointer(this), 0)) or_break jbody));
            jr_tpop(jfm);
        }
        if jr_tv(jt(jnot((jx(jm_hasPointer_1(GDInstruction__uget_state(this), GDInstruction__uget_cameraPointer(this))) or_break jbody))), jfm) {
            GDInstruction__uset_cameraPointer(this, (-1));
            jr_tpop(jfm);
            { return 0; }
        }
        l_name: i64 = jr_own(jm_s_1(this, 2)); defer jr_ldrop(&l_name);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_direction: i64 = jr_own(jm_s_1(this, 3)); defer jr_ldrop(&l_direction);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_x: i64 = jm_touchCoordinate_2(GDInstruction__uget_state(this), GDInstruction__uget_cameraPointer(this), 1);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_y: i64 = jm_touchCoordinate_2(GDInstruction__uget_state(this), GDInstruction__uget_cameraPointer(this), 0);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_dx: i64 = (0 if jt(jm_equals_1(l_direction, jr_str("vertical"))) else ji(GDInstruction__uget_previousPointerX(this) - l_x));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_dy: i64 = (0 if jt(jm_equals_1(l_direction, jr_str("horizontal"))) else ji(GDInstruction__uget_previousPointerY(this) - l_y));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        GDInstruction__uset_previousPointerX(this, l_x);
        jr_tpop(jfm);
        GDInstruction__uset_previousPointerY(this, l_y);
        jr_tpop(jfm);
        if jr_tv(jt(GDInstruction__uget_roomView(this)), jfm) {
            l_zoom: i64 = jm_cameraZoom_1(GDInstruction__uget_state(this), l_name);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jm_centerWorldView_3(GDInstruction__uget_state(this), l_name, ji((jx(jm_cameraLeft_1(GDInstruction__uget_state(this), l_name)) or_break jbody) + ji(Math__s_round_1(jd(jf(jl2d(l_dx)) / jf(l_zoom))))), ji((jx(jm_cameraTop_1(GDInstruction__uget_state(this), l_name)) or_break jbody) + ji(Math__s_round_1(jd(jf(jl2d(l_dy)) / jf(l_zoom))))));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            { return 0; }
        }
        jm_setCameraOrigin_3(this, l_name, ji((jx(jm_cameraLeft_1(GDInstruction__uget_state(this), l_name)) or_break jbody) + l_dx), ji((jx(jm_cameraTop_1(GDInstruction__uget_state(this), l_name)) or_break jbody) + l_dy));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
    }
    return 0;
}
GDInstruction__m_withDistanceTargets_1 :: proc(this: i64, p_output: i64) -> i64 {
    l_output: i64 = p_output;
    jfm := jr_enter();
        GDInstruction__uset_distanceTargets(this, 1);
        jr_tpop(jfm);
        GDInstruction__uset_resultNode(this, l_output);
        jr_tpop(jfm);
        { return jr_ret(this, jfm); }
    return 0;
}
GDInstruction__m_selectDistanceTargets_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
    jbody: {
        l_result: i64 = jr_own(jm_picks_1(GDInstruction__uget_state(this), GDInstruction__uget_resultNode(this))); defer jr_ldrop(&l_result);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_reset_0(l_result);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_collect_2(this, (jx(jm_p_1(this, 1)) or_break jbody), GDInstruction__uget_selection(this));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_nearest: i64 = jr_own(jm_get_1((jx(jgetf_nearestByNode(GDInstruction__uget_state(this))) or_break jbody), Integer__s_valueOf_1(GDInstruction__uget_nearestNode(this)))); defer jr_ldrop(&l_nearest);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_matched: i64 = 0;
        if true {
            GDInstruction__uset_selected(this, 0); jr_tpop(jfm);
            jfirst_126 := true;
            for {
                if !jfirst_126 {
                    GDInstruction__uset_selected(this, ji(GDInstruction__uget_selected(this) + 1)); jr_tpop(jfm);
                }
                jfirst_126 = false;
                if !jr_tv(jt(jb(GDInstruction__uget_selected(this) < (jx(jm_size_0(GDInstruction__uget_selection(this))) or_break jbody))), jfm) { break; }
            l_target: i64 = jr_own(jm_get_1(GDInstruction__uget_selection(this), GDInstruction__uget_selected(this))); defer jr_ldrop(&l_target);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jm_consider_1(l_result, l_target);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            if jr_tv(jt(jb(jt(jb(jt(jb(jt(jb(l_nearest == 0)) || jt(jb(l_nearest == l_target)))) || jt((jx(jm_isDestroyed_0(l_nearest)) or_break jbody)))) || jt((jx(jm_isDestroyed_0(l_target)) or_break jbody)))), jfm) {
                { continue; }
            }
            l_dx: i64 = jl2d(ji(jm_CenterX_0((jx(jgetf_gdObject(l_target)) or_break jbody)) - jm_CenterX_0((jx(jgetf_gdObject(l_nearest)) or_break jbody))));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            l_dy: i64 = jl2d(ji(jm_CenterY_0((jx(jgetf_gdObject(l_target)) or_break jbody)) - jm_CenterY_0((jx(jgetf_gdObject(l_nearest)) or_break jbody))));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            if jr_tv(jt(jb(GDInstruction__uget_inverted(this) != (jb(jf(Math__s_hypot_2(l_dx, l_dy)) < jf((jx(jm_n_1(this, 2)) or_break jbody)))))), jfm) {
                jm_include_1(l_result, l_target);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                l_matched = 1;
                jr_tpop(jfm);
            }
            }
        }
        { return jr_tv(l_matched, jfm); }
    }
    return 0;
}
GDInstruction__m_withNearestNode_1 :: proc(this: i64, p_node: i64) -> i64 {
    l_node: i64 = p_node;
    jfm := jr_enter();
        GDInstruction__uset_nearestNode(this, l_node);
        jr_tpop(jfm);
        { return jr_ret(this, jfm); }
    return 0;
}
GDInstruction__m_withObjectSlot_1 :: proc(this: i64, p_slot: i64) -> i64 {
    l_slot: i64 = p_slot;
    jfm := jr_enter();
        GDInstruction__uset_objectSlot(this, l_slot);
        jr_tpop(jfm);
        { return jr_ret(this, jfm); }
    return 0;
}
GDInstruction__m_pick_2 :: proc(this: i64, p_picked: i64, p_layer: i64) -> i64 {
    l_picked: i64 = jr_own(p_picked); defer jr_ldrop(&l_picked);
    l_layer: i64 = p_layer;
    jfm := jr_enter();
    jbody: {
        if jr_tv(jt(jb(jt(jb(GDInstruction__uget_objectSlot(this) >= 0)) && jt(jb(GDInstruction__uget_objectSlot(this) < (jx(jr_alen(l_picked)) or_break jbody))))), jfm) {
            jr_aset(l_picked, GDInstruction__uget_objectSlot(this), l_layer);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
    }
    return 0;
}
GDInstruction__m_objects_3 :: proc(this: i64, p_name: i64, p_index: i64, p_picked: i64) -> i64 {
    l_name: i64 = p_name;
    l_index: i64 = p_index;
    l_picked: i64 = p_picked;
    jfm := jr_enter();
    jbody: {
        l_sceneIndex: i64 = jb(jt(jb(jt(jb(l_index >= 0)) && jt((jx(jm_equals_1(l_name, GDInstruction__uget_pointerSelection(this))) or_break jbody)))) && jt(jnot(jm_isEmpty_0(l_name))));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if jr_tv(jt(jb(jisa(jclass((jx(jm_get_1(GDInstruction__uget_arguments(this), l_name)) or_break jbody)), jcid_GDGameLayer))), jfm) {
            jm_add_1(GDInstruction__uget_selection(this), (jx(jm_get_1(GDInstruction__uget_arguments(this), l_name)) or_break jbody));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        } else if jr_tv(jt(l_sceneIndex), jfm) {
            jm_collectScene_2(this, l_name, GDInstruction__uget_selection(this));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        } else {
            jm_collect_2(this, l_name, GDInstruction__uget_selection(this));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
        if jr_tv(jt(jb(jt(jb(jt(jb(jt(jb(jt(jb(jt(jb(jt(jb(jt(jb(jt((jb(jt(jb(jt((jx(jm_equals_1(GDInstruction__uget_type(this), jr_str("VarObjet"))) or_break jbody)) && jt((jx(jm_contains_1((jx(jm_p_1(this, 3)) or_break jbody), jr_str(".Variable("))) or_break jbody)))) && jt(jnot((jx(jm_startsWith_1((jx(jm_p_1(this, 3)) or_break jbody), jr_concat(l_name, jr_str(".")))) or_break jbody)))))) || jt(GDInstruction__uget_platformCollisionSelection(this)))) || jt((jx(jm_equals_1(GDInstruction__uget_type(this), jr_str("Raycast"))) or_break jbody)))) || jt((jx(jm_equals_1(GDInstruction__uget_type(this), jr_str("RaycastToPosition"))) or_break jbody)))) || jt((jx(jm_equals_1(GDInstruction__uget_type(this), jr_str("CollisionPoint"))) or_break jbody)))) || jt((jx(jm_equals_1(GDInstruction__uget_type(this), jr_str("PickRandomInstance"))) or_break jbody)))) || jt((jx(jm_equals_1(GDInstruction__uget_type(this), jr_str("AjoutHasard"))) or_break jbody)))) || jt((jx(jm_startsWith_1(GDInstruction__uget_type(this), jr_str("ObjectStack::Contains"))) or_break jbody)))) || jt((jx(jm_equals_1(GDInstruction__uget_type(this), jr_str("ObjectStack::HasOnTop"))) or_break jbody)))), jfm) {
        } else if jr_tv(jt(jb(jt(jb(GDInstruction__uget_objectSlot(this) >= 0)) && jt(jb(GDInstruction__uget_objectSlot(this) < (jx(jr_alen(l_picked)) or_break jbody))))), jfm) {
            l_layer: i64 = jr_own(jr_aget(l_picked, GDInstruction__uget_objectSlot(this))); defer jr_ldrop(&l_layer);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            if jr_tv(jt(jb(jt(jb(jt(jb(jt(jb(l_layer != 0)) && jt(jb((jx(jr_alen(GDInstruction__uget_instanceFilters(this))) or_break jbody) > 0)))) && jt((jx(jm_equals_1(l_name, (jx(jgetf_name(jgetf_gdObject(l_layer))) or_break jbody))) or_break jbody)))) && jt(jnot((jx(jm_contains_1(GDInstruction__uget_selection(this), l_layer)) or_break jbody))))), jfm) {
                { return 0; }
            }
            if jr_tv(jt(jb(jt(jb(l_layer != 0)) && jt((jb(jt((jx(jm_equals_1(l_name, (jx(jgetf_name(jgetf_gdObject(l_layer))) or_break jbody))) or_break jbody)) || jt((jx(jm_contains_1(GDInstruction__uget_selection(this), l_layer)) or_break jbody))))))), jfm) {
                jm_clear_0(GDInstruction__uget_selection(this));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                jm_add_1(GDInstruction__uget_selection(this), l_layer);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
            }
        } else {
            if true {
                jiterable_127 := jr_own(l_picked); defer jr_ldrop(&jiterable_127); jr_tpop(jfm);
                jindex_127: i64 = 0;
                for jindex_127 < jr_alen(jiterable_127) {
                    l_layer: i64 = jr_own(jr_aget(jiterable_127, jindex_127)); defer jr_ldrop(&l_layer); jr_tpop(jfm);
                    jindex_127 += 1;
                if jr_tv(jt(jb(jt(jb(jt(jb(jt(jb(l_layer != 0)) && jt(jb((jx(jr_alen(GDInstruction__uget_instanceFilters(this))) or_break jbody) > 0)))) && jt((jx(jm_equals_1(l_name, (jx(jgetf_name(jgetf_gdObject(l_layer))) or_break jbody))) or_break jbody)))) && jt(jnot((jx(jm_contains_1(GDInstruction__uget_selection(this), l_layer)) or_break jbody))))), jfm) {
                    { return 0; }
                }
                if jr_tv(jt(jb(jt(jb(l_layer != 0)) && jt((jb(jt((jx(jm_equals_1(l_name, (jx(jgetf_name(jgetf_gdObject(l_layer))) or_break jbody))) or_break jbody)) || jt((jx(jm_contains_1(GDInstruction__uget_selection(this), l_layer)) or_break jbody))))))), jfm) {
                    jm_clear_0(GDInstruction__uget_selection(this));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    jm_add_1(GDInstruction__uget_selection(this), l_layer);
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    { break; }
                }
                }
            }
            if jexc != 0 { return 0; }
        }
        if jr_tv(jt(jb(jt(jb(jt(GDInstruction__uget_createdOrbitTarget(this)) && jt(jb(l_index < 0)))) && jt(jb((jx(jm_size_0(GDInstruction__uget_selection(this))) or_break jbody) > 1)))), jfm) {
            jm_clear_0((jx(jm_subList_2(GDInstruction__uget_selection(this), 0, ji((jx(jm_size_0(GDInstruction__uget_selection(this))) or_break jbody) - 1))) or_break jbody));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
        if jr_tv(jt(jb(l_index >= 0)), jfm) {
            if jr_tv(jt(jb(l_index >= (jx(jm_size_0(GDInstruction__uget_selection(this))) or_break jbody))), jfm) {
                jm_clear_0(GDInstruction__uget_selection(this));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
            } else {
                l_layer: i64 = jr_own(jm_get_1(GDInstruction__uget_selection(this), l_index)); defer jr_ldrop(&l_layer);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                jm_clear_0(GDInstruction__uget_selection(this));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                if jr_tv(jt(jb(jt(jnot(l_sceneIndex)) || jt((jx(jm_overPointer_3(GDInstruction__uget_state(this), l_layer, (jx(jm_MouseX_0(GDInstruction__uget_util(this))) or_break jbody), (jx(jm_MouseY_0(GDInstruction__uget_util(this))) or_break jbody))) or_break jbody)))), jfm) {
                    jm_add_1(GDInstruction__uget_selection(this), l_layer);
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    if jr_tv(jt(l_sceneIndex), jfm) {
                        if true {
                            jiterable_128 := jr_own(GDInstruction__uget_instanceFilters(this)); defer jr_ldrop(&jiterable_128); jr_tpop(jfm);
                            jindex_128: i64 = 0;
                            for jindex_128 < jr_alen(jiterable_128) {
                                l_node: i64 = jr_aget(jiterable_128, jindex_128); jr_tpop(jfm);
                                jindex_128 += 1;
                            jm_restrict_1((jx(jm_picks_1(GDInstruction__uget_state(this), l_node)) or_break jbody), GDInstruction__uget_selection(this));
                            jr_tpop(jfm);
                            if jexc != 0 { return 0; }
                            }
                        }
                        if jexc != 0 { return 0; }
                    }
                }
            }
        }
        if jr_tv(jt(GDInstruction__uget_behaviorAction(this)), jfm) {
            l_action: i64 = jr_own(jm_get_1(GDInstruction__uget_behaviorExpressions(this), GDInstruction__uget_type(this))); defer jr_ldrop(&l_action);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            if true {
                l_i: i64 = 0; jr_tpop(jfm);
                jfirst_129 := true;
                for {
                    if !jfirst_129 {
                        l_i = ji(l_i + 1); jr_tpop(jfm);
                    }
                    jfirst_129 = false;
                    if !jr_tv(jt(jb(l_i < (jx(jm_size_0(GDInstruction__uget_selection(this))) or_break jbody))), jfm) { break; }
                GDInstruction__uset_selected(this, l_i);
                jr_tpop(jfm);
                jm_applyTo_3(l_action, this, (jx(jm_get_1(GDInstruction__uget_selection(this), l_i)) or_break jbody), GDInstruction__uget_healthDefaults(this));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                }
            }
            { return 1; }
        }
        if jr_tv(jt(GDInstruction__uget_pairSelection(this)), jfm) {
            { return jr_tv(jm_selectPair_0(this), jfm); }
        }
        if jr_tv(jt(jb(jt(jb(GDInstruction__uget_resultNode(this) >= 0)) && jt((jb(jt((jx(jm_equals_1(GDInstruction__uget_type(this), jr_str("Physics2::Collision"))) or_break jbody)) || jt((jx(jm_equals_1(GDInstruction__uget_type(this), jr_str("Physics2::CollisionStarted"))) or_break jbody))))))), jfm) {
            { return jr_tv(jm_selectPhysicsPairs_0(this), jfm); }
        }
        if jr_tv(jt(jb(jt(jb(jt((jx(jm_equals_1(GDInstruction__uget_type(this), jr_str("NoneCollide"))) or_break jbody)) || jt((jx(jm_equals_1(GDInstruction__uget_type(this), jr_str("AllCollide"))) or_break jbody)))) || jt((jb(jt((jx(jm_equals_1(GDInstruction__uget_type(this), jr_str("CollisionNP"))) or_break jbody)) && jt(jb(GDInstruction__uget_resultNode(this) >= 0))))))), jfm) {
            { return jr_tv(jm_collisionSelection_1(this, l_picked), jfm); }
        }
        if jr_tv(jt((jx(jm_equals_1(GDInstruction__uget_type(this), jr_str("CollisionNP"))) or_break jbody)), jfm) {
            { return jr_tv(jm_colliding_1(this, l_picked), jfm); }
        }
        if jr_tv(jt(jb(jt((jx(jm_equals_1(GDInstruction__uget_type(this), jr_str("RaycastToPosition"))) or_break jbody)) || jt((jx(jm_equals_1(GDInstruction__uget_type(this), jr_str("Raycast"))) or_break jbody)))), jfm) {
            if jr_tv(jt(jb(GDInstruction__uget_resultNode(this) >= 0)), jfm) {
                jm_reset_0((jx(jm_picks_1(GDInstruction__uget_state(this), GDInstruction__uget_resultNode(this))) or_break jbody));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
            }
            { return jr_tv(jm_raycast_1(this, l_picked), jfm); }
        }
        if jr_tv(jt(jb(jt(jb(jt(jb(jt(jb(GDInstruction__uget_resultNode(this) >= 0)) || jt((jx(jm_equals_1(GDInstruction__uget_type(this), jr_str("PickRandomInstance"))) or_break jbody)))) || jt((jx(jm_equals_1(GDInstruction__uget_type(this), jr_str("AjoutHasard"))) or_break jbody)))) || jt((jx(jm_equals_1(GDInstruction__uget_type(this), jr_str("EstTourne"))) or_break jbody)))), jfm) {
            l_matches: i64 = jr_own(jm_picks_1(GDInstruction__uget_state(this), GDInstruction__uget_resultNode(this))); defer jr_ldrop(&l_matches);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jm_reset_0(l_matches);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            if jr_tv(jt(jb(jt((jx(jm_equals_1(GDInstruction__uget_type(this), jr_str("PickRandomInstance"))) or_break jbody)) || jt((jx(jm_equals_1(GDInstruction__uget_type(this), jr_str("AjoutHasard"))) or_break jbody)))), jfm) {
                l_chosen: i64 = jm_choose_2(l_matches, GDInstruction__uget_selection(this), (jx(jgetf_instanceRandom(GDInstruction__uget_state(this))) or_break jbody));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                if jr_tv(jt(jb(jt(l_chosen) && jt(jnot(GDInstruction__uget_inverted(this))))), jfm) {
                    jm_restrict_1(l_matches, GDInstruction__uget_selection(this));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    jm_pick_2(this, l_picked, (jx(jm_get_1(GDInstruction__uget_selection(this), 0)) or_break jbody));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                }
                { return jr_tv(jb(GDInstruction__uget_inverted(this) != l_chosen), jfm); }
            }
            if jr_tv(jt((jx(jm_equals_1(GDInstruction__uget_type(this), jr_str("EstTourne"))) or_break jbody)), jfm) {
                l_targets: i64 = jr_own(ArrayList__new_0()); defer jr_ldrop(&l_targets);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                jm_collect_2(this, (jx(jm_p_1(this, 1)) or_break jbody), l_targets);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                { return jr_tv(jm_facing_4(l_matches, GDInstruction__uget_selection(this), l_targets, (jx(jm_n_1(this, 2)) or_break jbody), GDInstruction__uget_inverted(this)), jfm); }
            }
            l_found: i64 = 0;
            if true {
                GDInstruction__uset_selected(this, 0); jr_tpop(jfm);
                jfirst_130 := true;
                for {
                    if !jfirst_130 {
                        GDInstruction__uset_selected(this, ji(GDInstruction__uget_selected(this) + 1)); jr_tpop(jfm);
                    }
                    jfirst_130 = false;
                    if !jr_tv(jt(jb(GDInstruction__uget_selected(this) < (jx(jm_size_0(GDInstruction__uget_selection(this))) or_break jbody))), jfm) { break; }
                l_layer: i64 = jr_own(jm_get_1(GDInstruction__uget_selection(this), GDInstruction__uget_selected(this))); defer jr_ldrop(&l_layer);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                jm_consider_1(l_matches, l_layer);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                if jr_tv(jt(jb(jt(jnot((jx(jm_isDestroyed_0(l_layer)) or_break jbody))) && jt(jb(GDInstruction__uget_inverted(this) != (jx(jm_test_1(this, l_layer)) or_break jbody))))), jfm) {
                    jm_include_1(l_matches, l_layer);
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    if jr_tv(jt(jnot(l_found)), jfm) {
                        if jr_tv(jt((jx(jm_equals_1(jr_str("CollisionPoint"), GDInstruction__uget_type(this))) or_break jbody)), jfm) {
                            jm_pick_2(this, l_picked, l_layer);
                            jr_tpop(jfm);
                            if jexc != 0 { return 0; }
                        }
                        jm_pick_2(this, GDInstruction__uget_createSource(this), l_layer);
                        jr_tpop(jfm);
                        if jexc != 0 { return 0; }
                    }
                    l_found = 1;
                    jr_tpop(jfm);
                }
                }
            }
            { return jr_tv(l_found, jfm); }
        }
        if jr_tv(jt((jx(jm_equals_1(GDInstruction__uget_type(this), jr_str("PickNearest"))) or_break jbody)), jfm) {
            jm_remove_1((jx(jgetf_nearestByNode(GDInstruction__uget_state(this))) or_break jbody), Integer__s_valueOf_1(GDInstruction__uget_nearestNode(this)));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            if jr_tv(jt((jx(jm_isEmpty_0(GDInstruction__uget_selection(this))) or_break jbody)), jfm) {
                { return 0; }
            }
            l_x: i64 = jm_n_1(this, 1);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            l_y: i64 = jm_n_1(this, 2);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            l_nearest: i64 = jr_own(jm_get_1(GDInstruction__uget_selection(this), 0)); defer jr_ldrop(&l_nearest);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            l_best: i64 = Math__s_hypot_2(jd(jf(jl2d(jm_CenterX_0((jx(jgetf_gdObject(l_nearest)) or_break jbody)))) - jf(l_x)), jd(jf(jl2d(jm_CenterY_0((jx(jgetf_gdObject(l_nearest)) or_break jbody)))) - jf(l_y)));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            if true {
                jiterable_131 := jr_own(GDInstruction__uget_selection(this)); defer jr_ldrop(&jiterable_131); jr_tpop(jfm);
                jiterator_131 := jr_own(jm_iterator_0(jiterable_131)); defer jr_ldrop(&jiterator_131); jr_tpop(jfm);
                for jexc == 0 && jr_tv(jm_hasNext_0(jiterator_131), jfm) != 0 {
                    l_candidate: i64 = jr_own(jm_next_0(jiterator_131)); defer jr_ldrop(&l_candidate); jr_tpop(jfm);
                    if jexc != 0 { break; }
                l_distance: i64 = Math__s_hypot_2(jd(jf(jl2d(jm_CenterX_0((jx(jgetf_gdObject(l_candidate)) or_break jbody)))) - jf(l_x)), jd(jf(jl2d(jm_CenterY_0((jx(jgetf_gdObject(l_candidate)) or_break jbody)))) - jf(l_y)));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                if jr_tv(jt((jb(jf(l_distance) > jf(l_best)) if jt(GDInstruction__uget_inverted(this)) else jb(jf(l_distance) < jf(l_best)))), jfm) {
                    jr_lset(&l_nearest, l_candidate);
                    jr_tpop(jfm);
                    l_best = l_distance;
                    jr_tpop(jfm);
                }
                }
            }
            if jexc != 0 { return 0; }
            jm_pick_2(this, l_picked, l_nearest);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            if jr_tv(jt(jb(GDInstruction__uget_nearestNode(this) >= 0)), jfm) {
                jm_put_2((jx(jgetf_nearestByNode(GDInstruction__uget_state(this))) or_break jbody), Integer__s_valueOf_1(GDInstruction__uget_nearestNode(this)), l_nearest);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
            }
            { return 1; }
        }
        if jr_tv(jt(jb(jt(jb(GDInstruction__uget_nearestNode(this) >= 0)) && jt((jx(jm_contains_1(GDInstruction__uget_selection(this), (jx(jm_get_1((jx(jgetf_nearestByNode(GDInstruction__uget_state(this))) or_break jbody), Integer__s_valueOf_1(GDInstruction__uget_nearestNode(this)))) or_break jbody))) or_break jbody)))), jfm) {
            jm_clear_0(GDInstruction__uget_selection(this));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jm_add_1(GDInstruction__uget_selection(this), (jx(jm_get_1((jx(jgetf_nearestByNode(GDInstruction__uget_state(this))) or_break jbody), Integer__s_valueOf_1(GDInstruction__uget_nearestNode(this)))) or_break jbody));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
        if jr_tv(jt((jx(jm_equals_1(GDInstruction__uget_type(this), jr_str("PickedInstancesCount"))) or_break jbody)), jfm) {
            { return jr_tv(jb(GDInstruction__uget_inverted(this) != jm_matches_2(this, (jx(jl2d(jm_pickedCount_2(this, l_name, GDInstruction__uget_selection(this)))) or_break jbody), 1)), jfm); }
        }
        l_action: i64 = jb(jt(jb(jt(jb(jt(jb(jt(jb(jt(jb(jt(jb(jt(jb(jt(jb(jt(jb(jt(jb(jt(jb(jt(jb(jt(jb(jt(jb(jt(jb(jt(jb(jt(jb(jt(jb(jt(jb(jt(jb(jt(jb(jt(jb(jt(jb(jt(jb(jt(jb(jt(jb(jt(jb(jt(jb(jt(jb(jt(jb(jt(jb(jt(jb(jt(jb(jt(jb(jt(jb(jt(jb(jt(jb(jt(jb(jt(jb(jt(jb(jt(jb(jt(jb(jt(jb(jt(jb(jt(jb(jt(jb(jt(jb(jt(jb(jt(jb(jt(jb(jt(jb(jt(jb(jt(jb(jt(jb(jt(jb(jt(jb(jt(jb(jt(jb(jt(jb(jt(jb(jt(jb(jt(jb(jt(jb(jt(jb(jt(jb(jt(jb(jt(jb(jt(jb(jt(jb(jt(jb(jt(jb(jt(jb(jt(jb(jt(jb(jt(jb(jt(jb(jt(jb(jt(jb(jt(jb(jt(jb(jt(jb(jt(jb(jt(jb(jt(jb(jt(jb(jt(jb(jt(jb(jt(jb(jt(jb(jt(jb(jt(jb(jt(jb(jt(jb(jt(jb(jt(jb(jt(jb(jt(jb(jt(jb(jt(jb(jt(jb(jt(jb(jt(jb(jt(jb(jt(jb(jt(jb(jt(jb(jt(jb(jt(jb(jt(jb(jt(jb(jt(jb(jt(jb(jt(jb(jt(jb(jt(jb(jt(jb(jt(jb(jt(jb(jt(jb(jt(jb(jt(jb(jt(jb(jt(jb(jt(jb(jt(jb(jt(jb(jt(jb(jt(jb(jt(jb(jt(jb(jt(jb(jt(jb(jt(jb(jt(jb(jt(jb(jt(jb(jt(jb(jt(jb(jt(jb(jt(jb(jt(jb(jt(jb(jt(jb(jt(jb(jt(jb(jt(jb(jt(jb(jt(jb(jt(jb(jt(jb(jt(jb(jt(jb(jt(jb(jt(jb(jt(jb(jt(jb(jt(jb(jt(jb(jt(jb(jt(jb(jt(jb(jt(jb(jt(jb(jt(jb(jt(jb(jt(jb(jt(jb(jt(jb(jt(jb(jt(jb(jt(jb(jt(jb(jt(jb(jt(jb(jt(jb(jt(jb(jt(jb(jt(jb(jt(jb(jt(jb(jt(jb(jt(jb(jt(jb(jt(jb(jt(jb(jt(jb(jt(jb(jt(jb(jt(jb(jt(jb(jt(jb(jt(jb(jt(jb(jt(jb(jt(jb(jt(jb(jt(jb(jt(jb(jt(jb(jt(jb(jt(jb(jt(jb(jt(jb(jt(jb(jt(jb(jt(jb(jt(jb(jt(jb(jt(jb(jt(jb(jt(jb(jt(jb(jt(jb(jt(jb(jt((jb(jt((jx(jm_startsWith_1(GDInstruction__uget_type(this), jr_str("LevelSelector::LevelSelector::"))) or_break jbody)) && jt(jnot((jx(jm_endsWith_1(GDInstruction__uget_type(this), jr_str("::IsAnyLevelChosen"))) or_break jbody)))))) || jt(jb(GDInstruction__uget_orbitDefaults(this) != GDInstruction__sget_NO_ORBIT())))) || jt((jx(jm_equals_1(GDInstruction__uget_type(this), jr_str("ObjectStack::ObjectStack::AddOnTop"))) or_break jbody)))) || jt((jx(jm_equals_1(GDInstruction__uget_type(this), jr_str("ObjectStack::ObjectStack::Remove"))) or_break jbody)))) || jt((jx(jm_equals_1(GDInstruction__uget_type(this), jr_str("ObjectStack::ObjectStack::Clear"))) or_break jbody)))) || jt((jx(jm_startsWith_1(GDInstruction__uget_type(this), jr_str("Recolorizer::"))) or_break jbody)))) || jt((jx(jm_equals_1(GDInstruction__uget_type(this), jr_str("PlayingCard::PlayingCard::SetCardId"))) or_break jbody)))) || jt((jx(jm_equals_1(GDInstruction__uget_type(this), jr_str("GamepadTester::GamepadTester::SetPlayerId"))) or_break jbody)))) || jt((jx(jm_equals_1(GDInstruction__uget_type(this), jr_str("CancellableDraggable::CancellableDraggable::CancelLastDragging"))) or_break jbody)))) || jt((jx(jm_equals_1(GDInstruction__uget_type(this), jr_str("CancellableDraggable::CancellableDraggable::CancelLastDraggingS"))) or_break jbody)))) || jt((jx(jm_equals_1(GDInstruction__uget_type(this), jr_str("Sticker::Sticker::Unstick"))) or_break jbody)))) || jt((jx(jm_equals_1(GDInstruction__uget_type(this), jr_str("ObjectStack::ObjectStack::MoveInto"))) or_break jbody)))) || jt((jx(jm_equals_1(GDInstruction__uget_type(this), jr_str("ObjectStack::ObjectStack::Shuffle"))) or_break jbody)))) || jt((jx(jm_equals_1(GDInstruction__uget_type(this), jr_str("ThreeDFlip::ThreeDFlip::Flip"))) or_break jbody)))) || jt((jx(jm_equals_1(GDInstruction__uget_type(this), jr_str("Territory::Territory::Initialize"))) or_break jbody)))) || jt((jx(jm_equals_1(GDInstruction__uget_type(this), jr_str("PathPainter::PathPainter::Abort"))) or_break jbody)))) || jt((jx(jm_equals_1(GDInstruction__uget_type(this), jr_str("PathPainter::PathPainter::Reset"))) or_break jbody)))) || jt((jx(jm_equals_1(GDInstruction__uget_type(this), jr_str("PathPainter::PathPainter::DrawPathOnField"))) or_break jbody)))) || jt((jx(jm_equals_1(GDInstruction__uget_type(this), jr_str("SpriteToggleSwitch::SpriteToggleSwitch::ToggleChecked"))) or_break jbody)))) || jt((jb(jt((jx(jm_startsWith_1(GDInstruction__uget_type(this), jr_str("Turret::Turret::"))) or_break jbody)) && jt(jnot((jx(jm_equals_1(GDInstruction__uget_type(this), jr_str("Turret::Turret::IsMoving"))) or_break jbody)))))))) || jt((jx(jm_equals_1(GDInstruction__uget_type(this), jr_str("ThreeDFlip::ThreeDFlip::FlipToSecond"))) or_break jbody)))) || jt((jb(jt((jx(jm_startsWith_1(GDInstruction__uget_type(this), jr_str("Flash::Flash"))) or_break jbody)) && jt(jnot((jx(jm_endsWith_1(GDInstruction__uget_type(this), jr_str("::IsFlashing"))) or_break jbody)))))))) || jt((jx(jm_equals_1(GDInstruction__uget_type(this), jr_str("ObjectSpawner::ObjectSpawner::SetSpawnerCapacity"))) or_break jbody)))) || jt((jx(jm_startsWith_1(GDInstruction__uget_type(this), jr_str("VideoAction::"))) or_break jbody)))) || jt((jx(jm_equals_1(GDInstruction__uget_type(this), jr_str("ObjectSpawner::ObjectSpawner::SetSpawnPeriod"))) or_break jbody)))) || jt((jx(jm_equals_1(GDInstruction__uget_type(this), jr_str("ObjectSpawner::ObjectSpawner::SpawnObject"))) or_break jbody)))) || jt((jb(jt(jb(jt(jb(jt((jx(jm_startsWith_1(GDInstruction__uget_type(this), jr_str("MarchingSquares::MarchingSquaresBehavior::"))) or_break jbody)) && jt(jnot((jx(jm_endsWith_1(GDInstruction__uget_type(this), jr_str("::ContainsPoint"))) or_break jbody))))) && jt(jnot((jx(jm_endsWith_1(GDInstruction__uget_type(this), jr_str("::CheckFieldValue"))) or_break jbody))))) && jt(jnot((jx(jm_endsWith_1(GDInstruction__uget_type(this), jr_str("::CheckFillOutside"))) or_break jbody)))))))) || jt((jx(jm_startsWith_1(GDInstruction__uget_type(this), jr_str("PrimitiveDrawing::"))) or_break jbody)))) || jt((jb(jt((jx(jm_startsWith_1(GDInstruction__uget_type(this), jr_str("Physics2::Add"))) or_break jbody)) && jt((jx(jm_contains_1(GDInstruction__uget_type(this), jr_str("Joint"))) or_break jbody))))))) || jt((jx(jm_equals_1(GDInstruction__uget_type(this), jr_str("Physics2::SetFixedRotation"))) or_break jbody)))) || jt((jx(jm_equals_1(GDInstruction__uget_type(this), jr_str("Physics2::SetDynamic"))) or_break jbody)))) || jt((jx(jm_equals_1(GDInstruction__uget_type(this), jr_str("Physics2::ApplyImpulse"))) or_break jbody)))) || jt((jx(jm_equals_1(GDInstruction__uget_type(this), jr_str("Physics2::ApplyForceTowardPosition"))) or_break jbody)))) || jt((jx(jm_equals_1(GDInstruction__uget_type(this), jr_str("Physics2::SetStatic"))) or_break jbody)))) || jt((jx(jm_equals_1(GDInstruction__uget_type(this), jr_str("Physics2::LinearVelocityX"))) or_break jbody)))) || jt((jx(jm_equals_1(GDInstruction__uget_type(this), jr_str("Physics2::LinearVelocityY"))) or_break jbody)))) || jt((jx(jm_equals_1(GDInstruction__uget_type(this), jr_str("Physics2::LinearVelocityAngle"))) or_break jbody)))) || jt((jx(jm_equals_1(GDInstruction__uget_type(this), jr_str("Physics2::LinearDamping"))) or_break jbody)))) || jt((jx(jm_equals_1(GDInstruction__uget_type(this), jr_str("Physics2::ApplyForce"))) or_break jbody)))) || jt((jx(jm_equals_1(GDInstruction__uget_type(this), jr_str("Physics2::ApplyImpulseTowardPosition"))) or_break jbody)))) || jt((jx(jm_equals_1(GDInstruction__uget_type(this), jr_str("Physics2::ApplyPolarImpulse"))) or_break jbody)))) || jt((jx(jm_equals_1(GDInstruction__uget_type(this), jr_str("Physics2::ApplyPolarForce"))) or_break jbody)))) || jt((jx(jm_equals_1(GDInstruction__uget_type(this), jr_str("Physics2::ApplyTorque"))) or_break jbody)))) || jt((jx(jm_equals_1(GDInstruction__uget_type(this), jr_str("ModVarObjet"))) or_break jbody)))) || jt((jx(jm_equals_1(GDInstruction__uget_type(this), jr_str("OpacityCapability::OpacityBehavior::SetValue"))) or_break jbody)))) || jt((jx(jm_equals_1(GDInstruction__uget_type(this), jr_str("Player::PlayerBehavior::PutBomb"))) or_break jbody)))) || jt((jx(jm_equals_1(GDInstruction__uget_type(this), jr_str("Player::PlayerBehavior::AllowToWalkOnBomb"))) or_break jbody)))) || jt((jx(jm_equals_1(GDInstruction__uget_type(this), jr_str("Player::PlayerBehavior::SeparateFromBomb"))) or_break jbody)))) || jt((jx(jm_equals_1(GDInstruction__uget_type(this), jr_str("PauseObjectTimer"))) or_break jbody)))) || jt((jx(jm_equals_1(GDInstruction__uget_type(this), jr_str("UnPauseObjectTimer"))) or_break jbody)))) || jt((jx(jm_equals_1(GDInstruction__uget_type(this), jr_str("RemoveObjectTimer"))) or_break jbody)))) || jt((jx(jm_equals_1(GDInstruction__uget_type(this), jr_str("Delete"))) or_break jbody)))) || jt((jx(jm_equals_1(GDInstruction__uget_type(this), jr_str("ResetObjectTimer"))) or_break jbody)))) || jt((jx(jm_equals_1(GDInstruction__uget_type(this), jr_str("SetNumberObjectVariable"))) or_break jbody)))) || jt((jx(jm_equals_1(GDInstruction__uget_type(this), jr_str("Tween::TweenBehavior::AddObjectPositionTween2"))) or_break jbody)))) || jt((jx(jm_equals_1(GDInstruction__uget_type(this), jr_str("Tween::TweenBehavior::AddObjectOpacityTween2"))) or_break jbody)))) || jt((jx(jm_equals_1(GDInstruction__uget_type(this), jr_str("Tween::AddObjectOpacityTween"))) or_break jbody)))) || jt((jx(jm_equals_1(GDInstruction__uget_type(this), jr_str("Tween::AddObjectScaleTween"))) or_break jbody)))) || jt((jx(jm_equals_1(GDInstruction__uget_type(this), jr_str("Tween::AddObjectAngleTween"))) or_break jbody)))) || jt((jx(jm_equals_1(GDInstruction__uget_type(this), jr_str("Tween::AddObjectPositionTween"))) or_break jbody)))) || jt((jx(jm_equals_1(GDInstruction__uget_type(this), jr_str("Tween::AddObjectPositionXTween"))) or_break jbody)))) || jt((jx(jm_equals_1(GDInstruction__uget_type(this), jr_str("Tween::AddObjectPositionYTween"))) or_break jbody)))) || jt((jx(jm_equals_1(GDInstruction__uget_type(this), jr_str("Tween::TweenBehavior::AddObjectPositionXTween2"))) or_break jbody)))) || jt((jx(jm_equals_1(GDInstruction__uget_type(this), jr_str("Tween::TweenBehavior::AddObjectPositionYTween2"))) or_break jbody)))) || jt((jx(jm_equals_1(GDInstruction__uget_type(this), jr_str("Tween::TweenBehavior::AddObjectScaleTween2"))) or_break jbody)))) || jt((jx(jm_equals_1(GDInstruction__uget_type(this), jr_str("SetCenter"))) or_break jbody)))) || jt((jx(jm_equals_1(GDInstruction__uget_type(this), jr_str("SetCenterX"))) or_break jbody)))) || jt((jx(jm_equals_1(GDInstruction__uget_type(this), jr_str("SetCenterY"))) or_break jbody)))) || jt((jx(jm_equals_1(GDInstruction__uget_type(this), jr_str("FlippableCapability::FlippableBehavior::FlipY"))) or_break jbody)))) || jt((jx(jm_equals_1(GDInstruction__uget_type(this), jr_str("FlippableCapability::FlippableBehavior::FlipX"))) or_break jbody)))) || jt((jx(jm_equals_1(GDInstruction__uget_type(this), jr_str("SpriteMultitouchJoystick::SpriteMultitouchJoystick::TeleportAndPress"))) or_break jbody)))) || jt((jx(jm_equals_1(GDInstruction__uget_type(this), jr_str("SpriteMultitouchJoystick::SpriteMultitouchJoystick::ActivateControl"))) or_break jbody)))) || jt((jx(jm_equals_1(GDInstruction__uget_type(this), jr_str("ActivateBehavior"))) or_break jbody)))) || jt((jx(jm_startsWith_1(GDInstruction__uget_type(this), jr_str("TopDownMovementBehavior::Simulate"))) or_break jbody)))) || jt((jx(jm_equals_1(GDInstruction__uget_type(this), jr_str("AdvancedJump::HorizontalDash::SimulateDashKey"))) or_break jbody)))) || jt((jx(jm_equals_1(GDInstruction__uget_type(this), jr_str("AdvancedJump::DiveDash::SimulateDiveKey"))) or_break jbody)))) || jt((jx(jm_startsWith_1(GDInstruction__uget_type(this), jr_str("HedgehogPlatformer::HedgehogCharacter::Simulate"))) or_break jbody)))) || jt((jx(jm_equals_1(GDInstruction__uget_type(this), jr_str("HedgehogPlatformer::HedgehogCharacterRolling::SimulateSpindashOrJumpKey"))) or_break jbody)))) || jt((jx(jm_equals_1(GDInstruction__uget_type(this), jr_str("PlatformBehavior::SimulateLeftKey"))) or_break jbody)))) || jt((jx(jm_equals_1(GDInstruction__uget_type(this), jr_str("PlatformBehavior::SimulateRightKey"))) or_break jbody)))) || jt((jx(jm_equals_1(GDInstruction__uget_type(this), jr_str("PlatformBehavior::SimulateJumpKey"))) or_break jbody)))) || jt((jx(jm_equals_1(GDInstruction__uget_type(this), jr_str("PlatformBehavior::SimulateUpKey"))) or_break jbody)))) || jt((jx(jm_equals_1(GDInstruction__uget_type(this), jr_str("PlatformBehavior::SimulateDownKey"))) or_break jbody)))) || jt((jx(jm_equals_1(GDInstruction__uget_type(this), jr_str("PlatformBehavior::SimulateLadderKey"))) or_break jbody)))) || jt((jx(jm_equals_1(GDInstruction__uget_type(this), jr_str("TextContainerCapability::TextContainerBehavior::SetValue"))) or_break jbody)))) || jt((jx(jm_equals_1(GDInstruction__uget_type(this), jr_str("TextInput::TextInputObject::SetText"))) or_break jbody)))) || jt((jx(jm_equals_1(GDInstruction__uget_type(this), jr_str("TextInput::TextInputObject::Focus"))) or_break jbody)))) || jt((jx(jm_equals_1(GDInstruction__uget_type(this), jr_str("TextObject::String"))) or_break jbody)))) || jt((jx(jm_equals_1(GDInstruction__uget_type(this), jr_str("EnableEffect"))) or_break jbody)))) || jt((jx(jm_equals_1(GDInstruction__uget_type(this), jr_str("SetEffectStringParameter"))) or_break jbody)))) || jt((jx(jm_equals_1(GDInstruction__uget_type(this), jr_str("SetEffectDoubleParameter"))) or_break jbody)))) || jt((jx(jm_equals_1(GDInstruction__uget_type(this), jr_str("SnapToGrid::SnapObjectToVirtualGrid"))) or_break jbody)))) || jt((jx(jm_equals_1(GDInstruction__uget_type(this), jr_str("SetStringObjectVariable"))) or_break jbody)))) || jt((jx(jm_equals_1(GDInstruction__uget_type(this), jr_str("SetBooleanObjectVariable"))) or_break jbody)))) || jt((jx(jm_equals_1(GDInstruction__uget_type(this), jr_str("SetObjectVariableAsBoolean"))) or_break jbody)))) || jt((jx(jm_equals_1(GDInstruction__uget_type(this), jr_str("Sticker::Sticker::Stick"))) or_break jbody)))) || jt((jx(jm_equals_1(GDInstruction__uget_type(this), jr_str("ToggleObjectVariableAsBoolean"))) or_break jbody)))) || jt((jx(jm_equals_1(GDInstruction__uget_type(this), jr_str("PushStringToObjectVariable"))) or_break jbody)))) || jt((jx(jm_equals_1(GDInstruction__uget_type(this), jr_str("PushNumberToObjectVariable"))) or_break jbody)))) || jt((jx(jm_equals_1(GDInstruction__uget_type(this), jr_str("ObjectVariableRemoveAt"))) or_break jbody)))) || jt((jx(jm_equals_1(GDInstruction__uget_type(this), jr_str("PlatformBehavior::SetCanJump"))) or_break jbody)))) || jt((jx(jm_equals_1(GDInstruction__uget_type(this), jr_str("PlatformBehavior::JumpSpeed"))) or_break jbody)))) || jt((jx(jm_equals_1(GDInstruction__uget_type(this), jr_str("PlatformBehavior::SimulateControl"))) or_break jbody)))) || jt((jx(jm_equals_1(GDInstruction__uget_type(this), jr_str("PlatformBehavior::JumpSustainTime"))) or_break jbody)))) || jt((jx(jm_equals_1(GDInstruction__uget_type(this), jr_str("PlatformBehavior::Gravity"))) or_break jbody)))) || jt((jx(jm_equals_1(GDInstruction__uget_type(this), jr_str("PlatformBehavior::MaxFallingSpeed"))) or_break jbody)))) || jt((jx(jm_equals_1(GDInstruction__uget_type(this), jr_str("PlatformerTrajectory::PlatformerEvaluator::SetJumpHeight"))) or_break jbody)))) || jt((jx(jm_equals_1(GDInstruction__uget_type(this), jr_str("PlatformerTrajectory::PlatformerEvaluator::DrawJump"))) or_break jbody)))) || jt((jx(jm_equals_1(GDInstruction__uget_type(this), jr_str("SetX"))) or_break jbody)))) || jt((jx(jm_equals_1(GDInstruction__uget_type(this), jr_str("SetY"))) or_break jbody)))) || jt((jx(jm_equals_1(GDInstruction__uget_type(this), jr_str("Show"))) or_break jbody)))) || jt((jx(jm_equals_1(GDInstruction__uget_type(this), jr_str("Hide"))) or_break jbody)))) || jt((jx(jm_equals_1(GDInstruction__uget_type(this), jr_str("BehaviorRemapper::RemapForPlatformer::SetCustom"))) or_break jbody)))) || jt((jx(jm_equals_1(GDInstruction__uget_type(this), jr_str("PauseAnimation"))) or_break jbody)))) || jt((jx(jm_equals_1(GDInstruction__uget_type(this), jr_str("PlayAnimation"))) or_break jbody)))) || jt((jx(jm_equals_1(GDInstruction__uget_type(this), jr_str("AnimatableCapability::AnimatableBehavior::PauseAnimation"))) or_break jbody)))) || jt((jx(jm_equals_1(GDInstruction__uget_type(this), jr_str("AnimatableCapability::AnimatableBehavior::PlayAnimation"))) or_break jbody)))) || jt((jx(jm_equals_1(GDInstruction__uget_type(this), jr_str("BBText::SetWrappingWidth"))) or_break jbody)))) || jt((jx(jm_equals_1(GDInstruction__uget_type(this), jr_str("BBText::SetColor"))) or_break jbody)))) || jt((jx(jm_equals_1(GDInstruction__uget_type(this), jr_str("TextObject::Text::SetFontSize"))) or_break jbody)))) || jt((jx(jm_equals_1(GDInstruction__uget_type(this), jr_str("TextObject::Scale"))) or_break jbody)))) || jt((jx(jm_equals_1(GDInstruction__uget_type(this), jr_str("TextObject::WrappingWidth"))) or_break jbody)))) || jt((jx(jm_equals_1(GDInstruction__uget_type(this), jr_str("ResourceBar::ResourceBar::SetValue"))) or_break jbody)))) || jt((jx(jm_equals_1(GDInstruction__uget_type(this), jr_str("PanelSpriteContinuousBar::PanelSpriteContinuousBar::SetValue"))) or_break jbody)))) || jt((jx(jm_equals_1(GDInstruction__uget_type(this), jr_str("PanelSpriteContinuousBar::PanelSpriteContinuousBar::SetMaxValue"))) or_break jbody)))) || jt((jx(jm_equals_1(GDInstruction__uget_type(this), jr_str("Tween::StopTween"))) or_break jbody)))) || jt((jx(jm_equals_1(GDInstruction__uget_type(this), jr_str("Tween::TweenBehavior::AddObjectVariableTween3"))) or_break jbody)))) || jt((jx(jm_equals_1(GDInstruction__uget_type(this), jr_str("Tween::TweenBehavior::AddObjectOpacityTween3"))) or_break jbody)))) || jt((jb(jt((jx(jm_startsWith_1(GDInstruction__uget_type(this), jr_str("AbilityBar::AbilityBar::"))) or_break jbody)) && jt(jnot((jx(jm_endsWith_1(GDInstruction__uget_type(this), jr_str("::WasTriggered"))) or_break jbody)))))))) || jt((jx(jm_equals_1(GDInstruction__uget_type(this), jr_str("ScoreCounter::ScoreCounter::SetScore"))) or_break jbody)))) || jt((jx(jm_equals_1(GDInstruction__uget_type(this), jr_str("PanelSpriteButton::PanelSpriteButton::SetLabelText"))) or_break jbody)))) || jt((jx(jm_equals_1(GDInstruction__uget_type(this), jr_str("PanelSpriteButton::PanelSpriteButton::SetOpacity"))) or_break jbody)))) || jt((jx(jm_equals_1(GDInstruction__uget_type(this), jr_str("PanelSpriteButton::PanelSpriteButton::Activate"))) or_break jbody)))) || jt((jx(jm_equals_1(GDInstruction__uget_type(this), jr_str("TopDownMovementBehavior::MaxSpeed"))) or_break jbody)))) || jt((jx(jm_equals_1(GDInstruction__uget_type(this), jr_str("TopDownMovementBehavior::Deceleration"))) or_break jbody)))) || jt((jx(jm_startsWith_1(GDInstruction__uget_type(this), jr_str("TileMap::Set"))) or_break jbody)))) || jt((jx(jm_equals_1(GDInstruction__uget_type(this), jr_str("TopDownMovementBehavior::IgnoreDefaultControls"))) or_break jbody)))) || jt((jx(jm_equals_1(GDInstruction__uget_type(this), jr_str("ChangeLayer"))) or_break jbody)))) || jt((jx(jm_equals_1(GDInstruction__uget_type(this), jr_str("ChangeScaleWidth"))) or_break jbody)))) || jt((jx(jm_equals_1(GDInstruction__uget_type(this), jr_str("ChangeScaleHeight"))) or_break jbody)))) || jt((jx(jm_equals_1(GDInstruction__uget_type(this), jr_str("SetXY"))) or_break jbody)))) || jt((jx(jm_equals_1(GDInstruction__uget_type(this), jr_str("MettreXY"))) or_break jbody)))) || jt((jx(jm_equals_1(GDInstruction__uget_type(this), jr_str("MettreX"))) or_break jbody)))) || jt((jx(jm_equals_1(GDInstruction__uget_type(this), jr_str("MettreY"))) or_break jbody)))) || jt((jx(jm_equals_1(GDInstruction__uget_type(this), jr_str("Health::Health::Hit"))) or_break jbody)))) || jt((jx(jm_equals_1(GDInstruction__uget_type(this), jr_str("Health::Health::SetHealth"))) or_break jbody)))) || jt((jx(jm_equals_1(GDInstruction__uget_type(this), jr_str("MagneticEffect::MagneticEffect::Attraction"))) or_break jbody)))) || jt((jx(jm_equals_1(GDInstruction__uget_type(this), jr_str("MagneticEffect::MagneticEffect::StopAttraction"))) or_break jbody)))) || jt((jb(jt((jx(jm_startsWith_1(GDInstruction__uget_type(this), jr_str("RectangleMovement::RectangleMovement::"))) or_break jbody)) && jt(jnot((jx(jm_contains_1(GDInstruction__uget_type(this), jr_str("::Is"))) or_break jbody)))))))) || jt((jx(jm_equals_1(GDInstruction__uget_type(this), jr_str("CurvedMovement::SpeedPathMovement::SetPath"))) or_break jbody)))) || jt((jx(jm_equals_1(GDInstruction__uget_type(this), jr_str("CurvedMovement::SpeedPathMovement::SetPositionOnPath"))) or_break jbody)))) || jt((jx(jm_equals_1(GDInstruction__uget_type(this), jr_str("CurvedMovement::SpeedPathMovement::AccelarateAt"))) or_break jbody)))) || jt((jx(jm_equals_1(GDInstruction__uget_type(this), jr_str("AddForceVers"))) or_break jbody)))) || jt((jx(jm_equals_1(GDInstruction__uget_type(this), jr_str("AddForceTowardObject"))) or_break jbody)))) || jt((jx(jm_equals_1(GDInstruction__uget_type(this), jr_str("PutAroundPosition"))) or_break jbody)))) || jt((jx(jm_equals_1(GDInstruction__uget_type(this), jr_str("PutAroundObject"))) or_break jbody)))) || jt((jx(jm_equals_1(GDInstruction__uget_type(this), jr_str("AddForceAL"))) or_break jbody)))) || jt((jx(jm_equals_1(GDInstruction__uget_type(this), jr_str("AddForceXY"))) or_break jbody)))) || jt((jx(jm_equals_1(GDInstruction__uget_type(this), jr_str("ChangeScale"))) or_break jbody)))) || jt((jx(jm_equals_1(GDInstruction__uget_type(this), jr_str("ChangePlan"))) or_break jbody)))) || jt((jx(jm_equals_1(GDInstruction__uget_type(this), jr_str("SetZOrder"))) or_break jbody)))) || jt((jx(jm_equals_1(GDInstruction__uget_type(this), jr_str("AnimatableCapability::AnimatableBehavior::SetSpeedScale"))) or_break jbody)))) || jt((jx(jm_equals_1(GDInstruction__uget_type(this), jr_str("SpineObject::SpineObject::SetAnimation"))) or_break jbody)))) || jt((jx(jm_equals_1(GDInstruction__uget_type(this), jr_str("ChangeAnimationSpeedScale"))) or_break jbody)))) || jt((jx(jm_equals_1(GDInstruction__uget_type(this), jr_str("PlatformBehavior::MaxSpeed"))) or_break jbody)))) || jt((jx(jm_equals_1(GDInstruction__uget_type(this), jr_str("FlipX"))) or_break jbody)))) || jt((jx(jm_equals_1(GDInstruction__uget_type(this), jr_str("AnimatableCapability::AnimatableBehavior::SetName"))) or_break jbody)))) || jt((jx(jm_startsWith_1(GDInstruction__uget_type(this), jr_str("Bounce::Bounce::BounceOff"))) or_break jbody)))) || jt((jx(jm_equals_1(GDInstruction__uget_type(this), jr_str("SpriteToggleSwitch::SpriteToggleSwitch::SetChecked"))) or_break jbody)))) || jt((jx(jm_equals_1(GDInstruction__uget_type(this), jr_str("DraggablePhysics::DraggablePhysics::SetMaxForce"))) or_break jbody)))) || jt((jx(jm_equals_1(GDInstruction__uget_type(this), jr_str("DraggablePhysics::DraggablePhysics::SetMouseButton"))) or_break jbody)))) || jt((jx(jm_equals_1(GDInstruction__uget_type(this), jr_str("DraggablePhysics::DraggablePhysics::SetFrequency"))) or_break jbody)))) || jt((jx(jm_equals_1(GDInstruction__uget_type(this), jr_str("DraggablePhysics::DraggablePhysics::SetDamping"))) or_break jbody)))) || jt((jx(jm_equals_1(GDInstruction__uget_type(this), jr_str("DraggablePhysics::DraggablePhysics::ReleaseDrag"))) or_break jbody)))) || jt((jx(jm_equals_1(GDInstruction__uget_type(this), jr_str("PanelSpriteSlider::PanelSpriteSlider::SetValue"))) or_break jbody)))) || jt((jx(jm_equals_1(GDInstruction__uget_type(this), jr_str("PanelSpriteSlider::PanelSpriteSlider::Activate"))) or_break jbody)))) || jt((jx(jm_equals_1(GDInstruction__uget_type(this), jr_str("ScalableCapability::ScalableBehavior::SetX"))) or_break jbody)))) || jt((jx(jm_equals_1(GDInstruction__uget_type(this), jr_str("ScalableCapability::ScalableBehavior::SetY"))) or_break jbody)))) || jt((jx(jm_equals_1(GDInstruction__uget_type(this), jr_str("ResizableCapability::ResizableBehavior::SetWidth"))) or_break jbody)))) || jt((jx(jm_equals_1(GDInstruction__uget_type(this), jr_str("ResizableCapability::ResizableBehavior::SetHeight"))) or_break jbody)))) || jt((jx(jm_equals_1(GDInstruction__uget_type(this), jr_str("FaceForward::FaceForward::SetRotationSpeed"))) or_break jbody)))) || jt((jx(jm_equals_1(GDInstruction__uget_type(this), jr_str("Checkbox::Checkbox::SetChecked"))) or_break jbody)))) || jt((jx(jm_equals_1(GDInstruction__uget_type(this), jr_str("DraggableSliderControl::DraggableSliderControl::SetValue"))) or_break jbody)))) || jt((jx(jm_equals_1(GDInstruction__uget_type(this), jr_str("DraggableSliderControl::DraggableSliderControl::SetValueMax"))) or_break jbody)))) || jt((jx(jm_equals_1(GDInstruction__uget_type(this), jr_str("BitmapText::SetTint"))) or_break jbody)))) || jt((jx(jm_equals_1(GDInstruction__uget_type(this), jr_str("BitmapText::BitmapTextObject::SetText"))) or_break jbody)))) || jt((jx(jm_equals_1(GDInstruction__uget_type(this), jr_str("BitmapText::BitmapTextObject::SetOpacity"))) or_break jbody)))) || jt((jx(jm_equals_1(GDInstruction__uget_type(this), jr_str("ScalableCapability::ScalableBehavior::SetValue"))) or_break jbody)))) || jt((jx(jm_equals_1(GDInstruction__uget_type(this), jr_str("ChangeColor"))) or_break jbody)))) || jt((jx(jm_equals_1(GDInstruction__uget_type(this), jr_str("Opacity"))) or_break jbody)))) || jt((jx(jm_equals_1(GDInstruction__uget_type(this), jr_str("Rotate"))) or_break jbody)))) || jt((jx(jm_equals_1(GDInstruction__uget_type(this), jr_str("RotateTowardPosition"))) or_break jbody)))) || jt((jx(jm_equals_1(GDInstruction__uget_type(this), jr_str("TourneVersPos"))) or_break jbody)))) || jt((jx(jm_equals_1(GDInstruction__uget_type(this), jr_str("TourneVers"))) or_break jbody)))) || jt((jx(jm_equals_1(GDInstruction__uget_type(this), jr_str("MultitouchJoystick::MultitouchJoystick::ActivateJoystick"))) or_break jbody)))) || jt((jx(jm_equals_1(GDInstruction__uget_type(this), jr_str("RotateTowardAngle"))) or_break jbody)))) || jt((jx(jm_equals_1(GDInstruction__uget_type(this), jr_str("TiledUnitsBar::TiledUnitsBar::SetValue"))) or_break jbody)))) || jt((jx(jm_equals_1(GDInstruction__uget_type(this), jr_str("TiledSpriteObject::Width"))) or_break jbody)))) || jt((jx(jm_equals_1(GDInstruction__uget_type(this), jr_str("TiledSpriteObject::SetOpacity"))) or_break jbody)))) || jt((jx(jm_equals_1(GDInstruction__uget_type(this), jr_str("TiledSpriteObject::XOffset"))) or_break jbody)))) || jt((jx(jm_equals_1(GDInstruction__uget_type(this), jr_str("TiledSpriteObject::YOffset"))) or_break jbody)))) || jt((jx(jm_equals_1(GDInstruction__uget_type(this), jr_str("SeparateFromObjects"))) or_break jbody)))) || jt((jx(jm_equals_1(GDInstruction__uget_type(this), jr_str("AddForceTowardPosition"))) or_break jbody)))) || jt((jx(jm_equals_1(GDInstruction__uget_type(this), jr_str("PathfindingBehavior::MaxSpeed"))) or_break jbody)))) || jt((jx(jm_equals_1(GDInstruction__uget_type(this), jr_str("PathfindingBehavior::SetDestination"))) or_break jbody)))) || jt((jx(jm_equals_1(GDInstruction__uget_type(this), jr_str("NavMeshPathfinding::MoveTo"))) or_break jbody)))) || jt((jx(jm_equals_1(GDInstruction__uget_type(this), jr_str("CharacterMovement::ChooseAnimationDirection"))) or_break jbody)))) || jt((jx(jm_equals_1(GDInstruction__uget_type(this), jr_str("DrawPathfinding::DrawPathfinding::DrawPathfinding"))) or_break jbody)))) || jt((jx(jm_equals_1(GDInstruction__uget_type(this), jr_str("SetAngle"))) or_break jbody)))) || jt((jx(jm_equals_1(GDInstruction__uget_type(this), jr_str("ChangeDirection"))) or_break jbody)))) || jt((jx(jm_equals_1(GDInstruction__uget_type(this), jr_str("Arreter"))) or_break jbody)))) || jt((jx(jm_equals_1(GDInstruction__uget_type(this), jr_str("ClearForces"))) or_break jbody)))) || jt((jx(jm_equals_1(GDInstruction__uget_type(this), jr_str("ChangeSprite"))) or_break jbody)))) || jt((jx(jm_equals_1(GDInstruction__uget_type(this), jr_str("ChangeAnimation"))) or_break jbody)))) || jt((jx(jm_equals_1(GDInstruction__uget_type(this), jr_str("SetAnimationName"))) or_break jbody)))) || jt(jm_equals_1(GDInstruction__uget_type(this), jr_str("AnimatableCapability::AnimatableBehavior::SetIndex"))));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_end: i64 = jm_size_0(GDInstruction__uget_selection(this));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if true {
            GDInstruction__uset_selected(this, 0); jr_tpop(jfm);
            jfirst_132 := true;
            for {
                if !jfirst_132 {
                    GDInstruction__uset_selected(this, ji(GDInstruction__uget_selected(this) + 1)); jr_tpop(jfm);
                }
                jfirst_132 = false;
                if !jr_tv(jt(jb(GDInstruction__uget_selected(this) < l_end)), jfm) { break; }
            l_layer: i64 = jr_own(jm_get_1(GDInstruction__uget_selection(this), GDInstruction__uget_selected(this))); defer jr_ldrop(&l_layer);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            if jr_tv(jt(l_action), jfm) {
                if jr_tv(jt(jb(jt(jnot((jx(jm_isEmpty_0(GDInstruction__uget_buttonFilter(this))) or_break jbody))) && jt(jb(GDInstruction__uget_buttonInverted(this) == (jx(jm_buttonMatches_2(this, l_layer, GDInstruction__uget_buttonFilter(this))) or_break jbody))))), jfm) {
                    { continue; }
                }
                if jr_tv(jt(jb(jt(jb(jt((jx(jm_matchesNumbers_1(this, (jx(jgetf_gdObject(l_layer)) or_break jbody))) or_break jbody)) && jt((jx(jm_matchesStrings_1(this, (jx(jgetf_gdObject(l_layer)) or_break jbody))) or_break jbody)))) && jt((jx(jm_matchesCaptions_1(this, l_layer)) or_break jbody)))), jfm) {
                    jm_change_1(this, l_layer);
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                }
            } else if jr_tv(jt(jb(jt(GDInstruction__uget_pointerFilter(this)) && jt(jnot((jx(jm_overPointer_3(GDInstruction__uget_state(this), l_layer, (jx(jm_MouseX_0(GDInstruction__uget_util(this))) or_break jbody), (jx(jm_MouseY_0(GDInstruction__uget_util(this))) or_break jbody))) or_break jbody))))), jfm) {
                { continue; }
            } else if jr_tv(jt(jb(GDInstruction__uget_inverted(this) != (jx(jm_test_1(this, l_layer)) or_break jbody))), jfm) {
                jm_pick_2(this, l_picked, l_layer);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                { return 1; }
            }
            }
        }
        { return jr_tv(l_action, jfm); }
    }
    return 0;
}
GDInstruction__m_test_1 :: proc(this: i64, p_layer: i64) -> i64 {
    l_layer: i64 = p_layer;
    jfm := jr_enter();
    jbody: {
        if jr_tv(jt((jx(jm_equals_1(jr_str("GamepadTester::GamepadTester::PlayerId"), GDInstruction__uget_type(this))) or_break jbody)), jfm) {
            { return jr_tv(jb(jt(jb(jr_alen(jgetf_gamepadTester(l_layer)) > 0)) && jt(jm_matches_2(this, (jx(jl2d(jgetf_player(jr_aget(jgetf_gamepadTester(l_layer), 0)))) or_break jbody), 1))), jfm); }
        }
        if jr_tv(jt((jx(jm_equals_1(jr_str("ResizableCapability::ResizableBehavior::Width"), GDInstruction__uget_type(this))) or_break jbody)), jfm) {
            { return jr_tv(jm_matches_2(this, jl2d(((jx(jgetf_width(jgetf_gdObject(l_layer))) or_break jbody) if jt(jb((jx(jgetf_strokeSurface(l_layer)) or_break jbody) == GDStrokeSurface__sget_EMPTY())) else (jx(jm_width_0((jx(jgetf_strokeSurface(l_layer)) or_break jbody))) or_break jbody))), 2), jfm); }
        }
        if jr_tv(jt((jx(jm_equals_1(jr_str("ResizableCapability::ResizableBehavior::Height"), GDInstruction__uget_type(this))) or_break jbody)), jfm) {
            { return jr_tv(jm_matches_2(this, jl2d(((jx(jgetf_height(jgetf_gdObject(l_layer))) or_break jbody) if jt(jb((jx(jgetf_strokeSurface(l_layer)) or_break jbody) == GDStrokeSurface__sget_EMPTY())) else (jx(jm_height_0((jx(jgetf_strokeSurface(l_layer)) or_break jbody))) or_break jbody))), 2), jfm); }
        }
        if jr_tv(jt((jx(jm_startsWith_1(GDInstruction__uget_type(this), jr_str("PathPainter::PathPainter::"))) or_break jbody)), jfm) {
            if jr_tv(jt(jnot((jx(jm_containsKey_1((jx(jgetf_fieldPaths(GDInstruction__uget_state(this))) or_break jbody), l_layer)) or_break jbody))), jfm) {
                { return 0; }
            }
            l_path: i64 = jr_own(jm_get_1((jx(jgetf_fieldPaths(GDInstruction__uget_state(this))) or_break jbody), l_layer)); defer jr_ldrop(&l_path);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            l_x: i64 = jm_number_1(this, jr_str("CursorX()"));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            l_y: i64 = jm_number_1(this, jr_str("CursorY()"));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            if jr_tv(jt((jx(jm_step_4(l_path, (jx(jm_frameIndex_0(GDInstruction__uget_state(this))) or_break jbody), (jx(jm_pointerDown_1(GDInstruction__uget_state(this), jr_str("Left"))) or_break jbody), l_x, l_y)) or_break jbody)), jfm) {
                jm_display_3(l_path, l_layer, l_x, l_y);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
            }
            if jr_tv(jt((jx(jm_endsWith_1(GDInstruction__uget_type(this), jr_str("::HasIntersectionWithBall"))) or_break jbody)), jfm) {
                l_fields: i64 = jr_own(ArrayList__new_0()); defer jr_ldrop(&l_fields);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                jm_collect_2(this, (jx(jm_p_1(this, 2)) or_break jbody), l_fields);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                if true {
                    jiterable_133 := jr_own(l_fields); defer jr_ldrop(&jiterable_133); jr_tpop(jfm);
                    jiterator_133 := jr_own(jm_iterator_0(jiterable_133)); defer jr_ldrop(&jiterator_133); jr_tpop(jfm);
                    for jexc == 0 && jr_tv(jm_hasNext_0(jiterator_133), jfm) != 0 {
                        l_field: i64 = jr_own(jm_next_0(jiterator_133)); defer jr_ldrop(&l_field); jr_tpop(jfm);
                        if jexc != 0 { break; }
                    if jr_tv(jt(jb(jt(jnot((jx(jm_isDestroyed_0(l_field)) or_break jbody))) && jt((jx(jm_intersects_3(l_path, (jx(jgetf_field(l_field)) or_break jbody), l_x, l_y)) or_break jbody)))), jfm) {
                        { return 1; }
                    }
                    }
                }
                if jexc != 0 { return 0; }
                { return 0; }
            }
            { return jr_tv(jm_condition_1(l_path, GDInstruction__uget_type(this)), jfm); }
        }
        l_anyType: i64 = jr_own(jgetf_gdObject(l_layer)); defer jr_ldrop(&l_anyType);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if jr_tv(jt((jx(jm_startsWith_1(GDInstruction__uget_type(this), jr_str("PlayingCard::PlayingCard::Check"))) or_break jbody)), jfm) {
            { return jr_tv(jm_checkCard_4(this, l_layer, GDInstruction__uget_type(this), (jx(jm_p_1(this, 1)) or_break jbody), (jx(jm_p_1(this, 2)) or_break jbody)), jfm); }
        }
        if jr_tv(jt((jx(jm_equals_1(jr_str("ObjectStack::ObjectStack::CheckHeight"), GDInstruction__uget_type(this))) or_break jbody)), jfm) {
            { return jr_tv(jb(jf((jx(jl2d(jm_size_0((jx(jm_stack_1(GDInstruction__uget_state(this), l_layer)) or_break jbody)))) or_break jbody)) == jf(jm_n_1(this, 2))), jfm); }
        }
        if jr_tv(jt((jx(jm_equals_1(jr_str("MarchingSquares::MarchingSquaresBehavior::ContainsPoint"), GDInstruction__uget_type(this))) or_break jbody)), jfm) {
            { return jr_tv(jm_contains_2((jx(jgetf_field(l_layer)) or_break jbody), (jx(jm_n_1(this, 2)) or_break jbody), (jx(jm_n_1(this, 3)) or_break jbody)), jfm); }
        }
        if jr_tv(jt((jx(jm_equals_1(jr_str("MarchingSquares::MarchingSquaresBehavior::CheckFieldValue"), GDInstruction__uget_type(this))) or_break jbody)), jfm) {
            { return jr_tv(jb(jf((jx(jm_valueAt_2((jx(jgetf_field(l_layer)) or_break jbody), (jx(jm_n_1(this, 2)) or_break jbody), (jx(jm_n_1(this, 3)) or_break jbody))) or_break jbody)) > jf(jm_n_1(this, 4))), jfm); }
        }
        if jr_tv(jt((jx(jm_equals_1(jr_str("MarchingSquares::MarchingSquaresBehavior::CheckFillOutside"), GDInstruction__uget_type(this))) or_break jbody)), jfm) {
            { return jr_tv(jb((jx(jm_fillOutside_0((jx(jgetf_field(l_layer)) or_break jbody))) or_break jbody) == jm_copySetting_1(this, 2)), jfm); }
        }
        if jr_tv(jt((jx(jm_equals_1(jr_str("ToggleSwitch::ToggleSwitch::IsChecked"), GDInstruction__uget_type(this))) or_break jbody)), jfm) {
            { return jr_tv(jm_checked_0((jx(jm_control_0(l_layer)) or_break jbody)), jfm); }
        }
        if jr_tv(jt((jx(jm_equals_1(jr_str("SpriteToggleSwitch::SpriteToggleSwitch::HasJustBeenToggled"), GDInstruction__uget_type(this))) or_break jbody)), jfm) {
            { return jr_tv(jm_justSwitched_2(GDInstruction__uget_state(this), l_layer, (jx(jm_checked_1(GDInstruction__uget_state(this), l_layer)) or_break jbody)), jfm); }
        }
        if jr_tv(jt((jx(jm_equals_1(jr_str("PanelSpriteButton::PanelSpriteButton::IsActivated"), GDInstruction__uget_type(this))) or_break jbody)), jfm) {
            { return jr_tv(jm_enabled_2(GDInstruction__uget_state(this), l_layer, jr_str("ButtonFSM")), jfm); }
        }
        if jr_tv(jt(jb(jt((jb(jt((jx(jm_startsWith_1(GDInstruction__uget_type(this), jr_str("ButtonStates::ButtonFSM::"))) or_break jbody)) || jt((jx(jm_startsWith_1(GDInstruction__uget_type(this), jr_str("PanelSpriteButton::PanelSpriteButton::"))) or_break jbody))))) && jt((jb(jt(jb(jt(jb(jt(jb(jt((jx(jm_endsWith_1(GDInstruction__uget_type(this), jr_str("::IsIdle"))) or_break jbody)) || jt((jx(jm_endsWith_1(GDInstruction__uget_type(this), jr_str("::IsClicked"))) or_break jbody)))) || jt((jx(jm_endsWith_1(GDInstruction__uget_type(this), jr_str("::IsPressed"))) or_break jbody)))) || jt((jx(jm_endsWith_1(GDInstruction__uget_type(this), jr_str("::IsPressedOutside"))) or_break jbody)))) || jt((jx(jm_endsWith_1(GDInstruction__uget_type(this), jr_str("::IsHovered"))) or_break jbody))))))), jfm) {
            l_buttonBehavior: i64 = jr_own((jr_str("ButtonFSM") if jt((jx(jm_startsWith_1(GDInstruction__uget_type(this), jr_str("PanelSpriteButton::"))) or_break jbody)) else jm_p_1(this, 1))); defer jr_ldrop(&l_buttonBehavior);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            { return jr_tv(jb(jt((jx(jm_enabled_2(GDInstruction__uget_state(this), l_layer, l_buttonBehavior)) or_break jbody)) && jt(jm_buttonMatches_2(this, l_layer, GDInstruction__uget_type(this)))), jfm); }
        }
        if jr_tv(jt((jx(jm_equals_1(GDInstruction__uget_type(this), jr_str("ObjectSpawner::ObjectSpawner::ObjectWasJustSpawned"))) or_break jbody)), jfm) {
            { return jr_tv(jgetf_spawned(jm_spawner_1(GDInstruction__uget_state(this), l_layer)), jfm); }
        }
        if jr_tv(jt((jx(jm_equals_1(jr_str("SpriteToggleSwitch::SpriteToggleSwitch::IsChecked"), GDInstruction__uget_type(this))) or_break jbody)), jfm) {
            { return jr_tv(jm_checked_1(GDInstruction__uget_state(this), l_layer), jfm); }
        }
        if jr_tv(jt((jx(jm_equals_1(jr_str("SpriteToggleSwitch::SpriteToggleSwitch::HasJustBeenChecked"), GDInstruction__uget_type(this))) or_break jbody)), jfm) {
            { return jr_tv(jm_justSwitched_2(GDInstruction__uget_state(this), l_layer, 1), jfm); }
        }
        if jr_tv(jt((jx(jm_equals_1(jr_str("SpriteToggleSwitch::SpriteToggleSwitch::HasJustBeenUnchecked"), GDInstruction__uget_type(this))) or_break jbody)), jfm) {
            { return jr_tv(jm_justSwitched_2(GDInstruction__uget_state(this), l_layer, 0), jfm); }
        }
        if jr_tv(jt((jx(jm_equals_1(jr_str("SpriteToggleSwitch::SpriteToggleSwitch::IsHovered"), GDInstruction__uget_type(this))) or_break jbody)), jfm) {
            { return jr_tv(jb(jt((jx(jm_isVisible_0(l_layer)) or_break jbody)) && jt(jm_hovered_3(GDInstruction__uget_state(this), l_layer, (jx(jm_MouseX_0(GDInstruction__uget_util(this))) or_break jbody), (jx(jm_MouseY_0(GDInstruction__uget_util(this))) or_break jbody)))), jfm); }
        }
        if jr_tv(jt((jx(jm_equals_1(jr_str("DraggablePhysics::DraggablePhysics::IsBeingDragged"), GDInstruction__uget_type(this))) or_break jbody)), jfm) {
            { return jr_tv(jm_dragging_1((jx(jm_physics_0(GDInstruction__uget_state(this))) or_break jbody), l_layer), jfm); }
        }
        if jr_tv(jt(jb(jt((jx(jm_equals_1(jr_str("MultitouchJoystick::MultitouchJoystick::IsPressed"), GDInstruction__uget_type(this))) or_break jbody)) || jt((jx(jm_equals_1(jr_str("MultitouchJoystick::MultitouchButton::IsPressed"), GDInstruction__uget_type(this))) or_break jbody)))), jfm) {
            { return jr_tv(jm_pressing_1(GDInstruction__uget_state(this), l_layer), jfm); }
        }
        if jr_tv(jt((jx(jm_equals_1(jr_str("MultitouchJoystick::MultitouchButton::IsReleased"), GDInstruction__uget_type(this))) or_break jbody)), jfm) {
            { return jr_tv(jm_clicked_1(GDInstruction__uget_state(this), l_layer), jfm); }
        }
        if jr_tv(jt((jx(jm_equals_1(jr_str("ObjectStack::ObjectStack::Height"), GDInstruction__uget_type(this))) or_break jbody)), jfm) {
            { return jr_tv(jm_matches_2(this, (jx(jl2d(jm_size_0((jx(jm_stack_1(GDInstruction__uget_state(this), l_layer)) or_break jbody)))) or_break jbody), 2), jfm); }
        }
        if jr_tv(jt((jx(jm_equals_1(jr_str("ObjectStack::ObjectStack::IsEmpty"), GDInstruction__uget_type(this))) or_break jbody)), jfm) {
            { return jr_tv(jm_isEmpty_0((jx(jm_stack_1(GDInstruction__uget_state(this), l_layer)) or_break jbody)), jfm); }
        }
        if jr_tv(jt(jb(jt(jb(jt(jb(jt((jx(jm_equals_1(jr_str("ObjectStack::Contains"), GDInstruction__uget_type(this))) or_break jbody)) || jt((jx(jm_equals_1(jr_str("ObjectStack::ContainsAt"), GDInstruction__uget_type(this))) or_break jbody)))) || jt((jx(jm_equals_1(jr_str("ObjectStack::HasOnTop"), GDInstruction__uget_type(this))) or_break jbody)))) || jt((jx(jm_equals_1(jr_str("ObjectStack::ContainsBetween"), GDInstruction__uget_type(this))) or_break jbody)))), jfm) {
            l_owners: i64 = jr_own(ArrayList__new_0()); defer jr_ldrop(&l_owners);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jm_collect_2(this, (jx(jm_p_1(this, 1)) or_break jbody), l_owners);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            if true {
                jiterable_134 := jr_own(GDInstruction__uget_context(this)); defer jr_ldrop(&jiterable_134); jr_tpop(jfm);
                jindex_134: i64 = 0;
                for jindex_134 < jr_alen(jiterable_134) {
                    l_candidate: i64 = jr_own(jr_aget(jiterable_134, jindex_134)); defer jr_ldrop(&l_candidate); jr_tpop(jfm);
                    jindex_134 += 1;
                if jr_tv(jt(jb(jt(jb(l_candidate != 0)) && jt((jx(jm_contains_1(l_owners, l_candidate)) or_break jbody)))), jfm) {
                    jm_clear_0(l_owners);
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    jm_add_1(l_owners, l_candidate);
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    { break; }
                }
                }
            }
            if jexc != 0 { return 0; }
            l_interval: i64 = jm_equals_1(GDInstruction__uget_type(this), jr_str("ObjectStack::ContainsBetween"));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            l_at: i64 = jm_equals_1(GDInstruction__uget_type(this), jr_str("ObjectStack::ContainsAt"));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            l_low: i64 = (jr_d2i(jm_n_1(this, 4)) if jt(jb(jt(l_interval) || jt(l_at))) else 0);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            l_high: i64 = (jr_d2i(jm_n_1(this, 5)) if jt(l_interval) else (l_low if jt(l_at) else Integer__sget_MAX_VALUE()));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            if true {
                jiterable_135 := jr_own(l_owners); defer jr_ldrop(&jiterable_135); jr_tpop(jfm);
                jiterator_135 := jr_own(jm_iterator_0(jiterable_135)); defer jr_ldrop(&jiterator_135); jr_tpop(jfm);
                for jexc == 0 && jr_tv(jm_hasNext_0(jiterator_135), jfm) != 0 {
                    l_owner: i64 = jr_own(jm_next_0(jiterator_135)); defer jr_ldrop(&l_owner); jr_tpop(jfm);
                    if jexc != 0 { break; }
                l_stack: i64 = jr_own(jm_stack_1(GDInstruction__uget_state(this), l_owner)); defer jr_ldrop(&l_stack);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                l_position: i64 = jm_indexOf_1(l_stack, l_layer);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                if jr_tv(jt(jb(l_position < 0)), jfm) {
                    { continue; }
                }
                if jr_tv(jt((jx(jm_equals_1(GDInstruction__uget_type(this), jr_str("ObjectStack::HasOnTop"))) or_break jbody)), jfm) {
                    if jr_tv(jt(jb(l_position == ji((jx(jm_size_0(l_stack)) or_break jbody) - 1))), jfm) {
                        { return 1; }
                    }
                } else if jr_tv(jt(jb(jt(jb(l_position >= l_low)) && jt(jb(l_position <= l_high)))), jfm) {
                    { return 1; }
                }
                }
            }
            if jexc != 0 { return 0; }
            { return 0; }
        }
        if jr_tv(jt((jx(jm_equals_1(jr_str("ThreeDFlip::ThreeDFlip::IsFlipped"), GDInstruction__uget_type(this))) or_break jbody)), jfm) {
            { return jr_tv(jm_flipped_1(GDInstruction__uget_state(this), l_layer), jfm); }
        }
        if jr_tv(jt((jx(jm_equals_1(jr_str("AdvancedJump::AdvancedJump::CanCoyoteJump"), GDInstruction__uget_type(this))) or_break jbody)), jfm) {
            { return jr_tv(jm_canCoyoteJump_1((jx(jgetf_platforms(GDInstruction__uget_state(this))) or_break jbody), l_layer), jfm); }
        }
        if jr_tv(jt((jx(jm_equals_1(jr_str("AbilityBar::AbilityBar::WasTriggered"), GDInstruction__uget_type(this))) or_break jbody)), jfm) {
            { return jr_tv(jm_triggered_1((jx(jgetf_abilities(l_layer)) or_break jbody), (jx(jm_s_1(this, 1)) or_break jbody)), jfm); }
        }
        if jr_tv(jt((jx(jm_equals_1(jr_str("ScoreCounter::ScoreCounter::Score"), GDInstruction__uget_type(this))) or_break jbody)), jfm) {
            { return jr_tv(jm_matches_2(this, (jx(jm_score_0(l_layer)) or_break jbody), 1), jfm); }
        }
        if jr_tv(jt((jx(jm_equals_1(GDInstruction__uget_type(this), jr_str("Swipe::Swipe::IsDone"))) or_break jbody)), jfm) {
            l_gesture: i64 = jr_own(jgetf_objectSwipe(GDInstruction__uget_state(this))); defer jr_ldrop(&l_gesture);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jsetf_enabled(l_gesture, 1);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            { return jr_tv(jb(jt(jb(jt(jb((jx(jgetf_endFrame(l_gesture)) or_break jbody) == (jx(jm_frameIndex_0(GDInstruction__uget_state(this))) or_break jbody))) && jt(jb(jf(jl2d(jlsub(jgetf_end(l_gesture), (jx(jgetf_start(l_gesture)) or_break jbody)))) <= jf(jd(jf(GDInstruction__uget_swipeSeconds(this)) * jf(jd(1000.0)))))))) && jt(jb(jf(jm_measure_1(l_gesture, jr_str("Length"))) >= jf(GDInstruction__uget_swipeDistance(this))))), jfm); }
        }
        if jr_tv(jt(jb(jt((jx(jm_equals_1(jr_str("DraggableSliderControl::DraggableSliderControl::IsBeingDragged"), GDInstruction__uget_type(this))) or_break jbody)) && jt((jx(jm_hasViewControl_1(GDInstruction__uget_state(this), l_layer)) or_break jbody)))), jfm) {
            { return jr_tv(jm_draggingControl_1(GDInstruction__uget_state(this), l_layer), jfm); }
        }
        if jr_tv(jt((jx(jm_startsWith_1(GDInstruction__uget_type(this), jr_str("RectangleMovement::RectangleMovement::Is"))) or_break jbody)), jfm) {
            { return jr_tv(jm_matches_1((jx(jgetf_rectanglePath(l_layer)) or_break jbody), (jx(jm_substring_1(GDInstruction__uget_type(this), ji((jx(String__m_lastIndexOfChar_1(GDInstruction__uget_type(this), 58)) or_break jbody) + 1))) or_break jbody)), jfm); }
        }
        if jr_tv(jt(jb(jt((jx(jm_startsWith_1(GDInstruction__uget_type(this), jr_str("Flash::Flash"))) or_break jbody)) && jt((jx(jm_endsWith_1(GDInstruction__uget_type(this), jr_str("::IsFlashing"))) or_break jbody)))), jfm) {
            l_kind: i64 = jr_own(jm_substring_2(GDInstruction__uget_type(this), 7, (jx(jm_lastIndexOf_1(GDInstruction__uget_type(this), jr_str("::"))) or_break jbody))); defer jr_ldrop(&l_kind);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            { return jr_tv(jm_running_0((jx(jm_flash_4(GDInstruction__uget_state(this), l_layer, (jx(jm_p_1(this, 1)) or_break jbody), l_kind, jd(0.1))) or_break jbody)), jfm); }
        }
        if jr_tv(jt((jx(jm_equals_1(GDInstruction__uget_type(this), jr_str("CurvedMovement::SpeedPathMovement::Speed"))) or_break jbody)), jfm) {
            { return jr_tv(jm_matches_2(this, (jx(jm_speed_1((jx(jgetf_curves(GDInstruction__uget_state(this))) or_break jbody), l_layer)) or_break jbody), 2), jfm); }
        }
        if jr_tv(jt((jx(jm_equals_1(GDInstruction__uget_type(this), jr_str("Player::PlayerBehavior::CanPutBomb"))) or_break jbody)), jfm) {
            { return jr_tv(jm_canPutBomb_1(this, l_layer), jfm); }
        }
        if jr_tv(jt((jx(jm_containsKey_1(GDInstruction__uget_behaviorExpressions(this), GDInstruction__uget_type(this))) or_break jbody)), jfm) {
            l_node: i64 = jr_own(jm_get_1(GDInstruction__uget_behaviorExpressions(this), GDInstruction__uget_type(this))); defer jr_ldrop(&l_node);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            l_args: i64 = jr_own(jr_newArrayR(ji(jr_alen(GDInstruction__uget_parameters(this)) + 1))); defer jr_ldrop(&l_args);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jr_aset(l_args, 1, l_layer);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jr_aset(l_args, 2, (jx(jm_p_1(this, 1)) or_break jbody));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            l_others: i64 = jr_own(ArrayList__new_0()); defer jr_ldrop(&l_others);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            if true {
                l_p: i64 = 2; jr_tpop(jfm);
                jfirst_136 := true;
                for {
                    if !jfirst_136 {
                        l_p = ji(l_p + 1); jr_tpop(jfm);
                    }
                    jfirst_136 = false;
                    if !jr_tv(jt(jb(l_p < (jx(jr_alen(GDInstruction__uget_parameters(this))) or_break jbody))), jfm) { break; }
                jm_collect_2(this, (jx(jm_p_1(this, l_p)) or_break jbody), l_others);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                jr_aset(l_args, ji(l_p + 1), ((jx(jm_s_1(this, l_p)) or_break jbody) if jt((jx(jm_isEmpty_0(l_others)) or_break jbody)) else (jx(jm_get_1(l_others, 0)) or_break jbody)));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                }
            }
            jm_processExtensionParams_4(l_node, l_args, jr_newArray(jr_alen(l_args)), jr_newArray(jr_alen(l_args)), (jx(jr_newArray(jr_alen(l_args))) or_break jbody));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            l_result: i64 = jr_own(jm_getReturnValue_0(l_node)); defer jr_ldrop(&l_result);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            if jr_tv(jt(jb(jt(jb(jisa(jclass(l_result), jcid_String))) && jt(jb((jx(jr_alen(GDInstruction__uget_parameters(this))) or_break jbody) >= 4)))), jfm) {
                { return jr_tv(GDInstructionOperands__s_compare_3((jx(jl2d(jm_compareTo_1((l_result), (jx(jm_s_1(this, 3)) or_break jbody)))) or_break jbody), (jx(jm_p_1(this, 2)) or_break jbody), jd(0.0)), jfm); }
            }
            if jr_tv(jt(jb(jt(jb(jt(jb(jisa(jclass(l_result), jcid_Number))) && jt(jb((jx(jr_alen(GDInstruction__uget_parameters(this))) or_break jbody) >= 4)))) && jt((jb(jt(jb(jt(jb(jt((jx(jm_equals_1(jr_str("="), (jx(jm_p_1(this, 2)) or_break jbody))) or_break jbody)) || jt((jx(jm_equals_1(jr_str("!="), (jx(jm_p_1(this, 2)) or_break jbody))) or_break jbody)))) || jt((jx(jm_startsWith_1((jx(jm_p_1(this, 2)) or_break jbody), jr_str("<"))) or_break jbody)))) || jt((jx(jm_startsWith_1((jx(jm_p_1(this, 2)) or_break jbody), jr_str(">"))) or_break jbody))))))), jfm) {
                { return jr_tv(jm_matches_2(this, (jx(jm_doubleValue_0((l_result))) or_break jbody), 2), jfm); }
            }
            { return jr_tv(jm_equals_1(Boolean__sget_TRUE(), l_result), jfm); }
        }
        jsw_137: {
            jswitch_137 := jr_own(GDInstruction__uget_type(this)); defer jr_ldrop(&jswitch_137); jr_tpop(jfm);
            l_stick: i64 = 0; defer jr_ldrop(&l_stick);
                    l_stickX: i64 = 0;
                    l_stickY: i64 = 0;
                    l_pushed: i64 = 0; defer jr_ldrop(&l_pushed);
                    l_distanceTargets: i64 = 0; defer jr_ldrop(&l_distanceTargets);
                    l_limit: i64 = 0;
                    l_booleanPath: i64 = 0; defer jr_ldrop(&l_booleanPath);
                    l_objectNumber: i64 = 0; defer jr_ldrop(&l_objectNumber);
                    l_value: i64 = 0; defer jr_ldrop(&l_value);
                    l_effect: i64 = 0; defer jr_ldrop(&l_effect);
                    l_colliders: i64 = 0; defer jr_ldrop(&l_colliders);
                    l_vx: i64 = 0;
                    l_vy: i64 = 0;
                    l_angle: i64 = 0;
                    jfall_137 := false;
            if jfall_137 || jr_seq(jswitch_137, jr_str("Tween::Exists")) || jr_seq(jswitch_137, jr_str("Tween::HasFinished")) {
                { return jr_tv(jm_finished_2((jx(jgetf_tweens(GDInstruction__uget_state(this))) or_break jbody), l_layer, (jx(jm_s_1(this, 2)) or_break jbody)), jfm); }
            jfall_137 = true; }
            if jfall_137 || jr_seq(jswitch_137, jr_str("Tween::IsPlaying")) {
                { return jr_tv(jm_playing_2((jx(jgetf_tweens(GDInstruction__uget_state(this))) or_break jbody), l_layer, (jx(jm_s_1(this, 2)) or_break jbody)), jfm); }
            jfall_137 = true; }
            if jfall_137 || jr_seq(jswitch_137, jr_str("CompareObjectTimer")) {
                { return jr_tv(jm_matches_2(this, (jx(jm_objectSeconds_2(GDInstruction__uget_state(this), l_layer, (jx(jm_s_1(this, 1)) or_break jbody))) or_break jbody), 2), jfm); }
            jfall_137 = true; }
            if jfall_137 || jr_seq(jswitch_137, jr_str("AnimatableCapability::AnimatableBehavior::Index")) {
                { return jr_tv(jm_matches_2(this, (jx(jl2d(jgetf_animation(l_anyType))) or_break jbody), 2), jfm); }
            jfall_137 = true; }
            if jfall_137 || jr_seq(jswitch_137, jr_str("OpacityCapability::OpacityBehavior::Value")) {
                { return jr_tv(jm_matches_2(this, (jx(jgetf_opacity(l_anyType)) or_break jbody), 2), jfm); }
            jfall_137 = true; }
            if jfall_137 || jr_seq(jswitch_137, jr_str("SpriteMultitouchJoystick::SpriteMultitouchJoystick::IsDirectionPushed4Way")) || jr_seq(jswitch_137, jr_str("SpriteMultitouchJoystick::SpriteMultitouchJoystick::IsDirectionPushed8Way")) {
                if jr_tv(jt(jb(jt(jnot((jb(jisa(jclass(l_anyType), jcid_SoftJoystickInterface))))) || jt(jnot((jx(jm_pointerDown_0(GDInstruction__uget_state(this))) or_break jbody))))), jfm) {
                    { return 0; }
                }
                jr_lset(&l_stick, l_anyType);
                jr_tpop(jfm);
                if jr_tv(jt(jnot((jx(jm_hasPointer_1(GDInstruction__uget_state(this), (jx(jm_getId_0(l_stick)) or_break jbody))) or_break jbody))), jfm) {
                    { return 0; }
                }
                l_stickX = jm_StickForceX_0(l_stick);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                l_stickY = jm_StickForceY_0(l_stick);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                if jr_tv(jt(jb(jf(jr_dmax(jr_dabs(l_stickX), jr_dabs(l_stickY))) < jf(jd(0.1)))), jfm) {
                    { return 0; }
                }
                if jr_tv(jt((jx(jm_endsWith_1(GDInstruction__uget_type(this), jr_str("8Way"))) or_break jbody)), jfm) {
                    l_vertical: i64 = jr_own((((jr_str("Down") if jt(jb(jf(l_stickY) < jf(jd(0.0)))) else jr_str("Up"))) if jt(jb(jf(jr_dabs(l_stickY)) > jf(jd(jf(jd(0.4142)) * jf(jr_dabs(l_stickX)))))) else jr_str(""))); defer jr_ldrop(&l_vertical);
                    jr_tpop(jfm);
                    l_horizontal: i64 = jr_own((((jr_str("Left") if jt(jb(jf(l_stickX) < jf(jd(0.0)))) else jr_str("Right"))) if jt(jb(jf(jr_dabs(l_stickX)) > jf(jd(jf(jd(0.4142)) * jf(jr_dabs(l_stickY)))))) else jr_str(""))); defer jr_ldrop(&l_horizontal);
                    jr_tpop(jfm);
                    { return jr_tv(jm_equalsIgnoreCase_1((jr_concat(l_vertical, l_horizontal)), (jx(jm_s_1(this, 1)) or_break jbody)), jfm); }
                }
                jr_lset(&l_pushed, (((jr_str("Left") if jt(jb(jf(l_stickX) < jf(jd(0.0)))) else jr_str("Right"))) if jt(jb(jf(jr_dabs(l_stickX)) > jf(jr_dabs(l_stickY)))) else ((jr_str("Down") if jt(jb(jf(l_stickY) < jf(jd(0.0)))) else jr_str("Up")))));
                jr_tpop(jfm);
                { return jr_tv(jm_equalsIgnoreCase_1(l_pushed, (jx(jm_s_1(this, 1)) or_break jbody)), jfm); }
            jfall_137 = true; }
            if jfall_137 || jr_seq(jswitch_137, jr_str("TopDownMovementBehavior::TopDownMovementBehavior::IsMovementAngleAround")) {
                { return jr_tv(jm_movingAround_3((jx(jgetf_topDown(GDInstruction__uget_state(this))) or_break jbody), l_layer, (jx(jm_n_1(this, 2)) or_break jbody), (jx(jm_n_1(this, 3)) or_break jbody)), jfm); }
            jfall_137 = true; }
            if jfall_137 || jr_seq(jswitch_137, jr_str("TopDownMovementBehavior::IsMoving")) {
                { return jr_tv(jb(jt(jb(jt((jx(jm_moving_1((jx(jgetf_topDown(GDInstruction__uget_state(this))) or_break jbody), l_layer)) or_break jbody)) || jt(jb((jx(jm_getUnscaled_0((jx(jm_getVelocityXBasicDecimalP_0((jx(jm_getVelocityProperties_0(l_layer)) or_break jbody))) or_break jbody))) or_break jbody) != 0)))) || jt(jb(jm_getUnscaled_0((jx(jm_getVelocityYBasicDecimalP_0((jx(jm_getVelocityProperties_0(l_layer)) or_break jbody))) or_break jbody)) != 0))), jfm); }
            jfall_137 = true; }
            if jfall_137 || jr_seq(jswitch_137, jr_str("Distance")) {
                jr_lset(&l_distanceTargets, ArrayList__new_0());
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                jm_collect_2(this, (jx(jm_p_1(this, 1)) or_break jbody), l_distanceTargets);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                l_limit = jm_n_1(this, 2);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                if true {
                    jiterable_138 := jr_own(l_distanceTargets); defer jr_ldrop(&jiterable_138); jr_tpop(jfm);
                    jiterator_138 := jr_own(jm_iterator_0(jiterable_138)); defer jr_ldrop(&jiterator_138); jr_tpop(jfm);
                    for jexc == 0 && jr_tv(jm_hasNext_0(jiterator_138), jfm) != 0 {
                        l_otherLayer: i64 = jr_own(jm_next_0(jiterator_138)); defer jr_ldrop(&l_otherLayer); jr_tpop(jfm);
                        if jexc != 0 { break; }
                    if jr_tv(jt(jb(jt(jb(jt(jb(l_layer != l_otherLayer)) && jt(jnot((jx(jm_isDestroyed_0(l_otherLayer)) or_break jbody))))) && jt(jb(jf(Math__s_hypot_2(jl2d(ji((jx(jm_CenterX_0((jx(jgetf_gdObject(l_otherLayer)) or_break jbody))) or_break jbody) - jm_CenterX_0(l_anyType))), jl2d(ji((jx(jm_CenterY_0((jx(jgetf_gdObject(l_otherLayer)) or_break jbody))) or_break jbody) - (jx(jm_CenterY_0(l_anyType)) or_break jbody))))) < jf(l_limit))))), jfm) {
                        { return 1; }
                    }
                    }
                }
                if jexc != 0 { return 0; }
                { return 0; }
            jfall_137 = true; }
            if jfall_137 || jr_seq(jswitch_137, jr_str("ZOrder")) || jr_seq(jswitch_137, jr_str("Plan")) {
                { return jr_tv(jm_matches_2(this, jl2d(ji(jgetf_zOrder(l_anyType) - (jx(jgetf_placementDepthBase(l_anyType)) or_break jbody))), 1), jfm); }
            jfall_137 = true; }
            if jfall_137 || jr_seq(jswitch_137, jr_str("TileMap::TilemapJsonFile")) {
                { return jr_tv(jm_equals_1((jx(jgetf_file(jgetf_tiledScene(l_layer))) or_break jbody), (jx(jm_p_1(this, 1)) or_break jbody)), jfm); }
            jfall_137 = true; }
            if jfall_137 || jr_seq(jswitch_137, jr_str("TileMap::DisplayMode")) {
                { return jr_tv(jm_equals_1((jx(jgetf_mode(jgetf_tiledScene(l_layer))) or_break jbody), (jx(jm_s_1(this, 1)) or_break jbody)), jfm); }
            jfall_137 = true; }
            if jfall_137 || jr_seq(jswitch_137, jr_str("TileMap::LayerIndex")) {
                { return jr_tv(jm_matches_2(this, (jx(jl2d(jgetf_index(jgetf_tiledScene(l_layer)))) or_break jbody), 1), jfm); }
            jfall_137 = true; }
            if jfall_137 || jr_seq(jswitch_137, jr_str("Sprite")) {
                { return jr_tv(jm_matches_2(this, (jx(jl2d(jm_getFrame_0((jx(jm_getIndexedAnimationInterface_0(l_layer)) or_break jbody)))) or_break jbody), 1), jfm); }
            jfall_137 = true; }
            if jfall_137 || jr_seq(jswitch_137, jr_str("PathfindingBehavior::PathfindingBehavior::MovementAngleIsAround")) {
                { return jr_tv(jm_movingAround_3((jx(jgetf_paths(GDInstruction__uget_state(this))) or_break jbody), l_layer, (jx(jm_n_1(this, 2)) or_break jbody), (jx(jm_n_1(this, 3)) or_break jbody)), jfm); }
            jfall_137 = true; }
            if jfall_137 || jr_seq(jswitch_137, jr_str("PathfindingBehavior::Speed")) {
                { return jr_tv(jm_matches_2(this, (jx(jm_speed_1((jx(jgetf_paths(GDInstruction__uget_state(this))) or_break jbody), l_layer)) or_break jbody), 2), jfm); }
            jfall_137 = true; }
            if jfall_137 || jr_seq(jswitch_137, jr_str("BehaviorActivated")) {
                { return jr_tv(jm_enabled_2(GDInstruction__uget_state(this), l_layer, (jx(jm_p_1(this, 1)) or_break jbody)), jfm); }
            jfall_137 = true; }
            if jfall_137 || jr_seq(jswitch_137, jr_str("CharacterMovement::IsMoving")) {
                { return jr_tv(jb(jt((jx(jm_moving_1((jx(jgetf_topDown(GDInstruction__uget_state(this))) or_break jbody), l_layer)) or_break jbody)) || jt(jb(jt(jm_enabled_2(GDInstruction__uget_state(this), l_layer, (jx(jm_p_1(this, 2)) or_break jbody))) && jt(jb(jm_distanceSquared_1((jx(jgetf_navigation(GDInstruction__uget_state(this))) or_break jbody), l_layer) > 9))))), jfm); }
            jfall_137 = true; }
            if jfall_137 || jr_seq(jswitch_137, jr_str("NavMeshPathfinding::DestinationReached")) {
                { return jr_tv(jm_reached_1((jx(jgetf_navigation(GDInstruction__uget_state(this))) or_break jbody), l_layer), jfm); }
            jfall_137 = true; }
            if jfall_137 || jr_seq(jswitch_137, jr_str("NavMeshPathfinding::PathFound")) {
                { return jr_tv(jm_found_1((jx(jgetf_navigation(GDInstruction__uget_state(this))) or_break jbody), l_layer), jfm); }
            jfall_137 = true; }
            if jfall_137 || jr_seq(jswitch_137, jr_str("Physics2::IsSleeping")) {
                { return jr_tv(jm_sleeping_1((jx(jm_physics_0(GDInstruction__uget_state(this))) or_break jbody), l_layer), jfm); }
            jfall_137 = true; }
            if jfall_137 || jr_seq(jswitch_137, jr_str("Physics2::JointFirstObject")) {
                { return jr_tv(jm_firstJointBody_2((jx(jm_physics_0(GDInstruction__uget_state(this))) or_break jbody), l_layer, jr_d2i((jx(jm_n_1(this, 2)) or_break jbody))), jfm); }
            jfall_137 = true; }
            if jfall_137 || jr_seq(jswitch_137, jr_str("PathfindingBehavior::PathFound")) {
                { return jr_tv(jm_found_1((jx(jgetf_paths(GDInstruction__uget_state(this))) or_break jbody), l_layer), jfm); }
            jfall_137 = true; }
            if jfall_137 || jr_seq(jswitch_137, jr_str("ScalableCapability::ScalableBehavior::X")) {
                { return jr_tv(jm_matches_2(this, (jx(jgetf_scaleX(l_anyType)) or_break jbody), 2), jfm); }
            jfall_137 = true; }
            if jfall_137 || jr_seq(jswitch_137, jr_str("ScalableCapability::ScalableBehavior::Y")) {
                { return jr_tv(jm_matches_2(this, (jx(jgetf_scaleY(l_anyType)) or_break jbody), 2), jfm); }
            jfall_137 = true; }
            if jfall_137 || jr_seq(jswitch_137, jr_str("ResizableCapability::ResizableBehavior::Width")) {
                { return jr_tv(jm_matches_2(this, (jx(jl2d(jgetf_width(l_anyType))) or_break jbody), 2), jfm); }
            jfall_137 = true; }
            if jfall_137 || jr_seq(jswitch_137, jr_str("ResizableCapability::ResizableBehavior::Height")) {
                { return jr_tv(jm_matches_2(this, (jx(jl2d(jgetf_height(l_anyType))) or_break jbody), 2), jfm); }
            jfall_137 = true; }
            if jfall_137 || jr_seq(jswitch_137, jr_str("ScaleWidth")) {
                { return jr_tv(jm_matches_2(this, (jx(jgetf_scaleX(l_anyType)) or_break jbody), 1), jfm); }
            jfall_137 = true; }
            if jfall_137 || jr_seq(jswitch_137, jr_str("BBText::IsWrappingWidth")) {
                { return jr_tv(jm_matches_2(this, (jx(jl2d(jgetf_wrap(jm_textStyle_0(l_layer)))) or_break jbody), 1), jfm); }
            jfall_137 = true; }
            if jfall_137 || jr_seq(jswitch_137, jr_str("Video::ToggleRequested")) {
                if true {
                    if jr_tv(jt(jnot((jx(jm_overPointer_3(GDInstruction__uget_state(this), l_layer, (jx(jm_MouseX_0(GDInstruction__uget_util(this))) or_break jbody), (jx(jm_MouseY_0(GDInstruction__uget_util(this))) or_break jbody))) or_break jbody))), jfm) {
                        { return jr_tv(jm_toggleRequested_1((jx(jgetf_video(l_anyType)) or_break jbody), 0), jfm); }
                    }
                    if jr_tv(jt((jx(jm_held_1(GDInstruction__uget_state(this), jr_str("Space"))) or_break jbody)), jfm) {
                        { return jr_tv(jm_toggleRequested_1((jx(jgetf_video(l_anyType)) or_break jbody), 1), jfm); }
                    }
                    if jr_tv(jt(jnot((jx(jm_pointerReleased_1(GDInstruction__uget_state(this), jr_str("Left"))) or_break jbody))), jfm) {
                        { return jr_tv(jm_toggleRequested_1((jx(jgetf_video(l_anyType)) or_break jbody), 0), jfm); }
                    }
                    l_videoControls: i64 = jr_own(ArrayList__new_0()); defer jr_ldrop(&l_videoControls);
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    jm_collect_2(this, (jx(jm_p_1(this, 1)) or_break jbody), l_videoControls);
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    if true {
                        jiterable_139 := jr_own(l_videoControls); defer jr_ldrop(&jiterable_139); jr_tpop(jfm);
                        jiterator_139 := jr_own(jm_iterator_0(jiterable_139)); defer jr_ldrop(&jiterator_139); jr_tpop(jfm);
                        for jexc == 0 && jr_tv(jm_hasNext_0(jiterator_139), jfm) != 0 {
                            l_button: i64 = jr_own(jm_next_0(jiterator_139)); defer jr_ldrop(&l_button); jr_tpop(jfm);
                            if jexc != 0 { break; }
                        if jr_tv(jt((jx(jm_clicked_1(GDInstruction__uget_state(this), l_button)) or_break jbody)), jfm) {
                            { return jr_tv(jm_toggleRequested_1((jx(jgetf_video(l_anyType)) or_break jbody), 1), jfm); }
                        }
                        }
                    }
                    if jexc != 0 { return 0; }
                    jm_collect_2(this, (jx(jm_p_1(this, 2)) or_break jbody), l_videoControls);
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    if true {
                        jiterable_140 := jr_own(l_videoControls); defer jr_ldrop(&jiterable_140); jr_tpop(jfm);
                        jiterator_140 := jr_own(jm_iterator_0(jiterable_140)); defer jr_ldrop(&jiterator_140); jr_tpop(jfm);
                        for jexc == 0 && jr_tv(jm_hasNext_0(jiterator_140), jfm) != 0 {
                            l_control: i64 = jr_own(jm_next_0(jiterator_140)); defer jr_ldrop(&l_control); jr_tpop(jfm);
                            if jexc != 0 { break; }
                        if jr_tv(jt((jx(jm_clicked_1(GDInstruction__uget_state(this), l_control)) or_break jbody)), jfm) {
                            { return jr_tv(jm_toggleRequested_1((jx(jgetf_video(l_anyType)) or_break jbody), 0), jfm); }
                        }
                        }
                    }
                    if jexc != 0 { return 0; }
                    { return jr_tv(jm_toggleRequested_1((jx(jgetf_video(l_anyType)) or_break jbody), (jx(jm_clicked_1(GDInstruction__uget_state(this), l_layer)) or_break jbody)), jfm); }
                }
            jfall_137 = true; }
            if jfall_137 || jr_seq(jswitch_137, jr_str("Video::WasPlaying")) {
                { return jr_tv(jm_wasPlaying_0((jx(jgetf_video(l_anyType)) or_break jbody)), jfm); }
            jfall_137 = true; }
            if jfall_137 || jr_seq(jswitch_137, jr_str("Video::WasPaused")) {
                { return jr_tv(jnot(jm_wasPlaying_0((jx(jgetf_video(l_anyType)) or_break jbody))), jfm); }
            jfall_137 = true; }
            if jfall_137 || jr_seq(jswitch_137, jr_str("Video::Play")) {
                { return jr_tv(jm_playing_0((jx(jgetf_video(l_anyType)) or_break jbody)), jfm); }
            jfall_137 = true; }
            if jfall_137 || jr_seq(jswitch_137, jr_str("Video::Pause")) {
                { return jr_tv(jnot(jm_playing_0((jx(jgetf_video(l_anyType)) or_break jbody))), jfm); }
            jfall_137 = true; }
            if jfall_137 || jr_seq(jswitch_137, jr_str("Video::Mute")) {
                { return jr_tv(jm_muted_0((jx(jgetf_video(l_anyType)) or_break jbody)), jfm); }
            jfall_137 = true; }
            if jfall_137 || jr_seq(jswitch_137, jr_str("Video::Loop")) {
                { return jr_tv(jm_looping_0((jx(jgetf_video(l_anyType)) or_break jbody)), jfm); }
            jfall_137 = true; }
            if jfall_137 || jr_seq(jswitch_137, jr_str("Video::Volume")) {
                { return jr_tv(jm_matches_2(this, (jx(jm_volume_0((jx(jgetf_video(l_anyType)) or_break jbody))) or_break jbody), 1), jfm); }
            jfall_137 = true; }
            if jfall_137 || jr_seq(jswitch_137, jr_str("Video::CurrentTime")) {
                { return jr_tv(jm_matches_2(this, (jx(jm_time_0((jx(jgetf_video(l_anyType)) or_break jbody))) or_break jbody), 1), jfm); }
            jfall_137 = true; }
            if jfall_137 || jr_seq(jswitch_137, jr_str("Opacity")) || jr_seq(jswitch_137, jr_str("CompareOpacity")) || jr_seq(jswitch_137, jr_str("TextObject::Opacity")) {
                { return jr_tv(jm_matches_2(this, (jx(jgetf_opacity(l_anyType)) or_break jbody), 1), jfm); }
            jfall_137 = true; }
            if jfall_137 || jr_seq(jswitch_137, jr_str("PosX")) {
                { return jr_tv(jm_matches_2(this, (jx(jl2d(jm_X_0(l_anyType))) or_break jbody), 1), jfm); }
            jfall_137 = true; }
            if jfall_137 || jr_seq(jswitch_137, jr_str("PosY")) {
                { return jr_tv(jm_matches_2(this, (jx(jl2d(jm_Y_0(l_anyType))) or_break jbody), 1), jfm); }
            jfall_137 = true; }
            if jfall_137 || jr_seq(jswitch_137, jr_str("ObjectVariableChildCount")) {
                { return jr_tv(jm_matches_2(this, (jx(jl2d(jm_count_2(GDInstruction__uget_variables(this), l_anyType, (jx(jm_structurePath_1(this, (jx(jm_p_1(this, 1)) or_break jbody))) or_break jbody)))) or_break jbody), 2), jfm); }
            jfall_137 = true; }
            if jfall_137 || jr_seq(jswitch_137, jr_str("BooleanObjectVariable")) {
                jr_lset(&l_booleanPath, (jm_structurePath_1(this, (jx(jm_p_1(this, 1)) or_break jbody)) if jt((jx(jm_contains_1((jx(jm_p_1(this, 1)) or_break jbody), jr_str("["))) or_break jbody)) else jm_p_1(this, 1)));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                { return jr_tv(jb((jb(jt((jx(jm_has_2(GDInstruction__uget_variables(this), l_anyType, l_booleanPath)) or_break jbody)) && jt((jx(jm_equals_1(Boolean__sget_TRUE(), (jx(jm_get_2(GDInstruction__uget_variables(this), l_anyType, l_booleanPath)) or_break jbody))) or_break jbody)))) == Boolean__s_parseBoolean_1((jx(jm_p_1(this, 2)) or_break jbody))), jfm); }
            jfall_137 = true; }
            if jfall_137 || jr_seq(jswitch_137, jr_str("ObjectVariableAsBoolean")) {
                { return jr_tv(jb((jx(jm_equals_1(Boolean__sget_TRUE(), (jx(jm_get_2(GDInstruction__uget_variables(this), l_anyType, (jx(jm_p_1(this, 1)) or_break jbody))) or_break jbody))) or_break jbody) == Boolean__s_parseBoolean_1((jx(jm_p_1(this, 2)) or_break jbody))), jfm); }
            jfall_137 = true; }
            if jfall_137 || jr_seq(jswitch_137, jr_str("TextInput::TextInputObject::IsInputSubmitted")) {
                { return jr_tv(jm_isSubmitted_1(this, l_layer), jfm); }
            jfall_137 = true; }
            if jfall_137 || jr_seq(jswitch_137, jr_str("TextInput::TextInputObject::Focused")) {
                { return jr_tv(jm_hasFocus_0((jx(jm_getAnimationBehavior_0((jx(jm_getDimensionalBehavior_0(l_layer)) or_break jbody))) or_break jbody)), jfm); }
            jfall_137 = true; }
            if jfall_137 || jr_seq(jswitch_137, jr_str("CompareObjectText")) || jr_seq(jswitch_137, jr_str("TextInput::TextInputObject::Text")) {
                { return jr_tv(GDInstructionOperands__s_compare_3((jx(jl2d(jm_compareTo_1((jx(jm_Text_0(l_layer)) or_break jbody), (jx(jm_s_1(this, 2)) or_break jbody)))) or_break jbody), (jx(jm_p_1(this, 1)) or_break jbody), jd(0.0)), jfm); }
            jfall_137 = true; }
            if jfall_137 || jr_seq(jswitch_137, jr_str("TextContainerCapability::TextContainerBehavior::Value")) {
                { return jr_tv(GDInstructionOperands__s_compare_3((jx(jl2d(jm_compareTo_1((jx(jm_Text_0(l_layer)) or_break jbody), (jx(jm_s_1(this, 3)) or_break jbody)))) or_break jbody), (jx(jm_p_1(this, 2)) or_break jbody), jd(0.0)), jfm); }
            jfall_137 = true; }
            if jfall_137 || jr_seq(jswitch_137, jr_str("VarObjet")) {
                if jr_tv(jt(jb(jt((jx(jm_contains_1((jx(jm_p_1(this, 3)) or_break jbody), jr_str(".Variable("))) or_break jbody)) || jt(jb(jisa(jclass((jx(jm_get_2(GDInstruction__uget_variables(this), l_anyType, (jx(jm_p_1(this, 1)) or_break jbody))) or_break jbody)), jcid_String))))), jfm) {
                    { return jr_tv(jm_matches_2(this, (jx(jm_numericVariable_2(this, l_anyType, (jx(jm_p_1(this, 1)) or_break jbody))) or_break jbody), 2), jfm); }
                }
            jfall_137 = true; }
            if jfall_137 || jr_seq(jswitch_137, jr_str("NumberObjectVariable")) {
                jr_lset(&l_objectNumber, jm_get_2(GDInstruction__uget_variables(this), l_anyType, (jx(jm_p_1(this, 1)) or_break jbody)));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                { return jr_tv(jm_matches_2(this, ((jx(jm_doubleValue_0((l_objectNumber))) or_break jbody) if jt(jb(jisa(jclass(l_objectNumber), jcid_Number))) else jd(0.0)), 2), jfm); }
            jfall_137 = true; }
            if jfall_137 || jr_seq(jswitch_137, jr_str("StringObjectVariable")) {
                jr_lset(&l_value, (jm_toString_0((jx(jm_get_2(GDInstruction__uget_variables(this), l_anyType, (jx(jm_p_1(this, 1)) or_break jbody))) or_break jbody)) if jt((jx(jm_has_2(GDInstruction__uget_variables(this), l_anyType, (jx(jm_p_1(this, 1)) or_break jbody))) or_break jbody)) else jr_str("")));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                { return jr_tv(GDInstructionOperands__s_compare_3((jx(jl2d(jm_compareTo_1(l_value, (jx(jm_s_1(this, 3)) or_break jbody)))) or_break jbody), (jx(jm_p_1(this, 2)) or_break jbody), jd(0.0)), jfm); }
            jfall_137 = true; }
            if jfall_137 || jr_seq(jswitch_137, jr_str("IsEffectEnabled")) {
                jr_lset(&l_effect, jm_s_1(this, 1));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                { return jr_tv(jb(jt((jx(jm_hasEffect_1(l_anyType, l_effect)) or_break jbody)) && jt(jnot(jm_equals_1(jr_str("false"), (jx(jm_get_1((jx(jm_effects_1(GDInstruction__uget_state(this), l_layer)) or_break jbody), l_effect)) or_break jbody))))), jfm); }
            jfall_137 = true; }
            if jfall_137 || jr_seq(jswitch_137, jr_str("Checkbox::Checkbox::IsChecked")) {
                { return jr_tv(jm_checked_0((jx(jm_control_0(l_layer)) or_break jbody)), jfm); }
            jfall_137 = true; }
            if jfall_137 || jr_seq(jswitch_137, jr_str("PanelSpriteSlider::PanelSpriteSlider::IsBeingDragged")) {
                { return jr_tv(jb(jt((jx(jm_enabled_2(GDInstruction__uget_state(this), l_layer, jr_str("PanelSpriteSlider"))) or_break jbody)) && jt(jm_pressing_1(GDInstruction__uget_state(this), l_layer))), jfm); }
            jfall_137 = true; }
            if jfall_137 || jr_seq(jswitch_137, jr_str("LevelSelector::LevelSelector::IsAnyLevelChosen")) {
                { return jr_tv(jb(jgetf_chosen(jgetf_selector(l_layer)) > 0), jfm); }
            jfall_137 = true; }
            if jfall_137 || jr_seq(jswitch_137, jr_str("TopDownMovementBehavior::XVelocity")) {
                { return jr_tv(jm_matches_2(this, (jx(jm_velocity_2((jx(jgetf_topDown(GDInstruction__uget_state(this))) or_break jbody), l_layer, 1)) or_break jbody), 2), jfm); }
            jfall_137 = true; }
            if jfall_137 || jr_seq(jswitch_137, jr_str("TopDownMovementBehavior::YVelocity")) {
                { return jr_tv(jm_matches_2(this, (jx(jm_velocity_2((jx(jgetf_topDown(GDInstruction__uget_state(this))) or_break jbody), l_layer, 0)) or_break jbody), 2), jfm); }
            jfall_137 = true; }
            if jfall_137 || jr_seq(jswitch_137, jr_str("Visible")) {
                { return jr_tv(jm_isVisible_0(l_layer), jfm); }
            jfall_137 = true; }
            if jfall_137 || jr_seq(jswitch_137, jr_str("Invisible")) {
                { return jr_tv(jnot(jm_isVisible_0(l_layer)), jfm); }
            jfall_137 = true; }
            if jfall_137 || jr_seq(jswitch_137, jr_str("Arret")) {
                { return jr_tv(jb(jt(jb(jt(jb((jx(jm_getUnscaled_0((jx(jm_getVelocityXBasicDecimalP_0((jx(jm_getVelocityProperties_0(l_layer)) or_break jbody))) or_break jbody))) or_break jbody) == 0)) && jt(jb((jx(jm_getUnscaled_0((jx(jm_getVelocityYBasicDecimalP_0((jx(jm_getVelocityProperties_0(l_layer)) or_break jbody))) or_break jbody))) or_break jbody) == 0)))) && jt(jb(jm_getUnscaled_0((jx(jm_getVelocityZBasicDecimalP_0((jx(jm_getVelocityProperties_0(l_layer)) or_break jbody))) or_break jbody)) == 0))), jfm); }
            jfall_137 = true; }
            if jfall_137 || jr_seq(jswitch_137, jr_str("Animation")) {
                { return jr_tv(jm_matches_2(this, (jx(jl2d(jgetf_animation(l_anyType))) or_break jbody), 1), jfm); }
            jfall_137 = true; }
            if jfall_137 || jr_seq(jswitch_137, jr_str("PlatformBehavior::CanJump")) {
                { return jr_tv(jm_canJump_1((jx(jgetf_platforms(GDInstruction__uget_state(this))) or_break jbody), l_layer), jfm); }
            jfall_137 = true; }
            if jfall_137 || jr_seq(jswitch_137, jr_str("PlatformBehavior::IsJumping")) {
                { return jr_tv(jm_jumping_1((jx(jgetf_platforms(GDInstruction__uget_state(this))) or_break jbody), l_layer), jfm); }
            jfall_137 = true; }
            if jfall_137 || jr_seq(jswitch_137, jr_str("Turret::Turret::IsMoving")) {
                { return jr_tv(jm_moving_0((jx(jm_turret_1((jx(jgetf_gdObject(l_layer)) or_break jbody), (jx(jm_p_1(this, 1)) or_break jbody))) or_break jbody)), jfm); }
            jfall_137 = true; }
            if jfall_137 || jr_seq(jswitch_137, jr_str("PlatformBehavior::IsMoving")) {
                { return jr_tv(jm_moving_1((jx(jgetf_platforms(GDInstruction__uget_state(this))) or_break jbody), l_layer), jfm); }
            jfall_137 = true; }
            if jfall_137 || jr_seq(jswitch_137, jr_str("PlatformBehavior::PlatformerObjectBehavior::IsMovingEvenALittle")) {
                { return jr_tv(jm_movingEvenALittle_1((jx(jgetf_platforms(GDInstruction__uget_state(this))) or_break jbody), l_layer), jfm); }
            jfall_137 = true; }
            if jfall_137 || jr_seq(jswitch_137, jr_str("PlatformBehavior::IsFalling")) {
                { return jr_tv(jm_falling_1((jx(jgetf_platforms(GDInstruction__uget_state(this))) or_break jbody), l_layer), jfm); }
            jfall_137 = true; }
            if jfall_137 || jr_seq(jswitch_137, jr_str("PlatformBehavior::IsOnLadder")) {
                { return jr_tv(jm_onLadder_1((jx(jgetf_platforms(GDInstruction__uget_state(this))) or_break jbody), l_layer), jfm); }
            jfall_137 = true; }
            if jfall_137 || jr_seq(jswitch_137, jr_str("PlatformBehavior::IsOnFloor")) {
                { return jr_tv(jm_grounded_1((jx(jgetf_platforms(GDInstruction__uget_state(this))) or_break jbody), l_layer), jfm); }
            jfall_137 = true; }
            if jfall_137 || jr_seq(jswitch_137, jr_str("PanelSpriteButton::PanelSpriteButton::IsClicked")) || jr_seq(jswitch_137, jr_str("ButtonStates::ButtonFSM::IsClicked")) {
                { return jr_tv(jm_clicked_1(GDInstruction__uget_state(this), l_layer), jfm); }
            jfall_137 = true; }
            if jfall_137 || jr_seq(jswitch_137, jr_str("ObjectTimerPaused")) {
                { return jr_tv(jm_objectTimerPaused_2(GDInstruction__uget_state(this), l_layer, (jx(jm_s_1(this, 1)) or_break jbody)), jfm); }
            jfall_137 = true; }
            if jfall_137 || jr_seq(jswitch_137, jr_str("ObjectTimer")) {
                { return jr_tv(jm_objectTimerReached_3(GDInstruction__uget_state(this), l_layer, (jx(jm_s_1(this, 1)) or_break jbody), (jx(jm_n_1(this, 2)) or_break jbody)), jfm); }
            jfall_137 = true; }
            if jfall_137 || jr_seq(jswitch_137, jr_str("ButtonStates::ButtonFSM::IsHovered")) {
                { return jr_tv(jm_hovered_3(GDInstruction__uget_state(this), l_layer, (jx(jm_MouseX_0(GDInstruction__uget_util(this))) or_break jbody), (jx(jm_MouseY_0(GDInstruction__uget_util(this))) or_break jbody)), jfm); }
            jfall_137 = true; }
            if jfall_137 || jr_seq(jswitch_137, jr_str("PanelSpriteButton::PanelSpriteButton::IsPressed")) || jr_seq(jswitch_137, jr_str("ButtonStates::ButtonFSM::IsPressed")) {
                { return jr_tv(jm_pressing_1(GDInstruction__uget_state(this), l_layer), jfm); }
            jfall_137 = true; }
            if jfall_137 || jr_seq(jswitch_137, jr_str("FlippableCapability::FlippableBehavior::FlippedX")) {
                { return jr_tv(jb(jf(jgetf_scaleX(l_anyType)) < jf(jd(0.0))), jfm); }
            jfall_137 = true; }
            if jfall_137 || jr_seq(jswitch_137, jr_str("FlippableCapability::FlippableBehavior::FlippedY")) {
                { return jr_tv(jb(jf(jgetf_scaleY(l_anyType)) < jf(jd(0.0))), jfm); }
            jfall_137 = true; }
            if jfall_137 || jr_seq(jswitch_137, jr_str("HasNoForces")) {
                { return jr_tv(jb(jt(jb(jt(jb(jf((jx(jm_speed_1((jx(jgetf_eventForces(GDInstruction__uget_state(this))) or_break jbody), l_layer)) or_break jbody)) == jf(jd(0.0)))) && jt(jb((jx(jm_isMovingX_0(l_layer)) or_break jbody) == 0)))) && jt(jb(jm_isMovingY_0(l_layer) == 0))), jfm); }
            jfall_137 = true; }
            if jfall_137 || jr_seq(jswitch_137, jr_str("DraggableBehavior::Dragged")) {
                { return jr_tv(jm_dragging_2(GDInstruction__uget_state(this), l_layer, (jx(jm_p_1(this, 1)) or_break jbody)), jfm); }
            jfall_137 = true; }
            if jfall_137 || jr_seq(jswitch_137, jr_str("CancellableDraggable::CancellableDraggable::DraggingIsCancelled")) {
                { return jr_tv(jm_dragCancelled_1(GDInstruction__uget_state(this), l_layer), jfm); }
            jfall_137 = true; }
            if jfall_137 || jr_seq(jswitch_137, jr_str("DraggableBehavior::Dropped")) {
                { return jr_tv(jm_dropped_1(GDInstruction__uget_state(this), l_layer), jfm); }
            jfall_137 = true; }
            if jfall_137 || jr_seq(jswitch_137, jr_str("Physics2::IsStatic")) {
                { return jr_tv(jm_stationary_1((jx(jm_physics_0(GDInstruction__uget_state(this))) or_break jbody), l_layer), jfm); }
            jfall_137 = true; }
            if jfall_137 || jr_seq(jswitch_137, jr_str("Physics2::LinearVelocityLength")) {
                { return jr_tv(jm_matches_2(this, Math__s_hypot_2((jx(jm_velocity_2((jx(jm_physics_0(GDInstruction__uget_state(this))) or_break jbody), l_layer, 1)) or_break jbody), (jx(jm_velocity_2((jx(jm_physics_0(GDInstruction__uget_state(this))) or_break jbody), l_layer, 0)) or_break jbody)), 2), jfm); }
            jfall_137 = true; }
            if jfall_137 || jr_seq(jswitch_137, jr_str("Physics2::CollisionStarted")) || jr_seq(jswitch_137, jr_str("Physics2::Collision")) {
                jr_lset(&l_colliders, ArrayList__new_0());
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                jm_collect_2(this, (jx(jm_p_1(this, 2)) or_break jbody), l_colliders);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                { return jr_tv(jm_touching_3((jx(jm_physics_0(GDInstruction__uget_state(this))) or_break jbody), l_layer, l_colliders, (jx(jm_equals_1(jr_str("Physics2::CollisionStarted"), GDInstruction__uget_type(this))) or_break jbody)), jfm); }
            jfall_137 = true; }
            if jfall_137 || jr_seq(jswitch_137, jr_str("CollisionPoint")) {
                { return jr_tv(jm_contains_3((jx(jgetf_platforms(GDInstruction__uget_state(this))) or_break jbody), l_layer, ji(Math__s_round_1(jd(jf(jm_n_1(this, 1)) + jf(jd(jf(GDInstruction__uget_originX(this)) * jf(jr_dabs((jx(jgetf_scaleX(l_anyType)) or_break jbody)))))))), ji(Math__s_round_1(jd(jf(jm_n_1(this, 2)) + jf(jd(jf(GDInstruction__uget_originY(this)) * jf(jr_dabs((jx(jgetf_scaleY(l_anyType)) or_break jbody))))))))), jfm); }
            jfall_137 = true; }
            if jfall_137 || jr_seq(jswitch_137, jr_str("SpineObject::SpineObject::Animation")) {
                { return jr_tv(GDInstructionOperands__s_compare_3((jx(jgetf_animationMixingDuration(l_anyType)) or_break jbody), (jx(jm_p_1(this, 1)) or_break jbody), jd2f((jx(jm_n_1(this, 2)) or_break jbody))), jfm); }
            jfall_137 = true; }
            if jfall_137 || jr_seq(jswitch_137, jr_str("AnimatableCapability::AnimatableBehavior::Name")) {
                { return jr_tv(GDInstructionOperands__s_compare_3((jx(jl2d(jm_compareTo_1((jx(jm_getAnimationFromIndex_1(l_anyType, (jx(jgetf_animation(l_anyType)) or_break jbody))) or_break jbody), (jx(jm_s_1(this, 3)) or_break jbody)))) or_break jbody), (jx(jm_p_1(this, 2)) or_break jbody), jd(0.0)), jfm); }
            jfall_137 = true; }
            if jfall_137 || jr_seq(jswitch_137, jr_str("AnimationName")) {
                { return jr_tv(jm_equals_1(jm_s_1(this, 1), (jx(jm_getAnimationFromIndex_1(l_anyType, (jx(jgetf_animation(l_anyType)) or_break jbody))) or_break jbody)), jfm); }
            jfall_137 = true; }
            if jfall_137 || jr_seq(jswitch_137, jr_str("SourisSurObjet")) || jr_seq(jswitch_137, jr_str("IsCursorOnObject")) {
                { return jr_tv(jm_hovered_3(GDInstruction__uget_state(this), l_layer, (jx(jm_MouseX_0(GDInstruction__uget_util(this))) or_break jbody), (jx(jm_MouseY_0(GDInstruction__uget_util(this))) or_break jbody)), jfm); }
            jfall_137 = true; }
            if jfall_137 || jr_seq(jswitch_137, jr_str("AnimatableCapability::AnimatableBehavior::HasAnimationEnded")) {
                { return jr_tv(jb(jt((jx(jm_singleFrameEnded_0(l_layer)) or_break jbody)) || jt(jm_hasAnimationEnded_0(l_layer))), jfm); }
            jfall_137 = true; }
            if jfall_137 || jr_seq(jswitch_137, jr_str("AnimationEnded")) || jr_seq(jswitch_137, jr_str("AnimationEnded2")) {
                { return jr_tv(jm_hasAnimationEnded_0(l_layer), jfm); }
            jfall_137 = true; }
            if jfall_137 || jr_seq(jswitch_137, jr_str("AngleOfDisplacement")) || jr_seq(jswitch_137, jr_str("IsTotalForceAngleAround")) {
                l_vx = jl2d(jm_getUnscaled_0((jx(jm_getVelocityXBasicDecimalP_0((jx(jm_getVelocityProperties_0(l_layer)) or_break jbody))) or_break jbody)));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                l_vy = jl2d(jm_getUnscaled_0((jx(jm_getVelocityYBasicDecimalP_0((jx(jm_getVelocityProperties_0(l_layer)) or_break jbody))) or_break jbody)));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                l_angle = (jm_angle_1((jx(jgetf_eventForces(GDInstruction__uget_state(this))) or_break jbody), l_layer) if jt(jb(jf(jm_speed_1((jx(jgetf_eventForces(GDInstruction__uget_state(this))) or_break jbody), l_layer)) > jf(jd(0.0)))) else Math__s_toDegrees_1(Math__s_atan2_2(l_vy, l_vx)));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                if jr_tv(jt((jx(jm_equals_1(jr_str("AngleOfDisplacement"), GDInstruction__uget_type(this))) or_break jbody)), jfm) {
                    { return jr_tv(jb(jf(jr_dabs(jd(jf((jx(jm_n_1(this, 1)) or_break jbody)) - jf(((jd(jf(l_angle) + jf(jd(360.0))) if jt(jb(jf(l_angle) < jf(jd(0.0)))) else l_angle)))))) < jf(jd(jf(jm_n_1(this, 2)) / jf(jd(2.0))))), jfm); }
                }
                { return jr_tv(GDInstruction__s_around_3(l_angle, (jx(jm_n_1(this, 1)) or_break jbody), (jx(jm_n_1(this, 2)) or_break jbody)), jfm); }
            jfall_137 = true; }
            if jfall_137 || !(jr_seq(jswitch_137, jr_str("Tween::Exists")) || jr_seq(jswitch_137, jr_str("Tween::HasFinished")) || jr_seq(jswitch_137, jr_str("Tween::IsPlaying")) || jr_seq(jswitch_137, jr_str("CompareObjectTimer")) || jr_seq(jswitch_137, jr_str("AnimatableCapability::AnimatableBehavior::Index")) || jr_seq(jswitch_137, jr_str("OpacityCapability::OpacityBehavior::Value")) || jr_seq(jswitch_137, jr_str("SpriteMultitouchJoystick::SpriteMultitouchJoystick::IsDirectionPushed4Way")) || jr_seq(jswitch_137, jr_str("SpriteMultitouchJoystick::SpriteMultitouchJoystick::IsDirectionPushed8Way")) || jr_seq(jswitch_137, jr_str("TopDownMovementBehavior::TopDownMovementBehavior::IsMovementAngleAround")) || jr_seq(jswitch_137, jr_str("TopDownMovementBehavior::IsMoving")) || jr_seq(jswitch_137, jr_str("Distance")) || jr_seq(jswitch_137, jr_str("ZOrder")) || jr_seq(jswitch_137, jr_str("Plan")) || jr_seq(jswitch_137, jr_str("TileMap::TilemapJsonFile")) || jr_seq(jswitch_137, jr_str("TileMap::DisplayMode")) || jr_seq(jswitch_137, jr_str("TileMap::LayerIndex")) || jr_seq(jswitch_137, jr_str("Sprite")) || jr_seq(jswitch_137, jr_str("PathfindingBehavior::PathfindingBehavior::MovementAngleIsAround")) || jr_seq(jswitch_137, jr_str("PathfindingBehavior::Speed")) || jr_seq(jswitch_137, jr_str("BehaviorActivated")) || jr_seq(jswitch_137, jr_str("CharacterMovement::IsMoving")) || jr_seq(jswitch_137, jr_str("NavMeshPathfinding::DestinationReached")) || jr_seq(jswitch_137, jr_str("NavMeshPathfinding::PathFound")) || jr_seq(jswitch_137, jr_str("Physics2::IsSleeping")) || jr_seq(jswitch_137, jr_str("Physics2::JointFirstObject")) || jr_seq(jswitch_137, jr_str("PathfindingBehavior::PathFound")) || jr_seq(jswitch_137, jr_str("ScalableCapability::ScalableBehavior::X")) || jr_seq(jswitch_137, jr_str("ScalableCapability::ScalableBehavior::Y")) || jr_seq(jswitch_137, jr_str("ResizableCapability::ResizableBehavior::Width")) || jr_seq(jswitch_137, jr_str("ResizableCapability::ResizableBehavior::Height")) || jr_seq(jswitch_137, jr_str("ScaleWidth")) || jr_seq(jswitch_137, jr_str("BBText::IsWrappingWidth")) || jr_seq(jswitch_137, jr_str("Video::ToggleRequested")) || jr_seq(jswitch_137, jr_str("Video::WasPlaying")) || jr_seq(jswitch_137, jr_str("Video::WasPaused")) || jr_seq(jswitch_137, jr_str("Video::Play")) || jr_seq(jswitch_137, jr_str("Video::Pause")) || jr_seq(jswitch_137, jr_str("Video::Mute")) || jr_seq(jswitch_137, jr_str("Video::Loop")) || jr_seq(jswitch_137, jr_str("Video::Volume")) || jr_seq(jswitch_137, jr_str("Video::CurrentTime")) || jr_seq(jswitch_137, jr_str("Opacity")) || jr_seq(jswitch_137, jr_str("CompareOpacity")) || jr_seq(jswitch_137, jr_str("TextObject::Opacity")) || jr_seq(jswitch_137, jr_str("PosX")) || jr_seq(jswitch_137, jr_str("PosY")) || jr_seq(jswitch_137, jr_str("ObjectVariableChildCount")) || jr_seq(jswitch_137, jr_str("BooleanObjectVariable")) || jr_seq(jswitch_137, jr_str("ObjectVariableAsBoolean")) || jr_seq(jswitch_137, jr_str("TextInput::TextInputObject::IsInputSubmitted")) || jr_seq(jswitch_137, jr_str("TextInput::TextInputObject::Focused")) || jr_seq(jswitch_137, jr_str("CompareObjectText")) || jr_seq(jswitch_137, jr_str("TextInput::TextInputObject::Text")) || jr_seq(jswitch_137, jr_str("TextContainerCapability::TextContainerBehavior::Value")) || jr_seq(jswitch_137, jr_str("VarObjet")) || jr_seq(jswitch_137, jr_str("NumberObjectVariable")) || jr_seq(jswitch_137, jr_str("StringObjectVariable")) || jr_seq(jswitch_137, jr_str("IsEffectEnabled")) || jr_seq(jswitch_137, jr_str("Checkbox::Checkbox::IsChecked")) || jr_seq(jswitch_137, jr_str("PanelSpriteSlider::PanelSpriteSlider::IsBeingDragged")) || jr_seq(jswitch_137, jr_str("LevelSelector::LevelSelector::IsAnyLevelChosen")) || jr_seq(jswitch_137, jr_str("TopDownMovementBehavior::XVelocity")) || jr_seq(jswitch_137, jr_str("TopDownMovementBehavior::YVelocity")) || jr_seq(jswitch_137, jr_str("Visible")) || jr_seq(jswitch_137, jr_str("Invisible")) || jr_seq(jswitch_137, jr_str("Arret")) || jr_seq(jswitch_137, jr_str("Animation")) || jr_seq(jswitch_137, jr_str("PlatformBehavior::CanJump")) || jr_seq(jswitch_137, jr_str("PlatformBehavior::IsJumping")) || jr_seq(jswitch_137, jr_str("Turret::Turret::IsMoving")) || jr_seq(jswitch_137, jr_str("PlatformBehavior::IsMoving")) || jr_seq(jswitch_137, jr_str("PlatformBehavior::PlatformerObjectBehavior::IsMovingEvenALittle")) || jr_seq(jswitch_137, jr_str("PlatformBehavior::IsFalling")) || jr_seq(jswitch_137, jr_str("PlatformBehavior::IsOnLadder")) || jr_seq(jswitch_137, jr_str("PlatformBehavior::IsOnFloor")) || jr_seq(jswitch_137, jr_str("PanelSpriteButton::PanelSpriteButton::IsClicked")) || jr_seq(jswitch_137, jr_str("ButtonStates::ButtonFSM::IsClicked")) || jr_seq(jswitch_137, jr_str("ObjectTimerPaused")) || jr_seq(jswitch_137, jr_str("ObjectTimer")) || jr_seq(jswitch_137, jr_str("ButtonStates::ButtonFSM::IsHovered")) || jr_seq(jswitch_137, jr_str("PanelSpriteButton::PanelSpriteButton::IsPressed")) || jr_seq(jswitch_137, jr_str("ButtonStates::ButtonFSM::IsPressed")) || jr_seq(jswitch_137, jr_str("FlippableCapability::FlippableBehavior::FlippedX")) || jr_seq(jswitch_137, jr_str("FlippableCapability::FlippableBehavior::FlippedY")) || jr_seq(jswitch_137, jr_str("HasNoForces")) || jr_seq(jswitch_137, jr_str("DraggableBehavior::Dragged")) || jr_seq(jswitch_137, jr_str("CancellableDraggable::CancellableDraggable::DraggingIsCancelled")) || jr_seq(jswitch_137, jr_str("DraggableBehavior::Dropped")) || jr_seq(jswitch_137, jr_str("Physics2::IsStatic")) || jr_seq(jswitch_137, jr_str("Physics2::LinearVelocityLength")) || jr_seq(jswitch_137, jr_str("Physics2::CollisionStarted")) || jr_seq(jswitch_137, jr_str("Physics2::Collision")) || jr_seq(jswitch_137, jr_str("CollisionPoint")) || jr_seq(jswitch_137, jr_str("SpineObject::SpineObject::Animation")) || jr_seq(jswitch_137, jr_str("AnimatableCapability::AnimatableBehavior::Name")) || jr_seq(jswitch_137, jr_str("AnimationName")) || jr_seq(jswitch_137, jr_str("SourisSurObjet")) || jr_seq(jswitch_137, jr_str("IsCursorOnObject")) || jr_seq(jswitch_137, jr_str("AnimatableCapability::AnimatableBehavior::HasAnimationEnded")) || jr_seq(jswitch_137, jr_str("AnimationEnded")) || jr_seq(jswitch_137, jr_str("AnimationEnded2")) || jr_seq(jswitch_137, jr_str("AngleOfDisplacement")) || jr_seq(jswitch_137, jr_str("IsTotalForceAngleAround"))) {
                { return jr_tv(jm_matches_2(this, (jx(GDInstructionOperands__s_property_2(l_anyType, GDInstruction__uget_type(this))) or_break jbody), 1), jfm); }
            jfall_137 = true; }
        }
    }
    return 0;
}
GDInstruction__s_around_3 :: proc(p_angle: i64, p_target: i64, p_tolerance: i64) -> i64 {
    if GDInstruction__sinit != 1 { GDInstruction__clinit(); if jexc != 0 { return 0; } }
    l_angle: i64 = p_angle;
    l_target: i64 = p_target;
    l_tolerance: i64 = p_tolerance;
    jfm := jr_enter();
        { return jr_tv(jb(jf(jr_dabs(Math__s_IEEEremainder_2(jd(jf(l_angle) - jf(l_target)), jd(360.0)))) <= jf(l_tolerance)), jfm); }
    return 0;
}
GDInstruction__m_centerPosition_3 :: proc(this: i64, p_position: i64, p_size: i64, p_op: i64) -> i64 {
    l_position: i64 = p_position;
    l_size: i64 = p_size;
    l_op: i64 = p_op;
    jfm := jr_enter();
    jbody: {
        l_center: i64 = jd(jf(jl2d(l_position)) + jf(jd(jf(jl2d(l_size)) * jf(jd(0.5)))));
        jr_tpop(jfm);
        l_value: i64 = jm_n_1(this, ji(l_op + 1));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jsw_141: {
            jswitch_141 := jr_own((jx(jm_p_1(this, l_op)) or_break jbody)); defer jr_ldrop(&jswitch_141); jr_tpop(jfm);
            if jr_seq(jswitch_141, jr_str("+")) {
                { return jr_tv(ji(l_position + jr_d2i(l_value)), jfm); }
            } else if jr_seq(jswitch_141, jr_str("-")) {
                { return jr_tv(ji(l_position - jr_d2i(l_value)), jfm); }
            } else if jr_seq(jswitch_141, jr_str("*")) {
                { return jr_tv(jr_d2i((jd(jf(jd(jf(l_center) * jf(l_value))) - jf(jd(jf(jl2d(l_size)) * jf(jd(0.5))))))), jfm); }
            } else if jr_seq(jswitch_141, jr_str("/")) {
                { return jr_tv((l_position if jt(jb(jf(l_value) == jf(jd(0.0)))) else jr_d2i((jd(jf(jd(jf(l_center) / jf(l_value))) - jf(jd(jf(jl2d(l_size)) * jf(jd(0.5)))))))), jfm); }
            } else {
                { return jr_tv(jr_d2i((jd(jf(l_value) - jf(jd(jf(jl2d(l_size)) * jf(jd(0.5))))))), jfm); }
            }
        }
    }
    return 0;
}
GDInstruction__m_reflect_1 :: proc(this: i64, p_factory: i64) -> i64 {
    l_factory: i64 = p_factory;
    jfm := jr_enter();
    jbody: {
        jm_collect_2(this, (jx(jm_p_1(this, 5)) or_break jbody), GDInstruction__uget_selection(this));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if jr_tv(jt((jx(jm_isEmpty_0(GDInstruction__uget_selection(this))) or_break jbody)), jfm) {
            { return 0; }
        }
        l_surface: i64 = jm_getYP_0((jx(jm_get_1(GDInstruction__uget_selection(this), 0)) or_break jbody));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_collect_2(this, (jx(jm_p_1(this, 2)) or_break jbody), GDInstruction__uget_selection(this));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if true {
            GDInstruction__uset_selected(this, 0); jr_tpop(jfm);
            jfirst_142 := true;
            for {
                if !jfirst_142 {
                    GDInstruction__uset_selected(this, ji(GDInstruction__uget_selected(this) + 1)); jr_tpop(jfm);
                }
                jfirst_142 = false;
                if !jr_tv(jt(jb(GDInstruction__uget_selected(this) < (jx(jm_size_0(GDInstruction__uget_selection(this))) or_break jbody))), jfm) { break; }
            l_source: i64 = jr_own(jm_get_1(GDInstruction__uget_selection(this), GDInstruction__uget_selected(this))); defer jr_ldrop(&l_source);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            if jr_tv(jt((jx(jm_isDestroyed_0(l_source)) or_break jbody)), jfm) {
                { continue; }
            }
            if jr_tv(jt(jnot((jx(jm_containsKey_1((jx(jgetf_reflections(GDInstruction__uget_state(this))) or_break jbody), l_source)) or_break jbody))), jfm) {
                jm_put_2((jx(jgetf_reflections(GDInstruction__uget_state(this))) or_break jbody), l_source, (jx(HashMap__new_0()) or_break jbody));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
            }
            l_copies: i64 = jr_own(jm_get_1((jx(jgetf_reflections(GDInstruction__uget_state(this))) or_break jbody), l_source)); defer jr_ldrop(&l_copies);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            l_target: i64 = jr_own(jm_p_1(this, 1)); defer jr_ldrop(&l_target);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            l_x: i64 = jm_getXP_0(l_source);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            l_y: i64 = ji(ji(ji(ji(2 * l_surface) - jm_getYP_0(l_source)) - (jx(jgetf_height(jgetf_gdObject(l_source))) or_break jbody)) + jr_d2i(jm_n_1(this, 3)));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            if jr_tv(jt(jb(jt(jnot((jx(jm_containsKey_1(l_copies, l_target)) or_break jbody))) || jt((jx(jm_isDestroyed_0((jx(jm_get_1(l_copies, l_target)) or_break jbody))) or_break jbody)))), jfm) {
                jm_put_2(l_copies, l_target, (jx(jm_create_4(l_factory, GDInstruction__uget_state(this), l_x, l_y, (jx(jm_s_1(this, 7)) or_break jbody))) or_break jbody));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
            }
            l_mirror: i64 = jr_own(jm_get_1(l_copies, l_target)); defer jr_ldrop(&l_mirror);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            if jr_tv(jt(jb(jt((jx(jm_equals_1(jr_str("yes"), (jx(jm_p_1(this, 8)) or_break jbody))) or_break jbody)) || jt((jx(jm_equals_1(jr_str("true"), (jx(jm_p_1(this, 8)) or_break jbody))) or_break jbody)))), jfm) {
                jm_setDestroyed_1(l_mirror, 1);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                jm_remove_1(l_copies, l_target);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                { continue; }
            }
            jm_setVisible_1(l_mirror, jb(jt((jx(jm_isVisible_0(l_source)) or_break jbody)) && jt(jb(jf(jl2d(l_y)) >= jf(jd(jf((jx(jl2d(jm_getYP_0(l_source))) or_break jbody)) + jf((jx(jm_n_1(this, 9)) or_break jbody))))))));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jm_reflect_4(l_mirror, l_source, l_x, l_y, jr_d2i((jx(jm_n_1(this, 4)) or_break jbody)));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            }
        }
        { return 1; }
    }
    return 0;
}
GDInstruction__m_bounce_1 :: proc(this: i64, p_layer: i64) -> i64 {
    l_layer: i64 = jr_own(p_layer); defer jr_ldrop(&l_layer);
    jfm := jr_enter();
    jbody: {
        l_obstacles: i64 = jr_own(ArrayList__new_0()); defer jr_ldrop(&l_obstacles);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_collect_2(this, (jx(jm_p_1(this, 2)) or_break jbody), l_obstacles);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if true {
            jiterable_143 := jr_own(l_obstacles); defer jr_ldrop(&jiterable_143); jr_tpop(jfm);
            jiterator_143 := jr_own(jm_iterator_0(jiterable_143)); defer jr_ldrop(&jiterator_143); jr_tpop(jfm);
            for jexc == 0 && jr_tv(jm_hasNext_0(jiterator_143), jfm) != 0 {
                l_obstacle: i64 = jr_own(jm_next_0(jiterator_143)); defer jr_ldrop(&l_obstacle); jr_tpop(jfm);
                if jexc != 0 { break; }
            if jr_tv(jt(jb(jt(jb(l_obstacle == l_layer)) || jt((jx(jm_isDestroyed_0(l_obstacle)) or_break jbody)))), jfm) {
                { continue; }
            }
            if jr_tv(jt(jb((jx(jgetf_field(l_obstacle)) or_break jbody) != (jx(GDMarchingField__sget_EMPTY()) or_break jbody))), jfm) {
                l_shift: i64 = jr_own(jr_newArray(2)); defer jr_ldrop(&l_shift);
                jr_tpop(jfm);
                if jr_tv(jt(jnot((jx(GDInstruction__s_fieldContact_3((jx(jgetf_field(l_obstacle)) or_break jbody), l_layer, l_shift)) or_break jbody))), jfm) {
                    { continue; }
                }
                l_horizontal: i64 = jb(jf(jr_aget(l_shift, 0)) != jf(jd(0.0)));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                l_sign: i64 = ((-1) if jt(jb(jf(((jr_aget(l_shift, 0) if jt(l_horizontal) else jr_aget(l_shift, 1)))) < jf(jd(0.0)))) else 1);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                if jr_tv(jt(l_horizontal), jfm) {
                    l_value: i64 = jm_getUnscaled_0((jx(jm_getVelocityXBasicDecimalP_0((jx(jm_getVelocityProperties_0(l_layer)) or_break jbody))) or_break jbody));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    jm_setint_1((jx(jm_getVelocityXBasicDecimalP_0((jx(jm_getVelocityProperties_0(l_layer)) or_break jbody))) or_break jbody), ji(l_sign * ji(jr_labs(l_value))));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                } else {
                    l_value: i64 = jm_getUnscaled_0((jx(jm_getVelocityYBasicDecimalP_0((jx(jm_getVelocityProperties_0(l_layer)) or_break jbody))) or_break jbody));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    jm_setint_1((jx(jm_getVelocityYBasicDecimalP_0((jx(jm_getVelocityProperties_0(l_layer)) or_break jbody))) or_break jbody), ji(l_sign * ji(jr_labs(l_value))));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                }
                jm_reflect_3((jx(jgetf_eventForces(GDInstruction__uget_state(this))) or_break jbody), l_layer, l_horizontal, l_sign);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                jm_setPosition_3(l_layer, ji(jm_getXP_0(l_layer) + jr_d2i((jx(jr_aget(l_shift, 0)) or_break jbody))), ji(jm_getYP_0(l_layer) + jr_d2i((jx(jr_aget(l_shift, 1)) or_break jbody))), (jx(jm_getZP_0(l_layer)) or_break jbody));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                jsetf_forceAngle((jx(jgetf_gdObject(l_layer)) or_break jbody), (jx(jm_linearVelocityAngle_0(l_layer)) or_break jbody));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                jm_updateGDObject_1(l_layer, 0);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                { break; }
            }
            if jr_tv(jt(jb(jt(jb(jt(jb(jt((jx(jgetf_orbitSurface(jgetf_gdObject(l_obstacle))) or_break jbody)) && jt(jb((jx(jm_Angle_0((jx(jgetf_gdObject(l_layer)) or_break jbody))) or_break jbody) == 0)))) && jt(jb(jf((jx(jm_speed_1((jx(jgetf_eventForces(GDInstruction__uget_state(this))) or_break jbody), l_layer)) or_break jbody)) > jf(jd(0.0)))))) && jt((jx(jm_equals_1(GDInstruction__uget_type(this), jr_str("Bounce::Bounce::BounceOff"))) or_break jbody)))), jfm) {
                l_contact: i64 = jr_own(jr_newArray(3)); defer jr_ldrop(&l_contact);
                jr_tpop(jfm);
                if jr_tv(jt(jnot((jx(GDInstruction__s_orbitContact_3(jgetf_gdObject(l_obstacle), (jx(jgetf_gdObject(l_layer)) or_break jbody), l_contact)) or_break jbody))), jfm) {
                    { continue; }
                }
                jm_reflectNormal_3(jgetf_eventForces(GDInstruction__uget_state(this)), l_layer, jr_aget(l_contact, 0), (jx(jr_aget(l_contact, 1)) or_break jbody));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                jm_setPosition_3(l_layer, ji(jm_getXP_0(l_layer) + ji(Math__s_round_1(jd(jf(jr_aget(l_contact, 0)) * jf((jx(jr_aget(l_contact, 2)) or_break jbody)))))), ji(jm_getYP_0(l_layer) + ji(Math__s_round_1(jd(jf(jr_aget(l_contact, 1)) * jf((jx(jr_aget(l_contact, 2)) or_break jbody)))))), (jx(jm_getZP_0(l_layer)) or_break jbody));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                jm_updateGDObject_1(l_layer, 0);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                { break; }
            }
            l_dx: i64 = ji(jr_lmin((jx(jm_getX2_0(l_layer)) or_break jbody), (jx(jm_getX2_0(l_obstacle)) or_break jbody)) - jr_lmax((jx(jm_getXP_0(l_layer)) or_break jbody), jm_getXP_0(l_obstacle)));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            l_dy: i64 = ji(jr_lmin((jx(jm_getY2_0(l_layer)) or_break jbody), (jx(jm_getY2_0(l_obstacle)) or_break jbody)) - jr_lmax((jx(jm_getYP_0(l_layer)) or_break jbody), jm_getYP_0(l_obstacle)));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            if jr_tv(jt(jb(jt(jb(l_dx < 0)) || jt(jb(l_dy < 0)))), jfm) {
                { continue; }
            }
            l_horizontal: i64 = jb(jt((jx(jm_endsWith_1(GDInstruction__uget_type(this), jr_str("Horizontally"))) or_break jbody)) || jt((jb(jt(jnot(jm_endsWith_1(GDInstruction__uget_type(this), jr_str("Vertically")))) && jt(jb(l_dx < l_dy))))));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            l_x: i64 = jm_getXP_0(l_layer);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            l_y: i64 = jm_getYP_0(l_layer);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            if jr_tv(jt(l_horizontal), jfm) {
                l_sign: i64 = ((-1) if jt(jb(ji(l_x + (jx(jm_getX2_0(l_layer)) or_break jbody)) < ji((jx(jm_getXP_0(l_obstacle)) or_break jbody) + jm_getX2_0(l_obstacle)))) else 1);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                l_value: i64 = jm_getUnscaled_0((jx(jm_getVelocityXBasicDecimalP_0((jx(jm_getVelocityProperties_0(l_layer)) or_break jbody))) or_break jbody));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                jm_setint_1((jx(jm_getVelocityXBasicDecimalP_0((jx(jm_getVelocityProperties_0(l_layer)) or_break jbody))) or_break jbody), ji(l_sign * ji(jr_labs(l_value))));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                jm_reflect_3((jx(jgetf_eventForces(GDInstruction__uget_state(this))) or_break jbody), l_layer, 1, l_sign);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                jm_setPosition_3(l_layer, ji(l_x + ji(l_sign * (ji(l_dx + 1)))), l_y, (jx(jm_getZP_0(l_layer)) or_break jbody));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
            } else {
                l_sign: i64 = ((-1) if jt(jb(ji(l_y + (jx(jm_getY2_0(l_layer)) or_break jbody)) < ji((jx(jm_getYP_0(l_obstacle)) or_break jbody) + jm_getY2_0(l_obstacle)))) else 1);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                l_value: i64 = jm_getUnscaled_0((jx(jm_getVelocityYBasicDecimalP_0((jx(jm_getVelocityProperties_0(l_layer)) or_break jbody))) or_break jbody));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                jm_setint_1((jx(jm_getVelocityYBasicDecimalP_0((jx(jm_getVelocityProperties_0(l_layer)) or_break jbody))) or_break jbody), ji(l_sign * ji(jr_labs(l_value))));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                jm_reflect_3((jx(jgetf_eventForces(GDInstruction__uget_state(this))) or_break jbody), l_layer, 0, l_sign);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                jm_setPosition_3(l_layer, l_x, ji(l_y + ji(l_sign * (ji(l_dy + 1)))), (jx(jm_getZP_0(l_layer)) or_break jbody));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
            }
            jsetf_forceAngle((jx(jgetf_gdObject(l_layer)) or_break jbody), (jx(jm_linearVelocityAngle_0(l_layer)) or_break jbody));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jm_updateGDObject_1(l_layer, 0);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            { break; }
            }
        }
        if jexc != 0 { return 0; }
    }
    return 0;
}
GDInstruction__m_speedValue_2 :: proc(this: i64, p_current: i64, p_operator: i64) -> i64 {
    l_current: i64 = p_current;
    l_operator: i64 = p_operator;
    jfm := jr_enter();
    jbody: {
        l_operand: i64 = jm_n_1(this, ji(l_operator + 1));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jsw_144: {
            jswitch_144 := jr_own((jx(jm_p_1(this, l_operator)) or_break jbody)); defer jr_ldrop(&jswitch_144); jr_tpop(jfm);
            if jr_seq(jswitch_144, jr_str("+")) {
                { return jr_tv(jd(jf(l_current) + jf(l_operand)), jfm); }
            } else if jr_seq(jswitch_144, jr_str("-")) {
                { return jr_tv(jd(jf(l_current) - jf(l_operand)), jfm); }
            } else if jr_seq(jswitch_144, jr_str("*")) {
                { return jr_tv(jd(jf(l_current) * jf(l_operand)), jfm); }
            } else if jr_seq(jswitch_144, jr_str("/")) {
                { return jr_tv((l_current if jt(jb(jf(l_operand) == jf(jd(0.0)))) else jd(jf(l_current) / jf(l_operand))), jfm); }
            } else {
                { return jr_tv(l_operand, jfm); }
            }
        }
    }
    return 0;
}
GDInstruction__m_spawn_3 :: proc(this: i64, p_index: i64, p_picked: i64, p_target: i64) -> i64 {
    l_index: i64 = p_index;
    l_picked: i64 = p_picked;
    l_target: i64 = p_target;
    jfm := jr_enter();
        jr_aset(GDInstruction__uget_spawnTarget(this), 0, l_target);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        { return jr_tv(jm_execute_2(this, l_index, l_picked), jfm); }
    return 0;
}
GDInstruction__s_moveStackRange_5 :: proc(p_destination: i64, p_height: i64, p_source: i64, p_lower: i64, p_upper: i64) -> i64 {
    if GDInstruction__sinit != 1 { GDInstruction__clinit(); if jexc != 0 { return 0; } }
    l_destination: i64 = p_destination;
    l_height: i64 = p_height;
    l_source: i64 = p_source;
    l_lower: i64 = p_lower;
    l_upper: i64 = p_upper;
    jfm := jr_enter();
    jbody: {
        l_first: i64 = jr_lmax(0, l_lower);
        jr_tpop(jfm);
        l_last: i64 = jr_lmin(l_upper, ji(jm_size_0(l_source) - 1));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if jr_tv(jt(jb(l_first > l_last)), jfm) {
            { return 0; }
        }
        l_position: i64 = (jr_lmax(0, ji(jm_size_0(l_destination) + l_height)) if jt(jb(l_height < 0)) else jr_lmin(l_height, jm_size_0(l_destination)));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_moved: i64 = jr_own(jr_copyInto(ArrayList__new_0(), (jx(jm_subList_2(l_source, l_first, ji(l_last + 1))) or_break jbody))); defer jr_ldrop(&l_moved);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_clear_0((jx(jm_subList_2(l_source, l_first, ji(l_last + 1))) or_break jbody));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_addAll_2(l_destination, jr_lmin(l_position, (jx(jm_size_0(l_destination)) or_break jbody)), l_moved);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
    }
    return 0;
}
GDInstruction__m_change_1 :: proc(this: i64, p_layer: i64) -> i64 {
    l_layer: i64 = jr_own(p_layer); defer jr_ldrop(&l_layer);
    jfm := jr_enter();
    jbody: {
        if jr_tv(jt(jb(jt(jb((jx(jgetf_strokeSurface(l_layer)) or_break jbody) != (jx(GDStrokeSurface__sget_EMPTY()) or_break jbody))) && jt((jx(jm_startsWith_1(GDInstruction__uget_type(this), jr_str("PrimitiveDrawing::"))) or_break jbody)))), jfm) {
            l_surface: i64 = jr_own(jgetf_strokeSurface(l_layer)); defer jr_ldrop(&l_surface);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jsw_145: {
                jswitch_145 := jr_own(GDInstruction__uget_type(this)); defer jr_ldrop(&jswitch_145); jr_tpop(jfm);
                l_centerX: i64 = 0;
                        l_centerY: i64 = 0;
                        if jr_seq(jswitch_145, jr_str("PrimitiveDrawing::Drawer::ClearShapes")) {
                    jm_clear_0(l_surface);
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    { return 0; }
                } else if jr_seq(jswitch_145, jr_str("PrimitiveDrawing::OutlineColor")) || jr_seq(jswitch_145, jr_str("PrimitiveDrawing::FillColor")) {
                    jm_setColor_1(l_surface, (jx(GDRichText__s_rgb_1((jx(jm_s_1(this, 1)) or_break jbody))) or_break jbody));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    { return 0; }
                } else if jr_seq(jswitch_145, jr_str("PrimitiveDrawing::LineV2")) {
                    if true {
                        l_x: i64 = jm_n_1(this, 3);
                        jr_tpop(jfm);
                        if jexc != 0 { return 0; }
                        l_y: i64 = jm_n_1(this, 4);
                        jr_tpop(jfm);
                        if jexc != 0 { return 0; }
                        l_start: i64 = jb(jt(jb((jx(jm_width_0(l_surface)) or_break jbody) == 0)) && jt(jb(jm_pressNumber_0(GDInstruction__uget_state(this)) > 0)));
                        jr_tpop(jfm);
                        if jexc != 0 { return 0; }
                        l_priorX: i64 = (l_x if jt(l_start) else jm_n_1(this, 1));
                        jr_tpop(jfm);
                        if jexc != 0 { return 0; }
                        l_priorY: i64 = (l_y if jt(l_start) else jm_n_1(this, 2));
                        jr_tpop(jfm);
                        if jexc != 0 { return 0; }
                        jm_stroke_5(l_surface, jd(jf(l_priorX) - jf((jx(jl2d(jm_getXP_0(l_layer))) or_break jbody))), jd(jf(l_priorY) - jf((jx(jl2d(jm_getYP_0(l_layer))) or_break jbody))), jd(jf(l_x) - jf((jx(jl2d(jm_getXP_0(l_layer))) or_break jbody))), jd(jf(l_y) - jf((jx(jl2d(jm_getYP_0(l_layer))) or_break jbody))), (jx(jm_n_1(this, 5)) or_break jbody));
                        jr_tpop(jfm);
                        if jexc != 0 { return 0; }
                        { return 0; }
                    }
                } else if jr_seq(jswitch_145, jr_str("PrimitiveDrawing::Circle")) {
                    l_centerX = jd(jf((jx(jm_n_1(this, 1)) or_break jbody)) - jf(jl2d(jm_getXP_0(l_layer))));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    l_centerY = jd(jf((jx(jm_n_1(this, 2)) or_break jbody)) - jf(jl2d(jm_getYP_0(l_layer))));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    jm_stroke_5(l_surface, l_centerX, l_centerY, l_centerX, l_centerY, jd(jf(jd(2.0)) * jf((jx(jm_n_1(this, 3)) or_break jbody))));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    { return 0; }
                } else {
                    { break jsw_145; }
                }
            }
        }
        if jr_tv(jt(jb(jt(jb(GDInstruction__uget_fieldCellWidth(this) > 0)) && jt(jb((jx(jgetf_field(l_layer)) or_break jbody) == (jx(GDMarchingField__sget_EMPTY()) or_break jbody))))), jfm) {
            jm_initField_4(l_layer, (jx(jm_SceneWindowWidth_0(GDInstruction__uget_util(this))) or_break jbody), (jx(jm_SceneWindowHeight_0(GDInstruction__uget_util(this))) or_break jbody), GDInstruction__uget_fieldCellWidth(this), GDInstruction__uget_fieldCellHeight(this));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jm_setInterpolated_1((jx(jgetf_field(l_layer)) or_break jbody), 1);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jm_setFill_4((jx(jgetf_field(l_layer)) or_break jbody), 255, 255, 255, 255);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
        if jr_tv(jt((jx(jm_startsWith_1(GDInstruction__uget_type(this), jr_str("Flash::Flash"))) or_break jbody)), jfm) {
            l_kind: i64 = jr_own(jm_substring_2(GDInstruction__uget_type(this), 7, (jx(jm_lastIndexOf_1(GDInstruction__uget_type(this), jr_str("::"))) or_break jbody))); defer jr_ldrop(&l_kind);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            l_flash: i64 = jr_own(jm_flash_4(GDInstruction__uget_state(this), l_layer, (jx(jm_p_1(this, 1)) or_break jbody), l_kind, jd(0.1))); defer jr_ldrop(&l_flash);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            if jr_tv(jt((jx(jm_endsWith_1(GDInstruction__uget_type(this), jr_str("::Stop"))) or_break jbody)), jfm) {
                jm_stop_2(l_flash, l_layer, GDInstruction__uget_state(this));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
            } else if jr_tv(jt((jx(jm_endsWith_1(GDInstruction__uget_type(this), jr_str("::SetHalfPeriodTime"))) or_break jbody)), jfm) {
                jm_period_1(l_flash, (jx(jm_adjusted_2(this, (jx(jm_period_0(l_flash)) or_break jbody), 2)) or_break jbody));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
            } else if jr_tv(jt((jx(jm_endsWith_1(GDInstruction__uget_type(this), jr_str("::Flash"))) or_break jbody)), jfm) {
                l_opacity: i64 = jm_equals_1(l_kind, jr_str("FlashOpacity"));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                jm_start_6(l_flash, l_layer, GDInstruction__uget_state(this), (jx(jm_n_1(this, (3 if jt(l_opacity) else 2))) or_break jbody), ((jx(jm_createTint_1(GDInstruction__uget_util(this), (jx(GDInstruction__s_tintColor_1((jx(jm_s_1(this, 3)) or_break jbody))) or_break jbody))) or_break jbody) if jt((jx(jm_equals_1(l_kind, jr_str("FlashColor"))) or_break jbody)) else (jx(jgetf_basicColor(jgetf_gdObject(l_layer))) or_break jbody)), ((jx(jm_n_1(this, 4)) or_break jbody) if jt(l_opacity) else jd(0.0)), ((jx(jm_s_1(this, 3)) or_break jbody) if jt((jx(jm_equals_1(l_kind, jr_str("FlashEffect"))) or_break jbody)) else jr_str("")));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
            }
            { return 0; }
        }
        jsw_146: {
            jswitch_146 := jr_own(GDInstruction__uget_type(this)); defer jr_ldrop(&jswitch_146); jr_tpop(jfm);
            l_priorId: i64 = 0;
                    l_playerId: i64 = 0;
                    l_additions: i64 = 0; defer jr_ldrop(&l_additions);
                    l_stack: i64 = 0; defer jr_ldrop(&l_stack);
                    l_removals: i64 = 0; defer jr_ldrop(&l_removals);
                    l_owner: i64 = 0; defer jr_ldrop(&l_owner);
                    l_legacyFlip: i64 = 0;
                    l_flip: i64 = 0;
                    l_diskX: i64 = 0;
                    l_diskY: i64 = 0;
                    l_absolute: i64 = 0;
                    l_shiftX: i64 = 0;
                    l_shiftY: i64 = 0;
                    l_jointId: i64 = 0;
                    l_output: i64 = 0; defer jr_ldrop(&l_output);
                    l_handle: i64 = 0;
                    l_joint: i64 = 0;
                    l_physics: i64 = 0; defer jr_ldrop(&l_physics);
                    l_velocityX: i64 = 0;
                    l_v: i64 = 0;
                    l_radians: i64 = 0;
                    l_velocity: i64 = 0;
                    l_forceAngleRadians: i64 = 0;
                    l_magnitude: i64 = 0;
                    l_enabled: i64 = 0;
                    l_speedSetting: i64 = 0;
                    l_motionSetting: i64 = 0;
                    l_x: i64 = 0;
                    l_y: i64 = 0;
                    l_duration: i64 = 0;
                    l_animationOperand: i64 = 0;
                    l_oldAnimation: i64 = 0;
                    l_change: i64 = 0;
                    l_nextAnimation: i64 = 0;
                    l_nameIndex: i64 = 0;
                    l_nextX: i64 = 0;
                    l_nextY: i64 = 0;
                    l_horizontal: i64 = 0;
                    l_current: i64 = 0;
                    l_operand: i64 = 0;
                    l_result: i64 = 0;
                    l_field: i64 = 0; defer jr_ldrop(&l_field);
                    l_number: i64 = 0;
                    l_priorNumber: i64 = 0;
                    l_updated: i64 = 0;
                    l_scaleValue: i64 = 0;
                    l_starPath: i64 = 0; defer jr_ldrop(&l_starPath);
                    l_stars: i64 = 0; defer jr_ldrop(&l_stars);
                    l_operandZ: i64 = 0;
                    l_hitArgs: i64 = 0; defer jr_ldrop(&l_hitArgs);
                    l_healthArgs: i64 = 0; defer jr_ldrop(&l_healthArgs);
                    l_magnets: i64 = 0; defer jr_ldrop(&l_magnets);
                    l_magnet: i64 = 0; defer jr_ldrop(&l_magnet);
                    l_magneticX: i64 = 0;
                    l_magneticY: i64 = 0;
                    l_separation: i64 = 0;
                    l_destinations: i64 = 0; defer jr_ldrop(&l_destinations);
                    l_target: i64 = 0; defer jr_ldrop(&l_target);
                    l_heading: i64 = 0;
                    l_forceX: i64 = 0;
                    l_forceY: i64 = 0;
                    l_walking: i64 = 0;
                    l_navigating: i64 = 0;
                    l_fromAngle: i64 = 0;
                    l_angleDistance: i64 = 0;
                    l_turnLimit: i64 = 0;
                    l_barriers: i64 = 0; defer jr_ldrop(&l_barriers);
                    l_aimX: i64 = 0;
                    l_aimY: i64 = 0;
                    l_dx: i64 = 0;
                    l_dy: i64 = 0;
                    l_setting: i64 = 0; defer jr_ldrop(&l_setting);
                    l_inputValue: i64 = 0;
                    l_tint: i64 = 0;
                    l_changeWidth: i64 = 0;
                    l_dimension: i64 = 0;
                    l_operatorIndex: i64 = 0;
                    l_value: i64 = 0;
                    l_opacity: i64 = 0;
                    l_scale: i64 = 0;
                    l_delta: i64 = 0;
                    l_previous: i64 = 0;
                    l_prefix: i64 = 0; defer jr_ldrop(&l_prefix);
                    l_bases: i64 = 0; defer jr_ldrop(&l_bases);
                    l_effect: i64 = 0; defer jr_ldrop(&l_effect);
                    l_effects: i64 = 0; defer jr_ldrop(&l_effects);
                    if jr_seq(jswitch_146, jr_str("PlayingCard::PlayingCard::SetCardId")) {
                jm_setCardId_3(this, l_layer, (jx(jm_p_1(this, 1)) or_break jbody), (jx(jm_n_1(this, 2)) or_break jbody));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                { break jsw_146; }
            } else if jr_seq(jswitch_146, jr_str("GamepadTester::GamepadTester::SetPlayerId")) {
                l_priorId = (1 if jt(jb(jr_alen(jgetf_gamepadTester(l_layer)) == 0)) else jgetf_player(jr_aget(jgetf_gamepadTester(l_layer), 0)));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                l_playerId = jr_d2i(jm_adjusted_2(this, jl2d(l_priorId), 1));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                jsetf_gamepadTester(l_layer, jr_arrayOfR([]i64{(jx(GDGamepadTester__new_7(GDInstruction__uget_state(this), l_playerId, GDInstruction__uget_testerControls(this), GDInstruction__uget_testerWidth(this), GDInstruction__uget_testerHeight(this), GDInstruction__uget_testerSceneWidth(this), GDInstruction__uget_testerSceneHeight(this))) or_break jbody)}));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                jm_setTextGeometry_2(l_layer, GDInstruction__uget_testerWidth(this), GDInstruction__uget_testerHeight(this));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                { break jsw_146; }
            } else if jr_seq(jswitch_146, jr_str("Player::PlayerBehavior::PutBomb")) {
                jm_putBomb_1(this, l_layer);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                { break jsw_146; }
            } else if jr_seq(jswitch_146, jr_str("Player::PlayerBehavior::AllowToWalkOnBomb")) {
                jm_bombContact_2(this, l_layer, 1);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                { break jsw_146; }
            } else if jr_seq(jswitch_146, jr_str("Player::PlayerBehavior::SeparateFromBomb")) {
                jm_bombContact_2(this, l_layer, 0);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                { break jsw_146; }
            } else if jr_seq(jswitch_146, jr_str("ObjectStack::ObjectStack::MoveInto")) {
                if true {
                    l_sources: i64 = jr_own(ArrayList__new_0()); defer jr_ldrop(&l_sources);
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    jm_collect_2(this, (jx(jm_p_1(this, 3)) or_break jbody), l_sources);
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    l_height: i64 = jr_d2i(jm_n_1(this, 2));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    l_lower: i64 = jr_d2i(jm_n_1(this, 5));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    l_upper: i64 = jr_d2i(jm_n_1(this, 6));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    if true {
                        jiterable_147 := jr_own(l_sources); defer jr_ldrop(&jiterable_147); jr_tpop(jfm);
                        jiterator_147 := jr_own(jm_iterator_0(jiterable_147)); defer jr_ldrop(&jiterator_147); jr_tpop(jfm);
                        for jexc == 0 && jr_tv(jm_hasNext_0(jiterator_147), jfm) != 0 {
                            l_source: i64 = jr_own(jm_next_0(jiterator_147)); defer jr_ldrop(&l_source); jr_tpop(jfm);
                            if jexc != 0 { break; }
                        GDInstruction__s_moveStackRange_5((jx(jm_stack_1(GDInstruction__uget_state(this), l_layer)) or_break jbody), l_height, (jx(jm_stack_1(GDInstruction__uget_state(this), l_source)) or_break jbody), l_lower, l_upper);
                        jr_tpop(jfm);
                        if jexc != 0 { return 0; }
                        }
                    }
                    if jexc != 0 { return 0; }
                    { break jsw_146; }
                }
            } else if jr_seq(jswitch_146, jr_str("ObjectStack::ObjectStack::AddOnTop")) {
                jr_lset(&l_additions, ArrayList__new_0());
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                jm_collect_2(this, (jx(jm_p_1(this, 2)) or_break jbody), l_additions);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                if jr_tv(jt(jb(jt(GDInstruction__uget_newestStackMember(this)) && jt(jb((jx(jm_size_0(l_additions)) or_break jbody) > 1)))), jfm) {
                    jm_clear_0((jx(jm_subList_2(l_additions, 0, ji((jx(jm_size_0(l_additions)) or_break jbody) - 1))) or_break jbody));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                }
                jr_lset(&l_stack, jm_stack_1(GDInstruction__uget_state(this), l_layer));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                if true {
                    jiterable_148 := jr_own(l_additions); defer jr_ldrop(&jiterable_148); jr_tpop(jfm);
                    jiterator_148 := jr_own(jm_iterator_0(jiterable_148)); defer jr_ldrop(&jiterator_148); jr_tpop(jfm);
                    for jexc == 0 && jr_tv(jm_hasNext_0(jiterator_148), jfm) != 0 {
                        l_addition: i64 = jr_own(jm_next_0(jiterator_148)); defer jr_ldrop(&l_addition); jr_tpop(jfm);
                        if jexc != 0 { break; }
                    if jr_tv(jt(jnot((jx(jm_contains_1(l_stack, l_addition)) or_break jbody))), jfm) {
                        jm_add_1(l_stack, l_addition);
                        jr_tpop(jfm);
                        if jexc != 0 { return 0; }
                    }
                    }
                }
                if jexc != 0 { return 0; }
                { break jsw_146; }
            } else if jr_seq(jswitch_146, jr_str("ObjectStack::ObjectStack::Remove")) {
                jr_lset(&l_removals, ArrayList__new_0());
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                jm_collect_2(this, (jx(jm_p_1(this, 2)) or_break jbody), l_removals);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                jm_removeAll_1((jx(jm_stack_1(GDInstruction__uget_state(this), l_layer)) or_break jbody), l_removals);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                { break jsw_146; }
            } else if jr_seq(jswitch_146, jr_str("ObjectStack::ObjectStack::Clear")) {
                jm_clear_0((jx(jm_stack_1(GDInstruction__uget_state(this), l_layer)) or_break jbody));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                { break jsw_146; }
            } else if jr_seq(jswitch_146, jr_str("ObjectStack::ObjectStack::Shuffle")) {
                if true {
                    l_cards: i64 = jr_own(jm_stack_1(GDInstruction__uget_state(this), l_layer)); defer jr_ldrop(&l_cards);
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    if true {
                        l_i: i64 = ji(jm_size_0(l_cards) - 1); jr_tpop(jfm);
                        if jexc != 0 { return 0; }
                        jfirst_149 := true;
                        for {
                            if !jfirst_149 {
                                l_i = ji(l_i - 1); jr_tpop(jfm);
                            }
                            jfirst_149 = false;
                            if !jr_tv(jt(jb(l_i > 0)), jfm) { break; }
                        l_otherIndex: i64 = jr_d2i((jd(jf(Math__s_random_0()) * jf(jl2d((ji(l_i + 1)))))));
                        jr_tpop(jfm);
                        l_card: i64 = jr_own(jm_get_1(l_cards, l_i)); defer jr_ldrop(&l_card);
                        jr_tpop(jfm);
                        if jexc != 0 { return 0; }
                        jm_set_2(l_cards, l_i, (jx(jm_get_1(l_cards, l_otherIndex)) or_break jbody));
                        jr_tpop(jfm);
                        if jexc != 0 { return 0; }
                        jm_set_2(l_cards, l_otherIndex, l_card);
                        jr_tpop(jfm);
                        if jexc != 0 { return 0; }
                        }
                    }
                    { break jsw_146; }
                }
            } else if jr_seq(jswitch_146, jr_str("ThreeDFlip::ThreeDFlip::Flip")) {
                jsetf_scaleX(jgetf_gdObject(l_layer), jd(-jf((jx(jgetf_scaleX(jgetf_gdObject(l_layer))) or_break jbody))));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                { break jsw_146; }
            } else if jr_seq(jswitch_146, jr_str("ThreeDFlip::ThreeDFlip::FlipToSecond")) {
                jm_flip_2(GDInstruction__uget_state(this), l_layer, jb(jt((jx(jm_equals_1(jr_str("yes"), (jx(jm_p_1(this, 2)) or_break jbody))) or_break jbody)) || jt((jx(jm_equals_1(jr_str("true"), (jx(jm_p_1(this, 2)) or_break jbody))) or_break jbody))));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                { break jsw_146; }
            } else if jr_seq(jswitch_146, jr_str("ObjectSpawner::ObjectSpawner::SetSpawnerCapacity")) {
                jr_lset(&l_owner, jm_spawner_1(GDInstruction__uget_state(this), l_layer));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                jsetf_capacity(l_owner, jr_d2i((jx(jm_adjusted_2(this, (jx(jl2d(jgetf_capacity(l_owner))) or_break jbody), 2)) or_break jbody)));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                { break jsw_146; }
            } else if jr_seq(jswitch_146, jr_str("ObjectSpawner::ObjectSpawner::SetSpawnPeriod")) {
                jsetf_period((jx(jm_spawner_1(GDInstruction__uget_state(this), l_layer)) or_break jbody), jr_dmax(jd(0.0), (jx(jm_n_1(this, 2)) or_break jbody)));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                { break jsw_146; }
            } else if jr_seq(jswitch_146, jr_str("ObjectSpawner::ObjectSpawner::SpawnObject")) {
                jm_spawn_3(jm_spawner_1(GDInstruction__uget_state(this), l_layer), GDInstruction__uget_state(this), l_layer, (jx(jr_aget(GDInstruction__uget_spawnTarget(this), 0)) or_break jbody));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                { break jsw_146; }
            } else if jr_seq(jswitch_146, jr_str("FlipX")) {
                l_legacyFlip = jb(jt(jb(jt((jx(jm_equals_1(jr_str("yes"), (jx(jm_p_1(this, 1)) or_break jbody))) or_break jbody)) || jt((jx(jm_equals_1(jr_str("oui"), (jx(jm_p_1(this, 1)) or_break jbody))) or_break jbody)))) || jt(Boolean__s_parseBoolean_1((jx(jm_p_1(this, 1)) or_break jbody))));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                jsetf_scaleX(jgetf_gdObject(l_layer), jd2f(jd(jf(jr_dabs((jx(jgetf_scaleX(jgetf_gdObject(l_layer))) or_break jbody))) * jf(jd2f(jl2d((((-1) if jt(l_legacyFlip) else 1))))))));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                { break jsw_146; }
            } else if jr_seq(jswitch_146, jr_str("FlippableCapability::FlippableBehavior::FlipX")) || jr_seq(jswitch_146, jr_str("FlippableCapability::FlippableBehavior::FlipY")) {
                l_flip = jb(jt(jb(jt((jx(jm_equals_1(jr_str("yes"), (jx(jm_p_1(this, 2)) or_break jbody))) or_break jbody)) || jt((jx(jm_equals_1(jr_str("oui"), (jx(jm_p_1(this, 2)) or_break jbody))) or_break jbody)))) || jt(Boolean__s_parseBoolean_1((jx(jm_p_1(this, 2)) or_break jbody))));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                if jr_tv(jt((jx(jm_endsWith_1(GDInstruction__uget_type(this), jr_str("FlipY"))) or_break jbody)), jfm) {
                    jsetf_scaleY(jgetf_gdObject(l_layer), jd2f(jd(jf(jr_dabs((jx(jgetf_scaleY(jgetf_gdObject(l_layer))) or_break jbody))) * jf(jd2f(jl2d((((-1) if jt(l_flip) else 1))))))));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                } else {
                    jsetf_scaleX(jgetf_gdObject(l_layer), jd2f(jd(jf(jr_dabs((jx(jgetf_scaleX(jgetf_gdObject(l_layer))) or_break jbody))) * jf(jd2f(jl2d((((-1) if jt(l_flip) else 1))))))));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                }
                { break jsw_146; }
            } else if jr_seq(jswitch_146, jr_str("MarchingSquares::MarchingSquaresBehavior::ClearField")) {
                jm_clear_0((jx(jgetf_field(l_layer)) or_break jbody));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                { break jsw_146; }
            } else if jr_seq(jswitch_146, jr_str("MarchingSquares::MarchingSquaresBehavior::SetCellWidth")) {
                jm_setCellSize_2((jx(jgetf_field(l_layer)) or_break jbody), jm_n_1(this, 2), (jx(jm_cellHeight_0((jx(jgetf_field(l_layer)) or_break jbody))) or_break jbody));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                { break jsw_146; }
            } else if jr_seq(jswitch_146, jr_str("MarchingSquares::MarchingSquaresBehavior::SetCellHeight")) {
                jm_setCellSize_2(jgetf_field(l_layer), (jx(jm_cellWidth_0((jx(jgetf_field(l_layer)) or_break jbody))) or_break jbody), (jx(jm_n_1(this, 2)) or_break jbody));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                { break jsw_146; }
            } else if jr_seq(jswitch_146, jr_str("MarchingSquares::MarchingSquaresBehavior::SetFillOutside")) {
                jm_setFillOutside_1((jx(jgetf_field(l_layer)) or_break jbody), (jx(jm_copySetting_1(this, 2)) or_break jbody));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                { break jsw_146; }
            } else if jr_seq(jswitch_146, jr_str("MarchingSquares::MarchingSquaresBehavior::SetThreshold")) {
                jm_setThreshold_1((jx(jgetf_field(l_layer)) or_break jbody), (jx(jm_n_1(this, 2)) or_break jbody));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                { break jsw_146; }
            } else if jr_seq(jswitch_146, jr_str("MarchingSquares::MarchingSquaresBehavior::MergeField")) {
                if true {
                    l_fields: i64 = jr_own(ArrayList__new_0()); defer jr_ldrop(&l_fields);
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    jm_collect_2(this, (jx(jm_p_1(this, 2)) or_break jbody), l_fields);
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    l_operation: i64 = jr_own(jm_s_1(this, 4)); defer jr_ldrop(&l_operation);
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    if true {
                        jiterable_150 := jr_own(l_fields); defer jr_ldrop(&jiterable_150); jr_tpop(jfm);
                        jiterator_150 := jr_own(jm_iterator_0(jiterable_150)); defer jr_ldrop(&jiterator_150); jr_tpop(jfm);
                        for jexc == 0 && jr_tv(jm_hasNext_0(jiterator_150), jfm) != 0 {
                            l_field: i64 = jr_own(jm_next_0(jiterator_150)); defer jr_ldrop(&l_field); jr_tpop(jfm);
                            if jexc != 0 { break; }
                        if jr_tv(jt(jnot((jx(jm_isDestroyed_0(l_field)) or_break jbody))), jfm) {
                            jm_merge_2(jgetf_field(l_layer), (jx(jgetf_field(l_field)) or_break jbody), l_operation);
                            jr_tpop(jfm);
                            if jexc != 0 { return 0; }
                        }
                        }
                    }
                    if jexc != 0 { return 0; }
                    { break jsw_146; }
                }
            } else if jr_seq(jswitch_146, jr_str("MarchingSquares::MarchingSquaresBehavior::TransformField")) {
                jm_transform_2((jx(jgetf_field(l_layer)) or_break jbody), (jx(jm_n_1(this, 2)) or_break jbody), (jx(jm_n_1(this, 3)) or_break jbody));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                { break jsw_146; }
            } else if jr_seq(jswitch_146, jr_str("MarchingSquares::MarchingSquaresBehavior::FloodFrom")) || jr_seq(jswitch_146, jr_str("MarchingSquares::MarchingSquaresBehavior::UpsidedownFloodFrom")) {
                jm_flood_6((jx(jgetf_field(l_layer)) or_break jbody), (jx(jm_n_1(this, 2)) or_break jbody), (jx(jm_n_1(this, 3)) or_break jbody), (jx(jm_n_1(this, 4)) or_break jbody), (jx(jm_n_1(this, 5)) or_break jbody), (jd(0.0) if jt((jx(jm_isEmpty_0((jx(jm_p_1(this, 6)) or_break jbody))) or_break jbody)) else (jx(jm_n_1(this, 6)) or_break jbody)), (jx(jm_endsWith_1(GDInstruction__uget_type(this), jr_str("::UpsidedownFloodFrom"))) or_break jbody));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                { break jsw_146; }
            } else if jr_seq(jswitch_146, jr_str("Territory::Territory::Initialize")) {
                jm_initializeTerritory_1((jx(jgetf_field(l_layer)) or_break jbody), jd(19.0));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                { break jsw_146; }
            } else if jr_seq(jswitch_146, jr_str("PathPainter::PathPainter::DrawPathOnField")) {
                if true {
                    if jr_tv(jt(jnot((jx(jm_containsKey_1((jx(jgetf_fieldPaths(GDInstruction__uget_state(this))) or_break jbody), l_layer)) or_break jbody))), jfm) {
                        { break jsw_146; }
                    }
                    l_fields: i64 = jr_own(ArrayList__new_0()); defer jr_ldrop(&l_fields);
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    jm_collect_2(this, (jx(jm_p_1(this, 2)) or_break jbody), l_fields);
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    if true {
                        jiterable_151 := jr_own(l_fields); defer jr_ldrop(&jiterable_151); jr_tpop(jfm);
                        jiterator_151 := jr_own(jm_iterator_0(jiterable_151)); defer jr_ldrop(&jiterator_151); jr_tpop(jfm);
                        for jexc == 0 && jr_tv(jm_hasNext_0(jiterator_151), jfm) != 0 {
                            l_field: i64 = jr_own(jm_next_0(jiterator_151)); defer jr_ldrop(&l_field); jr_tpop(jfm);
                            if jexc != 0 { break; }
                        if jr_tv(jt(jnot((jx(jm_isDestroyed_0(l_field)) or_break jbody))), jfm) {
                            jm_deposit_1(jm_get_1((jx(jgetf_fieldPaths(GDInstruction__uget_state(this))) or_break jbody), l_layer), (jx(jgetf_field(l_field)) or_break jbody));
                            jr_tpop(jfm);
                            if jexc != 0 { return 0; }
                        }
                        }
                    }
                    if jexc != 0 { return 0; }
                    { break jsw_146; }
                }
            } else if jr_seq(jswitch_146, jr_str("PathPainter::PathPainter::Abort")) || jr_seq(jswitch_146, jr_str("PathPainter::PathPainter::Reset")) {
                if true {
                    if jr_tv(jt(jnot((jx(jm_containsKey_1((jx(jgetf_fieldPaths(GDInstruction__uget_state(this))) or_break jbody), l_layer)) or_break jbody))), jfm) {
                        { break jsw_146; }
                    }
                    l_path: i64 = jr_own(jm_get_1((jx(jgetf_fieldPaths(GDInstruction__uget_state(this))) or_break jbody), l_layer)); defer jr_ldrop(&l_path);
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    l_cursorX: i64 = jm_number_1(this, jr_str("CursorX()"));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    l_cursorY: i64 = jm_number_1(this, jr_str("CursorY()"));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    jm_reset_3(l_path, jb(jt((jx(jm_endsWith_1(GDInstruction__uget_type(this), jr_str("::Reset"))) or_break jbody)) && jt((jx(jm_pointerDown_1(GDInstruction__uget_state(this), jr_str("Left"))) or_break jbody))), l_cursorX, l_cursorY);
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    jm_display_3(l_path, l_layer, l_cursorX, l_cursorY);
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    { break jsw_146; }
                }
            } else if jr_seq(jswitch_146, jr_str("SpriteToggleSwitch::SpriteToggleSwitch::ToggleChecked")) {
                jm_setSwitch_2(GDInstruction__uget_state(this), l_layer, jnot((jx(jm_checked_1(GDInstruction__uget_state(this), l_layer)) or_break jbody)));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                { break jsw_146; }
            } else if jr_seq(jswitch_146, jr_str("MarchingSquares::MarchingSquaresBehavior::ClampField")) {
                jm_clamp_2((jx(jgetf_field(l_layer)) or_break jbody), (jx(jm_n_1(this, 2)) or_break jbody), (jx(jm_n_1(this, 3)) or_break jbody));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                { break jsw_146; }
            } else if jr_seq(jswitch_146, jr_str("MarchingSquares::MarchingSquaresBehavior::SetGridValue")) {
                jm_setGridValue_3((jx(jgetf_field(l_layer)) or_break jbody), jr_d2i((jx(jm_n_1(this, 2)) or_break jbody)), jr_d2i((jx(jm_n_1(this, 3)) or_break jbody)), (jx(jm_n_1(this, 4)) or_break jbody));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                { break jsw_146; }
            } else if jr_seq(jswitch_146, jr_str("MarchingSquares::MarchingSquaresBehavior::AddHill")) {
                jm_hill_7((jx(jgetf_field(l_layer)) or_break jbody), (jx(jm_n_1(this, 2)) or_break jbody), (jx(jm_n_1(this, 3)) or_break jbody), (jx(jm_n_1(this, 4)) or_break jbody), (jx(jm_n_1(this, 5)) or_break jbody), (jx(jm_n_1(this, 6)) or_break jbody), (jx(jm_n_1(this, 7)) or_break jbody), (jx(jm_s_1(this, 8)) or_break jbody));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                { break jsw_146; }
            } else if jr_seq(jswitch_146, jr_str("MarchingSquares::MarchingSquaresBehavior::AddLine")) {
                jm_stroke_7((jx(jgetf_field(l_layer)) or_break jbody), (jx(jm_n_1(this, 2)) or_break jbody), (jx(jm_n_1(this, 3)) or_break jbody), (jx(jm_n_1(this, 4)) or_break jbody), (jx(jm_n_1(this, 5)) or_break jbody), (jx(jm_n_1(this, 6)) or_break jbody), (jx(jm_n_1(this, 7)) or_break jbody), 0);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                { break jsw_146; }
            } else if jr_seq(jswitch_146, jr_str("MarchingSquares::MarchingSquaresBehavior::AddDisk")) || jr_seq(jswitch_146, jr_str("MarchingSquares::MarchingSquaresBehavior::MaskDisk")) {
                l_diskX = jm_n_1(this, 2);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                l_diskY = jm_n_1(this, 3);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                jm_stroke_8((jx(jgetf_field(l_layer)) or_break jbody), l_diskX, l_diskY, l_diskX, l_diskY, (jx(jm_n_1(this, 4)) or_break jbody), (jx(jm_n_1(this, 5)) or_break jbody), (jx(jm_endsWith_1(GDInstruction__uget_type(this), jr_str("MaskDisk"))) or_break jbody), jb(jt((jx(jm_endsWith_1(GDInstruction__uget_type(this), jr_str("AddDisk"))) or_break jbody)) && jt((jx(jm_equals_1(jr_str("Addition"), (jx(jm_s_1(this, 6)) or_break jbody))) or_break jbody))));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                { break jsw_146; }
            } else if jr_seq(jswitch_146, jr_str("MarchingSquares::MarchingSquaresBehavior::DrawField")) {
                jm_draw_0((jx(jgetf_field(l_layer)) or_break jbody));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                { break jsw_146; }
            } else if jr_seq(jswitch_146, jr_str("MarchingSquares::MarchingSquaresBehavior::UpdateHitboxes")) {
                jm_updateHitboxes_0((jx(jgetf_field(l_layer)) or_break jbody));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                { break jsw_146; }
            } else if jr_seq(jswitch_146, jr_str("SnapToGrid::SnapObjectToVirtualGrid")) {
                if true {
                    l_cellWidth: i64 = jm_n_1(this, 2);
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    l_cellHeight: i64 = jm_n_1(this, 3);
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    if jr_tv(jt(jb(jt(jb(jf(l_cellWidth) <= jf(jd(0.0)))) || jt(jb(jf(l_cellHeight) <= jf(jd(0.0)))))), jfm) {
                        { break jsw_146; }
                    }
                    l_offsetX: i64 = jm_n_1(this, 4);
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    l_offsetY: i64 = jm_n_1(this, 5);
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    l_x: i64 = ji(Math__s_round_1(jd(jf(jd(jf(l_cellWidth) * jf(Math__s_floor_1(jd(jf(jd(jf((jd(jf(jl2d(jm_X_0((jx(jgetf_gdObject(l_layer)) or_break jbody)))) - jf(l_offsetX)))) / jf(l_cellWidth))) + jf(jd(0.5))))))) + jf(l_offsetX))));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    l_y: i64 = ji(Math__s_round_1(jd(jf(jd(jf(l_cellHeight) * jf(Math__s_floor_1(jd(jf(jd(jf((jd(jf(jl2d(jm_Y_0((jx(jgetf_gdObject(l_layer)) or_break jbody)))) - jf(l_offsetY)))) / jf(l_cellHeight))) + jf(jd(0.5))))))) + jf(l_offsetY))));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    jm_setPosition_3(l_layer, l_x, l_y, (jx(jm_getZP_0(l_layer)) or_break jbody));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    jm_updateGDObject_1(l_layer, 0);
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    { break jsw_146; }
                }
            } else if jr_seq(jswitch_146, jr_str("PrimitiveDrawing::OutlineOpacity")) {
                if jr_tv(jt(jb(jisa(jclass((jx(jgetf_primitiveDrawing(l_layer)) or_break jbody)), jcid_GDPrimitiveDrawing))), jfm) {
                    l_outline: i64 = jr_own(jgetf_primitiveDrawing(l_layer)); defer jr_ldrop(&l_outline);
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    jsetf_outlineOpacity(l_outline, jr_lmax(0, jr_lmin(255, jr_d2i((jx(jm_adjusted_2(this, (jx(jl2d(jgetf_outlineOpacity(l_outline))) or_break jbody), 1)) or_break jbody)))));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                }
                { break jsw_146; }
            } else if jr_seq(jswitch_146, jr_str("PrimitiveDrawing::OutlineSize")) {
                if jr_tv(jt(jb(jt(GDInstruction__uget_drawingStyle(this)) && jt(jb(jisa(jclass((jx(jgetf_primitiveDrawing(l_layer)) or_break jbody)), jcid_GDPrimitiveDrawing))))), jfm) {
                    l_outlines: i64 = jr_own(jgetf_primitiveDrawing(l_layer)); defer jr_ldrop(&l_outlines);
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    jsetf_outlineSize(l_outlines, jr_lmax(0, jr_d2i((jx(jm_adjusted_2(this, (jx(jl2d(jgetf_outlineSize(l_outlines))) or_break jbody), 1)) or_break jbody))));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    { break jsw_146; }
                }
                jsetf_thickness((jx(jm_control_0(l_layer)) or_break jbody), jr_lmax(0, ji(Math__s_round_1((jx(jm_adjusted_2(this, (jx(jl2d(jgetf_thickness(jm_control_0(l_layer)))) or_break jbody), 1)) or_break jbody)))));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                { break jsw_146; }
            } else if jr_seq(jswitch_146, jr_str("PrimitiveDrawing::Rectangle")) {
                if jr_tv(jt(jb(jt(GDInstruction__uget_drawingStyle(this)) && jt(jb(jisa(jclass((jx(jgetf_primitiveDrawing(l_layer)) or_break jbody)), jcid_GDPrimitiveDrawing))))), jfm) {
                    l_rectangles: i64 = jr_own(jgetf_primitiveDrawing(l_layer)); defer jr_ldrop(&l_rectangles);
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    l_ox: i64 = (jm_getXP_0(l_layer) if jt((jx(jgetf_absolute(l_rectangles)) or_break jbody)) else 0);
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    l_oy: i64 = (jm_getYP_0(l_layer) if jt((jx(jgetf_absolute(l_rectangles)) or_break jbody)) else 0);
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    jm_rectangle_4(l_rectangles, ji(jr_d2i((jx(jm_n_1(this, 1)) or_break jbody)) - l_ox), ji(jr_d2i((jx(jm_n_1(this, 2)) or_break jbody)) - l_oy), ji(jr_d2i((jx(jm_n_1(this, 3)) or_break jbody)) - l_ox), ji(jr_d2i((jx(jm_n_1(this, 4)) or_break jbody)) - l_oy));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    { break jsw_146; }
                }
                jm_addViewControl_1(GDInstruction__uget_state(this), l_layer);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                l_absolute = jb(jt(jb(jisa(jclass(jgetf_primitiveDrawing(l_layer)), jcid_GDPrimitiveDrawing))) && jt(jgetf_absolute((jgetf_primitiveDrawing(l_layer)))));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                l_shiftX = (jm_getXP_0(l_layer) if jt(l_absolute) else 0);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                l_shiftY = (jm_getYP_0(l_layer) if jt(l_absolute) else 0);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                jm_rectangle_5((jx(jm_control_0(l_layer)) or_break jbody), ji(jr_d2i((jx(jm_n_1(this, 1)) or_break jbody)) - l_shiftX), ji(jr_d2i((jx(jm_n_1(this, 2)) or_break jbody)) - l_shiftY), ji(jr_d2i((jx(jm_n_1(this, 3)) or_break jbody)) - l_shiftX), ji(jr_d2i((jx(jm_n_1(this, 4)) or_break jbody)) - l_shiftY), (jx(jgetf_outline(jm_control_0(l_layer))) or_break jbody));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                { break jsw_146; }
            } else if jr_seq(jswitch_146, jr_str("PrimitiveDrawing::FillOpacity")) {
                if jr_tv(jt(jb((jx(jgetf_field(l_layer)) or_break jbody) != (jx(GDMarchingField__sget_EMPTY()) or_break jbody))), jfm) {
                    jm_setFillOpacity_1(jgetf_field(l_layer), jr_d2i((jx(jm_adjusted_2(this, (jx(jl2d(jm_fillOpacity_0((jx(jgetf_field(l_layer)) or_break jbody)))) or_break jbody), 1)) or_break jbody)));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                }
                if jr_tv(jt(jb(jisa(jclass((jx(jgetf_primitiveDrawing(l_layer)) or_break jbody)), jcid_GDPrimitiveDrawing))), jfm) {
                    l_painter: i64 = jr_own(jgetf_primitiveDrawing(l_layer)); defer jr_ldrop(&l_painter);
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    jsetf_fillOpacity(l_painter, jr_lmax(0, jr_lmin(255, jr_d2i((jx(jm_adjusted_2(this, (jx(jl2d(jgetf_fillOpacity(l_painter))) or_break jbody), 1)) or_break jbody)))));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                }
                { break jsw_146; }
            } else if jr_seq(jswitch_146, jr_str("PrimitiveDrawing::OutlineColor")) || jr_seq(jswitch_146, jr_str("PrimitiveDrawing::FillColor")) || jr_seq(jswitch_146, jr_str("PrimitiveDrawing::LineV2")) || jr_seq(jswitch_146, jr_str("PrimitiveDrawing::Line")) || jr_seq(jswitch_146, jr_str("PrimitiveDrawing::Circle")) {
                if jr_tv(jt(jb(jt(jb((jx(jgetf_field(l_layer)) or_break jbody) != (jx(GDMarchingField__sget_EMPTY()) or_break jbody))) && jt((jx(jm_equals_1(GDInstruction__uget_type(this), jr_str("PrimitiveDrawing::FillColor"))) or_break jbody)))), jfm) {
                    jm_setFillColor_1((jx(jgetf_field(l_layer)) or_break jbody), (jx(GDRichText__s_rgb_1((jx(jm_s_1(this, 1)) or_break jbody))) or_break jbody));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    { break jsw_146; }
                }
                if jr_tv(jt(jb(jisa(jclass((jx(jgetf_primitiveDrawing(l_layer)) or_break jbody)), jcid_GDPrimitiveDrawing))), jfm) {
                    l_drawing: i64 = jr_own(jgetf_primitiveDrawing(l_layer)); defer jr_ldrop(&l_drawing);
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    if jr_tv(jt((jx(jm_endsWith_1(GDInstruction__uget_type(this), jr_str("Color"))) or_break jbody)), jfm) {
                        l_rgb: i64 = jr_own(jm_s_1(this, 1)); defer jr_ldrop(&l_rgb);
                        jr_tpop(jfm);
                        if jexc != 0 { return 0; }
                        jm_color_2(l_drawing, (jx(jm_endsWith_1(GDInstruction__uget_type(this), jr_str("FillColor"))) or_break jbody), (0 if jt((jx(jm_equals_1(jr_str(";;"), l_rgb)) or_break jbody)) else (jx(GDRichText__s_rgb_1(l_rgb)) or_break jbody)));
                        jr_tpop(jfm);
                        if jexc != 0 { return 0; }
                    } else {
                        l_originX: i64 = (jm_getXP_0(l_layer) if jt((jx(jgetf_absolute(l_drawing)) or_break jbody)) else 0);
                        jr_tpop(jfm);
                        if jexc != 0 { return 0; }
                        l_originY: i64 = (jm_getYP_0(l_layer) if jt((jx(jgetf_absolute(l_drawing)) or_break jbody)) else 0);
                        jr_tpop(jfm);
                        if jexc != 0 { return 0; }
                        l_circle: i64 = jm_endsWith_1(GDInstruction__uget_type(this), jr_str("Circle"));
                        jr_tpop(jfm);
                        if jexc != 0 { return 0; }
                        jm_draw_6(l_drawing, l_circle, ji(ji(Math__s_round_1((jx(jm_n_1(this, 1)) or_break jbody))) - l_originX), ji(ji(Math__s_round_1((jx(jm_n_1(this, 2)) or_break jbody))) - l_originY), (0 if jt(l_circle) else ji(ji(Math__s_round_1((jx(jm_n_1(this, 3)) or_break jbody))) - l_originX)), (0 if jt(l_circle) else ji(ji(Math__s_round_1((jx(jm_n_1(this, 4)) or_break jbody))) - l_originY)), ji(Math__s_round_1((jx(jm_n_1(this, (3 if jt(l_circle) else 5))) or_break jbody))));
                        jr_tpop(jfm);
                        if jexc != 0 { return 0; }
                    }
                }
                { break jsw_146; }
            } else if jr_seq(jswitch_146, jr_str("Physics2::AddDistanceJoint")) || jr_seq(jswitch_146, jr_str("Physics2::AddRevoluteJointBetweenTwoBodies")) || jr_seq(jswitch_146, jr_str("Physics2::AddPrismaticJoint")) || jr_seq(jswitch_146, jr_str("Physics2::AddPulleyJoint")) || jr_seq(jswitch_146, jr_str("Physics2::AddGearJoint")) || jr_seq(jswitch_146, jr_str("Physics2::AddWheelJoint")) || jr_seq(jswitch_146, jr_str("Physics2::AddWeldJoint")) || jr_seq(jswitch_146, jr_str("Physics2::AddRopeJoint")) || jr_seq(jswitch_146, jr_str("Physics2::AddFrictionJoint")) || jr_seq(jswitch_146, jr_str("Physics2::AddMotorJoint")) {
                l_jointId = 0;
                if jr_tv(jt((jx(jm_equals_1(jr_str("Physics2::AddGearJoint"), GDInstruction__uget_type(this))) or_break jbody)), jfm) {
                    l_jointId = jm_gear_1((jx(jm_physics_0(GDInstruction__uget_state(this))) or_break jbody), this);
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                } else {
                    l_partners: i64 = jr_own(ArrayList__new_0()); defer jr_ldrop(&l_partners);
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    jm_collect_2(this, (jx(jm_p_1(this, (2 if jt((jx(jm_equals_1(jr_str("Physics2::AddMotorJoint"), GDInstruction__uget_type(this))) or_break jbody)) else 4))) or_break jbody), l_partners);
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    if jr_tv(jt((jx(jm_isEmpty_0(l_partners)) or_break jbody)), jfm) {
                        { break jsw_146; }
                    }
                    l_jointId = jm_connect_4((jx(jm_physics_0(GDInstruction__uget_state(this))) or_break jbody), GDInstruction__uget_type(this), l_layer, (jx(jm_sourceLayer_1(this, l_partners)) or_break jbody), this);
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                }
                jr_lset(&l_output, jm_p_1(this, ji((jx(jr_alen(GDInstruction__uget_parameters(this))) or_break jbody) - 1)));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                if jr_tv(jt(jb(jt(jb(l_jointId > 0)) && jt(jnot((jx(jm_isEmpty_0(l_output)) or_break jbody))))), jfm) {
                    jm_set_3(GDInstruction__uget_variables(this), GDInstruction__uget_scene(this), l_output, Integer__s_valueOf_1(l_jointId));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                }
                { break jsw_146; }
            } else if jr_seq(jswitch_146, jr_str("Physics2::AddMouseJoint")) {
                l_handle = jm_mouse_6((jx(jm_physics_0(GDInstruction__uget_state(this))) or_break jbody), l_layer, (jx(jm_n_1(this, 2)) or_break jbody), (jx(jm_n_1(this, 3)) or_break jbody), (jd(500.0) if jt((jx(jm_isEmpty_0((jx(jm_p_1(this, 4)) or_break jbody))) or_break jbody)) else (jx(jm_n_1(this, 4)) or_break jbody)), (jd(10.0) if jt((jx(jm_isEmpty_0((jx(jm_p_1(this, 5)) or_break jbody))) or_break jbody)) else (jx(jm_n_1(this, 5)) or_break jbody)), (jd(1.0) if jt((jx(jm_isEmpty_0((jx(jm_p_1(this, 6)) or_break jbody))) or_break jbody)) else (jx(jm_n_1(this, 6)) or_break jbody)));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                if jr_tv(jt(jnot((jx(jm_isEmpty_0((jx(jm_p_1(this, 7)) or_break jbody))) or_break jbody))), jfm) {
                    jm_set_3(GDInstruction__uget_variables(this), GDInstruction__uget_scene(this), (jx(jm_p_1(this, 7)) or_break jbody), Integer__s_valueOf_1(l_handle));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                }
                { break jsw_146; }
            } else if jr_seq(jswitch_146, jr_str("Physics2::AddRevoluteJoint")) {
                if jr_tv(jt(jnot((jx(jm_ready_0((jx(jm_physics_0(GDInstruction__uget_state(this))) or_break jbody))) or_break jbody))), jfm) {
                    jm_afterSeconds_2(GDInstruction__uget_state(this), jd(0.0), (jx(GDInstruction_1__new_1(this)) or_break jbody));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    { break jsw_146; }
                }
                l_joint = jm_pivot_10((jx(jm_physics_0(GDInstruction__uget_state(this))) or_break jbody), l_layer, (jx(jm_n_1(this, 2)) or_break jbody), (jx(jm_n_1(this, 3)) or_break jbody), (jx(jm_equals_1(jr_str("yes"), (jx(jm_p_1(this, 4)) or_break jbody))) or_break jbody), (jx(jm_n_1(this, 5)) or_break jbody), (jx(jm_n_1(this, 6)) or_break jbody), (jx(jm_n_1(this, 7)) or_break jbody), (jx(jm_equals_1(jr_str("yes"), (jx(jm_p_1(this, 8)) or_break jbody))) or_break jbody), (jx(jm_n_1(this, 9)) or_break jbody), (jx(jm_n_1(this, 10)) or_break jbody));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                if jr_tv(jt(jnot((jx(jm_isEmpty_0((jx(jm_p_1(this, 11)) or_break jbody))) or_break jbody))), jfm) {
                    jm_set_3(GDInstruction__uget_variables(this), GDInstruction__uget_scene(this), (jx(jm_p_1(this, 11)) or_break jbody), Integer__s_valueOf_1(l_joint));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                }
                { break jsw_146; }
            } else if jr_seq(jswitch_146, jr_str("Physics2::SetFixedRotation")) {
                jm_fixedRotation_2((jx(jm_physics_0(GDInstruction__uget_state(this))) or_break jbody), l_layer, jb(jt((jx(jm_equals_1(jr_str("yes"), (jx(jm_p_1(this, 2)) or_break jbody))) or_break jbody)) || jt((jx(Boolean__s_parseBoolean_1((jx(jm_p_1(this, 2)) or_break jbody))) or_break jbody))));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                { break jsw_146; }
            } else if jr_seq(jswitch_146, jr_str("Physics2::SetDynamic")) {
                jm_dynamic_1((jx(jm_physics_0(GDInstruction__uget_state(this))) or_break jbody), l_layer);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                { break jsw_146; }
            } else if jr_seq(jswitch_146, jr_str("Physics2::SetStatic")) {
                jm_stationaryMode_1((jx(jm_physics_0(GDInstruction__uget_state(this))) or_break jbody), l_layer);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                { break jsw_146; }
            } else if jr_seq(jswitch_146, jr_str("Physics2::LinearVelocityX")) || jr_seq(jswitch_146, jr_str("Physics2::LinearVelocityY")) {
                jr_lset(&l_physics, jm_physics_0(GDInstruction__uget_state(this)));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                l_velocityX = jm_endsWith_1(GDInstruction__uget_type(this), jr_str("X"));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                l_v = jm_speedValue_2(this, (jx(jm_velocity_2(l_physics, l_layer, l_velocityX)) or_break jbody), 2);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                jm_velocity_3(l_physics, l_layer, (l_v if jt(l_velocityX) else (jx(jm_velocity_2(l_physics, l_layer, 1)) or_break jbody)), ((jx(jm_velocity_2(l_physics, l_layer, 0)) or_break jbody) if jt(l_velocityX) else l_v));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                { break jsw_146; }
            } else if jr_seq(jswitch_146, jr_str("Physics2::LinearVelocityAngle")) {
                l_radians = Math__s_toRadians_1(jm_n_1(this, 2));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                l_velocity = jm_n_1(this, 3);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                jm_velocity_3((jx(jm_physics_0(GDInstruction__uget_state(this))) or_break jbody), l_layer, jd(jf(l_velocity) * jf(Math__s_cos_1(l_radians))), jd(jf(l_velocity) * jf(Math__s_sin_1(l_radians))));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                { break jsw_146; }
            } else if jr_seq(jswitch_146, jr_str("Physics2::LinearDamping")) {
                jm_damping_2((jx(jm_physics_0(GDInstruction__uget_state(this))) or_break jbody), l_layer, (jx(jm_speedValue_2(this, (jx(jm_damping_1((jx(jm_physics_0(GDInstruction__uget_state(this))) or_break jbody), l_layer)) or_break jbody), 2)) or_break jbody));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                { break jsw_146; }
            } else if jr_seq(jswitch_146, jr_str("Physics2::ApplyForce")) {
                jm_forceAt_5((jx(jm_physics_0(GDInstruction__uget_state(this))) or_break jbody), l_layer, (jx(jm_n_1(this, 2)) or_break jbody), (jx(jm_n_1(this, 3)) or_break jbody), (jx(jm_n_1(this, 4)) or_break jbody), (jx(jm_n_1(this, 5)) or_break jbody));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                { break jsw_146; }
            } else if jr_seq(jswitch_146, jr_str("Physics2::ApplyPolarImpulse")) || jr_seq(jswitch_146, jr_str("Physics2::ApplyPolarForce")) {
                l_forceAngleRadians = Math__s_toRadians_1(jm_n_1(this, 2));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                l_magnitude = jm_n_1(this, 3);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                if jr_tv(jt((jx(jm_equals_1(GDInstruction__uget_type(this), jr_str("Physics2::ApplyPolarImpulse"))) or_break jbody)), jfm) {
                    jm_impulseAt_5((jx(jm_physics_0(GDInstruction__uget_state(this))) or_break jbody), l_layer, jd(jf(Math__s_cos_1(l_forceAngleRadians)) * jf(l_magnitude)), jd(jf(Math__s_sin_1(l_forceAngleRadians)) * jf(l_magnitude)), (jx(jm_n_1(this, 4)) or_break jbody), (jx(jm_n_1(this, 5)) or_break jbody));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                } else {
                    jm_forceAt_5((jx(jm_physics_0(GDInstruction__uget_state(this))) or_break jbody), l_layer, jd(jf(Math__s_cos_1(l_forceAngleRadians)) * jf(l_magnitude)), jd(jf(Math__s_sin_1(l_forceAngleRadians)) * jf(l_magnitude)), (jx(jm_n_1(this, 4)) or_break jbody), (jx(jm_n_1(this, 5)) or_break jbody));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                }
                { break jsw_146; }
            } else if jr_seq(jswitch_146, jr_str("Physics2::ApplyTorque")) {
                jm_torque_2((jx(jm_physics_0(GDInstruction__uget_state(this))) or_break jbody), l_layer, (jx(jm_n_1(this, 2)) or_break jbody));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                { break jsw_146; }
            } else if jr_seq(jswitch_146, jr_str("Physics2::ApplyImpulse")) {
                jm_impulseAt_5((jx(jm_physics_0(GDInstruction__uget_state(this))) or_break jbody), l_layer, (jx(jm_n_1(this, 2)) or_break jbody), (jx(jm_n_1(this, 3)) or_break jbody), (jx(jm_n_1(this, 4)) or_break jbody), (jx(jm_n_1(this, 5)) or_break jbody));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                { break jsw_146; }
            } else if jr_seq(jswitch_146, jr_str("Physics2::ApplyImpulseTowardPosition")) {
                jm_impulseToward_6((jx(jm_physics_0(GDInstruction__uget_state(this))) or_break jbody), l_layer, (jx(jm_n_1(this, 2)) or_break jbody), (jx(jm_n_1(this, 3)) or_break jbody), (jx(jm_n_1(this, 4)) or_break jbody), (jx(jm_n_1(this, 5)) or_break jbody), (jx(jm_n_1(this, 6)) or_break jbody));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                { break jsw_146; }
            } else if jr_seq(jswitch_146, jr_str("Physics2::ApplyForceTowardPosition")) {
                jm_force_6((jx(jm_physics_0(GDInstruction__uget_state(this))) or_break jbody), l_layer, (jx(jm_n_1(this, 2)) or_break jbody), (jx(jm_n_1(this, 3)) or_break jbody), (jx(jm_n_1(this, 4)) or_break jbody), (jx(jm_n_1(this, 5)) or_break jbody), (jx(jm_n_1(this, 6)) or_break jbody));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                { break jsw_146; }
            } else if jr_seq(jswitch_146, jr_str("ActivateBehavior")) {
                l_enabled = jb(jt(jb(jt((jx(jm_equals_1(jr_str("yes"), (jx(jm_p_1(this, 2)) or_break jbody))) or_break jbody)) || jt((jx(jm_equals_1(jr_str("oui"), (jx(jm_p_1(this, 2)) or_break jbody))) or_break jbody)))) || jt(Boolean__s_parseBoolean_1((jx(jm_p_1(this, 2)) or_break jbody))));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                if jr_tv(jt((jx(jm_equals_1(jr_str("PlatformerObject"), (jx(jm_p_1(this, 1)) or_break jbody))) or_break jbody)), jfm) {
                    jm_active_2((jx(jgetf_platforms(GDInstruction__uget_state(this))) or_break jbody), l_layer, l_enabled);
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                } else {
                    jm_enableBehavior_3(GDInstruction__uget_state(this), l_layer, (jx(jm_p_1(this, 1)) or_break jbody), l_enabled);
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                }
                { break jsw_146; }
            } else if jr_seq(jswitch_146, jr_str("PanelSpriteButton::PanelSpriteButton::Activate")) {
                jm_enableBehavior_3(GDInstruction__uget_state(this), l_layer, jr_str("ButtonFSM"), jb(jt(jb(jt((jx(jm_equals_1(jr_str("yes"), (jx(jm_p_1(this, 1)) or_break jbody))) or_break jbody)) || jt((jx(jm_equals_1(jr_str("oui"), (jx(jm_p_1(this, 1)) or_break jbody))) or_break jbody)))) || jt((jx(Boolean__s_parseBoolean_1((jx(jm_p_1(this, 1)) or_break jbody))) or_break jbody))));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                { break jsw_146; }
            } else if jr_seq(jswitch_146, jr_str("SpriteMultitouchJoystick::SpriteMultitouchJoystick::ActivateControl")) {
                jm_enableBehavior_3(GDInstruction__uget_state(this), l_layer, jr_str("Joystick"), jb(jt((jx(jm_equals_1(jr_str("yes"), (jx(jm_p_1(this, 1)) or_break jbody))) or_break jbody)) || jt((jx(Boolean__s_parseBoolean_1((jx(jm_p_1(this, 1)) or_break jbody))) or_break jbody))));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                { break jsw_146; }
            } else if jr_seq(jswitch_146, jr_str("SpriteMultitouchJoystick::SpriteMultitouchJoystick::TeleportAndPress")) {
                if jr_tv(jt(jb(jt(jb(jisa(jclass((jx(jgetf_gdObject(l_layer)) or_break jbody)), jcid_SoftJoystickInterface))) && jt(jb((jx(jm_startedTouches_0(GDInstruction__uget_state(this))) or_break jbody) > 0)))), jfm) {
                    l_id: i64 = jm_startedId_1(GDInstruction__uget_state(this), 0);
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    jm_setId_1(((jx(jgetf_gdObject(l_layer)) or_break jbody)), l_id);
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    jm_setPosition_3(l_layer, ji(jm_touchCoordinate_2(GDInstruction__uget_state(this), l_id, 1) - jidiv((jx(jgetf_width(jgetf_gdObject(l_layer))) or_break jbody), 2)), ji(jm_touchCoordinate_2(GDInstruction__uget_state(this), l_id, 0) - jidiv((jx(jgetf_height(jgetf_gdObject(l_layer))) or_break jbody), 2)), (jx(jm_getZP_0(l_layer)) or_break jbody));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    jm_updateGDObject_1(l_layer, 0);
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    jm_enableBehavior_3(GDInstruction__uget_state(this), l_layer, jr_str("Joystick"), 1);
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                }
                { break jsw_146; }
            } else if jr_seq(jswitch_146, jr_str("TileMap::SetAnimationSpeedScale")) {
                jsetf_speed(jgetf_tiledScene(l_layer), (jx(jm_adjusted_2(this, (jx(jgetf_speed(jgetf_tiledScene(l_layer))) or_break jbody), 1)) or_break jbody));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                { break jsw_146; }
            } else if jr_seq(jswitch_146, jr_str("TileMap::SetDisplayMode")) {
                jsetf_mode((jx(jgetf_tiledScene(l_layer)) or_break jbody), (jx(jm_s_1(this, 1)) or_break jbody));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                { break jsw_146; }
            } else if jr_seq(jswitch_146, jr_str("TileMap::SetLayerIndex")) {
                jsetf_index(jgetf_tiledScene(l_layer), jr_d2i((jx(jm_adjusted_2(this, (jx(jl2d(jgetf_index(jgetf_tiledScene(l_layer)))) or_break jbody), 1)) or_break jbody)));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                { break jsw_146; }
            } else if jr_seq(jswitch_146, jr_str("TileMap::SetTilemapJsonFile")) {
                jsetf_file((jx(jgetf_tiledScene(l_layer)) or_break jbody), (jx(jm_p_1(this, 1)) or_break jbody));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                { break jsw_146; }
            } else if jr_seq(jswitch_146, jr_str("TopDownMovementBehavior::IgnoreDefaultControls")) {
                jm_ignoreDefaultControls_2((jx(jgetf_topDown(GDInstruction__uget_state(this))) or_break jbody), l_layer, jb(jt((jx(jm_equals_1(jr_str("yes"), (jx(jm_p_1(this, 2)) or_break jbody))) or_break jbody)) || jt((jx(jm_equalsIgnoreCase_1(jr_str("true"), (jx(jm_p_1(this, 2)) or_break jbody))) or_break jbody))));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                { break jsw_146; }
            } else if jr_seq(jswitch_146, jr_str("TopDownMovementBehavior::MaxSpeed")) || jr_seq(jswitch_146, jr_str("TopDownMovementBehavior::Deceleration")) {
                l_speedSetting = jm_endsWith_1(GDInstruction__uget_type(this), jr_str("::MaxSpeed"));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                l_motionSetting = jm_setting_3((jx(jgetf_topDown(GDInstruction__uget_state(this))) or_break jbody), l_layer, l_speedSetting, GDInstruction__uget_initialMotionSetting(this));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                jm_configure_3((jx(jgetf_topDown(GDInstruction__uget_state(this))) or_break jbody), l_layer, l_speedSetting, (jx(jm_adjusted_2(this, l_motionSetting, 2)) or_break jbody));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                { break jsw_146; }
            } else if jr_seq(jswitch_146, jr_str("TopDownMovementBehavior::SimulateLeftKey")) {
                jm_control_2((jx(jgetf_topDown(GDInstruction__uget_state(this))) or_break jbody), l_layer, jr_str("Left"));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                { break jsw_146; }
            } else if jr_seq(jswitch_146, jr_str("TopDownMovementBehavior::SimulateRightKey")) {
                jm_control_2((jx(jgetf_topDown(GDInstruction__uget_state(this))) or_break jbody), l_layer, jr_str("Right"));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                { break jsw_146; }
            } else if jr_seq(jswitch_146, jr_str("TopDownMovementBehavior::SimulateUpKey")) {
                jm_control_2((jx(jgetf_topDown(GDInstruction__uget_state(this))) or_break jbody), l_layer, jr_str("Up"));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                { break jsw_146; }
            } else if jr_seq(jswitch_146, jr_str("TopDownMovementBehavior::SimulateDownKey")) {
                jm_control_2((jx(jgetf_topDown(GDInstruction__uget_state(this))) or_break jbody), l_layer, jr_str("Down"));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                { break jsw_146; }
            } else if jr_seq(jswitch_146, jr_str("TopDownMovementBehavior::SimulateControl")) {
                jm_control_2((jx(jgetf_topDown(GDInstruction__uget_state(this))) or_break jbody), l_layer, (jx(jm_s_1(this, 2)) or_break jbody));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                { break jsw_146; }
            } else if jr_seq(jswitch_146, jr_str("AdvancedJump::HorizontalDash::SimulateDashKey")) {
                if jr_tv(jt((jx(jm_enabled_2(GDInstruction__uget_state(this), l_layer, (jx(jm_p_1(this, 1)) or_break jbody))) or_break jbody)), jfm) {
                    jm_dash_1((jx(jgetf_platforms(GDInstruction__uget_state(this))) or_break jbody), l_layer);
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                }
                { break jsw_146; }
            } else if jr_seq(jswitch_146, jr_str("AdvancedJump::DiveDash::SimulateDiveKey")) {
                if jr_tv(jt((jx(jm_enabled_2(GDInstruction__uget_state(this), l_layer, (jx(jm_p_1(this, 1)) or_break jbody))) or_break jbody)), jfm) {
                    jm_dive_1((jx(jgetf_platforms(GDInstruction__uget_state(this))) or_break jbody), l_layer);
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                }
                { break jsw_146; }
            } else if jr_seq(jswitch_146, jr_str("HedgehogPlatformer::HedgehogCharacter::SimulateLeftKey")) {
                jm_control_2((jx(jgetf_hedgehog(GDInstruction__uget_state(this))) or_break jbody), l_layer, jr_str("Left"));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                { break jsw_146; }
            } else if jr_seq(jswitch_146, jr_str("HedgehogPlatformer::HedgehogCharacter::SimulateRightKey")) {
                jm_control_2((jx(jgetf_hedgehog(GDInstruction__uget_state(this))) or_break jbody), l_layer, jr_str("Right"));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                { break jsw_146; }
            } else if jr_seq(jswitch_146, jr_str("HedgehogPlatformer::HedgehogCharacter::SimulateJumpKey")) || jr_seq(jswitch_146, jr_str("HedgehogPlatformer::HedgehogCharacterRolling::SimulateSpindashOrJumpKey")) {
                jm_control_2((jx(jgetf_hedgehog(GDInstruction__uget_state(this))) or_break jbody), l_layer, jr_str("Jump"));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                { break jsw_146; }
            } else if jr_seq(jswitch_146, jr_str("PlatformBehavior::SimulateLeftKey")) {
                jm_control_2((jx(jgetf_platforms(GDInstruction__uget_state(this))) or_break jbody), l_layer, jr_str("Left"));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                { break jsw_146; }
            } else if jr_seq(jswitch_146, jr_str("PlatformBehavior::SimulateRightKey")) {
                jm_control_2((jx(jgetf_platforms(GDInstruction__uget_state(this))) or_break jbody), l_layer, jr_str("Right"));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                { break jsw_146; }
            } else if jr_seq(jswitch_146, jr_str("PlatformBehavior::SimulateUpKey")) {
                jm_control_2((jx(jgetf_platforms(GDInstruction__uget_state(this))) or_break jbody), l_layer, jr_str("Up"));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                { break jsw_146; }
            } else if jr_seq(jswitch_146, jr_str("PlatformBehavior::SimulateDownKey")) {
                jm_control_2((jx(jgetf_platforms(GDInstruction__uget_state(this))) or_break jbody), l_layer, jr_str("Down"));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                { break jsw_146; }
            } else if jr_seq(jswitch_146, jr_str("PlatformBehavior::SimulateLadderKey")) {
                jm_control_2((jx(jgetf_platforms(GDInstruction__uget_state(this))) or_break jbody), l_layer, jr_str("Ladder"));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                { break jsw_146; }
            } else if jr_seq(jswitch_146, jr_str("PlatformBehavior::SimulateJumpKey")) {
                jm_control_2((jx(jgetf_platforms(GDInstruction__uget_state(this))) or_break jbody), l_layer, jr_str("Jump"));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                { break jsw_146; }
            } else if jr_seq(jswitch_146, jr_str("Tween::StopTween")) {
                jm_stop_3((jx(jgetf_tweens(GDInstruction__uget_state(this))) or_break jbody), l_layer, (jx(jm_s_1(this, 2)) or_break jbody), jb(jt((jx(jm_equals_1(jr_str("yes"), (jx(jm_p_1(this, 3)) or_break jbody))) or_break jbody)) || jt((jx(Boolean__s_parseBoolean_1((jx(jm_p_1(this, 3)) or_break jbody))) or_break jbody))));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                { break jsw_146; }
            } else if jr_seq(jswitch_146, jr_str("Tween::TweenBehavior::AddObjectVariableTween3")) {
                jm_startVariable_9((jx(jgetf_tweens(GDInstruction__uget_state(this))) or_break jbody), l_layer, (jx(jm_s_1(this, 2)) or_break jbody), (jx(jm_structurePath_1(this, (jx(jm_p_1(this, 3)) or_break jbody))) or_break jbody), GDInstruction__uget_variables(this), (jx(jm_n_1(this, 4)) or_break jbody), (jx(jm_s_1(this, 5)) or_break jbody), (jx(jm_sceneTime_0(GDInstruction__uget_state(this))) or_break jbody), jr_d2l((jd(jf(jd(1000.0)) * jf((jx(jm_n_1(this, 6)) or_break jbody))))), jb(jt((jx(jm_equals_1(jr_str("yes"), (jx(jm_p_1(this, 7)) or_break jbody))) or_break jbody)) || jt((jx(Boolean__s_parseBoolean_1((jx(jm_p_1(this, 7)) or_break jbody))) or_break jbody))));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                { break jsw_146; }
            } else if jr_seq(jswitch_146, jr_str("Tween::TweenBehavior::AddObjectOpacityTween3")) {
                jm_startOpacity_7((jx(jgetf_tweens(GDInstruction__uget_state(this))) or_break jbody), l_layer, (jx(jm_s_1(this, 3)) or_break jbody), (jx(jm_n_1(this, 4)) or_break jbody), (jx(jm_s_1(this, 5)) or_break jbody), (jx(jm_sceneTime_0(GDInstruction__uget_state(this))) or_break jbody), jr_d2l((jd(jf(jd(1000.0)) * jf((jx(jm_n_1(this, 6)) or_break jbody))))), jb(jt((jx(jm_equals_1(jr_str("yes"), (jx(jm_p_1(this, 7)) or_break jbody))) or_break jbody)) || jt((jx(Boolean__s_parseBoolean_1((jx(jm_p_1(this, 7)) or_break jbody))) or_break jbody))));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                { break jsw_146; }
            } else if jr_seq(jswitch_146, jr_str("Tween::TweenBehavior::AddObjectOpacityTween2")) || jr_seq(jswitch_146, jr_str("Tween::AddObjectOpacityTween")) {
                jm_startOpacity_7((jx(jgetf_tweens(GDInstruction__uget_state(this))) or_break jbody), l_layer, (jx(jm_s_1(this, 2)) or_break jbody), (jx(jm_n_1(this, 3)) or_break jbody), (jx(jm_s_1(this, 4)) or_break jbody), (jx(jm_sceneTime_0(GDInstruction__uget_state(this))) or_break jbody), jr_d2l((jd(jf((jx(jm_n_1(this, 5)) or_break jbody)) * jf(jl2d(((1000 if jt((jx(jm_endsWith_1(GDInstruction__uget_type(this), jr_str("Tween2"))) or_break jbody)) else 1))))))), jb(jt(jb(jt((jx(jm_equals_1(jr_str("yes"), (jx(jm_p_1(this, 6)) or_break jbody))) or_break jbody)) || jt((jx(jm_equals_1(jr_str("oui"), (jx(jm_p_1(this, 6)) or_break jbody))) or_break jbody)))) || jt((jx(Boolean__s_parseBoolean_1((jx(jm_p_1(this, 6)) or_break jbody))) or_break jbody))));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                { break jsw_146; }
            } else if jr_seq(jswitch_146, jr_str("Tween::TweenBehavior::AddObjectScaleTween2")) || jr_seq(jswitch_146, jr_str("Tween::AddObjectScaleTween")) {
                jm_startScale_8((jx(jgetf_tweens(GDInstruction__uget_state(this))) or_break jbody), l_layer, (jx(jm_s_1(this, 2)) or_break jbody), (jx(jm_n_1(this, 3)) or_break jbody), (jx(jm_n_1(this, 4)) or_break jbody), (jx(jm_s_1(this, 5)) or_break jbody), (jx(jm_sceneTime_0(GDInstruction__uget_state(this))) or_break jbody), Math__s_round_1(jd(jf((jx(jm_n_1(this, 6)) or_break jbody)) * jf(jl2d(((1000 if jt((jx(jm_endsWith_1(GDInstruction__uget_type(this), jr_str("Tween2"))) or_break jbody)) else 1)))))), jb(jt(jb(jt((jx(jm_equals_1(jr_str("yes"), (jx(jm_p_1(this, 7)) or_break jbody))) or_break jbody)) || jt((jx(jm_equals_1(jr_str("oui"), (jx(jm_p_1(this, 7)) or_break jbody))) or_break jbody)))) || jt((jx(Boolean__s_parseBoolean_1((jx(jm_p_1(this, 7)) or_break jbody))) or_break jbody))));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                { break jsw_146; }
            } else if jr_seq(jswitch_146, jr_str("Tween::AddObjectAngleTween")) {
                jm_startAngle_7((jx(jgetf_tweens(GDInstruction__uget_state(this))) or_break jbody), l_layer, (jx(jm_s_1(this, 2)) or_break jbody), (jx(jm_n_1(this, 3)) or_break jbody), (jx(jm_s_1(this, 4)) or_break jbody), (jx(jm_sceneTime_0(GDInstruction__uget_state(this))) or_break jbody), jr_d2l((jx(jm_n_1(this, 5)) or_break jbody)), jb(jt((jx(jm_equals_1(jr_str("yes"), (jx(jm_p_1(this, 6)) or_break jbody))) or_break jbody)) || jt((jx(jm_equals_1(jr_str("oui"), (jx(jm_p_1(this, 6)) or_break jbody))) or_break jbody))));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                { break jsw_146; }
            } else if jr_seq(jswitch_146, jr_str("Tween::TweenBehavior::AddObjectPositionTween2")) || jr_seq(jswitch_146, jr_str("Tween::AddObjectPositionTween")) {
                jm_startPosition_8((jx(jgetf_tweens(GDInstruction__uget_state(this))) or_break jbody), l_layer, (jx(jm_s_1(this, 2)) or_break jbody), (jx(jm_n_1(this, 3)) or_break jbody), (jx(jm_n_1(this, 4)) or_break jbody), (jx(jm_s_1(this, 5)) or_break jbody), (jx(jm_sceneTime_0(GDInstruction__uget_state(this))) or_break jbody), jr_d2l((jd(jf((jx(jm_n_1(this, 6)) or_break jbody)) * jf(jl2d(((1000 if jt((jx(jm_endsWith_1(GDInstruction__uget_type(this), jr_str("Tween2"))) or_break jbody)) else 1))))))), jb(jt((jx(jm_equals_1(jr_str("yes"), (jx(jm_p_1(this, 7)) or_break jbody))) or_break jbody)) || jt((jx(jm_equals_1(jr_str("oui"), (jx(jm_p_1(this, 7)) or_break jbody))) or_break jbody))));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                { break jsw_146; }
            } else if jr_seq(jswitch_146, jr_str("Tween::TweenBehavior::AddObjectPositionXTween2")) || jr_seq(jswitch_146, jr_str("Tween::TweenBehavior::AddObjectPositionYTween2")) {
                jm_start_8((jx(jgetf_tweens(GDInstruction__uget_state(this))) or_break jbody), l_layer, (jx(jm_s_1(this, 2)) or_break jbody), (jx(jm_endsWith_1(GDInstruction__uget_type(this), jr_str("XTween2"))) or_break jbody), (jx(jm_n_1(this, 3)) or_break jbody), (jx(jm_s_1(this, 4)) or_break jbody), (jx(jm_sceneTime_0(GDInstruction__uget_state(this))) or_break jbody), jr_d2l((jd(jf((jx(jm_n_1(this, 5)) or_break jbody)) * jf(jd(1000.0))))), jb(jt(jb(jt((jx(jm_equals_1(jr_str("yes"), (jx(jm_p_1(this, 6)) or_break jbody))) or_break jbody)) || jt((jx(jm_equals_1(jr_str("oui"), (jx(jm_p_1(this, 6)) or_break jbody))) or_break jbody)))) || jt((jx(Boolean__s_parseBoolean_1((jx(jm_p_1(this, 6)) or_break jbody))) or_break jbody))));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                { break jsw_146; }
            } else if jr_seq(jswitch_146, jr_str("Tween::AddObjectPositionXTween")) || jr_seq(jswitch_146, jr_str("Tween::AddObjectPositionYTween")) {
                jm_start_8((jx(jgetf_tweens(GDInstruction__uget_state(this))) or_break jbody), l_layer, (jx(jm_s_1(this, 2)) or_break jbody), (jx(jm_endsWith_1(GDInstruction__uget_type(this), jr_str("XTween"))) or_break jbody), (jx(jm_n_1(this, 3)) or_break jbody), (jx(jm_s_1(this, 4)) or_break jbody), (jx(jm_sceneTime_0(GDInstruction__uget_state(this))) or_break jbody), jr_d2l((jx(jm_n_1(this, 5)) or_break jbody)), jb(jt((jx(jm_equals_1(jr_str("yes"), (jx(jm_p_1(this, 6)) or_break jbody))) or_break jbody)) || jt((jx(jm_equals_1(jr_str("oui"), (jx(jm_p_1(this, 6)) or_break jbody))) or_break jbody))));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                { break jsw_146; }
            } else if jr_seq(jswitch_146, jr_str("SetCenter")) || jr_seq(jswitch_146, jr_str("SetCenterX")) || jr_seq(jswitch_146, jr_str("SetCenterY")) {
                l_x = (jm_getXP_0(l_layer) if jt((jx(jm_equals_1(GDInstruction__uget_type(this), jr_str("SetCenterY"))) or_break jbody)) else jm_centerPosition_3(this, jm_getXP_0(l_layer), (jx(jgetf_width(jgetf_gdObject(l_layer))) or_break jbody), 1));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                l_y = (jm_getYP_0(l_layer) if jt((jx(jm_equals_1(GDInstruction__uget_type(this), jr_str("SetCenterX"))) or_break jbody)) else jm_centerPosition_3(this, jm_getYP_0(l_layer), (jx(jgetf_height(jgetf_gdObject(l_layer))) or_break jbody), (3 if jt((jx(jm_equals_1(GDInstruction__uget_type(this), jr_str("SetCenter"))) or_break jbody)) else 1)));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                jm_setPosition_3(l_layer, l_x, l_y, (jx(jm_getZP_0(l_layer)) or_break jbody));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                jm_updateGDObject_1(l_layer, 0);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                { break jsw_146; }
            } else if jr_seq(jswitch_146, jr_str("PlatformBehavior::MaxSpeed")) {
                jm_setMaximumSpeed_2(jgetf_platforms(GDInstruction__uget_state(this)), l_layer, (jx(jm_speedValue_2(this, (jx(jm_maximumSpeed_1((jx(jgetf_platforms(GDInstruction__uget_state(this))) or_break jbody), l_layer)) or_break jbody), 2)) or_break jbody));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                { break jsw_146; }
            } else if jr_seq(jswitch_146, jr_str("SpineObject::SpineObject::SetAnimation")) {
                l_duration = jd2f(jm_adjusted_2(this, (jx(jgetf_animationMixingDuration(jgetf_gdObject(l_layer))) or_break jbody), 1));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                if jr_tv(jt((jx(Float__s_isFinite_1(l_duration)) or_break jbody)), jfm) {
                    jsetf_animationMixingDuration((jx(jgetf_gdObject(l_layer)) or_break jbody), jr_dmax(jd(0.0), l_duration));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                }
                { break jsw_146; }
            } else if jr_seq(jswitch_146, jr_str("ChangeAnimationSpeedScale")) || jr_seq(jswitch_146, jr_str("AnimatableCapability::AnimatableBehavior::SetSpeedScale")) {
                jsetf_timeScale(jgetf_gdObject(l_layer), jd2f((jx(jm_speedValue_2(this, (jx(jgetf_timeScale(jgetf_gdObject(l_layer))) or_break jbody), (1 if jt((jx(jm_equals_1(jr_str("ChangeAnimationSpeedScale"), GDInstruction__uget_type(this))) or_break jbody)) else 2))) or_break jbody)));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                { break jsw_146; }
            } else if jr_seq(jswitch_146, jr_str("Show")) || jr_seq(jswitch_146, jr_str("Hide")) {
                jm_setVisible_1(l_layer, (jx(jm_equals_1(GDInstruction__uget_type(this), jr_str("Show"))) or_break jbody));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                { break jsw_146; }
            } else if jr_seq(jswitch_146, jr_str("PauseAnimation")) || jr_seq(jswitch_146, jr_str("AnimatableCapability::AnimatableBehavior::PauseAnimation")) {
                jm_pauseAnimation_0(l_layer);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                { break jsw_146; }
            } else if jr_seq(jswitch_146, jr_str("PlayAnimation")) || jr_seq(jswitch_146, jr_str("AnimatableCapability::AnimatableBehavior::PlayAnimation")) {
                jsetf_animationPaused(l_layer, 0);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                { break jsw_146; }
            } else if jr_seq(jswitch_146, jr_str("ChangeSprite")) {
                jm_changeFrame_1(l_layer, jr_d2i((jx(jm_n_1(this, 2)) or_break jbody)));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                { break jsw_146; }
            } else if jr_seq(jswitch_146, jr_str("ChangeAnimation")) || jr_seq(jswitch_146, jr_str("AnimatableCapability::AnimatableBehavior::SetIndex")) {
                l_animationOperand = (2 if jt(jm_equals_1(jr_str("ChangeAnimation"), GDInstruction__uget_type(this))) else 3);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                if jr_tv(jt(jb(jt((jx(jm_equals_1(jr_str("="), (jx(jm_p_1(this, ji(l_animationOperand - 1))) or_break jbody))) or_break jbody)) && jt((jx(jm_startsWith_1((jx(jm_p_1(this, l_animationOperand)) or_break jbody), jr_str("\""))) or_break jbody)))), jfm) {
                    if jr_tv(jt((jx(jm_setAnimation_1(jgetf_gdObject(l_layer), (jx(jm_getAnimation_1((jx(jgetf_gdObject(l_layer)) or_break jbody), (jx(jm_s_1(this, l_animationOperand)) or_break jbody))) or_break jbody))) or_break jbody)), jfm) {
                        jm_resetAnimation_0(l_layer);
                        jr_tpop(jfm);
                        if jexc != 0 { return 0; }
                    }
                    { break jsw_146; }
                }
                l_oldAnimation = jgetf_animation(jgetf_gdObject(l_layer));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                l_change = jr_d2i(jm_n_1(this, l_animationOperand));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                l_nextAnimation = 0;
                jsw_154: {
                    jswitch_154 := jr_own((jx(jm_p_1(this, ji(l_animationOperand - 1))) or_break jbody)); defer jr_ldrop(&jswitch_154); jr_tpop(jfm);
                    if jr_seq(jswitch_154, jr_str("+")) {
                        l_nextAnimation = ji(l_oldAnimation + l_change);
                        jr_tpop(jfm);
                        { break jsw_154; }
                    } else if jr_seq(jswitch_154, jr_str("-")) {
                        l_nextAnimation = ji(l_oldAnimation - l_change);
                        jr_tpop(jfm);
                        { break jsw_154; }
                    } else if jr_seq(jswitch_154, jr_str("*")) {
                        l_nextAnimation = ji(l_oldAnimation * l_change);
                        jr_tpop(jfm);
                        { break jsw_154; }
                    } else if jr_seq(jswitch_154, jr_str("/")) {
                        if jr_tv(jt(jb(l_change == 0)), jfm) {
                            { return 0; }
                        }
                        l_nextAnimation = jidiv(l_oldAnimation, l_change);
                        jr_tpop(jfm);
                        if jexc != 0 { return 0; }
                        { break jsw_154; }
                    } else {
                        l_nextAnimation = l_change;
                        jr_tpop(jfm);
                    }
                }
                if jr_tv(jt((jx(jm_setAnimationByIndex_1((jx(jgetf_gdObject(l_layer)) or_break jbody), l_nextAnimation)) or_break jbody)), jfm) {
                    jm_resetAnimation_0(l_layer);
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                }
                { break jsw_146; }
            } else if jr_seq(jswitch_146, jr_str("AnimatableCapability::AnimatableBehavior::SetName")) || jr_seq(jswitch_146, jr_str("SetAnimationName")) {
                l_nameIndex = (1 if jt(jm_equals_1(GDInstruction__uget_type(this), jr_str("SetAnimationName"))) else 3);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                if jr_tv(jt((jx(jm_setAnimation_1(jgetf_gdObject(l_layer), (jx(jm_getAnimation_1((jx(jgetf_gdObject(l_layer)) or_break jbody), (jx(jm_s_1(this, l_nameIndex)) or_break jbody))) or_break jbody))) or_break jbody)), jfm) {
                    jm_resetAnimation_0(l_layer);
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                }
                { break jsw_146; }
            } else if jr_seq(jswitch_146, jr_str("TextContainerCapability::TextContainerBehavior::SetValue")) {
                jm_setText_b_1(l_layer, (jx(jm_s_1(this, 3)) or_break jbody));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                { break jsw_146; }
            } else if jr_seq(jswitch_146, jr_str("TextInput::TextInputObject::Focus")) {
                jm_focus_1((jx(GDTextInputFocus__s_getInstance_0()) or_break jbody), l_layer);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                { break jsw_146; }
            } else if jr_seq(jswitch_146, jr_str("TextInput::TextInputObject::SetText")) || jr_seq(jswitch_146, jr_str("TextObject::String")) {
                jm_setText_b_1(l_layer, (jr_concat((jx(jm_Text_0(l_layer)) or_break jbody), (jx(jm_s_1(this, 2)) or_break jbody)) if jt((jx(jm_equals_1(jr_str("+"), (jx(jm_p_1(this, 1)) or_break jbody))) or_break jbody)) else (jx(jm_s_1(this, 2)) or_break jbody)));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                { break jsw_146; }
            } else if jr_seq(jswitch_146, jr_str("PlatformBehavior::JumpSpeed")) {
                jm_jumpSpeed_2(jgetf_platforms(GDInstruction__uget_state(this)), l_layer, (jx(jm_adjusted_2(this, (jx(jm_jumpSpeed_1((jx(jgetf_platforms(GDInstruction__uget_state(this))) or_break jbody), l_layer)) or_break jbody), 2)) or_break jbody));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                { break jsw_146; }
            } else if jr_seq(jswitch_146, jr_str("PlatformBehavior::Gravity")) {
                jm_gravity_2(jgetf_platforms(GDInstruction__uget_state(this)), l_layer, (jx(jm_adjusted_2(this, (jx(jm_gravity_1((jx(jgetf_platforms(GDInstruction__uget_state(this))) or_break jbody), l_layer)) or_break jbody), 2)) or_break jbody));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                { break jsw_146; }
            } else if jr_seq(jswitch_146, jr_str("PlatformBehavior::MaxFallingSpeed")) {
                jm_maxFall_2(jgetf_platforms(GDInstruction__uget_state(this)), l_layer, (jx(jm_adjusted_2(this, (jx(jm_maxFall_1((jx(jgetf_platforms(GDInstruction__uget_state(this))) or_break jbody), l_layer)) or_break jbody), 2)) or_break jbody));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                { break jsw_146; }
            } else if jr_seq(jswitch_146, jr_str("PlatformBehavior::JumpSustainTime")) {
                jm_sustain_2(jgetf_platforms(GDInstruction__uget_state(this)), l_layer, (jx(jm_adjusted_2(this, (jx(jm_sustain_1((jx(jgetf_platforms(GDInstruction__uget_state(this))) or_break jbody), l_layer)) or_break jbody), 2)) or_break jbody));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                { break jsw_146; }
            } else if jr_seq(jswitch_146, jr_str("PlatformerTrajectory::PlatformerEvaluator::SetJumpHeight")) {
                jm_jumpHeight_2((jx(jgetf_platforms(GDInstruction__uget_state(this))) or_break jbody), l_layer, (jx(jm_n_1(this, 2)) or_break jbody));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                { break jsw_146; }
            } else if jr_seq(jswitch_146, jr_str("PlatformerTrajectory::PlatformerEvaluator::DrawJump")) {
                if true {
                    l_jumpPainters: i64 = jr_own(ArrayList__new_0()); defer jr_ldrop(&l_jumpPainters);
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    jm_collect_2(this, (jx(jm_p_1(this, 2)) or_break jbody), l_jumpPainters);
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    if true {
                        jiterable_155 := jr_own(l_jumpPainters); defer jr_ldrop(&jiterable_155); jr_tpop(jfm);
                        jiterator_155 := jr_own(jm_iterator_0(jiterable_155)); defer jr_ldrop(&jiterator_155); jr_tpop(jfm);
                        for jexc == 0 && jr_tv(jm_hasNext_0(jiterator_155), jfm) != 0 {
                            l_jumpPainter: i64 = jr_own(jm_next_0(jiterator_155)); defer jr_ldrop(&l_jumpPainter); jr_tpop(jfm);
                            if jexc != 0 { break; }
                        if jr_tv(jt(jb(jisa(jclass((jx(jgetf_primitiveDrawing(l_jumpPainter)) or_break jbody)), jcid_GDPrimitiveDrawing))), jfm) {
                            jm_drawJump_2(jgetf_platforms(GDInstruction__uget_state(this)), l_layer, (jx(jgetf_primitiveDrawing(l_jumpPainter)) or_break jbody));
                            jr_tpop(jfm);
                            if jexc != 0 { return 0; }
                        }
                        }
                    }
                    if jexc != 0 { return 0; }
                    { break jsw_146; }
                }
            } else if jr_seq(jswitch_146, jr_str("PrimitiveDrawing::Drawer::ClearShapes")) {
                if jr_tv(jt(jb(jisa(jclass((jx(jgetf_primitiveDrawing(l_layer)) or_break jbody)), jcid_GDPrimitiveDrawing))), jfm) {
                    jm_clearShapes_0(((jx(jgetf_primitiveDrawing(l_layer)) or_break jbody)));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                }
                { break jsw_146; }
            } else if jr_seq(jswitch_146, jr_str("PlatformBehavior::SetCanJump")) {
                jm_allowJump_1((jx(jgetf_platforms(GDInstruction__uget_state(this))) or_break jbody), l_layer);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                { break jsw_146; }
            } else if jr_seq(jswitch_146, jr_str("PlatformBehavior::SimulateControl")) {
                jm_control_2((jx(jgetf_platforms(GDInstruction__uget_state(this))) or_break jbody), l_layer, (jx(jm_s_1(this, 2)) or_break jbody));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                { break jsw_146; }
            } else if jr_seq(jswitch_146, jr_str("ChangeLayer")) {
                if true {
                    l_destination: i64 = jr_own(jm_s_1(this, 1)); defer jr_ldrop(&l_destination);
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    l_anyType: i64 = jr_own(jgetf_gdObject(l_layer)); defer jr_ldrop(&l_anyType);
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    if jr_tv(jt((jx(jm_equals_1(l_destination, (jx(jgetf_gdLayerName(l_anyType)) or_break jbody))) or_break jbody)), jfm) {
                        { break jsw_146; }
                    }
                    l_offset: i64 = jm_layerDepthOffset_1(GDInstruction__uget_state(this), l_destination);
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    jsetf_gdLayerName(l_anyType, l_destination);
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    if jr_tv(jt(jb(jt(jb(l_offset > 200)) || jt(jb((jx(jgetf_placementDepthBase(l_anyType)) or_break jbody) > 200)))), jfm) {
                        l_logical: i64 = ji(jgetf_zOrder(l_anyType) - jgetf_placementDepthBase(l_anyType));
                        jr_tpop(jfm);
                        if jexc != 0 { return 0; }
                        jsetf_placementDepthBase(l_anyType, l_offset);
                        jr_tpop(jfm);
                        if jexc != 0 { return 0; }
                        jsetf_zOrder(l_anyType, ji(l_logical + l_offset));
                        jr_tpop(jfm);
                        if jexc != 0 { return 0; }
                        if jr_tv(jt(jb(jm_getZP_0(l_layer) != (jx(jgetf_zOrder(l_anyType)) or_break jbody))), jfm) {
                            jm_setPosition_3(l_layer, (jx(jm_getXP_0(l_layer)) or_break jbody), jm_getYP_0(l_layer), (jx(jgetf_zOrder(l_anyType)) or_break jbody));
                            jr_tpop(jfm);
                            if jexc != 0 { return 0; }
                            jm_updateDepth_1(GDInstruction__uget_state(this), l_layer);
                            jr_tpop(jfm);
                            if jexc != 0 { return 0; }
                        }
                    }
                    { break jsw_146; }
                }
            } else if jr_seq(jswitch_146, jr_str("SetXY")) || jr_seq(jswitch_146, jr_str("MettreXY")) {
                if jr_tv(jt(jb(jt((jx(jm_equals_1(jr_str("+"), (jx(jm_p_1(this, 1)) or_break jbody))) or_break jbody)) && jt((jx(jm_equals_1(jr_str("+"), (jx(jm_p_1(this, 3)) or_break jbody))) or_break jbody)))), jfm) {
                    jm_moveBy_4((jx(jgetf_eventForces(GDInstruction__uget_state(this))) or_break jbody), l_layer, (jx(jm_n_1(this, 2)) or_break jbody), jm_n_1(this, 4), (jx(jgetf_timeDelta(jgetf_globalsGameTickTimeDelayHelper(GDInstruction__uget_util(this)))) or_break jbody));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    { break jsw_146; }
                }
                l_nextX = jr_d2i((jd(jf((jx(jm_n_1(this, 2)) or_break jbody)) * jf(jl2d(((jm_X_0((jx(jgetf_gdObject(l_layer)) or_break jbody)) if jt(jm_equals_1(jr_str("*"), (jx(jm_p_1(this, 1)) or_break jbody))) else 1)))))));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                l_nextY = jr_d2i((jd(jf((jx(jm_n_1(this, 4)) or_break jbody)) * jf(jl2d(((jm_Y_0((jx(jgetf_gdObject(l_layer)) or_break jbody)) if jt(jm_equals_1(jr_str("*"), (jx(jm_p_1(this, 3)) or_break jbody))) else 1)))))));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                jm_setX_b_1((jx(jgetf_gdObject(l_layer)) or_break jbody), l_nextX);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                jm_setY_b_1((jx(jgetf_gdObject(l_layer)) or_break jbody), l_nextY);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                jm_updatePosition_0(l_layer);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                { break jsw_146; }
            } else if jr_seq(jswitch_146, jr_str("SetX")) || jr_seq(jswitch_146, jr_str("SetY")) || jr_seq(jswitch_146, jr_str("MettreX")) || jr_seq(jswitch_146, jr_str("MettreY")) {
                l_horizontal = jb(jt((jx(jm_equals_1(GDInstruction__uget_type(this), jr_str("MettreX"))) or_break jbody)) || jt(jm_equals_1(GDInstruction__uget_type(this), jr_str("SetX"))));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                l_current = (jm_X_0((jx(jgetf_gdObject(l_layer)) or_break jbody)) if jt(l_horizontal) else jm_Y_0((jx(jgetf_gdObject(l_layer)) or_break jbody)));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                l_operand = jm_n_1(this, 2);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                l_result = 0;
                jsw_156: {
                    jswitch_156 := jr_own((jx(jm_p_1(this, 1)) or_break jbody)); defer jr_ldrop(&jswitch_156); jr_tpop(jfm);
                    if jr_seq(jswitch_156, jr_str("=")) || jr_seq(jswitch_156, jr_str("")) {
                        l_result = jr_d2i(l_operand);
                        jr_tpop(jfm);
                        { break jsw_156; }
                    } else if jr_seq(jswitch_156, jr_str("+")) {
                        l_result = jr_d2i((jd(jf(jl2d(l_current)) + jf(l_operand))));
                        jr_tpop(jfm);
                        { break jsw_156; }
                    } else if jr_seq(jswitch_156, jr_str("-")) {
                        l_result = jr_d2i((jd(jf(jl2d(l_current)) - jf(l_operand))));
                        jr_tpop(jfm);
                        { break jsw_156; }
                    } else if jr_seq(jswitch_156, jr_str("*")) {
                        l_result = jr_d2i((jd(jf(jl2d(l_current)) * jf(l_operand))));
                        jr_tpop(jfm);
                        { break jsw_156; }
                    } else if jr_seq(jswitch_156, jr_str("/")) {
                        if jr_tv(jt(jb(jf(l_operand) == jf(jd(0.0)))), jfm) {
                            { return 0; }
                        }
                        l_result = jr_d2i((jd(jf(jl2d(l_current)) / jf(l_operand))));
                        jr_tpop(jfm);
                        { break jsw_156; }
                    } else {
                        jthrow(IllegalArgumentException__new_1((jx(jm_p_1(this, 1)) or_break jbody)));
                        jr_tpop(jfm);
                        if jexc != 0 { return 0; }
                    }
                }
                if jr_tv(jt(l_horizontal), jfm) {
                    jm_setX_b_1((jx(jgetf_gdObject(l_layer)) or_break jbody), l_result);
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                } else {
                    jm_setY_b_1((jx(jgetf_gdObject(l_layer)) or_break jbody), l_result);
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                }
                jm_updatePosition_0(l_layer);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                { break jsw_146; }
            } else if jr_seq(jswitch_146, jr_str("VideoAction::Play")) {
                jm_play_0((jx(jgetf_video(jgetf_gdObject(l_layer))) or_break jbody));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                { break jsw_146; }
            } else if jr_seq(jswitch_146, jr_str("VideoAction::Pause")) {
                jm_pause_0((jx(jgetf_video(jgetf_gdObject(l_layer))) or_break jbody));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                { break jsw_146; }
            } else if jr_seq(jswitch_146, jr_str("VideoAction::Mute")) {
                jm_mute_1((jx(jgetf_video(jgetf_gdObject(l_layer))) or_break jbody), jb(jt((jx(jm_equalsIgnoreCase_1(jr_str("yes"), (jx(jm_p_1(this, 1)) or_break jbody))) or_break jbody)) || jt((jx(jm_equalsIgnoreCase_1(jr_str("true"), (jx(jm_p_1(this, 1)) or_break jbody))) or_break jbody))));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                { break jsw_146; }
            } else if jr_seq(jswitch_146, jr_str("VideoAction::Loop")) {
                jm_loop_1((jx(jgetf_video(jgetf_gdObject(l_layer))) or_break jbody), jb(jt((jx(jm_equalsIgnoreCase_1(jr_str("yes"), (jx(jm_p_1(this, 1)) or_break jbody))) or_break jbody)) || jt((jx(jm_equalsIgnoreCase_1(jr_str("true"), (jx(jm_p_1(this, 1)) or_break jbody))) or_break jbody))));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                { break jsw_146; }
            } else if jr_seq(jswitch_146, jr_str("VideoAction::SetVolume")) {
                jm_volume_1(jgetf_video(jgetf_gdObject(l_layer)), (jx(jm_adjusted_2(this, (jx(jm_volume_0((jx(jgetf_video(jgetf_gdObject(l_layer))) or_break jbody))) or_break jbody), 1)) or_break jbody));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                { break jsw_146; }
            } else if jr_seq(jswitch_146, jr_str("VideoAction::SetTime")) {
                jm_seek_1(jgetf_video(jgetf_gdObject(l_layer)), (jx(jm_adjusted_2(this, (jx(jm_time_0((jx(jgetf_video(jgetf_gdObject(l_layer))) or_break jbody))) or_break jbody), 1)) or_break jbody));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                { break jsw_146; }
            } else if jr_seq(jswitch_146, jr_str("ModVarObjet")) || jr_seq(jswitch_146, jr_str("SetNumberObjectVariable")) {
                jr_lset(&l_field, (jm_structurePath_1(this, (jx(jm_p_1(this, 1)) or_break jbody)) if jt((jx(jm_contains_1((jx(jm_p_1(this, 1)) or_break jbody), jr_str("["))) or_break jbody)) else jm_p_1(this, 1)));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                l_number = jm_n_1(this, 3);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                l_priorNumber = (jd(0.0) if jt(jb(jt(jm_equals_1(jr_str("="), (jx(jm_p_1(this, 2)) or_break jbody))) || jt(jnot(jm_has_2(GDInstruction__uget_variables(this), (jx(jgetf_gdObject(l_layer)) or_break jbody), l_field))))) else jm_doubleValue_0(((jx(jm_get_2(GDInstruction__uget_variables(this), (jx(jgetf_gdObject(l_layer)) or_break jbody), l_field)) or_break jbody))));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                l_updated = 0;
                jsw_157: {
                    jswitch_157 := jr_own((jx(jm_p_1(this, 2)) or_break jbody)); defer jr_ldrop(&jswitch_157); jr_tpop(jfm);
                    if jr_seq(jswitch_157, jr_str("+")) {
                        l_updated = jd(jf(l_priorNumber) + jf(l_number));
                        jr_tpop(jfm);
                        { break jsw_157; }
                    } else if jr_seq(jswitch_157, jr_str("-")) {
                        l_updated = jd(jf(l_priorNumber) - jf(l_number));
                        jr_tpop(jfm);
                        { break jsw_157; }
                    } else if jr_seq(jswitch_157, jr_str("*")) {
                        l_updated = jd(jf(l_priorNumber) * jf(l_number));
                        jr_tpop(jfm);
                        { break jsw_157; }
                    } else if jr_seq(jswitch_157, jr_str("/")) {
                        if jr_tv(jt(jb(jf(l_number) == jf(jd(0.0)))), jfm) {
                            { return 0; }
                        }
                        l_updated = jd(jf(l_priorNumber) / jf(l_number));
                        jr_tpop(jfm);
                        { break jsw_157; }
                    } else {
                        l_updated = l_number;
                        jr_tpop(jfm);
                    }
                }
                jm_set_3(GDInstruction__uget_variables(this), (jx(jgetf_gdObject(l_layer)) or_break jbody), l_field, Double__s_valueOf_1(l_updated));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                { break jsw_146; }
            } else if jr_seq(jswitch_146, jr_str("Bounce::Bounce::BounceOff")) || jr_seq(jswitch_146, jr_str("Bounce::Bounce::BounceOffHorizontally")) || jr_seq(jswitch_146, jr_str("Bounce::Bounce::BounceOffVertically")) {
                jm_bounce_1(this, l_layer);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                { break jsw_146; }
            } else if jr_seq(jswitch_146, jr_str("PanelSpriteContinuousBar::PanelSpriteContinuousBar::SetMaxValue")) {
                jm_setMaximum_1((jx(jm_control_0(l_layer)) or_break jbody), (jx(jm_adjusted_2(this, (jx(jm_maximum_0((jx(jm_control_0(l_layer)) or_break jbody))) or_break jbody), 1)) or_break jbody));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                { break jsw_146; }
            } else if jr_seq(jswitch_146, jr_str("PanelSpriteContinuousBar::PanelSpriteContinuousBar::SetValue")) {
                if jr_tv(jt((jx(jm_isMeter_0((jx(jgetf_viewControl(l_layer)) or_break jbody))) or_break jbody)), jfm) {
                    jm_setValue_1((jx(jm_control_0(l_layer)) or_break jbody), (jx(jm_adjusted_2(this, (jx(jm_value_0((jx(jm_control_0(l_layer)) or_break jbody))) or_break jbody), 1)) or_break jbody));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    { break jsw_146; }
                }
                jm_setBarValue_1(l_layer, (jx(jm_adjusted_2(this, (jx(jm_barValue_0(l_layer)) or_break jbody), 1)) or_break jbody));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                { break jsw_146; }
            } else if jr_seq(jswitch_146, jr_str("ResourceBar::ResourceBar::SetValue")) {
                jm_setBarValue_1(l_layer, (jx(jm_adjusted_2(this, (jx(jm_barValue_0(l_layer)) or_break jbody), 1)) or_break jbody));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                { break jsw_146; }
            } else if jr_seq(jswitch_146, jr_str("AbilityBar::AbilityBar::AddAbility")) {
                jm_add_6((jx(jgetf_abilities(l_layer)) or_break jbody), (jx(jm_s_1(this, 1)) or_break jbody), (jx(jm_s_1(this, 2)) or_break jbody), (jx(jm_s_1(this, 3)) or_break jbody), (jx(jm_s_1(this, 4)) or_break jbody), (jx(jm_n_1(this, 5)) or_break jbody), jr_d2i((jx(jm_n_1(this, 6)) or_break jbody)));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                { break jsw_146; }
            } else if jr_seq(jswitch_146, jr_str("AbilityBar::AbilityBar::SetLocked")) {
                jm_lock_2((jx(jgetf_abilities(l_layer)) or_break jbody), (jx(jm_s_1(this, 1)) or_break jbody), jb(jt(jb(jt((jx(jm_equals_1(jr_str("yes"), (jx(jm_p_1(this, 2)) or_break jbody))) or_break jbody)) || jt((jx(jm_equals_1(jr_str("oui"), (jx(jm_p_1(this, 2)) or_break jbody))) or_break jbody)))) || jt((jx(Boolean__s_parseBoolean_1((jx(jm_p_1(this, 2)) or_break jbody))) or_break jbody))));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                { break jsw_146; }
            } else if jr_seq(jswitch_146, jr_str("AbilityBar::AbilityBar::SetHighlighted")) {
                jm_highlight_2((jx(jgetf_abilities(l_layer)) or_break jbody), (jx(jm_s_1(this, 1)) or_break jbody), jb(jt(jb(jt((jx(jm_equals_1(jr_str("yes"), (jx(jm_p_1(this, 2)) or_break jbody))) or_break jbody)) || jt((jx(jm_equals_1(jr_str("oui"), (jx(jm_p_1(this, 2)) or_break jbody))) or_break jbody)))) || jt((jx(Boolean__s_parseBoolean_1((jx(jm_p_1(this, 2)) or_break jbody))) or_break jbody))));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                { break jsw_146; }
            } else if jr_seq(jswitch_146, jr_str("AbilityBar::AbilityBar::ResetAllCooldowns")) {
                jm_reset_0((jx(jgetf_abilities(l_layer)) or_break jbody));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                { break jsw_146; }
            } else if jr_seq(jswitch_146, jr_str("ScoreCounter::ScoreCounter::SetScore")) {
                jm_setScore_1(l_layer, (jx(jm_adjusted_2(this, (jx(jm_score_0(l_layer)) or_break jbody), 1)) or_break jbody));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                { break jsw_146; }
            } else if jr_seq(jswitch_146, jr_str("PanelSpriteButton::PanelSpriteButton::SetLabelText")) {
                if jr_tv(jt((jx(jm_setAnimation_1(jgetf_gdObject(l_layer), (jx(jm_getAnimation_1((jx(jgetf_gdObject(l_layer)) or_break jbody), (jx(jm_s_1(this, 1)) or_break jbody))) or_break jbody))) or_break jbody)), jfm) {
                    jm_resetAnimation_0(l_layer);
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                }
                { break jsw_146; }
            } else if jr_seq(jswitch_146, jr_str("TextObject::Text::SetFontSize")) {
                jsetf_fontPixels((jx(jm_textStyle_0(l_layer)) or_break jbody), (jx(jm_adjusted_2(this, (jx(jgetf_fontPixels(jm_textStyle_0(l_layer))) or_break jbody), 1)) or_break jbody));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                jm_refreshDimensions_0((jx(jm_textStyle_0(l_layer)) or_break jbody));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                { break jsw_146; }
            } else if jr_seq(jswitch_146, jr_str("TextObject::Scale")) {
                jsetf_fontScale((jx(jm_textStyle_0(l_layer)) or_break jbody), jr_dabs((jx(jm_adjusted_2(this, (jx(jgetf_fontScale(jm_textStyle_0(l_layer))) or_break jbody), 1)) or_break jbody)));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                jm_refreshDimensions_0((jx(jm_textStyle_0(l_layer)) or_break jbody));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                { break jsw_146; }
            } else if jr_seq(jswitch_146, jr_str("TextObject::WrappingWidth")) {
                jsetf_naturalWrap((jx(jm_textStyle_0(l_layer)) or_break jbody), (jx(jm_adjusted_2(this, (jx(jgetf_naturalWrap(jm_textStyle_0(l_layer))) or_break jbody), 1)) or_break jbody));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                jm_refreshDimensions_0((jx(jm_textStyle_0(l_layer)) or_break jbody));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                { break jsw_146; }
            } else if jr_seq(jswitch_146, jr_str("BBText::SetWrappingWidth")) {
                jsetf_wrap((jx(jm_textStyle_0(l_layer)) or_break jbody), jr_lmax(0, jr_d2i((jx(jm_adjusted_2(this, (jx(jl2d(jgetf_wrap(jm_textStyle_0(l_layer)))) or_break jbody), 1)) or_break jbody))));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                { break jsw_146; }
            } else if jr_seq(jswitch_146, jr_str("BBText::SetColor")) {
                jsetf_color((jx(jm_textStyle_0(l_layer)) or_break jbody), (jx(GDRichText__s_rgb_1((jx(jm_s_1(this, 1)) or_break jbody))) or_break jbody));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                { break jsw_146; }
            } else if jr_seq(jswitch_146, jr_str("OrbitingObjects::OrbitingObjectEmitter::SetRadiusX")) || jr_seq(jswitch_146, jr_str("OrbitingObjects::OrbitingObjectEmitter::SetRadiusY")) || jr_seq(jswitch_146, jr_str("OrbitingObjects::OrbitingObjectEmitter::SetQuantity")) || jr_seq(jswitch_146, jr_str("OrbitingObjects::OrbitingObjectEmitter::SetOrbitAngularSpeed")) || jr_seq(jswitch_146, jr_str("OrbitingObjects::OrbitingObjectEmitter::SetSpiningSpeed")) || jr_seq(jswitch_146, jr_str("OrbitingObjects::OrbitingObjectEmitter::AnimateOrbitingObjects")) {
                jm_orbit_1(this, l_layer);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                { break jsw_146; }
            } else if jr_seq(jswitch_146, jr_str("ScalableCapability::ScalableBehavior::SetY")) || jr_seq(jswitch_146, jr_str("ChangeScaleHeight")) {
                jsetf_scaleY(jgetf_gdObject(l_layer), jd2f(jr_dmax(jd(0.0), (jx(jm_adjusted_2(this, (jx(jgetf_scaleY(jgetf_gdObject(l_layer))) or_break jbody), (1 if jt((jx(jm_equals_1(GDInstruction__uget_type(this), jr_str("ChangeScaleHeight"))) or_break jbody)) else 2))) or_break jbody))));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                jm_setScalable_0(l_layer);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                jm_updateGDObject_1(l_layer, 0);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                jm_updateSize_0(l_layer);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                { break jsw_146; }
            } else if jr_seq(jswitch_146, jr_str("ScalableCapability::ScalableBehavior::SetX")) || jr_seq(jswitch_146, jr_str("ChangeScaleWidth")) {
                jm_setScaleWidth_1(l_layer, jd2f(jr_dmax(jd(0.0), (jx(jm_adjusted_2(this, (jx(jgetf_scaleX(jgetf_gdObject(l_layer))) or_break jbody), (1 if jt((jx(jm_equals_1(GDInstruction__uget_type(this), jr_str("ChangeScaleWidth"))) or_break jbody)) else 2))) or_break jbody))));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                { break jsw_146; }
            } else if jr_seq(jswitch_146, jr_str("ChangeScale")) {
                l_scaleValue = jd2f(jm_n_1(this, 2));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                jsetf_scaleX((jx(jgetf_gdObject(l_layer)) or_break jbody), l_scaleValue);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                jsetf_scaleY((jx(jgetf_gdObject(l_layer)) or_break jbody), l_scaleValue);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                jm_updateSize_0(l_layer);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                { break jsw_146; }
            } else if jr_seq(jswitch_146, jr_str("LevelSelector::LevelSelector::SetUnlockedLevelCount")) {
                jsetf_unlocked(jgetf_selector(l_layer), jr_d2i((jx(jm_adjusted_2(this, (jx(jl2d(jgetf_unlocked(jgetf_selector(l_layer)))) or_break jbody), 1)) or_break jbody)));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                { break jsw_146; }
            } else if jr_seq(jswitch_146, jr_str("LevelSelector::LevelSelector::SetStarsFromArray")) {
                jr_lset(&l_starPath, jm_structurePath_1(this, (jx(jm_p_1(this, 1)) or_break jbody)));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                jr_lset(&l_stars, jm_get_2(GDInstruction__uget_variables(this), (jx(jm_owner_1(this, l_starPath)) or_break jbody), l_starPath));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                if jr_tv(jt(jb(jisa(jclass(l_stars), jcid_JArray))), jfm) {
                    jm_setStars_1((jx(jgetf_selector(l_layer)) or_break jbody), l_stars);
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                }
                { break jsw_146; }
            } else if jr_seq(jswitch_146, jr_str("LevelSelector::LevelSelector::GoToPageOfLevel")) {
                jm_goToLevel_1((jx(jgetf_selector(l_layer)) or_break jbody), jr_d2i((jx(jm_n_1(this, 1)) or_break jbody)));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                { break jsw_146; }
            } else if jr_seq(jswitch_146, jr_str("SetZOrder")) || jr_seq(jswitch_146, jr_str("ChangePlan")) {
                l_operandZ = jm_n_1(this, 2);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                jsetf_zOrder((jx(jgetf_gdObject(l_layer)) or_break jbody), jr_d2i(((jd(jf((jx(jl2d(jgetf_zOrder(jgetf_gdObject(l_layer)))) or_break jbody)) + jf(l_operandZ)) if jt((jx(jm_equals_1(jr_str("+"), (jx(jm_p_1(this, 1)) or_break jbody))) or_break jbody)) else (jd(jf((jx(jl2d(jgetf_zOrder(jgetf_gdObject(l_layer)))) or_break jbody)) - jf(l_operandZ)) if jt((jx(jm_equals_1(jr_str("-"), (jx(jm_p_1(this, 1)) or_break jbody))) or_break jbody)) else l_operandZ)))));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                if jr_tv(jt((jx(jm_equals_1(jr_str("="), (jx(jm_p_1(this, 1)) or_break jbody))) or_break jbody)), jfm) {
                    jsetf_zOrder((jx(jgetf_gdObject(l_layer)) or_break jbody), ji(jgetf_zOrder((jx(jgetf_gdObject(l_layer)) or_break jbody)) + (jx(jgetf_placementDepthBase(jgetf_gdObject(l_layer))) or_break jbody)));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                }
                if jr_tv(jt(jb(jm_getZP_0(l_layer) != (jx(jgetf_zOrder(jgetf_gdObject(l_layer))) or_break jbody))), jfm) {
                    jm_moveDXYZ_3(l_layer, 0, 0, ji((jx(jgetf_zOrder(jgetf_gdObject(l_layer))) or_break jbody) - (jx(jm_getZP_0(l_layer)) or_break jbody)));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    jm_updateDepth_1(GDInstruction__uget_state(this), l_layer);
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                }
                { break jsw_146; }
            } else if jr_seq(jswitch_146, jr_str("Health::Health::Hit")) {
                jr_lset(&l_hitArgs, jr_arrayOfR([]i64{GDInstruction__uget_healthDefaults(this), l_layer, (jx(jm_p_1(this, 1)) or_break jbody), (jx(Double__s_valueOf_1(jm_n_1(this, 2))) or_break jbody), (jx(jm_p_1(this, 3)) or_break jbody), jm_p_1(this, 4)}));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                jm_processExtensionParams_4((jx(jm_get_1(GDInstruction__uget_behaviorExpressions(this), GDInstruction__uget_type(this))) or_break jbody), l_hitArgs, jr_newArray(6), jr_newArray(6), jr_newArray(6));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                { break jsw_146; }
            } else if jr_seq(jswitch_146, jr_str("Health::Health::SetHealth")) {
                jr_lset(&l_healthArgs, jr_arrayOfR([]i64{jr_str(""), l_layer, (jx(jm_p_1(this, 1)) or_break jbody), Double__s_valueOf_1(jm_n_1(this, 2))}));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                jm_processExtensionParams_4((jx(jm_get_1(GDInstruction__uget_behaviorExpressions(this), GDInstruction__uget_type(this))) or_break jbody), l_healthArgs, jr_newArray(4), jr_newArray(4), jr_newArray(4));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                { break jsw_146; }
            } else if jr_seq(jswitch_146, jr_str("Turret::Turret::MoveClockwise")) {
                jm_moveClockwise_0((jx(jm_turret_1((jx(jgetf_gdObject(l_layer)) or_break jbody), (jx(jm_p_1(this, 1)) or_break jbody))) or_break jbody));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                { break jsw_146; }
            } else if jr_seq(jswitch_146, jr_str("Turret::Turret::MoveCounterClockwise")) {
                jm_moveCounterClockwise_0((jx(jm_turret_1((jx(jgetf_gdObject(l_layer)) or_break jbody), (jx(jm_p_1(this, 1)) or_break jbody))) or_break jbody));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                { break jsw_146; }
            } else if jr_seq(jswitch_146, jr_str("Turret::Turret::MoveToward")) {
                jm_moveToward_4(jm_turret_1((jx(jgetf_gdObject(l_layer)) or_break jbody), (jx(jm_p_1(this, 1)) or_break jbody)), (jx(jgetf_gdObject(l_layer)) or_break jbody), (jx(jm_n_1(this, 2)) or_break jbody), (jx(jm_n_1(this, 3)) or_break jbody), (jx(jm_n_1(this, 4)) or_break jbody));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                { break jsw_146; }
            } else if jr_seq(jswitch_146, jr_str("Turret::Turret::SetAimingAngleToward")) {
                jm_aimToward_3((jx(jm_turret_1((jx(jgetf_gdObject(l_layer)) or_break jbody), (jx(jm_p_1(this, 1)) or_break jbody))) or_break jbody), l_layer, (jx(jm_n_1(this, 2)) or_break jbody), (jx(jm_n_1(this, 3)) or_break jbody));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                { break jsw_146; }
            } else if jr_seq(jswitch_146, jr_str("Turret::Turret::SetAimingAngle")) {
                jm_aim_2((jx(jm_turret_1((jx(jgetf_gdObject(l_layer)) or_break jbody), (jx(jm_p_1(this, 1)) or_break jbody))) or_break jbody), l_layer, (jx(jm_n_1(this, 2)) or_break jbody));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                { break jsw_146; }
            } else if jr_seq(jswitch_146, jr_str("PutAroundObject")) {
                if true {
                    l_centers: i64 = jr_own(ArrayList__new_0()); defer jr_ldrop(&l_centers);
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    jm_collect_2(this, (jx(jm_p_1(this, 1)) or_break jbody), l_centers);
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    if jr_tv(jt((jx(jm_isEmpty_0(l_centers)) or_break jbody)), jfm) {
                        { break jsw_146; }
                    }
                    l_pivot: i64 = jr_own(jgetf_gdObject(jm_sourceLayer_1(this, l_centers))); defer jr_ldrop(&l_pivot);
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    l_radius: i64 = jm_n_1(this, 2);
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    l_bearing: i64 = Math__s_toRadians_1(jm_n_1(this, 3));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    jm_setPosition_3(l_layer, ji(ji(Math__s_round_1(jd(jf(jl2d(jm_CenterX_0(l_pivot))) + jf(jd(jf(l_radius) * jf(Math__s_cos_1(l_bearing))))))) - jidiv((jx(jgetf_width(jgetf_gdObject(l_layer))) or_break jbody), 2)), ji(ji(Math__s_round_1(jd(jf(jl2d(jm_CenterY_0(l_pivot))) + jf(jd(jf(l_radius) * jf(Math__s_sin_1(l_bearing))))))) - jidiv((jx(jgetf_height(jgetf_gdObject(l_layer))) or_break jbody), 2)), (jx(jm_getZP_0(l_layer)) or_break jbody));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    jm_updateGDObject_1(l_layer, 0);
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    { break jsw_146; }
                }
            } else if jr_seq(jswitch_146, jr_str("PutAroundPosition")) {
                if true {
                    l_radius: i64 = jm_n_1(this, 3);
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    l_bearing: i64 = Math__s_toRadians_1(jm_n_1(this, 4));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    jm_setPosition_3(l_layer, ji(ji(Math__s_round_1(jd(jf(jm_n_1(this, 1)) + jf(jd(jf(l_radius) * jf(Math__s_cos_1(l_bearing))))))) - jidiv((jx(jgetf_width(jgetf_gdObject(l_layer))) or_break jbody), 2)), ji(ji(Math__s_round_1(jd(jf(jm_n_1(this, 2)) + jf(jd(jf(l_radius) * jf(Math__s_sin_1(l_bearing))))))) - jidiv((jx(jgetf_height(jgetf_gdObject(l_layer))) or_break jbody), 2)), (jx(jm_getZP_0(l_layer)) or_break jbody));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    jm_updateGDObject_1(l_layer, 0);
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    { break jsw_146; }
                }
            } else if jr_seq(jswitch_146, jr_str("MagneticEffect::MagneticEffect::StopAttraction")) {
                jm_remove_1((jx(jgetf_attracted(GDInstruction__uget_state(this))) or_break jbody), l_layer);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                { break jsw_146; }
            } else if jr_seq(jswitch_146, jr_str("MagneticEffect::MagneticEffect::Attraction")) {
                jr_lset(&l_magnets, ArrayList__new_0());
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                jm_collect_2(this, (jx(jm_p_1(this, 2)) or_break jbody), l_magnets);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                if jr_tv(jt((jx(jm_isEmpty_0(l_magnets)) or_break jbody)), jfm) {
                    { break jsw_146; }
                }
                jr_lset(&l_magnet, jm_sourceLayer_1(this, l_magnets));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                l_magneticX = jl2d(ji(jm_CenterX_0((jx(jgetf_gdObject(l_magnet)) or_break jbody)) - jm_CenterX_0((jx(jgetf_gdObject(l_layer)) or_break jbody))));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                l_magneticY = jl2d(ji(jm_CenterY_0((jx(jgetf_gdObject(l_magnet)) or_break jbody)) - jm_CenterY_0((jx(jgetf_gdObject(l_layer)) or_break jbody))));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                l_separation = Math__s_hypot_2(l_magneticX, l_magneticY);
                jr_tpop(jfm);
                if jr_tv(jt(jb(jf(l_separation) < jf((jx(jm_n_1(this, 3)) or_break jbody)))), jfm) {
                    jm_put_2((jx(jgetf_attracted(GDInstruction__uget_state(this))) or_break jbody), l_layer, Boolean__sget_TRUE());
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                }
                if jr_tv(jt((jx(jm_containsKey_1((jx(jgetf_attracted(GDInstruction__uget_state(this))) or_break jbody), l_layer)) or_break jbody)), jfm) {
                    if jr_tv(jt(jb(jt(jb(jf(l_separation) == jf(jd(0.0)))) || jt((jx(GDInstruction__s_intersects_2(l_layer, l_magnet)) or_break jbody)))), jfm) {
                        jm_stop_1((jx(jgetf_eventForces(GDInstruction__uget_state(this))) or_break jbody), l_layer);
                        jr_tpop(jfm);
                        if jexc != 0 { return 0; }
                    } else {
                        l_speed: i64 = jm_n_1(this, 4);
                        jr_tpop(jfm);
                        if jexc != 0 { return 0; }
                        if jr_tv(jt((jx(Double__s_isFinite_1(l_speed)) or_break jbody)), jfm) {
                            jm_impulse_4(jgetf_eventForces(GDInstruction__uget_state(this)), l_layer, Math__s_toDegrees_1(Math__s_atan2_2(l_magneticY, l_magneticX)), l_speed, (jx(jgetf_timeDelta(jgetf_globalsGameTickTimeDelayHelper(GDInstruction__uget_util(this)))) or_break jbody));
                            jr_tpop(jfm);
                            if jexc != 0 { return 0; }
                        }
                    }
                    if jr_tv(jt(jb(jt(jb(jt(jnot((jx(jm_equals_1(jr_str("yes"), (jx(jm_p_1(this, 5)) or_break jbody))) or_break jbody))) && jt(jnot((jx(Boolean__s_parseBoolean_1((jx(jm_p_1(this, 5)) or_break jbody))) or_break jbody))))) && jt(jb(jf(l_separation) >= jf((jx(jm_n_1(this, 3)) or_break jbody)))))), jfm) {
                        jm_remove_1((jx(jgetf_attracted(GDInstruction__uget_state(this))) or_break jbody), l_layer);
                        jr_tpop(jfm);
                        if jexc != 0 { return 0; }
                    }
                }
                { break jsw_146; }
            } else if jr_seq(jswitch_146, jr_str("RectangleMovement::RectangleMovement::ToogleClockwise")) {
                jm_toggle_0((jx(jgetf_rectanglePath(l_layer)) or_break jbody));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                { break jsw_146; }
            } else if jr_seq(jswitch_146, jr_str("RectangleMovement::RectangleMovement::TeleportToCorner")) {
                jm_corner_1((jx(jgetf_rectanglePath(l_layer)) or_break jbody), (jx(jm_s_1(this, 2)) or_break jbody));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                { break jsw_146; }
            } else if jr_seq(jswitch_146, jr_str("RectangleMovement::RectangleMovement::SetLeft")) || jr_seq(jswitch_146, jr_str("RectangleMovement::RectangleMovement::SetRight")) || jr_seq(jswitch_146, jr_str("RectangleMovement::RectangleMovement::SetTop")) || jr_seq(jswitch_146, jr_str("RectangleMovement::RectangleMovement::SetBottom")) || jr_seq(jswitch_146, jr_str("RectangleMovement::RectangleMovement::SetHorizontalEdgeDuration")) || jr_seq(jswitch_146, jr_str("RectangleMovement::RectangleMovement::SetVerticalEdgeDuration")) {
                jm_set_2((jx(jgetf_rectanglePath(l_layer)) or_break jbody), (jx(jm_substring_1(GDInstruction__uget_type(this), ji((jx(String__m_lastIndexOfChar_1(GDInstruction__uget_type(this), 58)) or_break jbody) + 1))) or_break jbody), (jx(jm_n_1(this, 2)) or_break jbody));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                { break jsw_146; }
            } else if jr_seq(jswitch_146, jr_str("CurvedMovement::SpeedPathMovement::SetPath")) {
                jm_assign_3((jx(jgetf_curves(GDInstruction__uget_state(this))) or_break jbody), l_layer, (jx(jm_s_1(this, 2)) or_break jbody), jb(jt((jx(jm_equals_1(jr_str("yes"), (jx(jm_p_1(this, 4)) or_break jbody))) or_break jbody)) || jt((jx(jm_equals_1(jr_str("true"), (jx(jm_p_1(this, 4)) or_break jbody))) or_break jbody))));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                { break jsw_146; }
            } else if jr_seq(jswitch_146, jr_str("CurvedMovement::SpeedPathMovement::SetPositionOnPath")) {
                jm_position_2((jx(jgetf_curves(GDInstruction__uget_state(this))) or_break jbody), l_layer, (jx(jm_n_1(this, 3)) or_break jbody));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                { break jsw_146; }
            } else if jr_seq(jswitch_146, jr_str("CurvedMovement::SpeedPathMovement::AccelarateAt")) {
                jm_accelerate_3((jx(jgetf_curves(GDInstruction__uget_state(this))) or_break jbody), l_layer, (jx(jm_n_1(this, 2)) or_break jbody), (jx(jm_n_1(this, 3)) or_break jbody));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                { break jsw_146; }
            } else if jr_seq(jswitch_146, jr_str("TourneVers")) || jr_seq(jswitch_146, jr_str("AddForceTowardObject")) || jr_seq(jswitch_146, jr_str("AddForceVers")) {
                jr_lset(&l_destinations, ArrayList__new_0());
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                jm_collect_2(this, (jx(jm_p_1(this, 1)) or_break jbody), l_destinations);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                if jr_tv(jt((jx(jm_isEmpty_0(l_destinations)) or_break jbody)), jfm) {
                    { break jsw_146; }
                }
                jr_lset(&l_target, jgetf_gdObject(jm_get_1(l_destinations, 0)));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                l_heading = Math__s_toDegrees_1(Math__s_atan2_2(jl2d(ji(jm_CenterY_0(l_target) - (jx(jm_CenterY_0((jx(jgetf_gdObject(l_layer)) or_break jbody))) or_break jbody))), jl2d(ji(jm_CenterX_0(l_target) - jm_CenterX_0((jx(jgetf_gdObject(l_layer)) or_break jbody))))));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                if jr_tv(jt((jx(jm_equals_1(jr_str("TourneVers"), GDInstruction__uget_type(this))) or_break jbody)), jfm) {
                    if jr_tv(jt(jb(jt(jb(jm_CenterX_0(l_target) != (jx(jm_CenterX_0((jx(jgetf_gdObject(l_layer)) or_break jbody))) or_break jbody))) || jt(jb(jm_CenterY_0(l_target) != (jx(jm_CenterY_0((jx(jgetf_gdObject(l_layer)) or_break jbody))) or_break jbody))))), jfm) {
                        jm_setAngle_2((jx(jgetf_gdObject(l_layer)) or_break jbody), jr_i16(Math__s_round_1(l_heading)), l_layer);
                        jr_tpop(jfm);
                        if jexc != 0 { return 0; }
                    }
                    { break jsw_146; }
                }
                if jr_tv(jt(jb(jf((jx(jm_n_1(this, 3)) or_break jbody)) == jf(jd(0.0)))), jfm) {
                    jm_impulse_4((jx(jgetf_eventForces(GDInstruction__uget_state(this))) or_break jbody), l_layer, l_heading, jm_n_1(this, 2), (jx(jgetf_timeDelta(jgetf_globalsGameTickTimeDelayHelper(GDInstruction__uget_util(this)))) or_break jbody));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                } else if jr_tv(jt(jb(jt((jx(jm_equals_1(GDInstruction__uget_type(this), jr_str("AddForceTowardObject"))) or_break jbody)) && jt((jx(jm_equals_1(jr_str("1"), (jx(jm_p_1(this, 3)) or_break jbody))) or_break jbody)))), jfm) {
                    jm_add_3((jx(jgetf_eventForces(GDInstruction__uget_state(this))) or_break jbody), l_layer, l_heading, (jx(jm_n_1(this, 2)) or_break jbody));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                } else {
                    jm_AddForceUsingPolarCoordinates_3(l_layer, l_heading, (jx(jm_n_1(this, 2)) or_break jbody), (jx(jm_n_1(this, 3)) or_break jbody));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                }
                { break jsw_146; }
            } else if jr_seq(jswitch_146, jr_str("AddForceAL")) {
                if jr_tv(jt(jb(jt((jb(jt(jb(jt(GDInstruction__uget_accumulatedForce(this)) || jt(GDInstruction__uget_createdOrbitTarget(this)))) || jt((jx(jm_contains_1((jx(jm_p_1(this, 2)) or_break jbody), jr_str(".Value("))) or_break jbody))))) && jt(jb(jf((jx(jm_n_1(this, 3)) or_break jbody)) != jf(jd(0.0)))))), jfm) {
                    jm_add_3((jx(jgetf_eventForces(GDInstruction__uget_state(this))) or_break jbody), l_layer, (jx(jm_n_1(this, 1)) or_break jbody), (jx(jm_n_1(this, 2)) or_break jbody));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                } else if jr_tv(jt(jb(jt(jb(jf((jx(jm_n_1(this, 3)) or_break jbody)) == jf(jd(0.0)))) && jt(jnot((jx(jm_contains_1((jx(jm_p_1(this, 1)) or_break jbody), jr_str("LinearVelocityAngle("))) or_break jbody))))), jfm) {
                    jm_impulse_4((jx(jgetf_eventForces(GDInstruction__uget_state(this))) or_break jbody), l_layer, (jx(jm_n_1(this, 1)) or_break jbody), jm_n_1(this, 2), (jx(jgetf_timeDelta(jgetf_globalsGameTickTimeDelayHelper(GDInstruction__uget_util(this)))) or_break jbody));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                } else {
                    jm_AddForceUsingPolarCoordinates_3(l_layer, ((jx(jl2d(jm_linearVelocityAngle_0(l_layer))) or_break jbody) if jt((jx(jm_contains_1((jx(jm_p_1(this, 1)) or_break jbody), jr_str("LinearVelocityAngle("))) or_break jbody)) else (jx(jm_n_1(this, 1)) or_break jbody)), (jx(jm_n_1(this, 2)) or_break jbody), (jx(jm_n_1(this, 3)) or_break jbody));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                }
                { break jsw_146; }
            } else if jr_seq(jswitch_146, jr_str("AddForceXY")) {
                l_forceX = jm_n_1(this, 1);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                l_forceY = jm_n_1(this, 2);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                if jr_tv(jt((jx(jm_equals_1(jr_str("1"), (jx(jm_p_1(this, 3)) or_break jbody))) or_break jbody)), jfm) {
                    jm_setVelocity_3((jx(jgetf_eventForces(GDInstruction__uget_state(this))) or_break jbody), l_layer, l_forceX, l_forceY);
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                } else {
                    jm_impulseXY_5(jgetf_eventForces(GDInstruction__uget_state(this)), l_layer, l_forceX, l_forceY, (jx(jgetf_timeDelta(jgetf_globalsGameTickTimeDelayHelper(GDInstruction__uget_util(this)))) or_break jbody), (jx(jm_frameIndex_0(GDInstruction__uget_state(this))) or_break jbody));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                }
                { break jsw_146; }
            } else if jr_seq(jswitch_146, jr_str("Delete")) {
                if jr_tv(jt(GDInstruction__uget_unlinkOnDelete(this)), jfm) {
                    GDInstruction__s_unlinkAll_1(l_layer);
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                }
                jm_forgetStroke_1(GDInstruction__uget_state(this), l_layer);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                jm_remove_1((jx(jgetf_flock(GDInstruction__uget_state(this))) or_break jbody), l_layer);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                jm_setDestroyed_1(l_layer, 1);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                { break jsw_146; }
            } else if jr_seq(jswitch_146, jr_str("PauseObjectTimer")) || jr_seq(jswitch_146, jr_str("UnPauseObjectTimer")) {
                jm_pauseObjectTimer_3(GDInstruction__uget_state(this), l_layer, (jx(jm_s_1(this, 1)) or_break jbody), (jx(jm_equals_1(jr_str("PauseObjectTimer"), GDInstruction__uget_type(this))) or_break jbody));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                { break jsw_146; }
            } else if jr_seq(jswitch_146, jr_str("RemoveObjectTimer")) {
                jm_removeObjectTimer_2(GDInstruction__uget_state(this), l_layer, (jx(jm_s_1(this, 1)) or_break jbody));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                { break jsw_146; }
            } else if jr_seq(jswitch_146, jr_str("ResetObjectTimer")) {
                jm_resetObjectTimer_2(GDInstruction__uget_state(this), l_layer, (jx(jm_s_1(this, 1)) or_break jbody));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                { break jsw_146; }
            } else if jr_seq(jswitch_146, jr_str("DrawPathfinding::DrawPathfinding::DrawPathfinding")) {
                jsetf_pathOverlay(l_layer, (jx(jgetf_paths(GDInstruction__uget_state(this))) or_break jbody));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                { break jsw_146; }
            } else if jr_seq(jswitch_146, jr_str("PathfindingBehavior::MaxSpeed")) {
                jm_setSpeedLimit_2(jgetf_paths(GDInstruction__uget_state(this)), l_layer, (jx(jm_adjusted_2(this, (jx(jm_limit_1((jx(jgetf_paths(GDInstruction__uget_state(this))) or_break jbody), l_layer)) or_break jbody), 2)) or_break jbody));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                { break jsw_146; }
            } else if jr_seq(jswitch_146, jr_str("CharacterMovement::ChooseAnimationDirection")) {
                l_walking = jm_moving_1((jx(jgetf_topDown(GDInstruction__uget_state(this))) or_break jbody), l_layer);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                l_navigating = jb(jt(jm_enabled_2(GDInstruction__uget_state(this), l_layer, (jx(jm_p_1(this, 2)) or_break jbody))) && jt(jb(jm_distanceSquared_1((jx(jgetf_navigation(GDInstruction__uget_state(this))) or_break jbody), l_layer) > 9)));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                jm_enableBehavior_3(GDInstruction__uget_state(this), l_layer, (jx(jm_p_1(this, 4)) or_break jbody), l_walking);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                jm_enableBehavior_3(GDInstruction__uget_state(this), l_layer, (jx(jm_p_1(this, 5)) or_break jbody), l_navigating);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                if jr_tv(jt(jb(jt(jb(jt(jnot(l_walking)) && jt(jnot(l_navigating)))) && jt((jx(jm_setAnimation_1(jgetf_gdObject(l_layer), (jx(jm_getAnimation_1((jx(jgetf_gdObject(l_layer)) or_break jbody), jr_str("Idle"))) or_break jbody))) or_break jbody)))), jfm) {
                    jm_resetAnimation_0(l_layer);
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                }
                { break jsw_146; }
            } else if jr_seq(jswitch_146, jr_str("NavMeshPathfinding::MoveTo")) {
                if jr_tv(jt((jx(jm_enabled_2(GDInstruction__uget_state(this), l_layer, (jx(jm_p_1(this, 1)) or_break jbody))) or_break jbody)), jfm) {
                    jm_destination_3((jx(jgetf_navigation(GDInstruction__uget_state(this))) or_break jbody), l_layer, ji(Math__s_round_1((jx(jm_n_1(this, 2)) or_break jbody))), ji(Math__s_round_1((jx(jm_n_1(this, 3)) or_break jbody))));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                }
                { break jsw_146; }
            } else if jr_seq(jswitch_146, jr_str("PathfindingBehavior::SetDestination")) {
                jm_destination_3((jx(jgetf_paths(GDInstruction__uget_state(this))) or_break jbody), l_layer, jr_d2i((jx(jm_n_1(this, 3)) or_break jbody)), jr_d2i((jx(jm_n_1(this, 4)) or_break jbody)));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                { break jsw_146; }
            } else if jr_seq(jswitch_146, jr_str("MultitouchJoystick::MultitouchJoystick::ActivateJoystick")) {
                if jr_tv(jt(jnot((jx(jm_isEmpty_0(GDInstruction__uget_creationBindings(this))) or_break jbody))), jfm) {
                    jm_activateJoystick_2(GDInstruction__uget_state(this), l_layer, (jx(jm_get_1(GDInstruction__uget_creationBindings(this), 0)) or_break jbody));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                }
                { break jsw_146; }
            } else if jr_seq(jswitch_146, jr_str("RotateTowardAngle")) {
                l_fromAngle = jl2d(jm_Angle_0((jx(jgetf_gdObject(l_layer)) or_break jbody)));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                l_angleDistance = Math__s_IEEEremainder_2(jd(jf(jm_n_1(this, 1)) - jf(l_fromAngle)), jd(360.0));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                l_turnLimit = (jd(180.0) if jt(jb(jf((jx(jm_n_1(this, 2)) or_break jbody)) == jf(jd(0.0)))) else jd(jf(jr_dabs((jx(jm_n_1(this, 2)) or_break jbody))) * jf(jm_TimeDelta_0(GDInstruction__uget_util(this)))));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                jm_setAngle_2((jx(jgetf_gdObject(l_layer)) or_break jbody), jr_i16(Math__s_round_1(jd(jf(l_fromAngle) + jf(jr_dmax(jd(-jf(l_turnLimit)), jr_dmin(l_turnLimit, l_angleDistance)))))), l_layer);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                { break jsw_146; }
            } else if jr_seq(jswitch_146, jr_str("TiledUnitsBar::TiledUnitsBar::SetValue")) {
                jm_setUnits_1(l_layer, (jx(jm_n_1(this, 2)) or_break jbody));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                { break jsw_146; }
            } else if jr_seq(jswitch_146, jr_str("TiledSpriteObject::XOffset")) {
                jsetf_textureOffsetX(l_layer, (jx(jm_adjusted_2(this, (jx(jgetf_textureOffsetX(l_layer)) or_break jbody), 1)) or_break jbody));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                { break jsw_146; }
            } else if jr_seq(jswitch_146, jr_str("TiledSpriteObject::YOffset")) {
                jsetf_textureOffsetY(l_layer, (jx(jm_adjusted_2(this, (jx(jgetf_textureOffsetY(l_layer)) or_break jbody), 1)) or_break jbody));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                { break jsw_146; }
            } else if jr_seq(jswitch_146, jr_str("SeparateFromObjects")) {
                jr_lset(&l_barriers, ArrayList__new_0());
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                jm_collect_2(this, (jx(jm_p_1(this, 1)) or_break jbody), l_barriers);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                if true {
                    jiterable_158 := jr_own(l_barriers); defer jr_ldrop(&jiterable_158); jr_tpop(jfm);
                    jiterator_158 := jr_own(jm_iterator_0(jiterable_158)); defer jr_ldrop(&jiterator_158); jr_tpop(jfm);
                    for jexc == 0 && jr_tv(jm_hasNext_0(jiterator_158), jfm) != 0 {
                        l_barrier: i64 = jr_own(jm_next_0(jiterator_158)); defer jr_ldrop(&l_barrier); jr_tpop(jfm);
                        if jexc != 0 { break; }
                    if jr_tv(jt(jb(jt(jb(l_barrier != l_layer)) && jt(jnot((jx(jm_isDestroyed_0(l_barrier)) or_break jbody))))), jfm) {
                        if jr_tv(jt((jx(jm_containsObstacle_1((jx(jgetf_navigation(GDInstruction__uget_state(this))) or_break jbody), l_barrier)) or_break jbody)), jfm) {
                            jm_useNavigationCollision_1((jx(jgetf_topDown(GDInstruction__uget_state(this))) or_break jbody), l_layer);
                            jr_tpop(jfm);
                            if jexc != 0 { return 0; }
                        } else {
                            jm_separate_2((jx(jgetf_topDown(GDInstruction__uget_state(this))) or_break jbody), l_layer, l_barrier);
                            jr_tpop(jfm);
                            if jexc != 0 { return 0; }
                        }
                    }
                    }
                }
                if jexc != 0 { return 0; }
                { break jsw_146; }
            } else if jr_seq(jswitch_146, jr_str("AddForceTowardPosition")) {
                l_aimX = jd(jf(jm_n_1(this, 1)) - jf(jl2d(jm_CenterX_0((jx(jgetf_gdObject(l_layer)) or_break jbody)))));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                l_aimY = jd(jf(jm_n_1(this, 2)) - jf(jl2d(jm_CenterY_0((jx(jgetf_gdObject(l_layer)) or_break jbody)))));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                if jr_tv(jt(jb(jt(jb(jf(l_aimX) != jf(jd(0.0)))) || jt(jb(jf(l_aimY) != jf(jd(0.0)))))), jfm) {
                    l_targetHeading: i64 = Math__s_toDegrees_1(Math__s_atan2_2(l_aimY, l_aimX));
                    jr_tpop(jfm);
                    if jr_tv(jt((jx(jm_equals_1(jr_str("1"), (jx(jm_p_1(this, 4)) or_break jbody))) or_break jbody)), jfm) {
                        jm_add_3((jx(jgetf_eventForces(GDInstruction__uget_state(this))) or_break jbody), l_layer, l_targetHeading, (jx(jm_n_1(this, 3)) or_break jbody));
                        jr_tpop(jfm);
                        if jexc != 0 { return 0; }
                    } else {
                        jm_impulse_4((jx(jgetf_eventForces(GDInstruction__uget_state(this))) or_break jbody), l_layer, l_targetHeading, jm_n_1(this, 3), (jx(jgetf_timeDelta(jgetf_globalsGameTickTimeDelayHelper(GDInstruction__uget_util(this)))) or_break jbody));
                        jr_tpop(jfm);
                        if jexc != 0 { return 0; }
                    }
                }
                { break jsw_146; }
            } else if jr_seq(jswitch_146, jr_str("TourneVersPos")) || jr_seq(jswitch_146, jr_str("RotateTowardPosition")) {
                l_dx = jd(jf(jd(jf(jm_n_1(this, 1)) - jf(jl2d(jm_X_0((jx(jgetf_gdObject(l_layer)) or_break jbody)))))) - jf(jd(jf(jl2d(jgetf_width(jgetf_gdObject(l_layer)))) * jf(jd(0.5)))));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                l_dy = jd(jf(jd(jf(jm_n_1(this, 2)) - jf(jl2d(jm_Y_0((jx(jgetf_gdObject(l_layer)) or_break jbody)))))) - jf(jd(jf(jl2d(jgetf_height(jgetf_gdObject(l_layer)))) * jf(jd(0.5)))));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                if jr_tv(jt(jb(jt(jb(jf(l_dx) != jf(jd(0.0)))) || jt(jb(jf(l_dy) != jf(jd(0.0)))))), jfm) {
                    l_destination: i64 = Math__s_toDegrees_1(Math__s_atan2_2(l_dy, l_dx));
                    jr_tpop(jfm);
                    l_speed: i64 = jr_dabs(jm_n_1(this, 3));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    l_limit: i64 = (jd(180.0) if jt(jb(jf(l_speed) == jf(jd(0.0)))) else jd(jf(l_speed) * jf(jm_TimeDelta_0(GDInstruction__uget_util(this)))));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    l_rotation: i64 = Math__s_IEEEremainder_2(jd(jf(l_destination) - jf(jl2d(jm_Angle_0((jx(jgetf_gdObject(l_layer)) or_break jbody))))), jd(360.0));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    l_angle: i64 = jd(jf(jl2d(jm_Angle_0((jx(jgetf_gdObject(l_layer)) or_break jbody)))) + jf(jr_dmax(jd(-jf(l_limit)), jr_dmin(l_limit, l_rotation))));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    jm_setAngle_2((jx(jgetf_gdObject(l_layer)) or_break jbody), jr_i16(Math__s_round_1(l_angle)), l_layer);
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                }
                { break jsw_146; }
            } else if jr_seq(jswitch_146, jr_str("SpriteToggleSwitch::SpriteToggleSwitch::SetChecked")) {
                jr_lset(&l_setting, (jm_p_1(this, 2) if jt(jb(jt(jb((jx(jr_alen(GDInstruction__uget_parameters(this))) or_break jbody) > 2)) && jt(jnot((jx(jm_isEmpty_0((jx(jm_p_1(this, 2)) or_break jbody))) or_break jbody))))) else jm_p_1(this, 1)));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                jm_setSwitch_2(GDInstruction__uget_state(this), l_layer, jb(jt((jx(jm_equalsIgnoreCase_1(jr_str("yes"), l_setting)) or_break jbody)) || jt((jx(Boolean__s_parseBoolean_1(l_setting)) or_break jbody))));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                { break jsw_146; }
            } else if jr_seq(jswitch_146, jr_str("DraggablePhysics::DraggablePhysics::SetMouseButton")) {
                jm_dragButton_2((jx(jm_physics_0(GDInstruction__uget_state(this))) or_break jbody), l_layer, (jx(jm_s_1(this, 3)) or_break jbody));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                { break jsw_146; }
            } else if jr_seq(jswitch_146, jr_str("DraggablePhysics::DraggablePhysics::ReleaseDrag")) {
                jm_release_1((jx(jm_physics_0(GDInstruction__uget_state(this))) or_break jbody), l_layer);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                { break jsw_146; }
            } else if jr_seq(jswitch_146, jr_str("DraggablePhysics::DraggablePhysics::SetMaxForce")) || jr_seq(jswitch_146, jr_str("DraggablePhysics::DraggablePhysics::SetFrequency")) || jr_seq(jswitch_146, jr_str("DraggablePhysics::DraggablePhysics::SetDamping")) {
                jm_dragSetting_3((jx(jm_physics_0(GDInstruction__uget_state(this))) or_break jbody), l_layer, (jx(jm_substring_1(GDInstruction__uget_type(this), ji((jx(jm_lastIndexOf_1(GDInstruction__uget_type(this), jr_str("::"))) or_break jbody) + 2))) or_break jbody), (jx(jm_n_1(this, 3)) or_break jbody));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                { break jsw_146; }
            } else if jr_seq(jswitch_146, jr_str("FaceForward::FaceForward::SetRotationSpeed")) {
                jm_set_3(GDInstruction__uget_variables(this), (jx(jgetf_gdObject(l_layer)) or_break jbody), jr_concat(jr_concat(jr_str("__behavior."), (jx(jm_p_1(this, 1)) or_break jbody)), jr_str(".RotationSpeed")), (jx(Double__s_valueOf_1(jm_n_1(this, 2))) or_break jbody));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                { break jsw_146; }
            } else if jr_seq(jswitch_146, jr_str("PanelSpriteSlider::PanelSpriteSlider::SetValue")) {
                jm_set_2((jx(jgetf_panelControls(GDInstruction__uget_state(this))) or_break jbody), l_layer, (jx(jm_n_1(this, 2)) or_break jbody));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                { break jsw_146; }
            } else if jr_seq(jswitch_146, jr_str("PanelSpriteSlider::PanelSpriteSlider::Activate")) {
                jm_enableBehavior_3(GDInstruction__uget_state(this), l_layer, jr_str("PanelSpriteSlider"), jb(jt(jb(jt((jx(jm_equals_1(jr_str("yes"), (jx(jm_p_1(this, 1)) or_break jbody))) or_break jbody)) || jt((jx(jm_equals_1(jr_str("oui"), (jx(jm_p_1(this, 1)) or_break jbody))) or_break jbody)))) || jt((jx(Boolean__s_parseBoolean_1((jx(jm_p_1(this, 1)) or_break jbody))) or_break jbody))));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                { break jsw_146; }
            } else if jr_seq(jswitch_146, jr_str("Checkbox::Checkbox::SetChecked")) {
                jm_setChecked_1((jx(jm_control_0(l_layer)) or_break jbody), (jx(jm_copySetting_1(this, 2)) or_break jbody));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                { break jsw_146; }
            } else if jr_seq(jswitch_146, jr_str("DraggableSliderControl::DraggableSliderControl::SetValue")) {
                l_inputValue = jr_dmin(jm_n_1(this, 2), jm_doubleValue_0(jm_getOrDefault_2((jx(jgetf_sliderMaximum(GDInstruction__uget_state(this))) or_break jbody), l_layer, Double__s_valueOf_1(Double__sget_MAX_VALUE()))));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                jm_put_2((jx(jgetf_sliderValues(GDInstruction__uget_state(this))) or_break jbody), l_layer, Double__s_valueOf_1(l_inputValue));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                if jr_tv(jt((jx(jm_hasViewControl_1(GDInstruction__uget_state(this), l_layer)) or_break jbody)), jfm) {
                    jm_setValue_1((jx(jm_control_0(l_layer)) or_break jbody), l_inputValue);
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                }
                { break jsw_146; }
            } else if jr_seq(jswitch_146, jr_str("DraggableSliderControl::DraggableSliderControl::SetValueMax")) {
                if true {
                    l_maximum: i64 = jm_n_1(this, 2);
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    jm_put_2((jx(jgetf_sliderMaximum(GDInstruction__uget_state(this))) or_break jbody), l_layer, Double__s_valueOf_1(l_maximum));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    jm_put_2(jgetf_sliderValues(GDInstruction__uget_state(this)), l_layer, Double__s_valueOf_1(jr_dmin(l_maximum, (jx(jm_doubleValue_0(jm_getOrDefault_2((jx(jgetf_sliderValues(GDInstruction__uget_state(this))) or_break jbody), l_layer, Double__s_valueOf_1(jd(0.0))))) or_break jbody))));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    if jr_tv(jt((jx(jm_hasViewControl_1(GDInstruction__uget_state(this), l_layer)) or_break jbody)), jfm) {
                        jm_setMaximum_1((jx(jm_control_0(l_layer)) or_break jbody), l_maximum);
                        jr_tpop(jfm);
                        if jexc != 0 { return 0; }
                    }
                    { break jsw_146; }
                }
            } else if jr_seq(jswitch_146, jr_str("BitmapText::SetTint")) {
                jm_setTint_1((jx(jgetf_bitmapText(l_layer)) or_break jbody), (jx(GDInstruction__s_tintColor_1((jx(jm_s_1(this, 1)) or_break jbody))) or_break jbody));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                { break jsw_146; }
            } else if jr_seq(jswitch_146, jr_str("BitmapText::BitmapTextObject::SetText")) {
                jm_setText_1((jx(jgetf_bitmapText(l_layer)) or_break jbody), jr_concat((((jx(jm_text_0((jx(jgetf_bitmapText(l_layer)) or_break jbody))) or_break jbody) if jt((jx(jm_equals_1(jr_str("+"), (jx(jm_p_1(this, 1)) or_break jbody))) or_break jbody)) else jr_str(""))), (jx(jm_s_1(this, 2)) or_break jbody)));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                { break jsw_146; }
            } else if jr_seq(jswitch_146, jr_str("BehaviorRemapper::RemapForPlatformer::SetCustom")) {
                jm_mapControls_6((jx(jgetf_platforms(GDInstruction__uget_state(this))) or_break jbody), l_layer, (jx(jm_p_1(this, 2)) or_break jbody), (jx(jm_p_1(this, 3)) or_break jbody), (jx(jm_p_1(this, 4)) or_break jbody), (jx(jm_p_1(this, 5)) or_break jbody), (jx(jm_p_1(this, 6)) or_break jbody));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                { break jsw_146; }
            } else if jr_seq(jswitch_146, jr_str("Recolorizer::SpriteRecolorizer::Recolorize")) || jr_seq(jswitch_146, jr_str("Recolorizer::PanelSpriteRecolorizer::Recolorize")) || jr_seq(jswitch_146, jr_str("Recolorizer::TiledSpriteRecolorizer::Recolorize")) {
                jm_recolor_1(this, l_layer);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                { break jsw_146; }
            } else if jr_seq(jswitch_146, jr_str("Recolorizer::SpriteRecolorizer::ResetColor")) || jr_seq(jswitch_146, jr_str("Recolorizer::PanelSpriteRecolorizer::ResetColor")) || jr_seq(jswitch_146, jr_str("Recolorizer::TiledSpriteRecolorizer::ResetColor")) {
                jsetf_recolorizer(l_layer, (jx(GDRecolorizer__sget_EMPTY()) or_break jbody));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                { break jsw_146; }
            } else if jr_seq(jswitch_146, jr_str("ChangeColor")) {
                l_tint = (((ji(0xff000000) | jm_Random_1(GDInstruction__uget_util(this), 0xffffff))) if jt((jx(jm_contains_1((jx(jm_p_1(this, 1)) or_break jbody), jr_str("RandomColor::"))) or_break jbody)) else GDInstruction__s_tintColor_1((jx(jm_s_1(this, 1)) or_break jbody)));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                jsetf_basicColor((jx(jgetf_gdObject(l_layer)) or_break jbody), (jx(jm_createTint_1(GDInstruction__uget_util(this), l_tint)) or_break jbody));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                jm_setBasicColor_1(l_layer, (jx(jgetf_basicColor(jgetf_gdObject(l_layer))) or_break jbody));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                { break jsw_146; }
            } else if jr_seq(jswitch_146, jr_str("ResizableCapability::ResizableBehavior::SetWidth")) || jr_seq(jswitch_146, jr_str("ResizableCapability::ResizableBehavior::SetHeight")) {
                l_changeWidth = jm_endsWith_1(GDInstruction__uget_type(this), jr_str("::SetWidth"));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                l_dimension = jr_lmax(0, ji(Math__s_round_1(jm_adjusted_2(this, jl2d(((jx(jgetf_width(jgetf_gdObject(l_layer))) or_break jbody) if jt(l_changeWidth) else (jx(jgetf_height(jgetf_gdObject(l_layer))) or_break jbody))), 2))));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                jm_updateSize_2((jx(jgetf_gdObject(l_layer)) or_break jbody), (l_dimension if jt(l_changeWidth) else (jx(jgetf_width(jgetf_gdObject(l_layer))) or_break jbody)), ((jx(jgetf_height(jgetf_gdObject(l_layer))) or_break jbody) if jt(l_changeWidth) else l_dimension));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                jm_updateSize_0(l_layer);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                { break jsw_146; }
            } else if jr_seq(jswitch_146, jr_str("TiledSpriteObject::Width")) {
                jm_updateSize_2(jgetf_gdObject(l_layer), jr_lmax(0, ji(Math__s_round_1(jm_adjusted_2(this, (jx(jl2d(jgetf_width(jgetf_gdObject(l_layer)))) or_break jbody), 1)))), (jx(jgetf_height(jgetf_gdObject(l_layer))) or_break jbody));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                jm_updateSize_0(l_layer);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                { break jsw_146; }
            } else if jr_seq(jswitch_146, jr_str("OpacityCapability::OpacityBehavior::SetValue")) || jr_seq(jswitch_146, jr_str("TiledSpriteObject::SetOpacity")) || jr_seq(jswitch_146, jr_str("PanelSpriteButton::PanelSpriteButton::SetOpacity")) || jr_seq(jswitch_146, jr_str("BitmapText::BitmapTextObject::SetOpacity")) || jr_seq(jswitch_146, jr_str("Opacity")) {
                l_operatorIndex = (2 if jt(jm_equals_1(GDInstruction__uget_type(this), jr_str("OpacityCapability::OpacityBehavior::SetValue"))) else 1);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                l_value = jm_n_1(this, ji(l_operatorIndex + 1));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                l_opacity = 0;
                jsw_159: {
                    jswitch_159 := jr_own((jx(jm_p_1(this, l_operatorIndex)) or_break jbody)); defer jr_ldrop(&jswitch_159); jr_tpop(jfm);
                    if jr_seq(jswitch_159, jr_str("+")) {
                        l_opacity = jd(jf(jgetf_opacity(jgetf_gdObject(l_layer))) + jf(l_value));
                        jr_tpop(jfm);
                        if jexc != 0 { return 0; }
                        { break jsw_159; }
                    } else if jr_seq(jswitch_159, jr_str("-")) {
                        l_opacity = jd(jf(jgetf_opacity(jgetf_gdObject(l_layer))) - jf(l_value));
                        jr_tpop(jfm);
                        if jexc != 0 { return 0; }
                        { break jsw_159; }
                    } else if jr_seq(jswitch_159, jr_str("*")) {
                        l_opacity = jd(jf(jgetf_opacity(jgetf_gdObject(l_layer))) * jf(l_value));
                        jr_tpop(jfm);
                        if jexc != 0 { return 0; }
                        { break jsw_159; }
                    } else if jr_seq(jswitch_159, jr_str("/")) {
                        l_opacity = (jgetf_opacity(jgetf_gdObject(l_layer)) if jt(jb(jf(l_value) == jf(jd(0.0)))) else jd(jf(jgetf_opacity(jgetf_gdObject(l_layer))) / jf(l_value)));
                        jr_tpop(jfm);
                        if jexc != 0 { return 0; }
                        { break jsw_159; }
                    } else {
                        l_opacity = l_value;
                        jr_tpop(jfm);
                    }
                }
                jsetf_opacity((jx(jgetf_gdObject(l_layer)) or_break jbody), jd2f(jr_dmax(jd(0.0), jr_dmin(jd(255.0), l_opacity))));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                jm_updateGDObject_1(l_layer, (jx(jgetf_timeDelta(jgetf_globalsGameTickTimeDelayHelper(GDInstruction__uget_util(this)))) or_break jbody));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                { break jsw_146; }
            } else if jr_seq(jswitch_146, jr_str("ScalableCapability::ScalableBehavior::SetValue")) {
                l_scale = jd2f(jm_adjusted_2(this, (jx(jgetf_scaleX(jgetf_gdObject(l_layer))) or_break jbody), 2));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                jsetf_scaleX((jx(jgetf_gdObject(l_layer)) or_break jbody), l_scale);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                jsetf_scaleY((jx(jgetf_gdObject(l_layer)) or_break jbody), l_scale);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                jm_setScalable_0(l_layer);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                jm_updateGDObject_1(l_layer, (jx(jgetf_timeDelta(jgetf_globalsGameTickTimeDelayHelper(GDInstruction__uget_util(this)))) or_break jbody));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                { break jsw_146; }
            } else if jr_seq(jswitch_146, jr_str("Rotate")) {
                jm_rotate_2((jx(jgetf_eventForces(GDInstruction__uget_state(this))) or_break jbody), l_layer, jd(jf((jx(jm_n_1(this, 1)) or_break jbody)) * jf((jx(jm_TimeDelta_0(GDInstruction__uget_util(this))) or_break jbody))));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                { break jsw_146; }
            } else if jr_seq(jswitch_146, jr_str("ChangeDirection")) || jr_seq(jswitch_146, jr_str("SetAngle")) {
                l_delta = jm_n_1(this, 2);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                l_previous = jm_Angle_0((jx(jgetf_gdObject(l_layer)) or_break jbody));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                jm_setAngle_2((jx(jgetf_gdObject(l_layer)) or_break jbody), jr_i16(jr_d2i(((jd(jf(jl2d(l_previous)) + jf(l_delta)) if jt((jx(jm_equals_1(jr_str("+"), (jx(jm_p_1(this, 1)) or_break jbody))) or_break jbody)) else (jd(jf(jl2d(l_previous)) - jf(l_delta)) if jt((jx(jm_equals_1(jr_str("-"), (jx(jm_p_1(this, 1)) or_break jbody))) or_break jbody)) else l_delta))))), l_layer);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                { break jsw_146; }
            } else if jr_seq(jswitch_146, jr_str("Arreter")) || jr_seq(jswitch_146, jr_str("ClearForces")) {
                jm_stop_1((jx(jgetf_eventForces(GDInstruction__uget_state(this))) or_break jbody), l_layer);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                { break jsw_146; }
            } else if jr_seq(jswitch_146, jr_str("SetStringObjectVariable")) {
                jr_lset(&l_prefix, (jm_toString_0((jx(jm_get_2(GDInstruction__uget_variables(this), (jx(jgetf_gdObject(l_layer)) or_break jbody), (jx(jm_p_1(this, 1)) or_break jbody))) or_break jbody)) if jt(jb(jt(jm_equals_1(jr_str("+"), (jx(jm_p_1(this, 2)) or_break jbody))) && jt(jm_has_2(GDInstruction__uget_variables(this), (jx(jgetf_gdObject(l_layer)) or_break jbody), (jx(jm_p_1(this, 1)) or_break jbody))))) else jr_str("")));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                jm_set_3(GDInstruction__uget_variables(this), (jx(jgetf_gdObject(l_layer)) or_break jbody), (jx(jm_p_1(this, 1)) or_break jbody), jr_concat(l_prefix, (jx(jm_s_1(this, 3)) or_break jbody)));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                { break jsw_146; }
            } else if jr_seq(jswitch_146, jr_str("CancellableDraggable::CancellableDraggable::CancelLastDragging")) || jr_seq(jswitch_146, jr_str("CancellableDraggable::CancellableDraggable::CancelLastDraggingS")) {
                if jr_tv(jt(jb(jt(jb((jx(jm_size_0(GDInstruction__uget_selection(this))) or_break jbody) == 1)) || jt((jx(jm_dropped_1(GDInstruction__uget_state(this), l_layer)) or_break jbody)))), jfm) {
                    l_milliseconds: i64 = jd(jf((jx(jm_n_1(this, 2)) or_break jbody)) * jf(jl2d(((1000 if jt(jm_endsWith_1(GDInstruction__uget_type(this), jr_str("DraggingS"))) else 1)))));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    jm_cancelDrag_3(GDInstruction__uget_state(this), l_layer, Math__s_round_1(l_milliseconds), (jx(jm_s_1(this, 3)) or_break jbody));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                }
                { break jsw_146; }
            } else if jr_seq(jswitch_146, jr_str("Sticker::Sticker::Unstick")) {
                jm_unstick_1(GDInstruction__uget_state(this), l_layer);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                { break jsw_146; }
            } else if jr_seq(jswitch_146, jr_str("Sticker::Sticker::Stick")) {
                jr_lset(&l_bases, ArrayList__new_0());
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                jm_collect_2(this, (jx(jm_p_1(this, 2)) or_break jbody), l_bases);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                if jr_tv(jt(jnot((jx(jm_isEmpty_0(l_bases)) or_break jbody))), jfm) {
                    l_base: i64 = jr_own(jm_sourceLayer_1(this, l_bases)); defer jr_ldrop(&l_base);
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    if jr_tv(jt(jb(jt(jb((jx(jr_alen(GDInstruction__uget_instanceFilters(this))) or_break jbody) > 0)) && jt(jb((jx(jm_size_0(l_bases)) or_break jbody) > 1)))), jfm) {
                        if true {
                            jiterable_160 := jr_own(l_bases); defer jr_ldrop(&jiterable_160); jr_tpop(jfm);
                            jiterator_160 := jr_own(jm_iterator_0(jiterable_160)); defer jr_ldrop(&jiterator_160); jr_tpop(jfm);
                            for jexc == 0 && jr_tv(jm_hasNext_0(jiterator_160), jfm) != 0 {
                                l_candidate: i64 = jr_own(jm_next_0(jiterator_160)); defer jr_ldrop(&l_candidate); jr_tpop(jfm);
                                if jexc != 0 { break; }
                            if jr_tv(jt((jx(GDInstruction__s_intersects_2(l_layer, l_candidate)) or_break jbody)), jfm) {
                                jr_lset(&l_base, l_candidate);
                                jr_tpop(jfm);
                                { break; }
                            }
                            }
                        }
                        if jexc != 0 { return 0; }
                    }
                    jm_stick_2(GDInstruction__uget_state(this), l_layer, l_base);
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                }
                { break jsw_146; }
            } else if jr_seq(jswitch_146, jr_str("SetObjectVariableAsBoolean")) || jr_seq(jswitch_146, jr_str("SetBooleanObjectVariable")) {
                if jr_tv(jt((jx(jm_equalsIgnoreCase_1(jr_str("Toggle"), (jx(jm_p_1(this, 2)) or_break jbody))) or_break jbody)), jfm) {
                    jm_toggle_2(this, (jx(jgetf_gdObject(l_layer)) or_break jbody), (jx(jm_p_1(this, 1)) or_break jbody));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                } else {
                    jm_set_3(GDInstruction__uget_variables(this), (jx(jgetf_gdObject(l_layer)) or_break jbody), (jx(jm_p_1(this, 1)) or_break jbody), Boolean__s_valueOf_1(jb(jt((jx(Boolean__s_parseBoolean_1((jx(jm_p_1(this, 2)) or_break jbody))) or_break jbody)) || jt((jx(jm_equals_1(jr_str("yes"), (jx(jm_p_1(this, 2)) or_break jbody))) or_break jbody)))));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                }
                { break jsw_146; }
            } else if jr_seq(jswitch_146, jr_str("ToggleObjectVariableAsBoolean")) {
                jm_toggle_2(this, (jx(jgetf_gdObject(l_layer)) or_break jbody), (jx(jm_p_1(this, 1)) or_break jbody));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                { break jsw_146; }
            } else if jr_seq(jswitch_146, jr_str("PushStringToObjectVariable")) {
                jm_pushString_3(GDInstruction__uget_variables(this), (jx(jgetf_gdObject(l_layer)) or_break jbody), (jx(jm_p_1(this, 1)) or_break jbody), (jx(jm_s_1(this, 2)) or_break jbody));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                { break jsw_146; }
            } else if jr_seq(jswitch_146, jr_str("ObjectVariableRemoveAt")) {
                jm_resize_5(GDInstruction__uget_variables(this), (jx(jgetf_gdObject(l_layer)) or_break jbody), (jx(jm_p_1(this, 1)) or_break jbody), jr_d2i((jx(jm_n_1(this, 2)) or_break jbody)), jd(0.0), 0);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                { break jsw_146; }
            } else if jr_seq(jswitch_146, jr_str("PushNumberToObjectVariable")) {
                jm_resize_5(GDInstruction__uget_variables(this), (jx(jgetf_gdObject(l_layer)) or_break jbody), (jx(jm_p_1(this, 1)) or_break jbody), 0, (jx(jm_n_1(this, 2)) or_break jbody), 1);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                { break jsw_146; }
            } else {
                jr_lset(&l_effect, jm_s_1(this, 1));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                if jr_tv(jt(jnot((jx(jm_hasEffect_1((jx(jgetf_gdObject(l_layer)) or_break jbody), l_effect)) or_break jbody))), jfm) {
                    { return 0; }
                }
                jr_lset(&l_effects, jm_effects_1(GDInstruction__uget_state(this), l_layer));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                if jr_tv(jt((jx(jm_equals_1(GDInstruction__uget_type(this), jr_str("EnableEffect"))) or_break jbody)), jfm) {
                    jm_put_2(l_effects, l_effect, (jx(jr_strOfBool(jb(jt((jx(jm_equals_1(jr_str("yes"), (jx(jm_p_1(this, 2)) or_break jbody))) or_break jbody)) || jt((jx(jm_equals_1(jr_str("oui"), (jx(jm_p_1(this, 2)) or_break jbody))) or_break jbody))))) or_break jbody));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                } else {
                    jm_put_2(l_effects, jr_concat(jr_concat(l_effect, jr_str("/")), (jx(jm_s_1(this, 2)) or_break jbody)), ((jx(jr_strOfDouble((jx(jm_n_1(this, 3)) or_break jbody))) or_break jbody) if jt((jx(jm_equals_1(GDInstruction__uget_type(this), jr_str("SetEffectDoubleParameter"))) or_break jbody)) else (jx(jm_s_1(this, 3)) or_break jbody)));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                }
                jm_applyEffectColor_3(this, l_layer, l_effect, l_effects);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
            }
        }
    }
    return 0;
}
GDInstruction__s_tintColor_1 :: proc(p_color: i64) -> i64 {
    if GDInstruction__sinit != 1 { GDInstruction__clinit(); if jexc != 0 { return 0; } }
    l_color: i64 = p_color;
    jfm := jr_enter();
    jbody: {
        if jr_tv(jt(jb(jt(jb((jx(jm_length_0(l_color)) or_break jbody) == 7)) && jt((jx(jm_startsWith_1(l_color, jr_str("#"))) or_break jbody)))), jfm) {
            { return jr_tv((ji(0xff000000) | Integer__s_parseInt_2((jx(jm_substring_1(l_color, 1)) or_break jbody), 16)), jfm); }
        }
        l_first: i64 = String__m_indexOfChar_1(l_color, 59);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_last: i64 = String__m_lastIndexOfChar_1(l_color, 59);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if jr_tv(jt(jb(jt(jb(l_first < 1)) || jt(jb(l_last <= l_first)))), jfm) {
            jthrow(NumberFormatException__new_1(l_color));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
        { return jr_tv(jm_getARGB_4((jx(BasicColorUtil__s_getInstance_0()) or_break jbody), 255, (jx(Integer__s_parseInt_1((jx(jm_trim_0((jx(jm_substring_2(l_color, 0, l_first)) or_break jbody))) or_break jbody))) or_break jbody), (jx(Integer__s_parseInt_1((jx(jm_trim_0((jx(jm_substring_2(l_color, ji(l_first + 1), l_last)) or_break jbody))) or_break jbody))) or_break jbody), (jx(Integer__s_parseInt_1((jx(jm_trim_0((jx(jm_substring_1(l_color, ji(l_last + 1))) or_break jbody))) or_break jbody))) or_break jbody)), jfm); }
    }
    return 0;
}
GDInstruction__m_applyEffectColor_3 :: proc(this: i64, p_layer: i64, p_effect: i64, p_effects: i64) -> i64 {
    l_layer: i64 = jr_own(p_layer); defer jr_ldrop(&l_layer);
    l_effect: i64 = p_effect;
    l_effects: i64 = p_effects;
    jfm := jr_enter();
    jbody: {
        l_color: i64 = jr_own(jm_getOrDefault_2(l_effects, jr_concat(l_effect, jr_str("/color")), jr_str(""))); defer jr_ldrop(&l_color);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if jr_tv(jt((jx(jm_equals_1(jr_str("false"), (jx(jm_get_1(l_effects, l_effect)) or_break jbody))) or_break jbody)), jfm) {
            if jr_tv(jt(jb(jt((jx(jm_equals_1(l_effect, (jx(jm_get_1(l_effects, jr_str("/activeColor"))) or_break jbody))) or_break jbody)) && jt((jx(jm_containsKey_1((jx(jgetf_originalColors(GDInstruction__uget_state(this))) or_break jbody), l_layer)) or_break jbody)))), jfm) {
                jsetf_basicColor(jgetf_gdObject(l_layer), (jx(jm_remove_1((jx(jgetf_originalColors(GDInstruction__uget_state(this))) or_break jbody), l_layer)) or_break jbody));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                jm_setBasicColor_1(l_layer, (jx(jgetf_basicColor(jgetf_gdObject(l_layer))) or_break jbody));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                jm_remove_1(l_effects, jr_str("/activeColor"));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
            }
            { return 0; }
        }
        if jr_tv(jt((jx(jm_isEmpty_0(l_color)) or_break jbody)), jfm) {
            { return 0; }
        }
        l_argb: i64 = 0;
        jtry_161: {
            l_argb = (jx(GDInstruction__s_tintColor_1(l_color)) or_break jtry_161);
            jr_tpop(jfm);
        }
        if jexc != 0 && (jr_catch(jcid_NumberFormatException)) {
            l_invalidColor: i64 = jr_excTake(); defer jr_ldrop(&l_invalidColor); jr_tpop(jfm);
            { return 0; }
        }
        if jexc != 0 { return 0; }
        if jr_tv(jt(jnot((jx(jm_containsKey_1((jx(jgetf_originalColors(GDInstruction__uget_state(this))) or_break jbody), l_layer)) or_break jbody))), jfm) {
            jm_put_2(jgetf_originalColors(GDInstruction__uget_state(this)), l_layer, (jx(jgetf_basicColor(jgetf_gdObject(l_layer))) or_break jbody));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
        jm_put_2(l_effects, jr_str("/activeColor"), l_effect);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jsetf_basicColor((jx(jgetf_gdObject(l_layer)) or_break jbody), (jx(jm_getAndOrCreate_1((jx(SmallBasicColorCacheFactory__s_getInstance_0()) or_break jbody), l_argb)) or_break jbody));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_setBasicColor_1(l_layer, (jx(jgetf_basicColor(jgetf_gdObject(l_layer))) or_break jbody));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
    }
    return 0;
}
GDInstruction__s_clamp_4 :: proc(p_offset: i64, p_min: i64, p_max: i64, p_size: i64) -> i64 {
    if GDInstruction__sinit != 1 { GDInstruction__clinit(); if jexc != 0 { return 0; } }
    l_offset: i64 = p_offset;
    l_min: i64 = p_min;
    l_max: i64 = p_max;
    l_size: i64 = p_size;
    jfm := jr_enter();
        if jr_tv(jt(jb(ji(l_max - l_min) < l_size)), jfm) {
            { return jr_tv(ji(l_min + jidiv((ji(ji(l_max - l_min) - l_size)), 2)), jfm); }
        }
        { return jr_tv(jr_lmax(l_min, jr_lmin(l_offset, ji(l_max - l_size))), jfm); }
    return 0;
}
GDInstruction__m_expressionProperty_2 :: proc(this: i64, p_anyType: i64, p_name: i64) -> i64 {
    l_anyType: i64 = p_anyType;
    l_name: i64 = p_name;
    jfm := jr_enter();
    jbody: {
        if jr_tv(jt(jb(jt(jb(jt((jx(jm_equals_1(jr_str("ClampCamera"), GDInstruction__uget_type(this))) or_break jbody)) || jt((jx(jm_equals_1(jr_str("SetCameraCenterX"), GDInstruction__uget_type(this))) or_break jbody)))) || jt((jx(jm_equals_1(jr_str("SetCameraCenterY"), GDInstruction__uget_type(this))) or_break jbody)))), jfm) {
            if jr_tv(jt((jx(jm_equals_1(jr_str("X"), l_name)) or_break jbody)), jfm) {
                { return jr_tv(jl2d(ji(ji(jm_X_0(l_anyType) + jm_cameraLeft_1(GDInstruction__uget_state(this), (jx(jgetf_gdLayerName(l_anyType)) or_break jbody))) - jm_projectedOrigin_2(GDInstruction__uget_state(this), (jx(jgetf_gdLayerName(l_anyType)) or_break jbody), 1))), jfm); }
            }
            if jr_tv(jt((jx(jm_equals_1(jr_str("Y"), l_name)) or_break jbody)), jfm) {
                { return jr_tv(jl2d(ji(ji(jm_Y_0(l_anyType) + jm_cameraTop_1(GDInstruction__uget_state(this), (jx(jgetf_gdLayerName(l_anyType)) or_break jbody))) - jm_projectedOrigin_2(GDInstruction__uget_state(this), (jx(jgetf_gdLayerName(l_anyType)) or_break jbody), 0))), jfm); }
            }
        }
        { return jr_tv(GDInstructionOperands__m_expressionProperty_2(this, l_anyType, l_name), jfm); }
    }
    return 0;
}
GDInstruction__m_pickedViewLayer_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
    jbody: {
        if true {
            jiterable_163 := jr_own(GDInstruction__uget_context(this)); defer jr_ldrop(&jiterable_163); jr_tpop(jfm);
            jindex_163: i64 = 0;
            for jindex_163 < jr_alen(jiterable_163) {
                l_layer: i64 = jr_own(jr_aget(jiterable_163, jindex_163)); defer jr_ldrop(&l_layer); jr_tpop(jfm);
                jindex_163 += 1;
            if jr_tv(jt(jb(jt(jb(l_layer != 0)) && jt((jx(jm_contains_1(GDInstruction__uget_selection(this), l_layer)) or_break jbody)))), jfm) {
                { return jr_ret(l_layer, jfm); }
            }
            }
        }
        if jexc != 0 { return 0; }
        { return jr_ret(jm_get_1(GDInstruction__uget_selection(this), 0), jfm); }
    }
    return 0;
}
GDInstruction__m_clampCamera_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
    jbody: {
        l_name: i64 = jr_own(jm_s_1(this, 5)); defer jr_ldrop(&l_name);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_width: i64 = jm_SceneWindowWidth_0(GDInstruction__uget_util(this));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_height: i64 = jm_SceneWindowHeight_0(GDInstruction__uget_util(this));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_zoom: i64 = jm_cameraZoom_1(GDInstruction__uget_state(this), l_name);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_visibleWidth: i64 = jr_lmax(1, ji(Math__s_round_1(jd(jf(jl2d(l_width)) / jf(l_zoom)))));
        jr_tpop(jfm);
        l_visibleHeight: i64 = jr_lmax(1, ji(Math__s_round_1(jd(jf(jl2d(l_height)) / jf(l_zoom)))));
        jr_tpop(jfm);
        l_dx: i64 = jidiv((ji(l_width - l_visibleWidth)), 2);
        jr_tpop(jfm);
        l_dy: i64 = jidiv((ji(l_height - l_visibleHeight)), 2);
        jr_tpop(jfm);
        l_left: i64 = ji(jr_d2i(jm_n_1(this, 1)) - l_dx);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_top: i64 = ji(jr_d2i(jm_n_1(this, 2)) - l_dy);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_right: i64 = ji(jr_d2i(jm_n_1(this, 3)) - l_dx);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_bottom: i64 = ji(jr_d2i(jm_n_1(this, 4)) - l_dy);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_limitFollow_7(GDInstruction__uget_state(this), l_name, l_left, l_top, l_right, l_bottom, l_visibleWidth, l_visibleHeight);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_setCameraOrigin_3(this, l_name, (jx(GDInstruction__s_clamp_4((jx(jm_cameraLeft_1(GDInstruction__uget_state(this), l_name)) or_break jbody), l_left, l_right, l_visibleWidth)) or_break jbody), (jx(GDInstruction__s_clamp_4((jx(jm_cameraTop_1(GDInstruction__uget_state(this), l_name)) or_break jbody), l_top, l_bottom, l_visibleHeight)) or_break jbody));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
    }
    return 0;
}
GDInstruction__m_moveCamera_1 :: proc(this: i64, p_horizontal: i64) -> i64 {
    l_horizontal: i64 = p_horizontal;
    jfm := jr_enter();
    jbody: {
        l_name: i64 = jr_own(jm_s_1(this, 3)); defer jr_ldrop(&l_name);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_left: i64 = jm_cameraLeft_1(GDInstruction__uget_state(this), l_name);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_top: i64 = jm_cameraTop_1(GDInstruction__uget_state(this), l_name);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_halfSize: i64 = jidiv(((jm_SceneWindowWidth_0(GDInstruction__uget_util(this)) if jt(l_horizontal) else jm_SceneWindowHeight_0(GDInstruction__uget_util(this)))), 2);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_center: i64 = ji(((l_left if jt(l_horizontal) else l_top)) + l_halfSize);
        jr_tpop(jfm);
        l_operand: i64 = jm_n_1(this, 2);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_next: i64 = 0;
        jsw_164: {
            jswitch_164 := jr_own((jx(jm_p_1(this, 1)) or_break jbody)); defer jr_ldrop(&jswitch_164); jr_tpop(jfm);
            if jr_seq(jswitch_164, jr_str("+")) {
                l_next = jr_d2i((jd(jf(jl2d(l_center)) + jf(l_operand))));
                jr_tpop(jfm);
                { break jsw_164; }
            } else if jr_seq(jswitch_164, jr_str("-")) {
                l_next = jr_d2i((jd(jf(jl2d(l_center)) - jf(l_operand))));
                jr_tpop(jfm);
                { break jsw_164; }
            } else if jr_seq(jswitch_164, jr_str("*")) {
                l_next = jr_d2i((jd(jf(jl2d(l_center)) * jf(l_operand))));
                jr_tpop(jfm);
                { break jsw_164; }
            } else if jr_seq(jswitch_164, jr_str("/")) {
                if jr_tv(jt(jb(jf(l_operand) == jf(jd(0.0)))), jfm) {
                    { return 0; }
                }
                l_next = jr_d2i((jd(jf(jl2d(l_center)) / jf(l_operand))));
                jr_tpop(jfm);
                { break jsw_164; }
            } else if jr_seq(jswitch_164, jr_str("=")) || jr_seq(jswitch_164, jr_str("")) {
                l_next = jr_d2i(l_operand);
                jr_tpop(jfm);
                { break jsw_164; }
            } else {
                jthrow(IllegalArgumentException__new_1(jr_concat(jr_str("Camera operator "), (jx(jm_p_1(this, 1)) or_break jbody))));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
            }
        }
        if jr_tv(jt(GDInstruction__uget_roomView(this)), jfm) {
            jm_centerWorldView_3(GDInstruction__uget_state(this), l_name, (ji(l_next - l_halfSize) if jt(l_horizontal) else l_left), (l_top if jt(l_horizontal) else ji(l_next - l_halfSize)));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        } else {
            jm_setCameraOrigin_3(this, l_name, (ji(l_next - l_halfSize) if jt(l_horizontal) else l_left), (l_top if jt(l_horizontal) else ji(l_next - l_halfSize)));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
        { return 1; }
    }
    return 0;
}
GDInstruction__m_setCameraOrigin_3 :: proc(this: i64, p_name: i64, p_nextX: i64, p_nextY: i64) -> i64 {
    l_name: i64 = p_name;
    l_nextX: i64 = p_nextX;
    l_nextY: i64 = p_nextY;
    jfm := jr_enter();
    jbody: {
        if jr_tv(jt(jb(jt((jx(jm_hasPhysics_0(GDInstruction__uget_state(this))) or_break jbody)) || jt((jx(jm_hasBodies_0((jx(jgetf_platforms(GDInstruction__uget_state(this))) or_break jbody))) or_break jbody)))), jfm) {
            jm_centerWorldView_3(GDInstruction__uget_state(this), l_name, l_nextX, l_nextY);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            { return 0; }
        }
        l_deltaX: i64 = ji(jm_cameraLeft_1(GDInstruction__uget_state(this), l_name) - l_nextX);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_deltaY: i64 = ji(jm_cameraTop_1(GDInstruction__uget_state(this), l_name) - l_nextY);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if jr_tv(jt(jb(jt(jb(l_deltaX == 0)) && jt(jb(l_deltaY == 0)))), jfm) {
            { return 0; }
        }
        l_manager: i64 = jr_own(jgetf_layerManager(GDInstruction__uget_state(this))); defer jr_ldrop(&l_manager);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if jr_tv(jt(jb(l_manager != 0)), jfm) {
            if true {
                l_i: i64 = 0; jr_tpop(jfm);
                jfirst_165 := true;
                for {
                    if !jfirst_165 {
                        l_i = ji(l_i + 1); jr_tpop(jfm);
                    }
                    jfirst_165 = false;
                    if !jr_tv(jt(jb(l_i < (jx(jm_getSize_0(l_manager)) or_break jbody))), jfm) { break; }
                if jr_tv(jt(jb(jisa(jclass((jx(jm_getLayerAt_1(l_manager, l_i)) or_break jbody)), jcid_GDGameLayer))), jfm) {
                    l_layer: i64 = jr_own(jm_getLayerAt_1(l_manager, l_i)); defer jr_ldrop(&l_layer);
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    if jr_tv(jt((jx(jm_equals_1(l_name, (jx(jgetf_gdLayerName(jgetf_gdObject(l_layer))) or_break jbody))) or_break jbody)), jfm) {
                        jm_setPosition_3(l_layer, ji((jx(jm_getXP_0(l_layer)) or_break jbody) + l_deltaX), ji((jx(jm_getYP_0(l_layer)) or_break jbody) + l_deltaY), (jx(jm_getZP_0(l_layer)) or_break jbody));
                        jr_tpop(jfm);
                        if jexc != 0 { return 0; }
                        jm_updateGDObject_1(l_layer, (jx(jgetf_timeDelta(jgetf_globalsGameTickTimeDelayHelper(GDInstruction__uget_util(this)))) or_break jbody));
                        jr_tpop(jfm);
                        if jexc != 0 { return 0; }
                    }
                }
                }
            }
        }
        jm_put_2((jx(jgetf_cameraX(GDInstruction__uget_state(this))) or_break jbody), l_name, Integer__s_valueOf_1(l_nextX));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_put_2((jx(jgetf_cameraY(GDInstruction__uget_state(this))) or_break jbody), l_name, Integer__s_valueOf_1(l_nextY));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
    }
    return 0;
}
GDInstruction__s_hit_9 :: proc(p_x: i64, p_y: i64, p_dx: i64, p_dy: i64, p_left: i64, p_top: i64, p_right: i64, p_bottom: i64, p_far: i64) -> i64 {
    if GDInstruction__sinit != 1 { GDInstruction__clinit(); if jexc != 0 { return 0; } }
    l_x: i64 = p_x;
    l_y: i64 = p_y;
    l_dx: i64 = p_dx;
    l_dy: i64 = p_dy;
    l_left: i64 = p_left;
    l_top: i64 = p_top;
    l_right: i64 = p_right;
    l_bottom: i64 = p_bottom;
    l_far: i64 = p_far;
    jfm := jr_enter();
        l_enter: i64 = jd(0.0);
        l_exit: i64 = jd(1.0);
        if jr_tv(jt(jb(jf(l_dx) == jf(jd(0.0)))), jfm) {
            if jr_tv(jt(jb(jt(jb(jf(l_x) < jf(l_left))) || jt(jb(jf(l_x) > jf(l_right))))), jfm) {
                { return jr_tv(Double__sget_NaN(), jfm); }
            }
        } else {
            l_enter = jr_dmax(l_enter, jd(jf((jd(jf(((l_left if jt(jb(jf(l_dx) > jf(jd(0.0)))) else l_right))) - jf(l_x)))) / jf(l_dx)));
            jr_tpop(jfm);
            l_exit = jr_dmin(l_exit, jd(jf((jd(jf(((l_right if jt(jb(jf(l_dx) > jf(jd(0.0)))) else l_left))) - jf(l_x)))) / jf(l_dx)));
            jr_tpop(jfm);
        }
        if jr_tv(jt(jb(jf(l_dy) == jf(jd(0.0)))), jfm) {
            if jr_tv(jt(jb(jt(jb(jf(l_y) < jf(l_top))) || jt(jb(jf(l_y) > jf(l_bottom))))), jfm) {
                { return jr_tv(Double__sget_NaN(), jfm); }
            }
        } else {
            l_enter = jr_dmax(l_enter, jd(jf((jd(jf(((l_top if jt(jb(jf(l_dy) > jf(jd(0.0)))) else l_bottom))) - jf(l_y)))) / jf(l_dy)));
            jr_tpop(jfm);
            l_exit = jr_dmin(l_exit, jd(jf((jd(jf(((l_bottom if jt(jb(jf(l_dy) > jf(jd(0.0)))) else l_top))) - jf(l_y)))) / jf(l_dy)));
            jr_tpop(jfm);
        }
        { return jr_tv((Double__sget_NaN() if jt(jb(jf(l_enter) > jf(l_exit))) else (l_exit if jt(l_far) else l_enter)), jfm); }
    return 0;
}
GDInstruction__s_boxHit_8 :: proc(p_state: i64, p_distance: i64, p_left: i64, p_top: i64, p_right: i64, p_bottom: i64, p_z: i64, p_depth: i64) -> i64 {
    if GDInstruction__sinit != 1 { GDInstruction__clinit(); if jexc != 0 { return 0; } }
    l_state: i64 = p_state;
    l_distance: i64 = p_distance;
    l_left: i64 = p_left;
    l_top: i64 = p_top;
    l_right: i64 = p_right;
    l_bottom: i64 = p_bottom;
    l_z: i64 = p_z;
    l_depth: i64 = p_depth;
    jfm := jr_enter();
    jbody: {
        l_dx: i64 = jd(jf(jgetf_rayDX(l_state)) * jf(l_distance));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_dy: i64 = jd(jf(jgetf_rayDY(l_state)) * jf(l_distance));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_entry: i64 = GDInstruction__s_hit_9(jgetf_rayX(l_state), (jx(jgetf_rayY(l_state)) or_break jbody), l_dx, l_dy, l_left, l_top, l_right, l_bottom, 0);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_exit: i64 = GDInstruction__s_hit_9(jgetf_rayX(l_state), (jx(jgetf_rayY(l_state)) or_break jbody), l_dx, l_dy, l_left, l_top, l_right, l_bottom, 1);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_dz: i64 = jd(jf(jgetf_rayDZ(l_state)) * jf(l_distance));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if jr_tv(jt(jb(jf(l_dz) == jf(jd(0.0)))), jfm) {
            if jr_tv(jt(jb(jt(jb(jf((jx(jgetf_rayZ(l_state)) or_break jbody)) < jf(l_z))) || jt(jb(jf((jx(jgetf_rayZ(l_state)) or_break jbody)) > jf(jd(jf(l_z) + jf(l_depth))))))), jfm) {
                { return jr_tv(Double__sget_NaN(), jfm); }
            }
        } else {
            l_entry = jr_dmax(l_entry, jd(jf((jd(jf(((l_z if jt(jb(jf(l_dz) > jf(jd(0.0)))) else jd(jf(l_z) + jf(l_depth))))) - jf(jgetf_rayZ(l_state))))) / jf(l_dz)));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            l_exit = jr_dmin(l_exit, jd(jf((jd(jf(((jd(jf(l_z) + jf(l_depth)) if jt(jb(jf(l_dz) > jf(jd(0.0)))) else l_z))) - jf(jgetf_rayZ(l_state))))) / jf(l_dz)));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
        { return jr_tv((jd(jf(l_entry) * jf(l_distance)) if jt(jb(jf(l_entry) <= jf(l_exit))) else Double__sget_NaN()), jfm); }
    }
    return 0;
}
GDInstruction__m_castViewRay_1 :: proc(this: i64, p_picked: i64) -> i64 {
    l_picked: i64 = p_picked;
    jfm := jr_enter();
    jbody: {
        if jr_tv(jt(jnot((jx(jgetf_hasViewRay(GDInstruction__uget_state(this))) or_break jbody))), jfm) {
            jthrow(IllegalStateException__new_1(jr_str("Camera view ray unavailable")));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
        l_range: i64 = jm_n_1(this, 2);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if jr_tv(jt(jnot((jb(jf(l_range) > jf(jd(0.0)))))), jfm) {
            { return 0; }
        }
        jm_collect_2(this, (jx(jm_p_1(this, 1)) or_break jbody), GDInstruction__uget_selection(this));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_best: i64 = (-1);
        l_nearest: i64 = Double__sget_POSITIVE_INFINITY();
        jr_tpop(jfm);
        if true {
            l_index: i64 = 0; jr_tpop(jfm);
            jfirst_166 := true;
            for {
                if !jfirst_166 {
                    l_index = ji(l_index + 1); jr_tpop(jfm);
                }
                jfirst_166 = false;
                if !jr_tv(jt(jb(l_index < (jx(jm_size_0(GDInstruction__uget_selection(this))) or_break jbody))), jfm) { break; }
            l_layer: i64 = jr_own(jm_get_1(GDInstruction__uget_selection(this), l_index)); defer jr_ldrop(&l_layer);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            if jr_tv(jt((jx(jm_isDestroyed_0(l_layer)) or_break jbody)), jfm) {
                { continue; }
            }
            l_anyType: i64 = jr_own(jgetf_gdObject(l_layer)); defer jr_ldrop(&l_anyType);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            if jr_tv(jt(jnot((jx(jm_has_2(GDInstruction__uget_variables(this), l_anyType, jr_str("ProjectionDepth"))) or_break jbody))), jfm) {
                { continue; }
            }
            l_z: i64 = jm_doubleValue_0(((jx(jm_get_2(GDInstruction__uget_variables(this), l_anyType, jr_str("ProjectionZ"))) or_break jbody)));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            l_depth: i64 = jm_doubleValue_0(((jx(jm_get_2(GDInstruction__uget_variables(this), l_anyType, jr_str("ProjectionDepth"))) or_break jbody)));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            l_hit: i64 = GDInstruction__s_boxHit_8(GDInstruction__uget_state(this), l_range, (jx(jl2d(jm_X_0(l_anyType))) or_break jbody), (jx(jl2d(jm_Y_0(l_anyType))) or_break jbody), (jx(jl2d(jm_X2_0(l_anyType))) or_break jbody), (jx(jl2d(jm_Y2_0(l_anyType))) or_break jbody), l_z, l_depth);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            if jr_tv(jt(jb(jf(l_hit) < jf(l_nearest))), jfm) {
                l_nearest = l_hit;
                jr_tpop(jfm);
                l_best = l_index;
                jr_tpop(jfm);
            }
            }
        }
        if jr_tv(jt(jb(l_best < 0)), jfm) {
            { return 0; }
        }
        jsetf_intersectionX(GDInstruction__uget_state(this), jd(jf(jgetf_rayX(GDInstruction__uget_state(this))) + jf(jd(jf(l_nearest) * jf((jx(jgetf_rayDX(GDInstruction__uget_state(this))) or_break jbody))))));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jsetf_intersectionY(GDInstruction__uget_state(this), jd(jf(jgetf_rayY(GDInstruction__uget_state(this))) + jf(jd(jf(l_nearest) * jf((jx(jgetf_rayDY(GDInstruction__uget_state(this))) or_break jbody))))));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_pick_2(this, l_picked, (jx(jm_get_1(GDInstruction__uget_selection(this), l_best)) or_break jbody));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        { return 1; }
    }
    return 0;
}
GDInstruction__m_withRayMask_3 :: proc(this: i64, p_name: i64, p_animation: i64, p_polygons: i64) -> i64 {
    l_name: i64 = p_name;
    l_animation: i64 = p_animation;
    l_polygons: i64 = p_polygons;
    jfm := jr_enter();
    jbody: {
        l_masks: i64 = jr_own(jr_newArrayR(ji(jr_alen(GDInstruction__uget_rayMasks(this)) + 1))); defer jr_ldrop(&l_masks);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jr_arraycopy(GDInstruction__uget_rayMasks(this), 0, l_masks, 0, (jx(jr_alen(GDInstruction__uget_rayMasks(this))) or_break jbody));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jr_aset(l_masks, (jx(jr_alen(GDInstruction__uget_rayMasks(this))) or_break jbody), (jx(RayMask__new_3(l_name, l_animation, l_polygons)) or_break jbody));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        GDInstruction__uset_rayMasks(this, l_masks);
        jr_tpop(jfm);
        { return jr_ret(this, jfm); }
    }
    return 0;
}
GDInstruction__s_hitPolygon_6 :: proc(p_points: i64, p_x: i64, p_y: i64, p_dx: i64, p_dy: i64, p_far: i64) -> i64 {
    if GDInstruction__sinit != 1 { GDInstruction__clinit(); if jexc != 0 { return 0; } }
    l_points: i64 = p_points;
    l_x: i64 = p_x;
    l_y: i64 = p_y;
    l_dx: i64 = p_dx;
    l_dy: i64 = p_dy;
    l_far: i64 = p_far;
    jfm := jr_enter();
    jbody: {
        l_best: i64 = Double__sget_NaN();
        jr_tpop(jfm);
        if true {
            l_i: i64 = 0; jr_tpop(jfm);
            jfirst_167 := true;
            for {
                if !jfirst_167 {
                    l_i = ji(l_i + 2); jr_tpop(jfm);
                }
                jfirst_167 = false;
                if !jr_tv(jt(jb(l_i < (jx(jr_alen(l_points)) or_break jbody))), jfm) { break; }
            l_next: i64 = jirem((ji(l_i + 2)), jr_alen(l_points));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            l_edgeX: i64 = jd(jf(jr_aget(l_points, l_next)) - jf(jr_aget(l_points, l_i)));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            l_edgeY: i64 = jd(jf(jr_aget(l_points, ji(l_next + 1))) - jf(jr_aget(l_points, ji(l_i + 1))));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            l_cross: i64 = jd(jf(jd(jf(l_dx) * jf(l_edgeY))) - jf(jd(jf(l_dy) * jf(l_edgeX))));
            jr_tpop(jfm);
            if jr_tv(jt(jb(jf(jr_dabs(l_cross)) < jf(jd(1.0e-10)))), jfm) {
                { continue; }
            }
            l_px: i64 = jd(jf(jr_aget(l_points, l_i)) - jf(l_x));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            l_py: i64 = jd(jf(jr_aget(l_points, ji(l_i + 1))) - jf(l_y));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            l_t: i64 = jd(jf((jd(jf(jd(jf(l_px) * jf(l_edgeY))) - jf(jd(jf(l_py) * jf(l_edgeX)))))) / jf(l_cross));
            jr_tpop(jfm);
            l_u: i64 = jd(jf((jd(jf(jd(jf(l_px) * jf(l_dy))) - jf(jd(jf(l_py) * jf(l_dx)))))) / jf(l_cross));
            jr_tpop(jfm);
            if jr_tv(jt(jb(jt(jb(jt(jb(jt(jb(jf(l_u) < jf(jd(0.0)))) || jt(jb(jf(l_u) > jf(jd(1.0)))))) || jt(jb(jf(l_t) < jf(jd(0.0)))))) || jt(jb(jf(l_t) > jf(jd(1.0)))))), jfm) {
                { continue; }
            }
            if jr_tv(jt(jb(jt((jx(Double__s_isNaN_1(l_best)) or_break jbody)) || jt(((jb(jf(l_t) > jf(l_best)) if jt(l_far) else jb(jf(l_t) < jf(l_best))))))), jfm) {
                l_best = l_t;
                jr_tpop(jfm);
            }
            }
        }
        { return jr_tv(l_best, jfm); }
    }
    return 0;
}
GDInstruction__m_spriteHit_6 :: proc(this: i64, p_anyType: i64, p_x: i64, p_y: i64, p_dx: i64, p_dy: i64, p_far: i64) -> i64 {
    l_anyType: i64 = p_anyType;
    l_x: i64 = p_x;
    l_y: i64 = p_y;
    l_dx: i64 = p_dx;
    l_dy: i64 = p_dy;
    l_far: i64 = p_far;
    jfm := jr_enter();
    jbody: {
        if true {
            jiterable_168 := jr_own(GDInstruction__uget_rayMasks(this)); defer jr_ldrop(&jiterable_168); jr_tpop(jfm);
            jindex_168: i64 = 0;
            for jindex_168 < jr_alen(jiterable_168) {
                l_mask: i64 = jr_own(jr_aget(jiterable_168, jindex_168)); defer jr_ldrop(&l_mask); jr_tpop(jfm);
                jindex_168 += 1;
            if jr_tv(jt(jb(jt(jnot((jx(jm_equals_1(jgetf_name(l_mask), (jx(jgetf_name(l_anyType)) or_break jbody))) or_break jbody))) || jt(jb(jgetf_animation(l_mask) != (jx(jgetf_animation(l_anyType)) or_break jbody))))), jfm) {
                { continue; }
            }
            if jr_tv(jt(jb(jt(jb(jf((jx(jgetf_scaleX(l_anyType)) or_break jbody)) == jf(jd(0.0)))) || jt(jb(jf((jx(jgetf_scaleY(l_anyType)) or_break jbody)) == jf(jd(0.0)))))), jfm) {
                { return jr_tv(Double__sget_NaN(), jfm); }
            }
            l_originX: i64 = jl2d((jm_X2_0(l_anyType) if jt(jb(jf((jx(jgetf_scaleX(l_anyType)) or_break jbody)) < jf(jd(0.0)))) else jm_X_0(l_anyType)));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            l_originY: i64 = jl2d((jm_Y2_0(l_anyType) if jt(jb(jf((jx(jgetf_scaleY(l_anyType)) or_break jbody)) < jf(jd(0.0)))) else jm_Y_0(l_anyType)));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            l_best: i64 = Double__sget_NaN();
            jr_tpop(jfm);
            if true {
                jiterable_169 := jr_own((jx(jgetf_polygons(l_mask)) or_break jbody)); defer jr_ldrop(&jiterable_169); jr_tpop(jfm);
                jindex_169: i64 = 0;
                for jindex_169 < jr_alen(jiterable_169) {
                    l_polygon: i64 = jr_own(jr_aget(jiterable_169, jindex_169)); defer jr_ldrop(&l_polygon); jr_tpop(jfm);
                    jindex_169 += 1;
                l_t: i64 = GDInstruction__s_hitPolygon_6(l_polygon, jd(jf((jd(jf(l_x) - jf(l_originX)))) / jf(jgetf_scaleX(l_anyType))), jd(jf((jd(jf(l_y) - jf(l_originY)))) / jf(jgetf_scaleY(l_anyType))), jd(jf(l_dx) / jf(jgetf_scaleX(l_anyType))), jd(jf(l_dy) / jf((jx(jgetf_scaleY(l_anyType)) or_break jbody))), l_far);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                if jr_tv(jt(jb(jt((jx(Double__s_isNaN_1(l_best)) or_break jbody)) || jt(((jb(jf(l_t) > jf(l_best)) if jt(l_far) else jb(jf(l_t) < jf(l_best))))))), jfm) {
                    l_best = l_t;
                    jr_tpop(jfm);
                }
                }
            }
            if jexc != 0 { return 0; }
            { return jr_tv(l_best, jfm); }
            }
        }
        if jexc != 0 { return 0; }
        { return jr_tv(GDInstruction__s_hit_9(l_x, l_y, l_dx, l_dy, (jx(jl2d(jm_X_0(l_anyType))) or_break jbody), (jx(jl2d(jm_Y_0(l_anyType))) or_break jbody), (jx(jl2d(jm_X2_0(l_anyType))) or_break jbody), (jx(jl2d(jm_Y2_0(l_anyType))) or_break jbody), l_far), jfm); }
    }
    return 0;
}
GDInstruction__m_raycast_1 :: proc(this: i64, p_picked: i64) -> i64 {
    l_picked: i64 = p_picked;
    jfm := jr_enter();
    jbody: {
        l_x: i64 = jm_n_1(this, 1);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_y: i64 = jm_n_1(this, 2);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_polar: i64 = jm_equals_1(GDInstruction__uget_type(this), jr_str("Raycast"));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_first: i64 = jm_n_1(this, 3);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_second: i64 = jm_n_1(this, 4);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_dx: i64 = (jd(jf(Math__s_cos_1(Math__s_toRadians_1(l_first))) * jf(l_second)) if jt(l_polar) else jd(jf(l_first) - jf(l_x)));
        jr_tpop(jfm);
        l_dy: i64 = (jd(jf(Math__s_sin_1(Math__s_toRadians_1(l_first))) * jf(l_second)) if jt(l_polar) else jd(jf(l_second) - jf(l_y)));
        jr_tpop(jfm);
        l_far: i64 = GDInstruction__uget_inverted(this);
        jr_tpop(jfm);
        l_best: i64 = jl2d(((-1) if jt(l_far) else 2));
        l_found: i64 = (-1);
        if true {
            l_i: i64 = 0; jr_tpop(jfm);
            jfirst_170 := true;
            for {
                if !jfirst_170 {
                    l_i = ji(l_i + 1); jr_tpop(jfm);
                }
                jfirst_170 = false;
                if !jr_tv(jt(jb(l_i < (jx(jm_size_0(GDInstruction__uget_selection(this))) or_break jbody))), jfm) { break; }
            l_anyType: i64 = jr_own(jgetf_gdObject(jm_get_1(GDInstruction__uget_selection(this), l_i))); defer jr_ldrop(&l_anyType);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            l_radians: i64 = Math__s_toRadians_1(jl2d((jm_Angle_0(l_anyType) if jt(l_polar) else 0)));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            l_cos: i64 = Math__s_cos_1(l_radians);
            jr_tpop(jfm);
            l_sin: i64 = Math__s_sin_1(l_radians);
            jr_tpop(jfm);
            l_ox: i64 = jd(jf(jd(jf(l_x) + jf(jd(jf(GDInstruction__uget_originX(this)) * jf(jr_dabs((jx(jgetf_scaleX(l_anyType)) or_break jbody))))))) - jf(jl2d(jm_CenterX_0(l_anyType))));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            l_oy: i64 = jd(jf(jd(jf(l_y) + jf(jd(jf(GDInstruction__uget_originY(this)) * jf(jr_dabs((jx(jgetf_scaleY(l_anyType)) or_break jbody))))))) - jf(jl2d(jm_CenterY_0(l_anyType))));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            l_fraction: i64 = jm_spriteHit_6(this, l_anyType, jd(jf(jd(jf((jx(jl2d(jm_CenterX_0(l_anyType))) or_break jbody)) + jf(jd(jf(l_ox) * jf(l_cos))))) + jf(jd(jf(l_oy) * jf(l_sin)))), jd(jf(jd(jf((jx(jl2d(jm_CenterY_0(l_anyType))) or_break jbody)) + jf(jd(jf(l_oy) * jf(l_cos))))) - jf(jd(jf(l_ox) * jf(l_sin)))), jd(jf(jd(jf(l_dx) * jf(l_cos))) + jf(jd(jf(l_dy) * jf(l_sin)))), jd(jf(jd(jf(l_dy) * jf(l_cos))) - jf(jd(jf(l_dx) * jf(l_sin)))), l_far);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            if jr_tv(jt((jb(jf(l_fraction) >= jf(l_best)) if jt(l_far) else jb(jf(l_fraction) <= jf(l_best)))), jfm) {
                l_best = l_fraction;
                jr_tpop(jfm);
                l_found = l_i;
                jr_tpop(jfm);
            }
            }
        }
        if jr_tv(jt(jb(l_found < 0)), jfm) {
            { return 0; }
        }
        jm_set_3(GDInstruction__uget_variables(this), GDInstruction__uget_scene(this), (jx(jm_p_1(this, 5)) or_break jbody), Double__s_valueOf_1(jd(jf(l_x) + jf(jd(jf(l_best) * jf(l_dx))))));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_set_3(GDInstruction__uget_variables(this), GDInstruction__uget_scene(this), (jx(jm_p_1(this, 6)) or_break jbody), Double__s_valueOf_1(jd(jf(l_y) + jf(jd(jf(l_best) * jf(l_dy))))));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if jr_tv(jt(jb(GDInstruction__uget_resultNode(this) >= 0)), jfm) {
            l_hits: i64 = jr_own(jm_picks_1(GDInstruction__uget_state(this), GDInstruction__uget_resultNode(this))); defer jr_ldrop(&l_hits);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            if true {
                jiterable_171 := jr_own(GDInstruction__uget_selection(this)); defer jr_ldrop(&jiterable_171); jr_tpop(jfm);
                jiterator_171 := jr_own(jm_iterator_0(jiterable_171)); defer jr_ldrop(&jiterator_171); jr_tpop(jfm);
                for jexc == 0 && jr_tv(jm_hasNext_0(jiterator_171), jfm) != 0 {
                    l_target: i64 = jr_own(jm_next_0(jiterator_171)); defer jr_ldrop(&l_target); jr_tpop(jfm);
                    if jexc != 0 { break; }
                jm_consider_1(l_hits, l_target);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                }
            }
            if jexc != 0 { return 0; }
            jm_include_1(l_hits, (jx(jm_get_1(GDInstruction__uget_selection(this), l_found)) or_break jbody));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
        jm_pick_2(this, l_picked, (jx(jm_get_1(GDInstruction__uget_selection(this), l_found)) or_break jbody));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        { return 1; }
    }
    return 0;
}

// jclass RayMask extends Object
// jfield RayMask name animation polygons
// jref RayMask name polygons
// jouter RayMask GDInstruction
RayMask__sinit: i64 = 0;
RayMask__clinit :: proc() -> i64 {
    if RayMask__sinit != 0 { return jr_classInitAgain(RayMask__sinit, "org.allbinary.game.canvas.GDInstruction$RayMask"); }
    RayMask__sinit = 1;
    Object__clinit();
    if jexc != 0 { RayMask__sinit = 2; }
    return 0;
}
RayMask__initFields :: proc(this: i64) -> i64 {
    return 0;
}
RayMask__init_3 :: proc(this: i64, p_name: i64, p_animation: i64, p_polygons: i64) -> i64 {
    l_name: i64 = p_name;
    l_animation: i64 = p_animation;
    l_polygons: i64 = p_polygons;
    Object__init_0(this);
    if jexc != 0 { return 0; }
    RayMask__initFields(this);
    jfm := jr_enter();
            RayMask__uset_name(this, l_name);
            jr_tpop(jfm);
            RayMask__uset_animation(this, l_animation);
            jr_tpop(jfm);
            RayMask__uset_polygons(this, l_polygons);
            jr_tpop(jfm);
    return 0;
}
RayMask__new_3 :: proc(p_name: i64, p_animation: i64, p_polygons: i64) -> i64 {
    if RayMask__sinit != 1 { RayMask__clinit(); if jexc != 0 { return 0; } }
    this := jnew(jcid_RayMask, jsize_RayMask);
    RayMask__init_3(this, p_name, p_animation, p_polygons);
    if jexc != 0 { return 0; }
    return this;
}

// jclass GDInstruction_1 extends Runnable
// jfield GDInstruction_1 jouter
// jref GDInstruction_1 jouter
// jouter GDInstruction_1 GDInstruction
GDInstruction_1__clinit :: proc() -> i64 { return 0; }
GDInstruction_1__initFields :: proc(this: i64) -> i64 {
    return 0;
}
GDInstruction_1__new_1 :: proc(p_jouter: i64) -> i64 {
    Runnable__clinit(); if jexc != 0 { return 0; }
    this := jnew(jcid_GDInstruction_1, jsize_GDInstruction_1);
    GDInstruction_1__uset_jouter(this, p_jouter);
    Runnable__init_0(this);
    if jexc != 0 { return 0; }
    GDInstruction_1__initFields(this);
    if jexc != 0 { return 0; }
    return this;
}
GDInstruction_1__m_run_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
                            jtry_152: {
                                jm_execute_0(GDInstruction_1__uget_jouter(this));
                                jr_tpop(jfm);
                                if jexc != 0 { break jtry_152; }
                            }
                            if jexc != 0 && (jr_catch(jcid_Exception)) {
                                l_error: i64 = jr_excTake(); defer jr_ldrop(&l_error); jr_tpop(jfm);
                                jthrow(IllegalStateException__new_1(l_error));
                                jr_tpop(jfm);
                                if jexc != 0 { return 0; }
                            }
                            if jexc != 0 { return 0; }
    return 0;
}

