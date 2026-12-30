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

type GDForm struct {
}

// Implements RawKeyEventListener, DownKeyEventListenerInterface



func NewGDForm() *GDForm {
javaObject := new(GDForm)
 return JavaInit_NewGDForm(javaObject, javaObject) }
func JavaInit_NewGDForm(this *GDForm, javaSelf any) *GDForm {
    
    return this
}


func (this *GDForm) OnEventRaw(keyCode int, deviceId int, repeated bool) {
}


func (this *GDForm) Submit() {
}


func (this *GDForm) Open() {
}


// throws Exception
func (this *GDForm) Close() {
}


func (this *GDForm) OnMotionGestureEvent(motionGestureEvent *MotionGestureEvent) {
}


func (this *GDForm) OnPressGameKeyEvent(gameKeyEvent *GameKeyEvent) {
}


func (this *GDForm) OnDownGameKeyEvent(gameKeyEvent *GameKeyEvent) {
}


// throws Exception
func (this *GDForm) OnDownKeyEvent(keyInteger *GameKeyEvent) {
}


// throws Exception
func (this *GDForm) OnDownKey(keyInteger int) {
}


func (this *GDForm) OnUpGameKeyEvent(gameKeyEvent *GameKeyEvent) {
}


func (this *GDForm) OnEvent(eventObject IAllBinaryEventObject) {
eventObject = JavaDesktopDynamic(eventObject)

}


func (this *GDForm) Append(gameLayerAsItem IGDGameLayer) int {
gameLayerAsItem = JavaDesktopDynamic(gameLayerAsItem)

        return -1
}


func (this *GDForm) Delete(itemNum int) {
}


func (this *GDForm) DeleteAll() {
}


func (this *GDForm) Get(itemNum int) IGDGameLayer {
        panic(errors.New(fmt.Sprint()))
}


func (this *GDForm) GetHeight() int {
        return -1
}


func (this *GDForm) GetWidth() int {
        return -1
}


func (this *GDForm) Insert(itemNum int, gameLayerAsItem IGDGameLayer) {
gameLayerAsItem = JavaDesktopDynamic(gameLayerAsItem)

}


func (this *GDForm) Set(itemNum int, gameLayerAsItem IGDGameLayer) {
gameLayerAsItem = JavaDesktopDynamic(gameLayerAsItem)

}


func (this *GDForm) SetItemStateListener(iListener GDGameLayerItemStateListener) {
iListener = JavaDesktopDynamic(iListener)

}


func (this *GDForm) Size() int {
        return 0
}


func (this *GDForm) FireItemStateListener_1(gameLayerAsItem IGDGameLayer) {
gameLayerAsItem = JavaDesktopDynamic(gameLayerAsItem)

}

// Java overloads of GDForm.fireItemStateListener
func (this *GDForm) FireItemStateListener(args ...any) {
    for pass := 0; pass < 2; pass++ {
        if len(args) == 1 && Java_IsArg[IGDGameLayer](args[0], pass) {
            this.FireItemStateListener_1(Java_Arg[IGDGameLayer](args[0]))
            return
        }
        if len(args) == 0 {
            this.FireItemStateListener_2()
            return
        }
    }
    panic("No Java overload of GDForm.fireItemStateListener for the arguments")
}


func (this *GDForm) FireItemStateListener_2() {
}


func (this *GDForm) HideNotify() {
}


func (this *GDForm) KeyPressed(keyCode int) {
}


func (this *GDForm) KeyReleased(keyCode int) {
}


func (this *GDForm) KeyRepeated(keyCode int) {
}


func (this *GDForm) KeyPressedByDevice(keyCode int, deviceId int) {
}


func (this *GDForm) KeyReleasedByDevice(keyCode int, deviceId int) {
}


func (this *GDForm) ShowNotify() {
}


func (this *GDForm) Traverse(keyCode int, top int, bottom int) int {
        return -1
}


func (this *GDForm) GetTopVisibleIndex(top int) int {
        return -1
}


func (this *GDForm) GetBottomVisibleIndex(bottom int) int {
        return -1
}


func (this *GDForm) GetHeightToItem(itemIndex int) int {
        return -1
}


func (this *GDForm) Reset() {
}

