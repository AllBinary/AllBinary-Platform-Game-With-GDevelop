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
    this := &GDInstanceSelection{}
    this.initFields()
    return this
}


func (this *GDInstanceSelection) Reset() {
        this.Members.Clear()
}


func (this *GDInstanceSelection) Include(layer IGDGameLayer) {
        this.Members.Put(layer, true)
}


func (this *GDInstanceSelection) Includes(layer IGDGameLayer) bool {
        return Java_Equals(true, this.Members.Get(layer))
}


func (this *GDInstanceSelection) Consider(layer IGDGameLayer) {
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
        /* Otherwise - statement - ForEachStmt */
        if live == 0 {
            return false
        }
        var index int = random.NextInt(live); _ = index
        /* Otherwise - statement - ForEachStmt */
        return false
}


// throws Exception
func (this *GDInstanceSelection) Facing(subjects *ArrayList, targets *ArrayList, tolerance float64, inverted bool) bool {
        var matched bool = false; _ = matched
        if !inverted {
            /* Otherwise - statement - ForEachStmt */
        }
        /* Otherwise - statement - ForEachStmt */
        return matched
}

