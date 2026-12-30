-- Generated Code Do Not Modify
-- package org.allbinary.game.layer
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_GDMarchingField

def jfields (this : JV) : JM JV := do
    JR.setField this "threshold" (JR.asD (JV.double 1.0))
    JR.setField this "territoryBorder" (JR.asD (JV.double 19.0))
    JR.setField this "runs" (<- JR.newArray "I" 1 #[(JV.int 0)])
    JR.setField this "bounds" (<- JR.newArray "I" 1 #[(JV.int 0)])
    JR.setField this "pixels" (<- JR.newArray "I" 1 #[(JV.int 0)])
    JR.setField this "floodQueue" (<- JR.newArray "I" 1 #[(JV.int 0)])
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "GDMarchingField" "EMPTY" (<- JR.new "GDMarchingField" #[(JV.int 0), (JV.int 0), (JV.int 1), (JV.int 1)])
    pure JV.null


def m_setFill_4 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_red : JV := (JR.asI (JR.arg jargs 0))
    let mut l_green : JV := (JR.asI (JR.arg jargs 1))
    let mut l_blue : JV := (JR.asI (JR.arg jargs 2))
    let mut l_alpha : JV := (JR.asI (JR.arg jargs 3))
    JR.setField this "fill" (JR.asI (<- JR.bor (<- JR.bor (<- JR.bor ((<- JR.shl l_alpha (JV.int 24))) ((<- JR.shl l_red (JV.int 16)))) ((<- JR.shl l_green (JV.int 8)))) l_blue))
    JR.setField this "pixels" (<- JR.newArray "I" 1 #[(<- JR.mul (<- JR.getField this "width") (<- JR.getField this "height"))])
    JR.setField this "dirty" (JV.bool true)
    pure JV.null


def m_fillOpacity_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JR.asI (<- JR.ushr (<- JR.getField this "fill") (JV.int 24)))


def m_setFillColor_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_color : JV := (JR.asI (JR.arg jargs 0))
    let mut l_next : JV := (JR.asI (<- JR.bor ((<- JR.band (<- JR.getField this "fill") (JV.int (JR.wrapI 0xff000000)))) ((<- JR.band l_color (JV.int (JR.wrapI 0xffffff))))))
    if JR.truth (<- JR.cand (<- JR.ne (<- JR.getField this "fill") l_next) (do pure (<- JR.ne this (<- JR.getStatic "GDMarchingField" "EMPTY")))) then
        JR.setField this "fill" (JR.asI l_next)
        JR.setField this "dirty" (JV.bool true)
        pure ()
    pure JV.null


def m_setFillOpacity_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_opacity : JV := (JR.asI (JR.arg jargs 0))
    let mut l_next : JV := (JR.asI (<- JR.bor ((<- JR.band (<- JR.getField this "fill") (JV.int (JR.wrapI 0xffffff)))) ((<- JR.shl (<- JR.callStatic "Math" "max_2" #[(JV.int 0), (<- JR.callStatic "Math" "min_2" #[(JV.int 255), l_opacity])]) (JV.int 24)))))
    if JR.truth (<- JR.cand (<- JR.ne (<- JR.getField this "fill") l_next) (do pure (<- JR.ne this (<- JR.getStatic "GDMarchingField" "EMPTY")))) then
        JR.setField this "fill" (JR.asI l_next)
        JR.setField this "dirty" (JV.bool true)
        pure ()
    pure JV.null


def m_threshold_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JR.asD (<- JR.getField this "threshold"))


def m_cellWidth_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JR.asD (<- JR.getField this "cellWidth"))


def m_cellHeight_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JR.asD (<- JR.getField this "cellHeight"))


def m_fillOutside_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "outside")


def m_setInterpolated_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.arg jargs 0)
    JR.setField this "interpolated" l_value
    pure JV.null


def m_setThreshold_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_threshold : JV := (JR.asD (JR.arg jargs 0))
    if JR.truth (<- JR.cand (<- JR.ne this (<- JR.getStatic "GDMarchingField" "EMPTY")) (do pure (<- JR.ne (<- JR.getField this "threshold") l_threshold))) then
        JR.setField this "threshold" (JR.asD l_threshold)
        JR.setField this "dirty" (JV.bool true)
        JR.setField this "hitboxesDirty" (JV.bool true)
        pure ()
    pure JV.null


def m_setFillOutside_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.arg jargs 0)
    if JR.truth (<- JR.cand (<- JR.ne this (<- JR.getStatic "GDMarchingField" "EMPTY")) (do pure (<- JR.ne (<- JR.getField this "outside") l_value))) then
        JR.setField this "outside" l_value
        JR.setField this "dirty" (JV.bool true)
        pure ()
    pure JV.null


def m_setCellSize_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_width : JV := (JR.asD (JR.arg jargs 0))
    let mut l_height : JV := (JR.asD (JR.arg jargs 1))
    if JR.truth (<- JR.cor (<- JR.cor (<- JR.cor (<- JR.cor (<- JR.eq this (<- JR.getStatic "GDMarchingField" "EMPTY")) (do pure (<- JR.lt l_width (JV.double 1.0)))) (do pure (<- JR.lt l_height (JV.double 1.0)))) (do pure (<- JR.callStatic "Double" "isNaN_1" #[l_width]))) (do pure (<- JR.callStatic "Double" "isNaN_1" #[l_height]))) then
        return JV.null
    if JR.truth (<- JR.cor (<- JR.ne l_width (<- JR.getField this "cellWidth")) (do pure (<- JR.ne l_height (<- JR.getField this "cellHeight")))) then
        JR.setField this "cellWidth" (JR.asD l_width)
        JR.setField this "cellHeight" (JR.asD l_height)
        if JR.truth (<- JR.getField this "interpolated") then
            let _ := (<- JR.call this "clear_0" #[])
            pure ()
        JR.setField this "dirty" (JV.bool true)
        JR.setField this "hitboxesDirty" (JV.bool true)
        pure ()
    pure JV.null


def m_valueAt_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_x : JV := (JR.asD (JR.arg jargs 0))
    let mut l_y : JV := (JR.asD (JR.arg jargs 1))
    let mut l_column : JV := (JR.asI (JR.toI (<- JR.callStatic "Math" "floor_1" #[(<- JR.div l_x (<- JR.getField this "cellWidth"))])))
    let mut l_row : JV := (JR.asI (JR.toI (<- JR.callStatic "Math" "floor_1" #[(<- JR.div l_y (<- JR.getField this "cellHeight"))])))
    if JR.truth (<- JR.cor (<- JR.cor (<- JR.cor (<- JR.lt l_row (JV.int 0)) (do pure (<- JR.lt l_column (JV.int 0)))) (do pure (<- JR.ge l_row (<- JR.alen (<- JR.getField this "values"))))) (do pure (<- JR.ge l_column (<- JR.alen (<- JR.aget (<- JR.getField this "values") (JV.int 0)))))) then
        return (JR.asD (JV.double 0.0))
    if JR.truth (JR.not (<- JR.getField this "interpolated")) then
        return (JR.asD (<- JR.aget (<- JR.aget (<- JR.getField this "values") l_row) l_column))
    if JR.truth (<- JR.cor (<- JR.ge (<- JR.add l_row (JV.int 1)) (<- JR.call this "rows_0" #[])) (do pure (<- JR.ge (<- JR.add l_column (JV.int 1)) (<- JR.call this "columns_0" #[])))) then
        return (JR.asD (JV.double 0.0))
    let mut l_gridX : JV := (JR.asD (<- JR.div l_x (<- JR.getField this "cellWidth")))
    let mut l_gridY : JV := (JR.asD (<- JR.div l_y (<- JR.getField this "cellHeight")))
    let mut l_weighted : JV := (JR.asD (JV.double 0.0))
    let mut l_total : JV := (JR.asD (JV.double 0.0))
    if true then
        let mut l_v : JV := (JR.asI l_row)
        repeat
            if !(JR.truth (<- JR.le l_v (<- JR.add l_row (JV.int 1)))) then break
            if true then
                let mut l_u : JV := (JR.asI l_column)
                repeat
                    if !(JR.truth (<- JR.le l_u (<- JR.add l_column (JV.int 1)))) then break
                    let mut l_distance : JV := (JR.asD (<- JR.callStatic "Math" "hypot_2" #[(<- JR.sub (JR.toD l_u) l_gridX), (<- JR.sub (JR.toD l_v) l_gridY)]))
                    if JR.truth (<- JR.eq l_distance (JV.double 0.0)) then
                        return (JR.asD (<- JR.aget (<- JR.aget (<- JR.getField this "values") l_v) l_u))
                    l_weighted := (JR.castLike l_weighted (<- JR.add l_weighted (<- JR.div (<- JR.aget (<- JR.aget (<- JR.getField this "values") l_v) l_u) l_distance)))
                    l_total := (JR.castLike l_total (<- JR.add l_total (<- JR.div (JV.double 1.0) l_distance)))
                    l_u := (JR.inc l_u)
                    pure ()
                pure ()
            l_v := (JR.inc l_v)
            pure ()
        pure ()
    return (JR.asD (<- JR.div l_weighted l_total))


def m_contains_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_x : JV := (JR.asD (JR.arg jargs 0))
    let mut l_y : JV := (JR.asD (JR.arg jargs 1))
    if JR.truth (<- JR.cand (<- JR.getField this "interpolated") (do pure (<- JR.getField this "outside"))) then
        return (<- JR.lt (<- JR.call this "valueAt_2" #[l_x, l_y]) (<- JR.getField this "threshold"))
    return (<- JR.gt (<- JR.call this "valueAt_2" #[l_x, l_y]) (<- JR.getField this "threshold"))


def m_initializeTerritory_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_border : JV := (JR.asD (JR.arg jargs 0))
    if JR.truth (<- JR.eq this (<- JR.getStatic "GDMarchingField" "EMPTY")) then
        return JV.null
    JR.setField this "territoryBorder" (JR.asD l_border)
    let _ := (<- JR.call this "clear_0" #[])
    let _ := (<- JR.call this "stroke_7" #[(JV.int 0), (JV.int 0), (<- JR.getField this "width"), (JV.int 0), l_border, (JV.double 1.5), (JV.bool false)])
    let _ := (<- JR.call this "stroke_7" #[(<- JR.getField this "width"), (JV.int 0), (<- JR.getField this "width"), (<- JR.getField this "height"), l_border, (JV.double 1.5), (JV.bool false)])
    let _ := (<- JR.call this "stroke_7" #[(<- JR.getField this "width"), (<- JR.getField this "height"), (JV.int 0), (<- JR.getField this "height"), l_border, (JV.double 1.5), (JV.bool false)])
    let _ := (<- JR.call this "stroke_7" #[(JV.int 0), (<- JR.getField this "height"), (JV.int 0), (JV.int 0), l_border, (JV.double 1.5), (JV.bool false)])
    let _ := (<- JR.call this "draw_0" #[])
    let _ := (<- JR.call this "updateHitboxes_0" #[])
    pure JV.null


def m_completion_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_start : JV := (JR.asD (<- JR.mul (<- JR.getField this "territoryBorder") (JV.double 1.5)))
    let mut l_strideX : JV := (JR.asD (<- JR.div ((<- JR.sub (JR.toD (<- JR.getField this "width")) (<- JR.mul (JV.double 2.0) l_start))) (JV.double 9.0)))
    let mut l_strideY : JV := (JR.asD (<- JR.div ((<- JR.sub (JR.toD (<- JR.getField this "height")) (<- JR.mul (JV.double 2.0) l_start))) (JV.double 9.0)))
    let mut l_count : JV := (JR.asI (JV.int 0))
    if true then
        let mut l_y : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_y (JV.int 10))) then break
            if true then
                let mut l_x : JV := (JR.asI (JV.int 0))
                repeat
                    if !(JR.truth (<- JR.lt l_x (JV.int 10))) then break
                    if JR.truth (<- JR.gt (<- JR.call this "valueAt_2" #[(<- JR.add l_start (<- JR.mul (JR.toD l_x) l_strideX)), (<- JR.add l_start (<- JR.mul (JR.toD l_y) l_strideY))]) (JV.double 1.0)) then
                        l_count := (JR.inc l_count)
                        pure ()
                    l_x := (JR.inc l_x)
                    pure ()
                pure ()
            l_y := (JR.inc l_y)
            pure ()
        pure ()
    return (JR.asI l_count)


def m_visit_6 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_x : JV := (JR.asI (JR.arg jargs 0))
    let mut l_y : JV := (JR.asI (JR.arg jargs 1))
    let mut l_threshold : JV := (JR.asD (JR.arg jargs 2))
    let mut l_fillValue : JV := (JR.asD (JR.arg jargs 3))
    let mut l_erase : JV := (JR.arg jargs 4)
    let mut l_count : JV := (JR.asI (JR.arg jargs 5))
    if JR.truth (<- JR.cor (<- JR.cor (<- JR.cor (<- JR.lt l_x (JV.int 0)) (do pure (<- JR.ge l_x (<- JR.call this "columns_0" #[])))) (do pure (<- JR.lt l_y (JV.int 0)))) (do pure (<- JR.ge l_y (<- JR.call this "rows_0" #[])))) then
        return (JR.asI l_count)
    let mut l_old : JV := (JR.asD (<- JR.aget (<- JR.aget (<- JR.getField this "values") l_y) l_x))
    if JR.truth (<- JR.cor (<- JR.eq l_old l_fillValue) (do pure ((<- JR.cond l_erase (do pure (<- JR.le l_old l_threshold)) (do pure (<- JR.ge l_old l_threshold)))))) then
        return (JR.asI l_count)
    JR.aset (<- JR.aget (<- JR.getField this "values") l_y) l_x l_fillValue
    JR.aset (<- JR.getField this "floodQueue") l_count (JR.asI (<- JR.add (<- JR.mul l_y (<- JR.call this "columns_0" #[])) l_x))
    return (JR.asI (<- JR.add l_count (JV.int 1)))


def m_flood_6 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_originX : JV := (JR.asD (JR.arg jargs 0))
    let mut l_originY : JV := (JR.asD (JR.arg jargs 1))
    let mut l_limit : JV := (JR.asD (JR.arg jargs 2))
    let mut l_thickness : JV := (JR.asD (JR.arg jargs 3))
    let mut l_cappingRatio : JV := (JR.asD (JR.arg jargs 4))
    let mut l_erase : JV := (JR.arg jargs 5)
    if JR.truth (<- JR.eq this (<- JR.getStatic "GDMarchingField" "EMPTY")) then
        return JV.null
    let mut l_columns : JV := (JR.asI (<- JR.call this "columns_0" #[]))
    let mut l_rows : JV := (JR.asI (<- JR.call this "rows_0" #[]))
    if JR.truth (<- JR.lt (<- JR.alen (<- JR.getField this "floodQueue")) (<- JR.mul l_rows l_columns)) then
        JR.setField this "floodQueue" (<- JR.newArray "I" 1 #[(<- JR.mul l_rows l_columns)])
        pure ()
    let mut l_radius : JV := (JR.asD (<- JR.div l_thickness (<- JR.getField this "cellWidth")))
    let mut l_fillValue : JV := (JR.asD (<- JR.cond l_erase (do pure (JV.int 0)) (do pure (<- JR.callStatic "Math" "max_2" #[l_limit, (<- JR.mul (<- JR.mul (<- JR.mul l_radius l_radius) (JV.double 1024.0)) (JV.double 1024.0))]))))
    let mut l_count : JV := (JR.asI (<- JR.call this "visit_6" #[(JR.toI (<- JR.callStatic "Math" "round_1" #[(<- JR.div l_originX (<- JR.getField this "cellWidth"))])), (JR.toI (<- JR.callStatic "Math" "round_1" #[(<- JR.div l_originY (<- JR.getField this "cellHeight"))])), l_limit, l_fillValue, l_erase, (JV.int 0)]))
    if JR.truth (<- JR.eq l_count (JV.int 0)) then
        return JV.null
    if true then
        let mut l_i : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_i l_count)) then break
            let mut l_x : JV := (JR.asI (<- JR.rem (<- JR.aget (<- JR.getField this "floodQueue") l_i) l_columns))
            let mut l_y : JV := (JR.asI (<- JR.div (<- JR.aget (<- JR.getField this "floodQueue") l_i) l_columns))
            l_count := (JR.asI (<- JR.call this "visit_6" #[(<- JR.sub l_x (JV.int 1)), l_y, l_limit, l_fillValue, l_erase, l_count]))
            l_count := (JR.asI (<- JR.call this "visit_6" #[(<- JR.add l_x (JV.int 1)), l_y, l_limit, l_fillValue, l_erase, l_count]))
            l_count := (JR.asI (<- JR.call this "visit_6" #[l_x, (<- JR.sub l_y (JV.int 1)), l_limit, l_fillValue, l_erase, l_count]))
            l_count := (JR.asI (<- JR.call this "visit_6" #[l_x, (<- JR.add l_y (JV.int 1)), l_limit, l_fillValue, l_erase, l_count]))
            l_i := (JR.inc l_i)
            pure ()
        pure ()
    if JR.truth (<- JR.cand (<- JR.gt l_cappingRatio (JV.double 0.0)) (do pure (<- JR.gt l_thickness (JV.double 0.0)))) then
        if true then
            let mut l_i : JV := (JR.asI (JV.int 0))
            repeat
                if !(JR.truth (<- JR.lt l_i l_count)) then break
                let mut l_x : JV := (JR.asI (<- JR.rem (<- JR.aget (<- JR.getField this "floodQueue") l_i) l_columns))
                let mut l_y : JV := (JR.asI (<- JR.div (<- JR.aget (<- JR.getField this "floodQueue") l_i) l_columns))
                if JR.truth (<- JR.cor (<- JR.cor (<- JR.cor ((<- JR.cand (<- JR.gt l_x (JV.int 0)) (do pure (<- JR.ne (<- JR.aget (<- JR.aget (<- JR.getField this "values") l_y) (<- JR.sub l_x (JV.int 1))) l_fillValue)))) (do pure ((<- JR.cand (<- JR.lt (<- JR.add l_x (JV.int 1)) l_columns) (do pure (<- JR.ne (<- JR.aget (<- JR.aget (<- JR.getField this "values") l_y) (<- JR.add l_x (JV.int 1))) l_fillValue)))))) (do pure ((<- JR.cand (<- JR.gt l_y (JV.int 0)) (do pure (<- JR.ne (<- JR.aget (<- JR.aget (<- JR.getField this "values") (<- JR.sub l_y (JV.int 1))) l_x) l_fillValue)))))) (do pure ((<- JR.cand (<- JR.lt (<- JR.add l_y (JV.int 1)) l_rows) (do pure (<- JR.ne (<- JR.aget (<- JR.aget (<- JR.getField this "values") (<- JR.add l_y (JV.int 1))) l_x) l_fillValue)))))) then
                    let _ := (<- JR.call this "stroke_7" #[(<- JR.mul (JR.toD l_x) (<- JR.getField this "cellWidth")), (<- JR.mul (JR.toD l_y) (<- JR.getField this "cellHeight")), (<- JR.mul (JR.toD l_x) (<- JR.getField this "cellWidth")), (<- JR.mul (JR.toD l_y) (<- JR.getField this "cellHeight")), l_thickness, l_cappingRatio, l_erase])
                    JR.aset (<- JR.aget (<- JR.getField this "values") l_y) l_x l_fillValue
                    pure ()
                l_i := (JR.inc l_i)
                pure ()
            pure ()
        pure ()
    JR.setField this "dirty" (JV.bool true)
    JR.setField this "hitboxesDirty" (JV.bool true)
    pure JV.null


def m_width_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JR.asI (<- JR.getField this "width"))


def m_height_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JR.asI (<- JR.getField this "height"))


def m_columns_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JR.asI (<- JR.alen (<- JR.aget (<- JR.getField this "values") (JV.int 0))))


def m_rows_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JR.asI (<- JR.alen (<- JR.getField this "values")))


def m_setGridValue_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_column : JV := (JR.asI (JR.arg jargs 0))
    let mut l_row : JV := (JR.asI (JR.arg jargs 1))
    let mut l_value : JV := (JR.asD (JR.arg jargs 2))
    if JR.truth (<- JR.cor (<- JR.cor (<- JR.cor (<- JR.cor (<- JR.eq this (<- JR.getStatic "GDMarchingField" "EMPTY")) (do pure (<- JR.lt l_column (JV.int 0)))) (do pure (<- JR.lt l_row (JV.int 0)))) (do pure (<- JR.ge l_column (<- JR.call this "columns_0" #[])))) (do pure (<- JR.ge l_row (<- JR.call this "rows_0" #[])))) then
        return JV.null
    if JR.truth (<- JR.ne (<- JR.aget (<- JR.aget (<- JR.getField this "values") l_row) l_column) l_value) then
        JR.aset (<- JR.aget (<- JR.getField this "values") l_row) l_column l_value
        JR.setField this "dirty" (JV.bool true)
        JR.setField this "hitboxesDirty" (JV.bool true)
        pure ()
    pure JV.null


def m_transform_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_coefficient : JV := (JR.asD (JR.arg jargs 0))
    let mut l_offset : JV := (JR.asD (JR.arg jargs 1))
    if JR.truth (<- JR.eq this (<- JR.getStatic "GDMarchingField" "EMPTY")) then
        return JV.null
    for jeach0 in (<- JR.elements (<- JR.getField this "values")) do
        let mut l_row : JV := jeach0
        if true then
            let mut l_x : JV := (JR.asI (JV.int 0))
            repeat
                if !(JR.truth (<- JR.lt l_x (<- JR.alen l_row))) then break
                JR.aset l_row l_x (JR.asD (<- JR.cond (<- JR.eq l_coefficient (JV.double 0.0)) (do pure l_offset) (do pure (<- JR.add (<- JR.mul l_coefficient (<- JR.aget l_row l_x)) l_offset))))
                l_x := (JR.inc l_x)
                pure ()
            pure ()
        pure ()
    JR.setField this "dirty" (JV.bool true)
    JR.setField this "hitboxesDirty" (JV.bool true)
    pure JV.null


def m_clamp_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_minimum : JV := (JR.asD (JR.arg jargs 0))
    let mut l_maximum : JV := (JR.asD (JR.arg jargs 1))
    if JR.truth (<- JR.eq this (<- JR.getStatic "GDMarchingField" "EMPTY")) then
        return JV.null
    for jeach1 in (<- JR.elements (<- JR.getField this "values")) do
        let mut l_row : JV := jeach1
        if true then
            let mut l_x : JV := (JR.asI (JV.int 0))
            repeat
                if !(JR.truth (<- JR.lt l_x (<- JR.alen l_row))) then break
                JR.aset l_row l_x (JR.asD (<- JR.callStatic "Math" "max_2" #[l_minimum, (<- JR.callStatic "Math" "min_2" #[l_maximum, (<- JR.aget l_row l_x)])]))
                l_x := (JR.inc l_x)
                pure ()
            pure ()
        pure ()
    JR.setField this "dirty" (JV.bool true)
    JR.setField this "hitboxesDirty" (JV.bool true)
    pure JV.null


def m_combine_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_old : JV := (JR.asD (JR.arg jargs 0))
    let mut l_value : JV := (JR.asD (JR.arg jargs 1))
    let mut l_operation : JV := (JR.arg jargs 2)
    let jsw0 : JV := l_operation
    let mut jfall0 := false
    repeat
        if jfall0 || JR.caseOf jsw0 #[(JV.str "Addition")] then
            jfall0 := true
            return (JR.asD (<- JR.add l_old l_value))
        if jfall0 || JR.caseOf jsw0 #[(JV.str "Subtraction")] then
            jfall0 := true
            return (JR.asD (<- JR.sub l_old l_value))
        if jfall0 || JR.caseOf jsw0 #[(JV.str "Multiplication")] then
            jfall0 := true
            return (JR.asD (<- JR.mul l_old l_value))
        if jfall0 || JR.caseOf jsw0 #[(JV.str "Minimum")] then
            jfall0 := true
            return (JR.asD (<- JR.callStatic "Math" "min_2" #[l_old, l_value]))
        if jfall0 || !(JR.caseOf jsw0 #[(JV.str "Addition"), (JV.str "Subtraction"), (JV.str "Multiplication"), (JV.str "Minimum")]) then
            jfall0 := true
            return (JR.asD (<- JR.callStatic "Math" "max_2" #[l_old, l_value]))
        break
    pure JV.null


def m_hill_7 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_centerX : JV := (JR.asD (JR.arg jargs 0))
    let mut l_centerY : JV := (JR.asD (JR.arg jargs 1))
    let mut l_height : JV := (JR.asD (JR.arg jargs 2))
    let mut l_radius : JV := (JR.asD (JR.arg jargs 3))
    let mut l_opacity : JV := (JR.asD (JR.arg jargs 4))
    let mut l_cappingRatio : JV := (JR.asD (JR.arg jargs 5))
    let mut l_operation : JV := (JR.arg jargs 6)
    if JR.truth (<- JR.cor (<- JR.eq this (<- JR.getStatic "GDMarchingField" "EMPTY")) (do pure (<- JR.le l_radius (JV.double 0.0)))) then
        return JV.null
    let mut l_peak : JV := (JR.asD (<- JR.callStatic "Math" "max_2" #[(JV.int 1), l_height]))
    let mut l_scale : JV := (JR.asD (<- JR.div (<- JR.mul (<- JR.mul (<- JR.callStatic "Math" "log_1" #[l_peak]) (<- JR.getField this "cellWidth")) (<- JR.getField this "cellWidth")) ((<- JR.mul l_radius l_radius))))
    let mut l_reach : JV := (JR.asD (<- JR.mul l_radius l_cappingRatio))
    let mut l_firstX : JV := (JR.asI (<- JR.callStatic "Math" "max_2" #[(JV.int 0), (JR.toI (<- JR.callStatic "Math" "floor_1" #[(<- JR.div ((<- JR.sub l_centerX l_reach)) (<- JR.getField this "cellWidth"))]))]))
    let mut l_lastX : JV := (JR.asI (<- JR.callStatic "Math" "min_2" #[(<- JR.sub (<- JR.call this "columns_0" #[]) (JV.int 1)), (JR.toI (<- JR.callStatic "Math" "ceil_1" #[(<- JR.div ((<- JR.add l_centerX l_reach)) (<- JR.getField this "cellWidth"))]))]))
    let mut l_firstY : JV := (JR.asI (<- JR.callStatic "Math" "max_2" #[(JV.int 0), (JR.toI (<- JR.callStatic "Math" "floor_1" #[(<- JR.div ((<- JR.sub l_centerY l_reach)) (<- JR.getField this "cellHeight"))]))]))
    let mut l_lastY : JV := (JR.asI (<- JR.callStatic "Math" "min_2" #[(<- JR.sub (<- JR.call this "rows_0" #[]) (JV.int 1)), (JR.toI (<- JR.callStatic "Math" "ceil_1" #[(<- JR.div ((<- JR.add l_centerY l_reach)) (<- JR.getField this "cellHeight"))]))]))
    if true then
        let mut l_y : JV := (JR.asI l_firstY)
        repeat
            if !(JR.truth (<- JR.le l_y l_lastY)) then break
            let mut l_dy : JV := (JR.asD (<- JR.sub (JR.toD l_y) (<- JR.div l_centerY (<- JR.getField this "cellHeight"))))
            if true then
                let mut l_x : JV := (JR.asI l_firstX)
                repeat
                    if !(JR.truth (<- JR.le l_x l_lastX)) then break
                    let mut l_dx : JV := (JR.asD (<- JR.sub (JR.toD l_x) (<- JR.div l_centerX (<- JR.getField this "cellWidth"))))
                    let mut l_distanceSquared : JV := (JR.asD (<- JR.callStatic "Math" "max_2" #[(<- JR.div (JV.double 1.0) (JR.toD ((<- JR.mul (JV.int 1024) (JV.int 1024))))), (<- JR.add (<- JR.mul l_dx l_dx) (<- JR.mul l_dy l_dy))]))
                    let mut l_strength : JV := (JR.asD (<- JR.mul (<- JR.mul l_opacity l_peak) (<- JR.callStatic "Math" "exp_1" #[(<- JR.mul (JR.neg l_distanceSquared) l_scale)])))
                    let _ := (<- JR.call this "setGridValue_3" #[l_x, l_y, (<- JR.callStatic "GDMarchingField" "combine_3" #[(<- JR.aget (<- JR.aget (<- JR.getField this "values") l_y) l_x), l_strength, l_operation])])
                    l_x := (JR.inc l_x)
                    pure ()
                pure ()
            l_y := (JR.inc l_y)
            pure ()
        pure ()
    pure JV.null


def m_normal_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_pointX : JV := (JR.asD (JR.arg jargs 0))
    let mut l_pointY : JV := (JR.asD (JR.arg jargs 1))
    let mut l_component : JV := (JR.asI (JR.arg jargs 2))
    if JR.truth (<- JR.cor (<- JR.cor (<- JR.cor (<- JR.lt l_pointX (JV.double 0.0)) (do pure (<- JR.lt l_pointY (JV.double 0.0)))) (do pure (<- JR.gt l_pointX (JR.toD (<- JR.getField this "width"))))) (do pure (<- JR.gt l_pointY (JR.toD (<- JR.getField this "height"))))) then
        return (JR.asD (JV.double 0.0))
    if JR.truth (<- JR.cor (<- JR.lt (<- JR.call this "rows_0" #[]) (JV.int 3)) (do pure (<- JR.lt (<- JR.call this "columns_0" #[]) (JV.int 3)))) then
        return (JR.asD (JR.toD (<- JR.cond (<- JR.eq l_component (JV.int 2)) (do pure (JV.int 1)) (do pure (JV.int 0)))))
    let mut l_gridX : JV := (JR.asD (<- JR.callStatic "Math" "max_2" #[(JV.int 1), (<- JR.callStatic "Math" "min_2" #[(<- JR.sub (<- JR.call this "columns_0" #[]) (JV.int 2)), (<- JR.div l_pointX (<- JR.getField this "cellWidth"))])]))
    let mut l_gridY : JV := (JR.asD (<- JR.callStatic "Math" "max_2" #[(JV.int 1), (<- JR.callStatic "Math" "min_2" #[(<- JR.sub (<- JR.call this "rows_0" #[]) (JV.int 2)), (<- JR.div l_pointY (<- JR.getField this "cellHeight"))])]))
    let mut l_column : JV := (JR.asI (JR.toI l_gridX))
    let mut l_row : JV := (JR.asI (JR.toI l_gridY))
    let mut l_nx : JV := (JR.asD (JV.double 0.0))
    let mut l_ny : JV := (JR.asD (JV.double 0.0))
    let mut l_nz : JV := (JR.asD (JV.double 0.0))
    if true then
        let mut l_y : JV := (JR.asI l_row)
        repeat
            if !(JR.truth (<- JR.le (JR.toD l_y) (<- JR.callStatic "Math" "ceil_1" #[l_gridY]))) then break
            if true then
                let mut l_x : JV := (JR.asI l_column)
                repeat
                    if !(JR.truth (<- JR.le (JR.toD l_x) (<- JR.callStatic "Math" "ceil_1" #[l_gridX]))) then break
                    let mut l_z : JV := (JR.asD (<- JR.aget (<- JR.aget (<- JR.getField this "values") l_y) l_x))
                    let mut l_left : JV := (JR.asD (<- JR.sub (<- JR.aget (<- JR.aget (<- JR.getField this "values") l_y) (<- JR.sub l_x (JV.int 1))) l_z))
                    let mut l_right : JV := (JR.asD (<- JR.sub (<- JR.aget (<- JR.aget (<- JR.getField this "values") l_y) (<- JR.add l_x (JV.int 1))) l_z))
                    let mut l_top : JV := (JR.asD (<- JR.sub (<- JR.aget (<- JR.aget (<- JR.getField this "values") (<- JR.sub l_y (JV.int 1))) l_x) l_z))
                    let mut l_bottom : JV := (JR.asD (<- JR.sub (<- JR.aget (<- JR.aget (<- JR.getField this "values") (<- JR.add l_y (JV.int 1))) l_x) l_z))
                    let mut l_l : JV := (JR.asD (<- JR.div (JV.double 1.0) (<- JR.callStatic "Math" "hypot_2" #[(JV.int 1), l_left])))
                    let mut l_r : JV := (JR.asD (<- JR.div (JV.double 1.0) (<- JR.callStatic "Math" "hypot_2" #[(JV.int 1), l_right])))
                    let mut l_t : JV := (JR.asD (<- JR.div (JV.double 1.0) (<- JR.callStatic "Math" "hypot_2" #[(JV.int 1), l_top])))
                    let mut l_b : JV := (JR.asD (<- JR.div (JV.double 1.0) (<- JR.callStatic "Math" "hypot_2" #[(JV.int 1), l_bottom])))
                    let mut l_distance : JV := (JR.asD (<- JR.callStatic "Math" "hypot_2" #[(<- JR.sub l_gridX (JR.toD l_x)), (<- JR.sub l_gridY (JR.toD l_y))]))
                    let mut l_weight : JV := (JR.asD (<- JR.cond (<- JR.eq l_distance (JV.double 0.0)) (do pure (JV.int 1)) (do pure (<- JR.div (JV.double 1.0) l_distance))))
                    l_nx := (JR.castLike l_nx (<- JR.add l_nx (<- JR.mul (<- JR.mul ((<- JR.sub (<- JR.mul l_left l_l) (<- JR.mul l_right l_r))) ((<- JR.add l_t l_b))) l_weight)))
                    l_ny := (JR.castLike l_ny (<- JR.add l_ny (<- JR.mul (<- JR.mul ((<- JR.sub (<- JR.mul l_top l_t) (<- JR.mul l_bottom l_b))) ((<- JR.add l_l l_r))) l_weight)))
                    l_nz := (JR.castLike l_nz (<- JR.add l_nz (<- JR.mul (<- JR.mul ((<- JR.add l_l l_r)) ((<- JR.add l_t l_b))) l_weight)))
                    l_x := (JR.inc l_x)
                    pure ()
                pure ()
            l_y := (JR.inc l_y)
            pure ()
        pure ()
    let mut l_length : JV := (JR.asD (<- JR.callStatic "Math" "sqrt_1" #[(<- JR.add (<- JR.add (<- JR.mul l_nx l_nx) (<- JR.mul l_ny l_ny)) (<- JR.mul l_nz l_nz))]))
    if JR.truth (<- JR.eq l_length (JV.double 0.0)) then
        return (JR.asD (JR.toD (<- JR.cond (<- JR.eq l_component (JV.int 2)) (do pure (JV.int 1)) (do pure (JV.int 0)))))
    return (JR.asD (<- JR.div ((<- JR.cond (<- JR.eq l_component (JV.int 0)) (do pure l_nx) (do pure (<- JR.cond (<- JR.eq l_component (JV.int 1)) (do pure l_ny) (do pure l_nz))))) l_length))


def m_merge_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_source : JV := (JR.arg jargs 0)
    let mut l_operation : JV := (JR.arg jargs 1)
    if JR.truth (<- JR.cor (<- JR.eq this (<- JR.getStatic "GDMarchingField" "EMPTY")) (do pure (<- JR.eq l_source (<- JR.getStatic "GDMarchingField" "EMPTY")))) then
        return JV.null
    let mut l_rows : JV := (JR.asI (<- JR.callStatic "Math" "min_2" #[(<- JR.alen (<- JR.getField this "values")), (<- JR.alen (<- JR.getField l_source "values"))]))
    let mut l_columns : JV := (JR.asI (<- JR.callStatic "Math" "min_2" #[(<- JR.alen (<- JR.aget (<- JR.getField this "values") (JV.int 0))), (<- JR.alen (<- JR.aget (<- JR.getField l_source "values") (JV.int 0)))]))
    if true then
        let mut l_row : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_row l_rows)) then break
            let mut l_output : JV := (<- JR.aget (<- JR.getField this "values") l_row)
            let mut l_input : JV := (<- JR.aget (<- JR.getField l_source "values") l_row)
            if true then
                let mut l_column : JV := (JR.asI (JV.int 0))
                repeat
                    if !(JR.truth (<- JR.lt l_column l_columns)) then break
                    let mut l_old : JV := (JR.asD (<- JR.aget l_output l_column))
                    let mut l_value : JV := (JR.asD (<- JR.aget l_input l_column))
                    JR.aset l_output l_column (JR.asD (<- JR.callStatic "GDMarchingField" "combine_3" #[l_old, l_value, l_operation]))
                    if JR.truth (<- JR.ne (<- JR.aget l_output l_column) l_old) then
                        JR.setField this "dirty" (JV.bool true)
                        JR.setField this "hitboxesDirty" (JV.bool true)
                        pure ()
                    l_column := (JR.inc l_column)
                    pure ()
                pure ()
            l_row := (JR.inc l_row)
            pure ()
        pure ()
    pure JV.null


def m_clear_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_columns : JV := (JR.asI (<- JR.add (JV.int 1) (JR.toI (<- JR.callStatic "Math" "ceil_1" #[(<- JR.div (JR.toD (<- JR.getField this "width")) (<- JR.getField this "cellWidth"))]))))
    let mut l_rows : JV := (JR.asI (<- JR.add (JV.int 1) (JR.toI (<- JR.callStatic "Math" "ceil_1" #[(<- JR.div (JR.toD (<- JR.getField this "height")) (<- JR.getField this "cellHeight"))]))))
    if JR.truth (<- JR.cor (<- JR.ne (<- JR.alen (<- JR.getField this "values")) l_rows) (do pure (<- JR.ne (<- JR.alen (<- JR.aget (<- JR.getField this "values") (JV.int 0))) l_columns))) then
        JR.setField this "values" (<- JR.newArray "D" 2 #[l_rows, l_columns])
        pure ()
    else
        for jeach2 in (<- JR.elements (<- JR.getField this "values")) do
            let mut l_row : JV := jeach2
            let _ := (<- JR.callStatic "Arrays" "fill_2" #[l_row, (JV.double 0.0)])
            pure ()
        pure ()
    JR.setField this "dirty" (JV.bool true)
    JR.setField this "hitboxesDirty" (JV.bool true)
    pure JV.null


def m_stroke_7 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_startX : JV := (JR.asD (JR.arg jargs 0))
    let mut l_startY : JV := (JR.asD (JR.arg jargs 1))
    let mut l_endX : JV := (JR.asD (JR.arg jargs 2))
    let mut l_endY : JV := (JR.asD (JR.arg jargs 3))
    let mut l_radius : JV := (JR.asD (JR.arg jargs 4))
    let mut l_cap : JV := (JR.asD (JR.arg jargs 5))
    let mut l_erase : JV := (JR.arg jargs 6)
    let _ := (<- JR.call this "stroke_8" #[l_startX, l_startY, l_endX, l_endY, l_radius, l_cap, l_erase, (JV.bool false)])
    pure JV.null


def m_stroke_8 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_startX : JV := (JR.asD (JR.arg jargs 0))
    let mut l_startY : JV := (JR.asD (JR.arg jargs 1))
    let mut l_endX : JV := (JR.asD (JR.arg jargs 2))
    let mut l_endY : JV := (JR.asD (JR.arg jargs 3))
    let mut l_radius : JV := (JR.asD (JR.arg jargs 4))
    let mut l_cap : JV := (JR.asD (JR.arg jargs 5))
    let mut l_erase : JV := (JR.arg jargs 6)
    let mut l_additive : JV := (JR.arg jargs 7)
    if JR.truth (<- JR.cor (<- JR.le l_radius (JV.double 0.0)) (do pure (<- JR.eq this (<- JR.getStatic "GDMarchingField" "EMPTY")))) then
        return JV.null
    let mut l_dx : JV := (JR.asD (<- JR.sub l_endX l_startX))
    let mut l_dy : JV := (JR.asD (<- JR.sub l_endY l_startY))
    let mut l_length2 : JV := (JR.asD (<- JR.add (<- JR.mul l_dx l_dx) (<- JR.mul l_dy l_dy)))
    let mut l_r2 : JV := (JR.asD (<- JR.mul l_radius l_radius))
    let mut l_reach : JV := (JR.asD (<- JR.cond (<- JR.le l_cap (JV.double 0.0)) (do pure (<- JR.getStatic "Double" "POSITIVE_INFINITY")) (do pure (<- JR.mul l_cap l_radius))))
    let mut l_firstX : JV := (JR.asI (<- JR.callStatic "Math" "max_2" #[(JV.int 0), (JR.toI (<- JR.callStatic "Math" "ceil_1" #[(<- JR.div ((<- JR.sub (<- JR.callStatic "Math" "min_2" #[l_startX, l_endX]) l_reach)) (<- JR.getField this "cellWidth"))]))]))
    let mut l_lastX : JV := (JR.asI (<- JR.callStatic "Math" "min_2" #[(<- JR.sub (<- JR.alen (<- JR.aget (<- JR.getField this "values") (JV.int 0))) (JV.int 1)), (JR.toI (<- JR.callStatic "Math" "floor_1" #[(<- JR.div ((<- JR.add (<- JR.callStatic "Math" "max_2" #[l_startX, l_endX]) l_reach)) (<- JR.getField this "cellWidth"))]))]))
    let mut l_firstY : JV := (JR.asI (<- JR.callStatic "Math" "max_2" #[(JV.int 0), (JR.toI (<- JR.callStatic "Math" "ceil_1" #[(<- JR.div ((<- JR.sub (<- JR.callStatic "Math" "min_2" #[l_startY, l_endY]) l_reach)) (<- JR.getField this "cellHeight"))]))]))
    let mut l_lastY : JV := (JR.asI (<- JR.callStatic "Math" "min_2" #[(<- JR.sub (<- JR.alen (<- JR.getField this "values")) (JV.int 1)), (JR.toI (<- JR.callStatic "Math" "floor_1" #[(<- JR.div ((<- JR.add (<- JR.callStatic "Math" "max_2" #[l_startY, l_endY]) l_reach)) (<- JR.getField this "cellHeight"))]))]))
    if true then
        let mut l_row : JV := (JR.asI l_firstY)
        repeat
            if !(JR.truth (<- JR.le l_row l_lastY)) then break
            let mut l_y : JV := (JR.asD (<- JR.sub (<- JR.mul (JR.toD l_row) (<- JR.getField this "cellHeight")) l_startY))
            if true then
                let mut l_col : JV := (JR.asI l_firstX)
                let mut jfor15 := true
                repeat
                    if !jfor15 then
                        l_col := (JR.inc l_col)
                        pure ()
                    jfor15 := false
                    if !(JR.truth (<- JR.le l_col l_lastX)) then break
                    let mut l_x : JV := (JR.asD (<- JR.sub (<- JR.mul (JR.toD l_col) (<- JR.getField this "cellWidth")) l_startX))
                    let mut l_t : JV := (JR.asD (<- JR.cond (<- JR.eq l_length2 (JV.double 0.0)) (do pure (JV.int 0)) (do pure (<- JR.callStatic "Math" "max_2" #[(JV.int 0), (<- JR.callStatic "Math" "min_2" #[(JV.int 1), (<- JR.div ((<- JR.add (<- JR.mul l_x l_dx) (<- JR.mul l_y l_dy))) l_length2)])]))))
                    let mut l_a : JV := (JR.asD (<- JR.sub l_x (<- JR.mul l_t l_dx)))
                    let mut l_b : JV := (JR.asD (<- JR.sub l_y (<- JR.mul l_t l_dy)))
                    let mut l_d2 : JV := (JR.asD (<- JR.add (<- JR.mul l_a l_a) (<- JR.mul l_b l_b)))
                    if JR.truth (<- JR.cand (<- JR.gt l_cap (JV.double 0.0)) (do pure (<- JR.gt l_d2 (<- JR.mul (<- JR.mul l_cap l_cap) l_r2)))) then
                        continue
                    let mut l_old : JV := (JR.asD (<- JR.aget (<- JR.aget (<- JR.getField this "values") l_row) l_col))
                    let mut l_strength : JV := (JR.asD (<- JR.div l_r2 (<- JR.callStatic "Math" "max_2" #[l_d2, (JV.double 0.000001)])))
                    let mut l_value : JV := (JR.asD (<- JR.cond l_erase (do pure (<- JR.callStatic "Math" "min_2" #[l_old, (<- JR.div l_d2 l_r2)])) (do pure (<- JR.cond l_additive (do pure (<- JR.add l_old l_strength)) (do pure (<- JR.callStatic "Math" "max_2" #[l_old, l_strength]))))))
                    if JR.truth (<- JR.ne l_old l_value) then
                        JR.aset (<- JR.aget (<- JR.getField this "values") l_row) l_col l_value
                        JR.setField this "dirty" (JV.bool true)
                        JR.setField this "hitboxesDirty" (JV.bool true)
                        pure ()
                    pure ()
                pure ()
            l_row := (JR.inc l_row)
            pure ()
        pure ()
    pure JV.null


def m_spans_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_vertical : JV := (JR.arg jargs 0)
    let mut l_across : JV := (JR.asI (<- JR.cond l_vertical (do pure (<- JR.getField this "height")) (do pure (<- JR.getField this "width"))))
    let mut l_along : JV := (JR.asI (<- JR.cond l_vertical (do pure (<- JR.getField this "width")) (do pure (<- JR.getField this "height"))))
    let mut l_step : JV := (JR.asD (<- JR.cond l_vertical (do pure (<- JR.getField this "cellHeight")) (do pure (<- JR.getField this "cellWidth"))))
    let mut l_stride : JV := (JR.asD (<- JR.cond l_vertical (do pure (<- JR.getField this "cellWidth")) (do pure (<- JR.getField this "cellHeight"))))
    let mut l_axis : JV := (JR.asI (<- JR.cond l_vertical (do pure (JV.int 1)) (do pure (JV.int 0))))
    let mut l_cells : JV := (JR.asI (<- JR.sub ((<- JR.cond l_vertical (do pure (<- JR.alen (<- JR.getField this "values"))) (do pure (<- JR.alen (<- JR.aget (<- JR.getField this "values") (JV.int 0)))))) (JV.int 1)))
    let mut l_strips : JV := (JR.asI (<- JR.sub ((<- JR.cond l_vertical (do pure (<- JR.alen (<- JR.aget (<- JR.getField this "values") (JV.int 0)))) (do pure (<- JR.alen (<- JR.getField this "values"))))) (JV.int 1)))
    let mut l_inverse : JV := (<- JR.cand (JR.not l_vertical) (do pure (<- JR.getField this "outside")))
    let mut l_result : JV := (<- JR.newArray "I" 1 #[(JV.int 128)])
    let mut l_size : JV := (JR.asI (JV.int 0))
    if true then
        let mut l_offset : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_offset l_along)) then break
            let mut l_index : JV := (JR.asI (JR.toI ((<- JR.div (JR.toD l_offset) l_stride))))
            if JR.truth (<- JR.ge l_index l_strips) then
                break
            let mut l_fraction : JV := (JR.asD (<- JR.callStatic "Math" "min_2" #[(JV.int 1), (<- JR.div ((<- JR.add (<- JR.rem (JR.toD l_offset) l_stride) (JV.double 0.5))) l_stride)]))
            let mut l_start : JV := (JR.asI (JV.int (-1)))
            let mut l_previous : JV := (JR.asD (JV.double 0.0))
            let mut l_wasInside : JV := (JV.bool false)
            if true then
                let mut l_i : JV := (JR.asI (JV.int 0))
                let mut jfor17 := true
                repeat
                    if !jfor17 then
                        l_i := (JR.inc l_i)
                        pure ()
                    jfor17 := false
                    if !(JR.truth (<- JR.le l_i l_cells)) then break
                    let mut l_lo : JV := (JR.asD (<- JR.cond l_vertical (do pure (<- JR.aget (<- JR.aget (<- JR.getField this "values") l_i) l_index)) (do pure (<- JR.aget (<- JR.aget (<- JR.getField this "values") l_index) l_i))))
                    let mut l_hi : JV := (JR.asD (<- JR.cond l_vertical (do pure (<- JR.aget (<- JR.aget (<- JR.getField this "values") l_i) (<- JR.add l_index (JV.int 1)))) (do pure (<- JR.aget (<- JR.aget (<- JR.getField this "values") (<- JR.add l_index (JV.int 1))) l_i))))
                    let mut l_value : JV := (JR.asD (<- JR.add l_lo (<- JR.mul ((<- JR.sub l_hi l_lo)) l_fraction)))
                    let mut l_inside : JV := (<- JR.ne l_inverse ((<- JR.ge l_value (<- JR.getField this "threshold"))))
                    if JR.truth (<- JR.cor (<- JR.ne l_inside l_wasInside) (do pure ((<- JR.cand l_inside (do pure (<- JR.eq l_i l_cells)))))) then
                        let mut l_edge : JV := (JR.asI (JV.int 0))
                        if JR.truth (<- JR.cand l_inside (do pure l_wasInside)) then
                            l_edge := (JR.asI l_across)
                            pure ()
                        else
                            if JR.truth (<- JR.eq l_i (JV.int 0)) then
                                l_edge := (JR.asI (JV.int 0))
                                pure ()
                            else
                                l_edge := (JR.asI (<- JR.callStatic "Math" "min_2" #[l_across, (JR.toI (<- JR.callStatic "Math" "round_1" #[(<- JR.mul ((<- JR.add (JR.toD (<- JR.sub l_i (JV.int 1))) (<- JR.div ((<- JR.sub (<- JR.getField this "threshold") l_previous)) ((<- JR.sub l_value l_previous))))) l_step)]))]))
                                pure ()
                        if JR.truth (<- JR.cand l_inside (do pure (JR.not l_wasInside))) then
                            l_start := (JR.asI l_edge)
                            pure ()
                        l_wasInside := l_inside
                        if JR.truth (<- JR.cor (JR.not l_inside) (do pure (<- JR.eq l_i l_cells))) then
                            if JR.truth (<- JR.gt (<- JR.add l_size (JV.int 4)) (<- JR.alen l_result)) then
                                l_result := (<- JR.callStatic "Arrays" "copyOf_2" #[l_result, (<- JR.mul (<- JR.alen l_result) (JV.int 2))])
                                pure ()
                            let mut l_end : JV := (JR.asI (<- JR.cond l_inside (do pure l_across) (do pure l_edge)))
                            let mut l_thickness : JV := (JR.asI (<- JR.callStatic "Math" "min_2" #[(JV.int 2), (<- JR.sub l_along l_offset)]))
                            if JR.truth (<- JR.eq l_end l_start) then
                                l_previous := (JR.asD l_value)
                                continue
                            if JR.truth (<- JR.cand (<- JR.cand (<- JR.cand (<- JR.ge l_size (JV.int 4)) (do pure (<- JR.eq (<- JR.aget l_result (<- JR.add (<- JR.sub l_size (JV.int 4)) l_axis)) l_start))) (do pure (<- JR.eq (<- JR.aget l_result (<- JR.add (<- JR.sub l_size (JV.int 2)) l_axis)) (<- JR.sub l_end l_start)))) (do pure (<- JR.eq (<- JR.add (<- JR.aget l_result (<- JR.sub (<- JR.sub l_size (JV.int 3)) l_axis)) (<- JR.aget l_result (<- JR.sub (<- JR.sub l_size (JV.int 1)) l_axis))) l_offset))) then
                                JR.aset l_result (<- JR.sub (<- JR.sub l_size (JV.int 1)) l_axis) (JR.castLike (<- JR.aget l_result (<- JR.sub (<- JR.sub l_size (JV.int 1)) l_axis)) (<- JR.add (<- JR.aget l_result (<- JR.sub (<- JR.sub l_size (JV.int 1)) l_axis)) l_thickness))
                                l_previous := (JR.asD l_value)
                                continue
                            let jtemp1 : JV := l_size
                            l_size := (JR.inc jtemp1)
                            JR.aset l_result jtemp1 (JR.asI (<- JR.cond l_vertical (do pure l_offset) (do pure l_start)))
                            let jtemp2 : JV := l_size
                            l_size := (JR.inc jtemp2)
                            JR.aset l_result jtemp2 (JR.asI (<- JR.cond l_vertical (do pure l_start) (do pure l_offset)))
                            let jtemp3 : JV := l_size
                            l_size := (JR.inc jtemp3)
                            JR.aset l_result jtemp3 (JR.asI (<- JR.cond l_vertical (do pure l_thickness) (do pure (<- JR.sub l_end l_start))))
                            let jtemp4 : JV := l_size
                            l_size := (JR.inc jtemp4)
                            JR.aset l_result jtemp4 (JR.asI (<- JR.cond l_vertical (do pure (<- JR.sub l_end l_start)) (do pure l_thickness)))
                            pure ()
                        pure ()
                    l_previous := (JR.asD l_value)
                    pure ()
                pure ()
            l_offset := (JR.castLike l_offset (<- JR.add l_offset (JV.int 2)))
            pure ()
        pure ()
    return (<- JR.callStatic "Arrays" "copyOf_2" #[l_result, l_size])


def m_draw_0 (this : JV) (jargs : Array JV) : JM JV := do
    if JR.truth (<- JR.getField this "dirty") then
        JR.setField this "runs" (<- JR.call this "spans_1" #[(JV.bool false)])
        if JR.truth (<- JR.gt (<- JR.alen (<- JR.getField this "pixels")) (JV.int 0)) then
            let _ := (<- JR.callStatic "Arrays" "fill_2" #[(<- JR.getField this "pixels"), (JV.int 0)])
            JR.setField this "firstRow" (JR.asI (<- JR.getField this "height"))
            JR.setField this "lastRow" (JR.asI (JV.int 0))
            if true then
                let mut l_i : JV := (JR.asI (JV.int 0))
                repeat
                    if !(JR.truth (<- JR.lt l_i (<- JR.alen (<- JR.getField this "runs")))) then break
                    let mut l_top : JV := (JR.asI (<- JR.aget (<- JR.getField this "runs") (<- JR.add l_i (JV.int 1))))
                    let mut l_bottom : JV := (JR.asI (<- JR.add l_top (<- JR.aget (<- JR.getField this "runs") (<- JR.add l_i (JV.int 3)))))
                    JR.setField this "firstRow" (JR.asI (<- JR.callStatic "Math" "min_2" #[(<- JR.getField this "firstRow"), l_top]))
                    JR.setField this "lastRow" (JR.asI (<- JR.callStatic "Math" "max_2" #[(<- JR.getField this "lastRow"), l_bottom]))
                    if true then
                        let mut l_y : JV := (JR.asI l_top)
                        repeat
                            if !(JR.truth (<- JR.lt l_y l_bottom)) then break
                            let mut l_start : JV := (JR.asI (<- JR.add (<- JR.mul (<- JR.getField this "width") l_y) (<- JR.aget (<- JR.getField this "runs") l_i)))
                            let _ := (<- JR.callStatic "Arrays" "fill_4" #[(<- JR.getField this "pixels"), l_start, (<- JR.add l_start (<- JR.aget (<- JR.getField this "runs") (<- JR.add l_i (JV.int 2)))), (<- JR.getField this "fill")])
                            l_y := (JR.inc l_y)
                            pure ()
                        pure ()
                    l_i := (JR.castLike l_i (<- JR.add l_i (JV.int 4)))
                    pure ()
                pure ()
            pure ()
        JR.setField this "dirty" (JV.bool false)
        pure ()
    pure JV.null


def m_updateHitboxes_0 (this : JV) (jargs : Array JV) : JM JV := do
    if JR.truth (<- JR.getField this "hitboxesDirty") then
        JR.setField this "bounds" (<- JR.call this "spans_1" #[(JV.bool true)])
        JR.setField this "hitboxesDirty" (JV.bool false)
        pure ()
    pure JV.null


def m_hitboxes_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "bounds")


def m_paintFill_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_graphics : JV := (JR.arg jargs 0)
    if JR.truth (<- JR.gt (<- JR.getField this "lastRow") (<- JR.getField this "firstRow")) then
        let _ := (<- JR.call l_graphics "drawRGB_8" #[(<- JR.getField this "pixels"), (<- JR.mul (<- JR.getField this "firstRow") (<- JR.getField this "width")), (<- JR.getField this "width"), (JV.int 0), (<- JR.getField this "firstRow"), (<- JR.getField this "width"), (<- JR.sub (<- JR.getField this "lastRow") (<- JR.getField this "firstRow")), (JV.bool true)])
        pure ()
    pure JV.null


def m_paint_4 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_graphics : JV := (JR.arg jargs 0)
    let mut l_image : JV := (JR.arg jargs 1)
    let mut l_x : JV := (JR.asI (JR.arg jargs 2))
    let mut l_y : JV := (JR.asI (JR.arg jargs 3))
    let mut l_spans : JV := (<- JR.getField this "runs")
    if true then
        let mut l_i : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_i (<- JR.alen l_spans))) then break
            let _ := (<- JR.call l_image "region_7" #[l_graphics, l_x, l_y, (<- JR.aget l_spans l_i), (<- JR.aget l_spans (<- JR.add l_i (JV.int 1))), (<- JR.aget l_spans (<- JR.add l_i (JV.int 2))), (<- JR.aget l_spans (<- JR.add l_i (JV.int 3)))])
            l_i := (JR.castLike l_i (<- JR.add l_i (JV.int 4)))
            pure ()
        pure ()
    pure JV.null


def jinit_4 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_width : JV := (JR.asI (JR.arg jargs 0))
    let mut l_height : JV := (JR.asI (JR.arg jargs 1))
    let mut l_cellWidth : JV := (JR.asI (JR.arg jargs 2))
    let mut l_cellHeight : JV := (JR.asI (JR.arg jargs 3))
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    JR.setField this "width" (JR.asI l_width)
    JR.setField this "height" (JR.asI l_height)
    JR.setField this "cellWidth" (JR.asD (<- JR.callStatic "Math" "max_2" #[(JV.int 1), l_cellWidth]))
    JR.setField this "cellHeight" (JR.asD (<- JR.callStatic "Math" "max_2" #[(JV.int 1), l_cellHeight]))
    JR.setField this "values" (<- JR.newArray "D" 2 #[(<- JR.add (JV.int 1) (JR.toI (<- JR.callStatic "Math" "ceil_1" #[(<- JR.div (JR.toD l_height) (<- JR.getField this "cellHeight"))]))), (<- JR.add (JV.int 1) (JR.toI (<- JR.callStatic "Math" "ceil_1" #[(<- JR.div (JR.toD l_width) (<- JR.getField this "cellWidth"))])))])
    pure this

initialize JR.registerClass {
    name := "GDMarchingField",
    javaName := "org.allbinary.game.layer.GDMarchingField",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("cellWidth", (JV.double 0.0)), ("cellHeight", (JV.double 0.0)), ("threshold", (JV.double 0.0)), ("outside", (JV.bool false)), ("interpolated", (JV.bool false)), ("territoryBorder", (JV.double 0.0)), ("values", JV.null), ("width", (JV.int 0)), ("height", (JV.int 0)), ("runs", JV.null), ("bounds", JV.null), ("dirty", (JV.bool false)), ("hitboxesDirty", (JV.bool false)), ("pixels", JV.null), ("fill", (JV.int 0)), ("firstRow", (JV.int 0)), ("lastRow", (JV.int 0)), ("floodQueue", JV.null)],
    statics := #[("EMPTY", JV.null)],
    methods := #[
        ("setFill_4", #["int", "int", "int", "int"], false, m_setFill_4), 
        ("fillOpacity_0", #[], false, m_fillOpacity_0), 
        ("setFillColor_1", #["int"], false, m_setFillColor_1), 
        ("setFillOpacity_1", #["int"], false, m_setFillOpacity_1), 
        ("threshold_0", #[], false, m_threshold_0), 
        ("cellWidth_0", #[], false, m_cellWidth_0), 
        ("cellHeight_0", #[], false, m_cellHeight_0), 
        ("fillOutside_0", #[], false, m_fillOutside_0), 
        ("setInterpolated_1", #["boolean"], false, m_setInterpolated_1), 
        ("setThreshold_1", #["double"], false, m_setThreshold_1), 
        ("setFillOutside_1", #["boolean"], false, m_setFillOutside_1), 
        ("setCellSize_2", #["double", "double"], false, m_setCellSize_2), 
        ("valueAt_2", #["double", "double"], false, m_valueAt_2), 
        ("contains_2", #["double", "double"], false, m_contains_2), 
        ("initializeTerritory_1", #["double"], false, m_initializeTerritory_1), 
        ("completion_0", #[], false, m_completion_0), 
        ("visit_6", #["int", "int", "double", "double", "boolean", "int"], false, m_visit_6), 
        ("flood_6", #["double", "double", "double", "double", "double", "boolean"], false, m_flood_6), 
        ("width_0", #[], false, m_width_0), 
        ("height_0", #[], false, m_height_0), 
        ("columns_0", #[], false, m_columns_0), 
        ("rows_0", #[], false, m_rows_0), 
        ("setGridValue_3", #["int", "int", "double"], false, m_setGridValue_3), 
        ("transform_2", #["double", "double"], false, m_transform_2), 
        ("clamp_2", #["double", "double"], false, m_clamp_2), 
        ("combine_3", #["double", "double", "String"], true, m_combine_3), 
        ("hill_7", #["double", "double", "double", "double", "double", "double", "String"], false, m_hill_7), 
        ("normal_3", #["double", "double", "int"], false, m_normal_3), 
        ("merge_2", #["GDMarchingField", "String"], false, m_merge_2), 
        ("clear_0", #[], false, m_clear_0), 
        ("stroke_7", #["double", "double", "double", "double", "double", "double", "boolean"], false, m_stroke_7), 
        ("stroke_8", #["double", "double", "double", "double", "double", "double", "boolean", "boolean"], false, m_stroke_8), 
        ("spans_1", #["boolean"], false, m_spans_1), 
        ("draw_0", #[], false, m_draw_0), 
        ("updateHitboxes_0", #[], false, m_updateHitboxes_0), 
        ("hitboxes_0", #[], false, m_hitboxes_0), 
        ("paintFill_1", #["Graphics"], false, m_paintFill_1), 
        ("paint_4", #["Graphics", "GDWorldImage", "int", "int"], false, m_paint_4), 
        ("jinit_4", #["int", "int", "int", "int"], false, jinit_4)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GDMarchingField


