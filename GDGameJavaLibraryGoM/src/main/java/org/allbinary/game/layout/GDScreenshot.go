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

// The Java class GDScreenshot has subclasses so its variables are this interface
type IGDScreenshot interface {
    GDScreenshot_() *GDScreenshot
    DesktopPath() string
    Save(filename string)
}

func (this *GDScreenshot) GDScreenshot_() *GDScreenshot {
    return this
}

var GDScreenshot_Backend IGDScreenshot 

func NewGDScreenshot() *GDScreenshot {
javaObject := new(GDScreenshot)
 return JavaInit_NewGDScreenshot(javaObject, javaObject) }
func JavaInit_NewGDScreenshot(this *GDScreenshot, javaSelf any) *GDScreenshot {
GDScreenshot_EnsureInitialized()

    
    return this
}


func GDScreenshot_Install(service IGDScreenshot) {
service = JavaDesktopDynamic(service)

GDScreenshot_EnsureInitialized()

        (*GDScreenshot_Backend_Access()) = service
}


func GDScreenshot_GetInstance() IGDScreenshot {
GDScreenshot_EnsureInitialized()

        return (*GDScreenshot_Backend_Access())
}


func (this *GDScreenshot) DesktopPath() string {
        return NewFile(System_GetProperty("user.home"), "Desktop").GetPath()
}


// throws Exception
func (this *GDScreenshot) Save(filename string) {
        panic(errors.New(JavaDesktopString("No screenshot backend installed")))
}


var GDScreenshot_classInit JavaClassInit
func GDScreenshot_EnsureInitialized() {
GDScreenshot_classInit.Ensure(func() {
GDScreenshot_Backend = NewGDScreenshot()
})
}
func GDScreenshot_Backend_Access() *IGDScreenshot { GDScreenshot_EnsureInitialized(); return &GDScreenshot_Backend }
