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

// Original dialog bounds and labels, shared settings by storage name. 
type GDSettingsDialog struct {
    Pause bool
    Freeze bool
    Save bool
    CloseOnEscape bool
    Title string
    Storage string
    ResetLabel string
    Bounds []int
    Buttons []string
    Rows *ArrayList
    Categories *ArrayList
    PageField int
    Selection int
    First int
    PreviousScale float64
    LastInput int64
    ChangedField int64
    MovedField int64
    Closed int64
    ClickedField string
}

var GDSettingsDialog_EMPTY *GDSettingsDialog 
var GDSettingsDialog_SLIDER int = 0
var GDSettingsDialog_TOGGLE int = 1
var GDSettingsDialog_CHOICE int = 2

func (this *GDSettingsDialog) initFields() {
    
    
    
    
    
    
    
    
    
    this.Rows = NewArrayList()
    this.Categories = NewArrayList()
    
    
    
    this.PreviousScale = 1.0
    this.LastInput = int64(-1)
    this.ChangedField = int64(-1)
    this.MovedField = int64(-1)
    this.Closed = int64(-1)
    this.ClickedField = ""
}


func NewGDSettingsDialog(pause bool, freeze bool, save bool, closeOnEscape bool, title string, storage string, resetLabel string, bounds []int, buttons []string) *GDSettingsDialog {
javaObject := new(GDSettingsDialog)
 return JavaInit_NewGDSettingsDialog(javaObject, javaObject, pause, freeze, save, closeOnEscape, title, storage, resetLabel, bounds, buttons) }
func JavaInit_NewGDSettingsDialog(this *GDSettingsDialog, javaSelf any, pause bool, freeze bool, save bool, closeOnEscape bool, title string, storage string, resetLabel string, bounds []int, buttons []string) *GDSettingsDialog {
GDSettingsDialog_EnsureInitialized()

    
    this.initFields()
        this.Pause = pause
        this.Freeze = freeze
        this.Save = save
        this.CloseOnEscape = closeOnEscape
        this.Title = title
        this.Storage = storage
        this.ResetLabel = resetLabel
        this.Bounds = bounds
        this.Buttons = buttons
    return this
}


// throws Exception
func (this *GDSettingsDialog) Add(state *GDInstructionState, item *GDSettingsDialog_Item, caption string, category string) {
        for row := range Java_DesktopRange[*Row](this.Rows) { _ = row;
            if (row.Item.Id == item.Id) {
                return
            }
        }
        var shared *GDSettingsDialog_Item = state.Dialogs.Register(state, this, item); _ = shared
        this.Rows.Add(NewRow(shared, caption, category))
        if !this.Categories.Contains(category) {
            this.Categories.Add(category)
        }
}


// throws Exception
func (this *GDSettingsDialog) Slider(state *GDInstructionState, id string, label string, low float64, high float64, initial float64, step float64, suffix string, group string) {
        this.Add(state, NewGDSettingsDialog_Item(GDSettingsDialog_SLIDER, id, low, high, step, initial, make([]string, 0), suffix), label, group)
}


// throws Exception
func (this *GDSettingsDialog) Toggle(state *GDInstructionState, id string, label string, on bool, group string) {
        this.Add(state, NewGDSettingsDialog_Item(GDSettingsDialog_TOGGLE, id, 0.0, 1.0, 1.0, float64(func() int { if on { return 1 }; return 0 }()), make([]string, 0), ""), label, group)
}


// throws Exception
func (this *GDSettingsDialog) Choice(state *GDInstructionState, id string, label string, values string, initial int, group string) {
        var options []string = strings.Split(values, ","); _ = options
        this.Add(state, NewGDSettingsDialog_Item(GDSettingsDialog_CHOICE, id, 0.0, float64(len(options) - 1), 1.0, float64(initial), options, ""), label, group)
}


func (this *GDSettingsDialog) Describe(id string, text string) {
        for row := range Java_DesktopRange[*Row](this.Rows) { _ = row;
            if (row.Item.Id == id) {
                row.Description = text
            }
        }
}


func (this *GDSettingsDialog) Reset(layer IGDGameLayer) {
layer = JavaDesktopDynamic(layer)

        this.Rows.Clear()
        this.Categories.Clear()
        this.LastInput = int64(-1)
        this.Closed = int64(-1)
        this.MovedField = int64(-1)
        this.ChangedField = int64(-1)
        this.ClickedField = ""
        layer.SetVisible(false)
}


func (this *GDSettingsDialog) Open(state *GDInstructionState, layer IGDGameLayer) {
layer = JavaDesktopDynamic(layer)

        if !layer.IsVisible() && this.Freeze {
            this.PreviousScale = state.TimeScale
            state.TimeScale = 0.0
        }
        if !this.Pause {
            state.Dialogs.Active = this.Storage
        }
        this.PageField = 0
        this.Selection = 0
        this.First = 0
        this.LastInput = state.FrameIndex()
        this.Closed = int64(-1)
        this.ClickedField = ""
        layer.SetVisible(true)
}


func (this *GDSettingsDialog) Close(state *GDInstructionState, layer IGDGameLayer) {
layer = JavaDesktopDynamic(layer)

        if this.Freeze {
            state.TimeScale = this.PreviousScale
        }
        this.Closed = state.FrameIndex()
        layer.SetVisible(false)
}


func (this *GDSettingsDialog) Page() int {
        return this.PageField
}


func (this *GDSettingsDialog) RowCount() int {
        return this.Rows.Size()
}


func (this *GDSettingsDialog) WasClosed(frame int64) bool {
        return this.Closed == frame
}


func (this *GDSettingsDialog) Moved(frame int64) bool {
        return this.MovedField == frame
}


func (this *GDSettingsDialog) Changed(frame int64) bool {
        return this.ChangedField == frame
}


func (this *GDSettingsDialog) Clicked(name string) bool {
        return !(len(name) == 0) && strings.EqualFold(this.ClickedField, name)
}


func (this *GDSettingsDialog) Count() int {
        if this.Pause {
            return len(this.Buttons)
        }
        if this.Categories.IsEmpty() {
            return 0
        }
        var count int = 0; _ = count
        var category string = func() string { value := any(this.Categories.Get(this.PageField)); if value == nil { var zero string; return zero }; return value.(string) }(); _ = category
        for row := range Java_DesktopRange[*Row](this.Rows) { _ = row;
            if (row.Category == category) {
                count++
            }
        }
        return count
}


func (this *GDSettingsDialog) Row(index int) *Row {
        var category string = func() string { value := any(this.Categories.Get(this.PageField)); if value == nil { var zero string; return zero }; return value.(string) }(); _ = category
        var current int = 0; _ = current
        for row := range Java_DesktopRange[*Row](this.Rows) { _ = row;
            if (row.Category == category) && Java_PostIncrement(&current) == index {
                return row
            }
        }
        panic(errors.New(JavaDesktopString("Settings row " + JavaDesktopString(index))))
}


func (this *GDSettingsDialog) Capacity() int {
        if this.Pause {
            return len(this.Buttons)
        }
        return max(1, (this.Bounds[22] + this.Bounds[2]) / (this.Bounds[6] + this.Bounds[2]))
}


func (this *GDSettingsDialog) Top(index int) int {
        return this.Bounds[4] + (index - this.First) * (this.Bounds[6] + this.Bounds[2])
}


func GDSettingsDialog_Contains(bounds []int, offset int, x int, y int) bool {
GDSettingsDialog_EnsureInitialized()

        return x >= bounds[offset] && y >= bounds[offset + 1] && x < bounds[offset] + bounds[offset + 2] && y < bounds[offset + 1] + bounds[offset + 3]
}


// throws Exception
func (this *GDSettingsDialog) Adjust(state *GDInstructionState, item *GDSettingsDialog_Item, desired float64) {
        var previous float64 = item.Value; _ = previous
        item.Assign(desired)
        if previous != item.Value {
            this.ChangedField = state.FrameIndex()
            state.Dialogs.Write(state, this, item)
        }
}


func (this *GDSettingsDialog) Select(state *GDInstructionState, index int) {
        if this.Selection != index {
            this.MovedField = state.FrameIndex()
        }
        this.Selection = index
        this.First = max(0, min(this.First, index))
        if index >= this.First + this.Capacity() {
            this.First = index - this.Capacity() + 1
        }
}


// throws Exception
func (this *GDSettingsDialog) Input(state *GDInstructionState, layer IGDGameLayer) {
layer = JavaDesktopDynamic(layer)

        var frame int64 = state.FrameIndex(); _ = frame
        if this.LastInput == frame {
            return
        }
        this.LastInput = frame
        this.ClickedField = ""
        if !layer.IsVisible() {
            return
        }
        var px int = state.DialogCoordinate(layer, true); _ = px
        var py int = state.DialogCoordinate(layer, false); _ = py
        if (this.CloseOnEscape && state.JustPressed("Escape")) || (!this.Pause && GDSettingsDialog_Contains(this.Bounds, 11, px, py)) {
            this.Close(state, layer)
            return
        }
        if !this.Pause {
            if GDSettingsDialog_Contains(this.Bounds, 15, px, py) {
                for row := range Java_DesktopRange[*Row](this.Rows) { _ = row;
                    this.Adjust(state, row.Item, row.Item.Initial)
                }
                return
            }
            if this.Categories.Size() > 1 && py >= this.Bounds[8] && py < this.Bounds[8] + this.Bounds[10] && px >= this.Bounds[7] {
                var requested int = (px - this.Bounds[7]) / (this.Bounds[9] + this.Bounds[2]); _ = requested
                if requested < this.Categories.Size() && requested != this.PageField {
                    this.PageField = requested
                    this.First = 0
                    this.Selection = 0
                    this.MovedField = frame
                }
                return
            }
        }
        var count int = this.Count(); _ = count
        if count == 0 {
            return
        }
        if state.JustPressed("Up") || state.JustPressed("w") {
            this.Select(state, (this.Selection + count - 1) % count)
        }
        if state.JustPressed("Down") || state.JustPressed("s") {
            this.Select(state, (this.Selection + 1) % count)
        }
        var left int = this.Bounds[3]; _ = left
        var width int = this.Bounds[5]; _ = width
        var hit bool = false; _ = hit
        if px >= left && px < left + width {
            for i := int(this.First); i < min(count, this.First + this.Capacity()); i++ {
                if py >= this.Top(i) && py < this.Top(i) + this.Bounds[6] {
                    this.Select(state, i)
                    hit = true
                    break
                }
            }
        }
        var confirm bool = state.JustPressed("Return") || state.JustPressed("Space"); _ = confirm
        if this.Pause {
            if hit || confirm {
                this.ClickedField = this.Buttons[this.Selection]
                this.Close(state, layer)
            }
            return
        }
        var previous bool = state.JustPressed("Left") || state.JustPressed("a"); _ = previous
        var next bool = state.JustPressed("Right") || state.JustPressed("d"); _ = next
        if !hit && !previous && !next && !confirm {
            return
        }
        var item *GDSettingsDialog_Item = this.Row(this.Selection).Item; _ = item
        if item.Kind == GDSettingsDialog_TOGGLE {
            this.Adjust(state, item, float64(func() int { if item.Value >= 0.5 { return 0 }; return 1 }()))
        } else if item.Kind == GDSettingsDialog_CHOICE {
            var step int = func() int { if previous || hit && px < left + width * 3 / 5 { return -1 }; return 1 }(); _ = step
            var size int = len(item.Choices); _ = size
            if size > 0 {
                this.Adjust(state, item, float64((int(item.Value) + size + step) % size))
            }
        } else if hit {
            var sliderLeft int = left + width / 2; _ = sliderLeft
            var fraction float64 = float64((px - sliderLeft)) / float64(max(1, width / 2 - 100)); _ = fraction
            this.Adjust(state, item, item.Low + (item.High - item.Low) * max(0.0, min(1.0, fraction)))
        } else if !confirm {
            this.Adjust(state, item, item.Value + (func() float64 { if previous { return -item.Step }; return item.Step }()))
        }
}


func GDSettingsDialog_Box(g IGraphics, left int, top int, w int, h int, color int) {
g = JavaDesktopDynamic(g)

GDSettingsDialog_EnsureInitialized()

        if w <= 0 || h <= 0 {
            return
        }
        g.SetColor(0xff000000 | color)
        if w < 12 || h < 12 {
            g.FillRect(left, top, w, h)
            return
        }
        g.FillRect(left, top + 4, w, h - 8)
        g.FillRect(left + 1, top + 2, w - 2, 2)
        g.FillRect(left + 1, top + h - 4, w - 2, 2)
        g.FillRect(left + 2, top + 1, w - 4, 1)
        g.FillRect(left + 2, top + h - 2, w - 4, 1)
        g.FillRect(left + 4, top, w - 8, 1)
        g.FillRect(left + 4, top + h - 1, w - 8, 1)
}


func GDSettingsDialog_Text(g IGraphics, label string, left int, middle int, color int) {
g = JavaDesktopDynamic(g)

GDSettingsDialog_EnsureInitialized()

        g.SetColor(0xff000000 | color)
        g.DrawString(label, left, middle - g.GetFont().GetHeight() / 2, Graphics_TOP | Graphics_LEFT)
}


func GDSettingsDialog_Center(g IGraphics, label string, x int, middle int) {
g = JavaDesktopDynamic(g)

GDSettingsDialog_EnsureInitialized()

        GDSettingsDialog_Text(g, label, x - g.GetFont().StringWidth(label) / 2, middle, 0xffffff)
}


func (this *GDSettingsDialog) Paint(graphics IGraphics, x int, y int) {
graphics = JavaDesktopDynamic(graphics)

        var original IFont = graphics.GetFont(); _ = original
        var color int = graphics.GetColor(); _ = color
        var width int = this.Bounds[0]; _ = width
        var height int = this.Bounds[1]; _ = height
        var accent int = func() int { if this.Pause { return 0x9959ba }; return 0x316eaf }(); _ = accent
        if tryControl1 := func() (tryControl1 int) {
            defer func() {
            graphics.SetFont(original)
            graphics.SetColor(color)
            }()
            GDSettingsDialog_Box(graphics, x + 16, y + 16, width - 32, height - 32, 0x172640)
            graphics.SetFont(Font_GetFont(Font_FACE_SYSTEM, Font_STYLE_BOLD, 30))
            GDSettingsDialog_Center(graphics, this.Title, x + width / 2, y + 58)
            graphics.SetFont(Font_GetFont(Font_FACE_SYSTEM, Font_STYLE_BOLD, 22))
            if !this.Pause {
                GDSettingsDialog_Box(graphics, x + this.Bounds[11], y + this.Bounds[12], this.Bounds[13], this.Bounds[14], 0x953a64)
                GDSettingsDialog_Center(graphics, "X", x + this.Bounds[11] + this.Bounds[13] / 2, y + this.Bounds[12] + this.Bounds[14] / 2)
                if this.Categories.Size() > 1 {
                    for i := int(0); i < this.Categories.Size(); i++ {
                        var left int = x + this.Bounds[7] + i * (this.Bounds[9] + this.Bounds[2]); _ = left
                        GDSettingsDialog_Box(graphics, left, y + this.Bounds[8], this.Bounds[9], this.Bounds[10], func() int { if i == this.PageField { return accent }; return 0x324763 }())
                        GDSettingsDialog_Center(graphics, Java_CollectionValue[string](this.Categories.Get(i)), left + this.Bounds[9] / 2, y + this.Bounds[8] + this.Bounds[10] / 2)
                    }
                }
                GDSettingsDialog_Box(graphics, x + this.Bounds[15], y + this.Bounds[16], this.Bounds[17], this.Bounds[18], 0x804666)
                GDSettingsDialog_Center(graphics, this.ResetLabel, x + this.Bounds[15] + this.Bounds[17] / 2, y + this.Bounds[16] + this.Bounds[18] / 2)
                if this.Count() > 0 && !(len(this.Row(this.Selection).Description) == 0) && width > 700 {
                    graphics.SetFont(Font_GetFont(Font_FACE_SYSTEM, Font_STYLE_PLAIN, 18))
                    GDSettingsDialog_Text(graphics, this.Row(this.Selection).Description, x + this.Bounds[15] + this.Bounds[17] + 14, y + this.Bounds[16] + this.Bounds[18] / 2, 0xbbcde4)
                    graphics.SetFont(Font_GetFont(Font_FACE_SYSTEM, Font_STYLE_BOLD, 22))
                }
            }
            var left int = x + this.Bounds[3]; _ = left
            var w int = this.Bounds[5]; _ = w
            var h int = this.Bounds[6]; _ = h
            for i := int(this.First); i < min(this.Count(), this.First + this.Capacity()); i++ {
                var top int = y + this.Top(i); _ = top
                var middle int = top + h / 2; _ = middle
                GDSettingsDialog_Box(graphics, left, top, w, h, func() int { if i == this.Selection { return accent }; return 0x2a415e }())
                if this.Pause {
                    GDSettingsDialog_Center(graphics, this.Buttons[i], left + w / 2, middle)
                } else {
                    var row *Row = this.Row(i); _ = row
                    var item *GDSettingsDialog_Item = row.Item; _ = item
                    GDSettingsDialog_Text(graphics, row.Caption, left + 16, middle, 0xffffff)
                    if item.Kind == GDSettingsDialog_SLIDER {
                        var track int = left + w / 2; _ = track
                        var range_ int = w / 2 - 100; _ = range_
                        var fill int = int(int64(math.Floor(float64(float64(range_) * (item.Value - item.Low) / max(0.000001, item.High - item.Low)) + 0.5))); _ = fill
                        GDSettingsDialog_Box(graphics, track, middle - 4, range_, 8, 0x101c2b)
                        if fill > 0 {
                            GDSettingsDialog_Box(graphics, track, middle - 4, fill, 8, 0x88d9ed)
                        }
                        graphics.SetColor(0xffffffff)
                        graphics.FillArc(track + fill - 8, middle - 8, 16, 16, 0, 360)
                        GDSettingsDialog_Center(graphics, item.Label(), left + w - 51, middle)
                    } else if item.Kind == GDSettingsDialog_TOGGLE {
                        GDSettingsDialog_Box(graphics, left + w - 108, top + 14, 90, h - 28, func() int { if item.Value >= 0.5 { return 0x267958 }; return 0x536079 }())
                        GDSettingsDialog_Center(graphics, item.Label(), left + w - 63, middle)
                    } else {
                        GDSettingsDialog_Center(graphics, "<  " + item.Label() + "  >", left + 3 * w / 4, middle)
                    }
                }
            }
            return
        }(); tryControl1 == 1 {
            return
        }
}

type Values struct {
    Settings *JavaTypedMap[string, *GDSettingsDialog_Item]
    Active string
    Client AbeClientInformationInterface
}


func (this *Values) initFields() {
        this.Settings = NewJavaTypedMap[string, *GDSettingsDialog_Item]()
        this.Active = ""
        
}

func NewValues() *Values {
javaObject := new(Values)
 return JavaInit_NewValues(javaObject, javaObject) }
func JavaInit_NewValues(this *Values, javaSelf any) *Values {
    
    this.initFields()
    return this
}
    

    func (this *Values) Bind(client AbeClientInformationInterface) {
client = JavaDesktopDynamic(client)

            this.Client = client
    }
    

    func (this *Values) Clear() {
            this.Settings.Clear()
            this.Active = ""
    }
    

    // throws Exception
    func (this *Values) Register(state *GDInstructionState, dialog *GDSettingsDialog, item *GDSettingsDialog_Item) *GDSettingsDialog_Item {
            this.Active = dialog.Storage
            var key string = this.Active + "/" + item.Id; _ = key
            if this.Settings.ContainsKey(key) {
                return this.Settings.Get(key)
            }
            if dialog.Save && !(len(this.Active) == 0) {
                var record *JSONObject = state.Load(this.Active, this.Client, true); _ = record
                if record.Has(item.Id) {
                    var entry any = record.Get(item.Id); _ = entry
                    var number any = func() any { if func() bool { _, ok := any(entry).(*JSONObject); return ok }() { return (func() *JSONObject { value := any(entry); if value == nil { var zero *JSONObject; return zero }; return value.(*JSONObject) }()).Get("value") }; return entry }(); _ = number
                    item.Assign(float64(Java_ParseDouble(JavaDesktopString(number))))
                }
            }
            this.Settings.Put(key, item)
            return item
    }
    

    // throws Exception
    func (this *Values) Write(state *GDInstructionState, dialog *GDSettingsDialog, item *GDSettingsDialog_Item) {
            this.Active = dialog.Storage
            if dialog.Save && !(len(this.Active) == 0) {
                state.StoreValue(this.Active, state.Load(this.Active, this.Client, false), item.Id, item.Value, this.Client)
            }
    }
    

    func (this *Values) Number(id string) float64 {
            var key string = this.Active + "/" + id; _ = key
            return func() float64 { if this.Settings.ContainsKey(key) { return this.Settings.Get(key).Value }; return 0.0 }()
    }
    

    func (this *Values) Label(id string) string {
            var key string = this.Active + "/" + id; _ = key
            return func() string { if this.Settings.ContainsKey(key) { return this.Settings.Get(key).Label() }; return "" }()
    }

type GDSettingsDialog_Item struct {
    Kind int
    Id string
    Low float64
    High float64
    Step float64
    Initial float64
    Choices []string
    Suffix string
    Value float64
}


func (this *GDSettingsDialog_Item) initFields() {
        
        
        
        
        
        
        
        
        
}
    

    func NewGDSettingsDialog_Item(kind int, id string, low float64, high float64, step float64, initial float64, choices []string, suffix string) *GDSettingsDialog_Item {
javaObject := new(GDSettingsDialog_Item)
 return JavaInit_NewGDSettingsDialog_Item(javaObject, javaObject, kind, id, low, high, step, initial, choices, suffix) }
func JavaInit_NewGDSettingsDialog_Item(this *GDSettingsDialog_Item, javaSelf any, kind int, id string, low float64, high float64, step float64, initial float64, choices []string, suffix string) *GDSettingsDialog_Item {
GDSettingsDialog_EnsureInitialized()

        
        this.initFields()
            this.Kind = kind
            this.Id = id
            this.Low = low
            this.High = max(low, high)
            this.Step = func() float64 { if step > 0.0 { return step }; return 1.0 }()
            this.Initial = initial
            this.Choices = choices
            this.Suffix = suffix
            this.Assign(initial)
        return this
    }
    

    func (this *GDSettingsDialog_Item) Assign(requested float64) {
            var snapped float64 = this.Low + float64(int64(math.Floor(float64((requested - this.Low) / this.Step) + 0.5))) * this.Step; _ = snapped
            this.Value = max(this.Low, min(this.High, float64(int64(math.Floor(float64(snapped * 1000000.0) + 0.5))) / 1000000.0))
    }
    

    func (this *GDSettingsDialog_Item) Label() string {
            if this.Kind == GDSettingsDialog_TOGGLE {
                return func() string { if this.Value >= 0.5 { return "On" }; return "Off" }()
            }
            if this.Kind == GDSettingsDialog_CHOICE && len(this.Choices) > 0 {
                return strings.TrimSpace(this.Choices[int(this.Value)])
            }
            return JavaDesktopString((func() string { if this.Value == float64(int64(this.Value)) { return JavaDesktopString(int64(this.Value)) }; return JavaDesktopString(this.Value) }())) + this.Suffix
    }

type Row struct {
    Item *GDSettingsDialog_Item
    Caption string
    Category string
    Description string
}


func (this *Row) initFields() {
        
        
        
        this.Description = ""
}
    

    func NewRow(item *GDSettingsDialog_Item, caption string, category string) *Row {
javaObject := new(Row)
 return JavaInit_NewRow(javaObject, javaObject, item, caption, category) }
func JavaInit_NewRow(this *Row, javaSelf any, item *GDSettingsDialog_Item, caption string, category string) *Row {
        
        this.initFields()
            this.Item = item
            this.Caption = caption
            this.Category = category
        return this
    }


var GDSettingsDialog_classInit JavaClassInit
func GDSettingsDialog_EnsureInitialized() {
GDSettingsDialog_classInit.Ensure(func() {
GDSettingsDialog_EMPTY = NewGDSettingsDialog(false, false, false, false, "", "", "", make([]int, 0), make([]string, 0))
})
}
func GDSettingsDialog_EMPTY_Access() **GDSettingsDialog { GDSettingsDialog_EnsureInitialized(); return &GDSettingsDialog_EMPTY }
