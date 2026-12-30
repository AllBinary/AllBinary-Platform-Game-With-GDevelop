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

// Upgrade picker cards, selection and rerolls for layouts using the GDevelop custom object. 
type GDUpgradePicker struct {
    Cards *ArrayList
    OriginalTitle string
    OriginalSubtitle string
    OriginalRerollText string
    OriginalCount int
    Spacing int
    Pause bool
    Darken bool
    Escape bool
    LastFrame int64
    PickedFrame int64
    RerollFrame int64
    PickedField string
    Focused int
    Bounds []int
    Opened bool
    PreviousScale float64
    Title string
    Subtitle string
    RerollText string
    Rerolls int
}

var GDUpgradePicker_EMPTY *GDUpgradePicker 

func (this *GDUpgradePicker) initFields() {
    this.Cards = NewArrayList()
    
    
    
    
    
    
    
    
    this.LastFrame = int64(-1)
    this.PickedFrame = int64(-1)
    this.RerollFrame = int64(-1)
    this.PickedField = ""
    
    this.Bounds = make([]int, 0)
    
    this.PreviousScale = 1.0
    
    
    
    
}


func NewGDUpgradePicker(title string, subtitle string, rerollText string, rerolls int, spacing int, pause bool, darken bool, escape bool) *GDUpgradePicker {
javaObject := new(GDUpgradePicker)
 return JavaInit_NewGDUpgradePicker(javaObject, javaObject, title, subtitle, rerollText, rerolls, spacing, pause, darken, escape) }
func JavaInit_NewGDUpgradePicker(this *GDUpgradePicker, javaSelf any, title string, subtitle string, rerollText string, rerolls int, spacing int, pause bool, darken bool, escape bool) *GDUpgradePicker {
GDUpgradePicker_EnsureInitialized()

    
    this.initFields()
        this.OriginalTitle = title
        this.OriginalSubtitle = subtitle
        this.OriginalRerollText = rerollText
        this.OriginalCount = max(0, rerolls)
        this.Spacing = max(0, spacing)
        this.Pause = pause
        this.Darken = darken
        this.Escape = escape
        this.Reset()
    return this
}


func (this *GDUpgradePicker) Reset() {
        this.Clear()
        this.Title = this.OriginalTitle
        this.Subtitle = this.OriginalSubtitle
        this.RerollText = this.OriginalRerollText
        this.Rerolls = this.OriginalCount
        this.Opened = false
        this.LastFrame = int64(-1)
        this.PickedFrame = int64(-1)
        this.RerollFrame = int64(-1)
        this.PickedField = ""
}


func (this *GDUpgradePicker) Clear() {
        this.Cards.Clear()
        this.Focused = 0
        this.Bounds = make([]int, 0)
}


func (this *GDUpgradePicker) Add(id string, title string, description string, icon string, rarity string, badge string, stat string) {
        this.Cards.Add(NewGDUpgradePicker_Card(id, title, description, icon, rarity, badge, stat))
}


func (this *GDUpgradePicker) Count() int {
        return this.Cards.Size()
}


func (this *GDUpgradePicker) IsOpen() bool {
        return this.Opened
}


func (this *GDUpgradePicker) Rerolled(frame int64) bool {
        return this.RerollFrame == frame
}


func (this *GDUpgradePicker) WasPicked(frame int64) bool {
        return this.PickedFrame == frame
}


func (this *GDUpgradePicker) Picked(frame int64, id string) bool {
        return this.WasPicked(frame) && (this.PickedField == id)
}


func (this *GDUpgradePicker) Open(state *GDInstructionState) {
        if !this.Opened && this.Pause {
            this.PreviousScale = state.TimeScale
            state.TimeScale = 0.0
        }
        this.Opened = true
        this.LastFrame = state.FrameIndex()
        this.Focused = 0
}


func (this *GDUpgradePicker) Close(state *GDInstructionState) {
        if this.Opened && this.Pause {
            state.TimeScale = this.PreviousScale
        }
        this.Opened = false
}


func (this *GDUpgradePicker) Layout(width int, height int) {
        var count int = this.Cards.Size(); _ = count
        var length int = 2 + 4 * (count + 1); _ = length
        if len(this.Bounds) == length && this.Bounds[0] == width && this.Bounds[1] == height {
            return
        }
        this.Bounds = make([]int, length)
        this.Bounds[0] = width
        this.Bounds[1] = height
        var gap int = min(this.Spacing, width / (3 * (count + 1))); _ = gap
        var cardWidth int = (width - (count + 1) * gap) / max(1, count); _ = cardWidth
        for i := int(0); i < count; i++ {
            var start int = 2 + 4 * i; _ = start
            this.Bounds[start] = gap + i * (cardWidth + gap)
            this.Bounds[start + 1] = height / 5
            this.Bounds[start + 2] = cardWidth
            this.Bounds[start + 3] = height * 3 / 5
        }
        this.Bounds[length - 4] = width / 3
        this.Bounds[length - 3] = height * 5 / 6
        this.Bounds[length - 2] = width / 3
        this.Bounds[length - 1] = height / 8
}


func (this *GDUpgradePicker) Input(state *GDInstructionState, layer IGDGameLayer) {
layer = JavaDesktopDynamic(layer)

        var frame int64 = state.FrameIndex(); _ = frame
        if !this.Opened || this.LastFrame == frame || this.Cards.IsEmpty() || !layer.IsVisible() {
            return
        }
        this.LastFrame = frame
        this.Layout(layer.GDGameLayer_().GdObject.GDObject_().Width, layer.GDGameLayer_().GdObject.GDObject_().Height)
        var hit int = state.TitleHit(layer, this.Bounds); _ = hit
        var count int = this.Cards.Size(); _ = count
        if this.Escape && state.JustPressed("Escape") {
            this.Close(state)
            return
        }
        var selection int = hit; _ = selection
        if selection < 0 {
            for i := int(0); i < min(4, count); i++ {
                if state.JustPressed("Num" + JavaDesktopString((i + 1))) {
                    selection = i
                    break
                }
            }
        }
        if this.Rerolls > 0 && ((int32(hit) == int32(count)) || (selection < 0 && state.JustPressed("r"))) {
            this.Rerolls--
            this.RerollFrame = frame
            return
        }
        if selection < 0 {
            if state.JustPressed("Right") || state.JustPressed("d") {
                this.Focused = (this.Focused + 1) % count
            } else if state.JustPressed("Left") || state.JustPressed("a") {
                this.Focused = (this.Focused + count - 1) % count
            }
            if state.JustPressed("Space") || state.JustPressed("Return") {
                selection = this.Focused
            }
        }
        if selection >= 0 && selection < count {
            this.PickedField = Java_CollectionValue[*GDUpgradePicker_Card](this.Cards.Get(selection)).Id
            this.PickedFrame = frame
            this.Close(state)
        }
}


func GDUpgradePicker_Description(graphics IGraphics, text string, center int, y int, width int) {
graphics = JavaDesktopDynamic(graphics)

GDUpgradePicker_EnsureInitialized()

        var font IFont = graphics.GetFont(); _ = font
        var start int = 0; _ = start
        for row := int(0); row < 3 && start < len(text); row++ {
            var end int = len(text); _ = end
            for end > start + 1 && font.StringWidth(text[start:end]) > width {
                end--
            }
            if end < len(text) {
                var space int = Java_StringLastIndexOf(text, string(' '), end); _ = space
                if space > start {
                    end = space
                }
            }
            GDSettingsDialog_Center(graphics, text[start:end], center, y + row * font.GetHeight())
            start = end
            for start < len(text) && rune(text[start]) == ' ' {
                start++
            }
        }
}


func (this *GDUpgradePicker) Paint(graphics IGraphics, x int, y int, width int, height int) {
graphics = JavaDesktopDynamic(graphics)

        if !this.Opened || width <= 0 || height <= 0 {
            return
        }
        this.Layout(width, height)
        var font IFont = graphics.GetFont(); _ = font
        var color int = graphics.GetColor(); _ = color
        if tryControl1 := func() (tryControl1 int) {
            defer func() {
            graphics.SetFont(font)
            graphics.SetColor(color)
            }()
            if this.Darken {
                GDSettingsDialog_Box(graphics, x, y, width, height, 0x141a30)
            }
            graphics.SetFont(Font_GetFont(Font_FACE_SYSTEM, Font_STYLE_BOLD, max(12, height / 16)))
            GDSettingsDialog_Center(graphics, this.Title, x + width / 2, y + height / 15)
            var regular IFont = Font_GetFont(Font_FACE_SYSTEM, Font_STYLE_PLAIN, max(10, height / 30)); _ = regular
            graphics.SetFont(regular)
            GDSettingsDialog_Center(graphics, this.Subtitle, x + width / 2, y + height / 7)
            for i := int(0); i < this.Cards.Size(); i++ {
                var card *GDUpgradePicker_Card = Java_CollectionValue[*GDUpgradePicker_Card](this.Cards.Get(i)); _ = card
                var offset int = 2 + 4 * i; _ = offset
                var left int = x + this.Bounds[offset]; _ = left
                var top int = y + this.Bounds[offset + 1]; _ = top
                var w int = this.Bounds[offset + 2]; _ = w
                var h int = this.Bounds[offset + 3]; _ = h
                var center int = left + w / 2; _ = center
                GDSettingsDialog_Box(graphics, left, top, w, h, func() int { if i == this.Focused { return 0xffffff }; return card.Color() }())
                GDSettingsDialog_Box(graphics, left + 4, top + 4, w - 8, h - 8, func() int { if i == this.Focused { return 0x394575 }; return 0x283253 }())
                GDSettingsDialog_Text(graphics, JavaDesktopString((i + 1)) + "  " + card.Rarity, left + 14, top + h / 10, card.Color())
                GDSettingsDialog_Center(graphics, card.Badge, center, top + h / 4)
                graphics.SetFont(Font_GetFont(Font_FACE_SYSTEM, Font_STYLE_BOLD, max(11, min(w / 10, h / 13))))
                GDSettingsDialog_Center(graphics, card.Title, center, top + h * 2 / 5)
                graphics.SetFont(regular)
                GDUpgradePicker_Description(graphics, card.Description, center, top + h * 11 / 20, w - 26)
                GDSettingsDialog_Center(graphics, card.Stat, center, top + h * 7 / 8)
            }
            var button int = len(this.Bounds) - 4; _ = button
            GDSettingsDialog_Box(graphics, x + this.Bounds[button], y + this.Bounds[button + 1], this.Bounds[button + 2], this.Bounds[button + 3], func() int { if this.Rerolls > 0 { return 0x395d90 }; return 0x3e4353 }())
            GDSettingsDialog_Center(graphics, this.RerollText + " (" + JavaDesktopString(this.Rerolls) + ")", x + width / 2, y + this.Bounds[button + 1] + this.Bounds[button + 3] / 2)
            return
        }(); tryControl1 == 1 {
            return
        }
}

type GDUpgradePicker_Card struct {
    Id string
    Title string
    Description string
    Icon string
    Rarity string
    Badge string
    Stat string
}


func (this *GDUpgradePicker_Card) initFields() {
        
        
        
        
        
        
        
}
    

    func NewGDUpgradePicker_Card(id string, title string, description string, icon string, rarity string, badge string, stat string) *GDUpgradePicker_Card {
javaObject := new(GDUpgradePicker_Card)
 return JavaInit_NewGDUpgradePicker_Card(javaObject, javaObject, id, title, description, icon, rarity, badge, stat) }
func JavaInit_NewGDUpgradePicker_Card(this *GDUpgradePicker_Card, javaSelf any, id string, title string, description string, icon string, rarity string, badge string, stat string) *GDUpgradePicker_Card {
GDUpgradePicker_EnsureInitialized()

        
        this.initFields()
            this.Id = id
            this.Title = title
            this.Description = description
            this.Icon = icon
            this.Rarity = rarity
            this.Badge = badge
            this.Stat = stat
        return this
    }
    

    func (this *GDUpgradePicker_Card) Color() int {
            if strings.EqualFold("Legendary", this.Rarity) {
                return 0xffbd42
            }
            if strings.EqualFold("Epic", this.Rarity) {
                return 0xc48aff
            }
            if strings.EqualFold("Rare", this.Rarity) {
                return 0x61c9ff
            }
            return 0x7be3b2
    }


var GDUpgradePicker_classInit JavaClassInit
func GDUpgradePicker_EnsureInitialized() {
GDUpgradePicker_classInit.Ensure(func() {
GDUpgradePicker_EMPTY = NewGDUpgradePicker("", "", "", 0, 0, false, false, false)
})
}
func GDUpgradePicker_EMPTY_Access() **GDUpgradePicker { GDUpgradePicker_EnsureInitialized(); return &GDUpgradePicker_EMPTY }
