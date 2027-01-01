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

class GDGameLayer : MultiPlayerGameLayer
{
    StringUtil@ stringUtil;
    FrameUtil@ frameUtil;
    ScaleFactorFactory@ scaleFactorFactory_GDGameLayer;
    int SCALE_FACTOR;
    int SCALE_FACTOR2;
    int quarterWidth;
    int quarterHeight;
    CombatBaseBehavior@ combatBaseBehaviorP;
    IndexedAnimation@[]@ initIndexedAnimationInterfaceArrayP;
    IndexedAnimation@[]@ indexedAnimationInterfaceArrayP;
    ResetAnimationBehavior@ resetAnimationBehavior_GDGameLayer;
    VelocityProperties@ velocityInterface;
    int64 realX;
    int64 realY;
    GDTwodBehavior@ dimensionalBehavior_GDGameLayer;
    BasicArrayList@ gameLayerList;
    BasicArrayList@ gameLayerDestroyedList;
    BasicArrayList@ behaviorList;
    Rectangle@[]@[]@ rectangleArrayOfArrays;
    BasicArrayList@ linkedGDGameLayerList;
    int[]@ tileSurfaces;
    GDGameLayer@ spriteMask_GDGameLayer;
    bool maskSource_GDGameLayer;
    int assignment_GDGameLayer;
    int maskAssignment_GDGameLayer;
    GDBitmapText@ bitmapText;
    GDRectanglePath@ rectanglePath;
    GDStrokeSurface@ strokeSurface;
    GDAbilityBar@ abilities;
    double score_GDGameLayer;
    GDViewControl@ viewControl;
    GDMarchingField@ field;
    GDMarchingField@ fieldMask;
    int barMaximum_GDGameLayer;
    double barValue_GDGameLayer;
    GDScrollView@ scrollView;
    GDButtonEffect@ buttonEffect;
    GDRichText@ styledText_GDGameLayer;
    GDPathMotion@ pathOverlay;
    GDParticleEmitter@[]@ emitters;
    bool tiledImage;
    bool mirrored_GDGameLayer;
    int unitWidth_GDGameLayer;
    int fullWidth_GDGameLayer;
    int[]@ panelMargins_GDGameLayer;
    bool panelTiled_GDGameLayer;
    double textureOffsetX;
    double textureOffsetY;
    GDWorldImage@[]@ worldImage;
    GDRecolorizer@ recolorizer;
    GDSkeletalSprite@ skeleton;
    GDTiledScene@ tiledScene;
    GDMutableGrid@ grid;
    bool pathFrame_GDGameLayer;
    double pathOriginX_GDGameLayer;
    double pathOriginY_GDGameLayer;
    bool hasPathBox_GDGameLayer;
    double pathLeft_GDGameLayer;
    double pathTop_GDGameLayer;
    double pathRight_GDGameLayer;
    double pathBottom_GDGameLayer;
    int sliderAngle_GDGameLayer;
    int viewOriginX;
    GDRenderView@ renderView;
    GDLightMap@ lightMap;
    GDLevelSelector@ selector;
    GDMinimap@ minimap;
    GDChatBubble@ chatBubble;
    int viewOriginY;
    double viewZoom;
    int spriteRasterWidth_GDGameLayer;
    int spriteRasterHeight_GDGameLayer;
    bool projectWidth_GDGameLayer;
    GDTitleMenu@ titleMenu;
    GDUpgradePicker@ upgradePicker;
    GDGamepadTester@[]@ gamepadTester;
    GDWeaponHud@ weaponHud;
    GDCharacterSelector@ characterSelector;
    GDQuestUI_Panel@ questPanel;
    GDGameOverDialog@ gameOverDialog;
    GDDialogueBox@ dialogueBox;
    GDFlashTransition@[]@ transition;
    GDSettingsDialog@ dialog;
    GDShopDialog@ shop;
    string floatingLabel;
    bool sceneLayerVisible;
    GDObject@ gdObject;
    Animation@ primitiveDrawing;
    ScalableBaseProcessor@ scalableProcessor;
    Processor@ moveProcessor;
    Processor@ processor;
    VelocityBehaviorBase@ velocityBehavior;
    bool centeredTextBox_GDGameLayer;
    TextChangeListener@ textChangeListener_GDGameLayer;
    int placementX_GDGameLayer;
    int placementY_GDGameLayer;
    bool hasPlacement_GDGameLayer;
    int timedAnimation_GDGameLayer;
    bool animationPaused;
    int pausedFrame_GDGameLayer;
    int64 singleFrameElapsed_GDGameLayer;
    int singleFrameDuration_GDGameLayer;
    bool textEntryActive;
    string textEntryValue;

    // Java field initializers run after the super constructor
    void jfields_GDGameLayer()
    {
    @this.stringUtil = StringUtil::getInstance();
    @this.frameUtil = FrameUtil::getInstance();
    @this.scaleFactorFactory_GDGameLayer = ScaleFactorFactory::getInstance();
    this.SCALE_FACTOR = this.scaleFactorFactory_GDGameLayer.DEFAULT_SCALE_FACTOR;
    this.SCALE_FACTOR2 = this.SCALE_FACTOR * 2;
    this.quarterWidth = (this.getHalfWidth() >>> 1) - 1;
    this.quarterHeight = (this.getHalfHeight() >>> 1) - 1;
    
    
    @this.indexedAnimationInterfaceArrayP = NullIndexedAnimationFactory::NULL_INDEXED_ANIMATION_ARRAY;
    
    
    
    
    
    
    
    
    
    @this.linkedGDGameLayerList = BasicArrayListD().jinit_BasicArrayListD();
    @this.tileSurfaces = GDGameLayer::NO_TILE_SURFACES;
    @this.spriteMask_GDGameLayer = this;
    
    
    
    @this.bitmapText = GDBitmapText::EMPTY;
    @this.rectanglePath = GDRectanglePath::EMPTY;
    @this.strokeSurface = GDStrokeSurface::EMPTY;
    @this.abilities = GDAbilityBar::EMPTY;
    
    @this.viewControl = GDViewControl::EMPTY;
    @this.field = GDMarchingField::EMPTY;
    @this.fieldMask = GDMarchingField::EMPTY;
    
    
    @this.scrollView = GDScrollView::EMPTY;
    @this.buttonEffect = GDButtonEffect::EMPTY;
    @this.styledText_GDGameLayer = GDRichText::NONE;
    @this.pathOverlay = GDPathMotion::EMPTY;
    @this.emitters = GDGameLayer::NO_EMITTERS;
    
    
    
    
    @this.panelMargins_GDGameLayer = array<int>(0);
    
    
    
    @this.worldImage = GDGameLayer::NO_WORLD_IMAGE;
    @this.recolorizer = GDRecolorizer::EMPTY;
    @this.skeleton = GDSkeletalSprite::EMPTY;
    @this.tiledScene = GDTiledScene::EMPTY;
    @this.grid = GDMutableGrid::EMPTY;
    
    
    
    
    
    
    
    
    
    
    @this.renderView = GDRenderView::EMPTY;
    @this.lightMap = GDLightMap::NONE;
    @this.selector = GDLevelSelector::NONE;
    @this.minimap = GDMinimap::NONE;
    @this.chatBubble = GDChatBubble::NONE;
    
    this.viewZoom = 1.0;
    
    
    
    @this.titleMenu = GDTitleMenu::EMPTY;
    @this.upgradePicker = GDUpgradePicker::EMPTY;
    @this.gamepadTester = GDGamepadTester::NONE;
    @this.weaponHud = GDWeaponHud::EMPTY;
    @this.characterSelector = GDCharacterSelector::EMPTY;
    @this.questPanel = GDQuestUI::Panel.EMPTY;
    @this.gameOverDialog = GDGameOverDialog::EMPTY;
    @this.dialogueBox = GDDialogueBox::EMPTY;
    @this.transition = GDFlashTransition::NONE;
    @this.dialog = GDSettingsDialog::EMPTY;
    @this.shop = GDShopDialog::EMPTY;
    this.floatingLabel = "";
    this.sceneLayerVisible = true;
    
    
    @this.scalableProcessor = ScalableBaseProcessor::getInstance();
    @this.moveProcessor = GDGameLayer_MoveProcessor().jinit_GDGameLayer_MoveProcessor(this, this);
    @this.processor = this.moveProcessor;
    @this.velocityBehavior = DragVelocityBehavior::instance;
    
    @this.textChangeListener_GDGameLayer = GDGameLayer_GDTextChangeListener().jinit_GDGameLayer_GDTextChangeListener(this, this);
    
    
    
    this.timedAnimation_GDGameLayer = -1;
    
    
    
    
    
    this.textEntryValue = "";
    }
    

    void clipToSprite(GDGameLayer@ source, double anchorX, double anchorY)
    {
        if (source is this) {
            return;
        }
        @this.spriteMask_GDGameLayer = source;
        this.maskAssignment_GDGameLayer = source.assignment_GDGameLayer;
        source.maskSource_GDGameLayer = true;
        source.gdObject.maskAnchorX = anchorX;
        source.gdObject.maskAnchorY = anchorY;
    }
    

    void initPathDrawing(bool absolute, int fill, int outline, int thickness)
    {
        this.initPathDrawing(absolute, fill, outline, thickness, true);
    }
    

    void initPathDrawing(bool absolute, int fill, int outline, int thickness, bool clearBetweenFrames)
    {
        GDPrimitiveDrawing@ drawing = GDPrimitiveDrawing().jinit_GDPrimitiveDrawing();
        drawing.clearBetweenFrames = clearBetweenFrames;
        drawing.absolute = absolute;
        drawing.color(true, fill);
        drawing.color(false, outline);
        drawing.outlineSize = thickness;
        @this.primitiveDrawing = drawing;
    }
    

    void initRectanglePath(double width, double height, double horizontal, double vertical, bool clockwise, string corner, string easing)
    {
        @this.rectanglePath = GDRectanglePath().jinit_GDRectanglePath(this, width, height, horizontal, vertical, clockwise, corner, easing);
    }
    

    void initAbilityBar(string atlas, string names, int width, int height, int x, int y, int size, int spacing, bool vertical, bool keys)
    {
        @this.abilities = GDAbilityBar().jinit_GDAbilityBar(atlas, names, width, height, x, y, size, spacing, vertical, keys);
        this.gdObject.updateSize(width, height);
        this.setWidth(width);
        this.setHeight(height);
    }
    

    GDViewControl@ control()
    {
        if (this.viewControl is GDViewControl::EMPTY) {
            @this.viewControl = GDViewControl().jinit_GDViewControl();
        }
        return this.viewControl;
    }
    

    void initField(int width, int height, int cellWidth, int cellHeight)
    {
        @this.field = GDMarchingField().jinit_GDMarchingField(width, height, cellWidth, cellHeight);
    }
    

    void initResourceBar(int maximum, double value)
    {
        this.barMaximum_GDGameLayer = maximum;
        this.setBarValue(value);
    }
    

    double barValue()
    {
        return this.barValue_GDGameLayer;
    }
    

    void setBarValue(double value)
    {
        this.barValue_GDGameLayer = Math::max(0, Math::min(value, this.barMaximum_GDGameLayer));
        int frame = int(Math::round(this.barValue_GDGameLayer));
        if (this.gdObject.setAnimationByIndex(frame)) {
            this.resetAnimation();
        }
    }
    

    double score()
    {
        return this.score_GDGameLayer;
    }
    

    void setScore(double value)
    {
        this.score_GDGameLayer = value;
        this.bitmapText.setText("@" + ((value == double(jdoubleToLong(value)) ? Long::toString(jdoubleToLong(value)) : Double::toString(value))));
    }
    

    void initScore(string asset, string metrics, int width, int height, int rgb, double value)
    {
        this.initBitmapText(asset, metrics, 1.0, 0, int(0xffffff), "");
        this.bitmapText.colorGlyphs("0123456789-.", rgb);
        this.gdObject.updateSize(width, height);
        this.setWidth(width);
        this.setHeight(height);
        this.setScore(value);
    }
    

    void initScrollView(string asset, int width, int height, int track, int thumb)
    {
        @this.scrollView = GDScrollView().jinit_GDScrollView(asset, width, height, track, thumb);
        this.gdObject.updateSize(width, height);
        this.setWidth(width);
        this.setHeight(height);
    }
    

    GDRichText@ textStyle()
    {
        if (this.styledText_GDGameLayer is GDRichText::NONE) {
            @this.styledText_GDGameLayer = GDRichText().jinit_GDRichText();
        }
        return this.styledText_GDGameLayer;
    }
    

    void setTextGeometry(int width, int height)
    {
        this.gdObject.updateSize(width, height);
        this.setWidth(width);
        this.setHeight(height);
    }
    

    void initBitmapText(string image, string metrics, double scale, int wrap, int tint, string initial)
    {
        if (this.bitmapText is GDBitmapText::EMPTY) {
            @this.bitmapText = GDBitmapText().jinit_GDBitmapText(image, metrics, scale, wrap, tint, initial);
        }
    }
    

    void reflect(GDGameLayer@ source, int x, int y, int opacity)
    {
        this.mirrored_GDGameLayer = true;
        GDObject@ original = source.gdObject;
        this.gdObject.zOrder = original.zOrder - 1;
        this.setPosition(x, y, this.gdObject.zOrder);
        this.gdObject.opacity = Math::max(0, Math::min(255, opacity));
        this.gdObject.scaleX = original.scaleX;
        if (original.animation < int(this.initIndexedAnimationInterfaceArrayP.length())) {
            this.gdObject.animation = original.animation;
            this.initIndexedAnimationInterfaceArrayP[original.animation].setFrame(source.initIndexedAnimationInterfaceArrayP[original.animation].getFrame());
        }
        this.gdObject.setAngle(int16(-int(original.Angle())), this);
        this.updateGDObject(0);
    }
    

    void configureUnits(int unitWidth, int width, int height)
    {
        if (this.unitWidth_GDGameLayer == 0) {
            this.unitWidth_GDGameLayer = unitWidth;
            this.fullWidth_GDGameLayer = width;
            this.gdObject.updateSize(width, height);
        }
    }
    

    void setUnits(double value)
    {
        if (this.unitWidth_GDGameLayer > 0) {
            this.gdObject.updateSize(int(jdoubleToInt(Math::max(0, Math::min(this.fullWidth_GDGameLayer, value * double(this.unitWidth_GDGameLayer))))), this.gdObject.height);
        }
    }
    

    void configurePanel(int left, int top, int right, int bottom, bool tiled)
    {
        if (int(this.panelMargins_GDGameLayer.length()) == 0) {
            @this.panelMargins_GDGameLayer = array<int> = {left, top, right, bottom};
            this.panelTiled_GDGameLayer = tiled;
        }
    }
    

    void initGrid(string image, string atlas, int columns, int rows, int size, string cells, string solid)
    {
        @this.worldImage = array<GDWorldImage@> = {GDWorldImage().jinit_GDWorldImage(image)};
        @this.grid = GDMutableGrid().jinit_GDMutableGrid(this, atlas, columns, rows, size, cells, solid);
    }
    

    void initTiledScene(string image, string map, string mode, int index, double fps, double speed)
    {
        @this.worldImage = array<GDWorldImage@> = {GDWorldImage().jinit_GDWorldImage(image)};
        @this.tiledScene = GDTiledScene().jinit_GDTiledScene(map, mode, index, fps, speed);
    }
    

    void pathBox(int x1, int y1, int x2, int y2)
    {
        double sx = Math::abs(this.gdObject.scaleX);
        double sy = Math::abs(this.gdObject.scaleY);
        this.pathLeft_GDGameLayer = (Math::min(x1, x2) - this.pathOriginX_GDGameLayer) * sx;
        this.pathTop_GDGameLayer = (Math::min(y1, y2) - this.pathOriginY_GDGameLayer) * sy;
        this.pathRight_GDGameLayer = (Math::max(x1, x2) - this.pathOriginX_GDGameLayer) * sx;
        this.pathBottom_GDGameLayer = (Math::max(y1, y2) - this.pathOriginY_GDGameLayer) * sy;
        this.hasPathBox_GDGameLayer = true;
    }
    

    bool hasPathBox()
    {
        return this.hasPathBox_GDGameLayer && int(this.gdObject.Angle()) == 0;
    }
    

    bool pathContact(GDGameLayer@ other)
    {
        return double(this.getXP()) + this.pathRight_GDGameLayer >= other.getXP() + other.pathLeft_GDGameLayer && other.getXP() + other.pathRight_GDGameLayer >= double(this.getXP()) + this.pathLeft_GDGameLayer && double(this.getYP()) + this.pathBottom_GDGameLayer >= other.getYP() + other.pathTop_GDGameLayer && other.getYP() + other.pathBottom_GDGameLayer >= double(this.getYP()) + this.pathTop_GDGameLayer;
    }
    

    bool hasPathOrigin()
    {
        return this.pathFrame_GDGameLayer && (this.pathOriginX_GDGameLayer != 0.0 || this.pathOriginY_GDGameLayer != 0.0);
    }
    

    int spriteOriginX()
    {
        return int(Math::round(this.pathOriginX_GDGameLayer * Math::abs(this.gdObject.scaleX)));
    }
    

    int spriteOriginY()
    {
        return int(Math::round(this.pathOriginY_GDGameLayer * Math::abs(this.gdObject.scaleY)));
    }
    

    bool pathContains(int x, int y)
    {
        double sx = Math::abs(this.gdObject.scaleX);
        double sy = Math::abs(this.gdObject.scaleY);
        double dx = double(x - this.getXP()) + this.pathOriginX_GDGameLayer * sx;
        double dy = double(y - this.getYP()) + this.pathOriginY_GDGameLayer * sy;
        return 0.0 <= dx && dx < this.gdObject.width * sx && 0.0 <= dy && dy < this.gdObject.height * sy;
    }
    

    void pathFrame(GDWorldImage@[]@ frame, double originX, double originY)
    {
        this.hasPathBox_GDGameLayer = false;
        @this.worldImage = frame;
        this.pathFrame_GDGameLayer = true;
        this.pathOriginX_GDGameLayer = originX;
        this.pathOriginY_GDGameLayer = originY;
    }
    

    void setSliderAngle(int angle)
    {
        this.sliderAngle_GDGameLayer = (GDCameraProjection::getInstance().supportsSliderRotation() ? angle : 0);
    }
    

    int sliderCoordinate(int x, int y, bool horizontal)
    {
        if (this.sliderAngle_GDGameLayer == 0) {
            return (horizontal ? x : y);
        }
        double centerX = double((this.getXP() + this.getX2())) * 0.5;
        double centerY = double((this.getYP() + this.getY2())) * 0.5;
        double angle = Math::toRadians(this.sliderAngle_GDGameLayer);
        double dx = double(x) - centerX;
        double dy = double(y) - centerY;
        return int(Math::round((horizontal ? centerX + dx * Math::cos(angle) + dy * Math::sin(angle) : centerY - dx * Math::sin(angle) + dy * Math::cos(angle))));
    }
    

    void initSelector(string resource, int total, int unlocked, bool showStars, int[]@ positions)
    {
        if (this.selector is GDLevelSelector::NONE) {
            @this.selector = GDLevelSelector().jinit_GDLevelSelector(resource, total, unlocked, showStars, positions);
        }
    }
    

    void beginMap(bool follow, bool round, bool rotate, double padding, double range, double speed, double left, double top, double areaWidth, double areaHeight, int shiftX, int shiftY, int64 elapsed)
    {
        if (this.minimap is GDMinimap::NONE) {
            @this.minimap = GDMinimap().jinit_GDMinimap();
        }
        this.minimap.begin(this, follow, round, rotate, padding, range, speed, left, top, areaWidth, areaHeight, shiftX, shiftY, elapsed);
    }
    

    void configureCharacterSelector(string[]@ labels, int[]@ bounds, string[]@[]@ animations)
    {
        this.gdObject.updateSize(bounds[0], bounds[1]);
        this.updateSize();
        @this.characterSelector = GDCharacterSelector().jinit_GDCharacterSelector(labels, bounds, animations);
    }
    

    void configureWeaponHud(int width, int height, bool hotkeys)
    {
        this.gdObject.width = width;
        this.gdObject.height = height;
        @this.weaponHud = GDWeaponHud().jinit_GDWeaponHud(width, height, hotkeys);
    }
    

    void configureUpgradePicker(string title, string subtitle, string rerollText, int rerolls, int spacing, bool pause, bool darken, bool escape)
    {
        @this.upgradePicker = GDUpgradePicker().jinit_GDUpgradePicker(title, subtitle, rerollText, rerolls, spacing, pause, darken, escape);
    }
    

    void configureCenteredText(int width, int height)
    {
        this.centeredTextBox_GDGameLayer = true;
        this.gdObject.width = width;
        this.gdObject.height = height;
        this.updateSize();
    }
    

    int hitTop()
    {
        return this.getYP() - ((this.centeredTextBox_GDGameLayer ? this.gdObject.height / 2 : 0));
    }
    

    int hitBottom()
    {
        return this.getY2() - ((this.centeredTextBox_GDGameLayer ? this.gdObject.height / 2 : 0));
    }
    

    void configureTextBackdrop(string resource)
    {
        GDCameraProjection::getInstance().textBackdrop(this, resource);
    }
    

    GDGameLayer@ jinit_GDGameLayer(Animation@ primitiveDrawing, BasicArrayList@ gameLayerList, BasicArrayList@ gameLayerDestroyedList, BasicArrayList@ behaviorList, VelocityProperties@ velocityInterface, RemoteInfo@ remoteInfo, Group@[]@ groupInterface, string gdName, AnimationInterfaceFactoryInterface@[]@ animationInterfaceFactoryInterfaceArray, BasicAnimationInterfaceFactoryInterface@[]@ proceduralAnimationInterfaceFactoryInterfaceArray, Rectangle@ layerInfo, Rectangle@[]@[]@ rectangleArrayOfArrays, ViewPosition@ viewPosition, GDObject@ gdObject, GDAnimationBehaviorBase@ animationBehavior, bool rotationAdjustment)
    {
        this.jinit_MultiPlayerGameLayer(remoteInfo, groupInterface, gdName, layerInfo, viewPosition);
        this.jfields_GDGameLayer();
        @this.primitiveDrawing = primitiveDrawing;
        @this.gameLayerList = gameLayerList;
        @this.gameLayerDestroyedList = gameLayerDestroyedList;
        @this.behaviorList = behaviorList;
        @this.gdObject = gdObject;
        this.animationPaused = false;
        this.projectWidth_GDGameLayer = false;
        @this.velocityInterface = velocityInterface;
        this.initPositionXYZ(this.gdObject.xP, this.gdObject.yP, this.gdObject.zOrder);
        this.initPosition();
        @this.worldImage = gdObject.sharedFrame;
        AnimationInterfaceFactoryInterface@[]@ factories = (int(this.worldImage.length()) == 0 ? animationInterfaceFactoryInterfaceArray : GDGameLayer::SHARED_FRAME_FACTORY);
        int size = int(factories.length());
        GDCameraProjection@ spriteProjection = GDCameraProjection::getInstance();
        int rasterLimit = (AndroidUtil::isAndroid() ? GDGameLayer::MAX_ANDROID_SPRITE_EDGE : Integer::MAX_VALUE);
        int targetWidth = this.gdObject.Width(NullGraphics::NULL_GRAPHICS);
        int targetHeight = this.gdObject.Height(NullGraphics::NULL_GRAPHICS);
        int longestSide = Math::max(targetWidth, targetHeight);
        if (longestSide > rasterLimit && targetWidth > 0 && targetHeight > 0) {
            this.spriteRasterWidth_GDGameLayer = Math::max(1, int(((int64(longestSide) == -1 ? jdiv(int64(longestSide), int64(targetWidth) * int64(rasterLimit)) : int64(targetWidth) * int64(rasterLimit) / int64(longestSide)))));
            this.spriteRasterHeight_GDGameLayer = Math::max(1, int(((int64(longestSide) == -1 ? jdiv(int64(longestSide), int64(targetHeight) * int64(rasterLimit)) : int64(targetHeight) * int64(rasterLimit) / int64(longestSide)))));
        } else {
            this.spriteRasterWidth_GDGameLayer = 0;
            this.spriteRasterHeight_GDGameLayer = 0;
        }
        for (int index = 0; index < size; index++) {
            string animationName = this.gdObject.getAnimationFromIndex(index);
            ScaleProperties@ scaleProperties = ScaleProperties().jinit_ScaleProperties();
            scaleProperties.scaleX = this.gdObject.initScaleX * this.gdObject.customScale;
            scaleProperties.scaleY = this.gdObject.initScaleY * this.gdObject.customScale;
            scaleProperties.scaleWidth = (this.spriteRasterWidth_GDGameLayer > 0 ? this.spriteRasterWidth_GDGameLayer : targetWidth);
            scaleProperties.scaleHeight = (this.spriteRasterHeight_GDGameLayer > 0 ? this.spriteRasterHeight_GDGameLayer : targetHeight);
            if (this.spriteRasterWidth_GDGameLayer == 0 && animationName != StringUtil::getInstance().EMPTY_STRING && String::indexOf(animationName, GDGameLayer::HACK_ANIMATION_NAME) >= 0) {
                scaleProperties.shouldScale = true;
            }
            if (!((cast<CustomTextBoxIndexedAnimationFactory>(factories[index]) !is null))) {
                factories[index].setInitialScale(scaleProperties);
            }
        }
        @this.initIndexedAnimationInterfaceArrayP = animationBehavior.init(this.gdObject, factories);
        { auto@ jeach0 = this.initIndexedAnimationInterfaceArrayP; for (uint jindex0 = 0; jindex0 < jeach0.length(); jindex0++) {
            IndexedAnimation@ animation = jeach0[jindex0];
            spriteProjection.prepareSprite(animation);
        } }
        this.setIndexedAnimationInterfaceArray(this.initIndexedAnimationInterfaceArrayP);
        if (this.initIndexedAnimationInterfaceArrayP[0].getSize() >= 90 && rotationAdjustment) {
            @this.resetAnimationBehavior_GDGameLayer = ResetRotationAnimationBehavior::getInstance();
        } else {
            @this.resetAnimationBehavior_GDGameLayer = ResetAnimationBehavior::getInstance();
        }
        animationBehavior.add(this);
        GDTwodBehavior@ dimensionalBehavior;
        if (int(this.initIndexedAnimationInterfaceArrayP.length()) > 0 && this.initIndexedAnimationInterfaceArrayP[0].isThreed()) {
            @dimensionalBehavior = GDThreedBehavior().jinit_GDThreedBehavior(animationBehavior, GDGameLayer::jarrayCast_RotationAnimation_IndexedAnimation(this.initIndexedAnimationInterfaceArrayP));
        } else {
            @dimensionalBehavior = GDTwodBehavior().jinit_GDTwodBehavior(animationBehavior);
        }
        @this.dimensionalBehavior_GDGameLayer = dimensionalBehavior;
        @this.combatBaseBehaviorP = CombatBaseBehavior().jinit_CombatBaseBehavior(DamageableBaseBehavior::getInstance(), GDDestroyableSimpleBehavior().jinit_GDDestroyableSimpleBehavior(this));
        this.dimensionalBehavior_GDGameLayer.reset(this, gdObject);
        @this.rectangleArrayOfArrays = rectangleArrayOfArrays;
        return this;
    }
    

    bool hasCollisionMask()
    {
        if (this.rectangleArrayOfArrays !is null && int(this.rectangleArrayOfArrays.length()) > 0 && int(this.rectangleArrayOfArrays[0].length()) > 0) {
            return true;
        } else {
            return false;
        }
        return false;
    }
    

    void setGDObject(GDObject@ gdObject)
    {
        this.assignment_GDGameLayer++;
        @this.gamepadTester = GDGamepadTester::NONE;
        @this.strokeSurface = GDStrokeSurface::EMPTY;
        if (this.skeleton !is GDSkeletalSprite::EMPTY) {
            @this.skeleton = GDSkeletalSprite::EMPTY;
            @this.worldImage = GDGameLayer::NO_WORLD_IMAGE;
        }
        @this.spriteMask_GDGameLayer = this;
        this.maskSource_GDGameLayer = false;
        int size = int(this.initIndexedAnimationInterfaceArrayP.length());
        for (int index = 0; index < size; index++) {
            this.resetFrameTime(this.initIndexedAnimationInterfaceArrayP[index]);
            this.initIndexedAnimationInterfaceArrayP[index].setFrame(this.frameUtil.getFrameForAngle(int16(0), 1));
        }
        gdObject.angleP = this.gdObject.angleP;
        this.dimensionalBehavior_GDGameLayer.getAnimationBehavior().setAnimationArray(this.initIndexedAnimationInterfaceArrayP);
        this.setIndexedAnimationInterfaceArray(this.initIndexedAnimationInterfaceArrayP);
        this.dimensionalBehavior_GDGameLayer.reset(this, gdObject);
        @this.gdObject = gdObject;
        this.animationPaused = false;
        this.projectWidth_GDGameLayer = false;
        @this.recolorizer = GDRecolorizer::EMPTY;
        this.mirrored_GDGameLayer = false;
        @this.emitters = GDGameLayer::NO_EMITTERS;
        this.initPositionXYZ(this.gdObject.xP, this.gdObject.yP, this.gdObject.zOrder);
        this.initPosition();
        this.setDestroyed(false);
    }
    

    void set(GL@ gl)
    {
        int size = int(this.initIndexedAnimationInterfaceArrayP.length());
        OpenGLSurfaceChangedInterface@ openGLSurfaceChangedInterface;
        for (int index = 0; index < size; index++) {
            @openGLSurfaceChangedInterface = cast<OpenGLSurfaceChangedInterface>(this.initIndexedAnimationInterfaceArrayP[index]);
            openGLSurfaceChangedInterface.set(gl);
        }
    }
    

    VelocityProperties@ getVelocityProperties()
    {
        return this.velocityInterface;
    }
    

    void setRotation(int16 angleAdjustment)
    {
        this.dimensionalBehavior_GDGameLayer.getAnimationBehavior().setRotation(this, angleAdjustment);
    }
    

    IndexedAnimation@[]@ getInitIndexedAnimationInterfaceArray()
    {
        return this.initIndexedAnimationInterfaceArrayP;
    }
    

    void setIndexedAnimationInterfaceArray(IndexedAnimation@[]@ animationInterface)
    {
        @this.indexedAnimationInterfaceArrayP = animationInterface;
    }
    

    IndexedAnimation@[]@ getIndexedAnimationInterfaceArray()
    {
        return this.indexedAnimationInterfaceArrayP;
    }
    

    IndexedAnimation@ getIndexedAnimationInterface()
    {
        return this.indexedAnimationInterfaceArrayP[this.gdObject.animation];
    }
    

    CombatBaseBehavior@ getCombatBaseBehavior()
    {
        return this.combatBaseBehaviorP;
    }
    

    void damage(int damage, int damageType)
    {
        this.combatBaseBehaviorP.getDamageableBaseBehavior().damage(damage, damageType);
    }
    

    int getDamage(int damageType)
    {
        return this.combatBaseBehaviorP.getDamageableBaseBehavior().getDamage(damageType);
    }
    

    bool isDestroyed()
    {
        return this.combatBaseBehaviorP.getDestroyableBaseBehavior().isDestroyed();
    }
    

    void setDestroyed(bool destroyed)
    {
        this.gameLayerList.remove(this);
        this.gameLayerDestroyedList.add(this);
        this.combatBaseBehaviorP.getDestroyableBaseBehavior().setDestroyed(destroyed);
    }
    

    void move()
    {
        int64 velocityX = this.velocityInterface.getVelocityXBasicDecimalP().getUnscaled();
        int64 velocityY = this.velocityInterface.getVelocityYBasicDecimalP().getUnscaled();
        this.realX = this.realX + velocityX;
        this.realY = this.realY + velocityY;
        int scaleFactorValue = this.scaleFactorFactory_GDGameLayer.DEFAULT_SCALE_VALUE;
        int x = int(((int64(scaleFactorValue) == -1 ? jdiv(int64(scaleFactorValue), this.realX) : this.realX / int64(scaleFactorValue))));
        int y = int(((int64(scaleFactorValue) == -1 ? jdiv(int64(scaleFactorValue), this.realY) : this.realY / int64(scaleFactorValue))));
        MultiPlayerGameLayer::setPosition(x, y, this.z);
    }
    

    int isMovingX()
    {
        return ((this.SCALE_FACTOR == -1 ? jdiv(this.SCALE_FACTOR, this.velocityInterface.getVelocityXBasicDecimalP().getScaled()) : this.velocityInterface.getVelocityXBasicDecimalP().getScaled() / this.SCALE_FACTOR));
    }
    

    int isMovingY()
    {
        return ((this.SCALE_FACTOR == -1 ? jdiv(this.SCALE_FACTOR, this.velocityInterface.getVelocityYBasicDecimalP().getScaled()) : this.velocityInterface.getVelocityYBasicDecimalP().getScaled() / this.SCALE_FACTOR));
    }
    

    void setPosition(int x, int y, int z)
    {
        MultiPlayerGameLayer::setPosition(x, y, z);
        int scaleFactorValue = ScaleFactorFactory::getInstance().DEFAULT_SCALE_VALUE;
        this.realX = int64(x * scaleFactorValue);
        this.realY = int64(y * scaleFactorValue);
    }
    

    void AddForceUsingPolarCoordinates(double angle, double length, double clearing)
    {
        this.AddForceUsingPolarCoordinates(float(angle), float(length), float(clearing));
    }
    

    void AddForceUsingPolarCoordinates(float angle, float length, float clearing)
    {
        int16 adjustedAngle = int16(jdoubleToInt(angle));
        while (int(adjustedAngle) > 359) {
            adjustedAngle = int16(adjustedAngle - 360);
        }
        while (int(adjustedAngle) < 0) {
            adjustedAngle = int16(adjustedAngle + 360);
        }
        this.gdObject.forceAngle = int(adjustedAngle);
        this.velocityInterface.setVelocityi(jdoubleToLong(length) * int64(this.SCALE_FACTOR2), int(adjustedAngle), 0);
        if (clearing == 1.0f) {
            if (this.processor is this.moveProcessor) {
                @this.processor = GDGameLayer_MoveAndUpdateProcessor().jinit_GDGameLayer_MoveAndUpdateProcessor(this, this);
            }
        }
    }
    

    int linearVelocityAngle()
    {
        int64 vx = this.getVelocityProperties().getVelocityXBasicDecimalP().getUnscaled();
        int64 vy = this.getVelocityProperties().getVelocityYBasicDecimalP().getUnscaled();
        return int(Math::round(Math::toDegrees(Math::atan2(vy, vx))));
    }
    

    void StopForce()
    {
        this.velocityInterface.setVelocityi(0, 0, 0);
    }
    

    void AddForce(double x, double y)
    {
        auto jo1 = int(Math::round(x)); this.AddForce(jo1, int(Math::round(y)));
    }
    

    void AddForce(int x, int y)
    {
        this.velocityInterface.getVelocityXBasicDecimalP().setint(x * this.SCALE_FACTOR2);
        this.velocityInterface.getVelocityYBasicDecimalP().setint(y * this.SCALE_FACTOR2);
    }
    

    void rememberPlacement()
    {
        this.placementX_GDGameLayer = this.gdObject.xP;
        this.placementY_GDGameLayer = this.gdObject.yP;
        this.hasPlacement_GDGameLayer = true;
    }
    

    void restorePlacement()
    {
        if (this.titleMenu !is GDTitleMenu::EMPTY) {
            this.titleMenu.reset(this);
        }
        if (this.upgradePicker !is GDUpgradePicker::EMPTY) {
            this.upgradePicker.reset();
        }
        if (this.characterSelector !is GDCharacterSelector::EMPTY) {
            this.characterSelector.reset();
        }
        if (this.gameOverDialog !is GDGameOverDialog::EMPTY) {
            this.gameOverDialog.reset();
        }
        if (this.dialogueBox !is GDDialogueBox::EMPTY) {
            this.dialogueBox.reset();
        }
        @this.transition = GDFlashTransition::NONE;
        this.textEntryActive = false;
        this.textEntryValue = "";
        if (this.dialog !is GDSettingsDialog::EMPTY) {
            this.dialog.reset(this);
        }
        if (this.shop !is GDShopDialog::EMPTY) {
            this.shop.reset(this);
        }
        this.floatingLabel = "";
        if (this.hasPlacement_GDGameLayer) {
            this.gdObject.setX(this.placementX_GDGameLayer);
            this.gdObject.setY(this.placementY_GDGameLayer);
            this.updatePosition();
        }
    }
    

    void updatePosition()
    {
        this.setPosition(this.gdObject.xP, this.gdObject.yP, this.gdObject.zOrder);
    }
    

    void updateSize()
    {
        this.setWidth(this.gdObject.width);
        this.setHeight(this.gdObject.height);
    }
    

    void process(int64 timeDelta)
    {
        this.processor.processt(timeDelta);
    }
    

    void updateGDObject(int64 timeDelta)
    {
        this.gdObject.setX(this.x);
        this.gdObject.setY(this.y);
        this.updateRotation(timeDelta);
        int opacity = int(jdoubleToInt(this.gdObject.opacity));
        if (opacity < 0) {
            opacity = 0;
        }
        int size = int(this.initIndexedAnimationInterfaceArrayP.length());
        for (int index = 0; index < size; index++) {
            this.initIndexedAnimationInterfaceArrayP[index].setAlpha(opacity);
            this.scalableProcessor.process(this, this.initIndexedAnimationInterfaceArrayP[index]);
            if (this.gdObject.basicColor !is BasicColorFactory::getInstance().NULL_COLOR) {
                this.initIndexedAnimationInterfaceArrayP[index].changeBasicColor(this.gdObject.basicColor);
            }
        }
    }
    

    bool hasAnimationEnded()
    {
        IndexedAnimation@ current = this.initIndexedAnimationInterfaceArrayP[this.gdObject.animation];
        return GDIndividualAnimationBehavior::hasAnimationEnded(current);
    }
    

    void resetFrameTime(IndexedAnimation@ animation)
    {
        if ((cast<IndexedAnimationBehavior>(animation.getAnimationBehavior()) !is null)) {
            IndexedAnimationBehavior@ behavior = cast<IndexedAnimationBehavior>(animation.getAnimationBehavior());
            behavior.elapsedTime = 0;
        }
    }
    

    void pauseAnimation()
    {
        this.pausedFrame_GDGameLayer = this.getIndexedAnimationInterface().getFrame();
        this.animationPaused = true;
    }
    

    void changeFrame(int frame)
    {
        this.getIndexedAnimationInterface().setFrame(frame);
        this.pausedFrame_GDGameLayer = frame;
    }
    

    void advanceSingleFrame(int64 delta, int duration)
    {
        if (this.timedAnimation_GDGameLayer != this.gdObject.animation) {
            this.timedAnimation_GDGameLayer = this.gdObject.animation;
            this.singleFrameElapsed_GDGameLayer = 0;
        }
        this.singleFrameDuration_GDGameLayer = duration;
        if (!this.animationPaused && duration >= 0 && this.singleFrameElapsed_GDGameLayer < int64(duration)) {
            this.singleFrameElapsed_GDGameLayer += Math::round(delta * Math::abs(double(this.gdObject.timeScale)));
        }
    }
    

    bool singleFrameEnded()
    {
        if (this.timedAnimation_GDGameLayer != this.gdObject.animation) {
            return false;
        }
        return this.singleFrameDuration_GDGameLayer >= 0 && this.singleFrameElapsed_GDGameLayer >= int64(this.singleFrameDuration_GDGameLayer);
    }
    

    void resetAnimation()
    {
        this.pausedFrame_GDGameLayer = 0;
        this.timedAnimation_GDGameLayer = -1;
        this.resetFrameTime(this.initIndexedAnimationInterfaceArrayP[this.gdObject.animation]);
        this.resetAnimationBehavior_GDGameLayer.resetAnimation(this.indexedAnimationInterfaceArrayP, this.gdObject.animation);
    }
    

    void animate(int64 timeDelta)
    {
        this.velocityBehavior.reduce(this.velocityInterface, 30, 100);
        if (this.gdObject.video !is GDVideoTimeline::EMPTY) {
            GDVideoTimeline@ clip = this.gdObject.video;
            clip.advance(timeDelta);
            this.gdObject.animation = clip.strip();
            this.changeFrame(clip.offset());
        } else if (this.animationPaused) {
            IndexedAnimation@ current = this.getIndexedAnimationInterface();
            if (current.getFrame() != this.pausedFrame_GDGameLayer && this.pausedFrame_GDGameLayer >= 0 && this.pausedFrame_GDGameLayer < current.getSize()) {
                current.setFrame(this.pausedFrame_GDGameLayer);
            }
        } else {
            this.dimensionalBehavior_GDGameLayer.getAnimationBehavior().animate(this.gdObject, this.initIndexedAnimationInterfaceArrayP, timeDelta);
        }
        this.primitiveDrawing.nextFrame();
    }
    

    void updateRotation(int64 timeDelta)
    {
        this.dimensionalBehavior_GDGameLayer.updateRotation(this, timeDelta);
    }
    

    void setScaleWidth(float value)
    {
        this.gdObject.scaleX = value;
        this.projectWidth_GDGameLayer = GDCameraProjection::getInstance().supportsWidthScale() && this.scalableProcessor is ScalableBaseProcessor::getInstance();
        if (!this.projectWidth_GDGameLayer) {
            this.setScalable();
            this.updateGDObject(0);
        }
        this.updateSize();
    }
    

    void setScalable()
    {
        this.projectWidth_GDGameLayer = false;
        if (this.scalableProcessor is ScalableBaseProcessor::getInstance()) {
            int size = int(this.initIndexedAnimationInterfaceArrayP.length());
            for (int index = 0; index < size; index++) {
                this.initIndexedAnimationInterfaceArrayP[index].setMaxScale(5.0f, 5.0f);
            }
        }
        @this.scalableProcessor = ScalableProcessor::getInstance();
    }
    

    bool isDestination(GDGameLayer@ gdGameLayer)
    {
        jthrow(RuntimeException().jinit_RuntimeException());
        return false;
    }
    

    int AnimationFrameCount()
    {
        return this.getIndexedAnimationInterface().getSize();
    }
    

    void paint(Graphics@ graphics)
    {
        this.paintView(graphics, this.viewOriginX, this.viewOriginY, false);
    }
    

    void paintView(Graphics@ graphics, int originX, int originY, bool captured)
    {
        if (this.maskSource_GDGameLayer) {
            return;
        }
        GDGameLayer@ source = this.spriteMask_GDGameLayer;
        if (source is this || !source.maskSource_GDGameLayer || source.assignment_GDGameLayer != this.maskAssignment_GDGameLayer) {
            this.paintContents(graphics, originX, originY, captured);
            return;
        }
        GDObject@ mask = source.gdObject;
        int width = Math::round(mask.width * Math::abs(mask.scaleX));
        int height = Math::round(mask.height * Math::abs(mask.scaleY));
        if (width <= 0 || height <= 0) {
            return;
        }
        int x = source.getXP() - ((captured ? originX : source.viewOriginX)) - int(Math::round(double(width) * mask.maskAnchorX));
        int y = source.getYP() - ((captured ? originY : source.viewOriginY)) - int(Math::round(double(height) * mask.maskAnchorY));
        int clipX = graphics.getClipX();
        int clipY = graphics.getClipY();
        int clipWidth = graphics.getClipWidth();
        int clipHeight = graphics.getClipHeight();
        GDCameraProjection@ projection = GDCameraProjection::getInstance();
        int saved = projection.clipViewport(graphics, x, y, width, height);
        {
            Throwable@ jfinally0;
            try {
            this.paintContents(graphics, originX, originY, captured);
            } catch {
                @jfinally0 = jcatch();
            }
            projection.restoreViewport(graphics, saved, clipX, clipY, clipWidth, clipHeight);
            if (jfinally0 !is null) { jthrow(jfinally0); }
        }
    }
    

    void paintContents(Graphics@ graphics, int originX, int originY, bool captured)
    {
        if (!this.sceneLayerVisible) {
            return;
        }
        if (int(this.transition.length()) != 0) {
            this.transition[0].paint(graphics);
            return;
        }
        if (this.lightMap !is GDLightMap::NONE) {
            this.lightMap.paint(graphics);
            return;
        }
        if (this.chatBubble !is GDChatBubble::NONE) {
            this.chatBubble.paint(graphics, this);
            return;
        }
        try {
            MultiPlayerGameLayer::paintFirst(graphics);
            ViewPositionBase@ viewPosition = this.getViewPosition();
            int x = viewPosition.getX() - originX;
            int y = viewPosition.getY() - originY;
            if (this.strokeSurface !is GDStrokeSurface::EMPTY) {
                this.strokeSurface.paint(graphics, x, y);
                return;
            }
            if (!captured && this.renderView !is GDRenderView::EMPTY && this.renderView.paint(graphics, x, y, this.gdObject.width, this.gdObject.height)) {
                return;
            }
            double zoom = (captured ? 1.0 : this.viewZoom);
            GDCameraProjection@ projection = GDCameraProjection::getInstance();
            float widthScale = (this.projectWidth_GDGameLayer ? Math::abs(this.gdObject.scaleX) : 1.0f);
            if (widthScale == 0.0f) {
                return;
            }
            Graphics@ spriteGraphics = (widthScale == 1.0f ? graphics : projection.scaleWidth(graphics, widthScale, x));
            if (this.mirrored_GDGameLayer) {
                projection.reflect(graphics, zoom, y, this.gdObject.height);
            } else if (zoom != 1.0) {
                projection.transform(graphics, zoom);
            }
            if (this.sliderAngle_GDGameLayer != 0) {
                auto jo2 = x + (this.getX2() - this.getXP()) / 2; projection.rotateSlider(graphics, zoom, this.sliderAngle_GDGameLayer, jo2, y + (this.getY2() - this.getYP()) / 2);
            }
            GDRecolorizer@ palette = this.recolorizer;
            bool fade = this.gdObject.opacity < 255 && ((palette is GDRecolorizer::EMPTY ? int(this.worldImage.length()) == 0 : this.tiledImage || int(this.panelMargins_GDGameLayer.length()) > 0));
            float previousAlpha = (fade ? projection.beginOpacity(graphics, Math::max(0.0f, this.gdObject.opacity / 255.0f)) : 1.0f);
            {
                Throwable@ jfinally2; bool jfdone2 = false;
                try {
                if (this.field !is GDMarchingField::EMPTY) {
                    this.field.paintFill(graphics);
                }
                if (this.fieldMask !is GDMarchingField::EMPTY && int(this.worldImage.length()) > 0) {
                    this.fieldMask.paint(spriteGraphics, this.worldImage[0], x, y);
                    { jfdone2 = true; {
                if (fade) {
                    projection.endOpacity(graphics, previousAlpha);
                }
                if (this.sliderAngle_GDGameLayer != 0 || this.mirrored_GDGameLayer || zoom != 1.0) {
                    projection.transform(graphics, 1.0);
                }
            } return; }
                }
                if (int(this.emitters.length()) != 0) {
                    this.emitters[0].paint(graphics, x, y);
                    { jfdone2 = true; {
                if (fade) {
                    projection.endOpacity(graphics, previousAlpha);
                }
                if (this.sliderAngle_GDGameLayer != 0 || this.mirrored_GDGameLayer || zoom != 1.0) {
                    projection.transform(graphics, 1.0);
                }
            } return; }
                }
                if (this.pathOverlay !is GDPathMotion::EMPTY) {
                    this.pathOverlay.paint(this, graphics, x, y);
                }
                if (this.viewControl !is GDViewControl::EMPTY) {
                    this.viewControl.paint(graphics, x, y);
                    { jfdone2 = true; {
                if (fade) {
                    projection.endOpacity(graphics, previousAlpha);
                }
                if (this.sliderAngle_GDGameLayer != 0 || this.mirrored_GDGameLayer || zoom != 1.0) {
                    projection.transform(graphics, 1.0);
                }
            } return; }
                }
                if (this.dialogueBox !is GDDialogueBox::EMPTY) {
                    this.dialogueBox.paint(graphics, x, y, this.gdObject.width, this.gdObject.height);
                    { jfdone2 = true; {
                if (fade) {
                    projection.endOpacity(graphics, previousAlpha);
                }
                if (this.sliderAngle_GDGameLayer != 0 || this.mirrored_GDGameLayer || zoom != 1.0) {
                    projection.transform(graphics, 1.0);
                }
            } return; }
                }
                if (this.gameOverDialog !is GDGameOverDialog::EMPTY) {
                    this.gameOverDialog.paint(graphics, x, y, this.gdObject.width, this.gdObject.height);
                    { jfdone2 = true; {
                if (fade) {
                    projection.endOpacity(graphics, previousAlpha);
                }
                if (this.sliderAngle_GDGameLayer != 0 || this.mirrored_GDGameLayer || zoom != 1.0) {
                    projection.transform(graphics, 1.0);
                }
            } return; }
                }
                if (this.questPanel !is GDQuestUI::Panel.EMPTY) {
                    this.questPanel.paint(graphics, x, y);
                    { jfdone2 = true; {
                if (fade) {
                    projection.endOpacity(graphics, previousAlpha);
                }
                if (this.sliderAngle_GDGameLayer != 0 || this.mirrored_GDGameLayer || zoom != 1.0) {
                    projection.transform(graphics, 1.0);
                }
            } return; }
                }
                if (this.characterSelector !is GDCharacterSelector::EMPTY) {
                    this.characterSelector.paint(graphics, x, y);
                    { jfdone2 = true; {
                if (fade) {
                    projection.endOpacity(graphics, previousAlpha);
                }
                if (this.sliderAngle_GDGameLayer != 0 || this.mirrored_GDGameLayer || zoom != 1.0) {
                    projection.transform(graphics, 1.0);
                }
            } return; }
                }
                if (this.weaponHud !is GDWeaponHud::EMPTY) {
                    this.weaponHud.paint(graphics, x, y, System::currentTimeMillis());
                    { jfdone2 = true; {
                if (fade) {
                    projection.endOpacity(graphics, previousAlpha);
                }
                if (this.sliderAngle_GDGameLayer != 0 || this.mirrored_GDGameLayer || zoom != 1.0) {
                    projection.transform(graphics, 1.0);
                }
            } return; }
                }
                if (int(this.gamepadTester.length()) > 0) {
                    this.gamepadTester[0].paint(graphics, this, x, y);
                    { jfdone2 = true; {
                if (fade) {
                    projection.endOpacity(graphics, previousAlpha);
                }
                if (this.sliderAngle_GDGameLayer != 0 || this.mirrored_GDGameLayer || zoom != 1.0) {
                    projection.transform(graphics, 1.0);
                }
            } return; }
                }
                if (this.upgradePicker !is GDUpgradePicker::EMPTY) {
                    this.upgradePicker.paint(graphics, x, y, this.gdObject.width, this.gdObject.height);
                    { jfdone2 = true; {
                if (fade) {
                    projection.endOpacity(graphics, previousAlpha);
                }
                if (this.sliderAngle_GDGameLayer != 0 || this.mirrored_GDGameLayer || zoom != 1.0) {
                    projection.transform(graphics, 1.0);
                }
            } return; }
                }
                if (this.abilities !is GDAbilityBar::EMPTY) {
                    this.abilities.paint(graphics, x, y);
                    { jfdone2 = true; {
                if (fade) {
                    projection.endOpacity(graphics, previousAlpha);
                }
                if (this.sliderAngle_GDGameLayer != 0 || this.mirrored_GDGameLayer || zoom != 1.0) {
                    projection.transform(graphics, 1.0);
                }
            } return; }
                }
                if (this.buttonEffect !is GDButtonEffect::EMPTY && this.buttonEffect.paint(graphics, x, y)) {
                    { jfdone2 = true; {
                if (fade) {
                    projection.endOpacity(graphics, previousAlpha);
                }
                if (this.sliderAngle_GDGameLayer != 0 || this.mirrored_GDGameLayer || zoom != 1.0) {
                    projection.transform(graphics, 1.0);
                }
            } return; }
                }
                if (this.scrollView !is GDScrollView::EMPTY) {
                    this.scrollView.paint(graphics, x, y);
                    { jfdone2 = true; {
                if (fade) {
                    projection.endOpacity(graphics, previousAlpha);
                }
                if (this.sliderAngle_GDGameLayer != 0 || this.mirrored_GDGameLayer || zoom != 1.0) {
                    projection.transform(graphics, 1.0);
                }
            } return; }
                }
                if (this.styledText_GDGameLayer !is GDRichText::NONE && this.styledText_GDGameLayer.paint(graphics, this, x, y)) {
                    this.primitiveDrawing.paintXY(graphics, x, y);
                } else if (int(this.worldImage.length()) > 0 || palette !is GDRecolorizer::EMPTY) {
                    GDWorldImage@ image = (palette is GDRecolorizer::EMPTY ? this.worldImage[0] : palette.frame(this.gdObject.animation, this.getIndexedAnimationInterface().getFrame()));
                    if (this.pathFrame_GDGameLayer) {
                        float sx = Math::abs(this.gdObject.scaleX);
                        float sy = Math::abs(this.gdObject.scaleY);
                        auto jo3 = x - int(Math::round(this.pathOriginX_GDGameLayer * double(sx))); auto jo4 = y - int(Math::round(this.pathOriginY_GDGameLayer * double(sy))); auto jo5 = Math::round(this.gdObject.width * sx); image.draw(graphics, jo3, jo4, this.gdObject.Angle(), jo5, Math::round(this.gdObject.height * sy));
                    } else if (int(this.panelMargins_GDGameLayer.length()) > 0) {
                        image.panel(graphics, x, y, this.gdObject.width, this.gdObject.height, this.panelMargins_GDGameLayer, this.panelTiled_GDGameLayer);
                    } else if (this.tiledImage) {
                        auto jo6 = int(jdoubleToInt(Math::floor(this.textureOffsetX))); image.tile(graphics, x, y, this.gdObject.width, this.gdObject.height, jo6, int(jdoubleToInt(Math::floor(this.textureOffsetY))), int(jdoubleToInt(this.gdObject.opacity)));
                    } else {
                        int rgb = (this.gdObject.basicColor is BasicColorFactory::getInstance().NULL_COLOR ? int(0xffffff) : this.gdObject.basicColor.intValue() & int(0xffffff));
                        int opacity = Math::max(0, Math::min(255, int(jdoubleToInt(this.gdObject.opacity))));
                        if (this.worldImage is this.gdObject.sharedFrame && int(this.worldImage.length()) > 0 && palette is GDRecolorizer::EMPTY && rgb == int(0xffffff) && opacity == 255 && int(this.gdObject.Angle()) == 0 && this.gdObject.width == image.getSource().getWidth() && this.gdObject.height == image.getSource().getHeight()) {
                            graphics.drawImage(image.getSource(), x, y, Graphics::LEFT | Graphics::TOP);
                        } else {
                            auto jo7 = x - this.skeleton.offsetX(this.gdObject.width); image.draw(graphics, jo7, y - this.skeleton.offsetY(this.gdObject.height), this.gdObject.Angle(), this.gdObject.width, this.gdObject.height, opacity << 24 | rgb);
                        }
                    }
                } else if (this.bitmapText is GDBitmapText::EMPTY) {
                    if (this.centeredTextBox_GDGameLayer) {
                        TextInterface@ text = cast<TextInterface>(this.initIndexedAnimationInterfaceArrayP[0]);
                        int textX = x + (this.gdObject.width - text.getWidth()) / 2;
                        int textY = y - text.getFontHeight() / 2;
                        this.indexedAnimationInterfaceArrayP[this.gdObject.animation].paintXY(spriteGraphics, textX, textY);
                    } else if (this.spriteRasterWidth_GDGameLayer > 0) {
                        int width = this.gdObject.width;
                        int height = this.gdObject.height;
                        int left = spriteGraphics.getClipX();
                        int top = spriteGraphics.getClipY();
                        int clipWidth = spriteGraphics.getClipWidth();
                        int clipHeight = spriteGraphics.getClipHeight();
                        int saved = projection.clipViewport(spriteGraphics, x, y, width, height);
                        {
                            Throwable@ jfinally3;
                            try {
                            bool transformed = projection.viewport(spriteGraphics, x, y, (float(this.spriteRasterWidth_GDGameLayer) == 0 ? jdiv(float(this.spriteRasterWidth_GDGameLayer), float(width)) : float(width) / float(this.spriteRasterWidth_GDGameLayer)), (float(this.spriteRasterHeight_GDGameLayer) == 0 ? jdiv(float(this.spriteRasterHeight_GDGameLayer), float(height)) : float(height) / float(this.spriteRasterHeight_GDGameLayer)));
                            this.indexedAnimationInterfaceArrayP[this.gdObject.animation].paintXY(spriteGraphics, (transformed ? 0 : x), (transformed ? 0 : y));
                            } catch {
                                @jfinally3 = jcatch();
                            }
                            projection.restoreViewport(spriteGraphics, saved, left, top, clipWidth, clipHeight);
                            if (jfinally3 !is null) { jthrow(jfinally3); }
                        }
                    } else {
                        this.indexedAnimationInterfaceArrayP[this.gdObject.animation].paintXY(spriteGraphics, x, y);
                    }
                    this.primitiveDrawing.paintXY(graphics, x, y);
                } else if (0 < this.gdObject.opacity) {
                    this.bitmapText.paint(graphics, x, y);
                }
                } catch {
                    @jfinally2 = jcatch();
                } if (!jfdone2) {
                if (fade) {
                    projection.endOpacity(graphics, previousAlpha);
                }
                if (this.sliderAngle_GDGameLayer != 0 || this.mirrored_GDGameLayer || zoom != 1.0) {
                    projection.transform(graphics, 1.0);
                } }
                if (jfinally2 !is null) { jthrow(jfinally2); }
            }
            if (this.titleMenu !is GDTitleMenu::EMPTY) {
                this.titleMenu.paint(graphics, x, y);
            }
            if (this.dialog !is GDSettingsDialog::EMPTY) {
                this.dialog.paint(graphics, x, y);
            }
            if (this.shop !is GDShopDialog::EMPTY) {
                this.shop.paint(graphics, x, y);
            }
            if (!this.floatingLabel.isEmpty()) {
                GDShopDialog::paintNotice(graphics, x, y, this.floatingLabel);
            }
            if (this.selector !is GDLevelSelector::NONE) {
                this.selector.paint(graphics, x, y);
            }
            if (this.minimap !is GDMinimap::NONE) {
                this.minimap.paint(graphics, x, y);
            }
            if (!captured && !AndroidUtil::isAndroid() && this.bitmapText is GDBitmapText::EMPTY && int(this.worldImage.length()) == 0) {
                this.paintDebug(graphics);
            }
        } catch {
            Throwable@ jex1 = jcatch();
            if (cast<Exception>(jex1) !is null) {
                Exception@ e = cast<Exception>(jex1);
            this.logUtil.put(this.commonStrings.EXCEPTION, this, "paint", e);
            }
            else { jthrow(jex1); }
        }
    }
    

    void paintThreed(Graphics@ graphics)
    {
        if (!this.sceneLayerVisible) {
            return;
        }
        try {
            ViewPositionBase@ viewPosition = this.getViewPosition();
            int x = viewPosition.getX() - this.viewOriginX;
            int y = viewPosition.getY() - this.viewOriginY;
            int z = viewPosition.getZ();
            this.indexedAnimationInterfaceArrayP[this.gdObject.animation].paintThreedXYZ(graphics, x, y, z);
            this.primitiveDrawing.paintThreedXYZ(graphics, x, y, z);
        } catch {
            Throwable@ jex4 = jcatch();
            if (cast<Exception>(jex4) !is null) {
                Exception@ e = cast<Exception>(jex4);
            this.logUtil.put(this.commonStrings.EXCEPTION, this, "paintThreed", e);
            }
            else { jthrow(jex4); }
        }
    }
    

    void paintPoints(Graphics@ graphics)
    {
    }
    

    void paintAngle(int16 angle, Graphics@ graphics)
    {
        int adjustedAngle = int(angle);
    }
    

    void paintDebug(Graphics@ graphics)
    {
        if (!this.sceneLayerVisible) {
            return;
        }
        MultiPlayerGameLayer::paintDebug(graphics);
        this.getCollidableInferface().paint(this, graphics);
    }
    

    void setBasicColor(BasicColor@ basicColor)
    {
        this.initIndexedAnimationInterfaceArrayP[0].setBasicColorP(basicColor);
    }
    

    void setBackgroundBasicColor(BasicColor@ basicColor)
    {
        this.initIndexedAnimationInterfaceArrayP[0].setBackgroundBasicColorP(basicColor);
    }
    

    void setText(int value)
    {
        this.setText(Integer::toString(value));
    }
    

    void setText(string text)
    {
        TextInterface@ textInterface = (cast<TextInterface>(this.initIndexedAnimationInterfaceArrayP[0]));
        if (text.isEmpty()) {
            textInterface.setTextWithOnMeasure(this.stringUtil.EMPTY_STRING, this.textChangeListener_GDGameLayer);
        } else {
            textInterface.setTextWithOnMeasure(text, this.textChangeListener_GDGameLayer);
        }
    }
    

    void onMeasure()
    {
        jthrow(RuntimeException().jinit_RuntimeException());
    }
    

    string Text()
    {
        if (this.textEntryActive) {
            return this.textEntryValue;
        }
        TextInterface@ textInterface = (cast<TextInterface>(this.initIndexedAnimationInterfaceArrayP[0]));
        return textInterface.getText();
    }
    

    GDTwodBehavior@ getDimensionalBehavior()
    {
        return this.dimensionalBehavior_GDGameLayer;
    }
    

    void setValue(int value)
    {
        jthrow(RuntimeException().jinit_RuntimeException());
    }
    

    int Value()
    {
        jthrow(RuntimeException().jinit_RuntimeException());
        return 0;
    }
    

    void toStringAppend(StringMaker@ stringBuffer)
    {
        MultiPlayerGameLayer::toStringAppend(stringBuffer);
        if (this.dimensionalBehavior_GDGameLayer !is null) {
            this.dimensionalBehavior_GDGameLayer.getAnimationBehavior().toString(this.gdObject, stringBuffer);
        }
        stringBuffer.append(this.gdObject.toString());
    }
    

    string toString()
    {
        StringMaker@ stringBuffer = StringMaker().jinit_StringMaker();
        this.toStringAppend(stringBuffer);
        return stringBuffer.toString();
    }
}

namespace GDGameLayer
{

    RotationAnimation@[]@ jarrayCast_RotationAnimation_IndexedAnimation(IndexedAnimation@[]@ source)
    {
        if (source is null) { return null; }
        RotationAnimation@[]@ result = array<RotationAnimation@>(source.length());
        for (uint i = 0; i < source.length(); i++) { @result[i] = cast<RotationAnimation>(source[i]); }
        return result;
    }
    const string HACK_ANIMATION_NAME = "ttack";
    const int MAX_ANDROID_SPRITE_EDGE = 2048;

    bool jclinitDone;
    void jclinit()
    {
        if (jclinitDone) { return; }
        jclinitDone = true;
        
        @jcell_NO_TILE_SURFACES = array<int>(0);
        @jcell_NO_WORLD_IMAGE = array<GDWorldImage@>(0);
        @jcell_SHARED_FRAME_FACTORY = array<AnimationInterfaceFactoryInterface@> = {NullRotationAnimationFactory::getFactoryInstance()};
        @jcell_NO_EMITTERS = array<GDParticleEmitter@>(0);
        
    }

    int[]@ jcell_NO_TILE_SURFACES;
    int[]@ get_NO_TILE_SURFACES() property { jclinit(); return jcell_NO_TILE_SURFACES; }
    void set_NO_TILE_SURFACES(int[]@ value) property { jclinit(); @jcell_NO_TILE_SURFACES = value; }

    GDWorldImage@[]@ jcell_NO_WORLD_IMAGE;
    GDWorldImage@[]@ get_NO_WORLD_IMAGE() property { jclinit(); return jcell_NO_WORLD_IMAGE; }
    void set_NO_WORLD_IMAGE(GDWorldImage@[]@ value) property { jclinit(); @jcell_NO_WORLD_IMAGE = value; }

    AnimationInterfaceFactoryInterface@[]@ jcell_SHARED_FRAME_FACTORY;
    AnimationInterfaceFactoryInterface@[]@ get_SHARED_FRAME_FACTORY() property { jclinit(); return jcell_SHARED_FRAME_FACTORY; }
    void set_SHARED_FRAME_FACTORY(AnimationInterfaceFactoryInterface@[]@ value) property { jclinit(); @jcell_SHARED_FRAME_FACTORY = value; }

    GDParticleEmitter@[]@ jcell_NO_EMITTERS;
    GDParticleEmitter@[]@ get_NO_EMITTERS() property { jclinit(); return jcell_NO_EMITTERS; }
    void set_NO_EMITTERS(GDParticleEmitter@[]@ value) property { jclinit(); @jcell_NO_EMITTERS = value; }
    

    int rectangleCoordinate(BasicArrayList@ owners, string property)
    {
        if (owners.size() == 0) {
            return 0;
        }
        GDGameLayer@ owner = cast<GDGameLayer>(owners.get(0));
        return int(Math::round(owner.rectanglePath.value(property)));
    }
}

class GDGameLayer_MoveProcessor : Processor
{
    GDGameLayer@ jouter_GDGameLayer_MoveProcessor;
    GDGameLayer@ gameLayer_MoveProcessor;
        

        GDGameLayer_MoveProcessor@ jinit_GDGameLayer_MoveProcessor(GDGameLayer@ jouter, GDGameLayer@ gameLayer)
        {
            @this.jouter_GDGameLayer_MoveProcessor = jouter;
            this.jinit_Processor();
            @this.gameLayer_MoveProcessor = gameLayer;
            return this;
        }
        

        void processt(int64 timeDelta)
        {
            this.gameLayer_MoveProcessor.move();
        }
}

class GDGameLayer_MoveAndUpdateProcessor : Processor
{
    GDGameLayer@ jouter_GDGameLayer_MoveAndUpdateProcessor;
    GDGameLayer@ gameLayer_MoveProcessor;
        

        GDGameLayer_MoveAndUpdateProcessor@ jinit_GDGameLayer_MoveAndUpdateProcessor(GDGameLayer@ jouter, GDGameLayer@ gameLayer)
        {
            @this.jouter_GDGameLayer_MoveAndUpdateProcessor = jouter;
            this.jinit_Processor();
            @this.gameLayer_MoveProcessor = gameLayer;
            return this;
        }
        

        void processt(int64 timeDelta)
        {
            this.gameLayer_MoveProcessor.move();
            this.gameLayer_MoveProcessor.updateGDObject(timeDelta);
        }
}

class GDGameLayer_GDTextChangeListener : TextChangeListener
{
    GDGameLayer@ jouter_GDGameLayer_GDTextChangeListener;
    GDGameLayer@ gameLayer_MoveProcessor;
        

        GDGameLayer_GDTextChangeListener@ jinit_GDGameLayer_GDTextChangeListener(GDGameLayer@ jouter, GDGameLayer@ gameLayer)
        {
            @this.jouter_GDGameLayer_GDTextChangeListener = jouter;
            this.jinit_TextChangeListener();
            @this.gameLayer_MoveProcessor = gameLayer;
            return this;
        }
        

        void onMeasure()
        {
            if (!this.gameLayer_MoveProcessor.centeredTextBox_GDGameLayer) {
                this.gameLayer_MoveProcessor.onMeasure();
            }
        }
}

