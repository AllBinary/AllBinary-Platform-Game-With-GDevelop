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

// Score and retry controls for the GameOverDialog extension. 
type GDGameOverDialog struct {
    Header string
    HighScore string
    Retry string
    Maximum int
    Bounds []int
    Ready bool
    ScoreLabel string
    Challenge string
}

var GDGameOverDialog_EMPTY *GDGameOverDialog 

func (this *GDGameOverDialog) initFields() {
    
    
    
    
    
    
    this.ScoreLabel = ""
    this.Challenge = ""
}


func NewGDGameOverDialog(header string, highScore string, retry string, maximum int, bounds []int) *GDGameOverDialog {
javaObject := new(GDGameOverDialog)
 return JavaInit_NewGDGameOverDialog(javaObject, javaObject, header, highScore, retry, maximum, bounds) }
func JavaInit_NewGDGameOverDialog(this *GDGameOverDialog, javaSelf any, header string, highScore string, retry string, maximum int, bounds []int) *GDGameOverDialog {
GDGameOverDialog_EnsureInitialized()

    
    this.initFields()
        this.Header = header
        this.HighScore = highScore
        this.Retry = retry
        this.Maximum = maximum
        this.Bounds = bounds
    return this
}


func (this *GDGameOverDialog) Reset() {
        this.Ready = false
}


func (this *GDGameOverDialog) SetScore(score int) {
        this.ScoreLabel = "You got " + JavaDesktopString(score) + " points!"
        this.Challenge = func() string { if score < this.Maximum { return "Can you get " + JavaDesktopString(this.Maximum) + " points?" }; return this.HighScore }()
        this.Ready = true
}


func (this *GDGameOverDialog) RetryClicked(state *GDInstructionState, layer IGDGameLayer) bool {
layer = JavaDesktopDynamic(layer)

        return this.Ready && layer.IsVisible() && state.TitleHit(layer, this.Bounds) == 0
}


func (this *GDGameOverDialog) Paint(graphics IGraphics, x int, y int, width int, height int) {
graphics = JavaDesktopDynamic(graphics)

        if !this.Ready || width <= 0 || height <= 0 || this.Bounds[0] <= 0 || this.Bounds[1] <= 0 {
            return
        }
        var font IFont = graphics.GetFont(); _ = font
        var color int = graphics.GetColor(); _ = color
        if tryControl1 := func() (tryControl1 int) {
            defer func() {
            graphics.SetFont(font)
            graphics.SetColor(color)
            }()
            var center int = x + width / 2; _ = center
            GDSettingsDialog_Box(graphics, x, y, width, height, 0x20213b)
            graphics.SetFont(Font_GetFont(Font_FACE_SYSTEM, Font_STYLE_BOLD, max(12, height / 11)))
            GDSettingsDialog_Center(graphics, this.Header, center, y + height / 4)
            graphics.SetFont(Font_GetFont(Font_FACE_SYSTEM, Font_STYLE_PLAIN, max(10, height / 16)))
            GDSettingsDialog_Center(graphics, this.ScoreLabel, center, y + height * 2 / 5)
            GDSettingsDialog_Center(graphics, this.Challenge, center, y + height * 3 / 5)
            var left int = x + this.Bounds[2] * width / this.Bounds[0]; _ = left
            var top int = y + this.Bounds[3] * height / this.Bounds[1]; _ = top
            var w int = this.Bounds[4] * width / this.Bounds[0]; _ = w
            var h int = this.Bounds[5] * height / this.Bounds[1]; _ = h
            GDSettingsDialog_Box(graphics, left, top, w, h, 0x783ac2)
            GDSettingsDialog_Center(graphics, this.Retry, left + w / 2, top + h / 2)
            return
        }(); tryControl1 == 1 {
            return
        }
}


var GDGameOverDialog_classInit JavaClassInit
func GDGameOverDialog_EnsureInitialized() {
GDGameOverDialog_classInit.Ensure(func() {
GDGameOverDialog_EMPTY = NewGDGameOverDialog("", "", "", 0, make([]int, 0))
})
}
func GDGameOverDialog_EMPTY_Access() **GDGameOverDialog { GDGameOverDialog_EnsureInitialized(); return &GDGameOverDialog_EMPTY }
