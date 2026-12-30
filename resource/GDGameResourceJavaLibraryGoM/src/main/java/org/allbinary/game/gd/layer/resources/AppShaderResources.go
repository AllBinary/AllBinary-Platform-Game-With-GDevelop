/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2025 AllBinary 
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

type AppShaderResources struct {
    LIKE2_FIXED_PIPLINE_LIGHTING_VERTEX_SHADER string
    LIKE2_FIXED_PIPLINE_LIGHTING_FRAGMENT_SHADER string
    VERTEX_ARRAY []string
    FRAGMENT_ARRAY []string
}

var AppShaderResources_Instance *AppShaderResources 

func (this *AppShaderResources) initFields() {
    this.LIKE2_FIXED_PIPLINE_LIGHTING_VERTEX_SHADER = "like2_fixed_pipeline_lighting_vertex_shader_glsl"
    this.LIKE2_FIXED_PIPLINE_LIGHTING_FRAGMENT_SHADER = "like2_fixed_pipeline_lighting_fragment_shader_glsl"
    this.VERTEX_ARRAY = []string{this.LIKE2_FIXED_PIPLINE_LIGHTING_VERTEX_SHADER}
    this.FRAGMENT_ARRAY = []string{this.LIKE2_FIXED_PIPLINE_LIGHTING_FRAGMENT_SHADER}
}

func NewAppShaderResources() *AppShaderResources {
javaObject := new(AppShaderResources)
 return JavaInit_NewAppShaderResources(javaObject, javaObject) }
func JavaInit_NewAppShaderResources(this *AppShaderResources, javaSelf any) *AppShaderResources {
AppShaderResources_EnsureInitialized()

    
    this.initFields()
    return this
}


func AppShaderResources_GetInstance() *AppShaderResources {
AppShaderResources_EnsureInitialized()

        return (*AppShaderResources_Instance_Access())
}


func (this *AppShaderResources) GetVertexShader(shaderIndex int) string {
        return this.VERTEX_ARRAY[shaderIndex]
}


func (this *AppShaderResources) GetFragmentShader(shaderIndex int) string {
        return this.FRAGMENT_ARRAY[shaderIndex]
}


var AppShaderResources_classInit JavaClassInit
func AppShaderResources_EnsureInitialized() {
AppShaderResources_classInit.Ensure(func() {
AppShaderResources_Instance = NewAppShaderResources()
})
}
func AppShaderResources_Instance_Access() **AppShaderResources { AppShaderResources_EnsureInitialized(); return &AppShaderResources_Instance }
