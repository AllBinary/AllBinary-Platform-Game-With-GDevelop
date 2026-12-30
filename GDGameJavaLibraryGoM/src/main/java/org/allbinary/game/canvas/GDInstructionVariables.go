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

type GDInstructionVariables struct {
    Dynamic *JavaTypedMap[any, *JavaTypedMap[string, any]]
    Fields *JavaTypedMap[reflect.Type, *JavaTypedMap[string, *Field]]
    Removed any
}


func (this *GDInstructionVariables) initFields() {
    this.Dynamic = NewJavaTypedMap[any, *JavaTypedMap[string, any]]()
    this.Fields = NewJavaTypedMap[reflect.Type, *JavaTypedMap[string, *Field]]()
    this.Removed = new(struct{})
}

func NewGDInstructionVariables() *GDInstructionVariables {
javaObject := new(GDInstructionVariables)
 return JavaInit_NewGDInstructionVariables(javaObject, javaObject) }
func JavaInit_NewGDInstructionVariables(this *GDInstructionVariables, javaSelf any) *GDInstructionVariables {
    
    this.initFields()
    return this
}


func (this *GDInstructionVariables) Reset() {
        this.Dynamic.Clear()
}


func (this *GDInstructionVariables) Field(owner any, key string) *Field {
        var type_ reflect.Type = reflect.TypeOf(owner); _ = type_
        if !this.Fields.ContainsKey(type_) {
            var names *JavaTypedMap[string, *Field] = NewJavaTypedMap[string, *Field](); _ = names
            for field := range Java_DesktopRange[*Field](Java_DesktopFields(type_, true)) { _ = field;
                if !Modifier_IsStatic(field.GetModifiers()) {
                    var previous *Field = Java_CollectionValue[*Field](names.Get(field.GetName())); _ = previous
                    if previous == nil || Java_ClassIsAssignableFrom(previous.GetDeclaringClass(), field.GetDeclaringClass()) {
                        names.Put(field.GetName(), field)
                    }
                }
            }
            this.Fields.Put(type_, names)
        }
        if !(len(key) == 0) && unicode.IsDigit(rune(key[0])) {
            return this.Fields.Get(type_).Get("_" + key)
        }
        return this.Fields.Get(type_).Get(key)
}


// throws Exception
func (this *GDInstructionVariables) Get(owner any, path string) any {
        if owner == nil || owner == this.Removed {
            return this.Removed
        }
        var dot int = strings.Index(path, string('.')); _ = dot
        if dot > 0 {
            return this.Get(this.Get(owner, path[0:dot]), path[dot + 1:])
        }
        if Java_ClassIsArray(reflect.TypeOf(owner)) && !(len(path) == 0) && unicode.IsDigit(rune(path[0])) {
            var index int = Java_ParseInt(path); _ = index
            if index >= 0 && index < Array_GetLength(owner) {
                return Array_Get(owner, index)
            }
        }
        if (func() bool { _, ok := any(owner).(*ArrayList); return ok }() || func() bool { _, ok := any(owner).(IBasicArrayList); return ok }()) && !(len(path) == 0) && unicode.IsDigit(rune(path[0])) {
            var index int = Java_ParseInt(path); _ = index
            if func() bool { _, ok := any(owner).(*ArrayList); return ok }() {
                var list *ArrayList = func() *ArrayList { value := any(owner); if value == nil { var zero *ArrayList; return zero }; return value.(*ArrayList) }(); _ = list
                return func() any { if index < list.Size() { return list.Get(index) }; return this.Removed }()
            }
            var list IBasicArrayList = func() IBasicArrayList { value := any(owner); if value == nil { var zero IBasicArrayList; return zero }; return value.(IBasicArrayList) }(); _ = list
            return func() any { if index < list.Size() { return list.Get(index) }; return this.Removed }()
        }
        if func() bool { _, ok := any(owner).(interface { Get(any) any; Put(any, any) any; Remove(any) any; ContainsKey(any) bool; ContainsValue(any) bool; Size() int; IsEmpty() bool; Clear(); KeySet() Set[any]; EntrySet() Set[any] }); return ok }() {
            return (func() interface { Get(any) any; Put(any, any) any; Remove(any) any; ContainsKey(any) bool; ContainsValue(any) bool; Size() int; IsEmpty() bool; Clear(); KeySet() Set[any]; EntrySet() Set[any] } { value := any(owner); if value == nil { var zero interface { Get(any) any; Put(any, any) any; Remove(any) any; ContainsKey(any) bool; ContainsValue(any) bool; Size() int; IsEmpty() bool; Clear(); KeySet() Set[any]; EntrySet() Set[any] }; return zero }; return value.(interface { Get(any) any; Put(any, any) any; Remove(any) any; ContainsKey(any) bool; ContainsValue(any) bool; Size() int; IsEmpty() bool; Clear(); KeySet() Set[any]; EntrySet() Set[any] }) }()).Get(path)
        }
        if this.Dynamic.ContainsKey(owner) && this.Dynamic.Get(owner).ContainsKey(path) {
            return this.Dynamic.Get(owner).Get(path)
        }
        var field *Field = this.Field(owner, path); _ = field
        if field == nil {
            if func() bool { _, ok := any(owner).(GDVariableNames); return ok }() {
                var value any = (func() GDVariableNames { value := any(owner); if value == nil { var zero GDVariableNames; return zero }; return value.(GDVariableNames) }()).GetVariableByName(path); _ = value
                if value != GDVariableNameUtil_GetInstance().NOT_FOUND {
                    return value
                }
            }
            return this.Removed
        }
        return Java_ReadField(field, owner)
}


// throws Exception
func (this *GDInstructionVariables) Has(owner any, path string) bool {
        if strings.Index(path, string('.')) > 0 {
            var dot int = strings.Index(path, string('.')); _ = dot
            return this.Has(owner, path[0:dot]) && this.Has(this.Get(owner, path[0:dot]), path[dot + 1:])
        }
        var value any = this.Get(owner, path); _ = value
        return value != this.Removed && value != nil
}


func GDInstructionVariables_Convert(type_ reflect.Type, value any) any {
        if type_ == reflect.TypeOf((*String)(nil)).Elem() {
            return JavaDesktopString(value)
        }
        if Java_IsNumber(value) {
            var number any = func() any { value := any(value); if value == nil { var zero any; return zero }; return value.(any) }(); _ = number
            if type_ == Integer_TYPE {
                return Java_NumberIntValue(number)
            }
            if type_ == Long_TYPE {
                return Java_NumberLongValue(number)
            }
            if type_ == Float_TYPE {
                return Java_NumberFloatValue(number)
            }
            if type_ == Double_TYPE {
                return Java_NumberDoubleValue(number)
            }
            if type_ == Short_TYPE {
                return Java_NumberShortValue(number)
            }
        }
        return value
}


// throws Exception
func (this *GDInstructionVariables) Set(owner any, path string, value any) {
        if (len(path) == 0) {
            return
        }
        var dot int = strings.Index(path, string('.')); _ = dot
        if dot > 0 {
            var name string = path[0:dot]; _ = name
            if !this.Has(owner, name) {
                this.Set(owner, name, NewJavaTypedMap[string, any]())
            }
            this.Set(this.Get(owner, name), path[dot + 1:], value)
            return
        }
        if Java_ClassIsArray(reflect.TypeOf(owner)) && unicode.IsDigit(rune(path[0])) && value != this.Removed {
            var index int = Java_ParseInt(path); _ = index
            if index >= 0 && index < Array_GetLength(owner) {
                Array_Set(owner, index, GDInstructionVariables_Convert(Java_ClassGetComponentType(reflect.TypeOf(owner)), value))
                return
            }
        }
        if func() bool { _, ok := any(owner).(interface { Get(any) any; Put(any, any) any; Remove(any) any; ContainsKey(any) bool; ContainsValue(any) bool; Size() int; IsEmpty() bool; Clear(); KeySet() Set[any]; EntrySet() Set[any] }); return ok }() {
            var values interface { Get(any) any; Put(any, any) any; Remove(any) any; ContainsKey(any) bool; ContainsValue(any) bool; Size() int; IsEmpty() bool; Clear(); KeySet() Set[any]; EntrySet() Set[any] } = func() interface { Get(any) any; Put(any, any) any; Remove(any) any; ContainsKey(any) bool; ContainsValue(any) bool; Size() int; IsEmpty() bool; Clear(); KeySet() Set[any]; EntrySet() Set[any] } { value := any(owner); if value == nil { var zero interface { Get(any) any; Put(any, any) any; Remove(any) any; ContainsKey(any) bool; ContainsValue(any) bool; Size() int; IsEmpty() bool; Clear(); KeySet() Set[any]; EntrySet() Set[any] }; return zero }; return value.(interface { Get(any) any; Put(any, any) any; Remove(any) any; ContainsKey(any) bool; ContainsValue(any) bool; Size() int; IsEmpty() bool; Clear(); KeySet() Set[any]; EntrySet() Set[any] }) }(); _ = values
            if value == this.Removed {
                values.Remove(path)
            } else {
                values.Put(path, value)
            }
            return
        }
        var field *Field = this.Field(owner, path); _ = field
        if field == nil && value != this.Removed && func() bool { _, ok := any(owner).(GDVariableNames); return ok }() && (func() GDVariableNames { value := any(owner); if value == nil { var zero GDVariableNames; return zero }; return value.(GDVariableNames) }()).SetVariableByName(path, value) {
            return
        }
        if field != nil && value != this.Removed && !Modifier_IsFinal(field.GetModifiers()) && (!Java_IsPrimitiveType(field.GetType()) || !(func() bool { _, ok := any(value).(string); return ok }())) && (!Java_ClassIsArray(reflect.TypeOf(value)) || Java_ClassIsAssignableFrom(field.GetType(), reflect.TypeOf(value))) {
            field.Set(owner, GDInstructionVariables_Convert(field.GetType(), value))
            if this.Dynamic.ContainsKey(owner) {
                this.Dynamic.Get(owner).Remove(path)
            }
        } else {
            this.PutDynamic(owner, path, value)
        }
}


func (this *GDInstructionVariables) PutDynamic(owner any, path string, value any) {
        if !this.Dynamic.ContainsKey(owner) {
            this.Dynamic.Put(owner, NewJavaTypedMap[string, any]())
        }
        this.Dynamic.Get(owner).Put(path, value)
}


// throws Exception
func (this *GDInstructionVariables) AppendAll(owner any, source string, name string) {
        var array any = this.Get(owner, source); _ = array
        var target any = this.Get(owner, name); _ = target
        if func() bool { _, ok := any(array).([][]string); return ok }() && func() bool { _, ok := any(target).([][]string); return ok }() {
            var rows [][]string = func() [][]string { value := any(array); if value == nil { var zero [][]string; return zero }; return value.([][]string) }(); _ = rows
            var previous [][]string = func() [][]string { value := any(target); if value == nil { var zero [][]string; return zero }; return value.([][]string) }(); _ = previous
            var joined [][]string = make([][]string, len(previous) + len(rows)); _ = joined
            copy(joined[0:0 + len(previous)], previous[0:0 + len(previous)])
            for index := int(0); index < len(rows); index++ {
                joined[len(previous) + index] = Arrays_CopyOf(rows[index], len(rows[index]))
            }
            this.Set(owner, name, joined)
            return
        }
        var start int = Array_GetLength(target); _ = start
        var size int = Array_GetLength(array); _ = size
        var result any = Array_NewInstance(Java_ClassGetComponentType(reflect.TypeOf(target)), start + size); _ = result
        reflect.Copy(reflect.ValueOf(result).Slice(0, 0 + start), reflect.ValueOf(target).Slice(0, 0 + start))
        for i := int(0); i < size; i++ {
            var value any = Array_Get(array, i); _ = value
            if func() bool { _, ok := any(value).([]string); return ok }() {
                Array_Set(result, start + i, Arrays_CopyOf(func() []string { value := any(value); if value == nil { var zero []string; return zero }; return value.([]string) }(), len((func() []string { value := any(value); if value == nil { var zero []string; return zero }; return value.([]string) }()))))
            } else {
                Array_Set(result, start + i, value)
            }
        }
        this.Set(owner, name, result)
}


// throws Exception
func (this *GDInstructionVariables) Reorder(owner any, name string, shuffle bool) {
        var array any = this.Get(owner, name); _ = array
        for i := int(Array_GetLength(array) - 1); i > 0; i-- {
            if shuffle {
                var pick int = int((rand.Float64() * float64((i + 1)))); _ = pick
                var value any = Array_Get(array, i); _ = value
                Array_Set(array, i, Array_Get(array, pick))
                Array_Set(array, pick, value)
            } else {
                var minimum int = i; _ = minimum
                for j := int(0); j < i; j++ {
                    if Java_ParseDouble(JavaDesktopString(Array_Get(array, j))) < Java_ParseDouble(JavaDesktopString(Array_Get(array, minimum))) {
                        minimum = j
                    }
                }
                var value any = Array_Get(array, i); _ = value
                Array_Set(array, i, Array_Get(array, minimum))
                Array_Set(array, minimum, value)
            }
        }
}


// throws Exception
func (this *GDInstructionVariables) PushString(owner any, path string, value string) {
        var current any = this.Get(owner, path); _ = current
        var size int = func() int { if current != nil && Java_ClassIsArray(reflect.TypeOf(current)) { return Array_GetLength(current) }; return 0 }(); _ = size
        var result []string = make([]string, size + 1); _ = result
        for index := int(0); index < size; index++ {
            result[index] = JavaDesktopString(Array_Get(current, index))
        }
        result[size] = value
        this.Set(owner, path, result)
}


// throws Exception
func (this *GDInstructionVariables) RemoveChild(owner any, path string, child string) {
        if this.Has(owner, path) {
            this.Set(this.Get(owner, path), child, this.Removed)
        }
}


// throws Exception
func (this *GDInstructionVariables) ChildKeys(owner any, path string) []string {
        if !this.Has(owner, path) {
            return make([]string, 0)
        }
        var value any = this.Get(owner, path); _ = value
        if func() bool { _, ok := any(value).(interface { Get(any) any; Put(any, any) any; Remove(any) any; ContainsKey(any) bool; ContainsValue(any) bool; Size() int; IsEmpty() bool; Clear(); KeySet() Set[any]; EntrySet() Set[any] }); return ok }() {
            var names *ArrayList = NewArrayList(); _ = names
            for key := range Java_DesktopRange[any]((func() interface { Get(any) any; Put(any, any) any; Remove(any) any; ContainsKey(any) bool; ContainsValue(any) bool; Size() int; IsEmpty() bool; Clear(); KeySet() Set[any]; EntrySet() Set[any] } { value := any(value); if value == nil { var zero interface { Get(any) any; Put(any, any) any; Remove(any) any; ContainsKey(any) bool; ContainsValue(any) bool; Size() int; IsEmpty() bool; Clear(); KeySet() Set[any]; EntrySet() Set[any] }; return zero }; return value.(interface { Get(any) any; Put(any, any) any; Remove(any) any; ContainsKey(any) bool; ContainsValue(any) bool; Size() int; IsEmpty() bool; Clear(); KeySet() Set[any]; EntrySet() Set[any] }) }()).KeySet()) { _ = key;
                names.Add(JavaDesktopString(key))
            }
            return Java_ToTypedArray(names, make([]string, 0))
        }
        if Java_ClassIsArray(reflect.TypeOf(value)) || func() bool { _, ok := any(value).(*ArrayList); return ok }() || func() bool { _, ok := any(value).(IBasicArrayList); return ok }() {
            var indices []string = make([]string, this.Count(owner, path)); _ = indices
            for index := int(0); index < len(indices); index++ {
                indices[index] = JavaDesktopString(index)
            }
            return indices
        }
        if func() bool { _, ok := any(value).(string); return ok }() || func() bool { _, ok := any(value).(bool); return ok }() || Java_IsNumber(value) {
            return make([]string, 0)
        }
        var names *ArrayList = NewArrayList(); _ = names
        for field := range Java_DesktopRange[*Field](Java_DesktopFields(reflect.TypeOf(value), true)) { _ = field;
            if !Modifier_IsStatic(field.GetModifiers()) {
                names.Add(field.GetName())
            }
        }
        return this.StructureKeys(value, Java_ToTypedArray(names, make([]string, 0)))
}


// throws Exception
func (this *GDInstructionVariables) StructureKeys(structure any, declared []string) []string {
        var names *ArrayList = NewArrayList(); _ = names
        for name := range Java_DesktopRange[string](declared) { _ = name;
            if this.Has(structure, name) {
                names.Add(name)
            }
        }
        if this.Dynamic.ContainsKey(structure) {
            for name := range Java_DesktopRange[string](this.Dynamic.Get(structure).KeySet()) { _ = name;
                if !names.Contains(name) && this.Has(structure, name) {
                    names.Add(name)
                }
            }
        }
        return Java_ToTypedArray(names, make([]string, 0))
}


// throws Exception
func (this *GDInstructionVariables) Count(owner any, name string) int {
        if !this.Has(owner, name) {
            return 0
        }
        var value any = this.Get(owner, name); _ = value
        if Java_ClassIsArray(reflect.TypeOf(value)) {
            return Array_GetLength(value)
        }
        if func() bool { _, ok := any(value).(interface { Get(any) any; Put(any, any) any; Remove(any) any; ContainsKey(any) bool; ContainsValue(any) bool; Size() int; IsEmpty() bool; Clear(); KeySet() Set[any]; EntrySet() Set[any] }); return ok }() {
            return (func() interface { Get(any) any; Put(any, any) any; Remove(any) any; ContainsKey(any) bool; ContainsValue(any) bool; Size() int; IsEmpty() bool; Clear(); KeySet() Set[any]; EntrySet() Set[any] } { value := any(value); if value == nil { var zero interface { Get(any) any; Put(any, any) any; Remove(any) any; ContainsKey(any) bool; ContainsValue(any) bool; Size() int; IsEmpty() bool; Clear(); KeySet() Set[any]; EntrySet() Set[any] }; return zero }; return value.(interface { Get(any) any; Put(any, any) any; Remove(any) any; ContainsKey(any) bool; ContainsValue(any) bool; Size() int; IsEmpty() bool; Clear(); KeySet() Set[any]; EntrySet() Set[any] }) }()).Size()
        }
        if func() bool { _, ok := any(value).(*ArrayList); return ok }() {
            return (func() *ArrayList { value := any(value); if value == nil { var zero *ArrayList; return zero }; return value.(*ArrayList) }()).Size()
        }
        if func() bool { _, ok := any(value).(IBasicArrayList); return ok }() {
            return (func() IBasicArrayList { value := any(value); if value == nil { var zero IBasicArrayList; return zero }; return value.(IBasicArrayList) }()).Size()
        }
        if Java_IsNumber(value) || func() bool { _, ok := any(value).(string); return ok }() || func() bool { _, ok := any(value).(bool); return ok }() {
            return 0
        }
        var count int = 0; _ = count
        for field := range Java_DesktopRange[*Field](Java_DesktopFields(reflect.TypeOf(value), false)) { _ = field;
            if Modifier_IsPublic(field.GetModifiers()) && !Modifier_IsStatic(field.GetModifiers()) && this.Has(value, field.GetName()) {
                count++
            }
        }
        return count
}


// throws Exception
func (this *GDInstructionVariables) RemoveAt(owner any, path string, index int) {
        if !this.Has(owner, path) {
            return
        }
        var current any = this.Get(owner, path); _ = current
        if !Java_ClassIsArray(reflect.TypeOf(current)) && !(func() bool { _, ok := any(current).(IBasicArrayList); return ok }()) && !(func() bool { _, ok := any(current).(*ArrayList); return ok }()) {
            return
        }
        var size int = this.Count(owner, path); _ = size
        var position int = func() int { if index < 0 { return max(0, size + index) }; return index }(); _ = position
        if position >= size {
            return
        }
        if func() bool { _, ok := any(current).(*ArrayList); return ok }() {
            (func() *ArrayList { value := any(current); if value == nil { var zero *ArrayList; return zero }; return value.(*ArrayList) }()).Remove(position)
            return
        }
        this.Resize(owner, path, position, 0.0, false)
}


// throws Exception
func (this *GDInstructionVariables) Resize(owner any, name string, index int, number float64, push bool) {
        if !this.Has(owner, name) {
            if push {
                this.Set(owner, name, []float64{number})
            }
            return
        }
        var array any = this.Get(owner, name); _ = array
        var size int = this.Count(owner, name); _ = size
        if !push && (index < 0 || index >= size) {
            return
        }
        if func() bool { _, ok := any(array).(IBasicArrayList); return ok }() {
            var list IBasicArrayList = func() IBasicArrayList { value := any(array); if value == nil { var zero IBasicArrayList; return zero }; return value.(IBasicArrayList) }(); _ = list
            if push {
                list.Add(JavaDesktopString(number))
            } else {
                list.Remove(index)
            }
            return
        }
        var type_ reflect.Type = Java_ClassGetComponentType(reflect.TypeOf(array)); _ = type_
        if type_ == nil {
            panic(errors.New(JavaDesktopString("Expected array " + name)))
        }
        var result any = Array_NewInstance(type_, func() int { if push { return size + 1 }; return size - 1 }()); _ = result
        if push {
            reflect.Copy(reflect.ValueOf(result).Slice(0, 0 + size), reflect.ValueOf(array).Slice(0, 0 + size))
            Array_Set(result, size, GDInstructionVariables_Convert(type_, number))
        } else {
            reflect.Copy(reflect.ValueOf(result).Slice(0, 0 + index), reflect.ValueOf(array).Slice(0, 0 + index))
            reflect.Copy(reflect.ValueOf(result).Slice(index, index + size - index - 1), reflect.ValueOf(array).Slice(index + 1, index + 1 + size - index - 1))
        }
        this.Set(owner, name, result)
}


// throws Exception
func (this *GDInstructionVariables) Collect(owner any, anyType string, layers *ArrayList) {
        var list string = anyType + "GDGameLayerList"; _ = list
        if this.Has(owner, list) {
            this.CollectList(func() IBasicArrayList { value := any(this.Get(owner, list)); if value == nil { var zero IBasicArrayList; return zero }; return value.(IBasicArrayList) }(), layers)
        } else if this.Has(owner, list + "OfList") {
            this.CollectList(func() IBasicArrayList { value := any(this.Get(owner, list + "OfList")); if value == nil { var zero IBasicArrayList; return zero }; return value.(IBasicArrayList) }(), layers)
        } else if func() bool { _, ok := any(owner).(IGDSceneGlobals); return ok }() {
            var state *GDInstructionState = (func() IGDSceneGlobals { value := any(owner); if value == nil { var zero IGDSceneGlobals; return zero }; return value.(IGDSceneGlobals) }()).GDSceneGlobals_().Instructions; _ = state
            if state.LayerListMap.ContainsKey(anyType) {
                this.CollectList(state.LayerListMap.Get(anyType), layers)
            }
        }
}


func (this *GDInstructionVariables) CollectList(list IBasicArrayList, layers *ArrayList) {
list = JavaDesktopDynamic(list)

        for index := int(0); index < list.Size(); index++ {
            var element any = list.Get(index); _ = element
            if func() bool { _, ok := any(element).(IGDGameLayer); return ok }() {
                layers.Add(func() IGDGameLayer { value := any(element); if value == nil { var zero IGDGameLayer; return zero }; return value.(IGDGameLayer) }())
            } else if func() bool { _, ok := any(element).(IBasicArrayList); return ok }() {
                this.CollectList(func() IBasicArrayList { value := any(element); if value == nil { var zero IBasicArrayList; return zero }; return value.(IBasicArrayList) }(), layers)
            }
        }
}

