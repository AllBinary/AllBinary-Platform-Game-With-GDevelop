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

// Host capability to ask before the window of the program closes. A host without it closes at once. 
type GDWindow struct {
javaDesktopSelf any

}

// The Java class GDWindow has subclasses so its variables are this interface
type IGDWindow interface {
    GDWindow_() *GDWindow
    WatchClose()
    Close()
}

func (this *GDWindow) GDWindow_() *GDWindow {
    return this
}

var GDWindow_Instance IGDWindow 

func NewGDWindow() *GDWindow {
javaObject := new(GDWindow)
 return JavaInit_NewGDWindow(javaObject, javaObject) }
func JavaInit_NewGDWindow(this *GDWindow, javaSelf any) *GDWindow {
this.javaDesktopSelf = javaSelf

GDWindow_EnsureInitialized()

    
    return this
}


func GDWindow_GetInstance() IGDWindow {
GDWindow_EnsureInitialized()

        return (*GDWindow_Instance_Access())
}


func GDWindow_Install(window IGDWindow) {
window = JavaDesktopDynamic(window)

GDWindow_EnsureInitialized()

        (*GDWindow_Instance_Access()) = window
}


func (this *GDWindow) WatchClose() {
}


func (this *GDWindow) Close() {
}


var GDWindow_classInit JavaClassInit
func GDWindow_EnsureInitialized() {
GDWindow_classInit.Ensure(func() {
GDWindow_Instance = NewGDWindow()
})
}
func GDWindow_Instance_Access() *IGDWindow { GDWindow_EnsureInitialized(); return &GDWindow_Instance }

func (this *GDWindow) JavaDesktopReceiver() any { if this==nil {return nil}; return this.javaDesktopSelf }
func (this *GDWindow) JavaDesktopSetSelf(self any) { this.javaDesktopSelf = self }
