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
import org.allbinary.game.canvas.GDQuestUI_Panel;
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
using StringTools;
using jre.lang.JavaStringMethods;

@:allow(org.allbinary.game.layer) class GDGameLayer extends MultiPlayerGameLayer {
    public final stringUtil : StringUtil;
    public final frameUtil : FrameUtil;
    private static final HACK_ANIMATION_NAME : String = "ttack";
    private final scaleFactorFactory : ScaleFactorFactory;
    public final SCALE_FACTOR : Int;
    public final SCALE_FACTOR2 : Int;
    public final quarterWidth : Int;
    public final quarterHeight : Int;
    public final combatBaseBehaviorP : CombatBaseBehavior;
    public final initIndexedAnimationInterfaceArrayP : haxe.ds.Vector<IndexedAnimation>;
    public var indexedAnimationInterfaceArrayP : haxe.ds.Vector<IndexedAnimation>;
    private final resetAnimationBehavior : ResetAnimationBehavior = null;
    public final velocityInterface : VelocityProperties;
    public var realX : haxe.Int64 = haxe.Int64.ofInt(0);
    public var realY : haxe.Int64 = haxe.Int64.ofInt(0);
    private final dimensionalBehavior : GDTwodBehavior;
    public final gameLayerList : BasicArrayList;
    public final gameLayerDestroyedList : BasicArrayList;
    public final behaviorList : BasicArrayList;
    public final rectangleArrayOfArrays : haxe.ds.Vector<haxe.ds.Vector<Rectangle>>;
    public final linkedGDGameLayerList : BasicArrayList;
    public static final NO_TILE_SURFACES : haxe.ds.Vector<Int> = haxe.ds.Vector.fromArrayCopy([for (index in 0...0) 0]);
    public var tileSurfaces : haxe.ds.Vector<Int>;
    private var spriteMask : GDGameLayer;
    private var maskSource : Bool = false;
    private var assignment : Int = 0;
    private var maskAssignment : Int = 0;
    public function clipToSprite(source : GDGameLayer, anchorX : Float, anchorY : Float) : Void {
        if (source == this) {
            return;
        }
        this.spriteMask = source;
        this.maskAssignment = source.assignment;
        source.maskSource = true;
        source.gdObject.maskAnchorX = anchorX;
        source.gdObject.maskAnchorY = anchorY;
    }

    public var bitmapText : GDBitmapText;
    public var rectanglePath : GDRectanglePath;
    public var strokeSurface : GDStrokeSurface;
    public function initPathDrawing(...args : Dynamic) : Dynamic {
        if (args.length == 4) {
            this.initPathDrawing_boolean_int_int_int(args[0], args[1], args[2], args[3]);
            return null;
        }
        if (args.length == 5) {
            this.initPathDrawing_boolean_int_int_int_boolean(args[0], args[1], args[2], args[3], args[4]);
            return null;
        }
        throw new jre.lang.IllegalArgumentException("No matching overload: initPathDrawing");
    }

    public function initPathDrawing_boolean_int_int_int(absolute : Bool, fill : Int, outline : Int, thickness : Int) : Void {
        this.initPathDrawing_boolean_int_int_int_boolean(absolute, fill, outline, thickness, true);
    }

    public function initPathDrawing_boolean_int_int_int_boolean(absolute : Bool, fill : Int, outline : Int, thickness : Int, clearBetweenFrames : Bool) : Void {
        final drawing : GDPrimitiveDrawing = new GDPrimitiveDrawing();
        drawing.clearBetweenFrames = clearBetweenFrames;
        drawing.absolute = absolute;
        drawing.color(true, fill);
        drawing.color(false, outline);
        drawing.outlineSize = thickness;
        this.primitiveDrawing = drawing;
    }

    public function initRectanglePath(width : Float, height : Float, horizontal : Float, vertical : Float, clockwise : Bool, corner : String, easing : String) : Void {
        this.rectanglePath = new GDRectanglePath(this, width, height, horizontal, vertical, clockwise, corner, easing);
    }

    // throws Exception
    public static function rectangleCoordinate(owners : BasicArrayList, property : String) : Int {
        if (owners.size() == 0) {
            return 0;
        }
        final owner : GDGameLayer = (cast owners.get(0) : GDGameLayer);
        return jre.lang.JavaNumber.toInt(jre.lang.JavaMath.roundF(owner.rectanglePath.value(property)));
    }

    public var abilities : GDAbilityBar;
    // throws Exception
    public function initAbilityBar(atlas : String, names : String, width : Int, height : Int, x : Int, y : Int, size : Int, spacing : Int, vertical : Bool, keys : Bool) : Void {
        this.abilities = new GDAbilityBar(atlas, names, width, height, x, y, size, spacing, vertical, keys);
        this.gdObject.updateSize(width, height);
        this.setWidth(width);
        this.setHeight(height);
    }

    private var scoreField : Float = 0.0;
    public var viewControl : GDViewControl;
    public function control() : GDViewControl {
        if (jre.lang.JavaNumber.promoted(this.viewControl == GDViewControl.EMPTY)) {
            this.viewControl = new GDViewControl();
        }
        return this.viewControl;
    }

    public var field : GDMarchingField;
    public var fieldMask : GDMarchingField;
    public function initField(width : Int, height : Int, cellWidth : Int, cellHeight : Int) : Void {
        this.field = new GDMarchingField(width, height, cellWidth, cellHeight);
    }

    private var barMaximum : Int = 0;
    private var barValueField : Float = 0.0;
    // throws Exception
    public function initResourceBar(maximum : Int, value : Float) : Void {
        this.barMaximum = maximum;
        this.setBarValue(value);
    }

    public function barValue() : Float {
        return this.barValueField;
    }

    // throws Exception
    public function setBarValue(value : Float) : Void {
        this.barValueField = jre.lang.JavaMath.dmax(0, jre.lang.JavaMath.dmin(value, this.barMaximum));
        final frame : Int = (jre.lang.JavaMath.roundD(this.barValueField)).low;
        if (this.gdObject.setAnimationByIndex(frame)) {
            this.resetAnimation();
        }
    }

    public function score() : Float {
        return this.scoreField;
    }

    public function setScore(value : Float) : Void {
        this.scoreField = value;
        this.bitmapText.setText("@" + ((value == jre.lang.JavaNumber.toFloat(jre.lang.JavaMath.d2l(value)) ? Std.string(jre.lang.JavaMath.d2l(value)) : Std.string(value))));
    }

    // throws Exception
    public function initScore(asset : String, metrics : String, width : Int, height : Int, rgb : Int, value : Float) : Void {
        this.initBitmapText(asset, metrics, 1.0, 0, 0xffffff, "");
        this.bitmapText.colorGlyphs("0123456789-.", rgb);
        this.gdObject.updateSize(width, height);
        this.setWidth(width);
        this.setHeight(height);
        this.setScore(value);
    }

    public var scrollView : GDScrollView;
    public var buttonEffect : GDButtonEffect;
    // throws Exception
    public function initScrollView(asset : String, width : Int, height : Int, track : Int, thumb : Int) : Void {
        this.scrollView = new GDScrollView(asset, width, height, track, thumb);
        this.gdObject.updateSize(width, height);
        this.setWidth(width);
        this.setHeight(height);
    }

    private var styledText : GDRichText;
    public function textStyle() : GDRichText {
        if (jre.lang.JavaNumber.promoted(this.styledText == GDRichText.NONE)) {
            this.styledText = new GDRichText();
        }
        return this.styledText;
    }

    public function setTextGeometry(width : Int, height : Int) : Void {
        this.gdObject.updateSize(width, height);
        this.setWidth(width);
        this.setHeight(height);
    }

    // throws Exception
    public function initBitmapText(image : String, metrics : String, scale : Float, wrap : Int, tint : Int, initial : String) : Void {
        if (jre.lang.JavaNumber.promoted(this.bitmapText == GDBitmapText.EMPTY)) {
            this.bitmapText = new GDBitmapText(image, metrics, scale, wrap, tint, initial);
        }
    }

    public var pathOverlay : GDPathMotion;
    private static final NO_WORLD_IMAGE : haxe.ds.Vector<GDWorldImage> = haxe.ds.Vector.fromArrayCopy([for (index in 0...0) null]);
    private static final SHARED_FRAME_FACTORY : haxe.ds.Vector<AnimationInterfaceFactoryInterface> = haxe.ds.Vector.fromArrayCopy(([NullRotationAnimationFactory.getFactoryInstance()] : Array<AnimationInterfaceFactoryInterface>));
    private static final NO_EMITTERS : haxe.ds.Vector<GDParticleEmitter> = haxe.ds.Vector.fromArrayCopy([for (index in 0...0) null]);
    public var emitters : haxe.ds.Vector<GDParticleEmitter>;
    public var tiledImage : Bool = false;
    private var mirrored : Bool = false;
    // throws Exception
    public function reflect(source : GDGameLayer, x : Int, y : Int, opacity : Int) : Void {
        this.mirrored = true;
        final original : GDObject = source.gdObject;
        this.gdObject.zOrder = original.zOrder - 1;
        this.setPosition(x, y, this.gdObject.zOrder);
        this.gdObject.opacity = jre.lang.JavaMath.max(0, jre.lang.JavaMath.imin(255, opacity));
        this.gdObject.scaleX = original.scaleX;
        if (original.animation < this.initIndexedAnimationInterfaceArrayP.length) {
            this.gdObject.animation = original.animation;
            this.initIndexedAnimationInterfaceArrayP[original.animation].setFrame(source.initIndexedAnimationInterfaceArrayP[original.animation].getFrame());
        }
        this.gdObject.setAngle((((jre.lang.JavaNumber.toInt(-original.Angle())) << 16) >> 16), this);
        this.updateGDObject(0);
    }

    private var unitWidth : Int = 0;
    private var fullWidth : Int = 0;
    public function configureUnits(unitWidth : Int, width : Int, height : Int) : Void {
        if (this.unitWidth == 0) {
            this.unitWidth = unitWidth;
            this.fullWidth = width;
            this.gdObject.updateSize(width, height);
        }
    }

    public function setUnits(value : Float) : Void {
        if (this.unitWidth > 0) {
            this.gdObject.updateSize(jre.lang.JavaMath.d2i(jre.lang.JavaMath.dmax(0, jre.lang.JavaMath.dmin(this.fullWidth, value * this.unitWidth))), this.gdObject.height);
        }
    }

    private var panelMargins : haxe.ds.Vector<Int>;
    private var panelTiled : Bool = false;
    public function configurePanel(left : Int, top : Int, right : Int, bottom : Int, tiled : Bool) : Void {
        if (this.panelMargins.length == 0) {
            this.panelMargins = haxe.ds.Vector.fromArrayCopy(([left, top, right, bottom] : Array<Int>));
            this.panelTiled = tiled;
        }
    }

    public var textureOffsetX : Float = 0.0;
    public var textureOffsetY : Float = 0.0;
    public var worldImage : haxe.ds.Vector<GDWorldImage>;
    public var recolorizer : GDRecolorizer;
    public var skeleton : GDSkeletalSprite;
    public var tiledScene : GDTiledScene;
    public var grid : GDMutableGrid;
    // throws Exception
    public function initGrid(image : String, atlas : String, columns : Int, rows : Int, size : Int, cells : String, solid : String) : Void {
        this.worldImage = haxe.ds.Vector.fromArrayCopy(([new GDWorldImage(image)] : Array<GDWorldImage>));
        this.grid = new GDMutableGrid(this, atlas, columns, rows, size, cells, solid);
    }

    // throws Exception
    public function initTiledScene(image : String, map : String, mode : String, index : Int, fps : Float, speed : Float) : Void {
        this.worldImage = haxe.ds.Vector.fromArrayCopy(([new GDWorldImage(image)] : Array<GDWorldImage>));
        this.tiledScene = new GDTiledScene(map, mode, index, fps, speed);
    }

    private var pathFrameField : Bool = false;
    private var pathOriginX : Float = 0.0;
    private var pathOriginY : Float = 0.0;
    private var hasPathBoxField : Bool = false;
    private var pathLeft : Float = 0.0;
    private var pathTop : Float = 0.0;
    private var pathRight : Float = 0.0;
    private var pathBottom : Float = 0.0;
    public function pathBox(x1 : Int, y1 : Int, x2 : Int, y2 : Int) : Void {
        final sx : Float = jre.lang.JavaNumber.toFloat(jre.lang.JavaMath.abs(this.gdObject.scaleX));
        final sy : Float = jre.lang.JavaNumber.toFloat(jre.lang.JavaMath.abs(this.gdObject.scaleY));
        this.pathLeft = (jre.lang.JavaNumber.toFloat(jre.lang.JavaMath.imin(x1, x2)) -this.pathOriginX) * sx;
        this.pathTop = (jre.lang.JavaNumber.toFloat(jre.lang.JavaMath.imin(y1, y2)) -this.pathOriginY) * sy;
        this.pathRight = (jre.lang.JavaNumber.toFloat(jre.lang.JavaMath.imax(x1, x2)) -this.pathOriginX) * sx;
        this.pathBottom = (jre.lang.JavaNumber.toFloat(jre.lang.JavaMath.imax(y1, y2)) -this.pathOriginY) * sy;
        this.hasPathBoxField = true;
    }

    public function hasPathBox() : Bool {
        return this.hasPathBoxField && jre.lang.JavaNumber.promoted(this.gdObject.Angle() == 0);
    }

    public function pathContact(other : GDGameLayer) : Bool {
        return jre.lang.JavaNumber.promoted(this.getXP() + this.pathRight >= other.getXP() + other.pathLeft) && jre.lang.JavaNumber.promoted(other.getXP() + other.pathRight >= this.getXP() + this.pathLeft) && jre.lang.JavaNumber.promoted(this.getYP() + this.pathBottom >= other.getYP() + other.pathTop) && jre.lang.JavaNumber.promoted(other.getYP() + other.pathBottom >= this.getYP() + this.pathTop);
    }

    public function hasPathOrigin() : Bool {
        return this.pathFrameField && (this.pathOriginX != 0.0 || this.pathOriginY != 0.0);
    }

    public function spriteOriginX() : Int {
        return (jre.lang.JavaMath.roundD(cast (jre.lang.JavaNumber.promoted(this.pathOriginX* jre.lang.JavaNumber.toFloat(jre.lang.JavaMath.abs(this.gdObject.scaleX)))))).low;
    }

    public function spriteOriginY() : Int {
        return (jre.lang.JavaMath.roundD(cast (jre.lang.JavaNumber.promoted(this.pathOriginY* jre.lang.JavaNumber.toFloat(jre.lang.JavaMath.abs(this.gdObject.scaleY)))))).low;
    }

    public function pathContains(x : Int, y : Int) : Bool {
        final sx : Float = jre.lang.JavaNumber.toFloat(jre.lang.JavaMath.abs(this.gdObject.scaleX));
        final sy : Float = jre.lang.JavaNumber.toFloat(jre.lang.JavaMath.abs(this.gdObject.scaleY));
        final dx : Float = x - this.getXP() + this.pathOriginX * sx;
        final dy : Float = y - this.getYP() + this.pathOriginY * sy;
        return dx >= 0.0 && dx < jre.lang.JavaNumber.promoted(jre.lang.JavaNumber.toFloat(this.gdObject.width) *sx) && dy >= 0.0 && dy < jre.lang.JavaNumber.promoted(jre.lang.JavaNumber.toFloat(this.gdObject.height) *sy);
    }

    public function pathFrame(frame : haxe.ds.Vector<GDWorldImage>, originX : Float, originY : Float) : Void {
        this.hasPathBoxField = false;
        this.worldImage = frame;
        this.pathFrameField = true;
        this.pathOriginX = originX;
        this.pathOriginY = originY;
    }

    private var sliderAngle : Int = 0;
    public function setSliderAngle(angle : Int) : Void {
        this.sliderAngle = (GDCameraProjection.getInstance().supportsSliderRotation() ? angle : 0);
    }

    public function sliderCoordinate(x : Int, y : Int, horizontal : Bool) : Int {
        if (this.sliderAngle == 0) {
            return (horizontal ? x : y);
        }
        final centerX : Float = jre.lang.JavaNumber.promoted((this.getXP() + this.getX2()) * 0.5);
        final centerY : Float = jre.lang.JavaNumber.promoted((this.getYP() + this.getY2()) * 0.5);
        final angle : Float = ((this.sliderAngle) * Math.PI / 180);
        final dx : Float = x - centerX;
        final dy : Float = y - centerY;
        return (jre.lang.JavaMath.roundD((horizontal ? centerX + dx * Math.cos(angle) + dy * Math.sin(angle) : centerY - dx * Math.sin(angle) + dy * Math.cos(angle)))).low;
    }

    public var viewOriginX : Int = 0;
    public var renderView : GDRenderView;
    public var lightMap : GDLightMap;
    public var selector : GDLevelSelector;
    // throws Exception
    public function initSelector(resource : String, total : Int, unlocked : Int, showStars : Bool, positions : haxe.ds.Vector<Int>) : Void {
        if (jre.lang.JavaNumber.promoted(this.selector == GDLevelSelector.NONE)) {
            this.selector = new GDLevelSelector(resource, total, unlocked, showStars, positions);
        }
    }

    public var minimap : GDMinimap;
    public var chatBubble : GDChatBubble;
    public function beginMap(follow : Bool, round : Bool, rotate : Bool, padding : Float, range : Float, speed : Float, left : Float, top : Float, areaWidth : Float, areaHeight : Float, shiftX : Int, shiftY : Int, elapsed : haxe.Int64) : Void {
        if (jre.lang.JavaNumber.promoted(this.minimap == GDMinimap.NONE)) {
            this.minimap = new GDMinimap();
        }
        this.minimap.begin(this, follow, round, rotate, padding, range, speed, left, top, areaWidth, areaHeight, shiftX, shiftY, elapsed);
    }

    public var viewOriginY : Int = 0;
    public var viewZoom : Float;
    private static final MAX_ANDROID_SPRITE_EDGE : Int = 2048;
    private final spriteRasterWidth : Int = 0;
    private final spriteRasterHeight : Int = 0;
    private var projectWidth : Bool;
    public var titleMenu : GDTitleMenu;
    public var upgradePicker : GDUpgradePicker;
    public var gamepadTester : haxe.ds.Vector<GDGamepadTester>;
    public var weaponHud : GDWeaponHud;
    public var characterSelector : GDCharacterSelector;
    public var questPanel : GDQuestUI_Panel;
    public function configureCharacterSelector(labels : haxe.ds.Vector<String>, bounds : haxe.ds.Vector<Int>, animations : haxe.ds.Vector<haxe.ds.Vector<String>>) : Void {
        this.gdObject.updateSize(bounds[0], bounds[1]);
        this.updateSize();
        this.characterSelector = new GDCharacterSelector(labels, bounds, animations);
    }

    public function configureWeaponHud(width : Int, height : Int, hotkeys : Bool) : Void {
        this.gdObject.width = width;
        this.gdObject.height = height;
        this.weaponHud = new GDWeaponHud(width, height, hotkeys);
    }

    public var gameOverDialog : GDGameOverDialog;
    public var dialogueBox : GDDialogueBox;
    public var transition : haxe.ds.Vector<GDFlashTransition>;
    public function configureUpgradePicker(title : String, subtitle : String, rerollText : String, rerolls : Int, spacing : Int, pause : Bool, darken : Bool, escape : Bool) : Void {
        this.upgradePicker = new GDUpgradePicker(title, subtitle, rerollText, rerolls, spacing, pause, darken, escape);
    }

    public var dialog : GDSettingsDialog;
    public var shop : GDShopDialog;
    public var floatingLabel : String;
    public var sceneLayerVisible : Bool;
    public var gdObject : GDObject;
    public var primitiveDrawing : Animation;
    public var scalableProcessor : ScalableBaseProcessor;
    public var moveProcessor : Processor;
    public var processor : Processor;
    public var velocityBehavior : VelocityBehaviorBase;
    private var centeredTextBox : Bool = false;
    public function configureCenteredText(width : Int, height : Int) : Void {
        this.centeredTextBox = true;
        this.gdObject.width = width;
        this.gdObject.height = height;
        this.updateSize();
    }

    public function hitTop() : Int {
        return jre.lang.JavaNumber.toInt(this.getYP() - ((this.centeredTextBox ? jre.lang.JavaNumber.divide(this.gdObject.height, 2) : 0)));
    }

    public function hitBottom() : Int {
        return jre.lang.JavaNumber.toInt(this.getY2() - ((this.centeredTextBox ? jre.lang.JavaNumber.divide(this.gdObject.height, 2) : 0)));
    }

    // throws Exception
    public function configureTextBackdrop(resource : String) : Void {
        GDCameraProjection.getInstance().textBackdrop(this, resource);
    }

    private var textChangeListener : TextChangeListener;
    public function new(primitiveDrawing : Animation, gameLayerList : BasicArrayList, gameLayerDestroyedList : BasicArrayList, behaviorList : BasicArrayList, velocityInterface : VelocityProperties, remoteInfo : RemoteInfo, groupInterface : haxe.ds.Vector<Group>, gdName : String, animationInterfaceFactoryInterfaceArray : haxe.ds.Vector<AnimationInterfaceFactoryInterface>, proceduralAnimationInterfaceFactoryInterfaceArray : haxe.ds.Vector<BasicAnimationInterfaceFactoryInterface>, layerInfo : Rectangle, rectangleArrayOfArrays : haxe.ds.Vector<haxe.ds.Vector<Rectangle>>, viewPosition : ViewPosition, gdObject : GDObject, animationBehavior : GDAnimationBehaviorBase, rotationAdjustment : Bool) {
        super(remoteInfo, groupInterface, gdName, layerInfo, viewPosition);
        this.stringUtil = StringUtil.getInstance();
        this.frameUtil = FrameUtil.getInstance();
        this.scaleFactorFactory = ScaleFactorFactory.getInstance();
        this.SCALE_FACTOR = this.scaleFactorFactory.DEFAULT_SCALE_FACTOR;
        this.SCALE_FACTOR2 = this.SCALE_FACTOR * 2;
        this.quarterWidth = jre.lang.JavaNumber.toInt((this.getHalfWidth() >> 1) - 1);
        this.quarterHeight = jre.lang.JavaNumber.toInt((this.getHalfHeight() >> 1) - 1);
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
        this.panelMargins = haxe.ds.Vector.fromArrayCopy([for (index in 0...0) 0]);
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
        this.questPanel = GDQuestUI_Panel.EMPTY;
        this.gameOverDialog = GDGameOverDialog.EMPTY;
        this.dialogueBox = GDDialogueBox.EMPTY;
        this.transition = GDFlashTransition.NONE;
        this.dialog = GDSettingsDialog.EMPTY;
        this.shop = GDShopDialog.EMPTY;
        this.floatingLabel = "";
        this.sceneLayerVisible = true;
        this.scalableProcessor = ScalableBaseProcessor.getInstance();
        this.moveProcessor = new GDGameLayer_MoveProcessor(this, this);
        this.processor = this.moveProcessor;
        this.velocityBehavior = DragVelocityBehavior.instance;
        this.textChangeListener = new GDGameLayer_GDTextChangeListener(this, this);
        this.timedAnimation = -1;
        this.textEntryValue = "";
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
        final factories : haxe.ds.Vector<AnimationInterfaceFactoryInterface> = (this.worldImage.length == 0 ? animationInterfaceFactoryInterfaceArray : GDGameLayer.SHARED_FRAME_FACTORY);
        final size : Int = factories.length;
        final spriteProjection : GDCameraProjection = GDCameraProjection.getInstance();
        final rasterLimit : Int = (AndroidUtil.isAndroid() ? GDGameLayer.MAX_ANDROID_SPRITE_EDGE : Integer.MAX_VALUE);
        final targetWidth : Int = this.gdObject.Width(NullGraphics.NULL_GRAPHICS);
        final targetHeight : Int = this.gdObject.Height(NullGraphics.NULL_GRAPHICS);
        final longestSide : Int = jre.lang.JavaMath.imax(targetWidth, targetHeight);
        if (longestSide > rasterLimit && targetWidth > 0 && targetHeight > 0) {
            this.spriteRasterWidth = jre.lang.JavaMath.imax(1, ((jre.lang.JavaMath.ldiv(haxe.Int64.ofInt(targetWidth) * haxe.Int64.ofInt(rasterLimit), haxe.Int64.ofInt(longestSide)))).low);
            this.spriteRasterHeight = jre.lang.JavaMath.imax(1, ((jre.lang.JavaMath.ldiv(haxe.Int64.ofInt(targetHeight) * haxe.Int64.ofInt(rasterLimit), haxe.Int64.ofInt(longestSide)))).low);
        } else {
            this.spriteRasterWidth = 0;
            this.spriteRasterHeight = 0;
        }
        for (index in 0...size) {
            final animationName : String = this.gdObject.getAnimationFromIndex(index);
            final scaleProperties : ScaleProperties = new ScaleProperties();
            scaleProperties.scaleX = jre.lang.JavaNumber.promoted(this.gdObject.initScaleX * this.gdObject.customScale);
            scaleProperties.scaleY = jre.lang.JavaNumber.promoted(this.gdObject.initScaleY * this.gdObject.customScale);
            scaleProperties.scaleWidth = (this.spriteRasterWidth > 0 ? this.spriteRasterWidth : targetWidth);
            scaleProperties.scaleHeight = (this.spriteRasterHeight > 0 ? this.spriteRasterHeight : targetHeight);
            if (this.spriteRasterWidth == 0 && animationName != StringUtil.getInstance().EMPTY_STRING && jre.lang.JavaNumber.promoted(animationName.indexOf(jre.lang.JavaString.text(GDGameLayer.HACK_ANIMATION_NAME)) >= 0)) {
                scaleProperties.shouldScale = true;
            }
            if (!(Std.isOfType(factories[index], CustomTextBoxIndexedAnimationFactory))) {
                factories[index].setInitialScale(scaleProperties);
            }
        }
        this.initIndexedAnimationInterfaceArrayP = animationBehavior.init(this.gdObject, factories);
        for (jforeachN84983 in jre.lang.JavaIterable.of(this.initIndexedAnimationInterfaceArrayP)) {
            var animation : IndexedAnimation = jforeachN84983;
            spriteProjection.prepareSprite(animation);
        }
        this.setIndexedAnimationInterfaceArray(this.initIndexedAnimationInterfaceArrayP);
        if (jre.lang.JavaNumber.promoted(this.initIndexedAnimationInterfaceArrayP[0].getSize() >= 90) && rotationAdjustment) {
            this.resetAnimationBehavior = ResetRotationAnimationBehavior.getInstance();
        } else {
            this.resetAnimationBehavior = ResetAnimationBehavior.getInstance();
        }
        animationBehavior.add(this);
        var dimensionalBehavior : GDTwodBehavior = null;
        if (this.initIndexedAnimationInterfaceArrayP.length > 0 && this.initIndexedAnimationInterfaceArrayP[0].isThreed()) {
            dimensionalBehavior = new GDThreedBehavior(animationBehavior, (cast this.initIndexedAnimationInterfaceArrayP : haxe.ds.Vector<RotationAnimation>));
        } else {
            dimensionalBehavior = new GDTwodBehavior(animationBehavior);
        }
        this.dimensionalBehavior = dimensionalBehavior;
        this.combatBaseBehaviorP = new CombatBaseBehavior(DamageableBaseBehavior.getInstance(), new GDDestroyableSimpleBehavior(this));
        this.dimensionalBehavior.reset(this, gdObject);
        this.rectangleArrayOfArrays = rectangleArrayOfArrays;
    }

    public function hasCollisionMask() : Bool {
        if (this.rectangleArrayOfArrays != null && this.rectangleArrayOfArrays.length > 0 && this.rectangleArrayOfArrays[0].length > 0) {
            return true;
        } else {
            return false;
        }
    }

    // throws Exception
    public function setGDObject(gdObject : GDObject) : Void {
        this.assignment++;
        this.gamepadTester = GDGamepadTester.NONE;
        this.strokeSurface = GDStrokeSurface.EMPTY;
        if (this.skeleton != GDSkeletalSprite.EMPTY) {
            this.skeleton = GDSkeletalSprite.EMPTY;
            this.worldImage = GDGameLayer.NO_WORLD_IMAGE;
        }
        this.spriteMask = this;
        this.maskSource = false;
        final size : Int = this.initIndexedAnimationInterfaceArrayP.length;
        for (index in 0...size) {
            this.resetFrameTime(this.initIndexedAnimationInterfaceArrayP[index]);
            this.initIndexedAnimationInterfaceArrayP[index].setFrame(this.frameUtil.getFrameForAngle(0, 1));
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
    public override function set(gl : GL) : Void {
        final size : Int = this.initIndexedAnimationInterfaceArrayP.length;
        var openGLSurfaceChangedInterface : OpenGLSurfaceChangedInterface = null;
        for (index in 0...size) {
            openGLSurfaceChangedInterface = (cast this.initIndexedAnimationInterfaceArrayP[index] : OpenGLSurfaceChangedInterface);
            openGLSurfaceChangedInterface.set(gl);
        }
    }

    public function getVelocityProperties() : VelocityProperties {
        return this.velocityInterface;
    }

    public function setRotation(angleAdjustment : Int) : Void {
        this.dimensionalBehavior.getAnimationBehavior().setRotation(this, angleAdjustment);
    }

    public function getInitIndexedAnimationInterfaceArray() : haxe.ds.Vector<IndexedAnimation> {
        return this.initIndexedAnimationInterfaceArrayP;
    }

    public function setIndexedAnimationInterfaceArray(animationInterface : haxe.ds.Vector<IndexedAnimation>) : Void {
        this.indexedAnimationInterfaceArrayP = animationInterface;
    }

    public function getIndexedAnimationInterfaceArray() : haxe.ds.Vector<IndexedAnimation> {
        return this.indexedAnimationInterfaceArrayP;
    }

    public function getIndexedAnimationInterface() : IndexedAnimation {
        return this.indexedAnimationInterfaceArrayP[this.gdObject.animation];
    }

    public function getCombatBaseBehavior() : CombatBaseBehavior {
        return this.combatBaseBehaviorP;
    }

    // throws Exception
    public override function damage(damage : Int, damageType : Int) : Void {
        this.combatBaseBehaviorP.getDamageableBaseBehavior().damage(damage, damageType);
    }

    // throws Exception
    public override function getDamage(damageType : Int) : Int {
        return this.combatBaseBehaviorP.getDamageableBaseBehavior().getDamage(damageType);
    }

    // throws Exception
    public override function isDestroyed() : Bool {
        return this.combatBaseBehaviorP.getDestroyableBaseBehavior().isDestroyed();
    }

    // throws Exception
    public function setDestroyed(destroyed : Bool) : Void {
        this.gameLayerList.remove(this);
        this.gameLayerDestroyedList.add(this);
        this.combatBaseBehaviorP.getDestroyableBaseBehavior().setDestroyed(destroyed);
    }

    public override function move() : Void {
        final velocityX : haxe.Int64 = this.velocityInterface.getVelocityXBasicDecimalP().getUnscaled();
        final velocityY : haxe.Int64 = this.velocityInterface.getVelocityYBasicDecimalP().getUnscaled();
        this.realX = this.realX + velocityX;
        this.realY = this.realY + velocityY;
        final scaleFactorValue : Int = this.scaleFactorFactory.DEFAULT_SCALE_VALUE;
        final x : Int = ((jre.lang.JavaMath.ldiv(this.realX, haxe.Int64.ofInt(scaleFactorValue)))).low;
        final y : Int = ((jre.lang.JavaMath.ldiv(this.realY, haxe.Int64.ofInt(scaleFactorValue)))).low;
        super.setPosition(x, y, this.z);
    }

    public function isMovingX() : Int {
        return jre.lang.JavaNumber.toInt((jre.lang.JavaNumber.divide(this.velocityInterface.getVelocityXBasicDecimalP().getScaled(), this.SCALE_FACTOR)));
    }

    public function isMovingY() : Int {
        return jre.lang.JavaNumber.toInt((jre.lang.JavaNumber.divide(this.velocityInterface.getVelocityYBasicDecimalP().getScaled(), this.SCALE_FACTOR)));
    }

    public override function setPosition(x : Int, y : Int, z : Int) : Void {
        super.setPosition(x, y, z);
        final scaleFactorValue : Int = ScaleFactorFactory.getInstance().DEFAULT_SCALE_VALUE;
        this.realX = haxe.Int64.ofInt(x * scaleFactorValue);
        this.realY = haxe.Int64.ofInt(y * scaleFactorValue);
    }

    public function AddForceUsingPolarCoordinates(...args : Dynamic) : Dynamic {
        if (args.length == 3 && Std.isOfType(args[0], Float) && Std.isOfType(args[1], Float) && Std.isOfType(args[2], Float)) {
            this.AFUPC_double_double_double_1sswr50(args[0], args[1], args[2]);
            return null;
        }
        if (args.length == 3) {
            this.AFUPC_float_float_float_1jzpq7v(args[0], args[1], args[2]);
            return null;
        }
        throw new jre.lang.IllegalArgumentException("No matching overload: AddForceUsingPolarCoordinates");
    }

    public function AFUPC_double_double_double_1sswr50(angle : Float, length : Float, clearing : Float) : Void {
        this.AFUPC_float_float_float_1jzpq7v(angle, length, clearing);
    }

    public function AFUPC_float_float_float_1jzpq7v(angle : Float, length : Float, clearing : Float) : Void {
        var adjustedAngle : Int = (((jre.lang.JavaMath.d2i(angle)) << 16) >> 16);
        while (adjustedAngle > 359) {
            adjustedAngle = (((adjustedAngle - 360) << 16) >> 16);
        }
        while (adjustedAngle < 0) {
            adjustedAngle = (((adjustedAngle + 360) << 16) >> 16);
        }
        this.gdObject.forceAngle = adjustedAngle;
        this.velocityInterface.setVelocityi(jre.lang.JavaNumber.promoted(jre.lang.JavaMath.d2l(length) * haxe.Int64.ofInt(this.SCALE_FACTOR2)), adjustedAngle, 0);
        if (clearing == 1.0) {
            if (this.processor == this.moveProcessor) {
                this.processor = new GDGameLayer_MoveAndUpdateProcessor(this, this);
            }
        }
    }

    public function linearVelocityAngle() : Int {
        final vx : haxe.Int64 = this.getVelocityProperties().getVelocityXBasicDecimalP().getUnscaled();
        final vy : haxe.Int64 = this.getVelocityProperties().getVelocityYBasicDecimalP().getUnscaled();
        return (jre.lang.JavaMath.roundD(((Math.atan2(jre.lang.JavaNumber.toFloat(vy), jre.lang.JavaNumber.toFloat(vx))) * 180 / Math.PI))).low;
    }

    public function StopForce() : Void {
        this.velocityInterface.setVelocityi(0, 0, 0);
    }

    public function AddForce(...args : Dynamic) : Dynamic {
        if (args.length == 2 && Std.isOfType(args[0], Float) && Std.isOfType(args[1], Float)) {
            this.AddForce_double_double(args[0], args[1]);
            return null;
        }
        if (args.length == 2) {
            this.AddForce_int_int(args[0], args[1]);
            return null;
        }
        throw new jre.lang.IllegalArgumentException("No matching overload: AddForce");
    }

    public function AddForce_double_double(x : Float, y : Float) : Void {
        this.AddForce_int_int((jre.lang.JavaMath.roundD(x)).low, (jre.lang.JavaMath.roundD(y)).low);
    }

    public function AddForce_int_int(x : Int, y : Int) : Void {
        this.velocityInterface.getVelocityXBasicDecimalP().setint(x * this.SCALE_FACTOR2);
        this.velocityInterface.getVelocityYBasicDecimalP().setint(y * this.SCALE_FACTOR2);
    }

    private var placementX : Int = 0;
    private var placementY : Int = 0;
    private var hasPlacement : Bool = false;
    public function rememberPlacement() : Void {
        this.placementX = this.gdObject.xP;
        this.placementY = this.gdObject.yP;
        this.hasPlacement = true;
    }

    public function restorePlacement() : Void {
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
            this.gdObject.setX_int(this.placementX);
            this.gdObject.setY_int(this.placementY);
            this.updatePosition();
        }
    }

    public function updatePosition() : Void {
        this.setPosition(this.gdObject.xP, this.gdObject.yP, this.gdObject.zOrder);
    }

    public function updateSize() : Void {
        this.setWidth(this.gdObject.width);
        this.setHeight(this.gdObject.height);
    }

    // throws Exception
    public function process(timeDelta : haxe.Int64) : Void {
        this.processor.processt(timeDelta);
    }

    public function updateGDObject(timeDelta : haxe.Int64) : Void {
        this.gdObject.setX(this.x);
        this.gdObject.setY(this.y);
        this.updateRotation(timeDelta);
        var opacity : Int = jre.lang.JavaNumber.toInt(this.gdObject.opacity);
        if (opacity < 0) {
            opacity = 0;
        }
        final size : Int = this.initIndexedAnimationInterfaceArrayP.length;
        for (index in 0...size) {
            this.initIndexedAnimationInterfaceArrayP[index].setAlpha(opacity);
            this.scalableProcessor.process(this, this.initIndexedAnimationInterfaceArrayP[index]);
            if (this.gdObject.basicColor != BasicColorFactory.getInstance().NULL_COLOR) {
                this.initIndexedAnimationInterfaceArrayP[index].changeBasicColor(this.gdObject.basicColor);
            }
        }
    }

    // throws Exception
    public function hasAnimationEnded() : Bool {
        final current : IndexedAnimation = this.initIndexedAnimationInterfaceArrayP[this.gdObject.animation];
        return GDIndividualAnimationBehavior.hasAnimationEnded(current);
    }

    private function resetFrameTime(animation : IndexedAnimation) : Void {
        if (Std.isOfType(animation.getAnimationBehavior(), IndexedAnimationBehavior)) {
            final behavior : IndexedAnimationBehavior = (cast animation.getAnimationBehavior() : IndexedAnimationBehavior);
            behavior.elapsedTime = 0;
        }
    }

    private var timedAnimation : Int;
    public var animationPaused : Bool;
    private var pausedFrame : Int = 0;
    public function pauseAnimation() : Void {
        this.pausedFrame = this.getIndexedAnimationInterface().getFrame();
        this.animationPaused = true;
    }

    public function changeFrame(frame : Int) : Void {
        this.getIndexedAnimationInterface().setFrame(frame);
        this.pausedFrame = frame;
    }

    private var singleFrameElapsed : haxe.Int64 = haxe.Int64.ofInt(0);
    private var singleFrameDuration : Int = 0;
    public function advanceSingleFrame(delta : haxe.Int64, duration : Int) : Void {
        if (this.timedAnimation != this.gdObject.animation) {
            this.timedAnimation = this.gdObject.animation;
            this.singleFrameElapsed = 0;
        }
        this.singleFrameDuration = duration;
        if (!this.animationPaused && duration >= 0 && this.singleFrameElapsed < haxe.Int64.ofInt(duration)) {
            this.singleFrameElapsed += jre.lang.JavaMath.roundD(cast (jre.lang.JavaNumber.promoted(jre.lang.JavaNumber.toFloat(jre.lang.JavaNumber.toFloat(delta)) *jre.lang.JavaMath.dabs(jre.lang.JavaNumber.toFloat(this.gdObject.timeScale)))));
        }
    }

    // throws Exception
    public function singleFrameEnded() : Bool {
        if (this.timedAnimation != this.gdObject.animation) {
            return false;
        }
        return this.singleFrameDuration >= 0 && jre.lang.JavaNumber.promoted(this.singleFrameElapsed >= haxe.Int64.ofInt(this.singleFrameDuration));
    }

    public function resetAnimation() : Void {
        this.pausedFrame = 0;
        this.timedAnimation = -1;
        this.resetFrameTime(this.initIndexedAnimationInterfaceArrayP[this.gdObject.animation]);
        this.resetAnimationBehavior.resetAnimation(this.indexedAnimationInterfaceArrayP, this.gdObject.animation);
    }

    // throws Exception
    public function animate(timeDelta : haxe.Int64) : Void {
        this.velocityBehavior.reduce(this.velocityInterface, 30, 100);
        if (this.gdObject.video != GDVideoTimeline.EMPTY) {
            final clip : GDVideoTimeline = this.gdObject.video;
            clip.advance(timeDelta);
            this.gdObject.animation = clip.strip();
            this.changeFrame(clip.offset());
        } else if (this.animationPaused) {
            final current : IndexedAnimation = this.getIndexedAnimationInterface();
            if (current.getFrame() != this.pausedFrame && this.pausedFrame >= 0 && this.pausedFrame < current.getSize()) {
                current.setFrame(this.pausedFrame);
            }
        } else {
            this.dimensionalBehavior.getAnimationBehavior().animate(this.gdObject, this.initIndexedAnimationInterfaceArrayP, timeDelta);
        }
        this.primitiveDrawing.nextFrame();
    }

    public function updateRotation(timeDelta : haxe.Int64) : Void {
        this.dimensionalBehavior.updateRotation(this, timeDelta);
    }

    public function setScaleWidth(value : Float) : Void {
        this.gdObject.scaleX = value;
        this.projectWidth = GDCameraProjection.getInstance().supportsWidthScale() && jre.lang.JavaNumber.promoted(this.scalableProcessor == ScalableBaseProcessor.getInstance());
        if (!this.projectWidth) {
            this.setScalable();
            this.updateGDObject(0);
        }
        this.updateSize();
    }

    public function setScalable() : Void {
        this.projectWidth = false;
        if (jre.lang.JavaNumber.promoted(this.scalableProcessor == ScalableBaseProcessor.getInstance())) {
            final size : Int = this.initIndexedAnimationInterfaceArrayP.length;
            for (index in 0...size) {
                this.initIndexedAnimationInterfaceArrayP[index].setMaxScale(5.0, 5.0);
            }
        }
        this.scalableProcessor = ScalableProcessor.getInstance();
    }

    // throws Exception
    public function isDestination(gdGameLayer : GDGameLayer) : Bool {
        throw new jre.lang.JavaException();
    }

    // throws Exception
    public function AnimationFrameCount() : Int {
        return this.getIndexedAnimationInterface().getSize();
    }

    public override function paint(graphics : Graphics) : Void {
        this.paintView(graphics, this.viewOriginX, this.viewOriginY, false);
    }

    public function paintView(graphics : Graphics, originX : Int, originY : Int, captured : Bool) : Void {
        if (this.maskSource) {
            return;
        }
        final source : GDGameLayer = this.spriteMask;
        if (source == this || !source.maskSource || source.assignment != this.maskAssignment) {
            this.paintContents(graphics, originX, originY, captured);
            return;
        }
        final mask : GDObject = source.gdObject;
        final width : Int = jre.lang.JavaMath.roundF(cast (jre.lang.JavaNumber.promoted(mask.width * jre.lang.JavaMath.abs(mask.scaleX))));
        final height : Int = jre.lang.JavaMath.roundF(cast (jre.lang.JavaNumber.promoted(mask.height * jre.lang.JavaMath.abs(mask.scaleY))));
        if (width <= 0 || height <= 0) {
            return;
        }
        final x : Int = jre.lang.JavaNumber.toInt(source.getXP() - ((captured ? originX : source.viewOriginX)) - jre.lang.JavaNumber.toInt(jre.lang.JavaMath.roundF(jre.lang.JavaNumber.promoted(width * mask.maskAnchorX))));
        final y : Int = jre.lang.JavaNumber.toInt(source.getYP() - ((captured ? originY : source.viewOriginY)) - jre.lang.JavaNumber.toInt(jre.lang.JavaMath.roundF(jre.lang.JavaNumber.promoted(height * mask.maskAnchorY))));
        final clipX : Int = graphics.getClipX();
        final clipY : Int = graphics.getClipY();
        final clipWidth : Int = graphics.getClipWidth();
        final clipHeight : Int = graphics.getClipHeight();
        final projection : GDCameraProjection = GDCameraProjection.getInstance();
        final saved : Int = projection.clipViewport(graphics, x, y, width, height);
        var jfin_N96530 : Int = 0; var jfinExc_N96530 : Dynamic = null;
        do {
            try {
            {
            this.paintContents(graphics, originX, originY, captured);
        }
            } catch (jfinx_N96530 : Dynamic) { jfin_N96530 = 1; jfinExc_N96530 = jfinx_N96530; }
        } while (false);
        {
            projection.restoreViewport(graphics, saved, clipX, clipY, clipWidth, clipHeight);
        }
        if (jfin_N96530 == 1) throw jfinExc_N96530;
    }

    private function paintContents(graphics : Graphics, originX : Int, originY : Int, captured : Bool) : Void {
        if (!this.sceneLayerVisible) {
            return;
        }
        if (this.transition.length != 0) {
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
            super.paintFirst(graphics);
            final viewPosition : ViewPositionBase = this.getViewPosition();
            final x : Int = jre.lang.JavaNumber.toInt(viewPosition.getX() - originX);
            final y : Int = jre.lang.JavaNumber.toInt(viewPosition.getY() - originY);
            if (this.strokeSurface != GDStrokeSurface.EMPTY) {
                this.strokeSurface.paint(graphics, x, y);
                return;
            }
            if (!captured && this.renderView != GDRenderView.EMPTY && this.renderView.paint(graphics, x, y, this.gdObject.width, this.gdObject.height)) {
                return;
            }
            final zoom : Float = (captured ? 1.0 : this.viewZoom);
            final projection : GDCameraProjection = GDCameraProjection.getInstance();
            final widthScale : Float = (this.projectWidth ? jre.lang.JavaMath.abs(this.gdObject.scaleX) : 1.0);
            if (widthScale == 0.0) {
                return;
            }
            final spriteGraphics : Graphics = (widthScale == 1.0 ? graphics : projection.scaleWidth(graphics, widthScale, x));
            if (this.mirrored) {
                projection.reflect(graphics, zoom, y, this.gdObject.height);
            } else if (zoom != 1.0) {
                projection.transform(graphics, zoom);
            }
            if (this.sliderAngle != 0) {
                projection.rotateSlider(graphics, zoom, this.sliderAngle, x + jre.lang.JavaNumber.divide((this.getX2() - this.getXP()), 2), y + jre.lang.JavaNumber.divide((this.getY2() - this.getYP()), 2));
            }
            final palette : GDRecolorizer = this.recolorizer;
            final fade : Bool = this.gdObject.opacity < 255 && ((jre.lang.JavaNumber.promoted(palette == GDRecolorizer.EMPTY) ? this.worldImage.length == 0 : this.tiledImage || this.panelMargins.length > 0));
            final previousAlpha : Float = (fade ? projection.beginOpacity(graphics, jre.lang.JavaMath.max(0.0, jre.lang.JavaNumber.toFloat(this.gdObject.opacity) /255.0)) : 1.0);
            var jfin_N98523 : Int = 0; var jfinExc_N98523 : Dynamic = null;
            do {
                try {
                {
                if (this.field != GDMarchingField.EMPTY) {
                    this.field.paintFill(graphics);
                }
                if (this.fieldMask != GDMarchingField.EMPTY && this.worldImage.length > 0) {
                    this.fieldMask.paint(spriteGraphics, this.worldImage[0], x, y);
                    { jfin_N98523 = 2; break; }
                }
                if (this.emitters.length != 0) {
                    this.emitters[0].paint(graphics, x, y);
                    { jfin_N98523 = 2; break; }
                }
                if (this.pathOverlay != GDPathMotion.EMPTY) {
                    this.pathOverlay.paint(this, graphics, x, y);
                }
                if (this.viewControl != GDViewControl.EMPTY) {
                    this.viewControl.paint(graphics, x, y);
                    { jfin_N98523 = 2; break; }
                }
                if (this.dialogueBox != GDDialogueBox.EMPTY) {
                    this.dialogueBox.paint(graphics, x, y, this.gdObject.width, this.gdObject.height);
                    { jfin_N98523 = 2; break; }
                }
                if (this.gameOverDialog != GDGameOverDialog.EMPTY) {
                    this.gameOverDialog.paint(graphics, x, y, this.gdObject.width, this.gdObject.height);
                    { jfin_N98523 = 2; break; }
                }
                if (this.questPanel != GDQuestUI_Panel.EMPTY) {
                    this.questPanel.paint(graphics, x, y);
                    { jfin_N98523 = 2; break; }
                }
                if (this.characterSelector != GDCharacterSelector.EMPTY) {
                    this.characterSelector.paint(graphics, x, y);
                    { jfin_N98523 = 2; break; }
                }
                if (this.weaponHud != GDWeaponHud.EMPTY) {
                    this.weaponHud.paint(graphics, x, y, haxe.Int64.fromFloat(Date.now().getTime()));
                    { jfin_N98523 = 2; break; }
                }
                if (this.gamepadTester.length > 0) {
                    this.gamepadTester[0].paint(graphics, this, x, y);
                    { jfin_N98523 = 2; break; }
                }
                if (this.upgradePicker != GDUpgradePicker.EMPTY) {
                    this.upgradePicker.paint(graphics, x, y, this.gdObject.width, this.gdObject.height);
                    { jfin_N98523 = 2; break; }
                }
                if (this.abilities != GDAbilityBar.EMPTY) {
                    this.abilities.paint(graphics, x, y);
                    { jfin_N98523 = 2; break; }
                }
                if (this.buttonEffect != GDButtonEffect.EMPTY && this.buttonEffect.paint(graphics, x, y)) {
                    { jfin_N98523 = 2; break; }
                }
                if (this.scrollView != GDScrollView.EMPTY) {
                    this.scrollView.paint(graphics, x, y);
                    { jfin_N98523 = 2; break; }
                }
                if (this.styledText != GDRichText.NONE && this.styledText.paint(graphics, this, x, y)) {
                    this.primitiveDrawing.paintXY(graphics, x, y);
                } else if (this.worldImage.length > 0 || palette != GDRecolorizer.EMPTY) {
                    final image : GDWorldImage = (jre.lang.JavaNumber.promoted(palette == GDRecolorizer.EMPTY) ? this.worldImage[0] : palette.frame(this.gdObject.animation, this.getIndexedAnimationInterface().getFrame()));
                    if (this.pathFrameField) {
                        final sx : Float = jre.lang.JavaNumber.toFloat(jre.lang.JavaMath.abs(this.gdObject.scaleX));
                        final sy : Float = jre.lang.JavaNumber.toFloat(jre.lang.JavaMath.abs(this.gdObject.scaleY));
                        image.draw(graphics, x - (jre.lang.JavaMath.roundD(this.pathOriginX * sx)).low, y - (jre.lang.JavaMath.roundD(this.pathOriginY * sy)).low, this.gdObject.Angle(), jre.lang.JavaMath.roundF(jre.lang.JavaNumber.promoted(jre.lang.JavaNumber.toFloat(this.gdObject.width) *sx)), jre.lang.JavaMath.roundF(jre.lang.JavaNumber.promoted(jre.lang.JavaNumber.toFloat(this.gdObject.height) *sy)));
                    } else if (this.panelMargins.length > 0) {
                        image.panel(graphics, x, y, this.gdObject.width, this.gdObject.height, this.panelMargins, this.panelTiled);
                    } else if (this.tiledImage) {
                        image.tile(graphics, x, y, this.gdObject.width, this.gdObject.height, jre.lang.JavaMath.d2i(Math.ffloor(this.textureOffsetX)), jre.lang.JavaMath.d2i(Math.ffloor(this.textureOffsetY)), jre.lang.JavaNumber.toInt(this.gdObject.opacity));
                    } else {
                        final rgb : Int = (jre.lang.JavaNumber.promoted(this.gdObject.basicColor == BasicColorFactory.getInstance().NULL_COLOR) ? 0xffffff : jre.lang.JavaObject.intValue(this.gdObject.basicColor) & 0xffffff);
                        final opacity : Int = jre.lang.JavaMath.max(0, jre.lang.JavaMath.imin(255, jre.lang.JavaNumber.toInt(this.gdObject.opacity)));
                        if (jre.lang.JavaNumber.promoted(this.worldImage == this.gdObject.sharedFrame) && this.worldImage.length > 0 && jre.lang.JavaNumber.promoted(palette == GDRecolorizer.EMPTY) && rgb == 0xffffff && opacity == 255 && jre.lang.JavaNumber.promoted(this.gdObject.Angle() == 0) && jre.lang.JavaNumber.promoted(this.gdObject.width == image.getSource().getWidth()) && jre.lang.JavaNumber.promoted(this.gdObject.height == image.getSource().getHeight())) {
                            graphics.drawImage(image.getSource(), x, y, Graphics.LEFT | Graphics.TOP);
                        } else {
                            image.draw(graphics, x - this.skeleton.offsetX(this.gdObject.width), y - this.skeleton.offsetY(this.gdObject.height), this.gdObject.Angle(), this.gdObject.width, this.gdObject.height, opacity << 24 | rgb);
                        }
                    }
                } else if (jre.lang.JavaNumber.promoted(this.bitmapText == GDBitmapText.EMPTY)) {
                    if (this.centeredTextBox) {
                        final text : TextInterface = (cast this.initIndexedAnimationInterfaceArrayP[0] : TextInterface);
                        final textX : Int = jre.lang.JavaNumber.toInt(x + jre.lang.JavaNumber.divide((this.gdObject.width - text.getWidth()), 2));
                        final textY : Int = jre.lang.JavaNumber.toInt(y - jre.lang.JavaNumber.divide(text.getFontHeight(), 2));
                        this.indexedAnimationInterfaceArrayP[this.gdObject.animation].paintXY(spriteGraphics, textX, textY);
                    } else if (this.spriteRasterWidth > 0) {
                        final width : Int = this.gdObject.width;
                        final height : Int = this.gdObject.height;
                        final left : Int = spriteGraphics.getClipX();
                        final top : Int = spriteGraphics.getClipY();
                        final clipWidth : Int = spriteGraphics.getClipWidth();
                        final clipHeight : Int = spriteGraphics.getClipHeight();
                        final saved : Int = projection.clipViewport(spriteGraphics, x, y, width, height);
                        var jfin_N101099 : Int = 0; var jfinExc_N101099 : Dynamic = null;
                        do {
                            try {
                            {
                            final transformed : Bool = projection.viewport(spriteGraphics, x, y, width / this.spriteRasterWidth, height / this.spriteRasterHeight);
                            this.indexedAnimationInterfaceArrayP[this.gdObject.animation].paintXY(spriteGraphics, (transformed ? 0 : x), (transformed ? 0 : y));
                        }
                            } catch (jfinx_N101099 : Dynamic) { jfin_N101099 = 1; jfinExc_N101099 = jfinx_N101099; }
                        } while (false);
                        {
                            projection.restoreViewport(spriteGraphics, saved, left, top, clipWidth, clipHeight);
                        }
                        if (jfin_N101099 == 1) throw jfinExc_N101099;
                    } else {
                        this.indexedAnimationInterfaceArrayP[this.gdObject.animation].paintXY(spriteGraphics, x, y);
                    }
                    this.primitiveDrawing.paintXY(graphics, x, y);
                } else if (this.gdObject.opacity > 0) {
                    this.bitmapText.paint(graphics, x, y);
                }
            }
                } catch (jfinx_N98523 : Dynamic) { jfin_N98523 = 1; jfinExc_N98523 = jfinx_N98523; }
            } while (false);
            {
                if (fade) {
                    projection.endOpacity(graphics, previousAlpha);
                }
                if (this.sliderAngle != 0 || this.mirrored || zoom != 1.0) {
                    projection.transform(graphics, 1.0);
                }
            }
            if (jfin_N98523 == 1) throw jfinExc_N98523;
            if (jfin_N98523 == 2) return;
            if (this.titleMenu != GDTitleMenu.EMPTY) {
                this.titleMenu.paint(graphics, x, y);
            }
            if (this.dialog != GDSettingsDialog.EMPTY) {
                this.dialog.paint(graphics, x, y);
            }
            if (this.shop != GDShopDialog.EMPTY) {
                this.shop.paint(graphics, x, y);
            }
            if (!(this.floatingLabel.length == 0)) {
                GDShopDialog.paintNotice(graphics, x, y, this.floatingLabel);
            }
            if (this.selector != GDLevelSelector.NONE) {
                this.selector.paint(graphics, x, y);
            }
            if (this.minimap != GDMinimap.NONE) {
                this.minimap.paint(graphics, x, y);
            }
            if (!captured && !AndroidUtil.isAndroid() && jre.lang.JavaNumber.promoted(this.bitmapText == GDBitmapText.EMPTY) && this.worldImage.length == 0) {
                this.paintDebug(graphics);
            }
        } catch (e : haxe.Exception) {
            this.logUtil.put(this.commonStrings.EXCEPTION, this, "paint", e);
        }
    }

    public override function paintThreed(graphics : Graphics) : Void {
        if (!this.sceneLayerVisible) {
            return;
        }
        try {
            final viewPosition : ViewPositionBase = this.getViewPosition();
            final x : Int = jre.lang.JavaNumber.toInt(viewPosition.getX() - this.viewOriginX);
            final y : Int = jre.lang.JavaNumber.toInt(viewPosition.getY() - this.viewOriginY);
            final z : Int = viewPosition.getZ();
            this.indexedAnimationInterfaceArrayP[this.gdObject.animation].paintThreedXYZ(graphics, x, y, z);
            this.primitiveDrawing.paintThreedXYZ(graphics, x, y, z);
        } catch (e : haxe.Exception) {
            this.logUtil.put(this.commonStrings.EXCEPTION, this, "paintThreed", e);
        }
    }

    public function paintPoints(graphics : Graphics) : Void {
    }

    public function paintAngle(angle : Int, graphics : Graphics) : Void {
        var adjustedAngle : Int = angle;
    }

    public override function paintDebug(graphics : Graphics) : Void {
        if (!this.sceneLayerVisible) {
            return;
        }
        super.paintDebug(graphics);
        this.getCollidableInferface().paint(this, graphics);
    }

    public function setBasicColor(basicColor : BasicColor) : Void {
        this.initIndexedAnimationInterfaceArrayP[0].setBasicColorP(basicColor);
    }

    public function setBackgroundBasicColor(basicColor : BasicColor) : Void {
        this.initIndexedAnimationInterfaceArrayP[0].setBackgroundBasicColorP(basicColor);
    }

    public function setText(...args : Dynamic) : Dynamic {
        if (args.length == 1 && Std.isOfType(args[0], Int)) {
            this.setText_int(args[0]);
            return null;
        }
        if (args.length == 1) {
            this.setText_String(args[0]);
            return null;
        }
        throw new jre.lang.IllegalArgumentException("No matching overload: setText");
    }

    public function setText_int(value : Int) : Void {
        this.setText(Std.string(value));
    }

    public function setText_String(text : String) : Void {
        final textInterface : TextInterface = ((cast this.initIndexedAnimationInterfaceArrayP[0] : TextInterface));
        if (text == null) {
            textInterface.setTextWithOnMeasure(this.stringUtil.EMPTY_STRING, this.textChangeListener);
        } else {
            textInterface.setTextWithOnMeasure(text, this.textChangeListener);
        }
    }

    public function onMeasure() : Void {
        throw new jre.lang.JavaException();
    }

    public var textEntryActive : Bool = false;
    public var textEntryValue : String;
    public function Text() : String {
        if (this.textEntryActive) {
            return this.textEntryValue;
        }
        final textInterface : TextInterface = ((cast this.initIndexedAnimationInterfaceArrayP[0] : TextInterface));
        return textInterface.getText();
    }

    public function getDimensionalBehavior() : GDTwodBehavior {
        return this.dimensionalBehavior;
    }

    public function setValue(value : Int) : Void {
        throw new jre.lang.JavaException();
    }

    public function Value() : Int {
        throw new jre.lang.JavaException();
    }

    public override function toStringAppend(stringBuffer : StringMaker) : Void {
        super.toStringAppend(stringBuffer);
        if (this.dimensionalBehavior != null) {
            this.dimensionalBehavior.getAnimationBehavior().toString(this.gdObject, stringBuffer);
        }
        stringBuffer.append(Std.string(this.gdObject));
    }

    public override function toString() : String {
        final stringBuffer : StringMaker = new StringMaker();
        this.toStringAppend(stringBuffer);
        return Std.string(stringBuffer);
    }

}

