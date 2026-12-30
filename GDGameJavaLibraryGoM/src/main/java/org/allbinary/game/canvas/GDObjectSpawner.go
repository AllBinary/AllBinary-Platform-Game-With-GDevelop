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

// Native periodic ObjectSpawner behavior. Capacity is lifetime remaining, maximum is concurrently alive. 
type GDObjectSpawner struct {
    Children *ArrayList
    Maximum int
    OffsetX int
    OffsetY int
    Last int64
    Full bool
    Unlimited bool
    CapacityField int
    PeriodField float64
    Spawned bool
}


func (this *GDObjectSpawner) initFields() {
    this.Children = NewArrayList()
    
    
    
    
    
    
    
    
    
}

func NewGDObjectSpawner() *GDObjectSpawner {
javaObject := new(GDObjectSpawner)
 return JavaInit_NewGDObjectSpawner(javaObject, javaObject) }
func JavaInit_NewGDObjectSpawner(this *GDObjectSpawner, javaSelf any) *GDObjectSpawner {
    
    this.initFields()
    return this
}


func (this *GDObjectSpawner) Configure(period float64, capacity int, maximum int, offsetX int, offsetY int, unlimited bool) {
        this.PeriodField = period
        this.CapacityField = capacity
        this.Maximum = maximum
        this.OffsetX = offsetX
        this.OffsetY = offsetY
        this.Unlimited = unlimited
}


func (this *GDObjectSpawner) Capacity() int {
        return this.CapacityField
}


func (this *GDObjectSpawner) Period() float64 {
        return this.PeriodField
}


func (this *GDObjectSpawner) Active() int {
        return this.Children.Size()
}


// throws Exception
func (this *GDObjectSpawner) Spawn(state *GDInstructionState, owner IGDGameLayer, target *GDExtensionObjectList) {
owner = JavaDesktopDynamic(owner)

        this.Spawned = false
        var now int64 = state.SceneTime(); _ = now
        for i := int(this.Children.Size() - 1); i >= 0; i-- {
            var child IGDGameLayer = Java_CollectionValue[IGDGameLayer](this.Children.Get(i)); _ = child
            if child.IsDestroyed() || !target.Instances.Contains(child) {
                this.Children.Remove(i)
            }
        }
        if this.Maximum > 0 && this.Children.Size() >= this.Maximum {
            this.Full = true
            return
        }
        if this.Full || now < this.Last {
            this.Last = now
            this.Full = false
        }
        if (!this.Unlimited && this.CapacityField <= 0) || float64(now - this.Last) <= 1000.0 * this.PeriodField {
            return
        }
        var child IGDGameLayer = target.Create(state, owner.GDGameLayer_().GdObject.BoundingBoxCenterX() + this.OffsetX, owner.GDGameLayer_().GdObject.BoundingBoxCenterY() + this.OffsetY, owner.GDGameLayer_().GdObject.GDObject_().GdLayerName); _ = child
        child.GDGameLayer_().LinkedGDGameLayerList.Add(owner)
        owner.GDGameLayer_().LinkedGDGameLayerList.Add(child)
        this.Children.Add(child)
        if !this.Unlimited {
            this.CapacityField--
        }
        this.Last = now
        this.Spawned = true
}

