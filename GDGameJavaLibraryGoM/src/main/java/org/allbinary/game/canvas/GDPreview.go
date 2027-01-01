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

// Host capability to preview the game of a GDevelop JSON file. A host without it does nothing. 
type GDPreview struct {
javaDesktopSelf any

}

// The Java class GDPreview has subclasses so its variables are this interface
type IGDPreview interface {
    GDPreview_() *GDPreview
    Load(path string)
    Show(args ...any)
}

func (this *GDPreview) GDPreview_() *GDPreview {
    return this
}

var GDPreview_Service IGDPreview 

func NewGDPreview() *GDPreview {
javaObject := new(GDPreview)
 return JavaInit_NewGDPreview(javaObject, javaObject) }
func JavaInit_NewGDPreview(this *GDPreview, javaSelf any) *GDPreview {
this.javaDesktopSelf = javaSelf

GDPreview_EnsureInitialized()

    
    return this
}


func GDPreview_Install(service IGDPreview) {
service = JavaDesktopDynamic(service)

GDPreview_EnsureInitialized()

        (*GDPreview_Service_Access()) = service
}


func GDPreview_GetInstance() IGDPreview {
GDPreview_EnsureInitialized()

        return (*GDPreview_Service_Access())
}


func (this *GDPreview) Load(path string) {
}


func (this *GDPreview) Show_1() {
}

// Java overloads of GDPreview.show
func (this *GDPreview) Show(args ...any) {
    for pass := 0; pass < 2; pass++ {
        if len(args) == 0 {
            this.Show_1()
            return
        }
        if len(args) == 2 && Java_IsArg[string](args[0], pass) && Java_IsArg[string](args[1], pass) {
            this.Show_2(Java_Arg[string](args[0]), Java_Arg[string](args[1]))
            return
        }
    }
    panic("No Java overload of GDPreview.show for the arguments")
}


func (this *GDPreview) Show_2(path string, text string) {
}


var GDPreview_classInit JavaClassInit
func GDPreview_EnsureInitialized() {
GDPreview_classInit.Ensure(func() {
GDPreview_Service = NewGDPreview()
})
}
func GDPreview_Service_Access() *IGDPreview { GDPreview_EnsureInitialized(); return &GDPreview_Service }

func (this *GDPreview) JavaDesktopReceiver() any { if this==nil {return nil}; return this.javaDesktopSelf }
func (this *GDPreview) JavaDesktopSetSelf(self any) { this.javaDesktopSelf = self }
