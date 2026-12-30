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

// Cell paths with rectangular obstacle costs, in layer coordinates. 
type GDPathMotion struct {
    Provider Navigation
    ObstaclesField *ArrayList
    SpeedLimits *JavaTypedMap[IGDGameLayer, float64]
    Grids *JavaTypedMap[IGDGameLayer, []int]
    Routes *JavaTypedMap[IGDGameLayer, *Route]
    NavigationCells string
    OriginX int
    OriginY int
    Columns int
    Rows int
    CellWidth int
    CellHeight int
    NavigationObstacles string
}

var GDPathMotion_GRID Navigation 
var GDPathMotion_Factory NavigationFactory 
var GDPathMotion_EMPTY *GDPathMotion 

func (this *GDPathMotion) initFields() {
    this.Provider = (*GDPathMotion_GRID_Access())
    this.ObstaclesField = NewArrayList()
    this.SpeedLimits = NewJavaTypedMap[IGDGameLayer, float64]()
    this.Grids = NewJavaTypedMap[IGDGameLayer, []int]()
    this.Routes = NewJavaTypedMap[IGDGameLayer, *Route]()
    this.NavigationCells = ""
    
    
    
    
    
    
    this.NavigationObstacles = ""
}

func NewGDPathMotion() *GDPathMotion {
javaObject := new(GDPathMotion)
 return JavaInit_NewGDPathMotion(javaObject, javaObject) }
func JavaInit_NewGDPathMotion(this *GDPathMotion, javaSelf any) *GDPathMotion {
GDPathMotion_EnsureInitialized()

    
    this.initFields()
    return this
}


func GDPathMotion_RegisterNavigation(factory NavigationFactory) {
factory = JavaDesktopDynamic(factory)

GDPathMotion_EnsureInitialized()

        (*GDPathMotion_Factory_Access()) = factory
}


func (this *GDPathMotion) MovingAround(layer IGDGameLayer, angle float64, tolerance float64) bool {
layer = JavaDesktopDynamic(layer)

        var route *Route = Java_CollectionValue[*Route](this.Routes.Get(layer)); _ = route
        return route != nil && route.Speed > 0.0 && max(math.Remainder(float64(route.Heading - angle), float64(360)), -(math.Remainder(float64(route.Heading - angle), float64(360)))) <= tolerance
}


func (this *GDPathMotion) Speed(layer IGDGameLayer) float64 {
layer = JavaDesktopDynamic(layer)

        var route *Route = Java_CollectionValue[*Route](this.Routes.Get(layer)); _ = route
        return func() float64 { if route == nil { return 0.0 }; return route.Speed }()
}


func (this *GDPathMotion) Found(layer IGDGameLayer) bool {
layer = JavaDesktopDynamic(layer)

        var route *Route = Java_CollectionValue[*Route](this.Routes.Get(layer)); _ = route
        return route != nil && !route.Pending && !route.FailedRefresh && !route.Points.IsEmpty()
}


func (this *GDPathMotion) Paint(layer IGDGameLayer, graphics IGraphics, x int, y int) {
graphics = JavaDesktopDynamic(graphics)

layer = JavaDesktopDynamic(layer)

        var route *Route = Java_CollectionValue[*Route](this.Routes.Get(layer)); _ = route
        if route == nil || route.Pending {
            return
        }
        var previous int = graphics.GetColor(); _ = previous
        graphics.SetColor(0x4a4a4a)
        var startX int = x + layer.GDGameLayer_().GdObject.GDObject_().Width / 2; _ = startX
        var startY int = y + layer.GDGameLayer_().GdObject.GDObject_().Height / 2; _ = startY
        for index := int(route.Next); index < route.Points.Size(); index++ {
            var node []int = Java_CollectionValue[[]int](route.Points.Get(index)); _ = node
            var nextX int = x + node[0] - layer.GDGameLayer_().GdObject.X() + layer.GDGameLayer_().GdObject.GDObject_().Width / 2; _ = nextX
            var nextY int = y + node[1] - layer.GDGameLayer_().GdObject.Y() + layer.GDGameLayer_().GdObject.GDObject_().Height / 2; _ = nextY
            graphics.DrawLine(startX, startY, nextX, nextY)
            graphics.DrawLine(startX, startY + 1, nextX, nextY + 1)
            startX = nextX
            startY = nextY
        }
        graphics.SetColor(previous)
}


func (this *GDPathMotion) Limit(layer IGDGameLayer) float64 {
layer = JavaDesktopDynamic(layer)

        return this.SpeedLimits.GetOrDefault(layer, 0.0)
}


func (this *GDPathMotion) SetSpeedLimit(layer IGDGameLayer, limit float64) {
layer = JavaDesktopDynamic(layer)

        this.SpeedLimits.Put(layer, max(0.0, limit))
}


func (this *GDPathMotion) ContainsObstacle(obstacle IGDGameLayer) bool {
obstacle = JavaDesktopDynamic(obstacle)

        return !(len(this.NavigationCells) == 0) && strings.Contains(this.NavigationObstacles, "|" + obstacle.GDGameLayer_().GdObject.GDObject_().Name + "|")
}


// throws Exception
func (this *GDPathMotion) Traversable(x int, y int) bool {
        return this.Cost(x, y, 0, 0) > 0.0
}


func (this *GDPathMotion) SetNavigation(cells string, x int, y int, width int, height int, cellWidth int, cellHeight int, obstacles string) {
        if this.Columns == width && this.Rows == height && this.OriginX == x && this.OriginY == y && this.CellWidth == cellWidth && this.CellHeight == cellHeight && (this.NavigationCells == cells) && (this.NavigationObstacles == obstacles) {
            return
        }
        if len(cells) != width * height || cellWidth < 1 || cellHeight < 1 {
            panic(errors.New(JavaDesktopString("Invalid scene navigation dimensions")))
        }
        this.Provider = (*GDPathMotion_Factory_Access()).Bake(cells, width, height)
        this.NavigationCells = cells
        this.NavigationObstacles = obstacles
        this.OriginX = x
        this.OriginY = y
        this.Columns = width
        this.Rows = height
        this.CellWidth = cellWidth
        this.CellHeight = cellHeight
}


func (this *GDPathMotion) DistanceSquared(layer IGDGameLayer) int {
layer = JavaDesktopDynamic(layer)

        var route *Route = Java_CollectionValue[*Route](this.Routes.Get(layer)); _ = route
        if route == nil {
            return 0
        }
        var dx float64 = float64(layer.GDGameLayer_().GdObject.X() - route.TargetX); _ = dx
        var dy float64 = float64(layer.GDGameLayer_().GdObject.Y() - route.TargetY); _ = dy
        return int((dx * dx + dy * dy))
}


func (this *GDPathMotion) Moving(layer IGDGameLayer) bool {
layer = JavaDesktopDynamic(layer)

        return this.Found(layer) && this.Speed(layer) > 0.0
}


func (this *GDPathMotion) Reached(layer IGDGameLayer) bool {
layer = JavaDesktopDynamic(layer)

        return !this.Routes.ContainsKey(layer)
}


// throws Exception
func (this *GDPathMotion) StepNavigation(layer IGDGameLayer, state *GDInstructionState, behavior string, elapsed int64, speed float64, acceleration float64, rotate bool, rotation float64, offset float64, prefix string, directions int, directionOffset float64) {
layer = JavaDesktopDynamic(layer)

        if !state.Enabled(layer, behavior) {
            this.Routes.Hashtable.Remove(layer)
            return
        }
        var width int = max(1, this.CellWidth); _ = width
        var height int = max(1, this.CellHeight); _ = height
        this.Step(layer, elapsed, width, height, true, speed, acceleration, rotate, rotation, offset, 0, this.OriginX, this.OriginY)
        if !this.Moving(layer) || directions <= 0 || (len(prefix) == 0) {
            return
        }
        var route *Route = Java_CollectionValue[*Route](this.Routes.Get(layer)); _ = route
        var angle float64 = route.Heading - directionOffset; _ = angle
        var direction int = Java_FloorMod(int(int64(math.Floor(float64(angle * float64(directions) / 360.0) + 0.5))), directions); _ = direction
        var animation string = layer.GDGameLayer_().GdObject.GetAnimation(prefix + JavaDesktopString(direction)); _ = animation
        if layer.GDGameLayer_().GdObject.SetAnimation(animation) {
            layer.ResetAnimation()
        }
}


func (this *GDPathMotion) Clear() {
        this.Provider = (*GDPathMotion_GRID_Access())
        this.NavigationCells = ""
        this.ObstaclesField.Clear()
        this.SpeedLimits.Clear()
        this.Grids.Clear()
        this.Routes.Clear()
}


func (this *GDPathMotion) BeginFrame() {
        this.ObstaclesField.Clear()
}


func (this *GDPathMotion) Obstacles(objects IBasicArrayList, blocked bool, cost float64) {
objects = JavaDesktopDynamic(objects)

        this.ObstaclesField.Add(NewGDPathMotion_Obstacle(objects, func() float64 { if blocked { return float64(-1) }; return max(1.0, cost) }()))
}


// throws Exception
func (this *GDPathMotion) Destination(layer IGDGameLayer, x int, y int) {
layer = JavaDesktopDynamic(layer)

        var previous *Route = Java_CollectionValue[*Route](this.Routes.Get(layer)); _ = previous
        if previous != nil && previous.TargetX == x && previous.TargetY == y {
            previous.FailedRefresh = false
            return
        }
        var route *Route = NewRoute(layer.GDGameLayer_().GdObject, x, y); _ = route
        if previous != nil && int64(math.Floor(float64(previous.X) + 0.5)) == int64(layer.GDGameLayer_().GdObject.X()) && int64(math.Floor(float64(previous.Y) + 0.5)) == int64(layer.GDGameLayer_().GdObject.Y()) {
            route.X = previous.X
            route.Y = previous.Y
            route.Speed = previous.Speed
            route.Angle = previous.Angle
            route.Heading = previous.Heading
        }
        this.Routes.Put(layer, route)
        var grid []int = Java_CollectionValue[[]int](this.Grids.Get(layer)); _ = grid
        if grid != nil {
            this.Plan(route, layer, grid[0], grid[1], grid[2] != 0, grid[3], grid[4], grid[5])
            if route.Points.IsEmpty() && previous != nil && previous.Next < previous.Points.Size() && int64(math.Floor(float64(previous.X) + 0.5)) == int64(layer.GDGameLayer_().GdObject.X()) && int64(math.Floor(float64(previous.Y) + 0.5)) == int64(layer.GDGameLayer_().GdObject.Y()) {
                previous.FailedRefresh = true
                this.Routes.Put(layer, previous)
            }
        }
}


// throws Exception
func (this *GDPathMotion) CellCost(costs []float64, index int, x int, y int, borderX int, borderY int) float64 {
        if costs[index] == 0.0 {
            costs[index] = this.Cost(x, y, borderX, borderY)
        }
        return costs[index]
}


// throws Exception
func (this *GDPathMotion) Cost(x int, y int, borderX int, borderY int) float64 {
        if !(len(this.NavigationCells) == 0) {
            var col int = Java_FloorDiv(x - this.OriginX, this.CellWidth); _ = col
            var row int = Java_FloorDiv(y - this.OriginY, this.CellHeight); _ = row
            if col < 0 || row < 0 || col >= this.Columns || row >= this.Rows {
                return float64(-1)
            }
            return float64(func() int { if rune(this.NavigationCells[row * this.Columns + col]) == '1' { return -1 }; return 1 }())
        }
        var rate float64 = 1.0; _ = rate
        for set := range Java_DesktopRange[*GDPathMotion_Obstacle](this.ObstaclesField) { _ = set;
            for i := int(0); i < set.Objects.Size(); i++ {
                var obstacle IGDGameLayer = func() IGDGameLayer { value := any(set.Objects.Get(i)); if value == nil { var zero IGDGameLayer; return zero }; return value.(IGDGameLayer) }(); _ = obstacle
                if obstacle.IsDestroyed() {
                    continue
                }
                var obj IGDObject = obstacle.GDGameLayer_().GdObject; _ = obj
                if x >= obj.X() - borderX && x < obj.X() + obj.GDObject_().Width + borderX && y >= obj.Y() - borderY && y < obj.Y() + obj.GDObject_().Height + borderY {
                    if set.Cost < 0.0 {
                        return float64(-1)
                    }
                    rate = max(rate, set.Cost)
                }
            }
        }
        return rate
}


// throws Exception
func (this *GDPathMotion) Plan(route *Route, layer IGDGameLayer, width int, height int, diagonal bool, border int, offsetX int, offsetY int) {
layer = JavaDesktopDynamic(layer)

        route.Pending = false
        var obj IGDObject = layer.GDGameLayer_().GdObject; _ = obj
        if this.Provider != (*GDPathMotion_GRID_Access()) {
            this.FindRoute(obj.X(), obj.Y(), route.TargetX, route.TargetY, route.Points)
            return
        }
        var halfWidth int = func() int { if layer.HasPathOrigin() || !(len(this.NavigationCells) == 0) { return 0 }; return obj.GDObject_().Width / 2 }(); _ = halfWidth
        var halfHeight int = func() int { if layer.HasPathOrigin() || !(len(this.NavigationCells) == 0) { return 0 }; return obj.GDObject_().Height / 2 }(); _ = halfHeight
        var borderX int = halfWidth + border; _ = borderX
        var borderY int = halfHeight + border; _ = borderY
        var sx int = Java_FloorDiv(obj.X() + halfWidth - offsetX, width); _ = sx
        var sy int = Java_FloorDiv(obj.Y() + halfHeight - offsetY, height); _ = sy
        var tx int = Java_FloorDiv(route.TargetX + halfWidth - offsetX, width); _ = tx
        var ty int = Java_FloorDiv(route.TargetY + halfHeight - offsetY, height); _ = ty
        if ((int32(sx) != int32(tx)) || (int32(sy) != int32(ty))) && this.Cost(offsetX + tx * width + width / 2, offsetY + ty * height + height / 2, borderX, borderY) < 0.0 {
            return
        }
        var left int = min(sx, tx) - 32; _ = left
        var top int = min(sy, ty) - 32; _ = top
        var cols int = max(tx - sx, -(tx - sx)) + 65; _ = cols
        var rows int = max(ty - sy, -(ty - sy)) + 65; _ = rows
        if cols < 1 || rows < 1 || int64(cols) * int64(rows) > 1000000 {
            return
        }
        var size int = cols * rows; _ = size
        var start int = (sy - top) * cols + sx - left; _ = start
        var end int = (ty - top) * cols + tx - left; _ = end
        var distances []float64 = make([]float64, size); _ = distances
        var costs []float64 = make([]float64, size); _ = costs
        var parent []int = make([]int, size); _ = parent
        var visited []bool = make([]bool, size); _ = visited
        var queue IPriorityQueue = Java_NewNaturalQueue[*GDPathMotion_Node](); _ = queue
        queue.Add(NewGDPathMotion_Node(start, 0.0))
        for !queue.IsEmpty() {
            var id int = Java_CollectionValue[*GDPathMotion_Node](queue.Remove()).Id; _ = id
            if visited[id] {
                continue
            }
            visited[id] = true
            if (int32(id) == int32(end)) {
                break
            }
            var x int = id % cols; _ = x
            var y int = id / cols; _ = y
            for dy := int(-1); dy <= 1; dy++ {
                for dx := int(-1); dx <= 1; dx++ {
                    if (!diagonal && dx * dy != 0) || x + dx < 0 || x + dx >= cols || y + dy < 0 || y + dy >= rows {
                        continue
                    }
                    var next int = id + dx + dy * cols; _ = next
                    if visited[next] {
                        continue
                    }
                    var px int = offsetX + (x + dx + left) * width + width / 2; _ = px
                    var py int = offsetY + (y + dy + top) * height + height / 2; _ = py
                    var cost float64 = this.CellCost(costs, next, px, py, borderX, borderY); _ = cost
                    if cost < 0.0 || (dx * dy != 0 && (this.CellCost(costs, next - dx, px - dx * width, py, borderX, borderY) < 0.0 || this.CellCost(costs, next - dy * cols, px, py - dy * height, borderX, borderY) < 0.0)) {
                        continue
                    }
                    var d float64 = distances[id] + math.Hypot(float64(dx * width), float64(dy * height)) * cost; _ = d
                    if distances[next] != 0.0 && distances[next] <= d {
                        continue
                    }
                    distances[next] = d
                    parent[next] = id
                    queue.Add(NewGDPathMotion_Node(next, d + math.Hypot(float64((tx - x - dx - left) * width), float64((ty - y - dy - top) * height))))
                }
            }
        }
        if !visited[end] {
            return
        }
        route.Points.Add([]int{route.TargetX, route.TargetY})
        if (int32(end) != int32(start)) {
            for v := int(parent[end]); (int32(v) != int32(start)); v = parent[v] {
                route.Points.Add([]int{offsetX + (v % cols + left) * width + width / 2 - halfWidth, offsetY + (v / cols + top) * height + height / 2 - halfHeight})
            }
        }
        Java_ReverseList(route.Points)
}


// throws Exception
func (this *GDPathMotion) FindRoute(x int, y int, tx int, ty int, points *ArrayList) {
        if !this.Traversable(x, y) || !this.Traversable(tx, ty) {
            return
        }
        var path []float32 = this.Provider.FindPath(float32(Java_FloorDiv(x - this.OriginX, this.CellWidth)) + 0.5, float32(Java_FloorDiv(y - this.OriginY, this.CellHeight)) + 0.5, float32(Java_FloorDiv(tx - this.OriginX, this.CellWidth)) + 0.5, float32(Java_FloorDiv(ty - this.OriginY, this.CellHeight)) + 0.5); _ = path
        if len(path) == 0 {
            return
        }
        for i := int(3); i < len(path) - 3; i += 3 {
            points.Add([]int{this.OriginX + int(math.Floor(float64(path[i] * float32(this.CellWidth)) + 0.5)), this.OriginY + int(math.Floor(float64(path[i + 1] * float32(this.CellHeight)) + 0.5))})
        }
        points.Add([]int{tx, ty})
}


// throws Exception
func (this *GDPathMotion) Step(layer IGDGameLayer, milliseconds int64, cellWidth int, cellHeight int, diagonal bool, speed float64, acceleration float64, rotate bool, rotationSpeed float64, offset float64, border int, offsetX int, offsetY int) {
layer = JavaDesktopDynamic(layer)

        var route *Route = Java_CollectionValue[*Route](this.Routes.Get(layer)); _ = route
        if !this.Grids.ContainsKey(layer) {
            this.Grids.Put(layer, []int{max(1, cellWidth), max(1, cellHeight), func() int { if diagonal { return 1 }; return 0 }(), border, offsetX, offsetY})
        }
        if route == nil || milliseconds <= 0 {
            return
        }
        var obj IGDObject = layer.GDGameLayer_().GdObject; _ = obj
        if route.Pending {
            this.Plan(route, layer, max(1, cellWidth), max(1, cellHeight), diagonal, border, offsetX, offsetY)
        }
        var seconds float64 = float64(milliseconds) * 0.001; _ = seconds
        var limitSpeed float64 = Java_CollectionValue[float64](this.SpeedLimits.GetOrDefault(layer, speed)); _ = limitSpeed
        route.Speed = func() float64 { if acceleration > 0.0 { return min(limitSpeed, route.Speed + acceleration * seconds) }; return limitSpeed }()
        var remaining float64 = route.Speed * seconds; _ = remaining
        for route.Next < route.Points.Size() && remaining > 0.0 {
            var point []int = Java_CollectionValue[[]int](route.Points.Get(route.Next)); _ = point
            var dx float64 = float64(float64(point[0])) - route.X; _ = dx
            var dy float64 = float64(float64(point[1])) - route.Y; _ = dy
            var distance float64 = math.Hypot(float64(dx), float64(dy)); _ = distance
            if distance > 0.0 {
                route.Heading = (float64(math.Atan2(float64(dy), float64(dx))) * 180 / math.Pi)
            }
            if rotate && distance > 0.0 {
                var turn float64 = math.Remainder(float64(route.Heading + offset - route.Angle), float64(360)); _ = turn
                var limit float64 = rotationSpeed * seconds; _ = limit
                route.Angle += max(-limit, min(turn, limit))
                obj.SetAngle(int16(int64(math.Floor(float64(route.Angle) + 0.5))), layer)
            }
            if distance <= remaining {
                route.X = float64(point[0])
                route.Y = float64(point[1])
                remaining -= distance
                route.Next++
            } else {
                route.X += dx * remaining / distance
                route.Y += dy * remaining / distance
                break
            }
        }
        if !route.Points.IsEmpty() {
            obj.SetX(int(int64(math.Floor(float64(route.X) + 0.5))))
            obj.SetY(int(int64(math.Floor(float64(route.Y) + 0.5))))
            layer.UpdatePosition()
        }
        if route.Next >= route.Points.Size() {
            this.Routes.Hashtable.Remove(layer)
        }
}

// Java anonymous class body: new Navigation() { ... }
type GDPathMotion_Anonymous1 struct {
}

func NewGDPathMotion_Anonymous1() *GDPathMotion_Anonymous1 {
javaObject := new(GDPathMotion_Anonymous1)
 return JavaInit_NewGDPathMotion_Anonymous1(javaObject, javaObject) }
func JavaInit_NewGDPathMotion_Anonymous1(this *GDPathMotion_Anonymous1, javaSelf any) *GDPathMotion_Anonymous1 {
GDPathMotion_EnsureInitialized()

    
    return this
}

    func (this *GDPathMotion_Anonymous1) FindPath(x float32, y float32, tx float32, ty float32) []float32 {
            return make([]float32, 0)
    }

// Java anonymous class body: new NavigationFactory() { ... }
type GDPathMotion_Anonymous2 struct {
}

func NewGDPathMotion_Anonymous2() *GDPathMotion_Anonymous2 {
javaObject := new(GDPathMotion_Anonymous2)
 return JavaInit_NewGDPathMotion_Anonymous2(javaObject, javaObject) }
func JavaInit_NewGDPathMotion_Anonymous2(this *GDPathMotion_Anonymous2, javaSelf any) *GDPathMotion_Anonymous2 {
GDPathMotion_EnsureInitialized()

    
    return this
}

    func (this *GDPathMotion_Anonymous2) Bake(cells string, columns int, rows int) Navigation {
            return (*GDPathMotion_GRID_Access())
    }

// Optional mesh providers work in grid units and return XYZ triples with both endpoints. 
type Navigation interface {
    FindPath(startX float32, startY float32, endX float32, endY float32) []float32
}


type NavigationFactory interface {
    Bake(cells string, columns int, rows int) Navigation
}


type GDPathMotion_Obstacle struct {
    Objects IBasicArrayList
    Cost float64
}


func (this *GDPathMotion_Obstacle) initFields() {
        
        
}
    

    func NewGDPathMotion_Obstacle(objects IBasicArrayList, cost float64) *GDPathMotion_Obstacle {
objects = JavaDesktopDynamic(objects)

javaObject := new(GDPathMotion_Obstacle)
 return JavaInit_NewGDPathMotion_Obstacle(javaObject, javaObject, objects, cost) }
func JavaInit_NewGDPathMotion_Obstacle(this *GDPathMotion_Obstacle, javaSelf any, objects IBasicArrayList, cost float64) *GDPathMotion_Obstacle {
objects = JavaDesktopDynamic(objects)

GDPathMotion_EnsureInitialized()

        
        this.initFields()
            this.Objects = objects
            this.Cost = cost
        return this
    }

type GDPathMotion_Node struct {
    Id int
    Score float64
}

// Implements Comparable


func (this *GDPathMotion_Node) initFields() {
        
        
}
    

    func NewGDPathMotion_Node(id int, score float64) *GDPathMotion_Node {
javaObject := new(GDPathMotion_Node)
 return JavaInit_NewGDPathMotion_Node(javaObject, javaObject, id, score) }
func JavaInit_NewGDPathMotion_Node(this *GDPathMotion_Node, javaSelf any, id int, score float64) *GDPathMotion_Node {
GDPathMotion_EnsureInitialized()

        
        this.initFields()
            this.Id = id
            this.Score = score
        return this
    }
    

    func (this *GDPathMotion_Node) CompareTo(other *GDPathMotion_Node) int {
            return Double_Compare(this.Score, other.Score)
    }

type Route struct {
    Points *ArrayList
    X float64
    Y float64
    Speed float64
    Angle float64
    Heading float64
    TargetX int
    TargetY int
    Next int
    Pending bool
    FailedRefresh bool
}


func (this *Route) initFields() {
        this.Points = NewArrayList()
        
        
        
        
        
        
        
        
        this.Pending = true
        
}
    

    func NewRoute(anyType IGDObject, x int, y int) *Route {
anyType = JavaDesktopDynamic(anyType)

javaObject := new(Route)
 return JavaInit_NewRoute(javaObject, javaObject, anyType, x, y) }
func JavaInit_NewRoute(this *Route, javaSelf any, anyType IGDObject, x int, y int) *Route {
anyType = JavaDesktopDynamic(anyType)

        
        this.initFields()
            this.X = float64(anyType.X())
            this.Y = float64(anyType.Y())
            this.Angle = float64(anyType.Angle())
            this.TargetX = x
            this.TargetY = y
        return this
    }


var GDPathMotion_classInit JavaClassInit
func GDPathMotion_EnsureInitialized() {
GDPathMotion_classInit.Ensure(func() {
GDPathMotion_GRID = NewGDPathMotion_Anonymous1()
GDPathMotion_Factory = NewGDPathMotion_Anonymous2()
GDPathMotion_EMPTY = NewGDPathMotion()
})
}
func GDPathMotion_GRID_Access() *Navigation { GDPathMotion_EnsureInitialized(); return &GDPathMotion_GRID }
func GDPathMotion_Factory_Access() *NavigationFactory { GDPathMotion_EnsureInitialized(); return &GDPathMotion_Factory }
func GDPathMotion_EMPTY_Access() **GDPathMotion { GDPathMotion_EnsureInitialized(); return &GDPathMotion_EMPTY }
