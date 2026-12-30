/*
 *
 * AllBinary Open License Version 1
 * Copyright (c) 2011 AllBinary
 *
 * By agreeing to this license you and any business entity you represent are
 * legally bound to the AllBinary Open License Version 1 legal agreement.
 *
 * You may obtain the AllBinary Open License Version 1 legal agreement from
 * AllBinary or the root directory of AllBinary's AllBinary Platform repository.
 *
 * Created By: Travis Berthelot
 *  
 */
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

type GDGameLayer struct {
javaDesktopSelf any

    MultiPlayerGameLayer
    StringUtil *StringUtil
    FrameUtil *FrameUtil
    ScaleFactorFactory *ScaleFactorFactory
    SCALE_FACTOR int
    SCALE_FACTOR2 int
    QuarterWidth int
    QuarterHeight int
    CombatBaseBehaviorP *CombatBaseBehavior
    InitIndexedAnimationInterfaceArrayP []IIndexedAnimation
    IndexedAnimationInterfaceArrayP []IIndexedAnimation
    ResetAnimationBehavior IResetAnimationBehavior
    VelocityInterface *VelocityProperties
    RealX int64
    RealY int64
    DimensionalBehavior IGDTwodBehavior
    GameLayerList IBasicArrayList
    GameLayerDestroyedList IBasicArrayList
    BehaviorList IBasicArrayList
    RectangleArrayOfArrays [][]*Rectangle
    LinkedGDGameLayerList IBasicArrayList
    TileSurfaces []int
    SpriteMask IGDGameLayer
    MaskSource bool
    Assignment int
    MaskAssignment int
    BitmapText *GDBitmapText
    RectanglePath *GDRectanglePath
    StrokeSurface *GDStrokeSurface
    Abilities *GDAbilityBar
    ScoreField float64
    ViewControl *GDViewControl
    Field *GDMarchingField
    FieldMask *GDMarchingField
    BarMaximum int
    BarValueField float64
    ScrollView *GDScrollView
    ButtonEffect *GDButtonEffect
    StyledText *GDRichText
    PathOverlay *GDPathMotion
    Emitters []*GDParticleEmitter
    TiledImage bool
    Mirrored bool
    UnitWidth int
    FullWidth int
    PanelMargins []int
    PanelTiled bool
    TextureOffsetX float64
    TextureOffsetY float64
    WorldImage []*GDWorldImage
    Recolorizer *GDRecolorizer
    Skeleton *GDSkeletalSprite
    TiledScene *GDTiledScene
    Grid *GDMutableGrid
    PathFrameField bool
    PathOriginX float64
    PathOriginY float64
    HasPathBoxField bool
    PathLeft float64
    PathTop float64
    PathRight float64
    PathBottom float64
    SliderAngle int
    ViewOriginX int
    RenderView *GDRenderView
    LightMap *GDLightMap
    Selector *GDLevelSelector
    Minimap *GDMinimap
    ChatBubble *GDChatBubble
    ViewOriginY int
    ViewZoom float64
    SpriteRasterWidth int
    SpriteRasterHeight int
    ProjectWidth bool
    TitleMenu *GDTitleMenu
    UpgradePicker *GDUpgradePicker
    GamepadTester []*GDGamepadTester
    WeaponHud *GDWeaponHud
    CharacterSelector *GDCharacterSelector
    QuestPanel *GDQuestUI_Panel
    GameOverDialog *GDGameOverDialog
    DialogueBox *GDDialogueBox
    Transition []*GDFlashTransition
    Dialog *GDSettingsDialog
    Shop *GDShopDialog
    FloatingLabel string
    SceneLayerVisible bool
    GdObject IGDObject
    PrimitiveDrawing IAnimation
    ScalableProcessor IScalableBaseProcessor
    MoveProcessor IProcessor
    Processor IProcessor
    VelocityBehavior IVelocityBehaviorBase
    CenteredTextBox bool
    TextChangeListener ITextChangeListener
    PlacementX int
    PlacementY int
    HasPlacement bool
    TimedAnimation int
    AnimationPaused bool
    PausedFrame int
    SingleFrameElapsed int64
    SingleFrameDuration int
    TextEntryActive bool
    TextEntryValue string
}

// The Java class GDGameLayer has subclasses so its variables are this interface
type IGDGameLayer interface {
    IMultiPlayerGameLayer
    GDGameLayer_() *GDGameLayer
    ClipToSprite(source IGDGameLayer, anchorX float64, anchorY float64)
    InitPathDrawing(args ...any)
    InitRectanglePath(width float64, height float64, horizontal float64, vertical float64, clockwise bool, corner string, easing string)
    InitAbilityBar(atlas string, names string, width int, height int, x int, y int, size int, spacing int, vertical bool, keys bool)
    Control() *GDViewControl
    InitField(width int, height int, cellWidth int, cellHeight int)
    InitResourceBar(maximum int, value float64)
    BarValue() float64
    SetBarValue(value float64)
    Score() float64
    SetScore(value float64)
    InitScore(asset string, metrics string, width int, height int, rgb int, value float64)
    InitScrollView(asset string, width int, height int, track int, thumb int)
    TextStyle() *GDRichText
    SetTextGeometry(width int, height int)
    InitBitmapText(image string, metrics string, scale float64, wrap int, tint int, initial string)
    Reflect(source IGDGameLayer, x int, y int, opacity int)
    ConfigureUnits(unitWidth int, width int, height int)
    SetUnits(value float64)
    ConfigurePanel(left int, top int, right int, bottom int, tiled bool)
    InitGrid(image string, atlas string, columns int, rows int, size int, cells string, solid string)
    InitTiledScene(image string, map_ string, mode string, index int, fps float64, speed float64)
    PathBox(x1 int, y1 int, x2 int, y2 int)
    HasPathBox() bool
    PathContact(other IGDGameLayer) bool
    HasPathOrigin() bool
    SpriteOriginX() int
    SpriteOriginY() int
    PathContains(x int, y int) bool
    PathFrame(frame []*GDWorldImage, originX float64, originY float64)
    SetSliderAngle(angle int)
    SliderCoordinate(x int, y int, horizontal bool) int
    InitSelector(resource string, total int, unlocked int, showStars bool, positions []int)
    BeginMap(follow bool, round bool, rotate bool, padding float64, range_ float64, speed float64, left float64, top float64, areaWidth float64, areaHeight float64, shiftX int, shiftY int, elapsed int64)
    ConfigureCharacterSelector(labels []string, bounds []int, animations [][]string)
    ConfigureWeaponHud(width int, height int, hotkeys bool)
    ConfigureUpgradePicker(title string, subtitle string, rerollText string, rerolls int, spacing int, pause bool, darken bool, escape bool)
    ConfigureCenteredText(width int, height int)
    HitTop() int
    HitBottom() int
    ConfigureTextBackdrop(resource string)
    HasCollisionMask() bool
    SetGDObject(gdObject IGDObject)
    Set(gl GL)
    GetVelocityProperties() *VelocityProperties
    SetRotation(angleAdjustment int16)
    GetInitIndexedAnimationInterfaceArray() []IIndexedAnimation
    SetIndexedAnimationInterfaceArray(animationInterface []IIndexedAnimation)
    GetIndexedAnimationInterfaceArray() []IIndexedAnimation
    GetIndexedAnimationInterface() IIndexedAnimation
    GetCombatBaseBehavior() *CombatBaseBehavior
    Damage(damage int, damageType int)
    GetDamage(damageType int) int
    IsDestroyed() bool
    SetDestroyed(destroyed bool)
    Move()
    IsMovingX() int
    IsMovingY() int
    SetPosition(x int, y int, z int)
    AddForceUsingPolarCoordinates(args ...any)
    LinearVelocityAngle() int
    StopForce()
    AddForce(args ...any)
    RememberPlacement()
    RestorePlacement()
    UpdatePosition()
    UpdateSize()
    Process(timeDelta int64)
    UpdateGDObject(timeDelta int64)
    HasAnimationEnded() bool
    ResetFrameTime(animation IIndexedAnimation)
    PauseAnimation()
    ChangeFrame(frame int)
    AdvanceSingleFrame(delta int64, duration int)
    SingleFrameEnded() bool
    ResetAnimation()
    Animate(timeDelta int64)
    UpdateRotation(timeDelta int64)
    SetScaleWidth(value float32)
    SetScalable()
    IsDestination(gdGameLayer IGDGameLayer) bool
    AnimationFrameCount() int
    Paint(graphics IGraphics)
    PaintView(graphics IGraphics, originX int, originY int, captured bool)
    PaintContents(graphics IGraphics, originX int, originY int, captured bool)
    PaintThreed(graphics IGraphics)
    PaintPoints(graphics IGraphics)
    PaintAngle(angle int16, graphics IGraphics)
    PaintDebug(graphics IGraphics)
    SetBasicColor(basicColor *BasicColor)
    SetBackgroundBasicColor(basicColor *BasicColor)
    SetText(args ...any)
    OnMeasure()
    Text() string
    GetDimensionalBehavior() IGDTwodBehavior
    SetValue(value int)
    Value() int
    ToStringAppend(stringBuffer *StringMaker)
    ToString() string
}

func (this *GDGameLayer) GDGameLayer_() *GDGameLayer {
    return this
}

var GDGameLayer_HACK_ANIMATION_NAME string = "ttack"
var GDGameLayer_NO_TILE_SURFACES []int 
var GDGameLayer_NO_WORLD_IMAGE []*GDWorldImage 
var GDGameLayer_SHARED_FRAME_FACTORY []AnimationInterfaceFactoryInterface 
var GDGameLayer_NO_EMITTERS []*GDParticleEmitter 
var GDGameLayer_MAX_ANDROID_SPRITE_EDGE int = 2048

func (this *GDGameLayer) initFields() {
    this.StringUtil = StringUtil_GetInstance()
    this.FrameUtil = FrameUtil_GetInstance()
    this.ScaleFactorFactory = ScaleFactorFactory_GetInstance()
    this.SCALE_FACTOR = this.ScaleFactorFactory.DEFAULT_SCALE_FACTOR
    this.SCALE_FACTOR2 = this.SCALE_FACTOR * 2
    this.QuarterWidth = (this.GetHalfWidth() >> 1) - 1
    this.QuarterHeight = (this.GetHalfHeight() >> 1) - 1
    
    
    this.IndexedAnimationInterfaceArrayP = NullIndexedAnimationFactory_NULL_INDEXED_ANIMATION_ARRAY
    
    
    
    
    
    
    
    
    
    this.LinkedGDGameLayerList = NewBasicArrayListD()
    this.TileSurfaces = (*GDGameLayer_NO_TILE_SURFACES_Access())
    this.SpriteMask = JavaDesktopAs(this.SpriteMask, this)
    
    
    
    this.BitmapText = (*GDBitmapText_EMPTY_Access())
    this.RectanglePath = (*GDRectanglePath_EMPTY_Access())
    this.StrokeSurface = (*GDStrokeSurface_EMPTY_Access())
    this.Abilities = (*GDAbilityBar_EMPTY_Access())
    
    this.ViewControl = (*GDViewControl_EMPTY_Access())
    this.Field = (*GDMarchingField_EMPTY_Access())
    this.FieldMask = (*GDMarchingField_EMPTY_Access())
    
    
    this.ScrollView = (*GDScrollView_EMPTY_Access())
    this.ButtonEffect = (*GDButtonEffect_EMPTY_Access())
    this.StyledText = (*GDRichText_NONE_Access())
    this.PathOverlay = (*GDPathMotion_EMPTY_Access())
    this.Emitters = (*GDGameLayer_NO_EMITTERS_Access())
    
    
    
    
    this.PanelMargins = make([]int, 0)
    
    
    
    this.WorldImage = (*GDGameLayer_NO_WORLD_IMAGE_Access())
    this.Recolorizer = (*GDRecolorizer_EMPTY_Access())
    this.Skeleton = (*GDSkeletalSprite_EMPTY_Access())
    this.TiledScene = (*GDTiledScene_EMPTY_Access())
    this.Grid = (*GDMutableGrid_EMPTY_Access())
    
    
    
    
    
    
    
    
    
    
    this.RenderView = (*GDRenderView_EMPTY_Access())
    this.LightMap = (*GDLightMap_NONE_Access())
    this.Selector = (*GDLevelSelector_NONE_Access())
    this.Minimap = (*GDMinimap_NONE_Access())
    this.ChatBubble = (*GDChatBubble_NONE_Access())
    
    this.ViewZoom = 1.0
    
    
    
    this.TitleMenu = (*GDTitleMenu_EMPTY_Access())
    this.UpgradePicker = (*GDUpgradePicker_EMPTY_Access())
    this.GamepadTester = (*GDGamepadTester_NONE_Access())
    this.WeaponHud = (*GDWeaponHud_EMPTY_Access())
    this.CharacterSelector = (*GDCharacterSelector_EMPTY_Access())
    this.QuestPanel = (*GDQuestUI_Panel_EMPTY_Access())
    this.GameOverDialog = (*GDGameOverDialog_EMPTY_Access())
    this.DialogueBox = (*GDDialogueBox_EMPTY_Access())
    this.Transition = (*GDFlashTransition_NONE_Access())
    this.Dialog = (*GDSettingsDialog_EMPTY_Access())
    this.Shop = (*GDShopDialog_EMPTY_Access())
    this.FloatingLabel = ""
    this.SceneLayerVisible = true
    
    
    this.ScalableProcessor = ScalableBaseProcessor_GetInstance()
    this.MoveProcessor = NewMoveProcessor(this, this)
    this.Processor = this.MoveProcessor
    this.VelocityBehavior = DragVelocityBehavior_Instance
    
    this.TextChangeListener = NewGDTextChangeListener(this, this)
    
    
    
    this.TimedAnimation = -1
    
    
    
    
    
    this.TextEntryValue = ""
}


func (this *GDGameLayer) ClipToSprite(source IGDGameLayer, anchorX float64, anchorY float64) {
source = JavaDesktopDynamic(source)

        if Java_SameObject(source, this) {
            return
        }
        this.SpriteMask = source
        this.MaskAssignment = source.GDGameLayer_().Assignment
        source.GDGameLayer_().MaskSource = true
        source.GDGameLayer_().GdObject.GDObject_().MaskAnchorX = anchorX
        source.GDGameLayer_().GdObject.GDObject_().MaskAnchorY = anchorY
}


func (this *GDGameLayer) InitPathDrawing_1(absolute bool, fill int, outline int, thickness int) {
        this.InitPathDrawing(absolute, fill, outline, thickness, true)
}

// Java overloads of GDGameLayer.initPathDrawing
func (this *GDGameLayer) InitPathDrawing(args ...any) {
    for pass := 0; pass < 2; pass++ {
        if len(args) == 4 && Java_IsArg[bool](args[0], pass) && Java_IsArg[int](args[1], pass) && Java_IsArg[int](args[2], pass) && Java_IsArg[int](args[3], pass) {
            this.InitPathDrawing_1(Java_Arg[bool](args[0]), Java_Arg[int](args[1]), Java_Arg[int](args[2]), Java_Arg[int](args[3]))
            return
        }
        if len(args) == 5 && Java_IsArg[bool](args[0], pass) && Java_IsArg[int](args[1], pass) && Java_IsArg[int](args[2], pass) && Java_IsArg[int](args[3], pass) && Java_IsArg[bool](args[4], pass) {
            this.InitPathDrawing_2(Java_Arg[bool](args[0]), Java_Arg[int](args[1]), Java_Arg[int](args[2]), Java_Arg[int](args[3]), Java_Arg[bool](args[4]))
            return
        }
    }
    panic("No Java overload of GDGameLayer.initPathDrawing for the arguments")
}


func (this *GDGameLayer) InitPathDrawing_2(absolute bool, fill int, outline int, thickness int, clearBetweenFrames bool) {
        var drawing *GDPrimitiveDrawing = NewGDPrimitiveDrawing(); _ = drawing
        drawing.ClearBetweenFrames = clearBetweenFrames
        drawing.Absolute = absolute
        drawing.Color(true, fill)
        drawing.Color(false, outline)
        drawing.OutlineSize = thickness
        this.PrimitiveDrawing = drawing
}


func (this *GDGameLayer) InitRectanglePath(width float64, height float64, horizontal float64, vertical float64, clockwise bool, corner string, easing string) {
        this.RectanglePath = NewGDRectanglePath(this, width, height, horizontal, vertical, clockwise, corner, easing)
}


// throws Exception
func GDGameLayer_RectangleCoordinate(owners IBasicArrayList, property string) int {
owners = JavaDesktopDynamic(owners)

GDGameLayer_EnsureInitialized()

        if owners.Size() == 0 {
            return 0
        }
        var owner IGDGameLayer = func() IGDGameLayer { value := any(owners.Get(0)); if value == nil { var zero IGDGameLayer; return zero }; return value.(IGDGameLayer) }(); _ = owner
        return int(int64(math.Floor(float64(owner.GDGameLayer_().RectanglePath.Value(property)) + 0.5)))
}


// throws Exception
func (this *GDGameLayer) InitAbilityBar(atlas string, names string, width int, height int, x int, y int, size int, spacing int, vertical bool, keys bool) {
        this.Abilities = NewGDAbilityBar(atlas, names, width, height, x, y, size, spacing, vertical, keys)
        this.GdObject.UpdateSize(width, height)
        this.SetWidth(width)
        this.SetHeight(height)
}


func (this *GDGameLayer) Control() *GDViewControl {
        if this.ViewControl == (*GDViewControl_EMPTY_Access()) {
            this.ViewControl = NewGDViewControl()
        }
        return this.ViewControl
}


func (this *GDGameLayer) InitField(width int, height int, cellWidth int, cellHeight int) {
        this.Field = NewGDMarchingField(width, height, cellWidth, cellHeight)
}


// throws Exception
func (this *GDGameLayer) InitResourceBar(maximum int, value float64) {
        this.BarMaximum = maximum
        this.SetBarValue(value)
}


func (this *GDGameLayer) BarValue() float64 {
        return this.BarValueField
}


// throws Exception
func (this *GDGameLayer) SetBarValue(value float64) {
        this.BarValueField = max(0.0, min(value, float64(this.BarMaximum)))
        var frame int = int(int64(math.Floor(float64(this.BarValueField) + 0.5))); _ = frame
        if this.GdObject.SetAnimationByIndex(frame) {
            this.ResetAnimation()
        }
}


func (this *GDGameLayer) Score() float64 {
        return this.ScoreField
}


func (this *GDGameLayer) SetScore(value float64) {
        this.ScoreField = value
        this.BitmapText.SetText("@" + JavaDesktopString((func() string { if value == float64(int64(value)) { return JavaDesktopString(int64(value)) }; return JavaDesktopString(value) }())))
}


// throws Exception
func (this *GDGameLayer) InitScore(asset string, metrics string, width int, height int, rgb int, value float64) {
        this.InitBitmapText(asset, metrics, 1.0, 0, 0xffffff, "")
        this.BitmapText.ColorGlyphs("0123456789-.", rgb)
        this.GdObject.UpdateSize(width, height)
        this.SetWidth(width)
        this.SetHeight(height)
        this.SetScore(value)
}


// throws Exception
func (this *GDGameLayer) InitScrollView(asset string, width int, height int, track int, thumb int) {
        this.ScrollView = NewGDScrollView(asset, width, height, track, thumb)
        this.GdObject.UpdateSize(width, height)
        this.SetWidth(width)
        this.SetHeight(height)
}


func (this *GDGameLayer) TextStyle() *GDRichText {
        if this.StyledText == (*GDRichText_NONE_Access()) {
            this.StyledText = NewGDRichText()
        }
        return this.StyledText
}


func (this *GDGameLayer) SetTextGeometry(width int, height int) {
        this.GdObject.UpdateSize(width, height)
        this.SetWidth(width)
        this.SetHeight(height)
}


// throws Exception
func (this *GDGameLayer) InitBitmapText(image string, metrics string, scale float64, wrap int, tint int, initial string) {
        if this.BitmapText == (*GDBitmapText_EMPTY_Access()) {
            this.BitmapText = NewGDBitmapText(image, metrics, scale, wrap, tint, initial)
        }
}


// throws Exception
func (this *GDGameLayer) Reflect(source IGDGameLayer, x int, y int, opacity int) {
source = JavaDesktopDynamic(source)

        this.Mirrored = true
        var original IGDObject = source.GDGameLayer_().GdObject; _ = original
        this.GdObject.GDObject_().ZOrder = original.GDObject_().ZOrder - 1
        this.SetPosition(x, y, this.GdObject.GDObject_().ZOrder)
        this.GdObject.GDObject_().Opacity = float32(max(0, min(255, opacity)))
        this.GdObject.GDObject_().ScaleX = original.GDObject_().ScaleX
        if original.GDObject_().Animation < len(this.InitIndexedAnimationInterfaceArrayP) {
            this.GdObject.GDObject_().Animation = original.GDObject_().Animation
            this.InitIndexedAnimationInterfaceArrayP[original.GDObject_().Animation].SetFrame(source.GDGameLayer_().InitIndexedAnimationInterfaceArrayP[original.GDObject_().Animation].GetFrame())
        }
        this.GdObject.SetAngle(int16(-original.Angle()), this)
        this.UpdateGDObject(0)
}


func (this *GDGameLayer) ConfigureUnits(unitWidth int, width int, height int) {
        if this.UnitWidth == 0 {
            this.UnitWidth = unitWidth
            this.FullWidth = width
            this.GdObject.UpdateSize(width, height)
        }
}


func (this *GDGameLayer) SetUnits(value float64) {
        if this.UnitWidth > 0 {
            this.GdObject.UpdateSize(int(max(0.0, min(float64(this.FullWidth), value * float64(this.UnitWidth)))), this.GdObject.GDObject_().Height)
        }
}


func (this *GDGameLayer) ConfigurePanel(left int, top int, right int, bottom int, tiled bool) {
        if len(this.PanelMargins) == 0 {
            this.PanelMargins = []int{left, top, right, bottom}
            this.PanelTiled = tiled
        }
}


// throws Exception
func (this *GDGameLayer) InitGrid(image string, atlas string, columns int, rows int, size int, cells string, solid string) {
        this.WorldImage = []*GDWorldImage{NewGDWorldImage(image)}
        this.Grid = NewGDMutableGrid(this, atlas, columns, rows, size, cells, solid)
}


// throws Exception
func (this *GDGameLayer) InitTiledScene(image string, map_ string, mode string, index int, fps float64, speed float64) {
        this.WorldImage = []*GDWorldImage{NewGDWorldImage(image)}
        this.TiledScene = NewGDTiledScene(map_, mode, index, fps, speed)
}


func (this *GDGameLayer) PathBox(x1 int, y1 int, x2 int, y2 int) {
        var sx float64 = float64(max(this.GdObject.GDObject_().ScaleX, -(this.GdObject.GDObject_().ScaleX))); _ = sx
        var sy float64 = float64(max(this.GdObject.GDObject_().ScaleY, -(this.GdObject.GDObject_().ScaleY))); _ = sy
        this.PathLeft = (float64(min(x1, x2)) - this.PathOriginX) * sx
        this.PathTop = (float64(min(y1, y2)) - this.PathOriginY) * sy
        this.PathRight = (float64(max(x1, x2)) - this.PathOriginX) * sx
        this.PathBottom = (float64(max(y1, y2)) - this.PathOriginY) * sy
        this.HasPathBoxField = true
}


func (this *GDGameLayer) HasPathBox() bool {
        return this.HasPathBoxField && int(this.GdObject.Angle()) == 0
}


func (this *GDGameLayer) PathContact(other IGDGameLayer) bool {
other = JavaDesktopDynamic(other)

        return float64(this.GetXP()) + this.PathRight >= float64(other.GetXP()) + other.GDGameLayer_().PathLeft && float64(other.GetXP()) + other.GDGameLayer_().PathRight >= float64(this.GetXP()) + this.PathLeft && float64(this.GetYP()) + this.PathBottom >= float64(other.GetYP()) + other.GDGameLayer_().PathTop && float64(other.GetYP()) + other.GDGameLayer_().PathBottom >= float64(this.GetYP()) + this.PathTop
}


func (this *GDGameLayer) HasPathOrigin() bool {
        return this.PathFrameField && (this.PathOriginX != 0.0 || this.PathOriginY != 0.0)
}


func (this *GDGameLayer) SpriteOriginX() int {
        return int(int64(math.Floor(float64(this.PathOriginX * float64(max(this.GdObject.GDObject_().ScaleX, -(this.GdObject.GDObject_().ScaleX)))) + 0.5)))
}


func (this *GDGameLayer) SpriteOriginY() int {
        return int(int64(math.Floor(float64(this.PathOriginY * float64(max(this.GdObject.GDObject_().ScaleY, -(this.GdObject.GDObject_().ScaleY)))) + 0.5)))
}


func (this *GDGameLayer) PathContains(x int, y int) bool {
        var sx float64 = float64(max(this.GdObject.GDObject_().ScaleX, -(this.GdObject.GDObject_().ScaleX))); _ = sx
        var sy float64 = float64(max(this.GdObject.GDObject_().ScaleY, -(this.GdObject.GDObject_().ScaleY))); _ = sy
        var dx float64 = float64(x - this.GetXP()) + this.PathOriginX * sx; _ = dx
        var dy float64 = float64(y - this.GetYP()) + this.PathOriginY * sy; _ = dy
        return dx >= 0.0 && dx < float64(this.GdObject.GDObject_().Width) * sx && dy >= 0.0 && dy < float64(this.GdObject.GDObject_().Height) * sy
}


func (this *GDGameLayer) PathFrame(frame []*GDWorldImage, originX float64, originY float64) {
        this.HasPathBoxField = false
        this.WorldImage = frame
        this.PathFrameField = true
        this.PathOriginX = originX
        this.PathOriginY = originY
}


func (this *GDGameLayer) SetSliderAngle(angle int) {
        this.SliderAngle = func() int { if GDCameraProjection_GetInstance().SupportsSliderRotation() { return angle }; return 0 }()
}


func (this *GDGameLayer) SliderCoordinate(x int, y int, horizontal bool) int {
        if this.SliderAngle == 0 {
            return func() int { if horizontal { return x }; return y }()
        }
        var centerX float64 = float64((this.GetXP() + this.GetX2())) * 0.5; _ = centerX
        var centerY float64 = float64((this.GetYP() + this.GetY2())) * 0.5; _ = centerY
        var angle float64 = (float64(this.SliderAngle) * math.Pi / 180); _ = angle
        var dx float64 = float64(x) - centerX; _ = dx
        var dy float64 = float64(y) - centerY; _ = dy
        return int(int64(math.Floor(float64(func() float64 { if horizontal { return centerX + dx * math.Cos(float64(angle)) + dy * math.Sin(float64(angle)) }; return centerY - dx * math.Sin(float64(angle)) + dy * math.Cos(float64(angle)) }()) + 0.5)))
}


// throws Exception
func (this *GDGameLayer) InitSelector(resource string, total int, unlocked int, showStars bool, positions []int) {
        if this.Selector == (*GDLevelSelector_NONE_Access()) {
            this.Selector = NewGDLevelSelector(resource, total, unlocked, showStars, positions)
        }
}


func (this *GDGameLayer) BeginMap(follow bool, round bool, rotate bool, padding float64, range_ float64, speed float64, left float64, top float64, areaWidth float64, areaHeight float64, shiftX int, shiftY int, elapsed int64) {
        if this.Minimap == (*GDMinimap_NONE_Access()) {
            this.Minimap = NewGDMinimap()
        }
        this.Minimap.Begin(this, follow, round, rotate, padding, range_, speed, left, top, areaWidth, areaHeight, shiftX, shiftY, elapsed)
}


func (this *GDGameLayer) ConfigureCharacterSelector(labels []string, bounds []int, animations [][]string) {
        this.GdObject.UpdateSize(bounds[0], bounds[1])
        this.UpdateSize()
        this.CharacterSelector = NewGDCharacterSelector(labels, bounds, animations)
}


func (this *GDGameLayer) ConfigureWeaponHud(width int, height int, hotkeys bool) {
        this.GdObject.GDObject_().Width = width
        this.GdObject.GDObject_().Height = height
        this.WeaponHud = NewGDWeaponHud(width, height, hotkeys)
}


func (this *GDGameLayer) ConfigureUpgradePicker(title string, subtitle string, rerollText string, rerolls int, spacing int, pause bool, darken bool, escape bool) {
        this.UpgradePicker = NewGDUpgradePicker(title, subtitle, rerollText, rerolls, spacing, pause, darken, escape)
}


func (this *GDGameLayer) ConfigureCenteredText(width int, height int) {
        this.CenteredTextBox = true
        this.GdObject.GDObject_().Width = width
        this.GdObject.GDObject_().Height = height
        this.UpdateSize()
}


func (this *GDGameLayer) HitTop() int {
        return this.GetYP() - (func() int { if this.CenteredTextBox { return this.GdObject.GDObject_().Height / 2 }; return 0 }())
}


func (this *GDGameLayer) HitBottom() int {
        return this.GetY2() - (func() int { if this.CenteredTextBox { return this.GdObject.GDObject_().Height / 2 }; return 0 }())
}


// throws Exception
func (this *GDGameLayer) ConfigureTextBackdrop(resource string) {
        GDCameraProjection_GetInstance().TextBackdrop(this, resource)
}


func NewGDGameLayer(primitiveDrawing IAnimation, gameLayerList IBasicArrayList, gameLayerDestroyedList IBasicArrayList, behaviorList IBasicArrayList, velocityInterface *VelocityProperties, remoteInfo *RemoteInfo, groupInterface []*Group, gdName string, animationInterfaceFactoryInterfaceArray []AnimationInterfaceFactoryInterface, proceduralAnimationInterfaceFactoryInterfaceArray []BasicAnimationInterfaceFactoryInterface, layerInfo *Rectangle, rectangleArrayOfArrays [][]*Rectangle, viewPosition IViewPosition, gdObject IGDObject, animationBehavior IGDAnimationBehaviorBase, rotationAdjustment bool) *GDGameLayer {
primitiveDrawing = JavaDesktopDynamic(primitiveDrawing)

gameLayerList = JavaDesktopDynamic(gameLayerList)

gameLayerDestroyedList = JavaDesktopDynamic(gameLayerDestroyedList)

behaviorList = JavaDesktopDynamic(behaviorList)

viewPosition = JavaDesktopDynamic(viewPosition)

gdObject = JavaDesktopDynamic(gdObject)

animationBehavior = JavaDesktopDynamic(animationBehavior)

javaObject := new(GDGameLayer)
 return JavaInit_NewGDGameLayer(javaObject, javaObject, primitiveDrawing, gameLayerList, gameLayerDestroyedList, behaviorList, velocityInterface, remoteInfo, groupInterface, gdName, animationInterfaceFactoryInterfaceArray, proceduralAnimationInterfaceFactoryInterfaceArray, layerInfo, rectangleArrayOfArrays, viewPosition, gdObject, animationBehavior, rotationAdjustment) }
func JavaInit_NewGDGameLayer(this *GDGameLayer, javaSelf any, primitiveDrawing IAnimation, gameLayerList IBasicArrayList, gameLayerDestroyedList IBasicArrayList, behaviorList IBasicArrayList, velocityInterface *VelocityProperties, remoteInfo *RemoteInfo, groupInterface []*Group, gdName string, animationInterfaceFactoryInterfaceArray []AnimationInterfaceFactoryInterface, proceduralAnimationInterfaceFactoryInterfaceArray []BasicAnimationInterfaceFactoryInterface, layerInfo *Rectangle, rectangleArrayOfArrays [][]*Rectangle, viewPosition IViewPosition, gdObject IGDObject, animationBehavior IGDAnimationBehaviorBase, rotationAdjustment bool) *GDGameLayer {
primitiveDrawing = JavaDesktopDynamic(primitiveDrawing)

gameLayerList = JavaDesktopDynamic(gameLayerList)

gameLayerDestroyedList = JavaDesktopDynamic(gameLayerDestroyedList)

behaviorList = JavaDesktopDynamic(behaviorList)

viewPosition = JavaDesktopDynamic(viewPosition)

this.javaDesktopSelf = javaSelf

gdObject = JavaDesktopDynamic(gdObject)

animationBehavior = JavaDesktopDynamic(animationBehavior)

GDGameLayer_EnsureInitialized()

    
        JavaInit_NewMultiPlayerGameLayer(&this.MultiPlayerGameLayer, javaSelf, remoteInfo, groupInterface, gdName, layerInfo, viewPosition)
        this.initFields()
        this.PrimitiveDrawing = primitiveDrawing
        this.GameLayerList = gameLayerList
        this.GameLayerDestroyedList = gameLayerDestroyedList
        this.BehaviorList = behaviorList
        this.GdObject = gdObject
        this.AnimationPaused = false
        this.ProjectWidth = false
        this.VelocityInterface = velocityInterface
        this.InitPositionXYZ(this.GdObject.GDObject_().XP, this.GdObject.GDObject_().YP, this.GdObject.GDObject_().ZOrder)
        this.InitPosition()
        this.WorldImage = gdObject.GDObject_().SharedFrame
        var factories []AnimationInterfaceFactoryInterface = func() []AnimationInterfaceFactoryInterface { if len(this.WorldImage) == 0 { return animationInterfaceFactoryInterfaceArray }; return (*GDGameLayer_SHARED_FRAME_FACTORY_Access()) }(); _ = factories
        var size int = len(factories); _ = size
        var spriteProjection IGDCameraProjection = GDCameraProjection_GetInstance(); _ = spriteProjection
        var rasterLimit int = func() int { if AndroidUtil_IsAndroid() { return GDGameLayer_MAX_ANDROID_SPRITE_EDGE }; return Integer_MAX_VALUE }(); _ = rasterLimit
        var targetWidth int = this.GdObject.WidthValue(NullGraphics_NULL_GRAPHICS); _ = targetWidth
        var targetHeight int = this.GdObject.HeightValue(NullGraphics_NULL_GRAPHICS); _ = targetHeight
        var longestSide int = max(targetWidth, targetHeight); _ = longestSide
        if longestSide > rasterLimit && targetWidth > 0 && targetHeight > 0 {
            this.SpriteRasterWidth = max(1, int((int64(targetWidth) * int64(rasterLimit) / int64(longestSide))))
            this.SpriteRasterHeight = max(1, int((int64(targetHeight) * int64(rasterLimit) / int64(longestSide))))
        } else {
            this.SpriteRasterWidth = 0
            this.SpriteRasterHeight = 0
        }
        for index := int(0); index < size; index++ {
            var animationName string = this.GdObject.GetAnimationFromIndex(index); _ = animationName
            var scaleProperties *ScaleProperties = NewScaleProperties(); _ = scaleProperties
            scaleProperties.ScaleX = this.GdObject.GDObject_().InitScaleX * this.GdObject.GDObject_().CustomScale
            scaleProperties.ScaleY = this.GdObject.GDObject_().InitScaleY * this.GdObject.GDObject_().CustomScale
            scaleProperties.ScaleWidth = func() int { if this.SpriteRasterWidth > 0 { return this.SpriteRasterWidth }; return targetWidth }()
            scaleProperties.ScaleHeight = func() int { if this.SpriteRasterHeight > 0 { return this.SpriteRasterHeight }; return targetHeight }()
            if this.SpriteRasterWidth == 0 && animationName != StringUtil_GetInstance().EMPTY_STRING && strings.Index(animationName, string(GDGameLayer_HACK_ANIMATION_NAME)) >= 0 {
                scaleProperties.ShouldScale = true
            }
            if !(func() bool { _, ok := any(factories[index]).(*CustomTextBoxIndexedAnimationFactory); return ok }()) {
                factories[index].SetInitialScale(scaleProperties)
            }
        }
        this.InitIndexedAnimationInterfaceArrayP = animationBehavior.Init(this.GdObject, factories)
        for animation := range Java_DesktopRange[IIndexedAnimation](this.InitIndexedAnimationInterfaceArrayP) { _ = animation;
            spriteProjection.PrepareSprite(animation)
        }
        this.SetIndexedAnimationInterfaceArray(this.InitIndexedAnimationInterfaceArrayP)
        if this.InitIndexedAnimationInterfaceArrayP[0].GetSize() >= 90 && rotationAdjustment {
            this.ResetAnimationBehavior = ResetRotationAnimationBehavior_GetInstance()
        } else {
            this.ResetAnimationBehavior = ResetAnimationBehavior_GetInstance()
        }
        animationBehavior.Add(this)
        var dimensionalBehavior IGDTwodBehavior; _ = dimensionalBehavior
        if len(this.InitIndexedAnimationInterfaceArrayP) > 0 && this.InitIndexedAnimationInterfaceArrayP[0].IsThreed() {
            dimensionalBehavior = NewGDThreedBehavior(animationBehavior, func() []IRotationAnimation { value := any(this.InitIndexedAnimationInterfaceArrayP); if value == nil { var zero []IRotationAnimation; return zero }; return value.([]IRotationAnimation) }())
        } else {
            dimensionalBehavior = NewGDTwodBehavior(animationBehavior)
        }
        this.DimensionalBehavior = dimensionalBehavior
        this.CombatBaseBehaviorP = NewCombatBaseBehavior(DamageableBaseBehavior_GetInstance(), NewGDDestroyableSimpleBehavior(this))
        this.DimensionalBehavior.Reset(this, gdObject)
        this.RectangleArrayOfArrays = rectangleArrayOfArrays
    return this
}


func (this *GDGameLayer) HasCollisionMask() bool {
        if this.RectangleArrayOfArrays != nil && len(this.RectangleArrayOfArrays) > 0 && len(this.RectangleArrayOfArrays[0]) > 0 {
            return true
        } else {
            return false
        }
    panic("unreachable")
}


// throws Exception
func (this *GDGameLayer) SetGDObject(gdObject IGDObject) {
gdObject = JavaDesktopDynamic(gdObject)

        this.Assignment++
        this.GamepadTester = (*GDGamepadTester_NONE_Access())
        this.StrokeSurface = (*GDStrokeSurface_EMPTY_Access())
        if this.Skeleton != (*GDSkeletalSprite_EMPTY_Access()) {
            this.Skeleton = (*GDSkeletalSprite_EMPTY_Access())
            this.WorldImage = (*GDGameLayer_NO_WORLD_IMAGE_Access())
        }
        this.SpriteMask = JavaDesktopAs(this.SpriteMask, this)
        this.MaskSource = false
        var size int = len(this.InitIndexedAnimationInterfaceArrayP); _ = size
        for index := int(0); index < size; index++ {
            this.ResetFrameTime(this.InitIndexedAnimationInterfaceArrayP[index])
            this.InitIndexedAnimationInterfaceArrayP[index].SetFrame(this.FrameUtil.GetFrameForAngle(int16(Java_Int(0)), 1))
        }
        gdObject.GDObject_().AngleP = this.GdObject.GDObject_().AngleP
        this.DimensionalBehavior.GetAnimationBehavior().SetAnimationArray(this.InitIndexedAnimationInterfaceArrayP)
        this.SetIndexedAnimationInterfaceArray(this.InitIndexedAnimationInterfaceArrayP)
        this.DimensionalBehavior.Reset(this, gdObject)
        this.GdObject = gdObject
        this.AnimationPaused = false
        this.ProjectWidth = false
        this.Recolorizer = (*GDRecolorizer_EMPTY_Access())
        this.Mirrored = false
        this.Emitters = (*GDGameLayer_NO_EMITTERS_Access())
        this.InitPositionXYZ(this.GdObject.GDObject_().XP, this.GdObject.GDObject_().YP, this.GdObject.GDObject_().ZOrder)
        this.InitPosition()
        this.SetDestroyed(false)
}


// throws Exception
func (this *GDGameLayer) Set(gl GL) {
gl = JavaDesktopDynamic(gl)

        var size int = len(this.InitIndexedAnimationInterfaceArrayP); _ = size
        var openGLSurfaceChangedInterface OpenGLSurfaceChangedInterface; _ = openGLSurfaceChangedInterface
        for index := int(0); index < size; index++ {
            openGLSurfaceChangedInterface = func() OpenGLSurfaceChangedInterface { value := any(this.InitIndexedAnimationInterfaceArrayP[index]); if value == nil { var zero OpenGLSurfaceChangedInterface; return zero }; return value.(OpenGLSurfaceChangedInterface) }()
            openGLSurfaceChangedInterface.Set(gl)
        }
}


func (this *GDGameLayer) GetVelocityProperties() *VelocityProperties {
        return this.VelocityInterface
}


func (this *GDGameLayer) SetRotation(angleAdjustment int16) {
        this.DimensionalBehavior.GetAnimationBehavior().SetRotation(this, angleAdjustment)
}


func (this *GDGameLayer) GetInitIndexedAnimationInterfaceArray() []IIndexedAnimation {
        return this.InitIndexedAnimationInterfaceArrayP
}


func (this *GDGameLayer) SetIndexedAnimationInterfaceArray(animationInterface []IIndexedAnimation) {
        this.IndexedAnimationInterfaceArrayP = animationInterface
}


func (this *GDGameLayer) GetIndexedAnimationInterfaceArray() []IIndexedAnimation {
        return this.IndexedAnimationInterfaceArrayP
}


func (this *GDGameLayer) GetIndexedAnimationInterface() IIndexedAnimation {
        return this.IndexedAnimationInterfaceArrayP[this.GdObject.GDObject_().Animation]
}


func (this *GDGameLayer) GetCombatBaseBehavior() *CombatBaseBehavior {
        return this.CombatBaseBehaviorP
}


// throws Exception
func (this *GDGameLayer) Damage(damage int, damageType int) {
        this.CombatBaseBehaviorP.GetDamageableBaseBehavior().Damage(damage, damageType)
}


// throws Exception
func (this *GDGameLayer) GetDamage(damageType int) int {
        return this.CombatBaseBehaviorP.GetDamageableBaseBehavior().GetDamage(damageType)
}


// throws Exception
func (this *GDGameLayer) IsDestroyed() bool {
        return this.CombatBaseBehaviorP.GetDestroyableBaseBehavior().IsDestroyed()
}


// throws Exception
func (this *GDGameLayer) SetDestroyed(destroyed bool) {
        this.GameLayerList.Remove(this)
        this.GameLayerDestroyedList.Add(this)
        this.CombatBaseBehaviorP.GetDestroyableBaseBehavior().SetDestroyed(destroyed)
}


func (this *GDGameLayer) Move() {
        var velocityX int64 = this.VelocityInterface.GetVelocityXBasicDecimalP().GetUnscaled(); _ = velocityX
        var velocityY int64 = this.VelocityInterface.GetVelocityYBasicDecimalP().GetUnscaled(); _ = velocityY
        this.RealX = this.RealX + velocityX
        this.RealY = this.RealY + velocityY
        var scaleFactorValue int = this.ScaleFactorFactory.DEFAULT_SCALE_VALUE; _ = scaleFactorValue
        var x int = int((this.RealX / int64(scaleFactorValue))); _ = x
        var y int = int((this.RealY / int64(scaleFactorValue))); _ = y
        this.MultiPlayerGameLayer.SetPosition(x, y, this.Z)
}


func (this *GDGameLayer) IsMovingX() int {
        return (this.VelocityInterface.GetVelocityXBasicDecimalP().GetScaled() / this.SCALE_FACTOR)
}


func (this *GDGameLayer) IsMovingY() int {
        return (this.VelocityInterface.GetVelocityYBasicDecimalP().GetScaled() / this.SCALE_FACTOR)
}


func (this *GDGameLayer) SetPosition(x int, y int, z int) {
        this.MultiPlayerGameLayer.SetPosition(x, y, z)
        var scaleFactorValue int = ScaleFactorFactory_GetInstance().DEFAULT_SCALE_VALUE; _ = scaleFactorValue
        this.RealX = int64(x * scaleFactorValue)
        this.RealY = int64(y * scaleFactorValue)
}


func (this *GDGameLayer) AddForceUsingPolarCoordinates_1(angle float64, length float64, clearing float64) {
        this.AddForceUsingPolarCoordinates(float32(angle), float32(length), float32(clearing))
}

// Java overloads of GDGameLayer.AddForceUsingPolarCoordinates
func (this *GDGameLayer) AddForceUsingPolarCoordinates(args ...any) {
    for pass := 0; pass < 2; pass++ {
        if len(args) == 3 && Java_IsArg[float64](args[0], pass) && Java_IsArg[float64](args[1], pass) && Java_IsArg[float64](args[2], pass) {
            this.AddForceUsingPolarCoordinates_1(Java_Arg[float64](args[0]), Java_Arg[float64](args[1]), Java_Arg[float64](args[2]))
            return
        }
        if len(args) == 3 && Java_IsArg[float32](args[0], pass) && Java_IsArg[float32](args[1], pass) && Java_IsArg[float32](args[2], pass) {
            this.AddForceUsingPolarCoordinates_2(Java_Arg[float32](args[0]), Java_Arg[float32](args[1]), Java_Arg[float32](args[2]))
            return
        }
    }
    panic("No Java overload of GDGameLayer.AddForceUsingPolarCoordinates for the arguments")
}


func (this *GDGameLayer) AddForceUsingPolarCoordinates_2(angle float32, length float32, clearing float32) {
        var adjustedAngle int16 = int16(angle); _ = adjustedAngle
        for int(adjustedAngle) > 359 {
            adjustedAngle = int16(int(adjustedAngle) - 360)
        }
        for int(adjustedAngle) < 0 {
            adjustedAngle = int16(int(adjustedAngle) + 360)
        }
        this.GdObject.GDObject_().ForceAngle = int(adjustedAngle)
        this.VelocityInterface.SetVelocityi(int64(length) * int64(this.SCALE_FACTOR2), int(adjustedAngle), 0)
        if clearing == 1.0 {
            if this.Processor == this.MoveProcessor {
                this.Processor = NewMoveAndUpdateProcessor(this, this)
            }
        }
}


func (this *GDGameLayer) LinearVelocityAngle() int {
        var vx int64 = this.GetVelocityProperties().GetVelocityXBasicDecimalP().GetUnscaled(); _ = vx
        var vy int64 = this.GetVelocityProperties().GetVelocityYBasicDecimalP().GetUnscaled(); _ = vy
        return int(int64(math.Floor(float64((float64(math.Atan2(float64(vy), float64(vx))) * 180 / math.Pi)) + 0.5)))
}


func (this *GDGameLayer) StopForce() {
        this.VelocityInterface.SetVelocityi(0, 0, 0)
}


func (this *GDGameLayer) AddForce_1(x float64, y float64) {
        this.AddForce(int(int64(math.Floor(float64(x) + 0.5))), int(int64(math.Floor(float64(y) + 0.5))))
}

// Java overloads of GDGameLayer.AddForce
func (this *GDGameLayer) AddForce(args ...any) {
    for pass := 0; pass < 2; pass++ {
        if len(args) == 2 && Java_IsArg[float64](args[0], pass) && Java_IsArg[float64](args[1], pass) {
            this.AddForce_1(Java_Arg[float64](args[0]), Java_Arg[float64](args[1]))
            return
        }
        if len(args) == 2 && Java_IsArg[int](args[0], pass) && Java_IsArg[int](args[1], pass) {
            this.AddForce_2(Java_Arg[int](args[0]), Java_Arg[int](args[1]))
            return
        }
    }
    panic("No Java overload of GDGameLayer.AddForce for the arguments")
}


func (this *GDGameLayer) AddForce_2(x int, y int) {
        this.VelocityInterface.GetVelocityXBasicDecimalP().Setint(x * this.SCALE_FACTOR2)
        this.VelocityInterface.GetVelocityYBasicDecimalP().Setint(y * this.SCALE_FACTOR2)
}


func (this *GDGameLayer) RememberPlacement() {
        this.PlacementX = this.GdObject.GDObject_().XP
        this.PlacementY = this.GdObject.GDObject_().YP
        this.HasPlacement = true
}


func (this *GDGameLayer) RestorePlacement() {
        if this.TitleMenu != (*GDTitleMenu_EMPTY_Access()) {
            this.TitleMenu.Reset(this)
        }
        if this.UpgradePicker != (*GDUpgradePicker_EMPTY_Access()) {
            this.UpgradePicker.Reset()
        }
        if this.CharacterSelector != (*GDCharacterSelector_EMPTY_Access()) {
            this.CharacterSelector.Reset()
        }
        if this.GameOverDialog != (*GDGameOverDialog_EMPTY_Access()) {
            this.GameOverDialog.Reset()
        }
        if this.DialogueBox != (*GDDialogueBox_EMPTY_Access()) {
            this.DialogueBox.Reset()
        }
        this.Transition = (*GDFlashTransition_NONE_Access())
        this.TextEntryActive = false
        this.TextEntryValue = ""
        if this.Dialog != (*GDSettingsDialog_EMPTY_Access()) {
            this.Dialog.Reset(this)
        }
        if this.Shop != (*GDShopDialog_EMPTY_Access()) {
            this.Shop.Reset(this)
        }
        this.FloatingLabel = ""
        if this.HasPlacement {
            this.GdObject.SetX(this.PlacementX)
            this.GdObject.SetY(this.PlacementY)
            this.UpdatePosition()
        }
}


func (this *GDGameLayer) UpdatePosition() {
        this.SetPosition(this.GdObject.GDObject_().XP, this.GdObject.GDObject_().YP, this.GdObject.GDObject_().ZOrder)
}


func (this *GDGameLayer) UpdateSize() {
        this.SetWidth(this.GdObject.GDObject_().Width)
        this.SetHeight(this.GdObject.GDObject_().Height)
}


// throws Exception
func (this *GDGameLayer) Process(timeDelta int64) {
        this.Processor.Processt(timeDelta)
}


func (this *GDGameLayer) UpdateGDObject(timeDelta int64) {
        this.GdObject.SetX(this.X)
        this.GdObject.SetY(this.Y)
        this.UpdateRotation(timeDelta)
        var opacity int = int(this.GdObject.GDObject_().Opacity); _ = opacity
        if opacity < 0 {
            opacity = 0
        }
        var size int = len(this.InitIndexedAnimationInterfaceArrayP); _ = size
        for index := int(0); index < size; index++ {
            this.InitIndexedAnimationInterfaceArrayP[index].SetAlpha(opacity)
            this.ScalableProcessor.Process(this, this.InitIndexedAnimationInterfaceArrayP[index])
            if this.GdObject.GDObject_().BasicColor != BasicColorFactory_GetInstance().NULL_COLOR {
                this.InitIndexedAnimationInterfaceArrayP[index].ChangeBasicColor(this.GdObject.GDObject_().BasicColor)
            }
        }
}


// throws Exception
func (this *GDGameLayer) HasAnimationEnded() bool {
        var current IIndexedAnimation = this.InitIndexedAnimationInterfaceArrayP[this.GdObject.GDObject_().Animation]; _ = current
        return GDIndividualAnimationBehavior_HasAnimationEnded(current)
}


func (this *GDGameLayer) ResetFrameTime(animation IIndexedAnimation) {
animation = JavaDesktopDynamic(animation)

        if func() bool { _, ok := any(animation.GetAnimationBehavior()).(*IndexedAnimationBehavior); return ok }() {
            var behavior *IndexedAnimationBehavior = func() *IndexedAnimationBehavior { value := any(animation.GetAnimationBehavior()); if value == nil { var zero *IndexedAnimationBehavior; return zero }; return value.(*IndexedAnimationBehavior) }(); _ = behavior
            behavior.ElapsedTime = 0
        }
}


func (this *GDGameLayer) PauseAnimation() {
        this.PausedFrame = this.GetIndexedAnimationInterface().GetFrame()
        this.AnimationPaused = true
}


func (this *GDGameLayer) ChangeFrame(frame int) {
        this.GetIndexedAnimationInterface().SetFrame(frame)
        this.PausedFrame = frame
}


func (this *GDGameLayer) AdvanceSingleFrame(delta int64, duration int) {
        if this.TimedAnimation != this.GdObject.GDObject_().Animation {
            this.TimedAnimation = this.GdObject.GDObject_().Animation
            this.SingleFrameElapsed = 0
        }
        this.SingleFrameDuration = duration
        if !this.AnimationPaused && duration >= 0 && this.SingleFrameElapsed < int64(duration) {
            this.SingleFrameElapsed += int64(math.Floor(float64(float64(delta) * max(float64(this.GdObject.GDObject_().TimeScale), -(float64(this.GdObject.GDObject_().TimeScale)))) + 0.5))
        }
}


// throws Exception
func (this *GDGameLayer) SingleFrameEnded() bool {
        if this.TimedAnimation != this.GdObject.GDObject_().Animation {
            return false
        }
        return this.SingleFrameDuration >= 0 && this.SingleFrameElapsed >= int64(this.SingleFrameDuration)
}


func (this *GDGameLayer) ResetAnimation() {
        this.PausedFrame = 0
        this.TimedAnimation = -1
        this.ResetFrameTime(this.InitIndexedAnimationInterfaceArrayP[this.GdObject.GDObject_().Animation])
        this.ResetAnimationBehavior.ResetAnimation(this.IndexedAnimationInterfaceArrayP, this.GdObject.GDObject_().Animation)
}


// throws Exception
func (this *GDGameLayer) Animate(timeDelta int64) {
        this.VelocityBehavior.Reduce(this.VelocityInterface, 30, 100)
        if this.GdObject.GDObject_().Video != (*GDVideoTimeline_EMPTY_Access()) {
            var clip *GDVideoTimeline = this.GdObject.GDObject_().Video; _ = clip
            clip.Advance(timeDelta)
            this.GdObject.GDObject_().Animation = clip.Strip()
            this.ChangeFrame(clip.Offset())
        } else if this.AnimationPaused {
            var current IIndexedAnimation = this.GetIndexedAnimationInterface(); _ = current
            if current.GetFrame() != this.PausedFrame && this.PausedFrame >= 0 && this.PausedFrame < current.GetSize() {
                current.SetFrame(this.PausedFrame)
            }
        } else {
            this.DimensionalBehavior.GetAnimationBehavior().Animate(this.GdObject, this.InitIndexedAnimationInterfaceArrayP, timeDelta)
        }
        this.PrimitiveDrawing.NextFrame()
}


func (this *GDGameLayer) UpdateRotation(timeDelta int64) {
        this.DimensionalBehavior.UpdateRotation(this, timeDelta)
}


func (this *GDGameLayer) SetScaleWidth(value float32) {
        this.GdObject.GDObject_().ScaleX = value
        this.ProjectWidth = GDCameraProjection_GetInstance().SupportsWidthScale() && this.ScalableProcessor == ScalableBaseProcessor_GetInstance()
        if !this.ProjectWidth {
            this.SetScalable()
            this.UpdateGDObject(0)
        }
        this.UpdateSize()
}


func (this *GDGameLayer) SetScalable() {
        this.ProjectWidth = false
        if this.ScalableProcessor == ScalableBaseProcessor_GetInstance() {
            var size int = len(this.InitIndexedAnimationInterfaceArrayP); _ = size
            for index := int(0); index < size; index++ {
                this.InitIndexedAnimationInterfaceArrayP[index].SetMaxScale(5.0, 5.0)
            }
        }
        this.ScalableProcessor = ScalableProcessor_GetInstance()
}


// throws Exception
func (this *GDGameLayer) IsDestination(gdGameLayer IGDGameLayer) bool {
gdGameLayer = JavaDesktopDynamic(gdGameLayer)

        panic(errors.New(fmt.Sprint()))
}


// throws Exception
func (this *GDGameLayer) AnimationFrameCount() int {
        return this.GetIndexedAnimationInterface().GetSize()
}


func (this *GDGameLayer) Paint(graphics IGraphics) {
graphics = JavaDesktopDynamic(graphics)

        this.PaintView(graphics, this.ViewOriginX, this.ViewOriginY, false)
}


func (this *GDGameLayer) PaintView(graphics IGraphics, originX int, originY int, captured bool) {
graphics = JavaDesktopDynamic(graphics)

        if this.MaskSource {
            return
        }
        var source IGDGameLayer = this.SpriteMask; _ = source
        if Java_SameObject(source, this) || !source.GDGameLayer_().MaskSource || source.GDGameLayer_().Assignment != this.MaskAssignment {
            this.PaintContents(graphics, originX, originY, captured)
            return
        }
        var mask IGDObject = source.GDGameLayer_().GdObject; _ = mask
        var width int = int(math.Floor(float64(float32(mask.GDObject_().Width) * max(mask.GDObject_().ScaleX, -(mask.GDObject_().ScaleX))) + 0.5)); _ = width
        var height int = int(math.Floor(float64(float32(mask.GDObject_().Height) * max(mask.GDObject_().ScaleY, -(mask.GDObject_().ScaleY))) + 0.5)); _ = height
        if width <= 0 || height <= 0 {
            return
        }
        var x int = source.GetXP() - (func() int { if captured { return originX }; return source.GDGameLayer_().ViewOriginX }()) - int(int64(math.Floor(float64(float64(width) * mask.GDObject_().MaskAnchorX) + 0.5))); _ = x
        var y int = source.GetYP() - (func() int { if captured { return originY }; return source.GDGameLayer_().ViewOriginY }()) - int(int64(math.Floor(float64(float64(height) * mask.GDObject_().MaskAnchorY) + 0.5))); _ = y
        var clipX int = graphics.GetClipX(); _ = clipX
        var clipY int = graphics.GetClipY(); _ = clipY
        var clipWidth int = graphics.GetClipWidth(); _ = clipWidth
        var clipHeight int = graphics.GetClipHeight(); _ = clipHeight
        var projection IGDCameraProjection = GDCameraProjection_GetInstance(); _ = projection
        var saved int = projection.ClipViewport(graphics, x, y, width, height); _ = saved
        if tryControl1 := func() (tryControl1 int) {
            defer func() {
            projection.RestoreViewport(graphics, saved, clipX, clipY, clipWidth, clipHeight)
            }()
            this.PaintContents(graphics, originX, originY, captured)
            return
        }(); tryControl1 == 1 {
            return
        }
}


func (this *GDGameLayer) PaintContents(graphics IGraphics, originX int, originY int, captured bool) {
graphics = JavaDesktopDynamic(graphics)

        if !this.SceneLayerVisible {
            return
        }
        if len(this.Transition) != 0 {
            this.Transition[0].Paint(graphics)
            return
        }
        if this.LightMap != (*GDLightMap_NONE_Access()) {
            this.LightMap.Paint(graphics)
            return
        }
        if this.ChatBubble != (*GDChatBubble_NONE_Access()) {
            this.ChatBubble.Paint(graphics, this)
            return
        }
        if tryControl1 := func() (tryControl1 int) {
            defer func() {
                if recovered := recover(); recovered != nil {
                    e := Java_ToError(recovered)
                    _ = e
            this.LogUtil.Put(this.CommonStrings.EXCEPTION, this, "paint", e)
                }
            }()
            this.MultiPlayerGameLayer.PaintFirst(graphics)
            var viewPosition IViewPositionBase = this.GetViewPosition(); _ = viewPosition
            var x int = viewPosition.GetX() - originX; _ = x
            var y int = viewPosition.GetY() - originY; _ = y
            if this.StrokeSurface != (*GDStrokeSurface_EMPTY_Access()) {
                this.StrokeSurface.Paint(graphics, x, y)
                tryControl1 = 1; return
            }
            if !captured && this.RenderView != (*GDRenderView_EMPTY_Access()) && this.RenderView.Paint(graphics, x, y, this.GdObject.GDObject_().Width, this.GdObject.GDObject_().Height) {
                tryControl1 = 1; return
            }
            var zoom float64 = func() float64 { if captured { return 1.0 }; return this.ViewZoom }(); _ = zoom
            var projection IGDCameraProjection = GDCameraProjection_GetInstance(); _ = projection
            var widthScale float32 = func() float32 { if this.ProjectWidth { return max(this.GdObject.GDObject_().ScaleX, -(this.GdObject.GDObject_().ScaleX)) }; return 1.0 }(); _ = widthScale
            if widthScale == 0.0 {
                tryControl1 = 1; return
            }
            var spriteGraphics IGraphics = func() IGraphics { if widthScale == 1.0 { return graphics }; return projection.ScaleWidth(graphics, widthScale, x) }(); _ = spriteGraphics
            if this.Mirrored {
                projection.Reflect(graphics, zoom, y, this.GdObject.GDObject_().Height)
            } else if zoom != 1.0 {
                projection.Transform(graphics, zoom)
            }
            if this.SliderAngle != 0 {
                projection.RotateSlider(graphics, zoom, this.SliderAngle, x + (this.GetX2() - this.GetXP()) / 2, y + (this.GetY2() - this.GetYP()) / 2)
            }
            var palette *GDRecolorizer = this.Recolorizer; _ = palette
            var fade bool = this.GdObject.GDObject_().Opacity < 255.0 && (func() bool { if palette == (*GDRecolorizer_EMPTY_Access()) { return len(this.WorldImage) == 0 }; return this.TiledImage || len(this.PanelMargins) > 0 }()); _ = fade
            var previousAlpha float32 = func() float32 { if fade { return projection.BeginOpacity(graphics, max(0, this.GdObject.GDObject_().Opacity / 255)) }; return 1 }(); _ = previousAlpha
            if tryControl2 := func() (tryControl2 int) {
                defer func() {
                if fade {
                    projection.EndOpacity(graphics, previousAlpha)
                }
                if this.SliderAngle != 0 || this.Mirrored || zoom != 1.0 {
                    projection.Transform(graphics, 1.0)
                }
                }()
                if this.Field != (*GDMarchingField_EMPTY_Access()) {
                    this.Field.PaintFill(graphics)
                }
                if this.FieldMask != (*GDMarchingField_EMPTY_Access()) && len(this.WorldImage) > 0 {
                    this.FieldMask.Paint(spriteGraphics, this.WorldImage[0], x, y)
                    tryControl2 = 1; return
                }
                if len(this.Emitters) != 0 {
                    this.Emitters[0].Paint(graphics, x, y)
                    tryControl2 = 1; return
                }
                if this.PathOverlay != (*GDPathMotion_EMPTY_Access()) {
                    this.PathOverlay.Paint(this, graphics, x, y)
                }
                if this.ViewControl != (*GDViewControl_EMPTY_Access()) {
                    this.ViewControl.Paint(graphics, x, y)
                    tryControl2 = 1; return
                }
                if this.DialogueBox != (*GDDialogueBox_EMPTY_Access()) {
                    this.DialogueBox.Paint(graphics, x, y, this.GdObject.GDObject_().Width, this.GdObject.GDObject_().Height)
                    tryControl2 = 1; return
                }
                if this.GameOverDialog != (*GDGameOverDialog_EMPTY_Access()) {
                    this.GameOverDialog.Paint(graphics, x, y, this.GdObject.GDObject_().Width, this.GdObject.GDObject_().Height)
                    tryControl2 = 1; return
                }
                if this.QuestPanel != (*GDQuestUI_Panel_EMPTY_Access()) {
                    this.QuestPanel.Paint(graphics, x, y)
                    tryControl2 = 1; return
                }
                if this.CharacterSelector != (*GDCharacterSelector_EMPTY_Access()) {
                    this.CharacterSelector.Paint(graphics, x, y)
                    tryControl2 = 1; return
                }
                if this.WeaponHud != (*GDWeaponHud_EMPTY_Access()) {
                    this.WeaponHud.Paint(graphics, x, y, time.Now().UnixMilli())
                    tryControl2 = 1; return
                }
                if len(this.GamepadTester) > 0 {
                    this.GamepadTester[0].Paint(graphics, this, x, y)
                    tryControl2 = 1; return
                }
                if this.UpgradePicker != (*GDUpgradePicker_EMPTY_Access()) {
                    this.UpgradePicker.Paint(graphics, x, y, this.GdObject.GDObject_().Width, this.GdObject.GDObject_().Height)
                    tryControl2 = 1; return
                }
                if this.Abilities != (*GDAbilityBar_EMPTY_Access()) {
                    this.Abilities.Paint(graphics, x, y)
                    tryControl2 = 1; return
                }
                if this.ButtonEffect != (*GDButtonEffect_EMPTY_Access()) && this.ButtonEffect.Paint(graphics, x, y) {
                    tryControl2 = 1; return
                }
                if this.ScrollView != (*GDScrollView_EMPTY_Access()) {
                    this.ScrollView.Paint(graphics, x, y)
                    tryControl2 = 1; return
                }
                if this.StyledText != (*GDRichText_NONE_Access()) && this.StyledText.Paint(graphics, this, x, y) {
                    this.PrimitiveDrawing.PaintXY(graphics, x, y)
                } else if len(this.WorldImage) > 0 || palette != (*GDRecolorizer_EMPTY_Access()) {
                    var image *GDWorldImage = func() *GDWorldImage { if palette == (*GDRecolorizer_EMPTY_Access()) { return this.WorldImage[0] }; return palette.Frame(this.GdObject.GDObject_().Animation, this.GetIndexedAnimationInterface().GetFrame()) }(); _ = image
                    if this.PathFrameField {
                        var sx float32 = max(this.GdObject.GDObject_().ScaleX, -(this.GdObject.GDObject_().ScaleX)); _ = sx
                        var sy float32 = max(this.GdObject.GDObject_().ScaleY, -(this.GdObject.GDObject_().ScaleY)); _ = sy
                        image.Draw(graphics, x - int(int64(math.Floor(float64(this.PathOriginX * float64(sx)) + 0.5))), y - int(int64(math.Floor(float64(this.PathOriginY * float64(sy)) + 0.5))), int(this.GdObject.Angle()), int(math.Floor(float64(float32(this.GdObject.GDObject_().Width) * sx) + 0.5)), int(math.Floor(float64(float32(this.GdObject.GDObject_().Height) * sy) + 0.5)))
                    } else if len(this.PanelMargins) > 0 {
                        image.Panel(graphics, x, y, this.GdObject.GDObject_().Width, this.GdObject.GDObject_().Height, this.PanelMargins, this.PanelTiled)
                    } else if this.TiledImage {
                        image.Tile(graphics, x, y, this.GdObject.GDObject_().Width, this.GdObject.GDObject_().Height, int(math.Floor(float64(this.TextureOffsetX))), int(math.Floor(float64(this.TextureOffsetY))), int(this.GdObject.GDObject_().Opacity))
                    } else {
                        var rgb int = func() int { if this.GdObject.GDObject_().BasicColor == BasicColorFactory_GetInstance().NULL_COLOR { return 0xffffff }; return this.GdObject.GDObject_().BasicColor.IntValue() & 0xffffff }(); _ = rgb
                        var opacity int = max(0, min(255, int(this.GdObject.GDObject_().Opacity))); _ = opacity
                        if Java_SameArray(this.WorldImage, this.GdObject.GDObject_().SharedFrame) && len(this.WorldImage) > 0 && palette == (*GDRecolorizer_EMPTY_Access()) && rgb == 0xffffff && opacity == 255 && int(this.GdObject.Angle()) == 0 && this.GdObject.GDObject_().Width == image.GetSource().GetWidth() && this.GdObject.GDObject_().Height == image.GetSource().GetHeight() {
                            graphics.DrawImage(image.GetSource(), x, y, Graphics_LEFT | Graphics_TOP)
                        } else {
                            image.Draw(graphics, x - this.Skeleton.OffsetX(this.GdObject.GDObject_().Width), y - this.Skeleton.OffsetY(this.GdObject.GDObject_().Height), int(this.GdObject.Angle()), this.GdObject.GDObject_().Width, this.GdObject.GDObject_().Height, opacity << 24 | rgb)
                        }
                    }
                } else if this.BitmapText == (*GDBitmapText_EMPTY_Access()) {
                    if this.CenteredTextBox {
                        var text TextInterface = func() TextInterface { value := any(this.InitIndexedAnimationInterfaceArrayP[0]); if value == nil { var zero TextInterface; return zero }; return value.(TextInterface) }(); _ = text
                        var textX int = x + (this.GdObject.GDObject_().Width - text.GetWidth()) / 2; _ = textX
                        var textY int = y - text.GetFontHeight() / 2; _ = textY
                        this.IndexedAnimationInterfaceArrayP[this.GdObject.GDObject_().Animation].PaintXY(spriteGraphics, textX, textY)
                    } else if this.SpriteRasterWidth > 0 {
                        var width int = this.GdObject.GDObject_().Width; _ = width
                        var height int = this.GdObject.GDObject_().Height; _ = height
                        var left int = spriteGraphics.GetClipX(); _ = left
                        var top int = spriteGraphics.GetClipY(); _ = top
                        var clipWidth int = spriteGraphics.GetClipWidth(); _ = clipWidth
                        var clipHeight int = spriteGraphics.GetClipHeight(); _ = clipHeight
                        var saved int = projection.ClipViewport(spriteGraphics, x, y, width, height); _ = saved
                        if tryControl3 := func() (tryControl3 int) {
                            defer func() {
                            projection.RestoreViewport(spriteGraphics, saved, left, top, clipWidth, clipHeight)
                            }()
                            var transformed bool = projection.Viewport(spriteGraphics, x, y, float32(width) / float32(this.SpriteRasterWidth), float32(height) / float32(this.SpriteRasterHeight)); _ = transformed
                            this.IndexedAnimationInterfaceArrayP[this.GdObject.GDObject_().Animation].PaintXY(spriteGraphics, func() int { if transformed { return 0 }; return x }(), func() int { if transformed { return 0 }; return y }())
                            return
                        }(); tryControl3 == 1 {
                            tryControl2 = 1; return
                        }
                    } else {
                        this.IndexedAnimationInterfaceArrayP[this.GdObject.GDObject_().Animation].PaintXY(spriteGraphics, x, y)
                    }
                    this.PrimitiveDrawing.PaintXY(graphics, x, y)
                } else if this.GdObject.GDObject_().Opacity > 0.0 {
                    this.BitmapText.Paint(graphics, x, y)
                }
                return
            }(); tryControl2 == 1 {
                tryControl1 = 1; return
            }
            if this.TitleMenu != (*GDTitleMenu_EMPTY_Access()) {
                this.TitleMenu.Paint(graphics, x, y)
            }
            if this.Dialog != (*GDSettingsDialog_EMPTY_Access()) {
                this.Dialog.Paint(graphics, x, y)
            }
            if this.Shop != (*GDShopDialog_EMPTY_Access()) {
                this.Shop.Paint(graphics, x, y)
            }
            if !(len(this.FloatingLabel) == 0) {
                GDShopDialog_PaintNotice(graphics, x, y, this.FloatingLabel)
            }
            if this.Selector != (*GDLevelSelector_NONE_Access()) {
                this.Selector.Paint(graphics, x, y)
            }
            if this.Minimap != (*GDMinimap_NONE_Access()) {
                this.Minimap.Paint(graphics, x, y)
            }
            if !captured && !AndroidUtil_IsAndroid() && this.BitmapText == (*GDBitmapText_EMPTY_Access()) && len(this.WorldImage) == 0 {
                this.PaintDebug(graphics)
            }
            return
        }(); tryControl1 == 1 {
            return
        }
}


func (this *GDGameLayer) PaintThreed(graphics IGraphics) {
graphics = JavaDesktopDynamic(graphics)

        if !this.SceneLayerVisible {
            return
        }
        if tryControl1 := func() (tryControl1 int) {
            defer func() {
                if recovered := recover(); recovered != nil {
                    e := Java_ToError(recovered)
                    _ = e
            this.LogUtil.Put(this.CommonStrings.EXCEPTION, this, "paintThreed", e)
                }
            }()
            var viewPosition IViewPositionBase = this.GetViewPosition(); _ = viewPosition
            var x int = viewPosition.GetX() - this.ViewOriginX; _ = x
            var y int = viewPosition.GetY() - this.ViewOriginY; _ = y
            var z int = viewPosition.GetZ(); _ = z
            this.IndexedAnimationInterfaceArrayP[this.GdObject.GDObject_().Animation].PaintThreedXYZ(graphics, x, y, z)
            this.PrimitiveDrawing.PaintThreedXYZ(graphics, x, y, z)
            return
        }(); tryControl1 == 1 {
            return
        }
}


func (this *GDGameLayer) PaintPoints(graphics IGraphics) {
graphics = JavaDesktopDynamic(graphics)

}


func (this *GDGameLayer) PaintAngle(angle int16, graphics IGraphics) {
graphics = JavaDesktopDynamic(graphics)

        var adjustedAngle int = int(angle); _ = adjustedAngle
}


func (this *GDGameLayer) PaintDebug(graphics IGraphics) {
graphics = JavaDesktopDynamic(graphics)

        if !this.SceneLayerVisible {
            return
        }
        this.MultiPlayerGameLayer.PaintDebug(graphics)
        this.GetCollidableInferface().Paint(this, graphics)
}


func (this *GDGameLayer) SetBasicColor(basicColor *BasicColor) {
        this.InitIndexedAnimationInterfaceArrayP[0].SetBasicColorP(basicColor)
}


func (this *GDGameLayer) SetBackgroundBasicColor(basicColor *BasicColor) {
        this.InitIndexedAnimationInterfaceArrayP[0].SetBackgroundBasicColorP(basicColor)
}


func (this *GDGameLayer) SetText_1(value int) {
        this.SetText(JavaDesktopString(value))
}

// Java overloads of GDGameLayer.setText
func (this *GDGameLayer) SetText(args ...any) {
    for pass := 0; pass < 2; pass++ {
        if len(args) == 1 && Java_IsArg[int](args[0], pass) {
            this.SetText_1(Java_Arg[int](args[0]))
            return
        }
        if len(args) == 1 && Java_IsArg[string](args[0], pass) {
            this.SetText_2(Java_Arg[string](args[0]))
            return
        }
    }
    panic("No Java overload of GDGameLayer.setText for the arguments")
}


func (this *GDGameLayer) SetText_2(text string) {
        var textInterface TextInterface = (func() TextInterface { value := any(this.InitIndexedAnimationInterfaceArrayP[0]); if value == nil { var zero TextInterface; return zero }; return value.(TextInterface) }()); _ = textInterface
        if text == "" {
            textInterface.SetTextWithOnMeasure(this.StringUtil.EMPTY_STRING, this.TextChangeListener)
        } else {
            textInterface.SetTextWithOnMeasure(text, this.TextChangeListener)
        }
}


func (this *GDGameLayer) OnMeasure() {
        panic(errors.New(fmt.Sprint()))
}


func (this *GDGameLayer) Text() string {
        if this.TextEntryActive {
            return this.TextEntryValue
        }
        var textInterface TextInterface = (func() TextInterface { value := any(this.InitIndexedAnimationInterfaceArrayP[0]); if value == nil { var zero TextInterface; return zero }; return value.(TextInterface) }()); _ = textInterface
        return textInterface.GetText()
}


func (this *GDGameLayer) GetDimensionalBehavior() IGDTwodBehavior {
        return this.DimensionalBehavior
}


func (this *GDGameLayer) SetValue(value int) {
        panic(errors.New(fmt.Sprint()))
}


func (this *GDGameLayer) Value() int {
        panic(errors.New(fmt.Sprint()))
}


func (this *GDGameLayer) ToStringAppend(stringBuffer *StringMaker) {
        this.MultiPlayerGameLayer.ToStringAppend(stringBuffer)
        if this.DimensionalBehavior != nil {
            this.DimensionalBehavior.GetAnimationBehavior().ToString(this.GdObject, stringBuffer)
        }
        stringBuffer.Append(JavaDesktopString(this.GdObject))
}


func (this *GDGameLayer) ToString() string {
        var stringBuffer *StringMaker = NewStringMaker(); _ = stringBuffer
        this.ToStringAppend(stringBuffer)
        return JavaDesktopString(stringBuffer)
}

func (this *GDGameLayer) String() string {
    return this.ToString()
}

type MoveProcessor struct {
    Outer *GDGameLayer
    Processor
    GameLayer IGDGameLayer
}


func (this *MoveProcessor) initFields() {
        
}
    

    func NewMoveProcessor(outer *GDGameLayer, gameLayer IGDGameLayer) *MoveProcessor {
gameLayer = JavaDesktopDynamic(gameLayer)

javaObject := new(MoveProcessor)
 return JavaInit_NewMoveProcessor(javaObject, javaObject, outer, gameLayer) }
func JavaInit_NewMoveProcessor(this *MoveProcessor, javaSelf any, outer *GDGameLayer, gameLayer IGDGameLayer) *MoveProcessor {
gameLayer = JavaDesktopDynamic(gameLayer)

        
        this.Outer = outer
        JavaInit_NewProcessor(&this.Processor, javaSelf)
        this.initFields()
            this.GameLayer = gameLayer
        return this
    }
    

    // throws Exception
    func (this *MoveProcessor) Processt(timeDelta int64) {
            this.GameLayer.Move()
    }

type MoveAndUpdateProcessor struct {
    Outer *GDGameLayer
    Processor
    GameLayer IGDGameLayer
}


func (this *MoveAndUpdateProcessor) initFields() {
        
}
    

    func NewMoveAndUpdateProcessor(outer *GDGameLayer, gameLayer IGDGameLayer) *MoveAndUpdateProcessor {
gameLayer = JavaDesktopDynamic(gameLayer)

javaObject := new(MoveAndUpdateProcessor)
 return JavaInit_NewMoveAndUpdateProcessor(javaObject, javaObject, outer, gameLayer) }
func JavaInit_NewMoveAndUpdateProcessor(this *MoveAndUpdateProcessor, javaSelf any, outer *GDGameLayer, gameLayer IGDGameLayer) *MoveAndUpdateProcessor {
gameLayer = JavaDesktopDynamic(gameLayer)

        
        this.Outer = outer
        JavaInit_NewProcessor(&this.Processor, javaSelf)
        this.initFields()
            this.GameLayer = gameLayer
        return this
    }
    

    // throws Exception
    func (this *MoveAndUpdateProcessor) Processt(timeDelta int64) {
            this.GameLayer.Move()
            this.GameLayer.UpdateGDObject(timeDelta)
    }

type GDTextChangeListener struct {
    Outer *GDGameLayer
    TextChangeListener
    GameLayer IGDGameLayer
}


func (this *GDTextChangeListener) initFields() {
        
}
    

    func NewGDTextChangeListener(outer *GDGameLayer, gameLayer IGDGameLayer) *GDTextChangeListener {
gameLayer = JavaDesktopDynamic(gameLayer)

javaObject := new(GDTextChangeListener)
 return JavaInit_NewGDTextChangeListener(javaObject, javaObject, outer, gameLayer) }
func JavaInit_NewGDTextChangeListener(this *GDTextChangeListener, javaSelf any, outer *GDGameLayer, gameLayer IGDGameLayer) *GDTextChangeListener {
gameLayer = JavaDesktopDynamic(gameLayer)

        
        this.Outer = outer
        JavaInit_NewTextChangeListener(&this.TextChangeListener, javaSelf)
        this.initFields()
            this.GameLayer = gameLayer
        return this
    }
    

    func (this *GDTextChangeListener) OnMeasure() {
            if !this.GameLayer.GDGameLayer_().CenteredTextBox {
                this.GameLayer.OnMeasure()
            }
    }


var GDGameLayer_classInit JavaClassInit
func GDGameLayer_EnsureInitialized() {
GDGameLayer_classInit.Ensure(func() {
GDGameLayer_NO_TILE_SURFACES = make([]int, 0)
GDGameLayer_NO_WORLD_IMAGE = make([]*GDWorldImage, 0)
GDGameLayer_SHARED_FRAME_FACTORY = []AnimationInterfaceFactoryInterface{NullRotationAnimationFactory_GetFactoryInstance()}
GDGameLayer_NO_EMITTERS = make([]*GDParticleEmitter, 0)
})
}
func GDGameLayer_NO_TILE_SURFACES_Access() *[]int { GDGameLayer_EnsureInitialized(); return &GDGameLayer_NO_TILE_SURFACES }
func GDGameLayer_NO_WORLD_IMAGE_Access() *[]*GDWorldImage { GDGameLayer_EnsureInitialized(); return &GDGameLayer_NO_WORLD_IMAGE }
func GDGameLayer_SHARED_FRAME_FACTORY_Access() *[]AnimationInterfaceFactoryInterface { GDGameLayer_EnsureInitialized(); return &GDGameLayer_SHARED_FRAME_FACTORY }
func GDGameLayer_NO_EMITTERS_Access() *[]*GDParticleEmitter { GDGameLayer_EnsureInitialized(); return &GDGameLayer_NO_EMITTERS }

func (this *GDGameLayer) JavaDesktopReceiver() any { if this==nil {return nil}; return this.javaDesktopSelf }
func (this *GDGameLayer) JavaDesktopSetSelf(self any) { this.javaDesktopSelf = self }
