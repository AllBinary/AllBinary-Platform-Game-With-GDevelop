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

// Host capability to edit the JSON of GDevelop projects. A host without it does nothing. 
type GDProjectEditor struct {
}

var GDProjectEditor_Service *GDProjectEditor 

func NewGDProjectEditor() *GDProjectEditor {
javaObject := new(GDProjectEditor)
 return JavaInit_NewGDProjectEditor(javaObject, javaObject) }
func JavaInit_NewGDProjectEditor(this *GDProjectEditor, javaSelf any) *GDProjectEditor {
GDProjectEditor_EnsureInitialized()

    
    return this
}


func GDProjectEditor_Install(service *GDProjectEditor) {
GDProjectEditor_EnsureInitialized()

        (*GDProjectEditor_Service_Access()) = service
}


func GDProjectEditor_GetInstance() *GDProjectEditor {
GDProjectEditor_EnsureInitialized()

        return (*GDProjectEditor_Service_Access())
}


func (this *GDProjectEditor) Run(command string, argument string) string {
        return ""
}


func (this *GDProjectEditor) Text(part string, row int, key string) string {
        return ""
}


func (this *GDProjectEditor) Number(part string, row int, key string) int {
        return 0
}


func (this *GDProjectEditor) MayClose() bool {
        return true
}


func (this *GDProjectEditor) PaintPart(graphics IGraphics, part string, x int, y int, width int, height int) {
graphics = JavaDesktopDynamic(graphics)

}


var GDProjectEditor_classInit JavaClassInit
func GDProjectEditor_EnsureInitialized() {
GDProjectEditor_classInit.Ensure(func() {
GDProjectEditor_Service = NewGDProjectEditor()
})
}
func GDProjectEditor_Service_Access() **GDProjectEditor { GDProjectEditor_EnsureInitialized(); return &GDProjectEditor_Service }
