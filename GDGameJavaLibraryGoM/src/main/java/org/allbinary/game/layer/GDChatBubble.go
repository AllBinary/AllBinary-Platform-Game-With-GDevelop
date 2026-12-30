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

// Screen-space speech bubble with a multiline label and optional name tag. 
type GDChatBubble struct {
    Background int
    Tag int
    Message string
    Title string
    Lines []string
    X int
    Y int
    Width int
    Height int
    Style *GDRichText
    NameStyle *GDRichText
    NameLayers []IGDGameLayer
    Pixels []int
    Heading []int
}

var GDChatBubble_NONE *GDChatBubble 

func (this *GDChatBubble) initFields() {
    
    
    this.Message = ""
    this.Title = ""
    this.Lines = make([]string, 0)
    
    
    
    
    this.Style = NewGDRichText()
    this.NameStyle = NewGDRichText()
    this.NameLayers = make([]IGDGameLayer, 0)
    this.Pixels = make([]int, 0)
    this.Heading = make([]int, 0)
}


func NewGDChatBubble(background string, tag string) *GDChatBubble {
javaObject := new(GDChatBubble)
 return JavaInit_NewGDChatBubble(javaObject, javaObject, background, tag) }
func JavaInit_NewGDChatBubble(this *GDChatBubble, javaSelf any, background string, tag string) *GDChatBubble {
GDChatBubble_EnsureInitialized()

    
    this.initFields()
        this.Background = GDRichText_Rgb(background)
        this.Tag = func() int { if (len(tag) == 0) { return this.Background }; return GDRichText_Rgb(tag) }()
    return this
}


func (this *GDChatBubble) Update(x int, y int, message string, title string) {
        this.X = x
        this.Y = y
        this.Title = title
        if !(this.Message == message) {
            this.Message = message
            this.Lines = strings.SplitN(message, "\n", -1)
        }
}


func (this *GDChatBubble) NameLayer(layer IGDGameLayer) {
layer = JavaDesktopDynamic(layer)

        if len(this.NameLayers) == 0 || this.NameLayers[0] != layer {
            this.NameLayers = []IGDGameLayer{layer}
        }
}


func (this *GDChatBubble) Paint(graphics IGraphics, layer IGDGameLayer) {
graphics = JavaDesktopDynamic(graphics)

layer = JavaDesktopDynamic(layer)

        this.Style.Size = func() int { if len(this.Lines) > 4 { return 16 }; return 20 }()
        this.Style.Color = 0
        var w int = max(100, layer.GDGameLayer_().GdObject.GDObject_().Width + 48); _ = w
        var h int = max(60, layer.GDGameLayer_().GdObject.GDObject_().Height + 36); _ = h
        var px int = this.X - 32; _ = px
        var py int = this.Y - 24 - h; _ = py
        if w != this.Width || h != this.Height {
            this.Width = w
            this.Height = h
            this.Pixels = make([]int, w * (h + 24))
            for row := int(0); row < h + 24; row++ {
                var radius int = max(0, 10 - min(row, h - 1 - row)); _ = radius
                var inset int = func() int { if row < h { return 10 - int(math.Sqrt(float64(100 - radius * radius))) }; return 0 }(); _ = inset
                var start int = func() int { if row < h { return inset }; return 32 }(); _ = start
                var end int = func() int { if row < h { return w - inset }; return 32 + h + 24 - row }(); _ = end
                for col := int(start); col < end; col++ {
                    this.Pixels[row * w + col] = 0xff000000 | this.Background
                }
            }
        }
        graphics.DrawRGB(this.Pixels, 0, w, px, py, w, h + 24, true)
        if !(len(this.Title) == 0) {
            var labelWidth int = 15 + len(this.Title) * 10; _ = labelWidth
            if len(this.Heading) != labelWidth * 24 {
                this.Heading = make([]int, labelWidth * 24)
                for i := int(0); i < len(this.Heading); i++ {
                    this.Heading[i] = 0xff000000 | this.Tag
                }
            }
            graphics.DrawRGB(this.Heading, 0, labelWidth, px - 3, py - 15, labelWidth, 24, true)
            if len(this.NameLayers) != 0 {
                this.NameStyle.Size = 15
                this.NameStyle.Color = 0xffffff
                this.NameStyle.Paint(graphics, this.NameLayers[0], px + 4, py - 12)
            }
        }
        if !this.Style.Paint(graphics, layer, px + 24, py + 18) {
            this.Fallback(graphics)
        }
}


func (this *GDChatBubble) Fallback(graphics IGraphics) {
graphics = JavaDesktopDynamic(graphics)

        var font IFont = graphics.GetFont(); _ = font
        var row int = font.GetHeight(); _ = row
        var longest int = font.StringWidth(this.Title); _ = longest
        for line := range Java_DesktopRange[string](this.Lines) { _ = line;
            longest = max(longest, font.StringWidth(line))
        }
        var left int = this.X - 32; _ = left
        var top int = this.Y - 24 - this.Height; _ = top
        var previous int = graphics.GetColor(); _ = previous
        graphics.SetColor(this.Background)
        graphics.FillRoundRect(left, top, longest + 48, row * len(this.Lines) + 36, 20, 20)
        for index := int(0); index < 25; index++ {
            graphics.DrawLine(this.X, this.Y - index, this.X + index, this.Y - index)
        }
        graphics.SetColor(0)
        for index := int(0); index < len(this.Lines); index++ {
            graphics.DrawString(this.Lines[index], left + 24, top + 18 + index * row, Graphics_LEFT | Graphics_TOP)
        }
        if !(len(this.Title) == 0) {
            graphics.SetColor(this.Tag)
            graphics.FillRoundRect(left - 3, top - row / 2, font.StringWidth(this.Title) + 16, row + 6, 10, 10)
            graphics.SetColor(0xffffff)
            graphics.DrawString(this.Title, left + 4, top - row / 2 + 3, Graphics_LEFT | Graphics_TOP)
        }
        graphics.SetColor(previous)
}


var GDChatBubble_classInit JavaClassInit
func GDChatBubble_EnsureInitialized() {
GDChatBubble_classInit.Ensure(func() {
GDChatBubble_NONE = NewGDChatBubble("255;255;255", "")
})
}
func GDChatBubble_NONE_Access() **GDChatBubble { GDChatBubble_EnsureInitialized(); return &GDChatBubble_NONE }
