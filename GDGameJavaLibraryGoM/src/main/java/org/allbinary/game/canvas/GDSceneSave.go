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

// Local save slots for primitive scene variables and sprite placements. 
type GDSceneSave struct {
    Settings *JavaTypedMap[string, *Profiles]
    SaveFrame int64
    LoadFrame int64
    LastSave int64
    LastLoad int64
    Saved bool
    Loaded bool
}

var GDSceneSave_DEFAULT string = "default"

func (this *GDSceneSave) initFields() {
    this.Settings = NewJavaTypedMap[string, *Profiles]()
    this.SaveFrame = int64(-1)
    this.LoadFrame = int64(-1)
    this.LastSave = int64(-1)
    this.LastLoad = int64(-1)
    
    
}

func NewGDSceneSave() *GDSceneSave {
javaObject := new(GDSceneSave)
 return JavaInit_NewGDSceneSave(javaObject, javaObject) }
func JavaInit_NewGDSceneSave(this *GDSceneSave, javaSelf any) *GDSceneSave {
    
    this.initFields()
    return this
}


func (this *GDSceneSave) Clear() {
        this.SaveFrame = int64(-1)
        this.LoadFrame = int64(-1)
        this.LastSave = int64(-1)
        this.LastLoad = int64(-1)
        this.Settings.Clear()
}


func (this *GDSceneSave) Configure(name string, standard bool, profiles string) {
        this.Settings.Put(name, NewProfiles(standard, profiles))
}


func (this *GDSceneSave) Completed(save bool, success bool, frame int64) bool {
        return func() bool { if save { return this.SaveFrame == frame && this.Saved == success }; return this.LoadFrame == frame && this.Loaded == success }()
}


func (this *GDSceneSave) Elapsed(save bool, now int64) float64 {
        var then int64 = func() int64 { if save { return this.LastSave }; return this.LastLoad }(); _ = then
        return func() float64 { if then < 0 { return float64(-1) }; return float64((now - then)) * 0.001 }()
}


func (this *GDSceneSave) Allowed(variable string, profile string) bool {
        if this.Settings.ContainsKey(variable) {
            return this.Settings.Get(variable).Allows(profile)
        }
        return (len(profile) == 0) || (GDSceneSave_DEFAULT == profile)
}


// throws Exception
func (this *GDSceneSave) Variables(vars *GDInstructionVariables, scope any, names *ArrayList, profile string, data *JSONObject, save bool) {
        for name := range Java_DesktopRange[string](names) { _ = name;
            if !this.Allowed(name, profile) {
                continue
            }
            if save {
                var value any = vars.Get(scope, name); _ = value
                if Java_IsNumber(value) || func() bool { _, ok := any(value).(string); return ok }() || func() bool { _, ok := any(value).(bool); return ok }() {
                    data.Put(name, value)
                }
            } else if data.Has(name) {
                vars.Set(scope, name, data.Get(name))
            }
        }
}


// throws Exception
func GDSceneSave_Capture(factory *GDExtensionObjectList) *JSONArray {
        var records *JSONArray = NewJSONArray(); _ = records
        for i := int(0); i < factory.Instances.Size(); i++ {
            var layer IGDGameLayer = func() IGDGameLayer { value := any(factory.Instances.Get(i)); if value == nil { var zero IGDGameLayer; return zero }; return value.(IGDGameLayer) }(); _ = layer
            if layer.IsDestroyed() {
                continue
            }
            var anyType IGDObject = layer.GDGameLayer_().GdObject; _ = anyType
            var row *JSONObject = NewJSONObject(); _ = row
            row.Put("x", anyType.X())
            row.Put("y", anyType.Y())
            row.Put("angle", int(anyType.Angle()))
            row.Put("animation", anyType.GDObject_().Animation)
            row.Put("z", anyType.GDObject_().ZOrder)
            row.Put("layer", anyType.GDObject_().GdLayerName)
            row.Put("visible", layer.IsVisible())
            records.Put(row)
        }
        return records
}


// throws Exception
func GDSceneSave_Restore(state *GDInstructionState, factory *GDExtensionObjectList, records *JSONArray) {
        for i := int(factory.Instances.Size() - 1); i >= records.Length(); i-- {
            (func() IGDGameLayer { value := any(factory.Instances.Get(i)); if value == nil { var zero IGDGameLayer; return zero }; return value.(IGDGameLayer) }()).SetDestroyed(true)
        }
        for i := int(0); i < records.Length(); i++ {
            var row *JSONObject = records.GetJSONObject(i); _ = row
            var x int = row.GetInt("x"); _ = x
            var y int = row.GetInt("y"); _ = y
            var layerName string = row.GetString("layer"); _ = layerName
            var layer IGDGameLayer = func() IGDGameLayer { if i < factory.Instances.Size() { return func() IGDGameLayer { value := any(factory.Instances.Get(i)); if value == nil { var zero IGDGameLayer; return zero }; return value.(IGDGameLayer) }() }; return factory.Create(state, x, y, layerName) }(); _ = layer
            var anyType IGDObject = layer.GDGameLayer_().GdObject; _ = anyType
            anyType.GDObject_().GdLayerName = layerName
            anyType.GDObject_().ZOrder = row.GetInt("z")
            layer.SetPosition(x, y, anyType.GDObject_().ZOrder)
            layer.UpdateGDObject(0)
            if anyType.SetAnimationByIndex(row.GetInt("animation")) {
                layer.ResetAnimation()
            }
            anyType.SetAngle(int16(row.GetInt("angle")), layer)
            if state.HasPhysics() {
                state.Physics().RestorePlacement(layer)
            }
            layer.SetVisible(row.GetBoolean("visible"))
        }
}


func (this *GDSceneSave) Run(state *GDInstructionState, scene IGDSceneGlobals, globals IGDGlobals, definition *Definition, slot string, profile string, save bool, client AbeClientInformationInterface) bool {
client = JavaDesktopDynamic(client)

scene = JavaDesktopDynamic(scene)

globals = JavaDesktopDynamic(globals)

        var name string = "GDState_" + strings.ReplaceAll(strings.ReplaceAll(slot, string('/'), string('_')), string('\\'), string('_')); _ = name
        if tryControl1, tryResult1 := func() (tryControl1 int, tryResult1 bool) {
            defer func() {
                if recovered := recover(); recovered != nil {
                    failure := Java_ToError(recovered)
                    _ = failure
            if save {
                this.Saved = false
            } else {
                this.Loaded = false
            }
                }
            }()
            var data *JSONObject; _ = data
            if save {
                data = NewJSONObject()
                data.Put("globals", NewJSONObject())
                data.Put("scene", NewJSONObject())
                data.Put("sprites", NewJSONObject())
            } else {
                data = state.Load(name, client, false).GetJSONObject("snapshot").GetJSONObject("value")
            }
            this.Variables(state.Variables, globals, definition.Globals, profile, data.GetJSONObject("globals"), save)
            this.Variables(state.Variables, scene, definition.Locals, profile, data.GetJSONObject("scene"), save)
            var sprites *JSONObject = data.GetJSONObject("sprites"); _ = sprites
            for type_ := range Java_DesktopRange[string](definition.Types.KeySet()) { _ = type_;
                if !definition.Profiles.Get(type_).Allows(profile) {
                    continue
                }
                var factory *GDExtensionObjectList = Java_CollectionValue[*GDExtensionObjectList](definition.Types.Get(type_)); _ = factory
                if save {
                    sprites.Put(type_, GDSceneSave_Capture(factory))
                } else if sprites.Has(type_) {
                    GDSceneSave_Restore(state, factory, sprites.GetJSONArray(type_))
                }
            }
            if save {
                state.StoreValue(name, NewJSONObject(), "snapshot", data, client)
                this.LastSave = state.SceneTime()
                this.Saved = true
            } else {
                this.LastLoad = state.SceneTime()
                this.Loaded = true
            }
            return
        }(); tryControl1 == 1 {
            return tryResult1
        }
        if save {
            this.SaveFrame = state.FrameIndex()
        } else {
            this.LoadFrame = state.FrameIndex()
        }
        return func() bool { if save { return this.Saved }; return this.Loaded }()
}

type Profiles struct {
    Standard bool
    Names []string
}


func (this *Profiles) initFields() {
        
        
}
    

    func NewProfiles(standard bool, names string) *Profiles {
javaObject := new(Profiles)
 return JavaInit_NewProfiles(javaObject, javaObject, standard, names) }
func JavaInit_NewProfiles(this *Profiles, javaSelf any, standard bool, names string) *Profiles {
        
        this.initFields()
            this.Standard = standard
            this.Names = strings.Split(names, ",")
        return this
    }
    

    func (this *Profiles) Allows(profile string) bool {
            for candidate := range Java_DesktopRange[string](strings.Split(profile, ",")) { _ = candidate;
                var value string = strings.TrimSpace(candidate); _ = value
                if ((len(value) == 0) || (GDSceneSave_DEFAULT == value)) && this.Standard {
                    return true
                }
                if (len(value) == 0) {
                    continue
                }
                for name := range Java_DesktopRange[string](this.Names) { _ = name;
                    if (value == strings.TrimSpace(name)) {
                        return true
                    }
                }
            }
            return false
    }

type Definition struct {
    Profiles *JavaTypedMap[string, *Profiles]
    Types *JavaTypedMap[string, *GDExtensionObjectList]
    Globals *ArrayList
    Locals *ArrayList
}


func (this *Definition) initFields() {
        this.Profiles = NewJavaTypedMap[string, *Profiles]()
        this.Types = NewJavaTypedMap[string, *GDExtensionObjectList]()
        this.Globals = NewArrayList()
        this.Locals = NewArrayList()
}

func NewDefinition() *Definition {
javaObject := new(Definition)
 return JavaInit_NewDefinition(javaObject, javaObject) }
func JavaInit_NewDefinition(this *Definition, javaSelf any) *Definition {
    
    this.initFields()
    return this
}
    

    func (this *Definition) Variable(name string, global bool) {
            if global {
                this.Globals.Add(name)
            } else {
                this.Locals.Add(name)
            }
    }
    

    func (this *Definition) AnyType(name string, factory *GDExtensionObjectList, standard bool, profiles string) {
            this.Profiles.Put(name, NewProfiles(standard, profiles))
            this.Types.Put(name, factory)
    }

