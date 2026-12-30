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
    this := &GDPhysicsJointSettings{}
    return this
}


func GDPhysicsJointSettings_AxisAngle(axis *Vec2) float64 {
        return (float64(math.Atan2(float64(axis.Y), float64(axis.X))) * 180 / math.Pi)
}


func GDPhysicsJointSettings_Id(joints *HashMap, joint *Joint) int {
        /* Otherwise - statement - ForEachStmt */
        return 0
}


func GDPhysicsJointSettings_Read(joints *HashMap, joint *Joint, property string, scale float32, inverseDt float32) float64 {
        if func() bool { _, ok := any(joint).(*DistanceJoint); return ok }() {
            var current *DistanceJoint = func() *DistanceJoint { value := any(joint); if value == nil { var zero *DistanceJoint; return zero }; return value.(*DistanceJoint) }(); _ = current
            switch property {
                case "DistanceJointDampingRatio":
                    return current.GetDampingRatio()
                case "DistanceJointFrequency":
                    return current.GetFrequency()
                case "DistanceJointLength":
                    return current.GetLength() * scale
                default:
                    return 0.0
            }
        }
        if func() bool { _, ok := any(joint).(*RevoluteJoint); return ok }() {
            var current *RevoluteJoint = func() *RevoluteJoint { value := any(joint); if value == nil { var zero *RevoluteJoint; return zero }; return value.(*RevoluteJoint) }(); _ = current
            switch property {
                case "RevoluteJointReferenceAngle":
                    return (float64(current.GetReferenceAngle()) * 180 / math.Pi)
                case "RevoluteJointAngle":
                    return (float64(current.GetJointAngle()) * 180 / math.Pi)
                case "RevoluteJointSpeed":
                    return (float64(current.GetJointSpeed()) * 180 / math.Pi)
                case "RevoluteJointMinAngle":
                    return (float64(current.GetLowerLimit()) * 180 / math.Pi)
                case "RevoluteJointMaxAngle":
                    return (float64(current.GetUpperLimit()) * 180 / math.Pi)
                case "RevoluteJointMaxMotorTorque":
                    return current.GetMaxMotorTorque()
                case "RevoluteJointMotorTorque":
                    return current.GetMotorTorque(inverseDt)
                case "RevoluteJointMotorSpeed":
                    return (float64(current.GetMotorSpeed()) * 180 / math.Pi)
                case "RevoluteJointMotorEnabled":
                    return float64(func() int { if current.IsMotorEnabled() { return 1 }; return 0 }())
                case "RevoluteJointLimitsEnabled":
                    return float64(func() int { if current.IsLimitEnabled() { return 1 }; return 0 }())
                default:
                    return 0.0
            }
        }
        if func() bool { _, ok := any(joint).(*PrismaticJoint); return ok }() {
            var current *PrismaticJoint = func() *PrismaticJoint { value := any(joint); if value == nil { var zero *PrismaticJoint; return zero }; return value.(*PrismaticJoint) }(); _ = current
            switch property {
                case "PrismaticJointAxisAngle":
                    return GDPhysicsJointSettings_AxisAngle(current.GetLocalAxisA())
                case "PrismaticJointSpeed":
                    return current.GetJointSpeed() * scale
                case "PrismaticJointTranslation":
                    return current.GetJointTranslation() * scale
                case "PrismaticJointReferenceAngle":
                    return (float64(current.GetReferenceAngle()) * 180 / math.Pi)
                case "PrismaticJointMinTranslation":
                    return current.GetLowerLimit() * scale
                case "PrismaticJointMaxTranslation":
                    return current.GetUpperLimit() * scale
                case "PrismaticJointMotorForce":
                    return current.GetMotorForce(inverseDt)
                case "PrismaticJointMotorSpeed":
                    return current.GetMotorSpeed() * scale
                case "PrismaticJointMaxMotorForce":
                    return current.GetMaxMotorForce()
                case "PrismaticJointMotorEnabled":
                    return float64(func() int { if current.IsMotorEnabled() { return 1 }; return 0 }())
                case "PrismaticJointLimitsEnabled":
                    return float64(func() int { if current.IsLimitEnabled() { return 1 }; return 0 }())
                default:
                    return 0.0
            }
        }
        if func() bool { _, ok := any(joint).(*PulleyJoint); return ok }() {
            var current *PulleyJoint = func() *PulleyJoint { value := any(joint); if value == nil { var zero *PulleyJoint; return zero }; return value.(*PulleyJoint) }(); _ = current
            switch property {
                case "PulleyJointFirstLength":
                    return current.GetLengthA() * scale
                case "PulleyJointSecondLength":
                    return current.GetLengthB() * scale
                case "PulleyJointFirstGroundAnchorX":
                    return current.GetGroundAnchorA().X * scale
                case "PulleyJointFirstGroundAnchorY":
                    return current.GetGroundAnchorA().Y * scale
                case "PulleyJointSecondGroundAnchorX":
                    return current.GetGroundAnchorB().X * scale
                case "PulleyJointSecondGroundAnchorY":
                    return current.GetGroundAnchorB().Y * scale
                case "PulleyJointRatio":
                    return current.GetRatio()
                default:
                    return 0.0
            }
        }
        if func() bool { _, ok := any(joint).(*GearJoint); return ok }() {
            var current *GearJoint = func() *GearJoint { value := any(joint); if value == nil { var zero *GearJoint; return zero }; return value.(*GearJoint) }(); _ = current
            switch property {
                case "GearJointRatio":
                    return current.GetRatio()
                case "GearJointFirstJoint":
                    return GDPhysicsJointSettings_Id(joints, current.GetJoint1())
                case "GearJointSecondJoint":
                    return GDPhysicsJointSettings_Id(joints, current.GetJoint2())
                default:
                    return 0.0
            }
        }
        if func() bool { _, ok := any(joint).(*MouseJoint); return ok }() {
            var current *MouseJoint = func() *MouseJoint { value := any(joint); if value == nil { var zero *MouseJoint; return zero }; return value.(*MouseJoint) }(); _ = current
            switch property {
                case "MouseJointTargetX":
                    return current.GetTarget().X * scale
                case "MouseJointTargetY":
                    return current.GetTarget().Y * scale
                case "MouseJointMaxForce":
                    return current.GetMaxForce()
                case "MouseJointFrequency":
                    return current.GetFrequency()
                case "MouseJointDampingRatio":
                    return current.GetDampingRatio()
                default:
                    return 0.0
            }
        }
        if func() bool { _, ok := any(joint).(*WheelJoint); return ok }() {
            var current *WheelJoint = func() *WheelJoint { value := any(joint); if value == nil { var zero *WheelJoint; return zero }; return value.(*WheelJoint) }(); _ = current
            switch property {
                case "WheelJointAxisAngle":
                    return GDPhysicsJointSettings_AxisAngle(current.GetLocalAxisA())
                case "WheelJointTranslation":
                    return current.GetJointTranslation() * scale
                case "WheelJointSpeed":
                    return (float64(current.GetJointSpeed()) * 180 / math.Pi)
                case "WheelJointMaxMotorTorque":
                    return current.GetMaxMotorTorque()
                case "WheelJointMotorTorque":
                    return current.GetMotorTorque(inverseDt)
                case "WheelJointMotorSpeed":
                    return (float64(current.GetMotorSpeed()) * 180 / math.Pi)
                case "WheelJointFrequency":
                    return current.GetSpringFrequencyHz()
                case "WheelJointDampingRatio":
                    return current.GetSpringDampingRatio()
                case "WheelJointMotorEnabled":
                    return float64(func() int { if current.IsMotorEnabled() { return 1 }; return 0 }())
                default:
                    return 0.0
            }
        }
        if func() bool { _, ok := any(joint).(*FrictionJoint); return ok }() {
            var current *FrictionJoint = func() *FrictionJoint { value := any(joint); if value == nil { var zero *FrictionJoint; return zero }; return value.(*FrictionJoint) }(); _ = current
            switch property {
                case "FrictionJointMaxForce":
                    return current.GetMaxForce()
                case "FrictionJointMaxTorque":
                    return current.GetMaxTorque()
                default:
                    return 0.0
            }
        }
        if func() bool { _, ok := any(joint).(*RopeJoint); return ok }() {
            var current *RopeJoint = func() *RopeJoint { value := any(joint); if value == nil { var zero *RopeJoint; return zero }; return value.(*RopeJoint) }(); _ = current
            switch property {
                case "RopeJointMaxLength":
                    return current.GetMaxLength() * scale
                default:
                    return 0.0
            }
        }
        if func() bool { _, ok := any(joint).(*WeldJoint); return ok }() {
            var current *WeldJoint = func() *WeldJoint { value := any(joint); if value == nil { var zero *WeldJoint; return zero }; return value.(*WeldJoint) }(); _ = current
            switch property {
                case "WeldJointReferenceAngle":
                    return (float64(current.GetReferenceAngle()) * 180 / math.Pi)
                case "WeldJointFrequency":
                    return current.GetFrequency()
                case "WeldJointDampingRatio":
                    return current.GetDampingRatio()
                default:
                    return 0.0
            }
        }
        return 0.0
}


func GDPhysicsJointSettings_Update(joint *Joint, property string, value float64, scale float32) {
        if !Double_IsFinite(value) {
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

