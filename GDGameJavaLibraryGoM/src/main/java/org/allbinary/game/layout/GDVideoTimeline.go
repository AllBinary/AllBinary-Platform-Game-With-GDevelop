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

// Playback clock for an imported silent clip with equally sized strips of video frames. 
type GDVideoTimeline struct {
    Frames int
    StripSize int
    Rate float64
    TimeField float64
    PlayingField bool
    LoopField bool
    MutedField bool
    ToggleHeld bool
    PlayingAtToggle bool
    VolumeField float64
}

var GDVideoTimeline_EMPTY *GDVideoTimeline 

func (this *GDVideoTimeline) initFields() {
    
    
    
    
    
    
    
    
    
    
}


func NewGDVideoTimeline(frames int, stripSize int, rate float64, loop bool, volume float64) *GDVideoTimeline {
javaObject := new(GDVideoTimeline)
 return JavaInit_NewGDVideoTimeline(javaObject, javaObject, frames, stripSize, rate, loop, volume) }
func JavaInit_NewGDVideoTimeline(this *GDVideoTimeline, javaSelf any, frames int, stripSize int, rate float64, loop bool, volume float64) *GDVideoTimeline {
GDVideoTimeline_EnsureInitialized()

    
    this.initFields()
        if frames < 0 || stripSize < 1 || !(rate > 0.0) {
            panic(errors.New(JavaDesktopString("Invalid video dimensions")))
        }
        this.Frames = frames
        this.StripSize = stripSize
        this.Rate = rate
        this.LoopField = loop
        this.VolumeField = max(0.0, min(100.0, volume))
    return this
}


func (this *GDVideoTimeline) ToggleRequested(down bool) bool {
        var edge bool = down && !this.ToggleHeld && this.Frames > 0; _ = edge
        if edge {
            this.PlayingAtToggle = this.PlayingField
        }
        this.ToggleHeld = down && this.Frames > 0
        return edge
}


func (this *GDVideoTimeline) Play() {
        if this.Frames == 0 {
            return
        }
        if this.TimeField >= this.Duration() {
            this.TimeField = 0.0
        }
        this.PlayingField = true
}


func (this *GDVideoTimeline) Pause() {
        this.PlayingField = false
}


func (this *GDVideoTimeline) Playing() bool {
        return this.PlayingField
}


func (this *GDVideoTimeline) WasPlaying() bool {
        return this.PlayingAtToggle
}


func (this *GDVideoTimeline) Looping() bool {
        return this.LoopField
}


func (this *GDVideoTimeline) Muted() bool {
        return this.MutedField
}


func (this *GDVideoTimeline) Loop(enabled bool) {
        if this.Frames > 0 {
            this.LoopField = enabled
        }
}


func (this *GDVideoTimeline) Mute(enabled bool) {
        if this.Frames > 0 {
            this.MutedField = enabled
        }
}


func (this *GDVideoTimeline) Volume_1(value float64) {
        if this.Frames > 0 {
            this.VolumeField = max(0.0, min(100.0, value))
        }
}

// Java overloads of GDVideoTimeline.volume
func (this *GDVideoTimeline) Volume(args ...any) any {
    for pass := 0; pass < 2; pass++ {
        if len(args) == 1 && Java_IsArg[float64](args[0], pass) {
            this.Volume_1(Java_Arg[float64](args[0]))
            return nil
        }
        if len(args) == 0 {
            return this.Volume_2()
        }
    }
    panic("No Java overload of GDVideoTimeline.volume for the arguments")
}


func (this *GDVideoTimeline) Volume_2() float64 {
        return this.VolumeField
}


func (this *GDVideoTimeline) Duration() float64 {
        return float64(this.Frames) / this.Rate
}


func (this *GDVideoTimeline) Time() float64 {
        return this.TimeField
}


func (this *GDVideoTimeline) Seek(seconds float64) {
        if this.Frames > 0 && !math.IsNaN(float64(seconds)) {
            this.TimeField = max(0.0, min(this.Duration(), seconds))
        }
}


func (this *GDVideoTimeline) Advance(milliseconds int64) {
        if !this.PlayingField || milliseconds <= 0 {
            return
        }
        this.TimeField += float64(milliseconds) * 0.001
        if this.TimeField >= this.Duration() {
            if this.LoopField {
                this.TimeField = float64(math.Mod(float64(this.TimeField), float64(this.Duration())))
            } else {
                this.TimeField = this.Duration()
                this.PlayingField = false
            }
        }
}


func (this *GDVideoTimeline) Frame() int {
        return max(0, min(this.Frames - 1, int((this.TimeField * this.Rate))))
}


func (this *GDVideoTimeline) Strip() int {
        return this.Frame() / this.StripSize
}


func (this *GDVideoTimeline) Offset() int {
        return this.Frame() % this.StripSize
}


var GDVideoTimeline_classInit JavaClassInit
func GDVideoTimeline_EnsureInitialized() {
GDVideoTimeline_classInit.Ensure(func() {
GDVideoTimeline_EMPTY = NewGDVideoTimeline(0, 1, 1.0, false, 0.0)
})
}
func GDVideoTimeline_EMPTY_Access() **GDVideoTimeline { GDVideoTimeline_EnsureInitialized(); return &GDVideoTimeline_EMPTY }
