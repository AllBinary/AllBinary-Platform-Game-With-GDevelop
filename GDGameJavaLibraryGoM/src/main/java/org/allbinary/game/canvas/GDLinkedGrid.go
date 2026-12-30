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

// LinkTools searches expand from the targets through the caller's eligible objects. 
type GDLinkedGrid struct {
}

var GDLinkedGrid_DISTANCE string = "__linkTools.weightSum"


func NewGDLinkedGrid() *GDLinkedGrid {
    this := &GDLinkedGrid{}
    return this
}


func GDLinkedGrid_Enqueue(open *ArrayList, node *GDLinkedGrid_Node) {
        var left int = 0; _ = left
        var right int = open.Size(); _ = right
        for left < right {
            var middle int = (left + right) / 2; _ = middle
            var current *GDLinkedGrid_Node = Java_CollectionValue[*GDLinkedGrid_Node](open.Get(middle)); _ = current
            if current.Cost < node.Cost || (current.Cost == node.Cost && current.Depth < node.Depth) {
                right = middle
            } else {
                left = middle + 1
            }
        }
        open.Add(left, node)
}


// throws Exception
func GDLinkedGrid_PathAction(data *GDInstruction, operation string) bool {
        data.Collect(data.P(0), data.Selection)
        var terrain *ArrayList = NewArrayList(); _ = terrain
        var destinations *ArrayList = NewArrayList(); _ = destinations
        if (operation == "MoveTo") {
            data.Collect(data.P(2), terrain)
            data.Collect(data.P(3), destinations)
        }
        var result bool = false; _ = result
        for data.Selected = 0; data.Selected < data.Selection.Size(); data.Selected++ {
            var actor IGDGameLayer = Java_CollectionValue[IGDGameLayer](data.Selection.Get(data.Selected)); _ = actor
            if actor.IsDestroyed() {
                continue
            }
            if (operation == "MoveTo") {
                var motion *GDLinkedGrid_Motion = NewGDLinkedGrid_Motion(); _ = motion
                if motion.Route(data, actor, terrain, destinations, data.Text(data.P(4))) {
                    data.State.LinkMotion.Put(actor, motion)
                    result = true
                } else {
                    data.State.LinkMotion.Remove(actor)
                }
                continue
            }
            var motion *GDLinkedGrid_Motion = Java_CollectionValue[*GDLinkedGrid_Motion](data.State.LinkMotion.Get(actor)); _ = motion
            if motion == nil {
                continue
            }
            if (operation == "ForgetPath") {
                data.State.LinkMotion.Remove(actor)
                result = true
            } else if (operation == "HasReachedNode") && motion.AtNode || (operation == "HasReachedDestination") && motion.Arrived() || (operation == "IsMoving") && motion.Moving() {
                result = true
            }
        }
        return result
}


// throws Exception
func GDLinkedGrid_Reach(data *GDInstruction, node int, weighted bool) bool {
        var matches *GDInstanceSelection = data.State.Picks(node); _ = matches
        matches.Reset()
        var candidates *ArrayList = NewArrayList(); _ = candidates
        data.CollectScene(data.P(1), candidates)
        /* Otherwise - statement - ForEachStmt */
        data.Collect(data.P(1), candidates)
        var available *JavaTypedMap[IGDGameLayer, bool] = NewJavaTypedMap[IGDGameLayer, bool](); _ = available
        /* Otherwise - statement - ForEachStmt */
        var targets *ArrayList = NewArrayList(); _ = targets
        data.Collect(data.P(2), targets)
        if targets.IsEmpty() || available.IsEmpty() {
            return false
        }
        var initial string = func() string { if weighted { return data.Text(data.P(3)) }; return "" }(); _ = initial
        var limit float64 = data.N(func() int { if weighted { return 4 }; return 3 }()); _ = limit
        var costClass string = data.Text(data.P(func() int { if weighted { return 5 }; return 4 }())); _ = costClass
        var maxDepth float64 = func() float64 { if weighted { return data.N(6) }; return float64(Integer_MAX_VALUE) }(); _ = maxDepth
        var skipFirst bool = weighted && (strings.EqualFold("yes", data.P(7)) || strings.EqualFold("true", data.P(7))); _ = skipFirst
        var path string = "linktools_Cost." + costClass; _ = path
        var open *ArrayList = NewArrayList(); _ = open
        /* Otherwise - statement - ForEachStmt */
        var found bool = false; _ = found
        for !open.IsEmpty() {
            var current *GDLinkedGrid_Node = Java_CollectionValue[*GDLinkedGrid_Node](open.Remove(open.Size() - 1)); _ = current
            if float64(current.Depth) >= maxDepth {
                continue
            }
            var links IBasicArrayList = current.Layer.GDGameLayer_().LinkedGDGameLayerList; _ = links
            for i := int(0); i < links.Size(); i++ {
                var next IGDGameLayer = func() IGDGameLayer { value := any(links.Get(i)); if value == nil { var zero IGDGameLayer; return zero }; return value.(IGDGameLayer) }(); _ = next
                if !available.ContainsKey(next) {
                    continue
                }
                if !(len(costClass) == 0) && !data.Variables.Has(next.GDGameLayer_().GdObject, path) {
                    continue
                }
                var terrain float64 = func() float64 { if (len(costClass) == 0) { return 1.0 }; return data.NumericVariable(next.GDGameLayer_().GdObject, path) }(); _ = terrain
                var cost float64 = func() float64 { if terrain == 0.0 || weighted { return terrain }; return 1.0 }(); _ = cost
                if current.Cost + cost > limit {
                    continue
                }
                var sum float64 = func() float64 { if skipFirst && current.Depth == 0 { return current.Cost }; return current.Cost + cost }(); _ = sum
                available.Remove(next)
                matches.Include(next)
                found = true
                data.Variables.Set(next.GDGameLayer_().GdObject, GDLinkedGrid_DISTANCE, sum)
                GDLinkedGrid_Enqueue(open, NewGDLinkedGrid_Node(next, sum, current.Depth + 1))
            }
        }
        return found
}


// throws Exception
func GDLinkedGrid_Snap(data *GDInstruction) bool {
        var width float64 = data.N(2); _ = width
        var height float64 = data.N(3); _ = height
        if !(width > 0.0 && height > 0.0) {
            return false
        }
        var offsetX float64 = data.N(4); _ = offsetX
        var offsetY float64 = data.N(5); _ = offsetY
        data.Collect(data.P(1), data.Selection)
        /* Otherwise - statement - ForEachStmt */
        return true
}


// throws Exception
func GDLinkedGrid_LinkIsometric(data *GDInstruction) bool {
        var width float64 = data.N(3); _ = width
        var height float64 = data.N(4); _ = height
        if !(width > 0.0 && height > 0.0) {
            return false
        }
        var diagonal bool = strings.EqualFold("yes", data.P(5)) || strings.EqualFold("true", data.P(5)); _ = diagonal
        var neighbors *ArrayList = NewArrayList(); _ = neighbors
        data.Collect(data.P(1), data.Selection)
        data.Collect(data.P(2), neighbors)
        /* Otherwise - statement - ForEachStmt */
        return true
}


func GDLinkedGrid_InCell(x float64, y float64, width float64, height float64) bool {
        return max(x, -(x)) / width + max(y, -(y)) / height < 0.5
}

type GDLinkedGrid_Node struct {
    Layer IGDGameLayer
    Cost float64
    Depth int
}


func (this *GDLinkedGrid_Node) initFields() {
        
        
        
}
    

    func NewGDLinkedGrid_Node(layer IGDGameLayer, cost float64, depth int) *GDLinkedGrid_Node {
        this := &GDLinkedGrid_Node{}
        this.initFields()
            this.Layer = layer
            this.Cost = cost
            this.Depth = depth
        return this
    }

type GDLinkedGrid_Motion struct {
    Path *ArrayList
    Next int
    X float64
    Y float64
    Speed float64
    AtNode bool
}


func (this *GDLinkedGrid_Motion) initFields() {
        this.Path = NewArrayList()
        
        
        
        
        
}

func NewGDLinkedGrid_Motion() *GDLinkedGrid_Motion {
    this := &GDLinkedGrid_Motion{}
    this.initFields()
    return this
}
    

    func (this *GDLinkedGrid_Motion) Moving() bool {
            return this.Next < this.Path.Size()
    }
    

    func (this *GDLinkedGrid_Motion) Arrived() bool {
            return this.AtNode && !this.Moving()
    }
    

    // throws Exception
    func (this *GDLinkedGrid_Motion) Route(data *GDInstruction, actor IGDGameLayer, terrain *ArrayList, destinations *ArrayList, costClass string) bool {
            this.Path.Clear()
            this.Next = 0
            this.AtNode = false
            this.Speed = 0.0
            this.X = float64(actor.GDGameLayer_().GdObject.X())
            this.Y = float64(actor.GDGameLayer_().GdObject.Y())
            var toward *JavaTypedMap[IGDGameLayer, IGDGameLayer] = NewJavaTypedMap[IGDGameLayer, IGDGameLayer](); _ = toward
            var available *JavaTypedMap[IGDGameLayer, bool] = NewJavaTypedMap[IGDGameLayer, bool](); _ = available
            /* Otherwise - statement - ForEachStmt */
            var open *ArrayList = NewArrayList(); _ = open
            /* Otherwise - statement - ForEachStmt */
            var field string = "linktools_Cost." + costClass; _ = field
            for !open.IsEmpty() && !toward.ContainsKey(actor) {
                var current *GDLinkedGrid_Node = Java_CollectionValue[*GDLinkedGrid_Node](open.Remove(open.Size() - 1)); _ = current
                var linked IBasicArrayList = current.Layer.GDGameLayer_().LinkedGDGameLayerList; _ = linked
                for i := int(0); i < linked.Size(); i++ {
                    var adjacent IGDGameLayer = func() IGDGameLayer { value := any(linked.Get(i)); if value == nil { var zero IGDGameLayer; return zero }; return value.(IGDGameLayer) }(); _ = adjacent
                    if adjacent == actor {
                        toward.Put(actor, current.Layer)
                        break
                    }
                    if available.Remove(adjacent) == nil {
                        continue
                    }
                    if !(len(costClass) == 0) && !data.Variables.Has(adjacent.GDGameLayer_().GdObject, field) {
                        continue
                    }
                    var weight float64 = func() float64 { if (len(costClass) == 0) { return 1.0 }; return data.NumericVariable(adjacent.GDGameLayer_().GdObject, field) }(); _ = weight
                    toward.Put(adjacent, current.Layer)
                    GDLinkedGrid_Enqueue(open, NewGDLinkedGrid_Node(adjacent, current.Cost + weight, current.Depth + 1))
                }
            }
            var step IGDGameLayer = actor; _ = step
            for toward.ContainsKey(step) {
                var destination IGDGameLayer = Java_CollectionValue[IGDGameLayer](toward.Get(step)); _ = destination
                if destination.GDGameLayer_().GdObject.X() != step.GDGameLayer_().GdObject.X() || destination.GDGameLayer_().GdObject.Y() != step.GDGameLayer_().GdObject.Y() {
                    this.Path.Add([]int{destination.GDGameLayer_().GdObject.X(), destination.GDGameLayer_().GdObject.Y()})
                }
                step = destination
            }
            return this.Moving()
    }
    

    // throws Exception
    func (this *GDLinkedGrid_Motion) Step(actor IGDGameLayer, millis int64, acceleration float64, maximum float64, rotate bool, rotationSpeed float64, offset float64) {
            if !this.Moving() {
                return
            }
            var dt float64 = float64(millis) / 1000.0; _ = dt
            this.Speed = min(maximum, this.Speed + acceleration * dt)
            var target []int = Java_CollectionValue[[]int](this.Path.Get(this.Next)); _ = target
            var dx float64 = float64(float64(target[0])) - this.X; _ = dx
            var dy float64 = float64(float64(target[1])) - this.Y; _ = dy
            var remaining float64 = math.Hypot(float64(dx), float64(dy)); _ = remaining
            var travel float64 = this.Speed * dt; _ = travel
            this.AtNode = remaining <= travel
            if this.AtNode {
                this.X = float64(target[0])
                this.Y = float64(target[1])
                this.Next++
                if !this.Moving() {
                    this.Speed = 0.0
                }
            } else {
                this.X += dx * travel / remaining
                this.Y += dy * travel / remaining
            }
            if rotate {
                var heading float64 = (float64(math.Atan2(float64(dy), float64(dx))) * 180 / math.Pi) + offset; _ = heading
                var angle float64 = float64(actor.GDGameLayer_().GdObject.Angle()); _ = angle
                var turn float64 = math.Remainder(float64(heading - angle), float64(360)); _ = turn
                var maxTurn float64 = rotationSpeed * dt; _ = maxTurn
                actor.GDGameLayer_().GdObject.SetAngle(int16(int64(math.Floor(float64(angle + float64(max(-maxTurn, min(maxTurn, turn)))) + 0.5))), actor)
            }
            actor.SetPosition(int(int64(math.Floor(float64(this.X) + 0.5))), int(int64(math.Floor(float64(this.Y) + 0.5))), actor.GetZP())
            actor.UpdateGDObject(0)
    }

