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

// Literal audio referenced only by extension events has no scene-specific factory. 
type GDExtensionSound struct {
    CompositeSound
}



func NewGDExtensionSound(fileName string) *GDExtensionSound {
    this := &GDExtensionSound{}
        this.CompositeSound = *NewCompositeSound("resource:/wav/" + fileName)
    return this
}

