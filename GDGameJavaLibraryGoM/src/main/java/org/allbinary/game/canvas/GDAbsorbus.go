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

// Native implementation of the supplied Absorbus event functions. 
type GDAbsorbus struct {
}

var GDAbsorbus_REFERENCE_DIAMETER float32 = 124


func NewGDAbsorbus() *GDAbsorbus {
javaObject := new(GDAbsorbus)
 return JavaInit_NewGDAbsorbus(javaObject, javaObject) }
func JavaInit_NewGDAbsorbus(this *GDAbsorbus, javaSelf any) *GDAbsorbus {
    
    return this
}


func GDAbsorbus_Selected(candidates *ArrayList, picked []IGDGameLayer, slot int, newest bool) IGDGameLayer {
        if slot >= 0 && slot < len(picked) && candidates.Contains(picked[slot]) {
            return picked[slot]
        }
        for candidate := range Java_DesktopRange[IGDGameLayer](picked) { _ = candidate;
            if candidate != nil && candidates.Contains(candidate) {
                return candidate
            }
        }
        return Java_CollectionValue[IGDGameLayer](candidates.Get(func() int { if newest { return candidates.Size() - 1 }; return 0 }()))
}


// throws Exception
func GDAbsorbus_Execute(data *GDInstruction, action string, picked []IGDGameLayer, sourceSlot int, targetSlot int) bool {
        var place bool = (action == "Absorbus::PlaceImage"); _ = place
        var remove bool = (action == "Absorbus::RemoveWithImage"); _ = remove
        var sources *ArrayList = NewArrayList(); _ = sources
        var targets *ArrayList = NewArrayList(); _ = targets
        data.Collect(data.P(1), sources)
        data.Collect(data.P(func() int { if place || remove { return 2 }; return 3 }()), targets)
        if sources.IsEmpty() || targets.IsEmpty() {
            return false
        }
        var first IGDGameLayer = GDAbsorbus_Selected(sources, picked, sourceSlot, place); _ = first
        if first.IsDestroyed() {
            return false
        }
        if remove {
            var attached bool = false; _ = attached
            for image := range Java_DesktopRange[IGDGameLayer](targets) { _ = image;
                if !image.IsDestroyed() && data.State.Attached(image, first) {
                    image.SetDestroyed(true)
                    attached = true
                }
            }
            if attached {
                first.SetDestroyed(true)
            }
            return attached
        }
        var second IGDGameLayer = GDAbsorbus_Selected(targets, picked, targetSlot, place); _ = second
        if second == first || second.IsDestroyed() {
            return false
        }
        if place {
            var scale float32 = float32(first.GDGameLayer_().GdObject.GDObject_().Width) / GDAbsorbus_REFERENCE_DIAMETER; _ = scale
            second.GDGameLayer_().GdObject.GDObject_().ScaleX = scale
            second.GDGameLayer_().GdObject.GDObject_().ScaleY = scale
            second.SetScalable()
            GDAbsorbus_Center(second, first.GDGameLayer_().GdObject.CenterX(), first.GDGameLayer_().GdObject.CenterY())
            return true
        }
        var physics *GDPhysicsWorld = data.State.Physics(); _ = physics
        if !physics.Ready() {
            return false
        }
        var dx float64 = float64(second.GDGameLayer_().GdObject.CenterX() - first.GDGameLayer_().GdObject.CenterX()); _ = dx
        var dy float64 = float64(second.GDGameLayer_().GdObject.CenterY() - first.GDGameLayer_().GdObject.CenterY()); _ = dy
        var vx float64 = physics.Velocity(first, true).(float64); _ = vx
        var vy float64 = physics.Velocity(first, false).(float64); _ = vy
        var otherX float64 = physics.Velocity(second, true).(float64); _ = otherX
        var otherY float64 = physics.Velocity(second, false).(float64); _ = otherY
        if (action == "Absorbus::AreGoingNearer") {
            return dx * (vx - otherX) + dy * (vy - otherY) > 0.0
        }
        var diameter float64 = float64(first.GDGameLayer_().GdObject.GDObject_().Width); _ = diameter
        var other float64 = float64(second.GDGameLayer_().GdObject.GDObject_().Width); _ = other
        var reduced float64 = max(0.0, 2.0 * math.Hypot(float64(dx), float64(dy)) - diameter); _ = reduced
        if reduced >= other || diameter <= 0.0 {
            return false
        }
        var original float64 = diameter * diameter; _ = original
        var transferred float64 = other * other - reduced * reduced; _ = transferred
        var total float64 = original + transferred; _ = total
        GDAbsorbus_Resize(physics, first, int(int64(math.Floor(float64(math.Sqrt(float64(total))) + 0.5))))
        GDAbsorbus_Resize(physics, second, int(int64(math.Floor(float64(reduced) + 0.5))))
        physics.Velocity(first, (vx * original + otherX * transferred) / total, (vy * original + otherY * transferred) / total)
        return true
}


// throws Exception
func GDAbsorbus_Center(layer IGDGameLayer, x int, y int) {
layer = JavaDesktopDynamic(layer)

        layer.SetPosition(layer.GetXP() + x - layer.GDGameLayer_().GdObject.CenterX(), layer.GetYP() + y - layer.GDGameLayer_().GdObject.CenterY(), layer.GetZP())
        layer.UpdateGDObject(0)
}


// throws Exception
func GDAbsorbus_Resize(physics *GDPhysicsWorld, layer IGDGameLayer, size int) {
layer = JavaDesktopDynamic(layer)

        var anyType IGDObject = layer.GDGameLayer_().GdObject; _ = anyType
        var x int = anyType.CenterX(); _ = x
        var y int = anyType.CenterY(); _ = y
        anyType.GDObject_().ScaleX *= float32(size) / float32(max(1, anyType.GDObject_().Width))
        anyType.GDObject_().ScaleY *= float32(size) / float32(max(1, anyType.GDObject_().Height))
        anyType.UpdateSize(size, size)
        layer.UpdateSize()
        layer.SetScalable()
        GDAbsorbus_Center(layer, x, y)
        physics.ResizeCircle(layer, size)
}

