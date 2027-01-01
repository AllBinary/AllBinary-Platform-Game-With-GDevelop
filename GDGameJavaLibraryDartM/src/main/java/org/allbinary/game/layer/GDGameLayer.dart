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
// ignore_for_file: unused_import, unnecessary_import, unused_local_variable, unnecessary_null_comparison, unnecessary_cast, duplicate_import, unused_element, unused_field, dead_code, unnecessary_type_check
// package org.allbinary.game.layer

import 'package:allbinary/allbinary_java.dart';
import 'package:allbinary/javax/microedition/khronos/opengles/GL.dart';
import 'package:allbinary/javax/microedition/lcdui/Graphics.dart';
import 'package:allbinary/org/allbinary/AndroidUtil.dart';
import 'package:allbinary/org/allbinary/game/canvas/GDPathMotion.dart';
import 'package:allbinary/org/allbinary/game/canvas/GDTitleMenu.dart';
import 'package:allbinary/org/allbinary/game/canvas/GDUpgradePicker.dart';
import 'package:allbinary/org/allbinary/game/canvas/GDGamepadTester.dart';
import 'package:allbinary/org/allbinary/game/canvas/GDWeaponHud.dart';
import 'package:allbinary/org/allbinary/game/canvas/GDCharacterSelector.dart';
import 'package:allbinary/org/allbinary/game/canvas/GDQuestUI.dart';
import 'package:allbinary/org/allbinary/game/canvas/GDGameOverDialog.dart';
import 'package:allbinary/org/allbinary/game/canvas/GDDialogueBox.dart';
import 'package:allbinary/org/allbinary/game/canvas/GDFlashTransition.dart';
import 'package:allbinary/org/allbinary/game/canvas/GDRecolorizer.dart';
import 'package:allbinary/org/allbinary/game/canvas/GDSettingsDialog.dart';
import 'package:allbinary/org/allbinary/game/canvas/GDShopDialog.dart';
import 'package:allbinary/javax/microedition/lcdui/NullGraphics.dart';
import 'package:allbinary/org/allbinary/animation/Animation.dart';
import 'package:allbinary/org/allbinary/animation/AnimationInterfaceFactoryInterface.dart';
import 'package:allbinary/org/allbinary/animation/BasicAnimationInterfaceFactoryInterface.dart';
import 'package:allbinary/org/allbinary/animation/IndexedAnimation.dart';
import 'package:allbinary/org/allbinary/animation/IndexedAnimationBehavior.dart';
import 'package:allbinary/org/allbinary/animation/NullIndexedAnimationFactory.dart';
import 'package:allbinary/org/allbinary/animation/NullRotationAnimationFactory.dart';
import 'package:allbinary/org/allbinary/animation/RotationAnimation.dart';
import 'package:allbinary/org/allbinary/animation/text/CustomTextBoxIndexedAnimationFactory.dart';
import 'package:allbinary/org/allbinary/animation/text/TextChangeListener.dart';
import 'package:allbinary/org/allbinary/canvas/Processor.dart';
import 'package:allbinary/org/allbinary/game/combat/CombatBaseBehavior.dart';
import 'package:allbinary/org/allbinary/game/combat/damage/DamageableBaseBehavior.dart';
import 'package:allbinary/org/allbinary/game/combat/destroy/GDDestroyableSimpleBehavior.dart';
import 'package:allbinary/org/allbinary/game/layout/GDObject.dart';
import 'package:allbinary/org/allbinary/game/layout/GDVideoTimeline.dart';
import 'package:allbinary/org/allbinary/game/identification/Group.dart';
import 'package:allbinary/org/allbinary/game/multiplayer/layer/MultiPlayerGameLayer.dart';
import 'package:allbinary/org/allbinary/game/multiplayer/layer/RemoteInfo.dart';
import 'package:allbinary/org/allbinary/game/physics/velocity/VelocityProperties.dart';
import 'package:allbinary/org/allbinary/game/physics/velocity/DragVelocityBehavior.dart';
import 'package:allbinary/org/allbinary/game/physics/velocity/VelocityBehaviorBase.dart';
import 'package:allbinary/org/allbinary/graphics/Rectangle.dart';
import 'package:allbinary/org/allbinary/graphics/color/BasicColor.dart';
import 'package:allbinary/org/allbinary/image/opengles/OpenGLSurfaceChangedInterface.dart';
import 'package:allbinary/org/allbinary/logic/string/StringMaker.dart';
import 'package:allbinary/org/allbinary/logic/math/ScaleFactorFactory.dart';
import 'package:allbinary/org/allbinary/logic/string/StringUtil.dart';
import 'package:allbinary/org/allbinary/math/FrameUtil.dart';
import 'package:allbinary/org/allbinary/media/ScaleProperties.dart';
import 'package:allbinary/org/allbinary/util/BasicArrayList.dart';
import 'package:allbinary/org/allbinary/util/BasicArrayListD.dart';
import 'package:allbinary/org/allbinary/view/ViewPosition.dart';
import 'package:allbinary/org/allbinary/view/ViewPositionBase.dart';
import 'package:allbinary/org/allbinary/animation/text/TextInterface.dart';
import 'package:allbinary/org/allbinary/graphics/color/BasicColorFactory.dart';
import 'package:allbinary/org/allbinary/game/layer/ResetAnimationBehavior.dart';
import 'package:allbinary/org/allbinary/game/layer/GDTwodBehavior.dart';
import 'package:allbinary/org/allbinary/game/layer/GDBitmapText.dart';
import 'package:allbinary/org/allbinary/game/layer/GDRectanglePath.dart';
import 'package:allbinary/org/allbinary/game/layer/GDStrokeSurface.dart';
import 'package:allbinary/org/allbinary/game/layer/GDPrimitiveDrawing.dart';
import 'package:allbinary/org/allbinary/game/layer/GDAbilityBar.dart';
import 'package:allbinary/org/allbinary/game/layer/GDViewControl.dart';
import 'package:allbinary/org/allbinary/game/layer/GDMarchingField.dart';
import 'package:allbinary/org/allbinary/game/layer/GDScrollView.dart';
import 'package:allbinary/org/allbinary/game/layer/GDButtonEffect.dart';
import 'package:allbinary/org/allbinary/game/layer/GDRichText.dart';
import 'package:allbinary/org/allbinary/game/layer/GDWorldImage.dart';
import 'package:allbinary/org/allbinary/game/layer/GDParticleEmitter.dart';
import 'package:allbinary/org/allbinary/game/layer/GDSkeletalSprite.dart';
import 'package:allbinary/org/allbinary/game/layer/GDTiledScene.dart';
import 'package:allbinary/org/allbinary/game/layer/GDMutableGrid.dart';
import 'package:allbinary/org/allbinary/game/layer/GDCameraProjection.dart';
import 'package:allbinary/org/allbinary/game/layer/GDRenderView.dart';
import 'package:allbinary/org/allbinary/game/layer/GDLightMap.dart';
import 'package:allbinary/org/allbinary/game/layer/GDLevelSelector.dart';
import 'package:allbinary/org/allbinary/game/layer/GDMinimap.dart';
import 'package:allbinary/org/allbinary/game/layer/GDChatBubble.dart';
import 'package:allbinary/org/allbinary/game/layer/ScalableBaseProcessor.dart';
import 'package:allbinary/org/allbinary/game/layer/ResetRotationAnimationBehavior.dart';
import 'package:allbinary/org/allbinary/game/layer/GDThreedBehavior.dart';
import 'package:allbinary/org/allbinary/game/layer/GDAnimationBehaviorBase.dart';
import 'package:allbinary/org/allbinary/game/layer/GDIndividualAnimationBehavior.dart';
import 'package:allbinary/org/allbinary/game/layer/ScalableProcessor.dart';

class GDGameLayer extends MultiPlayerGameLayer {
    static const String HACK_ANIMATION_NAME = "ttack";
    static final List<int> NO_TILE_SURFACES = jTagJavaArray('INT', List<int>.filled(0, 0));
    static final List<GDWorldImage?> NO_WORLD_IMAGE = List<GDWorldImage?>.filled(0, null);
    static final List<AnimationInterfaceFactoryInterface?> SHARED_FRAME_FACTORY = <AnimationInterfaceFactoryInterface?>[NullRotationAnimationFactory.getFactoryInstance()];
    static final List<GDParticleEmitter?> NO_EMITTERS = List<GDParticleEmitter?>.filled(0, null);
    static const int MAX_ANDROID_SPRITE_EDGE = 2048;
    late StringUtil stringUtil;
    late FrameUtil frameUtil;
    late ScaleFactorFactory scaleFactorFactory;
    int SCALE_FACTOR = 0;
    int SCALE_FACTOR2 = 0;
    int quarterWidth = 0;
    int quarterHeight = 0;
    late CombatBaseBehavior combatBaseBehaviorP;
    late List<IndexedAnimation?> initIndexedAnimationInterfaceArrayP;
    late List<IndexedAnimation?> indexedAnimationInterfaceArrayP;
    late ResetAnimationBehavior resetAnimationBehavior;
    late VelocityProperties velocityInterface;
    int realX = 0;
    int realY = 0;
    dynamic dimensionalBehavior;
    late BasicArrayList gameLayerList;
    late BasicArrayList gameLayerDestroyedList;
    late BasicArrayList behaviorList;
    dynamic rectangleArrayOfArrays;
    late BasicArrayList linkedGDGameLayerList;
    late List<int> tileSurfaces;
    dynamic spriteMask;
    bool maskSource = false;
    int assignment = 0;
    int maskAssignment = 0;
    dynamic bitmapText;
    late GDRectanglePath rectanglePath;
    late GDStrokeSurface strokeSurface;
    late GDAbilityBar abilities;
    double score_jfield = 0.0;
    dynamic viewControl;
    late GDMarchingField field;
    late GDMarchingField fieldMask;
    int barMaximum = 0;
    double barValue_jfield = 0.0;
    late GDScrollView scrollView;
    late GDButtonEffect buttonEffect;
    dynamic styledText;
    late GDPathMotion pathOverlay;
    late List<GDParticleEmitter?> emitters;
    bool tiledImage = false;
    bool mirrored = false;
    int unitWidth = 0;
    int fullWidth = 0;
    late List<int> panelMargins;
    bool panelTiled = false;
    double textureOffsetX = 0.0;
    double textureOffsetY = 0.0;
    dynamic worldImage;
    late GDRecolorizer recolorizer;
    late GDSkeletalSprite skeleton;
    late GDTiledScene tiledScene;
    late GDMutableGrid grid;
    bool pathFrame_jfield = false;
    double pathOriginX = 0.0;
    double pathOriginY = 0.0;
    bool hasPathBox_jfield = false;
    double pathLeft = 0.0;
    double pathTop = 0.0;
    double pathRight = 0.0;
    double pathBottom = 0.0;
    int sliderAngle = 0;
    int viewOriginX = 0;
    late GDRenderView renderView;
    late GDLightMap lightMap;
    dynamic selector;
    dynamic minimap;
    late GDChatBubble chatBubble;
    int viewOriginY = 0;
    double viewZoom = 0.0;
    int spriteRasterWidth = 0;
    int spriteRasterHeight = 0;
    bool projectWidth = false;
    late GDTitleMenu titleMenu;
    late GDUpgradePicker upgradePicker;
    late List<GDGamepadTester?> gamepadTester;
    late GDWeaponHud weaponHud;
    late GDCharacterSelector characterSelector;
    late Panel questPanel;
    late GDGameOverDialog gameOverDialog;
    late GDDialogueBox dialogueBox;
    late List<GDFlashTransition?> transition;
    late GDSettingsDialog dialog;
    late GDShopDialog shop;
    late String floatingLabel;
    bool sceneLayerVisible = false;
    dynamic gdObject;
    dynamic primitiveDrawing;
    dynamic scalableProcessor;
    dynamic moveProcessor;
    dynamic processor;
    late VelocityBehaviorBase velocityBehavior;
    bool centeredTextBox = false;
    dynamic textChangeListener;
    int placementX = 0;
    int placementY = 0;
    bool hasPlacement = false;
    int timedAnimation = 0;
    bool animationPaused = false;
    int pausedFrame = 0;
    int singleFrameElapsed = 0;
    int singleFrameDuration = 0;
    bool textEntryActive = false;
    late String textEntryValue;

    // Java field initializers run after the base constructor
    void initFieldsGDGameLayer() {
    this.stringUtil = StringUtil.getInstance();
    this.frameUtil = FrameUtil.getInstance();
    this.scaleFactorFactory = ScaleFactorFactory.getInstance();
    this.SCALE_FACTOR = this.scaleFactorFactory.DEFAULT_SCALE_FACTOR;
    this.SCALE_FACTOR2 = jint(this.SCALE_FACTOR * 2);
    this.quarterWidth = (this.getHalfWidth() >> 1) - 1;
    this.quarterHeight = (this.getHalfHeight() >> 1) - 1;
    
    
    this.indexedAnimationInterfaceArrayP = NullIndexedAnimationFactory.NULL_INDEXED_ANIMATION_ARRAY;
    
    
    this.realX = 0;
    this.realY = 0;
    
    
    
    
    
    this.linkedGDGameLayerList = BasicArrayListD();
    this.tileSurfaces = GDGameLayer.NO_TILE_SURFACES;
    this.spriteMask = this;
    this.maskSource = false;
    this.assignment = 0;
    this.maskAssignment = 0;
    this.bitmapText = GDBitmapText.EMPTY;
    this.rectanglePath = GDRectanglePath.EMPTY;
    this.strokeSurface = GDStrokeSurface.EMPTY;
    this.abilities = GDAbilityBar.EMPTY;
    this.score_jfield = 0.0;
    this.viewControl = GDViewControl.EMPTY;
    this.field = GDMarchingField.EMPTY;
    this.fieldMask = GDMarchingField.EMPTY;
    this.barMaximum = 0;
    this.barValue_jfield = 0.0;
    this.scrollView = GDScrollView.EMPTY;
    this.buttonEffect = GDButtonEffect.EMPTY;
    this.styledText = GDRichText.NONE;
    this.pathOverlay = GDPathMotion.EMPTY;
    this.emitters = GDGameLayer.NO_EMITTERS;
    this.tiledImage = false;
    this.mirrored = false;
    this.unitWidth = 0;
    this.fullWidth = 0;
    this.panelMargins = jTagJavaArray('INT', List<int>.filled(0, 0));
    this.panelTiled = false;
    this.textureOffsetX = 0.0;
    this.textureOffsetY = 0.0;
    this.worldImage = GDGameLayer.NO_WORLD_IMAGE;
    this.recolorizer = GDRecolorizer.EMPTY;
    this.skeleton = GDSkeletalSprite.EMPTY;
    this.tiledScene = GDTiledScene.EMPTY;
    this.grid = GDMutableGrid.EMPTY;
    this.pathFrame_jfield = false;
    this.pathOriginX = 0.0;
    this.pathOriginY = 0.0;
    this.hasPathBox_jfield = false;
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
    this.questPanel = GDQuestUI.Panel.EMPTY;
    this.gameOverDialog = GDGameOverDialog.EMPTY;
    this.dialogueBox = GDDialogueBox.EMPTY;
    this.transition = GDFlashTransition.NONE;
    this.dialog = GDSettingsDialog.EMPTY;
    this.shop = GDShopDialog.EMPTY;
    this.floatingLabel = "";
    this.sceneLayerVisible = true;
    
    
    this.scalableProcessor = ScalableBaseProcessor.getInstance();
    this.moveProcessor = MoveProcessor(this, this);
    this.processor = this.moveProcessor;
    this.velocityBehavior = DragVelocityBehavior.instance;
    this.centeredTextBox = false;
    this.textChangeListener = GDTextChangeListener(this, this);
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
    

    void clipToSprite(dynamic source, double anchorX, double anchorY) {
        if (identical(source, this)) {
            return;
        }
        this.spriteMask = source;
        this.maskAssignment = source.assignment;
        source.maskSource = true;
        source.gdObject.maskAnchorX = anchorX;
        source.gdObject.maskAnchorY = anchorY;
    }
    

    void initPathDrawing([dynamic p0 = jnone, dynamic p1 = jnone, dynamic p2 = jnone, dynamic p3 = jnone, dynamic p4 = jnone]) {
        if (!identical(p3, jnone) && identical(p4, jnone) && p0 is bool && p1 is int && p2 is int && p3 is int) {
            this.initPathDrawing$4(p0, p1, p2, p3);
            return;
        }
        if (!identical(p4, jnone) && p0 is bool && p1 is int && p2 is int && p3 is int && p4 is bool) {
            this.initPathDrawing$5(p0, p1, p2, p3, p4);
            return;
        }
        throw JException('NoSuchMethodError', 'initPathDrawing');
    }

    void initPathDrawing$4(bool absolute, int fill, int outline, int thickness) {
        this.initPathDrawing(absolute, fill, outline, thickness, true);
    }
    

    void initPathDrawing$5(bool absolute, int fill, int outline, int thickness, bool clearBetweenFrames) {
        final GDPrimitiveDrawing drawing = GDPrimitiveDrawing();
        drawing.clearBetweenFrames = clearBetweenFrames;
        drawing.absolute = absolute;
        drawing.color(true, fill);
        drawing.color(false, outline);
        drawing.outlineSize = thickness;
        this.primitiveDrawing = drawing;
    }
    

    void initRectanglePath(double width, double height, double horizontal, double vertical, bool clockwise, String corner, String easing) {
        this.rectanglePath = GDRectanglePath.with8(this, width, height, horizontal, vertical, clockwise, corner, easing);
    }
    

    static int rectangleCoordinate(BasicArrayList owners, String property) {
        if (owners.size() == 0) {
            return 0;
        }
        final GDGameLayer owner = jJavaCast<GDGameLayer>(owners.get(0));
        return jint(JMath.round(owner.rectanglePath.value(property)));
    }
    

    void initAbilityBar(String atlas, String names, int width, int height, int x, int y, int size, int spacing, bool vertical, bool keys) {
        this.abilities = GDAbilityBar.with10(atlas, names, width, height, x, y, size, spacing, vertical, keys);
        this.gdObject.updateSize(width, height);
        this.setWidth(width);
        this.setHeight(height);
    }
    

    GDViewControl control() {
        if (identical(this.viewControl, GDViewControl.EMPTY)) {
            this.viewControl = GDViewControl();
        }
        return this.viewControl;
    }
    

    void initField(int width, int height, int cellWidth, int cellHeight) {
        this.field = GDMarchingField(width, height, cellWidth, cellHeight);
    }
    

    void initResourceBar(int maximum, double value) {
        this.barMaximum = maximum;
        this.setBarValue(value);
    }
    

    double barValue() {
        return this.barValue_jfield;
    }
    

    void setBarValue(double value) {
        this.barValue_jfield = JMath.maxDouble(0.0, JMath.minDouble(value, (this.barMaximum).toDouble()));
        final int frame = jint(JMath.round(this.barValue_jfield));
        if (this.gdObject.setAnimationByIndex(frame)) {
            this.resetAnimation();
        }
    }
    

    double score() {
        return this.score_jfield;
    }
    

    void setScore(double value) {
        this.score_jfield = value;
        this.bitmapText.setText("@" + jstr(((value == (JMath.toInt64(value)).toDouble() ? jstr(JMath.toInt64(value)) : jdstr(value)))));
    }
    

    void initScore(String asset, String metrics, int width, int height, int rgb, double value) {
        this.initBitmapText(asset, metrics, 1.0, 0, 0xffffff, "");
        this.bitmapText.colorGlyphs("0123456789-.", rgb);
        this.gdObject.updateSize(width, height);
        this.setWidth(width);
        this.setHeight(height);
        this.setScore(value);
    }
    

    void initScrollView(String asset, int width, int height, int track, int thumb) {
        this.scrollView = GDScrollView.with5(asset, width, height, track, thumb);
        this.gdObject.updateSize(width, height);
        this.setWidth(width);
        this.setHeight(height);
    }
    

    GDRichText textStyle() {
        if (identical(this.styledText, GDRichText.NONE)) {
            this.styledText = GDRichText();
        }
        return this.styledText;
    }
    

    void setTextGeometry(int width, int height) {
        this.gdObject.updateSize(width, height);
        this.setWidth(width);
        this.setHeight(height);
    }
    

    void initBitmapText(String image, String metrics, double scale, int wrap, int tint, String initial) {
        if (identical(this.bitmapText, GDBitmapText.EMPTY)) {
            this.bitmapText = GDBitmapText.with6(image, metrics, scale, wrap, tint, initial);
        }
    }
    

    void reflect(dynamic source, int x, int y, int opacity) {
        this.mirrored = true;
        final GDObject original = source.gdObject;
        this.gdObject.zOrder = jint(original.zOrder - 1);
        this.setPosition(x, y, this.gdObject.zOrder);
        this.gdObject.opacity = (JMath.maxInt(0, (255 < opacity ? 255 : opacity))).toDouble();
        this.gdObject.scaleX = original.scaleX;
        if (original.animation < this.initIndexedAnimationInterfaceArrayP.length) {
            this.gdObject.animation = original.animation;
            this.initIndexedAnimationInterfaceArrayP[original.animation]!.setFrame(source.initIndexedAnimationInterfaceArrayP[original.animation]!.getFrame());
        }
        this.gdObject.setAngle(jshort(-original.Angle_Method()), this);
        this.updateGDObject(0);
    }
    

    void configureUnits(int unitWidth, int width, int height) {
        if (this.unitWidth == 0) {
            this.unitWidth = unitWidth;
            this.fullWidth = width;
            this.gdObject.updateSize(width, height);
        }
    }
    

    void setUnits(double value) {
        if (this.unitWidth > 0) {
            this.gdObject.updateSize(JMath.toInt32(JMath.maxDouble(0.0, JMath.minDouble((this.fullWidth).toDouble(), value * (this.unitWidth).toDouble()))), this.gdObject.height);
        }
    }
    

    void configurePanel(int left, int top, int right, int bottom, bool tiled) {
        if (this.panelMargins.length == 0) {
            this.panelMargins = jTagJavaArray('INT', <int>[left, top, right, bottom]);
            this.panelTiled = tiled;
        }
    }
    

    void initGrid(String image, String atlas, int columns, int rows, int size, String cells, String solid) {
        this.worldImage = <GDWorldImage?>[GDWorldImage.with1_1(image)];
        this.grid = GDMutableGrid.with7(this, atlas, columns, rows, size, cells, solid);
    }
    

    void initTiledScene(String image, String map, String mode, int index, double fps, double speed) {
        this.worldImage = <GDWorldImage?>[GDWorldImage.with1_1(image)];
        this.tiledScene = GDTiledScene.with5(map, mode, index, fps, speed);
    }
    

    void pathBox(int x1, int y1, int x2, int y2) {
        final double sx = (this.gdObject.scaleX).abs();
        final double sy = (this.gdObject.scaleY).abs();
        this.pathLeft = (((x1 < x2 ? x1 : x2)).toDouble() - this.pathOriginX) * sx;
        this.pathTop = (((y1 < y2 ? y1 : y2)).toDouble() - this.pathOriginY) * sy;
        this.pathRight = (((x1 > x2 ? x1 : x2)).toDouble() - this.pathOriginX) * sx;
        this.pathBottom = (((y1 > y2 ? y1 : y2)).toDouble() - this.pathOriginY) * sy;
        this.hasPathBox_jfield = true;
    }
    

    bool hasPathBox() {
        return this.hasPathBox_jfield && this.gdObject.Angle_Method() == 0;
    }
    

    bool pathContact(GDGameLayer other) {
        return (this.getXP()).toDouble() + this.pathRight >= (other.getXP()).toDouble() + other.pathLeft && (other.getXP()).toDouble() + other.pathRight >= (this.getXP()).toDouble() + this.pathLeft && (this.getYP()).toDouble() + this.pathBottom >= (other.getYP()).toDouble() + other.pathTop && (other.getYP()).toDouble() + other.pathBottom >= (this.getYP()).toDouble() + this.pathTop;
    }
    

    bool hasPathOrigin() {
        return this.pathFrame_jfield && (this.pathOriginX != 0.0 || this.pathOriginY != 0.0);
    }
    

    int spriteOriginX() {
        return jint(JMath.round(this.pathOriginX * (this.gdObject.scaleX).abs()));
    }
    

    int spriteOriginY() {
        return jint(JMath.round(this.pathOriginY * (this.gdObject.scaleY).abs()));
    }
    

    bool pathContains(int x, int y) {
        final double sx = (this.gdObject.scaleX).abs();
        final double sy = (this.gdObject.scaleY).abs();
        final double dx = (jint(x - (this.getXP() as int))).toDouble() + this.pathOriginX * sx;
        final double dy = (jint(y - (this.getYP() as int))).toDouble() + this.pathOriginY * sy;
        return dx >= 0.0 && dx < (this.gdObject.width).toDouble() * sx && dy >= 0.0 && dy < (this.gdObject.height).toDouble() * sy;
    }
    

    void pathFrame(List<GDWorldImage?> frame, double originX, double originY) {
        this.hasPathBox_jfield = false;
        this.worldImage = frame;
        this.pathFrame_jfield = true;
        this.pathOriginX = originX;
        this.pathOriginY = originY;
    }
    

    void setSliderAngle(int angle) {
        this.sliderAngle = (GDCameraProjection.getInstance().supportsSliderRotation() ? angle : 0);
    }
    

    int sliderCoordinate(int x, int y, bool horizontal) {
        if (this.sliderAngle == 0) {
            return (horizontal ? x : y);
        }
        final double centerX = (jint((this.getXP() + (this.getX2() as int)))).toDouble() * 0.5;
        final double centerY = (jint((this.getYP() + (this.getY2() as int)))).toDouble() * 0.5;
        final double angle = JMath.toRadians((this.sliderAngle).toDouble());
        final double dx = (x).toDouble() - centerX;
        final double dy = (y).toDouble() - centerY;
        return jint(JMath.round((horizontal ? centerX + dx * JMath.cos(angle) + dy * JMath.sin(angle) : centerY - dx * JMath.sin(angle) + dy * JMath.cos(angle))));
    }
    

    void initSelector(String resource, int total, int unlocked, bool showStars, List<int> positions) {
        if (identical(this.selector, GDLevelSelector.NONE)) {
            this.selector = GDLevelSelector.with5(resource, total, unlocked, showStars, positions);
        }
    }
    

    void beginMap(bool follow, bool round, bool rotate, double padding, double range, double speed, double left, double top, double areaWidth, double areaHeight, int shiftX, int shiftY, int elapsed) {
        if (identical(this.minimap, GDMinimap.NONE)) {
            this.minimap = GDMinimap();
        }
        this.minimap.begin(this, follow, round, rotate, padding, range, speed, left, top, areaWidth, areaHeight, shiftX, shiftY, elapsed);
    }
    

    void configureCharacterSelector(List<String?> labels, List<int> bounds, List<List<String?>?> animations) {
        this.gdObject.updateSize(bounds[0], bounds[1]);
        this.updateSize();
        this.characterSelector = GDCharacterSelector(labels, bounds, animations);
    }
    

    void configureWeaponHud(int width, int height, bool hotkeys) {
        this.gdObject.width = width;
        this.gdObject.height = height;
        this.weaponHud = GDWeaponHud(width, height, hotkeys);
    }
    

    void configureUpgradePicker(String title, String subtitle, String rerollText, int rerolls, int spacing, bool pause, bool darken, bool escape) {
        this.upgradePicker = GDUpgradePicker(title, subtitle, rerollText, rerolls, spacing, pause, darken, escape);
    }
    

    void configureCenteredText(int width, int height) {
        this.centeredTextBox = true;
        this.gdObject.width = width;
        this.gdObject.height = height;
        this.updateSize();
    }
    

    int hitTop() {
        return jint(this.getYP() - (((this.centeredTextBox ? this.gdObject.height ~/ 2 : 0)) as int));
    }
    

    int hitBottom() {
        return jint(this.getY2() - (((this.centeredTextBox ? this.gdObject.height ~/ 2 : 0)) as int));
    }
    

    void configureTextBackdrop(String resource) {
        GDCameraProjection.getInstance().textBackdrop(this, resource);
    }
    

    GDGameLayer(dynamic primitiveDrawing, BasicArrayList gameLayerList, BasicArrayList gameLayerDestroyedList, BasicArrayList behaviorList, VelocityProperties velocityInterface, RemoteInfo remoteInfo, List<Group?> groupInterface, dynamic gdName, List<AnimationInterfaceFactoryInterface?> animationInterfaceFactoryInterfaceArray, List<BasicAnimationInterfaceFactoryInterface?> proceduralAnimationInterfaceFactoryInterfaceArray, Rectangle layerInfo, List<List<Rectangle?>?> rectangleArrayOfArrays, ViewPosition viewPosition, dynamic gdObject, dynamic animationBehavior, bool rotationAdjustment) : super(remoteInfo, groupInterface, gdName, layerInfo, viewPosition) {
        this.initFieldsGDGameLayer();
        
        this.primitiveDrawing = primitiveDrawing;
        this.gameLayerList = gameLayerList;
        this.gameLayerDestroyedList = gameLayerDestroyedList;
        this.behaviorList = behaviorList;
        this.gdObject = gdObject;
        this.animationPaused = false;
        this.projectWidth = false;
        this.velocityInterface = velocityInterface;
        this.initPositionXYZ(this.gdObject.xP, this.gdObject.yP, this.gdObject.zOrder);
        this.initPosition();
        this.worldImage = gdObject.sharedFrame;
        final List<AnimationInterfaceFactoryInterface?> factories = (this.worldImage.length == 0 ? animationInterfaceFactoryInterfaceArray : GDGameLayer.SHARED_FRAME_FACTORY);
        final int size = factories.length;
        final GDCameraProjection spriteProjection = GDCameraProjection.getInstance();
        final int rasterLimit = (AndroidUtil.isAndroid() ? GDGameLayer.MAX_ANDROID_SPRITE_EDGE : Integer.MAX_VALUE);
        final int targetWidth = this.gdObject.Width(NullGraphics.NULL_GRAPHICS);
        final int targetHeight = this.gdObject.Height(NullGraphics.NULL_GRAPHICS);
        final int longestSide = (targetWidth > targetHeight ? targetWidth : targetHeight);
        if (longestSide > rasterLimit && targetWidth > 0 && targetHeight > 0) {
            this.spriteRasterWidth = JMath.maxInt(1, jint((targetWidth * rasterLimit ~/ longestSide)));
            this.spriteRasterHeight = JMath.maxInt(1, jint((targetHeight * rasterLimit ~/ longestSide)));
        } else {
            this.spriteRasterWidth = 0;
            this.spriteRasterHeight = 0;
        }
        for (int index = 0; index < size; index++) {
            final String animationName = this.gdObject.getAnimationFromIndex(index);
            final ScaleProperties scaleProperties = ScaleProperties();
            scaleProperties.scaleX = jfloat(this.gdObject.initScaleX * this.gdObject.customScale);
            scaleProperties.scaleY = jfloat(this.gdObject.initScaleY * this.gdObject.customScale);
            scaleProperties.scaleWidth = (this.spriteRasterWidth > 0 ? this.spriteRasterWidth : targetWidth);
            scaleProperties.scaleHeight = (this.spriteRasterHeight > 0 ? this.spriteRasterHeight : targetHeight);
            if (this.spriteRasterWidth == 0 && animationName != StringUtil.getInstance().EMPTY_STRING && JString.indexOf(animationName, GDGameLayer.HACK_ANIMATION_NAME) >= 0) {
                scaleProperties.shouldScale = true;
            }
            if (!(((factories[index] as dynamic) is CustomTextBoxIndexedAnimationFactory))) {
                factories[index]!.setInitialScale(scaleProperties);
            }
        }
        this.initIndexedAnimationInterfaceArrayP = animationBehavior.init(this.gdObject, factories);
        for (IndexedAnimation animation in jiterate<IndexedAnimation>(this.initIndexedAnimationInterfaceArrayP)) {
            spriteProjection.prepareSprite(animation);
        }
        this.setIndexedAnimationInterfaceArray(this.initIndexedAnimationInterfaceArrayP);
        if (this.initIndexedAnimationInterfaceArrayP[0]!.getSize() >= 90 && rotationAdjustment) {
            this.resetAnimationBehavior = ResetRotationAnimationBehavior.getInstance();
        } else {
            this.resetAnimationBehavior = ResetAnimationBehavior.getInstance();
        }
        animationBehavior.add(this);
        late GDTwodBehavior dimensionalBehavior;
        if (this.initIndexedAnimationInterfaceArrayP.length > 0 && this.initIndexedAnimationInterfaceArrayP[0]!.isThreed()) {
            dimensionalBehavior = GDThreedBehavior(animationBehavior, (this.initIndexedAnimationInterfaceArrayP as List<RotationAnimation?>));
        } else {
            dimensionalBehavior = GDTwodBehavior(animationBehavior);
        }
        this.dimensionalBehavior = dimensionalBehavior;
        this.combatBaseBehaviorP = CombatBaseBehavior(DamageableBaseBehavior.getInstance(), GDDestroyableSimpleBehavior(this));
        this.dimensionalBehavior.reset(this, gdObject);
        this.rectangleArrayOfArrays = rectangleArrayOfArrays;
    }
    

    bool hasCollisionMask() {
        if (this.rectangleArrayOfArrays != null && this.rectangleArrayOfArrays.length > 0 && this.rectangleArrayOfArrays[0]!.length > 0) {
            return true;
        } else {
            return false;
        }
    }
    

    void setGDObject(GDObject gdObject) {
        this.assignment = jint(this.assignment + 1);
        this.gamepadTester = GDGamepadTester.NONE;
        this.strokeSurface = GDStrokeSurface.EMPTY;
        if (!identical(this.skeleton, GDSkeletalSprite.EMPTY)) {
            this.skeleton = GDSkeletalSprite.EMPTY;
            this.worldImage = GDGameLayer.NO_WORLD_IMAGE;
        }
        this.spriteMask = this;
        this.maskSource = false;
        final int size = this.initIndexedAnimationInterfaceArrayP.length;
        for (int index = 0; index < size; index++) {
            this.resetFrameTime((this.initIndexedAnimationInterfaceArrayP[index] as dynamic));
            this.initIndexedAnimationInterfaceArrayP[index]!.setFrame(this.frameUtil.getFrameForAngle(0, 1));
        }
        gdObject.angleP = this.gdObject.angleP;
        this.dimensionalBehavior.getAnimationBehavior().setAnimationArray(this.initIndexedAnimationInterfaceArrayP);
        this.setIndexedAnimationInterfaceArray(this.initIndexedAnimationInterfaceArrayP);
        this.dimensionalBehavior.reset(this, gdObject);
        this.gdObject = gdObject;
        this.animationPaused = false;
        this.projectWidth = false;
        this.recolorizer = GDRecolorizer.EMPTY;
        this.mirrored = false;
        this.emitters = GDGameLayer.NO_EMITTERS;
        this.initPositionXYZ(this.gdObject.xP, this.gdObject.yP, this.gdObject.zOrder);
        this.initPosition();
        this.setDestroyed(false);
    }
    

    @override
    void set(dynamic gl) {
        final int size = this.initIndexedAnimationInterfaceArrayP.length;
        late OpenGLSurfaceChangedInterface openGLSurfaceChangedInterface;
        for (int index = 0; index < size; index++) {
            openGLSurfaceChangedInterface = ((this.initIndexedAnimationInterfaceArrayP[index] as dynamic) as OpenGLSurfaceChangedInterface);
            openGLSurfaceChangedInterface.set(gl);
        }
    }
    

    VelocityProperties getVelocityProperties() {
        return this.velocityInterface;
    }
    

    void setRotation(int angleAdjustment) {
        this.dimensionalBehavior.getAnimationBehavior().setRotation(this, angleAdjustment);
    }
    

    List<IndexedAnimation?> getInitIndexedAnimationInterfaceArray() {
        return this.initIndexedAnimationInterfaceArrayP;
    }
    

    void setIndexedAnimationInterfaceArray(List<IndexedAnimation?> animationInterface) {
        this.indexedAnimationInterfaceArrayP = animationInterface;
    }
    

    List<IndexedAnimation?> getIndexedAnimationInterfaceArray() {
        return this.indexedAnimationInterfaceArrayP;
    }
    

    IndexedAnimation getIndexedAnimationInterface() {
        return (this.indexedAnimationInterfaceArrayP[this.gdObject.animation] as dynamic);
    }
    

    CombatBaseBehavior getCombatBaseBehavior() {
        return this.combatBaseBehaviorP;
    }
    

    @override
    void damage(int damage, int damageType) {
        this.combatBaseBehaviorP.getDamageableBaseBehavior().damage(damage, damageType);
    }
    

    @override
    int getDamage(int damageType) {
        return this.combatBaseBehaviorP.getDamageableBaseBehavior().getDamage(damageType);
    }
    

    @override
    bool isDestroyed() {
        return this.combatBaseBehaviorP.getDestroyableBaseBehavior().isDestroyed();
    }
    

    void setDestroyed(bool destroyed) {
        this.gameLayerList.remove(this);
        this.gameLayerDestroyedList.add(this);
        this.combatBaseBehaviorP.getDestroyableBaseBehavior().setDestroyed(destroyed);
    }
    

    @override
    void move() {
        final int velocityX = this.velocityInterface.getVelocityXBasicDecimalP().getUnscaled();
        final int velocityY = this.velocityInterface.getVelocityYBasicDecimalP().getUnscaled();
        this.realX = this.realX + velocityX;
        this.realY = this.realY + velocityY;
        final int scaleFactorValue = this.scaleFactorFactory.DEFAULT_SCALE_VALUE;
        final int x = jint((this.realX ~/ scaleFactorValue));
        final int y = jint((this.realY ~/ scaleFactorValue));
        super.setPosition(x, y, this.z);
    }
    

    int isMovingX() {
        return jint((this.velocityInterface.getVelocityXBasicDecimalP().getScaled() ~/ this.SCALE_FACTOR));
    }
    

    int isMovingY() {
        return jint((this.velocityInterface.getVelocityYBasicDecimalP().getScaled() ~/ this.SCALE_FACTOR));
    }
    

    @override
    void setPosition(int x, int y, int z) {
        super.setPosition(x, y, z);
        final int scaleFactorValue = ScaleFactorFactory.getInstance().DEFAULT_SCALE_VALUE;
        this.realX = jint(x * scaleFactorValue);
        this.realY = jint(y * scaleFactorValue);
    }
    

    void AddForceUsingPolarCoordinates(double angle, double length, double clearing) {
        this.AddForceUsingPolarCoordinates_2(jfloat(angle), jfloat(length), jfloat(clearing));
    }
    

    void AddForceUsingPolarCoordinates_2(double angle, double length, double clearing) {
        int adjustedAngle = jshort(JMath.toInt32(angle));
        while (adjustedAngle > 359) {
            adjustedAngle = jshort(adjustedAngle - 360);
        }
        while (adjustedAngle < 0) {
            adjustedAngle = jshort(adjustedAngle + 360);
        }
        this.gdObject.forceAngle = adjustedAngle;
        this.velocityInterface.setVelocityi(JMath.toInt64(length) * this.SCALE_FACTOR2, adjustedAngle, 0);
        if (clearing == 1.0) {
            if (identical(this.processor, this.moveProcessor)) {
                this.processor = MoveAndUpdateProcessor(this, this);
            }
        }
    }
    

    int linearVelocityAngle() {
        final int vx = this.getVelocityProperties().getVelocityXBasicDecimalP().getUnscaled();
        final int vy = this.getVelocityProperties().getVelocityYBasicDecimalP().getUnscaled();
        return jint(JMath.round(JMath.toDegrees(JMath.atan2((vy).toDouble(), (vx).toDouble()))));
    }
    

    void StopForce() {
        this.velocityInterface.setVelocityi(0, 0, 0);
    }
    

    void AddForce([dynamic p0 = jnone, dynamic p1 = jnone]) {
        if (!identical(p1, jnone) && p0 is double && p1 is double) {
            this.AddForce$2$D_D(p0, p1);
            return;
        }
        if (!identical(p1, jnone) && p0 is int && p1 is int) {
            this.AddForce$2$I_I(p0, p1);
            return;
        }
        throw JException('NoSuchMethodError', 'AddForce');
    }

    void AddForce$2$D_D(double x, double y) {
        this.AddForce(jint(JMath.round(x)), jint(JMath.round(y)));
    }
    

    void AddForce$2$I_I(int x, int y) {
        this.velocityInterface.getVelocityXBasicDecimalP().setint(jint(x * this.SCALE_FACTOR2));
        this.velocityInterface.getVelocityYBasicDecimalP().setint(jint(y * this.SCALE_FACTOR2));
    }
    

    void rememberPlacement() {
        this.placementX = this.gdObject.xP;
        this.placementY = this.gdObject.yP;
        this.hasPlacement = true;
    }
    

    void restorePlacement() {
        if (!identical(this.titleMenu, GDTitleMenu.EMPTY)) {
            this.titleMenu.reset(this);
        }
        if (!identical(this.upgradePicker, GDUpgradePicker.EMPTY)) {
            this.upgradePicker.reset();
        }
        if (!identical(this.characterSelector, GDCharacterSelector.EMPTY)) {
            this.characterSelector.reset();
        }
        if (!identical(this.gameOverDialog, GDGameOverDialog.EMPTY)) {
            this.gameOverDialog.reset();
        }
        if (!identical(this.dialogueBox, GDDialogueBox.EMPTY)) {
            this.dialogueBox.reset();
        }
        this.transition = GDFlashTransition.NONE;
        this.textEntryActive = false;
        this.textEntryValue = "";
        if (!identical(this.dialog, GDSettingsDialog.EMPTY)) {
            this.dialog.reset(this);
        }
        if (!identical(this.shop, GDShopDialog.EMPTY)) {
            this.shop.reset(this);
        }
        this.floatingLabel = "";
        if (this.hasPlacement) {
            this.gdObject.setX(this.placementX);
            this.gdObject.setY(this.placementY);
            this.updatePosition();
        }
    }
    

    void updatePosition() {
        this.setPosition(this.gdObject.xP, this.gdObject.yP, this.gdObject.zOrder);
    }
    

    void updateSize() {
        this.setWidth(this.gdObject.width);
        this.setHeight(this.gdObject.height);
    }
    

    void process(int timeDelta) {
        this.processor.processt(timeDelta);
    }
    

    void updateGDObject(int timeDelta) {
        this.gdObject.setX(this.x);
        this.gdObject.setY(this.y);
        this.updateRotation(timeDelta);
        int opacity = JMath.toInt32(this.gdObject.opacity);
        if (opacity < 0) {
            opacity = 0;
        }
        final int size = this.initIndexedAnimationInterfaceArrayP.length;
        for (int index = 0; index < size; index++) {
            this.initIndexedAnimationInterfaceArrayP[index]!.setAlpha(opacity);
            this.scalableProcessor.process(this, (this.initIndexedAnimationInterfaceArrayP[index] as dynamic));
            if (!identical(this.gdObject.basicColor, BasicColorFactory.getInstance().NULL_COLOR)) {
                this.initIndexedAnimationInterfaceArrayP[index]!.changeBasicColor(this.gdObject.basicColor);
            }
        }
    }
    

    bool hasAnimationEnded() {
        final IndexedAnimation current = this.initIndexedAnimationInterfaceArrayP[this.gdObject.animation]!;
        return GDIndividualAnimationBehavior.hasAnimationEnded(current);
    }
    

    void resetFrameTime(IndexedAnimation animation) {
        if ((animation.getAnimationBehavior() is IndexedAnimationBehavior)) {
            final IndexedAnimationBehavior behavior = jJavaCast<IndexedAnimationBehavior>(animation.getAnimationBehavior());
            behavior.elapsedTime = 0;
        }
    }
    

    void pauseAnimation() {
        this.pausedFrame = this.getIndexedAnimationInterface().getFrame();
        this.animationPaused = true;
    }
    

    void changeFrame(int frame) {
        this.getIndexedAnimationInterface().setFrame(frame);
        this.pausedFrame = frame;
    }
    

    void advanceSingleFrame(int delta, int duration) {
        if (this.timedAnimation != this.gdObject.animation) {
            this.timedAnimation = this.gdObject.animation;
            this.singleFrameElapsed = 0;
        }
        this.singleFrameDuration = duration;
        if (!this.animationPaused && duration >= 0 && this.singleFrameElapsed < duration) {
            this.singleFrameElapsed += (JMath.round((delta).toDouble() * (this.gdObject.timeScale).abs()) as int);
        }
    }
    

    bool singleFrameEnded() {
        if (this.timedAnimation != this.gdObject.animation) {
            return false;
        }
        return this.singleFrameDuration >= 0 && this.singleFrameElapsed >= this.singleFrameDuration;
    }
    

    void resetAnimation() {
        this.pausedFrame = 0;
        this.timedAnimation = -1;
        this.resetFrameTime((this.initIndexedAnimationInterfaceArrayP[this.gdObject.animation] as dynamic));
        this.resetAnimationBehavior.resetAnimation(this.indexedAnimationInterfaceArrayP, this.gdObject.animation);
    }
    

    void animate(int timeDelta) {
        this.velocityBehavior.reduce(this.velocityInterface, 30, 100);
        if (!identical(this.gdObject.video, GDVideoTimeline.EMPTY)) {
            final GDVideoTimeline clip = this.gdObject.video;
            clip.advance(timeDelta);
            this.gdObject.animation = clip.strip();
            this.changeFrame(clip.offset());
        } else if (this.animationPaused) {
            final IndexedAnimation current = this.getIndexedAnimationInterface();
            if (current.getFrame() != this.pausedFrame && this.pausedFrame >= 0 && this.pausedFrame < current.getSize()) {
                current.setFrame(this.pausedFrame);
            }
        } else {
            this.dimensionalBehavior.getAnimationBehavior().animate(this.gdObject, this.initIndexedAnimationInterfaceArrayP, timeDelta);
        }
        this.primitiveDrawing.nextFrame();
    }
    

    void updateRotation(int timeDelta) {
        this.dimensionalBehavior.updateRotation(this, timeDelta);
    }
    

    void setScaleWidth(double value) {
        this.gdObject.scaleX = value;
        this.projectWidth = GDCameraProjection.getInstance().supportsWidthScale() && identical(this.scalableProcessor, ScalableBaseProcessor.getInstance());
        if (!this.projectWidth) {
            this.setScalable();
            this.updateGDObject(0);
        }
        this.updateSize();
    }
    

    void setScalable() {
        this.projectWidth = false;
        if (identical(this.scalableProcessor, ScalableBaseProcessor.getInstance())) {
            final int size = this.initIndexedAnimationInterfaceArrayP.length;
            for (int index = 0; index < size; index++) {
                this.initIndexedAnimationInterfaceArrayP[index]!.setMaxScale(5.0, 5.0);
            }
        }
        this.scalableProcessor = ScalableProcessor.getInstance();
    }
    

    bool isDestination(GDGameLayer gdGameLayer) {
        throw JException('RuntimeException', '');
    }
    

    int AnimationFrameCount() {
        return this.getIndexedAnimationInterface().getSize();
    }
    

    @override
    void paint([dynamic graphics = jnone]) {
        this.paintView(graphics, this.viewOriginX, this.viewOriginY, false);
    }
    

    void paintView(dynamic graphics, int originX, int originY, bool captured) {
        if (this.maskSource) {
            return;
        }
        final GDGameLayer source = this.spriteMask;
        if (identical(source, this) || !source.maskSource || source.assignment != this.maskAssignment) {
            this.paintContents(graphics, originX, originY, captured);
            return;
        }
        final GDObject mask = source.gdObject;
        final int width = jsaturate(JMath.round(jfloat(jfloat((mask.width).toDouble()) * (mask.scaleX).abs())));
        final int height = jsaturate(JMath.round(jfloat(jfloat((mask.height).toDouble()) * (mask.scaleY).abs())));
        if (width <= 0 || height <= 0) {
            return;
        }
        final int x = jint(source.getXP() - (((captured ? originX : source.viewOriginX)) as int) - jint(JMath.round((width).toDouble() * mask.maskAnchorX)));
        final int y = jint(source.getYP() - (((captured ? originY : source.viewOriginY)) as int) - jint(JMath.round((height).toDouble() * mask.maskAnchorY)));
        final int clipX = graphics.getClipX();
        final int clipY = graphics.getClipY();
        final int clipWidth = graphics.getClipWidth();
        final int clipHeight = graphics.getClipHeight();
        final GDCameraProjection projection = GDCameraProjection.getInstance();
        final int saved = projection.clipViewport(graphics, x, y, width, height);
        try {
            this.paintContents(graphics, originX, originY, captured);
        } finally {
            projection.restoreViewport(graphics, saved, clipX, clipY, clipWidth, clipHeight);
        }
    }
    

    void paintContents(dynamic graphics, int originX, int originY, bool captured) {
        if (!this.sceneLayerVisible) {
            return;
        }
        if (this.transition.length != 0) {
            this.transition[0]!.paint(graphics);
            return;
        }
        if (!identical(this.lightMap, GDLightMap.NONE)) {
            this.lightMap.paint(graphics);
            return;
        }
        if (!identical(this.chatBubble, GDChatBubble.NONE)) {
            this.chatBubble.paint(graphics, this);
            return;
        }
        try {
            super.paintFirst(graphics);
            final dynamic viewPosition = this.getViewPosition();
            final int x = jint(viewPosition.getX() - originX);
            final int y = jint(viewPosition.getY() - originY);
            if (!identical(this.strokeSurface, GDStrokeSurface.EMPTY)) {
                this.strokeSurface.paint(graphics, x, y);
                return;
            }
            if (!captured && !identical(this.renderView, GDRenderView.EMPTY) && this.renderView.paint(graphics, x, y, this.gdObject.width, this.gdObject.height)) {
                return;
            }
            final double zoom = (captured ? 1.0 : this.viewZoom);
            final GDCameraProjection projection = GDCameraProjection.getInstance();
            final double widthScale = (this.projectWidth ? (this.gdObject.scaleX).abs() : 1.0);
            if (widthScale == 0.0) {
                return;
            }
            final Graphics spriteGraphics = (widthScale == 1.0 ? graphics : projection.scaleWidth(graphics, widthScale, x));
            if (this.mirrored) {
                projection.reflect(graphics, zoom, y, this.gdObject.height);
            } else if (zoom != 1.0) {
                projection.transform(graphics, zoom);
            }
            if (this.sliderAngle != 0) {
                projection.rotateSlider(graphics, zoom, this.sliderAngle, jint(x + jint((this.getX2() - (this.getXP() as int))) ~/ 2), jint(y + jint((this.getY2() - (this.getYP() as int))) ~/ 2));
            }
            final GDRecolorizer palette = this.recolorizer;
            final bool fade = this.gdObject.opacity < 255.0 && ((identical(palette, GDRecolorizer.EMPTY) ? this.worldImage.length == 0 : this.tiledImage || this.panelMargins.length > 0));
            final double previousAlpha = (fade ? projection.beginOpacity(graphics, JMath.maxDouble(0.0, jfloat(this.gdObject.opacity / 255.0))) : 1.0);
            try {
                if (!identical(this.field, GDMarchingField.EMPTY)) {
                    this.field.paintFill(graphics);
                }
                if (!identical(this.fieldMask, GDMarchingField.EMPTY) && this.worldImage.length > 0) {
                    this.fieldMask.paint(spriteGraphics, (this.worldImage[0] as dynamic), x, y);
                    return;
                }
                if (this.emitters.length != 0) {
                    this.emitters[0]!.paint(graphics, x, y);
                    return;
                }
                if (!identical(this.pathOverlay, GDPathMotion.EMPTY)) {
                    this.pathOverlay.paint(this, graphics, x, y);
                }
                if (!identical(this.viewControl, GDViewControl.EMPTY)) {
                    this.viewControl.paint(graphics, x, y);
                    return;
                }
                if (!identical(this.dialogueBox, GDDialogueBox.EMPTY)) {
                    this.dialogueBox.paint(graphics, x, y, this.gdObject.width, this.gdObject.height);
                    return;
                }
                if (!identical(this.gameOverDialog, GDGameOverDialog.EMPTY)) {
                    this.gameOverDialog.paint(graphics, x, y, this.gdObject.width, this.gdObject.height);
                    return;
                }
                if (!jsame(this.questPanel, GDQuestUI.Panel.EMPTY)) {
                    this.questPanel.paint(graphics, x, y);
                    return;
                }
                if (!identical(this.characterSelector, GDCharacterSelector.EMPTY)) {
                    this.characterSelector.paint(graphics, x, y);
                    return;
                }
                if (!identical(this.weaponHud, GDWeaponHud.EMPTY)) {
                    this.weaponHud.paint(graphics, x, y, JSystem.currentTimeMillis());
                    return;
                }
                if (this.gamepadTester.length > 0) {
                    this.gamepadTester[0]!.paint(graphics, this, x, y);
                    return;
                }
                if (!identical(this.upgradePicker, GDUpgradePicker.EMPTY)) {
                    this.upgradePicker.paint(graphics, x, y, this.gdObject.width, this.gdObject.height);
                    return;
                }
                if (!identical(this.abilities, GDAbilityBar.EMPTY)) {
                    this.abilities.paint(graphics, x, y);
                    return;
                }
                if (!identical(this.buttonEffect, GDButtonEffect.EMPTY) && this.buttonEffect.paint(graphics, x, y)) {
                    return;
                }
                if (!identical(this.scrollView, GDScrollView.EMPTY)) {
                    this.scrollView.paint(graphics, x, y);
                    return;
                }
                if (!identical(this.styledText, GDRichText.NONE) && this.styledText.paint(graphics, this, x, y)) {
                    this.primitiveDrawing.paintXY(graphics, x, y);
                } else if (this.worldImage.length > 0 || !identical(palette, GDRecolorizer.EMPTY)) {
                    final GDWorldImage image = (identical(palette, GDRecolorizer.EMPTY) ? (this.worldImage[0] as dynamic) : palette.frame(this.gdObject.animation, this.getIndexedAnimationInterface().getFrame()));
                    if (this.pathFrame_jfield) {
                        final double sx = (this.gdObject.scaleX).abs();
                        final double sy = (this.gdObject.scaleY).abs();
                        image.draw(graphics, jint(x - jint(JMath.round(this.pathOriginX * sx))), jint(y - jint(JMath.round(this.pathOriginY * sy))), this.gdObject.Angle_Method(), jsaturate(JMath.round(jfloat(jfloat((this.gdObject.width).toDouble()) * sx))), jsaturate(JMath.round(jfloat(jfloat((this.gdObject.height).toDouble()) * sy))));
                    } else if (this.panelMargins.length > 0) {
                        image.panel(graphics, x, y, this.gdObject.width, this.gdObject.height, this.panelMargins, this.panelTiled);
                    } else if (this.tiledImage) {
                        image.tile(graphics, x, y, this.gdObject.width, this.gdObject.height, JMath.toInt32(JMath.floor(this.textureOffsetX)), JMath.toInt32(JMath.floor(this.textureOffsetY)), JMath.toInt32(this.gdObject.opacity));
                    } else {
                        final int rgb = (identical(this.gdObject.basicColor, BasicColorFactory.getInstance().NULL_COLOR) ? 0xffffff : this.gdObject.basicColor.intValue() & 0xffffff);
                        final int opacity = JMath.maxInt(0, JMath.minInt(255, JMath.toInt32(this.gdObject.opacity)));
                        if (identical(this.worldImage, this.gdObject.sharedFrame) && this.worldImage.length > 0 && identical(palette, GDRecolorizer.EMPTY) && rgb == 0xffffff && opacity == 255 && this.gdObject.Angle_Method() == 0 && this.gdObject.width == image.getSource().getWidth() && this.gdObject.height == image.getSource().getHeight()) {
                            graphics.drawImage(image.getSource(), x, y, Graphics.LEFT | Graphics.TOP);
                        } else {
                            image.draw(graphics, jint(x - (this.skeleton.offsetX(this.gdObject.width) as int)), jint(y - (this.skeleton.offsetY(this.gdObject.height) as int)), this.gdObject.Angle_Method(), this.gdObject.width, this.gdObject.height, jint(opacity << 24 | rgb));
                        }
                    }
                } else if (identical(this.bitmapText, GDBitmapText.EMPTY)) {
                    if (this.centeredTextBox) {
                        final TextInterface text = ((this.initIndexedAnimationInterfaceArrayP[0] as dynamic) as TextInterface);
                        final int textX = jint(x + jint((this.gdObject.width - (text.getWidth() as int))) ~/ 2);
                        final int textY = jint(y - (text.getFontHeight() ~/ 2 as int));
                        this.indexedAnimationInterfaceArrayP[this.gdObject.animation]!.paintXY(spriteGraphics, textX, textY);
                    } else if (this.spriteRasterWidth > 0) {
                        final int width = this.gdObject.width;
                        final int height = this.gdObject.height;
                        final int left = spriteGraphics.getClipX();
                        final int top = spriteGraphics.getClipY();
                        final int clipWidth = spriteGraphics.getClipWidth();
                        final int clipHeight = spriteGraphics.getClipHeight();
                        final int saved = projection.clipViewport(spriteGraphics, x, y, width, height);
                        try {
                            final bool transformed = projection.viewport(spriteGraphics, x, y, jfloat(jfloat((width).toDouble()) / jfloat((this.spriteRasterWidth).toDouble())), jfloat(jfloat((height).toDouble()) / jfloat((this.spriteRasterHeight).toDouble())));
                            this.indexedAnimationInterfaceArrayP[this.gdObject.animation]!.paintXY(spriteGraphics, (transformed ? 0 : x), (transformed ? 0 : y));
                        } finally {
                            projection.restoreViewport(spriteGraphics, saved, left, top, clipWidth, clipHeight);
                        }
                    } else {
                        this.indexedAnimationInterfaceArrayP[this.gdObject.animation]!.paintXY(spriteGraphics, x, y);
                    }
                    this.primitiveDrawing.paintXY(graphics, x, y);
                } else if (this.gdObject.opacity > 0.0) {
                    this.bitmapText.paint(graphics, x, y);
                }
            } finally {
                if (fade) {
                    projection.endOpacity(graphics, previousAlpha);
                }
                if (this.sliderAngle != 0 || this.mirrored || zoom != 1.0) {
                    projection.transform(graphics, 1.0);
                }
            }
            if (!identical(this.titleMenu, GDTitleMenu.EMPTY)) {
                this.titleMenu.paint(graphics, x, y);
            }
            if (!identical(this.dialog, GDSettingsDialog.EMPTY)) {
                this.dialog.paint(graphics, x, y);
            }
            if (!identical(this.shop, GDShopDialog.EMPTY)) {
                this.shop.paint(graphics, x, y);
            }
            if (!this.floatingLabel.isEmpty) {
                GDShopDialog.paintNotice(graphics, x, y, this.floatingLabel);
            }
            if (!identical(this.selector, GDLevelSelector.NONE)) {
                this.selector.paint(graphics, x, y);
            }
            if (!identical(this.minimap, GDMinimap.NONE)) {
                this.minimap.paint(graphics, x, y);
            }
            if (!captured && !AndroidUtil.isAndroid() && identical(this.bitmapText, GDBitmapText.EMPTY) && this.worldImage.length == 0) {
                this.paintDebug(graphics);
            }
        } catch (jraw, jtrace) { final dynamic jcaught = jCaughtThrowable(jraw, jtrace);
            {
                final dynamic e = jcaught;
            this.logUtil.put(this.commonStrings.EXCEPTION, this, "paint", e);
            }
        }
    }
    

    @override
    void paintThreed(covariant Graphics graphics) {
        if (!this.sceneLayerVisible) {
            return;
        }
        try {
            final dynamic viewPosition = this.getViewPosition();
            final int x = jint(viewPosition.getX() - this.viewOriginX);
            final int y = jint(viewPosition.getY() - this.viewOriginY);
            final int z = viewPosition.getZ();
            this.indexedAnimationInterfaceArrayP[this.gdObject.animation]!.paintThreedXYZ(graphics, x, y, z);
            this.primitiveDrawing.paintThreedXYZ(graphics, x, y, z);
        } catch (jraw, jtrace) { final dynamic jcaught = jCaughtThrowable(jraw, jtrace);
            {
                final dynamic e = jcaught;
            this.logUtil.put(this.commonStrings.EXCEPTION, this, "paintThreed", e);
            }
        }
    }
    

    void paintPoints(Graphics graphics) {
    }
    

    void paintAngle(int angle, Graphics graphics) {
        int adjustedAngle = angle;
    }
    

    @override
    void paintDebug(dynamic graphics) {
        if (!this.sceneLayerVisible) {
            return;
        }
        super.paintDebug(graphics);
        this.getCollidableInferface().paint(this, graphics);
    }
    

    void setBasicColor(BasicColor basicColor) {
        this.initIndexedAnimationInterfaceArrayP[0]!.setBasicColorP(basicColor);
    }
    

    void setBackgroundBasicColor(BasicColor basicColor) {
        this.initIndexedAnimationInterfaceArrayP[0]!.setBackgroundBasicColorP(basicColor);
    }
    

    void setText([dynamic p0 = jnone]) {
        if (!identical(p0, jnone) && p0 is int) {
            this.setText$1$I(p0);
            return;
        }
        if (!identical(p0, jnone) && jMatchesJavaReference<String>(p0)) {
            this.setText$1$S(p0);
            return;
        }
        throw JException('NoSuchMethodError', 'setText');
    }

    void setText$1$I(int value) {
        this.setText(jstr(value));
    }
    

    void setText$1$S(dynamic text) {
        final TextInterface textInterface = (((this.initIndexedAnimationInterfaceArrayP[0] as dynamic) as TextInterface));
        if (text == null) {
            textInterface.setTextWithOnMeasure(this.stringUtil.EMPTY_STRING, this.textChangeListener);
        } else {
            textInterface.setTextWithOnMeasure(text, this.textChangeListener);
        }
    }
    

    void onMeasure() {
        throw JException('RuntimeException', '');
    }
    

    String Text_Method() {
        if (this.textEntryActive) {
            return this.textEntryValue;
        }
        final TextInterface textInterface = (((this.initIndexedAnimationInterfaceArrayP[0] as dynamic) as TextInterface));
        return textInterface.getText();
    }
    

    GDTwodBehavior getDimensionalBehavior() {
        return this.dimensionalBehavior;
    }
    

    void setValue(int value) {
        throw JException('RuntimeException', '');
    }
    

    int Value() {
        throw JException('RuntimeException', '');
    }
    

    @override
    void toStringAppend(covariant StringMaker stringBuffer) {
        super.toStringAppend(stringBuffer);
        if (this.dimensionalBehavior != null) {
            this.dimensionalBehavior.getAnimationBehavior().toString2(this.gdObject, stringBuffer);
        }
        stringBuffer.append(jToString(this.gdObject));
    }
    

    @override
    String toString() {
        final StringMaker stringBuffer = StringMaker();
        this.toStringAppend(stringBuffer);
        return jToString(stringBuffer);
    }
}

class MoveProcessor extends Processor {
    covariant late GDGameLayer jouter;

    late GDGameLayer gameLayer;

    // Java field initializers run after the base constructor
    void initFieldsMoveProcessor() {
        
    }
        

        MoveProcessor(this.jouter, GDGameLayer gameLayer) {
            this.initFieldsMoveProcessor();
            this.gameLayer = gameLayer;
        }
        

        @override
        void processt(int timeDelta) {
            this.gameLayer.move();
        }
}

class MoveAndUpdateProcessor extends Processor {
    covariant late GDGameLayer jouter;

    late GDGameLayer gameLayer;

    // Java field initializers run after the base constructor
    void initFieldsMoveAndUpdateProcessor() {
        
    }
        

        MoveAndUpdateProcessor(this.jouter, GDGameLayer gameLayer) {
            this.initFieldsMoveAndUpdateProcessor();
            this.gameLayer = gameLayer;
        }
        

        @override
        void processt(int timeDelta) {
            this.gameLayer.move();
            this.gameLayer.updateGDObject(timeDelta);
        }
}

class GDTextChangeListener extends TextChangeListener {
    covariant late GDGameLayer jouter;

    late GDGameLayer gameLayer;

    // Java field initializers run after the base constructor
    void initFieldsGDTextChangeListener() {
        
    }
        

        GDTextChangeListener(this.jouter, GDGameLayer gameLayer) {
            this.initFieldsGDTextChangeListener();
            this.gameLayer = gameLayer;
        }
        

        @override
        void onMeasure() {
            if (!this.gameLayer.centeredTextBox) {
                this.gameLayer.onMeasure();
            }
        }
}

