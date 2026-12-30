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

// Shared state of the objective, inventory and pause panels in a scene. 
type GDQuestUI struct {
    Items *JavaTypedMap[string, *GDQuestUI_Item]
    Enabled bool
}


func (this *GDQuestUI) initFields() {
    this.Items = NewJavaTypedMap[string, *GDQuestUI_Item]()
    
}

func NewGDQuestUI() *GDQuestUI {
javaObject := new(GDQuestUI)
 return JavaInit_NewGDQuestUI(javaObject, javaObject) }
func JavaInit_NewGDQuestUI(this *GDQuestUI, javaSelf any) *GDQuestUI {
GDQuestUI_EnsureInitialized()

    
    this.initFields()
    return this
}


func (this *GDQuestUI) Panel(type_ string, title string, inventory string, w int, h int) *GDQuestUI_Panel {
        this.Enabled = true
        return NewGDQuestUI_Panel(this, type_, title, inventory, w, h)
}


func (this *GDQuestUI) Reset() {
        this.Items.Clear()
        this.Enabled = false
}


// throws Exception
func (this *GDQuestUI) Quantity(data *GDInstruction, inventory string, id string, count int) {
        if !this.Items.ContainsKey(id) {
            this.Items.Put(id, NewGDQuestUI_Item(id, false))
        }
        var total int = max(0, count); _ = total
        this.Items.Get(id).Count = total
        data.Variables.Set(data.Scene, "Inventories." + inventory + "." + id + ".Count", total)
}


// throws Exception
func (this *GDQuestUI) Process(data *GDInstruction, instruction string) bool {
        if ("InventoryUI::DefineItem" == instruction) {
            this.Items.Put(data.Text(data.P(1)), NewGDQuestUI_Item(data.Text(data.P(2)), ("Consumable" == data.Text(data.P(5)))))
            return true
        }
        if ("Inventories::SetItemCount" == instruction) {
            this.Quantity(data, data.Text(data.P(3)), data.Text(data.P(4)), int(data.N(2)))
            return true
        }
        if ("InventoryUI::AddItems" == instruction) || ("Inventories::RemoveItem" == instruction) {
            var id string = data.Text(data.P(2)); _ = id
            var current int = func() int { if this.Items.ContainsKey(id) { return this.Items.Get(id).Count }; return 0 }(); _ = current
            this.Quantity(data, data.Text(data.P(1)), id, current + (func() int { if strings.HasSuffix(instruction, "RemoveItem") { return -1 }; return int(data.N(3)) }()))
            return true
        }
        if ("Inventories::SetIsItemEquipped" == instruction) {
            var item *GDQuestUI_Item = Java_CollectionValue[*GDQuestUI_Item](this.Items.Get(data.Text(data.P(2)))); _ = item
            if item == nil {
                return false
            }
            item.Equipped = strings.EqualFold("yes", data.P(3))
            return true
        }
        data.Collect(data.P(0), data.Selection)
        var accepted bool = false; _ = accepted
        var operation string = instruction[strings.LastIndex(instruction, string("::")) + 2:]; _ = operation
        for layer := range Java_DesktopRange[IGDGameLayer](data.Selection) { _ = layer;
            if layer.GDGameLayer_().QuestPanel != (*GDQuestUI_Panel_EMPTY_Access()) {
                accepted = accepted || (layer.GDGameLayer_().QuestPanel.Process(data, layer, operation))
            }
        }
        return accepted
}

type Task struct {
    Title string
    Target int
    Reward int
    Progress int
    Claimed bool
}


func (this *Task) initFields() {
        
        
        
        
        
}
    

    func NewTask(title string, target int, reward int) *Task {
javaObject := new(Task)
 return JavaInit_NewTask(javaObject, javaObject, title, target, reward) }
func JavaInit_NewTask(this *Task, javaSelf any, title string, target int, reward int) *Task {
        
        this.initFields()
            this.Title = title
            this.Target = max(1, target)
            this.Reward = reward
        return this
    }

type GDQuestUI_Item struct {
    Name string
    Consumable bool
    Count int
    Equipped bool
}


func (this *GDQuestUI_Item) initFields() {
        
        
        
        
}
    

    func NewGDQuestUI_Item(name string, consumable bool) *GDQuestUI_Item {
javaObject := new(GDQuestUI_Item)
 return JavaInit_NewGDQuestUI_Item(javaObject, javaObject, name, consumable) }
func JavaInit_NewGDQuestUI_Item(this *GDQuestUI_Item, javaSelf any, name string, consumable bool) *GDQuestUI_Item {
GDQuestUI_EnsureInitialized()

        
        this.initFields()
            this.Name = name
            this.Consumable = consumable
        return this
    }

type GDQuestUI_Panel struct {
    Ui *GDQuestUI
    Type string
    Title string
    Inventory string
    Width int
    Height int
    Tasks *JavaTypedMap[string, *Task]
    Opened bool
    Interactive bool
    Closed int64
    Used int64
    Claimed int64
    Sampled int64
    Banner string
    Until int64
    PreviousScale float64
    MarkerX int
    MarkerY int
    Pointing bool
}

    var GDQuestUI_Panel_EMPTY *GDQuestUI_Panel 

func (this *GDQuestUI_Panel) initFields() {
        
        
        
        
        
        
        this.Tasks = NewJavaTypedMap[string, *Task]()
        
        this.Interactive = true
        this.Closed = int64(-1)
        this.Used = int64(-1)
        this.Claimed = int64(-1)
        this.Sampled = int64(-1)
        this.Banner = ""
        
        this.PreviousScale = 1.0
        
        
        
}
    

    func NewGDQuestUI_Panel(ui *GDQuestUI, type_ string, title string, inventory string, width int, height int) *GDQuestUI_Panel {
javaObject := new(GDQuestUI_Panel)
 return JavaInit_NewGDQuestUI_Panel(javaObject, javaObject, ui, type_, title, inventory, width, height) }
func JavaInit_NewGDQuestUI_Panel(this *GDQuestUI_Panel, javaSelf any, ui *GDQuestUI, type_ string, title string, inventory string, width int, height int) *GDQuestUI_Panel {
GDQuestUI_EnsureInitialized()

        
        this.initFields()
            this.Ui = ui
            this.Type = type_
            this.Title = title
            this.Inventory = inventory
            this.Width = width
            this.Height = height
        return this
    }
    

    func (this *GDQuestUI_Panel) Show(state *GDInstructionState, open bool) {
            if this.Opened == open {
                return
            }
            if ("PauseDialog" == this.Type) {
                if open {
                    this.PreviousScale = state.TimeScale
                }
                state.TimeScale = func() float64 { if open { return 0.0 }; return this.PreviousScale }()
            }
            this.Opened = open
            if !open {
                this.Closed = state.FrameIndex()
            }
    }
    

    // throws Exception
    func (this *GDQuestUI_Panel) Input(data *GDInstruction, layer IGDGameLayer) {
layer = JavaDesktopDynamic(layer)

            var state *GDInstructionState = data.State; _ = state
            var frame int64 = state.FrameIndex(); _ = frame
            if frame == this.Sampled {
                return
            }
            this.Sampled = frame
            if this.Opened && state.JustPressed("Escape") && !("PauseDialog" == this.Type) {
                this.Show(state, false)
            }
            if !this.Opened && !("InventoryBar" == this.Type) {
                return
            }
            if ("MissionsDialog" == this.Type) {
                var row int = 0; _ = row
                for task := range Java_DesktopRange[*Task](this.Tasks.Values()) { _ = task;
                    if !task.Claimed && task.Progress >= task.Target && state.TitleHit(layer, []int{this.Width, this.Height, 12, 54 + row * 44, this.Width - 24, 40}) == 0 {
                        this.Claimed = frame
                        task.Claimed = true
                        data.Variables.Set(layer.GDGameLayer_().GdObject, "ClaimedAmount", task.Reward)
                    }
                    row++
                }
            } else if ("PauseDialog" == this.Type) {
                if state.TitleHit(layer, []int{this.Width, this.Height, 0, 50, this.Width, this.Height - 50}) == 0 {
                    this.Show(state, false)
                }
            } else if this.Interactive {
                var slot int = 0; _ = slot
                for key := range Java_DesktopRange[string](this.Ui.Items.KeySet()) { _ = key;
                    var item *GDQuestUI_Item = Java_CollectionValue[*GDQuestUI_Item](this.Ui.Items.Get(key)); _ = item
                    if item.Count < 1 {
                        continue
                    }
                    var bar bool = ("InventoryBar" == this.Type); _ = bar
                    var x int = func() int { if bar { return slot * 84 }; return 12 }(); _ = x
                    var y int = func() int { if bar { return 8 }; return 54 + slot * 44 }(); _ = y
                    var w int = func() int { if bar { return 80 }; return this.Width - 24 }(); _ = w
                    if item.Consumable && (state.JustPressed("Num" + JavaDesktopString((slot + 1))) || state.TitleHit(layer, []int{this.Width, this.Height, x, y, w, func() int { if bar { return 88 }; return 40 }()}) == 0) {
                        this.Ui.Quantity(data, this.Inventory, key, item.Count - 1)
                        this.Used = frame
                        break
                    }
                    slot++
                }
            }
    }
    

    // throws Exception
    func (this *GDQuestUI_Panel) Process(data *GDInstruction, layer IGDGameLayer, op string) bool {
layer = JavaDesktopDynamic(layer)

            var state *GDInstructionState = data.State; _ = state
            this.Input(data, layer)
            switch op {
                case "IsOpen":
                    return this.Opened
                case "WasClosed":
                    return this.Closed == state.FrameIndex()
                case "WasItemUsed":
                    return this.Used == state.FrameIndex()
                case "WasRewardClaimed":
                    return this.Claimed == state.FrameIndex()
                case "Toggle":
                    this.Show(state, !this.Opened)
                    break
                case "Open":
                    this.Show(state, true)
                    break
                case "Close":
                    this.Show(state, false)
                    break
                case "SetInteractive":
                    this.Interactive = strings.EqualFold("yes", data.P(1))
                    break
                case "StartMission":
                    this.Banner = data.Text(data.P(1)) + "  -  " + data.Text(data.P(2))
                    this.Until = time.Now().UnixMilli() + 4000
                    break
                case "CompleteMission":
                    this.Banner = "Mission complete!"
                    this.Until = time.Now().UnixMilli() + 4000
                    break
                case "AddMission", "AddObjective":
                    var mission bool = (op == "AddMission"); _ = mission
                    this.Tasks.Put(data.Text(data.P(1)), NewTask(data.Text(data.P(2)), int(data.N(func() int { if mission { return 4 }; return 3 }())), func() int { if mission { return int(data.N(5)) }; return 0 }()))
                    break
                case "AddObjectiveProgress", "CompleteObjective", "SetMissionProgress", "AddMissionProgress":
                    var task *Task = Java_CollectionValue[*Task](this.Tasks.Get(data.Text(data.P(1)))); _ = task
                    if task == nil {
                        return false
                    }
                    if (op == "CompleteObjective") {
                        task.Progress = task.Target
                    } else if (op == "SetMissionProgress") {
                        task.Progress = int(data.N(2))
                    } else {
                        task.Progress += int(data.N(2))
                    }
                    break
                case "PointToObject":
                    var targets *ArrayList = NewArrayList(); _ = targets
                    data.Collect(data.P(2), targets)
                    this.Pointing = !targets.IsEmpty()
                    if this.Pointing {
                        this.MarkerX = Java_CollectionValue[IGDGameLayer](targets.Get(0)).GDGameLayer_().GdObject.CenterX()
                        this.MarkerY = Java_CollectionValue[IGDGameLayer](targets.Get(0)).GDGameLayer_().GdObject.Y() - 16
                    }
                    break
                case "ClearTarget":
                    this.Pointing = false
                    break
                default:
                    return false
            }
            return true
    }
    

    func (this *GDQuestUI_Panel) Paint(graphics IGraphics, x int, y int) {
graphics = JavaDesktopDynamic(graphics)

            if strings.HasSuffix(this.Type, "Dialog") && !this.Opened {
                return
            }
            var oldFont IFont = graphics.GetFont(); _ = oldFont
            var oldColor int = graphics.GetColor(); _ = oldColor
            if tryControl1 := func() (tryControl1 int) {
                defer func() {
                graphics.SetFont(oldFont)
                graphics.SetColor(oldColor)
                }()
                graphics.SetFont(Font_GetFont(Font_FACE_SYSTEM, Font_STYLE_BOLD, 16))
                if (this.Type == "ObjectiveMarker") {
                    if this.Pointing {
                        GDSettingsDialog_Center(graphics, "V", this.MarkerX, this.MarkerY)
                    }
                    tryControl1 = 1; return
                }
                if (this.Type == "MissionBanner") {
                    if time.Now().UnixMilli() < this.Until {
                        GDSettingsDialog_Box(graphics, x, y, this.Width, 46, 0x263e5b)
                        GDSettingsDialog_Center(graphics, this.Banner, x + this.Width / 2, y + 23)
                    }
                    tryControl1 = 1; return
                }
                GDSettingsDialog_Box(graphics, x, y, this.Width, this.Height, 0x162840)
                GDSettingsDialog_Center(graphics, this.Title, x + this.Width / 2, y + 18)
                if (this.Type == "PauseDialog") {
                    GDSettingsDialog_Center(graphics, "Resume", x + this.Width / 2, y + this.Height / 2)
                } else if strings.HasPrefix(this.Type, "Inventory") {
                    var slot int = 0; _ = slot
                    for item := range Java_DesktopRange[*GDQuestUI_Item](this.Ui.Items.Values()) { _ = item;
                        if item.Count < 1 {
                            continue
                        }
                        var bar bool = (this.Type == "InventoryBar"); _ = bar
                        var left int = func() int { if bar { return x + slot * 84 + 2 }; return x + 12 }(); _ = left
                        var top int = func() int { if bar { return y + 10 }; return y + 54 + slot * 44 }(); _ = top
                        var w int = func() int { if bar { return 80 }; return this.Width - 24 }(); _ = w
                        GDSettingsDialog_Box(graphics, left, top, w, func() int { if bar { return 86 }; return 40 }(), func() int { if item.Equipped { return 0x236e72 }; return 0x34516c }())
                        GDSettingsDialog_Center(graphics, item.Name, left + w / 2, top + (func() int { if bar { return 26 }; return 20 }()))
                        if bar {
                            GDSettingsDialog_Center(graphics, "x" + JavaDesktopString(item.Count), left + w / 2, top + 60)
                        }
                        slot++
                    }
                } else {
                    var row int = 0; _ = row
                    for task := range Java_DesktopRange[*Task](this.Tasks.Values()) { _ = task;
                        var progress string = JavaDesktopString(min(task.Progress, task.Target)) + " / " + JavaDesktopString(task.Target); _ = progress
                        var done bool = task.Progress >= task.Target; _ = done
                        var claim bool = !task.Claimed && done && task.Reward > 0; _ = claim
                        GDSettingsDialog_Text(graphics, task.Title + "   " + JavaDesktopString((func() string { if claim { return "Claim " + JavaDesktopString(task.Reward) }; return progress }())), x + 15, y + (func() int { if this.Opened { return 74 + 44 * row }; return 45 + 25 * row }()), func() int { if done { return 0x8ce6aa }; return 0xe4edf4 }())
                        row++
                    }
                }
                return
            }(); tryControl1 == 1 {
                return
            }
    }


var GDQuestUI_classInit JavaClassInit
func GDQuestUI_EnsureInitialized() {
GDQuestUI_classInit.Ensure(func() {
GDQuestUI_Panel_EMPTY = NewGDQuestUI_Panel(NewGDQuestUI(), "", "", "", 0, 0)
})
}
func GDQuestUI_Panel_EMPTY_Access() **GDQuestUI_Panel { GDQuestUI_EnsureInitialized(); return &GDQuestUI_Panel_EMPTY }
