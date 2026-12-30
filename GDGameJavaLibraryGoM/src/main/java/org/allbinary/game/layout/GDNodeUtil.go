/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2022 AllBinary 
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

type GDNodeUtil struct {
    NULL_GDNODE IGDNode
    GdNodesList IBasicArrayList
}

var GDNodeUtil_Instance *GDNodeUtil 

func (this *GDNodeUtil) initFields() {
    this.NULL_GDNODE = NewGDNode(Integer_MIN_VALUE)
    this.GdNodesList = NewBasicArrayListD()
}

func NewGDNodeUtil() *GDNodeUtil {
javaObject := new(GDNodeUtil)
 return JavaInit_NewGDNodeUtil(javaObject, javaObject) }
func JavaInit_NewGDNodeUtil(this *GDNodeUtil, javaSelf any) *GDNodeUtil {
GDNodeUtil_EnsureInitialized()

    
    this.initFields()
    return this
}


func GDNodeUtil_GetInstance() *GDNodeUtil {
GDNodeUtil_EnsureInitialized()

        return (*GDNodeUtil_Instance_Access())
}


func (this *GDNodeUtil) GetOrCreateInstance(index int) *GDNodes {
        for index > this.GdNodesList.Size() - 1 {
            this.GdNodesList.Add(NewGDNodes())
        }
        return func() *GDNodes { value := any(this.GdNodesList.Get(index)); if value == nil { var zero *GDNodes; return zero }; return value.(*GDNodes) }()
}


var GDNodeUtil_classInit JavaClassInit
func GDNodeUtil_EnsureInitialized() {
GDNodeUtil_classInit.Ensure(func() {
GDNodeUtil_Instance = NewGDNodeUtil()
})
}
func GDNodeUtil_Instance_Access() **GDNodeUtil { GDNodeUtil_EnsureInitialized(); return &GDNodeUtil_Instance }
