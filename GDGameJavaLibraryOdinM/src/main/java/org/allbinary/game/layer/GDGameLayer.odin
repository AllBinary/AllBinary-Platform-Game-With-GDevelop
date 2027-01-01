/*
 *
 * AllBinary Open License Version 1
 * Copyright (c) 2011 AllBinary
 *
 * By agreeing to this license you and any business entity you represent are
 * legally bound to the AllBinary Open License Version 1 legal agreement.
 *
 * You may obtain the AllBinary Open License Version 1 legal agreement from
 * AllBinary or the root directory of AllBinary's AllBinary Platform repository.
 *
 * Created By: Travis Berthelot
 *  
 */
// Generated Code Do Not Modify
package allbinary
// jpackage org.allbinary.game.layer
// jimport javax.microedition.khronos.opengles.GL
// jimport javax.microedition.lcdui.Graphics
// jimport org.allbinary.AndroidUtil
// jimport org.allbinary.game.canvas.GDPathMotion
// jimport org.allbinary.game.canvas.GDTitleMenu
// jimport org.allbinary.game.canvas.GDUpgradePicker
// jimport org.allbinary.game.canvas.GDGamepadTester
// jimport org.allbinary.game.canvas.GDWeaponHud
// jimport org.allbinary.game.canvas.GDCharacterSelector
// jimport org.allbinary.game.canvas.GDQuestUI
// jimport org.allbinary.game.canvas.GDGameOverDialog
// jimport org.allbinary.game.canvas.GDDialogueBox
// jimport org.allbinary.game.canvas.GDFlashTransition
// jimport org.allbinary.game.canvas.GDRecolorizer
// jimport org.allbinary.game.canvas.GDSettingsDialog
// jimport org.allbinary.game.canvas.GDShopDialog
// jimport javax.microedition.lcdui.NullGraphics
// jimport org.allbinary.animation.Animation
// jimport org.allbinary.animation.AnimationInterfaceFactoryInterface
// jimport org.allbinary.animation.BasicAnimationInterfaceFactoryInterface
// jimport org.allbinary.animation.IndexedAnimation
// jimport org.allbinary.animation.IndexedAnimationBehavior
// jimport org.allbinary.animation.NullIndexedAnimationFactory
// jimport org.allbinary.animation.NullRotationAnimationFactory
// jimport org.allbinary.animation.RotationAnimation
// jimport org.allbinary.animation.text.CustomTextBoxIndexedAnimationFactory
// jimport org.allbinary.animation.text.TextChangeListener
// jimport org.allbinary.canvas.Processor
// jimport org.allbinary.game.combat.CombatBaseBehavior
// jimport org.allbinary.game.combat.damage.DamageableBaseBehavior
// jimport org.allbinary.game.combat.destroy.GDDestroyableSimpleBehavior
// jimport org.allbinary.game.layout.GDObject
// jimport org.allbinary.game.layout.GDVideoTimeline
// jimport org.allbinary.game.identification.Group
// jimport org.allbinary.game.multiplayer.layer.MultiPlayerGameLayer
// jimport org.allbinary.game.multiplayer.layer.RemoteInfo
// jimport org.allbinary.game.physics.velocity.VelocityProperties
// jimport org.allbinary.game.physics.velocity.DragVelocityBehavior
// jimport org.allbinary.game.physics.velocity.VelocityBehaviorBase
// jimport org.allbinary.graphics.Rectangle
// jimport org.allbinary.graphics.color.BasicColor
// jimport org.allbinary.image.opengles.OpenGLSurfaceChangedInterface
// jimport org.allbinary.logic.string.StringMaker
// jimport org.allbinary.logic.math.ScaleFactorFactory
// jimport org.allbinary.logic.string.StringUtil
// jimport org.allbinary.math.FrameUtil
// jimport org.allbinary.media.ScaleProperties
// jimport org.allbinary.util.BasicArrayList
// jimport org.allbinary.util.BasicArrayListD
// jimport org.allbinary.view.ViewPosition
// jimport org.allbinary.view.ViewPositionBase
// jimport org.allbinary.animation.text.TextInterface
// jimport org.allbinary.graphics.color.BasicColorFactory

// jclass GDGameLayer extends MultiPlayerGameLayer
// jfield GDGameLayer stringUtil frameUtil scaleFactorFactory SCALE_FACTOR SCALE_FACTOR2 quarterWidth quarterHeight combatBaseBehaviorP initIndexedAnimationInterfaceArrayP indexedAnimationInterfaceArrayP resetAnimationBehavior velocityInterface realX realY dimensionalBehavior gameLayerList gameLayerDestroyedList behaviorList rectangleArrayOfArrays linkedGDGameLayerList tileSurfaces spriteMask maskSource assignment maskAssignment bitmapText rectanglePath strokeSurface abilities score viewControl field fieldMask barMaximum barValue scrollView buttonEffect styledText pathOverlay emitters tiledImage mirrored unitWidth fullWidth panelMargins panelTiled textureOffsetX textureOffsetY worldImage recolorizer skeleton tiledScene grid pathFrame pathOriginX pathOriginY hasPathBox pathLeft pathTop pathRight pathBottom sliderAngle viewOriginX renderView lightMap selector minimap chatBubble viewOriginY viewZoom spriteRasterWidth spriteRasterHeight projectWidth titleMenu upgradePicker gamepadTester weaponHud characterSelector questPanel gameOverDialog dialogueBox transition dialog shop floatingLabel sceneLayerVisible gdObject primitiveDrawing scalableProcessor moveProcessor processor velocityBehavior centeredTextBox textChangeListener placementX placementY hasPlacement timedAnimation animationPaused pausedFrame singleFrameElapsed singleFrameDuration textEntryActive textEntryValue
// jref GDGameLayer stringUtil frameUtil scaleFactorFactory combatBaseBehaviorP initIndexedAnimationInterfaceArrayP indexedAnimationInterfaceArrayP resetAnimationBehavior velocityInterface dimensionalBehavior gameLayerList gameLayerDestroyedList behaviorList rectangleArrayOfArrays linkedGDGameLayerList tileSurfaces spriteMask bitmapText rectanglePath strokeSurface abilities viewControl field fieldMask scrollView buttonEffect styledText pathOverlay emitters panelMargins worldImage recolorizer skeleton tiledScene grid renderView lightMap selector minimap chatBubble titleMenu upgradePicker gamepadTester weaponHud characterSelector questPanel gameOverDialog dialogueBox transition dialog shop floatingLabel gdObject primitiveDrawing scalableProcessor moveProcessor processor velocityBehavior textChangeListener textEntryValue
// jprivate GDGameLayer resetFrameTime_1
// jprivate GDGameLayer paintContents_4
GDGameLayer__sinit: i64 = 0;
GDGameLayer__sv_HACK_ANIMATION_NAME: i64 = 0;
GDGameLayer__sget_HACK_ANIMATION_NAME :: proc() -> i64 { return jr_str("ttack"); }
GDGameLayer__sset_HACK_ANIMATION_NAME :: proc(v: i64) -> i64 { if GDGameLayer__sinit != 1 { GDGameLayer__clinit(); if jexc != 0 { return 0; } } jr_sset(&GDGameLayer__sv_HACK_ANIMATION_NAME, v); return v; }
GDGameLayer__sv_NO_TILE_SURFACES: i64 = 0;
GDGameLayer__sget_NO_TILE_SURFACES :: proc() -> i64 { if GDGameLayer__sinit != 1 { GDGameLayer__clinit(); if jexc != 0 { return 0; } } return jr_hold(GDGameLayer__sv_NO_TILE_SURFACES); }
GDGameLayer__sset_NO_TILE_SURFACES :: proc(v: i64) -> i64 { if GDGameLayer__sinit != 1 { GDGameLayer__clinit(); if jexc != 0 { return 0; } } jr_sset(&GDGameLayer__sv_NO_TILE_SURFACES, v); return v; }
GDGameLayer__sv_NO_WORLD_IMAGE: i64 = 0;
GDGameLayer__sget_NO_WORLD_IMAGE :: proc() -> i64 { if GDGameLayer__sinit != 1 { GDGameLayer__clinit(); if jexc != 0 { return 0; } } return jr_hold(GDGameLayer__sv_NO_WORLD_IMAGE); }
GDGameLayer__sset_NO_WORLD_IMAGE :: proc(v: i64) -> i64 { if GDGameLayer__sinit != 1 { GDGameLayer__clinit(); if jexc != 0 { return 0; } } jr_sset(&GDGameLayer__sv_NO_WORLD_IMAGE, v); return v; }
GDGameLayer__sv_SHARED_FRAME_FACTORY: i64 = 0;
GDGameLayer__sget_SHARED_FRAME_FACTORY :: proc() -> i64 { if GDGameLayer__sinit != 1 { GDGameLayer__clinit(); if jexc != 0 { return 0; } } return jr_hold(GDGameLayer__sv_SHARED_FRAME_FACTORY); }
GDGameLayer__sset_SHARED_FRAME_FACTORY :: proc(v: i64) -> i64 { if GDGameLayer__sinit != 1 { GDGameLayer__clinit(); if jexc != 0 { return 0; } } jr_sset(&GDGameLayer__sv_SHARED_FRAME_FACTORY, v); return v; }
GDGameLayer__sv_NO_EMITTERS: i64 = 0;
GDGameLayer__sget_NO_EMITTERS :: proc() -> i64 { if GDGameLayer__sinit != 1 { GDGameLayer__clinit(); if jexc != 0 { return 0; } } return jr_hold(GDGameLayer__sv_NO_EMITTERS); }
GDGameLayer__sset_NO_EMITTERS :: proc(v: i64) -> i64 { if GDGameLayer__sinit != 1 { GDGameLayer__clinit(); if jexc != 0 { return 0; } } jr_sset(&GDGameLayer__sv_NO_EMITTERS, v); return v; }
GDGameLayer__sv_MAX_ANDROID_SPRITE_EDGE: i64 = 0;
GDGameLayer__sget_MAX_ANDROID_SPRITE_EDGE :: proc() -> i64 { return 2048; }
GDGameLayer__sset_MAX_ANDROID_SPRITE_EDGE :: proc(v: i64) -> i64 { if GDGameLayer__sinit != 1 { GDGameLayer__clinit(); if jexc != 0 { return 0; } } GDGameLayer__sv_MAX_ANDROID_SPRITE_EDGE = v; return v; }
GDGameLayer__sbody :: proc() -> i64 {
    jfm := jr_enter();
    jr_sset(&GDGameLayer__sv_HACK_ANIMATION_NAME, jr_str("ttack"));
    jr_tpop(jfm);
    jr_sset(&GDGameLayer__sv_NO_TILE_SURFACES, jr_newArray(0));
    jr_tpop(jfm);
    jr_sset(&GDGameLayer__sv_NO_WORLD_IMAGE, jr_newArrayR(0));
    jr_tpop(jfm);
    jr_sset(&GDGameLayer__sv_SHARED_FRAME_FACTORY, jr_arrayOfR([]i64{NullRotationAnimationFactory__s_getFactoryInstance_0()}));
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    jr_sset(&GDGameLayer__sv_NO_EMITTERS, jr_newArrayR(0));
    jr_tpop(jfm);
    GDGameLayer__sv_MAX_ANDROID_SPRITE_EDGE = 2048;
    jr_tpop(jfm);
    return 0;
}
GDGameLayer__clinit :: proc() -> i64 {
    if GDGameLayer__sinit != 0 { return jr_classInitAgain(GDGameLayer__sinit, "org.allbinary.game.layer.GDGameLayer"); }
    GDGameLayer__sinit = 1;
    MultiPlayerGameLayer__clinit();
    if jexc != 0 { GDGameLayer__sinit = 2; return 0; }
    GDGameLayer__sbody();
    if jexc != 0 { GDGameLayer__sinit = 2; jr_classInitFailed(); }
    return 0;
}
GDGameLayer__initFields :: proc(this: i64) -> i64 {
    jfm := jr_enter();
    GDGameLayer__uset_stringUtil(this, StringUtil__s_getInstance_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    GDGameLayer__uset_frameUtil(this, FrameUtil__s_getInstance_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    GDGameLayer__uset_scaleFactorFactory(this, ScaleFactorFactory__s_getInstance_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    GDGameLayer__uset_SCALE_FACTOR(this, jgetf_DEFAULT_SCALE_FACTOR(GDGameLayer__uget_scaleFactorFactory(this)));
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    GDGameLayer__uset_SCALE_FACTOR2(this, ji(GDGameLayer__uget_SCALE_FACTOR(this) * 2));
    jr_tpop(jfm);
    GDGameLayer__uset_quarterWidth(this, ji((jishr(jm_getHalfWidth_0(this), 1)) - 1));
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    GDGameLayer__uset_quarterHeight(this, ji((jishr(jm_getHalfHeight_0(this), 1)) - 1));
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    GDGameLayer__uset_indexedAnimationInterfaceArrayP(this, NullIndexedAnimationFactory__sget_NULL_INDEXED_ANIMATION_ARRAY());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    GDGameLayer__uset_linkedGDGameLayerList(this, BasicArrayListD__new_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    GDGameLayer__uset_tileSurfaces(this, GDGameLayer__sget_NO_TILE_SURFACES());
    jr_tpop(jfm);
    GDGameLayer__uset_spriteMask(this, this);
    jr_tpop(jfm);
    GDGameLayer__uset_bitmapText(this, GDBitmapText__sget_EMPTY());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    GDGameLayer__uset_rectanglePath(this, GDRectanglePath__sget_EMPTY());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    GDGameLayer__uset_strokeSurface(this, GDStrokeSurface__sget_EMPTY());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    GDGameLayer__uset_abilities(this, GDAbilityBar__sget_EMPTY());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    GDGameLayer__uset_viewControl(this, GDViewControl__sget_EMPTY());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    GDGameLayer__uset_field(this, GDMarchingField__sget_EMPTY());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    GDGameLayer__uset_fieldMask(this, GDMarchingField__sget_EMPTY());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    GDGameLayer__uset_scrollView(this, GDScrollView__sget_EMPTY());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    GDGameLayer__uset_buttonEffect(this, GDButtonEffect__sget_EMPTY());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    GDGameLayer__uset_styledText(this, GDRichText__sget_NONE());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    GDGameLayer__uset_pathOverlay(this, GDPathMotion__sget_EMPTY());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    GDGameLayer__uset_emitters(this, GDGameLayer__sget_NO_EMITTERS());
    jr_tpop(jfm);
    GDGameLayer__uset_panelMargins(this, jr_newArray(0));
    jr_tpop(jfm);
    GDGameLayer__uset_worldImage(this, GDGameLayer__sget_NO_WORLD_IMAGE());
    jr_tpop(jfm);
    GDGameLayer__uset_recolorizer(this, GDRecolorizer__sget_EMPTY());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    GDGameLayer__uset_skeleton(this, GDSkeletalSprite__sget_EMPTY());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    GDGameLayer__uset_tiledScene(this, GDTiledScene__sget_EMPTY());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    GDGameLayer__uset_grid(this, GDMutableGrid__sget_EMPTY());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    GDGameLayer__uset_renderView(this, GDRenderView__sget_EMPTY());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    GDGameLayer__uset_lightMap(this, GDLightMap__sget_NONE());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    GDGameLayer__uset_selector(this, GDLevelSelector__sget_NONE());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    GDGameLayer__uset_minimap(this, GDMinimap__sget_NONE());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    GDGameLayer__uset_chatBubble(this, GDChatBubble__sget_NONE());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    GDGameLayer__uset_viewZoom(this, jd(1.0));
    jr_tpop(jfm);
    GDGameLayer__uset_titleMenu(this, GDTitleMenu__sget_EMPTY());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    GDGameLayer__uset_upgradePicker(this, GDUpgradePicker__sget_EMPTY());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    GDGameLayer__uset_gamepadTester(this, GDGamepadTester__sget_NONE());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    GDGameLayer__uset_weaponHud(this, GDWeaponHud__sget_EMPTY());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    GDGameLayer__uset_characterSelector(this, GDCharacterSelector__sget_EMPTY());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    GDGameLayer__uset_questPanel(this, jgetf_EMPTY(GDQuestUI__sget_Panel()));
    jr_tpop(jfm);
    GDGameLayer__uset_gameOverDialog(this, GDGameOverDialog__sget_EMPTY());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    GDGameLayer__uset_dialogueBox(this, GDDialogueBox__sget_EMPTY());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    GDGameLayer__uset_transition(this, GDFlashTransition__sget_NONE());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    GDGameLayer__uset_dialog(this, GDSettingsDialog__sget_EMPTY());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    GDGameLayer__uset_shop(this, GDShopDialog__sget_EMPTY());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    GDGameLayer__uset_floatingLabel(this, jr_str(""));
    jr_tpop(jfm);
    GDGameLayer__uset_sceneLayerVisible(this, 1);
    jr_tpop(jfm);
    GDGameLayer__uset_scalableProcessor(this, ScalableBaseProcessor__s_getInstance_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    GDGameLayer__uset_moveProcessor(this, MoveProcessor__new_2(this, this));
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    GDGameLayer__uset_processor(this, GDGameLayer__uget_moveProcessor(this));
    jr_tpop(jfm);
    GDGameLayer__uset_velocityBehavior(this, DragVelocityBehavior__sget_instance());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    GDGameLayer__uset_textChangeListener(this, GDTextChangeListener__new_2(this, this));
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    GDGameLayer__uset_timedAnimation(this, (-1));
    jr_tpop(jfm);
    GDGameLayer__uset_textEntryValue(this, jr_str(""));
    jr_tpop(jfm);
    return 0;
}
GDGameLayer__m_clipToSprite_3 :: proc(this: i64, p_source: i64, p_anchorX: i64, p_anchorY: i64) -> i64 {
    l_source: i64 = jr_own(p_source); defer jr_ldrop(&l_source);
    l_anchorX: i64 = p_anchorX;
    l_anchorY: i64 = p_anchorY;
    jfm := jr_enter();
    jbody: {
        if jr_tv(jt(jb(l_source == this)), jfm) {
            { return 0; }
        }
        GDGameLayer__uset_spriteMask(this, l_source);
        jr_tpop(jfm);
        GDGameLayer__uset_maskAssignment(this, (jx(jgetf_assignment(l_source)) or_break jbody));
        jr_tpop(jfm);
        jsetf_maskSource(l_source, 1);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jsetf_maskAnchorX((jx(jgetf_gdObject(l_source)) or_break jbody), l_anchorX);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jsetf_maskAnchorY((jx(jgetf_gdObject(l_source)) or_break jbody), l_anchorY);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
    }
    return 0;
}
GDGameLayer__m_initPathDrawing_4 :: proc(this: i64, p_absolute: i64, p_fill: i64, p_outline: i64, p_thickness: i64) -> i64 {
    l_absolute: i64 = p_absolute;
    l_fill: i64 = p_fill;
    l_outline: i64 = p_outline;
    l_thickness: i64 = p_thickness;
    jfm := jr_enter();
        jm_initPathDrawing_5(this, l_absolute, l_fill, l_outline, l_thickness, 1);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
    return 0;
}
GDGameLayer__m_initPathDrawing_5 :: proc(this: i64, p_absolute: i64, p_fill: i64, p_outline: i64, p_thickness: i64, p_clearBetweenFrames: i64) -> i64 {
    l_absolute: i64 = p_absolute;
    l_fill: i64 = p_fill;
    l_outline: i64 = p_outline;
    l_thickness: i64 = p_thickness;
    l_clearBetweenFrames: i64 = p_clearBetweenFrames;
    jfm := jr_enter();
        l_drawing: i64 = jr_own(GDPrimitiveDrawing__new_0()); defer jr_ldrop(&l_drawing);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jsetf_clearBetweenFrames(l_drawing, l_clearBetweenFrames);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jsetf_absolute(l_drawing, l_absolute);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_color_2(l_drawing, 1, l_fill);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_color_2(l_drawing, 0, l_outline);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jsetf_outlineSize(l_drawing, l_thickness);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        GDGameLayer__uset_primitiveDrawing(this, l_drawing);
        jr_tpop(jfm);
    return 0;
}
GDGameLayer__m_initRectanglePath_7 :: proc(this: i64, p_width: i64, p_height: i64, p_horizontal: i64, p_vertical: i64, p_clockwise: i64, p_corner: i64, p_easing: i64) -> i64 {
    l_width: i64 = p_width;
    l_height: i64 = p_height;
    l_horizontal: i64 = p_horizontal;
    l_vertical: i64 = p_vertical;
    l_clockwise: i64 = p_clockwise;
    l_corner: i64 = p_corner;
    l_easing: i64 = p_easing;
    jfm := jr_enter();
    jbody: {
        GDGameLayer__uset_rectanglePath(this, (jx(GDRectanglePath__new_8(this, l_width, l_height, l_horizontal, l_vertical, l_clockwise, l_corner, l_easing)) or_break jbody));
        jr_tpop(jfm);
    }
    return 0;
}
GDGameLayer__s_rectangleCoordinate_2 :: proc(p_owners: i64, p_property: i64) -> i64 {
    if GDGameLayer__sinit != 1 { GDGameLayer__clinit(); if jexc != 0 { return 0; } }
    l_owners: i64 = p_owners;
    l_property: i64 = p_property;
    jfm := jr_enter();
    jbody: {
        if jr_tv(jt(jb((jx(jm_size_0(l_owners)) or_break jbody) == 0)), jfm) {
            { return 0; }
        }
        l_owner: i64 = jr_own(jm_get_1(l_owners, 0)); defer jr_ldrop(&l_owner);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        { return jr_tv(ji(Math__s_round_1(jm_value_1((jx(jgetf_rectanglePath(l_owner)) or_break jbody), l_property))), jfm); }
    }
    return 0;
}
GDGameLayer__m_initAbilityBar_10 :: proc(this: i64, p_atlas: i64, p_names: i64, p_width: i64, p_height: i64, p_x: i64, p_y: i64, p_size: i64, p_spacing: i64, p_vertical: i64, p_keys: i64) -> i64 {
    l_atlas: i64 = p_atlas;
    l_names: i64 = p_names;
    l_width: i64 = p_width;
    l_height: i64 = p_height;
    l_x: i64 = p_x;
    l_y: i64 = p_y;
    l_size: i64 = p_size;
    l_spacing: i64 = p_spacing;
    l_vertical: i64 = p_vertical;
    l_keys: i64 = p_keys;
    jfm := jr_enter();
    jbody: {
        GDGameLayer__uset_abilities(this, (jx(GDAbilityBar__new_10(l_atlas, l_names, l_width, l_height, l_x, l_y, l_size, l_spacing, l_vertical, l_keys)) or_break jbody));
        jr_tpop(jfm);
        jm_updateSize_2(GDGameLayer__uget_gdObject(this), l_width, l_height);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_setWidth_1(this, l_width);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_setHeight_1(this, l_height);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
    }
    return 0;
}
GDGameLayer__m_control_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
    jbody: {
        if jr_tv(jt(jb(GDGameLayer__uget_viewControl(this) == (jx(GDViewControl__sget_EMPTY()) or_break jbody))), jfm) {
            GDGameLayer__uset_viewControl(this, (jx(GDViewControl__new_0()) or_break jbody));
            jr_tpop(jfm);
        }
        { return jr_ret(GDGameLayer__uget_viewControl(this), jfm); }
    }
    return 0;
}
GDGameLayer__m_initField_4 :: proc(this: i64, p_width: i64, p_height: i64, p_cellWidth: i64, p_cellHeight: i64) -> i64 {
    l_width: i64 = p_width;
    l_height: i64 = p_height;
    l_cellWidth: i64 = p_cellWidth;
    l_cellHeight: i64 = p_cellHeight;
    jfm := jr_enter();
    jbody: {
        GDGameLayer__uset_field(this, (jx(GDMarchingField__new_4(l_width, l_height, l_cellWidth, l_cellHeight)) or_break jbody));
        jr_tpop(jfm);
    }
    return 0;
}
GDGameLayer__m_initResourceBar_2 :: proc(this: i64, p_maximum: i64, p_value: i64) -> i64 {
    l_maximum: i64 = p_maximum;
    l_value: i64 = p_value;
    jfm := jr_enter();
        GDGameLayer__uset_barMaximum(this, l_maximum);
        jr_tpop(jfm);
        jm_setBarValue_1(this, l_value);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
    return 0;
}
GDGameLayer__m_barValue_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
        { return jr_tv(GDGameLayer__uget_barValue(this), jfm); }
    return 0;
}
GDGameLayer__m_setBarValue_1 :: proc(this: i64, p_value: i64) -> i64 {
    l_value: i64 = p_value;
    jfm := jr_enter();
    jbody: {
        GDGameLayer__uset_barValue(this, jr_dmax(jd(0.0), jr_dmin(l_value, jl2d(GDGameLayer__uget_barMaximum(this)))));
        jr_tpop(jfm);
        l_frame: i64 = ji(Math__s_round_1(GDGameLayer__uget_barValue(this)));
        jr_tpop(jfm);
        if jr_tv(jt((jx(jm_setAnimationByIndex_1(GDGameLayer__uget_gdObject(this), l_frame)) or_break jbody)), jfm) {
            jm_resetAnimation_0(this);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
    }
    return 0;
}
GDGameLayer__m_score_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
        { return jr_tv(GDGameLayer__uget_score(this), jfm); }
    return 0;
}
GDGameLayer__m_setScore_1 :: proc(this: i64, p_value: i64) -> i64 {
    l_value: i64 = p_value;
    jfm := jr_enter();
    jbody: {
        GDGameLayer__uset_score(this, l_value);
        jr_tpop(jfm);
        jm_setText_1(GDGameLayer__uget_bitmapText(this), jr_concat(jr_str("@"), (((jx(jr_strOfLong(jr_d2l(l_value))) or_break jbody) if jt(jb(jf(l_value) == jf(jl2d(jr_d2l(l_value))))) else (jx(jr_strOfDouble(l_value)) or_break jbody)))));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
    }
    return 0;
}
GDGameLayer__m_initScore_6 :: proc(this: i64, p_asset: i64, p_metrics: i64, p_width: i64, p_height: i64, p_rgb: i64, p_value: i64) -> i64 {
    l_asset: i64 = p_asset;
    l_metrics: i64 = p_metrics;
    l_width: i64 = p_width;
    l_height: i64 = p_height;
    l_rgb: i64 = p_rgb;
    l_value: i64 = p_value;
    jfm := jr_enter();
        jm_initBitmapText_6(this, l_asset, l_metrics, jd(1.0), 0, 0xffffff, jr_str(""));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_colorGlyphs_2(GDGameLayer__uget_bitmapText(this), jr_str("0123456789-."), l_rgb);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_updateSize_2(GDGameLayer__uget_gdObject(this), l_width, l_height);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_setWidth_1(this, l_width);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_setHeight_1(this, l_height);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_setScore_1(this, l_value);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
    return 0;
}
GDGameLayer__m_initScrollView_5 :: proc(this: i64, p_asset: i64, p_width: i64, p_height: i64, p_track: i64, p_thumb: i64) -> i64 {
    l_asset: i64 = p_asset;
    l_width: i64 = p_width;
    l_height: i64 = p_height;
    l_track: i64 = p_track;
    l_thumb: i64 = p_thumb;
    jfm := jr_enter();
    jbody: {
        GDGameLayer__uset_scrollView(this, (jx(GDScrollView__new_5(l_asset, l_width, l_height, l_track, l_thumb)) or_break jbody));
        jr_tpop(jfm);
        jm_updateSize_2(GDGameLayer__uget_gdObject(this), l_width, l_height);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_setWidth_1(this, l_width);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_setHeight_1(this, l_height);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
    }
    return 0;
}
GDGameLayer__m_textStyle_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
    jbody: {
        if jr_tv(jt(jb(GDGameLayer__uget_styledText(this) == (jx(GDRichText__sget_NONE()) or_break jbody))), jfm) {
            GDGameLayer__uset_styledText(this, (jx(GDRichText__new_0()) or_break jbody));
            jr_tpop(jfm);
        }
        { return jr_ret(GDGameLayer__uget_styledText(this), jfm); }
    }
    return 0;
}
GDGameLayer__m_setTextGeometry_2 :: proc(this: i64, p_width: i64, p_height: i64) -> i64 {
    l_width: i64 = p_width;
    l_height: i64 = p_height;
    jfm := jr_enter();
        jm_updateSize_2(GDGameLayer__uget_gdObject(this), l_width, l_height);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_setWidth_1(this, l_width);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_setHeight_1(this, l_height);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
    return 0;
}
GDGameLayer__m_initBitmapText_6 :: proc(this: i64, p_image: i64, p_metrics: i64, p_scale: i64, p_wrap: i64, p_tint: i64, p_initial: i64) -> i64 {
    l_image: i64 = p_image;
    l_metrics: i64 = p_metrics;
    l_scale: i64 = p_scale;
    l_wrap: i64 = p_wrap;
    l_tint: i64 = p_tint;
    l_initial: i64 = p_initial;
    jfm := jr_enter();
    jbody: {
        if jr_tv(jt(jb(GDGameLayer__uget_bitmapText(this) == (jx(GDBitmapText__sget_EMPTY()) or_break jbody))), jfm) {
            GDGameLayer__uset_bitmapText(this, (jx(GDBitmapText__new_6(l_image, l_metrics, l_scale, l_wrap, l_tint, l_initial)) or_break jbody));
            jr_tpop(jfm);
        }
    }
    return 0;
}
GDGameLayer__m_reflect_4 :: proc(this: i64, p_source: i64, p_x: i64, p_y: i64, p_opacity: i64) -> i64 {
    l_source: i64 = p_source;
    l_x: i64 = p_x;
    l_y: i64 = p_y;
    l_opacity: i64 = p_opacity;
    jfm := jr_enter();
    jbody: {
        GDGameLayer__uset_mirrored(this, 1);
        jr_tpop(jfm);
        l_original: i64 = jr_own(jgetf_gdObject(l_source)); defer jr_ldrop(&l_original);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jsetf_zOrder(GDGameLayer__uget_gdObject(this), ji((jx(jgetf_zOrder(l_original)) or_break jbody) - 1));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_setPosition_3(this, l_x, l_y, (jx(jgetf_zOrder(GDGameLayer__uget_gdObject(this))) or_break jbody));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jsetf_opacity(GDGameLayer__uget_gdObject(this), jd2f(jl2d(jr_lmax(0, jr_lmin(255, l_opacity)))));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jsetf_scaleX(GDGameLayer__uget_gdObject(this), (jx(jgetf_scaleX(l_original)) or_break jbody));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if jr_tv(jt(jb(jgetf_animation(l_original) < (jx(jr_alen(GDGameLayer__uget_initIndexedAnimationInterfaceArrayP(this))) or_break jbody))), jfm) {
            jsetf_animation(GDGameLayer__uget_gdObject(this), (jx(jgetf_animation(l_original)) or_break jbody));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jm_setFrame_1(jr_aget(GDGameLayer__uget_initIndexedAnimationInterfaceArrayP(this), jgetf_animation(l_original)), (jx(jm_getFrame_0((jx(jr_aget(jgetf_initIndexedAnimationInterfaceArrayP(l_source), jgetf_animation(l_original))) or_break jbody))) or_break jbody));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
        jm_setAngle_2(GDGameLayer__uget_gdObject(this), jr_i16(ji(0 - (jx(jm_Angle_0(l_original)) or_break jbody))), this);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_updateGDObject_1(this, 0);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
    }
    return 0;
}
GDGameLayer__m_configureUnits_3 :: proc(this: i64, p_unitWidth: i64, p_width: i64, p_height: i64) -> i64 {
    l_unitWidth: i64 = p_unitWidth;
    l_width: i64 = p_width;
    l_height: i64 = p_height;
    jfm := jr_enter();
        if jr_tv(jt(jb(GDGameLayer__uget_unitWidth(this) == 0)), jfm) {
            GDGameLayer__uset_unitWidth(this, l_unitWidth);
            jr_tpop(jfm);
            GDGameLayer__uset_fullWidth(this, l_width);
            jr_tpop(jfm);
            jm_updateSize_2(GDGameLayer__uget_gdObject(this), l_width, l_height);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
    return 0;
}
GDGameLayer__m_setUnits_1 :: proc(this: i64, p_value: i64) -> i64 {
    l_value: i64 = p_value;
    jfm := jr_enter();
    jbody: {
        if jr_tv(jt(jb(GDGameLayer__uget_unitWidth(this) > 0)), jfm) {
            jm_updateSize_2(GDGameLayer__uget_gdObject(this), jr_d2i(jr_dmax(jd(0.0), jr_dmin(jl2d(GDGameLayer__uget_fullWidth(this)), jd(jf(l_value) * jf(jl2d(GDGameLayer__uget_unitWidth(this))))))), (jx(jgetf_height(GDGameLayer__uget_gdObject(this))) or_break jbody));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
    }
    return 0;
}
GDGameLayer__m_configurePanel_5 :: proc(this: i64, p_left: i64, p_top: i64, p_right: i64, p_bottom: i64, p_tiled: i64) -> i64 {
    l_left: i64 = p_left;
    l_top: i64 = p_top;
    l_right: i64 = p_right;
    l_bottom: i64 = p_bottom;
    l_tiled: i64 = p_tiled;
    jfm := jr_enter();
    jbody: {
        if jr_tv(jt(jb((jx(jr_alen(GDGameLayer__uget_panelMargins(this))) or_break jbody) == 0)), jfm) {
            GDGameLayer__uset_panelMargins(this, jr_arrayOf([]i64{l_left, l_top, l_right, l_bottom}));
            jr_tpop(jfm);
            GDGameLayer__uset_panelTiled(this, l_tiled);
            jr_tpop(jfm);
        }
    }
    return 0;
}
GDGameLayer__m_initGrid_7 :: proc(this: i64, p_image: i64, p_atlas: i64, p_columns: i64, p_rows: i64, p_size: i64, p_cells: i64, p_solid: i64) -> i64 {
    l_image: i64 = p_image;
    l_atlas: i64 = p_atlas;
    l_columns: i64 = p_columns;
    l_rows: i64 = p_rows;
    l_size: i64 = p_size;
    l_cells: i64 = p_cells;
    l_solid: i64 = p_solid;
    jfm := jr_enter();
    jbody: {
        GDGameLayer__uset_worldImage(this, jr_arrayOfR([]i64{(jx(GDWorldImage__new_1(l_image)) or_break jbody)}));
        jr_tpop(jfm);
        GDGameLayer__uset_grid(this, (jx(GDMutableGrid__new_7(this, l_atlas, l_columns, l_rows, l_size, l_cells, l_solid)) or_break jbody));
        jr_tpop(jfm);
    }
    return 0;
}
GDGameLayer__m_initTiledScene_6 :: proc(this: i64, p_image: i64, p_map: i64, p_mode: i64, p_index: i64, p_fps: i64, p_speed: i64) -> i64 {
    l_image: i64 = p_image;
    l_map: i64 = p_map;
    l_mode: i64 = p_mode;
    l_index: i64 = p_index;
    l_fps: i64 = p_fps;
    l_speed: i64 = p_speed;
    jfm := jr_enter();
    jbody: {
        GDGameLayer__uset_worldImage(this, jr_arrayOfR([]i64{(jx(GDWorldImage__new_1(l_image)) or_break jbody)}));
        jr_tpop(jfm);
        GDGameLayer__uset_tiledScene(this, (jx(GDTiledScene__new_5(l_map, l_mode, l_index, l_fps, l_speed)) or_break jbody));
        jr_tpop(jfm);
    }
    return 0;
}
GDGameLayer__m_pathBox_4 :: proc(this: i64, p_x1: i64, p_y1: i64, p_x2: i64, p_y2: i64) -> i64 {
    l_x1: i64 = p_x1;
    l_y1: i64 = p_y1;
    l_x2: i64 = p_x2;
    l_y2: i64 = p_y2;
    jfm := jr_enter();
        l_sx: i64 = jr_dabs(jgetf_scaleX(GDGameLayer__uget_gdObject(this)));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_sy: i64 = jr_dabs(jgetf_scaleY(GDGameLayer__uget_gdObject(this)));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        GDGameLayer__uset_pathLeft(this, jd(jf((jd(jf(jl2d(jr_lmin(l_x1, l_x2))) - jf(GDGameLayer__uget_pathOriginX(this))))) * jf(l_sx)));
        jr_tpop(jfm);
        GDGameLayer__uset_pathTop(this, jd(jf((jd(jf(jl2d(jr_lmin(l_y1, l_y2))) - jf(GDGameLayer__uget_pathOriginY(this))))) * jf(l_sy)));
        jr_tpop(jfm);
        GDGameLayer__uset_pathRight(this, jd(jf((jd(jf(jl2d(jr_lmax(l_x1, l_x2))) - jf(GDGameLayer__uget_pathOriginX(this))))) * jf(l_sx)));
        jr_tpop(jfm);
        GDGameLayer__uset_pathBottom(this, jd(jf((jd(jf(jl2d(jr_lmax(l_y1, l_y2))) - jf(GDGameLayer__uget_pathOriginY(this))))) * jf(l_sy)));
        jr_tpop(jfm);
        GDGameLayer__uset_hasPathBox(this, 1);
        jr_tpop(jfm);
    return 0;
}
GDGameLayer__m_hasPathBox_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
        { return jr_tv(jb(jt(GDGameLayer__uget_hasPathBox(this)) && jt(jb(jm_Angle_0(GDGameLayer__uget_gdObject(this)) == 0))), jfm); }
    return 0;
}
GDGameLayer__m_pathContact_1 :: proc(this: i64, p_other: i64) -> i64 {
    l_other: i64 = p_other;
    jfm := jr_enter();
    jbody: {
        { return jr_tv(jb(jt(jb(jt(jb(jt(jb(jf(jd(jf((jx(jl2d(jm_getXP_0(this))) or_break jbody)) + jf(GDGameLayer__uget_pathRight(this)))) >= jf(jd(jf(jl2d(jm_getXP_0(l_other))) + jf((jx(jgetf_pathLeft(l_other)) or_break jbody)))))) && jt(jb(jf(jd(jf(jl2d(jm_getXP_0(l_other))) + jf((jx(jgetf_pathRight(l_other)) or_break jbody)))) >= jf(jd(jf((jx(jl2d(jm_getXP_0(this))) or_break jbody)) + jf(GDGameLayer__uget_pathLeft(this)))))))) && jt(jb(jf(jd(jf((jx(jl2d(jm_getYP_0(this))) or_break jbody)) + jf(GDGameLayer__uget_pathBottom(this)))) >= jf(jd(jf(jl2d(jm_getYP_0(l_other))) + jf((jx(jgetf_pathTop(l_other)) or_break jbody)))))))) && jt(jb(jf(jd(jf(jl2d(jm_getYP_0(l_other))) + jf((jx(jgetf_pathBottom(l_other)) or_break jbody)))) >= jf(jd(jf(jl2d(jm_getYP_0(this))) + jf(GDGameLayer__uget_pathTop(this))))))), jfm); }
    }
    return 0;
}
GDGameLayer__m_hasPathOrigin_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
        { return jr_tv(jb(jt(GDGameLayer__uget_pathFrame(this)) && jt((jb(jt(jb(jf(GDGameLayer__uget_pathOriginX(this)) != jf(jd(0.0)))) || jt(jb(jf(GDGameLayer__uget_pathOriginY(this)) != jf(jd(0.0)))))))), jfm); }
    return 0;
}
GDGameLayer__m_spriteOriginX_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
        { return jr_tv(ji(Math__s_round_1(jd(jf(GDGameLayer__uget_pathOriginX(this)) * jf(jr_dabs(jgetf_scaleX(GDGameLayer__uget_gdObject(this))))))), jfm); }
    return 0;
}
GDGameLayer__m_spriteOriginY_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
        { return jr_tv(ji(Math__s_round_1(jd(jf(GDGameLayer__uget_pathOriginY(this)) * jf(jr_dabs(jgetf_scaleY(GDGameLayer__uget_gdObject(this))))))), jfm); }
    return 0;
}
GDGameLayer__m_pathContains_2 :: proc(this: i64, p_x: i64, p_y: i64) -> i64 {
    l_x: i64 = p_x;
    l_y: i64 = p_y;
    jfm := jr_enter();
        l_sx: i64 = jr_dabs(jgetf_scaleX(GDGameLayer__uget_gdObject(this)));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_sy: i64 = jr_dabs(jgetf_scaleY(GDGameLayer__uget_gdObject(this)));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_dx: i64 = jd(jf(jl2d(ji(l_x - jm_getXP_0(this)))) + jf(jd(jf(GDGameLayer__uget_pathOriginX(this)) * jf(l_sx))));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_dy: i64 = jd(jf(jl2d(ji(l_y - jm_getYP_0(this)))) + jf(jd(jf(GDGameLayer__uget_pathOriginY(this)) * jf(l_sy))));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        { return jr_tv(jb(jt(jb(jt(jb(jt(jb(jf(l_dx) >= jf(jd(0.0)))) && jt(jb(jf(l_dx) < jf(jd(jf(jl2d(jgetf_width(GDGameLayer__uget_gdObject(this)))) * jf(l_sx))))))) && jt(jb(jf(l_dy) >= jf(jd(0.0)))))) && jt(jb(jf(l_dy) < jf(jd(jf(jl2d(jgetf_height(GDGameLayer__uget_gdObject(this)))) * jf(l_sy)))))), jfm); }
    return 0;
}
GDGameLayer__m_pathFrame_3 :: proc(this: i64, p_frame: i64, p_originX: i64, p_originY: i64) -> i64 {
    l_frame: i64 = p_frame;
    l_originX: i64 = p_originX;
    l_originY: i64 = p_originY;
    jfm := jr_enter();
        GDGameLayer__uset_hasPathBox(this, 0);
        jr_tpop(jfm);
        GDGameLayer__uset_worldImage(this, l_frame);
        jr_tpop(jfm);
        GDGameLayer__uset_pathFrame(this, 1);
        jr_tpop(jfm);
        GDGameLayer__uset_pathOriginX(this, l_originX);
        jr_tpop(jfm);
        GDGameLayer__uset_pathOriginY(this, l_originY);
        jr_tpop(jfm);
    return 0;
}
GDGameLayer__m_setSliderAngle_1 :: proc(this: i64, p_angle: i64) -> i64 {
    l_angle: i64 = p_angle;
    jfm := jr_enter();
    jbody: {
        GDGameLayer__uset_sliderAngle(this, (l_angle if jt((jx(jm_supportsSliderRotation_0((jx(GDCameraProjection__s_getInstance_0()) or_break jbody))) or_break jbody)) else 0));
        jr_tpop(jfm);
    }
    return 0;
}
GDGameLayer__m_sliderCoordinate_3 :: proc(this: i64, p_x: i64, p_y: i64, p_horizontal: i64) -> i64 {
    l_x: i64 = p_x;
    l_y: i64 = p_y;
    l_horizontal: i64 = p_horizontal;
    jfm := jr_enter();
    jbody: {
        if jr_tv(jt(jb(GDGameLayer__uget_sliderAngle(this) == 0)), jfm) {
            { return jr_tv((l_x if jt(l_horizontal) else l_y), jfm); }
        }
        l_centerX: i64 = jd(jf(jl2d((ji((jx(jm_getXP_0(this)) or_break jbody) + jm_getX2_0(this))))) * jf(jd(0.5)));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_centerY: i64 = jd(jf(jl2d((ji((jx(jm_getYP_0(this)) or_break jbody) + jm_getY2_0(this))))) * jf(jd(0.5)));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_angle: i64 = Math__s_toRadians_1(jl2d(GDGameLayer__uget_sliderAngle(this)));
        jr_tpop(jfm);
        l_dx: i64 = jd(jf(jl2d(l_x)) - jf(l_centerX));
        jr_tpop(jfm);
        l_dy: i64 = jd(jf(jl2d(l_y)) - jf(l_centerY));
        jr_tpop(jfm);
        { return jr_tv(ji(Math__s_round_1((jd(jf(jd(jf(l_centerX) + jf(jd(jf(l_dx) * jf(Math__s_cos_1(l_angle)))))) + jf(jd(jf(l_dy) * jf(Math__s_sin_1(l_angle))))) if jt(l_horizontal) else jd(jf(jd(jf(l_centerY) - jf(jd(jf(l_dx) * jf(Math__s_sin_1(l_angle)))))) + jf(jd(jf(l_dy) * jf(Math__s_cos_1(l_angle)))))))), jfm); }
    }
    return 0;
}
GDGameLayer__m_initSelector_5 :: proc(this: i64, p_resource: i64, p_total: i64, p_unlocked: i64, p_showStars: i64, p_positions: i64) -> i64 {
    l_resource: i64 = p_resource;
    l_total: i64 = p_total;
    l_unlocked: i64 = p_unlocked;
    l_showStars: i64 = p_showStars;
    l_positions: i64 = p_positions;
    jfm := jr_enter();
    jbody: {
        if jr_tv(jt(jb(GDGameLayer__uget_selector(this) == (jx(GDLevelSelector__sget_NONE()) or_break jbody))), jfm) {
            GDGameLayer__uset_selector(this, (jx(GDLevelSelector__new_5(l_resource, l_total, l_unlocked, l_showStars, l_positions)) or_break jbody));
            jr_tpop(jfm);
        }
    }
    return 0;
}
GDGameLayer__m_beginMap_13 :: proc(this: i64, p_follow: i64, p_round: i64, p_rotate: i64, p_padding: i64, p_range: i64, p_speed: i64, p_left: i64, p_top: i64, p_areaWidth: i64, p_areaHeight: i64, p_shiftX: i64, p_shiftY: i64, p_elapsed: i64) -> i64 {
    l_follow: i64 = p_follow;
    l_round: i64 = p_round;
    l_rotate: i64 = p_rotate;
    l_padding: i64 = p_padding;
    l_range: i64 = p_range;
    l_speed: i64 = p_speed;
    l_left: i64 = p_left;
    l_top: i64 = p_top;
    l_areaWidth: i64 = p_areaWidth;
    l_areaHeight: i64 = p_areaHeight;
    l_shiftX: i64 = p_shiftX;
    l_shiftY: i64 = p_shiftY;
    l_elapsed: i64 = p_elapsed;
    jfm := jr_enter();
    jbody: {
        if jr_tv(jt(jb(GDGameLayer__uget_minimap(this) == (jx(GDMinimap__sget_NONE()) or_break jbody))), jfm) {
            GDGameLayer__uset_minimap(this, (jx(GDMinimap__new_0()) or_break jbody));
            jr_tpop(jfm);
        }
        jm_begin_14(GDGameLayer__uget_minimap(this), this, l_follow, l_round, l_rotate, l_padding, l_range, l_speed, l_left, l_top, l_areaWidth, l_areaHeight, l_shiftX, l_shiftY, l_elapsed);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
    }
    return 0;
}
GDGameLayer__m_configureCharacterSelector_3 :: proc(this: i64, p_labels: i64, p_bounds: i64, p_animations: i64) -> i64 {
    l_labels: i64 = p_labels;
    l_bounds: i64 = p_bounds;
    l_animations: i64 = p_animations;
    jfm := jr_enter();
    jbody: {
        jm_updateSize_2(GDGameLayer__uget_gdObject(this), jr_aget(l_bounds, 0), (jx(jr_aget(l_bounds, 1)) or_break jbody));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_updateSize_0(this);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        GDGameLayer__uset_characterSelector(this, (jx(GDCharacterSelector__new_3(l_labels, l_bounds, l_animations)) or_break jbody));
        jr_tpop(jfm);
    }
    return 0;
}
GDGameLayer__m_configureWeaponHud_3 :: proc(this: i64, p_width: i64, p_height: i64, p_hotkeys: i64) -> i64 {
    l_width: i64 = p_width;
    l_height: i64 = p_height;
    l_hotkeys: i64 = p_hotkeys;
    jfm := jr_enter();
    jbody: {
        jsetf_width(GDGameLayer__uget_gdObject(this), l_width);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jsetf_height(GDGameLayer__uget_gdObject(this), l_height);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        GDGameLayer__uset_weaponHud(this, (jx(GDWeaponHud__new_3(l_width, l_height, l_hotkeys)) or_break jbody));
        jr_tpop(jfm);
    }
    return 0;
}
GDGameLayer__m_configureUpgradePicker_8 :: proc(this: i64, p_title: i64, p_subtitle: i64, p_rerollText: i64, p_rerolls: i64, p_spacing: i64, p_pause: i64, p_darken: i64, p_escape: i64) -> i64 {
    l_title: i64 = p_title;
    l_subtitle: i64 = p_subtitle;
    l_rerollText: i64 = p_rerollText;
    l_rerolls: i64 = p_rerolls;
    l_spacing: i64 = p_spacing;
    l_pause: i64 = p_pause;
    l_darken: i64 = p_darken;
    l_escape: i64 = p_escape;
    jfm := jr_enter();
    jbody: {
        GDGameLayer__uset_upgradePicker(this, (jx(GDUpgradePicker__new_8(l_title, l_subtitle, l_rerollText, l_rerolls, l_spacing, l_pause, l_darken, l_escape)) or_break jbody));
        jr_tpop(jfm);
    }
    return 0;
}
GDGameLayer__m_configureCenteredText_2 :: proc(this: i64, p_width: i64, p_height: i64) -> i64 {
    l_width: i64 = p_width;
    l_height: i64 = p_height;
    jfm := jr_enter();
        GDGameLayer__uset_centeredTextBox(this, 1);
        jr_tpop(jfm);
        jsetf_width(GDGameLayer__uget_gdObject(this), l_width);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jsetf_height(GDGameLayer__uget_gdObject(this), l_height);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_updateSize_0(this);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
    return 0;
}
GDGameLayer__m_hitTop_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
        { return jr_tv(ji(jm_getYP_0(this) - ((jidiv(jgetf_height(GDGameLayer__uget_gdObject(this)), 2) if jt(GDGameLayer__uget_centeredTextBox(this)) else 0))), jfm); }
    return 0;
}
GDGameLayer__m_hitBottom_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
        { return jr_tv(ji(jm_getY2_0(this) - ((jidiv(jgetf_height(GDGameLayer__uget_gdObject(this)), 2) if jt(GDGameLayer__uget_centeredTextBox(this)) else 0))), jfm); }
    return 0;
}
GDGameLayer__m_configureTextBackdrop_1 :: proc(this: i64, p_resource: i64) -> i64 {
    l_resource: i64 = p_resource;
    jfm := jr_enter();
    jbody: {
        jm_textBackdrop_2((jx(GDCameraProjection__s_getInstance_0()) or_break jbody), this, l_resource);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
    }
    return 0;
}
GDGameLayer__init_16 :: proc(this: i64, p_primitiveDrawing: i64, p_gameLayerList: i64, p_gameLayerDestroyedList: i64, p_behaviorList: i64, p_velocityInterface: i64, p_remoteInfo: i64, p_groupInterface: i64, p_gdName: i64, p_animationInterfaceFactoryInterfaceArray: i64, p_proceduralAnimationInterfaceFactoryInterfaceArray: i64, p_layerInfo: i64, p_rectangleArrayOfArrays: i64, p_viewPosition: i64, p_gdObject: i64, p_animationBehavior: i64, p_rotationAdjustment: i64) -> i64 {
    l_primitiveDrawing: i64 = p_primitiveDrawing;
    l_gameLayerList: i64 = p_gameLayerList;
    l_gameLayerDestroyedList: i64 = p_gameLayerDestroyedList;
    l_behaviorList: i64 = p_behaviorList;
    l_velocityInterface: i64 = p_velocityInterface;
    l_remoteInfo: i64 = p_remoteInfo;
    l_groupInterface: i64 = p_groupInterface;
    l_gdName: i64 = p_gdName;
    l_animationInterfaceFactoryInterfaceArray: i64 = p_animationInterfaceFactoryInterfaceArray;
    l_proceduralAnimationInterfaceFactoryInterfaceArray: i64 = p_proceduralAnimationInterfaceFactoryInterfaceArray;
    l_layerInfo: i64 = p_layerInfo;
    l_rectangleArrayOfArrays: i64 = p_rectangleArrayOfArrays;
    l_viewPosition: i64 = p_viewPosition;
    l_gdObject: i64 = p_gdObject;
    l_animationBehavior: i64 = p_animationBehavior;
    l_rotationAdjustment: i64 = p_rotationAdjustment;
    jfm := jr_enter();
    jbody: {
        MultiPlayerGameLayer__init_5(this, l_remoteInfo, l_groupInterface, l_gdName, l_layerInfo, l_viewPosition);
        if jexc != 0 { return 0; }
        GDGameLayer__initFields(this);
        if jexc != 0 { return 0; }
        jr_tpop(jfm);
        GDGameLayer__uset_primitiveDrawing(this, l_primitiveDrawing);
        jr_tpop(jfm);
        GDGameLayer__uset_gameLayerList(this, l_gameLayerList);
        jr_tpop(jfm);
        GDGameLayer__uset_gameLayerDestroyedList(this, l_gameLayerDestroyedList);
        jr_tpop(jfm);
        GDGameLayer__uset_behaviorList(this, l_behaviorList);
        jr_tpop(jfm);
        GDGameLayer__uset_gdObject(this, l_gdObject);
        jr_tpop(jfm);
        GDGameLayer__uset_animationPaused(this, 0);
        jr_tpop(jfm);
        GDGameLayer__uset_projectWidth(this, 0);
        jr_tpop(jfm);
        GDGameLayer__uset_velocityInterface(this, l_velocityInterface);
        jr_tpop(jfm);
        jm_initPositionXYZ_3(this, jgetf_xP(GDGameLayer__uget_gdObject(this)), jgetf_yP(GDGameLayer__uget_gdObject(this)), (jx(jgetf_zOrder(GDGameLayer__uget_gdObject(this))) or_break jbody));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_initPosition_0(this);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        GDGameLayer__uset_worldImage(this, (jx(jgetf_sharedFrame(l_gdObject)) or_break jbody));
        jr_tpop(jfm);
        l_factories: i64 = jr_own((l_animationInterfaceFactoryInterfaceArray if jt(jb(jr_alen(GDGameLayer__uget_worldImage(this)) == 0)) else GDGameLayer__sget_SHARED_FRAME_FACTORY())); defer jr_ldrop(&l_factories);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_size: i64 = jr_alen(l_factories);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_spriteProjection: i64 = jr_own(GDCameraProjection__s_getInstance_0()); defer jr_ldrop(&l_spriteProjection);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_rasterLimit: i64 = (GDGameLayer__sget_MAX_ANDROID_SPRITE_EDGE() if jt(AndroidUtil__s_isAndroid_0()) else Integer__sget_MAX_VALUE());
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_targetWidth: i64 = jm_Width_1(GDGameLayer__uget_gdObject(this), (jx(NullGraphics__sget_NULL_GRAPHICS()) or_break jbody));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_targetHeight: i64 = jm_Height_1(GDGameLayer__uget_gdObject(this), (jx(NullGraphics__sget_NULL_GRAPHICS()) or_break jbody));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_longestSide: i64 = jr_lmax(l_targetWidth, l_targetHeight);
        jr_tpop(jfm);
        if jr_tv(jt(jb(jt(jb(jt(jb(l_longestSide > l_rasterLimit)) && jt(jb(l_targetWidth > 0)))) && jt(jb(l_targetHeight > 0)))), jfm) {
            GDGameLayer__uset_spriteRasterWidth(this, jr_lmax(1, ji(((jx(jldiv(jlmul(l_targetWidth, l_rasterLimit), l_longestSide)) or_break jbody)))));
            jr_tpop(jfm);
            GDGameLayer__uset_spriteRasterHeight(this, jr_lmax(1, ji(((jx(jldiv(jlmul(l_targetHeight, l_rasterLimit), l_longestSide)) or_break jbody)))));
            jr_tpop(jfm);
        } else {
            GDGameLayer__uset_spriteRasterWidth(this, 0);
            jr_tpop(jfm);
            GDGameLayer__uset_spriteRasterHeight(this, 0);
            jr_tpop(jfm);
        }
        if true {
            l_index: i64 = 0; jr_tpop(jfm);
            jfirst_1 := true;
            for {
                if !jfirst_1 {
                    l_index = ji(l_index + 1); jr_tpop(jfm);
                }
                jfirst_1 = false;
                if !jr_tv(jt(jb(l_index < l_size)), jfm) { break; }
            l_animationName: i64 = jr_own(jm_getAnimationFromIndex_1(GDGameLayer__uget_gdObject(this), l_index)); defer jr_ldrop(&l_animationName);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            l_scaleProperties: i64 = jr_own(ScaleProperties__new_0()); defer jr_ldrop(&l_scaleProperties);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jsetf_scaleX(l_scaleProperties, jd2f(jd(jf(jgetf_initScaleX(GDGameLayer__uget_gdObject(this))) * jf((jx(jgetf_customScale(GDGameLayer__uget_gdObject(this))) or_break jbody)))));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jsetf_scaleY(l_scaleProperties, jd2f(jd(jf(jgetf_initScaleY(GDGameLayer__uget_gdObject(this))) * jf((jx(jgetf_customScale(GDGameLayer__uget_gdObject(this))) or_break jbody)))));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jsetf_scaleWidth(l_scaleProperties, (GDGameLayer__uget_spriteRasterWidth(this) if jt(jb(GDGameLayer__uget_spriteRasterWidth(this) > 0)) else l_targetWidth));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jsetf_scaleHeight(l_scaleProperties, (GDGameLayer__uget_spriteRasterHeight(this) if jt(jb(GDGameLayer__uget_spriteRasterHeight(this) > 0)) else l_targetHeight));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            if jr_tv(jt(jb(jt(jb(jt(jb(GDGameLayer__uget_spriteRasterWidth(this) == 0)) && jt(jb(l_animationName != (jx(jgetf_EMPTY_STRING(StringUtil__s_getInstance_0())) or_break jbody))))) && jt(jb((jx(jm_indexOf_1(l_animationName, GDGameLayer__sget_HACK_ANIMATION_NAME())) or_break jbody) >= 0)))), jfm) {
                jsetf_shouldScale(l_scaleProperties, 1);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
            }
            if jr_tv(jt(jnot((jb(jisa(jclass((jx(jr_aget(l_factories, l_index)) or_break jbody)), jcid_CustomTextBoxIndexedAnimationFactory))))), jfm) {
                jm_setInitialScale_1((jx(jr_aget(l_factories, l_index)) or_break jbody), l_scaleProperties);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
            }
            }
        }
        GDGameLayer__uset_initIndexedAnimationInterfaceArrayP(this, (jx(jm_init_2(l_animationBehavior, GDGameLayer__uget_gdObject(this), l_factories)) or_break jbody));
        jr_tpop(jfm);
        if true {
            jiterable_2 := jr_own(GDGameLayer__uget_initIndexedAnimationInterfaceArrayP(this)); defer jr_ldrop(&jiterable_2); jr_tpop(jfm);
            jindex_2: i64 = 0;
            for jindex_2 < jr_alen(jiterable_2) {
                l_animation: i64 = jr_own(jr_aget(jiterable_2, jindex_2)); defer jr_ldrop(&l_animation); jr_tpop(jfm);
                jindex_2 += 1;
            jm_prepareSprite_1(l_spriteProjection, l_animation);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            }
        }
        if jexc != 0 { return 0; }
        jm_setIndexedAnimationInterfaceArray_1(this, GDGameLayer__uget_initIndexedAnimationInterfaceArrayP(this));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if jr_tv(jt(jb(jt(jb((jx(jm_getSize_0((jx(jr_aget(GDGameLayer__uget_initIndexedAnimationInterfaceArrayP(this), 0)) or_break jbody))) or_break jbody) >= 90)) && jt(l_rotationAdjustment))), jfm) {
            GDGameLayer__uset_resetAnimationBehavior(this, (jx(ResetRotationAnimationBehavior__s_getInstance_0()) or_break jbody));
            jr_tpop(jfm);
        } else {
            GDGameLayer__uset_resetAnimationBehavior(this, (jx(ResetAnimationBehavior__s_getInstance_0()) or_break jbody));
            jr_tpop(jfm);
        }
        jm_add_1(l_animationBehavior, this);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_dimensionalBehavior: i64 = 0; defer jr_ldrop(&l_dimensionalBehavior);
        if jr_tv(jt(jb(jt(jb((jx(jr_alen(GDGameLayer__uget_initIndexedAnimationInterfaceArrayP(this))) or_break jbody) > 0)) && jt((jx(jm_isThreed_0((jx(jr_aget(GDGameLayer__uget_initIndexedAnimationInterfaceArrayP(this), 0)) or_break jbody))) or_break jbody)))), jfm) {
            jr_lset(&l_dimensionalBehavior, GDThreedBehavior__new_2(l_animationBehavior, GDGameLayer__uget_initIndexedAnimationInterfaceArrayP(this)));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        } else {
            jr_lset(&l_dimensionalBehavior, GDTwodBehavior__new_1(l_animationBehavior));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
        GDGameLayer__uset_dimensionalBehavior(this, l_dimensionalBehavior);
        jr_tpop(jfm);
        GDGameLayer__uset_combatBaseBehaviorP(this, (jx(CombatBaseBehavior__new_2((jx(DamageableBaseBehavior__s_getInstance_0()) or_break jbody), (jx(GDDestroyableSimpleBehavior__new_1(this)) or_break jbody))) or_break jbody));
        jr_tpop(jfm);
        jm_reset_2(GDGameLayer__uget_dimensionalBehavior(this), this, l_gdObject);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        GDGameLayer__uset_rectangleArrayOfArrays(this, l_rectangleArrayOfArrays);
        jr_tpop(jfm);
    }
    return 0;
}
GDGameLayer__new_16 :: proc(p_primitiveDrawing: i64, p_gameLayerList: i64, p_gameLayerDestroyedList: i64, p_behaviorList: i64, p_velocityInterface: i64, p_remoteInfo: i64, p_groupInterface: i64, p_gdName: i64, p_animationInterfaceFactoryInterfaceArray: i64, p_proceduralAnimationInterfaceFactoryInterfaceArray: i64, p_layerInfo: i64, p_rectangleArrayOfArrays: i64, p_viewPosition: i64, p_gdObject: i64, p_animationBehavior: i64, p_rotationAdjustment: i64) -> i64 {
    if GDGameLayer__sinit != 1 { GDGameLayer__clinit(); if jexc != 0 { return 0; } }
    this := jnew(jcid_GDGameLayer, jsize_GDGameLayer);
    GDGameLayer__init_16(this, p_primitiveDrawing, p_gameLayerList, p_gameLayerDestroyedList, p_behaviorList, p_velocityInterface, p_remoteInfo, p_groupInterface, p_gdName, p_animationInterfaceFactoryInterfaceArray, p_proceduralAnimationInterfaceFactoryInterfaceArray, p_layerInfo, p_rectangleArrayOfArrays, p_viewPosition, p_gdObject, p_animationBehavior, p_rotationAdjustment);
    if jexc != 0 { return 0; }
    return this;
}
GDGameLayer__m_hasCollisionMask_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
    jbody: {
        if jr_tv(jt(jb(jt(jb(jt(jb(GDGameLayer__uget_rectangleArrayOfArrays(this) != 0)) && jt(jb((jx(jr_alen(GDGameLayer__uget_rectangleArrayOfArrays(this))) or_break jbody) > 0)))) && jt(jb((jx(jr_alen(jr_aget(GDGameLayer__uget_rectangleArrayOfArrays(this), 0))) or_break jbody) > 0)))), jfm) {
            { return 1; }
        } else {
            { return 0; }
        }
    }
    return 0;
}
GDGameLayer__m_setGDObject_1 :: proc(this: i64, p_gdObject: i64) -> i64 {
    l_gdObject: i64 = jr_own(p_gdObject); defer jr_ldrop(&l_gdObject);
    jfm := jr_enter();
    jbody: {
        GDGameLayer__uset_assignment(this, ji(GDGameLayer__uget_assignment(this) + 1));
        jr_tpop(jfm);
        GDGameLayer__uset_gamepadTester(this, (jx(GDGamepadTester__sget_NONE()) or_break jbody));
        jr_tpop(jfm);
        GDGameLayer__uset_strokeSurface(this, (jx(GDStrokeSurface__sget_EMPTY()) or_break jbody));
        jr_tpop(jfm);
        if jr_tv(jt(jb(GDGameLayer__uget_skeleton(this) != (jx(GDSkeletalSprite__sget_EMPTY()) or_break jbody))), jfm) {
            GDGameLayer__uset_skeleton(this, (jx(GDSkeletalSprite__sget_EMPTY()) or_break jbody));
            jr_tpop(jfm);
            GDGameLayer__uset_worldImage(this, GDGameLayer__sget_NO_WORLD_IMAGE());
            jr_tpop(jfm);
        }
        GDGameLayer__uset_spriteMask(this, this);
        jr_tpop(jfm);
        GDGameLayer__uset_maskSource(this, 0);
        jr_tpop(jfm);
        l_size: i64 = jr_alen(GDGameLayer__uget_initIndexedAnimationInterfaceArrayP(this));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if true {
            l_index: i64 = 0; jr_tpop(jfm);
            jfirst_3 := true;
            for {
                if !jfirst_3 {
                    l_index = ji(l_index + 1); jr_tpop(jfm);
                }
                jfirst_3 = false;
                if !jr_tv(jt(jb(l_index < l_size)), jfm) { break; }
            jm_resetFrameTime_1(this, (jx(jr_aget(GDGameLayer__uget_initIndexedAnimationInterfaceArrayP(this), l_index)) or_break jbody));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jm_setFrame_1((jx(jr_aget(GDGameLayer__uget_initIndexedAnimationInterfaceArrayP(this), l_index)) or_break jbody), (jx(jm_getFrameForAngle_2(GDGameLayer__uget_frameUtil(this), jr_i16(0), 1)) or_break jbody));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            }
        }
        jsetf_angleP(l_gdObject, (jx(jgetf_angleP(GDGameLayer__uget_gdObject(this))) or_break jbody));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_setAnimationArray_1((jx(jm_getAnimationBehavior_0(GDGameLayer__uget_dimensionalBehavior(this))) or_break jbody), GDGameLayer__uget_initIndexedAnimationInterfaceArrayP(this));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_setIndexedAnimationInterfaceArray_1(this, GDGameLayer__uget_initIndexedAnimationInterfaceArrayP(this));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_reset_2(GDGameLayer__uget_dimensionalBehavior(this), this, l_gdObject);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        GDGameLayer__uset_gdObject(this, l_gdObject);
        jr_tpop(jfm);
        GDGameLayer__uset_animationPaused(this, 0);
        jr_tpop(jfm);
        GDGameLayer__uset_projectWidth(this, 0);
        jr_tpop(jfm);
        GDGameLayer__uset_recolorizer(this, (jx(GDRecolorizer__sget_EMPTY()) or_break jbody));
        jr_tpop(jfm);
        GDGameLayer__uset_mirrored(this, 0);
        jr_tpop(jfm);
        GDGameLayer__uset_emitters(this, GDGameLayer__sget_NO_EMITTERS());
        jr_tpop(jfm);
        jm_initPositionXYZ_3(this, jgetf_xP(GDGameLayer__uget_gdObject(this)), jgetf_yP(GDGameLayer__uget_gdObject(this)), (jx(jgetf_zOrder(GDGameLayer__uget_gdObject(this))) or_break jbody));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_initPosition_0(this);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_setDestroyed_1(this, 0);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
    }
    return 0;
}
GDGameLayer__m_set_1 :: proc(this: i64, p_gl: i64) -> i64 {
    l_gl: i64 = p_gl;
    jfm := jr_enter();
        l_size: i64 = jr_alen(GDGameLayer__uget_initIndexedAnimationInterfaceArrayP(this));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_openGLSurfaceChangedInterface: i64 = 0; defer jr_ldrop(&l_openGLSurfaceChangedInterface);
        if true {
            l_index: i64 = 0; jr_tpop(jfm);
            jfirst_4 := true;
            for {
                if !jfirst_4 {
                    l_index = ji(l_index + 1); jr_tpop(jfm);
                }
                jfirst_4 = false;
                if !jr_tv(jt(jb(l_index < l_size)), jfm) { break; }
            jr_lset(&l_openGLSurfaceChangedInterface, jr_aget(GDGameLayer__uget_initIndexedAnimationInterfaceArrayP(this), l_index));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jm_set_1(l_openGLSurfaceChangedInterface, l_gl);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            }
        }
    return 0;
}
GDGameLayer__m_getVelocityProperties_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
        { return jr_ret(GDGameLayer__uget_velocityInterface(this), jfm); }
    return 0;
}
GDGameLayer__m_setRotation_1 :: proc(this: i64, p_angleAdjustment: i64) -> i64 {
    l_angleAdjustment: i64 = p_angleAdjustment;
    jfm := jr_enter();
    jbody: {
        jm_setRotation_2((jx(jm_getAnimationBehavior_0(GDGameLayer__uget_dimensionalBehavior(this))) or_break jbody), this, l_angleAdjustment);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
    }
    return 0;
}
GDGameLayer__m_getInitIndexedAnimationInterfaceArray_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
        { return jr_ret(GDGameLayer__uget_initIndexedAnimationInterfaceArrayP(this), jfm); }
    return 0;
}
GDGameLayer__m_setIndexedAnimationInterfaceArray_1 :: proc(this: i64, p_animationInterface: i64) -> i64 {
    l_animationInterface: i64 = p_animationInterface;
    jfm := jr_enter();
        GDGameLayer__uset_indexedAnimationInterfaceArrayP(this, l_animationInterface);
        jr_tpop(jfm);
    return 0;
}
GDGameLayer__m_getIndexedAnimationInterfaceArray_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
        { return jr_ret(GDGameLayer__uget_indexedAnimationInterfaceArrayP(this), jfm); }
    return 0;
}
GDGameLayer__m_getIndexedAnimationInterface_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
        { return jr_ret(jr_aget(GDGameLayer__uget_indexedAnimationInterfaceArrayP(this), jgetf_animation(GDGameLayer__uget_gdObject(this))), jfm); }
    return 0;
}
GDGameLayer__m_getCombatBaseBehavior_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
        { return jr_ret(GDGameLayer__uget_combatBaseBehaviorP(this), jfm); }
    return 0;
}
GDGameLayer__m_damage_2 :: proc(this: i64, p_damage: i64, p_damageType: i64) -> i64 {
    l_damage: i64 = p_damage;
    l_damageType: i64 = p_damageType;
    jfm := jr_enter();
    jbody: {
        jm_damage_2((jx(jm_getDamageableBaseBehavior_0(GDGameLayer__uget_combatBaseBehaviorP(this))) or_break jbody), l_damage, l_damageType);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
    }
    return 0;
}
GDGameLayer__m_getDamage_1 :: proc(this: i64, p_damageType: i64) -> i64 {
    l_damageType: i64 = p_damageType;
    jfm := jr_enter();
    jbody: {
        { return jr_tv(jm_getDamage_1((jx(jm_getDamageableBaseBehavior_0(GDGameLayer__uget_combatBaseBehaviorP(this))) or_break jbody), l_damageType), jfm); }
    }
    return 0;
}
GDGameLayer__m_isDestroyed_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
    jbody: {
        { return jr_tv(jm_isDestroyed_0((jx(jm_getDestroyableBaseBehavior_0(GDGameLayer__uget_combatBaseBehaviorP(this))) or_break jbody)), jfm); }
    }
    return 0;
}
GDGameLayer__m_setDestroyed_1 :: proc(this: i64, p_destroyed: i64) -> i64 {
    l_destroyed: i64 = p_destroyed;
    jfm := jr_enter();
    jbody: {
        jm_remove_1(GDGameLayer__uget_gameLayerList(this), this);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_add_1(GDGameLayer__uget_gameLayerDestroyedList(this), this);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_setDestroyed_1((jx(jm_getDestroyableBaseBehavior_0(GDGameLayer__uget_combatBaseBehaviorP(this))) or_break jbody), l_destroyed);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
    }
    return 0;
}
GDGameLayer__m_move_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
    jbody: {
        l_velocityX: i64 = jm_getUnscaled_0((jx(jm_getVelocityXBasicDecimalP_0(GDGameLayer__uget_velocityInterface(this))) or_break jbody));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_velocityY: i64 = jm_getUnscaled_0((jx(jm_getVelocityYBasicDecimalP_0(GDGameLayer__uget_velocityInterface(this))) or_break jbody));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        GDGameLayer__uset_realX(this, jladd(GDGameLayer__uget_realX(this), l_velocityX));
        jr_tpop(jfm);
        GDGameLayer__uset_realY(this, jladd(GDGameLayer__uget_realY(this), l_velocityY));
        jr_tpop(jfm);
        l_scaleFactorValue: i64 = jgetf_DEFAULT_SCALE_VALUE(GDGameLayer__uget_scaleFactorFactory(this));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_x: i64 = ji((jldiv(GDGameLayer__uget_realX(this), l_scaleFactorValue)));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_y: i64 = ji((jldiv(GDGameLayer__uget_realY(this), l_scaleFactorValue)));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        MultiPlayerGameLayer__m_setPosition_3(this, l_x, l_y, GDGameLayer__uget_z(this));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
    }
    return 0;
}
GDGameLayer__m_isMovingX_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
    jbody: {
        { return jr_tv((jidiv(jm_getScaled_0((jx(jm_getVelocityXBasicDecimalP_0(GDGameLayer__uget_velocityInterface(this))) or_break jbody)), GDGameLayer__uget_SCALE_FACTOR(this))), jfm); }
    }
    return 0;
}
GDGameLayer__m_isMovingY_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
    jbody: {
        { return jr_tv((jidiv(jm_getScaled_0((jx(jm_getVelocityYBasicDecimalP_0(GDGameLayer__uget_velocityInterface(this))) or_break jbody)), GDGameLayer__uget_SCALE_FACTOR(this))), jfm); }
    }
    return 0;
}
GDGameLayer__m_setPosition_3 :: proc(this: i64, p_x: i64, p_y: i64, p_z: i64) -> i64 {
    l_x: i64 = p_x;
    l_y: i64 = p_y;
    l_z: i64 = p_z;
    jfm := jr_enter();
        MultiPlayerGameLayer__m_setPosition_3(this, l_x, l_y, l_z);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_scaleFactorValue: i64 = jgetf_DEFAULT_SCALE_VALUE(ScaleFactorFactory__s_getInstance_0());
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        GDGameLayer__uset_realX(this, ji(l_x * l_scaleFactorValue));
        jr_tpop(jfm);
        GDGameLayer__uset_realY(this, ji(l_y * l_scaleFactorValue));
        jr_tpop(jfm);
    return 0;
}
GDGameLayer__m_AddForceUsingPolarCoordinates_3 :: proc(this: i64, p_angle: i64, p_length: i64, p_clearing: i64) -> i64 {
    l_angle: i64 = p_angle;
    l_length: i64 = p_length;
    l_clearing: i64 = p_clearing;
    jfm := jr_enter();
        jm_AddForceUsingPolarCoordinates_b_3(this, jd2f(l_angle), jd2f(l_length), jd2f(l_clearing));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
    return 0;
}
GDGameLayer__m_AddForceUsingPolarCoordinates_b_3 :: proc(this: i64, p_angle: i64, p_length: i64, p_clearing: i64) -> i64 {
    l_angle: i64 = p_angle;
    l_length: i64 = p_length;
    l_clearing: i64 = p_clearing;
    jfm := jr_enter();
    jbody: {
        l_adjustedAngle: i64 = jr_i16(jr_d2i(l_angle));
        for jr_tv(jt(jb(l_adjustedAngle > 359)), jfm) {
            l_adjustedAngle = jr_i16(ji(l_adjustedAngle - 360));
            jr_tpop(jfm);
        }
        for jr_tv(jt(jb(l_adjustedAngle < 0)), jfm) {
            l_adjustedAngle = jr_i16(ji(l_adjustedAngle + 360));
            jr_tpop(jfm);
        }
        jsetf_forceAngle(GDGameLayer__uget_gdObject(this), l_adjustedAngle);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_setVelocityi_3(GDGameLayer__uget_velocityInterface(this), jlmul(jr_d2l(l_length), GDGameLayer__uget_SCALE_FACTOR2(this)), l_adjustedAngle, 0);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if jr_tv(jt(jb(jf(l_clearing) == jf(jd(1.0)))), jfm) {
            if jr_tv(jt(jb(GDGameLayer__uget_processor(this) == GDGameLayer__uget_moveProcessor(this))), jfm) {
                GDGameLayer__uset_processor(this, (jx(MoveAndUpdateProcessor__new_2(this, this)) or_break jbody));
                jr_tpop(jfm);
            }
        }
    }
    return 0;
}
GDGameLayer__m_linearVelocityAngle_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
    jbody: {
        l_vx: i64 = jm_getUnscaled_0((jx(jm_getVelocityXBasicDecimalP_0((jx(jm_getVelocityProperties_0(this)) or_break jbody))) or_break jbody));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_vy: i64 = jm_getUnscaled_0((jx(jm_getVelocityYBasicDecimalP_0((jx(jm_getVelocityProperties_0(this)) or_break jbody))) or_break jbody));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        { return jr_tv(ji(Math__s_round_1(Math__s_toDegrees_1(Math__s_atan2_2(jl2d(l_vy), jl2d(l_vx))))), jfm); }
    }
    return 0;
}
GDGameLayer__m_StopForce_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
        jm_setVelocityi_3(GDGameLayer__uget_velocityInterface(this), 0, 0, 0);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
    return 0;
}
GDGameLayer__m_AddForce_2 :: proc(this: i64, p_x: i64, p_y: i64) -> i64 {
    l_x: i64 = p_x;
    l_y: i64 = p_y;
    jfm := jr_enter();
        jm_AddForce_b_2(this, ji(Math__s_round_1(l_x)), ji(Math__s_round_1(l_y)));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
    return 0;
}
GDGameLayer__m_AddForce_b_2 :: proc(this: i64, p_x: i64, p_y: i64) -> i64 {
    l_x: i64 = p_x;
    l_y: i64 = p_y;
    jfm := jr_enter();
    jbody: {
        jm_setint_1((jx(jm_getVelocityXBasicDecimalP_0(GDGameLayer__uget_velocityInterface(this))) or_break jbody), ji(l_x * GDGameLayer__uget_SCALE_FACTOR2(this)));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_setint_1((jx(jm_getVelocityYBasicDecimalP_0(GDGameLayer__uget_velocityInterface(this))) or_break jbody), ji(l_y * GDGameLayer__uget_SCALE_FACTOR2(this)));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
    }
    return 0;
}
GDGameLayer__m_rememberPlacement_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
    jbody: {
        GDGameLayer__uset_placementX(this, (jx(jgetf_xP(GDGameLayer__uget_gdObject(this))) or_break jbody));
        jr_tpop(jfm);
        GDGameLayer__uset_placementY(this, (jx(jgetf_yP(GDGameLayer__uget_gdObject(this))) or_break jbody));
        jr_tpop(jfm);
        GDGameLayer__uset_hasPlacement(this, 1);
        jr_tpop(jfm);
    }
    return 0;
}
GDGameLayer__m_restorePlacement_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
    jbody: {
        if jr_tv(jt(jb(GDGameLayer__uget_titleMenu(this) != (jx(GDTitleMenu__sget_EMPTY()) or_break jbody))), jfm) {
            jm_reset_1(GDGameLayer__uget_titleMenu(this), this);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
        if jr_tv(jt(jb(GDGameLayer__uget_upgradePicker(this) != (jx(GDUpgradePicker__sget_EMPTY()) or_break jbody))), jfm) {
            jm_reset_0(GDGameLayer__uget_upgradePicker(this));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
        if jr_tv(jt(jb(GDGameLayer__uget_characterSelector(this) != (jx(GDCharacterSelector__sget_EMPTY()) or_break jbody))), jfm) {
            jm_reset_0(GDGameLayer__uget_characterSelector(this));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
        if jr_tv(jt(jb(GDGameLayer__uget_gameOverDialog(this) != (jx(GDGameOverDialog__sget_EMPTY()) or_break jbody))), jfm) {
            jm_reset_0(GDGameLayer__uget_gameOverDialog(this));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
        if jr_tv(jt(jb(GDGameLayer__uget_dialogueBox(this) != (jx(GDDialogueBox__sget_EMPTY()) or_break jbody))), jfm) {
            jm_reset_0(GDGameLayer__uget_dialogueBox(this));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
        GDGameLayer__uset_transition(this, (jx(GDFlashTransition__sget_NONE()) or_break jbody));
        jr_tpop(jfm);
        GDGameLayer__uset_textEntryActive(this, 0);
        jr_tpop(jfm);
        GDGameLayer__uset_textEntryValue(this, jr_str(""));
        jr_tpop(jfm);
        if jr_tv(jt(jb(GDGameLayer__uget_dialog(this) != (jx(GDSettingsDialog__sget_EMPTY()) or_break jbody))), jfm) {
            jm_reset_1(GDGameLayer__uget_dialog(this), this);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
        if jr_tv(jt(jb(GDGameLayer__uget_shop(this) != (jx(GDShopDialog__sget_EMPTY()) or_break jbody))), jfm) {
            jm_reset_1(GDGameLayer__uget_shop(this), this);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
        GDGameLayer__uset_floatingLabel(this, jr_str(""));
        jr_tpop(jfm);
        if jr_tv(jt(GDGameLayer__uget_hasPlacement(this)), jfm) {
            jm_setX_b_1(GDGameLayer__uget_gdObject(this), GDGameLayer__uget_placementX(this));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jm_setY_b_1(GDGameLayer__uget_gdObject(this), GDGameLayer__uget_placementY(this));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jm_updatePosition_0(this);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
    }
    return 0;
}
GDGameLayer__m_updatePosition_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
    jbody: {
        jm_setPosition_3(this, jgetf_xP(GDGameLayer__uget_gdObject(this)), jgetf_yP(GDGameLayer__uget_gdObject(this)), (jx(jgetf_zOrder(GDGameLayer__uget_gdObject(this))) or_break jbody));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
    }
    return 0;
}
GDGameLayer__m_updateSize_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
    jbody: {
        jm_setWidth_1(this, (jx(jgetf_width(GDGameLayer__uget_gdObject(this))) or_break jbody));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_setHeight_1(this, (jx(jgetf_height(GDGameLayer__uget_gdObject(this))) or_break jbody));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
    }
    return 0;
}
GDGameLayer__m_process_1 :: proc(this: i64, p_timeDelta: i64) -> i64 {
    l_timeDelta: i64 = p_timeDelta;
    jfm := jr_enter();
        jm_processt_1(GDGameLayer__uget_processor(this), l_timeDelta);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
    return 0;
}
GDGameLayer__m_updateGDObject_1 :: proc(this: i64, p_timeDelta: i64) -> i64 {
    l_timeDelta: i64 = p_timeDelta;
    jfm := jr_enter();
    jbody: {
        jm_setX_b_1(GDGameLayer__uget_gdObject(this), GDGameLayer__uget_x(this));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_setY_b_1(GDGameLayer__uget_gdObject(this), GDGameLayer__uget_y(this));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_updateRotation_1(this, l_timeDelta);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_opacity: i64 = jr_d2i(jgetf_opacity(GDGameLayer__uget_gdObject(this)));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if jr_tv(jt(jb(l_opacity < 0)), jfm) {
            l_opacity = 0;
            jr_tpop(jfm);
        }
        l_size: i64 = jr_alen(GDGameLayer__uget_initIndexedAnimationInterfaceArrayP(this));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if true {
            l_index: i64 = 0; jr_tpop(jfm);
            jfirst_7 := true;
            for {
                if !jfirst_7 {
                    l_index = ji(l_index + 1); jr_tpop(jfm);
                }
                jfirst_7 = false;
                if !jr_tv(jt(jb(l_index < l_size)), jfm) { break; }
            jm_setAlpha_1((jx(jr_aget(GDGameLayer__uget_initIndexedAnimationInterfaceArrayP(this), l_index)) or_break jbody), l_opacity);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jm_process_2(GDGameLayer__uget_scalableProcessor(this), this, (jx(jr_aget(GDGameLayer__uget_initIndexedAnimationInterfaceArrayP(this), l_index)) or_break jbody));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            if jr_tv(jt(jb((jx(jgetf_basicColor(GDGameLayer__uget_gdObject(this))) or_break jbody) != (jx(jgetf_NULL_COLOR(BasicColorFactory__s_getInstance_0())) or_break jbody))), jfm) {
                jm_changeBasicColor_1(jr_aget(GDGameLayer__uget_initIndexedAnimationInterfaceArrayP(this), l_index), (jx(jgetf_basicColor(GDGameLayer__uget_gdObject(this))) or_break jbody));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
            }
            }
        }
    }
    return 0;
}
GDGameLayer__m_hasAnimationEnded_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
        l_current: i64 = jr_own(jr_aget(GDGameLayer__uget_initIndexedAnimationInterfaceArrayP(this), jgetf_animation(GDGameLayer__uget_gdObject(this)))); defer jr_ldrop(&l_current);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        { return jr_tv(GDIndividualAnimationBehavior__s_hasAnimationEnded_1(l_current), jfm); }
    return 0;
}
GDGameLayer__m_resetFrameTime_1 :: proc(this: i64, p_animation: i64) -> i64 {
    l_animation: i64 = p_animation;
    jfm := jr_enter();
    jbody: {
        if jr_tv(jt(jb(jisa(jclass((jx(jm_getAnimationBehavior_0(l_animation)) or_break jbody)), jcid_IndexedAnimationBehavior))), jfm) {
            l_behavior: i64 = jr_own(jm_getAnimationBehavior_0(l_animation)); defer jr_ldrop(&l_behavior);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jsetf_elapsedTime(l_behavior, 0);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
    }
    return 0;
}
GDGameLayer__m_pauseAnimation_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
    jbody: {
        GDGameLayer__uset_pausedFrame(this, (jx(jm_getFrame_0((jx(jm_getIndexedAnimationInterface_0(this)) or_break jbody))) or_break jbody));
        jr_tpop(jfm);
        GDGameLayer__uset_animationPaused(this, 1);
        jr_tpop(jfm);
    }
    return 0;
}
GDGameLayer__m_changeFrame_1 :: proc(this: i64, p_frame: i64) -> i64 {
    l_frame: i64 = p_frame;
    jfm := jr_enter();
    jbody: {
        jm_setFrame_1((jx(jm_getIndexedAnimationInterface_0(this)) or_break jbody), l_frame);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        GDGameLayer__uset_pausedFrame(this, l_frame);
        jr_tpop(jfm);
    }
    return 0;
}
GDGameLayer__m_advanceSingleFrame_2 :: proc(this: i64, p_delta: i64, p_duration: i64) -> i64 {
    l_delta: i64 = p_delta;
    l_duration: i64 = p_duration;
    jfm := jr_enter();
    jbody: {
        if jr_tv(jt(jb(GDGameLayer__uget_timedAnimation(this) != (jx(jgetf_animation(GDGameLayer__uget_gdObject(this))) or_break jbody))), jfm) {
            GDGameLayer__uset_timedAnimation(this, (jx(jgetf_animation(GDGameLayer__uget_gdObject(this))) or_break jbody));
            jr_tpop(jfm);
            GDGameLayer__uset_singleFrameElapsed(this, 0);
            jr_tpop(jfm);
        }
        GDGameLayer__uset_singleFrameDuration(this, l_duration);
        jr_tpop(jfm);
        if jr_tv(jt(jb(jt(jb(jt(jnot(GDGameLayer__uget_animationPaused(this))) && jt(jb(l_duration >= 0)))) && jt(jb(GDGameLayer__uget_singleFrameElapsed(this) < l_duration)))), jfm) {
            GDGameLayer__uset_singleFrameElapsed(this, jladd(GDGameLayer__uget_singleFrameElapsed(this), Math__s_round_1(jd(jf(jl2d(l_delta)) * jf(jr_dabs((jx(jgetf_timeScale(GDGameLayer__uget_gdObject(this))) or_break jbody)))))));
            jr_tpop(jfm);
        }
    }
    return 0;
}
GDGameLayer__m_singleFrameEnded_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
    jbody: {
        if jr_tv(jt(jb(GDGameLayer__uget_timedAnimation(this) != (jx(jgetf_animation(GDGameLayer__uget_gdObject(this))) or_break jbody))), jfm) {
            { return 0; }
        }
        { return jr_tv(jb(jt(jb(GDGameLayer__uget_singleFrameDuration(this) >= 0)) && jt(jb(GDGameLayer__uget_singleFrameElapsed(this) >= GDGameLayer__uget_singleFrameDuration(this)))), jfm); }
    }
    return 0;
}
GDGameLayer__m_resetAnimation_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
    jbody: {
        GDGameLayer__uset_pausedFrame(this, 0);
        jr_tpop(jfm);
        GDGameLayer__uset_timedAnimation(this, (-1));
        jr_tpop(jfm);
        jm_resetFrameTime_1(this, (jx(jr_aget(GDGameLayer__uget_initIndexedAnimationInterfaceArrayP(this), jgetf_animation(GDGameLayer__uget_gdObject(this)))) or_break jbody));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_resetAnimation_2(GDGameLayer__uget_resetAnimationBehavior(this), GDGameLayer__uget_indexedAnimationInterfaceArrayP(this), (jx(jgetf_animation(GDGameLayer__uget_gdObject(this))) or_break jbody));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
    }
    return 0;
}
GDGameLayer__m_animate_1 :: proc(this: i64, p_timeDelta: i64) -> i64 {
    l_timeDelta: i64 = p_timeDelta;
    jfm := jr_enter();
    jbody: {
        jm_reduce_3(GDGameLayer__uget_velocityBehavior(this), GDGameLayer__uget_velocityInterface(this), 30, 100);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if jr_tv(jt(jb((jx(jgetf_video(GDGameLayer__uget_gdObject(this))) or_break jbody) != (jx(GDVideoTimeline__sget_EMPTY()) or_break jbody))), jfm) {
            l_clip: i64 = jr_own(jgetf_video(GDGameLayer__uget_gdObject(this))); defer jr_ldrop(&l_clip);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jm_advance_1(l_clip, l_timeDelta);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jsetf_animation(GDGameLayer__uget_gdObject(this), (jx(jm_strip_0(l_clip)) or_break jbody));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jm_changeFrame_1(this, (jx(jm_offset_0(l_clip)) or_break jbody));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        } else if jr_tv(jt(GDGameLayer__uget_animationPaused(this)), jfm) {
            l_current: i64 = jr_own(jm_getIndexedAnimationInterface_0(this)); defer jr_ldrop(&l_current);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            if jr_tv(jt(jb(jt(jb(jt(jb((jx(jm_getFrame_0(l_current)) or_break jbody) != GDGameLayer__uget_pausedFrame(this))) && jt(jb(GDGameLayer__uget_pausedFrame(this) >= 0)))) && jt(jb(GDGameLayer__uget_pausedFrame(this) < (jx(jm_getSize_0(l_current)) or_break jbody))))), jfm) {
                jm_setFrame_1(l_current, GDGameLayer__uget_pausedFrame(this));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
            }
        } else {
            jm_animate_3((jx(jm_getAnimationBehavior_0(GDGameLayer__uget_dimensionalBehavior(this))) or_break jbody), GDGameLayer__uget_gdObject(this), GDGameLayer__uget_initIndexedAnimationInterfaceArrayP(this), l_timeDelta);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
        jm_nextFrame_0(GDGameLayer__uget_primitiveDrawing(this));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
    }
    return 0;
}
GDGameLayer__m_updateRotation_1 :: proc(this: i64, p_timeDelta: i64) -> i64 {
    l_timeDelta: i64 = p_timeDelta;
    jfm := jr_enter();
        jm_updateRotation_2(GDGameLayer__uget_dimensionalBehavior(this), this, l_timeDelta);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
    return 0;
}
GDGameLayer__m_setScaleWidth_1 :: proc(this: i64, p_value: i64) -> i64 {
    l_value: i64 = p_value;
    jfm := jr_enter();
    jbody: {
        jsetf_scaleX(GDGameLayer__uget_gdObject(this), l_value);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        GDGameLayer__uset_projectWidth(this, jb(jt((jx(jm_supportsWidthScale_0((jx(GDCameraProjection__s_getInstance_0()) or_break jbody))) or_break jbody)) && jt(jb(GDGameLayer__uget_scalableProcessor(this) == (jx(ScalableBaseProcessor__s_getInstance_0()) or_break jbody)))));
        jr_tpop(jfm);
        if jr_tv(jt(jnot(GDGameLayer__uget_projectWidth(this))), jfm) {
            jm_setScalable_0(this);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jm_updateGDObject_1(this, 0);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
        jm_updateSize_0(this);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
    }
    return 0;
}
GDGameLayer__m_setScalable_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
    jbody: {
        GDGameLayer__uset_projectWidth(this, 0);
        jr_tpop(jfm);
        if jr_tv(jt(jb(GDGameLayer__uget_scalableProcessor(this) == (jx(ScalableBaseProcessor__s_getInstance_0()) or_break jbody))), jfm) {
            l_size: i64 = jr_alen(GDGameLayer__uget_initIndexedAnimationInterfaceArrayP(this));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            if true {
                l_index: i64 = 0; jr_tpop(jfm);
                jfirst_8 := true;
                for {
                    if !jfirst_8 {
                        l_index = ji(l_index + 1); jr_tpop(jfm);
                    }
                    jfirst_8 = false;
                    if !jr_tv(jt(jb(l_index < l_size)), jfm) { break; }
                jm_setMaxScale_2((jx(jr_aget(GDGameLayer__uget_initIndexedAnimationInterfaceArrayP(this), l_index)) or_break jbody), jd(5.0), jd(5.0));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                }
            }
        }
        GDGameLayer__uset_scalableProcessor(this, (jx(ScalableProcessor__s_getInstance_0()) or_break jbody));
        jr_tpop(jfm);
    }
    return 0;
}
GDGameLayer__m_isDestination_1 :: proc(this: i64, p_gdGameLayer: i64) -> i64 {
    l_gdGameLayer: i64 = p_gdGameLayer;
    jfm := jr_enter();
        jthrow(RuntimeException__new_0());
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
    return 0;
}
GDGameLayer__m_AnimationFrameCount_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
    jbody: {
        { return jr_tv(jm_getSize_0((jx(jm_getIndexedAnimationInterface_0(this)) or_break jbody)), jfm); }
    }
    return 0;
}
GDGameLayer__m_paint_1 :: proc(this: i64, p_graphics: i64) -> i64 {
    l_graphics: i64 = p_graphics;
    jfm := jr_enter();
        jm_paintView_4(this, l_graphics, GDGameLayer__uget_viewOriginX(this), GDGameLayer__uget_viewOriginY(this), 0);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
    return 0;
}
GDGameLayer__m_paintView_4 :: proc(this: i64, p_graphics: i64, p_originX: i64, p_originY: i64, p_captured: i64) -> i64 {
    l_graphics: i64 = p_graphics;
    l_originX: i64 = p_originX;
    l_originY: i64 = p_originY;
    l_captured: i64 = p_captured;
    jfm := jr_enter();
    jbody: {
        if jr_tv(jt(GDGameLayer__uget_maskSource(this)), jfm) {
            { return 0; }
        }
        l_source: i64 = jr_own(GDGameLayer__uget_spriteMask(this)); defer jr_ldrop(&l_source);
        jr_tpop(jfm);
        if jr_tv(jt(jb(jt(jb(jt(jb(l_source == this)) || jt(jnot((jx(jgetf_maskSource(l_source)) or_break jbody))))) || jt(jb((jx(jgetf_assignment(l_source)) or_break jbody) != GDGameLayer__uget_maskAssignment(this))))), jfm) {
            jm_paintContents_4(this, l_graphics, l_originX, l_originY, l_captured);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            { return 0; }
        }
        l_mask: i64 = jr_own(jgetf_gdObject(l_source)); defer jr_ldrop(&l_mask);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_width: i64 = Math__s_roundFloat_1(jd2f(jd(jf(jd2f(jl2d(jgetf_width(l_mask)))) * jf(jr_dabs(jgetf_scaleX(l_mask))))));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_height: i64 = Math__s_roundFloat_1(jd2f(jd(jf(jd2f(jl2d(jgetf_height(l_mask)))) * jf(jr_dabs(jgetf_scaleY(l_mask))))));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if jr_tv(jt(jb(jt(jb(l_width <= 0)) || jt(jb(l_height <= 0)))), jfm) {
            { return 0; }
        }
        l_x: i64 = ji(ji(jm_getXP_0(l_source) - ((l_originX if jt(l_captured) else jgetf_viewOriginX(l_source)))) - ji(Math__s_round_1(jd(jf(jl2d(l_width)) * jf(jgetf_maskAnchorX(l_mask))))));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_y: i64 = ji(ji(jm_getYP_0(l_source) - ((l_originY if jt(l_captured) else jgetf_viewOriginY(l_source)))) - ji(Math__s_round_1(jd(jf(jl2d(l_height)) * jf(jgetf_maskAnchorY(l_mask))))));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_clipX: i64 = jm_getClipX_0(l_graphics);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_clipY: i64 = jm_getClipY_0(l_graphics);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_clipWidth: i64 = jm_getClipWidth_0(l_graphics);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_clipHeight: i64 = jm_getClipHeight_0(l_graphics);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_projection: i64 = jr_own(GDCameraProjection__s_getInstance_0()); defer jr_ldrop(&l_projection);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_saved: i64 = jm_clipViewport_5(l_projection, l_graphics, l_x, l_y, l_width, l_height);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jfin_9: {
        jtry_9: {
            jm_paintContents_4(this, l_graphics, l_originX, l_originY, l_captured);
            jr_tpop(jfm);
            if jexc != 0 { break jtry_9; }
        }
        }
        if true {
            jsave_9 := jr_excTake(); defer jr_ldrop(&jsave_9); jr_tpop(jfm);
            jm_restoreViewport_6(l_projection, l_graphics, l_saved, l_clipX, l_clipY, l_clipWidth, l_clipHeight);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            if jexc == 0 { jexc = jsave_9; jsave_9 = 0; }
        }
        if jexc != 0 { return 0; }
    }
    return 0;
}
GDGameLayer__m_paintContents_4 :: proc(this: i64, p_graphics: i64, p_originX: i64, p_originY: i64, p_captured: i64) -> i64 {
    l_graphics: i64 = p_graphics;
    l_originX: i64 = p_originX;
    l_originY: i64 = p_originY;
    l_captured: i64 = p_captured;
    jfm := jr_enter();
    jbody: {
        if jr_tv(jt(jnot(GDGameLayer__uget_sceneLayerVisible(this))), jfm) {
            { return 0; }
        }
        if jr_tv(jt(jb((jx(jr_alen(GDGameLayer__uget_transition(this))) or_break jbody) != 0)), jfm) {
            jm_paint_1((jx(jr_aget(GDGameLayer__uget_transition(this), 0)) or_break jbody), l_graphics);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            { return 0; }
        }
        if jr_tv(jt(jb(GDGameLayer__uget_lightMap(this) != (jx(GDLightMap__sget_NONE()) or_break jbody))), jfm) {
            jm_paint_1(GDGameLayer__uget_lightMap(this), l_graphics);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            { return 0; }
        }
        if jr_tv(jt(jb(GDGameLayer__uget_chatBubble(this) != (jx(GDChatBubble__sget_NONE()) or_break jbody))), jfm) {
            jm_paint_2(GDGameLayer__uget_chatBubble(this), l_graphics, this);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            { return 0; }
        }
        jtry_11: {
            MultiPlayerGameLayer__m_paintFirst_1(this, l_graphics);
            jr_tpop(jfm);
            if jexc != 0 { break jtry_11; }
            l_viewPosition: i64 = jr_own(jm_getViewPosition_0(this)); defer jr_ldrop(&l_viewPosition);
            jr_tpop(jfm);
            if jexc != 0 { break jtry_11; }
            l_x: i64 = ji(jm_getX_0(l_viewPosition) - l_originX);
            jr_tpop(jfm);
            if jexc != 0 { break jtry_11; }
            l_y: i64 = ji(jm_getY_0(l_viewPosition) - l_originY);
            jr_tpop(jfm);
            if jexc != 0 { break jtry_11; }
            if jr_tv(jt(jb(GDGameLayer__uget_strokeSurface(this) != (jx(GDStrokeSurface__sget_EMPTY()) or_break jtry_11))), jfm) {
                jm_paint_3(GDGameLayer__uget_strokeSurface(this), l_graphics, l_x, l_y);
                jr_tpop(jfm);
                if jexc != 0 { break jtry_11; }
                { return 0; }
            }
            if jr_tv(jt(jb(jt(jb(jt(jnot(l_captured)) && jt(jb(GDGameLayer__uget_renderView(this) != (jx(GDRenderView__sget_EMPTY()) or_break jtry_11))))) && jt((jx(jm_paint_5(GDGameLayer__uget_renderView(this), l_graphics, l_x, l_y, jgetf_width(GDGameLayer__uget_gdObject(this)), (jx(jgetf_height(GDGameLayer__uget_gdObject(this))) or_break jtry_11))) or_break jtry_11)))), jfm) {
                { return 0; }
            }
            l_zoom: i64 = (jd(1.0) if jt(l_captured) else GDGameLayer__uget_viewZoom(this));
            jr_tpop(jfm);
            l_projection: i64 = jr_own(GDCameraProjection__s_getInstance_0()); defer jr_ldrop(&l_projection);
            jr_tpop(jfm);
            if jexc != 0 { break jtry_11; }
            l_widthScale: i64 = (jr_dabs(jgetf_scaleX(GDGameLayer__uget_gdObject(this))) if jt(GDGameLayer__uget_projectWidth(this)) else jd(1.0));
            jr_tpop(jfm);
            if jexc != 0 { break jtry_11; }
            if jr_tv(jt(jb(jf(l_widthScale) == jf(jd(0.0)))), jfm) {
                { return 0; }
            }
            l_spriteGraphics: i64 = jr_own((l_graphics if jt(jb(jf(l_widthScale) == jf(jd(1.0)))) else jm_scaleWidth_3(l_projection, l_graphics, l_widthScale, l_x))); defer jr_ldrop(&l_spriteGraphics);
            jr_tpop(jfm);
            if jexc != 0 { break jtry_11; }
            if jr_tv(jt(GDGameLayer__uget_mirrored(this)), jfm) {
                jm_reflect_4(l_projection, l_graphics, l_zoom, l_y, (jx(jgetf_height(GDGameLayer__uget_gdObject(this))) or_break jtry_11));
                jr_tpop(jfm);
                if jexc != 0 { break jtry_11; }
            } else if jr_tv(jt(jb(jf(l_zoom) != jf(jd(1.0)))), jfm) {
                jm_transform_2(l_projection, l_graphics, l_zoom);
                jr_tpop(jfm);
                if jexc != 0 { break jtry_11; }
            }
            if jr_tv(jt(jb(GDGameLayer__uget_sliderAngle(this) != 0)), jfm) {
                jm_rotateSlider_5(l_projection, l_graphics, l_zoom, GDGameLayer__uget_sliderAngle(this), ji(l_x + jidiv((ji((jx(jm_getX2_0(this)) or_break jtry_11) - (jx(jm_getXP_0(this)) or_break jtry_11))), 2)), ji(l_y + jidiv((ji((jx(jm_getY2_0(this)) or_break jtry_11) - (jx(jm_getYP_0(this)) or_break jtry_11))), 2)));
                jr_tpop(jfm);
                if jexc != 0 { break jtry_11; }
            }
            l_palette: i64 = jr_own(GDGameLayer__uget_recolorizer(this)); defer jr_ldrop(&l_palette);
            jr_tpop(jfm);
            l_fade: i64 = jb(jt(jb(jf((jx(jgetf_opacity(GDGameLayer__uget_gdObject(this))) or_break jtry_11)) < jf(jd(255.0)))) && jt(((jb(jr_alen(GDGameLayer__uget_worldImage(this)) == 0) if jt(jb(l_palette == GDRecolorizer__sget_EMPTY())) else jb(jt(GDGameLayer__uget_tiledImage(this)) || jt(jb(jr_alen(GDGameLayer__uget_panelMargins(this)) > 0)))))));
            jr_tpop(jfm);
            if jexc != 0 { break jtry_11; }
            l_previousAlpha: i64 = (jm_beginOpacity_2(l_projection, l_graphics, jr_dmax(jd(0.0), jd2f(jd(jf((jx(jgetf_opacity(GDGameLayer__uget_gdObject(this))) or_break jtry_11)) / jf(jd(255.0)))))) if jt(l_fade) else jd(1.0));
            jr_tpop(jfm);
            if jexc != 0 { break jtry_11; }
            jgo_13: i64 = 0;
            jret_13: i64 = 0;
            jfin_13: {
            jtry_13: {
                if jr_tv(jt(jb(GDGameLayer__uget_field(this) != (jx(GDMarchingField__sget_EMPTY()) or_break jtry_13))), jfm) {
                    jm_paintFill_1(GDGameLayer__uget_field(this), l_graphics);
                    jr_tpop(jfm);
                    if jexc != 0 { break jtry_13; }
                }
                if jr_tv(jt(jb(jt(jb(GDGameLayer__uget_fieldMask(this) != (jx(GDMarchingField__sget_EMPTY()) or_break jtry_13))) && jt(jb((jx(jr_alen(GDGameLayer__uget_worldImage(this))) or_break jtry_13) > 0)))), jfm) {
                    jm_paint_4(GDGameLayer__uget_fieldMask(this), l_spriteGraphics, (jx(jr_aget(GDGameLayer__uget_worldImage(this), 0)) or_break jtry_13), l_x, l_y);
                    jr_tpop(jfm);
                    if jexc != 0 { break jtry_13; }
                    { jret_13 = 0; jgo_13 = 1; break jfin_13; }
                }
                if jr_tv(jt(jb((jx(jr_alen(GDGameLayer__uget_emitters(this))) or_break jtry_13) != 0)), jfm) {
                    jm_paint_3((jx(jr_aget(GDGameLayer__uget_emitters(this), 0)) or_break jtry_13), l_graphics, l_x, l_y);
                    jr_tpop(jfm);
                    if jexc != 0 { break jtry_13; }
                    { jret_13 = 0; jgo_13 = 1; break jfin_13; }
                }
                if jr_tv(jt(jb(GDGameLayer__uget_pathOverlay(this) != (jx(GDPathMotion__sget_EMPTY()) or_break jtry_13))), jfm) {
                    jm_paint_4(GDGameLayer__uget_pathOverlay(this), this, l_graphics, l_x, l_y);
                    jr_tpop(jfm);
                    if jexc != 0 { break jtry_13; }
                }
                if jr_tv(jt(jb(GDGameLayer__uget_viewControl(this) != (jx(GDViewControl__sget_EMPTY()) or_break jtry_13))), jfm) {
                    jm_paint_3(GDGameLayer__uget_viewControl(this), l_graphics, l_x, l_y);
                    jr_tpop(jfm);
                    if jexc != 0 { break jtry_13; }
                    { jret_13 = 0; jgo_13 = 1; break jfin_13; }
                }
                if jr_tv(jt(jb(GDGameLayer__uget_dialogueBox(this) != (jx(GDDialogueBox__sget_EMPTY()) or_break jtry_13))), jfm) {
                    jm_paint_5(GDGameLayer__uget_dialogueBox(this), l_graphics, l_x, l_y, jgetf_width(GDGameLayer__uget_gdObject(this)), (jx(jgetf_height(GDGameLayer__uget_gdObject(this))) or_break jtry_13));
                    jr_tpop(jfm);
                    if jexc != 0 { break jtry_13; }
                    { jret_13 = 0; jgo_13 = 1; break jfin_13; }
                }
                if jr_tv(jt(jb(GDGameLayer__uget_gameOverDialog(this) != (jx(GDGameOverDialog__sget_EMPTY()) or_break jtry_13))), jfm) {
                    jm_paint_5(GDGameLayer__uget_gameOverDialog(this), l_graphics, l_x, l_y, jgetf_width(GDGameLayer__uget_gdObject(this)), (jx(jgetf_height(GDGameLayer__uget_gdObject(this))) or_break jtry_13));
                    jr_tpop(jfm);
                    if jexc != 0 { break jtry_13; }
                    { jret_13 = 0; jgo_13 = 1; break jfin_13; }
                }
                if jr_tv(jt(jb(GDGameLayer__uget_questPanel(this) != jgetf_EMPTY(GDQuestUI__sget_Panel()))), jfm) {
                    jm_paint_3(GDGameLayer__uget_questPanel(this), l_graphics, l_x, l_y);
                    jr_tpop(jfm);
                    if jexc != 0 { break jtry_13; }
                    { jret_13 = 0; jgo_13 = 1; break jfin_13; }
                }
                if jr_tv(jt(jb(GDGameLayer__uget_characterSelector(this) != (jx(GDCharacterSelector__sget_EMPTY()) or_break jtry_13))), jfm) {
                    jm_paint_3(GDGameLayer__uget_characterSelector(this), l_graphics, l_x, l_y);
                    jr_tpop(jfm);
                    if jexc != 0 { break jtry_13; }
                    { jret_13 = 0; jgo_13 = 1; break jfin_13; }
                }
                if jr_tv(jt(jb(GDGameLayer__uget_weaponHud(this) != (jx(GDWeaponHud__sget_EMPTY()) or_break jtry_13))), jfm) {
                    jm_paint_4(GDGameLayer__uget_weaponHud(this), l_graphics, l_x, l_y, System__s_currentTimeMillis_0());
                    jr_tpop(jfm);
                    if jexc != 0 { break jtry_13; }
                    { jret_13 = 0; jgo_13 = 1; break jfin_13; }
                }
                if jr_tv(jt(jb((jx(jr_alen(GDGameLayer__uget_gamepadTester(this))) or_break jtry_13) > 0)), jfm) {
                    jm_paint_4((jx(jr_aget(GDGameLayer__uget_gamepadTester(this), 0)) or_break jtry_13), l_graphics, this, l_x, l_y);
                    jr_tpop(jfm);
                    if jexc != 0 { break jtry_13; }
                    { jret_13 = 0; jgo_13 = 1; break jfin_13; }
                }
                if jr_tv(jt(jb(GDGameLayer__uget_upgradePicker(this) != (jx(GDUpgradePicker__sget_EMPTY()) or_break jtry_13))), jfm) {
                    jm_paint_5(GDGameLayer__uget_upgradePicker(this), l_graphics, l_x, l_y, jgetf_width(GDGameLayer__uget_gdObject(this)), (jx(jgetf_height(GDGameLayer__uget_gdObject(this))) or_break jtry_13));
                    jr_tpop(jfm);
                    if jexc != 0 { break jtry_13; }
                    { jret_13 = 0; jgo_13 = 1; break jfin_13; }
                }
                if jr_tv(jt(jb(GDGameLayer__uget_abilities(this) != (jx(GDAbilityBar__sget_EMPTY()) or_break jtry_13))), jfm) {
                    jm_paint_3(GDGameLayer__uget_abilities(this), l_graphics, l_x, l_y);
                    jr_tpop(jfm);
                    if jexc != 0 { break jtry_13; }
                    { jret_13 = 0; jgo_13 = 1; break jfin_13; }
                }
                if jr_tv(jt(jb(jt(jb(GDGameLayer__uget_buttonEffect(this) != (jx(GDButtonEffect__sget_EMPTY()) or_break jtry_13))) && jt((jx(jm_paint_3(GDGameLayer__uget_buttonEffect(this), l_graphics, l_x, l_y)) or_break jtry_13)))), jfm) {
                    { jret_13 = 0; jgo_13 = 1; break jfin_13; }
                }
                if jr_tv(jt(jb(GDGameLayer__uget_scrollView(this) != (jx(GDScrollView__sget_EMPTY()) or_break jtry_13))), jfm) {
                    jm_paint_3(GDGameLayer__uget_scrollView(this), l_graphics, l_x, l_y);
                    jr_tpop(jfm);
                    if jexc != 0 { break jtry_13; }
                    { jret_13 = 0; jgo_13 = 1; break jfin_13; }
                }
                if jr_tv(jt(jb(jt(jb(GDGameLayer__uget_styledText(this) != (jx(GDRichText__sget_NONE()) or_break jtry_13))) && jt((jx(jm_paint_4(GDGameLayer__uget_styledText(this), l_graphics, this, l_x, l_y)) or_break jtry_13)))), jfm) {
                    jm_paintXY_3(GDGameLayer__uget_primitiveDrawing(this), l_graphics, l_x, l_y);
                    jr_tpop(jfm);
                    if jexc != 0 { break jtry_13; }
                } else if jr_tv(jt(jb(jt(jb((jx(jr_alen(GDGameLayer__uget_worldImage(this))) or_break jtry_13) > 0)) || jt(jb(l_palette != (jx(GDRecolorizer__sget_EMPTY()) or_break jtry_13))))), jfm) {
                    l_image: i64 = jr_own((jr_aget(GDGameLayer__uget_worldImage(this), 0) if jt(jb(l_palette == GDRecolorizer__sget_EMPTY())) else jm_frame_2(l_palette, (jx(jgetf_animation(GDGameLayer__uget_gdObject(this))) or_break jtry_13), (jx(jm_getFrame_0((jx(jm_getIndexedAnimationInterface_0(this)) or_break jtry_13))) or_break jtry_13)))); defer jr_ldrop(&l_image);
                    jr_tpop(jfm);
                    if jexc != 0 { break jtry_13; }
                    if jr_tv(jt(GDGameLayer__uget_pathFrame(this)), jfm) {
                        l_sx: i64 = jr_dabs(jgetf_scaleX(GDGameLayer__uget_gdObject(this)));
                        jr_tpop(jfm);
                        if jexc != 0 { break jtry_13; }
                        l_sy: i64 = jr_dabs(jgetf_scaleY(GDGameLayer__uget_gdObject(this)));
                        jr_tpop(jfm);
                        if jexc != 0 { break jtry_13; }
                        jm_draw_6(l_image, l_graphics, ji(l_x - ji(Math__s_round_1(jd(jf(GDGameLayer__uget_pathOriginX(this)) * jf(l_sx))))), ji(l_y - ji(Math__s_round_1(jd(jf(GDGameLayer__uget_pathOriginY(this)) * jf(l_sy))))), jm_Angle_0(GDGameLayer__uget_gdObject(this)), Math__s_roundFloat_1(jd2f(jd(jf(jd2f(jl2d(jgetf_width(GDGameLayer__uget_gdObject(this))))) * jf(l_sx)))), Math__s_roundFloat_1(jd2f(jd(jf((jx(jd2f(jl2d(jgetf_height(GDGameLayer__uget_gdObject(this))))) or_break jtry_13)) * jf(l_sy)))));
                        jr_tpop(jfm);
                        if jexc != 0 { break jtry_13; }
                    } else if jr_tv(jt(jb((jx(jr_alen(GDGameLayer__uget_panelMargins(this))) or_break jtry_13) > 0)), jfm) {
                        jm_panel_7(l_image, l_graphics, l_x, l_y, jgetf_width(GDGameLayer__uget_gdObject(this)), (jx(jgetf_height(GDGameLayer__uget_gdObject(this))) or_break jtry_13), GDGameLayer__uget_panelMargins(this), GDGameLayer__uget_panelTiled(this));
                        jr_tpop(jfm);
                        if jexc != 0 { break jtry_13; }
                    } else if jr_tv(jt(GDGameLayer__uget_tiledImage(this)), jfm) {
                        jm_tile_8(l_image, l_graphics, l_x, l_y, jgetf_width(GDGameLayer__uget_gdObject(this)), jgetf_height(GDGameLayer__uget_gdObject(this)), jr_d2i(Math__s_floor_1(GDGameLayer__uget_textureOffsetX(this))), jr_d2i(Math__s_floor_1(GDGameLayer__uget_textureOffsetY(this))), jr_d2i((jx(jgetf_opacity(GDGameLayer__uget_gdObject(this))) or_break jtry_13)));
                        jr_tpop(jfm);
                        if jexc != 0 { break jtry_13; }
                    } else {
                        l_rgb: i64 = (0xffffff if jt(jb((jx(jgetf_basicColor(GDGameLayer__uget_gdObject(this))) or_break jtry_13) == jgetf_NULL_COLOR(BasicColorFactory__s_getInstance_0()))) else (jm_intValue_0((jx(jgetf_basicColor(GDGameLayer__uget_gdObject(this))) or_break jtry_13)) & 0xffffff));
                        jr_tpop(jfm);
                        if jexc != 0 { break jtry_13; }
                        l_opacity: i64 = jr_lmax(0, jr_lmin(255, jr_d2i(jgetf_opacity(GDGameLayer__uget_gdObject(this)))));
                        jr_tpop(jfm);
                        if jexc != 0 { break jtry_13; }
                        if jr_tv(jt(jb(jt(jb(jt(jb(jt(jb(jt(jb(jt(jb(jt(jb(jt(jb(GDGameLayer__uget_worldImage(this) == (jx(jgetf_sharedFrame(GDGameLayer__uget_gdObject(this))) or_break jtry_13))) && jt(jb((jx(jr_alen(GDGameLayer__uget_worldImage(this))) or_break jtry_13) > 0)))) && jt(jb(l_palette == (jx(GDRecolorizer__sget_EMPTY()) or_break jtry_13))))) && jt(jb(l_rgb == 0xffffff)))) && jt(jb(l_opacity == 255)))) && jt(jb((jx(jm_Angle_0(GDGameLayer__uget_gdObject(this))) or_break jtry_13) == 0)))) && jt(jb((jx(jgetf_width(GDGameLayer__uget_gdObject(this))) or_break jtry_13) == (jx(jm_getWidth_0((jx(jm_getSource_0(l_image)) or_break jtry_13))) or_break jtry_13))))) && jt(jb((jx(jgetf_height(GDGameLayer__uget_gdObject(this))) or_break jtry_13) == (jx(jm_getHeight_0((jx(jm_getSource_0(l_image)) or_break jtry_13))) or_break jtry_13))))), jfm) {
                            jm_drawImage_4(l_graphics, (jx(jm_getSource_0(l_image)) or_break jtry_13), l_x, l_y, (Graphics__sget_LEFT() | Graphics__sget_TOP()));
                            jr_tpop(jfm);
                            if jexc != 0 { break jtry_13; }
                        } else {
                            jm_draw_7(l_image, l_graphics, ji(l_x - jm_offsetX_1(GDGameLayer__uget_skeleton(this), (jx(jgetf_width(GDGameLayer__uget_gdObject(this))) or_break jtry_13))), ji(l_y - (jx(jm_offsetY_1(GDGameLayer__uget_skeleton(this), (jx(jgetf_height(GDGameLayer__uget_gdObject(this))) or_break jtry_13))) or_break jtry_13)), jm_Angle_0(GDGameLayer__uget_gdObject(this)), jgetf_width(GDGameLayer__uget_gdObject(this)), (jx(jgetf_height(GDGameLayer__uget_gdObject(this))) or_break jtry_13), (jishl(l_opacity, 24) | l_rgb));
                            jr_tpop(jfm);
                            if jexc != 0 { break jtry_13; }
                        }
                    }
                } else if jr_tv(jt(jb(GDGameLayer__uget_bitmapText(this) == (jx(GDBitmapText__sget_EMPTY()) or_break jtry_13))), jfm) {
                    if jr_tv(jt(GDGameLayer__uget_centeredTextBox(this)), jfm) {
                        l_text: i64 = jr_own(jr_aget(GDGameLayer__uget_initIndexedAnimationInterfaceArrayP(this), 0)); defer jr_ldrop(&l_text);
                        jr_tpop(jfm);
                        if jexc != 0 { break jtry_13; }
                        l_textX: i64 = ji(l_x + jidiv((ji((jx(jgetf_width(GDGameLayer__uget_gdObject(this))) or_break jtry_13) - jm_getWidth_0(l_text))), 2));
                        jr_tpop(jfm);
                        if jexc != 0 { break jtry_13; }
                        l_textY: i64 = ji(l_y - jidiv(jm_getFontHeight_0(l_text), 2));
                        jr_tpop(jfm);
                        if jexc != 0 { break jtry_13; }
                        jm_paintXY_3((jx(jr_aget(GDGameLayer__uget_indexedAnimationInterfaceArrayP(this), jgetf_animation(GDGameLayer__uget_gdObject(this)))) or_break jtry_13), l_spriteGraphics, l_textX, l_textY);
                        jr_tpop(jfm);
                        if jexc != 0 { break jtry_13; }
                    } else if jr_tv(jt(jb(GDGameLayer__uget_spriteRasterWidth(this) > 0)), jfm) {
                        l_width: i64 = jgetf_width(GDGameLayer__uget_gdObject(this));
                        jr_tpop(jfm);
                        if jexc != 0 { break jtry_13; }
                        l_height: i64 = jgetf_height(GDGameLayer__uget_gdObject(this));
                        jr_tpop(jfm);
                        if jexc != 0 { break jtry_13; }
                        l_left: i64 = jm_getClipX_0(l_spriteGraphics);
                        jr_tpop(jfm);
                        if jexc != 0 { break jtry_13; }
                        l_top: i64 = jm_getClipY_0(l_spriteGraphics);
                        jr_tpop(jfm);
                        if jexc != 0 { break jtry_13; }
                        l_clipWidth: i64 = jm_getClipWidth_0(l_spriteGraphics);
                        jr_tpop(jfm);
                        if jexc != 0 { break jtry_13; }
                        l_clipHeight: i64 = jm_getClipHeight_0(l_spriteGraphics);
                        jr_tpop(jfm);
                        if jexc != 0 { break jtry_13; }
                        l_saved: i64 = jm_clipViewport_5(l_projection, l_spriteGraphics, l_x, l_y, l_width, l_height);
                        jr_tpop(jfm);
                        if jexc != 0 { break jtry_13; }
                        jfin_15: {
                        jtry_15: {
                            l_transformed: i64 = jm_viewport_5(l_projection, l_spriteGraphics, l_x, l_y, jd2f(jd(jf(jd2f(jl2d(l_width))) / jf(jd2f(jl2d(GDGameLayer__uget_spriteRasterWidth(this)))))), jd2f(jd(jf(jd2f(jl2d(l_height))) / jf(jd2f(jl2d(GDGameLayer__uget_spriteRasterHeight(this)))))));
                            jr_tpop(jfm);
                            if jexc != 0 { break jtry_15; }
                            jm_paintXY_3((jx(jr_aget(GDGameLayer__uget_indexedAnimationInterfaceArrayP(this), jgetf_animation(GDGameLayer__uget_gdObject(this)))) or_break jtry_15), l_spriteGraphics, (0 if jt(l_transformed) else l_x), (0 if jt(l_transformed) else l_y));
                            jr_tpop(jfm);
                            if jexc != 0 { break jtry_15; }
                        }
                        }
                        if true {
                            jsave_15 := jr_excTake(); defer jr_ldrop(&jsave_15); jr_tpop(jfm);
                            jm_restoreViewport_6(l_projection, l_spriteGraphics, l_saved, l_left, l_top, l_clipWidth, l_clipHeight);
                            jr_tpop(jfm);
                            if jexc != 0 { break jtry_13; }
                            if jexc == 0 { jexc = jsave_15; jsave_15 = 0; }
                        }
                        if jexc != 0 { break jtry_13; }
                    } else {
                        jm_paintXY_3((jx(jr_aget(GDGameLayer__uget_indexedAnimationInterfaceArrayP(this), jgetf_animation(GDGameLayer__uget_gdObject(this)))) or_break jtry_13), l_spriteGraphics, l_x, l_y);
                        jr_tpop(jfm);
                        if jexc != 0 { break jtry_13; }
                    }
                    jm_paintXY_3(GDGameLayer__uget_primitiveDrawing(this), l_graphics, l_x, l_y);
                    jr_tpop(jfm);
                    if jexc != 0 { break jtry_13; }
                } else if jr_tv(jt(jb(jf((jx(jgetf_opacity(GDGameLayer__uget_gdObject(this))) or_break jtry_13)) > jf(jd(0.0)))), jfm) {
                    jm_paint_3(GDGameLayer__uget_bitmapText(this), l_graphics, l_x, l_y);
                    jr_tpop(jfm);
                    if jexc != 0 { break jtry_13; }
                }
            }
            }
            if true {
                jsave_13 := jr_excTake(); defer jr_ldrop(&jsave_13); jr_tpop(jfm);
                if jr_tv(jt(l_fade), jfm) {
                    jm_endOpacity_2(l_projection, l_graphics, l_previousAlpha);
                    jr_tpop(jfm);
                    if jexc != 0 { break jtry_11; }
                }
                if jr_tv(jt(jb(jt(jb(jt(jb(GDGameLayer__uget_sliderAngle(this) != 0)) || jt(GDGameLayer__uget_mirrored(this)))) || jt(jb(jf(l_zoom) != jf(jd(1.0)))))), jfm) {
                    jm_transform_2(l_projection, l_graphics, jd(1.0));
                    jr_tpop(jfm);
                    if jexc != 0 { break jtry_11; }
                }
                if jexc == 0 { jexc = jsave_13; jsave_13 = 0; }
            }
            if jexc != 0 { break jtry_11; }
            if jgo_13 == 1 { return jret_13; }
            if jr_tv(jt(jb(GDGameLayer__uget_titleMenu(this) != (jx(GDTitleMenu__sget_EMPTY()) or_break jtry_11))), jfm) {
                jm_paint_3(GDGameLayer__uget_titleMenu(this), l_graphics, l_x, l_y);
                jr_tpop(jfm);
                if jexc != 0 { break jtry_11; }
            }
            if jr_tv(jt(jb(GDGameLayer__uget_dialog(this) != (jx(GDSettingsDialog__sget_EMPTY()) or_break jtry_11))), jfm) {
                jm_paint_3(GDGameLayer__uget_dialog(this), l_graphics, l_x, l_y);
                jr_tpop(jfm);
                if jexc != 0 { break jtry_11; }
            }
            if jr_tv(jt(jb(GDGameLayer__uget_shop(this) != (jx(GDShopDialog__sget_EMPTY()) or_break jtry_11))), jfm) {
                jm_paint_3(GDGameLayer__uget_shop(this), l_graphics, l_x, l_y);
                jr_tpop(jfm);
                if jexc != 0 { break jtry_11; }
            }
            if jr_tv(jt(jnot((jx(jm_isEmpty_0(GDGameLayer__uget_floatingLabel(this))) or_break jtry_11))), jfm) {
                GDShopDialog__s_paintNotice_4(l_graphics, l_x, l_y, GDGameLayer__uget_floatingLabel(this));
                jr_tpop(jfm);
                if jexc != 0 { break jtry_11; }
            }
            if jr_tv(jt(jb(GDGameLayer__uget_selector(this) != (jx(GDLevelSelector__sget_NONE()) or_break jtry_11))), jfm) {
                jm_paint_3(GDGameLayer__uget_selector(this), l_graphics, l_x, l_y);
                jr_tpop(jfm);
                if jexc != 0 { break jtry_11; }
            }
            if jr_tv(jt(jb(GDGameLayer__uget_minimap(this) != (jx(GDMinimap__sget_NONE()) or_break jtry_11))), jfm) {
                jm_paint_3(GDGameLayer__uget_minimap(this), l_graphics, l_x, l_y);
                jr_tpop(jfm);
                if jexc != 0 { break jtry_11; }
            }
            if jr_tv(jt(jb(jt(jb(jt(jb(jt(jnot(l_captured)) && jt(jnot((jx(AndroidUtil__s_isAndroid_0()) or_break jtry_11))))) && jt(jb(GDGameLayer__uget_bitmapText(this) == (jx(GDBitmapText__sget_EMPTY()) or_break jtry_11))))) && jt(jb((jx(jr_alen(GDGameLayer__uget_worldImage(this))) or_break jtry_11) == 0)))), jfm) {
                jm_paintDebug_1(this, l_graphics);
                jr_tpop(jfm);
                if jexc != 0 { break jtry_11; }
            }
        }
        if jexc != 0 && (jr_catch(jcid_Exception)) {
            l_e: i64 = jr_excTake(); defer jr_ldrop(&l_e); jr_tpop(jfm);
            jm_put_4(GDGameLayer__uget_logUtil(this), (jx(jgetf_EXCEPTION(GDGameLayer__uget_commonStrings(this))) or_break jbody), this, jr_str("paint"), l_e);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
        if jexc != 0 { return 0; }
    }
    return 0;
}
GDGameLayer__m_paintThreed_1 :: proc(this: i64, p_graphics: i64) -> i64 {
    l_graphics: i64 = p_graphics;
    jfm := jr_enter();
    jbody: {
        if jr_tv(jt(jnot(GDGameLayer__uget_sceneLayerVisible(this))), jfm) {
            { return 0; }
        }
        jtry_17: {
            l_viewPosition: i64 = jr_own(jm_getViewPosition_0(this)); defer jr_ldrop(&l_viewPosition);
            jr_tpop(jfm);
            if jexc != 0 { break jtry_17; }
            l_x: i64 = ji(jm_getX_0(l_viewPosition) - GDGameLayer__uget_viewOriginX(this));
            jr_tpop(jfm);
            if jexc != 0 { break jtry_17; }
            l_y: i64 = ji(jm_getY_0(l_viewPosition) - GDGameLayer__uget_viewOriginY(this));
            jr_tpop(jfm);
            if jexc != 0 { break jtry_17; }
            l_z: i64 = jm_getZ_0(l_viewPosition);
            jr_tpop(jfm);
            if jexc != 0 { break jtry_17; }
            jm_paintThreedXYZ_4((jx(jr_aget(GDGameLayer__uget_indexedAnimationInterfaceArrayP(this), jgetf_animation(GDGameLayer__uget_gdObject(this)))) or_break jtry_17), l_graphics, l_x, l_y, l_z);
            jr_tpop(jfm);
            if jexc != 0 { break jtry_17; }
            jm_paintThreedXYZ_4(GDGameLayer__uget_primitiveDrawing(this), l_graphics, l_x, l_y, l_z);
            jr_tpop(jfm);
            if jexc != 0 { break jtry_17; }
        }
        if jexc != 0 && (jr_catch(jcid_Exception)) {
            l_e: i64 = jr_excTake(); defer jr_ldrop(&l_e); jr_tpop(jfm);
            jm_put_4(GDGameLayer__uget_logUtil(this), (jx(jgetf_EXCEPTION(GDGameLayer__uget_commonStrings(this))) or_break jbody), this, jr_str("paintThreed"), l_e);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
        if jexc != 0 { return 0; }
    }
    return 0;
}
GDGameLayer__m_paintPoints_1 :: proc(this: i64, p_graphics: i64) -> i64 {
    l_graphics: i64 = p_graphics;
    return 0;
}
GDGameLayer__m_paintAngle_2 :: proc(this: i64, p_angle: i64, p_graphics: i64) -> i64 {
    l_angle: i64 = p_angle;
    l_graphics: i64 = p_graphics;
        l_adjustedAngle: i64 = l_angle;
    return 0;
}
GDGameLayer__m_paintDebug_1 :: proc(this: i64, p_graphics: i64) -> i64 {
    l_graphics: i64 = p_graphics;
    jfm := jr_enter();
    jbody: {
        if jr_tv(jt(jnot(GDGameLayer__uget_sceneLayerVisible(this))), jfm) {
            { return 0; }
        }
        MultiPlayerGameLayer__m_paintDebug_1(this, l_graphics);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_paint_2((jx(jm_getCollidableInferface_0(this)) or_break jbody), this, l_graphics);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
    }
    return 0;
}
GDGameLayer__m_setBasicColor_1 :: proc(this: i64, p_basicColor: i64) -> i64 {
    l_basicColor: i64 = p_basicColor;
    jfm := jr_enter();
    jbody: {
        jm_setBasicColorP_1((jx(jr_aget(GDGameLayer__uget_initIndexedAnimationInterfaceArrayP(this), 0)) or_break jbody), l_basicColor);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
    }
    return 0;
}
GDGameLayer__m_setBackgroundBasicColor_1 :: proc(this: i64, p_basicColor: i64) -> i64 {
    l_basicColor: i64 = p_basicColor;
    jfm := jr_enter();
    jbody: {
        jm_setBackgroundBasicColorP_1((jx(jr_aget(GDGameLayer__uget_initIndexedAnimationInterfaceArrayP(this), 0)) or_break jbody), l_basicColor);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
    }
    return 0;
}
GDGameLayer__m_setText_1 :: proc(this: i64, p_value: i64) -> i64 {
    l_value: i64 = p_value;
    jfm := jr_enter();
    jbody: {
        jm_setText_b_1(this, (jx(jr_strOfLong(l_value)) or_break jbody));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
    }
    return 0;
}
GDGameLayer__m_setText_b_1 :: proc(this: i64, p_text: i64) -> i64 {
    l_text: i64 = p_text;
    jfm := jr_enter();
    jbody: {
        l_textInterface: i64 = jr_own((jr_aget(GDGameLayer__uget_initIndexedAnimationInterfaceArrayP(this), 0))); defer jr_ldrop(&l_textInterface);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if jr_tv(jt(jb(l_text == 0)), jfm) {
            jm_setTextWithOnMeasure_2(l_textInterface, (jx(jgetf_EMPTY_STRING(GDGameLayer__uget_stringUtil(this))) or_break jbody), GDGameLayer__uget_textChangeListener(this));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        } else {
            jm_setTextWithOnMeasure_2(l_textInterface, l_text, GDGameLayer__uget_textChangeListener(this));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
    }
    return 0;
}
GDGameLayer__m_onMeasure_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
        jthrow(RuntimeException__new_0());
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
    return 0;
}
GDGameLayer__m_Text_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
        if jr_tv(jt(GDGameLayer__uget_textEntryActive(this)), jfm) {
            { return jr_ret(GDGameLayer__uget_textEntryValue(this), jfm); }
        }
        l_textInterface: i64 = jr_own((jr_aget(GDGameLayer__uget_initIndexedAnimationInterfaceArrayP(this), 0))); defer jr_ldrop(&l_textInterface);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        { return jr_ret(jm_getText_0(l_textInterface), jfm); }
    return 0;
}
GDGameLayer__m_getDimensionalBehavior_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
        { return jr_ret(GDGameLayer__uget_dimensionalBehavior(this), jfm); }
    return 0;
}
GDGameLayer__m_setValue_1 :: proc(this: i64, p_value: i64) -> i64 {
    l_value: i64 = p_value;
    jfm := jr_enter();
        jthrow(RuntimeException__new_0());
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
    return 0;
}
GDGameLayer__m_Value_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
        jthrow(RuntimeException__new_0());
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
    return 0;
}
GDGameLayer__m_toStringAppend_1 :: proc(this: i64, p_stringBuffer: i64) -> i64 {
    l_stringBuffer: i64 = p_stringBuffer;
    jfm := jr_enter();
    jbody: {
        MultiPlayerGameLayer__m_toStringAppend_1(this, l_stringBuffer);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if jr_tv(jt(jb(GDGameLayer__uget_dimensionalBehavior(this) != 0)), jfm) {
            jm_toString_2((jx(jm_getAnimationBehavior_0(GDGameLayer__uget_dimensionalBehavior(this))) or_break jbody), GDGameLayer__uget_gdObject(this), l_stringBuffer);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
        jm_append_1(l_stringBuffer, (jx(jm_toString_0(GDGameLayer__uget_gdObject(this))) or_break jbody));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
    }
    return 0;
}
GDGameLayer__m_toString_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
        l_stringBuffer: i64 = jr_own(StringMaker__new_0()); defer jr_ldrop(&l_stringBuffer);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_toStringAppend_1(this, l_stringBuffer);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        { return jr_ret(jm_toString_0(l_stringBuffer), jfm); }
    return 0;
}

// jclass MoveProcessor extends Processor
// jfield MoveProcessor jouter gameLayer
// jref MoveProcessor jouter gameLayer
// jouter MoveProcessor GDGameLayer
MoveProcessor__sinit: i64 = 0;
MoveProcessor__clinit :: proc() -> i64 {
    if MoveProcessor__sinit != 0 { return jr_classInitAgain(MoveProcessor__sinit, "org.allbinary.game.layer.GDGameLayer$MoveProcessor"); }
    MoveProcessor__sinit = 1;
    Processor__clinit();
    if jexc != 0 { MoveProcessor__sinit = 2; }
    return 0;
}
MoveProcessor__initFields :: proc(this: i64) -> i64 {
    return 0;
}
MoveProcessor__init_2 :: proc(this: i64, p_jouter: i64, p_gameLayer: i64) -> i64 {
    MoveProcessor__uset_jouter(this, p_jouter);
    l_gameLayer: i64 = p_gameLayer;
    Processor__init_0(this);
    if jexc != 0 { return 0; }
    MoveProcessor__initFields(this);
    jfm := jr_enter();
            MoveProcessor__uset_gameLayer(this, l_gameLayer);
            jr_tpop(jfm);
    return 0;
}
MoveProcessor__new_2 :: proc(p_jouter: i64, p_gameLayer: i64) -> i64 {
    if MoveProcessor__sinit != 1 { MoveProcessor__clinit(); if jexc != 0 { return 0; } }
    this := jnew(jcid_MoveProcessor, jsize_MoveProcessor);
    MoveProcessor__init_2(this, p_jouter, p_gameLayer);
    if jexc != 0 { return 0; }
    return this;
}
MoveProcessor__m_processt_1 :: proc(this: i64, p_timeDelta: i64) -> i64 {
    l_timeDelta: i64 = p_timeDelta;
    jfm := jr_enter();
            jm_move_0(MoveProcessor__uget_gameLayer(this));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
    return 0;
}

// jclass MoveAndUpdateProcessor extends Processor
// jfield MoveAndUpdateProcessor jouter gameLayer
// jref MoveAndUpdateProcessor jouter gameLayer
// jouter MoveAndUpdateProcessor GDGameLayer
MoveAndUpdateProcessor__sinit: i64 = 0;
MoveAndUpdateProcessor__clinit :: proc() -> i64 {
    if MoveAndUpdateProcessor__sinit != 0 { return jr_classInitAgain(MoveAndUpdateProcessor__sinit, "org.allbinary.game.layer.GDGameLayer$MoveAndUpdateProcessor"); }
    MoveAndUpdateProcessor__sinit = 1;
    Processor__clinit();
    if jexc != 0 { MoveAndUpdateProcessor__sinit = 2; }
    return 0;
}
MoveAndUpdateProcessor__initFields :: proc(this: i64) -> i64 {
    return 0;
}
MoveAndUpdateProcessor__init_2 :: proc(this: i64, p_jouter: i64, p_gameLayer: i64) -> i64 {
    MoveAndUpdateProcessor__uset_jouter(this, p_jouter);
    l_gameLayer: i64 = p_gameLayer;
    Processor__init_0(this);
    if jexc != 0 { return 0; }
    MoveAndUpdateProcessor__initFields(this);
    jfm := jr_enter();
            MoveAndUpdateProcessor__uset_gameLayer(this, l_gameLayer);
            jr_tpop(jfm);
    return 0;
}
MoveAndUpdateProcessor__new_2 :: proc(p_jouter: i64, p_gameLayer: i64) -> i64 {
    if MoveAndUpdateProcessor__sinit != 1 { MoveAndUpdateProcessor__clinit(); if jexc != 0 { return 0; } }
    this := jnew(jcid_MoveAndUpdateProcessor, jsize_MoveAndUpdateProcessor);
    MoveAndUpdateProcessor__init_2(this, p_jouter, p_gameLayer);
    if jexc != 0 { return 0; }
    return this;
}
MoveAndUpdateProcessor__m_processt_1 :: proc(this: i64, p_timeDelta: i64) -> i64 {
    l_timeDelta: i64 = p_timeDelta;
    jfm := jr_enter();
            jm_move_0(MoveAndUpdateProcessor__uget_gameLayer(this));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jm_updateGDObject_1(MoveAndUpdateProcessor__uget_gameLayer(this), l_timeDelta);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
    return 0;
}

// jclass GDTextChangeListener extends TextChangeListener
// jfield GDTextChangeListener jouter gameLayer
// jref GDTextChangeListener jouter gameLayer
// jouter GDTextChangeListener GDGameLayer
GDTextChangeListener__sinit: i64 = 0;
GDTextChangeListener__clinit :: proc() -> i64 {
    if GDTextChangeListener__sinit != 0 { return jr_classInitAgain(GDTextChangeListener__sinit, "org.allbinary.game.layer.GDGameLayer$GDTextChangeListener"); }
    GDTextChangeListener__sinit = 1;
    TextChangeListener__clinit();
    if jexc != 0 { GDTextChangeListener__sinit = 2; }
    return 0;
}
GDTextChangeListener__initFields :: proc(this: i64) -> i64 {
    return 0;
}
GDTextChangeListener__init_2 :: proc(this: i64, p_jouter: i64, p_gameLayer: i64) -> i64 {
    GDTextChangeListener__uset_jouter(this, p_jouter);
    l_gameLayer: i64 = p_gameLayer;
    TextChangeListener__init_0(this);
    if jexc != 0 { return 0; }
    GDTextChangeListener__initFields(this);
    jfm := jr_enter();
            GDTextChangeListener__uset_gameLayer(this, l_gameLayer);
            jr_tpop(jfm);
    return 0;
}
GDTextChangeListener__new_2 :: proc(p_jouter: i64, p_gameLayer: i64) -> i64 {
    if GDTextChangeListener__sinit != 1 { GDTextChangeListener__clinit(); if jexc != 0 { return 0; } }
    this := jnew(jcid_GDTextChangeListener, jsize_GDTextChangeListener);
    GDTextChangeListener__init_2(this, p_jouter, p_gameLayer);
    if jexc != 0 { return 0; }
    return this;
}
GDTextChangeListener__m_onMeasure_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
    jbody: {
            if jr_tv(jt(jnot((jx(jgetf_centeredTextBox(GDTextChangeListener__uget_gameLayer(this))) or_break jbody))), jfm) {
                jm_onMeasure_0(GDTextChangeListener__uget_gameLayer(this));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
            }
    }
    return 0;
}

