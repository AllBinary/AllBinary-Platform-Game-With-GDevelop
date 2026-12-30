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

// Mutable state shared by the instruction nodes of one scene. 
type GDInstructionState struct {
    Dialogue *GDDialogueTree
    LayerManager IAllBinaryGameLayerManager
    Variables *GDInstructionVariables
    Quests *GDQuestUI
    LayerTimeScale *JavaTypedMap[string, float64]
    CameraZooms *JavaTypedMap[string, float64]
    DungeonLayers IHashSet
    CameraAngles *JavaTypedMap[string, float64]
    CameraX *JavaTypedMap[string, int]
    CameraY *JavaTypedMap[string, int]
    OriginalColors *JavaTypedMap[IGDGameLayer, *BasicColor]
    EffectsField *JavaTypedMap[IGDGameLayer, *JavaTypedMap[string, string]]
    Storage *JavaTypedMap[string, *JSONObject]
    Down IHashSet
    Pressed IHashSet
    Released IHashSet
    ReleasedControllers IHashSet
    VoiceRecognition *GDVoiceRecognition
    ControllerPresses *JavaTypedMap[int, IHashSet]
    ControllerReleases *JavaTypedMap[int, IHashSet]
    HeldButtons *JavaTypedMap[int, IHashSet]
    ControllerDown *JavaTypedMap[int, IHashSet]
    SceneStarted bool
    Fades *ArrayList
    Responses *ConcurrentLinkedQueue[*Response]
    HeldEvents IHashSet
    Opened bool
    Resumed bool
    TouchStarted bool
    Attracted *JavaTypedMap[IGDGameLayer, bool]
    Curves *GDCurvePath
    Swipe *Swipe
    ObjectSwipe *Swipe
    TouchStarts *ArrayList
    TouchEnds IHashSet
    LayerListMap *JavaTypedMap[string, IBasicArrayList]
    TouchPoints *JavaTypedMap[int, IGPoint]
    StructureStrings *JavaTypedMap[string, string]
    ClickedObject string
    PressedPoints *JavaTypedMap[int, IGPoint]
    ClickStarts *ArrayList
    ClickEnds *ArrayList
    LayersVisible *JavaTypedMap[string, bool]
    DisabledBehaviors *JavaTypedMap[IGDGameLayer, IHashSet]
    BombCandidates *ArrayList
    Stacks *JavaTypedMap[IGDGameLayer, *ArrayList]
    FlipNames *JavaTypedMap[IGDGameLayer, []string]
    SpritePoints *JavaTypedMap[string, []int]
    Reflections *JavaTypedMap[IGDGameLayer, *JavaTypedMap[string, IGDGameLayer]]
    PressedButton int
    PressNumberField int64
    RandomIndexField int
    SelectorStart int64
    Switches *JavaTypedMap[IGDGameLayer, bool]
    PreviousSwitches *JavaTypedMap[IGDGameLayer, bool]
    SelectedTool string
    Shadows *JavaTypedMap[IGDGameLayer, *GDShadowClones]
    PanelControls *GDPanelControls
    EventForces *GDEventForces
    JoystickPads *JavaTypedMap[IGDGameLayer, IGDGameLayer]
    StickAngles *JavaTypedMap[IGDGameLayer, float64]
    TouchSticks *JavaTypedMap[string, IBasicArrayList]
    IdlePoint IGPoint
    Dialogs *Values
    TitleClicks *JavaTypedMap[string, string]
    Orbits *JavaTypedMap[IGDGameLayer, *JavaTypedMap[string, *Orbit]]
    SceneFractions *JavaTypedMap[string, float64]
    EventNumbers *JavaTypedMap[string, float64]
    GroupCamera bool
    Drags *JavaTypedMap[int, *Drag]
    DroppedField IHashSet
    DragOrigins *JavaTypedMap[IGDGameLayer, *DragOrigin]
    DragReturns *JavaTypedMap[IGDGameLayer, *DragOrigin]
    CancelledDrags IHashSet
    Spawners *JavaTypedMap[IGDGameLayer, *GDObjectSpawner]
    LinkMotion *JavaTypedMap[IGDGameLayer, *GDLinkedGrid_Motion]
    SliderValues *JavaTypedMap[IGDGameLayer, float64]
    SliderMaximum *JavaTypedMap[IGDGameLayer, float64]
    ViewControls *ArrayList
    ControlPointers *JavaTypedMap[int, IGDGameLayer]
    SampledX int
    SampledY int
    SampledColor int
    Sampled bool
    StrokeLayers *ArrayList
    StrokeBackground int
    DisplayImageUnavailable bool
    Noise *GDNoise2D
    FieldPaths *JavaTypedMap[IGDGameLayer, *GDFieldPath]
    NoiseFrequencies *JavaTypedMap[string, float64]
    NoiseOctaves *JavaTypedMap[string, int]
    NoisePersistence *JavaTypedMap[string, float64]
    NoiseLacunarity *JavaTypedMap[string, float64]
    RayX float64
    RayY float64
    RayZ float64
    RayDX float64
    RayDY float64
    RayDZ float64
    IntersectionX float64
    IntersectionY float64
    HasViewRay bool
    CameraPitch float64
    CameraYaw float64
    RelativePointer *GDRelativePointer
    TimeScale float64
    DialogueDelta float64
    OrientationListening bool
    OrientationAvailable bool
    OrientationFromDevice bool
    Alpha float64
    Beta float64
    Gamma float64
    Saves *GDSceneSave
    Flock *GDFlock
    Vibration *GDDeviceVibration
    SceneMillis int64
    ObjectTimers *JavaTypedMap[IGDObject, *JavaTypedMap[string, *ObjectTimer]]
    Tweens *GDPositionTweens
    CursorSampleFrame int64
    LastCursorMotion int64
    CursorX int
    CursorY int
    MovedCursor bool
    Deferred *ArrayList
    TimerStarts *JavaTypedMap[string, int64]
    PausedTimers *JavaTypedMap[string, int64]
    SceneRemainder float64
    LayerRemainders *JavaTypedMap[string, float64]
    LayerDeltas *JavaTypedMap[string, int64]
    FrameTimes *ArrayDeque[int64]
    FramesPerSecond float64
    FrameIndexField int64
    Generation int
    Lights *GDLightMap
    TopDown *GDTopDownMotion
    RoomCamera *GDRoomCamera
    UnitSelection *GDRtsSelection
    SliderNumbers *JavaTypedMap[string, float64]
    Paths *GDPathMotion
    Navigation *GDPathMotion
    Flashes *JavaTypedMap[IGDGameLayer, *JavaTypedMap[string, *GDFlash]]
    Platforms *GDPlatformMotion
    Hedgehog *GDHedgehogMotion
    Worlds *ArrayList
    JointConnectors *JavaTypedMap[IGDGameLayer, *GDJointConnector]
    ExternalX int
    ExternalY int
    WorldImages *JavaTypedMap[string, []*GDWorldImage]
    FollowedViews *JavaTypedMap[string, []float64]
    FollowLimits *JavaTypedMap[string, []int]
    LastPressedCode int
    KeySeen bool
    PolledLetters int
    ControllerNames *JavaTypedMap[int, string]
    ControllerButtons *JavaTypedMap[int, *JavaTypedMap[string, string]]
    LastButtonIds *JavaTypedMap[int, int]
    StickPositions *JavaTypedMap[int, []float32]
    PollsSpace bool
    PollsControl bool
    ReleasedGroups *JavaTypedMap[string, IGDGameLayer]
    LinkedPresses *ArrayDeque[*LinkedPress]
    NearestByNode *JavaTypedMap[int, IGDGameLayer]
    InstanceRandom *Random
    InstancePicks *JavaTypedMap[int, *GDInstanceSelection]
    Oscillations *JavaTypedMap[IGDGameLayer, []float64]
    Attachments *JavaTypedMap[IGDGameLayer, *Attachment]
    DepthOffsets *JavaTypedMap[string, int]
    CreationDepths *JavaTypedMap[string, int]
    InitialDepthPending bool
    InitialDepthChecked bool
}

var GDInstructionState_RETURN_TWEEN string = "__CancellableDraggable"
var GDInstructionState_OrientationSource *OrientationSource = NewOrientationSource()
var GDInstructionState_NO_PHYSICS_POINTER int = Integer_MIN_VALUE

func (this *GDInstructionState) initFields() {
    this.Dialogue = NewGDDialogueTree()
    this.LayerManager = AllBinaryGameLayerManager_GetNullInstance()
    this.Variables = NewGDInstructionVariables()
    this.Quests = NewGDQuestUI()
    this.LayerTimeScale = NewJavaTypedMap[string, float64]()
    this.CameraZooms = NewJavaTypedMap[string, float64]()
    this.DungeonLayers = NewHashSet()
    this.CameraAngles = NewJavaTypedMap[string, float64]()
    this.CameraX = NewJavaTypedMap[string, int]()
    this.CameraY = NewJavaTypedMap[string, int]()
    this.OriginalColors = NewJavaTypedMap[IGDGameLayer, *BasicColor]()
    this.EffectsField = NewJavaTypedMap[IGDGameLayer, *JavaTypedMap[string, string]]()
    this.Storage = NewJavaTypedMap[string, *JSONObject]()
    this.Down = NewHashSet()
    this.Pressed = NewHashSet()
    this.Released = NewHashSet()
    this.ReleasedControllers = NewHashSet()
    this.VoiceRecognition = NewGDVoiceRecognition()
    this.ControllerPresses = NewJavaTypedMap[int, IHashSet]()
    this.ControllerReleases = NewJavaTypedMap[int, IHashSet]()
    this.HeldButtons = NewJavaTypedMap[int, IHashSet]()
    this.ControllerDown = NewJavaTypedMap[int, IHashSet]()
    
    this.Fades = NewArrayList()
    this.Responses = NewConcurrentLinkedQueue[*Response]()
    this.HeldEvents = NewHashSet()
    
    
    
    this.Attracted = NewJavaTypedMap[IGDGameLayer, bool]()
    this.Curves = NewGDCurvePath()
    this.Swipe = NewSwipe()
    this.ObjectSwipe = NewSwipe()
    this.TouchStarts = NewArrayList()
    this.TouchEnds = NewHashSet()
    this.LayerListMap = NewJavaTypedMap[string, IBasicArrayList]()
    this.TouchPoints = NewJavaTypedMap[int, IGPoint]()
    this.StructureStrings = NewJavaTypedMap[string, string]()
    this.ClickedObject = ""
    this.PressedPoints = NewJavaTypedMap[int, IGPoint]()
    this.ClickStarts = NewArrayList()
    this.ClickEnds = NewArrayList()
    this.LayersVisible = NewJavaTypedMap[string, bool]()
    this.DisabledBehaviors = NewJavaTypedMap[IGDGameLayer, IHashSet]()
    this.BombCandidates = NewArrayList()
    this.Stacks = NewJavaTypedMap[IGDGameLayer, *ArrayList]()
    this.FlipNames = NewJavaTypedMap[IGDGameLayer, []string]()
    this.SpritePoints = NewJavaTypedMap[string, []int]()
    this.Reflections = NewJavaTypedMap[IGDGameLayer, *JavaTypedMap[string, IGDGameLayer]]()
    this.PressedButton = 1
    
    
    this.SelectorStart = int64(-1)
    this.Switches = NewJavaTypedMap[IGDGameLayer, bool]()
    this.PreviousSwitches = NewJavaTypedMap[IGDGameLayer, bool]()
    this.SelectedTool = "None"
    this.Shadows = NewJavaTypedMap[IGDGameLayer, *GDShadowClones]()
    this.PanelControls = NewGDPanelControls()
    this.EventForces = NewGDEventForces()
    this.JoystickPads = NewJavaTypedMap[IGDGameLayer, IGDGameLayer]()
    this.StickAngles = NewJavaTypedMap[IGDGameLayer, float64]()
    this.TouchSticks = NewJavaTypedMap[string, IBasicArrayList]()
    this.IdlePoint = NewGPoint(0, 0, 0)
    this.Dialogs = NewValues()
    this.TitleClicks = NewJavaTypedMap[string, string]()
    this.Orbits = NewJavaTypedMap[IGDGameLayer, *JavaTypedMap[string, *Orbit]]()
    this.SceneFractions = NewJavaTypedMap[string, float64]()
    this.EventNumbers = NewJavaTypedMap[string, float64]()
    
    this.Drags = NewJavaTypedMap[int, *Drag]()
    this.DroppedField = NewHashSet()
    this.DragOrigins = NewJavaTypedMap[IGDGameLayer, *DragOrigin]()
    this.DragReturns = NewJavaTypedMap[IGDGameLayer, *DragOrigin]()
    this.CancelledDrags = NewHashSet()
    this.Spawners = NewJavaTypedMap[IGDGameLayer, *GDObjectSpawner]()
    this.LinkMotion = NewJavaTypedMap[IGDGameLayer, *GDLinkedGrid_Motion]()
    this.SliderValues = NewJavaTypedMap[IGDGameLayer, float64]()
    this.SliderMaximum = NewJavaTypedMap[IGDGameLayer, float64]()
    this.ViewControls = NewArrayList()
    this.ControlPointers = NewJavaTypedMap[int, IGDGameLayer]()
    
    
    
    
    this.StrokeLayers = NewArrayList()
    
    
    this.Noise = NewGDNoise2D()
    this.FieldPaths = NewJavaTypedMap[IGDGameLayer, *GDFieldPath]()
    this.NoiseFrequencies = NewJavaTypedMap[string, float64]()
    this.NoiseOctaves = NewJavaTypedMap[string, int]()
    this.NoisePersistence = NewJavaTypedMap[string, float64]()
    this.NoiseLacunarity = NewJavaTypedMap[string, float64]()
    
    
    
    
    
    
    
    
    
    
    
    this.RelativePointer = NewGDRelativePointer()
    this.TimeScale = 1.0
    
    
    
    
    
    
    
    this.Saves = NewGDSceneSave()
    this.Flock = NewGDFlock()
    this.Vibration = NewGDDeviceVibration()
    
    this.ObjectTimers = NewJavaTypedMap[IGDObject, *JavaTypedMap[string, *ObjectTimer]]()
    this.Tweens = NewGDPositionTweens()
    this.CursorSampleFrame = int64(-1)
    
    
    
    
    this.Deferred = NewArrayList()
    this.TimerStarts = NewJavaTypedMap[string, int64]()
    this.PausedTimers = NewJavaTypedMap[string, int64]()
    
    this.LayerRemainders = NewJavaTypedMap[string, float64]()
    this.LayerDeltas = NewJavaTypedMap[string, int64]()
    this.FrameTimes = NewArrayDeque[int64]()
    
    
    
    this.Lights = NewGDLightMap()
    this.TopDown = NewGDTopDownMotion()
    this.RoomCamera = NewGDRoomCamera()
    this.UnitSelection = NewGDRtsSelection()
    this.SliderNumbers = NewJavaTypedMap[string, float64]()
    this.Paths = NewGDPathMotion()
    this.Navigation = NewGDPathMotion()
    this.Flashes = NewJavaTypedMap[IGDGameLayer, *JavaTypedMap[string, *GDFlash]]()
    this.Platforms = NewGDPlatformMotion()
    this.Hedgehog = NewGDHedgehogMotion()
    this.Worlds = NewArrayList(1)
    this.JointConnectors = NewJavaTypedMap[IGDGameLayer, *GDJointConnector]()
    
    
    this.WorldImages = NewJavaTypedMap[string, []*GDWorldImage]()
    this.FollowedViews = NewJavaTypedMap[string, []float64]()
    this.FollowLimits = NewJavaTypedMap[string, []int]()
    
    
    
    this.ControllerNames = NewJavaTypedMap[int, string]()
    this.ControllerButtons = NewJavaTypedMap[int, *JavaTypedMap[string, string]]()
    this.LastButtonIds = NewJavaTypedMap[int, int]()
    this.StickPositions = NewJavaTypedMap[int, []float32]()
    
    
    this.ReleasedGroups = NewJavaTypedMap[string, IGDGameLayer]()
    this.LinkedPresses = NewArrayDeque[*LinkedPress]()
    this.NearestByNode = NewJavaTypedMap[int, IGDGameLayer]()
    this.InstanceRandom = NewRandom()
    this.InstancePicks = NewJavaTypedMap[int, *GDInstanceSelection]()
    this.Oscillations = NewJavaTypedMap[IGDGameLayer, []float64]()
    this.Attachments = NewJavaTypedMap[IGDGameLayer, *Attachment]()
    this.DepthOffsets = NewJavaTypedMap[string, int]()
    this.CreationDepths = NewJavaTypedMap[string, int]()
    
    
}

func NewGDInstructionState() *GDInstructionState {
    this := &GDInstructionState{}
    this.initFields()
    return this
}


func (this *GDInstructionState) CameraZoom(layer string) float64 {
        return this.CameraZooms.GetOrDefault(layer, 1.0)
}


func (this *GDInstructionState) SetCameraZoom(layer string, zoom float64) {
        if zoom > 0.0 && Double_IsFinite(zoom) {
            this.CameraZooms.Put(layer, zoom)
            if this.DungeonLayers.Contains(layer) {
                this.ProjectView(layer, this.CameraLeft(layer), this.CameraTop(layer))
            }
        }
}


func (this *GDInstructionState) CopyCameraAngle(source string, destination string) {
        this.CameraAngles.Put(destination, this.CameraAngles.GetOrDefault(source, 0.0))
}


func (this *GDInstructionState) CameraLeft(layer string) int {
        return this.CameraX.GetOrDefault(layer, 0)
}


func (this *GDInstructionState) CameraTop(layer string) int {
        return this.CameraY.GetOrDefault(layer, 0)
}


func (this *GDInstructionState) InstallVoiceRecognition(service *GDVoiceRecognition) {
        this.VoiceRecognition = service
}


func (this *GDInstructionState) FirstMatch(event int, active bool) bool {
        if active {
            return this.HeldEvents.Add(event)
        }
        this.HeldEvents.Remove(event)
        return false
}


func (this *GDInstructionState) BooleanArgument(values []any, numbers []int, index int) bool {
        if values != nil && index < len(values) && values[index] != nil {
            var value string = fmt.Sprint(values[index]); _ = value
            return strings.EqualFold(value, "true") || ("1" == value) || strings.EqualFold("yes", value)
        }
        return numbers != nil && index < len(numbers) && numbers[index] != 0
}


func (this *GDInstructionState) SwipePoint(expression string) int {
        return int(this.ObjectSwipe.Measure(expression))
}


func (this *GDInstructionState) LayerVisible(name string) bool {
        return this.LayersVisible.GetOrDefault(name, true)
}


func (this *GDInstructionState) SetLayerVisible(name string, visible bool) {
        this.LayersVisible.Put(name, visible)
}


func (this *GDInstructionState) InitiallyHidden(name string) {
        this.LayersVisible.PutIfAbsent(name, false)
}


func (this *GDInstructionState) Inside_1(layer IGDGameLayer, point IGPoint) bool {
        return this.Inside(layer, this.GroupCoordinate(layer, point.GetX(), true), this.GroupCoordinate(layer, point.GetY(), false))
}

// Java overloads of GDInstructionState.inside
func (this *GDInstructionState) Inside(args ...any) bool {
    for pass := 0; pass < 2; pass++ {
        if len(args) == 2 && Java_IsArg[IGDGameLayer](args[0], pass) && Java_IsArg[IGPoint](args[1], pass) {
            return this.Inside_1(Java_Arg[IGDGameLayer](args[0]), Java_Arg[IGPoint](args[1]))
        }
        if len(args) == 3 && Java_IsArg[IGDGameLayer](args[0], pass) && Java_IsArg[int](args[1], pass) && Java_IsArg[int](args[2], pass) {
            return this.Inside_2(Java_Arg[IGDGameLayer](args[0]), Java_Arg[int](args[1]), Java_Arg[int](args[2]))
        }
    }
    panic("No Java overload of GDInstructionState.inside for the arguments")
}


func (this *GDInstructionState) Inside_2(layer IGDGameLayer, x int, y int) bool {
        if !this.LayerVisible(layer.GDGameLayer_().GdObject.GDObject_().GdLayerName) {
            return false
        }
        if layer.HasPathOrigin() {
            return layer.PathContains(x, y)
        }
        return RectangleCollisionUtil_GetInstance().IsInside(layer.GetXP(), layer.HitTop(), layer.GetX2(), layer.HitBottom(), layer.SliderCoordinate(x, y, true), layer.SliderCoordinate(x, y, false))
}


func (this *GDInstructionState) EnableBehavior(layer IGDGameLayer, behavior string, enabled bool) {
        if enabled {
            if this.DisabledBehaviors.ContainsKey(layer) {
                this.DisabledBehaviors.Get(layer).Remove(behavior)
            }
        } else {
            if !this.DisabledBehaviors.ContainsKey(layer) {
                this.DisabledBehaviors.Put(layer, NewHashSet())
            }
            this.DisabledBehaviors.Get(layer).Add(behavior)
        }
}


// throws Exception
func (this *GDInstructionState) InitializeBombPlayer(layer IGDGameLayer, behavior string, id float64, capacity float64, range_ float64, bombKey string) {
        var prefix string = "__behavior." + behavior + "."; _ = prefix
        this.Variables.Set(layer.GDGameLayer_().GdObject, prefix + "Id", id)
        this.Variables.Set(layer.GDGameLayer_().GdObject, prefix + "InitialBombCapacity", capacity)
        this.Variables.Set(layer.GDGameLayer_().GdObject, prefix + "InitialBombRange", range_)
        this.Variables.Set(layer.GDGameLayer_().GdObject, prefix + "BombCapacity", capacity)
        this.Variables.Set(layer.GDGameLayer_().GdObject, prefix + "BombRange", range_)
        this.Variables.Set(layer.GDGameLayer_().GdObject, prefix + "IsDead", false)
        if !(len(bombKey) == 0) {
            this.Variables.Set(layer.GDGameLayer_().GdObject, "Keys.Bomb", bombKey)
        }
}


func (this *GDInstructionState) Enabled(layer IGDGameLayer, behavior string) bool {
        return !this.DisabledBehaviors.ContainsKey(layer) || !this.DisabledBehaviors.Get(layer).Contains(behavior)
}


// throws Exception
func (this *GDInstructionState) Stack(owner IGDGameLayer) *ArrayList {
        if !this.Stacks.ContainsKey(owner) {
            this.Stacks.Put(owner, NewArrayList())
        }
        var stack *ArrayList = Java_CollectionValue[*ArrayList](this.Stacks.Get(owner)); _ = stack
        for i := int(stack.Size() - 1); i >= 0; i-- {
            if stack.Get(i).IsDestroyed() {
                stack.Remove(i)
            }
        }
        return stack
}


func (this *GDInstructionState) ConfigureFlip(layer IGDGameLayer, front string, back string) {
        if !this.FlipNames.ContainsKey(layer) {
            this.FlipNames.Put(layer, []string{front, back})
        }
}


func (this *GDInstructionState) Flipped(layer IGDGameLayer) bool {
        return this.FlipNames.ContainsKey(layer) && Java_Equals(this.FlipNames.Get(layer)[1], layer.GDGameLayer_().GdObject.GetAnimationFromIndex(layer.GDGameLayer_().GdObject.GDObject_().Animation))
}


// throws Exception
func (this *GDInstructionState) Flip(layer IGDGameLayer, back bool) {
        if this.FlipNames.ContainsKey(layer) {
            var name string = this.FlipNames.Get(layer)[func() int { if back { return 1 }; return 0 }()]; _ = name
            if layer.GDGameLayer_().GdObject.SetAnimation(layer.GDGameLayer_().GdObject.GetAnimation(name)) {
                layer.ResetAnimation()
            }
        }
}


func (this *GDInstructionState) NeedsSpritePoints() bool {
        return this.SpritePoints.IsEmpty()
}


func (this *GDInstructionState) RegisterPoint_1(name string, animation int, point string, x int, y int) {
        this.RegisterPoint(name, animation, point, x, y, 0, 0)
}

// Java overloads of GDInstructionState.registerPoint
func (this *GDInstructionState) RegisterPoint(args ...any) {
    for pass := 0; pass < 2; pass++ {
        if len(args) == 5 && Java_IsArg[string](args[0], pass) && Java_IsArg[int](args[1], pass) && Java_IsArg[string](args[2], pass) && Java_IsArg[int](args[3], pass) && Java_IsArg[int](args[4], pass) {
            this.RegisterPoint_1(Java_Arg[string](args[0]), Java_Arg[int](args[1]), Java_Arg[string](args[2]), Java_Arg[int](args[3]), Java_Arg[int](args[4]))
            return
        }
        if len(args) == 7 && Java_IsArg[string](args[0], pass) && Java_IsArg[int](args[1], pass) && Java_IsArg[string](args[2], pass) && Java_IsArg[int](args[3], pass) && Java_IsArg[int](args[4], pass) && Java_IsArg[int](args[5], pass) && Java_IsArg[int](args[6], pass) {
            this.RegisterPoint_2(Java_Arg[string](args[0]), Java_Arg[int](args[1]), Java_Arg[string](args[2]), Java_Arg[int](args[3]), Java_Arg[int](args[4]), Java_Arg[int](args[5]), Java_Arg[int](args[6]))
            return
        }
    }
    panic("No Java overload of GDInstructionState.registerPoint for the arguments")
}


func (this *GDInstructionState) RegisterPoint_2(name string, animation int, point string, x int, y int, originX int, originY int) {
        this.SpritePoints.Put(name + "/" + fmt.Sprint(animation) + "/" + point, []int{x, y, originX, originY})
}


func (this *GDInstructionState) HasOffsetOrigin(anyType IGDObject, point string) bool {
        var xy []int = Java_CollectionValue[[]int](this.SpritePoints.Get(anyType.GDObject_().Name + "/" + fmt.Sprint(anyType.GDObject_().Animation) + "/" + point)); _ = xy
        return xy != nil && (xy[2] != 0 || xy[3] != 0)
}


func (this *GDInstructionState) SpriteWorldPoint(anyType IGDObject, point string, horizontal bool) int {
        var xy []int = Java_CollectionValue[[]int](this.SpritePoints.Get(anyType.GDObject_().Name + "/" + fmt.Sprint(anyType.GDObject_().Animation) + "/" + point)); _ = xy
        var base int = func() int { if horizontal { return anyType.X() }; return anyType.Y() }(); _ = base
        if xy == nil {
            return base
        }
        var x float64 = float64(float32((xy[0] - xy[2])) * anyType.GDObject_().ScaleX); _ = x
        var y float64 = float64(float32((xy[1] - xy[3])) * anyType.GDObject_().ScaleY); _ = y
        var angle float64 = (float64(anyType.Angle()) * math.Pi / 180); _ = angle
        var offset float64 = func() float64 { if horizontal { return x * math.Cos(float64(angle)) - y * math.Sin(float64(angle)) }; return x * math.Sin(float64(angle)) + y * math.Cos(float64(angle)) }(); _ = offset
        return base + int(int64(math.Floor(float64(offset) + 0.5)))
}


func (this *GDInstructionState) PointOffset(layer IGDGameLayer, point string, axis int, fallback int) int {
        if this.SpritePoints.IsEmpty() {
            return fallback
        }
        var key string = layer.GDGameLayer_().GdObject.GDObject_().Name + "/" + fmt.Sprint(layer.GDGameLayer_().GdObject.GDObject_().Animation) + "/" + point; _ = key
        return func() int { if this.SpritePoints.ContainsKey(key) { return this.SpritePoints.Get(key)[axis] }; return fallback }()
}


func (this *GDInstructionState) PointerDown_1(name string) bool {
        var code int = func() int { if strings.EqualFold("Right", name) { return 3 }; return func() int { if strings.EqualFold("Middle", name) { return 2 }; return 1 }() }(); _ = code
        return this.PointerDown() && this.PressedButton == code
}

// Java overloads of GDInstructionState.pointerDown
func (this *GDInstructionState) PointerDown(args ...any) bool {
    for pass := 0; pass < 2; pass++ {
        if len(args) == 1 && Java_IsArg[string](args[0], pass) {
            return this.PointerDown_1(Java_Arg[string](args[0]))
        }
        if len(args) == 0 {
            return this.PointerDown_2()
        }
    }
    panic("No Java overload of GDInstructionState.pointerDown for the arguments")
}


func (this *GDInstructionState) PressNumber() int64 {
        return this.PressNumberField
}


func (this *GDInstructionState) TouchBeganOnSide(left bool, width int) bool {
        /* Otherwise - statement - ForEachStmt */
        return false
}


func (this *GDInstructionState) PointerDown_2() bool {
        return !this.PressedPoints.IsEmpty()
}


func (this *GDInstructionState) RandomIndex() int {
        return this.RandomIndexField
}


// throws Exception
func (this *GDInstructionState) ChooseRandom(layers IBasicArrayList, visibility int) bool {
        var count int = 0; _ = count
        this.RandomIndexField = 0
        for index := int(0); index < layers.Size(); index++ {
            var layer IGDGameLayer = func() IGDGameLayer { value := any(layers.Get(index)); if value == nil { var zero IGDGameLayer; return zero }; return value.(IGDGameLayer) }(); _ = layer
            if layer.IsDestroyed() || (visibility != 0 && (visibility > 0) != layer.IsVisible()) {
                continue
            }
            count++
            if rand.Float64() * float64(count) < 1.0 {
                this.RandomIndexField = index
            }
        }
        return count > 0
}


func (this *GDInstructionState) PressedCenter(objects IBasicArrayList, horizontal bool, fallback int) int {
        for index := int(0); index < objects.Size(); index++ {
            var layer IGDGameLayer = func() IGDGameLayer { value := any(objects.Get(index)); if value == nil { var zero IGDGameLayer; return zero }; return value.(IGDGameLayer) }(); _ = layer
            if this.Pressing(layer) {
                return func() int { if horizontal { return layer.GDGameLayer_().GdObject.CenterX() }; return layer.GDGameLayer_().GdObject.CenterY() }()
            }
        }
        return fallback
}


func (this *GDInstructionState) StartingSelectors() bool {
        return this.SelectorStart >= 0 && this.SelectorStart == this.FrameIndexField
}


func (this *GDInstructionState) UpdateSelector(layer IGDGameLayer) {
        if this.SelectorStart < 0 {
            this.SelectorStart = this.FrameIndexField
        }
        layer.GDGameLayer_().Selector.Chosen = 0
        for index := int(0); index < this.ClickEnds.Size(); index++ {
            var point IGPoint = func() IGPoint { value := any(this.ClickEnds.Get(index)); if value == nil { var zero IGPoint; return zero }; return value.(IGPoint) }(); _ = point
            if this.Inside(layer, func() IGPoint { value := any(this.ClickStarts.Get(index)); if value == nil { var zero IGPoint; return zero }; return value.(IGPoint) }()) && this.Inside(layer, point) {
                layer.GDGameLayer_().Selector.Click(point.GetX() - layer.GetXP(), point.GetY() - layer.GetYP())
            }
        }
}


func (this *GDInstructionState) PressingAny(objects IBasicArrayList) bool {
        for i := int(0); i < objects.Size(); i++ {
            if this.Pressing(func() IGDGameLayer { value := any(objects.Get(i)); if value == nil { var zero IGDGameLayer; return zero }; return value.(IGDGameLayer) }()) {
                return true
            }
        }
        return false
}


func (this *GDInstructionState) HasPointerInput() bool {
        return !this.PressedPoints.IsEmpty() || !this.ClickEnds.IsEmpty()
}


// throws Exception
func (this *GDInstructionState) UpdateSwitch(layer IGDGameLayer, initial bool) {
        var value bool = Java_CollectionValue[bool](this.Switches.GetOrDefault(layer, initial)); _ = value
        this.PreviousSwitches.Put(layer, value)
        if !this.Switches.ContainsKey(layer) {
            this.SetSwitch(layer, value)
        }
        if this.Clicked(layer) {
            this.SetSwitch(layer, !value)
        }
}


// throws Exception
func (this *GDInstructionState) SetSwitch(layer IGDGameLayer, checked bool) {
        this.Switches.Put(layer, checked)
        if layer.GDGameLayer_().GdObject.SetAnimation(layer.GDGameLayer_().GdObject.GetAnimationFromIndex(func() int { if checked { return 1 }; return 0 }())) {
            layer.ResetAnimation()
        }
}


func (this *GDInstructionState) Checked(layer IGDGameLayer) bool {
        return this.Switches.GetOrDefault(layer, false)
}


func (this *GDInstructionState) JustSwitched(layer IGDGameLayer, value bool) bool {
        return this.Checked(layer) == value && this.PreviousSwitches.GetOrDefault(layer, false) != value
}


func (this *GDInstructionState) RegisterTouchStick(player int, identifier string, layers IBasicArrayList) {
        this.TouchSticks.Put(fmt.Sprint(player) + ":" + identifier, layers)
}


func (this *GDInstructionState) TouchStick(player int, identifier string, angle bool) float64 {
        var layers IBasicArrayList = Java_CollectionValue[IBasicArrayList](this.TouchSticks.Get(fmt.Sprint(player) + ":" + identifier)); _ = layers
        if layers == nil || layers.Size() == 0 {
            return 0.0
        }
        for index := int(0); index < layers.Size(); index++ {
            var layer IGDGameLayer = func() IGDGameLayer { value := any(layers.Get(index)); if value == nil { var zero IGDGameLayer; return zero }; return value.(IGDGameLayer) }(); _ = layer
            if this.StickPosition(layer) != this.IdlePoint {
                return this.Joystick(layer, angle)
            }
        }
        return func() float64 { if angle { return this.Joystick(func() IGDGameLayer { value := any(layers.Get(0)); if value == nil { var zero IGDGameLayer; return zero }; return value.(IGDGameLayer) }(), true) }; return 0.0 }()
}


func (this *GDInstructionState) StickPosition(layer IGDGameLayer) IGPoint {
        /* Otherwise - statement - ForEachStmt */
        return this.IdlePoint
}


func (this *GDInstructionState) Joystick(layer IGDGameLayer, angle bool) float64 {
        var point IGPoint = this.StickPosition(layer); _ = point
        if point == this.IdlePoint {
            return func() float64 { if angle { return this.StickAngles.GetOrDefault(layer, 0.0) }; return 0 }()
        }
        var x float64 = float64(point.GetX() - layer.GDGameLayer_().GdObject.CenterX()); _ = x
        var y float64 = float64(point.GetY() - layer.GDGameLayer_().GdObject.CenterY()); _ = y
        var radius float64 = max(1, min(layer.GDGameLayer_().GdObject.GDObject_().Width, layer.GDGameLayer_().GdObject.GDObject_().Height) * 0.5); _ = radius
        if x != 0.0 || y != 0.0 {
            this.StickAngles.Put(layer, (float64(math.Atan2(float64(y), float64(x))) * 180 / math.Pi))
        }
        return func() float64 { if angle { return this.StickAngles.GetOrDefault(layer, 0.0) }; return min(1.0, math.Hypot(float64(x), float64(y)) / radius) }()
}


// throws Exception
func (this *GDInstructionState) ActivateJoystick(layer IGDGameLayer, pad *GDExtensionObjectList) {
        if !this.JoystickPads.ContainsKey(layer) {
            this.JoystickPads.Put(layer, pad.Create(this, layer.GetXP(), layer.GetYP(), layer.GDGameLayer_().GdObject.GDObject_().GdLayerName))
        }
        var handle IGDGameLayer = Java_CollectionValue[IGDGameLayer](this.JoystickPads.Get(layer)); _ = handle
        var radians float64 = (float64(this.Joystick(layer, true)) * math.Pi / 180); _ = radians
        var distance float64 = this.Joystick(layer, false) * float64(min(layer.GDGameLayer_().GdObject.GDObject_().Width, layer.GDGameLayer_().GdObject.GDObject_().Height)) * 0.5; _ = distance
        var x int = layer.GDGameLayer_().GdObject.CenterX() - handle.GDGameLayer_().GdObject.GDObject_().Width / 2 + int(int64(math.Floor(float64(distance * math.Cos(float64(radians))) + 0.5))); _ = x
        var y int = layer.GDGameLayer_().GdObject.CenterY() - handle.GDGameLayer_().GdObject.GDObject_().Height / 2 + int(int64(math.Floor(float64(distance * math.Sin(float64(radians))) + 0.5))); _ = y
        handle.SetPosition(x, y, layer.GetZP() + 1)
        handle.UpdateGDObject(0)
}


func (this *GDInstructionState) PressingX(layer IGDGameLayer) int {
        /* Otherwise - statement - ForEachStmt */
        return layer.GetXP()
}


func (this *GDInstructionState) PressedOutside(layer IGDGameLayer) bool {
        /* Otherwise - statement - ForEachStmt */
        return false
}


func (this *GDInstructionState) Pressing(layer IGDGameLayer) bool {
        /* Otherwise - statement - ForEachStmt */
        return false
}


func (this *GDInstructionState) OverPointer(layer IGDGameLayer, x int, y int) bool {
        /* Otherwise - statement - ForEachStmt */
        if !this.ClickEnds.IsEmpty() {
            return false
        }
        return this.Hovered(layer, x, y)
}


func (this *GDInstructionState) Hovered(layer IGDGameLayer, x int, y int) bool {
        if !this.LayerVisible(layer.GDGameLayer_().GdObject.GDObject_().GdLayerName) {
            return false
        }
        /* Otherwise - statement - ForEachStmt */
        if layer.HasPathOrigin() {
            return layer.PathContains(x, y)
        }
        return RectangleCollisionUtil_GetInstance().IsInside(layer.GetXP(), layer.HitTop(), layer.GetX2(), layer.HitBottom(), x, y)
}


// throws Exception
func (this *GDInstructionState) ClickedIndex(layers IBasicArrayList) int {
        for i := int(0); i < layers.Size(); i++ {
            var layer IGDGameLayer = func() IGDGameLayer { value := any(layers.Get(i)); if value == nil { var zero IGDGameLayer; return zero }; return value.(IGDGameLayer) }(); _ = layer
            if !layer.IsDestroyed() && this.Clicked(layer) {
                return i
            }
        }
        return -1
}


func (this *GDInstructionState) UpdateInputFocus(layer IGDGameLayer) {
        if !this.ClickEnds.IsEmpty() {
            var last int = this.ClickEnds.Size() - 1; _ = last
            var focused bool = layer.IsVisible() && layer.GDGameLayer_().SceneLayerVisible && this.Inside(layer, func() IGPoint { value := any(this.ClickStarts.Get(last)); if value == nil { var zero IGPoint; return zero }; return value.(IGPoint) }()) && this.Inside(layer, func() IGPoint { value := any(this.ClickEnds.Get(last)); if value == nil { var zero IGPoint; return zero }; return value.(IGPoint) }()); _ = focused
            layer.GetDimensionalBehavior().GetAnimationBehavior().SetFocus(focused)
        }
}


func GDInstructionState_InsideChoice(layer IGDGameLayer, point IGPoint, bounds []int, start int) bool {
        var x int = (point.GetX() - layer.GetXP()) * bounds[0]; _ = x
        var y int = (point.GetY() - layer.GetYP()) * bounds[1]; _ = y
        var width int = layer.GDGameLayer_().GdObject.GDObject_().Width; _ = width
        var height int = layer.GDGameLayer_().GdObject.GDObject_().Height; _ = height
        return x >= bounds[start] * width && x < (bounds[start] + bounds[start + 2]) * width && y >= bounds[start + 1] * height && y < (bounds[start + 1] + bounds[start + 3]) * height
}


func (this *GDInstructionState) DialogCoordinate(layer IGDGameLayer, horizontal bool) int {
        if this.ClickEnds.IsEmpty() {
            return -1
        }
        var index int = this.ClickEnds.Size() - 1; _ = index
        var start IGPoint = func() IGPoint { value := any(this.ClickStarts.Get(index)); if value == nil { var zero IGPoint; return zero }; return value.(IGPoint) }(); _ = start
        if start.GetX() < layer.GetXP() || start.GetX() >= layer.GetX2() || start.GetY() < layer.GetYP() || start.GetY() >= layer.GetY2() {
            return -1
        }
        var end IGPoint = func() IGPoint { value := any(this.ClickEnds.Get(index)); if value == nil { var zero IGPoint; return zero }; return value.(IGPoint) }(); _ = end
        return func() int { if horizontal { return end.GetX() - layer.GetXP() }; return end.GetY() - layer.GetYP() }()
}


func (this *GDInstructionState) TitleHit(layer IGDGameLayer, bounds []int) int {
        if !this.LayerVisible(layer.GDGameLayer_().GdObject.GDObject_().GdLayerName) {
            return -1
        }
        for i := int(0); i < this.ClickEnds.Size(); i++ {
            for start := int(2); start + 3 < len(bounds); start += 4 {
                if GDInstructionState_InsideChoice(layer, func() IGPoint { value := any(this.ClickStarts.Get(i)); if value == nil { var zero IGPoint; return zero }; return value.(IGPoint) }(), bounds, start) && GDInstructionState_InsideChoice(layer, func() IGPoint { value := any(this.ClickEnds.Get(i)); if value == nil { var zero IGPoint; return zero }; return value.(IGPoint) }(), bounds, start) {
                    return (start - 2) / 4
                }
            }
        }
        return -1
}


func (this *GDInstructionState) ChoiceClicked(layer IGDGameLayer, bounds []int) bool {
        if !this.LayerVisible(layer.GDGameLayer_().GdObject.GDObject_().GdLayerName) {
            return false
        }
        for i := int(0); i < this.ClickEnds.Size(); i++ {
            for start := int(2); start + 3 < len(bounds); start += 4 {
                if GDInstructionState_InsideChoice(layer, func() IGPoint { value := any(this.ClickStarts.Get(i)); if value == nil { var zero IGPoint; return zero }; return value.(IGPoint) }(), bounds, start) && GDInstructionState_InsideChoice(layer, func() IGPoint { value := any(this.ClickEnds.Get(i)); if value == nil { var zero IGPoint; return zero }; return value.(IGPoint) }(), bounds, start) {
                    return true
                }
            }
        }
        return false
}


func (this *GDInstructionState) HasDialogueClick() bool {
        return !this.ClickEnds.IsEmpty()
}


func (this *GDInstructionState) Clicked(layer IGDGameLayer) bool {
        for i := int(0); i < this.ClickEnds.Size(); i++ {
            if this.Inside(layer, func() IGPoint { value := any(this.ClickStarts.Get(i)); if value == nil { var zero IGPoint; return zero }; return value.(IGPoint) }()) && this.Inside(layer, func() IGPoint { value := any(this.ClickEnds.Get(i)); if value == nil { var zero IGPoint; return zero }; return value.(IGPoint) }()) {
                this.ClickedObject = layer.GDGameLayer_().GdObject.GDObject_().Name
                return true
            }
        }
        return false
}


func (this *GDInstructionState) GroupCoordinate(layer IGDGameLayer, pixel int, horizontal bool) int {
        var name string = layer.GDGameLayer_().GdObject.GDObject_().GdLayerName; _ = name
        if !this.GroupCamera || !this.FollowedViews.ContainsKey(name) {
            return pixel
        }
        var util *GDUtil = GDUtil_GetInstance(); _ = util
        var center int = (func() int { if horizontal { return util.SceneWindowWidth() }; return util.SceneWindowHeight() }()) / 2; _ = center
        return this.ProjectedOrigin(name, horizontal) + center + int(int64(math.Floor(float64(float64((pixel - center)) / this.CameraZoom(name)) + 0.5)))
}


// throws Exception
func (this *GDInstructionState) OverNamedObjects(scene IGDSceneGlobals, game IGDGlobals, name string, point IGPoint) bool {
        var members *ArrayList = NewArrayList(); _ = members
        this.Variables.Collect(scene, name, members)
        if members.IsEmpty() {
            this.Variables.Collect(game, name, members)
        }
        /* Otherwise - statement - ForEachStmt */
        return false
}


func (this *GDInstructionState) UsesGroupCamera(layer string) bool {
        return this.GroupCamera && this.FollowedViews.ContainsKey(layer)
}


func (this *GDInstructionState) DragCancelled(layer IGDGameLayer) bool {
        return this.CancelledDrags.Contains(layer)
}


// throws Exception
func (this *GDInstructionState) CancelDrag(layer IGDGameLayer, duration int64, easing string) {
        var origin *DragOrigin = Java_CollectionValue[*DragOrigin](this.DragOrigins.Get(layer)); _ = origin
        if origin == nil || origin.AnyType != layer.GDGameLayer_().GdObject || layer.IsDestroyed() || this.Dragging(layer, origin.Behavior) || this.DragReturns.ContainsKey(layer) {
            return
        }
        this.Tweens.StartPosition(layer, GDInstructionState_RETURN_TWEEN, origin.X, origin.Y, easing, this.SceneTime(), max(0, duration), false)
        this.EnableBehavior(layer, origin.Behavior, false)
        this.DragReturns.Put(layer, origin)
        this.DragOrigins.Remove(layer)
}


// throws Exception
func (this *GDInstructionState) FinishDragReturns() {
        if this.DragReturns.IsEmpty() {
            return
        }
        var layers Iterator = this.DragReturns.KeySet().Iterator(); _ = layers
        for layers.HasNext() {
            var layer IGDGameLayer = Java_CollectionValue[IGDGameLayer](layers.Next()); _ = layer
            var origin *DragOrigin = Java_CollectionValue[*DragOrigin](this.DragReturns.Get(layer)); _ = origin
            if layer.IsDestroyed() || layer.GDGameLayer_().GdObject != origin.AnyType {
                layers.Remove()
            } else if this.Tweens.Finished(layer, GDInstructionState_RETURN_TWEEN) {
                this.EnableBehavior(layer, origin.Behavior, true)
                this.CancelledDrags.Add(layer)
                layers.Remove()
            }
        }
}


func (this *GDInstructionState) Dragging(layer IGDGameLayer, behavior string) bool {
        /* Otherwise - statement - ForEachStmt */
        return false
}


func (this *GDInstructionState) Dropped(layer IGDGameLayer) bool {
        return this.DroppedField.Contains(layer)
}


// throws Exception
func (this *GDInstructionState) BeginDrag(id int, candidates IBasicArrayList, behavior string, originX float64, originY float64) {
        if !this.PressedPoints.ContainsKey(id) {
            return
        }
        var point IGPoint = Java_CollectionValue[IGPoint](this.PressedPoints.Get(id)); _ = point
        var selected int = this.PickAt(candidates, point.GetX() + int(int64(math.Floor(float64(originX) + 0.5))), point.GetY() + int(int64(math.Floor(float64(originY) + 0.5)))); _ = selected
        if selected < 0 {
            return
        }
        var layer IGDGameLayer = func() IGDGameLayer { value := any(candidates.Get(selected)); if value == nil { var zero IGDGameLayer; return zero }; return value.(IGDGameLayer) }(); _ = layer
        if !this.Enabled(layer, behavior) || !layer.IsVisible() {
            return
        }
        if this.Drags.ContainsKey(id) && this.Drags.Get(id).Layer.GetZP() > layer.GetZP() {
            return
        }
        /* Otherwise - statement - ForEachStmt */
        this.DragOrigins.Put(layer, NewDragOrigin(layer, behavior))
        this.Drags.Put(id, NewDrag(layer, behavior, this.GroupCoordinate(layer, point.GetX(), true), this.GroupCoordinate(layer, point.GetY(), false)))
}


// throws Exception
func (this *GDInstructionState) StartTouch(id int, point IGPoint) {
        this.RelativePointer.Pressed(id, point)
        this.Drags.Remove(id)
        this.PressedButton = GDPointer_GetInstance().LatestButton()
        if this.PressedButton == 1 {
            this.ControlInput(id, point, true, false)
        }
        this.PressNumberField++
        this.TouchStarted = true
        if this.PressedButton == 1 {
            this.Swipe.Begin(id, point, this.SceneMillis)
            this.ObjectSwipe.Begin(id, point, this.SceneMillis)
        }
        this.TouchStarts.Add(id)
        this.PressedPoints.Put(id, point)
        this.TouchPoints.Put(id, point)
}


// throws Exception
func (this *GDInstructionState) MoveTouch(id int, point IGPoint, ended bool) {
        this.ControlInput(id, point, false, ended)
        this.Swipe.Move(id, point, ended, this.SceneMillis, this.FrameIndexField)
        this.ObjectSwipe.Move(id, point, ended, this.SceneMillis, this.FrameIndexField)
        if this.Drags.ContainsKey(id) {
            var drag *Drag = Java_CollectionValue[*Drag](this.Drags.Get(id)); _ = drag
            if !drag.Layer.IsDestroyed() && this.Enabled(drag.Layer, drag.Behavior) {
                var previous IGPoint = Java_CollectionValue[IGPoint](this.TouchPoints.GetOrDefault(id, point)); _ = previous
                if !ended || previous.GetX() != point.GetX() || previous.GetY() != point.GetY() {
                    drag.Layer.SetPosition(this.GroupCoordinate(drag.Layer, point.GetX(), true) - drag.OffsetX, this.GroupCoordinate(drag.Layer, point.GetY(), false) - drag.OffsetY, drag.Layer.GetZP())
                    drag.Layer.UpdateGDObject(0)
                }
                if ended {
                    this.DroppedField.Add(drag.Layer)
                }
            } else {
                this.Drags.Remove(id)
            }
            if ended {
                this.Drags.Remove(id)
            }
        }
        this.RelativePointer.Moved(id, point, ended)
        if ended {
            this.TouchEnds.Add(id)
            if this.PressedPoints.ContainsKey(id) {
                this.ClickStarts.Add(this.PressedPoints.Remove(id))
                this.ClickEnds.Add(point)
            }
            this.TouchPoints.Remove(id)
        } else if this.TouchPoints.ContainsKey(id) {
            this.TouchPoints.Put(id, point)
        }
}


// throws Exception
func (this *GDInstructionState) UpdateButton(layer IGDGameLayer, type_ string, asset string, idle string, focused string, pressed string, easeIn string, easeOut string, fadeIn int64, fadeOut int64, thickness int, outline string, x int, y int) {
        if !layer.GDGameLayer_().SceneLayerVisible || layer.IsDestroyed() {
            return
        }
        if layer.GDGameLayer_().BitmapText != GDBitmapText_EMPTY && layer.GDGameLayer_().BitmapText.Width() > 0 && layer.GDGameLayer_().BitmapText.Height() > 0 && (layer.GDGameLayer_().GdObject.GDObject_().Width != layer.GDGameLayer_().BitmapText.Width() || layer.GDGameLayer_().GdObject.GDObject_().Height != layer.GDGameLayer_().BitmapText.Height() || layer.GetWidth() != layer.GDGameLayer_().BitmapText.Width() || layer.GetHeight() != layer.GDGameLayer_().BitmapText.Height()) {
            layer.SetTextGeometry(layer.GDGameLayer_().BitmapText.Width(), layer.GDGameLayer_().BitmapText.Height())
        }
        var down bool = this.Pressing(layer); _ = down
        var over bool = !this.PressedOutside(layer) && this.Hovered(layer, x, y); _ = over
        var active bool = down || over; _ = active
        if layer.GDGameLayer_().BitmapText != GDBitmapText_EMPTY {
            var effect string = func() string { if down { return pressed }; return func() string { if over { return focused }; return idle }() }(); _ = effect
            if strings.HasSuffix(type_, "ButtonObjectEffects") {
                layer.GDGameLayer_().BitmapText.ButtonOutline(func() int { if (len(effect) == 0) { return 0 }; return thickness }(), outline)
            } else if strings.HasSuffix(type_, "ButtonColorTintTween") && !(len(effect) == 0) {
                layer.GDGameLayer_().BitmapText.SetTint(GDRichText_Rgb(effect))
            }
            return
        }
        if layer.GDGameLayer_().ButtonEffect == GDButtonEffect_EMPTY {
            layer.GDGameLayer_().ButtonEffect = NewGDButtonEffect(type_, asset, thickness, outline)
        }
        layer.GDGameLayer_().ButtonEffect.Update(layer, func() string { if down { return "Pressed" }; return func() string { if over { return "Focused" }; return "Idle" }() }(), func() string { if down { return pressed }; return func() string { if over { return focused }; return idle }() }(), this.SceneTime(), func() string { if active { return easeIn }; return easeOut }(), func() int64 { if active { return fadeIn }; return fadeOut }())
}


func (this *GDInstructionState) Spawner(layer IGDGameLayer) *GDObjectSpawner {
        if !this.Spawners.ContainsKey(layer) {
            this.Spawners.Put(layer, NewGDObjectSpawner())
        }
        return this.Spawners.Get(layer)
}


// throws Exception
func (this *GDInstructionState) StepLinkedPaths(layers IBasicArrayList, behavior string, elapsed int64, acceleration float64, maximum float64, rotate bool, rotationSpeed float64, offset float64) {
        for i := int(0); i < layers.Size(); i++ {
            var actor IGDGameLayer = func() IGDGameLayer { value := any(layers.Get(i)); if value == nil { var zero IGDGameLayer; return zero }; return value.(IGDGameLayer) }(); _ = actor
            if actor.IsDestroyed() {
                this.LinkMotion.Remove(actor)
            } else if this.LinkMotion.ContainsKey(actor) && this.Enabled(actor, behavior) {
                this.LinkMotion.Get(actor).Step(actor, this.LayerDelta(actor.GDGameLayer_().GdObject.GDObject_().GdLayerName, elapsed), acceleration, maximum, rotate, rotationSpeed, offset)
            }
        }
}


// throws Exception
func (this *GDInstructionState) StepTurrets(layers IBasicArrayList, name string, elapsed int64) {
        for i := int(0); i < layers.Size(); i++ {
            var layer IGDGameLayer = func() IGDGameLayer { value := any(layers.Get(i)); if value == nil { var zero IGDGameLayer; return zero }; return value.(IGDGameLayer) }(); _ = layer
            if !layer.IsDestroyed() && this.Enabled(layer, name) {
                layer.GDGameLayer_().GdObject.Turret(name).Step(layer, this.LayerDelta(layer.GDGameLayer_().GdObject.GDObject_().GdLayerName, elapsed))
            }
        }
}


// throws Exception
func (this *GDInstructionState) UpdateAbilities(layer IGDGameLayer) {
        layer.GDGameLayer_().Abilities.Begin(this.SceneTime())
        if layer.IsDestroyed() || !layer.GDGameLayer_().SceneLayerVisible || !layer.IsVisible() {
            return
        }
        if layer.GDGameLayer_().Abilities.Keys() {
            for index := int(0); index < layer.GDGameLayer_().Abilities.Count(); index++ {
                var key string = layer.GDGameLayer_().Abilities.Key(index); _ = key
                if !(len(key) == 0) {
                    layer.GDGameLayer_().Abilities.Input(index, this.Held(key), this.JustPressed(key))
                }
            }
        }
        for index := int(0); index < this.ClickStarts.Size(); index++ {
            var down IGPoint = func() IGPoint { value := any(this.ClickStarts.Get(index)); if value == nil { var zero IGPoint; return zero }; return value.(IGPoint) }(); _ = down
            var up IGPoint = func() IGPoint { value := any(this.ClickEnds.Get(index)); if value == nil { var zero IGPoint; return zero }; return value.(IGPoint) }(); _ = up
            layer.GDGameLayer_().Abilities.Click(down.GetX() - layer.GetXP(), down.GetY() - layer.GetYP(), up.GetX() - layer.GetXP(), up.GetY() - layer.GetYP())
        }
}


// throws Exception
func (this *GDInstructionState) UpdateScroll(layer IGDGameLayer) {
        if !layer.GDGameLayer_().SceneLayerVisible || layer.IsDestroyed() {
            layer.GDGameLayer_().ScrollView.End()
            return
        }
        var x int = layer.GetXP(); _ = x
        var y int = layer.GetYP(); _ = y
        /* Otherwise - statement - ForEachStmt */
        for i := int(0); i < this.ClickStarts.Size(); i++ {
            var start IGPoint = func() IGPoint { value := any(this.ClickStarts.Get(i)); if value == nil { var zero IGPoint; return zero }; return value.(IGPoint) }(); _ = start
            layer.GDGameLayer_().ScrollView.Drag(0, start.GetX() - x, start.GetY() - y, func() IGPoint { value := any(this.ClickEnds.Get(i)); if value == nil { var zero IGPoint; return zero }; return value.(IGPoint) }().GetY() - y, true)
        }
        if this.PressedPoints.IsEmpty() {
            layer.GDGameLayer_().ScrollView.End()
        }
}


func (this *GDInstructionState) Pinching() bool {
        return this.TouchPoints.Size() == 2
}


func (this *GDInstructionState) PinchCenter(horizontal bool, layer string) float64 {
        if !this.Pinching() {
            return 0.0
        }
        var sum float64 = 0.0; _ = sum
        /* Otherwise - statement - ForEachStmt */
        return sum / 2.0 + float64((func() int { if horizontal { return this.CameraLeft(layer) }; return this.CameraTop(layer) }()))
}


func (this *GDInstructionState) StartedTouches() int {
        return this.TouchStarts.Size()
}


func (this *GDInstructionState) HasPointer(id int) bool {
        return this.TouchPoints.ContainsKey(id)
}


func (this *GDInstructionState) StartedId(index int) int {
        if index < 0 || index >= this.TouchStarts.Size() {
            return -1
        }
        return func() int { value := any(this.TouchStarts.Get(index)); if value == nil { var zero int; return zero }; return value.(int) }()
}


func (this *GDInstructionState) HasTouchEnded() bool {
        return !this.TouchEnds.IsEmpty()
}


func (this *GDInstructionState) Ended(id int) bool {
        return this.TouchEnds.Contains(id)
}


func (this *GDInstructionState) TouchCoordinate(id int, horizontal bool) int {
        if !this.TouchPoints.ContainsKey(id) {
            return 0
        }
        var point IGPoint = Java_CollectionValue[IGPoint](this.TouchPoints.Get(id)); _ = point
        return func() int { if horizontal { return point.GetX() }; return point.GetY() }()
}


func (this *GDInstructionState) DraggingControl(layer IGDGameLayer) bool {
        return this.ControlPointers.ContainsValue(layer)
}


func (this *GDInstructionState) HasViewControl(layer IGDGameLayer) bool {
        return this.ViewControls.Contains(layer)
}


func (this *GDInstructionState) AddViewControl(layer IGDGameLayer) {
        if !this.ViewControls.Contains(layer) {
            this.ViewControls.Add(layer)
        }
}


// throws Exception
func (this *GDInstructionState) ControlInput(id int, point IGPoint, press bool, ended bool) {
        if press {
            this.ControlPointers.Remove(id)
            /* Otherwise - statement - ForEachStmt */
        }
        if this.ControlPointers.ContainsKey(id) {
            var control IGDGameLayer = Java_CollectionValue[IGDGameLayer](this.ControlPointers.Get(id)); _ = control
            control.GDGameLayer_().ViewControl.Input(point.GetX() - control.GetXP(), press)
            this.SliderValues.Put(control, control.GDGameLayer_().ViewControl.Value())
            if ended {
                this.ControlPointers.Remove(id)
            }
        }
}


func (this *GDInstructionState) AddStrokeSurface(layer IGDGameLayer, width int, height int, background int, color int) {
        if width <= 0 || height <= 0 {
            return
        }
        layer.GDGameLayer_().StrokeSurface = NewGDStrokeSurface(width, height)
        layer.GDGameLayer_().StrokeSurface.SetColor(color)
        this.StrokeBackground = 0xff000000 | background
        if !this.StrokeLayers.Contains(layer) {
            this.StrokeLayers.Add(layer)
        }
}


// throws Exception
func (this *GDInstructionState) RenderStroke(source IGDGameLayer, target IGDGameLayer) bool {
        if source.GDGameLayer_().StrokeSurface.Width() == 0 || source == target {
            return false
        }
        var copy_ *GDStrokeSurface = source.GDGameLayer_().StrokeSurface.Snapshot(); _ = copy_
        target.GDGameLayer_().StrokeSurface = copy_
        target.GDGameLayer_().GdObject.SetX(source.GetXP() + source.GDGameLayer_().StrokeSurface.Left())
        target.GDGameLayer_().GdObject.SetY(source.GetYP() + source.GDGameLayer_().StrokeSurface.Top())
        target.GDGameLayer_().GdObject.UpdateSize(copy_.Width(), copy_.Height())
        target.UpdateSize()
        target.UpdatePosition()
        this.StrokeLayers.Remove(target)
        this.StrokeLayers.Add(target)
        return true
}


func (this *GDInstructionState) ForgetStroke(layer IGDGameLayer) {
        if layer.GDGameLayer_().StrokeSurface != GDStrokeSurface_EMPTY {
            this.StrokeLayers.Remove(layer)
        }
}


// throws Exception
func (this *GDInstructionState) StrokePixel(x int, y int) int {
        var color int = this.StrokeBackground; _ = color
        var depth int = Integer_MIN_VALUE; _ = depth
        for i := int(this.StrokeLayers.Size() - 1); i >= 0; i-- {
            var layer IGDGameLayer = func() IGDGameLayer { value := any(this.StrokeLayers.Get(i)); if value == nil { var zero IGDGameLayer; return zero }; return value.(IGDGameLayer) }(); _ = layer
            if layer.IsDestroyed() || layer.GDGameLayer_().StrokeSurface == GDStrokeSurface_EMPTY {
                this.StrokeLayers.Remove(i)
                continue
            }
            if !layer.IsVisible() || !this.LayerVisible(layer.GDGameLayer_().GdObject.GDObject_().GdLayerName) || layer.GetZP() <= depth {
                continue
            }
            var sample int = layer.GDGameLayer_().StrokeSurface.Pixel(x - layer.GetXP(), y - layer.GetYP()); _ = sample
            if (int(uint32(sample) >> (24))) != 0 {
                color = sample
                depth = layer.GetZP()
            }
        }
        return color
}


// throws Exception
func (this *GDInstructionState) Channel_1(function string, x int, y int) int {
        if !this.StrokeLayers.IsEmpty() {
            var component int = func() int { if strings.HasSuffix(function, "Alpha") { return 24 }; return func() int { if strings.HasSuffix(function, "Red") { return 16 }; return func() int { if strings.HasSuffix(function, "Green") { return 8 }; return 0 }() }() }(); _ = component
            return (int(uint32(this.StrokePixel(x, y)) >> (component))) & 255
        }
        if this.DisplayImageUnavailable {
            return 0
        }
        if !this.Sampled || this.SampledX != x || this.SampledY != y {
            var frame any; _ = frame
            if tryControl1, tryResult1 := func() (tryControl1 int, tryResult1 int) {
                defer func() {
                    if recovered := recover(); recovered != nil {
                        unavailable := Java_ToError(recovered)
                        _ = unavailable
                this.DisplayImageUnavailable = true
                tryControl1, tryResult1 = 1, 0; return
                    }
                }()
                var device any = Class_ForName("org.microemu.device.DeviceFactory").GetMethod("getDevice").Invoke(nil); _ = device
                var display any = reflect.TypeOf(device).GetMethod("getDeviceDisplay").Invoke(device); _ = display
                frame = reflect.TypeOf(display).GetMethod("getDisplayImage").Invoke(display)
                return
            }(); tryControl1 == 1 {
                return tryResult1
            }
            var image any = reflect.TypeOf(frame).GetField("image").Get(frame); _ = image
            var data any = reflect.TypeOf(image).GetMethod("getImageData").Invoke(image); _ = data
            var type_ reflect.Type = reflect.TypeOf(data); _ = type_
            if x < 0 || y < 0 || x >= Java_ClassGetField(type_, "width").GetInt(data) || y >= Java_ClassGetField(type_, "height").GetInt(data) {
                return 0
            }
            var pixel int = func() int { value := any(type_.GetMethod("getPixel", Integer_TYPE, Integer_TYPE).Invoke(data, x, y)); if value == nil { var zero int; return zero }; return value.(int) }(); _ = pixel
            var palette any = Java_ClassGetField(type_, "palette").Get(data); _ = palette
            var rgb any = reflect.TypeOf(palette).GetMethod("getRGB", Integer_TYPE).Invoke(palette, pixel); _ = rgb
            var alpha int = func() int { value := any(type_.GetMethod("getAlpha", Integer_TYPE, Integer_TYPE).Invoke(data, x, y)); if value == nil { var zero int; return zero }; return value.(int) }(); _ = alpha
            this.SampledColor = (alpha << 24) | (reflect.TypeOf(rgb).GetField("red").GetInt(rgb) << 16) | (reflect.TypeOf(rgb).GetField("green").GetInt(rgb) << 8) | reflect.TypeOf(rgb).GetField("blue").GetInt(rgb)
            this.SampledX = x
            this.SampledY = y
            this.Sampled = true
        }
        var shift int = func() int { if strings.HasSuffix(function, "Alpha") { return 24 }; return func() int { if strings.HasSuffix(function, "Red") { return 16 }; return func() int { if strings.HasSuffix(function, "Green") { return 8 }; return 0 }() }() }(); _ = shift
        return (int(uint32(this.SampledColor) >> (shift))) & 255
}

// Java overloads of GDInstructionState.channel
func (this *GDInstructionState) Channel(args ...any) any {
    for pass := 0; pass < 2; pass++ {
        if len(args) == 3 && Java_IsArg[string](args[0], pass) && Java_IsArg[int](args[1], pass) && Java_IsArg[int](args[2], pass) {
            return this.Channel_1(Java_Arg[string](args[0]), Java_Arg[int](args[1]), Java_Arg[int](args[2]))
        }
        if len(args) == 5 && Java_IsArg[IGDGlobals](args[0], pass) && Java_IsArg[int](args[1], pass) && Java_IsArg[string](args[2], pass) && Java_IsArg[int](args[3], pass) && Java_IsArg[float64](args[4], pass) {
            this.Channel_2(Java_Arg[IGDGlobals](args[0]), Java_Arg[int](args[1]), Java_Arg[string](args[2]), Java_Arg[int](args[3]), Java_Arg[float64](args[4]))
            return nil
        }
    }
    panic("No Java overload of GDInstructionState.channel for the arguments")
}


func (this *GDInstructionState) AddFieldPath(layer IGDGameLayer, width float64, height float64, minimumLength float64) {
        this.FieldPaths.Put(layer, NewGDFieldPath(width, height, minimumLength))
}


func (this *GDInstructionState) Noise2d(generator string, x float64, y float64) float64 {
        var frequency float64 = Java_CollectionValue[float64](this.NoiseFrequencies.GetOrDefault(generator, 1.0)); _ = frequency
        var persistence float64 = Java_CollectionValue[float64](this.NoisePersistence.GetOrDefault(generator, 0.5)); _ = persistence
        var lacunarity float64 = Java_CollectionValue[float64](this.NoiseLacunarity.GetOrDefault(generator, 2.0)); _ = lacunarity
        var octaves int = Java_CollectionValue[int](this.NoiseOctaves.GetOrDefault(generator, 1)); _ = octaves
        var amplitude float64 = 1.0; _ = amplitude
        var weights float64 = 0.0; _ = weights
        var total float64 = 0.0; _ = total
        for i := int(0); i < octaves; i++ {
            total += amplitude * this.Noise.Value(x * frequency, y * frequency)
            weights += max(amplitude, -(amplitude))
            amplitude *= persistence
            frequency *= lacunarity
        }
        return func() float64 { if weights == 0.0 { return 0.0 }; return total / weights }()
}


func (this *GDInstructionState) SetViewRay(x float64, y float64, z float64, dx float64, dy float64, dz float64) {
        var length float64 = math.Sqrt(float64(dx * dx + dy * dy + dz * dz)); _ = length
        if !(length > 0.0) || !Double_IsFinite(length) {
            panic(errors.New(fmt.Sprint("Invalid view direction")))
        }
        this.RayX = x
        this.RayY = y
        this.RayZ = z
        this.RayDX = dx / length
        this.RayDY = dy / length
        this.RayDZ = dz / length
        this.HasViewRay = true
}


func (this *GDInstructionState) ListenForOrientation(enabled bool) {
        this.OrientationListening = enabled
        if !enabled {
            this.OrientationAvailable = false
            this.OrientationFromDevice = false
            this.Alpha = 0.0
            this.Beta = 0.0
            this.Gamma = 0.0
        }
}


func (this *GDInstructionState) OrientationActive() bool {
        return this.OrientationListening && this.OrientationAvailable
}


func (this *GDInstructionState) OrientationSample(heading float64, pitch float64, roll float64) {
        if !this.OrientationListening || !Double_IsFinite(heading) || !Double_IsFinite(pitch) || !Double_IsFinite(roll) {
            return
        }
        this.OrientationFromDevice = true
        this.Alpha = float64(math.Mod(float64(((float64(math.Mod(float64(heading), float64(360)))) + 360.0)), float64(360)))
        this.Beta = pitch
        this.Gamma = roll
        this.OrientationAvailable = true
}


func (this *GDInstructionState) KeyboardOrientation(elapsed int64) {
        if !this.OrientationListening || this.OrientationFromDevice {
            return
        }
        var spin int = (func() int { if this.Held("E") { return 1 }; return 0 }()) - (func() int { if this.Held("Q") { return 1 }; return 0 }()); _ = spin
        var roll int = (func() int { if this.Held("Right") { return 1 }; return 0 }()) - (func() int { if this.Held("Left") { return 1 }; return 0 }()); _ = roll
        var pitch int = (func() int { if this.Held("Down") { return 1 }; return 0 }()) - (func() int { if this.Held("Up") { return 1 }; return 0 }()); _ = pitch
        if spin != 0 || roll != 0 || pitch != 0 {
            this.OrientationAvailable = true
        }
        this.Alpha = (this.Alpha + 360.0 + spin * min(100, elapsed) * 0.12) % 360
        this.Beta = float64(20 * pitch)
        this.Gamma = float64(20 * roll)
}


func (this *GDInstructionState) OrientationAlpha() float64 {
        return this.Alpha
}


func (this *GDInstructionState) OrientationBeta() float64 {
        return this.Beta
}


func (this *GDInstructionState) OrientationGamma() float64 {
        return this.Gamma
}


func (this *GDInstructionState) ObjectTimer(layer IGDGameLayer, name string) *ObjectTimer {
        if !this.ObjectTimers.ContainsKey(layer.GDGameLayer_().GdObject) {
            this.ObjectTimers.Put(layer.GDGameLayer_().GdObject, NewJavaTypedMap[string, *ObjectTimer]())
        }
        var clocks *JavaTypedMap[string, *ObjectTimer] = Java_CollectionValue[*JavaTypedMap[string, *ObjectTimer]](this.ObjectTimers.Get(layer.GDGameLayer_().GdObject)); _ = clocks
        if !clocks.ContainsKey(name) {
            clocks.Put(name, NewObjectTimer(this.SceneMillis))
        }
        return clocks.Get(name)
}


func (this *GDInstructionState) ResetObjectTimer(layer IGDGameLayer, name string) {
        var clock *ObjectTimer = this.ObjectTimer(layer, name); _ = clock
        clock.Start = this.SceneMillis
        if clock.PausedAt >= 0 {
            clock.PausedAt = clock.Start
        }
}


func (this *GDInstructionState) PauseObjectTimer(layer IGDGameLayer, name string, paused bool) {
        var clock *ObjectTimer = this.ObjectTimer(layer, name); _ = clock
        if paused && clock.PausedAt < 0 {
            clock.PausedAt = this.SceneMillis
        } else if !paused && clock.PausedAt >= 0 {
            clock.Start += this.SceneMillis - clock.PausedAt
            clock.PausedAt = int64(-1)
        }
}


func (this *GDInstructionState) HasObjectTimer(layer IGDGameLayer, name string) bool {
        return this.ObjectTimers.ContainsKey(layer.GDGameLayer_().GdObject) && this.ObjectTimers.Get(layer.GDGameLayer_().GdObject).ContainsKey(name)
}


func (this *GDInstructionState) ObjectTimerPaused(layer IGDGameLayer, name string) bool {
        return this.HasObjectTimer(layer, name) && this.ObjectTimers.Get(layer.GDGameLayer_().GdObject).Get(name).PausedAt >= 0
}


func (this *GDInstructionState) ObjectTimerReached(layer IGDGameLayer, name string, seconds float64) bool {
        if !this.HasObjectTimer(layer, name) {
            this.ResetObjectTimer(layer, name)
            return false
        }
        return this.ObjectSeconds(layer, name) >= seconds
}


func (this *GDInstructionState) ReadObjectTimer(layer IGDGameLayer, name string) float64 {
        return func() float64 { if this.HasObjectTimer(layer, name) { return this.ObjectSeconds(layer, name) }; return 0.0 }()
}


func (this *GDInstructionState) RemoveObjectTimer(layer IGDGameLayer, name string) {
        if this.ObjectTimers.ContainsKey(layer.GDGameLayer_().GdObject) {
            this.ObjectTimers.Get(layer.GDGameLayer_().GdObject).Remove(name)
        }
}


func (this *GDInstructionState) ObjectSeconds(layer IGDGameLayer, name string) float64 {
        return float64(this.ObjectTimer(layer, name).Elapsed(this.SceneMillis)) * 0.001
}


func (this *GDInstructionState) SceneTime() int64 {
        return this.SceneMillis
}


func (this *GDInstructionState) CursorMoving(x int, y int) bool {
        if this.CursorSampleFrame != this.FrameIndexField {
            this.CursorSampleFrame = this.FrameIndexField
            this.MovedCursor = this.CursorX != x || this.CursorY != y
            this.CursorX = x
            this.CursorY = y
            if this.MovedCursor {
                this.LastCursorMotion = this.SceneMillis
            }
        }
        return this.MovedCursor
}


func (this *GDInstructionState) CursorStill(x int, y int, seconds float64) bool {
        return !this.CursorMoving(x, y) && float64(this.SceneMillis - this.LastCursorMotion) >= seconds * 1000.0
}


// synchronized
func (this *GDInstructionState) AfterSeconds_1(seconds float64, action Runnable) {
        this.Deferred.Add(NewDeferredCall(this.SceneMillis + max(0, int64(math.Floor(float64(seconds * 1000.0) + 0.5))), action))
}

// Java overloads of GDInstructionState.afterSeconds
func (this *GDInstructionState) AfterSeconds(args ...any) {
    for pass := 0; pass < 2; pass++ {
        if len(args) == 2 && Java_IsArg[float64](args[0], pass) && Java_IsArg[Runnable](args[1], pass) {
            this.AfterSeconds_1(Java_Arg[float64](args[0]), Java_Arg[Runnable](args[1]))
            return
        }
        if len(args) == 2 && Java_IsArg[float64](args[0], pass) && Java_IsArg[IGDNode](args[1], pass) {
            this.AfterSeconds_2(Java_Arg[float64](args[0]), Java_Arg[IGDNode](args[1]))
            return
        }
    }
    panic("No Java overload of GDInstructionState.afterSeconds for the arguments")
}


func (this *GDInstructionState) AfterSeconds_2(seconds float64, action IGDNode) {
        this.AfterSeconds(seconds, NewGDInstructionState_Anonymous1(this, action))
}


func (this *GDInstructionState) ResumeDueCalls() {
        var ready *ArrayList; _ = ready
        { // synchronized (this)
            if this.Deferred.IsEmpty() {
                return
            }
            ready = NewArrayList()
            for i := int(0); i < this.Deferred.Size();  {
                if func() *DeferredCall { value := any(this.Deferred.Get(i)); if value == nil { var zero *DeferredCall; return zero }; return value.(*DeferredCall) }().Due <= this.SceneMillis {
                    ready.Add(this.Deferred.Remove(i))
                } else {
                    i++
                }
            }
        }
        /* Otherwise - statement - ForEachStmt */
}


func (this *GDInstructionState) RemoveTimer(timer string) {
        this.TimerStarts.Remove(timer)
        this.PausedTimers.Remove(timer)
}


func (this *GDInstructionState) TimerPaused(timer string) bool {
        return this.PausedTimers.ContainsKey(timer)
}


func (this *GDInstructionState) PauseTimer(timer string, paused bool) {
        if paused {
            this.PausedTimers.PutIfAbsent(timer, this.SceneMillis)
        } else if this.PausedTimers.ContainsKey(timer) {
            var duration int64 = this.SceneMillis - this.PausedTimers.Remove(timer); _ = duration
            this.TimerStarts.Put(timer, this.TimerStarts.GetOrDefault(timer, 0) + duration)
        }
}


func (this *GDInstructionState) ResetTimer(timer string) {
        this.PausedTimers.Remove(timer)
        this.TimerStarts.Put(timer, this.SceneMillis)
}


func (this *GDInstructionState) RepeatEvery(timer string, interval float64) bool {
        this.TimerStarts.PutIfAbsent(timer, this.SceneMillis)
        if this.TimerSeconds(timer) < interval {
            return false
        }
        this.ResetTimer(timer)
        return true
}


func (this *GDInstructionState) TimerSeconds(timer string) float64 {
        return (this.PausedTimers.GetOrDefault(timer, this.SceneMillis) - this.TimerStarts.GetOrDefault(timer, 0)) * 0.001
}


func (this *GDInstructionState) RecordFrame(now int64) {
        if !this.FrameTimes.IsEmpty() && now < this.FrameTimes.GetLast() {
            this.FrameTimes.Clear()
        }
        var duration int64 = func() int64 { if this.FrameTimes.IsEmpty() { return 0 }; return now - this.FrameTimes.GetFirst() }(); _ = duration
        if duration > 0 {
            this.FramesPerSecond = float64(this.FrameTimes.Size()) * 1000.0 / float64(duration)
        }
        for !this.FrameTimes.IsEmpty() && this.FrameTimes.GetFirst() < now - 1000 {
            this.FrameTimes.RemoveFirst()
        }
        this.FrameTimes.AddLast(now)
}


func (this *GDInstructionState) FrameRate() float64 {
        return this.FramesPerSecond
}


// throws Exception
func (this *GDInstructionState) ShowFrameRate(labels IBasicArrayList, prefix string, decimals int) {
        var factor float64 = math.Pow(float64(10), float64(max(0, decimals))); _ = factor
        var rounded float64 = int64(math.Floor(float64(this.FramesPerSecond * factor) + 0.5)) / factor; _ = rounded
        var value string = func() string { if decimals <= 0 { return fmt.Sprint(int64(rounded)) }; return fmt.Sprint(rounded) }(); _ = value
        if decimals > 0 && strings.Index(value, string('.')) >= 0 {
            for len(value) - strings.Index(value, string('.')) - 1 < decimals {
                value += "0"
            }
        }
        var text string = prefix + value; _ = text
        for i := int(0); i < labels.Size(); i++ {
            var label IGDGameLayer = func() IGDGameLayer { value := any(labels.Get(i)); if value == nil { var zero IGDGameLayer; return zero }; return value.(IGDGameLayer) }(); _ = label
            if !(text == label.Text()) {
                label.SetText(text)
            }
        }
}


func (this *GDInstructionState) FrameIndex() int64 {
        return this.FrameIndexField
}


func (this *GDInstructionState) BeginFrame_1(elapsed int64) int64 {
        return this.BeginFrame(elapsed, 0)
}

// Java overloads of GDInstructionState.beginFrame
func (this *GDInstructionState) BeginFrame(args ...any) int64 {
    for pass := 0; pass < 2; pass++ {
        if len(args) == 1 && Java_IsArg[int64](args[0], pass) {
            return this.BeginFrame_1(Java_Arg[int64](args[0]))
        }
        if len(args) == 2 && Java_IsArg[int64](args[0], pass) && Java_IsArg[int](args[1], pass) {
            return this.BeginFrame_2(Java_Arg[int64](args[0]), Java_Arg[int](args[1]))
        }
    }
    panic("No Java overload of GDInstructionState.beginFrame for the arguments")
}


func (this *GDInstructionState) BeginFrame_2(elapsed int64, minimumFPS int) int64 {
        this.FrameIndexField++
        this.DialogueDelta = max(0, min(elapsed, 100)) / 1000.0
        /* Otherwise - statement - ForEachStmt */
        this.Sampled = false
        this.LayerDeltas.Clear()
        var bounded float64 = func() float64 { if minimumFPS > 0 { return min(float64(elapsed), 1000.0 / float64(minimumFPS)) }; return elapsed }(); _ = bounded
        var scaled float64 = bounded * this.TimeScale + this.SceneRemainder; _ = scaled
        var delta int64 = int64(scaled); _ = delta
        this.SceneRemainder = scaled - float64(delta)
        this.SceneMillis += delta
        this.Vibration.Advance(elapsed)
        GDInstructionState_OrientationSource.Update(this, this.OrientationListening)
        this.KeyboardOrientation(elapsed)
        return delta
}


func (this *GDInstructionState) LayerDelta(layer string, elapsed int64) int64 {
        if !this.LayerTimeScale.ContainsKey(layer) {
            return elapsed
        }
        if !this.LayerDeltas.ContainsKey(layer) {
            var scaled float64 = elapsed * this.LayerTimeScale.Get(layer) + this.LayerRemainders.GetOrDefault(layer, 0.0); _ = scaled
            var delta int64 = int64(scaled); _ = delta
            this.LayerRemainders.Put(layer, scaled - float64(delta))
            this.LayerDeltas.Put(layer, delta)
        }
        return this.LayerDeltas.Get(layer)
}


func (this *GDInstructionState) Open() {
        GDPointer_GetInstance().WatchButtons()
        this.SceneStarted = !this.Opened
        this.Resumed = this.Opened
        this.Opened = true
}


func (this *GDInstructionState) Flash(layer IGDGameLayer, behavior string, kind string, period float64) *GDFlash {
        if !this.Flashes.ContainsKey(layer) {
            this.Flashes.Put(layer, NewHashMap())
        }
        var group *JavaTypedMap[string, *GDFlash] = Java_CollectionValue[*JavaTypedMap[string, *GDFlash]](this.Flashes.Get(layer)); _ = group
        if !group.ContainsKey(behavior) {
            group.Put(behavior, NewGDFlash(kind, period))
        }
        return group.Get(behavior)
}


// throws Exception
func (this *GDInstructionState) UpdateFlash(layer IGDGameLayer, behavior string, kind string, period float64, delta int64) {
        this.Flash(layer, behavior, kind, period).Step(layer, this, delta)
}


// throws Exception
func (this *GDInstructionState) ChildKeys(scene IGDSceneGlobals, path string) []string {
        return this.Variables.ChildKeys(scene, path)
}


// throws Exception
func (this *GDInstructionState) BindNestedChild(scene IGDSceneGlobals, path string, key string, keyVariable string, valueVariable string) bool {
        return this.BindChild(scene, this.Variables.Get(scene, path), key, keyVariable, valueVariable)
}


// throws Exception
func (this *GDInstructionState) StructureKeys(structure any, declared []string) []string {
        return this.Variables.StructureKeys(structure, declared)
}


// throws Exception
func (this *GDInstructionState) ChildCount(scene IGDSceneGlobals, name string) int {
        return this.Variables.Count(scene, name)
}


// throws Exception
func (this *GDInstructionState) BindArrayChild(scene IGDSceneGlobals, name string, index int, keyVariable string, valueVariable string) bool {
        var children any = this.Variables.Get(scene, name); _ = children
        var key string = fmt.Sprint(index); _ = key
        if !this.Variables.Has(children, key) {
            return false
        }
        if !(len(keyVariable) == 0) {
            this.Variables.Set(scene, keyVariable, index)
        }
        if !(len(valueVariable) == 0) {
            this.Variables.Set(scene, valueVariable, this.Variables.Get(children, key))
        }
        return true
}


// throws Exception
func (this *GDInstructionState) BindChild(scene IGDSceneGlobals, structure any, key string, keyVariable string, valueVariable string) bool {
        if !this.Variables.Has(structure, key) {
            return false
        }
        this.Variables.Set(scene, keyVariable, key)
        this.Variables.Set(scene, valueVariable, this.Variables.Get(structure, key))
        return true
}


func (this *GDInstructionState) HasPhysics() bool {
        return !this.Worlds.IsEmpty()
}


func (this *GDInstructionState) JointConnector(marker IGDGameLayer) *GDJointConnector {
        if !this.JointConnectors.ContainsKey(marker) {
            this.JointConnectors.Put(marker, NewGDJointConnector())
        }
        return this.JointConnectors.Get(marker)
}


// throws Exception
func (this *GDInstructionState) PlaceExternalLayout(scene IGDSceneGlobals, game IGDGlobals, layout IGDNode, x string, y string) {
        var priorX int = this.ExternalX; _ = priorX
        var priorY int = this.ExternalY; _ = priorY
        if tryControl1 := func() (tryControl1 int) {
            defer func() {
            this.ExternalX = priorX
            this.ExternalY = priorY
            }()
            this.ExternalX = int(int64(math.Floor(float64(this.ReadDecimal(scene, game, x)) + 0.5)))
            this.ExternalY = int(int64(math.Floor(float64(this.ReadDecimal(scene, game, y)) + 0.5)))
            layout.Process()
            return
        }(); tryControl1 == 1 {
            return
        }
}


func (this *GDInstructionState) OffsetExternalObject(anyType IGDObject) {
        anyType.SetX(anyType.X() + this.ExternalX)
        anyType.SetY(anyType.Y() + this.ExternalY)
}


func (this *GDInstructionState) Physics() *GDPhysicsWorld {
        if this.Worlds.IsEmpty() {
            this.Worlds.Add(NewGDPhysicsWorld())
        }
        return func() *GDPhysicsWorld { value := any(this.Worlds.Get(0)); if value == nil { var zero *GDPhysicsWorld; return zero }; return value.(*GDPhysicsWorld) }()
}


func (this *GDInstructionState) PhysicsCoordinate(layer IGDGameLayer, point IGPoint, horizontal bool) float64 {
        var pixel int = func() int { if horizontal { return point.GetX() }; return point.GetY() }(); _ = pixel
        var origin int = func() int { if horizontal { return layer.GDGameLayer_().ViewOriginX }; return layer.GDGameLayer_().ViewOriginY }(); _ = origin
        if layer.GDGameLayer_().ViewZoom == 1.0 {
            return float64(origin + pixel)
        }
        var util *GDUtil = GDUtil_GetInstance(); _ = util
        var center float64 = float64((func() int { if horizontal { return util.SceneWindowWidth() }; return util.SceneWindowHeight() }())) * 0.5; _ = center
        return float64(origin) + center + (float64(pixel) - center) / layer.GDGameLayer_().ViewZoom
}


func (this *GDInstructionState) PhysicsPress(layer IGDGameLayer) int {
        /* Otherwise - statement - ForEachStmt */
        return GDInstructionState_NO_PHYSICS_POINTER
}


func (this *GDInstructionState) PhysicsHeld(id int) bool {
        return this.TouchPoints.ContainsKey(id)
}


func (this *GDInstructionState) PhysicsPointer(layer IGDGameLayer, id int, start bool, horizontal bool) float64 {
        return this.PhysicsCoordinate(layer, func() any { if start { return this.PressedPoints.Get(id) }; return this.TouchPoints.Get(id) }(), horizontal)
}


func (this *GDInstructionState) PointerReleased(button string) bool {
        var code int = func() int { if strings.EqualFold("Right", button) { return 3 }; return func() int { if strings.EqualFold("Middle", button) { return 2 }; return 1 }() }(); _ = code
        return this.HasTouchEnded() && this.PressedButton == code
}


func GDInstructionState_FollowAxis(current float64, desired float64, rate float64, elapsed int64) float64 {
        var speed float64 = max(0, min(1.0, rate)); _ = speed
        return desired + (current - desired) * math.Pow(float64(1.0 - speed), float64(float64(elapsed) * 0.001))
}


// throws Exception
func (this *GDInstructionState) WorldImage(resource string) []*GDWorldImage {
        if !this.WorldImages.ContainsKey(resource) {
            this.WorldImages.Put(resource, []*GDWorldImage{NewGDWorldImage(resource)})
        }
        return this.WorldImages.Get(resource)
}


// throws Exception
func (this *GDInstructionState) SpriteEffect(layer IGDGameLayer, resource string, name string, type_ string, size float64, color string) {
        var base []*GDWorldImage = this.WorldImage(resource); _ = base
        if !strings.EqualFold(this.Effects(layer).GetOrDefault(name, "false"), "true") {
            layer.GDGameLayer_().WorldImage = base
            return
        }
        var key string = resource + "/" + type_ + "/" + fmt.Sprint(size) + "/" + color; _ = key
        if !this.WorldImages.ContainsKey(key) {
            this.WorldImages.Put(key, []*GDWorldImage{base[0].Filter(type_, int(int64(math.Floor(float64(size) + 0.5))), GDInstruction_TintColor(color))})
        }
        layer.GDGameLayer_().WorldImage = this.WorldImages.Get(key)
}


func (this *GDInstructionState) LimitFollow(layer string, left int, top int, right int, bottom int, width int, height int) {
        if !this.FollowLimits.ContainsKey(layer) {
            this.FollowLimits.Put(layer, make([]int, 7))
        }
        var limits []int = Java_CollectionValue[[]int](this.FollowLimits.Get(layer)); _ = limits
        limits[0] = left
        limits[1] = top
        limits[2] = right
        limits[3] = bottom
        limits[4] = width
        limits[5] = height
        limits[6] = int(this.FrameIndexField)
}


func (this *GDInstructionState) ProjectedOrigin(layer string, horizontal bool) int {
        if !this.FollowedViews.ContainsKey(layer) {
            return 0
        }
        return func() int { if horizontal { return this.CameraLeft(layer) }; return this.CameraTop(layer) }()
}


// throws Exception
func (this *GDInstructionState) Follow(layers IBasicArrayList, halfWidth int, halfHeight int, elapsed int64, horizontal bool, vertical bool, offsetX float64, offsetY float64, left float64, right float64, up float64, down float64) {
        if layers.Size() == 0 {
            return
        }
        var target IGDGameLayer = func() IGDGameLayer { value := any(layers.Get(0)); if value == nil { var zero IGDGameLayer; return zero }; return value.(IGDGameLayer) }(); _ = target
        var name string = target.GDGameLayer_().GdObject.GDObject_().GdLayerName; _ = name
        var x float64 = func() float64 { if horizontal { return float64(target.GDGameLayer_().GdObject.CenterX()) + offsetX - float64(halfWidth) }; return 0.0 }(); _ = x
        var y float64 = func() float64 { if vertical { return float64(target.GDGameLayer_().GdObject.CenterY()) + offsetY - float64(halfHeight) }; return 0.0 }(); _ = y
        if !this.FollowedViews.ContainsKey(name) {
            this.FollowedViews.Put(name, []float64{x, y})
        }
        var view []float64 = Java_CollectionValue[[]float64](this.FollowedViews.Get(name)); _ = view
        view[0] = GDInstructionState_FollowAxis(view[0], x, func() float64 { if view[0] > x { return left }; return right }(), elapsed)
        view[1] = GDInstructionState_FollowAxis(view[1], y, func() float64 { if view[1] > y { return up }; return down }(), elapsed)
        if this.FollowLimits.ContainsKey(name) && int(this.FollowLimits.Get(name)[6]) == int(this.FrameIndexField) {
            var limits []int = Java_CollectionValue[[]int](this.FollowLimits.Get(name)); _ = limits
            view[0] = float64(GDInstruction_Clamp(int(int64(math.Floor(float64(view[0]) + 0.5))), limits[0], limits[2], limits[4]))
            view[1] = float64(GDInstruction_Clamp(int(int64(math.Floor(float64(view[1]) + 0.5))), limits[1], limits[3], limits[5]))
        }
        this.ProjectView(name, int(int64(math.Floor(float64(view[0]) + 0.5))), int(int64(math.Floor(float64(view[1]) + 0.5))))
}


func (this *GDInstructionState) EaseView(name string, left float64, top float64, targetZoom float64, ratio float64) {
        this.GroupCamera = true
        if !this.FollowedViews.ContainsKey(name) {
            this.FollowedViews.Put(name, []float64{float64(this.CameraLeft(name)), float64(this.CameraTop(name))})
        }
        var view []float64 = Java_CollectionValue[[]float64](this.FollowedViews.Get(name)); _ = view
        view[0] += (left - view[0]) * ratio
        view[1] += (top - view[1]) * ratio
        this.ProjectView(name, int(int64(math.Floor(float64(view[0]) + 0.5))), int(int64(math.Floor(float64(view[1]) + 0.5))))
        var zoom float64 = this.CameraZoom(name); _ = zoom
        this.SetCameraZoom(name, zoom + (targetZoom - zoom) * ratio)
}


func (this *GDInstructionState) CenterWorldView(name string, x int, y int) {
        if !this.FollowedViews.ContainsKey(name) {
            this.FollowedViews.Put(name, make([]float64, 2))
        }
        var view []float64 = Java_CollectionValue[[]float64](this.FollowedViews.Get(name)); _ = view
        view[0] = float64(x)
        view[1] = float64(y)
        this.ProjectView(name, x, y)
}


func (this *GDInstructionState) ProjectView(name string, originX int, originY int) {
        this.CameraX.Put(name, originX)
        this.CameraY.Put(name, originY)
        for index := int(0); index < this.LayerManager.GetSize(); index++ {
            if func() bool { _, ok := any(this.LayerManager.GetLayerAt(index)).(IGDGameLayer); return ok }() {
                var item IGDGameLayer = func() IGDGameLayer { value := any(this.LayerManager.GetLayerAt(index)); if value == nil { var zero IGDGameLayer; return zero }; return value.(IGDGameLayer) }(); _ = item
                if (name == item.GDGameLayer_().GdObject.GDObject_().GdLayerName) {
                    item.GDGameLayer_().ViewOriginX = originX
                    item.GDGameLayer_().ViewOriginY = originY
                    if this.DungeonLayers.Contains(name) {
                        item.GDGameLayer_().ViewZoom = this.CameraZoom(name)
                    }
                }
            }
        }
}


func (this *GDInstructionState) Reset() {
        this.FrameIndexField++
        this.TouchSticks.Clear()
        this.InitialDepthChecked = false
        this.InitialDepthPending = false
        this.SelectorStart = int64(-1)
        this.Quests.Reset()
        this.Orbits.Clear()
        this.SceneFractions.Clear()
        this.Attachments.Clear()
        this.Oscillations.Clear()
        this.ObjectSwipe.Enabled = false
        this.ObjectSwipe.Active = false
        this.ObjectSwipe.EndFrame = int64(-1)
        this.Attracted.Clear()
        this.Swipe.Enabled = false
        this.Swipe.Active = false
        this.Swipe.EndFrame = int64(-1)
        this.Swipe.Start = 0
        this.Swipe.End = 0
        this.Swipe.LastX = 0
        this.Swipe.X = this.Swipe.LastX
        this.Swipe.LastY = 0
        this.Swipe.Y = this.Swipe.LastY
        this.Swipe.Layer = ""
        this.GroupCamera = false
        this.FollowedViews.Clear()
        this.FollowLimits.Clear()
        this.WorldImages.Clear()
        this.Noise.SetSeed(0)
        this.NoiseFrequencies.Clear()
        this.NoiseOctaves.Clear()
        this.FieldPaths.Clear()
        this.StrokeLayers.Clear()
        this.NoisePersistence.Clear()
        this.NoiseLacunarity.Clear()
        this.CameraPitch = 0.0
        this.CameraYaw = 0.0
        this.HasViewRay = false
        this.Switches.Clear()
        this.PreviousSwitches.Clear()
        this.SelectedTool = "None"
        this.Shadows.Clear()
        this.PanelControls.Reset()
        this.JoystickPads.Clear()
        this.StickAngles.Clear()
        this.EventForces.Reset()
        this.SliderValues.Clear()
        this.SliderMaximum.Clear()
        this.ControlPointers.Clear()
        this.ViewControls.Clear()
        this.Sampled = false
        this.DisabledBehaviors.Clear()
        this.Lights.Reset()
        this.TopDown.Reset()
        this.RoomCamera.Reset()
        this.UnitSelection.Reset()
        this.SliderNumbers.Clear()
        this.Paths.Clear()
        this.Navigation.Clear()
        this.SpritePoints.Clear()
        this.Reflections.Clear()
        this.ReleasedGroups.Clear()
        this.Stacks.Clear()
        this.Dialogs.Clear()
        this.BombCandidates.Clear()
        this.FlipNames.Clear()
        this.Flashes.Clear()
        this.Platforms.Reset()
        this.Hedgehog.Reset()
        this.Worlds.Clear()
        this.Generation++
        this.Opened = false
        this.Resumed = false
        this.TouchStarted = false
        this.TouchStarts.Clear()
        this.TouchEnds.Clear()
        this.DroppedField.Clear()
        this.EventNumbers.Clear()
        this.ClickStarts.Clear()
        this.ClickEnds.Clear()
        this.ClickedObject = ""
        this.TimeScale = 1.0
        this.Drags.Clear()
        this.DragOrigins.Clear()
        this.DragReturns.Clear()
        this.CancelledDrags.Clear()
        this.TouchPoints.Clear()
        this.RelativePointer.Reset()
        this.Down.Clear()
        this.HeldEvents.Clear()
        this.Pressed.Clear()
        this.Released.Clear()
        this.ReleasedControllers.Clear()
        this.ControllerPresses.Clear()
        this.ControllerReleases.Clear()
        this.HeldButtons.Clear()
        this.ControllerDown.Clear()
        this.SceneStarted = false
        /* Otherwise - statement - ForEachStmt */
        this.OriginalColors.Clear()
        this.EffectsField.Clear()
        this.CameraZooms.Clear()
        this.DungeonLayers.Clear()
        this.LayersVisible.Clear()
        this.Spawners.Clear()
        this.LinkMotion.Clear()
        this.CameraAngles.Clear()
        this.CameraX.Clear()
        this.CameraY.Clear()
        this.Tweens.Clear()
        this.LayerTimeScale.Clear()
        this.LayerDeltas.Clear()
        this.LayerRemainders.Clear()
        this.SceneRemainder = 0.0
        this.ListenForOrientation(false)
        this.Saves.Clear()
        this.Flock.Clear()
        this.TitleClicks.Clear()
        this.Vibration.Stop()
        this.SceneMillis = 0
        this.JointConnectors.Clear()
        this.CursorSampleFrame = int64(-1)
        this.LastCursorMotion = 0
        this.CursorX = 0
        this.CursorY = 0
        this.FrameTimes.Clear()
        this.FramesPerSecond = 0.0
        { // synchronized (this)
            this.Deferred.Clear()
        }
        this.TimerStarts.Clear()
        this.PausedTimers.Clear()
        this.PressedPoints.Clear()
        this.ObjectTimers.Clear()
        this.Storage.Clear()
        this.Fades.Clear()
        this.Responses.Clear()
        this.Variables.Reset()
}


func (this *GDInstructionState) PolledLetterMask() int {
        return this.PolledLetters
}


func (this *GDInstructionState) LastPressedKey() string {
        this.PolledLetters = (1 << 26) - 1
        if !this.KeySeen {
            return ""
        }
        if this.LastPressedCode == Canvas_UP {
            return "Up"
        }
        if this.LastPressedCode == Canvas_DOWN {
            return "Down"
        }
        if this.LastPressedCode == Canvas_LEFT {
            return "Left"
        }
        if this.LastPressedCode == Canvas_RIGHT {
            return "Right"
        }
        if this.LastPressedCode == 32 {
            return "Space"
        }
        if ABToGBUtil_GetInstance().AbCanvas != nil {
            if tryControl1, tryResult1 := func() (tryControl1 int, tryResult1 string) {
                defer func() {
                    if recovered := recover(); recovered != nil {
                        unmapped := Java_ToError(recovered)
                        _ = unmapped
                    }
                }()
                tryControl1, tryResult1 = 1, ABToGBUtil_GetInstance().AbCanvas.GetKeyName(this.LastPressedCode); return
                return
            }(); tryControl1 == 1 {
                return tryResult1
            }
        }
        return fmt.Sprint(rune(this.LastPressedCode))
}


func (this *GDInstructionState) GamepadButtonState(player int, controller string, layout string, button string, id int, held bool) {
        if held {
            this.GamepadButton(player, controller, layout, button, id)
        } else if this.ControllerDown.ContainsKey(player) && this.ControllerDown.Get(player).Remove(id) {
            this.ReleasedControllers.Add(player)
            this.HeldButtons.Get(player).Remove(button)
            if !this.ControllerReleases.ContainsKey(player) {
                this.ControllerReleases.Put(player, NewHashSet())
            }
            this.ControllerReleases.Get(player).Add(button)
        }
}


func (this *GDInstructionState) GamepadCount() int {
        return this.ControllerNames.Size()
}


func (this *GDInstructionState) ButtonHeld(player int, button string) bool {
        return this.HeldButtons.ContainsKey(player) && (func() any { if (len(button) == 0) { return !this.HeldButtons.Get(player).IsEmpty() }; return this.HeldButtons.Get(player).Contains(button) }())
}


func (this *GDInstructionState) ButtonReleased(player int, button string) bool {
        return this.ControllerReleases.ContainsKey(player) && this.ControllerReleases.Get(player).Contains(button)
}


func (this *GDInstructionState) Stick_1(player int, name string, angle bool) float64 {
        var x float64 = float64(this.AxisValue(player, name, "Horizontal")); _ = x
        var y float64 = float64(this.AxisValue(player, name, "Vertical")); _ = y
        return func() float64 { if angle { return (float64(math.Atan2(float64(y), float64(x))) * 180 / math.Pi) }; return min(1.0, math.Sqrt(float64(x * x + y * y))) }()
}

// Java overloads of GDInstructionState.stick
func (this *GDInstructionState) Stick(args ...any) any {
    for pass := 0; pass < 2; pass++ {
        if len(args) == 3 && Java_IsArg[int](args[0], pass) && Java_IsArg[string](args[1], pass) && Java_IsArg[bool](args[2], pass) {
            return this.Stick_1(Java_Arg[int](args[0]), Java_Arg[string](args[1]), Java_Arg[bool](args[2]))
        }
        if len(args) == 2 && Java_IsArg[IGDGameLayer](args[0], pass) && Java_IsArg[IGDGameLayer](args[1], pass) {
            this.Stick_2(Java_Arg[IGDGameLayer](args[0]), Java_Arg[IGDGameLayer](args[1]))
            return nil
        }
    }
    panic("No Java overload of GDInstructionState.stick for the arguments")
}


func (this *GDInstructionState) AnyGamepadButtonReleased(player int) bool {
        return this.ReleasedControllers.Contains(player)
}


func (this *GDInstructionState) GamepadJustPressed(player int, button string) bool {
        return this.ControllerPresses.ContainsKey(player) && this.ControllerPresses.Get(player).Contains(button)
}


func (this *GDInstructionState) GamepadButton_1(player int, controller string, layout string, button string, id int) {
        this.GamepadButton(player, controller, layout, button)
        this.LastButtonIds.Put(player, id)
        if !this.ControllerDown.ContainsKey(player) {
            this.ControllerDown.Put(player, NewHashSet())
        }
        if this.ControllerDown.Get(player).Add(id) {
            if !this.HeldButtons.ContainsKey(player) {
                this.HeldButtons.Put(player, NewHashSet())
            }
            this.HeldButtons.Get(player).Add(button)
            if !this.ControllerPresses.ContainsKey(player) {
                this.ControllerPresses.Put(player, NewHashSet())
            }
            this.ControllerPresses.Get(player).Add(button)
        }
}

// Java overloads of GDInstructionState.gamepadButton
func (this *GDInstructionState) GamepadButton(args ...any) {
    for pass := 0; pass < 2; pass++ {
        if len(args) == 5 && Java_IsArg[int](args[0], pass) && Java_IsArg[string](args[1], pass) && Java_IsArg[string](args[2], pass) && Java_IsArg[string](args[3], pass) && Java_IsArg[int](args[4], pass) {
            this.GamepadButton_1(Java_Arg[int](args[0]), Java_Arg[string](args[1]), Java_Arg[string](args[2]), Java_Arg[string](args[3]), Java_Arg[int](args[4]))
            return
        }
        if len(args) == 4 && Java_IsArg[int](args[0], pass) && Java_IsArg[string](args[1], pass) && Java_IsArg[string](args[2], pass) && Java_IsArg[string](args[3], pass) {
            this.GamepadButton_2(Java_Arg[int](args[0]), Java_Arg[string](args[1]), Java_Arg[string](args[2]), Java_Arg[string](args[3]))
            return
        }
    }
    panic("No Java overload of GDInstructionState.gamepadButton for the arguments")
}


func (this *GDInstructionState) LastButtonId(player int) int {
        return this.LastButtonIds.GetOrDefault(player, -1)
}


func (this *GDInstructionState) GamepadStick(player int, controller string, right bool, x float32, y float32) {
        this.ControllerNames.Put(player, controller)
        if !this.StickPositions.ContainsKey(player) {
            this.StickPositions.Put(player, make([]float32, 4))
        }
        var axes []float32 = Java_CollectionValue[[]float32](this.StickPositions.Get(player)); _ = axes
        var index int = func() int { if right { return 2 }; return 0 }(); _ = index
        axes[index] = max(-1, min(1.0, x))
        axes[index + 1] = max(-1, min(1.0, y))
}


func (this *GDInstructionState) AxisValue(player int, stick string, direction string) float32 {
        if !this.StickPositions.ContainsKey(player) {
            return 0.0
        }
        var axes []float32 = Java_CollectionValue[[]float32](this.StickPositions.Get(player)); _ = axes
        var index int = func() int { if strings.EqualFold("right", stick) { return 2 }; return 0 }(); _ = index
        if strings.EqualFold("horizontal", direction) {
            return axes[index]
        }
        if strings.EqualFold("vertical", direction) {
            return axes[index + 1]
        }
        if strings.EqualFold("left", direction) {
            return max(0.0, -axes[index])
        }
        if strings.EqualFold("right", direction) {
            return max(0.0, axes[index])
        }
        if strings.EqualFold("up", direction) {
            return max(0.0, -axes[index + 1])
        }
        if strings.EqualFold("down", direction) {
            return max(0.0, axes[index + 1])
        }
        return 0.0
}


func (this *GDInstructionState) GamepadButton_2(player int, controller string, layout string, button string) {
        this.ControllerNames.Put(player, controller)
        if !this.ControllerButtons.ContainsKey(player) {
            this.ControllerButtons.Put(player, NewHashMap())
        }
        this.ControllerButtons.Get(player).Put(layout, button)
}


func (this *GDInstructionState) DisconnectGamepad(player int) {
        this.LastButtonIds.Remove(player)
        this.ControllerDown.Remove(player)
        this.ControllerPresses.Remove(player)
        this.ControllerReleases.Remove(player)
        this.HeldButtons.Remove(player)
        this.ReleasedControllers.Remove(player)
        this.StickPositions.Remove(player)
        this.ControllerNames.Remove(player)
        this.ControllerButtons.Remove(player)
}


func (this *GDInstructionState) GamepadType(player int) string {
        return this.ControllerNames.GetOrDefault(player, "")
}


func (this *GDInstructionState) LastGamepadButton(player int, layout string) string {
        if !this.ControllerButtons.ContainsKey(player) {
            return ""
        }
        return this.ControllerButtons.Get(player).GetOrDefault(layout, "")
}


func (this *GDInstructionState) UpdateTextEntries(entries IBasicArrayList) {
        for index := int(0); index < entries.Size(); index++ {
            var entry IGDGameLayer = func() IGDGameLayer { value := any(entries.Get(index)); if value == nil { var zero IGDGameLayer; return zero }; return value.(IGDGameLayer) }(); _ = entry
            if !entry.GDGameLayer_().TextEntryActive {
                entry.GDGameLayer_().TextEntryActive = true
                entry.GDGameLayer_().TextEntryValue = ""
                continue
            }
            /* Otherwise - statement - ForEachStmt */
        }
}


func (this *GDInstructionState) Key(code int, held bool) {
        if held {
            if this.Down.Add(code) {
                this.Pressed.Add(code)
                this.LastPressedCode = code
                this.KeySeen = true
            }
        } else {
            if this.Down.Remove(code) {
                this.Released.Add(code)
            }
        }
}


func (this *GDInstructionState) JustPressed(name string) bool {
        return this.HasKey(this.Pressed, name)
}


func (this *GDInstructionState) Held(name string) bool {
        return this.HasKey(this.Down, name)
}


func (this *GDInstructionState) AnyKeyPressed() bool {
        return !this.Down.IsEmpty()
}


func (this *GDInstructionState) AnyKeyReleased() bool {
        return !this.Released.IsEmpty()
}


func (this *GDInstructionState) JustReleased(name string) bool {
        return this.HasKey(this.Released, name)
}


func (this *GDInstructionState) PollsPhysicalKey(code int) bool {
        return (code == 32 && this.PollsSpace) || (code == 17 && this.PollsControl)
}


func (this *GDInstructionState) HasKey(keys IHashSet, name string) bool {
        if len(name) == 1 {
            var letter rune = unicode.ToUpper(rune(name[0])); _ = letter
            if letter >= 'A' && letter <= 'Z' {
                this.PolledLetters |= int(1) << (letter - 'A')
            }
        }
        if strings.EqualFold("Add", name) {
            return keys.Contains(107) || keys.Contains(43)
        }
        if strings.EqualFold("Subtract", name) {
            return keys.Contains(109) || keys.Contains(45)
        }
        if strings.EqualFold("LShift", name) || strings.EqualFold("RShift", name) {
            return keys.Contains(16)
        }
        if strings.EqualFold("LControl", name) {
            this.PollsControl = true
            return keys.Contains(17)
        }
        if strings.EqualFold("Back", name) || strings.EqualFold("Backspace", name) {
            return keys.Contains(8)
        }
        if len(name) == 4 && strings.HasPrefix(name, "Num") && unicode.IsDigit(rune(name[3])) {
            return keys.Contains(int(rune(name[3])))
        }
        if len(name) == 7 && strings.HasPrefix(name, "Numpad") && unicode.IsDigit(rune(name[6])) {
            return keys.Contains(int(rune(name[6])))
        }
        if strings.EqualFold("Escape", name) {
            return keys.Contains(27)
        }
        if strings.EqualFold("Delete", name) {
            return keys.Contains(127)
        }
        if strings.EqualFold("Space", name) {
            this.PollsSpace = true
            return keys.Contains(32)
        }
        if strings.EqualFold("Up", name) {
            return keys.Contains(Canvas_UP)
        }
        if strings.EqualFold("Down", name) {
            return keys.Contains(Canvas_DOWN)
        }
        if strings.EqualFold("Left", name) {
            return keys.Contains(Canvas_LEFT)
        }
        if strings.EqualFold("Right", name) {
            return keys.Contains(Canvas_RIGHT)
        }
        if strings.EqualFold("Return", name) || strings.EqualFold("NumpadReturn", name) || strings.EqualFold("Fire", name) {
            return keys.Contains(Canvas_KEY_NUM0)
        }
        /* Otherwise - statement - ForEachStmt */
        return false
}


// throws Exception
func (this *GDInstructionState) BeginLinkedPress(scene IGDSceneGlobals, sourceName string, targetName string, pointerId int, slots []IGDGameLayer, sourceSlot int, targetSlot int) bool {
        if !this.PressedPoints.ContainsKey(pointerId) || !this.TouchPoints.ContainsKey(pointerId) {
            return false
        }
        var sources *ArrayList = NewArrayList(); _ = sources
        this.Variables.Collect(scene, sourceName, sources)
        var targets *ArrayList = NewArrayList(); _ = targets
        this.Variables.Collect(scene, targetName, targets)
        for index := int(sources.Size() - 1); index >= 0; index-- {
            var source IGDGameLayer = Java_CollectionValue[IGDGameLayer](sources.Get(index)); _ = source
            if source.IsDestroyed() || !source.IsVisible() || !source.GDGameLayer_().SceneLayerVisible || !this.Inside(source, this.PressedPoints.Get(pointerId)) || !this.Inside(source, this.TouchPoints.Get(pointerId)) {
                continue
            }
            /* Otherwise - statement - ForEachStmt */
            return false
        }
        return false
}


func (this *GDInstructionState) EndLinkedPress() {
        var saved *LinkedPress = this.LinkedPresses.Pop(); _ = saved
        saved.Slots[saved.SourceSlot] = saved.PreviousSource
        saved.Slots[saved.TargetSlot] = saved.PreviousTarget
        this.ReleasedGroups.Clear()
        this.ReleasedGroups.PutAll(saved.PreviousPicks)
}


// throws Exception
func (this *GDInstructionState) PickPressedGroup(scene IGDSceneGlobals, game IGDGlobals, group string, button string) bool {
        if !this.PointerDown(button) {
            return false
        }
        /* Otherwise - statement - ForEachStmt */
        return false
}


// throws Exception
func (this *GDInstructionState) PickGroupAt(scene IGDSceneGlobals, game IGDGlobals, group string, x int, y int) bool {
        var objects *ArrayList = NewArrayList(); _ = objects
        this.Variables.Collect(scene, group, objects)
        if objects.IsEmpty() {
            this.Variables.Collect(game, group, objects)
        }
        var rectangles *RectangleCollisionUtil = RectangleCollisionUtil_GetInstance(); _ = rectangles
        for index := int(objects.Size() - 1); index >= 0; index-- {
            var anyType IGDGameLayer = Java_CollectionValue[IGDGameLayer](objects.Get(index)); _ = anyType
            if !anyType.IsDestroyed() && this.LayerVisible(anyType.GDGameLayer_().GdObject.GDObject_().GdLayerName) && rectangles.IsInside(anyType.GetXP(), anyType.GetYP(), anyType.GetX2(), anyType.GetY2(), this.GroupCoordinate(anyType, x, true), this.GroupCoordinate(anyType, y, false)) && (!this.ReleasedGroups.ContainsKey(group) || this.ReleasedGroups.Get(group).GetZP() < anyType.GetZP()) {
                this.ReleasedGroups.Put(group, anyType)
            }
        }
        return this.ReleasedGroups.ContainsKey(group)
}


func (this *GDInstructionState) GroupPick(group string) IGDGameLayer {
        return this.ReleasedGroups.Get(group)
}


func (this *GDInstructionState) EndGroupPick(group string) {
        this.ReleasedGroups.Remove(group)
}


// throws Exception
func (this *GDInstructionState) DeleteGroupPick(group string) bool {
        if !this.ReleasedGroups.ContainsKey(group) {
            return false
        }
        var picked IGDGameLayer = Java_CollectionValue[IGDGameLayer](this.ReleasedGroups.Get(group)); _ = picked
        if !picked.IsDestroyed() {
            picked.SetDestroyed(true)
        }
        return true
}


// throws Exception
func (this *GDInstructionState) PickAt(layers IBasicArrayList, x int, y int) int {
        var rectangles *RectangleCollisionUtil = RectangleCollisionUtil_GetInstance(); _ = rectangles
        var selected int = -1; _ = selected
        var top int = Integer_MIN_VALUE; _ = top
        for i := int(layers.Size() - 1); i >= 0; i-- {
            var layer IGDGameLayer = func() IGDGameLayer { value := any(layers.Get(i)); if value == nil { var zero IGDGameLayer; return zero }; return value.(IGDGameLayer) }(); _ = layer
            if this.LayerVisible(layer.GDGameLayer_().GdObject.GDObject_().GdLayerName) && (selected < 0 || layer.GetZP() > top) && !layer.IsDestroyed() && rectangles.IsInside(layer.GetXP(), layer.HitTop(), layer.GetX2(), layer.HitBottom(), this.GroupCoordinate(layer, x, true), this.GroupCoordinate(layer, y, false)) {
                selected = i
                top = layer.GetZP()
            }
        }
        return selected
}


// throws Exception
func (this *GDInstructionState) SelectedLayers(scene IGDSceneGlobals, name string, node int) []IGDGameLayer {
        var layers *ArrayList = NewArrayList(); _ = layers
        this.Variables.Collect(scene, name, layers)
        this.Picks(node).Restrict(layers)
        return layers.ToArray(make([]IGDGameLayer, 0))
}


func (this *GDInstructionState) Picks(node int) *GDInstanceSelection {
        if !this.InstancePicks.ContainsKey(node) {
            this.InstancePicks.Put(node, NewGDInstanceSelection())
        }
        return this.InstancePicks.Get(node)
}


func (this *GDInstructionState) IsPicked(node int, layer IGDGameLayer) bool {
        return this.Picks(node).Includes(layer)
}


// throws Exception
func (this *GDInstructionState) PickedLayer(scene IGDSceneGlobals, name string, node int) IGDGameLayer {
        var candidates *ArrayList = NewArrayList(); _ = candidates
        this.Variables.Collect(scene, name, candidates)
        /* Otherwise - statement - ForEachStmt */
        panic(errors.New(fmt.Sprint("No selected instance of " + name)))
}


func (this *GDInstructionState) FinishFrame() {
        this.CancelledDrags.Clear()
        this.RelativePointer.FinishFrame()
        this.NearestByNode.Clear()
        /* Otherwise - statement - ForEachStmt */
        this.TouchStarted = false
        this.TouchStarts.Clear()
        this.TouchEnds.Clear()
        this.DroppedField.Clear()
        this.EventNumbers.Clear()
        this.ClickStarts.Clear()
        this.ClickEnds.Clear()
        this.ClickedObject = ""
        this.Resumed = false
        this.Pressed.Clear()
        this.Released.Clear()
        this.ReleasedControllers.Clear()
        this.ControllerPresses.Clear()
        this.ControllerReleases.Clear()
        this.SceneStarted = false
}


func (this *GDInstructionState) SetLoopIndex(key string, index int) {
        this.EventNumbers.Put(key, float64(index))
}


func (this *GDInstructionState) EventNumber(key string) int {
        return int(this.EventNumbers.GetOrDefault(key, 0.0))
}


func (this *GDInstructionState) StructureNumber(array string, index string, key string) int {
        var path string = array + "[" + fmt.Sprint(this.EventNumber(index)) + "]." + key; _ = path
        return int(Java_ParseDouble(this.StructureStrings.GetOrDefault(path, "0")))
}


// throws Exception
func (this *GDInstructionState) ReadText(scene IGDSceneGlobals, game IGDGlobals, expression string) string {
        return NewGDInstructionOperands(scene, game).Text(expression)
}


// throws Exception
func (this *GDInstructionState) ReadColor(scene IGDSceneGlobals, game IGDGlobals, expression string) int {
        return 0xff000000 | GDRichText_Rgb(this.ReadText(scene, game, expression))
}


// throws Exception
func (this *GDInstructionState) ReadNumber(scene IGDSceneGlobals, game IGDGlobals, expression string) int {
        return int(this.ReadDecimal(scene, game, expression))
}


// throws Exception
func (this *GDInstructionState) ReadDecimal(scene IGDSceneGlobals, game IGDGlobals, expression string) float64 {
        return NewGDInstructionOperands(scene, game).Number(expression)
}


// throws Exception
func (this *GDInstructionState) RepeatExtensionCount(scene IGDSceneGlobals, game IGDGlobals, expression IGDNode, argument string) int {
        var operands IGDInstructionOperands = NewGDInstructionOperands(scene, game); _ = operands
        var args []any = func() []any { if (len(argument) == 0) { return make([]any, 1) }; return []any{"", operands.Number(argument)} }(); _ = args
        expression.ProcessExtensionParams(args, make([]int, len(args)), make([]int64, len(args)), make([]float32, len(args)))
        return Java_NumberIntValue((func() any { value := any(expression.GetReturnValue()); if value == nil { var zero any; return zero }; return value.(any) }()))
}


// throws Exception
func (this *GDInstructionState) RepeatCount(scene IGDSceneGlobals, game IGDGlobals, expression string) int {
        return int(NewGDInstructionOperands(scene, game).Number(expression))
}


// throws Exception
func (this *GDInstructionState) SineMotion(layers IBasicArrayList, behavior string, x float64, y float64, horizontal float64, vertical float64, speedX float64, speedY float64, phaseX float64, phaseY float64, elapsed int64) {
        for i := int(0); i < layers.Size(); i++ {
            var layer IGDGameLayer = func() IGDGameLayer { value := any(layers.Get(i)); if value == nil { var zero IGDGameLayer; return zero }; return value.(IGDGameLayer) }(); _ = layer
            if layer.IsDestroyed() || !this.Enabled(layer, behavior) {
                continue
            }
            if !this.Oscillations.ContainsKey(layer) {
                var initial bool = x == 0.0 && y == 0.0; _ = initial
                this.Oscillations.Put(layer, []float64{func() float64 { if initial { return float64(layer.GDGameLayer_().GdObject.X()) }; return x }(), func() float64 { if initial { return float64(layer.GDGameLayer_().GdObject.Y()) }; return y }(), phaseX, phaseY})
            }
            var location []float64 = Java_CollectionValue[[]float64](this.Oscillations.Get(layer)); _ = location
            var left int = func() int { if horizontal == 0.0 { return layer.GDGameLayer_().GdObject.X() }; return int(int64(math.Floor(float64(location[0] + math.Cos(float64((float64(location[2]) * math.Pi / 180))) * horizontal) + 0.5))) }(); _ = left
            var top int = func() int { if vertical == 0.0 { return layer.GDGameLayer_().GdObject.Y() }; return int(int64(math.Floor(float64(location[1] + math.Sin(float64((float64(location[3]) * math.Pi / 180))) * vertical) + 0.5))) }(); _ = top
            layer.SetPosition(left, top, layer.GetZP())
            layer.UpdateGDObject(0)
            location[2] = float64(math.Mod(float64((location[2] + speedX * float64(elapsed) * 0.001)), float64(360)))
            location[3] = float64(math.Mod(float64((location[3] + speedY * float64(elapsed) * 0.001)), float64(360)))
        }
}


// throws Exception
func (this *GDInstructionState) Attached(child IGDGameLayer, base IGDGameLayer) bool {
        return this.Attachments.ContainsKey(child) && Java_SameArray(this.Attachments.Get(child).Base, base) && !base.IsDestroyed()
}


func (this *GDInstructionState) Stick_2(child IGDGameLayer, base IGDGameLayer) {
        if !Java_SameArray(child, base) {
            this.Attachments.Put(child, NewAttachment(child, base))
        }
}


func (this *GDInstructionState) Unstick(child IGDGameLayer) {
        this.Attachments.Remove(child)
}


// throws Exception
func (this *GDInstructionState) UpdateAttachments() {
        if !this.Attachments.IsEmpty() {
            /* Otherwise - statement - ForEachStmt */
        }
}


func (this *GDInstructionState) RegisterPlacementDepth(anyType IGDObject, logicalDepth int, zeroDefault bool) {
        var layer string = anyType.GDObject_().GdLayerName; _ = layer
        var offset int = anyType.GDObject_().ZOrder - logicalDepth; _ = offset
        anyType.GDObject_().PlacementDepthBase = offset
        this.DepthOffsets.Put(layer, offset)
        var next int = func() int { if zeroDefault { return offset }; return func() int { if anyType.GDObject_().ZOrder == Integer_MAX_VALUE { return Integer_MAX_VALUE }; return anyType.GDObject_().ZOrder + 1 }() }(); _ = next
        if !this.CreationDepths.ContainsKey(layer) || next > this.CreationDepths.Get(layer) {
            this.CreationDepths.Put(layer, next)
        }
}


func (this *GDInstructionState) LayerDepthOffset(layer string) int {
        return this.DepthOffsets.GetOrDefault(layer, func() int { if (len(layer) == 0) { return 200 }; return 0 }())
}


func (this *GDInstructionState) CreationDepth(layer string) int {
        return this.CreationDepths.GetOrDefault(layer, this.LayerDepthOffset(layer))
}


// throws Exception
func (this *GDInstructionState) SortByY(layer IGDGameLayer) {
        var depth int = layer.GDGameLayer_().GdObject.GDObject_().PlacementDepthBase + layer.GetYP(); _ = depth
        if depth != layer.GetZP() {
            layer.GDGameLayer_().GdObject.GDObject_().ZOrder = depth
            layer.SetPosition(layer.GetXP(), layer.GetYP(), depth)
            this.UpdateDepth(layer)
        }
}


// throws Exception
func (this *GDInstructionState) UpdateDepth(layer IGDGameLayer) {
        if !this.InitialDepthChecked {
            this.InitialDepthPending = true
        }
        this.LayerManager.Update(layer)
}


// throws Exception
func (this *GDInstructionState) InitializeDepthOrder() {
        var count int = this.LayerManager.GetSize(); _ = count
        if count == 0 {
            return
        }
        var previous int = Integer_MAX_VALUE; _ = previous
        for i := int(0); i < count; i++ {
            if func() bool { _, ok := any(this.LayerManager.GetLayerAt(i)).(IAllBinaryLayer); return ok }() {
                var item IAllBinaryLayer = func() IAllBinaryLayer { value := any(this.LayerManager.GetLayerAt(i)); if value == nil { var zero IAllBinaryLayer; return zero }; return value.(IAllBinaryLayer) }(); _ = item
                if item.GetZP() > previous {
                    this.LayerManager.Update(item)
                } else {
                    previous = item.GetZP()
                }
            }
        }
        this.InitialDepthChecked = true
        this.InitialDepthPending = false
}


// throws Exception
func (this *GDInstructionState) Update(scene IGDSceneGlobals) {
        if !this.Shadows.IsEmpty() {
            var trails Iterator = this.Shadows.Values().Iterator(); _ = trails
            for trails.HasNext() {
                if trails.Next().Expired() {
                    trails.Remove()
                }
            }
        }
        if this.InitialDepthPending {
            this.InitializeDepthOrder()
        }
        this.ResumeDueCalls()
        this.Tweens.Update(this.SceneMillis)
        this.FinishDragReturns()
        var now int64 = time.Now().UnixMilli(); _ = now
        for i := int(this.Fades.Size() - 1); i >= 0; i-- {
            if func() *Fade { value := any(this.Fades.Get(i)); if value == nil { var zero *Fade; return zero }; return value.(*Fade) }().Step(now) {
                this.Fades.Remove(i)
            }
        }
        var response *Response; _ = response
        for (func() *Response { response = Java_Arg[*Response](this.Responses.Poll()); return response }()) != nil {
            if response.Generation == this.Generation {
                this.Variables.Set(scene, response.Destination, response.Body)
                /* Otherwise - statement - ForEachStmt */
            }
        }
}


// throws Exception
func (this *GDInstructionState) Channel_2(game IGDGlobals, index int, action string, volume int, seconds float64) {
        if ("FadeMusicVolume" == action) || ("FadeSoundVolume" == action) {
            var channels *JavaTypedMap[int, *Channel] = func() *JavaTypedMap[int, *Channel] { if ("FadeSoundVolume" == action) { return game.GDGlobals_().SoundChannels }; return game.GDGlobals_().MusicChannels }(); _ = channels
            if !channels.ContainsKey(index) {
                return
            }
            for j := int(this.Fades.Size() - 1); j >= 0; j-- {
                var current *Fade = func() *Fade { value := any(this.Fades.Get(j)); if value == nil { var zero *Fade; return zero }; return value.(*Fade) }(); _ = current
                if current.Channels == channels && current.Index == index {
                    this.Fades.Remove(j)
                }
            }
            var fade *Fade = NewFade(channels, index, volume, int64((seconds * 1000.0))); _ = fade
            if !fade.Step(time.Now().UnixMilli()) {
                this.Fades.Add(fade)
            }
            return
        }
        var music bool = ("PauseMusicChannel" == action) || ("ResumeMusicChannel" == action); _ = music
        var sound *Channel = Java_CollectionValue[*Channel]((func() any { if music { return game.GDGlobals_().MusicChannels }; return game.GDGlobals_().SoundChannels }()).Get(index)); _ = sound
        if sound == nil {
            return
        }
        if ("PauseSoundCanal" == action) || ("PauseMusicChannel" == action) {
            if !sound.Paused {
                sound.Player.Stop()
                sound.Paused = true
            }
        } else if sound.Paused {
            var pausedAt int64 = sound.Player.GetMediaTime(); _ = pausedAt
            if pausedAt > 0 {
                sound.Player.SetMediaTime(pausedAt)
                sound.Player.GetPlayerP().Start()
            } else {
                sound.Player.Start()
            }
            sound.Paused = false
        }
}


func (this *GDInstructionState) Effects(layer IGDGameLayer) *JavaTypedMap[string, string] {
        if !this.EffectsField.ContainsKey(layer) {
            this.EffectsField.Put(layer, NewJavaTypedMap[string, string]())
        }
        return this.EffectsField.Get(layer)
}


// throws Exception
func (this *GDInstructionState) DeleteStorage(name string, client AbeClientInformationInterface) {
        var storageFile *JSONPersistance = NewJSONPersistance(name); _ = storageFile
        storageFile.LoadAll(client)
        storageFile.DeleteAll(client)
        this.UnloadStorage(name)
}


func (this *GDInstructionState) UnloadStorage(name string) {
        this.Storage.Remove(name)
}


// throws Exception
func (this *GDInstructionState) StoreValue(name string, record *JSONObject, path string, value any, client AbeClientInformationInterface) {
        var parent *JSONObject = record; _ = parent
        var begin int = 0; _ = begin
        var slash int = strings.Index(path, string('/')); _ = slash
        for slash >= 0 {
            var key string = path[begin:slash]; _ = key
            if !parent.Has(key) {
                parent.Put(key, NewJSONObject())
            }
            parent = parent.GetJSONObject(key)
            begin = slash + 1
            slash = Java_StringIndexOf(path, string('/'), begin)
        }
        var key string = path[begin:]; _ = key
        if parent.Has(key) && !(func() bool { _, ok := any(parent.Get(key)).(*JSONObject); return ok }()) {
            parent.Put(key, value)
        } else {
            if !parent.Has(key) {
                parent.Put(key, NewJSONObject())
            }
            parent.GetJSONObject(key).Put("value", value)
        }
        NewJSONPersistance(name).Save(client, fmt.Sprint(record))
        this.RefreshStorage(name, record)
}


func (this *GDInstructionState) RefreshStorage(name string, record *JSONObject) {
        if this.Storage.ContainsKey(name) {
            this.Storage.Put(name, record)
        }
}


// throws Exception
func (this *GDInstructionState) Load(name string, client AbeClientInformationInterface, cache bool) *JSONObject {
        if !cache && this.Storage.ContainsKey(name) {
            return this.Storage.Get(name)
        }
        var persistence *JSONPersistance = NewJSONPersistance(name); _ = persistence
        persistence.LoadAll(client)
        var json string = persistence.GetJSONAsString(); _ = json
        var result *JSONObject = func() *JSONObject { if (len(json) == 0) { return NewJSONObject() }; return func() *JSONObject { value := any(NewJSONTokener(json).NextValue()); if value == nil { var zero *JSONObject; return zero }; return value.(*JSONObject) }() }(); _ = result
        if cache {
            this.Storage.Put(name, result)
        }
        return result
}


func (this *GDInstructionState) Request(url string, body string, method string, contentType string, result string, error_ string, continuation []IGDNode) {
        var token int = this.Generation; _ = token
        var worker IThread = NewThread(NewGDInstructionState_Anonymous2(this, token, url, body, method, contentType, result, error_, continuation), "GD request"); _ = worker
        worker.SetDaemon(true)
        worker.Start()
}

// Java anonymous class body: new Runnable() { ... }
type GDInstructionState_Anonymous1 struct {
    Outer *GDInstructionState
    jcapture_action IGDNode
}

func NewGDInstructionState_Anonymous1(outer *GDInstructionState, jcapture_action IGDNode) *GDInstructionState_Anonymous1 {
    this := &GDInstructionState_Anonymous1{}
    this.Outer = outer
    this.jcapture_action = jcapture_action
    return this
}

        func (jself *GDInstructionState_Anonymous1) Run() {
            this := jself.Outer
            _ = this
            action := jself.jcapture_action
            _ = action
                if tryControl1 := func() (tryControl1 int) {
                    defer func() {
                        if recovered := recover(); recovered != nil {
                            failure := Java_ToError(recovered)
                            _ = failure
                    panic(errors.New(fmt.Sprint(failure)))
                        }
                    }()
                    action.Process()
                    return
                }(); tryControl1 == 1 {
                    return
                }
        }

// Java anonymous class body: new Runnable() { ... }
type GDInstructionState_Anonymous2 struct {
    Outer *GDInstructionState
    jcapture_token int
    jcapture_url string
    jcapture_body string
    jcapture_method string
    jcapture_contentType string
    jcapture_result string
    jcapture_error string
    jcapture_continuation []IGDNode
}

func NewGDInstructionState_Anonymous2(outer *GDInstructionState, jcapture_token int, jcapture_url string, jcapture_body string, jcapture_method string, jcapture_contentType string, jcapture_result string, jcapture_error string, jcapture_continuation []IGDNode) *GDInstructionState_Anonymous2 {
    this := &GDInstructionState_Anonymous2{}
    this.Outer = outer
    this.jcapture_token = jcapture_token
    this.jcapture_url = jcapture_url
    this.jcapture_body = jcapture_body
    this.jcapture_method = jcapture_method
    this.jcapture_contentType = jcapture_contentType
    this.jcapture_result = jcapture_result
    this.jcapture_error = jcapture_error
    this.jcapture_continuation = jcapture_continuation
    return this
}

        func (jself *GDInstructionState_Anonymous2) Run() {
            this := jself.Outer
            _ = this
            token := jself.jcapture_token
            _ = token
            url := jself.jcapture_url
            _ = url
            body := jself.jcapture_body
            _ = body
            method := jself.jcapture_method
            _ = method
            contentType := jself.jcapture_contentType
            _ = contentType
            result := jself.jcapture_result
            _ = result
            error_ := jself.jcapture_error
            _ = error_
            continuation := jself.jcapture_continuation
            _ = continuation
                if tryControl1 := func() (tryControl1 int) {
                    defer func() {
                        if recovered := recover(); recovered != nil {
                            problem := Java_ToError(recovered)
                            _ = problem
                    this.Responses.Add(NewResponse(token, error_, fmt.Sprint(problem), continuation))
                        }
                    }()
                    var connection *HttpURLConnection = func() *HttpURLConnection { value := any(NewURL(url).OpenConnection()); if value == nil { var zero *HttpURLConnection; return zero }; return value.(*HttpURLConnection) }(); _ = connection
                    if tryControl2 := func() (tryControl2 int) {
                        defer func() {
                        connection.Disconnect()
                        }()
                        connection.SetConnectTimeout(10000)
                        connection.SetReadTimeout(15000)
                        connection.SetRequestMethod(func() string { if len(method) == 0 { return "GET" }; return method }())
                        connection.SetRequestProperty("Content-Type", func() string { if len(contentType) == 0 { return "application/x-www-form-urlencoded" }; return contentType }())
                        if len(body) != 0 && !strings.EqualFold("GET", connection.GetRequestMethod()) {
                            connection.SetDoOutput(true)
                            var output IOutputStream = connection.GetOutputStream(); _ = output
                            if tryControl3 := func() (tryControl3 int) {
                                defer func() {
                                output.Close()
                                }()
                                output.Write(Java_GetBytes(body))
                                return
                            }(); tryControl3 == 1 {
                                tryControl2 = 1; return
                            }
                        }
                        var input IInputStream = connection.GetInputStream(); _ = input
                        if tryControl3 := func() (tryControl3 int) {
                            defer func() {
                            input.Close()
                            }()
                            var data *ByteArrayOutputStream = NewByteArrayOutputStream(); _ = data
                            var buffer []int8 = make([]int8, 4096); _ = buffer
                            var length int; _ = length
                            for (func() int { length = input.Read(buffer); return length }()) != -1 {
                                data.Write(buffer, 0, length)
                            }
                            this.Responses.Add(NewResponse(token, result, data.ToString("UTF-8"), continuation))
                            return
                        }(); tryControl3 == 1 {
                            tryControl2 = 1; return
                        }
                        return
                    }(); tryControl2 == 1 {
                        tryControl1 = 1; return
                    }
                    return
                }(); tryControl1 == 1 {
                    return
                }
        }

// The SwipeGesture extension tracks a single left button or touch in scene time.
type Swipe struct {
    Enabled bool
    Active bool
    Pointer int
    Start int64
    End int64
    EndFrame int64
    X int
    Y int
    LastX int
    LastY int
    Layer string
}


func (this *Swipe) initFields() {
        
        
        
        
        
        this.EndFrame = int64(-1)
        
        
        
        
        this.Layer = ""
}

func NewSwipe() *Swipe {
    this := &Swipe{}
    this.initFields()
    return this
}
    

    func (this *Swipe) Begin(pointer int, point IGPoint, now int64) {
            if !this.Enabled || this.Active {
                return
            }
            this.Active = true
            this.Pointer = pointer
            this.Start = now
            this.X = point.GetX()
            this.Y = point.GetY()
            this.LastX = this.X
            this.LastY = this.Y
    }
    

    func (this *Swipe) Move(pointer int, point IGPoint, ended bool, now int64, frame int64) {
            if !this.Active || pointer != this.Pointer {
                return
            }
            this.LastX = point.GetX()
            this.LastY = point.GetY()
            if ended {
                this.Active = false
                this.End = now
                this.EndFrame = frame
            }
    }
    

    func (this *Swipe) Measure(expression string) float64 {
            var dx int = this.LastX - this.X; _ = dx
            var dy int = this.LastY - this.Y; _ = dy
            var length float64 = math.Ceil(float64(math.Hypot(float64(dx), float64(dy)))); _ = length
            switch strings.ReplaceAll(strings.ReplaceAll(expression[strings.LastIndex(expression, string(':')) + 1:], string("this.gdUtil."), string("")), string("()"), string("")) {
                case "StartPointX":
                    return float64(this.X)
                case "StartPointY":
                    return float64(this.Y)
                case "EndPointX":
                    return float64(this.LastX)
                case "EndPointY":
                    return float64(this.LastY)
                case "DirectionX":
                    return float64(dx)
                case "DirectionY":
                    return float64(dy)
                case "DirectionNormX":
                    return func() float64 { if length == 0.0 { return 0.0 }; return float64(dx) / length }()
                case "DirectionNormY":
                    return func() float64 { if length == 0.0 { return 0.0 }; return float64(dy) / length }()
                case "Length":
                    return length
                case "Angle":
                    return (float64(math.Atan2(float64(dy), float64(dx))) * 180 / math.Pi)
                default:
                    panic(errors.New(fmt.Sprint(expression)))
            }
        panic("unreachable")
    }
    

    func (this *Swipe) Average(diagonal bool) string {
            var index int = Java_FloorMod(int(math.Floor(float64(this.Measure("Angle") / float64((func() int { if diagonal { return 45 }; return 90 }())) + 0.5))), func() int { if diagonal { return 8 }; return 4 }()); _ = index
            return func() string { if diagonal { return []string{"RIGHT", "DOWN-RIGHT", "DOWN", "DOWN-LEFT", "LEFT", "UP-LEFT", "UP", "UP-RIGHT"}[index] }; return []string{"RIGHT", "DOWN", "LEFT", "UP"}[index] }()
    }
    

    func (this *Swipe) Value(function string, now int64) float64 {
            var dx int = this.LastX - this.X; _ = dx
            var dy int = this.LastY - this.Y; _ = dy
            switch strings.ReplaceAll(function[strings.LastIndex(function, string(':')) + 1:], string("this.gdUtil."), string("")) {
                case "StartX":
                    return float64(this.X)
                case "StartY":
                    return float64(this.Y)
                case "EndX":
                    return float64(func() int { if this.Active { return 0 }; return this.LastX }())
                case "EndY":
                    return float64(func() int { if this.Active { return 0 }; return this.LastY }())
                case "DistanceX":
                    return float64(max(dx, -(dx)))
                case "DistanceY":
                    return float64(max(dy, -(dy)))
                case "Distance":
                    return math.Sqrt(float64(float64(dx) * float64(dx) + float64(dy) * float64(dy)))
                case "Angle":
                    return (float64(math.Atan2(float64(dy), float64(dx))) * 180 / math.Pi)
                case "Duration":
                    return float64(((func() int64 { if this.Active { return now }; return this.End }()) - this.Start)) * 0.001
                default:
                    panic(errors.New(fmt.Sprint(function)))
            }
        panic("unreachable")
    }
    

    func (this *Swipe) Direction(expected string) bool {
            var dx int = this.LastX - this.X; _ = dx
            var dy int = this.LastY - this.Y; _ = dy
            return (expected == func() any { if max(dx, -(dx)) > max(dy, -(dy)) { return (func() string { if dx < 0 { return "Left" }; return "Right" }()) }; return (func() string { if dy < 0 { return "Up" }; return "Down" }()) }())
    }

type Orbit struct {
    Quantity float64
    Speed float64
    RadiusX float64
    RadiusY float64
    Spin float64
    Angle float64
    Depth int
    FillGap bool
    Offsets *JavaTypedMap[IGDGameLayer, float64]
}


func (this *Orbit) initFields() {
        
        
        
        
        
        
        
        
        this.Offsets = NewJavaTypedMap[IGDGameLayer, float64]()
}

func NewOrbit() *Orbit {
    this := &Orbit{}
    this.initFields()
    return this
}
    

    // throws Exception
    func (this *Orbit) Animate(state *GDInstructionState, center IGDGameLayer, factory *GDExtensionObjectList, seconds float64) {
            var children *ArrayList = NewArrayList(); _ = children
            for index := int(0); index < factory.Instances.Size(); index++ {
                var child IGDGameLayer = func() IGDGameLayer { value := any(factory.Instances.Get(index)); if value == nil { var zero IGDGameLayer; return zero }; return value.(IGDGameLayer) }(); _ = child
                if !child.IsDestroyed() && center.GDGameLayer_().LinkedGDGameLayerList.Contains(child) {
                    children.Add(child)
                }
            }
            var count int = max(0, int(this.Quantity)); _ = count
            var changed bool = count != children.Size(); _ = changed
            for children.Size() > count {
                var removed IGDGameLayer = Java_CollectionValue[IGDGameLayer](children.Remove(children.Size() - 1)); _ = removed
                center.GDGameLayer_().LinkedGDGameLayerList.Remove(removed)
                removed.GDGameLayer_().LinkedGDGameLayerList.Remove(center)
                this.Offsets.Remove(removed)
                removed.SetDestroyed(true)
            }
            for children.Size() < count {
                var child IGDGameLayer = factory.Create(state, center.GetXP(), center.GetYP(), center.GDGameLayer_().GdObject.GDObject_().GdLayerName); _ = child
                center.GDGameLayer_().LinkedGDGameLayerList.Add(child)
                child.GDGameLayer_().LinkedGDGameLayerList.Add(center)
                children.Add(child)
            }
            this.Angle = float64(math.Mod(float64((this.Angle + this.Speed * seconds)), float64(360)))
            for index := int(0); index < count; index++ {
                var child IGDGameLayer = Java_CollectionValue[IGDGameLayer](children.Get(index)); _ = child
                if !this.Offsets.ContainsKey(child) || (changed && this.FillGap) {
                    this.Offsets.Put(child, 360.0 * float64((index + 1)) / float64(count))
                }
                var radians float64 = (float64(this.Angle + float64(this.Offsets.Get(child))) * math.Pi / 180); _ = radians
                var x int = center.GetXP() + int(int64(math.Floor(float64(float64((center.GDGameLayer_().GdObject.GDObject_().Width - child.GDGameLayer_().GdObject.GDObject_().Width)) * 0.5 + this.RadiusX * math.Cos(float64(radians))) + 0.5))); _ = x
                var y int = center.GetYP() + int(int64(math.Floor(float64(float64((center.GDGameLayer_().GdObject.GDObject_().Height - child.GDGameLayer_().GdObject.GDObject_().Height)) * 0.5 + this.RadiusY * math.Sin(float64(radians))) + 0.5))); _ = y
                var z int = center.GetZP() + this.Depth; _ = z
                var reorder bool = child.GetZP() != z; _ = reorder
                child.SetPosition(x, y, z)
                child.GDGameLayer_().GdObject.GDObject_().ZOrder = z
                child.UpdateGDObject(0)
                if reorder {
                    state.UpdateDepth(child)
                }
                if this.Spin != 0.0 {
                    state.EventForces.Rotate(child, this.Spin * seconds)
                }
            }
    }

type Drag struct {
    Layer IGDGameLayer
    Behavior string
    OffsetX int
    OffsetY int
}


func (this *Drag) initFields() {
        
        
        
        
}
    

    func NewDrag(layer IGDGameLayer, behavior string, x int, y int) *Drag {
        this := &Drag{}
        this.initFields()
            this.Layer = layer
            this.Behavior = behavior
            this.OffsetX = x - layer.GetXP()
            this.OffsetY = y - layer.GetYP()
        return this
    }

type DragOrigin struct {
    AnyType IGDObject
    Behavior string
    X int
    Y int
}


func (this *DragOrigin) initFields() {
        
        
        
        
}
    

    func NewDragOrigin(layer IGDGameLayer, behavior string) *DragOrigin {
        this := &DragOrigin{}
        this.initFields()
            this.AnyType = layer.GDGameLayer_().GdObject
            this.Behavior = behavior
            this.X = layer.GetXP()
            this.Y = layer.GetYP()
        return this
    }

type OrientationSource struct {
}


func NewOrientationSource() *OrientationSource {
    this := &OrientationSource{}
    return this
}
    

    func (this *OrientationSource) Update(state *GDInstructionState, listening bool) {
    }

type ObjectTimer struct {
    Start int64
    PausedAt int64
}


func (this *ObjectTimer) initFields() {
        
        this.PausedAt = int64(-1)
}
    

    func NewObjectTimer(now int64) *ObjectTimer {
        this := &ObjectTimer{}
        this.initFields()
            this.Start = now
        return this
    }
    

    func (this *ObjectTimer) Elapsed(now int64) int64 {
            return (func() int64 { if this.PausedAt < 0 { return now }; return this.PausedAt }()) - this.Start
    }

type DeferredCall struct {
    Due int64
    Action Runnable
}


func (this *DeferredCall) initFields() {
        
        
}
    

    func NewDeferredCall(due int64, action Runnable) *DeferredCall {
        this := &DeferredCall{}
        this.initFields()
            this.Due = due
            this.Action = action
        return this
    }

type LinkedPress struct {
    Slots []IGDGameLayer
    SourceSlot int
    TargetSlot int
    PreviousSource IGDGameLayer
    PreviousTarget IGDGameLayer
    PreviousPicks *JavaTypedMap[string, IGDGameLayer]
}


func (this *LinkedPress) initFields() {
        
        
        
        
        
        
}
    

    func NewLinkedPress(slots []IGDGameLayer, sourceSlot int, targetSlot int, picks *JavaTypedMap[string, IGDGameLayer]) *LinkedPress {
        this := &LinkedPress{}
        this.initFields()
            this.Slots = slots
            this.SourceSlot = sourceSlot
            this.TargetSlot = targetSlot
            this.PreviousSource = slots[sourceSlot]
            this.PreviousTarget = slots[targetSlot]
            this.PreviousPicks = NewHashMap(picks)
        return this
    }

type Attachment struct {
    Base IGDGameLayer
    Dx int
    Dy int
    Start int
    Offset int
    BaseX float32
    BaseY float32
    LastX float32
    LastY float32
}


func (this *Attachment) initFields() {
        
        
        
        
        
        
        
        
        
}
    

    func NewAttachment(child IGDGameLayer, base IGDGameLayer) *Attachment {
        this := &Attachment{}
        this.initFields()
            this.Base = base
            this.Start = int(base.GDGameLayer_().GdObject.Angle())
            this.BaseX = max(0.0001, max(base.GDGameLayer_().GdObject.GDObject_().ScaleX, -(base.GDGameLayer_().GdObject.GDObject_().ScaleX)))
            this.BaseY = max(0.0001, max(base.GDGameLayer_().GdObject.GDObject_().ScaleY, -(base.GDGameLayer_().GdObject.GDObject_().ScaleY)))
            this.LastX = this.BaseX
            this.LastY = this.BaseY
            this.Offset = int(child.GDGameLayer_().GdObject.Angle()) - this.Start
            this.Dx = child.GDGameLayer_().GdObject.CenterX() - base.GDGameLayer_().GdObject.CenterX()
            this.Dy = child.GDGameLayer_().GdObject.CenterY() - base.GDGameLayer_().GdObject.CenterY()
        return this
    }
    

    // throws Exception
    func (this *Attachment) Apply(child IGDGameLayer) {
            var angle int = int(this.Base.GDGameLayer_().GdObject.Angle()); _ = angle
            var radians float64 = (float64(angle - this.Start) * math.Pi / 180); _ = radians
            var cos float64 = math.Cos(float64(radians)); _ = cos
            var sin float64 = math.Sin(float64(radians)); _ = sin
            var sx float32 = max(0.0001, max(this.Base.GDGameLayer_().GdObject.GDObject_().ScaleX, -(this.Base.GDGameLayer_().GdObject.GDObject_().ScaleX))); _ = sx
            var sy float32 = max(0.0001, max(this.Base.GDGameLayer_().GdObject.GDObject_().ScaleY, -(this.Base.GDGameLayer_().GdObject.GDObject_().ScaleY))); _ = sy
            var dx float64 = float64(float32(this.Dx) * sx / this.BaseX); _ = dx
            var dy float64 = float64(float32(this.Dy) * sy / this.BaseY); _ = dy
            if sx != this.LastX || sy != this.LastY {
                child.GDGameLayer_().GdObject.GDObject_().ScaleX *= sx / this.LastX
                child.GDGameLayer_().GdObject.GDObject_().ScaleY *= sy / this.LastY
                child.UpdateSize()
                this.LastX = sx
                this.LastY = sy
            }
            child.SetPosition(this.Base.GDGameLayer_().GdObject.CenterX() + int(int64(math.Floor(float64(dx * cos - dy * sin) + 0.5))) - child.GDGameLayer_().GdObject.GDObject_().Width / 2, this.Base.GDGameLayer_().GdObject.CenterY() + int(int64(math.Floor(float64(dx * sin + dy * cos) + 0.5))) - child.GDGameLayer_().GdObject.GDObject_().Height / 2, child.GetZP())
            child.GDGameLayer_().GdObject.SetAngle(int16((angle + this.Offset)), child)
            child.UpdateGDObject(0)
    }

type Fade struct {
    Channels *JavaTypedMap[int, *Channel]
    Index int
    Channel *Channel
    Initial int
    Target int
    Start int64
    Duration int64
}


func (this *Fade) initFields() {
        
        
        
        
        
        this.Start = time.Now().UnixMilli()
        
}
    

    func NewFade(channels *JavaTypedMap[int, *Channel], index int, target int, duration int64) *Fade {
        this := &Fade{}
        this.initFields()
            this.Channels = channels
            this.Index = index
            this.Channel = channels.Get(index)
            this.Initial = this.Channel.Volume
            this.Target = max(0, min(100, target))
            this.Duration = duration
        return this
    }
    

    func (this *Fade) Step(now int64) bool {
            if this.Channels.Get(this.Index) != this.Channel {
                return true
            }
            var ratio float64 = func() float64 { if this.Duration <= 0 { return 1 }; return min(1, max(0, now - this.Start) / float64(this.Duration)) }(); _ = ratio
            var volume int = int(int64(math.Floor(float64(float64(this.Initial) + float64((this.Target - this.Initial)) * ratio) + 0.5))); _ = volume
            this.Channel.SetVolume(volume)
            this.Channel.VolumeFraction = 0.0
            return ratio >= 1.0
    }

type Response struct {
    Generation int
    Destination string
    Body string
    Continuation []IGDNode
}


func (this *Response) initFields() {
        
        
        
        
}
    

    func NewResponse(generation int, destination string, body string, continuation []IGDNode) *Response {
        this := &Response{}
        this.initFields()
            this.Continuation = continuation
            this.Generation = generation
            this.Destination = destination
            this.Body = body
        return this
    }

