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
    Values *WeakHashMap[*GDGameLayer, *GDPanelControls_Range]
    Pending *WeakHashMap[*GDGameLayer, float64]
}


func (this *GDPanelControls) initFields() {
    this.Values = NewWeakHashMap()
    this.Pending = NewWeakHashMap()
}

func NewGDPanelControls() *GDPanelControls {
    this := &GDPanelControls{}
    this.initFields()
    return this
}


func (this *GDPanelControls) Update(state *GDInstructionState, sliders IBasicArrayList, min_ float64, max_ float64, step float64, initial float64) {
        for i := int(0); i < sliders.Size(); i++ {
            var slider *GDGameLayer = func() *GDGameLayer { value := any(sliders.Get(i)); if value == nil { var zero *GDGameLayer; return zero }; return value.(*GDGameLayer) }(); _ = slider
            if !this.Values.ContainsKey(slider) {
                var range_ *GDPanelControls_Range = NewGDPanelControls_Range(min_, max_, step); _ = range_
                this.Values.Put(slider, range_)
                range_.Assign(slider, func() any { if this.Pending.ContainsKey(slider) { return this.Pending.Remove(slider) }; return initial }())
            }
            var range_ *GDPanelControls_Range = this.Values.Get(slider); _ = range_
            if !state.Enabled(slider, "PanelSpriteSlider") {
                if slider.Value() != range_.Percent {
                    slider.SetValue(range_.Percent)
                }
                continue
            }
            if state.Pressing(slider) {
                var x int = state.PressingX(slider); _ = x
                var width int = max(1, slider.GetX2() - slider.GetXP()); _ = width
                range_.Assign(slider, min_ + (max_ - min_) * (x - slider.GetXP()) / width)
            } else if slider.Value() != range_.Percent {
                range_.Assign(slider, min_ + (max_ - min_) * float64(slider.Value()) / 100.0)
            }
        }
}


func (this *GDPanelControls) Set(layer *GDGameLayer, value float64) {
        if this.Values.ContainsKey(layer) {
            this.Values.Get(layer).Assign(layer, value)
        } else {
            this.Pending.Put(layer, value)
        }
}


func (this *GDPanelControls) Get(layer *GDGameLayer) float64 {
        return func() float64 { if this.Values.ContainsKey(layer) { return this.Values.Get(layer).Value }; return layer.Value() }()
}


func (this *GDPanelControls) Reset() {
        this.Values.Clear()
        this.Pending.Clear()
}

type GDPanelControls_Range struct {
    Min float64
    Max float64
    Step float64
    Value float64
    Percent int
}


func (this *GDPanelControls_Range) initFields() {
        
        
        
        
        
}
    

    func NewGDPanelControls_Range(min_ float64, max_ float64, step float64) *GDPanelControls_Range {
        this := &GDPanelControls_Range{}
        this.initFields()
            this.Min = min_
            this.Max = max_
            this.Step = step
        return this
    }
    

    func (this *GDPanelControls_Range) Assign(layer *GDGameLayer, input float64) {
            var normalized float64 = func() float64 { if this.Step > 0.0 { return this.Min + int64(math.Floor(float64((input - this.Min) / this.Step) + 0.5)) * this.Step }; return input }(); _ = normalized
            this.Value = float64(max(this.Min, float64(min(this.Max, normalized))))
            this.Percent = func() int { if this.Max > this.Min { return int(int64(math.Floor(float64((this.Value - this.Min) * 100.0 / (this.Max - this.Min)) + 0.5))) }; return 0 }()
            layer.SetValue(this.Percent)
    }

