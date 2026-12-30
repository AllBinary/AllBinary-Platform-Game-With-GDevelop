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

// Capture the game's published frame through the current rendering backend. 
type GDScreenshot struct {
}

var GDScreenshot_Backend *GDScreenshot = NewGDScreenshot()

func NewGDScreenshot() *GDScreenshot {
    this := &GDScreenshot{}
    return this
}


func GDScreenshot_Install(service *GDScreenshot) {
        GDScreenshot_Backend = service
}


func GDScreenshot_GetInstance() *GDScreenshot {
        return GDScreenshot_Backend
}


func (this *GDScreenshot) DesktopPath() string {
        return NewFile(System_GetProperty("user.home"), "Desktop").GetPath()
}


// throws Exception
func (this *GDScreenshot) Save(filename string) {
        panic(errors.New(fmt.Sprint("No screenshot backend installed")))
}

