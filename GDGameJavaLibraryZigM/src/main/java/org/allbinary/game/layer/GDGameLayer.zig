//
// AllBinary Open License Version 1
// Copyright (c) 2011 AllBinary
//
// By agreeing to this license you and any business entity you represent are
// legally bound to the AllBinary Open License Version 1 legal agreement.
//
// You may obtain the AllBinary Open License Version 1 legal agreement from
// AllBinary or the root directory of AllBinary's AllBinary Platform repository.
//
// Created By: Travis Berthelot
//  
// Generated Code Do Not Modify
// package org.allbinary.game.layer

const std = @import("std");
const allocator = @import("zig/JavaHeap.zig").allocator;
const JavaRc = @import("zig/JavaRc.zig");
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
// const GL = @import("javax/microedition/khronos/opengles/GL.zig").GL;
// const Graphics = @import("javax/microedition/lcdui/Graphics.zig").Graphics;
const AndroidUtil = @import("org/allbinary/AndroidUtil.zig").AndroidUtil;
const GDPathMotion = @import("org/allbinary/game/canvas/GDPathMotion.zig").GDPathMotion;
const GDTitleMenu = @import("org/allbinary/game/canvas/GDTitleMenu.zig").GDTitleMenu;
const GDUpgradePicker = @import("org/allbinary/game/canvas/GDUpgradePicker.zig").GDUpgradePicker;
const GDGamepadTester = @import("org/allbinary/game/canvas/GDGamepadTester.zig").GDGamepadTester;
const GDWeaponHud = @import("org/allbinary/game/canvas/GDWeaponHud.zig").GDWeaponHud;
const GDCharacterSelector = @import("org/allbinary/game/canvas/GDCharacterSelector.zig").GDCharacterSelector;
const GDQuestUI = @import("org/allbinary/game/canvas/GDQuestUI.zig").GDQuestUI;
const GDGameOverDialog = @import("org/allbinary/game/canvas/GDGameOverDialog.zig").GDGameOverDialog;
const GDDialogueBox = @import("org/allbinary/game/canvas/GDDialogueBox.zig").GDDialogueBox;
const GDFlashTransition = @import("org/allbinary/game/canvas/GDFlashTransition.zig").GDFlashTransition;
const GDRecolorizer = @import("org/allbinary/game/canvas/GDRecolorizer.zig").GDRecolorizer;
const GDSettingsDialog = @import("org/allbinary/game/canvas/GDSettingsDialog.zig").GDSettingsDialog;
const GDShopDialog = @import("org/allbinary/game/canvas/GDShopDialog.zig").GDShopDialog;
// const NullGraphics = @import("javax/microedition/lcdui/NullGraphics.zig").NullGraphics;
const Animation = @import("org/allbinary/animation/Animation.zig").Animation;
const AnimationInterfaceFactoryInterface = @import("org/allbinary/animation/AnimationInterfaceFactoryInterface.zig").AnimationInterfaceFactoryInterface;
const BasicAnimationInterfaceFactoryInterface = @import("org/allbinary/animation/BasicAnimationInterfaceFactoryInterface.zig").BasicAnimationInterfaceFactoryInterface;
const IndexedAnimation = @import("org/allbinary/animation/IndexedAnimation.zig").IndexedAnimation;
const IndexedAnimationBehavior = @import("org/allbinary/animation/IndexedAnimationBehavior.zig").IndexedAnimationBehavior;
const NullIndexedAnimationFactory = @import("org/allbinary/animation/NullIndexedAnimationFactory.zig").NullIndexedAnimationFactory;
const NullRotationAnimationFactory = @import("org/allbinary/animation/NullRotationAnimationFactory.zig").NullRotationAnimationFactory;
const RotationAnimation = @import("org/allbinary/animation/RotationAnimation.zig").RotationAnimation;
const CustomTextBoxIndexedAnimationFactory = @import("org/allbinary/animation/text/CustomTextBoxIndexedAnimationFactory.zig").CustomTextBoxIndexedAnimationFactory;
const TextChangeListener = @import("org/allbinary/animation/text/TextChangeListener.zig").TextChangeListener;
const Processor = @import("org/allbinary/canvas/Processor.zig").Processor;
const CombatBaseBehavior = @import("org/allbinary/game/combat/CombatBaseBehavior.zig").CombatBaseBehavior;
const DamageableBaseBehavior = @import("org/allbinary/game/combat/damage/DamageableBaseBehavior.zig").DamageableBaseBehavior;
const GDDestroyableSimpleBehavior = @import("org/allbinary/game/combat/destroy/GDDestroyableSimpleBehavior.zig").GDDestroyableSimpleBehavior;
const GDObject = @import("org/allbinary/game/layout/GDObject.zig").GDObject;
const GDVideoTimeline = @import("org/allbinary/game/layout/GDVideoTimeline.zig").GDVideoTimeline;
const Group = @import("org/allbinary/game/identification/Group.zig").Group;
const MultiPlayerGameLayer = @import("org/allbinary/game/multiplayer/layer/MultiPlayerGameLayer.zig").MultiPlayerGameLayer;
const RemoteInfo = @import("org/allbinary/game/multiplayer/layer/RemoteInfo.zig").RemoteInfo;
const VelocityProperties = @import("org/allbinary/game/physics/velocity/VelocityProperties.zig").VelocityProperties;
const DragVelocityBehavior = @import("org/allbinary/game/physics/velocity/DragVelocityBehavior.zig").DragVelocityBehavior;
const VelocityBehaviorBase = @import("org/allbinary/game/physics/velocity/VelocityBehaviorBase.zig").VelocityBehaviorBase;
const Rectangle = @import("org/allbinary/graphics/Rectangle.zig").Rectangle;
const BasicColor = @import("org/allbinary/graphics/color/BasicColor.zig").BasicColor;
const OpenGLSurfaceChangedInterface = @import("org/allbinary/image/opengles/OpenGLSurfaceChangedInterface.zig").OpenGLSurfaceChangedInterface;
const StringMaker = @import("org/allbinary/logic/string/StringMaker.zig").StringMaker;
const ScaleFactorFactory = @import("org/allbinary/logic/math/ScaleFactorFactory.zig").ScaleFactorFactory;
const StringUtil = @import("org/allbinary/logic/string/StringUtil.zig").StringUtil;
const FrameUtil = @import("org/allbinary/math/FrameUtil.zig").FrameUtil;
const ScaleProperties = @import("org/allbinary/media/ScaleProperties.zig").ScaleProperties;
const BasicArrayList = @import("org/allbinary/util/BasicArrayList.zig").BasicArrayList;
const BasicArrayListD = @import("org/allbinary/util/BasicArrayListD.zig").BasicArrayListD;
const ViewPosition = @import("org/allbinary/view/ViewPosition.zig").ViewPosition;
const ViewPositionBase = @import("org/allbinary/view/ViewPositionBase.zig").ViewPositionBase;
const TextInterface = @import("org/allbinary/animation/text/TextInterface.zig").TextInterface;
const BasicColorFactory = @import("org/allbinary/graphics/color/BasicColorFactory.zig").BasicColorFactory;
const GDAbilityBar = @import("org/allbinary/game/layer/GDAbilityBar.zig").GDAbilityBar;
const GDAnimationBehaviorBase = @import("org/allbinary/game/layer/GDAnimationBehaviorBase.zig").GDAnimationBehaviorBase;
const GDBitmapText = @import("org/allbinary/game/layer/GDBitmapText.zig").GDBitmapText;
const GDButtonEffect = @import("org/allbinary/game/layer/GDButtonEffect.zig").GDButtonEffect;
const GDCameraProjection = @import("org/allbinary/game/layer/GDCameraProjection.zig").GDCameraProjection;
const GDChatBubble = @import("org/allbinary/game/layer/GDChatBubble.zig").GDChatBubble;
const GDIndividualAnimationBehavior = @import("org/allbinary/game/layer/GDIndividualAnimationBehavior.zig").GDIndividualAnimationBehavior;
const GDLevelSelector = @import("org/allbinary/game/layer/GDLevelSelector.zig").GDLevelSelector;
const GDLightMap = @import("org/allbinary/game/layer/GDLightMap.zig").GDLightMap;
const GDMarchingField = @import("org/allbinary/game/layer/GDMarchingField.zig").GDMarchingField;
const GDMinimap = @import("org/allbinary/game/layer/GDMinimap.zig").GDMinimap;
const GDMutableGrid = @import("org/allbinary/game/layer/GDMutableGrid.zig").GDMutableGrid;
const GDParticleEmitter = @import("org/allbinary/game/layer/GDParticleEmitter.zig").GDParticleEmitter;
const GDPrimitiveDrawing = @import("org/allbinary/game/layer/GDPrimitiveDrawing.zig").GDPrimitiveDrawing;
const GDRectanglePath = @import("org/allbinary/game/layer/GDRectanglePath.zig").GDRectanglePath;
const GDRenderView = @import("org/allbinary/game/layer/GDRenderView.zig").GDRenderView;
const GDRichText = @import("org/allbinary/game/layer/GDRichText.zig").GDRichText;
const GDScrollView = @import("org/allbinary/game/layer/GDScrollView.zig").GDScrollView;
const GDSkeletalSprite = @import("org/allbinary/game/layer/GDSkeletalSprite.zig").GDSkeletalSprite;
const GDStrokeSurface = @import("org/allbinary/game/layer/GDStrokeSurface.zig").GDStrokeSurface;
const GDThreedBehavior = @import("org/allbinary/game/layer/GDThreedBehavior.zig").GDThreedBehavior;
const GDTiledScene = @import("org/allbinary/game/layer/GDTiledScene.zig").GDTiledScene;
const GDTwodBehavior = @import("org/allbinary/game/layer/GDTwodBehavior.zig").GDTwodBehavior;
const GDViewControl = @import("org/allbinary/game/layer/GDViewControl.zig").GDViewControl;
const GDWorldImage = @import("org/allbinary/game/layer/GDWorldImage.zig").GDWorldImage;
const ResetAnimationBehavior = @import("org/allbinary/game/layer/ResetAnimationBehavior.zig").ResetAnimationBehavior;
const ResetRotationAnimationBehavior = @import("org/allbinary/game/layer/ResetRotationAnimationBehavior.zig").ResetRotationAnimationBehavior;
const ScalableBaseProcessor = @import("org/allbinary/game/layer/ScalableBaseProcessor.zig").ScalableBaseProcessor;
const ScalableProcessor = @import("org/allbinary/game/layer/ScalableProcessor.zig").ScalableProcessor;
const System = @import("java/lang/System.zig").System;
const Integer = @import("java/lang/Integer.zig").Integer;
const Long = @import("java/lang/Long.zig").Long;
const Double = @import("java/lang/Double.zig").Double;
const Exception = @import("java/lang/Exception.zig").Exception;
const RuntimeException = @import("java/lang/RuntimeException.zig").RuntimeException;
const Math = @import("java/lang/Math.zig").Math;
const Panel = GDQuestUI.Panel;

pub const GDGameLayer = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.game.layer.GDGameLayer";
    base: MultiPlayerGameLayer = undefined,
    stringUtil: ?*StringUtil = null,
    frameUtil: ?*FrameUtil = null,
    scaleFactorFactory: ?*ScaleFactorFactory = null,
    SCALE_FACTOR: i32 = 0,
    SCALE_FACTOR2: i32 = 0,
    quarterWidth: i32 = 0,
    quarterHeight: i32 = 0,
    combatBaseBehaviorP: ?*CombatBaseBehavior = null,
    initIndexedAnimationInterfaceArrayP: []?*IndexedAnimation = &.{},
    indexedAnimationInterfaceArrayP: []?*IndexedAnimation = &.{},
    resetAnimationBehavior: ?*ResetAnimationBehavior = null,
    velocityInterface: ?*VelocityProperties = null,
    realX: i64 = 0,
    realY: i64 = 0,
    dimensionalBehavior: ?*GDTwodBehavior = null,
    gameLayerList: ?*BasicArrayList = null,
    gameLayerDestroyedList: ?*BasicArrayList = null,
    behaviorList: ?*BasicArrayList = null,
    rectangleArrayOfArrays: [][]?*Rectangle = &.{},
    linkedGDGameLayerList: ?*BasicArrayList = null,
    tileSurfaces: []i32 = &.{},
    spriteMask: ?*GDGameLayer = null,
    maskSource: bool = false,
    assignment: i32 = 0,
    maskAssignment: i32 = 0,
    bitmapText: ?*GDBitmapText = null,
    rectanglePath: ?*GDRectanglePath = null,
    strokeSurface: ?*GDStrokeSurface = null,
    abilities: ?*GDAbilityBar = null,
    score_Field: f64 = 0.0,
    viewControl: ?*GDViewControl = null,
    field: ?*GDMarchingField = null,
    fieldMask: ?*GDMarchingField = null,
    barMaximum: i32 = 0,
    barValue_Field: f64 = 0.0,
    scrollView: ?*GDScrollView = null,
    buttonEffect: ?*GDButtonEffect = null,
    styledText: ?*GDRichText = null,
    pathOverlay: ?*GDPathMotion = null,
    emitters: []?*GDParticleEmitter = &.{},
    tiledImage: bool = false,
    mirrored: bool = false,
    unitWidth: i32 = 0,
    fullWidth: i32 = 0,
    panelMargins: []i32 = &.{},
    panelTiled: bool = false,
    textureOffsetX: f64 = 0.0,
    textureOffsetY: f64 = 0.0,
    worldImage: []?*GDWorldImage = &.{},
    recolorizer: ?*GDRecolorizer = null,
    skeleton: ?*GDSkeletalSprite = null,
    tiledScene: ?*GDTiledScene = null,
    grid: ?*GDMutableGrid = null,
    pathFrame_Field: bool = false,
    pathOriginX: f64 = 0.0,
    pathOriginY: f64 = 0.0,
    hasPathBox_Field: bool = false,
    pathLeft: f64 = 0.0,
    pathTop: f64 = 0.0,
    pathRight: f64 = 0.0,
    pathBottom: f64 = 0.0,
    sliderAngle: i32 = 0,
    viewOriginX: i32 = 0,
    renderView: ?*GDRenderView = null,
    lightMap: ?*GDLightMap = null,
    selector: ?*GDLevelSelector = null,
    minimap: ?*GDMinimap = null,
    chatBubble: ?*GDChatBubble = null,
    viewOriginY: i32 = 0,
    viewZoom: f64 = 0.0,
    spriteRasterWidth: i32 = 0,
    spriteRasterHeight: i32 = 0,
    projectWidth: bool = false,
    titleMenu: ?*GDTitleMenu = null,
    upgradePicker: ?*GDUpgradePicker = null,
    gamepadTester: []?*GDGamepadTester = &.{},
    weaponHud: ?*GDWeaponHud = null,
    characterSelector: ?*GDCharacterSelector = null,
    questPanel: ?*Panel = null,
    gameOverDialog: ?*GDGameOverDialog = null,
    dialogueBox: ?*GDDialogueBox = null,
    transition: []?*GDFlashTransition = &.{},
    dialog: ?*GDSettingsDialog = null,
    shop: ?*GDShopDialog = null,
    floatingLabel: ?*String = null,
    sceneLayerVisible: bool = false,
    gdObject: ?*GDObject = null,
    primitiveDrawing: ?*Animation = null,
    scalableProcessor: ?*ScalableBaseProcessor = null,
    moveProcessor: ?*Processor = null,
    processor: ?*Processor = null,
    velocityBehavior: ?*VelocityBehaviorBase = null,
    centeredTextBox: bool = false,
    textChangeListener: ?*TextChangeListener = null,
    placementX: i32 = 0,
    placementY: i32 = 0,
    hasPlacement: bool = false,
    timedAnimation: i32 = 0,
    animationPaused: bool = false,
    pausedFrame: i32 = 0,
    singleFrameElapsed: i64 = 0,
    singleFrameDuration: i32 = 0,
    textEntryActive: bool = false,
    textEntryValue: ?*String = null,
    pub const HACK_ANIMATION_NAME: ?*String = String.literal("ttack");
    pub var NO_TILE_SURFACES: []i32 = &.{};
    pub var NO_WORLD_IMAGE: []?*GDWorldImage = &.{};
    pub var SHARED_FRAME_FACTORY: []?*AnimationInterfaceFactoryInterface = &.{};
    pub var NO_EMITTERS: []?*GDParticleEmitter = &.{};
    pub const MAX_ANDROID_SPRITE_EDGE: i32 = 2048;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        JavaRc.store(&NO_TILE_SURFACES, array_N68147: { const array_N68147_array = Inheritance.allocateArray(i32, @intCast(0)) catch unreachable; @memset(array_N68147_array, 0); break :array_N68147 array_N68147_array; });
        JavaRc.store(&NO_WORLD_IMAGE, array_N73841: { const array_N73841_array = Inheritance.allocateArray(?*GDWorldImage, @intCast(0)) catch unreachable; @memset(array_N73841_array, null); break :array_N73841 array_N73841_array; });
        JavaRc.store(&SHARED_FRAME_FACTORY, Inheritance.arrayDupe(?*AnimationInterfaceFactoryInterface, &[_]?*AnimationInterfaceFactoryInterface{ Inheritance.upcast(?*AnimationInterfaceFactoryInterface, (Inheritance.jx(NullRotationAnimationFactory.getFactoryInstance()) orelse return)) }));
        JavaRc.store(&NO_EMITTERS, array_N73987: { const array_N73987_array = Inheritance.allocateArray(?*GDParticleEmitter, @intCast(0)) catch unreachable; @memset(array_N73987_array, null); break :array_N73987 array_N73987_array; });
    }

    var jclinit_state: u8 = 0;
    pub fn jclinit() bool {
        const jclinit_now = @atomicLoad(u8, &jclinit_state, .acquire);
        if (jclinit_now == 2) return false;
        if (jclinit_now == 3) return Inheritance.classInitFailed("org.allbinary.game.layer.GDGameLayer");
        Inheritance.classInitEnter();
        if (jclinit_state != 0) {
            Inheritance.classInitExit();
            return jclinit_state == 3 and Inheritance.classInitFailed("org.allbinary.game.layer.GDGameLayer");
        }
        jclinit_state = 1;
        defer {
            @atomicStore(u8, &jclinit_state, if (Inheritance.thrown()) 3 else 2, .release);
            Inheritance.classInitExit();
        }
        if (Inheritance.initialize(MultiPlayerGameLayer)) return true;
        staticInit();
        if (Inheritance.thrown()) return Inheritance.initializerFailed();
        return false;
    }

    fn initFields(this: *Self) void {
        JavaRc.store(&this.stringUtil, Inheritance.upcast(?*StringUtil, (Inheritance.jx(StringUtil.getInstance()) orelse return)));
        JavaRc.store(&this.frameUtil, Inheritance.upcast(?*FrameUtil, (Inheritance.jx(FrameUtil.getInstance()) orelse return)));
        JavaRc.store(&this.scaleFactorFactory, Inheritance.upcast(?*ScaleFactorFactory, (Inheritance.jx(ScaleFactorFactory.getInstance()) orelse return)));
        this.SCALE_FACTOR = Inheritance.fieldPointer((this.scaleFactorFactory orelse { Inheritance.raiseNull(); return; }), "DEFAULT_SCALE_FACTOR").*;
        this.SCALE_FACTOR2 = (this.SCALE_FACTOR *% @as(i32, 2));
        this.quarterWidth = ((((Inheritance.jx(Inheritance.call(this, "getHalfWidth", .{  })) orelse return) >> 1)) -% @as(i32, 1));
        this.quarterHeight = ((((Inheritance.jx(Inheritance.call(this, "getHalfHeight", .{  })) orelse return) >> 1)) -% @as(i32, 1));
        
        
        JavaRc.store(&this.indexedAnimationInterfaceArrayP, (jclinit_N67725: { if (Inheritance.initialize(NullIndexedAnimationFactory)) return; break :jclinit_N67725 Inheritance.Declaring(NullIndexedAnimationFactory, "NULL_INDEXED_ANIMATION_ARRAY").NULL_INDEXED_ANIMATION_ARRAY; }));
        
        
        
        
        
        
        
        
        
        JavaRc.store(&this.linkedGDGameLayerList, Inheritance.upcast(?*BasicArrayList, (Inheritance.jx(BasicArrayListD.create()) orelse return)));
        JavaRc.store(&this.tileSurfaces, GDGameLayer.NO_TILE_SURFACES);
        JavaRc.store(&this.spriteMask, Inheritance.upcast(?*GDGameLayer, this));
        
        
        
        JavaRc.store(&this.bitmapText, Inheritance.upcast(?*GDBitmapText, (jclinit_N68722: { if (Inheritance.initialize(GDBitmapText)) return; break :jclinit_N68722 Inheritance.Declaring(GDBitmapText, "EMPTY").EMPTY; })));
        JavaRc.store(&this.rectanglePath, Inheritance.upcast(?*GDRectanglePath, (jclinit_N68772: { if (Inheritance.initialize(GDRectanglePath)) return; break :jclinit_N68772 Inheritance.Declaring(GDRectanglePath, "EMPTY").EMPTY; })));
        JavaRc.store(&this.strokeSurface, Inheritance.upcast(?*GDStrokeSurface, (jclinit_N68822: { if (Inheritance.initialize(GDStrokeSurface)) return; break :jclinit_N68822 Inheritance.Declaring(GDStrokeSurface, "EMPTY").EMPTY; })));
        JavaRc.store(&this.abilities, Inheritance.upcast(?*GDAbilityBar, (jclinit_N70129: { if (Inheritance.initialize(GDAbilityBar)) return; break :jclinit_N70129 Inheritance.Declaring(GDAbilityBar, "EMPTY").EMPTY; })));
        
        JavaRc.store(&this.viewControl, Inheritance.upcast(?*GDViewControl, (jclinit_N70731: { if (Inheritance.initialize(GDViewControl)) return; break :jclinit_N70731 Inheritance.Declaring(GDViewControl, "EMPTY").EMPTY; })));
        JavaRc.store(&this.field, Inheritance.upcast(?*GDMarchingField, (jclinit_N70926: { if (Inheritance.initialize(GDMarchingField)) return; break :jclinit_N70926 Inheritance.Declaring(GDMarchingField, "EMPTY").EMPTY; })));
        JavaRc.store(&this.fieldMask, Inheritance.upcast(?*GDMarchingField, (jclinit_N70976: { if (Inheritance.initialize(GDMarchingField)) return; break :jclinit_N70976 Inheritance.Declaring(GDMarchingField, "EMPTY").EMPTY; })));
        
        
        JavaRc.store(&this.scrollView, Inheritance.upcast(?*GDScrollView, (jclinit_N72584: { if (Inheritance.initialize(GDScrollView)) return; break :jclinit_N72584 Inheritance.Declaring(GDScrollView, "EMPTY").EMPTY; })));
        JavaRc.store(&this.buttonEffect, Inheritance.upcast(?*GDButtonEffect, (jclinit_N72634: { if (Inheritance.initialize(GDButtonEffect)) return; break :jclinit_N72634 Inheritance.Declaring(GDButtonEffect, "EMPTY").EMPTY; })));
        JavaRc.store(&this.styledText, Inheritance.upcast(?*GDRichText, (jclinit_N73056: { if (Inheritance.initialize(GDRichText)) return; break :jclinit_N73056 Inheritance.Declaring(GDRichText, "NONE").NONE; })));
        JavaRc.store(&this.pathOverlay, Inheritance.upcast(?*GDPathMotion, (jclinit_N73784: { if (Inheritance.initialize(GDPathMotion)) return; break :jclinit_N73784 Inheritance.Declaring(GDPathMotion, "EMPTY").EMPTY; })));
        JavaRc.store(&this.emitters, GDGameLayer.NO_EMITTERS);
        
        
        
        
        JavaRc.store(&this.panelMargins, array_N75629: { const array_N75629_array = Inheritance.allocateArray(i32, @intCast(0)) catch unreachable; @memset(array_N75629_array, 0); break :array_N75629 array_N75629_array; });
        
        
        
        JavaRc.store(&this.worldImage, GDGameLayer.NO_WORLD_IMAGE);
        JavaRc.store(&this.recolorizer, Inheritance.upcast(?*GDRecolorizer, (jclinit_N76127: { if (Inheritance.initialize(GDRecolorizer)) return; break :jclinit_N76127 Inheritance.Declaring(GDRecolorizer, "EMPTY").EMPTY; })));
        JavaRc.store(&this.skeleton, Inheritance.upcast(?*GDSkeletalSprite, (jclinit_N76177: { if (Inheritance.initialize(GDSkeletalSprite)) return; break :jclinit_N76177 Inheritance.Declaring(GDSkeletalSprite, "EMPTY").EMPTY; })));
        JavaRc.store(&this.tiledScene, Inheritance.upcast(?*GDTiledScene, (jclinit_N76227: { if (Inheritance.initialize(GDTiledScene)) return; break :jclinit_N76227 Inheritance.Declaring(GDTiledScene, "EMPTY").EMPTY; })));
        JavaRc.store(&this.grid, Inheritance.upcast(?*GDMutableGrid, (jclinit_N76277: { if (Inheritance.initialize(GDMutableGrid)) return; break :jclinit_N76277 Inheritance.Declaring(GDMutableGrid, "EMPTY").EMPTY; })));
        
        
        
        
        
        
        
        
        
        
        JavaRc.store(&this.renderView, Inheritance.upcast(?*GDRenderView, (jclinit_N81008: { if (Inheritance.initialize(GDRenderView)) return; break :jclinit_N81008 Inheritance.Declaring(GDRenderView, "EMPTY").EMPTY; })));
        JavaRc.store(&this.lightMap, Inheritance.upcast(?*GDLightMap, (jclinit_N81058: { if (Inheritance.initialize(GDLightMap)) return; break :jclinit_N81058 Inheritance.Declaring(GDLightMap, "NONE").NONE; })));
        JavaRc.store(&this.selector, Inheritance.upcast(?*GDLevelSelector, (jclinit_N81108: { if (Inheritance.initialize(GDLevelSelector)) return; break :jclinit_N81108 Inheritance.Declaring(GDLevelSelector, "NONE").NONE; })));
        JavaRc.store(&this.minimap, Inheritance.upcast(?*GDMinimap, (jclinit_N81458: { if (Inheritance.initialize(GDMinimap)) return; break :jclinit_N81458 Inheritance.Declaring(GDMinimap, "NONE").NONE; })));
        JavaRc.store(&this.chatBubble, Inheritance.upcast(?*GDChatBubble, (jclinit_N81508: { if (Inheritance.initialize(GDChatBubble)) return; break :jclinit_N81508 Inheritance.Declaring(GDChatBubble, "NONE").NONE; })));
        
        this.viewZoom = 1.0;
        
        
        
        JavaRc.store(&this.titleMenu, Inheritance.upcast(?*GDTitleMenu, (jclinit_N82308: { if (Inheritance.initialize(GDTitleMenu)) return; break :jclinit_N82308 Inheritance.Declaring(GDTitleMenu, "EMPTY").EMPTY; })));
        JavaRc.store(&this.upgradePicker, Inheritance.upcast(?*GDUpgradePicker, (jclinit_N82358: { if (Inheritance.initialize(GDUpgradePicker)) return; break :jclinit_N82358 Inheritance.Declaring(GDUpgradePicker, "EMPTY").EMPTY; })));
        JavaRc.store(&this.gamepadTester, (jclinit_N82408: { if (Inheritance.initialize(GDGamepadTester)) return; break :jclinit_N82408 Inheritance.Declaring(GDGamepadTester, "NONE").NONE; }));
        JavaRc.store(&this.weaponHud, Inheritance.upcast(?*GDWeaponHud, (jclinit_N82463: { if (Inheritance.initialize(GDWeaponHud)) return; break :jclinit_N82463 Inheritance.Declaring(GDWeaponHud, "EMPTY").EMPTY; })));
        JavaRc.store(&this.characterSelector, Inheritance.upcast(?*GDCharacterSelector, (jclinit_N82513: { if (Inheritance.initialize(GDCharacterSelector)) return; break :jclinit_N82513 Inheritance.Declaring(GDCharacterSelector, "EMPTY").EMPTY; })));
        JavaRc.store(&this.questPanel, Inheritance.upcast(?*Panel, (jclinit_N82571: { Inheritance.clinit(GDQuestUI); break :jclinit_N82571 GDQuestUI.Panel; }).EMPTY));
        JavaRc.store(&this.gameOverDialog, Inheritance.upcast(?*GDGameOverDialog, (jclinit_N83194: { if (Inheritance.initialize(GDGameOverDialog)) return; break :jclinit_N83194 Inheritance.Declaring(GDGameOverDialog, "EMPTY").EMPTY; })));
        JavaRc.store(&this.dialogueBox, Inheritance.upcast(?*GDDialogueBox, (jclinit_N83244: { if (Inheritance.initialize(GDDialogueBox)) return; break :jclinit_N83244 Inheritance.Declaring(GDDialogueBox, "EMPTY").EMPTY; })));
        JavaRc.store(&this.transition, (jclinit_N83294: { if (Inheritance.initialize(GDFlashTransition)) return; break :jclinit_N83294 Inheritance.Declaring(GDFlashTransition, "NONE").NONE; }));
        JavaRc.store(&this.dialog, Inheritance.upcast(?*GDSettingsDialog, (jclinit_N83679: { if (Inheritance.initialize(GDSettingsDialog)) return; break :jclinit_N83679 Inheritance.Declaring(GDSettingsDialog, "EMPTY").EMPTY; })));
        JavaRc.store(&this.shop, Inheritance.upcast(?*GDShopDialog, (jclinit_N83729: { if (Inheritance.initialize(GDShopDialog)) return; break :jclinit_N83729 Inheritance.Declaring(GDShopDialog, "EMPTY").EMPTY; })));
        JavaRc.store(&this.floatingLabel, String.literal(""));
        this.sceneLayerVisible = true;
        
        
        JavaRc.store(&this.scalableProcessor, Inheritance.upcast(?*ScalableBaseProcessor, (Inheritance.jx(ScalableBaseProcessor.getInstance()) orelse return)));
        JavaRc.store(&this.moveProcessor, Inheritance.upcast(?*Processor, (Inheritance.jx(Inheritance.createInner(MoveProcessor, "create1", .{ this }, this)) orelse return)));
        JavaRc.store(&this.processor, this.moveProcessor);
        JavaRc.store(&this.velocityBehavior, Inheritance.upcast(?*VelocityBehaviorBase, (jclinit_N84605: { if (Inheritance.initialize(DragVelocityBehavior)) return; break :jclinit_N84605 DragVelocityBehavior.instance; })));
        
        JavaRc.store(&this.textChangeListener, Inheritance.upcast(?*TextChangeListener, (Inheritance.jx(Inheritance.createInner(GDTextChangeListener, "create1", .{ this }, this)) orelse return)));
        
        
        
        this.timedAnimation = -1;
        
        
        
        
        
        JavaRc.store(&this.textEntryValue, String.literal(""));
    }
    

    pub fn clipToSprite(self: *Self, source: ?*GDGameLayer, anchorX: f64, anchorY: f64) void {
        if (Object.same(source, self)) {
            return;
        }
        JavaRc.store(&self.spriteMask, source);
        self.maskAssignment = (source orelse { Inheritance.raiseNull(); return; }).assignment;
        (source orelse { Inheritance.raiseNull(); return; }).maskSource = true;
        Inheritance.fieldPointer((JavaRc.rd((source orelse { Inheritance.raiseNull(); return; }).gdObject) orelse { Inheritance.raiseNull(); return; }), "maskAnchorX").* = anchorX;
        Inheritance.fieldPointer((JavaRc.rd((source orelse { Inheritance.raiseNull(); return; }).gdObject) orelse { Inheritance.raiseNull(); return; }), "maskAnchorY").* = anchorY;
    }
    

    pub fn initPathDrawing(self: *Self, absolute: bool, fill: i32, outline: i32, thickness: i32) void {
        _ = self.initPathDrawing5(absolute, fill, outline, thickness, true);
    }
    

    pub fn initPathDrawing5(self: *Self, absolute: bool, fill: i32, outline: i32, thickness: i32, clearBetweenFrames: bool) void {
        const drawing: ?*GDPrimitiveDrawing = (Inheritance.jx(GDPrimitiveDrawing.create()) orelse return);
        Inheritance.fieldPointer((drawing orelse { Inheritance.raiseNull(); return; }), "clearBetweenFrames").* = clearBetweenFrames;
        Inheritance.fieldPointer((drawing orelse { Inheritance.raiseNull(); return; }), "absolute").* = absolute;
        _ = (Inheritance.jx((drawing orelse { Inheritance.raiseNull(); return; }).color(true, fill)) orelse return);
        _ = (Inheritance.jx((drawing orelse { Inheritance.raiseNull(); return; }).color(false, outline)) orelse return);
        Inheritance.fieldPointer((drawing orelse { Inheritance.raiseNull(); return; }), "outlineSize").* = thickness;
        JavaRc.store(&self.primitiveDrawing, Inheritance.upcast(@TypeOf(self.primitiveDrawing), drawing));
    }
    

    pub fn initRectanglePath(self: *Self, width: f64, height: f64, horizontal: f64, vertical: f64, clockwise: bool, corner: ?*String, easing: ?*String) void {
        JavaRc.store(&self.rectanglePath, (Inheritance.jx(GDRectanglePath.create8(self, width, height, horizontal, vertical, clockwise, corner, easing)) orelse return));
    }
    

    // throws Exception
    pub fn rectangleCoordinate(owners: ?*BasicArrayList, property: ?*String) i32 {
        const JReturn_5 = i32;
        if (Self.jclinit()) return Inheritance.none(i32);
        if (((Inheritance.jx((owners orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_5); }).size()) orelse return Inheritance.none(JReturn_5)) == @as(i32, 0))) {
            return 0;
        }
        const owner: ?*GDGameLayer = Inheritance.upcast(?*GDGameLayer, (Inheritance.jx(Inheritance.cast(?*GDGameLayer, (Inheritance.jx((owners orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_5); }).get(0)) orelse return Inheritance.none(JReturn_5)))) orelse return Inheritance.none(JReturn_5)));
        return Inheritance.number(i32, Inheritance.rounded(i64, (Inheritance.jx((JavaRc.rd((owner orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_5); }).rectanglePath) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_5); }).value(property)) orelse return Inheritance.none(JReturn_5))));
    }
    

    // throws Exception
    pub fn initAbilityBar(self: *Self, atlas: ?*String, names: ?*String, width: i32, height: i32, x: i32, y: i32, size: i32, spacing: i32, vertical: bool, keys: bool) void {
        JavaRc.store(&self.abilities, (Inheritance.jx(GDAbilityBar.create10(atlas, names, width, height, x, y, size, spacing, vertical, keys)) orelse return));
        _ = (Inheritance.jx((JavaRc.rd(self.gdObject) orelse { Inheritance.raiseNull(); return; }).updateSize(width, height)) orelse return);
        _ = (Inheritance.jx(Inheritance.call(self, "setWidth", .{ width })) orelse return);
        _ = Inheritance.call(self, "setHeight", .{ height });
    }
    

    pub fn control(self: *Self) ?*GDViewControl {
        const JReturn_7 = ?*GDViewControl;
        if (Object.same(JavaRc.rd(self.viewControl), JavaRc.rd((jclinit_N70800: { if (Inheritance.initialize(GDViewControl)) return Inheritance.none(JReturn_7); break :jclinit_N70800 Inheritance.Declaring(GDViewControl, "EMPTY").EMPTY; })))) {
            JavaRc.store(&self.viewControl, (Inheritance.jx(GDViewControl.create()) orelse return Inheritance.none(JReturn_7)));
        }
        return Inheritance.upcast(?*GDViewControl, JavaRc.rd(self.viewControl));
    }
    

    pub fn initField(self: *Self, width: i32, height: i32, cellWidth: i32, cellHeight: i32) void {
        JavaRc.store(&self.field, (Inheritance.jx(GDMarchingField.create4(width, height, cellWidth, cellHeight)) orelse return));
    }
    

    // throws Exception
    pub fn initResourceBar(self: *Self, maximum: i32, value: f64) void {
        self.barMaximum = maximum;
        _ = self.setBarValue(value);
    }
    

    pub fn barValue(self: *Self) f64 {
        return self.barValue_Field;
    }
    

    // throws Exception
    pub fn setBarValue(self: *Self, value: f64) void {
        self.barValue_Field = Inheritance.larger(f64, @as(f64, @floatFromInt(@as(i32, 0))), Inheritance.smaller(f64, value, @as(f64, @floatFromInt(self.barMaximum))));
        const frame: i32 = Inheritance.number(i32, Inheritance.rounded(i64, self.barValue_Field));
        if ((Inheritance.jx((JavaRc.rd(self.gdObject) orelse { Inheritance.raiseNull(); return; }).setAnimationByIndex(frame)) orelse return)) {
            _ = (Inheritance.jx(self.resetAnimation()) orelse return);
        }
    }
    

    pub fn score(self: *Self) f64 {
        return self.score_Field;
    }
    

    pub fn setScore(self: *Self, value: f64) void {
        self.score_Field = value;
        _ = jcall_N71890: { const jcall_N71890_jo = JavaRc.rd(self.bitmapText); const jcall_N71890_ja = .{ String.plus(String.literal("@"), ((if ((value == @as(f64, @floatFromInt(Inheritance.toInteger(i64, value))))) (Inheritance.jx(String.valueOf(Inheritance.toInteger(i64, value))) orelse return) else (Inheritance.jx(String.valueOf(value)) orelse return)))) }; break :jcall_N71890 (jcall_N71890_jo orelse { Inheritance.raiseNull(); return; }).setText(jcall_N71890_ja[0]); };
    }
    

    // throws Exception
    pub fn initScore(self: *Self, asset: ?*String, metrics: ?*String, width: i32, height: i32, rgb: i32, value: f64) void {
        _ = (Inheritance.jx(self.initBitmapText(asset, metrics, 1.0, 0, 0xffffff, String.literal(""))) orelse return);
        _ = (Inheritance.jx((JavaRc.rd(self.bitmapText) orelse { Inheritance.raiseNull(); return; }).colorGlyphs(String.literal("0123456789-."), rgb)) orelse return);
        _ = (Inheritance.jx((JavaRc.rd(self.gdObject) orelse { Inheritance.raiseNull(); return; }).updateSize(width, height)) orelse return);
        _ = (Inheritance.jx(Inheritance.call(self, "setWidth", .{ width })) orelse return);
        _ = (Inheritance.jx(Inheritance.call(self, "setHeight", .{ height })) orelse return);
        _ = self.setScore(value);
    }
    

    // throws Exception
    pub fn initScrollView(self: *Self, asset: ?*String, width: i32, height: i32, track: i32, thumb: i32) void {
        JavaRc.store(&self.scrollView, (Inheritance.jx(GDScrollView.create5(asset, width, height, track, thumb)) orelse return));
        _ = (Inheritance.jx((JavaRc.rd(self.gdObject) orelse { Inheritance.raiseNull(); return; }).updateSize(width, height)) orelse return);
        _ = (Inheritance.jx(Inheritance.call(self, "setWidth", .{ width })) orelse return);
        _ = Inheritance.call(self, "setHeight", .{ height });
    }
    

    pub fn textStyle(self: *Self) ?*GDRichText {
        const JReturn_16 = ?*GDRichText;
        if (Object.same(JavaRc.rd(self.styledText), JavaRc.rd((jclinit_N73125: { if (Inheritance.initialize(GDRichText)) return Inheritance.none(JReturn_16); break :jclinit_N73125 Inheritance.Declaring(GDRichText, "NONE").NONE; })))) {
            JavaRc.store(&self.styledText, (Inheritance.jx(GDRichText.create()) orelse return Inheritance.none(JReturn_16)));
        }
        return Inheritance.upcast(?*GDRichText, JavaRc.rd(self.styledText));
    }
    

    pub fn setTextGeometry(self: *Self, width: i32, height: i32) void {
        _ = (Inheritance.jx((JavaRc.rd(self.gdObject) orelse { Inheritance.raiseNull(); return; }).updateSize(width, height)) orelse return);
        _ = (Inheritance.jx(Inheritance.call(self, "setWidth", .{ width })) orelse return);
        _ = Inheritance.call(self, "setHeight", .{ height });
    }
    

    // throws Exception
    pub fn initBitmapText(self: *Self, image: ?*String, metrics: ?*String, scale: f64, wrap: i32, tint: i32, initial: ?*String) void {
        if (Object.same(JavaRc.rd(self.bitmapText), JavaRc.rd((jclinit_N73470: { if (Inheritance.initialize(GDBitmapText)) return; break :jclinit_N73470 Inheritance.Declaring(GDBitmapText, "EMPTY").EMPTY; })))) {
            JavaRc.store(&self.bitmapText, (Inheritance.jx(GDBitmapText.create6(image, metrics, scale, wrap, tint, initial)) orelse return));
        }
    }
    

    // throws Exception
    pub fn reflect(self: *Self, source: ?*GDGameLayer, x: i32, y: i32, opacity: i32) void {
        self.mirrored = true;
        const original: ?*GDObject = Inheritance.upcast(?*GDObject, JavaRc.rd((source orelse { Inheritance.raiseNull(); return; }).gdObject));
        Inheritance.fieldPointer((JavaRc.rd(self.gdObject) orelse { Inheritance.raiseNull(); return; }), "zOrder").* = (Inheritance.fieldPointer((original orelse { Inheritance.raiseNull(); return; }), "zOrder").* -% @as(i32, 1));
        _ = (Inheritance.jx(self.setPosition(x, y, Inheritance.fieldPointer((self.gdObject orelse { Inheritance.raiseNull(); return; }), "zOrder").*)) orelse return);
        _ = value_N74387: { const value_N74387_jo = JavaRc.rd(self.gdObject); const value_N74387_jv = @as(f32, @floatFromInt(Inheritance.larger(i32, @as(i32, 0), Inheritance.smaller(i32, @as(i32, 255), opacity)))); Inheritance.fieldPointer((value_N74387_jo orelse { Inheritance.raiseNull(); return; }), "opacity").* = value_N74387_jv; break :value_N74387 {}; };
        Inheritance.fieldPointer((JavaRc.rd(self.gdObject) orelse { Inheritance.raiseNull(); return; }), "scaleX").* = Inheritance.fieldPointer((original orelse { Inheritance.raiseNull(); return; }), "scaleX").*;
        if ((Inheritance.fieldPointer((original orelse { Inheritance.raiseNull(); return; }), "animation").* < (Inheritance.arrayLength(self.initIndexedAnimationInterfaceArrayP) orelse return))) {
            Inheritance.fieldPointer((JavaRc.rd(self.gdObject) orelse { Inheritance.raiseNull(); return; }), "animation").* = Inheritance.fieldPointer((original orelse { Inheritance.raiseNull(); return; }), "animation").*;
            _ = (Inheritance.jx(jcall_N74673: { const jcall_N74673_jo = JavaRc.rd((Inheritance.at(self.initIndexedAnimationInterfaceArrayP, Inheritance.fieldPointer((original orelse { Inheritance.raiseNull(); return; }), "animation").*) orelse return).*); const jcall_N74673_ja = .{ (Inheritance.jx(Inheritance.call((JavaRc.rd((Inheritance.at((source orelse { Inheritance.raiseNull(); return; }).initIndexedAnimationInterfaceArrayP, Inheritance.fieldPointer((original orelse { Inheritance.raiseNull(); return; }), "animation").*) orelse return).*) orelse { Inheritance.raiseNull(); return; }), "getFrame", .{  })) orelse return) }; break :jcall_N74673 Inheritance.call((jcall_N74673_jo orelse { Inheritance.raiseNull(); return; }), "setFrame", jcall_N74673_ja); }) orelse return);
        }
        _ = (Inheritance.jx(jcall_N74801: { const jcall_N74801_jo = JavaRc.rd(self.gdObject); const jcall_N74801_ja = .{ Inheritance.number(i16, (-%@as(i32, (Inheritance.jx((original orelse { Inheritance.raiseNull(); return; }).Angle()) orelse return)))), self }; break :jcall_N74801 (jcall_N74801_jo orelse { Inheritance.raiseNull(); return; }).setAngle2(jcall_N74801_ja[0], jcall_N74801_ja[1]); }) orelse return);
        _ = self.updateGDObject(0);
    }
    

    pub fn configureUnits(self: *Self, unitWidth: i32, width: i32, height: i32) void {
        if ((self.unitWidth == @as(i32, 0))) {
            self.unitWidth = unitWidth;
            self.fullWidth = width;
            _ = (Inheritance.jx((JavaRc.rd(self.gdObject) orelse { Inheritance.raiseNull(); return; }).updateSize(width, height)) orelse return);
        }
    }
    

    pub fn setUnits(self: *Self, value: f64) void {
        if ((self.unitWidth > @as(i32, 0))) {
            _ = (Inheritance.jx(jcall_N75396: { const jcall_N75396_jo = JavaRc.rd(self.gdObject); const jcall_N75396_ja = .{ Inheritance.toInteger(i32, Inheritance.larger(f64, @as(f64, @floatFromInt(@as(i32, 0))), Inheritance.smaller(f64, @as(f64, @floatFromInt(self.fullWidth)), (value * @as(f64, @floatFromInt(self.unitWidth)))))), Inheritance.fieldPointer((self.gdObject orelse { Inheritance.raiseNull(); return; }), "height").* }; break :jcall_N75396 (jcall_N75396_jo orelse { Inheritance.raiseNull(); return; }).updateSize(jcall_N75396_ja[0], jcall_N75396_ja[1]); }) orelse return);
        }
    }
    

    pub fn configurePanel(self: *Self, left: i32, top: i32, right: i32, bottom: i32, tiled: bool) void {
        if (((Inheritance.arrayLength(self.panelMargins) orelse return) == @as(i32, 0))) {
            JavaRc.store(&self.panelMargins, Inheritance.upcast(@TypeOf(self.panelMargins), Inheritance.arrayDupe(i32, &[_]i32{ left, top, right, bottom })));
            self.panelTiled = tiled;
        }
    }
    

    // throws Exception
    pub fn initGrid(self: *Self, image: ?*String, atlas: ?*String, columns: i32, rows: i32, size: i32, cells: ?*String, solid: ?*String) void {
        JavaRc.store(&self.worldImage, Inheritance.upcast(@TypeOf(self.worldImage), Inheritance.arrayDupe(?*GDWorldImage, &[_]?*GDWorldImage{ Inheritance.upcast(?*GDWorldImage, (Inheritance.jx(Inheritance.callStatic(GDWorldImage, "create1", .{ image })) orelse return)) })));
        JavaRc.store(&self.grid, (Inheritance.jx(GDMutableGrid.create7(self, atlas, columns, rows, size, cells, solid)) orelse return));
    }
    

    // throws Exception
    pub fn initTiledScene(self: *Self, image: ?*String, map: ?*String, mode: ?*String, index: i32, fps: f64, speed: f64) void {
        JavaRc.store(&self.worldImage, Inheritance.upcast(@TypeOf(self.worldImage), Inheritance.arrayDupe(?*GDWorldImage, &[_]?*GDWorldImage{ Inheritance.upcast(?*GDWorldImage, (Inheritance.jx(Inheritance.callStatic(GDWorldImage, "create1", .{ image })) orelse return)) })));
        JavaRc.store(&self.tiledScene, (Inheritance.jx(GDTiledScene.create5(map, mode, index, fps, speed)) orelse return));
    }
    

    pub fn pathBox(self: *Self, x1: i32, y1: i32, x2: i32, y2: i32) void {
        const sx: f64 = @as(f64, @floatCast(Inheritance.abs(Inheritance.fieldPointer((self.gdObject orelse { Inheritance.raiseNull(); return; }), "scaleX").*)));
        const sy: f64 = @as(f64, @floatCast(Inheritance.abs(Inheritance.fieldPointer((self.gdObject orelse { Inheritance.raiseNull(); return; }), "scaleY").*)));
        self.pathLeft = (((@as(f64, @floatFromInt(Inheritance.smaller(i32, x1, x2))) - self.pathOriginX)) * sx);
        self.pathTop = (((@as(f64, @floatFromInt(Inheritance.smaller(i32, y1, y2))) - self.pathOriginY)) * sy);
        self.pathRight = (((@as(f64, @floatFromInt(Inheritance.larger(i32, x1, x2))) - self.pathOriginX)) * sx);
        self.pathBottom = (((@as(f64, @floatFromInt(Inheritance.larger(i32, y1, y2))) - self.pathOriginY)) * sy);
        self.hasPathBox_Field = true;
    }
    

    pub fn hasPathBox(self: *Self) bool {
        const JReturn_26 = bool;
        return (self.hasPathBox_Field and (@as(i32, (Inheritance.jx((JavaRc.rd(self.gdObject) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_26); }).Angle()) orelse return Inheritance.none(JReturn_26))) == @as(i32, 0)));
    }
    

    pub fn pathContact(self: *Self, other: ?*GDGameLayer) bool {
        const JReturn_27 = bool;
        return (((((@as(f64, @floatFromInt((Inheritance.jx(Inheritance.call(self, "getXP", .{  })) orelse return Inheritance.none(JReturn_27)))) + self.pathRight) >= (@as(f64, @floatFromInt((Inheritance.jx(Inheritance.call((other orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_27); }), "getXP", .{  })) orelse return Inheritance.none(JReturn_27)))) + (other orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_27); }).pathLeft)) and ((@as(f64, @floatFromInt((Inheritance.jx(Inheritance.call((other orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_27); }), "getXP", .{  })) orelse return Inheritance.none(JReturn_27)))) + (other orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_27); }).pathRight) >= (@as(f64, @floatFromInt((Inheritance.jx(Inheritance.call(self, "getXP", .{  })) orelse return Inheritance.none(JReturn_27)))) + self.pathLeft))) and ((@as(f64, @floatFromInt((Inheritance.jx(Inheritance.call(self, "getYP", .{  })) orelse return Inheritance.none(JReturn_27)))) + self.pathBottom) >= (@as(f64, @floatFromInt((Inheritance.jx(Inheritance.call((other orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_27); }), "getYP", .{  })) orelse return Inheritance.none(JReturn_27)))) + (other orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_27); }).pathTop))) and ((@as(f64, @floatFromInt((Inheritance.jx(Inheritance.call((other orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_27); }), "getYP", .{  })) orelse return Inheritance.none(JReturn_27)))) + (other orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_27); }).pathBottom) >= (@as(f64, @floatFromInt((Inheritance.jx(Inheritance.call(self, "getYP", .{  })) orelse return Inheritance.none(JReturn_27)))) + self.pathTop)));
    }
    

    pub fn hasPathOrigin(self: *Self) bool {
        return (self.pathFrame_Field and (((self.pathOriginX != @as(f64, @floatFromInt(@as(i32, 0)))) or (self.pathOriginY != @as(f64, @floatFromInt(@as(i32, 0)))))));
    }
    

    pub fn spriteOriginX(self: *Self) i32 {
        const JReturn_29 = i32;
        return Inheritance.number(i32, Inheritance.rounded(i64, (self.pathOriginX * @as(f64, @floatCast(Inheritance.abs(Inheritance.fieldPointer((self.gdObject orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_29); }), "scaleX").*))))));
    }
    

    pub fn spriteOriginY(self: *Self) i32 {
        const JReturn_30 = i32;
        return Inheritance.number(i32, Inheritance.rounded(i64, (self.pathOriginY * @as(f64, @floatCast(Inheritance.abs(Inheritance.fieldPointer((self.gdObject orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_30); }), "scaleY").*))))));
    }
    

    pub fn pathContains(self: *Self, x: i32, y: i32) bool {
        const JReturn_31 = bool;
        const sx: f64 = @as(f64, @floatCast(Inheritance.abs(Inheritance.fieldPointer((self.gdObject orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_31); }), "scaleX").*)));
        const sy: f64 = @as(f64, @floatCast(Inheritance.abs(Inheritance.fieldPointer((self.gdObject orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_31); }), "scaleY").*)));
        const dx: f64 = (@as(f64, @floatFromInt((x -% (Inheritance.jx(Inheritance.call(self, "getXP", .{  })) orelse return Inheritance.none(JReturn_31))))) + (self.pathOriginX * sx));
        const dy: f64 = (@as(f64, @floatFromInt((y -% (Inheritance.jx(Inheritance.call(self, "getYP", .{  })) orelse return Inheritance.none(JReturn_31))))) + (self.pathOriginY * sy));
        return ((((dx >= @as(f64, @floatFromInt(@as(i32, 0)))) and (dx < (@as(f64, @floatFromInt(Inheritance.fieldPointer((self.gdObject orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_31); }), "width").*)) * sx))) and (dy >= @as(f64, @floatFromInt(@as(i32, 0))))) and (dy < (@as(f64, @floatFromInt(Inheritance.fieldPointer((self.gdObject orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_31); }), "height").*)) * sy)));
    }
    

    pub fn pathFrame(self: *Self, frame: []?*GDWorldImage, originX: f64, originY: f64) void {
        self.hasPathBox_Field = false;
        JavaRc.store(&self.worldImage, frame);
        self.pathFrame_Field = true;
        self.pathOriginX = originX;
        self.pathOriginY = originY;
    }
    

    pub fn setSliderAngle(self: *Self, angle: i32) void {
        self.sliderAngle = (if ((Inheritance.jx(Inheritance.call(((Inheritance.jx(GDCameraProjection.getInstance()) orelse return) orelse { Inheritance.raiseNull(); return; }), "supportsSliderRotation", .{  })) orelse return)) angle else @as(i32, 0));
    }
    

    pub fn sliderCoordinate(self: *Self, x: i32, y: i32, horizontal: bool) i32 {
        const JReturn_34 = i32;
        if ((self.sliderAngle == @as(i32, 0))) {
            return (if (horizontal) x else y);
        }
        const centerX: f64 = (@as(f64, @floatFromInt((((Inheritance.jx(Inheritance.call(self, "getXP", .{  })) orelse return Inheritance.none(JReturn_34)) +% (Inheritance.jx(Inheritance.call(self, "getX2", .{  })) orelse return Inheritance.none(JReturn_34)))))) * @as(f64, 0.5));
        const centerY: f64 = (@as(f64, @floatFromInt((((Inheritance.jx(Inheritance.call(self, "getYP", .{  })) orelse return Inheritance.none(JReturn_34)) +% (Inheritance.jx(Inheritance.call(self, "getY2", .{  })) orelse return Inheritance.none(JReturn_34)))))) * @as(f64, 0.5));
        const angle: f64 = std.math.degreesToRadians(@as(f64, @floatFromInt(self.sliderAngle)));
        const dx: f64 = (@as(f64, @floatFromInt(x)) - centerX);
        const dy: f64 = (@as(f64, @floatFromInt(y)) - centerY);
        return Inheritance.number(i32, Inheritance.rounded(i64, (if (horizontal) ((centerX + (dx * @cos(angle))) + (dy * @sin(angle))) else ((centerY - (dx * @sin(angle))) + (dy * @cos(angle))))));
    }
    

    // throws Exception
    pub fn initSelector(self: *Self, resource: ?*String, total: i32, unlocked: i32, showStars: bool, positions: []i32) void {
        if (Object.same(JavaRc.rd(self.selector), JavaRc.rd((jclinit_N81177: { if (Inheritance.initialize(GDLevelSelector)) return; break :jclinit_N81177 Inheritance.Declaring(GDLevelSelector, "NONE").NONE; })))) {
            JavaRc.store(&self.selector, (Inheritance.jx(GDLevelSelector.create5(resource, total, unlocked, showStars, positions)) orelse return));
        }
    }
    

    pub fn beginMap(self: *Self, follow: bool, round: bool, rotate: bool, padding: f64, range: f64, speed: f64, left: f64, top: f64, areaWidth: f64, areaHeight: f64, shiftX: i32, shiftY: i32, elapsed: i64) void {
        if (Object.same(JavaRc.rd(self.minimap), JavaRc.rd((jclinit_N81577: { if (Inheritance.initialize(GDMinimap)) return; break :jclinit_N81577 Inheritance.Declaring(GDMinimap, "NONE").NONE; })))) {
            JavaRc.store(&self.minimap, (Inheritance.jx(GDMinimap.create()) orelse return));
        }
        _ = (JavaRc.rd(self.minimap) orelse { Inheritance.raiseNull(); return; }).begin(self, follow, round, rotate, padding, range, speed, left, top, areaWidth, areaHeight, shiftX, shiftY, elapsed);
    }
    

    pub fn configureCharacterSelector(self: *Self, labels: []?*String, bounds: []i32, animations: [][]?*String) void {
        _ = (Inheritance.jx((JavaRc.rd(self.gdObject) orelse { Inheritance.raiseNull(); return; }).updateSize((Inheritance.at(bounds, 0) orelse return).*, (Inheritance.at(bounds, 1) orelse return).*)) orelse return);
        _ = (Inheritance.jx(self.updateSize()) orelse return);
        JavaRc.store(&self.characterSelector, (Inheritance.jx(GDCharacterSelector.create3(labels, bounds, animations)) orelse return));
    }
    

    pub fn configureWeaponHud(self: *Self, width: i32, height: i32, hotkeys: bool) void {
        Inheritance.fieldPointer((JavaRc.rd(self.gdObject) orelse { Inheritance.raiseNull(); return; }), "width").* = width;
        Inheritance.fieldPointer((JavaRc.rd(self.gdObject) orelse { Inheritance.raiseNull(); return; }), "height").* = height;
        JavaRc.store(&self.weaponHud, (Inheritance.jx(GDWeaponHud.create3(width, height, hotkeys)) orelse return));
    }
    

    pub fn configureUpgradePicker(self: *Self, title: ?*String, subtitle: ?*String, rerollText: ?*String, rerolls: i32, spacing: i32, pause: bool, darken: bool, escape: bool) void {
        JavaRc.store(&self.upgradePicker, (Inheritance.jx(GDUpgradePicker.create8(title, subtitle, rerollText, rerolls, spacing, pause, darken, escape)) orelse return));
    }
    

    pub fn configureCenteredText(self: *Self, width: i32, height: i32) void {
        self.centeredTextBox = true;
        Inheritance.fieldPointer((JavaRc.rd(self.gdObject) orelse { Inheritance.raiseNull(); return; }), "width").* = width;
        Inheritance.fieldPointer((JavaRc.rd(self.gdObject) orelse { Inheritance.raiseNull(); return; }), "height").* = height;
        _ = self.updateSize();
    }
    

    pub fn hitTop(self: *Self) i32 {
        const JReturn_45 = i32;
        return ((Inheritance.jx(Inheritance.call(self, "getYP", .{  })) orelse return Inheritance.none(JReturn_45)) -% ((if (self.centeredTextBox) @divTrunc(Inheritance.fieldPointer((self.gdObject orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_45); }), "height").*, @as(i32, 2)) else @as(i32, 0))));
    }
    

    pub fn hitBottom(self: *Self) i32 {
        const JReturn_46 = i32;
        return ((Inheritance.jx(Inheritance.call(self, "getY2", .{  })) orelse return Inheritance.none(JReturn_46)) -% ((if (self.centeredTextBox) @divTrunc(Inheritance.fieldPointer((self.gdObject orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_46); }), "height").*, @as(i32, 2)) else @as(i32, 0))));
    }
    

    // throws Exception
    pub fn configureTextBackdrop(self: *Self, resource: ?*String) void {
        _ = ((Inheritance.jx(GDCameraProjection.getInstance()) orelse return) orelse { Inheritance.raiseNull(); return; }).textBackdrop(self, resource);
    }
    

    pub fn create16(primitiveDrawing: ?*Animation, gameLayerList: ?*BasicArrayList, gameLayerDestroyedList: ?*BasicArrayList, behaviorList: ?*BasicArrayList, velocityInterface: ?*VelocityProperties, remoteInfo: ?*RemoteInfo, groupInterface: []?*Group, gdName: ?*String, animationInterfaceFactoryInterfaceArray: []?*AnimationInterfaceFactoryInterface, proceduralAnimationInterfaceFactoryInterfaceArray: []?*BasicAnimationInterfaceFactoryInterface, layerInfo: ?*Rectangle, rectangleArrayOfArrays: [][]?*Rectangle, viewPosition: ?*ViewPosition, gdObject: ?*GDObject, animationBehavior: ?*GDAnimationBehaviorBase, rotationAdjustment: bool) *Self {
        if (Self.jclinit()) return Inheritance.none(*Self);
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        JavaRc.born(this);
        this.jinit16(primitiveDrawing, gameLayerList, gameLayerDestroyedList, behaviorList, velocityInterface, remoteInfo, groupInterface, gdName, animationInterfaceFactoryInterfaceArray, proceduralAnimationInterfaceFactoryInterfaceArray, layerInfo, rectangleArrayOfArrays, viewPosition, gdObject, animationBehavior, rotationAdjustment);
        return this;
    }

    pub fn jinit16(this: *Self, primitiveDrawing: ?*Animation, gameLayerList: ?*BasicArrayList, gameLayerDestroyedList: ?*BasicArrayList, behaviorList: ?*BasicArrayList, velocityInterface: ?*VelocityProperties, remoteInfo: ?*RemoteInfo, groupInterface: []?*Group, gdName: ?*String, animationInterfaceFactoryInterfaceArray: []?*AnimationInterfaceFactoryInterface, proceduralAnimationInterfaceFactoryInterfaceArray: []?*BasicAnimationInterfaceFactoryInterface, layerInfo: ?*Rectangle, rectangleArrayOfArrays: [][]?*Rectangle, viewPosition: ?*ViewPosition, gdObject: ?*GDObject, animationBehavior: ?*GDAnimationBehaviorBase, rotationAdjustment: bool) void {
        _ = &this;
        _ = proceduralAnimationInterfaceFactoryInterfaceArray;
        @setEvalBranchQuota(5216);
        Inheritance.construct(&this.base, "create5", .{ remoteInfo, groupInterface, gdName, layerInfo, viewPosition }); if (Inheritance.thrown()) return;
        this.initFields(); if (Inheritance.thrown()) return;
        JavaRc.store(&this.primitiveDrawing, primitiveDrawing);
        JavaRc.store(&this.gameLayerList, gameLayerList);
        JavaRc.store(&this.gameLayerDestroyedList, gameLayerDestroyedList);
        JavaRc.store(&this.behaviorList, behaviorList);
        JavaRc.store(&this.gdObject, gdObject);
        this.animationPaused = false;
        this.projectWidth = false;
        JavaRc.store(&this.velocityInterface, velocityInterface);
        _ = (Inheritance.jx(Inheritance.call(this, "initPositionXYZ", .{ Inheritance.fieldPointer((this.gdObject orelse { Inheritance.raiseNull(); return; }), "xP").*, Inheritance.fieldPointer((this.gdObject orelse { Inheritance.raiseNull(); return; }), "yP").*, Inheritance.fieldPointer((this.gdObject orelse { Inheritance.raiseNull(); return; }), "zOrder").* })) orelse return);
        _ = (Inheritance.jx(Inheritance.call(this, "initPosition", .{  })) orelse return);
        JavaRc.store(&this.worldImage, Inheritance.upcast(@TypeOf(this.worldImage), Inheritance.fieldPointer((gdObject orelse { Inheritance.raiseNull(); return; }), "sharedFrame").*));
        const factories: []?*AnimationInterfaceFactoryInterface = (if (((Inheritance.arrayLength(this.worldImage) orelse return) == @as(i32, 0))) animationInterfaceFactoryInterfaceArray else JavaRc.rd(GDGameLayer.SHARED_FRAME_FACTORY));
        const size: i32 = (Inheritance.arrayLength(factories) orelse return);
        const spriteProjection: ?*GDCameraProjection = Inheritance.upcast(?*GDCameraProjection, (Inheritance.jx(GDCameraProjection.getInstance()) orelse return));
        const rasterLimit: i32 = (if ((Inheritance.jx(AndroidUtil.isAndroid()) orelse return)) GDGameLayer.MAX_ANDROID_SPRITE_EDGE else @as(i32, std.math.maxInt(i32)));
        const targetWidth: i32 = (Inheritance.jx((JavaRc.rd(this.gdObject) orelse { Inheritance.raiseNull(); return; }).Width(JavaRc.rd((jclinit_N86502: { if (Inheritance.initialize(NullGraphics)) return; break :jclinit_N86502 Inheritance.Declaring(NullGraphics, "NULL_GRAPHICS").NULL_GRAPHICS; })))) orelse return);
        const targetHeight: i32 = (Inheritance.jx((JavaRc.rd(this.gdObject) orelse { Inheritance.raiseNull(); return; }).Height(JavaRc.rd((jclinit_N86587: { if (Inheritance.initialize(NullGraphics)) return; break :jclinit_N86587 Inheritance.Declaring(NullGraphics, "NULL_GRAPHICS").NULL_GRAPHICS; })))) orelse return);
        const longestSide: i32 = Inheritance.larger(i32, targetWidth, targetHeight);
        if ((((longestSide > rasterLimit) and (targetWidth > @as(i32, 0))) and (targetHeight > @as(i32, 0)))) {
            this.spriteRasterWidth = Inheritance.larger(i32, @as(i32, 1), Inheritance.number(i32, ((Inheritance.quotient(i64, (@as(i64, targetWidth) *% @as(i64, rasterLimit)), @as(i64, longestSide)) orelse return))));
            this.spriteRasterHeight = Inheritance.larger(i32, @as(i32, 1), Inheritance.number(i32, ((Inheritance.quotient(i64, (@as(i64, targetHeight) *% @as(i64, rasterLimit)), @as(i64, longestSide)) orelse return))));
        } else {
            this.spriteRasterWidth = 0;
            this.spriteRasterHeight = 0;
        }
        {
            var index: i32 = 0;
            while ((index < size)) : (index +%= 1) {
            const jrcl_N87123 = JavaRc.enter(); defer JavaRc.leave(jrcl_N87123);
            const animationName: ?*String = Inheritance.upcast(?*String, (Inheritance.jx(Inheritance.call((JavaRc.rd(this.gdObject) orelse { Inheritance.raiseNull(); return; }), "getAnimationFromIndex", .{ index })) orelse return));
            const scaleProperties: ?*ScaleProperties = (Inheritance.jx(ScaleProperties.create()) orelse return);
            Inheritance.fieldPointer((scaleProperties orelse { Inheritance.raiseNull(); return; }), "scaleX").* = (Inheritance.fieldPointer((this.gdObject orelse { Inheritance.raiseNull(); return; }), "initScaleX").* * Inheritance.fieldPointer((this.gdObject orelse { Inheritance.raiseNull(); return; }), "customScale").*);
            Inheritance.fieldPointer((scaleProperties orelse { Inheritance.raiseNull(); return; }), "scaleY").* = (Inheritance.fieldPointer((this.gdObject orelse { Inheritance.raiseNull(); return; }), "initScaleY").* * Inheritance.fieldPointer((this.gdObject orelse { Inheritance.raiseNull(); return; }), "customScale").*);
            Inheritance.fieldPointer((scaleProperties orelse { Inheritance.raiseNull(); return; }), "scaleWidth").* = (if ((this.spriteRasterWidth > @as(i32, 0))) this.spriteRasterWidth else targetWidth);
            Inheritance.fieldPointer((scaleProperties orelse { Inheritance.raiseNull(); return; }), "scaleHeight").* = (if ((this.spriteRasterHeight > @as(i32, 0))) this.spriteRasterHeight else targetHeight);
            if ((((this.spriteRasterWidth == @as(i32, 0)) and !Object.same(animationName, JavaRc.rd(Inheritance.fieldPointer(((Inheritance.jx(StringUtil.getInstance()) orelse return) orelse { Inheritance.raiseNull(); return; }), "EMPTY_STRING").*))) and ((Inheritance.jx(Inheritance.call((animationName orelse { Inheritance.raiseNull(); return; }), "indexOf", .{ JavaRc.rd(GDGameLayer.HACK_ANIMATION_NAME) })) orelse return) >= @as(i32, 0)))) {
                Inheritance.fieldPointer((scaleProperties orelse { Inheritance.raiseNull(); return; }), "shouldScale").* = true;
            }
            if (!(Object.instanceOf(Object.of(JavaRc.rd((Inheritance.at(factories, index) orelse return).*)), CustomTextBoxIndexedAnimationFactory))) {
                _ = (Inheritance.jx(Inheritance.call((JavaRc.rd((Inheritance.at(factories, index) orelse return).*) orelse { Inheritance.raiseNull(); return; }), "setInitialScale", .{ scaleProperties })) orelse return);
            }
            }
        }
        JavaRc.store(&this.initIndexedAnimationInterfaceArrayP, Inheritance.upcast(@TypeOf(this.initIndexedAnimationInterfaceArrayP), (Inheritance.jx(Inheritance.call((animationBehavior orelse { Inheritance.raiseNull(); return; }), "init", .{ JavaRc.rd(this.gdObject), factories })) orelse return)));
        for ((Inheritance.notNull(JavaRc.rd(this.initIndexedAnimationInterfaceArrayP)) orelse return)) |animation| {
            const jrcl_N88105 = JavaRc.enter(); defer JavaRc.leave(jrcl_N88105);
            _ = JavaRc.rd(animation);
            _ = (Inheritance.jx((spriteProjection orelse { Inheritance.raiseNull(); return; }).prepareSprite(animation)) orelse return);
        }
        _ = (Inheritance.jx(this.setIndexedAnimationInterfaceArray(JavaRc.rd(this.initIndexedAnimationInterfaceArrayP))) orelse return);
        if ((((Inheritance.jx(Inheritance.call((JavaRc.rd((Inheritance.at(this.initIndexedAnimationInterfaceArrayP, 0) orelse return).*) orelse { Inheritance.raiseNull(); return; }), "getSize", .{  })) orelse return) >= @as(i32, 90)) and rotationAdjustment)) {
            JavaRc.store(&this.resetAnimationBehavior, Inheritance.upcast(@TypeOf(this.resetAnimationBehavior), (Inheritance.jx(ResetRotationAnimationBehavior.getInstance()) orelse return)));
        } else {
            JavaRc.store(&this.resetAnimationBehavior, Inheritance.upcast(@TypeOf(this.resetAnimationBehavior), (Inheritance.jx(ResetAnimationBehavior.getInstance()) orelse return)));
        }
        _ = (Inheritance.jx(Inheritance.call((animationBehavior orelse { Inheritance.raiseNull(); return; }), "add", .{ this })) orelse return);
        var dimensionalBehavior: ?*GDTwodBehavior = null;
        if ((((Inheritance.arrayLength(this.initIndexedAnimationInterfaceArrayP) orelse return) > @as(i32, 0)) and (Inheritance.jx(Inheritance.call((JavaRc.rd((Inheritance.at(this.initIndexedAnimationInterfaceArrayP, 0) orelse return).*) orelse { Inheritance.raiseNull(); return; }), "isThreed", .{  })) orelse return))) {
            dimensionalBehavior = Inheritance.upcast(@TypeOf(dimensionalBehavior), (Inheritance.jx(GDThreedBehavior.create2(animationBehavior, (Inheritance.jx(Inheritance.cast([]?*RotationAnimation, JavaRc.rd(this.initIndexedAnimationInterfaceArrayP))) orelse return))) orelse return));
        } else {
            dimensionalBehavior = (Inheritance.jx(GDTwodBehavior.create1(animationBehavior)) orelse return);
        }
        JavaRc.store(&this.dimensionalBehavior, dimensionalBehavior);
        JavaRc.store(&this.combatBaseBehaviorP, (Inheritance.jx(Inheritance.callStatic(CombatBaseBehavior, "create2", .{ (Inheritance.jx(DamageableBaseBehavior.getInstance()) orelse return), (Inheritance.jx(Inheritance.callStatic(GDDestroyableSimpleBehavior, "create1", .{ this })) orelse return) })) orelse return));
        _ = (Inheritance.jx(Inheritance.call((JavaRc.rd(this.dimensionalBehavior) orelse { Inheritance.raiseNull(); return; }), "reset", .{ this, gdObject })) orelse return);
        JavaRc.store(&this.rectangleArrayOfArrays, rectangleArrayOfArrays);
        Inheritance.bindOverrides(this);
    }
    

    pub fn hasCollisionMask(self: *Self) bool {
        const JReturn_53 = bool;
        if (((!Object.isNull(JavaRc.rd(self.rectangleArrayOfArrays)) and ((Inheritance.arrayLength(self.rectangleArrayOfArrays) orelse return Inheritance.none(JReturn_53)) > @as(i32, 0))) and ((Inheritance.arrayLength((Inheritance.at(JavaRc.rd(self.rectangleArrayOfArrays), 0) orelse return Inheritance.none(JReturn_53)).*) orelse return Inheritance.none(JReturn_53)) > @as(i32, 0)))) {
            return true;
        } else {
            return false;
        }
    }
    

    // throws Exception
    pub fn setGDObject(self: *Self, gdObject: ?*GDObject) void {
        self.assignment +%= 1;
        JavaRc.store(&self.gamepadTester, Inheritance.upcast(@TypeOf(self.gamepadTester), (jclinit_N89667: { if (Inheritance.initialize(GDGamepadTester)) return; break :jclinit_N89667 Inheritance.Declaring(GDGamepadTester, "NONE").NONE; })));
        JavaRc.store(&self.strokeSurface, Inheritance.upcast(@TypeOf(self.strokeSurface), (jclinit_N89712: { if (Inheritance.initialize(GDStrokeSurface)) return; break :jclinit_N89712 Inheritance.Declaring(GDStrokeSurface, "EMPTY").EMPTY; })));
        if (!Object.same(JavaRc.rd(self.skeleton), JavaRc.rd((jclinit_N89757: { if (Inheritance.initialize(GDSkeletalSprite)) return; break :jclinit_N89757 Inheritance.Declaring(GDSkeletalSprite, "EMPTY").EMPTY; })))) {
            JavaRc.store(&self.skeleton, Inheritance.upcast(@TypeOf(self.skeleton), (jclinit_N89806: { if (Inheritance.initialize(GDSkeletalSprite)) return; break :jclinit_N89806 Inheritance.Declaring(GDSkeletalSprite, "EMPTY").EMPTY; })));
            JavaRc.store(&self.worldImage, Inheritance.upcast(@TypeOf(self.worldImage), GDGameLayer.NO_WORLD_IMAGE));
        }
        JavaRc.store(&self.spriteMask, Inheritance.upcast(@TypeOf(self.spriteMask), self));
        self.maskSource = false;
        const size: i32 = (Inheritance.arrayLength(self.initIndexedAnimationInterfaceArrayP) orelse return);
        {
            var index: i32 = 0;
            while ((index < size)) : (index +%= 1) {
            const jrcl_N89995 = JavaRc.enter(); defer JavaRc.leave(jrcl_N89995);
            _ = (Inheritance.jx(self.resetFrameTime(JavaRc.rd((Inheritance.at(self.initIndexedAnimationInterfaceArrayP, index) orelse return).*))) orelse return);
            _ = (Inheritance.jx(jcall_N90067: { const jcall_N90067_jo = JavaRc.rd((Inheritance.at(self.initIndexedAnimationInterfaceArrayP, index) orelse return).*); const jcall_N90067_ja = .{ (Inheritance.jx((JavaRc.rd(self.frameUtil) orelse { Inheritance.raiseNull(); return; }).getFrameForAngle(Inheritance.number(i16, 0), 1)) orelse return) }; break :jcall_N90067 Inheritance.call((jcall_N90067_jo orelse { Inheritance.raiseNull(); return; }), "setFrame", jcall_N90067_ja); }) orelse return);
            }
        }
        Inheritance.fieldPointer((gdObject orelse { Inheritance.raiseNull(); return; }), "angleP").* = Inheritance.fieldPointer((self.gdObject orelse { Inheritance.raiseNull(); return; }), "angleP").*;
        _ = (Inheritance.jx(Inheritance.call(((Inheritance.jx((JavaRc.rd(self.dimensionalBehavior) orelse { Inheritance.raiseNull(); return; }).getAnimationBehavior()) orelse return) orelse { Inheritance.raiseNull(); return; }), "setAnimationArray", .{ JavaRc.rd(self.initIndexedAnimationInterfaceArrayP) })) orelse return);
        _ = (Inheritance.jx(self.setIndexedAnimationInterfaceArray(JavaRc.rd(self.initIndexedAnimationInterfaceArrayP))) orelse return);
        _ = (Inheritance.jx(Inheritance.call((JavaRc.rd(self.dimensionalBehavior) orelse { Inheritance.raiseNull(); return; }), "reset", .{ self, gdObject })) orelse return);
        JavaRc.store(&self.gdObject, gdObject);
        self.animationPaused = false;
        self.projectWidth = false;
        JavaRc.store(&self.recolorizer, Inheritance.upcast(@TypeOf(self.recolorizer), (jclinit_N90597: { if (Inheritance.initialize(GDRecolorizer)) return; break :jclinit_N90597 Inheritance.Declaring(GDRecolorizer, "EMPTY").EMPTY; })));
        self.mirrored = false;
        JavaRc.store(&self.emitters, Inheritance.upcast(@TypeOf(self.emitters), GDGameLayer.NO_EMITTERS));
        _ = (Inheritance.jx(Inheritance.call(self, "initPositionXYZ", .{ Inheritance.fieldPointer((self.gdObject orelse { Inheritance.raiseNull(); return; }), "xP").*, Inheritance.fieldPointer((self.gdObject orelse { Inheritance.raiseNull(); return; }), "yP").*, Inheritance.fieldPointer((self.gdObject orelse { Inheritance.raiseNull(); return; }), "zOrder").* })) orelse return);
        _ = (Inheritance.jx(Inheritance.call(self, "initPosition", .{  })) orelse return);
        _ = self.setDestroyed(false);
    }
    

    // throws Exception
    pub fn set(self: *Self, gl: ?*GL) void {
        const size: i32 = (Inheritance.arrayLength(self.initIndexedAnimationInterfaceArrayP) orelse return);
        var openGLSurfaceChangedInterface: ?*OpenGLSurfaceChangedInterface = null;
        {
            var index: i32 = 0;
            while ((index < size)) : (index +%= 1) {
            const jrcl_N91007 = JavaRc.enter(); defer JavaRc.leave(jrcl_N91007);
            openGLSurfaceChangedInterface = JavaRc.hold(jrcl_N91007 - 1, Inheritance.upcast(@TypeOf(openGLSurfaceChangedInterface), Inheritance.cast(?*OpenGLSurfaceChangedInterface, JavaRc.rd((Inheritance.at(self.initIndexedAnimationInterfaceArrayP, index) orelse return).*))));
            _ = (Inheritance.jx(Inheritance.call((openGLSurfaceChangedInterface orelse { Inheritance.raiseNull(); return; }), "set", .{ gl })) orelse return);
            }
        }
    }
    

    pub fn getVelocityProperties(self: *Self) ?*VelocityProperties {
        return Inheritance.upcast(?*VelocityProperties, JavaRc.rd(self.velocityInterface));
    }
    

    pub fn setRotation(self: *Self, angleAdjustment: i16) void {
        _ = Inheritance.call(((Inheritance.jx((JavaRc.rd(self.dimensionalBehavior) orelse { Inheritance.raiseNull(); return; }).getAnimationBehavior()) orelse return) orelse { Inheritance.raiseNull(); return; }), "setRotation", .{ self, angleAdjustment });
    }
    

    pub fn getInitIndexedAnimationInterfaceArray(self: *Self) []?*IndexedAnimation {
        return JavaRc.rd(self.initIndexedAnimationInterfaceArrayP);
    }
    

    pub fn setIndexedAnimationInterfaceArray(self: *Self, animationInterface: []?*IndexedAnimation) void {
        JavaRc.store(&self.indexedAnimationInterfaceArrayP, animationInterface);
    }
    

    pub fn getIndexedAnimationInterfaceArray(self: *Self) []?*IndexedAnimation {
        return JavaRc.rd(self.indexedAnimationInterfaceArrayP);
    }
    

    pub fn getIndexedAnimationInterface(self: *Self) ?*IndexedAnimation {
        const JReturn_63 = ?*IndexedAnimation;
        return Inheritance.upcast(?*IndexedAnimation, JavaRc.rd((Inheritance.at(self.indexedAnimationInterfaceArrayP, Inheritance.fieldPointer((self.gdObject orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_63); }), "animation").*) orelse return Inheritance.none(JReturn_63)).*));
    }
    

    pub fn getCombatBaseBehavior(self: *Self) ?*CombatBaseBehavior {
        return Inheritance.upcast(?*CombatBaseBehavior, JavaRc.rd(self.combatBaseBehaviorP));
    }
    

    // throws Exception
    pub fn damage(self: *Self, damage_: i32, damageType: i32) void {
        _ = ((Inheritance.jx((JavaRc.rd(self.combatBaseBehaviorP) orelse { Inheritance.raiseNull(); return; }).getDamageableBaseBehavior()) orelse return) orelse { Inheritance.raiseNull(); return; }).damage(damage_, damageType);
    }
    

    // throws Exception
    pub fn getDamage(self: *Self, damageType: i32) i32 {
        const JReturn_66 = i32;
        return ((Inheritance.jx((JavaRc.rd(self.combatBaseBehaviorP) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_66); }).getDamageableBaseBehavior()) orelse return Inheritance.none(JReturn_66)) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_66); }).getDamage(damageType);
    }
    

    // throws Exception
    pub fn isDestroyed(self: *Self) bool {
        const JReturn_67 = bool;
        return Inheritance.call(((Inheritance.jx((JavaRc.rd(self.combatBaseBehaviorP) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_67); }).getDestroyableBaseBehavior()) orelse return Inheritance.none(JReturn_67)) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_67); }), "isDestroyed", .{  });
    }
    

    // throws Exception
    pub fn setDestroyed(self: *Self, destroyed: bool) void {
        _ = (Inheritance.jx(Inheritance.call((JavaRc.rd(self.gameLayerList) orelse { Inheritance.raiseNull(); return; }), "remove", .{ self })) orelse return);
        _ = (Inheritance.jx(Inheritance.call((JavaRc.rd(self.gameLayerDestroyedList) orelse { Inheritance.raiseNull(); return; }), "add", .{ self })) orelse return);
        _ = Inheritance.call(((Inheritance.jx((JavaRc.rd(self.combatBaseBehaviorP) orelse { Inheritance.raiseNull(); return; }).getDestroyableBaseBehavior()) orelse return) orelse { Inheritance.raiseNull(); return; }), "setDestroyed", .{ destroyed });
    }
    

    pub fn move(self: *Self) void {
        const velocityX: i64 = (Inheritance.jx(((Inheritance.jx((JavaRc.rd(self.velocityInterface) orelse { Inheritance.raiseNull(); return; }).base.getVelocityXBasicDecimalP()) orelse return) orelse { Inheritance.raiseNull(); return; }).getUnscaled()) orelse return);
        const velocityY: i64 = (Inheritance.jx(((Inheritance.jx((JavaRc.rd(self.velocityInterface) orelse { Inheritance.raiseNull(); return; }).base.getVelocityYBasicDecimalP()) orelse return) orelse { Inheritance.raiseNull(); return; }).getUnscaled()) orelse return);
        self.realX = (self.realX +% velocityX);
        self.realY = (self.realY +% velocityY);
        const scaleFactorValue: i32 = Inheritance.fieldPointer((self.scaleFactorFactory orelse { Inheritance.raiseNull(); return; }), "DEFAULT_SCALE_VALUE").*;
        const x: i32 = Inheritance.number(i32, ((Inheritance.quotient(i64, self.realX, @as(i64, scaleFactorValue)) orelse return)));
        const y: i32 = Inheritance.number(i32, ((Inheritance.quotient(i64, self.realY, @as(i64, scaleFactorValue)) orelse return)));
        _ = Inheritance.callSuper(&self.base, "setPosition", .{ x, y, Inheritance.fieldPointer(self, "z").* });
    }
    

    pub fn isMovingX(self: *Self) i32 {
        const JReturn_70 = i32;
        return ((Inheritance.quotient(i32, (Inheritance.jx(((Inheritance.jx((JavaRc.rd(self.velocityInterface) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_70); }).base.getVelocityXBasicDecimalP()) orelse return Inheritance.none(JReturn_70)) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_70); }).getScaled()) orelse return Inheritance.none(JReturn_70)), self.SCALE_FACTOR) orelse return Inheritance.none(JReturn_70)));
    }
    

    pub fn isMovingY(self: *Self) i32 {
        const JReturn_71 = i32;
        return ((Inheritance.quotient(i32, (Inheritance.jx(((Inheritance.jx((JavaRc.rd(self.velocityInterface) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_71); }).base.getVelocityYBasicDecimalP()) orelse return Inheritance.none(JReturn_71)) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_71); }).getScaled()) orelse return Inheritance.none(JReturn_71)), self.SCALE_FACTOR) orelse return Inheritance.none(JReturn_71)));
    }
    

    pub fn setPosition(self: *Self, x: i32, y: i32, z: i32) void {
        _ = (Inheritance.jx(Inheritance.callSuper(&self.base, "setPosition", .{ x, y, z })) orelse return);
        const scaleFactorValue: i32 = Inheritance.fieldPointer(((Inheritance.jx(ScaleFactorFactory.getInstance()) orelse return) orelse { Inheritance.raiseNull(); return; }), "DEFAULT_SCALE_VALUE").*;
        self.realX = @as(i64, (x *% scaleFactorValue));
        self.realY = @as(i64, (y *% scaleFactorValue));
    }
    

    pub fn AddForceUsingPolarCoordinates__double_double_double(self: *Self, angle: f64, length: f64, clearing: f64) void {
        _ = Inheritance.call(self, "AddForceUsingPolarCoordinates", .{ @as(f32, @floatCast(angle)), @as(f32, @floatCast(length)), @as(f32, @floatCast(clearing)) });
    }
    

    // Java overloaded method with the same parameter count: Zig needs a different name
    pub fn AddForceUsingPolarCoordinates__float_float_float(self: *Self, angle: f32, length: f32, clearing: f32) void {
        var adjustedAngle: i16 = Inheritance.number(i16, Inheritance.toInteger(i32, angle));
        while ((@as(i32, adjustedAngle) > @as(i32, 359))) {
            adjustedAngle = Inheritance.number(i16, (@as(i32, adjustedAngle) -% @as(i32, 360)));
        }
        while ((@as(i32, adjustedAngle) < @as(i32, 0))) {
            adjustedAngle = Inheritance.number(i16, (@as(i32, adjustedAngle) +% @as(i32, 360)));
        }
        Inheritance.fieldPointer((JavaRc.rd(self.gdObject) orelse { Inheritance.raiseNull(); return; }), "forceAngle").* = @as(i32, adjustedAngle);
        _ = (Inheritance.jx((JavaRc.rd(self.velocityInterface) orelse { Inheritance.raiseNull(); return; }).setVelocityi((Inheritance.toInteger(i64, length) *% @as(i64, self.SCALE_FACTOR2)), @as(i32, adjustedAngle), 0)) orelse return);
        if ((clearing == @as(f32, @floatFromInt(@as(i32, 1))))) {
            if (Object.same(JavaRc.rd(self.processor), JavaRc.rd(self.moveProcessor))) {
                JavaRc.store(&self.processor, Inheritance.upcast(@TypeOf(self.processor), (Inheritance.jx(Inheritance.createInner(MoveAndUpdateProcessor, "create1", .{ self }, self)) orelse return)));
            }
        }
    }
    

    pub fn linearVelocityAngle(self: *Self) i32 {
        const JReturn_77 = i32;
        const vx: i64 = (Inheritance.jx(((Inheritance.jx(((Inheritance.jx(self.getVelocityProperties()) orelse return Inheritance.none(JReturn_77)) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_77); }).base.getVelocityXBasicDecimalP()) orelse return Inheritance.none(JReturn_77)) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_77); }).getUnscaled()) orelse return Inheritance.none(JReturn_77));
        const vy: i64 = (Inheritance.jx(((Inheritance.jx(((Inheritance.jx(self.getVelocityProperties()) orelse return Inheritance.none(JReturn_77)) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_77); }).base.getVelocityYBasicDecimalP()) orelse return Inheritance.none(JReturn_77)) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_77); }).getUnscaled()) orelse return Inheritance.none(JReturn_77));
        return Inheritance.number(i32, Inheritance.rounded(i64, std.math.radiansToDegrees(std.math.atan2(@as(f64, @floatFromInt(vy)), @as(f64, @floatFromInt(vx))))));
    }
    

    pub fn StopForce(self: *Self) void {
        _ = (JavaRc.rd(self.velocityInterface) orelse { Inheritance.raiseNull(); return; }).setVelocityi(0, 0, 0);
    }
    

    pub fn AddForce__double_double(self: *Self, x: f64, y: f64) void {
        _ = Inheritance.call(self, "AddForce", .{ Inheritance.number(i32, Inheritance.rounded(i64, x)), Inheritance.number(i32, Inheritance.rounded(i64, y)) });
    }
    

    // Java overloaded method with the same parameter count: Zig needs a different name
    pub fn AddForce__int_int(self: *Self, x: i32, y: i32) void {
        _ = (Inheritance.jx(((Inheritance.jx((JavaRc.rd(self.velocityInterface) orelse { Inheritance.raiseNull(); return; }).base.getVelocityXBasicDecimalP()) orelse return) orelse { Inheritance.raiseNull(); return; }).setint((x *% self.SCALE_FACTOR2))) orelse return);
        _ = ((Inheritance.jx((JavaRc.rd(self.velocityInterface) orelse { Inheritance.raiseNull(); return; }).base.getVelocityYBasicDecimalP()) orelse return) orelse { Inheritance.raiseNull(); return; }).setint((y *% self.SCALE_FACTOR2));
    }
    

    pub fn rememberPlacement(self: *Self) void {
        self.placementX = Inheritance.fieldPointer((self.gdObject orelse { Inheritance.raiseNull(); return; }), "xP").*;
        self.placementY = Inheritance.fieldPointer((self.gdObject orelse { Inheritance.raiseNull(); return; }), "yP").*;
        self.hasPlacement = true;
    }
    

    pub fn restorePlacement(self: *Self) void {
        if (!Object.same(JavaRc.rd(self.titleMenu), JavaRc.rd((jclinit_N95436: { if (Inheritance.initialize(GDTitleMenu)) return; break :jclinit_N95436 Inheritance.Declaring(GDTitleMenu, "EMPTY").EMPTY; })))) {
            _ = (Inheritance.jx((JavaRc.rd(self.titleMenu) orelse { Inheritance.raiseNull(); return; }).reset(self)) orelse return);
        }
        if (!Object.same(JavaRc.rd(self.upgradePicker), JavaRc.rd((jclinit_N95531: { if (Inheritance.initialize(GDUpgradePicker)) return; break :jclinit_N95531 Inheritance.Declaring(GDUpgradePicker, "EMPTY").EMPTY; })))) {
            _ = (Inheritance.jx((JavaRc.rd(self.upgradePicker) orelse { Inheritance.raiseNull(); return; }).reset()) orelse return);
        }
        if (!Object.same(JavaRc.rd(self.characterSelector), JavaRc.rd((jclinit_N95618: { if (Inheritance.initialize(GDCharacterSelector)) return; break :jclinit_N95618 Inheritance.Declaring(GDCharacterSelector, "EMPTY").EMPTY; })))) {
            _ = (Inheritance.jx((JavaRc.rd(self.characterSelector) orelse { Inheritance.raiseNull(); return; }).reset()) orelse return);
        }
        if (!Object.same(JavaRc.rd(self.gameOverDialog), JavaRc.rd((jclinit_N95705: { if (Inheritance.initialize(GDGameOverDialog)) return; break :jclinit_N95705 Inheritance.Declaring(GDGameOverDialog, "EMPTY").EMPTY; })))) {
            _ = (Inheritance.jx((JavaRc.rd(self.gameOverDialog) orelse { Inheritance.raiseNull(); return; }).reset()) orelse return);
        }
        if (!Object.same(JavaRc.rd(self.dialogueBox), JavaRc.rd((jclinit_N95792: { if (Inheritance.initialize(GDDialogueBox)) return; break :jclinit_N95792 Inheritance.Declaring(GDDialogueBox, "EMPTY").EMPTY; })))) {
            _ = (Inheritance.jx((JavaRc.rd(self.dialogueBox) orelse { Inheritance.raiseNull(); return; }).reset()) orelse return);
        }
        JavaRc.store(&self.transition, Inheritance.upcast(@TypeOf(self.transition), (jclinit_N95879: { if (Inheritance.initialize(GDFlashTransition)) return; break :jclinit_N95879 Inheritance.Declaring(GDFlashTransition, "NONE").NONE; })));
        self.textEntryActive = false;
        JavaRc.store(&self.textEntryValue, String.literal(""));
        if (!Object.same(JavaRc.rd(self.dialog), JavaRc.rd((jclinit_N95988: { if (Inheritance.initialize(GDSettingsDialog)) return; break :jclinit_N95988 Inheritance.Declaring(GDSettingsDialog, "EMPTY").EMPTY; })))) {
            _ = (Inheritance.jx((JavaRc.rd(self.dialog) orelse { Inheritance.raiseNull(); return; }).reset(self)) orelse return);
        }
        if (!Object.same(JavaRc.rd(self.shop), JavaRc.rd((jclinit_N96083: { if (Inheritance.initialize(GDShopDialog)) return; break :jclinit_N96083 Inheritance.Declaring(GDShopDialog, "EMPTY").EMPTY; })))) {
            _ = (Inheritance.jx((JavaRc.rd(self.shop) orelse { Inheritance.raiseNull(); return; }).reset(self)) orelse return);
        }
        JavaRc.store(&self.floatingLabel, String.literal(""));
        if (self.hasPlacement) {
            _ = (Inheritance.jx(Inheritance.call((JavaRc.rd(self.gdObject) orelse { Inheritance.raiseNull(); return; }), "setX", .{ self.placementX })) orelse return);
            _ = (Inheritance.jx(Inheritance.call((JavaRc.rd(self.gdObject) orelse { Inheritance.raiseNull(); return; }), "setY", .{ self.placementY })) orelse return);
            _ = (Inheritance.jx(self.updatePosition()) orelse return);
        }
    }
    

    pub fn updatePosition(self: *Self) void {
        _ = self.setPosition(Inheritance.fieldPointer((self.gdObject orelse { Inheritance.raiseNull(); return; }), "xP").*, Inheritance.fieldPointer((self.gdObject orelse { Inheritance.raiseNull(); return; }), "yP").*, Inheritance.fieldPointer((self.gdObject orelse { Inheritance.raiseNull(); return; }), "zOrder").*);
    }
    

    pub fn updateSize(self: *Self) void {
        _ = (Inheritance.jx(Inheritance.call(self, "setWidth", .{ Inheritance.fieldPointer((self.gdObject orelse { Inheritance.raiseNull(); return; }), "width").* })) orelse return);
        _ = Inheritance.call(self, "setHeight", .{ Inheritance.fieldPointer((self.gdObject orelse { Inheritance.raiseNull(); return; }), "height").* });
    }
    

    // throws Exception
    pub fn process(self: *Self, timeDelta: i64) void {
        _ = Inheritance.call((JavaRc.rd(self.processor) orelse { Inheritance.raiseNull(); return; }), "processt", .{ timeDelta });
    }
    

    pub fn updateGDObject(self: *Self, timeDelta: i64) void {
        _ = (Inheritance.jx(Inheritance.call((JavaRc.rd(self.gdObject) orelse { Inheritance.raiseNull(); return; }), "setX", .{ Inheritance.fieldPointer(self, "x").* })) orelse return);
        _ = (Inheritance.jx(Inheritance.call((JavaRc.rd(self.gdObject) orelse { Inheritance.raiseNull(); return; }), "setY", .{ Inheritance.fieldPointer(self, "y").* })) orelse return);
        _ = (Inheritance.jx(self.updateRotation(timeDelta)) orelse return);
        var opacity: i32 = Inheritance.toInteger(i32, Inheritance.fieldPointer((self.gdObject orelse { Inheritance.raiseNull(); return; }), "opacity").*);
        if ((opacity < @as(i32, 0))) {
            opacity = 0;
        }
        const size: i32 = (Inheritance.arrayLength(self.initIndexedAnimationInterfaceArrayP) orelse return);
        {
            var index: i32 = 0;
            while ((index < size)) : (index +%= 1) {
            const jrcl_N97061 = JavaRc.enter(); defer JavaRc.leave(jrcl_N97061);
            _ = (Inheritance.jx(Inheritance.call((JavaRc.rd((Inheritance.at(self.initIndexedAnimationInterfaceArrayP, index) orelse return).*) orelse { Inheritance.raiseNull(); return; }), "setAlpha", .{ opacity })) orelse return);
            _ = (Inheritance.jx(Inheritance.call((JavaRc.rd(self.scalableProcessor) orelse { Inheritance.raiseNull(); return; }), "process", .{ self, JavaRc.rd((Inheritance.at(self.initIndexedAnimationInterfaceArrayP, index) orelse return).*) })) orelse return);
            if (!Object.same(JavaRc.rd(Inheritance.fieldPointer((self.gdObject orelse { Inheritance.raiseNull(); return; }), "basicColor").*), JavaRc.rd(Inheritance.fieldPointer(((Inheritance.jx(BasicColorFactory.getInstance()) orelse return) orelse { Inheritance.raiseNull(); return; }), "NULL_COLOR").*))) {
                _ = (Inheritance.jx(Inheritance.call((JavaRc.rd((Inheritance.at(self.initIndexedAnimationInterfaceArrayP, index) orelse return).*) orelse { Inheritance.raiseNull(); return; }), "changeBasicColor", .{ JavaRc.rd(Inheritance.fieldPointer((self.gdObject orelse { Inheritance.raiseNull(); return; }), "basicColor").*) })) orelse return);
            }
            }
        }
    }
    

    // throws Exception
    pub fn hasAnimationEnded(self: *Self) bool {
        const JReturn_88 = bool;
        const current: ?*IndexedAnimation = Inheritance.upcast(?*IndexedAnimation, JavaRc.rd((Inheritance.at(self.initIndexedAnimationInterfaceArrayP, Inheritance.fieldPointer((self.gdObject orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_88); }), "animation").*) orelse return Inheritance.none(JReturn_88)).*));
        return GDIndividualAnimationBehavior.hasAnimationEnded(current);
    }
    

    pub fn resetFrameTime(self: *Self, animation: ?*IndexedAnimation) void {
        _ = &self;
        if (Object.instanceOf(Object.of((Inheritance.jx(Inheritance.call((animation orelse { Inheritance.raiseNull(); return; }), "getAnimationBehavior", .{  })) orelse return)), IndexedAnimationBehavior)) {
            const behavior: ?*IndexedAnimationBehavior = Inheritance.upcast(?*IndexedAnimationBehavior, (Inheritance.jx(Inheritance.cast(?*IndexedAnimationBehavior, (Inheritance.jx(Inheritance.call((animation orelse { Inheritance.raiseNull(); return; }), "getAnimationBehavior", .{  })) orelse return))) orelse return));
            Inheritance.fieldPointer((behavior orelse { Inheritance.raiseNull(); return; }), "elapsedTime").* = 0;
        }
    }
    

    pub fn pauseAnimation(self: *Self) void {
        self.pausedFrame = (Inheritance.jx(Inheritance.call(((Inheritance.jx(self.getIndexedAnimationInterface()) orelse return) orelse { Inheritance.raiseNull(); return; }), "getFrame", .{  })) orelse return);
        self.animationPaused = true;
    }
    

    pub fn changeFrame(self: *Self, frame: i32) void {
        _ = (Inheritance.jx(Inheritance.call(((Inheritance.jx(self.getIndexedAnimationInterface()) orelse return) orelse { Inheritance.raiseNull(); return; }), "setFrame", .{ frame })) orelse return);
        self.pausedFrame = frame;
    }
    

    pub fn advanceSingleFrame(self: *Self, delta: i64, duration: i32) void {
        if ((self.timedAnimation != Inheritance.fieldPointer((self.gdObject orelse { Inheritance.raiseNull(); return; }), "animation").*)) {
            self.timedAnimation = Inheritance.fieldPointer((self.gdObject orelse { Inheritance.raiseNull(); return; }), "animation").*;
            self.singleFrameElapsed = 0;
        }
        self.singleFrameDuration = duration;
        if (((!self.animationPaused and (duration >= @as(i32, 0))) and (self.singleFrameElapsed < @as(i64, duration)))) {
            self.singleFrameElapsed = (self.singleFrameElapsed +% Inheritance.rounded(i64, (@as(f64, @floatFromInt(delta)) * Inheritance.abs(@as(f64, @floatCast(Inheritance.fieldPointer((self.gdObject orelse { Inheritance.raiseNull(); return; }), "timeScale").*))))));
        }
    }
    

    // throws Exception
    pub fn singleFrameEnded(self: *Self) bool {
        const JReturn_93 = bool;
        if ((self.timedAnimation != Inheritance.fieldPointer((self.gdObject orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_93); }), "animation").*)) {
            return false;
        }
        return ((self.singleFrameDuration >= @as(i32, 0)) and (self.singleFrameElapsed >= @as(i64, self.singleFrameDuration)));
    }
    

    pub fn resetAnimation(self: *Self) void {
        self.pausedFrame = 0;
        self.timedAnimation = -1;
        _ = (Inheritance.jx(self.resetFrameTime(JavaRc.rd((Inheritance.at(self.initIndexedAnimationInterfaceArrayP, Inheritance.fieldPointer((self.gdObject orelse { Inheritance.raiseNull(); return; }), "animation").*) orelse return).*))) orelse return);
        _ = Inheritance.call((JavaRc.rd(self.resetAnimationBehavior) orelse { Inheritance.raiseNull(); return; }), "resetAnimation", .{ JavaRc.rd(self.indexedAnimationInterfaceArrayP), Inheritance.fieldPointer((self.gdObject orelse { Inheritance.raiseNull(); return; }), "animation").* });
    }
    

    // throws Exception
    pub fn animate(self: *Self, timeDelta: i64) void {
        _ = (Inheritance.jx(Inheritance.call((JavaRc.rd(self.velocityBehavior) orelse { Inheritance.raiseNull(); return; }), "reduce", .{ JavaRc.rd(self.velocityInterface), 30, 100 })) orelse return);
        if (!Object.same(JavaRc.rd(Inheritance.fieldPointer((self.gdObject orelse { Inheritance.raiseNull(); return; }), "video").*), JavaRc.rd((jclinit_N99294: { if (Inheritance.initialize(GDVideoTimeline)) return; break :jclinit_N99294 Inheritance.Declaring(GDVideoTimeline, "EMPTY").EMPTY; })))) {
            const clip: ?*GDVideoTimeline = Inheritance.upcast(?*GDVideoTimeline, JavaRc.rd(Inheritance.fieldPointer((self.gdObject orelse { Inheritance.raiseNull(); return; }), "video").*));
            _ = (Inheritance.jx((clip orelse { Inheritance.raiseNull(); return; }).advance(timeDelta)) orelse return);
            _ = value_N99800: { const value_N99800_jo = JavaRc.rd(self.gdObject); const value_N99800_jv = (Inheritance.jx((clip orelse { Inheritance.raiseNull(); return; }).strip()) orelse return); Inheritance.fieldPointer((value_N99800_jo orelse { Inheritance.raiseNull(); return; }), "animation").* = value_N99800_jv; break :value_N99800 {}; };
            _ = (Inheritance.jx(self.changeFrame((Inheritance.jx((clip orelse { Inheritance.raiseNull(); return; }).offset()) orelse return))) orelse return);
        } else if (self.animationPaused) {
            const current: ?*IndexedAnimation = Inheritance.upcast(?*IndexedAnimation, (Inheritance.jx(self.getIndexedAnimationInterface()) orelse return));
            if (((((Inheritance.jx(Inheritance.call((current orelse { Inheritance.raiseNull(); return; }), "getFrame", .{  })) orelse return) != self.pausedFrame) and (self.pausedFrame >= @as(i32, 0))) and (self.pausedFrame < (Inheritance.jx(Inheritance.call((current orelse { Inheritance.raiseNull(); return; }), "getSize", .{  })) orelse return)))) {
                _ = (Inheritance.jx(Inheritance.call((current orelse { Inheritance.raiseNull(); return; }), "setFrame", .{ self.pausedFrame })) orelse return);
            }
        } else {
            _ = (Inheritance.jx(Inheritance.call(((Inheritance.jx((JavaRc.rd(self.dimensionalBehavior) orelse { Inheritance.raiseNull(); return; }).getAnimationBehavior()) orelse return) orelse { Inheritance.raiseNull(); return; }), "animate", .{ JavaRc.rd(self.gdObject), JavaRc.rd(self.initIndexedAnimationInterfaceArrayP), timeDelta })) orelse return);
        }
        _ = Inheritance.call((JavaRc.rd(self.primitiveDrawing) orelse { Inheritance.raiseNull(); return; }), "nextFrame", .{  });
    }
    

    pub fn updateRotation(self: *Self, timeDelta: i64) void {
        _ = Inheritance.call((JavaRc.rd(self.dimensionalBehavior) orelse { Inheritance.raiseNull(); return; }), "updateRotation", .{ self, timeDelta });
    }
    

    pub fn setScaleWidth(self: *Self, value: f32) void {
        Inheritance.fieldPointer((JavaRc.rd(self.gdObject) orelse { Inheritance.raiseNull(); return; }), "scaleX").* = value;
        self.projectWidth = ((Inheritance.jx(Inheritance.call(((Inheritance.jx(GDCameraProjection.getInstance()) orelse return) orelse { Inheritance.raiseNull(); return; }), "supportsWidthScale", .{  })) orelse return) and Object.same(JavaRc.rd(self.scalableProcessor), (Inheritance.jx(ScalableBaseProcessor.getInstance()) orelse return)));
        if (!self.projectWidth) {
            _ = (Inheritance.jx(self.setScalable()) orelse return);
            _ = (Inheritance.jx(self.updateGDObject(0)) orelse return);
        }
        _ = self.updateSize();
    }
    

    pub fn setScalable(self: *Self) void {
        self.projectWidth = false;
        if (Object.same(JavaRc.rd(self.scalableProcessor), (Inheritance.jx(ScalableBaseProcessor.getInstance()) orelse return))) {
            const size: i32 = (Inheritance.arrayLength(self.initIndexedAnimationInterfaceArrayP) orelse return);
            {
                var index: i32 = 0;
                while ((index < size)) : (index +%= 1) {
                const jrcl_N100595 = JavaRc.enter(); defer JavaRc.leave(jrcl_N100595);
                _ = (Inheritance.jx(Inheritance.call((JavaRc.rd((Inheritance.at(self.initIndexedAnimationInterfaceArrayP, index) orelse return).*) orelse { Inheritance.raiseNull(); return; }), "setMaxScale", .{ @as(f32, 5.0), @as(f32, 5.0) })) orelse return);
                }
            }
        }
        JavaRc.store(&self.scalableProcessor, Inheritance.upcast(@TypeOf(self.scalableProcessor), (Inheritance.jx(ScalableProcessor.getInstance()) orelse return)));
    }
    

    // throws Exception
    pub fn isDestination(self: *Self, gdGameLayer: ?*GDGameLayer) bool {
        _ = gdGameLayer;
        _ = &self;
        const JReturn_100 = bool;
        { Inheritance.throwObject((Inheritance.jx(RuntimeException.create()) orelse return Inheritance.none(JReturn_100))); return Inheritance.none(JReturn_100); }
    }
    

    // throws Exception
    pub fn AnimationFrameCount(self: *Self) i32 {
        const JReturn_101 = i32;
        return Inheritance.call(((Inheritance.jx(self.getIndexedAnimationInterface()) orelse return Inheritance.none(JReturn_101)) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_101); }), "getSize", .{  });
    }
    

    pub fn paint(self: *Self, graphics: ?*Graphics) void {
        _ = self.paintView(graphics, self.viewOriginX, self.viewOriginY, false);
    }
    

    pub fn paintView(self: *Self, graphics: ?*Graphics, originX: i32, originY: i32, captured: bool) void {
        if (self.maskSource) {
            return;
        }
        const source: ?*GDGameLayer = JavaRc.rd(self.spriteMask);
        if (((Object.same(source, self) or !(source orelse { Inheritance.raiseNull(); return; }).maskSource) or ((source orelse { Inheritance.raiseNull(); return; }).assignment != self.maskAssignment))) {
            _ = (Inheritance.jx(self.paintContents(graphics, originX, originY, captured)) orelse return);
            return;
        }
        const mask: ?*GDObject = Inheritance.upcast(?*GDObject, JavaRc.rd((source orelse { Inheritance.raiseNull(); return; }).gdObject));
        const width: i32 = Inheritance.rounded(i32, (@as(f32, @floatFromInt(Inheritance.fieldPointer((mask orelse { Inheritance.raiseNull(); return; }), "width").*)) * Inheritance.abs(Inheritance.fieldPointer((mask orelse { Inheritance.raiseNull(); return; }), "scaleX").*)));
        const height: i32 = Inheritance.rounded(i32, (@as(f32, @floatFromInt(Inheritance.fieldPointer((mask orelse { Inheritance.raiseNull(); return; }), "height").*)) * Inheritance.abs(Inheritance.fieldPointer((mask orelse { Inheritance.raiseNull(); return; }), "scaleY").*)));
        if (((width <= @as(i32, 0)) or (height <= @as(i32, 0)))) {
            return;
        }
        const x: i32 = (((Inheritance.jx(Inheritance.call((source orelse { Inheritance.raiseNull(); return; }), "getXP", .{  })) orelse return) -% ((if (captured) originX else (source orelse { Inheritance.raiseNull(); return; }).viewOriginX))) -% Inheritance.number(i32, Inheritance.rounded(i64, (@as(f64, @floatFromInt(width)) * Inheritance.fieldPointer((mask orelse { Inheritance.raiseNull(); return; }), "maskAnchorX").*))));
        const y: i32 = (((Inheritance.jx(Inheritance.call((source orelse { Inheritance.raiseNull(); return; }), "getYP", .{  })) orelse return) -% ((if (captured) originY else (source orelse { Inheritance.raiseNull(); return; }).viewOriginY))) -% Inheritance.number(i32, Inheritance.rounded(i64, (@as(f64, @floatFromInt(height)) * Inheritance.fieldPointer((mask orelse { Inheritance.raiseNull(); return; }), "maskAnchorY").*))));
        const clipX: i32 = (Inheritance.jx(Inheritance.call((graphics orelse { Inheritance.raiseNull(); return; }), "getClipX", .{  })) orelse return);
        const clipY: i32 = (Inheritance.jx(Inheritance.call((graphics orelse { Inheritance.raiseNull(); return; }), "getClipY", .{  })) orelse return);
        const clipWidth: i32 = (Inheritance.jx(Inheritance.call((graphics orelse { Inheritance.raiseNull(); return; }), "getClipWidth", .{  })) orelse return);
        const clipHeight: i32 = (Inheritance.jx(Inheritance.call((graphics orelse { Inheritance.raiseNull(); return; }), "getClipHeight", .{  })) orelse return);
        const projection: ?*GDCameraProjection = Inheritance.upcast(?*GDCameraProjection, (Inheritance.jx(GDCameraProjection.getInstance()) orelse return));
        const saved: i32 = (Inheritance.jx((projection orelse { Inheritance.raiseNull(); return; }).clipViewport(graphics, x, y, width, height)) orelse return);
        { // try
            {
            jtry_104: {
            _ = (Inheritance.jx(self.paintContents(graphics, originX, originY, captured)) orelse break :jtry_104);
            }
            }
            const jsaved_104 = Inheritance.takeException();
            {
            _ = (Inheritance.jx((projection orelse { Inheritance.raiseNull(); return; }).restoreViewport(graphics, saved, clipX, clipY, clipWidth, clipHeight)) orelse return);
            }
            Inheritance.restoreException(jsaved_104);
            if (Inheritance.thrown()) return;
        }
    }
    

    pub fn paintContents(self: *Self, graphics: ?*Graphics, originX: i32, originY: i32, captured: bool) void {
        @setEvalBranchQuota(7360);
        if (!self.sceneLayerVisible) {
            return;
        }
        if (((Inheritance.arrayLength(self.transition) orelse return) != @as(i32, 0))) {
            _ = (Inheritance.jx((JavaRc.rd((Inheritance.at(self.transition, 0) orelse return).*) orelse { Inheritance.raiseNull(); return; }).paint(graphics)) orelse return);
            return;
        }
        if (!Object.same(JavaRc.rd(self.lightMap), JavaRc.rd((jclinit_N103041: { if (Inheritance.initialize(GDLightMap)) return; break :jclinit_N103041 Inheritance.Declaring(GDLightMap, "NONE").NONE; })))) {
            _ = (Inheritance.jx((JavaRc.rd(self.lightMap) orelse { Inheritance.raiseNull(); return; }).paint(graphics)) orelse return);
            return;
        }
        if (!Object.same(JavaRc.rd(self.chatBubble), JavaRc.rd((jclinit_N103144: { if (Inheritance.initialize(GDChatBubble)) return; break :jclinit_N103144 Inheritance.Declaring(GDChatBubble, "NONE").NONE; })))) {
            _ = (Inheritance.jx((JavaRc.rd(self.chatBubble) orelse { Inheritance.raiseNull(); return; }).paint(graphics, self)) orelse return);
            return;
        }
        { // try
            jtry_106: {
            _ = (Inheritance.jx(Inheritance.callSuper(&self.base, "paintFirst", .{ graphics })) orelse break :jtry_106);
            const viewPosition: ?*ViewPositionBase = Inheritance.upcast(?*ViewPositionBase, (Inheritance.jx(Inheritance.call(self, "getViewPosition", .{  })) orelse break :jtry_106));
            const x: i32 = ((Inheritance.jx(Inheritance.call((viewPosition orelse { Inheritance.raiseNull(); break :jtry_106; }), "getX", .{  })) orelse break :jtry_106) -% originX);
            const y: i32 = ((Inheritance.jx(Inheritance.call((viewPosition orelse { Inheritance.raiseNull(); break :jtry_106; }), "getY", .{  })) orelse break :jtry_106) -% originY);
            if (!Object.same(JavaRc.rd(self.strokeSurface), JavaRc.rd((jclinit_N103500: { if (Inheritance.initialize(GDStrokeSurface)) break :jtry_106; break :jclinit_N103500 Inheritance.Declaring(GDStrokeSurface, "EMPTY").EMPTY; })))) {
                _ = (Inheritance.jx((JavaRc.rd(self.strokeSurface) orelse { Inheritance.raiseNull(); break :jtry_106; }).paint(graphics, x, y)) orelse break :jtry_106);
                return;
            }
            if (((!captured and !Object.same(JavaRc.rd(self.renderView), JavaRc.rd((jclinit_N103652: { if (Inheritance.initialize(GDRenderView)) break :jtry_106; break :jclinit_N103652 Inheritance.Declaring(GDRenderView, "EMPTY").EMPTY; })))) and (Inheritance.jx((JavaRc.rd(self.renderView) orelse { Inheritance.raiseNull(); break :jtry_106; }).paint(graphics, x, y, Inheritance.fieldPointer((self.gdObject orelse { Inheritance.raiseNull(); break :jtry_106; }), "width").*, Inheritance.fieldPointer((self.gdObject orelse { Inheritance.raiseNull(); break :jtry_106; }), "height").*)) orelse break :jtry_106))) {
                return;
            }
            const zoom: f64 = (if (captured) @as(f64, 1.0) else self.viewZoom);
            const projection: ?*GDCameraProjection = Inheritance.upcast(?*GDCameraProjection, (Inheritance.jx(GDCameraProjection.getInstance()) orelse break :jtry_106));
            const widthScale: f32 = (if (self.projectWidth) Inheritance.abs(Inheritance.fieldPointer((self.gdObject orelse { Inheritance.raiseNull(); break :jtry_106; }), "scaleX").*) else @as(f32, 1.0));
            if ((widthScale == @as(f32, @floatFromInt(@as(i32, 0))))) {
                return;
            }
            const spriteGraphics: ?*Graphics = Inheritance.upcast(?*Graphics, (if ((widthScale == @as(f32, 1.0))) Inheritance.toObject(graphics) else Inheritance.toObject((Inheritance.jx(Inheritance.call((projection orelse { Inheritance.raiseNull(); break :jtry_106; }), "scaleWidth", .{ graphics, widthScale, x })) orelse break :jtry_106))));
            if (self.mirrored) {
                _ = (Inheritance.jx(Inheritance.call((projection orelse { Inheritance.raiseNull(); break :jtry_106; }), "reflect", .{ graphics, zoom, y, Inheritance.fieldPointer((self.gdObject orelse { Inheritance.raiseNull(); break :jtry_106; }), "height").* })) orelse break :jtry_106);
            } else if ((zoom != @as(f64, 1.0))) {
                _ = (Inheritance.jx(Inheritance.call((projection orelse { Inheritance.raiseNull(); break :jtry_106; }), "transform", .{ graphics, zoom })) orelse break :jtry_106);
            }
            if ((self.sliderAngle != @as(i32, 0))) {
                _ = (Inheritance.jx(jcall_N104446: { const jcall_N104446_jo = projection; const jcall_N104446_ja = .{ graphics, zoom, self.sliderAngle, (x +% @divTrunc((((Inheritance.jx(Inheritance.call(self, "getX2", .{  })) orelse break :jtry_106) -% (Inheritance.jx(Inheritance.call(self, "getXP", .{  })) orelse break :jtry_106))), @as(i32, 2))), (y +% @divTrunc((((Inheritance.jx(Inheritance.call(self, "getY2", .{  })) orelse break :jtry_106) -% (Inheritance.jx(Inheritance.call(self, "getYP", .{  })) orelse break :jtry_106))), @as(i32, 2))) }; break :jcall_N104446 Inheritance.call((jcall_N104446_jo orelse { Inheritance.raiseNull(); break :jtry_106; }), "rotateSlider", jcall_N104446_ja); }) orelse break :jtry_106);
            }
            const palette: ?*GDRecolorizer = JavaRc.rd(self.recolorizer);
            const fade: bool = ((Inheritance.fieldPointer((self.gdObject orelse { Inheritance.raiseNull(); break :jtry_106; }), "opacity").* < @as(f32, @floatFromInt(@as(i32, 255)))) and ((if (Object.same(palette, JavaRc.rd((jclinit_N104816: { if (Inheritance.initialize(GDRecolorizer)) break :jtry_106; break :jclinit_N104816 Inheritance.Declaring(GDRecolorizer, "EMPTY").EMPTY; })))) ((Inheritance.arrayLength(self.worldImage) orelse break :jtry_106) == @as(i32, 0)) else (self.tiledImage or ((Inheritance.arrayLength(self.panelMargins) orelse break :jtry_106) > @as(i32, 0))))));
            const previousAlpha: f32 = (if (fade) (Inheritance.jx(jcall_N104992: { const jcall_N104992_jo = projection; const jcall_N104992_ja = .{ graphics, Inheritance.larger(f32, @as(f32, 0.0), (Inheritance.fieldPointer((self.gdObject orelse { Inheritance.raiseNull(); break :jtry_106; }), "opacity").* / @as(f32, 255.0))) }; break :jcall_N104992 (jcall_N104992_jo orelse { Inheritance.raiseNull(); break :jtry_106; }).beginOpacity(jcall_N104992_ja[0], jcall_N104992_ja[1]); }) orelse break :jtry_106) else @as(f32, 1.0));
            { // try
                var jgo_107: u8 = 0;
                jfin_107: {
                jtry_107: {
                if (!Object.same(JavaRc.rd(self.field), JavaRc.rd((jclinit_N105369: { if (Inheritance.initialize(GDMarchingField)) break :jtry_107; break :jclinit_N105369 Inheritance.Declaring(GDMarchingField, "EMPTY").EMPTY; })))) {
                    _ = (Inheritance.jx((JavaRc.rd(self.field) orelse { Inheritance.raiseNull(); break :jtry_107; }).paintFill(graphics)) orelse break :jtry_107);
                }
                if ((!Object.same(JavaRc.rd(self.fieldMask), JavaRc.rd((jclinit_N105475: { if (Inheritance.initialize(GDMarchingField)) break :jtry_107; break :jclinit_N105475 Inheritance.Declaring(GDMarchingField, "EMPTY").EMPTY; }))) and ((Inheritance.arrayLength(self.worldImage) orelse break :jtry_107) > @as(i32, 0)))) {
                    _ = (Inheritance.jx((JavaRc.rd(self.fieldMask) orelse { Inheritance.raiseNull(); break :jtry_107; }).paint(spriteGraphics, JavaRc.rd((Inheritance.at(self.worldImage, 0) orelse break :jtry_107).*), x, y)) orelse break :jtry_107);
                    { jgo_107 = 1; break :jfin_107; }
                }
                if (((Inheritance.arrayLength(self.emitters) orelse break :jtry_107) != @as(i32, 0))) {
                    _ = (Inheritance.jx((JavaRc.rd((Inheritance.at(self.emitters, 0) orelse break :jtry_107).*) orelse { Inheritance.raiseNull(); break :jtry_107; }).paint(graphics, x, y)) orelse break :jtry_107);
                    { jgo_107 = 1; break :jfin_107; }
                }
                if (!Object.same(JavaRc.rd(self.pathOverlay), JavaRc.rd((jclinit_N105802: { if (Inheritance.initialize(GDPathMotion)) break :jtry_107; break :jclinit_N105802 Inheritance.Declaring(GDPathMotion, "EMPTY").EMPTY; })))) {
                    _ = (Inheritance.jx((JavaRc.rd(self.pathOverlay) orelse { Inheritance.raiseNull(); break :jtry_107; }).paint(self, graphics, x, y)) orelse break :jtry_107);
                }
                if (!Object.same(JavaRc.rd(self.viewControl), JavaRc.rd((jclinit_N105927: { if (Inheritance.initialize(GDViewControl)) break :jtry_107; break :jclinit_N105927 Inheritance.Declaring(GDViewControl, "EMPTY").EMPTY; })))) {
                    _ = (Inheritance.jx((JavaRc.rd(self.viewControl) orelse { Inheritance.raiseNull(); break :jtry_107; }).paint(graphics, x, y)) orelse break :jtry_107);
                    { jgo_107 = 1; break :jfin_107; }
                }
                if (!Object.same(JavaRc.rd(self.dialogueBox), JavaRc.rd((jclinit_N106051: { if (Inheritance.initialize(GDDialogueBox)) break :jtry_107; break :jclinit_N106051 Inheritance.Declaring(GDDialogueBox, "EMPTY").EMPTY; })))) {
                    _ = (Inheritance.jx((JavaRc.rd(self.dialogueBox) orelse { Inheritance.raiseNull(); break :jtry_107; }).paint(graphics, x, y, Inheritance.fieldPointer((self.gdObject orelse { Inheritance.raiseNull(); break :jtry_107; }), "width").*, Inheritance.fieldPointer((self.gdObject orelse { Inheritance.raiseNull(); break :jtry_107; }), "height").*)) orelse break :jtry_107);
                    { jgo_107 = 1; break :jfin_107; }
                }
                if (!Object.same(JavaRc.rd(self.gameOverDialog), JavaRc.rd((jclinit_N106227: { if (Inheritance.initialize(GDGameOverDialog)) break :jtry_107; break :jclinit_N106227 Inheritance.Declaring(GDGameOverDialog, "EMPTY").EMPTY; })))) {
                    _ = (Inheritance.jx((JavaRc.rd(self.gameOverDialog) orelse { Inheritance.raiseNull(); break :jtry_107; }).paint(graphics, x, y, Inheritance.fieldPointer((self.gdObject orelse { Inheritance.raiseNull(); break :jtry_107; }), "width").*, Inheritance.fieldPointer((self.gdObject orelse { Inheritance.raiseNull(); break :jtry_107; }), "height").*)) orelse break :jtry_107);
                    { jgo_107 = 1; break :jfin_107; }
                }
                if (!Object.same(JavaRc.rd(self.questPanel), JavaRc.rd((jclinit_N106412: { Inheritance.clinit(GDQuestUI); break :jclinit_N106412 GDQuestUI.Panel; }).EMPTY))) {
                    _ = (Inheritance.jx((JavaRc.rd(self.questPanel) orelse { Inheritance.raiseNull(); break :jtry_107; }).paint(graphics, x, y)) orelse break :jtry_107);
                    { jgo_107 = 1; break :jfin_107; }
                }
                if (!Object.same(JavaRc.rd(self.characterSelector), JavaRc.rd((jclinit_N106534: { if (Inheritance.initialize(GDCharacterSelector)) break :jtry_107; break :jclinit_N106534 Inheritance.Declaring(GDCharacterSelector, "EMPTY").EMPTY; })))) {
                    _ = (Inheritance.jx((JavaRc.rd(self.characterSelector) orelse { Inheritance.raiseNull(); break :jtry_107; }).paint(graphics, x, y)) orelse break :jtry_107);
                    { jgo_107 = 1; break :jfin_107; }
                }
                if (!Object.same(JavaRc.rd(self.weaponHud), JavaRc.rd((jclinit_N106658: { if (Inheritance.initialize(GDWeaponHud)) break :jtry_107; break :jclinit_N106658 Inheritance.Declaring(GDWeaponHud, "EMPTY").EMPTY; })))) {
                    _ = (Inheritance.jx(jcall_N106686: { const jcall_N106686_jo = JavaRc.rd(self.weaponHud); const jcall_N106686_ja = .{ graphics, x, y, std.Io.Timestamp.now(std.Io.Threaded.global_single_threaded.io(), .real).toMilliseconds() }; break :jcall_N106686 (jcall_N106686_jo orelse { Inheritance.raiseNull(); break :jtry_107; }).paint(jcall_N106686_ja[0], jcall_N106686_ja[1], jcall_N106686_ja[2], jcall_N106686_ja[3]); }) orelse break :jtry_107);
                    { jgo_107 = 1; break :jfin_107; }
                }
                if (((Inheritance.arrayLength(self.gamepadTester) orelse break :jtry_107) > @as(i32, 0))) {
                    _ = (Inheritance.jx((JavaRc.rd((Inheritance.at(self.gamepadTester, 0) orelse break :jtry_107).*) orelse { Inheritance.raiseNull(); break :jtry_107; }).paint(graphics, self, x, y)) orelse break :jtry_107);
                    { jgo_107 = 1; break :jfin_107; }
                }
                if (!Object.same(JavaRc.rd(self.upgradePicker), JavaRc.rd((jclinit_N106943: { if (Inheritance.initialize(GDUpgradePicker)) break :jtry_107; break :jclinit_N106943 Inheritance.Declaring(GDUpgradePicker, "EMPTY").EMPTY; })))) {
                    _ = (Inheritance.jx((JavaRc.rd(self.upgradePicker) orelse { Inheritance.raiseNull(); break :jtry_107; }).paint(graphics, x, y, Inheritance.fieldPointer((self.gdObject orelse { Inheritance.raiseNull(); break :jtry_107; }), "width").*, Inheritance.fieldPointer((self.gdObject orelse { Inheritance.raiseNull(); break :jtry_107; }), "height").*)) orelse break :jtry_107);
                    { jgo_107 = 1; break :jfin_107; }
                }
                if (!Object.same(JavaRc.rd(self.abilities), JavaRc.rd((jclinit_N107119: { if (Inheritance.initialize(GDAbilityBar)) break :jtry_107; break :jclinit_N107119 Inheritance.Declaring(GDAbilityBar, "EMPTY").EMPTY; })))) {
                    _ = (Inheritance.jx((JavaRc.rd(self.abilities) orelse { Inheritance.raiseNull(); break :jtry_107; }).paint(graphics, x, y)) orelse break :jtry_107);
                    { jgo_107 = 1; break :jfin_107; }
                }
                if ((!Object.same(JavaRc.rd(self.buttonEffect), JavaRc.rd((jclinit_N107249: { if (Inheritance.initialize(GDButtonEffect)) break :jtry_107; break :jclinit_N107249 Inheritance.Declaring(GDButtonEffect, "EMPTY").EMPTY; }))) and (Inheritance.jx((JavaRc.rd(self.buttonEffect) orelse { Inheritance.raiseNull(); break :jtry_107; }).paint(graphics, x, y)) orelse break :jtry_107))) {
                    { jgo_107 = 1; break :jfin_107; }
                }
                if (!Object.same(JavaRc.rd(self.scrollView), JavaRc.rd((jclinit_N107370: { if (Inheritance.initialize(GDScrollView)) break :jtry_107; break :jclinit_N107370 Inheritance.Declaring(GDScrollView, "EMPTY").EMPTY; })))) {
                    _ = (Inheritance.jx((JavaRc.rd(self.scrollView) orelse { Inheritance.raiseNull(); break :jtry_107; }).paint(graphics, x, y)) orelse break :jtry_107);
                    { jgo_107 = 1; break :jfin_107; }
                }
                if ((!Object.same(JavaRc.rd(self.styledText), JavaRc.rd((jclinit_N107500: { if (Inheritance.initialize(GDRichText)) break :jtry_107; break :jclinit_N107500 Inheritance.Declaring(GDRichText, "NONE").NONE; }))) and (Inheritance.jx((JavaRc.rd(self.styledText) orelse { Inheritance.raiseNull(); break :jtry_107; }).paint(graphics, self, x, y)) orelse break :jtry_107))) {
                    _ = (Inheritance.jx(Inheritance.call((JavaRc.rd(self.primitiveDrawing) orelse { Inheritance.raiseNull(); break :jtry_107; }), "paintXY", .{ graphics, x, y })) orelse break :jtry_107);
                } else if ((((Inheritance.arrayLength(self.worldImage) orelse break :jtry_107) > @as(i32, 0)) or !Object.same(palette, JavaRc.rd((jclinit_N107654: { if (Inheritance.initialize(GDRecolorizer)) break :jtry_107; break :jclinit_N107654 Inheritance.Declaring(GDRecolorizer, "EMPTY").EMPTY; }))))) {
                    const image: ?*GDWorldImage = Inheritance.upcast(?*GDWorldImage, (if (Object.same(palette, JavaRc.rd((jclinit_N109391: { if (Inheritance.initialize(GDRecolorizer)) break :jtry_107; break :jclinit_N109391 Inheritance.Declaring(GDRecolorizer, "EMPTY").EMPTY; })))) Inheritance.toObject(JavaRc.rd((Inheritance.at(self.worldImage, 0) orelse break :jtry_107).*)) else Inheritance.toObject((Inheritance.jx(jcall_N109411: { const jcall_N109411_jo = palette; const jcall_N109411_ja = .{ Inheritance.fieldPointer((self.gdObject orelse { Inheritance.raiseNull(); break :jtry_107; }), "animation").*, (Inheritance.jx(Inheritance.call(((Inheritance.jx(self.getIndexedAnimationInterface()) orelse break :jtry_107) orelse { Inheritance.raiseNull(); break :jtry_107; }), "getFrame", .{  })) orelse break :jtry_107) }; break :jcall_N109411 (jcall_N109411_jo orelse { Inheritance.raiseNull(); break :jtry_107; }).frame(jcall_N109411_ja[0], jcall_N109411_ja[1]); }) orelse break :jtry_107))));
                    if (self.pathFrame_Field) {
                        const sx: f32 = Inheritance.abs(Inheritance.fieldPointer((self.gdObject orelse { Inheritance.raiseNull(); break :jtry_107; }), "scaleX").*);
                        const sy: f32 = Inheritance.abs(Inheritance.fieldPointer((self.gdObject orelse { Inheritance.raiseNull(); break :jtry_107; }), "scaleY").*);
                        _ = (Inheritance.jx(jcall_N111373: { const jcall_N111373_jo = image; const jcall_N111373_ja = .{ graphics, (x -% Inheritance.number(i32, Inheritance.rounded(i64, (self.pathOriginX * @as(f64, @floatCast(sx)))))), (y -% Inheritance.number(i32, Inheritance.rounded(i64, (self.pathOriginY * @as(f64, @floatCast(sy)))))), (Inheritance.jx((JavaRc.rd(self.gdObject) orelse { Inheritance.raiseNull(); break :jtry_107; }).Angle()) orelse break :jtry_107), Inheritance.rounded(i32, (@as(f32, @floatFromInt(Inheritance.fieldPointer((self.gdObject orelse { Inheritance.raiseNull(); break :jtry_107; }), "width").*)) * sx)), Inheritance.rounded(i32, (@as(f32, @floatFromInt(Inheritance.fieldPointer((self.gdObject orelse { Inheritance.raiseNull(); break :jtry_107; }), "height").*)) * sy)) }; break :jcall_N111373 (jcall_N111373_jo orelse { Inheritance.raiseNull(); break :jtry_107; }).draw(jcall_N111373_ja[0], jcall_N111373_ja[1], jcall_N111373_ja[2], jcall_N111373_ja[3], jcall_N111373_ja[4], jcall_N111373_ja[5]); }) orelse break :jtry_107);
                    } else if (((Inheritance.arrayLength(self.panelMargins) orelse break :jtry_107) > @as(i32, 0))) {
                        _ = (Inheritance.jx((image orelse { Inheritance.raiseNull(); break :jtry_107; }).panel(graphics, x, y, Inheritance.fieldPointer((self.gdObject orelse { Inheritance.raiseNull(); break :jtry_107; }), "width").*, Inheritance.fieldPointer((self.gdObject orelse { Inheritance.raiseNull(); break :jtry_107; }), "height").*, JavaRc.rd(self.panelMargins), self.panelTiled)) orelse break :jtry_107);
                    } else if (self.tiledImage) {
                        _ = (Inheritance.jx(jcall_N110799: { const jcall_N110799_jo = image; const jcall_N110799_ja = .{ graphics, x, y, Inheritance.fieldPointer((self.gdObject orelse { Inheritance.raiseNull(); break :jtry_107; }), "width").*, Inheritance.fieldPointer((self.gdObject orelse { Inheritance.raiseNull(); break :jtry_107; }), "height").*, Inheritance.toInteger(i32, @floor(self.textureOffsetX)), Inheritance.toInteger(i32, @floor(self.textureOffsetY)), Inheritance.toInteger(i32, Inheritance.fieldPointer((self.gdObject orelse { Inheritance.raiseNull(); break :jtry_107; }), "opacity").*) }; break :jcall_N110799 (jcall_N110799_jo orelse { Inheritance.raiseNull(); break :jtry_107; }).tile(jcall_N110799_ja[0], jcall_N110799_ja[1], jcall_N110799_ja[2], jcall_N110799_ja[3], jcall_N110799_ja[4], jcall_N110799_ja[5], jcall_N110799_ja[6], jcall_N110799_ja[7]); }) orelse break :jtry_107);
                    } else {
                        const rgb: i32 = (if (Object.same(JavaRc.rd(Inheritance.fieldPointer((self.gdObject orelse { Inheritance.raiseNull(); break :jtry_107; }), "basicColor").*), JavaRc.rd(Inheritance.fieldPointer(((Inheritance.jx(BasicColorFactory.getInstance()) orelse break :jtry_107) orelse { Inheritance.raiseNull(); break :jtry_107; }), "NULL_COLOR").*))) @as(i32, 0xffffff) else ((Inheritance.jx((JavaRc.rd(Inheritance.fieldPointer((self.gdObject orelse { Inheritance.raiseNull(); break :jtry_107; }), "basicColor").*) orelse { Inheritance.raiseNull(); break :jtry_107; }).intValue()) orelse break :jtry_107) & @as(i32, 0xffffff)));
                        const opacity: i32 = Inheritance.larger(i32, @as(i32, 0), Inheritance.smaller(i32, @as(i32, 255), Inheritance.toInteger(i32, Inheritance.fieldPointer((self.gdObject orelse { Inheritance.raiseNull(); break :jtry_107; }), "opacity").*)));
                        if ((((((((Object.same(JavaRc.rd(self.worldImage), JavaRc.rd(Inheritance.fieldPointer((JavaRc.rd(self.gdObject) orelse { Inheritance.raiseNull(); break :jtry_107; }), "sharedFrame").*)) and ((Inheritance.arrayLength(self.worldImage) orelse break :jtry_107) > @as(i32, 0))) and Object.same(palette, JavaRc.rd((jclinit_N110071: { if (Inheritance.initialize(GDRecolorizer)) break :jtry_107; break :jclinit_N110071 Inheritance.Declaring(GDRecolorizer, "EMPTY").EMPTY; })))) and (rgb == @as(i32, 0xffffff))) and (opacity == @as(i32, 255))) and (@as(i32, (Inheritance.jx((JavaRc.rd(self.gdObject) orelse { Inheritance.raiseNull(); break :jtry_107; }).Angle()) orelse break :jtry_107)) == @as(i32, 0))) and (Inheritance.fieldPointer((self.gdObject orelse { Inheritance.raiseNull(); break :jtry_107; }), "width").* == (Inheritance.jx(Inheritance.call(((Inheritance.jx((image orelse { Inheritance.raiseNull(); break :jtry_107; }).getSource()) orelse break :jtry_107) orelse { Inheritance.raiseNull(); break :jtry_107; }), "getWidth", .{  })) orelse break :jtry_107))) and (Inheritance.fieldPointer((self.gdObject orelse { Inheritance.raiseNull(); break :jtry_107; }), "height").* == (Inheritance.jx(Inheritance.call(((Inheritance.jx((image orelse { Inheritance.raiseNull(); break :jtry_107; }).getSource()) orelse break :jtry_107) orelse { Inheritance.raiseNull(); break :jtry_107; }), "getHeight", .{  })) orelse break :jtry_107)))) {
                            _ = (Inheritance.jx(jcall_N110666: { const jcall_N110666_jo = graphics; const jcall_N110666_ja = .{ (Inheritance.jx((image orelse { Inheritance.raiseNull(); break :jtry_107; }).getSource()) orelse break :jtry_107), x, y, (Inheritance.Declaring(Graphics, "LEFT").LEFT | Inheritance.Declaring(Graphics, "TOP").TOP) }; break :jcall_N110666 Inheritance.call((jcall_N110666_jo orelse { Inheritance.raiseNull(); break :jtry_107; }), "drawImage", jcall_N110666_ja); }) orelse break :jtry_107);
                        } else {
                            _ = (Inheritance.jx(jcall_N110339: { const jcall_N110339_jo = image; const jcall_N110339_ja = .{ graphics, (x -% (Inheritance.jx((JavaRc.rd(self.skeleton) orelse { Inheritance.raiseNull(); break :jtry_107; }).offsetX(Inheritance.fieldPointer((self.gdObject orelse { Inheritance.raiseNull(); break :jtry_107; }), "width").*)) orelse break :jtry_107)), (y -% (Inheritance.jx((JavaRc.rd(self.skeleton) orelse { Inheritance.raiseNull(); break :jtry_107; }).offsetY(Inheritance.fieldPointer((self.gdObject orelse { Inheritance.raiseNull(); break :jtry_107; }), "height").*)) orelse break :jtry_107)), (Inheritance.jx((JavaRc.rd(self.gdObject) orelse { Inheritance.raiseNull(); break :jtry_107; }).Angle()) orelse break :jtry_107), Inheritance.fieldPointer((self.gdObject orelse { Inheritance.raiseNull(); break :jtry_107; }), "width").*, Inheritance.fieldPointer((self.gdObject orelse { Inheritance.raiseNull(); break :jtry_107; }), "height").*, ((opacity << 24) | rgb) }; break :jcall_N110339 (jcall_N110339_jo orelse { Inheritance.raiseNull(); break :jtry_107; }).draw7(jcall_N110339_ja[0], jcall_N110339_ja[1], jcall_N110339_ja[2], jcall_N110339_ja[3], jcall_N110339_ja[4], jcall_N110339_ja[5], jcall_N110339_ja[6]); }) orelse break :jtry_107);
                        }
                    }
                } else if (Object.same(JavaRc.rd(self.bitmapText), JavaRc.rd((jclinit_N107699: { if (Inheritance.initialize(GDBitmapText)) break :jtry_107; break :jclinit_N107699 Inheritance.Declaring(GDBitmapText, "EMPTY").EMPTY; })))) {
                    if (self.centeredTextBox) {
                        const text: ?*TextInterface = Inheritance.upcast(?*TextInterface, (Inheritance.jx(Inheritance.cast(?*TextInterface, JavaRc.rd((Inheritance.at(self.initIndexedAnimationInterfaceArrayP, 0) orelse break :jtry_107).*))) orelse break :jtry_107));
                        const textX: i32 = (x +% @divTrunc(((Inheritance.fieldPointer((self.gdObject orelse { Inheritance.raiseNull(); break :jtry_107; }), "width").* -% (Inheritance.jx(Inheritance.call((text orelse { Inheritance.raiseNull(); break :jtry_107; }), "getWidth", .{  })) orelse break :jtry_107))), @as(i32, 2)));
                        const textY: i32 = (y -% @divTrunc((Inheritance.jx(Inheritance.call((text orelse { Inheritance.raiseNull(); break :jtry_107; }), "getFontHeight", .{  })) orelse break :jtry_107), @as(i32, 2)));
                        _ = (Inheritance.jx(Inheritance.call((JavaRc.rd((Inheritance.at(self.indexedAnimationInterfaceArrayP, Inheritance.fieldPointer((self.gdObject orelse { Inheritance.raiseNull(); break :jtry_107; }), "animation").*) orelse break :jtry_107).*) orelse { Inheritance.raiseNull(); break :jtry_107; }), "paintXY", .{ spriteGraphics, textX, textY })) orelse break :jtry_107);
                    } else if ((self.spriteRasterWidth > @as(i32, 0))) {
                        const width: i32 = Inheritance.fieldPointer((self.gdObject orelse { Inheritance.raiseNull(); break :jtry_107; }), "width").*;
                        const height: i32 = Inheritance.fieldPointer((self.gdObject orelse { Inheritance.raiseNull(); break :jtry_107; }), "height").*;
                        const left: i32 = (Inheritance.jx(Inheritance.call((spriteGraphics orelse { Inheritance.raiseNull(); break :jtry_107; }), "getClipX", .{  })) orelse break :jtry_107);
                        const top: i32 = (Inheritance.jx(Inheritance.call((spriteGraphics orelse { Inheritance.raiseNull(); break :jtry_107; }), "getClipY", .{  })) orelse break :jtry_107);
                        const clipWidth: i32 = (Inheritance.jx(Inheritance.call((spriteGraphics orelse { Inheritance.raiseNull(); break :jtry_107; }), "getClipWidth", .{  })) orelse break :jtry_107);
                        const clipHeight: i32 = (Inheritance.jx(Inheritance.call((spriteGraphics orelse { Inheritance.raiseNull(); break :jtry_107; }), "getClipHeight", .{  })) orelse break :jtry_107);
                        const saved: i32 = (Inheritance.jx((projection orelse { Inheritance.raiseNull(); break :jtry_107; }).clipViewport(spriteGraphics, x, y, width, height)) orelse break :jtry_107);
                        { // try
                            {
                            jtry_108: {
                            const transformed: bool = (Inheritance.jx(Inheritance.call((projection orelse { Inheritance.raiseNull(); break :jtry_108; }), "viewport", .{ spriteGraphics, x, y, (@as(f32, @floatFromInt(width)) / @as(f32, @floatFromInt(self.spriteRasterWidth))), (@as(f32, @floatFromInt(height)) / @as(f32, @floatFromInt(self.spriteRasterHeight))) })) orelse break :jtry_108);
                            _ = (Inheritance.jx(Inheritance.call((JavaRc.rd((Inheritance.at(self.indexedAnimationInterfaceArrayP, Inheritance.fieldPointer((self.gdObject orelse { Inheritance.raiseNull(); break :jtry_108; }), "animation").*) orelse break :jtry_108).*) orelse { Inheritance.raiseNull(); break :jtry_108; }), "paintXY", .{ spriteGraphics, (if (transformed) @as(i32, 0) else x), (if (transformed) @as(i32, 0) else y) })) orelse break :jtry_108);
                            }
                            }
                            const jsaved_108 = Inheritance.takeException();
                            {
                            _ = (Inheritance.jx((projection orelse { Inheritance.raiseNull(); break :jtry_107; }).restoreViewport(spriteGraphics, saved, left, top, clipWidth, clipHeight)) orelse break :jtry_107);
                            }
                            Inheritance.restoreException(jsaved_108);
                            if (Inheritance.thrown()) break :jtry_107;
                        }
                    } else {
                        _ = (Inheritance.jx(Inheritance.call((JavaRc.rd((Inheritance.at(self.indexedAnimationInterfaceArrayP, Inheritance.fieldPointer((self.gdObject orelse { Inheritance.raiseNull(); break :jtry_107; }), "animation").*) orelse break :jtry_107).*) orelse { Inheritance.raiseNull(); break :jtry_107; }), "paintXY", .{ spriteGraphics, x, y })) orelse break :jtry_107);
                    }
                    _ = (Inheritance.jx(Inheritance.call((JavaRc.rd(self.primitiveDrawing) orelse { Inheritance.raiseNull(); break :jtry_107; }), "paintXY", .{ graphics, x, y })) orelse break :jtry_107);
                } else if ((Inheritance.fieldPointer((self.gdObject orelse { Inheritance.raiseNull(); break :jtry_107; }), "opacity").* > @as(f32, @floatFromInt(@as(i32, 0))))) {
                    _ = (Inheritance.jx((JavaRc.rd(self.bitmapText) orelse { Inheritance.raiseNull(); break :jtry_107; }).paint(graphics, x, y)) orelse break :jtry_107);
                }
                }
                }
                const jsaved_107 = Inheritance.takeException();
                {
                if (fade) {
                    _ = (Inheritance.jx((projection orelse { Inheritance.raiseNull(); break :jtry_106; }).endOpacity(graphics, previousAlpha)) orelse break :jtry_106);
                }
                if ((((self.sliderAngle != @as(i32, 0)) or self.mirrored) or (zoom != @as(f64, 1.0)))) {
                    _ = (Inheritance.jx(Inheritance.call((projection orelse { Inheritance.raiseNull(); break :jtry_106; }), "transform", .{ graphics, 1.0 })) orelse break :jtry_106);
                }
                }
                Inheritance.restoreException(jsaved_107);
                if (Inheritance.thrown()) break :jtry_106;
                if (jgo_107 == 1) { return; }
            }
            if (!Object.same(JavaRc.rd(self.titleMenu), JavaRc.rd((jclinit_N111854: { if (Inheritance.initialize(GDTitleMenu)) break :jtry_106; break :jclinit_N111854 Inheritance.Declaring(GDTitleMenu, "EMPTY").EMPTY; })))) {
                _ = (Inheritance.jx((JavaRc.rd(self.titleMenu) orelse { Inheritance.raiseNull(); break :jtry_106; }).paint(graphics, x, y)) orelse break :jtry_106);
            }
            if (!Object.same(JavaRc.rd(self.dialog), JavaRc.rd((jclinit_N111974: { if (Inheritance.initialize(GDSettingsDialog)) break :jtry_106; break :jclinit_N111974 Inheritance.Declaring(GDSettingsDialog, "EMPTY").EMPTY; })))) {
                _ = (Inheritance.jx((JavaRc.rd(self.dialog) orelse { Inheritance.raiseNull(); break :jtry_106; }).paint(graphics, x, y)) orelse break :jtry_106);
            }
            if (!Object.same(JavaRc.rd(self.shop), JavaRc.rd((jclinit_N112094: { if (Inheritance.initialize(GDShopDialog)) break :jtry_106; break :jclinit_N112094 Inheritance.Declaring(GDShopDialog, "EMPTY").EMPTY; })))) {
                _ = (Inheritance.jx((JavaRc.rd(self.shop) orelse { Inheritance.raiseNull(); break :jtry_106; }).paint(graphics, x, y)) orelse break :jtry_106);
            }
            if (!(Inheritance.jx(Inheritance.call((JavaRc.rd(self.floatingLabel) orelse { Inheritance.raiseNull(); break :jtry_106; }), "isEmpty", .{  })) orelse break :jtry_106)) {
                _ = (Inheritance.jx(GDShopDialog.paintNotice(graphics, x, y, JavaRc.rd(self.floatingLabel))) orelse break :jtry_106);
            }
            if (!Object.same(JavaRc.rd(self.selector), JavaRc.rd((jclinit_N112334: { if (Inheritance.initialize(GDLevelSelector)) break :jtry_106; break :jclinit_N112334 Inheritance.Declaring(GDLevelSelector, "NONE").NONE; })))) {
                _ = (Inheritance.jx((JavaRc.rd(self.selector) orelse { Inheritance.raiseNull(); break :jtry_106; }).paint(graphics, x, y)) orelse break :jtry_106);
            }
            if (!Object.same(JavaRc.rd(self.minimap), JavaRc.rd((jclinit_N112454: { if (Inheritance.initialize(GDMinimap)) break :jtry_106; break :jclinit_N112454 Inheritance.Declaring(GDMinimap, "NONE").NONE; })))) {
                _ = (Inheritance.jx((JavaRc.rd(self.minimap) orelse { Inheritance.raiseNull(); break :jtry_106; }).paint(graphics, x, y)) orelse break :jtry_106);
            }
            if ((((!captured and !(Inheritance.jx(AndroidUtil.isAndroid()) orelse break :jtry_106)) and Object.same(JavaRc.rd(self.bitmapText), JavaRc.rd((jclinit_N112640: { if (Inheritance.initialize(GDBitmapText)) break :jtry_106; break :jclinit_N112640 Inheritance.Declaring(GDBitmapText, "EMPTY").EMPTY; })))) and ((Inheritance.arrayLength(self.worldImage) orelse break :jtry_106) == @as(i32, 0)))) {
                _ = (Inheritance.jx(self.paintDebug(graphics)) orelse break :jtry_106);
            }
            }
            if (Inheritance.thrown()) {
            if (Inheritance.caught(Exception)) |e| {
            _ = (Inheritance.jx(Inheritance.call((JavaRc.rd(Inheritance.fieldPointer(self, "logUtil").*) orelse { Inheritance.raiseNull(); return; }), "put", .{ JavaRc.rd(Inheritance.fieldPointer((Inheritance.fieldPointer(self, "commonStrings").* orelse { Inheritance.raiseNull(); return; }), "EXCEPTION").*), self, String.literal("paint"), e })) orelse return);
            }
            }
            if (Inheritance.thrown()) return;
        }
    }
    

    pub fn paintThreed(self: *Self, graphics: ?*Graphics) void {
        if (!self.sceneLayerVisible) {
            return;
        }
        { // try
            jtry_110: {
            const viewPosition: ?*ViewPositionBase = Inheritance.upcast(?*ViewPositionBase, (Inheritance.jx(Inheritance.call(self, "getViewPosition", .{  })) orelse break :jtry_110));
            const x: i32 = ((Inheritance.jx(Inheritance.call((viewPosition orelse { Inheritance.raiseNull(); break :jtry_110; }), "getX", .{  })) orelse break :jtry_110) -% self.viewOriginX);
            const y: i32 = ((Inheritance.jx(Inheritance.call((viewPosition orelse { Inheritance.raiseNull(); break :jtry_110; }), "getY", .{  })) orelse break :jtry_110) -% self.viewOriginY);
            const z: i32 = (Inheritance.jx(Inheritance.call((viewPosition orelse { Inheritance.raiseNull(); break :jtry_110; }), "getZ", .{  })) orelse break :jtry_110);
            _ = (Inheritance.jx(Inheritance.call((JavaRc.rd((Inheritance.at(self.indexedAnimationInterfaceArrayP, Inheritance.fieldPointer((self.gdObject orelse { Inheritance.raiseNull(); break :jtry_110; }), "animation").*) orelse break :jtry_110).*) orelse { Inheritance.raiseNull(); break :jtry_110; }), "paintThreedXYZ", .{ graphics, x, y, z })) orelse break :jtry_110);
            _ = (Inheritance.jx(Inheritance.call((JavaRc.rd(self.primitiveDrawing) orelse { Inheritance.raiseNull(); break :jtry_110; }), "paintThreedXYZ", .{ graphics, x, y, z })) orelse break :jtry_110);
            }
            if (Inheritance.thrown()) {
            if (Inheritance.caught(Exception)) |e| {
            _ = (Inheritance.jx(Inheritance.call((JavaRc.rd(Inheritance.fieldPointer(self, "logUtil").*) orelse { Inheritance.raiseNull(); return; }), "put", .{ JavaRc.rd(Inheritance.fieldPointer((Inheritance.fieldPointer(self, "commonStrings").* orelse { Inheritance.raiseNull(); return; }), "EXCEPTION").*), self, String.literal("paintThreed"), e })) orelse return);
            }
            }
            if (Inheritance.thrown()) return;
        }
    }
    

    pub fn paintPoints(self: *Self, graphics: ?*Graphics) void {
        _ = graphics;
        _ = &self;
    }
    

    pub fn paintAngle(self: *Self, angle: i16, graphics: ?*Graphics) void {
        _ = graphics;
        _ = &self;
        const adjustedAngle: i32 = @as(i32, angle); _ = adjustedAngle;
    }
    

    pub fn paintDebug(self: *Self, graphics: ?*Graphics) void {
        if (!self.sceneLayerVisible) {
            return;
        }
        _ = (Inheritance.jx(Inheritance.callSuper(&self.base, "paintDebug", .{ graphics })) orelse return);
        _ = Inheritance.call(((Inheritance.jx(Inheritance.call(self, "getCollidableInferface", .{  })) orelse return) orelse { Inheritance.raiseNull(); return; }), "paint", .{ self, graphics });
    }
    

    pub fn setBasicColor(self: *Self, basicColor: ?*BasicColor) void {
        _ = Inheritance.call((JavaRc.rd((Inheritance.at(self.initIndexedAnimationInterfaceArrayP, 0) orelse return).*) orelse { Inheritance.raiseNull(); return; }), "setBasicColorP", .{ basicColor });
    }
    

    pub fn setBackgroundBasicColor(self: *Self, basicColor: ?*BasicColor) void {
        _ = Inheritance.call((JavaRc.rd((Inheritance.at(self.initIndexedAnimationInterfaceArrayP, 0) orelse return).*) orelse { Inheritance.raiseNull(); return; }), "setBackgroundBasicColorP", .{ basicColor });
    }
    

    pub fn setText__int(self: *Self, value: i32) void {
        _ = Inheritance.call(self, "setText", .{ (Inheritance.jx(String.valueOf(value)) orelse return) });
    }
    

    // Java overloaded method with the same parameter count: Zig needs a different name
    pub fn setText__String(self: *Self, text: ?*String) void {
        const textInterface: ?*TextInterface = Inheritance.upcast(?*TextInterface, ((Inheritance.jx(Inheritance.cast(?*TextInterface, JavaRc.rd((Inheritance.at(self.initIndexedAnimationInterfaceArrayP, 0) orelse return).*))) orelse return)));
        if (Object.isNull(text)) {
            _ = (Inheritance.jx(Inheritance.call((textInterface orelse { Inheritance.raiseNull(); return; }), "setTextWithOnMeasure", .{ JavaRc.rd(Inheritance.fieldPointer((self.stringUtil orelse { Inheritance.raiseNull(); return; }), "EMPTY_STRING").*), JavaRc.rd(self.textChangeListener) })) orelse return);
        } else {
            _ = (Inheritance.jx(Inheritance.call((textInterface orelse { Inheritance.raiseNull(); return; }), "setTextWithOnMeasure", .{ text, JavaRc.rd(self.textChangeListener) })) orelse return);
        }
    }
    

    pub fn onMeasure(self: *Self) void {
        _ = &self;
        { Inheritance.throwObject((Inheritance.jx(RuntimeException.create()) orelse return)); return; }
    }
    

    pub fn Text(self: *Self) ?*String {
        const JReturn_119 = ?*String;
        if (self.textEntryActive) {
            return Inheritance.upcast(?*String, JavaRc.rd(self.textEntryValue));
        }
        const textInterface: ?*TextInterface = Inheritance.upcast(?*TextInterface, ((Inheritance.jx(Inheritance.cast(?*TextInterface, JavaRc.rd((Inheritance.at(self.initIndexedAnimationInterfaceArrayP, 0) orelse return Inheritance.none(JReturn_119)).*))) orelse return Inheritance.none(JReturn_119))));
        return Inheritance.upcast(?*String, Inheritance.call((textInterface orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_119); }), "getText", .{  }));
    }
    

    pub fn getDimensionalBehavior(self: *Self) ?*GDTwodBehavior {
        return Inheritance.upcast(?*GDTwodBehavior, JavaRc.rd(self.dimensionalBehavior));
    }
    

    pub fn setValue(self: *Self, value: i32) void {
        _ = value;
        _ = &self;
        { Inheritance.throwObject((Inheritance.jx(RuntimeException.create()) orelse return)); return; }
    }
    

    pub fn Value(self: *Self) i32 {
        _ = &self;
        const JReturn_122 = i32;
        { Inheritance.throwObject((Inheritance.jx(RuntimeException.create()) orelse return Inheritance.none(JReturn_122))); return Inheritance.none(JReturn_122); }
    }
    

    pub fn toStringAppend(self: *Self, stringBuffer: ?*StringMaker) void {
        _ = (Inheritance.jx(Inheritance.callSuper(&self.base, "toStringAppend", .{ stringBuffer })) orelse return);
        if (!Object.isNull(JavaRc.rd(self.dimensionalBehavior))) {
            _ = (Inheritance.jx(Inheritance.call(((Inheritance.jx((JavaRc.rd(self.dimensionalBehavior) orelse { Inheritance.raiseNull(); return; }).getAnimationBehavior()) orelse return) orelse { Inheritance.raiseNull(); return; }), "toString", .{ JavaRc.rd(self.gdObject), stringBuffer })) orelse return);
        }
        _ = jcall_N115302: { const jcall_N115302_jo = stringBuffer; const jcall_N115302_ja = .{ (Inheritance.jx(Object.toString(Object.of(JavaRc.rd(self.gdObject)))) orelse return) }; break :jcall_N115302 (jcall_N115302_jo orelse { Inheritance.raiseNull(); return; }).append(jcall_N115302_ja[0]); };
    }
    

    pub fn toString(self: *Self) ?*String {
        const JReturn_124 = ?*String;
        const stringBuffer: ?*StringMaker = (Inheritance.jx(StringMaker.create()) orelse return Inheritance.none(JReturn_124));
        _ = (Inheritance.jx(self.toStringAppend(stringBuffer)) orelse return Inheritance.none(JReturn_124));
        return Inheritance.upcast(?*String, Object.toString(Object.of(stringBuffer)));
    }
    pub const MoveProcessor = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.game.layer.MoveProcessor";
        base: Processor = undefined,
        jouter: ?*Self = null,
        gameLayer: ?*GDGameLayer = null,

    fn initFields(this: *Self1) void {
        _ = this;
            
    }
        

        pub fn create1(gameLayer: ?*GDGameLayer) *Self1 {
            const this = allocator.create(Self1) catch unreachable;
            this.* = .{};
            Inheritance.setDynamic(this);
            JavaRc.born(this);
            this.jinit1(gameLayer);
            return this;
        }

        pub fn jinit1(this: *Self1, gameLayer: ?*GDGameLayer) void {
            _ = &this;
        Inheritance.construct(&this.base, "create", .{});
        if (Inheritance.thrown()) return;
            this.initFields();
            JavaRc.store(&this.gameLayer, gameLayer);
            Inheritance.bindOverrides(this);
        }
        

        // throws Exception
        pub fn processt(self: *Self1, timeDelta: i64) void {
            _ = timeDelta;
            _ = (JavaRc.rd(self.gameLayer) orelse { Inheritance.raiseNull(); return; }).move();
        }
    };
    pub const MoveAndUpdateProcessor = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.game.layer.MoveAndUpdateProcessor";
        base: Processor = undefined,
        jouter: ?*Self = null,
        gameLayer: ?*GDGameLayer = null,

    fn initFields(this: *Self1) void {
        _ = this;
            
    }
        

        pub fn create1(gameLayer: ?*GDGameLayer) *Self1 {
            const this = allocator.create(Self1) catch unreachable;
            this.* = .{};
            Inheritance.setDynamic(this);
            JavaRc.born(this);
            this.jinit1(gameLayer);
            return this;
        }

        pub fn jinit1(this: *Self1, gameLayer: ?*GDGameLayer) void {
            _ = &this;
        Inheritance.construct(&this.base, "create", .{});
        if (Inheritance.thrown()) return;
            this.initFields();
            JavaRc.store(&this.gameLayer, gameLayer);
            Inheritance.bindOverrides(this);
        }
        

        // throws Exception
        pub fn processt(self: *Self1, timeDelta: i64) void {
            _ = (Inheritance.jx((JavaRc.rd(self.gameLayer) orelse { Inheritance.raiseNull(); return; }).move()) orelse return);
            _ = (JavaRc.rd(self.gameLayer) orelse { Inheritance.raiseNull(); return; }).updateGDObject(timeDelta);
        }
    };
    pub const GDTextChangeListener = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.game.layer.GDTextChangeListener";
        base: TextChangeListener = undefined,
        jouter: ?*Self = null,
        gameLayer: ?*GDGameLayer = null,

    fn initFields(this: *Self1) void {
        _ = this;
            
    }
        

        pub fn create1(gameLayer: ?*GDGameLayer) *Self1 {
            const this = allocator.create(Self1) catch unreachable;
            this.* = .{};
            Inheritance.setDynamic(this);
            JavaRc.born(this);
            this.jinit1(gameLayer);
            return this;
        }

        pub fn jinit1(this: *Self1, gameLayer: ?*GDGameLayer) void {
            _ = &this;
        Inheritance.construct(&this.base, "create", .{});
        if (Inheritance.thrown()) return;
            this.initFields();
            JavaRc.store(&this.gameLayer, gameLayer);
            Inheritance.bindOverrides(this);
        }
        

        pub fn onMeasure(self: *Self1) void {
            if (!(self.gameLayer orelse { Inheritance.raiseNull(); return; }).centeredTextBox) {
                _ = (Inheritance.jx(Inheritance.call((JavaRc.rd(self.gameLayer) orelse { Inheritance.raiseNull(); return; }), "onMeasure", .{  })) orelse return);
            }
        }
    };
};

