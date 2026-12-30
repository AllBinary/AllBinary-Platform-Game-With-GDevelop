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

var GDCameraProjection_Instance IGDCameraProjection = NewGDCameraProjection()

func NewGDCameraProjection() *GDCameraProjection {
    this := &GDCameraProjection{}
    return this
}


func GDCameraProjection_GetInstance() IGDCameraProjection {
        return GDCameraProjection_Instance
}


func GDCameraProjection_Install(projection IGDCameraProjection) {
        GDCameraProjection_Instance = projection
}


func (this *GDCameraProjection) PrepareSprite(animation IIndexedAnimation) {
}


func (this *GDCameraProjection) BeginOpacity(graphics IGraphics, fraction float32) float32 {
        return 1.0
}


func (this *GDCameraProjection) EndOpacity(graphics IGraphics, previous float32) {
}


// throws Exception
func (this *GDCameraProjection) TextBackdrop(layer IGDGameLayer, resource string) {
}


func (this *GDCameraProjection) LabelButtons(buttons IBasicArrayList) {
}


func (this *GDCameraProjection) BeginLighting(graphics IGraphics) IGraphics {
        return graphics
}


func (this *GDCameraProjection) FinishLighting(screen IGraphics, scene IGraphics) {
}


func (this *GDCameraProjection) PublishFrame(scene IGraphics) {
}


func (this *GDCameraProjection) ReadFrame(graphics IGraphics, pixels []int, width int, height int) bool {
        return false
}


func (this *GDCameraProjection) ClipViewport(graphics IGraphics, x int, y int, width int, height int) int {
        graphics.ClipRect(x, y, width, height)
        return 0
}


func (this *GDCameraProjection) RestoreViewport(graphics IGraphics, saved int, x int, y int, width int, height int) {
        graphics.SetClip(x, y, width, height)
}


func (this *GDCameraProjection) Viewport(graphics IGraphics, x int, y int, scaleX float32, scaleY float32) bool {
        return false
}


func (this *GDCameraProjection) SupportsSliderRotation() bool {
        return false
}


func (this *GDCameraProjection) RotateSlider(graphics IGraphics, zoom float64, angle int, centerX int, centerY int) {
}


func (this *GDCameraProjection) SupportsWidthScale() bool {
        return false
}


func (this *GDCameraProjection) ScaleWidth(graphics IGraphics, widthScale float32, originX int) IGraphics {
        return graphics
}


func (this *GDCameraProjection) Reflect(graphics IGraphics, zoom float64, y int, height int) {
        this.Transform(graphics, zoom)
}


func (this *GDCameraProjection) Transform(graphics IGraphics, zoom float64) {
}

