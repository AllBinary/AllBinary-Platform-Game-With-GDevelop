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

// Render a camera snapshot into the bounds of an existing sprite at its own draw order. 
type GDRenderView struct {
    Layers IAllBinaryGameLayerManager
    Left int
    Top int
    Width int
    Height int
    Excluded string
    ProjectPart string
}

var GDRenderView_EMPTY *GDRenderView 

func (this *GDRenderView) initFields() {
    this.Layers = AllBinaryGameLayerManager_GetNullInstance()
    
    
    
    
    this.Excluded = ""
    this.ProjectPart = ""
}

func NewGDRenderView() *GDRenderView {
javaObject := new(GDRenderView)
 return JavaInit_NewGDRenderView(javaObject, javaObject) }
func JavaInit_NewGDRenderView(this *GDRenderView, javaSelf any) *GDRenderView {
GDRenderView_EnsureInitialized()

    
    this.initFields()
    return this
}


func (this *GDRenderView) ShowProject(part string, width int, height int) {
        this.Width = width
        this.Height = height
        this.ProjectPart = part
}


func (this *GDRenderView) Capture(layers IAllBinaryGameLayerManager, left int, top int, width int, height int, excluded string) {
layers = JavaDesktopDynamic(layers)

        this.Layers = layers
        this.Left = left
        this.Top = top
        this.Width = width
        this.Height = height
        this.Excluded = excluded
}


// throws Exception
func (this *GDRenderView) Paint(graphics IGraphics, x int, y int, width int, height int) bool {
graphics = JavaDesktopDynamic(graphics)

        if len(this.ProjectPart) > 0 {
            var color int = graphics.GetColor(); _ = color
            GDProjectEditor_GetInstance().PaintPart(graphics, this.ProjectPart, x, y, this.Width, this.Height)
            graphics.SetColor(color)
            return true
        }
        if this.Width <= 0 || this.Height <= 0 || width <= 0 || height <= 0 {
            return false
        }
        var clipX int = graphics.GetClipX(); _ = clipX
        var clipY int = graphics.GetClipY(); _ = clipY
        var clipW int = graphics.GetClipWidth(); _ = clipW
        var clipH int = graphics.GetClipHeight(); _ = clipH
        if x >= clipX + clipW || y >= clipY + clipH || x + width <= clipX || y + height <= clipY {
            return true
        }
        var projection IGDCameraProjection = GDCameraProjection_GetInstance(); _ = projection
        var saved int = projection.ClipViewport(graphics, x, y, width, height); _ = saved
        var mapped bool = false; _ = mapped
        if tryControl1, tryResult1 := func() (tryControl1 int, tryResult1 bool) {
            defer func() {
            if mapped {
                projection.Transform(graphics, 1.0)
            }
            projection.RestoreViewport(graphics, saved, clipX, clipY, clipW, clipH)
            }()
            mapped = projection.Viewport(graphics, x, y, float32(width) / float32(this.Width), float32(height) / float32(this.Height))
            if !mapped {
                tryControl1, tryResult1 = 1, false; return
            }
            for i := int(this.Layers.GetSize() - 1); i >= 0; i-- {
                if !(func() bool { _, ok := any(this.Layers.GetLayerAt(i)).(IGDGameLayer); return ok }()) {
                    continue
                }
                var item IGDGameLayer = func() IGDGameLayer { value := any(this.Layers.GetLayerAt(i)); if value == nil { var zero IGDGameLayer; return zero }; return value.(IGDGameLayer) }(); _ = item
                if !item.IsVisible() || item.IsDestroyed() || item.GDGameLayer_().RenderView != (*GDRenderView_EMPTY_Access()) || (this.Excluded == item.GDGameLayer_().GdObject.GDObject_().Name) {
                    continue
                }
                item.PaintView(graphics, this.Left, this.Top, true)
            }
            return
        }(); tryControl1 == 1 {
            return tryResult1
        }
        return true
}


var GDRenderView_classInit JavaClassInit
func GDRenderView_EnsureInitialized() {
GDRenderView_classInit.Ensure(func() {
GDRenderView_EMPTY = NewGDRenderView()
})
}
func GDRenderView_EMPTY_Access() **GDRenderView { GDRenderView_EnsureInitialized(); return &GDRenderView_EMPTY }
