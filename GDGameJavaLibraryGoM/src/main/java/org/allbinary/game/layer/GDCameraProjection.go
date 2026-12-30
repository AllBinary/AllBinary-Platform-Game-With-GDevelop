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

type GDCameraProjection struct {
javaDesktopSelf any

}

// The Java class GDCameraProjection has subclasses so its variables are this interface
type IGDCameraProjection interface {
    GDCameraProjection_() *GDCameraProjection
    PrepareSprite(animation IIndexedAnimation)
    BeginOpacity(graphics IGraphics, fraction float32) float32
    EndOpacity(graphics IGraphics, previous float32)
    TextBackdrop(layer IGDGameLayer, resource string)
    LabelButtons(buttons IBasicArrayList)
    BeginLighting(graphics IGraphics) IGraphics
    FinishLighting(screen IGraphics, scene IGraphics)
    PublishFrame(scene IGraphics)
    ReadFrame(graphics IGraphics, pixels []int, width int, height int) bool
    ClipViewport(graphics IGraphics, x int, y int, width int, height int) int
    RestoreViewport(graphics IGraphics, saved int, x int, y int, width int, height int)
    Viewport(graphics IGraphics, x int, y int, scaleX float32, scaleY float32) bool
    SupportsSliderRotation() bool
    RotateSlider(graphics IGraphics, zoom float64, angle int, centerX int, centerY int)
    SupportsWidthScale() bool
    ScaleWidth(graphics IGraphics, widthScale float32, originX int) IGraphics
    Reflect(graphics IGraphics, zoom float64, y int, height int)
    Transform(graphics IGraphics, zoom float64)
}

func (this *GDCameraProjection) GDCameraProjection_() *GDCameraProjection {
    return this
}

var GDCameraProjection_Instance IGDCameraProjection 

func NewGDCameraProjection() *GDCameraProjection {
javaObject := new(GDCameraProjection)
 return JavaInit_NewGDCameraProjection(javaObject, javaObject) }
func JavaInit_NewGDCameraProjection(this *GDCameraProjection, javaSelf any) *GDCameraProjection {
this.javaDesktopSelf = javaSelf

GDCameraProjection_EnsureInitialized()

    
    return this
}


func GDCameraProjection_GetInstance() IGDCameraProjection {
GDCameraProjection_EnsureInitialized()

        return (*GDCameraProjection_Instance_Access())
}


func GDCameraProjection_Install(projection IGDCameraProjection) {
projection = JavaDesktopDynamic(projection)

GDCameraProjection_EnsureInitialized()

        (*GDCameraProjection_Instance_Access()) = projection
}


func (this *GDCameraProjection) PrepareSprite(animation IIndexedAnimation) {
animation = JavaDesktopDynamic(animation)

}


func (this *GDCameraProjection) BeginOpacity(graphics IGraphics, fraction float32) float32 {
graphics = JavaDesktopDynamic(graphics)

        return 1.0
}


func (this *GDCameraProjection) EndOpacity(graphics IGraphics, previous float32) {
graphics = JavaDesktopDynamic(graphics)

}


// throws Exception
func (this *GDCameraProjection) TextBackdrop(layer IGDGameLayer, resource string) {
layer = JavaDesktopDynamic(layer)

}


func (this *GDCameraProjection) LabelButtons(buttons IBasicArrayList) {
buttons = JavaDesktopDynamic(buttons)

}


func (this *GDCameraProjection) BeginLighting(graphics IGraphics) IGraphics {
graphics = JavaDesktopDynamic(graphics)

        return graphics
}


func (this *GDCameraProjection) FinishLighting(screen IGraphics, scene IGraphics) {
screen = JavaDesktopDynamic(screen)

scene = JavaDesktopDynamic(scene)

}


func (this *GDCameraProjection) PublishFrame(scene IGraphics) {
scene = JavaDesktopDynamic(scene)

}


func (this *GDCameraProjection) ReadFrame(graphics IGraphics, pixels []int, width int, height int) bool {
graphics = JavaDesktopDynamic(graphics)

        return false
}


func (this *GDCameraProjection) ClipViewport(graphics IGraphics, x int, y int, width int, height int) int {
graphics = JavaDesktopDynamic(graphics)

        graphics.ClipRect(x, y, width, height)
        return 0
}


func (this *GDCameraProjection) RestoreViewport(graphics IGraphics, saved int, x int, y int, width int, height int) {
graphics = JavaDesktopDynamic(graphics)

        graphics.SetClip(x, y, width, height)
}


func (this *GDCameraProjection) Viewport(graphics IGraphics, x int, y int, scaleX float32, scaleY float32) bool {
graphics = JavaDesktopDynamic(graphics)

        return false
}


func (this *GDCameraProjection) SupportsSliderRotation() bool {
        return false
}


func (this *GDCameraProjection) RotateSlider(graphics IGraphics, zoom float64, angle int, centerX int, centerY int) {
graphics = JavaDesktopDynamic(graphics)

}


func (this *GDCameraProjection) SupportsWidthScale() bool {
        return false
}


func (this *GDCameraProjection) ScaleWidth(graphics IGraphics, widthScale float32, originX int) IGraphics {
graphics = JavaDesktopDynamic(graphics)

        return graphics
}


func (this *GDCameraProjection) Reflect(graphics IGraphics, zoom float64, y int, height int) {
graphics = JavaDesktopDynamic(graphics)

        JavaDesktopDynamic[IGDCameraProjection](this).Transform(graphics, zoom)
}


func (this *GDCameraProjection) Transform(graphics IGraphics, zoom float64) {
graphics = JavaDesktopDynamic(graphics)

}


var GDCameraProjection_classInit JavaClassInit
func GDCameraProjection_EnsureInitialized() {
GDCameraProjection_classInit.Ensure(func() {
GDCameraProjection_Instance = NewGDCameraProjection()
})
}
func GDCameraProjection_Instance_Access() *IGDCameraProjection { GDCameraProjection_EnsureInitialized(); return &GDCameraProjection_Instance }

func (this *GDCameraProjection) JavaDesktopReceiver() any { if this==nil {return nil}; return this.javaDesktopSelf }
func (this *GDCameraProjection) JavaDesktopSetSelf(self any) { this.javaDesktopSelf = self }
