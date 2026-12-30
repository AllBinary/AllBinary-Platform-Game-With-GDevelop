-- Generated Code Do Not Modify
-- package org.allbinary.game.layer
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_GDMutableGrid

def jfields (this : JV) : JM JV := do
    JR.setField this "ids" (<- JR.newArray "I" 1 #[(JV.int 0)])
    JR.setField this "source" (<- JR.newArray "I" 1 #[(JV.int 0)])
    JR.setField this "picture" (<- JR.newArray "I" 1 #[(JV.int 0)])
    JR.setField this "solid" (<- JR.newArray "Z" 1 #[(JV.int 0)])
    JR.setField this "bounds" (<- JR.newArray "I" 1 #[(JV.int 0)])
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "GDMutableGrid" "EMPTY" (<- JR.new "GDMutableGrid" #[])
    pure JV.null


def m_copyCell_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_at : JV := (JR.asI (JR.arg jargs 0))
    let mut l_id : JV := (JR.asI (<- JR.aget (<- JR.getField this "ids") l_at))
    let mut l_across : JV := (JR.asI (<- JR.div (<- JR.getField this "stride") (<- JR.getField this "size")))
    let mut l_from : JV := (JR.asI (<- JR.mul ((<- JR.add (<- JR.mul (<- JR.div l_id l_across) (<- JR.getField this "stride")) (<- JR.rem l_id l_across))) (<- JR.getField this "size")))
    let mut l_width : JV := (JR.asI (<- JR.mul (<- JR.getField this "columns") (<- JR.getField this "size")))
    let mut l_to : JV := (JR.asI (<- JR.mul ((<- JR.add (<- JR.mul (<- JR.div l_at (<- JR.getField this "columns")) l_width) (<- JR.rem l_at (<- JR.getField this "columns")))) (<- JR.getField this "size")))
    if true then
        let mut l_y : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_y (<- JR.getField this "size"))) then break
            if JR.truth (<- JR.lt l_id (JV.int 0)) then
                let _ := (<- JR.callStatic "Arrays" "fill_4" #[(<- JR.getField this "picture"), (<- JR.add l_to (<- JR.mul l_y l_width)), (<- JR.add (<- JR.add l_to (<- JR.mul l_y l_width)) (<- JR.getField this "size")), (JV.int 0)])
                pure ()
            else
                let _ := (<- JR.callStatic "System" "arraycopy_5" #[(<- JR.getField this "source"), (<- JR.add l_from (<- JR.mul l_y (<- JR.getField this "stride"))), (<- JR.getField this "picture"), (<- JR.add l_to (<- JR.mul l_y l_width)), (<- JR.getField this "size")])
                pure ()
            l_y := (JR.inc l_y)
            pure ()
        pure ()
    pure JV.null


def m_rebuild_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_map : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.aget (<- JR.getField l_map "worldImage") (JV.int 0)) "setFrame_1" #[(<- JR.getField this "picture")])
    let mut l_rectangles : JV := (<- JR.newArray "I" 1 #[(<- JR.mul (<- JR.alen (<- JR.getField this "ids")) (JV.int 4))])
    let mut l_used : JV := (JR.asI (JV.int 0))
    if true then
        let mut l_i : JV := (JR.asI (JV.int 0))
        let mut jfor2 := true
        repeat
            if !jfor2 then
                l_i := (JR.inc l_i)
                pure ()
            jfor2 := false
            if !(JR.truth (<- JR.lt l_i (<- JR.alen (<- JR.getField this "ids")))) then break
            let mut l_id : JV := (JR.asI (<- JR.aget (<- JR.getField this "ids") l_i))
            if JR.truth (<- JR.cor (<- JR.lt l_id (JV.int 0)) (do pure (JR.not (<- JR.aget (<- JR.getField this "solid") l_id)))) then
                continue
            let mut l_x : JV := (JR.asI (<- JR.rem l_i (<- JR.getField this "columns")))
            let mut l_y : JV := (JR.asI (<- JR.div l_i (<- JR.getField this "columns")))
            let mut l_left : JV := (JR.asI (<- JR.div (<- JR.mul l_x (<- JR.getField (<- JR.getField l_map "gdObject") "width")) (<- JR.getField this "columns")))
            let mut l_top : JV := (JR.asI (<- JR.div (<- JR.mul l_y (<- JR.getField (<- JR.getField l_map "gdObject") "height")) (<- JR.getField this "rows")))
            let jtemp2 : JV := l_used
            l_used := (JR.inc jtemp2)
            JR.aset l_rectangles jtemp2 (JR.asI l_left)
            let jtemp3 : JV := l_used
            l_used := (JR.inc jtemp3)
            JR.aset l_rectangles jtemp3 (JR.asI l_top)
            let jtemp4 : JV := l_used
            l_used := (JR.inc jtemp4)
            JR.aset l_rectangles jtemp4 (JR.asI (<- JR.sub (<- JR.div (<- JR.mul ((<- JR.add l_x (JV.int 1))) (<- JR.getField (<- JR.getField l_map "gdObject") "width")) (<- JR.getField this "columns")) l_left))
            let jtemp5 : JV := l_used
            l_used := (JR.inc jtemp5)
            JR.aset l_rectangles jtemp5 (JR.asI (<- JR.sub (<- JR.div (<- JR.mul ((<- JR.add l_y (JV.int 1))) (<- JR.getField (<- JR.getField l_map "gdObject") "height")) (<- JR.getField this "rows")) l_top))
            pure ()
        pure ()
    JR.setField this "bounds" (<- JR.callStatic "Arrays" "copyOf_2" #[l_rectangles, l_used])
    JR.setField l_map "tileSurfaces" (<- JR.callStatic "Arrays" "copyOf_2" #[(<- JR.getField this "bounds"), (<- JR.alen (<- JR.getField this "bounds"))])
    if true then
        let mut l_r : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_r l_used)) then break
            JR.aset (<- JR.getField l_map "tileSurfaces") (<- JR.add l_r (JV.int 2)) (JR.castLike (<- JR.aget (<- JR.getField l_map "tileSurfaces") (<- JR.add l_r (JV.int 2))) (<- JR.add (<- JR.aget (<- JR.getField l_map "tileSurfaces") (<- JR.add l_r (JV.int 2))) (<- JR.aget (<- JR.getField l_map "tileSurfaces") l_r)))
            JR.aset (<- JR.getField l_map "tileSurfaces") (<- JR.add l_r (JV.int 3)) (JR.castLike (<- JR.aget (<- JR.getField l_map "tileSurfaces") (<- JR.add l_r (JV.int 3))) (<- JR.add (<- JR.aget (<- JR.getField l_map "tileSurfaces") (<- JR.add l_r (JV.int 3))) (<- JR.aget (<- JR.getField l_map "tileSurfaces") (<- JR.add l_r (JV.int 1)))))
            l_r := (JR.castLike l_r (<- JR.add l_r (JV.int 4)))
            pure ()
        pure ()
    pure JV.null


def m_at_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_map : JV := (JR.arg jargs 0)
    let mut l_cursor : JV := (JR.arg jargs 1)
    let mut l_x : JV := (JR.asI (<- JR.sub (<- JR.call (<- JR.getField l_cursor "gdObject") "CenterX_0" #[]) (<- JR.call (<- JR.getField l_map "gdObject") "X_0" #[])))
    let mut l_y : JV := (JR.asI (<- JR.sub (<- JR.call (<- JR.getField l_cursor "gdObject") "CenterY_0" #[]) (<- JR.call (<- JR.getField l_map "gdObject") "Y_0" #[])))
    if JR.truth (<- JR.cor (<- JR.cor (<- JR.cor (<- JR.lt l_x (JV.int 0)) (do pure (<- JR.lt l_y (JV.int 0)))) (do pure (<- JR.ge l_x (<- JR.getField (<- JR.getField l_map "gdObject") "width")))) (do pure (<- JR.ge l_y (<- JR.getField (<- JR.getField l_map "gdObject") "height")))) then
        return (JR.asI (JV.int (-1)))
    return (JR.asI (<- JR.add (<- JR.mul ((<- JR.div (<- JR.mul l_y (<- JR.getField this "rows")) (<- JR.getField (<- JR.getField l_map "gdObject") "height"))) (<- JR.getField this "columns")) (<- JR.div (<- JR.mul l_x (<- JR.getField this "columns")) (<- JR.getField (<- JR.getField l_map "gdObject") "width"))))


def m_id_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_cell : JV := (JR.asI (JR.arg jargs 0))
    return (JR.asI (<- JR.cond (<- JR.cor (<- JR.lt l_cell (JV.int 0)) (do pure (<- JR.ge l_cell (<- JR.alen (<- JR.getField this "ids"))))) (do pure (JV.int (-1))) (do pure (<- JR.aget (<- JR.getField this "ids") l_cell))))


def m_set_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_map : JV := (JR.arg jargs 0)
    let mut l_cell : JV := (JR.asI (JR.arg jargs 1))
    let mut l_value : JV := (JR.asI (JR.arg jargs 2))
    if JR.truth (<- JR.cor (<- JR.cor (<- JR.cor (<- JR.cor (<- JR.lt l_cell (JV.int 0)) (do pure (<- JR.ge l_cell (<- JR.alen (<- JR.getField this "ids"))))) (do pure (<- JR.lt l_value (JV.int (-1))))) (do pure (<- JR.ge l_value (<- JR.alen (<- JR.getField this "solid"))))) (do pure (<- JR.eq (<- JR.aget (<- JR.getField this "ids") l_cell) l_value))) then
        return JV.null
    JR.aset (<- JR.getField this "ids") l_cell (JR.asI l_value)
    let _ := (<- JR.call this "copyCell_1" #[l_cell])
    let _ := (<- JR.call this "rebuild_1" #[l_map])
    pure JV.null


def m_snap_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_map : JV := (JR.arg jargs 0)
    let mut l_cursor : JV := (JR.arg jargs 1)
    let mut l_cell : JV := (JR.asI (JR.arg jargs 2))
    if JR.truth (<- JR.lt l_cell (JV.int 0)) then
        return JV.null
    let mut l_x : JV := (JR.asI (<- JR.add (<- JR.call (<- JR.getField l_map "gdObject") "X_0" #[]) (<- JR.div (<- JR.mul ((<- JR.add (<- JR.mul (JV.int 2) ((<- JR.rem l_cell (<- JR.getField this "columns")))) (JV.int 1))) (<- JR.getField (<- JR.getField l_map "gdObject") "width")) ((<- JR.mul (JV.int 2) (<- JR.getField this "columns"))))))
    let mut l_y : JV := (JR.asI (<- JR.add (<- JR.call (<- JR.getField l_map "gdObject") "Y_0" #[]) (<- JR.div (<- JR.mul ((<- JR.add (<- JR.mul (JV.int 2) ((<- JR.div l_cell (<- JR.getField this "columns")))) (JV.int 1))) (<- JR.getField (<- JR.getField l_map "gdObject") "height")) ((<- JR.mul (JV.int 2) (<- JR.getField this "rows"))))))
    let _ := (<- JR.call l_cursor "setPosition_3" #[(<- JR.sub l_x (<- JR.div (<- JR.getField (<- JR.getField l_cursor "gdObject") "width") (JV.int 2))), (<- JR.sub l_y (<- JR.div (<- JR.getField (<- JR.getField l_cursor "gdObject") "height") (JV.int 2))), (<- JR.call l_cursor "getZP_0" #[])])
    let _ := (<- JR.call l_cursor "updateGDObject_1" #[(JV.int 0)])
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this


def jinit_7 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_map : JV := (JR.arg jargs 0)
    let mut l_resource : JV := (JR.arg jargs 1)
    let mut l_columns : JV := (JR.asI (JR.arg jargs 2))
    let mut l_rows : JV := (JR.asI (JR.arg jargs 3))
    let mut l_size : JV := (JR.asI (JR.arg jargs 4))
    let mut l_cells : JV := (JR.arg jargs 5)
    let mut l_collision : JV := (JR.arg jargs 6)
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    JR.setField this "columns" (JR.asI l_columns)
    JR.setField this "rows" (JR.asI l_rows)
    JR.setField this "size" (JR.asI l_size)
    let mut l_image : JV := (<- JR.callStatic "GDWorldImage" "load_1" #[l_resource])
    JR.setField this "stride" (JR.asI (<- JR.call l_image "getWidth_0" #[]))
    JR.setField this "source" (<- JR.newArray "I" 1 #[(<- JR.mul (<- JR.getField this "stride") (<- JR.call l_image "getHeight_0" #[]))])
    let _ := (<- JR.call l_image "getRGB_7" #[(<- JR.getField this "source"), (JV.int 0), (<- JR.getField this "stride"), (JV.int 0), (JV.int 0), (<- JR.getField this "stride"), (<- JR.call l_image "getHeight_0" #[])])
    JR.setField this "solid" (<- JR.newArray "Z" 1 #[(<- JR.mul (<- JR.div (<- JR.getField this "stride") l_size) ((<- JR.div (<- JR.call l_image "getHeight_0" #[]) l_size)))])
    for jeach0 in (<- JR.elements (<- JR.call l_collision "split_1" #[(JV.str ",")])) do
        let mut l_token : JV := jeach0
        if JR.truth (JR.not (<- JR.call (<- JR.call l_token "trim_0" #[]) "isEmpty_0" #[])) then
            JR.aset (<- JR.getField this "solid") (<- JR.callStatic "Integer" "parseInt_1" #[(<- JR.call l_token "trim_0" #[])]) (JV.bool true)
            pure ()
        pure ()
    JR.setField this "picture" (<- JR.newArray "I" 1 #[(<- JR.mul (<- JR.mul (<- JR.mul l_columns l_rows) l_size) l_size)])
    let mut l_tokens : JV := (<- JR.call l_cells "split_1" #[(JV.str ",")])
    if JR.truth (<- JR.ne (<- JR.alen l_tokens) (<- JR.mul l_columns l_rows)) then
        throw (<- JR.new "IllegalArgumentException" #[(JV.str "Bad grid length")])
    JR.setField this "ids" (<- JR.newArray "I" 1 #[(<- JR.alen l_tokens)])
    if true then
        let mut l_i : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_i (<- JR.alen (<- JR.getField this "ids")))) then break
            JR.aset (<- JR.getField this "ids") l_i (JR.asI (<- JR.callStatic "Integer" "parseInt_1" #[(<- JR.aget l_tokens l_i)]))
            let _ := (<- JR.call this "copyCell_1" #[l_i])
            l_i := (JR.inc l_i)
            pure ()
        pure ()
    let _ := (<- JR.call this "rebuild_1" #[l_map])
    pure this

initialize JR.registerClass {
    name := "GDMutableGrid",
    javaName := "org.allbinary.game.layer.GDMutableGrid",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("columns", (JV.int 0)), ("rows", (JV.int 0)), ("size", (JV.int 0)), ("stride", (JV.int 0)), ("ids", JV.null), ("source", JV.null), ("picture", JV.null), ("solid", JV.null), ("bounds", JV.null)],
    statics := #[("EMPTY", JV.null)],
    methods := #[
        ("copyCell_1", #["int"], false, m_copyCell_1), 
        ("rebuild_1", #["GDGameLayer"], false, m_rebuild_1), 
        ("at_2", #["GDGameLayer", "GDGameLayer"], false, m_at_2), 
        ("id_1", #["int"], false, m_id_1), 
        ("set_3", #["GDGameLayer", "int", "int"], false, m_set_3), 
        ("snap_3", #["GDGameLayer", "GDGameLayer", "int"], false, m_snap_3), 
        ("jinit_0", #[], false, jinit_0), 
        ("jinit_7", #["GDGameLayer", "String", "int", "int", "int", "String", "String"], false, jinit_7)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GDMutableGrid


