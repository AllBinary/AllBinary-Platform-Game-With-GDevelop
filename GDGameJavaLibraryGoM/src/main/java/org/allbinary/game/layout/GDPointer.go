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

type GDPointer struct {
javaDesktopSelf any

    Visible bool
    LatestButtonField int
    RightPressesField int
}

// The Java class GDPointer has subclasses so its variables are this interface
type IGDPointer interface {
    GDPointer_() *GDPointer
    WatchButtons()
    RecordButton(button int)
    RightPresses() int
    LatestButton() int
    SetVisible(show bool)
    UpdateCursor(show bool)
}

func (this *GDPointer) GDPointer_() *GDPointer {
    return this
}

var GDPointer_Instance IGDPointer 

func (this *GDPointer) initFields() {
    this.Visible = true
    this.LatestButtonField = 1
    
}

func NewGDPointer() *GDPointer {
javaObject := new(GDPointer)
 return JavaInit_NewGDPointer(javaObject, javaObject) }
func JavaInit_NewGDPointer(this *GDPointer, javaSelf any) *GDPointer {
this.javaDesktopSelf = javaSelf

GDPointer_EnsureInitialized()

    
    this.initFields()
    return this
}


func (this *GDPointer) WatchButtons() {
}


func (this *GDPointer) RecordButton(button int) {
        if button == 3 {
            this.RightPressesField = this.RightPressesField + 1
        }
        this.LatestButtonField = button
}


func (this *GDPointer) RightPresses() int {
        return this.RightPressesField
}


func (this *GDPointer) LatestButton() int {
        return this.LatestButtonField
}


func GDPointer_GetInstance() IGDPointer {
GDPointer_EnsureInitialized()

        return (*GDPointer_Instance_Access())
}


func GDPointer_Install(pointer IGDPointer) {
pointer = JavaDesktopDynamic(pointer)

GDPointer_EnsureInitialized()

        (*GDPointer_Instance_Access()) = pointer
}


func (this *GDPointer) SetVisible(show bool) {
        if this.Visible != show {
            this.Visible = show
            JavaDesktopDynamic[IGDPointer](this).UpdateCursor(show)
        }
}


func (this *GDPointer) UpdateCursor(show bool) {
}


var GDPointer_classInit JavaClassInit
func GDPointer_EnsureInitialized() {
GDPointer_classInit.Ensure(func() {
GDPointer_Instance = NewGDPointer()
})
}
func GDPointer_Instance_Access() *IGDPointer { GDPointer_EnsureInitialized(); return &GDPointer_Instance }

func (this *GDPointer) JavaDesktopReceiver() any { if this==nil {return nil}; return this.javaDesktopSelf }
func (this *GDPointer) JavaDesktopSetSelf(self any) { this.javaDesktopSelf = self }
