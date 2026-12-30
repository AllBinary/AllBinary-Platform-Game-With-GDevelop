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

// Preserve contacts that begin and end between two GDevelop event passes. 
type GDPhysicsContacts struct {
    Previous *JavaTypedMap[*Body, bool]
    Current *JavaTypedMap[*Body, bool]
}


func (this *GDPhysicsContacts) initFields() {
    this.Previous = NewJavaTypedMap[*Body, bool]()
    this.Current = NewJavaTypedMap[*Body, bool]()
}

func NewGDPhysicsContacts() *GDPhysicsContacts {
javaObject := new(GDPhysicsContacts)
 return JavaInit_NewGDPhysicsContacts(javaObject, javaObject) }
func JavaInit_NewGDPhysicsContacts(this *GDPhysicsContacts, javaSelf any) *GDPhysicsContacts {
    
    this.initFields()
    return this
}


func (this *GDPhysicsContacts) Begin(body *Body) {
        this.Previous.Clear()
        for edge := (*ContactEdge)(body.GetContactList()); edge != nil; edge = edge.Next {
            if edge.Contact.IsTouching() {
                this.Previous.Put(edge.Other, true)
            }
        }
        this.Current.Clear()
}


func (this *GDPhysicsContacts) Sample(body *Body) {
        for edge := (*ContactEdge)(body.GetContactList()); edge != nil; edge = edge.Next {
            if edge.Contact.IsTouching() {
                this.Current.Put(edge.Other, true)
            }
        }
}


func (this *GDPhysicsContacts) Touching(other *Body, started bool) bool {
        return this.Current.ContainsKey(other) && (!started || !this.Previous.ContainsKey(other))
}

