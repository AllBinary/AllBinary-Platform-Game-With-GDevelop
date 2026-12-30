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

// One editable square-tile layer, with shared visual and platform state. 
type GDMutableGrid struct {
    Columns int
    Rows int
    Size int
    Stride int
    Ids []int
    Source []int
    Picture []int
    Solid []bool
    Bounds []int
}

var GDMutableGrid_EMPTY *GDMutableGrid = NewGDMutableGrid()

func (this *GDMutableGrid) initFields() {
    
    
    
    
    this.Ids = make([]int, 0)
    this.Source = make([]int, 0)
    this.Picture = make([]int, 0)
    this.Solid = make([]bool, 0)
    this.Bounds = make([]int, 0)
}




// Java overloads of new GDMutableGrid
func NewGDMutableGrid(args ...any) *GDMutableGrid {
    for pass := 0; pass < 2; pass++ {
        if len(args) == 0 {
            return NewGDMutableGrid_1()
        }
        if len(args) == 7 && Java_IsArg[IGDGameLayer](args[0], pass) && Java_IsArg[string](args[1], pass) && Java_IsArg[int](args[2], pass) && Java_IsArg[int](args[3], pass) && Java_IsArg[int](args[4], pass) && Java_IsArg[string](args[5], pass) && Java_IsArg[string](args[6], pass) {
            return NewGDMutableGrid_2(Java_Arg[IGDGameLayer](args[0]), Java_Arg[string](args[1]), Java_Arg[int](args[2]), Java_Arg[int](args[3]), Java_Arg[int](args[4]), Java_Arg[string](args[5]), Java_Arg[string](args[6]))
        }
    }
    panic("No Java overload of new GDMutableGrid for the arguments")
}
func NewGDMutableGrid_1() *GDMutableGrid {
    this := &GDMutableGrid{}
    this.initFields()
    return this
}


func NewGDMutableGrid_2(map_ IGDGameLayer, resource string, columns int, rows int, size int, cells string, collision string) *GDMutableGrid {
    this := &GDMutableGrid{}
    this.initFields()
        this.Columns = columns
        this.Rows = rows
        this.Size = size
        var image IImage = GDWorldImage_Load(resource); _ = image
        this.Stride = image.GetWidth()
        this.Source = make([]int, this.Stride * image.GetHeight())
        image.GetRGB(this.Source, 0, this.Stride, 0, 0, this.Stride, image.GetHeight())
        this.Solid = make([]bool, this.Stride / size * (image.GetHeight() / size))
        /* Otherwise - statement - ForEachStmt */
        this.Picture = make([]int, columns * rows * size * size)
        var tokens []string = strings.Split(cells, ","); _ = tokens
        if len(tokens) != columns * rows {
            panic(errors.New(fmt.Sprint("Bad grid length")))
        }
        this.Ids = make([]int, len(tokens))
        for i := int(0); i < len(this.Ids); i++ {
            this.Ids[i] = Java_ParseInt(tokens[i])
            this.CopyCell(i)
        }
        this.Rebuild(map_)
    return this
}


func (this *GDMutableGrid) CopyCell(at int) {
        var id int = this.Ids[at]; _ = id
        var across int = this.Stride / this.Size; _ = across
        var from int = (id / across * this.Stride + id % across) * this.Size; _ = from
        var width int = this.Columns * this.Size; _ = width
        var to int = (at / this.Columns * width + at % this.Columns) * this.Size; _ = to
        for y := int(0); y < this.Size; y++ {
            if id < 0 {
                Arrays_Fill(this.Picture, to + y * width, to + y * width + this.Size, 0)
            } else {
                copy(this.Picture[to + y * width:to + y * width + this.Size], this.Source[from + y * this.Stride:from + y * this.Stride + this.Size])
            }
        }
}


func (this *GDMutableGrid) Rebuild(map_ IGDGameLayer) {
        map_.GDGameLayer_().WorldImage[0].SetFrame(this.Picture)
        var rectangles []int = make([]int, len(this.Ids) * 4); _ = rectangles
        var used int = 0; _ = used
        for i := int(0); i < len(this.Ids); i++ {
            var id int = this.Ids[i]; _ = id
            if id < 0 || !this.Solid[id] {
                continue
            }
            var x int = i % this.Columns; _ = x
            var y int = i / this.Columns; _ = y
            var left int = x * map_.GDGameLayer_().GdObject.GDObject_().Width / this.Columns; _ = left
            var top int = y * map_.GDGameLayer_().GdObject.GDObject_().Height / this.Rows; _ = top
            rectangles[Java_PostIncrement(&used)] = left
            rectangles[Java_PostIncrement(&used)] = top
            rectangles[Java_PostIncrement(&used)] = (x + 1) * map_.GDGameLayer_().GdObject.GDObject_().Width / this.Columns - left
            rectangles[Java_PostIncrement(&used)] = (y + 1) * map_.GDGameLayer_().GdObject.GDObject_().Height / this.Rows - top
        }
        this.Bounds = Arrays_CopyOf(rectangles, used)
        map_.GDGameLayer_().TileSurfaces = Arrays_CopyOf(this.Bounds, len(this.Bounds))
        for r := int(0); r < used; r += 4 {
            map_.GDGameLayer_().TileSurfaces[r + 2] += map_.GDGameLayer_().TileSurfaces[r]
            map_.GDGameLayer_().TileSurfaces[r + 3] += map_.GDGameLayer_().TileSurfaces[r + 1]
        }
}


func (this *GDMutableGrid) At(map_ IGDGameLayer, cursor IGDGameLayer) int {
        var x int = cursor.GDGameLayer_().GdObject.CenterX() - map_.GDGameLayer_().GdObject.X(); _ = x
        var y int = cursor.GDGameLayer_().GdObject.CenterY() - map_.GDGameLayer_().GdObject.Y(); _ = y
        if x < 0 || y < 0 || x >= map_.GDGameLayer_().GdObject.GDObject_().Width || y >= map_.GDGameLayer_().GdObject.GDObject_().Height {
            return -1
        }
        return (y * this.Rows / map_.GDGameLayer_().GdObject.GDObject_().Height) * this.Columns + x * this.Columns / map_.GDGameLayer_().GdObject.GDObject_().Width
}


func (this *GDMutableGrid) Id(cell int) int {
        return func() int { if cell < 0 || cell >= len(this.Ids) { return -1 }; return this.Ids[cell] }()
}


func (this *GDMutableGrid) Set(map_ IGDGameLayer, cell int, value int) {
        if cell < 0 || cell >= len(this.Ids) || value < -1 || value >= len(this.Solid) || this.Ids[cell] == value {
            return
        }
        this.Ids[cell] = value
        this.CopyCell(cell)
        this.Rebuild(map_)
}


// throws Exception
func (this *GDMutableGrid) Snap(map_ IGDGameLayer, cursor IGDGameLayer, cell int) {
        if cell < 0 {
            return
        }
        var x int = map_.GDGameLayer_().GdObject.X() + (2 * (cell % this.Columns) + 1) * map_.GDGameLayer_().GdObject.GDObject_().Width / (2 * this.Columns); _ = x
        var y int = map_.GDGameLayer_().GdObject.Y() + (2 * (cell / this.Columns) + 1) * map_.GDGameLayer_().GdObject.GDObject_().Height / (2 * this.Rows); _ = y
        cursor.SetPosition(x - cursor.GDGameLayer_().GdObject.GDObject_().Width / 2, y - cursor.GDGameLayer_().GdObject.GDObject_().Height / 2, cursor.GetZP())
        cursor.UpdateGDObject(0)
}

