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

// Passive GamepadTester row. Only the local input adapter updates controller state. 
type GDGamepadTester struct {
    State *GDInstructionState
    Controls *ArrayList
    SceneWidth int
    SceneHeight int
    Width int
    Height int
    Player int
}

var GDGamepadTester_NONE []*GDGamepadTester 
var GDGamepadTester_CELL int = 100
var GDGamepadTester_MARKER int = 16
var GDGamepadTester_TRAVEL int = 34
var GDGamepadTester_WHITE int = 0xffffff

func (this *GDGamepadTester) initFields() {
    
    this.Controls = NewArrayList()
    
    
    
    
    
}


func NewGDGamepadTester(state *GDInstructionState, player int, specs [][]string, width int, height int, sceneWidth int, sceneHeight int) *GDGamepadTester {
javaObject := new(GDGamepadTester)
 return JavaInit_NewGDGamepadTester(javaObject, javaObject, state, player, specs, width, height, sceneWidth, sceneHeight) }
func JavaInit_NewGDGamepadTester(this *GDGamepadTester, javaSelf any, state *GDInstructionState, player int, specs [][]string, width int, height int, sceneWidth int, sceneHeight int) *GDGamepadTester {
GDGamepadTester_EnsureInitialized()

    
    this.initFields()
        this.State = state
        this.Player = player
        this.Width = width
        this.Height = height
        this.SceneWidth = sceneWidth
        this.SceneHeight = sceneHeight
        for spec := range Java_DesktopRange[[]string](specs) { _ = spec;
            if len(spec) == 5 && !(len(spec[2]) == 0) {
                this.Controls.Add(NewGDGamepadTester_Control(state, spec))
            }
        }
    return this
}


func (this *GDGamepadTester) Connected() bool {
        return !(len(this.State.GamepadType(this.Player)) == 0)
}


func (this *GDGamepadTester) Direction() string {
        if this.State.ButtonHeld(this.Player, "Right") {
            return "Right"
        }
        if this.State.ButtonHeld(this.Player, "Left") {
            return "Left"
        }
        if this.State.ButtonHeld(this.Player, "Down") {
            return "Down"
        }
        if this.State.ButtonHeld(this.Player, "Up") {
            return "Up"
        }
        return "Default"
}


func (this *GDGamepadTester) Offset(right bool, vertical bool) int {
        return int(math.Floor(float64(float32(GDGamepadTester_TRAVEL) * this.State.AxisValue(this.Player, func() string { if right { return "Right" }; return "Left" }(), func() string { if vertical { return "Vertical" }; return "Horizontal" }())) + 0.5))
}


func (this *GDGamepadTester) Draw(graphics IGraphics, control *GDGamepadTester_Control, left int, top int, scale float64, alpha int, direction string) {
graphics = JavaDesktopDynamic(graphics)

        if ("Dpad" == control.Name) && !(direction == control.Frame) {
            return
        }
        var down bool = this.State.ButtonHeld(this.Player, control.Button); _ = down
        var x int = control.X; _ = x
        var y int = control.Y; _ = y
        var w int = GDGamepadTester_CELL; _ = w
        var h int = GDGamepadTester_CELL; _ = h
        if ("Cursor" == control.Frame) {
            var right bool = ("RightStick" == control.Name); _ = right
            w = GDGamepadTester_MARKER
            h = GDGamepadTester_MARKER
            x += (GDGamepadTester_CELL - w) / 2 + this.Offset(right, false)
            y += (GDGamepadTester_CELL - h) / 2 + this.Offset(right, true)
        } else if ("Bar" == control.Frame) {
            if !down {
                return
            }
            x += 14
            y += 90
            w = 72
            h = 6
        }
        var screenX int = left + int(int64(math.Floor(float64(float64(x) * scale) + 0.5))); _ = screenX
        var screenY int = top + int(int64(math.Floor(float64(float64(y) * scale) + 0.5))); _ = screenY
        var screenW int = int(int64(math.Floor(float64(float64(w) * scale) + 0.5))); _ = screenW
        var screenH int = int(int64(math.Floor(float64(float64(h) * scale) + 0.5))); _ = screenH
        if down && !("Bar" == control.Frame) {
            graphics.SetColor(0xfff7bd53)
            graphics.FillRect(screenX, screenY, screenW, screenH)
        }
        if alpha == 255 && screenW == control.Image.GetSource().GetWidth() && screenH == control.Image.GetSource().GetHeight() {
            graphics.DrawImage(control.Image.GetSource(), screenX, screenY, Graphics_LEFT | Graphics_TOP)
        } else {
            control.Image.Draw(graphics, screenX, screenY, 0, screenW, screenH, alpha << 24 | GDGamepadTester_WHITE)
        }
}


func (this *GDGamepadTester) Paint(graphics IGraphics, layer IGDGameLayer, x int, y int) {
graphics = JavaDesktopDynamic(graphics)

layer = JavaDesktopDynamic(layer)

        var alpha int = int(layer.GDGameLayer_().GdObject.GDObject_().Opacity); _ = alpha
        if alpha <= 0 {
            return
        }
        var availableWidth int = graphics.GetClipWidth(); _ = availableWidth
        var availableHeight int = graphics.GetClipHeight(); _ = availableHeight
        var scale float64 = func() float64 { if this.SceneWidth > 0 && this.SceneHeight > 0 && availableWidth > 0 && availableHeight > 0 { return min(1.0, min(float64(availableWidth) / float64(this.SceneWidth), float64(availableHeight) / float64(this.SceneHeight))) }; return 1.0 }(); _ = scale
        var left int = int(int64(math.Floor(float64(float64(x) * scale) + 0.5))); _ = left
        var top int = int(int64(math.Floor(float64(float64(y) * scale) + 0.5))); _ = top
        var oldColor int = graphics.GetColor(); _ = oldColor
        var oldFont IFont = graphics.GetFont(); _ = oldFont
        if tryControl1 := func() (tryControl1 int) {
            defer func() {
            graphics.SetFont(oldFont)
            graphics.SetColor(oldColor)
            }()
            var online bool = this.Connected(); _ = online
            graphics.SetColor(func() int { if online { return 0xff404040 }; return 0xff292929 }())
            graphics.FillRect(left, top, int(int64(math.Floor(float64(float64(this.Width) * scale) + 0.5))), int(int64(math.Floor(float64(float64(this.Height) * scale) + 0.5))))
            var direction string = this.Direction(); _ = direction
            for control := range Java_DesktopRange[*GDGamepadTester_Control](this.Controls) { _ = control;
                this.Draw(graphics, control, left, top, scale, alpha, direction)
            }
            var center int = left + int(int64(math.Floor(float64(65.0 * scale) + 0.5))); _ = center
            graphics.SetColor(func() int { if online { return 0xffe4e4e4 }; return 0xff989898 }())
            graphics.SetFont(Font_GetFont(Font_FACE_SYSTEM, Font_STYLE_BOLD, max(12, int((46.0 * scale)))))
            graphics.DrawString("P" + JavaDesktopString(this.Player), center, top + int((53.0 * scale)), Graphics_HCENTER | Graphics_TOP)
            graphics.SetFont(Font_GetFont(Font_FACE_SYSTEM, Font_STYLE_PLAIN, max(9, int((16.0 * scale)))))
            graphics.DrawString(func() string { if online { return "Connected" }; return "Disconnected" }(), center, top + int((123.0 * scale)), Graphics_HCENTER | Graphics_TOP)
            return
        }(); tryControl1 == 1 {
            return
        }
}

type GDGamepadTester_Control struct {
    Name string
    Frame string
    Button string
    X int
    Y int
    Image *GDWorldImage
}


func (this *GDGamepadTester_Control) initFields() {
        
        
        
        
        
        
}
    

    func NewGDGamepadTester_Control(state *GDInstructionState, spec []string) *GDGamepadTester_Control {
javaObject := new(GDGamepadTester_Control)
 return JavaInit_NewGDGamepadTester_Control(javaObject, javaObject, state, spec) }
func JavaInit_NewGDGamepadTester_Control(this *GDGamepadTester_Control, javaSelf any, state *GDInstructionState, spec []string) *GDGamepadTester_Control {
GDGamepadTester_EnsureInitialized()

        
        this.initFields()
            this.Name = spec[0]
            this.Frame = spec[1]
            this.Image = state.WorldImage(spec[2])[0]
            this.X = int(Java_ParseDouble(spec[3]))
            this.Y = int(Java_ParseDouble(spec[4]))
            if strings.HasSuffix(this.Name, "_Button") {
                this.Button = this.Name[0:len(this.Name) - 7]
            } else if ("LeftTrigger" == this.Name) {
                this.Button = "LT"
            } else if ("RightTrigger" == this.Name) {
                this.Button = "RT"
            } else {
                this.Button = this.Name
            }
        return this
    }


var GDGamepadTester_classInit JavaClassInit
func GDGamepadTester_EnsureInitialized() {
GDGamepadTester_classInit.Ensure(func() {
GDGamepadTester_NONE = make([]*GDGamepadTester, 0)
})
}
func GDGamepadTester_NONE_Access() *[]*GDGamepadTester { GDGamepadTester_EnsureInitialized(); return &GDGamepadTester_NONE }
