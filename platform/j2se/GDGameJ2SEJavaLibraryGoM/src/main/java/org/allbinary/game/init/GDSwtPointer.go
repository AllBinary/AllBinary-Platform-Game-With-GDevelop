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
        display.AsyncExec(NewGDSwtPointer_Anonymous1(this, display))
}


func (this *GDSwtPointer) UpdateCursor(show bool) {
        var display *EclipseDisplay = EclipseDisplay_GetDefault(); _ = display
        if display.IsDisposed() {
            return
        }
        display.AsyncExec(NewGDSwtPointer_Anonymous3(this, display, show))
}

// Java anonymous class body: new Runnable() { ... }
type GDSwtPointer_Anonymous1 struct {
    Outer *GDSwtPointer
    jcapture_display *EclipseDisplay
}

func NewGDSwtPointer_Anonymous1(outer *GDSwtPointer, jcapture_display *EclipseDisplay) *GDSwtPointer_Anonymous1 {
    this := &GDSwtPointer_Anonymous1{}
    this.Outer = outer
    this.jcapture_display = jcapture_display
    return this
}

        func (jself *GDSwtPointer_Anonymous1) Run() {
            this := jself.Outer
            _ = this
            display := jself.jcapture_display
            _ = display
                if this.Tracking || display.IsDisposed() {
                    return
                }
                this.Tracking = true
                display.AddFilter(EclipseSWT_MouseDown, NewGDSwtPointer_Anonymous2(this))
        }

// Java anonymous class body: new EclipseListener() { ... }
type GDSwtPointer_Anonymous2 struct {
    Outer *GDSwtPointer
}

func NewGDSwtPointer_Anonymous2(outer *GDSwtPointer) *GDSwtPointer_Anonymous2 {
    this := &GDSwtPointer_Anonymous2{}
    this.Outer = outer
    return this
}

                func (jself *GDSwtPointer_Anonymous2) HandleEvent(event IEclipseEvent) {
                    this := jself.Outer
                    _ = this
                        this.RecordButton(event.EclipseEvent_().Button)
                }

// Java anonymous class body: new Runnable() { ... }
type GDSwtPointer_Anonymous3 struct {
    Outer *GDSwtPointer
    jcapture_display *EclipseDisplay
    jcapture_show bool
}

func NewGDSwtPointer_Anonymous3(outer *GDSwtPointer, jcapture_display *EclipseDisplay, jcapture_show bool) *GDSwtPointer_Anonymous3 {
    this := &GDSwtPointer_Anonymous3{}
    this.Outer = outer
    this.jcapture_display = jcapture_display
    this.jcapture_show = jcapture_show
    return this
}

        func (jself *GDSwtPointer_Anonymous3) Run() {
            this := jself.Outer
            _ = this
            display := jself.jcapture_display
            _ = display
            show := jself.jcapture_show
            _ = show
                /* Otherwise - statement - ForEachStmt */
        }

// Java anonymous class body: new EclipseListener() { ... }
type GDSwtPointer_Anonymous4 struct {
    Outer *GDSwtPointer
}

func NewGDSwtPointer_Anonymous4(outer *GDSwtPointer) *GDSwtPointer_Anonymous4 {
    this := &GDSwtPointer_Anonymous4{}
    this.Outer = outer
    return this
}

                            func (jself *GDSwtPointer_Anonymous4) HandleEvent(event IEclipseEvent) {
                                this := jself.Outer
                                _ = this
                                    this.Hidden.Dispose()
                            }

