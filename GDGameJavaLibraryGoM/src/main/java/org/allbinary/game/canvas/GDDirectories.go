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

// Host capability for the synchronous, single-directory GDevelop action. 
type GDDirectories struct {
}

var GDDirectories_OK string = "ok"
var GDDirectories_ERROR string = "error"
var GDDirectories_Service *GDDirectories = NewGDDirectories()

func NewGDDirectories() *GDDirectories {
    this := &GDDirectories{}
    return this
}


func GDDirectories_Install(service *GDDirectories) {
        GDDirectories_Service = service
}


func GDDirectories_GetInstance() *GDDirectories {
        return GDDirectories_Service
}


func (this *GDDirectories) DesktopPath() string {
        return FileSystem_DesktopPath()
}


func (this *GDDirectories) DocumentsPath() string {
        return ""
}


func (this *GDDirectories) MakeDirectory(path string) bool {
        return false
}

