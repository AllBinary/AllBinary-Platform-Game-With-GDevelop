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

// Host capability to edit text inputs with all keys of the keyboard and the clipboard. A host without it does nothing. 
type GDClipboard struct {
javaDesktopSelf any

}

// The Java class GDClipboard has subclasses so its variables are this interface
type IGDClipboard interface {
    GDClipboard_() *GDClipboard
    WatchPaste()
}

func (this *GDClipboard) GDClipboard_() *GDClipboard {
    return this
}

var GDClipboard_Instance IGDClipboard 

func NewGDClipboard() *GDClipboard {
javaObject := new(GDClipboard)
 return JavaInit_NewGDClipboard(javaObject, javaObject) }
func JavaInit_NewGDClipboard(this *GDClipboard, javaSelf any) *GDClipboard {
this.javaDesktopSelf = javaSelf

GDClipboard_EnsureInitialized()

    
    return this
}


func GDClipboard_GetInstance() IGDClipboard {
GDClipboard_EnsureInitialized()

        return (*GDClipboard_Instance_Access())
}


func GDClipboard_Install(clipboard IGDClipboard) {
clipboard = JavaDesktopDynamic(clipboard)

GDClipboard_EnsureInitialized()

        (*GDClipboard_Instance_Access()) = clipboard
}


func (this *GDClipboard) WatchPaste() {
}


var GDClipboard_classInit JavaClassInit
func GDClipboard_EnsureInitialized() {
GDClipboard_classInit.Ensure(func() {
GDClipboard_Instance = NewGDClipboard()
})
}
func GDClipboard_Instance_Access() *IGDClipboard { GDClipboard_EnsureInitialized(); return &GDClipboard_Instance }

func (this *GDClipboard) JavaDesktopReceiver() any { if this==nil {return nil}; return this.javaDesktopSelf }
func (this *GDClipboard) JavaDesktopSetSelf(self any) { this.javaDesktopSelf = self }
