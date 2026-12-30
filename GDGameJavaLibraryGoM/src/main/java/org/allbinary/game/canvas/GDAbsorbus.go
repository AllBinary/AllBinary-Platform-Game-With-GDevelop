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
    this := &GDAbsorbus{}
    return this
}


func GDAbsorbus_Selected(candidates *ArrayList, picked []*GDGameLayer, slot int, newest bool) *GDGameLayer {
        if slot >= 0 && slot < len(picked) && candidates.Contains(picked[slot]) {
            return picked[slot]
        }
        /* Otherwise - statement - ForEachStmt */
        return candidates.Get(func() int { if newest { return candidates.Size() - 1 }; return 0 }())
}


// throws Exception
func GDAbsorbus_Execute(data *GDInstruction, action string, picked []*GDGameLayer, sourceSlot int, targetSlot int) bool {
        var place bool = (action == "Absorbus::PlaceImage"); _ = place
        var remove bool = (action == "Absorbus::RemoveWithImage"); _ = remove
        var sources *ArrayList = NewArrayList(); _ = sources
        var targets *ArrayList = NewArrayList(); _ = targets
        data.Collect(data.P(1), sources)
        data.Collect(data.P(func() int { if place || remove { return 2 }; return 3 }()), targets)
        if sources.IsEmpty() || targets.IsEmpty() {
            return false
        }
        var first *GDGameLayer = GDAbsorbus_Selected(sources, picked, sourceSlot, place); _ = first
        if first.IsDestroyed() {
            return false
        }
        if remove {
            var attached bool = false; _ = attached
            /* Otherwise - statement - ForEachStmt */
            if attached {
                first.SetDestroyed(true)
            }
            return attached
        }
        var second *GDGameLayer = GDAbsorbus_Selected(targets, picked, targetSlot, place); _ = second
        if second == first || second.IsDestroyed() {
            return false
        }
        if place {
            var scale float32 = first.GdObject.Width / GDAbsorbus_REFERENCE_DIAMETER; _ = scale
            second.GdObject.ScaleX = scale
            second.GdObject.ScaleY = scale
            second.SetScalable()
            GDAbsorbus_Center(second, first.GdObject.CenterX(), first.GdObject.CenterY())
            return true
        }
        var physics *GDPhysicsWorld = data.State.Physics(); _ = physics
        if !physics.Ready() {
            return false
        }
        var dx float64 = second.GdObject.CenterX() - first.GdObject.CenterX(); _ = dx
        var dy float64 = second.GdObject.CenterY() - first.GdObject.CenterY(); _ = dy
        var vx float64 = physics.Velocity(first, true); _ = vx
        var vy float64 = physics.Velocity(first, false); _ = vy
        var otherX float64 = physics.Velocity(second, true); _ = otherX
        var otherY float64 = physics.Velocity(second, false); _ = otherY
        if (action == "Absorbus::AreGoingNearer") {
            return dx * (vx - otherX) + dy * (vy - otherY) > 0.0
        }
        var diameter float64 = float64(first.GdObject.Width); _ = diameter
        var other float64 = float64(second.GdObject.Width); _ = other
        var reduced float64 = float64(max(0.0, 2.0 * math.Hypot(float64(dx), float64(dy)) - diameter)); _ = reduced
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
func GDAbsorbus_Center(layer *GDGameLayer, x int, y int) {
        layer.SetPosition(layer.GetXP() + x - layer.GdObject.CenterX(), layer.GetYP() + y - layer.GdObject.CenterY(), layer.GetZP())
        layer.UpdateGDObject(0)
}


// throws Exception
func GDAbsorbus_Resize(physics *GDPhysicsWorld, layer *GDGameLayer, size int) {
        var anyType *GDObject = layer.GdObject; _ = anyType
        var x int = anyType.CenterX(); _ = x
        var y int = anyType.CenterY(); _ = y
        anyType.ScaleX *= float32(size) / float32(max(1, anyType.Width))
        anyType.ScaleY *= float32(size) / float32(max(1, anyType.Height))
        anyType.UpdateSize(size, size)
        layer.UpdateSize()
        layer.SetScalable()
        GDAbsorbus_Center(layer, x, y)
        physics.ResizeCircle(layer, size)
}

