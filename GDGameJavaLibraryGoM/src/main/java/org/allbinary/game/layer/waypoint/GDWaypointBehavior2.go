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

type GDWaypointBehavior2 struct {
    GDWaypointBehavior
    UnitWaypointStrings *UnitWaypointStrings
    LayerDistanceUtil *LayerDistanceUtil
    PathFindingThreadPool IThreadPool
    TargetWithoutSensors bool
    SensorRange int
    CloseRange int
    ProgressTimeDelayHelper ITimeDelayHelper
    NextUnvisitedPathGeographicMapCellPositionP IGeographicMapCellPosition
    AfterNextUnvisitedPathGeographicMapCellPosition IGeographicMapCellPosition
    WanderPathsList IBasicArrayList
    WaypointPathRunnable IWaypointPathRunnableBase
    WaitingOnTargetPath bool
    WaitingOnWaypointPath bool
    TargetWithoutCachedPathLayerInterface ICollidableDestroyableDamageableLayer
    BuildingSteeringVisitor *BuildingSteeringVisitor
}

var GDWaypointBehavior2_TARGET_DISTANCE string = "Target Distance"
var GDWaypointBehavior2_TARGET_LAYER string = "Target Layer"
var GDWaypointBehavior2_RunningWaypointPathList IBasicArrayList 

func (this *GDWaypointBehavior2) initFields() {
    this.UnitWaypointStrings = UnitWaypointStrings_GetInstance()
    this.LayerDistanceUtil = LayerDistanceUtil_GetInstance()
    this.PathFindingThreadPool = PathFindingThreadPool_GetInstance()
    this.TargetWithoutSensors = true
    this.SensorRange = 0
    this.CloseRange = 0
    
    this.NextUnvisitedPathGeographicMapCellPositionP = SimpleGeographicMapCellPositionFactory_NULL_GEOGRAPHIC_MAP_CELL_POSITION
    this.AfterNextUnvisitedPathGeographicMapCellPosition = SimpleGeographicMapCellPositionFactory_NULL_GEOGRAPHIC_MAP_CELL_POSITION
    
    
    
    
    this.TargetWithoutCachedPathLayerInterface = CollidableDestroyableDamageableLayer_GetNullInstance()
    this.BuildingSteeringVisitor = NewBuildingSteeringVisitor(this)
}


func NewGDWaypointBehavior2(ownerAdvancedRTSGameLayer PathFindingLayerInterface, fakeWaypoint ICollidableDestroyableDamageableLayer) *GDWaypointBehavior2 {
ownerAdvancedRTSGameLayer = JavaDesktopDynamic(ownerAdvancedRTSGameLayer)

fakeWaypoint = JavaDesktopDynamic(fakeWaypoint)

javaObject := new(GDWaypointBehavior2)
 return JavaInit_NewGDWaypointBehavior2(javaObject, javaObject, ownerAdvancedRTSGameLayer, fakeWaypoint) }
func JavaInit_NewGDWaypointBehavior2(this *GDWaypointBehavior2, javaSelf any, ownerAdvancedRTSGameLayer PathFindingLayerInterface, fakeWaypoint ICollidableDestroyableDamageableLayer) *GDWaypointBehavior2 {
ownerAdvancedRTSGameLayer = JavaDesktopDynamic(ownerAdvancedRTSGameLayer)

fakeWaypoint = JavaDesktopDynamic(fakeWaypoint)

GDWaypointBehavior2_EnsureInitialized()

    
        JavaInit_NewGDWaypointBehavior(&this.GDWaypointBehavior, javaSelf, ownerAdvancedRTSGameLayer, fakeWaypoint)
        this.initFields()
        this.ProgressTimeDelayHelper = NewTimeDelayHelper(5000)
        this.WanderPathsList = NewBasicArrayListD()
        this.WaypointPathRunnable = NewWaypointPathRunnable()
    return this
}


func (this *GDWaypointBehavior2) InitRange(weaponRange int) {
        this.GDWaypointBehavior.InitRange(weaponRange)
        this.CloseRange = weaponRange
        this.SensorRange = weaponRange * 4
        this.AssociatedAdvancedRTSGameLayer.GetWaypoint2LogHelper().InitRange(this.AssociatedAdvancedRTSGameLayer, this.CloseRange, this.SensorRange)
}


func (this *GDWaypointBehavior2) IsRunning() bool {
        if this.WaypointPathRunnable.IsRunning() {
            return true
        } else {
            return false
        }
    panic("unreachable")
}


// throws Exception
func (this *GDWaypointBehavior2) ProcessTick(allBinaryLayerManager IAllBinaryLayerManager) {
allBinaryLayerManager = JavaDesktopDynamic(allBinaryLayerManager)

        if this.WaypointPathsListP == (*GDWaypointBehavior_DEFAULT_Access()) {
            return
        }
        if this.CurrentTargetLayerInterfaceP != CollidableDestroyableDamageableLayer_GetNullInstance() && this.GetCurrentGeographicMapCellHistory().GetTotalVisited() > this.GetCurrentGeographicMapCellHistory().GetTotalNotVisited() {
            this.UpdatePathOnTargetMove(this.UnitWaypointStrings.VISITED_MOST_OF_THE_PATH)
        }
        if this.WaypointPathRunnable.IsRunning() {
            if this.WaypointPathsListP != (*GDWaypointBehavior2_RunningWaypointPathList_Access()) {
                this.WaypointPathRunnable.SetRunning(false)
                if this.WaitingOnTargetPath {
                    this.SetTargetPath()
                } else if this.WaitingOnWaypointPath {
                    this.SetWaypointPath(this.WaypointPathRunnable.GetTargetLayer())
                } else {
                    panic(errors.New(JavaDesktopString("Should not happen")))
                }
            } else {
                this.UpdatePathOnTargetMove(this.UnitWaypointStrings.RETURNING_AS_WAYPOINT_PATH_LIST)
                return
            }
        }
        this.ProcessTargetList()
        if !this.WaypointPathRunnable.IsRunning() {
            this.ProcessWaypoint()
        } else {
            return
        }
        if !this.WaypointPathRunnable.IsRunning() {
            this.ProcessTargeting()
        } else {
            return
        }
        if !this.WaypointPathRunnable.IsRunning() {
            this.TeleportIfNoProgress()
        } else {
            return
        }
}


// throws Exception
func (this *GDWaypointBehavior2) OnEnemyMovement(layerInterface PathFindingLayerInterface) {
layerInterface = JavaDesktopDynamic(layerInterface)

        var anotherTargetDistance int = this.LayerDistanceUtil.GetDistance(func() ICollidableDestroyableDamageableLayer { value := any(this.AssociatedAdvancedRTSGameLayer); if value == nil { var zero ICollidableDestroyableDamageableLayer; return zero }; return value.(ICollidableDestroyableDamageableLayer) }(), func() ICollidableDestroyableDamageableLayer { value := any(layerInterface); if value == nil { var zero ICollidableDestroyableDamageableLayer; return zero }; return value.(ICollidableDestroyableDamageableLayer) }()); _ = anotherTargetDistance
        if any(layerInterface) == any(this.CurrentTargetLayerInterfaceP) {
            this.SetCurrentTargetDistance(anotherTargetDistance)
        } else {
            this.ProcessPossibleTarget(layerInterface, anotherTargetDistance)
        }
}


// throws Exception
func (this *GDWaypointBehavior2) ProcessPossibleTarget(layerInterface PathFindingLayerInterface, anotherTargetDistance int) {
layerInterface = JavaDesktopDynamic(layerInterface)

        var isShorterThanCurrentTargetDistance bool = this.GetCurrentTargetDistance() > anotherTargetDistance; _ = isShorterThanCurrentTargetDistance
        var isCurrentTargetDestroyed bool = this.CurrentTargetLayerInterfaceP != CollidableDestroyableDamageableLayer_GetNullInstance() && this.CurrentTargetLayerInterfaceP.IsDestroyed(); _ = isCurrentTargetDestroyed
        this.AssociatedAdvancedRTSGameLayer.GetWaypoint2LogHelper().ProcessPossibleTarget(this.AssociatedAdvancedRTSGameLayer, this, layerInterface, anotherTargetDistance, isShorterThanCurrentTargetDistance, isCurrentTargetDestroyed)
        if this.IsWaypointListEmptyOrOnlyTargets() && this.IsInSensorRange(func() ICollidableDestroyableDamageableLayer { value := any(layerInterface); if value == nil { var zero ICollidableDestroyableDamageableLayer; return zero }; return value.(ICollidableDestroyableDamageableLayer) }(), anotherTargetDistance) && (isShorterThanCurrentTargetDistance || isCurrentTargetDestroyed) {
            this.AssociatedAdvancedRTSGameLayer.GetWaypoint2LogHelper().ProcessSetTarget(this.AssociatedAdvancedRTSGameLayer, this, layerInterface, anotherTargetDistance)
            this.SetTargetWithDistance(layerInterface, anotherTargetDistance)
        } else if this.IsCloseRange(func() ICollidableDestroyableDamageableLayer { value := any(layerInterface); if value == nil { var zero ICollidableDestroyableDamageableLayer; return zero }; return value.(ICollidableDestroyableDamageableLayer) }(), anotherTargetDistance) && (isShorterThanCurrentTargetDistance || isCurrentTargetDestroyed) {
            this.AssociatedAdvancedRTSGameLayer.GetWaypoint2LogHelper().ProcessPossibleTargetCloser(this.AssociatedAdvancedRTSGameLayer, this, layerInterface, anotherTargetDistance)
            this.SetTargetWithDistance(layerInterface, anotherTargetDistance)
        }
}


// throws Exception
func (this *GDWaypointBehavior2) TeleportIfNoProgress() {
        if this.IsTrackingWaypoint() {
            if this.ProgressTimeDelayHelper.IsTimeTNT() && this.NextUnvisitedPathGeographicMapCellPositionP != SimpleGeographicMapCellPositionFactory_NULL_GEOGRAPHIC_MAP_CELL_POSITION {
                this.AssociatedAdvancedRTSGameLayer.TeleportTo(this.NextUnvisitedPathGeographicMapCellPositionP)
            }
            if this.GetCompleteTimeDelayHelper().IsTimeTNT() {
                var geographicMapCellPosition IGeographicMapCellPosition = func() IGeographicMapCellPosition { value := any(this.CurrentGeographicMapCellHistoryP.GetTracked().Get(this.CurrentGeographicMapCellHistoryP.GetSize() - 1)); if value == nil { var zero IGeographicMapCellPosition; return zero }; return value.(IGeographicMapCellPosition) }(); _ = geographicMapCellPosition
                this.AssociatedAdvancedRTSGameLayer.TeleportTo(geographicMapCellPosition)
            }
        }
}


// throws Exception
func (this *GDWaypointBehavior2) UpdatePathOnTargetMove(reason string) {
        var currentTargetLayerInterface ICollidableDestroyableDamageableLayer = this.CurrentTargetLayerInterfaceP; _ = currentTargetLayerInterface
        if currentTargetLayerInterface != CollidableDestroyableDamageableLayer_GetNullInstance() {
            var geographicMapCellPosition IGeographicMapCellPosition = (func() PathFindingLayerInterface { value := any(currentTargetLayerInterface); if value == nil { var zero PathFindingLayerInterface; return zero }; return value.(PathFindingLayerInterface) }()).GetCurrentGeographicMapCellPosition(); _ = geographicMapCellPosition
            if geographicMapCellPosition == SimpleGeographicMapCellPositionFactory_NULL_GEOGRAPHIC_MAP_CELL_POSITION {
                return
            }
            if this.CurrentTargetGeographicMapCellPosition != geographicMapCellPosition {
                this.AssociatedAdvancedRTSGameLayer.GetWaypoint2LogHelper().TargetMovedSoRetarget(this.AssociatedAdvancedRTSGameLayer)
                this.SetWaypointPathsList((*GDWaypointBehavior_DEFAULT_Access()))
                this.SetTarget(func() PathFindingLayerInterface { value := any(currentTargetLayerInterface); if value == nil { var zero PathFindingLayerInterface; return zero }; return value.(PathFindingLayerInterface) }())
            } else {
            }
        } else {
            panic(errors.New(fmt.Sprint()))
        }
}


// throws Exception
func (this *GDWaypointBehavior2) SetTarget(layerInterface PathFindingLayerInterface) {
layerInterface = JavaDesktopDynamic(layerInterface)

        var anotherTargetDistance int = this.LayerDistanceUtil.GetDistance(func() IAllBinaryLayer { value := any(this.AssociatedAdvancedRTSGameLayer); if value == nil { var zero IAllBinaryLayer; return zero }; return value.(IAllBinaryLayer) }(), func() IAllBinaryLayer { value := any(layerInterface); if value == nil { var zero IAllBinaryLayer; return zero }; return value.(IAllBinaryLayer) }()); _ = anotherTargetDistance
        this.SetTargetWithDistance(layerInterface, anotherTargetDistance)
}


// throws Exception
func (this *GDWaypointBehavior2) SetTargetWithDistance(layerInterface PathFindingLayerInterface, anotherTargetDistance int) {
layerInterface = JavaDesktopDynamic(layerInterface)

        this.AssociatedAdvancedRTSGameLayer.GetWaypoint2LogHelper().SetTarget(this.AssociatedAdvancedRTSGameLayer, this, layerInterface, anotherTargetDistance)
        this.AssociatedAdvancedRTSGameLayer.GetCaptionAnimationHelper().Update(this.UnitWaypointStrings.TARGET, BasicColorFactory_GetInstance().GREEN)
        this.AssociatedAdvancedRTSGameLayer.SetLoad(0)
        this.SetCurrentTargetDistance(anotherTargetDistance)
        this.SetCurrentTargetLayerInterface(func() ICollidableDestroyableDamageableLayer { value := any(layerInterface); if value == nil { var zero ICollidableDestroyableDamageableLayer; return zero }; return value.(ICollidableDestroyableDamageableLayer) }())
        this.SetTrackingWaypoint(false)
        this.TargetListP.Clear()
        if !this.IsCloseRange(func() ICollidableDestroyableDamageableLayer { value := any(layerInterface); if value == nil { var zero ICollidableDestroyableDamageableLayer; return zero }; return value.(ICollidableDestroyableDamageableLayer) }(), anotherTargetDistance) && this.CanInsertWaypoint(0, this.CurrentTargetLayerInterfaceP) {
            var geographicMapCellPosition IGeographicMapCellPosition = this.AssociatedAdvancedRTSGameLayer.GetCurrentGeographicMapCellPosition(); _ = geographicMapCellPosition
            if geographicMapCellPosition == SimpleGeographicMapCellPositionFactory_NULL_GEOGRAPHIC_MAP_CELL_POSITION {
                return
            }
            var pathFindingLayerInterface PathFindingLayerInterface = (func() PathFindingLayerInterface { value := any(this.CurrentTargetLayerInterfaceP); if value == nil { var zero PathFindingLayerInterface; return zero }; return value.(PathFindingLayerInterface) }()); _ = pathFindingLayerInterface
            var waypoint IWaypointBase = pathFindingLayerInterface.GetWaypointBehavior().GetWaypoint(); _ = waypoint
            var list IBasicArrayList = waypoint.GetPathsListFromCacheOnly(geographicMapCellPosition); _ = list
            this.SetWaypointPathsList(list)
            if this.WaypointPathsListP == BasicArrayListUtil_GetInstance().GetImmutableInstance() {
                this.TargetWithoutCachedPathLayerInterface = this.CurrentTargetLayerInterfaceP
            } else if this.WaypointPathsListP.Size() != 0 {
                this.SetTargetPath()
            }
        }
}


// throws Exception
func (this *GDWaypointBehavior2) SetTargetPath() {
        if this.CurrentTargetLayerInterfaceP != CollidableDestroyableDamageableLayer_GetNullInstance() {
            if this.CurrentTargetLayerInterfaceP.IsDestroyed() {
                this.AssociatedAdvancedRTSGameLayer.GetWaypoint2LogHelper().SetTargetPath(this.AssociatedAdvancedRTSGameLayer)
                this.AssociatedAdvancedRTSGameLayer.GetCaptionAnimationHelper().Update(this.UnitWaypointStrings.KILL, BasicColorFactory_GetInstance().ORANGE)
                this.ClearTarget()
                return
            }
            if any(this.CurrentTargetLayerInterfaceP) == any(this.WaypointPathRunnable.GetTargetLayer()) {
                this.AssociatedAdvancedRTSGameLayer.GetWaypoint2LogHelper().SetTargetPathIgnoreNewPath(this.AssociatedAdvancedRTSGameLayer, this)
                this.InsertWaypoint(0, this.CurrentTargetLayerInterfaceP)
                this.SetRandomGeographicMapCellHistory(this.WaypointPathsListP)
            }
        }
}


// throws Exception
func (this *GDWaypointBehavior2) SetGeographicMapCellHistoryPath(geographicMapCellPositionBasicArrayList IBasicArrayList) {
geographicMapCellPositionBasicArrayList = JavaDesktopDynamic(geographicMapCellPositionBasicArrayList)

        this.SetCurrentPathGeographicMapCellPosition(SimpleGeographicMapCellPositionFactory_NULL_GEOGRAPHIC_MAP_CELL_POSITION)
        this.SetNextUnvisitedPathGeographicMapCellPosition(SimpleGeographicMapCellPositionFactory_NULL_GEOGRAPHIC_MAP_CELL_POSITION)
        this.GDWaypointBehavior.SetGeographicMapCellHistoryPath(geographicMapCellPositionBasicArrayList)
}


// throws Exception
func (this *GDWaypointBehavior2) ProcessWaypoint() {
        var size int = this.TargetListP.Size(); _ = size
        if size > 0 {
            var targetLayer PathFindingLayerInterface = func() PathFindingLayerInterface { value := any(this.TargetListP.Get(0)); if value == nil { var zero PathFindingLayerInterface; return zero }; return value.(PathFindingLayerInterface) }(); _ = targetLayer
            this.AssociatedAdvancedRTSGameLayer.GetWaypoint2LogHelper().ProcessWaypoint(this.AssociatedAdvancedRTSGameLayer, this, targetLayer, size)
            if targetLayer.IsDestroyed() {
                this.AssociatedAdvancedRTSGameLayer.GetCaptionAnimationHelper().Update(this.UnitWaypointStrings.WAYPOINT_DESTROYED_SHORT, BasicColorFactory_GetInstance().YELLOW)
                this.RemoveWaypoint(targetLayer, this.UnitWaypointStrings.WAYPOINT_DESTROYED)
            } else {
                var geographicMapCellPosition IGeographicMapCellPosition = this.AssociatedAdvancedRTSGameLayer.GetCurrentGeographicMapCellPosition(); _ = geographicMapCellPosition
                if geographicMapCellPosition == SimpleGeographicMapCellPositionFactory_NULL_GEOGRAPHIC_MAP_CELL_POSITION {
                    return
                }
                if this.IsTrackingWaypoint() {
                    this.AssociatedAdvancedRTSGameLayer.GetWaypoint2LogHelper().ProcessWaypointTracked(this.AssociatedAdvancedRTSGameLayer, this)
                    if this.VisitIfAtMidPoint(geographicMapCellPosition) {
                        this.AssociatedAdvancedRTSGameLayer.GetWaypoint2LogHelper().ProcessWaypointTrackedVisit(this.AssociatedAdvancedRTSGameLayer, geographicMapCellPosition)
                    }
                    if this.CurrentGeographicMapCellHistoryP.IsAllVisited2() && this.CurrentTargetLayerInterfaceP != CollidableDestroyableDamageableLayer_GetNullInstance() {
                        var oldWaypointLayer PathFindingLayerInterface = func() PathFindingLayerInterface { value := any(this.CurrentTargetLayerInterfaceP); if value == nil { var zero PathFindingLayerInterface; return zero }; return value.(PathFindingLayerInterface) }(); _ = oldWaypointLayer
                        oldWaypointLayer.GetWaypointBehavior().GetWaypoint().Visit(this.AssociatedAdvancedRTSGameLayer)
                        this.AssociatedAdvancedRTSGameLayer.GetCaptionAnimationHelper().Update(this.UnitWaypointStrings.ALL_VISITED_SHORT, BasicColorFactory_GetInstance().GREEN)
                        this.UpdatePathOnTargetMove(this.UnitWaypointStrings._ALL_VISITED_SHORT)
                    }
                } else if this.CurrentTargetLayerInterfaceP == CollidableDestroyableDamageableLayer_GetNullInstance() || this.WaypointOverridesAttacking {
                    var list IBasicArrayList = targetLayer.GetWaypointBehavior().GetWaypoint().GetPathsListFromCacheOnly(geographicMapCellPosition); _ = list
                    this.SetWaypointPathsList(list)
                    if this.WaypointPathsListP == BasicArrayListUtil_GetInstance().GetImmutableInstance() {
                        this.WaitingOnWaypointPath = true
                        this.AssociatedAdvancedRTSGameLayer.GetCaptionAnimationHelper().Update(this.UnitWaypointStrings.THINKING, BasicColorFactory_GetInstance().GREEN)
                        this.RunWaypointPathTask(targetLayer)
                        return
                    }
                    this.SetWaypointPath(targetLayer)
                }
            }
        }
}


// throws Exception
func (this *GDWaypointBehavior2) Wander() {
        if this.CurrentGeographicMapCellHistoryP.IsAllVisited2() {
            this.AssociatedAdvancedRTSGameLayer.GetWaypoint2LogHelper().Wander(this.AssociatedAdvancedRTSGameLayer)
            this.AssociatedAdvancedRTSGameLayer.GetCaptionAnimationHelper().Update(this.UnitWaypointStrings.WANDERING, BasicColorFactory_GetInstance().RED)
            this.WanderPathsList.Clear()
            this.WanderPathsList.Add(this.AssociatedAdvancedRTSGameLayer.GetSurroundingGeographicMapCellPositionList())
            this.SetRandomGeographicMapCellHistory(this.WanderPathsList)
        }
        this.VisitIfAtMidPoint(this.GetCurrentPathGeographicMapCellPosition())
        this.UpdateCurrentPathGeographicMapCellPosition()
        this.AssociatedAdvancedRTSGameLayer.TrackTo(this.UnitWaypointStrings.NEXT_PATH_NODE)
}


func (this *GDWaypointBehavior2) VisitIfAtMidPoint(geographicMapCellPosition IGeographicMapCellPosition) bool {
geographicMapCellPosition = JavaDesktopDynamic(geographicMapCellPosition)

        var unitLayer ICollidableDestroyableDamageableLayer = func() ICollidableDestroyableDamageableLayer { value := any(this.AssociatedAdvancedRTSGameLayer); if value == nil { var zero ICollidableDestroyableDamageableLayer; return zero }; return value.(ICollidableDestroyableDamageableLayer) }(); _ = unitLayer
        if geographicMapCellPosition != SimpleGeographicMapCellPositionFactory_NULL_GEOGRAPHIC_MAP_CELL_POSITION && this.NextUnvisitedPathGeographicMapCellPositionP == geographicMapCellPosition {
            var point IGPoint = geographicMapCellPosition.GetMidPoint(); _ = point
            var afterNextPoint IGPoint = this.AfterNextUnvisitedPathGeographicMapCellPosition.GetMidPoint(); _ = afterNextPoint
            var beyondMidPoint bool = true; _ = beyondMidPoint
            if geographicMapCellPosition.GetColumn() == this.AfterNextUnvisitedPathGeographicMapCellPosition.GetColumn() {
            } else if point.GetX() < afterNextPoint.GetX() {
                if unitLayer.GetXP() + unitLayer.GetHalfWidth() < point.GetX() {
                    beyondMidPoint = false
                }
            } else {
                if unitLayer.GetXP() + unitLayer.GetHalfWidth() > point.GetX() {
                    beyondMidPoint = false
                }
            }
            if geographicMapCellPosition.GetRow() == this.AfterNextUnvisitedPathGeographicMapCellPosition.GetRow() {
            } else if point.GetY() < afterNextPoint.GetY() {
                if unitLayer.GetYP() + unitLayer.GetHalfHeight() < point.GetY() {
                    beyondMidPoint = false
                }
            } else {
                if unitLayer.GetYP() + unitLayer.GetHalfHeight() > point.GetY() {
                    beyondMidPoint = false
                }
            }
            if beyondMidPoint {
                return this.CurrentGeographicMapCellHistoryP.Visit(geographicMapCellPosition)
            }
        }
        return false
}


// throws Exception
func (this *GDWaypointBehavior2) ProcessTargetList() {
        for index := int(this.GetPossibleTargetList().Size() - 1); index >= 0; index-- {
            var layerInterface PathFindingLayerInterface = func() PathFindingLayerInterface { value := any(this.GetPossibleTargetList().Get(index)); if value == nil { var zero PathFindingLayerInterface; return zero }; return value.(PathFindingLayerInterface) }(); _ = layerInterface
            if layerInterface.IsDestroyed() {
                this.GetPossibleTargetList().Remove(layerInterface)
            } else {
                this.OnEnemyMovement(layerInterface)
            }
        }
        if this.TargetWithoutCachedPathLayerInterface != CollidableDestroyableDamageableLayer_GetNullInstance() {
            this.WaitingOnTargetPath = true
            this.AssociatedAdvancedRTSGameLayer.GetCaptionAnimationHelper().Update(this.UnitWaypointStrings.THINKING_ABOUT_TARGET, BasicColorFactory_GetInstance().GREEN)
            this.RunWaypointPathTask(func() PathFindingLayerInterface { value := any(this.CurrentTargetLayerInterfaceP); if value == nil { var zero PathFindingLayerInterface; return zero }; return value.(PathFindingLayerInterface) }())
            this.TargetWithoutCachedPathLayerInterface = CollidableDestroyableDamageableLayer_GetNullInstance()
        }
        this.GetPossibleTargetList().Clear()
}


// throws Exception
func (this *GDWaypointBehavior2) ProcessTargeting() {
        if this.CurrentTargetLayerInterfaceP != CollidableDestroyableDamageableLayer_GetNullInstance() && (this.IsInSensorRange(this.CurrentTargetLayerInterfaceP, this.GetCurrentTargetDistance()) || this.IsTrackingWaypoint() || this.TargetWithoutSensors) {
            if this.CurrentTargetLayerInterfaceP.IsDestroyed() {
                this.AssociatedAdvancedRTSGameLayer.GetWaypoint2LogHelper().TargetDestroyed(this.AssociatedAdvancedRTSGameLayer)
                this.AssociatedAdvancedRTSGameLayer.GetCaptionAnimationHelper().Update(this.UnitWaypointStrings.KILL, BasicColorFactory_GetInstance().ORANGE)
                this.ClearTarget()
                return
            }
            var dx int = 0; _ = dx
            var dy int = 0; _ = dy
            var associatedAdvancedRTSGameLayer2 ICollidableDestroyableDamageableLayer = func() ICollidableDestroyableDamageableLayer { value := any(this.AssociatedAdvancedRTSGameLayer); if value == nil { var zero ICollidableDestroyableDamageableLayer; return zero }; return value.(ICollidableDestroyableDamageableLayer) }(); _ = associatedAdvancedRTSGameLayer2
            if this.IsTrackingWaypoint() {
                this.UpdateCurrentPathGeographicMapCellPosition()
                var point IGPoint = this.NextUnvisitedPathGeographicMapCellPositionP.GetMidPoint(); _ = point
                var geographicMapCompositeInterface GeographicMapCompositeInterface = func() GeographicMapCompositeInterface { value := any(associatedAdvancedRTSGameLayer2.CollidableDestroyableDamageableLayer_().AllBinaryGameLayerManagerP); if value == nil { var zero GeographicMapCompositeInterface; return zero }; return value.(GeographicMapCompositeInterface) }(); _ = geographicMapCompositeInterface
                var geographicMapInterface IBasicGeographicMap = geographicMapCompositeInterface.GetGeographicMapInterface()[0]; _ = geographicMapInterface
                var tiledLayer IAllBinaryTiledLayer = geographicMapInterface.GetAllBinaryTiledLayer(); _ = tiledLayer
                dx = associatedAdvancedRTSGameLayer2.GetXP() + associatedAdvancedRTSGameLayer2.GetHalfWidth() - point.GetX() + tiledLayer.GetXP()
                dy = associatedAdvancedRTSGameLayer2.GetYP() + associatedAdvancedRTSGameLayer2.GetHalfHeight() - point.GetY() + tiledLayer.GetYP()
                this.AssociatedAdvancedRTSGameLayer.GetWaypoint2LogHelper().ProcessTargeting(this.AssociatedAdvancedRTSGameLayer, dx, dy)
            } else {
                this.AssociatedAdvancedRTSGameLayer.GetWaypoint2LogHelper().ProcessTargetingNonWayPoint(this.AssociatedAdvancedRTSGameLayer, dx, dy)
                dx = (associatedAdvancedRTSGameLayer2.GetXP() + associatedAdvancedRTSGameLayer2.GetHalfWidth()) - (this.CurrentTargetLayerInterfaceP.GetXP() + this.CurrentTargetLayerInterfaceP.GetHalfWidth())
                dy = (associatedAdvancedRTSGameLayer2.GetYP() + associatedAdvancedRTSGameLayer2.GetHalfHeight()) - (this.CurrentTargetLayerInterfaceP.GetYP() + this.CurrentTargetLayerInterfaceP.GetHalfHeight())
            }
            this.AssociatedAdvancedRTSGameLayer.TrackToDXY(dx, dy)
        } else {
            if this.AssociatedAdvancedRTSGameLayer.IsShowMoreCaptionStates() {
                this.AssociatedAdvancedRTSGameLayer.GetCaptionAnimationHelper().Update(this.UnitWaypointStrings.STOP, BasicColorFactory_GetInstance().YELLOW)
            }
            this.AssociatedAdvancedRTSGameLayer.AllStop()
        }
}


// throws Exception
func (this *GDWaypointBehavior2) UpdateCurrentPathGeographicMapCellPosition() {
        this.SetLastPathGeographicMapCellPosition(this.GetCurrentPathGeographicMapCellPosition())
        this.SetCurrentPathGeographicMapCellPosition(this.AssociatedAdvancedRTSGameLayer.GetCurrentGeographicMapCellPosition())
        this.SetNextUnvisitedPathGeographicMapCellPosition(this.CurrentGeographicMapCellHistoryP.GetFirstUnvisited())
        this.AfterNextUnvisitedPathGeographicMapCellPosition = this.CurrentGeographicMapCellHistoryP.GetAfterIfNotLast(this.NextUnvisitedPathGeographicMapCellPositionP)
        if this.GetCurrentPathGeographicMapCellPosition() != this.NextUnvisitedPathGeographicMapCellPositionP {
            this.ProgressTimeDelayHelper.SetStartTimeTNT()
        }
}


// throws Exception
func (this *GDWaypointBehavior2) SetWaypointPath(waypointLayer PathFindingLayerInterface) {
waypointLayer = JavaDesktopDynamic(waypointLayer)

        if this.WaypointPathsListP.Size() != 0 {
            this.SetCurrentTargetLayerInterface(func() ICollidableDestroyableDamageableLayer { value := any(waypointLayer); if value == nil { var zero ICollidableDestroyableDamageableLayer; return zero }; return value.(ICollidableDestroyableDamageableLayer) }())
            this.SetCurrentTargetDistance(Integer_MAX_VALUE)
            this.SetRandomGeographicMapCellHistory(this.WaypointPathsListP)
        } else {
            waypointLayer.GetWaypointBehavior().GetWaypoint().Visit(this.AssociatedAdvancedRTSGameLayer)
            this.AssociatedAdvancedRTSGameLayer.GetCaptionAnimationHelper().Update(this.UnitWaypointStrings.ALREADY_THERE_SHORT, BasicColorFactory_GetInstance().YELLOW)
            this.UpdatePathOnTargetMove(this.UnitWaypointStrings._ALREADY_THERE_SHORT)
        }
}


// throws Exception
func (this *GDWaypointBehavior2) RunWaypointPathTask(waypointLayer PathFindingLayerInterface) {
waypointLayer = JavaDesktopDynamic(waypointLayer)

        this.SetWaypointPathsList((*GDWaypointBehavior2_RunningWaypointPathList_Access()))
        if this.WaypointPathRunnable.IsRunning() {
            panic(errors.New(JavaDesktopString("Should never be running here")))
        }
        this.WaypointPathRunnable.SetRunning(true)
        this.WaypointPathRunnable.SetUnitLayer(this.AssociatedAdvancedRTSGameLayer)
        this.WaypointPathRunnable.SetTargetLayer(waypointLayer)
        this.PathFindingThreadPool.RunTaskWithPriority(this.WaypointPathRunnable)
}


// throws Exception
func (this *GDWaypointBehavior2) RemoveWaypoint(waypointLayer PathFindingLayerInterface, reason string) {
waypointLayer = JavaDesktopDynamic(waypointLayer)

        this.AssociatedAdvancedRTSGameLayer.GetWaypoint2LogHelper().RemoveWaypoint(this.AssociatedAdvancedRTSGameLayer, this, waypointLayer, reason)
        this.TargetListP.Remove(waypointLayer)
        this.AssociatedAdvancedRTSGameLayer.GetWaypoint2LogHelper().RemoveWaypointList(this.AssociatedAdvancedRTSGameLayer, this, this.TargetListP)
        if any(this.CurrentTargetLayerInterfaceP) == any(waypointLayer) {
            this.AssociatedAdvancedRTSGameLayer.GetWaypoint2LogHelper().RemoveWaypointClear(this.AssociatedAdvancedRTSGameLayer)
            this.ClearTarget()
        }
}


// throws Exception
func (this *GDWaypointBehavior2) ClearTarget() {
        this.AssociatedAdvancedRTSGameLayer.GetWaypoint2LogHelper().ClearTarget(this.AssociatedAdvancedRTSGameLayer)
        this.SetCurrentTargetLayerInterface(CollidableDestroyableDamageableLayer_GetNullInstance())
        this.SetTrackingWaypoint(false)
        this.SetCurrentTargetDistance(Integer_MAX_VALUE)
        TrackingEventHandler_GetInstance().FireEvent(this.AssociatedAdvancedRTSGameLayer.GetTrackingEvent())
}


func (this *GDWaypointBehavior2) IsWaypointListEmptyOrOnlyTargets() bool {
        var list IBasicArrayList = this.TargetListP; _ = list
        if list.Size() == 0 {
            return true
        }
        for index := int(list.Size() - 1); index >= 0; index-- {
            var layerInterface PathFindingLayerInterface = func() PathFindingLayerInterface { value := any(list.Get(index)); if value == nil { var zero PathFindingLayerInterface; return zero }; return value.(PathFindingLayerInterface) }(); _ = layerInterface
            if layerInterface.IsWaypointListEmptyOrOnlyTargets() {
                return false
            }
        }
        return true
}


func (this *GDWaypointBehavior2) IsCloseRange(layerInterface ICollidableDestroyableDamageableLayer, targetDistance int) bool {
layerInterface = JavaDesktopDynamic(layerInterface)

        return targetDistance < this.CloseRange + layerInterface.GetHalfHeight()
}


func (this *GDWaypointBehavior2) IsInSensorRange(layerInterface ICollidableDestroyableDamageableLayer, targetDistance int) bool {
layerInterface = JavaDesktopDynamic(layerInterface)

        return targetDistance < this.SensorRange + layerInterface.GetHalfHeight()
}


func (this *GDWaypointBehavior2) GetCurrentTargetingStateString() string {
        var stringBuffer *StringMaker = NewStringMaker(); _ = stringBuffer
        if this.CurrentTargetLayerInterfaceP != CollidableDestroyableDamageableLayer_GetNullInstance() {
            stringBuffer.Append(GDWaypointBehavior2_TARGET_LAYER)
            stringBuffer.Append(CommonSeps_GetInstance().SPACE)
            stringBuffer.Append(this.CurrentTargetLayerInterfaceP.GetName())
            stringBuffer.Append(" with")
            stringBuffer.Append(CommonSeps_GetInstance().SPACE)
            stringBuffer.Append(GDWaypointBehavior2_TARGET_DISTANCE)
            stringBuffer.Append(CommonSeps_GetInstance().SPACE)
            stringBuffer.Appendint(this.GetCurrentTargetDistance())
        }
        return JavaDesktopString(stringBuffer)
}


// throws Exception
func (this *GDWaypointBehavior2) AddWaypointFromUser(advancedRTSGameLayer PathFindingLayerInterface) {
advancedRTSGameLayer = JavaDesktopDynamic(advancedRTSGameLayer)

        if advancedRTSGameLayer.IsDestroyed() {
            panic(errors.New(JavaDesktopString("Trying to add a dead: " + JavaDesktopString(advancedRTSGameLayer))))
        }
        this.AssociatedAdvancedRTSGameLayer.GetWaypoint2LogHelper().AddWaypointFromUser(this.AssociatedAdvancedRTSGameLayer, advancedRTSGameLayer)
        this.TargetListP.Clear()
        this.TargetListP.Add(advancedRTSGameLayer)
        this.ClearTarget()
}


// throws Exception
func (this *GDWaypointBehavior2) AddBuildingChase(allbinaryLayer IAllBinaryLayer, cellPosition IGeographicMapCellPosition) {
allbinaryLayer = JavaDesktopDynamic(allbinaryLayer)

cellPosition = JavaDesktopDynamic(cellPosition)

        if !this.BuildingSteeringVisitor.GetList().Contains(allbinaryLayer) {
            this.BuildingSteeringVisitor.GetList().Add(allbinaryLayer)
            this.BuildingSteeringVisitor.GetPositionList().Add(cellPosition)
        }
        if !this.GetSteeringVisitorList().Contains(this.BuildingSteeringVisitor) {
            this.GetSteeringVisitorList().Add(this.BuildingSteeringVisitor)
        }
}


// throws Exception
func (this *GDWaypointBehavior2) BuildingChase(allbinaryLayer IAllBinaryLayer, cellPosition IGeographicMapCellPosition) bool {
allbinaryLayer = JavaDesktopDynamic(allbinaryLayer)

cellPosition = JavaDesktopDynamic(cellPosition)

        return this.AssociatedAdvancedRTSGameLayer.BuildingChase(allbinaryLayer, cellPosition)
}


func (this *GDWaypointBehavior2) GetNextUnvisitedPathGeographicMapCellPosition() IGeographicMapCellPosition {
        return this.NextUnvisitedPathGeographicMapCellPositionP
}


func (this *GDWaypointBehavior2) SetNextUnvisitedPathGeographicMapCellPosition(nextUnvisitedPathGeographicMapCellPosition IGeographicMapCellPosition) {
nextUnvisitedPathGeographicMapCellPosition = JavaDesktopDynamic(nextUnvisitedPathGeographicMapCellPosition)

        this.AssociatedAdvancedRTSGameLayer.GetWaypointLogHelper().SetNextUnvisitedPathGeographicMapCellPosition(this.AssociatedAdvancedRTSGameLayer, this.NextUnvisitedPathGeographicMapCellPositionP, nextUnvisitedPathGeographicMapCellPosition)
        this.NextUnvisitedPathGeographicMapCellPositionP = nextUnvisitedPathGeographicMapCellPosition
}

type BuildingSteeringVisitor struct {
    Outer *GDWaypointBehavior2
    SteeringVisitor
    PositionList IBasicArrayList
}


func (this *BuildingSteeringVisitor) initFields() {
        this.PositionList = NewBasicArrayListD()
}

func NewBuildingSteeringVisitor(outer *GDWaypointBehavior2) *BuildingSteeringVisitor {
javaObject := new(BuildingSteeringVisitor)
 return JavaInit_NewBuildingSteeringVisitor(javaObject, javaObject, outer) }
func JavaInit_NewBuildingSteeringVisitor(this *BuildingSteeringVisitor, javaSelf any, outer *GDWaypointBehavior2) *BuildingSteeringVisitor {
    
    this.Outer = outer
    JavaInit_NewSteeringVisitor(&this.SteeringVisitor, javaSelf)
    this.initFields()
    return this
}
    

    func (this *BuildingSteeringVisitor) Visit(anyType any) any {
            if tryControl1, tryResult1 := func() (tryControl1 int, tryResult1 any) {
                defer func() {
                    if recovered := recover(); recovered != nil {
                        e := Java_ToError(recovered)
                        _ = e
                var commonStrings *CommonStrings = CommonStrings_GetInstance(); _ = commonStrings
                var logUtil *LogUtil = LogUtil_GetInstance(); _ = logUtil
                logUtil.Put(commonStrings.EXCEPTION, this, "visit", e)
                tryControl1, tryResult1 = 1, NullUtil_GetInstance().NULL_OBJECT; return
                    }
                }()
                if this.GetList().Size() > 0 {
                    var allbinaryLayer IAllBinaryLayer = func() IAllBinaryLayer { value := any(this.GetList().Get(0)); if value == nil { var zero IAllBinaryLayer; return zero }; return value.(IAllBinaryLayer) }(); _ = allbinaryLayer
                    var cellPosition IGeographicMapCellPosition = func() IGeographicMapCellPosition { value := any(this.GetPositionList().Get(0)); if value == nil { var zero IGeographicMapCellPosition; return zero }; return value.(IGeographicMapCellPosition) }(); _ = cellPosition
                    var clear_ bool = this.Outer.BuildingChase(allbinaryLayer, cellPosition); _ = clear_
                    if clear_ {
                        this.GetList().Clear()
                        this.PositionList.Clear()
                        tryControl1, tryResult1 = 1, NullUtil_GetInstance().NULL_OBJECT; return
                    }
                    tryControl1, tryResult1 = 1, false; return
                }
                tryControl1, tryResult1 = 1, NullUtil_GetInstance().NULL_OBJECT; return
                return
            }(); tryControl1 == 1 {
                return tryResult1
            }
            panic("unreachable")
        panic("unreachable")
    }
    

    func (this *BuildingSteeringVisitor) GetPositionList() IBasicArrayList {
            return this.PositionList
    }


var GDWaypointBehavior2_classInit JavaClassInit
func GDWaypointBehavior2_EnsureInitialized() {
GDWaypointBehavior2_classInit.Ensure(func() {
GDWaypointBehavior2_RunningWaypointPathList = NewBasicArrayListD()
})
}
func GDWaypointBehavior2_RunningWaypointPathList_Access() *IBasicArrayList { GDWaypointBehavior2_EnsureInitialized(); return &GDWaypointBehavior2_RunningWaypointPathList }
