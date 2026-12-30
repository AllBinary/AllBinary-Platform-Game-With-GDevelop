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

type GDParameterFactory struct {
    OBJECT string
    OBJECT_PTR string
    OBJECT_LIST string
    OBJECT_LIST_WITHOUT_PICKING string
    BEHAVIOR string
    NUMBER string
    EXPRESSION string
    CAMERA string
    FORCE_MULTIPLIER string
    STRING string
    LAYER string
    COLOR string
    FILE string
    JOY_AXIS string
    STRING_WITH_SELECTOR string
    SCENE_NAME string
    OBJECT_POINT_NAME string
    OBJECT_ANIMATION_NAME string
    VARIABLE string
    OBJECT_VAR string
    GLOBAL_VAR string
    SCENE_VAR string
    RELATIONAL_OPERATOR string
    OPERATOR string
    TRUE_OR_FALSE string
    YES_OR_NO string
}

var GDParameterFactory_Instance *GDParameterFactory = NewGDParameterFactory()

func (this *GDParameterFactory) initFields() {
    this.OBJECT = "anyType"
    this.OBJECT_PTR = "objectPtr"
    this.OBJECT_LIST = "objectList"
    this.OBJECT_LIST_WITHOUT_PICKING = "objectListWithoutPicking"
    this.BEHAVIOR = "behavior"
    this.NUMBER = "number"
    this.EXPRESSION = "expression"
    this.CAMERA = "camera"
    this.FORCE_MULTIPLIER = "forceMultiplier"
    this.STRING = "string"
    this.LAYER = "layer"
    this.COLOR = "color"
    this.FILE = "file"
    this.JOY_AXIS = "joyaxis"
    this.STRING_WITH_SELECTOR = "stringWithSelector"
    this.SCENE_NAME = "sceneName"
    this.OBJECT_POINT_NAME = "objectPointName"
    this.OBJECT_ANIMATION_NAME = "objectAnimationName"
    this.VARIABLE = "variable"
    this.OBJECT_VAR = "objectvar"
    this.GLOBAL_VAR = "globalvar"
    this.SCENE_VAR = "scenevar"
    this.RELATIONAL_OPERATOR = "relationalOperator"
    this.OPERATOR = "operator"
    this.TRUE_OR_FALSE = "trueorfale"
    this.YES_OR_NO = "yesorno"
}

func NewGDParameterFactory() *GDParameterFactory {
    this := &GDParameterFactory{}
    this.initFields()
    return this
}


func GDParameterFactory_GetInstance() *GDParameterFactory {
        return GDParameterFactory_Instance
}


func (this *GDParameterFactory) Get(parameterType string) string {
        if strings.Compare(parameterType, this.OBJECT) == 0 {
            return this.OBJECT
        } else if strings.Compare(parameterType, this.OBJECT_PTR) == 0 {
            return this.OBJECT_PTR
        } else if strings.Compare(parameterType, this.OBJECT_LIST) == 0 {
            return this.OBJECT_LIST
        } else if strings.Compare(parameterType, this.OBJECT_LIST_WITHOUT_PICKING) == 0 {
            return this.OBJECT_LIST_WITHOUT_PICKING
        } else if strings.Compare(parameterType, this.BEHAVIOR) == 0 {
            return this.BEHAVIOR
        } else if strings.Compare(parameterType, this.NUMBER) == 0 {
            return this.NUMBER
        } else if strings.Compare(parameterType, this.EXPRESSION) == 0 {
            return this.EXPRESSION
        } else if strings.Compare(parameterType, this.CAMERA) == 0 {
            return this.CAMERA
        } else if strings.Compare(parameterType, this.FORCE_MULTIPLIER) == 0 {
            return this.FORCE_MULTIPLIER
        } else if strings.Compare(parameterType, this.STRING) == 0 {
            return this.STRING
        } else if strings.Compare(parameterType, this.LAYER) == 0 {
            return this.LAYER
        } else if strings.Compare(parameterType, this.COLOR) == 0 {
            return this.COLOR
        } else if strings.Compare(parameterType, this.FILE) == 0 {
            return this.FILE
        } else if strings.Compare(parameterType, this.JOY_AXIS) == 0 {
            return this.JOY_AXIS
        } else if strings.Compare(parameterType, this.STRING_WITH_SELECTOR) == 0 {
            return this.STRING_WITH_SELECTOR
        } else if strings.Compare(parameterType, this.SCENE_NAME) == 0 {
            return this.SCENE_NAME
        } else if strings.Compare(parameterType, this.OBJECT_POINT_NAME) == 0 {
            return this.OBJECT_POINT_NAME
        } else if strings.Compare(parameterType, this.OBJECT_ANIMATION_NAME) == 0 {
            return this.OBJECT_ANIMATION_NAME
        } else if strings.Compare(parameterType, this.VARIABLE) == 0 {
            return this.VARIABLE
        } else if strings.Compare(parameterType, this.OBJECT_VAR) == 0 {
            return this.OBJECT_VAR
        } else if strings.Compare(parameterType, this.GLOBAL_VAR) == 0 {
            return this.GLOBAL_VAR
        } else if strings.Compare(parameterType, this.SCENE_VAR) == 0 {
            return this.SCENE_VAR
        } else if strings.Compare(parameterType, this.RELATIONAL_OPERATOR) == 0 {
            return this.RELATIONAL_OPERATOR
        } else {
            panic(errors.New(fmt.Sprint()))
        }
    panic("unreachable")
}


func (this *GDParameterFactory) IsObject(parameterType string) bool {
        return parameterType == this.OBJECT || parameterType == this.OBJECT_PTR || parameterType == this.OBJECT_LIST || parameterType == this.OBJECT_LIST_WITHOUT_PICKING
}


func (this *GDParameterFactory) IsBehavior(parameterType string) bool {
        return parameterType == this.BEHAVIOR
}


func (this *GDParameterFactory) IsExpression(type_ string, parameterType string) bool {
        if type_ == this.NUMBER {
            return parameterType == this.EXPRESSION || parameterType == this.CAMERA || parameterType == this.FORCE_MULTIPLIER
        } else if type_ == "string" {
            return parameterType == this.STRING || parameterType == this.LAYER || parameterType == this.COLOR || parameterType == this.FILE || parameterType == this.JOY_AXIS || parameterType == this.STRING_WITH_SELECTOR || parameterType == this.SCENE_NAME || parameterType == this.OBJECT_POINT_NAME || parameterType == this.OBJECT_ANIMATION_NAME
        } else if type_ == this.VARIABLE {
            return parameterType == this.OBJECT_VAR || parameterType == this.GLOBAL_VAR || parameterType == this.SCENE_VAR
        }
        return false
}

