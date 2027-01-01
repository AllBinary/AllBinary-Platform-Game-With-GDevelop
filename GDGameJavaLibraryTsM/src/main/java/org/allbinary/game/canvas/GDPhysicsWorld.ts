
        /* Generated Code Do Not Modify */

        


            import { Object } from '../../../../java/lang/Object.js';
        
            import { Exception } from '../../../../java/lang/Exception.js';
        
            import { IllegalStateException } from '../../../../java/lang/IllegalStateException.js';
        
            import { Math } from '../../../../java/lang/Math.js';
        
            import { Integer } from '../../../../java/lang/Integer.js';
        
import { ArrayList } from '../../../../java/util/ArrayList.js';
//not GWT import const ArrayList

import { HashMap } from '../../../../java/util/HashMap.js';
//not GWT import const HashMap

import { IdentityHashMap } from '../../../../java/util/IdentityHashMap.js';
//not GWT import const IdentityHashMap

import { Iterator } from '../../../../java/util/Iterator.js';
//not GWT import const Iterator

import { GDGameLayer } from '../../../../org/allbinary/game/layer/GDGameLayer.js';
//not GWT import const GDGameLayer

import { GDObject } from '../../../../org/allbinary/game/layout/GDObject.js';
//not GWT import const GDObject

import { GDUtil } from '../../../../org/allbinary/game/layout/GDUtil.js';
//not GWT import const GDUtil

//not plain js import { BasicArrayList } 
const BasicArrayList = globalThis.org.allbinary.util.BasicArrayList;
type BasicArrayList<T = any, U = any> = typeof BasicArrayList extends abstract new (...args: any[]) => infer Instance ? Instance : typeof BasicArrayList;

import { CircleShape } from '../../../../org/jbox2d/collision/shapes/CircleShape.js';
//not GWT import const CircleShape

import { PolygonShape } from '../../../../org/jbox2d/collision/shapes/PolygonShape.js';
//not GWT import const PolygonShape

import { Vec2 } from '../../../../org/jbox2d/common/Vec2.js';
//not GWT import const Vec2

import { Body } from '../../../../org/jbox2d/dynamics/Body.js';
//not GWT import const Body

import { BodyDef } from '../../../../org/jbox2d/dynamics/BodyDef.js';
//not GWT import const BodyDef

import { BodyType } from '../../../../org/jbox2d/dynamics/BodyType.js';
//not GWT import const BodyType

import { FixtureDef } from '../../../../org/jbox2d/dynamics/FixtureDef.js';
//not GWT import const FixtureDef

import { World } from '../../../../org/jbox2d/dynamics/World.js';
//not GWT import const World

import { FrictionJointDef } from '../../../../org/jbox2d/dynamics/joints/FrictionJointDef.js';
//not GWT import const FrictionJointDef

import { GearJointDef } from '../../../../org/jbox2d/dynamics/joints/GearJointDef.js';
//not GWT import const GearJointDef

import { Joint } from '../../../../org/jbox2d/dynamics/joints/Joint.js';
//not GWT import const Joint

import { PrismaticJoint } from '../../../../org/jbox2d/dynamics/joints/PrismaticJoint.js';
//not GWT import const PrismaticJoint

import { RevoluteJoint } from '../../../../org/jbox2d/dynamics/joints/RevoluteJoint.js';
//not GWT import const RevoluteJoint

import { WheelJoint } from '../../../../org/jbox2d/dynamics/joints/WheelJoint.js';
//not GWT import const WheelJoint

import { MouseJoint } from '../../../../org/jbox2d/dynamics/joints/MouseJoint.js';
//not GWT import const MouseJoint

import { MouseJointDef } from '../../../../org/jbox2d/dynamics/joints/MouseJointDef.js';
//not GWT import const MouseJointDef

import { RevoluteJointDef } from '../../../../org/jbox2d/dynamics/joints/RevoluteJointDef.js';
//not GWT import const RevoluteJointDef

















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        import { GDPhysicsPool } from './GDPhysicsPool.js';
//sameFolderImports - not GWT import - same folder const GDPhysicsPool
//import { Entry } from './Entry.js';
//sameFolderImports - not GWT import - same folder const Entry
//import { Config } from './Config.js';
//sameFolderImports - not GWT import - same folder const Config
import { GDInstructionState } from './GDInstructionState.js';
//sameFolderImports - not GWT import - same folder const GDInstructionState
import { GDPhysicsContacts } from './GDPhysicsContacts.js';
//sameFolderImports - not GWT import - same folder const GDPhysicsContacts
import { GDInstruction } from './GDInstruction.js';
//sameFolderImports - not GWT import - same folder const GDInstruction
import { GDPhysicsJoints } from './GDPhysicsJoints.js';
//sameFolderImports - not GWT import - same folder const GDPhysicsJoints
//import { Drive } from './Drive.js';
//sameFolderImports - not GWT import - same folder const Drive
import { GDPhysicsJointSettings } from './GDPhysicsJointSettings.js';
//sameFolderImports - not GWT import - same folder const GDPhysicsJointSettings

function jr$big(a: any): any { return (globalThis as any).BigInt(a); }
function jr$d2i(a: number): number { return a > -2147483649 && a < 2147483648 ? a | 0 : a !== a ? 0 : a > 0 ? 2147483647 : -2147483648; }
function jr$d2l(a: number): any { return jr$safe(a) ? globalThis.Math.trunc(a) + 0 : a !== a ? 0 : a >= 9223372036854775807 ? jr$big('9223372036854775807') : a <= -9223372036854775808 ? jr$big('-9223372036854775808') : jr$big(globalThis.Math.trunc(a)); }
const jr$fround = globalThis.Math.fround;
function jr$l2i(a: any): number { return typeof a === 'number' ? a | 0 : Number((globalThis as any).BigInt.asIntN(32, a)); }
function jr$lmin(a: any, b: any): any { return a <= b ? a : b; }
function jr$safe(a: number): boolean { return a >= -9007199254740991 && a <= 9007199254740991; }
function jr$seqi(a: any, b: any): boolean { return b != null && a.length === b.length && (a === b || a.toUpperCase().toLowerCase() === b.toUpperCase().toLowerCase()); }
// One Box2D world per active scene. Only layouts with Physics2 request this class. 
export class GDPhysicsWorld
            extends Object
         {
        

//inner= member=true isStatic=static
static Config = class Config
            extends Object
         {
        
/*Static stuff is not allowed for TypeScript inner classes*//**/


    activationName: string = "";

    readonly body: BodyDef = new BodyDef();

    readonly fixture: FixtureDef = new FixtureDef();

    readonly anchors: HashMap<string, Vec2> = new HashMap<string, Vec2>();

    circle: boolean= false;

    width: number= 0.0;

    height: number= 0.0;

    offsetX: number= 0.0;

    offsetY: number= 0.0;

    draggable: boolean= false;

    button: string = "Left";

    force: number= 0.0;

    frequency: number= 0.0;

    damping: number= 0.0;

}
//inner= member=true isStatic=static
static Entry = class Entry
            extends Object
         {
        
/*Static stuff is not allowed for TypeScript inner classes*//**/


    readonly body: Body;

    readonly config;

    x: number= 0;

    y: number= 0;

    angle: number= 0;

    seen: number= 0;

    dragId: number= 0;

    dragPointer: number = GDInstructionState.NO_PHYSICS_POINTER;

    trackingContacts: boolean= false;

    readonly contacts: GDPhysicsContacts = new GDPhysicsContacts();

 constructor (body: Body, config: Config, anyType: GDObject){

            super();
        this.body= body;
    
this.config= config;
    
this.x= anyType!.X();
    
this.y= anyType!.Y();
    
this.angle= anyType!.Angle$overload2();
    
}


}// collision filtering, while a bounded impulse follows the requested relative pose.
//inner= member=true isStatic=static
static Drive = class Drive
            extends Object
         {
        
/*Static stuff is not allowed for TypeScript inner classes*//**/


    readonly offset: Vec2;

    angle: number= 0.0;

    force: number= 0.0;

    torque: number= 0.0;

    correction: number= 0.0;

 constructor (data: GDInstruction, scale: number){

            super();
        this.offset= Vec2.of(jr$fround(jr$fround(data.n(3)) /scale), jr$fround(jr$fround(data.n(4)) /scale));
    
this.angle= jr$fround(Math.toRadians(data.n(5)));
    
this.force= jr$fround(Math.max(0, data.n(6)));
    
this.torque= jr$fround(Math.max(0, data.n(7)));
    
this.correction= (data.p(8)!.length == 0 ? 0.30000001192092896 : jr$fround(Math.max(0, Math.min(1, data.n(8)))));
    
}


    step(joint: Joint, dt: number){

    let a: Body = joint.getBodyA()!;;
    

    let b: Body = joint.getBodyB()!;;
    

    let target: Vec2 = a.getWorldPoint(this.offset)!;;
    

    let error: Vec2 = target.sub(b.getPosition())!;;
    

    let desired: Vec2 = error.mulLocal(jr$fround(this.correction /dt))!.addLocal(a.getLinearVelocityFromWorldPoint(target))!.subLocal(b.getLinearVelocity())!;;
    

    let speed: number = desired.normalize()!;;
    

    let arm: number = Vec2.cross(target.sub(a.getWorldCenter()), desired)!;;
    

    let inverse: number = jr$fround(jr$fround(a.m_invMass +b.m_invMass) +jr$fround(jr$fround(arm *arm) *a.m_invI));;
    

                        if(inverse > 0 && speed > 0)
                        
                                    {
                                    
    let impulse: Vec2 = desired.mulLocal(Math.min(jr$fround(this.force *dt), jr$fround(speed /inverse)))!;;
    
b.applyLinearImpulse(impulse, b.getWorldCenter());
    
a.applyLinearImpulse(impulse.negate(), target);
    

                                    }
                                

    let angularInverse: number = jr$fround(a.m_invI +b.m_invI);;
    

                        if(angularInverse > 0)
                        
                                    {
                                    
    let delta: number = jr$fround(jr$fround(a.getAngle() +this.angle) -b.getAngle());;
    

    let required: number = jr$fround((jr$fround(jr$fround(jr$fround(jr$fround(delta *this.correction) /dt) +a.getAngularVelocity()) -b.getAngularVelocity())) /angularInverse);;
    

    let impulse: number = Math.max(jr$fround( -this.torque *dt), Math.min(jr$fround(this.torque *dt), required))!;;
    
b.applyAngularImpulse(impulse);
    
a.applyAngularImpulse( -impulse);
    

                                    }
                                
}


}
    private readonly pool: GDPhysicsPool = new GDPhysicsPool();

    private readonly world: World = World.withPool(Vec2.of(0, 9.800000190734863), this.pool)!;

    private readonly fixed: Body = this.world.createBody(new BodyDef())!;

    private readonly bodies: IdentityHashMap<GDGameLayer, Entry> = new IdentityHashMap<GDGameLayer, Entry>();

    private readonly contactQueries: ArrayList<Entry> = new ArrayList<Entry>();

    private readonly joints: HashMap<Integer, Joint> = new HashMap<Integer, Joint>();

    private readonly cameraTargets: HashMap<string, GDGameLayer> = new HashMap<string, GDGameLayer>();

    followCamera(name: string, layer: GDGameLayer){
this.cameraTargets!.put(name, layer);
    
}


    private readonly templates: HashMap<string, Config> = new HashMap<string, Config>();

    private sequence: number= 0;

    private scale: number = 100;

    private rate: number = 1;
timeScale(...args: any[]): any {
   
   
    if (args.length === 1 && typeof args[0] === 'number') return this.timeScale$overload2(args[0]);
   
    if (args.length === 0) return this.timeScale$overload1();
   
   throw new TypeError('No matching overload: timeScale'); }
  
    timeScale$overload1(): number{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.rate;
    
}


    timeScale$overload2(rate: number){

                        if(rate >= 0)
                        
                                    {
                                    this.rate= rate;
    

                                    }
                                
}


    gravity(x: number, y: number){
this.world.setGravity(Vec2.of(jr$fround(x), jr$fround(y)));
    

                        for (const entry of this.bodies.values())
        {
entry.body.setAwake(true);
    
}

}


    private frame: number= 0;

    ready(): boolean{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.frame > 0;
    
}


    restorePlacement(layer: GDGameLayer){

                        if(!this.bodies.containsKey(layer))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return ;
    

                                    }
                                

    let entry = this.bodies.get(layer)!;;
    

    let anyType: GDObject = layer.gdObject;;
    
entry.x= anyType!.X();
    
entry.y= anyType!.Y();
    
entry.angle= anyType!.Angle$overload2();
    
entry.body.setTransform(this.center(anyType), jr$fround(Math.toRadians(entry.angle)));
    
entry.body.setLinearVelocity(new Vec2());
    
entry.body.setAngularVelocity(0);
    
entry.body.setAwake(true);
    
}


    public begin(scale: number, gravityX: number, gravityY: number){
this.cameraTargets!.clear();
    

                        if(this.frame == 0)
                        
                                    {
                                    this.scale= (scale > 0 ? jr$fround(scale) : 100);
    
this.world.setGravity(Vec2.of(jr$fround(gravityX), jr$fround(gravityY)));
    
this.world.setAutoClearForces(false);
    

                                    }
                                
this.frame= this.frame +1 | 0;
    
}


                //@Throws(Exception.constructor)
            
    public bind(layers: BasicArrayList, name: string, bodyType: string, shape: string, width: number, height: number, offsetX: number, offsetY: number, density: number, friction: number, restitution: number, gravityScale: number, linearDamping: number, angularDamping: number, fixedRotation: boolean, bullet: boolean, canSleep: boolean, category: number, mask: number, draggable: boolean, button: string, force: number, frequency: number, damping: number){

                        if(!this.templates.containsKey(name))
                        
                                    {
                                    
    let config = new GDPhysicsWorld.Config();;
    
config.body.type= (("Static" === bodyType) ? BodyType.STATIC : (("Kinematic" === bodyType) ? BodyType.KINEMATIC : BodyType.DYNAMIC));
    
config.body.bullet= bullet;
    
config.body.fixedRotation= fixedRotation;
    
config.body.allowSleep= canSleep;
    
config.body.gravityScale= jr$fround(gravityScale);
    
config.body.linearDamping= jr$fround(linearDamping);
    
config.body.angularDamping= jr$fround(angularDamping);
    
config.fixture.filter.categoryBits= category;
    
config.fixture.filter.maskBits= mask;
    
config.fixture.density= jr$fround(Math.max(0, density));
    
config.fixture.friction= jr$fround(Math.max(0, friction));
    
config.fixture.restitution= jr$fround(Math.max(0, restitution));
    
config.circle= ("Circle" === shape);
    
config.width= width;
    
config.height= height;
    
config.offsetX= offsetX;
    
config.offsetY= offsetY;
    
config.draggable= draggable;
    
config.button= button;
    
config.force= force;
    
config.frequency= frequency;
    
config.damping= damping;
    
this.templates.put(name, config);
    

                                    }
                                




                        for (
    let i: number = 0;i < layers.size(); i++)
        {

    let layer: GDGameLayer = layers.get(i) as GDGameLayer;;
    

                        if(layer.isDestroyed())
                        
                                    {
                                    

                        continue

                                    }
                                

    let entry = this.attach(layer, name)!;;
    

    let anyType: GDObject = layer.gdObject;;
    
entry.seen= this.frame;
    

                        if(entry.x != anyType!.X() || entry.y != anyType!.Y() || entry.angle != anyType!.Angle$overload2())
                        
                                    {
                                    entry.body.setTransform(this.center(anyType), jr$fround(Math.toRadians(anyType!.Angle$overload2())));
    
entry.body.setAwake(true);
    

                                    }
                                
}

}


    public configureActivation(anyType: string, behavior: string){
this.templates.get(anyType)!.activationName= behavior;
    
}


    public anchor(anyType: string, point: string, x: number, y: number){

                        if(this.frame == 1)
                        
                                    {
                                    this.templates.get(anyType)!.anchors.put(point, Vec2.of(jr$fround(x), jr$fround(y)));
    

                                    }
                                
}


    hasAnchor(layer: GDGameLayer, name: string): boolean{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.bodies.containsKey(layer) && (this.bodies.get(layer)!.config.anchors.containsKey(name) || jr$seqi("Centre", name) || jr$seqi("Center", name));
    
}


    anchorValue(layer: GDGameLayer, name: string, horizontal: boolean): number{

    let entry = this.bodies.get(layer)!;;
    

    let anyType: GDObject = layer.gdObject;;
    

                        if(!entry.config.anchors.containsKey(name))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return (horizontal ? anyType!.CenterX() : anyType!.CenterY());
    

                                    }
                                

    let point: Vec2 = entry.config.anchors.get(name)!;;
    

    let local: Vec2 = this.point(jr$fround(point.x *Math.abs(anyType!.scaleX)) -anyType!.width *0.5, jr$fround(point.y *Math.abs(anyType!.scaleY)) -anyType!.height *0.5)!;;
    

    let worldPoint: Vec2 = entry.body.getWorldPoint(local)!;;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return jr$fround(this.scale *((horizontal ? worldPoint!.x : worldPoint!.y)));
    
}


    point(x: number, y: number): Vec2{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return Vec2.of(jr$fround(x /this.scale), jr$fround(y /this.scale));;
    
}


    center(anyType: GDObject): Vec2{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.point(anyType!.X() +anyType!.width *0.5, anyType!.Y() +anyType!.height *0.5);;
    
}


    attach(layer: GDGameLayer, name: string): Entry{

                        if(this.bodies.containsKey(layer))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.bodies.get(layer);;
    

                                    }
                                

    let config = this.templates.get(name)!;;
    

                        if(config == 
                                    null
                                )
                        
                                    {
                                    


                            throw new IllegalStateException("Missing Physics2 definition " +name);
                    

                                    }
                                

    let anyType: GDObject = layer.gdObject;;
    
config.body.position.set(this.center(anyType));
    
config.body.angle= jr$fround(Math.toRadians(anyType!.Angle$overload2()));
    

    let body: Body = this.world.createBody(config.body)!;;
    

                        if(config.circle)
                        
                                    {
                                    
    let circle: CircleShape = new CircleShape();;
    
circle.m_p.set(this.point(config.offsetX, config.offsetY));
    

    let radius: number = (config.width > 0 ? config.width : (anyType!.width +anyType!.height | 0) *0.25);;
    
circle.m_radius= jr$fround(Math.max(0.1, radius) /this.scale);
    
config.fixture.shape= circle;
    

                                    }
                                
                        else {
                            
    let rectangle: PolygonShape = new PolygonShape();;
    

    let w: number = (config.width > 0 ? config.width : anyType!.width);;
    

    let h: number = (config.height > 0 ? config.height : anyType!.height);;
    
rectangle.setAsOrientedBox(jr$fround(Math.max(0.1, w) *0.5 /this.scale), jr$fround(Math.max(0.1, h) *0.5 /this.scale), this.point(config.offsetX, config.offsetY), 0);
    
config.fixture.shape= rectangle;
    

                        }
                            
body.createFixture(config.fixture);
    

    let entry = new GDPhysicsWorld.Entry(body, config, anyType);;
    
entry.seen= this.frame;
    
this.bodies.put(layer, entry);
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return entry;
    
}


    private readonly drives: IdentityHashMap<Joint, Drive> = new IdentityHashMap<Joint, Drive>();

                //@Throws(Exception.constructor)
            
    connect(type: string, first: GDGameLayer, second: GDGameLayer, data: GDInstruction): number{

                        if(first == second)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return 0;
    

                                    }
                                

    let a: Body = this.body(first)!;;
    

    let b: Body = this.body(second)!;;
    

                        if((type === "Physics2::AddMotorJoint"))
                        
                                    {
                                    
    let link: FrictionJointDef = new FrictionJointDef();;
    
link.bodyA= a;
    
link.bodyB= b;
    
link.collideConnected= GDPhysicsJoints.enabled(data.p(9));
    

    let drive = new GDPhysicsWorld.Drive(data, this.scale);;
    

    let handle: Joint = this.world.createJoint(link)!;;
    
this.drives.put(handle, drive);
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.add(handle);;
    

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.add(this.world.createJoint(GDPhysicsJoints.create(type, a, b, data, this.scale)));;
    
}


                //@Throws(Exception.constructor)
            
    gear(data: GDInstruction): number{

    let first: Joint = this.joints.get(jr$d2i(data.n(2)))!;;
    

    let second: Joint = this.joints.get(jr$d2i(data.n(3)))!;;
    

                        if(first == second ||  !(first instanceof RevoluteJoint || first instanceof PrismaticJoint) ||  !(second instanceof RevoluteJoint || second instanceof PrismaticJoint))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return 0;
    

                                    }
                                

    let gear: GearJointDef = new GearJointDef();;
    
gear.joint1= first;
    
gear.joint2= second;
    
gear.bodyA= first.getBodyB();
    
gear.bodyB= second.getBodyB();
    
gear.ratio= (data.p(4)!.length == 0 ? 1 : jr$fround(data.n(4)));
    
gear.collideConnected= GDPhysicsJoints.enabled(data.p(5));
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.add(this.world.createJoint(gear));;
    
}


    private inverseStep: number = 60;

    sleeping(layer: GDGameLayer): boolean{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.bodies.containsKey(layer) &&  !this.body(layer)!.isAwake();
    
}


    firstJointBody(layer: GDGameLayer, id: number): boolean{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.joints.containsKey(id) && this.bodies.containsKey(layer) && this.joints.get(id)!.getBodyA() == this.body(layer);
    
}


                //@Throws(Exception.constructor)
            
    changeGravityY(data: GDInstruction){
this.gravity(this.world.getGravity()!.x, data.speedValue(this.world.getGravity()!.y, 2));
    
}


    jointValue(property: string, id: number): number{

    let joint: Joint = this.joints.get(id)!;;
    

                        if(this.drives.containsKey(joint))
                        
                                    {
                                    
    let drive = this.drives.get(joint)!;;
    

                        if(("MotorJointOffsetX" === property))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return jr$fround(drive.offset.x *this.scale);
    

                                    }
                                

                        if(("MotorJointOffsetY" === property))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return jr$fround(drive.offset.y *this.scale);
    

                                    }
                                

                        if(("MotorJointAngularOffset" === property))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return Math.toDegrees(drive.angle);;
    

                                    }
                                

                        if(("MotorJointMaxForce" === property))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return drive.force;
    

                                    }
                                

                        if(("MotorJointMaxTorque" === property))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return drive.torque;
    

                                    }
                                

                        if(("MotorJointCorrectionFactor" === property))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return drive.correction;
    

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return 0;
    

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return GDPhysicsJointSettings.read(this.joints, joint, property, this.scale, this.inverseStep);;
    
}


                //@Throws(Exception.constructor)
            
    adjustJoint(type: string, data: GDInstruction){

    let id: number = jr$d2i(data.n(2));;
    

                        if(!this.joints.containsKey(id))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return ;
    

                                    }
                                

    let joint: Joint = this.joints.get(id)!;;
    

    let property: string = type.substring("Physics2::".length)!;;
    
joint.getBodyA()!.setAwake(true);
    
joint.getBodyB()!.setAwake(true);
    

                        if(property.startsWith("Enable"))
                        
                                    {
                                    
    let enabled: boolean = GDPhysicsJoints.enabled(data.p(3))!;;
    

                        if(joint instanceof RevoluteJoint)
                        
                                    {
                                    
                        if((property === "EnableRevoluteJointLimits"))
                        
                                    {
                                    (joint as RevoluteJoint).enableLimit(enabled);
    

                                    }
                                
                             else 
                        if((property === "EnableRevoluteJointMotor"))
                        
                                    {
                                    (joint as RevoluteJoint).enableMotor(enabled);
    

                                    }
                                

                                    }
                                
                             else 
                        if(joint instanceof PrismaticJoint)
                        
                                    {
                                    
                        if((property === "EnablePrismaticJointLimits"))
                        
                                    {
                                    (joint as PrismaticJoint).enableLimit(enabled);
    

                                    }
                                
                             else 
                        if((property === "EnablePrismaticJointMotor"))
                        
                                    {
                                    (joint as PrismaticJoint).enableMotor(enabled);
    

                                    }
                                

                                    }
                                
                             else 
                        if(joint instanceof WheelJoint && (property === "EnableWheelJointMotor"))
                        
                                    {
                                    (joint as WheelJoint).enableMotor(enabled);
    

                                    }
                                

                                    }
                                
                             else 
                        if((property === "RevoluteJointLimits") && joint instanceof RevoluteJoint)
                        
                                    {
                                    
    let lower: number = jr$fround(Math.toRadians(data.n(3)));;
    

    let upper: number = jr$fround(Math.toRadians(data.n(4)));;
    

                        if(lower <= upper)
                        
                                    {
                                    (joint as RevoluteJoint).setLimits(lower, upper);
    

                                    }
                                

                                    }
                                
                             else 
                        if((property === "PrismaticJointLimits") && joint instanceof PrismaticJoint)
                        
                                    {
                                    
    let lower: number = jr$fround(jr$fround(data.n(3)) /this.scale);;
    

    let upper: number = jr$fround(jr$fround(data.n(4)) /this.scale);;
    

                        if(lower <= upper)
                        
                                    {
                                    (joint as PrismaticJoint).setLimits(lower, upper);
    

                                    }
                                

                                    }
                                
                             else 
                        if(this.drives.containsKey(joint))
                        
                                    {
                                    
    let drive = this.drives.get(joint)!;;
    

                        if((property === "MotorJointOffset"))
                        
                                    {
                                    drive.offset.setXY(jr$fround(jr$fround(data.n(3)) /this.scale), jr$fround(jr$fround(data.n(4)) /this.scale));
    

                                    }
                                
                        else {
                            
    let value: number = jr$fround(data.speedValue(this.jointValue(property, id), 3));;
    

                        if((property === "MotorJointMaxForce") && value >= 0)
                        
                                    {
                                    drive.force= value;
    

                                    }
                                
                             else 
                        if((property === "MotorJointMaxTorque") && value >= 0)
                        
                                    {
                                    drive.torque= value;
    

                                    }
                                
                             else 
                        if((property === "MotorJointCorrectionFactor") && value >= 0 && value <= 1)
                        
                                    {
                                    drive.correction= value;
    

                                    }
                                
                             else 
                        if((property === "MotorJointAngularOffset"))
                        
                                    {
                                    drive.angle= jr$fround(Math.toRadians(value));
    

                                    }
                                

                        }
                            

                                    }
                                
                        else {
                            GDPhysicsJointSettings.update(joint, property, data.speedValue(this.jointValue(property, id), 3), this.scale);
    

                        }
                            
}


    add(joint: Joint): number{

    let id: number = (this.sequence= this.sequence +1 | 0);;
    
this.joints.put(id, joint);
    
joint.getBodyB()!.setAwake(true);
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return id;
    
}


    mouse(layer: GDGameLayer, x: number, y: number, force: number, frequency: number, damping: number): number{

    let joint: MouseJointDef = new MouseJointDef();;
    
joint.bodyA= this.fixed;
    
joint.bodyB= this.attach(layer, layer.gdObject!.name)!.body;
    
joint.target.set(this.point(x, y));
    
joint.maxForce= jr$fround(Math.max(0, force));
    
joint.frequencyHz= (frequency > 0 ? jr$fround(frequency) : 1);
    
joint.dampingRatio= jr$fround(Math.max(0, damping));
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.add(this.world.createJoint(joint));;
    
}


    target(id: number, x: number, y: number){

                        if(this.joints.get(id) instanceof MouseJoint)
                        
                                    {
                                    (this.joints.get(id) as MouseJoint).setTarget(this.point(x, y));
    

                                    }
                                
}


    remove(id: number){

                        if(this.joints.containsKey(id))
                        
                                    {
                                    
    let joint: Joint = this.joints.remove(id)!;;
    
this.drives.remove(joint);
    
this.world.destroyJoint(joint);
    

                                    }
                                
}


    pivot(layer: GDGameLayer, x: number, y: number, limit: boolean, reference: number, lower: number, upper: number, motor: boolean, speed: number, torque: number): number{

    let joint: RevoluteJointDef = new RevoluteJointDef();;
    
joint.initialize(this.fixed, this.attach(layer, layer.gdObject!.name)!.body, this.point(x, y));
    
joint.referenceAngle= jr$fround(Math.toRadians(reference));
    
joint.enableLimit= limit;
    
joint.lowerAngle= jr$fround(Math.toRadians(lower));
    
joint.upperAngle= jr$fround(Math.toRadians(upper));
    
joint.enableMotor= motor;
    
joint.motorSpeed= jr$fround(Math.toRadians(speed));
    
joint.maxMotorTorque= jr$fround(torque);
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.add(this.world.createJoint(joint));;
    
}


    reactionForce(id: number): number{

                        if(!this.joints.containsKey(id))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return 0;
    

                                    }
                                

    let force: Vec2 = new Vec2();;
    
this.joints.get(id)!.getReactionForce(60, force);
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return force.length();;
    
}


    body(layer: GDGameLayer): Body{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.attach(layer, layer.gdObject!.name)!.body;
    
}


    stationary(layer: GDGameLayer): boolean{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.body(layer)!.getType() == BodyType.STATIC;
    
}


    stationaryMode(layer: GDGameLayer){
this.body(layer)!.setType(BodyType.STATIC);
    
}


    fixedRotation(layer: GDGameLayer, fixed: boolean){

    let body: Body = this.body(layer)!;;
    

                        if(body.isFixedRotation() != fixed)
                        
                                    {
                                    
                        if(fixed)
                        
                                    {
                                    body.setAngularVelocity(0);
    

                                    }
                                
body.setFixedRotation(fixed);
    
body.setAwake(true);
    

                                    }
                                
}


    resizeCircle(layer: GDGameLayer, diameter: number){

    let entry = this.bodies.get(layer)!;;
    

                        if(entry == 
                                    null
                                 ||  !entry.config.circle)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return ;
    

                                    }
                                

    let circle: CircleShape = new CircleShape();;
    
circle.m_p.set(this.point(entry.config.offsetX, entry.config.offsetY));
    
circle.m_radius= jr$fround(Math.max(0.1, diameter *0.5) /this.scale);
    
entry.config.fixture.shape= circle;
    
entry.body.destroyFixture(entry.body.getFixtureList());
    
entry.body.createFixture(entry.config.fixture);
    
entry.body.setTransform(this.center(layer.gdObject), entry.body.getAngle());
    
}

velocity(...args: any[]): any {
   
   
    if (args.length === 3 && typeof args[1] === 'number' && typeof args[2] === 'number') return this.velocity$overload2(args[0], args[1], args[2]);
   
    if (args.length === 2 && typeof args[1] === 'boolean') return this.velocity$overload1(args[0], args[1]);
   
   throw new TypeError('No matching overload: velocity'); }
  
    velocity$overload1(layer: GDGameLayer, velocityX: boolean): number{

    let v: Vec2 = this.body(layer)!.getLinearVelocity()!;;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return jr$fround(((velocityX ? v.x : v.y)) *this.scale);
    
}


    velocity$overload2(layer: GDGameLayer, x: number, y: number){

    let body: Body = this.body(layer)!;;
    
body.setLinearVelocity(this.point(x, y));
    
body.setAwake(true);
    
}

damping(...args: any[]): any {
   
   
    if (args.length === 2 && typeof args[1] === 'number') return this.damping$overload2(args[0], args[1]);
   
    if (args.length === 1) return this.damping$overload1(args[0]);
   
   throw new TypeError('No matching overload: damping'); }
  
    damping$overload1(layer: GDGameLayer): number{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.body(layer)!.getLinearDamping();;
    
}


    damping$overload2(layer: GDGameLayer, value: number){
this.body(layer)!.setLinearDamping(jr$fround(Math.max(0, value)));
    
}


    torque(layer: GDGameLayer, value: number){
this.body(layer)!.applyTorque(jr$fround(value));
    
}


    dragging(layer: GDGameLayer): boolean{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.bodies.containsKey(layer) && this.bodies.get(layer)!.dragId > 0;
    
}


    release(layer: GDGameLayer){

                        if(this.dragging(layer))
                        
                                    {
                                    
    let entry = this.bodies.get(layer)!;;
    
this.remove(entry.dragId);
    
entry.dragId= 0;
    

                                    }
                                
}


    dragButton(layer: GDGameLayer, name: string){

                        if(this.bodies.containsKey(layer))
                        
                                    {
                                    this.bodies.get(layer)!.config.button= name;
    

                                    }
                                
}


    dragSetting(layer: GDGameLayer, property: string, value: number){

                        if(!this.bodies.containsKey(layer))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return ;
    

                                    }
                                

    let config = this.bodies.get(layer)!.config;;
    

                        if(("SetMaxForce" === property))
                        
                                    {
                                    config.force= value;
    

                                    }
                                

                        if(("SetFrequency" === property))
                        
                                    {
                                    config.frequency= value;
    

                                    }
                                

                        if(("SetDamping" === property))
                        
                                    {
                                    config.damping= value;
    

                                    }
                                
}


    mass(layer: GDGameLayer): number{

                        if(!this.bodies.containsKey(layer) &&  !this.templates.containsKey(layer.gdObject!.name))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return 0;
    

                                    }
                                

    let body: Body = this.body(layer)!;;
    
body.setAwake(true);
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return body.getMass();;
    
}


    massCenter(layer: GDGameLayer, horizontal: boolean): number{

                        if(!this.bodies.containsKey(layer) &&  !this.templates.containsKey(layer.gdObject!.name))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return (horizontal ? layer.gdObject!.CenterX() : layer.gdObject!.CenterY());
    

                                    }
                                

    let center: Vec2 = this.body(layer)!.getWorldCenter()!;;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return jr$fround(((horizontal ? center.x : center.y)) *this.scale);
    
}


    impulseToward(layer: GDGameLayer, magnitude: number, x: number, y: number, px: number, py: number){

    let position: Vec2 = this.body(layer)!.getPosition()!;;
    

    let angle: number = Math.atan2(y /this.scale -position.y, x /this.scale -position.x)!;;
    
this.impulseAt(layer, magnitude *Math.cos(angle), magnitude *Math.sin(angle), px, py);
    
}


    impulseAt(layer: GDGameLayer, x: number, y: number, px: number, py: number){
this.body(layer)!.applyLinearImpulse(Vec2.of(jr$fround(x), jr$fround(y)), this.point(px, py));
    
}


    forceAt(layer: GDGameLayer, x: number, y: number, px: number, py: number){
this.body(layer)!.applyForce(Vec2.of(jr$fround(x), jr$fround(y)), this.point(px, py));
    
}


    dynamic(layer: GDGameLayer){
this.attach(layer, layer.gdObject!.name)!.body.setType(BodyType.DYNAMIC);
    
}


    force(layer: GDGameLayer, strength: number, x: number, y: number, px: number, py: number){

    let body: Body = this.attach(layer, layer.gdObject!.name)!.body;;
    

    let direction: Vec2 = this.point(x, y)!.sub(body.getPosition())!;;
    

                        if(direction.normalize() > 0)
                        
                                    {
                                    body.applyForce(direction.mulLocal(jr$fround(strength)), this.point(px, py));
    

                                    }
                                
}

touching(...args: any[]): any {
   
   
    if (args.length === 3 && typeof args[2] === 'boolean') return this.touching$overload1(args[0], args[1], args[2]);
   
    if (args.length === 3 && typeof args[2] === 'boolean') return this.touching$overload2(args[0], args[1], args[2]);
   
   throw new TypeError('No matching overload: touching'); }
  
    touching$overload1(layer: GDGameLayer, others: ArrayList<GDGameLayer>, started: boolean): boolean{

                        for (const other of others)
        {

                        if(this.touching$overload2(layer, other, started))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return true;
    

                                    }
                                
}




                        //if statement needs to be on the same line and ternary does not work the same way.
                        return false;
    
}


    touching$overload2(layer: GDGameLayer, other: GDGameLayer, started: boolean): boolean{

                        if(!this.bodies.containsKey(layer))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return false;
    

                                    }
                                

    let entry = this.bodies.get(layer)!;;
    

                        if(!entry.trackingContacts)
                        
                                    {
                                    entry.trackingContacts= true;
    
entry.contacts.sample(entry.body);
    

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.bodies.containsKey(other) && entry.contacts.touching(this.bodies.get(other)!.body, started);
    
}


                //@Throws(Exception.constructor)
            
    public step(state: GDInstructionState, elapsed: number){
this.contactQueries!.clear();
    

    let it: Iterator<GDGameLayer> = this.bodies.keySet()!.iterator()!;;
    

        while(it.hasNext())
        {

    let layer: GDGameLayer = it.next()!;;
    

    let entry = this.bodies.get(layer)!;;
    

                        if(entry.seen == this.frame &&  !layer.isDestroyed())
                        
                                    {
                                    
    let anyType: GDObject = layer.gdObject;;
    

    let moved: boolean = (entry.x != anyType!.X() || entry.y != anyType!.Y()) && state.eventForces!.speed(layer) > 0;;
    

                        if(moved || entry.angle != anyType!.Angle$overload2())
                        
                                    {
                                    
    let position: Vec2 = (moved ? this.center(anyType) : entry.body.getPosition());;
    
entry.body.setTransform(position, jr$fround(Math.toRadians(anyType!.Angle$overload2())));
    
entry.body.setAwake(true);
    

                                    }
                                

                                    }
                                

                        if(entry.seen != this.frame || layer.isDestroyed())
                        
                                    {
                                    
    let joints: Iterator<Joint> = this.joints.values()!.iterator()!;;
    

        while(joints.hasNext())
        {

    let joint: Joint = joints.next()!;;
    

                        if(joint.getBodyB() == entry.body || joint.getBodyA() == entry.body)
                        
                                    {
                                    this.drives.remove(joint);
    
joints.remove();
    

                                    }
                                
}

this.world.destroyBody(entry.body);
    
it.remove();
    


                        continue

                                    }
                                

    let config = entry.config;;
    

                        if(config.activationName!.length > 0)
                        
                                    {
                                    
    let active: boolean = state.enabled(layer, config.activationName)!;;
    

                        if(entry.body.isActive() != active)
                        
                                    {
                                    
                        if(active)
                        
                                    {
                                    entry.body.setTransform(this.center(layer.gdObject), jr$fround(Math.toRadians(layer.gdObject!.Angle$overload2())));
    
entry.body.setAwake(true);
    

                                    }
                                
entry.body.setActive(active);
    

                                    }
                                

                        if(!active)
                        
                                    {
                                    
                        if(entry.dragId > 0)
                        
                                    {
                                    this.remove(entry.dragId);
    
entry.dragId= 0;
    

                                    }
                                
entry.contacts.begin(entry.body);
    


                        continue

                                    }
                                

                                    }
                                

                        if(entry.trackingContacts)
                        
                                    {
                                    this.contactQueries!.add(entry);
    

                                    }
                                

                        if(!config.draggable)
                        
                                    {
                                    

                        continue

                                    }
                                

                        if(entry.dragId == 0 && state.touchStarted && state.pointerDown$overload1(config.button))
                        
                                    {
                                    entry.dragPointer= state.physicsPress(layer);
    

                        if(entry.dragPointer != GDInstructionState.NO_PHYSICS_POINTER)
                        
                                    {
                                    entry.dragId= this.mouse(layer, state.physicsPointer(layer, entry.dragPointer, true, true), state.physicsPointer(layer, entry.dragPointer, true, false), config.force, config.frequency, config.damping);
    

                                    }
                                

                                    }
                                

                        if(entry.dragId > 0)
                        
                                    {
                                    
                        if(state.pointerDown$overload1(config.button) && state.physicsHeld(entry.dragPointer))
                        
                                    {
                                    this.target(entry.dragId, state.physicsPointer(layer, entry.dragPointer, false, true), state.physicsPointer(layer, entry.dragPointer, false, false));
    

                                    }
                                
                        else {
                            this.remove(entry.dragId);
    
entry.dragId= 0;
    

                        }
                            

                                    }
                                
}


                        if(elapsed <= 0)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return ;
    

                                    }
                                

                        if(this.rate == 0)
                        
                                    {
                                    this.world.clearForces();
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return ;
    

                                    }
                                

    let seconds: number = jr$fround(Number(jr$lmin(100, elapsed)) *this.rate /1000);;
    

                        for (const entry of this.contactQueries)
        {
entry.contacts.begin(entry.body);
    
}


    let steps: number = Math.min(60, Math.max(1, jr$d2i(Math.ceil(jr$fround(seconds *60)))))!;;
    




                        for (
    let frameIndex: number = 0;frameIndex < steps; frameIndex++)
        {

                        if(!this.drives.isEmpty())
                        
                                    {
                                    
                        for (const joint of this.drives.keySet())
        {
this.drives.get(joint)!.step(joint, jr$fround(seconds /jr$fround(steps)));
    
}


                                    }
                                

                        if(seconds > 0)
                        
                                    {
                                    this.inverseStep= jr$fround(jr$fround(steps) /seconds);
    

                                    }
                                
this.pool.step(this.world, jr$fround(seconds /jr$fround(steps)), 8, 4);
    

                        for (const entry of this.contactQueries)
        {
entry.contacts.sample(entry.body);
    
}

}

this.world.clearForces();
    

                        for (const layer of this.bodies.keySet())
        {

    let entry = this.bodies.get(layer)!;;
    

                        if(!entry.body.isActive() || entry.body.getType() == BodyType.STATIC)
                        
                                    {
                                    

                        continue

                                    }
                                

    let anyType: GDObject = layer.gdObject;;
    

    let position: Vec2 = entry.body.getPosition()!;;
    
entry.x= Math.round(jr$fround(jr$fround(position.x *this.scale) -jr$fround(anyType!.width) *0.5));
    
entry.y= Math.round(jr$fround(jr$fround(position.y *this.scale) -jr$fround(anyType!.height) *0.5));
    
entry.angle= (jr$l2i(jr$d2l(Math.round(Math.toDegrees(entry.body.getAngle()) % 360))) << 16 >> 16);
    
layer.setPosition(entry.x, entry.y, layer.getZP());
    

                        if(entry.angle != anyType!.Angle$overload2())
                        
                                    {
                                    anyType!.setAngle$overload2(entry.angle, layer);
    

                                    }
                                
layer.updateGDObject(elapsed);
    
entry.angle= anyType!.Angle$overload2();
    
}


                        for (const camera of this.cameraTargets!.keySet())
        {

    let target: GDGameLayer = this.cameraTargets!.get(camera)!;;
    

                        if(this.bodies.containsKey(target) &&  !target.isDestroyed())
                        
                                    {
                                    
    let focus: GDObject = target.gdObject;;
    

    let util: GDUtil = GDUtil.getInstance()!;;
    
state.centerWorldView(camera, (focus.X() +(focus.width /2 | 0) -(util.SceneWindowWidth() /2 | 0) | 0), (focus.Y() +(focus.height /2 | 0) -(util.SceneWindowHeight() /2 | 0) | 0));
    

                                    }
                                
}

this.cameraTargets!.clear();
    
}


}

