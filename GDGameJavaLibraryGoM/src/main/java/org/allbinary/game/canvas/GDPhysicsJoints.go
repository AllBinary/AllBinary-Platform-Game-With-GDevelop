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

// Build a constraint from the two independent world-space anchors supplied by Physics2. 
type GDPhysicsJoints struct {
}



func NewGDPhysicsJoints() *GDPhysicsJoints {
javaObject := new(GDPhysicsJoints)
 return JavaInit_NewGDPhysicsJoints(javaObject, javaObject) }
func JavaInit_NewGDPhysicsJoints(this *GDPhysicsJoints, javaSelf any) *GDPhysicsJoints {
    
    return this
}


func GDPhysicsJoints_Enabled(value string) bool {
        return strings.EqualFold("yes", value) || ("1" == value) || strings.EqualFold(value, "true")
}


func GDPhysicsJoints_Angle(degrees float64) float32 {
        return float32((float64(degrees) * math.Pi / 180))
}


func GDPhysicsJoints_Axis(owner *Body, degrees float64) *Vec2 {
        var angle float64 = (float64(degrees) * math.Pi / 180) - float64(owner.GetAngle()); _ = angle
        return Vec2_Of(float32(math.Cos(float64(angle))), float32(math.Sin(float64(angle))))
}


// throws Exception
func GDPhysicsJoints_Position(action *GDInstruction, index int, scale float32) *Vec2 {
        return Vec2_Of(float32(action.N(index)) / scale, float32(action.N(index + 1)) / scale)
}


// throws Exception
func GDPhysicsJoints_Create(type_ string, a *Body, b *Body, data *GDInstruction, scale float32) IJointDef {
        var first *Vec2 = GDPhysicsJoints_Position(data, 2, scale); _ = first
        var second *Vec2 = GDPhysicsJoints_Position(data, 5, scale); _ = second
        var localA *Vec2 = a.GetLocalPoint(first); _ = localA
        var localB *Vec2 = b.GetLocalPoint(second); _ = localB
        var result IJointDef; _ = result
        if ("Physics2::AddDistanceJoint" == type_) {
            var distance *DistanceJointDef = NewDistanceJointDef(); _ = distance
            distance.Initialize(a, b, first, second)
            if data.N(7) > 0.0 {
                distance.Length = float32(data.N(7)) / scale
            }
            distance.FrequencyHz = float32(max(0.0, data.N(8)))
            distance.DampingRatio = func() float32 { if len(data.P(9)) == 0 { return 1.0 }; return float32(max(0.0, data.N(9))) }()
            result = distance
        } else if ("Physics2::AddRevoluteJointBetweenTwoBodies" == type_) {
            var pivot *RevoluteJointDef = NewRevoluteJointDef(); _ = pivot
            pivot.LocalAnchorA.Set(localA)
            pivot.LocalAnchorB.Set(localB)
            pivot.EnableLimit = GDPhysicsJoints_Enabled(data.P(7))
            pivot.ReferenceAngle = GDPhysicsJoints_Angle(data.N(8))
            pivot.LowerAngle = GDPhysicsJoints_Angle(data.N(9))
            pivot.UpperAngle = GDPhysicsJoints_Angle(data.N(10))
            pivot.EnableMotor = GDPhysicsJoints_Enabled(data.P(11))
            pivot.MotorSpeed = GDPhysicsJoints_Angle(data.N(12))
            pivot.MaxMotorTorque = float32(max(0.0, data.N(13)))
            result = pivot
        } else if ("Physics2::AddPrismaticJoint" == type_) {
            var slider *PrismaticJointDef = NewPrismaticJointDef(); _ = slider
            slider.LocalAnchorA.Set(localA)
            slider.LocalAnchorB.Set(localB)
            slider.LocalAxisA.Set(GDPhysicsJoints_Axis(a, data.N(7)))
            slider.ReferenceAngle = GDPhysicsJoints_Angle(data.N(8))
            slider.EnableLimit = GDPhysicsJoints_Enabled(data.P(9))
            slider.LowerTranslation = float32(data.N(10)) / scale
            slider.UpperTranslation = float32(data.N(11)) / scale
            slider.EnableMotor = GDPhysicsJoints_Enabled(data.P(12))
            slider.MotorSpeed = float32(data.N(13)) / scale
            slider.MaxMotorForce = float32(max(0.0, data.N(14)))
            result = slider
        } else if ("Physics2::AddPulleyJoint" == type_) {
            var pulley *PulleyJointDef = NewPulleyJointDef(); _ = pulley
            var ratio float32 = float32(data.N(13)); _ = ratio
            pulley.Initialize(a, b, GDPhysicsJoints_Position(data, 7, scale), GDPhysicsJoints_Position(data, 9, scale), first, second, func() float32 { if ratio > 0.0 { return ratio }; return 1.0 }())
            if data.N(11) > 0.0 {
                pulley.LengthA = float32(data.N(11)) / scale
            }
            if data.N(12) > 0.0 {
                pulley.LengthB = float32(data.N(12)) / scale
            }
            result = pulley
        } else if ("Physics2::AddWheelJoint" == type_) {
            var wheel *WheelJointDef = NewWheelJointDef(); _ = wheel
            wheel.LocalAnchorA.Set(localA)
            wheel.LocalAnchorB.Set(localB)
            wheel.LocalAxisA.Set(GDPhysicsJoints_Axis(a, data.N(7)))
            wheel.FrequencyHz = func() float32 { if data.N(8) > 0.0 { return float32(data.N(8)) }; return 1.0 }()
            wheel.DampingRatio = float32(max(0.0, data.N(9)))
            wheel.EnableMotor = GDPhysicsJoints_Enabled(data.P(10))
            wheel.MotorSpeed = GDPhysicsJoints_Angle(data.N(11))
            wheel.MaxMotorTorque = float32(max(0.0, data.N(12)))
            result = wheel
        } else if ("Physics2::AddWeldJoint" == type_) {
            var weld *WeldJointDef = NewWeldJointDef(); _ = weld
            weld.LocalAnchorA.Set(localA)
            weld.LocalAnchorB.Set(localB)
            weld.ReferenceAngle = GDPhysicsJoints_Angle(data.N(7))
            weld.FrequencyHz = func() float32 { if data.N(8) > 0.0 { return float32(data.N(8)) }; return 1.0 }()
            weld.DampingRatio = float32(max(0.0, data.N(9)))
            result = weld
        } else if ("Physics2::AddRopeJoint" == type_) {
            var rope *RopeJointDef = NewRopeJointDef(); _ = rope
            rope.LocalAnchorA.Set(localA)
            rope.LocalAnchorB.Set(localB)
            rope.MaxLength = func() float32 { if data.N(7) > 0.0 { return float32(data.N(7)) / scale }; return float32(second.Sub(first).Length()) }()
            result = rope
        } else if ("Physics2::AddFrictionJoint" == type_) {
            var friction *FrictionJointDef = NewFrictionJointDef(); _ = friction
            friction.LocalAnchorA.Set(localA)
            friction.LocalAnchorB.Set(localB)
            friction.MaxForce = float32(max(0.0, data.N(7)))
            friction.MaxTorque = float32(max(0.0, data.N(8)))
            result = friction
        } else {
            panic(errors.New(JavaDesktopString(type_)))
        }
        result.JointDef_().BodyA = a
        result.JointDef_().BodyB = b
        result.JointDef_().CollideConnected = GDPhysicsJoints_Enabled(data.P(data.ParameterCount() - 2))
        return result
}

