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

// Translate panel slider limits and steps to the native 0..100 thumb position. 
type GDPanelControls struct {
    Values *JavaTypedMap[IGDGameLayer, *Range]
    Pending *JavaTypedMap[IGDGameLayer, float64]
}


func (this *GDPanelControls) initFields() {
    this.Values = NewJavaTypedMap[IGDGameLayer, *Range]()
    this.Pending = NewJavaTypedMap[IGDGameLayer, float64]()
}

func NewGDPanelControls() *GDPanelControls {
javaObject := new(GDPanelControls)
 return JavaInit_NewGDPanelControls(javaObject, javaObject) }
func JavaInit_NewGDPanelControls(this *GDPanelControls, javaSelf any) *GDPanelControls {
    
    this.initFields()
    return this
}


func (this *GDPanelControls) Update(state *GDInstructionState, sliders IBasicArrayList, min_ float64, max_ float64, step float64, initial float64) {
sliders = JavaDesktopDynamic(sliders)

        for i := int(0); i < sliders.Size(); i++ {
            var slider IGDGameLayer = func() IGDGameLayer { value := any(sliders.Get(i)); if value == nil { var zero IGDGameLayer; return zero }; return value.(IGDGameLayer) }(); _ = slider
            if !this.Values.ContainsKey(slider) {
                var range_ *Range = NewRange(min_, max_, step); _ = range_
                this.Values.Put(slider, range_)
                range_.Assign(slider, func() float64 { if this.Pending.ContainsKey(slider) { return this.Pending.Remove(slider) }; return initial }())
            }
            var range_ *Range = Java_CollectionValue[*Range](this.Values.Get(slider)); _ = range_
            if !state.Enabled(slider, "PanelSpriteSlider") {
                if slider.Value() != range_.Percent {
                    slider.SetValue(range_.Percent)
                }
                continue
            }
            if state.Pressing(slider) {
                var x int = state.PressingX(slider); _ = x
                var width int = max(1, slider.GetX2() - slider.GetXP()); _ = width
                range_.Assign(slider, min_ + (max_ - min_) * float64((x - slider.GetXP())) / float64(width))
            } else if slider.Value() != range_.Percent {
                range_.Assign(slider, min_ + (max_ - min_) * float64(slider.Value()) / 100.0)
            }
        }
}


func (this *GDPanelControls) Set(layer IGDGameLayer, value float64) {
layer = JavaDesktopDynamic(layer)

        if this.Values.ContainsKey(layer) {
            this.Values.Get(layer).Assign(layer, value)
        } else {
            this.Pending.Put(layer, value)
        }
}


func (this *GDPanelControls) Get(layer IGDGameLayer) float64 {
layer = JavaDesktopDynamic(layer)

        return func() float64 { if this.Values.ContainsKey(layer) { return this.Values.Get(layer).Value }; return float64(layer.Value()) }()
}


func (this *GDPanelControls) Reset() {
        this.Values.Clear()
        this.Pending.Clear()
}

type Range struct {
    Min float64
    Max float64
    Step float64
    Value float64
    Percent int
}


func (this *Range) initFields() {
        
        
        
        
        
}
    

    func NewRange(min_ float64, max_ float64, step float64) *Range {
javaObject := new(Range)
 return JavaInit_NewRange(javaObject, javaObject, min_, max_, step) }
func JavaInit_NewRange(this *Range, javaSelf any, min_ float64, max_ float64, step float64) *Range {
        
        this.initFields()
            this.Min = min_
            this.Max = max_
            this.Step = step
        return this
    }
    

    func (this *Range) Assign(layer IGDGameLayer, input float64) {
layer = JavaDesktopDynamic(layer)

            var normalized float64 = func() float64 { if this.Step > 0.0 { return this.Min + float64(int64(math.Floor(float64((input - this.Min) / this.Step) + 0.5))) * this.Step }; return input }(); _ = normalized
            this.Value = max(this.Min, min(this.Max, normalized))
            this.Percent = func() int { if this.Max > this.Min { return int(int64(math.Floor(float64((this.Value - this.Min) * 100.0 / (this.Max - this.Min)) + 0.5))) }; return 0 }()
            layer.SetValue(this.Percent)
    }

