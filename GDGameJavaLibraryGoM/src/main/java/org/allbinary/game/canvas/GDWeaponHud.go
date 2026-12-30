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

// Local weapon HUD. The firing behavior remains the source of ammunition counts. 
type GDWeaponHud struct {
    Slots *ArrayList
    Hotkeys bool
    Width int
    Height int
    Bounds []int
    SelectedField int
    ChangedFrame int64
    LastInput int64
    FlashUntil int64
    FlashColor int
    Remaining float64
    Duration float64
}

var GDWeaponHud_EMPTY *GDWeaponHud 
var GDWeaponHud_PANEL int = 0x142231
var GDWeaponHud_TEXT int = 0xf3f6ff
var GDWeaponHud_ACTIVE int = 0x52dcff
var GDWeaponHud_LOW int = 0xff9455
var GDWeaponHud_DISABLED int = 0x405063
var GDWeaponHud_FLASH_MILLIS int = 120

func (this *GDWeaponHud) initFields() {
    this.Slots = NewArrayList()
    
    
    
    this.Bounds = make([]int, 2)
    
    this.ChangedFrame = int64(-1)
    this.LastInput = int64(-1)
    
    
    
    
}


func NewGDWeaponHud(width int, height int, hotkeys bool) *GDWeaponHud {
javaObject := new(GDWeaponHud)
 return JavaInit_NewGDWeaponHud(javaObject, javaObject, width, height, hotkeys) }
func JavaInit_NewGDWeaponHud(this *GDWeaponHud, javaSelf any, width int, height int, hotkeys bool) *GDWeaponHud {
GDWeaponHud_EnsureInitialized()

    
    this.initFields()
        this.Width = width
        this.Height = height
        this.Hotkeys = hotkeys
    return this
}


func (this *GDWeaponHud) SetSlot(index int, name string, magazine int, capacity int, reserve int, locked bool) {
        if index < 1 || index > 64 {
            return
        }
        for this.Slots.Size() < index {
            this.Slots.Add(NewGDWeaponHud_Slot())
        }
        var slot *GDWeaponHud_Slot = Java_CollectionValue[*GDWeaponHud_Slot](this.Slots.Get(index - 1)); _ = slot
        slot.Name = name
        slot.Locked = locked
        GDWeaponHud_Ammo(slot, magazine, capacity, reserve)
        if this.SelectedField == 0 && !locked {
            this.SelectedField = index
        }
        this.Bounds = make([]int, 2 + this.Slots.Size() * 4)
        var step int = this.Width / this.Slots.Size(); _ = step
        for i := int(0); i < this.Slots.Size(); i++ {
            var at int = 2 + 4 * i; _ = at
            this.Bounds[at] = step * i
            this.Bounds[at + 1] = this.Height * 2 / 3
            this.Bounds[at + 2] = step - 2
            this.Bounds[at + 3] = this.Height / 3
        }
}


func GDWeaponHud_Ammo(slot *GDWeaponHud_Slot, magazine int, capacity int, reserve int) {
GDWeaponHud_EnsureInitialized()

        slot.Capacity = max(1, capacity)
        slot.Magazine = min(slot.Capacity, magazine)
        slot.Reserve = reserve
}


func (this *GDWeaponHud) Select(index int, frame int64) {
        if index < 1 || index > this.Slots.Size() || this.SelectedField == index || Java_CollectionValue[*GDWeaponHud_Slot](this.Slots.Get(index - 1)).Locked {
            return
        }
        this.SelectedField = index
        this.ChangedFrame = frame
}


func (this *GDWeaponHud) Selected() int {
        return this.SelectedField
}


func (this *GDWeaponHud) Changed(state *GDInstructionState, layer IGDGameLayer) bool {
layer = JavaDesktopDynamic(layer)

        var frame int64 = state.FrameIndex(); _ = frame
        if this.LastInput != frame && state.LayerVisible(layer.GDGameLayer_().GdObject.GDObject_().GdLayerName) {
            this.LastInput = frame
            var hit int = state.TitleHit(layer, this.Bounds); _ = hit
            if hit >= 0 {
                this.Select(hit + 1, frame)
            } else if this.Hotkeys {
                if state.JustPressed("q") && !this.Slots.IsEmpty() {
                    this.Select(this.SelectedField % this.Slots.Size() + 1, frame)
                }
                for i := int(1); i <= this.Slots.Size(); i++ {
                    if state.JustPressed("Num" + JavaDesktopString(i)) {
                        this.Select(i, frame)
                    }
                }
            }
        }
        return this.ChangedFrame == frame
}


func (this *GDWeaponHud) Ammo(magazine int, capacity int, reserve int) {
        if this.SelectedField > 0 {
            GDWeaponHud_Ammo(Java_CollectionValue[*GDWeaponHud_Slot](this.Slots.Get(this.SelectedField - 1)), magazine, capacity, reserve)
        }
}


func (this *GDWeaponHud) Reload(remaining float64, duration float64) {
        this.Remaining = max(0.0, remaining)
        this.Duration = max(0.0, duration)
}


func (this *GDWeaponHud) Flash(now int64, empty bool) {
        this.FlashUntil = now + int64(GDWeaponHud_FLASH_MILLIS)
        this.FlashColor = func() int { if empty { return GDWeaponHud_LOW }; return GDWeaponHud_TEXT }()
}


func (this *GDWeaponHud) Paint(graphics IGraphics, x int, y int, now int64) {
graphics = JavaDesktopDynamic(graphics)

        if this.SelectedField == 0 {
            return
        }
        var slot *GDWeaponHud_Slot = Java_CollectionValue[*GDWeaponHud_Slot](this.Slots.Get(this.SelectedField - 1)); _ = slot
        var color int = graphics.GetColor(); _ = color
        var accent int = func() int { if now < this.FlashUntil { return this.FlashColor }; return func() int { if slot.Magazine >= 0 && slot.Magazine * 4 <= slot.Capacity { return GDWeaponHud_LOW }; return GDWeaponHud_ACTIVE }() }(); _ = accent
        GDSettingsDialog_Box(graphics, x, y, this.Width, this.Height, GDWeaponHud_PANEL)
        var label string = func() string { if slot.Magazine < 0 { return "Unlimited" }; return JavaDesktopString(slot.Magazine) + " / " + JavaDesktopString((func() string { if slot.Reserve < 0 { return "Unlimited" }; return JavaDesktopString(slot.Reserve) }())) }(); _ = label
        GDSettingsDialog_Text(graphics, slot.Name, x + 8, y + this.Height / 6, GDWeaponHud_TEXT)
        GDSettingsDialog_Text(graphics, label, x + 8, y + this.Height * 2 / 5, accent)
        var fill float64 = func() float64 { if this.Remaining > 0.0 && this.Duration > 0.0 { return max(0.0, 1.0 - this.Remaining / this.Duration) }; return func() float64 { if slot.Magazine < 0 { return 1.0 }; return float64(slot.Magazine) / float64(slot.Capacity) }() }(); _ = fill
        graphics.SetColor(0xff000000 | accent)
        graphics.FillRect(x + 8, y + this.Height * 11 / 20, int((float64((this.Width - 16)) * fill)), 4)
        for i := int(0); i < this.Slots.Size(); i++ {
            var at int = 2 + 4 * i; _ = at
            var left int = x + this.Bounds[at]; _ = left
            var top int = y + this.Bounds[at + 1]; _ = top
            var w int = this.Bounds[at + 2]; _ = w
            var h int = this.Bounds[at + 3]; _ = h
            GDSettingsDialog_Box(graphics, left, top, w, h, func() int { if this.SelectedField == i + 1 { return accent }; return GDWeaponHud_DISABLED }())
            GDSettingsDialog_Text(graphics, func() string { if Java_CollectionValue[*GDWeaponHud_Slot](this.Slots.Get(i)).Locked { return "-" }; return JavaDesktopString(i + 1) }(), left + w / 2 - 4, top + h / 2, func() int { if this.SelectedField == i + 1 { return GDWeaponHud_PANEL }; return GDWeaponHud_TEXT }())
        }
        graphics.SetColor(color)
}

type GDWeaponHud_Slot struct {
    Name string
    Magazine int
    Capacity int
    Reserve int
    Locked bool
}


func (this *GDWeaponHud_Slot) initFields() {
        this.Name = ""
        
        
        
        
}

func NewGDWeaponHud_Slot() *GDWeaponHud_Slot {
javaObject := new(GDWeaponHud_Slot)
 return JavaInit_NewGDWeaponHud_Slot(javaObject, javaObject) }
func JavaInit_NewGDWeaponHud_Slot(this *GDWeaponHud_Slot, javaSelf any) *GDWeaponHud_Slot {
GDWeaponHud_EnsureInitialized()

    
    this.initFields()
    return this
}


var GDWeaponHud_classInit JavaClassInit
func GDWeaponHud_EnsureInitialized() {
GDWeaponHud_classInit.Ensure(func() {
GDWeaponHud_EMPTY = NewGDWeaponHud(0, 0, false)
})
}
func GDWeaponHud_EMPTY_Access() **GDWeaponHud { GDWeaponHud_EnsureInitialized(); return &GDWeaponHud_EMPTY }
