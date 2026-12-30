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

// Single-page bitmap fonts. Layout uses BMFont advance and offset metrics. 
type GDBitmapText struct {
    Glyphs *JavaTypedMap[int, []int]
    LineHeight int
    Wrap int
    AtlasWidth int
    Scale float64
    Atlas []int
    Pixels []int
    Mask []int
    WidthField int
    HeightField int
    TintField int
    TextField string
    Recolor bool
    Outlined string
    ButtonThickness int
    ButtonColor int
    ButtonPixels []int
}

var GDBitmapText_EMPTY *GDBitmapText 

func (this *GDBitmapText) initFields() {
    this.Glyphs = NewJavaTypedMap[int, []int]()
    
    
    
    
    this.Atlas = make([]int, 0)
    this.Pixels = make([]int, 0)
    this.Mask = make([]int, 0)
    
    
    
    this.TextField = ""
    this.Recolor = true
    this.Outlined = ""
    
    
    this.ButtonPixels = make([]int, 0)
}


func (this *GDBitmapText) ButtonOutline(thickness int, color string) {
        if Java_SameObject(this, (*GDBitmapText_EMPTY_Access())) {
            return
        }
        var edge int = func() int { if thickness > 0 && !(len(color) == 0) { return GDRichText_Rgb(color) }; return 0 }(); _ = edge
        if this.ButtonThickness == thickness && this.ButtonColor == edge {
            return
        }
        this.ButtonThickness = thickness
        this.ButtonColor = edge
        this.Recolor = true
}




// Java overloads of new GDBitmapText
func NewGDBitmapText(args ...any) *GDBitmapText {
javaObject := new(GDBitmapText)
 return JavaInit_NewGDBitmapText(javaObject, javaObject, args...) }
func JavaInit_NewGDBitmapText(this *GDBitmapText, javaSelf any, args ...any) *GDBitmapText {
GDBitmapText_EnsureInitialized()

    for pass := 0; pass < 2; pass++ {
        if len(args) == 0 {
            return JavaInit_NewGDBitmapText_1(this, javaSelf)
        }
        if len(args) == 6 && Java_IsArg[string](args[0], pass) && Java_IsArg[string](args[1], pass) && Java_IsArg[float64](args[2], pass) && Java_IsArg[int](args[3], pass) && Java_IsArg[int](args[4], pass) && Java_IsArg[string](args[5], pass) {
            return JavaInit_NewGDBitmapText_2(this, javaSelf, Java_Arg[string](args[0]), Java_Arg[string](args[1]), Java_Arg[float64](args[2]), Java_Arg[int](args[3]), Java_Arg[int](args[4]), Java_Arg[string](args[5]))
        }
    }
    panic("No Java overload of new GDBitmapText for the arguments")
}
func NewGDBitmapText_1() *GDBitmapText {
javaObject := new(GDBitmapText)
 return JavaInit_NewGDBitmapText_1(javaObject, javaObject) }
func JavaInit_NewGDBitmapText_1(this *GDBitmapText, javaSelf any) *GDBitmapText {
GDBitmapText_EnsureInitialized()

    
    this.initFields()
    return this
}


func NewGDBitmapText_2(asset string, metrics string, scale float64, wrap int, tint int, initial string) *GDBitmapText {
javaObject := new(GDBitmapText)
 return JavaInit_NewGDBitmapText_2(javaObject, javaObject, asset, metrics, scale, wrap, tint, initial) }
func JavaInit_NewGDBitmapText_2(this *GDBitmapText, javaSelf any, asset string, metrics string, scale float64, wrap int, tint int, initial string) *GDBitmapText {
GDBitmapText_EnsureInitialized()

    
    this.initFields()
        var image IImage = GDWorldImage_Load(asset); _ = image
        this.AtlasWidth = image.GetWidth()
        this.Atlas = make([]int, this.AtlasWidth * image.GetHeight())
        image.GetRGB(this.Atlas, 0, this.AtlasWidth, 0, 0, this.AtlasWidth, image.GetHeight())
        this.Scale = scale
        this.Wrap = wrap
        this.TintField = tint
        var fields []string = strings.Split(metrics, ","); _ = fields
        this.LineHeight = Java_ParseInt(fields[0])
        for i := int(1); i + 7 < len(fields); i += 8 {
            var glyph []int = make([]int, 7); _ = glyph
            for k := int(0); k < 7; k++ {
                glyph[k] = Java_ParseInt(fields[i + k + 1])
            }
            this.Glyphs.Put(Java_ParseInt(fields[i]), glyph)
        }
        var value *strings.Builder = &strings.Builder{}; _ = value
        if !(len(initial) == 0) {
            for code := range Java_DesktopRange[string](strings.Split(initial, ",")) { _ = code;
                Java_StringBuilderAppend(value, rune(Java_ParseInt(code)))
            }
        }
        this.SetText(value.String())
    return this
}


func (this *GDBitmapText) Text() string {
        return this.TextField
}


func (this *GDBitmapText) Tint() int {
        return this.TintField
}


func (this *GDBitmapText) Width() int {
        return this.WidthField
}


func (this *GDBitmapText) Height() int {
        return this.HeightField
}


func (this *GDBitmapText) SetTint(color int) {
        if !Java_SameObject(this, (*GDBitmapText_EMPTY_Access())) && this.TintField != color {
            this.TintField = color
            this.Recolor = true
        }
}


func (this *GDBitmapText) WordWidth(start int) int {
        var length int = 0; _ = length
        for i := int(start); i < len(this.TextField) && !unicode.IsSpace(rune(this.TextField[i])); i++ {
            var glyph []int = Java_CollectionValue[[]int](this.Glyphs.Get(int(rune(this.TextField[i])))); _ = glyph
            if glyph != nil {
                length += glyph[6]
            }
        }
        return length
}


func (this *GDBitmapText) ColorGlyphs(symbols string, rgb int) {
        this.Outlined = func() string { if (rgb & 0xffffff) == 0xffffff { return symbols }; return "" }()
        for i := int(0); i < len(symbols); i++ {
            var glyph []int = Java_CollectionValue[[]int](this.Glyphs.Get(int(rune(symbols[i])))); _ = glyph
            if glyph == nil {
                continue
            }
            for y := int(0); y < glyph[3]; y++ {
                var start int = (glyph[1] + y) * this.AtlasWidth + glyph[0]; _ = start
                for x := int(0); x < glyph[2]; x++ {
                    this.Atlas[start + x] = (this.Atlas[start + x] & 0xff000000) | (rgb & 0xffffff)
                }
            }
        }
}


func (this *GDBitmapText) SetText(value string) {
        if Java_SameObject(this, (*GDBitmapText_EMPTY_Access())) || (this.TextField == value) {
            return
        }
        this.TextField = value
        var maxWidth int = 0; _ = maxWidth
        for pass := int(0); pass < 2; pass++ {
            var x int = 0; _ = x
            var y int = 0; _ = y
            for i := int(0); i < len(value); i++ {
                var letter rune = rune(value[i]); _ = letter
                if letter == '\n' {
                    x = 0
                    y += this.LineHeight
                    continue
                }
                var glyph []int = Java_CollectionValue[[]int](this.Glyphs.Get(int(letter))); _ = glyph
                if glyph == nil {
                    continue
                }
                if this.Wrap > 0 && x > 0 && i > 0 && unicode.IsSpace(rune(value[i - 1])) && float64((x + this.WordWidth(i))) * this.Scale > float64(this.Wrap) {
                    x = 0
                    y += this.LineHeight
                }
                if pass == 1 {
                    if strings.Index(this.Outlined, string(letter)) >= 0 {
                        this.Outline(glyph, x + glyph[4], y + glyph[5])
                    }
                    this.DrawGlyph(glyph, x + glyph[4], y + glyph[5])
                }
                maxWidth = max(maxWidth, x + glyph[4] + glyph[2])
                x += glyph[6]
            }
            if pass == 0 {
                this.WidthField = max(1, int(math.Ceil(float64(float64(maxWidth) * this.Scale))))
                this.HeightField = max(1, int(math.Ceil(float64(float64((y + this.LineHeight)) * this.Scale))))
                this.Mask = make([]int, this.WidthField * this.HeightField)
                this.Pixels = make([]int, len(this.Mask))
            }
        }
        this.Recolor = true
}


func (this *GDBitmapText) DrawGlyph(glyph []int, dx int, dy int) {
        var left int = int(int64(math.Floor(float64(float64(dx) * this.Scale) + 0.5))); _ = left
        var top int = int(int64(math.Floor(float64(float64(dy) * this.Scale) + 0.5))); _ = top
        for y := int(0); float64(y) < float64(float64(glyph[3])) * this.Scale && top + y < this.HeightField; y++ {
            if top + y < 0 {
                continue
            }
            for x := int(0); float64(x) < float64(float64(glyph[2])) * this.Scale && left + x < this.WidthField; x++ {
                if left + x < 0 {
                    continue
                }
                var pixel int = this.Atlas[(glyph[1] + int((float64(y) / this.Scale))) * this.AtlasWidth + glyph[0] + int((float64(x) / this.Scale))]; _ = pixel
                if (int(uint32(pixel) >> (24))) != 0 {
                    this.Mask[(top + y) * this.WidthField + left + x] = pixel
                }
            }
        }
}


func (this *GDBitmapText) Outline(glyph []int, dx int, dy int) {
        var left int = int((float64(dx) * this.Scale)); _ = left
        var top int = int((float64(dy) * this.Scale)); _ = top
        for y := int(0); float64(y) < float64(float64(glyph[3])) * this.Scale; y++ {
            for x := int(0); float64(x) < float64(float64(glyph[2])) * this.Scale; x++ {
                var pixel int = this.Atlas[(glyph[1] + int((float64(y) / this.Scale))) * this.AtlasWidth + glyph[0] + int((float64(x) / this.Scale))]; _ = pixel
                if (int(uint32(pixel) >> (24))) < 128 {
                    continue
                }
                for row := int(max(0, top + y - 1)); row <= min(this.HeightField - 1, top + y + 1); row++ {
                    for col := int(max(0, left + x - 1)); col <= min(this.WidthField - 1, left + x + 1); col++ {
                        var index int = row * this.WidthField + col; _ = index
                        if this.Mask[index] == 0 {
                            this.Mask[index] = 0xff202020
                        }
                    }
                }
            }
        }
}


func (this *GDBitmapText) Paint(graphics IGraphics, x int, y int) {
graphics = JavaDesktopDynamic(graphics)

        if len(this.Pixels) == 0 {
            return
        }
        if this.Recolor {
            if this.ButtonThickness > 0 && len(this.ButtonPixels) != len(this.Mask) {
                this.ButtonPixels = make([]int, len(this.Mask))
            }
            for i := int(0); i < len(this.Mask); i++ {
                var pixel int = this.Mask[i]; _ = pixel
                if this.ButtonThickness > 0 {
                    this.ButtonPixels[i] = (pixel & 0xff000000) | (this.ButtonColor & 0xffffff)
                }
                var red int = ((int(uint32(pixel) >> (16))) & 255) * ((int(uint32(this.TintField) >> (16))) & 255) / 255; _ = red
                var green int = ((int(uint32(pixel) >> (8))) & 255) * ((int(uint32(this.TintField) >> (8))) & 255) / 255; _ = green
                var blue int = (pixel & 255) * (this.TintField & 255) / 255; _ = blue
                this.Pixels[i] = (pixel & 0xff000000) | (red << 16) | (green << 8) | blue
            }
            this.Recolor = false
        }
        if this.ButtonThickness > 0 {
            for step := int(0); step < 16; step++ {
                var dx int = int(int64(math.Floor(float64(float64(this.ButtonThickness) * math.Cos(float64(float64(step) * Math_PI / 8.0))) + 0.5))); _ = dx
                var dy int = int(int64(math.Floor(float64(float64(this.ButtonThickness) * math.Sin(float64(float64(step) * Math_PI / 8.0))) + 0.5))); _ = dy
                graphics.DrawRGB(this.ButtonPixels, 0, this.WidthField, x + dx, y + dy, this.WidthField, this.HeightField, true)
            }
        }
        graphics.DrawRGB(this.Pixels, 0, this.WidthField, x, y, this.WidthField, this.HeightField, true)
}


var GDBitmapText_classInit JavaClassInit
func GDBitmapText_EnsureInitialized() {
GDBitmapText_classInit.Ensure(func() {
GDBitmapText_EMPTY = NewGDBitmapText()
})
}
func GDBitmapText_EMPTY_Access() **GDBitmapText { GDBitmapText_EnsureInitialized(); return &GDBitmapText_EMPTY }
