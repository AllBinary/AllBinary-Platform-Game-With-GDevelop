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

::GDGameLayer <- class(::MultiPlayerGameLayer) {
    static jclassname = "GDGameLayer";
    static jpackage = "org.allbinary.game.layer";
    static jinterfaces = " ";
    static jclinitstate = [0, "GDGameLayer"];
    stringUtil = null;
    frameUtil = null;
    scaleFactorFactory = null;
    SCALE_FACTOR = 0;
    SCALE_FACTOR2 = 0;
    quarterWidth = 0;
    quarterHeight = 0;
    combatBaseBehaviorP = null;
    initIndexedAnimationInterfaceArrayP = null;
    indexedAnimationInterfaceArrayP = null;
    resetAnimationBehavior = null;
    velocityInterface = null;
    realX = 0;
    realY = 0;
    dimensionalBehavior = null;
    gameLayerList = null;
    gameLayerDestroyedList = null;
    behaviorList = null;
    rectangleArrayOfArrays = null;
    linkedGDGameLayerList = null;
    tileSurfaces = null;
    spriteMask = null;
    maskSource = false;
    assignment = 0;
    maskAssignment = 0;
    bitmapText = null;
    rectanglePath = null;
    strokeSurface = null;
    abilities = null;
    score = 0.0;
    viewControl = null;
    field = null;
    fieldMask = null;
    barMaximum = 0;
    barValue = 0.0;
    scrollView = null;
    buttonEffect = null;
    styledText = null;
    pathOverlay = null;
    emitters = null;
    tiledImage = false;
    mirrored = false;
    unitWidth = 0;
    fullWidth = 0;
    panelMargins = null;
    panelTiled = false;
    textureOffsetX = 0.0;
    textureOffsetY = 0.0;
    worldImage = null;
    recolorizer = null;
    skeleton = null;
    tiledScene = null;
    grid = null;
    pathFrame = false;
    pathOriginX = 0.0;
    pathOriginY = 0.0;
    hasPathBox = false;
    pathLeft = 0.0;
    pathTop = 0.0;
    pathRight = 0.0;
    pathBottom = 0.0;
    sliderAngle = 0;
    viewOriginX = 0;
    renderView = null;
    lightMap = null;
    selector = null;
    minimap = null;
    chatBubble = null;
    viewOriginY = 0;
    viewZoom = 0.0;
    spriteRasterWidth = 0;
    spriteRasterHeight = 0;
    projectWidth = false;
    titleMenu = null;
    upgradePicker = null;
    gamepadTester = null;
    weaponHud = null;
    characterSelector = null;
    questPanel = null;
    gameOverDialog = null;
    dialogueBox = null;
    transition = null;
    dialog = null;
    shop = null;
    floatingLabel = null;
    sceneLayerVisible = false;
    gdObject = null;
    primitiveDrawing = null;
    scalableProcessor = null;
    moveProcessor = null;
    processor = null;
    velocityBehavior = null;
    centeredTextBox = false;
    textChangeListener = null;
    placementX = 0;
    placementY = 0;
    hasPlacement = false;
    timedAnimation = 0;
    animationPaused = false;
    pausedFrame = 0;
    singleFrameElapsed = 0;
    singleFrameDuration = 0;
    textEntryActive = false;
    textEntryValue = null;

    function initFields_GDGameLayer() {
        this.stringUtil = ::StringUtil.getInstance_0();
        this.frameUtil = ::FrameUtil.getInstance_0();
        this.scaleFactorFactory = ::ScaleFactorFactory.getInstance_0();
        this.SCALE_FACTOR = this.scaleFactorFactory.DEFAULT_SCALE_FACTOR;
        this.SCALE_FACTOR2 = ::jint(this.SCALE_FACTOR * 2);
        this.quarterWidth = ::jint(((this.getHalfWidth_0() >> (1 & 31))) - 1);
        this.quarterHeight = ::jint(((this.getHalfHeight_0() >> (1 & 31))) - 1);
        ;
        ;
        this.indexedAnimationInterfaceArrayP = ::NullIndexedAnimationFactory.staticGet_NULL_INDEXED_ANIMATION_ARRAY();
        ;
        ;
        ;
        ;
        ;
        ;
        ;
        ;
        ;
        this.linkedGDGameLayerList = ::BasicArrayListD().jinit_BasicArrayListD_0();
        this.tileSurfaces = ::GDGameLayer.staticGet_NO_TILE_SURFACES();
        this.spriteMask = this;
        ;
        ;
        ;
        this.bitmapText = ::GDBitmapText.staticGet_EMPTY();
        this.rectanglePath = ::GDRectanglePath.staticGet_EMPTY();
        this.strokeSurface = ::GDStrokeSurface.staticGet_EMPTY();
        this.abilities = ::GDAbilityBar.staticGet_EMPTY();
        ;
        this.viewControl = ::GDViewControl.staticGet_EMPTY();
        this.field = ::GDMarchingField.staticGet_EMPTY();
        this.fieldMask = ::GDMarchingField.staticGet_EMPTY();
        ;
        ;
        this.scrollView = ::GDScrollView.staticGet_EMPTY();
        this.buttonEffect = ::GDButtonEffect.staticGet_EMPTY();
        this.styledText = ::GDRichText.staticGet_NONE();
        this.pathOverlay = ::GDPathMotion.staticGet_EMPTY();
        this.emitters = ::GDGameLayer.staticGet_NO_EMITTERS();
        ;
        ;
        ;
        ;
        this.panelMargins = ::jnewarray(0, 0);
        ;
        ;
        ;
        this.worldImage = ::GDGameLayer.staticGet_NO_WORLD_IMAGE();
        this.recolorizer = ::GDRecolorizer.staticGet_EMPTY();
        this.skeleton = ::GDSkeletalSprite.staticGet_EMPTY();
        this.tiledScene = ::GDTiledScene.staticGet_EMPTY();
        this.grid = ::GDMutableGrid.staticGet_EMPTY();
        ;
        ;
        ;
        ;
        ;
        ;
        ;
        ;
        ;
        ;
        this.renderView = ::GDRenderView.staticGet_EMPTY();
        this.lightMap = ::GDLightMap.staticGet_NONE();
        this.selector = ::GDLevelSelector.staticGet_NONE();
        this.minimap = ::GDMinimap.staticGet_NONE();
        this.chatBubble = ::GDChatBubble.staticGet_NONE();
        ;
        this.viewZoom = 1.0;
        ;
        ;
        ;
        this.titleMenu = ::GDTitleMenu.staticGet_EMPTY();
        this.upgradePicker = ::GDUpgradePicker.staticGet_EMPTY();
        this.gamepadTester = ::GDGamepadTester.staticGet_NONE();
        this.weaponHud = ::GDWeaponHud.staticGet_EMPTY();
        this.characterSelector = ::GDCharacterSelector.staticGet_EMPTY();
        this.questPanel = (("GDQuestUI_Panel" in ::getroottable()) ? ::jinheritedstatic(::GDQuestUI_Panel, "EMPTY") : ::GDQuestUI.staticGet_Panel().EMPTY);
        this.gameOverDialog = ::GDGameOverDialog.staticGet_EMPTY();
        this.dialogueBox = ::GDDialogueBox.staticGet_EMPTY();
        this.transition = ::GDFlashTransition.staticGet_NONE();
        this.dialog = ::GDSettingsDialog.staticGet_EMPTY();
        this.shop = ::GDShopDialog.staticGet_EMPTY();
        this.floatingLabel = "";
        this.sceneLayerVisible = true;
        ;
        ;
        this.scalableProcessor = ::ScalableBaseProcessor.getInstance_0();
        this.moveProcessor = ::GDGameLayer_MoveProcessor().jinit_GDGameLayer_MoveProcessor_2(this, this);
        this.processor = this.moveProcessor;
        this.velocityBehavior = ::DragVelocityBehavior.staticGet_instance();
        ;
        this.textChangeListener = ::GDGameLayer_GDTextChangeListener().jinit_GDGameLayer_GDTextChangeListener_2(this, this);
        ;
        ;
        ;
        this.timedAnimation = ::jint(-1);
        ;
        ;
        ;
        ;
        ;
        this.textEntryValue = "";
    }
    function staticGet_HACK_ANIMATION_NAME() {
        if (!("GDGameLayer.HACK_ANIMATION_NAME" in ::jstatic)) ::jstatic["GDGameLayer.HACK_ANIMATION_NAME"] <- "ttack";
        return ::jstatic["GDGameLayer.HACK_ANIMATION_NAME"];
    }
    function staticSet_HACK_ANIMATION_NAME(value) {
        if (::GDGameLayer.jclinitstate[0] != 3) ::jclinit(::GDGameLayer);
        ::jstatic["GDGameLayer.HACK_ANIMATION_NAME"] <- value;
        return value;
    };
    function staticGet_NO_TILE_SURFACES() {
        if (::GDGameLayer.jclinitstate[0] != 3) {
            ::jclinit(::GDGameLayer);
            if (!("GDGameLayer.NO_TILE_SURFACES" in ::jstatic)) {
                ::jstatic["GDGameLayer.NO_TILE_SURFACES"] <- null;
                ::jstatic["GDGameLayer.NO_TILE_SURFACES"] <- ::jnewarray(0, 0);
            }
        }
        return ::jstatic["GDGameLayer.NO_TILE_SURFACES"];
    }
    function staticSet_NO_TILE_SURFACES(value) {
        if (::GDGameLayer.jclinitstate[0] != 3) ::jclinit(::GDGameLayer);
        ::jstatic["GDGameLayer.NO_TILE_SURFACES"] <- value;
        return value;
    };
    function staticGet_NO_WORLD_IMAGE() {
        if (::GDGameLayer.jclinitstate[0] != 3) {
            ::jclinit(::GDGameLayer);
            if (!("GDGameLayer.NO_WORLD_IMAGE" in ::jstatic)) {
                ::jstatic["GDGameLayer.NO_WORLD_IMAGE"] <- null;
                ::jstatic["GDGameLayer.NO_WORLD_IMAGE"] <- ::jnewarray(0, null);
            }
        }
        return ::jstatic["GDGameLayer.NO_WORLD_IMAGE"];
    }
    function staticSet_NO_WORLD_IMAGE(value) {
        if (::GDGameLayer.jclinitstate[0] != 3) ::jclinit(::GDGameLayer);
        ::jstatic["GDGameLayer.NO_WORLD_IMAGE"] <- value;
        return value;
    };
    function staticGet_SHARED_FRAME_FACTORY() {
        if (::GDGameLayer.jclinitstate[0] != 3) {
            ::jclinit(::GDGameLayer);
            if (!("GDGameLayer.SHARED_FRAME_FACTORY" in ::jstatic)) {
                ::jstatic["GDGameLayer.SHARED_FRAME_FACTORY"] <- null;
                ::jstatic["GDGameLayer.SHARED_FRAME_FACTORY"] <- [::NullRotationAnimationFactory.getFactoryInstance_0()];
            }
        }
        return ::jstatic["GDGameLayer.SHARED_FRAME_FACTORY"];
    }
    function staticSet_SHARED_FRAME_FACTORY(value) {
        if (::GDGameLayer.jclinitstate[0] != 3) ::jclinit(::GDGameLayer);
        ::jstatic["GDGameLayer.SHARED_FRAME_FACTORY"] <- value;
        return value;
    };
    function staticGet_NO_EMITTERS() {
        if (::GDGameLayer.jclinitstate[0] != 3) {
            ::jclinit(::GDGameLayer);
            if (!("GDGameLayer.NO_EMITTERS" in ::jstatic)) {
                ::jstatic["GDGameLayer.NO_EMITTERS"] <- null;
                ::jstatic["GDGameLayer.NO_EMITTERS"] <- ::jnewarray(0, null);
            }
        }
        return ::jstatic["GDGameLayer.NO_EMITTERS"];
    }
    function staticSet_NO_EMITTERS(value) {
        if (::GDGameLayer.jclinitstate[0] != 3) ::jclinit(::GDGameLayer);
        ::jstatic["GDGameLayer.NO_EMITTERS"] <- value;
        return value;
    };
    function staticGet_MAX_ANDROID_SPRITE_EDGE() {
        if (!("GDGameLayer.MAX_ANDROID_SPRITE_EDGE" in ::jstatic)) ::jstatic["GDGameLayer.MAX_ANDROID_SPRITE_EDGE"] <- 2048;
        return ::jstatic["GDGameLayer.MAX_ANDROID_SPRITE_EDGE"];
    }
    function staticSet_MAX_ANDROID_SPRITE_EDGE(value) {
        if (::GDGameLayer.jclinitstate[0] != 3) ::jclinit(::GDGameLayer);
        ::jstatic["GDGameLayer.MAX_ANDROID_SPRITE_EDGE"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::GDGameLayer, ["HACK_ANIMATION_NAME", "NO_TILE_SURFACES", "NO_WORLD_IMAGE", "SHARED_FRAME_FACTORY", "NO_EMITTERS", "MAX_ANDROID_SPRITE_EDGE"]);
    }
    

    function clipToSprite_3(source, anchorX, anchorY) {
        if ((source == this)) {
            return;
        }
        this.spriteMask = source;
        this.maskAssignment = source.assignment;
        source.maskSource = true;
        source.gdObject.maskAnchorX = anchorX;
        source.gdObject.maskAnchorY = anchorY;
    }
    

    function initPathDrawing_4(absolute, fill, outline, thickness) {
        this.initPathDrawing_5(absolute, fill, outline, thickness, true);
    }
    

    function initPathDrawing_5(absolute, fill, outline, thickness, clearBetweenFrames) {
        local drawing = ::GDPrimitiveDrawing().jinit_GDPrimitiveDrawing_0();
        drawing.clearBetweenFrames = clearBetweenFrames;
        drawing.absolute = absolute;
        drawing.color_2(true, fill);
        drawing.color_2(false, outline);
        drawing.outlineSize = thickness;
        this.primitiveDrawing = drawing;
    }
    

    function initRectanglePath_7(width, height, horizontal, vertical, clockwise, corner, easing) {
        this.rectanglePath = ::GDRectanglePath().jinit_GDRectanglePath_8(this, width, height, horizontal, vertical, clockwise, corner, easing);
    }
    

    function rectangleCoordinate_2(owners, property) {
        if (::GDGameLayer.jclinitstate[0] != 3) ::jclinit(::GDGameLayer);
        if ((owners.size_0() == 0)) {
            return 0;
        }
        local owner = owners.get_1(0);
        return ::jint(::Math.round_1(owner.rectanglePath.value_1(property)));
    }
    

    function initAbilityBar_10(atlas, names, width, height, x, y, size, spacing, vertical, keys) {
        this.abilities = ::GDAbilityBar().jinit_GDAbilityBar_10(atlas, names, width, height, x, y, size, spacing, vertical, keys);
        this.gdObject.updateSize_2(width, height);
        this.setWidth_1(width);
        this.setHeight_1(height);
    }
    

    function control_0() {
        if ((this.viewControl == ::GDViewControl.staticGet_EMPTY())) {
            this.viewControl = ::GDViewControl().jinit_GDViewControl_0();
        }
        return this.viewControl;
    }
    

    function initField_4(width, height, cellWidth, cellHeight) {
        this.field = ::GDMarchingField().jinit_GDMarchingField_4(width, height, cellWidth, cellHeight);
    }
    

    function initResourceBar_2(maximum, value) {
        this.barMaximum = maximum;
        this.setBarValue_1(value);
    }
    

    function barValue_0() {
        return this.barValue;
    }
    

    function setBarValue_1(value) {
        this.barValue = ::Math.max_2(0, ::Math.min_2(value, this.barMaximum));
        local frame = ::jint(::Math.round_1(this.barValue));
        if (this.gdObject.setAnimationByIndex_1(frame)) {
            this.resetAnimation_0();
        }
    }
    

    function score_0() {
        return this.score;
    }
    

    function setScore_1(value) {
        this.score = value;
        this.bitmapText.setText_1(("@" + ::jstr((((value == (::jd2l(value)).tofloat()) ? ::Long.toString_1(::jd2l(value)) : ::Double.toString_1(value))))));
    }
    

    function initScore_6(asset, metrics, width, height, rgb, value) {
        this.initBitmapText_6(asset, metrics, 1.0, 0, 0xffffff, "");
        this.bitmapText.colorGlyphs_2("0123456789-.", rgb);
        this.gdObject.updateSize_2(width, height);
        this.setWidth_1(width);
        this.setHeight_1(height);
        this.setScore_1(value);
    }
    

    function initScrollView_5(asset, width, height, track, thumb) {
        this.scrollView = ::GDScrollView().jinit_GDScrollView_5(asset, width, height, track, thumb);
        this.gdObject.updateSize_2(width, height);
        this.setWidth_1(width);
        this.setHeight_1(height);
    }
    

    function textStyle_0() {
        if ((this.styledText == ::GDRichText.staticGet_NONE())) {
            this.styledText = ::GDRichText().jinit_GDRichText_0();
        }
        return this.styledText;
    }
    

    function setTextGeometry_2(width, height) {
        this.gdObject.updateSize_2(width, height);
        this.setWidth_1(width);
        this.setHeight_1(height);
    }
    

    function initBitmapText_6(image, metrics, scale, wrap, tint, initial) {
        if ((this.bitmapText == ::GDBitmapText.staticGet_EMPTY())) {
            this.bitmapText = ::GDBitmapText().jinit_GDBitmapText_6(image, metrics, scale, wrap, tint, initial);
        }
    }
    

    function reflect_4(source, x, y, opacity) {
        this.mirrored = true;
        local original = source.gdObject;
        this.gdObject.zOrder = ::jint(original.zOrder - 1);
        this.setPosition_3(x, y, this.gdObject.zOrder);
        { let jso1 = this.gdObject; jso1.opacity = ::Math.max_2(0, ::Math.min_2(255, opacity)) };
        this.gdObject.scaleX = original.scaleX;
        if ((original.animation < this.initIndexedAnimationInterfaceArrayP.len())) {
            this.gdObject.animation = original.animation;
            this.initIndexedAnimationInterfaceArrayP[original.animation].setFrame_1(source.initIndexedAnimationInterfaceArrayP[original.animation].getFrame_0());
        }
        this.gdObject.setAngle_2(::jshort(-original.Angle_0()), this);
        this.updateGDObject_1(0);
    }
    

    function configureUnits_3(unitWidth, width, height) {
        if ((this.unitWidth == 0)) {
            this.unitWidth = unitWidth;
            this.fullWidth = width;
            this.gdObject.updateSize_2(width, height);
        }
    }
    

    function setUnits_1(value) {
        if ((this.unitWidth > 0)) {
            this.gdObject.updateSize_2(::jint(::Math.max_2(0, ::Math.min_2(this.fullWidth, (value * (this.unitWidth).tofloat())))), this.gdObject.height);
        }
    }
    

    function configurePanel_5(left, top, right, bottom, tiled) {
        if ((this.panelMargins.len() == 0)) {
            this.panelMargins = [left, top, right, bottom];
            this.panelTiled = tiled;
        }
    }
    

    function initGrid_7(image, atlas, columns, rows, size, cells, solid) {
        this.worldImage = [::GDWorldImage().jinit_GDWorldImage_1(image)];
        this.grid = ::GDMutableGrid().jinit_GDMutableGrid_7(this, atlas, columns, rows, size, cells, solid);
    }
    

    function initTiledScene_6(image, map, mode, index, fps, speed) {
        this.worldImage = [::GDWorldImage().jinit_GDWorldImage_1(image)];
        this.tiledScene = ::GDTiledScene().jinit_GDTiledScene_5(map, mode, index, fps, speed);
    }
    

    function pathBox_4(x1, y1, x2, y2) {
        local sx = ::Math.abs_1(this.gdObject.scaleX);
        local sy = ::Math.abs_1(this.gdObject.scaleY);
        this.pathLeft = ((((::Math.min_2(x1, x2)).tofloat() - this.pathOriginX)) * sx);
        this.pathTop = ((((::Math.min_2(y1, y2)).tofloat() - this.pathOriginY)) * sy);
        this.pathRight = (((::Math.max_2(x1, x2) - this.pathOriginX)) * sx);
        this.pathBottom = (((::Math.max_2(y1, y2) - this.pathOriginY)) * sy);
        this.hasPathBox = true;
    }
    

    function hasPathBox_0() {
        return (this.hasPathBox && (::jint(this.gdObject.Angle_0()) == 0));
    }
    

    function pathContact_1(other) {
        return ((((((this.getXP_0()).tofloat() + this.pathRight) >= (other.getXP_0() + other.pathLeft)) && ((other.getXP_0() + other.pathRight) >= ((this.getXP_0()).tofloat() + this.pathLeft))) && (((this.getYP_0()).tofloat() + this.pathBottom) >= (other.getYP_0() + other.pathTop))) && ((other.getYP_0() + other.pathBottom) >= ((this.getYP_0()).tofloat() + this.pathTop)));
    }
    

    function hasPathOrigin_0() {
        return (this.pathFrame && (((this.pathOriginX != 0.0) || (this.pathOriginY != 0.0))));
    }
    

    function spriteOriginX_0() {
        return ::jint(::Math.round_1((this.pathOriginX * ::Math.abs_1(this.gdObject.scaleX))));
    }
    

    function spriteOriginY_0() {
        return ::jint(::Math.round_1((this.pathOriginY * ::Math.abs_1(this.gdObject.scaleY))));
    }
    

    function pathContains_2(x, y) {
        local sx = ::Math.abs_1(this.gdObject.scaleX);
        local sy = ::Math.abs_1(this.gdObject.scaleY);
        local dx = ((::jint(x - this.getXP_0())).tofloat() + (this.pathOriginX * sx));
        local dy = ((::jint(y - this.getYP_0())).tofloat() + (this.pathOriginY * sy));
        return ((((dx >= 0.0) && (dx < (this.gdObject.width * sx))) && (dy >= 0.0)) && (dy < (this.gdObject.height * sy)));
    }
    

    function pathFrame_3(frame, originX, originY) {
        this.hasPathBox = false;
        this.worldImage = frame;
        this.pathFrame = true;
        this.pathOriginX = originX;
        this.pathOriginY = originY;
    }
    

    function setSliderAngle_1(angle) {
        this.sliderAngle = (::GDCameraProjection.getInstance_0().supportsSliderRotation_0() ? angle : 0);
    }
    

    function sliderCoordinate_3(x, y, horizontal) {
        if ((this.sliderAngle == 0)) {
            return (horizontal ? x : y);
        }
        local centerX = (((::jint(this.getXP_0() + this.getX2_0()))).tofloat() * 0.5);
        local centerY = (((::jint(this.getYP_0() + this.getY2_0()))).tofloat() * 0.5);
        local angle = ::Math.toRadians_1(this.sliderAngle);
        local dx = ((x).tofloat() - centerX);
        local dy = ((y).tofloat() - centerY);
        return ::jint(::Math.round_1((horizontal ? ((centerX + (dx * ::Math.cos_1(angle))) + (dy * ::Math.sin_1(angle))) : ((centerY - (dx * ::Math.sin_1(angle))) + (dy * ::Math.cos_1(angle))))));
    }
    

    function initSelector_5(resource, total, unlocked, showStars, positions) {
        if ((this.selector == ::GDLevelSelector.staticGet_NONE())) {
            this.selector = ::GDLevelSelector().jinit_GDLevelSelector_5(resource, total, unlocked, showStars, positions);
        }
    }
    

    function beginMap_13(follow, round, rotate, padding, range, speed, left, top, areaWidth, areaHeight, shiftX, shiftY, elapsed) {
        if ((this.minimap == ::GDMinimap.staticGet_NONE())) {
            this.minimap = ::GDMinimap().jinit_GDMinimap_0();
        }
        this.minimap.begin_14(this, follow, round, rotate, padding, range, speed, left, top, areaWidth, areaHeight, shiftX, shiftY, elapsed);
    }
    

    function configureCharacterSelector_3(labels, bounds, animations) {
        this.gdObject.updateSize_2(bounds[0], bounds[1]);
        this.updateSize_0();
        this.characterSelector = ::GDCharacterSelector().jinit_GDCharacterSelector_3(labels, bounds, animations);
    }
    

    function configureWeaponHud_3(width, height, hotkeys) {
        this.gdObject.width = width;
        this.gdObject.height = height;
        this.weaponHud = ::GDWeaponHud().jinit_GDWeaponHud_3(width, height, hotkeys);
    }
    

    function configureUpgradePicker_8(title, subtitle, rerollText, rerolls, spacing, pause, darken, escape) {
        this.upgradePicker = ::GDUpgradePicker().jinit_GDUpgradePicker_8(title, subtitle, rerollText, rerolls, spacing, pause, darken, escape);
    }
    

    function configureCenteredText_2(width, height) {
        this.centeredTextBox = true;
        this.gdObject.width = width;
        this.gdObject.height = height;
        this.updateSize_0();
    }
    

    function hitTop_0() {
        return (this.getYP_0() - ((this.centeredTextBox ? (this.gdObject.height / 2) : 0)));
    }
    

    function hitBottom_0() {
        return (this.getY2_0() - ((this.centeredTextBox ? (this.gdObject.height / 2) : 0)));
    }
    

    function configureTextBackdrop_1(resource) {
        ::GDCameraProjection.getInstance_0().textBackdrop_2(this, resource);
    }
    

    function jinit_GDGameLayer_16(primitiveDrawing, gameLayerList, gameLayerDestroyedList, behaviorList, velocityInterface, remoteInfo, groupInterface, gdName, animationInterfaceFactoryInterfaceArray, proceduralAnimationInterfaceFactoryInterfaceArray, layerInfo, rectangleArrayOfArrays, viewPosition, gdObject, animationBehavior, rotationAdjustment) {
        if (::GDGameLayer.jclinitstate[0] != 3) ::jclinit(::GDGameLayer);
        ::MultiPlayerGameLayer.jinit_MultiPlayerGameLayer_5.call(this, remoteInfo, groupInterface, gdName, layerInfo, viewPosition);
        this.initFields_GDGameLayer();
        this.primitiveDrawing = primitiveDrawing;
        this.gameLayerList = gameLayerList;
        this.gameLayerDestroyedList = gameLayerDestroyedList;
        this.behaviorList = behaviorList;
        this.gdObject = gdObject;
        this.animationPaused = false;
        this.projectWidth = false;
        this.velocityInterface = velocityInterface;
        this.initPositionXYZ_3(this.gdObject.xP, this.gdObject.yP, this.gdObject.zOrder);
        this.initPosition_0();
        this.worldImage = gdObject.sharedFrame;
        local factories = ((this.worldImage.len() == 0) ? animationInterfaceFactoryInterfaceArray : ::GDGameLayer.staticGet_SHARED_FRAME_FACTORY());
        local size = factories.len();
        local spriteProjection = ::GDCameraProjection.getInstance_0();
        local rasterLimit = (::AndroidUtil.isAndroid_0() ? ::GDGameLayer.staticGet_MAX_ANDROID_SPRITE_EDGE() : ::Integer.staticGet_MAX_VALUE());
        local targetWidth = this.gdObject.Width_1(::NullGraphics.staticGet_NULL_GRAPHICS());
        local targetHeight = this.gdObject.Height_1(::NullGraphics.staticGet_NULL_GRAPHICS());
        local longestSide = ::Math.max_2(targetWidth, targetHeight);
        if ((((longestSide > rasterLimit) && (targetWidth > 0)) && (targetHeight > 0))) {
            this.spriteRasterWidth = ::Math.max_2(1, ::jint((::jldiv((targetWidth * rasterLimit), longestSide))));
            this.spriteRasterHeight = ::Math.max_2(1, ::jint((::jldiv((targetHeight * rasterLimit), longestSide))));
        } else {
            this.spriteRasterWidth = 0;
            this.spriteRasterHeight = 0;
        }
        for (local index = 0; (index < size); index++) {
            local animationName = this.gdObject.getAnimationFromIndex_1(index);
            local scaleProperties = ::ScaleProperties().jinit_ScaleProperties_0();
            scaleProperties.scaleX = ::jtofloat(this.gdObject.initScaleX * this.gdObject.customScale);
            scaleProperties.scaleY = ::jtofloat(this.gdObject.initScaleY * this.gdObject.customScale);
            scaleProperties.scaleWidth = ((this.spriteRasterWidth > 0) ? this.spriteRasterWidth : targetWidth);
            scaleProperties.scaleHeight = ((this.spriteRasterHeight > 0) ? this.spriteRasterHeight : targetHeight);
            if ((((this.spriteRasterWidth == 0) && (animationName != ::StringUtil.getInstance_0().EMPTY_STRING)) && (::jcall(animationName, "indexOf_1", ::GDGameLayer.staticGet_HACK_ANIMATION_NAME()) >= 0))) {
                scaleProperties.shouldScale = true;
            }
            if (!(::jinstanceof(factories[index], "CustomTextBoxIndexedAnimationFactory"))) {
                factories[index].setInitialScale_1(scaleProperties);
            }
        }
        this.initIndexedAnimationInterfaceArrayP = animationBehavior.init_2(this.gdObject, factories);
        foreach (animation in ::jforeach(this.initIndexedAnimationInterfaceArrayP)) {
            spriteProjection.prepareSprite_1(animation);
        }
        this.setIndexedAnimationInterfaceArray_1(this.initIndexedAnimationInterfaceArrayP);
        if (((this.initIndexedAnimationInterfaceArrayP[0].getSize_0() >= 90) && rotationAdjustment)) {
            this.resetAnimationBehavior = ::ResetRotationAnimationBehavior.getInstance_0();
        } else {
            this.resetAnimationBehavior = ::ResetAnimationBehavior.getInstance_0();
        }
        animationBehavior.add_1(this);
        local dimensionalBehavior = null;
        if (((this.initIndexedAnimationInterfaceArrayP.len() > 0) && this.initIndexedAnimationInterfaceArrayP[0].isThreed_0())) {
            dimensionalBehavior = ::GDThreedBehavior().jinit_GDThreedBehavior_2(animationBehavior, this.initIndexedAnimationInterfaceArrayP);
        } else {
            dimensionalBehavior = ::GDTwodBehavior().jinit_GDTwodBehavior_1(animationBehavior);
        }
        this.dimensionalBehavior = dimensionalBehavior;
        this.combatBaseBehaviorP = ::CombatBaseBehavior().jinit_CombatBaseBehavior_2(::DamageableBaseBehavior.getInstance_0(), ::GDDestroyableSimpleBehavior().jinit_GDDestroyableSimpleBehavior_1(this));
        this.dimensionalBehavior.reset_2(this, gdObject);
        this.rectangleArrayOfArrays = rectangleArrayOfArrays;
        return this;
    }
    

    function hasCollisionMask_0() {
        if ((((this.rectangleArrayOfArrays != null) && (this.rectangleArrayOfArrays.len() > 0)) && (this.rectangleArrayOfArrays[0].len() > 0))) {
            return true;
        } else {
            return false;
        }
    }
    

    function setGDObject_1(gdObject) {
        this.assignment += (this.assignment != 2147483647 ? 1 : -4294967295);
        this.gamepadTester = ::GDGamepadTester.staticGet_NONE();
        this.strokeSurface = ::GDStrokeSurface.staticGet_EMPTY();
        if ((this.skeleton != ::GDSkeletalSprite.staticGet_EMPTY())) {
            this.skeleton = ::GDSkeletalSprite.staticGet_EMPTY();
            this.worldImage = ::GDGameLayer.staticGet_NO_WORLD_IMAGE();
        }
        this.spriteMask = this;
        this.maskSource = false;
        local size = this.initIndexedAnimationInterfaceArrayP.len();
        for (local index = 0; (index < size); index++) {
            this.resetFrameTime_1(this.initIndexedAnimationInterfaceArrayP[index]);
            this.initIndexedAnimationInterfaceArrayP[index].setFrame_1(this.frameUtil.getFrameForAngle_2(::jshort(0), 1));
        }
        gdObject.angleP = this.gdObject.angleP;
        this.dimensionalBehavior.getAnimationBehavior_0().setAnimationArray_1(this.initIndexedAnimationInterfaceArrayP);
        this.setIndexedAnimationInterfaceArray_1(this.initIndexedAnimationInterfaceArrayP);
        this.dimensionalBehavior.reset_2(this, gdObject);
        this.gdObject = gdObject;
        this.animationPaused = false;
        this.projectWidth = false;
        this.recolorizer = ::GDRecolorizer.staticGet_EMPTY();
        this.mirrored = false;
        this.emitters = ::GDGameLayer.staticGet_NO_EMITTERS();
        this.initPositionXYZ_3(this.gdObject.xP, this.gdObject.yP, this.gdObject.zOrder);
        this.initPosition_0();
        this.setDestroyed_1(false);
    }
    

    function set_1(gl) {
        local size = this.initIndexedAnimationInterfaceArrayP.len();
        local openGLSurfaceChangedInterface = null;
        for (local index = 0; (index < size); index++) {
            openGLSurfaceChangedInterface = this.initIndexedAnimationInterfaceArrayP[index];
            openGLSurfaceChangedInterface.set_1(gl);
        }
    }
    

    function getVelocityProperties_0() {
        return this.velocityInterface;
    }
    

    function setRotation_1(angleAdjustment) {
        this.dimensionalBehavior.getAnimationBehavior_0().setRotation_2(this, angleAdjustment);
    }
    

    function getInitIndexedAnimationInterfaceArray_0() {
        return this.initIndexedAnimationInterfaceArrayP;
    }
    

    function setIndexedAnimationInterfaceArray_1(animationInterface) {
        this.indexedAnimationInterfaceArrayP = animationInterface;
    }
    

    function getIndexedAnimationInterfaceArray_0() {
        return this.indexedAnimationInterfaceArrayP;
    }
    

    function getIndexedAnimationInterface_0() {
        return this.indexedAnimationInterfaceArrayP[this.gdObject.animation];
    }
    

    function getCombatBaseBehavior_0() {
        return this.combatBaseBehaviorP;
    }
    

    function damage_2(damage, damageType) {
        this.combatBaseBehaviorP.getDamageableBaseBehavior_0().damage_2(damage, damageType);
    }
    

    function getDamage_1(damageType) {
        return this.combatBaseBehaviorP.getDamageableBaseBehavior_0().getDamage_1(damageType);
    }
    

    function isDestroyed_0() {
        return this.combatBaseBehaviorP.getDestroyableBaseBehavior_0().isDestroyed_0();
    }
    

    function setDestroyed_1(destroyed) {
        this.gameLayerList.remove_1(this);
        this.gameLayerDestroyedList.add_1(this);
        this.combatBaseBehaviorP.getDestroyableBaseBehavior_0().setDestroyed_1(destroyed);
    }
    

    function move_0() {
        local velocityX = this.velocityInterface.getVelocityXBasicDecimalP_0().getUnscaled_0();
        local velocityY = this.velocityInterface.getVelocityYBasicDecimalP_0().getUnscaled_0();
        this.realX = (this.realX + velocityX);
        this.realY = (this.realY + velocityY);
        local scaleFactorValue = this.scaleFactorFactory.DEFAULT_SCALE_VALUE;
        local x = ::jint((::jldiv(this.realX, scaleFactorValue)));
        local y = ::jint((::jldiv(this.realY, scaleFactorValue)));
        ::MultiPlayerGameLayer.setPosition_3.call(this, x, y, this.z);
    }
    

    function isMovingX_0() {
        return (::jint(this.velocityInterface.getVelocityXBasicDecimalP_0().getScaled_0() / this.SCALE_FACTOR));
    }
    

    function isMovingY_0() {
        return (::jint(this.velocityInterface.getVelocityYBasicDecimalP_0().getScaled_0() / this.SCALE_FACTOR));
    }
    

    function setPosition_3(x, y, z) {
        ::MultiPlayerGameLayer.setPosition_3.call(this, x, y, z);
        local scaleFactorValue = ::ScaleFactorFactory.getInstance_0().DEFAULT_SCALE_VALUE;
        this.realX = ::jint(x * scaleFactorValue);
        this.realY = ::jint(y * scaleFactorValue);
    }
    

    // jquirrel overload: double double double
    function AddForceUsingPolarCoordinates_3_jo1(angle, length, clearing) {
        this.AddForceUsingPolarCoordinates_3(::jtofloat(angle), ::jtofloat(length), ::jtofloat(clearing));
    }
    

    // jquirrel overload: float float float
    function AddForceUsingPolarCoordinates_3_jo2(angle, length, clearing) {
        local adjustedAngle = ::jshort(::jd2i(angle));
        while ((::jint(adjustedAngle) > 359)) {
            adjustedAngle = ::jshort(::jint(adjustedAngle - 360));
        }
        while ((::jint(adjustedAngle) < 0)) {
            adjustedAngle = ::jshort(::jint(adjustedAngle + 360));
        }
        this.gdObject.forceAngle = ::jint(adjustedAngle);
        this.velocityInterface.setVelocityi_3((::jd2l(length) * this.SCALE_FACTOR2), ::jint(adjustedAngle), 0);
        if ((clearing == 1.0)) {
            if ((this.processor == this.moveProcessor)) {
                this.processor = ::GDGameLayer_MoveAndUpdateProcessor().jinit_GDGameLayer_MoveAndUpdateProcessor_2(this, this);
            }
        }
    }

    // Quirrel: Java overloads of AddForceUsingPolarCoordinates_3 with the same arity, chosen by the argument kinds (Quirrel has one class member per name)
    function AddForceUsingPolarCoordinates_3(jarg0, jarg1, jarg2) {
        if (::jquirreloverload([jarg0, jarg1, jarg2], "double double double")) return this.AddForceUsingPolarCoordinates_3_jo1(jarg0, jarg1, jarg2);
        return this.AddForceUsingPolarCoordinates_3_jo2(jarg0, jarg1, jarg2);
    }
    

    function linearVelocityAngle_0() {
        local vx = this.getVelocityProperties_0().getVelocityXBasicDecimalP_0().getUnscaled_0();
        local vy = this.getVelocityProperties_0().getVelocityYBasicDecimalP_0().getUnscaled_0();
        return ::jint(::Math.round_1(::Math.toDegrees_1(::Math.atan2_2(vy, vx))));
    }
    

    function StopForce_0() {
        this.velocityInterface.setVelocityi_3(0, 0, 0);
    }
    

    // jquirrel overload: double double
    function AddForce_2_jo1(x, y) {
        this.AddForce_2(::jint(::Math.round_1(x)), ::jint(::Math.round_1(y)));
    }
    

    // jquirrel overload: int int
    function AddForce_2_jo2(x, y) {
        this.velocityInterface.getVelocityXBasicDecimalP_0().setint_1(::jint(x * this.SCALE_FACTOR2));
        this.velocityInterface.getVelocityYBasicDecimalP_0().setint_1(::jint(y * this.SCALE_FACTOR2));
    }

    // Quirrel: Java overloads of AddForce_2 with the same arity, chosen by the argument kinds, the most specific (a subclass parameter) first (Quirrel has one class member per name)
    function AddForce_2(jarg0, jarg1) {
        if (::jquirreloverload([jarg0, jarg1], "int int")) return this.AddForce_2_jo2(jarg0, jarg1);
        if (::jquirreloverload([jarg0, jarg1], "double double")) return this.AddForce_2_jo1(jarg0, jarg1);
        return this.AddForce_2_jo2(jarg0, jarg1);
    }
    

    function rememberPlacement_0() {
        this.placementX = this.gdObject.xP;
        this.placementY = this.gdObject.yP;
        this.hasPlacement = true;
    }
    

    function restorePlacement_0() {
        if ((this.titleMenu != ::GDTitleMenu.staticGet_EMPTY())) {
            this.titleMenu.reset_1(this);
        }
        if ((this.upgradePicker != ::GDUpgradePicker.staticGet_EMPTY())) {
            this.upgradePicker.reset_0();
        }
        if ((this.characterSelector != ::GDCharacterSelector.staticGet_EMPTY())) {
            this.characterSelector.reset_0();
        }
        if ((this.gameOverDialog != ::GDGameOverDialog.staticGet_EMPTY())) {
            this.gameOverDialog.reset_0();
        }
        if ((this.dialogueBox != ::GDDialogueBox.staticGet_EMPTY())) {
            this.dialogueBox.reset_0();
        }
        this.transition = ::GDFlashTransition.staticGet_NONE();
        this.textEntryActive = false;
        this.textEntryValue = "";
        if ((this.dialog != ::GDSettingsDialog.staticGet_EMPTY())) {
            this.dialog.reset_1(this);
        }
        if ((this.shop != ::GDShopDialog.staticGet_EMPTY())) {
            this.shop.reset_1(this);
        }
        this.floatingLabel = "";
        if (this.hasPlacement) {
            this.gdObject.setX_1(this.placementX);
            this.gdObject.setY_1(this.placementY);
            this.updatePosition_0();
        }
    }
    

    function updatePosition_0() {
        this.setPosition_3(this.gdObject.xP, this.gdObject.yP, this.gdObject.zOrder);
    }
    

    function updateSize_0() {
        this.setWidth_1(this.gdObject.width);
        this.setHeight_1(this.gdObject.height);
    }
    

    function process_1(timeDelta) {
        this.processor.processt_1(timeDelta);
    }
    

    function updateGDObject_1(timeDelta) {
        this.gdObject.setX_1(this.x);
        this.gdObject.setY_1(this.y);
        this.updateRotation_1(timeDelta);
        local opacity = ::jint(this.gdObject.opacity);
        if ((opacity < 0)) {
            opacity = 0;
        }
        local size = this.initIndexedAnimationInterfaceArrayP.len();
        for (local index = 0; (index < size); index++) {
            this.initIndexedAnimationInterfaceArrayP[index].setAlpha_1(opacity);
            this.scalableProcessor.process_2(this, this.initIndexedAnimationInterfaceArrayP[index]);
            if ((this.gdObject.basicColor != ::BasicColorFactory.getInstance_0().NULL_COLOR)) {
                this.initIndexedAnimationInterfaceArrayP[index].changeBasicColor_1(this.gdObject.basicColor);
            }
        }
    }
    

    function hasAnimationEnded_0() {
        local current = this.initIndexedAnimationInterfaceArrayP[this.gdObject.animation];
        return ::GDIndividualAnimationBehavior.hasAnimationEnded_1(current);
    }
    

    function resetFrameTime_1(animation) {
        if (::jinstanceof(animation.getAnimationBehavior_0(), "IndexedAnimationBehavior")) {
            local behavior = animation.getAnimationBehavior_0();
            behavior.elapsedTime = 0;
        }
    }
    

    function pauseAnimation_0() {
        this.pausedFrame = this.getIndexedAnimationInterface_0().getFrame_0();
        this.animationPaused = true;
    }
    

    function changeFrame_1(frame) {
        this.getIndexedAnimationInterface_0().setFrame_1(frame);
        this.pausedFrame = frame;
    }
    

    function advanceSingleFrame_2(delta, duration) {
        if ((this.timedAnimation != this.gdObject.animation)) {
            this.timedAnimation = this.gdObject.animation;
            this.singleFrameElapsed = 0;
        }
        this.singleFrameDuration = duration;
        if (((!this.animationPaused && (duration >= 0)) && (this.singleFrameElapsed < duration))) {
            this.singleFrameElapsed = (this.singleFrameElapsed + ::Math.round_1((delta * ::Math.abs_1((this.gdObject.timeScale).tofloat()))));
        }
    }
    

    function singleFrameEnded_0() {
        if ((this.timedAnimation != this.gdObject.animation)) {
            return false;
        }
        return ((this.singleFrameDuration >= 0) && (this.singleFrameElapsed >= this.singleFrameDuration));
    }
    

    function resetAnimation_0() {
        this.pausedFrame = 0;
        this.timedAnimation = ::jint(-1);
        this.resetFrameTime_1(this.initIndexedAnimationInterfaceArrayP[this.gdObject.animation]);
        this.resetAnimationBehavior.resetAnimation_2(this.indexedAnimationInterfaceArrayP, this.gdObject.animation);
    }
    

    function animate_1(timeDelta) {
        this.velocityBehavior.reduce_3(this.velocityInterface, 30, 100);
        if ((this.gdObject.video != ::GDVideoTimeline.staticGet_EMPTY())) {
            local clip = this.gdObject.video;
            clip.advance_1(timeDelta);
            { let jso1 = this.gdObject; jso1.animation = clip.strip_0() };
            this.changeFrame_1(clip.offset_0());
        } else if (this.animationPaused) {
            local current = this.getIndexedAnimationInterface_0();
            if ((((current.getFrame_0() != this.pausedFrame) && (this.pausedFrame >= 0)) && (this.pausedFrame < current.getSize_0()))) {
                current.setFrame_1(this.pausedFrame);
            }
        } else {
            this.dimensionalBehavior.getAnimationBehavior_0().animate_3(this.gdObject, this.initIndexedAnimationInterfaceArrayP, timeDelta);
        }
        this.primitiveDrawing.nextFrame_0();
    }
    

    function updateRotation_1(timeDelta) {
        this.dimensionalBehavior.updateRotation_2(this, timeDelta);
    }
    

    function setScaleWidth_1(value) {
        this.gdObject.scaleX = value;
        this.projectWidth = (::GDCameraProjection.getInstance_0().supportsWidthScale_0() && (this.scalableProcessor == ::ScalableBaseProcessor.getInstance_0()));
        if (!this.projectWidth) {
            this.setScalable_0();
            this.updateGDObject_1(0);
        }
        this.updateSize_0();
    }
    

    function setScalable_0() {
        this.projectWidth = false;
        if ((this.scalableProcessor == ::ScalableBaseProcessor.getInstance_0())) {
            local size = this.initIndexedAnimationInterfaceArrayP.len();
            for (local index = 0; (index < size); index++) {
                this.initIndexedAnimationInterfaceArrayP[index].setMaxScale_2(::jtofloat(5.0), ::jtofloat(5.0));
            }
        }
        this.scalableProcessor = ::ScalableProcessor.getInstance_0();
    }
    

    function isDestination_1(gdGameLayer) {
        throw ::RuntimeException().jinit_RuntimeException_0();
    }
    

    function AnimationFrameCount_0() {
        return this.getIndexedAnimationInterface_0().getSize_0();
    }
    

    function paint_1(graphics) {
        this.paintView_4(graphics, this.viewOriginX, this.viewOriginY, false);
    }
    

    function paintView_4(graphics, originX, originY, captured) {
        if (this.maskSource) {
            return;
        }
        local source = this.spriteMask;
        if ((((source == this) || !source.maskSource) || (source.assignment != this.maskAssignment))) {
            this.paintContents_4(graphics, originX, originY, captured);
            return;
        }
        local mask = source.gdObject;
        local width = ::Math.round_1((mask.width * ::Math.abs_1(mask.scaleX)));
        local height = ::Math.round_1((mask.height * ::Math.abs_1(mask.scaleY)));
        if (((width <= 0) || (height <= 0))) {
            return;
        }
        local x = ((source.getXP_0() - ((captured ? originX : source.viewOriginX))) - ::jint(::Math.round_1(((width).tofloat() * mask.maskAnchorX))));
        local y = ((source.getYP_0() - ((captured ? originY : source.viewOriginY))) - ::jint(::Math.round_1(((height).tofloat() * mask.maskAnchorY))));
        local clipX = graphics.getClipX_0();
        local clipY = graphics.getClipY_0();
        local clipWidth = graphics.getClipWidth_0();
        local clipHeight = graphics.getClipHeight_0();
        local projection = ::GDCameraProjection.getInstance_0();
        local saved = projection.clipViewport_5(graphics, x, y, width, height);
        local jthrown0 = null;
        try {
            try {
            this.paintContents_4(graphics, originX, originY, captured);
        } catch (jcaught0) {
            throw jcaught0;
        }
        } catch (jfinally0) {
            jthrown0 = jfinally0;
        }
            projection.restoreViewport_6(graphics, saved, clipX, clipY, clipWidth, clipHeight);
        if (jthrown0 != null) throw jthrown0;
    }
    

    function paintContents_4(graphics, originX, originY, captured) {
        if (!this.sceneLayerVisible) {
            return;
        }
        if ((this.transition.len() != 0)) {
            this.transition[0].paint_1(graphics);
            return;
        }
        if ((this.lightMap != ::GDLightMap.staticGet_NONE())) {
            this.lightMap.paint_1(graphics);
            return;
        }
        if ((this.chatBubble != ::GDChatBubble.staticGet_NONE())) {
            this.chatBubble.paint_2(graphics, this);
            return;
        }
        try {
            ::MultiPlayerGameLayer.paintFirst_1.call(this, graphics);
            local viewPosition = this.getViewPosition_0();
            local x = ::jint(viewPosition.getX_0() - originX);
            local y = ::jint(viewPosition.getY_0() - originY);
            if ((this.strokeSurface != ::GDStrokeSurface.staticGet_EMPTY())) {
                this.strokeSurface.paint_3(graphics, x, y);
                return;
            }
            if (((!captured && (this.renderView != ::GDRenderView.staticGet_EMPTY())) && this.renderView.paint_5(graphics, x, y, this.gdObject.width, this.gdObject.height))) {
                return;
            }
            local zoom = (captured ? 1.0 : this.viewZoom);
            local projection = ::GDCameraProjection.getInstance_0();
            local widthScale = (this.projectWidth ? ::Math.abs_1(this.gdObject.scaleX) : ::jtofloat(1.0));
            if ((widthScale == 0.0)) {
                return;
            }
            local spriteGraphics = ((widthScale == ::jtofloat(1.0)) ? graphics : projection.scaleWidth_3(graphics, widthScale, x));
            if (this.mirrored) {
                projection.reflect_4(graphics, zoom, y, this.gdObject.height);
            } else if ((zoom != 1.0)) {
                projection.transform_2(graphics, zoom);
            }
            if ((this.sliderAngle != 0)) {
                projection.rotateSlider_5(graphics, zoom, this.sliderAngle, ::jint(x + ((::jint(this.getX2_0() - this.getXP_0())) / 2)), ::jint(y + ((::jint(this.getY2_0() - this.getYP_0())) / 2)));
            }
            local palette = this.recolorizer;
            local fade = ((this.gdObject.opacity < 255) && (((palette == ::GDRecolorizer.staticGet_EMPTY()) ? (this.worldImage.len() == 0) : (this.tiledImage || (this.panelMargins.len() > 0)))));
            local previousAlpha = (fade ? projection.beginOpacity_2(graphics, ::Math.max_2(::jtofloat(0.0), ::jfdiv(this.gdObject.opacity, ::jtofloat(255.0)))) : ::jtofloat(1.0));
            local jthrown2 = null; local jfin2 = null; local jret2 = null;
            try {
                try {
                if ((this.field != ::GDMarchingField.staticGet_EMPTY())) {
                    this.field.paintFill_1(graphics);
                }
                if (((this.fieldMask != ::GDMarchingField.staticGet_EMPTY()) && (this.worldImage.len() > 0))) {
                    this.fieldMask.paint_4(spriteGraphics, this.worldImage[0], x, y);
                    { jret2 = null; jfin2 = "r:"; throw ::jfinallyjump; }
                }
                if ((this.emitters.len() != 0)) {
                    this.emitters[0].paint_3(graphics, x, y);
                    { jret2 = null; jfin2 = "r:"; throw ::jfinallyjump; }
                }
                if ((this.pathOverlay != ::GDPathMotion.staticGet_EMPTY())) {
                    this.pathOverlay.paint_4(this, graphics, x, y);
                }
                if ((this.viewControl != ::GDViewControl.staticGet_EMPTY())) {
                    this.viewControl.paint_3(graphics, x, y);
                    { jret2 = null; jfin2 = "r:"; throw ::jfinallyjump; }
                }
                if ((this.dialogueBox != ::GDDialogueBox.staticGet_EMPTY())) {
                    this.dialogueBox.paint_5(graphics, x, y, this.gdObject.width, this.gdObject.height);
                    { jret2 = null; jfin2 = "r:"; throw ::jfinallyjump; }
                }
                if ((this.gameOverDialog != ::GDGameOverDialog.staticGet_EMPTY())) {
                    this.gameOverDialog.paint_5(graphics, x, y, this.gdObject.width, this.gdObject.height);
                    { jret2 = null; jfin2 = "r:"; throw ::jfinallyjump; }
                }
                if ((this.questPanel != (("GDQuestUI_Panel" in ::getroottable()) ? ::jinheritedstatic(::GDQuestUI_Panel, "EMPTY") : ::GDQuestUI.staticGet_Panel().EMPTY))) {
                    this.questPanel.paint_3(graphics, x, y);
                    { jret2 = null; jfin2 = "r:"; throw ::jfinallyjump; }
                }
                if ((this.characterSelector != ::GDCharacterSelector.staticGet_EMPTY())) {
                    this.characterSelector.paint_3(graphics, x, y);
                    { jret2 = null; jfin2 = "r:"; throw ::jfinallyjump; }
                }
                if ((this.weaponHud != ::GDWeaponHud.staticGet_EMPTY())) {
                    this.weaponHud.paint_4(graphics, x, y, ::System.currentTimeMillis_0());
                    { jret2 = null; jfin2 = "r:"; throw ::jfinallyjump; }
                }
                if ((this.gamepadTester.len() > 0)) {
                    this.gamepadTester[0].paint_4(graphics, this, x, y);
                    { jret2 = null; jfin2 = "r:"; throw ::jfinallyjump; }
                }
                if ((this.upgradePicker != ::GDUpgradePicker.staticGet_EMPTY())) {
                    this.upgradePicker.paint_5(graphics, x, y, this.gdObject.width, this.gdObject.height);
                    { jret2 = null; jfin2 = "r:"; throw ::jfinallyjump; }
                }
                if ((this.abilities != ::GDAbilityBar.staticGet_EMPTY())) {
                    this.abilities.paint_3(graphics, x, y);
                    { jret2 = null; jfin2 = "r:"; throw ::jfinallyjump; }
                }
                if (((this.buttonEffect != ::GDButtonEffect.staticGet_EMPTY()) && this.buttonEffect.paint_3(graphics, x, y))) {
                    { jret2 = null; jfin2 = "r:"; throw ::jfinallyjump; }
                }
                if ((this.scrollView != ::GDScrollView.staticGet_EMPTY())) {
                    this.scrollView.paint_3(graphics, x, y);
                    { jret2 = null; jfin2 = "r:"; throw ::jfinallyjump; }
                }
                if (((this.styledText != ::GDRichText.staticGet_NONE()) && this.styledText.paint_4(graphics, this, x, y))) {
                    this.primitiveDrawing.paintXY_3(graphics, x, y);
                } else if (((this.worldImage.len() > 0) || (palette != ::GDRecolorizer.staticGet_EMPTY()))) {
                    local image = ((palette == ::GDRecolorizer.staticGet_EMPTY()) ? this.worldImage[0] : palette.frame_2(this.gdObject.animation, this.getIndexedAnimationInterface_0().getFrame_0()));
                    if (this.pathFrame) {
                        local sx = ::Math.abs_1(this.gdObject.scaleX);
                        local sy = ::Math.abs_1(this.gdObject.scaleY);
                        image.draw_6(graphics, ::jint(x - ::jint(::Math.round_1((this.pathOriginX * sx)))), ::jint(y - ::jint(::Math.round_1((this.pathOriginY * sy)))), this.gdObject.Angle_0(), ::Math.round_1((this.gdObject.width * sx)), ::Math.round_1((this.gdObject.height * sy)));
                    } else if ((this.panelMargins.len() > 0)) {
                        image.panel_7(graphics, x, y, this.gdObject.width, this.gdObject.height, this.panelMargins, this.panelTiled);
                    } else if (this.tiledImage) {
                        image.tile_8(graphics, x, y, this.gdObject.width, this.gdObject.height, ::jd2i(::Math.floor_1(this.textureOffsetX)), ::jd2i(::Math.floor_1(this.textureOffsetY)), ::jint(this.gdObject.opacity));
                    } else {
                        local rgb = ((this.gdObject.basicColor == ::BasicColorFactory.getInstance_0().NULL_COLOR) ? 0xffffff : (::jcall(this.gdObject.basicColor, "intValue_0") & 0xffffff));
                        local opacity = ::Math.max_2(0, ::Math.min_2(255, ::jint(this.gdObject.opacity)));
                        if (((((((((this.worldImage == this.gdObject.sharedFrame) && (this.worldImage.len() > 0)) && (palette == ::GDRecolorizer.staticGet_EMPTY())) && (rgb == 0xffffff)) && (opacity == 255)) && (::jint(this.gdObject.Angle_0()) == 0)) && (this.gdObject.width == image.getSource_0().getWidth_0())) && (this.gdObject.height == image.getSource_0().getHeight_0()))) {
                            graphics.drawImage_4(image.getSource_0(), x, y, (::Graphics.staticGet_LEFT() | ::Graphics.staticGet_TOP()));
                        } else {
                            image.draw_7(graphics, ::jint(x - this.skeleton.offsetX_1(this.gdObject.width)), ::jint(y - this.skeleton.offsetY_1(this.gdObject.height)), this.gdObject.Angle_0(), this.gdObject.width, this.gdObject.height, (::jint(opacity << (24 & 31)) | rgb));
                        }
                    }
                } else if ((this.bitmapText == ::GDBitmapText.staticGet_EMPTY())) {
                    if (this.centeredTextBox) {
                        local text = this.initIndexedAnimationInterfaceArrayP[0];
                        local textX = (x + (((this.gdObject.width - text.getWidth_0())) / 2));
                        local textY = ::jint(y - (text.getFontHeight_0() / 2));
                        this.indexedAnimationInterfaceArrayP[this.gdObject.animation].paintXY_3(spriteGraphics, textX, textY);
                    } else if ((this.spriteRasterWidth > 0)) {
                        local width = this.gdObject.width;
                        local height = this.gdObject.height;
                        local left = spriteGraphics.getClipX_0();
                        local top = spriteGraphics.getClipY_0();
                        local clipWidth = spriteGraphics.getClipWidth_0();
                        local clipHeight = spriteGraphics.getClipHeight_0();
                        local saved = projection.clipViewport_5(spriteGraphics, x, y, width, height);
                        local jthrown3 = null;
                        try {
                            try {
                            local transformed = projection.viewport_5(spriteGraphics, x, y, ::jtofloat(::jfdiv(::jtofloat(width), (::jtofloat(this.spriteRasterWidth)).tofloat())), ::jtofloat(::jfdiv(::jtofloat(height), (::jtofloat(this.spriteRasterHeight)).tofloat())));
                            this.indexedAnimationInterfaceArrayP[this.gdObject.animation].paintXY_3(spriteGraphics, (transformed ? 0 : x), (transformed ? 0 : y));
                        } catch (jcaught3) {
                            throw jcaught3;
                        }
                        } catch (jfinally3) {
                            jthrown3 = jfinally3;
                        }
                            projection.restoreViewport_6(spriteGraphics, saved, left, top, clipWidth, clipHeight);
                        if (jthrown3 != null) throw jthrown3;
                    } else {
                        this.indexedAnimationInterfaceArrayP[this.gdObject.animation].paintXY_3(spriteGraphics, x, y);
                    }
                    this.primitiveDrawing.paintXY_3(graphics, x, y);
                } else if ((this.gdObject.opacity > 0)) {
                    this.bitmapText.paint_3(graphics, x, y);
                }
            } catch (jcaught2) {
                throw jcaught2;
            }
            } catch (jfinally2) {
                if (jfinally2 != ::jfinallyjump) jthrown2 = jfinally2;
            }
                if (fade) {
                    projection.endOpacity_2(graphics, previousAlpha);
                }
                if ((((this.sliderAngle != 0) || this.mirrored) || (zoom != 1.0))) {
                    projection.transform_2(graphics, 1.0);
                }
            if (jthrown2 != null) throw jthrown2;
            if (jfin2 != null) {
                if (jfin2 == "r:") return jret2;
            }
            if ((this.titleMenu != ::GDTitleMenu.staticGet_EMPTY())) {
                this.titleMenu.paint_3(graphics, x, y);
            }
            if ((this.dialog != ::GDSettingsDialog.staticGet_EMPTY())) {
                this.dialog.paint_3(graphics, x, y);
            }
            if ((this.shop != ::GDShopDialog.staticGet_EMPTY())) {
                this.shop.paint_3(graphics, x, y);
            }
            if (!::jcall(this.floatingLabel, "isEmpty_0")) {
                ::GDShopDialog.paintNotice_4(graphics, x, y, this.floatingLabel);
            }
            if ((this.selector != ::GDLevelSelector.staticGet_NONE())) {
                this.selector.paint_3(graphics, x, y);
            }
            if ((this.minimap != ::GDMinimap.staticGet_NONE())) {
                this.minimap.paint_3(graphics, x, y);
            }
            if ((((!captured && !::AndroidUtil.isAndroid_0()) && (this.bitmapText == ::GDBitmapText.staticGet_EMPTY())) && (this.worldImage.len() == 0))) {
                this.paintDebug_1(graphics);
            }
        } catch (jcaught1v) {
            local jcaught1 = ::jcatch(jcaught1v);
            if (::jinstanceof(jcaught1, "Exception")) {
                local e = jcaught1;
            this.logUtil.put_4(this.commonStrings.EXCEPTION, this, "paint", e);
            } else {
                throw jcaught1;
            }
        }
    }
    

    function paintThreed_1(graphics) {
        if (!this.sceneLayerVisible) {
            return;
        }
        try {
            local viewPosition = this.getViewPosition_0();
            local x = ::jint(viewPosition.getX_0() - this.viewOriginX);
            local y = ::jint(viewPosition.getY_0() - this.viewOriginY);
            local z = viewPosition.getZ_0();
            this.indexedAnimationInterfaceArrayP[this.gdObject.animation].paintThreedXYZ_4(graphics, x, y, z);
            this.primitiveDrawing.paintThreedXYZ_4(graphics, x, y, z);
        } catch (jcaught4v) {
            local jcaught4 = ::jcatch(jcaught4v);
            if (::jinstanceof(jcaught4, "Exception")) {
                local e = jcaught4;
            this.logUtil.put_4(this.commonStrings.EXCEPTION, this, "paintThreed", e);
            } else {
                throw jcaught4;
            }
        }
    }
    

    function paintPoints_1(graphics) {
    }
    

    function paintAngle_2(angle, graphics) {
        local adjustedAngle = ::jint(angle);
    }
    

    function paintDebug_1(graphics) {
        if (!this.sceneLayerVisible) {
            return;
        }
        ::MultiPlayerGameLayer.paintDebug_1.call(this, graphics);
        this.getCollidableInferface_0().paint_2(this, graphics);
    }
    

    function setBasicColor_1(basicColor) {
        this.initIndexedAnimationInterfaceArrayP[0].setBasicColorP_1(basicColor);
    }
    

    function setBackgroundBasicColor_1(basicColor) {
        this.initIndexedAnimationInterfaceArrayP[0].setBackgroundBasicColorP_1(basicColor);
    }
    

    // jquirrel overload: int
    function setText_1_jo1(value) {
        this.setText_1(::Integer.toString_1(value));
    }
    

    // jquirrel overload: String
    function setText_1_jo2(text) {
        local textInterface = (this.initIndexedAnimationInterfaceArrayP[0]);
        if ((text == null)) {
            textInterface.setTextWithOnMeasure_2(this.stringUtil.EMPTY_STRING, this.textChangeListener);
        } else {
            textInterface.setTextWithOnMeasure_2(text, this.textChangeListener);
        }
    }

    // Quirrel: Java overloads of setText_1 with the same arity, chosen by the argument kinds (Quirrel has one class member per name)
    function setText_1(jarg0) {
        if (::jquirreloverload([jarg0], "int")) return this.setText_1_jo1(jarg0);
        return this.setText_1_jo2(jarg0);
    }
    

    function onMeasure_0() {
        throw ::RuntimeException().jinit_RuntimeException_0();
    }
    

    function Text_0() {
        if (this.textEntryActive) {
            return this.textEntryValue;
        }
        local textInterface = (this.initIndexedAnimationInterfaceArrayP[0]);
        return textInterface.getText_0();
    }
    

    function getDimensionalBehavior_0() {
        return this.dimensionalBehavior;
    }
    

    function setValue_1(value) {
        throw ::RuntimeException().jinit_RuntimeException_0();
    }
    

    function Value_0() {
        throw ::RuntimeException().jinit_RuntimeException_0();
    }
    

    function toStringAppend_1(stringBuffer) {
        ::MultiPlayerGameLayer.toStringAppend_1.call(this, stringBuffer);
        if ((this.dimensionalBehavior != null)) {
            ::jcall(this.dimensionalBehavior.getAnimationBehavior_0(), "toString_2", this.gdObject, stringBuffer);
        }
        stringBuffer.append_1(::jcall(this.gdObject, "toString_0"));
    }
    

    function toString_0() {
        local stringBuffer = ::StringMaker().jinit_StringMaker_0();
        this.toStringAppend_1(stringBuffer);
        return ::jcall(stringBuffer, "toString_0");
    }
}

::GDGameLayer_MoveProcessor <- class(::Processor) {
    static jclassname = "GDGameLayer_MoveProcessor";
    static jpackage = "org.allbinary.game.layer";
    static jinterfaces = " ";
    jouter = null;
    gameLayer = null;

    function initFields_GDGameLayer_MoveProcessor() {
            ;
            ;
    }
        

        function jinit_GDGameLayer_MoveProcessor_2(jouter, gameLayer) {
            ::Processor.jinit_Processor_0.call(this);
            this.initFields_GDGameLayer_MoveProcessor();
            this.jouter = jouter;
            this.gameLayer = gameLayer;
            return this;
        }
        

        function processt_1(timeDelta) {
            this.gameLayer.move_0();
        }
}

::GDGameLayer_MoveAndUpdateProcessor <- class(::Processor) {
    static jclassname = "GDGameLayer_MoveAndUpdateProcessor";
    static jpackage = "org.allbinary.game.layer";
    static jinterfaces = " ";
    jouter = null;
    gameLayer = null;

    function initFields_GDGameLayer_MoveAndUpdateProcessor() {
            ;
            ;
    }
        

        function jinit_GDGameLayer_MoveAndUpdateProcessor_2(jouter, gameLayer) {
            ::Processor.jinit_Processor_0.call(this);
            this.initFields_GDGameLayer_MoveAndUpdateProcessor();
            this.jouter = jouter;
            this.gameLayer = gameLayer;
            return this;
        }
        

        function processt_1(timeDelta) {
            this.gameLayer.move_0();
            this.gameLayer.updateGDObject_1(timeDelta);
        }
}

::GDGameLayer_GDTextChangeListener <- class(::TextChangeListener) {
    static jclassname = "GDGameLayer_GDTextChangeListener";
    static jpackage = "org.allbinary.game.layer";
    static jinterfaces = " ";
    jouter = null;
    gameLayer = null;

    function initFields_GDGameLayer_GDTextChangeListener() {
            ;
            ;
    }
        

        function jinit_GDGameLayer_GDTextChangeListener_2(jouter, gameLayer) {
            ::TextChangeListener.jinit_TextChangeListener_0.call(this);
            this.initFields_GDGameLayer_GDTextChangeListener();
            this.jouter = jouter;
            this.gameLayer = gameLayer;
            return this;
        }
        

        function onMeasure_0() {
            if (!this.gameLayer.centeredTextBox) {
                this.gameLayer.onMeasure_0();
            }
        }
}


