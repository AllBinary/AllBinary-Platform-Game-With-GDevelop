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

// An in-memory inventory and dialog for game tokens, with no payment or network API. 
type GDShopDialog struct {
    Items *ArrayList
    Groups *ArrayList
    ById *JavaTypedMap[string, *GDShopDialog_Item]
    EquippedField *JavaTypedMap[string, string]
    Balances *JavaTypedMap[string, int]
    Icons *JavaTypedMap[string, []*GDWorldImage]
    Bounds []int
    Title string
    Counter bool
    AutoEquip bool
    Page int
    Offset int
    AmountField int
    Last int64
    ClosedField int64
    BoughtField string
    FailureField string
}

var GDShopDialog_EMPTY *GDShopDialog 

func (this *GDShopDialog) initFields() {
    this.Items = NewArrayList()
    this.Groups = NewArrayList()
    this.ById = NewJavaTypedMap[string, *GDShopDialog_Item]()
    this.EquippedField = NewJavaTypedMap[string, string]()
    this.Balances = NewJavaTypedMap[string, int]()
    this.Icons = NewJavaTypedMap[string, []*GDWorldImage]()
    
    
    
    
    
    
    
    this.Last = int64(-1)
    this.ClosedField = int64(-1)
    this.BoughtField = ""
    this.FailureField = ""
}


func NewGDShopDialog(title string, counter bool, autoEquip bool, bounds []int) *GDShopDialog {
javaObject := new(GDShopDialog)
 return JavaInit_NewGDShopDialog(javaObject, javaObject, title, counter, autoEquip, bounds) }
func JavaInit_NewGDShopDialog(this *GDShopDialog, javaSelf any, title string, counter bool, autoEquip bool, bounds []int) *GDShopDialog {
GDShopDialog_EnsureInitialized()

    
    this.initFields()
        this.Title = title
        this.Counter = counter
        this.AutoEquip = autoEquip
        this.Bounds = bounds
    return this
}


func (this *GDShopDialog) Icon(key string, texture []*GDWorldImage) {
        this.Icons.Put(key, texture)
}


func (this *GDShopDialog) Money_1(currency string) int {
        return this.Balances.GetOrDefault(currency, 0)
}

// Java overloads of GDShopDialog.money
func (this *GDShopDialog) Money(args ...any) any {
    for pass := 0; pass < 2; pass++ {
        if len(args) == 1 && Java_IsArg[string](args[0], pass) {
            return this.Money_1(Java_Arg[string](args[0]))
        }
        if len(args) == 2 && Java_IsArg[string](args[0], pass) && Java_IsArg[int](args[1], pass) {
            this.Money_2(Java_Arg[string](args[0]), Java_Arg[int](args[1]))
            return nil
        }
    }
    panic("No Java overload of GDShopDialog.money for the arguments")
}


func (this *GDShopDialog) Amount_1() int {
        return this.AmountField
}

// Java overloads of GDShopDialog.amount
func (this *GDShopDialog) Amount(args ...any) any {
    for pass := 0; pass < 2; pass++ {
        if len(args) == 0 {
            return this.Amount_1()
        }
        if len(args) == 1 && Java_IsArg[int](args[0], pass) {
            this.Amount_2(Java_Arg[int](args[0]))
            return nil
        }
    }
    panic("No Java overload of GDShopDialog.amount for the arguments")
}


func (this *GDShopDialog) Count() int {
        return this.Items.Size()
}


func (this *GDShopDialog) Level(id string) int {
        return func() int { if this.ById.ContainsKey(id) { return this.ById.Get(id).Level }; return 0 }()
}


func (this *GDShopDialog) Image(id string) string {
        return func() string { if this.ById.ContainsKey(id) { return this.ById.Get(id).Icon }; return "" }()
}


func (this *GDShopDialog) Equipped(group string) string {
        return this.EquippedField.GetOrDefault(group, "")
}


func (this *GDShopDialog) Failure() string {
        return this.FailureField
}


func (this *GDShopDialog) Bought() string {
        return this.BoughtField
}


func (this *GDShopDialog) Closed(frame int64) bool {
        return this.ClosedField == frame
}


func (this *GDShopDialog) Known(id string) bool {
        return this.ById.ContainsKey(id)
}


func (this *GDShopDialog) Item(id string) *GDShopDialog_Item {
        return this.ById.Get(id)
}


func (this *GDShopDialog) Money_2(currency string, total int) {
        this.Balances.Put(currency, max(0, total))
}


func (this *GDShopDialog) Amount_2(total int) {
        this.AmountField = max(0, total)
}


func (this *GDShopDialog) Reset(layer IGDGameLayer) {
layer = JavaDesktopDynamic(layer)

        this.Items.Clear()
        this.Groups.Clear()
        this.ById.Clear()
        this.EquippedField.Clear()
        this.Balances.Clear()
        this.AmountField = 0
        this.ClosedField = int64(-1)
        this.Last = int64(-1)
        this.BoughtField = ""
        this.FailureField = ""
        layer.SetVisible(this.Counter)
}


func (this *GDShopDialog) Add(id string, title string, description string, price int, icon string, category string) {
        if (len(id) == 0) || this.ById.ContainsKey(id) {
            return
        }
        var item *GDShopDialog_Item = NewGDShopDialog_Item(id, title, description, price, icon, category); _ = item
        this.Items.Add(item)
        this.ById.Put(id, item)
        if !this.Groups.Contains(category) {
            this.Groups.Add(category)
        }
}


func (this *GDShopDialog) Equip(item *GDShopDialog_Item) {
        if item.Equip && item.Level > 0 {
            this.EquippedField.Put(item.Category, item.Id)
        }
}


// throws Exception
func (this *GDShopDialog) Save() string {
        var data *JSONObject = NewJSONObject(); _ = data
        for item := range Java_DesktopRange[*GDShopDialog_Item](this.Items) { _ = item;
            if item.Level <= 0 {
                continue
            }
            var state *JSONObject = NewJSONObject(); _ = state
            state.Put("level", item.Level)
            state.Put("equipped", (item.Id == this.Equipped(item.Category)))
            data.Put(item.Id, state)
        }
        return JavaDesktopString(data)
}


// throws Exception
func (this *GDShopDialog) Load(saved string) {
        if (len(saved) == 0) {
            return
        }
        var data *JSONObject = NewJSONObject(saved); _ = data
        for item := range Java_DesktopRange[*GDShopDialog_Item](this.Items) { _ = item;
            if !data.Has(item.Id) {
                continue
            }
            var fields *JSONObject = data.GetJSONObject(item.Id); _ = fields
            item.Level = max(0, fields.GetInt("level"))
            if fields.GetBoolean("equipped") {
                this.Equip(item)
            }
        }
}


func (this *GDShopDialog) Open(layer IGDGameLayer, frame int64) {
layer = JavaDesktopDynamic(layer)

        this.Page = 0
        this.Offset = 0
        this.BoughtField = ""
        this.FailureField = ""
        this.Last = frame
        this.ClosedField = int64(-1)
        layer.SetVisible(true)
}


func (this *GDShopDialog) SpendTokens(item *GDShopDialog_Item) {
        if item.Locked {
            this.FailureField = "Locked"
            return
        }
        if item.Maxed() {
            if item.Equip {
                this.Equip(item)
            } else {
                this.FailureField = "MaxLevel"
            }
            return
        }
        var funds int = this.Money(item.Currency).(int); _ = funds
        var price int = item.Price(); _ = price
        if funds < price {
            this.FailureField = "NotEnoughMoney"
            return
        }
        this.Money(item.Currency, funds - price)
        item.Level++
        if this.AutoEquip {
            this.Equip(item)
        }
        this.BoughtField = item.Id
}


func (this *GDShopDialog) Current(item *GDShopDialog_Item) bool {
        return this.Groups.IsEmpty() || (Java_CollectionValue[string](this.Groups.Get(this.Page)) == item.Category)
}


func (this *GDShopDialog) Columns() int {
        return max(1, this.Bounds[2])
}


func (this *GDShopDialog) RowHeight() int {
        return func() int { if this.Columns() > 1 { return min(this.Bounds[8], (this.Bounds[20] - this.Bounds[3]) / 2) }; return this.Bounds[8] }()
}


func (this *GDShopDialog) Capacity() int {
        return this.Columns() * max(1, (this.Bounds[20] + this.Bounds[3]) / (this.RowHeight() + this.Bounds[3]))
}


func (this *GDShopDialog) Left(index int) int {
        return this.Bounds[5] + index % this.Columns() * (this.Bounds[7] + this.Bounds[4])
}


func (this *GDShopDialog) Top(index int) int {
        return this.Bounds[6] + index / this.Columns() * (this.RowHeight() + this.Bounds[3])
}


func (this *GDShopDialog) VisibleCount() int {
        var size int = 0; _ = size
        for item := range Java_DesktopRange[*GDShopDialog_Item](this.Items) { _ = item;
            if this.Current(item) {
                size++
            }
        }
        return size
}


func (this *GDShopDialog) Input(state *GDInstructionState, layer IGDGameLayer) {
layer = JavaDesktopDynamic(layer)

        if this.Counter || this.Last == state.FrameIndex() {
            return
        }
        this.Last = state.FrameIndex()
        this.BoughtField = ""
        this.FailureField = ""
        if !layer.IsVisible() {
            return
        }
        var x int = state.DialogCoordinate(layer, true); _ = x
        var y int = state.DialogCoordinate(layer, false); _ = y
        if state.JustPressed("Escape") || (x >= this.Bounds[13] && x < this.Bounds[13] + this.Bounds[15] && y >= this.Bounds[14] && y < this.Bounds[14] + this.Bounds[16]) {
            this.ClosedField = this.Last
            layer.SetVisible(false)
            return
        }
        if this.Groups.Size() > 1 && x >= this.Bounds[9] && y >= this.Bounds[10] && y < this.Bounds[10] + this.Bounds[12] {
            var tab int = (x - this.Bounds[9]) / (this.Bounds[11] + this.Bounds[4]); _ = tab
            if tab < this.Groups.Size() {
                this.Page = tab
                this.Offset = 0
            }
            return
        }
        var size int = this.VisibleCount(); _ = size
        if size > this.Capacity() {
            var edge bool = x >= this.Bounds[0] - 66 && x < this.Bounds[0] && y >= this.Bounds[6]; _ = edge
            if state.JustPressed("Up") || (edge && y < this.Bounds[1] / 2) {
                this.Offset = max(0, this.Offset - this.Columns())
                return
            }
            if state.JustPressed("Down") || edge {
                if this.Offset + this.Capacity() < size {
                    this.Offset += this.Columns()
                }
                return
            }
        }
        if x < 0 || y < 0 {
            return
        }
        var available int = 0; _ = available
        for item := range Java_DesktopRange[*GDShopDialog_Item](this.Items) { _ = item;
            if !this.Current(item) {
                continue
            }
            var index int = Java_PostIncrement(&available) - this.Offset; _ = index
            if index < 0 {
                continue
            }
            if index >= this.Capacity() {
                break
            }
            var left int = this.Left(index); _ = left
            var top int = this.Top(index); _ = top
            if x >= left && x < left + this.Bounds[7] && y >= top && y < top + this.RowHeight() {
                this.SpendTokens(item)
                return
            }
        }
}


func (this *GDShopDialog) Glyph(g IGraphics, key string, x int, y int, size int) {
g = JavaDesktopDynamic(g)

        if this.Icons.ContainsKey(key) {
            this.Icons.Get(key)[0].Draw(g, x, y, 0, size, size)
        }
}


func (this *GDShopDialog) PaintRow(g IGraphics, item *GDShopDialog_Item, left int, top int) {
g = JavaDesktopDynamic(g)

        var w int = this.Bounds[7]; _ = w
        var h int = this.RowHeight(); _ = h
        GDSettingsDialog_Box(g, left, top, w, h, func() int { if item.Locked { return 0x503b54 }; return 0x283f5e }())
        var state string = func() string { if item.Locked { return item.LockReason }; return func() string { if item.Maxed() { return (func() string { if (item.Id == this.Equipped(item.Category)) { return "Equipped" }; return func() string { if item.Equip { return "Equip" }; return "Owned" }() }()) }; return JavaDesktopString(item.Price()) + " " + item.Currency }() }(); _ = state
        if this.Columns() == 1 {
            this.Glyph(g, item.Icon, left + 14, top + (h - 54) / 2, 54)
            GDSettingsDialog_Text(g, item.Title + JavaDesktopString((func() string { if item.Max > 1 { return "   " + JavaDesktopString(item.Level) + "/" + JavaDesktopString(item.Max) }; return "" }())), left + 86, top + h / 3, 0xffffff)
            GDSettingsDialog_Text(g, item.Description, left + 86, top + 2 * h / 3, 0x99c4ef)
            GDSettingsDialog_Box(g, left + w - 177, top + 16, 158, h - 32, func() int { if item.Locked { return 0x7e4863 }; return 0x1b7260 }())
            GDSettingsDialog_Center(g, state, left + w - 98, top + h / 2)
        } else {
            var center int = left + w / 2; _ = center
            this.Glyph(g, item.Icon, center - 40, top + 22, 80)
            GDSettingsDialog_Center(g, item.Title, center, top + 122)
            GDSettingsDialog_Box(g, left + 8, top + h - 63, w - 16, 50, 0x1b7260)
            GDSettingsDialog_Center(g, state, center, top + h - 38)
        }
}


func GDShopDialog_PaintNotice(g IGraphics, x int, y int, message string) {
g = JavaDesktopDynamic(g)

GDShopDialog_EnsureInitialized()

        var font IFont = g.GetFont(); _ = font
        var color int = g.GetColor(); _ = color
        if tryControl1 := func() (tryControl1 int) {
            defer func() {
            g.SetFont(font)
            g.SetColor(color)
            }()
            g.SetFont(Font_GetFont(Font_FACE_SYSTEM, Font_STYLE_BOLD, 26))
            var w int = g.GetFont().StringWidth(message) + 22; _ = w
            GDSettingsDialog_Box(g, x - w / 2, y - 20, w, 40, 0x18354e)
            GDSettingsDialog_Center(g, message, x, y)
            return
        }(); tryControl1 == 1 {
            return
        }
}


func (this *GDShopDialog) Paint(g IGraphics, x int, y int) {
g = JavaDesktopDynamic(g)

        var original IFont = g.GetFont(); _ = original
        var color int = g.GetColor(); _ = color
        var width int = this.Bounds[0]; _ = width
        var height int = this.Bounds[1]; _ = height
        if tryControl1 := func() (tryControl1 int) {
            defer func() {
            g.SetFont(original)
            g.SetColor(color)
            }()
            g.SetFont(Font_GetFont(Font_FACE_SYSTEM, Font_STYLE_BOLD, 22))
            if this.Counter {
                GDSettingsDialog_Box(g, x + 5, y + 5, width - 10, height - 10, 0x162944)
                this.Glyph(g, this.Title, x + 13, y + 7, 32)
                GDSettingsDialog_Text(g, JavaDesktopString(this.AmountField), x + 51, y + height / 2, 0xffffff)
                tryControl1 = 1; return
            }
            GDSettingsDialog_Box(g, x + 15, y + 15, width - 30, height - 30, 0x18263a)
            g.SetFont(Font_GetFont(Font_FACE_SYSTEM, Font_STYLE_BOLD, 30))
            GDSettingsDialog_Text(g, this.Title, x + this.Bounds[5], y + 64, 0xffffff)
            g.SetFont(Font_GetFont(Font_FACE_SYSTEM, Font_STYLE_BOLD, 22))
            GDSettingsDialog_Text(g, "Coins " + JavaDesktopString(this.Money("Coins").(int)) + "     Gems " + JavaDesktopString(this.Money("Gems").(int)), x + width / 2, y + 64, 0xfadb77)
            GDSettingsDialog_Box(g, x + this.Bounds[13], y + this.Bounds[14], this.Bounds[15], this.Bounds[16], 0x9b4564)
            GDSettingsDialog_Center(g, "X", x + this.Bounds[13] + this.Bounds[15] / 2, y + this.Bounds[14] + this.Bounds[16] / 2)
            if this.Groups.Size() > 1 {
                for i := int(0); i < this.Groups.Size(); i++ {
                    var tab int = x + this.Bounds[9] + i * (this.Bounds[11] + this.Bounds[4]); _ = tab
                    GDSettingsDialog_Box(g, tab, y + this.Bounds[10], this.Bounds[11], this.Bounds[12], func() int { if this.Page == i { return 0x3574aa }; return 0x324763 }())
                    GDSettingsDialog_Center(g, Java_CollectionValue[string](this.Groups.Get(i)), tab + this.Bounds[11] / 2, y + this.Bounds[10] + this.Bounds[12] / 2)
                }
            }
            var available int = 0; _ = available
            for item := range Java_DesktopRange[*GDShopDialog_Item](this.Items) { _ = item;
                if !this.Current(item) {
                    continue
                }
                var index int = Java_PostIncrement(&available) - this.Offset; _ = index
                if index < 0 {
                    continue
                }
                if index >= this.Capacity() {
                    break
                }
                this.PaintRow(g, item, x + this.Left(index), y + this.Top(index))
            }
            var count int = this.VisibleCount(); _ = count
            if count > this.Capacity() {
                var edge int = x + width - 61; _ = edge
                GDSettingsDialog_Box(g, edge, y + this.Bounds[6], 39, 50, 0x316eaf)
                GDSettingsDialog_Center(g, "^", edge + 20, y + this.Bounds[6] + 25)
                GDSettingsDialog_Box(g, edge, y + height - 89, 39, 50, 0x316eaf)
                GDSettingsDialog_Center(g, "v", edge + 20, y + height - 64)
                GDSettingsDialog_Text(g, JavaDesktopString((this.Offset + 1)) + " - " + JavaDesktopString(min(count, this.Offset + this.Capacity())) + " / " + JavaDesktopString(count), x + this.Bounds[5], y + 139, 0xb5deff)
            }
            return
        }(); tryControl1 == 1 {
            return
        }
}

type GDShopDialog_Item struct {
    Id string
    Title string
    Description string
    Icon string
    Category string
    Base int
    Currency string
    LockReason string
    Multiplier float64
    Level int
    Max int
    Equip bool
    Locked bool
}


func (this *GDShopDialog_Item) initFields() {
        
        
        
        
        
        
        this.Currency = "Coins"
        this.LockReason = ""
        this.Multiplier = 1.0
        
        this.Max = 1
        
        
}
    

    func NewGDShopDialog_Item(id string, title string, description string, price int, icon string, category string) *GDShopDialog_Item {
javaObject := new(GDShopDialog_Item)
 return JavaInit_NewGDShopDialog_Item(javaObject, javaObject, id, title, description, price, icon, category) }
func JavaInit_NewGDShopDialog_Item(this *GDShopDialog_Item, javaSelf any, id string, title string, description string, price int, icon string, category string) *GDShopDialog_Item {
GDShopDialog_EnsureInitialized()

        
        this.initFields()
            this.Id = id
            this.Title = title
            this.Description = description
            this.Base = max(0, price)
            this.Icon = icon
            this.Category = category
        return this
    }
    

    func (this *GDShopDialog_Item) Price() int {
            return int(min(int64(Integer_MAX_VALUE), int64(math.Floor(float64(float64(this.Base) * math.Pow(float64(this.Multiplier), float64(this.Level))) + 0.5))))
    }
    

    func (this *GDShopDialog_Item) Maxed() bool {
            return this.Max > 0 && this.Level >= this.Max
    }


var GDShopDialog_classInit JavaClassInit
func GDShopDialog_EnsureInitialized() {
GDShopDialog_classInit.Ensure(func() {
GDShopDialog_EMPTY = NewGDShopDialog("", false, false, make([]int, 0))
})
}
func GDShopDialog_EMPTY_Access() **GDShopDialog { GDShopDialog_EnsureInitialized(); return &GDShopDialog_EMPTY }
