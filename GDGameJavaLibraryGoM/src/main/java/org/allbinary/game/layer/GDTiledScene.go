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

// Projects the imported Tiled layers and per-cell animation sequences. 
type GDTiledScene struct {
    Maps *JavaTypedMap[string, *GDTiledScene_MapData]
    Atlas []int
    Frame []int
    Stride int
    Width int
    Height int
    Fps float64
    Elapsed float64
    LastIndex int
    LastMode string
    LastFile string
    LastFrame int
    Tick int
    File string
    Mode string
    Index int
    Speed float64
}

var GDTiledScene_EMPTY *GDTiledScene 

func (this *GDTiledScene) initFields() {
    this.Maps = NewJavaTypedMap[string, *GDTiledScene_MapData]()
    this.Atlas = make([]int, 0)
    this.Frame = make([]int, 0)
    
    
    
    
    
    this.LastIndex = -1
    this.LastMode = ""
    this.LastFile = ""
    this.LastFrame = -1
    
    this.File = ""
    this.Mode = ""
    
    
}




// Java overloads of new GDTiledScene
func NewGDTiledScene(args ...any) *GDTiledScene {
javaObject := new(GDTiledScene)
 return JavaInit_NewGDTiledScene(javaObject, javaObject, args...) }
func JavaInit_NewGDTiledScene(this *GDTiledScene, javaSelf any, args ...any) *GDTiledScene {
GDTiledScene_EnsureInitialized()

    for pass := 0; pass < 2; pass++ {
        if len(args) == 0 {
            return JavaInit_NewGDTiledScene_1(this, javaSelf)
        }
        if len(args) == 5 && Java_IsArg[string](args[0], pass) && Java_IsArg[string](args[1], pass) && Java_IsArg[int](args[2], pass) && Java_IsArg[float64](args[3], pass) && Java_IsArg[float64](args[4], pass) {
            return JavaInit_NewGDTiledScene_2(this, javaSelf, Java_Arg[string](args[0]), Java_Arg[string](args[1]), Java_Arg[int](args[2]), Java_Arg[float64](args[3]), Java_Arg[float64](args[4]))
        }
    }
    panic("No Java overload of new GDTiledScene for the arguments")
}
func NewGDTiledScene_1() *GDTiledScene {
javaObject := new(GDTiledScene)
 return JavaInit_NewGDTiledScene_1(javaObject, javaObject) }
func JavaInit_NewGDTiledScene_1(this *GDTiledScene, javaSelf any) *GDTiledScene {
GDTiledScene_EnsureInitialized()

    
    this.initFields()
    return this
}


func NewGDTiledScene_2(file string, mode string, index int, fps float64, speed float64) *GDTiledScene {
javaObject := new(GDTiledScene)
 return JavaInit_NewGDTiledScene_2(javaObject, javaObject, file, mode, index, fps, speed) }
func JavaInit_NewGDTiledScene_2(this *GDTiledScene, javaSelf any, file string, mode string, index int, fps float64, speed float64) *GDTiledScene {
GDTiledScene_EnsureInitialized()

    
    this.initFields()
        this.File = file
        this.Mode = mode
        this.Index = index
        this.Fps = fps
        this.Speed = speed
    return this
}


// throws Exception
func (this *GDTiledScene) Add(file string, texture string, w int, h int, tileSize int, animated bool, layers []string) {
        if len(this.Atlas) == 0 {
            var source IImage = GDWorldImage_Load(texture); _ = source
            this.Stride = source.GetWidth()
            this.Atlas = make([]int, this.Stride * source.GetHeight())
            source.GetRGB(this.Atlas, 0, this.Stride, 0, 0, this.Stride, source.GetHeight())
            this.Width = w
            this.Height = h
            this.Frame = make([]int, w * h)
        }
        if this.Width != w || this.Height != h {
            panic(errors.New(JavaDesktopString("Inconsistent map size " + file)))
        }
        this.Maps.Put(file, NewGDTiledScene_MapData(tileSize, animated, layers))
}


func (this *GDTiledScene) Update(image *GDWorldImage, milliseconds int64) {
        var map_ *GDTiledScene_MapData = Java_CollectionValue[*GDTiledScene_MapData](this.Maps.Get(this.File)); _ = map_
        if map_ == nil {
            panic(errors.New(JavaDesktopString("Unknown Tiled map " + this.File)))
        }
        if map_.Animated && this.Speed > 0.0 && this.Fps > 0.0 {
            this.Elapsed += float64(milliseconds) * 0.001 * this.Fps * this.Speed
            var frames int = int(this.Elapsed); _ = frames
            this.Tick += frames
            this.Elapsed -= float64(frames)
        }
        if this.Tick == this.LastFrame && this.Index == this.LastIndex && (this.Mode == this.LastMode) && (this.File == this.LastFile) {
            return
        }
        Arrays_Fill(this.Frame, 0)
        for i := int(0); i < len(map_.Layers); i++ {
            var layer []int = map_.Layers[i]; _ = layer
            if func() bool { if ("index" == this.Mode) { return i != this.Index }; return ("visible" == this.Mode) && layer[0] == 0 }() {
                continue
            }
            var size int = map_.TileSize; _ = size
            var offset int = 1; _ = offset
            for offset < len(layer) {
                var x int = layer[Java_PostIncrement(&offset)]; _ = x
                var y int = layer[Java_PostIncrement(&offset)]; _ = y
                var flags int = layer[Java_PostIncrement(&offset)]; _ = flags
                var count int = layer[Java_PostIncrement(&offset)]; _ = count
                var sample int = offset + Java_FloorMod(this.Tick, count) * 2; _ = sample
                var u int = layer[sample]; _ = u
                var v int = layer[sample + 1]; _ = v
                offset += count * 2
                for dy := int(0); dy < size; dy++ {
                    if y + dy < 0 || y + dy >= this.Height {
                        continue
                    }
                    var iy int = func() int { if (flags & 2) == 0 { return dy }; return size - 1 - dy }(); _ = iy
                    for dx := int(0); dx < size; dx++ {
                        if x + dx < 0 || x + dx >= this.Width {
                            continue
                        }
                        var ix int = func() int { if (flags & 4) == 0 { return dx }; return size - 1 - dx }(); _ = ix
                        var pixel int = func() int { if (flags & 1) == 0 { return this.Atlas[(v + iy) * this.Stride + u + ix] }; return this.Atlas[(v + ix) * this.Stride + u + iy] }(); _ = pixel
                        if int(uint32(pixel) >> (24)) != 0 {
                            this.Frame[(y + dy) * this.Width + x + dx] = pixel
                        }
                    }
                }
            }
        }
        this.LastFrame = this.Tick
        this.LastIndex = this.Index
        this.LastMode = this.Mode
        this.LastFile = this.File
        image.SetFrame(this.Frame)
}

type GDTiledScene_MapData struct {
    Layers [][]int
    Animated bool
    TileSize int
}


func (this *GDTiledScene_MapData) initFields() {
        
        
        
}
    

    func NewGDTiledScene_MapData(tileSize int, animated bool, layers []string) *GDTiledScene_MapData {
javaObject := new(GDTiledScene_MapData)
 return JavaInit_NewGDTiledScene_MapData(javaObject, javaObject, tileSize, animated, layers) }
func JavaInit_NewGDTiledScene_MapData(this *GDTiledScene_MapData, javaSelf any, tileSize int, animated bool, layers []string) *GDTiledScene_MapData {
GDTiledScene_EnsureInitialized()

        
        this.initFields()
            this.TileSize = tileSize
            this.Animated = animated
            this.Layers = make([][]int, len(layers))
            for i := int(0); i < len(layers); i++ {
                var tokens []string = strings.Split(layers[i], ","); _ = tokens
                this.Layers[i] = make([]int, len(tokens))
                for k := int(0); k < len(tokens); k++ {
                    this.Layers[i][k] = Java_ParseInt(tokens[k])
                }
            }
        return this
    }


var GDTiledScene_classInit JavaClassInit
func GDTiledScene_EnsureInitialized() {
GDTiledScene_classInit.Ensure(func() {
GDTiledScene_EMPTY = NewGDTiledScene()
})
}
func GDTiledScene_EMPTY_Access() **GDTiledScene { GDTiledScene_EnsureInitialized(); return &GDTiledScene_EMPTY }
