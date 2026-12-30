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

// Picks are scoped by the generated condition/action IDs, including parent event picks. 
type GDInstanceSelection struct {
    Members *JavaTypedMap[IGDGameLayer, bool]
}


func (this *GDInstanceSelection) initFields() {
    this.Members = NewJavaTypedMap[IGDGameLayer, bool]()
}

func NewGDInstanceSelection() *GDInstanceSelection {
javaObject := new(GDInstanceSelection)
 return JavaInit_NewGDInstanceSelection(javaObject, javaObject) }
func JavaInit_NewGDInstanceSelection(this *GDInstanceSelection, javaSelf any) *GDInstanceSelection {
    
    this.initFields()
    return this
}


func (this *GDInstanceSelection) Reset() {
        this.Members.Clear()
}


func (this *GDInstanceSelection) Include(layer IGDGameLayer) {
layer = JavaDesktopDynamic(layer)

        this.Members.Put(layer, true)
}


func (this *GDInstanceSelection) Includes(layer IGDGameLayer) bool {
layer = JavaDesktopDynamic(layer)

        return Java_Equals(true, this.Members.Get(layer))
}


func (this *GDInstanceSelection) Consider(layer IGDGameLayer) {
layer = JavaDesktopDynamic(layer)

        if !this.Members.ContainsKey(layer) {
            this.Members.Put(layer, false)
        }
}


func (this *GDInstanceSelection) Restrict(layers *ArrayList) {
        for i := int(layers.Size() - 1); i >= 0; i-- {
            var layer IGDGameLayer = Java_CollectionValue[IGDGameLayer](layers.Get(i)); _ = layer
            if Java_Equals(false, this.Members.Get(layer)) {
                layers.Remove(i)
            }
        }
}


// throws Exception
func (this *GDInstanceSelection) Choose(layers *ArrayList, random *Random) bool {
        var live int = 0; _ = live
        for layer := range Java_DesktopRange[IGDGameLayer](layers) { _ = layer;
            this.Consider(layer)
            if !layer.IsDestroyed() {
                live++
            }
        }
        if live == 0 {
            return false
        }
        var index int = random.NextInt(live); _ = index
        for layer := range Java_DesktopRange[IGDGameLayer](layers) { _ = layer;
            if !layer.IsDestroyed() && Java_PostDecrement(&index) == 0 {
                this.Include(layer)
                return true
            }
        }
        return false
}


// throws Exception
func (this *GDInstanceSelection) Facing(subjects *ArrayList, targets *ArrayList, tolerance float64, inverted bool) bool {
        var matched bool = false; _ = matched
        if !inverted {
            for layer := range Java_DesktopRange[IGDGameLayer](targets) { _ = layer;
                this.Consider(layer)
            }
        }
        for first := range Java_DesktopRange[IGDGameLayer](subjects) { _ = first;
            this.Consider(first)
            if first.IsDestroyed() {
                continue
            }
            var subject IGDObject = first.GDGameLayer_().GdObject; _ = subject
            var x float64 = float64(subject.X()) + float64(subject.GDObject_().Width) * 0.5; _ = x
            var y float64 = float64(subject.Y()) + float64(subject.GDObject_().Height) * 0.5; _ = y
            var any_ bool = false; _ = any_
            for second := range Java_DesktopRange[IGDGameLayer](targets) { _ = second;
                if first == second || second.IsDestroyed() {
                    continue
                }
                var target IGDObject = second.GDGameLayer_().GdObject; _ = target
                var dx float64 = float64(target.X()) + float64(target.GDObject_().Width) * 0.5 - x; _ = dx
                var dy float64 = float64(target.Y()) + float64(target.GDObject_().Height) * 0.5 - y; _ = dy
                var angle float64 = (float64(math.Atan2(float64(dy), float64(dx))) * 180 / math.Pi); _ = angle
                var delta float64 = math.Remainder(float64(float64(subject.Angle()) - angle), float64(360.0)); _ = delta
                if max(delta, -(delta)) <= tolerance * 0.5 {
                    any_ = true
                    if !inverted {
                        this.Include(second)
                    }
                }
            }
            if any_ != inverted {
                this.Include(first)
                matched = true
            }
        }
        return matched
}

