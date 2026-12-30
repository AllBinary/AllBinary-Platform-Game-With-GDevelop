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

// Creation bindings for an object-list parameter, including when the live list is empty. 
type GDExtensionObjectList struct {
    Layout int
    Name string
    Objects *GDObjectFactory
    Layers *GDGameLayerFactory
    Width int
    Height int
    Scale float32
    Instances IBasicArrayList
    Sequence int
}


func (this *GDExtensionObjectList) initFields() {
    
    
    
    
    
    
    
    
    
}


func NewGDExtensionObjectList(layout int, name string, objects *GDObjectFactory, layers *GDGameLayerFactory, instances IBasicArrayList, width int, height int, scale float32) *GDExtensionObjectList {
    this := &GDExtensionObjectList{}
    this.initFields()
        this.Layout = layout
        this.Name = name
        this.Objects = objects
        this.Layers = layers
        this.Instances = instances
        this.Width = width
        this.Height = height
        this.Scale = scale
        this.Sequence = instances.Size()
    return this
}


// throws Exception
func (this *GDExtensionObjectList) CreateGrid(state *GDInstructionState, rows int, columns int, x float64, y float64, rowSpacing float64, columnSpacing float64, batch string, layer string, depth int) {
        var stepX float64 = float64(this.Width) + columnSpacing; _ = stepX
        var stepY float64 = float64(this.Height) + rowSpacing; _ = stepY
        var creation int = 0; _ = creation
        for row := int(0); row < rows; row++ {
            for column := int(0); column < columns; column++ {
                var item *GDGameLayer = this.Create(state, int((x + float64(column) * stepX)), int((y + float64(row) * stepY)), layer); _ = item
                state.Variables.Set(item.GdObject, "RowID", row + 1)
                state.Variables.Set(item.GdObject, "ColumnID", column + 1)
                state.Variables.Set(item.GdObject, "CreationID", Java_PreIncrement(&creation))
                state.Variables.Set(item.GdObject, "BatchID", batch)
                if depth != 0 {
                    item.GdObject.ZOrder = item.GdObject.PlacementDepthBase + depth
                    item.MoveDXYZ(0, 0, item.GdObject.ZOrder - item.GetZP())
                    state.UpdateDepth(item)
                }
            }
        }
}


// throws Exception
func (this *GDExtensionObjectList) Fill(state *GDInstructionState, target *GDObject, rowSpacing float64, columnSpacing float64, layer string, depth int) {
        var stepX float64 = float64(this.Width) + columnSpacing; _ = stepX
        var stepY float64 = float64(this.Height) + rowSpacing; _ = stepY
        if stepX <= 0.0 || stepY <= 0.0 {
            return
        }
        var columns int = int(math.Floor(float64(target.Width / stepX))); _ = columns
        var rows int = int(math.Floor(float64(target.Height / stepY))); _ = rows
        for row := int(0); row < rows; row++ {
            for column := int(0); column < columns; column++ {
                var item *GDGameLayer = this.Create(state, target.X() + int((float64(column) * stepX)), target.Y() + int((float64(row) * stepY)), layer); _ = item
                item.GdObject.ZOrder = item.GdObject.PlacementDepthBase + depth
                item.MoveDXYZ(0, 0, item.GdObject.ZOrder - item.GetZP())
                state.UpdateDepth(item)
            }
        }
}


// throws Exception
func (this *GDExtensionObjectList) Create(state *GDInstructionState, x int, y int, layer string) *GDGameLayer {
        return this.CreateSized(state, x, y, layer, this.Width, this.Height, GDObject_NO_SHARED_FRAME)
}


// throws Exception
func (this *GDExtensionObjectList) CreateSized(state *GDInstructionState, x int, y int, layer string, width int, height int, frame []*GDWorldImage) *GDGameLayer {
        var anyType *GDObject = this.Objects.Get(width, height, this.Name); _ = anyType
        anyType.SharedFrame = frame
        anyType.Set("", x, y, state.CreationDepth(layer))
        anyType.GdLayerName = layer
        anyType.PlacementDepthBase = state.LayerDepthOffset(layer)
        var instance *GDGameLayer = this.Layers.Create(this.Layout, this.Name + "_extension_" + fmt.Sprint(Java_PostIncrement(&this.Sequence)), anyType, this.Scale, this.Scale, GDConditionWithGroupActions_NULL_GD_CONDITION_WITH_GROUP_ACTIONS); _ = instance
        instance.SetAllBinaryGameLayerManager(state.LayerManager)
        instance.UpdateGDObject(0)
        this.Instances.Add(instance)
        state.LayerManager.Insert(instance)
        return instance
}

