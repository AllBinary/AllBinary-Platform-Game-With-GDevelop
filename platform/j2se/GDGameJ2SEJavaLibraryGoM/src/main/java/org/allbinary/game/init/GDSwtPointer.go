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

type GDSwtPointer struct {
    GDPointer
    Tracking bool
}


func (this *GDSwtPointer) initFields() {
    
}

func NewGDSwtPointer() *GDSwtPointer {
    this := &GDSwtPointer{}
    this.GDPointer = *NewGDPointer()
    this.initFields()
    return this
}


func (this *GDSwtPointer) WatchButtons() {
        var display *EclipseDisplay = EclipseDisplay_GetDefault(); _ = display
        if display.IsDisposed() {
            return
        }
        display.AsyncExec(/* Otherwise - expression - LambdaExpr */)
}


func (this *GDSwtPointer) UpdateCursor(show bool) {
        var display *EclipseDisplay = EclipseDisplay_GetDefault(); _ = display
        if display.IsDisposed() {
            return
        }
        display.AsyncExec(/* Otherwise - expression - LambdaExpr */)
}

