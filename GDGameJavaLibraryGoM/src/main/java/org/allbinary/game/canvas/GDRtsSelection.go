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

// Tracks the drag preview independently of the committed selection. 
type GDRtsSelection struct {
    Selected IHashSet
    Preview IHashSet
    StartX int
    StartY int
    Dragging bool
    Additive bool
    Subtractive bool
}


func (this *GDRtsSelection) initFields() {
    this.Selected = NewHashSet()
    this.Preview = NewHashSet()
    
    
    
    
    
}

func NewGDRtsSelection() *GDRtsSelection {
    this := &GDRtsSelection{}
    this.initFields()
    return this
}


func (this *GDRtsSelection) Reset() {
        this.Selected.Clear()
        this.Preview.Clear()
        this.Dragging = false
}


func (this *GDRtsSelection) Contains(unit *GDGameLayer, pending bool) bool {
        return (func() any { if pending { return this.Preview }; return this.Selected }()).Contains(unit)
}


// throws Exception
func (this *GDRtsSelection) Update(state *GDInstructionState, units *ArrayList, painter *GDGameLayer, x int, y int, button string, add string, subtract string, color int) {
        painter.Control().BeginFrame()
        var pressed bool = state.PointerDown(button); _ = pressed
        if pressed && !this.Dragging {
            this.Dragging = true
            this.StartX = x
            this.StartY = y
            this.Additive = state.Held(add)
            this.Subtractive = state.Held(subtract)
            if !this.Additive && !this.Subtractive {
                this.Selected.Clear()
            }
        }
        if !this.Dragging {
            return
        }
        var left int = min(this.StartX, x); _ = left
        var right int = max(this.StartX, x); _ = right
        var top int = min(this.StartY, y); _ = top
        var bottom int = max(this.StartY, y); _ = bottom
        var box bool = (int32(left) != int32(right)) && (int32(top) != int32(bottom)); _ = box
        if pressed && box {
            painter.Control().Rectangle(left, top, right, bottom, color)
        }
        this.Preview.Clear()
        /* Otherwise - statement - ForEachStmt */
        if !pressed {
            if this.Subtractive {
                this.Selected.RemoveAll(this.Preview)
            } else {
                this.Selected.AddAll(this.Preview)
            }
            this.Preview.Clear()
            this.Dragging = false
        }
}

