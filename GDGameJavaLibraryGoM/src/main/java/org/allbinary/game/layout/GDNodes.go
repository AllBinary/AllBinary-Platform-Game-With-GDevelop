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

type GDNodes struct {
    RunnableList IBasicArrayList
}


func (this *GDNodes) initFields() {
    this.RunnableList = NewBasicArrayListD()
}

func NewGDNodes() *GDNodes {
javaObject := new(GDNodes)
 return JavaInit_NewGDNodes(javaObject, javaObject) }
func JavaInit_NewGDNodes(this *GDNodes, javaSelf any) *GDNodes {
    
    this.initFields()
    return this
}


func (this *GDNodes) Process() {
        var gdNode IGDNode; _ = gdNode
        var size2 int = this.RunnableList.Size(); _ = size2
        for index := int(0); index < size2; index++ {
            gdNode = func() IGDNode { value := any(this.RunnableList.Get(index)); if value == nil { var zero IGDNode; return zero }; return value.(IGDNode) }()
            gdNode.GDNode_().CurrentRunnable.Run()
        }
}


func (this *GDNodes) Clear() {
        var gdNode IGDNode; _ = gdNode
        var size2 int = this.RunnableList.Size(); _ = size2
        for index := int(0); index < size2; index++ {
            gdNode = func() IGDNode { value := any(this.RunnableList.Get(index)); if value == nil { var zero IGDNode; return zero }; return value.(IGDNode) }()
            gdNode.GDNode_().CurrentRunnable = NullRunnable_GetInstance()
        }
}

