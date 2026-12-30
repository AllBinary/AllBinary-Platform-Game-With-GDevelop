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

// The FlashTransitionPainter object paints in camera space even if its origin is off screen. 
type GDFlashTransition struct {
    Clock *GDInstructionState
    Start int64
    Duration int64
    Color int
    Opacity int
    Type string
    Direction string
    Row []int
}

var GDFlashTransition_NONE []*GDFlashTransition 

func (this *GDFlashTransition) initFields() {
    
    
    
    
    
    
    
    this.Row = make([]int, 0)
}


func NewGDFlashTransition(clock *GDInstructionState, color int, seconds float64, type_ string, direction string, opacity int) *GDFlashTransition {
javaObject := new(GDFlashTransition)
 return JavaInit_NewGDFlashTransition(javaObject, javaObject, clock, color, seconds, type_, direction, opacity) }
func JavaInit_NewGDFlashTransition(this *GDFlashTransition, javaSelf any, clock *GDInstructionState, color int, seconds float64, type_ string, direction string, opacity int) *GDFlashTransition {
GDFlashTransition_EnsureInitialized()

    
    this.initFields()
        this.Clock = clock
        this.Start = clock.SceneTime()
        this.Duration = max(0, int64(math.Floor(float64(seconds * 1000.0) + 0.5)))
        this.Color = color & 0xffffff
        this.Opacity = func() int { if opacity <= 0 { return 255 }; return min(255, opacity) }()
        this.Type = func() string { if (len(type_) == 0) { return "Flash" }; return type_ }()
        this.Direction = direction
    return this
}


func (this *GDFlashTransition) Ended() bool {
        return this.Clock.SceneTime() - this.Start >= this.Duration
}


func (this *GDFlashTransition) Progress() float64 {
        var elapsed int64 = max(0, this.Clock.SceneTime() - this.Start); _ = elapsed
        var t float64 = func() float64 { if this.Duration == 0 { return 1 }; return min(1.0, float64(elapsed) / float64(this.Duration)) }(); _ = t
        if (this.Direction == "Backward") {
            return 1.0 - t
        }
        if (this.Direction == "Both") {
            return min(2.0 * t, 2.0 * (1.0 - t))
        }
        return t
}


func (this *GDFlashTransition) Paint(graphics IGraphics) {
graphics = JavaDesktopDynamic(graphics)

        var progress float64 = this.Progress(); _ = progress
        if progress <= 0.0 {
            return
        }
        var left int = graphics.GetClipX(); _ = left
        var top int = graphics.GetClipY(); _ = top
        var width int = graphics.GetClipWidth(); _ = width
        var height int = graphics.GetClipHeight(); _ = height
        if width <= 0 || height <= 0 {
            return
        }
        var alpha int = func() int { if (this.Type == "Flash") { return int(int64(math.Floor(float64(progress * float64(this.Opacity)) + 0.5))) }; return this.Opacity }(); _ = alpha
        if alpha == 0 {
            return
        }
        var w int = func() int { if (this.Type == "Horizontal") { return int(int64(math.Floor(float64(progress * float64(width)) + 0.5))) }; return width }(); _ = w
        var h int = func() int { if (this.Type == "Vertical") { return int(int64(math.Floor(float64(progress * float64(height)) + 0.5))) }; return height }(); _ = h
        if w == 0 || h == 0 {
            return
        }
        var circle bool = (this.Type == "Circular") && progress < 1.0; _ = circle
        var radius int = int(math.Ceil(float64((math.Hypot(float64(width), float64(height)) * 0.5 + 1.0) * progress))); _ = radius
        if alpha == 255 {
            var original int = graphics.GetColor(); _ = original
            if tryControl1 := func() (tryControl1 int) {
                defer func() {
                graphics.SetColor(original)
                }()
                graphics.SetColor(0xff000000 | this.Color)
                if circle {
                    graphics.FillArc(left + width / 2 - radius, top + height / 2 - radius, radius * 2, radius * 2, 0, 360)
                } else {
                    graphics.FillRect(left, top, w, h)
                }
                return
            }(); tryControl1 == 1 {
                return
            }
            return
        }
        if len(this.Row) < w {
            this.Row = make([]int, w)
        }
        Arrays_Fill(this.Row, (alpha << 24) | this.Color)
        for y := int(0); y < h; y++ {
            var inset int = 0; _ = inset
            if circle {
                var dy int = y - height / 2; _ = dy
                if max(dy, -(dy)) >= radius {
                    continue
                }
                var half int = int(math.Sqrt(float64(float64(radius) * float64(radius) - float64(dy) * float64(dy)))); _ = half
                inset = max(0, width / 2 - half)
            }
            graphics.DrawRGB(this.Row, 0, w, left + inset, top + y, w - 2 * inset, 1, true)
        }
}


var GDFlashTransition_classInit JavaClassInit
func GDFlashTransition_EnsureInitialized() {
GDFlashTransition_classInit.Ensure(func() {
GDFlashTransition_NONE = make([]*GDFlashTransition, 0)
})
}
func GDFlashTransition_NONE_Access() *[]*GDFlashTransition { GDFlashTransition_EnsureInitialized(); return &GDFlashTransition_NONE }
