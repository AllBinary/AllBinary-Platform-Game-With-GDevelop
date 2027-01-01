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

type GDSwtWindow struct {
    GDWindow
    IsWatching bool
}


func (this *GDSwtWindow) initFields() {
    
}

func NewGDSwtWindow() *GDSwtWindow {
javaObject := new(GDSwtWindow)
 return JavaInit_NewGDSwtWindow(javaObject, javaObject) }
func JavaInit_NewGDSwtWindow(this *GDSwtWindow, javaSelf any) *GDSwtWindow {
    
    JavaInit_NewGDWindow(&this.GDWindow, javaSelf)
    this.initFields()
    return this
}


func (this *GDSwtWindow) WatchClose() {
        var display *EclipseDisplay = EclipseDisplay_GetDefault(); _ = display
        if display.IsDisposed() {
            return
        }
        display.AsyncExec(NewGDSwtWindow_Anonymous1(this, display))
}


func (this *GDSwtWindow) Watch(display *EclipseDisplay) {
        if this.IsWatching || display.IsDisposed() {
            return
        }
        this.IsWatching = true
        display.AddFilter(EclipseSWT_Close, NewGDSwtWindow_Anonymous2(this))
}


func (this *GDSwtWindow) Close() {
        var display *EclipseDisplay = EclipseDisplay_GetDefault(); _ = display
        if display.IsDisposed() {
            return
        }
        display.AsyncExec(NewGDSwtWindow_Anonymous3(this, display))
}


func GDSwtWindow_CloseShells(display *EclipseDisplay) {
        if display.IsDisposed() {
            return
        }
        var shells []*EclipseShell = display.GetShells(); _ = shells
        for index := int(0); index < len(shells); index++ {
            if !shells[index].IsDisposed() && shells[index].GetParent() == nil {
                shells[index].Dispose()
            }
        }
}

// Java anonymous class body: new Runnable() { ... }
type GDSwtWindow_Anonymous1 struct {
    Outer *GDSwtWindow
    jcapture_display *EclipseDisplay
}

func NewGDSwtWindow_Anonymous1(outer *GDSwtWindow, jcapture_display *EclipseDisplay) *GDSwtWindow_Anonymous1 {
javaObject := new(GDSwtWindow_Anonymous1)
 return JavaInit_NewGDSwtWindow_Anonymous1(javaObject, javaObject, outer, jcapture_display) }
func JavaInit_NewGDSwtWindow_Anonymous1(this *GDSwtWindow_Anonymous1, javaSelf any, outer *GDSwtWindow, jcapture_display *EclipseDisplay) *GDSwtWindow_Anonymous1 {
    
    this.Outer = outer
    this.jcapture_display = jcapture_display
    return this
}

        func (jself *GDSwtWindow_Anonymous1) Run() {
            this := jself.Outer
            _ = this
            display := jself.jcapture_display
            _ = display
                this.Watch(display)
        }

// Java anonymous class body: new EclipseListener() { ... }
type GDSwtWindow_Anonymous2 struct {
    Outer *GDSwtWindow
}

func NewGDSwtWindow_Anonymous2(outer *GDSwtWindow) *GDSwtWindow_Anonymous2 {
javaObject := new(GDSwtWindow_Anonymous2)
 return JavaInit_NewGDSwtWindow_Anonymous2(javaObject, javaObject, outer) }
func JavaInit_NewGDSwtWindow_Anonymous2(this *GDSwtWindow_Anonymous2, javaSelf any, outer *GDSwtWindow) *GDSwtWindow_Anonymous2 {
    
    this.Outer = outer
    return this
}

        func (jself *GDSwtWindow_Anonymous2) HandleEvent(event IEclipseEvent) {
event = JavaDesktopDynamic(event)

            this := jself.Outer
            _ = this
                if !(func() bool { _, ok := any(event.EclipseEvent_().Widget).(*EclipseShell); return ok }()) {
                    return
                }
                var shell *EclipseShell = func() *EclipseShell { value := any(event.EclipseEvent_().Widget); if value == nil { var zero *EclipseShell; return zero }; return value.(*EclipseShell) }(); _ = shell
                if shell.GetParent() != nil || GDProjectEditor_GetInstance().MayClose() {
                    return
                }
                event.EclipseEvent_().Doit = false
                event.EclipseEvent_().Type = EclipseSWT_None
                if shell.GetMinimized() {
                    shell.SetMinimized(false)
                }
                shell.SetActive()
        }

// Java anonymous class body: new Runnable() { ... }
type GDSwtWindow_Anonymous3 struct {
    Outer *GDSwtWindow
    jcapture_display *EclipseDisplay
}

func NewGDSwtWindow_Anonymous3(outer *GDSwtWindow, jcapture_display *EclipseDisplay) *GDSwtWindow_Anonymous3 {
javaObject := new(GDSwtWindow_Anonymous3)
 return JavaInit_NewGDSwtWindow_Anonymous3(javaObject, javaObject, outer, jcapture_display) }
func JavaInit_NewGDSwtWindow_Anonymous3(this *GDSwtWindow_Anonymous3, javaSelf any, outer *GDSwtWindow, jcapture_display *EclipseDisplay) *GDSwtWindow_Anonymous3 {
    
    this.Outer = outer
    this.jcapture_display = jcapture_display
    return this
}

        func (jself *GDSwtWindow_Anonymous3) Run() {
            this := jself.Outer
            _ = this
            display := jself.jcapture_display
            _ = display
                GDSwtWindow_CloseShells(display)
        }

