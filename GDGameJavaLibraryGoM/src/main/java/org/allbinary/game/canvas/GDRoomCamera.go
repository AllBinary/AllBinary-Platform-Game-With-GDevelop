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

// State for the RoomBasedCameraMovement extension in one scene. 
type GDRoomCamera struct {
    Active *ArrayList
    CenterX float64
    CenterY float64
    Changed bool
    Moving bool
    Zooming bool
}


func (this *GDRoomCamera) initFields() {
    this.Active = NewArrayList()
    
    
    
    
    
}

func NewGDRoomCamera() *GDRoomCamera {
    this := &GDRoomCamera{}
    this.initFields()
    return this
}


func (this *GDRoomCamera) Reset() {
        this.Active.Clear()
        this.Changed = false
        this.Moving = false
        this.Zooming = false
}


func GDRoomCamera_Target(position float64, start int, size int, view int, margin float64) float64 {
        if float64(size) + 2.0 * margin <= float64(view) {
            return float64(start) + float64(size) * 0.5
        }
        return float64(max(float64(start) - margin + float64(view) * 0.5, float64(min(position, float64(start + size) + margin - float64(view) * 0.5))))
}


// throws Exception
func (this *GDRoomCamera) Follow(state *GDInstructionState, rooms *ArrayList, trigger *GDObject, camera string, speed float64, maxZoom float64, minZoom float64, margin float64, width int, height int) {
        this.Changed = false
        this.Moving = false
        this.Zooming = false
        var x int = trigger.CenterX(); _ = x
        var y int = trigger.CenterY(); _ = y
        /* Otherwise - statement - ForEachStmt */
}

