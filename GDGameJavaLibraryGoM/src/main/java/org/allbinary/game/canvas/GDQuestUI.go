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
    this := &GDQuestUI{}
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
        /* Otherwise - statement - ForEachStmt */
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
        this := &Task{}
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
        this := &GDQuestUI_Item{}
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

    var GDQuestUI_Panel_EMPTY *GDQuestUI_Panel = NewGDQuestUI_Panel(NewGDQuestUI(), "", "", "", 0, 0)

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
        this := &GDQuestUI_Panel{}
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
                /* Otherwise - statement - ForEachStmt */
            } else if ("PauseDialog" == this.Type) {
                if state.TitleHit(layer, []int{this.Width, this.Height, 0, 50, this.Width, this.Height - 50}) == 0 {
                    this.Show(state, false)
                }
            } else if this.Interactive {
                var slot int = 0; _ = slot
                /* Otherwise - statement - ForEachStmt */
            }
    }
    

    // throws Exception
    func (this *GDQuestUI_Panel) Process(data *GDInstruction, layer IGDGameLayer, op string) bool {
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
                        this.MarkerX = targets.Get(0).GdObject.CenterX()
                        this.MarkerY = targets.Get(0).GdObject.Y() - 16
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
                    /* Otherwise - statement - ForEachStmt */
                } else {
                    var row int = 0; _ = row
                    /* Otherwise - statement - ForEachStmt */
                }
                return
            }(); tryControl1 == 1 {
                return
            }
    }

