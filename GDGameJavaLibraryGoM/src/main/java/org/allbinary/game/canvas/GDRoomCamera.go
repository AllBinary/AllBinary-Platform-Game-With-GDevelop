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
javaObject := new(GDRoomCamera)
 return JavaInit_NewGDRoomCamera(javaObject, javaObject) }
func JavaInit_NewGDRoomCamera(this *GDRoomCamera, javaSelf any) *GDRoomCamera {
    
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
        return max(float64(start) - margin + float64(view) * 0.5, min(position, float64(start + size) + margin - float64(view) * 0.5))
}


// throws Exception
func (this *GDRoomCamera) Follow(state *GDInstructionState, rooms *ArrayList, trigger IGDObject, camera string, speed float64, maxZoom float64, minZoom float64, margin float64, width int, height int) {
trigger = JavaDesktopDynamic(trigger)

        this.Changed = false
        this.Moving = false
        this.Zooming = false
        var x int = trigger.CenterX(); _ = x
        var y int = trigger.CenterY(); _ = y
        for layer := range Java_DesktopRange[IGDGameLayer](rooms) { _ = layer;
            var room IGDObject = layer.GDGameLayer_().GdObject; _ = room
            if layer.IsDestroyed() || x < room.X() || x >= room.X() + room.GDObject_().Width || y < room.Y() || y >= room.Y() + room.GDObject_().Height {
                continue
            }
            if this.Active.IsEmpty() {
                this.CenterX = float64(state.CameraLeft(camera)) + float64(width) * 0.5
                this.CenterY = float64(state.CameraTop(camera)) + float64(height) * 0.5
            } else if Java_CollectionValue[IGDGameLayer](this.Active.Get(0)) != layer {
                this.Changed = true
            }
            this.Active.Clear()
            this.Active.Add(layer)
            var goalX float64 = GDRoomCamera_Target(float64(x), room.X(), room.GDObject_().Width, width, margin); _ = goalX
            var goalY float64 = GDRoomCamera_Target(float64(y), room.Y(), room.GDObject_().Height, height, margin); _ = goalY
            var fit float64 = min(float64(width) / (float64(room.GDObject_().Width) + 2.0 * margin), float64(height) / (float64(room.GDObject_().Height) + 2.0 * margin)); _ = fit
            var goalZoom float64 = max(minZoom, min(func() float64 { if maxZoom > 0.0 { return maxZoom }; return 1.0 }(), fit)); _ = goalZoom
            var ratio float64 = func() float64 { if speed > 0.0 { return speed }; return 0.1 }(); _ = ratio
            var zoom float64 = state.CameraZoom(camera); _ = zoom
            var nextZoom float64 = math.Ceil(float64((zoom + (goalZoom - zoom) * ratio) * 1000.0)) / 1000.0; _ = nextZoom
            var nextX float64 = math.Ceil(float64((this.CenterX + (goalX - this.CenterX) * ratio) * 100.0)) / 100.0; _ = nextX
            var nextY float64 = math.Ceil(float64((this.CenterY + (goalY - this.CenterY) * ratio) * 100.0)) / 100.0; _ = nextY
            this.Moving = nextX != this.CenterX || nextY != this.CenterY
            this.Zooming = nextZoom != zoom
            this.CenterX = nextX
            this.CenterY = nextY
            state.EaseView(camera, nextX - float64(width) * 0.5, nextY - float64(height) * 0.5, nextZoom, 1.0)
            return
        }
}

