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

// Additive colored lights with a polar depth buffer for polygon shadows. 
type GDLightMap struct {
    Lights *ArrayList
    Obstacles *ArrayList
    Pixels []int
    Colors []int
    Width int
    Height int
    Ambient int
    Ready bool
}

var GDLightMap_NONE *GDLightMap = NewGDLightMap()
var GDLightMap_RAYS int = 1024
var GDLightMap_ANGLE float64 = 2.0 * Math_PI / float64(GDLightMap_RAYS)

func (this *GDLightMap) initFields() {
    this.Lights = NewArrayList()
    this.Obstacles = NewArrayList()
    this.Pixels = make([]int, 0)
    this.Colors = make([]int, 0)
    
    
    
    
}

func NewGDLightMap() *GDLightMap {
    this := &GDLightMap{}
    this.initFields()
    return this
}


// synchronized
func (this *GDLightMap) Reset() {
        this.Ready = false
        this.Lights.Clear()
        this.Obstacles.Clear()
        this.Width = 0
}


func (this *GDLightMap) Initialized() bool {
        return this.Width > 0
}


func (this *GDLightMap) Begin(width int, height int, red int, green int, blue int) {
        this.Width = width
        this.Height = height
        this.Ambient = (red << 16) | (green << 8) | blue
        this.Pixels = make([]int, width * height)
        this.Colors = make([]int, width * height)
}


// throws Exception
func (this *GDLightMap) AddLight(layers IBasicArrayList, radius int, red int, green int, blue int, texture string) {
        for i := int(0); i < layers.Size(); i++ {
            var layer IGDGameLayer = func() IGDGameLayer { value := any(layers.Get(i)); if value == nil { var zero IGDGameLayer; return zero }; return value.(IGDGameLayer) }(); _ = layer
            if this.Lights.IsEmpty() {
                layer.GDGameLayer_().LightMap = this
            }
            this.Lights.Add(NewLight(layer, radius, red, green, blue, texture))
        }
}


func (this *GDLightMap) AddObstacle(layers IBasicArrayList, width float64, height float64, points []float64) {
        for i := int(0); i < layers.Size(); i++ {
            this.Obstacles.Add(NewGDLightMap_Obstacle(func() IGDGameLayer { value := any(layers.Get(i)); if value == nil { var zero IGDGameLayer; return zero }; return value.(IGDGameLayer) }(), width, height, points))
        }
}


func (this *GDLightMap) Finish() {
        this.Ready = true
}


// synchronized
func (this *GDLightMap) Paint(graphics IGraphics) {
        if !this.Ready || this.Width == 0 || !GDCameraProjection_GetInstance().ReadFrame(graphics, this.Pixels, this.Width, this.Height) {
            return
        }
        Arrays_Fill(this.Colors, this.Ambient)
        /* Otherwise - statement - ForEachStmt */
        /* Otherwise - statement - ForEachStmt */
        for index := int(0); index < len(this.Pixels); index++ {
            var pixel int = this.Pixels[index]; _ = pixel
            var color int = this.Colors[index]; _ = color
            this.Pixels[index] = 0xff000000 | (((pixel >> 16 & 255) * (color >> 16) / 255) << 16) | (((pixel >> 8 & 255) * (color >> 8 & 255) / 255) << 8) | (pixel & 255) * (color & 255) / 255
        }
        graphics.DrawRGB(this.Pixels, 0, this.Width, 0, 0, this.Width, this.Height, false)
}

type Light struct {
    Layer IGDGameLayer
    Textured bool
    Radius int
    Tint []int
    Ray []int16
    Reach []float64
    Dx []float64
    Dy []float64
}


func (this *Light) initFields() {
        
        
        
        
        
        this.Reach = make([]float64, GDLightMap_RAYS)
        this.Dx = make([]float64, GDLightMap_RAYS)
        this.Dy = make([]float64, GDLightMap_RAYS)
}
    

    func NewLight(layer IGDGameLayer, radius int, red int, green int, blue int, texture string) *Light {
        this := &Light{}
        this.initFields()
            this.Layer = layer
            this.Textured = !(len(texture) == 0)
            this.Radius = radius
            var side int = radius * 2; _ = side
            this.Tint = make([]int, side * side)
            this.Ray = make([]int16, side * side)
            var width int = 1; _ = width
            var height int = 1; _ = height
            var source []int = []int{-1}; _ = source
            if !(len(texture) == 0) {
                var image IImage = GDWorldImage_Load(texture); _ = image
                width = image.GetWidth()
                height = image.GetHeight()
                source = make([]int, width * height)
                image.GetRGB(source, 0, width, 0, 0, width, height)
            }
            for i := int(0); i < GDLightMap_RAYS; i++ {
                this.Dx[i] = math.Cos(float64(float64(i) * GDLightMap_ANGLE))
                this.Dy[i] = math.Sin(float64(float64(i) * GDLightMap_ANGLE))
            }
            for y := int(0); y < side; y++ {
                for x := int(0); x < side; x++ {
                    var index int = y * side + x; _ = index
                    var distance float64 = math.Hypot(float64(x - radius), float64(y - radius)); _ = distance
                    if distance >= float64(radius) {
                        continue
                    }
                    var angle float64 = math.Atan2(float64(y - radius), float64(x - radius)); _ = angle
                    this.Ray[index] = int16((int(int64(math.Floor(float64(angle / GDLightMap_ANGLE) + 0.5))) & (GDLightMap_RAYS - 1)))
                    var pixel int = source[(y * height / side) * width + x * width / side]; _ = pixel
                    var strength float64 = (1.0 - distance / float64(radius)) * float64((int(uint32(pixel) >> (24)))) * float64((pixel & 255)) / 65025.0; _ = strength
                    this.Tint[index] = (int((float64(red) * strength)) << 16) | (int((float64(green) * strength)) << 8) | int((float64(blue) * strength))
                }
            }
        return this
    }
    

    func (this *Light) Shadow(points []float64) {
            var x int = this.Layer.GetXP(); _ = x
            var y int = this.Layer.GetYP(); _ = y
            for i := int(0); i < len(points); i += 2 {
                var j int = (i + 2) % len(points); _ = j
                var ax float64 = points[i] - float64(x); _ = ax
                var ay float64 = points[i + 1] - float64(y); _ = ay
                var ex float64 = points[j] - points[i]; _ = ex
                var ey float64 = points[j + 1] - points[i + 1]; _ = ey
                var cross float64 = ax * ey - ay * ex; _ = cross
                for rayIndex := int(0); rayIndex < GDLightMap_RAYS; rayIndex++ {
                    var determinant float64 = this.Dx[rayIndex] * ey - this.Dy[rayIndex] * ex; _ = determinant
                    if max(determinant, -(determinant)) < 0.000001 {
                        continue
                    }
                    var distance float64 = cross / determinant; _ = distance
                    if distance < 0.0 || distance * distance >= this.Reach[rayIndex] {
                        continue
                    }
                    var position float64 = (ax * this.Dy[rayIndex] - ay * this.Dx[rayIndex]) / determinant; _ = position
                    if position >= 0.0 && position <= 1.0 {
                        this.Reach[rayIndex] = distance * distance
                    }
                }
            }
    }

type GDLightMap_Obstacle struct {
    Layer IGDGameLayer
    Vertices []float64
    World []float64
    Width float64
    Height float64
}


func (this *GDLightMap_Obstacle) initFields() {
        
        
        
        
        
}
    

    func NewGDLightMap_Obstacle(layer IGDGameLayer, width float64, height float64, vertices []float64) *GDLightMap_Obstacle {
        this := &GDLightMap_Obstacle{}
        this.initFields()
            this.Layer = layer
            this.Width = width
            this.Height = height
            this.Vertices = vertices
            this.World = make([]float64, len(vertices))
        return this
    }
    

    func (this *GDLightMap_Obstacle) Update() {
            var angle float64 = (float64(this.Layer.GDGameLayer_().GdObject.Angle()) * math.Pi / 180); _ = angle
            var cos float64 = math.Cos(float64(angle)); _ = cos
            var sin float64 = math.Sin(float64(angle)); _ = sin
            var w int = this.Layer.GDGameLayer_().GdObject.GDObject_().Width; _ = w
            var h int = this.Layer.GDGameLayer_().GdObject.GDObject_().Height; _ = h
            for i := int(0); i < len(this.Vertices); i += 2 {
                var x float64 = (this.Vertices[i] / this.Width - 0.5) * float64(w); _ = x
                var y float64 = (this.Vertices[i + 1] / this.Height - 0.5) * float64(h); _ = y
                this.World[i] = float64(this.Layer.GetXP()) + float64(w) * 0.5 + cos * x - sin * y
                this.World[i + 1] = float64(this.Layer.GetYP()) + float64(h) * 0.5 + sin * x + cos * y
            }
    }

