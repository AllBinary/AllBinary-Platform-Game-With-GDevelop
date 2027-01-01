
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
        
        /* Generated Code Do Not Modify */

        


            import { Exception } from '../../../../java/lang/Exception.js';
        
            import { RuntimeException } from '../../../../java/lang/RuntimeException.js';
        
            import { System } from '../../../../java/lang/System.js';
        
            import { Math } from '../../../../java/lang/Math.js';
        
            import { Integer } from '../../../../java/lang/Integer.js';
        
            import { Long } from '../../../../java/lang/Long.js';
        
            //import { Double } from '../../../../java/lang/Double.js';
            const Double = (globalThis.java?.lang?.Double ?? class {}) as typeof globalThis.java.lang.Double;
        
import { GL } from '../../../../javax/microedition/khronos/opengles/GL.js';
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
//not GWT import const NullGraphics

import { Animation } from '../../../../org/allbinary/animation/Animation.js';
//not GWT import const Animation

import { AnimationInterfaceFactoryInterface } from '../../../../org/allbinary/animation/AnimationInterfaceFactoryInterface.js';
//not GWT import const AnimationInterfaceFactoryInterface

import { BasicAnimationInterfaceFactoryInterface } from '../../../../org/allbinary/animation/BasicAnimationInterfaceFactoryInterface.js';
//not GWT import const BasicAnimationInterfaceFactoryInterface

import { IndexedAnimation } from '../../../../org/allbinary/animation/IndexedAnimation.js';
//not GWT import const IndexedAnimation

import { IndexedAnimationBehavior } from '../../../../org/allbinary/animation/IndexedAnimationBehavior.js';
//not GWT import const IndexedAnimationBehavior

import { NullIndexedAnimationFactory } from '../../../../org/allbinary/animation/NullIndexedAnimationFactory.js';
//not GWT import const NullIndexedAnimationFactory

import { NullRotationAnimationFactory } from '../../../../org/allbinary/animation/NullRotationAnimationFactory.js';
//not GWT import const NullRotationAnimationFactory

import { RotationAnimation } from '../../../../org/allbinary/animation/RotationAnimation.js';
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
//not GWT import const GDDestroyableSimpleBehavior

import { GDObject } from '../../../../org/allbinary/game/layout/GDObject.js';
//not GWT import const GDObject

import { GDVideoTimeline } from '../../../../org/allbinary/game/layout/GDVideoTimeline.js';
//not GWT import const GDVideoTimeline

import { Group } from '../../../../org/allbinary/game/identification/Group.js';
//not GWT import const Group

import { MultiPlayerGameLayer } from '../../../../org/allbinary/game/multiplayer/layer/MultiPlayerGameLayer.js';
//not GWT import const MultiPlayerGameLayer

import { RemoteInfo } from '../../../../org/allbinary/game/multiplayer/layer/RemoteInfo.js';
//not GWT import const RemoteInfo

import { VelocityProperties } from '../../../../org/allbinary/game/physics/velocity/VelocityProperties.js';
//not GWT import const VelocityProperties

import { DragVelocityBehavior } from '../../../../org/allbinary/game/physics/velocity/DragVelocityBehavior.js';
//not GWT import const DragVelocityBehavior

import { VelocityBehaviorBase } from '../../../../org/allbinary/game/physics/velocity/VelocityBehaviorBase.js';
//not GWT import const VelocityBehaviorBase

import { Rectangle } from '../../../../org/allbinary/graphics/Rectangle.js';
//not GWT import const Rectangle

import { BasicColor } from '../../../../org/allbinary/graphics/color/BasicColor.js';
//not GWT import const BasicColor

import { OpenGLSurfaceChangedInterface } from '../../../../org/allbinary/image/opengles/OpenGLSurfaceChangedInterface.js';
//not GWT import const OpenGLSurfaceChangedInterface

//not plain js import { StringMaker } 
const StringMaker = globalThis.org.allbinary.logic.string.StringMaker;
type StringMaker<T = any, U = any> = typeof StringMaker extends abstract new (...args: any[]) => infer Instance ? Instance : typeof StringMaker;

import { ScaleFactorFactory } from '../../../../org/allbinary/logic/math/ScaleFactorFactory.js';
//not GWT import const ScaleFactorFactory

//not plain js import { StringUtil } 
const StringUtil = globalThis.org.allbinary.logic.string.StringUtil;
type StringUtil<T = any, U = any> = typeof StringUtil extends abstract new (...args: any[]) => infer Instance ? Instance : typeof StringUtil;

import { FrameUtil } from '../../../../org/allbinary/math/FrameUtil.js';
//not GWT import const FrameUtil

import { ScaleProperties } from '../../../../org/allbinary/media/ScaleProperties.js';
//not GWT import const ScaleProperties

//not plain js import { BasicArrayList } 
const BasicArrayList = globalThis.org.allbinary.util.BasicArrayList;
type BasicArrayList<T = any, U = any> = typeof BasicArrayList extends abstract new (...args: any[]) => infer Instance ? Instance : typeof BasicArrayList;

//not plain js import { BasicArrayListD } 
const BasicArrayListD = globalThis.org.allbinary.util.BasicArrayListD;
type BasicArrayListD<T = any, U = any> = typeof BasicArrayListD extends abstract new (...args: any[]) => infer Instance ? Instance : typeof BasicArrayListD;

import { ViewPosition } from '../../../../org/allbinary/view/ViewPosition.js';
//not GWT import const ViewPosition

import { ViewPositionBase } from '../../../../org/allbinary/view/ViewPositionBase.js';
//not GWT import const ViewPositionBase

import { TextInterface } from '../../../../org/allbinary/animation/text/TextInterface.js';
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
//sameFolderImports - not GWT import - same folder const GDWorldImage
import { GDParticleEmitter } from './GDParticleEmitter.js';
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
//sameFolderImports - not GWT import - same folder const GDChatBubble
import { Panel } from './Panel.js';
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
//sameFolderImports - not GWT import - same folder const GDThreedBehavior
import { GDAnimationBehaviorBase } from './GDAnimationBehaviorBase.js';
//sameFolderImports - not GWT import - same folder const GDAnimationBehaviorBase
//import { MoveAndUpdateProcessor } from './MoveAndUpdateProcessor.js';
//sameFolderImports - not GWT import - same folder const MoveAndUpdateProcessor
import { GDIndividualAnimationBehavior } from './GDIndividualAnimationBehavior.js';
//sameFolderImports - not GWT import - same folder const GDIndividualAnimationBehavior
import { ScalableProcessor } from './ScalableProcessor.js';
//sameFolderImports - not GWT import - same folder const ScalableProcessor

function jr$big(a: any): any { return (globalThis as any).BigInt(a); }
function jr$d2i(a: number): number { return a > -2147483649 && a < 2147483648 ? a | 0 : a !== a ? 0 : a > 0 ? 2147483647 : -2147483648; }
function jr$d2l(a: number): any { return jr$safe(a) ? globalThis.Math.trunc(a) + 0 : a !== a ? 0 : a >= 9223372036854775807 ? jr$big('9223372036854775807') : a <= -9223372036854775808 ? jr$big('-9223372036854775808') : jr$big(globalThis.Math.trunc(a)); }
function jr$div(a: number, b: number): number { if (b === 0) jr$zero(); return a / b | 0; }
const jr$fround = globalThis.Math.fround;
const jr$imul = globalThis.Math.imul;
function jr$l2i(a: any): number { return typeof a === 'number' ? a | 0 : Number((globalThis as any).BigInt.asIntN(32, a)); }
function jr$ladd(a: any, b: any): any { if (typeof a === 'number' && typeof b === 'number') { const c = a + b; if (jr$safe(c)) return c; } return jr$long(jr$big(a) + jr$big(b)); }
function jr$ldiv(a: any, b: any): any { if (b == 0) jr$zero(); return typeof a === 'number' && typeof b === 'number' ? globalThis.Math.trunc(a / b) + 0 : jr$long(jr$big(a) / jr$big(b)); }
function jr$lmul(a: any, b: any): any { if (typeof a === 'number' && typeof b === 'number') { const c = a * b + 0; if (jr$safe(c)) return c; } return jr$long(jr$big(a) * jr$big(b)); }
function jr$long(a: any): any { const b = (globalThis as any).BigInt.asIntN(64, a); return b >= -9007199254740991 && b <= 9007199254740991 ? Number(b) : b; }
function jr$safe(a: number): boolean { return a >= -9007199254740991 && a <= 9007199254740991; }
function jr$zero(): never { const type: any = (globalThis as any).java?.lang?.ArithmeticException; if (type) throw new type("/ by zero"); const e: any = new Error("/ by zero"); e.name = "java.lang.ArithmeticException"; throw e; }
type MoveProcessor = InstanceType<GDGameLayer['MoveProcessor']>;
type MoveAndUpdateProcessor = InstanceType<GDGameLayer['MoveAndUpdateProcessor']>;
type GDTextChangeListener = InstanceType<GDGameLayer['GDTextChangeListener']>;

export class GDGameLayer extends MultiPlayerGameLayer {
        

    private static readonly HACK_ANIMATION_NAME: string = "ttack";

    public static readonly NO_TILE_SURFACES: number[] = [];

                //@Throws(Exception.constructor)
            
    public static rectangleCoordinate(owners: BasicArrayList, property: string): number{

                        if(owners.size() == 0)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return 0;
    

                                    }
                                

    let owner: GDGameLayer = owners.get(0) as GDGameLayer;;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return jr$l2i(jr$d2l(Math.round(owner.rectanglePath!.value(property))));
    
}


    private static readonly NO_WORLD_IMAGE: GDWorldImage[] = [];

    private static readonly SHARED_FRAME_FACTORY: AnimationInterfaceFactoryInterface[] = 
                                                        [
                                                            NullRotationAnimationFactory.getFactoryInstance()
                                                        ];

    private static readonly NO_EMITTERS: GDParticleEmitter[] = [];

    private static readonly MAX_ANDROID_SPRITE_EDGE: number = 2048;

//inner= member=true isStatic=
MoveProcessor = (() => { const outer$GDGameLayer = this; return class extends Processor {
        
/*Static stuff is not allowed for TypeScript inner classes*//**/


    private readonly gameLayer: GDGameLayer;

 constructor (gameLayer: GDGameLayer){

            super();
        this.gameLayer= gameLayer;
    
}


                //@Throws(Exception.constructor)
            
    public processt(timeDelta: number){
this.gameLayer!.move();
    
}


}; })();
//inner= member=true isStatic=
MoveAndUpdateProcessor = (() => { const outer$GDGameLayer = this; return class extends Processor {
        
/*Static stuff is not allowed for TypeScript inner classes*//**/


    private readonly gameLayer: GDGameLayer;

 constructor (gameLayer: GDGameLayer){

            super();
        this.gameLayer= gameLayer;
    
}


                //@Throws(Exception.constructor)
            
    public processt(timeDelta: number){
this.gameLayer!.move();
    
this.gameLayer!.updateGDObject(timeDelta);
    
}


}; })();
//inner= member=true isStatic=
GDTextChangeListener = (() => { const outer$GDGameLayer = this; return class extends TextChangeListener {
        
/*Static stuff is not allowed for TypeScript inner classes*//**/


    private readonly gameLayer: GDGameLayer;

 constructor (gameLayer: GDGameLayer){

            super();
        this.gameLayer= gameLayer;
    
}


    public onMeasure(){

                        if(!this.gameLayer!.centeredTextBox)
                        
                                    {
                                    this.gameLayer!.onMeasure();
    

                                    }
                                
}


}; })();
    readonly stringUtil: StringUtil = StringUtil.getInstance()!;

    readonly frameUtil: FrameUtil = FrameUtil.getInstance()!;

    private readonly scaleFactorFactory: ScaleFactorFactory = ScaleFactorFactory.getInstance()!;

    readonly SCALE_FACTOR: number = this.scaleFactorFactory!.DEFAULT_SCALE_FACTOR;

    readonly SCALE_FACTOR2: number = this.SCALE_FACTOR *2 | 0;

    readonly quarterWidth: number = (this.getHalfWidth()>>1) -1;

    readonly quarterHeight: number = (this.getHalfHeight()>>1) -1;

    readonly combatBaseBehaviorP: CombatBaseBehavior;

    readonly initIndexedAnimationInterfaceArrayP: IndexedAnimation[];

    indexedAnimationInterfaceArrayP: IndexedAnimation[] = NullIndexedAnimationFactory.NULL_INDEXED_ANIMATION_ARRAY;

    private readonly resetAnimationBehavior: ResetAnimationBehavior;

    readonly velocityInterface: VelocityProperties;

    realX: number= 0;

    realY: number= 0;

    private readonly dimensionalBehavior: GDTwodBehavior;

    readonly gameLayerList: BasicArrayList;

    readonly gameLayerDestroyedList: BasicArrayList;

    readonly behaviorList: BasicArrayList;

    public readonly rectangleArrayOfArrays: Rectangle[][];

    public readonly linkedGDGameLayerList: BasicArrayList = new BasicArrayListD();

    public tileSurfaces: number[] = GDGameLayer.NO_TILE_SURFACES;

    private spriteMask: GDGameLayer = this;

    private maskSource: boolean= false;

    private assignment: number= 0;

    private maskAssignment: number= 0;

    public clipToSprite(source: GDGameLayer, anchorX: number, anchorY: number){

                        if(source == this)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return ;
    

                                    }
                                
this.spriteMask= source;
    
this.maskAssignment= source.assignment;
    
source.maskSource= true;
    
source.gdObject!.maskAnchorX= anchorX;
    
source.gdObject!.maskAnchorY= anchorY;
    
}


    public bitmapText: GDBitmapText = GDBitmapText.EMPTY;

    public rectanglePath: GDRectanglePath = GDRectanglePath.EMPTY;

    public strokeSurface: GDStrokeSurface = GDStrokeSurface.EMPTY;
initPathDrawing(...args: any[]): any {
   
   
    if (args.length === 5 && typeof args[0] === 'boolean' && typeof args[1] === 'number' && typeof args[2] === 'number' && typeof args[3] === 'number' && typeof args[4] === 'boolean') return this.initPathDrawing$overload2(args[0], args[1], args[2], args[3], args[4]);
   
    if (args.length === 4 && typeof args[0] === 'boolean' && typeof args[1] === 'number' && typeof args[2] === 'number' && typeof args[3] === 'number') return this.initPathDrawing$overload1(args[0], args[1], args[2], args[3]);
   
   throw new TypeError('No matching overload: initPathDrawing'); }
  
    public initPathDrawing$overload1(absolute: boolean, fill: number, outline: number, thickness: number){
this.initPathDrawing$overload2(absolute, fill, outline, thickness, true);
    
}


    public initPathDrawing$overload2(absolute: boolean, fill: number, outline: number, thickness: number, clearBetweenFrames: boolean){

    let drawing: GDPrimitiveDrawing = new GDPrimitiveDrawing();;
    
drawing.clearBetweenFrames= clearBetweenFrames;
    
drawing.absolute= absolute;
    
drawing.color(true, fill);
    
drawing.color(false, outline);
    
drawing.outlineSize= thickness;
    
this.primitiveDrawing= drawing;
    
}


    public initRectanglePath(width: number, height: number, horizontal: number, vertical: number, clockwise: boolean, corner: string, easing: string){
this.rectanglePath= new GDRectanglePath(this, width, height, horizontal, vertical, clockwise, corner, easing);
    
}


    public abilities: GDAbilityBar = GDAbilityBar.EMPTY;

                //@Throws(Exception.constructor)
            
    public initAbilityBar(atlas: string, names: string, width: number, height: number, x: number, y: number, size: number, spacing: number, vertical: boolean, keys: boolean){
this.abilities= new GDAbilityBar(atlas, names, width, height, x, y, size, spacing, vertical, keys);
    
this.gdObject!.updateSize(width, height);
    
this.setWidth(width);
    
this.setHeight(height);
    
}


    private score_: number= 0.0;

    public viewControl: GDViewControl = GDViewControl.EMPTY;

    public control(): GDViewControl{

                        if(this.viewControl == GDViewControl.EMPTY)
                        
                                    {
                                    this.viewControl= new GDViewControl();
    

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.viewControl;
    
}


    public field: GDMarchingField = GDMarchingField.EMPTY;

    public fieldMask: GDMarchingField = GDMarchingField.EMPTY;

    public initField(width: number, height: number, cellWidth: number, cellHeight: number){
this.field= new GDMarchingField(width, height, cellWidth, cellHeight);
    
}


    private barMaximum: number= 0;

    private barValue_: number= 0.0;

                //@Throws(Exception.constructor)
            
    public initResourceBar(maximum: number, value: number){
this.barMaximum= maximum;
    
this.setBarValue(value);
    
}


    public barValue(): number{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.barValue_;
    
}


                //@Throws(Exception.constructor)
            
    public setBarValue(value: number){
this.barValue_= Math.max(0, Math.min(value, this.barMaximum));
    

    let frame: number = jr$l2i(jr$d2l(Math.round(this.barValue_)));;
    

                        if(this.gdObject!.setAnimationByIndex(frame))
                        
                                    {
                                    this.resetAnimation();
    

                                    }
                                
}


    public score(): number{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.score_;
    
}


    public setScore(value: number){
this.score_= value;
    
this.bitmapText!.setText("@" +((value == jr$d2l(value) ? (jr$d2l(value)).toString() : value.toString())));
    
}


                //@Throws(Exception.constructor)
            
    public initScore(asset: string, metrics: string, width: number, height: number, rgb: number, value: number){
this.initBitmapText(asset, metrics, 1.0, 0, 0xffffff, "");
    
this.bitmapText!.colorGlyphs("0123456789-.", rgb);
    
this.gdObject!.updateSize(width, height);
    
this.setWidth(width);
    
this.setHeight(height);
    
this.setScore(value);
    
}


    public scrollView: GDScrollView = GDScrollView.EMPTY;

    public buttonEffect: GDButtonEffect = GDButtonEffect.EMPTY;

                //@Throws(Exception.constructor)
            
    public initScrollView(asset: string, width: number, height: number, track: number, thumb: number){
this.scrollView= new GDScrollView(asset, width, height, track, thumb);
    
this.gdObject!.updateSize(width, height);
    
this.setWidth(width);
    
this.setHeight(height);
    
}


    private styledText: GDRichText = GDRichText.NONE;

    public textStyle(): GDRichText{

                        if(this.styledText == GDRichText.NONE)
                        
                                    {
                                    this.styledText= new GDRichText();
    

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.styledText;
    
}


    public setTextGeometry(width: number, height: number){
this.gdObject!.updateSize(width, height);
    
this.setWidth(width);
    
this.setHeight(height);
    
}


                //@Throws(Exception.constructor)
            
    public initBitmapText(image: string, metrics: string, scale: number, wrap: number, tint: number, initial: string){

                        if(this.bitmapText == GDBitmapText.EMPTY)
                        
                                    {
                                    this.bitmapText= new GDBitmapText(image, metrics, scale, wrap, tint, initial);
    

                                    }
                                
}


    public pathOverlay: GDPathMotion = GDPathMotion.EMPTY;

    public emitters: GDParticleEmitter[] = GDGameLayer.NO_EMITTERS;

    public tiledImage: boolean= false;

    private mirrored: boolean= false;

                //@Throws(Exception.constructor)
            
    public reflect(source: GDGameLayer, x: number, y: number, opacity: number){
this.mirrored= true;
    

    let original: GDObject = source.gdObject;;
    
this.gdObject!.zOrder= original.zOrder -1 | 0;
    
this.setPosition(x, y, this.gdObject!.zOrder);
    
this.gdObject!.opacity= jr$fround(Math.max(0, Math.min(255, opacity)));
    
this.gdObject!.scaleX= original.scaleX;
    

                        if(original.animation < this.initIndexedAnimationInterfaceArrayP!.length)
                        
                                    {
                                    this.gdObject!.animation= original.animation;
    
this.initIndexedAnimationInterfaceArrayP[original.animation]!.setFrame(source.initIndexedAnimationInterfaceArrayP[original.animation]!.getFrame());
    

                                    }
                                
this.gdObject!.setAngle$overload2((( -original.Angle$overload2()) << 16 >> 16), this);
    
this.updateGDObject(0);
    
}


    private unitWidth: number= 0;

    private fullWidth: number= 0;

    public configureUnits(unitWidth: number, width: number, height: number){

                        if(this.unitWidth == 0)
                        
                                    {
                                    this.unitWidth= unitWidth;
    
this.fullWidth= width;
    
this.gdObject!.updateSize(width, height);
    

                                    }
                                
}


    public setUnits(value: number){

                        if(this.unitWidth > 0)
                        
                                    {
                                    this.gdObject!.updateSize(jr$d2i(Math.max(0, Math.min(this.fullWidth, value *this.unitWidth))), this.gdObject!.height);
    

                                    }
                                
}


    private panelMargins: number[] = [];

    private panelTiled: boolean= false;

    public configurePanel(left: number, top: number, right: number, bottom: number, tiled: boolean){

                        if(this.panelMargins!.length == 0)
                        
                                    {
                                    this.panelMargins= [left,top,right,bottom];
    
this.panelTiled= tiled;
    

                                    }
                                
}


    public textureOffsetX: number= 0.0;

    public textureOffsetY: number= 0.0;

    public worldImage: GDWorldImage[] = GDGameLayer.NO_WORLD_IMAGE;

    public recolorizer: GDRecolorizer = GDRecolorizer.EMPTY;

    public skeleton: GDSkeletalSprite = GDSkeletalSprite.EMPTY;

    public tiledScene: GDTiledScene = GDTiledScene.EMPTY;

    public grid: GDMutableGrid = GDMutableGrid.EMPTY;

                //@Throws(Exception.constructor)
            
    public initGrid(image: string, atlas: string, columns: number, rows: number, size: number, cells: string, solid: string){
this.worldImage= [
new GDWorldImage(image)
                                                ];
    
this.grid= new GDMutableGrid(this, atlas, columns, rows, size, cells, solid);
    
}


                //@Throws(Exception.constructor)
            
    public initTiledScene(image: string, map: string, mode: string, index: number, fps: number, speed: number){
this.worldImage= [
new GDWorldImage(image)
                                                ];
    
this.tiledScene= new GDTiledScene(map, mode, index, fps, speed);
    
}


    private pathFrame_: boolean= false;

    private pathOriginX: number= 0.0;

    private pathOriginY: number= 0.0;

    private hasPathBox_: boolean= false;

    private pathLeft: number= 0.0;

    private pathTop: number= 0.0;

    private pathRight: number= 0.0;

    private pathBottom: number= 0.0;

    public pathBox(x1: number, y1: number, x2: number, y2: number){

    let sx: number = Math.abs(this.gdObject!.scaleX)!;;
    

    let sy: number = Math.abs(this.gdObject!.scaleY)!;;
    
this.pathLeft= (Math.min(x1, x2) -this.pathOriginX) *sx;
    
this.pathTop= (Math.min(y1, y2) -this.pathOriginY) *sy;
    
this.pathRight= (Math.max(x1, x2) -this.pathOriginX) *sx;
    
this.pathBottom= (Math.max(y1, y2) -this.pathOriginY) *sy;
    
this.hasPathBox_= true;
    
}


    public hasPathBox(): boolean{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.hasPathBox_ && this.gdObject!.Angle$overload2() == 0;
    
}


    public pathContact(other: GDGameLayer): boolean{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.getXP() +this.pathRight >= other.getXP() +other.pathLeft && other.getXP() +other.pathRight >= this.getXP() +this.pathLeft && this.getYP() +this.pathBottom >= other.getYP() +other.pathTop && other.getYP() +other.pathBottom >= this.getYP() +this.pathTop;
    
}


    public hasPathOrigin(): boolean{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.pathFrame_ && (this.pathOriginX != 0 || this.pathOriginY != 0);
    
}


    public spriteOriginX(): number{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return jr$l2i(jr$d2l(Math.round(this.pathOriginX *Math.abs(this.gdObject!.scaleX))));
    
}


    public spriteOriginY(): number{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return jr$l2i(jr$d2l(Math.round(this.pathOriginY *Math.abs(this.gdObject!.scaleY))));
    
}


    public pathContains(x: number, y: number): boolean{

    let sx: number = Math.abs(this.gdObject!.scaleX)!;;
    

    let sy: number = Math.abs(this.gdObject!.scaleY)!;;
    

    let dx: number = (x -this.getXP() | 0) +this.pathOriginX *sx;;
    

    let dy: number = (y -this.getYP() | 0) +this.pathOriginY *sy;;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return dx >= 0 && dx < this.gdObject!.width *sx && dy >= 0 && dy < this.gdObject!.height *sy;
    
}


    public pathFrame(frame: GDWorldImage[], originX: number, originY: number){
this.hasPathBox_= false;
    
this.worldImage= frame;
    
this.pathFrame_= true;
    
this.pathOriginX= originX;
    
this.pathOriginY= originY;
    
}


    private sliderAngle: number= 0;

    public setSliderAngle(angle: number){
this.sliderAngle= (GDCameraProjection.getInstance()!.supportsSliderRotation() ? angle : 0);
    
}


    public sliderCoordinate(x: number, y: number, horizontal: boolean): number{

                        if(this.sliderAngle == 0)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return (horizontal ? x : y);
    

                                    }
                                

    let centerX: number = (this.getXP() +this.getX2() | 0) *0.5;;
    

    let centerY: number = (this.getYP() +this.getY2() | 0) *0.5;;
    

    let angle: number = Math.toRadians(this.sliderAngle)!;;
    

    let dx: number = x -centerX;;
    

    let dy: number = y -centerY;;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return jr$l2i(jr$d2l(Math.round((horizontal ? centerX +dx *Math.cos(angle) +dy *Math.sin(angle) : centerY -dx *Math.sin(angle) +dy *Math.cos(angle)))));
    
}


    public viewOriginX: number= 0;

    public renderView: GDRenderView = GDRenderView.EMPTY;

    public lightMap: GDLightMap = GDLightMap.NONE;

    public selector: GDLevelSelector = GDLevelSelector.NONE;

                //@Throws(Exception.constructor)
            
    public initSelector(resource: string, total: number, unlocked: number, showStars: boolean, positions: number[]){

                        if(this.selector == GDLevelSelector.NONE)
                        
                                    {
                                    this.selector= new GDLevelSelector(resource, total, unlocked, showStars, positions);
    

                                    }
                                
}


    public minimap: GDMinimap = GDMinimap.NONE;

    public chatBubble: GDChatBubble = GDChatBubble.NONE;

    public beginMap(follow: boolean, round: boolean, rotate: boolean, padding: number, range: number, speed: number, left: number, top: number, areaWidth: number, areaHeight: number, shiftX: number, shiftY: number, elapsed: number){

                        if(this.minimap == GDMinimap.NONE)
                        
                                    {
                                    this.minimap= new GDMinimap();
    

                                    }
                                
this.minimap.begin(this, follow, round, rotate, padding, range, speed, left, top, areaWidth, areaHeight, shiftX, shiftY, elapsed);
    
}


    public viewOriginY: number= 0;

    public viewZoom: number = 1.0;

    private readonly spriteRasterWidth: number= 0;

    private readonly spriteRasterHeight: number= 0;

    private projectWidth: boolean= false;

    public titleMenu: GDTitleMenu = GDTitleMenu.EMPTY;

    public upgradePicker: GDUpgradePicker = GDUpgradePicker.EMPTY;

    public gamepadTester: GDGamepadTester[] = GDGamepadTester.NONE;

    public weaponHud: GDWeaponHud = GDWeaponHud.EMPTY;

    public characterSelector: GDCharacterSelector = GDCharacterSelector.EMPTY;

    public questPanel: GDQuestUI.Panel = GDQuestUI.Panel.EMPTY;

    public configureCharacterSelector(labels: string[], bounds: number[], animations: string[][]){
this.gdObject!.updateSize(bounds[0]!, bounds[1]!);
    
this.updateSize();
    
this.characterSelector= new GDCharacterSelector(labels, bounds, animations);
    
}


    public configureWeaponHud(width: number, height: number, hotkeys: boolean){
this.gdObject!.width= width;
    
this.gdObject!.height= height;
    
this.weaponHud= new GDWeaponHud(width, height, hotkeys);
    
}


    public gameOverDialog: GDGameOverDialog = GDGameOverDialog.EMPTY;

    public dialogueBox: GDDialogueBox = GDDialogueBox.EMPTY;

    public transition: GDFlashTransition[] = GDFlashTransition.NONE;

    public configureUpgradePicker(title: string, subtitle: string, rerollText: string, rerolls: number, spacing: number, pause: boolean, darken: boolean, escape: boolean){
this.upgradePicker= new GDUpgradePicker(title, subtitle, rerollText, rerolls, spacing, pause, darken, escape);
    
}


    public dialog: GDSettingsDialog = GDSettingsDialog.EMPTY;

    public shop: GDShopDialog = GDShopDialog.EMPTY;

    public floatingLabel: string = "";

    public sceneLayerVisible: boolean = true;

    public gdObject: GDObject;

    public primitiveDrawing: Animation;

    scalableProcessor: ScalableBaseProcessor = ScalableBaseProcessor.getInstance()!;

    moveProcessor: Processor = new this.MoveProcessor(this);

    processor: Processor = this.moveProcessor;

    public velocityBehavior: VelocityBehaviorBase = DragVelocityBehavior.instance;

    private centeredTextBox: boolean= false;

    public configureCenteredText(width: number, height: number){
this.centeredTextBox= true;
    
this.gdObject!.width= width;
    
this.gdObject!.height= height;
    
this.updateSize();
    
}


    public hitTop(): number{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.getYP() -((this.centeredTextBox ? (this.gdObject!.height /2 | 0) : 0)) | 0;
    
}


    public hitBottom(): number{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.getY2() -((this.centeredTextBox ? (this.gdObject!.height /2 | 0) : 0)) | 0;
    
}


                //@Throws(Exception.constructor)
            
    public configureTextBackdrop(resource: string){
GDCameraProjection.getInstance()!.textBackdrop(this, resource);
    
}


    private textChangeListener: TextChangeListener = new this.GDTextChangeListener(this);

public constructor (primitiveDrawing: Animation, gameLayerList: BasicArrayList, gameLayerDestroyedList: BasicArrayList, behaviorList: BasicArrayList, velocityInterface: VelocityProperties, remoteInfo: RemoteInfo, groupInterface: Group[], gdName: string, animationInterfaceFactoryInterfaceArray: AnimationInterfaceFactoryInterface[], proceduralAnimationInterfaceFactoryInterfaceArray: BasicAnimationInterfaceFactoryInterface[], layerInfo: Rectangle, rectangleArrayOfArrays: Rectangle[][], viewPosition: ViewPosition, gdObject: GDObject, animationBehavior: GDAnimationBehaviorBase, rotationAdjustment: boolean){
            super(remoteInfo, groupInterface, gdName, layerInfo, viewPosition);
                    

                            //For kotlin this is before the body of the constructor.
                    
this.primitiveDrawing= primitiveDrawing;
    
this.gameLayerList= gameLayerList;
    
this.gameLayerDestroyedList= gameLayerDestroyedList;
    
this.behaviorList= behaviorList;
    
this.gdObject= gdObject;
    
this.animationPaused= false;
    
this.projectWidth= false;
    
this.velocityInterface= velocityInterface;
    
this.initPositionXYZ(this.gdObject!.xP, this.gdObject!.yP, this.gdObject!.zOrder);
    
this.initPosition();
    
this.worldImage= gdObject!.sharedFrame;
    

    let factories: AnimationInterfaceFactoryInterface[] = (this.worldImage!.length == 0 ? animationInterfaceFactoryInterfaceArray : GDGameLayer.SHARED_FRAME_FACTORY);;
    

    let size: number = factories.length
                ;;
    

    let spriteProjection: GDCameraProjection = GDCameraProjection.getInstance()!;;
    

    let rasterLimit: number = (AndroidUtil.isAndroid() ? GDGameLayer.MAX_ANDROID_SPRITE_EDGE : 2.147483647E9);;
    

    let targetWidth: number = this.gdObject!.Width(NullGraphics.NULL_GRAPHICS)!;;
    

    let targetHeight: number = this.gdObject!.Height(NullGraphics.NULL_GRAPHICS)!;;
    

    let longestSide: number = Math.max(targetWidth, targetHeight)!;;
    

                        if(longestSide > rasterLimit && targetWidth > 0 && targetHeight > 0)
                        
                                    {
                                    this.spriteRasterWidth= Math.max(1, jr$l2i(jr$ldiv(jr$lmul(targetWidth, rasterLimit), longestSide)));
    
this.spriteRasterHeight= Math.max(1, jr$l2i(jr$ldiv(jr$lmul(targetHeight, rasterLimit), longestSide)));
    

                                    }
                                
                        else {
                            this.spriteRasterWidth= 0;
    
this.spriteRasterHeight= 0;
    

                        }
                            




                        for (
    let index: number = 0;index < size; index++)
        {

    let animationName: string = this.gdObject!.getAnimationFromIndex(index)!;;
    

    let scaleProperties: ScaleProperties = new ScaleProperties();;
    
scaleProperties!.scaleX= jr$fround(this.gdObject!.initScaleX *this.gdObject!.customScale);
    
scaleProperties!.scaleY= jr$fround(this.gdObject!.initScaleY *this.gdObject!.customScale);
    
scaleProperties!.scaleWidth= (this.spriteRasterWidth > 0 ? this.spriteRasterWidth : targetWidth);
    
scaleProperties!.scaleHeight= (this.spriteRasterHeight > 0 ? this.spriteRasterHeight : targetHeight);
    

                        if(this.spriteRasterWidth == 0 && animationName != StringUtil.getInstance()!.EMPTY_STRING && animationName!.indexOf(GDGameLayer.HACK_ANIMATION_NAME) >= 0)
                        
                                    {
                                    scaleProperties!.shouldScale= true;
    

                                    }
                                

                        if(!(factories[index]! instanceof CustomTextBoxIndexedAnimationFactory))
                        
                                    {
                                    factories[index]!.setInitialScale(scaleProperties);
    

                                    }
                                
}

this.initIndexedAnimationInterfaceArrayP= animationBehavior!.init(this.gdObject, factories);
    

                        for (const animation of this.initIndexedAnimationInterfaceArrayP)
        {
spriteProjection!.prepareSprite(animation);
    
}

this.setIndexedAnimationInterfaceArray(this.initIndexedAnimationInterfaceArrayP);
    

                        if(this.initIndexedAnimationInterfaceArrayP[0]!.getSize() >= 90 && rotationAdjustment)
                        
                                    {
                                    this.resetAnimationBehavior= ResetRotationAnimationBehavior.getInstance();
    

                                    }
                                
                        else {
                            this.resetAnimationBehavior= ResetAnimationBehavior.getInstance();
    

                        }
                            
animationBehavior!.add(this);
    

    let dimensionalBehavior: GDTwodBehavior;;
    

                        if(this.initIndexedAnimationInterfaceArrayP!.length > 0 && this.initIndexedAnimationInterfaceArrayP[0]!.isThreed())
                        
                                    {
                                    dimensionalBehavior= new GDThreedBehavior(animationBehavior, this.initIndexedAnimationInterfaceArrayP as RotationAnimation[]);
    

                                    }
                                
                        else {
                            dimensionalBehavior= new GDTwodBehavior(animationBehavior);
    

                        }
                            
this.dimensionalBehavior= dimensionalBehavior;
    
this.combatBaseBehaviorP= new CombatBaseBehavior(DamageableBaseBehavior.getInstance(), new GDDestroyableSimpleBehavior(this));
    
this.dimensionalBehavior!.reset(this, gdObject);
    
this.rectangleArrayOfArrays= rectangleArrayOfArrays;
    
}


    public hasCollisionMask(): boolean{

                        if(this.rectangleArrayOfArrays != 
                                    null
                                 && this.rectangleArrayOfArrays!.length > 0 && this.rectangleArrayOfArrays[0]!.length > 0)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return true;
    

                                    }
                                
                        else {
                            


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return false;
    

                        }
                            
}


                //@Throws(Exception.constructor)
            
    public setGDObject(gdObject: Object){
this.assignment= this.assignment +1 | 0;
    
this.gamepadTester= GDGamepadTester.NONE;
    
this.strokeSurface= GDStrokeSurface.EMPTY;
    

                        if(this.skeleton != GDSkeletalSprite.EMPTY)
                        
                                    {
                                    this.skeleton= GDSkeletalSprite.EMPTY;
    
this.worldImage= GDGameLayer.NO_WORLD_IMAGE;
    

                                    }
                                
this.spriteMask= this;
    
this.maskSource= false;
    

    let size: number = this.initIndexedAnimationInterfaceArrayP!.length
                ;;
    




                        for (
    let index: number = 0;index < size; index++)
        {
this.resetFrameTime(this.initIndexedAnimationInterfaceArrayP[index]!);
    
this.initIndexedAnimationInterfaceArrayP[index]!.setFrame(this.frameUtil!.getFrameForAngle(0, 1));
    
}

gdObject!.angleP= this.gdObject!.angleP;
    
this.dimensionalBehavior!.getAnimationBehavior()!.setAnimationArray(this.initIndexedAnimationInterfaceArrayP);
    
this.setIndexedAnimationInterfaceArray(this.initIndexedAnimationInterfaceArrayP);
    
this.dimensionalBehavior!.reset(this, gdObject);
    
this.gdObject= gdObject;
    
this.animationPaused= false;
    
this.projectWidth= false;
    
this.recolorizer= GDRecolorizer.EMPTY;
    
this.mirrored= false;
    
this.emitters= GDGameLayer.NO_EMITTERS;
    
this.initPositionXYZ(this.gdObject!.xP, this.gdObject!.yP, this.gdObject!.zOrder);
    
this.initPosition();
    
this.setDestroyed(false);
    
}


                //@Throws(Exception.constructor)
            
    public set(gl: GL){

    let size: number = this.initIndexedAnimationInterfaceArrayP!.length
                ;;
    

    let openGLSurfaceChangedInterface: OpenGLSurfaceChangedInterface;;
    




                        for (
    let index: number = 0;index < size; index++)
        {
openGLSurfaceChangedInterface= this.initIndexedAnimationInterfaceArrayP[index]! as OpenGLSurfaceChangedInterface;
    
openGLSurfaceChangedInterface!.set(gl);
    
}

}


    public getVelocityProperties(): VelocityProperties{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.velocityInterface;
    
}


    public setRotation(angleAdjustment: number){
this.dimensionalBehavior!.getAnimationBehavior()!.setRotation(this, angleAdjustment);
    
}


    getInitIndexedAnimationInterfaceArray(): IndexedAnimation[]{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.initIndexedAnimationInterfaceArrayP;
    
}


    setIndexedAnimationInterfaceArray(animationInterface: IndexedAnimation[]){
this.indexedAnimationInterfaceArrayP= animationInterface;
    
}


    public getIndexedAnimationInterfaceArray(): IndexedAnimation[]{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.indexedAnimationInterfaceArrayP;
    
}


    public getIndexedAnimationInterface(): IndexedAnimation{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.indexedAnimationInterfaceArrayP[this.gdObject!.animation]!;
    
}


    public getCombatBaseBehavior(): CombatBaseBehavior{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.combatBaseBehaviorP;
    
}


                //@Throws(Exception.constructor)
            
    public damage(damage: number, damageType: number){
this.combatBaseBehaviorP!.getDamageableBaseBehavior()!.damage(damage, damageType);
    
}


                //@Throws(Exception.constructor)
            
    public getDamage(damageType: number): number{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.combatBaseBehaviorP!.getDamageableBaseBehavior()!.getDamage(damageType);;
    
}


                //@Throws(Exception.constructor)
            
    public isDestroyed(): boolean{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.combatBaseBehaviorP!.getDestroyableBaseBehavior()!.isDestroyed();;
    
}


                //@Throws(Exception.constructor)
            
    public setDestroyed(destroyed: boolean){
this.gameLayerList!.remove(this);
    
this.gameLayerDestroyedList!.add(this);
    
this.combatBaseBehaviorP!.getDestroyableBaseBehavior()!.setDestroyed(destroyed);
    
}


    public move(){

    let velocityX: number = this.velocityInterface!.getVelocityXBasicDecimalP()!.getUnscaled()!;;
    

    let velocityY: number = this.velocityInterface!.getVelocityYBasicDecimalP()!.getUnscaled()!;;
    
this.realX= jr$ladd(this.realX, velocityX);
    
this.realY= jr$ladd(this.realY, velocityY);
    

    let scaleFactorValue: number = this.scaleFactorFactory!.DEFAULT_SCALE_VALUE;;
    

    let x: number = jr$l2i(jr$ldiv(this.realX, scaleFactorValue));;
    

    let y: number = jr$l2i(jr$ldiv(this.realY, scaleFactorValue));;
    
super.setPosition(x, y, this.z);
    
}


    public isMovingX(): number{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return (jr$div(this.velocityInterface!.getVelocityXBasicDecimalP()!.getScaled(), this.SCALE_FACTOR));
    
}


    public isMovingY(): number{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return (jr$div(this.velocityInterface!.getVelocityYBasicDecimalP()!.getScaled(), this.SCALE_FACTOR));
    
}


    public setPosition(x: number, y: number, z: number){
super.setPosition(x, y, z);
    

    let scaleFactorValue: number = ScaleFactorFactory.getInstance()!.DEFAULT_SCALE_VALUE;;
    
this.realX= jr$imul(x, scaleFactorValue);
    
this.realY= jr$imul(y, scaleFactorValue);
    
}

AddForceUsingPolarCoordinates(...args: any[]): any {
   
   
    if (args.length === 3 && typeof args[0] === 'number' && typeof args[1] === 'number' && typeof args[2] === 'number') return this.AddForceUsingPolarCoordinates$overload1(args[0], args[1], args[2]);
   
    if (args.length === 3 && typeof args[0] === 'number' && typeof args[1] === 'number' && typeof args[2] === 'number') return this.AddForceUsingPolarCoordinates$overload2(args[0], args[1], args[2]);
   
   throw new TypeError('No matching overload: AddForceUsingPolarCoordinates'); }
  
    public AddForceUsingPolarCoordinates$overload1(angle: number, length: number, clearing: number){
this.AddForceUsingPolarCoordinates$overload2(jr$fround(angle), jr$fround(length), jr$fround(clearing));
    
}


    public AddForceUsingPolarCoordinates$overload2(angle: number, length: number, clearing: number){

    let adjustedAngle: number = (jr$d2i(angle) << 16 >> 16);;
    

        while(adjustedAngle > 359)
        {
adjustedAngle= (adjustedAngle -360) << 16 >> 16;
    
}


        while(adjustedAngle < 0)
        {
adjustedAngle= (adjustedAngle +360) << 16 >> 16;
    
}

this.gdObject!.forceAngle= adjustedAngle;
    
this.velocityInterface!.setVelocityi(jr$lmul(jr$d2l(length), this.SCALE_FACTOR2), adjustedAngle, 0);
    

                        if(clearing == 1)
                        
                                    {
                                    
                        if(this.processor == this.moveProcessor)
                        
                                    {
                                    this.processor= new this.MoveAndUpdateProcessor(this);
    

                                    }
                                

                                    }
                                
}


    public linearVelocityAngle(): number{

    let vx: number = this.getVelocityProperties()!.getVelocityXBasicDecimalP()!.getUnscaled()!;;
    

    let vy: number = this.getVelocityProperties()!.getVelocityYBasicDecimalP()!.getUnscaled()!;;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return jr$l2i(jr$d2l(Math.round(Math.toDegrees(Math.atan2(Number(vy), Number(vx))))));
    
}


    public StopForce(){
this.velocityInterface!.setVelocityi(0, 0, 0);
    
}

AddForce(...args: any[]): any {
   
   
    if (args.length === 2 && typeof args[0] === 'number' && !Number.isInteger(args[0]) && typeof args[1] === 'number' && !Number.isInteger(args[1])) return this.AddForce$overload1(args[0], args[1]);
   
    if (args.length === 2 && typeof args[0] === 'number' && Number.isInteger(args[0]) && typeof args[1] === 'number' && Number.isInteger(args[1])) return this.AddForce$overload2(args[0], args[1]);
   
   throw new TypeError('No matching overload: AddForce'); }
  
    public AddForce$overload1(x: number, y: number){
this.AddForce$overload2(jr$l2i(jr$d2l(Math.round(x))), jr$l2i(jr$d2l(Math.round(y))));
    
}


    public AddForce$overload2(x: number, y: number){
this.velocityInterface!.getVelocityXBasicDecimalP()!.setint(jr$imul(x, this.SCALE_FACTOR2));
    
this.velocityInterface!.getVelocityYBasicDecimalP()!.setint(jr$imul(y, this.SCALE_FACTOR2));
    
}


    private placementX: number= 0;

    private placementY: number= 0;

    private hasPlacement: boolean= false;

    public rememberPlacement(){
this.placementX= this.gdObject!.xP;
    
this.placementY= this.gdObject!.yP;
    
this.hasPlacement= true;
    
}


    public restorePlacement(){

                        if(this.titleMenu != GDTitleMenu.EMPTY)
                        
                                    {
                                    this.titleMenu!.reset(this);
    

                                    }
                                

                        if(this.upgradePicker != GDUpgradePicker.EMPTY)
                        
                                    {
                                    this.upgradePicker!.reset();
    

                                    }
                                

                        if(this.characterSelector != GDCharacterSelector.EMPTY)
                        
                                    {
                                    this.characterSelector!.reset();
    

                                    }
                                

                        if(this.gameOverDialog != GDGameOverDialog.EMPTY)
                        
                                    {
                                    this.gameOverDialog!.reset();
    

                                    }
                                

                        if(this.dialogueBox != GDDialogueBox.EMPTY)
                        
                                    {
                                    this.dialogueBox!.reset();
    

                                    }
                                
this.transition= GDFlashTransition.NONE;
    
this.textEntryActive= false;
    
this.textEntryValue= "";
    

                        if(this.dialog != GDSettingsDialog.EMPTY)
                        
                                    {
                                    this.dialog.reset(this);
    

                                    }
                                

                        if(this.shop != GDShopDialog.EMPTY)
                        
                                    {
                                    this.shop.reset(this);
    

                                    }
                                
this.floatingLabel= "";
    

                        if(this.hasPlacement)
                        
                                    {
                                    this.gdObject!.setX$overload2(this.placementX);
    
this.gdObject!.setY$overload2(this.placementY);
    
this.updatePosition();
    

                                    }
                                
}


    public updatePosition(){
this.setPosition(this.gdObject!.xP, this.gdObject!.yP, this.gdObject!.zOrder);
    
}


    public updateSize(){
this.setWidth(this.gdObject!.width);
    
this.setHeight(this.gdObject!.height);
    
}


                //@Throws(Exception.constructor)
            
    public process(timeDelta: number){
this.processor.processt(timeDelta);
    
}


    public updateGDObject(timeDelta: number){
this.gdObject!.setX$overload2(this.x);
    
this.gdObject!.setY$overload2(this.y);
    
this.updateRotation(timeDelta);
    

    let opacity: number = jr$d2i(this.gdObject!.opacity);;
    

                        if(opacity < 0)
                        
                                    {
                                    opacity= 0;
    

                                    }
                                

    let size: number = this.initIndexedAnimationInterfaceArrayP!.length
                ;;
    




                        for (
    let index: number = 0;index < size; index++)
        {
this.initIndexedAnimationInterfaceArrayP[index]!.setAlpha(opacity);
    
this.scalableProcessor!.process(this, this.initIndexedAnimationInterfaceArrayP[index]!);
    

                        if(this.gdObject!.basicColor != BasicColorFactory.getInstance()!.NULL_COLOR)
                        
                                    {
                                    this.initIndexedAnimationInterfaceArrayP[index]!.changeBasicColor(this.gdObject!.basicColor);
    

                                    }
                                
}

}


                //@Throws(Exception.constructor)
            
    public hasAnimationEnded(): boolean{

    let current: IndexedAnimation = this.initIndexedAnimationInterfaceArrayP[this.gdObject!.animation]!;;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return GDIndividualAnimationBehavior.hasAnimationEnded(current);;
    
}


    resetFrameTime(animation: IndexedAnimation){

                        if(animation.getAnimationBehavior() instanceof IndexedAnimationBehavior)
                        
                                    {
                                    
    let behavior: IndexedAnimationBehavior = animation.getAnimationBehavior() as IndexedAnimationBehavior;;
    
behavior.elapsedTime= 0;
    

                                    }
                                
}


    private timedAnimation: number =  -1;

    public animationPaused: boolean= false;

    private pausedFrame: number= 0;

    public pauseAnimation(){
this.pausedFrame= this.getIndexedAnimationInterface()!.getFrame();
    
this.animationPaused= true;
    
}


    public changeFrame(frame: number){
this.getIndexedAnimationInterface()!.setFrame(frame);
    
this.pausedFrame= frame;
    
}


    private singleFrameElapsed: number= 0;

    private singleFrameDuration: number= 0;

    public advanceSingleFrame(delta: number, duration: number){

                        if(this.timedAnimation != this.gdObject!.animation)
                        
                                    {
                                    this.timedAnimation= this.gdObject!.animation;
    
this.singleFrameElapsed= 0;
    

                                    }
                                
this.singleFrameDuration= duration;
    

                        if(!this.animationPaused && duration >= 0 && this.singleFrameElapsed < duration)
                        
                                    {
                                    this.singleFrameElapsed= jr$ladd(this.singleFrameElapsed, jr$d2l(Math.round(Number(delta) *Math.abs(this.gdObject!.timeScale))));
    

                                    }
                                
}


                //@Throws(Exception.constructor)
            
    public singleFrameEnded(): boolean{

                        if(this.timedAnimation != this.gdObject!.animation)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return false;
    

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.singleFrameDuration >= 0 && this.singleFrameElapsed >= this.singleFrameDuration;
    
}


    public resetAnimation(){
this.pausedFrame= 0;
    
this.timedAnimation=  -1;
    
this.resetFrameTime(this.initIndexedAnimationInterfaceArrayP[this.gdObject!.animation]!);
    
this.resetAnimationBehavior!.resetAnimation(this.indexedAnimationInterfaceArrayP, this.gdObject!.animation);
    
}


                //@Throws(Exception.constructor)
            
    public animate(timeDelta: number){
this.velocityBehavior!.reduce(this.velocityInterface, 30, 100);
    

                        if(this.gdObject!.video != GDVideoTimeline.EMPTY)
                        
                                    {
                                    
    let clip: GDVideoTimeline = this.gdObject!.video;;
    
clip.advance(timeDelta);
    
this.gdObject!.animation= clip.strip();
    
this.changeFrame(clip.offset());
    

                                    }
                                
                             else 
                        if(this.animationPaused)
                        
                                    {
                                    
    let current: IndexedAnimation = this.getIndexedAnimationInterface()!;;
    

                        if(current.getFrame() != this.pausedFrame && this.pausedFrame >= 0 && this.pausedFrame < current.getSize())
                        
                                    {
                                    current.setFrame(this.pausedFrame);
    

                                    }
                                

                                    }
                                
                        else {
                            this.dimensionalBehavior!.getAnimationBehavior()!.animate(this.gdObject, this.initIndexedAnimationInterfaceArrayP, timeDelta);
    

                        }
                            
this.primitiveDrawing!.nextFrame();
    
}


    public updateRotation(timeDelta: number){
this.dimensionalBehavior!.updateRotation(this, timeDelta);
    
}


    public setScaleWidth(value: number){
this.gdObject!.scaleX= value;
    
this.projectWidth= GDCameraProjection.getInstance()!.supportsWidthScale() && this.scalableProcessor == ScalableBaseProcessor.getInstance();
    

                        if(!this.projectWidth)
                        
                                    {
                                    this.setScalable();
    
this.updateGDObject(0);
    

                                    }
                                
this.updateSize();
    
}


    public setScalable(){
this.projectWidth= false;
    

                        if(this.scalableProcessor == ScalableBaseProcessor.getInstance())
                        
                                    {
                                    
    let size: number = this.initIndexedAnimationInterfaceArrayP!.length
                ;;
    




                        for (
    let index: number = 0;index < size; index++)
        {
this.initIndexedAnimationInterfaceArrayP[index]!.setMaxScale(5.0, 5.0);
    
}


                                    }
                                
this.scalableProcessor= ScalableProcessor.getInstance();
    
}


                //@Throws(Exception.constructor)
            
    public isDestination(gdGameLayer: GDGameLayer): boolean{



                            throw new RuntimeException();
                    
}


                //@Throws(Exception.constructor)
            
    public AnimationFrameCount(): number{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.getIndexedAnimationInterface()!.getSize();;
    
}


    public paint(graphics: Graphics){
this.paintView(graphics, this.viewOriginX, this.viewOriginY, false);
    
}


    paintView(graphics: Graphics, originX: number, originY: number, captured: boolean){

                        if(this.maskSource)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return ;
    

                                    }
                                

    let source: GDGameLayer = this.spriteMask;;
    

                        if(source == this ||  !source.maskSource || source.assignment != this.maskAssignment)
                        
                                    {
                                    this.paintContents(graphics, originX, originY, captured);
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return ;
    

                                    }
                                

    let mask: GDObject = source.gdObject;;
    

    let width: number = Math.round(jr$fround(jr$fround(mask.width) *Math.abs(mask.scaleX)))!;;
    

    let height: number = Math.round(jr$fround(jr$fround(mask.height) *Math.abs(mask.scaleY)))!;;
    

                        if(width <= 0 || height <= 0)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return ;
    

                                    }
                                

    let x: number = source.getXP() -((captured ? originX : source.viewOriginX)) -jr$l2i(jr$d2l(Math.round(width *mask.maskAnchorX))) | 0;;
    

    let y: number = source.getYP() -((captured ? originY : source.viewOriginY)) -jr$l2i(jr$d2l(Math.round(height *mask.maskAnchorY))) | 0;;
    

    let clipX: number = graphics.getClipX()!;;
    

    let clipY: number = graphics.getClipY()!;;
    

    let clipWidth: number = graphics.getClipWidth()!;;
    

    let clipHeight: number = graphics.getClipHeight()!;;
    

    let projection: GDCameraProjection = GDCameraProjection.getInstance()!;;
    

    let saved: number = projection.clipViewport(graphics, x, y, width, height)!;;
    

 try { this.paintContents(graphics, originX, originY, captured);
    
 }
 finally { projection.restoreViewport(graphics, saved, clipX, clipY, clipWidth, clipHeight);
    
 }
}


    paintContents(graphics: Graphics, originX: number, originY: number, captured: boolean){

                        if(!this.sceneLayerVisible)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return ;
    

                                    }
                                

                        if(this.transition.length != 0)
                        
                                    {
                                    this.transition[0]!.paint(graphics);
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return ;
    

                                    }
                                

                        if(this.lightMap != GDLightMap.NONE)
                        
                                    {
                                    this.lightMap!.paint(graphics);
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return ;
    

                                    }
                                

                        if(this.chatBubble != GDChatBubble.NONE)
                        
                                    {
                                    this.chatBubble!.paint(graphics, this);
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return ;
    

                                    }
                                

 try { super.paintFirst(graphics);
    

    let viewPosition: ViewPositionBase = this.getViewPosition()!;;
    

    let x: number = viewPosition!.getX() -originX | 0;;
    

    let y: number = viewPosition!.getY() -originY | 0;;
    

                        if(this.strokeSurface != GDStrokeSurface.EMPTY)
                        
                                    {
                                    this.strokeSurface!.paint(graphics, x, y);
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return ;
    

                                    }
                                

                        if(!captured && this.renderView != GDRenderView.EMPTY && this.renderView!.paint(graphics, x, y, this.gdObject!.width, this.gdObject!.height))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return ;
    

                                    }
                                

    let zoom: number = (captured ? 1.0 : this.viewZoom);;
    

    let projection: GDCameraProjection = GDCameraProjection.getInstance()!;;
    

    let widthScale: number = (this.projectWidth ? Math.abs(this.gdObject!.scaleX) : 1.0);;
    

                        if(widthScale == 0)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return ;
    

                                    }
                                

    let spriteGraphics: Graphics = (widthScale == 1.0 ? graphics : projection.scaleWidth(graphics, widthScale, x));;
    

                        if(this.mirrored)
                        
                                    {
                                    projection.reflect(graphics, zoom, y, this.gdObject!.height);
    

                                    }
                                
                             else 
                        if(zoom != 1.0)
                        
                                    {
                                    projection.transform(graphics, zoom);
    

                                    }
                                

                        if(this.sliderAngle != 0)
                        
                                    {
                                    projection.rotateSlider(graphics, zoom, this.sliderAngle, (x +((this.getX2() -this.getXP() | 0) /2 | 0) | 0), (y +((this.getY2() -this.getYP() | 0) /2 | 0) | 0));
    

                                    }
                                

    let palette: GDRecolorizer = this.recolorizer;;
    

    let fade: boolean = this.gdObject!.opacity < 255 && ((palette == GDRecolorizer.EMPTY ? this.worldImage!.length == 0 : this.tiledImage || this.panelMargins!.length > 0));;
    

    let previousAlpha: number = (fade ? projection.beginOpacity(graphics, Math.max(0, jr$fround(this.gdObject!.opacity /255))) : 1);;
    

 try { 
                        if(this.field != GDMarchingField.EMPTY)
                        
                                    {
                                    this.field.paintFill(graphics);
    

                                    }
                                

                        if(this.fieldMask != GDMarchingField.EMPTY && this.worldImage!.length > 0)
                        
                                    {
                                    this.fieldMask!.paint(spriteGraphics, this.worldImage[0]!, x, y);
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return ;
    

                                    }
                                

                        if(this.emitters.length != 0)
                        
                                    {
                                    this.emitters[0]!.paint(graphics, x, y);
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return ;
    

                                    }
                                

                        if(this.pathOverlay != GDPathMotion.EMPTY)
                        
                                    {
                                    this.pathOverlay!.paint(this, graphics, x, y);
    

                                    }
                                

                        if(this.viewControl != GDViewControl.EMPTY)
                        
                                    {
                                    this.viewControl!.paint(graphics, x, y);
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return ;
    

                                    }
                                

                        if(this.dialogueBox != GDDialogueBox.EMPTY)
                        
                                    {
                                    this.dialogueBox!.paint(graphics, x, y, this.gdObject!.width, this.gdObject!.height);
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return ;
    

                                    }
                                

                        if(this.gameOverDialog != GDGameOverDialog.EMPTY)
                        
                                    {
                                    this.gameOverDialog!.paint(graphics, x, y, this.gdObject!.width, this.gdObject!.height);
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return ;
    

                                    }
                                

                        if(this.questPanel != GDQuestUI.Panel.EMPTY)
                        
                                    {
                                    this.questPanel!.paint(graphics, x, y);
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return ;
    

                                    }
                                

                        if(this.characterSelector != GDCharacterSelector.EMPTY)
                        
                                    {
                                    this.characterSelector!.paint(graphics, x, y);
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return ;
    

                                    }
                                

                        if(this.weaponHud != GDWeaponHud.EMPTY)
                        
                                    {
                                    this.weaponHud!.paint(graphics, x, y, Date.now());
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return ;
    

                                    }
                                

                        if(this.gamepadTester!.length > 0)
                        
                                    {
                                    this.gamepadTester[0]!.paint(graphics, this, x, y);
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return ;
    

                                    }
                                

                        if(this.upgradePicker != GDUpgradePicker.EMPTY)
                        
                                    {
                                    this.upgradePicker!.paint(graphics, x, y, this.gdObject!.width, this.gdObject!.height);
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return ;
    

                                    }
                                

                        if(this.abilities != GDAbilityBar.EMPTY)
                        
                                    {
                                    this.abilities.paint(graphics, x, y);
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return ;
    

                                    }
                                

                        if(this.buttonEffect != GDButtonEffect.EMPTY && this.buttonEffect!.paint(graphics, x, y))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return ;
    

                                    }
                                

                        if(this.scrollView != GDScrollView.EMPTY)
                        
                                    {
                                    this.scrollView!.paint(graphics, x, y);
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return ;
    

                                    }
                                

                        if(this.styledText != GDRichText.NONE && this.styledText!.paint(graphics, this, x, y))
                        
                                    {
                                    this.primitiveDrawing!.paintXY(graphics, x, y);
    

                                    }
                                
                             else 
                        if(this.worldImage!.length > 0 || palette != GDRecolorizer.EMPTY)
                        
                                    {
                                    
    let image: GDWorldImage = (palette == GDRecolorizer.EMPTY ? this.worldImage[0] : palette.frame(this.gdObject!.animation, this.getIndexedAnimationInterface()!.getFrame()));;
    

                        if(this.pathFrame_)
                        
                                    {
                                    
    let sx: number = Math.abs(this.gdObject!.scaleX)!;;
    

    let sy: number = Math.abs(this.gdObject!.scaleY)!;;
    
image.draw$overload1(graphics, (x -jr$l2i(jr$d2l(Math.round(this.pathOriginX *sx))) | 0), (y -jr$l2i(jr$d2l(Math.round(this.pathOriginY *sy))) | 0), this.gdObject!.Angle$overload2(), Math.round(jr$fround(jr$fround(this.gdObject!.width) *sx)), Math.round(jr$fround(jr$fround(this.gdObject!.height) *sy)));
    

                                    }
                                
                             else 
                        if(this.panelMargins!.length > 0)
                        
                                    {
                                    image.panel(graphics, x, y, this.gdObject!.width, this.gdObject!.height, this.panelMargins, this.panelTiled);
    

                                    }
                                
                             else 
                        if(this.tiledImage)
                        
                                    {
                                    image.tile(graphics, x, y, this.gdObject!.width, this.gdObject!.height, jr$d2i(Math.floor(this.textureOffsetX)), jr$d2i(Math.floor(this.textureOffsetY)), jr$d2i(this.gdObject!.opacity));
    

                                    }
                                
                        else {
                            
    let rgb: number = (this.gdObject!.basicColor == BasicColorFactory.getInstance()!.NULL_COLOR ? 0xffffff : this.gdObject!.basicColor!.intValue()&0xffffff);;
    

    let opacity: number = Math.max(0, Math.min(255, jr$d2i(this.gdObject!.opacity)))!;;
    

                        if(this.worldImage == this.gdObject!.sharedFrame && this.worldImage!.length > 0 && palette == GDRecolorizer.EMPTY && rgb == 0xffffff && opacity == 255 && this.gdObject!.Angle$overload2() == 0 && this.gdObject!.width == image.getSource()!.getWidth() && this.gdObject!.height == image.getSource()!.getHeight())
                        
                                    {
                                    graphics.drawImage(image.getSource(), x, y, Graphics.LEFT | Graphics.TOP);
    

                                    }
                                
                        else {
                            image.draw$overload2(graphics, (x -this.skeleton.offsetX(this.gdObject!.width) | 0), (y -this.skeleton.offsetY(this.gdObject!.height) | 0), this.gdObject!.Angle$overload2(), this.gdObject!.width, this.gdObject!.height, opacity<<24 | rgb);
    

                        }
                            

                        }
                            

                                    }
                                
                             else 
                        if(this.bitmapText == GDBitmapText.EMPTY)
                        
                                    {
                                    
                        if(this.centeredTextBox)
                        
                                    {
                                    
    let text: TextInterface = this.initIndexedAnimationInterfaceArrayP[0]! as TextInterface;;
    

    let textX: number = x +((this.gdObject!.width -text.getWidth() | 0) /2 | 0) | 0;;
    

    let textY: number = y -(text.getFontHeight() /2 | 0) | 0;;
    
this.indexedAnimationInterfaceArrayP[this.gdObject!.animation]!.paintXY(spriteGraphics, textX, textY);
    

                                    }
                                
                             else 
                        if(this.spriteRasterWidth > 0)
                        
                                    {
                                    
    let width: number = this.gdObject!.width;;
    

    let height: number = this.gdObject!.height;;
    

    let left: number = spriteGraphics!.getClipX()!;;
    

    let top: number = spriteGraphics!.getClipY()!;;
    

    let clipWidth: number = spriteGraphics!.getClipWidth()!;;
    

    let clipHeight: number = spriteGraphics!.getClipHeight()!;;
    

    let saved: number = projection.clipViewport(spriteGraphics, x, y, width, height)!;;
    

 try { 
    let transformed: boolean = projection.viewport(spriteGraphics, x, y, jr$fround(jr$fround(width) /jr$fround(this.spriteRasterWidth)), jr$fround(jr$fround(height) /jr$fround(this.spriteRasterHeight)))!;;
    
this.indexedAnimationInterfaceArrayP[this.gdObject!.animation]!.paintXY(spriteGraphics, (transformed ? 0 : x), (transformed ? 0 : y));
    
 }
 finally { projection.restoreViewport(spriteGraphics, saved, left, top, clipWidth, clipHeight);
    
 }

                                    }
                                
                        else {
                            this.indexedAnimationInterfaceArrayP[this.gdObject!.animation]!.paintXY(spriteGraphics, x, y);
    

                        }
                            
this.primitiveDrawing!.paintXY(graphics, x, y);
    

                                    }
                                
                             else 
                        if(this.gdObject!.opacity > 0)
                        
                                    {
                                    this.bitmapText!.paint(graphics, x, y);
    

                                    }
                                
 }
 finally { 
                        if(fade)
                        
                                    {
                                    projection.endOpacity(graphics, previousAlpha);
    

                                    }
                                

                        if(this.sliderAngle != 0 || this.mirrored || zoom != 1.0)
                        
                                    {
                                    projection.transform(graphics, 1.0);
    

                                    }
                                
 }

                        if(this.titleMenu != GDTitleMenu.EMPTY)
                        
                                    {
                                    this.titleMenu!.paint(graphics, x, y);
    

                                    }
                                

                        if(this.dialog != GDSettingsDialog.EMPTY)
                        
                                    {
                                    this.dialog.paint(graphics, x, y);
    

                                    }
                                

                        if(this.shop != GDShopDialog.EMPTY)
                        
                                    {
                                    this.shop.paint(graphics, x, y);
    

                                    }
                                

                        if(!(this.floatingLabel.length === 0))
                        
                                    {
                                    GDShopDialog.paintNotice(graphics, x, y, this.floatingLabel);
    

                                    }
                                

                        if(this.selector != GDLevelSelector.NONE)
                        
                                    {
                                    this.selector.paint(graphics, x, y);
    

                                    }
                                

                        if(this.minimap != GDMinimap.NONE)
                        
                                    {
                                    this.minimap.paint(graphics, x, y);
    

                                    }
                                

                        if(!captured &&  !AndroidUtil.isAndroid() && this.bitmapText == GDBitmapText.EMPTY && this.worldImage!.length == 0)
                        
                                    {
                                    this.paintDebug(graphics);
    

                                    }
                                
 }
 catch (caught: any) {
 {
  const e = caught;
  
this.logUtil!.put(this.commonStrings!.EXCEPTION, this, "paint", e);
    

 }
   }
 
}


    public paintThreed(graphics: Graphics){

                        if(!this.sceneLayerVisible)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return ;
    

                                    }
                                

 try { 
    let viewPosition: ViewPositionBase = this.getViewPosition()!;;
    

    let x: number = viewPosition!.getX() -this.viewOriginX | 0;;
    

    let y: number = viewPosition!.getY() -this.viewOriginY | 0;;
    

    let z: number = viewPosition!.getZ()!;;
    
this.indexedAnimationInterfaceArrayP[this.gdObject!.animation]!.paintThreedXYZ(graphics, x, y, z);
    
this.primitiveDrawing!.paintThreedXYZ(graphics, x, y, z);
    
 }
 catch (caught: any) {
 {
  const e = caught;
  
this.logUtil!.put(this.commonStrings!.EXCEPTION, this, "paintThreed", e);
    

 }
   }
 
}


    public paintPoints(graphics: Graphics){
}


    public paintAngle(angle: number, graphics: Graphics){

    let adjustedAngle: number = angle;;
    
}


    public paintDebug(graphics: Graphics){

                        if(!this.sceneLayerVisible)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return ;
    

                                    }
                                
super.paintDebug(graphics);
    
this.getCollidableInferface()!.paint(this, graphics);
    
}


    public setBasicColor(basicColor: BasicColor){
this.initIndexedAnimationInterfaceArrayP[0]!.setBasicColorP(basicColor);
    
}


    public setBackgroundBasicColor(basicColor: BasicColor){
this.initIndexedAnimationInterfaceArrayP[0]!.setBackgroundBasicColorP(basicColor);
    
}

setText(...args: any[]): any {
   
   
    if (args.length === 1 && typeof args[0] === 'number') return this.setText$overload1(args[0]);
   
    if (args.length === 1 && typeof args[0] === 'string') return this.setText$overload2(args[0]);
   
   throw new TypeError('No matching overload: setText'); }
  
    public setText$overload1(value: number){
this.setText$overload2(value.toString());
    
}


    public setText$overload2(text: string){

    let textInterface: TextInterface = (this.initIndexedAnimationInterfaceArrayP[0]! as TextInterface);;
    

                        if(text == 
                                    null
                                )
                        
                                    {
                                    textInterface!.setTextWithOnMeasure(this.stringUtil!.EMPTY_STRING, this.textChangeListener);
    

                                    }
                                
                        else {
                            textInterface!.setTextWithOnMeasure(text, this.textChangeListener);
    

                        }
                            
}


    public onMeasure(){



                            throw new RuntimeException();
                    
}


    public textEntryActive: boolean= false;

    public textEntryValue: string = "";

    public Text(): string{

                        if(this.textEntryActive)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.textEntryValue;
    

                                    }
                                

    let textInterface: TextInterface = (this.initIndexedAnimationInterfaceArrayP[0]! as TextInterface);;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return textInterface!.getText();;
    
}


    public getDimensionalBehavior(): GDTwodBehavior{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.dimensionalBehavior;
    
}


    public setValue(value: number){



                            throw new RuntimeException();
                    
}


    public Value(): number{



                            throw new RuntimeException();
                    
}


    public toStringAppend(stringBuffer: StringMaker){
super.toStringAppend(stringBuffer);
    

                        if(this.dimensionalBehavior != 
                                    null
                                )
                        
                                    {
                                    this.dimensionalBehavior!.getAnimationBehavior()!.toString(this.gdObject, stringBuffer);
    

                                    }
                                
stringBuffer!.append(this.gdObject!.toString());
    
}


    public toString(): string{

    let stringBuffer: StringMaker = new StringMaker();;
    
this.toStringAppend(stringBuffer);
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return stringBuffer!.toString();;
    
}


}

