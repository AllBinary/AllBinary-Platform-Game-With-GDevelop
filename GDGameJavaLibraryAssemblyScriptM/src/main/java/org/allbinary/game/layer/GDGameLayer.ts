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
// package org.allbinary.game.layer
// import javax.microedition.khronos.opengles.GL
// import javax.microedition.lcdui.Graphics
// import org.allbinary.AndroidUtil
// import org.allbinary.game.canvas.GDPathMotion
// import org.allbinary.game.canvas.GDTitleMenu
// import org.allbinary.game.canvas.GDUpgradePicker
// import org.allbinary.game.canvas.GDGamepadTester
// import org.allbinary.game.canvas.GDWeaponHud
// import org.allbinary.game.canvas.GDCharacterSelector
// import org.allbinary.game.canvas.GDQuestUI
// import org.allbinary.game.canvas.GDGameOverDialog
// import org.allbinary.game.canvas.GDDialogueBox
// import org.allbinary.game.canvas.GDFlashTransition
// import org.allbinary.game.canvas.GDRecolorizer
// import org.allbinary.game.canvas.GDSettingsDialog
// import org.allbinary.game.canvas.GDShopDialog
// import javax.microedition.lcdui.NullGraphics
// import org.allbinary.animation.Animation
// import org.allbinary.animation.AnimationInterfaceFactoryInterface
// import org.allbinary.animation.BasicAnimationInterfaceFactoryInterface
// import org.allbinary.animation.IndexedAnimation
// import org.allbinary.animation.IndexedAnimationBehavior
// import org.allbinary.animation.NullIndexedAnimationFactory
// import org.allbinary.animation.NullRotationAnimationFactory
// import org.allbinary.animation.RotationAnimation
// import org.allbinary.animation.text.CustomTextBoxIndexedAnimationFactory
// import org.allbinary.animation.text.TextChangeListener
// import org.allbinary.canvas.Processor
// import org.allbinary.game.combat.CombatBaseBehavior
// import org.allbinary.game.combat.damage.DamageableBaseBehavior
// import org.allbinary.game.combat.destroy.GDDestroyableSimpleBehavior
// import org.allbinary.game.layout.GDObject
// import org.allbinary.game.layout.GDVideoTimeline
// import org.allbinary.game.identification.Group
// import org.allbinary.game.multiplayer.layer.MultiPlayerGameLayer
// import org.allbinary.game.multiplayer.layer.RemoteInfo
// import org.allbinary.game.physics.velocity.VelocityProperties
// import org.allbinary.game.physics.velocity.DragVelocityBehavior
// import org.allbinary.game.physics.velocity.VelocityBehaviorBase
// import org.allbinary.graphics.Rectangle
// import org.allbinary.graphics.color.BasicColor
// import org.allbinary.image.opengles.OpenGLSurfaceChangedInterface
// import org.allbinary.logic.string.StringMaker
// import org.allbinary.logic.math.ScaleFactorFactory
// import org.allbinary.logic.string.StringUtil
// import org.allbinary.math.FrameUtil
// import org.allbinary.media.ScaleProperties
// import org.allbinary.util.BasicArrayList
// import org.allbinary.util.BasicArrayListD
// import org.allbinary.view.ViewPosition
// import org.allbinary.view.ViewPositionBase
// import org.allbinary.animation.text.TextInterface
// import org.allbinary.graphics.color.BasicColorFactory

@global export class GDGameLayer extends MultiPlayerGameLayer {

    jclassName(): string {
        return "org.allbinary.game.layer.GDGameLayer";
    }

    @lazy static jclinitDone: bool = false;

    static jclinit(): void {
        if (GDGameLayer.jclinitDone) return;
        const jsaved = JThrowable.take(); GDGameLayer.jclinitRun(); if (jsaved !== null) JThrowable.pending = jsaved;
    }
    static jclinitRun(): void {
        GDGameLayer.jclinitDone = true;
        GDGameLayer.jclinit_NO_TILE_SURFACES(); if (JThrowable.pending !== null) return;
        GDGameLayer.jclinit_NO_WORLD_IMAGE(); if (JThrowable.pending !== null) return;
        GDGameLayer.jclinit_SHARED_FRAME_FACTORY(); if (JThrowable.pending !== null) return;
        GDGameLayer.jclinit_NO_EMITTERS(); if (JThrowable.pending !== null) return;
    }
    @lazy static readonly HACK_ANIMATION_NAME: string | null = "ttack";
    @lazy static jv_NO_TILE_SURFACES: StaticArray<i32> | null = null;
    static get NO_TILE_SURFACES(): StaticArray<i32> | null {
        GDGameLayer.jclinit();
        return GDGameLayer.jv_NO_TILE_SURFACES;
    }
    static set NO_TILE_SURFACES(value: StaticArray<i32> | null) {
        GDGameLayer.jclinit();
        GDGameLayer.jv_NO_TILE_SURFACES = value;
    }
    static jclinit_NO_TILE_SURFACES(): void {
        GDGameLayer.jv_NO_TILE_SURFACES = new StaticArray<i32>(0);
    }
    @lazy static jv_NO_WORLD_IMAGE: StaticArray<GDWorldImage | null> | null = null;
    static get NO_WORLD_IMAGE(): StaticArray<GDWorldImage | null> | null {
        GDGameLayer.jclinit();
        return GDGameLayer.jv_NO_WORLD_IMAGE;
    }
    static set NO_WORLD_IMAGE(value: StaticArray<GDWorldImage | null> | null) {
        GDGameLayer.jclinit();
        GDGameLayer.jv_NO_WORLD_IMAGE = value;
    }
    static jclinit_NO_WORLD_IMAGE(): void {
        GDGameLayer.jv_NO_WORLD_IMAGE = new StaticArray<GDWorldImage | null>(0);
    }
    @lazy static jv_SHARED_FRAME_FACTORY: StaticArray<AnimationInterfaceFactoryInterface | null> | null = null;
    static get SHARED_FRAME_FACTORY(): StaticArray<AnimationInterfaceFactoryInterface | null> | null {
        GDGameLayer.jclinit();
        return GDGameLayer.jv_SHARED_FRAME_FACTORY;
    }
    static set SHARED_FRAME_FACTORY(value: StaticArray<AnimationInterfaceFactoryInterface | null> | null) {
        GDGameLayer.jclinit();
        GDGameLayer.jv_SHARED_FRAME_FACTORY = value;
    }
    static jclinit_SHARED_FRAME_FACTORY(): void {
        GDGameLayer.jv_SHARED_FRAME_FACTORY = StaticArray.fromArray<AnimationInterfaceFactoryInterface | null>([NullRotationAnimationFactory.getFactoryInstance()]);
    }
    @lazy static jv_NO_EMITTERS: StaticArray<GDParticleEmitter | null> | null = null;
    static get NO_EMITTERS(): StaticArray<GDParticleEmitter | null> | null {
        GDGameLayer.jclinit();
        return GDGameLayer.jv_NO_EMITTERS;
    }
    static set NO_EMITTERS(value: StaticArray<GDParticleEmitter | null> | null) {
        GDGameLayer.jclinit();
        GDGameLayer.jv_NO_EMITTERS = value;
    }
    static jclinit_NO_EMITTERS(): void {
        GDGameLayer.jv_NO_EMITTERS = new StaticArray<GDParticleEmitter | null>(0);
    }
    static readonly MAX_ANDROID_SPRITE_EDGE: i32 = 2048;
    stringUtil: StringUtil | null = null;
    frameUtil: FrameUtil | null = null;
    scaleFactorFactory: ScaleFactorFactory | null = null;
    SCALE_FACTOR: i32 = 0;
    SCALE_FACTOR2: i32 = 0;
    quarterWidth: i32 = 0;
    quarterHeight: i32 = 0;
    combatBaseBehaviorP: CombatBaseBehavior | null = null;
    initIndexedAnimationInterfaceArrayP: StaticArray<IndexedAnimation | null> | null = null;
    indexedAnimationInterfaceArrayP: StaticArray<IndexedAnimation | null> | null = null;
    resetAnimationBehavior: ResetAnimationBehavior | null = null;
    velocityInterface: VelocityProperties | null = null;
    realX: i64 = 0;
    realY: i64 = 0;
    dimensionalBehavior: GDTwodBehavior | null = null;
    gameLayerList: BasicArrayList | null = null;
    gameLayerDestroyedList: BasicArrayList | null = null;
    behaviorList: BasicArrayList | null = null;
    rectangleArrayOfArrays: StaticArray<StaticArray<Rectangle | null> | null> | null = null;
    linkedGDGameLayerList: BasicArrayList | null = null;
    tileSurfaces: StaticArray<i32> | null = null;
    spriteMask: GDGameLayer | null = null;
    maskSource: bool = false;
    assignment: i32 = 0;
    maskAssignment: i32 = 0;
    bitmapText: GDBitmapText | null = null;
    rectanglePath: GDRectanglePath | null = null;
    strokeSurface: GDStrokeSurface | null = null;
    abilities: GDAbilityBar | null = null;
    score_f: f64 = 0.0;
    viewControl: GDViewControl | null = null;
    field: GDMarchingField | null = null;
    fieldMask: GDMarchingField | null = null;
    barMaximum: i32 = 0;
    barValue_f: f64 = 0.0;
    scrollView: GDScrollView | null = null;
    buttonEffect: GDButtonEffect | null = null;
    styledText: GDRichText | null = null;
    pathOverlay: GDPathMotion | null = null;
    emitters: StaticArray<GDParticleEmitter | null> | null = null;
    tiledImage: bool = false;
    mirrored: bool = false;
    unitWidth: i32 = 0;
    fullWidth: i32 = 0;
    panelMargins: StaticArray<i32> | null = null;
    panelTiled: bool = false;
    textureOffsetX: f64 = 0.0;
    textureOffsetY: f64 = 0.0;
    worldImage: StaticArray<GDWorldImage | null> | null = null;
    recolorizer: GDRecolorizer | null = null;
    skeleton: GDSkeletalSprite | null = null;
    tiledScene: GDTiledScene | null = null;
    grid: GDMutableGrid | null = null;
    pathFrame_f: bool = false;
    pathOriginX: f64 = 0.0;
    pathOriginY: f64 = 0.0;
    hasPathBox_f: bool = false;
    pathLeft: f64 = 0.0;
    pathTop: f64 = 0.0;
    pathRight: f64 = 0.0;
    pathBottom: f64 = 0.0;
    sliderAngle: i32 = 0;
    viewOriginX: i32 = 0;
    renderView: GDRenderView | null = null;
    lightMap: GDLightMap | null = null;
    selector: GDLevelSelector | null = null;
    minimap: GDMinimap | null = null;
    chatBubble: GDChatBubble | null = null;
    viewOriginY: i32 = 0;
    viewZoom: f64 = 0.0;
    spriteRasterWidth: i32 = 0;
    spriteRasterHeight: i32 = 0;
    projectWidth: bool = false;
    titleMenu: GDTitleMenu | null = null;
    upgradePicker: GDUpgradePicker | null = null;
    gamepadTester: StaticArray<GDGamepadTester | null> | null = null;
    weaponHud: GDWeaponHud | null = null;
    characterSelector: GDCharacterSelector | null = null;
    questPanel: Panel | null = null;
    gameOverDialog: GDGameOverDialog | null = null;
    dialogueBox: GDDialogueBox | null = null;
    transition: StaticArray<GDFlashTransition | null> | null = null;
    dialog: GDSettingsDialog | null = null;
    shop: GDShopDialog | null = null;
    floatingLabel: string | null = null;
    sceneLayerVisible: bool = false;
    gdObject: GDObject | null = null;
    primitiveDrawing: Animation | null = null;
    scalableProcessor: ScalableBaseProcessor | null = null;
    moveProcessor: Processor | null = null;
    processor: Processor | null = null;
    velocityBehavior: VelocityBehaviorBase | null = null;
    centeredTextBox: bool = false;
    textChangeListener: TextChangeListener | null = null;
    placementX: i32 = 0;
    placementY: i32 = 0;
    hasPlacement: bool = false;
    timedAnimation: i32 = 0;
    animationPaused: bool = false;
    pausedFrame: i32 = 0;
    singleFrameElapsed: i64 = 0;
    singleFrameDuration: i32 = 0;
    textEntryActive: bool = false;
    textEntryValue: string | null = null;

    jfields_GDGameLayer(): void {
    this.stringUtil = StringUtil.getInstance();
    this.frameUtil = FrameUtil.getInstance();
    this.scaleFactorFactory = ScaleFactorFactory.getInstance();
    this.SCALE_FACTOR = this.scaleFactorFactory!.DEFAULT_SCALE_FACTOR;
    this.SCALE_FACTOR2 = this.SCALE_FACTOR * 2;
    this.quarterWidth = (this.getHalfWidth() >> 1) - 1;
    this.quarterHeight = (this.getHalfHeight() >> 1) - 1;
    
    
    this.indexedAnimationInterfaceArrayP = NullIndexedAnimationFactory.NULL_INDEXED_ANIMATION_ARRAY;
    this.resetAnimationBehavior = null;
    
    this.realX = 0;
    this.realY = 0;
    
    
    
    
    
    this.linkedGDGameLayerList = new BasicArrayListD().jinit_BasicArrayListD_0();
    this.tileSurfaces = GDGameLayer.NO_TILE_SURFACES;
    this.spriteMask = this;
    this.maskSource = false;
    this.assignment = 0;
    this.maskAssignment = 0;
    this.bitmapText = GDBitmapText.EMPTY;
    this.rectanglePath = GDRectanglePath.EMPTY;
    this.strokeSurface = GDStrokeSurface.EMPTY;
    this.abilities = GDAbilityBar.EMPTY;
    this.score_f = 0.0;
    this.viewControl = GDViewControl.EMPTY;
    this.field = GDMarchingField.EMPTY;
    this.fieldMask = GDMarchingField.EMPTY;
    this.barMaximum = 0;
    this.barValue_f = 0.0;
    this.scrollView = GDScrollView.EMPTY;
    this.buttonEffect = GDButtonEffect.EMPTY;
    this.styledText = GDRichText.NONE;
    this.pathOverlay = GDPathMotion.EMPTY;
    this.emitters = GDGameLayer.NO_EMITTERS;
    this.tiledImage = false;
    this.mirrored = false;
    this.unitWidth = 0;
    this.fullWidth = 0;
    this.panelMargins = new StaticArray<i32>(0);
    this.panelTiled = false;
    this.textureOffsetX = 0.0;
    this.textureOffsetY = 0.0;
    this.worldImage = GDGameLayer.NO_WORLD_IMAGE;
    this.recolorizer = GDRecolorizer.EMPTY;
    this.skeleton = GDSkeletalSprite.EMPTY;
    this.tiledScene = GDTiledScene.EMPTY;
    this.grid = GDMutableGrid.EMPTY;
    this.pathFrame_f = false;
    this.pathOriginX = 0.0;
    this.pathOriginY = 0.0;
    this.hasPathBox_f = false;
    this.pathLeft = 0.0;
    this.pathTop = 0.0;
    this.pathRight = 0.0;
    this.pathBottom = 0.0;
    this.sliderAngle = 0;
    this.viewOriginX = 0;
    this.renderView = GDRenderView.EMPTY;
    this.lightMap = GDLightMap.NONE;
    this.selector = GDLevelSelector.NONE;
    this.minimap = GDMinimap.NONE;
    this.chatBubble = GDChatBubble.NONE;
    this.viewOriginY = 0;
    this.viewZoom = 1.0;
    this.spriteRasterWidth = 0;
    this.spriteRasterHeight = 0;
    
    this.titleMenu = GDTitleMenu.EMPTY;
    this.upgradePicker = GDUpgradePicker.EMPTY;
    this.gamepadTester = GDGamepadTester.NONE;
    this.weaponHud = GDWeaponHud.EMPTY;
    this.characterSelector = GDCharacterSelector.EMPTY;
    this.questPanel = GDQuestUI.Panel!.EMPTY;
    this.gameOverDialog = GDGameOverDialog.EMPTY;
    this.dialogueBox = GDDialogueBox.EMPTY;
    this.transition = GDFlashTransition.NONE;
    this.dialog = GDSettingsDialog.EMPTY;
    this.shop = GDShopDialog.EMPTY;
    this.floatingLabel = "";
    this.sceneLayerVisible = true;
    
    
    this.scalableProcessor = ScalableBaseProcessor.getInstance();
    this.moveProcessor = new MoveProcessor().jwithOuter_MoveProcessor(this).jinit_MoveProcessor_1(this);
    this.processor = this.moveProcessor;
    this.velocityBehavior = DragVelocityBehavior.instance;
    this.centeredTextBox = false;
    this.textChangeListener = new GDTextChangeListener().jwithOuter_GDTextChangeListener(this).jinit_GDTextChangeListener_1(this);
    this.placementX = 0;
    this.placementY = 0;
    this.hasPlacement = false;
    this.timedAnimation = -1;
    
    this.pausedFrame = 0;
    this.singleFrameElapsed = 0;
    this.singleFrameDuration = 0;
    this.textEntryActive = false;
    this.textEntryValue = "";
    }
    

    clipToSprite(source: GDGameLayer | null, anchorX: f64, anchorY: f64): void {
        if (JThrowable.pending !== null) return;
        if (source == this) {
            return;
        }
        this.spriteMask = source;
        this.maskAssignment = source!.assignment;
        source!.maskSource = true;
        source!.gdObject!.maskAnchorX = anchorX;
        source!.gdObject!.maskAnchorY = anchorY;
    }
    

    initPathDrawing_4(absolute: bool, fill: i32, outline: i32, thickness: i32): void {
        if (JThrowable.pending !== null) return;
        this.initPathDrawing_5(absolute, fill, outline, thickness, true); if (JThrowable.pending !== null) return;
    }
    

    initPathDrawing_5(absolute: bool, fill: i32, outline: i32, thickness: i32, clearBetweenFrames: bool): void {
        if (JThrowable.pending !== null) return;
        let drawing: GDPrimitiveDrawing | null = new GDPrimitiveDrawing().jinit_GDPrimitiveDrawing_0(); if (JThrowable.pending !== null) return;
        drawing!.clearBetweenFrames = clearBetweenFrames;
        drawing!.absolute = absolute;
        drawing!.color(true, fill); if (JThrowable.pending !== null) return;
        drawing!.color(false, outline); if (JThrowable.pending !== null) return;
        drawing!.outlineSize = thickness;
        this.primitiveDrawing = drawing;
    }
    

    initRectanglePath(width: f64, height: f64, horizontal: f64, vertical: f64, clockwise: bool, corner: string | null, easing: string | null): void {
        if (JThrowable.pending !== null) return;
        { const jt = new GDRectanglePath().jinit_GDRectanglePath_8(this, width, height, horizontal, vertical, clockwise, corner, easing); if (JThrowable.pending !== null) return; this.rectanglePath = jt; }; if (JThrowable.pending !== null) return;
    }
    

    static rectangleCoordinate(owners: BasicArrayList | null, property: string | null): i32 {
        if (JThrowable.pending !== null) return 0;
        if (owners!.size() == 0) { if (JThrowable.pending !== null) return 0;
            return 0;
        } if (JThrowable.pending !== null) return 0;
        let owner: GDGameLayer | null = changetype<GDGameLayer | null>(owners!.get(0)); if (JThrowable.pending !== null) return 0;
        return (<i32>(JMath.round(owner!.rectanglePath!.value(property))));
    }
    

    initAbilityBar(atlas: string | null, names: string | null, width: i32, height: i32, x: i32, y: i32, size: i32, spacing: i32, vertical: bool, keys: bool): void {
        if (JThrowable.pending !== null) return;
        { const jt = new GDAbilityBar().jinit_GDAbilityBar_10(atlas, names, width, height, x, y, size, spacing, vertical, keys); if (JThrowable.pending !== null) return; this.abilities = jt; }; if (JThrowable.pending !== null) return;
        this.gdObject!.updateSize(width, height); if (JThrowable.pending !== null) return;
        this.setWidth(width); if (JThrowable.pending !== null) return;
        this.setHeight(height); if (JThrowable.pending !== null) return;
    }
    

    control(): GDViewControl | null {
        if (JThrowable.pending !== null) return null;
        if (this.viewControl == GDViewControl.EMPTY) {
            { const jt = new GDViewControl().jinit_GDViewControl_0(); if (JThrowable.pending !== null) return null; this.viewControl = jt; }; if (JThrowable.pending !== null) return null;
        } if (JThrowable.pending !== null) return null;
        return this.viewControl;
    }
    

    initField(width: i32, height: i32, cellWidth: i32, cellHeight: i32): void {
        if (JThrowable.pending !== null) return;
        { const jt = new GDMarchingField().jinit_GDMarchingField_4(width, height, cellWidth, cellHeight); if (JThrowable.pending !== null) return; this.field = jt; }; if (JThrowable.pending !== null) return;
    }
    

    initResourceBar(maximum: i32, value: f64): void {
        if (JThrowable.pending !== null) return;
        this.barMaximum = maximum;
        this.setBarValue(value); if (JThrowable.pending !== null) return;
    }
    

    barValue(): f64 {
        return this.barValue_f;
    }
    

    setBarValue(value: f64): void {
        if (JThrowable.pending !== null) return;
        { const jt = JMath.max(0, JMath.min(value, this.barMaximum)); if (JThrowable.pending !== null) return; this.barValue_f = jt; }; if (JThrowable.pending !== null) return;
        let frame: i32 = (<i32>(JMath.round(this.barValue_f))); if (JThrowable.pending !== null) return;
        if (this.gdObject!.setAnimationByIndex(frame)) { if (JThrowable.pending !== null) return;
            this.resetAnimation(); if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
    }
    

    score(): f64 {
        return this.score_f;
    }
    

    setScore(value: f64): void {
        if (JThrowable.pending !== null) return;
        this.score_f = value;
        this.bitmapText!.setText(jstr("@") + jstr(((value == (<f64>(JMath.toLong(value))) ? JLong.toString1(JMath.toLong(value)) : JDouble.toString1(value))))); if (JThrowable.pending !== null) return;
    }
    

    initScore(asset: string | null, metrics: string | null, width: i32, height: i32, rgb: i32, value: f64): void {
        if (JThrowable.pending !== null) return;
        this.initBitmapText(asset, metrics, 1.0, 0, 0xffffff, ""); if (JThrowable.pending !== null) return;
        this.bitmapText!.colorGlyphs("0123456789-.", rgb); if (JThrowable.pending !== null) return;
        this.gdObject!.updateSize(width, height); if (JThrowable.pending !== null) return;
        this.setWidth(width); if (JThrowable.pending !== null) return;
        this.setHeight(height); if (JThrowable.pending !== null) return;
        this.setScore(value); if (JThrowable.pending !== null) return;
    }
    

    initScrollView(asset: string | null, width: i32, height: i32, track: i32, thumb: i32): void {
        if (JThrowable.pending !== null) return;
        { const jt = new GDScrollView().jinit_GDScrollView_5(asset, width, height, track, thumb); if (JThrowable.pending !== null) return; this.scrollView = jt; }; if (JThrowable.pending !== null) return;
        this.gdObject!.updateSize(width, height); if (JThrowable.pending !== null) return;
        this.setWidth(width); if (JThrowable.pending !== null) return;
        this.setHeight(height); if (JThrowable.pending !== null) return;
    }
    

    textStyle(): GDRichText | null {
        if (JThrowable.pending !== null) return null;
        if (this.styledText == GDRichText.NONE) {
            { const jt = new GDRichText().jinit_GDRichText_0(); if (JThrowable.pending !== null) return null; this.styledText = jt; }; if (JThrowable.pending !== null) return null;
        } if (JThrowable.pending !== null) return null;
        return this.styledText;
    }
    

    setTextGeometry(width: i32, height: i32): void {
        if (JThrowable.pending !== null) return;
        this.gdObject!.updateSize(width, height); if (JThrowable.pending !== null) return;
        this.setWidth(width); if (JThrowable.pending !== null) return;
        this.setHeight(height); if (JThrowable.pending !== null) return;
    }
    

    initBitmapText(image: string | null, metrics: string | null, scale: f64, wrap: i32, tint: i32, initial: string | null): void {
        if (JThrowable.pending !== null) return;
        if (this.bitmapText == GDBitmapText.EMPTY) {
            { const jt = new GDBitmapText().jinit_GDBitmapText_6(image, metrics, scale, wrap, tint, initial); if (JThrowable.pending !== null) return; this.bitmapText = jt; }; if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
    }
    

    reflect(source: GDGameLayer | null, x: i32, y: i32, opacity: i32): void {
        if (JThrowable.pending !== null) return;
        this.mirrored = true;
        let original: GDObject | null = source!.gdObject;
        this.gdObject!.zOrder = original!.zOrder - 1;
        this.setPosition(x, y, this.gdObject!.zOrder); if (JThrowable.pending !== null) return;
        { const jo = this.gdObject; const jt = JMath.max(0, JMath.min(255, opacity)); if (JThrowable.pending !== null) return; jo!.opacity = jt; }; if (JThrowable.pending !== null) return;
        this.gdObject!.scaleX = original!.scaleX;
        if (original!.animation < this.initIndexedAnimationInterfaceArrayP!.length) {
            this.gdObject!.animation = original!.animation;
            jnp(JArrays.get(this.initIndexedAnimationInterfaceArrayP, original!.animation)).setFrame(jnp(JArrays.get(source!.initIndexedAnimationInterfaceArrayP, original!.animation)).getFrame()); if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
        this.gdObject!.setAngle_2((<i16>(-original!.Angle_0())), this); if (JThrowable.pending !== null) return;
        this.updateGDObject(0); if (JThrowable.pending !== null) return;
    }
    

    configureUnits(unitWidth: i32, width: i32, height: i32): void {
        if (JThrowable.pending !== null) return;
        if (this.unitWidth == 0) {
            this.unitWidth = unitWidth;
            this.fullWidth = width;
            this.gdObject!.updateSize(width, height); if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
    }
    

    setUnits(value: f64): void {
        if (JThrowable.pending !== null) return;
        if (this.unitWidth > 0) {
            this.gdObject!.updateSize((<i32>(JMath.max(0, JMath.min(this.fullWidth, value * (<f64>(this.unitWidth)))))), this.gdObject!.height); if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
    }
    

    configurePanel(left: i32, top: i32, right: i32, bottom: i32, tiled: bool): void {
        if (JThrowable.pending !== null) return;
        if (this.panelMargins!.length == 0) {
            this.panelMargins = StaticArray.fromArray<i32>([left, top, right, bottom]);
            this.panelTiled = tiled;
        }
    }
    

    initGrid(image: string | null, atlas: string | null, columns: i32, rows: i32, size: i32, cells: string | null, solid: string | null): void {
        if (JThrowable.pending !== null) return;
        { const jt = StaticArray.fromArray<GDWorldImage | null>([new GDWorldImage().jinit_GDWorldImage_1_String(image)]); if (JThrowable.pending !== null) return; this.worldImage = jt; }; if (JThrowable.pending !== null) return;
        { const jt = new GDMutableGrid().jinit_GDMutableGrid_7(this, atlas, columns, rows, size, cells, solid); if (JThrowable.pending !== null) return; this.grid = jt; }; if (JThrowable.pending !== null) return;
    }
    

    initTiledScene(image: string | null, map: string | null, mode: string | null, index: i32, fps: f64, speed: f64): void {
        if (JThrowable.pending !== null) return;
        { const jt = StaticArray.fromArray<GDWorldImage | null>([new GDWorldImage().jinit_GDWorldImage_1_String(image)]); if (JThrowable.pending !== null) return; this.worldImage = jt; }; if (JThrowable.pending !== null) return;
        { const jt = new GDTiledScene().jinit_GDTiledScene_5(map, mode, index, fps, speed); if (JThrowable.pending !== null) return; this.tiledScene = jt; }; if (JThrowable.pending !== null) return;
    }
    

    pathBox(x1: i32, y1: i32, x2: i32, y2: i32): void {
        if (JThrowable.pending !== null) return;
        let sx: f64 = JMath.abs(this.gdObject!.scaleX); if (JThrowable.pending !== null) return;
        let sy: f64 = JMath.abs(this.gdObject!.scaleY); if (JThrowable.pending !== null) return;
        { const jt = (JMath.min(x1, x2) - this.pathOriginX) * sx; if (JThrowable.pending !== null) return; this.pathLeft = jt; }; if (JThrowable.pending !== null) return;
        { const jt = (JMath.min(y1, y2) - this.pathOriginY) * sy; if (JThrowable.pending !== null) return; this.pathTop = jt; }; if (JThrowable.pending !== null) return;
        { const jt = (JMath.max(x1, x2) - this.pathOriginX) * sx; if (JThrowable.pending !== null) return; this.pathRight = jt; }; if (JThrowable.pending !== null) return;
        { const jt = (JMath.max(y1, y2) - this.pathOriginY) * sy; if (JThrowable.pending !== null) return; this.pathBottom = jt; }; if (JThrowable.pending !== null) return;
        this.hasPathBox_f = true;
    }
    

    hasPathBox(): bool {
        if (JThrowable.pending !== null) return false;
        return this.hasPathBox_f && (<i32>(this.gdObject!.Angle_0())) == 0;
    }
    

    pathContact(other: GDGameLayer | null): bool {
        if (JThrowable.pending !== null) return false;
        return this.getXP() + this.pathRight >= other!.getXP() + other!.pathLeft && other!.getXP() + other!.pathRight >= this.getXP() + this.pathLeft && this.getYP() + this.pathBottom >= other!.getYP() + other!.pathTop && other!.getYP() + other!.pathBottom >= this.getYP() + this.pathTop;
    }
    

    hasPathOrigin(): bool {
        return this.pathFrame_f && (this.pathOriginX != 0.0 || this.pathOriginY != 0.0);
    }
    

    spriteOriginX(): i32 {
        if (JThrowable.pending !== null) return 0;
        return (<i32>(JMath.round(this.pathOriginX * JMath.abs(this.gdObject!.scaleX))));
    }
    

    spriteOriginY(): i32 {
        if (JThrowable.pending !== null) return 0;
        return (<i32>(JMath.round(this.pathOriginY * JMath.abs(this.gdObject!.scaleY))));
    }
    

    pathContains(x: i32, y: i32): bool {
        if (JThrowable.pending !== null) return false;
        let sx: f64 = JMath.abs(this.gdObject!.scaleX); if (JThrowable.pending !== null) return false;
        let sy: f64 = JMath.abs(this.gdObject!.scaleY); if (JThrowable.pending !== null) return false;
        let dx: f64 = x - this.getXP() + this.pathOriginX * sx; if (JThrowable.pending !== null) return false;
        let dy: f64 = y - this.getYP() + this.pathOriginY * sy; if (JThrowable.pending !== null) return false;
        return dx >= 0.0 && dx < (<f64>(this.gdObject!.width)) * sx && dy >= 0.0 && dy < (<f64>(this.gdObject!.height)) * sy;
    }
    

    pathFrame(frame: StaticArray<GDWorldImage | null> | null, originX: f64, originY: f64): void {
        if (JThrowable.pending !== null) return;
        this.hasPathBox_f = false;
        this.worldImage = frame;
        this.pathFrame_f = true;
        this.pathOriginX = originX;
        this.pathOriginY = originY;
    }
    

    setSliderAngle(angle: i32): void {
        if (JThrowable.pending !== null) return;
        { const jt = (jnp<GDCameraProjection | null>(GDCameraProjection.getInstance()).supportsSliderRotation() ? angle : 0); if (JThrowable.pending !== null) return; this.sliderAngle = jt; }; if (JThrowable.pending !== null) return;
    }
    

    sliderCoordinate(x: i32, y: i32, horizontal: bool): i32 {
        if (JThrowable.pending !== null) return 0;
        if (this.sliderAngle == 0) {
            return (horizontal ? x : y);
        }
        let centerX: f64 = (this.getXP() + this.getX2()) * 0.5; if (JThrowable.pending !== null) return 0;
        let centerY: f64 = (this.getYP() + this.getY2()) * 0.5; if (JThrowable.pending !== null) return 0;
        let angle: f64 = JMath.toRadians(this.sliderAngle); if (JThrowable.pending !== null) return 0;
        let dx: f64 = (<f64>(x)) - centerX;
        let dy: f64 = (<f64>(y)) - centerY;
        return (<i32>(JMath.round((horizontal ? centerX + dx * JMath.cos(angle) + dy * JMath.sin(angle) : centerY - dx * JMath.sin(angle) + dy * JMath.cos(angle)))));
    }
    

    initSelector(resource: string | null, total: i32, unlocked: i32, showStars: bool, positions: StaticArray<i32> | null): void {
        if (JThrowable.pending !== null) return;
        if (this.selector == GDLevelSelector.NONE) {
            { const jt = new GDLevelSelector().jinit_GDLevelSelector_5(resource, total, unlocked, showStars, positions); if (JThrowable.pending !== null) return; this.selector = jt; }; if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
    }
    

    beginMap(follow: bool, round: bool, rotate: bool, padding: f64, range: f64, speed: f64, left: f64, top: f64, areaWidth: f64, areaHeight: f64, shiftX: i32, shiftY: i32, elapsed: i64): void {
        if (JThrowable.pending !== null) return;
        if (this.minimap == GDMinimap.NONE) {
            { const jt = new GDMinimap().jinit_GDMinimap_0(); if (JThrowable.pending !== null) return; this.minimap = jt; }; if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
        this.minimap!.begin(this, follow, round, rotate, padding, range, speed, left, top, areaWidth, areaHeight, shiftX, shiftY, elapsed); if (JThrowable.pending !== null) return;
    }
    

    configureCharacterSelector(labels: StaticArray<string | null> | null, bounds: StaticArray<i32> | null, animations: StaticArray<StaticArray<string | null> | null> | null): void {
        if (JThrowable.pending !== null) return;
        this.gdObject!.updateSize(JArrays.get(bounds, 0), JArrays.get(bounds, 1)); if (JThrowable.pending !== null) return;
        this.updateSize(); if (JThrowable.pending !== null) return;
        { const jt = new GDCharacterSelector().jinit_GDCharacterSelector_3(labels, bounds, animations); if (JThrowable.pending !== null) return; this.characterSelector = jt; }; if (JThrowable.pending !== null) return;
    }
    

    configureWeaponHud(width: i32, height: i32, hotkeys: bool): void {
        if (JThrowable.pending !== null) return;
        this.gdObject!.width = width;
        this.gdObject!.height = height;
        { const jt = new GDWeaponHud().jinit_GDWeaponHud_3(width, height, hotkeys); if (JThrowable.pending !== null) return; this.weaponHud = jt; }; if (JThrowable.pending !== null) return;
    }
    

    configureUpgradePicker(title: string | null, subtitle: string | null, rerollText: string | null, rerolls: i32, spacing: i32, pause: bool, darken: bool, escape: bool): void {
        if (JThrowable.pending !== null) return;
        { const jt = new GDUpgradePicker().jinit_GDUpgradePicker_8(title, subtitle, rerollText, rerolls, spacing, pause, darken, escape); if (JThrowable.pending !== null) return; this.upgradePicker = jt; }; if (JThrowable.pending !== null) return;
    }
    

    configureCenteredText(width: i32, height: i32): void {
        if (JThrowable.pending !== null) return;
        this.centeredTextBox = true;
        this.gdObject!.width = width;
        this.gdObject!.height = height;
        this.updateSize(); if (JThrowable.pending !== null) return;
    }
    

    hitTop(): i32 {
        if (JThrowable.pending !== null) return 0;
        return this.getYP() - ((this.centeredTextBox ? this.gdObject!.height / 2 : 0));
    }
    

    hitBottom(): i32 {
        if (JThrowable.pending !== null) return 0;
        return this.getY2() - ((this.centeredTextBox ? this.gdObject!.height / 2 : 0));
    }
    

    configureTextBackdrop(resource: string | null): void {
        if (JThrowable.pending !== null) return;
        jnp<GDCameraProjection | null>(GDCameraProjection.getInstance()).textBackdrop(this, resource); if (JThrowable.pending !== null) return;
    }
    

    jinit_GDGameLayer_16(primitiveDrawing: Animation | null, gameLayerList: BasicArrayList | null, gameLayerDestroyedList: BasicArrayList | null, behaviorList: BasicArrayList | null, velocityInterface: VelocityProperties | null, remoteInfo: RemoteInfo | null, groupInterface: StaticArray<Group | null> | null, gdName: string | null, animationInterfaceFactoryInterfaceArray: StaticArray<AnimationInterfaceFactoryInterface | null> | null, proceduralAnimationInterfaceFactoryInterfaceArray: StaticArray<BasicAnimationInterfaceFactoryInterface | null> | null, layerInfo: Rectangle | null, rectangleArrayOfArrays: StaticArray<StaticArray<Rectangle | null> | null> | null, viewPosition: ViewPosition | null, gdObject: GDObject | null, animationBehavior: GDAnimationBehaviorBase | null, rotationAdjustment: bool): GDGameLayer {
        if (JThrowable.pending !== null) return this;
        super.jinit_MultiPlayerGameLayer_5(remoteInfo, groupInterface, gdName, layerInfo, viewPosition);
        this.jfields_GDGameLayer();
        this.primitiveDrawing = primitiveDrawing;
        this.gameLayerList = gameLayerList;
        this.gameLayerDestroyedList = gameLayerDestroyedList;
        this.behaviorList = behaviorList;
        this.gdObject = gdObject;
        this.animationPaused = false;
        this.projectWidth = false;
        this.velocityInterface = velocityInterface;
        this.initPositionXYZ(this.gdObject!.xP, this.gdObject!.yP, this.gdObject!.zOrder); if (JThrowable.pending !== null) return this;
        this.initPosition(); if (JThrowable.pending !== null) return this;
        this.worldImage = gdObject!.sharedFrame;
        let factories: StaticArray<AnimationInterfaceFactoryInterface | null> | null = (this.worldImage!.length == 0 ? animationInterfaceFactoryInterfaceArray : GDGameLayer.SHARED_FRAME_FACTORY);
        let size: i32 = factories!.length;
        let spriteProjection: GDCameraProjection | null = GDCameraProjection.getInstance(); if (JThrowable.pending !== null) return this;
        let rasterLimit: i32 = (AndroidUtil.isAndroid() ? GDGameLayer.MAX_ANDROID_SPRITE_EDGE : JInteger.MAX_VALUE); if (JThrowable.pending !== null) return this;
        let targetWidth: i32 = this.gdObject!.Width(NullGraphics.NULL_GRAPHICS); if (JThrowable.pending !== null) return this;
        let targetHeight: i32 = this.gdObject!.Height(NullGraphics.NULL_GRAPHICS); if (JThrowable.pending !== null) return this;
        let longestSide: i32 = JMath.max(targetWidth, targetHeight); if (JThrowable.pending !== null) return this;
        if (longestSide > rasterLimit && targetWidth > 0 && targetHeight > 0) {
            { const jt = JMath.max(1, (<i32>((jldiv(<i64>((<i64>(targetWidth)) * (<i64>(rasterLimit))), <i64>((<i64>(longestSide)))))))); if (JThrowable.pending !== null) return this; this.spriteRasterWidth = jt; }; if (JThrowable.pending !== null) return this;
            { const jt = JMath.max(1, (<i32>((jldiv(<i64>((<i64>(targetHeight)) * (<i64>(rasterLimit))), <i64>((<i64>(longestSide)))))))); if (JThrowable.pending !== null) return this; this.spriteRasterHeight = jt; }; if (JThrowable.pending !== null) return this;
        } else {
            this.spriteRasterWidth = 0;
            this.spriteRasterHeight = 0;
        } if (JThrowable.pending !== null) return this;
        for (let index: i32 = 0; index < size; index++) {
            let animationName: string | null = this.gdObject!.getAnimationFromIndex(index); if (JThrowable.pending !== null) return this;
            let scaleProperties: ScaleProperties | null = new ScaleProperties().jinit_ScaleProperties_0(); if (JThrowable.pending !== null) return this;
            scaleProperties!.scaleX = this.gdObject!.initScaleX * this.gdObject!.customScale;
            scaleProperties!.scaleY = this.gdObject!.initScaleY * this.gdObject!.customScale;
            scaleProperties!.scaleWidth = (this.spriteRasterWidth > 0 ? this.spriteRasterWidth : targetWidth);
            scaleProperties!.scaleHeight = (this.spriteRasterHeight > 0 ? this.spriteRasterHeight : targetHeight);
            if (this.spriteRasterWidth == 0 && animationName != jnp(StringUtil.getInstance()).EMPTY_STRING && JString.indexOf1(animationName, GDGameLayer.HACK_ANIMATION_NAME) >= 0) { if (JThrowable.pending !== null) return this;
                scaleProperties!.shouldScale = true;
            } if (JThrowable.pending !== null) return this;
            if (!((JArrays.get(factories, index) instanceof CustomTextBoxIndexedAnimationFactory))) { if (JThrowable.pending !== null) return this;
                jnp(JArrays.get(factories, index)).setInitialScale(scaleProperties); if (JThrowable.pending !== null) return this;
            } if (JThrowable.pending !== null) return this;
        } if (JThrowable.pending !== null) return this;
        { const jt = animationBehavior!.init(this.gdObject, factories); if (JThrowable.pending !== null) return this; this.initIndexedAnimationInterfaceArrayP = jt; }; if (JThrowable.pending !== null) return this;
        const jiterable_1 = this.initIndexedAnimationInterfaceArrayP;
        for (let jindex_1: i32 = 0; jindex_1 < jiterable_1!.length; jindex_1++) {
            let animation: IndexedAnimation | null = jiterable_1![jindex_1];
            spriteProjection!.prepareSprite(animation); if (JThrowable.pending !== null) return this;
        } if (JThrowable.pending !== null) return this;
        this.setIndexedAnimationInterfaceArray(this.initIndexedAnimationInterfaceArrayP); if (JThrowable.pending !== null) return this;
        if (jnp(JArrays.get(this.initIndexedAnimationInterfaceArrayP, 0)).getSize() >= 90 && rotationAdjustment) { if (JThrowable.pending !== null) return this;
            { const jt = ResetRotationAnimationBehavior.getInstance(); if (JThrowable.pending !== null) return this; this.resetAnimationBehavior = jt; }; if (JThrowable.pending !== null) return this;
        } else { if (JThrowable.pending !== null) return this;
            { const jt = ResetAnimationBehavior.getInstance(); if (JThrowable.pending !== null) return this; this.resetAnimationBehavior = jt; }; if (JThrowable.pending !== null) return this;
        } if (JThrowable.pending !== null) return this;
        animationBehavior!.add(this); if (JThrowable.pending !== null) return this;
        let dimensionalBehavior: GDTwodBehavior | null = null;
        if (this.initIndexedAnimationInterfaceArrayP!.length > 0 && jnp(JArrays.get(this.initIndexedAnimationInterfaceArrayP, 0)).isThreed()) { if (JThrowable.pending !== null) return this;
            { const jt = new GDThreedBehavior().jinit_GDThreedBehavior_2(animationBehavior, changetype<StaticArray<RotationAnimation | null> | null>(this.initIndexedAnimationInterfaceArrayP)); if (JThrowable.pending !== null) return this; dimensionalBehavior = jt; }; if (JThrowable.pending !== null) return this;
        } else { if (JThrowable.pending !== null) return this;
            { const jt = new GDTwodBehavior().jinit_GDTwodBehavior_1(animationBehavior); if (JThrowable.pending !== null) return this; dimensionalBehavior = jt; }; if (JThrowable.pending !== null) return this;
        } if (JThrowable.pending !== null) return this;
        this.dimensionalBehavior = dimensionalBehavior;
        { const jt = new CombatBaseBehavior().jinit_CombatBaseBehavior_2(DamageableBaseBehavior.getInstance(), new GDDestroyableSimpleBehavior().jinit_GDDestroyableSimpleBehavior_1(this)); if (JThrowable.pending !== null) return this; this.combatBaseBehaviorP = jt; }; if (JThrowable.pending !== null) return this;
        this.dimensionalBehavior!.reset(this, gdObject); if (JThrowable.pending !== null) return this;
        this.rectangleArrayOfArrays = rectangleArrayOfArrays;
        return this;
    }
    

    hasCollisionMask(): bool {
        if (this.rectangleArrayOfArrays != null && this.rectangleArrayOfArrays!.length > 0 && JArrays.lenp(JArrays.get(this.rectangleArrayOfArrays, 0)) > 0) { if (JThrowable.pending !== null) return false;
            return true;
        } else { if (JThrowable.pending !== null) return false;
            return false;
        } if (JThrowable.pending !== null) return false;
        return false;
    }
    

    setGDObject(gdObject: GDObject | null): void {
        if (JThrowable.pending !== null) return;
        this.assignment++;
        this.gamepadTester = GDGamepadTester.NONE;
        this.strokeSurface = GDStrokeSurface.EMPTY;
        if (this.skeleton != GDSkeletalSprite.EMPTY) {
            this.skeleton = GDSkeletalSprite.EMPTY;
            this.worldImage = GDGameLayer.NO_WORLD_IMAGE;
        }
        this.spriteMask = this;
        this.maskSource = false;
        let size: i32 = this.initIndexedAnimationInterfaceArrayP!.length;
        for (let index: i32 = 0; index < size; index++) {
            this.resetFrameTime(JArrays.get(this.initIndexedAnimationInterfaceArrayP, index)); if (JThrowable.pending !== null) return;
            jnp(JArrays.get(this.initIndexedAnimationInterfaceArrayP, index)).setFrame(this.frameUtil!.getFrameForAngle((<i16>(0)), 1)); if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
        gdObject!.angleP = this.gdObject!.angleP;
        jnp<GDAnimationBehaviorBase | null>(this.dimensionalBehavior!.getAnimationBehavior()).setAnimationArray(this.initIndexedAnimationInterfaceArrayP); if (JThrowable.pending !== null) return;
        this.setIndexedAnimationInterfaceArray(this.initIndexedAnimationInterfaceArrayP); if (JThrowable.pending !== null) return;
        this.dimensionalBehavior!.reset(this, gdObject); if (JThrowable.pending !== null) return;
        this.gdObject = gdObject;
        this.animationPaused = false;
        this.projectWidth = false;
        this.recolorizer = GDRecolorizer.EMPTY;
        this.mirrored = false;
        this.emitters = GDGameLayer.NO_EMITTERS;
        this.initPositionXYZ(this.gdObject!.xP, this.gdObject!.yP, this.gdObject!.zOrder); if (JThrowable.pending !== null) return;
        this.initPosition(); if (JThrowable.pending !== null) return;
        this.setDestroyed(false); if (JThrowable.pending !== null) return;
    }
    

    set(gl: GL | null): void {
        if (JThrowable.pending !== null) return;
        let size: i32 = this.initIndexedAnimationInterfaceArrayP!.length;
        let openGLSurfaceChangedInterface: OpenGLSurfaceChangedInterface | null = null;
        for (let index: i32 = 0; index < size; index++) {
            openGLSurfaceChangedInterface = changetype<OpenGLSurfaceChangedInterface | null>(JArrays.get(this.initIndexedAnimationInterfaceArrayP, index)); if (JThrowable.pending !== null) return;
            openGLSurfaceChangedInterface!.set(gl); if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
    }
    

    getVelocityProperties(): VelocityProperties | null {
        return this.velocityInterface;
    }
    

    setRotation(angleAdjustment: i16): void {
        if (JThrowable.pending !== null) return;
        jnp<GDAnimationBehaviorBase | null>(this.dimensionalBehavior!.getAnimationBehavior()).setRotation(this, angleAdjustment); if (JThrowable.pending !== null) return;
    }
    

    getInitIndexedAnimationInterfaceArray(): StaticArray<IndexedAnimation | null> | null {
        return this.initIndexedAnimationInterfaceArrayP;
    }
    

    setIndexedAnimationInterfaceArray(animationInterface: StaticArray<IndexedAnimation | null> | null): void {
        if (JThrowable.pending !== null) return;
        this.indexedAnimationInterfaceArrayP = animationInterface;
    }
    

    getIndexedAnimationInterfaceArray(): StaticArray<IndexedAnimation | null> | null {
        return this.indexedAnimationInterfaceArrayP;
    }
    

    getIndexedAnimationInterface(): IndexedAnimation | null {
        return JArrays.get(this.indexedAnimationInterfaceArrayP, this.gdObject!.animation);
    }
    

    getCombatBaseBehavior(): CombatBaseBehavior | null {
        return this.combatBaseBehaviorP;
    }
    

    damage(damage: i32, damageType: i32): void {
        if (JThrowable.pending !== null) return;
        jnp(this.combatBaseBehaviorP!.getDamageableBaseBehavior()).damage(damage, damageType); if (JThrowable.pending !== null) return;
    }
    

    getDamage(damageType: i32): i32 {
        if (JThrowable.pending !== null) return 0;
        return jnp(this.combatBaseBehaviorP!.getDamageableBaseBehavior()).getDamage(damageType);
    }
    

    isDestroyed(): bool {
        if (JThrowable.pending !== null) return false;
        return jnp(this.combatBaseBehaviorP!.getDestroyableBaseBehavior()).isDestroyed();
    }
    

    setDestroyed(destroyed: bool): void {
        if (JThrowable.pending !== null) return;
        this.gameLayerList!.remove(this); if (JThrowable.pending !== null) return;
        this.gameLayerDestroyedList!.add(this); if (JThrowable.pending !== null) return;
        jnp(this.combatBaseBehaviorP!.getDestroyableBaseBehavior()).setDestroyed(destroyed); if (JThrowable.pending !== null) return;
    }
    

    move(): void {
        if (JThrowable.pending !== null) return;
        let velocityX: i64 = jnp(this.velocityInterface!.getVelocityXBasicDecimalP()).getUnscaled(); if (JThrowable.pending !== null) return;
        let velocityY: i64 = jnp(this.velocityInterface!.getVelocityYBasicDecimalP()).getUnscaled(); if (JThrowable.pending !== null) return;
        this.realX = this.realX + velocityX;
        this.realY = this.realY + velocityY;
        let scaleFactorValue: i32 = this.scaleFactorFactory!.DEFAULT_SCALE_VALUE;
        let x: i32 = (<i32>((jldiv(<i64>(this.realX), <i64>((<i64>(scaleFactorValue))))))); if (JThrowable.pending !== null) return;
        let y: i32 = (<i32>((jldiv(<i64>(this.realY), <i64>((<i64>(scaleFactorValue))))))); if (JThrowable.pending !== null) return;
        super.setPosition(x, y, this.z); if (JThrowable.pending !== null) return;
    }
    

    isMovingX(): i32 {
        if (JThrowable.pending !== null) return 0;
        return (<i32>((jnp(this.velocityInterface!.getVelocityXBasicDecimalP()).getScaled() / this.SCALE_FACTOR)));
    }
    

    isMovingY(): i32 {
        if (JThrowable.pending !== null) return 0;
        return (<i32>((jnp(this.velocityInterface!.getVelocityYBasicDecimalP()).getScaled() / this.SCALE_FACTOR)));
    }
    

    setPosition(x: i32, y: i32, z: i32): void {
        if (JThrowable.pending !== null) return;
        super.setPosition(x, y, z); if (JThrowable.pending !== null) return;
        let scaleFactorValue: i32 = jnp(ScaleFactorFactory.getInstance()).DEFAULT_SCALE_VALUE; if (JThrowable.pending !== null) return;
        this.realX = (<i64>(x * scaleFactorValue));
        this.realY = (<i64>(y * scaleFactorValue));
    }
    

    AddForceUsingPolarCoordinates_3_doubledoubledouble(angle: f64, length: f64, clearing: f64): void {
        if (JThrowable.pending !== null) return;
        this.AddForceUsingPolarCoordinates_3_floatfloatfloat((<f32>(angle)), (<f32>(length)), (<f32>(clearing))); if (JThrowable.pending !== null) return;
    }
    

    AddForceUsingPolarCoordinates_3_floatfloatfloat(angle: f32, length: f32, clearing: f32): void {
        if (JThrowable.pending !== null) return;
        let adjustedAngle: i16 = (<i16>JMath.toInt(angle));
        while ((<i32>(adjustedAngle)) > 359) {
            adjustedAngle = (<i16>((<i32>(adjustedAngle)) - 360));
        }
        while ((<i32>(adjustedAngle)) < 0) {
            adjustedAngle = (<i16>((<i32>(adjustedAngle)) + 360));
        }
        this.gdObject!.forceAngle = (<i32>(adjustedAngle));
        this.velocityInterface!.setVelocityi(JMath.toLong(length) * (<i64>(this.SCALE_FACTOR2)), (<i32>(adjustedAngle)), 0); if (JThrowable.pending !== null) return;
        if (clearing == (<f32>1.0)) {
            if (this.processor == this.moveProcessor) {
                { const jt = new MoveAndUpdateProcessor().jwithOuter_MoveAndUpdateProcessor(this).jinit_MoveAndUpdateProcessor_1(this); if (JThrowable.pending !== null) return; this.processor = jt; }; if (JThrowable.pending !== null) return;
            } if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
    }
    

    linearVelocityAngle(): i32 {
        if (JThrowable.pending !== null) return 0;
        let vx: i64 = jnp(jnp(this.getVelocityProperties()).getVelocityXBasicDecimalP()).getUnscaled(); if (JThrowable.pending !== null) return 0;
        let vy: i64 = jnp(jnp(this.getVelocityProperties()).getVelocityYBasicDecimalP()).getUnscaled(); if (JThrowable.pending !== null) return 0;
        return (<i32>(JMath.round(JMath.toDegrees(JMath.atan2(vy, vx)))));
    }
    

    StopForce(): void {
        if (JThrowable.pending !== null) return;
        this.velocityInterface!.setVelocityi(0, 0, 0); if (JThrowable.pending !== null) return;
    }
    

    AddForce_2_doubledouble(x: f64, y: f64): void {
        if (JThrowable.pending !== null) return;
        this.AddForce_2_intint((<i32>(JMath.round(x))), (<i32>(JMath.round(y)))); if (JThrowable.pending !== null) return;
    }
    

    AddForce_2_intint(x: i32, y: i32): void {
        if (JThrowable.pending !== null) return;
        jnp(this.velocityInterface!.getVelocityXBasicDecimalP()).setint(x * this.SCALE_FACTOR2); if (JThrowable.pending !== null) return;
        jnp(this.velocityInterface!.getVelocityYBasicDecimalP()).setint(y * this.SCALE_FACTOR2); if (JThrowable.pending !== null) return;
    }
    

    rememberPlacement(): void {
        if (JThrowable.pending !== null) return;
        this.placementX = this.gdObject!.xP;
        this.placementY = this.gdObject!.yP;
        this.hasPlacement = true;
    }
    

    restorePlacement(): void {
        if (JThrowable.pending !== null) return;
        if (this.titleMenu != GDTitleMenu.EMPTY) {
            this.titleMenu!.reset(this); if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
        if (this.upgradePicker != GDUpgradePicker.EMPTY) {
            this.upgradePicker!.reset(); if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
        if (this.characterSelector != GDCharacterSelector.EMPTY) {
            this.characterSelector!.reset(); if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
        if (this.gameOverDialog != GDGameOverDialog.EMPTY) {
            this.gameOverDialog!.reset(); if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
        if (this.dialogueBox != GDDialogueBox.EMPTY) {
            this.dialogueBox!.reset(); if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
        this.transition = GDFlashTransition.NONE;
        this.textEntryActive = false;
        this.textEntryValue = "";
        if (this.dialog != GDSettingsDialog.EMPTY) {
            this.dialog!.reset(this); if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
        if (this.shop != GDShopDialog.EMPTY) {
            this.shop!.reset(this); if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
        this.floatingLabel = "";
        if (this.hasPlacement) {
            this.gdObject!.setX_1_int(this.placementX); if (JThrowable.pending !== null) return;
            this.gdObject!.setY_1_int(this.placementY); if (JThrowable.pending !== null) return;
            this.updatePosition(); if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
    }
    

    updatePosition(): void {
        if (JThrowable.pending !== null) return;
        this.setPosition(this.gdObject!.xP, this.gdObject!.yP, this.gdObject!.zOrder); if (JThrowable.pending !== null) return;
    }
    

    updateSize(): void {
        if (JThrowable.pending !== null) return;
        this.setWidth(this.gdObject!.width); if (JThrowable.pending !== null) return;
        this.setHeight(this.gdObject!.height); if (JThrowable.pending !== null) return;
    }
    

    process(timeDelta: i64): void {
        if (JThrowable.pending !== null) return;
        this.processor!.processt(timeDelta); if (JThrowable.pending !== null) return;
    }
    

    updateGDObject(timeDelta: i64): void {
        if (JThrowable.pending !== null) return;
        this.gdObject!.setX_1_double(this.x); if (JThrowable.pending !== null) return;
        this.gdObject!.setY_1_double(this.y); if (JThrowable.pending !== null) return;
        this.updateRotation(timeDelta); if (JThrowable.pending !== null) return;
        let opacity: i32 = (<i32>(this.gdObject!.opacity));
        if (opacity < 0) {
            opacity = 0;
        }
        let size: i32 = this.initIndexedAnimationInterfaceArrayP!.length;
        for (let index: i32 = 0; index < size; index++) {
            jnp(JArrays.get(this.initIndexedAnimationInterfaceArrayP, index)).setAlpha(opacity); if (JThrowable.pending !== null) return;
            this.scalableProcessor!.process(this, JArrays.get(this.initIndexedAnimationInterfaceArrayP, index)); if (JThrowable.pending !== null) return;
            if (this.gdObject!.basicColor != jnp(BasicColorFactory.getInstance()).NULL_COLOR) { if (JThrowable.pending !== null) return;
                jnp(JArrays.get(this.initIndexedAnimationInterfaceArrayP, index)).changeBasicColor(this.gdObject!.basicColor); if (JThrowable.pending !== null) return;
            } if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
    }
    

    hasAnimationEnded(): bool {
        if (JThrowable.pending !== null) return false;
        let current: IndexedAnimation | null = JArrays.get(this.initIndexedAnimationInterfaceArrayP, this.gdObject!.animation); if (JThrowable.pending !== null) return false;
        return GDIndividualAnimationBehavior.hasAnimationEnded(current);
    }
    

    resetFrameTime(animation: IndexedAnimation | null): void {
        if (JThrowable.pending !== null) return;
        if ((animation!.getAnimationBehavior() instanceof IndexedAnimationBehavior)) { if (JThrowable.pending !== null) return;
            let behavior: IndexedAnimationBehavior | null = changetype<IndexedAnimationBehavior | null>(animation!.getAnimationBehavior()); if (JThrowable.pending !== null) return;
            behavior!.elapsedTime = 0;
        } if (JThrowable.pending !== null) return;
    }
    

    pauseAnimation(): void {
        if (JThrowable.pending !== null) return;
        { const jt = jnp(this.getIndexedAnimationInterface()).getFrame(); if (JThrowable.pending !== null) return; this.pausedFrame = jt; }; if (JThrowable.pending !== null) return;
        this.animationPaused = true;
    }
    

    changeFrame(frame: i32): void {
        if (JThrowable.pending !== null) return;
        jnp(this.getIndexedAnimationInterface()).setFrame(frame); if (JThrowable.pending !== null) return;
        this.pausedFrame = frame;
    }
    

    advanceSingleFrame(delta: i64, duration: i32): void {
        if (JThrowable.pending !== null) return;
        if (this.timedAnimation != this.gdObject!.animation) {
            this.timedAnimation = this.gdObject!.animation;
            this.singleFrameElapsed = (<i64>0);
        }
        this.singleFrameDuration = duration;
        if (!this.animationPaused && duration >= 0 && this.singleFrameElapsed < (<i64>(duration))) {
            { const jl = this.singleFrameElapsed; const jt = JMath.round(delta * JMath.abs((<f64>(this.gdObject!.timeScale)))); if (JThrowable.pending !== null) return; this.singleFrameElapsed = jl + jt; }; if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
    }
    

    singleFrameEnded(): bool {
        if (this.timedAnimation != this.gdObject!.animation) {
            return false;
        }
        return this.singleFrameDuration >= 0 && this.singleFrameElapsed >= (<i64>(this.singleFrameDuration));
    }
    

    resetAnimation(): void {
        if (JThrowable.pending !== null) return;
        this.pausedFrame = 0;
        this.timedAnimation = -1;
        this.resetFrameTime(JArrays.get(this.initIndexedAnimationInterfaceArrayP, this.gdObject!.animation)); if (JThrowable.pending !== null) return;
        this.resetAnimationBehavior!.resetAnimation(this.indexedAnimationInterfaceArrayP, this.gdObject!.animation); if (JThrowable.pending !== null) return;
    }
    

    animate(timeDelta: i64): void {
        if (JThrowable.pending !== null) return;
        this.velocityBehavior!.reduce(this.velocityInterface, 30, 100); if (JThrowable.pending !== null) return;
        if (this.gdObject!.video != GDVideoTimeline.EMPTY) {
            let clip: GDVideoTimeline | null = this.gdObject!.video;
            clip!.advance(timeDelta); if (JThrowable.pending !== null) return;
            { const jo = this.gdObject; const jt = clip!.strip(); if (JThrowable.pending !== null) return; jo!.animation = jt; }; if (JThrowable.pending !== null) return;
            this.changeFrame(clip!.offset()); if (JThrowable.pending !== null) return;
        } else if (this.animationPaused) {
            let current: IndexedAnimation | null = this.getIndexedAnimationInterface(); if (JThrowable.pending !== null) return;
            if (current!.getFrame() != this.pausedFrame && this.pausedFrame >= 0 && this.pausedFrame < current!.getSize()) { if (JThrowable.pending !== null) return;
                current!.setFrame(this.pausedFrame); if (JThrowable.pending !== null) return;
            } if (JThrowable.pending !== null) return;
        } else {
            jnp<GDAnimationBehaviorBase | null>(this.dimensionalBehavior!.getAnimationBehavior()).animate(this.gdObject, this.initIndexedAnimationInterfaceArrayP, timeDelta); if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
        this.primitiveDrawing!.nextFrame(); if (JThrowable.pending !== null) return;
    }
    

    updateRotation(timeDelta: i64): void {
        if (JThrowable.pending !== null) return;
        this.dimensionalBehavior!.updateRotation(this, timeDelta); if (JThrowable.pending !== null) return;
    }
    

    setScaleWidth(value: f32): void {
        if (JThrowable.pending !== null) return;
        this.gdObject!.scaleX = value;
        { const jt = jnp<GDCameraProjection | null>(GDCameraProjection.getInstance()).supportsWidthScale() && this.scalableProcessor == ScalableBaseProcessor.getInstance(); if (JThrowable.pending !== null) return; this.projectWidth = jt; }; if (JThrowable.pending !== null) return;
        if (!this.projectWidth) {
            this.setScalable(); if (JThrowable.pending !== null) return;
            this.updateGDObject(0); if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
        this.updateSize(); if (JThrowable.pending !== null) return;
    }
    

    setScalable(): void {
        if (JThrowable.pending !== null) return;
        this.projectWidth = false;
        if (this.scalableProcessor == ScalableBaseProcessor.getInstance()) { if (JThrowable.pending !== null) return;
            let size: i32 = this.initIndexedAnimationInterfaceArrayP!.length;
            for (let index: i32 = 0; index < size; index++) {
                jnp(JArrays.get(this.initIndexedAnimationInterfaceArrayP, index)).setMaxScale((<f32>5.0), (<f32>5.0)); if (JThrowable.pending !== null) return;
            } if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
        { const jt = ScalableProcessor.getInstance(); if (JThrowable.pending !== null) return; this.scalableProcessor = jt; }; if (JThrowable.pending !== null) return;
    }
    

    isDestination(gdGameLayer: GDGameLayer | null): bool {
        if (JThrowable.pending !== null) return false;
        { JThrowable.raise(new JRuntimeException().jinit_JRuntimeException_0()); return false; }
        return false;
    }
    

    AnimationFrameCount(): i32 {
        if (JThrowable.pending !== null) return 0;
        return jnp(this.getIndexedAnimationInterface()).getSize();
    }
    

    paint(graphics: Graphics | null): void {
        if (JThrowable.pending !== null) return;
        this.paintView(graphics, this.viewOriginX, this.viewOriginY, false); if (JThrowable.pending !== null) return;
    }
    

    paintView(graphics: Graphics | null, originX: i32, originY: i32, captured: bool): void {
        if (JThrowable.pending !== null) return;
        if (this.maskSource) {
            return;
        }
        let source: GDGameLayer | null = this.spriteMask;
        if (source == this || !source!.maskSource || source!.assignment != this.maskAssignment) {
            this.paintContents(graphics, originX, originY, captured); if (JThrowable.pending !== null) return;
            return;
        } if (JThrowable.pending !== null) return;
        let mask: GDObject | null = source!.gdObject;
        let width: i32 = JMath.round(mask!.width * JMath.abs(mask!.scaleX)); if (JThrowable.pending !== null) return;
        let height: i32 = JMath.round(mask!.height * JMath.abs(mask!.scaleY)); if (JThrowable.pending !== null) return;
        if (width <= 0 || height <= 0) {
            return;
        }
        let x: i32 = source!.getXP() - ((captured ? originX : source!.viewOriginX)) - (<i32>(JMath.round((<f64>(width)) * mask!.maskAnchorX))); if (JThrowable.pending !== null) return;
        let y: i32 = source!.getYP() - ((captured ? originY : source!.viewOriginY)) - (<i32>(JMath.round((<f64>(height)) * mask!.maskAnchorY))); if (JThrowable.pending !== null) return;
        let clipX: i32 = graphics!.getClipX(); if (JThrowable.pending !== null) return;
        let clipY: i32 = graphics!.getClipY(); if (JThrowable.pending !== null) return;
        let clipWidth: i32 = graphics!.getClipWidth(); if (JThrowable.pending !== null) return;
        let clipHeight: i32 = graphics!.getClipHeight(); if (JThrowable.pending !== null) return;
        let projection: GDCameraProjection | null = GDCameraProjection.getInstance(); if (JThrowable.pending !== null) return;
        let saved: i32 = projection!.clipViewport(graphics, x, y, width, height); if (JThrowable.pending !== null) return;
        { do {
            this.paintContents(graphics, originX, originY, captured); if (JThrowable.pending !== null) break;
        } while (false);
        { const jfin_N111709 = JThrowable.take();
            projection!.restoreViewport(graphics, saved, clipX, clipY, clipWidth, clipHeight); if (JThrowable.pending !== null) return; if (JThrowable.pending === null) JThrowable.pending = jfin_N111709;
        } if (JThrowable.pending === JThrowable.RETURN_SIGNAL) { JThrowable.pending = null; return; } if (JThrowable.pending !== null) return; }
    }
    

    paintContents(graphics: Graphics | null, originX: i32, originY: i32, captured: bool): void {
        if (JThrowable.pending !== null) return;
        if (!this.sceneLayerVisible) {
            return;
        }
        if (this.transition!.length != 0) {
            jnp(JArrays.get(this.transition, 0)).paint(graphics); if (JThrowable.pending !== null) return;
            return;
        } if (JThrowable.pending !== null) return;
        if (this.lightMap != GDLightMap.NONE) {
            this.lightMap!.paint(graphics); if (JThrowable.pending !== null) return;
            return;
        } if (JThrowable.pending !== null) return;
        if (this.chatBubble != GDChatBubble.NONE) {
            this.chatBubble!.paint(graphics, this); if (JThrowable.pending !== null) return;
            return;
        } if (JThrowable.pending !== null) return;
        do {
            super.paintFirst(graphics); if (JThrowable.pending !== null) break;
            let viewPosition: ViewPositionBase | null = this.getViewPosition(); if (JThrowable.pending !== null) break;
            let x: i32 = jnn(viewPosition).getX() - originX; if (JThrowable.pending !== null) break;
            let y: i32 = jnn(viewPosition).getY() - originY; if (JThrowable.pending !== null) break;
            if (this.strokeSurface != GDStrokeSurface.EMPTY) { if (JThrowable.pending !== null) break;
                jnn(this.strokeSurface).paint(graphics, x, y); if (JThrowable.pending !== null) break;
                return;
            } if (JThrowable.pending !== null) break;
            if (!captured && this.renderView != GDRenderView.EMPTY && jnn(this.renderView).paint(graphics, x, y, jnn(this.gdObject).width, jnn(this.gdObject).height)) { if (JThrowable.pending !== null) break;
                return;
            } if (JThrowable.pending !== null) break;
            let zoom: f64 = (captured ? 1.0 : this.viewZoom);
            let projection: GDCameraProjection | null = GDCameraProjection.getInstance(); if (JThrowable.pending !== null) break;
            let widthScale: f32 = (this.projectWidth ? JMath.abs(jnn(this.gdObject).scaleX) : (<f32>1.0)); if (JThrowable.pending !== null) break;
            if (widthScale == (<f32>0.0)) {
                return;
            }
            let spriteGraphics: Graphics | null = (widthScale == (<f32>1.0) ? graphics : jnn(projection).scaleWidth(graphics, widthScale, x)); if (JThrowable.pending !== null) break;
            if (this.mirrored) {
                jnn(projection).reflect(graphics, zoom, y, jnn(this.gdObject).height); if (JThrowable.pending !== null) break;
            } else if (zoom != 1.0) {
                jnn(projection).transform(graphics, zoom); if (JThrowable.pending !== null) break;
            } if (JThrowable.pending !== null) break;
            if (this.sliderAngle != 0) {
                { const jarg1 = graphics; const jarg2 = zoom; const jarg3 = this.sliderAngle; const jarg4 = x + (this.getX2() - this.getXP()) / 2; const jarg5 = y + (this.getY2() - this.getYP()) / 2; if (JThrowable.pending !== null) break; jnn(projection).rotateSlider(jarg1, jarg2, jarg3, jarg4, jarg5); } if (JThrowable.pending !== null) break;
            } if (JThrowable.pending !== null) break;
            let palette: GDRecolorizer | null = this.recolorizer;
            let fade: bool = jnn(this.gdObject).opacity < 255 && ((palette == GDRecolorizer.EMPTY ? JArrays.len(this.worldImage) == 0 : this.tiledImage || JArrays.len(this.panelMargins) > 0)); if (JThrowable.pending !== null) break;
            let previousAlpha: f32 = (fade ? jnn(projection).beginOpacity(graphics, JMath.max((<f32>0.0), jnn(this.gdObject).opacity / (<f32>255.0))) : (<f32>1.0)); if (JThrowable.pending !== null) break;
            { do {
                if (this.field != GDMarchingField.EMPTY) { if (JThrowable.pending !== null) break;
                    jnn(this.field).paintFill(graphics); if (JThrowable.pending !== null) break;
                } if (JThrowable.pending !== null) break;
                if (this.fieldMask != GDMarchingField.EMPTY && JArrays.len(this.worldImage) > 0) { if (JThrowable.pending !== null) break;
                    jnn(this.fieldMask).paint(spriteGraphics, JArrays.getn(this.worldImage, 0), x, y); if (JThrowable.pending !== null) break;
                    { if (JThrowable.pending === null) JThrowable.pending = JThrowable.RETURN_SIGNAL; break; }
                } if (JThrowable.pending !== null) break;
                if (JArrays.len(this.emitters) != 0) { if (JThrowable.pending !== null) break;
                    jnn(JArrays.getn(this.emitters, 0)).paint(graphics, x, y); if (JThrowable.pending !== null) break;
                    { if (JThrowable.pending === null) JThrowable.pending = JThrowable.RETURN_SIGNAL; break; }
                } if (JThrowable.pending !== null) break;
                if (this.pathOverlay != GDPathMotion.EMPTY) { if (JThrowable.pending !== null) break;
                    jnn(this.pathOverlay).paint(this, graphics, x, y); if (JThrowable.pending !== null) break;
                } if (JThrowable.pending !== null) break;
                if (this.viewControl != GDViewControl.EMPTY) { if (JThrowable.pending !== null) break;
                    jnn(this.viewControl).paint(graphics, x, y); if (JThrowable.pending !== null) break;
                    { if (JThrowable.pending === null) JThrowable.pending = JThrowable.RETURN_SIGNAL; break; }
                } if (JThrowable.pending !== null) break;
                if (this.dialogueBox != GDDialogueBox.EMPTY) { if (JThrowable.pending !== null) break;
                    jnn(this.dialogueBox).paint(graphics, x, y, jnn(this.gdObject).width, jnn(this.gdObject).height); if (JThrowable.pending !== null) break;
                    { if (JThrowable.pending === null) JThrowable.pending = JThrowable.RETURN_SIGNAL; break; }
                } if (JThrowable.pending !== null) break;
                if (this.gameOverDialog != GDGameOverDialog.EMPTY) { if (JThrowable.pending !== null) break;
                    jnn(this.gameOverDialog).paint(graphics, x, y, jnn(this.gdObject).width, jnn(this.gdObject).height); if (JThrowable.pending !== null) break;
                    { if (JThrowable.pending === null) JThrowable.pending = JThrowable.RETURN_SIGNAL; break; }
                } if (JThrowable.pending !== null) break;
                if (this.questPanel != jnn(GDQuestUI.Panel).EMPTY) { if (JThrowable.pending !== null) break;
                    jnn(this.questPanel).paint(graphics, x, y); if (JThrowable.pending !== null) break;
                    { if (JThrowable.pending === null) JThrowable.pending = JThrowable.RETURN_SIGNAL; break; }
                } if (JThrowable.pending !== null) break;
                if (this.characterSelector != GDCharacterSelector.EMPTY) { if (JThrowable.pending !== null) break;
                    jnn(this.characterSelector).paint(graphics, x, y); if (JThrowable.pending !== null) break;
                    { if (JThrowable.pending === null) JThrowable.pending = JThrowable.RETURN_SIGNAL; break; }
                } if (JThrowable.pending !== null) break;
                if (this.weaponHud != GDWeaponHud.EMPTY) { if (JThrowable.pending !== null) break;
                    { const jarg1 = graphics; const jarg2 = x; const jarg3 = y; const jarg4 = JSystem.currentTimeMillis(); if (JThrowable.pending !== null) break; jnn(this.weaponHud).paint(jarg1, jarg2, jarg3, jarg4); } if (JThrowable.pending !== null) break;
                    { if (JThrowable.pending === null) JThrowable.pending = JThrowable.RETURN_SIGNAL; break; }
                } if (JThrowable.pending !== null) break;
                if (JArrays.len(this.gamepadTester) > 0) { if (JThrowable.pending !== null) break;
                    jnn(JArrays.getn(this.gamepadTester, 0)).paint(graphics, this, x, y); if (JThrowable.pending !== null) break;
                    { if (JThrowable.pending === null) JThrowable.pending = JThrowable.RETURN_SIGNAL; break; }
                } if (JThrowable.pending !== null) break;
                if (this.upgradePicker != GDUpgradePicker.EMPTY) { if (JThrowable.pending !== null) break;
                    jnn(this.upgradePicker).paint(graphics, x, y, jnn(this.gdObject).width, jnn(this.gdObject).height); if (JThrowable.pending !== null) break;
                    { if (JThrowable.pending === null) JThrowable.pending = JThrowable.RETURN_SIGNAL; break; }
                } if (JThrowable.pending !== null) break;
                if (this.abilities != GDAbilityBar.EMPTY) { if (JThrowable.pending !== null) break;
                    jnn(this.abilities).paint(graphics, x, y); if (JThrowable.pending !== null) break;
                    { if (JThrowable.pending === null) JThrowable.pending = JThrowable.RETURN_SIGNAL; break; }
                } if (JThrowable.pending !== null) break;
                if (this.buttonEffect != GDButtonEffect.EMPTY && jnn(this.buttonEffect).paint(graphics, x, y)) { if (JThrowable.pending !== null) break;
                    { if (JThrowable.pending === null) JThrowable.pending = JThrowable.RETURN_SIGNAL; break; }
                } if (JThrowable.pending !== null) break;
                if (this.scrollView != GDScrollView.EMPTY) { if (JThrowable.pending !== null) break;
                    jnn(this.scrollView).paint(graphics, x, y); if (JThrowable.pending !== null) break;
                    { if (JThrowable.pending === null) JThrowable.pending = JThrowable.RETURN_SIGNAL; break; }
                } if (JThrowable.pending !== null) break;
                if (this.styledText != GDRichText.NONE && jnn(this.styledText).paint(graphics, this, x, y)) { if (JThrowable.pending !== null) break;
                    jnn(this.primitiveDrawing).paintXY(graphics, x, y); if (JThrowable.pending !== null) break;
                } else { if (JThrowable.pending !== null) break; if (JArrays.len(this.worldImage) > 0 || palette != GDRecolorizer.EMPTY) { if (JThrowable.pending !== null) break;
                    let image: GDWorldImage | null = (palette == GDRecolorizer.EMPTY ? JArrays.getn(this.worldImage, 0) : jnn(palette).frame(jnn(this.gdObject).animation, jnn(this.getIndexedAnimationInterface()).getFrame())); if (JThrowable.pending !== null) break;
                    if (this.pathFrame_f) {
                        let sx: f32 = JMath.abs(jnn(this.gdObject).scaleX); if (JThrowable.pending !== null) break;
                        let sy: f32 = JMath.abs(jnn(this.gdObject).scaleY); if (JThrowable.pending !== null) break;
                        { const jarg1 = graphics; const jarg2 = x - (<i32>(JMath.round(this.pathOriginX * (<f64>(sx))))); const jarg3 = y - (<i32>(JMath.round(this.pathOriginY * (<f64>(sy))))); const jarg4 = jnn(this.gdObject).Angle_0(); const jarg5 = JMath.round((<f32>(jnn(this.gdObject).width)) * sx); const jarg6 = JMath.round((<f32>(jnn(this.gdObject).height)) * sy); if (JThrowable.pending !== null) break; jnn(image).draw_6(jarg1, jarg2, jarg3, jarg4, jarg5, jarg6); } if (JThrowable.pending !== null) break;
                    } else if (JArrays.len(this.panelMargins) > 0) { if (JThrowable.pending !== null) break;
                        jnn(image).panel(graphics, x, y, jnn(this.gdObject).width, jnn(this.gdObject).height, this.panelMargins, this.panelTiled); if (JThrowable.pending !== null) break;
                    } else { if (JThrowable.pending !== null) break; if (this.tiledImage) {
                        { const jarg1 = graphics; const jarg2 = x; const jarg3 = y; const jarg4 = jnn(this.gdObject).width; const jarg5 = jnn(this.gdObject).height; const jarg6 = JMath.toInt(JMath.floor(this.textureOffsetX)); const jarg7 = JMath.toInt(JMath.floor(this.textureOffsetY)); if (JThrowable.pending !== null) break; jnn(image).tile(jarg1, jarg2, jarg3, jarg4, jarg5, jarg6, jarg7, (<i32>(jnn(this.gdObject).opacity))); } if (JThrowable.pending !== null) break;
                    } else {
                        let rgb: i32 = (jnn(this.gdObject).basicColor == jnn(BasicColorFactory.getInstance()).NULL_COLOR ? 0xffffff : jnn(jnn(this.gdObject).basicColor).intValue() & 0xffffff); if (JThrowable.pending !== null) break;
                        let opacity: i32 = JMath.max(0, JMath.min(255, (<i32>(jnn(this.gdObject).opacity)))); if (JThrowable.pending !== null) break;
                        if (this.worldImage == jnn(this.gdObject).sharedFrame && JArrays.len(this.worldImage) > 0 && palette == GDRecolorizer.EMPTY && rgb == 0xffffff && opacity == 255 && (<i32>(jnn(this.gdObject).Angle_0())) == 0 && jnn(this.gdObject).width == jnn(jnn(image).getSource()).getWidth() && jnn(this.gdObject).height == jnn(jnn(image).getSource()).getHeight()) { if (JThrowable.pending !== null) break;
                            { const jarg1 = jnn(image).getSource(); if (JThrowable.pending !== null) break; jnn(graphics).drawImage(jarg1, x, y, Graphics.LEFT | Graphics.TOP); } if (JThrowable.pending !== null) break;
                        } else { if (JThrowable.pending !== null) break;
                            { const jarg1 = graphics; const jarg2 = x - jnn(this.skeleton).offsetX(jnn(this.gdObject).width); const jarg3 = y - jnn(this.skeleton).offsetY(jnn(this.gdObject).height); const jarg4 = jnn(this.gdObject).Angle_0(); if (JThrowable.pending !== null) break; jnn(image).draw_7(jarg1, jarg2, jarg3, jarg4, jnn(this.gdObject).width, jnn(this.gdObject).height, opacity << 24 | rgb); } if (JThrowable.pending !== null) break;
                        } if (JThrowable.pending !== null) break;
                    } } if (JThrowable.pending !== null) break;
                } else { if (JThrowable.pending !== null) break; if (this.bitmapText == GDBitmapText.EMPTY) { if (JThrowable.pending !== null) break;
                    if (this.centeredTextBox) {
                        let text: TextInterface | null = changetype<TextInterface | null>(JArrays.getn(this.initIndexedAnimationInterfaceArrayP, 0)); if (JThrowable.pending !== null) break;
                        let textX: i32 = x + (jnn(this.gdObject).width - jnn(text).getWidth()) / 2; if (JThrowable.pending !== null) break;
                        let textY: i32 = y - jnn(text).getFontHeight() / 2; if (JThrowable.pending !== null) break;
                        jnn(JArrays.getn(this.indexedAnimationInterfaceArrayP, jnn(this.gdObject).animation)).paintXY(spriteGraphics, textX, textY); if (JThrowable.pending !== null) break;
                    } else if (this.spriteRasterWidth > 0) {
                        let width: i32 = jnn(this.gdObject).width; if (JThrowable.pending !== null) break;
                        let height: i32 = jnn(this.gdObject).height; if (JThrowable.pending !== null) break;
                        let left: i32 = jnn(spriteGraphics).getClipX(); if (JThrowable.pending !== null) break;
                        let top: i32 = jnn(spriteGraphics).getClipY(); if (JThrowable.pending !== null) break;
                        let clipWidth: i32 = jnn(spriteGraphics).getClipWidth(); if (JThrowable.pending !== null) break;
                        let clipHeight: i32 = jnn(spriteGraphics).getClipHeight(); if (JThrowable.pending !== null) break;
                        let saved: i32 = jnn(projection).clipViewport(spriteGraphics, x, y, width, height); if (JThrowable.pending !== null) break;
                        { do {
                            let transformed: bool = jnn(projection).viewport(spriteGraphics, x, y, (<f32>(width)) / (<f32>(this.spriteRasterWidth)), (<f32>(height)) / (<f32>(this.spriteRasterHeight))); if (JThrowable.pending !== null) break;
                            jnn(JArrays.getn(this.indexedAnimationInterfaceArrayP, jnn(this.gdObject).animation)).paintXY(spriteGraphics, (transformed ? 0 : x), (transformed ? 0 : y)); if (JThrowable.pending !== null) break;
                        } while (false);
                        { const jfin_N116278 = JThrowable.take();
                            jnn(projection).restoreViewport(spriteGraphics, saved, left, top, clipWidth, clipHeight); if (JThrowable.pending !== null) break; if (JThrowable.pending === null) JThrowable.pending = jfin_N116278;
                        } if (JThrowable.pending === JThrowable.RETURN_SIGNAL) { JThrowable.pending = null; { if (JThrowable.pending === null) JThrowable.pending = JThrowable.RETURN_SIGNAL; break; } } if (JThrowable.pending !== null) break; }
                    } else {
                        jnn(JArrays.getn(this.indexedAnimationInterfaceArrayP, jnn(this.gdObject).animation)).paintXY(spriteGraphics, x, y); if (JThrowable.pending !== null) break;
                    } if (JThrowable.pending !== null) break;
                    jnn(this.primitiveDrawing).paintXY(graphics, x, y); if (JThrowable.pending !== null) break;
                } else { if (JThrowable.pending !== null) break; if (jnn(this.gdObject).opacity > 0) { if (JThrowable.pending !== null) break;
                    jnn(this.bitmapText).paint(graphics, x, y); if (JThrowable.pending !== null) break;
                } } } } if (JThrowable.pending !== null) break;
            } while (false);
            { const jfin_N113702 = JThrowable.take();
                if (fade) {
                    jnn(projection).endOpacity(graphics, previousAlpha); if (JThrowable.pending !== null) break;
                } if (JThrowable.pending !== null) break;
                if (this.sliderAngle != 0 || this.mirrored || zoom != 1.0) {
                    jnn(projection).transform(graphics, 1.0); if (JThrowable.pending !== null) break;
                } if (JThrowable.pending !== null) break; if (JThrowable.pending === null) JThrowable.pending = jfin_N113702;
            } if (JThrowable.pending === JThrowable.RETURN_SIGNAL) { JThrowable.pending = null; return; } if (JThrowable.pending !== null) break; }
            if (this.titleMenu != GDTitleMenu.EMPTY) { if (JThrowable.pending !== null) break;
                jnn(this.titleMenu).paint(graphics, x, y); if (JThrowable.pending !== null) break;
            } if (JThrowable.pending !== null) break;
            if (this.dialog != GDSettingsDialog.EMPTY) { if (JThrowable.pending !== null) break;
                jnn(this.dialog).paint(graphics, x, y); if (JThrowable.pending !== null) break;
            } if (JThrowable.pending !== null) break;
            if (this.shop != GDShopDialog.EMPTY) { if (JThrowable.pending !== null) break;
                jnn(this.shop).paint(graphics, x, y); if (JThrowable.pending !== null) break;
            } if (JThrowable.pending !== null) break;
            if (!JString.isEmpty0(jsnn(this.floatingLabel))) { if (JThrowable.pending !== null) break;
                GDShopDialog.paintNotice(graphics, x, y, this.floatingLabel); if (JThrowable.pending !== null) break;
            } if (JThrowable.pending !== null) break;
            if (this.selector != GDLevelSelector.NONE) { if (JThrowable.pending !== null) break;
                jnn(this.selector).paint(graphics, x, y); if (JThrowable.pending !== null) break;
            } if (JThrowable.pending !== null) break;
            if (this.minimap != GDMinimap.NONE) { if (JThrowable.pending !== null) break;
                jnn(this.minimap).paint(graphics, x, y); if (JThrowable.pending !== null) break;
            } if (JThrowable.pending !== null) break;
            if (!captured && !AndroidUtil.isAndroid() && this.bitmapText == GDBitmapText.EMPTY && JArrays.len(this.worldImage) == 0) { if (JThrowable.pending !== null) break;
                this.paintDebug(graphics); if (JThrowable.pending !== null) break;
            } if (JThrowable.pending !== null) break;
        } while (false); if (JThrowable.pending != null && JThrowable.pending !== JThrowable.RETURN_SIGNAL) {
            let e: JException | null = changetype<JException | null>(JThrowable.take());
            this.logUtil!.put(this.commonStrings!.EXCEPTION, this, "paint", e); if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
    }
    

    paintThreed(graphics: Graphics | null): void {
        if (JThrowable.pending !== null) return;
        if (!this.sceneLayerVisible) {
            return;
        }
        do {
            let viewPosition: ViewPositionBase | null = this.getViewPosition(); if (JThrowable.pending !== null) break;
            let x: i32 = jnn(viewPosition).getX() - this.viewOriginX; if (JThrowable.pending !== null) break;
            let y: i32 = jnn(viewPosition).getY() - this.viewOriginY; if (JThrowable.pending !== null) break;
            let z: i32 = jnn(viewPosition).getZ(); if (JThrowable.pending !== null) break;
            jnn(JArrays.getn(this.indexedAnimationInterfaceArrayP, jnn(this.gdObject).animation)).paintThreedXYZ(graphics, x, y, z); if (JThrowable.pending !== null) break;
            jnn(this.primitiveDrawing).paintThreedXYZ(graphics, x, y, z); if (JThrowable.pending !== null) break;
        } while (false); if (JThrowable.pending != null && JThrowable.pending !== JThrowable.RETURN_SIGNAL) {
            let e: JException | null = changetype<JException | null>(JThrowable.take());
            this.logUtil!.put(this.commonStrings!.EXCEPTION, this, "paintThreed", e); if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
    }
    

    paintPoints(graphics: Graphics | null): void {
    }
    

    paintAngle(angle: i16, graphics: Graphics | null): void {
        let adjustedAngle: i32 = (<i32>(angle));
    }
    

    paintDebug(graphics: Graphics | null): void {
        if (JThrowable.pending !== null) return;
        if (!this.sceneLayerVisible) {
            return;
        }
        super.paintDebug(graphics); if (JThrowable.pending !== null) return;
        jnp(this.getCollidableInferface()).paint(this, graphics); if (JThrowable.pending !== null) return;
    }
    

    setBasicColor(basicColor: BasicColor | null): void {
        if (JThrowable.pending !== null) return;
        jnp(JArrays.get(this.initIndexedAnimationInterfaceArrayP, 0)).setBasicColorP(basicColor); if (JThrowable.pending !== null) return;
    }
    

    setBackgroundBasicColor(basicColor: BasicColor | null): void {
        if (JThrowable.pending !== null) return;
        jnp(JArrays.get(this.initIndexedAnimationInterfaceArrayP, 0)).setBackgroundBasicColorP(basicColor); if (JThrowable.pending !== null) return;
    }
    

    setText_1_int(value: i32): void {
        if (JThrowable.pending !== null) return;
        this.setText_1_String(JInteger.toString1(value)); if (JThrowable.pending !== null) return;
    }
    

    setText_1_String(text: string | null): void {
        if (JThrowable.pending !== null) return;
        let textInterface: TextInterface | null = (changetype<TextInterface | null>(JArrays.get(this.initIndexedAnimationInterfaceArrayP, 0))); if (JThrowable.pending !== null) return;
        if (text == null) {
            textInterface!.setTextWithOnMeasure(this.stringUtil!.EMPTY_STRING, this.textChangeListener); if (JThrowable.pending !== null) return;
        } else {
            textInterface!.setTextWithOnMeasure(text, this.textChangeListener); if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
    }
    

    onMeasure(): void {
        if (JThrowable.pending !== null) return;
        { JThrowable.raise(new JRuntimeException().jinit_JRuntimeException_0()); return; }
    }
    

    Text(): string | null {
        if (JThrowable.pending !== null) return null;
        if (this.textEntryActive) {
            return this.textEntryValue;
        }
        let textInterface: TextInterface | null = (changetype<TextInterface | null>(JArrays.get(this.initIndexedAnimationInterfaceArrayP, 0))); if (JThrowable.pending !== null) return null;
        return textInterface!.getText();
    }
    

    getDimensionalBehavior(): GDTwodBehavior | null {
        return this.dimensionalBehavior;
    }
    

    setValue(value: i32): void {
        if (JThrowable.pending !== null) return;
        { JThrowable.raise(new JRuntimeException().jinit_JRuntimeException_0()); return; }
    }
    

    Value(): i32 {
        if (JThrowable.pending !== null) return 0;
        { JThrowable.raise(new JRuntimeException().jinit_JRuntimeException_0()); return 0; }
        return 0;
    }
    

    toStringAppend(stringBuffer: StringMaker | null): void {
        if (JThrowable.pending !== null) return;
        super.toStringAppend(stringBuffer); if (JThrowable.pending !== null) return;
        if (this.dimensionalBehavior != null) {
            jnp<GDAnimationBehaviorBase | null>(this.dimensionalBehavior!.getAnimationBehavior()).toString2(this.gdObject, stringBuffer); if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
        stringBuffer!.append(JObject.jtoString(this.gdObject)); if (JThrowable.pending !== null) return;
    }
    

    toString(): string | null {
        if (JThrowable.pending !== null) return null;
        let stringBuffer: StringMaker | null = new StringMaker().jinit_StringMaker_0(); if (JThrowable.pending !== null) return null;
        this.toStringAppend(stringBuffer); if (JThrowable.pending !== null) return null;
        return JObject.jtoString(stringBuffer);
    }
}

@global export class MoveProcessor extends Processor {

    jclassName(): string {
        return "org.allbinary.game.layer.MoveProcessor";
    }
    jouter_MoveProcessor: GDGameLayer | null = null;
    jwithOuter_MoveProcessor(outer: GDGameLayer | null): MoveProcessor {
        this.jouter_MoveProcessor = outer;
        return this;
    }
    gameLayer: GDGameLayer | null = null;

    jfields_MoveProcessor(): void {
        
    }
        

        jinit_MoveProcessor_1(gameLayer: GDGameLayer | null): MoveProcessor {
            if (JThrowable.pending !== null) return this;
            super.jinit_Processor_0();
            this.jfields_MoveProcessor();
            this.gameLayer = gameLayer;
            return this;
        }
        

        processt(timeDelta: i64): void {
            if (JThrowable.pending !== null) return;
            this.gameLayer!.move(); if (JThrowable.pending !== null) return;
        }
}

@global export class MoveAndUpdateProcessor extends Processor {

    jclassName(): string {
        return "org.allbinary.game.layer.MoveAndUpdateProcessor";
    }
    jouter_MoveAndUpdateProcessor: GDGameLayer | null = null;
    jwithOuter_MoveAndUpdateProcessor(outer: GDGameLayer | null): MoveAndUpdateProcessor {
        this.jouter_MoveAndUpdateProcessor = outer;
        return this;
    }
    gameLayer: GDGameLayer | null = null;

    jfields_MoveAndUpdateProcessor(): void {
        
    }
        

        jinit_MoveAndUpdateProcessor_1(gameLayer: GDGameLayer | null): MoveAndUpdateProcessor {
            if (JThrowable.pending !== null) return this;
            super.jinit_Processor_0();
            this.jfields_MoveAndUpdateProcessor();
            this.gameLayer = gameLayer;
            return this;
        }
        

        processt(timeDelta: i64): void {
            if (JThrowable.pending !== null) return;
            this.gameLayer!.move(); if (JThrowable.pending !== null) return;
            this.gameLayer!.updateGDObject(timeDelta); if (JThrowable.pending !== null) return;
        }
}

@global export class GDTextChangeListener extends TextChangeListener {

    jclassName(): string {
        return "org.allbinary.game.layer.GDTextChangeListener";
    }
    jouter_GDTextChangeListener: GDGameLayer | null = null;
    jwithOuter_GDTextChangeListener(outer: GDGameLayer | null): GDTextChangeListener {
        this.jouter_GDTextChangeListener = outer;
        return this;
    }
    gameLayer: GDGameLayer | null = null;

    jfields_GDTextChangeListener(): void {
        
    }
        

        jinit_GDTextChangeListener_1(gameLayer: GDGameLayer | null): GDTextChangeListener {
            if (JThrowable.pending !== null) return this;
            super.jinit_TextChangeListener_0();
            this.jfields_GDTextChangeListener();
            this.gameLayer = gameLayer;
            return this;
        }
        

        onMeasure(): void {
            if (JThrowable.pending !== null) return;
            if (!this.gameLayer!.centeredTextBox) {
                this.gameLayer!.onMeasure(); if (JThrowable.pending !== null) return;
            } if (JThrowable.pending !== null) return;
        }
}

