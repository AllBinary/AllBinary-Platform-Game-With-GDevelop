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
javaObject := new(GDSwtPointer)
 return JavaInit_NewGDSwtPointer(javaObject, javaObject) }
func JavaInit_NewGDSwtPointer(this *GDSwtPointer, javaSelf any) *GDSwtPointer {
    
    JavaInit_NewGDPointer(&this.GDPointer, javaSelf)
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
javaObject := new(GDSwtPointer_Anonymous1)
 return JavaInit_NewGDSwtPointer_Anonymous1(javaObject, javaObject, outer, jcapture_display) }
func JavaInit_NewGDSwtPointer_Anonymous1(this *GDSwtPointer_Anonymous1, javaSelf any, outer *GDSwtPointer, jcapture_display *EclipseDisplay) *GDSwtPointer_Anonymous1 {
    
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
javaObject := new(GDSwtPointer_Anonymous2)
 return JavaInit_NewGDSwtPointer_Anonymous2(javaObject, javaObject, outer) }
func JavaInit_NewGDSwtPointer_Anonymous2(this *GDSwtPointer_Anonymous2, javaSelf any, outer *GDSwtPointer) *GDSwtPointer_Anonymous2 {
    
    this.Outer = outer
    return this
}

                func (jself *GDSwtPointer_Anonymous2) HandleEvent(event IEclipseEvent) {
event = JavaDesktopDynamic(event)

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
javaObject := new(GDSwtPointer_Anonymous3)
 return JavaInit_NewGDSwtPointer_Anonymous3(javaObject, javaObject, outer, jcapture_display, jcapture_show) }
func JavaInit_NewGDSwtPointer_Anonymous3(this *GDSwtPointer_Anonymous3, javaSelf any, outer *GDSwtPointer, jcapture_display *EclipseDisplay, jcapture_show bool) *GDSwtPointer_Anonymous3 {
    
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
                for shell := range Java_DesktopRange[*EclipseShell](display.GetShells()) { _ = shell;
                    if shell.IsDisposed() || shell.GetParent() != nil {
                        continue
                    }
                    var key string = Java_ClassName(reflect.TypeOf((*GDSwtPointer)(nil)).Elem()); _ = key
                    if show {
                        if func() bool { _, ok := any(shell.GetData(key)).(*EclipseCursor); return ok }() {
                            shell.SetCursor(func() *EclipseCursor { value := any(shell.GetData(key + ".original")); if value == nil { var zero *EclipseCursor; return zero }; return value.(*EclipseCursor) }())
                        }
                    } else {
                        if !(func() bool { _, ok := any(shell.GetData(key)).(*EclipseCursor); return ok }()) {
                            var image *EclipseImageData = NewEclipseImageData(16, 16, 24, NewEclipsePaletteData(0xff0000, 0xff00, 0xff)); _ = image
                            image.AlphaData = make([]int8, 256)
                            var hidden *EclipseCursor = NewEclipseCursor(display, image, 0, 0); _ = hidden
                            shell.SetData(key, hidden)
                            shell.AddListener(EclipseSWT_Dispose, NewGDSwtPointer_Anonymous4(this, hidden))
                        }
                        if shell.GetCursor() != shell.GetData(key) {
                            shell.SetData(key + ".original", shell.GetCursor())
                            shell.SetCursor(func() *EclipseCursor { value := any(shell.GetData(key)); if value == nil { var zero *EclipseCursor; return zero }; return value.(*EclipseCursor) }())
                        }
                    }
                }
        }

// Java anonymous class body: new EclipseListener() { ... }
type GDSwtPointer_Anonymous4 struct {
    Outer *GDSwtPointer
    jcapture_hidden *EclipseCursor
}

func NewGDSwtPointer_Anonymous4(outer *GDSwtPointer, jcapture_hidden *EclipseCursor) *GDSwtPointer_Anonymous4 {
javaObject := new(GDSwtPointer_Anonymous4)
 return JavaInit_NewGDSwtPointer_Anonymous4(javaObject, javaObject, outer, jcapture_hidden) }
func JavaInit_NewGDSwtPointer_Anonymous4(this *GDSwtPointer_Anonymous4, javaSelf any, outer *GDSwtPointer, jcapture_hidden *EclipseCursor) *GDSwtPointer_Anonymous4 {
    
    this.Outer = outer
    this.jcapture_hidden = jcapture_hidden
    return this
}

                            func (jself *GDSwtPointer_Anonymous4) HandleEvent(event IEclipseEvent) {
event = JavaDesktopDynamic(event)

                                this := jself.Outer
                                _ = this
                                hidden := jself.jcapture_hidden
                                _ = hidden
                                    hidden.Dispose()
                            }

