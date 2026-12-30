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

// PlatformerTrajectory uses independent falling and jumping velocities. Positive Y points down. 
type GDPlatformerTrajectory struct {
}



func NewGDPlatformerTrajectory() *GDPlatformerTrajectory {
javaObject := new(GDPlatformerTrajectory)
 return JavaInit_NewGDPlatformerTrajectory(javaObject, javaObject) }
func JavaInit_NewGDPlatformerTrajectory(this *GDPlatformerTrajectory, javaSelf any) *GDPlatformerTrajectory {
    
    return this
}


func GDPlatformerTrajectory_JumpY(time float64, sustain float64, speed float64, gravity float64, maxFall float64) float64 {
        if gravity <= 0.0 {
            return -speed * time
        }
        var fallTime float64 = min(time, maxFall / gravity); _ = fallTime
        var falling float64 = gravity * fallTime * fallTime / 2.0 + maxFall * (time - fallTime); _ = falling
        var held float64 = min(time, sustain); _ = held
        var decay float64 = min(time - held, speed / gravity); _ = decay
        return falling - speed * (held + decay) + gravity * decay * decay / 2.0
}


func GDPlatformerTrajectory_PeakTime(sustain float64, speed float64, gravity float64, maxFall float64) float64 {
        if gravity <= 0.0 {
            return 0.0
        }
        if speed <= min(maxFall, gravity * sustain) {
            return speed / gravity
        }
        var peak float64 = (sustain + speed / gravity) / 2.0; _ = peak
        if peak <= maxFall / gravity {
            return peak
        }
        return sustain + (speed - maxFall) / gravity
}


func GDPlatformerTrajectory_SpeedForHeight(height float64, sustain float64, gravity float64, maxFall float64) float64 {
        if gravity <= 0.0 {
            return 0.0
        }
        var energy float64 = 2.0 * max(height, -(height)) * gravity; _ = energy
        var heldSpeed float64 = math.Sqrt(float64(energy)); _ = heldSpeed
        var change float64 = gravity * sustain; _ = change
        if heldSpeed <= min(change, maxFall) {
            return heldSpeed
        }
        var common float64 = math.Sqrt(float64(2.0 * (change * change + energy))); _ = common
        if common <= 2.0 * maxFall {
            return common - change
        }
        return maxFall - change + math.Sqrt(float64(max(0.0, change * change + energy - maxFall * maxFall)))
}


func GDPlatformerTrajectory_CrossingTime(y float64, descending bool, sustain float64, speed float64, gravity float64, maxFall float64) float64 {
        if gravity <= 0.0 || maxFall <= 0.0 {
            return 0.0
        }
        var peak float64 = GDPlatformerTrajectory_PeakTime(sustain, speed, gravity, maxFall); _ = peak
        if y <= GDPlatformerTrajectory_JumpY(peak, sustain, speed, gravity, maxFall) {
            return peak
        }
        if !descending && y >= 0.0 {
            return 0.0
        }
        var left float64 = func() float64 { if descending { return peak }; return 0.0 }(); _ = left
        var right float64 = func() float64 { if descending { return max(sustain + speed / gravity, maxFall / gravity) }; return peak }(); _ = right
        if descending {
            var terminalY float64 = GDPlatformerTrajectory_JumpY(right, sustain, speed, gravity, maxFall); _ = terminalY
            if y >= terminalY {
                return right + (y - terminalY) / maxFall
            }
        }
        for i := int(0); i < 48; i++ {
            var middle float64 = (left + right) / 2.0; _ = middle
            if (GDPlatformerTrajectory_JumpY(middle, sustain, speed, gravity, maxFall) < y) == descending {
                left = middle
            } else {
                right = middle
            }
        }
        return (left + right) / 2.0
}

