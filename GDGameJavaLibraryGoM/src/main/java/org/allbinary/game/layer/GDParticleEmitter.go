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

// Software particles in scene coordinates. Active particles occupy the start of the array. 
type GDParticleEmitter struct {
    Particles []*Particle
    Random *Random
    Count int
    Remaining int
    Credit float64
    Flow float64
    AutoDestroy bool
    Radius float64
    Angle float64
    Arc float64
    Force float64
    ForceRange float64
    Lifetime float64
    LifeRange float64
    GravityX float64
    GravityY float64
    Start []int
    End []int
    Additive bool
    Line bool
    Width float64
    Height float64
    InitialSize float64
    SizeChange float64
    Texture []int
    TextureWidth int
    TextureHeight int
    Pixels []int
    Disk bool
    MinSpin float64
    SpinRange float64
}


func (this *GDParticleEmitter) initFields() {
    
    this.Random = NewRandom()
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    this.Texture = []int{-1}
    this.TextureWidth = 1
    this.TextureHeight = 1
    this.Pixels = make([]int, 0)
    
    
    
}


func NewGDParticleEmitter(capacity int, tank int, flow float64, autoDestroy bool, radius float64, fromAngle float64, toAngle float64, minForce float64, maxForce float64, minLife float64, maxLife float64, gravityX float64, gravityY float64, start []int, end []int, additive bool, line bool, width float64, height float64, initialSize float64, finalSize float64, resource string) *GDParticleEmitter {
javaObject := new(GDParticleEmitter)
 return JavaInit_NewGDParticleEmitter(javaObject, javaObject, capacity, tank, flow, autoDestroy, radius, fromAngle, toAngle, minForce, maxForce, minLife, maxLife, gravityX, gravityY, start, end, additive, line, width, height, initialSize, finalSize, resource) }
func JavaInit_NewGDParticleEmitter(this *GDParticleEmitter, javaSelf any, capacity int, tank int, flow float64, autoDestroy bool, radius float64, fromAngle float64, toAngle float64, minForce float64, maxForce float64, minLife float64, maxLife float64, gravityX float64, gravityY float64, start []int, end []int, additive bool, line bool, width float64, height float64, initialSize float64, finalSize float64, resource string) *GDParticleEmitter {
    
    this.initFields()
        this.Particles = make([]*Particle, max(1, capacity))
        this.Flow = flow
        this.AutoDestroy = autoDestroy
        this.Radius = radius
        this.Angle = fromAngle
        this.Arc = toAngle - fromAngle
        this.Force = minForce
        this.ForceRange = maxForce - minForce
        this.Lifetime = minLife
        this.LifeRange = maxLife - minLife
        this.GravityX = gravityX
        this.GravityY = gravityY
        this.Start = start
        this.End = end
        this.Additive = additive
        this.Line = line
        this.Width = width
        this.Height = height
        this.InitialSize = initialSize * 0.01
        this.SizeChange = (finalSize - initialSize) * 0.01
        if !line && !(len(resource) == 0) {
            var image IImage = GDWorldImage_Load(resource); _ = image
            this.TextureWidth = image.GetWidth()
            this.TextureHeight = image.GetHeight()
            this.Texture = make([]int, this.TextureWidth * this.TextureHeight)
            image.GetRGB(this.Texture, 0, this.TextureWidth, 0, 0, this.TextureWidth, this.TextureHeight)
        }
        this.Remaining = tank
    return this
}


func (this *GDParticleEmitter) ConfigureRendering(disk bool, minSpin float64, maxSpin float64) {
        this.Disk = disk
        this.MinSpin = (float64(minSpin) * math.Pi / 180)
        this.SpinRange = (float64(maxSpin - minSpin) * math.Pi / 180)
}


func (this *GDParticleEmitter) Size() int {
        return this.Count
}


func (this *GDParticleEmitter) Emit() {
        if this.Particles[this.Count] == nil {
            this.Particles[this.Count] = NewParticle()
        }
        var particle *Particle = this.Particles[Java_PostIncrement(&this.Count)]; _ = particle
        var direction float64 = (float64(this.Angle + this.Arc * float64(this.Random.NextDouble())) * math.Pi / 180); _ = direction
        var speed float64 = this.Force + this.ForceRange * float64(this.Random.NextDouble()); _ = speed
        var distance float64 = this.Radius * math.Sqrt(float64(this.Random.NextDouble())); _ = distance
        var bearing float64 = this.Random.NextDouble() * 2 * Math_PI; _ = bearing
        particle.X = distance * math.Cos(float64(bearing))
        particle.Y = distance * math.Sin(float64(bearing))
        particle.Vx = speed * math.Cos(float64(direction))
        particle.Vy = speed * math.Sin(float64(direction))
        particle.Age = 0.0
        particle.Spin = this.MinSpin + this.SpinRange * float64(this.Random.NextDouble())
        particle.Bearing = direction
        particle.Life = max(0.001, this.Lifetime + this.LifeRange * float64(this.Random.NextDouble()))
        if this.Remaining > 0 {
            this.Remaining--
        }
}


func (this *GDParticleEmitter) Step(elapsed int64) bool {
        var seconds float64 = float64(elapsed) * 0.001; _ = seconds
        for i := int(this.Count - 1); i >= 0; i-- {
            var particle *Particle = this.Particles[i]; _ = particle
            particle.Age += seconds
            if particle.Age >= particle.Life {
                this.Particles[i] = this.Particles[Java_PreDecrement(&this.Count)]
                this.Particles[this.Count] = particle
                continue
            }
            particle.X += (particle.Vx + this.GravityX * seconds * 0.5) * seconds
            particle.Y += (particle.Vy + this.GravityY * seconds * 0.5) * seconds
            particle.Vx += this.GravityX * seconds
            particle.Vy += this.GravityY * seconds
        }
        this.Credit += func() float64 { if this.Flow < 0.0 { return float64(len(this.Particles)) }; return this.Flow * seconds }()
        var requested int = int(this.Credit); _ = requested
        this.Credit -= float64(requested)
        for i := int(0); i < requested && this.Remaining != 0 && this.Count < len(this.Particles); i++ {
            this.Emit()
        }
        return this.AutoDestroy && this.Remaining == 0 && this.Count == 0
}


func (this *GDParticleEmitter) Channel(index int, t float64) int {
        return max(0, min(255, int((float64(this.Start[index]) + float64((this.End[index] - this.Start[index])) * t))))
}


func (this *GDParticleEmitter) Blend(index int, alpha int, red int, green int, blue int) {
        if alpha == 0 {
            return
        }
        var previous int = this.Pixels[index]; _ = previous
        var weight int = func() int { if this.Additive { return 255 }; return 255 - alpha }(); _ = weight
        var a int = min(255, alpha + (int(uint32(previous) >> (24))) * weight / 255); _ = a
        var r int = min(255, (red * alpha + ((int(uint32(previous) >> (16))) & 255) * weight) / 255); _ = r
        var g int = min(255, (green * alpha + ((int(uint32(previous) >> (8))) & 255) * weight) / 255); _ = g
        var b int = min(255, (blue * alpha + (previous & 255) * weight) / 255); _ = b
        this.Pixels[index] = (a << 24) | (r << 16) | (g << 8) | b
}


func (this *GDParticleEmitter) Paint(graphics IGraphics, x int, y int) {
graphics = JavaDesktopDynamic(graphics)

        if this.Count == 0 {
            return
        }
        var left int = Integer_MAX_VALUE; _ = left
        var top int = Integer_MAX_VALUE; _ = top
        var right int = Integer_MIN_VALUE; _ = right
        var bottom int = Integer_MIN_VALUE; _ = bottom
        var pad int = 2 + int(math.Ceil(float64((this.Width + this.Height) * max(this.InitialSize, this.InitialSize + this.SizeChange)))); _ = pad
        for i := int(0); i < this.Count; i++ {
            var p *Particle = this.Particles[i]; _ = p
            left = min(left, int(p.X) - pad)
            right = max(right, int(p.X) + pad)
            top = min(top, int(p.Y) - pad)
            bottom = max(bottom, int(p.Y) + pad)
        }
        left = max(left, graphics.GetClipX() - x)
        top = max(top, graphics.GetClipY() - y)
        right = min(right, graphics.GetClipX() + graphics.GetClipWidth() - x)
        bottom = min(bottom, graphics.GetClipY() + graphics.GetClipHeight() - y)
        var stride int = right - left; _ = stride
        var rows int = bottom - top; _ = rows
        if stride <= 0 || rows <= 0 {
            return
        }
        var length int = stride * rows; _ = length
        if len(this.Pixels) < length {
            this.Pixels = make([]int, length + length / 4)
        }
        Arrays_Fill(this.Pixels, 0, length, 0)
        for i := int(0); i < this.Count; i++ {
            var p *Particle = this.Particles[i]; _ = p
            var t float64 = p.Age / p.Life; _ = t
            var alpha int = this.Channel(3, t); _ = alpha
            var red int = this.Channel(0, t); _ = red
            var green int = this.Channel(1, t); _ = green
            var blue int = this.Channel(2, t); _ = blue
            var scale float64 = this.InitialSize + t * this.SizeChange; _ = scale
            var w int = max(1, int(int64(math.Floor(float64(this.Width * scale) + 0.5)))); _ = w
            var h int = max(1, int(int64(math.Floor(float64(this.Height * scale) + 0.5)))); _ = h
            var cx int = int(int64(math.Floor(float64(p.X) + 0.5))) - left; _ = cx
            var cy int = int(int64(math.Floor(float64(p.Y) + 0.5))) - top; _ = cy
            if this.Disk {
                for dy := int(max(-w, -cy)); dy <= min(w, rows - 1 - cy); dy++ {
                    var extent int = int(math.Sqrt(float64(float64(w) * float64(w) - float64(dy) * float64(dy)))); _ = extent
                    for dx := int(max(-extent, -cx)); dx <= min(extent, stride - 1 - cx); dx++ {
                        this.Blend((cy + dy) * stride + cx + dx, alpha, red, green, blue)
                    }
                }
            } else if this.Line {
                var direction float64 = func() float64 { if p.Spin == 0.0 && (p.Vx != 0.0 || p.Vy != 0.0) { return math.Atan2(float64(p.Vy), float64(p.Vx)) }; return p.Bearing + p.Age * p.Spin }(); _ = direction
                var cos float64 = math.Cos(float64(direction)); _ = cos
                var sin float64 = math.Sin(float64(direction)); _ = sin
                for j := int(-w / 2); j < w - w / 2; j++ {
                    for k := int(-h / 2); k < h - h / 2; k++ {
                        var px int = cx + int(int64(math.Floor(float64(cos * float64(j) - sin * float64(k)) + 0.5))); _ = px
                        var py int = cy + int(int64(math.Floor(float64(sin * float64(j) + cos * float64(k)) + 0.5))); _ = py
                        if px >= 0 && py >= 0 && px < stride && py < rows {
                            this.Blend(py * stride + px, alpha, red, green, blue)
                        }
                    }
                }
            } else if p.Spin != 0.0 {
                var cos float64 = math.Cos(float64(p.Age * p.Spin)); _ = cos
                var sin float64 = math.Sin(float64(p.Age * p.Spin)); _ = sin
                var radius int = int(math.Ceil(float64(math.Hypot(float64(w), float64(h)) / 2.0))); _ = radius
                for py := int(max(0, cy - radius)); py < min(rows, cy + radius); py++ {
                    for px := int(max(0, cx - radius)); px < min(stride, cx + radius); px++ {
                        var dx float64 = float64(px - cx) + 0.5; _ = dx
                        var dy float64 = float64(py - cy) + 0.5; _ = dy
                        var sx int = int(math.Floor(float64((0.5 + (dx * cos + dy * sin) / float64(w)) * float64(this.TextureWidth)))); _ = sx
                        var sy int = int(math.Floor(float64((0.5 + (dy * cos - dx * sin) / float64(h)) * float64(this.TextureHeight)))); _ = sy
                        if sx < 0 || sy < 0 || sx >= this.TextureWidth || sy >= this.TextureHeight {
                            continue
                        }
                        var sample int = this.Texture[sy * this.TextureWidth + sx]; _ = sample
                        this.Blend(py * stride + px, alpha * (int(uint32(sample) >> (24))) / 255, red * ((int(uint32(sample) >> (16))) & 255) / 255, green * ((int(uint32(sample) >> (8))) & 255) / 255, blue * (sample & 255) / 255)
                    }
                }
            } else {
                var ox int = cx - w / 2; _ = ox
                var oy int = cy - h / 2; _ = oy
                for py := int(max(0, oy)); py < min(rows, oy + h); py++ {
                    var sy int = (py - oy) * this.TextureHeight / h; _ = sy
                    for px := int(max(0, ox)); px < min(stride, ox + w); px++ {
                        var sample int = this.Texture[sy * this.TextureWidth + (px - ox) * this.TextureWidth / w]; _ = sample
                        this.Blend(py * stride + px, alpha * (int(uint32(sample) >> (24))) / 255, red * ((int(uint32(sample) >> (16))) & 255) / 255, green * ((int(uint32(sample) >> (8))) & 255) / 255, blue * (sample & 255) / 255)
                    }
                }
            }
        }
        for i := int(0); i < length; i++ {
            var pixel int = this.Pixels[i]; _ = pixel
            var alpha int = int(uint32(pixel) >> (24)); _ = alpha
            if alpha > 0 && alpha < 255 {
                this.Pixels[i] = (alpha << 24) | ((((int(uint32(pixel) >> (16))) & 255) * 255 / alpha) << 16) | ((((int(uint32(pixel) >> (8))) & 255) * 255 / alpha) << 8) | ((pixel & 255) * 255 / alpha)
            }
        }
        graphics.DrawRGB(this.Pixels, 0, stride, x + left, y + top, stride, rows, true)
}

type Particle struct {
    X float64
    Y float64
    Vx float64
    Vy float64
    Age float64
    Life float64
    Spin float64
    Bearing float64
}


func (this *Particle) initFields() {
        
        
        
        
        
        
        
        
}

func NewParticle() *Particle {
javaObject := new(Particle)
 return JavaInit_NewParticle(javaObject, javaObject) }
func JavaInit_NewParticle(this *Particle, javaSelf any) *Particle {
    
    this.initFields()
    return this
}

