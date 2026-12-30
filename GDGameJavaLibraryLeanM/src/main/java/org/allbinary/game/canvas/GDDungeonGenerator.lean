-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_GDDungeonGenerator

def jfields (this : JV) : JM JV := do
    JR.setField this "rooms" (<- JR.new "ArrayList" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_range_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_min : JV := (JR.asI (JR.arg jargs 0))
    let mut l_max : JV := (JR.asI (JR.arg jargs 1))
    return (JR.asI (<- JR.add l_min (<- JR.call (<- JR.getField this "random") "nextInt_1" #[(<- JR.callStatic "Math" "max_2" #[(JV.int 1), (<- JR.add (<- JR.sub l_max l_min) (JV.int 1))])])))


def m_free_4 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_x : JV := (JR.asI (JR.arg jargs 0))
    let mut l_y : JV := (JR.asI (JR.arg jargs 1))
    let mut l_w : JV := (JR.asI (JR.arg jargs 2))
    let mut l_h : JV := (JR.asI (JR.arg jargs 3))
    if true then
        let mut l_row : JV := (JR.asI (<- JR.sub l_y (JV.int 1)))
        repeat
            if !(JR.truth (<- JR.le l_row (<- JR.add l_y l_h))) then break
            if true then
                let mut l_col : JV := (JR.asI (<- JR.sub l_x (JV.int 1)))
                repeat
                    if !(JR.truth (<- JR.le l_col (<- JR.add l_x l_w))) then break
                    if JR.truth (<- JR.ne (<- JR.aget (<- JR.getField this "tiles") (<- JR.add (<- JR.mul l_row (<- JR.getField this "width")) l_col)) (JV.int 0)) then
                        return (JV.bool false)
                    l_col := (JR.inc l_col)
                    pure ()
                pure ()
            l_row := (JR.inc l_row)
            pure ()
        pure ()
    return (JV.bool true)


def m_rooms_9 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_count : JV := (JR.asI (JR.arg jargs 0))
    let mut l_minW : JV := (JR.asI (JR.arg jargs 1))
    let mut l_maxW : JV := (JR.asI (JR.arg jargs 2))
    let mut l_minH : JV := (JR.asI (JR.arg jargs 3))
    let mut l_maxH : JV := (JR.asI (JR.arg jargs 4))
    let mut l_attempts : JV := (JR.asI (JR.arg jargs 5))
    let mut l_thickness : JV := (JR.asI (JR.arg jargs 6))
    let mut l_loop : JV := (JR.arg jargs 7)
    let mut l_extra : JV := (JR.asI (JR.arg jargs 8))
    if JR.truth (<- JR.cor (<- JR.gt l_minW (<- JR.sub (<- JR.getField this "width") (JV.int 2))) (do pure (<- JR.gt l_minH (<- JR.sub (<- JR.getField this "height") (JV.int 2))))) then
        return JV.null
    if true then
        let mut l_attempt : JV := (JR.asI (JV.int 0))
        let mut jfor2 := true
        repeat
            if !jfor2 then
                l_attempt := (JR.inc l_attempt)
                pure ()
            jfor2 := false
            if !(JR.truth (<- JR.cand (<- JR.lt l_attempt l_attempts) (do pure (<- JR.lt (<- JR.call (<- JR.getField this "rooms") "size_0" #[]) l_count)))) then break
            let mut l_w : JV := (JR.asI (<- JR.call this "range_2" #[(<- JR.callStatic "Math" "max_2" #[(JV.int 1), l_minW]), (<- JR.callStatic "Math" "min_2" #[(<- JR.sub (<- JR.getField this "width") (JV.int 2)), l_maxW])]))
            let mut l_h : JV := (JR.asI (<- JR.call this "range_2" #[(<- JR.callStatic "Math" "max_2" #[(JV.int 1), l_minH]), (<- JR.callStatic "Math" "min_2" #[(<- JR.sub (<- JR.getField this "height") (JV.int 2)), l_maxH])]))
            let mut l_x : JV := (JR.asI (<- JR.call this "range_2" #[(JV.int 1), (<- JR.sub (<- JR.sub (<- JR.getField this "width") l_w) (JV.int 1))]))
            let mut l_y : JV := (JR.asI (<- JR.call this "range_2" #[(JV.int 1), (<- JR.sub (<- JR.sub (<- JR.getField this "height") l_h) (JV.int 1))]))
            if JR.truth (JR.not (<- JR.call this "free_4" #[l_x, l_y, l_w, l_h])) then
                continue
            let _ := (<- JR.call (<- JR.getField this "rooms") "add_1" #[(<- JR.arrayOf "I" #[l_x, l_y, l_w, l_h])])
            if true then
                let mut l_row : JV := (JR.asI l_y)
                repeat
                    if !(JR.truth (<- JR.lt l_row (<- JR.add l_y l_h))) then break
                    if true then
                        let mut l_col : JV := (JR.asI l_x)
                        repeat
                            if !(JR.truth (<- JR.lt l_col (<- JR.add l_x l_w))) then break
                            JR.aset (<- JR.getField this "tiles") (<- JR.add (<- JR.mul l_row (<- JR.getField this "width")) l_col) (JR.asI (<- JR.call (<- JR.getField this "rooms") "size_0" #[]))
                            l_col := (JR.inc l_col)
                            pure ()
                        pure ()
                    l_row := (JR.inc l_row)
                    pure ()
                pure ()
            pure ()
        pure ()
    let mut l_size : JV := (JR.asI (<- JR.call (<- JR.getField this "rooms") "size_0" #[]))
    if JR.truth (<- JR.lt l_size (JV.int 2)) then
        return JV.null
    if true then
        let mut l_i : JV := (JR.asI (JV.int 1))
        repeat
            if !(JR.truth (<- JR.lt l_i l_size)) then break
            let _ := (<- JR.call this "join_3" #[(<- JR.sub l_i (JV.int 1)), l_i, l_thickness])
            l_i := (JR.inc l_i)
            pure ()
        pure ()
    if JR.truth (<- JR.cand l_loop (do pure (<- JR.gt l_size (JV.int 2)))) then
        let _ := (<- JR.call this "join_3" #[(<- JR.sub l_size (JV.int 1)), (JV.int 0), l_thickness])
        pure ()
    if true then
        let mut l_i : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_i l_extra)) then break
            let mut l_start : JV := (JR.asI (<- JR.call (<- JR.getField this "random") "nextInt_1" #[l_size]))
            let _ := (<- JR.call this "join_3" #[l_start, (<- JR.rem ((<- JR.add l_start (<- JR.call this "range_2" #[(JV.int 1), (<- JR.sub l_size (JV.int 1))]))) l_size), l_thickness])
            l_i := (JR.inc l_i)
            pure ()
        pure ()
    pure JV.null


def m_join_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_from : JV := (JR.asI (JR.arg jargs 0))
    let mut l_to : JV := (JR.asI (JR.arg jargs 1))
    let mut l_thickness : JV := (JR.asI (JR.arg jargs 2))
    let mut l_a : JV := (<- JR.call (<- JR.getField this "rooms") "get_1" #[l_from])
    let mut l_b : JV := (<- JR.call (<- JR.getField this "rooms") "get_1" #[l_to])
    let mut l_x : JV := (JR.asI (<- JR.add (<- JR.aget l_a (JV.int 0)) (<- JR.div (<- JR.aget l_a (JV.int 2)) (JV.int 2))))
    let mut l_y : JV := (JR.asI (<- JR.add (<- JR.aget l_a (JV.int 1)) (<- JR.div (<- JR.aget l_a (JV.int 3)) (JV.int 2))))
    let mut l_targetX : JV := (JR.asI (<- JR.add (<- JR.aget l_b (JV.int 0)) (<- JR.div (<- JR.aget l_b (JV.int 2)) (JV.int 2))))
    let mut l_targetY : JV := (JR.asI (<- JR.add (<- JR.aget l_b (JV.int 1)) (<- JR.div (<- JR.aget l_b (JV.int 3)) (JV.int 2))))
    let mut l_horizontal : JV := (<- JR.call (<- JR.getField this "random") "nextBoolean_0" #[])
    let mut l_size : JV := (JR.asI (<- JR.callStatic "Math" "max_2" #[(JV.int 1), (<- JR.callStatic "Math" "min_2" #[l_thickness, (<- JR.callStatic "Math" "min_2" #[(<- JR.getField this "width"), (<- JR.getField this "height")])])]))
    repeat
        if !(JR.truth (<- JR.cor (<- JR.ne l_x l_targetX) (do pure (<- JR.ne l_y l_targetY)))) then break
        if JR.truth (<- JR.cand (<- JR.ne l_x l_targetX) (do pure ((<- JR.cor l_horizontal (do pure (<- JR.eq l_y l_targetY)))))) then
            l_x := (JR.castLike l_x (<- JR.add l_x (<- JR.cond (<- JR.lt l_x l_targetX) (do pure (JV.int 1)) (do pure (JV.int (-1))))))
            pure ()
        else
            l_y := (JR.castLike l_y (<- JR.add l_y (<- JR.cond (<- JR.lt l_y l_targetY) (do pure (JV.int 1)) (do pure (JV.int (-1))))))
            pure ()
        if true then
            let mut l_row : JV := (JR.asI (<- JR.callStatic "Math" "max_2" #[(JV.int 1), (<- JR.sub l_y (<- JR.div l_size (JV.int 2)))]))
            repeat
                if !(JR.truth (<- JR.lt l_row (<- JR.callStatic "Math" "min_2" #[(<- JR.sub (<- JR.getField this "height") (JV.int 1)), (<- JR.add l_y (<- JR.div ((<- JR.add l_size (JV.int 1))) (JV.int 2)))]))) then break
                if true then
                    let mut l_col : JV := (JR.asI (<- JR.callStatic "Math" "max_2" #[(JV.int 1), (<- JR.sub l_x (<- JR.div l_size (JV.int 2)))]))
                    repeat
                        if !(JR.truth (<- JR.lt l_col (<- JR.callStatic "Math" "min_2" #[(<- JR.sub (<- JR.getField this "width") (JV.int 1)), (<- JR.add l_x (<- JR.div ((<- JR.add l_size (JV.int 1))) (JV.int 2)))]))) then break
                        let mut l_cell : JV := (JR.asI (<- JR.add (<- JR.mul l_row (<- JR.getField this "width")) l_col))
                        if JR.truth (<- JR.eq (<- JR.aget (<- JR.getField this "tiles") l_cell) (JV.int 0)) then
                            JR.aset (<- JR.getField this "tiles") l_cell (JR.asI (<- JR.getStatic "GDDungeonGenerator" "CORRIDOR"))
                            pure ()
                        l_col := (JR.inc l_col)
                        pure ()
                    pure ()
                l_row := (JR.inc l_row)
                pure ()
            pure ()
        JR.setField this "steps" (JR.inc (<- JR.getField this "steps"))
        pure ()
    pure JV.null


def m_cave_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_fraction : JV := (JR.asD (JR.arg jargs 0))
    let mut l_brush : JV := (JR.asI (JR.arg jargs 1))
    let mut l_border : JV := (JR.asI (JR.arg jargs 2))
    let mut l_margin : JV := (JR.asI (<- JR.callStatic "Math" "max_2" #[(JV.int 1), l_border]))
    if JR.truth (<- JR.gt l_margin (<- JR.div ((<- JR.sub (<- JR.callStatic "Math" "min_2" #[(<- JR.getField this "width"), (<- JR.getField this "height")]) (JV.int 1))) (JV.int 2))) then
        return JV.null
    let mut l_target : JV := (JR.asI (<- JR.callStatic "Math" "min_2" #[(<- JR.mul ((<- JR.sub (<- JR.getField this "width") (<- JR.mul (JV.int 2) l_margin))) ((<- JR.sub (<- JR.getField this "height") (<- JR.mul (JV.int 2) l_margin)))), (JR.toI (<- JR.callStatic "Math" "round_1" #[(<- JR.mul (<- JR.callStatic "Math" "min_2" #[(JV.int 1), l_fraction]) (<- JR.alen (<- JR.getField this "tiles")))]))]))
    let mut l_frontier : JV := (<- JR.newArray "I" 1 #[(<- JR.alen (<- JR.getField this "tiles"))])
    let mut l_queued : JV := (<- JR.newArray "Z" 1 #[(<- JR.alen (<- JR.getField this "tiles"))])
    let mut l_center : JV := (JR.asI (<- JR.add (<- JR.mul (<- JR.div (<- JR.getField this "height") (JV.int 2)) (<- JR.getField this "width")) (<- JR.div (<- JR.getField this "width") (JV.int 2))))
    let mut l_head : JV := (JR.asI l_center)
    JR.aset l_frontier (JV.int 0) (JR.asI l_head)
    JR.aset l_queued l_head (JV.bool true)
    let mut l_active : JV := (JR.asI (JV.int 1))
    let mut l_carved : JV := (JR.asI (JV.int 0))
    let mut l_retraced : JV := (JR.asI (JV.int 0))
    let mut l_directions : JV := (<- JR.arrayOf "I" #[(JV.int 1), (JV.int (-1)), (<- JR.getField this "width"), (JR.neg (<- JR.getField this "width"))])
    let mut l_size : JV := (JR.asI (<- JR.callStatic "Math" "max_2" #[(JV.int 1), (<- JR.callStatic "Math" "min_2" #[l_brush, (<- JR.callStatic "Math" "min_2" #[(<- JR.getField this "width"), (<- JR.getField this "height")])])]))
    repeat
        if !(JR.truth (<- JR.cand (<- JR.lt l_carved l_target) (do pure (<- JR.gt l_active (JV.int 0))))) then break
        if JR.truth (<- JR.ge l_retraced (<- JR.mul l_size (JV.int 4))) then
            let mut l_index : JV := (JR.asI (<- JR.call (<- JR.getField this "random") "nextInt_1" #[l_active]))
            l_head := (JR.asI (<- JR.aget l_frontier l_index))
            let jtemp1 : JV := (JR.dec l_active)
            l_active := jtemp1
            JR.aset l_frontier l_index (JR.asI (<- JR.aget l_frontier jtemp1))
            if JR.truth (<- JR.ne (<- JR.aget (<- JR.getField this "tiles") l_head) (JV.int 0)) then
                continue
            JR.setField this "restarts" (JR.inc (<- JR.getField this "restarts"))
            pure ()
        let mut l_previous : JV := (JR.asI l_carved)
        let mut l_x : JV := (JR.asI (<- JR.rem l_head (<- JR.getField this "width")))
        let mut l_y : JV := (JR.asI (<- JR.div l_head (<- JR.getField this "width")))
        if true then
            let mut l_row : JV := (JR.asI (<- JR.callStatic "Math" "max_2" #[l_margin, (<- JR.sub l_y (<- JR.div l_size (JV.int 2)))]))
            repeat
                if !(JR.truth (<- JR.lt l_row (<- JR.callStatic "Math" "min_2" #[(<- JR.sub (<- JR.getField this "height") l_margin), (<- JR.add l_y (<- JR.div ((<- JR.add l_size (JV.int 1))) (JV.int 2)))]))) then break
                if true then
                    let mut l_col : JV := (JR.asI (<- JR.callStatic "Math" "max_2" #[l_margin, (<- JR.sub l_x (<- JR.div l_size (JV.int 2)))]))
                    let mut jfor10 := true
                    repeat
                        if !jfor10 then
                            l_col := (JR.inc l_col)
                            pure ()
                        jfor10 := false
                        if !(JR.truth (<- JR.lt l_col (<- JR.callStatic "Math" "min_2" #[(<- JR.sub (<- JR.getField this "width") l_margin), (<- JR.add l_x (<- JR.div ((<- JR.add l_size (JV.int 1))) (JV.int 2)))]))) then break
                        let mut l_cell : JV := (JR.asI (<- JR.add (<- JR.mul l_row (<- JR.getField this "width")) l_col))
                        if JR.truth (<- JR.ne (<- JR.aget (<- JR.getField this "tiles") l_cell) (JV.int 0)) then
                            continue
                        JR.aset (<- JR.getField this "tiles") l_cell (JR.asI (<- JR.getStatic "GDDungeonGenerator" "FLOOR"))
                        l_carved := (JR.inc l_carved)
                        for jeach0 in (<- JR.elements l_directions) do
                            let mut l_delta : JV := jeach0
                            let mut l_next : JV := (JR.asI (<- JR.add l_cell l_delta))
                            let mut l_nx : JV := (JR.asI (<- JR.rem l_next (<- JR.getField this "width")))
                            let mut l_ny : JV := (JR.asI (<- JR.div l_next (<- JR.getField this "width")))
                            if JR.truth (<- JR.cand (<- JR.cand (<- JR.cand (<- JR.cand (<- JR.cand (JR.not (<- JR.aget l_queued l_next)) (do pure (<- JR.eq (<- JR.aget (<- JR.getField this "tiles") l_next) (JV.int 0)))) (do pure (<- JR.ge l_nx l_margin))) (do pure (<- JR.lt l_nx (<- JR.sub (<- JR.getField this "width") l_margin)))) (do pure (<- JR.ge l_ny l_margin))) (do pure (<- JR.lt l_ny (<- JR.sub (<- JR.getField this "height") l_margin)))) then
                                let jtemp2 : JV := l_active
                                l_active := (JR.inc jtemp2)
                                JR.aset l_frontier jtemp2 (JR.asI l_next)
                                JR.aset l_queued l_next (JV.bool true)
                                pure ()
                            pure ()
                        pure ()
                    pure ()
                l_row := (JR.inc l_row)
                pure ()
            pure ()
        JR.setField this "steps" (JR.inc (<- JR.getField this "steps"))
        l_retraced := (JR.asI (<- JR.cond (<- JR.eq l_previous l_carved) (do pure (<- JR.add l_retraced (JV.int 1))) (do pure (JV.int 0))))
        let mut l_next : JV := (JR.asI (<- JR.add l_head (<- JR.aget l_directions (<- JR.call (<- JR.getField this "random") "nextInt_1" #[(JV.int 4)]))))
        if JR.truth (<- JR.cor (<- JR.cor (<- JR.cor (<- JR.lt (<- JR.rem l_next (<- JR.getField this "width")) l_margin) (do pure (<- JR.ge (<- JR.rem l_next (<- JR.getField this "width")) (<- JR.sub (<- JR.getField this "width") l_margin)))) (do pure (<- JR.lt (<- JR.div l_next (<- JR.getField this "width")) l_margin))) (do pure (<- JR.ge (<- JR.div l_next (<- JR.getField this "width")) (<- JR.sub (<- JR.getField this "height") l_margin)))) then
            l_head := (JR.asI l_center)
            JR.setField this "restarts" (JR.inc (<- JR.getField this "restarts"))
            pure ()
        else
            l_head := (JR.asI l_next)
            pure ()
        pure ()
    pure JV.null


def m_neighbors_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_cell : JV := (JR.asI (JR.arg jargs 0))
    let mut l_count : JV := (JR.asI (JV.int 0))
    if true then
        let mut l_dy : JV := (JR.asI (JV.int (-1)))
        repeat
            if !(JR.truth (<- JR.le l_dy (JV.int 1))) then break
            if true then
                let mut l_dx : JV := (JR.asI (JV.int (-1)))
                let mut jfor12 := true
                repeat
                    if !jfor12 then
                        l_dx := (JR.inc l_dx)
                        pure ()
                    jfor12 := false
                    if !(JR.truth (<- JR.le l_dx (JV.int 1))) then break
                    let mut l_x : JV := (JR.asI (<- JR.add (<- JR.rem l_cell (<- JR.getField this "width")) l_dx))
                    let mut l_y : JV := (JR.asI (<- JR.add (<- JR.div l_cell (<- JR.getField this "width")) l_dy))
                    if JR.truth (<- JR.cor (<- JR.cor (<- JR.cor (<- JR.cor ((<- JR.cand (<- JR.eq l_dx (JV.int 0)) (do pure (<- JR.eq l_dy (JV.int 0))))) (do pure (<- JR.lt l_x (JV.int 0)))) (do pure (<- JR.lt l_y (JV.int 0)))) (do pure (<- JR.ge l_x (<- JR.getField this "width")))) (do pure (<- JR.ge l_y (<- JR.getField this "height")))) then
                        continue
                    let mut l_adjacent : JV := (JR.asI (<- JR.aget (<- JR.getField this "tiles") (<- JR.add (<- JR.mul l_y (<- JR.getField this "width")) l_x)))
                    if JR.truth (<- JR.ne l_adjacent (JV.int 0)) then
                        l_count := (JR.inc l_count)
                        pure ()
                    pure ()
                pure ()
            l_dy := (JR.inc l_dy)
            pure ()
        pure ()
    return (JR.asI l_count)


def m_entrance_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_cell : JV := (JR.asI (JR.arg jargs 0))
    return (<- JR.cand (<- JR.eq (<- JR.aget (<- JR.getField this "tiles") l_cell) (<- JR.getStatic "GDDungeonGenerator" "CORRIDOR")) (do pure ((<- JR.cor (<- JR.cor (<- JR.cor (<- JR.gt (<- JR.aget (<- JR.getField this "tiles") (<- JR.sub l_cell (JV.int 1))) (JV.int 0)) (do pure (<- JR.gt (<- JR.aget (<- JR.getField this "tiles") (<- JR.add l_cell (JV.int 1))) (JV.int 0)))) (do pure (<- JR.gt (<- JR.aget (<- JR.getField this "tiles") (<- JR.sub l_cell (<- JR.getField this "width"))) (JV.int 0)))) (do pure (<- JR.gt (<- JR.aget (<- JR.getField this "tiles") (<- JR.add l_cell (<- JR.getField this "width"))) (JV.int 0)))))))


def m_enabled_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.arg jargs 0)
    return (<- JR.cor (<- JR.cor (<- JR.call (JV.str "yes") "equalsIgnoreCase_1" #[l_value]) (do pure (<- JR.call (JV.str "true") "equalsIgnoreCase_1" #[l_value]))) (do pure (<- JR.call (JV.str "1") "equals_1" #[l_value])))


def m_generate_4 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_call : JV := (JR.arg jargs 0)
    let mut l_cave : JV := (JR.arg jargs 1)
    let mut l_objects : JV := (JR.arg jargs 2)
    let mut l_images : JV := (JR.arg jargs 3)
    let mut l_tile : JV := (JR.asI (JR.toI (<- JR.call l_call "n_1" #[(JV.int 1)])))
    let mut l_width : JV := (JR.asI (JR.toI (<- JR.call l_call "n_1" #[(JV.int 2)])))
    let mut l_height : JV := (JR.asI (JR.toI (<- JR.call l_call "n_1" #[(JV.int 3)])))
    if JR.truth (<- JR.cor (<- JR.cor (<- JR.cor (<- JR.cor (<- JR.le l_tile (JV.int 0)) (do pure (<- JR.lt l_width (JV.int 3)))) (do pure (<- JR.lt l_height (JV.int 3)))) (do pure (<- JR.gt l_width (<- JR.div (<- JR.getStatic "GDDungeonGenerator" "MAX_CELLS") l_height)))) (do pure (<- JR.gt l_tile (<- JR.div (<- JR.getStatic "Integer" "MAX_VALUE") (<- JR.callStatic "Math" "max_2" #[l_width, l_height]))))) then
        return (JV.bool false)
    let mut l_map : JV := (<- JR.new "GDDungeonGenerator" #[l_width, l_height, (<- JR.getField (<- JR.getField l_call "state") "instanceRandom")])
    let mut l_layer : JV := (<- JR.callStatic "GDInstructionOperands" "unquote_1" #[(<- JR.call l_call "p_1" #[(<- JR.cond l_cave (do pure (JV.int 6)) (do pure (JV.int 8)))])])
    let mut l_clear : JV := (<- JR.callStatic "GDDungeonGenerator" "enabled_1" #[(<- JR.call l_call "p_1" #[(<- JR.cond l_cave (do pure (JV.int 11)) (do pure (JV.int 19)))])])
    let mut l_floor : JV := (<- JR.call l_call "p_1" #[(JV.int 5)])
    let mut l_wall : JV := (<- JR.call l_call "p_1" #[(<- JR.cond l_cave (do pure (JV.int 12)) (do pure (JV.int 20)))])
    if JR.truth (<- JR.cor (JR.not (<- JR.call l_objects "containsKey_1" #[l_floor])) (do pure ((<- JR.cand (JR.not l_cave) (do pure (JR.not (<- JR.call l_objects "containsKey_1" #[(<- JR.call l_call "p_1" #[(JV.int 6)])]))))))) then
        return (JV.bool false)
    if JR.truth l_cave then
        let _ := (<- JR.call l_map "cave_3" #[(<- JR.call l_call "n_1" #[(JV.int 8)]), (JR.toI (<- JR.call l_call "n_1" #[(JV.int 9)])), (JR.toI (<- JR.call l_call "n_1" #[(JV.int 10)]))])
        pure ()
    else
        let _ := (<- JR.call l_map "rooms_9" #[(JR.toI (<- JR.call l_call "n_1" #[(JV.int 7)])), (JR.toI (<- JR.call l_call "n_1" #[(JV.int 9)])), (JR.toI (<- JR.call l_call "n_1" #[(JV.int 10)])), (JR.toI (<- JR.call l_call "n_1" #[(JV.int 11)])), (JR.toI (<- JR.call l_call "n_1" #[(JV.int 12)])), (JR.toI (<- JR.call l_call "n_1" #[(JV.int 15)])), (JR.toI (<- JR.call l_call "n_1" #[(JV.int 17)])), (<- JR.callStatic "GDDungeonGenerator" "enabled_1" #[(<- JR.call l_call "p_1" #[(JV.int 16)])]), (JR.toI (<- JR.call l_call "n_1" #[(JV.int 18)]))])
        pure ()
    let _ := (<- JR.call (<- JR.getField l_call "variables") "set_3" #[(<- JR.getField l_call "scene"), (JV.str "__DungeonGenerator.StepsTaken"), (<- JR.getField l_map "steps")])
    let _ := (<- JR.call (<- JR.getField l_call "variables") "set_3" #[(<- JR.getField l_call "scene"), (JV.str "__DungeonGenerator.WalkerRestarts"), (<- JR.getField l_map "restarts")])
    let mut l_state : JV := (<- JR.getField l_call "state")
    if JR.truth (<- JR.call (<- JR.getField l_state "dungeonLayers") "add_1" #[l_layer]) then
        let _ := (<- JR.call l_state "centerWorldView_3" #[l_layer, (<- JR.div ((<- JR.sub (<- JR.mul l_width l_tile) (<- JR.call (<- JR.getField l_call "util") "SceneWindowWidth_0" #[]))) (JV.int 2)), (<- JR.div ((<- JR.sub (<- JR.mul l_height l_tile) (<- JR.call (<- JR.getField l_call "util") "SceneWindowHeight_0" #[]))) (JV.int 2))])
        let mut l_preview : JV := (JR.asD (<- JR.call l_call "numericVariable_2" #[(<- JR.getField l_call "scene"), (JV.str "ZoomTarget")]))
        if JR.truth (<- JR.gt l_preview (JV.double 0.0)) then
            let _ := (<- JR.call l_state "setCameraZoom_2" #[l_layer, l_preview])
            pure ()
        pure ()
    if true then
        let mut l_i : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_i (<- JR.call (<- JR.getField l_map "rooms") "size_0" #[]))) then break
            let mut l_bounds : JV := (<- JR.call (<- JR.getField l_map "rooms") "get_1" #[l_i])
            let mut l_room : JV := (<- JR.callStatic "GDDungeonGenerator" "place_8" #[l_state, (<- JR.call l_objects "get_1" #[l_floor]), (<- JR.call l_images "get_1" #[l_floor]), l_layer, (<- JR.mul l_tile (<- JR.aget l_bounds (JV.int 0))), (<- JR.mul l_tile (<- JR.aget l_bounds (JV.int 1))), (<- JR.mul l_tile (<- JR.aget l_bounds (JV.int 2))), (<- JR.mul l_tile (<- JR.aget l_bounds (JV.int 3)))])
            let _ := (<- JR.call (<- JR.getField l_state "variables") "set_3" #[(<- JR.getField l_room "gdObject"), (JV.str "__DungeonGenerator.RoomID"), (<- JR.add l_i (JV.int 1))])
            let _ := (<- JR.call (<- JR.getField l_state "variables") "set_3" #[(<- JR.getField l_room "gdObject"), (JV.str "__DungeonGenerator.RoomWidth"), (<- JR.aget l_bounds (JV.int 2))])
            let _ := (<- JR.call (<- JR.getField l_state "variables") "set_3" #[(<- JR.getField l_room "gdObject"), (JV.str "__DungeonGenerator.RoomHeight"), (<- JR.aget l_bounds (JV.int 3))])
            let _ := (<- JR.call (<- JR.getField l_state "variables") "set_3" #[(<- JR.getField l_room "gdObject"), (JV.str "__DungeonGenerator.Visited"), (JV.bool true)])
            l_i := (JR.inc l_i)
            pure ()
        pure ()
    if true then
        let mut l_cell : JV := (JR.asI (JV.int 0))
        let mut jfor14 := true
        repeat
            if !jfor14 then
                l_cell := (JR.inc l_cell)
                pure ()
            jfor14 := false
            if !(JR.truth (<- JR.lt l_cell (<- JR.alen (<- JR.getField l_map "tiles")))) then break
            let mut l_kind : JV := (JR.asI (<- JR.aget (<- JR.getField l_map "tiles") l_cell))
            if JR.truth (<- JR.gt l_kind (JV.int 0)) then
                continue
            let mut l_name : JV := JV.null
            if JR.truth (<- JR.eq l_kind (<- JR.getStatic "GDDungeonGenerator" "FLOOR")) then
                l_name := l_floor
                pure ()
            else
                if JR.truth (<- JR.eq l_kind (<- JR.getStatic "GDDungeonGenerator" "CORRIDOR")) then
                    l_name := (<- JR.call l_call "p_1" #[(JV.int 6)])
                    pure ()
                else
                    if JR.truth (<- JR.cand (<- JR.call l_objects "containsKey_1" #[l_wall]) (do pure (<- JR.ne (<- JR.call l_map "neighbors_1" #[l_cell]) (JV.int 0)))) then
                        l_name := l_wall
                        pure ()
                    else
                        if JR.truth (<- JR.cand (JR.not l_clear) (do pure (<- JR.call l_objects "containsKey_1" #[(<- JR.call l_call "p_1" #[(JV.int 4)])]))) then
                            l_name := (<- JR.call l_call "p_1" #[(JV.int 4)])
                            pure ()
                        else
                            continue
            let mut l_item : JV := (<- JR.callStatic "GDDungeonGenerator" "place_8" #[l_state, (<- JR.call l_objects "get_1" #[l_name]), (<- JR.call l_images "get_1" #[l_name]), l_layer, (<- JR.mul l_tile ((<- JR.rem l_cell l_width))), (<- JR.mul l_tile ((<- JR.div l_cell l_width))), l_tile, l_tile])
            if JR.truth (<- JR.eq l_kind (<- JR.getStatic "GDDungeonGenerator" "CORRIDOR")) then
                let _ := (<- JR.call (<- JR.getField l_state "variables") "set_3" #[(<- JR.getField l_item "gdObject"), (JV.str "__DungeonGenerator.IsRoomEntrance"), (<- JR.cond (<- JR.call l_map "entrance_1" #[l_cell]) (do pure (JV.int 1)) (do pure (JV.int 0)))])
                pure ()
            else
                if JR.truth (<- JR.cand (<- JR.eq l_kind (<- JR.getStatic "GDDungeonGenerator" "FLOOR")) (do pure (<- JR.callStatic "GDDungeonGenerator" "enabled_1" #[(<- JR.call l_call "p_1" #[(JV.int 13)])]))) then
                    let _ := (<- JR.call (<- JR.getField l_state "variables") "set_3" #[(<- JR.getField l_item "gdObject"), (JV.str "__DungeonGenerator.Neighbors"), (<- JR.call l_map "neighbors_1" #[l_cell])])
                    pure ()
            pure ()
        pure ()
    return (JV.bool true)


def m_place_8 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_state : JV := (JR.arg jargs 0)
    let mut l_factory : JV := (JR.arg jargs 1)
    let mut l_image : JV := (JR.arg jargs 2)
    let mut l_layer : JV := (JR.arg jargs 3)
    let mut l_x : JV := (JR.asI (JR.arg jargs 4))
    let mut l_y : JV := (JR.asI (JR.arg jargs 5))
    let mut l_width : JV := (JR.asI (JR.arg jargs 6))
    let mut l_height : JV := (JR.asI (JR.arg jargs 7))
    let mut l_item : JV := (<- JR.call l_factory "createSized_7" #[l_state, l_x, l_y, l_layer, l_width, l_height, (<- JR.cond (<- JR.call l_image "isEmpty_0" #[]) (do pure (<- JR.getStatic "GDObject" "NO_SHARED_FRAME")) (do pure (<- JR.call l_state "worldImage_1" #[l_image])))])
    let _ := (<- JR.call l_item "setTextGeometry_2" #[l_width, l_height])
    JR.setField l_item "viewZoom" (JR.asD (<- JR.call l_state "cameraZoom_1" #[l_layer]))
    JR.setField l_item "viewOriginX" (JR.asI (<- JR.call l_state "cameraLeft_1" #[l_layer]))
    JR.setField l_item "viewOriginY" (JR.asI (<- JR.call l_state "cameraTop_1" #[l_layer]))
    return l_item


def jinit_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_width : JV := (JR.asI (JR.arg jargs 0))
    let mut l_height : JV := (JR.asI (JR.arg jargs 1))
    let mut l_random : JV := (JR.arg jargs 2)
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    if JR.truth (<- JR.cor (<- JR.cor (<- JR.lt l_width (JV.int 3)) (do pure (<- JR.lt l_height (JV.int 3)))) (do pure (<- JR.gt l_width (<- JR.div (<- JR.getStatic "GDDungeonGenerator" "MAX_CELLS") l_height)))) then
        throw (<- JR.new "IllegalArgumentException" #[(JV.str "Invalid dungeon grid")])
    JR.setField this "width" (JR.asI l_width)
    JR.setField this "height" (JR.asI l_height)
    JR.setField this "tiles" (<- JR.newArray "I" 1 #[(<- JR.mul l_width l_height)])
    JR.setField this "random" l_random
    pure this

initialize JR.registerClass {
    name := "GDDungeonGenerator",
    javaName := "org.allbinary.game.canvas.GDDungeonGenerator",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("random", JV.null), ("width", (JV.int 0)), ("height", (JV.int 0)), ("tiles", JV.null), ("rooms", JV.null), ("steps", (JV.int 0)), ("restarts", (JV.int 0))],
    statics := #[("CORRIDOR", (JR.asI (JV.int (-1)))), ("FLOOR", (JR.asI (JV.int (-2)))), ("MAX_CELLS", (JR.asI (JV.int 65536)))],
    methods := #[
        ("range_2", #["int", "int"], false, m_range_2), 
        ("free_4", #["int", "int", "int", "int"], false, m_free_4), 
        ("rooms_9", #["int", "int", "int", "int", "int", "int", "int", "boolean", "int"], false, m_rooms_9), 
        ("join_3", #["int", "int", "int"], false, m_join_3), 
        ("cave_3", #["double", "int", "int"], false, m_cave_3), 
        ("neighbors_1", #["int"], false, m_neighbors_1), 
        ("entrance_1", #["int"], false, m_entrance_1), 
        ("enabled_1", #["String"], true, m_enabled_1), 
        ("generate_4", #["GDInstruction", "boolean", "HashMap", "HashMap"], true, m_generate_4), 
        ("place_8", #["GDInstructionState", "GDExtensionObjectList", "String", "String", "int", "int", "int", "int"], true, m_place_8), 
        ("jinit_3", #["int", "int", "Random"], false, jinit_3)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GDDungeonGenerator


