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

// Text properties used by BBText and label-effect events. 
type GDRichText struct {
    Markup bool
    Family string
    Align string
    Size int
    FontScale float64
    FontPixels float64
    NaturalWrap float64
    Wrap int
    Color int
    Outline int
    OutlineWidth int
    Shadow bool
    ShadowColor int
    Distance int
    Direction float64
    DrawnLines int
    DrawnStyles int
}

var GDRichText_NONE *GDRichText = NewGDRichText()
var GDRichText_Renderer *GDRichText__Renderer = NewGDRichText__Renderer()

func (this *GDRichText) initFields() {
    
    this.Family = "Arial"
    this.Align = "left"
    this.Size = 24
    this.FontScale = 1.0
    this.FontPixels = 24.0
    
    
    this.Color = 0xffffff
    
    
    
    
    
    
    
    
}

func NewGDRichText() *GDRichText {
    this := &GDRichText{}
    this.initFields()
    return this
}


func GDRichText_Install(renderer *GDRichText__Renderer) {
        GDRichText_Renderer = renderer
}


func (this *GDRichText) RefreshDimensions() {
        this.Size = max(1, int(int64(math.Floor(float64(this.FontPixels * this.FontScale) + 0.5))))
        this.Wrap = max(0, int(int64(math.Floor(float64(this.NaturalWrap * this.FontScale) + 0.5))))
}


func (this *GDRichText) Configure(font string, alignment string, fontSize int, color int, width int) {
        this.Markup = true
        this.Family = font
        this.Align = alignment
        this.Size = fontSize
        this.FontPixels = float64(fontSize)
        this.NaturalWrap = float64(width)
        this.Color = color
        this.Wrap = width
}


func (this *GDRichText) ConfigureOutlined(alignment string, fontSize int, color int, width int, strokeColor string, strokeWidth int) {
        this.Configure(this.Family, alignment, fontSize, color, width)
        this.Markup = false
        this.Outline = GDRichText_Rgb(strokeColor)
        this.OutlineWidth = strokeWidth
}


func GDRichText_Rgb(value string) int {
        if strings.HasPrefix(value, "#") {
            return Java_ParseIntRadix(value[1:], 16)
        }
        var first int = strings.Index(value, string(';')); _ = first
        var last int = strings.LastIndex(value, string(';')); _ = last
        if first <= 0 || (int32(first) == int32(last)) {
            panic(errors.New(fmt.Sprint(value)))
        }
        return (Java_ParseInt(value[0:first]) << 16) | (Java_ParseInt(value[first + 1:last]) << 8) | Java_ParseInt(value[last + 1:])
}


func (this *GDRichText) Paint(graphics IGraphics, layer IGDGameLayer, x int, y int) bool {
        return GDRichText_Renderer.Paint(this, graphics, layer, x, y)
}

type GDRichText__Renderer struct {
}


func NewGDRichText__Renderer() *GDRichText__Renderer {
    this := &GDRichText__Renderer{}
    return this
}
    

    func (this *GDRichText__Renderer) Paint(style *GDRichText, graphics IGraphics, layer IGDGameLayer, x int, y int) bool {
            return false
    }

