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

type GDSwtClipboard struct {
    GDClipboard
    IsWatching bool
}


func (this *GDSwtClipboard) initFields() {
    
}

func NewGDSwtClipboard() *GDSwtClipboard {
javaObject := new(GDSwtClipboard)
 return JavaInit_NewGDSwtClipboard(javaObject, javaObject) }
func JavaInit_NewGDSwtClipboard(this *GDSwtClipboard, javaSelf any) *GDSwtClipboard {
    
    JavaInit_NewGDClipboard(&this.GDClipboard, javaSelf)
    this.initFields()
    return this
}


func (this *GDSwtClipboard) WatchPaste() {
        var display *EclipseDisplay = EclipseDisplay_GetDefault(); _ = display
        if display.IsDisposed() {
            return
        }
        display.AsyncExec(NewGDSwtClipboard_Anonymous1(this, display))
}


func (this *GDSwtClipboard) Watch(display *EclipseDisplay) {
        if this.IsWatching || display.IsDisposed() {
            return
        }
        this.IsWatching = true
        display.AddFilter(EclipseSWT_KeyDown, NewGDSwtClipboard_Anonymous2(this, display))
}


func GDSwtClipboard_IsTaken(display *EclipseDisplay, event IEclipseEvent) bool {
event = JavaDesktopDynamic(event)

        var keys int = event.EclipseEvent_().StateMask & EclipseSWT_MODIFIER_MASK; _ = keys
        var isControl bool = keys == EclipseSWT_MOD1 || keys == (EclipseSWT_MOD1 | EclipseSWT_SHIFT); _ = isControl
        if keys == EclipseSWT_MOD1 && event.EclipseEvent_().KeyCode == 'v' || keys == EclipseSWT_SHIFT && event.EclipseEvent_().KeyCode == EclipseSWT_INSERT {
            return GDSwtClipboard_Paste(display)
        }
        if keys == EclipseSWT_MOD1 && (event.EclipseEvent_().KeyCode == 'c' || event.EclipseEvent_().KeyCode == 'x') {
            var text string = GDTextInputFocus_GetInstance().Copy(event.EclipseEvent_().KeyCode == 'x'); _ = text
            if len(text) > 0 {
                GDSwtClipboard_Copy(display, text)
                return true
            }
        }
        var typed rune = func() rune { if isControl && event.EclipseEvent_().KeyCode > 31 && event.EclipseEvent_().KeyCode < 127 { return rune(event.EclipseEvent_().KeyCode) }; return event.EclipseEvent_().Character }(); _ = typed
        return GDTextInputFocus_GetInstance().Key(GDSwtClipboard_Key(event.EclipseEvent_().KeyCode), func() rune { if int(typed) < 32 || int(typed) == 127 { return rune(Java_Int(0)) }; return typed }(), (keys & EclipseSWT_SHIFT) != 0, isControl)
}


func GDSwtClipboard_Key(code int) int {
        if code == int(EclipseSWT_BS) {
            return GDTextInputFocus_KEY_BACKSPACE
        }
        if code == int(EclipseSWT_DEL) {
            return GDTextInputFocus_KEY_DELETE
        }
        if code == EclipseSWT_ARROW_LEFT {
            return GDTextInputFocus_KEY_LEFT
        }
        if code == EclipseSWT_ARROW_RIGHT {
            return GDTextInputFocus_KEY_RIGHT
        }
        if code == EclipseSWT_HOME {
            return GDTextInputFocus_KEY_HOME
        }
        if code == EclipseSWT_END {
            return GDTextInputFocus_KEY_END
        }
        if code == int(EclipseSWT_CR) || code == EclipseSWT_KEYPAD_CR {
            return GDTextInputFocus_KEY_ENTER
        }
        return func() int { if code == int(EclipseSWT_ESC) { return GDTextInputFocus_KEY_ESCAPE }; return GDTextInputFocus_KEY_NONE }()
}


func GDSwtClipboard_Copy(display *EclipseDisplay, text string) {
        var clipboard *EclipseClipboard = NewEclipseClipboard(display); _ = clipboard
        if tryControl1 := func() (tryControl1 int) {
            defer func() {
            clipboard.Dispose()
            }()
            clipboard.SetContents([]any{text}, []IEclipseTransfer{EclipseTextTransfer_GetInstance()})
            return
        }(); tryControl1 == 1 {
            return
        }
}


func GDSwtClipboard_Paste(display *EclipseDisplay) bool {
        var clipboard *EclipseClipboard = NewEclipseClipboard(display); _ = clipboard
        if tryControl1, tryResult1 := func() (tryControl1 int, tryResult1 bool) {
            defer func() {
            clipboard.Dispose()
            }()
            var text any = clipboard.GetContents(EclipseTextTransfer_GetInstance()); _ = text
            tryControl1, tryResult1 = 1, GDTextInputFocus_GetInstance().Paste(func() string { if text == nil { return "" }; return JavaDesktopString(text) }()); return
            return
        }(); tryControl1 == 1 {
            return tryResult1
        }
        panic("unreachable")
    panic("unreachable")
}

// Java anonymous class body: new Runnable() { ... }
type GDSwtClipboard_Anonymous1 struct {
    Outer *GDSwtClipboard
    jcapture_display *EclipseDisplay
}

func NewGDSwtClipboard_Anonymous1(outer *GDSwtClipboard, jcapture_display *EclipseDisplay) *GDSwtClipboard_Anonymous1 {
javaObject := new(GDSwtClipboard_Anonymous1)
 return JavaInit_NewGDSwtClipboard_Anonymous1(javaObject, javaObject, outer, jcapture_display) }
func JavaInit_NewGDSwtClipboard_Anonymous1(this *GDSwtClipboard_Anonymous1, javaSelf any, outer *GDSwtClipboard, jcapture_display *EclipseDisplay) *GDSwtClipboard_Anonymous1 {
    
    this.Outer = outer
    this.jcapture_display = jcapture_display
    return this
}

        func (jself *GDSwtClipboard_Anonymous1) Run() {
            this := jself.Outer
            _ = this
            display := jself.jcapture_display
            _ = display
                this.Watch(display)
        }

// Java anonymous class body: new EclipseListener() { ... }
type GDSwtClipboard_Anonymous2 struct {
    Outer *GDSwtClipboard
    jcapture_display *EclipseDisplay
}

func NewGDSwtClipboard_Anonymous2(outer *GDSwtClipboard, jcapture_display *EclipseDisplay) *GDSwtClipboard_Anonymous2 {
javaObject := new(GDSwtClipboard_Anonymous2)
 return JavaInit_NewGDSwtClipboard_Anonymous2(javaObject, javaObject, outer, jcapture_display) }
func JavaInit_NewGDSwtClipboard_Anonymous2(this *GDSwtClipboard_Anonymous2, javaSelf any, outer *GDSwtClipboard, jcapture_display *EclipseDisplay) *GDSwtClipboard_Anonymous2 {
    
    this.Outer = outer
    this.jcapture_display = jcapture_display
    return this
}

        func (jself *GDSwtClipboard_Anonymous2) HandleEvent(event IEclipseEvent) {
event = JavaDesktopDynamic(event)

            this := jself.Outer
            _ = this
            display := jself.jcapture_display
            _ = display
                if GDSwtClipboard_IsTaken(display, event) {
                    event.EclipseEvent_().Type = EclipseSWT_None
                    event.EclipseEvent_().Doit = false
                }
        }

