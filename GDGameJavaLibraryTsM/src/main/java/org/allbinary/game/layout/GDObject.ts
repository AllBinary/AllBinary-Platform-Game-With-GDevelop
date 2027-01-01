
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

        


            import { Object } from '../../../../java/lang/Object.js';
        
            import { RuntimeException } from '../../../../java/lang/RuntimeException.js';
        
            import { IllegalArgumentException } from '../../../../java/lang/IllegalArgumentException.js';
        
            import { System } from '../../../../java/lang/System.js';
        
            import { Math } from '../../../../java/lang/Math.js';
        
import { Graphics } from '../../../../javax/microedition/lcdui/Graphics.js';
//not GWT import const Graphics

import { AndroidUtil } from '../../../../org/allbinary/AndroidUtil.js';
//not GWT import const AndroidUtil

import { Features } from '../../../../org/allbinary/game/configuration/feature/Features.js';
//not GWT import const Features

import { GDGameLayer } from '../../../../org/allbinary/game/layer/GDGameLayer.js';
//not GWT import const GDGameLayer

import { GDWorldImage } from '../../../../org/allbinary/game/layer/GDWorldImage.js';
//not GWT import const GDWorldImage

import { GDBehavior } from '../../../../org/allbinary/game/layer/behavior/GDBehavior.js';
//not GWT import const GDBehavior

import { GDBehaviorUtil } from '../../../../org/allbinary/game/layer/behavior/GDBehaviorUtil.js';
//not GWT import const GDBehaviorUtil

import { GPoint } from '../../../../org/allbinary/graphics/GPoint.js';
//not GWT import const GPoint

import { GraphicsStrings } from '../../../../org/allbinary/graphics/GraphicsStrings.js';
//not GWT import const GraphicsStrings

import { BasicColor } from '../../../../org/allbinary/graphics/color/BasicColor.js';
//not GWT import const BasicColor

import { BasicColorFactory } from '../../../../org/allbinary/graphics/color/BasicColorFactory.js';
//not GWT import const BasicColorFactory

import { OpenGLFeatureFactory } from '../../../../org/allbinary/graphics/opengles/OpenGLFeatureFactory.js';
//not GWT import const OpenGLFeatureFactory

//not plain js import { CommonSeps } 
const CommonSeps = globalThis.org.allbinary.string.CommonSeps;
type CommonSeps<T = any, U = any> = typeof CommonSeps extends abstract new (...args: any[]) => infer Instance ? Instance : typeof CommonSeps;

//not plain js import { LogUtil } 
const LogUtil = globalThis.org.allbinary.logic.communication.log.LogUtil;
type LogUtil<T = any, U = any> = typeof LogUtil extends abstract new (...args: any[]) => infer Instance ? Instance : typeof LogUtil;

//not plain js import { StringMaker } 
const StringMaker = globalThis.org.allbinary.logic.string.StringMaker;
type StringMaker<T = any, U = any> = typeof StringMaker extends abstract new (...args: any[]) => infer Instance ? Instance : typeof StringMaker;

//not plain js import { StringUtil } 
const StringUtil = globalThis.org.allbinary.logic.string.StringUtil;
type StringUtil<T = any, U = any> = typeof StringUtil extends abstract new (...args: any[]) => infer Instance ? Instance : typeof StringUtil;

import { NoDecimalTrigTable } from '../../../../org/allbinary/math/NoDecimalTrigTable.js';
//not GWT import const NoDecimalTrigTable

//not plain js import { PositionStrings } 
const PositionStrings = globalThis.org.allbinary.math.PositionStrings;
type PositionStrings<T = any, U = any> = typeof PositionStrings extends abstract new (...args: any[]) => infer Instance ? Instance : typeof PositionStrings;

//not plain js import { CommonLabels } 
const CommonLabels = globalThis.org.allbinary.string.CommonLabels;
type CommonLabels<T = any, U = any> = typeof CommonLabels extends abstract new (...args: any[]) => infer Instance ? Instance : typeof CommonLabels;

















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        import { GDInitialVariables } from './GDInitialVariables.js';
//sameFolderImports - not GWT import - same folder const GDInitialVariables
import { BaseOffsetBehavior } from './BaseOffsetBehavior.js';
//sameFolderImports - not GWT import - same folder const BaseOffsetBehavior
import { GDVideoTimeline } from './GDVideoTimeline.js';
//sameFolderImports - not GWT import - same folder const GDVideoTimeline
import { GDTurret } from './GDTurret.js';
//sameFolderImports - not GWT import - same folder const GDTurret
import { OffsetBehavior } from './OffsetBehavior.js';
//sameFolderImports - not GWT import - same folder const OffsetBehavior
import { GDConfig } from './GDConfig.js';
//sameFolderImports - not GWT import - same folder const GDConfig
import { GDObjectStrings } from './GDObjectStrings.js';
//sameFolderImports - not GWT import - same folder const GDObjectStrings

function jr$big(a: any): any { return (globalThis as any).BigInt(a); }
function jr$d2i(a: number): number { return a > -2147483649 && a < 2147483648 ? a | 0 : a !== a ? 0 : a > 0 ? 2147483647 : -2147483648; }
function jr$d2l(a: number): any { return jr$safe(a) ? globalThis.Math.trunc(a) + 0 : a !== a ? 0 : a >= 9223372036854775807 ? jr$big('9223372036854775807') : a <= -9223372036854775808 ? jr$big('-9223372036854775808') : jr$big(globalThis.Math.trunc(a)); }
function jr$div(a: number, b: number): number { if (b === 0) jr$zero(); return a / b | 0; }
const jr$fround = globalThis.Math.fround;
function jr$l2i(a: any): number { return typeof a === 'number' ? a | 0 : Number((globalThis as any).BigInt.asIntN(32, a)); }
function jr$lmul(a: any, b: any): any { if (typeof a === 'number' && typeof b === 'number') { const c = a * b + 0; if (jr$safe(c)) return c; } return jr$long(jr$big(a) * jr$big(b)); }
function jr$long(a: any): any { const b = (globalThis as any).BigInt.asIntN(64, a); return b >= -9007199254740991 && b <= 9007199254740991 ? Number(b) : b; }
function jr$safe(a: number): boolean { return a >= -9007199254740991 && a <= 9007199254740991; }
function jr$zero(): never { const type: any = (globalThis as any).java?.lang?.ArithmeticException; if (type) throw new type("/ by zero"); const e: any = new Error("/ by zero"); e.name = "java.lang.ArithmeticException"; throw e; }

export class GDObject
            extends Object
         {
        

    public static readonly NO_SHARED_FRAME: GDWorldImage[] = [];

    private static readonly NO_TURRETS: GDTurret[] = [];

    private static readonly NO_PARTS: number[][] = new Array(0).fill(null);

    private static readonly NO_ANIMATION_PARTS: number[][][] = new Array(0).fill(null);

    readonly logUtil: LogUtil = LogUtil.getInstance()!;

    private readonly noDecimalTrigTable: NoDecimalTrigTable = NoDecimalTrigTable.getInstance()!;

    public initialVariables: GDInitialVariables = GDInitialVariables.getInstance()!;

    public readonly name: string;

    public readonly type: string;

    public readonly behaviorArray: GDBehavior[] = new Array(GDBehaviorUtil.getInstance$overload1()!.MAX).fill(null);

    public readonly isBehaviorEnabledArray: boolean[] = new Array(10).fill(false);

    public readonly hasBehaviorArray: boolean[] = new Array(10).fill(false);

    private readonly offsetBehavior: BaseOffsetBehavior;

    public xP: number= 0;

    public yP: number= 0;

    public zOrder: number= 0;

    public placementDepthBase: number= 0;

    public gdLayerName: string = "";

    public sharedFrame: GDWorldImage[] = GDObject.NO_SHARED_FRAME;

    public rotationP: number= 0.0;

    public rotationZP: number= 0.0;

    public angleP: number= 0;

    public movement_angle: number= 0;

    public scaleX: number = 1.0;

    public scaleY: number = 1.0;

    public initScaleX: number = 1.0;

    public initScaleY: number = 1.0;

    public customScale: number = 1.0;

    public maskAnchorX: number= 0.0;

    public maskAnchorY: number= 0.0;

    public animation: number= 0;

    public video: GDVideoTimeline = GDVideoTimeline.EMPTY;

    private turrets: GDTurret[] = GDObject.NO_TURRETS;

    public configureTurret(name: string, minimum: number, maximum: number, speedMax: number, acceleration: number, deceleration: number, rotate: boolean){

    let configured: GDTurret[] = new Array((this.turrets.length +1 | 0)).fill(null);;
    
System.arraycopy(this.turrets, 0, configured, 0, this.turrets.length);
    
configured[this.turrets.length]= new GDTurret(name, minimum, maximum, speedMax, acceleration, deceleration, rotate);
    
this.turrets= configured;
    
}


    public turret(name: string): GDTurret{

                        for (const turret of this.turrets)
        {

                        if((turret.name === name))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return turret;
    

                                    }
                                
}




                            throw new IllegalArgumentException("Unknown turret " +name);
                    
}


    public configureClip(frames: number, strip: number, rate: number, loop: boolean, volume: number){
this.video= new GDVideoTimeline(frames, strip, rate, loop, volume);
    
}


    public timeScale: number = 1.0;

    public animationMixingDuration: number= 0.0;

    public opacity: number = 255;

    public basicColor: BasicColor = BasicColorFactory.getInstance()!.NULL_COLOR;

    public widthAtInitialScale: number= 0;

    public heightAtInitialScale: number= 0;

    public width: number= 0;

    public height: number= 0;

    private halfWidth: number= 0;

    private halfHeight: number= 0;

    public updateSinceSetAngle: boolean= false;

    public forceAngle: number = 0;

public constructor (width: number, height: number, name: string, type: string){

            super();
        this.name= name;
    
this.type= type;
    
this.updateSize(width, height);
    

    let features: Features = Features.getInstance()!;;
    

    let openGLFeatureFactory: OpenGLFeatureFactory = OpenGLFeatureFactory.getInstance()!;;
    

                        if(features.isFeature(openGLFeatureFactory!.OPENGL_2D_AND_3D) || features.isFeature(openGLFeatureFactory!.OPENGL_3D))
                        
                                    {
                                    this.offsetBehavior= BaseOffsetBehavior.getInstance();
    

                                    }
                                
                        else {
                            this.offsetBehavior= OffsetBehavior.getInstance();
    

                        }
                            
}

set(...args: any[]): any {
   
   
    if (args.length === 4 && typeof args[0] === 'string' && typeof args[1] === 'number' && !Number.isInteger(args[1]) && typeof args[2] === 'number' && !Number.isInteger(args[2]) && typeof args[3] === 'number') return this.set$overload1(args[0], args[1], args[2], args[3]);
   
    if (args.length === 4 && typeof args[0] === 'string' && typeof args[1] === 'number' && Number.isInteger(args[1]) && typeof args[2] === 'number' && Number.isInteger(args[2]) && typeof args[3] === 'number') return this.set$overload2(args[0], args[1], args[2], args[3]);
   
   throw new TypeError('No matching overload: set'); }
  
    public set$overload1(unknown: string, x: number, y: number, zOrder: number){
this.set$overload2(unknown, jr$d2i(x), jr$d2i(y), zOrder);
    
}


    public set$overload2(unknown: string, x: number, y: number, zOrder: number){
this.xP= x;
    
this.yP= y;
    
this.remainderX= 0;
    
this.remainderY= 0;
    
this.zOrder= zOrder;
    
this.placementDepthBase= 0;
    
}


    public updateScale(scaleX: number, scaleY: number){
this.initScaleX= scaleX;
    
this.initScaleY= scaleY;
    
this.updateSize(jr$d2i(jr$fround(jr$fround(this.width) *scaleX)), jr$d2i(jr$fround(jr$fround(this.height) *scaleY)));
    
}


    public updateSize(width: number, height: number){
this.width= width;
    
this.height= height;
    
this.halfWidth= (width /2 | 0);
    
this.halfHeight= (height /2 | 0);
    
}


    public hasEffect(name: string): boolean{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return false;
    
}


    public usesMultipleDirections(): boolean{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return false;
    
}


    public Direction(): number{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.directionOrAngle();;
    
}


    public Animation(): number{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.animation;
    
}


    public directionOrAngle(): number{

    let angle: number = this.Angle$overload2()!;;
    

                        if(this.usesMultipleDirections())
                        
                                    {
                                    
    let normalized: number = ((angle % 360) +360) % 360;;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return (((normalized +22 | 0) /45 | 0)) % 8;
    

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return angle;
    
}


    public ForceAngle(): number{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.forceAngle;
    
}


    public animationFrameCount(): number{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return 0;
    
}


    public setAnimationByIndex(index: number): boolean{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.setAnimation(this.getAnimationFromIndex(index));;
    
}


    public getAnimationFromIndex(index: number): string{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return StringUtil.getInstance()!.EMPTY_STRING;
    
}


    public getAnimation(animationName: string): string{



                            throw new RuntimeException();
                    
}


    public setAnimation(animationName: string): boolean{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return false;
    
}


    public Width(graphicsCanBeNull: Graphics): number{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.width;
    
}


    public Height(graphicsCanBeNull: Graphics): number{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.height;
    
}


    private remainderX: number= 0.0;

    public addX(change: number){
this.remainderX += change;
    

    let delta: number = jr$l2i(jr$d2l(Math.round(this.remainderX)));;
    
this.remainderX -= delta;
    
this.xP= this.xP +delta | 0;
    
}

setX(...args: any[]): any {
   
   
    if (args.length === 1 && typeof args[0] === 'number' && !Number.isInteger(args[0])) return this.setX$overload1(args[0]);
   
    if (args.length === 1 && typeof args[0] === 'number' && Number.isInteger(args[0])) return this.setX$overload2(args[0]);
   
   throw new TypeError('No matching overload: setX'); }
  
    public setX$overload1(x: number){
this.setX$overload2(jr$d2i(x));
    
}


    public setX$overload2(x: number){
this.xP= x;
    
}


    private remainderY: number= 0.0;

    public addY(change: number){
this.remainderY += change;
    

    let delta: number = jr$l2i(jr$d2l(Math.round(this.remainderY)));;
    
this.remainderY -= delta;
    
this.yP= this.yP +delta | 0;
    
}

setY(...args: any[]): any {
   
   
    if (args.length === 1 && typeof args[0] === 'number' && !Number.isInteger(args[0])) return this.setY$overload1(args[0]);
   
    if (args.length === 1 && typeof args[0] === 'number' && Number.isInteger(args[0])) return this.setY$overload2(args[0]);
   
   throw new TypeError('No matching overload: setY'); }
  
    public setY$overload1(y: number){
this.setY$overload2(jr$d2i(y));
    
}


    public setY$overload2(y: number){
this.yP= y;
    
}


    public X(): number{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.xP;
    
}


    public Y(): number{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.yP;
    
}


    public AngleToObject(other: Object): number{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.AngleToPosition(other.CenterX(), other.CenterY());;
    
}


    public AngleToPosition(x: number, y: number): number{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return jr$l2i(jr$d2l(Math.round(Math.toDegrees(Math.atan2((y -this.CenterY() | 0), (x -this.CenterX() | 0))))));
    
}


    public BoundingBoxLeft(): number{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.X();;
    
}


    public BoundingBoxBottom(): number{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.Y2();;
    
}


    public BoundingBoxTop(): number{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.Y();;
    
}


    public XFromAngleAndDistance(degrees: number, distance: number): number{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.CenterX() +distance *Math.cos(Math.toRadians(degrees));
    
}


    public YFromAngleAndDistance(degrees: number, distance: number): number{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.CenterY() +distance *Math.sin(Math.toRadians(degrees));
    
}


    public BoundingBoxCenterX(): number{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.CenterX();;
    
}


    public BoundingBoxCenterY(): number{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.CenterY();;
    
}


    public BoundingBoxRight(): number{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.X2();;
    
}


    public ScaleX(): number{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.scaleX;
    
}


    public ScaleY(): number{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.scaleY;
    
}


    public centeredParts: number[][] = GDObject.NO_PARTS;

    public animationParts: number[][][] = GDObject.NO_ANIMATION_PARTS;

    public orbitSurface: boolean= false;

    public boxOriginX: number= 0.0;

    public boxOriginY: number= 0.0;

    public collisionParts(): number[][]{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return (this.animation >= 0 && this.animation < this.animationParts!.length ? this.animationParts[this.animation] : this.centeredParts);
    
}


    public intersectsCenteredParts(box: GDObject): boolean{

                        if(this.scaleX == 0 || this.scaleY == 0)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return false;
    

                                    }
                                

    let cx: number = (box.X() +box.width *0.5 -box.boxOriginX *Math.abs(box.scaleX) -this.X()) /this.scaleX;;
    

    let cy: number = (box.Y() +box.height *0.5 -box.boxOriginY *Math.abs(box.scaleY) -this.Y()) /this.scaleY;;
    

    let halfWidth: number = Math.abs(box.width *0.5 /this.scaleX)!;;
    

    let halfHeight: number = Math.abs(box.height *0.5 /this.scaleY)!;;
    

                        for (const vertices of this.collisionParts())
        {

    let separated: boolean = false;;
    




                        for (
    let edge: number =  -4;edge < vertices.length; edge= edge +2 | 0)
        {

    let next: number = ((edge +2 | 0) == vertices.length ? 0 : (edge +2 | 0));;
    

    let nx: number = (edge < 0 ? ((edge ==   -4 ? 1 : 0)) : vertices[next +1] -vertices[edge +1]);;
    

    let ny: number = (edge < 0 ? ((edge ==   -2 ? 1 : 0)) : vertices[edge] -vertices[next]);;
    

                        if(nx == 0 && ny == 0)
                        
                                    {
                                    

                        continue

                                    }
                                

    let radius: number = halfWidth *Math.abs(nx) +halfHeight *Math.abs(ny);;
    

    let min: number = Infinity;;
    

    let max: number = (-1 / 0);;
    




                        for (
    let point: number = 0;point < vertices.length; point= point +2 | 0)
        {

    let distance: number = (vertices[point] -cx) *nx +(vertices[point +1] -cy) *ny;;
    
min= Math.min(min, distance);
    
max= Math.max(max, distance);
    
}


                        if(min > radius || max <   -radius)
                        
                                    {
                                    separated= true;
    
break;

                    

                                    }
                                
}


                        if(!separated)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return true;
    

                                    }
                                
}




                        //if statement needs to be on the same line and ternary does not work the same way.
                        return false;
    
}


    private centerAtOrigin: boolean= false;

    public rotateAboutOrigin(originX: number, originY: number){
this.centerAtOrigin= true;
    

    let radians: number = Math.toRadians(this.Angle$overload2())!;;
    

    let cosine: number = Math.cos(radians)!;;
    

    let sine: number = Math.sin(radians)!;;
    

    let x: number = this.width *0.5 -originX;;
    

    let y: number = this.height *0.5 -originY;;
    
this.boxOriginX= this.width *0.5 -(x *cosine -y *sine);
    
this.boxOriginY= this.height *0.5 -(x *sine +y *cosine);
    
}


    public CenterX(): number{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return (this.centerAtOrigin ? this.X() : (this.X() +(this.width /2 | 0) -jr$d2i(this.width *this.maskAnchorX) | 0));
    
}


    public CenterY(): number{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return (this.centerAtOrigin ? this.Y() : (this.Y() +(this.height /2 | 0) -jr$d2i(this.height *this.maskAnchorY) | 0));
    
}


    public X2(): number{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.xP +this.width | 0;
    
}


    public Y2(): number{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.yP +this.height | 0;
    
}


    private readonly offsetX: number = GDConfig.getInstance()!.getInverseScale()!;

    private readonly offsetY: number = 1.00;

    public PointX(point: GPoint): number{

    let adjustedAngle: number = this.angleP;;
    

        while(adjustedAngle > 359)
        {
adjustedAngle= adjustedAngle -360 | 0;
    
}


        while(adjustedAngle < 0)
        {
adjustedAngle= adjustedAngle +360 | 0;
    
}


    let x: number = jr$div(jr$l2i(jr$lmul(this.noDecimalTrigTable!.cos(adjustedAngle), (point.getX() -this.halfWidth -((this.halfWidth /2 | 0))) | 0)), this.noDecimalTrigTable!.SCALE);;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return jr$d2i(jr$fround(jr$fround(jr$fround(this.xP) +(jr$fround(jr$fround(x) *this.offsetX))) +jr$fround(this.offsetBehavior!.PointX(this.halfWidth))));
    
}


    public PointY(point: GPoint): number{

    let adjustedAngle: number = this.angleP;;
    

        while(adjustedAngle > 359)
        {
adjustedAngle= adjustedAngle -360 | 0;
    
}


        while(adjustedAngle < 0)
        {
adjustedAngle= adjustedAngle +360 | 0;
    
}


                        if(point.getX() > this.halfWidth)
                        
                                    {
                                    
    let y: number = jr$div(jr$l2i(jr$lmul(this.noDecimalTrigTable!.sin(adjustedAngle), (point.getY() -((this.halfHeight /2 | 0))) | 0)), this.noDecimalTrigTable!.SCALE);;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return jr$d2i(jr$fround(jr$fround(jr$fround(this.yP) +(jr$fround(y) *this.offsetY)) +jr$fround(this.offsetBehavior!.PointY(this.halfHeight))));
    

                                    }
                                
                        else {
                            
    let y: number = jr$div(jr$l2i(jr$lmul(this.noDecimalTrigTable!.sin(adjustedAngle),  -(point.getY() -((this.halfHeight /2 | 0))) | 0)), this.noDecimalTrigTable!.SCALE);;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return jr$d2i(jr$fround(jr$fround(jr$fround(this.yP) +(jr$fround(y) *this.offsetY)) +jr$fround(this.offsetBehavior!.PointY(this.halfHeight))));
    

                        }
                            
}

setAngle(...args: any[]): any {
   
   
    if (args.length === 1 && typeof args[0] === 'number') return this.setAngle$overload1(args[0]);
   
    if (args.length === 2 && typeof args[0] === 'number') return this.setAngle$overload2(args[0], args[1]);
   
   throw new TypeError('No matching overload: setAngle'); }
  
    public setAngle$overload1(angle: number){
this.angleP= angle;
    
}


    public setAngle$overload2(angle: number, gameLayer: GDGameLayer){
this.updateSinceSetAngle= false;
    

    let adjustedAngle: number = angle;;
    

        while(adjustedAngle > 359)
        {
adjustedAngle= (adjustedAngle -360) << 16 >> 16;
    
}


        while(adjustedAngle < 0)
        {
adjustedAngle= (adjustedAngle +360) << 16 >> 16;
    
}


    let change: number = ((adjustedAngle -this.angleP) << 16 >> 16);;
    
this.angleP= adjustedAngle;
    
gameLayer!.setRotation(change);
    
}

Angle(...args: any[]): any {
   
   
    if (args.length === 1) return this.Angle$overload1(args[0]);
   
    if (args.length === 0) return this.Angle$overload2();
   
   throw new TypeError('No matching overload: Angle'); }
  
    public Angle$overload1(gameLayer: GDGameLayer): number{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.angleP;
    
}


    public Angle$overload2(): number{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.angleP;
    
}

Variable(...args: any[]): any {
   
   
    if (args.length === 1 && typeof args[0] === 'number' && Number.isInteger(args[0])) return this.Variable$overload1(args[0]);
   
    if (args.length === 1 && typeof args[0] === 'number' && !Number.isInteger(args[0])) return this.Variable$overload2(args[0]);
   
   throw new TypeError('No matching overload: Variable'); }
  
    public Variable$overload1(value: number): number{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return value;
    
}


    public Variable$overload2(value: number): number{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return value;
    
}

VariableChildCount(...args: any[]): any {
   
   
    if (args.length === 1) return this.VariableChildCount$overload1(args[0]);
   
    if (args.length === 1) return this.VariableChildCount$overload2(args[0]);
   
   throw new TypeError('No matching overload: VariableChildCount'); }
  
    public VariableChildCount$overload1(array: number[]): number{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return array.length;
    
}


    public VariableChildCount$overload2(array: string[]): number{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return array.length;
    
}


    public ObjectName(): string{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.name;
    
}


    public reset(){
}


    public getBehavior(index: number): GDBehavior{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.behaviorArray[index]! as GDBehavior;
    
}


    public toShortString(): string{

    let commonSeps: CommonSeps = CommonSeps.getInstance()!;;
    

    let gdObjectStrings: GDObjectStrings = GDObjectStrings.getInstance()!;;
    

    let positionStrings: PositionStrings = PositionStrings.getInstance()!;;
    

    let commonLabels: CommonLabels = CommonLabels.getInstance()!;;
    

    let stringBuilder: StringMaker = new StringMaker();;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return stringBuilder!.append(gdObjectStrings!.GDOBJECT)!.append(CommonSeps.getInstance()!.COLON)!.append(this.name)!.append(commonSeps!.SPACE)!.append(positionStrings!.X_LABEL)!.appendint(this.xP)!.append(positionStrings!.Y_LABEL)!.appendint(this.yP)!.append(commonLabels!.WIDTH_LABEL)!.appendint(this.width)!.append(commonLabels!.HEIGHT_LABEL)!.appendint(this.height)!.toString();;
    
}


    public toString(): string{

    let commonSeps: CommonSeps = CommonSeps.getInstance()!;;
    

    let graphicsStrings: GraphicsStrings = GraphicsStrings.getInstance()!;;
    

    let positionStrings: PositionStrings = PositionStrings.getInstance()!;;
    

    let commonLabels: CommonLabels = CommonLabels.getInstance()!;;
    

    let gdObjectStrings: GDObjectStrings = GDObjectStrings.getInstance()!;;
    

    let stringBuilder: StringMaker = new StringMaker();;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return stringBuilder!.append(gdObjectStrings!.GDOBJECT)!.append(CommonSeps.getInstance()!.COLON)!.append(this.name)!.appendint(this.hashCode())!.append(commonSeps!.SPACE)!.append(positionStrings!.X_LABEL)!.appendint(this.xP)!.append(positionStrings!.Y_LABEL)!.appendint(this.yP)!.append(commonSeps!.SPACE)!.append(positionStrings!.Z_LABEL)!.appendint(this.zOrder)!.append(commonSeps!.SPACE)!.append(commonLabels!.WIDTH_LABEL)!.appendint(this.width)!.append(commonSeps!.SPACE)!.append(commonLabels!.HEIGHT_LABEL)!.appendint(this.height)!.append(commonSeps!.SPACE)!.append(commonLabels!.WIDTH_LABEL)!.appendint(this.halfWidth)!.append(commonSeps!.SPACE)!.append(commonLabels!.HEIGHT_LABEL)!.appendint(this.halfHeight)!.append(commonSeps!.SPACE)!.append(graphicsStrings!.ANIMATION)!.appendint(this.animation)!.append(commonSeps!.SPACE)!.append(graphicsStrings!.ANGLE)!.append(commonSeps!.COLON)!.appendint(this.angleP)!.append(commonSeps!.SPACE)!.append(graphicsStrings!.MOVEMENT_ANGLE)!.append(commonSeps!.COLON)!.appendint(this.movement_angle)!.append(commonSeps!.SPACE)!.append(graphicsStrings!.ROTATION)!.append(commonSeps!.COLON)!.appendfloat(this.rotationP)!.append(commonSeps!.SPACE)!.append(graphicsStrings!.OPACITY)!.append(commonSeps!.COLON)!.appendfloat(this.opacity)!.toString();;
    
}


}

