/*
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
package org.allbinary.game.layer;

import javax.microedition.khronos.opengles.GL;
import javax.microedition.lcdui.Graphics;
import org.allbinary.AndroidUtil;
import org.allbinary.game.canvas.GDPathMotion;
import org.allbinary.game.canvas.GDTitleMenu;
import org.allbinary.game.canvas.GDUpgradePicker;
import org.allbinary.game.canvas.GDGamepadTester;
import org.allbinary.game.canvas.GDWeaponHud;
import org.allbinary.game.canvas.GDCharacterSelector;
import org.allbinary.game.canvas.GDQuestUI;
import org.allbinary.game.canvas.GDGameOverDialog;
import org.allbinary.game.canvas.GDDialogueBox;
import org.allbinary.game.canvas.GDFlashTransition;
import org.allbinary.game.canvas.GDRecolorizer;
import org.allbinary.game.canvas.GDSettingsDialog;
import org.allbinary.game.canvas.GDShopDialog;
import javax.microedition.lcdui.NullGraphics;

import org.allbinary.animation.Animation;
import org.allbinary.animation.AnimationInterfaceFactoryInterface;
import org.allbinary.animation.BasicAnimationInterfaceFactoryInterface;
import org.allbinary.animation.IndexedAnimation;
import org.allbinary.animation.IndexedAnimationBehavior;
import org.allbinary.animation.NullIndexedAnimationFactory;
import org.allbinary.animation.NullRotationAnimationFactory;
import org.allbinary.animation.RotationAnimation;
import org.allbinary.animation.text.CustomTextBoxIndexedAnimationFactory;
import org.allbinary.animation.text.TextChangeListener;
import org.allbinary.canvas.Processor;
import org.allbinary.game.combat.CombatBaseBehavior;
import org.allbinary.game.combat.damage.DamageableBaseBehavior;
import org.allbinary.game.combat.destroy.GDDestroyableSimpleBehavior;
import org.allbinary.game.layout.GDObject;
import org.allbinary.game.layout.GDVideoTimeline;
import org.allbinary.game.identification.Group;
import org.allbinary.game.multiplayer.layer.MultiPlayerGameLayer;
import org.allbinary.game.multiplayer.layer.RemoteInfo;
import org.allbinary.game.physics.velocity.VelocityProperties;
import org.allbinary.game.physics.velocity.DragVelocityBehavior;
import org.allbinary.game.physics.velocity.VelocityBehaviorBase;
import org.allbinary.graphics.Rectangle;
import org.allbinary.graphics.color.BasicColor;
import org.allbinary.image.opengles.OpenGLSurfaceChangedInterface;
import org.allbinary.logic.string.StringMaker;
import org.allbinary.logic.math.ScaleFactorFactory;
import org.allbinary.logic.string.StringUtil;
import org.allbinary.math.FrameUtil;
import org.allbinary.media.ScaleProperties;
import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;
import org.allbinary.view.ViewPosition;
import org.allbinary.view.ViewPositionBase;
import org.allbinary.animation.text.TextInterface;
import org.allbinary.graphics.color.BasicColorFactory;

/**
 *
 * @author User
 */
public class GDGameLayer 
    //extends UnitLayer
    extends MultiPlayerGameLayer 
        //implements //RotationAnimationInterfaceCompositeInterface, DirectionalCompositeInterface,
        //ArtificialIntelligenceCompositeInterface, GameInputInterface,
        //VelocityInterfaceCompositeInterface 
        {

    protected final StringUtil stringUtil = StringUtil.getInstance();
    protected final FrameUtil frameUtil = FrameUtil.getInstance();

    private static final String HACK_ANIMATION_NAME = "ttack";
    
    //protected final NoDecimalTrigTable noDecimalTrigTable = NoDecimalTrigTable.getInstance();
    private final ScaleFactorFactory scaleFactorFactory = ScaleFactorFactory.getInstance();
    //protected final int SCALE = noDecimalTrigTable.SCALE * 10; //* GameSpeed.getInstance().getSpeed();
    //protected final int SCALE_FACTOR_VALUE = (scaleFactorFactory.DEFAULT_SCALE_VALUE / scaleFactorFactory.DEFAULT_SCALE_FACTOR) * 2 / 3;
    protected final int SCALE_FACTOR = this.scaleFactorFactory.DEFAULT_SCALE_FACTOR;
    protected final int SCALE_FACTOR2 = this.SCALE_FACTOR * 2;

    protected final int quarterWidth = (this.getHalfWidth() >> 1) - 1;
    protected final int quarterHeight = (this.getHalfHeight() >> 1) - 1;

    protected final CombatBaseBehavior combatBaseBehaviorP;

    protected final IndexedAnimation[] initIndexedAnimationInterfaceArrayP;
    protected IndexedAnimation[] indexedAnimationInterfaceArrayP = NullIndexedAnimationFactory.NULL_INDEXED_ANIMATION_ARRAY;
    private final ResetAnimationBehavior resetAnimationBehavior;

    protected final VelocityProperties velocityInterface;
    // protected AccelerationInterface accelerationInterface;
    //protected final BasicAccelerationProperties acceleration;

    protected long realX;
    protected long realY;
    
    private final GDTwodBehavior dimensionalBehavior;
    
    protected final BasicArrayList gameLayerList;
    protected final BasicArrayList gameLayerDestroyedList;
    protected final BasicArrayList behaviorList;

    public final Rectangle[][] rectangleArrayOfArrays;

    public final BasicArrayList linkedGDGameLayerList = new BasicArrayListD();    

    // Distinguish a regular sprite from a tile map that has no solid tiles.
    public static final int[] NO_TILE_SURFACES=new int[0];
    public int[] tileSurfaces=GDGameLayer.NO_TILE_SURFACES;
    private GDGameLayer spriteMask = this;
    private boolean maskSource;
    private int assignment;
    private int maskAssignment;

    public void clipToSprite(final GDGameLayer source, final double anchorX, final double anchorY) {
        if (source == this) { return; }
        this.spriteMask = source;
        this.maskAssignment = source.assignment;
        source.maskSource = true;
        source.gdObject.maskAnchorX = anchorX;
        source.gdObject.maskAnchorY = anchorY;
    }

    public GDBitmapText bitmapText = GDBitmapText.EMPTY;
    public GDRectanglePath rectanglePath=GDRectanglePath.EMPTY;
    public GDStrokeSurface strokeSurface = GDStrokeSurface.EMPTY;

    public void initPathDrawing(final boolean absolute, final int fill, final int outline, final int thickness) {
        this.initPathDrawing(absolute, fill, outline, thickness, true);
    }

    public void initPathDrawing(final boolean absolute, final int fill, final int outline, final int thickness,
            final boolean clearBetweenFrames) {
        final GDPrimitiveDrawing drawing=new GDPrimitiveDrawing();
        drawing.clearBetweenFrames = clearBetweenFrames;
        drawing.absolute=absolute;
        drawing.color(true,fill);
        drawing.color(false,outline);
        drawing.outlineSize=thickness;
        this.primitiveDrawing=drawing;
    }

    public void initRectanglePath(final double width, final double height, final double horizontal, final double vertical,
            final boolean clockwise, final String corner, final String easing) {
        this.rectanglePath=new GDRectanglePath(this,width,height,horizontal,vertical,clockwise,corner,easing);
    }

    public static int rectangleCoordinate(final BasicArrayList owners, final String property) throws Exception {
        if (owners.size()==0) { return 0; }
        final GDGameLayer owner=(GDGameLayer)owners.get(0);
        return (int)Math.round(owner.rectanglePath.value(property));
    }
    public GDAbilityBar abilities=GDAbilityBar.EMPTY;

    public void initAbilityBar(final String atlas, final String names, final int width, final int height,
            final int x, final int y, final int size, final int spacing, final boolean vertical, final boolean keys) throws Exception {
        this.abilities=new GDAbilityBar(atlas,names,width,height,x,y,size,spacing,vertical,keys);
        this.gdObject.updateSize(width,height);
        this.setWidth(width);
        this.setHeight(height);
    }
    private double score;

    public GDViewControl viewControl = GDViewControl.EMPTY;

    public GDViewControl control() {
        if (this.viewControl == GDViewControl.EMPTY) { this.viewControl = new GDViewControl(); }
        return this.viewControl;
    }

    public GDMarchingField field = GDMarchingField.EMPTY;
    public GDMarchingField fieldMask = GDMarchingField.EMPTY;

    public void initField(final int width, final int height, final int cellWidth, final int cellHeight) {
        this.field = new GDMarchingField(width,height,cellWidth,cellHeight);
    }

    private int barMaximum;
    private double barValue;

    public void initResourceBar(final int maximum, final double value) throws Exception {
        this.barMaximum = maximum;
        this.setBarValue(value);
    }

    public double barValue() { return this.barValue; }

    public void setBarValue(final double value) throws Exception {
        this.barValue = Math.max(0, Math.min(value, this.barMaximum));
        final int frame = (int)Math.round(this.barValue);
        if (this.gdObject.setAnimationByIndex(frame)) {
            this.resetAnimation();
        }
    }

    public double score() { return this.score; }

    public void setScore(final double value) {
        this.score=value;
        this.bitmapText.setText("@" + (value==(long)value ? Long.toString((long)value) : Double.toString(value)));
    }

    public void initScore(final String asset, final String metrics, final int width, final int height, final int rgb, final double value) throws Exception {
        this.initBitmapText(asset,metrics,1.0,0,0xffffff,"");
        this.bitmapText.colorGlyphs("0123456789-.",rgb);
        this.gdObject.updateSize(width,height);
        this.setWidth(width);
        this.setHeight(height);
        this.setScore(value);
    }
    public GDScrollView scrollView = GDScrollView.EMPTY;
    public GDButtonEffect buttonEffect = GDButtonEffect.EMPTY;

    public void initScrollView(final String asset, final int width, final int height, final int track, final int thumb) throws Exception {
        this.scrollView=new GDScrollView(asset,width,height,track,thumb);
        this.gdObject.updateSize(width,height);
        this.setWidth(width);
        this.setHeight(height);
    }
    private GDRichText styledText = GDRichText.NONE;

    public GDRichText textStyle() {
        if (this.styledText == GDRichText.NONE) { this.styledText = new GDRichText(); }
        return this.styledText;
    }

    public void setTextGeometry(final int width, final int height) {
        this.gdObject.updateSize(width,height);
        this.setWidth(width);
        this.setHeight(height);
    }
    public void initBitmapText(final String image, final String metrics, final double scale, final int wrap,
            final int tint, final String initial) throws Exception {
        if (this.bitmapText == GDBitmapText.EMPTY) {
            this.bitmapText = new GDBitmapText(image,metrics,scale,wrap,tint,initial);
        }
    }

    public GDPathMotion pathOverlay = GDPathMotion.EMPTY;
    private static final GDWorldImage[] NO_WORLD_IMAGE = new GDWorldImage[0];
    private static final AnimationInterfaceFactoryInterface[] SHARED_FRAME_FACTORY = {
        NullRotationAnimationFactory.getFactoryInstance()
    };
    private static final GDParticleEmitter[] NO_EMITTERS = new GDParticleEmitter[0];
    public GDParticleEmitter[] emitters = GDGameLayer.NO_EMITTERS;
    public boolean tiledImage;
    private boolean mirrored;

    public void reflect(final GDGameLayer source, final int x, final int y, final int opacity) throws Exception {
        this.mirrored = true;
        final GDObject original = source.gdObject;
        this.gdObject.zOrder = original.zOrder - 1;
        this.setPosition(x,y,this.gdObject.zOrder);
        this.gdObject.opacity = Math.max(0,Math.min(255,opacity));
        this.gdObject.scaleX = original.scaleX;
        if (original.animation < this.initIndexedAnimationInterfaceArrayP.length) {
            this.gdObject.animation = original.animation;
            this.initIndexedAnimationInterfaceArrayP[original.animation].setFrame(
                    source.initIndexedAnimationInterfaceArrayP[original.animation].getFrame());
        }
        this.gdObject.setAngle((short)-original.Angle(),this);
        this.updateGDObject(0);
    }
    private int unitWidth;
    private int fullWidth;

    public void configureUnits(final int unitWidth, final int width, final int height) {
        if (this.unitWidth == 0) {
            this.unitWidth = unitWidth;
            this.fullWidth = width;
            this.gdObject.updateSize(width,height);
        }
    }

    public void setUnits(final double value) {
        if (this.unitWidth > 0) {
            this.gdObject.updateSize((int)Math.max(0, Math.min(this.fullWidth, value*this.unitWidth)), this.gdObject.height);
        }
    }
    private int[] panelMargins = new int[0];
    private boolean panelTiled;

    public void configurePanel(final int left, final int top, final int right, final int bottom, final boolean tiled) {
        if (this.panelMargins.length == 0) {
            this.panelMargins = new int[]{left, top, right, bottom};
            this.panelTiled = tiled;
        }
    }
    public double textureOffsetX;
    public double textureOffsetY;
    public GDWorldImage[] worldImage = GDGameLayer.NO_WORLD_IMAGE;
    public volatile GDRecolorizer recolorizer = GDRecolorizer.EMPTY;
    public GDSkeletalSprite skeleton = GDSkeletalSprite.EMPTY;
    public GDTiledScene tiledScene = GDTiledScene.EMPTY;
    public GDMutableGrid grid = GDMutableGrid.EMPTY;

    public void initGrid(final String image, final String atlas, final int columns, final int rows,
            final int size, final String cells, final String solid) throws Exception {
        this.worldImage = new GDWorldImage[]{new GDWorldImage(image)};
        this.grid = new GDMutableGrid(this,atlas,columns,rows,size,cells,solid);
    }

    public void initTiledScene(final String image, final String map, final String mode, final int index,
            final double fps, final double speed) throws Exception {
        this.worldImage = new GDWorldImage[]{new GDWorldImage(image)};
        this.tiledScene = new GDTiledScene(map,mode,index,fps,speed);
    }
    private boolean pathFrame;
    private double pathOriginX;
    private double pathOriginY;
    private boolean hasPathBox;
    private double pathLeft;
    private double pathTop;
    private double pathRight;
    private double pathBottom;

    public void pathBox(final int x1, final int y1, final int x2, final int y2) {
        final double sx = Math.abs(this.gdObject.scaleX);
        final double sy = Math.abs(this.gdObject.scaleY);
        this.pathLeft = (Math.min(x1,x2)-this.pathOriginX)*sx;
        this.pathTop = (Math.min(y1,y2)-this.pathOriginY)*sy;
        this.pathRight = (Math.max(x1,x2)-this.pathOriginX)*sx;
        this.pathBottom = (Math.max(y1,y2)-this.pathOriginY)*sy;
        this.hasPathBox = true;
    }

    public boolean hasPathBox() { return this.hasPathBox && this.gdObject.Angle()==0; }

    public boolean pathContact(final GDGameLayer other) {
        return this.getXP()+this.pathRight>=other.getXP()+other.pathLeft
                && other.getXP()+other.pathRight>=this.getXP()+this.pathLeft
                && this.getYP()+this.pathBottom>=other.getYP()+other.pathTop
                && other.getYP()+other.pathBottom>=this.getYP()+this.pathTop;
    }

    public boolean hasPathOrigin() {
        return this.pathFrame && (this.pathOriginX!=0 || this.pathOriginY!=0);
    }

    public int spriteOriginX() { return (int)Math.round(this.pathOriginX*Math.abs(this.gdObject.scaleX)); }
    public int spriteOriginY() { return (int)Math.round(this.pathOriginY*Math.abs(this.gdObject.scaleY)); }

    public boolean pathContains(final int x, final int y) {
        final double sx = Math.abs(this.gdObject.scaleX);
        final double sy = Math.abs(this.gdObject.scaleY);
        final double dx = x-this.getXP()+this.pathOriginX*sx;
        final double dy = y-this.getYP()+this.pathOriginY*sy;
        return dx>=0 && dx<this.gdObject.width*sx && dy>=0 && dy<this.gdObject.height*sy;
    }

    public void pathFrame(final GDWorldImage[] frame, final double originX, final double originY) {
        this.hasPathBox = false;
        this.worldImage=frame;
        this.pathFrame=true;
        this.pathOriginX=originX;
        this.pathOriginY=originY;
    }

    private int sliderAngle;

    public void setSliderAngle(final int angle) {
        this.sliderAngle = GDCameraProjection.getInstance().supportsSliderRotation() ? angle : 0;
    }

    public int sliderCoordinate(final int x, final int y, final boolean horizontal) {
        if (this.sliderAngle==0) { return horizontal ? x : y; }
        final double centerX = (this.getXP()+this.getX2())*0.5;
        final double centerY = (this.getYP()+this.getY2())*0.5;
        final double angle = Math.toRadians(this.sliderAngle);
        final double dx = x-centerX;
        final double dy = y-centerY;
        return (int)Math.round(horizontal ? centerX+dx*Math.cos(angle)+dy*Math.sin(angle)
                : centerY-dx*Math.sin(angle)+dy*Math.cos(angle));
    }

    public int viewOriginX;
    public GDRenderView renderView=GDRenderView.EMPTY;
    public GDLightMap lightMap = GDLightMap.NONE;
    public GDLevelSelector selector = GDLevelSelector.NONE;

    public void initSelector(final String resource, final int total, final int unlocked,
            final boolean showStars, final int[] positions) throws Exception {
        if (this.selector==GDLevelSelector.NONE) {
            this.selector = new GDLevelSelector(resource,total,unlocked,showStars,positions);
        }
    }

    public GDMinimap minimap = GDMinimap.NONE;
    public GDChatBubble chatBubble = GDChatBubble.NONE;

    public void beginMap(final boolean follow, final boolean round, final boolean rotate,
            final double padding, final double range, final double speed, final double left, final double top,
            final double areaWidth, final double areaHeight, final int shiftX, final int shiftY, final long elapsed) {
        if (this.minimap == GDMinimap.NONE) { this.minimap = new GDMinimap(); }
        this.minimap.begin(this,follow,round,rotate,padding,range,speed,left,top,areaWidth,areaHeight,shiftX,shiftY,elapsed);
    }
    public int viewOriginY;
    public double viewZoom = 1.0;
    // One ARGB animation frame must fit within 16 MiB even for huge off-screen walls.
    private static final int MAX_ANDROID_SPRITE_EDGE = 2048;
    private final int spriteRasterWidth;
    private final int spriteRasterHeight;
    private boolean projectWidth;
    // Keep the layer flag separate from visibility set by individual Hide / Show events.
    public GDTitleMenu titleMenu = GDTitleMenu.EMPTY;
    public GDUpgradePicker upgradePicker = GDUpgradePicker.EMPTY;
    public GDGamepadTester[] gamepadTester = GDGamepadTester.NONE;
    public GDWeaponHud weaponHud = GDWeaponHud.EMPTY;
    public GDCharacterSelector characterSelector = GDCharacterSelector.EMPTY;
    public GDQuestUI.Panel questPanel = GDQuestUI.Panel.EMPTY;

    public void configureCharacterSelector(final String[] labels, final int[] bounds, final String[][] animations) {
        this.gdObject.updateSize(bounds[0], bounds[1]);
        this.updateSize();
        this.characterSelector = new GDCharacterSelector(labels, bounds, animations);
    }

    public void configureWeaponHud(final int width, final int height, final boolean hotkeys) {
        this.gdObject.width = width;
        this.gdObject.height = height;
        this.weaponHud = new GDWeaponHud(width, height, hotkeys);
    }
    public GDGameOverDialog gameOverDialog = GDGameOverDialog.EMPTY;
    public GDDialogueBox dialogueBox = GDDialogueBox.EMPTY;
    public GDFlashTransition[] transition = GDFlashTransition.NONE;

    public void configureUpgradePicker(final String title, final String subtitle, final String rerollText,
            final int rerolls, final int spacing, final boolean pause, final boolean darken, final boolean escape) {
        this.upgradePicker = new GDUpgradePicker(title, subtitle, rerollText, rerolls, spacing, pause, darken, escape);
    }
    public GDSettingsDialog dialog = GDSettingsDialog.EMPTY;
    public GDShopDialog shop = GDShopDialog.EMPTY;
    public String floatingLabel = "";
    public volatile boolean sceneLayerVisible = true;
    public GDObject gdObject;

    public Animation primitiveDrawing;

    protected ScalableBaseProcessor scalableProcessor = ScalableBaseProcessor.getInstance();
    
    class MoveProcessor extends Processor{
        
        private final GDGameLayer gameLayer;

        MoveProcessor(final GDGameLayer gameLayer) {
            this.gameLayer = gameLayer;
        }
        
        @Override
        public void processt(final long timeDelta) throws Exception {
            this.gameLayer.move();
        }
    };

    class MoveAndUpdateProcessor extends Processor{

        private final GDGameLayer gameLayer;

        MoveAndUpdateProcessor(final GDGameLayer gameLayer) {
            this.gameLayer = gameLayer;
        }

        @Override
        public void processt(final long timeDelta) throws Exception {
            this.gameLayer.move();
            this.gameLayer.updateGDObject(timeDelta);
        }
    };

    protected Processor moveProcessor = new MoveProcessor(this);
    protected Processor processor = this.moveProcessor;

    public VelocityBehaviorBase velocityBehavior = DragVelocityBehavior.instance;
    
//    private float lastScaleX = 1;
//    private float lastScaleY = 1;

    private boolean centeredTextBox;

    public void configureCenteredText(final int width, final int height) {
        this.centeredTextBox = true;
        this.gdObject.width = width;
        this.gdObject.height = height;
        this.updateSize();
    }

    public int hitTop() {
        return this.getYP() - (this.centeredTextBox ? this.gdObject.height / 2 : 0);
    }

    public int hitBottom() {
        return this.getY2() - (this.centeredTextBox ? this.gdObject.height / 2 : 0);
    }

    public void configureTextBackdrop(final String resource) throws Exception {
        GDCameraProjection.getInstance().textBackdrop(this, resource);
    }

    class GDTextChangeListener extends TextChangeListener {
        
        private final GDGameLayer gameLayer;
        
        GDTextChangeListener(final GDGameLayer gameLayer) {
            this.gameLayer = gameLayer;
        }
        
        @Override
        public void onMeasure() {
            if (!this.gameLayer.centeredTextBox) { this.gameLayer.onMeasure(); }
        }

    };
    
    private TextChangeListener textChangeListener = new GDTextChangeListener(this);

    public GDGameLayer(final Animation primitiveDrawing, 
            final BasicArrayList gameLayerList, final BasicArrayList gameLayerDestroyedList, 
            final BasicArrayList behaviorList,
            final VelocityProperties velocityInterface,
            final RemoteInfo remoteInfo,
            final Group[] groupInterface,
            final String gdName, 
            final AnimationInterfaceFactoryInterface[] animationInterfaceFactoryInterfaceArray,
            final BasicAnimationInterfaceFactoryInterface[] proceduralAnimationInterfaceFactoryInterfaceArray,
            final Rectangle layerInfo, 
            final Rectangle[][] rectangleArrayOfArrays,
            final ViewPosition viewPosition,
            final GDObject gdObject, final GDAnimationBehaviorBase animationBehavior,
            final boolean rotationAdjustment) throws Exception {
        super(remoteInfo, groupInterface, gdName, layerInfo, viewPosition);
//        super(remoteInfo, 
//            null,
//            //final AdvancedRTSGameLayer parentLayer,
//            groupInterface, gdObject.name, gdName, 
//
//               new VehicleProperties(new VelocityProperties(0,0),
//                   new VehicleFrictionProperties(0, 0, 0, 0)),
//               new Health(500 + UnitTechnologySingletonFactory.getInstance().getHealth()),
//               SmallIntegerSingletonFactory.getInstance().getInstance(50),
//            //final Integer maxLoad,
//               NoSound.getInstance(),
//            //final Sound moveSoundInterface,
//               GDFlagLayerInterfaceFactory.getInstance(),
//            //final LayerInterfaceFactoryInterface waypointLayerInterfaceFactoryInterface,
//            NullRotationAnimationFactory.getFactoryInstance(),
//            NullRotationAnimationFactory.getFactoryInstance(),
//            NullRotationAnimationFactory.getFactoryInstance(),
//            NullRotationAnimationFactory.getFactoryInstance(),
//            NullRotationAnimationFactory.getFactoryInstance(),
//            NullRotationAnimationFactory.getFactoryInstance(),
//            NullRotationAnimationFactory.getFactoryInstance(),
//            layerInfo, 
//            null,
//            //final BasicGeographicMap geographicMapInterface,
//            DirectionFactory.getInstance().LEFT,
//            0, 
//            0, 
//            0
////            viewPosition
//            );
                
        this.primitiveDrawing = primitiveDrawing;
        
        this.gameLayerList = gameLayerList;
        this.gameLayerDestroyedList = gameLayerDestroyedList;
        
        this.behaviorList = behaviorList;
        
        this.gdObject = gdObject;
        this.animationPaused = false;
        this.projectWidth = false;

        //final GameTickDisplayInfoSingleton gameTickDisplayInfoSingleton = GameTickDisplayInfoSingleton.getInstance();
        //final MathUtil mathUtil = MathUtil.getInstance();
        //final GameSpeed gameSpeed = GameSpeed.getInstance();
        
        this.velocityInterface = velocityInterface; //new VelocityProperties(3200, 3200);
                        //(1700 * mathUtil.sqrt((gameTickDisplayInfoSingleton.getLastWidth() + gameTickDisplayInfoSingleton.getLastHeight()))) * gameSpeed.getSpeed() / 20, 
                        //(1322 * mathUtil.sqrt((gameTickDisplayInfoSingleton.getLastWidth() + gameTickDisplayInfoSingleton.getLastHeight()))) * gameSpeed.getSpeed() / 20);
        
        /*        
        this.acceleration = new BasicAccelerationProperties(
                this.velocityInterface.getMaxForwardVelocity() / 12,
                -this.velocityInterface.getMaxReverseVelocity() / 12
                );
        */
        
        this.initPositionXYZ(this.gdObject.xP, this.gdObject.yP, this.gdObject.zOrder);
        this.initPosition();

        //logUtil.put(this.gdObject.toShortString(), this, commonStrings.CONSTRUCTOR);
        // Static world frames are painted directly. Building the regular sprite here
        // would allocate a second image (and a native SWT handle) for each tile.
        this.worldImage = gdObject.sharedFrame;
        final AnimationInterfaceFactoryInterface[] factories = this.worldImage.length == 0
                ? animationInterfaceFactoryInterfaceArray : GDGameLayer.SHARED_FRAME_FACTORY;
        final int size = factories.length;
        final GDCameraProjection spriteProjection = GDCameraProjection.getInstance();
        final int rasterLimit = AndroidUtil.isAndroid() ? GDGameLayer.MAX_ANDROID_SPRITE_EDGE : Integer.MAX_VALUE;
        final int targetWidth = this.gdObject.Width(NullGraphics.NULL_GRAPHICS);
        final int targetHeight = this.gdObject.Height(NullGraphics.NULL_GRAPHICS);
        final int longestSide = Math.max(targetWidth, targetHeight);
        // Keep collision geometry and camera coordinates at the requested size. Only
        // the bitmap passed to the animation factory uses a smaller backing raster.
        if (longestSide > rasterLimit && targetWidth > 0 && targetHeight > 0) {
            this.spriteRasterWidth = Math.max(1, (int) ((long) targetWidth * rasterLimit / longestSide));
            this.spriteRasterHeight = Math.max(1, (int) ((long) targetHeight * rasterLimit / longestSide));
        } else {
            this.spriteRasterWidth = 0;
            this.spriteRasterHeight = 0;
        }
        for(int index = 0; index < size; index++) {
            final String animationName = this.gdObject.getAnimationFromIndex(index);
            final ScaleProperties scaleProperties = new ScaleProperties();
            scaleProperties.scaleX = this.gdObject.initScaleX * this.gdObject.customScale;
            scaleProperties.scaleY = this.gdObject.initScaleY * this.gdObject.customScale;
            scaleProperties.scaleWidth = this.spriteRasterWidth > 0 ? this.spriteRasterWidth : targetWidth;
            scaleProperties.scaleHeight = this.spriteRasterHeight > 0 ? this.spriteRasterHeight : targetHeight;
            if(this.spriteRasterWidth == 0 && animationName != StringUtil.getInstance().EMPTY_STRING && animationName.indexOf(GDGameLayer.HACK_ANIMATION_NAME) >= 0) {
                scaleProperties.shouldScale = true;
                //logUtil.put(new StringMaker().append(this.gdObject.toShortString()).append(scaleProperties.toString()).toString(), this, commonStrings.CONSTRUCTOR);
            }
            // Keep the configured font size independent of the input area height.
            if (!(factories[index] instanceof CustomTextBoxIndexedAnimationFactory)) {
                factories[index].setInitialScale(scaleProperties);
            }
        }

        this.initIndexedAnimationInterfaceArrayP = animationBehavior.init(this.gdObject, factories);
        for (final IndexedAnimation animation : this.initIndexedAnimationInterfaceArrayP) {
            spriteProjection.prepareSprite(animation);
        }
        this.setIndexedAnimationInterfaceArray(this.initIndexedAnimationInterfaceArrayP);
        
        //logUtil.putF(new StringMaker().append(this.gdObject.name).append(" s: ").appendint(this.initIndexedAnimationInterfaceArray[0].getSize()).append(" rotationAdjustment: ").appendboolean(rotationAdjustment).toString(), this, commonStrings.CONSTRUCTOR);
        if(this.initIndexedAnimationInterfaceArrayP[0].getSize() >= 90 && rotationAdjustment) {
            this.resetAnimationBehavior = ResetRotationAnimationBehavior.getInstance();
        } else {
            this.resetAnimationBehavior = ResetAnimationBehavior.getInstance();
        }

        animationBehavior.add(this);

        GDTwodBehavior dimensionalBehavior;
        if(this.initIndexedAnimationInterfaceArrayP.length > 0 && this.initIndexedAnimationInterfaceArrayP[0].isThreed()) { 
            dimensionalBehavior = new GDThreedBehavior(animationBehavior, (RotationAnimation[]) this.initIndexedAnimationInterfaceArrayP);
        } else {
//            if(this.gdObject.name.indexOf("player") >=0) {
//                this.dimensionalBehavior = new GDTwodBehavior2(animationBehavior);
//            } else {
                dimensionalBehavior = new GDTwodBehavior(animationBehavior);
//            }
        }
        this.dimensionalBehavior = dimensionalBehavior;
        
        this.combatBaseBehaviorP = new CombatBaseBehavior(
                DamageableBaseBehavior.getInstance(), new GDDestroyableSimpleBehavior(this));
        
        //logUtil.put(this.toString(), this, commonStrings.CONSTRUCTOR);
        
        this.dimensionalBehavior.reset(this, gdObject);
        
        this.rectangleArrayOfArrays = rectangleArrayOfArrays;
    }

    public boolean hasCollisionMask() {
        if (this.rectangleArrayOfArrays != null && this.rectangleArrayOfArrays.length > 0 && this.rectangleArrayOfArrays[0].length > 0) {
            return true;
        } else {
            return false;
        }
    }

    public void setGDObject(final GDObject gdObject) throws Exception {
        this.assignment++;
        this.gamepadTester = GDGamepadTester.NONE;
        this.strokeSurface = GDStrokeSurface.EMPTY;
        if (this.skeleton!=GDSkeletalSprite.EMPTY) {
            this.skeleton=GDSkeletalSprite.EMPTY;
            this.worldImage=GDGameLayer.NO_WORLD_IMAGE;
        }
        this.spriteMask = this;
        this.maskSource = false;

        final int size = this.initIndexedAnimationInterfaceArrayP.length;
        for (int index = 0; index < size; index++) {
            this.resetFrameTime(this.initIndexedAnimationInterfaceArrayP[index]);
            this.initIndexedAnimationInterfaceArrayP[index].setFrame(this.frameUtil.getFrameForAngle((short) 0, 1));
        }

        //logUtil.put(playerGDGameLayer.getName(), this, "new");
        //logUtil.put(playerGDGameLayer.getName() + " old angle: " + playerGDGameLayer.gdObject.angle, this, "setGDObject");
        //playerGDGameLayer.setGDObject(gdObject);

        //gdObject.setAngle(this.gdObject.angle);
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

    //Update main size when scaled.
//    public void setInitialScale(final float scaleX, final float scaleY) {
//        
//        if(this.lastScaleX != scaleX || this.lastScaleY != scaleY) {
//            
//            this.setWidth((int) (this.getInitWidth() * scaleX));
//            this.setHeight((int) (this.getInitHeight() * scaleY));
//            this.getCollidableInferface().update();
//            this.lastScaleX = scaleX;
//            this.lastScaleY = scaleY;
//        }
//    }

    @Override
    public void set(final GL gl) throws Exception
    {
        final int size = this.initIndexedAnimationInterfaceArrayP.length;
        OpenGLSurfaceChangedInterface openGLSurfaceChangedInterface;
        for(int index = 0; index < size; index++) {
            openGLSurfaceChangedInterface = (OpenGLSurfaceChangedInterface) this.initIndexedAnimationInterfaceArrayP[index];
            openGLSurfaceChangedInterface.set(gl);
        }
    }

    public VelocityProperties getVelocityProperties() {
        return this.velocityInterface;
    }

    public void setRotation(final short angleAdjustment) {
        this.dimensionalBehavior.getAnimationBehavior().setRotation(this, angleAdjustment);
    }
    
    protected IndexedAnimation[] getInitIndexedAnimationInterfaceArray()
    {
        return this.initIndexedAnimationInterfaceArrayP;
    }

    protected void setIndexedAnimationInterfaceArray(
            final IndexedAnimation[] animationInterface)
    {
        this.indexedAnimationInterfaceArrayP = animationInterface;
    }

    public IndexedAnimation[] getIndexedAnimationInterfaceArray()
    {
        return this.indexedAnimationInterfaceArrayP;
    }

    public IndexedAnimation getIndexedAnimationInterface()
    {
        return this.indexedAnimationInterfaceArrayP[this.gdObject.animation];
    }
    
//    public void setCombatBaseBehavior(CombatBaseBehavior combatBaseBehavior)
//    {
//        this.combatBaseBehavior = combatBaseBehavior;
//    }

    public CombatBaseBehavior getCombatBaseBehavior()
    {
        return this.combatBaseBehaviorP;
    }

    @Override
    public void damage(final int damage, final int damageType)
    throws Exception
    {
        this.combatBaseBehaviorP.getDamageableBaseBehavior().damage(damage, damageType);
    }
    
    @Override
    public int getDamage(final int damageType)
    throws Exception
    {
        return this.combatBaseBehaviorP.getDamageableBaseBehavior().getDamage(damageType);
    }

    @Override
    public boolean isDestroyed() 
    throws Exception
    {
        return this.combatBaseBehaviorP.getDestroyableBaseBehavior().isDestroyed();
    }

    public void setDestroyed(final boolean destroyed)
        throws Exception
    {
        //super.setDestroyed(destroyed);
        this.gameLayerList.remove(this);
        this.gameLayerDestroyedList.add(this);
        //logUtil.putF(this.toString(), this, "setDestroyed");
        this.combatBaseBehaviorP.getDestroyableBaseBehavior().setDestroyed(destroyed);
    }
        
//    private final String PLAYER = "player";
//    private final String MOVE = "move";
    
    @Override
    public void move()
    {
        //final int dx = velocityInterface.getVelocityXBasicDecimalP().getScaled();
        //final int dy = velocityInterface.getVelocityYBasicDecimalP().getScaled();
        //super.move(dx, dy);

        final long velocityX = this.velocityInterface.getVelocityXBasicDecimalP().getUnscaled();
        final long velocityY = this.velocityInterface.getVelocityYBasicDecimalP().getUnscaled();

        //final long priorRealX = this.realX;
        //final long priorRealY = this.realY;
        this.realX = this.realX + velocityX;
        this.realY = this.realY + velocityY;

        final int scaleFactorValue = this.scaleFactorFactory.DEFAULT_SCALE_VALUE;
        final int x = (int) (this.realX / scaleFactorValue);
        final int y = (int) (this.realY / scaleFactorValue);

        //if(this.getName().equals(PLAYER)) {
//        if(this.getName().startsWith(MEDIUM_ASTEROID)) {
//        if(this.getName().indexOf(BULLET) > 0) {
//            final PositionStrings positionStrings = PositionStrings.getInstance();
//            final StringMaker stringMaker = new StringMaker();
//            logUtil.put(stringMaker
//                .append(this.getName())
//                .append(positionStrings.X_LABEL).append(velocityX)
//                .append(positionStrings.Y_LABEL).append(velocityY)
//                //.append(positionStrings.X_LABEL).append(priorRealX)
//                //.append(positionStrings.Y_LABEL).append(priorRealY)
//                .append(positionStrings.X_LABEL).append(this.realX)
//                .append(positionStrings.Y_LABEL).append(this.realY)
//                .append(positionStrings.X_LABEL).append(x)
//                .append(positionStrings.Y_LABEL).append(y)
//                //.append(positionStrings.DZ_LABEL).append(dz)
//                .toString(), this, MOVE);            
//        }
        
        super.setPosition(x, y, this.z);
    }
    
    public int isMovingX() {
        return (int) (this.velocityInterface.getVelocityXBasicDecimalP().getScaled() / this.SCALE_FACTOR);
    }

    public int isMovingY() {
        return (int) (this.velocityInterface.getVelocityYBasicDecimalP().getScaled() / this.SCALE_FACTOR);
    }
    
    @Override
    public void setPosition(final int x, final int y, final int z)
    {
        super.setPosition(x, y, z);

        final int scaleFactorValue = ScaleFactorFactory.getInstance().DEFAULT_SCALE_VALUE;
        this.realX = x * scaleFactorValue;
        this.realY = y * scaleFactorValue;
    }

    //RuntimeObject.cpp
    public void AddForceUsingPolarCoordinates(final double angle, final double length, final double clearing) {
        this.AddForceUsingPolarCoordinates((float)angle, (float)length, (float)clearing);
    }

    public void AddForceUsingPolarCoordinates(final float angle, final float length, final float clearing) {
        
        //if(this.gdObject.updateSinceSetAngle) {
            //return;
        //}
        
        //this.gdObject.updateSinceSetAngle = true;
        short adjustedAngle = (short) angle;
        while (adjustedAngle > 359) {
            adjustedAngle -= 360;
        }
        while (adjustedAngle < 0) {
            adjustedAngle += 360;
        }
        
        //angle *= Math.PI / 180.0;
        
        this.gdObject.forceAngle = (int) adjustedAngle;
        this.velocityInterface.setVelocityi((long) length * this.SCALE_FACTOR2, (int) adjustedAngle, 0);
        //this.Force((int) (noDecimalTrigTable.cos((short) angle) * length) / SCALE, (int) (noDecimalTrigTable.sin((short) angle) * length) / SCALE, clearing);
        
        //if(this.getName().equals(PLAYER_0)) {
//        if(this.getName().startsWith(MEDIUM_ASTEROID)) {
//            final GDGameLayerStrings gameLayerStrings = GDGameLayerStrings.getInstance();
//            final GDObjectStrings objectStrings = GDObjectStrings.getInstance();
//            logUtil.put(new StringMaker()
//                .append(this.getName())
//                .append(CommonSeps.getInstance().COLON)
//                .append(this.velocityInterface.toString())
//                ////.append(this.rotationAnimationInterface[this.gdObject.animation].getAngleInfo().toString())
//                ////.append(objectStrings.ROTATION).append(this.gdObject.rotation)
//                ////.append(objectStrings.ANGLE).append(this.gdObject.angle)
//                .append(objectStrings.ANGLE).append(angle)
//                .append(objectStrings.ANGLE).append(adjustedAngle)
//                .append(gameLayerStrings.LENGTH).append(length).toString(), this, gameLayerStrings.ADD_FORCE_AL);
//        }
        
        //TWB - The ChangePlan might cause this logic instead.
        if(clearing == 1) {
            if(this.processor == this.moveProcessor) {
                this.processor = new MoveAndUpdateProcessor(this);
            }
        }
    }

    public int linearVelocityAngle() {
        final long vx = this.getVelocityProperties().getVelocityXBasicDecimalP().getUnscaled();
        final long vy = this.getVelocityProperties().getVelocityYBasicDecimalP().getUnscaled();
        return (int) Math.round(Math.toDegrees(Math.atan2(vy, vx)));
    }

    public void StopForce() {
        
        this.velocityInterface.setVelocityi(0, 0, 0);

    }
    
    public void AddForce(final double x, final double y) {
        this.AddForce((int)Math.round(x), (int)Math.round(y));
    }

    public void AddForce(final int x, final int y) {
        
        this.velocityInterface.getVelocityXBasicDecimalP().setint(x * this.SCALE_FACTOR2);
        this.velocityInterface.getVelocityYBasicDecimalP().setint(y * this.SCALE_FACTOR2);
    }
    
    //private static final String FORCE = "force";
    //Force.cpp
    //public void Force(final int x_, final int y_, final float clearing_) {

        ////final PositionStrings positionStrings = PositionStrings.getInstance();
        ////final StringMaker stringMaker = new StringMaker();
        ////logUtil.put(stringMaker
                ////.append(positionStrings.DX_LABEL).append(x_)
                ////.append(positionStrings.DY_LABEL).append(y_)
                //////.append(positionStrings.DZ_LABEL).append(dz)
                ////.toString(), this, FORCE);

        //this.move(x_, y_);

        //this.gdObject.x = this.x;
        //this.gdObject.y = this.y;
        
        ////stringMaker.delete(0, stringMaker.length());
        ////this.toString(stringMaker);
        ////logUtil.put(stringMaker.toString(), this, FORCE);
    //}
    
    private int placementX;
    private int placementY;
    private boolean hasPlacement;

    public void rememberPlacement() {
        this.placementX = this.gdObject.xP;
        this.placementY = this.gdObject.yP;
        this.hasPlacement = true;
    }

    public void restorePlacement() {
        if (this.titleMenu!=GDTitleMenu.EMPTY) { this.titleMenu.reset(this); }
        if (this.upgradePicker != GDUpgradePicker.EMPTY) { this.upgradePicker.reset(); }
        if (this.characterSelector != GDCharacterSelector.EMPTY) { this.characterSelector.reset(); }
        if (this.gameOverDialog != GDGameOverDialog.EMPTY) { this.gameOverDialog.reset(); }
        if (this.dialogueBox != GDDialogueBox.EMPTY) { this.dialogueBox.reset(); }
        this.transition = GDFlashTransition.NONE;
        this.textEntryActive = false;
        this.textEntryValue = "";
        if (this.dialog!=GDSettingsDialog.EMPTY) { this.dialog.reset(this); }
        if (this.shop!=GDShopDialog.EMPTY) { this.shop.reset(this); }
        this.floatingLabel = "";
        if (this.hasPlacement) {
            this.gdObject.setX(this.placementX);
            this.gdObject.setY(this.placementY);
            this.updatePosition();
        }
    }

    public void updatePosition() {
        this.setPosition(this.gdObject.xP, this.gdObject.yP, this.gdObject.zOrder);
    }

    public void updateSize() {
        this.setWidth(this.gdObject.width);
        this.setHeight(this.gdObject.height);
    }
    
    public void process(final long timeDelta) throws Exception {
        this.processor.processt(timeDelta);
    }
    
    public void updateGDObject(final long timeDelta)
    {
//        if(this.scalableProcessor == ScalableProcessor.getInstance()) {
//            logUtil.put(this.getName(), this, "updateGDObject");
//        }
        
        //this.move();
     
        //this.gdObject.x = this.x;
        //this.gdObject.y = this.y;
        this.gdObject.setX(this.x);
        this.gdObject.setY(this.y);
        
        this.updateRotation(timeDelta);

        int opacity = (int) this.gdObject.opacity;
        if(opacity < 0) {
            opacity = 0;
        }
        
        final int size = this.initIndexedAnimationInterfaceArrayP.length;
        for(int index = 0; index < size; index++) {
            //logUtil.put(this.getName(), this, "updateGDObject2");
            this.initIndexedAnimationInterfaceArrayP[index].setAlpha(opacity);
            this.scalableProcessor.process(this, this.initIndexedAnimationInterfaceArrayP[index]);
            if(this.gdObject.basicColor != BasicColorFactory.getInstance().NULL_COLOR) {
                //logUtil.put("setBasicColor: " + this.gdObject.basicColor, this, "updateGDObject");
                this.initIndexedAnimationInterfaceArrayP[index].changeBasicColor(this.gdObject.basicColor);
            }
        }

        //if(this.getName().startsWith(PLAYER)) {
            //logUtil.put(commonStrings.UPDATE, this, this.toString());
        //}
    }

    public boolean hasAnimationEnded() throws Exception {
        final IndexedAnimation current = this.initIndexedAnimationInterfaceArrayP[this.gdObject.animation];
        return GDIndividualAnimationBehavior.hasAnimationEnded(current);
    }

    private void resetFrameTime(final IndexedAnimation animation) {
        if (animation.getAnimationBehavior() instanceof IndexedAnimationBehavior) {
            final IndexedAnimationBehavior behavior = (IndexedAnimationBehavior) animation.getAnimationBehavior();
            behavior.elapsedTime = 0;
        }
    }

    private int timedAnimation = -1;
    public boolean animationPaused;
    private int pausedFrame;

    public void pauseAnimation() {
        this.pausedFrame = this.getIndexedAnimationInterface().getFrame();
        this.animationPaused = true;
    }

    public void changeFrame(final int frame) {
        this.getIndexedAnimationInterface().setFrame(frame);
        this.pausedFrame = frame;
    }
    private long singleFrameElapsed;
    private int singleFrameDuration;

    public void advanceSingleFrame(final long delta, final int duration) {
        if (this.timedAnimation != this.gdObject.animation) {
            this.timedAnimation = this.gdObject.animation;
            this.singleFrameElapsed = 0;
        }
        this.singleFrameDuration = duration;
        if (!this.animationPaused && duration >= 0 && this.singleFrameElapsed < duration) {
            this.singleFrameElapsed += Math.round(delta * Math.abs((double)this.gdObject.timeScale));
        }
    }

    public boolean singleFrameEnded() throws Exception {
        if (this.timedAnimation != this.gdObject.animation) { return false; }
        return this.singleFrameDuration >= 0 && this.singleFrameElapsed >= this.singleFrameDuration;
    }

    public void resetAnimation() {
        this.pausedFrame = 0;
        this.timedAnimation = -1;
        this.resetFrameTime(this.initIndexedAnimationInterfaceArrayP[this.gdObject.animation]);
        this.resetAnimationBehavior.resetAnimation(this.indexedAnimationInterfaceArrayP, this.gdObject.animation);
    }
    
    public void animate(final long timeDelta) throws Exception {
        
        this.velocityBehavior.reduce(this.velocityInterface, 30, 100);

        if (this.gdObject.video != GDVideoTimeline.EMPTY) {
            final GDVideoTimeline clip = this.gdObject.video;
            clip.advance(timeDelta);
            this.gdObject.animation = clip.strip();
            this.changeFrame(clip.offset());
        } else if (this.animationPaused) {
            // Lazy image loading can replace an animation after its frame was selected.
            final IndexedAnimation current = this.getIndexedAnimationInterface();
            if (current.getFrame() != this.pausedFrame && this.pausedFrame >= 0 && this.pausedFrame < current.getSize()) {
                current.setFrame(this.pausedFrame);
            }
        } else {
            this.dimensionalBehavior.getAnimationBehavior().animate(this.gdObject, this.initIndexedAnimationInterfaceArrayP, timeDelta);
        }
        this.primitiveDrawing.nextFrame();
    }

    public void updateRotation(final long timeDelta) {
        this.dimensionalBehavior.updateRotation(this, timeDelta);
    }

//    private float lastScaleX = Float.MIN_VALUE;
//    private float lastScaleY = Float.MIN_VALUE;
    public void setScaleWidth(final float value) {
        this.gdObject.scaleX=value;
        this.projectWidth=GDCameraProjection.getInstance().supportsWidthScale()
                && this.scalableProcessor==ScalableBaseProcessor.getInstance();
        if (!this.projectWidth) {
            this.setScalable();
            this.updateGDObject(0);
        }
        this.updateSize();
    }

    public void setScalable() {
        this.projectWidth=false;
//        if(this.gdObject.scaleX != lastScaleX) {
//            logUtil.put("scaleX: " + this.gdObject.scaleX, this, commonStrings.PROCESS);
//        }
//        if(this.gdObject.scaleY != lastScaleY) {
//            logUtil.put("scaleY: " + this.gdObject.scaleY, this, commonStrings.PROCESS);
//        }
        
        if(this.scalableProcessor == ScalableBaseProcessor.getInstance()) {
            //logUtil.put("set maxscaleallowed 5", this, commonStrings.PROCESS);
            final int size = this.initIndexedAnimationInterfaceArrayP.length;
            for (int index = 0; index < size; index++) {
                this.initIndexedAnimationInterfaceArrayP[index].setMaxScale(5.0f, 5.0f);
            }
        }
        this.scalableProcessor = ScalableProcessor.getInstance();
    }

    public boolean isDestination(final GDGameLayer gdGameLayer) throws Exception {
        throw new RuntimeException();
    }

    public int AnimationFrameCount() throws Exception {
        return this.getIndexedAnimationInterface().getSize();
    }

    //private boolean isFirst = true;
    //private final String PAINT = "paint";
    @Override
    public void paint(final Graphics graphics)
    {
        this.paintView(graphics,this.viewOriginX,this.viewOriginY,false);
    }

    void paintView(final Graphics graphics,final int originX,final int originY,final boolean captured) {
        if (this.maskSource) { return; }
        final GDGameLayer source = this.spriteMask;
        if (source == this || !source.maskSource || source.assignment != this.maskAssignment) {
            this.paintContents(graphics,originX,originY,captured);
            return;
        }
        final GDObject mask = source.gdObject;
        final int width = Math.round(mask.width*Math.abs(mask.scaleX));
        final int height = Math.round(mask.height*Math.abs(mask.scaleY));
        if (width <= 0 || height <= 0) { return; }
        final int x = source.getXP() - (captured ? originX : source.viewOriginX) - (int)Math.round(width*mask.maskAnchorX);
        final int y = source.getYP() - (captured ? originY : source.viewOriginY) - (int)Math.round(height*mask.maskAnchorY);
        final int clipX = graphics.getClipX();
        final int clipY = graphics.getClipY();
        final int clipWidth = graphics.getClipWidth();
        final int clipHeight = graphics.getClipHeight();
        final GDCameraProjection projection = GDCameraProjection.getInstance();
        final int saved = projection.clipViewport(graphics,x,y,width,height);
        try {
            this.paintContents(graphics,originX,originY,captured);
        } finally {
            projection.restoreViewport(graphics,saved,clipX,clipY,clipWidth,clipHeight);
        }
    }

    private void paintContents(final Graphics graphics,final int originX,final int originY,final boolean captured) {
        if (!this.sceneLayerVisible) { return; }
        if (this.transition.length != 0) { this.transition[0].paint(graphics); return; }
        if (this.lightMap != GDLightMap.NONE) { this.lightMap.paint(graphics); return; }
        if (this.chatBubble != GDChatBubble.NONE) { this.chatBubble.paint(graphics,this); return; }
        try
        {
            super.paintFirst(graphics);

            //int x = this.x - quarterWidth;
            //int y = this.y - quarterHeight;
            final ViewPositionBase viewPosition = this.getViewPosition();
            final int x = viewPosition.getX()-originX;
            final int y = viewPosition.getY()-originY;
            if (this.strokeSurface != GDStrokeSurface.EMPTY) {
                this.strokeSurface.paint(graphics, x, y);
                return;
            }
            if (!captured && this.renderView!=GDRenderView.EMPTY
                    && this.renderView.paint(graphics,x,y,this.gdObject.width,this.gdObject.height)) { return; }

            //if(animationBehaviorBase.getInstance() == this.animationBehavior) {
            //if(this.indexedAnimationInterfaceArray[this.gdObject.animation] instanceof CustomTextAnimation) {
                //logUtil.put(new StringMaker().append(this.gdObject.name).append(viewPosition.getX()).append(commonSeps.SPACE).append(viewPosition.getY()).append(this.getWidth()).toString(), this, PAINT);
//            if(this.isFirst) {
//                this.isFirst = false;
                //logUtil.put(this.gdObject.name + indexedAnimationInterfaceArray[this.gdObject.animation], this, PAINT);
                //graphics.drawString(new StringMaker().append(this.gdObject.name).append(viewPosition.getX()).append(commonSeps.SPACE).append(viewPosition.getY()).append(this.getWidth()).toString(), x, y, 0);
                //graphics.drawImage(img, this.x, this.y, Graphics.TOP | Graphics.LEFT);
            //}
            
//            if(this.gdObject.animation > this.indexedAnimationInterfaceArray.length - 1) {
//                logUtil.put(new StringMaker().append(this.gdObject.name).append(commonSeps.COLON).append(this.gdObject.animation).append('>').append(this.indexedAnimationInterfaceArray.length).toString(), this, PAINT);
//            }

            //for (int index = 0; index < SIZE; index++) {
            final double zoom = captured ? 1.0 : this.viewZoom;
            final GDCameraProjection projection = GDCameraProjection.getInstance();
            final float widthScale=this.projectWidth ? Math.abs(this.gdObject.scaleX) : 1.0f;
            if (widthScale==0) { return; }
            final Graphics spriteGraphics=widthScale==1.0f ? graphics : projection.scaleWidth(graphics,widthScale,x);
            if (this.mirrored) { projection.reflect(graphics,zoom,y,this.gdObject.height); }
            else if (zoom != 1.0) { projection.transform(graphics,zoom); }
            if (this.sliderAngle!=0) {
                projection.rotateSlider(graphics,zoom,this.sliderAngle,x+(this.getX2()-this.getXP())/2,y+(this.getY2()-this.getYP())/2);
            }
            // World images already include the opacity in their pixel data.
            final GDRecolorizer palette = this.recolorizer;
            final boolean fade = this.gdObject.opacity < 255 && (palette == GDRecolorizer.EMPTY
                    ? this.worldImage.length == 0 : this.tiledImage || this.panelMargins.length > 0);
            final float previousAlpha = fade ? projection.beginOpacity(graphics, Math.max(0f, this.gdObject.opacity / 255f)) : 1f;
            try {
                if (this.field != GDMarchingField.EMPTY) { this.field.paintFill(graphics); }
                if (this.fieldMask != GDMarchingField.EMPTY && this.worldImage.length > 0) {
                    this.fieldMask.paint(spriteGraphics,this.worldImage[0],x,y);
                    return;
                }
                if (this.emitters.length != 0) {
                    this.emitters[0].paint(graphics, x, y);
                    return;
                }
                if (this.pathOverlay != GDPathMotion.EMPTY) { this.pathOverlay.paint(this,graphics,x,y); }
                if (this.viewControl != GDViewControl.EMPTY) { this.viewControl.paint(graphics,x,y); return; }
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
                    this.weaponHud.paint(graphics, x, y, System.currentTimeMillis());
                    return;
                }
                if (this.gamepadTester.length > 0) {
                    this.gamepadTester[0].paint(graphics, this, x, y);
                    return;
                }
                if (this.upgradePicker != GDUpgradePicker.EMPTY) {
                    this.upgradePicker.paint(graphics, x, y, this.gdObject.width, this.gdObject.height);
                    return;
                }
                if (this.abilities!=GDAbilityBar.EMPTY) { this.abilities.paint(graphics,x,y); return; }
                if (this.buttonEffect!=GDButtonEffect.EMPTY && this.buttonEffect.paint(graphics,x,y)) { return; }
                if (this.scrollView != GDScrollView.EMPTY) {
                    this.scrollView.paint(graphics,x,y);
                    return;
                }
                if (this.styledText != GDRichText.NONE && this.styledText.paint(graphics,this,x,y)) {
                    this.primitiveDrawing.paintXY(graphics,x,y);
                } else if (this.worldImage.length>0 || palette != GDRecolorizer.EMPTY) {
                    final GDWorldImage image = palette == GDRecolorizer.EMPTY ? this.worldImage[0]
                            : palette.frame(this.gdObject.animation, this.getIndexedAnimationInterface().getFrame());
                    if (this.pathFrame) {
                        final float sx=Math.abs(this.gdObject.scaleX);
                        final float sy=Math.abs(this.gdObject.scaleY);
                        image.draw(graphics,x-(int)Math.round(this.pathOriginX*sx),y-(int)Math.round(this.pathOriginY*sy),
                                this.gdObject.Angle(),Math.round(this.gdObject.width*sx),Math.round(this.gdObject.height*sy));
                    } else if (this.panelMargins.length > 0) {
                        image.panel(graphics, x, y, this.gdObject.width, this.gdObject.height, this.panelMargins, this.panelTiled);
                    } else if (this.tiledImage) {
                        image.tile(graphics,x,y,this.gdObject.width,this.gdObject.height,
                                (int)Math.floor(this.textureOffsetX),(int)Math.floor(this.textureOffsetY),(int)this.gdObject.opacity);
                    } else {
                        final int rgb=this.gdObject.basicColor==BasicColorFactory.getInstance().NULL_COLOR
                                ? 0xffffff : this.gdObject.basicColor.intValue() & 0xffffff;
                        final int opacity=Math.max(0,Math.min(255,(int)this.gdObject.opacity));
                        if (this.worldImage == this.gdObject.sharedFrame && this.worldImage.length > 0
                                && palette == GDRecolorizer.EMPTY && rgb == 0xffffff && opacity == 255
                                && this.gdObject.Angle() == 0 && this.gdObject.width == image.getSource().getWidth()
                                && this.gdObject.height == image.getSource().getHeight()) {
                            // The graphics backend clips a full shared tile after applying the camera transform.
                            graphics.drawImage(image.getSource(), x, y, Graphics.LEFT | Graphics.TOP);
                        } else {
                            image.draw(graphics,x-this.skeleton.offsetX(this.gdObject.width),
                                    y-this.skeleton.offsetY(this.gdObject.height),this.gdObject.Angle(),this.gdObject.width,this.gdObject.height,
                                    opacity<<24 | rgb);
                        }
                    }
                } else if (this.bitmapText == GDBitmapText.EMPTY) {
                    if (this.centeredTextBox) {
                        final TextInterface text = (TextInterface) this.initIndexedAnimationInterfaceArrayP[0];
                        final int textX = x + (this.gdObject.width - text.getWidth()) / 2;
                        final int textY = y - text.getFontHeight() / 2;
                        this.indexedAnimationInterfaceArrayP[this.gdObject.animation].paintXY(spriteGraphics, textX, textY);
                    } else if (this.spriteRasterWidth > 0) {
                        final int width = this.gdObject.width;
                        final int height = this.gdObject.height;
                        final int left = spriteGraphics.getClipX();
                        final int top = spriteGraphics.getClipY();
                        final int clipWidth = spriteGraphics.getClipWidth();
                        final int clipHeight = spriteGraphics.getClipHeight();
                        final int saved = projection.clipViewport(spriteGraphics, x, y, width, height);
                        try {
                            final boolean transformed = projection.viewport(spriteGraphics, x, y,
                                    (float)width / this.spriteRasterWidth, (float)height / this.spriteRasterHeight);
                            this.indexedAnimationInterfaceArrayP[this.gdObject.animation].paintXY(spriteGraphics,
                                    transformed ? 0 : x, transformed ? 0 : y);
                        } finally {
                            projection.restoreViewport(spriteGraphics, saved, left, top, clipWidth, clipHeight);
                        }
                    } else {
                        this.indexedAnimationInterfaceArrayP[this.gdObject.animation].paintXY(spriteGraphics, x, y);
                    }
                    this.primitiveDrawing.paintXY(graphics, x, y);
                } else if (this.gdObject.opacity > 0) {
                    this.bitmapText.paint(graphics,x,y);
                }
            } finally {
                if (fade) { projection.endOpacity(graphics, previousAlpha); }
                if (this.sliderAngle!=0 || this.mirrored || zoom != 1.0) { projection.transform(graphics,1.0); }
            }
            
            if (this.titleMenu != GDTitleMenu.EMPTY) { this.titleMenu.paint(graphics,x,y); }
            if (this.dialog != GDSettingsDialog.EMPTY) { this.dialog.paint(graphics,x,y); }
            if (this.shop != GDShopDialog.EMPTY) { this.shop.paint(graphics,x,y); }
            if (!this.floatingLabel.isEmpty()) { GDShopDialog.paintNotice(graphics,x,y,this.floatingLabel); }
            if (this.selector != GDLevelSelector.NONE) { this.selector.paint(graphics,x,y); }
            if (this.minimap != GDMinimap.NONE) { this.minimap.paint(graphics,x,y); }
            //this.paintPoints(graphics);
            // A bitmap font's atlas dimensions are unrelated to the visible text.
            if (!captured && !AndroidUtil.isAndroid() && this.bitmapText == GDBitmapText.EMPTY && this.worldImage.length==0) {
                this.paintDebug(graphics);
            }
            
            //if(this.gdObject instanceof GD1GDObjectsFactory.Icons) graphics.drawString(Integer.toString(((GD1GDObjectsFactory.Icons)this.gdObject).itemIndex), x, y, 0);
        }
        catch (Exception e)
        {
            //logUtil.put(new StringMaker().append(this.getName()).append(" GDObject name: ").append(this.gdObject.name).toString(), this, "paint");
            this.logUtil.put(this.commonStrings.EXCEPTION, this, "paint", e);
        }
        
    }

    @Override
    public void paintThreed(final Graphics graphics)
    {
        if (!this.sceneLayerVisible) { return; }
        try
        {
            final ViewPositionBase viewPosition = this.getViewPosition();
            final int x = viewPosition.getX()-this.viewOriginX;
            final int y = viewPosition.getY()-this.viewOriginY;
            final int z = viewPosition.getZ();

            this.indexedAnimationInterfaceArrayP[this.gdObject.animation].paintThreedXYZ(graphics, x, y, z);
            
            this.primitiveDrawing.paintThreedXYZ(graphics, x, y, z);

        }
        catch (Exception e)
        {
            this.logUtil.put(this.commonStrings.EXCEPTION, this, "paintThreed", e);
        }
    }
    
    //private final StringMaker stringBuilder = new StringMaker();
    //private final String F = "F";
    //private final String E = "E";
    public void paintPoints(final Graphics graphics) {

        //if(this.getName().startsWith(PLAYER_0)) {

            //final GDObjectStrings objectStrings = GDObjectStrings.getInstance();
            
            //this.basicSetColorUtil.setBasicColorP(graphics, BasicColorFactory.getInstance().AQUA);
        
//        for(int index = 0; index < 360; index+=30) {
//
//        final int x = (int) (noDecimalTrigTable.cos((short) index) * 16) / noDecimalTrigTable.SCALE;
//        final int y = (int) (noDecimalTrigTable.sin((short) index) * 16) / noDecimalTrigTable.SCALE;
//        //final int x = 0;
//        //final int y = 0;
//        final int startX = x - 5;
//        final int startY = y - 5;
//        final int endX = x + 5;
//        final int endY = y + 5;
//
//        final int halfWidth = this.getHalfWidth();
//        final int halfHeight = this.getHalfHeight();
//        graphics.drawLine(this.x + startX + halfWidth, this.y + y + halfHeight, this.x + endX + halfWidth, this.y + y + halfHeight);
//        graphics.drawLine(this.x + x + halfWidth, this.y + startY + halfHeight, this.x + x + halfWidth, this.y + endY + halfHeight);
//
//        stringBuilder.delete(0, stringBuilder.length());
//        logUtil.put(commonStrings.PROCESS, this, stringBuilder.append(commonStrings.EXCEPTION_LABEL).append(objectStrings.ANGLE).appendint(index).append(commonSeps.COLON).append(this.x).append(commonSeps.COLON).append(x).append(commonSeps.COLON).append(halfWidth).toString());
//        
//        }
        
            //final short angle = this.getRotationAnimationInterface().getAngleInfo().getAngle() - 90;
//            final short angle = this.gdObject.angle;
//
//            int adjustedAngle = angle;
//            while (adjustedAngle > 359) {
//                adjustedAngle -= 360;
//            }
//            while (adjustedAngle < 0) {
//                adjustedAngle += 360;
//            }
//
//            if (angle != this.gdObject.angle) {
//                stringBuilder.delete(0, stringBuilder.length());
//                logUtil.put(commonStrings.PROCESS, this, stringBuilder.append(commonStrings.EXCEPTION_LABEL).append(angle).append(commonSeps.COLON).append(this.gdObject.angle).toString());
//            } else {
//                stringBuilder.delete(0, stringBuilder.length());
//                logUtil.put(commonStrings.PROCESS, this, stringBuilder.append(commonStrings.EXCEPTION_LABEL).append(angle).toString());
//            }
//
//            final int x = (int) (noDecimalTrigTable.cos((short) adjustedAngle) * 16) / noDecimalTrigTable.SCALE;
//            final int y = (int) (noDecimalTrigTable.sin((short) adjustedAngle) * 16) / noDecimalTrigTable.SCALE;
//            graphics.drawString(F, this.x + x + this.getHalfWidth(), this.y + y + this.getHalfHeight(), 0);
//            final int x2 = (int) (noDecimalTrigTable.cos((short) adjustedAngle) * -16) / noDecimalTrigTable.SCALE;
//            final int y2 = (int) (noDecimalTrigTable.sin((short) adjustedAngle) * -16) / noDecimalTrigTable.SCALE;
//            graphics.drawString(E, this.x + x2 + this.getHalfWidth(), this.y + y2 + this.getHalfHeight(), 0);

//        stringBuilder.delete(0, stringBuilder.length());
//        final String location = stringBuilder.append(Integer.toString(x)).append(',').append(Integer.toString(y)).toString();
//        
//        final ViewPositionBase viewPosition = this.getViewPosition();
//        final int viewX = viewPosition.getX();
//        final int viewY = viewPosition.getY();
//        graphics.drawString(location, viewX - this.getHalfWidth(), viewY - this.getHalfHeight(), 0);
//        graphics.drawString(location, viewX - this.getHalfWidth(), viewY - this.getHalfHeight() + this.getHeight() * 2, 0);
//        graphics.drawString(location, viewX - this.getHalfWidth() + this.getWidth() * 2, viewY - this.getHalfHeight(), 0);
//        graphics.drawString(location, viewX - this.getHalfWidth() + this.getWidth() * 2, viewY - this.getHalfHeight() + this.getHeight() * 2, 0);

//            this.basicSetColorUtil.setBasicColorP(graphics, BasicColorFactory.getInstance().GREEN);
//
//        if(this.getName().startsWith(PLAYER)) {
//            final GD1SpecialAnimationGlobals globals = GD1SpecialAnimationGlobals.getInstance();
//            final int x = this.gdObject.PointX(globals.firespot);
//            final int y = this.gdObject.PointY(globals.firespot);
//            //final int y = 0;
//            final int startX = x - 5;
//            final int startY = y - 5;
//            final int endX = x + 5;
//            final int endY = y + 5;
//
//            //final int halfWidth = this.getHalfWidth();
//            //final int halfHeight = this.getHalfHeight();
//            graphics.drawLine(startX, y, endX, y);
//            graphics.drawLine(x, startY, x, endY);
//
//        }
        //}
    }

//    private final String PLAYER = "player";
    
    public void paintAngle(final short angle, final Graphics graphics) {

            int adjustedAngle = angle;
//            while (adjustedAngle > 359) {
//                adjustedAngle -= 360;
//            }
//            while (adjustedAngle < 0) {
//                adjustedAngle += 360;
//            }

//            if (angle != this.gdObject.angle) {
//                stringBuilder.delete(0, stringBuilder.length());
//                logUtil.put(commonStrings.PROCESS, this, stringBuilder.append(commonStrings.EXCEPTION_LABEL).append(angle).append(commonSeps.COLON).append(this.gdObject.angle).toString());
//            } else {
//                stringBuilder.delete(0, stringBuilder.length());
//                logUtil.put(commonStrings.PROCESS, this, stringBuilder.append(commonStrings.EXCEPTION_LABEL).append(angle).toString());
//            }

//            final int x = (int) (noDecimalTrigTable.cos((short) adjustedAngle) * 48) / noDecimalTrigTable.SCALE;
//            final int y = (int) (noDecimalTrigTable.sin((short) adjustedAngle) * 48) / noDecimalTrigTable.SCALE;
////            //graphics.drawString(F, this.x + x + this.getHalfWidth(), this.y + y + this.getHalfHeight(), 0);
//            final int x2 = (int) (noDecimalTrigTable.cos((short) adjustedAngle) * -48) / noDecimalTrigTable.SCALE;
//            final int y2 = (int) (noDecimalTrigTable.sin((short) adjustedAngle) * -48) / noDecimalTrigTable.SCALE;
////            //graphics.drawString(E, this.x + x2 + this.getHalfWidth(), this.y + y2 + this.getHalfHeight(), 0);
//            graphics.drawLine(this.x + this.getHalfWidth(), this.y + this.getHalfHeight(), this.x + this.getHalfWidth() + x, this.y + this.getHalfHeight() + y);
//            graphics.drawLine(this.x + this.getHalfWidth(), this.y + this.getHalfHeight(), this.x + this.getHalfWidth() + x2, this.y + this.getHalfHeight() + y2);
    }

    @Override
    public void paintDebug(final Graphics graphics) {
        if (!this.sceneLayerVisible) { return; }
        
        //graphics.drawString(this.getName(), x, y, 0);
//        final StringMaker stringMaker = new StringMaker();
//        final CommonSeps commonSeps = CommonSeps.getInstance();

//        final int endX = (int) (this.x + (this.velocityInterface.getVelocityXBasicDecimalP().getUnscaled() / 10));
//        final int endY = (int) (this.y + (this.velocityInterface.getVelocityYBasicDecimalP().getUnscaled() / 10));
//        this.basicSetColorUtil.setBasicColorP(graphics, BasicColorFactory.getInstance().AQUA);
//        graphics.drawLine(this.x + this.getHalfWidth(), this.y + this.getHalfHeight(), endX + this.getHalfWidth(), endY + this.getHalfHeight());
//
//        //graphics.drawString(Integer.toString(this.getRotationAnimationInterface().getAngleInfo().getAngle()), this.x, this.y, 0);
//        
//        this.basicSetColorUtil.setBasicColorP(graphics, BasicColorFactory.getInstance().LIGHT_GREEN);
//        this.paintAngle(this.getRotationAnimationInterface().getAngleInfo().getAngle(), graphics);
//        this.basicSetColorUtil.setBasicColorP(graphics, BasicColorFactory.getInstance().LIGHT_RED);
//        this.paintAngle((short) this.getRotationAnimationInterface().getFrame(), graphics);
        
//        final ViewPositionBase viewPosition = this.getViewPosition();
//        final int viewX = viewPosition.getX();
//        final int viewY = viewPosition.getY();
//        graphics.drawString(stringMaker.append(viewX).append(commonSeps.COMMA).append(viewY).toString(), x, y, 0);
        //logUtil.put("viewX: " + viewX + " viewY: " + viewY, this, "paint");
//        this.basicSetColorUtil.setBasicColorP(graphics, BasicColorFactory.getInstance().PINK);
//        graphics.drawRect(viewX - this.getHalfWidth(), viewY - this.getHalfHeight(), this.getWidth() * 2, this.getHeight() * 2);

        super.paintDebug(graphics);

//        this.basicSetColorUtil.setBasicColorP(graphics, BasicColorFactory.getInstance().WHITE);
//        graphics.drawString(stringMaker.append(c).append(commonSeps.COMMA).append(r).append(commonSeps.COLON).toString(), x + 5, y + 10, 0);        
//        final GDGameLayer PlatformerMapGDGameLayer = (GDGameLayer) globals.PlatformerMapGDGameLayerList.get(0);
//        final GD0GDObjectsFactory.PlatformerMap PlatformerMap = (GD0GDObjectsFactory.PlatformerMap) PlatformerMapGDGameLayer.gdObject;                                
//        EnemiesGDGameLayer.c = PlatformerMap.placementXIntArray[PlatformerMap.placementIntArray[PlatformerMap.placementIndex]] / 24;
//        EnemiesGDGameLayer.r = PlatformerMap.placementYIntArray[PlatformerMap.placementIntArray[PlatformerMap.placementIndex]] / 24;
//        stringBuilder.delete(0, stringBuilder.length());
//        logUtil.put(stringBuilder.append(" c: ").append(EnemiesGDGameLayer.c).append(" r: ").append(EnemiesGDGameLayer.r).toString(), this, commonStrings.PROCESS);

        this.getCollidableInferface().paint(this, graphics);
    }
        
//    public int c;
//    public int r;

    public void setBasicColor(final BasicColor basicColor) {
        this.initIndexedAnimationInterfaceArrayP[0].setBasicColorP(basicColor);
    }

    public void setBackgroundBasicColor(final BasicColor basicColor)
    {
        this.initIndexedAnimationInterfaceArrayP[0].setBackgroundBasicColorP(basicColor);
    }
    
    public void setText(final int value) {
        this.setText(Integer.toString(value));
    }
    
    public void setText(final String text) {
        
        final TextInterface textInterface = ((TextInterface) this.initIndexedAnimationInterfaceArrayP[0]);
        
        if(text == null) {
            textInterface.setTextWithOnMeasure(this.stringUtil.EMPTY_STRING, this.textChangeListener);
        } else {
            textInterface.setTextWithOnMeasure(text, this.textChangeListener);
        }
        
    }

    public void onMeasure() {
        throw new RuntimeException();
    }

    public boolean textEntryActive;
    public String textEntryValue = "";

    public String Text() {
        if (this.textEntryActive) {
            return this.textEntryValue;
        }
        final TextInterface textInterface = ((TextInterface) this.initIndexedAnimationInterfaceArrayP[0]);
        return textInterface.getText();
    }

    public GDTwodBehavior getDimensionalBehavior() {
        return this.dimensionalBehavior;
    }

    public void setValue(final int value) {
        throw new RuntimeException();
    }
    
    public int Value() {
        throw new RuntimeException();
    }
    
    @Override
    public void toStringAppend(final StringMaker stringBuffer) {

        super.toStringAppend(stringBuffer);
        if(this.dimensionalBehavior != null) {
            this.dimensionalBehavior.getAnimationBehavior().toString(this.gdObject, stringBuffer);
        }
        stringBuffer.append(this.gdObject.toString());
    }    
    
    public String toString()
    {
        final StringMaker stringBuffer = new StringMaker();

        this.toStringAppend(stringBuffer);
 
        return stringBuffer.toString();
    }
    
}
