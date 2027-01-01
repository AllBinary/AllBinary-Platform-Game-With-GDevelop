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

// One generated instruction. Parameter indices follow the original JSON, including code-only slots. 
type GDInstruction struct {
    GDInstructionOperands
    Type string
    Parameters []string
    Inverted bool
    Channels []IBasicArrayList
    SeenSubmissions int
    CreationBindings *ArrayList
    OrbitDefaults *Orbit
    NamedObjects *JavaTypedMap[string, *GDExtensionObjectList]
    DungeonImages *JavaTypedMap[string, string]
    SliceImages *JavaTypedMap[string, string]
    RecolorImages [][]*GDWorldImage
    RecolorNames [][]string
    TargetCollision int
    MaskAnchorX float64
    MaskAnchorY float64
    CollisionContext []IGDGameLayer
    CreateSource []IGDGameLayer
    CollisionActionOffset int
    ChoiceBounds []int
    ChoiceName string
    SelectionBoxes []*GDExtensionObjectList
    BoxColor int
    DrawingStyle bool
    RoomView bool
    InitialMotionSetting float64
    FloodTiles []*GDExtensionObjectList
    Bubble *GDChatBubble
    BubbleText []*GDExtensionObjectList
    BubbleInitial []string
    ResultNode int
    SaveBindings *Definition
    SceneConditionArguments int
    NoticeDistance float64
    NoticeSeconds float64
    DirectoryResult string
    TesterControls [][]string
    TesterWidth int
    TesterHeight int
    TesterSceneWidth int
    TesterSceneHeight int
    AbsorptionSource int
    AbsorptionTarget int
    NumberFilters *ArrayList
    StringFilters *ArrayList
    CaptionFilters *ArrayList
    BehaviorExpressions *JavaTypedMap[string, IGDNode]
    BehaviorAction bool
    BehaviorDefaults []string
    AccumulatedForce bool
    HealthDefaults [][]string
    SwipeSeconds float64
    SwipeDistance float64
    PointerFilter bool
    ButtonFilter string
    ButtonInverted bool
    OriginX float64
    OriginY float64
    ObjectSlot int
    CreatedOrbitTarget bool
    FieldCellWidth int
    FieldCellHeight int
    NewestStackMember bool
    PlatformCollisionSelection bool
    CollisionSlot int
    IteratedCollisionTarget bool
    PairSelection bool
    MovingPair bool
    PairFrame int64
    PreviousPairX int
    PreviousPairY int
    UnlinkOnDelete bool
    CameraPointer int
    PreviousPointerX int
    PreviousPointerY int
    DistanceTargets bool
    SpawnTarget []*GDExtensionObjectList
    RayMasks []*RayMask
}

var GDInstruction_NO_PICK []IGDGameLayer 
var GDInstruction_NO_ORBIT *Orbit 
var GDInstruction_NO_RECOLOR_IMAGES [][]*GDWorldImage 
var GDInstruction_NO_RECOLOR_NAMES [][]string 
var GDInstruction_NO_SAVE_BINDINGS *Definition 
var GDInstruction_NO_TESTER_CONTROLS [][]string 
var GDInstruction_NO_DEFAULTS []string 
var GDInstruction_NO_HEALTH_DEFAULTS [][]string 
var GDInstruction_NO_CONTACT []float64 
var GDInstruction_BOMB_CELL int = 48
var GDInstruction_BOMB_CLEARANCE int = 59
var GDInstruction_BOMB_DEPTH int = 10
var GDInstruction_NO_MASKS []*RayMask 

func (this *GDInstruction) initFields() {
    
    
    
    
    
    this.CreationBindings = NewArrayList()
    this.OrbitDefaults = (*GDInstruction_NO_ORBIT_Access())
    this.NamedObjects = NewJavaTypedMap[string, *GDExtensionObjectList]()
    this.DungeonImages = NewJavaTypedMap[string, string]()
    this.SliceImages = NewJavaTypedMap[string, string]()
    this.RecolorImages = (*GDInstruction_NO_RECOLOR_IMAGES_Access())
    this.RecolorNames = (*GDInstruction_NO_RECOLOR_NAMES_Access())
    this.TargetCollision = -1
    
    
    this.CollisionContext = (*GDInstruction_NO_PICK_Access())
    this.CreateSource = (*GDInstruction_NO_PICK_Access())
    this.CollisionActionOffset = -1
    this.ChoiceBounds = make([]int, 0)
    this.ChoiceName = ""
    this.SelectionBoxes = make([]*GDExtensionObjectList, 0)
    
    
    
    
    this.FloodTiles = make([]*GDExtensionObjectList, 0)
    this.Bubble = (*GDChatBubble_NONE_Access())
    this.BubbleText = make([]*GDExtensionObjectList, 0)
    this.BubbleInitial = make([]string, 0)
    this.ResultNode = -1
    this.SaveBindings = (*GDInstruction_NO_SAVE_BINDINGS_Access())
    this.SceneConditionArguments = -1
    
    
    this.DirectoryResult = ""
    this.TesterControls = (*GDInstruction_NO_TESTER_CONTROLS_Access())
    
    
    
    
    this.AbsorptionSource = -1
    this.AbsorptionTarget = -1
    this.NumberFilters = NewArrayList()
    this.StringFilters = NewArrayList()
    this.CaptionFilters = NewArrayList()
    this.BehaviorExpressions = NewJavaTypedMap[string, IGDNode]()
    
    this.BehaviorDefaults = (*GDInstruction_NO_DEFAULTS_Access())
    
    this.HealthDefaults = (*GDInstruction_NO_HEALTH_DEFAULTS_Access())
    
    
    
    this.ButtonFilter = ""
    
    
    
    this.ObjectSlot = -1
    
    
    
    
    
    this.CollisionSlot = -1
    
    
    
    this.PairFrame = int64(-1)
    
    
    
    this.CameraPointer = -1
    
    
    
    this.SpawnTarget = make([]*GDExtensionObjectList, 1)
    this.RayMasks = (*GDInstruction_NO_MASKS_Access())
}


func NewGDInstruction(scene IGDSceneGlobals, game IGDGlobals, channels []IBasicArrayList, type_ string, inverted bool, parameters []string) *GDInstruction {
scene = JavaDesktopDynamic(scene)

game = JavaDesktopDynamic(game)

javaObject := new(GDInstruction)
 return JavaInit_NewGDInstruction(javaObject, javaObject, scene, game, channels, type_, inverted, parameters) }
func JavaInit_NewGDInstruction(this *GDInstruction, javaSelf any, scene IGDSceneGlobals, game IGDGlobals, channels []IBasicArrayList, type_ string, inverted bool, parameters []string) *GDInstruction {
scene = JavaDesktopDynamic(scene)

game = JavaDesktopDynamic(game)

GDInstruction_EnsureInitialized()

    
        JavaInit_NewGDInstructionOperands(&this.GDInstructionOperands, javaSelf, scene, game)
        this.initFields()
        this.Type = type_
        if ("DialogueTree::KeyPressed" == type_) || ("DialogueTree::KeyReleased" == type_) || ("KeyFromTextPressed" == type_) || ("KeyFromTextReleased" == type_) || ("AnyKeyPressed" == type_) || ("AnyKeyReleased" == type_) {
            GDGameInputProcessor_RegisterLetterInput(scene)
        }
        this.Inverted = inverted
        this.Channels = channels
        this.Parameters = parameters
    return this
}


func (this *GDInstruction) IsSubmitted(layer IGDGameLayer) bool {
layer = JavaDesktopDynamic(layer)

        var submissions int = GDTextInputFocus_GetInstance().Submissions(layer); _ = submissions
        var submitted bool = submissions > this.SeenSubmissions; _ = submitted
        this.SeenSubmissions = submissions
        return submitted
}


func (this *GDInstruction) WithDungeonObject(name string, image string, binding *GDExtensionObjectList) *GDInstruction {
        this.DungeonImages.Put(name, image)
        return this.WithNamedObject(name, binding)
}


func (this *GDInstruction) WithRecolorFrames(names [][]string) *GDInstruction {
        this.RecolorNames = names
        return this
}


// throws Exception
func (this *GDInstruction) Recolor(layer IGDGameLayer) {
layer = JavaDesktopDynamic(layer)

        if len(this.RecolorImages) == 0 {
            if len(this.RecolorNames) == 0 {
                panic(errors.New(JavaDesktopString("Missing Recolorizer frames " + layer.GDGameLayer_().GdObject.GDObject_().Name)))
            }
            var images [][]*GDWorldImage = make([][]*GDWorldImage, len(this.RecolorNames)); _ = images
            for i := int(0); i < len(this.RecolorNames); i++ {
                var names []string = this.RecolorNames[i]; _ = names
                if len(names) == 0 {
                    panic(errors.New(JavaDesktopString("Empty Recolorizer animation " + JavaDesktopString(i))))
                }
                images[i] = make([]*GDWorldImage, len(names))
                for j := int(0); j < len(names); j++ {
                    images[i][j] = this.State.WorldImage(names[j])[0]
                }
            }
            this.RecolorImages = images
        }
        var from int = GDInstruction_TintColor(this.S(2)); _ = from
        var to int = func() int { if strings.Contains(this.P(3), "RandomColor::") { return this.Util.Random(0xffffff).(int) }; return GDInstruction_TintColor(this.S(3)) }(); _ = to
        layer.GDGameLayer_().Recolorizer = NewGDRecolorizer(layer.GDGameLayer_().Recolorizer, this.RecolorImages, NewRule(from, to, this.N(4), this.N(5), this.N(6)))
}


func (this *GDInstruction) WithSliceSource(name string, resource string) *GDInstruction {
        this.SliceImages.Put(name, resource)
        return this
}


// throws Exception
func (this *GDInstruction) SliceObjects(picked []IGDGameLayer) bool {
        var factory *GDExtensionObjectList = Java_CollectionValue[*GDExtensionObjectList](this.NamedObjects.Get(this.P(2))); _ = factory
        if factory == nil {
            return false
        }
        JavaDesktopDynamic[IGDInstructionOperands](this).Collect(this.P(1), this.Selection)
        if this.Selection.IsEmpty() {
            return false
        }
        var source IGDGameLayer = this.SourceLayer(this.Selection); _ = source
        if source == nil || !source.IsVisible() {
            return false
        }
        var path string = Java_CollectionValue[string](this.SliceImages.Get(source.GDGameLayer_().GdObject.GDObject_().Name)); _ = path
        if path == "" || (len(path) == 0) {
            return false
        }
        var image IImage = GDWorldImage_Load(path); _ = image
        var width int = source.GDGameLayer_().GdObject.GDObject_().Width; _ = width
        var height int = source.GDGameLayer_().GdObject.GDObject_().Height; _ = height
        var columns int = max(1, int(this.N(3))); _ = columns
        var rows int = max(1, int(this.N(func() int { if (len(this.P(6)) == 0) { return 4 }; return 6 }()))); _ = rows
        var dx int = max(1, int(math.Floor(float64(float32(width) / float32(columns)) + 0.5))); _ = dx
        var dy int = max(1, int(math.Floor(float64(float32(height) / float32(rows)) + 0.5))); _ = dy
        var pixels []int = make([]int, image.GetWidth() * image.GetHeight()); _ = pixels
        image.GetRGB(pixels, 0, image.GetWidth(), 0, 0, image.GetWidth(), image.GetHeight())
        var surface []*GDWorldImage = []*GDWorldImage{NewGDWorldImage(Image_CreateRGBImage([]int{0xffffffff}, 1, 1, true))}; _ = surface
        var created bool = false; _ = created
        for y := int(0); y < height; y += dy {
            var h int = min(height - y, dy); _ = h
            var scan int = (y + h / 2) * image.GetHeight() / height * image.GetWidth(); _ = scan
            for x := int(0); x < width; x += dx {
                var w int = min(width - x, dx); _ = w
                var pixel int = pixels[scan + (x + w / 2) * image.GetWidth() / width]; _ = pixel
                if (int(uint32(pixel) >> (24))) == 0 {
                    continue
                }
                var part IGDGameLayer = factory.Create(this.State, source.GDGameLayer_().GdObject.X() + x, source.GDGameLayer_().GdObject.Y() + y, source.GDGameLayer_().GdObject.GDObject_().GdLayerName); _ = part
                part.GDGameLayer_().GdObject.UpdateSize(w, h)
                part.UpdateSize()
                part.GDGameLayer_().WorldImage = surface
                part.GDGameLayer_().GdObject.GDObject_().BasicColor = this.Util.CreateTint(pixel)
                part.SetBasicColor(part.GDGameLayer_().GdObject.GDObject_().BasicColor)
                part.GDGameLayer_().LinkedGDGameLayerList.Add(source)
                source.GDGameLayer_().LinkedGDGameLayerList.Add(part)
                this.Pick(picked, part)
                created = true
            }
        }
        return created
}


func (this *GDInstruction) WithNamedObject(name string, binding *GDExtensionObjectList) *GDInstruction {
        this.NamedObjects.Put(name, binding)
        return this
}


func (this *GDInstruction) WithMaskAnchor(x float64, y float64) *GDInstruction {
        this.MaskAnchorX = x
        this.MaskAnchorY = y
        return this
}


func (this *GDInstruction) WithCreateSource(context []IGDGameLayer) *GDInstruction {
        this.CreateSource = context
        return this
}


func (this *GDInstruction) WithCollisionActionContext(context []IGDGameLayer, secondOffset int) *GDInstruction {
        this.CollisionContext = context
        this.CollisionActionOffset = secondOffset
        return this
}


func (this *GDInstruction) WithCollisionTargets(node int, context []IGDGameLayer) *GDInstruction {
        this.TargetCollision = node
        this.CollisionContext = context
        return this
}


func (this *GDInstruction) WithChoices(name string, bounds []int) *GDInstruction {
        this.ChoiceName = name
        this.ChoiceBounds = bounds
        return this
}


func (this *GDInstruction) WithDrawingStyle() *GDInstruction {
        this.DrawingStyle = true
        return this
}


func (this *GDInstruction) WithSelectionBox(binding *GDExtensionObjectList, color int) *GDInstruction {
        this.SelectionBoxes = []*GDExtensionObjectList{binding}
        this.BoxColor = color
        return this
}


// throws Exception
func (this *GDInstruction) GridCell() bool {
        var snap bool = (this.Type == "TileMapTools::SnapOnTile"); _ = snap
        var remove bool = (this.Type == "TileMapTools::RemoveTileAtObject"); _ = remove
        var cursorIndex int = func() int { if snap || remove { return 1 }; return 3 }(); _ = cursorIndex
        JavaDesktopDynamic[IGDInstructionOperands](this).Collect(this.P(cursorIndex), this.Selection)
        var maps *ArrayList = NewArrayList(); _ = maps
        JavaDesktopDynamic[IGDInstructionOperands](this).Collect(this.P(cursorIndex + 1), maps)
        if maps.IsEmpty() || this.Selection.IsEmpty() {
            return false
        }
        var map_ IGDGameLayer = Java_CollectionValue[IGDGameLayer](maps.Get(0)); _ = map_
        var cursor IGDGameLayer = this.SourceLayer(this.Selection); _ = cursor
        var cell int = map_.GDGameLayer_().Grid.At(map_, cursor); _ = cell
        if snap {
            map_.GDGameLayer_().Grid.Snap(map_, cursor, cell)
        } else if remove {
            map_.GDGameLayer_().Grid.Set(map_, cell, -1)
        } else if (this.Type == "TileMapTools::TileIdAtObject") {
            return this.Inverted != (cell >= 0 && this.Matches(float64(map_.GDGameLayer_().Grid.Id(cell)), 1))
        } else {
            map_.GDGameLayer_().Grid.Set(map_, cell, int(this.Adjusted(float64(map_.GDGameLayer_().Grid.Id(cell)), 1)))
        }
        return true
}


func (this *GDInstruction) WithMotionSetting(initial float64) *GDInstruction {
        this.InitialMotionSetting = initial
        return this
}


func (this *GDInstruction) WithRoomView() *GDInstruction {
        this.RoomView = true
        return this
}


func (this *GDInstruction) WithFloodTiles(tiles *GDExtensionObjectList) *GDInstruction {
        this.FloodTiles = []*GDExtensionObjectList{tiles}
        return this
}


func (this *GDInstruction) WithBubbleText(binding *GDExtensionObjectList, initial string) *GDInstruction {
        var count int = len(this.BubbleText); _ = count
        var labels []*GDExtensionObjectList = make([]*GDExtensionObjectList, count + 1); _ = labels
        var initialValues []string = make([]string, count + 1); _ = initialValues
        copy(labels[0:0 + count], this.BubbleText[0:0 + count])
        copy(initialValues[0:0 + count], this.BubbleInitial[0:0 + count])
        labels[count] = binding
        initialValues[count] = initial
        this.BubbleText = labels
        this.BubbleInitial = initialValues
        return this
}


func (this *GDInstruction) WithBubbleColor(background string, tag string) *GDInstruction {
        this.Bubble = NewGDChatBubble(background, tag)
        return this
}


// throws Exception
func (this *GDInstruction) BubbleString(index int) string {
        if index >= len(this.BubbleText) {
            return ""
        }
        var label *GDExtensionObjectList = this.BubbleText[index]; _ = label
        if label.Instances.Size() == 0 {
            var layer IGDGameLayer = label.Create(this.State, 0, 0, this.S(5)); _ = layer
            layer.SetText(this.BubbleInitial[index])
        }
        var layer IGDGameLayer = func() IGDGameLayer { value := any(label.Instances.Get(0)); if value == nil { var zero IGDGameLayer; return zero }; return value.(IGDGameLayer) }(); _ = layer
        if index == 0 {
            layer.GDGameLayer_().ChatBubble = this.Bubble
        } else {
            this.Bubble.NameLayer(layer)
            layer.GDGameLayer_().GdObject.SetX(-layer.GDGameLayer_().GdObject.GDObject_().Width - 32)
            layer.UpdatePosition()
        }
        return layer.Text()
}


func (this *GDInstruction) WithSatellite(binding *GDExtensionObjectList) *GDInstruction {
        this.CreationBindings.Add(binding)
        return this
}


func (this *GDInstruction) WithOrbit(quantity float64, speed float64, radiusX float64, radiusY float64, spin float64, offset float64, depth float64, fillGap bool) *GDInstruction {
        var defaults *Orbit = NewOrbit(); _ = defaults
        defaults.Quantity = quantity
        defaults.Speed = speed
        defaults.RadiusX = radiusX
        defaults.RadiusY = radiusY
        defaults.Spin = spin
        defaults.Angle = offset
        defaults.Depth = int(depth)
        defaults.FillGap = fillGap
        this.OrbitDefaults = defaults
        return this
}


// throws Exception
func (this *GDInstruction) Orbit(layer IGDGameLayer) {
layer = JavaDesktopDynamic(layer)

        if !this.State.Orbits.ContainsKey(layer) {
            this.State.Orbits.Put(layer, NewJavaTypedMap[string, *Orbit]())
        }
        var behaviors *JavaTypedMap[string, *Orbit] = Java_CollectionValue[*JavaTypedMap[string, *Orbit]](this.State.Orbits.Get(layer)); _ = behaviors
        var name string = this.P(1); _ = name
        if !behaviors.ContainsKey(name) {
            var defaults *Orbit = this.OrbitDefaults; _ = defaults
            var initial *Orbit = NewOrbit(); _ = initial
            initial.Quantity = defaults.Quantity
            initial.Speed = defaults.Speed
            initial.RadiusX = defaults.RadiusX
            initial.RadiusY = defaults.RadiusY
            initial.Spin = defaults.Spin
            initial.Angle = defaults.Angle
            initial.Depth = defaults.Depth
            initial.FillGap = defaults.FillGap
            behaviors.Put(name, initial)
        }
        var orbit *Orbit = Java_CollectionValue[*Orbit](behaviors.Get(name)); _ = orbit
        switch this.Type[strings.LastIndex(this.Type, string("::")) + 2:] {
            case "SetRadiusX":
                orbit.RadiusX = this.Adjusted(orbit.RadiusX, 2)
                break
            case "SetRadiusY":
                orbit.RadiusY = this.Adjusted(orbit.RadiusY, 2)
                break
            case "SetQuantity":
                orbit.Quantity = this.Adjusted(orbit.Quantity, 2)
                break
            case "SetOrbitAngularSpeed":
                orbit.Speed = this.Adjusted(orbit.Speed, 2)
                break
            case "SetSpiningSpeed":
                orbit.Spin = this.Adjusted(orbit.Spin, 2)
                break
            case "AnimateOrbitingObjects":
                if !this.CreationBindings.IsEmpty() {
                    orbit.Animate(this.State, layer, Java_CollectionValue[*GDExtensionObjectList](this.CreationBindings.Get(0)), this.Util.TimeDelta())
                }
                break
            default:
                panic(errors.New(JavaDesktopString(this.Type)))
        }
}


func (this *GDInstruction) WithJoystick(binding *GDExtensionObjectList) *GDInstruction {
        this.CreationBindings.Add(binding)
        return this
}


func (this *GDInstruction) WithPoint(x int, y int) *GDInstruction {
        this.PointOffsetX = x
        this.PointOffsetY = y
        return this
}


func (this *GDInstruction) WithInstanceFilters(outputNode int, inputs []int) *GDInstruction {
        if outputNode >= 0 {
            this.ResultNode = outputNode
        }
        if len(this.InstanceFilters) == 0 {
            this.InstanceFilters = inputs
        } else if len(inputs) > 0 {
            var combined []int = make([]int, len(this.InstanceFilters) + len(inputs)); _ = combined
            copy(combined[0:0 + len(this.InstanceFilters)], this.InstanceFilters[0:0 + len(this.InstanceFilters)])
            copy(combined[len(this.InstanceFilters):len(this.InstanceFilters) + len(inputs)], inputs[0:0 + len(inputs)])
            this.InstanceFilters = combined
        }
        return this
}


func (this *GDInstruction) WithPositionFilter(target string, horizontal bool, op string, threshold string, inverted bool) *GDInstruction {
        this.AddPositionFilter(target, horizontal, op, threshold, inverted)
        return this
}


func (this *GDInstruction) ParameterCount() int {
        return len(this.Parameters)
}


func (this *GDInstruction) P(index int) string {
        var value string = func() string { if index < len(this.Parameters) { return this.Parameters[index] }; return "" }(); _ = value
        if (len(value) == 0) && index < len(this.BehaviorDefaults) {
            return this.BehaviorDefaults[index]
        }
        return value
}


// throws Exception
func (this *GDInstruction) N(index int) float64 {
        return JavaDesktopDynamic[IGDInstructionOperands](this).Number(this.P(index))
}


// throws Exception
func (this *GDInstruction) S(index int) string {
        var expression string = this.P(index); _ = expression
        if (strings.HasPrefix(expression, "ObjectVarToJSON(") || strings.HasPrefix(expression, "this.gdUtil.ObjectVarToJSON(")) && strings.HasSuffix(expression, ")") {
            var comma int = strings.Index(expression, string(',')); _ = comma
            if comma > 0 {
                var source string = this.StructurePath(expression[strings.Index(expression, string('(')) + 1:comma]); _ = source
                var path string = this.StructurePath(expression[comma + 1:len(expression) - 1]); _ = path
                var layers *ArrayList = NewArrayList(); _ = layers
                JavaDesktopDynamic[IGDInstructionOperands](this).Collect(source, layers)
                if layers.IsEmpty() {
                    return ""
                }
                var anyType IGDObject = this.SourceLayer(layers).GDGameLayer_().GdObject; _ = anyType
                if !this.Variables.Has(anyType, path) {
                    return ""
                }
                var wrapper *JSONArray = NewJSONArray(); _ = wrapper
                wrapper.Put(this.StorageJson(this.Variables.Get(anyType, path)))
                var encoded string = JavaDesktopString(wrapper); _ = encoded
                return encoded[1:len(encoded) - 1]
            }
        }
        if (strings.HasPrefix(expression, "GlobalVarToJSON(") || strings.HasPrefix(expression, "this.gdUtil.GlobalVarToJSON(")) && strings.HasSuffix(expression, ")") {
            var path string = this.StructurePath(expression[strings.Index(expression, string('(')) + 1:len(expression) - 1]); _ = path
            return func() string { if this.Variables.Has(this.Game, path) { return GDInstructionOperands_StringValue(this.StorageJson(this.Variables.Get(this.Game, path))) }; return "" }()
        }
        return JavaDesktopDynamic[IGDInstructionOperands](this).Text(expression)
}


// throws Exception
func (this *GDInstruction) ExecuteAwaited(continuation []IGDNode) bool {
        this.State.Request(this.S(0), this.S(1), this.S(2), this.S(3), this.P(4), this.P(5), continuation)
        return true
}


// throws Exception
func (this *GDInstruction) Execute_1() bool {
        return this.Execute(-1, (*GDInstruction_NO_PICK_Access()))
}

// Java overloads of GDInstruction.execute
func (this *GDInstruction) Execute(args ...any) bool {
    for pass := 0; pass < 2; pass++ {
        if len(args) == 0 {
            return this.Execute_1()
        }
        if len(args) == 2 && Java_IsArg[int](args[0], pass) && Java_IsArg[[]IGDGameLayer](args[1], pass) {
            return this.Execute_2(Java_Arg[int](args[0]), Java_Arg[[]IGDGameLayer](args[1]))
        }
    }
    panic("No Java overload of GDInstruction.execute for the arguments")
}


// throws Exception
func (this *GDInstruction) ExecuteIndex(index int) bool {
        return this.Execute(index, (*GDInstruction_NO_PICK_Access()))
}


// throws Exception
func (this *GDInstruction) ExecutePicked(picked []IGDGameLayer) bool {
        return this.Execute(-1, picked)
}


// throws Exception
func (this *GDInstruction) ExecuteLinkSource(picked []IGDGameLayer, slot int) bool {
        if slot < 0 || slot >= len(picked) || picked[slot] == nil || picked[slot].IsDestroyed() {
            return false
        }
        return this.Execute(-1, []IGDGameLayer{picked[slot]})
}


// throws Exception
func (this *GDInstruction) LinkCreated(created IGDGameLayer, source IGDGameLayer) bool {
created = JavaDesktopDynamic(created)

source = JavaDesktopDynamic(source)

        if created == nil || source == nil || created.IsDestroyed() || source.IsDestroyed() {
            return false
        }
        GDInstruction_Link(created, source)
        return true
}


// throws Exception
func (this *GDInstruction) ScaleCreatedText(created []IGDGameLayer) bool {
        this.Context = (*GDInstruction_NO_PICK_Access())
        this.Selection.Clear()
        for layer := range Java_DesktopRange[IGDGameLayer](created) { _ = layer;
            if layer != nil && !layer.IsDestroyed() {
                this.Selection.Add(layer)
            }
        }
        for this.Selected = 0; this.Selected < this.Selection.Size(); this.Selected++ {
            this.Change(Java_CollectionValue[IGDGameLayer](this.Selection.Get(this.Selected)))
        }
        return !this.Selection.IsEmpty()
}


// throws Exception
func (this *GDInstruction) ExecuteExtension(names []string, objects []any, ints []int, longs []int64, floats []float32) bool {
        this.Arguments.Clear()
        var first int = func() int { if len(names) > 0 && (len(names[0]) == 0) { return 1 }; return 0 }(); _ = first
        if (this.Type == "BuiltinAsync::ResolveAsyncEventsFunction") {
            if first == 1 && objects != nil && len(objects) > 0 && func() bool { _, ok := any(objects[0]).(Runnable); return ok }() {
                (func() Runnable { value := any(objects[0]); if value == nil { var zero Runnable; return zero }; return value.(Runnable) }()).Run()
            }
            return true
        }
        for i := int(first); i < len(names); i++ {
            if objects != nil && i < len(objects) && objects[i] != nil {
                var argument any = objects[i]; _ = argument
                if (this.Type == "CopyArgumentToVariable2") && Java_ClassIsArray(reflect.TypeOf(argument)) {
                    var length int = Array_GetLength(argument); _ = length
                    var copy_ any = Array_NewInstance(Java_ClassGetComponentType(reflect.TypeOf(argument)), length); _ = copy_
                    reflect.Copy(reflect.ValueOf(copy_).Slice(0, 0 + length), reflect.ValueOf(argument).Slice(0, 0 + length))
                    this.Arguments.Put(names[i], copy_)
                } else {
                    this.Arguments.Put(names[i], argument)
                }
            } else if ints != nil && i < len(ints) {
                this.Arguments.Put(names[i], ints[i])
            } else if floats != nil && i < len(floats) {
                this.Arguments.Put(names[i], floats[i])
            } else if longs != nil && i < len(longs) {
                this.Arguments.Put(names[i], longs[i])
            }
        }
        return this.Execute()
}


// throws Exception
func (this *GDInstruction) StoragePicked(client any, layers []IGDGameLayer) bool {
        this.Context = layers
        if tryControl1, tryResult1 := func() (tryControl1 int, tryResult1 bool) {
            defer func() {
            this.Context = (*GDInstruction_NO_PICK_Access())
            }()
            tryControl1, tryResult1 = 1, this.Storage(func() AbeClientInformationInterface { value := any(client); if value == nil { var zero AbeClientInformationInterface; return zero }; return value.(AbeClientInformationInterface) }()); return
            return
        }(); tryControl1 == 1 {
            return tryResult1
        }
        panic("unreachable")
    panic("unreachable")
}


// throws Exception
func (this *GDInstruction) StorageExists(client any) bool {
        return this.StoragePicked(client, (*GDInstruction_NO_PICK_Access()))
}


func (this *GDInstruction) WithSavedVariable(name string, global bool) *GDInstruction {
        if this.SaveBindings == (*GDInstruction_NO_SAVE_BINDINGS_Access()) {
            this.SaveBindings = NewDefinition()
        }
        this.SaveBindings.Variable(name, global)
        return this
}


func (this *GDInstruction) WithSavedSprite(name string, factory *GDExtensionObjectList, standard bool, profiles string) *GDInstruction {
        if this.SaveBindings == (*GDInstruction_NO_SAVE_BINDINGS_Access()) {
            this.SaveBindings = NewDefinition()
        }
        this.SaveBindings.AnyType(name, factory, standard, profiles)
        return this
}


// throws Exception
func (this *GDInstruction) Storage(client AbeClientInformationInterface) bool {
client = JavaDesktopDynamic(client)

        if ("SaveState::CreateGameSaveStateInStorage" == this.Type) || ("SaveState::RestoreGameSaveStateFromStorage" == this.Type) {
            this.State.Saves.Run(this.State, this.Scene, this.Game, this.SaveBindings, this.S(1), this.S(2), ("SaveState::CreateGameSaveStateInStorage" == this.Type), client)
            return true
        }
        if ("DeleteFichier" == this.Type) {
            this.State.DeleteStorage(this.S(0), client)
            return true
        }
        var cache bool = (this.Type == "LoadFile"); _ = cache
        var record *JSONObject = this.State.Load(this.S(0), client, cache); _ = record
        if ("GroupExists" == this.Type) {
            var current *JSONObject = record; _ = current
            var key string = this.S(1); _ = key
            for !current.Has(key) {
                var split int = strings.Index(key, string('/')); _ = split
                if split < 0 {
                    return false
                }
                var group string = key[0:split]; _ = group
                if !current.Has(group) || !(func() bool { _, ok := any(current.Get(group)).(*JSONObject); return ok }()) {
                    return false
                }
                current = current.GetJSONObject(group)
                key = key[split + 1:]
            }
            return true
        }
        if ("EcrireFichierExp" == this.Type) {
            this.State.StoreValue(this.S(0), record, this.S(1), this.N(2), client)
            return true
        }
        if ("EcrireFichierTxt" == this.Type) {
            var text string = this.P(2); _ = text
            var serialized string; _ = serialized
            if (strings.HasPrefix(text, "ToJSON(") || strings.HasPrefix(text, "this.gdUtil.ToJSON(")) && strings.HasSuffix(text, ")") {
                var path string = this.StructurePath(text[strings.Index(text, string('(')) + 1:len(text) - 1]); _ = path
                serialized = JavaDesktopString(this.StorageJson(this.Variables.Get(this.Owner(path), path)))
            } else {
                serialized = this.S(2)
            }
            this.State.StoreValue(this.S(0), record, this.S(1), serialized, client)
            return true
        }
        return cache || this.ReadNumber(record, this.S(1))
}


// throws Exception
func (this *GDInstruction) StorageJson(value any) any {
        if value == nil {
            return 0
        }
        if func() bool { _, ok := any(value).(interface { Get(any) any; Put(any, any) any; Remove(any) any; ContainsKey(any) bool; ContainsValue(any) bool; Size() int; IsEmpty() bool; Clear(); KeySet() Set[any]; EntrySet() Set[any] }); return ok }() {
            var fields *JSONObject = NewJSONObject(); _ = fields
            for entry := range Java_DesktopRange[Entry]((func() interface { Get(any) any; Put(any, any) any; Remove(any) any; ContainsKey(any) bool; ContainsValue(any) bool; Size() int; IsEmpty() bool; Clear(); KeySet() Set[any]; EntrySet() Set[any] } { value := any(value); if value == nil { var zero interface { Get(any) any; Put(any, any) any; Remove(any) any; ContainsKey(any) bool; ContainsValue(any) bool; Size() int; IsEmpty() bool; Clear(); KeySet() Set[any]; EntrySet() Set[any] }; return zero }; return value.(interface { Get(any) any; Put(any, any) any; Remove(any) any; ContainsKey(any) bool; ContainsValue(any) bool; Size() int; IsEmpty() bool; Clear(); KeySet() Set[any]; EntrySet() Set[any] }) }()).EntrySet()) { _ = entry;
                fields.Put(JavaDesktopString(entry.GetKey()), this.StorageJson(entry.GetValue()))
            }
            return fields
        }
        if Java_ClassIsArray(reflect.TypeOf(value)) {
            var items *JSONArray = NewJSONArray(); _ = items
            for index := int(0); index < Array_GetLength(value); index++ {
                items.Put(this.StorageJson(Array_Get(value, index)))
            }
            return items
        }
        if func() bool { _, ok := any(value).(*GDStructure); return ok }() {
            var fields *JSONObject = NewJSONObject(); _ = fields
            for field := range Java_DesktopRange[*Field](Java_DesktopFields(reflect.TypeOf(value), false)) { _ = field;
                var key string = field.GetName(); _ = key
                if !Modifier_IsPublic(field.GetModifiers()) || Modifier_IsStatic(field.GetModifiers()) || field.IsSynthetic() || (strings.HasSuffix(key, "Index") && this.Variables.Has(value, key[0:len(key) - 5])) {
                    continue
                }
                if !strings.HasSuffix(key, "JSONObject") && !strings.HasSuffix(key, "JSONArray") {
                    fields.Put(key, this.StorageJson(Java_ReadField(field, value)))
                }
            }
            for member := range Java_DesktopRange[string](this.Variables.StructureKeys(value, make([]string, 0))) { _ = member;
                if !fields.Has(member) {
                    fields.Put(member, this.StorageJson(this.Variables.Get(value, member)))
                }
            }
            return fields
        }
        return value
}


// throws Exception
func (this *GDInstruction) ReadNumber(record *JSONObject, path string) bool {
        var current *JSONObject = record; _ = current
        var key string = path; _ = key
        for !current.Has(key) {
            var slash int = strings.Index(key, string('/')); _ = slash
            if slash < 0 {
                return false
            }
            var segment string = key[0:slash]; _ = segment
            if !current.Has(segment) || !(func() bool { _, ok := any(current.Get(segment)).(*JSONObject); return ok }()) {
                return false
            }
            current = current.GetJSONObject(segment)
            key = key[slash + 1:]
        }
        if func() bool { _, ok := any(current.Get(key)).(*JSONObject); return ok }() {
            current = current.GetJSONObject(key)
            key = "value"
            if !current.Has(key) {
                return false
            }
        }
        var value any = current.Get(key); _ = value
        if ("ReadStringFromStorage" == this.Type) || ("LireFichierTxt" == this.Type) {
            this.Variables.Set(this.Owner(this.P(3)), this.P(3), JavaDesktopString(value))
            return true
        }
        if !(Java_IsNumber(value)) && !(func() bool { _, ok := any(value).(string); return ok }()) {
            return false
        }
        var number float64; _ = number
        if tryControl1, tryResult1 := func() (tryControl1 int, tryResult1 bool) {
            defer func() {
                if recovered := recover(); recovered != nil {
                    invalid := Java_ToError(recovered)
                    _ = invalid
            tryControl1, tryResult1 = 1, false; return
                }
            }()
            number = Java_ParseDouble(JavaDesktopString(value))
            return
        }(); tryControl1 == 1 {
            return tryResult1
        }
        if math.IsNaN(float64(number)) || math.IsInf(float64(number), 0) {
            return false
        }
        this.Variables.Set(this.Scene, this.P(3), number)
        return true
}


func GDInstruction_CopyValue(source any) any {
GDInstruction_EnsureInitialized()

        if func() bool { _, ok := any(source).(interface { Get(any) any; Put(any, any) any; Remove(any) any; ContainsKey(any) bool; ContainsValue(any) bool; Size() int; IsEmpty() bool; Clear(); KeySet() Set[any]; EntrySet() Set[any] }); return ok }() {
            var result *JavaTypedMap[string, any] = NewJavaTypedMap[string, any](); _ = result
            var values interface { Get(any) any; Put(any, any) any; Remove(any) any; ContainsKey(any) bool; ContainsValue(any) bool; Size() int; IsEmpty() bool; Clear(); KeySet() Set[any]; EntrySet() Set[any] } = func() interface { Get(any) any; Put(any, any) any; Remove(any) any; ContainsKey(any) bool; ContainsValue(any) bool; Size() int; IsEmpty() bool; Clear(); KeySet() Set[any]; EntrySet() Set[any] } { value := any(source); if value == nil { var zero interface { Get(any) any; Put(any, any) any; Remove(any) any; ContainsKey(any) bool; ContainsValue(any) bool; Size() int; IsEmpty() bool; Clear(); KeySet() Set[any]; EntrySet() Set[any] }; return zero }; return value.(interface { Get(any) any; Put(any, any) any; Remove(any) any; ContainsKey(any) bool; ContainsValue(any) bool; Size() int; IsEmpty() bool; Clear(); KeySet() Set[any]; EntrySet() Set[any] }) }(); _ = values
            for key := range Java_DesktopRange[any](values.KeySet()) { _ = key;
                result.Put(JavaDesktopString(key), GDInstruction_CopyValue(values.Get(key)))
            }
            return result
        }
        if func() bool { _, ok := any(source).(*ArrayList); return ok }() {
            var copy_ *ArrayList = NewArrayList(); _ = copy_
            for child := range Java_DesktopRange[any](func() *ArrayList { value := any(source); if value == nil { var zero *ArrayList; return zero }; return value.(*ArrayList) }()) { _ = child;
                copy_.Add(GDInstruction_CopyValue(child))
            }
            return copy_
        }
        if Java_ClassIsArray(reflect.TypeOf(source)) {
            var length int = Array_GetLength(source); _ = length
            var component reflect.Type = Java_ClassGetComponentType(reflect.TypeOf(source)); _ = component
            var copy_ any = Array_NewInstance(component, length); _ = copy_
            if Java_IsPrimitiveType(component) {
                reflect.Copy(reflect.ValueOf(copy_).Slice(0, 0 + length), reflect.ValueOf(source).Slice(0, 0 + length))
            } else {
                for i := int(0); i < length; i++ {
                    var child any = Array_Get(source, i); _ = child
                    if child != nil {
                        Array_Set(copy_, i, GDInstruction_CopyValue(child))
                    }
                }
            }
            return copy_
        }
        return source
}


// throws Exception
func (this *GDInstruction) CopyToArgument(argument string, source string) bool {
        var target any = this.Arguments.Get(GDInstructionOperands_Unquote(argument)); _ = target
        if target == nil {
            return false
        }
        var owner any = func() any { if (this.Type == "CopyVariableToArgument") { return this.Scene }; return this.Owner(source) }(); _ = owner
        if !this.Variables.Has(owner, source) {
            return false
        }
        var copy_ any = GDInstruction_CopyValue(this.Variables.Get(owner, source)); _ = copy_
        if func() bool { _, ok := any(target).(string); return ok }() {
            var path string = func() string { value := any(target); if value == nil { var zero string; return zero }; return value.(string) }(); _ = path
            this.Variables.Set(this.Owner(path), path, copy_)
            return true
        }
        if func() bool { _, ok := any(target).(interface { Get(any) any; Put(any, any) any; Remove(any) any; ContainsKey(any) bool; ContainsValue(any) bool; Size() int; IsEmpty() bool; Clear(); KeySet() Set[any]; EntrySet() Set[any] }); return ok }() && func() bool { _, ok := any(copy_).(interface { Get(any) any; Put(any, any) any; Remove(any) any; ContainsKey(any) bool; ContainsValue(any) bool; Size() int; IsEmpty() bool; Clear(); KeySet() Set[any]; EntrySet() Set[any] }); return ok }() {
            var destination interface { Get(any) any; Put(any, any) any; Remove(any) any; ContainsKey(any) bool; ContainsValue(any) bool; Size() int; IsEmpty() bool; Clear(); KeySet() Set[any]; EntrySet() Set[any] } = func() interface { Get(any) any; Put(any, any) any; Remove(any) any; ContainsKey(any) bool; ContainsValue(any) bool; Size() int; IsEmpty() bool; Clear(); KeySet() Set[any]; EntrySet() Set[any] } { value := any(target); if value == nil { var zero interface { Get(any) any; Put(any, any) any; Remove(any) any; ContainsKey(any) bool; ContainsValue(any) bool; Size() int; IsEmpty() bool; Clear(); KeySet() Set[any]; EntrySet() Set[any] }; return zero }; return value.(interface { Get(any) any; Put(any, any) any; Remove(any) any; ContainsKey(any) bool; ContainsValue(any) bool; Size() int; IsEmpty() bool; Clear(); KeySet() Set[any]; EntrySet() Set[any] }) }(); _ = destination
            destination.Clear()
            Java_MapPutAll(destination, func() interface { Get(any) any; Put(any, any) any; Remove(any) any; ContainsKey(any) bool; ContainsValue(any) bool; Size() int; IsEmpty() bool; Clear(); KeySet() Set[any]; EntrySet() Set[any] } { value := any(copy_); if value == nil { var zero interface { Get(any) any; Put(any, any) any; Remove(any) any; ContainsKey(any) bool; ContainsValue(any) bool; Size() int; IsEmpty() bool; Clear(); KeySet() Set[any]; EntrySet() Set[any] }; return zero }; return value.(interface { Get(any) any; Put(any, any) any; Remove(any) any; ContainsKey(any) bool; ContainsValue(any) bool; Size() int; IsEmpty() bool; Clear(); KeySet() Set[any]; EntrySet() Set[any] }) }())
            return true
        }
        if func() bool { _, ok := any(target).(*ArrayList); return ok }() && func() bool { _, ok := any(copy_).(*ArrayList); return ok }() {
            var destination *ArrayList = func() *ArrayList { value := any(target); if value == nil { var zero *ArrayList; return zero }; return value.(*ArrayList) }(); _ = destination
            destination.Clear()
            destination.AddAll(func() *ArrayList { value := any(copy_); if value == nil { var zero *ArrayList; return zero }; return value.(*ArrayList) }())
            return true
        }
        if reflect.TypeOf(target) == reflect.TypeOf(copy_) && Java_ClassIsArray(reflect.TypeOf(target)) && Array_GetLength(target) == Array_GetLength(copy_) {
            func(src any, from int, dst any, to int, n int) { reflect.Copy(reflect.ValueOf(dst).Slice(to, to+n), reflect.ValueOf(src).Slice(from, from+n)) }(copy_, 0, target, 0, Array_GetLength(copy_))
            return true
        }
        return false
}


// throws Exception
func (this *GDInstruction) Adjusted_1(original float64) float64 {
        return this.Adjusted(original, 2)
}

// Java overloads of GDInstruction.adjusted
func (this *GDInstruction) Adjusted(args ...any) float64 {
    for pass := 0; pass < 2; pass++ {
        if len(args) == 1 && Java_IsArg[float64](args[0], pass) {
            return this.Adjusted_1(Java_Arg[float64](args[0]))
        }
        if len(args) == 2 && Java_IsArg[float64](args[0], pass) && Java_IsArg[int](args[1], pass) {
            return this.Adjusted_2(Java_Arg[float64](args[0]), Java_Arg[int](args[1]))
        }
    }
    panic("No Java overload of GDInstruction.adjusted for the arguments")
}


// throws Exception
func (this *GDInstruction) Adjusted_2(original float64, operator int) float64 {
        var delta float64 = this.N(operator + 1); _ = delta
        switch this.P(operator) {
            case "+":
                return original + delta
            case "-":
                return original - delta
            case "*":
                return original * delta
            case "/":
                return func() float64 { if delta == 0.0 { return original }; return original / delta }()
            case "=":
                return delta
            default:
                panic(errors.New(JavaDesktopString("Audio operator " + this.P(operator))))
        }
    panic("unreachable")
}


// throws Exception
func (this *GDInstruction) AdjustAudioChannel() bool {
        var index int = int(this.N(1)); _ = index
        var channel *Channel = Java_CollectionValue[*Channel]((func() *JavaTypedMap[int, *Channel] { if ("ModPlayingOffsetSoundChannel" == this.Type) || ("SetSoundChannelPitch" == this.Type) || ("SetSoundChannelVolume" == this.Type) { return this.Game.GDGlobals_().SoundChannels }; return this.Game.GDGlobals_().MusicChannels }()).Get(index)); _ = channel
        if channel == nil {
            return false
        }
        if ("ModPitchMusicChannel" == this.Type) || ("SetSoundChannelPitch" == this.Type) {
            GDGlobals_ApplyPitch(channel.Player, this.Adjusted(GDGlobals_Pitch(channel)))
        } else if strings.HasPrefix(this.Type, "ModPlayingOffset") {
            var position float64 = this.Adjusted(float64(channel.Player.GetMediaTime()) / 1000000.0); _ = position
            channel.Player.SetMediaTime(int64((max(0.0, position) * 1000000.0)))
        } else {
            var music *Channel = channel; _ = music
            var volume float64 = max(0.0, min(100.0, this.Adjusted(float64(music.Volume) + music.VolumeFraction))); _ = volume
            var rounded int = int(int64(math.Floor(float64(volume) + 0.5))); _ = rounded
            if rounded != music.Volume {
                music.SetVolume(rounded)
            }
            music.Volume = rounded
            music.VolumeFraction = volume - float64(rounded)
        }
        return true
}


// throws Exception
func (this *GDInstruction) Flag(current bool) bool {
        return func() bool { if ("Toggle" == this.P(1)) { return !current }; return strings.EqualFold(this.P(1), "true") }()
}


// throws Exception
func (this *GDInstruction) Toggle(owner any, path string) {
        this.Variables.Set(owner, path, !Java_Equals(true, this.Variables.Get(owner, path)))
}


// throws Exception
func (this *GDInstruction) Matches(left float64, op int) bool {
        return GDInstructionOperands_Compare(left, this.P(op), this.N(op + 1))
}


// throws Exception
func (this *GDInstruction) ReadStructure(destination any, source *JSONObject) {
        for key := range Java_DesktopRange[any](Java_JSONObjectKeys(source)) { _ = key;
            var child string = JavaDesktopString(key); _ = child
            var value any = source.Get(child); _ = value
            if func() bool { _, ok := any(value).(*JSONObject); return ok }() && this.Variables.Has(destination, child) {
                var nested any = this.Variables.Get(destination, child); _ = nested
                if !(func() bool { _, ok := any(nested).(string); return ok }()) && !(Java_IsNumber(nested)) && !(func() bool { _, ok := any(nested).(bool); return ok }()) {
                    this.ReadStructure(nested, func() *JSONObject { value := any(value); if value == nil { var zero *JSONObject; return zero }; return value.(*JSONObject) }())
                    continue
                }
            }
            this.Variables.Set(destination, child, this.JsonValue(value))
        }
}


// throws Exception
func (this *GDInstruction) JsonValue(item any) any {
        if item == (*JSONObject_NULL_Access()) {
            return ""
        }
        if func() bool { _, ok := any(item).(*JSONObject); return ok }() {
            var structure *JavaTypedMap[string, any] = NewJavaTypedMap[string, any](); _ = structure
            this.ReadStructure(structure, func() *JSONObject { value := any(item); if value == nil { var zero *JSONObject; return zero }; return value.(*JSONObject) }())
            return structure
        }
        if func() bool { _, ok := any(item).(*JSONArray); return ok }() {
            var array *JSONArray = func() *JSONArray { value := any(item); if value == nil { var zero *JSONArray; return zero }; return value.(*JSONArray) }(); _ = array
            var values []any = make([]any, array.Length()); _ = values
            for i := int(0); i < array.Length(); i++ {
                values[i] = this.JsonValue(array.Get(i))
            }
            return values
        }
        return item
}


// throws Exception
func (this *GDInstruction) FollowGroup() bool {
        JavaDesktopDynamic[IGDInstructionOperands](this).Collect(this.P(1), this.Selection)
        if this.Selection.IsEmpty() {
            return false
        }
        var layerName string = Java_CollectionValue[IGDGameLayer](this.Selection.Get(0)).GDGameLayer_().GdObject.GDObject_().GdLayerName; _ = layerName
        var left float64 = float64(Double_POSITIVE_INFINITY); _ = left
        var top float64 = float64(Double_POSITIVE_INFINITY); _ = top
        var right float64 = float64(Double_NEGATIVE_INFINITY); _ = right
        var bottom float64 = float64(Double_NEGATIVE_INFINITY); _ = bottom
        for layer := range Java_DesktopRange[IGDGameLayer](this.Selection) { _ = layer;
            if layer.IsDestroyed() {
                continue
            }
            var anyType IGDObject = layer.GDGameLayer_().GdObject; _ = anyType
            left = min(left, GDInstructionOperands_Property(anyType, "BoundingBoxLeft"))
            top = min(top, GDInstructionOperands_Property(anyType, "BoundingBoxTop"))
            right = max(right, GDInstructionOperands_Property(anyType, "BoundingBoxRight"))
            bottom = max(bottom, GDInstructionOperands_Property(anyType, "BoundingBoxBottom"))
        }
        if !Double_IsFinite(left) {
            return false
        }
        var width float64 = right - left + 2.0 * this.N(2); _ = width
        var height float64 = bottom - top + 2.0 * this.N(3); _ = height
        var wrapper bool = (this.Type == "FollowObjectsWithCamera::FollowObjectsWithCamera"); _ = wrapper
        var maximum float64 = this.N(func() int { if wrapper { return 5 }; return 4 }()); _ = maximum
        var speed float64 = this.N(func() int { if wrapper { return 8 }; return 5 }()); _ = speed
        var ratio float64 = func() float64 { if speed > 0.0 { return speed }; return 0.05 }(); _ = ratio
        var screenWidth int = this.Util.SceneWindowWidth(); _ = screenWidth
        var screenHeight int = this.Util.SceneWindowHeight(); _ = screenHeight
        var targetZoom float64 = min(func() float64 { if maximum == 0.0 { return 1.0 }; return maximum }(), min(float64(screenWidth) / max(1.0, width), float64(screenHeight) / max(1.0, height))); _ = targetZoom
        this.Variables.Set(this.Scene, "__FollowObjects.CameraWidth", width)
        this.Variables.Set(this.Scene, "__FollowObjects.CameraHeight", height)
        this.Variables.Set(this.Scene, "__FollowObjects.CameraZoom", targetZoom)
        this.State.EaseView(layerName, (left + right - float64(screenWidth)) / 2.0, (top + bottom - float64(screenHeight)) / 2.0, targetZoom, ratio)
        return true
}


// throws Exception
func (this *GDInstruction) CopyView() bool {
        var source string = this.S(1); _ = source
        var destination string = this.S(3); _ = destination
        var left int = func() int { if this.CopySetting(5) { return this.State.CameraLeft(source) }; return this.State.CameraLeft(destination) }(); _ = left
        var top int = func() int { if this.CopySetting(6) { return this.State.CameraTop(source) }; return this.State.CameraTop(destination) }(); _ = top
        this.State.CenterWorldView(destination, left, top)
        if this.CopySetting(7) {
            this.State.SetCameraZoom(destination, this.State.CameraZoom(source))
        }
        if this.CopySetting(8) {
            this.State.CameraAngles.Put(destination, this.State.CameraAngles.GetOrDefault(source, 0.0))
        }
        return true
}


func (this *GDInstruction) CopySetting(index int) bool {
        var flag string = this.P(index); _ = flag
        return (len(flag) == 0) || strings.EqualFold("yes", flag) || strings.EqualFold("true", flag) || strings.EqualFold("oui", flag)
}


// throws Exception
func (this *GDInstruction) Travel(index int, picked []IGDGameLayer) bool {
        JavaDesktopDynamic[IGDInstructionOperands](this).Collect(this.P(1), this.Selection)
        if this.Selection.IsEmpty() {
            return false
        }
        for this.Selected = 0; this.Selected < this.Selection.Size(); this.Selected++ {
            var actor IGDGameLayer = func() IGDGameLayer { value := any(this.Selection.Get(this.Selected)); if value == nil { var zero IGDGameLayer; return zero }; return value.(IGDGameLayer) }(); _ = actor
            if index >= 0 && index != this.Selected {
                continue
            }
            if len(picked) > 0 && actor != this.SourceLayerForTravel(picked) {
                continue
            }
            if this.State.Paths.Speed(actor) > 0.0 || this.State.Paths.Found(actor) {
                continue
            }
            var minimum int = int(max(this.N(3), -(this.N(3)))); _ = minimum
            var maximum int = int(max(this.N(4), -(this.N(4)))); _ = maximum
            var distance int = this.Util.RandomInRange(func() int { if minimum == 0 { return 100 }; return minimum }(), func() int { if maximum == 0 { return 200 }; return maximum }()); _ = distance
            var spread int = int((180.0 * (1.0 - this.N(6)))); _ = spread
            var direction float64 = (float64(this.N(5) + float64(this.Util.RandomInRange(-spread, spread))) * math.Pi / 180); _ = direction
            this.State.Paths.Destination(actor, actor.GetXP() + int(int64(math.Floor(float64(float64(distance) * math.Cos(float64(direction))) + 0.5))), actor.GetYP() + int(int64(math.Floor(float64(float64(distance) * math.Sin(float64(direction))) + 0.5))))
        }
        return true
}


func (this *GDInstruction) SourceLayerForTravel(picked []IGDGameLayer) IGDGameLayer {
        for layer := range Java_DesktopRange[IGDGameLayer](picked) { _ = layer;
            if layer != nil && this.Selection.Contains(layer) {
                return layer
            }
        }
        return Java_CollectionValue[IGDGameLayer](this.Selection.Get(this.Selected))
}


func (this *GDInstruction) WithSceneCondition(node IGDNode, count int) *GDInstruction {
node = JavaDesktopDynamic(node)

        this.BehaviorExpressions.Put(this.Type, node)
        this.SceneConditionArguments = count
        return this
}


// throws Exception
func (this *GDInstruction) EvaluateSceneCondition(index int, picked []IGDGameLayer) bool {
        var node IGDNode = Java_CollectionValue[IGDNode](this.BehaviorExpressions.Get(this.Type)); _ = node
        if this.SceneConditionArguments == 0 {
            node.ProcessExtensionParams(make([]any, 1), make([]int, 1), make([]int64, 1), make([]float32, 1))
            return this.Inverted != Java_Equals(true, node.GetReturnValue())
        }
        JavaDesktopDynamic[IGDInstructionOperands](this).Collect(this.P(1), this.Selection)
        for i := int(0); i < this.Selection.Size(); i++ {
            var layer IGDGameLayer = func() IGDGameLayer { value := any(this.Selection.Get(i)); if value == nil { var zero IGDGameLayer; return zero }; return value.(IGDGameLayer) }(); _ = layer
            if index >= 0 && (int32(index) != int32(i)) {
                continue
            }
            if len(picked) > 0 && this.SourceLayer(this.Selection) != layer {
                continue
            }
            node.ProcessExtensionParams([]any{"", layer}, make([]int, 2), make([]int64, 2), make([]float32, 2))
            if Java_Equals(true, node.GetReturnValue()) {
                return !this.Inverted
            }
        }
        return this.Inverted
}


func (this *GDInstruction) WithSettingsClient(client AbeClientInformationInterface) *GDInstruction {
client = JavaDesktopDynamic(client)

        this.State.Dialogs.Bind(client)
        return this
}


func (this *GDInstruction) WithFloatingLabel(distance float64, seconds float64) *GDInstruction {
        this.NoticeDistance = distance
        this.NoticeSeconds = seconds
        return this
}


func (this *GDInstruction) AfterDirectoryCreation(result string) *GDInstruction {
        this.DirectoryResult = result
        return this
}


// throws Exception
func (this *GDInstruction) Transition(start bool) bool {
        JavaDesktopDynamic[IGDInstructionOperands](this).Collect(this.P(0), this.Selection)
        var matched bool = false; _ = matched
        for layer := range Java_DesktopRange[IGDGameLayer](this.Selection) { _ = layer;
            if layer.IsDestroyed() {
                continue
            }
            if !start {
                matched = matched || (len(layer.GDGameLayer_().Transition) != 0 && layer.GDGameLayer_().Transition[0].Ended())
            } else if len(layer.GDGameLayer_().Transition) == 0 || layer.GDGameLayer_().Transition[0].Ended() {
                var color string = this.S(2); _ = color
                layer.GDGameLayer_().Transition = []*GDFlashTransition{NewGDFlashTransition(this.State, func() int { if (len(color) == 0) { return 0 }; return GDRichText_Rgb(color) }(), this.N(3), this.S(4), this.S(5), func() int { if (len(this.P(6)) == 0) { return 255 }; return int(this.N(6)) }())}
                matched = true
            }
        }
        return this.Inverted != matched
}


// throws Exception
func (this *GDInstruction) DialogueBox() bool {
        JavaDesktopDynamic[IGDInstructionOperands](this).Collect(this.P(0), this.Selection)
        var operation string = this.Type[strings.LastIndex(this.Type, string("::")) + 2:]; _ = operation
        var frame int64 = this.State.FrameIndex(); _ = frame
        var matches bool = false; _ = matches
        for layer := range Java_DesktopRange[IGDGameLayer](this.Selection) { _ = layer;
            var box *GDDialogueBox = layer.GDGameLayer_().DialogueBox; _ = box
            if box == (*GDDialogueBox_EMPTY_Access()) {
                continue
            }
            box.Input(this.State, layer)
            switch operation {
                case "IsOpen":
                    matches = matches || (box.IsOpen())
                    continue
                case "IsTyping":
                    matches = matches || (box.Typing())
                    continue
                case "IsWaitingForChoice":
                    matches = matches || (box.Waiting())
                    continue
                case "WasFinished":
                    matches = matches || (box.Finished(frame))
                    continue
                case "HasJustAdvanced":
                    matches = matches || (box.Advanced(frame))
                    continue
                case "WasTypedCharacter":
                    matches = matches || (box.Typed(frame))
                    continue
                case "WasChoicePicked":
                    matches = matches || (box.Chose(frame))
                    continue
                case "IsChoicePicked":
                    matches = matches || (box.Chose(frame) && (box.Picked(frame) == this.S(1)))
                    continue
                case "Open":
                    box.Open(this.State)
                    break
                case "Close":
                    box.Close(this.State)
                    break
                case "Clear":
                    box.Clear()
                    break
                case "SkipTyping":
                    box.Skip()
                    break
                case "Advance":
                    box.Advance(this.State)
                    break
                case "AddLine", "ShowLine":
                    box.AddLine(this.State, this.S(1), this.S(2), this.S(3), (operation == "ShowLine"))
                    break
                case "AddChoice":
                    box.AddChoice(this.S(1), this.S(2))
                    break
                case "SetTypingSpeed":
                    box.SetSpeed(this.N(1))
                    break
                case "SetShouldPauseGame":
                    box.SetPause(this.State, strings.EqualFold("yes", this.P(1)) || strings.EqualFold(this.P(1), "true"))
                    break
                case "SetShouldShowPortrait":
                    box.SetPortrait(strings.EqualFold("yes", this.P(1)) || strings.EqualFold(this.P(1), "true"))
                    break
                default:
                    return false
            }
            matches = true
        }
        return this.Inverted != matches
}


func (this *GDInstruction) WithGamepadTester(controls [][]string, width int, height int, sceneWidth int, sceneHeight int) *GDInstruction {
        this.TesterControls = controls
        this.TesterWidth = width
        this.TesterHeight = height
        this.TesterSceneWidth = sceneWidth
        this.TesterSceneHeight = sceneHeight
        return this
}


// throws Exception
func (this *GDInstruction) WeaponHud() bool {
        JavaDesktopDynamic[IGDInstructionOperands](this).Collect(this.P(0), this.Selection)
        var operation string = this.Type[strings.LastIndex(this.Type, string("::")) + 2:]; _ = operation
        var matched bool = false; _ = matched
        for layer := range Java_DesktopRange[IGDGameLayer](this.Selection) { _ = layer;
            var hud *GDWeaponHud = layer.GDGameLayer_().WeaponHud; _ = hud
            if hud == (*GDWeaponHud_EMPTY_Access()) {
                continue
            }
            switch operation {
                case "WasWeaponChanged":
                    matched = matched || (hud.Changed(this.State, layer))
                    continue
                case "SetSlot":
                    hud.SetSlot(int(this.N(1)), this.S(3), int(this.N(5)), int(this.N(6)), int(this.N(7)), ("yes" == this.P(8)) || strings.EqualFold(this.P(8), "true"))
                    break
                case "SelectSlot":
                    hud.Select(int(this.N(1)), this.State.FrameIndex())
                    break
                case "SetAmmo":
                    hud.Ammo(int(this.N(1)), int(this.N(2)), int(this.N(3)))
                    break
                case "SetReloadTimeLeft":
                    hud.Reload(this.N(1), this.N(2))
                    break
                case "TriggerFireFlash", "TriggerEmptyFlash":
                    hud.Flash(time.Now().UnixMilli(), (operation == "TriggerEmptyFlash"))
                    break
                default:
                    return false
            }
            matched = true
        }
        return this.Inverted != matched
}


// throws Exception
func (this *GDInstruction) UpgradePicker() bool {
        JavaDesktopDynamic[IGDInstructionOperands](this).Collect(this.P(0), this.Selection)
        var operation string = this.Type[strings.LastIndex(this.Type, string("::")) + 2:]; _ = operation
        var frame int64 = this.State.FrameIndex(); _ = frame
        var matches bool = false; _ = matches
        for layer := range Java_DesktopRange[IGDGameLayer](this.Selection) { _ = layer;
            var picker *GDUpgradePicker = layer.GDGameLayer_().UpgradePicker; _ = picker
            if picker == (*GDUpgradePicker_EMPTY_Access()) {
                continue
            }
            picker.Input(this.State, layer)
            switch operation {
                case "IsOpen":
                    matches = matches || (picker.IsOpen())
                    continue
                case "WasCardPicked":
                    matches = matches || (picker.WasPicked(frame))
                    continue
                case "IsCardPicked":
                    matches = matches || (picker.Picked(frame, this.S(1)))
                    continue
                case "WasRerolled":
                    matches = matches || (picker.Rerolled(frame))
                    continue
                case "Clear":
                    picker.Clear()
                    break
                case "AddCard":
                    picker.Add(this.S(1), this.S(2), this.S(3), this.S(4), this.S(5), this.S(6), this.S(7))
                    break
                case "SetTitle":
                    picker.Title = this.S(1)
                    break
                case "SetSubtitle":
                    picker.Subtitle = this.S(1)
                    break
                case "SetRerollText":
                    picker.RerollText = this.S(1)
                    break
                case "SetRerollCount":
                    picker.Rerolls = max(0, int(this.N(1)))
                    break
                case "Open":
                    picker.Open(this.State)
                    break
                case "Close":
                    picker.Close(this.State)
                    break
                default:
                    return false
            }
            matches = true
        }
        return this.Inverted != matches
}


// throws Exception
func (this *GDInstruction) Inventory() bool {
        JavaDesktopDynamic[IGDInstructionOperands](this).Collect(this.P(0), this.Selection)
        var op string = this.Type[strings.LastIndex(this.Type, string("::")) + 2:]; _ = op
        var matched bool = false; _ = matched
        for layer := range Java_DesktopRange[IGDGameLayer](this.Selection) { _ = layer;
            var shop *GDShopDialog = layer.GDGameLayer_().Shop; _ = shop
            if shop == (*GDShopDialog_EMPTY_Access()) {
                continue
            }
            shop.Input(this.State, layer)
            switch op {
                case "IsOpen":
                    matched = matched || (layer.IsVisible())
                    continue
                case "IsItemBought":
                    matched = matched || (!(len(shop.Bought()) == 0))
                    continue
                case "WasItemBought":
                    matched = matched || ((shop.Bought() == this.S(1)))
                    continue
                case "IsPurchaseFailed":
                    matched = matched || (!(len(shop.Failure()) == 0))
                    continue
                case "WasClosed":
                    matched = matched || (shop.Closed(this.State.FrameIndex()))
                    continue
                case "IsItemLocked":
                    matched = matched || (shop.Known(this.S(1)) && shop.Item(this.S(1)).Locked)
                    continue
                case "Open":
                    shop.Open(layer, this.State.FrameIndex())
                    break
                case "Amount":
                    matched = matched || (this.Matches(float64(shop.Amount().(int)), 1))
                    continue
                case "SetAmount":
                    shop.Amount(int(this.Adjusted(float64(shop.Amount().(int)), 1)))
                    break
                case "SetAmountInstantly":
                    shop.Amount(int(this.N(1)))
                    break
                case "SetMoney":
                    shop.Money(this.S(1), int(this.N(2)))
                    break
                case "AddItem":
                    shop.Add(this.S(1), this.S(2), this.S(3), int(this.N(4)), this.S(5), this.S(6))
                    break
                case "AddItemsFromVariable":
                    var source string = this.P(1); _ = source
                    var values any = this.Variables.Get(this.Owner(source), source); _ = values
                    for i := int(0); this.Variables.Has(values, JavaDesktopString(i)); i++ {
                        var row any = this.Variables.Get(values, JavaDesktopString(i)); _ = row
                        shop.Add(JavaDesktopString(this.Variables.Get(row, "Id")), JavaDesktopString(this.Variables.Get(row, "Title")), JavaDesktopString(this.Variables.Get(row, "Description")), int(this.NumericVariable(row, "Price")), JavaDesktopString(this.Variables.Get(row, "Icon")), JavaDesktopString(this.Variables.Get(row, "Category")))
                    }
                    break
                case "SaveToVariable", "LoadFromVariable":
                    var path string = this.P(1) + ".ShopInventory"; _ = path
                    if ("SaveToVariable" == op) {
                        this.Variables.Set(this.Owner(path), path, shop.Save())
                    } else if this.Variables.Has(this.Owner(path), path) {
                        shop.Load(JavaDesktopString(this.Variables.Get(this.Owner(path), path)))
                    }
                    break
                default:
                    var id string = this.S(1); _ = id
                    if !shop.Known(id) {
                        continue
                    }
                    var item *GDShopDialog_Item = shop.Item(id); _ = item
                    switch op {
                        case "SetItemMaxLevel":
                            item.Max = max(0, int(this.N(2)))
                            break
                        case "SetItemLevel":
                            item.Level = max(0, int(this.N(2)))
                            break
                        case "SetItemPriceMultiplier":
                            item.Multiplier = max(0.0, this.N(2))
                            break
                        case "SetItemCurrency":
                            item.Currency = this.S(2)
                            break
                        case "SetItemCanBeEquipped":
                            item.Equip = ("yes" == this.P(2)) || strings.EqualFold(this.P(2), "true")
                            break
                        case "EquipItem":
                            shop.Equip(item)
                            break
                        case "LockItem":
                            item.Locked = ("yes" == this.P(2)) || strings.EqualFold(this.P(2), "true")
                            item.LockReason = this.S(3)
                            break
                        default:
                            return false
                    }
                    break
            }
            matched = true
        }
        return this.Inverted != matched
}


// throws Exception
func (this *GDInstruction) Dialog() bool {
        if (this.Type == "SettingsDialog::IsToggleOn") {
            return this.Inverted != (this.State.Dialogs.Number(this.S(1)) >= 0.5)
        }
        if (this.Type == "SettingsDialog::ChoiceValue") {
            return this.Inverted != GDInstructionOperands_Compare(float64(strings.Compare(this.State.Dialogs.Label(this.S(3)), this.S(2))), this.P(1), 0.0)
        }
        JavaDesktopDynamic[IGDInstructionOperands](this).Collect(this.P(0), this.Selection)
        var operation string = this.Type[strings.LastIndex(this.Type, string("::")) + 2:]; _ = operation
        var matched bool = false; _ = matched
        for layer := range Java_DesktopRange[IGDGameLayer](this.Selection) { _ = layer;
            var dialog *GDSettingsDialog = layer.GDGameLayer_().Dialog; _ = dialog
            if dialog == (*GDSettingsDialog_EMPTY_Access()) {
                continue
            }
            dialog.Input(this.State, layer)
            switch operation {
                case "AddSlider":
                    dialog.Slider(this.State, this.S(1), this.S(2), this.N(3), this.N(4), this.N(5), this.N(6), this.S(7), this.S(8))
                    break
                case "AddChoice":
                    dialog.Choice(this.State, this.S(1), this.S(2), this.S(3), int(this.N(4)), this.S(5))
                    break
                case "AddToggle":
                    dialog.Toggle(this.State, this.S(1), this.S(2), strings.EqualFold("yes", this.P(3)) || strings.EqualFold(this.P(3), "true"), this.S(4))
                    break
                case "SetDescription":
                    dialog.Describe(this.S(1), this.S(2))
                    break
                case "Open":
                    dialog.Open(this.State, layer)
                    break
                case "IsOpen":
                    matched = matched || (layer.IsVisible())
                    continue
                case "WasClosed":
                    matched = matched || (dialog.WasClosed(this.State.FrameIndex()))
                    continue
                case "WasAnySettingChanged":
                    matched = matched || (dialog.Changed(this.State.FrameIndex()))
                    continue
                case "IsSelectionMoved":
                    matched = matched || (dialog.Moved(this.State.FrameIndex()))
                    continue
                case "IsButtonClicked":
                    matched = matched || (dialog.Clicked(this.S(1)))
                    continue
                default:
                    return false
            }
            matched = true
        }
        return this.Inverted != matched
}


func (this *GDInstruction) WithAbsorptionSlots(source int, target int) *GDInstruction {
        this.AbsorptionSource = source
        this.AbsorptionTarget = target
        return this
}


// throws Exception
func (this *GDInstruction) Execute_2(index int, picked []IGDGameLayer) bool {
        this.Context = picked
        this.Selection.Clear()
        this.Selected = 0
        if !(len(this.DirectoryResult) == 0) && !(GDDirectories_OK == this.Variables.Get(this.Scene, this.DirectoryResult)) {
            return false
        }
        if (this.Type == "Absorbus::PlaceImage") || (this.Type == "Absorbus::RemoveWithImage") || (this.Type == "Absorbus::Absorb") || (this.Type == "Absorbus::AreGoingNearer") {
            return this.Inverted != GDAbsorbus_Execute(this, this.Type, picked, this.AbsorptionSource, this.AbsorptionTarget)
        }
        if strings.HasPrefix(this.Type, "JointConnector::") {
            return GDJointConnector_Execute(this, this.Type, picked, index)
        }
        if (this.Type == "DungeonGenerator::GenerateDungeonRooms") || (this.Type == "DungeonGenerator::GenerateDungeonCave") {
            return GDDungeonGenerator_Generate(this, strings.HasSuffix(this.Type, "Cave"), this.NamedObjects, this.DungeonImages)
        }
        if (this.Type == "DungeonGenerator::IsRoomEntrance") {
            JavaDesktopDynamic[IGDInstructionOperands](this).Collect(this.P(1), this.Selection)
            return this.Inverted != (!this.Selection.IsEmpty() && this.NumericVariable(this.SourceLayer(this.Selection).GDGameLayer_().GdObject, "__DungeonGenerator.IsRoomEntrance") != 0.0)
        }
        if strings.HasPrefix(this.Type, "DialogueTree::") {
            return this.Inverted != this.State.Dialogue.Execute(this, this.Type[len("DialogueTree::"):], this.State.FrameIndex())
        }
        if strings.HasPrefix(this.Type, "BoidsMovement::BoidsMovement::") {
            var operation string = this.Type[strings.LastIndex(this.Type, string("::")) + 2:]; _ = operation
            if ("MoveToObject" == operation) {
                JavaDesktopDynamic[IGDInstructionOperands](this).Collect(this.P(2), this.Selection)
                if this.Selection.IsEmpty() {
                    return false
                }
                var target IGDGameLayer = func() IGDGameLayer { value := any(this.Selection.Get(0)); if value == nil { var zero IGDGameLayer; return zero }; return value.(IGDGameLayer) }(); _ = target
                JavaDesktopDynamic[IGDInstructionOperands](this).Collect(this.P(0), this.Selection)
                var weight float64 = this.N(3); _ = weight
                for bird := range Java_DesktopRange[IGDGameLayer](this.Selection) { _ = bird;
                    this.State.Flock.Seek(bird, target, weight)
                }
            } else if ("MoveToPosition" == operation) {
                var x float64 = this.N(2); _ = x
                var y float64 = this.N(3); _ = y
                var weight float64 = this.N(4); _ = weight
                JavaDesktopDynamic[IGDInstructionOperands](this).Collect(this.P(0), this.Selection)
                for bird := range Java_DesktopRange[IGDGameLayer](this.Selection) { _ = bird;
                    this.State.Flock.Seek(bird, x, y, weight)
                }
            } else if ("AvoidObject" == operation) {
                var radius float64 = this.N(3); _ = radius
                var weight float64 = this.N(4); _ = weight
                var obstacles *ArrayList = NewArrayList(); _ = obstacles
                JavaDesktopDynamic[IGDInstructionOperands](this).Collect(this.P(2), obstacles)
                JavaDesktopDynamic[IGDInstructionOperands](this).Collect(this.P(0), this.Selection)
                for bird := range Java_DesktopRange[IGDGameLayer](this.Selection) { _ = bird;
                    for obstacle := range Java_DesktopRange[IGDGameLayer](obstacles) { _ = obstacle;
                        if bird != obstacle {
                            this.State.Flock.Avoid(bird, float64(obstacle.GDGameLayer_().GdObject.CenterX()), float64(obstacle.GDGameLayer_().GdObject.CenterY()), radius, weight)
                        }
                    }
                }
            } else if strings.HasPrefix(operation, "Set") {
                JavaDesktopDynamic[IGDInstructionOperands](this).Collect(this.P(0), this.Selection)
                var key string = operation[3:]; _ = key
                var value float64 = this.N(2); _ = value
                for bird := range Java_DesktopRange[IGDGameLayer](this.Selection) { _ = bird;
                    this.State.Flock.Set(bird, key, value)
                }
            }
            return true
        }
        if (this.Type == "GameOverDialog::GameOverDialog::SetScore") || (this.Type == "GameOverDialog::GameOverDialog::IsRetryClicked") {
            JavaDesktopDynamic[IGDInstructionOperands](this).Collect(this.P(0), this.Selection)
            var accepted bool = false; _ = accepted
            for dialogLayer := range Java_DesktopRange[IGDGameLayer](this.Selection) { _ = dialogLayer;
                var gameOver *GDGameOverDialog = dialogLayer.GDGameLayer_().GameOverDialog; _ = gameOver
                if gameOver == (*GDGameOverDialog_EMPTY_Access()) {
                    continue
                }
                if strings.HasSuffix(this.Type, "::SetScore") {
                    gameOver.SetScore(int(this.N(1)))
                    accepted = true
                } else {
                    accepted = accepted || (gameOver.RetryClicked(this.State, dialogLayer))
                }
            }
            return this.Inverted != accepted
        }
        if this.State.Quests.Enabled && (strings.HasPrefix(this.Type, "InventoryUI::") || strings.HasPrefix(this.Type, "Objectives::") || strings.HasPrefix(this.Type, "ObjectiveMarker::") || strings.HasPrefix(this.Type, "PauseMenu::PauseDialog::") || (this.Type == "Inventories::SetItemCount") || (this.Type == "Inventories::SetIsItemEquipped") || (this.Type == "Inventories::RemoveItem")) {
            return this.Inverted != this.State.Quests.Process(this, this.Type)
        }
        if strings.HasPrefix(this.Type, "CharacterSelector::CharacterSelector::") {
            JavaDesktopDynamic[IGDInstructionOperands](this).Collect(this.P(0), this.Selection)
            var operation string = this.Type[strings.LastIndex(this.Type, string("::")) + 2:]; _ = operation
            var matched bool = false; _ = matched
            for layer := range Java_DesktopRange[IGDGameLayer](this.Selection) { _ = layer;
                if layer.GDGameLayer_().CharacterSelector != (*GDCharacterSelector_EMPTY_Access()) {
                    matched = matched || (layer.GDGameLayer_().CharacterSelector.Process(this, layer, operation))
                }
            }
            return this.Inverted != matched
        }
        if strings.HasPrefix(this.Type, "WeaponHUD::WeaponHUD::") {
            return this.WeaponHud()
        }
        if strings.HasPrefix(this.Type, "UpgradePicker::UpgradePicker::") {
            return this.UpgradePicker()
        }
        if strings.HasPrefix(this.Type, "DialogueBox::DialogueBox::") {
            return this.DialogueBox()
        }
        if (this.Type == "FlashTransitionPainter::FlashTransitionPainter::PaintEffect") {
            return this.Transition(true)
        }
        if (this.Type == "FlashTransitionPainter::FlashTransitionPainter::PaintEffectIsEnd") {
            return this.Transition(false)
        }
        if strings.HasPrefix(this.Type, "Shop::ShopDialog::") || strings.HasPrefix(this.Type, "Shop::CurrencyCounter::") {
            return this.Inventory()
        }
        if (this.Type == "FloatingText::FloatingText::SetText") {
            JavaDesktopDynamic[IGDInstructionOperands](this).Collect(this.P(0), this.Selection)
            if this.Selection.IsEmpty() {
                return false
            }
            var label IGDGameLayer = func() IGDGameLayer { value := any(this.Selection.Get(this.Selection.Size() - 1)); if value == nil { var zero IGDGameLayer; return zero }; return value.(IGDGameLayer) }(); _ = label
            label.GDGameLayer_().FloatingLabel = this.S(2)
            this.State.Tweens.Start(label, "Notice", false, float64(label.GetYP()) - this.NoticeDistance, "easeOutQuad", this.State.SceneTime(), int64((1000.0 * this.NoticeSeconds)), true)
            return true
        }
        if strings.HasPrefix(this.Type, "SettingsDialog::") || strings.HasPrefix(this.Type, "PauseMenu::PauseDialog::") {
            return this.Dialog()
        }
        if strings.HasPrefix(this.Type, "TitleMenu::TitleMenu::") {
            var name string = this.P(0); _ = name
            JavaDesktopDynamic[IGDInstructionOperands](this).Collect(name, this.Selection)
            var check bool = strings.HasSuffix(this.Type, "::WasAnyButtonClicked"); _ = check
            var clicked bool = false; _ = clicked
            for layer := range Java_DesktopRange[IGDGameLayer](this.Selection) { _ = layer;
                var menu *GDTitleMenu = layer.GDGameLayer_().TitleMenu; _ = menu
                if menu == (*GDTitleMenu_EMPTY_Access()) {
                    continue
                }
                if check && menu.Input(this.State, layer) {
                    this.State.TitleClicks.Put(name, menu.Clicked())
                    clicked = true
                } else if strings.HasSuffix(this.Type, "::SetButtonEnabled") {
                    menu.Enable(this.S(1), strings.EqualFold("yes", this.P(2)) || strings.EqualFold("true", this.P(2)))
                } else if strings.HasSuffix(this.Type, "::ShowMenu") || strings.HasSuffix(this.Type, "::HideMenu") {
                    menu.Show(layer, strings.HasSuffix(this.Type, "::ShowMenu"))
                }
            }
            if check && !clicked {
                this.State.TitleClicks.Hashtable.Remove(name)
            }
            return !check || this.Inverted != clicked
        }
        if len(this.ChoiceBounds) > 0 {
            JavaDesktopDynamic[IGDInstructionOperands](this).Collect(this.ChoiceName, this.Selection)
            for choice := range Java_DesktopRange[IGDGameLayer](this.Selection) { _ = choice;
                if this.State.ChoiceClicked(choice, this.ChoiceBounds) {
                    return !this.Inverted
                }
            }
            return this.Inverted
        }
        if ("RTSUnitSelection::IsSelected" == this.Type) || ("RTSUnitSelection::IsPreSelected" == this.Type) {
            JavaDesktopDynamic[IGDInstructionOperands](this).Collect(this.P(1), this.Selection)
            var pending bool = strings.HasSuffix(this.Type, "::IsPreSelected"); _ = pending
            for unit := range Java_DesktopRange[IGDGameLayer](picked) { _ = unit;
                if unit != nil && this.Selection.Contains(unit) {
                    return this.Inverted != this.State.UnitSelection.Contains(unit, pending)
                }
            }
            for i := int(0); i < this.Selection.Size(); i++ {
                var candidate IGDGameLayer = func() IGDGameLayer { value := any(this.Selection.Get(i)); if value == nil { var zero IGDGameLayer; return zero }; return value.(IGDGameLayer) }(); _ = candidate
                if index >= 0 && (int32(i) != int32(index)) {
                    continue
                }
                if this.Inverted != this.State.UnitSelection.Contains(candidate, pending) {
                    return true
                }
            }
            return false
        }
        if (this.Type == "TileMapTools::TileIdAtObject") {
            return this.GridCell()
        }
        if this.SceneConditionArguments >= 0 {
            return this.EvaluateSceneCondition(index, picked)
        }
        var name string = this.P(0); _ = name
        switch this.Type {
            case "ObjectSlicer::SliceObjectIntoPieces":
                return this.SliceObjects(picked)
            case "CreateByName":
                {
                    var requested string = this.S(2); _ = requested
                    if !this.NamedObjects.ContainsKey(requested) {
                        return false
                    }
                    var created IGDGameLayer = this.NamedObjects.Get(requested).Create(this.State, int(this.N(3)), int(this.N(4)), this.S(5)); _ = created
                    this.Pick(picked, created)
                    return true
                }
            fallthrough
            case "TileMapTools::SnapOnTile", "TileMapTools::SetTileIdAtObject", "TileMapTools::RemoveTileAtObject":
                return this.GridCell()
            case "RTSUnitSelection::RTSUnitSelection":
                {
                    if len(this.SelectionBoxes) == 0 {
                        return false
                    }
                    var boxes *GDExtensionObjectList = this.SelectionBoxes[0]; _ = boxes
                    if boxes.Instances.Size() == 0 {
                        boxes.Create(this.State, 0, 0, this.S(3))
                    }
                    var painter IGDGameLayer = func() IGDGameLayer { value := any(boxes.Instances.Get(0)); if value == nil { var zero IGDGameLayer; return zero }; return value.(IGDGameLayer) }(); _ = painter
                    painter.GDGameLayer_().GdObject.GDObject_().ZOrder = int(this.N(4))
                    painter.SetPosition(painter.GetXP(), painter.GetYP(), painter.GDGameLayer_().GdObject.GDObject_().ZOrder)
                    this.State.UpdateDepth(painter)
                    JavaDesktopDynamic[IGDInstructionOperands](this).Collect(this.P(1), this.Selection)
                    this.State.UnitSelection.Update(this.State, this.Selection, painter, this.Util.MouseX(), this.Util.MouseY(), this.P(7), this.P(5), this.P(6), this.BoxColor)
                    return true
                }
            fallthrough
            case "RoomBasedCameraMovement::ActiveRoomChanged":
                return this.Inverted != this.State.RoomCamera.Changed
            case "RoomBasedCameraMovement::IsCameraMoving":
                return this.Inverted != this.State.RoomCamera.Moving
            case "RoomBasedCameraMovement::IsCameraZooming":
                return this.Inverted != this.State.RoomCamera.Zooming
            case "RoomBasedCameraMovement::MoveCameraToActiveRoom":
                {
                    JavaDesktopDynamic[IGDInstructionOperands](this).Collect(this.P(1), this.Selection)
                    var triggers *ArrayList = NewArrayList(); _ = triggers
                    JavaDesktopDynamic[IGDInstructionOperands](this).Collect(this.P(2), triggers)
                    if triggers.IsEmpty() {
                        return false
                    }
                    this.State.RoomCamera.Follow(this.State, this.Selection, Java_CollectionValue[IGDGameLayer](triggers.Get(0)).GDGameLayer_().GdObject, this.S(3), this.N(4), this.N(5), this.N(6), this.N(7), this.Util.SceneWindowWidth(), this.Util.SceneWindowHeight())
                    return true
                }
            fallthrough
            case "Noise::Create":
                this.State.NoiseFrequencies.PutIfAbsent(this.S(1), 1.0)
                return true
            case "Noise::SetSeed":
                this.State.Noise.SetSeed(int(this.N(1)))
                return true
            case "Noise::SetFrequency":
                this.State.NoiseFrequencies.Put(this.S(2), this.N(1))
                return true
            case "Noise::SetOctaves":
                this.State.NoiseOctaves.Put(this.S(2), max(1, int(this.N(1))))
                return true
            case "Noise::SetPersistence":
                this.State.NoisePersistence.Put(this.S(2), this.N(1))
                return true
            case "Noise::SetLacunarity":
                this.State.NoiseLacunarity.Put(this.S(2), this.N(1))
                return true
            case "Checkpoints::SaveCheckpoint", "Checkpoints::CheckpointExist", "Checkpoints::LoadCheckpoint":
                {
                    JavaDesktopDynamic[IGDInstructionOperands](this).Collect(this.P(1), this.Selection)
                    var save bool = strings.HasSuffix(this.Type, "::SaveCheckpoint"); _ = save
                    var exists bool = strings.HasSuffix(this.Type, "::CheckpointExist"); _ = exists
                    if this.Selection.IsEmpty() {
                        return exists && this.Inverted
                    }
                    var key string = this.S(func() int { if save { return 4 }; return func() int { if exists { return 2 }; return 3 }() }()); _ = key
                    var horizontal string = "__Checkpoints.Position.X" + key; _ = horizontal
                    var vertical string = "__Checkpoints.Position.Y" + key; _ = vertical
                    if save {
                        var x float64 = this.N(2); _ = x
                        var y float64 = this.N(3); _ = y
                        var selectedOwner bool = false; _ = selectedOwner
                        for candidate := range Java_DesktopRange[IGDGameLayer](this.Context) { _ = candidate;
                            if this.Selection.Contains(candidate) {
                                selectedOwner = true
                                break
                            }
                        }
                        for owner := range Java_DesktopRange[IGDGameLayer](this.Selection) { _ = owner;
                            if selectedOwner && owner != this.SourceLayer(this.Selection) {
                                continue
                            }
                            this.Variables.Set(owner.GDGameLayer_().GdObject, horizontal, x)
                            this.Variables.Set(owner.GDGameLayer_().GdObject, vertical, y)
                        }
                        return true
                    }
                    var owner IGDObject = this.SourceLayer(this.Selection).GDGameLayer_().GdObject; _ = owner
                    var present bool = this.Variables.Has(owner, horizontal) && this.Variables.Has(owner, vertical); _ = present
                    if exists {
                        return this.Inverted != present
                    }
                    if !present && (strings.EqualFold("yes", this.P(4)) || strings.EqualFold("true", this.P(4))) {
                        return true
                    }
                    var x int = func() int { if present { return int(this.NumericVariable(owner, horizontal)) }; return 0 }(); _ = x
                    var y int = func() int { if present { return int(this.NumericVariable(owner, vertical)) }; return 0 }(); _ = y
                    var targets *ArrayList = NewArrayList(); _ = targets
                    JavaDesktopDynamic[IGDInstructionOperands](this).Collect(this.P(2), targets)
                    for target := range Java_DesktopRange[IGDGameLayer](targets) { _ = target;
                        target.SetPosition(x, y, target.GetZP())
                        target.UpdateGDObject(0)
                    }
                    return true
                }
            fallthrough
            case "CreateMultipleCopiesOfObject::CreateMultipleCopiesOfObject":
                {
                    var copies *GDExtensionObjectList = Java_CollectionValue[*GDExtensionObjectList](this.NamedObjects.Get(this.P(1))); _ = copies
                    if copies == nil {
                        return false
                    }
                    copies.CreateGrid(this.State, int(this.N(2)), int(this.N(3)), this.N(4), this.N(5), this.N(6), this.N(7), this.S(8), this.S(9), int(this.N(10)))
                    return true
                }
            fallthrough
            case "RectangularFloodFill::RectangularFloodFill":
                {
                    if len(this.FloodTiles) == 0 {
                        return false
                    }
                    JavaDesktopDynamic[IGDInstructionOperands](this).Collect(this.P(1), this.Selection)
                    for rectangle := range Java_DesktopRange[IGDGameLayer](this.Selection) { _ = rectangle;
                        this.FloodTiles[0].Fill(this.State, rectangle.GDGameLayer_().GdObject, this.N(3), this.N(4), this.S(5), int(this.N(6)))
                    }
                    return true
                }
            fallthrough
            case "ChatBubble::ChatBubble::DrawChatBubble", "ChatBubble::ChatBubble::DrawChatBubbleWithNameTag":
                JavaDesktopDynamic[IGDInstructionOperands](this).Collect(name, this.Selection)
                if this.Selection.IsEmpty() || this.Bubble == (*GDChatBubble_NONE_Access()) {
                    return false
                }
                this.Bubble.Update(int(this.N(2)), int(this.N(3)), this.BubbleString(0), this.BubbleString(1))
                return true
            case "SpriteMasking::Mask":
                var masks *ArrayList = NewArrayList(); _ = masks
                JavaDesktopDynamic[IGDInstructionOperands](this).Collect(this.P(2), masks)
                if masks.IsEmpty() {
                    return false
                }
                JavaDesktopDynamic[IGDInstructionOperands](this).Collect(this.P(1), this.Selection)
                for masked := range Java_DesktopRange[IGDGameLayer](this.Selection) { _ = masked;
                    masked.ClipToSprite(Java_CollectionValue[IGDGameLayer](masks.Get(0)), this.MaskAnchorX, this.MaskAnchorY)
                }
                return !this.Selection.IsEmpty()
            case "SpriteMasking::MaskWithShapePainter":
                var painters *ArrayList = NewArrayList(); _ = painters
                JavaDesktopDynamic[IGDInstructionOperands](this).Collect(this.P(2), painters)
                if painters.IsEmpty() {
                    return false
                }
                JavaDesktopDynamic[IGDInstructionOperands](this).Collect(this.P(1), this.Selection)
                for masked := range Java_DesktopRange[IGDGameLayer](this.Selection) { _ = masked;
                    masked.GDGameLayer_().FieldMask = Java_CollectionValue[IGDGameLayer](painters.Get(0)).GDGameLayer_().Field
                }
                return !this.Selection.IsEmpty()
            case "CurvedMovement::CreatePathFromSvg":
                this.State.Curves.Create(this.S(1), this.S(2))
                return true
            case "CurvedMovement::ScalePath":
                this.State.Curves.Scale(this.S(1), this.N(2), this.N(3))
                return true
            case "SetSceneVariableAsBoolean":
                var beforeFlag any = func() any { if this.Variables.Has(this.Scene, name) { return this.Variables.Get(this.Scene, name) }; return nil }(); _ = beforeFlag
                var sceneFlag bool = this.Flag(func() bool { if Java_IsNumber(beforeFlag) { return Java_NumberDoubleValue((func() any { value := any(beforeFlag); if value == nil { var zero any; return zero }; return value.(any) }())) != 0.0 }; return Java_Equals(true, beforeFlag) }()); _ = sceneFlag
                if Java_IsNumber(beforeFlag) {
                    this.Variables.Set(this.Scene, name, func() int { if sceneFlag { return 1 }; return 0 }())
                } else {
                    this.Variables.Set(this.Scene, name, sceneFlag)
                }
                return true
            case "SceneVariableAsBoolean":
                var flagValue any = this.Variables.Get(this.Scene, name); _ = flagValue
                var actualFlag bool = func() bool { if Java_IsNumber(flagValue) { return Java_NumberDoubleValue((func() any { value := any(flagValue); if value == nil { var zero any; return zero }; return value.(any) }())) != 0.0 }; return Java_Equals(true, flagValue) }(); _ = actualFlag
                return this.Inverted != (actualFlag == strings.EqualFold(this.P(1), "true"))
            case "ToggleSceneVariableAsBoolean":
                this.Toggle(this.Scene, name)
                return true
            case "ToggleGlobalVariableAsBoolean":
                this.Toggle(this.Game, name)
                return true
            case "PushNumber", "SceneVariablePushNumber":
                this.Variables.Resize(func() any { if (this.Type == "PushNumber") { return this.Owner(name) }; return this.Scene }(), name, 0, this.N(1), true)
                return true
            case "GlobalVariablePushString", "PushString":
                this.Variables.PushString(func() any { if (this.Type == "GlobalVariablePushString") { return this.Game }; return this.Owner(name) }(), name, this.S(1))
                return true
            case "ArrayTools::AppendAll":
                this.Variables.AppendAll(this.Scene, this.P(1), this.P(2))
                return true
            case "ArrayTools::ObjectShuffle":
                JavaDesktopDynamic[IGDInstructionOperands](this).Collect(this.P(1), this.Selection)
                for targetLayer := range Java_DesktopRange[IGDGameLayer](this.Selection) { _ = targetLayer;
                    this.Variables.Reorder(targetLayer.GDGameLayer_().GdObject, this.P(2), true)
                }
                return true
            case "ArrayTools::Shuffle", "ArrayTools::Sort":
                this.Variables.Reorder(this.Scene, this.P(1), (this.Type == "ArrayTools::Shuffle"))
                return true
            case "VariableClearChildren", "ClearVariableChildren":
                var owner any = this.Owner(name); _ = owner
                var children any = this.Variables.Get(owner, name); _ = children
                if func() bool { _, ok := any(children).([][]string); return ok }() {
                    this.Variables.Set(owner, name, func() [][]string { array := make([][]string, 0); for index := range array { array[index] = make([]string, 0) }; return array }())
                } else if children != nil && Java_ClassIsArray(reflect.TypeOf(children)) {
                    this.Variables.Set(owner, name, Array_NewInstance(Java_ClassGetComponentType(reflect.TypeOf(children)), 0))
                } else if func() bool { _, ok := any(children).(*HashMap); return ok }() {
                    (func() *JavaTypedMap[any, any] { value := any(children); if value == nil { var zero *JavaTypedMap[any, any]; return zero }; return value.(*JavaTypedMap[any, any]) }()).Clear()
                }
                return true
            case "SceneVariableRemoveAt", "GlobalVariableRemoveAt":
                this.Variables.RemoveAt(func() any { if (this.Type == "GlobalVariableRemoveAt") { return this.Game }; return this.Scene }(), name, int(this.N(1)))
                return true
            case "SceneVariableChildCount":
                return this.Inverted != this.Matches(float64(this.Variables.Count(this.Scene, name)), 1)
            case "RemoveVariableAt":
                this.Variables.Resize(this.Owner(name), name, int(this.N(1)), 0.0, false)
                return true
            case "VariableRemoveChild":
                this.Variables.RemoveChild(this.Owner(name), name, this.S(1))
                return true
            case "VariableChildExists2":
                return this.Inverted != this.Variables.Has(this.Owner(name), name + "." + this.S(1))
            case "VariableChildCount":
                return this.Inverted != this.Matches(float64(this.Variables.Count(this.Owner(name), name)), 1)
            case "CompareArgumentAsNumber":
                return this.Inverted != this.Matches(JavaDesktopDynamic[IGDInstructionOperands](this).Number(GDInstructionOperands_Unquote(name)), 1)
            case "CopyVariableToArgument", "CopyVariableToArgument2":
                return this.CopyToArgument(name, this.StructurePath(this.P(1)))
            case "CopyArgumentToVariable2":
                var key string = GDInstructionOperands_Unquote(name); _ = key
                if !this.Arguments.ContainsKey(key) {
                    return false
                }
                var destination string = this.StructurePath(this.P(1)); _ = destination
                this.Variables.Set(this.Owner(destination), destination, GDInstruction_CopyValue(this.Arguments.Get(key)))
                return true
            case "SendAsyncRequest":
                this.State.Request(this.S(0), this.S(1), this.S(2), this.S(3), this.P(4), this.P(5), make([]IGDNode, 0))
                return true
            case "UnloadFile":
                this.State.UnloadStorage(this.S(0))
                return true
            case "SpatialSound::SetSoundPosition":
                this.Game.PositionSound(int(this.N(1)), this.N(2), this.N(3), this.N(4))
                return true
            case "SpatialSound::SetListenerPosition":
                this.Game.MoveListener(this.N(0), this.N(1), this.N(2))
                return true
            case "GlobalVariableAsBoolean":
                var globalFlag any = this.Variables.Get(this.Game, name); _ = globalFlag
                var activeFlag bool = func() bool { if Java_IsNumber(globalFlag) { return Java_NumberDoubleValue((func() any { value := any(globalFlag); if value == nil { var zero any; return zero }; return value.(any) }())) != 0.0 }; return Java_Equals(true, globalFlag) }(); _ = activeFlag
                return this.Inverted != (activeFlag == strings.EqualFold(this.P(1), "true"))
            case "SetGlobalVariableAsBoolean":
                this.Variables.Set(this.Game, name, strings.EqualFold(this.P(1), "true"))
                return true
            case "GlobalVolume":
                return this.Inverted != this.Matches(this.Game.MasterVolume(), 1)
            case "Toolbar::SelectedTool":
                return this.Inverted != GDInstructionOperands_Compare(float64(strings.Compare(this.State.SelectedTool, this.S(2))), this.P(1), 0.0)
            case "Toolbar::SetTool":
                this.State.SelectedTool = this.S(2)
                JavaDesktopDynamic[IGDInstructionOperands](this).Collect(this.P(1), this.Selection)
                for button := range Java_DesktopRange[IGDGameLayer](this.Selection) { _ = button;
                    this.State.SetSwitch(button, (this.State.SelectedTool == this.Variables.Get(button.GDGameLayer_().GdObject, "BuildingName")))
                }
                return true
            case "Toolbar::UpdateToolSelection":
                JavaDesktopDynamic[IGDInstructionOperands](this).Collect(this.P(1), this.Selection)
                for button := range Java_DesktopRange[IGDGameLayer](this.Selection) { _ = button;
                    if this.State.JustSwitched(button, true) {
                        for otherButton := range Java_DesktopRange[IGDGameLayer](this.Selection) { _ = otherButton;
                            if otherButton != button {
                                this.State.SetSwitch(otherButton, false)
                            }
                        }
                        break
                    }
                }
                this.State.SelectedTool = "None"
                for button := range Java_DesktopRange[IGDGameLayer](this.Selection) { _ = button;
                    if this.State.Checked(button) {
                        this.State.SelectedTool = JavaDesktopString(this.Variables.Get(button.GDGameLayer_().GdObject, "BuildingName"))
                        break
                    }
                }
                return true
            case "SetGlobalVolume", "ModGlobalVolume":
                this.Game.SetMasterVolume(this.Adjusted(this.Game.MasterVolume(), 1))
                return true
            case "SetSoundChannelPitch", "SetSoundChannelVolume", "SetMusicChannelVolume", "ModVolumeMusicCanal", "ModPitchMusicChannel", "ModPlayingOffsetMusicChannel", "ModPlayingOffsetSoundChannel":
                return this.AdjustAudioChannel()
            case "SoundChannelPlayingOffset", "MusicChannelPlayingOffset":
                var playback *Channel = Java_CollectionValue[*Channel]((func() *JavaTypedMap[int, *Channel] { if ("SoundChannelPlayingOffset" == this.Type) { return this.Game.GDGlobals_().SoundChannels }; return this.Game.GDGlobals_().MusicChannels }()).Get(int(this.N(1)))); _ = playback
                return this.Inverted != this.Matches(func() float64 { if playback == nil { return 0.0 }; return float64(playback.Player.GetMediaTime()) / 1000000.0 }(), 2)
            case "SoundChannelPitch":
                return this.Inverted != this.Matches(GDGlobals_Pitch(this.Game.GDGlobals_().SoundChannels.Get(int(this.N(1)))), 2)
            case "StopSoundChannel":
                this.Game.StopSoundChannel(int(this.N(1)))
                return true
            case "StopMusicChannel":
                this.Game.StopMusicChannel(int(this.N(1)))
                return true
            case "UnloadAllAudio":
                this.Game.UnloadAllAudio(this.Channels)
                return true
            case "MusicPlaying":
                return this.Inverted != this.Game.MusicPlaying(int(this.N(1)))
            case "MusicPaused":
                return this.Inverted != this.Game.MusicPaused(int(this.N(1)))
            case "SoundChannelVolume":
                {
                    var channel *Channel = Java_CollectionValue[*Channel](this.Game.GDGlobals_().SoundChannels.Get(int(this.N(1)))); _ = channel
                    return this.Inverted != this.Matches(func() float64 { if channel == nil { return 0.0 }; return float64(channel.Volume) + channel.VolumeFraction }(), 2)
                }
            fallthrough
            case "MusicChannelVolume", "MusicCanalVolume":
                var music *Channel = Java_CollectionValue[*Channel](this.Game.GDGlobals_().MusicChannels.Get(int(this.N(1)))); _ = music
                return this.Inverted != this.Matches(func() float64 { if music == nil { return 0.0 }; return float64(music.Volume) + music.VolumeFraction }(), 2)
            case "FileSystem::MakeDirectory", "FileSystem.MakeDirectory":
                {
                    var created bool = GDDirectories_GetInstance().MakeDirectory(this.S(0)); _ = created
                    if !(len(this.P(1)) == 0) {
                        this.Variables.Set(this.Scene, this.P(1), func() string { if created { return GDDirectories_OK }; return GDDirectories_ERROR }())
                    }
                    return created
                }
            fallthrough
            case "Screenshot::TakeScreenshot":
                GDScreenshot_GetInstance().Save(this.S(1))
                return true
            case "ShowLayer", "HideLayer":
                this.State.SetLayerVisible(this.S(1), (this.Type == "ShowLayer"))
                return true
            case "LayerVisible":
                return this.Inverted != this.State.LayerVisible(this.S(1))
            case "SetWindowTitle":
                ABToGBUtil_GetInstance().AbCanvas.SetTitle(this.S(1))
                return true
            case "SetAdaptGameResolutionAtRuntime":
                this.Util.SetAdaptResolution(("yes" == this.P(1)) || ("oui" == this.P(1)) || strings.EqualFold(this.P(1), "true"), func() int { if len(this.Parameters) >= 4 { return int(this.N(2)) }; return 0 }(), func() int { if len(this.Parameters) >= 4 { return int(this.N(3)) }; return 0 }())
                return true
            case "SetGameResolutionResizeMode":
                this.Util.SetResizeMode(this.S(1))
                return true
            case "HideCursor", "CacheSouris":
                GDPointer_GetInstance().SetVisible(false)
                return true
            case "ShowCursor", "MontreSouris":
                GDPointer_GetInstance().SetVisible(true)
                return true
            case "IsMouseInsideCanvas":
                return this.Inverted != this.Util.MouseInsideCanvas()
            case "CameraBorderLeft":
                return this.Inverted != this.Matches(float64(this.State.CameraLeft(this.S(1))), 3)
            case "CameraBorderTop":
                return this.Inverted != this.Matches(float64(this.State.CameraTop(this.S(1))), 3)
            case "CameraBorderRight":
                return this.Inverted != this.Matches(float64(this.State.CameraLeft(this.S(1)) + this.Util.SceneWindowWidth()), 3)
            case "CameraBorderBottom":
                return this.Inverted != this.Matches(float64(this.State.CameraTop(this.S(1)) + this.Util.SceneWindowHeight()), 3)
            case "CameraAngle":
                return this.Inverted != this.Matches(this.State.CameraAngles.GetOrDefault(this.S(3), 0.0), 1)
            case "SetCameraAngle", "RotateCamera":
                var angleLayer string = this.S(3); _ = angleLayer
                var previousAngle float64 = Java_CollectionValue[float64](this.State.CameraAngles.GetOrDefault(angleLayer, 0.0)); _ = previousAngle
                var angleValue float64 = this.N(2); _ = angleValue
                switch this.P(1) {
                    case "+":
                        angleValue = previousAngle + angleValue
                        break
                    case "-":
                        angleValue = previousAngle - angleValue
                        break
                    case "*":
                        angleValue = previousAngle * angleValue
                        break
                    case "/":
                        if angleValue == 0.0 {
                            return false
                        }
                        angleValue = previousAngle / angleValue
                        break
                    case "=", "":
                        break
                    default:
                        panic(errors.New(JavaDesktopString("Camera rotation operator " + this.P(1))))
                }
                this.State.CameraAngles.Put(angleLayer, angleValue)
                return true
            case "SetGameResolutionSize":
                this.Util.SetResolution(int(this.N(1)), int(this.N(2)))
                return true
            case "FollowObjectsWithCamera::FollowObjectsWithCamera", "FollowObjectsWithCamera::FollowMultipleObjectsWithCamera":
                return this.FollowGroup()
            case "CopyCameraSettings::CopyCameraSettings":
                return this.CopyView()
            case "TravelToRandomPositions::TravelToRandomPositions":
                return this.Travel(index, picked)
            case "Tween::TweenSceneVariableNumber3":
                this.State.Tweens.StartSceneVariable(this.Scene, this.Variables, this.S(1), this.StructurePath(this.P(2)), this.N(3), this.S(4), this.State.SceneTime(), int64(math.Floor(float64(1000.0 * this.N(5)) + 0.5)))
                return true
            case "Tween::TweenCameraPosition":
                this.State.Tweens.StartCamera(this.State, this.S(1), this.S(4), this.N(2) - float64(this.Util.SceneWindowWidth()) / 2.0, this.N(3) - float64(this.Util.SceneWindowHeight()) / 2.0, this.S(6), int64(math.Floor(float64(this.N(5)) + 0.5)))
                return true
            case "ZoomCamera":
                this.State.SetCameraZoom(this.S(2), this.N(1))
                return true
            case "SetCameraCenterX":
                return this.MoveCamera(true)
            case "SetCameraCenterY":
                return this.MoveCamera(false)
            case "ClampCamera":
                this.ClampCamera()
                return true
            case "DragCameraWithPointer::DragCameraWithPointer":
                this.DragCamera()
                return true
            case "PauseMusicChannel", "ResumeMusicChannel", "RePlaySoundCanal", "PauseSoundCanal", "FadeMusicVolume", "FadeSoundVolume":
                var channel int = int(this.N(1)); _ = channel
                if channel >= 0 {
                    this.State.Channel(this.Game, channel, this.Type, int(this.N(2)), this.N(3))
                }
                return true
            case "MouseX", "CursorX":
                return this.Inverted != this.Matches(float64(this.Util.MouseX() + this.State.CameraX.GetOrDefault(this.S(3), 0)), 1)
            case "MouseY", "SourisY":
                return this.Inverted != this.Matches(float64(this.Util.MouseY() + this.State.CameraY.GetOrDefault(this.S(3), 0)), 1)
            case "SoundPaused":
                return this.Inverted != this.Game.SoundPaused(int(this.N(1)))
            case "SoundStopped":
                return this.Inverted != this.Game.SoundStopped(int(this.N(1)))
            case "SoundPlaying":
                var soundIndex int = int(this.N(1)); _ = soundIndex
                return this.Inverted != (!this.Game.SoundPaused(soundIndex) && !this.Game.SoundStopped(soundIndex))
            case "VarScene":
                if strings.Contains(name, "[") {
                    var reference string = this.StructurePath(name); _ = reference
                    var left float64 = func() float64 { if this.Variables.Has(this.Scene, reference) { return Java_NumberDoubleValue((func() any { value := any(this.Variables.Get(this.Scene, reference)); if value == nil { var zero any; return zero }; return value.(any) }())) }; return 0.0 }(); _ = left
                    return this.Inverted != this.Matches(left, 1)
                }
            fallthrough
            case "NumberVariable":
                return this.Inverted != this.Matches(JavaDesktopDynamic[IGDInstructionOperands](this).Number(name), 1)
            case "StringVariable":
                var stringField string = func() string { if strings.Contains(name, "].") { return this.StructurePath(name) }; return name }(); _ = stringField
                var stringOwner any = this.Owner(stringField); _ = stringOwner
                var currentText string = func() string { if this.Variables.Has(stringOwner, stringField) { return JavaDesktopString(this.Variables.Get(stringOwner, stringField)) }; return "" }(); _ = currentText
                return this.Inverted != GDInstructionOperands_Compare(float64(strings.Compare(currentText, this.S(2))), this.P(1), 0.0)
            case "SetStringVariable":
                this.Variables.Set(this.Owner(name), func() string { if strings.Contains(name, "].") { return this.StructurePath(name) }; return name }(), this.S(2))
                return true
            case "JSONToVariableStructure2", "JSONToGlobalVariableStructure":
                var serialized string = this.S(0); _ = serialized
                if (len(serialized) == 0) {
                    return false
                }
                var parsed *JSONObject = NewJSONObject(serialized); _ = parsed
                var destinationPath string = this.P(1); _ = destinationPath
                var destinationOwner any = func() any { if (this.Type == "JSONToVariableStructure2") { return this.Scene }; return this.Game }(); _ = destinationOwner
                if this.Variables.Has(destinationOwner, destinationPath) {
                    this.ReadStructure(this.Variables.Get(destinationOwner, destinationPath), parsed)
                } else {
                    this.Variables.Set(destinationOwner, destinationPath, this.JsonValue(parsed))
                }
                return true
            case "ModVarGlobalTxt":
                var globalTextPath string = this.StructurePath(name); _ = globalTextPath
                var fieldDot int = strings.Index(globalTextPath, string('.')); _ = fieldDot
                var rootField string = func() string { if fieldDot > 0 { return globalTextPath[0:fieldDot] }; return globalTextPath }(); _ = rootField
                if this.Game.GDGlobals_().ImplicitStructureStrings.ContainsKey(globalTextPath) || !this.Variables.Has(this.Game, rootField) {
                    this.Game.GDGlobals_().ImplicitStructureStrings.Put(globalTextPath, this.S(2))
                    return true
                }
                this.Variables.Set(this.Game, globalTextPath, this.S(2))
                return true
            case "ModVarGlobal":
                this.Variables.Set(this.Game, name, this.Adjusted(this.NumericVariable(this.Game, name), 1))
                return true
            case "ModVarSceneTxt":
                var textPath string = this.StructurePath(name); _ = textPath
                var textPrefix string = func() string { if ("+" == this.P(1)) && this.Variables.Has(this.Scene, textPath) { return JavaDesktopString(this.Variables.Get(this.Scene, textPath)) }; return "" }(); _ = textPrefix
                this.Variables.Set(this.Scene, textPath, textPrefix + this.S(2))
                return true
            case "ModVarScene":
                var numericPath string = this.StructurePath(name); _ = numericPath
                var next float64 = this.N(2); _ = next
                var accumulate bool = strings.Contains(this.P(2), "TimeDelta(") && (("+" == this.P(1)) || ("-" == this.P(1))); _ = accumulate
                var stored float64 = func() float64 { if ("=" == this.P(1)) || !this.Variables.Has(this.Scene, numericPath) { return 0.0 }; return Java_NumberDoubleValue((func() any { value := any(this.Variables.Get(this.Scene, numericPath)); if value == nil { var zero any; return zero }; return value.(any) }())) }(); _ = stored
                var prior float64 = func() float64 { if accumulate { return stored + this.State.SceneFractions.GetOrDefault(numericPath, 0.0) }; return stored }(); _ = prior
                var result float64; _ = result
                switch this.P(1) {
                    case "+":
                        result = prior + next
                        break
                    case "-":
                        result = prior - next
                        break
                    case "*":
                        result = prior * next
                        break
                    case "/":
                        result = prior / next
                        break
                    default:
                        result = next
                }
                this.Variables.Set(this.Scene, numericPath, result)
                if strings.Contains(this.P(2), ".DraggableSliderControl::") || (("=" == this.P(1)) && (strings.Contains(this.P(2), "/") || strings.Contains(this.P(2), "ExtendedMath::")) && result != math.RoundToEven(float64(result))) {
                    this.State.SliderNumbers.Put(numericPath, result)
                } else {
                    this.State.SliderNumbers.Hashtable.Remove(numericPath)
                }
                if accumulate {
                    var written float64 = Java_NumberDoubleValue((func() any { value := any(this.Variables.Get(this.Scene, numericPath)); if value == nil { var zero any; return zero }; return value.(any) }())); _ = written
                    this.State.SceneFractions.Put(numericPath, result - written)
                } else {
                    this.State.SceneFractions.Hashtable.Remove(numericPath)
                }
                return true
            case "SetNumberVariable":
                if strings.Contains(name, "].") && strings.Index(name, string('[')) > 0 {
                    var field string = this.StructurePath(name); _ = field
                    var root any = this.Owner(field); _ = root
                    var priorChildValue float64 = func() float64 { if ("=" == this.P(1)) { return 0.0 }; return this.NumericVariable(root, field) }(); _ = priorChildValue
                    this.Variables.Set(root, field, this.Adjusted(priorChildValue, 1))
                    return true
                }
                if (strings.Contains(name, ".") && !strings.HasPrefix(name, "this.") && this.Variables.Has(this.Owner(name), name[0:strings.Index(name, string('.'))])) || (strings.Index(name, string('[')) > 0 && strings.HasSuffix(name, "]") && this.Variables.Has(this.Owner(name), name[0:strings.Index(name, string('['))])) {
                    var path string = this.StructurePath(name); _ = path
                    var variableOwner any = this.Owner(path); _ = variableOwner
                    var oldValue float64 = func() float64 { if ("=" == this.P(1)) { return 0.0 }; return this.NumericVariable(variableOwner, path) }(); _ = oldValue
                    this.Variables.Set(variableOwner, path, this.Adjusted(oldValue, 1))
                    return true
                }
                if ("=" == this.P(1)) && this.Variables.Has(this.Owner(name), name) {
                    this.Variables.Set(this.Owner(name), name, this.N(2))
                    return true
                }
                var previous float64 = Java_CollectionValue[float64](this.State.EventNumbers.GetOrDefault(name, 0.0)); _ = previous
                var operand float64 = this.N(2); _ = operand
                switch this.P(1) {
                    case "+":
                        this.State.EventNumbers.Put(name, previous + operand)
                        break
                    case "-":
                        this.State.EventNumbers.Put(name, previous - operand)
                        break
                    case "*":
                        this.State.EventNumbers.Put(name, previous * operand)
                        break
                    case "/":
                        this.State.EventNumbers.Put(name, previous / operand)
                        break
                    default:
                        this.State.EventNumbers.Put(name, operand)
                }
                return true
            case "PinchGesture::IsPinching":
                return this.Inverted != this.State.Pinching()
            case "TouchX", "TouchY":
                var horizontal bool = (this.Type == "TouchX"); _ = horizontal
                return this.Inverted != this.Matches(float64(this.State.TouchCoordinate(int(this.N(1)), horizontal) + (func() int { if horizontal { return this.State.CameraLeft(this.S(4)) }; return this.State.CameraTop(this.S(4)) }())), 2)
            case "HasTouchEnded":
                return this.Inverted != this.State.Ended(int(this.N(1)))
            case "SystemInfo::HasTouchScreen":
                var touchScreenFactory *TouchScreenFactory = TouchScreenFactory_GetInstance(); _ = touchScreenFactory
                return this.Inverted != (touchScreenFactory.IsTouch() && (!GDConfig_GetInstance().IsFingerControls() || touchScreenFactory.GetTouchScreenType() != TouchScreenTypesFactory_GetInstance().NOTOUCH))
            case "SystemInfo::IsPreview":
                return this.Inverted
            case "AnyKeyReleased":
                return this.Inverted != this.State.AnyKeyReleased()
            case "VoiceRecognition::StartListening":
                this.State.VoiceRecognition.Listen(this.S(1))
                return true
            case "VoiceRecognition::OnSuccess":
                return this.Inverted != this.State.VoiceRecognition.Success()
            case "VoiceRecognition::OnError":
                return this.Inverted != this.State.VoiceRecognition.Failed()
            case "Gamepads::C_Any_Button_pressed":
                return this.Inverted != this.State.ButtonHeld(int(this.N(1)), "")
            case "Gamepads::C_Button_released":
                return this.Inverted != this.State.ButtonReleased(int(this.N(1)), this.S(2))
            case "SpriteMultitouchJoystick::StickForce", "SpriteMultitouchJoystick::StickAngle":
                return this.Inverted != GDInstructionOperands_Compare(this.State.TouchStick(int(this.N(3)), this.S(4), strings.HasSuffix(this.Type, "StickAngle")), this.P(1), this.N(2))
            case "Gamepads::StickForce":
                return this.Inverted != GDInstructionOperands_Compare(this.State.Stick(int(this.N(3)), this.S(4), false).(float64), this.P(1), this.N(2))
            case "Gamepads::IsButtonJustPressed":
                return this.Inverted != this.State.GamepadJustPressed(int(this.N(1)), this.S(2))
            case "Gamepads::C_any_button_released":
                return this.Inverted != this.State.AnyGamepadButtonReleased(int(this.N(1)))
            case "SpriteMultitouchJoystick::HasTouchStartedOnScreenSide":
                return this.Inverted != this.State.TouchBeganOnSide(strings.EqualFold("Left", this.S(2)), this.Util.SceneWindowWidth())
            case "Player::IsSteppingOnFloor":
                {
                    var end int = len(this.Parameters) - 1; _ = end
                    var animationIndex int = Java_ParseInt(this.P(end)); _ = animationIndex
                    JavaDesktopDynamic[IGDInstructionOperands](this).Collect(this.P(1), this.Selection)
                    for player := range Java_DesktopRange[IGDGameLayer](this.Selection) { _ = player;
                        if !this.State.Platforms.Grounded(player) || !(this.P(animationIndex) == player.GDGameLayer_().GdObject.GetAnimationFromIndex(player.GDGameLayer_().GdObject.GDObject_().Animation)) {
                            continue
                        }
                        var frame int = player.GetIndexedAnimationInterface().GetFrame(); _ = frame
                        for i := int(animationIndex + 1); i < end; i++ {
                            if frame == Java_ParseInt(this.P(i)) {
                                return !this.Inverted
                            }
                        }
                    }
                    return this.Inverted
                }
            fallthrough
            case "MousePointerLock::RequestPointerLock":
                this.State.RelativePointer.Request(this.Util.MouseX(), this.Util.MouseY())
                return true
            case "MousePointerLock::ExitPointerLock":
                this.State.RelativePointer.Exit()
                return true
            case "MousePointerLock::isPointerActuallyLocked":
                return this.Inverted
            case "MousePointerLock::isPointerLockUnavailable":
                return !this.Inverted
            case "MousePointerLock::isPointerLocked", "MousePointerLock::isEmulatingPointerLock":
                return this.Inverted != this.State.RelativePointer.Active()
            case "MousePointerLock::IsMoving":
                this.State.RelativePointer.Hover(this.Util.MouseX(), this.Util.MouseY())
                return this.Inverted != (this.State.RelativePointer.Dx != 0.0 || this.State.RelativePointer.Dy != 0.0)
            case "MousePointerLock::MovementX", "MousePointerLock::MovementY":
                this.State.RelativePointer.Hover(this.Util.MouseX(), this.Util.MouseY())
                return this.Inverted != this.Matches(func() float64 { if strings.HasSuffix(this.Type, "MovementX") { return this.State.RelativePointer.Dx }; return this.State.RelativePointer.Dy }(), 1)
            case "MousePointerLock::TouchSpeedFactor":
                return this.Inverted != this.Matches(this.State.RelativePointer.TouchSpeed, 1)
            case "MousePointerLock::SetMovementX":
                this.State.RelativePointer.Dx = this.Adjusted(this.State.RelativePointer.Dx, 1)
                return true
            case "MousePointerLock::SetMovementY":
                this.State.RelativePointer.Dy = this.Adjusted(this.State.RelativePointer.Dy, 1)
                return true
            case "MousePointerLock::SetTouchSpeedFactor":
                this.State.RelativePointer.TouchSpeed = this.Adjusted(this.State.RelativePointer.TouchSpeed, 1)
                return true
            case "CursorMovement::CursorIsMoving":
                return this.Inverted != this.State.CursorMoving(this.Util.MouseX(), this.Util.MouseY())
            case "CursorMovement::CursorStayStill":
                return this.Inverted != this.State.CursorStill(this.Util.MouseX(), this.Util.MouseY(), this.N(1))
            case "Gamepads::C_Controller_X_is_connected":
                return this.Inverted != !(len(this.State.GamepadType(int(this.N(1)))) == 0)
            case "Gamepads::C_Controller_type":
                {
                    var controllerPlayer float64 = this.N(1); _ = controllerPlayer
                    var controllerType string = this.S(2); _ = controllerType
                    if controllerPlayer < 1.0 || controllerPlayer > 5.0 || controllerPlayer != float64(int(controllerPlayer)) || (len(controllerType) == 0) {
                        return this.Inverted
                    }
                    var controllerName string = this.State.GamepadType(int(controllerPlayer)); _ = controllerName
                    var length int = len(controllerType); _ = length
                    for offset := int(0); offset <= len(controllerName) - length; offset++ {
                        if String_RegionMatches(controllerName, true, offset, controllerType, 0, length) {
                            return !this.Inverted
                        }
                    }
                    return this.Inverted
                }
            fallthrough
            case "Gamepads::C_Axis_pushed", "SpriteMultitouchJoystick::IsDirectionPushed4Way":
                return this.Inverted != this.State.Held(this.S(3))
            case "Gamepads::C_Button_pressed":
                if this.State.GamepadCount() > 0 {
                    return this.Inverted != this.State.ButtonHeld(int(this.N(1)), this.S(2))
                }
                return this.Inverted != this.State.Held(this.S(2))
            case "SpriteMultitouchJoystick::IsButtonPressed":
                return this.Inverted != this.State.Held(this.S(2))
            case "BackButton::onBackButtonPressed":
                return this.Inverted != this.State.JustPressed("Escape")
            case "KeyFromTextPressed", "KeyPressed":
                return this.Inverted != this.State.Held(this.S(1))
            case "DeviceVibration::StartVibration":
                this.State.Vibration.Start(int(this.N(0)))
                return true
            case "DeviceVibration::StartVibrationPattern":
                this.State.Vibration.StartPattern(this.S(0))
                return true
            case "SaveState::SetVariableSaveConfiguration":
                this.State.Saves.Configure(this.P(1), strings.EqualFold("yes", this.P(2)) || strings.EqualFold(this.P(2), "true"), this.S(3))
                return true
            case "SaveState::SaveJustSucceeded", "SaveState::SaveJustFailed", "SaveState::LoadJustSucceeded", "SaveState::LoadJustFailed":
                return this.Inverted != this.State.Saves.Completed(strings.HasPrefix(this.Type, "SaveState::Save"), strings.HasSuffix(this.Type, "Succeeded"), this.State.FrameIndex())
            case "SaveState::TimeSinceLastSave", "SaveState::TimeSinceLastLoad":
                return this.Inverted != this.Matches(this.State.Saves.Elapsed(strings.HasSuffix(this.Type, "Save"), this.State.SceneTime()), 1)
            case "DeviceSensors::ActivateOrientationListener":
                this.State.ListenForOrientation(true)
                return true
            case "DeviceSensors::DeactivateOrientationListener":
                this.State.ListenForOrientation(false)
                return true
            case "DeviceSensors::OrientationSensorActive":
                return this.Inverted != this.State.OrientationActive()
            case "DeviceVibration::StopVibration":
                this.State.Vibration.Stop()
                return true
            case "ResetTimer":
                this.State.ResetTimer(this.S(1))
                return true
            case "NoCollisionPoint", "AnyCollisionPoint":
                {
                    var requireHit bool = (this.Type == "AnyCollisionPoint"); _ = requireHit
                    var pointX float64 = this.N(1); _ = pointX
                    var pointY float64 = this.N(2); _ = pointY
                    JavaDesktopDynamic[IGDInstructionOperands](this).Collect(name, this.Selection)
                    for candidate := range Java_DesktopRange[IGDGameLayer](this.Selection) { _ = candidate;
                        if !candidate.IsDestroyed() && this.State.Platforms.Contains(candidate, int(int64(math.Floor(float64(pointX + this.OriginX * float64(max(candidate.GDGameLayer_().GdObject.GDObject_().ScaleX, -(candidate.GDGameLayer_().GdObject.GDObject_().ScaleX)))) + 0.5))), int(int64(math.Floor(float64(pointY + this.OriginY * float64(max(candidate.GDGameLayer_().GdObject.GDObject_().ScaleY, -(candidate.GDGameLayer_().GdObject.GDObject_().ScaleY)))) + 0.5)))) {
                            return this.Inverted != requireHit
                        }
                    }
                    return this.Inverted == requireHit
                }
            fallthrough
            case "NoCursorOnVisibleObject", "NoCursorOnObject", "CursorOnAny":
                var matchRequired bool = (this.Type == "CursorOnAny"); _ = matchRequired
                var visibleOnly bool = (this.Type == "NoCursorOnVisibleObject"); _ = visibleOnly
                JavaDesktopDynamic[IGDInstructionOperands](this).Collect(name, this.Selection)
                for candidate := range Java_DesktopRange[IGDGameLayer](this.Selection) { _ = candidate;
                    if visibleOnly && !candidate.IsVisible() {
                        continue
                    }
                    if !candidate.IsDestroyed() && this.State.OverPointer(candidate, this.Util.MouseX(), this.Util.MouseY()) {
                        return this.Inverted != matchRequired
                    }
                }
                return this.Inverted == matchRequired
            case "NoJoystickPressed", "SpriteMultitouchJoystick::SpriteMultitouchJoystick::IsPressed":
                JavaDesktopDynamic[IGDInstructionOperands](this).Collect(name, this.Selection)
                var joystickPressed bool = false; _ = joystickPressed
                for joystick := range Java_DesktopRange[IGDGameLayer](this.Selection) { _ = joystick;
                    if this.State.Pressing(joystick) {
                        joystickPressed = true
                        break
                    }
                }
                return this.Inverted != (func() bool { if ("NoJoystickPressed" == this.Type) { return !joystickPressed }; return joystickPressed }())
            case "MouseButtonFromTextPressed", "SourisBouton", "MouseButtonPressed":
                return this.Inverted != this.State.PointerDown(this.S(1))
            case "SwipeGesture::EnableSwipeDetection":
                this.State.Swipe.Enabled = strings.EqualFold(this.P(1), "true")
                if !this.State.Swipe.Enabled {
                    this.State.Swipe.Active = false
                }
                return true
            case "SwipeGesture::SetLayer":
                this.State.Swipe.Layer = this.S(2)
                return true
            case "SwipeGesture::DrawSwipe":
                JavaDesktopDynamic[IGDInstructionOperands](this).Collect(this.P(1), this.Selection)
                if this.State.Swipe.Active {
                    for painter := range Java_DesktopRange[IGDGameLayer](this.Selection) { _ = painter;
                        if func() bool { _, ok := any(painter.GDGameLayer_().PrimitiveDrawing).(*GDPrimitiveDrawing); return ok }() {
                            var swipe *Swipe = this.State.Swipe; _ = swipe
                            (func() *GDPrimitiveDrawing { value := any(painter.GDGameLayer_().PrimitiveDrawing); if value == nil { var zero *GDPrimitiveDrawing; return zero }; return value.(*GDPrimitiveDrawing) }()).Draw(false, swipe.X - painter.GetXP(), swipe.Y - painter.GetYP(), swipe.LastX - painter.GetXP(), swipe.LastY - painter.GetYP(), int(this.N(2)))
                        }
                    }
                }
                return true
            case "SwipeGesture::IsSwipeInProgress":
                return this.Inverted != this.State.Swipe.Active
            case "SwipeGesture::HasSwipeJustEnded":
                return this.Inverted != (this.State.FrameIndex() == this.State.Swipe.EndFrame)
            case "SwipeGesture::SwipeDirection_4way":
                return this.Inverted != this.State.Swipe.Direction(this.S(1))
            case "SwipeGesture::Distance", "SwipeGesture::Duration":
                return this.Inverted != this.Matches(this.State.Swipe.Value(this.Type, this.State.SceneTime()), 1)
            case "AnyKeyPressed":
                return this.Inverted != this.State.AnyKeyPressed()
            case "NbObjet":
                return this.Inverted != this.Matches(float64(JavaDesktopDynamic[IGDInstructionOperands](this).CountInstances(name, len(this.InstanceFilters) > 0)), 1)
            case "KeyReleased":
                return this.Inverted != this.State.JustReleased(this.S(1))
            case "MouseButtonReleased":
                return this.Inverted != this.State.PointerReleased(this.S(1))
            case "Physics2::GravityY":
                this.State.Physics().ChangeGravityY(this)
                return true
            case "Physics2::PrismaticJointLimitsEnabled", "Physics2::PrismaticJointMotorEnabled", "Physics2::RevoluteJointLimitsEnabled", "Physics2::RevoluteJointMotorEnabled", "Physics2::WheelJointMotorEnabled":
                return this.Inverted != (this.State.Physics().JointValue(this.Type[len("Physics2::"):], int(this.N(2))) != 0.0)
            case "Physics2::DistanceJointDampingRatio", "Physics2::DistanceJointFrequency", "Physics2::DistanceJointLength", "Physics2::EnablePrismaticJointLimits", "Physics2::EnablePrismaticJointMotor", "Physics2::EnableRevoluteJointMotor", "Physics2::EnableWheelJointMotor", "Physics2::FrictionJointMaxForce", "Physics2::FrictionJointMaxTorque", "Physics2::GearJointRatio", "Physics2::MotorJointAngularOffset", "Physics2::MotorJointCorrectionFactor", "Physics2::MotorJointMaxForce", "Physics2::MotorJointMaxTorque", "Physics2::MotorJointOffset", "Physics2::MouseJointDampingRatio", "Physics2::MouseJointFrequency", "Physics2::MouseJointMaxForce", "Physics2::PrismaticJointLimits", "Physics2::PrismaticJointMaxMotorForce", "Physics2::PrismaticJointMotorSpeed", "Physics2::RevoluteJointLimits", "Physics2::RevoluteJointMaxMotorTorque", "Physics2::RopeJointMaxLength", "Physics2::WeldJointDampingRatio", "Physics2::WeldJointFrequency", "Physics2::WheelJointDampingRatio", "Physics2::WheelJointFrequency", "Physics2::RevoluteJointMotorSpeed", "Physics2::EnableRevoluteJointLimits", "Physics2::WheelJointMaxMotorTorque", "Physics2::WheelJointMotorSpeed":
                this.State.Physics().AdjustJoint(this.Type, this)
                return true
            case "Physics2::Gravity":
                this.State.Physics().Gravity(this.N(2), this.N(3))
                return true
            case "Physics2::TimeScale":
                this.State.Physics().TimeScale(this.N(2))
                return true
            case "Physics2::JointReactionForce":
                return this.Inverted != this.Matches(this.State.Physics().ReactionForce(int(this.N(2))), 3)
            case "Physics2::MouseJointTarget":
                this.State.Physics().Target(int(this.N(2)), this.N(3), this.N(4))
                return true
            case "Physics2::Remove joint":
                this.State.Physics().Remove(int(this.N(2)))
                return true
            case "HasAnyTouchOrMouseStarted", "HasAnyTouchStarted":
                return this.Inverted != this.State.TouchStarted
            case "KeyFromTextJustPressed":
                return this.Inverted != this.State.JustPressed(this.S(1))
            case "SetBooleanVariable":
                if strings.Contains(name, ".") {
                    var booleanOwner any = this.Owner(name); _ = booleanOwner
                    var current bool = this.Variables.Has(booleanOwner, name) && Java_Equals(true, this.Variables.Get(booleanOwner, name)); _ = current
                    this.Variables.Set(booleanOwner, name, this.Flag(current))
                    return true
                }
                this.State.EventNumbers.Put(name, func() float64 { if this.Flag(this.State.EventNumbers.GetOrDefault(name, 0.0) != 0.0) { return 1.0 }; return 0.0 }())
                return true
            case "BooleanVariable":
                if strings.Contains(name, ".") {
                    var booleanOwner any = this.Owner(name); _ = booleanOwner
                    var current bool = this.Variables.Has(booleanOwner, name) && Java_Equals(true, this.Variables.Get(booleanOwner, name)); _ = current
                    return this.Inverted != (current == strings.EqualFold(this.P(1), "true"))
                }
                return this.Inverted != ((this.State.EventNumbers.GetOrDefault(name, 0.0) != 0.0) == strings.EqualFold(this.P(1), "true"))
            case "VarGlobalTxt":
                {
                    var variable string = this.StructurePath(name); _ = variable
                    var value string = func() string { if this.Variables.Has(this.Game, variable) { return JavaDesktopString(this.Variables.Get(this.Game, variable)) }; return this.Game.GDGlobals_().ImplicitStructureStrings.GetOrDefault(variable, "") }(); _ = value
                    return this.Inverted != GDInstructionOperands_Compare(float64(strings.Compare(value, this.S(2))), this.P(1), 0.0)
                }
            fallthrough
            case "BuiltinCommonInstructions::CompareStrings":
                if strings.HasSuffix(name, ".ObjectName()") && this.State.HasPointerInput() {
                    JavaDesktopDynamic[IGDInstructionOperands](this).Collect(name[0:len(name) - len(".ObjectName()")], this.Selection)
                    for candidate := range Java_DesktopRange[IGDGameLayer](this.Selection) { _ = candidate;
                        if (this.State.Pressing(candidate) || this.State.Clicked(candidate)) && GDInstructionOperands_Compare(float64(strings.Compare(candidate.GDGameLayer_().GdObject.GDObject_().Name, this.S(2))), this.P(1), 0.0) {
                            return !this.Inverted
                        }
                    }
                    return this.Inverted
                }
                return this.Inverted != GDInstructionOperands_Compare(float64(strings.Compare(this.S(0), this.S(2))), this.P(1), 0.0)
            case "TimerPaused":
                return this.Inverted != this.State.TimerPaused(this.S(1))
            case "PauseTimer":
                this.State.PauseTimer(this.S(1), true)
                return true
            case "UnPauseTimer":
                this.State.PauseTimer(this.S(1), false)
                return true
            case "RepeatEveryXSeconds::Repeat":
                return this.Inverted != this.State.RepeatEvery(this.S(1), this.N(2))
            case "Timer":
                return this.Inverted != (this.State.TimerSeconds(this.S(2)) >= this.N(1))
            case "KeyFromTextReleased":
                return this.Inverted != this.State.JustReleased(this.S(1))
            case "CompareTimer":
                return this.Inverted != this.Matches(this.State.TimerSeconds(this.S(1)), 2)
            case "Inventories::HasItem":
                var item string = this.S(2); _ = item
                var itemCount string = "Inventories." + this.S(1) + "." + item + ".Count"; _ = itemCount
                return this.Inverted != (!(len(item) == 0) && this.Variables.Has(this.Scene, itemCount) && Java_NumberDoubleValue((func() any { value := any(this.Variables.Get(this.Scene, itemCount)); if value == nil { var zero any; return zero }; return value.(any) }())) > 0.0)
            case "Inventories::AddItem", "Inventories::RemoveItem":
                return this.BehaviorExpressions.Get(this.Type).ProcessExtensionParams([]any{"", this.S(1), this.S(2)}, make([]int, 3), make([]int64, 3), make([]float32, 3))
            case "Sticker::IsStuck", "Sticker::Sticker::IsStuck":
                {
                    var first int = func() int { if (this.Type == "Sticker::IsStuck") { return 1 }; return 0 }(); _ = first
                    JavaDesktopDynamic[IGDInstructionOperands](this).Collect(this.P(first), this.Selection)
                    var parents *ArrayList = NewArrayList(); _ = parents
                    JavaDesktopDynamic[IGDInstructionOperands](this).Collect(this.P(first + 2), parents)
                    if this.ResultNode >= 0 {
                        var matches *GDInstanceSelection = this.State.Picks(this.ResultNode); _ = matches
                        matches.Reset()
                        var found bool = false; _ = found
                        for child := range Java_DesktopRange[IGDGameLayer](this.Selection) { _ = child;
                            matches.Consider(child)
                            var attached bool = false; _ = attached
                            for parent := range Java_DesktopRange[IGDGameLayer](parents) { _ = parent;
                                if this.State.Attached(child, parent) {
                                    attached = true
                                    break
                                }
                            }
                            if attached != this.Inverted {
                                matches.Include(child)
                                found = true
                            }
                        }
                        return found
                    }
                    for child := range Java_DesktopRange[IGDGameLayer](this.Selection) { _ = child;
                        for parent := range Java_DesktopRange[IGDGameLayer](parents) { _ = parent;
                            if this.State.Attached(child, parent) {
                                return !this.Inverted
                            }
                        }
                    }
                    return this.Inverted
                }
            fallthrough
            case "Distance":
                if this.DistanceTargets {
                    return this.SelectDistanceTargets()
                }
                if this.ResultNode >= 0 {
                    return this.Objects(name, index, picked)
                }
                JavaDesktopDynamic[IGDInstructionOperands](this).Collect(name, this.Selection)
                var destinationsForDistance *ArrayList = NewArrayList(); _ = destinationsForDistance
                JavaDesktopDynamic[IGDInstructionOperands](this).Collect(this.P(1), destinationsForDistance)
                var distanceLimit float64 = this.N(2); _ = distanceLimit
                for from := range Java_DesktopRange[IGDGameLayer](this.Selection) { _ = from;
                    if from.IsDestroyed() {
                        continue
                    }
                    for to := range Java_DesktopRange[IGDGameLayer](destinationsForDistance) { _ = to;
                        if from == to || to.IsDestroyed() {
                            continue
                        }
                        var dx float64 = float64(to.GDGameLayer_().GdObject.CenterX() - from.GDGameLayer_().GdObject.CenterX()); _ = dx
                        var dy float64 = float64(to.GDGameLayer_().GdObject.CenterY() - from.GDGameLayer_().GdObject.CenterY()); _ = dy
                        if this.Inverted != (math.Sqrt(float64(dx * dx + dy * dy)) < distanceLimit) {
                            this.Pick(picked, from)
                            return true
                        }
                    }
                }
                return false
            case "LinkTools::LinkPathFinding::MoveTo", "LinkTools::LinkPathFinding::ForgetPath", "LinkTools::LinkPathFinding::HasReachedNode", "LinkTools::LinkPathFinding::HasReachedDestination", "LinkTools::LinkPathFinding::IsMoving":
                return this.Inverted != GDLinkedGrid_PathAction(this, this.Type[strings.LastIndex(this.Type, string("::")) + 2:])
            case "LinkTools::CanReach":
                return this.CanReach(picked)
            case "LinkTools::CanReachWithMaxWeight", "LinkTools::CanReachWithMaxLength":
                return this.Inverted != GDLinkedGrid_Reach(this, this.ResultNode, (this.Type == "LinkTools::CanReachWithMaxWeight"))
            case "Isometry::SnapObjectToIsometricVirtualGrid":
                return GDLinkedGrid_Snap(this)
            case "LinkTools::LinkIsometricRectangularNeighbors":
                return GDLinkedGrid_LinkIsometric(this)
            case "MinesweeperFunctions::CalculateGridNeighbors":
                return this.CalculateGridNeighbors()
            case "LinkTools::LinkHexagonalNeighbors":
                return this.LinkHexagonalNeighbors(picked)
            case "LinkedObjects::PickObjectsLinkedTo":
                JavaDesktopDynamic[IGDInstructionOperands](this).Collect(this.P(1), this.Selection)
                var sources *ArrayList = NewArrayList(); _ = sources
                JavaDesktopDynamic[IGDInstructionOperands](this).Collect(this.P(2), sources)
                if !sources.IsEmpty() && len(picked) > 0 {
                    var source IGDGameLayer = this.SourceLayer(sources); _ = source
                    sources.Clear()
                    sources.Add(source)
                }
                var linked *GDInstanceSelection = this.State.Picks(this.ResultNode); _ = linked
                linked.Reset()
                var foundLink bool = false; _ = foundLink
                for candidate := range Java_DesktopRange[IGDGameLayer](this.Selection) { _ = candidate;
                    linked.Consider(candidate)
                    for source := range Java_DesktopRange[IGDGameLayer](sources) { _ = source;
                        if candidate.GDGameLayer_().LinkedGDGameLayerList.Contains(source) || source.GDGameLayer_().LinkedGDGameLayerList.Contains(candidate) {
                            linked.Include(candidate)
                            if !foundLink {
                                this.Pick(picked, candidate)
                            }
                            foundLink = true
                            break
                        }
                    }
                }
                return this.Inverted != foundLink
            case "LinkedObjects::RemoveLinkBetween":
                JavaDesktopDynamic[IGDInstructionOperands](this).Collect(this.P(1), this.Selection)
                var linkedPartners *ArrayList = NewArrayList(); _ = linkedPartners
                JavaDesktopDynamic[IGDInstructionOperands](this).Collect(this.P(2), linkedPartners)
                for source := range Java_DesktopRange[IGDGameLayer](this.Selection) { _ = source;
                    for partner := range Java_DesktopRange[IGDGameLayer](linkedPartners) { _ = partner;
                        source.GDGameLayer_().LinkedGDGameLayerList.Remove(partner)
                        partner.GDGameLayer_().LinkedGDGameLayerList.Remove(source)
                    }
                }
                return true
            case "LinkedObjects::RemoveAllLinksOf":
                JavaDesktopDynamic[IGDInstructionOperands](this).Collect(this.P(1), this.Selection)
                for selectedOwner := range Java_DesktopRange[IGDGameLayer](picked) { _ = selectedOwner;
                    if selectedOwner != nil && this.Selection.Contains(selectedOwner) {
                        this.Selection.Clear()
                        this.Selection.Add(selectedOwner)
                        break
                    }
                }
                for linkedOwner := range Java_DesktopRange[IGDGameLayer](this.Selection) { _ = linkedOwner;
                    GDInstruction_UnlinkAll(linkedOwner)
                }
                return true
            case "RectangleMovement::MoveToNearestCorner", "RectangleMovement::MoveAlongBorderOfObject":
                return this.FollowRectangleBorder(picked)
            case "LinkedObjects::LinkObjects":
                JavaDesktopDynamic[IGDInstructionOperands](this).Collect(this.P(1), this.Selection)
                if this.CreatedOrbitTarget && this.Selection.Size() > 1 {
                    Java_SubList(this.Selection, 0, this.Selection.Size() - 1).Clear()
                }
                var partners *ArrayList = NewArrayList(); _ = partners
                JavaDesktopDynamic[IGDInstructionOperands](this).Collect(this.P(2), partners)
                if len(this.InstanceFilters) > 0 && len(picked) == 1 {
                    GDInstruction_RestrictLinkSource(this.Selection, picked[0])
                    GDInstruction_RestrictLinkSource(partners, picked[0])
                }
                if this.NearestNode >= 0 && this.State.NearestByNode.ContainsKey(this.NearestNode) {
                    var nearest IGDGameLayer = Java_CollectionValue[IGDGameLayer](this.State.NearestByNode.Get(this.NearestNode)); _ = nearest
                    if this.Selection.Contains(nearest) {
                        this.Selection.Clear()
                        this.Selection.Add(nearest)
                    }
                    if partners.Contains(nearest) {
                        partners.Clear()
                        partners.Add(nearest)
                    }
                }
                for first := range Java_DesktopRange[IGDGameLayer](this.Selection) { _ = first;
                    for second := range Java_DesktopRange[IGDGameLayer](partners) { _ = second;
                        GDInstruction_Link(first, second)
                    }
                }
                return true
            case "CharacterMovement::ChooseAnimationDirection":
                return this.Objects(this.P(1), index, picked)
            case "PickRandomInstance", "AjoutHasard":
                return this.Objects(func() string { if (len(this.P(1)) == 0) { return name }; return this.P(1) }(), index, picked)
            case "ObjectStack::Contains", "ObjectStack::ContainsAt", "ObjectStack::HasOnTop", "ObjectStack::ContainsBetween":
                return this.Objects(this.P(3), index, picked)
            case "SnapToGrid::SnapObjectToVirtualGrid":
                return this.Objects(this.P(1), index, picked)
            case "AjoutObjConcern", "PickAllInstances":
                JavaDesktopDynamic[IGDInstructionOperands](this).Collect(func() string { if (len(this.P(1)) == 0) { return name }; return this.P(1) }(), this.Selection)
                return !this.Inverted
            case "Raycaster3D::RaycastFromCameraCenter":
                return this.Inverted != this.CastViewRay(picked)
            case "SceneInstancesCount":
                return this.Inverted != this.Matches(float64(JavaDesktopDynamic[IGDInstructionOperands](this).CountInstances(this.P(1), false)), 2)
            case "BuiltinCommonInstructions::CompareNumbers", "Egal":
                return this.Inverted != this.Matches(this.N(0), 1)
            case "RenderToSprite::RenderObject":
                {
                    JavaDesktopDynamic[IGDInstructionOperands](this).Collect(this.P(1), this.Selection)
                    if this.Selection.IsEmpty() {
                        return false
                    }
                    var sprites *ArrayList = NewArrayList(); _ = sprites
                    JavaDesktopDynamic[IGDInstructionOperands](this).Collect(this.P(2), sprites)
                    if sprites.IsEmpty() {
                        return false
                    }
                    var target IGDGameLayer = func() IGDGameLayer { if this.CreatedOrbitTarget { return Java_CollectionValue[IGDGameLayer](sprites.Get(sprites.Size() - 1)) }; return this.SourceLayer(sprites) }(); _ = target
                    return this.State.RenderStroke(this.SourceLayer(this.Selection), target)
                }
            fallthrough
            case "AllBinaryProject::Show":
                {
                    JavaDesktopDynamic[IGDInstructionOperands](this).Collect(this.P(1), this.Selection)
                    if this.Selection.IsEmpty() {
                        return true
                    }
                    var canvas IGDGameLayer = this.PickedViewLayer(); _ = canvas
                    if canvas.GDGameLayer_().RenderView == (*GDRenderView_EMPTY_Access()) {
                        canvas.GDGameLayer_().RenderView = NewGDRenderView()
                    }
                    canvas.GDGameLayer_().RenderView.ShowProject(this.S(2), int(this.N(3)), int(this.N(4)))
                    return true
                }
            fallthrough
            case "RenderToSprite::RenderScene":
                {
                    JavaDesktopDynamic[IGDInstructionOperands](this).Collect(this.P(1), this.Selection)
                    if this.Selection.IsEmpty() {
                        return true
                    }
                    var target IGDGameLayer = this.PickedViewLayer(); _ = target
                    if target.GDGameLayer_().RenderView == (*GDRenderView_EMPTY_Access()) {
                        target.GDGameLayer_().RenderView = NewGDRenderView()
                    }
                    target.GDGameLayer_().RenderView.Capture(this.State.LayerManager, this.State.CameraLeft(""), this.State.CameraTop(""), this.Util.SceneWindowWidth(), this.Util.SceneWindowHeight(), this.P(2))
                    return true
                }
            fallthrough
            case "FixCamera":
                {
                    JavaDesktopDynamic[IGDInstructionOperands](this).Collect(this.P(1), this.Selection)
                    if this.Selection.IsEmpty() {
                        return true
                    }
                    var focus IGDObject = this.PickedViewLayer().GDGameLayer_().GdObject; _ = focus
                    var camera string = this.S(6); _ = camera
                    var width int = this.Util.SceneWindowWidth(); _ = width
                    var height int = this.Util.SceneWindowHeight(); _ = height
                    var left int = max(int(this.N(2)), min(int(this.N(4)) - width, focus.X() + (focus.GDObject_().Width - width) / 2)); _ = left
                    var top int = max(int(this.N(3)), min(int(this.N(5)) - height, focus.Y() + (focus.GDObject_().Height - height) / 2)); _ = top
                    this.State.CenterWorldView(camera, left, top)
                    return true
                }
            fallthrough
            case "CentreCamera", "CenterCameraOnObject":
                JavaDesktopDynamic[IGDInstructionOperands](this).Collect(this.P(1), this.Selection)
                if !this.Selection.IsEmpty() {
                    var focus IGDObject = Java_CollectionValue[IGDGameLayer](this.Selection.Get(0)).GDGameLayer_().GdObject; _ = focus
                    var camera string = this.S(3); _ = camera
                    var left int = focus.X() + focus.GDObject_().Width / 2 - this.Util.SceneWindowWidth() / 2; _ = left
                    var top int = focus.Y() + focus.GDObject_().Height / 2 - this.Util.SceneWindowHeight() / 2; _ = top
                    if this.RoomView {
                        this.State.CenterWorldView(camera, left, top)
                        return true
                    }
                    var physicsTarget bool = this.State.HasPhysics() && this.State.Physics().HasAnchor(Java_CollectionValue[IGDGameLayer](this.Selection.Get(0)), "Center"); _ = physicsTarget
                    if physicsTarget && (strings.EqualFold("yes", this.P(2)) || strings.EqualFold("true", this.P(2))) {
                        this.State.Physics().FollowCamera(camera, Java_CollectionValue[IGDGameLayer](this.Selection.Get(0)))
                    }
                    if this.State.UsesGroupCamera(camera) || this.State.Platforms.HasBodies() || this.State.TopDown.UsesGrid(Java_CollectionValue[IGDGameLayer](this.Selection.Get(0))) || this.State.HasPhysics() {
                        this.State.CenterWorldView(camera, left, top)
                    } else {
                        this.SetCameraOrigin(camera, this.State.CameraLeft(camera) + left, this.State.CameraTop(camera) + top)
                    }
                }
                return true
            case "SceneJustResumed":
                return this.Inverted != this.State.Resumed
            case "WithThreeJS::Rotate3DCameraLikeHead":
                var sign int = func() int { if ("-" == this.P(1)) { return -1 }; return 1 }(); _ = sign
                if ("=" == this.P(1)) {
                    this.State.CameraPitch = 0.0
                    this.State.CameraYaw = 0.0
                }
                if !(len(this.P(2)) == 0) {
                    this.State.CameraPitch += float64(sign) * this.N(2)
                }
                if !(len(this.P(3)) == 0) {
                    this.State.CameraYaw += float64(sign) * this.N(3)
                }
                return true
            case "ChangeTimeScale":
                var scale float64 = this.N(1); _ = scale
                if scale >= 0.0 && Double_IsFinite(scale) {
                    this.State.TimeScale = scale
                }
                return true
            case "ChangeLayerTimeScale":
                var layerScale float64 = this.N(2); _ = layerScale
                if layerScale >= 0.0 && Double_IsFinite(layerScale) {
                    this.State.LayerTimeScale.Put(this.S(1), layerScale)
                }
                return true
            case "TimeScale":
                return this.Inverted != this.Matches(this.State.TimeScale, 1)
            case "CameraCenterX":
                return this.Inverted != this.Matches(float64(this.State.CameraLeft(this.S(3))) + float64(this.Util.SceneWindowWidth()) / 2.0, 1)
            case "CameraCenterY":
                return this.Inverted != this.Matches(float64(this.State.CameraTop(this.S(3))) + float64(this.Util.SceneWindowHeight()) / 2.0, 1)
            case "LayerTimeScale":
                return this.Inverted != this.Matches(this.State.LayerTimeScale.GetOrDefault(this.S(1), 1.0), 2)
            default:
                return this.Objects(name, index, picked)
        }
    panic("unreachable")
}


func (this *GDInstruction) WithNumberFilter(name string, operator string, value string, inverted bool) *GDInstruction {
        this.NumberFilters.Add([]string{name, operator, value, JavaDesktopString(inverted)})
        return this
}


// throws Exception
func (this *GDInstruction) MatchesNumbers(anyType IGDObject) bool {
anyType = JavaDesktopDynamic(anyType)

        for filter := range Java_DesktopRange[[]string](this.NumberFilters) { _ = filter;
            var value float64 = this.NumericVariable(anyType, filter[0]); _ = value
            if strings.EqualFold(filter[3], "true") == GDInstructionOperands_Compare(value, filter[1], JavaDesktopDynamic[IGDInstructionOperands](this).Number(filter[2])) {
                return false
            }
        }
        return true
}


func (this *GDInstruction) WithStringFilter(name string, operator string, text string, inverted bool) *GDInstruction {
        this.StringFilters.Add([]string{name, operator, text, JavaDesktopString(inverted)})
        return this
}


func (this *GDInstruction) WithCaptionFilter(operator string, text string, inverted bool) *GDInstruction {
        this.CaptionFilters.Add([]string{operator, text, JavaDesktopString(inverted)})
        return this
}


// throws Exception
func (this *GDInstruction) MatchesCaptions(layer IGDGameLayer) bool {
layer = JavaDesktopDynamic(layer)

        for filter := range Java_DesktopRange[[]string](this.CaptionFilters) { _ = filter;
            var comparison int = strings.Compare(layer.Text(), JavaDesktopDynamic[IGDInstructionOperands](this).Text(filter[1])); _ = comparison
            if strings.EqualFold(filter[2], "true") == GDInstructionOperands_Compare(float64(comparison), filter[0], 0.0) {
                return false
            }
        }
        return true
}


// throws Exception
func (this *GDInstruction) MatchesStrings(anyType IGDObject) bool {
anyType = JavaDesktopDynamic(anyType)

        for filter := range Java_DesktopRange[[]string](this.StringFilters) { _ = filter;
            var stored string = func() string { if this.Variables.Has(anyType, filter[0]) { return JavaDesktopString(this.Variables.Get(anyType, filter[0])) }; return "" }(); _ = stored
            if strings.EqualFold(filter[3], "true") == GDInstructionOperands_Compare(float64(strings.Compare(stored, JavaDesktopDynamic[IGDInstructionOperands](this).Text(filter[2]))), filter[1], 0.0) {
                return false
            }
        }
        return true
}


func (this *GDInstruction) WithAccumulatedForce() *GDInstruction {
        this.AccumulatedForce = true
        return this
}


func (this *GDInstruction) WithBehaviorAction(node IGDNode, defaults ...string) *GDInstruction {
node = JavaDesktopDynamic(node)

        this.BehaviorAction = true
        this.BehaviorExpressions.Put(this.Type, node)
        this.BehaviorDefaults = defaults
        return this
}


func (this *GDInstruction) WithHealthDefaults(initial string, maximum string) *GDInstruction {
        this.HealthDefaults = [][]string{[]string{"Health", "Number", initial}, []string{"CurrentHealth", "Number", initial}, []string{"MaxHealth", "Number", maximum}}
        return this
}


func (this *GDInstruction) WithSwipe(seconds float64, distance float64) *GDInstruction {
        this.SwipeSeconds = seconds
        this.SwipeDistance = distance
        return this
}


func (this *GDInstruction) WithBehaviorExpression(function string, node IGDNode) *GDInstruction {
node = JavaDesktopDynamic(node)

        this.BehaviorExpressions.Put(function, node)
        return this
}


// throws Exception
func (this *GDInstruction) BehaviorValue(layer IGDGameLayer, function string, argument string) float64 {
layer = JavaDesktopDynamic(layer)

        var name string = strings.ReplaceAll(function, "::this.gdUtil.", "::"); _ = name
        if strings.HasSuffix(name, "::JoystickAngle") {
            return this.State.Joystick(layer, true)
        }
        if strings.HasSuffix(name, "::JoystickForce") {
            return this.State.Joystick(layer, false)
        }
        if strings.HasSuffix(name, ".ObjectStack::Height") {
            return float64(this.State.Stack(layer).Size())
        }
        if strings.HasSuffix(name, ".ObjectStack::HeightOf") {
            var elements *ArrayList = NewArrayList(); _ = elements
            JavaDesktopDynamic[IGDInstructionOperands](this).Collect(strings.TrimSpace(argument), elements)
            if elements.IsEmpty() {
                return float64(-1)
            }
            var stack *ArrayList = this.State.Stack(layer); _ = stack
            if this.Selected < this.Selection.Size() && elements.Contains(Java_CollectionValue[IGDGameLayer](this.Selection.Get(this.Selected))) {
                return float64(stack.IndexOf(Java_CollectionValue[IGDGameLayer](this.Selection.Get(this.Selected))))
            }
            return float64(stack.IndexOf(this.SourceLayer(elements)))
        }
        if strings.HasSuffix(name, ".ObjectSpawner::SpawnerCapacity") {
            return float64(this.State.Spawner(layer).CapacityField)
        }
        if strings.HasSuffix(name, ".ObjectSpawner::SpawnPeriod") {
            return this.State.Spawner(layer).PeriodField
        }
        if strings.HasSuffix(name, "::AimingAngle") || strings.Contains(name, ".PlayingCard::") {
            return this.GDInstructionOperands.BehaviorValue(layer, function, argument)
        }
        var expression IGDNode = Java_CollectionValue[IGDNode](this.BehaviorExpressions.Get(name)); _ = expression
        if expression == nil {
            return this.GDInstructionOperands.BehaviorValue(layer, function, argument)
        }
        var behavior string = name[strings.Index(name, string('.')) + 1:strings.Index(name, string("::"))]; _ = behavior
        var arguments []any = func() []any { if (len(argument) == 0) { return []any{"", layer, behavior} }; return []any{"", layer, behavior, JavaDesktopDynamic[IGDInstructionOperands](this).Number(argument)} }(); _ = arguments
        expression.ProcessExtensionParams(arguments, make([]int, len(arguments)), make([]int64, len(arguments)), make([]float32, len(arguments)))
        return Java_NumberDoubleValue((func() any { value := any(expression.GetReturnValue()); if value == nil { var zero any; return zero }; return value.(any) }()))
}


func (this *GDInstruction) WithButtonFilter(type_ string, inverted bool) *GDInstruction {
        this.ButtonFilter = type_
        this.ButtonInverted = inverted
        return this
}


// throws Exception
func (this *GDInstruction) ButtonMatches(layer IGDGameLayer, type_ string) bool {
layer = JavaDesktopDynamic(layer)

        if !this.State.LayerVisible(layer.GDGameLayer_().GdObject.GDObject_().GdLayerName) {
            return false
        }
        if strings.HasSuffix(type_, "::IsClicked") {
            return this.State.Clicked(layer)
        }
        if strings.HasSuffix(type_, "::IsPressed") {
            return this.State.Pressing(layer)
        }
        if strings.HasSuffix(type_, "::IsPressedOutside") {
            return this.State.PressedOutside(layer)
        }
        var over bool = this.State.Hovered(layer, this.Util.MouseX(), this.Util.MouseY()); _ = over
        if strings.HasSuffix(type_, "::IsHovered") {
            return over && !this.State.Pressing(layer)
        }
        return !over && !this.State.Pressing(layer) && !this.State.PressedOutside(layer)
}


func (this *GDInstruction) WithPointerSelection(name string) *GDInstruction {
        this.PointerSelection = name
        return this
}


func (this *GDInstruction) WithCollisionOrigin(x float64, y float64) *GDInstruction {
        this.OriginX = x
        this.OriginY = y
        return this
}


func (this *GDInstruction) WithPointerSource() *GDInstruction {
        this.PointerSource = true
        return this
}


func (this *GDInstruction) WithPointerFilter() *GDInstruction {
        this.PointerFilter = true
        return this
}


func (this *GDInstruction) WithCreatedMarchingField(width int, height int) *GDInstruction {
        this.FieldCellWidth = width
        this.FieldCellHeight = height
        return this.WithNewestInstance()
}


func (this *GDInstruction) WithNewestStackMember() *GDInstruction {
        this.NewestStackMember = true
        return this
}


func (this *GDInstruction) WithCreatedOrbitTarget() *GDInstruction {
        return this.WithNewestInstance()
}


func (this *GDInstruction) WithNewestInstance() *GDInstruction {
        this.CreatedOrbitTarget = true
        return this
}


func (this *GDInstruction) WithPlatformCollisionSelection() *GDInstruction {
        this.PlatformCollisionSelection = true
        return this
}


func (this *GDInstruction) WithIteratedCollisionTarget() *GDInstruction {
        this.IteratedCollisionTarget = true
        return this
}


func (this *GDInstruction) WithCollisionSlot(slot int) *GDInstruction {
        this.CollisionSlot = slot
        return this
}


func GDInstruction_TileOverlap(map_ IGDGameLayer, left float64, top float64, right float64, bottom float64) bool {
map_ = JavaDesktopDynamic(map_)

GDInstruction_EnsureInitialized()

        var surfaces []int = map_.GDGameLayer_().TileSurfaces; _ = surfaces
        for i := int(0); i < len(surfaces); i += 4 {
            if right > float64(map_.GetXP() + surfaces[i]) && bottom > float64(map_.GetYP() + surfaces[i + 1]) && left < float64(map_.GetXP() + surfaces[i + 2]) && top < float64(map_.GetYP() + surfaces[i + 3]) {
                return true
            }
        }
        return false
}


// throws Exception
func GDInstruction_IntersectsTiles(map_ IGDGameLayer, other IGDGameLayer) bool {
map_ = JavaDesktopDynamic(map_)

other = JavaDesktopDynamic(other)

GDInstruction_EnsureInitialized()

        var surfaces []int = other.GDGameLayer_().TileSurfaces; _ = surfaces
        if Java_SameArray(surfaces, (*GDGameLayer_NO_TILE_SURFACES_Access())) {
            return GDInstruction_TileOverlap(map_, GDInstructionOperands_Property(other.GDGameLayer_().GdObject, "BoundingBoxLeft"), GDInstructionOperands_Property(other.GDGameLayer_().GdObject, "BoundingBoxTop"), GDInstructionOperands_Property(other.GDGameLayer_().GdObject, "BoundingBoxRight"), GDInstructionOperands_Property(other.GDGameLayer_().GdObject, "BoundingBoxBottom"))
        }
        for i := int(0); i < len(surfaces); i += 4 {
            if GDInstruction_TileOverlap(map_, float64(other.GetXP() + surfaces[i]), float64(other.GetYP() + surfaces[i + 1]), float64(other.GetXP() + surfaces[i + 2]), float64(other.GetYP() + surfaces[i + 3])) {
                return true
            }
        }
        return false
}


func GDInstruction_OrbitContact(surface IGDObject, moving IGDObject, contact []float64) bool {
surface = JavaDesktopDynamic(surface)

moving = JavaDesktopDynamic(moving)

GDInstruction_EnsureInitialized()

        var angle float64 = (float64(surface.Angle()) * math.Pi / 180); _ = angle
        var cos float64 = math.Cos(float64(angle)); _ = cos
        var sin float64 = math.Sin(float64(angle)); _ = sin
        var dx float64 = float64(moving.CenterX() - surface.CenterX()); _ = dx
        var dy float64 = float64(moving.CenterY() - surface.CenterY()); _ = dy
        var c float64 = max(cos, -(cos)); _ = c
        var s float64 = max(sin, -(sin)); _ = s
        if 2.0 * max(dx, -(dx)) > float64(moving.GDObject_().Width) + c * float64(surface.GDObject_().Width) + s * float64(surface.GDObject_().Height) || 2.0 * max(dy, -(dy)) > float64(moving.GDObject_().Height) + s * float64(surface.GDObject_().Width) + c * float64(surface.GDObject_().Height) {
            return false
        }
        var u float64 = dx * cos + dy * sin; _ = u
        var v float64 = dy * cos - dx * sin; _ = v
        var along float64 = (float64(surface.GDObject_().Width) + c * float64(moving.GDObject_().Width) + s * float64(moving.GDObject_().Height)) * 0.5 - max(u, -(u)); _ = along
        var across float64 = (float64(surface.GDObject_().Height) + s * float64(moving.GDObject_().Width) + c * float64(moving.GDObject_().Height)) * 0.5 - max(v, -(v)); _ = across
        if along < 0.0 || across < 0.0 {
            return false
        }
        if len(contact) == 3 {
            var sign float64 = math.Copysign(float64(1.0), float64(func() float64 { if along < across { return u }; return v }())); _ = sign
            contact[0] = sign * (func() float64 { if along < across { return cos }; return -sin }())
            contact[1] = sign * (func() float64 { if along < across { return sin }; return cos }())
            contact[2] = min(along, across) + 1.0
        }
        return true
}


func GDInstruction_FieldContact(field *GDMarchingField, body IGDGameLayer, displacement []float64) bool {
body = JavaDesktopDynamic(body)

GDInstruction_EnsureInitialized()

        var left float64 = GDInstructionOperands_EdgeCoordinate(body, "BoundingBoxLeft"); _ = left
        var right float64 = GDInstructionOperands_EdgeCoordinate(body, "BoundingBoxRight"); _ = right
        var top float64 = GDInstructionOperands_EdgeCoordinate(body, "BoundingBoxTop"); _ = top
        var bottom float64 = GDInstructionOperands_EdgeCoordinate(body, "BoundingBoxBottom"); _ = bottom
        var west float64 = 0.0; _ = west
        var east float64 = 0.0; _ = east
        var north float64 = 0.0; _ = north
        var south float64 = 0.0; _ = south
        var bounds []int = field.Hitboxes(); _ = bounds
        for i := int(0); i < len(bounds); i += 4 {
            var x int = bounds[i]; _ = x
            var y int = bounds[i + 1]; _ = y
            var endX int = x + bounds[i + 2]; _ = endX
            var endY int = y + bounds[i + 3]; _ = endY
            if right <= float64(x) || left >= float64(endX) || top >= float64(endY) || bottom <= float64(y) {
                continue
            }
            if len(displacement) == 0 {
                return true
            }
            west = max(west, right - float64(x))
            east = max(east, float64(endX) - left)
            north = max(north, bottom - float64(y))
            south = max(south, float64(endY) - top)
        }
        if west == 0.0 {
            return false
        }
        var dx float64 = func() float64 { if west < east { return -math.Ceil(float64(west)) }; return math.Ceil(float64(east)) }(); _ = dx
        var dy float64 = func() float64 { if north < south { return -math.Ceil(float64(north)) }; return math.Ceil(float64(south)) }(); _ = dy
        displacement[0] = func() float64 { if max(dx, -(dx)) < max(dy, -(dy)) { return dx }; return 0.0 }()
        displacement[1] = func() float64 { if max(dx, -(dx)) < max(dy, -(dy)) { return 0.0 }; return dy }()
        return true
}


// throws Exception
func GDInstruction_Intersects(first IGDGameLayer, second IGDGameLayer) bool {
first = JavaDesktopDynamic(first)

second = JavaDesktopDynamic(second)

GDInstruction_EnsureInitialized()

        if first == second || first.IsDestroyed() || second.IsDestroyed() {
            return false
        }
        if first.GDGameLayer_().Field != (*GDMarchingField_EMPTY_Access()) {
            return GDInstruction_FieldContact(first.GDGameLayer_().Field, second, (*GDInstruction_NO_CONTACT_Access()))
        }
        if second.GDGameLayer_().Field != (*GDMarchingField_EMPTY_Access()) {
            return GDInstruction_FieldContact(second.GDGameLayer_().Field, first, (*GDInstruction_NO_CONTACT_Access()))
        }
        if first.HasPathBox() && second.HasPathBox() {
            return first.PathContact(second)
        }
        var a IGDObject = first.GDGameLayer_().GdObject; _ = a
        var b IGDObject = second.GDGameLayer_().GdObject; _ = b
        if b.GDObject_().OrbitSurface && int(a.Angle()) == 0 {
            return GDInstruction_OrbitContact(b, a, (*GDInstruction_NO_CONTACT_Access()))
        }
        if a.GDObject_().OrbitSurface && int(b.Angle()) == 0 {
            return GDInstruction_OrbitContact(a, b, (*GDInstruction_NO_CONTACT_Access()))
        }
        if int(a.Angle()) == 0 && int(b.Angle()) == 0 && a.GDObject_().Width > 0 && a.GDObject_().Height > 0 && b.GDObject_().Width > 0 && b.GDObject_().Height > 0 {
            if len(a.CollisionParts()) > 0 && len(b.CollisionParts()) == 0 {
                return a.IntersectsCenteredParts(b)
            }
            if len(b.CollisionParts()) > 0 && len(a.CollisionParts()) == 0 {
                return b.IntersectsCenteredParts(a)
            }
        }
        if a.GDObject_().Width > 0 && b.GDObject_().Width > 0 && a.GDObject_().Height > 0 && b.GDObject_().Height > 0 && (GDInstructionOperands_Property(a, "BoundingBoxRight") < GDInstructionOperands_Property(b, "BoundingBoxLeft") || GDInstructionOperands_Property(b, "BoundingBoxRight") < GDInstructionOperands_Property(a, "BoundingBoxLeft") || GDInstructionOperands_Property(a, "BoundingBoxBottom") < GDInstructionOperands_Property(b, "BoundingBoxTop") || GDInstructionOperands_Property(b, "BoundingBoxBottom") < GDInstructionOperands_Property(a, "BoundingBoxTop")) {
            return false
        }
        if !Java_SameArray(first.GDGameLayer_().TileSurfaces, (*GDGameLayer_NO_TILE_SURFACES_Access())) {
            return GDInstruction_IntersectsTiles(first, second)
        }
        if !Java_SameArray(second.GDGameLayer_().TileSurfaces, (*GDGameLayer_NO_TILE_SURFACES_Access())) {
            return GDInstruction_IntersectsTiles(second, first)
        }
        if b.GDObject_().Width == 0 && b.GDObject_().Height == 0 && a.GDObject_().Width > 0 && a.GDObject_().Height > 0 {
            return second.GetCollidableInferface().IsCollision(second, first)
        }
        return first.GetCollidableInferface().IsCollision(first, second)
}


func GDInstruction_RestrictLinkSource(layers *ArrayList, source IGDGameLayer) {
source = JavaDesktopDynamic(source)

GDInstruction_EnsureInitialized()

        if layers.Contains(source) {
            layers.Clear()
            layers.Add(source)
        }
}


// throws Exception
func (this *GDInstruction) FollowRectangleBorder(picked []IGDGameLayer) bool {
        JavaDesktopDynamic[IGDInstructionOperands](this).Collect(this.P(1), this.Selection)
        if len(picked) == 1 {
            GDInstruction_RestrictLinkSource(this.Selection, picked[0])
        }
        var centers *ArrayList = NewArrayList(); _ = centers
        JavaDesktopDynamic[IGDInstructionOperands](this).Collect(this.P(3), centers)
        var chooseCorner bool = (this.Type == "RectangleMovement::MoveToNearestCorner"); _ = chooseCorner
        for moving := range Java_DesktopRange[IGDGameLayer](this.Selection) { _ = moving;
            if moving.IsDestroyed() || moving.GDGameLayer_().RectanglePath == (*GDRectanglePath_EMPTY_Access()) {
                continue
            }
            var selectedCenter int = -1; _ = selectedCenter
            var distance float64 = float64(Double_POSITIVE_INFINITY); _ = distance
            for i := int(0); i < centers.Size(); i++ {
                var center IGDGameLayer = Java_CollectionValue[IGDGameLayer](centers.Get(i)); _ = center
                if moving == center || center.IsDestroyed() {
                    continue
                }
                if moving.GDGameLayer_().LinkedGDGameLayerList.Contains(center) {
                    selectedCenter = i
                    break
                }
                var nextDistance float64 = GDInstructionOperands_DistanceToClosestEdge(center, moving); _ = nextDistance
                if nextDistance < distance {
                    distance = nextDistance
                    selectedCenter = i
                }
            }
            if selectedCenter < 0 {
                continue
            }
            var center IGDGameLayer = Java_CollectionValue[IGDGameLayer](centers.Get(selectedCenter)); _ = center
            if !moving.GDGameLayer_().LinkedGDGameLayerList.Contains(center) {
                GDInstruction_Link(moving, center)
                this.Variables.Set(moving.GDGameLayer_().GdObject, "__RectangleMovement.Linked", true)
                this.Variables.Set(moving.GDGameLayer_().GdObject, "__RectangleMovement.DistanceToClosestEdge", distance)
            }
            var path *GDRectanglePath = moving.GDGameLayer_().RectanglePath; _ = path
            path.Set("SetLeft", GDInstructionOperands_EdgeCoordinate(center, "BoundingBoxLeft"))
            path.Set("SetRight", GDInstructionOperands_EdgeCoordinate(center, "BoundingBoxRight"))
            path.Set("SetTop", GDInstructionOperands_EdgeCoordinate(center, "BoundingBoxTop"))
            path.Set("SetBottom", GDInstructionOperands_EdgeCoordinate(center, "BoundingBoxBottom"))
            if chooseCorner {
                path.NearestCorner(GDInstructionOperands_MovingCenter(moving, true), GDInstructionOperands_MovingCenter(moving, false))
            }
        }
        return true
}


func (this *GDInstruction) WithUnlinkOnDelete() *GDInstruction {
        this.UnlinkOnDelete = true
        return this
}


// throws Exception
func GDInstruction_UnlinkAll(owner IGDGameLayer) {
owner = JavaDesktopDynamic(owner)

GDInstruction_EnsureInitialized()

        var links IBasicArrayList = owner.GDGameLayer_().LinkedGDGameLayerList; _ = links
        for n := int(links.Size() - 1); n >= 0; n-- {
            var partner IGDGameLayer = func() IGDGameLayer { value := any(links.Get(n)); if value == nil { var zero IGDGameLayer; return zero }; return value.(IGDGameLayer) }(); _ = partner
            partner.GDGameLayer_().LinkedGDGameLayerList.Remove(owner)
        }
        links.Clear()
}


// throws Exception
func GDInstruction_Link(first IGDGameLayer, second IGDGameLayer) {
first = JavaDesktopDynamic(first)

second = JavaDesktopDynamic(second)

GDInstruction_EnsureInitialized()

        if first == second || first.IsDestroyed() || second.IsDestroyed() {
            return
        }
        if !first.GDGameLayer_().LinkedGDGameLayerList.Contains(second) {
            first.GDGameLayer_().LinkedGDGameLayerList.Add(second)
        }
        if !second.GDGameLayer_().LinkedGDGameLayerList.Contains(first) {
            second.GDGameLayer_().LinkedGDGameLayerList.Add(first)
        }
}


func GDInstruction_BombCoordinate(position int) int {
GDInstruction_EnsureInitialized()

        return int(int64(math.Floor(float64(float64(position) / float64(GDInstruction_BOMB_CELL)) + 0.5))) * GDInstruction_BOMB_CELL
}


// throws Exception
func (this *GDInstruction) CanPutBomb(player IGDGameLayer) bool {
player = JavaDesktopDynamic(player)

        var settings string = "__behavior." + this.P(1) + "."; _ = settings
        var capacity int = int(this.NumericVariable(player.GDGameLayer_().GdObject, settings + "BombCapacity")); _ = capacity
        var id int = int(this.NumericVariable(player.GDGameLayer_().GdObject, settings + "Id")); _ = id
        var x int = GDInstruction_BombCoordinate(player.GDGameLayer_().GdObject.X()); _ = x
        var y int = GDInstruction_BombCoordinate(player.GDGameLayer_().GdObject.Y()); _ = y
        this.CollectScene(this.P(2), this.State.BombCandidates)
        var owned int = 0; _ = owned
        for bomb := range Java_DesktopRange[IGDGameLayer](this.State.BombCandidates) { _ = bomb;
            if bomb.IsDestroyed() {
                continue
            }
            if bomb.GDGameLayer_().GdObject.X() == x && bomb.GDGameLayer_().GdObject.Y() == y {
                return false
            }
            if this.NumericVariable(bomb.GDGameLayer_().GdObject, "__behavior." + this.P(3) + ".PlayerId") == float64(id) {
                owned++
            }
        }
        return owned < capacity
}


// throws Exception
func (this *GDInstruction) PutBomb(player IGDGameLayer) {
player = JavaDesktopDynamic(player)

        var factory *GDExtensionObjectList = Java_CollectionValue[*GDExtensionObjectList](this.NamedObjects.Get(this.P(2))); _ = factory
        if factory == nil || !this.CanPutBomb(player) {
            return
        }
        var settings string = "__behavior." + this.P(1) + "."; _ = settings
        var id int = int(this.NumericVariable(player.GDGameLayer_().GdObject, settings + "Id")); _ = id
        var range_ int = int(this.NumericVariable(player.GDGameLayer_().GdObject, settings + "BombRange")); _ = range_
        var x int = GDInstruction_BombCoordinate(player.GDGameLayer_().GdObject.X()); _ = x
        var y int = GDInstruction_BombCoordinate(player.GDGameLayer_().GdObject.Y()); _ = y
        var bomb IGDGameLayer = factory.Create(this.State, x, y, ""); _ = bomb
        var behavior string = "__behavior." + this.P(3) + "."; _ = behavior
        this.Variables.Set(bomb.GDGameLayer_().GdObject, behavior + "PlayerId", id)
        this.Variables.Set(bomb.GDGameLayer_().GdObject, this.P(3) + "::PlayerId", id)
        this.Variables.Set(bomb.GDGameLayer_().GdObject, behavior + "ExplosionRange", range_)
        this.Variables.Set(bomb.GDGameLayer_().GdObject, "IsOverlaping." + JavaDesktopString(id), true)
        this.State.ResetObjectTimer(bomb, "Detonator")
        bomb.GDGameLayer_().GdObject.GDObject_().ZOrder = bomb.GDGameLayer_().GdObject.GDObject_().PlacementDepthBase + y + GDInstruction_BOMB_DEPTH
        bomb.MoveDXYZ(0, 0, bomb.GDGameLayer_().GdObject.GDObject_().ZOrder - bomb.GetZP())
        this.State.UpdateDepth(bomb)
}


// throws Exception
func (this *GDInstruction) BombContact(player IGDGameLayer, allow bool) {
player = JavaDesktopDynamic(player)

        var key string = "IsOverlaping." + JavaDesktopString(int(this.NumericVariable(player.GDGameLayer_().GdObject, "__behavior." + this.P(1) + ".Id"))); _ = key
        this.CollectScene(this.P(2), this.State.BombCandidates)
        for bomb := range Java_DesktopRange[IGDGameLayer](this.State.BombCandidates) { _ = bomb;
            if bomb.IsDestroyed() {
                continue
            }
            var touching bool = GDInstruction_Intersects(player, bomb); _ = touching
            if allow {
                if touching {
                    this.Variables.Set(bomb.GDGameLayer_().GdObject, key, true)
                }
                continue
            }
            if Java_Equals(true, this.Variables.Get(bomb.GDGameLayer_().GdObject, key)) {
                var distance float64 = math.Hypot(float64(player.GDGameLayer_().GdObject.CenterX() - bomb.GDGameLayer_().GdObject.CenterX()), float64(player.GDGameLayer_().GdObject.CenterY() - bomb.GDGameLayer_().GdObject.CenterY())); _ = distance
                if distance <= float64(GDInstruction_BOMB_CLEARANCE) {
                    continue
                }
                this.Variables.Set(bomb.GDGameLayer_().GdObject, key, false)
            }
            if touching {
                this.State.TopDown.Separate(player, bomb)
            }
        }
}


// throws Exception
func (this *GDInstruction) CalculateGridNeighbors() bool {
        JavaDesktopDynamic[IGDInstructionOperands](this).Collect(this.P(1), this.Selection)
        var neighbors *ArrayList = NewArrayList(); _ = neighbors
        JavaDesktopDynamic[IGDInstructionOperands](this).Collect(this.P(2), neighbors)
        for cell := range Java_DesktopRange[IGDGameLayer](this.Selection) { _ = cell;
            if cell.IsDestroyed() {
                continue
            }
            var tile IGDObject = cell.GDGameLayer_().GdObject; _ = tile
            var centerX int = tile.CenterX(); _ = centerX
            var centerY int = tile.CenterY(); _ = centerY
            var count int = 0; _ = count
            for row := int(-1); row <= 1; row++ {
                for column := int(-1); column <= 1; column++ {
                    var x int = centerX + column * tile.GDObject_().Width; _ = x
                    var y int = centerY + row * tile.GDObject_().Width; _ = y
                    for neighbor := range Java_DesktopRange[IGDGameLayer](neighbors) { _ = neighbor;
                        if neighbor == cell || neighbor.IsDestroyed() {
                            continue
                        }
                        if this.LinkPoint(neighbor, float64(x) + this.OriginX * float64(max(neighbor.GDGameLayer_().GdObject.GDObject_().ScaleX, -(neighbor.GDGameLayer_().GdObject.GDObject_().ScaleX))), float64(y) + this.OriginY * float64(max(neighbor.GDGameLayer_().GdObject.GDObject_().ScaleY, -(neighbor.GDGameLayer_().GdObject.GDObject_().ScaleY)))) {
                            count++
                            break
                        }
                    }
                }
            }
            this.Variables.Set(tile, GDInstructionOperands_GRID_NEIGHBORS, count)
        }
        return true
}


// throws Exception
func (this *GDInstruction) LinkHexagonalNeighbors(picked []IGDGameLayer) bool {
        JavaDesktopDynamic[IGDInstructionOperands](this).Collect(this.P(1), this.Selection)
        if len(picked) == 1 {
            GDInstruction_RestrictLinkSource(this.Selection, picked[0])
        }
        var neighbors *ArrayList = NewArrayList(); _ = neighbors
        JavaDesktopDynamic[IGDInstructionOperands](this).Collect(this.P(2), neighbors)
        var width float64 = this.N(3); _ = width
        var row float64 = this.N(4) * 0.75; _ = row
        for source := range Java_DesktopRange[IGDGameLayer](this.Selection) { _ = source;
            if source.IsDestroyed() {
                continue
            }
            for neighbor := range Java_DesktopRange[IGDGameLayer](neighbors) { _ = neighbor;
                if neighbor == source || neighbor.IsDestroyed() {
                    continue
                }
                var x float64 = float64(source.GDGameLayer_().GdObject.X()) + this.OriginX * float64(max(neighbor.GDGameLayer_().GdObject.GDObject_().ScaleX, -(neighbor.GDGameLayer_().GdObject.GDObject_().ScaleX))); _ = x
                var y float64 = float64(source.GDGameLayer_().GdObject.Y()) + this.OriginY * float64(max(neighbor.GDGameLayer_().GdObject.GDObject_().ScaleY, -(neighbor.GDGameLayer_().GdObject.GDObject_().ScaleY))); _ = y
                if this.LinkPoint(neighbor, x + width, y) || this.LinkPoint(neighbor, x - width, y) || this.LinkPoint(neighbor, x + width / 2.0, y + row) || this.LinkPoint(neighbor, x - width / 2.0, y + row) || this.LinkPoint(neighbor, x + width / 2.0, y - row) || this.LinkPoint(neighbor, x - width / 2.0, y - row) {
                    GDInstruction_Link(source, neighbor)
                }
            }
        }
        return true
}


func (this *GDInstruction) LinkPoint(neighbor IGDGameLayer, x float64, y float64) bool {
neighbor = JavaDesktopDynamic(neighbor)

        return this.State.Platforms.Contains(neighbor, int(int64(math.Floor(float64(x) + 0.5))), int(int64(math.Floor(float64(y) + 0.5))))
}


// throws Exception
func (this *GDInstruction) CanReach(picked []IGDGameLayer) bool {
        var result *GDInstanceSelection = this.State.Picks(this.ResultNode); _ = result
        result.Reset()
        this.CollectScene(this.P(1), this.Selection)
        for candidate := range Java_DesktopRange[IGDGameLayer](this.Selection) { _ = candidate;
            result.Consider(candidate)
        }
        JavaDesktopDynamic[IGDInstructionOperands](this).Collect(this.P(1), this.Selection)
        var remaining *JavaTypedMap[IGDGameLayer, bool] = NewJavaTypedMap[IGDGameLayer, bool](); _ = remaining
        for candidate := range Java_DesktopRange[IGDGameLayer](this.Selection) { _ = candidate;
            if !candidate.IsDestroyed() {
                remaining.Put(candidate, true)
            }
        }
        var queue *ArrayList = NewArrayList(); _ = queue
        JavaDesktopDynamic[IGDInstructionOperands](this).Collect(this.P(2), queue)
        var head int = 0; _ = head
        var distance int = 0; _ = distance
        var found bool = false; _ = found
        for head < queue.Size() {
            var end int = queue.Size(); _ = end
            for head < end {
                var source IGDGameLayer = Java_CollectionValue[IGDGameLayer](queue.Get(Java_PostIncrement(&head))); _ = source
                if source.IsDestroyed() {
                    continue
                }
                if distance == 0 {
                    this.Variables.Set(source.GDGameLayer_().GdObject, "__linkTools.weightSum", 0)
                }
                var links IBasicArrayList = source.GDGameLayer_().LinkedGDGameLayerList; _ = links
                for i := int(0); i < links.Size(); i++ {
                    var adjacent IGDGameLayer = func() IGDGameLayer { value := any(links.Get(i)); if value == nil { var zero IGDGameLayer; return zero }; return value.(IGDGameLayer) }(); _ = adjacent
                    if remaining.Hashtable.Remove(adjacent) == nil {
                        continue
                    }
                    result.Include(adjacent)
                    this.Variables.Set(adjacent.GDGameLayer_().GdObject, "__linkTools.weightSum", distance + 1)
                    queue.Add(adjacent)
                    if !found {
                        this.Pick(picked, adjacent)
                    }
                    found = true
                }
            }
            distance++
        }
        return this.Inverted != found
}


func (this *GDInstruction) WithCollisionPair(output int, moving bool) *GDInstruction {
        this.ResultNode = output
        this.PairSelection = true
        this.MovingPair = moving
        return this
}


// throws Exception
func (this *GDInstruction) SelectPhysicsPairs() bool {
        var matches *GDInstanceSelection = this.State.Picks(this.ResultNode); _ = matches
        matches.Reset()
        var targets *ArrayList = NewArrayList(); _ = targets
        JavaDesktopDynamic[IGDInstructionOperands](this).Collect(this.P(2), targets)
        var started bool = (this.Type == "Physics2::CollisionStarted"); _ = started
        for layer := range Java_DesktopRange[IGDGameLayer](this.Selection) { _ = layer;
            matches.Consider(layer)
        }
        if !this.Inverted {
            for target := range Java_DesktopRange[IGDGameLayer](targets) { _ = target;
                matches.Consider(target)
            }
        }
        var found bool = false; _ = found
        for layer := range Java_DesktopRange[IGDGameLayer](this.Selection) { _ = layer;
            if layer.IsDestroyed() {
                continue
            }
            var hit bool = false; _ = hit
            for target := range Java_DesktopRange[IGDGameLayer](targets) { _ = target;
                if layer != target && !target.IsDestroyed() && this.State.Physics().Touching(layer, target, started) {
                    hit = true
                    if !this.Inverted {
                        matches.Include(target)
                    }
                }
            }
            if hit != this.Inverted {
                matches.Include(layer)
                found = true
            }
        }
        return found
}


// throws Exception
func (this *GDInstruction) SelectPair() bool {
        var matches *GDInstanceSelection = this.State.Picks(this.ResultNode); _ = matches
        matches.Reset()
        var targets *ArrayList = NewArrayList(); _ = targets
        JavaDesktopDynamic[IGDInstructionOperands](this).Collect(this.P(1), targets)
        for layer := range Java_DesktopRange[IGDGameLayer](this.Selection) { _ = layer;
            matches.Consider(layer)
        }
        for layer := range Java_DesktopRange[IGDGameLayer](targets) { _ = layer;
            matches.Consider(layer)
        }
        var found bool = false; _ = found
        for source := range Java_DesktopRange[IGDGameLayer](this.Selection) { _ = source;
            if source.IsDestroyed() {
                continue
            }
            var blocked bool = false; _ = blocked
            for target := range Java_DesktopRange[IGDGameLayer](targets) { _ = target;
                if source == target || target.IsDestroyed() {
                    continue
                }
                var a IGDObject = source.GDGameLayer_().GdObject; _ = a
                var b IGDObject = target.GDGameLayer_().GdObject; _ = b
                var x float64 = float64(a.X()) - a.GDObject_().BoxOriginX * float64(max(a.GDObject_().ScaleX, -(a.GDObject_().ScaleX))); _ = x
                var y float64 = float64(a.Y()) - a.GDObject_().BoxOriginY * float64(max(a.GDObject_().ScaleY, -(a.GDObject_().ScaleY))); _ = y
                var u float64 = float64(b.X()) - b.GDObject_().BoxOriginX * float64(max(b.GDObject_().ScaleX, -(b.GDObject_().ScaleX))); _ = u
                var v float64 = float64(b.Y()) - b.GDObject_().BoxOriginY * float64(max(b.GDObject_().ScaleY, -(b.GDObject_().ScaleY))); _ = v
                if x + float64(a.GDObject_().Width) <= u || x >= u + float64(b.GDObject_().Width) || y + float64(a.GDObject_().Height) <= v || y >= v + float64(b.GDObject_().Height) {
                    continue
                }
                if this.Inverted {
                    blocked = true
                    break
                }
                if this.MovingPair {
                    if this.PairFrame == this.State.FrameIndex() && this.PreviousPairX == a.X() && this.PreviousPairY == a.Y() {
                        panic(errors.New(JavaDesktopString("Collision loop did not move " + a.GDObject_().Name)))
                    }
                    this.PairFrame = this.State.FrameIndex()
                    this.PreviousPairX = a.X()
                    this.PreviousPairY = a.Y()
                }
                matches.Include(source)
                matches.Include(target)
                return true
            }
            if this.Inverted && !blocked {
                matches.Include(source)
                found = true
            }
        }
        return found
}


func (this *GDInstruction) SaveActionPair(source IGDGameLayer, target IGDGameLayer) {
source = JavaDesktopDynamic(source)

target = JavaDesktopDynamic(target)

        this.CollisionContext[0] = source
        this.CollisionContext[1] = target
        this.Pick(this.CollisionContext, source)
        var targetIndex int = this.CollisionActionOffset + this.CollisionSlot; _ = targetIndex
        if this.CollisionSlot >= 0 && targetIndex < len(this.CollisionContext) {
            this.CollisionContext[targetIndex] = target
        }
}


// throws Exception
func (this *GDInstruction) FilteredContact(source IGDGameLayer, target IGDGameLayer) bool {
source = JavaDesktopDynamic(source)

target = JavaDesktopDynamic(target)

        var a IGDObject = source.GDGameLayer_().GdObject; _ = a
        var b IGDObject = target.GDGameLayer_().GdObject; _ = b
        if len(this.Parameters) > 4 && int(a.Angle()) == 0 && int(b.Angle()) == 0 {
            var tolerance int = func() int { if ("yes" == this.P(4)) { return 1 }; return 0 }(); _ = tolerance
            return a.X() + a.GDObject_().Width >= b.X() + tolerance && b.X() + b.GDObject_().Width >= a.X() + tolerance && a.Y() + a.GDObject_().Height >= b.Y() + tolerance && b.Y() + b.GDObject_().Height >= a.Y() + tolerance
        }
        return GDInstruction_Intersects(source, target)
}


// throws Exception
func (this *GDInstruction) CollisionSelection(picked []IGDGameLayer) bool {
        var targets *ArrayList = NewArrayList(); _ = targets
        JavaDesktopDynamic[IGDInstructionOperands](this).Collect(this.P(1), targets)
        var filter bool = (this.Type == "CollisionNP"); _ = filter
        var selection *GDInstanceSelection = this.State.Picks(this.ResultNode); _ = selection
        if filter {
            selection.Reset()
        }
        var matched bool = false; _ = matched
        for source := range Java_DesktopRange[IGDGameLayer](this.Selection) { _ = source;
            if source.IsDestroyed() {
                continue
            }
            var overlap bool = false; _ = overlap
            for target := range Java_DesktopRange[IGDGameLayer](targets) { _ = target;
                if source == target || target.IsDestroyed() {
                    continue
                }
                overlap = func() bool { if filter { return this.FilteredContact(source, target) }; return GDInstruction_Intersects(source, target) }()
                if overlap {
                    if filter && !matched && !this.Inverted && this.CollisionActionOffset >= 0 {
                        this.SaveActionPair(source, target)
                    }
                    break
                }
            }
            if filter {
                selection.Consider(source)
                if this.Inverted != overlap {
                    if !matched {
                        this.Pick(picked, source)
                        this.Pick(this.CreateSource, source)
                    }
                    selection.Include(source)
                    matched = true
                }
            } else if overlap != (this.Type == "AllCollide") {
                return this.Inverted
            }
        }
        return func() bool { if filter { return matched }; return !this.Inverted }()
}


// throws Exception
func (this *GDInstruction) Colliding(picked []IGDGameLayer) bool {
        var candidates *ArrayList = NewArrayList(); _ = candidates
        JavaDesktopDynamic[IGDInstructionOperands](this).Collect(this.P(1), candidates)
        if this.IteratedCollisionTarget && this.CollisionSlot >= 0 && this.CollisionSlot < len(picked) {
            var iteration IGDGameLayer = picked[this.CollisionSlot]; _ = iteration
            if !candidates.Contains(iteration) {
                return this.Inverted
            }
            candidates.Clear()
            candidates.Add(iteration)
        }
        if this.TargetCollision >= 0 {
            var hits *GDInstanceSelection = this.State.Picks(this.TargetCollision); _ = hits
            hits.Reset()
            var found bool = false; _ = found
            for second := range Java_DesktopRange[IGDGameLayer](candidates) { _ = second;
                hits.Consider(second)
                if second.IsDestroyed() {
                    continue
                }
                var contact bool = false; _ = contact
                for first := range Java_DesktopRange[IGDGameLayer](this.Selection) { _ = first;
                    if first != second && !first.IsDestroyed() && this.FilteredContact(first, second) {
                        contact = true
                        if this.CollisionActionOffset >= 0 {
                            this.SaveActionPair(first, second)
                        } else {
                            this.Pick(this.CollisionContext, first)
                        }
                        if this.CollisionSlot >= 0 && this.CollisionSlot < len(this.CollisionContext) {
                            this.CollisionContext[this.CollisionSlot] = second
                        }
                        break
                    }
                }
                if !Java_SameArray(contact, this.Inverted) {
                    hits.Include(second)
                    found = true
                }
            }
            return found
        }
        for first := range Java_DesktopRange[IGDGameLayer](this.Selection) { _ = first;
            if first.IsDestroyed() {
                continue
            }
            for second := range Java_DesktopRange[IGDGameLayer](candidates) { _ = second;
                if first == second || second.IsDestroyed() {
                    continue
                }
                if GDInstruction_Intersects(first, second) {
                    if this.Inverted {
                        return false
                    }
                    if this.CollisionActionOffset >= 0 {
                        this.SaveActionPair(first, second)
                    }
                    this.Pick(picked, first)
                    if this.CollisionSlot >= 0 && this.CollisionSlot < len(picked) {
                        picked[this.CollisionSlot] = second
                    }
                    return true
                }
            }
        }
        return this.Inverted
}


// throws Exception
func (this *GDInstruction) DragCamera() {
        if this.State.StartedTouches() > 0 && !this.State.HasPointer(this.CameraPointer) {
            this.CameraPointer = this.State.StartedId(0)
            this.PreviousPointerX = this.State.TouchCoordinate(this.CameraPointer, true)
            this.PreviousPointerY = this.State.TouchCoordinate(this.CameraPointer, false)
        }
        if !this.State.HasPointer(this.CameraPointer) {
            this.CameraPointer = -1
            return
        }
        var name string = this.S(2); _ = name
        var direction string = this.S(3); _ = direction
        var x int = this.State.TouchCoordinate(this.CameraPointer, true); _ = x
        var y int = this.State.TouchCoordinate(this.CameraPointer, false); _ = y
        var dx int = func() int { if (direction == "vertical") { return 0 }; return this.PreviousPointerX - x }(); _ = dx
        var dy int = func() int { if (direction == "horizontal") { return 0 }; return this.PreviousPointerY - y }(); _ = dy
        this.PreviousPointerX = x
        this.PreviousPointerY = y
        if this.RoomView {
            var zoom float64 = this.State.CameraZoom(name); _ = zoom
            this.State.CenterWorldView(name, this.State.CameraLeft(name) + int(int64(math.Floor(float64(float64(dx) / zoom) + 0.5))), this.State.CameraTop(name) + int(int64(math.Floor(float64(float64(dy) / zoom) + 0.5))))
            return
        }
        this.SetCameraOrigin(name, this.State.CameraLeft(name) + dx, this.State.CameraTop(name) + dy)
}


func (this *GDInstruction) WithDistanceTargets(output int) *GDInstruction {
        this.DistanceTargets = true
        this.ResultNode = output
        return this
}


// throws Exception
func (this *GDInstruction) SelectDistanceTargets() bool {
        var result *GDInstanceSelection = this.State.Picks(this.ResultNode); _ = result
        result.Reset()
        JavaDesktopDynamic[IGDInstructionOperands](this).Collect(this.P(1), this.Selection)
        var nearest IGDGameLayer = Java_CollectionValue[IGDGameLayer](this.State.NearestByNode.Get(this.NearestNode)); _ = nearest
        var matched bool = false; _ = matched
        for this.Selected = 0; this.Selected < this.Selection.Size(); this.Selected++ {
            var target IGDGameLayer = func() IGDGameLayer { value := any(this.Selection.Get(this.Selected)); if value == nil { var zero IGDGameLayer; return zero }; return value.(IGDGameLayer) }(); _ = target
            result.Consider(target)
            if nearest == nil || nearest == target || nearest.IsDestroyed() || target.IsDestroyed() {
                continue
            }
            var dx float64 = float64(target.GDGameLayer_().GdObject.CenterX() - nearest.GDGameLayer_().GdObject.CenterX()); _ = dx
            var dy float64 = float64(target.GDGameLayer_().GdObject.CenterY() - nearest.GDGameLayer_().GdObject.CenterY()); _ = dy
            if this.Inverted != (math.Hypot(float64(dx), float64(dy)) < this.N(2)) {
                result.Include(target)
                matched = true
            }
        }
        return matched
}


func (this *GDInstruction) WithNearestNode(node int) *GDInstruction {
        this.NearestNode = node
        return this
}


func (this *GDInstruction) WithObjectSlot(slot int) *GDInstruction {
        this.ObjectSlot = slot
        return this
}


func (this *GDInstruction) Pick(picked []IGDGameLayer, layer IGDGameLayer) {
layer = JavaDesktopDynamic(layer)

        if this.ObjectSlot >= 0 && this.ObjectSlot < len(picked) {
            picked[this.ObjectSlot] = layer
        }
}


// throws Exception
func (this *GDInstruction) Objects(name string, index int, picked []IGDGameLayer) bool {
        var sceneIndex bool = index >= 0 && (name == this.PointerSelection) && !(len(name) == 0); _ = sceneIndex
        if func() bool { _, ok := any(this.Arguments.Get(name)).(IGDGameLayer); return ok }() {
            this.Selection.Add(func() IGDGameLayer { value := any(this.Arguments.Get(name)); if value == nil { var zero IGDGameLayer; return zero }; return value.(IGDGameLayer) }())
        } else if sceneIndex {
            this.CollectScene(name, this.Selection)
        } else {
            JavaDesktopDynamic[IGDInstructionOperands](this).Collect(name, this.Selection)
        }
        if ((this.Type == "VarObjet") && strings.Contains(this.P(3), ".Variable(") && !strings.HasPrefix(this.P(3), name + ".")) || this.PlatformCollisionSelection || (this.Type == "Raycast") || (this.Type == "RaycastToPosition") || (this.Type == "CollisionPoint") || (this.Type == "PickRandomInstance") || (this.Type == "AjoutHasard") || strings.HasPrefix(this.Type, "ObjectStack::Contains") || (this.Type == "ObjectStack::HasOnTop") {
        } else if this.ObjectSlot >= 0 && this.ObjectSlot < len(picked) {
            var layer IGDGameLayer = picked[this.ObjectSlot]; _ = layer
            if layer != nil && len(this.InstanceFilters) > 0 && (name == layer.GDGameLayer_().GdObject.GDObject_().Name) && !this.Selection.Contains(layer) {
                return false
            }
            if layer != nil && ((name == layer.GDGameLayer_().GdObject.GDObject_().Name) || this.Selection.Contains(layer)) {
                this.Selection.Clear()
                this.Selection.Add(layer)
            }
        } else {
            for layer := range Java_DesktopRange[IGDGameLayer](picked) { _ = layer;
                if layer != nil && len(this.InstanceFilters) > 0 && (name == layer.GDGameLayer_().GdObject.GDObject_().Name) && !this.Selection.Contains(layer) {
                    return false
                }
                if layer != nil && ((name == layer.GDGameLayer_().GdObject.GDObject_().Name) || this.Selection.Contains(layer)) {
                    this.Selection.Clear()
                    this.Selection.Add(layer)
                    break
                }
            }
        }
        if this.CreatedOrbitTarget && index < 0 && this.Selection.Size() > 1 {
            Java_SubList(this.Selection, 0, this.Selection.Size() - 1).Clear()
        }
        if index >= 0 {
            if index >= this.Selection.Size() {
                this.Selection.Clear()
            } else {
                var layer IGDGameLayer = func() IGDGameLayer { value := any(this.Selection.Get(index)); if value == nil { var zero IGDGameLayer; return zero }; return value.(IGDGameLayer) }(); _ = layer
                this.Selection.Clear()
                if !sceneIndex || this.State.OverPointer(layer, this.Util.MouseX(), this.Util.MouseY()) {
                    this.Selection.Add(layer)
                    if sceneIndex {
                        for node := range Java_DesktopRange[int](this.InstanceFilters) { _ = node;
                            this.State.Picks(node).Restrict(this.Selection)
                        }
                    }
                }
            }
        }
        if this.BehaviorAction {
            var action *GDExtensionExpression = func() *GDExtensionExpression { value := any(this.BehaviorExpressions.Get(this.Type)); if value == nil { var zero *GDExtensionExpression; return zero }; return value.(*GDExtensionExpression) }(); _ = action
            for i := int(0); i < this.Selection.Size(); i++ {
                this.Selected = i
                action.ApplyTo(this, Java_CollectionValue[IGDGameLayer](this.Selection.Get(i)), this.HealthDefaults)
            }
            return true
        }
        if this.PairSelection {
            return this.SelectPair()
        }
        if this.ResultNode >= 0 && ((this.Type == "Physics2::Collision") || (this.Type == "Physics2::CollisionStarted")) {
            return this.SelectPhysicsPairs()
        }
        if (this.Type == "NoneCollide") || (this.Type == "AllCollide") || ((this.Type == "CollisionNP") && this.ResultNode >= 0) {
            return this.CollisionSelection(picked)
        }
        if (this.Type == "CollisionNP") {
            return this.Colliding(picked)
        }
        if (this.Type == "RaycastToPosition") || (this.Type == "Raycast") {
            if this.ResultNode >= 0 {
                this.State.Picks(this.ResultNode).Reset()
            }
            return this.Raycast(picked)
        }
        if this.ResultNode >= 0 || (this.Type == "PickRandomInstance") || (this.Type == "AjoutHasard") || (this.Type == "EstTourne") {
            var matches *GDInstanceSelection = this.State.Picks(this.ResultNode); _ = matches
            matches.Reset()
            if (this.Type == "PickRandomInstance") || (this.Type == "AjoutHasard") {
                var chosen bool = matches.Choose(this.Selection, this.State.InstanceRandom); _ = chosen
                if chosen && !this.Inverted {
                    matches.Restrict(this.Selection)
                    this.Pick(picked, Java_CollectionValue[IGDGameLayer](this.Selection.Get(0)))
                }
                return this.Inverted != chosen
            }
            if (this.Type == "EstTourne") {
                var targets *ArrayList = NewArrayList(); _ = targets
                JavaDesktopDynamic[IGDInstructionOperands](this).Collect(this.P(1), targets)
                return matches.Facing(this.Selection, targets, this.N(2), this.Inverted)
            }
            var found bool = false; _ = found
            for this.Selected = 0; this.Selected < this.Selection.Size(); this.Selected++ {
                var layer IGDGameLayer = func() IGDGameLayer { value := any(this.Selection.Get(this.Selected)); if value == nil { var zero IGDGameLayer; return zero }; return value.(IGDGameLayer) }(); _ = layer
                matches.Consider(layer)
                if !layer.IsDestroyed() && this.Inverted != this.Test(layer) {
                    matches.Include(layer)
                    if !found {
                        if ("CollisionPoint" == this.Type) {
                            this.Pick(picked, layer)
                        }
                        this.Pick(this.CreateSource, layer)
                    }
                    found = true
                }
            }
            return found
        }
        if (this.Type == "PickNearest") {
            this.State.NearestByNode.Hashtable.Remove(this.NearestNode)
            if this.Selection.IsEmpty() {
                return false
            }
            var x float64 = this.N(1); _ = x
            var y float64 = this.N(2); _ = y
            var nearest IGDGameLayer = func() IGDGameLayer { value := any(this.Selection.Get(0)); if value == nil { var zero IGDGameLayer; return zero }; return value.(IGDGameLayer) }(); _ = nearest
            var best float64 = math.Hypot(float64(float64(nearest.GDGameLayer_().GdObject.CenterX()) - x), float64(float64(nearest.GDGameLayer_().GdObject.CenterY()) - y)); _ = best
            for candidate := range Java_DesktopRange[IGDGameLayer](this.Selection) { _ = candidate;
                var distance float64 = math.Hypot(float64(float64(candidate.GDGameLayer_().GdObject.CenterX()) - x), float64(float64(candidate.GDGameLayer_().GdObject.CenterY()) - y)); _ = distance
                if func() bool { if this.Inverted { return distance > best }; return distance < best }() {
                    nearest = candidate
                    best = distance
                }
            }
            this.Pick(picked, nearest)
            if this.NearestNode >= 0 {
                this.State.NearestByNode.Put(this.NearestNode, nearest)
            }
            return true
        }
        if this.NearestNode >= 0 && this.Selection.Contains(this.State.NearestByNode.Get(this.NearestNode)) {
            this.Selection.Clear()
            this.Selection.Add(this.State.NearestByNode.Get(this.NearestNode))
        }
        if (this.Type == "PickedInstancesCount") {
            return this.Inverted != this.Matches(float64(this.PickedCount(name, this.Selection)), 1)
        }
        var action bool = (strings.HasPrefix(this.Type, "LevelSelector::LevelSelector::") && !strings.HasSuffix(this.Type, "::IsAnyLevelChosen")) || this.OrbitDefaults != (*GDInstruction_NO_ORBIT_Access()) || (this.Type == "ObjectStack::ObjectStack::AddOnTop") || (this.Type == "ObjectStack::ObjectStack::Remove") || (this.Type == "ObjectStack::ObjectStack::Clear") || strings.HasPrefix(this.Type, "Recolorizer::") || (this.Type == "PlayingCard::PlayingCard::SetCardId") || (this.Type == "GamepadTester::GamepadTester::SetPlayerId") || (this.Type == "CancellableDraggable::CancellableDraggable::CancelLastDragging") || (this.Type == "CancellableDraggable::CancellableDraggable::CancelLastDraggingS") || (this.Type == "Sticker::Sticker::Unstick") || (this.Type == "ObjectStack::ObjectStack::MoveInto") || (this.Type == "ObjectStack::ObjectStack::Shuffle") || (this.Type == "ThreeDFlip::ThreeDFlip::Flip") || (this.Type == "Territory::Territory::Initialize") || (this.Type == "PathPainter::PathPainter::Abort") || (this.Type == "PathPainter::PathPainter::Reset") || (this.Type == "PathPainter::PathPainter::DrawPathOnField") || (this.Type == "SpriteToggleSwitch::SpriteToggleSwitch::ToggleChecked") || (strings.HasPrefix(this.Type, "Turret::Turret::") && !(this.Type == "Turret::Turret::IsMoving")) || (this.Type == "ThreeDFlip::ThreeDFlip::FlipToSecond") || (strings.HasPrefix(this.Type, "Flash::Flash") && !strings.HasSuffix(this.Type, "::IsFlashing")) || (this.Type == "ObjectSpawner::ObjectSpawner::SetSpawnerCapacity") || strings.HasPrefix(this.Type, "VideoAction::") || (this.Type == "ObjectSpawner::ObjectSpawner::SetSpawnPeriod") || (this.Type == "ObjectSpawner::ObjectSpawner::SpawnObject") || (strings.HasPrefix(this.Type, "MarchingSquares::MarchingSquaresBehavior::") && !strings.HasSuffix(this.Type, "::ContainsPoint") && !strings.HasSuffix(this.Type, "::CheckFieldValue") && !strings.HasSuffix(this.Type, "::CheckFillOutside")) || strings.HasPrefix(this.Type, "PrimitiveDrawing::") || (strings.HasPrefix(this.Type, "Physics2::Add") && strings.Contains(this.Type, "Joint")) || (this.Type == "Physics2::SetFixedRotation") || (this.Type == "Physics2::SetDynamic") || (this.Type == "Physics2::ApplyImpulse") || (this.Type == "Physics2::ApplyForceTowardPosition") || (this.Type == "Physics2::SetStatic") || (this.Type == "Physics2::LinearVelocityX") || (this.Type == "Physics2::LinearVelocityY") || (this.Type == "Physics2::LinearVelocityAngle") || (this.Type == "Physics2::LinearDamping") || (this.Type == "Physics2::ApplyForce") || (this.Type == "Physics2::ApplyImpulseTowardPosition") || (this.Type == "Physics2::ApplyPolarImpulse") || (this.Type == "Physics2::ApplyPolarForce") || (this.Type == "Physics2::ApplyTorque") || (this.Type == "ModVarObjet") || (this.Type == "OpacityCapability::OpacityBehavior::SetValue") || (this.Type == "Player::PlayerBehavior::PutBomb") || (this.Type == "Player::PlayerBehavior::AllowToWalkOnBomb") || (this.Type == "Player::PlayerBehavior::SeparateFromBomb") || (this.Type == "PauseObjectTimer") || (this.Type == "UnPauseObjectTimer") || (this.Type == "RemoveObjectTimer") || (this.Type == "Delete") || (this.Type == "ResetObjectTimer") || (this.Type == "SetNumberObjectVariable") || (this.Type == "Tween::TweenBehavior::AddObjectPositionTween2") || (this.Type == "Tween::TweenBehavior::AddObjectOpacityTween2") || (this.Type == "Tween::AddObjectOpacityTween") || (this.Type == "Tween::AddObjectScaleTween") || (this.Type == "Tween::AddObjectAngleTween") || (this.Type == "Tween::AddObjectPositionTween") || (this.Type == "Tween::AddObjectPositionXTween") || (this.Type == "Tween::AddObjectPositionYTween") || (this.Type == "Tween::TweenBehavior::AddObjectPositionXTween2") || (this.Type == "Tween::TweenBehavior::AddObjectPositionYTween2") || (this.Type == "Tween::TweenBehavior::AddObjectScaleTween2") || (this.Type == "SetCenter") || (this.Type == "SetCenterX") || (this.Type == "SetCenterY") || (this.Type == "FlippableCapability::FlippableBehavior::FlipY") || (this.Type == "FlippableCapability::FlippableBehavior::FlipX") || (this.Type == "SpriteMultitouchJoystick::SpriteMultitouchJoystick::TeleportAndPress") || (this.Type == "SpriteMultitouchJoystick::SpriteMultitouchJoystick::ActivateControl") || (this.Type == "ActivateBehavior") || strings.HasPrefix(this.Type, "TopDownMovementBehavior::Simulate") || (this.Type == "AdvancedJump::HorizontalDash::SimulateDashKey") || (this.Type == "AdvancedJump::DiveDash::SimulateDiveKey") || strings.HasPrefix(this.Type, "HedgehogPlatformer::HedgehogCharacter::Simulate") || (this.Type == "HedgehogPlatformer::HedgehogCharacterRolling::SimulateSpindashOrJumpKey") || (this.Type == "PlatformBehavior::SimulateLeftKey") || (this.Type == "PlatformBehavior::SimulateRightKey") || (this.Type == "PlatformBehavior::SimulateJumpKey") || (this.Type == "PlatformBehavior::SimulateUpKey") || (this.Type == "PlatformBehavior::SimulateDownKey") || (this.Type == "PlatformBehavior::SimulateLadderKey") || (this.Type == "TextContainerCapability::TextContainerBehavior::SetValue") || (this.Type == "TextInput::TextInputObject::SetText") || (this.Type == "TextInput::TextInputObject::Focus") || (this.Type == "TextObject::String") || (this.Type == "EnableEffect") || (this.Type == "SetEffectStringParameter") || (this.Type == "SetEffectDoubleParameter") || (this.Type == "SnapToGrid::SnapObjectToVirtualGrid") || (this.Type == "SetStringObjectVariable") || (this.Type == "SetBooleanObjectVariable") || (this.Type == "SetObjectVariableAsBoolean") || (this.Type == "Sticker::Sticker::Stick") || (this.Type == "ToggleObjectVariableAsBoolean") || (this.Type == "PushStringToObjectVariable") || (this.Type == "PushNumberToObjectVariable") || (this.Type == "ObjectVariableRemoveAt") || (this.Type == "PlatformBehavior::SetCanJump") || (this.Type == "PlatformBehavior::JumpSpeed") || (this.Type == "PlatformBehavior::SimulateControl") || (this.Type == "PlatformBehavior::JumpSustainTime") || (this.Type == "PlatformBehavior::Gravity") || (this.Type == "PlatformBehavior::MaxFallingSpeed") || (this.Type == "PlatformerTrajectory::PlatformerEvaluator::SetJumpHeight") || (this.Type == "PlatformerTrajectory::PlatformerEvaluator::DrawJump") || (this.Type == "SetX") || (this.Type == "SetY") || (this.Type == "Show") || (this.Type == "Hide") || (this.Type == "BehaviorRemapper::RemapForPlatformer::SetCustom") || (this.Type == "PauseAnimation") || (this.Type == "PlayAnimation") || (this.Type == "AnimatableCapability::AnimatableBehavior::PauseAnimation") || (this.Type == "AnimatableCapability::AnimatableBehavior::PlayAnimation") || (this.Type == "BBText::SetWrappingWidth") || (this.Type == "BBText::SetColor") || (this.Type == "TextObject::Text::SetFontSize") || (this.Type == "TextObject::Scale") || (this.Type == "TextObject::WrappingWidth") || (this.Type == "ResourceBar::ResourceBar::SetValue") || (this.Type == "PanelSpriteContinuousBar::PanelSpriteContinuousBar::SetValue") || (this.Type == "PanelSpriteContinuousBar::PanelSpriteContinuousBar::SetMaxValue") || (this.Type == "Tween::StopTween") || (this.Type == "Tween::TweenBehavior::AddObjectVariableTween3") || (this.Type == "Tween::TweenBehavior::AddObjectOpacityTween3") || (strings.HasPrefix(this.Type, "AbilityBar::AbilityBar::") && !strings.HasSuffix(this.Type, "::WasTriggered")) || (this.Type == "ScoreCounter::ScoreCounter::SetScore") || (this.Type == "PanelSpriteButton::PanelSpriteButton::SetLabelText") || (this.Type == "PanelSpriteButton::PanelSpriteButton::SetOpacity") || (this.Type == "PanelSpriteButton::PanelSpriteButton::Activate") || (this.Type == "TopDownMovementBehavior::MaxSpeed") || (this.Type == "TopDownMovementBehavior::Deceleration") || strings.HasPrefix(this.Type, "TileMap::Set") || (this.Type == "TopDownMovementBehavior::IgnoreDefaultControls") || (this.Type == "ChangeLayer") || (this.Type == "ChangeScaleWidth") || (this.Type == "ChangeScaleHeight") || (this.Type == "SetXY") || (this.Type == "MettreXY") || (this.Type == "MettreX") || (this.Type == "MettreY") || (this.Type == "Health::Health::Hit") || (this.Type == "Health::Health::SetHealth") || (this.Type == "MagneticEffect::MagneticEffect::Attraction") || (this.Type == "MagneticEffect::MagneticEffect::StopAttraction") || (strings.HasPrefix(this.Type, "RectangleMovement::RectangleMovement::") && !strings.Contains(this.Type, "::Is")) || (this.Type == "CurvedMovement::SpeedPathMovement::SetPath") || (this.Type == "CurvedMovement::SpeedPathMovement::SetPositionOnPath") || (this.Type == "CurvedMovement::SpeedPathMovement::AccelarateAt") || (this.Type == "AddForceVers") || (this.Type == "AddForceTowardObject") || (this.Type == "PutAroundPosition") || (this.Type == "PutAroundObject") || (this.Type == "AddForceAL") || (this.Type == "AddForceXY") || (this.Type == "ChangeScale") || (this.Type == "ChangePlan") || (this.Type == "SetZOrder") || (this.Type == "AnimatableCapability::AnimatableBehavior::SetSpeedScale") || (this.Type == "SpineObject::SpineObject::SetAnimation") || (this.Type == "ChangeAnimationSpeedScale") || (this.Type == "PlatformBehavior::MaxSpeed") || (this.Type == "FlipX") || (this.Type == "AnimatableCapability::AnimatableBehavior::SetName") || strings.HasPrefix(this.Type, "Bounce::Bounce::BounceOff") || (this.Type == "SpriteToggleSwitch::SpriteToggleSwitch::SetChecked") || (this.Type == "DraggablePhysics::DraggablePhysics::SetMaxForce") || (this.Type == "DraggablePhysics::DraggablePhysics::SetMouseButton") || (this.Type == "DraggablePhysics::DraggablePhysics::SetFrequency") || (this.Type == "DraggablePhysics::DraggablePhysics::SetDamping") || (this.Type == "DraggablePhysics::DraggablePhysics::ReleaseDrag") || (this.Type == "PanelSpriteSlider::PanelSpriteSlider::SetValue") || (this.Type == "PanelSpriteSlider::PanelSpriteSlider::Activate") || (this.Type == "ScalableCapability::ScalableBehavior::SetX") || (this.Type == "ScalableCapability::ScalableBehavior::SetY") || (this.Type == "ResizableCapability::ResizableBehavior::SetWidth") || (this.Type == "ResizableCapability::ResizableBehavior::SetHeight") || (this.Type == "FaceForward::FaceForward::SetRotationSpeed") || (this.Type == "Checkbox::Checkbox::SetChecked") || (this.Type == "DraggableSliderControl::DraggableSliderControl::SetValue") || (this.Type == "DraggableSliderControl::DraggableSliderControl::SetValueMax") || (this.Type == "BitmapText::SetTint") || (this.Type == "BitmapText::BitmapTextObject::SetText") || (this.Type == "BitmapText::BitmapTextObject::SetOpacity") || (this.Type == "ScalableCapability::ScalableBehavior::SetValue") || (this.Type == "ChangeColor") || (this.Type == "Opacity") || (this.Type == "Rotate") || (this.Type == "RotateTowardPosition") || (this.Type == "TourneVersPos") || (this.Type == "TourneVers") || (this.Type == "MultitouchJoystick::MultitouchJoystick::ActivateJoystick") || (this.Type == "RotateTowardAngle") || (this.Type == "TiledUnitsBar::TiledUnitsBar::SetValue") || (this.Type == "TiledSpriteObject::Width") || (this.Type == "TiledSpriteObject::SetOpacity") || (this.Type == "TiledSpriteObject::XOffset") || (this.Type == "TiledSpriteObject::YOffset") || (this.Type == "SeparateFromObjects") || (this.Type == "AddForceTowardPosition") || (this.Type == "PathfindingBehavior::MaxSpeed") || (this.Type == "PathfindingBehavior::SetDestination") || (this.Type == "NavMeshPathfinding::MoveTo") || (this.Type == "CharacterMovement::ChooseAnimationDirection") || (this.Type == "DrawPathfinding::DrawPathfinding::DrawPathfinding") || (this.Type == "SetAngle") || (this.Type == "ChangeDirection") || (this.Type == "Arreter") || (this.Type == "ClearForces") || (this.Type == "ChangeSprite") || (this.Type == "ChangeAnimation") || (this.Type == "SetAnimationName") || (this.Type == "AnimatableCapability::AnimatableBehavior::SetIndex"); _ = action
        var end int = this.Selection.Size(); _ = end
        for this.Selected = 0; this.Selected < end; this.Selected++ {
            var layer IGDGameLayer = func() IGDGameLayer { value := any(this.Selection.Get(this.Selected)); if value == nil { var zero IGDGameLayer; return zero }; return value.(IGDGameLayer) }(); _ = layer
            if action {
                if !(len(this.ButtonFilter) == 0) && this.ButtonInverted == this.ButtonMatches(layer, this.ButtonFilter) {
                    continue
                }
                if this.MatchesNumbers(layer.GDGameLayer_().GdObject) && this.MatchesStrings(layer.GDGameLayer_().GdObject) && this.MatchesCaptions(layer) {
                    this.Change(layer)
                }
            } else if this.PointerFilter && !this.State.OverPointer(layer, this.Util.MouseX(), this.Util.MouseY()) {
                continue
            } else if this.Inverted != this.Test(layer) {
                this.Pick(picked, layer)
                return true
            }
        }
        return action
}


// throws Exception
func (this *GDInstruction) Test(layer IGDGameLayer) bool {
layer = JavaDesktopDynamic(layer)

        if ("GamepadTester::GamepadTester::PlayerId" == this.Type) {
            return len(layer.GDGameLayer_().GamepadTester) > 0 && this.Matches(float64(layer.GDGameLayer_().GamepadTester[0].Player), 1)
        }
        if ("ResizableCapability::ResizableBehavior::Width" == this.Type) {
            return this.Matches(float64(func() int { if layer.GDGameLayer_().StrokeSurface == (*GDStrokeSurface_EMPTY_Access()) { return layer.GDGameLayer_().GdObject.GDObject_().Width }; return layer.GDGameLayer_().StrokeSurface.Width() }()), 2)
        }
        if ("ResizableCapability::ResizableBehavior::Height" == this.Type) {
            return this.Matches(float64(func() int { if layer.GDGameLayer_().StrokeSurface == (*GDStrokeSurface_EMPTY_Access()) { return layer.GDGameLayer_().GdObject.GDObject_().Height }; return layer.GDGameLayer_().StrokeSurface.Height() }()), 2)
        }
        if strings.HasPrefix(this.Type, "PathPainter::PathPainter::") {
            if !this.State.FieldPaths.ContainsKey(layer) {
                return false
            }
            var path *GDFieldPath = Java_CollectionValue[*GDFieldPath](this.State.FieldPaths.Get(layer)); _ = path
            var x float64 = JavaDesktopDynamic[IGDInstructionOperands](this).Number("CursorX()"); _ = x
            var y float64 = JavaDesktopDynamic[IGDInstructionOperands](this).Number("CursorY()"); _ = y
            if path.Step(this.State.FrameIndex(), this.State.PointerDown("Left"), x, y) {
                path.Display(layer, x, y)
            }
            if strings.HasSuffix(this.Type, "::HasIntersectionWithBall") {
                var fields *ArrayList = NewArrayList(); _ = fields
                JavaDesktopDynamic[IGDInstructionOperands](this).Collect(this.P(2), fields)
                for field := range Java_DesktopRange[IGDGameLayer](fields) { _ = field;
                    if !field.IsDestroyed() && path.Intersects(field.GDGameLayer_().Field, x, y) {
                        return true
                    }
                }
                return false
            }
            return path.Condition(this.Type)
        }
        var anyType IGDObject = layer.GDGameLayer_().GdObject; _ = anyType
        if strings.HasPrefix(this.Type, "PlayingCard::PlayingCard::Check") {
            return this.CheckCard(layer, this.Type, this.P(1), this.P(2))
        }
        if ("ObjectStack::ObjectStack::CheckHeight" == this.Type) {
            return float64(this.State.Stack(layer).Size()) == this.N(2)
        }
        if ("MarchingSquares::MarchingSquaresBehavior::ContainsPoint" == this.Type) {
            return layer.GDGameLayer_().Field.Contains(this.N(2), this.N(3))
        }
        if ("MarchingSquares::MarchingSquaresBehavior::CheckFieldValue" == this.Type) {
            return layer.GDGameLayer_().Field.ValueAt(this.N(2), this.N(3)) > this.N(4)
        }
        if ("MarchingSquares::MarchingSquaresBehavior::CheckFillOutside" == this.Type) {
            return layer.GDGameLayer_().Field.FillOutside() == this.CopySetting(2)
        }
        if ("ToggleSwitch::ToggleSwitch::IsChecked" == this.Type) {
            return layer.Control().Checked()
        }
        if ("SpriteToggleSwitch::SpriteToggleSwitch::HasJustBeenToggled" == this.Type) {
            return this.State.JustSwitched(layer, this.State.Checked(layer))
        }
        if ("PanelSpriteButton::PanelSpriteButton::IsActivated" == this.Type) {
            return this.State.Enabled(layer, "ButtonFSM")
        }
        if (strings.HasPrefix(this.Type, "ButtonStates::ButtonFSM::") || strings.HasPrefix(this.Type, "PanelSpriteButton::PanelSpriteButton::")) && (strings.HasSuffix(this.Type, "::IsIdle") || strings.HasSuffix(this.Type, "::IsClicked") || strings.HasSuffix(this.Type, "::IsPressed") || strings.HasSuffix(this.Type, "::IsPressedOutside") || strings.HasSuffix(this.Type, "::IsHovered")) {
            var buttonBehavior string = func() string { if strings.HasPrefix(this.Type, "PanelSpriteButton::") { return "ButtonFSM" }; return this.P(1) }(); _ = buttonBehavior
            return this.State.Enabled(layer, buttonBehavior) && this.ButtonMatches(layer, this.Type)
        }
        if (this.Type == "ObjectSpawner::ObjectSpawner::ObjectWasJustSpawned") {
            return this.State.Spawner(layer).Spawned
        }
        if ("SpriteToggleSwitch::SpriteToggleSwitch::IsChecked" == this.Type) {
            return this.State.Checked(layer)
        }
        if ("SpriteToggleSwitch::SpriteToggleSwitch::HasJustBeenChecked" == this.Type) {
            return this.State.JustSwitched(layer, true)
        }
        if ("SpriteToggleSwitch::SpriteToggleSwitch::HasJustBeenUnchecked" == this.Type) {
            return this.State.JustSwitched(layer, false)
        }
        if ("SpriteToggleSwitch::SpriteToggleSwitch::IsHovered" == this.Type) {
            return layer.IsVisible() && this.State.Hovered(layer, this.Util.MouseX(), this.Util.MouseY())
        }
        if ("DraggablePhysics::DraggablePhysics::IsBeingDragged" == this.Type) {
            return this.State.Physics().Dragging(layer)
        }
        if ("MultitouchJoystick::MultitouchJoystick::IsPressed" == this.Type) || ("MultitouchJoystick::MultitouchButton::IsPressed" == this.Type) {
            return this.State.Pressing(layer)
        }
        if ("MultitouchJoystick::MultitouchButton::IsReleased" == this.Type) {
            return this.State.Clicked(layer)
        }
        if ("ObjectStack::ObjectStack::Height" == this.Type) {
            return this.Matches(float64(this.State.Stack(layer).Size()), 2)
        }
        if ("ObjectStack::ObjectStack::IsEmpty" == this.Type) {
            return this.State.Stack(layer).IsEmpty()
        }
        if ("ObjectStack::Contains" == this.Type) || ("ObjectStack::ContainsAt" == this.Type) || ("ObjectStack::HasOnTop" == this.Type) || ("ObjectStack::ContainsBetween" == this.Type) {
            var owners *ArrayList = NewArrayList(); _ = owners
            JavaDesktopDynamic[IGDInstructionOperands](this).Collect(this.P(1), owners)
            for candidate := range Java_DesktopRange[IGDGameLayer](this.Context) { _ = candidate;
                if candidate != nil && owners.Contains(candidate) {
                    owners.Clear()
                    owners.Add(candidate)
                    break
                }
            }
            var interval bool = (this.Type == "ObjectStack::ContainsBetween"); _ = interval
            var at bool = (this.Type == "ObjectStack::ContainsAt"); _ = at
            var low int = func() int { if interval || at { return int(this.N(4)) }; return 0 }(); _ = low
            var high int = func() int { if interval { return int(this.N(5)) }; return func() int { if at { return low }; return Integer_MAX_VALUE }() }(); _ = high
            for owner := range Java_DesktopRange[IGDGameLayer](owners) { _ = owner;
                var stack *ArrayList = this.State.Stack(owner); _ = stack
                var position int = stack.IndexOf(layer); _ = position
                if position < 0 {
                    continue
                }
                if (this.Type == "ObjectStack::HasOnTop") {
                    if position == stack.Size() - 1 {
                        return true
                    }
                } else if position >= low && position <= high {
                    return true
                }
            }
            return false
        }
        if ("ThreeDFlip::ThreeDFlip::IsFlipped" == this.Type) {
            return this.State.Flipped(layer)
        }
        if ("AdvancedJump::AdvancedJump::CanCoyoteJump" == this.Type) {
            return this.State.Platforms.CanCoyoteJump(layer)
        }
        if ("AbilityBar::AbilityBar::WasTriggered" == this.Type) {
            return layer.GDGameLayer_().Abilities.Triggered(this.S(1))
        }
        if ("ScoreCounter::ScoreCounter::Score" == this.Type) {
            return this.Matches(layer.Score(), 1)
        }
        if (this.Type == "Swipe::Swipe::IsDone") {
            var gesture *Swipe = this.State.ObjectSwipe; _ = gesture
            gesture.Enabled = true
            return gesture.EndFrame == this.State.FrameIndex() && float64(gesture.End - gesture.Start) <= this.SwipeSeconds * 1000.0 && gesture.Measure("Length") >= this.SwipeDistance
        }
        if ("DraggableSliderControl::DraggableSliderControl::IsBeingDragged" == this.Type) && this.State.HasViewControl(layer) {
            return this.State.DraggingControl(layer)
        }
        if strings.HasPrefix(this.Type, "RectangleMovement::RectangleMovement::Is") {
            return layer.GDGameLayer_().RectanglePath.Matches(this.Type[strings.LastIndex(this.Type, string(':')) + 1:])
        }
        if strings.HasPrefix(this.Type, "Flash::Flash") && strings.HasSuffix(this.Type, "::IsFlashing") {
            var kind string = this.Type[7:strings.LastIndex(this.Type, string("::"))]; _ = kind
            return this.State.Flash(layer, this.P(1), kind, 0.1).Running()
        }
        if (this.Type == "CurvedMovement::SpeedPathMovement::Speed") {
            return this.Matches(this.State.Curves.Speed(layer), 2)
        }
        if (this.Type == "Player::PlayerBehavior::CanPutBomb") {
            return this.CanPutBomb(layer)
        }
        if this.BehaviorExpressions.ContainsKey(this.Type) {
            var node IGDNode = Java_CollectionValue[IGDNode](this.BehaviorExpressions.Get(this.Type)); _ = node
            var args []any = make([]any, len(this.Parameters) + 1); _ = args
            args[1] = layer
            args[2] = this.P(1)
            var others *ArrayList = NewArrayList(); _ = others
            for p := int(2); p < len(this.Parameters); p++ {
                JavaDesktopDynamic[IGDInstructionOperands](this).Collect(this.P(p), others)
                args[p + 1] = func() any { if others.IsEmpty() { return this.S(p) }; return Java_CollectionValue[IGDGameLayer](others.Get(0)) }()
            }
            node.ProcessExtensionParams(args, make([]int, len(args)), make([]int64, len(args)), make([]float32, len(args)))
            var result any = node.GetReturnValue(); _ = result
            if func() bool { _, ok := any(result).(string); return ok }() && len(this.Parameters) >= 4 {
                return GDInstructionOperands_Compare(float64(strings.Compare((func() string { value := any(result); if value == nil { var zero string; return zero }; return value.(string) }()), this.S(3))), this.P(2), 0.0)
            }
            if Java_IsNumber(result) && len(this.Parameters) >= 4 && (("=" == this.P(2)) || ("!=" == this.P(2)) || strings.HasPrefix(this.P(2), "<") || strings.HasPrefix(this.P(2), ">")) {
                return this.Matches(Java_NumberDoubleValue((func() any { value := any(result); if value == nil { var zero any; return zero }; return value.(any) }())), 2)
            }
            return Java_Equals(true, result)
        }
        switch this.Type {
            case "Tween::Exists", "Tween::HasFinished":
                return this.State.Tweens.Finished(layer, this.S(2))
            case "Tween::IsPlaying":
                return this.State.Tweens.Playing(layer, this.S(2))
            case "CompareObjectTimer":
                return this.Matches(this.State.ObjectSeconds(layer, this.S(1)), 2)
            case "AnimatableCapability::AnimatableBehavior::Index":
                return this.Matches(float64(anyType.GDObject_().Animation), 2)
            case "OpacityCapability::OpacityBehavior::Value":
                return this.Matches(float64(anyType.GDObject_().Opacity), 2)
            case "SpriteMultitouchJoystick::SpriteMultitouchJoystick::IsDirectionPushed4Way", "SpriteMultitouchJoystick::SpriteMultitouchJoystick::IsDirectionPushed8Way":
                if !(func() bool { _, ok := any(anyType).(SoftJoystickInterface); return ok }()) || !this.State.PointerDown() {
                    return false
                }
                var stick SoftJoystickInterface = func() SoftJoystickInterface { value := any(anyType); if value == nil { var zero SoftJoystickInterface; return zero }; return value.(SoftJoystickInterface) }(); _ = stick
                if !this.State.HasPointer(stick.GetId()) {
                    return false
                }
                var stickX float64 = float64(stick.StickForceX()); _ = stickX
                var stickY float64 = float64(stick.StickForceY()); _ = stickY
                if max(max(stickX, -(stickX)), max(stickY, -(stickY))) < 0.1 {
                    return false
                }
                if strings.HasSuffix(this.Type, "8Way") {
                    var vertical string = func() string { if max(stickY, -(stickY)) > 0.4142 * max(stickX, -(stickX)) { return (func() string { if stickY < 0.0 { return "Down" }; return "Up" }()) }; return "" }(); _ = vertical
                    var horizontal string = func() string { if max(stickX, -(stickX)) > 0.4142 * max(stickY, -(stickY)) { return (func() string { if stickX < 0.0 { return "Left" }; return "Right" }()) }; return "" }(); _ = horizontal
                    return strings.EqualFold((vertical + horizontal), this.S(1))
                }
                var pushed string = func() string { if max(stickX, -(stickX)) > max(stickY, -(stickY)) { return (func() string { if stickX < 0.0 { return "Left" }; return "Right" }()) }; return (func() string { if stickY < 0.0 { return "Down" }; return "Up" }()) }(); _ = pushed
                return strings.EqualFold(pushed, this.S(1))
            case "TopDownMovementBehavior::TopDownMovementBehavior::IsMovementAngleAround":
                return this.State.TopDown.MovingAround(layer, this.N(2), this.N(3))
            case "TopDownMovementBehavior::IsMoving":
                return this.State.TopDown.Moving(layer) || layer.GetVelocityProperties().GetVelocityXBasicDecimalP().GetUnscaled() != 0 || layer.GetVelocityProperties().GetVelocityYBasicDecimalP().GetUnscaled() != 0
            case "Distance":
                var distanceTargets *ArrayList = NewArrayList(); _ = distanceTargets
                JavaDesktopDynamic[IGDInstructionOperands](this).Collect(this.P(1), distanceTargets)
                var limit float64 = this.N(2); _ = limit
                for otherLayer := range Java_DesktopRange[IGDGameLayer](distanceTargets) { _ = otherLayer;
                    if layer != otherLayer && !otherLayer.IsDestroyed() && math.Hypot(float64(otherLayer.GDGameLayer_().GdObject.CenterX() - anyType.CenterX()), float64(otherLayer.GDGameLayer_().GdObject.CenterY() - anyType.CenterY())) < limit {
                        return true
                    }
                }
                return false
            case "ZOrder", "Plan":
                return this.Matches(float64(anyType.GDObject_().ZOrder - anyType.GDObject_().PlacementDepthBase), 1)
            case "TileMap::TilemapJsonFile":
                return (layer.GDGameLayer_().TiledScene.File == this.P(1))
            case "TileMap::DisplayMode":
                return (layer.GDGameLayer_().TiledScene.Mode == this.S(1))
            case "TileMap::LayerIndex":
                return this.Matches(float64(layer.GDGameLayer_().TiledScene.Index), 1)
            case "Sprite":
                return this.Matches(float64(layer.GetIndexedAnimationInterface().GetFrame()), 1)
            case "PathfindingBehavior::PathfindingBehavior::MovementAngleIsAround":
                return this.State.Paths.MovingAround(layer, this.N(2), this.N(3))
            case "PathfindingBehavior::Speed":
                return this.Matches(this.State.Paths.Speed(layer), 2)
            case "BehaviorActivated":
                return this.State.Enabled(layer, this.P(1))
            case "CharacterMovement::IsMoving":
                return this.State.TopDown.Moving(layer) || this.State.Enabled(layer, this.P(2)) && this.State.Navigation.DistanceSquared(layer) > 9
            case "NavMeshPathfinding::DestinationReached":
                return this.State.Navigation.Reached(layer)
            case "NavMeshPathfinding::PathFound":
                return this.State.Navigation.Found(layer)
            case "Physics2::IsSleeping":
                return this.State.Physics().Sleeping(layer)
            case "Physics2::JointFirstObject":
                return this.State.Physics().FirstJointBody(layer, int(this.N(2)))
            case "PathfindingBehavior::PathFound":
                return this.State.Paths.Found(layer)
            case "ScalableCapability::ScalableBehavior::X":
                return this.Matches(float64(anyType.GDObject_().ScaleX), 2)
            case "ScalableCapability::ScalableBehavior::Y":
                return this.Matches(float64(anyType.GDObject_().ScaleY), 2)
            case "ResizableCapability::ResizableBehavior::Width":
                return this.Matches(float64(anyType.GDObject_().Width), 2)
            case "ResizableCapability::ResizableBehavior::Height":
                return this.Matches(float64(anyType.GDObject_().Height), 2)
            case "ScaleWidth":
                return this.Matches(float64(anyType.GDObject_().ScaleX), 1)
            case "BBText::IsWrappingWidth":
                return this.Matches(float64(layer.TextStyle().Wrap), 1)
            case "Video::ToggleRequested":
                {
                    if !this.State.OverPointer(layer, this.Util.MouseX(), this.Util.MouseY()) {
                        return anyType.GDObject_().Video.ToggleRequested(false)
                    }
                    if this.State.Held("Space") {
                        return anyType.GDObject_().Video.ToggleRequested(true)
                    }
                    if !this.State.PointerReleased("Left") {
                        return anyType.GDObject_().Video.ToggleRequested(false)
                    }
                    var videoControls *ArrayList = NewArrayList(); _ = videoControls
                    JavaDesktopDynamic[IGDInstructionOperands](this).Collect(this.P(1), videoControls)
                    for button := range Java_DesktopRange[IGDGameLayer](videoControls) { _ = button;
                        if this.State.Clicked(button) {
                            return anyType.GDObject_().Video.ToggleRequested(true)
                        }
                    }
                    JavaDesktopDynamic[IGDInstructionOperands](this).Collect(this.P(2), videoControls)
                    for control := range Java_DesktopRange[IGDGameLayer](videoControls) { _ = control;
                        if this.State.Clicked(control) {
                            return anyType.GDObject_().Video.ToggleRequested(false)
                        }
                    }
                    return anyType.GDObject_().Video.ToggleRequested(this.State.Clicked(layer))
                }
            fallthrough
            case "Video::WasPlaying":
                return anyType.GDObject_().Video.WasPlaying()
            case "Video::WasPaused":
                return !anyType.GDObject_().Video.WasPlaying()
            case "Video::Play":
                return anyType.GDObject_().Video.Playing()
            case "Video::Pause":
                return !anyType.GDObject_().Video.Playing()
            case "Video::Mute":
                return anyType.GDObject_().Video.Muted()
            case "Video::Loop":
                return anyType.GDObject_().Video.Looping()
            case "Video::Volume":
                return this.Matches(anyType.GDObject_().Video.Volume().(float64), 1)
            case "Video::CurrentTime":
                return this.Matches(anyType.GDObject_().Video.Time(), 1)
            case "Opacity", "CompareOpacity", "TextObject::Opacity":
                return this.Matches(float64(anyType.GDObject_().Opacity), 1)
            case "PosX":
                return this.Matches(float64(anyType.X()), 1)
            case "PosY":
                return this.Matches(float64(anyType.Y()), 1)
            case "ObjectVariableChildCount":
                return this.Matches(float64(this.Variables.Count(anyType, this.StructurePath(this.P(1)))), 2)
            case "BooleanObjectVariable":
                var booleanPath string = func() string { if strings.Contains(this.P(1), "[") { return this.StructurePath(this.P(1)) }; return this.P(1) }(); _ = booleanPath
                return (this.Variables.Has(anyType, booleanPath) && Java_Equals(true, this.Variables.Get(anyType, booleanPath))) == strings.EqualFold(this.P(2), "true")
            case "ObjectVariableAsBoolean":
                return Java_Equals(true, this.Variables.Get(anyType, this.P(1))) == strings.EqualFold(this.P(2), "true")
            case "TextInput::TextInputObject::IsInputSubmitted":
                return this.IsSubmitted(layer)
            case "TextInput::TextInputObject::Focused":
                return layer.GetDimensionalBehavior().GetAnimationBehavior().HasFocus()
            case "CompareObjectText", "TextInput::TextInputObject::Text":
                return GDInstructionOperands_Compare(float64(strings.Compare(layer.Text(), this.S(2))), this.P(1), 0.0)
            case "TextContainerCapability::TextContainerBehavior::Value":
                return GDInstructionOperands_Compare(float64(strings.Compare(layer.Text(), this.S(3))), this.P(2), 0.0)
            case "VarObjet":
                if strings.Contains(this.P(3), ".Variable(") || func() bool { _, ok := any(this.Variables.Get(anyType, this.P(1))).(string); return ok }() {
                    return this.Matches(this.NumericVariable(anyType, this.P(1)), 2)
                }
            fallthrough
            case "NumberObjectVariable":
                var objectNumber any = this.Variables.Get(anyType, this.P(1)); _ = objectNumber
                return this.Matches(func() float64 { if Java_IsNumber(objectNumber) { return Java_NumberDoubleValue((func() any { value := any(objectNumber); if value == nil { var zero any; return zero }; return value.(any) }())) }; return 0.0 }(), 2)
            case "StringObjectVariable":
                var value string = func() string { if this.Variables.Has(anyType, this.P(1)) { return JavaDesktopString(this.Variables.Get(anyType, this.P(1))) }; return "" }(); _ = value
                return GDInstructionOperands_Compare(float64(strings.Compare(value, this.S(3))), this.P(2), 0.0)
            case "IsEffectEnabled":
                var effect string = this.S(1); _ = effect
                return anyType.HasEffect(effect) && !("false" == this.State.Effects(layer).Get(effect))
            case "Checkbox::Checkbox::IsChecked":
                return layer.Control().Checked()
            case "PanelSpriteSlider::PanelSpriteSlider::IsBeingDragged":
                return this.State.Enabled(layer, "PanelSpriteSlider") && this.State.Pressing(layer)
            case "LevelSelector::LevelSelector::IsAnyLevelChosen":
                return layer.GDGameLayer_().Selector.Chosen > 0
            case "TopDownMovementBehavior::XVelocity":
                return this.Matches(this.State.TopDown.Velocity(layer, true), 2)
            case "TopDownMovementBehavior::YVelocity":
                return this.Matches(this.State.TopDown.Velocity(layer, false), 2)
            case "Visible":
                return layer.IsVisible()
            case "Invisible":
                return !layer.IsVisible()
            case "Arret":
                return layer.GetVelocityProperties().GetVelocityXBasicDecimalP().GetUnscaled() == 0 && layer.GetVelocityProperties().GetVelocityYBasicDecimalP().GetUnscaled() == 0 && layer.GetVelocityProperties().GetVelocityZBasicDecimalP().GetUnscaled() == 0
            case "Animation":
                return this.Matches(float64(anyType.GDObject_().Animation), 1)
            case "PlatformBehavior::CanJump":
                return this.State.Platforms.CanJump(layer)
            case "PlatformBehavior::IsJumping":
                return this.State.Platforms.Jumping(layer)
            case "Turret::Turret::IsMoving":
                return layer.GDGameLayer_().GdObject.Turret(this.P(1)).Moving()
            case "PlatformBehavior::IsMoving":
                return this.State.Platforms.Moving(layer)
            case "PlatformBehavior::PlatformerObjectBehavior::IsMovingEvenALittle":
                return this.State.Platforms.MovingEvenALittle(layer)
            case "PlatformBehavior::IsFalling":
                return this.State.Platforms.Falling(layer)
            case "PlatformBehavior::IsOnLadder":
                return this.State.Platforms.OnLadder(layer)
            case "PlatformBehavior::IsOnFloor":
                return this.State.Platforms.Grounded(layer)
            case "PanelSpriteButton::PanelSpriteButton::IsClicked", "ButtonStates::ButtonFSM::IsClicked":
                return this.State.Clicked(layer)
            case "ObjectTimerPaused":
                return this.State.ObjectTimerPaused(layer, this.S(1))
            case "ObjectTimer":
                return this.State.ObjectTimerReached(layer, this.S(1), this.N(2))
            case "ButtonStates::ButtonFSM::IsHovered":
                return this.State.Hovered(layer, this.Util.MouseX(), this.Util.MouseY())
            case "PanelSpriteButton::PanelSpriteButton::IsPressed", "ButtonStates::ButtonFSM::IsPressed":
                return this.State.Pressing(layer)
            case "FlippableCapability::FlippableBehavior::FlippedX":
                return anyType.GDObject_().ScaleX < 0.0
            case "FlippableCapability::FlippableBehavior::FlippedY":
                return anyType.GDObject_().ScaleY < 0.0
            case "HasNoForces":
                return this.State.EventForces.Speed(layer) == 0.0 && layer.IsMovingX() == 0 && layer.IsMovingY() == 0
            case "DraggableBehavior::Dragged":
                return this.State.Dragging(layer, this.P(1))
            case "CancellableDraggable::CancellableDraggable::DraggingIsCancelled":
                return this.State.DragCancelled(layer)
            case "DraggableBehavior::Dropped":
                return this.State.Dropped(layer)
            case "Physics2::IsStatic":
                return this.State.Physics().Stationary(layer)
            case "Physics2::LinearVelocityLength":
                return this.Matches(math.Hypot(float64(this.State.Physics().Velocity(layer, true).(float64)), float64(this.State.Physics().Velocity(layer, false).(float64))), 2)
            case "Physics2::CollisionStarted", "Physics2::Collision":
                var colliders *ArrayList = NewArrayList(); _ = colliders
                JavaDesktopDynamic[IGDInstructionOperands](this).Collect(this.P(2), colliders)
                return this.State.Physics().Touching(layer, colliders, ("Physics2::CollisionStarted" == this.Type))
            case "CollisionPoint":
                return this.State.Platforms.Contains(layer, int(int64(math.Floor(float64(this.N(1) + this.OriginX * float64(max(anyType.GDObject_().ScaleX, -(anyType.GDObject_().ScaleX)))) + 0.5))), int(int64(math.Floor(float64(this.N(2) + this.OriginY * float64(max(anyType.GDObject_().ScaleY, -(anyType.GDObject_().ScaleY)))) + 0.5))))
            case "SpineObject::SpineObject::Animation":
                return GDInstructionOperands_Compare(float64(anyType.GDObject_().AnimationMixingDuration), this.P(1), float64(float32(this.N(2))))
            case "AnimatableCapability::AnimatableBehavior::Name":
                return GDInstructionOperands_Compare(float64(strings.Compare(anyType.GetAnimationFromIndex(anyType.GDObject_().Animation), this.S(3))), this.P(2), 0.0)
            case "AnimationName":
                return (this.S(1) == anyType.GetAnimationFromIndex(anyType.GDObject_().Animation))
            case "SourisSurObjet", "IsCursorOnObject":
                return this.State.Hovered(layer, this.Util.MouseX(), this.Util.MouseY())
            case "AnimatableCapability::AnimatableBehavior::HasAnimationEnded":
                return layer.SingleFrameEnded() || layer.HasAnimationEnded()
            case "AnimationEnded", "AnimationEnded2":
                return layer.HasAnimationEnded()
            case "AngleOfDisplacement", "IsTotalForceAngleAround":
                var vx float64 = float64(layer.GetVelocityProperties().GetVelocityXBasicDecimalP().GetUnscaled()); _ = vx
                var vy float64 = float64(layer.GetVelocityProperties().GetVelocityYBasicDecimalP().GetUnscaled()); _ = vy
                var angle float64 = func() float64 { if this.State.EventForces.Speed(layer) > 0.0 { return this.State.EventForces.Angle(layer) }; return (float64(math.Atan2(float64(vy), float64(vx))) * 180 / math.Pi) }(); _ = angle
                if ("AngleOfDisplacement" == this.Type) {
                    return max(this.N(1) - (func() float64 { if angle < 0.0 { return angle + 360.0 }; return angle }()), -(this.N(1) - (func() float64 { if angle < 0.0 { return angle + 360.0 }; return angle }()))) < this.N(2) / 2.0
                }
                return GDInstruction_Around(angle, this.N(1), this.N(2))
            default:
                return this.Matches(GDInstructionOperands_Property(anyType, this.Type), 1)
        }
    panic("unreachable")
}


func GDInstruction_Around(angle float64, target float64, tolerance float64) bool {
GDInstruction_EnsureInitialized()

        return max(math.Remainder(float64(angle - target), float64(360)), -(math.Remainder(float64(angle - target), float64(360)))) <= tolerance
}


// throws Exception
func (this *GDInstruction) CenterPosition(position int, size int, op int) int {
        var center float64 = float64(position) + float64(size) * 0.5; _ = center
        var value float64 = this.N(op + 1); _ = value
        switch this.P(op) {
            case "+":
                return position + int(value)
            case "-":
                return position - int(value)
            case "*":
                return int((center * value - float64(size) * 0.5))
            case "/":
                return func() int { if value == 0.0 { return position }; return int((center / value - float64(size) * 0.5)) }()
            default:
                return int((value - float64(size) * 0.5))
        }
    panic("unreachable")
}


// throws Exception
func (this *GDInstruction) Reflect(factory *GDExtensionObjectList) bool {
        JavaDesktopDynamic[IGDInstructionOperands](this).Collect(this.P(5), this.Selection)
        if this.Selection.IsEmpty() {
            return false
        }
        var surface int = Java_CollectionValue[IGDGameLayer](this.Selection.Get(0)).GetYP(); _ = surface
        JavaDesktopDynamic[IGDInstructionOperands](this).Collect(this.P(2), this.Selection)
        for this.Selected = 0; this.Selected < this.Selection.Size(); this.Selected++ {
            var source IGDGameLayer = func() IGDGameLayer { value := any(this.Selection.Get(this.Selected)); if value == nil { var zero IGDGameLayer; return zero }; return value.(IGDGameLayer) }(); _ = source
            if source.IsDestroyed() {
                continue
            }
            if !this.State.Reflections.ContainsKey(source) {
                this.State.Reflections.Put(source, NewJavaTypedMap[string, IGDGameLayer]())
            }
            var copies *JavaTypedMap[string, IGDGameLayer] = Java_CollectionValue[*JavaTypedMap[string, IGDGameLayer]](this.State.Reflections.Get(source)); _ = copies
            var target string = this.P(1); _ = target
            var x int = source.GetXP(); _ = x
            var y int = 2 * surface - source.GetYP() - source.GDGameLayer_().GdObject.GDObject_().Height + int(this.N(3)); _ = y
            if !copies.ContainsKey(target) || copies.Get(target).IsDestroyed() {
                copies.Put(target, factory.Create(this.State, x, y, this.S(7)))
            }
            var mirror IGDGameLayer = Java_CollectionValue[IGDGameLayer](copies.Get(target)); _ = mirror
            if ("yes" == this.P(8)) || ("true" == this.P(8)) {
                mirror.SetDestroyed(true)
                copies.Hashtable.Remove(target)
                continue
            }
            mirror.SetVisible(source.IsVisible() && float64(y) >= float64(source.GetYP()) + this.N(9))
            mirror.Reflect(source, x, y, int(this.N(4)))
        }
        return true
}


// throws Exception
func (this *GDInstruction) Bounce(layer IGDGameLayer) {
layer = JavaDesktopDynamic(layer)

        var obstacles *ArrayList = NewArrayList(); _ = obstacles
        JavaDesktopDynamic[IGDInstructionOperands](this).Collect(this.P(2), obstacles)
        for obstacle := range Java_DesktopRange[IGDGameLayer](obstacles) { _ = obstacle;
            if obstacle == layer || obstacle.IsDestroyed() {
                continue
            }
            if obstacle.GDGameLayer_().Field != (*GDMarchingField_EMPTY_Access()) {
                var shift []float64 = make([]float64, 2); _ = shift
                if !GDInstruction_FieldContact(obstacle.GDGameLayer_().Field, layer, shift) {
                    continue
                }
                var horizontal bool = shift[0] != 0.0; _ = horizontal
                var sign int = func() int { if (func() float64 { if horizontal { return shift[0] }; return shift[1] }()) < 0.0 { return -1 }; return 1 }(); _ = sign
                if horizontal {
                    var value int64 = layer.GetVelocityProperties().GetVelocityXBasicDecimalP().GetUnscaled(); _ = value
                    layer.GetVelocityProperties().GetVelocityXBasicDecimalP().Setint(sign * int(max(value, -(value))))
                } else {
                    var value int64 = layer.GetVelocityProperties().GetVelocityYBasicDecimalP().GetUnscaled(); _ = value
                    layer.GetVelocityProperties().GetVelocityYBasicDecimalP().Setint(sign * int(max(value, -(value))))
                }
                this.State.EventForces.Reflect(layer, horizontal, sign)
                layer.SetPosition(layer.GetXP() + int(shift[0]), layer.GetYP() + int(shift[1]), layer.GetZP())
                layer.GDGameLayer_().GdObject.GDObject_().ForceAngle = layer.LinearVelocityAngle()
                layer.UpdateGDObject(0)
                break
            }
            if obstacle.GDGameLayer_().GdObject.GDObject_().OrbitSurface && int(layer.GDGameLayer_().GdObject.Angle()) == 0 && this.State.EventForces.Speed(layer) > 0.0 && (this.Type == "Bounce::Bounce::BounceOff") {
                var contact []float64 = make([]float64, 3); _ = contact
                if !GDInstruction_OrbitContact(obstacle.GDGameLayer_().GdObject, layer.GDGameLayer_().GdObject, contact) {
                    continue
                }
                this.State.EventForces.ReflectNormal(layer, contact[0], contact[1])
                layer.SetPosition(layer.GetXP() + int(int64(math.Floor(float64(contact[0] * contact[2]) + 0.5))), layer.GetYP() + int(int64(math.Floor(float64(contact[1] * contact[2]) + 0.5))), layer.GetZP())
                layer.UpdateGDObject(0)
                break
            }
            var dx int = min(layer.GetX2(), obstacle.GetX2()) - max(layer.GetXP(), obstacle.GetXP()); _ = dx
            var dy int = min(layer.GetY2(), obstacle.GetY2()) - max(layer.GetYP(), obstacle.GetYP()); _ = dy
            if dx < 0 || dy < 0 {
                continue
            }
            var horizontal bool = strings.HasSuffix(this.Type, "Horizontally") || (!strings.HasSuffix(this.Type, "Vertically") && dx < dy); _ = horizontal
            var x int = layer.GetXP(); _ = x
            var y int = layer.GetYP(); _ = y
            if horizontal {
                var sign int = func() int { if x + layer.GetX2() < obstacle.GetXP() + obstacle.GetX2() { return -1 }; return 1 }(); _ = sign
                var value int64 = layer.GetVelocityProperties().GetVelocityXBasicDecimalP().GetUnscaled(); _ = value
                layer.GetVelocityProperties().GetVelocityXBasicDecimalP().Setint(sign * int(max(value, -(value))))
                this.State.EventForces.Reflect(layer, true, sign)
                layer.SetPosition(x + sign * (dx + 1), y, layer.GetZP())
            } else {
                var sign int = func() int { if y + layer.GetY2() < obstacle.GetYP() + obstacle.GetY2() { return -1 }; return 1 }(); _ = sign
                var value int64 = layer.GetVelocityProperties().GetVelocityYBasicDecimalP().GetUnscaled(); _ = value
                layer.GetVelocityProperties().GetVelocityYBasicDecimalP().Setint(sign * int(max(value, -(value))))
                this.State.EventForces.Reflect(layer, false, sign)
                layer.SetPosition(x, y + sign * (dy + 1), layer.GetZP())
            }
            layer.GDGameLayer_().GdObject.GDObject_().ForceAngle = layer.LinearVelocityAngle()
            layer.UpdateGDObject(0)
            break
        }
}


// throws Exception
func (this *GDInstruction) SpeedValue(current float64, operator int) float64 {
        var operand float64 = this.N(operator + 1); _ = operand
        switch this.P(operator) {
            case "+":
                return current + operand
            case "-":
                return current - operand
            case "*":
                return current * operand
            case "/":
                return func() float64 { if operand == 0.0 { return current }; return current / operand }()
            default:
                return operand
        }
    panic("unreachable")
}


// throws Exception
func (this *GDInstruction) Spawn(index int, picked []IGDGameLayer, target *GDExtensionObjectList) bool {
        this.SpawnTarget[0] = target
        return this.Execute(index, picked)
}


func GDInstruction_MoveStackRange(destination *ArrayList, height int, source *ArrayList, lower int, upper int) {
GDInstruction_EnsureInitialized()

        var first int = max(0, lower); _ = first
        var last int = min(upper, source.Size() - 1); _ = last
        if first > last {
            return
        }
        var position int = func() int { if height < 0 { return max(0, destination.Size() + height) }; return min(height, destination.Size()) }(); _ = position
        var moved *ArrayList = NewArrayList(Java_SubList(source, first, last + 1)); _ = moved
        Java_SubList(source, first, last + 1).Clear()
        Java_ListInsertAll(destination, min(position, destination.Size()), moved)
}


// throws Exception
func (this *GDInstruction) Change(layer IGDGameLayer) {
layer = JavaDesktopDynamic(layer)

        if layer.GDGameLayer_().StrokeSurface != (*GDStrokeSurface_EMPTY_Access()) && strings.HasPrefix(this.Type, "PrimitiveDrawing::") {
            var surface *GDStrokeSurface = layer.GDGameLayer_().StrokeSurface; _ = surface
            switch this.Type {
                case "PrimitiveDrawing::Drawer::ClearShapes":
                    surface.Clear()
                    return
                case "PrimitiveDrawing::OutlineColor", "PrimitiveDrawing::FillColor":
                    surface.SetColor(GDRichText_Rgb(this.S(1)))
                    return
                case "PrimitiveDrawing::LineV2":
                    {
                        var x float64 = this.N(3); _ = x
                        var y float64 = this.N(4); _ = y
                        var start bool = surface.Width() == 0 && this.State.PressNumber() > 0; _ = start
                        var priorX float64 = func() float64 { if start { return x }; return this.N(1) }(); _ = priorX
                        var priorY float64 = func() float64 { if start { return y }; return this.N(2) }(); _ = priorY
                        surface.Stroke(priorX - float64(layer.GetXP()), priorY - float64(layer.GetYP()), x - float64(layer.GetXP()), y - float64(layer.GetYP()), this.N(5))
                        return
                    }
                fallthrough
                case "PrimitiveDrawing::Circle":
                    var centerX float64 = this.N(1) - float64(layer.GetXP()); _ = centerX
                    var centerY float64 = this.N(2) - float64(layer.GetYP()); _ = centerY
                    surface.Stroke(centerX, centerY, centerX, centerY, 2.0 * this.N(3))
                    return
                default:
                    break
            }
        }
        if this.FieldCellWidth > 0 && layer.GDGameLayer_().Field == (*GDMarchingField_EMPTY_Access()) {
            layer.InitField(this.Util.SceneWindowWidth(), this.Util.SceneWindowHeight(), this.FieldCellWidth, this.FieldCellHeight)
            layer.GDGameLayer_().Field.SetInterpolated(true)
            layer.GDGameLayer_().Field.SetFill(255, 255, 255, 255)
        }
        if strings.HasPrefix(this.Type, "Flash::Flash") {
            var kind string = this.Type[7:strings.LastIndex(this.Type, string("::"))]; _ = kind
            var flash *GDFlash = this.State.Flash(layer, this.P(1), kind, 0.1); _ = flash
            if strings.HasSuffix(this.Type, "::Stop") {
                flash.Stop(layer, this.State)
            } else if strings.HasSuffix(this.Type, "::SetHalfPeriodTime") {
                flash.Period(this.Adjusted(flash.Period().(float64), 2))
            } else if strings.HasSuffix(this.Type, "::Flash") {
                var opacity bool = (kind == "FlashOpacity"); _ = opacity
                flash.Start(layer, this.State, this.N(func() int { if opacity { return 3 }; return 2 }()), func() *BasicColor { if (kind == "FlashColor") { return this.Util.CreateTint(GDInstruction_TintColor(this.S(3))) }; return layer.GDGameLayer_().GdObject.GDObject_().BasicColor }(), func() float64 { if opacity { return this.N(4) }; return 0.0 }(), func() string { if (kind == "FlashEffect") { return this.S(3) }; return "" }())
            }
            return
        }
        switch this.Type {
            case "PlayingCard::PlayingCard::SetCardId":
                this.SetCardId(layer, this.P(1), this.N(2))
                break
            case "GamepadTester::GamepadTester::SetPlayerId":
                var priorId int = func() int { if len(layer.GDGameLayer_().GamepadTester) == 0 { return 1 }; return layer.GDGameLayer_().GamepadTester[0].Player }(); _ = priorId
                var playerId int = int(this.Adjusted(float64(priorId), 1)); _ = playerId
                layer.GDGameLayer_().GamepadTester = []*GDGamepadTester{NewGDGamepadTester(this.State, playerId, this.TesterControls, this.TesterWidth, this.TesterHeight, this.TesterSceneWidth, this.TesterSceneHeight)}
                layer.SetTextGeometry(this.TesterWidth, this.TesterHeight)
                break
            case "Player::PlayerBehavior::PutBomb":
                this.PutBomb(layer)
                break
            case "Player::PlayerBehavior::AllowToWalkOnBomb":
                this.BombContact(layer, true)
                break
            case "Player::PlayerBehavior::SeparateFromBomb":
                this.BombContact(layer, false)
                break
            case "ObjectStack::ObjectStack::MoveInto":
                {
                    var sources *ArrayList = NewArrayList(); _ = sources
                    JavaDesktopDynamic[IGDInstructionOperands](this).Collect(this.P(3), sources)
                    var height int = int(this.N(2)); _ = height
                    var lower int = int(this.N(5)); _ = lower
                    var upper int = int(this.N(6)); _ = upper
                    for source := range Java_DesktopRange[IGDGameLayer](sources) { _ = source;
                        GDInstruction_MoveStackRange(this.State.Stack(layer), height, this.State.Stack(source), lower, upper)
                    }
                    break
                }
            fallthrough
            case "ObjectStack::ObjectStack::AddOnTop":
                var additions *ArrayList = NewArrayList(); _ = additions
                JavaDesktopDynamic[IGDInstructionOperands](this).Collect(this.P(2), additions)
                if this.NewestStackMember && additions.Size() > 1 {
                    Java_SubList(additions, 0, additions.Size() - 1).Clear()
                }
                var stack *ArrayList = this.State.Stack(layer); _ = stack
                for addition := range Java_DesktopRange[IGDGameLayer](additions) { _ = addition;
                    if !stack.Contains(addition) {
                        stack.Add(addition)
                    }
                }
                break
            case "ObjectStack::ObjectStack::Remove":
                var removals *ArrayList = NewArrayList(); _ = removals
                JavaDesktopDynamic[IGDInstructionOperands](this).Collect(this.P(2), removals)
                Java_CollectionRemoveAll(this.State.Stack(layer), removals)
                break
            case "ObjectStack::ObjectStack::Clear":
                this.State.Stack(layer).Clear()
                break
            case "ObjectStack::ObjectStack::Shuffle":
                {
                    var cards *ArrayList = this.State.Stack(layer); _ = cards
                    for i := int(cards.Size() - 1); i > 0; i-- {
                        var otherIndex int = int((rand.Float64() * float64((i + 1)))); _ = otherIndex
                        var card IGDGameLayer = Java_CollectionValue[IGDGameLayer](cards.Get(i)); _ = card
                        cards.Set(i, Java_CollectionValue[IGDGameLayer](cards.Get(otherIndex)))
                        cards.Set(otherIndex, card)
                    }
                    break
                }
            fallthrough
            case "ThreeDFlip::ThreeDFlip::Flip":
                layer.GDGameLayer_().GdObject.GDObject_().ScaleX = -layer.GDGameLayer_().GdObject.GDObject_().ScaleX
                break
            case "ThreeDFlip::ThreeDFlip::FlipToSecond":
                this.State.Flip(layer, ("yes" == this.P(2)) || ("true" == this.P(2)))
                break
            case "ObjectSpawner::ObjectSpawner::SetSpawnerCapacity":
                var owner *GDObjectSpawner = this.State.Spawner(layer); _ = owner
                owner.CapacityField = int(this.Adjusted(float64(owner.CapacityField), 2))
                break
            case "ObjectSpawner::ObjectSpawner::SetSpawnPeriod":
                this.State.Spawner(layer).PeriodField = max(0.0, this.N(2))
                break
            case "ObjectSpawner::ObjectSpawner::SpawnObject":
                this.State.Spawner(layer).Spawn(this.State, layer, this.SpawnTarget[0])
                break
            case "FlipX":
                var legacyFlip bool = ("yes" == this.P(1)) || ("oui" == this.P(1)) || strings.EqualFold(this.P(1), "true"); _ = legacyFlip
                layer.GDGameLayer_().GdObject.GDObject_().ScaleX = max(layer.GDGameLayer_().GdObject.GDObject_().ScaleX, -(layer.GDGameLayer_().GdObject.GDObject_().ScaleX)) * float32((func() int { if legacyFlip { return -1 }; return 1 }()))
                break
            case "FlippableCapability::FlippableBehavior::FlipX", "FlippableCapability::FlippableBehavior::FlipY":
                var flip bool = ("yes" == this.P(2)) || ("oui" == this.P(2)) || strings.EqualFold(this.P(2), "true"); _ = flip
                if strings.HasSuffix(this.Type, "FlipY") {
                    layer.GDGameLayer_().GdObject.GDObject_().ScaleY = max(layer.GDGameLayer_().GdObject.GDObject_().ScaleY, -(layer.GDGameLayer_().GdObject.GDObject_().ScaleY)) * float32((func() int { if flip { return -1 }; return 1 }()))
                } else {
                    layer.GDGameLayer_().GdObject.GDObject_().ScaleX = max(layer.GDGameLayer_().GdObject.GDObject_().ScaleX, -(layer.GDGameLayer_().GdObject.GDObject_().ScaleX)) * float32((func() int { if flip { return -1 }; return 1 }()))
                }
                break
            case "MarchingSquares::MarchingSquaresBehavior::ClearField":
                layer.GDGameLayer_().Field.Clear()
                break
            case "MarchingSquares::MarchingSquaresBehavior::SetCellWidth":
                layer.GDGameLayer_().Field.SetCellSize(this.N(2), layer.GDGameLayer_().Field.CellHeight())
                break
            case "MarchingSquares::MarchingSquaresBehavior::SetCellHeight":
                layer.GDGameLayer_().Field.SetCellSize(layer.GDGameLayer_().Field.CellWidth(), this.N(2))
                break
            case "MarchingSquares::MarchingSquaresBehavior::SetFillOutside":
                layer.GDGameLayer_().Field.SetFillOutside(this.CopySetting(2))
                break
            case "MarchingSquares::MarchingSquaresBehavior::SetThreshold":
                layer.GDGameLayer_().Field.SetThreshold(this.N(2))
                break
            case "MarchingSquares::MarchingSquaresBehavior::MergeField":
                {
                    var fields *ArrayList = NewArrayList(); _ = fields
                    JavaDesktopDynamic[IGDInstructionOperands](this).Collect(this.P(2), fields)
                    var operation string = this.S(4); _ = operation
                    for field := range Java_DesktopRange[IGDGameLayer](fields) { _ = field;
                        if !field.IsDestroyed() {
                            layer.GDGameLayer_().Field.Merge(field.GDGameLayer_().Field, operation)
                        }
                    }
                    break
                }
            fallthrough
            case "MarchingSquares::MarchingSquaresBehavior::TransformField":
                layer.GDGameLayer_().Field.Transform(this.N(2), this.N(3))
                break
            case "MarchingSquares::MarchingSquaresBehavior::FloodFrom", "MarchingSquares::MarchingSquaresBehavior::UpsidedownFloodFrom":
                layer.GDGameLayer_().Field.Flood(this.N(2), this.N(3), this.N(4), this.N(5), func() float64 { if (len(this.P(6)) == 0) { return 0.0 }; return this.N(6) }(), strings.HasSuffix(this.Type, "::UpsidedownFloodFrom"))
                break
            case "Territory::Territory::Initialize":
                layer.GDGameLayer_().Field.InitializeTerritory(19.0)
                break
            case "PathPainter::PathPainter::DrawPathOnField":
                {
                    if !this.State.FieldPaths.ContainsKey(layer) {
                        break
                    }
                    var fields *ArrayList = NewArrayList(); _ = fields
                    JavaDesktopDynamic[IGDInstructionOperands](this).Collect(this.P(2), fields)
                    for field := range Java_DesktopRange[IGDGameLayer](fields) { _ = field;
                        if !field.IsDestroyed() {
                            this.State.FieldPaths.Get(layer).Deposit(field.GDGameLayer_().Field)
                        }
                    }
                    break
                }
            fallthrough
            case "PathPainter::PathPainter::Abort", "PathPainter::PathPainter::Reset":
                {
                    if !this.State.FieldPaths.ContainsKey(layer) {
                        break
                    }
                    var path *GDFieldPath = Java_CollectionValue[*GDFieldPath](this.State.FieldPaths.Get(layer)); _ = path
                    var cursorX float64 = JavaDesktopDynamic[IGDInstructionOperands](this).Number("CursorX()"); _ = cursorX
                    var cursorY float64 = JavaDesktopDynamic[IGDInstructionOperands](this).Number("CursorY()"); _ = cursorY
                    path.Reset(strings.HasSuffix(this.Type, "::Reset") && this.State.PointerDown("Left"), cursorX, cursorY)
                    path.Display(layer, cursorX, cursorY)
                    break
                }
            fallthrough
            case "SpriteToggleSwitch::SpriteToggleSwitch::ToggleChecked":
                this.State.SetSwitch(layer, !this.State.Checked(layer))
                break
            case "MarchingSquares::MarchingSquaresBehavior::ClampField":
                layer.GDGameLayer_().Field.Clamp(this.N(2), this.N(3))
                break
            case "MarchingSquares::MarchingSquaresBehavior::SetGridValue":
                layer.GDGameLayer_().Field.SetGridValue(int(this.N(2)), int(this.N(3)), this.N(4))
                break
            case "MarchingSquares::MarchingSquaresBehavior::AddHill":
                layer.GDGameLayer_().Field.Hill(this.N(2), this.N(3), this.N(4), this.N(5), this.N(6), this.N(7), this.S(8))
                break
            case "MarchingSquares::MarchingSquaresBehavior::AddLine":
                layer.GDGameLayer_().Field.Stroke(this.N(2), this.N(3), this.N(4), this.N(5), this.N(6), this.N(7), false)
                break
            case "MarchingSquares::MarchingSquaresBehavior::AddDisk", "MarchingSquares::MarchingSquaresBehavior::MaskDisk":
                var diskX float64 = this.N(2); _ = diskX
                var diskY float64 = this.N(3); _ = diskY
                layer.GDGameLayer_().Field.Stroke(diskX, diskY, diskX, diskY, this.N(4), this.N(5), strings.HasSuffix(this.Type, "MaskDisk"), strings.HasSuffix(this.Type, "AddDisk") && ("Addition" == this.S(6)))
                break
            case "MarchingSquares::MarchingSquaresBehavior::DrawField":
                layer.GDGameLayer_().Field.Draw()
                break
            case "MarchingSquares::MarchingSquaresBehavior::UpdateHitboxes":
                layer.GDGameLayer_().Field.UpdateHitboxes()
                break
            case "SnapToGrid::SnapObjectToVirtualGrid":
                {
                    var cellWidth float64 = this.N(2); _ = cellWidth
                    var cellHeight float64 = this.N(3); _ = cellHeight
                    if cellWidth <= 0.0 || cellHeight <= 0.0 {
                        break
                    }
                    var offsetX float64 = this.N(4); _ = offsetX
                    var offsetY float64 = this.N(5); _ = offsetY
                    var x int = int(int64(math.Floor(float64(cellWidth * math.Floor(float64((float64(layer.GDGameLayer_().GdObject.X()) - offsetX) / cellWidth + 0.5)) + offsetX) + 0.5))); _ = x
                    var y int = int(int64(math.Floor(float64(cellHeight * math.Floor(float64((float64(layer.GDGameLayer_().GdObject.Y()) - offsetY) / cellHeight + 0.5)) + offsetY) + 0.5))); _ = y
                    layer.SetPosition(x, y, layer.GetZP())
                    layer.UpdateGDObject(0)
                    break
                }
            fallthrough
            case "PrimitiveDrawing::OutlineOpacity":
                if func() bool { _, ok := any(layer.GDGameLayer_().PrimitiveDrawing).(*GDPrimitiveDrawing); return ok }() {
                    var outline *GDPrimitiveDrawing = func() *GDPrimitiveDrawing { value := any(layer.GDGameLayer_().PrimitiveDrawing); if value == nil { var zero *GDPrimitiveDrawing; return zero }; return value.(*GDPrimitiveDrawing) }(); _ = outline
                    outline.OutlineOpacity = max(0, min(255, int(this.Adjusted(float64(outline.OutlineOpacity), 1))))
                }
                break
            case "PrimitiveDrawing::OutlineSize":
                if this.DrawingStyle && func() bool { _, ok := any(layer.GDGameLayer_().PrimitiveDrawing).(*GDPrimitiveDrawing); return ok }() {
                    var outlines *GDPrimitiveDrawing = func() *GDPrimitiveDrawing { value := any(layer.GDGameLayer_().PrimitiveDrawing); if value == nil { var zero *GDPrimitiveDrawing; return zero }; return value.(*GDPrimitiveDrawing) }(); _ = outlines
                    outlines.OutlineSize = max(0, int(this.Adjusted(float64(outlines.OutlineSize), 1)))
                    break
                }
                layer.Control().Thickness = max(0, int(int64(math.Floor(float64(this.Adjusted(float64(layer.Control().Thickness), 1)) + 0.5))))
                break
            case "PrimitiveDrawing::Rectangle":
                if this.DrawingStyle && func() bool { _, ok := any(layer.GDGameLayer_().PrimitiveDrawing).(*GDPrimitiveDrawing); return ok }() {
                    var rectangles *GDPrimitiveDrawing = func() *GDPrimitiveDrawing { value := any(layer.GDGameLayer_().PrimitiveDrawing); if value == nil { var zero *GDPrimitiveDrawing; return zero }; return value.(*GDPrimitiveDrawing) }(); _ = rectangles
                    var ox int = func() int { if rectangles.Absolute { return layer.GetXP() }; return 0 }(); _ = ox
                    var oy int = func() int { if rectangles.Absolute { return layer.GetYP() }; return 0 }(); _ = oy
                    rectangles.Rectangle(int(this.N(1)) - ox, int(this.N(2)) - oy, int(this.N(3)) - ox, int(this.N(4)) - oy)
                    break
                }
                this.State.AddViewControl(layer)
                var absolute bool = func() bool { _, ok := any(layer.GDGameLayer_().PrimitiveDrawing).(*GDPrimitiveDrawing); return ok }() && (func() *GDPrimitiveDrawing { value := any(layer.GDGameLayer_().PrimitiveDrawing); if value == nil { var zero *GDPrimitiveDrawing; return zero }; return value.(*GDPrimitiveDrawing) }()).Absolute; _ = absolute
                var shiftX int = func() int { if absolute { return layer.GetXP() }; return 0 }(); _ = shiftX
                var shiftY int = func() int { if absolute { return layer.GetYP() }; return 0 }(); _ = shiftY
                layer.Control().Rectangle(int(this.N(1)) - shiftX, int(this.N(2)) - shiftY, int(this.N(3)) - shiftX, int(this.N(4)) - shiftY, layer.Control().Outline)
                break
            case "PrimitiveDrawing::FillOpacity":
                if layer.GDGameLayer_().Field != (*GDMarchingField_EMPTY_Access()) {
                    layer.GDGameLayer_().Field.SetFillOpacity(int(this.Adjusted(float64(layer.GDGameLayer_().Field.FillOpacity()), 1)))
                }
                if func() bool { _, ok := any(layer.GDGameLayer_().PrimitiveDrawing).(*GDPrimitiveDrawing); return ok }() {
                    var painter *GDPrimitiveDrawing = func() *GDPrimitiveDrawing { value := any(layer.GDGameLayer_().PrimitiveDrawing); if value == nil { var zero *GDPrimitiveDrawing; return zero }; return value.(*GDPrimitiveDrawing) }(); _ = painter
                    painter.FillOpacity = max(0, min(255, int(this.Adjusted(float64(painter.FillOpacity), 1))))
                }
                break
            case "PrimitiveDrawing::OutlineColor", "PrimitiveDrawing::FillColor", "PrimitiveDrawing::LineV2", "PrimitiveDrawing::Line", "PrimitiveDrawing::Circle":
                if layer.GDGameLayer_().Field != (*GDMarchingField_EMPTY_Access()) && (this.Type == "PrimitiveDrawing::FillColor") {
                    layer.GDGameLayer_().Field.SetFillColor(GDRichText_Rgb(this.S(1)))
                    break
                }
                if func() bool { _, ok := any(layer.GDGameLayer_().PrimitiveDrawing).(*GDPrimitiveDrawing); return ok }() {
                    var drawing *GDPrimitiveDrawing = func() *GDPrimitiveDrawing { value := any(layer.GDGameLayer_().PrimitiveDrawing); if value == nil { var zero *GDPrimitiveDrawing; return zero }; return value.(*GDPrimitiveDrawing) }(); _ = drawing
                    if strings.HasSuffix(this.Type, "Color") {
                        var rgb string = this.S(1); _ = rgb
                        drawing.Color(strings.HasSuffix(this.Type, "FillColor"), func() int { if (";;" == rgb) { return 0 }; return GDRichText_Rgb(rgb) }())
                    } else {
                        var originX int = func() int { if drawing.Absolute { return layer.GetXP() }; return 0 }(); _ = originX
                        var originY int = func() int { if drawing.Absolute { return layer.GetYP() }; return 0 }(); _ = originY
                        var circle bool = strings.HasSuffix(this.Type, "Circle"); _ = circle
                        drawing.Draw(circle, int(int64(math.Floor(float64(this.N(1)) + 0.5))) - originX, int(int64(math.Floor(float64(this.N(2)) + 0.5))) - originY, func() int { if circle { return 0 }; return int(int64(math.Floor(float64(this.N(3)) + 0.5))) - originX }(), func() int { if circle { return 0 }; return int(int64(math.Floor(float64(this.N(4)) + 0.5))) - originY }(), int(int64(math.Floor(float64(this.N(func() int { if circle { return 3 }; return 5 }())) + 0.5))))
                    }
                }
                break
            case "Physics2::AddDistanceJoint", "Physics2::AddRevoluteJointBetweenTwoBodies", "Physics2::AddPrismaticJoint", "Physics2::AddPulleyJoint", "Physics2::AddGearJoint", "Physics2::AddWheelJoint", "Physics2::AddWeldJoint", "Physics2::AddRopeJoint", "Physics2::AddFrictionJoint", "Physics2::AddMotorJoint":
                var jointId int; _ = jointId
                if ("Physics2::AddGearJoint" == this.Type) {
                    jointId = this.State.Physics().Gear(this)
                } else {
                    var partners *ArrayList = NewArrayList(); _ = partners
                    JavaDesktopDynamic[IGDInstructionOperands](this).Collect(this.P(func() int { if ("Physics2::AddMotorJoint" == this.Type) { return 2 }; return 4 }()), partners)
                    if partners.IsEmpty() {
                        break
                    }
                    jointId = this.State.Physics().Connect(this.Type, layer, this.SourceLayer(partners), this)
                }
                var output string = this.P(len(this.Parameters) - 1); _ = output
                if jointId > 0 && !(len(output) == 0) {
                    this.Variables.Set(this.Scene, output, jointId)
                }
                break
            case "Physics2::AddMouseJoint":
                var handle int = this.State.Physics().Mouse(layer, this.N(2), this.N(3), func() float64 { if (len(this.P(4)) == 0) { return 500.0 }; return this.N(4) }(), func() float64 { if (len(this.P(5)) == 0) { return 10.0 }; return this.N(5) }(), func() float64 { if (len(this.P(6)) == 0) { return 1.0 }; return this.N(6) }()); _ = handle
                if !(len(this.P(7)) == 0) {
                    this.Variables.Set(this.Scene, this.P(7), handle)
                }
                break
            case "Physics2::AddRevoluteJoint":
                if !this.State.Physics().Ready() {
                    this.State.AfterSeconds(0.0, NewGDInstruction_Anonymous1(this))
                    break
                }
                var joint int = this.State.Physics().Pivot(layer, this.N(2), this.N(3), ("yes" == this.P(4)), this.N(5), this.N(6), this.N(7), ("yes" == this.P(8)), this.N(9), this.N(10)); _ = joint
                if !(len(this.P(11)) == 0) {
                    this.Variables.Set(this.Scene, this.P(11), joint)
                }
                break
            case "Physics2::SetFixedRotation":
                this.State.Physics().FixedRotation(layer, ("yes" == this.P(2)) || strings.EqualFold(this.P(2), "true"))
                break
            case "Physics2::SetDynamic":
                this.State.Physics().Dynamic(layer)
                break
            case "Physics2::SetStatic":
                this.State.Physics().StationaryMode(layer)
                break
            case "Physics2::LinearVelocityX", "Physics2::LinearVelocityY":
                var physics *GDPhysicsWorld = this.State.Physics(); _ = physics
                var velocityX bool = strings.HasSuffix(this.Type, "X"); _ = velocityX
                var v float64 = this.SpeedValue(physics.Velocity(layer, velocityX).(float64), 2); _ = v
                physics.Velocity(layer, func() float64 { if velocityX { return v }; return physics.Velocity(layer, true).(float64) }(), func() float64 { if velocityX { return physics.Velocity(layer, false).(float64) }; return v }())
                break
            case "Physics2::LinearVelocityAngle":
                var radians float64 = (float64(this.N(2)) * math.Pi / 180); _ = radians
                var velocity float64 = this.N(3); _ = velocity
                this.State.Physics().Velocity(layer, velocity * math.Cos(float64(radians)), velocity * math.Sin(float64(radians)))
                break
            case "Physics2::LinearDamping":
                this.State.Physics().Damping(layer, this.SpeedValue(this.State.Physics().Damping(layer).(float64), 2))
                break
            case "Physics2::ApplyForce":
                this.State.Physics().ForceAt(layer, this.N(2), this.N(3), this.N(4), this.N(5))
                break
            case "Physics2::ApplyPolarImpulse", "Physics2::ApplyPolarForce":
                var forceAngleRadians float64 = (float64(this.N(2)) * math.Pi / 180); _ = forceAngleRadians
                var magnitude float64 = this.N(3); _ = magnitude
                if (this.Type == "Physics2::ApplyPolarImpulse") {
                    this.State.Physics().ImpulseAt(layer, math.Cos(float64(forceAngleRadians)) * magnitude, math.Sin(float64(forceAngleRadians)) * magnitude, this.N(4), this.N(5))
                } else {
                    this.State.Physics().ForceAt(layer, math.Cos(float64(forceAngleRadians)) * magnitude, math.Sin(float64(forceAngleRadians)) * magnitude, this.N(4), this.N(5))
                }
                break
            case "Physics2::ApplyTorque":
                this.State.Physics().Torque(layer, this.N(2))
                break
            case "Physics2::ApplyImpulse":
                this.State.Physics().ImpulseAt(layer, this.N(2), this.N(3), this.N(4), this.N(5))
                break
            case "Physics2::ApplyImpulseTowardPosition":
                this.State.Physics().ImpulseToward(layer, this.N(2), this.N(3), this.N(4), this.N(5), this.N(6))
                break
            case "Physics2::ApplyForceTowardPosition":
                this.State.Physics().Force(layer, this.N(2), this.N(3), this.N(4), this.N(5), this.N(6))
                break
            case "ActivateBehavior":
                var enabled bool = ("yes" == this.P(2)) || ("oui" == this.P(2)) || strings.EqualFold(this.P(2), "true"); _ = enabled
                if ("PlatformerObject" == this.P(1)) {
                    this.State.Platforms.Active(layer, enabled)
                } else {
                    this.State.EnableBehavior(layer, this.P(1), enabled)
                }
                break
            case "PanelSpriteButton::PanelSpriteButton::Activate":
                this.State.EnableBehavior(layer, "ButtonFSM", ("yes" == this.P(1)) || ("oui" == this.P(1)) || strings.EqualFold(this.P(1), "true"))
                break
            case "SpriteMultitouchJoystick::SpriteMultitouchJoystick::ActivateControl":
                this.State.EnableBehavior(layer, "Joystick", ("yes" == this.P(1)) || strings.EqualFold(this.P(1), "true"))
                break
            case "SpriteMultitouchJoystick::SpriteMultitouchJoystick::TeleportAndPress":
                if func() bool { _, ok := any(layer.GDGameLayer_().GdObject).(SoftJoystickInterface); return ok }() && this.State.StartedTouches() > 0 {
                    var id int = this.State.StartedId(0); _ = id
                    (func() SoftJoystickInterface { value := any(layer.GDGameLayer_().GdObject); if value == nil { var zero SoftJoystickInterface; return zero }; return value.(SoftJoystickInterface) }()).SetId(id)
                    layer.SetPosition(this.State.TouchCoordinate(id, true) - layer.GDGameLayer_().GdObject.GDObject_().Width / 2, this.State.TouchCoordinate(id, false) - layer.GDGameLayer_().GdObject.GDObject_().Height / 2, layer.GetZP())
                    layer.UpdateGDObject(0)
                    this.State.EnableBehavior(layer, "Joystick", true)
                }
                break
            case "TileMap::SetAnimationSpeedScale":
                layer.GDGameLayer_().TiledScene.Speed = this.Adjusted(layer.GDGameLayer_().TiledScene.Speed, 1)
                break
            case "TileMap::SetDisplayMode":
                layer.GDGameLayer_().TiledScene.Mode = this.S(1)
                break
            case "TileMap::SetLayerIndex":
                layer.GDGameLayer_().TiledScene.Index = int(this.Adjusted(float64(layer.GDGameLayer_().TiledScene.Index), 1))
                break
            case "TileMap::SetTilemapJsonFile":
                layer.GDGameLayer_().TiledScene.File = this.P(1)
                break
            case "TopDownMovementBehavior::IgnoreDefaultControls":
                this.State.TopDown.IgnoreDefaultControls(layer, ("yes" == this.P(2)) || strings.EqualFold("true", this.P(2)))
                break
            case "TopDownMovementBehavior::MaxSpeed", "TopDownMovementBehavior::Deceleration":
                var speedSetting bool = strings.HasSuffix(this.Type, "::MaxSpeed"); _ = speedSetting
                var motionSetting float64 = this.State.TopDown.Setting(layer, speedSetting, this.InitialMotionSetting); _ = motionSetting
                this.State.TopDown.Configure(layer, speedSetting, this.Adjusted(motionSetting, 2))
                break
            case "TopDownMovementBehavior::SimulateLeftKey":
                this.State.TopDown.Control(layer, "Left")
                break
            case "TopDownMovementBehavior::SimulateRightKey":
                this.State.TopDown.Control(layer, "Right")
                break
            case "TopDownMovementBehavior::SimulateUpKey":
                this.State.TopDown.Control(layer, "Up")
                break
            case "TopDownMovementBehavior::SimulateDownKey":
                this.State.TopDown.Control(layer, "Down")
                break
            case "TopDownMovementBehavior::SimulateControl":
                this.State.TopDown.Control(layer, this.S(2))
                break
            case "AdvancedJump::HorizontalDash::SimulateDashKey":
                if this.State.Enabled(layer, this.P(1)) {
                    this.State.Platforms.Dash(layer)
                }
                break
            case "AdvancedJump::DiveDash::SimulateDiveKey":
                if this.State.Enabled(layer, this.P(1)) {
                    this.State.Platforms.Dive(layer)
                }
                break
            case "HedgehogPlatformer::HedgehogCharacter::SimulateLeftKey":
                this.State.Hedgehog.Control(layer, "Left")
                break
            case "HedgehogPlatformer::HedgehogCharacter::SimulateRightKey":
                this.State.Hedgehog.Control(layer, "Right")
                break
            case "HedgehogPlatformer::HedgehogCharacter::SimulateJumpKey", "HedgehogPlatformer::HedgehogCharacterRolling::SimulateSpindashOrJumpKey":
                this.State.Hedgehog.Control(layer, "Jump")
                break
            case "PlatformBehavior::SimulateLeftKey":
                this.State.Platforms.Control(layer, "Left")
                break
            case "PlatformBehavior::SimulateRightKey":
                this.State.Platforms.Control(layer, "Right")
                break
            case "PlatformBehavior::SimulateUpKey":
                this.State.Platforms.Control(layer, "Up")
                break
            case "PlatformBehavior::SimulateDownKey":
                this.State.Platforms.Control(layer, "Down")
                break
            case "PlatformBehavior::SimulateLadderKey":
                this.State.Platforms.Control(layer, "Ladder")
                break
            case "PlatformBehavior::SimulateJumpKey":
                this.State.Platforms.Control(layer, "Jump")
                break
            case "Tween::StopTween":
                this.State.Tweens.Stop(layer, this.S(2), ("yes" == this.P(3)) || strings.EqualFold(this.P(3), "true"))
                break
            case "Tween::TweenBehavior::AddObjectVariableTween3":
                this.State.Tweens.StartVariable(layer, this.S(2), this.StructurePath(this.P(3)), this.Variables, this.N(4), this.S(5), this.State.SceneTime(), int64((1000.0 * this.N(6))), ("yes" == this.P(7)) || strings.EqualFold(this.P(7), "true"))
                break
            case "Tween::TweenBehavior::AddObjectOpacityTween3":
                this.State.Tweens.StartOpacity(layer, this.S(3), this.N(4), this.S(5), this.State.SceneTime(), int64((1000.0 * this.N(6))), ("yes" == this.P(7)) || strings.EqualFold(this.P(7), "true"))
                break
            case "Tween::TweenBehavior::AddObjectOpacityTween2", "Tween::AddObjectOpacityTween":
                this.State.Tweens.StartOpacity(layer, this.S(2), this.N(3), this.S(4), this.State.SceneTime(), int64((this.N(5) * float64((func() int { if strings.HasSuffix(this.Type, "Tween2") { return 1000 }; return 1 }())))), ("yes" == this.P(6)) || ("oui" == this.P(6)) || strings.EqualFold(this.P(6), "true"))
                break
            case "Tween::TweenBehavior::AddObjectScaleTween2", "Tween::AddObjectScaleTween":
                this.State.Tweens.StartScale(layer, this.S(2), this.N(3), this.N(4), this.S(5), this.State.SceneTime(), int64(math.Floor(float64(this.N(6) * float64((func() int { if strings.HasSuffix(this.Type, "Tween2") { return 1000 }; return 1 }()))) + 0.5)), ("yes" == this.P(7)) || ("oui" == this.P(7)) || strings.EqualFold(this.P(7), "true"))
                break
            case "Tween::AddObjectAngleTween":
                this.State.Tweens.StartAngle(layer, this.S(2), this.N(3), this.S(4), this.State.SceneTime(), int64(this.N(5)), ("yes" == this.P(6)) || ("oui" == this.P(6)))
                break
            case "Tween::TweenBehavior::AddObjectPositionTween2", "Tween::AddObjectPositionTween":
                this.State.Tweens.StartPosition(layer, this.S(2), this.N(3), this.N(4), this.S(5), this.State.SceneTime(), int64((this.N(6) * float64((func() int { if strings.HasSuffix(this.Type, "Tween2") { return 1000 }; return 1 }())))), ("yes" == this.P(7)) || ("oui" == this.P(7)))
                break
            case "Tween::TweenBehavior::AddObjectPositionXTween2", "Tween::TweenBehavior::AddObjectPositionYTween2":
                this.State.Tweens.Start(layer, this.S(2), strings.HasSuffix(this.Type, "XTween2"), this.N(3), this.S(4), this.State.SceneTime(), int64((this.N(5) * 1000.0)), ("yes" == this.P(6)) || ("oui" == this.P(6)) || strings.EqualFold(this.P(6), "true"))
                break
            case "Tween::AddObjectPositionXTween", "Tween::AddObjectPositionYTween":
                this.State.Tweens.Start(layer, this.S(2), strings.HasSuffix(this.Type, "XTween"), this.N(3), this.S(4), this.State.SceneTime(), int64(this.N(5)), ("yes" == this.P(6)) || ("oui" == this.P(6)))
                break
            case "SetCenter", "SetCenterX", "SetCenterY":
                var x int = func() int { if (this.Type == "SetCenterY") { return layer.GetXP() }; return this.CenterPosition(layer.GetXP(), layer.GDGameLayer_().GdObject.GDObject_().Width, 1) }(); _ = x
                var y int = func() int { if (this.Type == "SetCenterX") { return layer.GetYP() }; return this.CenterPosition(layer.GetYP(), layer.GDGameLayer_().GdObject.GDObject_().Height, func() int { if (this.Type == "SetCenter") { return 3 }; return 1 }()) }(); _ = y
                layer.SetPosition(x, y, layer.GetZP())
                layer.UpdateGDObject(0)
                break
            case "PlatformBehavior::MaxSpeed":
                this.State.Platforms.SetMaximumSpeed(layer, this.SpeedValue(this.State.Platforms.MaximumSpeed(layer), 2))
                break
            case "SpineObject::SpineObject::SetAnimation":
                var duration float32 = float32(this.Adjusted(float64(layer.GDGameLayer_().GdObject.GDObject_().AnimationMixingDuration), 1)); _ = duration
                if Float_IsFinite(duration) {
                    layer.GDGameLayer_().GdObject.GDObject_().AnimationMixingDuration = max(0, duration)
                }
                break
            case "ChangeAnimationSpeedScale", "AnimatableCapability::AnimatableBehavior::SetSpeedScale":
                layer.GDGameLayer_().GdObject.GDObject_().TimeScale = float32(this.SpeedValue(float64(layer.GDGameLayer_().GdObject.GDObject_().TimeScale), func() int { if ("ChangeAnimationSpeedScale" == this.Type) { return 1 }; return 2 }()))
                break
            case "Show", "Hide":
                layer.SetVisible((this.Type == "Show"))
                break
            case "PauseAnimation", "AnimatableCapability::AnimatableBehavior::PauseAnimation":
                layer.PauseAnimation()
                break
            case "PlayAnimation", "AnimatableCapability::AnimatableBehavior::PlayAnimation":
                layer.GDGameLayer_().AnimationPaused = false
                break
            case "ChangeSprite":
                layer.ChangeFrame(int(this.N(2)))
                break
            case "ChangeAnimation", "AnimatableCapability::AnimatableBehavior::SetIndex":
                var animationOperand int = func() int { if ("ChangeAnimation" == this.Type) { return 2 }; return 3 }(); _ = animationOperand
                if ("=" == this.P(animationOperand - 1)) && strings.HasPrefix(this.P(animationOperand), "\"") {
                    if layer.GDGameLayer_().GdObject.SetAnimation(layer.GDGameLayer_().GdObject.GetAnimation(this.S(animationOperand))) {
                        layer.ResetAnimation()
                    }
                    break
                }
                var oldAnimation int = layer.GDGameLayer_().GdObject.GDObject_().Animation; _ = oldAnimation
                var change int = int(this.N(animationOperand)); _ = change
                var nextAnimation int; _ = nextAnimation
                switch this.P(animationOperand - 1) {
                    case "+":
                        nextAnimation = oldAnimation + change
                        break
                    case "-":
                        nextAnimation = oldAnimation - change
                        break
                    case "*":
                        nextAnimation = oldAnimation * change
                        break
                    case "/":
                        if change == 0 {
                            return
                        }
                        nextAnimation = oldAnimation / change
                        break
                    default:
                        nextAnimation = change
                }
                if layer.GDGameLayer_().GdObject.SetAnimationByIndex(nextAnimation) {
                    layer.ResetAnimation()
                }
                break
            case "AnimatableCapability::AnimatableBehavior::SetName", "SetAnimationName":
                var nameIndex int = func() int { if (this.Type == "SetAnimationName") { return 1 }; return 3 }(); _ = nameIndex
                if layer.GDGameLayer_().GdObject.SetAnimation(layer.GDGameLayer_().GdObject.GetAnimation(this.S(nameIndex))) {
                    layer.ResetAnimation()
                }
                break
            case "TextContainerCapability::TextContainerBehavior::SetValue":
                layer.SetText(this.S(3))
                break
            case "TextInput::TextInputObject::Focus":
                GDTextInputFocus_GetInstance().Focus(layer)
                break
            case "TextInput::TextInputObject::SetText", "TextObject::String":
                layer.SetText(func() string { if ("+" == this.P(1)) { return layer.Text() + this.S(2) }; return this.S(2) }())
                break
            case "PlatformBehavior::JumpSpeed":
                this.State.Platforms.JumpSpeed(layer, this.Adjusted(this.State.Platforms.JumpSpeed(layer).(float64), 2))
                break
            case "PlatformBehavior::Gravity":
                this.State.Platforms.Gravity(layer, this.Adjusted(this.State.Platforms.Gravity(layer).(float64), 2))
                break
            case "PlatformBehavior::MaxFallingSpeed":
                this.State.Platforms.MaxFall(layer, this.Adjusted(this.State.Platforms.MaxFall(layer).(float64), 2))
                break
            case "PlatformBehavior::JumpSustainTime":
                this.State.Platforms.Sustain(layer, this.Adjusted(this.State.Platforms.Sustain(layer).(float64), 2))
                break
            case "PlatformerTrajectory::PlatformerEvaluator::SetJumpHeight":
                this.State.Platforms.JumpHeight(layer, this.N(2))
                break
            case "PlatformerTrajectory::PlatformerEvaluator::DrawJump":
                {
                    var jumpPainters *ArrayList = NewArrayList(); _ = jumpPainters
                    JavaDesktopDynamic[IGDInstructionOperands](this).Collect(this.P(2), jumpPainters)
                    for jumpPainter := range Java_DesktopRange[IGDGameLayer](jumpPainters) { _ = jumpPainter;
                        if func() bool { _, ok := any(jumpPainter.GDGameLayer_().PrimitiveDrawing).(*GDPrimitiveDrawing); return ok }() {
                            this.State.Platforms.DrawJump(layer, func() *GDPrimitiveDrawing { value := any(jumpPainter.GDGameLayer_().PrimitiveDrawing); if value == nil { var zero *GDPrimitiveDrawing; return zero }; return value.(*GDPrimitiveDrawing) }())
                        }
                    }
                    break
                }
            fallthrough
            case "PrimitiveDrawing::Drawer::ClearShapes":
                if func() bool { _, ok := any(layer.GDGameLayer_().PrimitiveDrawing).(*GDPrimitiveDrawing); return ok }() {
                    (func() *GDPrimitiveDrawing { value := any(layer.GDGameLayer_().PrimitiveDrawing); if value == nil { var zero *GDPrimitiveDrawing; return zero }; return value.(*GDPrimitiveDrawing) }()).ClearShapes()
                }
                break
            case "PlatformBehavior::SetCanJump":
                this.State.Platforms.AllowJump(layer)
                break
            case "PlatformBehavior::SimulateControl":
                this.State.Platforms.Control(layer, this.S(2))
                break
            case "ChangeLayer":
                {
                    var destination string = this.S(1); _ = destination
                    var anyType IGDObject = layer.GDGameLayer_().GdObject; _ = anyType
                    if (destination == anyType.GDObject_().GdLayerName) {
                        break
                    }
                    var offset int = this.State.LayerDepthOffset(destination); _ = offset
                    anyType.GDObject_().GdLayerName = destination
                    if offset > 200 || anyType.GDObject_().PlacementDepthBase > 200 {
                        var logical int = anyType.GDObject_().ZOrder - anyType.GDObject_().PlacementDepthBase; _ = logical
                        anyType.GDObject_().PlacementDepthBase = offset
                        anyType.GDObject_().ZOrder = logical + offset
                        if layer.GetZP() != anyType.GDObject_().ZOrder {
                            layer.SetPosition(layer.GetXP(), layer.GetYP(), anyType.GDObject_().ZOrder)
                            this.State.UpdateDepth(layer)
                        }
                    }
                    break
                }
            fallthrough
            case "SetXY", "MettreXY":
                if ("+" == this.P(1)) && ("+" == this.P(3)) {
                    this.State.EventForces.MoveBy(layer, this.N(2), this.N(4), int64(this.Util.GlobalsGameTickTimeDelayHelper.TimeDelta))
                    break
                }
                var nextX int = int((this.N(2) * float64((func() int { if ("*" == this.P(1)) { return layer.GDGameLayer_().GdObject.X() }; return 1 }())))); _ = nextX
                var nextY int = int((this.N(4) * float64((func() int { if ("*" == this.P(3)) { return layer.GDGameLayer_().GdObject.Y() }; return 1 }())))); _ = nextY
                layer.GDGameLayer_().GdObject.SetX(nextX)
                layer.GDGameLayer_().GdObject.SetY(nextY)
                layer.UpdatePosition()
                break
            case "SetX", "SetY", "MettreX", "MettreY":
                var horizontal bool = (this.Type == "MettreX") || (this.Type == "SetX"); _ = horizontal
                var current int = func() int { if horizontal { return layer.GDGameLayer_().GdObject.X() }; return layer.GDGameLayer_().GdObject.Y() }(); _ = current
                var operand float64 = this.N(2); _ = operand
                var result int; _ = result
                switch this.P(1) {
                    case "=", "":
                        result = int(operand)
                        break
                    case "+":
                        result = int((float64(current) + operand))
                        break
                    case "-":
                        result = int((float64(current) - operand))
                        break
                    case "*":
                        result = int((float64(current) * operand))
                        break
                    case "/":
                        if operand == 0.0 {
                            return
                        }
                        result = int((float64(current) / operand))
                        break
                    default:
                        panic(errors.New(JavaDesktopString(this.P(1))))
                }
                if horizontal {
                    layer.GDGameLayer_().GdObject.SetX(result)
                } else {
                    layer.GDGameLayer_().GdObject.SetY(result)
                }
                layer.UpdatePosition()
                break
            case "VideoAction::Play":
                layer.GDGameLayer_().GdObject.GDObject_().Video.Play()
                break
            case "VideoAction::Pause":
                layer.GDGameLayer_().GdObject.GDObject_().Video.Pause()
                break
            case "VideoAction::Mute":
                layer.GDGameLayer_().GdObject.GDObject_().Video.Mute(strings.EqualFold("yes", this.P(1)) || strings.EqualFold("true", this.P(1)))
                break
            case "VideoAction::Loop":
                layer.GDGameLayer_().GdObject.GDObject_().Video.Loop(strings.EqualFold("yes", this.P(1)) || strings.EqualFold("true", this.P(1)))
                break
            case "VideoAction::SetVolume":
                layer.GDGameLayer_().GdObject.GDObject_().Video.Volume(this.Adjusted(layer.GDGameLayer_().GdObject.GDObject_().Video.Volume().(float64), 1))
                break
            case "VideoAction::SetTime":
                layer.GDGameLayer_().GdObject.GDObject_().Video.Seek(this.Adjusted(layer.GDGameLayer_().GdObject.GDObject_().Video.Time(), 1))
                break
            case "ModVarObjet", "SetNumberObjectVariable":
                var field string = func() string { if strings.Contains(this.P(1), "[") { return this.StructurePath(this.P(1)) }; return this.P(1) }(); _ = field
                var number float64 = this.N(3); _ = number
                var priorNumber float64 = func() float64 { if ("=" == this.P(2)) || !this.Variables.Has(layer.GDGameLayer_().GdObject, field) { return 0.0 }; return Java_NumberDoubleValue((func() any { value := any(this.Variables.Get(layer.GDGameLayer_().GdObject, field)); if value == nil { var zero any; return zero }; return value.(any) }())) }(); _ = priorNumber
                var updated float64; _ = updated
                switch this.P(2) {
                    case "+":
                        updated = priorNumber + number
                        break
                    case "-":
                        updated = priorNumber - number
                        break
                    case "*":
                        updated = priorNumber * number
                        break
                    case "/":
                        if number == 0.0 {
                            return
                        }
                        updated = priorNumber / number
                        break
                    default:
                        updated = number
                }
                this.Variables.Set(layer.GDGameLayer_().GdObject, field, updated)
                break
            case "Bounce::Bounce::BounceOff", "Bounce::Bounce::BounceOffHorizontally", "Bounce::Bounce::BounceOffVertically":
                this.Bounce(layer)
                break
            case "PanelSpriteContinuousBar::PanelSpriteContinuousBar::SetMaxValue":
                layer.Control().SetMaximum(this.Adjusted(layer.Control().Maximum(), 1))
                break
            case "PanelSpriteContinuousBar::PanelSpriteContinuousBar::SetValue":
                if layer.GDGameLayer_().ViewControl.IsMeter() {
                    layer.Control().SetValue(this.Adjusted(layer.Control().Value(), 1))
                    break
                }
                layer.SetBarValue(this.Adjusted(layer.BarValue(), 1))
                break
            case "ResourceBar::ResourceBar::SetValue":
                layer.SetBarValue(this.Adjusted(layer.BarValue(), 1))
                break
            case "AbilityBar::AbilityBar::AddAbility":
                layer.GDGameLayer_().Abilities.Add(this.S(1), this.S(2), this.S(3), this.S(4), this.N(5), int(this.N(6)))
                break
            case "AbilityBar::AbilityBar::SetLocked":
                layer.GDGameLayer_().Abilities.Lock(this.S(1), ("yes" == this.P(2)) || ("oui" == this.P(2)) || strings.EqualFold(this.P(2), "true"))
                break
            case "AbilityBar::AbilityBar::SetHighlighted":
                layer.GDGameLayer_().Abilities.Highlight(this.S(1), ("yes" == this.P(2)) || ("oui" == this.P(2)) || strings.EqualFold(this.P(2), "true"))
                break
            case "AbilityBar::AbilityBar::ResetAllCooldowns":
                layer.GDGameLayer_().Abilities.Reset()
                break
            case "ScoreCounter::ScoreCounter::SetScore":
                layer.SetScore(this.Adjusted(layer.Score(), 1))
                break
            case "PanelSpriteButton::PanelSpriteButton::SetLabelText":
                if layer.GDGameLayer_().GdObject.SetAnimation(layer.GDGameLayer_().GdObject.GetAnimation(this.S(1))) {
                    layer.ResetAnimation()
                }
                break
            case "TextObject::Text::SetFontSize":
                layer.TextStyle().FontPixels = this.Adjusted(layer.TextStyle().FontPixels, 1)
                layer.TextStyle().RefreshDimensions()
                break
            case "TextObject::Scale":
                layer.TextStyle().FontScale = max(this.Adjusted(layer.TextStyle().FontScale, 1), -(this.Adjusted(layer.TextStyle().FontScale, 1)))
                layer.TextStyle().RefreshDimensions()
                break
            case "TextObject::WrappingWidth":
                layer.TextStyle().NaturalWrap = this.Adjusted(layer.TextStyle().NaturalWrap, 1)
                layer.TextStyle().RefreshDimensions()
                break
            case "BBText::SetWrappingWidth":
                layer.TextStyle().Wrap = max(0, int(this.Adjusted(float64(layer.TextStyle().Wrap), 1)))
                break
            case "BBText::SetColor":
                layer.TextStyle().Color = GDRichText_Rgb(this.S(1))
                break
            case "OrbitingObjects::OrbitingObjectEmitter::SetRadiusX", "OrbitingObjects::OrbitingObjectEmitter::SetRadiusY", "OrbitingObjects::OrbitingObjectEmitter::SetQuantity", "OrbitingObjects::OrbitingObjectEmitter::SetOrbitAngularSpeed", "OrbitingObjects::OrbitingObjectEmitter::SetSpiningSpeed", "OrbitingObjects::OrbitingObjectEmitter::AnimateOrbitingObjects":
                this.Orbit(layer)
                break
            case "ScalableCapability::ScalableBehavior::SetY", "ChangeScaleHeight":
                layer.GDGameLayer_().GdObject.GDObject_().ScaleY = float32(max(0.0, this.Adjusted(float64(layer.GDGameLayer_().GdObject.GDObject_().ScaleY), func() int { if (this.Type == "ChangeScaleHeight") { return 1 }; return 2 }())))
                layer.SetScalable()
                layer.UpdateGDObject(0)
                layer.UpdateSize()
                break
            case "ScalableCapability::ScalableBehavior::SetX", "ChangeScaleWidth":
                layer.SetScaleWidth(float32(max(0.0, this.Adjusted(float64(layer.GDGameLayer_().GdObject.GDObject_().ScaleX), func() int { if (this.Type == "ChangeScaleWidth") { return 1 }; return 2 }()))))
                break
            case "ChangeScale":
                var scaleValue float32 = float32(this.N(2)); _ = scaleValue
                layer.GDGameLayer_().GdObject.GDObject_().ScaleX = scaleValue
                layer.GDGameLayer_().GdObject.GDObject_().ScaleY = scaleValue
                layer.UpdateSize()
                break
            case "LevelSelector::LevelSelector::SetUnlockedLevelCount":
                layer.GDGameLayer_().Selector.Unlocked = int(this.Adjusted(float64(layer.GDGameLayer_().Selector.Unlocked), 1))
                break
            case "LevelSelector::LevelSelector::SetStarsFromArray":
                var starPath string = this.StructurePath(this.P(1)); _ = starPath
                var stars any = this.Variables.Get(this.Owner(starPath), starPath); _ = stars
                if func() bool { _, ok := any(stars).([]any); return ok }() {
                    layer.GDGameLayer_().Selector.SetStars(func() []any { value := any(stars); if value == nil { var zero []any; return zero }; return value.([]any) }())
                }
                break
            case "LevelSelector::LevelSelector::GoToPageOfLevel":
                layer.GDGameLayer_().Selector.GoToLevel(int(this.N(1)))
                break
            case "SetZOrder", "ChangePlan":
                var operandZ float64 = this.N(2); _ = operandZ
                layer.GDGameLayer_().GdObject.GDObject_().ZOrder = int((func() float64 { if ("+" == this.P(1)) { return float64(layer.GDGameLayer_().GdObject.GDObject_().ZOrder) + operandZ }; return func() float64 { if ("-" == this.P(1)) { return float64(layer.GDGameLayer_().GdObject.GDObject_().ZOrder) - operandZ }; return operandZ }() }()))
                if ("=" == this.P(1)) {
                    layer.GDGameLayer_().GdObject.GDObject_().ZOrder += layer.GDGameLayer_().GdObject.GDObject_().PlacementDepthBase
                }
                if layer.GetZP() != layer.GDGameLayer_().GdObject.GDObject_().ZOrder {
                    layer.MoveDXYZ(0, 0, layer.GDGameLayer_().GdObject.GDObject_().ZOrder - layer.GetZP())
                    this.State.UpdateDepth(layer)
                }
                break
            case "Health::Health::Hit":
                var hitArgs []any = []any{this.HealthDefaults, layer, this.P(1), this.N(2), this.P(3), this.P(4)}; _ = hitArgs
                this.BehaviorExpressions.Get(this.Type).ProcessExtensionParams(hitArgs, make([]int, 6), make([]int64, 6), make([]float32, 6))
                break
            case "Health::Health::SetHealth":
                var healthArgs []any = []any{"", layer, this.P(1), this.N(2)}; _ = healthArgs
                this.BehaviorExpressions.Get(this.Type).ProcessExtensionParams(healthArgs, make([]int, 4), make([]int64, 4), make([]float32, 4))
                break
            case "Turret::Turret::MoveClockwise":
                layer.GDGameLayer_().GdObject.Turret(this.P(1)).MoveClockwise()
                break
            case "Turret::Turret::MoveCounterClockwise":
                layer.GDGameLayer_().GdObject.Turret(this.P(1)).MoveCounterClockwise()
                break
            case "Turret::Turret::MoveToward":
                layer.GDGameLayer_().GdObject.Turret(this.P(1)).MoveToward(layer.GDGameLayer_().GdObject, this.N(2), this.N(3), this.N(4))
                break
            case "Turret::Turret::SetAimingAngleToward":
                layer.GDGameLayer_().GdObject.Turret(this.P(1)).AimToward(layer, this.N(2), this.N(3))
                break
            case "Turret::Turret::SetAimingAngle":
                layer.GDGameLayer_().GdObject.Turret(this.P(1)).Aim(layer, this.N(2))
                break
            case "PutAroundObject":
                {
                    var centers *ArrayList = NewArrayList(); _ = centers
                    JavaDesktopDynamic[IGDInstructionOperands](this).Collect(this.P(1), centers)
                    if centers.IsEmpty() {
                        break
                    }
                    var pivot IGDObject = this.SourceLayer(centers).GDGameLayer_().GdObject; _ = pivot
                    var radius float64 = this.N(2); _ = radius
                    var bearing float64 = (float64(this.N(3)) * math.Pi / 180); _ = bearing
                    layer.SetPosition(int(int64(math.Floor(float64(float64(pivot.CenterX()) + radius * math.Cos(float64(bearing))) + 0.5))) - layer.GDGameLayer_().GdObject.GDObject_().Width / 2, int(int64(math.Floor(float64(float64(pivot.CenterY()) + radius * math.Sin(float64(bearing))) + 0.5))) - layer.GDGameLayer_().GdObject.GDObject_().Height / 2, layer.GetZP())
                    layer.UpdateGDObject(0)
                    break
                }
            fallthrough
            case "PutAroundPosition":
                {
                    var radius float64 = this.N(3); _ = radius
                    var bearing float64 = (float64(this.N(4)) * math.Pi / 180); _ = bearing
                    layer.SetPosition(int(int64(math.Floor(float64(this.N(1) + radius * math.Cos(float64(bearing))) + 0.5))) - layer.GDGameLayer_().GdObject.GDObject_().Width / 2, int(int64(math.Floor(float64(this.N(2) + radius * math.Sin(float64(bearing))) + 0.5))) - layer.GDGameLayer_().GdObject.GDObject_().Height / 2, layer.GetZP())
                    layer.UpdateGDObject(0)
                    break
                }
            fallthrough
            case "MagneticEffect::MagneticEffect::StopAttraction":
                this.State.Attracted.Hashtable.Remove(layer)
                break
            case "MagneticEffect::MagneticEffect::Attraction":
                var magnets *ArrayList = NewArrayList(); _ = magnets
                JavaDesktopDynamic[IGDInstructionOperands](this).Collect(this.P(2), magnets)
                if magnets.IsEmpty() {
                    break
                }
                var magnet IGDGameLayer = this.SourceLayer(magnets); _ = magnet
                var magneticX float64 = float64(magnet.GDGameLayer_().GdObject.CenterX() - layer.GDGameLayer_().GdObject.CenterX()); _ = magneticX
                var magneticY float64 = float64(magnet.GDGameLayer_().GdObject.CenterY() - layer.GDGameLayer_().GdObject.CenterY()); _ = magneticY
                var separation float64 = math.Hypot(float64(magneticX), float64(magneticY)); _ = separation
                if separation < this.N(3) {
                    this.State.Attracted.Put(layer, true)
                }
                if this.State.Attracted.ContainsKey(layer) {
                    if separation == 0.0 || GDInstruction_Intersects(layer, magnet) {
                        this.State.EventForces.Stop(layer)
                    } else {
                        var speed float64 = this.N(4); _ = speed
                        if Double_IsFinite(speed) {
                            this.State.EventForces.Impulse(layer, (float64(math.Atan2(float64(magneticY), float64(magneticX))) * 180 / math.Pi), speed, int64(this.Util.GlobalsGameTickTimeDelayHelper.TimeDelta))
                        }
                    }
                    if !("yes" == this.P(5)) && !strings.EqualFold(this.P(5), "true") && separation >= this.N(3) {
                        this.State.Attracted.Hashtable.Remove(layer)
                    }
                }
                break
            case "RectangleMovement::RectangleMovement::ToogleClockwise":
                layer.GDGameLayer_().RectanglePath.Toggle()
                break
            case "RectangleMovement::RectangleMovement::TeleportToCorner":
                layer.GDGameLayer_().RectanglePath.Corner(this.S(2))
                break
            case "RectangleMovement::RectangleMovement::SetLeft", "RectangleMovement::RectangleMovement::SetRight", "RectangleMovement::RectangleMovement::SetTop", "RectangleMovement::RectangleMovement::SetBottom", "RectangleMovement::RectangleMovement::SetHorizontalEdgeDuration", "RectangleMovement::RectangleMovement::SetVerticalEdgeDuration":
                layer.GDGameLayer_().RectanglePath.Set(this.Type[strings.LastIndex(this.Type, string(':')) + 1:], this.N(2))
                break
            case "CurvedMovement::SpeedPathMovement::SetPath":
                this.State.Curves.Assign(layer, this.S(2), ("yes" == this.P(4)) || ("true" == this.P(4)))
                break
            case "CurvedMovement::SpeedPathMovement::SetPositionOnPath":
                this.State.Curves.Position(layer, this.N(3))
                break
            case "CurvedMovement::SpeedPathMovement::AccelarateAt":
                this.State.Curves.Accelerate(layer, this.N(2), this.N(3))
                break
            case "TourneVers", "AddForceTowardObject", "AddForceVers":
                var destinations *ArrayList = NewArrayList(); _ = destinations
                JavaDesktopDynamic[IGDInstructionOperands](this).Collect(this.P(1), destinations)
                if destinations.IsEmpty() {
                    break
                }
                var target IGDObject = Java_CollectionValue[IGDGameLayer](destinations.Get(0)).GDGameLayer_().GdObject; _ = target
                var heading float64 = (float64(math.Atan2(float64(target.CenterY() - layer.GDGameLayer_().GdObject.CenterY()), float64(target.CenterX() - layer.GDGameLayer_().GdObject.CenterX()))) * 180 / math.Pi); _ = heading
                if ("TourneVers" == this.Type) {
                    if target.CenterX() != layer.GDGameLayer_().GdObject.CenterX() || target.CenterY() != layer.GDGameLayer_().GdObject.CenterY() {
                        layer.GDGameLayer_().GdObject.SetAngle(int16(int64(math.Floor(float64(heading) + 0.5))), layer)
                    }
                    break
                }
                if this.N(3) == 0.0 {
                    this.State.EventForces.Impulse(layer, heading, this.N(2), int64(this.Util.GlobalsGameTickTimeDelayHelper.TimeDelta))
                } else if (this.Type == "AddForceTowardObject") && ("1" == this.P(3)) {
                    this.State.EventForces.Add(layer, heading, this.N(2))
                } else {
                    layer.AddForceUsingPolarCoordinates(heading, this.N(2), this.N(3))
                }
                break
            case "AddForceAL":
                if (this.AccumulatedForce || this.CreatedOrbitTarget || strings.Contains(this.P(2), ".Value(")) && this.N(3) != 0.0 {
                    this.State.EventForces.Add(layer, this.N(1), this.N(2))
                } else if this.N(3) == 0.0 && !strings.Contains(this.P(1), "LinearVelocityAngle(") {
                    this.State.EventForces.Impulse(layer, this.N(1), this.N(2), int64(this.Util.GlobalsGameTickTimeDelayHelper.TimeDelta))
                } else {
                    layer.AddForceUsingPolarCoordinates(func() float64 { if strings.Contains(this.P(1), "LinearVelocityAngle(") { return float64(layer.LinearVelocityAngle()) }; return this.N(1) }(), this.N(2), this.N(3))
                }
                break
            case "AddForceXY":
                var forceX float64 = this.N(1); _ = forceX
                var forceY float64 = this.N(2); _ = forceY
                if ("1" == this.P(3)) {
                    this.State.EventForces.SetVelocity(layer, forceX, forceY)
                } else {
                    this.State.EventForces.ImpulseXY(layer, forceX, forceY, int64(this.Util.GlobalsGameTickTimeDelayHelper.TimeDelta), this.State.FrameIndex())
                }
                break
            case "Delete":
                if this.UnlinkOnDelete {
                    GDInstruction_UnlinkAll(layer)
                }
                this.State.ForgetStroke(layer)
                this.State.Flock.Remove(layer)
                layer.SetDestroyed(true)
                break
            case "PauseObjectTimer", "UnPauseObjectTimer":
                this.State.PauseObjectTimer(layer, this.S(1), ("PauseObjectTimer" == this.Type))
                break
            case "RemoveObjectTimer":
                this.State.RemoveObjectTimer(layer, this.S(1))
                break
            case "ResetObjectTimer":
                this.State.ResetObjectTimer(layer, this.S(1))
                break
            case "DrawPathfinding::DrawPathfinding::DrawPathfinding":
                layer.GDGameLayer_().PathOverlay = this.State.Paths
                break
            case "PathfindingBehavior::MaxSpeed":
                this.State.Paths.SetSpeedLimit(layer, this.Adjusted(this.State.Paths.Limit(layer), 2))
                break
            case "CharacterMovement::ChooseAnimationDirection":
                var walking bool = this.State.TopDown.Moving(layer); _ = walking
                var navigating bool = this.State.Enabled(layer, this.P(2)) && this.State.Navigation.DistanceSquared(layer) > 9; _ = navigating
                this.State.EnableBehavior(layer, this.P(4), walking)
                this.State.EnableBehavior(layer, this.P(5), navigating)
                if !walking && !navigating && layer.GDGameLayer_().GdObject.SetAnimation(layer.GDGameLayer_().GdObject.GetAnimation("Idle")) {
                    layer.ResetAnimation()
                }
                break
            case "NavMeshPathfinding::MoveTo":
                if this.State.Enabled(layer, this.P(1)) {
                    this.State.Navigation.Destination(layer, int(int64(math.Floor(float64(this.N(2)) + 0.5))), int(int64(math.Floor(float64(this.N(3)) + 0.5))))
                }
                break
            case "PathfindingBehavior::SetDestination":
                this.State.Paths.Destination(layer, int(this.N(3)), int(this.N(4)))
                break
            case "MultitouchJoystick::MultitouchJoystick::ActivateJoystick":
                if !this.CreationBindings.IsEmpty() {
                    this.State.ActivateJoystick(layer, Java_CollectionValue[*GDExtensionObjectList](this.CreationBindings.Get(0)))
                }
                break
            case "RotateTowardAngle":
                var fromAngle float64 = float64(layer.GDGameLayer_().GdObject.Angle()); _ = fromAngle
                var angleDistance float64 = math.Remainder(float64(this.N(1) - fromAngle), float64(360)); _ = angleDistance
                var turnLimit float64 = func() float64 { if this.N(2) == 0.0 { return 180.0 }; return max(this.N(2), -(this.N(2))) * this.Util.TimeDelta() }(); _ = turnLimit
                layer.GDGameLayer_().GdObject.SetAngle(int16(int64(math.Floor(float64(fromAngle + max(-turnLimit, min(turnLimit, angleDistance))) + 0.5))), layer)
                break
            case "TiledUnitsBar::TiledUnitsBar::SetValue":
                layer.SetUnits(this.N(2))
                break
            case "TiledSpriteObject::XOffset":
                layer.GDGameLayer_().TextureOffsetX = this.Adjusted(layer.GDGameLayer_().TextureOffsetX, 1)
                break
            case "TiledSpriteObject::YOffset":
                layer.GDGameLayer_().TextureOffsetY = this.Adjusted(layer.GDGameLayer_().TextureOffsetY, 1)
                break
            case "SeparateFromObjects":
                var barriers *ArrayList = NewArrayList(); _ = barriers
                JavaDesktopDynamic[IGDInstructionOperands](this).Collect(this.P(1), barriers)
                for barrier := range Java_DesktopRange[IGDGameLayer](barriers) { _ = barrier;
                    if barrier != layer && !barrier.IsDestroyed() {
                        if this.State.Navigation.ContainsObstacle(barrier) {
                            this.State.TopDown.UseNavigationCollision(layer)
                        } else {
                            this.State.TopDown.Separate(layer, barrier)
                        }
                    }
                }
                break
            case "AddForceTowardPosition":
                var aimX float64 = this.N(1) - float64(layer.GDGameLayer_().GdObject.CenterX()); _ = aimX
                var aimY float64 = this.N(2) - float64(layer.GDGameLayer_().GdObject.CenterY()); _ = aimY
                if aimX != 0.0 || aimY != 0.0 {
                    var targetHeading float64 = (float64(math.Atan2(float64(aimY), float64(aimX))) * 180 / math.Pi); _ = targetHeading
                    if ("1" == this.P(4)) {
                        this.State.EventForces.Add(layer, targetHeading, this.N(3))
                    } else {
                        this.State.EventForces.Impulse(layer, targetHeading, this.N(3), int64(this.Util.GlobalsGameTickTimeDelayHelper.TimeDelta))
                    }
                }
                break
            case "TourneVersPos", "RotateTowardPosition":
                var dx float64 = this.N(1) - float64(layer.GDGameLayer_().GdObject.X()) - float64(layer.GDGameLayer_().GdObject.GDObject_().Width) * 0.5; _ = dx
                var dy float64 = this.N(2) - float64(layer.GDGameLayer_().GdObject.Y()) - float64(layer.GDGameLayer_().GdObject.GDObject_().Height) * 0.5; _ = dy
                if dx != 0.0 || dy != 0.0 {
                    var destination float64 = (float64(math.Atan2(float64(dy), float64(dx))) * 180 / math.Pi); _ = destination
                    var speed float64 = max(this.N(3), -(this.N(3))); _ = speed
                    var limit float64 = func() float64 { if speed == 0.0 { return 180.0 }; return speed * this.Util.TimeDelta() }(); _ = limit
                    var rotation float64 = math.Remainder(float64(destination - float64(layer.GDGameLayer_().GdObject.Angle())), float64(360)); _ = rotation
                    var angle float64 = float64(layer.GDGameLayer_().GdObject.Angle()) + max(-limit, min(limit, rotation)); _ = angle
                    layer.GDGameLayer_().GdObject.SetAngle(int16(int64(math.Floor(float64(angle) + 0.5))), layer)
                }
                break
            case "SpriteToggleSwitch::SpriteToggleSwitch::SetChecked":
                var setting string = func() string { if len(this.Parameters) > 2 && !(len(this.P(2)) == 0) { return this.P(2) }; return this.P(1) }(); _ = setting
                this.State.SetSwitch(layer, strings.EqualFold("yes", setting) || strings.EqualFold(setting, "true"))
                break
            case "DraggablePhysics::DraggablePhysics::SetMouseButton":
                this.State.Physics().DragButton(layer, this.S(3))
                break
            case "DraggablePhysics::DraggablePhysics::ReleaseDrag":
                this.State.Physics().Release(layer)
                break
            case "DraggablePhysics::DraggablePhysics::SetMaxForce", "DraggablePhysics::DraggablePhysics::SetFrequency", "DraggablePhysics::DraggablePhysics::SetDamping":
                this.State.Physics().DragSetting(layer, this.Type[strings.LastIndex(this.Type, string("::")) + 2:], this.N(3))
                break
            case "FaceForward::FaceForward::SetRotationSpeed":
                this.Variables.Set(layer.GDGameLayer_().GdObject, "__behavior." + this.P(1) + ".RotationSpeed", this.N(2))
                break
            case "PanelSpriteSlider::PanelSpriteSlider::SetValue":
                this.State.PanelControls.Set(layer, this.N(2))
                break
            case "PanelSpriteSlider::PanelSpriteSlider::Activate":
                this.State.EnableBehavior(layer, "PanelSpriteSlider", ("yes" == this.P(1)) || ("oui" == this.P(1)) || strings.EqualFold(this.P(1), "true"))
                break
            case "Checkbox::Checkbox::SetChecked":
                layer.Control().SetChecked(this.CopySetting(2))
                break
            case "DraggableSliderControl::DraggableSliderControl::SetValue":
                var inputValue float64 = min(this.N(2), this.State.SliderMaximum.GetOrDefault(layer, Double_MAX_VALUE)); _ = inputValue
                this.State.SliderValues.Put(layer, inputValue)
                if this.State.HasViewControl(layer) {
                    layer.Control().SetValue(inputValue)
                }
                break
            case "DraggableSliderControl::DraggableSliderControl::SetValueMax":
                {
                    var maximum float64 = this.N(2); _ = maximum
                    this.State.SliderMaximum.Put(layer, maximum)
                    this.State.SliderValues.Put(layer, min(maximum, this.State.SliderValues.GetOrDefault(layer, 0.0)))
                    if this.State.HasViewControl(layer) {
                        layer.Control().SetMaximum(maximum)
                    }
                    break
                }
            fallthrough
            case "BitmapText::SetTint":
                layer.GDGameLayer_().BitmapText.SetTint(GDInstruction_TintColor(this.S(1)))
                break
            case "BitmapText::BitmapTextObject::SetText":
                layer.GDGameLayer_().BitmapText.SetText(JavaDesktopString((func() string { if ("+" == this.P(1)) { return layer.GDGameLayer_().BitmapText.Text() }; return "" }())) + this.S(2))
                break
            case "BehaviorRemapper::RemapForPlatformer::SetCustom":
                this.State.Platforms.MapControls(layer, this.P(2), this.P(3), this.P(4), this.P(5), this.P(6))
                break
            case "Recolorizer::SpriteRecolorizer::Recolorize", "Recolorizer::PanelSpriteRecolorizer::Recolorize", "Recolorizer::TiledSpriteRecolorizer::Recolorize":
                this.Recolor(layer)
                break
            case "Recolorizer::SpriteRecolorizer::ResetColor", "Recolorizer::PanelSpriteRecolorizer::ResetColor", "Recolorizer::TiledSpriteRecolorizer::ResetColor":
                layer.GDGameLayer_().Recolorizer = (*GDRecolorizer_EMPTY_Access())
                break
            case "ChangeColor":
                var tint int = func() int { if strings.Contains(this.P(1), "RandomColor::") { return (0xff000000 | this.Util.Random(0xffffff).(int)) }; return GDInstruction_TintColor(this.S(1)) }(); _ = tint
                layer.GDGameLayer_().GdObject.GDObject_().BasicColor = this.Util.CreateTint(tint)
                layer.SetBasicColor(layer.GDGameLayer_().GdObject.GDObject_().BasicColor)
                break
            case "ResizableCapability::ResizableBehavior::SetWidth", "ResizableCapability::ResizableBehavior::SetHeight":
                var changeWidth bool = strings.HasSuffix(this.Type, "::SetWidth"); _ = changeWidth
                var dimension int = max(0, int(int64(math.Floor(float64(this.Adjusted(float64(func() int { if changeWidth { return layer.GDGameLayer_().GdObject.GDObject_().Width }; return layer.GDGameLayer_().GdObject.GDObject_().Height }()), 2)) + 0.5)))); _ = dimension
                layer.GDGameLayer_().GdObject.UpdateSize(func() int { if changeWidth { return dimension }; return layer.GDGameLayer_().GdObject.GDObject_().Width }(), func() int { if changeWidth { return layer.GDGameLayer_().GdObject.GDObject_().Height }; return dimension }())
                layer.UpdateSize()
                break
            case "TiledSpriteObject::Width":
                layer.GDGameLayer_().GdObject.UpdateSize(max(0, int(int64(math.Floor(float64(this.Adjusted(float64(layer.GDGameLayer_().GdObject.GDObject_().Width), 1)) + 0.5)))), layer.GDGameLayer_().GdObject.GDObject_().Height)
                layer.UpdateSize()
                break
            case "OpacityCapability::OpacityBehavior::SetValue", "TiledSpriteObject::SetOpacity", "PanelSpriteButton::PanelSpriteButton::SetOpacity", "BitmapText::BitmapTextObject::SetOpacity", "Opacity":
                var operatorIndex int = func() int { if (this.Type == "OpacityCapability::OpacityBehavior::SetValue") { return 2 }; return 1 }(); _ = operatorIndex
                var value float64 = this.N(operatorIndex + 1); _ = value
                var opacity float64; _ = opacity
                switch this.P(operatorIndex) {
                    case "+":
                        opacity = float64(layer.GDGameLayer_().GdObject.GDObject_().Opacity) + value
                        break
                    case "-":
                        opacity = float64(layer.GDGameLayer_().GdObject.GDObject_().Opacity) - value
                        break
                    case "*":
                        opacity = float64(layer.GDGameLayer_().GdObject.GDObject_().Opacity) * value
                        break
                    case "/":
                        opacity = func() float64 { if value == 0.0 { return float64(layer.GDGameLayer_().GdObject.GDObject_().Opacity) }; return float64(layer.GDGameLayer_().GdObject.GDObject_().Opacity) / value }()
                        break
                    default:
                        opacity = value
                }
                layer.GDGameLayer_().GdObject.GDObject_().Opacity = float32(max(0.0, min(255.0, opacity)))
                layer.UpdateGDObject(int64(this.Util.GlobalsGameTickTimeDelayHelper.TimeDelta))
                break
            case "ScalableCapability::ScalableBehavior::SetValue":
                var scale float32 = float32(this.Adjusted(float64(layer.GDGameLayer_().GdObject.GDObject_().ScaleX), 2)); _ = scale
                layer.GDGameLayer_().GdObject.GDObject_().ScaleX = scale
                layer.GDGameLayer_().GdObject.GDObject_().ScaleY = scale
                layer.SetScalable()
                layer.UpdateGDObject(int64(this.Util.GlobalsGameTickTimeDelayHelper.TimeDelta))
                break
            case "Rotate":
                this.State.EventForces.Rotate(layer, this.N(1) * this.Util.TimeDelta())
                break
            case "ChangeDirection", "SetAngle":
                var delta float64 = this.N(2); _ = delta
                var previous int16 = layer.GDGameLayer_().GdObject.Angle(); _ = previous
                layer.GDGameLayer_().GdObject.SetAngle(int16((func() float64 { if ("+" == this.P(1)) { return float64(previous) + delta }; return func() float64 { if ("-" == this.P(1)) { return float64(previous) - delta }; return delta }() }())), layer)
                break
            case "Arreter", "ClearForces":
                this.State.EventForces.Stop(layer)
                break
            case "SetStringObjectVariable":
                var prefix string = func() string { if ("+" == this.P(2)) && this.Variables.Has(layer.GDGameLayer_().GdObject, this.P(1)) { return JavaDesktopString(this.Variables.Get(layer.GDGameLayer_().GdObject, this.P(1))) }; return "" }(); _ = prefix
                this.Variables.Set(layer.GDGameLayer_().GdObject, this.P(1), prefix + this.S(3))
                break
            case "CancellableDraggable::CancellableDraggable::CancelLastDragging", "CancellableDraggable::CancellableDraggable::CancelLastDraggingS":
                if this.Selection.Size() == 1 || this.State.Dropped(layer) {
                    var milliseconds float64 = this.N(2) * float64((func() int { if strings.HasSuffix(this.Type, "DraggingS") { return 1000 }; return 1 }())); _ = milliseconds
                    this.State.CancelDrag(layer, int64(math.Floor(float64(milliseconds) + 0.5)), this.S(3))
                }
                break
            case "Sticker::Sticker::Unstick":
                this.State.Unstick(layer)
                break
            case "Sticker::Sticker::Stick":
                var bases *ArrayList = NewArrayList(); _ = bases
                JavaDesktopDynamic[IGDInstructionOperands](this).Collect(this.P(2), bases)
                if !bases.IsEmpty() {
                    var base IGDGameLayer = this.SourceLayer(bases); _ = base
                    if len(this.InstanceFilters) > 0 && bases.Size() > 1 {
                        for candidate := range Java_DesktopRange[IGDGameLayer](bases) { _ = candidate;
                            if GDInstruction_Intersects(layer, candidate) {
                                base = candidate
                                break
                            }
                        }
                    }
                    this.State.Stick(layer, base)
                }
                break
            case "SetObjectVariableAsBoolean", "SetBooleanObjectVariable":
                if strings.EqualFold("Toggle", this.P(2)) {
                    this.Toggle(layer.GDGameLayer_().GdObject, this.P(1))
                } else {
                    this.Variables.Set(layer.GDGameLayer_().GdObject, this.P(1), strings.EqualFold(this.P(2), "true") || ("yes" == this.P(2)))
                }
                break
            case "ToggleObjectVariableAsBoolean":
                this.Toggle(layer.GDGameLayer_().GdObject, this.P(1))
                break
            case "PushStringToObjectVariable":
                this.Variables.PushString(layer.GDGameLayer_().GdObject, this.P(1), this.S(2))
                break
            case "ObjectVariableRemoveAt":
                this.Variables.Resize(layer.GDGameLayer_().GdObject, this.P(1), int(this.N(2)), 0.0, false)
                break
            case "PushNumberToObjectVariable":
                this.Variables.Resize(layer.GDGameLayer_().GdObject, this.P(1), 0, this.N(2), true)
                break
            default:
                var effect string = this.S(1); _ = effect
                if !layer.GDGameLayer_().GdObject.HasEffect(effect) {
                    return
                }
                var effects *JavaTypedMap[string, string] = this.State.Effects(layer); _ = effects
                if (this.Type == "EnableEffect") {
                    effects.Put(effect, JavaDesktopString(("yes" == this.P(2)) || ("oui" == this.P(2))))
                } else {
                    effects.Put(effect + "/" + this.S(2), func() string { if (this.Type == "SetEffectDoubleParameter") { return JavaDesktopString(this.N(3)) }; return this.S(3) }())
                }
                this.ApplyEffectColor(layer, effect, effects)
        }
}


func GDInstruction_TintColor(color string) int {
GDInstruction_EnsureInitialized()

        if len(color) == 7 && strings.HasPrefix(color, "#") {
            return 0xff000000 | Java_ParseIntRadix(color[1:], 16)
        }
        var first int = strings.Index(color, string(';')); _ = first
        var last int = strings.LastIndex(color, string(';')); _ = last
        if first < 1 || last <= first {
            panic(errors.New(JavaDesktopString(color)))
        }
        return BasicColorUtil_GetInstance().GetARGB(255, Java_ParseInt(strings.TrimSpace(color[0:first])), Java_ParseInt(strings.TrimSpace(color[first + 1:last])), Java_ParseInt(strings.TrimSpace(color[last + 1:])))
}


func (this *GDInstruction) ApplyEffectColor(layer IGDGameLayer, effect string, effects *JavaTypedMap[string, string]) {
layer = JavaDesktopDynamic(layer)

        var color string = Java_CollectionValue[string](effects.GetOrDefault(effect + "/color", "")); _ = color
        if ("false" == effects.Get(effect)) {
            if (effect == effects.Get("/activeColor")) && this.State.OriginalColors.ContainsKey(layer) {
                layer.GDGameLayer_().GdObject.GDObject_().BasicColor = this.State.OriginalColors.Remove(layer)
                layer.SetBasicColor(layer.GDGameLayer_().GdObject.GDObject_().BasicColor)
                effects.Hashtable.Remove("/activeColor")
            }
            return
        }
        if (len(color) == 0) {
            return
        }
        var argb int; _ = argb
        if tryControl1 := func() (tryControl1 int) {
            defer func() {
                if recovered := recover(); recovered != nil {
                    invalidColor := Java_ToError(recovered)
                    _ = invalidColor
            tryControl1 = 1; return
                }
            }()
            argb = GDInstruction_TintColor(color)
            return
        }(); tryControl1 == 1 {
            return
        }
        if !this.State.OriginalColors.ContainsKey(layer) {
            this.State.OriginalColors.Put(layer, layer.GDGameLayer_().GdObject.GDObject_().BasicColor)
        }
        effects.Put("/activeColor", effect)
        layer.GDGameLayer_().GdObject.GDObject_().BasicColor = SmallBasicColorCacheFactory_GetInstance().GetAndOrCreate(argb)
        layer.SetBasicColor(layer.GDGameLayer_().GdObject.GDObject_().BasicColor)
}


func GDInstruction_Clamp(offset int, min_ int, max_ int, size int) int {
GDInstruction_EnsureInitialized()

        if max_ - min_ < size {
            return min_ + (max_ - min_ - size) / 2
        }
        return max(min_, min(offset, max_ - size))
}


func (this *GDInstruction) ExpressionProperty(anyType IGDObject, name string) float64 {
anyType = JavaDesktopDynamic(anyType)

        if ("ClampCamera" == this.Type) || ("SetCameraCenterX" == this.Type) || ("SetCameraCenterY" == this.Type) {
            if ("X" == name) {
                return float64(anyType.X() + this.State.CameraLeft(anyType.GDObject_().GdLayerName) - this.State.ProjectedOrigin(anyType.GDObject_().GdLayerName, true))
            }
            if ("Y" == name) {
                return float64(anyType.Y() + this.State.CameraTop(anyType.GDObject_().GdLayerName) - this.State.ProjectedOrigin(anyType.GDObject_().GdLayerName, false))
            }
        }
        return this.GDInstructionOperands.ExpressionProperty(anyType, name)
}


func (this *GDInstruction) PickedViewLayer() IGDGameLayer {
        for layer := range Java_DesktopRange[IGDGameLayer](this.Context) { _ = layer;
            if layer != nil && this.Selection.Contains(layer) {
                return layer
            }
        }
        return Java_CollectionValue[IGDGameLayer](this.Selection.Get(0))
}


// throws Exception
func (this *GDInstruction) ClampCamera() {
        var name string = this.S(5); _ = name
        var width int = this.Util.SceneWindowWidth(); _ = width
        var height int = this.Util.SceneWindowHeight(); _ = height
        var zoom float64 = this.State.CameraZoom(name); _ = zoom
        var visibleWidth int = max(1, int(int64(math.Floor(float64(float64(width) / zoom) + 0.5)))); _ = visibleWidth
        var visibleHeight int = max(1, int(int64(math.Floor(float64(float64(height) / zoom) + 0.5)))); _ = visibleHeight
        var dx int = (width - visibleWidth) / 2; _ = dx
        var dy int = (height - visibleHeight) / 2; _ = dy
        var left int = int(this.N(1)) - dx; _ = left
        var top int = int(this.N(2)) - dy; _ = top
        var right int = int(this.N(3)) - dx; _ = right
        var bottom int = int(this.N(4)) - dy; _ = bottom
        this.State.LimitFollow(name, left, top, right, bottom, visibleWidth, visibleHeight)
        this.SetCameraOrigin(name, GDInstruction_Clamp(this.State.CameraLeft(name), left, right, visibleWidth), GDInstruction_Clamp(this.State.CameraTop(name), top, bottom, visibleHeight))
}


// throws Exception
func (this *GDInstruction) MoveCamera(horizontal bool) bool {
        var name string = this.S(3); _ = name
        var left int = this.State.CameraLeft(name); _ = left
        var top int = this.State.CameraTop(name); _ = top
        var halfSize int = (func() int { if horizontal { return this.Util.SceneWindowWidth() }; return this.Util.SceneWindowHeight() }()) / 2; _ = halfSize
        var center int = (func() int { if horizontal { return left }; return top }()) + halfSize; _ = center
        var operand float64 = this.N(2); _ = operand
        var next int; _ = next
        switch this.P(1) {
            case "+":
                next = int((float64(center) + operand))
                break
            case "-":
                next = int((float64(center) - operand))
                break
            case "*":
                next = int((float64(center) * operand))
                break
            case "/":
                if operand == 0.0 {
                    return false
                }
                next = int((float64(center) / operand))
                break
            case "=", "":
                next = int(operand)
                break
            default:
                panic(errors.New(JavaDesktopString("Camera operator " + this.P(1))))
        }
        if this.RoomView {
            this.State.CenterWorldView(name, func() int { if horizontal { return next - halfSize }; return left }(), func() int { if horizontal { return top }; return next - halfSize }())
        } else {
            this.SetCameraOrigin(name, func() int { if horizontal { return next - halfSize }; return left }(), func() int { if horizontal { return top }; return next - halfSize }())
        }
        return true
}


// throws Exception
func (this *GDInstruction) SetCameraOrigin(name string, nextX int, nextY int) {
        if this.State.HasPhysics() || this.State.Platforms.HasBodies() {
            this.State.CenterWorldView(name, nextX, nextY)
            return
        }
        var deltaX int = this.State.CameraLeft(name) - nextX; _ = deltaX
        var deltaY int = this.State.CameraTop(name) - nextY; _ = deltaY
        if deltaX == 0 && deltaY == 0 {
            return
        }
        var manager IAllBinaryGameLayerManager = this.State.LayerManager; _ = manager
        if manager != nil {
            for i := int(0); i < manager.GetSize(); i++ {
                if func() bool { _, ok := any(manager.GetLayerAt(i)).(IGDGameLayer); return ok }() {
                    var layer IGDGameLayer = func() IGDGameLayer { value := any(manager.GetLayerAt(i)); if value == nil { var zero IGDGameLayer; return zero }; return value.(IGDGameLayer) }(); _ = layer
                    if (name == layer.GDGameLayer_().GdObject.GDObject_().GdLayerName) {
                        layer.SetPosition(layer.GetXP() + deltaX, layer.GetYP() + deltaY, layer.GetZP())
                        layer.UpdateGDObject(int64(this.Util.GlobalsGameTickTimeDelayHelper.TimeDelta))
                    }
                }
            }
        }
        this.State.CameraX.Put(name, nextX)
        this.State.CameraY.Put(name, nextY)
}


func GDInstruction_Hit(x float64, y float64, dx float64, dy float64, left float64, top float64, right float64, bottom float64, far bool) float64 {
GDInstruction_EnsureInitialized()

        var enter float64 = 0.0; _ = enter
        var exit float64 = 1.0; _ = exit
        if dx == 0.0 {
            if x < left || x > right {
                return float64(Double_NaN)
            }
        } else {
            enter = max(enter, ((func() float64 { if dx > 0.0 { return left }; return right }()) - x) / dx)
            exit = min(exit, ((func() float64 { if dx > 0.0 { return right }; return left }()) - x) / dx)
        }
        if dy == 0.0 {
            if y < top || y > bottom {
                return float64(Double_NaN)
            }
        } else {
            enter = max(enter, ((func() float64 { if dy > 0.0 { return top }; return bottom }()) - y) / dy)
            exit = min(exit, ((func() float64 { if dy > 0.0 { return bottom }; return top }()) - y) / dy)
        }
        return func() float64 { if enter > exit { return Double_NaN }; return func() float64 { if far { return exit }; return enter }() }()
}


func GDInstruction_BoxHit(state *GDInstructionState, distance float64, left float64, top float64, right float64, bottom float64, z float64, depth float64) float64 {
GDInstruction_EnsureInitialized()

        var dx float64 = state.RayDX * distance; _ = dx
        var dy float64 = state.RayDY * distance; _ = dy
        var entry float64 = GDInstruction_Hit(state.RayX, state.RayY, dx, dy, left, top, right, bottom, false); _ = entry
        var exit float64 = GDInstruction_Hit(state.RayX, state.RayY, dx, dy, left, top, right, bottom, true); _ = exit
        var dz float64 = state.RayDZ * distance; _ = dz
        if dz == 0.0 {
            if state.RayZ < z || state.RayZ > z + depth {
                return float64(Double_NaN)
            }
        } else {
            entry = max(entry, ((func() float64 { if dz > 0.0 { return z }; return z + depth }()) - state.RayZ) / dz)
            exit = min(exit, ((func() float64 { if dz > 0.0 { return z + depth }; return z }()) - state.RayZ) / dz)
        }
        return func() float64 { if entry <= exit { return entry * distance }; return Double_NaN }()
}


// throws Exception
func (this *GDInstruction) CastViewRay(picked []IGDGameLayer) bool {
        if !this.State.HasViewRay {
            panic(errors.New(JavaDesktopString("Camera view ray unavailable")))
        }
        var range_ float64 = this.N(2); _ = range_
        if !(range_ > 0.0) {
            return false
        }
        JavaDesktopDynamic[IGDInstructionOperands](this).Collect(this.P(1), this.Selection)
        var best int = -1; _ = best
        var nearest float64 = float64(Double_POSITIVE_INFINITY); _ = nearest
        for index := int(0); index < this.Selection.Size(); index++ {
            var layer IGDGameLayer = func() IGDGameLayer { value := any(this.Selection.Get(index)); if value == nil { var zero IGDGameLayer; return zero }; return value.(IGDGameLayer) }(); _ = layer
            if layer.IsDestroyed() {
                continue
            }
            var anyType IGDObject = layer.GDGameLayer_().GdObject; _ = anyType
            if !this.Variables.Has(anyType, "ProjectionDepth") {
                continue
            }
            var z float64 = Java_NumberDoubleValue((func() any { value := any(this.Variables.Get(anyType, "ProjectionZ")); if value == nil { var zero any; return zero }; return value.(any) }())); _ = z
            var depth float64 = Java_NumberDoubleValue((func() any { value := any(this.Variables.Get(anyType, "ProjectionDepth")); if value == nil { var zero any; return zero }; return value.(any) }())); _ = depth
            var hit float64 = GDInstruction_BoxHit(this.State, range_, float64(anyType.X()), float64(anyType.Y()), float64(anyType.X2()), float64(anyType.Y2()), z, depth); _ = hit
            if hit < nearest {
                nearest = hit
                best = index
            }
        }
        if best < 0 {
            return false
        }
        this.State.IntersectionX = this.State.RayX + nearest * this.State.RayDX
        this.State.IntersectionY = this.State.RayY + nearest * this.State.RayDY
        this.Pick(picked, Java_CollectionValue[IGDGameLayer](this.Selection.Get(best)))
        return true
}


func (this *GDInstruction) WithRayMask(name string, animation int, polygons [][]float64) *GDInstruction {
        var masks []*RayMask = make([]*RayMask, len(this.RayMasks) + 1); _ = masks
        copy(masks[0:0 + len(this.RayMasks)], this.RayMasks[0:0 + len(this.RayMasks)])
        masks[len(this.RayMasks)] = NewRayMask(name, animation, polygons)
        this.RayMasks = masks
        return this
}


func GDInstruction_HitPolygon(points []float64, x float64, y float64, dx float64, dy float64, far bool) float64 {
GDInstruction_EnsureInitialized()

        var best float64 = float64(Double_NaN); _ = best
        for i := int(0); i < len(points); i += 2 {
            var next int = (i + 2) % len(points); _ = next
            var edgeX float64 = points[next] - points[i]; _ = edgeX
            var edgeY float64 = points[next + 1] - points[i + 1]; _ = edgeY
            var cross float64 = dx * edgeY - dy * edgeX; _ = cross
            if max(cross, -(cross)) < 1e-10 {
                continue
            }
            var px float64 = points[i] - x; _ = px
            var py float64 = points[i + 1] - y; _ = py
            var t float64 = (px * edgeY - py * edgeX) / cross; _ = t
            var u float64 = (px * dy - py * dx) / cross; _ = u
            if u < 0.0 || u > 1.0 || t < 0.0 || t > 1.0 {
                continue
            }
            if math.IsNaN(float64(best)) || (func() bool { if far { return t > best }; return t < best }()) {
                best = t
            }
        }
        return best
}


func (this *GDInstruction) SpriteHit(anyType IGDObject, x float64, y float64, dx float64, dy float64, far bool) float64 {
anyType = JavaDesktopDynamic(anyType)

        for mask := range Java_DesktopRange[*RayMask](this.RayMasks) { _ = mask;
            if !(mask.Name == anyType.GDObject_().Name) || mask.Animation != anyType.GDObject_().Animation {
                continue
            }
            if anyType.GDObject_().ScaleX == 0.0 || anyType.GDObject_().ScaleY == 0.0 {
                return float64(Double_NaN)
            }
            var originX float64 = float64(func() int { if anyType.GDObject_().ScaleX < 0.0 { return anyType.X2() }; return anyType.X() }()); _ = originX
            var originY float64 = float64(func() int { if anyType.GDObject_().ScaleY < 0.0 { return anyType.Y2() }; return anyType.Y() }()); _ = originY
            var best float64 = float64(Double_NaN); _ = best
            for polygon := range Java_DesktopRange[[]float64](mask.Polygons) { _ = polygon;
                var t float64 = GDInstruction_HitPolygon(polygon, (x - originX) / float64(anyType.GDObject_().ScaleX), (y - originY) / float64(anyType.GDObject_().ScaleY), dx / float64(anyType.GDObject_().ScaleX), dy / float64(anyType.GDObject_().ScaleY), far); _ = t
                if math.IsNaN(float64(best)) || (func() bool { if far { return t > best }; return t < best }()) {
                    best = t
                }
            }
            return best
        }
        return GDInstruction_Hit(x, y, dx, dy, float64(anyType.X()), float64(anyType.Y()), float64(anyType.X2()), float64(anyType.Y2()), far)
}


// throws Exception
func (this *GDInstruction) Raycast(picked []IGDGameLayer) bool {
        var x float64 = this.N(1); _ = x
        var y float64 = this.N(2); _ = y
        var polar bool = (this.Type == "Raycast"); _ = polar
        var first float64 = this.N(3); _ = first
        var second float64 = this.N(4); _ = second
        var dx float64 = func() float64 { if polar { return math.Cos(float64((float64(first) * math.Pi / 180))) * second }; return first - x }(); _ = dx
        var dy float64 = func() float64 { if polar { return math.Sin(float64((float64(first) * math.Pi / 180))) * second }; return second - y }(); _ = dy
        var far bool = this.Inverted; _ = far
        var best float64 = float64(func() int { if far { return -1 }; return 2 }()); _ = best
        var found int = -1; _ = found
        for i := int(0); i < this.Selection.Size(); i++ {
            var anyType IGDObject = Java_CollectionValue[IGDGameLayer](this.Selection.Get(i)).GDGameLayer_().GdObject; _ = anyType
            var radians float64 = (float64(func() int { if polar { return int(anyType.Angle()) }; return 0 }()) * math.Pi / 180); _ = radians
            var cos float64 = math.Cos(float64(radians)); _ = cos
            var sin float64 = math.Sin(float64(radians)); _ = sin
            var ox float64 = x + this.OriginX * float64(max(anyType.GDObject_().ScaleX, -(anyType.GDObject_().ScaleX))) - float64(anyType.CenterX()); _ = ox
            var oy float64 = y + this.OriginY * float64(max(anyType.GDObject_().ScaleY, -(anyType.GDObject_().ScaleY))) - float64(anyType.CenterY()); _ = oy
            var fraction float64 = this.SpriteHit(anyType, float64(anyType.CenterX()) + ox * cos + oy * sin, float64(anyType.CenterY()) + oy * cos - ox * sin, dx * cos + dy * sin, dy * cos - dx * sin, far); _ = fraction
            if func() bool { if far { return fraction >= best }; return fraction <= best }() {
                best = fraction
                found = i
            }
        }
        if found < 0 {
            return false
        }
        this.Variables.Set(this.Scene, this.P(5), x + best * dx)
        this.Variables.Set(this.Scene, this.P(6), y + best * dy)
        if this.ResultNode >= 0 {
            var hits *GDInstanceSelection = this.State.Picks(this.ResultNode); _ = hits
            for target := range Java_DesktopRange[IGDGameLayer](this.Selection) { _ = target;
                hits.Consider(target)
            }
            hits.Include(Java_CollectionValue[IGDGameLayer](this.Selection.Get(found)))
        }
        this.Pick(picked, Java_CollectionValue[IGDGameLayer](this.Selection.Get(found)))
        return true
}

// Java anonymous class body: new Runnable() { ... }
type GDInstruction_Anonymous1 struct {
    Outer *GDInstruction
}

func NewGDInstruction_Anonymous1(outer *GDInstruction) *GDInstruction_Anonymous1 {
javaObject := new(GDInstruction_Anonymous1)
 return JavaInit_NewGDInstruction_Anonymous1(javaObject, javaObject, outer) }
func JavaInit_NewGDInstruction_Anonymous1(this *GDInstruction_Anonymous1, javaSelf any, outer *GDInstruction) *GDInstruction_Anonymous1 {
GDInstruction_EnsureInitialized()

    
    this.Outer = outer
    return this
}

                    func (jself *GDInstruction_Anonymous1) Run() {
                        this := jself.Outer
                        _ = this
                            if tryControl1 := func() (tryControl1 int) {
                                defer func() {
                                    if recovered := recover(); recovered != nil {
                                        error_ := Java_ToError(recovered)
                                        _ = error_
                                panic(errors.New(JavaDesktopString(error_)))
                                    }
                                }()
                                this.Execute()
                                return
                            }(); tryControl1 == 1 {
                                return
                            }
                    }

type RayMask struct {
    Name string
    Animation int
    Polygons [][]float64
}


func (this *RayMask) initFields() {
        
        
        
}
    

    func NewRayMask(name string, animation int, polygons [][]float64) *RayMask {
javaObject := new(RayMask)
 return JavaInit_NewRayMask(javaObject, javaObject, name, animation, polygons) }
func JavaInit_NewRayMask(this *RayMask, javaSelf any, name string, animation int, polygons [][]float64) *RayMask {
        
        this.initFields()
            this.Name = name
            this.Animation = animation
            this.Polygons = polygons
        return this
    }


var GDInstruction_classInit JavaClassInit
func GDInstruction_EnsureInitialized() {
GDInstruction_classInit.Ensure(func() {
GDInstruction_NO_PICK = make([]IGDGameLayer, 0)
GDInstruction_NO_ORBIT = NewOrbit()
GDInstruction_NO_RECOLOR_IMAGES = func() [][]*GDWorldImage { array := make([][]*GDWorldImage, 0); for index := range array { array[index] = make([]*GDWorldImage, 0) }; return array }()
GDInstruction_NO_RECOLOR_NAMES = func() [][]string { array := make([][]string, 0); for index := range array { array[index] = make([]string, 0) }; return array }()
GDInstruction_NO_SAVE_BINDINGS = NewDefinition()
GDInstruction_NO_TESTER_CONTROLS = func() [][]string { array := make([][]string, 0); for index := range array { array[index] = make([]string, 0) }; return array }()
GDInstruction_NO_DEFAULTS = make([]string, 0)
GDInstruction_NO_HEALTH_DEFAULTS = func() [][]string { array := make([][]string, 0); for index := range array { array[index] = make([]string, 0) }; return array }()
GDInstruction_NO_CONTACT = make([]float64, 0)
GDInstruction_NO_MASKS = make([]*RayMask, 0)
})
}
func GDInstruction_NO_PICK_Access() *[]IGDGameLayer { GDInstruction_EnsureInitialized(); return &GDInstruction_NO_PICK }
func GDInstruction_NO_ORBIT_Access() **Orbit { GDInstruction_EnsureInitialized(); return &GDInstruction_NO_ORBIT }
func GDInstruction_NO_RECOLOR_IMAGES_Access() *[][]*GDWorldImage { GDInstruction_EnsureInitialized(); return &GDInstruction_NO_RECOLOR_IMAGES }
func GDInstruction_NO_RECOLOR_NAMES_Access() *[][]string { GDInstruction_EnsureInitialized(); return &GDInstruction_NO_RECOLOR_NAMES }
func GDInstruction_NO_SAVE_BINDINGS_Access() **Definition { GDInstruction_EnsureInitialized(); return &GDInstruction_NO_SAVE_BINDINGS }
func GDInstruction_NO_TESTER_CONTROLS_Access() *[][]string { GDInstruction_EnsureInitialized(); return &GDInstruction_NO_TESTER_CONTROLS }
func GDInstruction_NO_DEFAULTS_Access() *[]string { GDInstruction_EnsureInitialized(); return &GDInstruction_NO_DEFAULTS }
func GDInstruction_NO_HEALTH_DEFAULTS_Access() *[][]string { GDInstruction_EnsureInitialized(); return &GDInstruction_NO_HEALTH_DEFAULTS }
func GDInstruction_NO_CONTACT_Access() *[]float64 { GDInstruction_EnsureInitialized(); return &GDInstruction_NO_CONTACT }
func GDInstruction_NO_MASKS_Access() *[]*RayMask { GDInstruction_EnsureInitialized(); return &GDInstruction_NO_MASKS }
