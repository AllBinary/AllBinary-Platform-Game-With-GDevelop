-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_GDPathMotion

def jfields (this : JV) : JM JV := do
    JR.setField this "provider" (<- JR.getStatic "GDPathMotion" "GRID")
    JR.setField this "obstacles" (<- JR.new "ArrayList" #[])
    JR.setField this "speedLimits" (<- JR.new "WeakHashMap" #[])
    JR.setField this "grids" (<- JR.new "WeakHashMap" #[])
    JR.setField this "routes" (<- JR.new "WeakHashMap" #[])
    JR.setField this "navigationCells" (JV.str "")
    JR.setField this "navigationObstacles" (JV.str "")
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "GDPathMotion" "GRID" (<- JR.newWith "GDPathMotion_jAnon1" JV.null #[] #[])
    JR.setStatic "GDPathMotion" "factory" (<- JR.newWith "GDPathMotion_jAnon2" JV.null #[] #[])
    JR.setStatic "GDPathMotion" "EMPTY" (<- JR.new "GDPathMotion" #[])
    pure JV.null


def m_registerNavigation_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_factory : JV := (JR.arg jargs 0)
    JR.setStatic "GDPathMotion" "factory" l_factory
    pure JV.null


def m_movingAround_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_layer : JV := (JR.arg jargs 0)
    let mut l_angle : JV := (JR.asD (JR.arg jargs 1))
    let mut l_tolerance : JV := (JR.asD (JR.arg jargs 2))
    let mut l_route : JV := (<- JR.call (<- JR.getField this "routes") "get_1" #[l_layer])
    return (<- JR.cand (<- JR.cand (<- JR.ne l_route JV.null) (do pure (<- JR.gt (<- JR.getField l_route "speed") (JV.int 0)))) (do pure (<- JR.le (<- JR.callStatic "Math" "abs_1" #[(<- JR.callStatic "Math" "IEEEremainder_2" #[(<- JR.sub (<- JR.getField l_route "heading") l_angle), (JV.int 360)])]) l_tolerance)))


def m_speed_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_layer : JV := (JR.arg jargs 0)
    let mut l_route : JV := (<- JR.call (<- JR.getField this "routes") "get_1" #[l_layer])
    return (JR.asD (<- JR.cond (<- JR.eq l_route JV.null) (do pure (JV.double 0.0)) (do pure (<- JR.getField l_route "speed"))))


def m_found_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_layer : JV := (JR.arg jargs 0)
    let mut l_route : JV := (<- JR.call (<- JR.getField this "routes") "get_1" #[l_layer])
    return (<- JR.cand (<- JR.cand (<- JR.cand (<- JR.ne l_route JV.null) (do pure (JR.not (<- JR.getField l_route "pending")))) (do pure (JR.not (<- JR.getField l_route "failedRefresh")))) (do pure (JR.not (<- JR.call (<- JR.getField l_route "points") "isEmpty_0" #[]))))


def m_paint_4 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_layer : JV := (JR.arg jargs 0)
    let mut l_graphics : JV := (JR.arg jargs 1)
    let mut l_x : JV := (JR.asI (JR.arg jargs 2))
    let mut l_y : JV := (JR.asI (JR.arg jargs 3))
    let mut l_route : JV := (<- JR.call (<- JR.getField this "routes") "get_1" #[l_layer])
    if JR.truth (<- JR.cor (<- JR.eq l_route JV.null) (do pure (<- JR.getField l_route "pending"))) then
        return JV.null
    let mut l_previous : JV := (JR.asI (<- JR.call l_graphics "getColor_0" #[]))
    let _ := (<- JR.call l_graphics "setColor_1" #[(JV.int (JR.wrapI 0x4a4a4a))])
    let mut l_startX : JV := (JR.asI (<- JR.add l_x (<- JR.div (<- JR.getField (<- JR.getField l_layer "gdObject") "width") (JV.int 2))))
    let mut l_startY : JV := (JR.asI (<- JR.add l_y (<- JR.div (<- JR.getField (<- JR.getField l_layer "gdObject") "height") (JV.int 2))))
    if true then
        let mut l_index : JV := (JR.asI (<- JR.getField l_route "next"))
        repeat
            if !(JR.truth (<- JR.lt l_index (<- JR.call (<- JR.getField l_route "points") "size_0" #[]))) then break
            let mut l_node : JV := (<- JR.call (<- JR.getField l_route "points") "get_1" #[l_index])
            let mut l_nextX : JV := (JR.asI (<- JR.add (<- JR.sub (<- JR.add l_x (<- JR.aget l_node (JV.int 0))) (<- JR.call (<- JR.getField l_layer "gdObject") "X_0" #[])) (<- JR.div (<- JR.getField (<- JR.getField l_layer "gdObject") "width") (JV.int 2))))
            let mut l_nextY : JV := (JR.asI (<- JR.add (<- JR.sub (<- JR.add l_y (<- JR.aget l_node (JV.int 1))) (<- JR.call (<- JR.getField l_layer "gdObject") "Y_0" #[])) (<- JR.div (<- JR.getField (<- JR.getField l_layer "gdObject") "height") (JV.int 2))))
            let _ := (<- JR.call l_graphics "drawLine_4" #[l_startX, l_startY, l_nextX, l_nextY])
            let _ := (<- JR.call l_graphics "drawLine_4" #[l_startX, (<- JR.add l_startY (JV.int 1)), l_nextX, (<- JR.add l_nextY (JV.int 1))])
            l_startX := (JR.asI l_nextX)
            l_startY := (JR.asI l_nextY)
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    let _ := (<- JR.call l_graphics "setColor_1" #[l_previous])
    pure JV.null


def m_limit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_layer : JV := (JR.arg jargs 0)
    return (JR.asD (<- (do let jmap := (<- JR.getField this "speedLimits"); let ja : Array JV := #[l_layer, (JV.double 0.0)]; if !(#["HashMap", "WeakHashMap", "Hashtable", "LinkedHashMap"].contains (<- JR.classNameOf jmap)) then JR.call jmap "getOrDefault_2" ja else do let jk := #[JR.arg ja 0]; let jv <- JR.call jmap "get_1" jk; if JR.truth (<- JR.eq jv JV.null) then (if JR.truth (<- JR.call jmap "containsKey_1" jk) then pure jv else pure (JR.arg ja 1)) else pure jv)))


def m_setSpeedLimit_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_layer : JV := (JR.arg jargs 0)
    let mut l_limit : JV := (JR.asD (JR.arg jargs 1))
    let _ := (<- JR.call (<- JR.getField this "speedLimits") "put_2" #[l_layer, (<- JR.callStatic "Math" "max_2" #[(JV.int 0), l_limit])])
    pure JV.null


def m_containsObstacle_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_obstacle : JV := (JR.arg jargs 0)
    return (<- JR.cand (JR.not (<- JR.call (<- JR.getField this "navigationCells") "isEmpty_0" #[])) (do pure (<- JR.call (<- JR.getField this "navigationObstacles") "contains_1" #[(<- JR.concat (<- JR.concat (JV.str "|") (<- JR.getField (<- JR.getField l_obstacle "gdObject") "name")) (JV.str "|"))])))


def m_traversable_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_x : JV := (JR.asI (JR.arg jargs 0))
    let mut l_y : JV := (JR.asI (JR.arg jargs 1))
    return (<- JR.gt (<- JR.call this "cost_4" #[l_x, l_y, (JV.int 0), (JV.int 0)]) (JV.double 0.0))


def m_setNavigation_8 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_cells : JV := (JR.arg jargs 0)
    let mut l_x : JV := (JR.asI (JR.arg jargs 1))
    let mut l_y : JV := (JR.asI (JR.arg jargs 2))
    let mut l_width : JV := (JR.asI (JR.arg jargs 3))
    let mut l_height : JV := (JR.asI (JR.arg jargs 4))
    let mut l_cellWidth : JV := (JR.asI (JR.arg jargs 5))
    let mut l_cellHeight : JV := (JR.asI (JR.arg jargs 6))
    let mut l_obstacles : JV := (JR.arg jargs 7)
    if JR.truth (<- JR.cand (<- JR.cand (<- JR.cand (<- JR.cand (<- JR.cand (<- JR.cand (<- JR.cand (<- JR.eq (<- JR.getField this "columns") l_width) (do pure (<- JR.eq (<- JR.getField this "rows") l_height))) (do pure (<- JR.eq (<- JR.getField this "originX") l_x))) (do pure (<- JR.eq (<- JR.getField this "originY") l_y))) (do pure (<- JR.eq (<- JR.getField this "cellWidth") l_cellWidth))) (do pure (<- JR.eq (<- JR.getField this "cellHeight") l_cellHeight))) (do pure (<- JR.call (<- JR.getField this "navigationCells") "equals_1" #[l_cells]))) (do pure (<- JR.call (<- JR.getField this "navigationObstacles") "equals_1" #[l_obstacles]))) then
        return JV.null
    if JR.truth (<- JR.cor (<- JR.cor (<- JR.ne (<- JR.call l_cells "length_0" #[]) (<- JR.mul l_width l_height)) (do pure (<- JR.lt l_cellWidth (JV.int 1)))) (do pure (<- JR.lt l_cellHeight (JV.int 1)))) then
        throw (<- JR.new "IllegalArgumentException" #[(JV.str "Invalid scene navigation dimensions")])
    JR.setField this "provider" (<- JR.call (<- JR.getStatic "GDPathMotion" "factory") "bake_3" #[l_cells, l_width, l_height])
    JR.setField this "navigationCells" l_cells
    JR.setField this "navigationObstacles" l_obstacles
    JR.setField this "originX" (JR.asI l_x)
    JR.setField this "originY" (JR.asI l_y)
    JR.setField this "columns" (JR.asI l_width)
    JR.setField this "rows" (JR.asI l_height)
    JR.setField this "cellWidth" (JR.asI l_cellWidth)
    JR.setField this "cellHeight" (JR.asI l_cellHeight)
    pure JV.null


def m_distanceSquared_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_layer : JV := (JR.arg jargs 0)
    let mut l_route : JV := (<- JR.call (<- JR.getField this "routes") "get_1" #[l_layer])
    if JR.truth (<- JR.eq l_route JV.null) then
        return (JR.asI (JV.int 0))
    let mut l_dx : JV := (JR.asD (<- JR.sub (<- JR.call (<- JR.getField l_layer "gdObject") "X_0" #[]) (<- JR.getField l_route "targetX")))
    let mut l_dy : JV := (JR.asD (<- JR.sub (<- JR.call (<- JR.getField l_layer "gdObject") "Y_0" #[]) (<- JR.getField l_route "targetY")))
    return (JR.asI (JR.toI ((<- JR.add (<- JR.mul l_dx l_dx) (<- JR.mul l_dy l_dy)))))


def m_moving_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_layer : JV := (JR.arg jargs 0)
    return (<- JR.cand (<- JR.call this "found_1" #[l_layer]) (do pure (<- JR.gt (<- JR.call this "speed_1" #[l_layer]) (JV.double 0.0))))


def m_reached_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_layer : JV := (JR.arg jargs 0)
    return (JR.not (<- JR.call (<- JR.getField this "routes") "containsKey_1" #[l_layer]))


def m_stepNavigation_12 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_layer : JV := (JR.arg jargs 0)
    let mut l_state : JV := (JR.arg jargs 1)
    let mut l_behavior : JV := (JR.arg jargs 2)
    let mut l_elapsed : JV := (JR.asJ (JR.arg jargs 3))
    let mut l_speed : JV := (JR.asD (JR.arg jargs 4))
    let mut l_acceleration : JV := (JR.asD (JR.arg jargs 5))
    let mut l_rotate : JV := (JR.arg jargs 6)
    let mut l_rotation : JV := (JR.asD (JR.arg jargs 7))
    let mut l_offset : JV := (JR.asD (JR.arg jargs 8))
    let mut l_prefix : JV := (JR.arg jargs 9)
    let mut l_directions : JV := (JR.asI (JR.arg jargs 10))
    let mut l_directionOffset : JV := (JR.asD (JR.arg jargs 11))
    if JR.truth (JR.not (<- JR.call l_state "enabled_2" #[l_layer, l_behavior])) then
        let _ := (<- JR.call (<- JR.getField this "routes") "remove_1" #[l_layer])
        return JV.null
    let mut l_width : JV := (JR.asI (<- JR.callStatic "Math" "max_2" #[(JV.int 1), (<- JR.getField this "cellWidth")]))
    let mut l_height : JV := (JR.asI (<- JR.callStatic "Math" "max_2" #[(JV.int 1), (<- JR.getField this "cellHeight")]))
    let _ := (<- JR.call this "step_13" #[l_layer, l_elapsed, l_width, l_height, (JV.bool true), l_speed, l_acceleration, l_rotate, l_rotation, l_offset, (JV.int 0), (<- JR.getField this "originX"), (<- JR.getField this "originY")])
    if JR.truth (<- JR.cor (<- JR.cor (JR.not (<- JR.call this "moving_1" #[l_layer])) (do pure (<- JR.le l_directions (JV.int 0)))) (do pure (<- JR.call l_prefix "isEmpty_0" #[]))) then
        return JV.null
    let mut l_route : JV := (<- JR.call (<- JR.getField this "routes") "get_1" #[l_layer])
    let mut l_angle : JV := (JR.asD (<- JR.sub (<- JR.getField l_route "heading") l_directionOffset))
    let mut l_direction : JV := (JR.asI (<- JR.callStatic "Math" "floorMod_2" #[(JR.toI (<- JR.callStatic "Math" "round_1" #[(<- JR.div (<- JR.mul l_angle (JR.toD l_directions)) (JV.double 360.0))])), l_directions]))
    let mut l_animation : JV := (<- JR.call (<- JR.getField l_layer "gdObject") "getAnimation_1" #[(<- JR.concat l_prefix l_direction)])
    if JR.truth (<- JR.call (<- JR.getField l_layer "gdObject") "setAnimation_1" #[l_animation]) then
        let _ := (<- JR.call l_layer "resetAnimation_0" #[])
        pure ()
    pure JV.null


def m_clear_0 (this : JV) (jargs : Array JV) : JM JV := do
    JR.setField this "provider" (<- JR.getStatic "GDPathMotion" "GRID")
    JR.setField this "navigationCells" (JV.str "")
    let _ := (<- JR.call (<- JR.getField this "obstacles") "clear_0" #[])
    let _ := (<- JR.call (<- JR.getField this "speedLimits") "clear_0" #[])
    let _ := (<- JR.call (<- JR.getField this "grids") "clear_0" #[])
    let _ := (<- JR.call (<- JR.getField this "routes") "clear_0" #[])
    pure JV.null


def m_beginFrame_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (<- JR.call (<- JR.getField this "obstacles") "clear_0" #[])
    pure JV.null


def m_obstacles_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_objects : JV := (JR.arg jargs 0)
    let mut l_blocked : JV := (JR.arg jargs 1)
    let mut l_cost : JV := (JR.asD (JR.arg jargs 2))
    let _ := (<- JR.call (<- JR.getField this "obstacles") "add_1" #[(<- JR.new "GDPathMotion_Obstacle" #[l_objects, (<- JR.cond l_blocked (do pure (JV.int (-1))) (do pure (<- JR.callStatic "Math" "max_2" #[(JV.int 1), l_cost])))])])
    pure JV.null


def m_destination_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_layer : JV := (JR.arg jargs 0)
    let mut l_x : JV := (JR.asI (JR.arg jargs 1))
    let mut l_y : JV := (JR.asI (JR.arg jargs 2))
    let mut l_previous : JV := (<- JR.call (<- JR.getField this "routes") "get_1" #[l_layer])
    if JR.truth (<- JR.cand (<- JR.cand (<- JR.ne l_previous JV.null) (do pure (<- JR.eq (<- JR.getField l_previous "targetX") l_x))) (do pure (<- JR.eq (<- JR.getField l_previous "targetY") l_y))) then
        JR.setField l_previous "failedRefresh" (JV.bool false)
        return JV.null
    let mut l_route : JV := (<- JR.new "GDPathMotion_Route" #[(<- JR.getField l_layer "gdObject"), l_x, l_y])
    if JR.truth (<- JR.cand (<- JR.cand (<- JR.ne l_previous JV.null) (do pure (<- JR.eq (<- JR.callStatic "Math" "round_1" #[(<- JR.getField l_previous "x")]) (<- JR.call (<- JR.getField l_layer "gdObject") "X_0" #[])))) (do pure (<- JR.eq (<- JR.callStatic "Math" "round_1" #[(<- JR.getField l_previous "y")]) (<- JR.call (<- JR.getField l_layer "gdObject") "Y_0" #[])))) then
        JR.setField l_route "x" (<- JR.getField l_previous "x")
        JR.setField l_route "y" (<- JR.getField l_previous "y")
        JR.setField l_route "speed" (<- JR.getField l_previous "speed")
        JR.setField l_route "angle" (<- JR.getField l_previous "angle")
        JR.setField l_route "heading" (<- JR.getField l_previous "heading")
        pure ()
    let _ := (<- JR.call (<- JR.getField this "routes") "put_2" #[l_layer, l_route])
    let mut l_grid : JV := (<- JR.call (<- JR.getField this "grids") "get_1" #[l_layer])
    if JR.truth (<- JR.ne l_grid JV.null) then
        let _ := (<- JR.call this "plan_8" #[l_route, l_layer, (<- JR.aget l_grid (JV.int 0)), (<- JR.aget l_grid (JV.int 1)), (<- JR.ne (<- JR.aget l_grid (JV.int 2)) (JV.int 0)), (<- JR.aget l_grid (JV.int 3)), (<- JR.aget l_grid (JV.int 4)), (<- JR.aget l_grid (JV.int 5))])
        if JR.truth (<- JR.cand (<- JR.cand (<- JR.cand (<- JR.cand (<- JR.call (<- JR.getField l_route "points") "isEmpty_0" #[]) (do pure (<- JR.ne l_previous JV.null))) (do pure (<- JR.lt (<- JR.getField l_previous "next") (<- JR.call (<- JR.getField l_previous "points") "size_0" #[])))) (do pure (<- JR.eq (<- JR.callStatic "Math" "round_1" #[(<- JR.getField l_previous "x")]) (<- JR.call (<- JR.getField l_layer "gdObject") "X_0" #[])))) (do pure (<- JR.eq (<- JR.callStatic "Math" "round_1" #[(<- JR.getField l_previous "y")]) (<- JR.call (<- JR.getField l_layer "gdObject") "Y_0" #[])))) then
            JR.setField l_previous "failedRefresh" (JV.bool true)
            let _ := (<- JR.call (<- JR.getField this "routes") "put_2" #[l_layer, l_previous])
            pure ()
        pure ()
    pure JV.null


def m_cellCost_6 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_costs : JV := (JR.arg jargs 0)
    let mut l_index : JV := (JR.asI (JR.arg jargs 1))
    let mut l_x : JV := (JR.asI (JR.arg jargs 2))
    let mut l_y : JV := (JR.asI (JR.arg jargs 3))
    let mut l_borderX : JV := (JR.asI (JR.arg jargs 4))
    let mut l_borderY : JV := (JR.asI (JR.arg jargs 5))
    if JR.truth (<- JR.eq (<- JR.aget l_costs l_index) (JV.double 0.0)) then
        JR.aset l_costs l_index (JR.asD (<- JR.call this "cost_4" #[l_x, l_y, l_borderX, l_borderY]))
        pure ()
    return (JR.asD (<- JR.aget l_costs l_index))


def m_cost_4 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_x : JV := (JR.asI (JR.arg jargs 0))
    let mut l_y : JV := (JR.asI (JR.arg jargs 1))
    let mut l_borderX : JV := (JR.asI (JR.arg jargs 2))
    let mut l_borderY : JV := (JR.asI (JR.arg jargs 3))
    if JR.truth (JR.not (<- JR.call (<- JR.getField this "navigationCells") "isEmpty_0" #[])) then
        let mut l_col : JV := (JR.asI (<- JR.callStatic "Math" "floorDiv_2" #[(<- JR.sub l_x (<- JR.getField this "originX")), (<- JR.getField this "cellWidth")]))
        let mut l_row : JV := (JR.asI (<- JR.callStatic "Math" "floorDiv_2" #[(<- JR.sub l_y (<- JR.getField this "originY")), (<- JR.getField this "cellHeight")]))
        if JR.truth (<- JR.cor (<- JR.cor (<- JR.cor (<- JR.lt l_col (JV.int 0)) (do pure (<- JR.lt l_row (JV.int 0)))) (do pure (<- JR.ge l_col (<- JR.getField this "columns")))) (do pure (<- JR.ge l_row (<- JR.getField this "rows")))) then
            return (JR.asD (JR.toD (JV.int (-1))))
        return (JR.asD (JR.toD (<- JR.cond (<- JR.eq (<- JR.call (<- JR.getField this "navigationCells") "charAt_1" #[(<- JR.add (<- JR.mul l_row (<- JR.getField this "columns")) l_col)]) (JV.char 49)) (do pure (JV.int (-1))) (do pure (JV.int 1)))))
    let mut l_rate : JV := (JR.asD (JV.double 1.0))
    for jeach0 in (<- JR.elements (<- JR.getField this "obstacles")) do
        let mut l_set : JV := jeach0
        if true then
            let mut l_i : JV := (JR.asI (JV.int 0))
            let mut jfor1 := true
            repeat
                if !jfor1 then
                    l_i := (JR.inc l_i)
                    pure ()
                jfor1 := false
                if !(JR.truth (<- JR.lt l_i (<- JR.call (<- JR.getField l_set "objects") "size_0" #[]))) then break
                let mut l_obstacle : JV := (<- JR.call (<- JR.getField l_set "objects") "get_1" #[l_i])
                if JR.truth (<- JR.call l_obstacle "isDestroyed_0" #[]) then
                    continue
                let mut l_obj : JV := (<- JR.getField l_obstacle "gdObject")
                if JR.truth (<- JR.cand (<- JR.cand (<- JR.cand (<- JR.ge l_x (<- JR.sub (<- JR.call l_obj "X_0" #[]) l_borderX)) (do pure (<- JR.lt l_x (<- JR.add (<- JR.add (<- JR.call l_obj "X_0" #[]) (<- JR.getField l_obj "width")) l_borderX)))) (do pure (<- JR.ge l_y (<- JR.sub (<- JR.call l_obj "Y_0" #[]) l_borderY)))) (do pure (<- JR.lt l_y (<- JR.add (<- JR.add (<- JR.call l_obj "Y_0" #[]) (<- JR.getField l_obj "height")) l_borderY)))) then
                    if JR.truth (<- JR.lt (<- JR.getField l_set "cost") (JV.int 0)) then
                        return (JR.asD (JR.toD (JV.int (-1))))
                    l_rate := (JR.asD (<- JR.callStatic "Math" "max_2" #[l_rate, (<- JR.getField l_set "cost")]))
                    pure ()
                pure ()
            pure ()
        pure ()
    return (JR.asD l_rate)


def m_plan_8 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_route : JV := (JR.arg jargs 0)
    let mut l_layer : JV := (JR.arg jargs 1)
    let mut l_width : JV := (JR.asI (JR.arg jargs 2))
    let mut l_height : JV := (JR.asI (JR.arg jargs 3))
    let mut l_diagonal : JV := (JR.arg jargs 4)
    let mut l_border : JV := (JR.asI (JR.arg jargs 5))
    let mut l_offsetX : JV := (JR.asI (JR.arg jargs 6))
    let mut l_offsetY : JV := (JR.asI (JR.arg jargs 7))
    JR.setField l_route "pending" (JV.bool false)
    let mut l_obj : JV := (<- JR.getField l_layer "gdObject")
    if JR.truth (<- JR.ne (<- JR.getField this "provider") (<- JR.getStatic "GDPathMotion" "GRID")) then
        let _ := (<- JR.call this "findRoute_5" #[(<- JR.call l_obj "X_0" #[]), (<- JR.call l_obj "Y_0" #[]), (<- JR.getField l_route "targetX"), (<- JR.getField l_route "targetY"), (<- JR.getField l_route "points")])
        return JV.null
    let mut l_halfWidth : JV := (JR.asI (<- JR.cond (<- JR.cor (<- JR.call l_layer "hasPathOrigin_0" #[]) (do pure (JR.not (<- JR.call (<- JR.getField this "navigationCells") "isEmpty_0" #[])))) (do pure (JV.int 0)) (do pure (<- JR.div (<- JR.getField l_obj "width") (JV.int 2)))))
    let mut l_halfHeight : JV := (JR.asI (<- JR.cond (<- JR.cor (<- JR.call l_layer "hasPathOrigin_0" #[]) (do pure (JR.not (<- JR.call (<- JR.getField this "navigationCells") "isEmpty_0" #[])))) (do pure (JV.int 0)) (do pure (<- JR.div (<- JR.getField l_obj "height") (JV.int 2)))))
    let mut l_borderX : JV := (JR.asI (<- JR.add l_halfWidth l_border))
    let mut l_borderY : JV := (JR.asI (<- JR.add l_halfHeight l_border))
    let mut l_sx : JV := (JR.asI (<- JR.callStatic "Math" "floorDiv_2" #[(<- JR.sub (<- JR.add (<- JR.call l_obj "X_0" #[]) l_halfWidth) l_offsetX), l_width]))
    let mut l_sy : JV := (JR.asI (<- JR.callStatic "Math" "floorDiv_2" #[(<- JR.sub (<- JR.add (<- JR.call l_obj "Y_0" #[]) l_halfHeight) l_offsetY), l_height]))
    let mut l_tx : JV := (JR.asI (<- JR.callStatic "Math" "floorDiv_2" #[(<- JR.sub (<- JR.add (<- JR.getField l_route "targetX") l_halfWidth) l_offsetX), l_width]))
    let mut l_ty : JV := (JR.asI (<- JR.callStatic "Math" "floorDiv_2" #[(<- JR.sub (<- JR.add (<- JR.getField l_route "targetY") l_halfHeight) l_offsetY), l_height]))
    if JR.truth (<- JR.cand ((<- JR.cor (<- JR.ne l_sx l_tx) (do pure (<- JR.ne l_sy l_ty)))) (do pure (<- JR.lt (<- JR.call this "cost_4" #[(<- JR.add (<- JR.add l_offsetX (<- JR.mul l_tx l_width)) (<- JR.div l_width (JV.int 2))), (<- JR.add (<- JR.add l_offsetY (<- JR.mul l_ty l_height)) (<- JR.div l_height (JV.int 2))), l_borderX, l_borderY]) (JV.double 0.0)))) then
        return JV.null
    let mut l_left : JV := (JR.asI (<- JR.sub (<- JR.callStatic "Math" "min_2" #[l_sx, l_tx]) (JV.int 32)))
    let mut l_top : JV := (JR.asI (<- JR.sub (<- JR.callStatic "Math" "min_2" #[l_sy, l_ty]) (JV.int 32)))
    let mut l_cols : JV := (JR.asI (<- JR.add (<- JR.callStatic "Math" "abs_1" #[(<- JR.sub l_tx l_sx)]) (JV.int 65)))
    let mut l_rows : JV := (JR.asI (<- JR.add (<- JR.callStatic "Math" "abs_1" #[(<- JR.sub l_ty l_sy)]) (JV.int 65)))
    if JR.truth (<- JR.cor (<- JR.cor (<- JR.lt l_cols (JV.int 1)) (do pure (<- JR.lt l_rows (JV.int 1)))) (do pure (<- JR.gt (<- JR.mul (JR.toJ l_cols) (JR.toJ l_rows)) (JV.long 1000000)))) then
        return JV.null
    let mut l_size : JV := (JR.asI (<- JR.mul l_cols l_rows))
    let mut l_start : JV := (JR.asI (<- JR.sub (<- JR.add (<- JR.mul ((<- JR.sub l_sy l_top)) l_cols) l_sx) l_left))
    let mut l_end : JV := (JR.asI (<- JR.sub (<- JR.add (<- JR.mul ((<- JR.sub l_ty l_top)) l_cols) l_tx) l_left))
    let mut l_distances : JV := (<- JR.newArray "D" 1 #[l_size])
    let mut l_costs : JV := (<- JR.newArray "D" 1 #[l_size])
    let mut l_parent : JV := (<- JR.newArray "I" 1 #[l_size])
    let mut l_visited : JV := (<- JR.newArray "Z" 1 #[l_size])
    let mut l_queue : JV := (<- JR.new "PriorityQueue" #[])
    let _ := (<- JR.call l_queue "add_1" #[(<- JR.new "GDPathMotion_Node" #[l_start, (JV.int 0)])])
    repeat
        if !(JR.truth (JR.not (<- JR.call l_queue "isEmpty_0" #[]))) then break
        let mut l_id : JV := (JR.asI (<- JR.getField (<- JR.call l_queue "remove_0" #[]) "id"))
        if JR.truth (<- JR.aget l_visited l_id) then
            continue
        JR.aset l_visited l_id (JV.bool true)
        if JR.truth (<- JR.eq l_id l_end) then
            break
        let mut l_x : JV := (JR.asI (<- JR.rem l_id l_cols))
        let mut l_y : JV := (JR.asI (<- JR.div l_id l_cols))
        if true then
            let mut l_dy : JV := (JR.asI (JV.int (-1)))
            repeat
                if !(JR.truth (<- JR.le l_dy (JV.int 1))) then break
                if true then
                    let mut l_dx : JV := (JR.asI (JV.int (-1)))
                    let mut jfor3 := true
                    repeat
                        if !jfor3 then
                            l_dx := (JR.inc l_dx)
                            pure ()
                        jfor3 := false
                        if !(JR.truth (<- JR.le l_dx (JV.int 1))) then break
                        if JR.truth (<- JR.cor (<- JR.cor (<- JR.cor (<- JR.cor ((<- JR.cand (JR.not l_diagonal) (do pure (<- JR.ne (<- JR.mul l_dx l_dy) (JV.int 0))))) (do pure (<- JR.lt (<- JR.add l_x l_dx) (JV.int 0)))) (do pure (<- JR.ge (<- JR.add l_x l_dx) l_cols))) (do pure (<- JR.lt (<- JR.add l_y l_dy) (JV.int 0)))) (do pure (<- JR.ge (<- JR.add l_y l_dy) l_rows))) then
                            continue
                        let mut l_next : JV := (JR.asI (<- JR.add (<- JR.add l_id l_dx) (<- JR.mul l_dy l_cols)))
                        if JR.truth (<- JR.aget l_visited l_next) then
                            continue
                        let mut l_px : JV := (JR.asI (<- JR.add (<- JR.add l_offsetX (<- JR.mul ((<- JR.add (<- JR.add l_x l_dx) l_left)) l_width)) (<- JR.div l_width (JV.int 2))))
                        let mut l_py : JV := (JR.asI (<- JR.add (<- JR.add l_offsetY (<- JR.mul ((<- JR.add (<- JR.add l_y l_dy) l_top)) l_height)) (<- JR.div l_height (JV.int 2))))
                        let mut l_cost : JV := (JR.asD (<- JR.call this "cellCost_6" #[l_costs, l_next, l_px, l_py, l_borderX, l_borderY]))
                        if JR.truth (<- JR.cor (<- JR.lt l_cost (JV.double 0.0)) (do pure ((<- JR.cand (<- JR.ne (<- JR.mul l_dx l_dy) (JV.int 0)) (do pure ((<- JR.cor (<- JR.lt (<- JR.call this "cellCost_6" #[l_costs, (<- JR.sub l_next l_dx), (<- JR.sub l_px (<- JR.mul l_dx l_width)), l_py, l_borderX, l_borderY]) (JV.double 0.0)) (do pure (<- JR.lt (<- JR.call this "cellCost_6" #[l_costs, (<- JR.sub l_next (<- JR.mul l_dy l_cols)), l_px, (<- JR.sub l_py (<- JR.mul l_dy l_height)), l_borderX, l_borderY]) (JV.double 0.0)))))))))) then
                            continue
                        let mut l_d : JV := (JR.asD (<- JR.add (<- JR.aget l_distances l_id) (<- JR.mul (<- JR.callStatic "Math" "hypot_2" #[(<- JR.mul l_dx l_width), (<- JR.mul l_dy l_height)]) l_cost)))
                        if JR.truth (<- JR.cand (<- JR.ne (<- JR.aget l_distances l_next) (JV.double 0.0)) (do pure (<- JR.le (<- JR.aget l_distances l_next) l_d))) then
                            continue
                        JR.aset l_distances l_next (JR.asD l_d)
                        JR.aset l_parent l_next (JR.asI l_id)
                        let _ := (<- JR.call l_queue "add_1" #[(<- JR.new "GDPathMotion_Node" #[l_next, (<- JR.add l_d (<- JR.callStatic "Math" "hypot_2" #[(<- JR.mul ((<- JR.sub (<- JR.sub (<- JR.sub l_tx l_x) l_dx) l_left)) l_width), (<- JR.mul ((<- JR.sub (<- JR.sub (<- JR.sub l_ty l_y) l_dy) l_top)) l_height)]))])])
                        pure ()
                    pure ()
                l_dy := (JR.inc l_dy)
                pure ()
            pure ()
        pure ()
    if JR.truth (JR.not (<- JR.aget l_visited l_end)) then
        return JV.null
    let _ := (<- JR.call (<- JR.getField l_route "points") "add_1" #[(<- JR.arrayOf "I" #[(<- JR.getField l_route "targetX"), (<- JR.getField l_route "targetY")])])
    if JR.truth (<- JR.ne l_end l_start) then
        if true then
            let mut l_v : JV := (JR.asI (<- JR.aget l_parent l_end))
            repeat
                if !(JR.truth (<- JR.ne l_v l_start)) then break
                let _ := (<- JR.call (<- JR.getField l_route "points") "add_1" #[(<- JR.arrayOf "I" #[(<- JR.sub (<- JR.add (<- JR.add l_offsetX (<- JR.mul ((<- JR.add (<- JR.rem l_v l_cols) l_left)) l_width)) (<- JR.div l_width (JV.int 2))) l_halfWidth), (<- JR.sub (<- JR.add (<- JR.add l_offsetY (<- JR.mul ((<- JR.add (<- JR.div l_v l_cols) l_top)) l_height)) (<- JR.div l_height (JV.int 2))) l_halfHeight)])])
                l_v := (JR.asI (<- JR.aget l_parent l_v))
                pure ()
            pure ()
        pure ()
    let _ := (<- JR.callStatic "Collections" "reverse_1" #[(<- JR.getField l_route "points")])
    pure JV.null


def m_findRoute_5 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_x : JV := (JR.asI (JR.arg jargs 0))
    let mut l_y : JV := (JR.asI (JR.arg jargs 1))
    let mut l_tx : JV := (JR.asI (JR.arg jargs 2))
    let mut l_ty : JV := (JR.asI (JR.arg jargs 3))
    let mut l_points : JV := (JR.arg jargs 4)
    if JR.truth (<- JR.cor (JR.not (<- JR.call this "traversable_2" #[l_x, l_y])) (do pure (JR.not (<- JR.call this "traversable_2" #[l_tx, l_ty])))) then
        return JV.null
    let mut l_path : JV := (<- JR.call (<- JR.getField this "provider") "findPath_4" #[(<- JR.add (<- JR.callStatic "Math" "floorDiv_2" #[(<- JR.sub l_x (<- JR.getField this "originX")), (<- JR.getField this "cellWidth")]) (JV.float 0.5)), (<- JR.add (<- JR.callStatic "Math" "floorDiv_2" #[(<- JR.sub l_y (<- JR.getField this "originY")), (<- JR.getField this "cellHeight")]) (JV.float 0.5)), (<- JR.add (<- JR.callStatic "Math" "floorDiv_2" #[(<- JR.sub l_tx (<- JR.getField this "originX")), (<- JR.getField this "cellWidth")]) (JV.float 0.5)), (<- JR.add (<- JR.callStatic "Math" "floorDiv_2" #[(<- JR.sub l_ty (<- JR.getField this "originY")), (<- JR.getField this "cellHeight")]) (JV.float 0.5))])
    if JR.truth (<- JR.eq (<- JR.alen l_path) (JV.int 0)) then
        return JV.null
    if true then
        let mut l_i : JV := (JR.asI (JV.int 3))
        repeat
            if !(JR.truth (<- JR.lt l_i (<- JR.sub (<- JR.alen l_path) (JV.int 3)))) then break
            let _ := (<- JR.call l_points "add_1" #[(<- JR.arrayOf "I" #[(<- JR.add (<- JR.getField this "originX") (<- JR.callStatic "Math" "round_1" #[(<- JR.mul (<- JR.aget l_path l_i) (JR.toF (<- JR.getField this "cellWidth")))])), (<- JR.add (<- JR.getField this "originY") (<- JR.callStatic "Math" "round_1" #[(<- JR.mul (<- JR.aget l_path (<- JR.add l_i (JV.int 1))) (JR.toF (<- JR.getField this "cellHeight")))]))])])
            l_i := (JR.castLike l_i (<- JR.add l_i (JV.int 3)))
            pure ()
        pure ()
    let _ := (<- JR.call l_points "add_1" #[(<- JR.arrayOf "I" #[l_tx, l_ty])])
    pure JV.null


def m_step_13 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_layer : JV := (JR.arg jargs 0)
    let mut l_milliseconds : JV := (JR.asJ (JR.arg jargs 1))
    let mut l_cellWidth : JV := (JR.asI (JR.arg jargs 2))
    let mut l_cellHeight : JV := (JR.asI (JR.arg jargs 3))
    let mut l_diagonal : JV := (JR.arg jargs 4)
    let mut l_speed : JV := (JR.asD (JR.arg jargs 5))
    let mut l_acceleration : JV := (JR.asD (JR.arg jargs 6))
    let mut l_rotate : JV := (JR.arg jargs 7)
    let mut l_rotationSpeed : JV := (JR.asD (JR.arg jargs 8))
    let mut l_offset : JV := (JR.asD (JR.arg jargs 9))
    let mut l_border : JV := (JR.asI (JR.arg jargs 10))
    let mut l_offsetX : JV := (JR.asI (JR.arg jargs 11))
    let mut l_offsetY : JV := (JR.asI (JR.arg jargs 12))
    let mut l_route : JV := (<- JR.call (<- JR.getField this "routes") "get_1" #[l_layer])
    if JR.truth (JR.not (<- JR.call (<- JR.getField this "grids") "containsKey_1" #[l_layer])) then
        let _ := (<- JR.call (<- JR.getField this "grids") "put_2" #[l_layer, (<- JR.arrayOf "I" #[(<- JR.callStatic "Math" "max_2" #[(JV.int 1), l_cellWidth]), (<- JR.callStatic "Math" "max_2" #[(JV.int 1), l_cellHeight]), (<- JR.cond l_diagonal (do pure (JV.int 1)) (do pure (JV.int 0))), l_border, l_offsetX, l_offsetY])])
        pure ()
    if JR.truth (<- JR.cor (<- JR.eq l_route JV.null) (do pure (<- JR.le l_milliseconds (JV.long 0)))) then
        return JV.null
    let mut l_obj : JV := (<- JR.getField l_layer "gdObject")
    if JR.truth (<- JR.getField l_route "pending") then
        let _ := (<- JR.call this "plan_8" #[l_route, l_layer, (<- JR.callStatic "Math" "max_2" #[(JV.int 1), l_cellWidth]), (<- JR.callStatic "Math" "max_2" #[(JV.int 1), l_cellHeight]), l_diagonal, l_border, l_offsetX, l_offsetY])
        pure ()
    let mut l_seconds : JV := (JR.asD (<- JR.mul (JR.toD l_milliseconds) (JV.double 0.001)))
    let mut l_limitSpeed : JV := (JR.asD (<- (do let jmap := (<- JR.getField this "speedLimits"); let ja : Array JV := #[l_layer, l_speed]; if !(#["HashMap", "WeakHashMap", "Hashtable", "LinkedHashMap"].contains (<- JR.classNameOf jmap)) then JR.call jmap "getOrDefault_2" ja else do let jk := #[JR.arg ja 0]; let jv <- JR.call jmap "get_1" jk; if JR.truth (<- JR.eq jv JV.null) then (if JR.truth (<- JR.call jmap "containsKey_1" jk) then pure jv else pure (JR.arg ja 1)) else pure jv)))
    JR.setField l_route "speed" (<- JR.cond (<- JR.gt l_acceleration (JV.double 0.0)) (do pure (<- JR.callStatic "Math" "min_2" #[l_limitSpeed, (<- JR.add (<- JR.getField l_route "speed") (<- JR.mul l_acceleration l_seconds))])) (do pure l_limitSpeed))
    let mut l_remaining : JV := (JR.asD (<- JR.mul (<- JR.getField l_route "speed") l_seconds))
    repeat
        if !(JR.truth (<- JR.cand (<- JR.lt (<- JR.getField l_route "next") (<- JR.call (<- JR.getField l_route "points") "size_0" #[])) (do pure (<- JR.gt l_remaining (JV.double 0.0))))) then break
        let mut l_point : JV := (<- JR.call (<- JR.getField l_route "points") "get_1" #[(<- JR.getField l_route "next")])
        let mut l_dx : JV := (JR.asD (<- JR.sub (<- JR.aget l_point (JV.int 0)) (<- JR.getField l_route "x")))
        let mut l_dy : JV := (JR.asD (<- JR.sub (<- JR.aget l_point (JV.int 1)) (<- JR.getField l_route "y")))
        let mut l_distance : JV := (JR.asD (<- JR.callStatic "Math" "hypot_2" #[l_dx, l_dy]))
        if JR.truth (<- JR.gt l_distance (JV.double 0.0)) then
            JR.setField l_route "heading" (<- JR.callStatic "Math" "toDegrees_1" #[(<- JR.callStatic "Math" "atan2_2" #[l_dy, l_dx])])
            pure ()
        if JR.truth (<- JR.cand l_rotate (do pure (<- JR.gt l_distance (JV.double 0.0)))) then
            let mut l_turn : JV := (JR.asD (<- JR.callStatic "Math" "IEEEremainder_2" #[(<- JR.sub (<- JR.add (<- JR.getField l_route "heading") l_offset) (<- JR.getField l_route "angle")), (JV.int 360)]))
            let mut l_limit : JV := (JR.asD (<- JR.mul l_rotationSpeed l_seconds))
            JR.setField l_route "angle" (JR.castLike (<- JR.getField l_route "angle") (<- JR.add (<- JR.getField l_route "angle") (<- JR.callStatic "Math" "max_2" #[(JR.neg l_limit), (<- JR.callStatic "Math" "min_2" #[l_turn, l_limit])])))
            let _ := (<- JR.call l_obj "setAngle_2" #[(JR.toS (<- JR.callStatic "Math" "round_1" #[(<- JR.getField l_route "angle")])), l_layer])
            pure ()
        if JR.truth (<- JR.le l_distance l_remaining) then
            JR.setField l_route "x" (<- JR.aget l_point (JV.int 0))
            JR.setField l_route "y" (<- JR.aget l_point (JV.int 1))
            l_remaining := (JR.castLike l_remaining (<- JR.sub l_remaining l_distance))
            JR.setField l_route "next" (JR.inc (<- JR.getField l_route "next"))
            pure ()
        else
            JR.setField l_route "x" (JR.castLike (<- JR.getField l_route "x") (<- JR.add (<- JR.getField l_route "x") (<- JR.div (<- JR.mul l_dx l_remaining) l_distance)))
            JR.setField l_route "y" (JR.castLike (<- JR.getField l_route "y") (<- JR.add (<- JR.getField l_route "y") (<- JR.div (<- JR.mul l_dy l_remaining) l_distance)))
            break
        pure ()
    if JR.truth (JR.not (<- JR.call (<- JR.getField l_route "points") "isEmpty_0" #[])) then
        let _ := (<- JR.call l_obj "setX_1" #[(JR.toI (<- JR.callStatic "Math" "round_1" #[(<- JR.getField l_route "x")]))])
        let _ := (<- JR.call l_obj "setY_1" #[(JR.toI (<- JR.callStatic "Math" "round_1" #[(<- JR.getField l_route "y")]))])
        let _ := (<- JR.call l_layer "updatePosition_0" #[])
        pure ()
    if JR.truth (<- JR.ge (<- JR.getField l_route "next") (<- JR.call (<- JR.getField l_route "points") "size_0" #[])) then
        let _ := (<- JR.call (<- JR.getField this "routes") "remove_1" #[l_layer])
        pure ()
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "GDPathMotion",
    javaName := "org.allbinary.game.canvas.GDPathMotion",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("provider", JV.null), ("obstacles", JV.null), ("speedLimits", JV.null), ("grids", JV.null), ("routes", JV.null), ("navigationCells", JV.null), ("originX", (JV.int 0)), ("originY", (JV.int 0)), ("columns", (JV.int 0)), ("rows", (JV.int 0)), ("cellWidth", (JV.int 0)), ("cellHeight", (JV.int 0)), ("navigationObstacles", JV.null)],
    statics := #[("GRID", JV.null), ("factory", JV.null), ("EMPTY", JV.null)],
    methods := #[
        ("registerNavigation_1", #["NavigationFactory"], true, m_registerNavigation_1), 
        ("movingAround_3", #["GDGameLayer", "double", "double"], false, m_movingAround_3), 
        ("speed_1", #["GDGameLayer"], false, m_speed_1), 
        ("found_1", #["GDGameLayer"], false, m_found_1), 
        ("paint_4", #["GDGameLayer", "Graphics", "int", "int"], false, m_paint_4), 
        ("limit_1", #["GDGameLayer"], false, m_limit_1), 
        ("setSpeedLimit_2", #["GDGameLayer", "double"], false, m_setSpeedLimit_2), 
        ("containsObstacle_1", #["GDGameLayer"], false, m_containsObstacle_1), 
        ("traversable_2", #["int", "int"], false, m_traversable_2), 
        ("setNavigation_8", #["String", "int", "int", "int", "int", "int", "int", "String"], false, m_setNavigation_8), 
        ("distanceSquared_1", #["GDGameLayer"], false, m_distanceSquared_1), 
        ("moving_1", #["GDGameLayer"], false, m_moving_1), 
        ("reached_1", #["GDGameLayer"], false, m_reached_1), 
        ("stepNavigation_12", #["GDGameLayer", "GDInstructionState", "String", "long", "double", "double", "boolean", "double", "double", "String", "int", "double"], false, m_stepNavigation_12), 
        ("clear_0", #[], false, m_clear_0), 
        ("beginFrame_0", #[], false, m_beginFrame_0), 
        ("obstacles_3", #["BasicArrayList", "boolean", "double"], false, m_obstacles_3), 
        ("destination_3", #["GDGameLayer", "int", "int"], false, m_destination_3), 
        ("cellCost_6", #["doubleArr", "int", "int", "int", "int", "int"], false, m_cellCost_6), 
        ("cost_4", #["int", "int", "int", "int"], false, m_cost_4), 
        ("plan_8", #["Route", "GDGameLayer", "int", "int", "boolean", "int", "int", "int"], false, m_plan_8), 
        ("findRoute_5", #["int", "int", "int", "int", "ArrayList"], false, m_findRoute_5), 
        ("step_13", #["GDGameLayer", "long", "int", "int", "boolean", "double", "double", "boolean", "double", "double", "int", "int", "int"], false, m_step_13), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GDPathMotion


namespace jclass_GDPathMotion_Navigation

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null

initialize JR.registerClass {
    name := "GDPathMotion_Navigation",
    javaName := "org.allbinary.game.canvas.GDPathMotion$Navigation",
    super := "Object",
    interfaces := #[],
    isInterface := true,
    fields := #[],
    statics := #[],
    methods := #[],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GDPathMotion_Navigation


namespace jclass_GDPathMotion_NavigationFactory

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null

initialize JR.registerClass {
    name := "GDPathMotion_NavigationFactory",
    javaName := "org.allbinary.game.canvas.GDPathMotion$NavigationFactory",
    super := "Object",
    interfaces := #[],
    isInterface := true,
    fields := #[],
    statics := #[],
    methods := #[],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GDPathMotion_NavigationFactory


namespace jclass_GDPathMotion_Obstacle

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def jinit_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_objects : JV := (JR.arg jargs 0)
    let mut l_cost : JV := (JR.asD (JR.arg jargs 1))
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    JR.setField this "objects" l_objects
    JR.setField this "cost" (JR.asD l_cost)
    pure this

initialize JR.registerClass {
    name := "GDPathMotion_Obstacle",
    javaName := "org.allbinary.game.canvas.GDPathMotion$Obstacle",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("objects", JV.null), ("cost", (JV.double 0.0))],
    statics := #[],
    methods := #[
        ("jinit_2", #["BasicArrayList", "double"], false, jinit_2)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GDPathMotion_Obstacle


namespace jclass_GDPathMotion_Node

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_compareTo_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_other : JV := (JR.arg jargs 0)
    return (JR.asI (<- JR.callStatic "Double" "compare_2" #[(<- JR.getField this "score"), (<- JR.getField l_other "score")]))


def jinit_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_id : JV := (JR.asI (JR.arg jargs 0))
    let mut l_score : JV := (JR.asD (JR.arg jargs 1))
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    JR.setField this "id" (JR.asI l_id)
    JR.setField this "score" (JR.asD l_score)
    pure this

initialize JR.registerClass {
    name := "GDPathMotion_Node",
    javaName := "org.allbinary.game.canvas.GDPathMotion$Node",
    super := "Object",
    interfaces := #["Comparable"],
    isInterface := false,
    fields := #[("id", (JV.int 0)), ("score", (JV.double 0.0))],
    statics := #[],
    methods := #[
        ("compareTo_1", #["Node"], false, m_compareTo_1), 
        ("jinit_2", #["int", "double"], false, jinit_2)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GDPathMotion_Node


namespace jclass_GDPathMotion_Route

def jfields (this : JV) : JM JV := do
    JR.setField this "points" (<- JR.new "ArrayList" #[])
    JR.setField this "pending" (JV.bool true)
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def jinit_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_anyType : JV := (JR.arg jargs 0)
    let mut l_x : JV := (JR.asI (JR.arg jargs 1))
    let mut l_y : JV := (JR.asI (JR.arg jargs 2))
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    JR.setField this "x" (JR.asD (JR.toD (<- JR.call l_anyType "X_0" #[])))
    JR.setField this "y" (JR.asD (JR.toD (<- JR.call l_anyType "Y_0" #[])))
    JR.setField this "angle" (JR.asD (JR.toD (<- JR.call l_anyType "Angle_0" #[])))
    JR.setField this "targetX" (JR.asI l_x)
    JR.setField this "targetY" (JR.asI l_y)
    pure this

initialize JR.registerClass {
    name := "GDPathMotion_Route",
    javaName := "org.allbinary.game.canvas.GDPathMotion$Route",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("points", JV.null), ("x", (JV.double 0.0)), ("y", (JV.double 0.0)), ("speed", (JV.double 0.0)), ("angle", (JV.double 0.0)), ("heading", (JV.double 0.0)), ("targetX", (JV.int 0)), ("targetY", (JV.int 0)), ("next", (JV.int 0)), ("pending", (JV.bool false)), ("failedRefresh", (JV.bool false))],
    statics := #[],
    methods := #[
        ("jinit_3", #["GDObject", "int", "int"], false, jinit_3)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GDPathMotion_Route


namespace jclass_GDPathMotion_jAnon1

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_findPath_4 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_x : JV := (JR.asF (JR.arg jargs 0))
    let mut l_y : JV := (JR.asF (JR.arg jargs 1))
    let mut l_tx : JV := (JR.asF (JR.arg jargs 2))
    let mut l_ty : JV := (JR.asF (JR.arg jargs 3))
    return (<- JR.newArray "F" 1 #[(JV.int 0)])


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "GDPathMotion_Navigation" this jargs
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "GDPathMotion_jAnon1",
    javaName := "org.allbinary.game.canvas.GDPathMotion$1",
    super := "GDPathMotion_Navigation",
    interfaces := #[],
    isInterface := false,
    fields := #[("jouter", JV.null)],
    statics := #[],
    methods := #[
        ("findPath_4", #["float", "float", "float", "float"], false, m_findPath_4), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GDPathMotion_jAnon1


namespace jclass_GDPathMotion_jAnon2

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_bake_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_cells : JV := (JR.arg jargs 0)
    let mut l_columns : JV := (JR.asI (JR.arg jargs 1))
    let mut l_rows : JV := (JR.asI (JR.arg jargs 2))
    return (<- JR.getStatic "GDPathMotion" "GRID")


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "GDPathMotion_NavigationFactory" this jargs
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "GDPathMotion_jAnon2",
    javaName := "org.allbinary.game.canvas.GDPathMotion$2",
    super := "GDPathMotion_NavigationFactory",
    interfaces := #[],
    isInterface := false,
    fields := #[("jouter", JV.null)],
    statics := #[],
    methods := #[
        ("bake_3", #["String", "int", "int"], false, m_bake_3), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GDPathMotion_jAnon2


