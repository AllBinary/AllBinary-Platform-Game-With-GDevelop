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

// Runtime for the standard AbilityBar slot list. Times are measured on the scene clock. 
type GDAbilityBar struct {
    Slots *ArrayList
    Icons *ArrayList
    StartX int
    StartY int
    StepX int
    StepY int
    Size int
    Width int
    Height int
    Stride int
    Pixels []int
    UseKeys bool
    Time int64
}

var GDAbilityBar_EMPTY *GDAbilityBar 

func (this *GDAbilityBar) initFields() {
    this.Slots = NewArrayList()
    this.Icons = NewArrayList()
    
    
    
    
    
    
    
    
    this.Pixels = make([]int, 0)
    
    
}




// Java overloads of new GDAbilityBar
func NewGDAbilityBar(args ...any) *GDAbilityBar {
javaObject := new(GDAbilityBar)
 return JavaInit_NewGDAbilityBar(javaObject, javaObject, args...) }
func JavaInit_NewGDAbilityBar(this *GDAbilityBar, javaSelf any, args ...any) *GDAbilityBar {
GDAbilityBar_EnsureInitialized()

    for pass := 0; pass < 2; pass++ {
        if len(args) == 0 {
            return JavaInit_NewGDAbilityBar_1(this, javaSelf)
        }
        if len(args) == 10 && Java_IsArg[string](args[0], pass) && Java_IsArg[string](args[1], pass) && Java_IsArg[int](args[2], pass) && Java_IsArg[int](args[3], pass) && Java_IsArg[int](args[4], pass) && Java_IsArg[int](args[5], pass) && Java_IsArg[int](args[6], pass) && Java_IsArg[int](args[7], pass) && Java_IsArg[bool](args[8], pass) && Java_IsArg[bool](args[9], pass) {
            return JavaInit_NewGDAbilityBar_2(this, javaSelf, Java_Arg[string](args[0]), Java_Arg[string](args[1]), Java_Arg[int](args[2]), Java_Arg[int](args[3]), Java_Arg[int](args[4]), Java_Arg[int](args[5]), Java_Arg[int](args[6]), Java_Arg[int](args[7]), Java_Arg[bool](args[8]), Java_Arg[bool](args[9]))
        }
    }
    panic("No Java overload of new GDAbilityBar for the arguments")
}
func NewGDAbilityBar_1() *GDAbilityBar {
javaObject := new(GDAbilityBar)
 return JavaInit_NewGDAbilityBar_1(javaObject, javaObject) }
func JavaInit_NewGDAbilityBar_1(this *GDAbilityBar, javaSelf any) *GDAbilityBar {
GDAbilityBar_EnsureInitialized()

    
    this.initFields()
    return this
}


func NewGDAbilityBar_2(atlas string, names string, width int, height int, x int, y int, size int, spacing int, vertical bool, keys bool) *GDAbilityBar {
javaObject := new(GDAbilityBar)
 return JavaInit_NewGDAbilityBar_2(javaObject, javaObject, atlas, names, width, height, x, y, size, spacing, vertical, keys) }
func JavaInit_NewGDAbilityBar_2(this *GDAbilityBar, javaSelf any, atlas string, names string, width int, height int, x int, y int, size int, spacing int, vertical bool, keys bool) *GDAbilityBar {
GDAbilityBar_EnsureInitialized()

    
    this.initFields()
        this.Width = width
        this.Height = height
        this.StartX = x
        this.StartY = y
        this.Size = size
        this.StepX = func() int { if vertical { return 0 }; return size + spacing }()
        this.StepY = func() int { if vertical { return size + spacing }; return 0 }()
        this.UseKeys = keys
        for icon := range Java_DesktopRange[string](strings.Split(names, ",")) { _ = icon;
            this.Icons.Add(icon)
        }
        var image IImage = GDWorldImage_Load(atlas); _ = image
        this.Stride = image.GetWidth()
        this.Pixels = make([]int, this.Stride * image.GetHeight())
        image.GetRGB(this.Pixels, 0, this.Stride, 0, 0, this.Stride, image.GetHeight())
    return this
}


func (this *GDAbilityBar) Slot(id string) *GDAbilityBar_Slot {
        for slot := range Java_DesktopRange[*GDAbilityBar_Slot](this.Slots) { _ = slot;
            if (slot.Id == id) {
                return slot
            }
        }
        panic(errors.New(JavaDesktopString("Unknown ability " + id)))
}


func (this *GDAbilityBar) Add(id string, name string, icon string, key string, seconds float64, maximum int) {
        if Java_SameObject(this, (*GDAbilityBar_EMPTY_Access())) {
            panic(errors.New(JavaDesktopString("Uninitialized ability bar")))
        }
        var found bool = false; _ = found
        for existing := range Java_DesktopRange[*GDAbilityBar_Slot](this.Slots) { _ = existing;
            if (existing.Id == id) {
                found = true
                break
            }
        }
        var slot *GDAbilityBar_Slot = func() *GDAbilityBar_Slot { if found { return this.Slot(id) }; return NewGDAbilityBar_Slot() }(); _ = slot
        slot.Id = id
        slot.Name = name
        slot.Key = key
        slot.Icon = this.Icons.IndexOf(icon)
        if slot.Icon < 0 {
            panic(errors.New(JavaDesktopString("Missing ability icon " + icon)))
        }
        slot.Interval = max(0, int64(math.Floor(float64(seconds * 1000.0) + 0.5)))
        slot.Maximum = max(0, maximum)
        slot.Reset()
        if !found {
            this.Slots.Add(slot)
        }
}


func (this *GDAbilityBar) Reset() {
        for item := range Java_DesktopRange[*GDAbilityBar_Slot](this.Slots) { _ = item;
            item.Reset()
        }
}


func (this *GDAbilityBar) Lock(id string, locked bool) {
        this.Slot(id).Locked = locked
}


func (this *GDAbilityBar) Highlight(id string, active bool) {
        this.Slot(id).Highlighted = active
}


func (this *GDAbilityBar) Triggered(id string) bool {
        return this.Slot(id).Triggered
}


func (this *GDAbilityBar) Locked(id string) bool {
        return this.Slot(id).Locked
}


func (this *GDAbilityBar) Charges(id string) int {
        return this.Slot(id).Charges
}


func (this *GDAbilityBar) Count() int {
        return this.Slots.Size()
}


func (this *GDAbilityBar) Key(index int) string {
        return Java_CollectionValue[*GDAbilityBar_Slot](this.Slots.Get(index)).Key
}


func (this *GDAbilityBar) Keys() bool {
        return this.UseKeys
}


func (this *GDAbilityBar) Remaining(id string) int64 {
        return max(0, this.Slot(id).Deadline - this.Time)
}


func (this *GDAbilityBar) Begin(now int64) {
        this.Time = now
        for item := range Java_DesktopRange[*GDAbilityBar_Slot](this.Slots) { _ = item;
            item.Advance(now)
        }
}


func (this *GDAbilityBar) Input(index int, held bool, pressed bool) {
        var slot *GDAbilityBar_Slot = Java_CollectionValue[*GDAbilityBar_Slot](this.Slots.Get(index)); _ = slot
        if pressed || (held && !slot.Held) {
            slot.Trigger(this.Time)
        }
        slot.Held = held
}


func (this *GDAbilityBar) At(x int, y int) int {
        for index := int(0); index < this.Slots.Size(); index++ {
            var dx int = x - this.StartX - index * this.StepX; _ = dx
            var dy int = y - this.StartY - index * this.StepY; _ = dy
            if dx >= 0 && dx < this.Size && dy >= 0 && dy < this.Size {
                return index
            }
        }
        return -1
}


func (this *GDAbilityBar) Click(x1 int, y1 int, x2 int, y2 int) {
        var index int = this.At(x1, y1); _ = index
        if index >= 0 && index == this.At(x2, y2) {
            Java_CollectionValue[*GDAbilityBar_Slot](this.Slots.Get(index)).Trigger(this.Time)
        }
}


func (this *GDAbilityBar) Draw(graphics IGraphics, index int, x int, y int, rows int) {
graphics = JavaDesktopDynamic(graphics)

        var start int = this.Size - rows; _ = start
        if rows > 0 {
            var offset int = (this.Height + index / 4 * this.Size + start) * this.Stride + index % 4 * this.Size; _ = offset
            graphics.DrawRGB(this.Pixels, offset, this.Stride, x, y + start, this.Size, rows, true)
        }
}


func (this *GDAbilityBar) Label(graphics IGraphics, value string, kind int, x int, y int) {
graphics = JavaDesktopDynamic(graphics)

        var first int = this.Height + this.Size * ((this.Icons.Size() + 6) / 4); _ = first
        for i := int(0); i < len(value); i++ {
            var glyph int = strings.Index("0123456789ABCDEFGHIJKLMNOPQRSTUVWXYZ", string(unicode.ToUpper(rune(value[i])))); _ = glyph
            if glyph < 0 {
                continue
            }
            var offset int = (first + (kind + glyph / 10) * 30) * this.Stride + glyph % 10 * 28; _ = offset
            graphics.DrawRGB(this.Pixels, offset, this.Stride, x + i * 16, y, 28, 30, true)
        }
}


func (this *GDAbilityBar) Paint(graphics IGraphics, x int, y int) {
graphics = JavaDesktopDynamic(graphics)

        graphics.DrawRGB(this.Pixels, 0, this.Stride, x, y, this.Width, this.Height, true)
        for index := int(0); index < this.Slots.Size(); index++ {
            var slot *GDAbilityBar_Slot = Java_CollectionValue[*GDAbilityBar_Slot](this.Slots.Get(index)); _ = slot
            var left int = x + this.StartX + index * this.StepX; _ = left
            var top int = y + this.StartY + index * this.StepY; _ = top
            this.Draw(graphics, slot.Icon, left, top, this.Size)
            if slot.Highlighted {
                this.Draw(graphics, this.Icons.Size() + 1, left, top, this.Size)
            }
            if slot.Locked {
                this.Draw(graphics, this.Icons.Size(), left, top, this.Size)
            }
            var remaining int64 = max(0, slot.Deadline - this.Time); _ = remaining
            if remaining > 0 && slot.Interval > 0 {
                this.Draw(graphics, this.Icons.Size() + 2, left, top, int(min(int64(this.Size), remaining * int64(this.Size) / slot.Interval)))
                this.Label(graphics, JavaDesktopString((remaining + 999) / 1000), 5, left + this.Size / 2 - 14, top + this.Size / 2 - 12)
            }
            if this.UseKeys {
                this.Label(graphics, slot.Key, 0, left, top - 3)
            }
            if slot.Maximum > 0 {
                this.Label(graphics, JavaDesktopString(slot.Charges), 4, left + this.Size - 29, top + this.Size - 31)
            }
        }
}

type GDAbilityBar_Slot struct {
    Id string
    Name string
    Key string
    Icon int
    Interval int64
    Deadline int64
    Maximum int
    Charges int
    Locked bool
    Highlighted bool
    Triggered bool
    Held bool
}


func (this *GDAbilityBar_Slot) initFields() {
        this.Id = ""
        this.Name = ""
        this.Key = ""
        
        
        
        
        
        
        
        
        
}

func NewGDAbilityBar_Slot() *GDAbilityBar_Slot {
javaObject := new(GDAbilityBar_Slot)
 return JavaInit_NewGDAbilityBar_Slot(javaObject, javaObject) }
func JavaInit_NewGDAbilityBar_Slot(this *GDAbilityBar_Slot, javaSelf any) *GDAbilityBar_Slot {
GDAbilityBar_EnsureInitialized()

    
    this.initFields()
    return this
}
    

    func (this *GDAbilityBar_Slot) Reset() {
            this.Deadline = 0
            this.Charges = this.Maximum
    }
    

    func (this *GDAbilityBar_Slot) Advance(now int64) {
            this.Triggered = false
            if this.Deadline == 0 || this.Deadline > now {
                return
            }
            if this.Maximum > 0 && this.Charges < this.Maximum {
                this.Charges++
            }
            this.Deadline = func() int64 { if this.Charges < this.Maximum { return now + this.Interval }; return 0 }()
    }
    

    func (this *GDAbilityBar_Slot) Trigger(now int64) {
            if this.Locked || this.Triggered || (func() bool { if this.Maximum == 0 { return this.Deadline > now }; return this.Charges == 0 }()) {
                return
            }
            if this.Maximum > 0 {
                this.Charges--
            }
            if this.Interval > 0 && this.Deadline == 0 {
                this.Deadline = now + this.Interval
            }
            this.Triggered = true
    }


var GDAbilityBar_classInit JavaClassInit
func GDAbilityBar_EnsureInitialized() {
GDAbilityBar_classInit.Ensure(func() {
GDAbilityBar_EMPTY = NewGDAbilityBar()
})
}
func GDAbilityBar_EMPTY_Access() **GDAbilityBar { GDAbilityBar_EnsureInitialized(); return &GDAbilityBar_EMPTY }
