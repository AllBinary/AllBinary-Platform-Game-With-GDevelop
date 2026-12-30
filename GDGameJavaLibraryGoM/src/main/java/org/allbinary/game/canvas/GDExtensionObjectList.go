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
    Objects IGDObjectFactory
    Layers IGDGameLayerFactory
    Width int
    Height int
    Scale float32
    Instances IBasicArrayList
    Sequence int
}


func (this *GDExtensionObjectList) initFields() {
    
    
    
    
    
    
    
    
    
}


func NewGDExtensionObjectList(layout int, name string, objects IGDObjectFactory, layers IGDGameLayerFactory, instances IBasicArrayList, width int, height int, scale float32) *GDExtensionObjectList {
instances = JavaDesktopDynamic(instances)

objects = JavaDesktopDynamic(objects)

layers = JavaDesktopDynamic(layers)

javaObject := new(GDExtensionObjectList)
 return JavaInit_NewGDExtensionObjectList(javaObject, javaObject, layout, name, objects, layers, instances, width, height, scale) }
func JavaInit_NewGDExtensionObjectList(this *GDExtensionObjectList, javaSelf any, layout int, name string, objects IGDObjectFactory, layers IGDGameLayerFactory, instances IBasicArrayList, width int, height int, scale float32) *GDExtensionObjectList {
instances = JavaDesktopDynamic(instances)

objects = JavaDesktopDynamic(objects)

layers = JavaDesktopDynamic(layers)

    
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
                var item IGDGameLayer = this.Create(state, int((x + float64(column) * stepX)), int((y + float64(row) * stepY)), layer); _ = item
                state.Variables.Set(item.GDGameLayer_().GdObject, "RowID", row + 1)
                state.Variables.Set(item.GDGameLayer_().GdObject, "ColumnID", column + 1)
                state.Variables.Set(item.GDGameLayer_().GdObject, "CreationID", Java_PreIncrement(&creation))
                state.Variables.Set(item.GDGameLayer_().GdObject, "BatchID", batch)
                if depth != 0 {
                    item.GDGameLayer_().GdObject.GDObject_().ZOrder = item.GDGameLayer_().GdObject.GDObject_().PlacementDepthBase + depth
                    item.MoveDXYZ(0, 0, item.GDGameLayer_().GdObject.GDObject_().ZOrder - item.GetZP())
                    state.UpdateDepth(item)
                }
            }
        }
}


// throws Exception
func (this *GDExtensionObjectList) Fill(state *GDInstructionState, target IGDObject, rowSpacing float64, columnSpacing float64, layer string, depth int) {
target = JavaDesktopDynamic(target)

        var stepX float64 = float64(this.Width) + columnSpacing; _ = stepX
        var stepY float64 = float64(this.Height) + rowSpacing; _ = stepY
        if stepX <= 0.0 || stepY <= 0.0 {
            return
        }
        var columns int = int(math.Floor(float64(float64(target.GDObject_().Width) / stepX))); _ = columns
        var rows int = int(math.Floor(float64(float64(target.GDObject_().Height) / stepY))); _ = rows
        for row := int(0); row < rows; row++ {
            for column := int(0); column < columns; column++ {
                var item IGDGameLayer = this.Create(state, target.X() + int((float64(column) * stepX)), target.Y() + int((float64(row) * stepY)), layer); _ = item
                item.GDGameLayer_().GdObject.GDObject_().ZOrder = item.GDGameLayer_().GdObject.GDObject_().PlacementDepthBase + depth
                item.MoveDXYZ(0, 0, item.GDGameLayer_().GdObject.GDObject_().ZOrder - item.GetZP())
                state.UpdateDepth(item)
            }
        }
}


// throws Exception
func (this *GDExtensionObjectList) Create(state *GDInstructionState, x int, y int, layer string) IGDGameLayer {
        return this.CreateSized(state, x, y, layer, this.Width, this.Height, (*GDObject_NO_SHARED_FRAME_Access()))
}


// throws Exception
func (this *GDExtensionObjectList) CreateSized(state *GDInstructionState, x int, y int, layer string, width int, height int, frame []*GDWorldImage) IGDGameLayer {
        var anyType IGDObject = this.Objects.Get(width, height, this.Name); _ = anyType
        anyType.GDObject_().SharedFrame = frame
        anyType.Set("", x, y, state.CreationDepth(layer))
        anyType.GDObject_().GdLayerName = layer
        anyType.GDObject_().PlacementDepthBase = state.LayerDepthOffset(layer)
        var instance IGDGameLayer = this.Layers.Create(this.Layout, this.Name + "_extension_" + JavaDesktopString(Java_PostIncrement(&this.Sequence)), anyType, this.Scale, this.Scale, (*GDConditionWithGroupActions_NULL_GD_CONDITION_WITH_GROUP_ACTIONS_Access())); _ = instance
        instance.SetAllBinaryGameLayerManager(state.LayerManager)
        instance.UpdateGDObject(0)
        this.Instances.Add(instance)
        state.LayerManager.Insert(instance)
        return instance
}

