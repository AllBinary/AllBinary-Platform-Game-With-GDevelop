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

// Persistent brush pixels and cropped RenderObject snapshots use the same ARGB data. 
type GDStrokeSurface struct {
    Stride int
    Rows int
    Pixels []int
    LeftField int
    TopField int
    Right int
    Bottom int
    Color int
}

var GDStrokeSurface_EMPTY *GDStrokeSurface 

func (this *GDStrokeSurface) initFields() {
    
    
    
    
    
    
    
    this.Color = 0xff000000
}


func NewGDStrokeSurface(width int, height int) *GDStrokeSurface {
javaObject := new(GDStrokeSurface)
 return JavaInit_NewGDStrokeSurface(javaObject, javaObject, width, height) }
func JavaInit_NewGDStrokeSurface(this *GDStrokeSurface, javaSelf any, width int, height int) *GDStrokeSurface {
GDStrokeSurface_EnsureInitialized()

    
    this.initFields()
        this.Stride = width
        this.Rows = height
        this.Pixels = make([]int, width * height)
        this.LeftField = width
        this.TopField = height
    return this
}


func (this *GDStrokeSurface) Width() int {
        return max(0, this.Right - this.LeftField)
}


func (this *GDStrokeSurface) Height() int {
        return max(0, this.Bottom - this.TopField)
}


func (this *GDStrokeSurface) Left() int {
        return this.LeftField
}


func (this *GDStrokeSurface) Top() int {
        return this.TopField
}


func (this *GDStrokeSurface) SetColor(rgb int) {
        if !Java_SameObject(this, (*GDStrokeSurface_EMPTY_Access())) {
            this.Color = 0xff000000 | rgb
        }
}


func (this *GDStrokeSurface) Clear() {
        if this.Width() == 0 {
            return
        }
        for y := int(this.TopField); y < this.Bottom; y++ {
            Arrays_Fill(this.Pixels, y * this.Stride + this.LeftField, y * this.Stride + this.Right, 0)
        }
        this.LeftField = this.Stride
        this.Right = 0
        this.TopField = this.Rows
        this.Bottom = 0
}


func (this *GDStrokeSurface) Stroke(x1 float64, y1 float64, x2 float64, y2 float64, diameter float64) {
        if diameter <= 0.0 || Java_SameObject(this, (*GDStrokeSurface_EMPTY_Access())) {
            return
        }
        var radius float64 = max(0.5, diameter / 2.0); _ = radius
        var minX int = max(0, int(math.Floor(float64(min(x1, x2) - radius)))); _ = minX
        var minY int = max(0, int(math.Floor(float64(min(y1, y2) - radius)))); _ = minY
        var maxX int = min(this.Stride - 1, int(math.Ceil(float64(max(x1, x2) + radius)))); _ = maxX
        var maxY int = min(this.Rows - 1, int(math.Ceil(float64(max(y1, y2) + radius)))); _ = maxY
        var dx float64 = x2 - x1; _ = dx
        var dy float64 = y2 - y1; _ = dy
        var squared float64 = dx * dx + dy * dy; _ = squared
        for y := int(minY); y <= maxY; y++ {
            for x := int(minX); x <= maxX; x++ {
                var t float64 = func() float64 { if squared == 0.0 { return 0 }; return max(0, min(1.0, ((float64(x) - x1) * dx + (float64(y) - y1) * dy) / squared)) }(); _ = t
                var rx float64 = float64(x) - x1 - t * dx; _ = rx
                var ry float64 = float64(y) - y1 - t * dy; _ = ry
                if rx * rx + ry * ry <= radius * radius {
                    this.Pixels[y * this.Stride + x] = this.Color
                    this.LeftField = min(this.LeftField, x)
                    this.TopField = min(this.TopField, y)
                    this.Right = max(this.Right, x + 1)
                    this.Bottom = max(this.Bottom, y + 1)
                }
            }
        }
}


func (this *GDStrokeSurface) Pixel(x int, y int) int {
        if x < this.LeftField || x >= this.Right || y < this.TopField || y >= this.Bottom {
            return 0
        }
        return this.Pixels[y * this.Stride + x]
}


func (this *GDStrokeSurface) Snapshot() *GDStrokeSurface {
        if this.Width() == 0 {
            return (*GDStrokeSurface_EMPTY_Access())
        }
        var image *GDStrokeSurface = NewGDStrokeSurface(this.Width(), this.Height()); _ = image
        image.LeftField = 0
        image.TopField = 0
        image.Right = image.Stride
        image.Bottom = image.Rows
        for row := int(0); row < image.Rows; row++ {
            copy(image.Pixels[row * image.Stride:row * image.Stride + image.Stride], this.Pixels[(row + this.TopField) * this.Stride + this.LeftField:(row + this.TopField) * this.Stride + this.LeftField + image.Stride])
        }
        return image
}


func (this *GDStrokeSurface) Paint(graphics IGraphics, x int, y int) {
graphics = JavaDesktopDynamic(graphics)

        if this.Width() > 0 && this.Height() > 0 {
            graphics.DrawRGB(this.Pixels, this.TopField * this.Stride + this.LeftField, this.Stride, x + this.LeftField, y + this.TopField, this.Width(), this.Height(), true)
        }
}


var GDStrokeSurface_classInit JavaClassInit
func GDStrokeSurface_EnsureInitialized() {
GDStrokeSurface_classInit.Ensure(func() {
GDStrokeSurface_EMPTY = NewGDStrokeSurface(0, 0)
})
}
func GDStrokeSurface_EMPTY_Access() **GDStrokeSurface { GDStrokeSurface_EnsureInitialized(); return &GDStrokeSurface_EMPTY }
