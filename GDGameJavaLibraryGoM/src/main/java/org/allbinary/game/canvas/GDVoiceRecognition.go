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

// The host decides whether and how to provide speech recognition. 
type GDVoiceRecognition struct {
    StatusField string
    ErrorField string
    ResultField string
    SuccessField bool
    FailedField bool
}


func (this *GDVoiceRecognition) initFields() {
    this.StatusField = ""
    this.ErrorField = ""
    this.ResultField = ""
    
    
}

func NewGDVoiceRecognition() *GDVoiceRecognition {
javaObject := new(GDVoiceRecognition)
 return JavaInit_NewGDVoiceRecognition(javaObject, javaObject) }
func JavaInit_NewGDVoiceRecognition(this *GDVoiceRecognition, javaSelf any) *GDVoiceRecognition {
    
    this.initFields()
    return this
}


func (this *GDVoiceRecognition) Listen(language string) {
        this.Reject("Speech recognition unavailable")
}


func (this *GDVoiceRecognition) Begin(message string) {
        this.SuccessField = false
        this.FailedField = false
        this.ErrorField = ""
        this.ResultField = ""
        this.StatusField = message
}


func (this *GDVoiceRecognition) Reject(message string) {
        this.Begin(message)
        this.ErrorField = message
        this.FailedField = true
}


func (this *GDVoiceRecognition) Recognized(text string) {
        this.Begin("Recognized")
        this.ResultField = text
        this.SuccessField = true
}


func (this *GDVoiceRecognition) Success() bool {
        return this.SuccessField
}


func (this *GDVoiceRecognition) Failed() bool {
        return this.FailedField
}


func (this *GDVoiceRecognition) Status() string {
        return this.StatusField
}


func (this *GDVoiceRecognition) Error() string {
        return this.ErrorField
}


func (this *GDVoiceRecognition) Result() string {
        return this.ResultField
}

