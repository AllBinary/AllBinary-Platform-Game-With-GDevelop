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

// Grid and map buttons use the authored tile order, including snake layouts. 
type GDLevelSelector struct {
    Positions []int
    Total int
    Slots int
    Atlas []IImage
    ShowStars bool
    Stars []any
    Unlocked int
    Chosen int
    Page int
}

var GDLevelSelector_NONE *GDLevelSelector 

func (this *GDLevelSelector) initFields() {
    
    
    
    
    
    this.Stars = make([]any, 0)
    
    
    
}




// Java overloads of new GDLevelSelector
func NewGDLevelSelector(args ...any) *GDLevelSelector {
javaObject := new(GDLevelSelector)
 return JavaInit_NewGDLevelSelector(javaObject, javaObject, args...) }
func JavaInit_NewGDLevelSelector(this *GDLevelSelector, javaSelf any, args ...any) *GDLevelSelector {
GDLevelSelector_EnsureInitialized()

    for pass := 0; pass < 2; pass++ {
        if len(args) == 0 {
            return JavaInit_NewGDLevelSelector_1(this, javaSelf)
        }
        if len(args) == 5 && Java_IsArg[string](args[0], pass) && Java_IsArg[int](args[1], pass) && Java_IsArg[int](args[2], pass) && Java_IsArg[bool](args[3], pass) && Java_IsArg[[]int](args[4], pass) {
            return JavaInit_NewGDLevelSelector_2(this, javaSelf, Java_Arg[string](args[0]), Java_Arg[int](args[1]), Java_Arg[int](args[2]), Java_Arg[bool](args[3]), Java_Arg[[]int](args[4]))
        }
    }
    panic("No Java overload of new GDLevelSelector for the arguments")
}
func NewGDLevelSelector_1() *GDLevelSelector {
javaObject := new(GDLevelSelector)
 return JavaInit_NewGDLevelSelector_1(javaObject, javaObject) }
func JavaInit_NewGDLevelSelector_1(this *GDLevelSelector, javaSelf any) *GDLevelSelector {
GDLevelSelector_EnsureInitialized()

    
    this.initFields()
        this.Positions = make([]int, 0)
        this.Total = 0
        this.Slots = 0
        this.Atlas = make([]IImage, 0)
        this.ShowStars = false
    return this
}


func NewGDLevelSelector_2(resource string, count int, available int, showStars bool, positions []int) *GDLevelSelector {
javaObject := new(GDLevelSelector)
 return JavaInit_NewGDLevelSelector_2(javaObject, javaObject, resource, count, available, showStars, positions) }
func JavaInit_NewGDLevelSelector_2(this *GDLevelSelector, javaSelf any, resource string, count int, available int, showStars bool, positions []int) *GDLevelSelector {
GDLevelSelector_EnsureInitialized()

    
    this.initFields()
        this.Positions = positions
        this.Total = count
        this.Unlocked = available
        this.Slots = len(positions) / 2 - 3
        this.ShowStars = showStars
        this.Atlas = []IImage{GDWorldImage_Load(resource)}
    return this
}


func (this *GDLevelSelector) SetStars(values []any) {
        this.Stars = values
}


func (this *GDLevelSelector) GoToLevel(level int) {
        if this.Slots > 0 {
            this.Page = max(0, min(level, this.Total) - 1) / this.Slots
        }
}


func (this *GDLevelSelector) Click(x int, y int) {
        for i := int(0); i < this.Slots + 2; i++ {
            var dx int = x - this.Positions[i * 2]; _ = dx
            var dy int = y - this.Positions[i * 2 + 1]; _ = dy
            var size int = func() int { if i < this.Slots { return 96 }; return 64 }(); _ = size
            if dx < 0 || dy < 0 || dx >= size || dy >= size {
                continue
            }
            if i == this.Slots {
                this.Page = max(0, this.Page - 1)
            } else if i > this.Slots {
                if (this.Page + 1) * this.Slots < this.Total {
                    this.Page++
                }
            } else {
                var level int = this.Page * this.Slots + i + 1; _ = level
                if level <= this.Unlocked && level <= this.Total {
                    this.Chosen = level
                }
            }
            return
        }
}


func (this *GDLevelSelector) Region(graphics IGraphics, index int, width int, height int, x int, y int) {
graphics = JavaDesktopDynamic(graphics)

        graphics.DrawRegion(this.Atlas[0], index % 10 * 96, index / 10 * 96, width, height, 0, x, y, Graphics_TOP | Graphics_LEFT)
}


func (this *GDLevelSelector) Paint(graphics IGraphics, x int, y int) {
graphics = JavaDesktopDynamic(graphics)

        for i := int(0); i < this.Slots; i++ {
            var level int = this.Page * this.Slots + i + 1; _ = level
            if level > this.Total {
                break
            }
            var left int = x + this.Positions[2 * i]; _ = left
            var top int = y + this.Positions[2 * i + 1]; _ = top
            this.Region(graphics, func() int { if level <= this.Unlocked { return level }; return 0 }(), 96, 96, left, top)
            if this.ShowStars {
                var score int = func() int { if level <= len(this.Stars) && Java_IsNumber(this.Stars[level - 1]) { return Java_NumberIntValue((func() any { value := any(this.Stars[level - 1]); if value == nil { var zero any; return zero }; return value.(any) }())) }; return 0 }(); _ = score
                this.Region(graphics, this.Total + 1 + max(0, min(3, score)), 91, 35, left + 2, top + 98)
            }
        }
        if this.Total > this.Slots {
            this.Region(graphics, this.Total + 7 + this.Page, 96, 40, x + this.Positions[len(this.Positions) - 2], y + this.Positions[len(this.Positions) - 1])
            for i := int(0); i < 2; i++ {
                var offset int = 2 * (this.Slots + i); _ = offset
                this.Region(graphics, this.Total + 5 + i, 64, 64, x + this.Positions[offset], y + this.Positions[offset + 1])
            }
        }
}


var GDLevelSelector_classInit JavaClassInit
func GDLevelSelector_EnsureInitialized() {
GDLevelSelector_classInit.Ensure(func() {
GDLevelSelector_NONE = NewGDLevelSelector()
})
}
func GDLevelSelector_NONE_Access() **GDLevelSelector { GDLevelSelector_EnsureInitialized(); return &GDLevelSelector_NONE }
