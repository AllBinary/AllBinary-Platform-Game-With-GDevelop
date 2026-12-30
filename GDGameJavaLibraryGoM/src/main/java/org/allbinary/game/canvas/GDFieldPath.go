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

// A PathPainter stroke advances once per scene frame, even when several conditions inspect it. 
type GDFieldPath struct {
    Width float64
    Height float64
    MinimumLength float64
    X []float64
    Y []float64
    Count int
    Frame int64
    Length float64
    Start bool
    Vertex bool
    Done bool
    Drawing bool
    HitX float64
    HitY float64
}


func (this *GDFieldPath) initFields() {
    
    
    
    this.X = make([]float64, 32)
    this.Y = make([]float64, 32)
    
    this.Frame = int64(-1)
    
    
    
    
    
    
    
}


func NewGDFieldPath(width float64, height float64, minimumLength float64) *GDFieldPath {
javaObject := new(GDFieldPath)
 return JavaInit_NewGDFieldPath(javaObject, javaObject, width, height, minimumLength) }
func JavaInit_NewGDFieldPath(this *GDFieldPath, javaSelf any, width float64, height float64, minimumLength float64) *GDFieldPath {
    
    this.initFields()
        this.Width = max(1.0, width)
        this.Height = max(1.0, height)
        this.MinimumLength = minimumLength
    return this
}


func (this *GDFieldPath) Append(x float64, y float64) {
        if this.Count == len(this.X) {
            this.X = Arrays_CopyOf(this.X, this.Count * 2)
            this.Y = Arrays_CopyOf(this.Y, this.Count * 2)
        }
        if this.Count > 0 {
            this.Length += math.Hypot(float64(this.X[this.Count - 1] - x), float64(this.Y[this.Count - 1] - y))
        }
        this.X[this.Count] = x
        this.Y[this.Count] = y
        this.Count++
}


func (this *GDFieldPath) Reset(down bool, x float64, y float64) {
        this.Start = false
        this.Vertex = false
        this.Done = false
        this.Drawing = down
        this.Count = 0
        this.Length = 0.0
        if down {
            this.Append(x, y)
        }
}


func (this *GDFieldPath) Step(frame int64, down bool, x float64, y float64) bool {
        if this.Frame == frame {
            return false
        }
        this.Frame = frame
        this.Start = false
        this.Vertex = false
        this.Done = false
        if !this.Drawing && down {
            this.Reset(true, x, y)
            this.Start = true
        } else if this.Drawing {
            var last int = this.Count - 1; _ = last
            if math.Floor(float64(x / this.Width)) != math.Floor(float64(this.X[last] / this.Width)) || math.Floor(float64(y / this.Height)) != math.Floor(float64(this.Y[last] / this.Height)) {
                this.Append(x, y)
                this.Vertex = true
            }
            if !down {
                this.Drawing = false
                this.Done = this.Length >= this.MinimumLength
                this.Vertex = false
            }
        }
        return true
}


func (this *GDFieldPath) Condition(type_ string) bool {
        if strings.HasSuffix(type_, "::PathIsStarted") {
            return this.Start
        }
        if strings.HasSuffix(type_, "::VertexIsAdded") {
            return this.Vertex
        }
        if strings.HasSuffix(type_, "::PathIsDone") {
            return this.Done
        }
        if strings.HasSuffix(type_, "::IsDrawingPath") {
            return this.Drawing
        }
        if strings.HasSuffix(type_, "::PathIsLongEnough") {
            return this.Length >= this.MinimumLength
        }
        if strings.HasSuffix(type_, "::HasIntersection") {
            return this.Crossed()
        }
        return false
}


func (this *GDFieldPath) Crossed() bool {
        var last int = this.Count - 1; _ = last
        if last < 3 {
            return false
        }
        var ax float64 = this.X[last - 1]; _ = ax
        var ay float64 = this.Y[last - 1]; _ = ay
        var dx float64 = this.X[last] - ax; _ = dx
        var dy float64 = this.Y[last] - ay; _ = dy
        for i := int(1); i < last - 1; i++ {
            var ex float64 = this.X[i] - this.X[i - 1]; _ = ex
            var ey float64 = this.Y[i] - this.Y[i - 1]; _ = ey
            var divisor float64 = dx * ey - dy * ex; _ = divisor
            if divisor == 0.0 {
                continue
            }
            var ux float64 = this.X[i - 1] - ax; _ = ux
            var uy float64 = this.Y[i - 1] - ay; _ = uy
            var t float64 = (ux * ey - uy * ex) / divisor; _ = t
            var u float64 = (ux * dy - uy * dx) / divisor; _ = u
            if t >= 0.0 && t <= 1.0 && u >= 0.0 && u <= 1.0 {
                this.HitX = ax + t * dx
                this.HitY = ay + t * dy
                return true
            }
        }
        return false
}


func (this *GDFieldPath) Intersects(field *GDMarchingField, x float64, y float64) bool {
        for i := int(0); i <= this.Count; i++ {
            var px float64 = func() float64 { if i == this.Count { return x }; return this.X[i] }(); _ = px
            var py float64 = func() float64 { if i == this.Count { return y }; return this.Y[i] }(); _ = py
            if field.Contains(px, py) {
                this.HitX = px
                this.HitY = py
                return true
            }
        }
        return false
}


func (this *GDFieldPath) Deposit(field *GDMarchingField) {
        for i := int(1); i < this.Count; i++ {
            field.Stroke(this.X[i - 1], this.Y[i - 1], this.X[i], this.Y[i], 10.0, 1.5, false)
        }
}


func (this *GDFieldPath) Display(layer IGDGameLayer, x float64, y float64) {
layer = JavaDesktopDynamic(layer)

        if !(func() bool { _, ok := any(layer.GDGameLayer_().PrimitiveDrawing).(*GDPrimitiveDrawing); return ok }()) {
            return
        }
        var painter *GDPrimitiveDrawing = func() *GDPrimitiveDrawing { value := any(layer.GDGameLayer_().PrimitiveDrawing); if value == nil { var zero *GDPrimitiveDrawing; return zero }; return value.(*GDPrimitiveDrawing) }(); _ = painter
        painter.ClearShapes()
        if !this.Drawing {
            return
        }
        for i := int(1); i <= this.Count; i++ {
            var px float64 = func() float64 { if i == this.Count { return x }; return this.X[i] }(); _ = px
            var py float64 = func() float64 { if i == this.Count { return y }; return this.Y[i] }(); _ = py
            painter.Draw(false, int(this.X[i - 1]) - layer.GetXP(), int(this.Y[i - 1]) - layer.GetYP(), int(px) - layer.GetXP(), int(py) - layer.GetYP(), 4)
        }
}

