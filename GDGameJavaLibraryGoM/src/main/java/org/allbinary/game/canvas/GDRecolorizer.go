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
    Rules []*GDRecolorizer_Rule
    Sources [][]*GDWorldImage
    Rendered *HashMap
}

var GDRecolorizer_EMPTY *GDRecolorizer = NewGDRecolorizer()

func (this *GDRecolorizer) initFields() {
    
    
    this.Rendered = NewHashMap()
}




// Java overloads of new GDRecolorizer
func NewGDRecolorizer(args ...any) *GDRecolorizer {
    for pass := 0; pass < 2; pass++ {
        if len(args) == 0 {
            return NewGDRecolorizer_1()
        }
        if len(args) == 3 && Java_IsArg[*GDRecolorizer](args[0], pass) && Java_IsArg[[][]*GDWorldImage](args[1], pass) && Java_IsArg[*GDRecolorizer_Rule](args[2], pass) {
            return NewGDRecolorizer_2(Java_Arg[*GDRecolorizer](args[0]), Java_Arg[[][]*GDWorldImage](args[1]), Java_Arg[*GDRecolorizer_Rule](args[2]))
        }
    }
    panic("No Java overload of new GDRecolorizer for the arguments")
}
func NewGDRecolorizer_1() *GDRecolorizer {
    this := &GDRecolorizer{}
    this.initFields()
        this.Rules = make([]*GDRecolorizer_Rule, 0)
        this.Sources = func() [][]*GDWorldImage { array := make([][]*GDWorldImage, 0); for index := range array { array[index] = make([]*GDWorldImage, 0) }; return array }()
    return this
}


func NewGDRecolorizer_2(previous *GDRecolorizer, sources [][]*GDWorldImage, rule *GDRecolorizer_Rule) *GDRecolorizer {
    this := &GDRecolorizer{}
    this.initFields()
        this.Sources = sources
        this.Rules = make([]*GDRecolorizer_Rule, len(previous.Rules) + 1)
        copy(this.Rules[0:0 + len(previous.Rules)], previous.Rules[0:0 + len(previous.Rules)])
        this.Rules[len(previous.Rules)] = rule
    return this
}


func GDRecolorizer_Apply(pixels []int, rules []*GDRecolorizer_Rule) {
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
        var source *GDWorldImage = frames[math.FloorMod(frame, len(frames))]; _ = source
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
        this := &Hsl{}
        this.initFields()
            this.Set(color)
        return this
    }
    

    func (this *Hsl) Set(color int) {
            var r float64 = float64((color >> 16 & 255)) / 255.0; _ = r
            var g float64 = float64((color >> 8 & 255)) / 255.0; _ = g
            var b float64 = float64((color & 255)) / 255.0; _ = b
            var high float64 = float64(max(r, float64(max(g, b)))); _ = high
            var low float64 = float64(min(r, float64(min(g, b)))); _ = low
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

type GDRecolorizer_Rule struct {
    From *Hsl
    To *Hsl
    HueScope float64
    SaturationScope float64
    LightnessScope float64
}


func (this *GDRecolorizer_Rule) initFields() {
        
        
        
        
        
}
    

    func NewGDRecolorizer_Rule(from int, to int, hue float64, saturation float64, lightness float64) *GDRecolorizer_Rule {
        this := &GDRecolorizer_Rule{}
        this.initFields()
            this.From = NewHsl(from)
            this.To = NewHsl(to)
            this.HueScope = float64(max(0.0, hue / 360.0))
            this.SaturationScope = float64(max(0.0, saturation / 100.0))
            this.LightnessScope = float64(max(0.0, lightness / 100.0))
        return this
    }
    

    func GDRecolorizer_Rule_Clamp(value float64) float64 {
            return float64(max(0, min(1.0, value)))
    }
    

    func GDRecolorizer_Rule_Wrap(value float64) float64 {
            return value - math.Floor(float64(value))
    }
    

    func (this *GDRecolorizer_Rule) Matches(pixel *Hsl) bool {
            var difference float64 = GDRecolorizer_Rule_Wrap(pixel.Hue - this.From.Hue + 0.5) - 0.5; _ = difference
            return (this.HueScope >= 0.5 || float64(max(difference, -(difference))) <= this.HueScope) && float64(max(pixel.Saturation - this.From.Saturation, -(pixel.Saturation - this.From.Saturation))) <= this.SaturationScope && float64(max(pixel.Lightness - this.From.Lightness, -(pixel.Lightness - this.From.Lightness))) <= this.LightnessScope
    }
    

    func (this *GDRecolorizer_Rule) Rgb(pixel *Hsl) int {
            var hue float64 = 360 * (func() any { if pixel.Saturation == 0 { return this.To.Hue }; return GDRecolorizer_Rule_Wrap(pixel.Hue - this.From.Hue + this.To.Hue) }()); _ = hue
            var saturation float64 = func() float64 { if pixel.Lightness > 0.999 { return this.To.Saturation }; return GDRecolorizer_Rule_Clamp(pixel.Saturation + this.To.Saturation - this.From.Saturation) }(); _ = saturation
            var lightness float64 = GDRecolorizer_Rule_Clamp(pixel.Lightness + this.To.Lightness - this.From.Lightness); _ = lightness
            return GDInstructionOperands_Channel(hue, saturation, lightness, 0) << 16 | GDInstructionOperands_Channel(hue, saturation, lightness, 8) << 8 | GDInstructionOperands_Channel(hue, saturation, lightness, 4)
    }

