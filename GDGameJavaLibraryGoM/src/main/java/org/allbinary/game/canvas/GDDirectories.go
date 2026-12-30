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
javaDesktopSelf any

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
var GDDirectories_Service IGDDirectories 

func NewGDDirectories() *GDDirectories {
javaObject := new(GDDirectories)
 return JavaInit_NewGDDirectories(javaObject, javaObject) }
func JavaInit_NewGDDirectories(this *GDDirectories, javaSelf any) *GDDirectories {
this.javaDesktopSelf = javaSelf

GDDirectories_EnsureInitialized()

    
    return this
}


func GDDirectories_Install(service IGDDirectories) {
service = JavaDesktopDynamic(service)

GDDirectories_EnsureInitialized()

        (*GDDirectories_Service_Access()) = service
}


func GDDirectories_GetInstance() IGDDirectories {
GDDirectories_EnsureInitialized()

        return (*GDDirectories_Service_Access())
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


var GDDirectories_classInit JavaClassInit
func GDDirectories_EnsureInitialized() {
GDDirectories_classInit.Ensure(func() {
GDDirectories_Service = NewGDDirectories()
})
}
func GDDirectories_Service_Access() *IGDDirectories { GDDirectories_EnsureInitialized(); return &GDDirectories_Service }

func (this *GDDirectories) JavaDesktopReceiver() any { if this==nil {return nil}; return this.javaDesktopSelf }
func (this *GDDirectories) JavaDesktopSetSelf(self any) { this.javaDesktopSelf = self }
