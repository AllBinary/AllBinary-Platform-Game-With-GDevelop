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

// A vibration pattern alternates motor pulses and silent intervals, starting with a pulse. 
type GDDeviceVibration struct {
    Pattern []int
    Index int
    Remaining int
    PulseCountField int
    LastPulseField int
}

var GDDeviceVibration_Output *GDDeviceVibration__Output 
var GDDeviceVibration_PlatformInstalled bool
var GDDeviceVibration_EMPTY []int 

func (this *GDDeviceVibration) initFields() {
    this.Pattern = (*GDDeviceVibration_EMPTY_Access())
    
    
    
    
}

func NewGDDeviceVibration() *GDDeviceVibration {
javaObject := new(GDDeviceVibration)
 return JavaInit_NewGDDeviceVibration(javaObject, javaObject) }
func JavaInit_NewGDDeviceVibration(this *GDDeviceVibration, javaSelf any) *GDDeviceVibration {
GDDeviceVibration_EnsureInitialized()

    
    this.initFields()
    return this
}


func GDDeviceVibration_InstallPlatform(output *GDDeviceVibration__Output) {
GDDeviceVibration_EnsureInitialized()

        (*GDDeviceVibration_Output_Access()) = output
        GDDeviceVibration_PlatformInstalled = true
}


func GDDeviceVibration_InstallDisplay(output *GDDeviceVibration__Output) {
GDDeviceVibration_EnsureInitialized()

        if !GDDeviceVibration_PlatformInstalled {
            (*GDDeviceVibration_Output_Access()) = output
        }
}


func (this *GDDeviceVibration) PulseCount() int {
        return this.PulseCountField
}


func (this *GDDeviceVibration) LastPulse() int {
        return this.LastPulseField
}


func (this *GDDeviceVibration) Active() bool {
        return this.Index < len(this.Pattern)
}


func (this *GDDeviceVibration) Stop() {
        if this.Active() {
            (*GDDeviceVibration_Output_Access()).Vibrate(0)
        }
        this.Pattern = (*GDDeviceVibration_EMPTY_Access())
        this.Index = 0
        this.Remaining = 0
}


func (this *GDDeviceVibration) Start(duration int) {
        this.Stop()
        if duration > 0 {
            this.Play([]int{duration})
        }
}


func (this *GDDeviceVibration) StartPattern(text string) {
        var parts []string = strings.SplitN(text, ",", -1); _ = parts
        var values []int = make([]int, len(parts)); _ = values
        for i := int(0); i < len(parts); i++ {
            if tryControl1 := func() (tryControl1 int) {
                defer func() {
                    if recovered := recover(); recovered != nil {
                        invalid := Java_ToError(recovered)
                        _ = invalid
                tryControl1 = 1; return
                    }
                }()
                values[i] = max(0, Java_ParseInt(strings.TrimSpace(parts[i])))
                return
            }(); tryControl1 == 1 {
                return
            }
        }
        this.Stop()
        this.Play(values)
}


func (this *GDDeviceVibration) Play(values []int) {
        this.Pattern = values
        this.Remaining = values[0]
        this.Advance(0, true)
}


func (this *GDDeviceVibration) Advance_1(elapsed int64) {
        if elapsed > 0 {
            this.Advance(elapsed, false)
        }
}

// Java overloads of GDDeviceVibration.advance
func (this *GDDeviceVibration) Advance(args ...any) {
    for pass := 0; pass < 2; pass++ {
        if len(args) == 1 && Java_IsArg[int64](args[0], pass) {
            this.Advance_1(Java_Arg[int64](args[0]))
            return
        }
        if len(args) == 2 && Java_IsArg[int64](args[0], pass) && Java_IsArg[bool](args[1], pass) {
            this.Advance_2(Java_Arg[int64](args[0]), Java_Arg[bool](args[1]))
            return
        }
    }
    panic("No Java overload of GDDeviceVibration.advance for the arguments")
}


func (this *GDDeviceVibration) Advance_2(elapsed int64, starting bool) {
        if !this.Active() {
            return
        }
        var previous int = this.Index; _ = previous
        var delta int64 = max(0, elapsed); _ = delta
        for this.Active() && delta >= int64(this.Remaining) {
            delta -= int64(this.Remaining)
            this.Index++
            if this.Active() {
                this.Remaining = this.Pattern[this.Index]
            }
        }
        if !this.Active() {
            return
        }
        this.Remaining -= int(delta)
        if (this.Index & 1) == 0 && (previous != this.Index || starting) {
            this.PulseCountField++
            this.LastPulseField = this.Pattern[this.Index]
            (*GDDeviceVibration_Output_Access()).Vibrate(this.Remaining)
        }
}

type GDDeviceVibration__Output struct {
}


func NewGDDeviceVibration__Output() *GDDeviceVibration__Output {
javaObject := new(GDDeviceVibration__Output)
 return JavaInit_NewGDDeviceVibration__Output(javaObject, javaObject) }
func JavaInit_NewGDDeviceVibration__Output(this *GDDeviceVibration__Output, javaSelf any) *GDDeviceVibration__Output {
GDDeviceVibration_EnsureInitialized()

    
    return this
}
    

    func (this *GDDeviceVibration__Output) Vibrate(milliseconds int) {
    }


var GDDeviceVibration_classInit JavaClassInit
func GDDeviceVibration_EnsureInitialized() {
GDDeviceVibration_classInit.Ensure(func() {
GDDeviceVibration_Output = NewGDDeviceVibration__Output()
GDDeviceVibration_EMPTY = make([]int, 0)
})
}
func GDDeviceVibration_Output_Access() **GDDeviceVibration__Output { GDDeviceVibration_EnsureInitialized(); return &GDDeviceVibration_Output }
func GDDeviceVibration_EMPTY_Access() *[]int { GDDeviceVibration_EnsureInitialized(); return &GDDeviceVibration_EMPTY }
