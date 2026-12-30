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

// Property conversion between GDevelop pixels/degrees and JBox2D metres/radians. 
type GDPhysicsJointSettings struct {
}


func NewGDPhysicsJointSettings() *GDPhysicsJointSettings {
javaObject := new(GDPhysicsJointSettings)
 return JavaInit_NewGDPhysicsJointSettings(javaObject, javaObject) }
func JavaInit_NewGDPhysicsJointSettings(this *GDPhysicsJointSettings, javaSelf any) *GDPhysicsJointSettings {
    
    return this
}


func GDPhysicsJointSettings_AxisAngle(axis *Vec2) float64 {
        return (float64(math.Atan2(float64(axis.Y), float64(axis.X))) * 180 / math.Pi)
}


func GDPhysicsJointSettings_Id(joints *JavaTypedMap[int, IJoint], joint IJoint) int {
joint = JavaDesktopDynamic(joint)

        for key := range Java_DesktopRange[int](joints.KeySet()) { _ = key;
            if joint == joints.Get(key) {
                return key
            }
        }
        return 0
}


func GDPhysicsJointSettings_Read(joints *JavaTypedMap[int, IJoint], joint IJoint, property string, scale float32, inverseDt float32) float64 {
joint = JavaDesktopDynamic(joint)

        if func() bool { _, ok := any(joint).(*DistanceJoint); return ok }() {
            var current *DistanceJoint = func() *DistanceJoint { value := any(joint); if value == nil { var zero *DistanceJoint; return zero }; return value.(*DistanceJoint) }(); _ = current
            if ("DistanceJointDampingRatio" == property) {
                return float64(current.GetDampingRatio())
            }
            if ("DistanceJointFrequency" == property) {
                return float64(current.GetFrequency())
            }
            if ("DistanceJointLength" == property) {
                return float64(current.GetLength() * scale)
            }
            return 0.0
        }
        if func() bool { _, ok := any(joint).(*RevoluteJoint); return ok }() {
            var current *RevoluteJoint = func() *RevoluteJoint { value := any(joint); if value == nil { var zero *RevoluteJoint; return zero }; return value.(*RevoluteJoint) }(); _ = current
            if ("RevoluteJointReferenceAngle" == property) {
                return (float64(current.GetReferenceAngle()) * 180 / math.Pi)
            }
            if ("RevoluteJointAngle" == property) {
                return (float64(current.GetJointAngle()) * 180 / math.Pi)
            }
            if ("RevoluteJointSpeed" == property) {
                return (float64(current.GetJointSpeed()) * 180 / math.Pi)
            }
            if ("RevoluteJointMinAngle" == property) {
                return (float64(current.GetLowerLimit()) * 180 / math.Pi)
            }
            if ("RevoluteJointMaxAngle" == property) {
                return (float64(current.GetUpperLimit()) * 180 / math.Pi)
            }
            if ("RevoluteJointMaxMotorTorque" == property) {
                return float64(current.GetMaxMotorTorque())
            }
            if ("RevoluteJointMotorTorque" == property) {
                return float64(current.GetMotorTorque(inverseDt))
            }
            if ("RevoluteJointMotorSpeed" == property) {
                return (float64(current.GetMotorSpeed()) * 180 / math.Pi)
            }
            if ("RevoluteJointMotorEnabled" == property) {
                return float64(func() int { if current.IsMotorEnabled() { return 1 }; return 0 }())
            }
            if ("RevoluteJointLimitsEnabled" == property) {
                return float64(func() int { if current.IsLimitEnabled() { return 1 }; return 0 }())
            }
            return 0.0
        }
        if func() bool { _, ok := any(joint).(*PrismaticJoint); return ok }() {
            var current *PrismaticJoint = func() *PrismaticJoint { value := any(joint); if value == nil { var zero *PrismaticJoint; return zero }; return value.(*PrismaticJoint) }(); _ = current
            if ("PrismaticJointAxisAngle" == property) {
                return GDPhysicsJointSettings_AxisAngle(current.GetLocalAxisA())
            }
            if ("PrismaticJointSpeed" == property) {
                return float64(current.GetJointSpeed() * scale)
            }
            if ("PrismaticJointTranslation" == property) {
                return float64(current.GetJointTranslation() * scale)
            }
            if ("PrismaticJointReferenceAngle" == property) {
                return (float64(current.GetReferenceAngle()) * 180 / math.Pi)
            }
            if ("PrismaticJointMinTranslation" == property) {
                return float64(current.GetLowerLimit() * scale)
            }
            if ("PrismaticJointMaxTranslation" == property) {
                return float64(current.GetUpperLimit() * scale)
            }
            if ("PrismaticJointMotorForce" == property) {
                return float64(current.GetMotorForce(inverseDt))
            }
            if ("PrismaticJointMotorSpeed" == property) {
                return float64(current.GetMotorSpeed() * scale)
            }
            if ("PrismaticJointMaxMotorForce" == property) {
                return float64(current.GetMaxMotorForce())
            }
            if ("PrismaticJointMotorEnabled" == property) {
                return float64(func() int { if current.IsMotorEnabled() { return 1 }; return 0 }())
            }
            if ("PrismaticJointLimitsEnabled" == property) {
                return float64(func() int { if current.IsLimitEnabled() { return 1 }; return 0 }())
            }
            return 0.0
        }
        if func() bool { _, ok := any(joint).(*PulleyJoint); return ok }() {
            var current *PulleyJoint = func() *PulleyJoint { value := any(joint); if value == nil { var zero *PulleyJoint; return zero }; return value.(*PulleyJoint) }(); _ = current
            if ("PulleyJointFirstLength" == property) {
                return float64(current.GetLengthA() * scale)
            }
            if ("PulleyJointSecondLength" == property) {
                return float64(current.GetLengthB() * scale)
            }
            if ("PulleyJointFirstGroundAnchorX" == property) {
                return float64(current.GetGroundAnchorA().X * scale)
            }
            if ("PulleyJointFirstGroundAnchorY" == property) {
                return float64(current.GetGroundAnchorA().Y * scale)
            }
            if ("PulleyJointSecondGroundAnchorX" == property) {
                return float64(current.GetGroundAnchorB().X * scale)
            }
            if ("PulleyJointSecondGroundAnchorY" == property) {
                return float64(current.GetGroundAnchorB().Y * scale)
            }
            if ("PulleyJointRatio" == property) {
                return float64(current.GetRatio())
            }
            return 0.0
        }
        if func() bool { _, ok := any(joint).(*GearJoint); return ok }() {
            var current *GearJoint = func() *GearJoint { value := any(joint); if value == nil { var zero *GearJoint; return zero }; return value.(*GearJoint) }(); _ = current
            if ("GearJointRatio" == property) {
                return float64(current.GetRatio())
            }
            if ("GearJointFirstJoint" == property) {
                return float64(GDPhysicsJointSettings_Id(joints, current.GetJoint1()))
            }
            if ("GearJointSecondJoint" == property) {
                return float64(GDPhysicsJointSettings_Id(joints, current.GetJoint2()))
            }
            return 0.0
        }
        if func() bool { _, ok := any(joint).(*MouseJoint); return ok }() {
            var current *MouseJoint = func() *MouseJoint { value := any(joint); if value == nil { var zero *MouseJoint; return zero }; return value.(*MouseJoint) }(); _ = current
            if ("MouseJointTargetX" == property) {
                return float64(current.GetTarget().X * scale)
            }
            if ("MouseJointTargetY" == property) {
                return float64(current.GetTarget().Y * scale)
            }
            if ("MouseJointMaxForce" == property) {
                return float64(current.GetMaxForce())
            }
            if ("MouseJointFrequency" == property) {
                return float64(current.GetFrequency())
            }
            if ("MouseJointDampingRatio" == property) {
                return float64(current.GetDampingRatio())
            }
            return 0.0
        }
        if func() bool { _, ok := any(joint).(*WheelJoint); return ok }() {
            var current *WheelJoint = func() *WheelJoint { value := any(joint); if value == nil { var zero *WheelJoint; return zero }; return value.(*WheelJoint) }(); _ = current
            if ("WheelJointAxisAngle" == property) {
                return GDPhysicsJointSettings_AxisAngle(current.GetLocalAxisA())
            }
            if ("WheelJointTranslation" == property) {
                return float64(current.GetJointTranslation() * scale)
            }
            if ("WheelJointSpeed" == property) {
                return (float64(current.GetJointSpeed()) * 180 / math.Pi)
            }
            if ("WheelJointMaxMotorTorque" == property) {
                return float64(current.GetMaxMotorTorque())
            }
            if ("WheelJointMotorTorque" == property) {
                return float64(current.GetMotorTorque(inverseDt))
            }
            if ("WheelJointMotorSpeed" == property) {
                return (float64(current.GetMotorSpeed()) * 180 / math.Pi)
            }
            if ("WheelJointFrequency" == property) {
                return float64(current.GetSpringFrequencyHz())
            }
            if ("WheelJointDampingRatio" == property) {
                return float64(current.GetSpringDampingRatio())
            }
            if ("WheelJointMotorEnabled" == property) {
                return float64(func() int { if current.IsMotorEnabled() { return 1 }; return 0 }())
            }
            return 0.0
        }
        if func() bool { _, ok := any(joint).(*FrictionJoint); return ok }() {
            var current *FrictionJoint = func() *FrictionJoint { value := any(joint); if value == nil { var zero *FrictionJoint; return zero }; return value.(*FrictionJoint) }(); _ = current
            if ("FrictionJointMaxForce" == property) {
                return float64(current.GetMaxForce())
            }
            if ("FrictionJointMaxTorque" == property) {
                return float64(current.GetMaxTorque())
            }
            return 0.0
        }
        if func() bool { _, ok := any(joint).(*RopeJoint); return ok }() {
            var current *RopeJoint = func() *RopeJoint { value := any(joint); if value == nil { var zero *RopeJoint; return zero }; return value.(*RopeJoint) }(); _ = current
            if ("RopeJointMaxLength" == property) {
                return float64(current.GetMaxLength() * scale)
            }
            return 0.0
        }
        if func() bool { _, ok := any(joint).(*WeldJoint); return ok }() {
            var current *WeldJoint = func() *WeldJoint { value := any(joint); if value == nil { var zero *WeldJoint; return zero }; return value.(*WeldJoint) }(); _ = current
            if ("WeldJointReferenceAngle" == property) {
                return (float64(current.GetReferenceAngle()) * 180 / math.Pi)
            }
            if ("WeldJointFrequency" == property) {
                return float64(current.GetFrequency())
            }
            if ("WeldJointDampingRatio" == property) {
                return float64(current.GetDampingRatio())
            }
            return 0.0
        }
        return 0.0
}


func GDPhysicsJointSettings_Update(joint IJoint, property string, value float64, scale float32) {
joint = JavaDesktopDynamic(joint)

        if math.IsNaN(float64(value)) || math.IsInf(float64(value), 0) {
            return
        }
        var v float32 = float32(value); _ = v
        if func() bool { _, ok := any(joint).(*DistanceJoint); return ok }() {
            var target *DistanceJoint = func() *DistanceJoint { value := any(joint); if value == nil { var zero *DistanceJoint; return zero }; return value.(*DistanceJoint) }(); _ = target
            if (property == "DistanceJointLength") && v > 0.0 {
                target.SetLength(v / scale)
            } else if (property == "DistanceJointFrequency") && v >= 0.0 {
                target.SetFrequency(v)
            } else if (property == "DistanceJointDampingRatio") && v >= 0.0 {
                target.SetDampingRatio(v)
            }
        } else if func() bool { _, ok := any(joint).(*RevoluteJoint); return ok }() {
            var target *RevoluteJoint = func() *RevoluteJoint { value := any(joint); if value == nil { var zero *RevoluteJoint; return zero }; return value.(*RevoluteJoint) }(); _ = target
            if (property == "RevoluteJointMaxMotorTorque") && v >= 0.0 {
                target.SetMaxMotorTorque(v)
            } else if (property == "RevoluteJointMotorSpeed") {
                target.SetMotorSpeed(float32((float64(value) * math.Pi / 180)))
            }
        } else if func() bool { _, ok := any(joint).(*PrismaticJoint); return ok }() {
            var target *PrismaticJoint = func() *PrismaticJoint { value := any(joint); if value == nil { var zero *PrismaticJoint; return zero }; return value.(*PrismaticJoint) }(); _ = target
            if (property == "PrismaticJointMaxMotorForce") && v >= 0.0 {
                target.SetMaxMotorForce(v)
            } else if (property == "PrismaticJointMotorSpeed") {
                target.SetMotorSpeed(v / scale)
            }
        } else if func() bool { _, ok := any(joint).(*MouseJoint); return ok }() {
            var target *MouseJoint = func() *MouseJoint { value := any(joint); if value == nil { var zero *MouseJoint; return zero }; return value.(*MouseJoint) }(); _ = target
            if (property == "MouseJointFrequency") && v >= 0.0 {
                target.SetFrequency(v)
            } else if (property == "MouseJointDampingRatio") && v >= 0.0 {
                target.SetDampingRatio(v)
            } else if (property == "MouseJointMaxForce") && v >= 0.0 {
                target.SetMaxForce(v)
            }
        } else if func() bool { _, ok := any(joint).(*WheelJoint); return ok }() {
            var target *WheelJoint = func() *WheelJoint { value := any(joint); if value == nil { var zero *WheelJoint; return zero }; return value.(*WheelJoint) }(); _ = target
            if (property == "WheelJointFrequency") && v >= 0.0 {
                target.SetSpringFrequencyHz(v)
            } else if (property == "WheelJointDampingRatio") && v >= 0.0 {
                target.SetSpringDampingRatio(v)
            } else if (property == "WheelJointMaxMotorTorque") && v >= 0.0 {
                target.SetMaxMotorTorque(v)
            } else if (property == "WheelJointMotorSpeed") {
                target.SetMotorSpeed(float32((float64(value) * math.Pi / 180)))
            }
        } else if func() bool { _, ok := any(joint).(*WeldJoint); return ok }() {
            var target *WeldJoint = func() *WeldJoint { value := any(joint); if value == nil { var zero *WeldJoint; return zero }; return value.(*WeldJoint) }(); _ = target
            if (property == "WeldJointFrequency") && v >= 0.0 {
                target.SetFrequency(v)
            } else if (property == "WeldJointDampingRatio") && v >= 0.0 {
                target.SetDampingRatio(v)
            }
        } else if func() bool { _, ok := any(joint).(*FrictionJoint); return ok }() {
            var target *FrictionJoint = func() *FrictionJoint { value := any(joint); if value == nil { var zero *FrictionJoint; return zero }; return value.(*FrictionJoint) }(); _ = target
            if (property == "FrictionJointMaxTorque") && v >= 0.0 {
                target.SetMaxTorque(v)
            } else if (property == "FrictionJointMaxForce") && v >= 0.0 {
                target.SetMaxForce(v)
            }
        } else if func() bool { _, ok := any(joint).(*GearJoint); return ok }() && (property == "GearJointRatio") {
            (func() *GearJoint { value := any(joint); if value == nil { var zero *GearJoint; return zero }; return value.(*GearJoint) }()).SetRatio(v)
        } else if func() bool { _, ok := any(joint).(*RopeJoint); return ok }() && (property == "RopeJointMaxLength") && v > 0.0 {
            (func() *RopeJoint { value := any(joint); if value == nil { var zero *RopeJoint; return zero }; return value.(*RopeJoint) }()).SetMaxLength(v / scale)
        }
}

