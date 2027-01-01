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

using System;
using System.Linq;
using GL = javax.microedition.khronos.opengles.GL;
using Graphics = javax.microedition.lcdui.Graphics;
using AndroidUtil = org.allbinary.AndroidUtil;
using GDPathMotion = org.allbinary.game.canvas.GDPathMotion;
using GDTitleMenu = org.allbinary.game.canvas.GDTitleMenu;
using GDUpgradePicker = org.allbinary.game.canvas.GDUpgradePicker;
using GDGamepadTester = org.allbinary.game.canvas.GDGamepadTester;
using GDWeaponHud = org.allbinary.game.canvas.GDWeaponHud;
using GDCharacterSelector = org.allbinary.game.canvas.GDCharacterSelector;
using GDQuestUI = org.allbinary.game.canvas.GDQuestUI;
using GDGameOverDialog = org.allbinary.game.canvas.GDGameOverDialog;
using GDDialogueBox = org.allbinary.game.canvas.GDDialogueBox;
using GDFlashTransition = org.allbinary.game.canvas.GDFlashTransition;
using GDRecolorizer = org.allbinary.game.canvas.GDRecolorizer;
using GDSettingsDialog = org.allbinary.game.canvas.GDSettingsDialog;
using GDShopDialog = org.allbinary.game.canvas.GDShopDialog;
using NullGraphics = javax.microedition.lcdui.NullGraphics;
using Animation = org.allbinary.animation.Animation;
using AnimationInterfaceFactoryInterface = org.allbinary.animation.AnimationInterfaceFactoryInterface;
using BasicAnimationInterfaceFactoryInterface = org.allbinary.animation.BasicAnimationInterfaceFactoryInterface;
using IndexedAnimation = org.allbinary.animation.IndexedAnimation;
using IndexedAnimationBehavior = org.allbinary.animation.IndexedAnimationBehavior;
using NullIndexedAnimationFactory = org.allbinary.animation.NullIndexedAnimationFactory;
using NullRotationAnimationFactory = org.allbinary.animation.NullRotationAnimationFactory;
using RotationAnimation = org.allbinary.animation.RotationAnimation;
using CustomTextBoxIndexedAnimationFactory = org.allbinary.animation.text.CustomTextBoxIndexedAnimationFactory;
using TextChangeListener = org.allbinary.animation.text.TextChangeListener;
using Processor = org.allbinary.canvas.Processor;
using CombatBaseBehavior = org.allbinary.game.combat.CombatBaseBehavior;
using DamageableBaseBehavior = org.allbinary.game.combat.damage.DamageableBaseBehavior;
using GDDestroyableSimpleBehavior = org.allbinary.game.combat.destroy.GDDestroyableSimpleBehavior;
using GDObject = org.allbinary.game.layout.GDObject;
using GDVideoTimeline = org.allbinary.game.layout.GDVideoTimeline;
using Group = org.allbinary.game.identification.Group;
using MultiPlayerGameLayer = org.allbinary.game.multiplayer.layer.MultiPlayerGameLayer;
using RemoteInfo = org.allbinary.game.multiplayer.layer.RemoteInfo;
using VelocityProperties = org.allbinary.game.physics.velocity.VelocityProperties;
using DragVelocityBehavior = org.allbinary.game.physics.velocity.DragVelocityBehavior;
using VelocityBehaviorBase = org.allbinary.game.physics.velocity.VelocityBehaviorBase;
using Rectangle = org.allbinary.graphics.Rectangle;
using BasicColor = org.allbinary.graphics.color.BasicColor;
using OpenGLSurfaceChangedInterface = org.allbinary.image.opengles.OpenGLSurfaceChangedInterface;
using StringMaker = org.allbinary.logic.@string.StringMaker;
using ScaleFactorFactory = org.allbinary.logic.math.ScaleFactorFactory;
using StringUtil = org.allbinary.logic.@string.StringUtil;
using FrameUtil = org.allbinary.math.FrameUtil;
using ScaleProperties = org.allbinary.media.ScaleProperties;
using BasicArrayList = org.allbinary.util.BasicArrayList;
using BasicArrayListD = org.allbinary.util.BasicArrayListD;
using ViewPosition = org.allbinary.view.ViewPosition;
using ViewPositionBase = org.allbinary.view.ViewPositionBase;
using TextInterface = org.allbinary.animation.text.TextInterface;
using BasicColorFactory = org.allbinary.graphics.color.BasicColorFactory;

namespace org.allbinary.game.layer;

public class GDGameLayer : MultiPlayerGameLayer
{
    public readonly StringUtil stringUtil;
    public readonly FrameUtil frameUtil;
    private const string HACK_ANIMATION_NAME = "ttack";
    private readonly ScaleFactorFactory scaleFactorFactory;
    public readonly int SCALE_FACTOR;
    public readonly int SCALE_FACTOR2;
    public readonly int quarterWidth;
    public readonly int quarterHeight;
    public readonly CombatBaseBehavior combatBaseBehaviorP;
    public readonly IndexedAnimation[] initIndexedAnimationInterfaceArrayP;
    public IndexedAnimation[] indexedAnimationInterfaceArrayP;
    private readonly ResetAnimationBehavior resetAnimationBehavior = null;
    public readonly VelocityProperties velocityInterface;
    public long realX = 0L;
    public long realY = 0L;
    private readonly GDTwodBehavior dimensionalBehavior;
    public readonly BasicArrayList gameLayerList;
    public readonly BasicArrayList gameLayerDestroyedList;
    public readonly BasicArrayList behaviorList;
    public readonly Rectangle[][] rectangleArrayOfArrays;
    public readonly BasicArrayList linkedGDGameLayerList;
    public static readonly int[] NO_TILE_SURFACES = new int[0];
    public int[] tileSurfaces;
    private GDGameLayer spriteMask;
    private bool maskSource = false;
    private int assignment = 0;
    private int maskAssignment = 0;
    public virtual void clipToSprite(GDGameLayer source, double anchorX, double anchorY)
    {
        if (source == this) {
            return;
        }
        this.spriteMask = source;
        this.maskAssignment = source.assignment;
        source.maskSource = true;
        source.gdObject.maskAnchorX = anchorX;
        source.gdObject.maskAnchorY = anchorY;
    }

    public GDBitmapText bitmapText;
    public GDRectanglePath rectanglePath;
    public GDStrokeSurface strokeSurface;
    public virtual void initPathDrawing(bool absolute, int fill, int outline, int thickness)
    {
        this.initPathDrawing(absolute, fill, outline, thickness, true);
    }

    public virtual void initPathDrawing(bool absolute, int fill, int outline, int thickness, bool clearBetweenFrames)
    {
        GDPrimitiveDrawing drawing = new GDPrimitiveDrawing();
        drawing.clearBetweenFrames = clearBetweenFrames;
        drawing.absolute = absolute;
        drawing.color(true, fill);
        drawing.color(false, outline);
        drawing.outlineSize = thickness;
        this.primitiveDrawing = drawing;
    }

    public virtual void initRectanglePath(double width, double height, double horizontal, double vertical, bool clockwise, string corner, string easing)
    {
        this.rectanglePath = new GDRectanglePath(this, width, height, horizontal, vertical, clockwise, corner, easing);
    }

    // throws Exception
    public static int rectangleCoordinate(BasicArrayList owners, string property)
    {
        if (owners.size() == 0) {
            return 0;
        }
        GDGameLayer owner = ((GDGameLayer) owners.get(0));
        return ((int) global::java.lang.JavaMath.round(owner.rectanglePath.value(property)));
    }

    public GDAbilityBar abilities;
    // throws Exception
    public virtual void initAbilityBar(string atlas, string names, int width, int height, int x, int y, int size, int spacing, bool vertical, bool keys)
    {
        this.abilities = new GDAbilityBar(atlas, names, width, height, x, y, size, spacing, vertical, keys);
        this.gdObject.updateSize(width, height);
        this.setWidth(width);
        this.setHeight(height);
    }

    private double scoreField = 0.0;
    public GDViewControl viewControl;
    public virtual GDViewControl control()
    {
        if (this.viewControl == GDViewControl.EMPTY) {
            this.viewControl = new GDViewControl();
        }
        return this.viewControl;
    }

    public GDMarchingField field;
    public GDMarchingField fieldMask;
    public virtual void initField(int width, int height, int cellWidth, int cellHeight)
    {
        this.field = new GDMarchingField(width, height, cellWidth, cellHeight);
    }

    private int barMaximum = 0;
    private double barValueField = 0.0;
    // throws Exception
    public virtual void initResourceBar(int maximum, double value)
    {
        this.barMaximum = maximum;
        this.setBarValue(value);
    }

    public virtual double barValue()
    {
        return this.barValueField;
    }

    // throws Exception
    public virtual void setBarValue(double value)
    {
        this.barValueField = Math.Max(0, Math.Min(value, this.barMaximum));
        int frame = ((int) global::java.lang.JavaMath.round(this.barValueField));
        if (this.gdObject.setAnimationByIndex(frame)) {
            this.resetAnimation();
        }
    }

    public virtual double score()
    {
        return this.scoreField;
    }

    public virtual void setScore(double value)
    {
        this.scoreField = value;
        this.bitmapText.setText("@" + JavaText.of(((value == ((double) (((long) value))) ? (((long) value)).ToString() : JavaText.valueOf(value)))));
    }

    // throws Exception
    public virtual void initScore(string asset, string metrics, int width, int height, int rgb, double value)
    {
        this.initBitmapText(asset, metrics, 1.0, 0, 0xffffff, "");
        this.bitmapText.colorGlyphs("0123456789-.", rgb);
        this.gdObject.updateSize(width, height);
        this.setWidth(width);
        this.setHeight(height);
        this.setScore(value);
    }

    public GDScrollView scrollView;
    public GDButtonEffect buttonEffect;
    // throws Exception
    public virtual void initScrollView(string asset, int width, int height, int track, int thumb)
    {
        this.scrollView = new GDScrollView(asset, width, height, track, thumb);
        this.gdObject.updateSize(width, height);
        this.setWidth(width);
        this.setHeight(height);
    }

    private GDRichText styledText;
    public virtual GDRichText textStyle()
    {
        if (this.styledText == GDRichText.NONE) {
            this.styledText = new GDRichText();
        }
        return this.styledText;
    }

    public virtual void setTextGeometry(int width, int height)
    {
        this.gdObject.updateSize(width, height);
        this.setWidth(width);
        this.setHeight(height);
    }

    // throws Exception
    public virtual void initBitmapText(string image, string metrics, double scale, int wrap, int tint, string initial)
    {
        if (this.bitmapText == GDBitmapText.EMPTY) {
            this.bitmapText = new GDBitmapText(image, metrics, scale, wrap, tint, initial);
        }
    }

    public GDPathMotion pathOverlay;
    private static readonly GDWorldImage[] NO_WORLD_IMAGE = new GDWorldImage[0];
    private static readonly AnimationInterfaceFactoryInterface[] SHARED_FRAME_FACTORY = new AnimationInterfaceFactoryInterface[] { NullRotationAnimationFactory.getFactoryInstance() };
    private static readonly GDParticleEmitter[] NO_EMITTERS = new GDParticleEmitter[0];
    public GDParticleEmitter[] emitters;
    public bool tiledImage = false;
    private bool mirrored = false;
    // throws Exception
    public virtual void reflect(GDGameLayer source, int x, int y, int opacity)
    {
        this.mirrored = true;
        GDObject original = source.gdObject;
        this.gdObject.zOrder = original.zOrder - 1;
        this.setPosition(x, y, this.gdObject.zOrder);
        this.gdObject.opacity = Math.Max(0, Math.Min(255, opacity));
        this.gdObject.scaleX = original.scaleX;
        if (original.animation < this.initIndexedAnimationInterfaceArrayP.Length) {
            this.gdObject.animation = original.animation;
            this.initIndexedAnimationInterfaceArrayP[original.animation].setFrame(source.initIndexedAnimationInterfaceArrayP[original.animation].getFrame());
        }
        this.gdObject.setAngle(((short) (-original.Angle())), this);
        this.updateGDObject(0);
    }

    private int unitWidth = 0;
    private int fullWidth = 0;
    public virtual void configureUnits(int unitWidth, int width, int height)
    {
        if (this.unitWidth == 0) {
            this.unitWidth = unitWidth;
            this.fullWidth = width;
            this.gdObject.updateSize(width, height);
        }
    }

    public virtual void setUnits(double value)
    {
        if (this.unitWidth > 0) {
            this.gdObject.updateSize(((int) Math.Max(0, Math.Min(this.fullWidth, value * ((double) this.unitWidth)))), this.gdObject.height);
        }
    }

    private int[] panelMargins;
    private bool panelTiled = false;
    public virtual void configurePanel(int left, int top, int right, int bottom, bool tiled)
    {
        if (this.panelMargins.Length == 0) {
            this.panelMargins = new int[] { left, top, right, bottom };
            this.panelTiled = tiled;
        }
    }

    public double textureOffsetX = 0.0;
    public double textureOffsetY = 0.0;
    public GDWorldImage[] worldImage;
    public GDRecolorizer recolorizer;
    public GDSkeletalSprite skeleton;
    public GDTiledScene tiledScene;
    public GDMutableGrid grid;
    // throws Exception
    public virtual void initGrid(string image, string atlas, int columns, int rows, int size, string cells, string solid)
    {
        this.worldImage = new GDWorldImage[] { new GDWorldImage(image) };
        this.grid = new GDMutableGrid(this, atlas, columns, rows, size, cells, solid);
    }

    // throws Exception
    public virtual void initTiledScene(string image, string map, string mode, int index, double fps, double speed)
    {
        this.worldImage = new GDWorldImage[] { new GDWorldImage(image) };
        this.tiledScene = new GDTiledScene(map, mode, index, fps, speed);
    }

    private bool pathFrameField = false;
    private double pathOriginX = 0.0;
    private double pathOriginY = 0.0;
    private bool hasPathBoxField = false;
    private double pathLeft = 0.0;
    private double pathTop = 0.0;
    private double pathRight = 0.0;
    private double pathBottom = 0.0;
    public virtual void pathBox(int x1, int y1, int x2, int y2)
    {
        double sx = JavaOps.abs(this.gdObject.scaleX);
        double sy = JavaOps.abs(this.gdObject.scaleY);
        this.pathLeft = (Math.Min(x1, x2) - this.pathOriginX) * sx;
        this.pathTop = (Math.Min(y1, y2) - this.pathOriginY) * sy;
        this.pathRight = (Math.Max(x1, x2) - this.pathOriginX) * sx;
        this.pathBottom = (Math.Max(y1, y2) - this.pathOriginY) * sy;
        this.hasPathBoxField = true;
    }

    public virtual bool hasPathBox()
    {
        return this.hasPathBoxField && this.gdObject.Angle() == 0;
    }

    public virtual bool pathContact(GDGameLayer other)
    {
        return this.getXP() + this.pathRight >= other.getXP() + other.pathLeft && other.getXP() + other.pathRight >= this.getXP() + this.pathLeft && this.getYP() + this.pathBottom >= other.getYP() + other.pathTop && other.getYP() + other.pathBottom >= this.getYP() + this.pathTop;
    }

    public virtual bool hasPathOrigin()
    {
        return this.pathFrameField && (this.pathOriginX != 0.0 || this.pathOriginY != 0.0);
    }

    public virtual int spriteOriginX()
    {
        return ((int) global::java.lang.JavaMath.round(this.pathOriginX * JavaOps.abs(this.gdObject.scaleX)));
    }

    public virtual int spriteOriginY()
    {
        return ((int) global::java.lang.JavaMath.round(this.pathOriginY * JavaOps.abs(this.gdObject.scaleY)));
    }

    public virtual bool pathContains(int x, int y)
    {
        double sx = JavaOps.abs(this.gdObject.scaleX);
        double sy = JavaOps.abs(this.gdObject.scaleY);
        double dx = x - this.getXP() + this.pathOriginX * sx;
        double dy = y - this.getYP() + this.pathOriginY * sy;
        return dx >= 0.0 && dx < this.gdObject.width * sx && dy >= 0.0 && dy < this.gdObject.height * sy;
    }

    public virtual void pathFrame(GDWorldImage[] frame, double originX, double originY)
    {
        this.hasPathBoxField = false;
        this.worldImage = frame;
        this.pathFrameField = true;
        this.pathOriginX = originX;
        this.pathOriginY = originY;
    }

    private int sliderAngle = 0;
    public virtual void setSliderAngle(int angle)
    {
        this.sliderAngle = (GDCameraProjection.getInstance().supportsSliderRotation() ? angle : 0);
    }

    public virtual int sliderCoordinate(int x, int y, bool horizontal)
    {
        if (this.sliderAngle == 0) {
            return (horizontal ? x : y);
        }
        double centerX = (this.getXP() + this.getX2()) * 0.5;
        double centerY = (this.getYP() + this.getY2()) * 0.5;
        double angle = ((this.sliderAngle) * 0.017453292519943295);
        double dx = ((double) x) - centerX;
        double dy = ((double) y) - centerY;
        return ((int) global::java.lang.JavaMath.round((horizontal ? JavaOps.plus(centerX + dx * Math.Cos(angle), dy * Math.Sin(angle)) : JavaOps.plus(centerY - dx * Math.Sin(angle), dy * Math.Cos(angle)))));
    }

    public int viewOriginX = 0;
    public GDRenderView renderView;
    public GDLightMap lightMap;
    public GDLevelSelector selector;
    // throws Exception
    public virtual void initSelector(string resource, int total, int unlocked, bool showStars, int[] positions)
    {
        if (this.selector == GDLevelSelector.NONE) {
            this.selector = new GDLevelSelector(resource, total, unlocked, showStars, positions);
        }
    }

    public GDMinimap minimap;
    public GDChatBubble chatBubble;
    public virtual void beginMap(bool follow, bool round, bool rotate, double padding, double range, double speed, double left, double top, double areaWidth, double areaHeight, int shiftX, int shiftY, long elapsed)
    {
        if (this.minimap == GDMinimap.NONE) {
            this.minimap = new GDMinimap();
        }
        this.minimap.begin(this, follow, round, rotate, padding, range, speed, left, top, areaWidth, areaHeight, shiftX, shiftY, elapsed);
    }

    public int viewOriginY = 0;
    public double viewZoom;
    private const int MAX_ANDROID_SPRITE_EDGE = 2048;
    private readonly int spriteRasterWidth = 0;
    private readonly int spriteRasterHeight = 0;
    private bool projectWidth;
    public GDTitleMenu titleMenu;
    public GDUpgradePicker upgradePicker;
    public GDGamepadTester[] gamepadTester;
    public GDWeaponHud weaponHud;
    public GDCharacterSelector characterSelector;
    public GDQuestUI.Panel questPanel;
    public virtual void configureCharacterSelector(string[] labels, int[] bounds, string[][] animations)
    {
        this.gdObject.updateSize(bounds[0], bounds[1]);
        this.updateSize();
        this.characterSelector = new GDCharacterSelector(labels, bounds, animations);
    }

    public virtual void configureWeaponHud(int width, int height, bool hotkeys)
    {
        this.gdObject.width = width;
        this.gdObject.height = height;
        this.weaponHud = new GDWeaponHud(width, height, hotkeys);
    }

    public GDGameOverDialog gameOverDialog;
    public GDDialogueBox dialogueBox;
    public GDFlashTransition[] transition;
    public virtual void configureUpgradePicker(string title, string subtitle, string rerollText, int rerolls, int spacing, bool pause, bool darken, bool escape)
    {
        this.upgradePicker = new GDUpgradePicker(title, subtitle, rerollText, rerolls, spacing, pause, darken, escape);
    }

    public GDSettingsDialog dialog;
    public GDShopDialog shop;
    public string floatingLabel;
    public bool sceneLayerVisible;
    public GDObject gdObject;
    public Animation primitiveDrawing;
    public ScalableBaseProcessor scalableProcessor;
    public class MoveProcessor : Processor
    {
        private readonly GDGameLayer outer;

        internal readonly GDGameLayer gameLayer;
        public MoveProcessor(GDGameLayer outer, GDGameLayer gameLayer)
        {
            this.outer = outer;
            this.gameLayer = gameLayer;
        }

        // throws Exception
        public override void processt(long timeDelta)
        {
            this.gameLayer.move();
        }

    }
    public class MoveAndUpdateProcessor : Processor
    {
        private readonly GDGameLayer outer;

        internal readonly GDGameLayer gameLayer;
        public MoveAndUpdateProcessor(GDGameLayer outer, GDGameLayer gameLayer)
        {
            this.outer = outer;
            this.gameLayer = gameLayer;
        }

        // throws Exception
        public override void processt(long timeDelta)
        {
            this.gameLayer.move();
            this.gameLayer.updateGDObject(timeDelta);
        }

    }
    public Processor moveProcessor;
    public Processor processor;
    public VelocityBehaviorBase velocityBehavior;
    private bool centeredTextBox = false;
    public virtual void configureCenteredText(int width, int height)
    {
        this.centeredTextBox = true;
        this.gdObject.width = width;
        this.gdObject.height = height;
        this.updateSize();
    }

    public virtual int hitTop()
    {
        return this.getYP() - ((this.centeredTextBox ? this.gdObject.height / 2 : 0));
    }

    public virtual int hitBottom()
    {
        return this.getY2() - ((this.centeredTextBox ? this.gdObject.height / 2 : 0));
    }

    // throws Exception
    public virtual void configureTextBackdrop(string resource)
    {
        GDCameraProjection.getInstance().textBackdrop(this, resource);
    }

    public class GDTextChangeListener : TextChangeListener
    {
        private readonly GDGameLayer outer;

        internal readonly GDGameLayer gameLayer;
        public GDTextChangeListener(GDGameLayer outer, GDGameLayer gameLayer)
        {
            this.outer = outer;
            this.gameLayer = gameLayer;
        }

        public override void onMeasure()
        {
            if (!this.gameLayer.centeredTextBox) {
                this.gameLayer.onMeasure();
            }
        }

    }
    private TextChangeListener textChangeListener;
    public GDGameLayer(Animation primitiveDrawing, BasicArrayList gameLayerList, BasicArrayList gameLayerDestroyedList, BasicArrayList behaviorList, VelocityProperties velocityInterface, RemoteInfo remoteInfo, Group[] groupInterface, string gdName, AnimationInterfaceFactoryInterface[] animationInterfaceFactoryInterfaceArray, BasicAnimationInterfaceFactoryInterface[] proceduralAnimationInterfaceFactoryInterfaceArray, Rectangle layerInfo, Rectangle[][] rectangleArrayOfArrays, ViewPosition viewPosition, GDObject gdObject, GDAnimationBehaviorBase animationBehavior, bool rotationAdjustment) : base(remoteInfo, groupInterface, gdName, layerInfo, viewPosition)
    {
        this.stringUtil = StringUtil.getInstance();
        this.frameUtil = FrameUtil.getInstance();
        this.scaleFactorFactory = ScaleFactorFactory.getInstance();
        this.SCALE_FACTOR = this.scaleFactorFactory.DEFAULT_SCALE_FACTOR;
        this.SCALE_FACTOR2 = this.SCALE_FACTOR * 2;
        this.quarterWidth = (this.getHalfWidth() >> 1) - 1;
        this.quarterHeight = (this.getHalfHeight() >> 1) - 1;
        this.indexedAnimationInterfaceArrayP = NullIndexedAnimationFactory.NULL_INDEXED_ANIMATION_ARRAY;
        this.linkedGDGameLayerList = new BasicArrayListD();
        this.tileSurfaces = GDGameLayer.NO_TILE_SURFACES;
        this.spriteMask = this;
        this.bitmapText = GDBitmapText.EMPTY;
        this.rectanglePath = GDRectanglePath.EMPTY;
        this.strokeSurface = GDStrokeSurface.EMPTY;
        this.abilities = GDAbilityBar.EMPTY;
        this.viewControl = GDViewControl.EMPTY;
        this.field = GDMarchingField.EMPTY;
        this.fieldMask = GDMarchingField.EMPTY;
        this.scrollView = GDScrollView.EMPTY;
        this.buttonEffect = GDButtonEffect.EMPTY;
        this.styledText = GDRichText.NONE;
        this.pathOverlay = GDPathMotion.EMPTY;
        this.emitters = GDGameLayer.NO_EMITTERS;
        this.panelMargins = new int[0];
        this.worldImage = GDGameLayer.NO_WORLD_IMAGE;
        this.recolorizer = GDRecolorizer.EMPTY;
        this.skeleton = GDSkeletalSprite.EMPTY;
        this.tiledScene = GDTiledScene.EMPTY;
        this.grid = GDMutableGrid.EMPTY;
        this.renderView = GDRenderView.EMPTY;
        this.lightMap = GDLightMap.NONE;
        this.selector = GDLevelSelector.NONE;
        this.minimap = GDMinimap.NONE;
        this.chatBubble = GDChatBubble.NONE;
        this.viewZoom = 1.0;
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
        this.moveProcessor = new MoveProcessor(this, this);
        this.processor = this.moveProcessor;
        this.velocityBehavior = DragVelocityBehavior.instance;
        this.textChangeListener = new GDTextChangeListener(this, this);
        this.timedAnimation = -1;
        this.textEntryValue = "";
        // Constructor invocation emitted in the initializer.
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
        AnimationInterfaceFactoryInterface[] factories = (this.worldImage.Length == 0 ? animationInterfaceFactoryInterfaceArray : GDGameLayer.SHARED_FRAME_FACTORY);
        int size = factories.Length;
        GDCameraProjection spriteProjection = GDCameraProjection.getInstance();
        int rasterLimit = (AndroidUtil.isAndroid() ? GDGameLayer.MAX_ANDROID_SPRITE_EDGE : int.MaxValue);
        int targetWidth = this.gdObject.Width(NullGraphics.NULL_GRAPHICS);
        int targetHeight = this.gdObject.Height(NullGraphics.NULL_GRAPHICS);
        int longestSide = Math.Max(targetWidth, targetHeight);
        if (longestSide > rasterLimit && targetWidth > 0 && targetHeight > 0) {
            this.spriteRasterWidth = Math.Max(1, unchecked(((int) (JavaOps.div(unchecked(((long) targetWidth)) * unchecked(((long) rasterLimit)), unchecked(((long) longestSide)))))));
            this.spriteRasterHeight = Math.Max(1, unchecked(((int) (JavaOps.div(unchecked(((long) targetHeight)) * unchecked(((long) rasterLimit)), unchecked(((long) longestSide)))))));
        } else {
            this.spriteRasterWidth = 0;
            this.spriteRasterHeight = 0;
        }
        for (int index = 0; index < size; index++) {
            string animationName = this.gdObject.getAnimationFromIndex(index);
            ScaleProperties scaleProperties = new ScaleProperties();
            scaleProperties.scaleX = this.gdObject.initScaleX * this.gdObject.customScale;
            scaleProperties.scaleY = this.gdObject.initScaleY * this.gdObject.customScale;
            scaleProperties.scaleWidth = (this.spriteRasterWidth > 0 ? this.spriteRasterWidth : targetWidth);
            scaleProperties.scaleHeight = (this.spriteRasterHeight > 0 ? this.spriteRasterHeight : targetHeight);
            if (this.spriteRasterWidth == 0 && animationName != StringUtil.getInstance().EMPTY_STRING && animationName.indexOf(GDGameLayer.HACK_ANIMATION_NAME) >= 0) {
                scaleProperties.shouldScale = true;
            }
            if (!(factories[index] is CustomTextBoxIndexedAnimationFactory)) {
                factories[index].setInitialScale(scaleProperties);
            }
        }
        this.initIndexedAnimationInterfaceArrayP = animationBehavior.init(this.gdObject, factories);
        foreach (IndexedAnimation animation in this.initIndexedAnimationInterfaceArrayP) {
            spriteProjection.prepareSprite(animation);
        }
        this.setIndexedAnimationInterfaceArray(this.initIndexedAnimationInterfaceArrayP);
        if (this.initIndexedAnimationInterfaceArrayP[0].getSize() >= 90 && rotationAdjustment) {
            this.resetAnimationBehavior = ResetRotationAnimationBehavior.getInstance();
        } else {
            this.resetAnimationBehavior = ResetAnimationBehavior.getInstance();
        }
        animationBehavior.add(this);
        GDTwodBehavior dimensionalBehavior = null;
        if (this.initIndexedAnimationInterfaceArrayP.Length > 0 && this.initIndexedAnimationInterfaceArrayP[0].isThreed()) {
            dimensionalBehavior = new GDThreedBehavior(animationBehavior, ((RotationAnimation[]) this.initIndexedAnimationInterfaceArrayP));
        } else {
            dimensionalBehavior = new GDTwodBehavior(animationBehavior);
        }
        this.dimensionalBehavior = dimensionalBehavior;
        this.combatBaseBehaviorP = new CombatBaseBehavior(DamageableBaseBehavior.getInstance(), new GDDestroyableSimpleBehavior(this));
        this.dimensionalBehavior.reset(this, gdObject);
        this.rectangleArrayOfArrays = rectangleArrayOfArrays;
    }

    public virtual bool hasCollisionMask()
    {
        if (this.rectangleArrayOfArrays != null && this.rectangleArrayOfArrays.Length > 0 && this.rectangleArrayOfArrays[0].Length > 0) {
            return true;
        } else {
            return false;
        }
    }

    // throws Exception
    public virtual void setGDObject(GDObject gdObject)
    {
        this.assignment++;
        this.gamepadTester = GDGamepadTester.NONE;
        this.strokeSurface = GDStrokeSurface.EMPTY;
        if (this.skeleton != GDSkeletalSprite.EMPTY) {
            this.skeleton = GDSkeletalSprite.EMPTY;
            this.worldImage = GDGameLayer.NO_WORLD_IMAGE;
        }
        this.spriteMask = this;
        this.maskSource = false;
        int size = this.initIndexedAnimationInterfaceArrayP.Length;
        for (int index = 0; index < size; index++) {
            this.resetFrameTime(this.initIndexedAnimationInterfaceArrayP[index]);
            this.initIndexedAnimationInterfaceArrayP[index].setFrame(this.frameUtil.getFrameForAngle(unchecked(((short) 0)), 1));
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

    // throws Exception
    public override void set(GL gl)
    {
        int size = this.initIndexedAnimationInterfaceArrayP.Length;
        OpenGLSurfaceChangedInterface openGLSurfaceChangedInterface = null;
        for (int index = 0; index < size; index++) {
            openGLSurfaceChangedInterface = ((OpenGLSurfaceChangedInterface) this.initIndexedAnimationInterfaceArrayP[index]);
            openGLSurfaceChangedInterface.set(gl);
        }
    }

    public virtual VelocityProperties getVelocityProperties()
    {
        return this.velocityInterface;
    }

    public virtual void setRotation(short angleAdjustment)
    {
        this.dimensionalBehavior.getAnimationBehavior().setRotation(this, angleAdjustment);
    }

    public virtual IndexedAnimation[] getInitIndexedAnimationInterfaceArray()
    {
        return this.initIndexedAnimationInterfaceArrayP;
    }

    public virtual void setIndexedAnimationInterfaceArray(IndexedAnimation[] animationInterface)
    {
        this.indexedAnimationInterfaceArrayP = animationInterface;
    }

    public virtual IndexedAnimation[] getIndexedAnimationInterfaceArray()
    {
        return this.indexedAnimationInterfaceArrayP;
    }

    public virtual IndexedAnimation getIndexedAnimationInterface()
    {
        return this.indexedAnimationInterfaceArrayP[this.gdObject.animation];
    }

    public virtual CombatBaseBehavior getCombatBaseBehavior()
    {
        return this.combatBaseBehaviorP;
    }

    // throws Exception
    public override void damage(int damage, int damageType)
    {
        this.combatBaseBehaviorP.getDamageableBaseBehavior().damage(damage, damageType);
    }

    // throws Exception
    public override int getDamage(int damageType)
    {
        return this.combatBaseBehaviorP.getDamageableBaseBehavior().getDamage(damageType);
    }

    // throws Exception
    public override bool isDestroyed()
    {
        return this.combatBaseBehaviorP.getDestroyableBaseBehavior().isDestroyed();
    }

    // throws Exception
    public virtual void setDestroyed(bool destroyed)
    {
        this.gameLayerList.remove(this);
        this.gameLayerDestroyedList.add(this);
        this.combatBaseBehaviorP.getDestroyableBaseBehavior().setDestroyed(destroyed);
    }

    public override void move()
    {
        long velocityX = this.velocityInterface.getVelocityXBasicDecimalP().getUnscaled();
        long velocityY = this.velocityInterface.getVelocityYBasicDecimalP().getUnscaled();
        this.realX = this.realX + velocityX;
        this.realY = this.realY + velocityY;
        int scaleFactorValue = this.scaleFactorFactory.DEFAULT_SCALE_VALUE;
        int x = unchecked(((int) (JavaOps.div(this.realX, unchecked(((long) scaleFactorValue))))));
        int y = unchecked(((int) (JavaOps.div(this.realY, unchecked(((long) scaleFactorValue))))));
        base.setPosition(x, y, this.z);
    }

    public virtual int isMovingX()
    {
        return ((int) (JavaOps.div(this.velocityInterface.getVelocityXBasicDecimalP().getScaled(), this.SCALE_FACTOR)));
    }

    public virtual int isMovingY()
    {
        return ((int) (JavaOps.div(this.velocityInterface.getVelocityYBasicDecimalP().getScaled(), this.SCALE_FACTOR)));
    }

    public override void setPosition(int x, int y, int z)
    {
        base.setPosition(x, y, z);
        int scaleFactorValue = ScaleFactorFactory.getInstance().DEFAULT_SCALE_VALUE;
        this.realX = unchecked(((long) (x * scaleFactorValue)));
        this.realY = unchecked(((long) (y * scaleFactorValue)));
    }

    public virtual void AddForceUsingPolarCoordinates(double angle, double length, double clearing)
    {
        this.AddForceUsingPolarCoordinates(((float) angle), ((float) length), ((float) clearing));
    }

    public virtual void AddForceUsingPolarCoordinates(float angle, float length, float clearing)
    {
        short adjustedAngle = ((short) angle);
        while (unchecked(((int) adjustedAngle)) > 359) {
            adjustedAngle -= unchecked((short) (360));
        }
        while (unchecked(((int) adjustedAngle)) < 0) {
            adjustedAngle += unchecked((short) (360));
        }
        this.gdObject.forceAngle = unchecked(((int) adjustedAngle));
        this.velocityInterface.setVelocityi(((long) length) * unchecked(((long) this.SCALE_FACTOR2)), unchecked(((int) adjustedAngle)), 0);
        if (clearing == 1f) {
            if (this.processor == this.moveProcessor) {
                this.processor = new MoveAndUpdateProcessor(this, this);
            }
        }
    }

    public virtual int linearVelocityAngle()
    {
        long vx = this.getVelocityProperties().getVelocityXBasicDecimalP().getUnscaled();
        long vy = this.getVelocityProperties().getVelocityYBasicDecimalP().getUnscaled();
        return ((int) global::java.lang.JavaMath.round(((Math.Atan2(vy, vx)) * 57.29577951308232)));
    }

    public virtual void StopForce()
    {
        this.velocityInterface.setVelocityi(0, 0, 0);
    }

    public virtual void AddForce(double x, double y)
    {
        this.AddForce(((int) global::java.lang.JavaMath.round(x)), ((int) global::java.lang.JavaMath.round(y)));
    }

    public virtual void AddForce(int x, int y)
    {
        this.velocityInterface.getVelocityXBasicDecimalP().setint(x * this.SCALE_FACTOR2);
        this.velocityInterface.getVelocityYBasicDecimalP().setint(y * this.SCALE_FACTOR2);
    }

    private int placementX = 0;
    private int placementY = 0;
    private bool hasPlacement = false;
    public virtual void rememberPlacement()
    {
        this.placementX = this.gdObject.xP;
        this.placementY = this.gdObject.yP;
        this.hasPlacement = true;
    }

    public virtual void restorePlacement()
    {
        if (this.titleMenu != GDTitleMenu.EMPTY) {
            this.titleMenu.reset(this);
        }
        if (this.upgradePicker != GDUpgradePicker.EMPTY) {
            this.upgradePicker.reset();
        }
        if (this.characterSelector != GDCharacterSelector.EMPTY) {
            this.characterSelector.reset();
        }
        if (this.gameOverDialog != GDGameOverDialog.EMPTY) {
            this.gameOverDialog.reset();
        }
        if (this.dialogueBox != GDDialogueBox.EMPTY) {
            this.dialogueBox.reset();
        }
        this.transition = GDFlashTransition.NONE;
        this.textEntryActive = false;
        this.textEntryValue = "";
        if (this.dialog != GDSettingsDialog.EMPTY) {
            this.dialog.reset(this);
        }
        if (this.shop != GDShopDialog.EMPTY) {
            this.shop.reset(this);
        }
        this.floatingLabel = "";
        if (this.hasPlacement) {
            this.gdObject.setX(this.placementX);
            this.gdObject.setY(this.placementY);
            this.updatePosition();
        }
    }

    public virtual void updatePosition()
    {
        this.setPosition(this.gdObject.xP, this.gdObject.yP, this.gdObject.zOrder);
    }

    public virtual void updateSize()
    {
        this.setWidth(this.gdObject.width);
        this.setHeight(this.gdObject.height);
    }

    // throws Exception
    public virtual void process(long timeDelta)
    {
        this.processor.processt(timeDelta);
    }

    public virtual void updateGDObject(long timeDelta)
    {
        this.gdObject.setX(this.x);
        this.gdObject.setY(this.y);
        this.updateRotation(timeDelta);
        int opacity = ((int) this.gdObject.opacity);
        if (opacity < 0) {
            opacity = 0;
        }
        int size = this.initIndexedAnimationInterfaceArrayP.Length;
        for (int index = 0; index < size; index++) {
            this.initIndexedAnimationInterfaceArrayP[index].setAlpha(opacity);
            this.scalableProcessor.process(this, this.initIndexedAnimationInterfaceArrayP[index]);
            if (this.gdObject.basicColor != BasicColorFactory.getInstance().NULL_COLOR) {
                this.initIndexedAnimationInterfaceArrayP[index].changeBasicColor(this.gdObject.basicColor);
            }
        }
    }

    // throws Exception
    public virtual bool hasAnimationEnded()
    {
        IndexedAnimation current = this.initIndexedAnimationInterfaceArrayP[this.gdObject.animation];
        return GDIndividualAnimationBehavior.hasAnimationEnded(current);
    }

    private void resetFrameTime(IndexedAnimation animation)
    {
        if (animation.getAnimationBehavior() is IndexedAnimationBehavior) {
            IndexedAnimationBehavior behavior = ((IndexedAnimationBehavior) animation.getAnimationBehavior());
            behavior.elapsedTime = 0;
        }
    }

    private int timedAnimation;
    public bool animationPaused;
    private int pausedFrame = 0;
    public virtual void pauseAnimation()
    {
        this.pausedFrame = this.getIndexedAnimationInterface().getFrame();
        this.animationPaused = true;
    }

    public virtual void changeFrame(int frame)
    {
        this.getIndexedAnimationInterface().setFrame(frame);
        this.pausedFrame = frame;
    }

    private long singleFrameElapsed = 0L;
    private int singleFrameDuration = 0;
    public virtual void advanceSingleFrame(long delta, int duration)
    {
        if (this.timedAnimation != this.gdObject.animation) {
            this.timedAnimation = this.gdObject.animation;
            this.singleFrameElapsed = 0L;
        }
        this.singleFrameDuration = duration;
        if (!this.animationPaused && duration >= 0 && this.singleFrameElapsed < unchecked(((long) duration))) {
            this.singleFrameElapsed += global::java.lang.JavaMath.round(delta * JavaOps.abs(((double) this.gdObject.timeScale)));
        }
    }

    // throws Exception
    public virtual bool singleFrameEnded()
    {
        if (this.timedAnimation != this.gdObject.animation) {
            return false;
        }
        return this.singleFrameDuration >= 0 && this.singleFrameElapsed >= unchecked(((long) this.singleFrameDuration));
    }

    public virtual void resetAnimation()
    {
        this.pausedFrame = 0;
        this.timedAnimation = -1;
        this.resetFrameTime(this.initIndexedAnimationInterfaceArrayP[this.gdObject.animation]);
        this.resetAnimationBehavior.resetAnimation(this.indexedAnimationInterfaceArrayP, this.gdObject.animation);
    }

    // throws Exception
    public virtual void animate(long timeDelta)
    {
        this.velocityBehavior.reduce(this.velocityInterface, 30, 100);
        if (this.gdObject.video != GDVideoTimeline.EMPTY) {
            GDVideoTimeline clip = this.gdObject.video;
            clip.advance(timeDelta);
            this.gdObject.animation = clip.strip();
            this.changeFrame(clip.offset());
        } else if (this.animationPaused) {
            IndexedAnimation current = this.getIndexedAnimationInterface();
            if (current.getFrame() != this.pausedFrame && this.pausedFrame >= 0 && this.pausedFrame < current.getSize()) {
                current.setFrame(this.pausedFrame);
            }
        } else {
            this.dimensionalBehavior.getAnimationBehavior().animate(this.gdObject, this.initIndexedAnimationInterfaceArrayP, timeDelta);
        }
        this.primitiveDrawing.nextFrame();
    }

    public virtual void updateRotation(long timeDelta)
    {
        this.dimensionalBehavior.updateRotation(this, timeDelta);
    }

    public virtual void setScaleWidth(float value)
    {
        this.gdObject.scaleX = value;
        this.projectWidth = GDCameraProjection.getInstance().supportsWidthScale() && this.scalableProcessor == ScalableBaseProcessor.getInstance();
        if (!this.projectWidth) {
            this.setScalable();
            this.updateGDObject(0);
        }
        this.updateSize();
    }

    public virtual void setScalable()
    {
        this.projectWidth = false;
        if (this.scalableProcessor == ScalableBaseProcessor.getInstance()) {
            int size = this.initIndexedAnimationInterfaceArrayP.Length;
            for (int index = 0; index < size; index++) {
                this.initIndexedAnimationInterfaceArrayP[index].setMaxScale(5.0f, 5.0f);
            }
        }
        this.scalableProcessor = ScalableProcessor.getInstance();
    }

    // throws Exception
    public virtual bool isDestination(GDGameLayer gdGameLayer)
    {
        throw new SystemException();
    }

    // throws Exception
    public virtual int AnimationFrameCount()
    {
        return this.getIndexedAnimationInterface().getSize();
    }

    public override void paint(Graphics graphics)
    {
        this.paintView(graphics, this.viewOriginX, this.viewOriginY, false);
    }

    public virtual void paintView(Graphics graphics, int originX, int originY, bool captured)
    {
        if (this.maskSource) {
            return;
        }
        GDGameLayer source = this.spriteMask;
        if (source == this || !source.maskSource || source.assignment != this.maskAssignment) {
            this.paintContents(graphics, originX, originY, captured);
            return;
        }
        GDObject mask = source.gdObject;
        int width = global::java.lang.JavaMath.round(mask.width * JavaOps.abs(mask.scaleX));
        int height = global::java.lang.JavaMath.round(mask.height * JavaOps.abs(mask.scaleY));
        if (width <= 0 || height <= 0) {
            return;
        }
        int x = source.getXP() - ((captured ? originX : source.viewOriginX)) - ((int) global::java.lang.JavaMath.round(width * mask.maskAnchorX));
        int y = source.getYP() - ((captured ? originY : source.viewOriginY)) - ((int) global::java.lang.JavaMath.round(height * mask.maskAnchorY));
        int clipX = graphics.getClipX();
        int clipY = graphics.getClipY();
        int clipWidth = graphics.getClipWidth();
        int clipHeight = graphics.getClipHeight();
        GDCameraProjection projection = GDCameraProjection.getInstance();
        int saved = projection.clipViewport(graphics, x, y, width, height);
        try {
            this.paintContents(graphics, originX, originY, captured);
        } finally {
            projection.restoreViewport(graphics, saved, clipX, clipY, clipWidth, clipHeight);
        }
    }

    private void paintContents(Graphics graphics, int originX, int originY, bool captured)
    {
        if (!this.sceneLayerVisible) {
            return;
        }
        if (this.transition.Length != 0) {
            this.transition[0].paint(graphics);
            return;
        }
        if (this.lightMap != GDLightMap.NONE) {
            this.lightMap.paint(graphics);
            return;
        }
        if (this.chatBubble != GDChatBubble.NONE) {
            this.chatBubble.paint(graphics, this);
            return;
        }
        try {
            base.paintFirst(graphics);
            ViewPositionBase viewPosition = this.getViewPosition();
            int x = viewPosition.getX() - originX;
            int y = viewPosition.getY() - originY;
            if (this.strokeSurface != GDStrokeSurface.EMPTY) {
                this.strokeSurface.paint(graphics, x, y);
                return;
            }
            if (!captured && this.renderView != GDRenderView.EMPTY && this.renderView.paint(graphics, x, y, this.gdObject.width, this.gdObject.height)) {
                return;
            }
            double zoom = (captured ? 1.0 : this.viewZoom);
            GDCameraProjection projection = GDCameraProjection.getInstance();
            float widthScale = (this.projectWidth ? JavaOps.abs(this.gdObject.scaleX) : 1.0f);
            if (widthScale == 0f) {
                return;
            }
            Graphics spriteGraphics = (widthScale == 1.0f ? graphics : projection.scaleWidth(graphics, widthScale, x));
            if (this.mirrored) {
                projection.reflect(graphics, zoom, y, this.gdObject.height);
            } else if (zoom != 1.0) {
                projection.transform(graphics, zoom);
            }
            if (this.sliderAngle != 0) {
                projection.rotateSlider(graphics, zoom, this.sliderAngle, x + (this.getX2() - this.getXP()) / 2, y + (this.getY2() - this.getYP()) / 2);
            }
            GDRecolorizer palette = this.recolorizer;
            bool fade = this.gdObject.opacity < 255 && ((palette == GDRecolorizer.EMPTY ? this.worldImage.Length == 0 : this.tiledImage || this.panelMargins.Length > 0));
            float previousAlpha = (fade ? projection.beginOpacity(graphics, Math.Max(0f, this.gdObject.opacity / 255f)) : 1f);
            try {
                if (this.field != GDMarchingField.EMPTY) {
                    this.field.paintFill(graphics);
                }
                if (this.fieldMask != GDMarchingField.EMPTY && this.worldImage.Length > 0) {
                    this.fieldMask.paint(spriteGraphics, this.worldImage[0], x, y);
                    return;
                }
                if (this.emitters.Length != 0) {
                    this.emitters[0].paint(graphics, x, y);
                    return;
                }
                if (this.pathOverlay != GDPathMotion.EMPTY) {
                    this.pathOverlay.paint(this, graphics, x, y);
                }
                if (this.viewControl != GDViewControl.EMPTY) {
                    this.viewControl.paint(graphics, x, y);
                    return;
                }
                if (this.dialogueBox != GDDialogueBox.EMPTY) {
                    this.dialogueBox.paint(graphics, x, y, this.gdObject.width, this.gdObject.height);
                    return;
                }
                if (this.gameOverDialog != GDGameOverDialog.EMPTY) {
                    this.gameOverDialog.paint(graphics, x, y, this.gdObject.width, this.gdObject.height);
                    return;
                }
                if (this.questPanel != GDQuestUI.Panel.EMPTY) {
                    this.questPanel.paint(graphics, x, y);
                    return;
                }
                if (this.characterSelector != GDCharacterSelector.EMPTY) {
                    this.characterSelector.paint(graphics, x, y);
                    return;
                }
                if (this.weaponHud != GDWeaponHud.EMPTY) {
                    this.weaponHud.paint(graphics, x, y, DateTimeOffset.Now.ToUnixTimeMilliseconds());
                    return;
                }
                if (this.gamepadTester.Length > 0) {
                    this.gamepadTester[0].paint(graphics, this, x, y);
                    return;
                }
                if (this.upgradePicker != GDUpgradePicker.EMPTY) {
                    this.upgradePicker.paint(graphics, x, y, this.gdObject.width, this.gdObject.height);
                    return;
                }
                if (this.abilities != GDAbilityBar.EMPTY) {
                    this.abilities.paint(graphics, x, y);
                    return;
                }
                if (this.buttonEffect != GDButtonEffect.EMPTY && this.buttonEffect.paint(graphics, x, y)) {
                    return;
                }
                if (this.scrollView != GDScrollView.EMPTY) {
                    this.scrollView.paint(graphics, x, y);
                    return;
                }
                if (this.styledText != GDRichText.NONE && this.styledText.paint(graphics, this, x, y)) {
                    this.primitiveDrawing.paintXY(graphics, x, y);
                } else if (this.worldImage.Length > 0 || palette != GDRecolorizer.EMPTY) {
                    GDWorldImage image = (palette == GDRecolorizer.EMPTY ? this.worldImage[0] : palette.frame(this.gdObject.animation, this.getIndexedAnimationInterface().getFrame()));
                    if (this.pathFrameField) {
                        float sx = JavaOps.abs(this.gdObject.scaleX);
                        float sy = JavaOps.abs(this.gdObject.scaleY);
                        image.draw(graphics, x - ((int) global::java.lang.JavaMath.round(this.pathOriginX * ((double) sx))), y - ((int) global::java.lang.JavaMath.round(this.pathOriginY * ((double) sy))), this.gdObject.Angle(), global::java.lang.JavaMath.round(this.gdObject.width * sx), global::java.lang.JavaMath.round(this.gdObject.height * sy));
                    } else if (this.panelMargins.Length > 0) {
                        image.panel(graphics, x, y, this.gdObject.width, this.gdObject.height, this.panelMargins, this.panelTiled);
                    } else if (this.tiledImage) {
                        image.tile(graphics, x, y, this.gdObject.width, this.gdObject.height, ((int) Math.Floor(this.textureOffsetX)), ((int) Math.Floor(this.textureOffsetY)), ((int) this.gdObject.opacity));
                    } else {
                        int rgb = (this.gdObject.basicColor == BasicColorFactory.getInstance().NULL_COLOR ? 0xffffff : global::java.lang.JavaNumber.intValue(this.gdObject.basicColor) & 0xffffff);
                        int opacity = Math.Max(0, Math.Min(255, ((int) this.gdObject.opacity)));
                        if (this.worldImage == this.gdObject.sharedFrame && this.worldImage.Length > 0 && palette == GDRecolorizer.EMPTY && rgb == 0xffffff && opacity == 255 && this.gdObject.Angle() == 0 && this.gdObject.width == image.getSource().getWidth() && this.gdObject.height == image.getSource().getHeight()) {
                            graphics.drawImage(image.getSource(), x, y, Graphics.LEFT | Graphics.TOP);
                        } else {
                            image.draw(graphics, x - this.skeleton.offsetX(this.gdObject.width), y - this.skeleton.offsetY(this.gdObject.height), this.gdObject.Angle(), this.gdObject.width, this.gdObject.height, opacity << 24 | rgb);
                        }
                    }
                } else if (this.bitmapText == GDBitmapText.EMPTY) {
                    if (this.centeredTextBox) {
                        TextInterface text = ((TextInterface) this.initIndexedAnimationInterfaceArrayP[0]);
                        int textX = x + (this.gdObject.width - text.getWidth()) / 2;
                        int textY = y - text.getFontHeight() / 2;
                        this.indexedAnimationInterfaceArrayP[this.gdObject.animation].paintXY(spriteGraphics, textX, textY);
                    } else if (this.spriteRasterWidth > 0) {
                        int width = this.gdObject.width;
                        int height = this.gdObject.height;
                        int left = spriteGraphics.getClipX();
                        int top = spriteGraphics.getClipY();
                        int clipWidth = spriteGraphics.getClipWidth();
                        int clipHeight = spriteGraphics.getClipHeight();
                        int saved = projection.clipViewport(spriteGraphics, x, y, width, height);
                        try {
                            bool transformed = projection.viewport(spriteGraphics, x, y, ((float) width) / ((float) this.spriteRasterWidth), ((float) height) / ((float) this.spriteRasterHeight));
                            this.indexedAnimationInterfaceArrayP[this.gdObject.animation].paintXY(spriteGraphics, (transformed ? 0 : x), (transformed ? 0 : y));
                        } finally {
                            projection.restoreViewport(spriteGraphics, saved, left, top, clipWidth, clipHeight);
                        }
                    } else {
                        this.indexedAnimationInterfaceArrayP[this.gdObject.animation].paintXY(spriteGraphics, x, y);
                    }
                    this.primitiveDrawing.paintXY(graphics, x, y);
                } else if (this.gdObject.opacity > 0) {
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
            if (this.titleMenu != GDTitleMenu.EMPTY) {
                this.titleMenu.paint(graphics, x, y);
            }
            if (this.dialog != GDSettingsDialog.EMPTY) {
                this.dialog.paint(graphics, x, y);
            }
            if (this.shop != GDShopDialog.EMPTY) {
                this.shop.paint(graphics, x, y);
            }
            if (!(this.floatingLabel.Length == 0)) {
                GDShopDialog.paintNotice(graphics, x, y, this.floatingLabel);
            }
            if (this.selector != GDLevelSelector.NONE) {
                this.selector.paint(graphics, x, y);
            }
            if (this.minimap != GDMinimap.NONE) {
                this.minimap.paint(graphics, x, y);
            }
            if (!captured && !AndroidUtil.isAndroid() && this.bitmapText == GDBitmapText.EMPTY && this.worldImage.Length == 0) {
                this.paintDebug(graphics);
            }
        } catch (Exception e) when (e.isException()) {
            this.logUtil.put(this.commonStrings.EXCEPTION, this, "paint", e);
        }
    }

    public override void paintThreed(Graphics graphics)
    {
        if (!this.sceneLayerVisible) {
            return;
        }
        try {
            ViewPositionBase viewPosition = this.getViewPosition();
            int x = viewPosition.getX() - this.viewOriginX;
            int y = viewPosition.getY() - this.viewOriginY;
            int z = viewPosition.getZ();
            this.indexedAnimationInterfaceArrayP[this.gdObject.animation].paintThreedXYZ(graphics, x, y, z);
            this.primitiveDrawing.paintThreedXYZ(graphics, x, y, z);
        } catch (Exception e) when (e.isException()) {
            this.logUtil.put(this.commonStrings.EXCEPTION, this, "paintThreed", e);
        }
    }

    public virtual void paintPoints(Graphics graphics)
    {
    }

    public virtual void paintAngle(short angle, Graphics graphics)
    {
        int adjustedAngle = unchecked(((int) angle));
    }

    public override void paintDebug(Graphics graphics)
    {
        if (!this.sceneLayerVisible) {
            return;
        }
        base.paintDebug(graphics);
        this.getCollidableInferface().paint(this, graphics);
    }

    public virtual void setBasicColor(BasicColor basicColor)
    {
        this.initIndexedAnimationInterfaceArrayP[0].setBasicColorP(basicColor);
    }

    public virtual void setBackgroundBasicColor(BasicColor basicColor)
    {
        this.initIndexedAnimationInterfaceArrayP[0].setBackgroundBasicColorP(basicColor);
    }

    public virtual void setText(int value)
    {
        this.setText((value).ToString());
    }

    public virtual void setText(string text)
    {
        TextInterface textInterface = (((TextInterface) this.initIndexedAnimationInterfaceArrayP[0]));
        if (text == null) {
            textInterface.setTextWithOnMeasure(this.stringUtil.EMPTY_STRING, this.textChangeListener);
        } else {
            textInterface.setTextWithOnMeasure(text, this.textChangeListener);
        }
    }

    public virtual void onMeasure()
    {
        throw new SystemException();
    }

    public bool textEntryActive = false;
    public string textEntryValue;
    public virtual string Text()
    {
        if (this.textEntryActive) {
            return this.textEntryValue;
        }
        TextInterface textInterface = (((TextInterface) this.initIndexedAnimationInterfaceArrayP[0]));
        return textInterface.getText();
    }

    public virtual GDTwodBehavior getDimensionalBehavior()
    {
        return this.dimensionalBehavior;
    }

    public virtual void setValue(int value)
    {
        throw new SystemException();
    }

    public virtual int Value()
    {
        throw new SystemException();
    }

    public override void toStringAppend(StringMaker stringBuffer)
    {
        base.toStringAppend(stringBuffer);
        if (this.dimensionalBehavior != null) {
            this.dimensionalBehavior.getAnimationBehavior().toString(this.gdObject, stringBuffer);
        }
        stringBuffer.append(this.gdObject.ToString());
    }

    public override string ToString()
    {
        StringMaker stringBuffer = new StringMaker();
        this.toStringAppend(stringBuffer);
        return stringBuffer.ToString();
    }

    static GDGameLayer()
    {
    }

}

