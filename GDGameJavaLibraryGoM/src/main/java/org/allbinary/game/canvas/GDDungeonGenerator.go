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

// Event extension implemented with tile coordinates. Positive cells are one-based room IDs. 
type GDDungeonGenerator struct {
    Random *Random
    Width int
    Height int
    Tiles []int
    RoomsField *ArrayList
    Steps int
    Restarts int
}

var GDDungeonGenerator_CORRIDOR int = -1
var GDDungeonGenerator_FLOOR int = -2
var GDDungeonGenerator_MAX_CELLS int = 65536

func (this *GDDungeonGenerator) initFields() {
    
    
    
    
    this.RoomsField = NewArrayList()
    
    
}


func NewGDDungeonGenerator(width int, height int, random *Random) *GDDungeonGenerator {
javaObject := new(GDDungeonGenerator)
 return JavaInit_NewGDDungeonGenerator(javaObject, javaObject, width, height, random) }
func JavaInit_NewGDDungeonGenerator(this *GDDungeonGenerator, javaSelf any, width int, height int, random *Random) *GDDungeonGenerator {
    
    this.initFields()
        if width < 3 || height < 3 || width > GDDungeonGenerator_MAX_CELLS / height {
            panic(errors.New(JavaDesktopString("Invalid dungeon grid")))
        }
        this.Width = width
        this.Height = height
        this.Tiles = make([]int, width * height)
        this.Random = random
    return this
}


func (this *GDDungeonGenerator) Range(min_ int, max_ int) int {
        return min_ + this.Random.NextInt(max(1, max_ - min_ + 1))
}


func (this *GDDungeonGenerator) Free(x int, y int, w int, h int) bool {
        for row := int(y - 1); row <= y + h; row++ {
            for col := int(x - 1); col <= x + w; col++ {
                if this.Tiles[row * this.Width + col] != 0 {
                    return false
                }
            }
        }
        return true
}


func (this *GDDungeonGenerator) Rooms(count int, minW int, maxW int, minH int, maxH int, attempts int, thickness int, loop bool, extra int) {
        if minW > this.Width - 2 || minH > this.Height - 2 {
            return
        }
        for attempt := int(0); attempt < attempts && this.RoomsField.Size() < count; attempt++ {
            var w int = this.Range(max(1, minW), min(this.Width - 2, maxW)); _ = w
            var h int = this.Range(max(1, minH), min(this.Height - 2, maxH)); _ = h
            var x int = this.Range(1, this.Width - w - 1); _ = x
            var y int = this.Range(1, this.Height - h - 1); _ = y
            if !this.Free(x, y, w, h) {
                continue
            }
            this.RoomsField.Add([]int{x, y, w, h})
            for row := int(y); row < y + h; row++ {
                for col := int(x); col < x + w; col++ {
                    this.Tiles[row * this.Width + col] = this.RoomsField.Size()
                }
            }
        }
        var size int = this.RoomsField.Size(); _ = size
        if size < 2 {
            return
        }
        for i := int(1); i < size; i++ {
            this.Join(i - 1, i, thickness)
        }
        if loop && size > 2 {
            this.Join(size - 1, 0, thickness)
        }
        for i := int(0); i < extra; i++ {
            var start int = this.Random.NextInt(size); _ = start
            this.Join(start, (start + this.Range(1, size - 1)) % size, thickness)
        }
}


func (this *GDDungeonGenerator) Join(from int, to int, thickness int) {
        var a []int = Java_CollectionValue[[]int](this.RoomsField.Get(from)); _ = a
        var b []int = Java_CollectionValue[[]int](this.RoomsField.Get(to)); _ = b
        var x int = a[0] + a[2] / 2; _ = x
        var y int = a[1] + a[3] / 2; _ = y
        var targetX int = b[0] + b[2] / 2; _ = targetX
        var targetY int = b[1] + b[3] / 2; _ = targetY
        var horizontal bool = this.Random.NextBoolean(); _ = horizontal
        var size int = max(1, min(thickness, min(this.Width, this.Height))); _ = size
        for (int32(x) != int32(targetX)) || (int32(y) != int32(targetY)) {
            if (int32(x) != int32(targetX)) && (horizontal || (int32(y) == int32(targetY))) {
                x += func() int { if x < targetX { return 1 }; return -1 }()
            } else {
                y += func() int { if y < targetY { return 1 }; return -1 }()
            }
            for row := int(max(1, y - size / 2)); row < min(this.Height - 1, y + (size + 1) / 2); row++ {
                for col := int(max(1, x - size / 2)); col < min(this.Width - 1, x + (size + 1) / 2); col++ {
                    var cell int = row * this.Width + col; _ = cell
                    if this.Tiles[cell] == 0 {
                        this.Tiles[cell] = GDDungeonGenerator_CORRIDOR
                    }
                }
            }
            this.Steps++
        }
}


func (this *GDDungeonGenerator) Cave(fraction float64, brush int, border int) {
        var margin int = max(1, border); _ = margin
        if margin > (min(this.Width, this.Height) - 1) / 2 {
            return
        }
        var target int = min((this.Width - 2 * margin) * (this.Height - 2 * margin), int(int64(math.Floor(float64(min(1.0, fraction) * float64(len(this.Tiles))) + 0.5)))); _ = target
        var frontier []int = make([]int, len(this.Tiles)); _ = frontier
        var queued []bool = make([]bool, len(this.Tiles)); _ = queued
        var center int = this.Height / 2 * this.Width + this.Width / 2; _ = center
        var head int = center; _ = head
        frontier[0] = head
        queued[head] = true
        var active int = 1; _ = active
        var carved int = 0; _ = carved
        var retraced int = 0; _ = retraced
        var directions []int = []int{1, -1, this.Width, -this.Width}; _ = directions
        var size int = max(1, min(brush, min(this.Width, this.Height))); _ = size
        for carved < target && active > 0 {
            if retraced >= size * 4 {
                var index int = this.Random.NextInt(active); _ = index
                head = frontier[index]
                frontier[index] = frontier[Java_PreDecrement(&active)]
                if this.Tiles[head] != 0 {
                    continue
                }
                this.Restarts++
            }
            var previous int = carved; _ = previous
            var x int = head % this.Width; _ = x
            var y int = head / this.Width; _ = y
            for row := int(max(margin, y - size / 2)); row < min(this.Height - margin, y + (size + 1) / 2); row++ {
                for col := int(max(margin, x - size / 2)); col < min(this.Width - margin, x + (size + 1) / 2); col++ {
                    var cell int = row * this.Width + col; _ = cell
                    if this.Tiles[cell] != 0 {
                        continue
                    }
                    this.Tiles[cell] = GDDungeonGenerator_FLOOR
                    carved++
                    for delta := range Java_DesktopRange[int](directions) { _ = delta;
                        var next int = cell + delta; _ = next
                        var nx int = next % this.Width; _ = nx
                        var ny int = next / this.Width; _ = ny
                        if !queued[next] && this.Tiles[next] == 0 && nx >= margin && nx < this.Width - margin && ny >= margin && ny < this.Height - margin {
                            frontier[Java_PostIncrement(&active)] = next
                            queued[next] = true
                        }
                    }
                }
            }
            this.Steps++
            retraced = func() int { if (int32(previous) == int32(carved)) { return retraced + 1 }; return 0 }()
            var next int = head + directions[this.Random.NextInt(4)]; _ = next
            if next % this.Width < margin || next % this.Width >= this.Width - margin || next / this.Width < margin || next / this.Width >= this.Height - margin {
                head = center
                this.Restarts++
            } else {
                head = next
            }
        }
}


func (this *GDDungeonGenerator) Neighbors(cell int) int {
        var count int = 0; _ = count
        for dy := int(-1); dy <= 1; dy++ {
            for dx := int(-1); dx <= 1; dx++ {
                var x int = cell % this.Width + dx; _ = x
                var y int = cell / this.Width + dy; _ = y
                if (dx == 0 && dy == 0) || x < 0 || y < 0 || x >= this.Width || y >= this.Height {
                    continue
                }
                var adjacent int = this.Tiles[y * this.Width + x]; _ = adjacent
                if adjacent != 0 {
                    count++
                }
            }
        }
        return count
}


func (this *GDDungeonGenerator) Entrance(cell int) bool {
        return this.Tiles[cell] == GDDungeonGenerator_CORRIDOR && (this.Tiles[cell - 1] > 0 || this.Tiles[cell + 1] > 0 || this.Tiles[cell - this.Width] > 0 || this.Tiles[cell + this.Width] > 0)
}


func GDDungeonGenerator_Enabled(value string) bool {
        return strings.EqualFold("yes", value) || strings.EqualFold("true", value) || ("1" == value)
}


// throws Exception
func GDDungeonGenerator_Generate(call *GDInstruction, cave bool, objects *JavaTypedMap[string, *GDExtensionObjectList], images *JavaTypedMap[string, string]) bool {
        var tile int = int(call.N(1)); _ = tile
        var width int = int(call.N(2)); _ = width
        var height int = int(call.N(3)); _ = height
        if tile <= 0 || width < 3 || height < 3 || width > GDDungeonGenerator_MAX_CELLS / height || tile > Integer_MAX_VALUE / max(width, height) {
            return false
        }
        var map_ *GDDungeonGenerator = NewGDDungeonGenerator(width, height, call.State.InstanceRandom); _ = map_
        var layer string = GDInstructionOperands_Unquote(call.P(func() int { if cave { return 6 }; return 8 }())); _ = layer
        var clear_ bool = GDDungeonGenerator_Enabled(call.P(func() int { if cave { return 11 }; return 19 }())); _ = clear_
        var floor string = call.P(5); _ = floor
        var wall string = call.P(func() int { if cave { return 12 }; return 20 }()); _ = wall
        if !objects.ContainsKey(floor) || (!cave && !objects.ContainsKey(call.P(6))) {
            return false
        }
        if cave {
            map_.Cave(call.N(8), int(call.N(9)), int(call.N(10)))
        } else {
            map_.Rooms(int(call.N(7)), int(call.N(9)), int(call.N(10)), int(call.N(11)), int(call.N(12)), int(call.N(15)), int(call.N(17)), GDDungeonGenerator_Enabled(call.P(16)), int(call.N(18)))
        }
        call.Variables.Set(call.Scene, "__DungeonGenerator.StepsTaken", map_.Steps)
        call.Variables.Set(call.Scene, "__DungeonGenerator.WalkerRestarts", map_.Restarts)
        var state *GDInstructionState = call.State; _ = state
        if state.DungeonLayers.Add(layer) {
            state.CenterWorldView(layer, (width * tile - call.Util.SceneWindowWidth()) / 2, (height * tile - call.Util.SceneWindowHeight()) / 2)
            var preview float64 = call.NumericVariable(call.Scene, "ZoomTarget"); _ = preview
            if preview > 0.0 {
                state.SetCameraZoom(layer, preview)
            }
        }
        for i := int(0); i < map_.RoomsField.Size(); i++ {
            var bounds []int = Java_CollectionValue[[]int](map_.RoomsField.Get(i)); _ = bounds
            var room IGDGameLayer = GDDungeonGenerator_Place(state, objects.Get(floor), images.Get(floor), layer, tile * bounds[0], tile * bounds[1], tile * bounds[2], tile * bounds[3]); _ = room
            state.Variables.Set(room.GDGameLayer_().GdObject, "__DungeonGenerator.RoomID", i + 1)
            state.Variables.Set(room.GDGameLayer_().GdObject, "__DungeonGenerator.RoomWidth", bounds[2])
            state.Variables.Set(room.GDGameLayer_().GdObject, "__DungeonGenerator.RoomHeight", bounds[3])
            state.Variables.Set(room.GDGameLayer_().GdObject, "__DungeonGenerator.Visited", true)
        }
        for cell := int(0); cell < len(map_.Tiles); cell++ {
            var kind int = int(map_.Tiles[cell]); _ = kind
            if kind > 0 {
                continue
            }
            var name string; _ = name
            if kind == GDDungeonGenerator_FLOOR {
                name = floor
            } else if kind == GDDungeonGenerator_CORRIDOR {
                name = call.P(6)
            } else if objects.ContainsKey(wall) && map_.Neighbors(cell) != 0 {
                name = wall
            } else if !clear_ && objects.ContainsKey(call.P(4)) {
                name = call.P(4)
            } else {
                continue
            }
            var item IGDGameLayer = GDDungeonGenerator_Place(state, objects.Get(name), images.Get(name), layer, tile * (cell % width), tile * (cell / width), tile, tile); _ = item
            if kind == GDDungeonGenerator_CORRIDOR {
                state.Variables.Set(item.GDGameLayer_().GdObject, "__DungeonGenerator.IsRoomEntrance", func() int { if map_.Entrance(cell) { return 1 }; return 0 }())
            } else if kind == GDDungeonGenerator_FLOOR && GDDungeonGenerator_Enabled(call.P(13)) {
                state.Variables.Set(item.GDGameLayer_().GdObject, "__DungeonGenerator.Neighbors", map_.Neighbors(cell))
            }
        }
        return true
}


// throws Exception
func GDDungeonGenerator_Place(state *GDInstructionState, factory *GDExtensionObjectList, image string, layer string, x int, y int, width int, height int) IGDGameLayer {
        var item IGDGameLayer = factory.CreateSized(state, x, y, layer, width, height, func() []*GDWorldImage { if (len(image) == 0) { return (*GDObject_NO_SHARED_FRAME_Access()) }; return state.WorldImage(image) }()); _ = item
        item.SetTextGeometry(width, height)
        item.GDGameLayer_().ViewZoom = state.CameraZoom(layer)
        item.GDGameLayer_().ViewOriginX = state.CameraLeft(layer)
        item.GDGameLayer_().ViewOriginY = state.CameraTop(layer)
        return item
}

