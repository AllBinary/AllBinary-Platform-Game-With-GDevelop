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

// CharacterSelector carousel. The selected item is distinct from the currently focused card. 
type GDCharacterSelector struct {
    Cards *ArrayList
    Labels []string
    Bounds []int
    Animations [][]string
    FocusedField int
    SelectedField string
    LockedChoiceField string
    SelectedFrame int64
    LockedFrame int64
    InputFrame int64
}

var GDCharacterSelector_EMPTY *GDCharacterSelector 

func (this *GDCharacterSelector) initFields() {
    this.Cards = NewArrayList()
    
    
    
    
    this.SelectedField = ""
    this.LockedChoiceField = ""
    this.SelectedFrame = int64(-1)
    this.LockedFrame = int64(-1)
    this.InputFrame = int64(-1)
}


func NewGDCharacterSelector(labels []string, bounds []int, animations [][]string) *GDCharacterSelector {
javaObject := new(GDCharacterSelector)
 return JavaInit_NewGDCharacterSelector(javaObject, javaObject, labels, bounds, animations) }
func JavaInit_NewGDCharacterSelector(this *GDCharacterSelector, javaSelf any, labels []string, bounds []int, animations [][]string) *GDCharacterSelector {
GDCharacterSelector_EnsureInitialized()

    
    this.initFields()
        this.Labels = labels
        this.Bounds = bounds
        this.Animations = animations
    return this
}


func (this *GDCharacterSelector) Reset() {
        this.Cards.Clear()
        this.FocusedField = 0
        this.SelectedField = ""
        this.LockedChoiceField = ""
        this.SelectedFrame = int64(-1)
        this.LockedFrame = int64(-1)
        this.InputFrame = int64(-1)
}


func (this *GDCharacterSelector) Find(id string) int {
        for index := int(0); index < this.Cards.Size(); index++ {
            if (id == Java_CollectionValue[*GDCharacterSelector_Card](this.Cards.Get(index)).Id) {
                return index
            }
        }
        return -1
}


// throws Exception
func (this *GDCharacterSelector) Add(state *GDInstructionState, card *GDCharacterSelector_Card) {
        for frames := range Java_DesktopRange[[]string](this.Animations) { _ = frames;
            if len(frames) > 1 && (frames[0] == card.Animation) {
                card.Images = make([]*GDWorldImage, len(frames) - 1)
                for i := int(1); i < len(frames); i++ {
                    card.Images[i - 1] = state.WorldImage(frames[i])[0]
                }
                break
            }
        }
        var index int = this.Find(card.Id); _ = index
        if index < 0 {
            this.Cards.Add(card)
        } else {
            this.Cards.Set(index, card)
        }
}


func (this *GDCharacterSelector) Confirm(card *GDCharacterSelector_Card, frame int64) {
        if card.Locked {
            this.LockedChoiceField = card.Id
            this.LockedFrame = frame
        } else {
            this.SelectedField = card.Id
            this.SelectedFrame = frame
        }
}


func (this *GDCharacterSelector) Input(state *GDInstructionState, layer IGDGameLayer) {
layer = JavaDesktopDynamic(layer)

        var frame int64 = state.FrameIndex(); _ = frame
        if this.InputFrame == frame || this.Cards.IsEmpty() || !layer.IsVisible() {
            return
        }
        this.InputFrame = frame
        var hit int = state.TitleHit(layer, this.Bounds); _ = hit
        if hit == 0 || state.JustPressed("Left") || state.JustPressed("a") {
            this.FocusedField = (this.FocusedField + this.Cards.Size() - 1) % this.Cards.Size()
        } else if hit == 1 || state.JustPressed("Right") || state.JustPressed("d") {
            this.FocusedField = (this.FocusedField + 1) % this.Cards.Size()
        }
        if hit == 2 || state.JustPressed("Return") || state.JustPressed("Space") || state.JustPressed("NumpadReturn") {
            this.Confirm(Java_CollectionValue[*GDCharacterSelector_Card](this.Cards.Get(this.FocusedField)), frame)
        }
}


// throws Exception
func (this *GDCharacterSelector) Process(data *GDInstruction, layer IGDGameLayer, operation string) bool {
layer = JavaDesktopDynamic(layer)

        var frame int64 = data.State.FrameIndex(); _ = frame
        if ("WasItemSelected" == operation) || ("WasLockedItemChosen" == operation) {
            this.Input(data.State, layer)
            return func() bool { if ("WasItemSelected" == operation) { return this.SelectedFrame == frame }; return this.LockedFrame == frame }()
        }
        var id string = data.Text(data.P(1)); _ = id
        if ("AddItem" == operation) {
            this.Add(data.State, NewGDCharacterSelector_Card(id, data.Text(data.P(2)), data.Text(data.P(3)), data.Text(data.P(4))))
            return true
        }
        var index int = this.Find(id); _ = index
        if index < 0 {
            return false
        }
        var card *GDCharacterSelector_Card = Java_CollectionValue[*GDCharacterSelector_Card](this.Cards.Get(index)); _ = card
        switch operation {
            case "SetItemStats":
                for i := int(0); i < len(card.Stats); i++ {
                    card.Stats[i] = max(0, min(100, int(int64(math.Floor(float64(data.N(i + 2)) + 0.5)))))
                }
                break
            case "LockItem":
                card.Locked = strings.EqualFold("yes", data.P(2)) || strings.EqualFold("true", data.P(2))
                card.Price = int(data.N(3))
                break
            case "SelectItem":
                this.SelectedField = id
                this.FocusedField = index
                break
            case "FocusItem":
                this.FocusedField = index
                break
            case "ChooseItem":
                this.Confirm(card, frame)
                break
            case "IsItemLocked":
                return card.Locked
            default:
                return false
        }
        return true
}


func (this *GDCharacterSelector) Selected() string {
        return this.SelectedField
}


func (this *GDCharacterSelector) LockedChoice() string {
        return this.LockedChoiceField
}


func (this *GDCharacterSelector) Focused() string {
        return func() string { if this.Cards.IsEmpty() { return "" }; return Java_CollectionValue[*GDCharacterSelector_Card](this.Cards.Get(this.FocusedField)).Id }()
}


func GDCharacterSelector_Button(g IGraphics, bounds []int, index int, x int, y int, label string) {
g = JavaDesktopDynamic(g)

GDCharacterSelector_EnsureInitialized()

        var start int = 2 + index * 4; _ = start
        var left int = x + bounds[start]; _ = left
        var top int = y + bounds[start + 1]; _ = top
        var width int = bounds[start + 2]; _ = width
        var height int = bounds[start + 3]; _ = height
        GDSettingsDialog_Box(g, left, top, width, height, 0x3967a0)
        GDSettingsDialog_Center(g, label, left + width / 2, top + height / 2)
}


func (this *GDCharacterSelector) Paint(g IGraphics, x int, y int) {
g = JavaDesktopDynamic(g)

        if this.Cards.IsEmpty() {
            return
        }
        var original IFont = g.GetFont(); _ = original
        var color int = g.GetColor(); _ = color
        if tryControl1 := func() (tryControl1 int) {
            defer func() {
            g.SetFont(original)
            g.SetColor(color)
            }()
            var center int = x + this.Bounds[0] / 2; _ = center
            GDSettingsDialog_Box(g, x, y, this.Bounds[0], this.Bounds[1], 0x14263e)
            g.SetFont(Font_GetFont(Font_FACE_SYSTEM, Font_STYLE_BOLD, 32))
            GDSettingsDialog_Center(g, this.Labels[0], center, y + 66)
            for delta := int(-1); delta <= 1; delta++ {
                if max(delta, -(delta)) >= this.Cards.Size() {
                    continue
                }
                var card *GDCharacterSelector_Card = Java_CollectionValue[*GDCharacterSelector_Card](this.Cards.Get(Java_FloorMod(this.FocusedField + delta, this.Cards.Size()))); _ = card
                var mid int = center + delta * 258; _ = mid
                var top int = y + 128 + 28 * max(delta, -(delta)); _ = top
                var width int = func() int { if delta == 0 { return 268 }; return 190 }(); _ = width
                var height int = func() int { if delta == 0 { return 362 }; return 304 }(); _ = height
                GDSettingsDialog_Box(g, mid - width / 2 - 3, top - 3, width + 6, height + 6, func() int { if delta == 0 { return 0xe9c064 }; return 0x344869 }())
                GDSettingsDialog_Box(g, mid - width / 2, top, width, height, 0x223957)
                if len(card.Images) > 0 {
                    var image *GDWorldImage = card.Images[int(((time.Now().UnixMilli() / 120) % int64(len(card.Images))))]; _ = image
                    var size int = func() int { if delta == 0 { return 128 }; return 92 }(); _ = size
                    var imageWidth int = image.GetSource().GetWidth(); _ = imageWidth
                    var imageHeight int = image.GetSource().GetHeight(); _ = imageHeight
                    var largest int = max(1, max(imageWidth, imageHeight)); _ = largest
                    var w int = imageWidth * size / largest; _ = w
                    var h int = imageHeight * size / largest; _ = h
                    image.Draw(g, mid - w / 2, top + 20 + (size - h) / 2, 0, w, h)
                }
                g.SetFont(Font_GetFont(Font_FACE_SYSTEM, Font_STYLE_BOLD, 21))
                GDSettingsDialog_Center(g, card.Name, mid, top + height - 176)
                g.SetFont(Font_GetFont(Font_FACE_SYSTEM, Font_STYLE_PLAIN, 15))
                GDSettingsDialog_Center(g, card.Description, mid, top + height - 148)
                for i := int(0); i < len(card.Stats); i++ {
                    var row int = top + height - 112 + 27 * i; _ = row
                    var start int = mid - width / 2 + 82; _ = start
                    GDSettingsDialog_Center(g, this.Labels[i + 1], mid - width / 2 + 44, row)
                    GDSettingsDialog_Box(g, start, row - 5, width - 100, 10, 0x14263e)
                    GDSettingsDialog_Box(g, start, row - 5, (width - 100) * card.Stats[i] / 100, 10, 0x50d6bc)
                }
                if card.Locked || (this.SelectedField == card.Id) {
                    GDSettingsDialog_Center(g, func() string { if card.Locked { return this.Labels[6] + " " + JavaDesktopString(card.Price) }; return this.Labels[5] }(), mid, top + height - 24)
                }
            }
            g.SetFont(Font_GetFont(Font_FACE_SYSTEM, Font_STYLE_BOLD, 23))
            GDCharacterSelector_Button(g, this.Bounds, 0, x, y, "<")
            GDCharacterSelector_Button(g, this.Bounds, 1, x, y, ">")
            GDCharacterSelector_Button(g, this.Bounds, 2, x, y, func() string { if Java_CollectionValue[*GDCharacterSelector_Card](this.Cards.Get(this.FocusedField)).Locked { return this.Labels[6] }; return this.Labels[4] }())
            return
        }(); tryControl1 == 1 {
            return
        }
}

type GDCharacterSelector_Card struct {
    Id string
    Name string
    Description string
    Animation string
    Stats []int
    Images []*GDWorldImage
    Locked bool
    Price int
}


func (this *GDCharacterSelector_Card) initFields() {
        
        
        
        
        this.Stats = make([]int, 3)
        this.Images = make([]*GDWorldImage, 0)
        
        
}
    

    func NewGDCharacterSelector_Card(id string, name string, description string, animation string) *GDCharacterSelector_Card {
javaObject := new(GDCharacterSelector_Card)
 return JavaInit_NewGDCharacterSelector_Card(javaObject, javaObject, id, name, description, animation) }
func JavaInit_NewGDCharacterSelector_Card(this *GDCharacterSelector_Card, javaSelf any, id string, name string, description string, animation string) *GDCharacterSelector_Card {
GDCharacterSelector_EnsureInitialized()

        
        this.initFields()
            this.Id = id
            this.Name = name
            this.Description = description
            this.Animation = animation
        return this
    }


var GDCharacterSelector_classInit JavaClassInit
func GDCharacterSelector_EnsureInitialized() {
GDCharacterSelector_classInit.Ensure(func() {
GDCharacterSelector_EMPTY = NewGDCharacterSelector(make([]string, 0), make([]int, 0), make([][]string, 0))
})
}
func GDCharacterSelector_EMPTY_Access() **GDCharacterSelector { GDCharacterSelector_EnsureInitialized(); return &GDCharacterSelector_EMPTY }
