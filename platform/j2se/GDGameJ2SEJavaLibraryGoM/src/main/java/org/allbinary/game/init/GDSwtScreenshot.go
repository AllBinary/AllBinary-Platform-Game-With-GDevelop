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

type GDSwtScreenshot struct {
    GDScreenshot
}


func NewGDSwtScreenshot() *GDSwtScreenshot {
    this := &GDSwtScreenshot{}
    this.GDScreenshot = *NewGDScreenshot()
    return this
}


// throws Exception
func (this *GDSwtScreenshot) Save(filename string) {
        var target *Path = Paths_Get(filename).ToAbsolutePath().Normalize(); _ = target
        var display *EclipseDisplay = EclipseDisplay_GetDefault(); _ = display
        var loader *EclipseImageLoader = NewEclipseImageLoader(); _ = loader
        display.SyncExec(NewGDSwtScreenshot_Anonymous1(this, loader))
        Files_CreateDirectories(target.GetParent())
        loader.Save(fmt.Sprint(target), EclipseSWT_IMAGE_PNG)
}

// Java anonymous class body: new Runnable() { ... }
type GDSwtScreenshot_Anonymous1 struct {
    Outer *GDSwtScreenshot
    jcapture_loader *EclipseImageLoader
}

func NewGDSwtScreenshot_Anonymous1(outer *GDSwtScreenshot, jcapture_loader *EclipseImageLoader) *GDSwtScreenshot_Anonymous1 {
    this := &GDSwtScreenshot_Anonymous1{}
    this.Outer = outer
    this.jcapture_loader = jcapture_loader
    return this
}

        func (jself *GDSwtScreenshot_Anonymous1) Run() {
            this := jself.Outer
            _ = this
            loader := jself.jcapture_loader
            _ = loader
                var device *SwtDeviceDisplay = func() *SwtDeviceDisplay { value := any(DeviceFactory_GetDevice().GetDeviceDisplay()); if value == nil { var zero *SwtDeviceDisplay; return zero }; return value.(*SwtDeviceDisplay) }(); _ = device
                var frame *SwtMutableImage = device.GetDisplayImage(); _ = frame
                if frame == nil || frame.Image.IsDisposed() {
                    panic(errors.New(fmt.Sprint("No game frame available")))
                }
                loader.Data = []*EclipseImageData{frame.Image.GetImageData()}
        }

