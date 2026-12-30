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

// Local queued dialogue and choices. The event sheet owns the results of each choice. 
type GDDialogueBox struct {
    Lines *ArrayList
    Ids *ArrayList
    Labels *ArrayList
    Starts *ArrayList
    Ends *ArrayList
    InitialSpeed float64
    OpenOnAdd bool
    Anywhere bool
    InitialPause bool
    Escape bool
    InitialPortrait bool
    CloseAtEnd bool
    Controls bool
    WidthMode string
    Spacing int
    Style []int
    Bounds []int
    Current int
    Focused int
    Speed float64
    Revealed float64
    PriorScale float64
    OpenField bool
    Pause bool
    PortraitField bool
    PendingClose bool
    LayoutDirty bool
    PickedField string
    InputFrame int64
    OpenedFrame int64
    PickedFrame int64
    AdvancedFrame int64
    TypedFrame int64
    FinishedFrame int64
}

var GDDialogueBox_EMPTY *GDDialogueBox 
var GDDialogueBox_WIDTH int = 0
var GDDialogueBox_HEIGHT int = 1
var GDDialogueBox_BODY_LEFT int = 2
var GDDialogueBox_BODY_TOP int = 3
var GDDialogueBox_BODY_WIDTH int = 4
var GDDialogueBox_FULL_LEFT int = 5
var GDDialogueBox_BUTTON_WIDTH int = 6
var GDDialogueBox_BUTTON_HEIGHT int = 7
var GDDialogueBox_SIDE_MARGIN int = 8
var GDDialogueBox_MINIMUM_WIDTH int = 9
var GDDialogueBox_GAP int = 10

func (this *GDDialogueBox) initFields() {
    this.Lines = NewArrayList()
    this.Ids = NewArrayList()
    this.Labels = NewArrayList()
    this.Starts = NewArrayList()
    this.Ends = NewArrayList()
    
    
    
    
    
    
    
    
    
    
    
    this.Bounds = make([]int, 0)
    
    
    
    
    this.PriorScale = 1.0
    
    
    
    
    
    this.PickedField = ""
    this.InputFrame = int64(-1)
    this.OpenedFrame = int64(-1)
    this.PickedFrame = int64(-1)
    this.AdvancedFrame = int64(-1)
    this.TypedFrame = int64(-1)
    this.FinishedFrame = int64(-1)
}


func NewGDDialogueBox(speed float64, openOnAdd bool, anywhere bool, pause bool, escape bool, portrait bool, closeAtEnd bool, controls bool, widthMode string, spacing int, style []int) *GDDialogueBox {
javaObject := new(GDDialogueBox)
 return JavaInit_NewGDDialogueBox(javaObject, javaObject, speed, openOnAdd, anywhere, pause, escape, portrait, closeAtEnd, controls, widthMode, spacing, style) }
func JavaInit_NewGDDialogueBox(this *GDDialogueBox, javaSelf any, speed float64, openOnAdd bool, anywhere bool, pause bool, escape bool, portrait bool, closeAtEnd bool, controls bool, widthMode string, spacing int, style []int) *GDDialogueBox {
GDDialogueBox_EnsureInitialized()

    
    this.initFields()
        this.InitialSpeed = speed
        this.OpenOnAdd = openOnAdd
        this.Anywhere = anywhere
        this.InitialPause = pause
        this.Escape = escape
        this.InitialPortrait = portrait
        this.CloseAtEnd = closeAtEnd
        this.Controls = controls
        this.WidthMode = widthMode
        this.Spacing = spacing
        this.Style = style
        this.Reset()
    return this
}


func (this *GDDialogueBox) Reset() {
        this.Clear()
        this.OpenField = false
        this.Pause = this.InitialPause
        this.PortraitField = this.InitialPortrait
        this.Speed = this.InitialSpeed
        this.InputFrame = int64(-1)
        this.OpenedFrame = int64(-1)
        this.PickedFrame = int64(-1)
        this.FinishedFrame = int64(-1)
        this.AdvancedFrame = int64(-1)
        this.TypedFrame = int64(-1)
        this.PickedField = ""
}


func (this *GDDialogueBox) Clear() {
        this.Lines.Clear()
        this.Ids.Clear()
        this.Labels.Clear()
        this.Current = 0
        this.Focused = 0
        this.Revealed = 0.0
        this.LayoutDirty = true
        this.Bounds = make([]int, 0)
}


func (this *GDDialogueBox) SetPause(state *GDInstructionState, pause bool) {
        if this.OpenField && this.Pause != pause {
            if pause {
                this.PriorScale = state.TimeScale
                state.TimeScale = 0.0
            } else {
                state.TimeScale = this.PriorScale
            }
        }
        this.Pause = pause
}


func (this *GDDialogueBox) SetPortrait(portrait bool) {
        this.PortraitField = portrait
        this.LayoutDirty = true
}


func (this *GDDialogueBox) SetSpeed(speed float64) {
        this.Speed = speed
        if speed <= 0.0 {
            this.Skip()
        }
}


func (this *GDDialogueBox) Open(state *GDInstructionState) {
        if !this.OpenField && this.Pause {
            this.PriorScale = state.TimeScale
            state.TimeScale = 0.0
        }
        this.OpenField = true
        this.OpenedFrame = state.FrameIndex()
        this.InputFrame = this.OpenedFrame
        this.PendingClose = false
        this.Current = 0
        this.LoadLine()
}


func (this *GDDialogueBox) Close(state *GDInstructionState) {
        if this.OpenField && this.Pause {
            state.TimeScale = this.PriorScale
        }
        this.OpenField = false
        this.PendingClose = false
}


func (this *GDDialogueBox) AddLine(state *GDInstructionState, speaker string, body string, portrait string, replace bool) {
        if replace {
            this.Clear()
        }
        this.Lines.Add(NewGDDialogueBox_Line(speaker, body, portrait))
        this.PendingClose = false
        if !this.OpenField && (this.OpenOnAdd || replace) {
            this.Open(state)
        } else if this.Lines.Size() == 1 {
            this.LoadLine()
        }
}


func (this *GDDialogueBox) AddChoice(id string, label string) {
        this.Ids.Add(id)
        this.Labels.Add(label)
        this.LayoutDirty = true
}


func (this *GDDialogueBox) LoadLine() {
        this.Focused = 0
        this.Revealed = 0.0
        this.LayoutDirty = true
        if this.Speed <= 0.0 {
            this.Skip()
        }
}


func (this *GDDialogueBox) Skip() {
        if this.Current < this.Lines.Size() {
            this.Revealed = float64(len(Java_CollectionValue[*GDDialogueBox_Line](this.Lines.Get(this.Current)).Body))
        }
}


func (this *GDDialogueBox) Typing() bool {
        return this.OpenField && this.Current < this.Lines.Size() && this.Revealed < float64(len(Java_CollectionValue[*GDDialogueBox_Line](this.Lines.Get(this.Current)).Body))
}


func (this *GDDialogueBox) Waiting() bool {
        return this.OpenField && !this.Typing() && this.Current + 1 == this.Lines.Size() && !this.Ids.IsEmpty()
}


func (this *GDDialogueBox) IsOpen() bool {
        return this.OpenField
}


func (this *GDDialogueBox) Finished(frame int64) bool {
        return this.FinishedFrame == frame
}


func (this *GDDialogueBox) Advanced(frame int64) bool {
        return this.AdvancedFrame == frame
}


func (this *GDDialogueBox) Typed(frame int64) bool {
        return this.TypedFrame == frame
}


func (this *GDDialogueBox) Chose(frame int64) bool {
        return this.PickedFrame == frame
}


func (this *GDDialogueBox) Picked(frame int64) string {
        return func() string { if this.Chose(frame) { return this.PickedField }; return "" }()
}


func (this *GDDialogueBox) FocusedChoice() string {
        return func() string { if this.Waiting() { return Java_CollectionValue[string](this.Ids.Get(this.Focused)) }; return "" }()
}


func (this *GDDialogueBox) Speaker() string {
        return func() string { if this.Lines.IsEmpty() { return "" }; return Java_CollectionValue[*GDDialogueBox_Line](this.Lines.Get(this.Current)).Speaker }()
}


func (this *GDDialogueBox) Portrait() string {
        return func() string { if this.Lines.IsEmpty() { return "" }; return Java_CollectionValue[*GDDialogueBox_Line](this.Lines.Get(this.Current)).Portrait }()
}


func (this *GDDialogueBox) LineIndex() int {
        return this.Current
}


func (this *GDDialogueBox) LineCount() int {
        return this.Lines.Size()
}


func (this *GDDialogueBox) Advance(state *GDInstructionState) {
        if !this.OpenField || this.Lines.IsEmpty() {
            return
        }
        if this.Typing() {
            this.Skip()
        } else if this.Waiting() {
            this.PickedField = Java_CollectionValue[string](this.Ids.Get(this.Focused))
            this.PickedFrame = state.FrameIndex()
            this.Clear()
            this.PendingClose = this.CloseAtEnd
        } else if this.Current + 1 < this.Lines.Size() {
            this.Current++
            this.AdvancedFrame = state.FrameIndex()
            this.LoadLine()
        } else {
            this.FinishedFrame = state.FrameIndex()
            this.Clear()
            if this.CloseAtEnd {
                this.Close(state)
            }
        }
}


func (this *GDDialogueBox) Input(state *GDInstructionState, layer IGDGameLayer) {
layer = JavaDesktopDynamic(layer)

        var frame int64 = state.FrameIndex(); _ = frame
        if !this.OpenField || this.InputFrame == frame {
            return
        }
        this.InputFrame = frame
        if this.PendingClose {
            this.Close(state)
            return
        }
        if this.Typing() {
            var before int = int(this.Revealed); _ = before
            this.Revealed = min(float64(len(Java_CollectionValue[*GDDialogueBox_Line](this.Lines.Get(this.Current)).Body)), this.Revealed + this.Speed * state.DialogueDelta)
            if int(this.Revealed) > before {
                this.TypedFrame = frame
            }
        }
        if !this.Controls || !layer.IsVisible() || !state.LayerVisible(layer.GDGameLayer_().GdObject.GDObject_().GdLayerName) || frame - this.OpenedFrame < 2 {
            return
        }
        if this.Escape && state.JustPressed("Escape") {
            this.Close(state)
            return
        }
        if this.Waiting() {
            if len(this.Bounds) != 2 + 4 * this.Ids.Size() {
                this.ChoiceBounds(layer.GetYP(), make([]int, 0))
            }
            var hit int = state.TitleHit(layer, this.Bounds); _ = hit
            if hit >= 0 {
                this.Focused = hit
                this.Advance(state)
                return
            }
            if state.JustPressed("Up") || state.JustPressed("w") {
                this.Focused = (this.Focused + this.Ids.Size() - 1) % this.Ids.Size()
            } else if state.JustPressed("Down") || state.JustPressed("s") {
                this.Focused = (this.Focused + 1) % this.Ids.Size()
            }
        } else if func() bool { if this.Anywhere { return state.HasDialogueClick() }; return state.Clicked(layer) }() {
            this.Advance(state)
            return
        }
        if state.JustPressed("Space") || state.JustPressed("Return") {
            this.Advance(state)
        }
}


func (this *GDDialogueBox) ChoiceBounds(originY int, measured []int) {
        var width int = this.Style[GDDialogueBox_WIDTH]; _ = width
        var height int = this.Style[GDDialogueBox_HEIGHT]; _ = height
        var margin int = this.Style[GDDialogueBox_SIDE_MARGIN]; _ = margin
        var h int = this.Style[GDDialogueBox_BUTTON_HEIGHT]; _ = h
        var stack int = this.Ids.Size() * (h + this.Spacing) - this.Spacing; _ = stack
        var gap int = this.Style[GDDialogueBox_GAP]; _ = gap
        var top int = func() int { if originY >= stack + gap + 8 { return -stack - gap }; return height + gap }(); _ = top
        var shape []int = make([]int, 2 + 4 * this.Ids.Size()); _ = shape
        shape[0] = width
        shape[1] = height
        var widest int = 0; _ = widest
        for label := range Java_DesktopRange[int](measured) { _ = label;
            widest = max(widest, label)
        }
        for i := int(0); i < this.Ids.Size(); i++ {
            var w int = this.Style[GDDialogueBox_BUTTON_WIDTH]; _ = w
            if i < len(measured) && strings.HasPrefix(this.WidthMode, "Fit to") {
                var text int = func() int { if (this.WidthMode == "Fit to each label") { return measured[i] }; return widest }(); _ = text
                w = min(width - 2 * margin, max(this.Style[GDDialogueBox_MINIMUM_WIDTH], text + h))
            }
            var start int = 2 + i * 4; _ = start
            shape[start] = width - margin - w
            shape[start + 1] = top + i * (h + this.Spacing)
            shape[start + 2] = w
            shape[start + 3] = h
        }
        this.Bounds = shape
}


func (this *GDDialogueBox) LayoutBodyText(text string, font IFont, width int) {
font = JavaDesktopDynamic(font)

        this.Starts.Clear()
        this.Ends.Clear()
        var first int = 0; _ = first
        for first < len(text) {
            var end int = first; _ = end
            var space int = -1; _ = space
            for end < len(text) && rune(text[end]) != '\n' {
                if end > first && font.StringWidth(text[first:end + 1]) > width {
                    break
                }
                if rune(text[end]) == ' ' {
                    space = end
                }
                end++
            }
            if end < len(text) && rune(text[end]) != '\n' && space > first {
                end = space
            }
            this.Starts.Add(first)
            this.Ends.Add(end)
            first = end
            for first < len(text) && rune(text[first]) == ' ' {
                first++
            }
            if first < len(text) && rune(text[first]) == '\n' {
                first++
            }
        }
}


func (this *GDDialogueBox) Paint(graphics IGraphics, x int, y int, width int, height int) {
graphics = JavaDesktopDynamic(graphics)

        if !this.OpenField || this.Lines.IsEmpty() || width <= 0 || height <= 0 {
            return
        }
        var line *GDDialogueBox_Line = func() *GDDialogueBox_Line { value := any(this.Lines.Get(this.Current)); if value == nil { var zero *GDDialogueBox_Line; return zero }; return value.(*GDDialogueBox_Line) }(); _ = line
        var previous IFont = graphics.GetFont(); _ = previous
        var color int = graphics.GetColor(); _ = color
        var sx float64 = float64(width) / float64(this.Style[GDDialogueBox_WIDTH]); _ = sx
        var sy float64 = float64(height) / float64(this.Style[GDDialogueBox_HEIGHT]); _ = sy
        var hasPortrait bool = this.PortraitField && !(len(line.Portrait) == 0) && this.Style[GDDialogueBox_FULL_LEFT] < this.Style[GDDialogueBox_BODY_LEFT]; _ = hasPortrait
        var left int = func() int { if hasPortrait { return this.Style[GDDialogueBox_BODY_LEFT] }; return this.Style[GDDialogueBox_FULL_LEFT] }(); _ = left
        var textWidth int = max(1, int((float64((this.Style[GDDialogueBox_BODY_WIDTH] + this.Style[GDDialogueBox_BODY_LEFT] - left)) * sx))); _ = textWidth
        var top int = y + int((float64(float64(this.Style[GDDialogueBox_BODY_TOP])) * sy)); _ = top
        var accent int = func() int { if this.Style[GDDialogueBox_WIDTH] > 800 { return 0x296451 }; return 0x246181 }(); _ = accent
        if tryControl1 := func() (tryControl1 int) {
            defer func() {
            graphics.SetFont(previous)
            graphics.SetColor(color)
            }()
            var normal IFont = Font_GetFont(Font_FACE_SYSTEM, Font_STYLE_PLAIN, max(10, height / 11)); _ = normal
            var bold IFont = Font_GetFont(Font_FACE_SYSTEM, Font_STYLE_BOLD, max(10, height / 11)); _ = bold
            if this.LayoutDirty {
                this.LayoutBodyText(line.Body, normal, textWidth)
                var widths []int = make([]int, this.Labels.Size()); _ = widths
                for i := int(0); i < len(widths); i++ {
                    widths[i] = int(math.Ceil(float64(float64(bold.StringWidth(Java_CollectionValue[string](this.Labels.Get(i)))) / sx)))
                }
                this.ChoiceBounds(int((float64(y) / sy)), widths)
                this.LayoutDirty = false
            }
            GDSettingsDialog_Box(graphics, x, y + height / 8, width, height * 7 / 8, accent)
            GDSettingsDialog_Box(graphics, x + 4, y + height / 8 + 4, width - 8, height * 7 / 8 - 8, 0x162338)
            graphics.SetFont(bold)
            if !(len(line.Speaker) == 0) {
                var plate int = min(width * 4 / 5, max(width / 4, bold.StringWidth(line.Speaker) + 40)); _ = plate
                GDSettingsDialog_Box(graphics, x + width / 16, y, plate, height / 4, accent)
                GDSettingsDialog_Center(graphics, line.Speaker, x + width / 16 + plate / 2, y + height / 8)
            }
            if hasPortrait {
                var inset int = x + int((float64(float64(this.Style[GDDialogueBox_FULL_LEFT])) * sx)); _ = inset
                var size int = int((float64((left - this.Style[GDDialogueBox_FULL_LEFT])) * sx)) - 14; _ = size
                GDSettingsDialog_Box(graphics, inset, top, size, size, accent)
                GDSettingsDialog_Center(graphics, line.Portrait, inset + size / 2, top + size / 2)
            }
            graphics.SetFont(normal)
            for i := int(0); i < this.Starts.Size(); i++ {
                var start int = func() int { value := any(this.Starts.Get(i)); if value == nil { var zero int; return zero }; return value.(int) }(); _ = start
                var end int = min(Java_CollectionValue[int](this.Ends.Get(i)), int(this.Revealed)); _ = end
                if end <= start {
                    continue
                }
                GDSettingsDialog_Text(graphics, line.Body[start:end], x + int((float64(left) * sx)), top + i * normal.GetHeight() + normal.GetHeight() / 2, 0xffffff)
            }
            if this.Waiting() {
                graphics.SetFont(bold)
                for i := int(0); i < this.Ids.Size(); i++ {
                    var start int = 2 + 4 * i; _ = start
                    var bx int = x + int((float64(float64(this.Bounds[start])) * sx)); _ = bx
                    var by int = y + int((float64(float64(this.Bounds[start + 1])) * sy)); _ = by
                    var w int = int((float64(float64(this.Bounds[start + 2])) * sx)); _ = w
                    var h int = int((float64(float64(this.Bounds[start + 3])) * sy)); _ = h
                    GDSettingsDialog_Box(graphics, bx, by, w, h, func() int { if i == this.Focused { return 0x8c5b26 }; return accent }())
                    GDSettingsDialog_Center(graphics, Java_CollectionValue[string](this.Labels.Get(i)), bx + w / 2, by + h / 2)
                }
            } else if !this.Typing() {
                GDSettingsDialog_Text(graphics, ">", x + width - 46, y + height - 34, 0xffdc84)
            }
            return
        }(); tryControl1 == 1 {
            return
        }
}

type GDDialogueBox_Line struct {
    Speaker string
    Body string
    Portrait string
}


func (this *GDDialogueBox_Line) initFields() {
        
        
        
}
    

    func NewGDDialogueBox_Line(speaker string, body string, portrait string) *GDDialogueBox_Line {
javaObject := new(GDDialogueBox_Line)
 return JavaInit_NewGDDialogueBox_Line(javaObject, javaObject, speaker, body, portrait) }
func JavaInit_NewGDDialogueBox_Line(this *GDDialogueBox_Line, javaSelf any, speaker string, body string, portrait string) *GDDialogueBox_Line {
GDDialogueBox_EnsureInitialized()

        
        this.initFields()
            this.Speaker = speaker
            this.Body = body
            this.Portrait = portrait
        return this
    }


var GDDialogueBox_classInit JavaClassInit
func GDDialogueBox_EnsureInitialized() {
GDDialogueBox_classInit.Ensure(func() {
GDDialogueBox_EMPTY = NewGDDialogueBox(0.0, false, false, false, false, false, false, false, "", 0, make([]int, 0))
})
}
func GDDialogueBox_EMPTY_Access() **GDDialogueBox { GDDialogueBox_EnsureInitialized(); return &GDDialogueBox_EMPTY }
