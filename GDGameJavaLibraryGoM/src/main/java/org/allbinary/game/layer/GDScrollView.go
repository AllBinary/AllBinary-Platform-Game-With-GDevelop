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

// A vertical ScrollableText surface with a fixed track and a draggable thumb. 
type GDScrollView struct {
    Width int
    Height int
    Track int
    Thumb int
    Stride int
    Limit int
    Pixels []int
    View []int
    Pointer int
    Start int
    Initial int
    ThumbDrag bool
    Page bool
    Offset int
}

var GDScrollView_EMPTY *GDScrollView 

func (this *GDScrollView) initFields() {
    
    
    
    
    
    
    this.Pixels = make([]int, 0)
    this.View = make([]int, 0)
    this.Pointer = -1
    
    
    
    
    
}




// Java overloads of new GDScrollView
func NewGDScrollView(args ...any) *GDScrollView {
javaObject := new(GDScrollView)
 return JavaInit_NewGDScrollView(javaObject, javaObject, args...) }
func JavaInit_NewGDScrollView(this *GDScrollView, javaSelf any, args ...any) *GDScrollView {
GDScrollView_EnsureInitialized()

    for pass := 0; pass < 2; pass++ {
        if len(args) == 0 {
            return JavaInit_NewGDScrollView_1(this, javaSelf)
        }
        if len(args) == 5 && Java_IsArg[string](args[0], pass) && Java_IsArg[int](args[1], pass) && Java_IsArg[int](args[2], pass) && Java_IsArg[int](args[3], pass) && Java_IsArg[int](args[4], pass) {
            return JavaInit_NewGDScrollView_2(this, javaSelf, Java_Arg[string](args[0]), Java_Arg[int](args[1]), Java_Arg[int](args[2]), Java_Arg[int](args[3]), Java_Arg[int](args[4]))
        }
    }
    panic("No Java overload of new GDScrollView for the arguments")
}
func NewGDScrollView_1() *GDScrollView {
javaObject := new(GDScrollView)
 return JavaInit_NewGDScrollView_1(javaObject, javaObject) }
func JavaInit_NewGDScrollView_1(this *GDScrollView, javaSelf any) *GDScrollView {
GDScrollView_EnsureInitialized()

    
    this.initFields()
    return this
}


func NewGDScrollView_2(asset string, width int, height int, track int, thumb int) *GDScrollView {
javaObject := new(GDScrollView)
 return JavaInit_NewGDScrollView_2(javaObject, javaObject, asset, width, height, track, thumb) }
func JavaInit_NewGDScrollView_2(this *GDScrollView, javaSelf any, asset string, width int, height int, track int, thumb int) *GDScrollView {
GDScrollView_EnsureInitialized()

    
    this.initFields()
        var atlas IImage = GDWorldImage_Load(asset); _ = atlas
        this.Width = width
        this.Height = height
        this.Track = track
        this.Thumb = thumb
        this.Stride = atlas.GetWidth()
        this.Limit = atlas.GetHeight() - height
        if this.Limit < 0 || this.Stride < width + track || thumb > height {
            panic(errors.New(JavaDesktopString(asset)))
        }
        this.Pixels = make([]int, this.Stride * atlas.GetHeight())
        this.View = make([]int, width * height)
        atlas.GetRGB(this.Pixels, 0, this.Stride, 0, 0, this.Stride, atlas.GetHeight())
    return this
}


func (this *GDScrollView) Position() int {
        return this.Offset
}


func (this *GDScrollView) Range() int {
        return this.Limit
}


func (this *GDScrollView) ThumbY(position int) int {
        return func() int { if this.Limit == 0 { return 0 }; return int(math.Floor(float64(float32(position) * float32((this.Height - this.Thumb)) / float32(this.Limit)) + 0.5)) }()
}


func (this *GDScrollView) Drag(id int, x int, y int, currentY int, released bool) {
        if this.Limit == 0 || x < 0 || y < 0 || x >= this.Width || y >= this.Height {
            return
        }
        if this.Pointer == -1 {
            this.Pointer = id
            this.Initial = this.Offset
            this.Start = y
            this.ThumbDrag = this.Track > 0 && x >= this.Width - this.Track
            var top int = this.ThumbY(this.Offset); _ = top
            this.Page = this.ThumbDrag && (y < top || y >= top + this.Thumb)
        }
        if this.Pointer != id {
            return
        }
        if this.Page {
            if released {
                this.Offset = func() int { if currentY < this.ThumbY(this.Initial) { return 0 }; return this.Limit }()
            }
        } else {
            var delta int = currentY - this.Start; _ = delta
            var change int = func() int { if this.ThumbDrag { return int(math.Floor(float64(float32(delta) * float32(this.Limit) / float32(max(1, this.Height - this.Thumb))) + 0.5)) }; return -delta }(); _ = change
            this.Offset = max(0, min(this.Limit, this.Initial + change))
        }
        if released {
            this.Pointer = -1
        }
}


func (this *GDScrollView) End() {
        this.Pointer = -1
}


func (this *GDScrollView) Paint(graphics IGraphics, x int, y int) {
graphics = JavaDesktopDynamic(graphics)

        var position int = this.Offset; _ = position
        var top int = this.ThumbY(position); _ = top
        var textWidth int = this.Width - this.Track; _ = textWidth
        for row := int(0); row < this.Height; row++ {
            var dest int = row * this.Width; _ = dest
            copy(this.View[dest:dest + textWidth], this.Pixels[(position + row) * this.Stride:(position + row) * this.Stride + textWidth])
            if this.Track == 0 {
                continue
            }
            copy(this.View[dest + textWidth:dest + textWidth + this.Track], this.Pixels[row * this.Stride + textWidth:row * this.Stride + textWidth + this.Track])
            if row >= top && row < top + this.Thumb {
                var start int = (row - top) * this.Stride + this.Width; _ = start
                for col := int(0); col < this.Track; col++ {
                    var color int = this.Pixels[start + col]; _ = color
                    if (int(uint32(color) >> (24))) > 127 {
                        this.View[dest + textWidth + col] = color
                    }
                }
            }
        }
        graphics.DrawRGB(this.View, 0, this.Width, x, y, this.Width, this.Height, true)
}


var GDScrollView_classInit JavaClassInit
func GDScrollView_EnsureInitialized() {
GDScrollView_classInit.Ensure(func() {
GDScrollView_EMPTY = NewGDScrollView()
})
}
func GDScrollView_EMPTY_Access() **GDScrollView { GDScrollView_EnsureInitialized(); return &GDScrollView_EMPTY }
