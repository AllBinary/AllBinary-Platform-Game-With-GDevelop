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

// Converts the JointConnector extension's marker sprites into Physics2 constraints. 
type GDJointConnector struct {
    Joint int
    Distance float64
    Frequency float64
    Damping float64
    BreakingForce float64
    Motor bool
    Speed float64
    Torque float64
    Limits bool
    Lower float64
    Upper float64
}

var GDJointConnector_ID string = "JointID"
var GDJointConnector_WELD_FREQUENCY float64 = 30.0
var GDJointConnector_WELD_DAMPING float64 = 1.0

func (this *GDJointConnector) initFields() {
    
    
    
    
    
    
    
    
    
    
    
}

func NewGDJointConnector() *GDJointConnector {
javaObject := new(GDJointConnector)
 return JavaInit_NewGDJointConnector(javaObject, javaObject) }
func JavaInit_NewGDJointConnector(this *GDJointConnector, javaSelf any) *GDJointConnector {
    
    this.initFields()
    return this
}


func (this *GDJointConnector) Configure(distance float64, frequency float64, damping float64, breakingForce float64, motor bool, speed float64, torque float64, limits bool, lower float64, upper float64) {
        this.Distance = distance
        this.Frequency = frequency
        this.Damping = damping
        this.BreakingForce = breakingForce
        this.Motor = motor
        this.Speed = speed
        this.Torque = torque
        this.Limits = limits
        this.Lower = lower
        this.Upper = upper
}


func GDJointConnector_Contains(area IGDObject, point IGDObject) bool {
area = JavaDesktopDynamic(area)

point = JavaDesktopDynamic(point)

        var angle float64 = (float64(area.Angle()) * math.Pi / 180); _ = angle
        var cos float64 = math.Cos(float64(angle)); _ = cos
        var sin float64 = math.Sin(float64(angle)); _ = sin
        var dx float64 = float64(point.CenterX() - area.CenterX()); _ = dx
        var dy float64 = float64(point.CenterY() - area.CenterY()); _ = dy
        return max(dx * cos + dy * sin, -(dx * cos + dy * sin)) <= float64(area.GDObject_().Width) * 0.5 && max(dy * cos - dx * sin, -(dy * cos - dx * sin)) <= float64(area.GDObject_().Height) * 0.5
}


func GDJointConnector_Number(value float64) string {
        return JavaDesktopString(value)
}


// throws Exception
func (this *GDJointConnector) Create(data *GDInstruction, operation string, marker IGDGameLayer, first IGDGameLayer, second IGDGameLayer, commonAnchor bool) int {
marker = JavaDesktopDynamic(marker)

first = JavaDesktopDynamic(first)

second = JavaDesktopDynamic(second)

        var a IGDObject = func() IGDObject { if commonAnchor { return marker.GDGameLayer_().GdObject }; return first.GDGameLayer_().GdObject }(); _ = a
        var b IGDObject = func() IGDObject { if commonAnchor { return marker.GDGameLayer_().GdObject }; return second.GDGameLayer_().GdObject }(); _ = b
        var x1 string = JavaDesktopString(a.CenterX()); _ = x1
        var y1 string = JavaDesktopString(a.CenterY()); _ = y1
        var x2 string = JavaDesktopString(b.CenterX()); _ = x2
        var y2 string = JavaDesktopString(b.CenterY()); _ = y2
        var angle string = JavaDesktopString(int(second.GDGameLayer_().GdObject.Angle()) - int(first.GDGameLayer_().GdObject.Angle())); _ = angle
        var args []string; _ = args
        var type_ string; _ = type_
        switch operation {
            case "CreateRevoluteJoints":
                type_ = "Physics2::AddRevoluteJointBetweenTwoBodies"
                args = []string{"", "", x1, y1, "", x2, y2, JavaDesktopString(this.Limits), angle, GDJointConnector_Number(this.Lower), GDJointConnector_Number(this.Upper), JavaDesktopString(this.Motor), GDJointConnector_Number(this.Speed), GDJointConnector_Number(this.Torque), "no", ""}
                break
            case "CreateWeldJoints":
                type_ = "Physics2::AddWeldJoint"
                args = []string{"", "", x1, y1, "", x2, y2, angle, GDJointConnector_Number(GDJointConnector_WELD_FREQUENCY), GDJointConnector_Number(GDJointConnector_WELD_DAMPING), "no", ""}
                break
            case "CreateDistanceJoints":
                type_ = "Physics2::AddDistanceJoint"
                args = []string{"", "", x1, y1, "", x2, y2, GDJointConnector_Number(this.Distance), GDJointConnector_Number(this.Frequency), GDJointConnector_Number(this.Damping), "no", ""}
                break
            case "CreateRopeJoints":
                type_ = "Physics2::AddRopeJoint"
                args = []string{"", "", x1, y1, "", x2, y2, GDJointConnector_Number(this.Distance), "no", ""}
                break
            default:
                return 0
        }
        var action *GDInstruction = NewGDInstruction(data.Scene, data.Game, make([]IBasicArrayList, 0), type_, false, args); _ = action
        return data.State.Physics().Connect(type_, first, second, action)
}


// throws Exception
func (this *GDJointConnector) Connect(data *GDInstruction, operation string, marker IGDGameLayer, bodies *ArrayList) {
marker = JavaDesktopDynamic(marker)

        if this.Joint != 0 || marker.IsDestroyed() {
            return
        }
        var common bool = (operation == "CreateWeldJoints") || (operation == "CreateRevoluteJoints"); _ = common
        var first IGDGameLayer = marker; _ = first
        for candidate := range Java_DesktopRange[IGDGameLayer](bodies) { _ = candidate;
            if candidate == first || candidate == marker || candidate.IsDestroyed() {
                continue
            }
            if !(func() bool { if common { return GDJointConnector_Contains(candidate.GDGameLayer_().GdObject, marker.GDGameLayer_().GdObject) }; return GDJointConnector_Contains(marker.GDGameLayer_().GdObject, candidate.GDGameLayer_().GdObject) }()) {
                continue
            }
            if first == marker {
                first = candidate
                GDInstruction_Link(first, marker)
            } else {
                this.Joint = this.Create(data, operation, marker, first, candidate, common)
                if this.Joint != 0 {
                    GDInstruction_Link(candidate, marker)
                    data.Variables.Set(marker.GDGameLayer_().GdObject, GDJointConnector_ID, this.Joint)
                }
                break
            }
        }
}


// throws Exception
func (this *GDJointConnector) Update(data *GDInstruction, operation string) bool {
        switch operation {
            case "SetBreakingForce":
                this.BreakingForce = data.N(2)
                break
            case "SetEnableMotor", "SetMotorEnabled":
                this.Motor = GDPhysicsJoints_Enabled(data.P(2))
                break
            case "SetMotorStrength":
                this.Torque = data.N(2)
                break
            case "SetMotorSpeed":
                this.Speed = data.N(2)
                break
            case "SetEnableAngleLimits":
                this.Limits = GDPhysicsJoints_Enabled(data.P(2))
                break
            case "SetClockwiseAngleLimit":
                this.Upper = data.N(2)
                break
            case "SetCounterClockwiseAngleLimit":
                this.Lower = data.N(2)
                break
            case "SetFrequency":
                this.Frequency = data.N(2)
                break
            case "SetDampingRatio":
                this.Damping = data.N(2)
                break
            case "SetMaxDistance":
                this.Distance = data.N(2)
                break
            case "BreakJointIfNeeded":
                if this.Joint > 0 && data.State.Physics().ReactionForce(this.Joint) >= this.BreakingForce {
                    data.State.Physics().Remove(this.Joint)
                    this.Joint = -1
                }
                break
            default:
                return false
        }
        return true
}


// throws Exception
func GDJointConnector_Execute(data *GDInstruction, type_ string, picked []IGDGameLayer, index int) bool {
        var operation string = type_[strings.LastIndex(type_, string("::")) + 2:]; _ = operation
        if strings.HasPrefix(operation, "Create") {
            var bodies *ArrayList = NewArrayList(); _ = bodies
            data.Collect(data.P(1), bodies)
            data.Collect(data.P(3), data.Selection)
            for marker := range Java_DesktopRange[IGDGameLayer](data.Selection) { _ = marker;
                data.State.JointConnector(marker).Connect(data, operation, marker, bodies)
            }
            return true
        }
        data.Collect(data.P(0), data.Selection)
        if index >= 0 {
            return index < data.Selection.Size() && data.State.JointConnector(Java_CollectionValue[IGDGameLayer](data.Selection.Get(index))).Update(data, operation)
        }
        for marker := range Java_DesktopRange[IGDGameLayer](picked) { _ = marker;
            if marker != nil && data.Selection.Contains(marker) {
                return data.State.JointConnector(marker).Update(data, operation)
            }
        }
        for marker := range Java_DesktopRange[IGDGameLayer](data.Selection) { _ = marker;
            if !data.State.JointConnector(marker).Update(data, operation) {
                return false
            }
        }
        return true
}

