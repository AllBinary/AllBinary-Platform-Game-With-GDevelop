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

type GDObject struct {
javaDesktopSelf any

    LogUtil *LogUtil
    NoDecimalTrigTable *NoDecimalTrigTable
    InitialVariables *GDInitialVariables
    Name string
    Type string
    BehaviorArray []IGDBehavior
    IsBehaviorEnabledArray []bool
    HasBehaviorArray []bool
    OffsetBehavior IBaseOffsetBehavior
    XP int
    YP int
    ZOrder int
    PlacementDepthBase int
    GdLayerName string
    SharedFrame []*GDWorldImage
    RotationP float32
    RotationZP float32
    AngleP int16
    Movement_angle int
    ScaleX float32
    ScaleY float32
    InitScaleX float32
    InitScaleY float32
    CustomScale float32
    MaskAnchorX float64
    MaskAnchorY float64
    Animation int
    Video *GDVideoTimeline
    Turrets []*GDTurret
    TimeScale float32
    AnimationMixingDuration float32
    Opacity float32
    BasicColor *BasicColor
    WidthAtInitialScale int
    HeightAtInitialScale int
    Width int
    Height int
    HalfWidth int
    HalfHeight int
    UpdateSinceSetAngle bool
    ForceAngle int
    RemainderX float64
    RemainderY float64
    CenteredParts [][]float64
    AnimationParts [][][]float64
    OrbitSurface bool
    BoxOriginX float64
    BoxOriginY float64
    CenterAtOrigin bool
    OffsetX float32
    OffsetY float32
}

// The Java class GDObject has subclasses so its variables are this interface
type IGDObject interface {
    GDObject_() *GDObject
    ConfigureTurret(name string, minimum float64, maximum float64, speedMax float64, acceleration float64, deceleration float64, rotate bool)
    Turret(name string) *GDTurret
    ConfigureClip(frames int, strip int, rate float64, loop bool, volume float64)
    Set(args ...any)
    UpdateScale(scaleX float32, scaleY float32)
    UpdateSize(width int, height int)
    HasEffect(name string) bool
    UsesMultipleDirections() bool
    Direction() int
    AnimationValue() int
    DirectionOrAngle() int
    ForceAngleValue() int
    AnimationFrameCount() int
    SetAnimationByIndex(index int) bool
    GetAnimationFromIndex(index int) string
    GetAnimation(animationName string) string
    SetAnimation(animationName string) bool
    WidthValue(graphicsCanBeNull IGraphics) int
    HeightValue(graphicsCanBeNull IGraphics) int
    AddX(change float64)
    SetX(args ...any)
    AddY(change float64)
    SetY(args ...any)
    X() int
    Y() int
    AngleToObject(other IGDObject) int
    AngleToPosition(x int, y int) int
    BoundingBoxLeft() int
    BoundingBoxBottom() int
    BoundingBoxTop() int
    XFromAngleAndDistance(degrees float64, distance float64) float64
    YFromAngleAndDistance(degrees float64, distance float64) float64
    BoundingBoxCenterX() int
    BoundingBoxCenterY() int
    BoundingBoxRight() int
    ScaleXValue() float32
    ScaleYValue() float32
    CollisionParts() [][]float64
    IntersectsCenteredParts(box IGDObject) bool
    RotateAboutOrigin(originX float64, originY float64)
    CenterX() int
    CenterY() int
    X2() int
    Y2() int
    PointX(point IGPoint) int
    PointY(point IGPoint) int
    SetAngle(args ...any)
    Angle(args ...any) int16
    Variable(args ...any) any
    VariableChildCount(args ...any) int
    ObjectName() string
    Reset()
    GetBehavior(index int) IGDBehavior
    ToShortString() string
    ToString() string
}

func (this *GDObject) GDObject_() *GDObject {
    return this
}

var GDObject_NO_SHARED_FRAME []*GDWorldImage 
var GDObject_NO_TURRETS []*GDTurret 
var GDObject_NO_PARTS [][]float64 
var GDObject_NO_ANIMATION_PARTS [][][]float64 

func (this *GDObject) initFields() {
    this.LogUtil = LogUtil_GetInstance()
    this.NoDecimalTrigTable = NoDecimalTrigTable_GetInstance()
    this.InitialVariables = GDInitialVariables_GetInstance()
    
    
    this.BehaviorArray = make([]IGDBehavior, GDBehaviorUtil_GetInstance().MAX)
    this.IsBehaviorEnabledArray = make([]bool, 10)
    this.HasBehaviorArray = make([]bool, 10)
    
    
    
    
    
    this.GdLayerName = ""
    this.SharedFrame = (*GDObject_NO_SHARED_FRAME_Access())
    
    
    
    
    this.ScaleX = 1.0
    this.ScaleY = 1.0
    this.InitScaleX = 1.0
    this.InitScaleY = 1.0
    this.CustomScale = 1.0
    
    
    
    this.Video = (*GDVideoTimeline_EMPTY_Access())
    this.Turrets = (*GDObject_NO_TURRETS_Access())
    this.TimeScale = 1.0
    
    this.Opacity = 255.0
    this.BasicColor = BasicColorFactory_GetInstance().NULL_COLOR
    
    
    
    
    
    
    
    this.ForceAngle = 0
    
    
    this.CenteredParts = (*GDObject_NO_PARTS_Access())
    this.AnimationParts = (*GDObject_NO_ANIMATION_PARTS_Access())
    
    
    
    
    this.OffsetX = GDConfig_GetInstance().GetInverseScale()
    this.OffsetY = 1.00
}


func (this *GDObject) ConfigureTurret(name string, minimum float64, maximum float64, speedMax float64, acceleration float64, deceleration float64, rotate bool) {
        var configured []*GDTurret = make([]*GDTurret, len(this.Turrets) + 1); _ = configured
        copy(configured[0:0 + len(this.Turrets)], this.Turrets[0:0 + len(this.Turrets)])
        configured[len(this.Turrets)] = NewGDTurret(name, minimum, maximum, speedMax, acceleration, deceleration, rotate)
        this.Turrets = configured
}


func (this *GDObject) Turret(name string) *GDTurret {
        for turret := range Java_DesktopRange[*GDTurret](this.Turrets) { _ = turret;
            if (turret.Name == name) {
                return turret
            }
        }
        panic(errors.New(JavaDesktopString("Unknown turret " + name)))
}


func (this *GDObject) ConfigureClip(frames int, strip int, rate float64, loop bool, volume float64) {
        this.Video = NewGDVideoTimeline(frames, strip, rate, loop, volume)
}


func NewGDObject(width int, height int, name string, type_ string) *GDObject {
javaObject := new(GDObject)
 return JavaInit_NewGDObject(javaObject, javaObject, width, height, name, type_) }
func JavaInit_NewGDObject(this *GDObject, javaSelf any, width int, height int, name string, type_ string) *GDObject {
this.javaDesktopSelf = javaSelf

GDObject_EnsureInitialized()

    
    this.initFields()
        this.Name = name
        this.Type = type_
        this.UpdateSize(width, height)
        var features *Features = Features_GetInstance(); _ = features
        var openGLFeatureFactory *OpenGLFeatureFactory = OpenGLFeatureFactory_GetInstance(); _ = openGLFeatureFactory
        if features.IsFeature(openGLFeatureFactory.OPENGL_2D_AND_3D) || features.IsFeature(openGLFeatureFactory.OPENGL_3D) {
            this.OffsetBehavior = BaseOffsetBehavior_GetInstance()
        } else {
            this.OffsetBehavior = OffsetBehavior_GetInstance()
        }
    return this
}


func (this *GDObject) Set_1(unknown string, x float64, y float64, zOrder int) {
        this.Set(unknown, int(x), int(y), zOrder)
}

// Java overloads of GDObject.set
func (this *GDObject) Set(args ...any) {
    for pass := 0; pass < 2; pass++ {
        if len(args) == 4 && Java_IsArg[string](args[0], pass) && Java_IsArg[float64](args[1], pass) && Java_IsArg[float64](args[2], pass) && Java_IsArg[int](args[3], pass) {
            this.Set_1(Java_Arg[string](args[0]), Java_Arg[float64](args[1]), Java_Arg[float64](args[2]), Java_Arg[int](args[3]))
            return
        }
        if len(args) == 4 && Java_IsArg[string](args[0], pass) && Java_IsArg[int](args[1], pass) && Java_IsArg[int](args[2], pass) && Java_IsArg[int](args[3], pass) {
            this.Set_2(Java_Arg[string](args[0]), Java_Arg[int](args[1]), Java_Arg[int](args[2]), Java_Arg[int](args[3]))
            return
        }
    }
    panic("No Java overload of GDObject.set for the arguments")
}


func (this *GDObject) Set_2(unknown string, x int, y int, zOrder int) {
        this.XP = x
        this.YP = y
        this.RemainderX = 0.0
        this.RemainderY = 0.0
        this.ZOrder = zOrder
        this.PlacementDepthBase = 0
}


func (this *GDObject) UpdateScale(scaleX float32, scaleY float32) {
        this.InitScaleX = scaleX
        this.InitScaleY = scaleY
        this.UpdateSize(int((float32(this.Width) * scaleX)), int((float32(this.Height) * scaleY)))
}


func (this *GDObject) UpdateSize(width int, height int) {
        this.Width = width
        this.Height = height
        this.HalfWidth = width / 2
        this.HalfHeight = height / 2
}


func (this *GDObject) HasEffect(name string) bool {
        return false
}


func (this *GDObject) UsesMultipleDirections() bool {
        return false
}


func (this *GDObject) Direction() int {
        return this.DirectionOrAngle()
}


func (this *GDObject) AnimationValue() int {
        return this.Animation
}


func (this *GDObject) DirectionOrAngle() int {
        var angle int = int(this.Angle()); _ = angle
        if this.UsesMultipleDirections() {
            var normalized int = ((angle % 360) + 360) % 360; _ = normalized
            return ((normalized + 22) / 45) % 8
        }
        return angle
}


func (this *GDObject) ForceAngleValue() int {
        return this.ForceAngle
}


func (this *GDObject) AnimationFrameCount() int {
        return 0
}


func (this *GDObject) SetAnimationByIndex(index int) bool {
        return JavaDesktopDynamic[IGDObject](this).SetAnimation(JavaDesktopDynamic[IGDObject](this).GetAnimationFromIndex(index))
}


func (this *GDObject) GetAnimationFromIndex(index int) string {
        return StringUtil_GetInstance().EMPTY_STRING
}


func (this *GDObject) GetAnimation(animationName string) string {
        panic(errors.New(fmt.Sprint()))
}


func (this *GDObject) SetAnimation(animationName string) bool {
        return false
}


func (this *GDObject) WidthValue(graphicsCanBeNull IGraphics) int {
graphicsCanBeNull = JavaDesktopDynamic(graphicsCanBeNull)

        return this.Width
}


func (this *GDObject) HeightValue(graphicsCanBeNull IGraphics) int {
graphicsCanBeNull = JavaDesktopDynamic(graphicsCanBeNull)

        return this.Height
}


func (this *GDObject) AddX(change float64) {
        this.RemainderX += change
        var delta int = int(int64(math.Floor(float64(this.RemainderX) + 0.5))); _ = delta
        this.RemainderX -= float64(delta)
        this.XP += delta
}


func (this *GDObject) SetX_1(x float64) {
        this.SetX(int(x))
}

// Java overloads of GDObject.setX
func (this *GDObject) SetX(args ...any) {
    for pass := 0; pass < 2; pass++ {
        if len(args) == 1 && Java_IsArg[float64](args[0], pass) {
            this.SetX_1(Java_Arg[float64](args[0]))
            return
        }
        if len(args) == 1 && Java_IsArg[int](args[0], pass) {
            this.SetX_2(Java_Arg[int](args[0]))
            return
        }
    }
    panic("No Java overload of GDObject.setX for the arguments")
}


func (this *GDObject) SetX_2(x int) {
        this.XP = x
}


func (this *GDObject) AddY(change float64) {
        this.RemainderY += change
        var delta int = int(int64(math.Floor(float64(this.RemainderY) + 0.5))); _ = delta
        this.RemainderY -= float64(delta)
        this.YP += delta
}


func (this *GDObject) SetY_1(y float64) {
        this.SetY(int(y))
}

// Java overloads of GDObject.setY
func (this *GDObject) SetY(args ...any) {
    for pass := 0; pass < 2; pass++ {
        if len(args) == 1 && Java_IsArg[float64](args[0], pass) {
            this.SetY_1(Java_Arg[float64](args[0]))
            return
        }
        if len(args) == 1 && Java_IsArg[int](args[0], pass) {
            this.SetY_2(Java_Arg[int](args[0]))
            return
        }
    }
    panic("No Java overload of GDObject.setY for the arguments")
}


func (this *GDObject) SetY_2(y int) {
        this.YP = y
}


func (this *GDObject) X() int {
        return this.XP
}


func (this *GDObject) Y() int {
        return this.YP
}


func (this *GDObject) AngleToObject(other IGDObject) int {
other = JavaDesktopDynamic(other)

        return this.AngleToPosition(other.CenterX(), other.CenterY())
}


func (this *GDObject) AngleToPosition(x int, y int) int {
        return int(int64(math.Floor(float64((float64(math.Atan2(float64(y - this.CenterY()), float64(x - this.CenterX()))) * 180 / math.Pi)) + 0.5)))
}


func (this *GDObject) BoundingBoxLeft() int {
        return this.X()
}


func (this *GDObject) BoundingBoxBottom() int {
        return this.Y2()
}


func (this *GDObject) BoundingBoxTop() int {
        return this.Y()
}


func (this *GDObject) XFromAngleAndDistance(degrees float64, distance float64) float64 {
        return float64(this.CenterX()) + distance * math.Cos(float64((float64(degrees) * math.Pi / 180)))
}


func (this *GDObject) YFromAngleAndDistance(degrees float64, distance float64) float64 {
        return float64(this.CenterY()) + distance * math.Sin(float64((float64(degrees) * math.Pi / 180)))
}


func (this *GDObject) BoundingBoxCenterX() int {
        return this.CenterX()
}


func (this *GDObject) BoundingBoxCenterY() int {
        return this.CenterY()
}


func (this *GDObject) BoundingBoxRight() int {
        return this.X2()
}


func (this *GDObject) ScaleXValue() float32 {
        return this.ScaleX
}


func (this *GDObject) ScaleYValue() float32 {
        return this.ScaleY
}


func (this *GDObject) CollisionParts() [][]float64 {
        return Java_Arg[[][]float64](func() [][]float64 { if this.Animation >= 0 && this.Animation < len(this.AnimationParts) { return this.AnimationParts[this.Animation] }; return this.CenteredParts }())
}


func (this *GDObject) IntersectsCenteredParts(box IGDObject) bool {
box = JavaDesktopDynamic(box)

        if this.ScaleX == 0.0 || this.ScaleY == 0.0 {
            return false
        }
        var cx float64 = (float64(box.X()) + float64(box.GDObject_().Width) * 0.5 - box.GDObject_().BoxOriginX * float64(max(box.GDObject_().ScaleX, -(box.GDObject_().ScaleX))) - float64(this.X())) / float64(this.ScaleX); _ = cx
        var cy float64 = (float64(box.Y()) + float64(box.GDObject_().Height) * 0.5 - box.GDObject_().BoxOriginY * float64(max(box.GDObject_().ScaleY, -(box.GDObject_().ScaleY))) - float64(this.Y())) / float64(this.ScaleY); _ = cy
        var halfWidth float64 = max(float64(box.GDObject_().Width) * 0.5 / float64(this.ScaleX), -(float64(box.GDObject_().Width) * 0.5 / float64(this.ScaleX))); _ = halfWidth
        var halfHeight float64 = max(float64(box.GDObject_().Height) * 0.5 / float64(this.ScaleY), -(float64(box.GDObject_().Height) * 0.5 / float64(this.ScaleY))); _ = halfHeight
        for vertices := range Java_DesktopRange[[]float64](this.CollisionParts()) { _ = vertices;
            var separated bool = false; _ = separated
            for edge := int(-4); edge < len(vertices); edge += 2 {
                var next int = func() int { if edge + 2 == len(vertices) { return 0 }; return edge + 2 }(); _ = next
                var nx float64 = func() float64 { if edge < 0 { return float64((func() int { if edge == -4 { return 1 }; return 0 }())) }; return vertices[next + 1] - vertices[edge + 1] }(); _ = nx
                var ny float64 = func() float64 { if edge < 0 { return float64((func() int { if edge == -2 { return 1 }; return 0 }())) }; return vertices[edge] - vertices[next] }(); _ = ny
                if nx == 0.0 && ny == 0.0 {
                    continue
                }
                var radius float64 = halfWidth * max(nx, -(nx)) + halfHeight * max(ny, -(ny)); _ = radius
                var min_ float64 = float64(Double_POSITIVE_INFINITY); _ = min_
                var max_ float64 = float64(Double_NEGATIVE_INFINITY); _ = max_
                for point := int(0); point < len(vertices); point += 2 {
                    var distance float64 = (vertices[point] - cx) * nx + (vertices[point + 1] - cy) * ny; _ = distance
                    min_ = min(min_, distance)
                    max_ = max(max_, distance)
                }
                if min_ > radius || max_ < -radius {
                    separated = true
                    break
                }
            }
            if !separated {
                return true
            }
        }
        return false
}


func (this *GDObject) RotateAboutOrigin(originX float64, originY float64) {
        this.CenterAtOrigin = true
        var radians float64 = (float64(this.Angle()) * math.Pi / 180); _ = radians
        var cosine float64 = math.Cos(float64(radians)); _ = cosine
        var sine float64 = math.Sin(float64(radians)); _ = sine
        var x float64 = float64(this.Width) * 0.5 - originX; _ = x
        var y float64 = float64(this.Height) * 0.5 - originY; _ = y
        this.BoxOriginX = float64(this.Width) * 0.5 - (x * cosine - y * sine)
        this.BoxOriginY = float64(this.Height) * 0.5 - (x * sine + y * cosine)
}


func (this *GDObject) CenterX() int {
        return func() int { if this.CenterAtOrigin { return this.X() }; return this.X() + this.Width / 2 - int((float64(this.Width) * this.MaskAnchorX)) }()
}


func (this *GDObject) CenterY() int {
        return func() int { if this.CenterAtOrigin { return this.Y() }; return this.Y() + this.Height / 2 - int((float64(this.Height) * this.MaskAnchorY)) }()
}


func (this *GDObject) X2() int {
        return this.XP + this.Width
}


func (this *GDObject) Y2() int {
        return this.YP + this.Height
}


func (this *GDObject) PointX(point IGPoint) int {
point = JavaDesktopDynamic(point)

        var adjustedAngle int = int(this.AngleP); _ = adjustedAngle
        for adjustedAngle > 359 {
            adjustedAngle -= 360
        }
        for adjustedAngle < 0 {
            adjustedAngle += 360
        }
        var x int = int((this.NoDecimalTrigTable.Cos(adjustedAngle) * int64((point.GetX() - this.HalfWidth - (this.HalfWidth / 2))))) / this.NoDecimalTrigTable.SCALE; _ = x
        return int((float32(this.XP) + (float32(x) * this.OffsetX) + float32(this.OffsetBehavior.PointX(this.HalfWidth))))
}


func (this *GDObject) PointY(point IGPoint) int {
point = JavaDesktopDynamic(point)

        var adjustedAngle int = int(this.AngleP); _ = adjustedAngle
        for adjustedAngle > 359 {
            adjustedAngle -= 360
        }
        for adjustedAngle < 0 {
            adjustedAngle += 360
        }
        if point.GetX() > this.HalfWidth {
            var y int = int((this.NoDecimalTrigTable.Sin(adjustedAngle) * int64((point.GetY() - (this.HalfHeight / 2))))) / this.NoDecimalTrigTable.SCALE; _ = y
            return int((float32(this.YP) + (float32(y) * this.OffsetY) + float32(this.OffsetBehavior.PointY(this.HalfHeight))))
        } else {
            var y int = int((this.NoDecimalTrigTable.Sin(adjustedAngle) * int64(-(point.GetY() - (this.HalfHeight / 2))))) / this.NoDecimalTrigTable.SCALE; _ = y
            return int((float32(this.YP) + (float32(y) * this.OffsetY) + float32(this.OffsetBehavior.PointY(this.HalfHeight))))
        }
    panic("unreachable")
}


func (this *GDObject) SetAngle_1(angle int16) {
        this.AngleP = angle
}

// Java overloads of GDObject.setAngle
func (this *GDObject) SetAngle(args ...any) {
    for pass := 0; pass < 2; pass++ {
        if len(args) == 1 && Java_IsArg[int16](args[0], pass) {
            this.SetAngle_1(Java_Arg[int16](args[0]))
            return
        }
        if len(args) == 2 && Java_IsArg[int16](args[0], pass) && Java_IsArg[IGDGameLayer](args[1], pass) {
            this.SetAngle_2(Java_Arg[int16](args[0]), Java_Arg[IGDGameLayer](args[1]))
            return
        }
    }
    panic("No Java overload of GDObject.setAngle for the arguments")
}


func (this *GDObject) SetAngle_2(angle int16, gameLayer IGDGameLayer) {
gameLayer = JavaDesktopDynamic(gameLayer)

        this.UpdateSinceSetAngle = false
        var adjustedAngle int16 = angle; _ = adjustedAngle
        for int(adjustedAngle) > 359 {
            adjustedAngle = int16(int(adjustedAngle) - 360)
        }
        for int(adjustedAngle) < 0 {
            adjustedAngle = int16(int(adjustedAngle) + 360)
        }
        var change int16 = int16((int(adjustedAngle) - int(this.AngleP))); _ = change
        this.AngleP = adjustedAngle
        gameLayer.SetRotation(change)
}


func (this *GDObject) Angle_1(gameLayer IGDGameLayer) int16 {
gameLayer = JavaDesktopDynamic(gameLayer)

        return this.AngleP
}

// Java overloads of GDObject.Angle
func (this *GDObject) Angle(args ...any) int16 {
    for pass := 0; pass < 2; pass++ {
        if len(args) == 1 && Java_IsArg[IGDGameLayer](args[0], pass) {
            return this.Angle_1(Java_Arg[IGDGameLayer](args[0]))
        }
        if len(args) == 0 {
            return this.Angle_2()
        }
    }
    panic("No Java overload of GDObject.Angle for the arguments")
}


func (this *GDObject) Angle_2() int16 {
        return this.AngleP
}


func (this *GDObject) Variable_1(value int) int {
        return value
}

// Java overloads of GDObject.Variable
func (this *GDObject) Variable(args ...any) any {
    for pass := 0; pass < 2; pass++ {
        if len(args) == 1 && Java_IsArg[int](args[0], pass) {
            return this.Variable_1(Java_Arg[int](args[0]))
        }
        if len(args) == 1 && Java_IsArg[float32](args[0], pass) {
            return this.Variable_2(Java_Arg[float32](args[0]))
        }
    }
    panic("No Java overload of GDObject.Variable for the arguments")
}


func (this *GDObject) Variable_2(value float32) float32 {
        return value
}


func (this *GDObject) VariableChildCount_1(array []int) int {
        return len(array)
}

// Java overloads of GDObject.VariableChildCount
func (this *GDObject) VariableChildCount(args ...any) int {
    for pass := 0; pass < 2; pass++ {
        if len(args) == 1 && Java_IsArg[[]int](args[0], pass) {
            return this.VariableChildCount_1(Java_Arg[[]int](args[0]))
        }
        if len(args) == 1 && Java_IsArg[[]string](args[0], pass) {
            return this.VariableChildCount_2(Java_Arg[[]string](args[0]))
        }
    }
    panic("No Java overload of GDObject.VariableChildCount for the arguments")
}


func (this *GDObject) VariableChildCount_2(array []string) int {
        return len(array)
}


func (this *GDObject) ObjectName() string {
        return this.Name
}


func (this *GDObject) Reset() {
}


func (this *GDObject) GetBehavior(index int) IGDBehavior {
        return func() IGDBehavior { value := any(this.BehaviorArray[index]); if value == nil { var zero IGDBehavior; return zero }; return value.(IGDBehavior) }()
}


func (this *GDObject) ToShortString() string {
        var commonSeps *CommonSeps = CommonSeps_GetInstance(); _ = commonSeps
        var gdObjectStrings *GDObjectStrings = GDObjectStrings_GetInstance(); _ = gdObjectStrings
        var positionStrings *PositionStrings = PositionStrings_GetInstance(); _ = positionStrings
        var commonLabels *CommonLabels = CommonLabels_GetInstance(); _ = commonLabels
        var stringBuilder *StringMaker = NewStringMaker(); _ = stringBuilder
        return JavaDesktopString(stringBuilder.Append(gdObjectStrings.GDOBJECT).Append(CommonSeps_GetInstance().COLON).Append(this.Name).Append(commonSeps.SPACE).Append(positionStrings.X_LABEL).Appendint(this.XP).Append(positionStrings.Y_LABEL).Appendint(this.YP).Append(commonLabels.WIDTH_LABEL).Appendint(this.Width).Append(commonLabels.HEIGHT_LABEL).Appendint(this.Height))
}


func (this *GDObject) ToString() string {
        var commonSeps *CommonSeps = CommonSeps_GetInstance(); _ = commonSeps
        var graphicsStrings *GraphicsStrings = GraphicsStrings_GetInstance(); _ = graphicsStrings
        var positionStrings *PositionStrings = PositionStrings_GetInstance(); _ = positionStrings
        var commonLabels *CommonLabels = CommonLabels_GetInstance(); _ = commonLabels
        var gdObjectStrings *GDObjectStrings = GDObjectStrings_GetInstance(); _ = gdObjectStrings
        var stringBuilder *StringMaker = NewStringMaker(); _ = stringBuilder
        return JavaDesktopString(stringBuilder.Append(gdObjectStrings.GDOBJECT).Append(CommonSeps_GetInstance().COLON).Append(this.Name).Appendint(Java_HashCode(this)).Append(commonSeps.SPACE).Append(positionStrings.X_LABEL).Appendint(this.XP).Append(positionStrings.Y_LABEL).Appendint(this.YP).Append(commonSeps.SPACE).Append(positionStrings.Z_LABEL).Appendint(this.ZOrder).Append(commonSeps.SPACE).Append(commonLabels.WIDTH_LABEL).Appendint(this.Width).Append(commonSeps.SPACE).Append(commonLabels.HEIGHT_LABEL).Appendint(this.Height).Append(commonSeps.SPACE).Append(commonLabels.WIDTH_LABEL).Appendint(this.HalfWidth).Append(commonSeps.SPACE).Append(commonLabels.HEIGHT_LABEL).Appendint(this.HalfHeight).Append(commonSeps.SPACE).Append(graphicsStrings.ANIMATION).Appendint(this.Animation).Append(commonSeps.SPACE).Append(graphicsStrings.ANGLE).Append(commonSeps.COLON).Appendint(int(this.AngleP)).Append(commonSeps.SPACE).Append(graphicsStrings.MOVEMENT_ANGLE).Append(commonSeps.COLON).Appendint(this.Movement_angle).Append(commonSeps.SPACE).Append(graphicsStrings.ROTATION).Append(commonSeps.COLON).Appendfloat(this.RotationP).Append(commonSeps.SPACE).Append(graphicsStrings.OPACITY).Append(commonSeps.COLON).Appendfloat(this.Opacity))
}

func (this *GDObject) String() string {
    return this.ToString()
}


var GDObject_classInit JavaClassInit
func GDObject_EnsureInitialized() {
GDObject_classInit.Ensure(func() {
GDObject_NO_SHARED_FRAME = make([]*GDWorldImage, 0)
GDObject_NO_TURRETS = make([]*GDTurret, 0)
GDObject_NO_PARTS = make([][]float64, 0)
GDObject_NO_ANIMATION_PARTS = make([][][]float64, 0)
})
}
func GDObject_NO_SHARED_FRAME_Access() *[]*GDWorldImage { GDObject_EnsureInitialized(); return &GDObject_NO_SHARED_FRAME }
func GDObject_NO_TURRETS_Access() *[]*GDTurret { GDObject_EnsureInitialized(); return &GDObject_NO_TURRETS }
func GDObject_NO_PARTS_Access() *[][]float64 { GDObject_EnsureInitialized(); return &GDObject_NO_PARTS }
func GDObject_NO_ANIMATION_PARTS_Access() *[][][]float64 { GDObject_EnsureInitialized(); return &GDObject_NO_ANIMATION_PARTS }

func (this *GDObject) JavaDesktopReceiver() any { if this==nil {return nil}; return this.javaDesktopSelf }
func (this *GDObject) JavaDesktopSetSelf(self any) { this.javaDesktopSelf = self }
