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

// One running flash per behavior and object, advanced in layer time. 
type GDFlash struct {
    Kind string
    HalfPeriod float64
    Elapsed int64
    Duration int64
    RunningField bool
    Original bool
    Opacity float32
    Target float64
    Color *BasicColor
    Tint *BasicColor
    Effect string
}


func (this *GDFlash) initFields() {
    
    
    
    
    
    
    
    
    
    
    this.Effect = ""
}


func NewGDFlash(kind string, period float64) *GDFlash {
javaObject := new(GDFlash)
 return JavaInit_NewGDFlash(javaObject, javaObject, kind, period) }
func JavaInit_NewGDFlash(this *GDFlash, javaSelf any, kind string, period float64) *GDFlash {
    
    this.initFields()
        this.Kind = kind
        this.HalfPeriod = period
    return this
}


func (this *GDFlash) Running() bool {
        return this.RunningField
}


func (this *GDFlash) Period_1() float64 {
        return this.HalfPeriod
}

// Java overloads of GDFlash.period
func (this *GDFlash) Period(args ...any) any {
    for pass := 0; pass < 2; pass++ {
        if len(args) == 0 {
            return this.Period_1()
        }
        if len(args) == 1 && Java_IsArg[float64](args[0], pass) {
            this.Period_2(Java_Arg[float64](args[0]))
            return nil
        }
    }
    panic("No Java overload of GDFlash.period for the arguments")
}


func (this *GDFlash) Period_2(seconds float64) {
        this.HalfPeriod = max(0.001, seconds)
}


// throws Exception
func (this *GDFlash) Start(layer IGDGameLayer, state *GDInstructionState, seconds float64, tint *BasicColor, target float64, effect string) {
layer = JavaDesktopDynamic(layer)

        if this.RunningField && !(this.Effect == effect) {
            this.Stop(layer, state)
        }
        if !this.RunningField {
            this.Color = layer.GDGameLayer_().GdObject.GDObject_().BasicColor
            this.Opacity = layer.GDGameLayer_().GdObject.GDObject_().Opacity
            this.Original = func() bool { if (this.Kind == "FlashEffect") { return strings.EqualFold(state.Effects(layer).GetOrDefault(effect, "false"), "true") }; return layer.IsVisible() }()
            this.RunningField = true
            this.Elapsed = 0
        }
        this.Tint = tint
        this.Effect = effect
        this.Target = max(0.0, min(255.0, target))
        this.Duration = func() int64 { if seconds > 0.0 { return this.Elapsed + max(1, int64(math.Floor(float64(seconds * 1000.0) + 0.5))) }; return 0 }()
        this.Step(layer, state, 0)
}


// throws Exception
func (this *GDFlash) Stop(layer IGDGameLayer, state *GDInstructionState) {
layer = JavaDesktopDynamic(layer)

        if this.RunningField {
            this.RunningField = false
            this.Apply(layer, state, false, 0.0)
        }
}


// throws Exception
func (this *GDFlash) Step(layer IGDGameLayer, state *GDInstructionState, delta int64) {
layer = JavaDesktopDynamic(layer)

        if !this.RunningField {
            return
        }
        this.Elapsed += delta
        if this.Duration > 0 && this.Elapsed >= this.Duration {
            this.Stop(layer, state)
            return
        }
        var phase float64 = float64(math.Mod(float64(float64(this.Elapsed) / max(1.0, 1000.0 * this.HalfPeriod)), float64(2))); _ = phase
        var t float64 = func() float64 { if phase <= 1.0 { return phase }; return 2.0 - phase }(); _ = t
        var ease float64 = func() float64 { if t < 0.5 { return 4.0 * t * t * t }; return 1.0 - 4.0 * (1.0 - t) * (1.0 - t) * (1.0 - t) }(); _ = ease
        this.Apply(layer, state, phase < 1.0, ease)
}


// throws Exception
func (this *GDFlash) Apply(layer IGDGameLayer, state *GDInstructionState, on bool, ease float64) {
layer = JavaDesktopDynamic(layer)

        switch this.Kind {
            case "Flash":
                layer.SetVisible(on != this.Original)
                break
            case "FlashColor":
                layer.GDGameLayer_().GdObject.GDObject_().BasicColor = func() *BasicColor { if on { return this.Tint }; return this.Color }()
                layer.SetBasicColor(layer.GDGameLayer_().GdObject.GDObject_().BasicColor)
                break
            case "FlashOpacity":
                layer.GDGameLayer_().GdObject.GDObject_().Opacity = float32((float64(this.Opacity) + (this.Target - float64(this.Opacity)) * ease))
                layer.UpdateGDObject(0)
                break
            case "FlashEffect":
                state.Effects(layer).Put(this.Effect, JavaDesktopString(on != this.Original))
                break
        }
}

