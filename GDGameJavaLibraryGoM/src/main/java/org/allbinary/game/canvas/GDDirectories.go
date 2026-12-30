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

// The Java class GDDirectories has subclasses so its variables are this interface
type IGDDirectories interface {
    GDDirectories_() *GDDirectories
    DesktopPath() string
    DocumentsPath() string
    MakeDirectory(path string) bool
}

func (this *GDDirectories) GDDirectories_() *GDDirectories {
    return this
}

var GDDirectories_OK string = "ok"
var GDDirectories_ERROR string = "error"
var GDDirectories_Service IGDDirectories = NewGDDirectories()

func NewGDDirectories() *GDDirectories {
    this := &GDDirectories{}
    return this
}


func GDDirectories_Install(service IGDDirectories) {
        GDDirectories_Service = service
}


func GDDirectories_GetInstance() IGDDirectories {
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

