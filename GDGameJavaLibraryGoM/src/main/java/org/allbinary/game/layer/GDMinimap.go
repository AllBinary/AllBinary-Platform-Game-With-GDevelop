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

// Projects live layer positions into a fixed map or a player-relative radar. 
type GDMinimap struct {
    Dots *ArrayList
    Pixels []int
    Used int
    Count int
    Width int
    Height int
    ShiftX int
    ShiftY int
    Follow bool
    Round bool
    Rotate bool
    Sweep float64
    Speed float64
    FocusX float64
    FocusY float64
    Angle float64
    RadiusX float64
    RadiusY float64
    ScaleX float64
    ScaleY float64
}

var GDMinimap_NONE *GDMinimap 

func (this *GDMinimap) initFields() {
    this.Dots = NewArrayList()
    this.Pixels = make([]int, 0)
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
}

func NewGDMinimap() *GDMinimap {
javaObject := new(GDMinimap)
 return JavaInit_NewGDMinimap(javaObject, javaObject) }
func JavaInit_NewGDMinimap(this *GDMinimap, javaSelf any) *GDMinimap {
GDMinimap_EnsureInitialized()

    
    this.initFields()
    return this
}


func (this *GDMinimap) Begin(map_ IGDGameLayer, follow bool, round bool, rotate bool, padding float64, range_ float64, speed float64, left float64, top float64, areaWidth float64, areaHeight float64, shiftX int, shiftY int, elapsed int64) {
map_ = JavaDesktopDynamic(map_)

        this.Used = 0
        this.Width = map_.GDGameLayer_().GdObject.GDObject_().Width
        this.Height = map_.GDGameLayer_().GdObject.GDObject_().Height
        this.ShiftX = shiftX
        this.ShiftY = shiftY
        this.Follow = follow
        this.Round = round
        this.Rotate = rotate
        this.Speed = speed
        this.Sweep = float64(math.Mod(float64((this.Sweep + float64(elapsed) * speed * 0.001)), float64(360)))
        this.FocusX = left + areaWidth / 2.0
        this.FocusY = top + areaHeight / 2.0
        this.Angle = 0.0
        this.RadiusX = max(1.0, float64(this.Width) / 2.0 - padding)
        this.RadiusY = max(1.0, float64(this.Height) / 2.0 - padding)
        this.ScaleX = this.RadiusX / float64(max(1.0, func() float64 { if follow { return range_ }; return areaWidth / 2.0 }()))
        this.ScaleY = this.RadiusY / float64(max(1.0, func() float64 { if follow { return range_ }; return areaHeight / 2.0 }()))
}


func (this *GDMinimap) Focus(candidates IBasicArrayList) {
candidates = JavaDesktopDynamic(candidates)

        if !this.Follow || candidates.Size() == 0 {
            return
        }
        var target IGDGameLayer = func() IGDGameLayer { value := any(candidates.Get(0)); if value == nil { var zero IGDGameLayer; return zero }; return value.(IGDGameLayer) }(); _ = target
        this.FocusX = float64(target.GDGameLayer_().GdObject.CenterX() + this.ShiftX - target.GDGameLayer_().ViewOriginX)
        this.FocusY = float64(target.GDGameLayer_().GdObject.CenterY() + this.ShiftY - target.GDGameLayer_().ViewOriginY)
        if this.Rotate {
            this.Angle = float64(-target.GDGameLayer_().GdObject.Angle())
        }
}


// throws Exception
func (this *GDMinimap) Mark(layers IBasicArrayList, color string, shape string, size float64, edge bool, rotateMarker bool) {
layers = JavaDesktopDynamic(layers)

        var rgb int = GDRichText_Rgb(color); _ = rgb
        var cos float64 = math.Cos(float64((float64(this.Angle) * math.Pi / 180))); _ = cos
        var sin float64 = math.Sin(float64((float64(this.Angle) * math.Pi / 180))); _ = sin
        for i := int(0); i < layers.Size(); i++ {
            var layer IGDGameLayer = func() IGDGameLayer { value := any(layers.Get(i)); if value == nil { var zero IGDGameLayer; return zero }; return value.(IGDGameLayer) }(); _ = layer
            if layer.IsDestroyed() {
                continue
            }
            var dx float64 = float64(layer.GDGameLayer_().GdObject.CenterX() + this.ShiftX - layer.GDGameLayer_().ViewOriginX) - this.FocusX; _ = dx
            var dy float64 = float64(layer.GDGameLayer_().GdObject.CenterY() + this.ShiftY - layer.GDGameLayer_().ViewOriginY) - this.FocusY; _ = dy
            var x float64 = (dx * cos - dy * sin) * this.ScaleX; _ = x
            var y float64 = (dy * cos + dx * sin) * this.ScaleY; _ = y
            var distance float64 = func() float64 { if this.Round { return math.Hypot(float64(x / this.RadiusX), float64(y / this.RadiusY)) }; return max(max(x / this.RadiusX, -(x / this.RadiusX)), max(y / this.RadiusY, -(y / this.RadiusY))) }(); _ = distance
            if distance > 1.0 {
                if !edge {
                    continue
                }
                x /= distance
                y /= distance
            }
            if this.Used == this.Dots.Size() {
                this.Dots.Add(make([]int, 6))
            }
            var dot []int = Java_CollectionValue[[]int](this.Dots.Get(Java_PostIncrement(&this.Used))); _ = dot
            dot[0] = int(int64(math.Floor(float64(x) + 0.5)))
            dot[1] = int(int64(math.Floor(float64(y) + 0.5)))
            dot[2] = rgb
            dot[3] = max(1, int(int64(math.Floor(float64(size / 2.0) + 0.5))))
            dot[4] = func() int { if ("Square" == shape) { return 4 }; return func() int { if ("Triangle" == shape) { return 3 }; return func() int { if ("Star" == shape) { return 10 }; return func() int { if ("Diamond" == shape) { return 8 }; return 0 }() }() }() }()
            dot[5] = int(this.Angle) + (func() int { if rotateMarker { return int(layer.GDGameLayer_().GdObject.Angle()) }; return 0 }())
        }
}


func (this *GDMinimap) Finish() {
        this.Count = this.Used
}


func (this *GDMinimap) Line(x1 int, y1 int, x2 int, y2 int, rgb int) {
        var length int = max(1, max(max(x2 - x1, -(x2 - x1)), max(y2 - y1, -(y2 - y1)))); _ = length
        for i := int(0); i <= length; i++ {
            var x int = x1 + int(math.Floor(float64(float32((x2 - x1)) * float32(i) / float32(length)) + 0.5)); _ = x
            var y int = y1 + int(math.Floor(float64(float32((y2 - y1)) * float32(i) / float32(length)) + 0.5)); _ = y
            if x >= 0 && x < this.Width && y >= 0 && y < this.Height {
                this.Pixels[y * this.Width + x] = 0xff000000 | rgb
            }
        }
}


func (this *GDMinimap) Paint(graphics IGraphics, left int, top int) {
graphics = JavaDesktopDynamic(graphics)

        if this.Width <= 0 || this.Height <= 0 {
            return
        }
        if len(this.Pixels) != this.Width * this.Height {
            this.Pixels = make([]int, this.Width * this.Height)
        } else {
            Arrays_Fill(this.Pixels, 0)
        }
        var cx int = this.Width / 2; _ = cx
        var cy int = this.Height / 2; _ = cy
        if this.Speed != 0.0 {
            this.Line(cx, cy, cx + int((this.RadiusX * math.Cos(float64((float64(this.Sweep) * math.Pi / 180))))), cy + int((this.RadiusY * math.Sin(float64((float64(this.Sweep) * math.Pi / 180))))), 0x55bb99)
        }
        for i := int(0); i < this.Count; i++ {
            var dot []int = Java_CollectionValue[[]int](this.Dots.Get(i)); _ = dot
            var x int = cx + dot[0]; _ = x
            var y int = cy + dot[1]; _ = y
            var r int = dot[3]; _ = r
            if dot[4] == 0 || dot[4] == 4 {
                for row := int(-r); row <= r; row++ {
                    var extent int = func() int { if dot[4] == 4 { return r }; return int(math.Sqrt(float64(r * r - row * row))) }(); _ = extent
                    this.Line(x - extent, y + row, x + extent, y + row, dot[2])
                }
            } else {
                var sides int = func() int { if dot[4] == 8 { return 4 }; return dot[4] }(); _ = sides
                var previousX int = x; _ = previousX
                var previousY int = y; _ = previousY
                for point := int(0); point <= sides; point++ {
                    var angle float64 = (float64(float64(dot[5]) + float64(point) * 360.0 / float64(sides)) * math.Pi / 180); _ = angle
                    var radius int = func() int { if sides == 10 && point % 2 == 1 { return r / 2 }; return r }(); _ = radius
                    var nextX int = x + int(int64(math.Floor(float64(float64(radius) * math.Cos(float64(angle))) + 0.5))); _ = nextX
                    var nextY int = y + int(int64(math.Floor(float64(float64(radius) * math.Sin(float64(angle))) + 0.5))); _ = nextY
                    if point > 0 {
                        this.Line(previousX, previousY, nextX, nextY, dot[2])
                    }
                    previousX = nextX
                    previousY = nextY
                }
            }
        }
        graphics.DrawRGB(this.Pixels, 0, this.Width, left, top, this.Width, this.Height, true)
}


var GDMinimap_classInit JavaClassInit
func GDMinimap_EnsureInitialized() {
GDMinimap_classInit.Ensure(func() {
GDMinimap_NONE = NewGDMinimap()
})
}
func GDMinimap_NONE_Access() **GDMinimap { GDMinimap_EnsureInitialized(); return &GDMinimap_NONE }
