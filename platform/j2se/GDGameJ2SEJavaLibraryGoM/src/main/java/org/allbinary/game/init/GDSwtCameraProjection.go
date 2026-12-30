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

type GDSwtCameraProjection struct {
    GDCameraProjection
}


func NewGDSwtCameraProjection() *GDSwtCameraProjection {
javaObject := new(GDSwtCameraProjection)
 return JavaInit_NewGDSwtCameraProjection(javaObject, javaObject) }
func JavaInit_NewGDSwtCameraProjection(this *GDSwtCameraProjection, javaSelf any) *GDSwtCameraProjection {
    
    JavaInit_NewGDCameraProjection(&this.GDCameraProjection, javaSelf)
    return this
}


func (this *GDSwtCameraProjection) ReadFrame(graphics IGraphics, pixels []int, width int, height int) bool {
graphics = JavaDesktopDynamic(graphics)

        if !(func() bool { _, ok := any(graphics).(*SwtDisplayGraphics); return ok }()) {
            return false
        }
        var display *SwtDisplayGraphics = func() *SwtDisplayGraphics { value := any(graphics); if value == nil { var zero *SwtDisplayGraphics; return zero }; return value.(*SwtDisplayGraphics) }(); _ = display
        if !(func() bool { _, ok := any(display.GetImage()).(*SwtMutableImage); return ok }()) {
            return false
        }
        var image *SwtMutableImage = func() *SwtMutableImage { value := any(display.GetImage()); if value == nil { var zero *SwtMutableImage; return zero }; return value.(*SwtMutableImage) }(); _ = image
        if image.GetWidth() < width || image.GetHeight() < height {
            return false
        }
        var data *EclipseImageData = (func() *EclipseImage { value := any(image.GetImage()); if value == nil { var zero *EclipseImage; return zero }; return value.(*EclipseImage) }()).GetImageData(); _ = data
        if !data.Palette.IsDirect {
            return false
        }
        for y := int(0); y < height; y++ {
            data.GetPixels(0, y, width, pixels, y * width)
        }
        var red int = data.Palette.RedMask; _ = red
        var green int = data.Palette.GreenMask; _ = green
        var blue int = data.Palette.BlueMask; _ = blue
        if red != 0xff0000 || green != 0xff00 || blue != 0xff {
            var r int = Integer_NumberOfTrailingZeros(red); _ = r
            var g int = Integer_NumberOfTrailingZeros(green); _ = g
            var b int = Integer_NumberOfTrailingZeros(blue); _ = b
            for i := int(0); i < width * height; i++ {
                var pixel int = pixels[i]; _ = pixel
                pixels[i] = ((int(uint32((pixel & red)) >> (r))) << 16) | ((int(uint32((pixel & green)) >> (g))) << 8) | (int(uint32((pixel & blue)) >> (b)))
            }
        }
        return true
}


func (this *GDSwtCameraProjection) Viewport(graphics IGraphics, x int, y int, scaleX float32, scaleY float32) bool {
graphics = JavaDesktopDynamic(graphics)

        if !(func() bool { _, ok := any(graphics).(*SwtDisplayGraphics); return ok }()) {
            return false
        }
        var transform *EclipseTransform = NewEclipseTransform(EclipseDisplay_GetDefault()); _ = transform
        if tryControl1, tryResult1 := func() (tryControl1 int, tryResult1 bool) {
            defer func() {
            transform.Dispose()
            }()
            transform.SetElements(scaleX, 0.0, 0.0, scaleY, float32(x), float32(y))
            (func() *SwtDisplayGraphics { value := any(graphics); if value == nil { var zero *SwtDisplayGraphics; return zero }; return value.(*SwtDisplayGraphics) }()).G.SetTransform(transform)
            return
        }(); tryControl1 == 1 {
            return tryResult1
        }
        return true
}


func (this *GDSwtCameraProjection) SupportsSliderRotation() bool {
        return true
}


func (this *GDSwtCameraProjection) RotateSlider(graphics IGraphics, zoom float64, angle int, centerX int, centerY int) {
graphics = JavaDesktopDynamic(graphics)

        if !(func() bool { _, ok := any(graphics).(*SwtDisplayGraphics); return ok }()) {
            return
        }
        var matrix *EclipseTransform = NewEclipseTransform(EclipseDisplay_GetDefault()); _ = matrix
        if tryControl1 := func() (tryControl1 int) {
            defer func() {
            matrix.Dispose()
            }()
            var swt *SwtDisplayGraphics = func() *SwtDisplayGraphics { value := any(graphics); if value == nil { var zero *SwtDisplayGraphics; return zero }; return value.(*SwtDisplayGraphics) }(); _ = swt
            var util *GDUtil = GDUtil_GetInstance(); _ = util
            var scale float32 = float32(zoom); _ = scale
            matrix.SetElements(scale, 0.0, 0.0, scale, float32(util.SceneWindowWidth()) * (1.0 - scale) / 2.0, float32(util.SceneWindowHeight()) * (1.0 - scale) / 2.0)
            matrix.Translate(float32(centerX), float32(centerY))
            matrix.Rotate(float32(angle))
            matrix.Translate(float32(-centerX), float32(-centerY))
            swt.G.SetTransform(matrix)
            return
        }(); tryControl1 == 1 {
            return
        }
}


func (this *GDSwtCameraProjection) SupportsWidthScale() bool {
        return true
}


func (this *GDSwtCameraProjection) ScaleWidth(graphics IGraphics, widthScale float32, originX int) IGraphics {
graphics = JavaDesktopDynamic(graphics)

        if !(func() bool { _, ok := any(graphics).(*SwtDisplayGraphics); return ok }()) {
            return graphics
        }
        return NewWidthGraphics(func() *SwtDisplayGraphics { value := any(graphics); if value == nil { var zero *SwtDisplayGraphics; return zero }; return value.(*SwtDisplayGraphics) }(), widthScale, originX)
}


func (this *GDSwtCameraProjection) Reflect(graphics IGraphics, zoom float64, y int, height int) {
graphics = JavaDesktopDynamic(graphics)

        if !(func() bool { _, ok := any(graphics).(*SwtDisplayGraphics); return ok }()) {
            return
        }
        var matrix *EclipseTransform = NewEclipseTransform(EclipseDisplay_GetDefault()); _ = matrix
        if tryControl1 := func() (tryControl1 int) {
            defer func() {
            matrix.Dispose()
            }()
            var util *GDUtil = GDUtil_GetInstance(); _ = util
            var scale float32 = float32(zoom); _ = scale
            matrix.SetElements(scale, 0.0, 0.0, -scale, float32(util.SceneWindowWidth()) * (1.0 - scale) / 2.0, float32(util.SceneWindowHeight()) * (1.0 - scale) / 2.0 + float32((2 * y + height)) * scale)
            (func() *SwtDisplayGraphics { value := any(graphics); if value == nil { var zero *SwtDisplayGraphics; return zero }; return value.(*SwtDisplayGraphics) }()).G.SetTransform(matrix)
            return
        }(); tryControl1 == 1 {
            return
        }
}


func (this *GDSwtCameraProjection) Transform(graphics IGraphics, zoom float64) {
graphics = JavaDesktopDynamic(graphics)

        if !(func() bool { _, ok := any(graphics).(*SwtDisplayGraphics); return ok }()) {
            return
        }
        var matrix *EclipseTransform = NewEclipseTransform(EclipseDisplay_GetDefault()); _ = matrix
        if tryControl1 := func() (tryControl1 int) {
            defer func() {
            matrix.Dispose()
            }()
            var util *GDUtil = GDUtil_GetInstance(); _ = util
            var scale float32 = float32(zoom); _ = scale
            matrix.SetElements(scale, 0.0, 0.0, scale, float32(util.SceneWindowWidth()) * (1.0 - scale) / 2.0, float32(util.SceneWindowHeight()) * (1.0 - scale) / 2.0)
            (func() *SwtDisplayGraphics { value := any(graphics); if value == nil { var zero *SwtDisplayGraphics; return zero }; return value.(*SwtDisplayGraphics) }()).G.SetTransform(matrix)
            return
        }(); tryControl1 == 1 {
            return
        }
}

type WidthGraphics struct {
    SwtDisplayGraphics
    Scale float32
    Origin int
}


func (this *WidthGraphics) initFields() {
        
        
}
    

    func NewWidthGraphics(graphics *SwtDisplayGraphics, scale float32, origin int) *WidthGraphics {
javaObject := new(WidthGraphics)
 return JavaInit_NewWidthGraphics(javaObject, javaObject, graphics, scale, origin) }
func JavaInit_NewWidthGraphics(this *WidthGraphics, javaSelf any, graphics *SwtDisplayGraphics, scale float32, origin int) *WidthGraphics {
        
            JavaInit_NewSwtDisplayGraphics(&this.SwtDisplayGraphics, javaSelf, graphics.G, graphics.GetImage())
            this.initFields()
            this.Scale = scale
            this.Origin = origin
        return this
    }
    

    func (this *WidthGraphics) DrawImage(image IImage, x int, y int, anchor int) {
image = JavaDesktopDynamic(image)

            var sourceWidth int = image.GetWidth(); _ = sourceWidth
            var height int = image.GetHeight(); _ = height
            var width int = int(math.Floor(float64(float32(sourceWidth) * this.Scale) + 0.5)); _ = width
            if width <= 0 {
                return
            }
            var left int = this.Origin + int(math.Floor(float64(float32((x - this.Origin)) * this.Scale) + 0.5)); _ = left
            var dx int = func() int { if (anchor & Graphics_RIGHT) != 0 { return width }; return func() int { if (anchor & Graphics_HCENTER) != 0 { return width / 2 }; return 0 }() }(); _ = dx
            var dy int = func() int { if (anchor & Graphics_BOTTOM) != 0 { return height }; return func() int { if (anchor & Graphics_VCENTER) != 0 { return height / 2 }; return 0 }() }(); _ = dy
            this.G.DrawImage(func() *EclipseImage { value := any(image.GetImage()); if value == nil { var zero *EclipseImage; return zero }; return value.(*EclipseImage) }(), 0, 0, sourceWidth, height, left - dx, y - dy, width, height)
    }

