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

// Event-based extension wrapper with a fresh parameter and object scope on every invocation. 
type GDExtensionExpression struct {
    GDNode
    Game IGDGlobals
    Registry any
    Names []string
    Result any
}


func (this *GDExtensionExpression) initFields() {
    
    
    
    this.Result = 0
}


func NewGDExtensionExpression(id int, game IGDGlobals, registry any, names []string) *GDExtensionExpression {
game = JavaDesktopDynamic(game)

javaObject := new(GDExtensionExpression)
 return JavaInit_NewGDExtensionExpression(javaObject, javaObject, id, game, registry, names) }
func JavaInit_NewGDExtensionExpression(this *GDExtensionExpression, javaSelf any, id int, game IGDGlobals, registry any, names []string) *GDExtensionExpression {
game = JavaDesktopDynamic(game)

    
        JavaInit_NewGDNode(&this.GDNode, javaSelf, id)
        this.initFields()
        this.Game = game
        this.Names = names
        this.Registry = registry
    return this
}


func (this *GDExtensionExpression) ProcessExtensionParams(objects []any, ints []int, longs []int64, floats []float32) bool {
        var frame *GDExtensionExpression_Frame = NewGDExtensionExpression_Frame(GDSceneGlobals_Current(), this.Game, this.Registry); _ = frame
        if objects != nil && len(objects) > 0 && func() bool { _, ok := any(objects[0]).(*HashMap); return ok }() {
            for entry := range Java_DesktopRange[Entry]((func() *JavaTypedMap[any, any] { value := any(objects[0]); if value == nil { var zero *JavaTypedMap[any, any]; return zero }; return value.(*JavaTypedMap[any, any]) }()).EntrySet()) { _ = entry;
                if func() bool { _, ok := any(entry.GetValue()).(IGDGameLayer); return ok }() {
                    frame.Bind(JavaDesktopString(entry.GetKey()), entry.GetValue())
                }
            }
        }
        for i := int(1); i < len(this.Names); i++ {
            if objects != nil && i < len(objects) && objects[i] != nil {
                frame.Bind(this.Names[i], objects[i])
            } else if ints != nil && i < len(ints) {
                frame.Bind(this.Names[i], ints[i])
            }
        }
        if tryControl1, tryResult1 := func() (tryControl1 int, tryResult1 bool) {
            defer func() {
                if recovered := recover(); recovered != nil {
                    problem := Java_ToError(recovered)
                    _ = problem
            panic(errors.New(JavaDesktopString(problem)))
                }
            }()
            if objects != nil && len(objects) > 0 && func() bool { _, ok := any(objects[0]).([][]string); return ok }() {
                for entry := range Java_DesktopRange[[]string](func() [][]string { value := any(objects[0]); if value == nil { var zero [][]string; return zero }; return value.([][]string) }()) { _ = entry;
                    frame.DefaultValue(entry[0], entry[1], entry[2])
                }
            }
            this.Evaluate(frame)
            this.Result = func() any { if frame.HasReturn { return frame.Returned }; return JavaDesktopString(frame.Result) }()
            tryControl1, tryResult1 = 1, true; return
            return
        }(); tryControl1 == 1 {
            return tryResult1
        }
        panic("unreachable")
    panic("unreachable")
}


// throws Exception
func (this *GDExtensionExpression) ApplyTo(caller *GDInstruction, layer IGDGameLayer, defaults [][]string) {
layer = JavaDesktopDynamic(layer)

        var args []any = make([]any, len(this.Names)); _ = args
        args[0] = defaults
        args[1] = layer
        args[2] = caller.P(1)
        for i := int(3); i < len(args); i++ {
            var argument string = caller.P(i - 1); _ = argument
            if this.NumericParameter(i) {
                args[i] = JavaDesktopString(caller.N(i - 1))
            } else {
                args[i] = argument
            }
        }
        this.ProcessExtensionParams(args, make([]int, len(args)), make([]int64, len(args)), make([]float32, len(args)))
}


// throws Exception
func (this *GDExtensionExpression) ProcessBehavior(scene IGDSceneGlobals, params []string, types []string, index int, picks []IGDGameLayer, factories ...*GDExtensionObjectList) bool {
scene = JavaDesktopDynamic(scene)

        var frame *GDExtensionExpression_Frame = NewGDExtensionExpression_Frame(scene, this.Game, this.Registry); _ = frame
        var layers *ArrayList = NewArrayList(); _ = layers
        frame.Context = picks
        frame.Collect(params[0], layers)
        for i := int(0); i < layers.Size(); i++ {
            var layer IGDGameLayer = Java_CollectionValue[IGDGameLayer](layers.Get(i)); _ = layer
            if index >= 0 && (int32(i) != int32(index)) {
                continue
            }
            if len(picks) > 0 && !GDExtensionExpression_Contains(picks, layer) && GDExtensionExpression_HasSelection(picks, layers) {
                continue
            }
            var args []any = make([]any, len(this.Names)); _ = args
            args[1] = layer
            for p := int(1); p < len(types) && p < len(params); p++ {
                if (("objectListOrEmptyIfJustDeclared" == types[p]) || ("objectList" == types[p])) && len(factories) > 0 {
                    args[p + 1] = factories[0]
                } else if ("expression" == types[p]) {
                    args[p + 1] = JavaDesktopString(frame.Number(params[p]))
                } else {
                    args[p + 1] = frame.Text(params[p])
                }
            }
            if len(args) == len(types) + 2 && ("Value" == this.Names[len(this.Names) - 1]) && len(params) > len(types) {
                var valueIndex int = func() int { if ("=" == params[len(types) - 1]) { return len(types) }; return len(types) + 1 }(); _ = valueIndex
                if valueIndex < len(params) {
                    args[len(args) - 1] = frame.Number(params[valueIndex])
                }
            }
            this.ProcessExtensionParams(args, make([]int, len(args)), make([]int64, len(args)), make([]float32, len(args)))
        }
        return true
}


func GDExtensionExpression_Contains(picks []IGDGameLayer, layer IGDGameLayer) bool {
layer = JavaDesktopDynamic(layer)

        for picked := range Java_DesktopRange[IGDGameLayer](picks) { _ = picked;
            if picked == layer {
                return true
            }
        }
        return false
}


func GDExtensionExpression_HasSelection(picks []IGDGameLayer, layers *ArrayList) bool {
        for picked := range Java_DesktopRange[IGDGameLayer](picks) { _ = picked;
            if layers.Contains(picked) {
                return true
            }
        }
        return false
}


// throws Exception
func (this *GDExtensionExpression) InitializeBehavior(layers IBasicArrayList, behavior string, defaults [][]string) {
layers = JavaDesktopDynamic(layers)

        var variables *GDInstructionVariables = GDSceneGlobals_Current().GDSceneGlobals_().Instructions.Variables; _ = variables
        var initialized string = "__behavior." + behavior + ".__initialized"; _ = initialized
        for i := int(0); i < layers.Size(); i++ {
            var layer IGDGameLayer = func() IGDGameLayer { value := any(layers.Get(i)); if value == nil { var zero IGDGameLayer; return zero }; return value.(IGDGameLayer) }(); _ = layer
            if variables.Has(layer.GDGameLayer_().GdObject, initialized) {
                continue
            }
            var parameters []any = []any{defaults, layer, behavior}; _ = parameters
            this.ProcessExtensionParams(parameters, make([]int, 3), make([]int64, 3), make([]float32, 3))
            variables.Set(layer.GDGameLayer_().GdObject, initialized, true)
        }
}


func (this *GDExtensionExpression) StepBehavior(layers IBasicArrayList, behavior string, defaults [][]string) {
layers = JavaDesktopDynamic(layers)

        for i := int(0); i < layers.Size(); i++ {
            var layer IGDGameLayer = func() IGDGameLayer { value := any(layers.Get(i)); if value == nil { var zero IGDGameLayer; return zero }; return value.(IGDGameLayer) }(); _ = layer
            if !GDSceneGlobals_Current().GDSceneGlobals_().Instructions.Enabled(layer, behavior) {
                continue
            }
            var parameters []any = []any{defaults, layer, behavior}; _ = parameters
            this.ProcessExtensionParams(parameters, make([]int, 3), make([]int64, 3), make([]float32, 3))
        }
}


func (this *GDExtensionExpression) OperatorGetter() string {
        return ""
}


func (this *GDExtensionExpression) NumericParameter(position int) bool {
        return false
}


// throws Exception
func (this *GDExtensionExpression) Evaluate(frame *GDExtensionExpression_Frame) {
        panic(errors.New(JavaDesktopString("Missing expression body")))
}


func (this *GDExtensionExpression) GetReturnValue() any {
        return this.Result
}

type GDExtensionExpression_Frame struct {
    GDInstructionOperands
    Groups *JavaTypedMap[string, *ArrayList]
    Factories *JavaTypedMap[string, *GDExtensionObjectList]
    IterationCount int
    Result float64
    Returned any
    HasReturn bool
    ReceiverDeleted bool
    Registry any
    Extension string
    BehaviorType string
    Opacity int
    OutlineOpacity int
    OutlineWidth int
    FillColor string
    OutlineColor string
}


func (this *GDExtensionExpression_Frame) initFields() {
        this.Groups = NewJavaTypedMap[string, *ArrayList]()
        this.Factories = NewJavaTypedMap[string, *GDExtensionObjectList]()
        
        
        this.Returned = 0
        
        
        
        this.Extension = ""
        this.BehaviorType = ""
        this.Opacity = 255
        this.OutlineOpacity = 255
        
        this.FillColor = "255;255;255"
        this.OutlineColor = "0;0;0"
}
    

    func (this *GDExtensionExpression_Frame) CanContinue() bool {
            if Java_PreIncrement(&this.IterationCount) > 1000000 {
                panic(errors.New(JavaDesktopString("Extension loop did not finish")))
            }
            return true
    }
    

    // throws Exception
    func (this *GDExtensionExpression_Frame) Repetitions(expression string) int {
            return max(0, int(this.Number(expression)))
    }
    

    // throws Exception
    func (this *GDExtensionExpression_Frame) IndexedPath(path string) string {
            var start int = strings.Index(path, string('[')); _ = start
            if start < 0 {
                return path
            }
            var result *strings.Builder = &strings.Builder{}; _ = result
            for start >= 0 {
                var end int = Java_StringIndexOf(path, string(']'), start + 1); _ = end
                if end < 0 {
                    panic(errors.New(JavaDesktopString(path)))
                }
                var key string = path[start + 1:end]; _ = key
                if strings.Contains(key, "GetArgumentAsString(") {
                    Java_StringBuilderAppend(Java_StringBuilderAppend(result, '.'), this.Text(key))
                } else if func() bool { _, ok := any(this.Arguments.Get(key)).(string); return ok }() {
                    Java_StringBuilderAppend(Java_StringBuilderAppend(result, '.'), this.Arguments.Get(key))
                } else {
                    Java_StringBuilderAppend(Java_StringBuilderAppend(result, '.'), int(this.Number(key)))
                }
                start = Java_StringIndexOf(path, string('['), end + 1)
                Java_StringBuilderAppend(result, path, end + 1, func() int { if start < 0 { return len(path) }; return start }())
            }
            return result.String()
    }
    

    func NewGDExtensionExpression_Frame(scene IGDSceneGlobals, game IGDGlobals, registry any) *GDExtensionExpression_Frame {
scene = JavaDesktopDynamic(scene)

game = JavaDesktopDynamic(game)

javaObject := new(GDExtensionExpression_Frame)
 return JavaInit_NewGDExtensionExpression_Frame(javaObject, javaObject, scene, game, registry) }
func JavaInit_NewGDExtensionExpression_Frame(this *GDExtensionExpression_Frame, javaSelf any, scene IGDSceneGlobals, game IGDGlobals, registry any) *GDExtensionExpression_Frame {
scene = JavaDesktopDynamic(scene)

game = JavaDesktopDynamic(game)

        
            JavaInit_NewGDInstructionOperands(&this.GDInstructionOperands, javaSelf, scene, game)
            this.initFields()
            this.Registry = registry
        return this
    }
    

    func (this *GDExtensionExpression_Frame) Bind(name string, value any) {
            var layers *ArrayList = NewArrayList(); _ = layers
            if func() bool { _, ok := any(value).(*GDExtensionObjectList); return ok }() {
                var factory *GDExtensionObjectList = func() *GDExtensionObjectList { value := any(value); if value == nil { var zero *GDExtensionObjectList; return zero }; return value.(*GDExtensionObjectList) }(); _ = factory
                this.Factories.Put(name, factory)
                this.Bind(name, factory.Instances)
                return
            }
            if func() bool { _, ok := any(value).(IBasicArrayList); return ok }() {
                var group IBasicArrayList = func() IBasicArrayList { value := any(value); if value == nil { var zero IBasicArrayList; return zero }; return value.(IBasicArrayList) }(); _ = group
                for i := int(0); i < group.Size(); i++ {
                    layers.Add(func() IGDGameLayer { value := any(group.Get(i)); if value == nil { var zero IGDGameLayer; return zero }; return value.(IGDGameLayer) }())
                }
            } else if func() bool { _, ok := any(value).([]IGDGameLayer); return ok }() {
                for layer := range Java_DesktopRange[IGDGameLayer](func() []IGDGameLayer { value := any(value); if value == nil { var zero []IGDGameLayer; return zero }; return value.([]IGDGameLayer) }()) { _ = layer;
                    if layer != nil {
                        layers.Add(layer)
                    }
                }
            } else if func() bool { _, ok := any(value).(IGDGameLayer); return ok }() {
                layers.Add(func() IGDGameLayer { value := any(value); if value == nil { var zero IGDGameLayer; return zero }; return value.(IGDGameLayer) }())
            } else {
                this.Arguments.Put(name, value)
                return
            }
            this.Groups.Put(name, layers)
            if !layers.IsEmpty() {
                this.Select(name, Java_CollectionValue[IGDGameLayer](layers.Get(0)))
            }
    }
    

    func (this *GDExtensionExpression_Frame) Layers(name string) *ArrayList {
            if !this.Groups.ContainsKey(name) {
                panic(errors.New(JavaDesktopString("No object argument " + name)))
            }
            return this.Groups.Get(name)
    }
    

    func (this *GDExtensionExpression_Frame) Snapshot(name string) *ArrayList {
            return NewArrayList(this.Layers(name))
    }
    

    func (this *GDExtensionExpression_Frame) Select(name string, layer IGDGameLayer) {
layer = JavaDesktopDynamic(layer)

            this.Arguments.Put(name, layer)
    }
    

    // throws Exception
    func (this *GDExtensionExpression_Frame) Collect(name string, list *ArrayList) {
            if this.Groups.ContainsKey(name) {
                list.Clear()
                if func() bool { _, ok := any(this.Arguments.Get(name)).(IGDGameLayer); return ok }() {
                    list.Add(func() IGDGameLayer { value := any(this.Arguments.Get(name)); if value == nil { var zero IGDGameLayer; return zero }; return value.(IGDGameLayer) }())
                }
            } else {
                this.GDInstructionOperands.Collect(name, list)
            }
    }
    

    // throws Exception
    func (this *GDExtensionExpression_Frame) CountInstances(name string, picked bool) int {
            if this.Groups.ContainsKey(name) {
                return this.Groups.Get(name).Size()
            }
            return this.GDInstructionOperands.CountInstances(name, picked)
    }
    

    // throws Exception
    func (this *GDExtensionExpression_Frame) ChildKeys(source string) *ArrayList {
            var keys *ArrayList = NewArrayList(); _ = keys
            var container any = this.Variables.Get(this.Scene, source); _ = container
            if func() bool { _, ok := any(container).(interface { Get(any) any; Put(any, any) any; Remove(any) any; ContainsKey(any) bool; ContainsValue(any) bool; Size() int; IsEmpty() bool; Clear(); KeySet() Set[any]; EntrySet() Set[any] }); return ok }() {
                for key := range Java_DesktopRange[any]((func() interface { Get(any) any; Put(any, any) any; Remove(any) any; ContainsKey(any) bool; ContainsValue(any) bool; Size() int; IsEmpty() bool; Clear(); KeySet() Set[any]; EntrySet() Set[any] } { value := any(container); if value == nil { var zero interface { Get(any) any; Put(any, any) any; Remove(any) any; ContainsKey(any) bool; ContainsValue(any) bool; Size() int; IsEmpty() bool; Clear(); KeySet() Set[any]; EntrySet() Set[any] }; return zero }; return value.(interface { Get(any) any; Put(any, any) any; Remove(any) any; ContainsKey(any) bool; ContainsValue(any) bool; Size() int; IsEmpty() bool; Clear(); KeySet() Set[any]; EntrySet() Set[any] }) }()).KeySet()) { _ = key;
                    keys.Add(JavaDesktopString(key))
                }
            } else if Java_ClassIsArray(reflect.TypeOf(container)) {
                for i := int(0); i < Array_GetLength(container); i++ {
                    keys.Add(JavaDesktopString(i))
                }
            }
            return keys
    }
    

    // throws Exception
    func (this *GDExtensionExpression_Frame) BindChild(source string, key string, keyName string, valueName string) {
            var container any = this.Variables.Get(this.Scene, source); _ = container
            var child any = func() any { if func() bool { _, ok := any(container).(interface { Get(any) any; Put(any, any) any; Remove(any) any; ContainsKey(any) bool; ContainsValue(any) bool; Size() int; IsEmpty() bool; Clear(); KeySet() Set[any]; EntrySet() Set[any] }); return ok }() { return (func() interface { Get(any) any; Put(any, any) any; Remove(any) any; ContainsKey(any) bool; ContainsValue(any) bool; Size() int; IsEmpty() bool; Clear(); KeySet() Set[any]; EntrySet() Set[any] } { value := any(container); if value == nil { var zero interface { Get(any) any; Put(any, any) any; Remove(any) any; ContainsKey(any) bool; ContainsValue(any) bool; Size() int; IsEmpty() bool; Clear(); KeySet() Set[any]; EntrySet() Set[any] }; return zero }; return value.(interface { Get(any) any; Put(any, any) any; Remove(any) any; ContainsKey(any) bool; ContainsValue(any) bool; Size() int; IsEmpty() bool; Clear(); KeySet() Set[any]; EntrySet() Set[any] }) }()).Get(key) }; return Array_Get(container, Java_ParseInt(key)) }(); _ = child
            if !(len(keyName) == 0) {
                this.Arguments.Put(keyName, key)
            }
            if !(len(valueName) == 0) {
                this.Arguments.Put(valueName, child)
            }
    }
    

    // throws Exception
    func (this *GDExtensionExpression_Frame) AnimateClones() {
            var source IGDGameLayer = this.Target("Object"); _ = source
            if source.IsDestroyed() {
                return
            }
            var shadows *GDShadowClones = Java_CollectionValue[*GDShadowClones](this.State.Shadows.Get(source)); _ = shadows
            if shadows == nil {
                shadows = NewGDShadowClones(source)
                this.State.Shadows.Put(source, shadows)
            }
            shadows.Animate(this.State, this.Factories.Get("Clone"), int(this.Number("ClonesCount")), int(this.Number("FramesGap")), this.Number("OpacityStart"), this.Number("OpacityEnd"), this.Number("ScaleEnd"), Java_Equals(true, this.BehaviorField("MatchScaleX")), Java_Equals(true, this.BehaviorField("MatchScaleY")), Java_Equals(true, this.BehaviorField("MatchAngle")), Java_Equals(true, this.BehaviorField("MatchAnimation")), Java_Equals(true, this.BehaviorField("MatchAnimationFrame")), Java_Equals(true, this.BehaviorField("MatchHorizontalFlip")), Java_Equals(true, this.BehaviorField("MatchVerticalFlip")))
    }
    

    // throws Exception
    func (this *GDExtensionExpression_Frame) SnapPointyGrid() {
            var width float64 = this.Number("CellWidth"); _ = width
            var height float64 = this.Number("CellHeight"); _ = height
            if width <= 0.0 || height <= 0.0 {
                return
            }
            var offsetX float64 = this.Number("OffsetX"); _ = offsetX
            var offsetY float64 = this.Number("OffsetY"); _ = offsetY
            for layer := range Java_DesktopRange[IGDGameLayer](this.Layers("Object")) { _ = layer;
                var z float64 = (float64(layer.GDGameLayer_().GdObject.Y()) - offsetY) * 4.0 / (3.0 * height); _ = z
                var x float64 = (float64(layer.GDGameLayer_().GdObject.X()) - offsetX) / width - 0.5 * z; _ = x
                var y float64 = -x - z; _ = y
                var column float64 = math.Floor(float64(x + 0.5)); _ = column
                var row float64 = math.Floor(float64(z + 0.5)); _ = row
                var diagonal float64 = math.Floor(float64(y + 0.5)); _ = diagonal
                var dx float64 = max(column - x, -(column - x)); _ = dx
                var dy float64 = max(diagonal - y, -(diagonal - y)); _ = dy
                var dz float64 = max(row - z, -(row - z)); _ = dz
                if dx > dy && dx > dz {
                    column = -diagonal - row
                } else if dy <= dz {
                    row = -column - diagonal
                }
                var px int = int(int64(math.Floor(float64((column + row * 0.5) * width + offsetX) + 0.5))); _ = px
                var py int = int(int64(math.Floor(float64(row * 0.75 * height + offsetY) + 0.5))); _ = py
                layer.SetPosition(px, py, layer.GetZP())
                layer.UpdateGDObject(0)
            }
    }
    

    func (this *GDExtensionExpression_Frame) SetNoiseFrequency() {
            var name string = this.Extension + "/" + JavaDesktopString(this.Arguments.Get("Name")); _ = name
            this.State.NoiseFrequencies.Put(name, Java_ParseDouble(JavaDesktopString(this.Arguments.Get("Frequency"))))
    }
    

    func (this *GDExtensionExpression_Frame) ReadNoiseFrequency() {
            var name string = this.Extension + "/" + JavaDesktopString(this.Arguments.Get("Name")); _ = name
            this.Result = this.State.NoiseFrequencies.GetOrDefault(name, 0.0)
    }
    

    // throws Exception
    func (this *GDExtensionExpression_Frame) Assign_1(path string, op string, source string) {
            this.Assign(this.Scene, this.IndexedPath(path), op, source)
    }

// Java overloads of GDExtensionExpression_Frame.assign
func (this *GDExtensionExpression_Frame) Assign(args ...any) {
    for pass := 0; pass < 2; pass++ {
        if len(args) == 3 && Java_IsArg[string](args[0], pass) && Java_IsArg[string](args[1], pass) && Java_IsArg[string](args[2], pass) {
            this.Assign_1(Java_Arg[string](args[0]), Java_Arg[string](args[1]), Java_Arg[string](args[2]))
            return
        }
        if len(args) == 4 && Java_IsArg[any](args[0], pass) && Java_IsArg[string](args[1], pass) && Java_IsArg[string](args[2], pass) && Java_IsArg[string](args[3], pass) {
            this.Assign_2(Java_Arg[any](args[0]), Java_Arg[string](args[1]), Java_Arg[string](args[2]), Java_Arg[string](args[3]))
            return
        }
    }
    panic("No Java overload of GDExtensionExpression_Frame.assign for the arguments")
}
    

    // throws Exception
    func (this *GDExtensionExpression_Frame) Assign_2(owner any, path string, op string, source string) {
            var right float64 = this.Number(source); _ = right
            if ("=" == op) {
                this.Variables.Set(owner, path, right)
                return
            }
            var left float64 = func() float64 { if this.Variables.Has(owner, path) { return Java_NumberDoubleValue((func() any { value := any(this.Variables.Get(owner, path)); if value == nil { var zero any; return zero }; return value.(any) }())) }; return 0.0 }(); _ = left
            switch op {
                case "+":
                    this.Variables.Set(owner, path, left + right)
                    break
                case "-":
                    this.Variables.Set(owner, path, left - right)
                    break
                case "*":
                    this.Variables.Set(owner, path, left * right)
                    break
                case "/":
                    this.Variables.Set(owner, path, left / right)
                    break
                default:
                    panic(errors.New(JavaDesktopString("Assignment " + op)))
            }
    }
    

    // throws Exception
    func (this *GDExtensionExpression_Frame) FirstStep(event string) bool {
            var layer IGDGameLayer = this.Target("Object"); _ = layer
            var key string = this.PropertyPath(JavaDesktopString(this.Arguments.Get("Behavior")), "firstStep" + event); _ = key
            if this.Variables.Has(layer.GDGameLayer_().GdObject, key) {
                return false
            }
            this.Variables.Set(layer.GDGameLayer_().GdObject, key, true)
            return true
    }
    

    // throws Exception
    func (this *GDExtensionExpression_Frame) TimerSeconds(params []string) float64 {
            return this.State.ObjectSeconds(this.Target(params[0]), this.Text(params[1]))
    }
    

    // throws Exception
    func (this *GDExtensionExpression_Frame) Dispatch(type_ string, parameters []string) any {
            var function IGDNode = this.Game.ExtensionNode(strings.ReplaceAll(type_, "::", "__") + "GDNode", this.Registry); _ = function
            var callerSlot bool = func() bool { _, ok := any(function).(*GDExtensionExpression); return ok }() && strings.Index(type_, string("::")) == strings.LastIndex(type_, string("::")) && len(parameters) > len((func() *GDExtensionExpression { value := any(function); if value == nil { var zero *GDExtensionExpression; return zero }; return value.(*GDExtensionExpression) }()).Names) && func() bool { _, ok := any(this.Arguments.Get(parameters[0])).(IGDGameLayer); return ok }(); _ = callerSlot
            var start int = func() int { if len(parameters) > 0 && ((len(parameters[0]) == 0) || callerSlot) { return 1 }; return 0 }(); _ = start
            var args []any = make([]any, len(parameters) + 1); _ = args
            for i := int(start); i < len(parameters); i++ {
                var token string = parameters[i]; _ = token
                var dot int = strings.Index(token, string('.')); _ = dot
                if this.Factories.ContainsKey(token) {
                    args[i - start + 1] = this.Factories.Get(token)
                } else if dot > 0 && func() bool { _, ok := any(this.Arguments.Get(token[0:dot])).(interface { Get(any) any; Put(any, any) any; Remove(any) any; ContainsKey(any) bool; ContainsValue(any) bool; Size() int; IsEmpty() bool; Clear(); KeySet() Set[any]; EntrySet() Set[any] }); return ok }() {
                    args[i - start + 1] = this.Variables.Get(this.Arguments.Get(token[0:dot]), token[dot + 1:])
                } else if this.Arguments.ContainsKey(token) {
                    args[i - start + 1] = this.Arguments.Get(token)
                } else if func() bool { _, ok := any(function).(*GDExtensionExpression); return ok }() && (func() *GDExtensionExpression { value := any(function); if value == nil { var zero *GDExtensionExpression; return zero }; return value.(*GDExtensionExpression) }()).NumericParameter(i - start + 1) && !(len(token) == 0) {
                    args[i - start + 1] = this.Number(token)
                } else if strings.Contains(token, "::") {
                    args[i - start + 1] = this.Property(strings.ReplaceAll(token, "::this.gdUtil.", "::"))
                } else {
                    args[i - start + 1] = this.Text(token)
                }
            }
            if func() bool { _, ok := any(function).(*GDExtensionExpression); return ok }() {
                var action *GDExtensionExpression = func() *GDExtensionExpression { value := any(function); if value == nil { var zero *GDExtensionExpression; return zero }; return value.(*GDExtensionExpression) }(); _ = action
                var getterName string = action.OperatorGetter(); _ = getterName
                if !(len(getterName) == 0) && len(args) > 2 && len(parameters) >= start + 2 {
                    var operator string = parameters[start]; _ = operator
                    var operand float64 = this.Number(parameters[start + 1]); _ = operand
                    var target int = len(action.Names) - 1; _ = target
                    copy(args[1:1 + target - 1], args[3:3 + target - 1])
                    var value float64 = operand; _ = value
                    if !("=" == operator) {
                        var getter IGDNode = this.Game.ExtensionNode(getterName, this.Registry); _ = getter
                        getter.ProcessExtensionParams(args, make([]int, len(args)), make([]int64, len(args)), make([]float32, len(args)))
                        var previous float64 = Java_NumberDoubleValue((func() any { value := any(getter.GetReturnValue()); if value == nil { var zero any; return zero }; return value.(any) }())); _ = previous
                        switch operator {
                            case "+":
                                value = previous + operand
                                break
                            case "-":
                                value = previous - operand
                                break
                            case "*":
                                value = previous * operand
                                break
                            case "/":
                                value = previous / operand
                                break
                            default:
                                panic(errors.New(JavaDesktopString("Unsupported operator " + operator)))
                        }
                    }
                    args[target] = value
                }
            }
            function.ProcessExtensionParams(args, make([]int, len(args)), make([]int64, len(args)), make([]float32, len(args)))
            return function.GetReturnValue()
    }
    

    // throws Exception
    func (this *GDExtensionExpression_Frame) Condition(type_ string, inverted bool, parameters []string) bool {
            if this.ReceiverDeleted {
                return false
            }
            if strings.HasPrefix(type_, "PlayingCard::PlayingCard::Check") {
                return inverted != this.CheckCard(this.Target(parameters[0]), type_, JavaDesktopString(this.Arguments.GetOrDefault(parameters[1], parameters[1])), parameters[2])
            }
            if ("GlobalVolume" == type_) {
                return inverted != GDInstructionOperands_Compare(this.Game.MasterVolume(), parameters[1], this.Number(parameters[2]))
            }
            if ("SpriteToggleSwitch::SpriteToggleSwitch::HasJustBeenChecked" == type_) || ("SpriteToggleSwitch::SpriteToggleSwitch::HasJustBeenUnchecked" == type_) {
                return inverted != this.State.JustSwitched(this.Target(parameters[0]), strings.HasSuffix(type_, "BeenChecked"))
            }
            if ("SpriteToggleSwitch::SpriteToggleSwitch::IsHovered" == type_) {
                var button IGDGameLayer = this.Target(parameters[0]); _ = button
                return inverted != (button.IsVisible() && this.State.Hovered(button, this.Util.MouseX(), this.Util.MouseY()))
            }
            if ("ObjectTimer" == type_) {
                return inverted != (this.TimerSeconds(parameters) > this.Number(parameters[2]))
            }
            if ("CompareObjectTimer" == type_) {
                return inverted != GDInstructionOperands_Compare(this.TimerSeconds(parameters), parameters[2], this.Number(parameters[3]))
            }
            switch type_ {
                case "VarGlobal":
                    return inverted != GDInstructionOperands_Compare(this.NumericVariable(this.Game, this.IndexedPath(parameters[0])), parameters[1], this.Number(parameters[2]))
                case "NumberVariable", "BuiltinCommonInstructions::CompareNumbers":
                    return inverted != GDInstructionOperands_Compare(this.Number(parameters[0]), parameters[1], this.Number(parameters[2]))
                case "BehaviorActivated":
                    return inverted != this.State.Enabled(this.Target(parameters[0]), JavaDesktopString(this.Arguments.GetOrDefault(parameters[1], parameters[1])))
                case "Speed", "Vitesse":
                    return inverted != GDInstructionOperands_Compare(float64(this.State.EventForces.Speed(this.Target(parameters[0]))), parameters[1], this.Number(parameters[2]))
                case "MouseButtonPressed":
                    return inverted != this.State.PointerDown()
                case "IsCursorOnObject":
                    return inverted != this.State.Hovered(this.Target(parameters[0]), this.Util.MouseX(), this.Util.MouseY())
                case "CompareObjectText", "TextObject::String":
                    return inverted != GDInstructionOperands_Compare(float64(strings.Compare(this.Target(parameters[0]).Text(), this.Text(parameters[2]))), parameters[1], 0.0)
                case "VarObjet":
                    var layer IGDGameLayer = this.Target(parameters[0]); _ = layer
                    var path string = this.IndexedPath(parameters[1]); _ = path
                    var current any = func() any { if this.Variables.Has(layer.GDGameLayer_().GdObject, path) { return this.Variables.Get(layer.GDGameLayer_().GdObject, path) }; return 0 }(); _ = current
                    var numericText string = strings.TrimSpace(JavaDesktopString(current)); _ = numericText
                    var number float64 = func() float64 { if (len(numericText) == 0) { return 0 }; return Java_ParseDouble(numericText) }(); _ = number
                    return inverted != GDInstructionOperands_Compare(number, parameters[2], this.Number(parameters[3]))
                case "VariableChildExists2":
                    if this.Arguments.ContainsKey(parameters[0]) {
                        return inverted != this.Variables.Has(this.Arguments.Get(parameters[0]), this.Text(parameters[1]))
                    }
                    break
                case "BooleanVariable":
                    if strings.Contains(parameters[0], "[") {
                        return inverted != (Java_Equals(true, this.Variables.Get(this.Scene, this.IndexedPath(parameters[0]))) == this.Truth(parameters[1]))
                    }
                    if this.Arguments.ContainsKey(parameters[0]) {
                        return inverted != (this.Truth(JavaDesktopString(this.Arguments.Get(parameters[0]))) == this.Truth(parameters[1]))
                    }
                    if this.HasBehaviorField(parameters[0]) {
                        return inverted != (Java_Equals(true, this.BehaviorField(parameters[0])) == this.Truth(parameters[1]))
                    }
                    break
                case "StringVariable":
                    if this.Arguments.ContainsKey(parameters[0]) || this.HasBehaviorField(parameters[0]) {
                        var source any = func() any { if this.Arguments.ContainsKey(parameters[0]) { return this.Arguments.Get(parameters[0]) }; return this.BehaviorField(parameters[0]) }(); _ = source
                        return inverted != GDInstructionOperands_Compare(float64(strings.Compare(JavaDesktopString(source), this.Text(parameters[2]))), parameters[1], 0.0)
                    }
                    break
                case "CompareArgumentAsString":
                    var argument string = JavaDesktopString(this.Arguments.GetOrDefault(this.Text(parameters[0]), "")); _ = argument
                    return inverted != GDInstructionOperands_Compare(float64(strings.Compare(argument, this.Text(parameters[2]))), parameters[1], 0.0)
                case "TiledSpriteObject::Opacity":
                    return inverted != GDInstructionOperands_Compare(float64(this.Target(parameters[0]).GDGameLayer_().GdObject.GDObject_().Opacity), parameters[1], this.Number(parameters[2]))
                case "SceneVariableAsBoolean":
                    return inverted != (Java_Equals(true, this.Variables.Get(this.Scene, parameters[0])) == this.Truth(parameters[1]))
                case "DepartScene":
                    return inverted != this.State.SceneStarted
                case "KeyFromTextPressed":
                    return inverted != this.State.Held(this.Text(parameters[1]))
                case "KeyFromTextReleased":
                    return inverted != this.State.JustReleased(this.Text(parameters[1]))
                case "CollisionNP":
                    return inverted != this.Collides(parameters[0], parameters[1])
                case "FlippableCapability::FlippableBehavior::FlippedY", "FlippedY":
                    return inverted != (this.Target(parameters[0]).GDGameLayer_().GdObject.GDObject_().ScaleY < 0.0)
                case "FlippableCapability::FlippableBehavior::FlippedX", "FlippedX":
                    return inverted != (this.Target(parameters[0]).GDGameLayer_().GdObject.GDObject_().ScaleX < 0.0)
                case "Distance":
                    var dx float64 = this.Number(parameters[0] + ".CenterX()") - this.Number(parameters[1] + ".CenterX()"); _ = dx
                    var dy float64 = this.Number(parameters[0] + ".CenterY()") - this.Number(parameters[1] + ".CenterY()"); _ = dy
                    return inverted != (math.Hypot(float64(dx), float64(dy)) <= this.Number(parameters[2]))
                case "ObjectVariableAsBoolean":
                    var flag any = this.Variables.Get(this.Target(parameters[0]).GDGameLayer_().GdObject, parameters[1]); _ = flag
                    return inverted != (Java_Equals(true, flag) == this.Truth(parameters[2]))
                case "PosX", "PosY":
                    var position float64 = this.Number(parameters[0] + "." + type_[3:] + "()"); _ = position
                    return inverted != GDInstructionOperands_Compare(position, parameters[1], this.Number(parameters[2]))
                case "BoundingBoxCenterX", "BoundingBoxLeft", "BoundingBoxRight", "BoundingBoxCenterY", "BoundingBoxTop", "BoundingBoxBottom":
                    return inverted != GDInstructionOperands_Compare(GDInstructionOperands_Property(this.Target(parameters[0]).GDGameLayer_().GdObject, type_), parameters[1], this.Number(parameters[2]))
                case "PickedInstancesCount":
                    return inverted != GDInstructionOperands_Compare(float64(this.Layers(parameters[0]).Size()), parameters[1], this.Number(parameters[2]))
                case "PlatformBehavior::PlatformerObjectBehavior::IsMovingEvenALittle":
                    return inverted != this.Scene.GDSceneGlobals_().Instructions.Platforms.Moving(this.Target(parameters[0]))
                case "PlatformBehavior::CanJump":
                    return inverted != this.State.Platforms.CanJump(this.Target(parameters[0]))
                case "PlatformBehavior::IsJumping":
                    return inverted != this.State.Platforms.Jumping(this.Target(parameters[0]))
                case "GetArgumentAsBoolean":
                    return inverted != this.Truth(JavaDesktopString(this.Arguments.Get(GDInstructionOperands_Unquote(parameters[0]))))
                default:
                    break
            }
            if (type_ == "LayerVisible") {
                var layer IGDGameLayer = this.Target("Object"); _ = layer
                return inverted != (layer.IsVisible() && (layer.GDGameLayer_().GdObject.GDObject_().GdLayerName == this.Text(parameters[1])))
            }
            if (type_ == "Visible") {
                return inverted != this.Target(parameters[0]).IsVisible()
            }
            if (type_ == "SourisX") || (type_ == "SourisY") {
                var layer string = this.Text(parameters[3]); _ = layer
                var coordinate float64 = float64(func() int { if (type_ == "SourisX") { return this.Util.MouseX() + this.State.CameraLeft(layer) }; return this.Util.MouseY() + this.State.CameraTop(layer) }()); _ = coordinate
                return inverted != GDInstructionOperands_Compare(coordinate, parameters[1], this.Number(parameters[2]))
            }
            if (type_ == "SourisBouton") {
                return inverted != this.State.TouchStarted
            }
            if (type_ == "Egal") {
                return inverted != GDInstructionOperands_Compare(this.Number(parameters[0]), parameters[1], this.Number(parameters[2]))
            }
            var property int = strings.LastIndex(type_, string("::Property")); _ = property
            if property > 0 {
                var name string = this.PropertyPath(JavaDesktopString(this.Arguments.Get(parameters[1])), type_[property + 10:]); _ = name
                var value any = this.Variables.Get(this.Target(parameters[0]).GDGameLayer_().GdObject, name); _ = value
                if len(parameters) == 2 {
                    return inverted != Java_Equals(true, value)
                }
                if func() bool { _, ok := any(value).(string); return ok }() {
                    return inverted != GDInstructionOperands_Compare(float64(strings.Compare((func() string { value := any(value); if value == nil { var zero string; return zero }; return value.(string) }()), this.Text(parameters[3]))), parameters[2], 0.0)
                }
                return inverted != GDInstructionOperands_Compare(Java_NumberDoubleValue((func() any { value := any(value); if value == nil { var zero any; return zero }; return value.(any) }())), parameters[2], this.Number(parameters[3]))
            }
            if strings.HasPrefix(type_, this.Extension + "::") {
                return inverted != Java_Equals(true, this.Dispatch(type_, parameters))
            }
            if ("VarScene" == type_) {
                if strings.HasSuffix(parameters[0], "]") {
                    return inverted != GDInstructionOperands_Compare(this.Number(parameters[0]), parameters[1], this.Number(parameters[2]))
                }
                var path string = this.IndexedPath(parameters[0]); _ = path
                var left any = func() any { if this.Variables.Has(this.Scene, path) { return this.Variables.Get(this.Scene, path) }; return 0 }(); _ = left
                return inverted != GDInstructionOperands_Compare(Java_NumberDoubleValue((func() any { value := any(left); if value == nil { var zero any; return zero }; return value.(any) }())), parameters[1], this.Number(parameters[2]))
            }
            if ("Angle" == type_) {
                var layer IGDGameLayer = func() IGDGameLayer { value := any(this.Arguments.Get(parameters[0])); if value == nil { var zero IGDGameLayer; return zero }; return value.(IGDGameLayer) }(); _ = layer
                return inverted != GDInstructionOperands_Compare(float64(layer.GDGameLayer_().GdObject.Angle()), parameters[1], this.Number(parameters[2]))
            }
            var instruction *GDInstruction = NewGDInstruction(this.Scene, this.Game, make([]IBasicArrayList, 0), type_, inverted, parameters); _ = instruction
            instruction.Arguments.PutAll(this.Arguments)
            return instruction.Execute()
    }
    

    func (this *GDExtensionExpression_Frame) Truth(value string) bool {
            return strings.EqualFold("true", value) || strings.EqualFold("yes", value) || ("1" == value)
    }
    

    func (this *GDExtensionExpression_Frame) Overlap(a IGDGameLayer, b IGDGameLayer) bool {
a = JavaDesktopDynamic(a)

b = JavaDesktopDynamic(b)

            return a != b && a.GDGameLayer_().GdObject.X() < b.GDGameLayer_().GdObject.X2() && a.GDGameLayer_().GdObject.X2() > b.GDGameLayer_().GdObject.X() && a.GDGameLayer_().GdObject.Y() < b.GDGameLayer_().GdObject.Y2() && a.GDGameLayer_().GdObject.Y2() > b.GDGameLayer_().GdObject.Y()
    }
    

    func (this *GDExtensionExpression_Frame) Collides(first string, second string) bool {
            if !this.Arguments.ContainsKey(first) {
                return false
            }
            var a IGDGameLayer = this.Target(first); _ = a
            for b := range Java_DesktopRange[IGDGameLayer](this.Layers(second)) { _ = b;
                if this.Overlap(a, b) {
                    return true
                }
            }
            return false
    }
    

    func (this *GDExtensionExpression_Frame) Separate(a IGDGameLayer, b IGDGameLayer) {
a = JavaDesktopDynamic(a)

b = JavaDesktopDynamic(b)

            if !this.Overlap(a, b) {
                return
            }
            var left int = b.GDGameLayer_().GdObject.X() - a.GDGameLayer_().GdObject.X2(); _ = left
            var right int = b.GDGameLayer_().GdObject.X2() - a.GDGameLayer_().GdObject.X(); _ = right
            var top int = b.GDGameLayer_().GdObject.Y() - a.GDGameLayer_().GdObject.Y2(); _ = top
            var bottom int = b.GDGameLayer_().GdObject.Y2() - a.GDGameLayer_().GdObject.Y(); _ = bottom
            var dx int = func() int { if max(left, -(left)) < max(right, -(right)) { return left }; return right }(); _ = dx
            var dy int = func() int { if max(top, -(top)) < max(bottom, -(bottom)) { return top }; return bottom }(); _ = dy
            var horizontal bool = max(dx, -(dx)) < max(dy, -(dy)); _ = horizontal
            a.SetPosition(a.GDGameLayer_().GdObject.X() + (func() int { if horizontal { return dx }; return 0 }()), a.GDGameLayer_().GdObject.Y() + (func() int { if horizontal { return 0 }; return dy }()), a.GetZP())
            a.UpdateGDObject(0)
    }
    

    func (this *GDExtensionExpression_Frame) Target(name string) IGDGameLayer {
            var value any = this.Arguments.Get(name); _ = value
            if !(func() bool { _, ok := any(value).(IGDGameLayer); return ok }()) {
                panic(errors.New(JavaDesktopString("Missing object " + name)))
            }
            return func() IGDGameLayer { value := any(value); if value == nil { var zero IGDGameLayer; return zero }; return value.(IGDGameLayer) }()
    }
    

    func (this *GDExtensionExpression_Frame) PropertyPath(behavior string, property string) string {
            return "__behavior." + behavior + "." + property
    }
    

    // throws Exception
    func (this *GDExtensionExpression_Frame) DefaultValue(key string, type_ string, value string) {
            var path string = this.PropertyPath(JavaDesktopString(this.Arguments.Get("Behavior")), key); _ = path
            var owner IGDGameLayer = this.Target("Object"); _ = owner
            if !this.Variables.Has(owner.GDGameLayer_().GdObject, path) {
                var initial any; _ = initial
                if (type_ == "Number") {
                    initial = func() any { if (len(value) == 0) { return 0.0 }; return Java_ParseDouble(strings.ReplaceAll(value, string(','), string('.'))) }()
                } else if (type_ == "Boolean") {
                    initial = strings.EqualFold(value, "true")
                } else {
                    initial = value
                }
                this.Variables.Set(owner.GDGameLayer_().GdObject, path, initial)
            }
    }
    

    func (this *GDExtensionExpression_Frame) FieldPath(key string) string {
            return this.PropertyPath(JavaDesktopString(this.Arguments.Get("Behavior")), key)
    }
    

    // throws Exception
    func (this *GDExtensionExpression_Frame) HasBehaviorField(key string) bool {
            return this.Arguments.ContainsKey("Behavior") && func() bool { _, ok := any(this.Arguments.Get("Object")).(IGDGameLayer); return ok }() && this.Variables.Has(this.Target("Object").GDGameLayer_().GdObject, this.FieldPath(key))
    }
    

    // throws Exception
    func (this *GDExtensionExpression_Frame) BehaviorField(key string) any {
            return this.Variables.Get(this.Target("Object").GDGameLayer_().GdObject, this.FieldPath(key))
    }
    

    // throws Exception
    func (this *GDExtensionExpression_Frame) Text(value string) string {
            var expression string = strings.TrimSpace(value); _ = expression
            if !this.Arguments.ContainsKey(expression) && this.HasBehaviorField(expression) {
                var field any = this.BehaviorField(expression); _ = field
                if func() bool { _, ok := any(field).(string); return ok }() {
                    return func() string { value := any(field); if value == nil { var zero string; return zero }; return value.(string) }()
                }
            }
            var dot int = strings.Index(expression, string('.')); _ = dot
            var separator int = strings.Index(expression, string("::")); _ = separator
            if dot > 0 && separator > dot && strings.HasSuffix(expression, "()") && strings.Index(expression, string('(')) == len(expression) - 2 && func() bool { _, ok := any(this.Arguments.Get(expression[0:dot])).(IGDGameLayer); return ok }() && strings.Index(expression, string(' ')) < 0 && strings.Index(expression, string('+')) < 0 {
                return JavaDesktopString(this.Property(strings.ReplaceAll(expression, "::this.gdUtil.", "::")))
            }
            return this.GDInstructionOperands.Text(value)
    }
    

    // throws Exception
    func (this *GDExtensionExpression_Frame) Property(expression string) any {
            var dot int = strings.Index(expression, string('.')); _ = dot
            var marker int = strings.Index(expression, string("::")); _ = marker
            var name string = expression[dot + 1:marker]; _ = name
            var behavior string = JavaDesktopString(this.Arguments.GetOrDefault(name, name)); _ = behavior
            var owner IGDGameLayer = this.Target(expression[0:dot]); _ = owner
            var member string = expression[marker + 2:len(expression) - 2]; _ = member
            if ("PlayingCard" == behavior) || (("Behavior" == name) && ("PlayingCard" == this.BehaviorType)) {
                if ("Value" == member) || ("SuiteId" == member) || ("Id" == member) {
                    return GDInstructionOperands_CardNumber(this.CardId(owner, behavior), member)
                }
            }
            if (member == "MaxSpeed") {
                return this.State.Platforms.MaximumSpeed(owner)
            }
            if strings.HasPrefix(member, "Property") {
                return this.Variables.Get(owner.GDGameLayer_().GdObject, this.PropertyPath(behavior, member[8:]))
            }
            var type_ string = func() string { if ("Behavior" == name) && !(len(this.BehaviorType) == 0) { return this.BehaviorType }; return behavior }(); _ = type_
            var node IGDNode = this.Game.ExtensionNode(this.Extension + "__" + type_ + "__" + member + "GDNode", this.Registry); _ = node
            node.ProcessExtensionParams([]any{this, owner, behavior}, make([]int, 3), make([]int64, 3), make([]float32, 3))
            return node.GetReturnValue()
    }
    

    // throws Exception
    func (this *GDExtensionExpression_Frame) Number(source string) float64 {
            var expression string = strings.ReplaceAll(strings.ReplaceAll(strings.TrimSpace(source), "::this.gdUtil.", "::"), "this.gdUtil.", ""); _ = expression
            if strings.HasPrefix(expression, "PlayingCard::") {
                return this.GDInstructionOperands.Number(expression)
            }
            if this.HasBehaviorField(expression) && Java_IsNumber(this.BehaviorField(expression)) {
                return Java_NumberDoubleValue((func() any { value := any(this.BehaviorField(expression)); if value == nil { var zero any; return zero }; return value.(any) }()))
            }
            if strings.HasPrefix(expression, "Inventories[") {
                return this.GDInstructionOperands.Number(this.StructurePath(expression))
            }
            if strings.HasPrefix(expression, "round(") && strings.HasSuffix(expression, ")") {
                return float64(int64(math.Floor(float64(this.Number(expression[6:len(expression) - 1])) + 0.5)))
            }
            if strings.HasPrefix(expression, "RandomFloatInRange(") && strings.HasSuffix(expression, ")") {
                var args string = expression[19:len(expression) - 1]; _ = args
                var split int = GDInstructionOperands_Operator(args, ","); _ = split
                return float64(this.Util.RandomFloatInRange(this.Number(args[0:split]), this.Number(args[split + 1:])))
            }
            if strings.HasPrefix(expression, "max(") && strings.HasSuffix(expression, ")") {
                var args string = expression[4:len(expression) - 1]; _ = args
                var split int = GDInstructionOperands_Operator(args, ","); _ = split
                return max(this.Number(args[0:split]), this.Number(args[split + 1:]))
            }
            var dot int = strings.Index(expression, string('.')); _ = dot
            if dot > 0 && strings.Index(expression, string("::")) > dot && func() bool { _, ok := any(this.Arguments.Get(expression[0:dot])).(IGDGameLayer); return ok }() && strings.HasSuffix(expression, "()") && strings.Index(expression, string('(')) == len(expression) - 2 && strings.Index(expression, string('*')) < 0 && strings.Index(expression, string('/')) < 0 && strings.Index(expression, string('+')) < 0 && strings.Index(expression, string('-')) < 0 {
                return Java_NumberDoubleValue((func() any { value := any(this.Property(expression)); if value == nil { var zero any; return zero }; return value.(any) }()))
            }
            return this.GDInstructionOperands.Number(expression)
    }
    

    func (this *GDExtensionExpression_Frame) PaintColor(drawing *GDPrimitiveDrawing, color string, alpha int) {
            var first int = strings.Index(color, string(';')); _ = first
            var last int = strings.LastIndex(color, string(';')); _ = last
            var rgb int = Java_ParseInt(color[0:first]) * 65536 + Java_ParseInt(color[first + 1:last]) * 256 + Java_ParseInt(color[last + 1:]); _ = rgb
            drawing.AddFillColor(BasicColorFactory_GetInstance().CreateInstanceA(alpha << 24, rgb))
    }
    

    // throws Exception
    func (this *GDExtensionExpression_Frame) Draw(kind string, args []string) {
            var drawing *GDPrimitiveDrawing = func() *GDPrimitiveDrawing { value := any(this.Target(args[0]).GDGameLayer_().PrimitiveDrawing); if value == nil { var zero *GDPrimitiveDrawing; return zero }; return value.(*GDPrimitiveDrawing) }(); _ = drawing
            switch kind {
                case "FillOpacity":
                    this.Opacity = int(this.Number(args[2]))
                    return
                case "OutlineOpacity":
                    this.OutlineOpacity = int(this.Number(args[2]))
                    return
                case "OutlineSize":
                    this.OutlineWidth = int(this.Number(args[2]))
                    return
                case "FillColor":
                    this.FillColor = this.Color(args[1])
                    return
                case "OutlineColor":
                    this.OutlineColor = this.Color(args[1])
                    return
                case "Rectangle":
                    var x int = int(this.Number(args[1])); _ = x
                    var y int = int(this.Number(args[2])); _ = y
                    var right int = int(this.Number(args[3])); _ = right
                    var bottom int = int(this.Number(args[4])); _ = bottom
                    var border int = this.OutlineWidth; _ = border
                    if border > 0 {
                        this.PaintColor(drawing, this.OutlineColor, this.OutlineOpacity)
                        drawing.AddFillRectangle(x, y, right, bottom)
                    }
                    this.PaintColor(drawing, this.FillColor, this.Opacity)
                    drawing.AddFillRectangle(x + border, y + border, right - border, bottom - border)
                    return
                case "Circle":
                    var cx int = int(this.Number(args[1])); _ = cx
                    var cy int = int(this.Number(args[2])); _ = cy
                    var radius int = int(this.Number(args[3])); _ = radius
                    this.PaintColor(drawing, this.FillColor, this.Opacity)
                    for row := int(-radius); row <= radius; row++ {
                        var chord int = int(math.Sqrt(float64(float64(radius) * float64(radius) - float64(row) * float64(row)))); _ = chord
                        drawing.AddFillRectangle(cx - chord, cy + row, cx + chord + 1, cy + row + 1)
                    }
                    return
                default:
                    panic(errors.New(JavaDesktopString("Primitive drawing " + kind)))
            }
    }
    

    // throws Exception
    func (this *GDExtensionExpression_Frame) Color(arg string) string {
            return func() string { if strings.Contains(arg, "::") { return JavaDesktopString(this.Property(strings.ReplaceAll(arg, "::this.gdUtil.", "::"))) }; return this.Text(arg) }()
    }
    

    // throws Exception
    func (this *GDExtensionExpression_Frame) Action(type_ string, inverted bool, parameters []string) {
            if this.ReceiverDeleted {
                return
            }
            switch type_ {
                case "PlayingCard::PlayingCard::SetCardId":
                    this.SetCardId(this.Target(parameters[0]), JavaDesktopString(this.Arguments.GetOrDefault(parameters[1], parameters[1])), this.Number(parameters[2]))
                    return
                case "Tween::TweenBehavior::AddObjectWidthTween2", "Tween::TweenBehavior::AddObjectHeightTween2":
                    this.State.Tweens.StartSize(this.Target(parameters[0]), this.Text(parameters[2]), strings.HasSuffix(type_, "WidthTween2"), this.Number(parameters[3]), this.Text(parameters[4]), this.State.SceneTime(), int64((1000.0 * this.Number(parameters[5]))), this.Truth(parameters[6]))
                    return
                case "TextObject::ChangeColor":
                    this.Target(parameters[0]).TextStyle().Color = GDRichText_Rgb(this.Text(parameters[1]))
                    return
                case "TextObject::ShowShadow":
                    this.Target(parameters[0]).TextStyle().Shadow = ("yes" == parameters[1]) || strings.EqualFold(parameters[1], "true")
                    return
                case "TextObject::SetOutline":
                    var outline *GDRichText = this.Target(parameters[0]).TextStyle(); _ = outline
                    outline.Outline = GDRichText_Rgb(this.Text(parameters[1]))
                    outline.OutlineWidth = int(this.Number(parameters[2]))
                    return
                case "TextObject::SetShadow":
                    var shadow *GDRichText = this.Target(parameters[0]).TextStyle(); _ = shadow
                    shadow.ShadowColor = GDRichText_Rgb(this.Text(parameters[1]))
                    shadow.Distance = int(this.Number(parameters[3]))
                    shadow.Direction = this.Number(parameters[4])
                    return
                case "TextObject::Text::SetFontSize":
                    this.Target(parameters[0]).TextStyle().Size = max(1, int(this.Number(parameters[2])))
                    return
                case "TextObject::String":
                    var label IGDGameLayer = this.Target(parameters[0]); _ = label
                    var content string = this.Text(parameters[2]); _ = content
                    label.SetText(func() string { if ("+" == parameters[1]) { return label.Text() + content }; return content }())
                    return
                case "TiledSpriteObject::Opacity", "SetX", "SetY":
                    var eventAction string = func() string { if (type_ == "SetX") { return "MettreX" }; return func() string { if (type_ == "SetY") { return "MettreY" }; return func() string { if (type_ == "TiledSpriteObject::Opacity") { return "Opacity" }; return type_ }() }() }(); _ = eventAction
                    var actionArgs []string = Arrays_CopyOf(parameters, len(parameters)); _ = actionArgs
                    if (type_ == "SetX") || (type_ == "SetY") {
                        actionArgs[2] = JavaDesktopString(this.Number(parameters[2]))
                    }
                    var action *GDInstruction = NewGDInstruction(this.Scene, this.Game, make([]IBasicArrayList, 0), eventAction, false, actionArgs); _ = action
                    action.Arguments.PutAll(this.Arguments)
                    action.Execute()
                    return
                case "RotateTowardAngle":
                    var turning IGDGameLayer = this.Target(parameters[0]); _ = turning
                    var difference float64 = math.Remainder(float64(this.Number(parameters[1]) - float64(turning.GDGameLayer_().GdObject.Angle())), float64(360.0)); _ = difference
                    var speedLimit float64 = max(this.Number(parameters[2]), -(this.Number(parameters[2]))); _ = speedLimit
                    var maxTurn float64 = func() float64 { if speedLimit == 0.0 { return 180.0 }; return speedLimit * this.Util.TimeDelta() }(); _ = maxTurn
                    this.State.EventForces.Rotate(turning, max(-maxTurn, min(maxTurn, difference)))
                    return
                case "SetAngle":
                    var rotated IGDGameLayer = this.Target(parameters[0]); _ = rotated
                    rotated.GDGameLayer_().GdObject.SetAngle(int16(int64(math.Floor(float64(this.Number(parameters[2])) + 0.5))), rotated)
                    return
                case "AddForceTowardPosition", "RotateTowardPosition":
                    var aimed IGDGameLayer = this.Target(parameters[0]); _ = aimed
                    var dx float64 = this.Number(parameters[1]) - float64(aimed.GDGameLayer_().GdObject.CenterX()); _ = dx
                    var dy float64 = this.Number(parameters[2]) - float64(aimed.GDGameLayer_().GdObject.CenterY()); _ = dy
                    if dx == 0.0 && dy == 0.0 {
                        return
                    }
                    var direction float64 = (float64(math.Atan2(float64(dy), float64(dx))) * 180 / math.Pi); _ = direction
                    if ("AddForceTowardPosition" == type_) {
                        this.State.EventForces.Add(aimed, direction, this.Number(parameters[3]))
                    } else {
                        var current float64 = float64(aimed.GDGameLayer_().GdObject.Angle()); _ = current
                        var speed float64 = max(this.Number(parameters[3]), -(this.Number(parameters[3]))); _ = speed
                        var limit float64 = func() float64 { if speed == 0.0 { return 180.0 }; return speed * this.Util.TimeDelta() }(); _ = limit
                        var turn float64 = math.Remainder(float64(direction - current), float64(360)); _ = turn
                        aimed.GDGameLayer_().GdObject.SetAngle(int16(int64(math.Floor(float64(current + max(-limit, min(limit, turn))) + 0.5))), aimed)
                    }
                    return
                case "AddForceAL":
                    this.State.EventForces.Add(this.Target(parameters[0]), this.Number(parameters[1]), this.Number(parameters[2]))
                    return
                case "ClearForces", "Arreter":
                    this.State.EventForces.Stop(this.Target(parameters[0]))
                    return
                case "SetNumberVariable":
                    if this.HasBehaviorField(parameters[0]) {
                        this.Assign(this.Target("Object").GDGameLayer_().GdObject, this.FieldPath(parameters[0]), parameters[1], parameters[2])
                        return
                    }
                    this.Assign(parameters[0], parameters[1], parameters[2])
                    return
                case "SetBooleanVariable":
                    if this.HasBehaviorField(parameters[0]) {
                        this.Variables.Set(this.Target("Object").GDGameLayer_().GdObject, this.FieldPath(parameters[0]), this.Truth(parameters[1]))
                        return
                    }
                    break
                case "SetStringVariable":
                    if !this.HasBehaviorField(parameters[0]) && ("=" == parameters[1]) {
                        this.Variables.Set(this.Scene, this.IndexedPath(parameters[0]), this.Text(parameters[2]))
                        return
                    }
                    if this.HasBehaviorField(parameters[0]) {
                        var prefix string = func() string { if ("+" == parameters[1]) { return JavaDesktopString(this.BehaviorField(parameters[0])) }; return "" }(); _ = prefix
                        this.Variables.Set(this.Target("Object").GDGameLayer_().GdObject, this.FieldPath(parameters[0]), prefix + this.Text(parameters[2]))
                        return
                    }
                    break
                case "PlaySound":
                    this.Game.PlayExtensionSound(parameters[1])
                    return
                case "SceneVariablePushNumber", "SceneVariableRemoveAt", "GlobalVariableRemoveAt", "GlobalVariablePushString", "PushStringToObjectVariable", "CopyVariableToArgument", "CopyVariableToArgument2", "CopyArgumentToVariable", "CopyArgumentToVariable2", "SetZOrder", "VariableRemoveChild":
                    var operation string = func() string { if ("CopyArgumentToVariable" == type_) { return "CopyArgumentToVariable2" }; return type_ }(); _ = operation
                    var copyOut bool = (type_ == "CopyVariableToArgument") || (type_ == "CopyVariableToArgument2"); _ = copyOut
                    var operands []string = func() []string { if copyOut { return []string{parameters[0], this.IndexedPath(parameters[1])} }; return parameters }(); _ = operands
                    var instruction *GDInstruction = NewGDInstruction(this.Scene, this.Game, make([]IBasicArrayList, 0), operation, false, operands); _ = instruction
                    instruction.Arguments.PutAll(this.Arguments)
                    instruction.Execute()
                    return
                case "ResetTimer":
                    this.State.ResetTimer(this.Text(parameters[1]))
                    return
                case "RemoveTimer":
                    this.State.RemoveTimer(this.Text(parameters[1]))
                    return
                case "ModVarGlobal":
                    this.Assign(this.Game, this.IndexedPath(parameters[0]), parameters[1], parameters[2])
                    return
                case "ModVarGlobalTxt":
                    {
                        var path string = this.IndexedPath(parameters[0]); _ = path
                        var before string = func() string { if ("+" == parameters[1]) && this.Variables.Has(this.Game, path) { return JavaDesktopString(this.Variables.Get(this.Game, path)) }; return "" }(); _ = before
                        this.Variables.Set(this.Game, path, before + this.Text(parameters[2]))
                        return
                    }
                fallthrough
                case "SetGlobalVariableAsBoolean":
                    this.Variables.Set(this.Game, this.IndexedPath(parameters[0]), this.Truth(parameters[1]))
                    return
                case "ResetObjectTimer":
                    this.State.ResetObjectTimer(this.Target(parameters[0]), this.Text(parameters[1]))
                    return
                case "RemoveObjectTimer":
                    this.State.RemoveObjectTimer(this.Target(parameters[0]), this.Text(parameters[1]))
                    return
                case "SetReturnBoolean":
                    this.Returned = this.Truth(parameters[0])
                    this.HasReturn = true
                    return
                case "SetReturnString":
                    this.Returned = this.Text(parameters[0])
                    this.HasReturn = true
                    return
                case "EnableEffect", "SetEffectStringParameter":
                    var effect *GDInstruction = NewGDInstruction(this.Scene, this.Game, make([]IBasicArrayList, 0), type_, false, parameters); _ = effect
                    effect.Arguments.PutAll(this.Arguments)
                    effect.Execute()
                    return
                case "SetSceneVariableAsBoolean":
                    this.Variables.Set(this.Scene, this.IndexedPath(parameters[0]), this.Truth(parameters[1]))
                    return
                case "Create":
                    var name string = parameters[1]; _ = name
                    if !this.Factories.ContainsKey(name) {
                        panic(errors.New(JavaDesktopString("No creation binding for " + name)))
                    }
                    var created IGDGameLayer = this.Factories.Get(name).Create(this.State, int(this.Number(parameters[2])), int(this.Number(parameters[3])), this.Text(parameters[4])); _ = created
                    this.Layers(name).Add(created)
                    this.Select(name, created)
                    return
                case "ChangeWidth", "ChangeHeight":
                    var target IGDGameLayer = this.Target(parameters[0]); _ = target
                    var size int = int(this.Number(parameters[2])); _ = size
                    if !("=" == parameters[1]) {
                        panic(errors.New(JavaDesktopString(type_ + " " + parameters[1])))
                    }
                    target.GDGameLayer_().GdObject.UpdateSize(func() int { if (type_ == "ChangeWidth") { return size }; return target.GDGameLayer_().GdObject.GDObject_().Width }(), func() int { if (type_ == "ChangeHeight") { return size }; return target.GDGameLayer_().GdObject.GDObject_().Height }())
                    target.UpdateSize()
                    return
                case "Delete":
                    for anyType := range Java_DesktopRange[IGDGameLayer](this.Layers(parameters[0])) { _ = anyType;
                        if !anyType.IsDestroyed() {
                            anyType.SetDestroyed(true)
                        }
                    }
                    this.Layers(parameters[0]).Clear()
                    if ("Object" == parameters[0]) && this.Arguments.ContainsKey("Behavior") {
                        this.ReceiverDeleted = true
                    }
                    this.Arguments.Remove(parameters[0])
                    return
                case "TopDownMovementBehavior::SimulateLeftKey", "TopDownMovementBehavior::SimulateRightKey", "TopDownMovementBehavior::SimulateUpKey", "TopDownMovementBehavior::SimulateDownKey":
                    this.State.TopDown.Control(this.Target(parameters[0]), type_[strings.Index(type_, string("::Simulate")) + 10:len(type_) - 3])
                    return
                case "PlatformBehavior::SimulateRightKey", "PlatformBehavior::SimulateLeftKey":
                    this.State.Platforms.Control(this.Target(parameters[0]), func() string { if strings.HasSuffix(type_, "RightKey") { return "Right" }; return "Left" }())
                    return
                case "PlatformBehavior::MaxSpeed":
                    this.State.Platforms.SetMaximumSpeed(this.Target(parameters[0]), this.Number(parameters[3]))
                    return
                case "PlatformBehavior::IgnoreDefaultControls":
                    this.State.Platforms.IgnoreControls(this.Target(parameters[0]), this.Truth(parameters[2]))
                    return
                case "PlatformBehavior::ChangePlatformType":
                    this.State.Platforms.JumpThrough(this.Target(parameters[0]), ("Jumpthru" == this.Text(parameters[2])))
                    return
                case "SetBooleanObjectVariable", "SetObjectVariableAsBoolean":
                    this.Variables.Set(this.Target(parameters[0]).GDGameLayer_().GdObject, parameters[1], this.Truth(parameters[2]))
                    return
                case "SeparateFromObjects":
                    for other := range Java_DesktopRange[IGDGameLayer](this.Layers(parameters[1])) { _ = other;
                        this.Separate(this.Target(parameters[0]), other)
                    }
                    return
                case "SetStringObjectVariable":
                    var ownerLayer IGDGameLayer = this.Target(parameters[0]); _ = ownerLayer
                    var fieldName string = this.IndexedPath(parameters[1]); _ = fieldName
                    var prefix string = func() string { if ("+" == parameters[2]) && this.Variables.Has(ownerLayer.GDGameLayer_().GdObject, fieldName) { return JavaDesktopString(this.Variables.Get(ownerLayer.GDGameLayer_().GdObject, fieldName)) }; return "" }(); _ = prefix
                    this.Variables.Set(ownerLayer.GDGameLayer_().GdObject, fieldName, prefix + this.Text(parameters[3]))
                    return
                case "SetNumberObjectVariable", "ModVarObjet":
                    this.Assign(this.Target(parameters[0]).GDGameLayer_().GdObject, parameters[1], parameters[2], parameters[3])
                    return
                default:
                    break
            }
            if strings.HasPrefix(type_, "PrimitiveDrawing::") {
                this.Draw(type_[len("PrimitiveDrawing::"):], parameters)
                return
            }
            if (type_ == "Montre") || (type_ == "Cache") || (type_ == "Show") || (type_ == "Hide") {
                this.Target(parameters[0]).SetVisible((type_ == "Montre") || (type_ == "Show"))
                return
            }
            var separator int = strings.LastIndex(type_, string("::")); _ = separator
            if separator > 0 {
                var member string = type_[separator + 2:]; _ = member
                if strings.HasPrefix(member, "SetProperty") && len(parameters) == 3 {
                    var behavior string = JavaDesktopString(this.Arguments.GetOrDefault(parameters[1], parameters[1])); _ = behavior
                    var path string = this.PropertyPath(behavior, member[len("SetProperty"):]); _ = path
                    this.Variables.Set(this.Target(parameters[0]).GDGameLayer_().GdObject, path, this.Truth(parameters[2]))
                    return
                }
                if strings.HasPrefix(member, "SetProperty") && len(parameters) == 4 {
                    var behavior string = JavaDesktopString(this.Arguments.GetOrDefault(parameters[1], parameters[1])); _ = behavior
                    var path string = this.PropertyPath(behavior, member[len("SetProperty"):]); _ = path
                    var owner any = this.Target(parameters[0]).GDGameLayer_().GdObject; _ = owner
                    if func() bool { _, ok := any(this.Variables.Get(owner, path)).(string); return ok }() {
                        this.Variables.Set(owner, path, this.Text(parameters[3]))
                    } else {
                        this.Assign(owner, path, parameters[2], parameters[3])
                    }
                    return
                }
                if len(parameters) >= 4 && (parameters[2] == "=") {
                    var node IGDNode = this.Game.ExtensionNode(strings.ReplaceAll(type_, "::", "__") + "GDNode", this.Registry); _ = node
                    var objects []any = []any{this, this.Target(parameters[0]), parameters[1], JavaDesktopString(this.Number(parameters[3]))}; _ = objects
                    node.ProcessExtensionParams(objects, make([]int, 4), make([]int64, 4), make([]float32, 4))
                    return
                }
            }
            if strings.HasPrefix(type_, this.Extension + "::") {
                this.Dispatch(type_, parameters)
                return
            }
            panic(errors.New(JavaDesktopString("Extension action " + type_)))
    }
    

    // throws Exception
    func (this *GDExtensionExpression_Frame) SetResult(expression string) {
            this.Result = this.Number(expression)
    }

