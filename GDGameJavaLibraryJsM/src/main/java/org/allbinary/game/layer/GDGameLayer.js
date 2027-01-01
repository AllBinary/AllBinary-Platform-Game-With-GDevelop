/*
        *
        *  AllBinary Open License Version 1
        *  Copyright (c) 2011 AllBinary
        *
        *  By agreeing to this license you and any business entity you represent are
        *  legally bound to the AllBinary Open License Version 1 legal agreement.
        *
        *  You may obtain the AllBinary Open License Version 1 legal agreement from
        *  AllBinary or the root directory of AllBinary's AllBinary Platform repository.
        *
        *  Created By: Travis Berthelot
*/
var _a, _b;
var _c;
import { RuntimeException } from '../../../../java/lang/RuntimeException.js';
import { Math } from '../../../../java/lang/Math.js';
//import { Double } from '../../../../java/lang/Double.js';
const Double = ((_c = (_b = (_a = globalThis.java) === null || _a === void 0 ? void 0 : _a.lang) === null || _b === void 0 ? void 0 : _b.Double) !== null && _c !== void 0 ? _c : class {
});
//not GWT import const GL
import { Graphics } from '../../../../javax/microedition/lcdui/Graphics.js';
//not GWT import const Graphics
import { AndroidUtil } from '../../../../org/allbinary/AndroidUtil.js';
//not GWT import const AndroidUtil
import { GDPathMotion } from '../../../../org/allbinary/game/canvas/GDPathMotion.js';
//not GWT import const GDPathMotion
import { GDTitleMenu } from '../../../../org/allbinary/game/canvas/GDTitleMenu.js';
//not GWT import const GDTitleMenu
import { GDUpgradePicker } from '../../../../org/allbinary/game/canvas/GDUpgradePicker.js';
//not GWT import const GDUpgradePicker
import { GDGamepadTester } from '../../../../org/allbinary/game/canvas/GDGamepadTester.js';
//not GWT import const GDGamepadTester
import { GDWeaponHud } from '../../../../org/allbinary/game/canvas/GDWeaponHud.js';
//not GWT import const GDWeaponHud
import { GDCharacterSelector } from '../../../../org/allbinary/game/canvas/GDCharacterSelector.js';
//not GWT import const GDCharacterSelector
import { GDQuestUI } from '../../../../org/allbinary/game/canvas/GDQuestUI.js';
//not GWT import const GDQuestUI
import { GDGameOverDialog } from '../../../../org/allbinary/game/canvas/GDGameOverDialog.js';
//not GWT import const GDGameOverDialog
import { GDDialogueBox } from '../../../../org/allbinary/game/canvas/GDDialogueBox.js';
//not GWT import const GDDialogueBox
import { GDFlashTransition } from '../../../../org/allbinary/game/canvas/GDFlashTransition.js';
//not GWT import const GDFlashTransition
import { GDRecolorizer } from '../../../../org/allbinary/game/canvas/GDRecolorizer.js';
//not GWT import const GDRecolorizer
import { GDSettingsDialog } from '../../../../org/allbinary/game/canvas/GDSettingsDialog.js';
//not GWT import const GDSettingsDialog
import { GDShopDialog } from '../../../../org/allbinary/game/canvas/GDShopDialog.js';
//not GWT import const GDShopDialog
import { NullGraphics } from '../../../../javax/microedition/lcdui/NullGraphics.js';
//not GWT import const IndexedAnimation
import { IndexedAnimationBehavior } from '../../../../org/allbinary/animation/IndexedAnimationBehavior.js';
//not GWT import const IndexedAnimationBehavior
import { NullIndexedAnimationFactory } from '../../../../org/allbinary/animation/NullIndexedAnimationFactory.js';
//not GWT import const NullIndexedAnimationFactory
import { NullRotationAnimationFactory } from '../../../../org/allbinary/animation/NullRotationAnimationFactory.js';
//not GWT import const RotationAnimation
import { CustomTextBoxIndexedAnimationFactory } from '../../../../org/allbinary/animation/text/CustomTextBoxIndexedAnimationFactory.js';
//not GWT import const CustomTextBoxIndexedAnimationFactory
import { TextChangeListener } from '../../../../org/allbinary/animation/text/TextChangeListener.js';
//not GWT import const TextChangeListener
import { Processor } from '../../../../org/allbinary/canvas/Processor.js';
//not GWT import const Processor
import { CombatBaseBehavior } from '../../../../org/allbinary/game/combat/CombatBaseBehavior.js';
//not GWT import const CombatBaseBehavior
import { DamageableBaseBehavior } from '../../../../org/allbinary/game/combat/damage/DamageableBaseBehavior.js';
//not GWT import const DamageableBaseBehavior
import { GDDestroyableSimpleBehavior } from '../../../../org/allbinary/game/combat/destroy/GDDestroyableSimpleBehavior.js';
//not GWT import const GDObject
import { GDVideoTimeline } from '../../../../org/allbinary/game/layout/GDVideoTimeline.js';
//not GWT import const Group
import { MultiPlayerGameLayer } from '../../../../org/allbinary/game/multiplayer/layer/MultiPlayerGameLayer.js';
//not GWT import const VelocityProperties
import { DragVelocityBehavior } from '../../../../org/allbinary/game/physics/velocity/DragVelocityBehavior.js';
//not GWT import const OpenGLSurfaceChangedInterface
//not plain js import { StringMaker } 
const StringMaker = globalThis.org.allbinary.logic.string.StringMaker;
import { ScaleFactorFactory } from '../../../../org/allbinary/logic/math/ScaleFactorFactory.js';
//not GWT import const ScaleFactorFactory
//not plain js import { StringUtil } 
const StringUtil = globalThis.org.allbinary.logic.string.StringUtil;
import { FrameUtil } from '../../../../org/allbinary/math/FrameUtil.js';
//not GWT import const FrameUtil
import { ScaleProperties } from '../../../../org/allbinary/media/ScaleProperties.js';
//not GWT import const ScaleProperties
//not plain js import { BasicArrayList } 
const BasicArrayList = globalThis.org.allbinary.util.BasicArrayList;
//not plain js import { BasicArrayListD } 
const BasicArrayListD = globalThis.org.allbinary.util.BasicArrayListD;
//not GWT import const TextInterface
import { BasicColorFactory } from '../../../../org/allbinary/graphics/color/BasicColorFactory.js';
//not GWT import const BasicColorFactory
//Current folder imports from return types, extended types, and scope (deduplicated)
import { ResetAnimationBehavior } from './ResetAnimationBehavior.js';
//sameFolderImports - not GWT import - same folder const ResetAnimationBehavior
import { GDTwodBehavior } from './GDTwodBehavior.js';
//sameFolderImports - not GWT import - same folder const GDTwodBehavior
import { GDBitmapText } from './GDBitmapText.js';
//sameFolderImports - not GWT import - same folder const GDBitmapText
import { GDRectanglePath } from './GDRectanglePath.js';
//sameFolderImports - not GWT import - same folder const GDRectanglePath
import { GDStrokeSurface } from './GDStrokeSurface.js';
//sameFolderImports - not GWT import - same folder const GDStrokeSurface
import { GDPrimitiveDrawing } from './GDPrimitiveDrawing.js';
//sameFolderImports - not GWT import - same folder const GDPrimitiveDrawing
import { GDAbilityBar } from './GDAbilityBar.js';
//sameFolderImports - not GWT import - same folder const GDAbilityBar
import { GDViewControl } from './GDViewControl.js';
//sameFolderImports - not GWT import - same folder const GDViewControl
import { GDMarchingField } from './GDMarchingField.js';
//sameFolderImports - not GWT import - same folder const GDMarchingField
import { GDScrollView } from './GDScrollView.js';
//sameFolderImports - not GWT import - same folder const GDScrollView
import { GDButtonEffect } from './GDButtonEffect.js';
//sameFolderImports - not GWT import - same folder const GDButtonEffect
import { GDRichText } from './GDRichText.js';
//sameFolderImports - not GWT import - same folder const GDRichText
import { GDWorldImage } from './GDWorldImage.js';
//sameFolderImports - not GWT import - same folder const GDParticleEmitter
import { GDSkeletalSprite } from './GDSkeletalSprite.js';
//sameFolderImports - not GWT import - same folder const GDSkeletalSprite
import { GDTiledScene } from './GDTiledScene.js';
//sameFolderImports - not GWT import - same folder const GDTiledScene
import { GDMutableGrid } from './GDMutableGrid.js';
//sameFolderImports - not GWT import - same folder const GDMutableGrid
import { GDCameraProjection } from './GDCameraProjection.js';
//sameFolderImports - not GWT import - same folder const GDCameraProjection
import { GDRenderView } from './GDRenderView.js';
//sameFolderImports - not GWT import - same folder const GDRenderView
import { GDLightMap } from './GDLightMap.js';
//sameFolderImports - not GWT import - same folder const GDLightMap
import { GDLevelSelector } from './GDLevelSelector.js';
//sameFolderImports - not GWT import - same folder const GDLevelSelector
import { GDMinimap } from './GDMinimap.js';
//sameFolderImports - not GWT import - same folder const GDMinimap
import { GDChatBubble } from './GDChatBubble.js';
//sameFolderImports - not GWT import - same folder const Panel
import { ScalableBaseProcessor } from './ScalableBaseProcessor.js';
//sameFolderImports - not GWT import - same folder const ScalableBaseProcessor
//import { MoveProcessor } from './MoveProcessor.js';
//sameFolderImports - not GWT import - same folder const MoveProcessor
//import { GDTextChangeListener } from './GDTextChangeListener.js';
//sameFolderImports - not GWT import - same folder const GDTextChangeListener
import { ResetRotationAnimationBehavior } from './ResetRotationAnimationBehavior.js';
//sameFolderImports - not GWT import - same folder const ResetRotationAnimationBehavior
import { GDThreedBehavior } from './GDThreedBehavior.js';
//sameFolderImports - not GWT import - same folder const GDAnimationBehaviorBase
//import { MoveAndUpdateProcessor } from './MoveAndUpdateProcessor.js';
//sameFolderImports - not GWT import - same folder const MoveAndUpdateProcessor
import { GDIndividualAnimationBehavior } from './GDIndividualAnimationBehavior.js';
//sameFolderImports - not GWT import - same folder const GDIndividualAnimationBehavior
import { ScalableProcessor } from './ScalableProcessor.js';
//sameFolderImports - not GWT import - same folder const ScalableProcessor
function jr$big(a) { return globalThis.BigInt(a); }
function jr$d2i(a) { return a > -2147483649 && a < 2147483648 ? a | 0 : a !== a ? 0 : a > 0 ? 2147483647 : -2147483648; }
function jr$d2l(a) { return jr$safe(a) ? globalThis.Math.trunc(a) + 0 : a !== a ? 0 : a >= 9223372036854775807 ? jr$big('9223372036854775807') : a <= -9223372036854775808 ? jr$big('-9223372036854775808') : jr$big(globalThis.Math.trunc(a)); }
function jr$div(a, b) { if (b === 0)
    jr$zero(); return a / b | 0; }
const jr$fround = globalThis.Math.fround;
const jr$imul = globalThis.Math.imul;
function jr$l2i(a) { return typeof a === 'number' ? a | 0 : Number(globalThis.BigInt.asIntN(32, a)); }
function jr$ladd(a, b) { if (typeof a === 'number' && typeof b === 'number') {
    const c = a + b;
    if (jr$safe(c))
        return c;
} return jr$long(jr$big(a) + jr$big(b)); }
function jr$ldiv(a, b) { if (b == 0)
    jr$zero(); return typeof a === 'number' && typeof b === 'number' ? globalThis.Math.trunc(a / b) + 0 : jr$long(jr$big(a) / jr$big(b)); }
function jr$lmul(a, b) { if (typeof a === 'number' && typeof b === 'number') {
    const c = a * b + 0;
    if (jr$safe(c))
        return c;
} return jr$long(jr$big(a) * jr$big(b)); }
function jr$long(a) { const b = globalThis.BigInt.asIntN(64, a); return b >= -9007199254740991 && b <= 9007199254740991 ? Number(b) : b; }
function jr$safe(a) { return a >= -9007199254740991 && a <= 9007199254740991; }
function jr$zero() { var _a, _b; const type = (_b = (_a = globalThis.java) === null || _a === void 0 ? void 0 : _a.lang) === null || _b === void 0 ? void 0 : _b.ArithmeticException; if (type)
    throw new type("/ by zero"); const e = new Error("/ by zero"); e.name = "java.lang.ArithmeticException"; throw e; }
export class GDGameLayer extends MultiPlayerGameLayer {
    //@Throws(Exception.constructor)
    static rectangleCoordinate(owners, property) {
        if (owners.size() == 0) {
            //if statement needs to be on the same line and ternary does not work the same way.
            return 0;
        }
        let owner = owners.get(0);
        ;
        //if statement needs to be on the same line and ternary does not work the same way.
        return jr$l2i(jr$d2l(Math.round(owner.rectanglePath.value(property))));
    }
    clipToSprite(source, anchorX, anchorY) {
        if (source == this) {
            //if statement needs to be on the same line and ternary does not work the same way.
            return;
        }
        this.spriteMask = source;
        this.maskAssignment = source.assignment;
        source.maskSource = true;
        source.gdObject.maskAnchorX = anchorX;
        source.gdObject.maskAnchorY = anchorY;
    }
    initPathDrawing(...args) {
        if (args.length === 5 && typeof args[0] === 'boolean' && typeof args[1] === 'number' && typeof args[2] === 'number' && typeof args[3] === 'number' && typeof args[4] === 'boolean')
            return this.initPathDrawing$overload2(args[0], args[1], args[2], args[3], args[4]);
        if (args.length === 4 && typeof args[0] === 'boolean' && typeof args[1] === 'number' && typeof args[2] === 'number' && typeof args[3] === 'number')
            return this.initPathDrawing$overload1(args[0], args[1], args[2], args[3]);
        throw new TypeError('No matching overload: initPathDrawing');
    }
    initPathDrawing$overload1(absolute, fill, outline, thickness) {
        this.initPathDrawing$overload2(absolute, fill, outline, thickness, true);
    }
    initPathDrawing$overload2(absolute, fill, outline, thickness, clearBetweenFrames) {
        let drawing = new GDPrimitiveDrawing();
        ;
        drawing.clearBetweenFrames = clearBetweenFrames;
        drawing.absolute = absolute;
        drawing.color(true, fill);
        drawing.color(false, outline);
        drawing.outlineSize = thickness;
        this.primitiveDrawing = drawing;
    }
    initRectanglePath(width, height, horizontal, vertical, clockwise, corner, easing) {
        this.rectanglePath = new GDRectanglePath(this, width, height, horizontal, vertical, clockwise, corner, easing);
    }
    //@Throws(Exception.constructor)
    initAbilityBar(atlas, names, width, height, x, y, size, spacing, vertical, keys) {
        this.abilities = new GDAbilityBar(atlas, names, width, height, x, y, size, spacing, vertical, keys);
        this.gdObject.updateSize(width, height);
        this.setWidth(width);
        this.setHeight(height);
    }
    control() {
        if (this.viewControl == GDViewControl.EMPTY) {
            this.viewControl = new GDViewControl();
        }
        //if statement needs to be on the same line and ternary does not work the same way.
        return this.viewControl;
    }
    initField(width, height, cellWidth, cellHeight) {
        this.field = new GDMarchingField(width, height, cellWidth, cellHeight);
    }
    //@Throws(Exception.constructor)
    initResourceBar(maximum, value) {
        this.barMaximum = maximum;
        this.setBarValue(value);
    }
    barValue() {
        //if statement needs to be on the same line and ternary does not work the same way.
        return this.barValue_;
    }
    //@Throws(Exception.constructor)
    setBarValue(value) {
        this.barValue_ = Math.max(0, Math.min(value, this.barMaximum));
        let frame = jr$l2i(jr$d2l(Math.round(this.barValue_)));
        ;
        if (this.gdObject.setAnimationByIndex(frame)) {
            this.resetAnimation();
        }
    }
    score() {
        //if statement needs to be on the same line and ternary does not work the same way.
        return this.score_;
    }
    setScore(value) {
        this.score_ = value;
        this.bitmapText.setText("@" + ((value == jr$d2l(value) ? (jr$d2l(value)).toString() : value.toString())));
    }
    //@Throws(Exception.constructor)
    initScore(asset, metrics, width, height, rgb, value) {
        this.initBitmapText(asset, metrics, 1.0, 0, 0xffffff, "");
        this.bitmapText.colorGlyphs("0123456789-.", rgb);
        this.gdObject.updateSize(width, height);
        this.setWidth(width);
        this.setHeight(height);
        this.setScore(value);
    }
    //@Throws(Exception.constructor)
    initScrollView(asset, width, height, track, thumb) {
        this.scrollView = new GDScrollView(asset, width, height, track, thumb);
        this.gdObject.updateSize(width, height);
        this.setWidth(width);
        this.setHeight(height);
    }
    textStyle() {
        if (this.styledText == GDRichText.NONE) {
            this.styledText = new GDRichText();
        }
        //if statement needs to be on the same line and ternary does not work the same way.
        return this.styledText;
    }
    setTextGeometry(width, height) {
        this.gdObject.updateSize(width, height);
        this.setWidth(width);
        this.setHeight(height);
    }
    //@Throws(Exception.constructor)
    initBitmapText(image, metrics, scale, wrap, tint, initial) {
        if (this.bitmapText == GDBitmapText.EMPTY) {
            this.bitmapText = new GDBitmapText(image, metrics, scale, wrap, tint, initial);
        }
    }
    //@Throws(Exception.constructor)
    reflect(source, x, y, opacity) {
        this.mirrored = true;
        let original = source.gdObject;
        ;
        this.gdObject.zOrder = original.zOrder - 1 | 0;
        this.setPosition(x, y, this.gdObject.zOrder);
        this.gdObject.opacity = jr$fround(Math.max(0, Math.min(255, opacity)));
        this.gdObject.scaleX = original.scaleX;
        if (original.animation < this.initIndexedAnimationInterfaceArrayP.length) {
            this.gdObject.animation = original.animation;
            this.initIndexedAnimationInterfaceArrayP[original.animation].setFrame(source.initIndexedAnimationInterfaceArrayP[original.animation].getFrame());
        }
        this.gdObject.setAngle$overload2(((-original.Angle$overload2()) << 16 >> 16), this);
        this.updateGDObject(0);
    }
    configureUnits(unitWidth, width, height) {
        if (this.unitWidth == 0) {
            this.unitWidth = unitWidth;
            this.fullWidth = width;
            this.gdObject.updateSize(width, height);
        }
    }
    setUnits(value) {
        if (this.unitWidth > 0) {
            this.gdObject.updateSize(jr$d2i(Math.max(0, Math.min(this.fullWidth, value * this.unitWidth))), this.gdObject.height);
        }
    }
    configurePanel(left, top, right, bottom, tiled) {
        if (this.panelMargins.length == 0) {
            this.panelMargins = [left, top, right, bottom];
            this.panelTiled = tiled;
        }
    }
    //@Throws(Exception.constructor)
    initGrid(image, atlas, columns, rows, size, cells, solid) {
        this.worldImage = [
            new GDWorldImage(image)
        ];
        this.grid = new GDMutableGrid(this, atlas, columns, rows, size, cells, solid);
    }
    //@Throws(Exception.constructor)
    initTiledScene(image, map, mode, index, fps, speed) {
        this.worldImage = [
            new GDWorldImage(image)
        ];
        this.tiledScene = new GDTiledScene(map, mode, index, fps, speed);
    }
    pathBox(x1, y1, x2, y2) {
        let sx = Math.abs(this.gdObject.scaleX);
        ;
        let sy = Math.abs(this.gdObject.scaleY);
        ;
        this.pathLeft = (Math.min(x1, x2) - this.pathOriginX) * sx;
        this.pathTop = (Math.min(y1, y2) - this.pathOriginY) * sy;
        this.pathRight = (Math.max(x1, x2) - this.pathOriginX) * sx;
        this.pathBottom = (Math.max(y1, y2) - this.pathOriginY) * sy;
        this.hasPathBox_ = true;
    }
    hasPathBox() {
        //if statement needs to be on the same line and ternary does not work the same way.
        return this.hasPathBox_ && this.gdObject.Angle$overload2() == 0;
    }
    pathContact(other) {
        //if statement needs to be on the same line and ternary does not work the same way.
        return this.getXP() + this.pathRight >= other.getXP() + other.pathLeft && other.getXP() + other.pathRight >= this.getXP() + this.pathLeft && this.getYP() + this.pathBottom >= other.getYP() + other.pathTop && other.getYP() + other.pathBottom >= this.getYP() + this.pathTop;
    }
    hasPathOrigin() {
        //if statement needs to be on the same line and ternary does not work the same way.
        return this.pathFrame_ && (this.pathOriginX != 0 || this.pathOriginY != 0);
    }
    spriteOriginX() {
        //if statement needs to be on the same line and ternary does not work the same way.
        return jr$l2i(jr$d2l(Math.round(this.pathOriginX * Math.abs(this.gdObject.scaleX))));
    }
    spriteOriginY() {
        //if statement needs to be on the same line and ternary does not work the same way.
        return jr$l2i(jr$d2l(Math.round(this.pathOriginY * Math.abs(this.gdObject.scaleY))));
    }
    pathContains(x, y) {
        let sx = Math.abs(this.gdObject.scaleX);
        ;
        let sy = Math.abs(this.gdObject.scaleY);
        ;
        let dx = (x - this.getXP() | 0) + this.pathOriginX * sx;
        ;
        let dy = (y - this.getYP() | 0) + this.pathOriginY * sy;
        ;
        //if statement needs to be on the same line and ternary does not work the same way.
        return dx >= 0 && dx < this.gdObject.width * sx && dy >= 0 && dy < this.gdObject.height * sy;
    }
    pathFrame(frame, originX, originY) {
        this.hasPathBox_ = false;
        this.worldImage = frame;
        this.pathFrame_ = true;
        this.pathOriginX = originX;
        this.pathOriginY = originY;
    }
    setSliderAngle(angle) {
        this.sliderAngle = (GDCameraProjection.getInstance().supportsSliderRotation() ? angle : 0);
    }
    sliderCoordinate(x, y, horizontal) {
        if (this.sliderAngle == 0) {
            //if statement needs to be on the same line and ternary does not work the same way.
            return (horizontal ? x : y);
        }
        let centerX = (this.getXP() + this.getX2() | 0) * 0.5;
        ;
        let centerY = (this.getYP() + this.getY2() | 0) * 0.5;
        ;
        let angle = Math.toRadians(this.sliderAngle);
        ;
        let dx = x - centerX;
        ;
        let dy = y - centerY;
        ;
        //if statement needs to be on the same line and ternary does not work the same way.
        return jr$l2i(jr$d2l(Math.round((horizontal ? centerX + dx * Math.cos(angle) + dy * Math.sin(angle) : centerY - dx * Math.sin(angle) + dy * Math.cos(angle)))));
    }
    //@Throws(Exception.constructor)
    initSelector(resource, total, unlocked, showStars, positions) {
        if (this.selector == GDLevelSelector.NONE) {
            this.selector = new GDLevelSelector(resource, total, unlocked, showStars, positions);
        }
    }
    beginMap(follow, round, rotate, padding, range, speed, left, top, areaWidth, areaHeight, shiftX, shiftY, elapsed) {
        if (this.minimap == GDMinimap.NONE) {
            this.minimap = new GDMinimap();
        }
        this.minimap.begin(this, follow, round, rotate, padding, range, speed, left, top, areaWidth, areaHeight, shiftX, shiftY, elapsed);
    }
    configureCharacterSelector(labels, bounds, animations) {
        this.gdObject.updateSize(bounds[0], bounds[1]);
        this.updateSize();
        this.characterSelector = new GDCharacterSelector(labels, bounds, animations);
    }
    configureWeaponHud(width, height, hotkeys) {
        this.gdObject.width = width;
        this.gdObject.height = height;
        this.weaponHud = new GDWeaponHud(width, height, hotkeys);
    }
    configureUpgradePicker(title, subtitle, rerollText, rerolls, spacing, pause, darken, escape) {
        this.upgradePicker = new GDUpgradePicker(title, subtitle, rerollText, rerolls, spacing, pause, darken, escape);
    }
    configureCenteredText(width, height) {
        this.centeredTextBox = true;
        this.gdObject.width = width;
        this.gdObject.height = height;
        this.updateSize();
    }
    hitTop() {
        //if statement needs to be on the same line and ternary does not work the same way.
        return this.getYP() - ((this.centeredTextBox ? (this.gdObject.height / 2 | 0) : 0)) | 0;
    }
    hitBottom() {
        //if statement needs to be on the same line and ternary does not work the same way.
        return this.getY2() - ((this.centeredTextBox ? (this.gdObject.height / 2 | 0) : 0)) | 0;
    }
    //@Throws(Exception.constructor)
    configureTextBackdrop(resource) {
        GDCameraProjection.getInstance().textBackdrop(this, resource);
    }
    constructor(primitiveDrawing, gameLayerList, gameLayerDestroyedList, behaviorList, velocityInterface, remoteInfo, groupInterface, gdName, animationInterfaceFactoryInterfaceArray, proceduralAnimationInterfaceFactoryInterfaceArray, layerInfo, rectangleArrayOfArrays, viewPosition, gdObject, animationBehavior, rotationAdjustment) {
        super(remoteInfo, groupInterface, gdName, layerInfo, viewPosition);
        //inner= member=true isStatic=
        this.MoveProcessor = (() => {
            const outer$GDGameLayer = this;
            return class extends Processor {
                constructor(gameLayer) {
                    super();
                    this.gameLayer = gameLayer;
                }
                //@Throws(Exception.constructor)
                processt(timeDelta) {
                    this.gameLayer.move();
                }
            };
        })();
        //inner= member=true isStatic=
        this.MoveAndUpdateProcessor = (() => {
            const outer$GDGameLayer = this;
            return class extends Processor {
                constructor(gameLayer) {
                    super();
                    this.gameLayer = gameLayer;
                }
                //@Throws(Exception.constructor)
                processt(timeDelta) {
                    this.gameLayer.move();
                    this.gameLayer.updateGDObject(timeDelta);
                }
            };
        })();
        //inner= member=true isStatic=
        this.GDTextChangeListener = (() => {
            const outer$GDGameLayer = this;
            return class extends TextChangeListener {
                constructor(gameLayer) {
                    super();
                    this.gameLayer = gameLayer;
                }
                onMeasure() {
                    if (!this.gameLayer.centeredTextBox) {
                        this.gameLayer.onMeasure();
                    }
                }
            };
        })();
        this.stringUtil = StringUtil.getInstance();
        this.frameUtil = FrameUtil.getInstance();
        this.scaleFactorFactory = ScaleFactorFactory.getInstance();
        this.SCALE_FACTOR = this.scaleFactorFactory.DEFAULT_SCALE_FACTOR;
        this.SCALE_FACTOR2 = this.SCALE_FACTOR * 2 | 0;
        this.quarterWidth = (this.getHalfWidth() >> 1) - 1;
        this.quarterHeight = (this.getHalfHeight() >> 1) - 1;
        this.indexedAnimationInterfaceArrayP = NullIndexedAnimationFactory.NULL_INDEXED_ANIMATION_ARRAY;
        this.realX = 0;
        this.realY = 0;
        this.linkedGDGameLayerList = new BasicArrayListD();
        this.tileSurfaces = GDGameLayer.NO_TILE_SURFACES;
        this.spriteMask = this;
        this.maskSource = false;
        this.assignment = 0;
        this.maskAssignment = 0;
        this.bitmapText = GDBitmapText.EMPTY;
        this.rectanglePath = GDRectanglePath.EMPTY;
        this.strokeSurface = GDStrokeSurface.EMPTY;
        this.abilities = GDAbilityBar.EMPTY;
        this.score_ = 0.0;
        this.viewControl = GDViewControl.EMPTY;
        this.field = GDMarchingField.EMPTY;
        this.fieldMask = GDMarchingField.EMPTY;
        this.barMaximum = 0;
        this.barValue_ = 0.0;
        this.scrollView = GDScrollView.EMPTY;
        this.buttonEffect = GDButtonEffect.EMPTY;
        this.styledText = GDRichText.NONE;
        this.pathOverlay = GDPathMotion.EMPTY;
        this.emitters = GDGameLayer.NO_EMITTERS;
        this.tiledImage = false;
        this.mirrored = false;
        this.unitWidth = 0;
        this.fullWidth = 0;
        this.panelMargins = [];
        this.panelTiled = false;
        this.textureOffsetX = 0.0;
        this.textureOffsetY = 0.0;
        this.worldImage = GDGameLayer.NO_WORLD_IMAGE;
        this.recolorizer = GDRecolorizer.EMPTY;
        this.skeleton = GDSkeletalSprite.EMPTY;
        this.tiledScene = GDTiledScene.EMPTY;
        this.grid = GDMutableGrid.EMPTY;
        this.pathFrame_ = false;
        this.pathOriginX = 0.0;
        this.pathOriginY = 0.0;
        this.hasPathBox_ = false;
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
        this.projectWidth = false;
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
        this.moveProcessor = new this.MoveProcessor(this);
        this.processor = this.moveProcessor;
        this.velocityBehavior = DragVelocityBehavior.instance;
        this.centeredTextBox = false;
        this.textChangeListener = new this.GDTextChangeListener(this);
        this.placementX = 0;
        this.placementY = 0;
        this.hasPlacement = false;
        this.timedAnimation = -1;
        this.animationPaused = false;
        this.pausedFrame = 0;
        this.singleFrameElapsed = 0;
        this.singleFrameDuration = 0;
        this.textEntryActive = false;
        this.textEntryValue = "";
        //For kotlin this is before the body of the constructor.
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
        let factories = (this.worldImage.length == 0 ? animationInterfaceFactoryInterfaceArray : GDGameLayer.SHARED_FRAME_FACTORY);
        ;
        let size = factories.length;
        ;
        let spriteProjection = GDCameraProjection.getInstance();
        ;
        let rasterLimit = (AndroidUtil.isAndroid() ? GDGameLayer.MAX_ANDROID_SPRITE_EDGE : 2.147483647E9);
        ;
        let targetWidth = this.gdObject.Width(NullGraphics.NULL_GRAPHICS);
        ;
        let targetHeight = this.gdObject.Height(NullGraphics.NULL_GRAPHICS);
        ;
        let longestSide = Math.max(targetWidth, targetHeight);
        ;
        if (longestSide > rasterLimit && targetWidth > 0 && targetHeight > 0) {
            this.spriteRasterWidth = Math.max(1, jr$l2i(jr$ldiv(jr$lmul(targetWidth, rasterLimit), longestSide)));
            this.spriteRasterHeight = Math.max(1, jr$l2i(jr$ldiv(jr$lmul(targetHeight, rasterLimit), longestSide)));
        }
        else {
            this.spriteRasterWidth = 0;
            this.spriteRasterHeight = 0;
        }
        for (let index = 0; index < size; index++) {
            let animationName = this.gdObject.getAnimationFromIndex(index);
            ;
            let scaleProperties = new ScaleProperties();
            ;
            scaleProperties.scaleX = jr$fround(this.gdObject.initScaleX * this.gdObject.customScale);
            scaleProperties.scaleY = jr$fround(this.gdObject.initScaleY * this.gdObject.customScale);
            scaleProperties.scaleWidth = (this.spriteRasterWidth > 0 ? this.spriteRasterWidth : targetWidth);
            scaleProperties.scaleHeight = (this.spriteRasterHeight > 0 ? this.spriteRasterHeight : targetHeight);
            if (this.spriteRasterWidth == 0 && animationName != StringUtil.getInstance().EMPTY_STRING && animationName.indexOf(GDGameLayer.HACK_ANIMATION_NAME) >= 0) {
                scaleProperties.shouldScale = true;
            }
            if (!(factories[index] instanceof CustomTextBoxIndexedAnimationFactory)) {
                factories[index].setInitialScale(scaleProperties);
            }
        }
        this.initIndexedAnimationInterfaceArrayP = animationBehavior.init(this.gdObject, factories);
        for (const animation of this.initIndexedAnimationInterfaceArrayP) {
            spriteProjection.prepareSprite(animation);
        }
        this.setIndexedAnimationInterfaceArray(this.initIndexedAnimationInterfaceArrayP);
        if (this.initIndexedAnimationInterfaceArrayP[0].getSize() >= 90 && rotationAdjustment) {
            this.resetAnimationBehavior = ResetRotationAnimationBehavior.getInstance();
        }
        else {
            this.resetAnimationBehavior = ResetAnimationBehavior.getInstance();
        }
        animationBehavior.add(this);
        let dimensionalBehavior;
        ;
        if (this.initIndexedAnimationInterfaceArrayP.length > 0 && this.initIndexedAnimationInterfaceArrayP[0].isThreed()) {
            dimensionalBehavior = new GDThreedBehavior(animationBehavior, this.initIndexedAnimationInterfaceArrayP);
        }
        else {
            dimensionalBehavior = new GDTwodBehavior(animationBehavior);
        }
        this.dimensionalBehavior = dimensionalBehavior;
        this.combatBaseBehaviorP = new CombatBaseBehavior(DamageableBaseBehavior.getInstance(), new GDDestroyableSimpleBehavior(this));
        this.dimensionalBehavior.reset(this, gdObject);
        this.rectangleArrayOfArrays = rectangleArrayOfArrays;
    }
    hasCollisionMask() {
        if (this.rectangleArrayOfArrays !=
            null
            && this.rectangleArrayOfArrays.length > 0 && this.rectangleArrayOfArrays[0].length > 0) {
            //if statement needs to be on the same line and ternary does not work the same way.
            return true;
        }
        else {
            //if statement needs to be on the same line and ternary does not work the same way.
            return false;
        }
    }
    //@Throws(Exception.constructor)
    setGDObject(gdObject) {
        this.assignment = this.assignment + 1 | 0;
        this.gamepadTester = GDGamepadTester.NONE;
        this.strokeSurface = GDStrokeSurface.EMPTY;
        if (this.skeleton != GDSkeletalSprite.EMPTY) {
            this.skeleton = GDSkeletalSprite.EMPTY;
            this.worldImage = GDGameLayer.NO_WORLD_IMAGE;
        }
        this.spriteMask = this;
        this.maskSource = false;
        let size = this.initIndexedAnimationInterfaceArrayP.length;
        ;
        for (let index = 0; index < size; index++) {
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
    //@Throws(Exception.constructor)
    set(gl) {
        let size = this.initIndexedAnimationInterfaceArrayP.length;
        ;
        let openGLSurfaceChangedInterface;
        ;
        for (let index = 0; index < size; index++) {
            openGLSurfaceChangedInterface = this.initIndexedAnimationInterfaceArrayP[index];
            openGLSurfaceChangedInterface.set(gl);
        }
    }
    getVelocityProperties() {
        //if statement needs to be on the same line and ternary does not work the same way.
        return this.velocityInterface;
    }
    setRotation(angleAdjustment) {
        this.dimensionalBehavior.getAnimationBehavior().setRotation(this, angleAdjustment);
    }
    getInitIndexedAnimationInterfaceArray() {
        //if statement needs to be on the same line and ternary does not work the same way.
        return this.initIndexedAnimationInterfaceArrayP;
    }
    setIndexedAnimationInterfaceArray(animationInterface) {
        this.indexedAnimationInterfaceArrayP = animationInterface;
    }
    getIndexedAnimationInterfaceArray() {
        //if statement needs to be on the same line and ternary does not work the same way.
        return this.indexedAnimationInterfaceArrayP;
    }
    getIndexedAnimationInterface() {
        //if statement needs to be on the same line and ternary does not work the same way.
        return this.indexedAnimationInterfaceArrayP[this.gdObject.animation];
    }
    getCombatBaseBehavior() {
        //if statement needs to be on the same line and ternary does not work the same way.
        return this.combatBaseBehaviorP;
    }
    //@Throws(Exception.constructor)
    damage(damage, damageType) {
        this.combatBaseBehaviorP.getDamageableBaseBehavior().damage(damage, damageType);
    }
    //@Throws(Exception.constructor)
    getDamage(damageType) {
        //if statement needs to be on the same line and ternary does not work the same way.
        return this.combatBaseBehaviorP.getDamageableBaseBehavior().getDamage(damageType);
        ;
    }
    //@Throws(Exception.constructor)
    isDestroyed() {
        //if statement needs to be on the same line and ternary does not work the same way.
        return this.combatBaseBehaviorP.getDestroyableBaseBehavior().isDestroyed();
        ;
    }
    //@Throws(Exception.constructor)
    setDestroyed(destroyed) {
        this.gameLayerList.remove(this);
        this.gameLayerDestroyedList.add(this);
        this.combatBaseBehaviorP.getDestroyableBaseBehavior().setDestroyed(destroyed);
    }
    move() {
        let velocityX = this.velocityInterface.getVelocityXBasicDecimalP().getUnscaled();
        ;
        let velocityY = this.velocityInterface.getVelocityYBasicDecimalP().getUnscaled();
        ;
        this.realX = jr$ladd(this.realX, velocityX);
        this.realY = jr$ladd(this.realY, velocityY);
        let scaleFactorValue = this.scaleFactorFactory.DEFAULT_SCALE_VALUE;
        ;
        let x = jr$l2i(jr$ldiv(this.realX, scaleFactorValue));
        ;
        let y = jr$l2i(jr$ldiv(this.realY, scaleFactorValue));
        ;
        super.setPosition(x, y, this.z);
    }
    isMovingX() {
        //if statement needs to be on the same line and ternary does not work the same way.
        return (jr$div(this.velocityInterface.getVelocityXBasicDecimalP().getScaled(), this.SCALE_FACTOR));
    }
    isMovingY() {
        //if statement needs to be on the same line and ternary does not work the same way.
        return (jr$div(this.velocityInterface.getVelocityYBasicDecimalP().getScaled(), this.SCALE_FACTOR));
    }
    setPosition(x, y, z) {
        super.setPosition(x, y, z);
        let scaleFactorValue = ScaleFactorFactory.getInstance().DEFAULT_SCALE_VALUE;
        ;
        this.realX = jr$imul(x, scaleFactorValue);
        this.realY = jr$imul(y, scaleFactorValue);
    }
    AddForceUsingPolarCoordinates(...args) {
        if (args.length === 3 && typeof args[0] === 'number' && typeof args[1] === 'number' && typeof args[2] === 'number')
            return this.AddForceUsingPolarCoordinates$overload1(args[0], args[1], args[2]);
        if (args.length === 3 && typeof args[0] === 'number' && typeof args[1] === 'number' && typeof args[2] === 'number')
            return this.AddForceUsingPolarCoordinates$overload2(args[0], args[1], args[2]);
        throw new TypeError('No matching overload: AddForceUsingPolarCoordinates');
    }
    AddForceUsingPolarCoordinates$overload1(angle, length, clearing) {
        this.AddForceUsingPolarCoordinates$overload2(jr$fround(angle), jr$fround(length), jr$fround(clearing));
    }
    AddForceUsingPolarCoordinates$overload2(angle, length, clearing) {
        let adjustedAngle = (jr$d2i(angle) << 16 >> 16);
        ;
        while (adjustedAngle > 359) {
            adjustedAngle = (adjustedAngle - 360) << 16 >> 16;
        }
        while (adjustedAngle < 0) {
            adjustedAngle = (adjustedAngle + 360) << 16 >> 16;
        }
        this.gdObject.forceAngle = adjustedAngle;
        this.velocityInterface.setVelocityi(jr$lmul(jr$d2l(length), this.SCALE_FACTOR2), adjustedAngle, 0);
        if (clearing == 1) {
            if (this.processor == this.moveProcessor) {
                this.processor = new this.MoveAndUpdateProcessor(this);
            }
        }
    }
    linearVelocityAngle() {
        let vx = this.getVelocityProperties().getVelocityXBasicDecimalP().getUnscaled();
        ;
        let vy = this.getVelocityProperties().getVelocityYBasicDecimalP().getUnscaled();
        ;
        //if statement needs to be on the same line and ternary does not work the same way.
        return jr$l2i(jr$d2l(Math.round(Math.toDegrees(Math.atan2(Number(vy), Number(vx))))));
    }
    StopForce() {
        this.velocityInterface.setVelocityi(0, 0, 0);
    }
    AddForce(...args) {
        if (args.length === 2 && typeof args[0] === 'number' && !Number.isInteger(args[0]) && typeof args[1] === 'number' && !Number.isInteger(args[1]))
            return this.AddForce$overload1(args[0], args[1]);
        if (args.length === 2 && typeof args[0] === 'number' && Number.isInteger(args[0]) && typeof args[1] === 'number' && Number.isInteger(args[1]))
            return this.AddForce$overload2(args[0], args[1]);
        throw new TypeError('No matching overload: AddForce');
    }
    AddForce$overload1(x, y) {
        this.AddForce$overload2(jr$l2i(jr$d2l(Math.round(x))), jr$l2i(jr$d2l(Math.round(y))));
    }
    AddForce$overload2(x, y) {
        this.velocityInterface.getVelocityXBasicDecimalP().setint(jr$imul(x, this.SCALE_FACTOR2));
        this.velocityInterface.getVelocityYBasicDecimalP().setint(jr$imul(y, this.SCALE_FACTOR2));
    }
    rememberPlacement() {
        this.placementX = this.gdObject.xP;
        this.placementY = this.gdObject.yP;
        this.hasPlacement = true;
    }
    restorePlacement() {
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
            this.gdObject.setX$overload2(this.placementX);
            this.gdObject.setY$overload2(this.placementY);
            this.updatePosition();
        }
    }
    updatePosition() {
        this.setPosition(this.gdObject.xP, this.gdObject.yP, this.gdObject.zOrder);
    }
    updateSize() {
        this.setWidth(this.gdObject.width);
        this.setHeight(this.gdObject.height);
    }
    //@Throws(Exception.constructor)
    process(timeDelta) {
        this.processor.processt(timeDelta);
    }
    updateGDObject(timeDelta) {
        this.gdObject.setX$overload2(this.x);
        this.gdObject.setY$overload2(this.y);
        this.updateRotation(timeDelta);
        let opacity = jr$d2i(this.gdObject.opacity);
        ;
        if (opacity < 0) {
            opacity = 0;
        }
        let size = this.initIndexedAnimationInterfaceArrayP.length;
        ;
        for (let index = 0; index < size; index++) {
            this.initIndexedAnimationInterfaceArrayP[index].setAlpha(opacity);
            this.scalableProcessor.process(this, this.initIndexedAnimationInterfaceArrayP[index]);
            if (this.gdObject.basicColor != BasicColorFactory.getInstance().NULL_COLOR) {
                this.initIndexedAnimationInterfaceArrayP[index].changeBasicColor(this.gdObject.basicColor);
            }
        }
    }
    //@Throws(Exception.constructor)
    hasAnimationEnded() {
        let current = this.initIndexedAnimationInterfaceArrayP[this.gdObject.animation];
        ;
        //if statement needs to be on the same line and ternary does not work the same way.
        return GDIndividualAnimationBehavior.hasAnimationEnded(current);
        ;
    }
    resetFrameTime(animation) {
        if (animation.getAnimationBehavior() instanceof IndexedAnimationBehavior) {
            let behavior = animation.getAnimationBehavior();
            ;
            behavior.elapsedTime = 0;
        }
    }
    pauseAnimation() {
        this.pausedFrame = this.getIndexedAnimationInterface().getFrame();
        this.animationPaused = true;
    }
    changeFrame(frame) {
        this.getIndexedAnimationInterface().setFrame(frame);
        this.pausedFrame = frame;
    }
    advanceSingleFrame(delta, duration) {
        if (this.timedAnimation != this.gdObject.animation) {
            this.timedAnimation = this.gdObject.animation;
            this.singleFrameElapsed = 0;
        }
        this.singleFrameDuration = duration;
        if (!this.animationPaused && duration >= 0 && this.singleFrameElapsed < duration) {
            this.singleFrameElapsed = jr$ladd(this.singleFrameElapsed, jr$d2l(Math.round(Number(delta) * Math.abs(this.gdObject.timeScale))));
        }
    }
    //@Throws(Exception.constructor)
    singleFrameEnded() {
        if (this.timedAnimation != this.gdObject.animation) {
            //if statement needs to be on the same line and ternary does not work the same way.
            return false;
        }
        //if statement needs to be on the same line and ternary does not work the same way.
        return this.singleFrameDuration >= 0 && this.singleFrameElapsed >= this.singleFrameDuration;
    }
    resetAnimation() {
        this.pausedFrame = 0;
        this.timedAnimation = -1;
        this.resetFrameTime(this.initIndexedAnimationInterfaceArrayP[this.gdObject.animation]);
        this.resetAnimationBehavior.resetAnimation(this.indexedAnimationInterfaceArrayP, this.gdObject.animation);
    }
    //@Throws(Exception.constructor)
    animate(timeDelta) {
        this.velocityBehavior.reduce(this.velocityInterface, 30, 100);
        if (this.gdObject.video != GDVideoTimeline.EMPTY) {
            let clip = this.gdObject.video;
            ;
            clip.advance(timeDelta);
            this.gdObject.animation = clip.strip();
            this.changeFrame(clip.offset());
        }
        else if (this.animationPaused) {
            let current = this.getIndexedAnimationInterface();
            ;
            if (current.getFrame() != this.pausedFrame && this.pausedFrame >= 0 && this.pausedFrame < current.getSize()) {
                current.setFrame(this.pausedFrame);
            }
        }
        else {
            this.dimensionalBehavior.getAnimationBehavior().animate(this.gdObject, this.initIndexedAnimationInterfaceArrayP, timeDelta);
        }
        this.primitiveDrawing.nextFrame();
    }
    updateRotation(timeDelta) {
        this.dimensionalBehavior.updateRotation(this, timeDelta);
    }
    setScaleWidth(value) {
        this.gdObject.scaleX = value;
        this.projectWidth = GDCameraProjection.getInstance().supportsWidthScale() && this.scalableProcessor == ScalableBaseProcessor.getInstance();
        if (!this.projectWidth) {
            this.setScalable();
            this.updateGDObject(0);
        }
        this.updateSize();
    }
    setScalable() {
        this.projectWidth = false;
        if (this.scalableProcessor == ScalableBaseProcessor.getInstance()) {
            let size = this.initIndexedAnimationInterfaceArrayP.length;
            ;
            for (let index = 0; index < size; index++) {
                this.initIndexedAnimationInterfaceArrayP[index].setMaxScale(5.0, 5.0);
            }
        }
        this.scalableProcessor = ScalableProcessor.getInstance();
    }
    //@Throws(Exception.constructor)
    isDestination(gdGameLayer) {
        throw new RuntimeException();
    }
    //@Throws(Exception.constructor)
    AnimationFrameCount() {
        //if statement needs to be on the same line and ternary does not work the same way.
        return this.getIndexedAnimationInterface().getSize();
        ;
    }
    paint(graphics) {
        this.paintView(graphics, this.viewOriginX, this.viewOriginY, false);
    }
    paintView(graphics, originX, originY, captured) {
        if (this.maskSource) {
            //if statement needs to be on the same line and ternary does not work the same way.
            return;
        }
        let source = this.spriteMask;
        ;
        if (source == this || !source.maskSource || source.assignment != this.maskAssignment) {
            this.paintContents(graphics, originX, originY, captured);
            //if statement needs to be on the same line and ternary does not work the same way.
            return;
        }
        let mask = source.gdObject;
        ;
        let width = Math.round(jr$fround(jr$fround(mask.width) * Math.abs(mask.scaleX)));
        ;
        let height = Math.round(jr$fround(jr$fround(mask.height) * Math.abs(mask.scaleY)));
        ;
        if (width <= 0 || height <= 0) {
            //if statement needs to be on the same line and ternary does not work the same way.
            return;
        }
        let x = source.getXP() - ((captured ? originX : source.viewOriginX)) - jr$l2i(jr$d2l(Math.round(width * mask.maskAnchorX))) | 0;
        ;
        let y = source.getYP() - ((captured ? originY : source.viewOriginY)) - jr$l2i(jr$d2l(Math.round(height * mask.maskAnchorY))) | 0;
        ;
        let clipX = graphics.getClipX();
        ;
        let clipY = graphics.getClipY();
        ;
        let clipWidth = graphics.getClipWidth();
        ;
        let clipHeight = graphics.getClipHeight();
        ;
        let projection = GDCameraProjection.getInstance();
        ;
        let saved = projection.clipViewport(graphics, x, y, width, height);
        ;
        try {
            this.paintContents(graphics, originX, originY, captured);
        }
        finally {
            projection.restoreViewport(graphics, saved, clipX, clipY, clipWidth, clipHeight);
        }
    }
    paintContents(graphics, originX, originY, captured) {
        if (!this.sceneLayerVisible) {
            //if statement needs to be on the same line and ternary does not work the same way.
            return;
        }
        if (this.transition.length != 0) {
            this.transition[0].paint(graphics);
            //if statement needs to be on the same line and ternary does not work the same way.
            return;
        }
        if (this.lightMap != GDLightMap.NONE) {
            this.lightMap.paint(graphics);
            //if statement needs to be on the same line and ternary does not work the same way.
            return;
        }
        if (this.chatBubble != GDChatBubble.NONE) {
            this.chatBubble.paint(graphics, this);
            //if statement needs to be on the same line and ternary does not work the same way.
            return;
        }
        try {
            super.paintFirst(graphics);
            let viewPosition = this.getViewPosition();
            ;
            let x = viewPosition.getX() - originX | 0;
            ;
            let y = viewPosition.getY() - originY | 0;
            ;
            if (this.strokeSurface != GDStrokeSurface.EMPTY) {
                this.strokeSurface.paint(graphics, x, y);
                //if statement needs to be on the same line and ternary does not work the same way.
                return;
            }
            if (!captured && this.renderView != GDRenderView.EMPTY && this.renderView.paint(graphics, x, y, this.gdObject.width, this.gdObject.height)) {
                //if statement needs to be on the same line and ternary does not work the same way.
                return;
            }
            let zoom = (captured ? 1.0 : this.viewZoom);
            ;
            let projection = GDCameraProjection.getInstance();
            ;
            let widthScale = (this.projectWidth ? Math.abs(this.gdObject.scaleX) : 1.0);
            ;
            if (widthScale == 0) {
                //if statement needs to be on the same line and ternary does not work the same way.
                return;
            }
            let spriteGraphics = (widthScale == 1.0 ? graphics : projection.scaleWidth(graphics, widthScale, x));
            ;
            if (this.mirrored) {
                projection.reflect(graphics, zoom, y, this.gdObject.height);
            }
            else if (zoom != 1.0) {
                projection.transform(graphics, zoom);
            }
            if (this.sliderAngle != 0) {
                projection.rotateSlider(graphics, zoom, this.sliderAngle, (x + ((this.getX2() - this.getXP() | 0) / 2 | 0) | 0), (y + ((this.getY2() - this.getYP() | 0) / 2 | 0) | 0));
            }
            let palette = this.recolorizer;
            ;
            let fade = this.gdObject.opacity < 255 && ((palette == GDRecolorizer.EMPTY ? this.worldImage.length == 0 : this.tiledImage || this.panelMargins.length > 0));
            ;
            let previousAlpha = (fade ? projection.beginOpacity(graphics, Math.max(0, jr$fround(this.gdObject.opacity / 255))) : 1);
            ;
            try {
                if (this.field != GDMarchingField.EMPTY) {
                    this.field.paintFill(graphics);
                }
                if (this.fieldMask != GDMarchingField.EMPTY && this.worldImage.length > 0) {
                    this.fieldMask.paint(spriteGraphics, this.worldImage[0], x, y);
                    //if statement needs to be on the same line and ternary does not work the same way.
                    return;
                }
                if (this.emitters.length != 0) {
                    this.emitters[0].paint(graphics, x, y);
                    //if statement needs to be on the same line and ternary does not work the same way.
                    return;
                }
                if (this.pathOverlay != GDPathMotion.EMPTY) {
                    this.pathOverlay.paint(this, graphics, x, y);
                }
                if (this.viewControl != GDViewControl.EMPTY) {
                    this.viewControl.paint(graphics, x, y);
                    //if statement needs to be on the same line and ternary does not work the same way.
                    return;
                }
                if (this.dialogueBox != GDDialogueBox.EMPTY) {
                    this.dialogueBox.paint(graphics, x, y, this.gdObject.width, this.gdObject.height);
                    //if statement needs to be on the same line and ternary does not work the same way.
                    return;
                }
                if (this.gameOverDialog != GDGameOverDialog.EMPTY) {
                    this.gameOverDialog.paint(graphics, x, y, this.gdObject.width, this.gdObject.height);
                    //if statement needs to be on the same line and ternary does not work the same way.
                    return;
                }
                if (this.questPanel != GDQuestUI.Panel.EMPTY) {
                    this.questPanel.paint(graphics, x, y);
                    //if statement needs to be on the same line and ternary does not work the same way.
                    return;
                }
                if (this.characterSelector != GDCharacterSelector.EMPTY) {
                    this.characterSelector.paint(graphics, x, y);
                    //if statement needs to be on the same line and ternary does not work the same way.
                    return;
                }
                if (this.weaponHud != GDWeaponHud.EMPTY) {
                    this.weaponHud.paint(graphics, x, y, Date.now());
                    //if statement needs to be on the same line and ternary does not work the same way.
                    return;
                }
                if (this.gamepadTester.length > 0) {
                    this.gamepadTester[0].paint(graphics, this, x, y);
                    //if statement needs to be on the same line and ternary does not work the same way.
                    return;
                }
                if (this.upgradePicker != GDUpgradePicker.EMPTY) {
                    this.upgradePicker.paint(graphics, x, y, this.gdObject.width, this.gdObject.height);
                    //if statement needs to be on the same line and ternary does not work the same way.
                    return;
                }
                if (this.abilities != GDAbilityBar.EMPTY) {
                    this.abilities.paint(graphics, x, y);
                    //if statement needs to be on the same line and ternary does not work the same way.
                    return;
                }
                if (this.buttonEffect != GDButtonEffect.EMPTY && this.buttonEffect.paint(graphics, x, y)) {
                    //if statement needs to be on the same line and ternary does not work the same way.
                    return;
                }
                if (this.scrollView != GDScrollView.EMPTY) {
                    this.scrollView.paint(graphics, x, y);
                    //if statement needs to be on the same line and ternary does not work the same way.
                    return;
                }
                if (this.styledText != GDRichText.NONE && this.styledText.paint(graphics, this, x, y)) {
                    this.primitiveDrawing.paintXY(graphics, x, y);
                }
                else if (this.worldImage.length > 0 || palette != GDRecolorizer.EMPTY) {
                    let image = (palette == GDRecolorizer.EMPTY ? this.worldImage[0] : palette.frame(this.gdObject.animation, this.getIndexedAnimationInterface().getFrame()));
                    ;
                    if (this.pathFrame_) {
                        let sx = Math.abs(this.gdObject.scaleX);
                        ;
                        let sy = Math.abs(this.gdObject.scaleY);
                        ;
                        image.draw$overload1(graphics, (x - jr$l2i(jr$d2l(Math.round(this.pathOriginX * sx))) | 0), (y - jr$l2i(jr$d2l(Math.round(this.pathOriginY * sy))) | 0), this.gdObject.Angle$overload2(), Math.round(jr$fround(jr$fround(this.gdObject.width) * sx)), Math.round(jr$fround(jr$fround(this.gdObject.height) * sy)));
                    }
                    else if (this.panelMargins.length > 0) {
                        image.panel(graphics, x, y, this.gdObject.width, this.gdObject.height, this.panelMargins, this.panelTiled);
                    }
                    else if (this.tiledImage) {
                        image.tile(graphics, x, y, this.gdObject.width, this.gdObject.height, jr$d2i(Math.floor(this.textureOffsetX)), jr$d2i(Math.floor(this.textureOffsetY)), jr$d2i(this.gdObject.opacity));
                    }
                    else {
                        let rgb = (this.gdObject.basicColor == BasicColorFactory.getInstance().NULL_COLOR ? 0xffffff : this.gdObject.basicColor.intValue() & 0xffffff);
                        ;
                        let opacity = Math.max(0, Math.min(255, jr$d2i(this.gdObject.opacity)));
                        ;
                        if (this.worldImage == this.gdObject.sharedFrame && this.worldImage.length > 0 && palette == GDRecolorizer.EMPTY && rgb == 0xffffff && opacity == 255 && this.gdObject.Angle$overload2() == 0 && this.gdObject.width == image.getSource().getWidth() && this.gdObject.height == image.getSource().getHeight()) {
                            graphics.drawImage(image.getSource(), x, y, Graphics.LEFT | Graphics.TOP);
                        }
                        else {
                            image.draw$overload2(graphics, (x - this.skeleton.offsetX(this.gdObject.width) | 0), (y - this.skeleton.offsetY(this.gdObject.height) | 0), this.gdObject.Angle$overload2(), this.gdObject.width, this.gdObject.height, opacity << 24 | rgb);
                        }
                    }
                }
                else if (this.bitmapText == GDBitmapText.EMPTY) {
                    if (this.centeredTextBox) {
                        let text = this.initIndexedAnimationInterfaceArrayP[0];
                        ;
                        let textX = x + ((this.gdObject.width - text.getWidth() | 0) / 2 | 0) | 0;
                        ;
                        let textY = y - (text.getFontHeight() / 2 | 0) | 0;
                        ;
                        this.indexedAnimationInterfaceArrayP[this.gdObject.animation].paintXY(spriteGraphics, textX, textY);
                    }
                    else if (this.spriteRasterWidth > 0) {
                        let width = this.gdObject.width;
                        ;
                        let height = this.gdObject.height;
                        ;
                        let left = spriteGraphics.getClipX();
                        ;
                        let top = spriteGraphics.getClipY();
                        ;
                        let clipWidth = spriteGraphics.getClipWidth();
                        ;
                        let clipHeight = spriteGraphics.getClipHeight();
                        ;
                        let saved = projection.clipViewport(spriteGraphics, x, y, width, height);
                        ;
                        try {
                            let transformed = projection.viewport(spriteGraphics, x, y, jr$fround(jr$fround(width) / jr$fround(this.spriteRasterWidth)), jr$fround(jr$fround(height) / jr$fround(this.spriteRasterHeight)));
                            ;
                            this.indexedAnimationInterfaceArrayP[this.gdObject.animation].paintXY(spriteGraphics, (transformed ? 0 : x), (transformed ? 0 : y));
                        }
                        finally {
                            projection.restoreViewport(spriteGraphics, saved, left, top, clipWidth, clipHeight);
                        }
                    }
                    else {
                        this.indexedAnimationInterfaceArrayP[this.gdObject.animation].paintXY(spriteGraphics, x, y);
                    }
                    this.primitiveDrawing.paintXY(graphics, x, y);
                }
                else if (this.gdObject.opacity > 0) {
                    this.bitmapText.paint(graphics, x, y);
                }
            }
            finally {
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
            if (!(this.floatingLabel.length === 0)) {
                GDShopDialog.paintNotice(graphics, x, y, this.floatingLabel);
            }
            if (this.selector != GDLevelSelector.NONE) {
                this.selector.paint(graphics, x, y);
            }
            if (this.minimap != GDMinimap.NONE) {
                this.minimap.paint(graphics, x, y);
            }
            if (!captured && !AndroidUtil.isAndroid() && this.bitmapText == GDBitmapText.EMPTY && this.worldImage.length == 0) {
                this.paintDebug(graphics);
            }
        }
        catch (caught) {
            {
                const e = caught;
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "paint", e);
            }
        }
    }
    paintThreed(graphics) {
        if (!this.sceneLayerVisible) {
            //if statement needs to be on the same line and ternary does not work the same way.
            return;
        }
        try {
            let viewPosition = this.getViewPosition();
            ;
            let x = viewPosition.getX() - this.viewOriginX | 0;
            ;
            let y = viewPosition.getY() - this.viewOriginY | 0;
            ;
            let z = viewPosition.getZ();
            ;
            this.indexedAnimationInterfaceArrayP[this.gdObject.animation].paintThreedXYZ(graphics, x, y, z);
            this.primitiveDrawing.paintThreedXYZ(graphics, x, y, z);
        }
        catch (caught) {
            {
                const e = caught;
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "paintThreed", e);
            }
        }
    }
    paintPoints(graphics) {
    }
    paintAngle(angle, graphics) {
        let adjustedAngle = angle;
        ;
    }
    paintDebug(graphics) {
        if (!this.sceneLayerVisible) {
            //if statement needs to be on the same line and ternary does not work the same way.
            return;
        }
        super.paintDebug(graphics);
        this.getCollidableInferface().paint(this, graphics);
    }
    setBasicColor(basicColor) {
        this.initIndexedAnimationInterfaceArrayP[0].setBasicColorP(basicColor);
    }
    setBackgroundBasicColor(basicColor) {
        this.initIndexedAnimationInterfaceArrayP[0].setBackgroundBasicColorP(basicColor);
    }
    setText(...args) {
        if (args.length === 1 && typeof args[0] === 'number')
            return this.setText$overload1(args[0]);
        if (args.length === 1 && typeof args[0] === 'string')
            return this.setText$overload2(args[0]);
        throw new TypeError('No matching overload: setText');
    }
    setText$overload1(value) {
        this.setText$overload2(value.toString());
    }
    setText$overload2(text) {
        let textInterface = this.initIndexedAnimationInterfaceArrayP[0];
        ;
        if (text ==
            null) {
            textInterface.setTextWithOnMeasure(this.stringUtil.EMPTY_STRING, this.textChangeListener);
        }
        else {
            textInterface.setTextWithOnMeasure(text, this.textChangeListener);
        }
    }
    onMeasure() {
        throw new RuntimeException();
    }
    Text() {
        if (this.textEntryActive) {
            //if statement needs to be on the same line and ternary does not work the same way.
            return this.textEntryValue;
        }
        let textInterface = this.initIndexedAnimationInterfaceArrayP[0];
        ;
        //if statement needs to be on the same line and ternary does not work the same way.
        return textInterface.getText();
        ;
    }
    getDimensionalBehavior() {
        //if statement needs to be on the same line and ternary does not work the same way.
        return this.dimensionalBehavior;
    }
    setValue(value) {
        throw new RuntimeException();
    }
    Value() {
        throw new RuntimeException();
    }
    toStringAppend(stringBuffer) {
        super.toStringAppend(stringBuffer);
        if (this.dimensionalBehavior !=
            null) {
            this.dimensionalBehavior.getAnimationBehavior().toString(this.gdObject, stringBuffer);
        }
        stringBuffer.append(this.gdObject.toString());
    }
    toString() {
        let stringBuffer = new StringMaker();
        ;
        this.toStringAppend(stringBuffer);
        //if statement needs to be on the same line and ternary does not work the same way.
        return stringBuffer.toString();
        ;
    }
}
GDGameLayer.HACK_ANIMATION_NAME = "ttack";
GDGameLayer.NO_TILE_SURFACES = [];
GDGameLayer.NO_WORLD_IMAGE = [];
GDGameLayer.SHARED_FRAME_FACTORY = [
    NullRotationAnimationFactory.getFactoryInstance()
];
GDGameLayer.NO_EMITTERS = [];
GDGameLayer.MAX_ANDROID_SPRITE_EDGE = 2048;
