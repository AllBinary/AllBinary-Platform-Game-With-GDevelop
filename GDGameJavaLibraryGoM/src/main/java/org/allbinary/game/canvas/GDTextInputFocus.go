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

// Host capability to choose the text input that gets the keys. A host without it only marks the input as focused. 
type GDTextInputFocus struct {
}

var GDTextInputFocus_KEY_NONE int = 0
var GDTextInputFocus_KEY_BACKSPACE int = 1
var GDTextInputFocus_KEY_DELETE int = 2
var GDTextInputFocus_KEY_LEFT int = 3
var GDTextInputFocus_KEY_RIGHT int = 4
var GDTextInputFocus_KEY_HOME int = 5
var GDTextInputFocus_KEY_END int = 6
var GDTextInputFocus_KEY_ENTER int = 7
var GDTextInputFocus_KEY_ESCAPE int = 8
var GDTextInputFocus_Service *GDTextInputFocus 

func NewGDTextInputFocus() *GDTextInputFocus {
javaObject := new(GDTextInputFocus)
 return JavaInit_NewGDTextInputFocus(javaObject, javaObject) }
func JavaInit_NewGDTextInputFocus(this *GDTextInputFocus, javaSelf any) *GDTextInputFocus {
GDTextInputFocus_EnsureInitialized()

    
    return this
}


func GDTextInputFocus_Install(service *GDTextInputFocus) {
GDTextInputFocus_EnsureInitialized()

        (*GDTextInputFocus_Service_Access()) = service
}


func GDTextInputFocus_GetInstance() *GDTextInputFocus {
GDTextInputFocus_EnsureInitialized()

        return (*GDTextInputFocus_Service_Access())
}


func (this *GDTextInputFocus) Focus(layer IGDGameLayer) {
layer = JavaDesktopDynamic(layer)

        layer.GetDimensionalBehavior().GetAnimationBehavior().SetFocus(true)
}


func (this *GDTextInputFocus) Click(layer IGDGameLayer, inside bool) {
layer = JavaDesktopDynamic(layer)

        layer.GetDimensionalBehavior().GetAnimationBehavior().SetFocus(inside)
}


func (this *GDTextInputFocus) Submissions(layer IGDGameLayer) int {
layer = JavaDesktopDynamic(layer)

        return 0
}


func (this *GDTextInputFocus) Press(layer IGDGameLayer, x int) {
layer = JavaDesktopDynamic(layer)

}


func (this *GDTextInputFocus) Key(key int, character rune, isShift bool, isControl bool) bool {
        return false
}


func (this *GDTextInputFocus) Copy(isCut bool) string {
        return ""
}


func (this *GDTextInputFocus) Paste(text string) bool {
        return false
}


var GDTextInputFocus_classInit JavaClassInit
func GDTextInputFocus_EnsureInitialized() {
GDTextInputFocus_classInit.Ensure(func() {
GDTextInputFocus_Service = NewGDTextInputFocus()
})
}
func GDTextInputFocus_Service_Access() **GDTextInputFocus { GDTextInputFocus_EnsureInitialized(); return &GDTextInputFocus_Service }
