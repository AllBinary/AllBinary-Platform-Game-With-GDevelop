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

// State transitions for built-in sprite button effects with a single idle frame. 
type GDButtonEffect struct {
    Mode string
    State string
    TargetField string
    Easing string
    Start int64
    Duration int64
    From float64
    To float64
    ValueField float64
    ColorField int
    FromColor int
    ToColor int
    Source []int
    Output []int
    Width int
    Height int
    DrawWidth int
    DrawHeight int
    Thickness int
    Edge int
    Outlined bool
    Outline []int
}

var GDButtonEffect_EMPTY *GDButtonEffect 

func (this *GDButtonEffect) initFields() {
    this.Mode = ""
    this.State = ""
    this.TargetField = ""
    this.Easing = ""
    
    
    
    
    
    this.ColorField = 0xffffff
    
    
    this.Source = make([]int, 0)
    this.Output = make([]int, 0)
    
    
    
    
    
    
    
    this.Outline = make([]int, 0)
}




// Java overloads of new GDButtonEffect
func NewGDButtonEffect(args ...any) *GDButtonEffect {
javaObject := new(GDButtonEffect)
 return JavaInit_NewGDButtonEffect(javaObject, javaObject, args...) }
func JavaInit_NewGDButtonEffect(this *GDButtonEffect, javaSelf any, args ...any) *GDButtonEffect {
GDButtonEffect_EnsureInitialized()

    for pass := 0; pass < 2; pass++ {
        if len(args) == 0 {
            return JavaInit_NewGDButtonEffect_1(this, javaSelf)
        }
        if len(args) == 4 && Java_IsArg[string](args[0], pass) && Java_IsArg[string](args[1], pass) && Java_IsArg[int](args[2], pass) && Java_IsArg[string](args[3], pass) {
            return JavaInit_NewGDButtonEffect_2(this, javaSelf, Java_Arg[string](args[0]), Java_Arg[string](args[1]), Java_Arg[int](args[2]), Java_Arg[string](args[3]))
        }
    }
    panic("No Java overload of new GDButtonEffect for the arguments")
}
func NewGDButtonEffect_1() *GDButtonEffect {
javaObject := new(GDButtonEffect)
 return JavaInit_NewGDButtonEffect_1(javaObject, javaObject) }
func JavaInit_NewGDButtonEffect_1(this *GDButtonEffect, javaSelf any) *GDButtonEffect {
GDButtonEffect_EnsureInitialized()

    
    this.initFields()
    return this
}


func NewGDButtonEffect_2(mode string, asset string, thickness int, outline string) *GDButtonEffect {
javaObject := new(GDButtonEffect)
 return JavaInit_NewGDButtonEffect_2(javaObject, javaObject, mode, asset, thickness, outline) }
func JavaInit_NewGDButtonEffect_2(this *GDButtonEffect, javaSelf any, mode string, asset string, thickness int, outline string) *GDButtonEffect {
GDButtonEffect_EnsureInitialized()

    
    this.initFields()
        this.Mode = mode
        this.Thickness = thickness
        if !(len(outline) == 0) {
            this.Edge = GDRichText_Rgb(outline)
        }
        if strings.HasSuffix(mode, "ButtonAnimationName") || strings.HasSuffix(mode, "ButtonAngleTween") {
            return this
        }
        var image IImage = GDWorldImage_Load(asset); _ = image
        this.Width = image.GetWidth()
        this.Height = image.GetHeight()
        this.Source = make([]int, this.Width * this.Height)
        image.GetRGB(this.Source, 0, this.Width, 0, 0, this.Width, this.Height)
    return this
}


func (this *GDButtonEffect) Target() string {
        return this.TargetField
}


func (this *GDButtonEffect) Value() float64 {
        return this.ValueField
}


func (this *GDButtonEffect) Color() int {
        return this.ColorField
}


func (this *GDButtonEffect) Ease(t float64) float64 {
        if ("easeOutQuad" == this.Easing) {
            return t * (2.0 - t)
        }
        if ("easeInOutQuad" == this.Easing) {
            return func() float64 { if t < 0.5 { return 2.0 * t * t }; return 1.0 - 2.0 * (1.0 - t) * (1.0 - t) }()
        }
        if ("easeOutBounce" == this.Easing) {
            if t < 1.0 / 2.75 {
                return 7.5625 * t * t
            }
            var shift float64 = func() float64 { if t < 2.0 / 2.75 { return 1.5 }; return func() float64 { if t < 2.5 / 2.75 { return 2.25 }; return 2.625 }() }(); _ = shift
            var bump float64 = t - shift / 2.75; _ = bump
            return 7.5625 * bump * bump + (func() float64 { if shift == 1.5 { return 0.75 }; return func() float64 { if shift == 2.25 { return 0.9375 }; return 0.984375 }() }())
        }
        return t
}


// throws Exception
func (this *GDButtonEffect) Update(layer IGDGameLayer, next string, requested string, now int64, easing string, millis int64) {
layer = JavaDesktopDynamic(layer)

        var changed bool = !(next == this.State); _ = changed
        if changed {
            this.Duration = func() int64 { if (len(this.State) == 0) { return 0 }; return millis }()
            this.State = next
            this.Start = now
            this.Easing = easing
            this.TargetField = requested
            if strings.HasSuffix(this.Mode, "ButtonAnimationName") {
                if !(len(requested) == 0) && layer.GDGameLayer_().GdObject.SetAnimation(layer.GDGameLayer_().GdObject.GetAnimation(requested)) {
                    layer.ResetAnimation()
                }
                return
            }
            if strings.HasSuffix(this.Mode, "ButtonColorTintTween") {
                this.FromColor = this.ColorField
                this.ToColor = GDRichText_Rgb(requested)
            } else if !strings.HasSuffix(this.Mode, "ButtonObjectEffects") {
                this.From = this.ValueField
                this.To = Java_ParseDouble(requested)
            }
        } else if this.Duration == 0 {
            return
        }
        var elapsed int64 = max(0, now - this.Start); _ = elapsed
        if elapsed >= this.Duration {
            this.Duration = 0
        }
        var progress float64 = func() float64 { if this.Duration == 0 { return 1.0 }; return this.Ease(float64(elapsed) / float64(this.Duration)) }(); _ = progress
        this.ValueField = this.From + (this.To - this.From) * progress
        if strings.HasSuffix(this.Mode, "ButtonAngleTween") {
            layer.GDGameLayer_().GdObject.SetAngle(int16(int64(math.Floor(float64(this.ValueField) + 0.5))), layer)
            return
        }
        if strings.HasSuffix(this.Mode, "ButtonScaleTween") {
            layer.GDGameLayer_().GdObject.GDObject_().ScaleX = float32(this.ValueField)
            layer.GDGameLayer_().GdObject.GDObject_().ScaleY = float32(this.ValueField)
        }
        if strings.HasSuffix(this.Mode, "ButtonColorTintTween") {
            this.ColorField = 0
            for shift := int(0); shift <= 16; shift += 8 {
                var a int = (int(uint32(this.FromColor) >> (shift))) & 255; _ = a
                var b int = (int(uint32(this.ToColor) >> (shift))) & 255; _ = b
                this.ColorField |= int(int64(math.Floor(float64(float64(a) + float64((b - a)) * progress) + 0.5))) << shift
            }
        }
        this.Rasterize(layer)
}


func (this *GDButtonEffect) Rasterize(layer IGDGameLayer) {
layer = JavaDesktopDynamic(layer)

        if len(this.Source) == 0 {
            return
        }
        var scale bool = strings.HasSuffix(this.Mode, "ButtonScaleTween"); _ = scale
        this.DrawWidth = max(1, func() int { if scale { return int(int64(math.Floor(float64(float64(this.Width) * this.ValueField) + 0.5))) }; return layer.GDGameLayer_().GdObject.GDObject_().Width }())
        this.DrawHeight = max(1, func() int { if scale { return int(int64(math.Floor(float64(float64(this.Height) * this.ValueField) + 0.5))) }; return layer.GDGameLayer_().GdObject.GDObject_().Height }())
        var count int = this.DrawWidth * this.DrawHeight; _ = count
        if len(this.Output) < count {
            this.Output = make([]int, count)
        }
        var grey bool = ("BlackAndWhite" == this.TargetField); _ = grey
        var brightness float64 = func() float64 { if strings.HasSuffix(this.Mode, "ButtonObjectEffectTween") { return this.ValueField }; return 1.0 }(); _ = brightness
        var red float64 = float64((this.ColorField >> 16 & 255)) * brightness / 255.0; _ = red
        var green float64 = float64((this.ColorField >> 8 & 255)) * brightness / 255.0; _ = green
        var blue float64 = float64((this.ColorField & 255)) * brightness / 255.0; _ = blue
        for y := int(0); y < this.DrawHeight; y++ {
            var row int = (y * this.Height / this.DrawHeight) * this.Width; _ = row
            for x := int(0); x < this.DrawWidth; x++ {
                var px int = this.Source[row + x * this.Width / this.DrawWidth]; _ = px
                var r int = min(255, int((float64((px >> 16 & 255)) * red))); _ = r
                var g int = min(255, int((float64((px >> 8 & 255)) * green))); _ = g
                var b int = min(255, int((float64((px & 255)) * blue))); _ = b
                var rgb int = func() int { if grey { return ((r * 299 + g * 587 + b * 114) / 1000) * 0x010101 }; return r << 16 | g << 8 | b }(); _ = rgb
                this.Output[y * this.DrawWidth + x] = (px & 0xff000000) | rgb
            }
        }
        this.Outlined = ("Outline" == this.TargetField)
        if this.Outlined {
            if len(this.Outline) != count {
                this.Outline = make([]int, count)
            }
            for i := int(0); i < count; i++ {
                this.Outline[i] = (this.Output[i] & 0xff000000) | this.Edge
            }
        }
}


func (this *GDButtonEffect) Paint(graphics IGraphics, x int, y int) bool {
graphics = JavaDesktopDynamic(graphics)

        if len(this.Output) == 0 {
            return false
        }
        if this.Outlined {
            for step := int(0); step < 16; step++ {
                var dx int = int(int64(math.Floor(float64(float64(this.Thickness) * math.Cos(float64(float64(step) * Math_PI / 8.0))) + 0.5))); _ = dx
                var dy int = int(int64(math.Floor(float64(float64(this.Thickness) * math.Sin(float64(float64(step) * Math_PI / 8.0))) + 0.5))); _ = dy
                graphics.DrawRGB(this.Outline, 0, this.DrawWidth, x + dx, y + dy, this.DrawWidth, this.DrawHeight, true)
            }
        }
        graphics.DrawRGB(this.Output, 0, this.DrawWidth, x, y, this.DrawWidth, this.DrawHeight, true)
        return true
}


var GDButtonEffect_classInit JavaClassInit
func GDButtonEffect_EnsureInitialized() {
GDButtonEffect_classInit.Ensure(func() {
GDButtonEffect_EMPTY = NewGDButtonEffect()
})
}
func GDButtonEffect_EMPTY_Access() **GDButtonEffect { GDButtonEffect_EnsureInitialized(); return &GDButtonEffect_EMPTY }
