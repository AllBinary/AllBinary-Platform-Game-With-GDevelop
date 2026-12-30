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

// Selection and hit areas for a sprite-backed GDevelop title menu. 
type GDTitleMenu struct {
    Horizontal bool
    Keyboard bool
    Names []string
    Disabled []bool
    Bounds []int
    Selected int
    ClickedField string
    LastFrame int64
    Focused bool
    Initialized bool
    InitialVisibility bool
}

var GDTitleMenu_EMPTY *GDTitleMenu 

func (this *GDTitleMenu) initFields() {
    
    
    
    
    
    
    this.ClickedField = ""
    this.LastFrame = int64(-1)
    
    
    
}


func NewGDTitleMenu(horizontal bool, keyboard bool, names []string, bounds []int) *GDTitleMenu {
javaObject := new(GDTitleMenu)
 return JavaInit_NewGDTitleMenu(javaObject, javaObject, horizontal, keyboard, names, bounds) }
func JavaInit_NewGDTitleMenu(this *GDTitleMenu, javaSelf any, horizontal bool, keyboard bool, names []string, bounds []int) *GDTitleMenu {
GDTitleMenu_EnsureInitialized()

    
    this.initFields()
        this.Horizontal = horizontal
        this.Keyboard = keyboard
        this.Names = names
        this.Disabled = make([]bool, len(names))
        this.Bounds = bounds
    return this
}


func (this *GDTitleMenu) Clicked() string {
        return this.ClickedField
}


func (this *GDTitleMenu) Move(step int) {
        for i := int(0); i < len(this.Names); i++ {
            this.Selected = (this.Selected + step + len(this.Names)) % len(this.Names)
            if !this.Disabled[this.Selected] {
                break
            }
        }
}


func (this *GDTitleMenu) Enable(name string, enabled bool) {
        for i := int(0); i < len(this.Names); i++ {
            if (this.Names[i] == name) {
                this.Disabled[i] = !enabled
                if !enabled && this.Selected == i {
                    this.Move(1)
                }
            }
        }
}


func (this *GDTitleMenu) Show(layer IGDGameLayer, visible bool) {
layer = JavaDesktopDynamic(layer)

        if !this.Initialized {
            this.InitialVisibility = visible
            this.Initialized = true
        }
        layer.SetVisible(visible)
        this.ClickedField = ""
        this.Focused = false
        this.Selected = 0
        if len(this.Disabled) > 0 && this.Disabled[0] {
            this.Move(1)
        }
}


func (this *GDTitleMenu) Reset(layer IGDGameLayer) {
layer = JavaDesktopDynamic(layer)

        this.LastFrame = int64(-1)
        for i := int(0); i < len(this.Disabled); i++ {
            this.Disabled[i] = false
        }
        this.Show(layer, this.InitialVisibility)
}


func (this *GDTitleMenu) Input(state *GDInstructionState, layer IGDGameLayer) bool {
layer = JavaDesktopDynamic(layer)

        if !layer.IsVisible() || len(this.Names) == 0 {
            return false
        }
        if this.LastFrame == state.FrameIndex() {
            return !(len(this.ClickedField) == 0)
        }
        this.LastFrame = state.FrameIndex()
        this.ClickedField = ""
        var hit int = state.TitleHit(layer, this.Bounds); _ = hit
        if hit >= 0 && !this.Disabled[hit] {
            this.Selected = hit
            this.Focused = true
            this.ClickedField = this.Names[hit]
        } else if this.Keyboard {
            var next bool = state.JustPressed(func() string { if this.Horizontal { return "Right" }; return "Down" }()) || state.JustPressed(func() string { if this.Horizontal { return "d" }; return "s" }()); _ = next
            var previous bool = state.JustPressed(func() string { if this.Horizontal { return "Left" }; return "Up" }()) || state.JustPressed(func() string { if this.Horizontal { return "a" }; return "w" }()); _ = previous
            if next || previous {
                this.Move(func() int { if next { return 1 }; return -1 }())
                this.Focused = true
            }
            if !this.Disabled[this.Selected] && (state.JustPressed("Return") || state.JustPressed("Space")) {
                this.ClickedField = this.Names[this.Selected]
            }
        }
        return !(len(this.ClickedField) == 0)
}


func (this *GDTitleMenu) Paint(graphics IGraphics, x int, y int) {
graphics = JavaDesktopDynamic(graphics)

        for i := int(0); i < len(this.Names); i++ {
            var index int = 2 + 4 * i; _ = index
            var left int = x + this.Bounds[index]; _ = left
            var top int = y + this.Bounds[index + 1]; _ = top
            var width int = this.Bounds[index + 2]; _ = width
            var height int = this.Bounds[index + 3]; _ = height
            if this.Disabled[i] {
                graphics.SetColor(0x393939)
                for row := int(0); row < height; row += 3 {
                    graphics.FillRect(left, top + row, width, 1)
                }
            } else if this.Focused && i == this.Selected {
                graphics.SetColor(0xffffff)
                graphics.DrawRect(left - 2, top - 2, width + 3, height + 3)
            }
        }
}


var GDTitleMenu_classInit JavaClassInit
func GDTitleMenu_EnsureInitialized() {
GDTitleMenu_classInit.Ensure(func() {
GDTitleMenu_EMPTY = NewGDTitleMenu(false, false, make([]string, 0), make([]int, 0))
})
}
func GDTitleMenu_EMPTY_Access() **GDTitleMenu { GDTitleMenu_EnsureInitialized(); return &GDTitleMenu_EMPTY }
