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

// Lay out styled labels into transparent pixels for the existing game graphics surface. 
type GDSwtRichText struct {
    GDRichText__Renderer
    Cache *JavaTypedMap[*GDRichText, *GDSwtRichText_Frame]
}

var GDSwtRichText_CONTEXT *FontRenderContext = NewFontRenderContext(NewAffineTransform(), true, true)

func (this *GDSwtRichText) initFields() {
    this.Cache = NewJavaTypedMap[*GDRichText, *GDSwtRichText_Frame]()
}

func NewGDSwtRichText() *GDSwtRichText {
    this := &GDSwtRichText{}
    this.GDRichText__Renderer = *NewGDRichText__Renderer()
    this.initFields()
    return this
}


func GDSwtRichText_Parse(source string, base *GDRichText, spans *ArrayList) string {
        var stack *ArrayList = NewArrayList(); _ = stack
        var plain *strings.Builder = &strings.Builder{}; _ = plain
        var current *Span = NewSpan(base); _ = current
        for i := int(0); i < len(source); i++ {
            var ch rune = rune(source[i]); _ = ch
            if base.Markup && ch == '[' {
                var end int = Java_StringIndexOf(source, string(']'), i + 1); _ = end
                if end > i {
                    var tag string = source[i + 1:end]; _ = tag
                    var close_ bool = strings.HasPrefix(tag, "/") && !stack.IsEmpty(); _ = close_
                    var next *Span = func() *Span { if close_ { return NewSpan(stack.Get(stack.Size() - 1)) }; return NewSpan(current) }(); _ = next
                    if close_ || next.Apply(tag) {
                        current.End = Java_StringBuilderLength(plain)
                        if current.End > current.Begin {
                            spans.Add(current)
                        }
                        if close_ {
                            stack.Remove(stack.Size() - 1)
                        } else {
                            stack.Add(current)
                        }
                        current = next
                        current.Begin = Java_StringBuilderLength(plain)
                        i = end
                        continue
                    }
                }
            }
            if ch != '\r' {
                Java_StringBuilderAppend(plain, ch)
            }
        }
        current.End = Java_StringBuilderLength(plain)
        if current.End > current.Begin {
            spans.Add(current)
        }
        return plain.String()
}


func (this *GDSwtRichText) Paint(style *GDRichText, graphics IGraphics, layer IGDGameLayer, x int, y int) bool {
        var content string = layer.Text(); _ = content
        var signature int = Objects_Hash(style.Family, style.Align, style.Size, style.Color, style.Wrap, style.Shadow, style.ShadowColor, style.Outline, style.OutlineWidth, style.Distance, style.Direction); _ = signature
        var frame *GDSwtRichText_Frame = Java_CollectionValue[*GDSwtRichText_Frame](this.Cache.Get(style)); _ = frame
        if frame == nil || frame.Signature != signature || !(frame.Source == content) {
            frame = NewGDSwtRichText_Frame(style, content, signature)
            this.Cache.Put(style, frame)
            layer.SetTextGeometry(frame.Width, frame.Height)
        }
        var alpha int = min(255, max(0, int(layer.GDGameLayer_().GdObject.GDObject_().Opacity))); _ = alpha
        if alpha > 0 {
            var pixels []int; _ = pixels
            if alpha == 255 {
                pixels = frame.Pixels
            } else {
                pixels = make([]int, len(frame.Pixels))
                for i := int(0); i < len(pixels); i++ {
                    var rgba int = int(frame.Pixels[i]); _ = rgba
                    pixels[i] = ((((int(uint32(rgba) >> (24))) * alpha) / 255) << 24) | (rgba & 0xffffff)
                }
            }
            graphics.DrawRGB(pixels, 0, frame.Width, x, y, frame.Width, frame.Height, true)
        }
        return true
}

type Span struct {
    Begin int
    End int
    Style int
    Size int
    Color int
    Outline int
    Shadow int
    Spacing float32
    Family string
}


func (this *Span) initFields() {
        
        
        
        
        
        
        
        
        
}
    

    

// Java overloads of new Span
func NewSpan(args ...any) *Span {
    for pass := 0; pass < 2; pass++ {
        if len(args) == 1 && Java_IsArg[*GDRichText](args[0], pass) {
            return NewSpan_1(Java_Arg[*GDRichText](args[0]))
        }
        if len(args) == 1 && Java_IsArg[*Span](args[0], pass) {
            return NewSpan_2(Java_Arg[*Span](args[0]))
        }
    }
    panic("No Java overload of new Span for the arguments")
}
func NewSpan_1(base *GDRichText) *Span {
        this := &Span{}
        this.initFields()
            this.Size = base.Size
            this.Color = base.Color
            this.Outline = func() int { if base.OutlineWidth > 0 { return base.Outline }; return -1 }()
            this.Shadow = func() int { if base.Shadow { return base.ShadowColor }; return -1 }()
            this.Family = base.Family
        return this
    }
    

    func NewSpan_2(source *Span) *Span {
        this := &Span{}
        this.initFields()
            this.Style = source.Style
            this.Size = source.Size
            this.Family = source.Family
            this.Color = source.Color
            this.Spacing = source.Spacing
            this.Outline = source.Outline
            this.Shadow = source.Shadow
        return this
    }
    

    func Span_Color(value string) int {
            switch strings.ToLower(value) {
                case "red":
                    return 0xff0000
                case "blue":
                    return 0x0000ff
                case "green":
                    return 0x008000
                case "yellow":
                    return 0xffff00
                case "white":
                    return 0xffffff
                case "black":
                    return 0
                default:
                    return GDRichText_Rgb(value)
            }
        panic("unreachable")
    }
    

    func (this *Span) Apply(tag string) bool {
            var equal int = strings.Index(tag, string('=')); _ = equal
            var token string = func() string { if equal < 0 { return tag }; return tag[0:equal] }(); _ = token
            var value string = tag[equal + 1:]; _ = value
            if tryControl1, tryResult1 := func() (tryControl1 int, tryResult1 bool) {
                defer func() {
                    if recovered := recover(); recovered != nil {
                        invalid := Java_ToError(recovered)
                        _ = invalid
                tryControl1, tryResult1 = 1, false; return
                    }
                }()
                switch token {
                    case "b":
                        this.Style |= int(Font_BOLD)
                        break
                    case "i":
                        this.Style |= int(Font_ITALIC)
                        break
                    case "color":
                        this.Color = Span_Color(value)
                        break
                    case "outline":
                        this.Outline = Span_Color(value)
                        break
                    case "shadow":
                        this.Shadow = Span_Color(value)
                        break
                    case "font":
                        this.Family = func() string { if strings.EqualFold("times", value) { return "Serif" }; return value }()
                        break
                    case "size":
                        this.Size = min(512, max(1, Java_ParseInt(value)))
                        break
                    case "spacing":
                        this.Spacing = Java_ParseFloat(value) / max(1, this.Size)
                        break
                    default:
                        tryControl1, tryResult1 = 1, false; return
                }
                tryControl1, tryResult1 = 1, true; return
                return
            }(); tryControl1 == 1 {
                return tryResult1
            }
            panic("unreachable")
        panic("unreachable")
    }
    

    func (this *Span) Attribute(text *AttributedString) {
            var font *Font = NewFont(this.Family, this.Style, this.Size); _ = font
            text.AddAttribute(TextAttribute_FAMILY, font.GetFamily(), this.Begin, this.End)
            text.AddAttribute(TextAttribute_SIZE, float32(this.Size), this.Begin, this.End)
            text.AddAttribute(TextAttribute_FOREGROUND, NewColor(this.Color), this.Begin, this.End)
            if font.IsBold() {
                text.AddAttribute(TextAttribute_WEIGHT, TextAttribute_WEIGHT_BOLD, this.Begin, this.End)
            }
            if font.IsItalic() {
                text.AddAttribute(TextAttribute_POSTURE, TextAttribute_POSTURE_OBLIQUE, this.Begin, this.End)
            }
            if this.Spacing != 0.0 {
                text.AddAttribute(TextAttribute_TRACKING, this.Spacing, this.Begin, this.End)
            }
    }

type GDSwtRichText_Line struct {
    Layout *TextLayout
    Start int
    Baseline int
}


func (this *GDSwtRichText_Line) initFields() {
        
        
        
}
    

    func NewGDSwtRichText_Line(layout *TextLayout, start int, baseline int) *GDSwtRichText_Line {
        this := &GDSwtRichText_Line{}
        this.initFields()
            this.Layout = layout
            this.Start = start
            this.Baseline = baseline
        return this
    }

type GDSwtRichText_Frame struct {
    Source string
    Signature int
    Width int
    Height int
    Pixels []int
}


func (this *GDSwtRichText_Frame) initFields() {
        
        
        
        
        
}
    

    func NewGDSwtRichText_Frame(style *GDRichText, source string, signature int) *GDSwtRichText_Frame {
        this := &GDSwtRichText_Frame{}
        this.initFields()
            this.Source = source
            this.Signature = signature
            var spans *ArrayList = NewArrayList(); _ = spans
            var plain string = GDSwtRichText_Parse(source, style, spans); _ = plain
            style.DrawnStyles = spans.Size()
            var text *AttributedString = NewAttributedString(func() string { if (len(plain) == 0) { return " " }; return plain }()); _ = text
            /* Otherwise - statement - ForEachStmt */
            if (len(plain) == 0) {
                text.AddAttribute(TextAttribute_FONT, NewFont(style.Family, Font_PLAIN, style.Size))
            }
            var lines *ArrayList = NewArrayList(); _ = lines
            var measure *LineBreakMeasurer = NewLineBreakMeasurer(text.GetIterator(), GDSwtRichText_CONTEXT); _ = measure
            var top int = 2; _ = top
            var widest int = 1; _ = widest
            var widthLimit int = func() int { if style.Wrap > 0 { return min(style.Wrap, 4096) }; return 4096 }(); _ = widthLimit
            for measure.GetPosition() < len(plain) && top < 4096 {
                var first int = measure.GetPosition(); _ = first
                if rune(plain[first]) == '\n' {
                    measure.SetPosition(first + 1)
                    top += style.Size
                    continue
                }
                var next int = Java_StringIndexOf(plain, string('\n'), first); _ = next
                var layout *TextLayout = measure.NextLayout(widthLimit, func() int { if next < 0 { return len(plain) }; return next }(), false); _ = layout
                top += int(math.Ceil(float64(layout.GetAscent())))
                lines.Add(NewGDSwtRichText_Line(layout, first, top))
                widest = max(widest, int(math.Ceil(float64(layout.GetAdvance()))))
                top += int(math.Ceil(float64(layout.GetDescent() + layout.GetLeading())))
                if next == measure.GetPosition() {
                    measure.SetPosition(next + 1)
                }
            }
            style.DrawnLines = lines.Size()
            this.Width = min(4104, (func() int { if style.Wrap > 0 { return widthLimit }; return widest }()) + 8)
            this.Height = min(4104, top + 6)
            var image *BufferedImage = NewBufferedImage(this.Width, this.Height, BufferedImage_TYPE_INT_ARGB); _ = image
            var g *Graphics2D = image.CreateGraphics(); _ = g
            if tryControl1 := func() (tryControl1 int) {
                defer func() {
                g.Dispose()
                }()
                g.SetRenderingHint(RenderingHints_KEY_ANTIALIASING, RenderingHints_VALUE_ANTIALIAS_ON)
                g.SetRenderingHint(RenderingHints_KEY_TEXT_ANTIALIASING, RenderingHints_VALUE_TEXT_ANTIALIAS_ON)
                /* Otherwise - statement - ForEachStmt */
                return
            }(); tryControl1 == 1 {
                return this
            }
            this.Pixels = (func() *DataBufferInt { value := any(image.GetRaster().GetDataBuffer()); if value == nil { var zero *DataBufferInt; return zero }; return value.(*DataBufferInt) }()).GetData()
        return this
    }

