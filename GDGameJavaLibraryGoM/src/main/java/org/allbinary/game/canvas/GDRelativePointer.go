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

// Relative movement from the input already delivered to a scene. Never captures or warps the system cursor. 
type GDRelativePointer struct {
    ActiveField bool
    Contact bool
    ReleaseWithContact bool
    ContactId int
    X int
    Y int
    Sampled bool
    Dx float64
    Dy float64
    TouchSpeed float64
}

var GDRelativePointer_DEFAULT_TOUCH_SPEED float64 = 2.0

func (this *GDRelativePointer) initFields() {
    
    
    
    
    
    
    
    
    
    this.TouchSpeed = GDRelativePointer_DEFAULT_TOUCH_SPEED
}

func NewGDRelativePointer() *GDRelativePointer {
javaObject := new(GDRelativePointer)
 return JavaInit_NewGDRelativePointer(javaObject, javaObject) }
func JavaInit_NewGDRelativePointer(this *GDRelativePointer, javaSelf any) *GDRelativePointer {
    
    this.initFields()
    return this
}


func (this *GDRelativePointer) Active() bool {
        return this.ActiveField
}


func (this *GDRelativePointer) Request(mouseX int, mouseY int) {
        if this.ActiveField {
            return
        }
        this.ActiveField = true
        this.ReleaseWithContact = this.Contact
        if !this.Contact {
            this.X = mouseX
            this.Y = mouseY
        }
        this.Sampled = true
        this.Dx = 0.0
        this.Dy = 0.0
}


func (this *GDRelativePointer) Exit() {
        this.ActiveField = false
        this.ReleaseWithContact = false
        this.Dx = 0.0
        this.Dy = 0.0
}


func (this *GDRelativePointer) Reset() {
        this.Exit()
        this.Contact = false
        this.Sampled = false
        this.TouchSpeed = GDRelativePointer_DEFAULT_TOUCH_SPEED
}


func (this *GDRelativePointer) Pressed(id int, point IGPoint) {
point = JavaDesktopDynamic(point)

        if this.Contact && this.ContactId != id {
            return
        }
        this.Contact = true
        this.ContactId = id
        this.X = point.GetX()
        this.Y = point.GetY()
        this.Sampled = true
}


func (this *GDRelativePointer) Moved(id int, point IGPoint, ended bool) {
point = JavaDesktopDynamic(point)

        if !this.Contact || id != this.ContactId {
            return
        }
        if this.ActiveField {
            this.Dx += float64((point.GetX() - this.X)) * this.TouchSpeed
            this.Dy += float64((point.GetY() - this.Y)) * this.TouchSpeed
        }
        this.X = point.GetX()
        this.Y = point.GetY()
        this.Sampled = true
        if ended {
            this.Contact = false
            if this.ReleaseWithContact {
                this.Exit()
            }
        }
}


func (this *GDRelativePointer) Hover(mouseX int, mouseY int) {
        if !this.ActiveField || this.Contact || this.Sampled {
            return
        }
        this.Dx += float64(mouseX - this.X)
        this.Dy += float64(mouseY - this.Y)
        this.X = mouseX
        this.Y = mouseY
        this.Sampled = true
}


func (this *GDRelativePointer) FinishFrame() {
        this.Sampled = false
        this.Dx = 0.0
        this.Dy = 0.0
}

