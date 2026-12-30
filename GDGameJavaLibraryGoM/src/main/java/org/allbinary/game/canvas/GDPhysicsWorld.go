// Generated Code Do Not Modify

package allbinary

import (
    "errors"
    "fmt"
    "math"
    "math/rand"
    "os"
    "reflect"
    "runtime"
    "strconv"
    "strings"
    "time"
    "unicode"
)

var _ = errors.New
var _ = fmt.Sprint
var _ = math.Abs
var _ = rand.Float64
var _ = os.Exit
var _ = reflect.TypeOf
var _ = runtime.GC
var _ = strconv.Itoa
var _ = strings.Contains
var _ = time.Now
var _ = unicode.IsDigit

// One Box2D world per active scene. Only layouts with Physics2 request this class. 
type GDPhysicsWorld struct {
    Pool *GDPhysicsPool
    World *World
    Fixed *Body
    Bodies *JavaTypedMap[IGDGameLayer, *GDPhysicsWorld_Entry]
    ContactQueries *ArrayList
    Joints *JavaTypedMap[int, IJoint]
    CameraTargets *JavaTypedMap[string, IGDGameLayer]
    Templates *JavaTypedMap[string, *GDPhysicsWorld_Config]
    Sequence int
    Scale float32
    Rate float64
    Frame int
    Drives *JavaTypedMap[IJoint, *Drive]
    InverseStep float32
}


func (this *GDPhysicsWorld) initFields() {
    this.Pool = NewGDPhysicsPool()
    this.World = World_WithPool(Vec2_Of(0.0, 9.8), this.Pool)
    this.Fixed = this.World.CreateBody(NewBodyDef())
    this.Bodies = NewJavaTypedMap[IGDGameLayer, *GDPhysicsWorld_Entry]()
    this.ContactQueries = NewArrayList()
    this.Joints = NewJavaTypedMap[int, IJoint]()
    this.CameraTargets = NewJavaTypedMap[string, IGDGameLayer]()
    this.Templates = NewJavaTypedMap[string, *GDPhysicsWorld_Config]()
    
    this.Scale = 100.0
    this.Rate = 1.0
    
    this.Drives = NewJavaTypedMap[IJoint, *Drive]()
    this.InverseStep = 60.0
}

func NewGDPhysicsWorld() *GDPhysicsWorld {
javaObject := new(GDPhysicsWorld)
 return JavaInit_NewGDPhysicsWorld(javaObject, javaObject) }
func JavaInit_NewGDPhysicsWorld(this *GDPhysicsWorld, javaSelf any) *GDPhysicsWorld {
    
    this.initFields()
    return this
}


func (this *GDPhysicsWorld) FollowCamera(name string, layer IGDGameLayer) {
layer = JavaDesktopDynamic(layer)

        this.CameraTargets.Put(name, layer)
}


func (this *GDPhysicsWorld) TimeScale_1() float64 {
        return this.Rate
}

// Java overloads of GDPhysicsWorld.timeScale
func (this *GDPhysicsWorld) TimeScale(args ...any) any {
    for pass := 0; pass < 2; pass++ {
        if len(args) == 0 {
            return this.TimeScale_1()
        }
        if len(args) == 1 && Java_IsArg[float64](args[0], pass) {
            this.TimeScale_2(Java_Arg[float64](args[0]))
            return nil
        }
    }
    panic("No Java overload of GDPhysicsWorld.timeScale for the arguments")
}


func (this *GDPhysicsWorld) TimeScale_2(rate float64) {
        if rate >= 0.0 {
            this.Rate = rate
        }
}


func (this *GDPhysicsWorld) Gravity(x float64, y float64) {
        this.World.SetGravity(Vec2_Of(float32(x), float32(y)))
        for entry := range Java_DesktopRange[*GDPhysicsWorld_Entry](this.Bodies.Values()) { _ = entry;
            entry.Body.SetAwake(true)
        }
}


func (this *GDPhysicsWorld) Ready() bool {
        return this.Frame > 0
}


func (this *GDPhysicsWorld) RestorePlacement(layer IGDGameLayer) {
layer = JavaDesktopDynamic(layer)

        if !this.Bodies.ContainsKey(layer) {
            return
        }
        var entry *GDPhysicsWorld_Entry = Java_CollectionValue[*GDPhysicsWorld_Entry](this.Bodies.Get(layer)); _ = entry
        var anyType IGDObject = layer.GDGameLayer_().GdObject; _ = anyType
        entry.X = anyType.X()
        entry.Y = anyType.Y()
        entry.Angle = anyType.Angle()
        entry.Body.SetTransform(this.Center(anyType), float32((float64(entry.Angle) * math.Pi / 180)))
        entry.Body.SetLinearVelocity(NewVec2())
        entry.Body.SetAngularVelocity(0.0)
        entry.Body.SetAwake(true)
}


func (this *GDPhysicsWorld) Begin(scale float64, gravityX float64, gravityY float64) {
        this.CameraTargets.Clear()
        if this.Frame == 0 {
            this.Scale = func() float32 { if scale > 0.0 { return float32(scale) }; return 100.0 }()
            this.World.SetGravity(Vec2_Of(float32(gravityX), float32(gravityY)))
            this.World.SetAutoClearForces(false)
        }
        this.Frame++
}


// throws Exception
func (this *GDPhysicsWorld) Bind(layers IBasicArrayList, name string, bodyType string, shape string, width float64, height float64, offsetX float64, offsetY float64, density float64, friction float64, restitution float64, gravityScale float64, linearDamping float64, angularDamping float64, fixedRotation bool, bullet bool, canSleep bool, category int, mask int, draggable bool, button string, force float64, frequency float64, damping float64) {
layers = JavaDesktopDynamic(layers)

        if !this.Templates.ContainsKey(name) {
            var config *GDPhysicsWorld_Config = NewGDPhysicsWorld_Config(); _ = config
            config.Body.Type = func() *BodyType { if ("Static" == bodyType) { return (*BodyType_STATIC_Access()) }; return func() *BodyType { if ("Kinematic" == bodyType) { return (*BodyType_KINEMATIC_Access()) }; return (*BodyType_DYNAMIC_Access()) }() }()
            config.Body.Bullet = bullet
            config.Body.FixedRotation = fixedRotation
            config.Body.AllowSleep = canSleep
            config.Body.GravityScale = float32(gravityScale)
            config.Body.LinearDamping = float32(linearDamping)
            config.Body.AngularDamping = float32(angularDamping)
            config.Fixture.Filter.CategoryBits = category
            config.Fixture.Filter.MaskBits = mask
            config.Fixture.Density = float32(max(0.0, density))
            config.Fixture.Friction = float32(max(0.0, friction))
            config.Fixture.Restitution = float32(max(0.0, restitution))
            config.Circle = ("Circle" == shape)
            config.Width = width
            config.Height = height
            config.OffsetX = offsetX
            config.OffsetY = offsetY
            config.Draggable = draggable
            config.Button = button
            config.Force = force
            config.Frequency = frequency
            config.Damping = damping
            this.Templates.Put(name, config)
        }
        for i := int(0); i < layers.Size(); i++ {
            var layer IGDGameLayer = func() IGDGameLayer { value := any(layers.Get(i)); if value == nil { var zero IGDGameLayer; return zero }; return value.(IGDGameLayer) }(); _ = layer
            if layer.IsDestroyed() {
                continue
            }
            var entry *GDPhysicsWorld_Entry = this.Attach(layer, name); _ = entry
            var anyType IGDObject = layer.GDGameLayer_().GdObject; _ = anyType
            entry.Seen = this.Frame
            if entry.X != anyType.X() || entry.Y != anyType.Y() || int(entry.Angle) != int(anyType.Angle()) {
                entry.Body.SetTransform(this.Center(anyType), float32((float64(anyType.Angle()) * math.Pi / 180)))
                entry.Body.SetAwake(true)
            }
        }
}


func (this *GDPhysicsWorld) ConfigureActivation(anyType string, behavior string) {
        this.Templates.Get(anyType).ActivationName = behavior
}


func (this *GDPhysicsWorld) Anchor(anyType string, point string, x float64, y float64) {
        if this.Frame == 1 {
            this.Templates.Get(anyType).Anchors.Put(point, Vec2_Of(float32(x), float32(y)))
        }
}


func (this *GDPhysicsWorld) HasAnchor(layer IGDGameLayer, name string) bool {
layer = JavaDesktopDynamic(layer)

        return this.Bodies.ContainsKey(layer) && (this.Bodies.Get(layer).Config.Anchors.ContainsKey(name) || strings.EqualFold("Centre", name) || strings.EqualFold("Center", name))
}


func (this *GDPhysicsWorld) AnchorValue(layer IGDGameLayer, name string, horizontal bool) float64 {
layer = JavaDesktopDynamic(layer)

        var entry *GDPhysicsWorld_Entry = Java_CollectionValue[*GDPhysicsWorld_Entry](this.Bodies.Get(layer)); _ = entry
        var anyType IGDObject = layer.GDGameLayer_().GdObject; _ = anyType
        if !entry.Config.Anchors.ContainsKey(name) {
            return float64(func() int { if horizontal { return anyType.CenterX() }; return anyType.CenterY() }())
        }
        var point *Vec2 = Java_CollectionValue[*Vec2](entry.Config.Anchors.Get(name)); _ = point
        var local *Vec2 = this.Point(float64(point.X * max(anyType.GDObject_().ScaleX, -(anyType.GDObject_().ScaleX))) - float64(anyType.GDObject_().Width) * 0.5, float64(point.Y * max(anyType.GDObject_().ScaleY, -(anyType.GDObject_().ScaleY))) - float64(anyType.GDObject_().Height) * 0.5); _ = local
        var worldPoint *Vec2 = entry.Body.GetWorldPoint(local); _ = worldPoint
        return float64(this.Scale * (func() float32 { if horizontal { return worldPoint.X }; return worldPoint.Y }()))
}


func (this *GDPhysicsWorld) Point(x float64, y float64) *Vec2 {
        return Vec2_Of(float32((x / float64(this.Scale))), float32((y / float64(this.Scale))))
}


func (this *GDPhysicsWorld) Center(anyType IGDObject) *Vec2 {
anyType = JavaDesktopDynamic(anyType)

        return this.Point(float64(anyType.X()) + float64(anyType.GDObject_().Width) * 0.5, float64(anyType.Y()) + float64(anyType.GDObject_().Height) * 0.5)
}


func (this *GDPhysicsWorld) Attach(layer IGDGameLayer, name string) *GDPhysicsWorld_Entry {
layer = JavaDesktopDynamic(layer)

        if this.Bodies.ContainsKey(layer) {
            return this.Bodies.Get(layer)
        }
        var config *GDPhysicsWorld_Config = Java_CollectionValue[*GDPhysicsWorld_Config](this.Templates.Get(name)); _ = config
        if config == nil {
            panic(errors.New(JavaDesktopString("Missing Physics2 definition " + name)))
        }
        var anyType IGDObject = layer.GDGameLayer_().GdObject; _ = anyType
        config.Body.Position.Set(this.Center(anyType))
        config.Body.Angle = float32((float64(anyType.Angle()) * math.Pi / 180))
        var body *Body = this.World.CreateBody(config.Body); _ = body
        if config.Circle {
            var circle *CircleShape = NewCircleShape(); _ = circle
            circle.M_p.Set(this.Point(config.OffsetX, config.OffsetY))
            var radius float64 = func() float64 { if config.Width > 0.0 { return config.Width }; return float64((anyType.GDObject_().Width + anyType.GDObject_().Height)) * 0.25 }(); _ = radius
            circle.M_radius = float32((max(0.1, radius) / float64(this.Scale)))
            config.Fixture.Shape = circle
        } else {
            var rectangle *PolygonShape = NewPolygonShape(); _ = rectangle
            var w float64 = func() float64 { if config.Width > 0.0 { return config.Width }; return float64(anyType.GDObject_().Width) }(); _ = w
            var h float64 = func() float64 { if config.Height > 0.0 { return config.Height }; return float64(anyType.GDObject_().Height) }(); _ = h
            rectangle.SetAsOrientedBox(float32((max(0.1, w) * 0.5 / float64(this.Scale))), float32((max(0.1, h) * 0.5 / float64(this.Scale))), this.Point(config.OffsetX, config.OffsetY), 0.0)
            config.Fixture.Shape = rectangle
        }
        body.CreateFixture(config.Fixture)
        var entry *GDPhysicsWorld_Entry = NewGDPhysicsWorld_Entry(body, config, anyType); _ = entry
        entry.Seen = this.Frame
        this.Bodies.Put(layer, entry)
        return entry
}


// throws Exception
func (this *GDPhysicsWorld) Connect(type_ string, first IGDGameLayer, second IGDGameLayer, data *GDInstruction) int {
first = JavaDesktopDynamic(first)

second = JavaDesktopDynamic(second)

        if first == second {
            return 0
        }
        var a *Body = this.Body(first); _ = a
        var b *Body = this.Body(second); _ = b
        if (type_ == "Physics2::AddMotorJoint") {
            var link *FrictionJointDef = NewFrictionJointDef(); _ = link
            link.BodyA = a
            link.BodyB = b
            link.CollideConnected = GDPhysicsJoints_Enabled(data.P(9))
            var drive *Drive = NewDrive(data, this.Scale); _ = drive
            var handle IJoint = this.World.CreateJoint(link); _ = handle
            this.Drives.Put(handle, drive)
            return this.Add(handle)
        }
        return this.Add(this.World.CreateJoint(GDPhysicsJoints_Create(type_, a, b, data, this.Scale)))
}


// throws Exception
func (this *GDPhysicsWorld) Gear(data *GDInstruction) int {
        var first IJoint = Java_CollectionValue[IJoint](this.Joints.Get(int(data.N(2)))); _ = first
        var second IJoint = Java_CollectionValue[IJoint](this.Joints.Get(int(data.N(3)))); _ = second
        if first == second || !(func() bool { _, ok := any(first).(*RevoluteJoint); return ok }() || func() bool { _, ok := any(first).(*PrismaticJoint); return ok }()) || !(func() bool { _, ok := any(second).(*RevoluteJoint); return ok }() || func() bool { _, ok := any(second).(*PrismaticJoint); return ok }()) {
            return 0
        }
        var gear *GearJointDef = NewGearJointDef(); _ = gear
        gear.Joint1 = first
        gear.Joint2 = second
        gear.BodyA = first.GetBodyB()
        gear.BodyB = second.GetBodyB()
        gear.Ratio = func() float32 { if len(data.P(4)) == 0 { return 1.0 }; return float32(data.N(4)) }()
        gear.CollideConnected = GDPhysicsJoints_Enabled(data.P(5))
        return this.Add(this.World.CreateJoint(gear))
}


func (this *GDPhysicsWorld) Sleeping(layer IGDGameLayer) bool {
layer = JavaDesktopDynamic(layer)

        return this.Bodies.ContainsKey(layer) && !this.Body(layer).IsAwake()
}


func (this *GDPhysicsWorld) FirstJointBody(layer IGDGameLayer, id int) bool {
layer = JavaDesktopDynamic(layer)

        return this.Joints.ContainsKey(id) && this.Bodies.ContainsKey(layer) && this.Joints.Get(id).GetBodyA() == this.Body(layer)
}


// throws Exception
func (this *GDPhysicsWorld) ChangeGravityY(data *GDInstruction) {
        this.Gravity(float64(this.World.GetGravity().X), data.SpeedValue(float64(this.World.GetGravity().Y), 2))
}


func (this *GDPhysicsWorld) JointValue(property string, id int) float64 {
        var joint IJoint = Java_CollectionValue[IJoint](this.Joints.Get(id)); _ = joint
        if this.Drives.ContainsKey(joint) {
            var drive *Drive = Java_CollectionValue[*Drive](this.Drives.Get(joint)); _ = drive
            if ("MotorJointOffsetX" == property) {
                return float64(drive.Offset.X * this.Scale)
            }
            if ("MotorJointOffsetY" == property) {
                return float64(drive.Offset.Y * this.Scale)
            }
            if ("MotorJointAngularOffset" == property) {
                return (float64(drive.Angle) * 180 / math.Pi)
            }
            if ("MotorJointMaxForce" == property) {
                return float64(drive.Force)
            }
            if ("MotorJointMaxTorque" == property) {
                return float64(drive.Torque)
            }
            if ("MotorJointCorrectionFactor" == property) {
                return float64(drive.Correction)
            }
            return 0.0
        }
        return GDPhysicsJointSettings_Read(this.Joints, joint, property, this.Scale, this.InverseStep)
}


// throws Exception
func (this *GDPhysicsWorld) AdjustJoint(type_ string, data *GDInstruction) {
        var id int = int(data.N(2)); _ = id
        if !this.Joints.ContainsKey(id) {
            return
        }
        var joint IJoint = Java_CollectionValue[IJoint](this.Joints.Get(id)); _ = joint
        var property string = type_[len("Physics2::"):]; _ = property
        joint.GetBodyA().SetAwake(true)
        joint.GetBodyB().SetAwake(true)
        if strings.HasPrefix(property, "Enable") {
            var enabled bool = GDPhysicsJoints_Enabled(data.P(3)); _ = enabled
            if func() bool { _, ok := any(joint).(*RevoluteJoint); return ok }() {
                if (property == "EnableRevoluteJointLimits") {
                    (func() *RevoluteJoint { value := any(joint); if value == nil { var zero *RevoluteJoint; return zero }; return value.(*RevoluteJoint) }()).EnableLimit(enabled)
                } else if (property == "EnableRevoluteJointMotor") {
                    (func() *RevoluteJoint { value := any(joint); if value == nil { var zero *RevoluteJoint; return zero }; return value.(*RevoluteJoint) }()).EnableMotor(enabled)
                }
            } else if func() bool { _, ok := any(joint).(*PrismaticJoint); return ok }() {
                if (property == "EnablePrismaticJointLimits") {
                    (func() *PrismaticJoint { value := any(joint); if value == nil { var zero *PrismaticJoint; return zero }; return value.(*PrismaticJoint) }()).EnableLimit(enabled)
                } else if (property == "EnablePrismaticJointMotor") {
                    (func() *PrismaticJoint { value := any(joint); if value == nil { var zero *PrismaticJoint; return zero }; return value.(*PrismaticJoint) }()).EnableMotor(enabled)
                }
            } else if func() bool { _, ok := any(joint).(*WheelJoint); return ok }() && (property == "EnableWheelJointMotor") {
                (func() *WheelJoint { value := any(joint); if value == nil { var zero *WheelJoint; return zero }; return value.(*WheelJoint) }()).EnableMotor(enabled)
            }
        } else if (property == "RevoluteJointLimits") && func() bool { _, ok := any(joint).(*RevoluteJoint); return ok }() {
            var lower float32 = float32((float64(data.N(3)) * math.Pi / 180)); _ = lower
            var upper float32 = float32((float64(data.N(4)) * math.Pi / 180)); _ = upper
            if lower <= upper {
                (func() *RevoluteJoint { value := any(joint); if value == nil { var zero *RevoluteJoint; return zero }; return value.(*RevoluteJoint) }()).SetLimits(lower, upper)
            }
        } else if (property == "PrismaticJointLimits") && func() bool { _, ok := any(joint).(*PrismaticJoint); return ok }() {
            var lower float32 = float32(data.N(3)) / this.Scale; _ = lower
            var upper float32 = float32(data.N(4)) / this.Scale; _ = upper
            if lower <= upper {
                (func() *PrismaticJoint { value := any(joint); if value == nil { var zero *PrismaticJoint; return zero }; return value.(*PrismaticJoint) }()).SetLimits(lower, upper)
            }
        } else if this.Drives.ContainsKey(joint) {
            var drive *Drive = Java_CollectionValue[*Drive](this.Drives.Get(joint)); _ = drive
            if (property == "MotorJointOffset") {
                drive.Offset.SetXY(float32(data.N(3)) / this.Scale, float32(data.N(4)) / this.Scale)
            } else {
                var value float32 = float32(data.SpeedValue(this.JointValue(property, id), 3)); _ = value
                if (property == "MotorJointMaxForce") && value >= 0.0 {
                    drive.Force = value
                } else if (property == "MotorJointMaxTorque") && value >= 0.0 {
                    drive.Torque = value
                } else if (property == "MotorJointCorrectionFactor") && value >= 0.0 && value <= 1.0 {
                    drive.Correction = value
                } else if (property == "MotorJointAngularOffset") {
                    drive.Angle = float32((float64(value) * math.Pi / 180))
                }
            }
        } else {
            GDPhysicsJointSettings_Update(joint, property, data.SpeedValue(this.JointValue(property, id), 3), this.Scale)
        }
}


func (this *GDPhysicsWorld) Add(joint IJoint) int {
joint = JavaDesktopDynamic(joint)

        var id int = Java_PreIncrement(&this.Sequence); _ = id
        this.Joints.Put(id, joint)
        joint.GetBodyB().SetAwake(true)
        return id
}


func (this *GDPhysicsWorld) Mouse(layer IGDGameLayer, x float64, y float64, force float64, frequency float64, damping float64) int {
layer = JavaDesktopDynamic(layer)

        var joint *MouseJointDef = NewMouseJointDef(); _ = joint
        joint.BodyA = this.Fixed
        joint.BodyB = this.Attach(layer, layer.GDGameLayer_().GdObject.GDObject_().Name).Body
        joint.Target.Set(this.Point(x, y))
        joint.MaxForce = float32(max(0.0, force))
        joint.FrequencyHz = func() float32 { if frequency > 0.0 { return float32(frequency) }; return 1.0 }()
        joint.DampingRatio = float32(max(0.0, damping))
        return this.Add(this.World.CreateJoint(joint))
}


func (this *GDPhysicsWorld) Target(id int, x float64, y float64) {
        if func() bool { _, ok := any(this.Joints.Get(id)).(*MouseJoint); return ok }() {
            (func() *MouseJoint { value := any(this.Joints.Get(id)); if value == nil { var zero *MouseJoint; return zero }; return value.(*MouseJoint) }()).SetTarget(this.Point(x, y))
        }
}


func (this *GDPhysicsWorld) Remove(id int) {
        if this.Joints.ContainsKey(id) {
            var joint IJoint = Java_CollectionValue[IJoint](this.Joints.Remove(id)); _ = joint
            this.Drives.Remove(joint)
            this.World.DestroyJoint(joint)
        }
}


func (this *GDPhysicsWorld) Pivot(layer IGDGameLayer, x float64, y float64, limit bool, reference float64, lower float64, upper float64, motor bool, speed float64, torque float64) int {
layer = JavaDesktopDynamic(layer)

        var joint *RevoluteJointDef = NewRevoluteJointDef(); _ = joint
        joint.Initialize(this.Fixed, this.Attach(layer, layer.GDGameLayer_().GdObject.GDObject_().Name).Body, this.Point(x, y))
        joint.ReferenceAngle = float32((float64(reference) * math.Pi / 180))
        joint.EnableLimit = limit
        joint.LowerAngle = float32((float64(lower) * math.Pi / 180))
        joint.UpperAngle = float32((float64(upper) * math.Pi / 180))
        joint.EnableMotor = motor
        joint.MotorSpeed = float32((float64(speed) * math.Pi / 180))
        joint.MaxMotorTorque = float32(torque)
        return this.Add(this.World.CreateJoint(joint))
}


func (this *GDPhysicsWorld) ReactionForce(id int) float64 {
        if !this.Joints.ContainsKey(id) {
            return 0.0
        }
        var force *Vec2 = NewVec2(); _ = force
        this.Joints.Get(id).GetReactionForce(60, force)
        return float64(force.Length())
}


func (this *GDPhysicsWorld) Body(layer IGDGameLayer) *Body {
layer = JavaDesktopDynamic(layer)

        return this.Attach(layer, layer.GDGameLayer_().GdObject.GDObject_().Name).Body
}


func (this *GDPhysicsWorld) Stationary(layer IGDGameLayer) bool {
layer = JavaDesktopDynamic(layer)

        return this.Body(layer).GetType() == (*BodyType_STATIC_Access())
}


func (this *GDPhysicsWorld) StationaryMode(layer IGDGameLayer) {
layer = JavaDesktopDynamic(layer)

        this.Body(layer).SetType((*BodyType_STATIC_Access()))
}


func (this *GDPhysicsWorld) FixedRotation(layer IGDGameLayer, fixed bool) {
layer = JavaDesktopDynamic(layer)

        var body *Body = this.Body(layer); _ = body
        if body.IsFixedRotation() != fixed {
            if fixed {
                body.SetAngularVelocity(0.0)
            }
            body.SetFixedRotation(fixed)
            body.SetAwake(true)
        }
}


func (this *GDPhysicsWorld) ResizeCircle(layer IGDGameLayer, diameter int) {
layer = JavaDesktopDynamic(layer)

        var entry *GDPhysicsWorld_Entry = Java_CollectionValue[*GDPhysicsWorld_Entry](this.Bodies.Get(layer)); _ = entry
        if entry == nil || !entry.Config.Circle {
            return
        }
        var circle *CircleShape = NewCircleShape(); _ = circle
        circle.M_p.Set(this.Point(entry.Config.OffsetX, entry.Config.OffsetY))
        circle.M_radius = float32((max(0.1, float64(diameter) * 0.5) / float64(this.Scale)))
        entry.Config.Fixture.Shape = circle
        entry.Body.DestroyFixture(entry.Body.GetFixtureList())
        entry.Body.CreateFixture(entry.Config.Fixture)
        entry.Body.SetTransform(this.Center(layer.GDGameLayer_().GdObject), entry.Body.GetAngle())
}


func (this *GDPhysicsWorld) Velocity_1(layer IGDGameLayer, velocityX bool) float64 {
layer = JavaDesktopDynamic(layer)

        var v *Vec2 = this.Body(layer).GetLinearVelocity(); _ = v
        return float64((func() float32 { if velocityX { return v.X }; return v.Y }()) * this.Scale)
}

// Java overloads of GDPhysicsWorld.velocity
func (this *GDPhysicsWorld) Velocity(args ...any) any {
    for pass := 0; pass < 2; pass++ {
        if len(args) == 2 && Java_IsArg[IGDGameLayer](args[0], pass) && Java_IsArg[bool](args[1], pass) {
            return this.Velocity_1(Java_Arg[IGDGameLayer](args[0]), Java_Arg[bool](args[1]))
        }
        if len(args) == 3 && Java_IsArg[IGDGameLayer](args[0], pass) && Java_IsArg[float64](args[1], pass) && Java_IsArg[float64](args[2], pass) {
            this.Velocity_2(Java_Arg[IGDGameLayer](args[0]), Java_Arg[float64](args[1]), Java_Arg[float64](args[2]))
            return nil
        }
    }
    panic("No Java overload of GDPhysicsWorld.velocity for the arguments")
}


func (this *GDPhysicsWorld) Velocity_2(layer IGDGameLayer, x float64, y float64) {
layer = JavaDesktopDynamic(layer)

        var body *Body = this.Body(layer); _ = body
        body.SetLinearVelocity(this.Point(x, y))
        body.SetAwake(true)
}


func (this *GDPhysicsWorld) Damping_1(layer IGDGameLayer) float64 {
layer = JavaDesktopDynamic(layer)

        return float64(this.Body(layer).GetLinearDamping())
}

// Java overloads of GDPhysicsWorld.damping
func (this *GDPhysicsWorld) Damping(args ...any) any {
    for pass := 0; pass < 2; pass++ {
        if len(args) == 1 && Java_IsArg[IGDGameLayer](args[0], pass) {
            return this.Damping_1(Java_Arg[IGDGameLayer](args[0]))
        }
        if len(args) == 2 && Java_IsArg[IGDGameLayer](args[0], pass) && Java_IsArg[float64](args[1], pass) {
            this.Damping_2(Java_Arg[IGDGameLayer](args[0]), Java_Arg[float64](args[1]))
            return nil
        }
    }
    panic("No Java overload of GDPhysicsWorld.damping for the arguments")
}


func (this *GDPhysicsWorld) Damping_2(layer IGDGameLayer, value float64) {
layer = JavaDesktopDynamic(layer)

        this.Body(layer).SetLinearDamping(float32(max(0.0, value)))
}


func (this *GDPhysicsWorld) Torque(layer IGDGameLayer, value float64) {
layer = JavaDesktopDynamic(layer)

        this.Body(layer).ApplyTorque(float32(value))
}


func (this *GDPhysicsWorld) Dragging(layer IGDGameLayer) bool {
layer = JavaDesktopDynamic(layer)

        return this.Bodies.ContainsKey(layer) && this.Bodies.Get(layer).DragId > 0
}


func (this *GDPhysicsWorld) Release(layer IGDGameLayer) {
layer = JavaDesktopDynamic(layer)

        if this.Dragging(layer) {
            var entry *GDPhysicsWorld_Entry = Java_CollectionValue[*GDPhysicsWorld_Entry](this.Bodies.Get(layer)); _ = entry
            this.Remove(entry.DragId)
            entry.DragId = 0
        }
}


func (this *GDPhysicsWorld) DragButton(layer IGDGameLayer, name string) {
layer = JavaDesktopDynamic(layer)

        if this.Bodies.ContainsKey(layer) {
            this.Bodies.Get(layer).Config.Button = name
        }
}


func (this *GDPhysicsWorld) DragSetting(layer IGDGameLayer, property string, value float64) {
layer = JavaDesktopDynamic(layer)

        if !this.Bodies.ContainsKey(layer) {
            return
        }
        var config *GDPhysicsWorld_Config = this.Bodies.Get(layer).Config; _ = config
        if ("SetMaxForce" == property) {
            config.Force = value
        }
        if ("SetFrequency" == property) {
            config.Frequency = value
        }
        if ("SetDamping" == property) {
            config.Damping = value
        }
}


func (this *GDPhysicsWorld) Mass(layer IGDGameLayer) float64 {
layer = JavaDesktopDynamic(layer)

        if !this.Bodies.ContainsKey(layer) && !this.Templates.ContainsKey(layer.GDGameLayer_().GdObject.GDObject_().Name) {
            return 0.0
        }
        var body *Body = this.Body(layer); _ = body
        body.SetAwake(true)
        return float64(body.GetMass())
}


func (this *GDPhysicsWorld) MassCenter(layer IGDGameLayer, horizontal bool) float64 {
layer = JavaDesktopDynamic(layer)

        if !this.Bodies.ContainsKey(layer) && !this.Templates.ContainsKey(layer.GDGameLayer_().GdObject.GDObject_().Name) {
            return float64(func() int { if horizontal { return layer.GDGameLayer_().GdObject.CenterX() }; return layer.GDGameLayer_().GdObject.CenterY() }())
        }
        var center *Vec2 = this.Body(layer).GetWorldCenter(); _ = center
        return float64((func() float32 { if horizontal { return center.X }; return center.Y }()) * this.Scale)
}


func (this *GDPhysicsWorld) ImpulseToward(layer IGDGameLayer, magnitude float64, x float64, y float64, px float64, py float64) {
layer = JavaDesktopDynamic(layer)

        var position *Vec2 = this.Body(layer).GetPosition(); _ = position
        var angle float64 = math.Atan2(float64(y / float64(this.Scale) - float64(position.Y)), float64(x / float64(this.Scale) - float64(position.X))); _ = angle
        this.ImpulseAt(layer, magnitude * math.Cos(float64(angle)), magnitude * math.Sin(float64(angle)), px, py)
}


func (this *GDPhysicsWorld) ImpulseAt(layer IGDGameLayer, x float64, y float64, px float64, py float64) {
layer = JavaDesktopDynamic(layer)

        this.Body(layer).ApplyLinearImpulse(Vec2_Of(float32(x), float32(y)), this.Point(px, py))
}


func (this *GDPhysicsWorld) ForceAt(layer IGDGameLayer, x float64, y float64, px float64, py float64) {
layer = JavaDesktopDynamic(layer)

        this.Body(layer).ApplyForce(Vec2_Of(float32(x), float32(y)), this.Point(px, py))
}


func (this *GDPhysicsWorld) Dynamic(layer IGDGameLayer) {
layer = JavaDesktopDynamic(layer)

        this.Attach(layer, layer.GDGameLayer_().GdObject.GDObject_().Name).Body.SetType((*BodyType_DYNAMIC_Access()))
}


func (this *GDPhysicsWorld) Force(layer IGDGameLayer, strength float64, x float64, y float64, px float64, py float64) {
layer = JavaDesktopDynamic(layer)

        var body *Body = this.Attach(layer, layer.GDGameLayer_().GdObject.GDObject_().Name).Body; _ = body
        var direction *Vec2 = this.Point(x, y).Sub(body.GetPosition()); _ = direction
        if direction.Normalize() > 0.0 {
            body.ApplyForce(direction.MulLocal(float32(strength)), this.Point(px, py))
        }
}


func (this *GDPhysicsWorld) Touching_1(layer IGDGameLayer, others *ArrayList, started bool) bool {
layer = JavaDesktopDynamic(layer)

        for other := range Java_DesktopRange[IGDGameLayer](others) { _ = other;
            if this.Touching(layer, other, started) {
                return true
            }
        }
        return false
}

// Java overloads of GDPhysicsWorld.touching
func (this *GDPhysicsWorld) Touching(args ...any) bool {
    for pass := 0; pass < 2; pass++ {
        if len(args) == 3 && Java_IsArg[IGDGameLayer](args[0], pass) && Java_IsArg[*ArrayList](args[1], pass) && Java_IsArg[bool](args[2], pass) {
            return this.Touching_1(Java_Arg[IGDGameLayer](args[0]), Java_Arg[*ArrayList](args[1]), Java_Arg[bool](args[2]))
        }
        if len(args) == 3 && Java_IsArg[IGDGameLayer](args[0], pass) && Java_IsArg[IGDGameLayer](args[1], pass) && Java_IsArg[bool](args[2], pass) {
            return this.Touching_2(Java_Arg[IGDGameLayer](args[0]), Java_Arg[IGDGameLayer](args[1]), Java_Arg[bool](args[2]))
        }
    }
    panic("No Java overload of GDPhysicsWorld.touching for the arguments")
}


func (this *GDPhysicsWorld) Touching_2(layer IGDGameLayer, other IGDGameLayer, started bool) bool {
layer = JavaDesktopDynamic(layer)

other = JavaDesktopDynamic(other)

        if !this.Bodies.ContainsKey(layer) {
            return false
        }
        var entry *GDPhysicsWorld_Entry = Java_CollectionValue[*GDPhysicsWorld_Entry](this.Bodies.Get(layer)); _ = entry
        if !entry.TrackingContacts {
            entry.TrackingContacts = true
            entry.Contacts.Sample(entry.Body)
        }
        return this.Bodies.ContainsKey(other) && entry.Contacts.Touching(this.Bodies.Get(other).Body, started)
}


// throws Exception
func (this *GDPhysicsWorld) Step(state *GDInstructionState, elapsed int64) {
        this.ContactQueries.Clear()
        var it Iterator = this.Bodies.KeySet().Iterator(); _ = it
        for it.HasNext() {
            var layer IGDGameLayer = Java_CollectionValue[IGDGameLayer](it.Next()); _ = layer
            var entry *GDPhysicsWorld_Entry = Java_CollectionValue[*GDPhysicsWorld_Entry](this.Bodies.Get(layer)); _ = entry
            if entry.Seen == this.Frame && !layer.IsDestroyed() {
                var anyType IGDObject = layer.GDGameLayer_().GdObject; _ = anyType
                var moved bool = (entry.X != anyType.X() || entry.Y != anyType.Y()) && state.EventForces.Speed(layer) > 0.0; _ = moved
                if moved || int(entry.Angle) != int(anyType.Angle()) {
                    var position *Vec2 = func() *Vec2 { if moved { return this.Center(anyType) }; return entry.Body.GetPosition() }(); _ = position
                    entry.Body.SetTransform(position, float32((float64(anyType.Angle()) * math.Pi / 180)))
                    entry.Body.SetAwake(true)
                }
            }
            if entry.Seen != this.Frame || layer.IsDestroyed() {
                var joints Iterator = this.Joints.Values().Iterator(); _ = joints
                for joints.HasNext() {
                    var joint IJoint = Java_CollectionValue[IJoint](joints.Next()); _ = joint
                    if joint.GetBodyB() == entry.Body || joint.GetBodyA() == entry.Body {
                        this.Drives.Remove(joint)
                        joints.Remove()
                    }
                }
                this.World.DestroyBody(entry.Body)
                it.Remove()
                continue
            }
            var config *GDPhysicsWorld_Config = entry.Config; _ = config
            if len(config.ActivationName) > 0 {
                var active bool = state.Enabled(layer, config.ActivationName); _ = active
                if entry.Body.IsActive() != active {
                    if active {
                        entry.Body.SetTransform(this.Center(layer.GDGameLayer_().GdObject), float32((float64(layer.GDGameLayer_().GdObject.Angle()) * math.Pi / 180)))
                        entry.Body.SetAwake(true)
                    }
                    entry.Body.SetActive(active)
                }
                if !active {
                    if entry.DragId > 0 {
                        this.Remove(entry.DragId)
                        entry.DragId = 0
                    }
                    entry.Contacts.Begin(entry.Body)
                    continue
                }
            }
            if entry.TrackingContacts {
                this.ContactQueries.Add(entry)
            }
            if !config.Draggable {
                continue
            }
            if entry.DragId == 0 && state.TouchStarted && state.PointerDown(config.Button) {
                entry.DragPointer = state.PhysicsPress(layer)
                if entry.DragPointer != (*GDInstructionState_NO_PHYSICS_POINTER_Access()) {
                    entry.DragId = this.Mouse(layer, state.PhysicsPointer(layer, entry.DragPointer, true, true), state.PhysicsPointer(layer, entry.DragPointer, true, false), config.Force, config.Frequency, config.Damping)
                }
            }
            if entry.DragId > 0 {
                if state.PointerDown(config.Button) && state.PhysicsHeld(entry.DragPointer) {
                    this.Target(entry.DragId, state.PhysicsPointer(layer, entry.DragPointer, false, true), state.PhysicsPointer(layer, entry.DragPointer, false, false))
                } else {
                    this.Remove(entry.DragId)
                    entry.DragId = 0
                }
            }
        }
        if elapsed <= 0 {
            return
        }
        if this.Rate == 0.0 {
            this.World.ClearForces()
            return
        }
        var seconds float32 = float32((float64(min(100, elapsed)) * this.Rate / 1000.0)); _ = seconds
        for entry := range Java_DesktopRange[*GDPhysicsWorld_Entry](this.ContactQueries) { _ = entry;
            entry.Contacts.Begin(entry.Body)
        }
        var steps int = min(60, max(1, int(math.Ceil(float64(seconds * 60.0))))); _ = steps
        for frameIndex := int(0); frameIndex < steps; frameIndex++ {
            if !this.Drives.IsEmpty() {
                for joint := range Java_DesktopRange[IJoint](this.Drives.KeySet()) { _ = joint;
                    this.Drives.Get(joint).Step(joint, seconds / float32(steps))
                }
            }
            if seconds > 0.0 {
                this.InverseStep = float32(steps) / seconds
            }
            this.Pool.Step(this.World, seconds / float32(steps), 8, 4)
            for entry := range Java_DesktopRange[*GDPhysicsWorld_Entry](this.ContactQueries) { _ = entry;
                entry.Contacts.Sample(entry.Body)
            }
        }
        this.World.ClearForces()
        for layer := range Java_DesktopRange[IGDGameLayer](this.Bodies.KeySet()) { _ = layer;
            var entry *GDPhysicsWorld_Entry = Java_CollectionValue[*GDPhysicsWorld_Entry](this.Bodies.Get(layer)); _ = entry
            if !entry.Body.IsActive() || entry.Body.GetType() == (*BodyType_STATIC_Access()) {
                continue
            }
            var anyType IGDObject = layer.GDGameLayer_().GdObject; _ = anyType
            var position *Vec2 = entry.Body.GetPosition(); _ = position
            entry.X = int(math.Floor(float64(position.X * this.Scale - float32(anyType.GDObject_().Width) * 0.5) + 0.5))
            entry.Y = int(math.Floor(float64(position.Y * this.Scale - float32(anyType.GDObject_().Height) * 0.5) + 0.5))
            entry.Angle = int16(int64(math.Floor(float64(float64(math.Mod(float64((float64(entry.Body.GetAngle()) * 180 / math.Pi)), float64(360)))) + 0.5)))
            layer.SetPosition(entry.X, entry.Y, layer.GetZP())
            if int(entry.Angle) != int(anyType.Angle()) {
                anyType.SetAngle(entry.Angle, layer)
            }
            layer.UpdateGDObject(elapsed)
            entry.Angle = anyType.Angle()
        }
        for camera := range Java_DesktopRange[string](this.CameraTargets.KeySet()) { _ = camera;
            var target IGDGameLayer = Java_CollectionValue[IGDGameLayer](this.CameraTargets.Get(camera)); _ = target
            if this.Bodies.ContainsKey(target) && !target.IsDestroyed() {
                var focus IGDObject = target.GDGameLayer_().GdObject; _ = focus
                var util *GDUtil = GDUtil_GetInstance(); _ = util
                state.CenterWorldView(camera, focus.X() + focus.GDObject_().Width / 2 - util.SceneWindowWidth() / 2, focus.Y() + focus.GDObject_().Height / 2 - util.SceneWindowHeight() / 2)
            }
        }
        this.CameraTargets.Clear()
}

type GDPhysicsWorld_Config struct {
    ActivationName string
    Body *BodyDef
    Fixture *FixtureDef
    Anchors *JavaTypedMap[string, *Vec2]
    Circle bool
    Width float64
    Height float64
    OffsetX float64
    OffsetY float64
    Draggable bool
    Button string
    Force float64
    Frequency float64
    Damping float64
}


func (this *GDPhysicsWorld_Config) initFields() {
        this.ActivationName = ""
        this.Body = NewBodyDef()
        this.Fixture = NewFixtureDef()
        this.Anchors = NewJavaTypedMap[string, *Vec2]()
        
        
        
        
        
        
        this.Button = "Left"
        
        
        
}

func NewGDPhysicsWorld_Config() *GDPhysicsWorld_Config {
javaObject := new(GDPhysicsWorld_Config)
 return JavaInit_NewGDPhysicsWorld_Config(javaObject, javaObject) }
func JavaInit_NewGDPhysicsWorld_Config(this *GDPhysicsWorld_Config, javaSelf any) *GDPhysicsWorld_Config {
    
    this.initFields()
    return this
}

type GDPhysicsWorld_Entry struct {
    Body *Body
    Config *GDPhysicsWorld_Config
    X int
    Y int
    Angle int16
    Seen int
    DragId int
    DragPointer int
    TrackingContacts bool
    Contacts *GDPhysicsContacts
}


func (this *GDPhysicsWorld_Entry) initFields() {
        
        
        
        
        
        
        
        this.DragPointer = (*GDInstructionState_NO_PHYSICS_POINTER_Access())
        
        this.Contacts = NewGDPhysicsContacts()
}
    

    func NewGDPhysicsWorld_Entry(body *Body, config *GDPhysicsWorld_Config, anyType IGDObject) *GDPhysicsWorld_Entry {
anyType = JavaDesktopDynamic(anyType)

javaObject := new(GDPhysicsWorld_Entry)
 return JavaInit_NewGDPhysicsWorld_Entry(javaObject, javaObject, body, config, anyType) }
func JavaInit_NewGDPhysicsWorld_Entry(this *GDPhysicsWorld_Entry, javaSelf any, body *Body, config *GDPhysicsWorld_Config, anyType IGDObject) *GDPhysicsWorld_Entry {
anyType = JavaDesktopDynamic(anyType)

        
        this.initFields()
            this.Body = body
            this.Config = config
            this.X = anyType.X()
            this.Y = anyType.Y()
            this.Angle = anyType.Angle()
        return this
    }

// collision filtering, while a bounded impulse follows the requested relative pose.
type Drive struct {
    Offset *Vec2
    Angle float32
    Force float32
    Torque float32
    Correction float32
}


func (this *Drive) initFields() {
        
        
        
        
        
}
    

    func NewDrive(data *GDInstruction, scale float32) *Drive {
javaObject := new(Drive)
 return JavaInit_NewDrive(javaObject, javaObject, data, scale) }
func JavaInit_NewDrive(this *Drive, javaSelf any, data *GDInstruction, scale float32) *Drive {
        
        this.initFields()
            this.Offset = Vec2_Of(float32(data.N(3)) / scale, float32(data.N(4)) / scale)
            this.Angle = float32((float64(data.N(5)) * math.Pi / 180))
            this.Force = float32(max(0.0, data.N(6)))
            this.Torque = float32(max(0.0, data.N(7)))
            this.Correction = func() float32 { if len(data.P(8)) == 0 { return 0.3 }; return float32(max(0.0, min(1.0, data.N(8)))) }()
        return this
    }
    

    func (this *Drive) Step(joint IJoint, dt float32) {
joint = JavaDesktopDynamic(joint)

            var a *Body = joint.GetBodyA(); _ = a
            var b *Body = joint.GetBodyB(); _ = b
            var target *Vec2 = a.GetWorldPoint(this.Offset); _ = target
            var error_ *Vec2 = target.Sub(b.GetPosition()); _ = error_
            var desired *Vec2 = error_.MulLocal(this.Correction / dt).AddLocal(a.GetLinearVelocityFromWorldPoint(target)).SubLocal(b.GetLinearVelocity()); _ = desired
            var speed float32 = desired.Normalize(); _ = speed
            var arm float32 = Vec2_Cross(target.Sub(a.GetWorldCenter()), desired); _ = arm
            var inverse float32 = a.M_invMass + b.M_invMass + arm * arm * a.M_invI; _ = inverse
            if inverse > 0.0 && speed > 0.0 {
                var impulse *Vec2 = desired.MulLocal(min(this.Force * dt, speed / inverse)); _ = impulse
                b.ApplyLinearImpulse(impulse, b.GetWorldCenter())
                a.ApplyLinearImpulse(impulse.Negate(), target)
            }
            var angularInverse float32 = a.M_invI + b.M_invI; _ = angularInverse
            if angularInverse > 0.0 {
                var delta float32 = a.GetAngle() + this.Angle - b.GetAngle(); _ = delta
                var required float32 = (delta * this.Correction / dt + a.GetAngularVelocity() - b.GetAngularVelocity()) / angularInverse; _ = required
                var impulse float32 = max(-this.Torque * dt, min(this.Torque * dt, required)); _ = impulse
                b.ApplyAngularImpulse(impulse)
                a.ApplyAngularImpulse(-impulse)
            }
    }

