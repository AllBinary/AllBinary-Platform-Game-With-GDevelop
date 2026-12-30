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

// Permanent polar forces applied from event-defined projectile behaviors, in scene pixels/second. 
type GDEventForces struct {
    Motions *WeakHashMap[*GDObject, *GDEventForces_Motion]
}


func (this *GDEventForces) initFields() {
    this.Motions = NewWeakHashMap()
}

func NewGDEventForces() *GDEventForces {
    this := &GDEventForces{}
    this.initFields()
    return this
}


func (this *GDEventForces) SetVelocity(layer *GDGameLayer, x float64, y float64) {
        var motion *GDEventForces_Motion = NewGDEventForces_Motion(); _ = motion
        motion.Vx = x
        motion.Vy = y
        this.Motions.Put(layer.GdObject, motion)
}


func (this *GDEventForces) Add(layer *GDGameLayer, degrees float64, speed float64) {
        if !this.Motions.ContainsKey(layer.GdObject) {
            this.Motions.Put(layer.GdObject, NewGDEventForces_Motion())
        }
        var motion *GDEventForces_Motion = this.Motions.Get(layer.GdObject); _ = motion
        motion.Vx += math.Cos(float64((float64(degrees) * math.Pi / 180))) * speed
        motion.Vy += math.Sin(float64((float64(degrees) * math.Pi / 180))) * speed
}


func (this *GDEventForces) Speed(layer *GDGameLayer) float64 {
        if !this.Motions.ContainsKey(layer.GdObject) {
            return 0.0
        }
        var motion *GDEventForces_Motion = this.Motions.Get(layer.GdObject); _ = motion
        return math.Hypot(float64(motion.Vx), float64(motion.Vy))
}


func (this *GDEventForces) Angle(layer *GDGameLayer) float64 {
        if !this.Motions.ContainsKey(layer.GdObject) {
            return layer.GdObject.ForceAngle()
        }
        var motion *GDEventForces_Motion = this.Motions.Get(layer.GdObject); _ = motion
        return float64(math.Mod(float64((360.0 + (float64(math.Atan2(float64(motion.Vy), float64(motion.Vx))) * 180 / math.Pi))), float64(360)))
}


func (this *GDEventForces) ReflectNormal(layer *GDGameLayer, nx float64, ny float64) {
        if !this.Motions.ContainsKey(layer.GdObject) {
            return
        }
        var motion *GDEventForces_Motion = this.Motions.Get(layer.GdObject); _ = motion
        var dot float64 = motion.Vx * nx + motion.Vy * ny; _ = dot
        if dot >= 0.0 {
            return
        }
        motion.Vx -= 2.0 * dot * nx
        motion.Vy -= 2.0 * dot * ny
        motion.XFraction = 0
        motion.YFraction = 0
}


func (this *GDEventForces) Reflect(layer *GDGameLayer, horizontal bool, sign int) {
        if !this.Motions.ContainsKey(layer.GdObject) {
            return
        }
        var motion *GDEventForces_Motion = this.Motions.Get(layer.GdObject); _ = motion
        if horizontal {
            motion.Vx = sign * max(motion.Vx, -(motion.Vx))
            motion.XFraction = 0
        } else {
            motion.Vy = sign * max(motion.Vy, -(motion.Vy))
            motion.YFraction = 0
        }
}


func (this *GDEventForces) Stop(layer *GDGameLayer) {
        this.Motions.Remove(layer.GdObject)
        layer.StopForce()
}


// throws Exception
func (this *GDEventForces) Impulse(layer *GDGameLayer, degrees float64, speed float64, elapsed int64) {
        if elapsed <= 0 || layer.IsDestroyed() {
            return
        }
        if !this.Motions.ContainsKey(layer.GdObject) {
            this.Motions.Put(layer.GdObject, NewGDEventForces_Motion())
        }
        var motion *GDEventForces_Motion = this.Motions.Get(layer.GdObject); _ = motion
        var distance float64 = speed * float64(elapsed) / 1000.0; _ = distance
        this.Advance(layer, motion, math.Cos(float64((float64(degrees) * math.Pi / 180))) * distance, math.Sin(float64((float64(degrees) * math.Pi / 180))) * distance, elapsed)
}


func (this *GDEventForces) Component(layer *GDGameLayer, horizontal bool, frame int64) float64 {
        var motion *GDEventForces_Motion = this.Motions.Get(layer.GdObject); _ = motion
        if motion == nil {
            return 0.0
        }
        var base float64 = func() float64 { if horizontal { return motion.Vx }; return motion.Vy }(); _ = base
        if motion.ImpulseFrame != frame {
            return base
        }
        return base + (func() any { if horizontal { return motion.FrameX }; return motion.FrameY }())
}


func (this *GDEventForces) ImpulseXY_1(layer *GDGameLayer, vx float64, vy float64, elapsed int64) {
        this.MoveBy(layer, vx * float64(elapsed) / 1000.0, vy * float64(elapsed) / 1000.0, elapsed)
}

// Java overloads of GDEventForces.impulseXY
func (this *GDEventForces) ImpulseXY(args ...any) {
    for pass := 0; pass < 2; pass++ {
        if len(args) == 4 && Java_IsArg[*GDGameLayer](args[0], pass) && Java_IsArg[float64](args[1], pass) && Java_IsArg[float64](args[2], pass) && Java_IsArg[int64](args[3], pass) {
            this.ImpulseXY_1(Java_Arg[*GDGameLayer](args[0]), Java_Arg[float64](args[1]), Java_Arg[float64](args[2]), Java_Arg[int64](args[3]))
            return
        }
        if len(args) == 5 && Java_IsArg[*GDGameLayer](args[0], pass) && Java_IsArg[float64](args[1], pass) && Java_IsArg[float64](args[2], pass) && Java_IsArg[int64](args[3], pass) && Java_IsArg[int64](args[4], pass) {
            this.ImpulseXY_2(Java_Arg[*GDGameLayer](args[0]), Java_Arg[float64](args[1]), Java_Arg[float64](args[2]), Java_Arg[int64](args[3]), Java_Arg[int64](args[4]))
            return
        }
    }
    panic("No Java overload of GDEventForces.impulseXY for the arguments")
}


func (this *GDEventForces) ImpulseXY_2(layer *GDGameLayer, vx float64, vy float64, elapsed int64, frame int64) {
        this.ImpulseXY(layer, vx, vy, elapsed)
        var motion *GDEventForces_Motion = this.Motions.Get(layer.GdObject); _ = motion
        if motion.ImpulseFrame != frame {
            motion.FrameX = 0
            motion.FrameY = 0
            motion.ImpulseFrame = frame
        }
        motion.FrameX += vx
        motion.FrameY += vy
}


func (this *GDEventForces) MoveBy(layer *GDGameLayer, dx float64, dy float64, elapsed int64) {
        if !this.Motions.ContainsKey(layer.GdObject) {
            this.Motions.Put(layer.GdObject, NewGDEventForces_Motion())
        }
        this.Advance(layer, this.Motions.Get(layer.GdObject), dx, dy, elapsed)
}


// throws Exception
func (this *GDEventForces) Rotate(layer *GDGameLayer, degrees float64) {
        if !this.Motions.ContainsKey(layer.GdObject) {
            this.Motions.Put(layer.GdObject, NewGDEventForces_Motion())
        }
        var motion *GDEventForces_Motion = this.Motions.Get(layer.GdObject); _ = motion
        motion.AngleFraction += degrees
        var turn int = int(int64(math.Floor(float64(motion.AngleFraction) + 0.5))); _ = turn
        motion.AngleFraction -= turn
        if turn != 0 {
            layer.GdObject.SetAngle(int16((layer.GdObject.Angle() + turn)), layer)
        }
}


func (this *GDEventForces) Advance(layer *GDGameLayer, motion *GDEventForces_Motion, x float64, y float64, elapsed int64) {
        motion.XFraction += x
        motion.YFraction += y
        var dx int = int(int64(math.Floor(float64(motion.XFraction) + 0.5))); _ = dx
        var dy int = int(int64(math.Floor(float64(motion.YFraction) + 0.5))); _ = dy
        motion.XFraction -= dx
        motion.YFraction -= dy
        layer.SetPosition(layer.GetXP() + dx, layer.GetYP() + dy, layer.GetZP())
        layer.UpdateGDObject(elapsed)
}


// throws Exception
func (this *GDEventForces) Step(layers IBasicArrayList, elapsed int64) {
        if elapsed <= 0 {
            return
        }
        for i := int(0); i < layers.Size(); i++ {
            var layer *GDGameLayer = func() *GDGameLayer { value := any(layers.Get(i)); if value == nil { var zero *GDGameLayer; return zero }; return value.(*GDGameLayer) }(); _ = layer
            if !this.Motions.ContainsKey(layer.GdObject) || layer.IsDestroyed() {
                continue
            }
            var motion *GDEventForces_Motion = this.Motions.Get(layer.GdObject); _ = motion
            this.Advance(layer, motion, motion.Vx * elapsed / 1000.0, motion.Vy * elapsed / 1000.0, elapsed)
        }
}


func (this *GDEventForces) Reset() {
        this.Motions.Clear()
}

type GDEventForces_Motion struct {
    Vx float64
    Vy float64
    XFraction float64
    YFraction float64
    AngleFraction float64
    ImpulseFrame int64
    FrameX float64
    FrameY float64
}


func (this *GDEventForces_Motion) initFields() {
        
        
        
        
        
        this.ImpulseFrame = int64(-1)
        
        
}

func NewGDEventForces_Motion() *GDEventForces_Motion {
    this := &GDEventForces_Motion{}
    this.initFields()
    return this
}

