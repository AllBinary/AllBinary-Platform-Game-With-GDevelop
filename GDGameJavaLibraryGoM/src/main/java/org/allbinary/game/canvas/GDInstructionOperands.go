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

// Resolve operands against the selected instance and the generated scene and game globals. 
type GDInstructionOperands struct {
    Scene IGDSceneGlobals
    Game IGDGlobals
    State *GDInstructionState
    Variables *GDInstructionVariables
    Util *GDUtil
    Arguments *JavaTypedMap[string, any]
    Selection *ArrayList
    Other *ArrayList
    Context []IGDGameLayer
    Selected int
    NearestNode int
    InstanceFilters []int
    PointerSource bool
    PointerSelection string
    CountLayers *ArrayList
    PositionFilters *ArrayList
    PointOffsetX int
    PointOffsetY int
}

// The Java class GDInstructionOperands has subclasses so its variables are this interface
type IGDInstructionOperands interface {
    GDInstructionOperands_() *GDInstructionOperands
    CardId(layer IGDGameLayer, behavior string) float64
    SetCardId(layer IGDGameLayer, behavior string, id float64)
    CheckCard(layer IGDGameLayer, type_ string, behavior string, expression string) bool
    SourceLayer(candidates *ArrayList) IGDGameLayer
    AddPositionFilter(target string, horizontal bool, op string, threshold string, inverted bool)
    PickedCount(target string, candidates *ArrayList) int
    CountInstances(target string, picked bool) int
    Collect(name string, list *ArrayList)
    CopyGridFields(source IGDGameLayer, target IGDGameLayer, fields [][]string) bool
    CollectScene(name string, list *ArrayList)
    Owner(path string) any
    ExpressionProperty(anyType IGDObject, name string) float64
    RectangleObjects(name string)
    Scope(expression string) any
    VariableText(owner any, path string) string
    RgbMean(arguments string) string
    HslToRgb(arguments string) string
    CameraLayer(arguments string) string
    StructurePath(raw string) string
    ObjectText(name string, field string) string
    Choose(argument string) string
    Digits(value int64, size int) string
    Text(value string) string
    NumericVariable(scope any, path string) float64
    BehaviorValue(layer IGDGameLayer, function string, argument string) float64
    GroupCenter(group string, horizontal bool) float64
    BetweenPositions(coordinates string, distance bool) float64
    Number(value string) float64
}

func (this *GDInstructionOperands) GDInstructionOperands_() *GDInstructionOperands {
    return this
}

var GDInstructionOperands_RANKS_PER_SUIT int = 13
var GDInstructionOperands_SUITS int = 4
var GDInstructionOperands_GRID_NEIGHBORS string = "__Minesweeper.Neighbors"
var GDInstructionOperands_NO_FILTERS []int = make([]int, 0)

func (this *GDInstructionOperands) initFields() {
    
    
    
    
    this.Util = GDUtil_GetInstance()
    this.Arguments = NewJavaTypedMap[string, any]()
    this.Selection = NewArrayList()
    this.Other = NewArrayList()
    this.Context = make([]IGDGameLayer, 0)
    
    this.NearestNode = -1
    this.InstanceFilters = GDInstructionOperands_NO_FILTERS
    
    this.PointerSelection = ""
    this.CountLayers = NewArrayList()
    this.PositionFilters = NewArrayList()
    
    
}


func GDInstructionOperands_CardColor(id float64) string {
        return func() string { if id <= float64(2 * GDInstructionOperands_RANKS_PER_SUIT - 1) { return "Red" }; return "Black" }()
}


// throws Exception
func (this *GDInstructionOperands) CardId(layer IGDGameLayer, behavior string) float64 {
        var path string = "__behavior." + behavior + ".CardId"; _ = path
        if !this.Variables.Has(layer.GDGameLayer_().GdObject, path) {
            return 0.0
        }
        return this.NumericVariable(layer.GDGameLayer_().GdObject, path)
}


// throws Exception
func (this *GDInstructionOperands) SetCardId(layer IGDGameLayer, behavior string, id float64) {
        this.Variables.Set(layer.GDGameLayer_().GdObject, "__behavior." + behavior + ".CardId", id)
}


func GDInstructionOperands_CardNumber(id float64, member string) float64 {
        if ("Value" == member) {
            return float64(math.Mod(float64(id), float64(GDInstructionOperands_RANKS_PER_SUIT)))
        }
        if ("SuiteId" == member) {
            return math.Floor(float64(id / float64(GDInstructionOperands_RANKS_PER_SUIT)))
        }
        if ("Id" == member) {
            return id
        }
        panic(errors.New(fmt.Sprint("Unknown card property " + member)))
}


// throws Exception
func (this *GDInstructionOperands) CheckCard(layer IGDGameLayer, type_ string, behavior string, expression string) bool {
        var id float64 = this.CardId(layer, behavior); _ = id
        if strings.HasSuffix(type_, "::CheckColor") {
            return (GDInstructionOperands_CardColor(id) == this.Text(expression))
        }
        return GDInstructionOperands_CardNumber(id, type_[strings.LastIndex(type_, string("::Check")) + 7:]) == this.Number(expression)
}


func (this *GDInstructionOperands) SourceLayer(candidates *ArrayList) IGDGameLayer {
        if this.PointerSource {
            /* Otherwise - statement - ForEachStmt */
        }
        if this.NearestNode >= 0 && this.State.NearestByNode.ContainsKey(this.NearestNode) {
            var nearest IGDGameLayer = Java_CollectionValue[IGDGameLayer](this.State.NearestByNode.Get(this.NearestNode)); _ = nearest
            if candidates.Contains(nearest) {
                return nearest
            }
        }
        if this.Selected < this.Selection.Size() && candidates.Contains(func() IGDGameLayer { value := any(this.Selection.Get(this.Selected)); if value == nil { var zero IGDGameLayer; return zero }; return value.(IGDGameLayer) }()) {
            return func() IGDGameLayer { value := any(this.Selection.Get(this.Selected)); if value == nil { var zero IGDGameLayer; return zero }; return value.(IGDGameLayer) }()
        }
        /* Otherwise - statement - ForEachStmt */
        return candidates.Get(0)
}


func (this *GDInstructionOperands) AddPositionFilter(target string, horizontal bool, op string, threshold string, inverted bool) {
        this.PositionFilters.Add(NewPositionFilter(target, horizontal, op, threshold, inverted))
}


// throws Exception
func (this *GDInstructionOperands) PickedCount(target string, candidates *ArrayList) int {
        if this.PositionFilters.IsEmpty() {
            return candidates.Size()
        }
        var count int = 0; _ = count
        /* Otherwise - statement - ForEachStmt */
        return count
}


// throws Exception
func (this *GDInstructionOperands) CountInstances(target string, picked bool) int {
        if picked {
            this.Collect(target, this.CountLayers)
        } else {
            this.CollectScene(target, this.CountLayers)
        }
        return func() int { if picked { return this.PickedCount(target, this.CountLayers) }; return this.CountLayers.Size() }()
}


func NewGDInstructionOperands(scene IGDSceneGlobals, game IGDGlobals) *GDInstructionOperands {
    this := &GDInstructionOperands{}
    this.initFields()
        this.Scene = scene
        this.Game = game
        this.State = scene.GDSceneGlobals_().Instructions
        this.Variables = this.State.Variables
    return this
}


// throws Exception
func (this *GDInstructionOperands) Collect(name string, list *ArrayList) {
        this.CollectScene(name, list)
        if !(len(this.PointerSelection) == 0) && (this.PointerSelection == name) {
            for n := int(list.Size() - 1); n >= 0; n-- {
                if !this.State.OverPointer(list.Get(n), this.Util.MouseX(), this.Util.MouseY()) {
                    list.Remove(n)
                }
            }
        }
        /* Otherwise - statement - ForEachStmt */
}


// throws Exception
func (this *GDInstructionOperands) CopyGridFields(source IGDGameLayer, target IGDGameLayer, fields [][]string) bool {
        if source == nil || target == nil || source.IsDestroyed() || target.IsDestroyed() {
            return false
        }
        /* Otherwise - statement - ForEachStmt */
        return true
}


// throws Exception
func (this *GDInstructionOperands) CollectScene(name string, list *ArrayList) {
        list.Clear()
        if this.State.ReleasedGroups.ContainsKey(name) {
            var picked IGDGameLayer = Java_CollectionValue[IGDGameLayer](this.State.ReleasedGroups.Get(name)); _ = picked
            if !picked.IsDestroyed() {
                list.Add(picked)
            }
            return
        }
        this.Variables.Collect(this.Scene, name, list)
        if list.IsEmpty() {
            this.Variables.Collect(this.Game, name, list)
        }
}


// throws Exception
func (this *GDInstructionOperands) Owner(path string) any {
        var dot int = strings.Index(path, string('.')); _ = dot
        var bracket int = strings.Index(path, string('[')); _ = bracket
        var end int = func() int { if bracket < 0 { return dot }; return func() int { if dot < 0 { return bracket }; return min(dot, bracket) }() }(); _ = end
        var root string = func() string { if end < 0 { return path }; return path[0:end] }(); _ = root
        if !this.Variables.Has(this.Scene, root) && this.Variables.Has(this.Game, root) {
            return this.Game
        }
        return this.Scene
}


func GDInstructionOperands_Unquote(value string) string {
        if len(value) >= 2 && strings.HasPrefix(value, "\"") && strings.HasSuffix(value, "\"") {
            var literal string = value[1:len(value) - 1]; _ = literal
            if strings.Index(literal, string('\\')) < 0 {
                return literal
            }
            var text *strings.Builder = &strings.Builder{}; _ = text
            for i := int(0); i < len(literal); i++ {
                var ch rune = rune(literal[i]); _ = ch
                if ch == '\\' && i + 1 < len(literal) {
                    var escaped rune = rune(literal[Java_PreIncrement(&i)]); _ = escaped
                    if escaped != '\\' && escaped != '"' {
                        Java_StringBuilderAppend(text, '\\')
                    }
                    Java_StringBuilderAppend(text, escaped)
                } else {
                    Java_StringBuilderAppend(text, ch)
                }
            }
            return text.String()
        }
        return value
}


func GDInstructionOperands_Compare(left float64, op string, right float64) bool {
        switch op {
            case "=", "==":
                return left == right
            case "!=", "<>":
                return left != right
            case "<":
                return left < right
            case "<=":
                return left <= right
            case ">":
                return left > right
            case ">=":
                return left >= right
            default:
                panic(errors.New(fmt.Sprint("Comparison " + op)))
        }
    panic("unreachable")
}


func (this *GDInstructionOperands) ExpressionProperty(anyType IGDObject, name string) float64 {
        return GDInstructionOperands_Property(anyType, name)
}


func GDInstructionOperands_HalfExtent(anyType IGDObject, horizontal bool) float64 {
        var width float64 = float64(func() int { if horizontal { return anyType.GDObject_().Width }; return anyType.GDObject_().Height }()); _ = width
        var height float64 = float64(func() int { if horizontal { return anyType.GDObject_().Height }; return anyType.GDObject_().Width }()); _ = height
        var angle int = int(anyType.Angle()) % 180; _ = angle
        if angle == 0 {
            return width * 0.5
        }
        if max(angle, -(angle)) == 90 {
            return height * 0.5
        }
        var radians float64 = (float64(angle) * math.Pi / 180); _ = radians
        return (max(math.Cos(float64(radians)), -(math.Cos(float64(radians)))) * width + max(math.Sin(float64(radians)), -(math.Sin(float64(radians)))) * height) * 0.5
}


func GDInstructionOperands_EdgeCoordinate(layer IGDGameLayer, side string) float64 {
        var horizontal bool = ("BoundingBoxLeft" == side) || ("BoundingBoxRight" == side); _ = horizontal
        return GDInstructionOperands_Property(layer.GDGameLayer_().GdObject, side) - float64((func() int { if horizontal { return layer.SpriteOriginX() }; return layer.SpriteOriginY() }()))
}


func GDInstructionOperands_MovingCenter(layer IGDGameLayer, horizontal bool) float64 {
        var origin int = func() int { if horizontal { return layer.SpriteOriginX() }; return layer.SpriteOriginY() }(); _ = origin
        if origin == 0 {
            return GDInstructionOperands_Property(layer.GDGameLayer_().GdObject, func() string { if horizontal { return "BoundingBoxCenterX" }; return "BoundingBoxCenterY" }())
        }
        return (func() float64 { if horizontal { return float64(layer.GDGameLayer_().GdObject.X()) + float64(layer.GDGameLayer_().GdObject.GDObject_().Width) * 0.5 }; return float64(layer.GDGameLayer_().GdObject.Y()) + float64(layer.GDGameLayer_().GdObject.GDObject_().Height) * 0.5 }()) - float64(origin)
}


func GDInstructionOperands_DistanceToClosestEdge(center IGDGameLayer, moving IGDGameLayer) float64 {
        var x float64 = GDInstructionOperands_MovingCenter(moving, true); _ = x
        var y float64 = GDInstructionOperands_MovingCenter(moving, false); _ = y
        var left float64 = GDInstructionOperands_EdgeCoordinate(center, "BoundingBoxLeft"); _ = left
        var right float64 = GDInstructionOperands_EdgeCoordinate(center, "BoundingBoxRight"); _ = right
        var top float64 = GDInstructionOperands_EdgeCoordinate(center, "BoundingBoxTop"); _ = top
        var bottom float64 = GDInstructionOperands_EdgeCoordinate(center, "BoundingBoxBottom"); _ = bottom
        if x >= left && x <= right && y >= top && y <= bottom {
            return min(min(x - left, right - x), min(y - top, bottom - y))
        }
        return math.Hypot(float64(x - float64(max(left, min(right, x)))), float64(y - float64(max(top, min(bottom, y)))))
}


// throws Exception
func (this *GDInstructionOperands) RectangleObjects(name string) {
        if func() bool { _, ok := any(this.Arguments.Get(name)).(IGDGameLayer); return ok }() {
            this.Other.Clear()
            this.Other.Add(func() IGDGameLayer { value := any(this.Arguments.Get(name)); if value == nil { var zero IGDGameLayer; return zero }; return value.(IGDGameLayer) }())
        } else {
            this.Collect(name, this.Other)
        }
}


func GDInstructionOperands_Property(anyType IGDObject, name string) float64 {
        switch name {
            case "Opacity":
                return float64(anyType.GDObject_().Opacity)
            case "CurrentTime":
                return anyType.GDObject_().Video.Time()
            case "Duration":
                return anyType.GDObject_().Video.Duration()
            case "Volume":
                return anyType.GDObject_().Video.Volume().(float64)
            case "PlaybackSpeed":
                return 1.0
            case "Width":
                return float64(anyType.GDObject_().Width)
            case "Height":
                return float64(anyType.GDObject_().Height)
            case "X":
                return float64(anyType.X())
            case "Y":
                return float64(anyType.Y())
            case "BoundingBoxLeft":
                return float64(anyType.X()) + float64(anyType.GDObject_().Width) * 0.5 - GDInstructionOperands_HalfExtent(anyType, true)
            case "BoundingBoxTop":
                return float64(anyType.Y()) + float64(anyType.GDObject_().Height) * 0.5 - GDInstructionOperands_HalfExtent(anyType, false)
            case "CenterX", "BoundingBoxCenterX":
                return float64(anyType.X()) + float64(anyType.GDObject_().Width) * (0.5 - anyType.GDObject_().MaskAnchorX)
            case "CenterY", "BoundingBoxCenterY":
                return float64(anyType.Y()) + float64(anyType.GDObject_().Height) * (0.5 - anyType.GDObject_().MaskAnchorY)
            case "BoundingBoxRight":
                return float64(anyType.X()) + float64(anyType.GDObject_().Width) * 0.5 + GDInstructionOperands_HalfExtent(anyType, true)
            case "BoundingBoxBottom":
                return float64(anyType.Y()) + float64(anyType.GDObject_().Height) * 0.5 + GDInstructionOperands_HalfExtent(anyType, false)
            case "Animation":
                return float64(anyType.GDObject_().Animation)
            case "AnimationSpeedScale":
                return float64(anyType.GDObject_().TimeScale)
            case "SpineObject::Animation", "SpineObject::SpineObject::Animation":
                return float64(anyType.GDObject_().AnimationMixingDuration)
            case "ZOrder":
                return float64(anyType.GDObject_().ZOrder - anyType.GDObject_().PlacementDepthBase)
            case "Direction":
                return float64(anyType.DirectionOrAngle())
            case "ScaleX":
                return float64(anyType.GDObject_().ScaleX)
            case "ScaleY":
                return float64(anyType.GDObject_().ScaleY)
            case "Angle":
                return float64(anyType.Angle())
            default:
                panic(errors.New(fmt.Sprint("Object property " + name)))
        }
    panic("unreachable")
}


func GDInstructionOperands_Operator(expression string, operators string) int {
        var depth int = 0; _ = depth
        var last int = -1; _ = last
        var quoted bool = false; _ = quoted
        for i := int(0); i < len(expression); i++ {
            var ch rune = rune(expression[i]); _ = ch
            if quoted && ch == '\\' {
                i++
                continue
            }
            if ch == '"' {
                quoted = !quoted
            }
            if quoted {
                continue
            }
            if ch == '(' || ch == '[' {
                depth++
            }
            if ch == ')' || ch == ']' {
                depth--
            }
            if depth < 0 {
                panic(errors.New(fmt.Sprint("Unbalanced expression " + expression)))
            }
            if depth == 0 && strings.Index(operators, string(ch)) >= 0 {
                var previous int = i - 1; _ = previous
                for previous >= 0 && unicode.IsSpace(rune(expression[previous])) {
                    previous--
                }
                if previous < 0 || strings.Index("+-*/(", string(rune(expression[previous]))) >= 0 {
                    continue
                }
                if previous > 0 && strings.Index("eE", string(rune(expression[previous]))) >= 0 && unicode.IsDigit(rune(expression[previous - 1])) && (ch == '+' || ch == '-') {
                    continue
                }
                last = i
            }
        }
        if depth != 0 || quoted {
            panic(errors.New(fmt.Sprint("Unbalanced expression " + expression)))
        }
        return last
}


func GDInstructionOperands_Term(value string) string {
        var term string = strings.TrimSpace(value); _ = term
        if strings.HasPrefix(term, "this.gdUtil.") {
            return term[len("this.gdUtil."):]
        }
        if strings.HasPrefix(term, "gdUtil.") {
            return term[len("gdUtil."):]
        }
        return term
}


func GDInstructionOperands_Path(value string) string {
        var name string = strings.TrimSpace(value); _ = name
        if strings.HasPrefix(name, "this.globals.") {
            return name[len("this.globals."):]
        }
        if strings.HasPrefix(name, "this.gameGlobals.") {
            return name[len("this.gameGlobals."):]
        }
        if strings.HasPrefix(name, "globals.") {
            return name[len("globals."):]
        }
        if strings.HasPrefix(name, "gameGlobals.") {
            return name[len("gameGlobals."):]
        }
        if strings.HasPrefix(name, "this.") {
            return name[len("this."):]
        }
        return name
}


// throws Exception
func (this *GDInstructionOperands) Scope(expression string) any {
        if strings.HasPrefix(expression, "this.gameGlobals.") || strings.HasPrefix(expression, "gameGlobals.") {
            return this.Game
        }
        if strings.HasPrefix(expression, "this.") || strings.HasPrefix(expression, "globals.") {
            return this.Scene
        }
        return this.Owner(expression)
}


func GDInstructionOperands_StringValue(value any) string {
        if Java_IsNumber(value) {
            var number any = func() any { value := any(value); if value == nil { var zero any; return zero }; return value.(any) }(); _ = number
            if Java_NumberDoubleValue(number) == float64(Java_NumberLongValue(number)) {
                return fmt.Sprint(Java_NumberLongValue(number))
            }
        }
        return fmt.Sprint(value)
}


// throws Exception
func (this *GDInstructionOperands) VariableText(owner any, path string) string {
        var open int = strings.Index(path, string('[')); _ = open
        if open > 0 && strings.HasSuffix(path, "]") && !strings.Contains(path, "][") {
            var base string = path[0:open]; _ = base
            if this.Variables.Has(owner, base) {
                var array any = this.Variables.Get(owner, base); _ = array
                if (reflect.TypeOf(array).Kind() == reflect.Slice) {
                    var index int = int(this.Number(path[open + 1:len(path) - 1])); _ = index
                    if index < 0 || index >= Array_GetLength(array) {
                        return ""
                    }
                    return GDInstructionOperands_StringValue(Array_Get(array, index))
                }
            }
        }
        if !this.Variables.Has(owner, path) {
            return ""
        }
        return GDInstructionOperands_StringValue(this.Variables.Get(owner, path))
}


func GDInstructionOperands_Channel(hue float64, saturation float64, lightness float64, offset int) int {
        var k float64 = float64(math.Mod(float64((float64(offset) + hue / 30.0)), float64(12))); _ = k
        var amplitude float64 = saturation * float64(min(lightness, 1.0 - lightness)); _ = amplitude
        var factor float64 = max(-1, min(1, min(k - 3.0, 9.0 - k))); _ = factor
        return int(int64(math.Floor(float64(255.0 * (lightness - amplitude * factor)) + 0.5)))
}


// throws Exception
func (this *GDInstructionOperands) RgbMean(arguments string) string {
        var last int = GDInstructionOperands_Operator(arguments, ","); _ = last
        var first int = GDInstructionOperands_Operator(arguments[0:last], ","); _ = first
        var low int = GDRichText_Rgb(this.Text(arguments[0:first])); _ = low
        var high int = GDRichText_Rgb(this.Text(arguments[first + 1:last])); _ = high
        var ratio float64 = this.Number(arguments[last + 1:]); _ = ratio
        var color *strings.Builder = &strings.Builder{}; _ = color
        for shift := int(16); shift >= 0; shift -= 8 {
            if shift < 16 {
                Java_StringBuilderAppend(color, ';')
            }
            var a int = (int(uint32(low) >> (shift))) & 255; _ = a
            var b int = (int(uint32(high) >> (shift))) & 255; _ = b
            Java_StringBuilderAppend(color, max(0, min(255, int(int64(math.Floor(float64(float64(a) + ratio * float64((b - a))) + 0.5))))))
        }
        return color.String()
}


// throws Exception
func (this *GDInstructionOperands) HslToRgb(arguments string) string {
        var last int = GDInstructionOperands_Operator(arguments, ","); _ = last
        if last <= 0 {
            panic(errors.New(fmt.Sprint("Expected HSL components")))
        }
        var first int = GDInstructionOperands_Operator(arguments[0:last], ","); _ = first
        if first <= 0 || GDInstructionOperands_Operator(arguments[0:first], ",") >= 0 {
            panic(errors.New(fmt.Sprint("Expected three HSL components")))
        }
        var hue float64 = float64(math.Mod(float64((float64(math.Mod(float64(this.Number(arguments[0:first])), float64(360))) + 360.0)), float64(360))); _ = hue
        var saturation float64 = max(0, min(100.0, this.Number(arguments[first + 1:last]))) / 100; _ = saturation
        var lightness float64 = max(0, min(100.0, this.Number(arguments[last + 1:]))) / 100; _ = lightness
        return fmt.Sprint(GDInstructionOperands_Channel(hue, saturation, lightness, 0)) + ";" + fmt.Sprint(GDInstructionOperands_Channel(hue, saturation, lightness, 8)) + ";" + fmt.Sprint(GDInstructionOperands_Channel(hue, saturation, lightness, 4))
}


// throws Exception
func (this *GDInstructionOperands) CameraLayer(arguments string) string {
        var comma int = GDInstructionOperands_Operator(arguments, ","); _ = comma
        return this.Text(func() string { if comma < 0 { return arguments }; return arguments[0:comma] }())
}


// throws Exception
func (this *GDInstructionOperands) StructurePath(raw string) string {
        var path string = GDInstructionOperands_Path(raw); _ = path
        var result *strings.Builder = &strings.Builder{}; _ = result
        var start int = 0; _ = start
        var open int = strings.Index(path, string('[')); _ = open
        for open >= 0 {
            var end int = Java_StringIndexOf(path, string(']'), open); _ = end
            if end == -1 {
                return path
            }
            var identifier string = path[open + 1:end]; _ = identifier
            var base string = path[0:open]; _ = base
            var arrayOwner any = this.Owner(base); _ = arrayOwner
            if start == 0 && this.Variables.Has(arrayOwner, base) && (reflect.TypeOf(this.Variables.Get(arrayOwner, base)).Kind() == reflect.Slice) {
                Java_StringBuilderAppend(Java_StringBuilderAppend(Java_StringBuilderAppend(result, base), '.'), int(this.Number(identifier)))
            } else if strings.Index(identifier, string('.')) > 0 && !strings.HasPrefix(identifier, "\"") {
                Java_StringBuilderAppend(Java_StringBuilderAppend(Java_StringBuilderAppend(result, path, start, open), '.'), this.Text(identifier))
            } else if this.Arguments.ContainsKey(identifier) {
                Java_StringBuilderAppend(Java_StringBuilderAppend(Java_StringBuilderAppend(result, path, start, open), '.'), this.Arguments.Get(identifier))
            } else if strings.HasPrefix(identifier, "\"") || strings.HasSuffix(identifier, ")") {
                Java_StringBuilderAppend(Java_StringBuilderAppend(Java_StringBuilderAppend(result, path, start, open), '.'), this.Text(identifier))
            } else {
                Java_StringBuilderAppend(Java_StringBuilderAppend(Java_StringBuilderAppend(result, path, start, open), '.'), identifier)
            }
            start = end + 1
            open = Java_StringIndexOf(path, string('['), start)
        }
        return fmt.Sprint(Java_StringBuilderAppend(result, path[start:]))
}


// throws Exception
func (this *GDInstructionOperands) ObjectText(name string, field string) string {
        this.Collect(name, this.Other)
        if this.Other.IsEmpty() {
            return ""
        }
        var owner IGDObject = this.SourceLayer(this.Other).GDGameLayer_().GdObject; _ = owner
        return func() string { if this.Variables.Has(owner, field) { return this.VariableText(owner, field) }; return "" }()
}


// throws Exception
func (this *GDInstructionOperands) Choose(argument string) string {
        var choices []string = strings.Split(this.Text(argument), ); _ = choices
        return choices[this.Util.Random(len(choices) - 1).(int)]
}


func GDInstructionOperands_ParseChoice(raw string) float64 {
        var value string = strings.TrimSpace(raw); _ = value
        var index int = func() int { if strings.HasPrefix(value, "+") || strings.HasPrefix(value, "-") { return 1 }; return 0 }(); _ = index
        var start int = index; _ = start
        for index < len(value) && rune(value[index]) >= '0' && rune(value[index]) <= '9' {
            index++
        }
        var digits int = index - start; _ = digits
        if index < len(value) && rune(value[index]) == '.' {
            index++
            for index < len(value) && rune(value[index]) >= '0' && rune(value[index]) <= '9' {
                index++
                digits++
            }
        }
        if digits == 0 {
            return float64(Double_NaN)
        }
        if index < len(value) && (rune(value[index]) == 'E' || rune(value[index]) == 'e') {
            var exp int = Java_PostIncrement(&index); _ = exp
            if index < len(value) && (rune(value[index]) == '-' || rune(value[index]) == '+') {
                index++
            }
            var after int = index; _ = after
            for index < len(value) && rune(value[index]) >= '0' && rune(value[index]) <= '9' {
                index++
            }
            if (int32(index) == int32(after)) {
                index = exp
            }
        }
        return Java_ParseDouble(value[0:index])
}


func (this *GDInstructionOperands) Digits(value int64, size int) string {
        var text string = fmt.Sprint(value); _ = text
        return func() string { if len(text) < size { return "000"[0:size - len(text)] + text }; return text }()
}


// throws Exception
func (this *GDInstructionOperands) Text(value string) string {
        var expression string = GDInstructionOperands_Term(value); _ = expression
        if (len(expression) == 0) || (expression == "EMPTY_STRING") {
            return ""
        }
        var plus int = GDInstructionOperands_Operator(expression, "+"); _ = plus
        if plus > 0 {
            return this.Text(expression[0:plus]) + this.Text(expression[plus + 1:])
        }
        if strings.HasPrefix(expression, "\"") {
            return GDInstructionOperands_Unquote(expression)
        }
        if strings.HasSuffix(expression, ".ClickedButtonId()") {
            var objectName string = GDInstructionOperands_Path(expression[0:strings.Index(expression, string(".ClickedButtonId()"))]); _ = objectName
            return this.State.TitleClicks.GetOrDefault(objectName, "")
        }
        var open int = strings.Index(expression, string('(')); _ = open
        if open >= 0 && strings.HasSuffix(expression, ")") {
            var function string = expression[0:open]; _ = function
            var arg string = strings.TrimSpace(expression[open + 1:len(expression) - 1]); _ = arg
            if strings.HasPrefix(function, "DialogueTree::") {
                var operation string = GDInstructionOperands_Term(function[len("DialogueTree::"):]); _ = operation
                if ("Option" == operation) {
                    return this.State.Dialogue.Option(int(this.Number(arg)))
                }
                if ("OptionsCount" == operation) {
                    return fmt.Sprint(this.State.Dialogue.OptionCount())
                }
                return this.State.Dialogue.Expression(operation, GDInstructionOperands_Unquote(arg))
            }
            if strings.HasSuffix(function, ".PickedChoice") || strings.HasSuffix(function, ".FocusedChoice") || strings.HasSuffix(function, ".Speaker") || strings.HasSuffix(function, ".Portrait") {
                this.Collect(function[0:strings.Index(function, string('.'))], this.Other)
                if !this.Other.IsEmpty() {
                    var box *GDDialogueBox = this.SourceLayer(this.Other).GDGameLayer_().DialogueBox; _ = box
                    if box != GDDialogueBox_EMPTY {
                        if strings.HasSuffix(function, ".PickedChoice") {
                            return box.Picked(this.State.FrameIndex())
                        }
                        if strings.HasSuffix(function, ".FocusedChoice") {
                            return box.FocusedChoice()
                        }
                        if strings.HasSuffix(function, ".Speaker") {
                            return box.Speaker()
                        }
                        return box.Portrait()
                    }
                }
            }
            if strings.HasSuffix(function, ".SelectedItem") || strings.HasSuffix(function, ".LockedItemChoice") || strings.HasSuffix(function, ".FocusedItem") {
                this.Collect(function[0:strings.Index(function, string('.'))], this.Other)
                if this.Other.IsEmpty() {
                    return ""
                }
                var owner IGDGameLayer = this.SourceLayer(this.Other); _ = owner
                if owner.GDGameLayer_().CharacterSelector != GDCharacterSelector_EMPTY {
                    if strings.HasSuffix(function, ".LockedItemChoice") {
                        return owner.GDGameLayer_().CharacterSelector.LockedChoice()
                    }
                    if strings.HasSuffix(function, ".FocusedItem") {
                        return owner.GDGameLayer_().CharacterSelector.Focused()
                    }
                    return owner.GDGameLayer_().CharacterSelector.Selected()
                }
                return this.VariableText(owner.GDGameLayer_().GdObject, "SelectedItemId")
            }
            if strings.HasSuffix(function, ".ItemIcon") || strings.HasSuffix(function, ".EquippedItem") || strings.HasSuffix(function, ".FailureReason") {
                this.Collect(function[0:strings.Index(function, string('.'))], this.Other)
                if this.Other.IsEmpty() {
                    return ""
                }
                var shop *GDShopDialog = func() IGDGameLayer { value := any(this.Other.Get(0)); if value == nil { var zero IGDGameLayer; return zero }; return value.(IGDGameLayer) }().GDGameLayer_().Shop; _ = shop
                if strings.HasSuffix(function, ".FailureReason") {
                    return shop.Failure()
                }
                return func() string { if strings.HasSuffix(function, ".ItemIcon") { return shop.Image(this.Text(arg)) }; return shop.Equipped(this.Text(arg)) }()
            }
            if (function == "SettingsDialog::ChoiceValue") || (function == "SettingsDialog::this.gdUtil.ChoiceValue") {
                return this.State.Dialogs.Label(this.Text(arg))
            }
            if strings.Contains(function, ".Swipe::") && strings.HasSuffix(function, "Average4Direction") {
                return this.State.ObjectSwipe.Average(false)
            }
            if strings.Contains(function, ".Swipe::") && strings.HasSuffix(function, "Average8Direction") {
                return this.State.ObjectSwipe.Average(true)
            }
            switch function {
                case "":
                    return this.Text(arg)
                case "FileSystem.DesktopPath", "FileSystem::DesktopPath", "FileSystem::this.gdUtil.DesktopPath":
                    return GDDirectories_GetInstance().DesktopPath()
                case "FileSystem.DocumentsPath", "FileSystem::DocumentsPath", "FileSystem::this.gdUtil.DocumentsPath":
                    return GDDirectories_GetInstance().DocumentsPath()
                case "FileSystem.PathDelimiter", "FileSystem::PathDelimiter", "FileSystem::this.gdUtil.PathDelimiter":
                    return fmt.Sprint(FileSystem_PathDelimiter())
                case "LastPressedKey":
                    return this.State.LastPressedKey()
                case "Toolbar::SelectedTool", "Toolbar::this.gdUtil.SelectedTool":
                    return this.State.SelectedTool
                case "NewLine":
                    return "\n"
                case "GetArgumentAsString":
                    return GDInstructionOperands_StringValue(this.Arguments.GetOrDefault(GDInstructionOperands_Unquote(arg), ""))
                case "VariableString":
                    return this.VariableText(this.Scope(arg), func() string { if strings.Contains(arg, "[") { return this.StructurePath(arg) }; return GDInstructionOperands_Path(arg) }())
                case "GlobalVariableString":
                    var globalTextPath string = func() string { if strings.Contains(arg, "][") || strings.Contains(arg, ".") { return this.StructurePath(arg) }; return GDInstructionOperands_Path(arg) }(); _ = globalTextPath
                    if this.Game.GDGlobals_().ImplicitStructureStrings.ContainsKey(globalTextPath) {
                        return this.Game.GDGlobals_().ImplicitStructureStrings.Get(globalTextPath)
                    }
                    return this.VariableText(this.Game, globalTextPath)
                case "Choose::RandomString", "Choose::this.gdUtil.RandomString":
                    return this.Choose(arg)
                case "ArrayTools::Join", "ArrayTools::this.gdUtil.Join":
                    var comma int = GDInstructionOperands_Operator(arg, ","); _ = comma
                    var source string = strings.TrimSpace(arg[0:comma]); _ = source
                    var values any = this.Variables.Get(this.Scope(source), GDInstructionOperands_Path(source)); _ = values
                    if !(func() bool { _, ok := any(values).([]string); return ok }()) {
                        return ""
                    }
                    return String_Join(this.Text(arg[comma + 1:]), func() []string { value := any(values); if value == nil { var zero []string; return zero }; return value.([]string) }())
                case "SubStr":
                    var end int = GDInstructionOperands_Operator(arg, ","); _ = end
                    var split int = GDInstructionOperands_Operator(arg[0:end], ","); _ = split
                    var original string = this.Text(arg[0:split]); _ = original
                    var begin int = min(len(original), max(0, int(this.Number(arg[split + 1:end])))); _ = begin
                    var length int = max(0, int(this.Number(arg[end + 1:]))); _ = length
                    return original[begin:begin + min(length, len(original) - begin)]
                case "VoiceRecognition::RetrieveStatus", "VoiceRecognition::this.gdUtil.RetrieveStatus":
                    return this.State.VoiceRecognition.Status()
                case "VoiceRecognition::RetrieveError", "VoiceRecognition::this.gdUtil.RetrieveError":
                    return this.State.VoiceRecognition.Error()
                case "VoiceRecognition::RetrievetResultText", "VoiceRecognition::this.gdUtil.RetrievetResultText":
                    return this.State.VoiceRecognition.Result()
                case "Gamepads::this.gdUtil.GamepadType":
                    return this.State.GamepadType(int(this.Number(arg)))
                case "Gamepads::this.gdUtil.LastButtonString":
                    var layoutComma int = GDInstructionOperands_Operator(arg, ","); _ = layoutComma
                    return this.State.LastGamepadButton(int(this.Number(arg[0:layoutComma])), this.Text(arg[layoutComma + 1:]))
                case "CommonUtils::this.gdUtil.ToLocaleString":
                    return NumberFormat_GetNumberInstance().Format(this.Number(arg))
                case "TimeFormatter::ClipTime", "TimeFormatter::this.gdUtil.ClipTime":
                    {
                        var seconds int64 = max(0, int64(math.Floor(float64(this.Number(arg)) + 0.5))); _ = seconds
                        var partial string = this.Digits(seconds / 60 % 60, 2) + ":" + this.Digits(seconds % 60, 2); _ = partial
                        return func() string { if seconds < 3600 { return partial }; return this.Digits(seconds / 3600, 2) + ":" + partial }()
                    }
                fallthrough
                case "TimeFormatter::this.gdUtil.SecondsToHHMMSS000":
                    var millis int64 = Java_FloorMod(int64((this.Number(arg) * 1000.0)), 86400000); _ = millis
                    var clock string = this.Digits(millis / 3600000, 2) + ":" + this.Digits(millis / 60000 % 60, 2) + ":" + this.Digits(millis / 1000 % 60, 2) + "." + this.Digits(millis % 1000, 3); _ = clock
                    return func() string { if millis < 3600000 { return clock[3:] }; return clock }()
                case "PlayerAuthentication::this.gdUtil.Username":
                    return ""
                case "SwipeGesture::Layer", "SwipeGesture::this.gdUtil.Layer":
                    return this.State.Swipe.Layer
                case "LargeNumberToString", "ToString":
                    return GDInstructionOperands_StringValue(this.Number(arg))
                case "PlayingCard::Color", "PlayingCard::this.gdUtil.Color":
                    return GDInstructionOperands_CardColor(this.Number(arg))
                case "ColorConversion::HslToRgb", "ColorConversion::this.gdUtil.HslToRgb":
                    return this.HslToRgb(arg)
                case "ColorConversion::RgbMean", "ColorConversion::this.gdUtil.RgbMean":
                    return this.RgbMean(arg)
                default:
                    if strings.HasSuffix(function, ".VariableString") && this.Selected < this.Selection.Size() {
                        var anyType IGDObject = func() IGDGameLayer { value := any(this.Selection.Get(this.Selected)); if value == nil { var zero IGDGameLayer; return zero }; return value.(IGDGameLayer) }().GDGameLayer_().GdObject; _ = anyType
                        if (function == anyType.GDObject_().Name + ".VariableString") {
                            return this.VariableText(anyType, GDInstructionOperands_Path(arg))
                        }
                    }
                    if strings.HasSuffix(function, ".AnimationName") {
                        this.Collect(function[0:len(function) - len(".AnimationName")], this.Other)
                        if this.Other.IsEmpty() {
                            return ""
                        }
                        var anyType IGDObject = this.SourceLayer(this.Other).GDGameLayer_().GdObject; _ = anyType
                        return anyType.GetAnimationFromIndex(anyType.GDObject_().Animation)
                    }
                    if strings.HasSuffix(function, ".ObjectName") {
                        this.Collect(function[0:len(function) - len(".ObjectName")], this.Other)
                        return func() string { if this.Other.IsEmpty() { return "" }; return func() IGDGameLayer { value := any(this.Other.Get(0)); if value == nil { var zero IGDGameLayer; return zero }; return value.(IGDGameLayer) }().GDGameLayer_().GdObject.GDObject_().Name }()
                    }
                    if strings.HasSuffix(function, ".String") {
                        this.Collect(function[0:len(function) - len(".String")], this.Other)
                        return func() string { if this.Other.IsEmpty() { return "" }; return func() IGDGameLayer { value := any(this.Other.Get(0)); if value == nil { var zero IGDGameLayer; return zero }; return value.(IGDGameLayer) }().Text() }()
                    }
                    if strings.HasSuffix(function, "GDGameLayer.Text") {
                        this.Collect(function[0:len(function) - len("GDGameLayer.Text")], this.Other)
                        return func() string { if this.Other.IsEmpty() { return "" }; return this.SourceLayer(this.Other).Text() }()
                    }
                    if strings.HasSuffix(function, ".VariableString") {
                        return this.ObjectText(function[0:strings.Index(function, string('.'))], arg)
                    }
                    if strings.HasSuffix(function, ".Animation::Name") || strings.HasSuffix(function, ".Animation::this.gdUtil.Name") {
                        this.Collect(function[0:strings.Index(function, string('.'))], this.Other)
                        if this.Other.IsEmpty() {
                            return ""
                        }
                        var animated IGDObject = this.SourceLayer(this.Other).GDGameLayer_().GdObject; _ = animated
                        return animated.GetAnimationFromIndex(animated.GDObject_().Animation)
                    }
                    if strings.HasSuffix(function, ".AnimationName") {
                        this.Collect(function[0:len(function) - len(".AnimationName")], this.Other)
                        if this.Other.IsEmpty() {
                            return ""
                        }
                        var anyType IGDObject = this.SourceLayer(this.Other).GDGameLayer_().GdObject; _ = anyType
                        return anyType.GetAnimationFromIndex(anyType.GDObject_().Animation)
                    }
                    if strings.HasSuffix(function, ".ObjectName") {
                        if !(len(this.State.ClickedObject) == 0) {
                            return this.State.ClickedObject
                        }
                        this.Collect(function[0:len(function) - 11], this.Other)
                        return func() string { if this.Other.IsEmpty() { return "" }; return func() IGDGameLayer { value := any(this.Other.Get(0)); if value == nil { var zero IGDGameLayer; return zero }; return value.(IGDGameLayer) }().GDGameLayer_().GdObject.GDObject_().Name }()
                    }
                    if strings.HasSuffix(function, ".Layer") {
                        var name string = function[0:len(function) - 6]; _ = name
                        if func() bool { _, ok := any(this.Arguments.Get(name)).(IGDGameLayer); return ok }() {
                            return (func() IGDGameLayer { value := any(this.Arguments.Get(name)); if value == nil { var zero IGDGameLayer; return zero }; return value.(IGDGameLayer) }()).GDGameLayer_().GdObject.GDObject_().GdLayerName
                        }
                        if this.Selected < this.Selection.Size() && (name == func() IGDGameLayer { value := any(this.Selection.Get(this.Selected)); if value == nil { var zero IGDGameLayer; return zero }; return value.(IGDGameLayer) }().GDGameLayer_().GdObject.GDObject_().Name) {
                            return func() IGDGameLayer { value := any(this.Selection.Get(this.Selected)); if value == nil { var zero IGDGameLayer; return zero }; return value.(IGDGameLayer) }().GDGameLayer_().GdObject.GDObject_().GdLayerName
                        }
                        this.Collect(name, this.Other)
                        return func() string { if this.Other.IsEmpty() { return "" }; return func() IGDGameLayer { value := any(this.Other.Get(0)); if value == nil { var zero IGDGameLayer; return zero }; return value.(IGDGameLayer) }().GDGameLayer_().GdObject.GDObject_().GdLayerName }()
                    }
                    return GDInstructionOperands_StringValue(this.Number(expression))
            }
        }
        if this.State.EventNumbers.ContainsKey(expression) {
            return GDInstructionOperands_StringValue(this.State.EventNumbers.Get(expression))
        }
        if this.Arguments.ContainsKey(expression) {
            return GDInstructionOperands_StringValue(this.Arguments.Get(expression))
        }
        var name string = GDInstructionOperands_Path(expression); _ = name
        var separator int = strings.Index(expression, string('.')); _ = separator
        if separator > 0 && !strings.HasPrefix(expression, "this.") && !strings.HasPrefix(expression, "globals.") && !strings.HasPrefix(expression, "gameGlobals.") {
            this.Collect(expression[0:separator], this.Other)
            if !this.Other.IsEmpty() {
                var data IGDObject = this.SourceLayer(this.Other).GDGameLayer_().GdObject; _ = data
                var property string = expression[separator + 1:]; _ = property
                var arrayStart int = strings.Index(property, string('[')); _ = arrayStart
                if arrayStart > 0 && strings.HasSuffix(property, "]") && this.Variables.Has(data, property[0:arrayStart]) {
                    return this.VariableText(data, property)
                }
                if this.Variables.Has(data, property) {
                    return this.VariableText(data, property)
                }
            }
        }
        var bracket int = strings.Index(name, string('[')); _ = bracket
        if bracket > 0 && strings.HasSuffix(name, "]") && this.Variables.Has(this.Owner(name), name[0:bracket]) {
            return this.VariableText(this.Owner(name), name)
        }
        var close_ int = Java_StringIndexOf(name, string("]."), bracket + 1); _ = close_
        if bracket > 0 && close_ > bracket {
            var index int = int(this.Number(name[bracket + 1:close_])); _ = index
            var field string = name[0:bracket + 1] + fmt.Sprint(index) + name[close_:]; _ = field
            if this.State.StructureStrings.ContainsKey(field) {
                return this.State.StructureStrings.Get(field)
            }
            var childPath string = this.StructurePath(field); _ = childPath
            var childOwner any = this.Scope(expression); _ = childOwner
            if this.Variables.Has(childOwner, childPath) {
                return this.VariableText(childOwner, childPath)
            }
        }
        var scope any = this.Scope(expression); _ = scope
        if this.Variables.Has(scope, name) {
            return this.VariableText(scope, name)
        }
        var field int = strings.Index(expression, string('.')); _ = field
        if field > 0 && Character_IsJavaIdentifierStart(rune(expression[0])) {
            return this.ObjectText(expression[0:field], expression[field + fmt.Sprint(1):])
        }
        return expression
}


// throws Exception
func (this *GDInstructionOperands) NumericVariable(scope any, path string) float64 {
        if scope == this.Scene && this.State.SliderNumbers.ContainsKey(path) {
            return this.State.SliderNumbers.Get(path)
        }
        if !this.Variables.Has(scope, path) {
            return 0.0
        }
        var value any = this.Variables.Get(scope, path); _ = value
        if Java_IsNumber(value) {
            return Java_NumberDoubleValue((func() any { value := any(value); if value == nil { var zero any; return zero }; return value.(any) }()))
        }
        if func() bool { _, ok := any(value).(bool); return ok }() {
            return float64(func() int { if Java_Equals(true, value) { return 1 }; return 0 }())
        }
        var literal string = strings.TrimSpace(fmt.Sprint(value)); _ = literal
        if (len(literal) == 0) {
            return 0.0
        }
        return Java_ParseDouble(literal)
}


// throws Exception
func (this *GDInstructionOperands) BehaviorValue(layer IGDGameLayer, function string, argument string) float64 {
        var method string = strings.ReplaceAll(function, string("::this.gdUtil."), string("::")); _ = method
        if strings.Contains(method, ".PlayingCard::") {
            return GDInstructionOperands_CardNumber(this.CardId(layer, "PlayingCard"), method[strings.LastIndex(method, string("::")) + 2:])
        }
        if strings.HasSuffix(method, "::AimingAngle") {
            return layer.GDGameLayer_().GdObject.Turret(method[strings.Index(method, string('.')) + 1:strings.Index(method, string("::"))]).Angle()
        }
        if strings.HasSuffix(method, ".PathPainter::IntersectionX") || strings.HasSuffix(method, ".PathPainter::IntersectionY") {
            if this.State.FieldPaths.ContainsKey(layer) {
                var path *GDFieldPath = Java_CollectionValue[*GDFieldPath](this.State.FieldPaths.Get(layer)); _ = path
                return func() float64 { if strings.HasSuffix(method, "IntersectionX") { return path.HitX }; return path.HitY }()
            }
            var field string = "__behavior.PathPainter.MarchingSquare" + method[strings.Index(method, string("::")) + 2:]; _ = field
            if this.Variables.Has(layer.GDGameLayer_().GdObject, field) {
                return this.NumericVariable(layer.GDGameLayer_().GdObject, field)
            }
        }
        panic(errors.New(fmt.Sprint("Unknown behavior expression " + function)))
}


// throws Exception
func (this *GDInstructionOperands) GroupCenter(group string, horizontal bool) float64 {
        var layers *ArrayList = NewArrayList(); _ = layers
        this.Collect(strings.TrimSpace(group), layers)
        var min_ float64 = float64(Double_POSITIVE_INFINITY); _ = min_
        var max_ float64 = float64(Double_NEGATIVE_INFINITY); _ = max_
        /* Otherwise - statement - ForEachStmt */
        return func() float64 { if min_ <= max_ { return (min_ + max_) * 0.5 }; return 0.0 }()
}


// throws Exception
func (this *GDInstructionOperands) BetweenPositions(coordinates string, distance bool) float64 {
        var third int = GDInstructionOperands_Operator(coordinates, ","); _ = third
        var second int = GDInstructionOperands_Operator(coordinates[0:third], ","); _ = second
        var first int = GDInstructionOperands_Operator(coordinates[0:second], ","); _ = first
        var x1 float64 = this.Number(coordinates[0:first]); _ = x1
        var y1 float64 = this.Number(coordinates[first + 1:second]); _ = y1
        var x2 float64 = this.Number(coordinates[second + 1:third]); _ = x2
        var y2 float64 = this.Number(coordinates[third + 1:]); _ = y2
        if distance {
            return math.Hypot(float64(x2 - x1), float64(y2 - y1))
        }
        return (float64(math.Atan2(float64(y2 - y1), float64(x2 - x1))) * 180 / math.Pi)
}


// throws Exception
func (this *GDInstructionOperands) Number(value string) float64 {
        var expression string = GDInstructionOperands_Term(value); _ = expression
        if (len(expression) == 0) {
            return 0.0
        }
        if (expression == "gameTickTimeDelayHelper.startTime") || (expression == "this.gameTickTimeDelayHelper.startTime") {
            return float64(this.Util.GlobalsGameTickTimeDelayHelper.StartTime)
        }
        if tryControl1, tryResult1 := func() (tryControl1 int, tryResult1 float64) {
            defer func() {
                if recovered := recover(); recovered != nil {
                    notLiteral := Java_ToError(recovered)
                    _ = notLiteral
                }
            }()
            tryControl1, tryResult1 = 1, Java_ParseDouble(expression); return
            return
        }(); tryControl1 == 1 {
            return tryResult1
        }
        var split int = GDInstructionOperands_Operator(expression, "+-"); _ = split
        if split < 0 {
            split = GDInstructionOperands_Operator(expression, "*/")
        }
        if split > 0 {
            var left float64 = this.Number(expression[0:split]); _ = left
            var right float64 = this.Number(expression[split + 1:]); _ = right
            switch rune(expression[split]) {
                case '+':
                    return left + right
                case '-':
                    return left - right
                case '*':
                    return left * right
                default:
                    return left / right
            }
        }
        if strings.HasPrefix(expression, "-") {
            return -this.Number(expression[1:])
        }
        var open int = strings.Index(expression, string('(')); _ = open
        if open >= 0 && strings.HasSuffix(expression, ")") {
            var function string = expression[0:open]; _ = function
            var arg string = expression[open + 1:len(expression) - 1]; _ = arg
            if strings.Contains(function, ".Swipe::") {
                return this.State.ObjectSwipe.Measure(function)
            }
            if strings.HasPrefix(function, "SwipeGesture::") {
                return this.State.Swipe.Value(function, this.State.SceneTime())
            }
            switch function {
                case "Gamepads::GamepadCount", "Gamepads::this.gdUtil.GamepadCount":
                    return float64(this.State.GamepadCount())
                case "SpriteMultitouchJoystick::StickAngle", "SpriteMultitouchJoystick::this.gdUtil.StickAngle", "SpriteMultitouchJoystick::StickForce", "SpriteMultitouchJoystick::this.gdUtil.StickForce":
                    {
                        var separator int = GDInstructionOperands_Operator(arg, ","); _ = separator
                        if separator < 0 {
                            return 0.0
                        }
                        return this.State.TouchStick(int(this.Number(arg[0:separator])), this.Text(arg[separator + 1:]), strings.HasSuffix(function, "StickAngle"))
                    }
                fallthrough
                case "Gamepads::StickAngle", "Gamepads::this.gdUtil.StickAngle", "Gamepads::StickForce", "Gamepads::this.gdUtil.StickForce":
                    {
                        var stickComma int = GDInstructionOperands_Operator(arg, ","); _ = stickComma
                        return this.State.Stick(int(this.Number(arg[0:stickComma])), this.Text(arg[stickComma + 1:]), strings.HasSuffix(function, "StickAngle")).(float64)
                    }
                fallthrough
                case "Gamepads::LastButtonID", "Gamepads::this.gdUtil.LastButtonID":
                    return float64(this.State.LastButtonId(int(this.Number(arg))))
                case "Gamepads::AxisValue", "Gamepads::this.gdUtil.AxisValue":
                    {
                        var lastComma int = GDInstructionOperands_Operator(arg, ","); _ = lastComma
                        var firstComma int = GDInstructionOperands_Operator(arg[0:lastComma], ","); _ = firstComma
                        return float64(this.State.AxisValue(int(this.Number(arg[0:firstComma])), this.Text(arg[firstComma + 1:lastComma]), this.Text(arg[lastComma + 1:])))
                    }
                fallthrough
                case "SettingsDialog::NumberValue", "SettingsDialog::this.gdUtil.NumberValue":
                    return this.State.Dialogs.Number(this.Text(arg))
                case "StrFind":
                    {
                        var separator int = GDInstructionOperands_Operator(arg, ","); _ = separator
                        if separator < 0 {
                            return float64(-1)
                        }
                        var searched string = this.Text(arg[0:separator]); _ = searched
                        return strings.Index(searched, string(this.Text(arg[separator + 1:])))
                    }
                fallthrough
                case "StrLength":
                    return float64(len(this.Text(arg)))
                case "DistanceBetweenPositions":
                    return this.BetweenPositions(arg, true)
                case "DeviceSensors::OrientationAlpha", "DeviceSensors::this.gdUtil.OrientationAlpha":
                    return this.State.OrientationAlpha()
                case "DeviceSensors::OrientationBeta", "DeviceSensors::this.gdUtil.OrientationBeta":
                    return this.State.OrientationBeta()
                case "DeviceSensors::OrientationGamma", "DeviceSensors::this.gdUtil.OrientationGamma":
                    return this.State.OrientationGamma()
                case "SaveState::TimeSinceLastSave", "SaveState::this.gdUtil.TimeSinceLastSave":
                    return this.State.Saves.Elapsed(true, this.State.SceneTime())
                case "SaveState::TimeSinceLastLoad", "SaveState::this.gdUtil.TimeSinceLastLoad":
                    return this.State.Saves.Elapsed(false, this.State.SceneTime())
                case "ToRad":
                    return (float64(this.Number(arg)) * math.Pi / 180)
                case "ToDeg":
                    return (float64(this.Number(arg)) * 180 / math.Pi)
                case "cos":
                    return math.Cos(float64(this.Number(arg)))
                case "sign":
                    return Java_Signum(this.Number(arg))
                case "sin":
                    return math.Sin(float64(this.Number(arg)))
                case "atan2":
                    var axes int = GDInstructionOperands_Operator(arg, ","); _ = axes
                    return math.Atan2(float64(this.Number(arg[0:axes])), float64(this.Number(arg[axes + 1:])))
                case "AngleBetweenPositions":
                    return this.BetweenPositions(arg, false)
                case "FindCenterOfObjects::CenterOfObjectsX", "FindCenterOfObjects::this.gdUtil.CenterOfObjectsX", "FindCenterOfObjects::CenterOfObjectsY", "FindCenterOfObjects::this.gdUtil.CenterOfObjectsY":
                    {
                        this.Collect(GDInstructionOperands_Path(arg), this.Other)
                        var horizontal bool = strings.HasSuffix(function, "X"); _ = horizontal
                        var min_ int = Integer_MAX_VALUE; _ = min_
                        var max_ int = Integer_MIN_VALUE; _ = max_
                        /* Otherwise - statement - ForEachStmt */
                        if max_ < min_ {
                            return float64((func() int { if horizontal { return this.State.CameraLeft("") + this.Util.SceneWindowWidth() / 2 }; return this.State.CameraTop("") + this.Util.SceneWindowHeight() / 2 }()))
                        }
                        return (float64(max_) + float64(min_)) / 2.0
                    }
                fallthrough
                case "DungeonGenerator::RoomID", "DungeonGenerator::this.gdUtil.RoomID", "DungeonGenerator::NeighborCount", "DungeonGenerator::this.gdUtil.NeighborCount":
                    this.Collect(GDInstructionOperands_Path(arg), this.Other)
                    return func() float64 { if this.Other.IsEmpty() { return 0.0 }; return this.NumericVariable(this.SourceLayer(this.Other).GDGameLayer_().GdObject, func() string { if strings.HasSuffix(function, "RoomID") { return "__DungeonGenerator.RoomID" }; return "__DungeonGenerator.Neighbors" }()) }()
                case "MinesweeperFunctions::NeighborCount", "MinesweeperFunctions::this.gdUtil.NeighborCount":
                    this.Collect(GDInstructionOperands_Path(arg), this.Other)
                    return func() float64 { if this.Other.IsEmpty() { return 0.0 }; return this.NumericVariable(this.SourceLayer(this.Other).GDGameLayer_().GdObject, GDInstructionOperands_GRID_NEIGHBORS) }()
                case "Count":
                    return float64(this.CountInstances(GDInstructionOperands_Path(arg), true))
                case "", "Variable", "VariableNumber":
                    if strings.Contains(arg, "][") || strings.Contains(arg, "].") || strings.Contains(arg, ".VariableString(") || strings.Contains(arg, "[\"") {
                        return this.NumericVariable(this.Scope(arg), this.StructurePath(arg))
                    }
                    return this.Number(arg)
                case "GlobalVariable":
                    return this.NumericVariable(this.Game, GDInstructionOperands_Path(arg))
                case "GetArgumentAsNumber":
                    {
                        var argument string = strings.TrimSpace(fmt.Sprint(this.Arguments.GetOrDefault(GDInstructionOperands_Unquote(arg), 0))); _ = argument
                        return func() float64 { if (len(argument) == 0) { return 0.0 }; return Java_ParseDouble(argument) }()
                    }
                fallthrough
                case "SceneWindowWidth", "CameraWidth":
                    return float64(this.Util.SceneWindowWidth())
                case "ScreenHeight", "SceneWindowHeight", "CameraHeight":
                    return float64(this.Util.SceneWindowHeight())
                case "MouseX", "CursorX":
                    var centerX float64 = float64(this.Util.SceneWindowWidth()) / 2.0; _ = centerX
                    var mouseLayerX string = this.CameraLayer(arg); _ = mouseLayerX
                    return float64(this.State.ProjectedOrigin(mouseLayerX, true)) + centerX + (float64(this.Util.MouseX()) - centerX) / this.State.CameraZoom(mouseLayerX)
                case "MouseY", "CursorY":
                    var centerY float64 = float64(this.Util.SceneWindowHeight()) / 2.0; _ = centerY
                    var mouseLayerY string = this.CameraLayer(arg); _ = mouseLayerY
                    return float64(this.State.ProjectedOrigin(mouseLayerY, false)) + centerY + (float64(this.Util.MouseY()) - centerY) / this.State.CameraZoom(mouseLayerY)
                case "min", "max":
                    var divider int = GDInstructionOperands_Operator(arg, ","); _ = divider
                    var lhs float64 = this.Number(arg[0:divider]); _ = lhs
                    var rhs float64 = this.Number(arg[divider + 1:]); _ = rhs
                    return func() float64 { if ("min" == function) { return min(lhs, rhs) }; return max(lhs, rhs) }()
                case "lerp":
                    var weight int = GDInstructionOperands_Operator(arg, ","); _ = weight
                    var boundary int = GDInstructionOperands_Operator(arg[0:weight], ","); _ = boundary
                    var from float64 = this.Number(arg[0:boundary]); _ = from
                    return from + (this.Number(arg[boundary + 1:weight]) - from) * this.Number(arg[weight + 1:])
                case "clamp":
                    var last int = GDInstructionOperands_Operator(arg, ","); _ = last
                    var first int = GDInstructionOperands_Operator(arg[0:last], ","); _ = first
                    return max(this.Number(arg[first + 1:last]), min(this.Number(arg[last + 1:]), this.Number(arg[0:first])))
                case "PinchGesture::CurrentCenterX", "PinchGesture::this.gdUtil.CurrentCenterX":
                    return this.State.PinchCenter(true, this.Text(arg))
                case "PinchGesture::CurrentCenterY", "PinchGesture::this.gdUtil.CurrentCenterY":
                    return this.State.PinchCenter(false, this.Text(arg))
                case "StartedTouchOrMouseCount", "StartedTouchCount":
                    return float64(this.State.StartedTouches())
                case "StartedTouchOrMouseId", "StartedTouchId":
                    return float64(this.State.StartedId(int(this.Number(arg))))
                case "TouchX", "TouchY":
                    var idExpression string = arg; _ = idExpression
                    var touchSeparator int = GDInstructionOperands_Operator(idExpression, ","); _ = touchSeparator
                    for touchSeparator >= 0 {
                        idExpression = idExpression[0:touchSeparator]
                        touchSeparator = GDInstructionOperands_Operator(idExpression, ",")
                    }
                    var touchId int = int(this.Number(idExpression)); _ = touchId
                    return float64(this.State.TouchCoordinate(touchId, ("TouchX" == function)))
                case "ToNumber":
                    if tryControl1, tryResult1 := func() (tryControl1 int, tryResult1 float64) {
                        defer func() {
                            if recovered := recover(); recovered != nil {
                                invalid := Java_ToError(recovered)
                                _ = invalid
                        tryControl1, tryResult1 = 1, 0.0; return
                            }
                        }()
                        tryControl1, tryResult1 = 1, Java_ParseDouble(this.Text(arg)); return
                        return
                    }(); tryControl1 == 1 {
                        return tryResult1
                    }
                fallthrough
                case "sqrt":
                    return math.Sqrt(float64(this.Number(arg)))
                case "mod":
                    var moduloComma int = GDInstructionOperands_Operator(arg, ","); _ = moduloComma
                    var divisor float64 = this.Number(arg[moduloComma + 1:]); _ = divisor
                    return func() float64 { if divisor == 0.0 { return 0.0 }; return float64(math.Mod(float64(this.Number(arg[0:moduloComma])), float64(divisor))) }()
                case "pow":
                    var powerComma int = GDInstructionOperands_Operator(arg, ","); _ = powerComma
                    return math.Pow(float64(this.Number(arg[0:powerComma])), float64(this.Number(arg[powerComma + 1:])))
                case "floor":
                    return math.Floor(float64(this.Number(arg)))
                case "ReadPixels::this.gdUtil.ReadPixelRed", "ReadPixels::this.gdUtil.ReadPixelGreen", "ReadPixels::this.gdUtil.ReadPixelBlue", "ReadPixels::this.gdUtil.ReadPixelAlpha", "ReadPixels::ReadPixelRed", "ReadPixels::ReadPixelGreen", "ReadPixels::ReadPixelBlue", "ReadPixels::ReadPixelAlpha":
                    var pixelComma int = GDInstructionOperands_Operator(arg, ","); _ = pixelComma
                    var px int = int(this.Number(arg[0:pixelComma])); _ = px
                    var py int = int(this.Number(arg[pixelComma + 1:])); _ = py
                    return float64(this.State.Channel(function, px, py).(int))
                case "roundTo":
                    var roundSeparator int = GDInstructionOperands_Operator(arg, ","); _ = roundSeparator
                    var precision float64 = math.Pow(float64(10), float64(this.Number(arg[roundSeparator + 1:]))); _ = precision
                    return math.Floor(float64(this.Number(arg[0:roundSeparator]) * precision + 0.5)) / precision
                case "round":
                    return math.Floor(float64(this.Number(arg) + 0.5))
                case "ceil":
                    return math.Ceil(float64(this.Number(arg)))
                case "ValuesOfMultipleObjects::AbsoluteCenterOfObjectsX", "ValuesOfMultipleObjects::AbsoluteCenterOfObjectsY", "ValuesOfMultipleObjects::this.gdUtil.AbsoluteCenterOfObjectsX", "ValuesOfMultipleObjects::this.gdUtil.AbsoluteCenterOfObjectsY":
                    return this.GroupCenter(arg, strings.HasSuffix(function, "X"))
                case "PlayingCard::Value", "PlayingCard::this.gdUtil.Value", "PlayingCard::SuiteId", "PlayingCard::this.gdUtil.SuiteId":
                    return GDInstructionOperands_CardNumber(this.Number(arg), strings.ReplaceAll(function[strings.LastIndex(function, string("::")) + 2:], string("this.gdUtil."), string("")))
                case "PlayingCard::Count", "PlayingCard::this.gdUtil.Count":
                    return float64(GDInstructionOperands_RANKS_PER_SUIT * GDInstructionOperands_SUITS)
                case "RectangleMovement::DistanceToClosestEdge", "RectangleMovement::this.gdUtil.DistanceToClosestEdge":
                    {
                        var edgeSeparator int = GDInstructionOperands_Operator(arg, ","); _ = edgeSeparator
                        if edgeSeparator < 0 {
                            return 0.0
                        }
                        this.RectangleObjects(strings.TrimSpace(arg[0:edgeSeparator]))
                        if this.Other.IsEmpty() {
                            return 0.0
                        }
                        var center IGDGameLayer = this.SourceLayer(this.Other); _ = center
                        this.RectangleObjects(strings.TrimSpace(arg[edgeSeparator + 1:]))
                        if this.Other.IsEmpty() {
                            return 0.0
                        }
                        return GDInstructionOperands_DistanceToClosestEdge(center, this.SourceLayer(this.Other))
                    }
                fallthrough
                case "PlayingCard::MaxValue", "PlayingCard::this.gdUtil.MaxValue":
                    return float64(GDInstructionOperands_RANKS_PER_SUIT - 1)
                case "CurvedMovement::PathEndX", "CurvedMovement::PathEndY", "CurvedMovement::this.gdUtil.PathEndX", "CurvedMovement::this.gdUtil.PathEndY":
                    return this.State.Curves.Endpoint(this.Text(arg), strings.HasSuffix(function, "X"))
                case "XFromAngleAndDistance", "YFromAngleAndDistance":
                    {
                        var splitAt int = GDInstructionOperands_Operator(arg, ","); _ = splitAt
                        if splitAt < 0 {
                            panic(errors.New(fmt.Sprint("Expected angle and distance")))
                        }
                        var radians float64 = (float64(this.Number(arg[0:splitAt])) * math.Pi / 180); _ = radians
                        var distance float64 = this.Number(arg[splitAt + 1:]); _ = distance
                        return distance * (func() float64 { if strings.HasPrefix(function, "X") { return math.Cos(float64(radians)) }; return math.Sin(float64(radians)) }())
                    }
                fallthrough
                case "Choose::RandomNumber", "Choose::this.gdUtil.RandomNumber":
                    return GDInstructionOperands_ParseChoice(this.Choose(arg))
                case "RandomWithStep":
                    var stepSeparator int = GDInstructionOperands_Operator(arg, ","); _ = stepSeparator
                    var limitSeparator int = GDInstructionOperands_Operator(arg[0:stepSeparator], ","); _ = limitSeparator
                    return float64(this.Util.RandomWithStep(int(this.Number(arg[0:limitSeparator])), int(this.Number(arg[limitSeparator + 1:stepSeparator])), int(this.Number(arg[stepSeparator + 1:]))).(int))
                case "Noise::Seed", "Noise::this.gdUtil.Seed":
                    return float64(this.State.Noise.Seed())
                case "Noise::Simplex2", "Noise::this.gdUtil.Simplex2":
                    {
                        var noiseSeparator int = GDInstructionOperands_Operator(arg, ","); _ = noiseSeparator
                        return this.State.Noise2d("", this.Number(arg[0:noiseSeparator]), this.Number(arg[noiseSeparator + 1:]))
                    }
                fallthrough
                case "Noise::Noise2d", "Noise::this.gdUtil.Noise2d":
                    {
                        var noiseSecondComma int = GDInstructionOperands_Operator(arg, ","); _ = noiseSecondComma
                        var noiseFirstComma int = GDInstructionOperands_Operator(arg[0:noiseSecondComma], ","); _ = noiseFirstComma
                        var generator string = this.Text(arg[0:noiseFirstComma]); _ = generator
                        return this.State.Noise2d(generator, this.Number(arg[noiseFirstComma + 1:noiseSecondComma]), this.Number(arg[noiseSecondComma + 1:]))
                    }
                fallthrough
                case "ExtendedMath::Map", "ExtendedMath::this.gdUtil.Map":
                    {
                        var numbers []float64 = make([]float64, 5); _ = numbers
                        var end int = len(arg); _ = end
                        for index := int(4); index >= 0; index-- {
                            var start int = GDInstructionOperands_Operator(arg[0:end], ","); _ = start
                            numbers[index] = this.Number(arg[start + 1:end])
                            end = start
                        }
                        if numbers[2] == numbers[1] {
                            return numbers[3]
                        }
                        return numbers[3] + (numbers[0] - numbers[1]) * (numbers[4] - numbers[3]) / (numbers[2] - numbers[1])
                    }
                fallthrough
                case "RandomFloat":
                    return float64(this.Util.RandomFloat(this.Number(arg)))
                case "RandomFloatInRange":
                    var floatComma int = GDInstructionOperands_Operator(arg, ","); _ = floatComma
                    return float64(this.Util.RandomFloatInRange(this.Number(arg[0:floatComma]), this.Number(arg[floatComma + 1:])))
                case "RandomInRange":
                    var comma int = GDInstructionOperands_Operator(arg, ","); _ = comma
                    return float64(this.Util.RandomInRange(int(this.Number(arg[0:comma])), int(this.Number(arg[comma + 1:]))))
                case "Random":
                    return float64(this.Util.Random(int(this.Number(arg))).(int))
                case "DialogueTree::OptionsCount", "DialogueTree::this.gdUtil.OptionsCount":
                    return float64(this.State.Dialogue.OptionCount())
                case "AngleDifference":
                    var angleSeparator int = GDInstructionOperands_Operator(arg, ","); _ = angleSeparator
                    return math.Remainder(float64(this.Number(arg[0:angleSeparator]) - this.Number(arg[angleSeparator + 1:])), float64(360.0))
                case "exp":
                    return math.Exp(float64(this.Number(arg)))
                case "abs":
                    return max(this.Number(arg), -(this.Number(arg)))
                case "MousePointerLock::MovementX", "MousePointerLock::this.gdUtil.MovementX", "MousePointerLock::MovementY", "MousePointerLock::this.gdUtil.MovementY":
                    this.State.RelativePointer.Hover(this.Util.MouseX(), this.Util.MouseY())
                    return func() float64 { if strings.HasSuffix(function, "MovementX") { return this.State.RelativePointer.Dx }; return this.State.RelativePointer.Dy }()
                case "MousePointerLock::TouchSpeedFactor", "MousePointerLock::this.gdUtil.TouchSpeedFactor":
                    return this.State.RelativePointer.TouchSpeed
                case "MousePointerLock::TouchX", "MousePointerLock::this.gdUtil.TouchX", "MousePointerLock::TouchY", "MousePointerLock::this.gdUtil.TouchY":
                    return float64(this.State.TouchCoordinate(int(this.Number(arg)), strings.HasSuffix(function, "TouchX")))
                case "WithThreeJS::this.gdUtil.CameraAngle":
                    var axis string = this.Text(arg); _ = axis
                    if ("X" == axis) {
                        return -math.Remainder(float64(this.State.CameraPitch), float64(360))
                    }
                    if ("Y" == axis) {
                        return math.Remainder(float64(this.State.CameraYaw), float64(360))
                    }
                    panic(errors.New(fmt.Sprint("Camera axis " + axis)))
                case "TimerElapsedTime":
                    return this.State.TimerSeconds(this.Text(arg))
                case "Raycaster3D::IntersectionX", "Raycaster3D::this.gdUtil.IntersectionX":
                    return this.State.IntersectionX
                case "Raycaster3D::IntersectionY", "Raycaster3D::this.gdUtil.IntersectionY":
                    return this.State.IntersectionY
                case "ColorConversion::Hue", "ColorConversion::this.gdUtil.Hue":
                    return NewHsl(GDInstruction_TintColor(this.Text(arg))).Hue * 360.0
                case "ColorConversion::Saturation", "ColorConversion::this.gdUtil.Saturation":
                    return NewHsl(GDInstruction_TintColor(this.Text(arg))).Saturation * 100.0
                case "ColorConversion::Lightness", "ColorConversion::this.gdUtil.Lightness":
                    return NewHsl(GDInstruction_TintColor(this.Text(arg))).Lightness * 100.0
                case "LinkTools::CostSum", "LinkTools::this.gdUtil.CostSum":
                    this.Collect(strings.TrimSpace(arg), this.Other)
                    if this.Other.IsEmpty() {
                        return 0.0
                    }
                    return this.NumericVariable(this.SourceLayer(this.Other).GDGameLayer_().GdObject, GDLinkedGrid_DISTANCE)
                case "FPS::FPS", "FPS::PreciseFPS":
                    return this.State.FrameRate()
                case "TimeDelta":
                    return this.Util.TimeDelta()
                case "SoundChannelVolume", "MusicChannelVolume":
                    {
                        var volumeChannel *Channel = Java_CollectionValue[*Channel]((func() any { if ("SoundChannelVolume" == function) { return this.Game.GDGlobals_().SoundChannels }; return this.Game.GDGlobals_().MusicChannels }()).Get(int(this.Number(arg)))); _ = volumeChannel
                        return func() float64 { if volumeChannel == nil { return 0.0 }; return float64(volumeChannel.Volume) + volumeChannel.VolumeFraction }()
                    }
                fallthrough
                case "MusicChannelPlayingOffset":
                    var music *Channel = Java_CollectionValue[*Channel](this.Game.GDGlobals_().MusicChannels.Get(int(this.Number(arg)))); _ = music
                    return func() float64 { if music == nil { return 0.0 }; return float64(music.Player.GetMediaTime()) / 1000000.0 }()
                case "TimeFromStart":
                    return float64(this.State.SceneTime()) * 0.001
                case "TimeScale":
                    return this.State.TimeScale
                case "LayerTimeScale":
                    return this.State.LayerTimeScale.GetOrDefault(this.Text(arg), 1.0)
                case "Time":
                    return float64(this.Util.Time(this.Text(arg)))
                case "CameraZoom":
                    return this.State.CameraZoom(this.CameraLayer(arg))
                case "CameraX", "CameraCenterX":
                    return float64(this.State.CameraLeft(this.CameraLayer(arg))) + float64(this.Util.SceneWindowWidth()) / 2.0
                case "CameraY", "CameraCenterY":
                    return float64(this.State.CameraTop(this.CameraLayer(arg))) + float64(this.Util.SceneWindowHeight()) / 2.0
                case "CameraRotation", "VueRotation", "CameraAngle":
                    return this.State.CameraAngles.GetOrDefault(this.CameraLayer(arg), 0.0)
                case "CameraBorderLeft":
                    return float64(this.State.CameraLeft(this.CameraLayer(arg)))
                case "CameraBorderTop":
                    return float64(this.State.CameraTop(this.CameraLayer(arg)))
                case "CameraBorderRight":
                    return float64(this.State.CameraLeft(this.CameraLayer(arg)) + this.Util.SceneWindowWidth())
                case "CameraBorderBottom":
                    return float64(this.State.CameraTop(this.CameraLayer(arg)) + this.Util.SceneWindowHeight())
                case "ArrayTools::IndexOf", "ArrayTools::this.gdUtil.IndexOf":
                    var splitAt int = GDInstructionOperands_Operator(arg, ","); _ = splitAt
                    if splitAt < 0 {
                        return float64(-1)
                    }
                    var sourceName string = GDInstructionOperands_Path(strings.TrimSpace(arg[0:splitAt])); _ = sourceName
                    var items any = this.Variables.Get(this.Scope(sourceName), sourceName); _ = items
                    if !(reflect.TypeOf(items).Kind() == reflect.Slice) {
                        return float64(-1)
                    }
                    var sought float64 = this.Number(arg[splitAt + 1:]); _ = sought
                    for at := int(0); at < Array_GetLength(items); at++ {
                        var item any = Array_Get(items, at); _ = item
                        if Java_IsNumber(item) && Java_NumberDoubleValue((func() any { value := any(item); if value == nil { var zero any; return zero }; return value.(any) }())) == sought {
                            return float64(at)
                        }
                    }
                    return float64(-1)
                case "Inventory::Count", "Inventories::ItemCount", "Inventories::this.gdUtil.ItemCount", "Inventories::ItemCapacity", "Inventories::this.gdUtil.ItemCapacity":
                    var separator int = GDInstructionOperands_Operator(arg, ","); _ = separator
                    if separator < 0 {
                        return 0.0
                    }
                    var inventoryName string = this.Text(arg[0:separator]); _ = inventoryName
                    var itemName string = this.Text(arg[separator + 1:]); _ = itemName
                    if (len(itemName) == 0) {
                        return 0.0
                    }
                    return this.NumericVariable(this.Scene, "Inventories." + inventoryName + "." + itemName + fmt.Sprint((func() string { if strings.HasSuffix(function, "ItemCapacity") { return ".Capacity" }; return ".Count" }())))
                case "SceneInstancesCount":
                    return float64(this.CountInstances(GDInstructionOperands_Path(arg), false))
                case "PickedInstancesCount":
                    return float64(this.CountInstances(GDInstructionOperands_Path(arg), true))
                case "VariableChildCount":
                    return float64(this.Variables.Count(this.Scope(arg), func() string { if strings.Contains(arg, "][") { return this.StructurePath(arg) }; return GDInstructionOperands_Path(arg) }()))
                case "GlobalVariableChildCount":
                    return float64(this.Variables.Count(this.Game, GDInstructionOperands_Path(arg)))
                default:
                    var dot int = strings.Index(function, string('.')); _ = dot
                    if dot > 0 {
                        var name string = function[0:dot]; _ = name
                        var method string = function[dot + 1:]; _ = method
                        var layer IGDGameLayer; _ = layer
                        if this.Selected < this.Selection.Size() && (name == func() IGDGameLayer { value := any(this.Selection.Get(this.Selected)); if value == nil { var zero IGDGameLayer; return zero }; return value.(IGDGameLayer) }().GDGameLayer_().GdObject.GDObject_().Name) {
                            layer = func() IGDGameLayer { value := any(this.Selection.Get(this.Selected)); if value == nil { var zero IGDGameLayer; return zero }; return value.(IGDGameLayer) }()
                        } else {
                            this.Collect(name, this.Other)
                            if this.Other.IsEmpty() {
                                return 0.0
                            }
                            layer = this.SourceLayer(this.Other)
                        }
                        var behaviorSeparator int = strings.Index(method, string("::")); _ = behaviorSeparator
                        if layer.GDGameLayer_().DialogueBox != GDDialogueBox_EMPTY {
                            if (method == "LineCount") {
                                return float64(layer.GDGameLayer_().DialogueBox.LineCount())
                            }
                            if (method == "CurrentLineIndex") {
                                return float64(layer.GDGameLayer_().DialogueBox.LineIndex())
                            }
                        }
                        if layer.GDGameLayer_().WeaponHud != GDWeaponHud_EMPTY && (method == "ActiveSlot") {
                            return float64(layer.GDGameLayer_().WeaponHud.Selected())
                        }
                        if strings.HasPrefix(method, "FireBullet::") {
                            var stat string = GDInstructionOperands_Term(method[len("FireBullet::"):]); _ = stat
                            if (stat == "ReloadTimeLeft") {
                                return max(0.0, this.NumericVariable(layer.GDGameLayer_().GdObject, "__behavior.FireBullet.ReloadDuration") - this.State.ReadObjectTimer(layer, "__FireBullet.ReloadingTimer"))
                            }
                            if (stat == "ShotsPerReload") || (stat == "ShotsBeforeNextReload") || (stat == "AmmoQuantity") || (stat == "ReloadDuration") {
                                return this.NumericVariable(layer.GDGameLayer_().GdObject, "__behavior.FireBullet." + stat)
                            }
                        }
                        if layer.GDGameLayer_().UpgradePicker != GDUpgradePicker_EMPTY {
                            if (method == "RerollCount") || (method == "this.gdUtil.RerollCount") {
                                return float64(layer.GDGameLayer_().UpgradePicker.Rerolls)
                            }
                            if (method == "CardCount") || (method == "this.gdUtil.CardCount") {
                                return float64(layer.GDGameLayer_().UpgradePicker.Count())
                            }
                        }
                        if strings.HasPrefix(method, "PlayingCard::") {
                            return this.BehaviorValue(layer, function, arg)
                        }
                        if behaviorSeparator > 0 && strings.HasSuffix(method, "Id") && (len(arg) == 0) {
                            var behavior string = method[0:behaviorSeparator + 2]; _ = behavior
                            var property string = GDInstructionOperands_Term(method[behaviorSeparator + 2:]); _ = property
                            return this.NumericVariable(layer.GDGameLayer_().GdObject, behavior + property)
                        }
                        if (method == "TweenBehavior::Progress") || (method == "TweenBehavior::this.gdUtil.Progress") {
                            return this.State.Tweens.Progress(layer, this.Text(arg), this.State.SceneTime())
                        }
                        if ("JoystickAngle" == method) || ("JoystickForce" == method) || ("StickAngle" == method) {
                            return this.State.Joystick(layer, !("JoystickForce" == method))
                        }
                        if ("StickForce" == method) && func() bool { _, ok := any(layer.GDGameLayer_().GdObject).(SoftJoystickInterface); return ok }() {
                            return this.State.Joystick(layer, false)
                        }
                        if (method == "PlatformerObject::MaxSpeed") || (method == "PlatformerObject::this.gdUtil.MaxSpeed") {
                            return this.State.Platforms.MaximumSpeed(layer)
                        }
                        if strings.HasPrefix(method, "PlatformerObject::") {
                            var setting string = strings.ReplaceAll(method[behaviorSeparator + 2:], string("this.gdUtil."), string("")); _ = setting
                            switch setting {
                                case "Gravity":
                                    return this.State.Platforms.Gravity(layer).(float64)
                                case "MaxFallingSpeed":
                                    return this.State.Platforms.MaxFall(layer).(float64)
                                case "JumpSustainTime":
                                    return this.State.Platforms.Sustain(layer).(float64)
                                case "JumpSpeed":
                                    return this.State.Platforms.JumpSpeed(layer).(float64)
                            }
                        }
                        if strings.HasPrefix(method, "PlatformerEvaluator::") {
                            var measurement string = strings.ReplaceAll(method[behaviorSeparator + 2:], string("this.gdUtil."), string("")); _ = measurement
                            var jumpSeparator int = GDInstructionOperands_Operator(arg, ","); _ = jumpSeparator
                            if (measurement == "JumpPeakY") || (measurement == "JumpPeakTime") {
                                return this.State.Platforms.EvaluateJump(layer, measurement, 0, this.Number(arg))
                            }
                            if jumpSeparator >= 0 && ((measurement == "JumpY") || (measurement == "JumpUpTime") || (measurement == "JumpDownTime")) {
                                return this.State.Platforms.EvaluateJump(layer, measurement, this.Number(arg[0:jumpSeparator]), this.Number(arg[jumpSeparator + 1:]))
                            }
                        }
                        if strings.HasSuffix(method, "::CurrentSpeed") || strings.HasSuffix(method, "::this.gdUtil.CurrentSpeed") {
                            return this.State.Platforms.HorizontalSpeed(layer)
                        }
                        if strings.HasPrefix(method, "Physics2::") || strings.HasPrefix(method, "Physics2Behavior::") {
                            var property string = strings.ReplaceAll(method[strings.Index(method, string("::")) + 2:], string("this.gdUtil."), string("")); _ = property
                            if (property == "TimeScale") {
                                return this.State.Physics().TimeScale().(float64)
                            }
                            if strings.Contains(property, "Joint") && !(property == "JointReactionForce") {
                                return this.State.Physics().JointValue(property, int(this.Number(arg)))
                            }
                            if (property == "Mass") {
                                return this.State.Physics().Mass(layer)
                            }
                            if (property == "MassCenterX") {
                                return this.State.Physics().MassCenter(layer, true)
                            }
                            if (property == "MassCenterY") {
                                return this.State.Physics().MassCenter(layer, false)
                            }
                            if (property == "LinearVelocityAngle") {
                                if !this.State.Physics().Ready() {
                                    return 0.0
                                }
                                return (float64(math.Atan2(float64(this.State.Physics().Velocity(layer, false).(float64)), float64(this.State.Physics().Velocity(layer, true).(float64)))) * 180 / math.Pi)
                            }
                            if (property == "LinearVelocity") || (property == "LinearVelocityLength") {
                                if !this.State.Physics().Ready() {
                                    return 0.0
                                }
                                return math.Hypot(float64(this.State.Physics().Velocity(layer, true).(float64)), float64(this.State.Physics().Velocity(layer, false).(float64)))
                            }
                            if (property == "LinearVelocityX") || (property == "LinearVelocityY") {
                                if this.State.Physics().Ready() {
                                    return this.State.Physics().Velocity(layer, strings.HasSuffix(property, "X")).(float64)
                                }
                            }
                        }
                        if strings.HasSuffix(method, "::JointReactionForce") || strings.HasSuffix(method, "::this.gdUtil.JointReactionForce") {
                            return this.State.Physics().ReactionForce(int(this.Number(arg)))
                        }
                        if strings.HasPrefix(method, "RectangleMovement::") {
                            return layer.GDGameLayer_().RectanglePath.Value(strings.ReplaceAll(method[strings.LastIndex(method, string(':')) + 1:], string("this.gdUtil."), string("")))
                        }
                        if strings.HasPrefix(method, "SpeedPathMovement::") && strings.HasSuffix(method, "MovementAngle") {
                            return this.State.Curves.Angle(layer)
                        }
                        if strings.HasPrefix(method, "SpeedPathMovement::") && strings.HasSuffix(method, "Speed") {
                            return this.State.Curves.Speed(layer)
                        }
                        if ("TopDownMovement::Angle" == method) || ("TopDownMovement::this.gdUtil.Angle" == method) {
                            return this.State.TopDown.Angle(layer)
                        }
                        if (method == "Territory::Completion") || (method == "Territory::this.gdUtil.Completion") {
                            return float64(layer.GDGameLayer_().Field.Completion())
                        }
                        if strings.HasPrefix(method, "MarchingSquaresBehavior::") {
                            var fieldMethod string = GDInstructionOperands_Term(method[strings.Index(method, string("::")) + 2:]); _ = fieldMethod
                            if ("CellWidth" == fieldMethod) {
                                return layer.GDGameLayer_().Field.CellWidth()
                            }
                            if ("CellHeight" == fieldMethod) {
                                return layer.GDGameLayer_().Field.CellHeight()
                            }
                            if ("ContourThreshold" == fieldMethod) {
                                return layer.GDGameLayer_().Field.Threshold()
                            }
                            if ("DimensionX" == fieldMethod) {
                                return float64(layer.GDGameLayer_().Field.Columns())
                            }
                            if ("DimensionY" == fieldMethod) {
                                return float64(layer.GDGameLayer_().Field.Rows())
                            }
                            if ("AreaLeft" == fieldMethod) || ("AreaTop" == fieldMethod) {
                                return 0.0
                            }
                            if ("AreaRight" == fieldMethod) {
                                return float64(layer.GDGameLayer_().Field.Width())
                            }
                            if ("AreaBottom" == fieldMethod) {
                                return float64(layer.GDGameLayer_().Field.Height())
                            }
                            if ("NormalX" == fieldMethod) || ("NormalY" == fieldMethod) || ("NormalZ" == fieldMethod) {
                                var normalSeparator int = GDInstructionOperands_Operator(arg, ","); _ = normalSeparator
                                return layer.GDGameLayer_().Field.Normal(this.Number(arg[0:normalSeparator]), this.Number(arg[normalSeparator + 1:]), rune(fieldMethod[6]) - 'X')
                            }
                            if ("FieldValue" == fieldMethod) {
                                var pointComma int = GDInstructionOperands_Operator(arg, ","); _ = pointComma
                                return layer.GDGameLayer_().Field.ValueAt(this.Number(arg[0:pointComma]), this.Number(arg[pointComma + 1:]))
                            }
                        }
                        if strings.Contains(method, "::") && !strings.HasPrefix(method, "DraggableSliderControl::") && !strings.HasPrefix(method, "Physics2::this.gdUtil.LinearVelocity") {
                            return this.BehaviorValue(layer, function, arg)
                        }
                        if (method == "Charges") || (method == "this.gdUtil.Charges") {
                            return float64(layer.GDGameLayer_().Abilities.Charges(this.Text(arg)))
                        }
                        if (method == "ForceLength") {
                            return this.State.EventForces.Speed(layer)
                        }
                        if (method == "ForceX") || (method == "ForceY") {
                            return this.State.EventForces.Component(layer, (method == "ForceX"), this.State.FrameIndex())
                        }
                        if (method == "ForceAngle") {
                            return this.State.EventForces.Angle(layer)
                        }
                        if (method == "ObjectTimerElapsedTime") {
                            return this.State.ReadObjectTimer(layer, this.Text(arg))
                        }
                        if (method == "AngleToObject") {
                            this.Collect(strings.TrimSpace(arg), this.Other)
                            if this.Other.IsEmpty() {
                                return 0.0
                            }
                            var center IGDObject = this.SourceLayer(this.Other).GDGameLayer_().GdObject; _ = center
                            return (float64(math.Atan2(float64(center.CenterY() - layer.GDGameLayer_().GdObject.CenterY()), float64(center.CenterX() - layer.GDGameLayer_().GdObject.CenterX()))) * 180 / math.Pi)
                        }
                        if (method == "AngleToPosition") {
                            var angleSeparatorForPoint int = GDInstructionOperands_Operator(arg, ","); _ = angleSeparatorForPoint
                            return (float64(math.Atan2(float64(this.Number(arg[angleSeparatorForPoint + 1:]) - float64(layer.GDGameLayer_().GdObject.CenterY())), float64(this.Number(arg[0:angleSeparatorForPoint]) - float64(layer.GDGameLayer_().GdObject.CenterX())))) * 180 / math.Pi)
                        }
                        if (method == "VariableChildCount") {
                            return float64(this.Variables.Count(layer.GDGameLayer_().GdObject, GDInstructionOperands_Path(arg)))
                        }
                        if (method == "Sprite") {
                            return float64(layer.GetIndexedAnimationInterface().GetFrame())
                        }
                        if (method == "XOffset") {
                            return layer.GDGameLayer_().TextureOffsetX
                        }
                        if (method == "YOffset") {
                            return layer.GDGameLayer_().TextureOffsetY
                        }
                        if (method == "ClaimedReward") {
                            return this.NumericVariable(layer.GDGameLayer_().GdObject, "ClaimedAmount")
                        }
                        if (method == "ActiveSlot") {
                            return this.NumericVariable(layer.GDGameLayer_().GdObject, "ActiveSlotNum")
                        }
                        if (method == "Variable") {
                            return this.NumericVariable(layer.GDGameLayer_().GdObject, arg)
                        }
                        if ("Physics2::this.gdUtil.LinearVelocityX" == method) {
                            return float64(layer.IsMovingX())
                        }
                        if ("Physics2::this.gdUtil.LinearVelocityY" == method) {
                            return float64(layer.IsMovingY())
                        }
                        if ("DistanceToPosition" == method) {
                            var distanceComma int = GDInstructionOperands_Operator(arg, ","); _ = distanceComma
                            return math.Hypot(float64(this.Number(arg[0:distanceComma]) - float64(layer.GDGameLayer_().GdObject.CenterX())), float64(this.Number(arg[distanceComma + 1:]) - float64(layer.GDGameLayer_().GdObject.CenterY())))
                        }
                        if ("Distance" == method) {
                            this.Collect(arg, this.Other)
                            if this.Other.IsEmpty() {
                                return 0.0
                            }
                            var target IGDObject = func() IGDGameLayer { value := any(this.Other.Get(0)); if value == nil { var zero IGDGameLayer; return zero }; return value.(IGDGameLayer) }().GDGameLayer_().GdObject; _ = target
                            return math.Hypot(float64(target.CenterX() - layer.GDGameLayer_().GdObject.CenterX()), float64(target.CenterY() - layer.GDGameLayer_().GdObject.CenterY()))
                        }
                        if ("ChosenLevel" == method) {
                            return float64(layer.GDGameLayer_().Selector.Chosen)
                        }
                        if ("ItemLevel" == method) {
                            return float64(layer.GDGameLayer_().Shop.Level(this.Text(arg)))
                        }
                        if ("Money" == method) {
                            return float64(layer.GDGameLayer_().Shop.Money(this.Text(arg)).(int))
                        }
                        if ("Scale::Value" == method) || ("Scale::this.gdUtil.Value" == method) {
                            return float64(layer.GDGameLayer_().GdObject.GDObject_().ScaleX)
                        }
                        if ("Value" == method) || ("this.gdUtil.Value" == method) {
                            return this.State.PanelControls.Get(layer)
                        }
                        if ("DraggableSliderControl::this.gdUtil.Value" == method) || ("DraggableSliderControl::Value" == method) {
                            return this.State.SliderValues.GetOrDefault(layer, 0.0)
                        }
                        if (("PointX" == method) || ("PointY" == method)) && this.State.HasPhysics() && this.State.Physics().HasAnchor(layer, GDInstructionOperands_Path(GDInstructionOperands_Unquote(arg))) {
                            return this.State.Physics().AnchorValue(layer, GDInstructionOperands_Path(GDInstructionOperands_Unquote(arg)), ("PointX" == method))
                        }
                        if ("PointX" == method) || ("PointY" == method) {
                            var horizontal bool = ("PointX" == method); _ = horizontal
                            var point string = GDInstructionOperands_Path(GDInstructionOperands_Unquote(arg)); _ = point
                            if this.State.HasOffsetOrigin(layer.GDGameLayer_().GdObject, point) && !this.State.Platforms.UsesLayerBounds(layer) {
                                return float64(this.State.SpriteWorldPoint(layer.GDGameLayer_().GdObject, point, horizontal))
                            }
                            var coordinate int = this.State.PointOffset(layer, point, func() int { if horizontal { return 0 }; return 1 }(), func() int { if horizontal { return this.PointOffsetX }; return this.PointOffsetY }()); _ = coordinate
                            var scale float32 = func() float32 { if horizontal { return layer.GDGameLayer_().GdObject.GDObject_().ScaleX }; return layer.GDGameLayer_().GdObject.GDObject_().ScaleY }(); _ = scale
                            var offset int = int(math.Floor(float64(max(scale, -(scale)) * float32(coordinate)) + 0.5)); _ = offset
                            var dimension int = func() int { if horizontal { return layer.GDGameLayer_().GdObject.GDObject_().Width }; return layer.GDGameLayer_().GdObject.GDObject_().Height }(); _ = dimension
                            return float64((func() int { if horizontal { return layer.GetXP() }; return layer.GetYP() }()) + (func() int { if scale < 0.0 { return dimension - offset }; return offset }()))
                        }
                        return this.ExpressionProperty(layer.GDGameLayer_().GdObject, method)
                    }
            }
            panic(errors.New(fmt.Sprint("Unsupported numeric expression " + expression)))
        }
        if this.Arguments.ContainsKey(expression) {
            return Java_ParseDouble(fmt.Sprint(this.Arguments.Get(expression)))
        }
        if this.State.EventNumbers.ContainsKey(expression) {
            return this.State.EventNumbers.Get(expression)
        }
        var arrayStart int = strings.Index(expression, string('[')); _ = arrayStart
        var arrayEnd int = Java_StringIndexOf(expression, string("]."), arrayStart + 1); _ = arrayEnd
        if arrayStart > 0 && arrayEnd > arrayStart && !this.State.StructureStrings.IsEmpty() {
            var arrayName string = GDInstructionOperands_Path(expression[0:arrayStart]); _ = arrayName
            var item int = int(this.Number(expression[arrayStart + 1:arrayEnd])); _ = item
            var key string = arrayName + string(rune('[')) + fmt.Sprint(item) + expression[arrayEnd:]; _ = key
            if this.State.StructureStrings.ContainsKey(key) {
                var valueText string = Java_CollectionValue[string](this.State.StructureStrings.Get(key)); _ = valueText
                return func() float64 { if (len(valueText) == 0) { return 0 }; return Java_ParseDouble(valueText) }()
            }
        }
        var dot int = strings.Index(expression, string('.')); _ = dot
        if dot > 0 && !strings.HasPrefix(expression, "this.") {
            this.Collect(expression[0:dot], this.Other)
            if !this.Other.IsEmpty() {
                var owner IGDObject = this.SourceLayer(this.Other).GDGameLayer_().GdObject; _ = owner
                var path string = expression[dot + 1:]; _ = path
                var bracket int = strings.Index(path, string('[')); _ = bracket
                if bracket > 0 && strings.HasSuffix(path, "]") {
                    var fieldName string = path[0:bracket]; _ = fieldName
                    if !this.Variables.Has(owner, fieldName) {
                        return 0.0
                    }
                    var array any = this.Variables.Get(owner, fieldName); _ = array
                    var index int = int(this.Number(path[bracket + 1:len(path) - 1])); _ = index
                    if !(reflect.TypeOf(array).Kind() == reflect.Slice) || index < 0 || index >= Array_GetLength(array) {
                        return 0.0
                    }
                    return Java_ParseDouble(fmt.Sprint(Array_Get(array, index)))
                }
                return this.NumericVariable(owner, path)
            }
        }
        var bracketStart int = strings.Index(expression, string('[')); _ = bracketStart
        if bracketStart > 0 && strings.HasSuffix(expression, "]") {
            var container string = expression[0:bracketStart]; _ = container
            var parent any = this.Scope(container); _ = parent
            var field string = GDInstructionOperands_Path(container); _ = field
            if !this.Variables.Has(parent, field) {
                return 0.0
            }
            var values any = this.Variables.Get(parent, field); _ = values
            if !(reflect.TypeOf(values).Kind() == reflect.Slice) && strings.Contains(expression[bracketStart:], ".") {
                return this.NumericVariable(parent, this.StructurePath(expression))
            }
            var nested int = Java_StringIndexOf(expression, string("]["), bracketStart + 1); _ = nested
            if nested > 0 && func() bool { _, ok := any(values).([][]string); return ok }() {
                var row int = int(this.Number(expression[bracketStart + 1:nested])); _ = row
                var col int = int(this.Number(expression[nested + 2:len(expression) - 1])); _ = col
                var rows [][]string = func() [][]string { value := any(values); if value == nil { var zero [][]string; return zero }; return value.([][]string) }(); _ = rows
                if row < 0 || row >= len(rows) || col < 0 || col >= len(rows[row]) {
                    return 0.0
                }
                return Java_ParseDouble(rows[row][col])
            }
            var index int = int(this.Number(expression[bracketStart + 1:len(expression) - 1])); _ = index
            if !(reflect.TypeOf(values).Kind() == reflect.Slice) || index < 0 || index >= Array_GetLength(values) {
                return 0.0
            }
            var entry any = Array_Get(values, index); _ = entry
            if entry == nil {
                return 0.0
            }
            if Java_IsNumber(entry) {
                return Java_NumberDoubleValue((func() any { value := any(entry); if value == nil { var zero any; return zero }; return value.(any) }()))
            }
            return Java_ParseDouble(fmt.Sprint(entry))
        }
        return this.NumericVariable(this.Scope(expression), GDInstructionOperands_Path(expression))
}

type PositionFilter struct {
    Target string
    Horizontal bool
    Op string
    Threshold string
    Inverted bool
}


func (this *PositionFilter) initFields() {
        
        
        
        
        
}
    

    func NewPositionFilter(target string, horizontal bool, op string, threshold string, inverted bool) *PositionFilter {
        this := &PositionFilter{}
        this.initFields()
            this.Target = target
            this.Horizontal = horizontal
            this.Op = op
            this.Threshold = threshold
            this.Inverted = inverted
        return this
    }

