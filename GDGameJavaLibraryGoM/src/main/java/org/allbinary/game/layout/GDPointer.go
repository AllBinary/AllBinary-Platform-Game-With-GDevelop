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
    Visible bool
    LatestButtonField int
}

// The Java class GDPointer has subclasses so its variables are this interface
type IGDPointer interface {
    GDPointer_() *GDPointer
    WatchButtons()
    RecordButton(button int)
    LatestButton() int
    SetVisible(show bool)
    UpdateCursor(show bool)
}

func (this *GDPointer) GDPointer_() *GDPointer {
    return this
}

var GDPointer_Instance IGDPointer = NewGDPointer()

func (this *GDPointer) initFields() {
    this.Visible = true
    this.LatestButtonField = 1
}

func NewGDPointer() *GDPointer {
    this := &GDPointer{}
    this.initFields()
    return this
}


func (this *GDPointer) WatchButtons() {
}


func (this *GDPointer) RecordButton(button int) {
        this.LatestButtonField = button
}


func (this *GDPointer) LatestButton() int {
        return this.LatestButtonField
}


func GDPointer_GetInstance() IGDPointer {
        return GDPointer_Instance
}


func GDPointer_Install(pointer IGDPointer) {
        GDPointer_Instance = pointer
}


func (this *GDPointer) SetVisible(show bool) {
        if this.Visible != show {
            this.Visible = show
            this.UpdateCursor(show)
        }
}


func (this *GDPointer) UpdateCursor(show bool) {
}

