/*
 * 
 * To change this template, choose Tools | Templates 
 * and open the template in the editor.  
 */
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

type GDFlagResources struct {
    FlagGameResources
}

var GDFlagResources_Instance any = NullUtil_GetInstance().NULL_OBJECT


func GDFlagResources_GetInstance() *FlagGameResources {
        if GDFlagResources_Instance == NullUtil_GetInstance().NULL_OBJECT {
            GDFlagResources_Instance = NewGDFlagResources()
        }
        return func() *GDFlagResources { value := any(GDFlagResources_Instance); if value == nil { var zero *GDFlagResources; return zero }; return value.(*GDFlagResources) }()
}


func NewGDFlagResources() *GDFlagResources {
    this := &GDFlagResources{}
    this.FlagGameResources = *NewFlagGameResources()
        var ROOT string = "/gd_flag"; _ = ROOT
        var SMALL string = "_64_by_64.png"; _ = SMALL
        var MEDIUM string = SMALL; _ = MEDIUM
        var SIZE_FOUR string = SMALL; _ = SIZE_FOUR
        var SIZE_FIVE string = SMALL; _ = SIZE_FIVE
        var SIZE_SIX string = SMALL; _ = SIZE_SIX
        var SIZE []string = []string{SMALL, MEDIUM, SIZE_FOUR, SIZE_FIVE, SIZE_SIX}; _ = SIZE
        this.FlagGameResources.Init(ROOT, SIZE)
        this.NAME = "Player Waypoint"
    return this
}

