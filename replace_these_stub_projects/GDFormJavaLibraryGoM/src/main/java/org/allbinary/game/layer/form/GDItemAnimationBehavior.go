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

type GDItemAnimationBehavior struct {
javaDesktopSelf any

    GDAnimationBehaviorBase
    GameKeyFactory *GameKeyFactory
    HasFocusField bool
}

// The Java class GDItemAnimationBehavior has subclasses so its variables are this interface
type IGDItemAnimationBehavior interface {
    IGDAnimationBehaviorBase
    GDItemAnimationBehavior_() *GDItemAnimationBehavior
    Select(gameKey *GameKey, keyCode int) int
    OnMotionGestureEvent(motionGestureEvent *MotionGestureEvent)
    KeyPressed(keyCode int)
    IsFocusable() bool
    SetFocus(hasFocus bool)
    HasFocus() bool
    Traverse(gameKeyCode int, top int, bottom int, action bool) int
}

func (this *GDItemAnimationBehavior) GDItemAnimationBehavior_() *GDItemAnimationBehavior {
    return this
}


func (this *GDItemAnimationBehavior) initFields() {
    this.GameKeyFactory = GameKeyFactory_GetInstance()
    
}

func NewGDItemAnimationBehavior() *GDItemAnimationBehavior {
javaObject := new(GDItemAnimationBehavior)
 return JavaInit_NewGDItemAnimationBehavior(javaObject, javaObject) }
func JavaInit_NewGDItemAnimationBehavior(this *GDItemAnimationBehavior, javaSelf any) *GDItemAnimationBehavior {
this.javaDesktopSelf = javaSelf

    
    JavaInit_NewGDAnimationBehaviorBase(&this.GDAnimationBehaviorBase, javaSelf)
    this.initFields()
    return this
}


func (this *GDItemAnimationBehavior) Select(gameKey *GameKey, keyCode int) int {
        return 0
}


func (this *GDItemAnimationBehavior) OnMotionGestureEvent(motionGestureEvent *MotionGestureEvent) {
}


func (this *GDItemAnimationBehavior) KeyPressed(keyCode int) {
}


func (this *GDItemAnimationBehavior) IsFocusable() bool {
        return true
}


func (this *GDItemAnimationBehavior) SetFocus(hasFocus bool) {
        this.HasFocusField = hasFocus
}


func (this *GDItemAnimationBehavior) HasFocus() bool {
        return this.HasFocusField
}


func (this *GDItemAnimationBehavior) Traverse(gameKeyCode int, top int, bottom int, action bool) int {
        return 0
}


func (this *GDItemAnimationBehavior) JavaDesktopReceiver() any { if this==nil {return nil}; return this.javaDesktopSelf }
func (this *GDItemAnimationBehavior) JavaDesktopSetSelf(self any) { this.javaDesktopSelf = self }
