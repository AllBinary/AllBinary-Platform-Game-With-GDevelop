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

// Per-instance aiming and post-event movement from the Turret behavior. 
type GDTurret struct {
    Name string
    Minimum float64
    Maximum float64
    SpeedMax float64
    Acceleration float64
    Deceleration float64
    Rotate bool
    Origin float64
    AngleField float64
    Speed float64
    Clockwise bool
    CounterClockwise bool
    Moved bool
}


func (this *GDTurret) initFields() {
    
    
    
    
    
    
    
    
    
    
    
    
    
}


func NewGDTurret(name string, minimum float64, maximum float64, speedMax float64, acceleration float64, deceleration float64, rotate bool) *GDTurret {
javaObject := new(GDTurret)
 return JavaInit_NewGDTurret(javaObject, javaObject, name, minimum, maximum, speedMax, acceleration, deceleration, rotate) }
func JavaInit_NewGDTurret(this *GDTurret, javaSelf any, name string, minimum float64, maximum float64, speedMax float64, acceleration float64, deceleration float64, rotate bool) *GDTurret {
    
    this.initFields()
        this.Name = name
        this.Minimum = minimum
        this.Maximum = maximum
        this.SpeedMax = speedMax
        this.Acceleration = acceleration
        this.Deceleration = deceleration
        this.Rotate = rotate
        this.AngleField = this.Limit((minimum + maximum) / 2.0)
        this.Origin = (minimum + maximum) / 2.0 - 180.0
    return this
}


func GDTurret_Degrees(value float64) float64 {
        return value - 360.0 * math.Floor(float64(value / 360.0))
}


func (this *GDTurret) Limit(value float64) float64 {
        if this.Minimum == this.Maximum {
            return GDTurret_Degrees(value)
        }
        if this.Minimum < this.Maximum {
            return max(this.Minimum, min(this.Maximum, value))
        }
        return value
}


func (this *GDTurret) Target(anyType IGDObject, x float64, y float64) float64 {
anyType = JavaDesktopDynamic(anyType)

        var direction float64 = (float64(math.Atan2(float64(y - float64(anyType.Y())), float64(x - float64(anyType.X())))) * 180 / math.Pi); _ = direction
        return this.Origin + GDTurret_Degrees(direction - this.Origin)
}


func (this *GDTurret) Angle() float64 {
        return this.AngleField
}


func (this *GDTurret) Moving() bool {
        return this.Moved
}


func (this *GDTurret) MoveClockwise() {
        this.Clockwise = true
}


func (this *GDTurret) MoveCounterClockwise() {
        this.CounterClockwise = true
}


func (this *GDTurret) MoveToward(anyType IGDObject, x float64, y float64, margin float64) {
anyType = JavaDesktopDynamic(anyType)

        var target float64 = this.Target(anyType, x, y); _ = target
        if this.Minimum < this.Maximum {
            if this.AngleField > target + margin {
                this.MoveCounterClockwise()
            }
            if this.AngleField < target - margin {
                this.MoveClockwise()
            }
        } else if this.Minimum == this.Maximum {
            if GDTurret_Degrees(180.0 + target - this.AngleField) < 180.0 - margin {
                this.MoveCounterClockwise()
            }
            if GDTurret_Degrees(180.0 + this.AngleField - target) < 180.0 - margin {
                this.MoveClockwise()
            }
        }
}


func (this *GDTurret) AimToward(layer IGDGameLayer, x float64, y float64) {
layer = JavaDesktopDynamic(layer)

        this.Aim(layer, this.Target(layer.GDGameLayer_().GdObject, x, y))
}


func (this *GDTurret) Aim(layer IGDGameLayer, value float64) {
layer = JavaDesktopDynamic(layer)

        this.AngleField = this.Limit(value)
        if this.Rotate {
            layer.GDGameLayer_().GdObject.SetAngle(int16(this.AngleField), layer)
        }
}


func (this *GDTurret) Step(layer IGDGameLayer, elapsedMillis int64) {
layer = JavaDesktopDynamic(layer)

        var seconds float64 = float64(elapsedMillis) / 1000.0; _ = seconds
        if this.Clockwise == this.CounterClockwise {
            if this.Speed > 0.0 {
                this.Speed = max(0.0, this.Speed - this.Deceleration * seconds)
            } else if this.Speed < 0.0 {
                this.Speed = min(0.0, this.Speed + this.Deceleration * seconds)
            }
        } else {
            this.Speed += (func() float64 { if this.Clockwise { return this.Acceleration }; return -this.Acceleration }()) * seconds
            this.Speed = max(-this.SpeedMax, min(this.SpeedMax, this.Speed))
        }
        this.Aim(layer, this.AngleField + this.Speed * seconds)
        this.Moved = this.Speed != 0.0
        this.Clockwise = false
        this.CounterClockwise = false
}

