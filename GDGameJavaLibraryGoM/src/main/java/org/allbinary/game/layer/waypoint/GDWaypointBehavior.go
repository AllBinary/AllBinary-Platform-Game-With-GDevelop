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

type GDWaypointBehavior struct {
javaDesktopSelf any

    WaypointBehaviorBase
    LogUtil *LogUtil
    UnitWaypointStrings *UnitWaypointStrings
    LongWeaponRange int
    SensorAction *SensorAction
    CompleteTimeDelayHelper ITimeDelayHelper
    CurrentGeographicMapCellHistoryP *GeographicMapCellHistory
    LastPathGeographicMapCellPosition IGeographicMapCellPosition
    CurrentPathGeographicMapCellPosition IGeographicMapCellPosition
    FAKE_WAYPOINT_LAYER ICollidableDestroyableDamageableLayer
    TargetListP IBasicArrayList
    Moving bool
    MovingFromStopped bool
    WaypointPathsListP IBasicArrayList
    PossibleTargetList IBasicArrayList
    CurrentTargetDistance int
    CurrentTargetLayerInterfaceP ICollidableDestroyableDamageableLayer
    CurrentTargetGeographicMapCellPosition IGeographicMapCellPosition
    TrackingWaypoint bool
    AssociatedAdvancedRTSGameLayer PathFindingLayerInterface
    RepeatedToLong ITimeDelayHelper
}

// Implements WaypointEventListenerInterface

// The Java class GDWaypointBehavior has subclasses so its variables are this interface
type IGDWaypointBehavior interface {
    IWaypointBehaviorBase
    GDWaypointBehavior_() *GDWaypointBehavior
    InitRange(weaponRange int)
    OnEvent(eventObject IAllBinaryEventObject)
    OnWaypointEvent(event *RTSLayerEvent)
    AddWaypointFromUser(advancedRTSGameLayer PathFindingLayerInterface)
    AddWaypointFromBuilding(advancedRTSGameLayer PathFindingLayerInterface)
    IsWaypointListEmptyOrOnlyTargets() bool
    InsertWaypoint(index int, rtsLayer ICollidableDestroyableDamageableLayer) bool
    Move()
    SetRandomGeographicMapCellHistory(pathsList IBasicArrayList)
    SetGeographicMapCellHistoryPath(geographicMapCellPositionBasicArrayList IBasicArrayList)
    CanInsertWaypoint(index int, rtsLayer ICollidableDestroyableDamageableLayer) bool
    AddBuildingChase(allbinaryLayer IAllBinaryLayer, cellPosition IGeographicMapCellPosition)
    MoveAwayFromBuilding(buildingLayer PathFindingLayerInterface)
    NeedToMove() bool
    GetMovementLogicAsString() string
    IsMovingFromStopped() bool
    SetMovingFromStopped(movingFromStopped bool)
    SetWaypointPathsList(waypointPathsList IBasicArrayList)
    GetWaypointPathsList() IBasicArrayList
    IsMoving() bool
    SetMoving(moving bool)
    IsTrackingWaypoint() bool
    GetPossibleTargetList() IBasicArrayList
    SetLastPathGeographicMapCellPosition(lastPathGeographicMapCellPosition IGeographicMapCellPosition)
    GetLastPathGeographicMapCellPosition() IGeographicMapCellPosition
    SetCurrentPathGeographicMapCellPosition(currentPathGeographicMapCellPosition IGeographicMapCellPosition)
    GetCurrentPathGeographicMapCellPosition() IGeographicMapCellPosition
    SetSensorAction(sensorAction *SensorAction)
    GetSensorAction() *SensorAction
    GetTargetList() IBasicArrayList
    SetCurrentTargetLayerInterface(currentTargetLayerInterface ICollidableDestroyableDamageableLayer)
    GetCurrentTargetLayerInterface() ICollidableDestroyableDamageableLayer
    SetCurrentTargetDistance(currentTargetDistance int)
    GetCurrentTargetDistance() int
    GetCompleteTimeDelayHelper() ITimeDelayHelper
    GetCurrentGeographicMapCellHistory() *GeographicMapCellHistory
    SetTrackingWaypoint(trackingWaypoint bool)
}

func (this *GDWaypointBehavior) GDWaypointBehavior_() *GDWaypointBehavior {
    return this
}

var GDWaypointBehavior_DEFAULT IBasicArrayList 

func (this *GDWaypointBehavior) initFields() {
    this.LogUtil = LogUtil_GetInstance()
    this.UnitWaypointStrings = UnitWaypointStrings_GetInstance()
    this.LongWeaponRange = 0
    this.SensorAction = SensorActionFactory_GetInstance().ATTACK
    
    
    this.LastPathGeographicMapCellPosition = SimpleGeographicMapCellPositionFactory_NULL_GEOGRAPHIC_MAP_CELL_POSITION
    this.CurrentPathGeographicMapCellPosition = SimpleGeographicMapCellPositionFactory_NULL_GEOGRAPHIC_MAP_CELL_POSITION
    
    
    this.Moving = false
    this.MovingFromStopped = false
    this.WaypointPathsListP = BasicArrayListUtil_GetInstance().GetImmutableInstance()
    
    this.CurrentTargetDistance = Integer_MAX_VALUE
    this.CurrentTargetLayerInterfaceP = CollidableDestroyableDamageableLayer_GetNullInstance()
    this.CurrentTargetGeographicMapCellPosition = SimpleGeographicMapCellPositionFactory_NULL_GEOGRAPHIC_MAP_CELL_POSITION
    
    
    this.RepeatedToLong = NewTimeDelayHelper(22000)
}


func NewGDWaypointBehavior(associatedAdvancedRTSGameLayer PathFindingLayerInterface, fakeWaypoint ICollidableDestroyableDamageableLayer) *GDWaypointBehavior {
associatedAdvancedRTSGameLayer = JavaDesktopDynamic(associatedAdvancedRTSGameLayer)

fakeWaypoint = JavaDesktopDynamic(fakeWaypoint)

javaObject := new(GDWaypointBehavior)
 return JavaInit_NewGDWaypointBehavior(javaObject, javaObject, associatedAdvancedRTSGameLayer, fakeWaypoint) }
func JavaInit_NewGDWaypointBehavior(this *GDWaypointBehavior, javaSelf any, associatedAdvancedRTSGameLayer PathFindingLayerInterface, fakeWaypoint ICollidableDestroyableDamageableLayer) *GDWaypointBehavior {
associatedAdvancedRTSGameLayer = JavaDesktopDynamic(associatedAdvancedRTSGameLayer)

fakeWaypoint = JavaDesktopDynamic(fakeWaypoint)

this.javaDesktopSelf = javaSelf

GDWaypointBehavior_EnsureInitialized()

    
    JavaInit_NewWaypointBehaviorBase(&this.WaypointBehaviorBase, javaSelf)
    this.initFields()
        this.AssociatedAdvancedRTSGameLayer = associatedAdvancedRTSGameLayer
        this.CompleteTimeDelayHelper = NewTimeDelayHelper(30000)
        this.TargetListP = NewBasicArrayListD()
        this.PossibleTargetList = NewBasicArrayListD()
        this.SetWaypointPathsList((*GDWaypointBehavior_DEFAULT_Access()))
        this.CurrentGeographicMapCellHistoryP = NewGeographicMapCellHistory()
        this.FAKE_WAYPOINT_LAYER = fakeWaypoint
    return this
}


func (this *GDWaypointBehavior) InitRange(weaponRange int) {
        this.LongWeaponRange = weaponRange / 2
}


func (this *GDWaypointBehavior) OnEvent(eventObject IAllBinaryEventObject) {
eventObject = JavaDesktopDynamic(eventObject)

        ForcedLogUtil_Log(EventStrings_GetInstance().PERFORMANCE_MESSAGE, this)
}


// throws Exception
func (this *GDWaypointBehavior) OnWaypointEvent(event *RTSLayerEvent) {
        var advancedRTSGameLayer PathFindingLayerInterface = func() PathFindingLayerInterface { value := any(event.GetRtsLayer()); if value == nil { var zero PathFindingLayerInterface; return zero }; return value.(PathFindingLayerInterface) }(); _ = advancedRTSGameLayer
        this.AssociatedAdvancedRTSGameLayer.GetWaypointLogHelper().OnWaypointEvent(this.AssociatedAdvancedRTSGameLayer, advancedRTSGameLayer)
        if this.AssociatedAdvancedRTSGameLayer.IsSelected() {
            JavaDesktopDynamic[IGDWaypointBehavior](this).AddWaypointFromUser(advancedRTSGameLayer)
        } else if advancedRTSGameLayer.ShouldAddWaypointFromBuilding() {
            this.AddWaypointFromBuilding(advancedRTSGameLayer)
        }
}


// throws Exception
func (this *GDWaypointBehavior) AddWaypointFromUser(advancedRTSGameLayer PathFindingLayerInterface) {
advancedRTSGameLayer = JavaDesktopDynamic(advancedRTSGameLayer)

}


// throws Exception
func (this *GDWaypointBehavior) AddWaypointFromBuilding(advancedRTSGameLayer PathFindingLayerInterface) {
advancedRTSGameLayer = JavaDesktopDynamic(advancedRTSGameLayer)

        if advancedRTSGameLayer == PrimaryWaypointHelper_GetInstance().GetWaypointLayer() || advancedRTSGameLayer.GetParentLayer() == this.AssociatedAdvancedRTSGameLayer.GetParentLayer() {
            if !this.TargetListP.Contains(advancedRTSGameLayer) {
                this.AssociatedAdvancedRTSGameLayer.GetWaypointLogHelper().AddWaypointFromBuilding(this.AssociatedAdvancedRTSGameLayer, advancedRTSGameLayer)
                if advancedRTSGameLayer.IsDestroyed() {
                    panic(errors.New(JavaDesktopString("Trying to add a dead: " + JavaDesktopString(advancedRTSGameLayer))))
                }
                this.TargetListP.Add(advancedRTSGameLayer)
                this.AssociatedAdvancedRTSGameLayer.GetWaypointLogHelper().AddWaypointFromBuildingList(this.AssociatedAdvancedRTSGameLayer, advancedRTSGameLayer, this.TargetListP)
            }
        }
}


func (this *GDWaypointBehavior) IsWaypointListEmptyOrOnlyTargets() bool {
        return false
}


// throws Exception
func (this *GDWaypointBehavior) InsertWaypoint(index int, rtsLayer ICollidableDestroyableDamageableLayer) bool {
rtsLayer = JavaDesktopDynamic(rtsLayer)

        if this.CanInsertWaypoint(index, rtsLayer) {
            this.AssociatedAdvancedRTSGameLayer.GetWaypointLogHelper().InsertWaypoint(this.AssociatedAdvancedRTSGameLayer, index, rtsLayer, this.GetName())
            if rtsLayer.IsDestroyed() {
                panic(errors.New(JavaDesktopString("Trying to add a dead: " + JavaDesktopString(rtsLayer))))
            }
            this.TargetListP.AddAt(index, rtsLayer)
            this.AssociatedAdvancedRTSGameLayer.GetWaypointLogHelper().InsertWaypointList(this.AssociatedAdvancedRTSGameLayer, index, rtsLayer, this.GetName(), this.TargetListP)
            return true
        }
        return false
}


func (this *GDWaypointBehavior) Move() {
        if this.IsMoving() {
            this.SetMovingFromStopped(false)
        } else {
            this.SetMovingFromStopped(true)
        }
        this.SetMoving(false)
}


// throws Exception
func (this *GDWaypointBehavior) SetRandomGeographicMapCellHistory(pathsList IBasicArrayList) {
pathsList = JavaDesktopDynamic(pathsList)

        if pathsList == BasicArrayListUtil_GetInstance().GetImmutableInstance() {
            this.AssociatedAdvancedRTSGameLayer.GetWaypointLogHelper().SetRandomGeographicMapCellHistory(this.AssociatedAdvancedRTSGameLayer)
            return
        }
        var size int = pathsList.Size(); _ = size
        this.AssociatedAdvancedRTSGameLayer.GetWaypointLogHelper().SetRandomGeographicMapCellHistoryList(this.AssociatedAdvancedRTSGameLayer, pathsList)
        if size > 0 {
            var geographicMapCellPositionBasicArrayList IBasicArrayList = func() IBasicArrayList { value := any(BasicArrayListUtil_GetInstance().GetRandom(pathsList)); if value == nil { var zero IBasicArrayList; return zero }; return value.(IBasicArrayList) }(); _ = geographicMapCellPositionBasicArrayList
            JavaDesktopDynamic[IGDWaypointBehavior](this).SetGeographicMapCellHistoryPath(geographicMapCellPositionBasicArrayList)
        }
}


// throws Exception
func (this *GDWaypointBehavior) SetGeographicMapCellHistoryPath(geographicMapCellPositionBasicArrayList IBasicArrayList) {
geographicMapCellPositionBasicArrayList = JavaDesktopDynamic(geographicMapCellPositionBasicArrayList)

        this.LastPathGeographicMapCellPosition = SimpleGeographicMapCellPositionFactory_NULL_GEOGRAPHIC_MAP_CELL_POSITION
        if this.AssociatedAdvancedRTSGameLayer.IsShowMoreCaptionStates() {
            this.AssociatedAdvancedRTSGameLayer.GetCaptionAnimationHelper().Update(this.UnitWaypointStrings.PATHING, BasicColorFactory_GetInstance().GREEN)
        }
        this.CurrentGeographicMapCellHistoryP.Init()
        this.AssociatedAdvancedRTSGameLayer.Init_Java(this.CurrentGeographicMapCellHistoryP, geographicMapCellPositionBasicArrayList)
        this.SetTrackingWaypoint(true)
        this.GetCompleteTimeDelayHelper().SetStartTimeTNT()
}


func (this *GDWaypointBehavior) CanInsertWaypoint(index int, rtsLayer ICollidableDestroyableDamageableLayer) bool {
rtsLayer = JavaDesktopDynamic(rtsLayer)

        if this.TargetListP.Size() > 4 {
        } else if this.TargetListP.Contains(rtsLayer) {
        } else {
            return true
        }
        return false
}


// throws Exception
func (this *GDWaypointBehavior) AddBuildingChase(allbinaryLayer IAllBinaryLayer, cellPosition IGeographicMapCellPosition) {
allbinaryLayer = JavaDesktopDynamic(allbinaryLayer)

cellPosition = JavaDesktopDynamic(cellPosition)

}


// throws Exception
func (this *GDWaypointBehavior) MoveAwayFromBuilding(buildingLayer PathFindingLayerInterface) {
buildingLayer = JavaDesktopDynamic(buildingLayer)

        var geographicMapCellPosition IGeographicMapCellPosition = this.AssociatedAdvancedRTSGameLayer.GetCurrentGeographicMapCellPosition(); _ = geographicMapCellPosition
        if geographicMapCellPosition == SimpleGeographicMapCellPositionFactory_NULL_GEOGRAPHIC_MAP_CELL_POSITION {
            return
        }
        var list IBasicArrayList = buildingLayer.GetGeographicMapCellPositionArea().GetOccupyingGeographicMapCellPositionList(); _ = list
        if list.Contains(geographicMapCellPosition) {
            if this.InsertWaypoint(0, this.FAKE_WAYPOINT_LAYER) {
                this.AssociatedAdvancedRTSGameLayer.GetWaypointLogHelper().MoveAwayFromBuilding(this.AssociatedAdvancedRTSGameLayer)
                this.SetCurrentTargetLayerInterface(func() ICollidableDestroyableDamageableLayer { value := any(this.FAKE_WAYPOINT_LAYER); if value == nil { var zero ICollidableDestroyableDamageableLayer; return zero }; return value.(ICollidableDestroyableDamageableLayer) }())
                var pathsList IBasicArrayList = buildingLayer.GetMoveOutOfBuildAreaPath(geographicMapCellPosition); _ = pathsList
                this.AssociatedAdvancedRTSGameLayer.SetClosestGeographicMapCellHistory(pathsList)
            }
        }
}


func (this *GDWaypointBehavior) NeedToMove() bool {
        this.AssociatedAdvancedRTSGameLayer.GetWaypointLogHelper().NeedToMove(this.AssociatedAdvancedRTSGameLayer, this)
        if this.IsTrackingWaypoint() || this.SensorAction == SensorActionFactory_GetInstance().EVADE || (this.CurrentTargetLayerInterfaceP != CollidableDestroyableDamageableLayer_GetNullInstance() && this.GetCurrentTargetDistance() >= this.LongWeaponRange + this.CurrentTargetLayerInterfaceP.GetHalfHeight()) {
            this.RepeatedToLong.SetStartTimeTNT()
            return true
        }
        if this.RepeatedToLong.IsTimeTNT() {
            var message string = "Repeating too long: " + this.GetMovementLogicAsString(); _ = message
            ForcedLogUtil_Log(message, this.AssociatedAdvancedRTSGameLayer)
        }
        return false
}


func (this *GDWaypointBehavior) GetMovementLogicAsString() string {
        var stringBuffer *StringMaker = NewStringMaker(); _ = stringBuffer
        stringBuffer.Append("isTrackingWaypoint: ")
        stringBuffer.Appendboolean(this.IsTrackingWaypoint())
        stringBuffer.Append(" sensorAction: ")
        stringBuffer.Append(this.SensorAction.Name)
        stringBuffer.Append(" getCurrentTargetLayerInterface: ")
        stringBuffer.Append(StringUtil_GetInstance().ToString(this.CurrentTargetLayerInterfaceP))
        if this.CurrentTargetLayerInterfaceP != CollidableDestroyableDamageableLayer_GetNullInstance() {
            stringBuffer.Append(" Target Range: ")
            stringBuffer.Appendint(this.GetCurrentTargetDistance())
            stringBuffer.Append(" >= ")
            stringBuffer.Appendint(this.LongWeaponRange + this.CurrentTargetLayerInterfaceP.GetHalfHeight())
        }
        return JavaDesktopString(stringBuffer)
}


func (this *GDWaypointBehavior) IsMovingFromStopped() bool {
        return this.MovingFromStopped
}


func (this *GDWaypointBehavior) SetMovingFromStopped(movingFromStopped bool) {
        this.MovingFromStopped = movingFromStopped
}


func (this *GDWaypointBehavior) SetWaypointPathsList(waypointPathsList IBasicArrayList) {
waypointPathsList = JavaDesktopDynamic(waypointPathsList)

        this.WaypointPathsListP = waypointPathsList
}


func (this *GDWaypointBehavior) GetWaypointPathsList() IBasicArrayList {
        return this.WaypointPathsListP
}


func (this *GDWaypointBehavior) IsMoving() bool {
        return this.Moving
}


func (this *GDWaypointBehavior) SetMoving(moving bool) {
        this.Moving = moving
}


func (this *GDWaypointBehavior) IsTrackingWaypoint() bool {
        return this.TrackingWaypoint
}


func (this *GDWaypointBehavior) GetPossibleTargetList() IBasicArrayList {
        return this.PossibleTargetList
}


func (this *GDWaypointBehavior) SetLastPathGeographicMapCellPosition(lastPathGeographicMapCellPosition IGeographicMapCellPosition) {
lastPathGeographicMapCellPosition = JavaDesktopDynamic(lastPathGeographicMapCellPosition)

        this.LastPathGeographicMapCellPosition = lastPathGeographicMapCellPosition
}


func (this *GDWaypointBehavior) GetLastPathGeographicMapCellPosition() IGeographicMapCellPosition {
        return this.LastPathGeographicMapCellPosition
}


func (this *GDWaypointBehavior) SetCurrentPathGeographicMapCellPosition(currentPathGeographicMapCellPosition IGeographicMapCellPosition) {
currentPathGeographicMapCellPosition = JavaDesktopDynamic(currentPathGeographicMapCellPosition)

        this.AssociatedAdvancedRTSGameLayer.GetWaypointLogHelper().SetCurrentPathGeographicMapCellPosition(this.AssociatedAdvancedRTSGameLayer, this.CurrentPathGeographicMapCellPosition, currentPathGeographicMapCellPosition)
        this.CurrentPathGeographicMapCellPosition = currentPathGeographicMapCellPosition
}


func (this *GDWaypointBehavior) GetCurrentPathGeographicMapCellPosition() IGeographicMapCellPosition {
        return this.CurrentPathGeographicMapCellPosition
}


func (this *GDWaypointBehavior) SetSensorAction(sensorAction *SensorAction) {
        this.SensorAction = sensorAction
}


func (this *GDWaypointBehavior) GetSensorAction() *SensorAction {
        return this.SensorAction
}


func (this *GDWaypointBehavior) GetTargetList() IBasicArrayList {
        return this.TargetListP
}


// throws Exception
func (this *GDWaypointBehavior) SetCurrentTargetLayerInterface(currentTargetLayerInterface ICollidableDestroyableDamageableLayer) {
currentTargetLayerInterface = JavaDesktopDynamic(currentTargetLayerInterface)

        this.CurrentTargetLayerInterfaceP = currentTargetLayerInterface
        if this.CurrentTargetLayerInterfaceP != CollidableDestroyableDamageableLayer_GetNullInstance() {
            this.CurrentTargetGeographicMapCellPosition = (func() PathFindingLayerInterface { value := any(this.CurrentTargetLayerInterfaceP); if value == nil { var zero PathFindingLayerInterface; return zero }; return value.(PathFindingLayerInterface) }()).GetCurrentGeographicMapCellPosition()
        } else {
            this.CurrentTargetGeographicMapCellPosition = SimpleGeographicMapCellPositionFactory_NULL_GEOGRAPHIC_MAP_CELL_POSITION
        }
}


func (this *GDWaypointBehavior) GetCurrentTargetLayerInterface() ICollidableDestroyableDamageableLayer {
        return this.CurrentTargetLayerInterfaceP
}


func (this *GDWaypointBehavior) SetCurrentTargetDistance(currentTargetDistance int) {
        this.CurrentTargetDistance = currentTargetDistance
}


func (this *GDWaypointBehavior) GetCurrentTargetDistance() int {
        return this.CurrentTargetDistance
}


func (this *GDWaypointBehavior) GetCompleteTimeDelayHelper() ITimeDelayHelper {
        return this.CompleteTimeDelayHelper
}


func (this *GDWaypointBehavior) GetCurrentGeographicMapCellHistory() *GeographicMapCellHistory {
        return this.CurrentGeographicMapCellHistoryP
}


func (this *GDWaypointBehavior) SetTrackingWaypoint(trackingWaypoint bool) {
        this.TrackingWaypoint = trackingWaypoint
}


var GDWaypointBehavior_classInit JavaClassInit
func GDWaypointBehavior_EnsureInitialized() {
GDWaypointBehavior_classInit.Ensure(func() {
GDWaypointBehavior_DEFAULT = NewImmutableBasicArrayList("DefaultAndImmutable", 0)
})
}
func GDWaypointBehavior_DEFAULT_Access() *IBasicArrayList { GDWaypointBehavior_EnsureInitialized(); return &GDWaypointBehavior_DEFAULT }

func (this *GDWaypointBehavior) JavaDesktopReceiver() any { if this==nil {return nil}; return this.javaDesktopSelf }
func (this *GDWaypointBehavior) JavaDesktopSetSelf(self any) { this.javaDesktopSelf = self }
