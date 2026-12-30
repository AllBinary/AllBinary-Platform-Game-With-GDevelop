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

// Screen controls and outline for a primitive drawing object. 
type GDViewControl struct {
    Width int
    Size int
    Color int
    TrackHeight int
    Low float64
    High float64
    Spacing float64
    ValueField float64
    CheckboxField bool
    CheckedField bool
    ReadOnly bool
    TopAligned bool
    Border bool
    Left int
    Top int
    Right int
    Bottom int
    Outline int
    Thickness int
    DrawBorder bool
    Pixels []int
    LineColor int
    FilledWidth int
}

var GDViewControl_EMPTY *GDViewControl 

func (this *GDViewControl) initFields() {
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    this.Thickness = 1
    
    this.Pixels = make([]int, 0)
    
    this.FilledWidth = -1
}

func NewGDViewControl() *GDViewControl {
javaObject := new(GDViewControl)
 return JavaInit_NewGDViewControl(javaObject, javaObject) }
func JavaInit_NewGDViewControl(this *GDViewControl, javaSelf any) *GDViewControl {
GDViewControl_EnsureInitialized()

    
    this.initFields()
    return this
}


func (this *GDViewControl) Meter(width int, height int, maximum float64, value float64) {
        if width < 1 || height < 1 || width > 4096 || height > 4096 || width * height > 4194304 {
            panic(errors.New(JavaDesktopString("Invalid continuous bar dimensions")))
        }
        this.Slider(width, height, 1, 0x1877d3, 0.0, maximum, 0.0, value)
        this.ReadOnly = true
        this.TopAligned = true
}


func (this *GDViewControl) Maximum() float64 {
        return this.High
}


func (this *GDViewControl) IsMeter() bool {
        return this.TopAligned
}


func (this *GDViewControl) ParseColor(tint string) int {
        return GDRichText_Rgb(strings.ReplaceAll(tint, string(" "), string("")))
}


func (this *GDViewControl) Slider(length int, height int, thumb int, tint int, minimum float64, maximum float64, interval float64, initial float64) {
        this.Width = max(1, length)
        this.TrackHeight = max(1, height)
        this.Size = max(1, thumb)
        this.Color = tint
        this.Low = minimum
        this.High = maximum
        this.Spacing = interval
        this.SetValue(initial)
}


func (this *GDViewControl) Checkbox(side int, tint int, initial bool) {
        this.CheckboxField = true
        this.Color = tint
        this.Size = side
        this.CheckedField = initial
}


func (this *GDViewControl) SetChecked(value bool) {
        this.CheckedField = value
}


func (this *GDViewControl) SetReadOnly(readOnly bool) {
        this.ReadOnly = readOnly
}


func (this *GDViewControl) Checked() bool {
        return this.CheckedField
}


func (this *GDViewControl) SetValue(next float64) {
        this.ValueField = min(this.High, max(this.Low, next))
}


func (this *GDViewControl) SetMaximum(maximum float64) {
        this.High = max(this.Low, maximum)
        this.SetValue(this.ValueField)
}


func (this *GDViewControl) Value() float64 {
        return this.ValueField
}


func (this *GDViewControl) Contains(x int, y int) bool {
        if this.ReadOnly {
            return false
        }
        if this.CheckboxField {
            return x >= 0 && y >= 0 && x < this.Size && y < this.Size
        }
        return !this.Border && x >= -this.Size / 2 && x <= this.Width + this.Size / 2 && max(y, -(y)) <= this.Size
}


func (this *GDViewControl) Input(x int, press bool) {
        if this.ReadOnly {
            return
        }
        if this.CheckboxField {
            if press {
                this.CheckedField = !this.CheckedField
            }
            return
        }
        var offset float64 = float64(x) * (this.High - this.Low) / float64(this.Width); _ = offset
        if this.Spacing > 0.0 {
            var ticks int64 = int64(math.Floor(float64(offset / this.Spacing) + 0.5)); _ = ticks
            var inverse float64 = 1.0 / this.Spacing; _ = inverse
            this.SetValue(this.Low + (func() float64 { if inverse == math.RoundToEven(float64(inverse)) { return float64(ticks) / inverse }; return float64(ticks) * this.Spacing }()))
        } else {
            this.SetValue(this.Low + offset)
        }
}


func (this *GDViewControl) Rectangle(x1 int, y1 int, x2 int, y2 int, tint int) {
        this.Border = true
        this.DrawBorder = true
        this.Left = x1
        this.Top = y1
        this.Right = x2
        this.Bottom = y2
        this.Color = tint
}


func (this *GDViewControl) BeginFrame() {
        this.DrawBorder = false
}


func (this *GDViewControl) PaintMeter(graphics IGraphics, x int, y int) {
graphics = JavaDesktopDynamic(graphics)

        var filled int = func() int { if this.High > this.Low { return int(int64(math.Floor(float64(float64(this.Width) * (this.ValueField - this.Low) / (this.High - this.Low)) + 0.5))) }; return 0 }(); _ = filled
        var length int = this.Width * this.TrackHeight; _ = length
        if length != len(this.Pixels) || filled != this.FilledWidth || this.LineColor != this.Color {
            if len(this.Pixels) != length {
                this.Pixels = make([]int, length)
            }
            this.LineColor = this.Color
            this.FilledWidth = filled
            var paint int = 0xff000000 | this.Color; _ = paint
            for column := int(0); column < this.Width; column++ {
                this.Pixels[column] = func() int { if column < filled { return paint }; return 0x609ba9b8 }()
            }
            for offset := int(this.Width); offset < length; offset += this.Width {
                copy(this.Pixels[offset:offset + this.Width], this.Pixels[0:0 + this.Width])
            }
        }
        graphics.DrawRGB(this.Pixels, 0, this.Width, x, func() int { if this.TopAligned { return y }; return y - this.TrackHeight / 2 }(), this.Width, this.TrackHeight, true)
}


func (this *GDViewControl) Edge(graphics IGraphics, x int, y int, width int, height int) {
graphics = JavaDesktopDynamic(graphics)

        var left int = max(x, graphics.GetClipX()); _ = left
        var top int = max(y, graphics.GetClipY()); _ = top
        var right int = min(x + width, graphics.GetClipX() + graphics.GetClipWidth()); _ = right
        var bottom int = min(y + height, graphics.GetClipY() + graphics.GetClipHeight()); _ = bottom
        if left >= right || top >= bottom {
            return
        }
        var length int = (right - left) * (bottom - top); _ = length
        if length > len(this.Pixels) || this.LineColor != this.Color {
            this.Pixels = make([]int, length)
            this.LineColor = this.Color
            Arrays_Fill(this.Pixels, 0xff000000 | this.Color)
        }
        graphics.DrawRGB(this.Pixels, 0, right - left, left, top, right - left, bottom - top, true)
}


func (this *GDViewControl) Paint(graphics IGraphics, x int, y int) {
graphics = JavaDesktopDynamic(graphics)

        if this.Border {
            if this.DrawBorder {
                var width int = this.Right - this.Left; _ = width
                var height int = this.Bottom - this.Top; _ = height
                this.Edge(graphics, x + this.Left, y + this.Top, width, this.Thickness)
                this.Edge(graphics, x + this.Left, y + this.Bottom - this.Thickness, width, this.Thickness)
                this.Edge(graphics, x + this.Left, y + this.Top, this.Thickness, height)
                this.Edge(graphics, x + this.Right - this.Thickness, y + this.Top, this.Thickness, height)
            }
            return
        }
        if this.ReadOnly && !this.CheckboxField && (this.TopAligned || this.TrackHeight >= this.Size) {
            this.PaintMeter(graphics, x, y)
            return
        }
        var radius int = this.Size / 2; _ = radius
        var width int = func() int { if this.CheckboxField { return this.Size }; return this.Width + this.Size }(); _ = width
        if width <= 0 || this.Size <= 0 {
            return
        }
        if len(this.Pixels) != width * this.Size {
            this.Pixels = make([]int, width * this.Size)
        }
        var thumb int = radius + (func() int { if this.High > this.Low { return int(int64(math.Floor(float64(float64(this.Width) * (this.ValueField - this.Low) / (this.High - this.Low)) + 0.5))) }; return 0 }()); _ = thumb
        var ink int = 0xff000000 | this.Color; _ = ink
        for row := int(0); row < this.Size; row++ {
            for column := int(0); column < width; column++ {
                var pixel int = 0; _ = pixel
                if this.CheckboxField {
                    var edge bool = row < 2 || column < 2 || row >= this.Size - 2 || column >= this.Size - 2; _ = edge
                    var tick bool = max(row + max(column - this.Size / 3, -(column - this.Size / 3)) - this.Size * 2 / 3, -(row + max(column - this.Size / 3, -(column - this.Size / 3)) - this.Size * 2 / 3)) <= 1 && column >= this.Size / 6 && column < this.Size * 5 / 6; _ = tick
                    pixel = func() int { if edge || (this.CheckedField && !tick) { return ink }; return 0xffffffff }()
                } else {
                    var dx int = column - thumb; _ = dx
                    var dy int = row - radius; _ = dy
                    if dx * dx + dy * dy <= radius * radius {
                        pixel = ink
                    } else if column >= radius && column < width - radius && row >= radius - this.TrackHeight / 2 && row < radius - this.TrackHeight / 2 + this.TrackHeight {
                        pixel = func() int { if column < thumb { return ink }; return 0xff9ba9b8 }()
                    }
                }
                this.Pixels[row * width + column] = pixel
            }
        }
        graphics.DrawRGB(this.Pixels, 0, width, func() int { if this.CheckboxField { return x }; return x - radius }(), func() int { if this.CheckboxField { return y }; return y - radius }(), width, this.Size, true)
}


var GDViewControl_classInit JavaClassInit
func GDViewControl_EnsureInitialized() {
GDViewControl_classInit.Ensure(func() {
GDViewControl_EMPTY = NewGDViewControl()
})
}
func GDViewControl_EMPTY_Access() **GDViewControl { GDViewControl_EnsureInitialized(); return &GDViewControl_EMPTY }
