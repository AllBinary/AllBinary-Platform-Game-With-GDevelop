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
    Motions *JavaTypedMap[IGDObject, *GDEventForces_Motion]
}


func (this *GDEventForces) initFields() {
    this.Motions = NewJavaTypedMap[IGDObject, *GDEventForces_Motion]()
}

func NewGDEventForces() *GDEventForces {
javaObject := new(GDEventForces)
 return JavaInit_NewGDEventForces(javaObject, javaObject) }
func JavaInit_NewGDEventForces(this *GDEventForces, javaSelf any) *GDEventForces {
    
    this.initFields()
    return this
}


func (this *GDEventForces) SetVelocity(layer IGDGameLayer, x float64, y float64) {
layer = JavaDesktopDynamic(layer)

        var motion *GDEventForces_Motion = NewGDEventForces_Motion(); _ = motion
        motion.Vx = x
        motion.Vy = y
        this.Motions.Put(layer.GDGameLayer_().GdObject, motion)
}


func (this *GDEventForces) Add(layer IGDGameLayer, degrees float64, speed float64) {
layer = JavaDesktopDynamic(layer)

        if !this.Motions.ContainsKey(layer.GDGameLayer_().GdObject) {
            this.Motions.Put(layer.GDGameLayer_().GdObject, NewGDEventForces_Motion())
        }
        var motion *GDEventForces_Motion = Java_CollectionValue[*GDEventForces_Motion](this.Motions.Get(layer.GDGameLayer_().GdObject)); _ = motion
        motion.Vx += math.Cos(float64((float64(degrees) * math.Pi / 180))) * speed
        motion.Vy += math.Sin(float64((float64(degrees) * math.Pi / 180))) * speed
}


func (this *GDEventForces) Speed(layer IGDGameLayer) float64 {
layer = JavaDesktopDynamic(layer)

        if !this.Motions.ContainsKey(layer.GDGameLayer_().GdObject) {
            return 0.0
        }
        var motion *GDEventForces_Motion = Java_CollectionValue[*GDEventForces_Motion](this.Motions.Get(layer.GDGameLayer_().GdObject)); _ = motion
        return math.Hypot(float64(motion.Vx), float64(motion.Vy))
}


func (this *GDEventForces) Angle(layer IGDGameLayer) float64 {
layer = JavaDesktopDynamic(layer)

        if !this.Motions.ContainsKey(layer.GDGameLayer_().GdObject) {
            return float64(layer.GDGameLayer_().GdObject.ForceAngleValue())
        }
        var motion *GDEventForces_Motion = Java_CollectionValue[*GDEventForces_Motion](this.Motions.Get(layer.GDGameLayer_().GdObject)); _ = motion
        return float64(math.Mod(float64((360.0 + (float64(math.Atan2(float64(motion.Vy), float64(motion.Vx))) * 180 / math.Pi))), float64(360)))
}


func (this *GDEventForces) ReflectNormal(layer IGDGameLayer, nx float64, ny float64) {
layer = JavaDesktopDynamic(layer)

        if !this.Motions.ContainsKey(layer.GDGameLayer_().GdObject) {
            return
        }
        var motion *GDEventForces_Motion = Java_CollectionValue[*GDEventForces_Motion](this.Motions.Get(layer.GDGameLayer_().GdObject)); _ = motion
        var dot float64 = motion.Vx * nx + motion.Vy * ny; _ = dot
        if dot >= 0.0 {
            return
        }
        motion.Vx -= 2.0 * dot * nx
        motion.Vy -= 2.0 * dot * ny
        motion.XFraction = 0.0
        motion.YFraction = 0.0
}


func (this *GDEventForces) Reflect(layer IGDGameLayer, horizontal bool, sign int) {
layer = JavaDesktopDynamic(layer)

        if !this.Motions.ContainsKey(layer.GDGameLayer_().GdObject) {
            return
        }
        var motion *GDEventForces_Motion = Java_CollectionValue[*GDEventForces_Motion](this.Motions.Get(layer.GDGameLayer_().GdObject)); _ = motion
        if horizontal {
            motion.Vx = float64(sign) * max(motion.Vx, -(motion.Vx))
            motion.XFraction = 0.0
        } else {
            motion.Vy = float64(sign) * max(motion.Vy, -(motion.Vy))
            motion.YFraction = 0.0
        }
}


func (this *GDEventForces) Stop(layer IGDGameLayer) {
layer = JavaDesktopDynamic(layer)

        this.Motions.Remove(layer.GDGameLayer_().GdObject)
        layer.StopForce()
}


// throws Exception
func (this *GDEventForces) Impulse(layer IGDGameLayer, degrees float64, speed float64, elapsed int64) {
layer = JavaDesktopDynamic(layer)

        if elapsed <= 0 || layer.IsDestroyed() {
            return
        }
        if !this.Motions.ContainsKey(layer.GDGameLayer_().GdObject) {
            this.Motions.Put(layer.GDGameLayer_().GdObject, NewGDEventForces_Motion())
        }
        var motion *GDEventForces_Motion = Java_CollectionValue[*GDEventForces_Motion](this.Motions.Get(layer.GDGameLayer_().GdObject)); _ = motion
        var distance float64 = speed * float64(elapsed) / 1000.0; _ = distance
        this.Advance(layer, motion, math.Cos(float64((float64(degrees) * math.Pi / 180))) * distance, math.Sin(float64((float64(degrees) * math.Pi / 180))) * distance, elapsed)
}


func (this *GDEventForces) Component(layer IGDGameLayer, horizontal bool, frame int64) float64 {
layer = JavaDesktopDynamic(layer)

        var motion *GDEventForces_Motion = Java_CollectionValue[*GDEventForces_Motion](this.Motions.Get(layer.GDGameLayer_().GdObject)); _ = motion
        if motion == nil {
            return 0.0
        }
        var base float64 = func() float64 { if horizontal { return motion.Vx }; return motion.Vy }(); _ = base
        if motion.ImpulseFrame != frame {
            return base
        }
        return base + (func() float64 { if horizontal { return motion.FrameX }; return motion.FrameY }())
}


func (this *GDEventForces) ImpulseXY_1(layer IGDGameLayer, vx float64, vy float64, elapsed int64) {
layer = JavaDesktopDynamic(layer)

        this.MoveBy(layer, vx * float64(elapsed) / 1000.0, vy * float64(elapsed) / 1000.0, elapsed)
}

// Java overloads of GDEventForces.impulseXY
func (this *GDEventForces) ImpulseXY(args ...any) {
    for pass := 0; pass < 2; pass++ {
        if len(args) == 4 && Java_IsArg[IGDGameLayer](args[0], pass) && Java_IsArg[float64](args[1], pass) && Java_IsArg[float64](args[2], pass) && Java_IsArg[int64](args[3], pass) {
            this.ImpulseXY_1(Java_Arg[IGDGameLayer](args[0]), Java_Arg[float64](args[1]), Java_Arg[float64](args[2]), Java_Arg[int64](args[3]))
            return
        }
        if len(args) == 5 && Java_IsArg[IGDGameLayer](args[0], pass) && Java_IsArg[float64](args[1], pass) && Java_IsArg[float64](args[2], pass) && Java_IsArg[int64](args[3], pass) && Java_IsArg[int64](args[4], pass) {
            this.ImpulseXY_2(Java_Arg[IGDGameLayer](args[0]), Java_Arg[float64](args[1]), Java_Arg[float64](args[2]), Java_Arg[int64](args[3]), Java_Arg[int64](args[4]))
            return
        }
    }
    panic("No Java overload of GDEventForces.impulseXY for the arguments")
}


func (this *GDEventForces) ImpulseXY_2(layer IGDGameLayer, vx float64, vy float64, elapsed int64, frame int64) {
layer = JavaDesktopDynamic(layer)

        this.ImpulseXY(layer, vx, vy, elapsed)
        var motion *GDEventForces_Motion = Java_CollectionValue[*GDEventForces_Motion](this.Motions.Get(layer.GDGameLayer_().GdObject)); _ = motion
        if motion.ImpulseFrame != frame {
            motion.FrameX = 0.0
            motion.FrameY = 0.0
            motion.ImpulseFrame = frame
        }
        motion.FrameX += vx
        motion.FrameY += vy
}


func (this *GDEventForces) MoveBy(layer IGDGameLayer, dx float64, dy float64, elapsed int64) {
layer = JavaDesktopDynamic(layer)

        if !this.Motions.ContainsKey(layer.GDGameLayer_().GdObject) {
            this.Motions.Put(layer.GDGameLayer_().GdObject, NewGDEventForces_Motion())
        }
        this.Advance(layer, this.Motions.Get(layer.GDGameLayer_().GdObject), dx, dy, elapsed)
}


// throws Exception
func (this *GDEventForces) Rotate(layer IGDGameLayer, degrees float64) {
layer = JavaDesktopDynamic(layer)

        if !this.Motions.ContainsKey(layer.GDGameLayer_().GdObject) {
            this.Motions.Put(layer.GDGameLayer_().GdObject, NewGDEventForces_Motion())
        }
        var motion *GDEventForces_Motion = Java_CollectionValue[*GDEventForces_Motion](this.Motions.Get(layer.GDGameLayer_().GdObject)); _ = motion
        motion.AngleFraction += degrees
        var turn int = int(int64(math.Floor(float64(motion.AngleFraction) + 0.5))); _ = turn
        motion.AngleFraction -= float64(turn)
        if turn != 0 {
            layer.GDGameLayer_().GdObject.SetAngle(int16((int(layer.GDGameLayer_().GdObject.Angle()) + turn)), layer)
        }
}


func (this *GDEventForces) Advance(layer IGDGameLayer, motion *GDEventForces_Motion, x float64, y float64, elapsed int64) {
layer = JavaDesktopDynamic(layer)

        motion.XFraction += x
        motion.YFraction += y
        var dx int = int(int64(math.Floor(float64(motion.XFraction) + 0.5))); _ = dx
        var dy int = int(int64(math.Floor(float64(motion.YFraction) + 0.5))); _ = dy
        motion.XFraction -= float64(dx)
        motion.YFraction -= float64(dy)
        layer.SetPosition(layer.GetXP() + dx, layer.GetYP() + dy, layer.GetZP())
        layer.UpdateGDObject(elapsed)
}


// throws Exception
func (this *GDEventForces) Step(layers IBasicArrayList, elapsed int64) {
layers = JavaDesktopDynamic(layers)

        if elapsed <= 0 {
            return
        }
        for i := int(0); i < layers.Size(); i++ {
            var layer IGDGameLayer = func() IGDGameLayer { value := any(layers.Get(i)); if value == nil { var zero IGDGameLayer; return zero }; return value.(IGDGameLayer) }(); _ = layer
            if !this.Motions.ContainsKey(layer.GDGameLayer_().GdObject) || layer.IsDestroyed() {
                continue
            }
            var motion *GDEventForces_Motion = Java_CollectionValue[*GDEventForces_Motion](this.Motions.Get(layer.GDGameLayer_().GdObject)); _ = motion
            this.Advance(layer, motion, motion.Vx * float64(elapsed) / 1000.0, motion.Vy * float64(elapsed) / 1000.0, elapsed)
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
javaObject := new(GDEventForces_Motion)
 return JavaInit_NewGDEventForces_Motion(javaObject, javaObject) }
func JavaInit_NewGDEventForces_Motion(this *GDEventForces_Motion, javaSelf any) *GDEventForces_Motion {
    
    this.initFields()
    return this
}

