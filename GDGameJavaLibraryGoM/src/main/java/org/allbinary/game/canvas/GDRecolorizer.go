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

// Recolor each source texture independently. Later matches take precedence, without changing the shared asset. 
type GDRecolorizer struct {
    Rules []*Rule
    Sources [][]*GDWorldImage
    Rendered *JavaTypedMap[*GDWorldImage, *GDWorldImage]
}

var GDRecolorizer_EMPTY *GDRecolorizer 

func (this *GDRecolorizer) initFields() {
    
    
    this.Rendered = NewJavaTypedMap[*GDWorldImage, *GDWorldImage]()
}




// Java overloads of new GDRecolorizer
func NewGDRecolorizer(args ...any) *GDRecolorizer {
javaObject := new(GDRecolorizer)
 return JavaInit_NewGDRecolorizer(javaObject, javaObject, args...) }
func JavaInit_NewGDRecolorizer(this *GDRecolorizer, javaSelf any, args ...any) *GDRecolorizer {
GDRecolorizer_EnsureInitialized()

    for pass := 0; pass < 2; pass++ {
        if len(args) == 0 {
            return JavaInit_NewGDRecolorizer_1(this, javaSelf)
        }
        if len(args) == 3 && Java_IsArg[*GDRecolorizer](args[0], pass) && Java_IsArg[[][]*GDWorldImage](args[1], pass) && Java_IsArg[*Rule](args[2], pass) {
            return JavaInit_NewGDRecolorizer_2(this, javaSelf, Java_Arg[*GDRecolorizer](args[0]), Java_Arg[[][]*GDWorldImage](args[1]), Java_Arg[*Rule](args[2]))
        }
    }
    panic("No Java overload of new GDRecolorizer for the arguments")
}
func NewGDRecolorizer_1() *GDRecolorizer {
javaObject := new(GDRecolorizer)
 return JavaInit_NewGDRecolorizer_1(javaObject, javaObject) }
func JavaInit_NewGDRecolorizer_1(this *GDRecolorizer, javaSelf any) *GDRecolorizer {
GDRecolorizer_EnsureInitialized()

    
    this.initFields()
        this.Rules = make([]*Rule, 0)
        this.Sources = func() [][]*GDWorldImage { array := make([][]*GDWorldImage, 0); for index := range array { array[index] = make([]*GDWorldImage, 0) }; return array }()
    return this
}


func NewGDRecolorizer_2(previous *GDRecolorizer, sources [][]*GDWorldImage, rule *Rule) *GDRecolorizer {
javaObject := new(GDRecolorizer)
 return JavaInit_NewGDRecolorizer_2(javaObject, javaObject, previous, sources, rule) }
func JavaInit_NewGDRecolorizer_2(this *GDRecolorizer, javaSelf any, previous *GDRecolorizer, sources [][]*GDWorldImage, rule *Rule) *GDRecolorizer {
GDRecolorizer_EnsureInitialized()

    
    this.initFields()
        this.Sources = sources
        this.Rules = make([]*Rule, len(previous.Rules) + 1)
        copy(this.Rules[0:0 + len(previous.Rules)], previous.Rules[0:0 + len(previous.Rules)])
        this.Rules[len(previous.Rules)] = rule
    return this
}


func GDRecolorizer_Apply(pixels []int, rules []*Rule) {
GDRecolorizer_EnsureInitialized()

        var pixel *Hsl = NewHsl(0); _ = pixel
        for i := int(0); i < len(pixels); i++ {
            var color int = pixels[i]; _ = color
            if (int(uint32(color) >> (24))) == 0 {
                continue
            }
            pixel.Set(color)
            for j := int(len(rules) - 1); j >= 0; j-- {
                if rules[j].Matches(pixel) {
                    pixels[i] = (color & 0xff000000) | rules[j].Rgb(pixel)
                    break
                }
            }
        }
}


func (this *GDRecolorizer) Frame(animation int, frame int) *GDWorldImage {
        var frames []*GDWorldImage = this.Sources[max(0, min(animation, len(this.Sources) - 1))]; _ = frames
        var source *GDWorldImage = frames[Java_FloorMod(frame, len(frames))]; _ = source
        if !this.Rendered.ContainsKey(source) {
            var image IImage = source.GetSource(); _ = image
            var width int = image.GetWidth(); _ = width
            var height int = image.GetHeight(); _ = height
            var pixels []int = make([]int, width * height); _ = pixels
            image.GetRGB(pixels, 0, width, 0, 0, width, height)
            GDRecolorizer_Apply(pixels, this.Rules)
            var mapped *GDWorldImage = NewGDWorldImage(image); _ = mapped
            mapped.SetFrame(pixels)
            this.Rendered.Put(source, mapped)
        }
        return this.Rendered.Get(source)
}

type Hsl struct {
    Hue float64
    Saturation float64
    Lightness float64
}


func (this *Hsl) initFields() {
        
        
        
}
    

    func NewHsl(color int) *Hsl {
javaObject := new(Hsl)
 return JavaInit_NewHsl(javaObject, javaObject, color) }
func JavaInit_NewHsl(this *Hsl, javaSelf any, color int) *Hsl {
        
        this.initFields()
            this.Set(color)
        return this
    }
    

    func (this *Hsl) Set(color int) {
            var r float64 = float64((color >> 16 & 255)) / 255.0; _ = r
            var g float64 = float64((color >> 8 & 255)) / 255.0; _ = g
            var b float64 = float64((color & 255)) / 255.0; _ = b
            var high float64 = max(r, max(g, b)); _ = high
            var low float64 = min(r, min(g, b)); _ = low
            var range_ float64 = high - low; _ = range_
            this.Lightness = (high + low) / 2.0
            if range_ == 0.0 {
                this.Hue = 0.0
                this.Saturation = 0.0
            } else {
                this.Saturation = range_ / (func() float64 { if this.Lightness > 0.5 { return 2.0 - high - low }; return high + low }())
                if high == r {
                    this.Hue = (g - b) / range_ + float64((func() int { if g < b { return 6 }; return 0 }()))
                } else if high == g {
                    this.Hue = (b - r) / range_ + 2.0
                } else {
                    this.Hue = (r - g) / range_ + 4.0
                }
                this.Hue /= 6.0
            }
    }

type Rule struct {
    From *Hsl
    To *Hsl
    HueScope float64
    SaturationScope float64
    LightnessScope float64
}


func (this *Rule) initFields() {
        
        
        
        
        
}
    

    func NewRule(from int, to int, hue float64, saturation float64, lightness float64) *Rule {
javaObject := new(Rule)
 return JavaInit_NewRule(javaObject, javaObject, from, to, hue, saturation, lightness) }
func JavaInit_NewRule(this *Rule, javaSelf any, from int, to int, hue float64, saturation float64, lightness float64) *Rule {
        
        this.initFields()
            this.From = NewHsl(from)
            this.To = NewHsl(to)
            this.HueScope = max(0.0, hue / 360.0)
            this.SaturationScope = max(0.0, saturation / 100.0)
            this.LightnessScope = max(0.0, lightness / 100.0)
        return this
    }
    

    func Rule_Clamp(value float64) float64 {
            return max(0, min(1.0, value))
    }
    

    func Rule_Wrap(value float64) float64 {
            return value - math.Floor(float64(value))
    }
    

    func (this *Rule) Matches(pixel *Hsl) bool {
            var difference float64 = Rule_Wrap(pixel.Hue - this.From.Hue + 0.5) - 0.5; _ = difference
            return (this.HueScope >= 0.5 || max(difference, -(difference)) <= this.HueScope) && max(pixel.Saturation - this.From.Saturation, -(pixel.Saturation - this.From.Saturation)) <= this.SaturationScope && max(pixel.Lightness - this.From.Lightness, -(pixel.Lightness - this.From.Lightness)) <= this.LightnessScope
    }
    

    func (this *Rule) Rgb(pixel *Hsl) int {
            var hue float64 = 360.0 * (func() float64 { if pixel.Saturation == 0.0 { return this.To.Hue }; return Rule_Wrap(pixel.Hue - this.From.Hue + this.To.Hue) }()); _ = hue
            var saturation float64 = func() float64 { if pixel.Lightness > 0.999 { return this.To.Saturation }; return Rule_Clamp(pixel.Saturation + this.To.Saturation - this.From.Saturation) }(); _ = saturation
            var lightness float64 = Rule_Clamp(pixel.Lightness + this.To.Lightness - this.From.Lightness); _ = lightness
            return GDInstructionOperands_Channel(hue, saturation, lightness, 0) << 16 | GDInstructionOperands_Channel(hue, saturation, lightness, 8) << 8 | GDInstructionOperands_Channel(hue, saturation, lightness, 4)
    }


var GDRecolorizer_classInit JavaClassInit
func GDRecolorizer_EnsureInitialized() {
GDRecolorizer_classInit.Ensure(func() {
GDRecolorizer_EMPTY = NewGDRecolorizer()
})
}
func GDRecolorizer_EMPTY_Access() **GDRecolorizer { GDRecolorizer_EnsureInitialized(); return &GDRecolorizer_EMPTY }
