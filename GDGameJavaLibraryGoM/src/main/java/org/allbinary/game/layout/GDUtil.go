/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2026 AllBinary 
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

type GDUtil struct {
    CommonSeps *CommonSeps
    SmallIntegerSingletonFactory *SmallIntegerSingletonFactory
    RandomFactory *MyRandomFactory
    GameGlobalsFactory *GameGlobalsFactory
    GameTickDisplayInfoSingleton *GameTickDisplayInfoSingleton
    GlobalsGameTickTimeDelayHelper *GameTickTimeDelayHelper
    AdaptResolution bool
    ResizeMode string
    ResolutionWidth int
    ResolutionHeight int
    CurrentSceneName string
    FStringMaker *StringMaker
}

var GDUtil_Instance *GDUtil 

func (this *GDUtil) initFields() {
    this.CommonSeps = CommonSeps_GetInstance()
    this.SmallIntegerSingletonFactory = SmallIntegerSingletonFactory_GetInstance()
    this.RandomFactory = MyRandomFactory_GetInstance()
    this.GameGlobalsFactory = GameGlobalsFactory_GetInstance()
    this.GameTickDisplayInfoSingleton = GameTickDisplayInfoSingleton_GetInstance()
    this.GlobalsGameTickTimeDelayHelper = NewGameTickTimeDelayHelper(time.Now().UnixMilli())
    
    this.ResizeMode = ""
    
    
    this.CurrentSceneName = ""
    this.FStringMaker = NewStringMaker()
}

func NewGDUtil() *GDUtil {
javaObject := new(GDUtil)
 return JavaInit_NewGDUtil(javaObject, javaObject) }
func JavaInit_NewGDUtil(this *GDUtil, javaSelf any) *GDUtil {
GDUtil_EnsureInitialized()

    
    this.initFields()
    return this
}


func GDUtil_GetInstance() *GDUtil {
GDUtil_EnsureInitialized()

        return (*GDUtil_Instance_Access())
}


func (this *GDUtil) TimeDelta() float64 {
        return float64(this.GlobalsGameTickTimeDelayHelper.TimeDelta) * .001
}


func (this *GDUtil) SetAdaptResolution(enabled bool, projectWidth int, projectHeight int) {
        if enabled && this.ResolutionWidth == 0 {
            this.SetResolution(projectWidth, projectHeight)
        }
        this.AdaptResolution = enabled
}


func (this *GDUtil) SetResizeMode(mode string) {
        this.ResizeMode = mode
}


func (this *GDUtil) MouseInsideCanvas() bool {
        var x int = this.MouseX(); _ = x
        var y int = this.MouseY(); _ = y
        return x >= 0 && y >= 0 && x < this.ScreenWidth() && y < this.GameTickDisplayInfoSingleton.GetLastHeight()
}


func (this *GDUtil) SetResolution(width int, height int) {
        if width > 0 && height > 0 {
            this.ResolutionWidth = width
            this.ResolutionHeight = height
        }
}


func (this *GDUtil) ResetResolution() {
        this.AdaptResolution = false
        this.ResizeMode = ""
        this.ResolutionWidth = 0
        this.ResolutionHeight = 0
}


func (this *GDUtil) ScreenWidth() int {
        return this.GameTickDisplayInfoSingleton.GetLastWidth()
}


func (this *GDUtil) SetCurrentSceneName(name string) {
        this.CurrentSceneName = name
}


func (this *GDUtil) CurrentSceneNameValue() string {
        return this.CurrentSceneName
}


func (this *GDUtil) SceneWindowWidth() int {
        var physical int = this.GameTickDisplayInfoSingleton.GetLastWidth(); _ = physical
        var other int = this.GameTickDisplayInfoSingleton.GetLastHeight(); _ = other
        if this.AdaptResolution && this.ResolutionHeight > 0 && physical > 0 && other > 0 && (("adaptWidth" == this.ResizeMode) || (("scaleOuter" == this.ResizeMode) && int64(physical) * int64(this.ResolutionHeight) > int64(other) * int64(this.ResolutionWidth))) {
            return int((int64(this.ResolutionHeight) * int64(physical) / int64(other)))
        }
        return func() int { if this.ResolutionWidth > 0 { return this.ResolutionWidth }; return physical }()
}


func (this *GDUtil) GetWindowHeightScale(designHeight int) float32 {
        var height int = this.GameTickDisplayInfoSingleton.GetLastHeight(); _ = height
        return func() float32 { if height > 0 { return (float32(height)) / float32(designHeight) }; return 1.0 }()
}


func (this *GDUtil) SceneWindowHeight() int {
        var physical int = this.GameTickDisplayInfoSingleton.GetLastHeight(); _ = physical
        var other int = this.GameTickDisplayInfoSingleton.GetLastWidth(); _ = other
        if this.AdaptResolution && this.ResolutionWidth > 0 && physical > 0 && other > 0 && (("adaptHeight" == this.ResizeMode) || (("scaleOuter" == this.ResizeMode) && int64(physical) * int64(this.ResolutionWidth) > int64(other) * int64(this.ResolutionHeight))) {
            return int((int64(this.ResolutionWidth) * int64(physical) / int64(other)))
        }
        return func() int { if this.ResolutionHeight > 0 { return this.ResolutionHeight }; return physical }()
}


func (this *GDUtil) CreateTint(argb int) *BasicColor {
        return BasicColorFactory_GetInstance().CreateInstanceA(argb & 0xff000000, argb & 0xffffff)
}


func (this *GDUtil) RandomInRange(a int, b int) int {
        return min(a, b) + this.Random(max(b - a, -(b - a))).(int)
}


func (this *GDUtil) CameraBorderLeft_1() int {
        return this.CameraX("", 0) - this.SceneWindowWidth() / 2
}

// Java overloads of GDUtil.CameraBorderLeft
func (this *GDUtil) CameraBorderLeft(args ...any) int {
    for pass := 0; pass < 2; pass++ {
        if len(args) == 0 {
            return this.CameraBorderLeft_1()
        }
        if len(args) == 1 && Java_IsArg[string](args[0], pass) {
            return this.CameraBorderLeft_2(Java_Arg[string](args[0]))
        }
        if len(args) == 2 && Java_IsArg[string](args[0], pass) && Java_IsArg[int](args[1], pass) {
            return this.CameraBorderLeft_3(Java_Arg[string](args[0]), Java_Arg[int](args[1]))
        }
    }
    panic("No Java overload of GDUtil.CameraBorderLeft for the arguments")
}


func (this *GDUtil) CameraBorderLeft_2(layer string) int {
        return this.CameraBorderLeft(layer, 0)
}


func (this *GDUtil) CameraBorderTop_1(layer string) int {
        return this.CameraBorderTop(layer, 0)
}

// Java overloads of GDUtil.CameraBorderTop
func (this *GDUtil) CameraBorderTop(args ...any) int {
    for pass := 0; pass < 2; pass++ {
        if len(args) == 1 && Java_IsArg[string](args[0], pass) {
            return this.CameraBorderTop_1(Java_Arg[string](args[0]))
        }
        if len(args) == 2 && Java_IsArg[string](args[0], pass) && Java_IsArg[int](args[1], pass) {
            return this.CameraBorderTop_2(Java_Arg[string](args[0]), Java_Arg[int](args[1]))
        }
        if len(args) == 0 {
            return this.CameraBorderTop_3()
        }
    }
    panic("No Java overload of GDUtil.CameraBorderTop for the arguments")
}


func (this *GDUtil) CameraBorderBottom_1(layer string) int {
        return this.CameraBorderBottom(layer, 0)
}

// Java overloads of GDUtil.CameraBorderBottom
func (this *GDUtil) CameraBorderBottom(args ...any) int {
    for pass := 0; pass < 2; pass++ {
        if len(args) == 1 && Java_IsArg[string](args[0], pass) {
            return this.CameraBorderBottom_1(Java_Arg[string](args[0]))
        }
        if len(args) == 2 && Java_IsArg[string](args[0], pass) && Java_IsArg[int](args[1], pass) {
            return this.CameraBorderBottom_2(Java_Arg[string](args[0]), Java_Arg[int](args[1]))
        }
        if len(args) == 0 {
            return this.CameraBorderBottom_3()
        }
    }
    panic("No Java overload of GDUtil.CameraBorderBottom for the arguments")
}


func (this *GDUtil) CameraZoom(layer string, camera int) float64 {
        return func() float64 { if GDSceneGlobals_HasCurrent() { return GDSceneGlobals_Current().GDSceneGlobals_().Instructions.CameraZoom(layer) }; return 1.0 }()
}


func (this *GDUtil) CameraBorderLeft_3(layer string, camera int) int {
        return this.CameraX(layer, camera) - this.SceneWindowWidth() / 2
}


func (this *GDUtil) CameraBorderTop_2(layer string, camera int) int {
        return this.CameraY(layer, camera) - this.SceneWindowHeight() / 2
}


func (this *GDUtil) CameraBorderRight_1(layer string, camera int) int {
        return this.CameraBorderLeft(layer, camera) + this.SceneWindowWidth()
}

// Java overloads of GDUtil.CameraBorderRight
func (this *GDUtil) CameraBorderRight(args ...any) int {
    for pass := 0; pass < 2; pass++ {
        if len(args) == 2 && Java_IsArg[string](args[0], pass) && Java_IsArg[int](args[1], pass) {
            return this.CameraBorderRight_1(Java_Arg[string](args[0]), Java_Arg[int](args[1]))
        }
        if len(args) == 0 {
            return this.CameraBorderRight_2()
        }
        if len(args) == 1 && Java_IsArg[string](args[0], pass) {
            return this.CameraBorderRight_3(Java_Arg[string](args[0]))
        }
    }
    panic("No Java overload of GDUtil.CameraBorderRight for the arguments")
}


func (this *GDUtil) CameraBorderBottom_2(layer string, camera int) int {
        return this.CameraBorderTop(layer, camera) + this.SceneWindowHeight()
}


func (this *GDUtil) CameraBorderTop_3() int {
        return this.CameraY("", 0) - this.SceneWindowHeight() / 2
}


func (this *GDUtil) CameraBorderRight_2() int {
        return this.CameraBorderLeft() + this.SceneWindowWidth()
}


func (this *GDUtil) CameraBorderRight_3(layer string) int {
        var width int = this.SceneWindowWidth(); _ = width
        return this.CameraX(layer, 0) - width / 2 + width
}


func (this *GDUtil) CameraBorderBottom_3() int {
        return this.CameraBorderTop() + this.SceneWindowHeight()
}


func (this *GDUtil) CursorX_1() int {
        return this.MouseX() + this.CameraBorderLeft()
}

// Java overloads of GDUtil.CursorX
func (this *GDUtil) CursorX(args ...any) int {
    for pass := 0; pass < 2; pass++ {
        if len(args) == 0 {
            return this.CursorX_1()
        }
        if len(args) == 2 && Java_IsArg[string](args[0], pass) && Java_IsArg[int](args[1], pass) {
            return this.CursorX_2(Java_Arg[string](args[0]), Java_Arg[int](args[1]))
        }
    }
    panic("No Java overload of GDUtil.CursorX for the arguments")
}


func (this *GDUtil) CursorY_1() int {
        return this.MouseY() + this.CameraBorderTop()
}

// Java overloads of GDUtil.CursorY
func (this *GDUtil) CursorY(args ...any) int {
    for pass := 0; pass < 2; pass++ {
        if len(args) == 0 {
            return this.CursorY_1()
        }
        if len(args) == 2 && Java_IsArg[string](args[0], pass) && Java_IsArg[int](args[1], pass) {
            return this.CursorY_2(Java_Arg[string](args[0]), Java_Arg[int](args[1]))
        }
    }
    panic("No Java overload of GDUtil.CursorY for the arguments")
}


func (this *GDUtil) CursorX_2(layer string, camera int) int {
        return this.MouseX() + this.CameraBorderLeft(layer, camera)
}


func (this *GDUtil) CursorY_2(layer string, camera int) int {
        return this.MouseY() + this.CameraBorderTop(layer, camera)
}


func (this *GDUtil) Random_1(range_ int) int {
        return this.RandomFactory.GetAbsoluteNextInt(range_ + 1)
}

// Java overloads of GDUtil.Random
func (this *GDUtil) Random(args ...any) any {
    for pass := 0; pass < 2; pass++ {
        if len(args) == 1 && Java_IsArg[int](args[0], pass) {
            return this.Random_1(Java_Arg[int](args[0]))
        }
        if len(args) == 1 && Java_IsArg[float64](args[0], pass) {
            return this.Random_2(Java_Arg[float64](args[0]))
        }
    }
    panic("No Java overload of GDUtil.Random for the arguments")
}


func (this *GDUtil) DistanceBetweenPositions(x float64, y float64, otherX float64, otherY float64) float64 {
        var dx float64 = otherX - x; _ = dx
        var dy float64 = otherY - y; _ = dy
        return math.Sqrt(float64(dx * dx + dy * dy))
}


func (this *GDUtil) Lerp(start int, end int, fraction float64) int {
        return int(int64(math.Floor(float64(float64(start) + (float64(end) - float64(start)) * fraction) + 0.5)))
}


func (this *GDUtil) RandomWithStep_1(min_ float64, max_ float64, step float64) float64 {
        if max_ <= min_ || step <= 0.0 {
            return min_
        }
        var intervals float64 = (max_ - min_) / step; _ = intervals
        var choices float64 = math.Floor(float64(intervals + float64(Java_Ulp(intervals)))) + 1.0; _ = choices
        return min(max_, min_ + math.Floor(float64(rand.Float64() * choices)) * step)
}

// Java overloads of GDUtil.RandomWithStep
func (this *GDUtil) RandomWithStep(args ...any) any {
    for pass := 0; pass < 2; pass++ {
        if len(args) == 3 && Java_IsArg[float64](args[0], pass) && Java_IsArg[float64](args[1], pass) && Java_IsArg[float64](args[2], pass) {
            return this.RandomWithStep_1(Java_Arg[float64](args[0]), Java_Arg[float64](args[1]), Java_Arg[float64](args[2]))
        }
        if len(args) == 3 && Java_IsArg[int](args[0], pass) && Java_IsArg[int](args[1], pass) && Java_IsArg[int](args[2], pass) {
            return this.RandomWithStep_2(Java_Arg[int](args[0]), Java_Arg[int](args[1]), Java_Arg[int](args[2]))
        }
    }
    panic("No Java overload of GDUtil.RandomWithStep for the arguments")
}


func (this *GDUtil) RandomWithStep_2(min_ int, max_ int, step int) int {
        if max_ <= min_ {
            return min_
        }
        var stride int64 = int64(max(1, step)); _ = stride
        var choices int64 = (int64(max_) - int64(min_)) / stride + 1; _ = choices
        if choices <= int64(Integer_MAX_VALUE) {
            return int((int64(min_) + int64(this.Random(int(choices) - 1).(int)) * stride))
        }
        return int((int64(min_) + int64((rand.Float64() * float64(choices))) * stride))
}


func (this *GDUtil) RandomFloat(range_ float64) float32 {
        if range_ <= 0.0 {
            return 0.0
        }
        return this.Random(range_).(float32)
}


func (this *GDUtil) Random_2(range_ float64) float32 {
        return (float32(this.RandomFactory.GetAbsoluteNextInt(int((range_ * 1000.0))))) / 1000.0
}


func (this *GDUtil) RandomFloatInRange_1(min_ float64, max_ float64) float32 {
        var next float64 = (max_ - min_); _ = next
        var nextF float32 = float32(next) * 1000.0; _ = nextF
        var nextI int = int(math.Floor(float64(nextF) + 0.5)); _ = nextI
        var random int = this.RandomFactory.GetAbsoluteNextInt(nextI); _ = random
        var randomF float32 = float32(random); _ = randomF
        var result float32 = float32(min_) + (randomF / 1000.0); _ = result
        return result
}

// Java overloads of GDUtil.RandomFloatInRange
func (this *GDUtil) RandomFloatInRange(args ...any) float32 {
    for pass := 0; pass < 2; pass++ {
        if len(args) == 2 && Java_IsArg[float64](args[0], pass) && Java_IsArg[float64](args[1], pass) {
            return this.RandomFloatInRange_1(Java_Arg[float64](args[0]), Java_Arg[float64](args[1]))
        }
        if len(args) == 2 && Java_IsArg[float32](args[0], pass) && Java_IsArg[float32](args[1], pass) {
            return this.RandomFloatInRange_2(Java_Arg[float32](args[0]), Java_Arg[float32](args[1]))
        }
    }
    panic("No Java overload of GDUtil.RandomFloatInRange for the arguments")
}


func (this *GDUtil) RandomFloatInRange_2(min_ float32, max_ float32) float32 {
        var nextF float32 = (max_ - min_) * 1000.0; _ = nextF
        var nextI int = int(math.Floor(float64(nextF) + 0.5)); _ = nextI
        var random int = this.RandomFactory.GetAbsoluteNextInt(nextI); _ = random
        var randomF float32 = float32(random); _ = randomF
        var result float32 = min_ + (randomF / 1000.0); _ = result
        return result
}


func (this *GDUtil) Variable_1(value int) int {
        return value
}

// Java overloads of GDUtil.Variable
func (this *GDUtil) Variable(args ...any) any {
    for pass := 0; pass < 2; pass++ {
        if len(args) == 1 && Java_IsArg[int](args[0], pass) {
            return this.Variable_1(Java_Arg[int](args[0]))
        }
        if len(args) == 1 && Java_IsArg[float32](args[0], pass) {
            return this.Variable_2(Java_Arg[float32](args[0]))
        }
        if len(args) == 1 && Java_IsArg[float64](args[0], pass) {
            return this.Variable_3(Java_Arg[float64](args[0]))
        }
        if len(args) == 1 && Java_IsArg[string](args[0], pass) {
            return this.Variable_4(Java_Arg[string](args[0]))
        }
    }
    panic("No Java overload of GDUtil.Variable for the arguments")
}


func (this *GDUtil) Variable_2(value float32) float32 {
        return value
}


func (this *GDUtil) Variable_3(value float64) float64 {
        return value
}


func (this *GDUtil) Variable_4(value string) string {
        return value
}


func (this *GDUtil) VariableString_1(string_ string) string {
        return string_
}

// Java overloads of GDUtil.VariableString
func (this *GDUtil) VariableString(args ...any) any {
    for pass := 0; pass < 2; pass++ {
        if len(args) == 1 && Java_IsArg[string](args[0], pass) {
            return this.VariableString_1(Java_Arg[string](args[0]))
        }
        if len(args) == 1 && pass > 0 && Java_IsArg[any](args[0], pass) {
            return this.VariableString_2(Java_Arg[any](args[0]))
        }
        if len(args) == 1 && Java_IsArg[int](args[0], pass) {
            return this.VariableString_3(Java_Arg[int](args[0]))
        }
    }
    panic("No Java overload of GDUtil.VariableString for the arguments")
}


func (this *GDUtil) VariableString_2(anyType any) string {
        return JavaDesktopString(anyType)
}


func (this *GDUtil) VariableString_3(value int) int {
        return value
}


func (this *GDUtil) VariableChildCount_1(array []string) int {
        return len(array)
}

// Java overloads of GDUtil.VariableChildCount
func (this *GDUtil) VariableChildCount(args ...any) int {
    for pass := 0; pass < 2; pass++ {
        if len(args) == 1 && Java_IsArg[[]string](args[0], pass) {
            return this.VariableChildCount_1(Java_Arg[[]string](args[0]))
        }
        if len(args) == 1 && Java_IsArg[[]int](args[0], pass) {
            return this.VariableChildCount_2(Java_Arg[[]int](args[0]))
        }
    }
    panic("No Java overload of GDUtil.VariableChildCount for the arguments")
}


func (this *GDUtil) VariableChildCount_2(array []int) int {
        return len(array)
}


func (this *GDUtil) GlobalVariable_1(value string) string {
        return value
}

// Java overloads of GDUtil.GlobalVariable
func (this *GDUtil) GlobalVariable(args ...any) any {
    for pass := 0; pass < 2; pass++ {
        if len(args) == 1 && Java_IsArg[string](args[0], pass) {
            return this.GlobalVariable_1(Java_Arg[string](args[0]))
        }
        if len(args) == 1 && Java_IsArg[float32](args[0], pass) {
            return this.GlobalVariable_2(Java_Arg[float32](args[0]))
        }
        if len(args) == 1 && Java_IsArg[int64](args[0], pass) {
            return this.GlobalVariable_3(Java_Arg[int64](args[0]))
        }
        if len(args) == 1 && Java_IsArg[int](args[0], pass) {
            return this.GlobalVariable_4(Java_Arg[int](args[0]))
        }
    }
    panic("No Java overload of GDUtil.GlobalVariable for the arguments")
}


func (this *GDUtil) GlobalVariable_2(value float32) float32 {
        return value
}


func (this *GDUtil) GlobalVariable_3(value int64) int64 {
        return value
}


func (this *GDUtil) GlobalVariable_4(value int) int {
        return value
}


func (this *GDUtil) GlobalVariableString_1(value int) string {
        return JavaDesktopString(value)
}

// Java overloads of GDUtil.GlobalVariableString
func (this *GDUtil) GlobalVariableString(args ...any) string {
    for pass := 0; pass < 2; pass++ {
        if len(args) == 1 && Java_IsArg[int](args[0], pass) {
            return this.GlobalVariableString_1(Java_Arg[int](args[0]))
        }
        if len(args) == 1 && Java_IsArg[int64](args[0], pass) {
            return this.GlobalVariableString_2(Java_Arg[int64](args[0]))
        }
        if len(args) == 1 && Java_IsArg[string](args[0], pass) {
            return this.GlobalVariableString_3(Java_Arg[string](args[0]))
        }
    }
    panic("No Java overload of GDUtil.GlobalVariableString for the arguments")
}


func (this *GDUtil) GlobalVariableString_2(value int64) string {
        return JavaDesktopString(value)
}


func (this *GDUtil) GlobalVariableString_3(value string) string {
        return value
}


func (this *GDUtil) GlobalVariableChildCount_1(array []string) int {
        return len(array)
}

// Java overloads of GDUtil.GlobalVariableChildCount
func (this *GDUtil) GlobalVariableChildCount(args ...any) int {
    for pass := 0; pass < 2; pass++ {
        if len(args) == 1 && Java_IsArg[[]string](args[0], pass) {
            return this.GlobalVariableChildCount_1(Java_Arg[[]string](args[0]))
        }
        if len(args) == 1 && Java_IsArg[[]int](args[0], pass) {
            return this.GlobalVariableChildCount_2(Java_Arg[[]int](args[0]))
        }
        if len(args) == 1 && Java_IsArg[[]int64](args[0], pass) {
            return this.GlobalVariableChildCount_3(Java_Arg[[]int64](args[0]))
        }
    }
    panic("No Java overload of GDUtil.GlobalVariableChildCount for the arguments")
}


func (this *GDUtil) GlobalVariableChildCount_2(array []int) int {
        return len(array)
}


func (this *GDUtil) GlobalVariableChildCount_3(array []int64) int {
        return len(array)
}


func (this *GDUtil) GlobalVarToJSON_1(value string) string {
        return value
}

// Java overloads of GDUtil.GlobalVarToJSON
func (this *GDUtil) GlobalVarToJSON(args ...any) string {
    for pass := 0; pass < 2; pass++ {
        if len(args) == 1 && Java_IsArg[string](args[0], pass) {
            return this.GlobalVarToJSON_1(Java_Arg[string](args[0]))
        }
        if len(args) == 1 && Java_IsArg[int](args[0], pass) {
            return this.GlobalVarToJSON_2(Java_Arg[int](args[0]))
        }
        if len(args) == 1 && Java_IsArg[int64](args[0], pass) {
            return this.GlobalVarToJSON_3(Java_Arg[int64](args[0]))
        }
    }
    panic("No Java overload of GDUtil.GlobalVarToJSON for the arguments")
}


func (this *GDUtil) GlobalVarToJSON_2(value int) string {
        return JavaDesktopString(value)
}


func (this *GDUtil) GlobalVarToJSON_3(value int64) string {
        return JavaDesktopString(value)
}


func (this *GDUtil) ToJSONType(value *GDStructure) int {
        return value.GetJSONType()
}


func (this *GDUtil) ToJSON_1(value *GDStructure) string {
        return value.ToJSONAsString()
}

// Java overloads of GDUtil.ToJSON
func (this *GDUtil) ToJSON(args ...any) string {
    for pass := 0; pass < 2; pass++ {
        if len(args) == 1 && Java_IsArg[*GDStructure](args[0], pass) {
            return this.ToJSON_1(Java_Arg[*GDStructure](args[0]))
        }
        if len(args) == 1 && Java_IsArg[string](args[0], pass) {
            return this.ToJSON_2(Java_Arg[string](args[0]))
        }
        if len(args) == 1 && Java_IsArg[int](args[0], pass) {
            return this.ToJSON_3(Java_Arg[int](args[0]))
        }
        if len(args) == 1 && Java_IsArg[int64](args[0], pass) {
            return this.ToJSON_4(Java_Arg[int64](args[0]))
        }
    }
    panic("No Java overload of GDUtil.ToJSON for the arguments")
}


func (this *GDUtil) ToJSON_2(value string) string {
        return value
}


func (this *GDUtil) ToJSON_3(value int) string {
        return JavaDesktopString(value)
}


func (this *GDUtil) ToJSON_4(value int64) string {
        return JavaDesktopString(value)
}


func (this *GDUtil) SceneInstancesCount(size int) int {
        return size
}


func (this *GDUtil) MouseX_1() int {
        return this.GameGlobalsFactory.Point.GetX()
}

// Java overloads of GDUtil.MouseX
func (this *GDUtil) MouseX(args ...any) int {
    for pass := 0; pass < 2; pass++ {
        if len(args) == 0 {
            return this.MouseX_1()
        }
        if len(args) == 2 && Java_IsArg[string](args[0], pass) && Java_IsArg[int](args[1], pass) {
            return this.MouseX_2(Java_Arg[string](args[0]), Java_Arg[int](args[1]))
        }
    }
    panic("No Java overload of GDUtil.MouseX for the arguments")
}


func (this *GDUtil) MouseY_1() int {
        return this.GameGlobalsFactory.Point.GetY()
}

// Java overloads of GDUtil.MouseY
func (this *GDUtil) MouseY(args ...any) int {
    for pass := 0; pass < 2; pass++ {
        if len(args) == 0 {
            return this.MouseY_1()
        }
        if len(args) == 2 && Java_IsArg[string](args[0], pass) && Java_IsArg[int](args[1], pass) {
            return this.MouseY_2(Java_Arg[string](args[0]), Java_Arg[int](args[1]))
        }
    }
    panic("No Java overload of GDUtil.MouseY for the arguments")
}


func (this *GDUtil) MouseX_2(layer string, camera int) int {
        var zoom float64 = func() float64 { if GDSceneGlobals_HasCurrent() { return GDSceneGlobals_Current().GDSceneGlobals_().Instructions.CameraZoom(layer) }; return 1.0 }(); _ = zoom
        var offset int = this.MouseX() - this.SceneWindowWidth() / 2; _ = offset
        return this.CameraX(layer, camera) + int(int64(math.Floor(float64(float64(offset) / zoom) + 0.5)))
}


func (this *GDUtil) MouseY_2(layer string, camera int) int {
        var zoom float64 = func() float64 { if GDSceneGlobals_HasCurrent() { return GDSceneGlobals_Current().GDSceneGlobals_().Instructions.CameraZoom(layer) }; return 1.0 }(); _ = zoom
        var offset int = this.MouseY() - this.SceneWindowHeight() / 2; _ = offset
        return this.CameraY(layer, camera) + int(int64(math.Floor(float64(float64(offset) / zoom) + 0.5)))
}


func (this *GDUtil) CameraCenterX_1() int {
        return this.CameraX("", 0)
}

// Java overloads of GDUtil.CameraCenterX
func (this *GDUtil) CameraCenterX(args ...any) int {
    for pass := 0; pass < 2; pass++ {
        if len(args) == 0 {
            return this.CameraCenterX_1()
        }
        if len(args) == 1 && Java_IsArg[string](args[0], pass) {
            return this.CameraCenterX_2(Java_Arg[string](args[0]))
        }
        if len(args) == 2 && Java_IsArg[string](args[0], pass) && Java_IsArg[int](args[1], pass) {
            return this.CameraCenterX_3(Java_Arg[string](args[0]), Java_Arg[int](args[1]))
        }
    }
    panic("No Java overload of GDUtil.CameraCenterX for the arguments")
}


func (this *GDUtil) CameraCenterY_1() int {
        return this.CameraY("", 0)
}

// Java overloads of GDUtil.CameraCenterY
func (this *GDUtil) CameraCenterY(args ...any) int {
    for pass := 0; pass < 2; pass++ {
        if len(args) == 0 {
            return this.CameraCenterY_1()
        }
        if len(args) == 1 && Java_IsArg[string](args[0], pass) {
            return this.CameraCenterY_2(Java_Arg[string](args[0]))
        }
        if len(args) == 2 && Java_IsArg[string](args[0], pass) && Java_IsArg[int](args[1], pass) {
            return this.CameraCenterY_3(Java_Arg[string](args[0]), Java_Arg[int](args[1]))
        }
    }
    panic("No Java overload of GDUtil.CameraCenterY for the arguments")
}


func (this *GDUtil) CameraCenterX_2(layer string) int {
        return this.CameraX(layer, 0)
}


func (this *GDUtil) CameraCenterY_2(layer string) int {
        return this.CameraY(layer, 0)
}


func (this *GDUtil) CameraCenterX_3(layer string, camera int) int {
        return this.CameraX(layer, camera)
}


func (this *GDUtil) CameraCenterY_3(layer string, camera int) int {
        return this.CameraY(layer, camera)
}


func (this *GDUtil) CameraX_1() int {
        return this.CameraX("", 0)
}

// Java overloads of GDUtil.CameraX
func (this *GDUtil) CameraX(args ...any) int {
    for pass := 0; pass < 2; pass++ {
        if len(args) == 0 {
            return this.CameraX_1()
        }
        if len(args) == 2 && Java_IsArg[string](args[0], pass) && Java_IsArg[int](args[1], pass) {
            return this.CameraX_2(Java_Arg[string](args[0]), Java_Arg[int](args[1]))
        }
    }
    panic("No Java overload of GDUtil.CameraX for the arguments")
}


func (this *GDUtil) CameraX_2(layer string, camera int) int {
        return (func() int { if GDSceneGlobals_HasCurrent() { return GDSceneGlobals_Current().GDSceneGlobals_().Instructions.CameraLeft(layer) }; return 0 }()) + this.SceneWindowWidth() / 2
}


func (this *GDUtil) CameraY(layer string, camera int) int {
        return (func() int { if GDSceneGlobals_HasCurrent() { return GDSceneGlobals_Current().GDSceneGlobals_().Instructions.CameraTop(layer) }; return 0 }()) + this.SceneWindowHeight() / 2
}


func (this *GDUtil) CameraWidth_1() int {
        return this.CameraWidth("", 0)
}

// Java overloads of GDUtil.CameraWidth
func (this *GDUtil) CameraWidth(args ...any) int {
    for pass := 0; pass < 2; pass++ {
        if len(args) == 0 {
            return this.CameraWidth_1()
        }
        if len(args) == 2 && Java_IsArg[string](args[0], pass) && Java_IsArg[int](args[1], pass) {
            return this.CameraWidth_2(Java_Arg[string](args[0]), Java_Arg[int](args[1]))
        }
    }
    panic("No Java overload of GDUtil.CameraWidth for the arguments")
}


func (this *GDUtil) CameraHeight_1() int {
        return this.CameraHeight("", 0)
}

// Java overloads of GDUtil.CameraHeight
func (this *GDUtil) CameraHeight(args ...any) int {
    for pass := 0; pass < 2; pass++ {
        if len(args) == 0 {
            return this.CameraHeight_1()
        }
        if len(args) == 2 && Java_IsArg[string](args[0], pass) && Java_IsArg[int](args[1], pass) {
            return this.CameraHeight_2(Java_Arg[string](args[0]), Java_Arg[int](args[1]))
        }
    }
    panic("No Java overload of GDUtil.CameraHeight for the arguments")
}


func (this *GDUtil) CameraWidth_2(layer string, camera int) int {
        return this.SceneWindowWidth()
}


func (this *GDUtil) CameraHeight_2(layer string, camera int) int {
        return this.SceneWindowHeight()
}


func (this *GDUtil) TimerElapsedTime(timeDelayHelper ITimeDelayHelper) int64 {
timeDelayHelper = JavaDesktopDynamic(timeDelayHelper)

        return timeDelayHelper.GetElapsed(this.GlobalsGameTickTimeDelayHelper.LastStartTime) / 1000
}


func (this *GDUtil) GetArgumentAsNumber(value int) int {
        return value
}


func (this *GDUtil) Trunc(value float64) int {
        return int(value)
}


func (this *GDUtil) Floor_1(value int) int {
        return value
}

// Java overloads of GDUtil.floor
func (this *GDUtil) Floor(args ...any) any {
    for pass := 0; pass < 2; pass++ {
        if len(args) == 1 && Java_IsArg[int](args[0], pass) {
            return this.Floor_1(Java_Arg[int](args[0]))
        }
        if len(args) == 1 && Java_IsArg[int64](args[0], pass) {
            return this.Floor_2(Java_Arg[int64](args[0]))
        }
        if len(args) == 1 && Java_IsArg[float32](args[0], pass) {
            return this.Floor_3(Java_Arg[float32](args[0]))
        }
        if len(args) == 1 && Java_IsArg[float64](args[0], pass) {
            return this.Floor_4(Java_Arg[float64](args[0]))
        }
    }
    panic("No Java overload of GDUtil.floor for the arguments")
}


func (this *GDUtil) Floor_2(value int64) float32 {
        return float32(value)
}


func (this *GDUtil) Floor_3(value float32) float32 {
        return float32(math.Floor(float64(float64(value))))
}


func (this *GDUtil) Floor_4(value float64) int {
        return int(math.Floor(float64(value)))
}


func (this *GDUtil) Mod_1(value float64, mod float64) float32 {
        return float32((float64(math.Mod(float64(value), float64(mod)))))
}

// Java overloads of GDUtil.mod
func (this *GDUtil) Mod(args ...any) any {
    for pass := 0; pass < 2; pass++ {
        if len(args) == 2 && Java_IsArg[float64](args[0], pass) && Java_IsArg[float64](args[1], pass) {
            return this.Mod_1(Java_Arg[float64](args[0]), Java_Arg[float64](args[1]))
        }
        if len(args) == 2 && Java_IsArg[int](args[0], pass) && Java_IsArg[int](args[1], pass) {
            return this.Mod_2(Java_Arg[int](args[0]), Java_Arg[int](args[1]))
        }
    }
    panic("No Java overload of GDUtil.mod for the arguments")
}


func (this *GDUtil) Mod_2(value int, mod int) int {
        return value % mod
}


func (this *GDUtil) XFromAngleAndDistance(degrees float64, distance float64) float64 {
        return distance * math.Cos(float64((float64(degrees) * math.Pi / 180)))
}


func (this *GDUtil) YFromAngleAndDistance(degrees float64, distance float64) float64 {
        return distance * math.Sin(float64((float64(degrees) * math.Pi / 180)))
}


func (this *GDUtil) AngleDifference(first float64, second float64) float64 {
        return math.Remainder(float64(first - second), float64(360.0))
}


func (this *GDUtil) AngleBetweenPositions(x1 float64, y1 float64, x2 float64, y2 float64) float64 {
        return (float64(math.Atan2(float64(y2 - y1), float64(x2 - x1))) * 180 / math.Pi)
}


func (this *GDUtil) Clamp(value int, minimum int, maximum int) int {
        return min(maximum, max(minimum, value))
}


func (this *GDUtil) Round_1(value int) int {
        return value
}

// Java overloads of GDUtil.round
func (this *GDUtil) Round(args ...any) any {
    for pass := 0; pass < 2; pass++ {
        if len(args) == 1 && Java_IsArg[int](args[0], pass) {
            return this.Round_1(Java_Arg[int](args[0]))
        }
        if len(args) == 1 && Java_IsArg[int64](args[0], pass) {
            return this.Round_2(Java_Arg[int64](args[0]))
        }
        if len(args) == 1 && Java_IsArg[float64](args[0], pass) {
            return this.Round_3(Java_Arg[float64](args[0]))
        }
        if len(args) == 1 && Java_IsArg[float32](args[0], pass) {
            return this.Round_4(Java_Arg[float32](args[0]))
        }
    }
    panic("No Java overload of GDUtil.round for the arguments")
}


func (this *GDUtil) Round_2(value int64) int64 {
        return value
}


func (this *GDUtil) Round_3(value float64) int64 {
        return int64(math.Floor(float64(value) + 0.5))
}


func (this *GDUtil) Round_4(value float32) float32 {
        return float32(int(math.Floor(float64(value) + 0.5)))
}


func (this *GDUtil) Abs_1(value int) int {
        return max(value, -(value))
}

// Java overloads of GDUtil.abs
func (this *GDUtil) Abs(args ...any) any {
    for pass := 0; pass < 2; pass++ {
        if len(args) == 1 && Java_IsArg[int](args[0], pass) {
            return this.Abs_1(Java_Arg[int](args[0]))
        }
        if len(args) == 1 && Java_IsArg[float64](args[0], pass) {
            return this.Abs_2(Java_Arg[float64](args[0]))
        }
        if len(args) == 1 && Java_IsArg[float32](args[0], pass) {
            return this.Abs_3(Java_Arg[float32](args[0]))
        }
    }
    panic("No Java overload of GDUtil.abs for the arguments")
}


func (this *GDUtil) Abs_2(value float64) float64 {
        return max(value, -(value))
}


func (this *GDUtil) Abs_3(value float32) float32 {
        return max(value, -(value))
}


func (this *GDUtil) Log2(value int) float64 {
        return math.Log(float64(float64(value)))
}


func (this *GDUtil) Sqrt(value float64) float64 {
        return math.Sqrt(float64(value))
}


func (this *GDUtil) Sin(angle float64) float64 {
        return math.Sin(float64(angle))
}


func (this *GDUtil) Cos(angle float64) float64 {
        return math.Cos(float64(angle))
}


func (this *GDUtil) Min_1(first float64, second float64) float64 {
        return min(first, second)
}

// Java overloads of GDUtil.min
func (this *GDUtil) Min(args ...any) any {
    for pass := 0; pass < 2; pass++ {
        if len(args) == 2 && Java_IsArg[float64](args[0], pass) && Java_IsArg[float64](args[1], pass) {
            return this.Min_1(Java_Arg[float64](args[0]), Java_Arg[float64](args[1]))
        }
        if len(args) == 2 && Java_IsArg[int](args[0], pass) && Java_IsArg[int](args[1], pass) {
            return this.Min_2(Java_Arg[int](args[0]), Java_Arg[int](args[1]))
        }
    }
    panic("No Java overload of GDUtil.min for the arguments")
}


func (this *GDUtil) Max_1(first float64, second float64) float64 {
        return max(first, second)
}

// Java overloads of GDUtil.max
func (this *GDUtil) Max(args ...any) any {
    for pass := 0; pass < 2; pass++ {
        if len(args) == 2 && Java_IsArg[float64](args[0], pass) && Java_IsArg[float64](args[1], pass) {
            return this.Max_1(Java_Arg[float64](args[0]), Java_Arg[float64](args[1]))
        }
        if len(args) == 2 && Java_IsArg[int](args[0], pass) && Java_IsArg[int](args[1], pass) {
            return this.Max_2(Java_Arg[int](args[0]), Java_Arg[int](args[1]))
        }
    }
    panic("No Java overload of GDUtil.max for the arguments")
}


func (this *GDUtil) Min_2(min_ int, max_ int) int {
        return min(min_, max_)
}


func (this *GDUtil) Max_2(min_ int, max_ int) int {
        return max(min_, max_)
}


func (this *GDUtil) Ceil(value float64) int {
        return int(math.Ceil(float64(value)))
}


func (this *GDUtil) ToRad(angdeg float64) float64 {
        return angdeg
}


func (this *GDUtil) Time(field string) int64 {
        var now *Date = NewDate(); _ = now
        switch field {
            case "timestamp":
                return now.GetTime()
            case "hour":
                return int64(now.GetHours())
            case "min":
                return int64(now.GetMinutes())
            case "sec":
                return int64(now.GetSeconds())
            case "mday":
                return int64(now.GetDate())
            case "mon":
                return int64(now.GetMonth())
            case "year":
                return int64(now.GetYear())
            case "wday":
                return int64(now.GetDay())
            case "yday":
                return (now.GetTime() - Java_DesktopDate(now.GetYear(), 0, 0).GetTime()) / 86400000
            default:
                return 0
        }
    panic("unreachable")
}


func (this *GDUtil) TimeFromStart() int64 {
        return this.GlobalsGameTickTimeDelayHelper.GetTimeFromStart() / 100
}


func (this *GDUtil) NewLine() string {
        return this.CommonSeps.NEW_LINE
}


func (this *GDUtil) LastTouchId() int {
        return 0
}


func (this *GDUtil) LastEndedTouchId() int {
        return 0
}


func (this *GDUtil) StartedTouchCount() int {
        return GDSceneGlobals_Current().GDSceneGlobals_().Instructions.StartedTouches()
}


func (this *GDUtil) StartedTouchId(index int) int {
        return GDSceneGlobals_Current().GDSceneGlobals_().Instructions.StartedId(index)
}


func (this *GDUtil) TouchX_1(touchId int) int {
        return GDSceneGlobals_Current().GDSceneGlobals_().Instructions.TouchCoordinate(touchId, true)
}

// Java overloads of GDUtil.TouchX
func (this *GDUtil) TouchX(args ...any) int {
    for pass := 0; pass < 2; pass++ {
        if len(args) == 1 && Java_IsArg[int](args[0], pass) {
            return this.TouchX_1(Java_Arg[int](args[0]))
        }
        if len(args) == 3 && Java_IsArg[int](args[0], pass) && Java_IsArg[string](args[1], pass) && Java_IsArg[int](args[2], pass) {
            return this.TouchX_2(Java_Arg[int](args[0]), Java_Arg[string](args[1]), Java_Arg[int](args[2]))
        }
    }
    panic("No Java overload of GDUtil.TouchX for the arguments")
}


func (this *GDUtil) TouchY_1(touchId int) int {
        return GDSceneGlobals_Current().GDSceneGlobals_().Instructions.TouchCoordinate(touchId, false)
}

// Java overloads of GDUtil.TouchY
func (this *GDUtil) TouchY(args ...any) int {
    for pass := 0; pass < 2; pass++ {
        if len(args) == 1 && Java_IsArg[int](args[0], pass) {
            return this.TouchY_1(Java_Arg[int](args[0]))
        }
        if len(args) == 3 && Java_IsArg[int](args[0], pass) && Java_IsArg[string](args[1], pass) && Java_IsArg[int](args[2], pass) {
            return this.TouchY_2(Java_Arg[int](args[0]), Java_Arg[string](args[1]), Java_Arg[int](args[2]))
        }
    }
    panic("No Java overload of GDUtil.TouchY for the arguments")
}


func (this *GDUtil) TouchX_2(touchId int, name string, unknown int) int {
        return this.TouchX(touchId) + GDSceneGlobals_Current().GDSceneGlobals_().Instructions.CameraLeft(name)
}


func (this *GDUtil) TouchY_2(touchId int, name string, unknown int) int {
        return this.TouchY(touchId) + GDSceneGlobals_Current().GDSceneGlobals_().Instructions.CameraTop(name)
}


func (this *GDUtil) ToNumber(string_ string) float32 {
        return Java_ParseFloat(string_)
}


func (this *GDUtil) StrLength(string_ string) int {
        return len(string_)
}


func (this *GDUtil) StrFind(string_ string, key string) int {
        return strings.Index(string_, string(key))
}


func (this *GDUtil) StrReplaceAll(string_ string, find string, replace string) string {
        return strings.ReplaceAll(string_, string(find), string(replace))
}


func (this *GDUtil) SubStr(string_ string, startIndex int, endIndex int) string {
        return string_[startIndex:endIndex]
}


func (this *GDUtil) ToString_1(value string) string {
        return value
}

// Java overloads of GDUtil.ToString
func (this *GDUtil) ToString(args ...any) string {
    for pass := 0; pass < 2; pass++ {
        if len(args) == 1 && Java_IsArg[string](args[0], pass) {
            return this.ToString_1(Java_Arg[string](args[0]))
        }
        if len(args) == 1 && Java_IsArg[int](args[0], pass) {
            return this.ToString_2(Java_Arg[int](args[0]))
        }
        if len(args) == 1 && Java_IsArg[int64](args[0], pass) {
            return this.ToString_3(Java_Arg[int64](args[0]))
        }
        if len(args) == 1 && Java_IsArg[float32](args[0], pass) {
            return this.ToString_4(Java_Arg[float32](args[0]))
        }
    }
    panic("No Java overload of GDUtil.ToString for the arguments")
}


func (this *GDUtil) ToString_2(value int) string {
        if this.Abs(value).(int) > 499 {
            return JavaDesktopString(value)
        } else {
            return this.SmallIntegerSingletonFactory.GetString(value)
        }
    panic("unreachable")
}


func (this *GDUtil) ToString_3(value int64) string {
        return JavaDesktopString(value)
}


func (this *GDUtil) LargeNumberToString_1(value int64) string {
        return JavaDesktopString(value)
}

// Java overloads of GDUtil.LargeNumberToString
func (this *GDUtil) LargeNumberToString(args ...any) string {
    for pass := 0; pass < 2; pass++ {
        if len(args) == 1 && Java_IsArg[int64](args[0], pass) {
            return this.LargeNumberToString_1(Java_Arg[int64](args[0]))
        }
        if len(args) == 1 && Java_IsArg[float32](args[0], pass) {
            return this.LargeNumberToString_2(Java_Arg[float32](args[0]))
        }
    }
    panic("No Java overload of GDUtil.LargeNumberToString for the arguments")
}


func (this *GDUtil) LargeNumberToString_2(value float32) string {
        return JavaDesktopString(int64(value))
}


func (this *GDUtil) ToString_4(value float32) string {
        this.FStringMaker.Delete(0, this.FStringMaker.Length())
        return JavaDesktopString(this.FStringMaker.Appendfloat(value))
}


func (this *GDUtil) ToNotString(value int) int {
        return value
}


var GDUtil_classInit JavaClassInit
func GDUtil_EnsureInitialized() {
GDUtil_classInit.Ensure(func() {
GDUtil_Instance = NewGDUtil()
})
}
func GDUtil_Instance_Access() **GDUtil { GDUtil_EnsureInitialized(); return &GDUtil_Instance }
