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

// Clockwise phase follows the four edge durations, with a movable origin. 
type GDRectanglePath struct {
    Left float64
    Right float64
    Top float64
    Bottom float64
    Horizontal float64
    Vertical float64
    Progress float64
    Easing string
    PreviousX int
    PreviousY int
    Clockwise bool
}

var GDRectanglePath_EMPTY *GDRectanglePath 

func (this *GDRectanglePath) initFields() {
    
    
    
    
    
    
    
    this.Easing = ""
    
    
    
}




// Java overloads of new GDRectanglePath
func NewGDRectanglePath(args ...any) *GDRectanglePath {
javaObject := new(GDRectanglePath)
 return JavaInit_NewGDRectanglePath(javaObject, javaObject, args...) }
func JavaInit_NewGDRectanglePath(this *GDRectanglePath, javaSelf any, args ...any) *GDRectanglePath {
GDRectanglePath_EnsureInitialized()

    for pass := 0; pass < 2; pass++ {
        if len(args) == 0 {
            return JavaInit_NewGDRectanglePath_1(this, javaSelf)
        }
        if len(args) == 8 && Java_IsArg[IGDGameLayer](args[0], pass) && Java_IsArg[float64](args[1], pass) && Java_IsArg[float64](args[2], pass) && Java_IsArg[float64](args[3], pass) && Java_IsArg[float64](args[4], pass) && Java_IsArg[bool](args[5], pass) && Java_IsArg[string](args[6], pass) && Java_IsArg[string](args[7], pass) {
            return JavaInit_NewGDRectanglePath_2(this, javaSelf, Java_Arg[IGDGameLayer](args[0]), Java_Arg[float64](args[1]), Java_Arg[float64](args[2]), Java_Arg[float64](args[3]), Java_Arg[float64](args[4]), Java_Arg[bool](args[5]), Java_Arg[string](args[6]), Java_Arg[string](args[7]))
        }
    }
    panic("No Java overload of new GDRectanglePath for the arguments")
}
func NewGDRectanglePath_1() *GDRectanglePath {
javaObject := new(GDRectanglePath)
 return JavaInit_NewGDRectanglePath_1(javaObject, javaObject) }
func JavaInit_NewGDRectanglePath_1(this *GDRectanglePath, javaSelf any) *GDRectanglePath {
GDRectanglePath_EnsureInitialized()

    
    this.initFields()
    return this
}


func NewGDRectanglePath_2(layer IGDGameLayer, width float64, height float64, horizontal float64, vertical float64, clockwise bool, corner string, easing string) *GDRectanglePath {
layer = JavaDesktopDynamic(layer)

javaObject := new(GDRectanglePath)
 return JavaInit_NewGDRectanglePath_2(javaObject, javaObject, layer, width, height, horizontal, vertical, clockwise, corner, easing) }
func JavaInit_NewGDRectanglePath_2(this *GDRectanglePath, javaSelf any, layer IGDGameLayer, width float64, height float64, horizontal float64, vertical float64, clockwise bool, corner string, easing string) *GDRectanglePath {
layer = JavaDesktopDynamic(layer)

GDRectanglePath_EnsureInitialized()

    
    this.initFields()
        this.PreviousX = layer.GetXP()
        this.PreviousY = layer.GetYP()
        this.Left = float64(this.PreviousX) - (func() float64 { if strings.Contains(corner, "right") { return width }; return 0.0 }())
        this.Top = float64(this.PreviousY) - (func() float64 { if strings.HasPrefix(corner, "Bottom") { return height }; return 0.0 }())
        this.Right = this.Left + width
        this.Bottom = this.Top + height
        this.Horizontal = max(0.001, horizontal)
        this.Vertical = max(0.001, vertical)
        this.Clockwise = clockwise
        this.Easing = easing
        this.Corner(corner)
    return this
}


func (this *GDRectanglePath) Duration() float64 {
        return 2.0 * (this.Horizontal + this.Vertical)
}


func (this *GDRectanglePath) NearestCorner(x float64, y float64) {
        var rightSide bool = max(this.Right - x, -(this.Right - x)) < max(this.Left - x, -(this.Left - x)); _ = rightSide
        var bottomSide bool = max(this.Bottom - y, -(this.Bottom - y)) < max(this.Top - y, -(this.Top - y)); _ = bottomSide
        if bottomSide {
            this.Corner(func() string { if rightSide { return "Bottom-right corner" }; return "Bottom-left corner" }())
        } else {
            this.Corner(func() string { if rightSide { return "Top-right corner" }; return "Top-left corner" }())
        }
}


func (this *GDRectanglePath) Corner(corner string) {
        switch corner {
            case "Top-right corner":
                this.Progress = this.Horizontal / this.Duration()
                break
            case "Bottom-right corner":
                this.Progress = 0.5
                break
            case "Bottom-left corner":
                this.Progress = 0.5 + this.Horizontal / this.Duration()
                break
            default:
                this.Progress = 0.0
        }
}


func (this *GDRectanglePath) Edge() int {
        var t float64 = this.Progress * this.Duration(); _ = t
        if t < this.Horizontal {
            return 0
        }
        if t < this.Horizontal + this.Vertical {
            return 1
        }
        if t < 2.0 * this.Horizontal + this.Vertical {
            return 2
        }
        return 3
}


func (this *GDRectanglePath) Matches(condition string) bool {
        var edge int = this.Edge(); _ = edge
        var moving int = (edge + (func() int { if this.Clockwise { return 0 }; return 2 }())) % 4; _ = moving
        switch condition {
            case "IsMovingClockwise":
                return this.Clockwise
            case "IsMovingRight":
                return moving == 0
            case "IsMovingDown":
                return moving == 1
            case "IsMovingLeft":
                return moving == 2
            case "IsMovingUp":
                return moving == 3
            case "IsOnTop":
                return edge == 0
            case "IsOnRight":
                return edge == 1
            case "IsOnBottom":
                return edge == 2
            case "IsOnLeft":
                return edge == 3
            default:
                panic(errors.New(JavaDesktopString(condition)))
        }
    panic("unreachable")
}


func (this *GDRectanglePath) Value(property string) float64 {
        switch property {
            case "HorizontalEdgeDuration":
                return this.Horizontal
            case "VerticalEdgeDuration":
                return this.Vertical
            case "Left":
                return this.Left
            case "Right":
                return this.Right
            case "Top":
                return this.Top
            case "Bottom":
                return this.Bottom
            case "Width":
                return this.Right - this.Left
            case "Height":
                return this.Bottom - this.Top
            case "LoopDuration":
                return this.Duration()
            case "CurrentTime":
                return this.Progress * this.Duration()
            default:
                panic(errors.New(JavaDesktopString(property)))
        }
    panic("unreachable")
}


func (this *GDRectanglePath) Toggle() {
        this.Clockwise = !this.Clockwise
}


func (this *GDRectanglePath) Set(property string, value float64) {
        switch property {
            case "SetLeft":
                this.Left = value
                break
            case "SetRight":
                this.Right = value
                break
            case "SetTop":
                this.Top = value
                break
            case "SetBottom":
                this.Bottom = value
                break
            case "SetHorizontalEdgeDuration":
                this.Horizontal = max(0.001, value)
                break
            case "SetVerticalEdgeDuration":
                this.Vertical = max(0.001, value)
                break
            default:
                panic(errors.New(JavaDesktopString(property)))
        }
}


func (this *GDRectanglePath) Ease(t float64) float64 {
        if ("easeInOutSine" == this.Easing) {
            return (1.0 - math.Cos(float64(Math_PI * t))) * 0.5
        }
        if ("easeInOutBack" == this.Easing) {
            var s float64 = 1.70158 * 1.525; _ = s
            var x float64 = func() float64 { if t < 0.5 { return 2.0 * t }; return 2.0 * t - 2.0 }(); _ = x
            return func() float64 { if t < 0.5 { return x * x * ((s + 1.0) * x - s) / 2.0 }; return (x * x * ((s + 1.0) * x + s) + 2.0) / 2.0 }()
        }
        if ("easeInOutQuad" == this.Easing) {
            return func() float64 { if t < 0.5 { return 2.0 * t * t }; return 1.0 - 2.0 * (1.0 - t) * (1.0 - t) }()
        }
        return t
}


// throws Exception
func (this *GDRectanglePath) Step(layer IGDGameLayer, millis int64) {
layer = JavaDesktopDynamic(layer)

        if Java_SameObject(this, (*GDRectanglePath_EMPTY_Access())) {
            return
        }
        var dx int = layer.GetXP() - this.PreviousX; _ = dx
        var dy int = layer.GetYP() - this.PreviousY; _ = dy
        this.Left += float64(dx)
        this.Right += float64(dx)
        this.Top += float64(dy)
        this.Bottom += float64(dy)
        var time float64 = this.Duration() * this.Progress; _ = time
        var edge int = this.Edge(); _ = edge
        var x float64 = this.Left; _ = x
        var y float64 = this.Top; _ = y
        var width float64 = this.Right - this.Left; _ = width
        var height float64 = this.Bottom - this.Top; _ = height
        switch edge {
            case 0:
                x += width * this.Ease(time / this.Horizontal)
                break
            case 1:
                x = this.Right
                y += height * this.Ease((time - this.Horizontal) / this.Vertical)
                break
            case 2:
                y = this.Bottom
                x = this.Right - width * this.Ease((time - this.Horizontal - this.Vertical) / this.Horizontal)
                break
            case 3:
                y = this.Bottom - height * this.Ease((time - 2.0 * this.Horizontal - this.Vertical) / this.Vertical)
                break
            default:
                panic(errors.New(fmt.Sprint()))
        }
        this.PreviousX = int(int64(math.Floor(float64(x) + 0.5)))
        this.PreviousY = int(int64(math.Floor(float64(y) + 0.5)))
        layer.GDGameLayer_().GdObject.SetX(this.PreviousX)
        layer.GDGameLayer_().GdObject.SetY(this.PreviousY)
        layer.UpdatePosition()
        this.Progress += float64(int64((func() int { if this.Clockwise { return 1 }; return -1 }())) * millis) / (1000.0 * this.Duration())
        this.Progress -= math.Floor(float64(this.Progress))
}


var GDRectanglePath_classInit JavaClassInit
func GDRectanglePath_EnsureInitialized() {
GDRectanglePath_classInit.Ensure(func() {
GDRectanglePath_EMPTY = NewGDRectanglePath()
})
}
func GDRectanglePath_EMPTY_Access() **GDRectanglePath { GDRectanglePath_EnsureInitialized(); return &GDRectanglePath_EMPTY }
