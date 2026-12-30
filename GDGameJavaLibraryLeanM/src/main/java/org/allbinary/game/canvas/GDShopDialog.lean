-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_GDShopDialog

def jfields (this : JV) : JM JV := do
    JR.setField this "items" (<- JR.new "ArrayList" #[])
    JR.setField this "groups" (<- JR.new "ArrayList" #[])
    JR.setField this "byId" (<- JR.new "HashMap" #[])
    JR.setField this "equipped" (<- JR.new "HashMap" #[])
    JR.setField this "balances" (<- JR.new "HashMap" #[])
    JR.setField this "icons" (<- JR.new "HashMap" #[])
    JR.setField this "last" (JR.asJ (JR.toJ (JV.int (-1))))
    JR.setField this "closed" (JR.asJ (JR.toJ (JV.int (-1))))
    JR.setField this "bought" (JV.str "")
    JR.setField this "failure" (JV.str "")
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "GDShopDialog" "EMPTY" (<- JR.new "GDShopDialog" #[(JV.str ""), (JV.bool false), (JV.bool false), (<- JR.newArray "I" 1 #[(JV.int 0)])])
    pure JV.null


def m_icon_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_key : JV := (JR.arg jargs 0)
    let mut l_texture : JV := (JR.arg jargs 1)
    let _ := (<- JR.call (<- JR.getField this "icons") "put_2" #[l_key, l_texture])
    pure JV.null


def m_money_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_currency : JV := (JR.arg jargs 0)
    return (JR.asI (<- (do let jmap := (<- JR.getField this "balances"); let ja : Array JV := #[l_currency, (JV.int 0)]; if !(#["HashMap", "WeakHashMap", "Hashtable", "LinkedHashMap"].contains (<- JR.classNameOf jmap)) then JR.call jmap "getOrDefault_2" ja else do let jk := #[JR.arg ja 0]; let jv <- JR.call jmap "get_1" jk; if JR.truth (<- JR.eq jv JV.null) then (if JR.truth (<- JR.call jmap "containsKey_1" jk) then pure jv else pure (JR.arg ja 1)) else pure jv)))


def m_amount_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JR.asI (<- JR.getField this "amount"))


def m_count_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JR.asI (<- JR.call (<- JR.getField this "items") "size_0" #[]))


def m_level_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_id : JV := (JR.arg jargs 0)
    return (JR.asI (<- JR.cond (<- JR.call (<- JR.getField this "byId") "containsKey_1" #[l_id]) (do pure (<- JR.getField (<- JR.call (<- JR.getField this "byId") "get_1" #[l_id]) "level")) (do pure (JV.int 0))))


def m_image_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_id : JV := (JR.arg jargs 0)
    return (<- JR.cond (<- JR.call (<- JR.getField this "byId") "containsKey_1" #[l_id]) (do pure (<- JR.getField (<- JR.call (<- JR.getField this "byId") "get_1" #[l_id]) "icon")) (do pure (JV.str "")))


def m_equipped_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_group : JV := (JR.arg jargs 0)
    return (<- (do let jmap := (<- JR.getField this "equipped"); let ja : Array JV := #[l_group, (JV.str "")]; if !(#["HashMap", "WeakHashMap", "Hashtable", "LinkedHashMap"].contains (<- JR.classNameOf jmap)) then JR.call jmap "getOrDefault_2" ja else do let jk := #[JR.arg ja 0]; let jv <- JR.call jmap "get_1" jk; if JR.truth (<- JR.eq jv JV.null) then (if JR.truth (<- JR.call jmap "containsKey_1" jk) then pure jv else pure (JR.arg ja 1)) else pure jv))


def m_failure_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "failure")


def m_bought_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "bought")


def m_closed_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_frame : JV := (JR.asJ (JR.arg jargs 0))
    return (<- JR.eq (<- JR.getField this "closed") l_frame)


def m_known_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_id : JV := (JR.arg jargs 0)
    return (<- JR.call (<- JR.getField this "byId") "containsKey_1" #[l_id])


def m_item_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_id : JV := (JR.arg jargs 0)
    return (<- JR.call (<- JR.getField this "byId") "get_1" #[l_id])


def m_money_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_currency : JV := (JR.arg jargs 0)
    let mut l_total : JV := (JR.asI (JR.arg jargs 1))
    let _ := (<- JR.call (<- JR.getField this "balances") "put_2" #[l_currency, (<- JR.callStatic "Math" "max_2" #[(JV.int 0), l_total])])
    pure JV.null


def m_amount_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_total : JV := (JR.asI (JR.arg jargs 0))
    JR.setField this "amount" (JR.asI (<- JR.callStatic "Math" "max_2" #[(JV.int 0), l_total]))
    pure JV.null


def m_reset_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_layer : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.getField this "items") "clear_0" #[])
    let _ := (<- JR.call (<- JR.getField this "groups") "clear_0" #[])
    let _ := (<- JR.call (<- JR.getField this "byId") "clear_0" #[])
    let _ := (<- JR.call (<- JR.getField this "equipped") "clear_0" #[])
    let _ := (<- JR.call (<- JR.getField this "balances") "clear_0" #[])
    JR.setField this "amount" (JR.asI (JV.int 0))
    JR.setField this "closed" (JR.asJ (JR.toJ (JV.int (-1))))
    JR.setField this "last" (JR.asJ (JR.toJ (JV.int (-1))))
    JR.setField this "bought" (JV.str "")
    JR.setField this "failure" (JV.str "")
    let _ := (<- JR.call l_layer "setVisible_1" #[(<- JR.getField this "counter")])
    pure JV.null


def m_add_6 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_id : JV := (JR.arg jargs 0)
    let mut l_title : JV := (JR.arg jargs 1)
    let mut l_description : JV := (JR.arg jargs 2)
    let mut l_price : JV := (JR.asI (JR.arg jargs 3))
    let mut l_icon : JV := (JR.arg jargs 4)
    let mut l_category : JV := (JR.arg jargs 5)
    if JR.truth (<- JR.cor (<- JR.call l_id "isEmpty_0" #[]) (do pure (<- JR.call (<- JR.getField this "byId") "containsKey_1" #[l_id]))) then
        return JV.null
    let mut l_item : JV := (<- JR.new "GDShopDialog_Item" #[l_id, l_title, l_description, l_price, l_icon, l_category])
    let _ := (<- JR.call (<- JR.getField this "items") "add_1" #[l_item])
    let _ := (<- JR.call (<- JR.getField this "byId") "put_2" #[l_id, l_item])
    if JR.truth (JR.not (<- JR.call (<- JR.getField this "groups") "contains_1" #[l_category])) then
        let _ := (<- JR.call (<- JR.getField this "groups") "add_1" #[l_category])
        pure ()
    pure JV.null


def m_equip_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_item : JV := (JR.arg jargs 0)
    if JR.truth (<- JR.cand (<- JR.getField l_item "equip") (do pure (<- JR.gt (<- JR.getField l_item "level") (JV.int 0)))) then
        let _ := (<- JR.call (<- JR.getField this "equipped") "put_2" #[(<- JR.getField l_item "category"), (<- JR.getField l_item "id")])
        pure ()
    pure JV.null


def m_save_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_data : JV := (<- JR.new "JSONObject" #[])
    for jeach0 in (<- JR.elements (<- JR.getField this "items")) do
        let mut l_item : JV := jeach0
        if JR.truth (<- JR.le (<- JR.getField l_item "level") (JV.int 0)) then
            continue
        let mut l_state : JV := (<- JR.new "JSONObject" #[])
        let _ := (<- JR.call l_state "put_2" #[(JV.str "level"), (<- JR.getField l_item "level")])
        let _ := (<- JR.call l_state "put_2" #[(JV.str "equipped"), (<- JR.call (<- JR.getField l_item "id") "equals_1" #[(<- JR.call this "equipped_1" #[(<- JR.getField l_item "category")])])])
        let _ := (<- JR.call l_data "put_2" #[(<- JR.getField l_item "id"), l_state])
        pure ()
    return (<- JR.call l_data "toString_0" #[])


def m_load_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_saved : JV := (JR.arg jargs 0)
    if JR.truth (<- JR.call l_saved "isEmpty_0" #[]) then
        return JV.null
    let mut l_data : JV := (<- JR.new "JSONObject" #[l_saved])
    for jeach1 in (<- JR.elements (<- JR.getField this "items")) do
        let mut l_item : JV := jeach1
        if JR.truth (JR.not (<- JR.call l_data "has_1" #[(<- JR.getField l_item "id")])) then
            continue
        let mut l_fields : JV := (<- JR.call l_data "getJSONObject_1" #[(<- JR.getField l_item "id")])
        JR.setField l_item "level" (<- JR.callStatic "Math" "max_2" #[(JV.int 0), (<- JR.call l_fields "getInt_1" #[(JV.str "level")])])
        if JR.truth (<- JR.call l_fields "getBoolean_1" #[(JV.str "equipped")]) then
            let _ := (<- JR.call this "equip_1" #[l_item])
            pure ()
        pure ()
    pure JV.null


def m_open_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_layer : JV := (JR.arg jargs 0)
    let mut l_frame : JV := (JR.asJ (JR.arg jargs 1))
    JR.setField this "page" (JR.asI (JV.int 0))
    JR.setField this "offset" (JR.asI (JV.int 0))
    JR.setField this "bought" (JV.str "")
    JR.setField this "failure" (JV.str "")
    JR.setField this "last" (JR.asJ l_frame)
    JR.setField this "closed" (JR.asJ (JR.toJ (JV.int (-1))))
    let _ := (<- JR.call l_layer "setVisible_1" #[(JV.bool true)])
    pure JV.null


def m_spendTokens_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_item : JV := (JR.arg jargs 0)
    if JR.truth (<- JR.getField l_item "locked") then
        JR.setField this "failure" (JV.str "Locked")
        return JV.null
    if JR.truth (<- JR.call l_item "maxed_0" #[]) then
        if JR.truth (<- JR.getField l_item "equip") then
            let _ := (<- JR.call this "equip_1" #[l_item])
            pure ()
        else
            JR.setField this "failure" (JV.str "MaxLevel")
            pure ()
        return JV.null
    let mut l_funds : JV := (JR.asI (<- JR.call this "money_1" #[(<- JR.getField l_item "currency")]))
    let mut l_price : JV := (JR.asI (<- JR.call l_item "price_0" #[]))
    if JR.truth (<- JR.lt l_funds l_price) then
        JR.setField this "failure" (JV.str "NotEnoughMoney")
        return JV.null
    let _ := (<- JR.call this "money_2" #[(<- JR.getField l_item "currency"), (<- JR.sub l_funds l_price)])
    JR.setField l_item "level" (JR.inc (<- JR.getField l_item "level"))
    if JR.truth (<- JR.getField this "autoEquip") then
        let _ := (<- JR.call this "equip_1" #[l_item])
        pure ()
    JR.setField this "bought" (<- JR.getField l_item "id")
    pure JV.null


def m_current_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_item : JV := (JR.arg jargs 0)
    return (<- JR.cor (<- JR.call (<- JR.getField this "groups") "isEmpty_0" #[]) (do pure (<- JR.call (<- JR.call (<- JR.getField this "groups") "get_1" #[(<- JR.getField this "page")]) "equals_1" #[(<- JR.getField l_item "category")])))


def m_columns_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JR.asI (<- JR.callStatic "Math" "max_2" #[(JV.int 1), (<- JR.aget (<- JR.getField this "bounds") (JV.int 2))]))


def m_rowHeight_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JR.asI (<- JR.cond (<- JR.gt (<- JR.call this "columns_0" #[]) (JV.int 1)) (do pure (<- JR.callStatic "Math" "min_2" #[(<- JR.aget (<- JR.getField this "bounds") (JV.int 8)), (<- JR.div ((<- JR.sub (<- JR.aget (<- JR.getField this "bounds") (JV.int 20)) (<- JR.aget (<- JR.getField this "bounds") (JV.int 3)))) (JV.int 2))])) (do pure (<- JR.aget (<- JR.getField this "bounds") (JV.int 8)))))


def m_capacity_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JR.asI (<- JR.mul (<- JR.call this "columns_0" #[]) (<- JR.callStatic "Math" "max_2" #[(JV.int 1), (<- JR.div ((<- JR.add (<- JR.aget (<- JR.getField this "bounds") (JV.int 20)) (<- JR.aget (<- JR.getField this "bounds") (JV.int 3)))) ((<- JR.add (<- JR.call this "rowHeight_0" #[]) (<- JR.aget (<- JR.getField this "bounds") (JV.int 3)))))])))


def m_left_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_index : JV := (JR.asI (JR.arg jargs 0))
    return (JR.asI (<- JR.add (<- JR.aget (<- JR.getField this "bounds") (JV.int 5)) (<- JR.mul (<- JR.rem l_index (<- JR.call this "columns_0" #[])) ((<- JR.add (<- JR.aget (<- JR.getField this "bounds") (JV.int 7)) (<- JR.aget (<- JR.getField this "bounds") (JV.int 4)))))))


def m_top_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_index : JV := (JR.asI (JR.arg jargs 0))
    return (JR.asI (<- JR.add (<- JR.aget (<- JR.getField this "bounds") (JV.int 6)) (<- JR.mul (<- JR.div l_index (<- JR.call this "columns_0" #[])) ((<- JR.add (<- JR.call this "rowHeight_0" #[]) (<- JR.aget (<- JR.getField this "bounds") (JV.int 3)))))))


def m_visibleCount_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_size : JV := (JR.asI (JV.int 0))
    for jeach2 in (<- JR.elements (<- JR.getField this "items")) do
        let mut l_item : JV := jeach2
        if JR.truth (<- JR.call this "current_1" #[l_item]) then
            l_size := (JR.inc l_size)
            pure ()
        pure ()
    return (JR.asI l_size)


def m_input_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_state : JV := (JR.arg jargs 0)
    let mut l_layer : JV := (JR.arg jargs 1)
    if JR.truth (<- JR.cor (<- JR.getField this "counter") (do pure (<- JR.eq (<- JR.getField this "last") (<- JR.call l_state "frameIndex_0" #[])))) then
        return JV.null
    JR.setField this "last" (JR.asJ (<- JR.call l_state "frameIndex_0" #[]))
    JR.setField this "bought" (JV.str "")
    JR.setField this "failure" (JV.str "")
    if JR.truth (JR.not (<- JR.call l_layer "isVisible_0" #[])) then
        return JV.null
    let mut l_x : JV := (JR.asI (<- JR.call l_state "dialogCoordinate_2" #[l_layer, (JV.bool true)]))
    let mut l_y : JV := (JR.asI (<- JR.call l_state "dialogCoordinate_2" #[l_layer, (JV.bool false)]))
    if JR.truth (<- JR.cor (<- JR.call l_state "justPressed_1" #[(JV.str "Escape")]) (do pure ((<- JR.cand (<- JR.cand (<- JR.cand (<- JR.ge l_x (<- JR.aget (<- JR.getField this "bounds") (JV.int 13))) (do pure (<- JR.lt l_x (<- JR.add (<- JR.aget (<- JR.getField this "bounds") (JV.int 13)) (<- JR.aget (<- JR.getField this "bounds") (JV.int 15)))))) (do pure (<- JR.ge l_y (<- JR.aget (<- JR.getField this "bounds") (JV.int 14))))) (do pure (<- JR.lt l_y (<- JR.add (<- JR.aget (<- JR.getField this "bounds") (JV.int 14)) (<- JR.aget (<- JR.getField this "bounds") (JV.int 16))))))))) then
        JR.setField this "closed" (JR.asJ (<- JR.getField this "last"))
        let _ := (<- JR.call l_layer "setVisible_1" #[(JV.bool false)])
        return JV.null
    if JR.truth (<- JR.cand (<- JR.cand (<- JR.cand (<- JR.gt (<- JR.call (<- JR.getField this "groups") "size_0" #[]) (JV.int 1)) (do pure (<- JR.ge l_x (<- JR.aget (<- JR.getField this "bounds") (JV.int 9))))) (do pure (<- JR.ge l_y (<- JR.aget (<- JR.getField this "bounds") (JV.int 10))))) (do pure (<- JR.lt l_y (<- JR.add (<- JR.aget (<- JR.getField this "bounds") (JV.int 10)) (<- JR.aget (<- JR.getField this "bounds") (JV.int 12)))))) then
        let mut l_tab : JV := (JR.asI (<- JR.div ((<- JR.sub l_x (<- JR.aget (<- JR.getField this "bounds") (JV.int 9)))) ((<- JR.add (<- JR.aget (<- JR.getField this "bounds") (JV.int 11)) (<- JR.aget (<- JR.getField this "bounds") (JV.int 4))))))
        if JR.truth (<- JR.lt l_tab (<- JR.call (<- JR.getField this "groups") "size_0" #[])) then
            JR.setField this "page" (JR.asI l_tab)
            JR.setField this "offset" (JR.asI (JV.int 0))
            pure ()
        return JV.null
    let mut l_size : JV := (JR.asI (<- JR.call this "visibleCount_0" #[]))
    if JR.truth (<- JR.gt l_size (<- JR.call this "capacity_0" #[])) then
        let mut l_edge : JV := (<- JR.cand (<- JR.cand (<- JR.ge l_x (<- JR.sub (<- JR.aget (<- JR.getField this "bounds") (JV.int 0)) (JV.int 66))) (do pure (<- JR.lt l_x (<- JR.aget (<- JR.getField this "bounds") (JV.int 0))))) (do pure (<- JR.ge l_y (<- JR.aget (<- JR.getField this "bounds") (JV.int 6)))))
        if JR.truth (<- JR.cor (<- JR.call l_state "justPressed_1" #[(JV.str "Up")]) (do pure ((<- JR.cand l_edge (do pure (<- JR.lt l_y (<- JR.div (<- JR.aget (<- JR.getField this "bounds") (JV.int 1)) (JV.int 2)))))))) then
            JR.setField this "offset" (JR.asI (<- JR.callStatic "Math" "max_2" #[(JV.int 0), (<- JR.sub (<- JR.getField this "offset") (<- JR.call this "columns_0" #[]))]))
            return JV.null
        if JR.truth (<- JR.cor (<- JR.call l_state "justPressed_1" #[(JV.str "Down")]) (do pure l_edge)) then
            if JR.truth (<- JR.lt (<- JR.add (<- JR.getField this "offset") (<- JR.call this "capacity_0" #[])) l_size) then
                JR.setField this "offset" (JR.castLike (<- JR.getField this "offset") (<- JR.add (<- JR.getField this "offset") (<- JR.call this "columns_0" #[])))
                pure ()
            return JV.null
        pure ()
    if JR.truth (<- JR.cor (<- JR.lt l_x (JV.int 0)) (do pure (<- JR.lt l_y (JV.int 0)))) then
        return JV.null
    let mut l_available : JV := (JR.asI (JV.int 0))
    for jeach3 in (<- JR.elements (<- JR.getField this "items")) do
        let mut l_item : JV := jeach3
        if JR.truth (JR.not (<- JR.call this "current_1" #[l_item])) then
            continue
        let jtemp4 : JV := l_available
        l_available := (JR.inc jtemp4)
        let mut l_index : JV := (JR.asI (<- JR.sub jtemp4 (<- JR.getField this "offset")))
        if JR.truth (<- JR.lt l_index (JV.int 0)) then
            continue
        if JR.truth (<- JR.ge l_index (<- JR.call this "capacity_0" #[])) then
            break
        let mut l_left : JV := (JR.asI (<- JR.call this "left_1" #[l_index]))
        let mut l_top : JV := (JR.asI (<- JR.call this "top_1" #[l_index]))
        if JR.truth (<- JR.cand (<- JR.cand (<- JR.cand (<- JR.ge l_x l_left) (do pure (<- JR.lt l_x (<- JR.add l_left (<- JR.aget (<- JR.getField this "bounds") (JV.int 7)))))) (do pure (<- JR.ge l_y l_top))) (do pure (<- JR.lt l_y (<- JR.add l_top (<- JR.call this "rowHeight_0" #[]))))) then
            let _ := (<- JR.call this "spendTokens_1" #[l_item])
            return JV.null
        pure ()
    pure JV.null


def m_glyph_5 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_g : JV := (JR.arg jargs 0)
    let mut l_key : JV := (JR.arg jargs 1)
    let mut l_x : JV := (JR.asI (JR.arg jargs 2))
    let mut l_y : JV := (JR.asI (JR.arg jargs 3))
    let mut l_size : JV := (JR.asI (JR.arg jargs 4))
    if JR.truth (<- JR.call (<- JR.getField this "icons") "containsKey_1" #[l_key]) then
        let _ := (<- JR.call (<- JR.aget (<- JR.call (<- JR.getField this "icons") "get_1" #[l_key]) (JV.int 0)) "draw_6" #[l_g, l_x, l_y, (JV.int 0), l_size, l_size])
        pure ()
    pure JV.null


def m_paintRow_4 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_g : JV := (JR.arg jargs 0)
    let mut l_item : JV := (JR.arg jargs 1)
    let mut l_left : JV := (JR.asI (JR.arg jargs 2))
    let mut l_top : JV := (JR.asI (JR.arg jargs 3))
    let mut l_w : JV := (JR.asI (<- JR.aget (<- JR.getField this "bounds") (JV.int 7)))
    let mut l_h : JV := (JR.asI (<- JR.call this "rowHeight_0" #[]))
    let _ := (<- JR.callStatic "GDSettingsDialog" "box_6" #[l_g, l_left, l_top, l_w, l_h, (<- JR.cond (<- JR.getField l_item "locked") (do pure (JV.int (JR.wrapI 0x503b54))) (do pure (JV.int (JR.wrapI 0x283f5e))))])
    let mut l_state : JV := (<- JR.cond (<- JR.getField l_item "locked") (do pure (<- JR.getField l_item "lockReason")) (do pure (<- JR.cond (<- JR.call l_item "maxed_0" #[]) (do pure ((<- JR.cond (<- JR.call (<- JR.getField l_item "id") "equals_1" #[(<- JR.call this "equipped_1" #[(<- JR.getField l_item "category")])]) (do pure (JV.str "Equipped")) (do pure (<- JR.cond (<- JR.getField l_item "equip") (do pure (JV.str "Equip")) (do pure (JV.str "Owned"))))))) (do pure (<- JR.concat (<- JR.concat (<- JR.call l_item "price_0" #[]) (JV.str " ")) (<- JR.getField l_item "currency"))))))
    if JR.truth (<- JR.eq (<- JR.call this "columns_0" #[]) (JV.int 1)) then
        let _ := (<- JR.call this "glyph_5" #[l_g, (<- JR.getField l_item "icon"), (<- JR.add l_left (JV.int 14)), (<- JR.add l_top (<- JR.div ((<- JR.sub l_h (JV.int 54))) (JV.int 2))), (JV.int 54)])
        let _ := (<- JR.callStatic "GDSettingsDialog" "text_5" #[l_g, (<- JR.concat (<- JR.getField l_item "title") ((<- JR.cond (<- JR.gt (<- JR.getField l_item "max") (JV.int 1)) (do pure (<- JR.concat (<- JR.concat (<- JR.concat (JV.str "   ") (<- JR.getField l_item "level")) (JV.str "/")) (<- JR.getField l_item "max"))) (do pure (JV.str ""))))), (<- JR.add l_left (JV.int 86)), (<- JR.add l_top (<- JR.div l_h (JV.int 3))), (JV.int (JR.wrapI 0xffffff))])
        let _ := (<- JR.callStatic "GDSettingsDialog" "text_5" #[l_g, (<- JR.getField l_item "description"), (<- JR.add l_left (JV.int 86)), (<- JR.add l_top (<- JR.div (<- JR.mul (JV.int 2) l_h) (JV.int 3))), (JV.int (JR.wrapI 0x99c4ef))])
        let _ := (<- JR.callStatic "GDSettingsDialog" "box_6" #[l_g, (<- JR.sub (<- JR.add l_left l_w) (JV.int 177)), (<- JR.add l_top (JV.int 16)), (JV.int 158), (<- JR.sub l_h (JV.int 32)), (<- JR.cond (<- JR.getField l_item "locked") (do pure (JV.int (JR.wrapI 0x7e4863))) (do pure (JV.int (JR.wrapI 0x1b7260))))])
        let _ := (<- JR.callStatic "GDSettingsDialog" "center_4" #[l_g, l_state, (<- JR.sub (<- JR.add l_left l_w) (JV.int 98)), (<- JR.add l_top (<- JR.div l_h (JV.int 2)))])
        pure ()
    else
        let mut l_center : JV := (JR.asI (<- JR.add l_left (<- JR.div l_w (JV.int 2))))
        let _ := (<- JR.call this "glyph_5" #[l_g, (<- JR.getField l_item "icon"), (<- JR.sub l_center (JV.int 40)), (<- JR.add l_top (JV.int 22)), (JV.int 80)])
        let _ := (<- JR.callStatic "GDSettingsDialog" "center_4" #[l_g, (<- JR.getField l_item "title"), l_center, (<- JR.add l_top (JV.int 122))])
        let _ := (<- JR.callStatic "GDSettingsDialog" "box_6" #[l_g, (<- JR.add l_left (JV.int 8)), (<- JR.sub (<- JR.add l_top l_h) (JV.int 63)), (<- JR.sub l_w (JV.int 16)), (JV.int 50), (JV.int (JR.wrapI 0x1b7260))])
        let _ := (<- JR.callStatic "GDSettingsDialog" "center_4" #[l_g, l_state, l_center, (<- JR.sub (<- JR.add l_top l_h) (JV.int 38))])
        pure ()
    pure JV.null


def m_paintNotice_4 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_g : JV := (JR.arg jargs 0)
    let mut l_x : JV := (JR.asI (JR.arg jargs 1))
    let mut l_y : JV := (JR.asI (JR.arg jargs 2))
    let mut l_message : JV := (JR.arg jargs 3)
    let mut l_font : JV := (<- JR.call l_g "getFont_0" #[])
    let mut l_color : JV := (JR.asI (<- JR.call l_g "getColor_0" #[]))
    try
        let _ := (<- JR.call l_g "setFont_1" #[(<- JR.callStatic "J_javax_microedition_lcdui_Font" "getFont_3" #[(<- JR.getStatic "J_javax_microedition_lcdui_Font" "FACE_SYSTEM"), (<- JR.getStatic "J_javax_microedition_lcdui_Font" "STYLE_BOLD"), (JV.int 26)])])
        let mut l_w : JV := (JR.asI (<- JR.add (<- JR.call (<- JR.call l_g "getFont_0" #[]) "stringWidth_1" #[l_message]) (JV.int 22)))
        let _ := (<- JR.callStatic "GDSettingsDialog" "box_6" #[l_g, (<- JR.sub l_x (<- JR.div l_w (JV.int 2))), (<- JR.sub l_y (JV.int 20)), l_w, (JV.int 40), (JV.int (JR.wrapI 0x18354e))])
        let _ := (<- JR.callStatic "GDSettingsDialog" "center_4" #[l_g, l_message, l_x, l_y])
        pure ()
    finally
        let _ := (<- JR.call l_g "setFont_1" #[l_font])
        let _ := (<- JR.call l_g "setColor_1" #[l_color])
        pure ()
    pure JV.null


def m_paint_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_g : JV := (JR.arg jargs 0)
    let mut l_x : JV := (JR.asI (JR.arg jargs 1))
    let mut l_y : JV := (JR.asI (JR.arg jargs 2))
    let mut l_original : JV := (<- JR.call l_g "getFont_0" #[])
    let mut l_color : JV := (JR.asI (<- JR.call l_g "getColor_0" #[]))
    let mut l_width : JV := (JR.asI (<- JR.aget (<- JR.getField this "bounds") (JV.int 0)))
    let mut l_height : JV := (JR.asI (<- JR.aget (<- JR.getField this "bounds") (JV.int 1)))
    try
        let _ := (<- JR.call l_g "setFont_1" #[(<- JR.callStatic "J_javax_microedition_lcdui_Font" "getFont_3" #[(<- JR.getStatic "J_javax_microedition_lcdui_Font" "FACE_SYSTEM"), (<- JR.getStatic "J_javax_microedition_lcdui_Font" "STYLE_BOLD"), (JV.int 22)])])
        if JR.truth (<- JR.getField this "counter") then
            let _ := (<- JR.callStatic "GDSettingsDialog" "box_6" #[l_g, (<- JR.add l_x (JV.int 5)), (<- JR.add l_y (JV.int 5)), (<- JR.sub l_width (JV.int 10)), (<- JR.sub l_height (JV.int 10)), (JV.int (JR.wrapI 0x162944))])
            let _ := (<- JR.call this "glyph_5" #[l_g, (<- JR.getField this "title"), (<- JR.add l_x (JV.int 13)), (<- JR.add l_y (JV.int 7)), (JV.int 32)])
            let _ := (<- JR.callStatic "GDSettingsDialog" "text_5" #[l_g, (<- JR.callStatic "Integer" "toString_1" #[(<- JR.getField this "amount")]), (<- JR.add l_x (JV.int 51)), (<- JR.add l_y (<- JR.div l_height (JV.int 2))), (JV.int (JR.wrapI 0xffffff))])
            return JV.null
        let _ := (<- JR.callStatic "GDSettingsDialog" "box_6" #[l_g, (<- JR.add l_x (JV.int 15)), (<- JR.add l_y (JV.int 15)), (<- JR.sub l_width (JV.int 30)), (<- JR.sub l_height (JV.int 30)), (JV.int (JR.wrapI 0x18263a))])
        let _ := (<- JR.call l_g "setFont_1" #[(<- JR.callStatic "J_javax_microedition_lcdui_Font" "getFont_3" #[(<- JR.getStatic "J_javax_microedition_lcdui_Font" "FACE_SYSTEM"), (<- JR.getStatic "J_javax_microedition_lcdui_Font" "STYLE_BOLD"), (JV.int 30)])])
        let _ := (<- JR.callStatic "GDSettingsDialog" "text_5" #[l_g, (<- JR.getField this "title"), (<- JR.add l_x (<- JR.aget (<- JR.getField this "bounds") (JV.int 5))), (<- JR.add l_y (JV.int 64)), (JV.int (JR.wrapI 0xffffff))])
        let _ := (<- JR.call l_g "setFont_1" #[(<- JR.callStatic "J_javax_microedition_lcdui_Font" "getFont_3" #[(<- JR.getStatic "J_javax_microedition_lcdui_Font" "FACE_SYSTEM"), (<- JR.getStatic "J_javax_microedition_lcdui_Font" "STYLE_BOLD"), (JV.int 22)])])
        let _ := (<- JR.callStatic "GDSettingsDialog" "text_5" #[l_g, (<- JR.concat (<- JR.concat (<- JR.concat (JV.str "Coins ") (<- JR.call this "money_1" #[(JV.str "Coins")])) (JV.str "     Gems ")) (<- JR.call this "money_1" #[(JV.str "Gems")])), (<- JR.add l_x (<- JR.div l_width (JV.int 2))), (<- JR.add l_y (JV.int 64)), (JV.int (JR.wrapI 0xfadb77))])
        let _ := (<- JR.callStatic "GDSettingsDialog" "box_6" #[l_g, (<- JR.add l_x (<- JR.aget (<- JR.getField this "bounds") (JV.int 13))), (<- JR.add l_y (<- JR.aget (<- JR.getField this "bounds") (JV.int 14))), (<- JR.aget (<- JR.getField this "bounds") (JV.int 15)), (<- JR.aget (<- JR.getField this "bounds") (JV.int 16)), (JV.int (JR.wrapI 0x9b4564))])
        let _ := (<- JR.callStatic "GDSettingsDialog" "center_4" #[l_g, (JV.str "X"), (<- JR.add (<- JR.add l_x (<- JR.aget (<- JR.getField this "bounds") (JV.int 13))) (<- JR.div (<- JR.aget (<- JR.getField this "bounds") (JV.int 15)) (JV.int 2))), (<- JR.add (<- JR.add l_y (<- JR.aget (<- JR.getField this "bounds") (JV.int 14))) (<- JR.div (<- JR.aget (<- JR.getField this "bounds") (JV.int 16)) (JV.int 2)))])
        if JR.truth (<- JR.gt (<- JR.call (<- JR.getField this "groups") "size_0" #[]) (JV.int 1)) then
            if true then
                let mut l_i : JV := (JR.asI (JV.int 0))
                repeat
                    if !(JR.truth (<- JR.lt l_i (<- JR.call (<- JR.getField this "groups") "size_0" #[]))) then break
                    let mut l_tab : JV := (JR.asI (<- JR.add (<- JR.add l_x (<- JR.aget (<- JR.getField this "bounds") (JV.int 9))) (<- JR.mul l_i ((<- JR.add (<- JR.aget (<- JR.getField this "bounds") (JV.int 11)) (<- JR.aget (<- JR.getField this "bounds") (JV.int 4)))))))
                    let _ := (<- JR.callStatic "GDSettingsDialog" "box_6" #[l_g, l_tab, (<- JR.add l_y (<- JR.aget (<- JR.getField this "bounds") (JV.int 10))), (<- JR.aget (<- JR.getField this "bounds") (JV.int 11)), (<- JR.aget (<- JR.getField this "bounds") (JV.int 12)), (<- JR.cond (<- JR.eq (<- JR.getField this "page") l_i) (do pure (JV.int (JR.wrapI 0x3574aa))) (do pure (JV.int (JR.wrapI 0x324763))))])
                    let _ := (<- JR.callStatic "GDSettingsDialog" "center_4" #[l_g, (<- JR.call (<- JR.getField this "groups") "get_1" #[l_i]), (<- JR.add l_tab (<- JR.div (<- JR.aget (<- JR.getField this "bounds") (JV.int 11)) (JV.int 2))), (<- JR.add (<- JR.add l_y (<- JR.aget (<- JR.getField this "bounds") (JV.int 10))) (<- JR.div (<- JR.aget (<- JR.getField this "bounds") (JV.int 12)) (JV.int 2)))])
                    l_i := (JR.inc l_i)
                    pure ()
                pure ()
            pure ()
        let mut l_available : JV := (JR.asI (JV.int 0))
        for jeach4 in (<- JR.elements (<- JR.getField this "items")) do
            let mut l_item : JV := jeach4
            if JR.truth (JR.not (<- JR.call this "current_1" #[l_item])) then
                continue
            let jtemp6 : JV := l_available
            l_available := (JR.inc jtemp6)
            let mut l_index : JV := (JR.asI (<- JR.sub jtemp6 (<- JR.getField this "offset")))
            if JR.truth (<- JR.lt l_index (JV.int 0)) then
                continue
            if JR.truth (<- JR.ge l_index (<- JR.call this "capacity_0" #[])) then
                break
            let _ := (<- JR.call this "paintRow_4" #[l_g, l_item, (<- JR.add l_x (<- JR.call this "left_1" #[l_index])), (<- JR.add l_y (<- JR.call this "top_1" #[l_index]))])
            pure ()
        let mut l_count : JV := (JR.asI (<- JR.call this "visibleCount_0" #[]))
        if JR.truth (<- JR.gt l_count (<- JR.call this "capacity_0" #[])) then
            let mut l_edge : JV := (JR.asI (<- JR.sub (<- JR.add l_x l_width) (JV.int 61)))
            let _ := (<- JR.callStatic "GDSettingsDialog" "box_6" #[l_g, l_edge, (<- JR.add l_y (<- JR.aget (<- JR.getField this "bounds") (JV.int 6))), (JV.int 39), (JV.int 50), (JV.int (JR.wrapI 0x316eaf))])
            let _ := (<- JR.callStatic "GDSettingsDialog" "center_4" #[l_g, (JV.str "^"), (<- JR.add l_edge (JV.int 20)), (<- JR.add (<- JR.add l_y (<- JR.aget (<- JR.getField this "bounds") (JV.int 6))) (JV.int 25))])
            let _ := (<- JR.callStatic "GDSettingsDialog" "box_6" #[l_g, l_edge, (<- JR.sub (<- JR.add l_y l_height) (JV.int 89)), (JV.int 39), (JV.int 50), (JV.int (JR.wrapI 0x316eaf))])
            let _ := (<- JR.callStatic "GDSettingsDialog" "center_4" #[l_g, (JV.str "v"), (<- JR.add l_edge (JV.int 20)), (<- JR.sub (<- JR.add l_y l_height) (JV.int 64))])
            let _ := (<- JR.callStatic "GDSettingsDialog" "text_5" #[l_g, (<- JR.concat (<- JR.concat (<- JR.concat (<- JR.concat ((<- JR.add (<- JR.getField this "offset") (JV.int 1))) (JV.str " - ")) (<- JR.callStatic "Math" "min_2" #[l_count, (<- JR.add (<- JR.getField this "offset") (<- JR.call this "capacity_0" #[]))])) (JV.str " / ")) l_count), (<- JR.add l_x (<- JR.aget (<- JR.getField this "bounds") (JV.int 5))), (<- JR.add l_y (JV.int 139)), (JV.int (JR.wrapI 0xb5deff))])
            pure ()
        pure ()
    finally
        let _ := (<- JR.call l_g "setFont_1" #[l_original])
        let _ := (<- JR.call l_g "setColor_1" #[l_color])
        pure ()
    pure JV.null


def jinit_4 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_title : JV := (JR.arg jargs 0)
    let mut l_counter : JV := (JR.arg jargs 1)
    let mut l_autoEquip : JV := (JR.arg jargs 2)
    let mut l_bounds : JV := (JR.arg jargs 3)
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    JR.setField this "title" l_title
    JR.setField this "counter" l_counter
    JR.setField this "autoEquip" l_autoEquip
    JR.setField this "bounds" l_bounds
    pure this

initialize JR.registerClass {
    name := "GDShopDialog",
    javaName := "org.allbinary.game.canvas.GDShopDialog",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("items", JV.null), ("groups", JV.null), ("byId", JV.null), ("equipped", JV.null), ("balances", JV.null), ("icons", JV.null), ("bounds", JV.null), ("title", JV.null), ("counter", (JV.bool false)), ("autoEquip", (JV.bool false)), ("page", (JV.int 0)), ("offset", (JV.int 0)), ("amount", (JV.int 0)), ("last", (JV.long 0)), ("closed", (JV.long 0)), ("bought", JV.null), ("failure", JV.null)],
    statics := #[("EMPTY", JV.null)],
    methods := #[
        ("icon_2", #["String", "GDWorldImageArr"], false, m_icon_2), 
        ("money_1", #["String"], false, m_money_1), 
        ("amount_0", #[], false, m_amount_0), 
        ("count_0", #[], false, m_count_0), 
        ("level_1", #["String"], false, m_level_1), 
        ("image_1", #["String"], false, m_image_1), 
        ("equipped_1", #["String"], false, m_equipped_1), 
        ("failure_0", #[], false, m_failure_0), 
        ("bought_0", #[], false, m_bought_0), 
        ("closed_1", #["long"], false, m_closed_1), 
        ("known_1", #["String"], false, m_known_1), 
        ("item_1", #["String"], false, m_item_1), 
        ("money_2", #["String", "int"], false, m_money_2), 
        ("amount_1", #["int"], false, m_amount_1), 
        ("reset_1", #["GDGameLayer"], false, m_reset_1), 
        ("add_6", #["String", "String", "String", "int", "String", "String"], false, m_add_6), 
        ("equip_1", #["Item"], false, m_equip_1), 
        ("save_0", #[], false, m_save_0), 
        ("load_1", #["String"], false, m_load_1), 
        ("open_2", #["GDGameLayer", "long"], false, m_open_2), 
        ("spendTokens_1", #["Item"], false, m_spendTokens_1), 
        ("current_1", #["Item"], false, m_current_1), 
        ("columns_0", #[], false, m_columns_0), 
        ("rowHeight_0", #[], false, m_rowHeight_0), 
        ("capacity_0", #[], false, m_capacity_0), 
        ("left_1", #["int"], false, m_left_1), 
        ("top_1", #["int"], false, m_top_1), 
        ("visibleCount_0", #[], false, m_visibleCount_0), 
        ("input_2", #["GDInstructionState", "GDGameLayer"], false, m_input_2), 
        ("glyph_5", #["Graphics", "String", "int", "int", "int"], false, m_glyph_5), 
        ("paintRow_4", #["Graphics", "Item", "int", "int"], false, m_paintRow_4), 
        ("paintNotice_4", #["Graphics", "int", "int", "String"], true, m_paintNotice_4), 
        ("paint_3", #["Graphics", "int", "int"], false, m_paint_3), 
        ("jinit_4", #["String", "boolean", "boolean", "intArr"], false, jinit_4)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GDShopDialog


namespace jclass_GDShopDialog_Item

def jfields (this : JV) : JM JV := do
    JR.setField this "currency" (JV.str "Coins")
    JR.setField this "lockReason" (JV.str "")
    JR.setField this "multiplier" (JR.asD (JV.double 1.0))
    JR.setField this "max" (JR.asI (JV.int 1))
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_price_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JR.asI (JR.toI (<- JR.callStatic "Math" "min_2" #[(<- JR.getStatic "Integer" "MAX_VALUE"), (<- JR.callStatic "Math" "round_1" #[(<- JR.mul (JR.toD (<- JR.getField this "base")) (<- JR.callStatic "Math" "pow_2" #[(<- JR.getField this "multiplier"), (<- JR.getField this "level")]))])])))


def m_maxed_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.cand (<- JR.gt (<- JR.getField this "max") (JV.int 0)) (do pure (<- JR.ge (<- JR.getField this "level") (<- JR.getField this "max"))))


def jinit_6 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_id : JV := (JR.arg jargs 0)
    let mut l_title : JV := (JR.arg jargs 1)
    let mut l_description : JV := (JR.arg jargs 2)
    let mut l_price : JV := (JR.asI (JR.arg jargs 3))
    let mut l_icon : JV := (JR.arg jargs 4)
    let mut l_category : JV := (JR.arg jargs 5)
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    JR.setField this "id" l_id
    JR.setField this "title" l_title
    JR.setField this "description" l_description
    JR.setField this "base" (JR.asI (<- JR.callStatic "Math" "max_2" #[(JV.int 0), l_price]))
    JR.setField this "icon" l_icon
    JR.setField this "category" l_category
    pure this

initialize JR.registerClass {
    name := "GDShopDialog_Item",
    javaName := "org.allbinary.game.canvas.GDShopDialog$Item",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("id", JV.null), ("title", JV.null), ("description", JV.null), ("icon", JV.null), ("category", JV.null), ("base", (JV.int 0)), ("currency", JV.null), ("lockReason", JV.null), ("multiplier", (JV.double 0.0)), ("level", (JV.int 0)), ("max", (JV.int 0)), ("equip", (JV.bool false)), ("locked", (JV.bool false))],
    statics := #[],
    methods := #[
        ("price_0", #[], false, m_price_0), 
        ("maxed_0", #[], false, m_maxed_0), 
        ("jinit_6", #["String", "String", "String", "int", "String", "String"], false, jinit_6)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GDShopDialog_Item


