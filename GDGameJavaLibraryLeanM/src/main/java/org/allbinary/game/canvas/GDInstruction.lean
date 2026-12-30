-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_GDInstruction

def jfields (this : JV) : JM JV := do
    JR.setField this "creationBindings" (<- JR.new "ArrayList" #[])
    JR.setField this "orbitDefaults" (<- JR.getStatic "GDInstruction" "NO_ORBIT")
    JR.setField this "namedObjects" (<- JR.new "HashMap" #[])
    JR.setField this "dungeonImages" (<- JR.new "HashMap" #[])
    JR.setField this "sliceImages" (<- JR.new "HashMap" #[])
    JR.setField this "recolorImages" (<- JR.getStatic "GDInstruction" "NO_RECOLOR_IMAGES")
    JR.setField this "recolorNames" (<- JR.getStatic "GDInstruction" "NO_RECOLOR_NAMES")
    JR.setField this "targetCollision" (JR.asI (JV.int (-1)))
    JR.setField this "collisionContext" (<- JR.getStatic "GDInstruction" "NO_PICK")
    JR.setField this "createSource" (<- JR.getStatic "GDInstruction" "NO_PICK")
    JR.setField this "collisionActionOffset" (JR.asI (JV.int (-1)))
    JR.setField this "choiceBounds" (<- JR.newArray "I" 1 #[(JV.int 0)])
    JR.setField this "choiceName" (JV.str "")
    JR.setField this "selectionBoxes" (<- JR.newArray "L" 1 #[(JV.int 0)])
    JR.setField this "floodTiles" (<- JR.newArray "L" 1 #[(JV.int 0)])
    JR.setField this "bubble" (<- JR.getStatic "GDChatBubble" "NONE")
    JR.setField this "bubbleText" (<- JR.newArray "L" 1 #[(JV.int 0)])
    JR.setField this "bubbleInitial" (<- JR.newArray "L" 1 #[(JV.int 0)])
    JR.setField this "resultNode" (JR.asI (JV.int (-1)))
    JR.setField this "saveBindings" (<- JR.getStatic "GDInstruction" "NO_SAVE_BINDINGS")
    JR.setField this "sceneConditionArguments" (JR.asI (JV.int (-1)))
    JR.setField this "directoryResult" (JV.str "")
    JR.setField this "testerControls" (<- JR.getStatic "GDInstruction" "NO_TESTER_CONTROLS")
    JR.setField this "absorptionSource" (JR.asI (JV.int (-1)))
    JR.setField this "absorptionTarget" (JR.asI (JV.int (-1)))
    JR.setField this "numberFilters" (<- JR.new "ArrayList" #[])
    JR.setField this "stringFilters" (<- JR.new "ArrayList" #[])
    JR.setField this "captionFilters" (<- JR.new "ArrayList" #[])
    JR.setField this "behaviorExpressions" (<- JR.new "HashMap" #[])
    JR.setField this "behaviorDefaults" (<- JR.getStatic "GDInstruction" "NO_DEFAULTS")
    JR.setField this "healthDefaults" (<- JR.getStatic "GDInstruction" "NO_HEALTH_DEFAULTS")
    JR.setField this "buttonFilter" (JV.str "")
    JR.setField this "objectSlot" (JR.asI (JV.int (-1)))
    JR.setField this "collisionSlot" (JR.asI (JV.int (-1)))
    JR.setField this "pairFrame" (JR.asJ (JR.toJ (JV.int (-1))))
    JR.setField this "cameraPointer" (JR.asI (JV.int (-1)))
    JR.setField this "spawnTarget" (<- JR.newArray "L" 1 #[(JV.int 1)])
    JR.setField this "rayMasks" (<- JR.getStatic "GDInstruction" "NO_MASKS")
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "GDInstruction" "NO_PICK" (<- JR.newArray "L" 1 #[(JV.int 0)])
    JR.setStatic "GDInstruction" "NO_ORBIT" (<- JR.new "GDInstructionState_Orbit" #[])
    JR.setStatic "GDInstruction" "NO_RECOLOR_IMAGES" (<- JR.newArray "L" 2 #[(JV.int 0), (JV.int 0)])
    JR.setStatic "GDInstruction" "NO_RECOLOR_NAMES" (<- JR.newArray "L" 2 #[(JV.int 0), (JV.int 0)])
    JR.setStatic "GDInstruction" "NO_SAVE_BINDINGS" (<- JR.new "GDSceneSave_Definition" #[])
    JR.setStatic "GDInstruction" "NO_TESTER_CONTROLS" (<- JR.newArray "L" 2 #[(JV.int 0), (JV.int 0)])
    JR.setStatic "GDInstruction" "NO_DEFAULTS" (<- JR.newArray "L" 1 #[(JV.int 0)])
    JR.setStatic "GDInstruction" "NO_HEALTH_DEFAULTS" (<- JR.newArray "L" 2 #[(JV.int 0), (JV.int 0)])
    JR.setStatic "GDInstruction" "NO_CONTACT" (<- JR.newArray "D" 1 #[(JV.int 0)])
    JR.setStatic "GDInstruction" "NO_MASKS" (<- JR.newArray "L" 1 #[(JV.int 0)])
    pure JV.null


def m_withDungeonObject_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_name : JV := (JR.arg jargs 0)
    let mut l_image : JV := (JR.arg jargs 1)
    let mut l_binding : JV := (JR.arg jargs 2)
    let _ := (<- JR.call (<- JR.getField this "dungeonImages") "put_2" #[l_name, l_image])
    return (<- JR.call this "withNamedObject_2" #[l_name, l_binding])


def m_withRecolorFrames_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_names : JV := (JR.arg jargs 0)
    JR.setField this "recolorNames" l_names
    return this


def m_recolor_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_layer : JV := (JR.arg jargs 0)
    if JR.truth (<- JR.eq (<- JR.alen (<- JR.getField this "recolorImages")) (JV.int 0)) then
        if JR.truth (<- JR.eq (<- JR.alen (<- JR.getField this "recolorNames")) (JV.int 0)) then
            throw (<- JR.new "IllegalStateException" #[(<- JR.concat (JV.str "Missing Recolorizer frames ") (<- JR.getField (<- JR.getField l_layer "gdObject") "name"))])
        let mut l_images : JV := (<- JR.newArray "L" 2 #[(<- JR.alen (<- JR.getField this "recolorNames"))])
        if true then
            let mut l_i : JV := (JR.asI (JV.int 0))
            repeat
                if !(JR.truth (<- JR.lt l_i (<- JR.alen (<- JR.getField this "recolorNames")))) then break
                let mut l_names : JV := (<- JR.aget (<- JR.getField this "recolorNames") l_i)
                if JR.truth (<- JR.eq (<- JR.alen l_names) (JV.int 0)) then
                    throw (<- JR.new "IllegalStateException" #[(<- JR.concat (JV.str "Empty Recolorizer animation ") l_i)])
                JR.aset l_images l_i (<- JR.newArray "L" 1 #[(<- JR.alen l_names)])
                if true then
                    let mut l_j : JV := (JR.asI (JV.int 0))
                    repeat
                        if !(JR.truth (<- JR.lt l_j (<- JR.alen l_names))) then break
                        JR.aset (<- JR.aget l_images l_i) l_j (<- JR.aget (<- JR.call (<- JR.getInherited this "GDInstruction" "state") "worldImage_1" #[(<- JR.aget l_names l_j)]) (JV.int 0))
                        l_j := (JR.inc l_j)
                        pure ()
                    pure ()
                l_i := (JR.inc l_i)
                pure ()
            pure ()
        JR.setField this "recolorImages" l_images
        pure ()
    let mut l_from : JV := (JR.asI (<- JR.callStatic "GDInstruction" "tintColor_1" #[(<- JR.call this "s_1" #[(JV.int 2)])]))
    let mut l_to : JV := (JR.asI (<- JR.cond (<- JR.call (<- JR.call this "p_1" #[(JV.int 3)]) "contains_1" #[(JV.str "RandomColor::")]) (do pure (<- JR.call (<- JR.getInherited this "GDInstruction" "util") "Random_1" #[(JV.int (JR.wrapI 0xffffff))])) (do pure (<- JR.callStatic "GDInstruction" "tintColor_1" #[(<- JR.call this "s_1" #[(JV.int 3)])]))))
    JR.setField l_layer "recolorizer" (<- JR.new "GDRecolorizer" #[(<- JR.getField l_layer "recolorizer"), (<- JR.getField this "recolorImages"), (<- JR.new "GDRecolorizer_Rule" #[l_from, l_to, (<- JR.call this "n_1" #[(JV.int 4)]), (<- JR.call this "n_1" #[(JV.int 5)]), (<- JR.call this "n_1" #[(JV.int 6)])])])
    pure JV.null


def m_withSliceSource_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_name : JV := (JR.arg jargs 0)
    let mut l_resource : JV := (JR.arg jargs 1)
    let _ := (<- JR.call (<- JR.getField this "sliceImages") "put_2" #[l_name, l_resource])
    return this


def m_sliceObjects_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_picked : JV := (JR.arg jargs 0)
    let mut l_factory : JV := (<- JR.call (<- JR.getField this "namedObjects") "get_1" #[(<- JR.call this "p_1" #[(JV.int 2)])])
    if JR.truth (<- JR.eq l_factory JV.null) then
        return (JV.bool false)
    let _ := (<- JR.callInherited this "GDInstruction" "collect_2" #[(<- JR.call this "p_1" #[(JV.int 1)]), (<- JR.getInherited this "GDInstruction" "selection")])
    if JR.truth (<- JR.call (<- JR.getInherited this "GDInstruction" "selection") "isEmpty_0" #[]) then
        return (JV.bool false)
    let mut l_source : JV := (<- JR.callInherited this "GDInstruction" "sourceLayer_1" #[(<- JR.getInherited this "GDInstruction" "selection")])
    if JR.truth (<- JR.cor (<- JR.eq l_source JV.null) (do pure (JR.not (<- JR.call l_source "isVisible_0" #[])))) then
        return (JV.bool false)
    let mut l_path : JV := (<- JR.call (<- JR.getField this "sliceImages") "get_1" #[(<- JR.getField (<- JR.getField l_source "gdObject") "name")])
    if JR.truth (<- JR.cor (<- JR.eq l_path JV.null) (do pure (<- JR.call l_path "isEmpty_0" #[]))) then
        return (JV.bool false)
    let mut l_image : JV := (<- JR.callStatic "GDWorldImage" "load_1" #[l_path])
    let mut l_width : JV := (JR.asI (<- JR.getField (<- JR.getField l_source "gdObject") "width"))
    let mut l_height : JV := (JR.asI (<- JR.getField (<- JR.getField l_source "gdObject") "height"))
    let mut l_columns : JV := (JR.asI (<- JR.callStatic "Math" "max_2" #[(JV.int 1), (JR.toI (<- JR.call this "n_1" #[(JV.int 3)]))]))
    let mut l_rows : JV := (JR.asI (<- JR.callStatic "Math" "max_2" #[(JV.int 1), (JR.toI (<- JR.call this "n_1" #[(<- JR.cond (<- JR.call (<- JR.call this "p_1" #[(JV.int 6)]) "isEmpty_0" #[]) (do pure (JV.int 4)) (do pure (JV.int 6)))]))]))
    let mut l_dx : JV := (JR.asI (<- JR.callStatic "Math" "max_2" #[(JV.int 1), (<- JR.callStatic "Math" "round_1" #[(<- JR.div (JR.toF l_width) (JR.toF l_columns))])]))
    let mut l_dy : JV := (JR.asI (<- JR.callStatic "Math" "max_2" #[(JV.int 1), (<- JR.callStatic "Math" "round_1" #[(<- JR.div (JR.toF l_height) (JR.toF l_rows))])]))
    let mut l_pixels : JV := (<- JR.newArray "I" 1 #[(<- JR.mul (<- JR.call l_image "getWidth_0" #[]) (<- JR.call l_image "getHeight_0" #[]))])
    let _ := (<- JR.call l_image "getRGB_7" #[l_pixels, (JV.int 0), (<- JR.call l_image "getWidth_0" #[]), (JV.int 0), (JV.int 0), (<- JR.call l_image "getWidth_0" #[]), (<- JR.call l_image "getHeight_0" #[])])
    let mut l_surface : JV := (<- JR.arrayOf "L" #[(<- JR.new "GDWorldImage" #[(<- JR.callStatic "J_javax_microedition_lcdui_Image" "createRGBImage_4" #[(<- JR.arrayOf "I" #[(JV.int (JR.wrapI 0xffffffff))]), (JV.int 1), (JV.int 1), (JV.bool true)])])])
    let mut l_created : JV := (JV.bool false)
    if true then
        let mut l_y : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_y l_height)) then break
            let mut l_h : JV := (JR.asI (<- JR.callStatic "Math" "min_2" #[(<- JR.sub l_height l_y), l_dy]))
            let mut l_scan : JV := (JR.asI (<- JR.mul (<- JR.div (<- JR.mul ((<- JR.add l_y (<- JR.div l_h (JV.int 2)))) (<- JR.call l_image "getHeight_0" #[])) l_height) (<- JR.call l_image "getWidth_0" #[])))
            if true then
                let mut l_x : JV := (JR.asI (JV.int 0))
                let mut jfor3 := true
                repeat
                    if !jfor3 then
                        l_x := (JR.castLike l_x (<- JR.add l_x l_dx))
                        pure ()
                    jfor3 := false
                    if !(JR.truth (<- JR.lt l_x l_width)) then break
                    let mut l_w : JV := (JR.asI (<- JR.callStatic "Math" "min_2" #[(<- JR.sub l_width l_x), l_dx]))
                    let mut l_pixel : JV := (JR.asI (<- JR.aget l_pixels (<- JR.add l_scan (<- JR.div (<- JR.mul ((<- JR.add l_x (<- JR.div l_w (JV.int 2)))) (<- JR.call l_image "getWidth_0" #[])) l_width))))
                    if JR.truth (<- JR.eq ((<- JR.ushr l_pixel (JV.int 24))) (JV.int 0)) then
                        continue
                    let mut l_part : JV := (<- JR.call l_factory "create_4" #[(<- JR.getInherited this "GDInstruction" "state"), (<- JR.add (<- JR.call (<- JR.getField l_source "gdObject") "X_0" #[]) l_x), (<- JR.add (<- JR.call (<- JR.getField l_source "gdObject") "Y_0" #[]) l_y), (<- JR.getField (<- JR.getField l_source "gdObject") "gdLayerName")])
                    let _ := (<- JR.call (<- JR.getField l_part "gdObject") "updateSize_2" #[l_w, l_h])
                    let _ := (<- JR.call l_part "updateSize_0" #[])
                    JR.setField l_part "worldImage" l_surface
                    JR.setField (<- JR.getField l_part "gdObject") "basicColor" (<- JR.call (<- JR.getInherited this "GDInstruction" "util") "createTint_1" #[l_pixel])
                    let _ := (<- JR.call l_part "setBasicColor_1" #[(<- JR.getField (<- JR.getField l_part "gdObject") "basicColor")])
                    let _ := (<- JR.call (<- JR.getField l_part "linkedGDGameLayerList") "add_1" #[l_source])
                    let _ := (<- JR.call (<- JR.getField l_source "linkedGDGameLayerList") "add_1" #[l_part])
                    let _ := (<- JR.call this "pick_2" #[l_picked, l_part])
                    l_created := (JV.bool true)
                    pure ()
                pure ()
            l_y := (JR.castLike l_y (<- JR.add l_y l_dy))
            pure ()
        pure ()
    return l_created


def m_withNamedObject_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_name : JV := (JR.arg jargs 0)
    let mut l_binding : JV := (JR.arg jargs 1)
    let _ := (<- JR.call (<- JR.getField this "namedObjects") "put_2" #[l_name, l_binding])
    return this


def m_withMaskAnchor_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_x : JV := (JR.asD (JR.arg jargs 0))
    let mut l_y : JV := (JR.asD (JR.arg jargs 1))
    JR.setField this "maskAnchorX" (JR.asD l_x)
    JR.setField this "maskAnchorY" (JR.asD l_y)
    return this


def m_withCreateSource_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_context : JV := (JR.arg jargs 0)
    JR.setField this "createSource" l_context
    return this


def m_withCollisionActionContext_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_context : JV := (JR.arg jargs 0)
    let mut l_secondOffset : JV := (JR.asI (JR.arg jargs 1))
    JR.setField this "collisionContext" l_context
    JR.setField this "collisionActionOffset" (JR.asI l_secondOffset)
    return this


def m_withCollisionTargets_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_node : JV := (JR.asI (JR.arg jargs 0))
    let mut l_context : JV := (JR.arg jargs 1)
    JR.setField this "targetCollision" (JR.asI l_node)
    JR.setField this "collisionContext" l_context
    return this


def m_withChoices_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_name : JV := (JR.arg jargs 0)
    let mut l_bounds : JV := (JR.arg jargs 1)
    JR.setField this "choiceName" l_name
    JR.setField this "choiceBounds" l_bounds
    return this


def m_withDrawingStyle_0 (this : JV) (jargs : Array JV) : JM JV := do
    JR.setField this "drawingStyle" (JV.bool true)
    return this


def m_withSelectionBox_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_binding : JV := (JR.arg jargs 0)
    let mut l_color : JV := (JR.asI (JR.arg jargs 1))
    JR.setField this "selectionBoxes" (<- JR.arrayOf "L" #[l_binding])
    JR.setField this "boxColor" (JR.asI l_color)
    return this


def m_gridCell_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_snap : JV := (<- JR.call (<- JR.getField this "type") "equals_1" #[(JV.str "TileMapTools::SnapOnTile")])
    let mut l_remove : JV := (<- JR.call (<- JR.getField this "type") "equals_1" #[(JV.str "TileMapTools::RemoveTileAtObject")])
    let mut l_cursorIndex : JV := (JR.asI (<- JR.cond (<- JR.cor l_snap (do pure l_remove)) (do pure (JV.int 1)) (do pure (JV.int 3))))
    let _ := (<- JR.callInherited this "GDInstruction" "collect_2" #[(<- JR.call this "p_1" #[l_cursorIndex]), (<- JR.getInherited this "GDInstruction" "selection")])
    let mut l_maps : JV := (<- JR.new "ArrayList" #[])
    let _ := (<- JR.callInherited this "GDInstruction" "collect_2" #[(<- JR.call this "p_1" #[(<- JR.add l_cursorIndex (JV.int 1))]), l_maps])
    if JR.truth (<- JR.cor (<- JR.call l_maps "isEmpty_0" #[]) (do pure (<- JR.call (<- JR.getInherited this "GDInstruction" "selection") "isEmpty_0" #[]))) then
        return (JV.bool false)
    let mut l_map : JV := (<- JR.call l_maps "get_1" #[(JV.int 0)])
    let mut l_cursor : JV := (<- JR.callInherited this "GDInstruction" "sourceLayer_1" #[(<- JR.getInherited this "GDInstruction" "selection")])
    let mut l_cell : JV := (JR.asI (<- JR.call (<- JR.getField l_map "grid") "at_2" #[l_map, l_cursor]))
    if JR.truth l_snap then
        let _ := (<- JR.call (<- JR.getField l_map "grid") "snap_3" #[l_map, l_cursor, l_cell])
        pure ()
    else
        if JR.truth l_remove then
            let _ := (<- JR.call (<- JR.getField l_map "grid") "set_3" #[l_map, l_cell, (JV.int (-1))])
            pure ()
        else
            if JR.truth (<- JR.call (<- JR.getField this "type") "equals_1" #[(JV.str "TileMapTools::TileIdAtObject")]) then
                return (<- JR.ne (<- JR.getField this "inverted") ((<- JR.cand (<- JR.ge l_cell (JV.int 0)) (do pure (<- JR.call this "matches_2" #[(<- JR.call (<- JR.getField l_map "grid") "id_1" #[l_cell]), (JV.int 1)])))))
            else
                let _ := (<- JR.call (<- JR.getField l_map "grid") "set_3" #[l_map, l_cell, (JR.toI (<- JR.call this "adjusted_2" #[(<- JR.call (<- JR.getField l_map "grid") "id_1" #[l_cell]), (JV.int 1)]))])
                pure ()
    return (JV.bool true)


def m_withMotionSetting_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_initial : JV := (JR.asD (JR.arg jargs 0))
    JR.setField this "initialMotionSetting" (JR.asD l_initial)
    return this


def m_withRoomView_0 (this : JV) (jargs : Array JV) : JM JV := do
    JR.setField this "roomView" (JV.bool true)
    return this


def m_withFloodTiles_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_tiles : JV := (JR.arg jargs 0)
    JR.setField this "floodTiles" (<- JR.arrayOf "L" #[l_tiles])
    return this


def m_withBubbleText_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_binding : JV := (JR.arg jargs 0)
    let mut l_initial : JV := (JR.arg jargs 1)
    let mut l_count : JV := (JR.asI (<- JR.alen (<- JR.getField this "bubbleText")))
    let mut l_labels : JV := (<- JR.newArray "L" 1 #[(<- JR.add l_count (JV.int 1))])
    let mut l_initialValues : JV := (<- JR.newArray "L" 1 #[(<- JR.add l_count (JV.int 1))])
    let _ := (<- JR.callStatic "System" "arraycopy_5" #[(<- JR.getField this "bubbleText"), (JV.int 0), l_labels, (JV.int 0), l_count])
    let _ := (<- JR.callStatic "System" "arraycopy_5" #[(<- JR.getField this "bubbleInitial"), (JV.int 0), l_initialValues, (JV.int 0), l_count])
    JR.aset l_labels l_count l_binding
    JR.aset l_initialValues l_count l_initial
    JR.setField this "bubbleText" l_labels
    JR.setField this "bubbleInitial" l_initialValues
    return this


def m_withBubbleColor_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_background : JV := (JR.arg jargs 0)
    let mut l_tag : JV := (JR.arg jargs 1)
    JR.setField this "bubble" (<- JR.new "GDChatBubble" #[l_background, l_tag])
    return this


def m_bubbleString_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_index : JV := (JR.asI (JR.arg jargs 0))
    if JR.truth (<- JR.ge l_index (<- JR.alen (<- JR.getField this "bubbleText"))) then
        return (JV.str "")
    let mut l_label : JV := (<- JR.aget (<- JR.getField this "bubbleText") l_index)
    if JR.truth (<- JR.eq (<- JR.call (<- JR.getField l_label "instances") "size_0" #[]) (JV.int 0)) then
        let mut l_layer : JV := (<- JR.call l_label "create_4" #[(<- JR.getInherited this "GDInstruction" "state"), (JV.int 0), (JV.int 0), (<- JR.call this "s_1" #[(JV.int 5)])])
        let _ := (<- JR.call l_layer "setText_1" #[(<- JR.aget (<- JR.getField this "bubbleInitial") l_index)])
        pure ()
    let mut l_layer : JV := (<- JR.call (<- JR.getField l_label "instances") "get_1" #[(JV.int 0)])
    if JR.truth (<- JR.eq l_index (JV.int 0)) then
        JR.setField l_layer "chatBubble" (<- JR.getField this "bubble")
        pure ()
    else
        let _ := (<- JR.call (<- JR.getField this "bubble") "nameLayer_1" #[l_layer])
        let _ := (<- JR.call (<- JR.getField l_layer "gdObject") "setX_1" #[(<- JR.sub (JR.neg (<- JR.getField (<- JR.getField l_layer "gdObject") "width")) (JV.int 32))])
        let _ := (<- JR.call l_layer "updatePosition_0" #[])
        pure ()
    return (<- JR.call l_layer "Text_0" #[])


def m_withSatellite_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_binding : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.getField this "creationBindings") "add_1" #[l_binding])
    return this


def m_withOrbit_8 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_quantity : JV := (JR.asD (JR.arg jargs 0))
    let mut l_speed : JV := (JR.asD (JR.arg jargs 1))
    let mut l_radiusX : JV := (JR.asD (JR.arg jargs 2))
    let mut l_radiusY : JV := (JR.asD (JR.arg jargs 3))
    let mut l_spin : JV := (JR.asD (JR.arg jargs 4))
    let mut l_offset : JV := (JR.asD (JR.arg jargs 5))
    let mut l_depth : JV := (JR.asD (JR.arg jargs 6))
    let mut l_fillGap : JV := (JR.arg jargs 7)
    let mut l_defaults : JV := (<- JR.new "GDInstructionState_Orbit" #[])
    JR.setField l_defaults "quantity" (JR.asD l_quantity)
    JR.setField l_defaults "speed" (JR.asD l_speed)
    JR.setField l_defaults "radiusX" (JR.asD l_radiusX)
    JR.setField l_defaults "radiusY" (JR.asD l_radiusY)
    JR.setField l_defaults "spin" (JR.asD l_spin)
    JR.setField l_defaults "angle" (JR.asD l_offset)
    JR.setField l_defaults "depth" (JR.asI (JR.toI l_depth))
    JR.setField l_defaults "fillGap" l_fillGap
    JR.setField this "orbitDefaults" l_defaults
    return this


def m_orbit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_layer : JV := (JR.arg jargs 0)
    if JR.truth (JR.not (<- JR.call (<- JR.getField (<- JR.getInherited this "GDInstruction" "state") "orbits") "containsKey_1" #[l_layer])) then
        let _ := (<- JR.call (<- JR.getField (<- JR.getInherited this "GDInstruction" "state") "orbits") "put_2" #[l_layer, (<- JR.new "HashMap" #[])])
        pure ()
    let mut l_behaviors : JV := (<- JR.call (<- JR.getField (<- JR.getInherited this "GDInstruction" "state") "orbits") "get_1" #[l_layer])
    let mut l_name : JV := (<- JR.call this "p_1" #[(JV.int 1)])
    if JR.truth (JR.not (<- JR.call l_behaviors "containsKey_1" #[l_name])) then
        let mut l_defaults : JV := (<- JR.getField this "orbitDefaults")
        let mut l_initial : JV := (<- JR.new "GDInstructionState_Orbit" #[])
        JR.setField l_initial "quantity" (JR.asD (<- JR.getField l_defaults "quantity"))
        JR.setField l_initial "speed" (JR.asD (<- JR.getField l_defaults "speed"))
        JR.setField l_initial "radiusX" (JR.asD (<- JR.getField l_defaults "radiusX"))
        JR.setField l_initial "radiusY" (JR.asD (<- JR.getField l_defaults "radiusY"))
        JR.setField l_initial "spin" (JR.asD (<- JR.getField l_defaults "spin"))
        JR.setField l_initial "angle" (JR.asD (<- JR.getField l_defaults "angle"))
        JR.setField l_initial "depth" (JR.asI (<- JR.getField l_defaults "depth"))
        JR.setField l_initial "fillGap" (<- JR.getField l_defaults "fillGap")
        let _ := (<- JR.call l_behaviors "put_2" #[l_name, l_initial])
        pure ()
    let mut l_orbit : JV := (<- JR.call l_behaviors "get_1" #[l_name])
    let jsw0 : JV := (<- JR.call (<- JR.getField this "type") "substring_1" #[(<- JR.add (<- JR.call (<- JR.getField this "type") "lastIndexOf_1" #[(JV.str "::")]) (JV.int 2))])
    let mut jfall0 := false
    repeat
        if jfall0 || JR.caseOf jsw0 #[(JV.str "SetRadiusX")] then
            jfall0 := true
            JR.setField l_orbit "radiusX" (JR.asD (<- JR.call this "adjusted_2" #[(<- JR.getField l_orbit "radiusX"), (JV.int 2)]))
            break
        if jfall0 || JR.caseOf jsw0 #[(JV.str "SetRadiusY")] then
            jfall0 := true
            JR.setField l_orbit "radiusY" (JR.asD (<- JR.call this "adjusted_2" #[(<- JR.getField l_orbit "radiusY"), (JV.int 2)]))
            break
        if jfall0 || JR.caseOf jsw0 #[(JV.str "SetQuantity")] then
            jfall0 := true
            JR.setField l_orbit "quantity" (JR.asD (<- JR.call this "adjusted_2" #[(<- JR.getField l_orbit "quantity"), (JV.int 2)]))
            break
        if jfall0 || JR.caseOf jsw0 #[(JV.str "SetOrbitAngularSpeed")] then
            jfall0 := true
            JR.setField l_orbit "speed" (JR.asD (<- JR.call this "adjusted_2" #[(<- JR.getField l_orbit "speed"), (JV.int 2)]))
            break
        if jfall0 || JR.caseOf jsw0 #[(JV.str "SetSpiningSpeed")] then
            jfall0 := true
            JR.setField l_orbit "spin" (JR.asD (<- JR.call this "adjusted_2" #[(<- JR.getField l_orbit "spin"), (JV.int 2)]))
            break
        if jfall0 || JR.caseOf jsw0 #[(JV.str "AnimateOrbitingObjects")] then
            jfall0 := true
            if JR.truth (JR.not (<- JR.call (<- JR.getField this "creationBindings") "isEmpty_0" #[])) then
                let _ := (<- JR.call l_orbit "animate_4" #[(<- JR.getInherited this "GDInstruction" "state"), l_layer, (<- JR.call (<- JR.getField this "creationBindings") "get_1" #[(JV.int 0)]), (<- JR.call (<- JR.getInherited this "GDInstruction" "util") "TimeDelta_0" #[])])
                pure ()
            break
        if jfall0 || !(JR.caseOf jsw0 #[(JV.str "SetRadiusX"), (JV.str "SetRadiusY"), (JV.str "SetQuantity"), (JV.str "SetOrbitAngularSpeed"), (JV.str "SetSpiningSpeed"), (JV.str "AnimateOrbitingObjects")]) then
            jfall0 := true
            throw (<- JR.new "IllegalArgumentException" #[(<- JR.getField this "type")])
        break
    pure JV.null


def m_withJoystick_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_binding : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.getField this "creationBindings") "add_1" #[l_binding])
    return this


def m_withPoint_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_x : JV := (JR.asI (JR.arg jargs 0))
    let mut l_y : JV := (JR.asI (JR.arg jargs 1))
    JR.setInherited this "GDInstruction" "pointOffsetX" l_x
    JR.setInherited this "GDInstruction" "pointOffsetY" l_y
    return this


def m_withInstanceFilters_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_outputNode : JV := (JR.asI (JR.arg jargs 0))
    let mut l_inputs : JV := (JR.arg jargs 1)
    if JR.truth (<- JR.ge l_outputNode (JV.int 0)) then
        JR.setField this "resultNode" (JR.asI l_outputNode)
        pure ()
    if JR.truth (<- JR.eq (<- JR.alen (<- JR.getInherited this "GDInstruction" "instanceFilters")) (JV.int 0)) then
        JR.setInherited this "GDInstruction" "instanceFilters" l_inputs
        pure ()
    else
        if JR.truth (<- JR.gt (<- JR.alen l_inputs) (JV.int 0)) then
            let mut l_combined : JV := (<- JR.newArray "I" 1 #[(<- JR.add (<- JR.alen (<- JR.getInherited this "GDInstruction" "instanceFilters")) (<- JR.alen l_inputs))])
            let _ := (<- JR.callStatic "System" "arraycopy_5" #[(<- JR.getInherited this "GDInstruction" "instanceFilters"), (JV.int 0), l_combined, (JV.int 0), (<- JR.alen (<- JR.getInherited this "GDInstruction" "instanceFilters"))])
            let _ := (<- JR.callStatic "System" "arraycopy_5" #[l_inputs, (JV.int 0), l_combined, (<- JR.alen (<- JR.getInherited this "GDInstruction" "instanceFilters")), (<- JR.alen l_inputs)])
            JR.setInherited this "GDInstruction" "instanceFilters" l_combined
            pure ()
    return this


def m_withPositionFilter_5 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_target : JV := (JR.arg jargs 0)
    let mut l_horizontal : JV := (JR.arg jargs 1)
    let mut l_op : JV := (JR.arg jargs 2)
    let mut l_threshold : JV := (JR.arg jargs 3)
    let mut l_inverted : JV := (JR.arg jargs 4)
    let _ := (<- JR.callInherited this "GDInstruction" "addPositionFilter_5" #[l_target, l_horizontal, l_op, l_threshold, l_inverted])
    return this


def m_parameterCount_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JR.asI (<- JR.alen (<- JR.getField this "parameters")))


def m_p_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_index : JV := (JR.asI (JR.arg jargs 0))
    let mut l_value : JV := (<- JR.cond (<- JR.lt l_index (<- JR.alen (<- JR.getField this "parameters"))) (do pure (<- JR.aget (<- JR.getField this "parameters") l_index)) (do pure (JV.str "")))
    if JR.truth (<- JR.cand (<- JR.call l_value "isEmpty_0" #[]) (do pure (<- JR.lt l_index (<- JR.alen (<- JR.getField this "behaviorDefaults"))))) then
        return (<- JR.aget (<- JR.getField this "behaviorDefaults") l_index)
    return l_value


def m_n_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_index : JV := (JR.asI (JR.arg jargs 0))
    return (JR.asD (<- JR.callInherited this "GDInstruction" "number_1" #[(<- JR.call this "p_1" #[l_index])]))


def m_s_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_index : JV := (JR.asI (JR.arg jargs 0))
    let mut l_expression : JV := (<- JR.call this "p_1" #[l_index])
    if JR.truth (<- JR.cand ((<- JR.cor (<- JR.call l_expression "startsWith_1" #[(JV.str "ObjectVarToJSON(")]) (do pure (<- JR.call l_expression "startsWith_1" #[(JV.str "this.gdUtil.ObjectVarToJSON(")])))) (do pure (<- JR.call l_expression "endsWith_1" #[(JV.str ")")]))) then
        let mut l_comma : JV := (JR.asI (<- JR.call l_expression "indexOf_1" #[(JV.char 44)]))
        if JR.truth (<- JR.gt l_comma (JV.int 0)) then
            let mut l_source : JV := (<- JR.callInherited this "GDInstruction" "structurePath_1" #[(<- JR.call l_expression "substring_2" #[(<- JR.add (<- JR.call l_expression "indexOf_1" #[(JV.char 40)]) (JV.int 1)), l_comma])])
            let mut l_path : JV := (<- JR.callInherited this "GDInstruction" "structurePath_1" #[(<- JR.call l_expression "substring_2" #[(<- JR.add l_comma (JV.int 1)), (<- JR.sub (<- JR.call l_expression "length_0" #[]) (JV.int 1))])])
            let mut l_layers : JV := (<- JR.new "ArrayList" #[])
            let _ := (<- JR.callInherited this "GDInstruction" "collect_2" #[l_source, l_layers])
            if JR.truth (<- JR.call l_layers "isEmpty_0" #[]) then
                return (JV.str "")
            let mut l_anyType : JV := (<- JR.getField (<- JR.callInherited this "GDInstruction" "sourceLayer_1" #[l_layers]) "gdObject")
            if JR.truth (JR.not (<- JR.call (<- JR.getInherited this "GDInstruction" "variables") "has_2" #[l_anyType, l_path])) then
                return (JV.str "")
            let mut l_wrapper : JV := (<- JR.new "JSONArray" #[])
            let _ := (<- JR.call l_wrapper "put_1" #[(<- JR.call this "storageJson_1" #[(<- JR.call (<- JR.getInherited this "GDInstruction" "variables") "get_2" #[l_anyType, l_path])])])
            let mut l_encoded : JV := (<- JR.call l_wrapper "toString_0" #[])
            return (<- JR.call l_encoded "substring_2" #[(JV.int 1), (<- JR.sub (<- JR.call l_encoded "length_0" #[]) (JV.int 1))])
        pure ()
    return (<- JR.callInherited this "GDInstruction" "text_1" #[l_expression])


def m_executeAwaited_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_continuation : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.getInherited this "GDInstruction" "state") "request_7" #[(<- JR.call this "s_1" #[(JV.int 0)]), (<- JR.call this "s_1" #[(JV.int 1)]), (<- JR.call this "s_1" #[(JV.int 2)]), (<- JR.call this "s_1" #[(JV.int 3)]), (<- JR.call this "p_1" #[(JV.int 4)]), (<- JR.call this "p_1" #[(JV.int 5)]), l_continuation])
    return (JV.bool true)


def m_execute_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.call this "execute_2" #[(JV.int (-1)), (<- JR.getStatic "GDInstruction" "NO_PICK")])


def m_executeIndex_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_index : JV := (JR.asI (JR.arg jargs 0))
    return (<- JR.call this "execute_2" #[l_index, (<- JR.getStatic "GDInstruction" "NO_PICK")])


def m_executePicked_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_picked : JV := (JR.arg jargs 0)
    return (<- JR.call this "execute_2" #[(JV.int (-1)), l_picked])


def m_executeLinkSource_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_picked : JV := (JR.arg jargs 0)
    let mut l_slot : JV := (JR.asI (JR.arg jargs 1))
    if JR.truth (<- JR.cor (<- JR.cor (<- JR.cor (<- JR.lt l_slot (JV.int 0)) (do pure (<- JR.ge l_slot (<- JR.alen l_picked)))) (do pure (<- JR.eq (<- JR.aget l_picked l_slot) JV.null))) (do pure (<- JR.call (<- JR.aget l_picked l_slot) "isDestroyed_0" #[]))) then
        return (JV.bool false)
    return (<- JR.call this "execute_2" #[(JV.int (-1)), (<- JR.arrayOf "L" #[(<- JR.aget l_picked l_slot)])])


def m_linkCreated_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_created : JV := (JR.arg jargs 0)
    let mut l_source : JV := (JR.arg jargs 1)
    if JR.truth (<- JR.cor (<- JR.cor (<- JR.cor (<- JR.eq l_created JV.null) (do pure (<- JR.eq l_source JV.null))) (do pure (<- JR.call l_created "isDestroyed_0" #[]))) (do pure (<- JR.call l_source "isDestroyed_0" #[]))) then
        return (JV.bool false)
    let _ := (<- JR.callStatic "GDInstruction" "link_2" #[l_created, l_source])
    return (JV.bool true)


def m_scaleCreatedText_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_created : JV := (JR.arg jargs 0)
    JR.setInherited this "GDInstruction" "context" (<- JR.getStatic "GDInstruction" "NO_PICK")
    let _ := (<- JR.call (<- JR.getInherited this "GDInstruction" "selection") "clear_0" #[])
    for jeach0 in (<- JR.elements l_created) do
        let mut l_layer : JV := jeach0
        if JR.truth (<- JR.cand (<- JR.ne l_layer JV.null) (do pure (JR.not (<- JR.call l_layer "isDestroyed_0" #[])))) then
            let _ := (<- JR.call (<- JR.getInherited this "GDInstruction" "selection") "add_1" #[l_layer])
            pure ()
        pure ()
    if true then
        JR.setInherited this "GDInstruction" "selected" (JV.int 0)
        repeat
            if !(JR.truth (<- JR.lt (<- JR.getInherited this "GDInstruction" "selected") (<- JR.call (<- JR.getInherited this "GDInstruction" "selection") "size_0" #[]))) then break
            let _ := (<- JR.call this "change_1" #[(<- JR.call (<- JR.getInherited this "GDInstruction" "selection") "get_1" #[(<- JR.getInherited this "GDInstruction" "selected")])])
            JR.setInherited this "GDInstruction" "selected" (JR.inc (<- JR.getInherited this "GDInstruction" "selected"))
            pure ()
        pure ()
    return (JR.not (<- JR.call (<- JR.getInherited this "GDInstruction" "selection") "isEmpty_0" #[]))


def m_executeExtension_5 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_names : JV := (JR.arg jargs 0)
    let mut l_objects : JV := (JR.arg jargs 1)
    let mut l_ints : JV := (JR.arg jargs 2)
    let mut l_longs : JV := (JR.arg jargs 3)
    let mut l_floats : JV := (JR.arg jargs 4)
    let _ := (<- JR.call (<- JR.getInherited this "GDInstruction" "arguments") "clear_0" #[])
    let mut l_first : JV := (JR.asI (<- JR.cond (<- JR.cand (<- JR.gt (<- JR.alen l_names) (JV.int 0)) (do pure (<- JR.call (<- JR.aget l_names (JV.int 0)) "isEmpty_0" #[]))) (do pure (JV.int 1)) (do pure (JV.int 0))))
    if JR.truth (<- JR.call (<- JR.getField this "type") "equals_1" #[(JV.str "BuiltinAsync::ResolveAsyncEventsFunction")]) then
        if JR.truth (<- JR.cand (<- JR.cand (<- JR.cand (<- JR.eq l_first (JV.int 1)) (do pure (<- JR.ne l_objects JV.null))) (do pure (<- JR.gt (<- JR.alen l_objects) (JV.int 0)))) (do pure (<- JR.instanceOf (<- JR.aget l_objects (JV.int 0)) "Runnable"))) then
            let _ := (<- JR.call ((<- JR.aget l_objects (JV.int 0))) "run_0" #[])
            pure ()
        return (JV.bool true)
    if true then
        let mut l_i : JV := (JR.asI l_first)
        repeat
            if !(JR.truth (<- JR.lt l_i (<- JR.alen l_names))) then break
            if JR.truth (<- JR.cand (<- JR.cand (<- JR.ne l_objects JV.null) (do pure (<- JR.lt l_i (<- JR.alen l_objects)))) (do pure (<- JR.ne (<- JR.aget l_objects l_i) JV.null))) then
                let mut l_argument : JV := (<- JR.aget l_objects l_i)
                if JR.truth (<- JR.cand (<- JR.call (<- JR.getField this "type") "equals_1" #[(JV.str "CopyArgumentToVariable2")]) (do pure (<- JR.call (<- JR.call l_argument "getClass_0" #[]) "isArray_0" #[]))) then
                    let mut l_length : JV := (JR.asI (<- JR.callStatic "Array" "getLength_1" #[l_argument]))
                    let mut l_copy : JV := (<- JR.callStatic "Array" "newInstance_2" #[(<- JR.call (<- JR.call l_argument "getClass_0" #[]) "getComponentType_0" #[]), l_length])
                    let _ := (<- JR.callStatic "System" "arraycopy_5" #[l_argument, (JV.int 0), l_copy, (JV.int 0), l_length])
                    let _ := (<- JR.call (<- JR.getInherited this "GDInstruction" "arguments") "put_2" #[(<- JR.aget l_names l_i), l_copy])
                    pure ()
                else
                    let _ := (<- JR.call (<- JR.getInherited this "GDInstruction" "arguments") "put_2" #[(<- JR.aget l_names l_i), l_argument])
                    pure ()
                pure ()
            else
                if JR.truth (<- JR.cand (<- JR.ne l_ints JV.null) (do pure (<- JR.lt l_i (<- JR.alen l_ints)))) then
                    let _ := (<- JR.call (<- JR.getInherited this "GDInstruction" "arguments") "put_2" #[(<- JR.aget l_names l_i), (<- JR.aget l_ints l_i)])
                    pure ()
                else
                    if JR.truth (<- JR.cand (<- JR.ne l_floats JV.null) (do pure (<- JR.lt l_i (<- JR.alen l_floats)))) then
                        let _ := (<- JR.call (<- JR.getInherited this "GDInstruction" "arguments") "put_2" #[(<- JR.aget l_names l_i), (<- JR.aget l_floats l_i)])
                        pure ()
                    else
                        if JR.truth (<- JR.cand (<- JR.ne l_longs JV.null) (do pure (<- JR.lt l_i (<- JR.alen l_longs)))) then
                            let _ := (<- JR.call (<- JR.getInherited this "GDInstruction" "arguments") "put_2" #[(<- JR.aget l_names l_i), (<- JR.aget l_longs l_i)])
                            pure ()
            l_i := (JR.inc l_i)
            pure ()
        pure ()
    return (<- JR.call this "execute_0" #[])


def m_storagePicked_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_client : JV := (JR.arg jargs 0)
    let mut l_layers : JV := (JR.arg jargs 1)
    JR.setInherited this "GDInstruction" "context" l_layers
    try
        return (<- JR.call this "storage_1" #[l_client])
    finally
        JR.setInherited this "GDInstruction" "context" (<- JR.getStatic "GDInstruction" "NO_PICK")
        pure ()
    pure JV.null


def m_storageExists_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_client : JV := (JR.arg jargs 0)
    return (<- JR.call this "storagePicked_2" #[l_client, (<- JR.getStatic "GDInstruction" "NO_PICK")])


def m_withSavedVariable_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_name : JV := (JR.arg jargs 0)
    let mut l_global : JV := (JR.arg jargs 1)
    if JR.truth (<- JR.eq (<- JR.getField this "saveBindings") (<- JR.getStatic "GDInstruction" "NO_SAVE_BINDINGS")) then
        JR.setField this "saveBindings" (<- JR.new "GDSceneSave_Definition" #[])
        pure ()
    let _ := (<- JR.call (<- JR.getField this "saveBindings") "variable_2" #[l_name, l_global])
    return this


def m_withSavedSprite_4 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_name : JV := (JR.arg jargs 0)
    let mut l_factory : JV := (JR.arg jargs 1)
    let mut l_standard : JV := (JR.arg jargs 2)
    let mut l_profiles : JV := (JR.arg jargs 3)
    if JR.truth (<- JR.eq (<- JR.getField this "saveBindings") (<- JR.getStatic "GDInstruction" "NO_SAVE_BINDINGS")) then
        JR.setField this "saveBindings" (<- JR.new "GDSceneSave_Definition" #[])
        pure ()
    let _ := (<- JR.call (<- JR.getField this "saveBindings") "anyType_4" #[l_name, l_factory, l_standard, l_profiles])
    return this


def m_storage_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_client : JV := (JR.arg jargs 0)
    if JR.truth (<- JR.cor (<- JR.call (JV.str "SaveState::CreateGameSaveStateInStorage") "equals_1" #[(<- JR.getField this "type")]) (do pure (<- JR.call (JV.str "SaveState::RestoreGameSaveStateFromStorage") "equals_1" #[(<- JR.getField this "type")]))) then
        let _ := (<- JR.call (<- JR.getField (<- JR.getInherited this "GDInstruction" "state") "saves") "run_8" #[(<- JR.getInherited this "GDInstruction" "state"), (<- JR.getInherited this "GDInstruction" "scene"), (<- JR.getInherited this "GDInstruction" "game"), (<- JR.getField this "saveBindings"), (<- JR.call this "s_1" #[(JV.int 1)]), (<- JR.call this "s_1" #[(JV.int 2)]), (<- JR.call (JV.str "SaveState::CreateGameSaveStateInStorage") "equals_1" #[(<- JR.getField this "type")]), l_client])
        return (JV.bool true)
    if JR.truth (<- JR.call (JV.str "DeleteFichier") "equals_1" #[(<- JR.getField this "type")]) then
        let _ := (<- JR.call (<- JR.getInherited this "GDInstruction" "state") "deleteStorage_2" #[(<- JR.call this "s_1" #[(JV.int 0)]), l_client])
        return (JV.bool true)
    let mut l_cache : JV := (<- JR.call (<- JR.getField this "type") "equals_1" #[(JV.str "LoadFile")])
    let mut l_record : JV := (<- JR.call (<- JR.getInherited this "GDInstruction" "state") "load_3" #[(<- JR.call this "s_1" #[(JV.int 0)]), l_client, l_cache])
    if JR.truth (<- JR.call (JV.str "GroupExists") "equals_1" #[(<- JR.getField this "type")]) then
        let mut l_current : JV := l_record
        let mut l_key : JV := (<- JR.call this "s_1" #[(JV.int 1)])
        repeat
            if !(JR.truth (JR.not (<- JR.call l_current "has_1" #[l_key]))) then break
            let mut l_split : JV := (JR.asI (<- JR.call l_key "indexOf_1" #[(JV.char 47)]))
            if JR.truth (<- JR.lt l_split (JV.int 0)) then
                return (JV.bool false)
            let mut l_group : JV := (<- JR.call l_key "substring_2" #[(JV.int 0), l_split])
            if JR.truth (<- JR.cor (JR.not (<- JR.call l_current "has_1" #[l_group])) (do pure (JR.not ((<- JR.instanceOf (<- JR.call l_current "get_1" #[l_group]) "JSONObject"))))) then
                return (JV.bool false)
            l_current := (<- JR.call l_current "getJSONObject_1" #[l_group])
            l_key := (<- JR.call l_key "substring_1" #[(<- JR.add l_split (JV.int 1))])
            pure ()
        return (JV.bool true)
    if JR.truth (<- JR.call (JV.str "EcrireFichierExp") "equals_1" #[(<- JR.getField this "type")]) then
        let _ := (<- JR.call (<- JR.getInherited this "GDInstruction" "state") "storeValue_5" #[(<- JR.call this "s_1" #[(JV.int 0)]), l_record, (<- JR.call this "s_1" #[(JV.int 1)]), (<- JR.call this "n_1" #[(JV.int 2)]), l_client])
        return (JV.bool true)
    if JR.truth (<- JR.call (JV.str "EcrireFichierTxt") "equals_1" #[(<- JR.getField this "type")]) then
        let mut l_text : JV := (<- JR.call this "p_1" #[(JV.int 2)])
        let mut l_serialized : JV := JV.null
        if JR.truth (<- JR.cand ((<- JR.cor (<- JR.call l_text "startsWith_1" #[(JV.str "ToJSON(")]) (do pure (<- JR.call l_text "startsWith_1" #[(JV.str "this.gdUtil.ToJSON(")])))) (do pure (<- JR.call l_text "endsWith_1" #[(JV.str ")")]))) then
            let mut l_path : JV := (<- JR.callInherited this "GDInstruction" "structurePath_1" #[(<- JR.call l_text "substring_2" #[(<- JR.add (<- JR.call l_text "indexOf_1" #[(JV.char 40)]) (JV.int 1)), (<- JR.sub (<- JR.call l_text "length_0" #[]) (JV.int 1))])])
            l_serialized := (<- JR.call (<- JR.call this "storageJson_1" #[(<- JR.call (<- JR.getInherited this "GDInstruction" "variables") "get_2" #[(<- JR.callInherited this "GDInstruction" "owner_1" #[l_path]), l_path])]) "toString_0" #[])
            pure ()
        else
            l_serialized := (<- JR.call this "s_1" #[(JV.int 2)])
            pure ()
        let _ := (<- JR.call (<- JR.getInherited this "GDInstruction" "state") "storeValue_5" #[(<- JR.call this "s_1" #[(JV.int 0)]), l_record, (<- JR.call this "s_1" #[(JV.int 1)]), l_serialized, l_client])
        return (JV.bool true)
    return (<- JR.cor l_cache (do pure (<- JR.call this "readNumber_2" #[l_record, (<- JR.call this "s_1" #[(JV.int 1)])])))


def m_storageJson_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.arg jargs 0)
    if JR.truth (<- JR.eq l_value JV.null) then
        return (JV.int 0)
    if JR.truth (<- JR.instanceOf l_value "Map") then
        let mut l_fields : JV := (<- JR.new "JSONObject" #[])
        for jeach1 in (<- JR.elements (<- JR.call (l_value) "entrySet_0" #[])) do
            let mut l_entry : JV := jeach1
            let _ := (<- JR.call l_fields "put_2" #[(<- JR.call (<- JR.call l_entry "getKey_0" #[]) "toString_0" #[]), (<- JR.call this "storageJson_1" #[(<- JR.call l_entry "getValue_0" #[])])])
            pure ()
        return l_fields
    if JR.truth (<- JR.call (<- JR.call l_value "getClass_0" #[]) "isArray_0" #[]) then
        let mut l_items : JV := (<- JR.new "JSONArray" #[])
        if true then
            let mut l_index : JV := (JR.asI (JV.int 0))
            repeat
                if !(JR.truth (<- JR.lt l_index (<- JR.callStatic "Array" "getLength_1" #[l_value]))) then break
                let _ := (<- JR.call l_items "put_1" #[(<- JR.call this "storageJson_1" #[(<- JR.callStatic "Array" "get_2" #[l_value, l_index])])])
                l_index := (JR.inc l_index)
                pure ()
            pure ()
        return l_items
    if JR.truth (<- JR.instanceOf l_value "GDStructure") then
        let mut l_fields : JV := (<- JR.new "JSONObject" #[])
        for jeach2 in (<- JR.elements (<- JR.call (<- JR.call l_value "getClass_0" #[]) "getDeclaredFields_0" #[])) do
            let mut l_field : JV := jeach2
            let mut l_key : JV := (<- JR.call l_field "getName_0" #[])
            if JR.truth (<- JR.cor (<- JR.cor (<- JR.cor (JR.not (<- JR.callStatic "Modifier" "isPublic_1" #[(<- JR.call l_field "getModifiers_0" #[])])) (do pure (<- JR.callStatic "Modifier" "isStatic_1" #[(<- JR.call l_field "getModifiers_0" #[])]))) (do pure (<- JR.call l_field "isSynthetic_0" #[]))) (do pure ((<- JR.cand (<- JR.call l_key "endsWith_1" #[(JV.str "Index")]) (do pure (<- JR.call (<- JR.getInherited this "GDInstruction" "variables") "has_2" #[l_value, (<- JR.call l_key "substring_2" #[(JV.int 0), (<- JR.sub (<- JR.call l_key "length_0" #[]) (JV.int 5))])])))))) then
                continue
            if JR.truth (<- JR.cand (JR.not (<- JR.call l_key "endsWith_1" #[(JV.str "JSONObject")])) (do pure (JR.not (<- JR.call l_key "endsWith_1" #[(JV.str "JSONArray")])))) then
                let _ := (<- JR.call l_fields "put_2" #[l_key, (<- JR.call this "storageJson_1" #[(<- JR.call l_field "get_1" #[l_value])])])
                pure ()
            pure ()
        for jeach3 in (<- JR.elements (<- JR.call (<- JR.getInherited this "GDInstruction" "variables") "structureKeys_2" #[l_value, (<- JR.newArray "L" 1 #[(JV.int 0)])])) do
            let mut l_member : JV := jeach3
            if JR.truth (JR.not (<- JR.call l_fields "has_1" #[l_member])) then
                let _ := (<- JR.call l_fields "put_2" #[l_member, (<- JR.call this "storageJson_1" #[(<- JR.call (<- JR.getInherited this "GDInstruction" "variables") "get_2" #[l_value, l_member])])])
                pure ()
            pure ()
        return l_fields
    return l_value


def m_readNumber_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_record : JV := (JR.arg jargs 0)
    let mut l_path : JV := (JR.arg jargs 1)
    let mut l_current : JV := l_record
    let mut l_key : JV := l_path
    repeat
        if !(JR.truth (JR.not (<- JR.call l_current "has_1" #[l_key]))) then break
        let mut l_slash : JV := (JR.asI (<- JR.call l_key "indexOf_1" #[(JV.char 47)]))
        if JR.truth (<- JR.lt l_slash (JV.int 0)) then
            return (JV.bool false)
        let mut l_segment : JV := (<- JR.call l_key "substring_2" #[(JV.int 0), l_slash])
        if JR.truth (<- JR.cor (JR.not (<- JR.call l_current "has_1" #[l_segment])) (do pure (JR.not ((<- JR.instanceOf (<- JR.call l_current "get_1" #[l_segment]) "JSONObject"))))) then
            return (JV.bool false)
        l_current := (<- JR.call l_current "getJSONObject_1" #[l_segment])
        l_key := (<- JR.call l_key "substring_1" #[(<- JR.add l_slash (JV.int 1))])
        pure ()
    if JR.truth (<- JR.instanceOf (<- JR.call l_current "get_1" #[l_key]) "JSONObject") then
        l_current := (<- JR.call l_current "getJSONObject_1" #[l_key])
        l_key := (JV.str "value")
        if JR.truth (JR.not (<- JR.call l_current "has_1" #[l_key])) then
            return (JV.bool false)
        pure ()
    let mut l_value : JV := (<- JR.call l_current "get_1" #[l_key])
    if JR.truth (<- JR.cor (<- JR.call (JV.str "ReadStringFromStorage") "equals_1" #[(<- JR.getField this "type")]) (do pure (<- JR.call (JV.str "LireFichierTxt") "equals_1" #[(<- JR.getField this "type")]))) then
        let _ := (<- JR.call (<- JR.getInherited this "GDInstruction" "variables") "set_3" #[(<- JR.callInherited this "GDInstruction" "owner_1" #[(<- JR.call this "p_1" #[(JV.int 3)])]), (<- JR.call this "p_1" #[(JV.int 3)]), (<- JR.call l_value "toString_0" #[])])
        return (JV.bool true)
    if JR.truth (<- JR.cand (JR.not ((<- JR.instanceOf l_value "Number"))) (do pure (JR.not ((<- JR.instanceOf l_value "String"))))) then
        return (JV.bool false)
    let mut l_number : JV := (JR.asD (JV.double 0.0))
    try
        l_number := (JR.asD (<- JR.callStatic "Double" "parseDouble_1" #[(<- JR.call l_value "toString_0" #[])]))
        pure ()
    catch jex1 =>
        if (<- JR.isInstanceOfAny jex1 #["NumberFormatException"]) then
            let mut l_invalid : JV := jex1
            return (JV.bool false)
        else
            throw jex1
    if JR.truth (<- JR.cor (<- JR.callStatic "Double" "isNaN_1" #[l_number]) (do pure (<- JR.callStatic "Double" "isInfinite_1" #[l_number]))) then
        return (JV.bool false)
    let _ := (<- JR.call (<- JR.getInherited this "GDInstruction" "variables") "set_3" #[(<- JR.getInherited this "GDInstruction" "scene"), (<- JR.call this "p_1" #[(JV.int 3)]), l_number])
    return (JV.bool true)


def m_copyValue_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_source : JV := (JR.arg jargs 0)
    if JR.truth (<- JR.instanceOf l_source "Map") then
        let mut l_result : JV := (<- JR.new "HashMap" #[])
        let mut l_values : JV := l_source
        for jeach4 in (<- JR.elements (<- JR.call l_values "keySet_0" #[])) do
            let mut l_key : JV := jeach4
            let _ := (<- JR.call l_result "put_2" #[(<- JR.call l_key "toString_0" #[]), (<- JR.callStatic "GDInstruction" "copyValue_1" #[(<- JR.call l_values "get_1" #[l_key])])])
            pure ()
        return l_result
    if JR.truth (<- JR.instanceOf l_source "ArrayList") then
        let mut l_copy : JV := (<- JR.new "ArrayList" #[])
        for jeach5 in (<- JR.elements l_source) do
            let mut l_child : JV := jeach5
            let _ := (<- JR.call l_copy "add_1" #[(<- JR.callStatic "GDInstruction" "copyValue_1" #[l_child])])
            pure ()
        return l_copy
    if JR.truth (<- JR.call (<- JR.call l_source "getClass_0" #[]) "isArray_0" #[]) then
        let mut l_length : JV := (JR.asI (<- JR.callStatic "Array" "getLength_1" #[l_source]))
        let mut l_component : JV := (<- JR.call (<- JR.call l_source "getClass_0" #[]) "getComponentType_0" #[])
        let mut l_copy : JV := (<- JR.callStatic "Array" "newInstance_2" #[l_component, l_length])
        if JR.truth (<- JR.call l_component "isPrimitive_0" #[]) then
            let _ := (<- JR.callStatic "System" "arraycopy_5" #[l_source, (JV.int 0), l_copy, (JV.int 0), l_length])
            pure ()
        else
            if true then
                let mut l_i : JV := (JR.asI (JV.int 0))
                repeat
                    if !(JR.truth (<- JR.lt l_i l_length)) then break
                    let mut l_child : JV := (<- JR.callStatic "Array" "get_2" #[l_source, l_i])
                    if JR.truth (<- JR.ne l_child JV.null) then
                        let _ := (<- JR.callStatic "Array" "set_3" #[l_copy, l_i, (<- JR.callStatic "GDInstruction" "copyValue_1" #[l_child])])
                        pure ()
                    l_i := (JR.inc l_i)
                    pure ()
                pure ()
            pure ()
        return l_copy
    return l_source


def m_copyToArgument_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_argument : JV := (JR.arg jargs 0)
    let mut l_source : JV := (JR.arg jargs 1)
    let mut l_target : JV := (<- JR.call (<- JR.getInherited this "GDInstruction" "arguments") "get_1" #[(<- JR.callStatic "GDInstructionOperands" "unquote_1" #[l_argument])])
    if JR.truth (<- JR.eq l_target JV.null) then
        return (JV.bool false)
    let mut l_owner : JV := (<- JR.cond (<- JR.call (<- JR.getField this "type") "equals_1" #[(JV.str "CopyVariableToArgument")]) (do pure (<- JR.getInherited this "GDInstruction" "scene")) (do pure (<- JR.callInherited this "GDInstruction" "owner_1" #[l_source])))
    if JR.truth (JR.not (<- JR.call (<- JR.getInherited this "GDInstruction" "variables") "has_2" #[l_owner, l_source])) then
        return (JV.bool false)
    let mut l_copy : JV := (<- JR.callStatic "GDInstruction" "copyValue_1" #[(<- JR.call (<- JR.getInherited this "GDInstruction" "variables") "get_2" #[l_owner, l_source])])
    if JR.truth (<- JR.instanceOf l_target "String") then
        let mut l_path : JV := l_target
        let _ := (<- JR.call (<- JR.getInherited this "GDInstruction" "variables") "set_3" #[(<- JR.callInherited this "GDInstruction" "owner_1" #[l_path]), l_path, l_copy])
        return (JV.bool true)
    if JR.truth (<- JR.cand (<- JR.instanceOf l_target "Map") (do pure (<- JR.instanceOf l_copy "Map"))) then
        let mut l_destination : JV := l_target
        let _ := (<- JR.call l_destination "clear_0" #[])
        let _ := (<- JR.call l_destination "putAll_1" #[l_copy])
        return (JV.bool true)
    if JR.truth (<- JR.cand (<- JR.instanceOf l_target "ArrayList") (do pure (<- JR.instanceOf l_copy "ArrayList"))) then
        let mut l_destination : JV := l_target
        let _ := (<- JR.call l_destination "clear_0" #[])
        let _ := (<- JR.call l_destination "addAll_1" #[l_copy])
        return (JV.bool true)
    if JR.truth (<- JR.cand (<- JR.cand (<- JR.eq (<- JR.call l_target "getClass_0" #[]) (<- JR.call l_copy "getClass_0" #[])) (do pure (<- JR.call (<- JR.call l_target "getClass_0" #[]) "isArray_0" #[]))) (do pure (<- JR.eq (<- JR.callStatic "Array" "getLength_1" #[l_target]) (<- JR.callStatic "Array" "getLength_1" #[l_copy])))) then
        let _ := (<- JR.callStatic "System" "arraycopy_5" #[l_copy, (JV.int 0), l_target, (JV.int 0), (<- JR.callStatic "Array" "getLength_1" #[l_copy])])
        return (JV.bool true)
    return (JV.bool false)


def m_adjusted_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_original : JV := (JR.asD (JR.arg jargs 0))
    return (JR.asD (<- JR.call this "adjusted_2" #[l_original, (JV.int 2)]))


def m_adjusted_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_original : JV := (JR.asD (JR.arg jargs 0))
    let mut l_operator : JV := (JR.asI (JR.arg jargs 1))
    let mut l_delta : JV := (JR.asD (<- JR.call this "n_1" #[(<- JR.add l_operator (JV.int 1))]))
    let jsw1 : JV := (<- JR.call this "p_1" #[l_operator])
    let mut jfall1 := false
    repeat
        if jfall1 || JR.caseOf jsw1 #[(JV.str "+")] then
            jfall1 := true
            return (JR.asD (<- JR.add l_original l_delta))
        if jfall1 || JR.caseOf jsw1 #[(JV.str "-")] then
            jfall1 := true
            return (JR.asD (<- JR.sub l_original l_delta))
        if jfall1 || JR.caseOf jsw1 #[(JV.str "*")] then
            jfall1 := true
            return (JR.asD (<- JR.mul l_original l_delta))
        if jfall1 || JR.caseOf jsw1 #[(JV.str "/")] then
            jfall1 := true
            return (JR.asD (<- JR.cond (<- JR.eq l_delta (JV.double 0.0)) (do pure l_original) (do pure (<- JR.div l_original l_delta))))
        if jfall1 || JR.caseOf jsw1 #[(JV.str "=")] then
            jfall1 := true
            return (JR.asD l_delta)
        if jfall1 || !(JR.caseOf jsw1 #[(JV.str "+"), (JV.str "-"), (JV.str "*"), (JV.str "/"), (JV.str "=")]) then
            jfall1 := true
            throw (<- JR.new "IllegalArgumentException" #[(<- JR.concat (JV.str "Audio operator ") (<- JR.call this "p_1" #[l_operator]))])
        break
    pure JV.null


def m_adjustAudioChannel_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_index : JV := (JR.asI (JR.toI (<- JR.call this "n_1" #[(JV.int 1)])))
    let mut l_channel : JV := (<- JR.call ((<- JR.cond (<- JR.cor (<- JR.cor (<- JR.call (JV.str "ModPlayingOffsetSoundChannel") "equals_1" #[(<- JR.getField this "type")]) (do pure (<- JR.call (JV.str "SetSoundChannelPitch") "equals_1" #[(<- JR.getField this "type")]))) (do pure (<- JR.call (JV.str "SetSoundChannelVolume") "equals_1" #[(<- JR.getField this "type")]))) (do pure (<- JR.getField (<- JR.getInherited this "GDInstruction" "game") "soundChannels")) (do pure (<- JR.getField (<- JR.getInherited this "GDInstruction" "game") "musicChannels")))) "get_1" #[l_index])
    if JR.truth (<- JR.eq l_channel JV.null) then
        return (JV.bool false)
    if JR.truth (<- JR.cor (<- JR.call (JV.str "ModPitchMusicChannel") "equals_1" #[(<- JR.getField this "type")]) (do pure (<- JR.call (JV.str "SetSoundChannelPitch") "equals_1" #[(<- JR.getField this "type")]))) then
        let _ := (<- JR.callStatic "GDGlobals" "applyPitch_2" #[(<- JR.getField l_channel "player"), (<- JR.call this "adjusted_1" #[(<- JR.callStatic "GDGlobals" "pitch_1" #[l_channel])])])
        pure ()
    else
        if JR.truth (<- JR.call (<- JR.getField this "type") "startsWith_1" #[(JV.str "ModPlayingOffset")]) then
            let mut l_position : JV := (JR.asD (<- JR.call this "adjusted_1" #[(<- JR.div (<- JR.call (<- JR.getField l_channel "player") "getMediaTime_0" #[]) (JV.double 1000000.0))]))
            let _ := (<- JR.call (<- JR.getField l_channel "player") "setMediaTime_1" #[(JR.toJ ((<- JR.mul (<- JR.callStatic "Math" "max_2" #[(JV.int 0), l_position]) (JV.int 1000000))))])
            pure ()
        else
            let mut l_music : JV := l_channel
            let mut l_volume : JV := (JR.asD (<- JR.callStatic "Math" "max_2" #[(JV.int 0), (<- JR.callStatic "Math" "min_2" #[(JV.int 100), (<- JR.call this "adjusted_1" #[(<- JR.add (JR.toD (<- JR.getField l_music "volume")) (<- JR.getField l_music "volumeFraction"))])])]))
            let mut l_rounded : JV := (JR.asI (JR.toI (<- JR.callStatic "Math" "round_1" #[l_volume])))
            if JR.truth (<- JR.ne l_rounded (<- JR.getField l_music "volume")) then
                let _ := (<- JR.call l_music "setVolume_1" #[l_rounded])
                pure ()
            JR.setField l_music "volume" (JR.asI l_rounded)
            JR.setField l_music "volumeFraction" (JR.asD (<- JR.sub l_volume (JR.toD l_rounded)))
            pure ()
    return (JV.bool true)


def m_toggle_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_owner : JV := (JR.arg jargs 0)
    let mut l_path : JV := (JR.arg jargs 1)
    let _ := (<- JR.call (<- JR.getInherited this "GDInstruction" "variables") "set_3" #[l_owner, l_path, (JR.not (<- JR.call (JV.bool true) "equals_1" #[(<- JR.call (<- JR.getInherited this "GDInstruction" "variables") "get_2" #[l_owner, l_path])]))])
    pure JV.null


def m_matches_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_left : JV := (JR.asD (JR.arg jargs 0))
    let mut l_op : JV := (JR.asI (JR.arg jargs 1))
    return (<- JR.callStatic "GDInstructionOperands" "compare_3" #[l_left, (<- JR.call this "p_1" #[l_op]), (<- JR.call this "n_1" #[(<- JR.add l_op (JV.int 1))])])


def m_readStructure_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_destination : JV := (JR.arg jargs 0)
    let mut l_source : JV := (JR.arg jargs 1)
    for jeach6 in (<- JR.elements (<- JR.call l_source "keysAsArray_0" #[])) do
        let mut l_key : JV := jeach6
        let mut l_child : JV := (<- JR.call l_key "toString_0" #[])
        let mut l_value : JV := (<- JR.call l_source "get_1" #[l_child])
        if JR.truth (<- JR.cand (<- JR.instanceOf l_value "JSONObject") (do pure (<- JR.call (<- JR.getInherited this "GDInstruction" "variables") "has_2" #[l_destination, l_child]))) then
            let mut l_nested : JV := (<- JR.call (<- JR.getInherited this "GDInstruction" "variables") "get_2" #[l_destination, l_child])
            if JR.truth (<- JR.cand (<- JR.cand (JR.not ((<- JR.instanceOf l_nested "String"))) (do pure (JR.not ((<- JR.instanceOf l_nested "Number"))))) (do pure (JR.not ((<- JR.instanceOf l_nested "Boolean"))))) then
                let _ := (<- JR.call this "readStructure_2" #[l_nested, l_value])
                continue
            pure ()
        let _ := (<- JR.call (<- JR.getInherited this "GDInstruction" "variables") "set_3" #[l_destination, l_child, (<- JR.call this "jsonValue_1" #[l_value])])
        pure ()
    pure JV.null


def m_jsonValue_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_item : JV := (JR.arg jargs 0)
    if JR.truth (<- JR.eq l_item (<- JR.getStatic "JSONObject" "NULL")) then
        return (JV.str "")
    if JR.truth (<- JR.instanceOf l_item "JSONObject") then
        let mut l_structure : JV := (<- JR.new "HashMap" #[])
        let _ := (<- JR.call this "readStructure_2" #[l_structure, l_item])
        return l_structure
    if JR.truth (<- JR.instanceOf l_item "JSONArray") then
        let mut l_array : JV := l_item
        let mut l_values : JV := (<- JR.newArray "L" 1 #[(<- JR.call l_array "length_0" #[])])
        if true then
            let mut l_i : JV := (JR.asI (JV.int 0))
            repeat
                if !(JR.truth (<- JR.lt l_i (<- JR.call l_array "length_0" #[]))) then break
                JR.aset l_values l_i (<- JR.call this "jsonValue_1" #[(<- JR.call l_array "get_1" #[l_i])])
                l_i := (JR.inc l_i)
                pure ()
            pure ()
        return l_values
    return l_item


def m_followGroup_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (<- JR.callInherited this "GDInstruction" "collect_2" #[(<- JR.call this "p_1" #[(JV.int 1)]), (<- JR.getInherited this "GDInstruction" "selection")])
    if JR.truth (<- JR.call (<- JR.getInherited this "GDInstruction" "selection") "isEmpty_0" #[]) then
        return (JV.bool false)
    let mut l_layerName : JV := (<- JR.getField (<- JR.getField (<- JR.call (<- JR.getInherited this "GDInstruction" "selection") "get_1" #[(JV.int 0)]) "gdObject") "gdLayerName")
    let mut l_left : JV := (JR.asD (<- JR.getStatic "Double" "POSITIVE_INFINITY"))
    let mut l_top : JV := (JR.asD (<- JR.getStatic "Double" "POSITIVE_INFINITY"))
    let mut l_right : JV := (JR.asD (<- JR.getStatic "Double" "NEGATIVE_INFINITY"))
    let mut l_bottom : JV := (JR.asD (<- JR.getStatic "Double" "NEGATIVE_INFINITY"))
    for jeach7 in (<- JR.elements (<- JR.getInherited this "GDInstruction" "selection")) do
        let mut l_layer : JV := jeach7
        if JR.truth (<- JR.call l_layer "isDestroyed_0" #[]) then
            continue
        let mut l_anyType : JV := (<- JR.getField l_layer "gdObject")
        l_left := (JR.asD (<- JR.callStatic "Math" "min_2" #[l_left, (<- JR.callStatic "GDInstructionOperands" "property_2" #[l_anyType, (JV.str "BoundingBoxLeft")])]))
        l_top := (JR.asD (<- JR.callStatic "Math" "min_2" #[l_top, (<- JR.callStatic "GDInstructionOperands" "property_2" #[l_anyType, (JV.str "BoundingBoxTop")])]))
        l_right := (JR.asD (<- JR.callStatic "Math" "max_2" #[l_right, (<- JR.callStatic "GDInstructionOperands" "property_2" #[l_anyType, (JV.str "BoundingBoxRight")])]))
        l_bottom := (JR.asD (<- JR.callStatic "Math" "max_2" #[l_bottom, (<- JR.callStatic "GDInstructionOperands" "property_2" #[l_anyType, (JV.str "BoundingBoxBottom")])]))
        pure ()
    if JR.truth (JR.not (<- JR.callStatic "Double" "isFinite_1" #[l_left])) then
        return (JV.bool false)
    let mut l_width : JV := (JR.asD (<- JR.add (<- JR.sub l_right l_left) (<- JR.mul (JV.double 2.0) (<- JR.call this "n_1" #[(JV.int 2)]))))
    let mut l_height : JV := (JR.asD (<- JR.add (<- JR.sub l_bottom l_top) (<- JR.mul (JV.double 2.0) (<- JR.call this "n_1" #[(JV.int 3)]))))
    let mut l_wrapper : JV := (<- JR.call (<- JR.getField this "type") "equals_1" #[(JV.str "FollowObjectsWithCamera::FollowObjectsWithCamera")])
    let mut l_maximum : JV := (JR.asD (<- JR.call this "n_1" #[(<- JR.cond l_wrapper (do pure (JV.int 5)) (do pure (JV.int 4)))]))
    let mut l_speed : JV := (JR.asD (<- JR.call this "n_1" #[(<- JR.cond l_wrapper (do pure (JV.int 8)) (do pure (JV.int 5)))]))
    let mut l_ratio : JV := (JR.asD (<- JR.cond (<- JR.gt l_speed (JV.double 0.0)) (do pure l_speed) (do pure (JV.double 0.05))))
    let mut l_screenWidth : JV := (JR.asI (<- JR.call (<- JR.getInherited this "GDInstruction" "util") "SceneWindowWidth_0" #[]))
    let mut l_screenHeight : JV := (JR.asI (<- JR.call (<- JR.getInherited this "GDInstruction" "util") "SceneWindowHeight_0" #[]))
    let mut l_targetZoom : JV := (JR.asD (<- JR.callStatic "Math" "min_2" #[(<- JR.cond (<- JR.eq l_maximum (JV.double 0.0)) (do pure (JV.int 1)) (do pure l_maximum)), (<- JR.callStatic "Math" "min_2" #[(<- JR.div l_screenWidth (<- JR.callStatic "Math" "max_2" #[(JV.int 1), l_width])), (<- JR.div l_screenHeight (<- JR.callStatic "Math" "max_2" #[(JV.int 1), l_height]))])]))
    let _ := (<- JR.call (<- JR.getInherited this "GDInstruction" "variables") "set_3" #[(<- JR.getInherited this "GDInstruction" "scene"), (JV.str "__FollowObjects.CameraWidth"), l_width])
    let _ := (<- JR.call (<- JR.getInherited this "GDInstruction" "variables") "set_3" #[(<- JR.getInherited this "GDInstruction" "scene"), (JV.str "__FollowObjects.CameraHeight"), l_height])
    let _ := (<- JR.call (<- JR.getInherited this "GDInstruction" "variables") "set_3" #[(<- JR.getInherited this "GDInstruction" "scene"), (JV.str "__FollowObjects.CameraZoom"), l_targetZoom])
    let _ := (<- JR.call (<- JR.getInherited this "GDInstruction" "state") "easeView_5" #[l_layerName, (<- JR.div ((<- JR.sub (<- JR.add l_left l_right) (JR.toD l_screenWidth))) (JV.double 2.0)), (<- JR.div ((<- JR.sub (<- JR.add l_top l_bottom) (JR.toD l_screenHeight))) (JV.double 2.0)), l_targetZoom, l_ratio])
    return (JV.bool true)


def m_copyView_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_source : JV := (<- JR.call this "s_1" #[(JV.int 1)])
    let mut l_destination : JV := (<- JR.call this "s_1" #[(JV.int 3)])
    let mut l_left : JV := (JR.asI (<- JR.cond (<- JR.call this "copySetting_1" #[(JV.int 5)]) (do pure (<- JR.call (<- JR.getInherited this "GDInstruction" "state") "cameraLeft_1" #[l_source])) (do pure (<- JR.call (<- JR.getInherited this "GDInstruction" "state") "cameraLeft_1" #[l_destination]))))
    let mut l_top : JV := (JR.asI (<- JR.cond (<- JR.call this "copySetting_1" #[(JV.int 6)]) (do pure (<- JR.call (<- JR.getInherited this "GDInstruction" "state") "cameraTop_1" #[l_source])) (do pure (<- JR.call (<- JR.getInherited this "GDInstruction" "state") "cameraTop_1" #[l_destination]))))
    let _ := (<- JR.call (<- JR.getInherited this "GDInstruction" "state") "centerWorldView_3" #[l_destination, l_left, l_top])
    if JR.truth (<- JR.call this "copySetting_1" #[(JV.int 7)]) then
        let _ := (<- JR.call (<- JR.getInherited this "GDInstruction" "state") "setCameraZoom_2" #[l_destination, (<- JR.call (<- JR.getInherited this "GDInstruction" "state") "cameraZoom_1" #[l_source])])
        pure ()
    if JR.truth (<- JR.call this "copySetting_1" #[(JV.int 8)]) then
        let _ := (<- JR.call (<- JR.getField (<- JR.getInherited this "GDInstruction" "state") "cameraAngles") "put_2" #[l_destination, (<- (do let jmap := (<- JR.getField (<- JR.getInherited this "GDInstruction" "state") "cameraAngles"); let ja : Array JV := #[l_source, (JV.double 0.0)]; if !(#["HashMap", "WeakHashMap", "Hashtable", "LinkedHashMap"].contains (<- JR.classNameOf jmap)) then JR.call jmap "getOrDefault_2" ja else do let jk := #[JR.arg ja 0]; let jv <- JR.call jmap "get_1" jk; if JR.truth (<- JR.eq jv JV.null) then (if JR.truth (<- JR.call jmap "containsKey_1" jk) then pure jv else pure (JR.arg ja 1)) else pure jv))])
        pure ()
    return (JV.bool true)


def m_copySetting_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_index : JV := (JR.asI (JR.arg jargs 0))
    let mut l_flag : JV := (<- JR.call this "p_1" #[l_index])
    return (<- JR.cor (<- JR.cor (<- JR.cor (<- JR.call l_flag "isEmpty_0" #[]) (do pure (<- JR.call (JV.str "yes") "equalsIgnoreCase_1" #[l_flag]))) (do pure (<- JR.call (JV.str "true") "equalsIgnoreCase_1" #[l_flag]))) (do pure (<- JR.call (JV.str "oui") "equalsIgnoreCase_1" #[l_flag])))


def m_travel_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_index : JV := (JR.asI (JR.arg jargs 0))
    let mut l_picked : JV := (JR.arg jargs 1)
    let _ := (<- JR.callInherited this "GDInstruction" "collect_2" #[(<- JR.call this "p_1" #[(JV.int 1)]), (<- JR.getInherited this "GDInstruction" "selection")])
    if JR.truth (<- JR.call (<- JR.getInherited this "GDInstruction" "selection") "isEmpty_0" #[]) then
        return (JV.bool false)
    if true then
        JR.setInherited this "GDInstruction" "selected" (JV.int 0)
        let mut jfor9 := true
        repeat
            if !jfor9 then
                JR.setInherited this "GDInstruction" "selected" (JR.inc (<- JR.getInherited this "GDInstruction" "selected"))
                pure ()
            jfor9 := false
            if !(JR.truth (<- JR.lt (<- JR.getInherited this "GDInstruction" "selected") (<- JR.call (<- JR.getInherited this "GDInstruction" "selection") "size_0" #[]))) then break
            let mut l_actor : JV := (<- JR.call (<- JR.getInherited this "GDInstruction" "selection") "get_1" #[(<- JR.getInherited this "GDInstruction" "selected")])
            if JR.truth (<- JR.cand (<- JR.ge l_index (JV.int 0)) (do pure (<- JR.ne l_index (<- JR.getInherited this "GDInstruction" "selected")))) then
                continue
            if JR.truth (<- JR.cand (<- JR.gt (<- JR.alen l_picked) (JV.int 0)) (do pure (<- JR.ne l_actor (<- JR.call this "sourceLayerForTravel_1" #[l_picked])))) then
                continue
            if JR.truth (<- JR.cor (<- JR.gt (<- JR.call (<- JR.getField (<- JR.getInherited this "GDInstruction" "state") "paths") "speed_1" #[l_actor]) (JV.double 0.0)) (do pure (<- JR.call (<- JR.getField (<- JR.getInherited this "GDInstruction" "state") "paths") "found_1" #[l_actor]))) then
                continue
            let mut l_minimum : JV := (JR.asI (JR.toI (<- JR.callStatic "Math" "abs_1" #[(<- JR.call this "n_1" #[(JV.int 3)])])))
            let mut l_maximum : JV := (JR.asI (JR.toI (<- JR.callStatic "Math" "abs_1" #[(<- JR.call this "n_1" #[(JV.int 4)])])))
            let mut l_distance : JV := (JR.asI (<- JR.call (<- JR.getInherited this "GDInstruction" "util") "RandomInRange_2" #[(<- JR.cond (<- JR.eq l_minimum (JV.int 0)) (do pure (JV.int 100)) (do pure l_minimum)), (<- JR.cond (<- JR.eq l_maximum (JV.int 0)) (do pure (JV.int 200)) (do pure l_maximum))]))
            let mut l_spread : JV := (JR.asI (JR.toI ((<- JR.mul (JV.double 180.0) ((<- JR.sub (JV.double 1.0) (<- JR.call this "n_1" #[(JV.int 6)])))))))
            let mut l_direction : JV := (JR.asD (<- JR.callStatic "Math" "toRadians_1" #[(<- JR.add (<- JR.call this "n_1" #[(JV.int 5)]) (JR.toD (<- JR.call (<- JR.getInherited this "GDInstruction" "util") "RandomInRange_2" #[(JR.neg l_spread), l_spread])))]))
            let _ := (<- JR.call (<- JR.getField (<- JR.getInherited this "GDInstruction" "state") "paths") "destination_3" #[l_actor, (<- JR.add (<- JR.call l_actor "getXP_0" #[]) (JR.toI (<- JR.callStatic "Math" "round_1" #[(<- JR.mul (JR.toD l_distance) (<- JR.callStatic "Math" "cos_1" #[l_direction]))]))), (<- JR.add (<- JR.call l_actor "getYP_0" #[]) (JR.toI (<- JR.callStatic "Math" "round_1" #[(<- JR.mul (JR.toD l_distance) (<- JR.callStatic "Math" "sin_1" #[l_direction]))])))])
            pure ()
        pure ()
    return (JV.bool true)


def m_sourceLayerForTravel_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_picked : JV := (JR.arg jargs 0)
    for jeach8 in (<- JR.elements l_picked) do
        let mut l_layer : JV := jeach8
        if JR.truth (<- JR.cand (<- JR.ne l_layer JV.null) (do pure (<- JR.call (<- JR.getInherited this "GDInstruction" "selection") "contains_1" #[l_layer]))) then
            return l_layer
        pure ()
    return (<- JR.call (<- JR.getInherited this "GDInstruction" "selection") "get_1" #[(<- JR.getInherited this "GDInstruction" "selected")])


def m_withSceneCondition_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_node : JV := (JR.arg jargs 0)
    let mut l_count : JV := (JR.asI (JR.arg jargs 1))
    let _ := (<- JR.call (<- JR.getField this "behaviorExpressions") "put_2" #[(<- JR.getField this "type"), l_node])
    JR.setField this "sceneConditionArguments" (JR.asI l_count)
    return this


def m_evaluateSceneCondition_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_index : JV := (JR.asI (JR.arg jargs 0))
    let mut l_picked : JV := (JR.arg jargs 1)
    let mut l_node : JV := (<- JR.call (<- JR.getField this "behaviorExpressions") "get_1" #[(<- JR.getField this "type")])
    if JR.truth (<- JR.eq (<- JR.getField this "sceneConditionArguments") (JV.int 0)) then
        let _ := (<- JR.call l_node "processExtensionParams_4" #[(<- JR.newArray "L" 1 #[(JV.int 1)]), (<- JR.newArray "I" 1 #[(JV.int 1)]), (<- JR.newArray "J" 1 #[(JV.int 1)]), (<- JR.newArray "F" 1 #[(JV.int 1)])])
        return (<- JR.ne (<- JR.getField this "inverted") (<- JR.call (JV.bool true) "equals_1" #[(<- JR.call l_node "getReturnValue_0" #[])]))
    let _ := (<- JR.callInherited this "GDInstruction" "collect_2" #[(<- JR.call this "p_1" #[(JV.int 1)]), (<- JR.getInherited this "GDInstruction" "selection")])
    if true then
        let mut l_i : JV := (JR.asI (JV.int 0))
        let mut jfor10 := true
        repeat
            if !jfor10 then
                l_i := (JR.inc l_i)
                pure ()
            jfor10 := false
            if !(JR.truth (<- JR.lt l_i (<- JR.call (<- JR.getInherited this "GDInstruction" "selection") "size_0" #[]))) then break
            let mut l_layer : JV := (<- JR.call (<- JR.getInherited this "GDInstruction" "selection") "get_1" #[l_i])
            if JR.truth (<- JR.cand (<- JR.ge l_index (JV.int 0)) (do pure (<- JR.ne l_index l_i))) then
                continue
            if JR.truth (<- JR.cand (<- JR.gt (<- JR.alen l_picked) (JV.int 0)) (do pure (<- JR.ne (<- JR.callInherited this "GDInstruction" "sourceLayer_1" #[(<- JR.getInherited this "GDInstruction" "selection")]) l_layer))) then
                continue
            let _ := (<- JR.call l_node "processExtensionParams_4" #[(<- JR.arrayOf "L" #[(JV.str ""), l_layer]), (<- JR.newArray "I" 1 #[(JV.int 2)]), (<- JR.newArray "J" 1 #[(JV.int 2)]), (<- JR.newArray "F" 1 #[(JV.int 2)])])
            if JR.truth (<- JR.call (JV.bool true) "equals_1" #[(<- JR.call l_node "getReturnValue_0" #[])]) then
                return (JR.not (<- JR.getField this "inverted"))
            pure ()
        pure ()
    return (<- JR.getField this "inverted")


def m_withSettingsClient_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_client : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.getField (<- JR.getInherited this "GDInstruction" "state") "dialogs") "bind_1" #[l_client])
    return this


def m_withFloatingLabel_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_distance : JV := (JR.asD (JR.arg jargs 0))
    let mut l_seconds : JV := (JR.asD (JR.arg jargs 1))
    JR.setField this "noticeDistance" (JR.asD l_distance)
    JR.setField this "noticeSeconds" (JR.asD l_seconds)
    return this


def m_afterDirectoryCreation_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_result : JV := (JR.arg jargs 0)
    JR.setField this "directoryResult" l_result
    return this


def m_transition_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_start : JV := (JR.arg jargs 0)
    let _ := (<- JR.callInherited this "GDInstruction" "collect_2" #[(<- JR.call this "p_1" #[(JV.int 0)]), (<- JR.getInherited this "GDInstruction" "selection")])
    let mut l_matched : JV := (JV.bool false)
    for jeach9 in (<- JR.elements (<- JR.getInherited this "GDInstruction" "selection")) do
        let mut l_layer : JV := jeach9
        if JR.truth (<- JR.call l_layer "isDestroyed_0" #[]) then
            continue
        if JR.truth (JR.not l_start) then
            l_matched := (JR.castLike l_matched (<- JR.bor l_matched (<- JR.cand (<- JR.ne (<- JR.alen (<- JR.getField l_layer "transition")) (JV.int 0)) (do pure (<- JR.call (<- JR.aget (<- JR.getField l_layer "transition") (JV.int 0)) "ended_0" #[])))))
            pure ()
        else
            if JR.truth (<- JR.cor (<- JR.eq (<- JR.alen (<- JR.getField l_layer "transition")) (JV.int 0)) (do pure (<- JR.call (<- JR.aget (<- JR.getField l_layer "transition") (JV.int 0)) "ended_0" #[]))) then
                let mut l_color : JV := (<- JR.call this "s_1" #[(JV.int 2)])
                JR.setField l_layer "transition" (<- JR.arrayOf "L" #[(<- JR.new "GDFlashTransition" #[(<- JR.getInherited this "GDInstruction" "state"), (<- JR.cond (<- JR.call l_color "isEmpty_0" #[]) (do pure (JV.int 0)) (do pure (<- JR.callStatic "GDRichText" "rgb_1" #[l_color]))), (<- JR.call this "n_1" #[(JV.int 3)]), (<- JR.call this "s_1" #[(JV.int 4)]), (<- JR.call this "s_1" #[(JV.int 5)]), (<- JR.cond (<- JR.call (<- JR.call this "p_1" #[(JV.int 6)]) "isEmpty_0" #[]) (do pure (JV.int 255)) (do pure (JR.toI (<- JR.call this "n_1" #[(JV.int 6)]))))])])
                l_matched := (JV.bool true)
                pure ()
        pure ()
    return (<- JR.ne (<- JR.getField this "inverted") l_matched)


def m_dialogueBox_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (<- JR.callInherited this "GDInstruction" "collect_2" #[(<- JR.call this "p_1" #[(JV.int 0)]), (<- JR.getInherited this "GDInstruction" "selection")])
    let mut l_operation : JV := (<- JR.call (<- JR.getField this "type") "substring_1" #[(<- JR.add (<- JR.call (<- JR.getField this "type") "lastIndexOf_1" #[(JV.str "::")]) (JV.int 2))])
    let mut l_frame : JV := (JR.asJ (<- JR.call (<- JR.getInherited this "GDInstruction" "state") "frameIndex_0" #[]))
    let mut l_matches : JV := (JV.bool false)
    for jeach10 in (<- JR.elements (<- JR.getInherited this "GDInstruction" "selection")) do
        let mut l_layer : JV := jeach10
        let mut l_box : JV := (<- JR.getField l_layer "dialogueBox")
        if JR.truth (<- JR.eq l_box (<- JR.getStatic "GDDialogueBox" "EMPTY")) then
            continue
        let _ := (<- JR.call l_box "input_2" #[(<- JR.getInherited this "GDInstruction" "state"), l_layer])
        let jsw2 : JV := l_operation
        let mut jfall2 := false
        let mut jswcontinue2 := false
        repeat
            if jfall2 || JR.caseOf jsw2 #[(JV.str "IsOpen")] then
                jfall2 := true
                l_matches := (JR.castLike l_matches (<- JR.bor l_matches (<- JR.call l_box "isOpen_0" #[])))
                jswcontinue2 := true
                break
            if jfall2 || JR.caseOf jsw2 #[(JV.str "IsTyping")] then
                jfall2 := true
                l_matches := (JR.castLike l_matches (<- JR.bor l_matches (<- JR.call l_box "typing_0" #[])))
                jswcontinue2 := true
                break
            if jfall2 || JR.caseOf jsw2 #[(JV.str "IsWaitingForChoice")] then
                jfall2 := true
                l_matches := (JR.castLike l_matches (<- JR.bor l_matches (<- JR.call l_box "waiting_0" #[])))
                jswcontinue2 := true
                break
            if jfall2 || JR.caseOf jsw2 #[(JV.str "WasFinished")] then
                jfall2 := true
                l_matches := (JR.castLike l_matches (<- JR.bor l_matches (<- JR.call l_box "finished_1" #[l_frame])))
                jswcontinue2 := true
                break
            if jfall2 || JR.caseOf jsw2 #[(JV.str "HasJustAdvanced")] then
                jfall2 := true
                l_matches := (JR.castLike l_matches (<- JR.bor l_matches (<- JR.call l_box "advanced_1" #[l_frame])))
                jswcontinue2 := true
                break
            if jfall2 || JR.caseOf jsw2 #[(JV.str "WasTypedCharacter")] then
                jfall2 := true
                l_matches := (JR.castLike l_matches (<- JR.bor l_matches (<- JR.call l_box "typed_1" #[l_frame])))
                jswcontinue2 := true
                break
            if jfall2 || JR.caseOf jsw2 #[(JV.str "WasChoicePicked")] then
                jfall2 := true
                l_matches := (JR.castLike l_matches (<- JR.bor l_matches (<- JR.call l_box "chose_1" #[l_frame])))
                jswcontinue2 := true
                break
            if jfall2 || JR.caseOf jsw2 #[(JV.str "IsChoicePicked")] then
                jfall2 := true
                l_matches := (JR.castLike l_matches (<- JR.bor l_matches (<- JR.cand (<- JR.call l_box "chose_1" #[l_frame]) (do pure (<- JR.call (<- JR.call l_box "picked_1" #[l_frame]) "equals_1" #[(<- JR.call this "s_1" #[(JV.int 1)])])))))
                jswcontinue2 := true
                break
            if jfall2 || JR.caseOf jsw2 #[(JV.str "Open")] then
                jfall2 := true
                let _ := (<- JR.call l_box "open_1" #[(<- JR.getInherited this "GDInstruction" "state")])
                break
            if jfall2 || JR.caseOf jsw2 #[(JV.str "Close")] then
                jfall2 := true
                let _ := (<- JR.call l_box "close_1" #[(<- JR.getInherited this "GDInstruction" "state")])
                break
            if jfall2 || JR.caseOf jsw2 #[(JV.str "Clear")] then
                jfall2 := true
                let _ := (<- JR.call l_box "clear_0" #[])
                break
            if jfall2 || JR.caseOf jsw2 #[(JV.str "SkipTyping")] then
                jfall2 := true
                let _ := (<- JR.call l_box "skip_0" #[])
                break
            if jfall2 || JR.caseOf jsw2 #[(JV.str "Advance")] then
                jfall2 := true
                let _ := (<- JR.call l_box "advance_1" #[(<- JR.getInherited this "GDInstruction" "state")])
                break
            if jfall2 || JR.caseOf jsw2 #[(JV.str "AddLine")] then
                jfall2 := true
                pure ()
            if jfall2 || JR.caseOf jsw2 #[(JV.str "ShowLine")] then
                jfall2 := true
                let _ := (<- JR.call l_box "addLine_5" #[(<- JR.getInherited this "GDInstruction" "state"), (<- JR.call this "s_1" #[(JV.int 1)]), (<- JR.call this "s_1" #[(JV.int 2)]), (<- JR.call this "s_1" #[(JV.int 3)]), (<- JR.call l_operation "equals_1" #[(JV.str "ShowLine")])])
                break
            if jfall2 || JR.caseOf jsw2 #[(JV.str "AddChoice")] then
                jfall2 := true
                let _ := (<- JR.call l_box "addChoice_2" #[(<- JR.call this "s_1" #[(JV.int 1)]), (<- JR.call this "s_1" #[(JV.int 2)])])
                break
            if jfall2 || JR.caseOf jsw2 #[(JV.str "SetTypingSpeed")] then
                jfall2 := true
                let _ := (<- JR.call l_box "setSpeed_1" #[(<- JR.call this "n_1" #[(JV.int 1)])])
                break
            if jfall2 || JR.caseOf jsw2 #[(JV.str "SetShouldPauseGame")] then
                jfall2 := true
                let _ := (<- JR.call l_box "setPause_2" #[(<- JR.getInherited this "GDInstruction" "state"), (<- JR.cor (<- JR.call (JV.str "yes") "equalsIgnoreCase_1" #[(<- JR.call this "p_1" #[(JV.int 1)])]) (do pure (<- JR.callStatic "Boolean" "parseBoolean_1" #[(<- JR.call this "p_1" #[(JV.int 1)])])))])
                break
            if jfall2 || JR.caseOf jsw2 #[(JV.str "SetShouldShowPortrait")] then
                jfall2 := true
                let _ := (<- JR.call l_box "setPortrait_1" #[(<- JR.cor (<- JR.call (JV.str "yes") "equalsIgnoreCase_1" #[(<- JR.call this "p_1" #[(JV.int 1)])]) (do pure (<- JR.callStatic "Boolean" "parseBoolean_1" #[(<- JR.call this "p_1" #[(JV.int 1)])])))])
                break
            if jfall2 || !(JR.caseOf jsw2 #[(JV.str "IsOpen"), (JV.str "IsTyping"), (JV.str "IsWaitingForChoice"), (JV.str "WasFinished"), (JV.str "HasJustAdvanced"), (JV.str "WasTypedCharacter"), (JV.str "WasChoicePicked"), (JV.str "IsChoicePicked"), (JV.str "Open"), (JV.str "Close"), (JV.str "Clear"), (JV.str "SkipTyping"), (JV.str "Advance"), (JV.str "AddLine"), (JV.str "ShowLine"), (JV.str "AddChoice"), (JV.str "SetTypingSpeed"), (JV.str "SetShouldPauseGame"), (JV.str "SetShouldShowPortrait")]) then
                jfall2 := true
                return (JV.bool false)
            break
        if jswcontinue2 then continue
        l_matches := (JV.bool true)
        pure ()
    return (<- JR.ne (<- JR.getField this "inverted") l_matches)


def m_withGamepadTester_5 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_controls : JV := (JR.arg jargs 0)
    let mut l_width : JV := (JR.asI (JR.arg jargs 1))
    let mut l_height : JV := (JR.asI (JR.arg jargs 2))
    let mut l_sceneWidth : JV := (JR.asI (JR.arg jargs 3))
    let mut l_sceneHeight : JV := (JR.asI (JR.arg jargs 4))
    JR.setField this "testerControls" l_controls
    JR.setField this "testerWidth" (JR.asI l_width)
    JR.setField this "testerHeight" (JR.asI l_height)
    JR.setField this "testerSceneWidth" (JR.asI l_sceneWidth)
    JR.setField this "testerSceneHeight" (JR.asI l_sceneHeight)
    return this


def m_weaponHud_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (<- JR.callInherited this "GDInstruction" "collect_2" #[(<- JR.call this "p_1" #[(JV.int 0)]), (<- JR.getInherited this "GDInstruction" "selection")])
    let mut l_operation : JV := (<- JR.call (<- JR.getField this "type") "substring_1" #[(<- JR.add (<- JR.call (<- JR.getField this "type") "lastIndexOf_1" #[(JV.str "::")]) (JV.int 2))])
    let mut l_matched : JV := (JV.bool false)
    for jeach11 in (<- JR.elements (<- JR.getInherited this "GDInstruction" "selection")) do
        let mut l_layer : JV := jeach11
        let mut l_hud : JV := (<- JR.getField l_layer "weaponHud")
        if JR.truth (<- JR.eq l_hud (<- JR.getStatic "GDWeaponHud" "EMPTY")) then
            continue
        let jsw3 : JV := l_operation
        let mut jfall3 := false
        let mut jswcontinue3 := false
        repeat
            if jfall3 || JR.caseOf jsw3 #[(JV.str "WasWeaponChanged")] then
                jfall3 := true
                l_matched := (JR.castLike l_matched (<- JR.bor l_matched (<- JR.call l_hud "changed_2" #[(<- JR.getInherited this "GDInstruction" "state"), l_layer])))
                jswcontinue3 := true
                break
            if jfall3 || JR.caseOf jsw3 #[(JV.str "SetSlot")] then
                jfall3 := true
                let _ := (<- JR.call l_hud "setSlot_6" #[(JR.toI (<- JR.call this "n_1" #[(JV.int 1)])), (<- JR.call this "s_1" #[(JV.int 3)]), (JR.toI (<- JR.call this "n_1" #[(JV.int 5)])), (JR.toI (<- JR.call this "n_1" #[(JV.int 6)])), (JR.toI (<- JR.call this "n_1" #[(JV.int 7)])), (<- JR.cor (<- JR.call (JV.str "yes") "equals_1" #[(<- JR.call this "p_1" #[(JV.int 8)])]) (do pure (<- JR.callStatic "Boolean" "parseBoolean_1" #[(<- JR.call this "p_1" #[(JV.int 8)])])))])
                break
            if jfall3 || JR.caseOf jsw3 #[(JV.str "SelectSlot")] then
                jfall3 := true
                let _ := (<- JR.call l_hud "select_2" #[(JR.toI (<- JR.call this "n_1" #[(JV.int 1)])), (<- JR.call (<- JR.getInherited this "GDInstruction" "state") "frameIndex_0" #[])])
                break
            if jfall3 || JR.caseOf jsw3 #[(JV.str "SetAmmo")] then
                jfall3 := true
                let _ := (<- JR.call l_hud "ammo_3" #[(JR.toI (<- JR.call this "n_1" #[(JV.int 1)])), (JR.toI (<- JR.call this "n_1" #[(JV.int 2)])), (JR.toI (<- JR.call this "n_1" #[(JV.int 3)]))])
                break
            if jfall3 || JR.caseOf jsw3 #[(JV.str "SetReloadTimeLeft")] then
                jfall3 := true
                let _ := (<- JR.call l_hud "reload_2" #[(<- JR.call this "n_1" #[(JV.int 1)]), (<- JR.call this "n_1" #[(JV.int 2)])])
                break
            if jfall3 || JR.caseOf jsw3 #[(JV.str "TriggerFireFlash")] then
                jfall3 := true
                pure ()
            if jfall3 || JR.caseOf jsw3 #[(JV.str "TriggerEmptyFlash")] then
                jfall3 := true
                let _ := (<- JR.call l_hud "flash_2" #[(<- JR.callStatic "System" "currentTimeMillis_0" #[]), (<- JR.call l_operation "equals_1" #[(JV.str "TriggerEmptyFlash")])])
                break
            if jfall3 || !(JR.caseOf jsw3 #[(JV.str "WasWeaponChanged"), (JV.str "SetSlot"), (JV.str "SelectSlot"), (JV.str "SetAmmo"), (JV.str "SetReloadTimeLeft"), (JV.str "TriggerFireFlash"), (JV.str "TriggerEmptyFlash")]) then
                jfall3 := true
                return (JV.bool false)
            break
        if jswcontinue3 then continue
        l_matched := (JV.bool true)
        pure ()
    return (<- JR.ne (<- JR.getField this "inverted") l_matched)


def m_upgradePicker_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (<- JR.callInherited this "GDInstruction" "collect_2" #[(<- JR.call this "p_1" #[(JV.int 0)]), (<- JR.getInherited this "GDInstruction" "selection")])
    let mut l_operation : JV := (<- JR.call (<- JR.getField this "type") "substring_1" #[(<- JR.add (<- JR.call (<- JR.getField this "type") "lastIndexOf_1" #[(JV.str "::")]) (JV.int 2))])
    let mut l_frame : JV := (JR.asJ (<- JR.call (<- JR.getInherited this "GDInstruction" "state") "frameIndex_0" #[]))
    let mut l_matches : JV := (JV.bool false)
    for jeach12 in (<- JR.elements (<- JR.getInherited this "GDInstruction" "selection")) do
        let mut l_layer : JV := jeach12
        let mut l_picker : JV := (<- JR.getField l_layer "upgradePicker")
        if JR.truth (<- JR.eq l_picker (<- JR.getStatic "GDUpgradePicker" "EMPTY")) then
            continue
        let _ := (<- JR.call l_picker "input_2" #[(<- JR.getInherited this "GDInstruction" "state"), l_layer])
        let jsw4 : JV := l_operation
        let mut jfall4 := false
        let mut jswcontinue4 := false
        repeat
            if jfall4 || JR.caseOf jsw4 #[(JV.str "IsOpen")] then
                jfall4 := true
                l_matches := (JR.castLike l_matches (<- JR.bor l_matches (<- JR.call l_picker "isOpen_0" #[])))
                jswcontinue4 := true
                break
            if jfall4 || JR.caseOf jsw4 #[(JV.str "WasCardPicked")] then
                jfall4 := true
                l_matches := (JR.castLike l_matches (<- JR.bor l_matches (<- JR.call l_picker "wasPicked_1" #[l_frame])))
                jswcontinue4 := true
                break
            if jfall4 || JR.caseOf jsw4 #[(JV.str "IsCardPicked")] then
                jfall4 := true
                l_matches := (JR.castLike l_matches (<- JR.bor l_matches (<- JR.call l_picker "picked_2" #[l_frame, (<- JR.call this "s_1" #[(JV.int 1)])])))
                jswcontinue4 := true
                break
            if jfall4 || JR.caseOf jsw4 #[(JV.str "WasRerolled")] then
                jfall4 := true
                l_matches := (JR.castLike l_matches (<- JR.bor l_matches (<- JR.call l_picker "rerolled_1" #[l_frame])))
                jswcontinue4 := true
                break
            if jfall4 || JR.caseOf jsw4 #[(JV.str "Clear")] then
                jfall4 := true
                let _ := (<- JR.call l_picker "clear_0" #[])
                break
            if jfall4 || JR.caseOf jsw4 #[(JV.str "AddCard")] then
                jfall4 := true
                let _ := (<- JR.call l_picker "add_7" #[(<- JR.call this "s_1" #[(JV.int 1)]), (<- JR.call this "s_1" #[(JV.int 2)]), (<- JR.call this "s_1" #[(JV.int 3)]), (<- JR.call this "s_1" #[(JV.int 4)]), (<- JR.call this "s_1" #[(JV.int 5)]), (<- JR.call this "s_1" #[(JV.int 6)]), (<- JR.call this "s_1" #[(JV.int 7)])])
                break
            if jfall4 || JR.caseOf jsw4 #[(JV.str "SetTitle")] then
                jfall4 := true
                JR.setField l_picker "title" (<- JR.call this "s_1" #[(JV.int 1)])
                break
            if jfall4 || JR.caseOf jsw4 #[(JV.str "SetSubtitle")] then
                jfall4 := true
                JR.setField l_picker "subtitle" (<- JR.call this "s_1" #[(JV.int 1)])
                break
            if jfall4 || JR.caseOf jsw4 #[(JV.str "SetRerollText")] then
                jfall4 := true
                JR.setField l_picker "rerollText" (<- JR.call this "s_1" #[(JV.int 1)])
                break
            if jfall4 || JR.caseOf jsw4 #[(JV.str "SetRerollCount")] then
                jfall4 := true
                JR.setField l_picker "rerolls" (JR.asI (<- JR.callStatic "Math" "max_2" #[(JV.int 0), (JR.toI (<- JR.call this "n_1" #[(JV.int 1)]))]))
                break
            if jfall4 || JR.caseOf jsw4 #[(JV.str "Open")] then
                jfall4 := true
                let _ := (<- JR.call l_picker "open_1" #[(<- JR.getInherited this "GDInstruction" "state")])
                break
            if jfall4 || JR.caseOf jsw4 #[(JV.str "Close")] then
                jfall4 := true
                let _ := (<- JR.call l_picker "close_1" #[(<- JR.getInherited this "GDInstruction" "state")])
                break
            if jfall4 || !(JR.caseOf jsw4 #[(JV.str "IsOpen"), (JV.str "WasCardPicked"), (JV.str "IsCardPicked"), (JV.str "WasRerolled"), (JV.str "Clear"), (JV.str "AddCard"), (JV.str "SetTitle"), (JV.str "SetSubtitle"), (JV.str "SetRerollText"), (JV.str "SetRerollCount"), (JV.str "Open"), (JV.str "Close")]) then
                jfall4 := true
                return (JV.bool false)
            break
        if jswcontinue4 then continue
        l_matches := (JV.bool true)
        pure ()
    return (<- JR.ne (<- JR.getField this "inverted") l_matches)


def m_inventory_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (<- JR.callInherited this "GDInstruction" "collect_2" #[(<- JR.call this "p_1" #[(JV.int 0)]), (<- JR.getInherited this "GDInstruction" "selection")])
    let mut l_op : JV := (<- JR.call (<- JR.getField this "type") "substring_1" #[(<- JR.add (<- JR.call (<- JR.getField this "type") "lastIndexOf_1" #[(JV.str "::")]) (JV.int 2))])
    let mut l_matched : JV := (JV.bool false)
    for jeach13 in (<- JR.elements (<- JR.getInherited this "GDInstruction" "selection")) do
        let mut l_layer : JV := jeach13
        let mut l_shop : JV := (<- JR.getField l_layer "shop")
        if JR.truth (<- JR.eq l_shop (<- JR.getStatic "GDShopDialog" "EMPTY")) then
            continue
        let _ := (<- JR.call l_shop "input_2" #[(<- JR.getInherited this "GDInstruction" "state"), l_layer])
        if true then
            let jsw5 : JV := l_op
            let mut jfall5 := false
            let mut jswcontinue5 := false
            let mut l_source : JV := JV.null
            let mut l_values : JV := JV.null
            let mut l_path : JV := JV.null
            let mut l_id : JV := JV.null
            let mut l_item : JV := JV.null
            repeat
                if jfall5 || JR.caseOf jsw5 #[(JV.str "IsOpen")] then
                    jfall5 := true
                    l_matched := (JR.castLike l_matched (<- JR.bor l_matched (<- JR.call l_layer "isVisible_0" #[])))
                    jswcontinue5 := true
                    break
                if jfall5 || JR.caseOf jsw5 #[(JV.str "IsItemBought")] then
                    jfall5 := true
                    l_matched := (JR.castLike l_matched (<- JR.bor l_matched (JR.not (<- JR.call (<- JR.call l_shop "bought_0" #[]) "isEmpty_0" #[]))))
                    jswcontinue5 := true
                    break
                if jfall5 || JR.caseOf jsw5 #[(JV.str "WasItemBought")] then
                    jfall5 := true
                    l_matched := (JR.castLike l_matched (<- JR.bor l_matched (<- JR.call (<- JR.call l_shop "bought_0" #[]) "equals_1" #[(<- JR.call this "s_1" #[(JV.int 1)])])))
                    jswcontinue5 := true
                    break
                if jfall5 || JR.caseOf jsw5 #[(JV.str "IsPurchaseFailed")] then
                    jfall5 := true
                    l_matched := (JR.castLike l_matched (<- JR.bor l_matched (JR.not (<- JR.call (<- JR.call l_shop "failure_0" #[]) "isEmpty_0" #[]))))
                    jswcontinue5 := true
                    break
                if jfall5 || JR.caseOf jsw5 #[(JV.str "WasClosed")] then
                    jfall5 := true
                    l_matched := (JR.castLike l_matched (<- JR.bor l_matched (<- JR.call l_shop "closed_1" #[(<- JR.call (<- JR.getInherited this "GDInstruction" "state") "frameIndex_0" #[])])))
                    jswcontinue5 := true
                    break
                if jfall5 || JR.caseOf jsw5 #[(JV.str "IsItemLocked")] then
                    jfall5 := true
                    l_matched := (JR.castLike l_matched (<- JR.bor l_matched (<- JR.cand (<- JR.call l_shop "known_1" #[(<- JR.call this "s_1" #[(JV.int 1)])]) (do pure (<- JR.getField (<- JR.call l_shop "item_1" #[(<- JR.call this "s_1" #[(JV.int 1)])]) "locked")))))
                    jswcontinue5 := true
                    break
                if jfall5 || JR.caseOf jsw5 #[(JV.str "Open")] then
                    jfall5 := true
                    let _ := (<- JR.call l_shop "open_2" #[l_layer, (<- JR.call (<- JR.getInherited this "GDInstruction" "state") "frameIndex_0" #[])])
                    break
                if jfall5 || JR.caseOf jsw5 #[(JV.str "Amount")] then
                    jfall5 := true
                    l_matched := (JR.castLike l_matched (<- JR.bor l_matched (<- JR.call this "matches_2" #[(<- JR.call l_shop "amount_0" #[]), (JV.int 1)])))
                    jswcontinue5 := true
                    break
                if jfall5 || JR.caseOf jsw5 #[(JV.str "SetAmount")] then
                    jfall5 := true
                    let _ := (<- JR.call l_shop "amount_1" #[(JR.toI (<- JR.call this "adjusted_2" #[(<- JR.call l_shop "amount_0" #[]), (JV.int 1)]))])
                    break
                if jfall5 || JR.caseOf jsw5 #[(JV.str "SetAmountInstantly")] then
                    jfall5 := true
                    let _ := (<- JR.call l_shop "amount_1" #[(JR.toI (<- JR.call this "n_1" #[(JV.int 1)]))])
                    break
                if jfall5 || JR.caseOf jsw5 #[(JV.str "SetMoney")] then
                    jfall5 := true
                    let _ := (<- JR.call l_shop "money_2" #[(<- JR.call this "s_1" #[(JV.int 1)]), (JR.toI (<- JR.call this "n_1" #[(JV.int 2)]))])
                    break
                if jfall5 || JR.caseOf jsw5 #[(JV.str "AddItem")] then
                    jfall5 := true
                    let _ := (<- JR.call l_shop "add_6" #[(<- JR.call this "s_1" #[(JV.int 1)]), (<- JR.call this "s_1" #[(JV.int 2)]), (<- JR.call this "s_1" #[(JV.int 3)]), (JR.toI (<- JR.call this "n_1" #[(JV.int 4)])), (<- JR.call this "s_1" #[(JV.int 5)]), (<- JR.call this "s_1" #[(JV.int 6)])])
                    break
                if jfall5 || JR.caseOf jsw5 #[(JV.str "AddItemsFromVariable")] then
                    jfall5 := true
                    l_source := (<- JR.call this "p_1" #[(JV.int 1)])
                    l_values := (<- JR.call (<- JR.getInherited this "GDInstruction" "variables") "get_2" #[(<- JR.callInherited this "GDInstruction" "owner_1" #[l_source]), l_source])
                    if true then
                        let mut l_i : JV := (JR.asI (JV.int 0))
                        repeat
                            if !(JR.truth (<- JR.call (<- JR.getInherited this "GDInstruction" "variables") "has_2" #[l_values, (<- JR.callStatic "Integer" "toString_1" #[l_i])])) then break
                            let mut l_row : JV := (<- JR.call (<- JR.getInherited this "GDInstruction" "variables") "get_2" #[l_values, (<- JR.callStatic "Integer" "toString_1" #[l_i])])
                            let _ := (<- JR.call l_shop "add_6" #[(<- JR.call (<- JR.call (<- JR.getInherited this "GDInstruction" "variables") "get_2" #[l_row, (JV.str "Id")]) "toString_0" #[]), (<- JR.call (<- JR.call (<- JR.getInherited this "GDInstruction" "variables") "get_2" #[l_row, (JV.str "Title")]) "toString_0" #[]), (<- JR.call (<- JR.call (<- JR.getInherited this "GDInstruction" "variables") "get_2" #[l_row, (JV.str "Description")]) "toString_0" #[]), (JR.toI (<- JR.callInherited this "GDInstruction" "numericVariable_2" #[l_row, (JV.str "Price")])), (<- JR.call (<- JR.call (<- JR.getInherited this "GDInstruction" "variables") "get_2" #[l_row, (JV.str "Icon")]) "toString_0" #[]), (<- JR.call (<- JR.call (<- JR.getInherited this "GDInstruction" "variables") "get_2" #[l_row, (JV.str "Category")]) "toString_0" #[])])
                            l_i := (JR.inc l_i)
                            pure ()
                        pure ()
                    break
                if jfall5 || JR.caseOf jsw5 #[(JV.str "SaveToVariable")] then
                    jfall5 := true
                    pure ()
                if jfall5 || JR.caseOf jsw5 #[(JV.str "LoadFromVariable")] then
                    jfall5 := true
                    l_path := (<- JR.concat (<- JR.call this "p_1" #[(JV.int 1)]) (JV.str ".ShopInventory"))
                    if JR.truth (<- JR.call (JV.str "SaveToVariable") "equals_1" #[l_op]) then
                        let _ := (<- JR.call (<- JR.getInherited this "GDInstruction" "variables") "set_3" #[(<- JR.callInherited this "GDInstruction" "owner_1" #[l_path]), l_path, (<- JR.call l_shop "save_0" #[])])
                        pure ()
                    else
                        if JR.truth (<- JR.call (<- JR.getInherited this "GDInstruction" "variables") "has_2" #[(<- JR.callInherited this "GDInstruction" "owner_1" #[l_path]), l_path]) then
                            let _ := (<- JR.call l_shop "load_1" #[(<- JR.call (<- JR.call (<- JR.getInherited this "GDInstruction" "variables") "get_2" #[(<- JR.callInherited this "GDInstruction" "owner_1" #[l_path]), l_path]) "toString_0" #[])])
                            pure ()
                    break
                if jfall5 || !(JR.caseOf jsw5 #[(JV.str "IsOpen"), (JV.str "IsItemBought"), (JV.str "WasItemBought"), (JV.str "IsPurchaseFailed"), (JV.str "WasClosed"), (JV.str "IsItemLocked"), (JV.str "Open"), (JV.str "Amount"), (JV.str "SetAmount"), (JV.str "SetAmountInstantly"), (JV.str "SetMoney"), (JV.str "AddItem"), (JV.str "AddItemsFromVariable"), (JV.str "SaveToVariable"), (JV.str "LoadFromVariable")]) then
                    jfall5 := true
                    l_id := (<- JR.call this "s_1" #[(JV.int 1)])
                    if JR.truth (JR.not (<- JR.call l_shop "known_1" #[l_id])) then
                        jswcontinue5 := true
                        break
                    l_item := (<- JR.call l_shop "item_1" #[l_id])
                    let jsw6 : JV := l_op
                    let mut jfall6 := false
                    repeat
                        if jfall6 || JR.caseOf jsw6 #[(JV.str "SetItemMaxLevel")] then
                            jfall6 := true
                            JR.setField l_item "max" (JR.asI (<- JR.callStatic "Math" "max_2" #[(JV.int 0), (JR.toI (<- JR.call this "n_1" #[(JV.int 2)]))]))
                            break
                        if jfall6 || JR.caseOf jsw6 #[(JV.str "SetItemLevel")] then
                            jfall6 := true
                            JR.setField l_item "level" (JR.asI (<- JR.callStatic "Math" "max_2" #[(JV.int 0), (JR.toI (<- JR.call this "n_1" #[(JV.int 2)]))]))
                            break
                        if jfall6 || JR.caseOf jsw6 #[(JV.str "SetItemPriceMultiplier")] then
                            jfall6 := true
                            JR.setField l_item "multiplier" (JR.asD (<- JR.callStatic "Math" "max_2" #[(JV.int 0), (<- JR.call this "n_1" #[(JV.int 2)])]))
                            break
                        if jfall6 || JR.caseOf jsw6 #[(JV.str "SetItemCurrency")] then
                            jfall6 := true
                            JR.setField l_item "currency" (<- JR.call this "s_1" #[(JV.int 2)])
                            break
                        if jfall6 || JR.caseOf jsw6 #[(JV.str "SetItemCanBeEquipped")] then
                            jfall6 := true
                            JR.setField l_item "equip" (<- JR.cor (<- JR.call (JV.str "yes") "equals_1" #[(<- JR.call this "p_1" #[(JV.int 2)])]) (do pure (<- JR.callStatic "Boolean" "parseBoolean_1" #[(<- JR.call this "p_1" #[(JV.int 2)])])))
                            break
                        if jfall6 || JR.caseOf jsw6 #[(JV.str "EquipItem")] then
                            jfall6 := true
                            let _ := (<- JR.call l_shop "equip_1" #[l_item])
                            break
                        if jfall6 || JR.caseOf jsw6 #[(JV.str "LockItem")] then
                            jfall6 := true
                            JR.setField l_item "locked" (<- JR.cor (<- JR.call (JV.str "yes") "equals_1" #[(<- JR.call this "p_1" #[(JV.int 2)])]) (do pure (<- JR.callStatic "Boolean" "parseBoolean_1" #[(<- JR.call this "p_1" #[(JV.int 2)])])))
                            JR.setField l_item "lockReason" (<- JR.call this "s_1" #[(JV.int 3)])
                            break
                        if jfall6 || !(JR.caseOf jsw6 #[(JV.str "SetItemMaxLevel"), (JV.str "SetItemLevel"), (JV.str "SetItemPriceMultiplier"), (JV.str "SetItemCurrency"), (JV.str "SetItemCanBeEquipped"), (JV.str "EquipItem"), (JV.str "LockItem")]) then
                            jfall6 := true
                            return (JV.bool false)
                        break
                    break
                break
            if jswcontinue5 then continue
            pure ()
        l_matched := (JV.bool true)
        pure ()
    return (<- JR.ne (<- JR.getField this "inverted") l_matched)


def m_dialog_0 (this : JV) (jargs : Array JV) : JM JV := do
    if JR.truth (<- JR.call (<- JR.getField this "type") "equals_1" #[(JV.str "SettingsDialog::IsToggleOn")]) then
        return (<- JR.ne (<- JR.getField this "inverted") ((<- JR.ge (<- JR.call (<- JR.getField (<- JR.getInherited this "GDInstruction" "state") "dialogs") "number_1" #[(<- JR.call this "s_1" #[(JV.int 1)])]) (JV.double 0.5))))
    if JR.truth (<- JR.call (<- JR.getField this "type") "equals_1" #[(JV.str "SettingsDialog::ChoiceValue")]) then
        return (<- JR.ne (<- JR.getField this "inverted") (<- JR.callStatic "GDInstructionOperands" "compare_3" #[(<- JR.call (<- JR.call (<- JR.getField (<- JR.getInherited this "GDInstruction" "state") "dialogs") "label_1" #[(<- JR.call this "s_1" #[(JV.int 3)])]) "compareTo_1" #[(<- JR.call this "s_1" #[(JV.int 2)])]), (<- JR.call this "p_1" #[(JV.int 1)]), (JV.int 0)]))
    let _ := (<- JR.callInherited this "GDInstruction" "collect_2" #[(<- JR.call this "p_1" #[(JV.int 0)]), (<- JR.getInherited this "GDInstruction" "selection")])
    let mut l_operation : JV := (<- JR.call (<- JR.getField this "type") "substring_1" #[(<- JR.add (<- JR.call (<- JR.getField this "type") "lastIndexOf_1" #[(JV.str "::")]) (JV.int 2))])
    let mut l_matched : JV := (JV.bool false)
    for jeach14 in (<- JR.elements (<- JR.getInherited this "GDInstruction" "selection")) do
        let mut l_layer : JV := jeach14
        let mut l_dialog : JV := (<- JR.getField l_layer "dialog")
        if JR.truth (<- JR.eq l_dialog (<- JR.getStatic "GDSettingsDialog" "EMPTY")) then
            continue
        let _ := (<- JR.call l_dialog "input_2" #[(<- JR.getInherited this "GDInstruction" "state"), l_layer])
        let jsw7 : JV := l_operation
        let mut jfall7 := false
        let mut jswcontinue7 := false
        repeat
            if jfall7 || JR.caseOf jsw7 #[(JV.str "AddSlider")] then
                jfall7 := true
                let _ := (<- JR.call l_dialog "slider_9" #[(<- JR.getInherited this "GDInstruction" "state"), (<- JR.call this "s_1" #[(JV.int 1)]), (<- JR.call this "s_1" #[(JV.int 2)]), (<- JR.call this "n_1" #[(JV.int 3)]), (<- JR.call this "n_1" #[(JV.int 4)]), (<- JR.call this "n_1" #[(JV.int 5)]), (<- JR.call this "n_1" #[(JV.int 6)]), (<- JR.call this "s_1" #[(JV.int 7)]), (<- JR.call this "s_1" #[(JV.int 8)])])
                break
            if jfall7 || JR.caseOf jsw7 #[(JV.str "AddChoice")] then
                jfall7 := true
                let _ := (<- JR.call l_dialog "choice_6" #[(<- JR.getInherited this "GDInstruction" "state"), (<- JR.call this "s_1" #[(JV.int 1)]), (<- JR.call this "s_1" #[(JV.int 2)]), (<- JR.call this "s_1" #[(JV.int 3)]), (JR.toI (<- JR.call this "n_1" #[(JV.int 4)])), (<- JR.call this "s_1" #[(JV.int 5)])])
                break
            if jfall7 || JR.caseOf jsw7 #[(JV.str "AddToggle")] then
                jfall7 := true
                let _ := (<- JR.call l_dialog "toggle_5" #[(<- JR.getInherited this "GDInstruction" "state"), (<- JR.call this "s_1" #[(JV.int 1)]), (<- JR.call this "s_1" #[(JV.int 2)]), (<- JR.cor (<- JR.call (JV.str "yes") "equalsIgnoreCase_1" #[(<- JR.call this "p_1" #[(JV.int 3)])]) (do pure (<- JR.callStatic "Boolean" "parseBoolean_1" #[(<- JR.call this "p_1" #[(JV.int 3)])]))), (<- JR.call this "s_1" #[(JV.int 4)])])
                break
            if jfall7 || JR.caseOf jsw7 #[(JV.str "SetDescription")] then
                jfall7 := true
                let _ := (<- JR.call l_dialog "describe_2" #[(<- JR.call this "s_1" #[(JV.int 1)]), (<- JR.call this "s_1" #[(JV.int 2)])])
                break
            if jfall7 || JR.caseOf jsw7 #[(JV.str "Open")] then
                jfall7 := true
                let _ := (<- JR.call l_dialog "open_2" #[(<- JR.getInherited this "GDInstruction" "state"), l_layer])
                break
            if jfall7 || JR.caseOf jsw7 #[(JV.str "IsOpen")] then
                jfall7 := true
                l_matched := (JR.castLike l_matched (<- JR.bor l_matched (<- JR.call l_layer "isVisible_0" #[])))
                jswcontinue7 := true
                break
            if jfall7 || JR.caseOf jsw7 #[(JV.str "WasClosed")] then
                jfall7 := true
                l_matched := (JR.castLike l_matched (<- JR.bor l_matched (<- JR.call l_dialog "wasClosed_1" #[(<- JR.call (<- JR.getInherited this "GDInstruction" "state") "frameIndex_0" #[])])))
                jswcontinue7 := true
                break
            if jfall7 || JR.caseOf jsw7 #[(JV.str "WasAnySettingChanged")] then
                jfall7 := true
                l_matched := (JR.castLike l_matched (<- JR.bor l_matched (<- JR.call l_dialog "changed_1" #[(<- JR.call (<- JR.getInherited this "GDInstruction" "state") "frameIndex_0" #[])])))
                jswcontinue7 := true
                break
            if jfall7 || JR.caseOf jsw7 #[(JV.str "IsSelectionMoved")] then
                jfall7 := true
                l_matched := (JR.castLike l_matched (<- JR.bor l_matched (<- JR.call l_dialog "moved_1" #[(<- JR.call (<- JR.getInherited this "GDInstruction" "state") "frameIndex_0" #[])])))
                jswcontinue7 := true
                break
            if jfall7 || JR.caseOf jsw7 #[(JV.str "IsButtonClicked")] then
                jfall7 := true
                l_matched := (JR.castLike l_matched (<- JR.bor l_matched (<- JR.call l_dialog "clicked_1" #[(<- JR.call this "s_1" #[(JV.int 1)])])))
                jswcontinue7 := true
                break
            if jfall7 || !(JR.caseOf jsw7 #[(JV.str "AddSlider"), (JV.str "AddChoice"), (JV.str "AddToggle"), (JV.str "SetDescription"), (JV.str "Open"), (JV.str "IsOpen"), (JV.str "WasClosed"), (JV.str "WasAnySettingChanged"), (JV.str "IsSelectionMoved"), (JV.str "IsButtonClicked")]) then
                jfall7 := true
                return (JV.bool false)
            break
        if jswcontinue7 then continue
        l_matched := (JV.bool true)
        pure ()
    return (<- JR.ne (<- JR.getField this "inverted") l_matched)


def m_withAbsorptionSlots_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_source : JV := (JR.asI (JR.arg jargs 0))
    let mut l_target : JV := (JR.asI (JR.arg jargs 1))
    JR.setField this "absorptionSource" (JR.asI l_source)
    JR.setField this "absorptionTarget" (JR.asI l_target)
    return this


def m_execute_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_index : JV := (JR.asI (JR.arg jargs 0))
    let mut l_picked : JV := (JR.arg jargs 1)
    JR.setInherited this "GDInstruction" "context" l_picked
    let _ := (<- JR.call (<- JR.getInherited this "GDInstruction" "selection") "clear_0" #[])
    JR.setInherited this "GDInstruction" "selected" (JV.int 0)
    if JR.truth (<- JR.cand (JR.not (<- JR.call (<- JR.getField this "directoryResult") "isEmpty_0" #[])) (do pure (JR.not (<- JR.call (<- JR.getStatic "GDDirectories" "OK") "equals_1" #[(<- JR.call (<- JR.getInherited this "GDInstruction" "variables") "get_2" #[(<- JR.getInherited this "GDInstruction" "scene"), (<- JR.getField this "directoryResult")])])))) then
        return (JV.bool false)
    if JR.truth (<- JR.cor (<- JR.cor (<- JR.cor (<- JR.call (<- JR.getField this "type") "equals_1" #[(JV.str "Absorbus::PlaceImage")]) (do pure (<- JR.call (<- JR.getField this "type") "equals_1" #[(JV.str "Absorbus::RemoveWithImage")]))) (do pure (<- JR.call (<- JR.getField this "type") "equals_1" #[(JV.str "Absorbus::Absorb")]))) (do pure (<- JR.call (<- JR.getField this "type") "equals_1" #[(JV.str "Absorbus::AreGoingNearer")]))) then
        return (<- JR.ne (<- JR.getField this "inverted") (<- JR.callStatic "GDAbsorbus" "execute_5" #[this, (<- JR.getField this "type"), l_picked, (<- JR.getField this "absorptionSource"), (<- JR.getField this "absorptionTarget")]))
    if JR.truth (<- JR.call (<- JR.getField this "type") "startsWith_1" #[(JV.str "JointConnector::")]) then
        return (<- JR.callStatic "GDJointConnector" "execute_4" #[this, (<- JR.getField this "type"), l_picked, l_index])
    if JR.truth (<- JR.cor (<- JR.call (<- JR.getField this "type") "equals_1" #[(JV.str "DungeonGenerator::GenerateDungeonRooms")]) (do pure (<- JR.call (<- JR.getField this "type") "equals_1" #[(JV.str "DungeonGenerator::GenerateDungeonCave")]))) then
        return (<- JR.callStatic "GDDungeonGenerator" "generate_4" #[this, (<- JR.call (<- JR.getField this "type") "endsWith_1" #[(JV.str "Cave")]), (<- JR.getField this "namedObjects"), (<- JR.getField this "dungeonImages")])
    if JR.truth (<- JR.call (<- JR.getField this "type") "equals_1" #[(JV.str "DungeonGenerator::IsRoomEntrance")]) then
        let _ := (<- JR.callInherited this "GDInstruction" "collect_2" #[(<- JR.call this "p_1" #[(JV.int 1)]), (<- JR.getInherited this "GDInstruction" "selection")])
        return (<- JR.ne (<- JR.getField this "inverted") ((<- JR.cand (JR.not (<- JR.call (<- JR.getInherited this "GDInstruction" "selection") "isEmpty_0" #[])) (do pure (<- JR.ne (<- JR.callInherited this "GDInstruction" "numericVariable_2" #[(<- JR.getField (<- JR.callInherited this "GDInstruction" "sourceLayer_1" #[(<- JR.getInherited this "GDInstruction" "selection")]) "gdObject"), (JV.str "__DungeonGenerator.IsRoomEntrance")]) (JV.double 0.0))))))
    if JR.truth (<- JR.call (<- JR.getField this "type") "startsWith_1" #[(JV.str "DialogueTree::")]) then
        return (<- JR.ne (<- JR.getField this "inverted") (<- JR.call (<- JR.getField (<- JR.getInherited this "GDInstruction" "state") "dialogue") "execute_3" #[this, (<- JR.call (<- JR.getField this "type") "substring_1" #[(<- JR.call (JV.str "DialogueTree::") "length_0" #[])]), (<- JR.call (<- JR.getInherited this "GDInstruction" "state") "frameIndex_0" #[])]))
    if JR.truth (<- JR.call (<- JR.getField this "type") "startsWith_1" #[(JV.str "BoidsMovement::BoidsMovement::")]) then
        let mut l_operation : JV := (<- JR.call (<- JR.getField this "type") "substring_1" #[(<- JR.add (<- JR.call (<- JR.getField this "type") "lastIndexOf_1" #[(JV.str "::")]) (JV.int 2))])
        if JR.truth (<- JR.call (JV.str "MoveToObject") "equals_1" #[l_operation]) then
            let _ := (<- JR.callInherited this "GDInstruction" "collect_2" #[(<- JR.call this "p_1" #[(JV.int 2)]), (<- JR.getInherited this "GDInstruction" "selection")])
            if JR.truth (<- JR.call (<- JR.getInherited this "GDInstruction" "selection") "isEmpty_0" #[]) then
                return (JV.bool false)
            let mut l_target : JV := (<- JR.call (<- JR.getInherited this "GDInstruction" "selection") "get_1" #[(JV.int 0)])
            let _ := (<- JR.callInherited this "GDInstruction" "collect_2" #[(<- JR.call this "p_1" #[(JV.int 0)]), (<- JR.getInherited this "GDInstruction" "selection")])
            let mut l_weight : JV := (JR.asD (<- JR.call this "n_1" #[(JV.int 3)]))
            for jeach19 in (<- JR.elements (<- JR.getInherited this "GDInstruction" "selection")) do
                let mut l_bird : JV := jeach19
                let _ := (<- JR.call (<- JR.getField (<- JR.getInherited this "GDInstruction" "state") "flock") "seek_3" #[l_bird, l_target, l_weight])
                pure ()
            pure ()
        else
            if JR.truth (<- JR.call (JV.str "MoveToPosition") "equals_1" #[l_operation]) then
                let mut l_x : JV := (JR.asD (<- JR.call this "n_1" #[(JV.int 2)]))
                let mut l_y : JV := (JR.asD (<- JR.call this "n_1" #[(JV.int 3)]))
                let mut l_weight : JV := (JR.asD (<- JR.call this "n_1" #[(JV.int 4)]))
                let _ := (<- JR.callInherited this "GDInstruction" "collect_2" #[(<- JR.call this "p_1" #[(JV.int 0)]), (<- JR.getInherited this "GDInstruction" "selection")])
                for jeach18 in (<- JR.elements (<- JR.getInherited this "GDInstruction" "selection")) do
                    let mut l_bird : JV := jeach18
                    let _ := (<- JR.call (<- JR.getField (<- JR.getInherited this "GDInstruction" "state") "flock") "seek_4" #[l_bird, l_x, l_y, l_weight])
                    pure ()
                pure ()
            else
                if JR.truth (<- JR.call (JV.str "AvoidObject") "equals_1" #[l_operation]) then
                    let mut l_radius : JV := (JR.asD (<- JR.call this "n_1" #[(JV.int 3)]))
                    let mut l_weight : JV := (JR.asD (<- JR.call this "n_1" #[(JV.int 4)]))
                    let mut l_obstacles : JV := (<- JR.new "ArrayList" #[])
                    let _ := (<- JR.callInherited this "GDInstruction" "collect_2" #[(<- JR.call this "p_1" #[(JV.int 2)]), l_obstacles])
                    let _ := (<- JR.callInherited this "GDInstruction" "collect_2" #[(<- JR.call this "p_1" #[(JV.int 0)]), (<- JR.getInherited this "GDInstruction" "selection")])
                    for jeach16 in (<- JR.elements (<- JR.getInherited this "GDInstruction" "selection")) do
                        let mut l_bird : JV := jeach16
                        for jeach17 in (<- JR.elements l_obstacles) do
                            let mut l_obstacle : JV := jeach17
                            if JR.truth (<- JR.ne l_bird l_obstacle) then
                                let _ := (<- JR.call (<- JR.getField (<- JR.getInherited this "GDInstruction" "state") "flock") "avoid_5" #[l_bird, (<- JR.call (<- JR.getField l_obstacle "gdObject") "CenterX_0" #[]), (<- JR.call (<- JR.getField l_obstacle "gdObject") "CenterY_0" #[]), l_radius, l_weight])
                                pure ()
                            pure ()
                        pure ()
                    pure ()
                else
                    if JR.truth (<- JR.call l_operation "startsWith_1" #[(JV.str "Set")]) then
                        let _ := (<- JR.callInherited this "GDInstruction" "collect_2" #[(<- JR.call this "p_1" #[(JV.int 0)]), (<- JR.getInherited this "GDInstruction" "selection")])
                        let mut l_key : JV := (<- JR.call l_operation "substring_1" #[(JV.int 3)])
                        let mut l_value : JV := (JR.asD (<- JR.call this "n_1" #[(JV.int 2)]))
                        for jeach15 in (<- JR.elements (<- JR.getInherited this "GDInstruction" "selection")) do
                            let mut l_bird : JV := jeach15
                            let _ := (<- JR.call (<- JR.getField (<- JR.getInherited this "GDInstruction" "state") "flock") "set_3" #[l_bird, l_key, l_value])
                            pure ()
                        pure ()
        return (JV.bool true)
    if JR.truth (<- JR.cor (<- JR.call (<- JR.getField this "type") "equals_1" #[(JV.str "GameOverDialog::GameOverDialog::SetScore")]) (do pure (<- JR.call (<- JR.getField this "type") "equals_1" #[(JV.str "GameOverDialog::GameOverDialog::IsRetryClicked")]))) then
        let _ := (<- JR.callInherited this "GDInstruction" "collect_2" #[(<- JR.call this "p_1" #[(JV.int 0)]), (<- JR.getInherited this "GDInstruction" "selection")])
        let mut l_accepted : JV := (JV.bool false)
        for jeach20 in (<- JR.elements (<- JR.getInherited this "GDInstruction" "selection")) do
            let mut l_dialogLayer : JV := jeach20
            let mut l_gameOver : JV := (<- JR.getField l_dialogLayer "gameOverDialog")
            if JR.truth (<- JR.eq l_gameOver (<- JR.getStatic "GDGameOverDialog" "EMPTY")) then
                continue
            if JR.truth (<- JR.call (<- JR.getField this "type") "endsWith_1" #[(JV.str "::SetScore")]) then
                let _ := (<- JR.call l_gameOver "setScore_1" #[(JR.toI (<- JR.call this "n_1" #[(JV.int 1)]))])
                l_accepted := (JV.bool true)
                pure ()
            else
                l_accepted := (JR.castLike l_accepted (<- JR.bor l_accepted (<- JR.call l_gameOver "retryClicked_2" #[(<- JR.getInherited this "GDInstruction" "state"), l_dialogLayer])))
                pure ()
            pure ()
        return (<- JR.ne (<- JR.getField this "inverted") l_accepted)
    if JR.truth (<- JR.cand (<- JR.getField (<- JR.getField (<- JR.getInherited this "GDInstruction" "state") "quests") "enabled") (do pure ((<- JR.cor (<- JR.cor (<- JR.cor (<- JR.cor (<- JR.cor (<- JR.cor (<- JR.call (<- JR.getField this "type") "startsWith_1" #[(JV.str "InventoryUI::")]) (do pure (<- JR.call (<- JR.getField this "type") "startsWith_1" #[(JV.str "Objectives::")]))) (do pure (<- JR.call (<- JR.getField this "type") "startsWith_1" #[(JV.str "ObjectiveMarker::")]))) (do pure (<- JR.call (<- JR.getField this "type") "startsWith_1" #[(JV.str "PauseMenu::PauseDialog::")]))) (do pure (<- JR.call (<- JR.getField this "type") "equals_1" #[(JV.str "Inventories::SetItemCount")]))) (do pure (<- JR.call (<- JR.getField this "type") "equals_1" #[(JV.str "Inventories::SetIsItemEquipped")]))) (do pure (<- JR.call (<- JR.getField this "type") "equals_1" #[(JV.str "Inventories::RemoveItem")])))))) then
        return (<- JR.ne (<- JR.getField this "inverted") (<- JR.call (<- JR.getField (<- JR.getInherited this "GDInstruction" "state") "quests") "process_2" #[this, (<- JR.getField this "type")]))
    if JR.truth (<- JR.call (<- JR.getField this "type") "startsWith_1" #[(JV.str "CharacterSelector::CharacterSelector::")]) then
        let _ := (<- JR.callInherited this "GDInstruction" "collect_2" #[(<- JR.call this "p_1" #[(JV.int 0)]), (<- JR.getInherited this "GDInstruction" "selection")])
        let mut l_operation : JV := (<- JR.call (<- JR.getField this "type") "substring_1" #[(<- JR.add (<- JR.call (<- JR.getField this "type") "lastIndexOf_1" #[(JV.str "::")]) (JV.int 2))])
        let mut l_matched : JV := (JV.bool false)
        for jeach21 in (<- JR.elements (<- JR.getInherited this "GDInstruction" "selection")) do
            let mut l_layer : JV := jeach21
            if JR.truth (<- JR.ne (<- JR.getField l_layer "characterSelector") (<- JR.getStatic "GDCharacterSelector" "EMPTY")) then
                l_matched := (JR.castLike l_matched (<- JR.bor l_matched (<- JR.call (<- JR.getField l_layer "characterSelector") "process_3" #[this, l_layer, l_operation])))
                pure ()
            pure ()
        return (<- JR.ne (<- JR.getField this "inverted") l_matched)
    if JR.truth (<- JR.call (<- JR.getField this "type") "startsWith_1" #[(JV.str "WeaponHUD::WeaponHUD::")]) then
        return (<- JR.call this "weaponHud_0" #[])
    if JR.truth (<- JR.call (<- JR.getField this "type") "startsWith_1" #[(JV.str "UpgradePicker::UpgradePicker::")]) then
        return (<- JR.call this "upgradePicker_0" #[])
    if JR.truth (<- JR.call (<- JR.getField this "type") "startsWith_1" #[(JV.str "DialogueBox::DialogueBox::")]) then
        return (<- JR.call this "dialogueBox_0" #[])
    if JR.truth (<- JR.call (<- JR.getField this "type") "equals_1" #[(JV.str "FlashTransitionPainter::FlashTransitionPainter::PaintEffect")]) then
        return (<- JR.call this "transition_1" #[(JV.bool true)])
    if JR.truth (<- JR.call (<- JR.getField this "type") "equals_1" #[(JV.str "FlashTransitionPainter::FlashTransitionPainter::PaintEffectIsEnd")]) then
        return (<- JR.call this "transition_1" #[(JV.bool false)])
    if JR.truth (<- JR.cor (<- JR.call (<- JR.getField this "type") "startsWith_1" #[(JV.str "Shop::ShopDialog::")]) (do pure (<- JR.call (<- JR.getField this "type") "startsWith_1" #[(JV.str "Shop::CurrencyCounter::")]))) then
        return (<- JR.call this "inventory_0" #[])
    if JR.truth (<- JR.call (<- JR.getField this "type") "equals_1" #[(JV.str "FloatingText::FloatingText::SetText")]) then
        let _ := (<- JR.callInherited this "GDInstruction" "collect_2" #[(<- JR.call this "p_1" #[(JV.int 0)]), (<- JR.getInherited this "GDInstruction" "selection")])
        if JR.truth (<- JR.call (<- JR.getInherited this "GDInstruction" "selection") "isEmpty_0" #[]) then
            return (JV.bool false)
        let mut l_label : JV := (<- JR.call (<- JR.getInherited this "GDInstruction" "selection") "get_1" #[(<- JR.sub (<- JR.call (<- JR.getInherited this "GDInstruction" "selection") "size_0" #[]) (JV.int 1))])
        JR.setField l_label "floatingLabel" (<- JR.call this "s_1" #[(JV.int 2)])
        let _ := (<- JR.call (<- JR.getField (<- JR.getInherited this "GDInstruction" "state") "tweens") "start_8" #[l_label, (JV.str "Notice"), (JV.bool false), (<- JR.sub (<- JR.call l_label "getYP_0" #[]) (<- JR.getField this "noticeDistance")), (JV.str "easeOutQuad"), (<- JR.call (<- JR.getInherited this "GDInstruction" "state") "sceneTime_0" #[]), (JR.toJ ((<- JR.mul (JV.double 1000.0) (<- JR.getField this "noticeSeconds")))), (JV.bool true)])
        return (JV.bool true)
    if JR.truth (<- JR.cor (<- JR.call (<- JR.getField this "type") "startsWith_1" #[(JV.str "SettingsDialog::")]) (do pure (<- JR.call (<- JR.getField this "type") "startsWith_1" #[(JV.str "PauseMenu::PauseDialog::")]))) then
        return (<- JR.call this "dialog_0" #[])
    if JR.truth (<- JR.call (<- JR.getField this "type") "startsWith_1" #[(JV.str "TitleMenu::TitleMenu::")]) then
        let mut l_name : JV := (<- JR.call this "p_1" #[(JV.int 0)])
        let _ := (<- JR.callInherited this "GDInstruction" "collect_2" #[l_name, (<- JR.getInherited this "GDInstruction" "selection")])
        let mut l_check : JV := (<- JR.call (<- JR.getField this "type") "endsWith_1" #[(JV.str "::WasAnyButtonClicked")])
        let mut l_clicked : JV := (JV.bool false)
        for jeach22 in (<- JR.elements (<- JR.getInherited this "GDInstruction" "selection")) do
            let mut l_layer : JV := jeach22
            let mut l_menu : JV := (<- JR.getField l_layer "titleMenu")
            if JR.truth (<- JR.eq l_menu (<- JR.getStatic "GDTitleMenu" "EMPTY")) then
                continue
            if JR.truth (<- JR.cand l_check (do pure (<- JR.call l_menu "input_2" #[(<- JR.getInherited this "GDInstruction" "state"), l_layer]))) then
                let _ := (<- JR.call (<- JR.getField (<- JR.getInherited this "GDInstruction" "state") "titleClicks") "put_2" #[l_name, (<- JR.call l_menu "clicked_0" #[])])
                l_clicked := (JV.bool true)
                pure ()
            else
                if JR.truth (<- JR.call (<- JR.getField this "type") "endsWith_1" #[(JV.str "::SetButtonEnabled")]) then
                    let _ := (<- JR.call l_menu "enable_2" #[(<- JR.call this "s_1" #[(JV.int 1)]), (<- JR.cor (<- JR.call (JV.str "yes") "equalsIgnoreCase_1" #[(<- JR.call this "p_1" #[(JV.int 2)])]) (do pure (<- JR.call (JV.str "true") "equalsIgnoreCase_1" #[(<- JR.call this "p_1" #[(JV.int 2)])])))])
                    pure ()
                else
                    if JR.truth (<- JR.cor (<- JR.call (<- JR.getField this "type") "endsWith_1" #[(JV.str "::ShowMenu")]) (do pure (<- JR.call (<- JR.getField this "type") "endsWith_1" #[(JV.str "::HideMenu")]))) then
                        let _ := (<- JR.call l_menu "show_2" #[l_layer, (<- JR.call (<- JR.getField this "type") "endsWith_1" #[(JV.str "::ShowMenu")])])
                        pure ()
            pure ()
        if JR.truth (<- JR.cand l_check (do pure (JR.not l_clicked))) then
            let _ := (<- JR.call (<- JR.getField (<- JR.getInherited this "GDInstruction" "state") "titleClicks") "remove_1" #[l_name])
            pure ()
        return (<- JR.cor (JR.not l_check) (do pure (<- JR.ne (<- JR.getField this "inverted") l_clicked)))
    if JR.truth (<- JR.gt (<- JR.alen (<- JR.getField this "choiceBounds")) (JV.int 0)) then
        let _ := (<- JR.callInherited this "GDInstruction" "collect_2" #[(<- JR.getField this "choiceName"), (<- JR.getInherited this "GDInstruction" "selection")])
        for jeach23 in (<- JR.elements (<- JR.getInherited this "GDInstruction" "selection")) do
            let mut l_choice : JV := jeach23
            if JR.truth (<- JR.call (<- JR.getInherited this "GDInstruction" "state") "choiceClicked_2" #[l_choice, (<- JR.getField this "choiceBounds")]) then
                return (JR.not (<- JR.getField this "inverted"))
            pure ()
        return (<- JR.getField this "inverted")
    if JR.truth (<- JR.cor (<- JR.call (JV.str "RTSUnitSelection::IsSelected") "equals_1" #[(<- JR.getField this "type")]) (do pure (<- JR.call (JV.str "RTSUnitSelection::IsPreSelected") "equals_1" #[(<- JR.getField this "type")]))) then
        let _ := (<- JR.callInherited this "GDInstruction" "collect_2" #[(<- JR.call this "p_1" #[(JV.int 1)]), (<- JR.getInherited this "GDInstruction" "selection")])
        let mut l_pending : JV := (<- JR.call (<- JR.getField this "type") "endsWith_1" #[(JV.str "::IsPreSelected")])
        for jeach24 in (<- JR.elements l_picked) do
            let mut l_unit : JV := jeach24
            if JR.truth (<- JR.cand (<- JR.ne l_unit JV.null) (do pure (<- JR.call (<- JR.getInherited this "GDInstruction" "selection") "contains_1" #[l_unit]))) then
                return (<- JR.ne (<- JR.getField this "inverted") (<- JR.call (<- JR.getField (<- JR.getInherited this "GDInstruction" "state") "unitSelection") "contains_2" #[l_unit, l_pending]))
            pure ()
        if true then
            let mut l_i : JV := (JR.asI (JV.int 0))
            let mut jfor12 := true
            repeat
                if !jfor12 then
                    l_i := (JR.inc l_i)
                    pure ()
                jfor12 := false
                if !(JR.truth (<- JR.lt l_i (<- JR.call (<- JR.getInherited this "GDInstruction" "selection") "size_0" #[]))) then break
                let mut l_candidate : JV := (<- JR.call (<- JR.getInherited this "GDInstruction" "selection") "get_1" #[l_i])
                if JR.truth (<- JR.cand (<- JR.ge l_index (JV.int 0)) (do pure (<- JR.ne l_i l_index))) then
                    continue
                if JR.truth (<- JR.ne (<- JR.getField this "inverted") (<- JR.call (<- JR.getField (<- JR.getInherited this "GDInstruction" "state") "unitSelection") "contains_2" #[l_candidate, l_pending])) then
                    return (JV.bool true)
                pure ()
            pure ()
        return (JV.bool false)
    if JR.truth (<- JR.call (<- JR.getField this "type") "equals_1" #[(JV.str "TileMapTools::TileIdAtObject")]) then
        return (<- JR.call this "gridCell_0" #[])
    if JR.truth (<- JR.ge (<- JR.getField this "sceneConditionArguments") (JV.int 0)) then
        return (<- JR.call this "evaluateSceneCondition_2" #[l_index, l_picked])
    let mut l_name : JV := (<- JR.call this "p_1" #[(JV.int 0)])
    if true then
        let jsw8 : JV := (<- JR.getField this "type")
        let mut jfall8 := false
        let mut l_masks : JV := JV.null
        let mut l_painters : JV := JV.null
        let mut l_sceneFlag : JV := JV.null
        let mut l_flagValue : JV := JV.null
        let mut l_actualFlag : JV := JV.null
        let mut l_owner : JV := JV.null
        let mut l_children : JV := JV.null
        let mut l_key : JV := JV.null
        let mut l_destination : JV := JV.null
        let mut l_globalFlag : JV := JV.null
        let mut l_activeFlag : JV := JV.null
        let mut l_playback : JV := JV.null
        let mut l_music : JV := JV.null
        let mut l_angleLayer : JV := JV.null
        let mut l_previousAngle : JV := JV.null
        let mut l_angleValue : JV := JV.null
        let mut l_channel : JV := JV.null
        let mut l_soundIndex : JV := JV.null
        let mut l_stringField : JV := JV.null
        let mut l_stringOwner : JV := JV.null
        let mut l_currentText : JV := JV.null
        let mut l_serialized : JV := JV.null
        let mut l_parsed : JV := JV.null
        let mut l_destinationPath : JV := JV.null
        let mut l_destinationOwner : JV := JV.null
        let mut l_globalTextPath : JV := JV.null
        let mut l_fieldDot : JV := JV.null
        let mut l_rootField : JV := JV.null
        let mut l_textPath : JV := JV.null
        let mut l_textPrefix : JV := JV.null
        let mut l_numericPath : JV := JV.null
        let mut l_next : JV := JV.null
        let mut l_accumulate : JV := JV.null
        let mut l_stored : JV := JV.null
        let mut l_prior : JV := JV.null
        let mut l_result : JV := JV.null
        let mut l_previous : JV := JV.null
        let mut l_operand : JV := JV.null
        let mut l_horizontal : JV := JV.null
        let mut l_touchScreenFactory : JV := JV.null
        let mut l_matchRequired : JV := JV.null
        let mut l_visibleOnly : JV := JV.null
        let mut l_joystickPressed : JV := JV.null
        let mut l_item : JV := JV.null
        let mut l_itemCount : JV := JV.null
        let mut l_destinationsForDistance : JV := JV.null
        let mut l_distanceLimit : JV := JV.null
        let mut l_sources : JV := JV.null
        let mut l_linked : JV := JV.null
        let mut l_foundLink : JV := JV.null
        let mut l_linkedPartners : JV := JV.null
        let mut l_partners : JV := JV.null
        let mut l_sign : JV := JV.null
        let mut l_scale : JV := JV.null
        let mut l_layerScale : JV := JV.null
        repeat
            if jfall8 || JR.caseOf jsw8 #[(JV.str "ObjectSlicer::SliceObjectIntoPieces")] then
                jfall8 := true
                return (<- JR.call this "sliceObjects_1" #[l_picked])
            if jfall8 || JR.caseOf jsw8 #[(JV.str "CreateByName")] then
                jfall8 := true
                if true then
                    let mut l_requested : JV := (<- JR.call this "s_1" #[(JV.int 2)])
                    if JR.truth (JR.not (<- JR.call (<- JR.getField this "namedObjects") "containsKey_1" #[l_requested])) then
                        return (JV.bool false)
                    let mut l_created : JV := (<- JR.call (<- JR.call (<- JR.getField this "namedObjects") "get_1" #[l_requested]) "create_4" #[(<- JR.getInherited this "GDInstruction" "state"), (JR.toI (<- JR.call this "n_1" #[(JV.int 3)])), (JR.toI (<- JR.call this "n_1" #[(JV.int 4)])), (<- JR.call this "s_1" #[(JV.int 5)])])
                    let _ := (<- JR.call this "pick_2" #[l_picked, l_created])
                    return (JV.bool true)
                pure ()
            if jfall8 || JR.caseOf jsw8 #[(JV.str "TileMapTools::SnapOnTile")] then
                jfall8 := true
                pure ()
            if jfall8 || JR.caseOf jsw8 #[(JV.str "TileMapTools::SetTileIdAtObject")] then
                jfall8 := true
                pure ()
            if jfall8 || JR.caseOf jsw8 #[(JV.str "TileMapTools::RemoveTileAtObject")] then
                jfall8 := true
                return (<- JR.call this "gridCell_0" #[])
            if jfall8 || JR.caseOf jsw8 #[(JV.str "RTSUnitSelection::RTSUnitSelection")] then
                jfall8 := true
                if true then
                    if JR.truth (<- JR.eq (<- JR.alen (<- JR.getField this "selectionBoxes")) (JV.int 0)) then
                        return (JV.bool false)
                    let mut l_boxes : JV := (<- JR.aget (<- JR.getField this "selectionBoxes") (JV.int 0))
                    if JR.truth (<- JR.eq (<- JR.call (<- JR.getField l_boxes "instances") "size_0" #[]) (JV.int 0)) then
                        let _ := (<- JR.call l_boxes "create_4" #[(<- JR.getInherited this "GDInstruction" "state"), (JV.int 0), (JV.int 0), (<- JR.call this "s_1" #[(JV.int 3)])])
                        pure ()
                    let mut l_painter : JV := (<- JR.call (<- JR.getField l_boxes "instances") "get_1" #[(JV.int 0)])
                    JR.setField (<- JR.getField l_painter "gdObject") "zOrder" (JR.asI (JR.toI (<- JR.call this "n_1" #[(JV.int 4)])))
                    let _ := (<- JR.call l_painter "setPosition_3" #[(<- JR.call l_painter "getXP_0" #[]), (<- JR.call l_painter "getYP_0" #[]), (<- JR.getField (<- JR.getField l_painter "gdObject") "zOrder")])
                    let _ := (<- JR.call (<- JR.getInherited this "GDInstruction" "state") "updateDepth_1" #[l_painter])
                    let _ := (<- JR.callInherited this "GDInstruction" "collect_2" #[(<- JR.call this "p_1" #[(JV.int 1)]), (<- JR.getInherited this "GDInstruction" "selection")])
                    let _ := (<- JR.call (<- JR.getField (<- JR.getInherited this "GDInstruction" "state") "unitSelection") "update_9" #[(<- JR.getInherited this "GDInstruction" "state"), (<- JR.getInherited this "GDInstruction" "selection"), l_painter, (<- JR.call (<- JR.getInherited this "GDInstruction" "util") "MouseX_0" #[]), (<- JR.call (<- JR.getInherited this "GDInstruction" "util") "MouseY_0" #[]), (<- JR.call this "p_1" #[(JV.int 7)]), (<- JR.call this "p_1" #[(JV.int 5)]), (<- JR.call this "p_1" #[(JV.int 6)]), (<- JR.getField this "boxColor")])
                    return (JV.bool true)
                pure ()
            if jfall8 || JR.caseOf jsw8 #[(JV.str "RoomBasedCameraMovement::ActiveRoomChanged")] then
                jfall8 := true
                return (<- JR.ne (<- JR.getField this "inverted") (<- JR.getField (<- JR.getField (<- JR.getInherited this "GDInstruction" "state") "roomCamera") "changed"))
            if jfall8 || JR.caseOf jsw8 #[(JV.str "RoomBasedCameraMovement::IsCameraMoving")] then
                jfall8 := true
                return (<- JR.ne (<- JR.getField this "inverted") (<- JR.getField (<- JR.getField (<- JR.getInherited this "GDInstruction" "state") "roomCamera") "moving"))
            if jfall8 || JR.caseOf jsw8 #[(JV.str "RoomBasedCameraMovement::IsCameraZooming")] then
                jfall8 := true
                return (<- JR.ne (<- JR.getField this "inverted") (<- JR.getField (<- JR.getField (<- JR.getInherited this "GDInstruction" "state") "roomCamera") "zooming"))
            if jfall8 || JR.caseOf jsw8 #[(JV.str "RoomBasedCameraMovement::MoveCameraToActiveRoom")] then
                jfall8 := true
                if true then
                    let _ := (<- JR.callInherited this "GDInstruction" "collect_2" #[(<- JR.call this "p_1" #[(JV.int 1)]), (<- JR.getInherited this "GDInstruction" "selection")])
                    let mut l_triggers : JV := (<- JR.new "ArrayList" #[])
                    let _ := (<- JR.callInherited this "GDInstruction" "collect_2" #[(<- JR.call this "p_1" #[(JV.int 2)]), l_triggers])
                    if JR.truth (<- JR.call l_triggers "isEmpty_0" #[]) then
                        return (JV.bool false)
                    let _ := (<- JR.call (<- JR.getField (<- JR.getInherited this "GDInstruction" "state") "roomCamera") "follow_10" #[(<- JR.getInherited this "GDInstruction" "state"), (<- JR.getInherited this "GDInstruction" "selection"), (<- JR.getField (<- JR.call l_triggers "get_1" #[(JV.int 0)]) "gdObject"), (<- JR.call this "s_1" #[(JV.int 3)]), (<- JR.call this "n_1" #[(JV.int 4)]), (<- JR.call this "n_1" #[(JV.int 5)]), (<- JR.call this "n_1" #[(JV.int 6)]), (<- JR.call this "n_1" #[(JV.int 7)]), (<- JR.call (<- JR.getInherited this "GDInstruction" "util") "SceneWindowWidth_0" #[]), (<- JR.call (<- JR.getInherited this "GDInstruction" "util") "SceneWindowHeight_0" #[])])
                    return (JV.bool true)
                pure ()
            if jfall8 || JR.caseOf jsw8 #[(JV.str "Noise::Create")] then
                jfall8 := true
                let _ := (<- (do let jmap := (<- JR.getField (<- JR.getInherited this "GDInstruction" "state") "noiseFrequencies"); let ja : Array JV := #[(<- JR.call this "s_1" #[(JV.int 1)]), (JV.double 1.0)]; if !(#["HashMap", "WeakHashMap", "Hashtable", "LinkedHashMap"].contains (<- JR.classNameOf jmap)) then JR.call jmap "putIfAbsent_2" ja else do let jk := #[JR.arg ja 0]; let jv <- JR.call jmap "get_1" jk; if JR.truth (<- JR.eq jv JV.null) then JR.call jmap "put_2" ja else pure jv))
                return (JV.bool true)
            if jfall8 || JR.caseOf jsw8 #[(JV.str "Noise::SetSeed")] then
                jfall8 := true
                let _ := (<- JR.call (<- JR.getField (<- JR.getInherited this "GDInstruction" "state") "noise") "setSeed_1" #[(JR.toI (<- JR.call this "n_1" #[(JV.int 1)]))])
                return (JV.bool true)
            if jfall8 || JR.caseOf jsw8 #[(JV.str "Noise::SetFrequency")] then
                jfall8 := true
                let _ := (<- JR.call (<- JR.getField (<- JR.getInherited this "GDInstruction" "state") "noiseFrequencies") "put_2" #[(<- JR.call this "s_1" #[(JV.int 2)]), (<- JR.call this "n_1" #[(JV.int 1)])])
                return (JV.bool true)
            if jfall8 || JR.caseOf jsw8 #[(JV.str "Noise::SetOctaves")] then
                jfall8 := true
                let _ := (<- JR.call (<- JR.getField (<- JR.getInherited this "GDInstruction" "state") "noiseOctaves") "put_2" #[(<- JR.call this "s_1" #[(JV.int 2)]), (<- JR.callStatic "Math" "max_2" #[(JV.int 1), (JR.toI (<- JR.call this "n_1" #[(JV.int 1)]))])])
                return (JV.bool true)
            if jfall8 || JR.caseOf jsw8 #[(JV.str "Noise::SetPersistence")] then
                jfall8 := true
                let _ := (<- JR.call (<- JR.getField (<- JR.getInherited this "GDInstruction" "state") "noisePersistence") "put_2" #[(<- JR.call this "s_1" #[(JV.int 2)]), (<- JR.call this "n_1" #[(JV.int 1)])])
                return (JV.bool true)
            if jfall8 || JR.caseOf jsw8 #[(JV.str "Noise::SetLacunarity")] then
                jfall8 := true
                let _ := (<- JR.call (<- JR.getField (<- JR.getInherited this "GDInstruction" "state") "noiseLacunarity") "put_2" #[(<- JR.call this "s_1" #[(JV.int 2)]), (<- JR.call this "n_1" #[(JV.int 1)])])
                return (JV.bool true)
            if jfall8 || JR.caseOf jsw8 #[(JV.str "Checkpoints::SaveCheckpoint")] then
                jfall8 := true
                pure ()
            if jfall8 || JR.caseOf jsw8 #[(JV.str "Checkpoints::CheckpointExist")] then
                jfall8 := true
                pure ()
            if jfall8 || JR.caseOf jsw8 #[(JV.str "Checkpoints::LoadCheckpoint")] then
                jfall8 := true
                if true then
                    let _ := (<- JR.callInherited this "GDInstruction" "collect_2" #[(<- JR.call this "p_1" #[(JV.int 1)]), (<- JR.getInherited this "GDInstruction" "selection")])
                    let mut l_save : JV := (<- JR.call (<- JR.getField this "type") "endsWith_1" #[(JV.str "::SaveCheckpoint")])
                    let mut l_exists : JV := (<- JR.call (<- JR.getField this "type") "endsWith_1" #[(JV.str "::CheckpointExist")])
                    if JR.truth (<- JR.call (<- JR.getInherited this "GDInstruction" "selection") "isEmpty_0" #[]) then
                        return (<- JR.cand l_exists (do pure (<- JR.getField this "inverted")))
                    l_key := (<- JR.call this "s_1" #[(<- JR.cond l_save (do pure (JV.int 4)) (do pure (<- JR.cond l_exists (do pure (JV.int 2)) (do pure (JV.int 3)))))])
                    l_horizontal := (<- JR.concat (JV.str "__Checkpoints.Position.X") l_key)
                    let mut l_vertical : JV := (<- JR.concat (JV.str "__Checkpoints.Position.Y") l_key)
                    if JR.truth l_save then
                        let mut l_x : JV := (JR.asD (<- JR.call this "n_1" #[(JV.int 2)]))
                        let mut l_y : JV := (JR.asD (<- JR.call this "n_1" #[(JV.int 3)]))
                        let mut l_selectedOwner : JV := (JV.bool false)
                        for jeach25 in (<- JR.elements (<- JR.getInherited this "GDInstruction" "context")) do
                            let mut l_candidate : JV := jeach25
                            if JR.truth (<- JR.call (<- JR.getInherited this "GDInstruction" "selection") "contains_1" #[l_candidate]) then
                                l_selectedOwner := (JV.bool true)
                                break
                            pure ()
                        for jeach26 in (<- JR.elements (<- JR.getInherited this "GDInstruction" "selection")) do
                            l_owner := jeach26
                            if JR.truth (<- JR.cand l_selectedOwner (do pure (<- JR.ne l_owner (<- JR.callInherited this "GDInstruction" "sourceLayer_1" #[(<- JR.getInherited this "GDInstruction" "selection")])))) then
                                continue
                            let _ := (<- JR.call (<- JR.getInherited this "GDInstruction" "variables") "set_3" #[(<- JR.getField l_owner "gdObject"), l_horizontal, l_x])
                            let _ := (<- JR.call (<- JR.getInherited this "GDInstruction" "variables") "set_3" #[(<- JR.getField l_owner "gdObject"), l_vertical, l_y])
                            pure ()
                        return (JV.bool true)
                    l_owner := (<- JR.getField (<- JR.callInherited this "GDInstruction" "sourceLayer_1" #[(<- JR.getInherited this "GDInstruction" "selection")]) "gdObject")
                    let mut l_present : JV := (<- JR.cand (<- JR.call (<- JR.getInherited this "GDInstruction" "variables") "has_2" #[l_owner, l_horizontal]) (do pure (<- JR.call (<- JR.getInherited this "GDInstruction" "variables") "has_2" #[l_owner, l_vertical])))
                    if JR.truth l_exists then
                        return (<- JR.ne (<- JR.getField this "inverted") l_present)
                    if JR.truth (<- JR.cand (JR.not l_present) (do pure ((<- JR.cor (<- JR.call (JV.str "yes") "equalsIgnoreCase_1" #[(<- JR.call this "p_1" #[(JV.int 4)])]) (do pure (<- JR.call (JV.str "true") "equalsIgnoreCase_1" #[(<- JR.call this "p_1" #[(JV.int 4)])])))))) then
                        return (JV.bool true)
                    let mut l_x : JV := (JR.asI (<- JR.cond l_present (do pure (JR.toI (<- JR.callInherited this "GDInstruction" "numericVariable_2" #[l_owner, l_horizontal]))) (do pure (JV.int 0))))
                    let mut l_y : JV := (JR.asI (<- JR.cond l_present (do pure (JR.toI (<- JR.callInherited this "GDInstruction" "numericVariable_2" #[l_owner, l_vertical]))) (do pure (JV.int 0))))
                    let mut l_targets : JV := (<- JR.new "ArrayList" #[])
                    let _ := (<- JR.callInherited this "GDInstruction" "collect_2" #[(<- JR.call this "p_1" #[(JV.int 2)]), l_targets])
                    for jeach27 in (<- JR.elements l_targets) do
                        let mut l_target : JV := jeach27
                        let _ := (<- JR.call l_target "setPosition_3" #[l_x, l_y, (<- JR.call l_target "getZP_0" #[])])
                        let _ := (<- JR.call l_target "updateGDObject_1" #[(JV.int 0)])
                        pure ()
                    return (JV.bool true)
                pure ()
            if jfall8 || JR.caseOf jsw8 #[(JV.str "CreateMultipleCopiesOfObject::CreateMultipleCopiesOfObject")] then
                jfall8 := true
                if true then
                    let mut l_copies : JV := (<- JR.call (<- JR.getField this "namedObjects") "get_1" #[(<- JR.call this "p_1" #[(JV.int 1)])])
                    if JR.truth (<- JR.eq l_copies JV.null) then
                        return (JV.bool false)
                    let _ := (<- JR.call l_copies "createGrid_10" #[(<- JR.getInherited this "GDInstruction" "state"), (JR.toI (<- JR.call this "n_1" #[(JV.int 2)])), (JR.toI (<- JR.call this "n_1" #[(JV.int 3)])), (<- JR.call this "n_1" #[(JV.int 4)]), (<- JR.call this "n_1" #[(JV.int 5)]), (<- JR.call this "n_1" #[(JV.int 6)]), (<- JR.call this "n_1" #[(JV.int 7)]), (<- JR.call this "s_1" #[(JV.int 8)]), (<- JR.call this "s_1" #[(JV.int 9)]), (JR.toI (<- JR.call this "n_1" #[(JV.int 10)]))])
                    return (JV.bool true)
                pure ()
            if jfall8 || JR.caseOf jsw8 #[(JV.str "RectangularFloodFill::RectangularFloodFill")] then
                jfall8 := true
                if true then
                    if JR.truth (<- JR.eq (<- JR.alen (<- JR.getField this "floodTiles")) (JV.int 0)) then
                        return (JV.bool false)
                    let _ := (<- JR.callInherited this "GDInstruction" "collect_2" #[(<- JR.call this "p_1" #[(JV.int 1)]), (<- JR.getInherited this "GDInstruction" "selection")])
                    for jeach28 in (<- JR.elements (<- JR.getInherited this "GDInstruction" "selection")) do
                        let mut l_rectangle : JV := jeach28
                        let _ := (<- JR.call (<- JR.aget (<- JR.getField this "floodTiles") (JV.int 0)) "fill_6" #[(<- JR.getInherited this "GDInstruction" "state"), (<- JR.getField l_rectangle "gdObject"), (<- JR.call this "n_1" #[(JV.int 3)]), (<- JR.call this "n_1" #[(JV.int 4)]), (<- JR.call this "s_1" #[(JV.int 5)]), (JR.toI (<- JR.call this "n_1" #[(JV.int 6)]))])
                        pure ()
                    return (JV.bool true)
                pure ()
            if jfall8 || JR.caseOf jsw8 #[(JV.str "ChatBubble::ChatBubble::DrawChatBubble")] then
                jfall8 := true
                pure ()
            if jfall8 || JR.caseOf jsw8 #[(JV.str "ChatBubble::ChatBubble::DrawChatBubbleWithNameTag")] then
                jfall8 := true
                let _ := (<- JR.callInherited this "GDInstruction" "collect_2" #[l_name, (<- JR.getInherited this "GDInstruction" "selection")])
                if JR.truth (<- JR.cor (<- JR.call (<- JR.getInherited this "GDInstruction" "selection") "isEmpty_0" #[]) (do pure (<- JR.eq (<- JR.getField this "bubble") (<- JR.getStatic "GDChatBubble" "NONE")))) then
                    return (JV.bool false)
                let _ := (<- JR.call (<- JR.getField this "bubble") "update_4" #[(JR.toI (<- JR.call this "n_1" #[(JV.int 2)])), (JR.toI (<- JR.call this "n_1" #[(JV.int 3)])), (<- JR.call this "bubbleString_1" #[(JV.int 0)]), (<- JR.call this "bubbleString_1" #[(JV.int 1)])])
                return (JV.bool true)
            if jfall8 || JR.caseOf jsw8 #[(JV.str "SpriteMasking::Mask")] then
                jfall8 := true
                l_masks := (<- JR.new "ArrayList" #[])
                let _ := (<- JR.callInherited this "GDInstruction" "collect_2" #[(<- JR.call this "p_1" #[(JV.int 2)]), l_masks])
                if JR.truth (<- JR.call l_masks "isEmpty_0" #[]) then
                    return (JV.bool false)
                let _ := (<- JR.callInherited this "GDInstruction" "collect_2" #[(<- JR.call this "p_1" #[(JV.int 1)]), (<- JR.getInherited this "GDInstruction" "selection")])
                for jeach29 in (<- JR.elements (<- JR.getInherited this "GDInstruction" "selection")) do
                    let mut l_masked : JV := jeach29
                    let _ := (<- JR.call l_masked "clipToSprite_3" #[(<- JR.call l_masks "get_1" #[(JV.int 0)]), (<- JR.getField this "maskAnchorX"), (<- JR.getField this "maskAnchorY")])
                    pure ()
                return (JR.not (<- JR.call (<- JR.getInherited this "GDInstruction" "selection") "isEmpty_0" #[]))
            if jfall8 || JR.caseOf jsw8 #[(JV.str "SpriteMasking::MaskWithShapePainter")] then
                jfall8 := true
                l_painters := (<- JR.new "ArrayList" #[])
                let _ := (<- JR.callInherited this "GDInstruction" "collect_2" #[(<- JR.call this "p_1" #[(JV.int 2)]), l_painters])
                if JR.truth (<- JR.call l_painters "isEmpty_0" #[]) then
                    return (JV.bool false)
                let _ := (<- JR.callInherited this "GDInstruction" "collect_2" #[(<- JR.call this "p_1" #[(JV.int 1)]), (<- JR.getInherited this "GDInstruction" "selection")])
                for jeach30 in (<- JR.elements (<- JR.getInherited this "GDInstruction" "selection")) do
                    let mut l_masked : JV := jeach30
                    JR.setField l_masked "fieldMask" (<- JR.getField (<- JR.call l_painters "get_1" #[(JV.int 0)]) "field")
                    pure ()
                return (JR.not (<- JR.call (<- JR.getInherited this "GDInstruction" "selection") "isEmpty_0" #[]))
            if jfall8 || JR.caseOf jsw8 #[(JV.str "CurvedMovement::CreatePathFromSvg")] then
                jfall8 := true
                let _ := (<- JR.call (<- JR.getField (<- JR.getInherited this "GDInstruction" "state") "curves") "create_2" #[(<- JR.call this "s_1" #[(JV.int 1)]), (<- JR.call this "s_1" #[(JV.int 2)])])
                return (JV.bool true)
            if jfall8 || JR.caseOf jsw8 #[(JV.str "CurvedMovement::ScalePath")] then
                jfall8 := true
                let _ := (<- JR.call (<- JR.getField (<- JR.getInherited this "GDInstruction" "state") "curves") "scale_3" #[(<- JR.call this "s_1" #[(JV.int 1)]), (<- JR.call this "n_1" #[(JV.int 2)]), (<- JR.call this "n_1" #[(JV.int 3)])])
                return (JV.bool true)
            if jfall8 || JR.caseOf jsw8 #[(JV.str "SetSceneVariableAsBoolean")] then
                jfall8 := true
                l_sceneFlag := (<- JR.callStatic "Boolean" "parseBoolean_1" #[(<- JR.call this "p_1" #[(JV.int 1)])])
                if JR.truth (<- JR.cand (<- JR.call (<- JR.getInherited this "GDInstruction" "variables") "has_2" #[(<- JR.getInherited this "GDInstruction" "scene"), l_name]) (do pure (<- JR.instanceOf (<- JR.call (<- JR.getInherited this "GDInstruction" "variables") "get_2" #[(<- JR.getInherited this "GDInstruction" "scene"), l_name]) "Number"))) then
                    let _ := (<- JR.call (<- JR.getInherited this "GDInstruction" "variables") "set_3" #[(<- JR.getInherited this "GDInstruction" "scene"), l_name, (<- JR.cond l_sceneFlag (do pure (JV.int 1)) (do pure (JV.int 0)))])
                    pure ()
                else
                    let _ := (<- JR.call (<- JR.getInherited this "GDInstruction" "variables") "set_3" #[(<- JR.getInherited this "GDInstruction" "scene"), l_name, l_sceneFlag])
                    pure ()
                return (JV.bool true)
            if jfall8 || JR.caseOf jsw8 #[(JV.str "SceneVariableAsBoolean")] then
                jfall8 := true
                l_flagValue := (<- JR.call (<- JR.getInherited this "GDInstruction" "variables") "get_2" #[(<- JR.getInherited this "GDInstruction" "scene"), l_name])
                l_actualFlag := (<- JR.cond (<- JR.instanceOf l_flagValue "Number") (do pure (<- JR.ne (<- JR.call (l_flagValue) "doubleValue_0" #[]) (JV.int 0))) (do pure (<- JR.call (JV.bool true) "equals_1" #[l_flagValue])))
                return (<- JR.ne (<- JR.getField this "inverted") ((<- JR.eq l_actualFlag (<- JR.callStatic "Boolean" "parseBoolean_1" #[(<- JR.call this "p_1" #[(JV.int 1)])]))))
            if jfall8 || JR.caseOf jsw8 #[(JV.str "ToggleSceneVariableAsBoolean")] then
                jfall8 := true
                let _ := (<- JR.call this "toggle_2" #[(<- JR.getInherited this "GDInstruction" "scene"), l_name])
                return (JV.bool true)
            if jfall8 || JR.caseOf jsw8 #[(JV.str "ToggleGlobalVariableAsBoolean")] then
                jfall8 := true
                let _ := (<- JR.call this "toggle_2" #[(<- JR.getInherited this "GDInstruction" "game"), l_name])
                return (JV.bool true)
            if jfall8 || JR.caseOf jsw8 #[(JV.str "PushNumber")] then
                jfall8 := true
                pure ()
            if jfall8 || JR.caseOf jsw8 #[(JV.str "SceneVariablePushNumber")] then
                jfall8 := true
                let _ := (<- JR.call (<- JR.getInherited this "GDInstruction" "variables") "resize_5" #[(<- JR.cond (<- JR.call (<- JR.getField this "type") "equals_1" #[(JV.str "PushNumber")]) (do pure (<- JR.callInherited this "GDInstruction" "owner_1" #[l_name])) (do pure (<- JR.getInherited this "GDInstruction" "scene"))), l_name, (JV.int 0), (<- JR.call this "n_1" #[(JV.int 1)]), (JV.bool true)])
                return (JV.bool true)
            if jfall8 || JR.caseOf jsw8 #[(JV.str "GlobalVariablePushString")] then
                jfall8 := true
                pure ()
            if jfall8 || JR.caseOf jsw8 #[(JV.str "PushString")] then
                jfall8 := true
                let _ := (<- JR.call (<- JR.getInherited this "GDInstruction" "variables") "pushString_3" #[(<- JR.cond (<- JR.call (<- JR.getField this "type") "equals_1" #[(JV.str "GlobalVariablePushString")]) (do pure (<- JR.getInherited this "GDInstruction" "game")) (do pure (<- JR.callInherited this "GDInstruction" "owner_1" #[l_name]))), l_name, (<- JR.call this "s_1" #[(JV.int 1)])])
                return (JV.bool true)
            if jfall8 || JR.caseOf jsw8 #[(JV.str "ArrayTools::AppendAll")] then
                jfall8 := true
                let _ := (<- JR.call (<- JR.getInherited this "GDInstruction" "variables") "appendAll_3" #[(<- JR.getInherited this "GDInstruction" "scene"), (<- JR.call this "p_1" #[(JV.int 1)]), (<- JR.call this "p_1" #[(JV.int 2)])])
                return (JV.bool true)
            if jfall8 || JR.caseOf jsw8 #[(JV.str "ArrayTools::ObjectShuffle")] then
                jfall8 := true
                let _ := (<- JR.callInherited this "GDInstruction" "collect_2" #[(<- JR.call this "p_1" #[(JV.int 1)]), (<- JR.getInherited this "GDInstruction" "selection")])
                for jeach31 in (<- JR.elements (<- JR.getInherited this "GDInstruction" "selection")) do
                    let mut l_targetLayer : JV := jeach31
                    let _ := (<- JR.call (<- JR.getInherited this "GDInstruction" "variables") "reorder_3" #[(<- JR.getField l_targetLayer "gdObject"), (<- JR.call this "p_1" #[(JV.int 2)]), (JV.bool true)])
                    pure ()
                return (JV.bool true)
            if jfall8 || JR.caseOf jsw8 #[(JV.str "ArrayTools::Shuffle")] then
                jfall8 := true
                pure ()
            if jfall8 || JR.caseOf jsw8 #[(JV.str "ArrayTools::Sort")] then
                jfall8 := true
                let _ := (<- JR.call (<- JR.getInherited this "GDInstruction" "variables") "reorder_3" #[(<- JR.getInherited this "GDInstruction" "scene"), (<- JR.call this "p_1" #[(JV.int 1)]), (<- JR.call (<- JR.getField this "type") "equals_1" #[(JV.str "ArrayTools::Shuffle")])])
                return (JV.bool true)
            if jfall8 || JR.caseOf jsw8 #[(JV.str "VariableClearChildren")] then
                jfall8 := true
                pure ()
            if jfall8 || JR.caseOf jsw8 #[(JV.str "ClearVariableChildren")] then
                jfall8 := true
                l_owner := (<- JR.callInherited this "GDInstruction" "owner_1" #[l_name])
                l_children := (<- JR.call (<- JR.getInherited this "GDInstruction" "variables") "get_2" #[l_owner, l_name])
                if JR.truth (<- JR.instanceOf l_children "Object") then
                    let _ := (<- JR.call (<- JR.getInherited this "GDInstruction" "variables") "set_3" #[l_owner, l_name, (<- JR.newArray "L" 2 #[(JV.int 0), (JV.int 0)])])
                    pure ()
                else
                    if JR.truth (<- JR.cand (<- JR.ne l_children JV.null) (do pure (<- JR.call (<- JR.call l_children "getClass_0" #[]) "isArray_0" #[]))) then
                        let _ := (<- JR.call (<- JR.getInherited this "GDInstruction" "variables") "set_3" #[l_owner, l_name, (<- JR.callStatic "Array" "newInstance_2" #[(<- JR.call (<- JR.call l_children "getClass_0" #[]) "getComponentType_0" #[]), (JV.int 0)])])
                        pure ()
                    else
                        if JR.truth (<- JR.instanceOf l_children "HashMap") then
                            let _ := (<- JR.call (l_children) "clear_0" #[])
                            pure ()
                return (JV.bool true)
            if jfall8 || JR.caseOf jsw8 #[(JV.str "SceneVariableRemoveAt")] then
                jfall8 := true
                pure ()
            if jfall8 || JR.caseOf jsw8 #[(JV.str "GlobalVariableRemoveAt")] then
                jfall8 := true
                let _ := (<- JR.call (<- JR.getInherited this "GDInstruction" "variables") "removeAt_3" #[(<- JR.cond (<- JR.call (<- JR.getField this "type") "equals_1" #[(JV.str "GlobalVariableRemoveAt")]) (do pure (<- JR.getInherited this "GDInstruction" "game")) (do pure (<- JR.getInherited this "GDInstruction" "scene"))), l_name, (JR.toI (<- JR.call this "n_1" #[(JV.int 1)]))])
                return (JV.bool true)
            if jfall8 || JR.caseOf jsw8 #[(JV.str "SceneVariableChildCount")] then
                jfall8 := true
                return (<- JR.ne (<- JR.getField this "inverted") (<- JR.call this "matches_2" #[(<- JR.call (<- JR.getInherited this "GDInstruction" "variables") "count_2" #[(<- JR.getInherited this "GDInstruction" "scene"), l_name]), (JV.int 1)]))
            if jfall8 || JR.caseOf jsw8 #[(JV.str "RemoveVariableAt")] then
                jfall8 := true
                let _ := (<- JR.call (<- JR.getInherited this "GDInstruction" "variables") "resize_5" #[(<- JR.callInherited this "GDInstruction" "owner_1" #[l_name]), l_name, (JR.toI (<- JR.call this "n_1" #[(JV.int 1)])), (JV.int 0), (JV.bool false)])
                return (JV.bool true)
            if jfall8 || JR.caseOf jsw8 #[(JV.str "VariableRemoveChild")] then
                jfall8 := true
                let _ := (<- JR.call (<- JR.getInherited this "GDInstruction" "variables") "removeChild_3" #[(<- JR.callInherited this "GDInstruction" "owner_1" #[l_name]), l_name, (<- JR.call this "s_1" #[(JV.int 1)])])
                return (JV.bool true)
            if jfall8 || JR.caseOf jsw8 #[(JV.str "VariableChildExists2")] then
                jfall8 := true
                return (<- JR.ne (<- JR.getField this "inverted") (<- JR.call (<- JR.getInherited this "GDInstruction" "variables") "has_2" #[(<- JR.callInherited this "GDInstruction" "owner_1" #[l_name]), (<- JR.concat (<- JR.concat l_name (JV.str ".")) (<- JR.call this "s_1" #[(JV.int 1)]))]))
            if jfall8 || JR.caseOf jsw8 #[(JV.str "VariableChildCount")] then
                jfall8 := true
                return (<- JR.ne (<- JR.getField this "inverted") (<- JR.call this "matches_2" #[(<- JR.call (<- JR.getInherited this "GDInstruction" "variables") "count_2" #[(<- JR.callInherited this "GDInstruction" "owner_1" #[l_name]), l_name]), (JV.int 1)]))
            if jfall8 || JR.caseOf jsw8 #[(JV.str "CompareArgumentAsNumber")] then
                jfall8 := true
                return (<- JR.ne (<- JR.getField this "inverted") (<- JR.call this "matches_2" #[(<- JR.callInherited this "GDInstruction" "number_1" #[(<- JR.callStatic "GDInstructionOperands" "unquote_1" #[l_name])]), (JV.int 1)]))
            if jfall8 || JR.caseOf jsw8 #[(JV.str "CopyVariableToArgument")] then
                jfall8 := true
                pure ()
            if jfall8 || JR.caseOf jsw8 #[(JV.str "CopyVariableToArgument2")] then
                jfall8 := true
                return (<- JR.call this "copyToArgument_2" #[l_name, (<- JR.callInherited this "GDInstruction" "structurePath_1" #[(<- JR.call this "p_1" #[(JV.int 1)])])])
            if jfall8 || JR.caseOf jsw8 #[(JV.str "CopyArgumentToVariable2")] then
                jfall8 := true
                l_key := (<- JR.callStatic "GDInstructionOperands" "unquote_1" #[l_name])
                if JR.truth (JR.not (<- JR.call (<- JR.getInherited this "GDInstruction" "arguments") "containsKey_1" #[l_key])) then
                    return (JV.bool false)
                l_destination := (<- JR.callInherited this "GDInstruction" "structurePath_1" #[(<- JR.call this "p_1" #[(JV.int 1)])])
                let _ := (<- JR.call (<- JR.getInherited this "GDInstruction" "variables") "set_3" #[(<- JR.callInherited this "GDInstruction" "owner_1" #[l_destination]), l_destination, (<- JR.callStatic "GDInstruction" "copyValue_1" #[(<- JR.call (<- JR.getInherited this "GDInstruction" "arguments") "get_1" #[l_key])])])
                return (JV.bool true)
            if jfall8 || JR.caseOf jsw8 #[(JV.str "SendAsyncRequest")] then
                jfall8 := true
                let _ := (<- JR.call (<- JR.getInherited this "GDInstruction" "state") "request_7" #[(<- JR.call this "s_1" #[(JV.int 0)]), (<- JR.call this "s_1" #[(JV.int 1)]), (<- JR.call this "s_1" #[(JV.int 2)]), (<- JR.call this "s_1" #[(JV.int 3)]), (<- JR.call this "p_1" #[(JV.int 4)]), (<- JR.call this "p_1" #[(JV.int 5)]), (<- JR.newArray "L" 1 #[(JV.int 0)])])
                return (JV.bool true)
            if jfall8 || JR.caseOf jsw8 #[(JV.str "UnloadFile")] then
                jfall8 := true
                let _ := (<- JR.call (<- JR.getInherited this "GDInstruction" "state") "unloadStorage_1" #[(<- JR.call this "s_1" #[(JV.int 0)])])
                return (JV.bool true)
            if jfall8 || JR.caseOf jsw8 #[(JV.str "SpatialSound::SetSoundPosition")] then
                jfall8 := true
                let _ := (<- JR.call (<- JR.getInherited this "GDInstruction" "game") "positionSound_4" #[(JR.toI (<- JR.call this "n_1" #[(JV.int 1)])), (<- JR.call this "n_1" #[(JV.int 2)]), (<- JR.call this "n_1" #[(JV.int 3)]), (<- JR.call this "n_1" #[(JV.int 4)])])
                return (JV.bool true)
            if jfall8 || JR.caseOf jsw8 #[(JV.str "SpatialSound::SetListenerPosition")] then
                jfall8 := true
                let _ := (<- JR.call (<- JR.getInherited this "GDInstruction" "game") "moveListener_3" #[(<- JR.call this "n_1" #[(JV.int 0)]), (<- JR.call this "n_1" #[(JV.int 1)]), (<- JR.call this "n_1" #[(JV.int 2)])])
                return (JV.bool true)
            if jfall8 || JR.caseOf jsw8 #[(JV.str "GlobalVariableAsBoolean")] then
                jfall8 := true
                l_globalFlag := (<- JR.call (<- JR.getInherited this "GDInstruction" "variables") "get_2" #[(<- JR.getInherited this "GDInstruction" "game"), l_name])
                l_activeFlag := (<- JR.cond (<- JR.instanceOf l_globalFlag "Number") (do pure (<- JR.ne (<- JR.call (l_globalFlag) "doubleValue_0" #[]) (JV.int 0))) (do pure (<- JR.call (JV.bool true) "equals_1" #[l_globalFlag])))
                return (<- JR.ne (<- JR.getField this "inverted") ((<- JR.eq l_activeFlag (<- JR.callStatic "Boolean" "parseBoolean_1" #[(<- JR.call this "p_1" #[(JV.int 1)])]))))
            if jfall8 || JR.caseOf jsw8 #[(JV.str "SetGlobalVariableAsBoolean")] then
                jfall8 := true
                let _ := (<- JR.call (<- JR.getInherited this "GDInstruction" "variables") "set_3" #[(<- JR.getInherited this "GDInstruction" "game"), l_name, (<- JR.callStatic "Boolean" "parseBoolean_1" #[(<- JR.call this "p_1" #[(JV.int 1)])])])
                return (JV.bool true)
            if jfall8 || JR.caseOf jsw8 #[(JV.str "GlobalVolume")] then
                jfall8 := true
                return (<- JR.ne (<- JR.getField this "inverted") (<- JR.call this "matches_2" #[(<- JR.call (<- JR.getInherited this "GDInstruction" "game") "masterVolume_0" #[]), (JV.int 1)]))
            if jfall8 || JR.caseOf jsw8 #[(JV.str "Toolbar::SelectedTool")] then
                jfall8 := true
                return (<- JR.ne (<- JR.getField this "inverted") (<- JR.callStatic "GDInstructionOperands" "compare_3" #[(<- JR.call (<- JR.getField (<- JR.getInherited this "GDInstruction" "state") "selectedTool") "compareTo_1" #[(<- JR.call this "s_1" #[(JV.int 2)])]), (<- JR.call this "p_1" #[(JV.int 1)]), (JV.int 0)]))
            if jfall8 || JR.caseOf jsw8 #[(JV.str "Toolbar::SetTool")] then
                jfall8 := true
                JR.setField (<- JR.getInherited this "GDInstruction" "state") "selectedTool" (<- JR.call this "s_1" #[(JV.int 2)])
                let _ := (<- JR.callInherited this "GDInstruction" "collect_2" #[(<- JR.call this "p_1" #[(JV.int 1)]), (<- JR.getInherited this "GDInstruction" "selection")])
                for jeach32 in (<- JR.elements (<- JR.getInherited this "GDInstruction" "selection")) do
                    let mut l_button : JV := jeach32
                    let _ := (<- JR.call (<- JR.getInherited this "GDInstruction" "state") "setSwitch_2" #[l_button, (<- JR.call (<- JR.getField (<- JR.getInherited this "GDInstruction" "state") "selectedTool") "equals_1" #[(<- JR.call (<- JR.getInherited this "GDInstruction" "variables") "get_2" #[(<- JR.getField l_button "gdObject"), (JV.str "BuildingName")])])])
                    pure ()
                return (JV.bool true)
            if jfall8 || JR.caseOf jsw8 #[(JV.str "Toolbar::UpdateToolSelection")] then
                jfall8 := true
                let _ := (<- JR.callInherited this "GDInstruction" "collect_2" #[(<- JR.call this "p_1" #[(JV.int 1)]), (<- JR.getInherited this "GDInstruction" "selection")])
                for jeach33 in (<- JR.elements (<- JR.getInherited this "GDInstruction" "selection")) do
                    let mut l_button : JV := jeach33
                    if JR.truth (<- JR.call (<- JR.getInherited this "GDInstruction" "state") "justSwitched_2" #[l_button, (JV.bool true)]) then
                        for jeach34 in (<- JR.elements (<- JR.getInherited this "GDInstruction" "selection")) do
                            let mut l_otherButton : JV := jeach34
                            if JR.truth (<- JR.ne l_otherButton l_button) then
                                let _ := (<- JR.call (<- JR.getInherited this "GDInstruction" "state") "setSwitch_2" #[l_otherButton, (JV.bool false)])
                                pure ()
                            pure ()
                        break
                    pure ()
                JR.setField (<- JR.getInherited this "GDInstruction" "state") "selectedTool" (JV.str "None")
                for jeach35 in (<- JR.elements (<- JR.getInherited this "GDInstruction" "selection")) do
                    let mut l_button : JV := jeach35
                    if JR.truth (<- JR.call (<- JR.getInherited this "GDInstruction" "state") "checked_1" #[l_button]) then
                        JR.setField (<- JR.getInherited this "GDInstruction" "state") "selectedTool" (<- JR.callStatic "String" "valueOf_1" #[(<- JR.call (<- JR.getInherited this "GDInstruction" "variables") "get_2" #[(<- JR.getField l_button "gdObject"), (JV.str "BuildingName")])])
                        break
                    pure ()
                return (JV.bool true)
            if jfall8 || JR.caseOf jsw8 #[(JV.str "SetGlobalVolume")] then
                jfall8 := true
                pure ()
            if jfall8 || JR.caseOf jsw8 #[(JV.str "ModGlobalVolume")] then
                jfall8 := true
                let _ := (<- JR.call (<- JR.getInherited this "GDInstruction" "game") "setMasterVolume_1" #[(<- JR.call this "adjusted_2" #[(<- JR.call (<- JR.getInherited this "GDInstruction" "game") "masterVolume_0" #[]), (JV.int 1)])])
                return (JV.bool true)
            if jfall8 || JR.caseOf jsw8 #[(JV.str "SetSoundChannelPitch")] then
                jfall8 := true
                pure ()
            if jfall8 || JR.caseOf jsw8 #[(JV.str "SetSoundChannelVolume")] then
                jfall8 := true
                pure ()
            if jfall8 || JR.caseOf jsw8 #[(JV.str "SetMusicChannelVolume")] then
                jfall8 := true
                pure ()
            if jfall8 || JR.caseOf jsw8 #[(JV.str "ModVolumeMusicCanal")] then
                jfall8 := true
                pure ()
            if jfall8 || JR.caseOf jsw8 #[(JV.str "ModPitchMusicChannel")] then
                jfall8 := true
                pure ()
            if jfall8 || JR.caseOf jsw8 #[(JV.str "ModPlayingOffsetMusicChannel")] then
                jfall8 := true
                pure ()
            if jfall8 || JR.caseOf jsw8 #[(JV.str "ModPlayingOffsetSoundChannel")] then
                jfall8 := true
                return (<- JR.call this "adjustAudioChannel_0" #[])
            if jfall8 || JR.caseOf jsw8 #[(JV.str "SoundChannelPlayingOffset")] then
                jfall8 := true
                pure ()
            if jfall8 || JR.caseOf jsw8 #[(JV.str "MusicChannelPlayingOffset")] then
                jfall8 := true
                l_playback := (<- JR.call ((<- JR.cond (<- JR.call (JV.str "SoundChannelPlayingOffset") "equals_1" #[(<- JR.getField this "type")]) (do pure (<- JR.getField (<- JR.getInherited this "GDInstruction" "game") "soundChannels")) (do pure (<- JR.getField (<- JR.getInherited this "GDInstruction" "game") "musicChannels")))) "get_1" #[(JR.toI (<- JR.call this "n_1" #[(JV.int 1)]))])
                return (<- JR.ne (<- JR.getField this "inverted") (<- JR.call this "matches_2" #[(<- JR.cond (<- JR.eq l_playback JV.null) (do pure (JV.int 0)) (do pure (<- JR.div (<- JR.call (<- JR.getField l_playback "player") "getMediaTime_0" #[]) (JV.double 1000000.0)))), (JV.int 2)]))
            if jfall8 || JR.caseOf jsw8 #[(JV.str "SoundChannelPitch")] then
                jfall8 := true
                return (<- JR.ne (<- JR.getField this "inverted") (<- JR.call this "matches_2" #[(<- JR.callStatic "GDGlobals" "pitch_1" #[(<- JR.call (<- JR.getField (<- JR.getInherited this "GDInstruction" "game") "soundChannels") "get_1" #[(JR.toI (<- JR.call this "n_1" #[(JV.int 1)]))])]), (JV.int 2)]))
            if jfall8 || JR.caseOf jsw8 #[(JV.str "StopSoundChannel")] then
                jfall8 := true
                let _ := (<- JR.call (<- JR.getInherited this "GDInstruction" "game") "stopSoundChannel_1" #[(JR.toI (<- JR.call this "n_1" #[(JV.int 1)]))])
                return (JV.bool true)
            if jfall8 || JR.caseOf jsw8 #[(JV.str "StopMusicChannel")] then
                jfall8 := true
                let _ := (<- JR.call (<- JR.getInherited this "GDInstruction" "game") "stopMusicChannel_1" #[(JR.toI (<- JR.call this "n_1" #[(JV.int 1)]))])
                return (JV.bool true)
            if jfall8 || JR.caseOf jsw8 #[(JV.str "UnloadAllAudio")] then
                jfall8 := true
                let _ := (<- JR.call (<- JR.getInherited this "GDInstruction" "game") "unloadAllAudio_1" #[(<- JR.getField this "channels")])
                return (JV.bool true)
            if jfall8 || JR.caseOf jsw8 #[(JV.str "MusicPlaying")] then
                jfall8 := true
                return (<- JR.ne (<- JR.getField this "inverted") (<- JR.call (<- JR.getInherited this "GDInstruction" "game") "musicPlaying_1" #[(JR.toI (<- JR.call this "n_1" #[(JV.int 1)]))]))
            if jfall8 || JR.caseOf jsw8 #[(JV.str "MusicPaused")] then
                jfall8 := true
                return (<- JR.ne (<- JR.getField this "inverted") (<- JR.call (<- JR.getInherited this "GDInstruction" "game") "musicPaused_1" #[(JR.toI (<- JR.call this "n_1" #[(JV.int 1)]))]))
            if jfall8 || JR.caseOf jsw8 #[(JV.str "SoundChannelVolume")] then
                jfall8 := true
                if true then
                    l_channel := (<- JR.call (<- JR.getField (<- JR.getInherited this "GDInstruction" "game") "soundChannels") "get_1" #[(JR.toI (<- JR.call this "n_1" #[(JV.int 1)]))])
                    return (<- JR.ne (<- JR.getField this "inverted") (<- JR.call this "matches_2" #[(<- JR.cond (<- JR.eq l_channel JV.null) (do pure (JV.int 0)) (do pure (<- JR.add (JR.toD (<- JR.getField l_channel "volume")) (<- JR.getField l_channel "volumeFraction")))), (JV.int 2)]))
                pure ()
            if jfall8 || JR.caseOf jsw8 #[(JV.str "MusicChannelVolume")] then
                jfall8 := true
                pure ()
            if jfall8 || JR.caseOf jsw8 #[(JV.str "MusicCanalVolume")] then
                jfall8 := true
                l_music := (<- JR.call (<- JR.getField (<- JR.getInherited this "GDInstruction" "game") "musicChannels") "get_1" #[(JR.toI (<- JR.call this "n_1" #[(JV.int 1)]))])
                return (<- JR.ne (<- JR.getField this "inverted") (<- JR.call this "matches_2" #[(<- JR.cond (<- JR.eq l_music JV.null) (do pure (JV.int 0)) (do pure (<- JR.add (JR.toD (<- JR.getField l_music "volume")) (<- JR.getField l_music "volumeFraction")))), (JV.int 2)]))
            if jfall8 || JR.caseOf jsw8 #[(JV.str "FileSystem::MakeDirectory")] then
                jfall8 := true
                pure ()
            if jfall8 || JR.caseOf jsw8 #[(JV.str "FileSystem.MakeDirectory")] then
                jfall8 := true
                if true then
                    let mut l_created : JV := (<- JR.call (<- JR.callStatic "GDDirectories" "getInstance_0" #[]) "makeDirectory_1" #[(<- JR.call this "s_1" #[(JV.int 0)])])
                    if JR.truth (JR.not (<- JR.call (<- JR.call this "p_1" #[(JV.int 1)]) "isEmpty_0" #[])) then
                        let _ := (<- JR.call (<- JR.getInherited this "GDInstruction" "variables") "set_3" #[(<- JR.getInherited this "GDInstruction" "scene"), (<- JR.call this "p_1" #[(JV.int 1)]), (<- JR.cond l_created (do pure (<- JR.getStatic "GDDirectories" "OK")) (do pure (<- JR.getStatic "GDDirectories" "ERROR")))])
                        pure ()
                    return l_created
                pure ()
            if jfall8 || JR.caseOf jsw8 #[(JV.str "Screenshot::TakeScreenshot")] then
                jfall8 := true
                let _ := (<- JR.call (<- JR.callStatic "GDScreenshot" "getInstance_0" #[]) "save_1" #[(<- JR.call this "s_1" #[(JV.int 1)])])
                return (JV.bool true)
            if jfall8 || JR.caseOf jsw8 #[(JV.str "ShowLayer")] then
                jfall8 := true
                pure ()
            if jfall8 || JR.caseOf jsw8 #[(JV.str "HideLayer")] then
                jfall8 := true
                let _ := (<- JR.call (<- JR.getInherited this "GDInstruction" "state") "setLayerVisible_2" #[(<- JR.call this "s_1" #[(JV.int 1)]), (<- JR.call (<- JR.getField this "type") "equals_1" #[(JV.str "ShowLayer")])])
                return (JV.bool true)
            if jfall8 || JR.caseOf jsw8 #[(JV.str "LayerVisible")] then
                jfall8 := true
                return (<- JR.ne (<- JR.getField this "inverted") (<- JR.call (<- JR.getInherited this "GDInstruction" "state") "layerVisible_1" #[(<- JR.call this "s_1" #[(JV.int 1)])]))
            if jfall8 || JR.caseOf jsw8 #[(JV.str "SetWindowTitle")] then
                jfall8 := true
                let _ := (<- JR.call (<- JR.getField (<- JR.callStatic "ABToGBUtil" "getInstance_0" #[]) "abCanvas") "setTitle_1" #[(<- JR.call this "s_1" #[(JV.int 1)])])
                return (JV.bool true)
            if jfall8 || JR.caseOf jsw8 #[(JV.str "SetAdaptGameResolutionAtRuntime")] then
                jfall8 := true
                let _ := (<- JR.call (<- JR.getInherited this "GDInstruction" "util") "setAdaptResolution_3" #[(<- JR.cor (<- JR.cor (<- JR.call (JV.str "yes") "equals_1" #[(<- JR.call this "p_1" #[(JV.int 1)])]) (do pure (<- JR.call (JV.str "oui") "equals_1" #[(<- JR.call this "p_1" #[(JV.int 1)])]))) (do pure (<- JR.callStatic "Boolean" "parseBoolean_1" #[(<- JR.call this "p_1" #[(JV.int 1)])]))), (<- JR.cond (<- JR.ge (<- JR.alen (<- JR.getField this "parameters")) (JV.int 4)) (do pure (JR.toI (<- JR.call this "n_1" #[(JV.int 2)]))) (do pure (JV.int 0))), (<- JR.cond (<- JR.ge (<- JR.alen (<- JR.getField this "parameters")) (JV.int 4)) (do pure (JR.toI (<- JR.call this "n_1" #[(JV.int 3)]))) (do pure (JV.int 0)))])
                return (JV.bool true)
            if jfall8 || JR.caseOf jsw8 #[(JV.str "SetGameResolutionResizeMode")] then
                jfall8 := true
                let _ := (<- JR.call (<- JR.getInherited this "GDInstruction" "util") "setResizeMode_1" #[(<- JR.call this "s_1" #[(JV.int 1)])])
                return (JV.bool true)
            if jfall8 || JR.caseOf jsw8 #[(JV.str "HideCursor")] then
                jfall8 := true
                pure ()
            if jfall8 || JR.caseOf jsw8 #[(JV.str "CacheSouris")] then
                jfall8 := true
                let _ := (<- JR.call (<- JR.callStatic "GDPointer" "getInstance_0" #[]) "setVisible_1" #[(JV.bool false)])
                return (JV.bool true)
            if jfall8 || JR.caseOf jsw8 #[(JV.str "ShowCursor")] then
                jfall8 := true
                pure ()
            if jfall8 || JR.caseOf jsw8 #[(JV.str "MontreSouris")] then
                jfall8 := true
                let _ := (<- JR.call (<- JR.callStatic "GDPointer" "getInstance_0" #[]) "setVisible_1" #[(JV.bool true)])
                return (JV.bool true)
            if jfall8 || JR.caseOf jsw8 #[(JV.str "IsMouseInsideCanvas")] then
                jfall8 := true
                return (<- JR.ne (<- JR.getField this "inverted") (<- JR.call (<- JR.getInherited this "GDInstruction" "util") "mouseInsideCanvas_0" #[]))
            if jfall8 || JR.caseOf jsw8 #[(JV.str "CameraBorderLeft")] then
                jfall8 := true
                return (<- JR.ne (<- JR.getField this "inverted") (<- JR.call this "matches_2" #[(<- JR.call (<- JR.getInherited this "GDInstruction" "state") "cameraLeft_1" #[(<- JR.call this "s_1" #[(JV.int 1)])]), (JV.int 3)]))
            if jfall8 || JR.caseOf jsw8 #[(JV.str "CameraBorderTop")] then
                jfall8 := true
                return (<- JR.ne (<- JR.getField this "inverted") (<- JR.call this "matches_2" #[(<- JR.call (<- JR.getInherited this "GDInstruction" "state") "cameraTop_1" #[(<- JR.call this "s_1" #[(JV.int 1)])]), (JV.int 3)]))
            if jfall8 || JR.caseOf jsw8 #[(JV.str "CameraBorderRight")] then
                jfall8 := true
                return (<- JR.ne (<- JR.getField this "inverted") (<- JR.call this "matches_2" #[(<- JR.add (<- JR.call (<- JR.getInherited this "GDInstruction" "state") "cameraLeft_1" #[(<- JR.call this "s_1" #[(JV.int 1)])]) (<- JR.call (<- JR.getInherited this "GDInstruction" "util") "SceneWindowWidth_0" #[])), (JV.int 3)]))
            if jfall8 || JR.caseOf jsw8 #[(JV.str "CameraBorderBottom")] then
                jfall8 := true
                return (<- JR.ne (<- JR.getField this "inverted") (<- JR.call this "matches_2" #[(<- JR.add (<- JR.call (<- JR.getInherited this "GDInstruction" "state") "cameraTop_1" #[(<- JR.call this "s_1" #[(JV.int 1)])]) (<- JR.call (<- JR.getInherited this "GDInstruction" "util") "SceneWindowHeight_0" #[])), (JV.int 3)]))
            if jfall8 || JR.caseOf jsw8 #[(JV.str "CameraAngle")] then
                jfall8 := true
                return (<- JR.ne (<- JR.getField this "inverted") (<- JR.call this "matches_2" #[(<- (do let jmap := (<- JR.getField (<- JR.getInherited this "GDInstruction" "state") "cameraAngles"); let ja : Array JV := #[(<- JR.call this "s_1" #[(JV.int 3)]), (JV.double 0.0)]; if !(#["HashMap", "WeakHashMap", "Hashtable", "LinkedHashMap"].contains (<- JR.classNameOf jmap)) then JR.call jmap "getOrDefault_2" ja else do let jk := #[JR.arg ja 0]; let jv <- JR.call jmap "get_1" jk; if JR.truth (<- JR.eq jv JV.null) then (if JR.truth (<- JR.call jmap "containsKey_1" jk) then pure jv else pure (JR.arg ja 1)) else pure jv)), (JV.int 1)]))
            if jfall8 || JR.caseOf jsw8 #[(JV.str "SetCameraAngle")] then
                jfall8 := true
                pure ()
            if jfall8 || JR.caseOf jsw8 #[(JV.str "RotateCamera")] then
                jfall8 := true
                l_angleLayer := (<- JR.call this "s_1" #[(JV.int 3)])
                l_previousAngle := (JR.asD (<- (do let jmap := (<- JR.getField (<- JR.getInherited this "GDInstruction" "state") "cameraAngles"); let ja : Array JV := #[l_angleLayer, (JV.double 0.0)]; if !(#["HashMap", "WeakHashMap", "Hashtable", "LinkedHashMap"].contains (<- JR.classNameOf jmap)) then JR.call jmap "getOrDefault_2" ja else do let jk := #[JR.arg ja 0]; let jv <- JR.call jmap "get_1" jk; if JR.truth (<- JR.eq jv JV.null) then (if JR.truth (<- JR.call jmap "containsKey_1" jk) then pure jv else pure (JR.arg ja 1)) else pure jv)))
                l_angleValue := (JR.asD (<- JR.call this "n_1" #[(JV.int 2)]))
                let jsw9 : JV := (<- JR.call this "p_1" #[(JV.int 1)])
                let mut jfall9 := false
                repeat
                    if jfall9 || JR.caseOf jsw9 #[(JV.str "+")] then
                        jfall9 := true
                        l_angleValue := (JR.asD (<- JR.add l_previousAngle l_angleValue))
                        break
                    if jfall9 || JR.caseOf jsw9 #[(JV.str "-")] then
                        jfall9 := true
                        l_angleValue := (JR.asD (<- JR.sub l_previousAngle l_angleValue))
                        break
                    if jfall9 || JR.caseOf jsw9 #[(JV.str "*")] then
                        jfall9 := true
                        l_angleValue := (JR.asD (<- JR.mul l_previousAngle l_angleValue))
                        break
                    if jfall9 || JR.caseOf jsw9 #[(JV.str "/")] then
                        jfall9 := true
                        if JR.truth (<- JR.eq l_angleValue (JV.double 0.0)) then
                            return (JV.bool false)
                        l_angleValue := (JR.asD (<- JR.div l_previousAngle l_angleValue))
                        break
                    if jfall9 || JR.caseOf jsw9 #[(JV.str "=")] then
                        jfall9 := true
                        pure ()
                    if jfall9 || JR.caseOf jsw9 #[(JV.str "")] then
                        jfall9 := true
                        break
                    if jfall9 || !(JR.caseOf jsw9 #[(JV.str "+"), (JV.str "-"), (JV.str "*"), (JV.str "/"), (JV.str "="), (JV.str "")]) then
                        jfall9 := true
                        throw (<- JR.new "IllegalArgumentException" #[(<- JR.concat (JV.str "Camera rotation operator ") (<- JR.call this "p_1" #[(JV.int 1)]))])
                    break
                let _ := (<- JR.call (<- JR.getField (<- JR.getInherited this "GDInstruction" "state") "cameraAngles") "put_2" #[l_angleLayer, l_angleValue])
                return (JV.bool true)
            if jfall8 || JR.caseOf jsw8 #[(JV.str "SetGameResolutionSize")] then
                jfall8 := true
                let _ := (<- JR.call (<- JR.getInherited this "GDInstruction" "util") "setResolution_2" #[(JR.toI (<- JR.call this "n_1" #[(JV.int 1)])), (JR.toI (<- JR.call this "n_1" #[(JV.int 2)]))])
                return (JV.bool true)
            if jfall8 || JR.caseOf jsw8 #[(JV.str "FollowObjectsWithCamera::FollowObjectsWithCamera")] then
                jfall8 := true
                pure ()
            if jfall8 || JR.caseOf jsw8 #[(JV.str "FollowObjectsWithCamera::FollowMultipleObjectsWithCamera")] then
                jfall8 := true
                return (<- JR.call this "followGroup_0" #[])
            if jfall8 || JR.caseOf jsw8 #[(JV.str "CopyCameraSettings::CopyCameraSettings")] then
                jfall8 := true
                return (<- JR.call this "copyView_0" #[])
            if jfall8 || JR.caseOf jsw8 #[(JV.str "TravelToRandomPositions::TravelToRandomPositions")] then
                jfall8 := true
                return (<- JR.call this "travel_2" #[l_index, l_picked])
            if jfall8 || JR.caseOf jsw8 #[(JV.str "Tween::TweenSceneVariableNumber3")] then
                jfall8 := true
                let _ := (<- JR.call (<- JR.getField (<- JR.getInherited this "GDInstruction" "state") "tweens") "startSceneVariable_8" #[(<- JR.getInherited this "GDInstruction" "scene"), (<- JR.getInherited this "GDInstruction" "variables"), (<- JR.call this "s_1" #[(JV.int 1)]), (<- JR.callInherited this "GDInstruction" "structurePath_1" #[(<- JR.call this "p_1" #[(JV.int 2)])]), (<- JR.call this "n_1" #[(JV.int 3)]), (<- JR.call this "s_1" #[(JV.int 4)]), (<- JR.call (<- JR.getInherited this "GDInstruction" "state") "sceneTime_0" #[]), (<- JR.callStatic "Math" "round_1" #[(<- JR.mul (JV.double 1000.0) (<- JR.call this "n_1" #[(JV.int 5)]))])])
                return (JV.bool true)
            if jfall8 || JR.caseOf jsw8 #[(JV.str "Tween::TweenCameraPosition")] then
                jfall8 := true
                let _ := (<- JR.call (<- JR.getField (<- JR.getInherited this "GDInstruction" "state") "tweens") "startCamera_7" #[(<- JR.getInherited this "GDInstruction" "state"), (<- JR.call this "s_1" #[(JV.int 1)]), (<- JR.call this "s_1" #[(JV.int 4)]), (<- JR.sub (<- JR.call this "n_1" #[(JV.int 2)]) (<- JR.div (JR.toD (<- JR.call (<- JR.getInherited this "GDInstruction" "util") "SceneWindowWidth_0" #[])) (JV.double 2.0))), (<- JR.sub (<- JR.call this "n_1" #[(JV.int 3)]) (<- JR.div (JR.toD (<- JR.call (<- JR.getInherited this "GDInstruction" "util") "SceneWindowHeight_0" #[])) (JV.double 2.0))), (<- JR.call this "s_1" #[(JV.int 6)]), (<- JR.callStatic "Math" "round_1" #[(<- JR.call this "n_1" #[(JV.int 5)])])])
                return (JV.bool true)
            if jfall8 || JR.caseOf jsw8 #[(JV.str "ZoomCamera")] then
                jfall8 := true
                let _ := (<- JR.call (<- JR.getInherited this "GDInstruction" "state") "setCameraZoom_2" #[(<- JR.call this "s_1" #[(JV.int 2)]), (<- JR.call this "n_1" #[(JV.int 1)])])
                return (JV.bool true)
            if jfall8 || JR.caseOf jsw8 #[(JV.str "SetCameraCenterX")] then
                jfall8 := true
                return (<- JR.call this "moveCamera_1" #[(JV.bool true)])
            if jfall8 || JR.caseOf jsw8 #[(JV.str "SetCameraCenterY")] then
                jfall8 := true
                return (<- JR.call this "moveCamera_1" #[(JV.bool false)])
            if jfall8 || JR.caseOf jsw8 #[(JV.str "ClampCamera")] then
                jfall8 := true
                let _ := (<- JR.call this "clampCamera_0" #[])
                return (JV.bool true)
            if jfall8 || JR.caseOf jsw8 #[(JV.str "DragCameraWithPointer::DragCameraWithPointer")] then
                jfall8 := true
                let _ := (<- JR.call this "dragCamera_0" #[])
                return (JV.bool true)
            if jfall8 || JR.caseOf jsw8 #[(JV.str "PauseMusicChannel")] then
                jfall8 := true
                pure ()
            if jfall8 || JR.caseOf jsw8 #[(JV.str "ResumeMusicChannel")] then
                jfall8 := true
                pure ()
            if jfall8 || JR.caseOf jsw8 #[(JV.str "RePlaySoundCanal")] then
                jfall8 := true
                pure ()
            if jfall8 || JR.caseOf jsw8 #[(JV.str "PauseSoundCanal")] then
                jfall8 := true
                pure ()
            if jfall8 || JR.caseOf jsw8 #[(JV.str "FadeMusicVolume")] then
                jfall8 := true
                pure ()
            if jfall8 || JR.caseOf jsw8 #[(JV.str "FadeSoundVolume")] then
                jfall8 := true
                l_channel := (JR.asI (JR.toI (<- JR.call this "n_1" #[(JV.int 1)])))
                if JR.truth (<- JR.ge l_channel (JV.int 0)) then
                    let _ := (<- JR.call (<- JR.getInherited this "GDInstruction" "state") "channel_5" #[(<- JR.getInherited this "GDInstruction" "game"), l_channel, (<- JR.getField this "type"), (JR.toI (<- JR.call this "n_1" #[(JV.int 2)])), (<- JR.call this "n_1" #[(JV.int 3)])])
                    pure ()
                return (JV.bool true)
            if jfall8 || JR.caseOf jsw8 #[(JV.str "MouseX")] then
                jfall8 := true
                pure ()
            if jfall8 || JR.caseOf jsw8 #[(JV.str "CursorX")] then
                jfall8 := true
                return (<- JR.ne (<- JR.getField this "inverted") (<- JR.call this "matches_2" #[(<- JR.add (<- JR.call (<- JR.getInherited this "GDInstruction" "util") "MouseX_0" #[]) (<- (do let jmap := (<- JR.getField (<- JR.getInherited this "GDInstruction" "state") "cameraX"); let ja : Array JV := #[(<- JR.call this "s_1" #[(JV.int 3)]), (JV.int 0)]; if !(#["HashMap", "WeakHashMap", "Hashtable", "LinkedHashMap"].contains (<- JR.classNameOf jmap)) then JR.call jmap "getOrDefault_2" ja else do let jk := #[JR.arg ja 0]; let jv <- JR.call jmap "get_1" jk; if JR.truth (<- JR.eq jv JV.null) then (if JR.truth (<- JR.call jmap "containsKey_1" jk) then pure jv else pure (JR.arg ja 1)) else pure jv))), (JV.int 1)]))
            if jfall8 || JR.caseOf jsw8 #[(JV.str "MouseY")] then
                jfall8 := true
                pure ()
            if jfall8 || JR.caseOf jsw8 #[(JV.str "SourisY")] then
                jfall8 := true
                return (<- JR.ne (<- JR.getField this "inverted") (<- JR.call this "matches_2" #[(<- JR.add (<- JR.call (<- JR.getInherited this "GDInstruction" "util") "MouseY_0" #[]) (<- (do let jmap := (<- JR.getField (<- JR.getInherited this "GDInstruction" "state") "cameraY"); let ja : Array JV := #[(<- JR.call this "s_1" #[(JV.int 3)]), (JV.int 0)]; if !(#["HashMap", "WeakHashMap", "Hashtable", "LinkedHashMap"].contains (<- JR.classNameOf jmap)) then JR.call jmap "getOrDefault_2" ja else do let jk := #[JR.arg ja 0]; let jv <- JR.call jmap "get_1" jk; if JR.truth (<- JR.eq jv JV.null) then (if JR.truth (<- JR.call jmap "containsKey_1" jk) then pure jv else pure (JR.arg ja 1)) else pure jv))), (JV.int 1)]))
            if jfall8 || JR.caseOf jsw8 #[(JV.str "SoundPaused")] then
                jfall8 := true
                return (<- JR.ne (<- JR.getField this "inverted") (<- JR.call (<- JR.getInherited this "GDInstruction" "game") "soundPaused_1" #[(JR.toI (<- JR.call this "n_1" #[(JV.int 1)]))]))
            if jfall8 || JR.caseOf jsw8 #[(JV.str "SoundStopped")] then
                jfall8 := true
                return (<- JR.ne (<- JR.getField this "inverted") (<- JR.call (<- JR.getInherited this "GDInstruction" "game") "soundStopped_1" #[(JR.toI (<- JR.call this "n_1" #[(JV.int 1)]))]))
            if jfall8 || JR.caseOf jsw8 #[(JV.str "SoundPlaying")] then
                jfall8 := true
                l_soundIndex := (JR.asI (JR.toI (<- JR.call this "n_1" #[(JV.int 1)])))
                return (<- JR.ne (<- JR.getField this "inverted") ((<- JR.cand (JR.not (<- JR.call (<- JR.getInherited this "GDInstruction" "game") "soundPaused_1" #[l_soundIndex])) (do pure (JR.not (<- JR.call (<- JR.getInherited this "GDInstruction" "game") "soundStopped_1" #[l_soundIndex]))))))
            if jfall8 || JR.caseOf jsw8 #[(JV.str "VarScene")] then
                jfall8 := true
                if JR.truth (<- JR.call l_name "contains_1" #[(JV.str "[")]) then
                    let mut l_reference : JV := (<- JR.callInherited this "GDInstruction" "structurePath_1" #[l_name])
                    let mut l_left : JV := (JR.asD (<- JR.cond (<- JR.call (<- JR.getInherited this "GDInstruction" "variables") "has_2" #[(<- JR.getInherited this "GDInstruction" "scene"), l_reference]) (do pure (<- JR.call ((<- JR.call (<- JR.getInherited this "GDInstruction" "variables") "get_2" #[(<- JR.getInherited this "GDInstruction" "scene"), l_reference])) "doubleValue_0" #[])) (do pure (JV.int 0))))
                    return (<- JR.ne (<- JR.getField this "inverted") (<- JR.call this "matches_2" #[l_left, (JV.int 1)]))
                pure ()
            if jfall8 || JR.caseOf jsw8 #[(JV.str "NumberVariable")] then
                jfall8 := true
                return (<- JR.ne (<- JR.getField this "inverted") (<- JR.call this "matches_2" #[(<- JR.callInherited this "GDInstruction" "number_1" #[l_name]), (JV.int 1)]))
            if jfall8 || JR.caseOf jsw8 #[(JV.str "StringVariable")] then
                jfall8 := true
                l_stringField := (<- JR.cond (<- JR.call l_name "contains_1" #[(JV.str "].")]) (do pure (<- JR.callInherited this "GDInstruction" "structurePath_1" #[l_name])) (do pure l_name))
                l_stringOwner := (<- JR.callInherited this "GDInstruction" "owner_1" #[l_stringField])
                l_currentText := (<- JR.cond (<- JR.call (<- JR.getInherited this "GDInstruction" "variables") "has_2" #[l_stringOwner, l_stringField]) (do pure (<- JR.call (<- JR.call (<- JR.getInherited this "GDInstruction" "variables") "get_2" #[l_stringOwner, l_stringField]) "toString_0" #[])) (do pure (JV.str "")))
                return (<- JR.ne (<- JR.getField this "inverted") (<- JR.callStatic "GDInstructionOperands" "compare_3" #[(<- JR.call l_currentText "compareTo_1" #[(<- JR.call this "s_1" #[(JV.int 2)])]), (<- JR.call this "p_1" #[(JV.int 1)]), (JV.int 0)]))
            if jfall8 || JR.caseOf jsw8 #[(JV.str "SetStringVariable")] then
                jfall8 := true
                let _ := (<- JR.call (<- JR.getInherited this "GDInstruction" "variables") "set_3" #[(<- JR.callInherited this "GDInstruction" "owner_1" #[l_name]), (<- JR.cond (<- JR.call l_name "contains_1" #[(JV.str "].")]) (do pure (<- JR.callInherited this "GDInstruction" "structurePath_1" #[l_name])) (do pure l_name)), (<- JR.call this "s_1" #[(JV.int 2)])])
                return (JV.bool true)
            if jfall8 || JR.caseOf jsw8 #[(JV.str "JSONToVariableStructure2")] then
                jfall8 := true
                pure ()
            if jfall8 || JR.caseOf jsw8 #[(JV.str "JSONToGlobalVariableStructure")] then
                jfall8 := true
                l_serialized := (<- JR.call this "s_1" #[(JV.int 0)])
                if JR.truth (<- JR.call l_serialized "isEmpty_0" #[]) then
                    return (JV.bool false)
                l_parsed := (<- JR.new "JSONObject" #[l_serialized])
                l_destinationPath := (<- JR.call this "p_1" #[(JV.int 1)])
                l_destinationOwner := (<- JR.cond (<- JR.call (<- JR.getField this "type") "equals_1" #[(JV.str "JSONToVariableStructure2")]) (do pure (<- JR.getInherited this "GDInstruction" "scene")) (do pure (<- JR.getInherited this "GDInstruction" "game")))
                if JR.truth (<- JR.call (<- JR.getInherited this "GDInstruction" "variables") "has_2" #[l_destinationOwner, l_destinationPath]) then
                    let _ := (<- JR.call this "readStructure_2" #[(<- JR.call (<- JR.getInherited this "GDInstruction" "variables") "get_2" #[l_destinationOwner, l_destinationPath]), l_parsed])
                    pure ()
                else
                    let _ := (<- JR.call (<- JR.getInherited this "GDInstruction" "variables") "set_3" #[l_destinationOwner, l_destinationPath, (<- JR.call this "jsonValue_1" #[l_parsed])])
                    pure ()
                return (JV.bool true)
            if jfall8 || JR.caseOf jsw8 #[(JV.str "ModVarGlobalTxt")] then
                jfall8 := true
                l_globalTextPath := (<- JR.callInherited this "GDInstruction" "structurePath_1" #[l_name])
                l_fieldDot := (JR.asI (<- JR.call l_globalTextPath "indexOf_1" #[(JV.char 46)]))
                l_rootField := (<- JR.cond (<- JR.gt l_fieldDot (JV.int 0)) (do pure (<- JR.call l_globalTextPath "substring_2" #[(JV.int 0), l_fieldDot])) (do pure l_globalTextPath))
                if JR.truth (<- JR.cor (<- JR.call (<- JR.getField (<- JR.getInherited this "GDInstruction" "game") "implicitStructureStrings") "containsKey_1" #[l_globalTextPath]) (do pure (JR.not (<- JR.call (<- JR.getInherited this "GDInstruction" "variables") "has_2" #[(<- JR.getInherited this "GDInstruction" "game"), l_rootField])))) then
                    let _ := (<- JR.call (<- JR.getField (<- JR.getInherited this "GDInstruction" "game") "implicitStructureStrings") "put_2" #[l_globalTextPath, (<- JR.call this "s_1" #[(JV.int 2)])])
                    return (JV.bool true)
                let _ := (<- JR.call (<- JR.getInherited this "GDInstruction" "variables") "set_3" #[(<- JR.getInherited this "GDInstruction" "game"), l_globalTextPath, (<- JR.call this "s_1" #[(JV.int 2)])])
                return (JV.bool true)
            if jfall8 || JR.caseOf jsw8 #[(JV.str "ModVarGlobal")] then
                jfall8 := true
                let _ := (<- JR.call (<- JR.getInherited this "GDInstruction" "variables") "set_3" #[(<- JR.getInherited this "GDInstruction" "game"), l_name, (<- JR.call this "adjusted_2" #[(<- JR.callInherited this "GDInstruction" "numericVariable_2" #[(<- JR.getInherited this "GDInstruction" "game"), l_name]), (JV.int 1)])])
                return (JV.bool true)
            if jfall8 || JR.caseOf jsw8 #[(JV.str "ModVarSceneTxt")] then
                jfall8 := true
                l_textPath := (<- JR.callInherited this "GDInstruction" "structurePath_1" #[l_name])
                l_textPrefix := (<- JR.cond (<- JR.cand (<- JR.call (JV.str "+") "equals_1" #[(<- JR.call this "p_1" #[(JV.int 1)])]) (do pure (<- JR.call (<- JR.getInherited this "GDInstruction" "variables") "has_2" #[(<- JR.getInherited this "GDInstruction" "scene"), l_textPath]))) (do pure (<- JR.callStatic "String" "valueOf_1" #[(<- JR.call (<- JR.getInherited this "GDInstruction" "variables") "get_2" #[(<- JR.getInherited this "GDInstruction" "scene"), l_textPath])])) (do pure (JV.str "")))
                let _ := (<- JR.call (<- JR.getInherited this "GDInstruction" "variables") "set_3" #[(<- JR.getInherited this "GDInstruction" "scene"), l_textPath, (<- JR.concat l_textPrefix (<- JR.call this "s_1" #[(JV.int 2)]))])
                return (JV.bool true)
            if jfall8 || JR.caseOf jsw8 #[(JV.str "ModVarScene")] then
                jfall8 := true
                l_numericPath := (<- JR.callInherited this "GDInstruction" "structurePath_1" #[l_name])
                l_next := (JR.asD (<- JR.call this "n_1" #[(JV.int 2)]))
                l_accumulate := (<- JR.cand (<- JR.call (<- JR.call this "p_1" #[(JV.int 2)]) "contains_1" #[(JV.str "TimeDelta(")]) (do pure ((<- JR.cor (<- JR.call (JV.str "+") "equals_1" #[(<- JR.call this "p_1" #[(JV.int 1)])]) (do pure (<- JR.call (JV.str "-") "equals_1" #[(<- JR.call this "p_1" #[(JV.int 1)])]))))))
                l_stored := (JR.asD (<- JR.cond (<- JR.cor (<- JR.call (JV.str "=") "equals_1" #[(<- JR.call this "p_1" #[(JV.int 1)])]) (do pure (JR.not (<- JR.call (<- JR.getInherited this "GDInstruction" "variables") "has_2" #[(<- JR.getInherited this "GDInstruction" "scene"), l_numericPath])))) (do pure (JV.int 0)) (do pure (<- JR.call ((<- JR.call (<- JR.getInherited this "GDInstruction" "variables") "get_2" #[(<- JR.getInherited this "GDInstruction" "scene"), l_numericPath])) "doubleValue_0" #[]))))
                l_prior := (JR.asD (<- JR.cond l_accumulate (do pure (<- JR.add l_stored (<- (do let jmap := (<- JR.getField (<- JR.getInherited this "GDInstruction" "state") "sceneFractions"); let ja : Array JV := #[l_numericPath, (JV.double 0.0)]; if !(#["HashMap", "WeakHashMap", "Hashtable", "LinkedHashMap"].contains (<- JR.classNameOf jmap)) then JR.call jmap "getOrDefault_2" ja else do let jk := #[JR.arg ja 0]; let jv <- JR.call jmap "get_1" jk; if JR.truth (<- JR.eq jv JV.null) then (if JR.truth (<- JR.call jmap "containsKey_1" jk) then pure jv else pure (JR.arg ja 1)) else pure jv)))) (do pure l_stored)))
                l_result := (JR.asD (JV.double 0.0))
                let jsw10 : JV := (<- JR.call this "p_1" #[(JV.int 1)])
                let mut jfall10 := false
                repeat
                    if jfall10 || JR.caseOf jsw10 #[(JV.str "+")] then
                        jfall10 := true
                        l_result := (JR.asD (<- JR.add l_prior l_next))
                        break
                    if jfall10 || JR.caseOf jsw10 #[(JV.str "-")] then
                        jfall10 := true
                        l_result := (JR.asD (<- JR.sub l_prior l_next))
                        break
                    if jfall10 || JR.caseOf jsw10 #[(JV.str "*")] then
                        jfall10 := true
                        l_result := (JR.asD (<- JR.mul l_prior l_next))
                        break
                    if jfall10 || JR.caseOf jsw10 #[(JV.str "/")] then
                        jfall10 := true
                        l_result := (JR.asD (<- JR.div l_prior l_next))
                        break
                    if jfall10 || !(JR.caseOf jsw10 #[(JV.str "+"), (JV.str "-"), (JV.str "*"), (JV.str "/")]) then
                        jfall10 := true
                        l_result := (JR.asD l_next)
                        pure ()
                    break
                let _ := (<- JR.call (<- JR.getInherited this "GDInstruction" "variables") "set_3" #[(<- JR.getInherited this "GDInstruction" "scene"), l_numericPath, l_result])
                if JR.truth (<- JR.cor (<- JR.call (<- JR.call this "p_1" #[(JV.int 2)]) "contains_1" #[(JV.str ".DraggableSliderControl::")]) (do pure ((<- JR.cand (<- JR.cand (<- JR.call (JV.str "=") "equals_1" #[(<- JR.call this "p_1" #[(JV.int 1)])]) (do pure ((<- JR.cor (<- JR.call (<- JR.call this "p_1" #[(JV.int 2)]) "contains_1" #[(JV.str "/")]) (do pure (<- JR.call (<- JR.call this "p_1" #[(JV.int 2)]) "contains_1" #[(JV.str "ExtendedMath::")])))))) (do pure (<- JR.ne l_result (<- JR.callStatic "Math" "rint_1" #[l_result]))))))) then
                    let _ := (<- JR.call (<- JR.getField (<- JR.getInherited this "GDInstruction" "state") "sliderNumbers") "put_2" #[l_numericPath, l_result])
                    pure ()
                else
                    let _ := (<- JR.call (<- JR.getField (<- JR.getInherited this "GDInstruction" "state") "sliderNumbers") "remove_1" #[l_numericPath])
                    pure ()
                if JR.truth l_accumulate then
                    let mut l_written : JV := (JR.asD (<- JR.call ((<- JR.call (<- JR.getInherited this "GDInstruction" "variables") "get_2" #[(<- JR.getInherited this "GDInstruction" "scene"), l_numericPath])) "doubleValue_0" #[]))
                    let _ := (<- JR.call (<- JR.getField (<- JR.getInherited this "GDInstruction" "state") "sceneFractions") "put_2" #[l_numericPath, (<- JR.sub l_result l_written)])
                    pure ()
                else
                    let _ := (<- JR.call (<- JR.getField (<- JR.getInherited this "GDInstruction" "state") "sceneFractions") "remove_1" #[l_numericPath])
                    pure ()
                return (JV.bool true)
            if jfall8 || JR.caseOf jsw8 #[(JV.str "SetNumberVariable")] then
                jfall8 := true
                if JR.truth (<- JR.cand (<- JR.call l_name "contains_1" #[(JV.str "].")]) (do pure (<- JR.gt (<- JR.call l_name "indexOf_1" #[(JV.char 91)]) (JV.int 0)))) then
                    let mut l_field : JV := (<- JR.callInherited this "GDInstruction" "structurePath_1" #[l_name])
                    let mut l_root : JV := (<- JR.callInherited this "GDInstruction" "owner_1" #[l_field])
                    let mut l_priorChildValue : JV := (JR.asD (<- JR.cond (<- JR.call (JV.str "=") "equals_1" #[(<- JR.call this "p_1" #[(JV.int 1)])]) (do pure (JV.int 0)) (do pure (<- JR.callInherited this "GDInstruction" "numericVariable_2" #[l_root, l_field]))))
                    let _ := (<- JR.call (<- JR.getInherited this "GDInstruction" "variables") "set_3" #[l_root, l_field, (<- JR.call this "adjusted_2" #[l_priorChildValue, (JV.int 1)])])
                    return (JV.bool true)
                if JR.truth (<- JR.cor ((<- JR.cand (<- JR.cand (<- JR.call l_name "contains_1" #[(JV.str ".")]) (do pure (JR.not (<- JR.call l_name "startsWith_1" #[(JV.str "this.")])))) (do pure (<- JR.call (<- JR.getInherited this "GDInstruction" "variables") "has_2" #[(<- JR.callInherited this "GDInstruction" "owner_1" #[l_name]), (<- JR.call l_name "substring_2" #[(JV.int 0), (<- JR.call l_name "indexOf_1" #[(JV.char 46)])])])))) (do pure ((<- JR.cand (<- JR.cand (<- JR.gt (<- JR.call l_name "indexOf_1" #[(JV.char 91)]) (JV.int 0)) (do pure (<- JR.call l_name "endsWith_1" #[(JV.str "]")]))) (do pure (<- JR.call (<- JR.getInherited this "GDInstruction" "variables") "has_2" #[(<- JR.callInherited this "GDInstruction" "owner_1" #[l_name]), (<- JR.call l_name "substring_2" #[(JV.int 0), (<- JR.call l_name "indexOf_1" #[(JV.char 91)])])])))))) then
                    let mut l_path : JV := (<- JR.callInherited this "GDInstruction" "structurePath_1" #[l_name])
                    let mut l_variableOwner : JV := (<- JR.callInherited this "GDInstruction" "owner_1" #[l_path])
                    let mut l_oldValue : JV := (JR.asD (<- JR.cond (<- JR.call (JV.str "=") "equals_1" #[(<- JR.call this "p_1" #[(JV.int 1)])]) (do pure (JV.int 0)) (do pure (<- JR.callInherited this "GDInstruction" "numericVariable_2" #[l_variableOwner, l_path]))))
                    let _ := (<- JR.call (<- JR.getInherited this "GDInstruction" "variables") "set_3" #[l_variableOwner, l_path, (<- JR.call this "adjusted_2" #[l_oldValue, (JV.int 1)])])
                    return (JV.bool true)
                if JR.truth (<- JR.cand (<- JR.call (JV.str "=") "equals_1" #[(<- JR.call this "p_1" #[(JV.int 1)])]) (do pure (<- JR.call (<- JR.getInherited this "GDInstruction" "variables") "has_2" #[(<- JR.callInherited this "GDInstruction" "owner_1" #[l_name]), l_name]))) then
                    let _ := (<- JR.call (<- JR.getInherited this "GDInstruction" "variables") "set_3" #[(<- JR.callInherited this "GDInstruction" "owner_1" #[l_name]), l_name, (<- JR.call this "n_1" #[(JV.int 2)])])
                    return (JV.bool true)
                l_previous := (JR.asD (<- (do let jmap := (<- JR.getField (<- JR.getInherited this "GDInstruction" "state") "eventNumbers"); let ja : Array JV := #[l_name, (JV.double 0.0)]; if !(#["HashMap", "WeakHashMap", "Hashtable", "LinkedHashMap"].contains (<- JR.classNameOf jmap)) then JR.call jmap "getOrDefault_2" ja else do let jk := #[JR.arg ja 0]; let jv <- JR.call jmap "get_1" jk; if JR.truth (<- JR.eq jv JV.null) then (if JR.truth (<- JR.call jmap "containsKey_1" jk) then pure jv else pure (JR.arg ja 1)) else pure jv)))
                l_operand := (JR.asD (<- JR.call this "n_1" #[(JV.int 2)]))
                let jsw11 : JV := (<- JR.call this "p_1" #[(JV.int 1)])
                let mut jfall11 := false
                repeat
                    if jfall11 || JR.caseOf jsw11 #[(JV.str "+")] then
                        jfall11 := true
                        let _ := (<- JR.call (<- JR.getField (<- JR.getInherited this "GDInstruction" "state") "eventNumbers") "put_2" #[l_name, (<- JR.add l_previous l_operand)])
                        break
                    if jfall11 || JR.caseOf jsw11 #[(JV.str "-")] then
                        jfall11 := true
                        let _ := (<- JR.call (<- JR.getField (<- JR.getInherited this "GDInstruction" "state") "eventNumbers") "put_2" #[l_name, (<- JR.sub l_previous l_operand)])
                        break
                    if jfall11 || JR.caseOf jsw11 #[(JV.str "*")] then
                        jfall11 := true
                        let _ := (<- JR.call (<- JR.getField (<- JR.getInherited this "GDInstruction" "state") "eventNumbers") "put_2" #[l_name, (<- JR.mul l_previous l_operand)])
                        break
                    if jfall11 || JR.caseOf jsw11 #[(JV.str "/")] then
                        jfall11 := true
                        let _ := (<- JR.call (<- JR.getField (<- JR.getInherited this "GDInstruction" "state") "eventNumbers") "put_2" #[l_name, (<- JR.div l_previous l_operand)])
                        break
                    if jfall11 || !(JR.caseOf jsw11 #[(JV.str "+"), (JV.str "-"), (JV.str "*"), (JV.str "/")]) then
                        jfall11 := true
                        let _ := (<- JR.call (<- JR.getField (<- JR.getInherited this "GDInstruction" "state") "eventNumbers") "put_2" #[l_name, l_operand])
                        pure ()
                    break
                return (JV.bool true)
            if jfall8 || JR.caseOf jsw8 #[(JV.str "PinchGesture::IsPinching")] then
                jfall8 := true
                return (<- JR.ne (<- JR.getField this "inverted") (<- JR.call (<- JR.getInherited this "GDInstruction" "state") "pinching_0" #[]))
            if jfall8 || JR.caseOf jsw8 #[(JV.str "TouchX")] then
                jfall8 := true
                pure ()
            if jfall8 || JR.caseOf jsw8 #[(JV.str "TouchY")] then
                jfall8 := true
                l_horizontal := (<- JR.call (<- JR.getField this "type") "equals_1" #[(JV.str "TouchX")])
                return (<- JR.ne (<- JR.getField this "inverted") (<- JR.call this "matches_2" #[(<- JR.add (<- JR.call (<- JR.getInherited this "GDInstruction" "state") "touchCoordinate_2" #[(JR.toI (<- JR.call this "n_1" #[(JV.int 1)])), l_horizontal]) ((<- JR.cond l_horizontal (do pure (<- JR.call (<- JR.getInherited this "GDInstruction" "state") "cameraLeft_1" #[(<- JR.call this "s_1" #[(JV.int 4)])])) (do pure (<- JR.call (<- JR.getInherited this "GDInstruction" "state") "cameraTop_1" #[(<- JR.call this "s_1" #[(JV.int 4)])]))))), (JV.int 2)]))
            if jfall8 || JR.caseOf jsw8 #[(JV.str "HasTouchEnded")] then
                jfall8 := true
                return (<- JR.ne (<- JR.getField this "inverted") (<- JR.call (<- JR.getInherited this "GDInstruction" "state") "ended_1" #[(JR.toI (<- JR.call this "n_1" #[(JV.int 1)]))]))
            if jfall8 || JR.caseOf jsw8 #[(JV.str "SystemInfo::HasTouchScreen")] then
                jfall8 := true
                l_touchScreenFactory := (<- JR.callStatic "TouchScreenFactory" "getInstance_0" #[])
                return (<- JR.ne (<- JR.getField this "inverted") ((<- JR.cand (<- JR.call l_touchScreenFactory "isTouch_0" #[]) (do pure ((<- JR.cor (JR.not (<- JR.call (<- JR.callStatic "GDConfig" "getInstance_0" #[]) "isFingerControls_0" #[])) (do pure (<- JR.ne (<- JR.call l_touchScreenFactory "getTouchScreenType_0" #[]) (<- JR.getField (<- JR.callStatic "TouchScreenTypesFactory" "getInstance_0" #[]) "NOTOUCH")))))))))
            if jfall8 || JR.caseOf jsw8 #[(JV.str "SystemInfo::IsPreview")] then
                jfall8 := true
                return (<- JR.getField this "inverted")
            if jfall8 || JR.caseOf jsw8 #[(JV.str "AnyKeyReleased")] then
                jfall8 := true
                return (<- JR.ne (<- JR.getField this "inverted") (<- JR.call (<- JR.getInherited this "GDInstruction" "state") "anyKeyReleased_0" #[]))
            if jfall8 || JR.caseOf jsw8 #[(JV.str "VoiceRecognition::StartListening")] then
                jfall8 := true
                let _ := (<- JR.call (<- JR.getField (<- JR.getInherited this "GDInstruction" "state") "voiceRecognition") "listen_1" #[(<- JR.call this "s_1" #[(JV.int 1)])])
                return (JV.bool true)
            if jfall8 || JR.caseOf jsw8 #[(JV.str "VoiceRecognition::OnSuccess")] then
                jfall8 := true
                return (<- JR.ne (<- JR.getField this "inverted") (<- JR.call (<- JR.getField (<- JR.getInherited this "GDInstruction" "state") "voiceRecognition") "success_0" #[]))
            if jfall8 || JR.caseOf jsw8 #[(JV.str "VoiceRecognition::OnError")] then
                jfall8 := true
                return (<- JR.ne (<- JR.getField this "inverted") (<- JR.call (<- JR.getField (<- JR.getInherited this "GDInstruction" "state") "voiceRecognition") "failed_0" #[]))
            if jfall8 || JR.caseOf jsw8 #[(JV.str "Gamepads::C_Any_Button_pressed")] then
                jfall8 := true
                return (<- JR.ne (<- JR.getField this "inverted") (<- JR.call (<- JR.getInherited this "GDInstruction" "state") "buttonHeld_2" #[(JR.toI (<- JR.call this "n_1" #[(JV.int 1)])), (JV.str "")]))
            if jfall8 || JR.caseOf jsw8 #[(JV.str "Gamepads::C_Button_released")] then
                jfall8 := true
                return (<- JR.ne (<- JR.getField this "inverted") (<- JR.call (<- JR.getInherited this "GDInstruction" "state") "buttonReleased_2" #[(JR.toI (<- JR.call this "n_1" #[(JV.int 1)])), (<- JR.call this "s_1" #[(JV.int 2)])]))
            if jfall8 || JR.caseOf jsw8 #[(JV.str "SpriteMultitouchJoystick::StickForce")] then
                jfall8 := true
                pure ()
            if jfall8 || JR.caseOf jsw8 #[(JV.str "SpriteMultitouchJoystick::StickAngle")] then
                jfall8 := true
                return (<- JR.ne (<- JR.getField this "inverted") (<- JR.callStatic "GDInstructionOperands" "compare_3" #[(<- JR.call (<- JR.getInherited this "GDInstruction" "state") "touchStick_3" #[(JR.toI (<- JR.call this "n_1" #[(JV.int 3)])), (<- JR.call this "s_1" #[(JV.int 4)]), (<- JR.call (<- JR.getField this "type") "endsWith_1" #[(JV.str "StickAngle")])]), (<- JR.call this "p_1" #[(JV.int 1)]), (<- JR.call this "n_1" #[(JV.int 2)])]))
            if jfall8 || JR.caseOf jsw8 #[(JV.str "Gamepads::StickForce")] then
                jfall8 := true
                return (<- JR.ne (<- JR.getField this "inverted") (<- JR.callStatic "GDInstructionOperands" "compare_3" #[(<- JR.call (<- JR.getInherited this "GDInstruction" "state") "stick_3" #[(JR.toI (<- JR.call this "n_1" #[(JV.int 3)])), (<- JR.call this "s_1" #[(JV.int 4)]), (JV.bool false)]), (<- JR.call this "p_1" #[(JV.int 1)]), (<- JR.call this "n_1" #[(JV.int 2)])]))
            if jfall8 || JR.caseOf jsw8 #[(JV.str "Gamepads::IsButtonJustPressed")] then
                jfall8 := true
                return (<- JR.ne (<- JR.getField this "inverted") (<- JR.call (<- JR.getInherited this "GDInstruction" "state") "gamepadJustPressed_2" #[(JR.toI (<- JR.call this "n_1" #[(JV.int 1)])), (<- JR.call this "s_1" #[(JV.int 2)])]))
            if jfall8 || JR.caseOf jsw8 #[(JV.str "Gamepads::C_any_button_released")] then
                jfall8 := true
                return (<- JR.ne (<- JR.getField this "inverted") (<- JR.call (<- JR.getInherited this "GDInstruction" "state") "anyGamepadButtonReleased_1" #[(JR.toI (<- JR.call this "n_1" #[(JV.int 1)]))]))
            if jfall8 || JR.caseOf jsw8 #[(JV.str "SpriteMultitouchJoystick::HasTouchStartedOnScreenSide")] then
                jfall8 := true
                return (<- JR.ne (<- JR.getField this "inverted") (<- JR.call (<- JR.getInherited this "GDInstruction" "state") "touchBeganOnSide_2" #[(<- JR.call (JV.str "Left") "equalsIgnoreCase_1" #[(<- JR.call this "s_1" #[(JV.int 2)])]), (<- JR.call (<- JR.getInherited this "GDInstruction" "util") "SceneWindowWidth_0" #[])]))
            if jfall8 || JR.caseOf jsw8 #[(JV.str "Player::IsSteppingOnFloor")] then
                jfall8 := true
                if true then
                    let mut l_end : JV := (JR.asI (<- JR.sub (<- JR.alen (<- JR.getField this "parameters")) (JV.int 1)))
                    let mut l_animationIndex : JV := (JR.asI (<- JR.callStatic "Integer" "parseInt_1" #[(<- JR.call this "p_1" #[l_end])]))
                    let _ := (<- JR.callInherited this "GDInstruction" "collect_2" #[(<- JR.call this "p_1" #[(JV.int 1)]), (<- JR.getInherited this "GDInstruction" "selection")])
                    for jeach36 in (<- JR.elements (<- JR.getInherited this "GDInstruction" "selection")) do
                        let mut l_player : JV := jeach36
                        if JR.truth (<- JR.cor (JR.not (<- JR.call (<- JR.getField (<- JR.getInherited this "GDInstruction" "state") "platforms") "grounded_1" #[l_player])) (do pure (JR.not (<- JR.call (<- JR.call this "p_1" #[l_animationIndex]) "equals_1" #[(<- JR.call (<- JR.getField l_player "gdObject") "getAnimationFromIndex_1" #[(<- JR.getField (<- JR.getField l_player "gdObject") "animation")])])))) then
                            continue
                        let mut l_frame : JV := (JR.asI (<- JR.call (<- JR.call l_player "getIndexedAnimationInterface_0" #[]) "getFrame_0" #[]))
                        if true then
                            let mut l_i : JV := (JR.asI (<- JR.add l_animationIndex (JV.int 1)))
                            repeat
                                if !(JR.truth (<- JR.lt l_i l_end)) then break
                                if JR.truth (<- JR.eq l_frame (<- JR.callStatic "Integer" "parseInt_1" #[(<- JR.call this "p_1" #[l_i])])) then
                                    return (JR.not (<- JR.getField this "inverted"))
                                l_i := (JR.inc l_i)
                                pure ()
                            pure ()
                        pure ()
                    return (<- JR.getField this "inverted")
                pure ()
            if jfall8 || JR.caseOf jsw8 #[(JV.str "MousePointerLock::RequestPointerLock")] then
                jfall8 := true
                let _ := (<- JR.call (<- JR.getField (<- JR.getInherited this "GDInstruction" "state") "relativePointer") "request_2" #[(<- JR.call (<- JR.getInherited this "GDInstruction" "util") "MouseX_0" #[]), (<- JR.call (<- JR.getInherited this "GDInstruction" "util") "MouseY_0" #[])])
                return (JV.bool true)
            if jfall8 || JR.caseOf jsw8 #[(JV.str "MousePointerLock::ExitPointerLock")] then
                jfall8 := true
                let _ := (<- JR.call (<- JR.getField (<- JR.getInherited this "GDInstruction" "state") "relativePointer") "exit_0" #[])
                return (JV.bool true)
            if jfall8 || JR.caseOf jsw8 #[(JV.str "MousePointerLock::isPointerActuallyLocked")] then
                jfall8 := true
                return (<- JR.getField this "inverted")
            if jfall8 || JR.caseOf jsw8 #[(JV.str "MousePointerLock::isPointerLockUnavailable")] then
                jfall8 := true
                return (JR.not (<- JR.getField this "inverted"))
            if jfall8 || JR.caseOf jsw8 #[(JV.str "MousePointerLock::isPointerLocked")] then
                jfall8 := true
                pure ()
            if jfall8 || JR.caseOf jsw8 #[(JV.str "MousePointerLock::isEmulatingPointerLock")] then
                jfall8 := true
                return (<- JR.ne (<- JR.getField this "inverted") (<- JR.call (<- JR.getField (<- JR.getInherited this "GDInstruction" "state") "relativePointer") "active_0" #[]))
            if jfall8 || JR.caseOf jsw8 #[(JV.str "MousePointerLock::IsMoving")] then
                jfall8 := true
                let _ := (<- JR.call (<- JR.getField (<- JR.getInherited this "GDInstruction" "state") "relativePointer") "hover_2" #[(<- JR.call (<- JR.getInherited this "GDInstruction" "util") "MouseX_0" #[]), (<- JR.call (<- JR.getInherited this "GDInstruction" "util") "MouseY_0" #[])])
                return (<- JR.ne (<- JR.getField this "inverted") ((<- JR.cor (<- JR.ne (<- JR.getField (<- JR.getField (<- JR.getInherited this "GDInstruction" "state") "relativePointer") "dx") (JV.double 0.0)) (do pure (<- JR.ne (<- JR.getField (<- JR.getField (<- JR.getInherited this "GDInstruction" "state") "relativePointer") "dy") (JV.double 0.0))))))
            if jfall8 || JR.caseOf jsw8 #[(JV.str "MousePointerLock::MovementX")] then
                jfall8 := true
                pure ()
            if jfall8 || JR.caseOf jsw8 #[(JV.str "MousePointerLock::MovementY")] then
                jfall8 := true
                let _ := (<- JR.call (<- JR.getField (<- JR.getInherited this "GDInstruction" "state") "relativePointer") "hover_2" #[(<- JR.call (<- JR.getInherited this "GDInstruction" "util") "MouseX_0" #[]), (<- JR.call (<- JR.getInherited this "GDInstruction" "util") "MouseY_0" #[])])
                return (<- JR.ne (<- JR.getField this "inverted") (<- JR.call this "matches_2" #[(<- JR.cond (<- JR.call (<- JR.getField this "type") "endsWith_1" #[(JV.str "MovementX")]) (do pure (<- JR.getField (<- JR.getField (<- JR.getInherited this "GDInstruction" "state") "relativePointer") "dx")) (do pure (<- JR.getField (<- JR.getField (<- JR.getInherited this "GDInstruction" "state") "relativePointer") "dy"))), (JV.int 1)]))
            if jfall8 || JR.caseOf jsw8 #[(JV.str "MousePointerLock::TouchSpeedFactor")] then
                jfall8 := true
                return (<- JR.ne (<- JR.getField this "inverted") (<- JR.call this "matches_2" #[(<- JR.getField (<- JR.getField (<- JR.getInherited this "GDInstruction" "state") "relativePointer") "touchSpeed"), (JV.int 1)]))
            if jfall8 || JR.caseOf jsw8 #[(JV.str "MousePointerLock::SetMovementX")] then
                jfall8 := true
                JR.setField (<- JR.getField (<- JR.getInherited this "GDInstruction" "state") "relativePointer") "dx" (JR.asD (<- JR.call this "adjusted_2" #[(<- JR.getField (<- JR.getField (<- JR.getInherited this "GDInstruction" "state") "relativePointer") "dx"), (JV.int 1)]))
                return (JV.bool true)
            if jfall8 || JR.caseOf jsw8 #[(JV.str "MousePointerLock::SetMovementY")] then
                jfall8 := true
                JR.setField (<- JR.getField (<- JR.getInherited this "GDInstruction" "state") "relativePointer") "dy" (JR.asD (<- JR.call this "adjusted_2" #[(<- JR.getField (<- JR.getField (<- JR.getInherited this "GDInstruction" "state") "relativePointer") "dy"), (JV.int 1)]))
                return (JV.bool true)
            if jfall8 || JR.caseOf jsw8 #[(JV.str "MousePointerLock::SetTouchSpeedFactor")] then
                jfall8 := true
                JR.setField (<- JR.getField (<- JR.getInherited this "GDInstruction" "state") "relativePointer") "touchSpeed" (JR.asD (<- JR.call this "adjusted_2" #[(<- JR.getField (<- JR.getField (<- JR.getInherited this "GDInstruction" "state") "relativePointer") "touchSpeed"), (JV.int 1)]))
                return (JV.bool true)
            if jfall8 || JR.caseOf jsw8 #[(JV.str "CursorMovement::CursorIsMoving")] then
                jfall8 := true
                return (<- JR.ne (<- JR.getField this "inverted") (<- JR.call (<- JR.getInherited this "GDInstruction" "state") "cursorMoving_2" #[(<- JR.call (<- JR.getInherited this "GDInstruction" "util") "MouseX_0" #[]), (<- JR.call (<- JR.getInherited this "GDInstruction" "util") "MouseY_0" #[])]))
            if jfall8 || JR.caseOf jsw8 #[(JV.str "CursorMovement::CursorStayStill")] then
                jfall8 := true
                return (<- JR.ne (<- JR.getField this "inverted") (<- JR.call (<- JR.getInherited this "GDInstruction" "state") "cursorStill_3" #[(<- JR.call (<- JR.getInherited this "GDInstruction" "util") "MouseX_0" #[]), (<- JR.call (<- JR.getInherited this "GDInstruction" "util") "MouseY_0" #[]), (<- JR.call this "n_1" #[(JV.int 1)])]))
            if jfall8 || JR.caseOf jsw8 #[(JV.str "Gamepads::C_Controller_X_is_connected")] then
                jfall8 := true
                return (<- JR.ne (<- JR.getField this "inverted") (JR.not (<- JR.call (<- JR.call (<- JR.getInherited this "GDInstruction" "state") "gamepadType_1" #[(JR.toI (<- JR.call this "n_1" #[(JV.int 1)]))]) "isEmpty_0" #[])))
            if jfall8 || JR.caseOf jsw8 #[(JV.str "Gamepads::C_Controller_type")] then
                jfall8 := true
                if true then
                    let mut l_controllerPlayer : JV := (JR.asD (<- JR.call this "n_1" #[(JV.int 1)]))
                    let mut l_controllerType : JV := (<- JR.call this "s_1" #[(JV.int 2)])
                    if JR.truth (<- JR.cor (<- JR.cor (<- JR.cor (<- JR.lt l_controllerPlayer (JV.double 1.0)) (do pure (<- JR.gt l_controllerPlayer (JV.double 5.0)))) (do pure (<- JR.ne l_controllerPlayer (JR.toD (JR.toI l_controllerPlayer))))) (do pure (<- JR.call l_controllerType "isEmpty_0" #[]))) then
                        return (<- JR.getField this "inverted")
                    let mut l_controllerName : JV := (<- JR.call (<- JR.getInherited this "GDInstruction" "state") "gamepadType_1" #[(JR.toI l_controllerPlayer)])
                    let mut l_length : JV := (JR.asI (<- JR.call l_controllerType "length_0" #[]))
                    if true then
                        let mut l_offset : JV := (JR.asI (JV.int 0))
                        repeat
                            if !(JR.truth (<- JR.le l_offset (<- JR.sub (<- JR.call l_controllerName "length_0" #[]) l_length))) then break
                            if JR.truth (<- JR.call l_controllerName "regionMatches_5" #[(JV.bool true), l_offset, l_controllerType, (JV.int 0), l_length]) then
                                return (JR.not (<- JR.getField this "inverted"))
                            l_offset := (JR.inc l_offset)
                            pure ()
                        pure ()
                    return (<- JR.getField this "inverted")
                pure ()
            if jfall8 || JR.caseOf jsw8 #[(JV.str "Gamepads::C_Axis_pushed")] then
                jfall8 := true
                pure ()
            if jfall8 || JR.caseOf jsw8 #[(JV.str "SpriteMultitouchJoystick::IsDirectionPushed4Way")] then
                jfall8 := true
                return (<- JR.ne (<- JR.getField this "inverted") (<- JR.call (<- JR.getInherited this "GDInstruction" "state") "held_1" #[(<- JR.call this "s_1" #[(JV.int 3)])]))
            if jfall8 || JR.caseOf jsw8 #[(JV.str "Gamepads::C_Button_pressed")] then
                jfall8 := true
                if JR.truth (<- JR.gt (<- JR.call (<- JR.getInherited this "GDInstruction" "state") "gamepadCount_0" #[]) (JV.int 0)) then
                    return (<- JR.ne (<- JR.getField this "inverted") (<- JR.call (<- JR.getInherited this "GDInstruction" "state") "buttonHeld_2" #[(JR.toI (<- JR.call this "n_1" #[(JV.int 1)])), (<- JR.call this "s_1" #[(JV.int 2)])]))
                return (<- JR.ne (<- JR.getField this "inverted") (<- JR.call (<- JR.getInherited this "GDInstruction" "state") "held_1" #[(<- JR.call this "s_1" #[(JV.int 2)])]))
            if jfall8 || JR.caseOf jsw8 #[(JV.str "SpriteMultitouchJoystick::IsButtonPressed")] then
                jfall8 := true
                return (<- JR.ne (<- JR.getField this "inverted") (<- JR.call (<- JR.getInherited this "GDInstruction" "state") "held_1" #[(<- JR.call this "s_1" #[(JV.int 2)])]))
            if jfall8 || JR.caseOf jsw8 #[(JV.str "BackButton::onBackButtonPressed")] then
                jfall8 := true
                return (<- JR.ne (<- JR.getField this "inverted") (<- JR.call (<- JR.getInherited this "GDInstruction" "state") "justPressed_1" #[(JV.str "Escape")]))
            if jfall8 || JR.caseOf jsw8 #[(JV.str "KeyFromTextPressed")] then
                jfall8 := true
                pure ()
            if jfall8 || JR.caseOf jsw8 #[(JV.str "KeyPressed")] then
                jfall8 := true
                return (<- JR.ne (<- JR.getField this "inverted") (<- JR.call (<- JR.getInherited this "GDInstruction" "state") "held_1" #[(<- JR.call this "s_1" #[(JV.int 1)])]))
            if jfall8 || JR.caseOf jsw8 #[(JV.str "DeviceVibration::StartVibration")] then
                jfall8 := true
                let _ := (<- JR.call (<- JR.getField (<- JR.getInherited this "GDInstruction" "state") "vibration") "start_1" #[(JR.toI (<- JR.call this "n_1" #[(JV.int 0)]))])
                return (JV.bool true)
            if jfall8 || JR.caseOf jsw8 #[(JV.str "DeviceVibration::StartVibrationPattern")] then
                jfall8 := true
                let _ := (<- JR.call (<- JR.getField (<- JR.getInherited this "GDInstruction" "state") "vibration") "startPattern_1" #[(<- JR.call this "s_1" #[(JV.int 0)])])
                return (JV.bool true)
            if jfall8 || JR.caseOf jsw8 #[(JV.str "SaveState::SetVariableSaveConfiguration")] then
                jfall8 := true
                let _ := (<- JR.call (<- JR.getField (<- JR.getInherited this "GDInstruction" "state") "saves") "configure_3" #[(<- JR.call this "p_1" #[(JV.int 1)]), (<- JR.cor (<- JR.call (JV.str "yes") "equalsIgnoreCase_1" #[(<- JR.call this "p_1" #[(JV.int 2)])]) (do pure (<- JR.callStatic "Boolean" "parseBoolean_1" #[(<- JR.call this "p_1" #[(JV.int 2)])]))), (<- JR.call this "s_1" #[(JV.int 3)])])
                return (JV.bool true)
            if jfall8 || JR.caseOf jsw8 #[(JV.str "SaveState::SaveJustSucceeded")] then
                jfall8 := true
                pure ()
            if jfall8 || JR.caseOf jsw8 #[(JV.str "SaveState::SaveJustFailed")] then
                jfall8 := true
                pure ()
            if jfall8 || JR.caseOf jsw8 #[(JV.str "SaveState::LoadJustSucceeded")] then
                jfall8 := true
                pure ()
            if jfall8 || JR.caseOf jsw8 #[(JV.str "SaveState::LoadJustFailed")] then
                jfall8 := true
                return (<- JR.ne (<- JR.getField this "inverted") (<- JR.call (<- JR.getField (<- JR.getInherited this "GDInstruction" "state") "saves") "completed_3" #[(<- JR.call (<- JR.getField this "type") "startsWith_1" #[(JV.str "SaveState::Save")]), (<- JR.call (<- JR.getField this "type") "endsWith_1" #[(JV.str "Succeeded")]), (<- JR.call (<- JR.getInherited this "GDInstruction" "state") "frameIndex_0" #[])]))
            if jfall8 || JR.caseOf jsw8 #[(JV.str "SaveState::TimeSinceLastSave")] then
                jfall8 := true
                pure ()
            if jfall8 || JR.caseOf jsw8 #[(JV.str "SaveState::TimeSinceLastLoad")] then
                jfall8 := true
                return (<- JR.ne (<- JR.getField this "inverted") (<- JR.call this "matches_2" #[(<- JR.call (<- JR.getField (<- JR.getInherited this "GDInstruction" "state") "saves") "elapsed_2" #[(<- JR.call (<- JR.getField this "type") "endsWith_1" #[(JV.str "Save")]), (<- JR.call (<- JR.getInherited this "GDInstruction" "state") "sceneTime_0" #[])]), (JV.int 1)]))
            if jfall8 || JR.caseOf jsw8 #[(JV.str "DeviceSensors::ActivateOrientationListener")] then
                jfall8 := true
                let _ := (<- JR.call (<- JR.getInherited this "GDInstruction" "state") "listenForOrientation_1" #[(JV.bool true)])
                return (JV.bool true)
            if jfall8 || JR.caseOf jsw8 #[(JV.str "DeviceSensors::DeactivateOrientationListener")] then
                jfall8 := true
                let _ := (<- JR.call (<- JR.getInherited this "GDInstruction" "state") "listenForOrientation_1" #[(JV.bool false)])
                return (JV.bool true)
            if jfall8 || JR.caseOf jsw8 #[(JV.str "DeviceSensors::OrientationSensorActive")] then
                jfall8 := true
                return (<- JR.ne (<- JR.getField this "inverted") (<- JR.call (<- JR.getInherited this "GDInstruction" "state") "orientationActive_0" #[]))
            if jfall8 || JR.caseOf jsw8 #[(JV.str "DeviceVibration::StopVibration")] then
                jfall8 := true
                let _ := (<- JR.call (<- JR.getField (<- JR.getInherited this "GDInstruction" "state") "vibration") "stop_0" #[])
                return (JV.bool true)
            if jfall8 || JR.caseOf jsw8 #[(JV.str "ResetTimer")] then
                jfall8 := true
                let _ := (<- JR.call (<- JR.getInherited this "GDInstruction" "state") "resetTimer_1" #[(<- JR.call this "s_1" #[(JV.int 1)])])
                return (JV.bool true)
            if jfall8 || JR.caseOf jsw8 #[(JV.str "NoCollisionPoint")] then
                jfall8 := true
                pure ()
            if jfall8 || JR.caseOf jsw8 #[(JV.str "AnyCollisionPoint")] then
                jfall8 := true
                if true then
                    let mut l_requireHit : JV := (<- JR.call (<- JR.getField this "type") "equals_1" #[(JV.str "AnyCollisionPoint")])
                    let mut l_pointX : JV := (JR.asD (<- JR.call this "n_1" #[(JV.int 1)]))
                    let mut l_pointY : JV := (JR.asD (<- JR.call this "n_1" #[(JV.int 2)]))
                    let _ := (<- JR.callInherited this "GDInstruction" "collect_2" #[l_name, (<- JR.getInherited this "GDInstruction" "selection")])
                    for jeach37 in (<- JR.elements (<- JR.getInherited this "GDInstruction" "selection")) do
                        let mut l_candidate : JV := jeach37
                        if JR.truth (<- JR.cand (JR.not (<- JR.call l_candidate "isDestroyed_0" #[])) (do pure (<- JR.call (<- JR.getField (<- JR.getInherited this "GDInstruction" "state") "platforms") "contains_3" #[l_candidate, (JR.toI (<- JR.callStatic "Math" "round_1" #[(<- JR.add l_pointX (<- JR.mul (<- JR.getField this "originX") (<- JR.callStatic "Math" "abs_1" #[(<- JR.getField (<- JR.getField l_candidate "gdObject") "scaleX")])))])), (JR.toI (<- JR.callStatic "Math" "round_1" #[(<- JR.add l_pointY (<- JR.mul (<- JR.getField this "originY") (<- JR.callStatic "Math" "abs_1" #[(<- JR.getField (<- JR.getField l_candidate "gdObject") "scaleY")])))]))]))) then
                            return (<- JR.ne (<- JR.getField this "inverted") l_requireHit)
                        pure ()
                    return (<- JR.eq (<- JR.getField this "inverted") l_requireHit)
                pure ()
            if jfall8 || JR.caseOf jsw8 #[(JV.str "NoCursorOnVisibleObject")] then
                jfall8 := true
                pure ()
            if jfall8 || JR.caseOf jsw8 #[(JV.str "NoCursorOnObject")] then
                jfall8 := true
                pure ()
            if jfall8 || JR.caseOf jsw8 #[(JV.str "CursorOnAny")] then
                jfall8 := true
                l_matchRequired := (<- JR.call (<- JR.getField this "type") "equals_1" #[(JV.str "CursorOnAny")])
                l_visibleOnly := (<- JR.call (<- JR.getField this "type") "equals_1" #[(JV.str "NoCursorOnVisibleObject")])
                let _ := (<- JR.callInherited this "GDInstruction" "collect_2" #[l_name, (<- JR.getInherited this "GDInstruction" "selection")])
                for jeach38 in (<- JR.elements (<- JR.getInherited this "GDInstruction" "selection")) do
                    let mut l_candidate : JV := jeach38
                    if JR.truth (<- JR.cand l_visibleOnly (do pure (JR.not (<- JR.call l_candidate "isVisible_0" #[])))) then
                        continue
                    if JR.truth (<- JR.cand (JR.not (<- JR.call l_candidate "isDestroyed_0" #[])) (do pure (<- JR.call (<- JR.getInherited this "GDInstruction" "state") "overPointer_3" #[l_candidate, (<- JR.call (<- JR.getInherited this "GDInstruction" "util") "MouseX_0" #[]), (<- JR.call (<- JR.getInherited this "GDInstruction" "util") "MouseY_0" #[])]))) then
                        return (<- JR.ne (<- JR.getField this "inverted") l_matchRequired)
                    pure ()
                return (<- JR.eq (<- JR.getField this "inverted") l_matchRequired)
            if jfall8 || JR.caseOf jsw8 #[(JV.str "NoJoystickPressed")] then
                jfall8 := true
                pure ()
            if jfall8 || JR.caseOf jsw8 #[(JV.str "SpriteMultitouchJoystick::SpriteMultitouchJoystick::IsPressed")] then
                jfall8 := true
                let _ := (<- JR.callInherited this "GDInstruction" "collect_2" #[l_name, (<- JR.getInherited this "GDInstruction" "selection")])
                l_joystickPressed := (JV.bool false)
                for jeach39 in (<- JR.elements (<- JR.getInherited this "GDInstruction" "selection")) do
                    let mut l_joystick : JV := jeach39
                    if JR.truth (<- JR.call (<- JR.getInherited this "GDInstruction" "state") "pressing_1" #[l_joystick]) then
                        l_joystickPressed := (JV.bool true)
                        break
                    pure ()
                return (<- JR.ne (<- JR.getField this "inverted") ((<- JR.cond (<- JR.call (JV.str "NoJoystickPressed") "equals_1" #[(<- JR.getField this "type")]) (do pure (JR.not l_joystickPressed)) (do pure l_joystickPressed))))
            if jfall8 || JR.caseOf jsw8 #[(JV.str "MouseButtonFromTextPressed")] then
                jfall8 := true
                pure ()
            if jfall8 || JR.caseOf jsw8 #[(JV.str "SourisBouton")] then
                jfall8 := true
                pure ()
            if jfall8 || JR.caseOf jsw8 #[(JV.str "MouseButtonPressed")] then
                jfall8 := true
                return (<- JR.ne (<- JR.getField this "inverted") (<- JR.call (<- JR.getInherited this "GDInstruction" "state") "pointerDown_1" #[(<- JR.call this "s_1" #[(JV.int 1)])]))
            if jfall8 || JR.caseOf jsw8 #[(JV.str "SwipeGesture::EnableSwipeDetection")] then
                jfall8 := true
                JR.setField (<- JR.getField (<- JR.getInherited this "GDInstruction" "state") "swipe") "enabled" (<- JR.callStatic "Boolean" "parseBoolean_1" #[(<- JR.call this "p_1" #[(JV.int 1)])])
                if JR.truth (JR.not (<- JR.getField (<- JR.getField (<- JR.getInherited this "GDInstruction" "state") "swipe") "enabled")) then
                    JR.setField (<- JR.getField (<- JR.getInherited this "GDInstruction" "state") "swipe") "active" (JV.bool false)
                    pure ()
                return (JV.bool true)
            if jfall8 || JR.caseOf jsw8 #[(JV.str "SwipeGesture::SetLayer")] then
                jfall8 := true
                JR.setField (<- JR.getField (<- JR.getInherited this "GDInstruction" "state") "swipe") "layer" (<- JR.call this "s_1" #[(JV.int 2)])
                return (JV.bool true)
            if jfall8 || JR.caseOf jsw8 #[(JV.str "SwipeGesture::DrawSwipe")] then
                jfall8 := true
                let _ := (<- JR.callInherited this "GDInstruction" "collect_2" #[(<- JR.call this "p_1" #[(JV.int 1)]), (<- JR.getInherited this "GDInstruction" "selection")])
                if JR.truth (<- JR.getField (<- JR.getField (<- JR.getInherited this "GDInstruction" "state") "swipe") "active") then
                    for jeach40 in (<- JR.elements (<- JR.getInherited this "GDInstruction" "selection")) do
                        let mut l_painter : JV := jeach40
                        if JR.truth (<- JR.instanceOf (<- JR.getField l_painter "primitiveDrawing") "GDPrimitiveDrawing") then
                            let mut l_swipe : JV := (<- JR.getField (<- JR.getInherited this "GDInstruction" "state") "swipe")
                            let _ := (<- JR.call ((<- JR.getField l_painter "primitiveDrawing")) "draw_6" #[(JV.bool false), (<- JR.sub (<- JR.getField l_swipe "x") (<- JR.call l_painter "getXP_0" #[])), (<- JR.sub (<- JR.getField l_swipe "y") (<- JR.call l_painter "getYP_0" #[])), (<- JR.sub (<- JR.getField l_swipe "lastX") (<- JR.call l_painter "getXP_0" #[])), (<- JR.sub (<- JR.getField l_swipe "lastY") (<- JR.call l_painter "getYP_0" #[])), (JR.toI (<- JR.call this "n_1" #[(JV.int 2)]))])
                            pure ()
                        pure ()
                    pure ()
                return (JV.bool true)
            if jfall8 || JR.caseOf jsw8 #[(JV.str "SwipeGesture::IsSwipeInProgress")] then
                jfall8 := true
                return (<- JR.ne (<- JR.getField this "inverted") (<- JR.getField (<- JR.getField (<- JR.getInherited this "GDInstruction" "state") "swipe") "active"))
            if jfall8 || JR.caseOf jsw8 #[(JV.str "SwipeGesture::HasSwipeJustEnded")] then
                jfall8 := true
                return (<- JR.ne (<- JR.getField this "inverted") ((<- JR.eq (<- JR.call (<- JR.getInherited this "GDInstruction" "state") "frameIndex_0" #[]) (<- JR.getField (<- JR.getField (<- JR.getInherited this "GDInstruction" "state") "swipe") "endFrame"))))
            if jfall8 || JR.caseOf jsw8 #[(JV.str "SwipeGesture::SwipeDirection_4way")] then
                jfall8 := true
                return (<- JR.ne (<- JR.getField this "inverted") (<- JR.call (<- JR.getField (<- JR.getInherited this "GDInstruction" "state") "swipe") "direction_1" #[(<- JR.call this "s_1" #[(JV.int 1)])]))
            if jfall8 || JR.caseOf jsw8 #[(JV.str "SwipeGesture::Distance")] then
                jfall8 := true
                pure ()
            if jfall8 || JR.caseOf jsw8 #[(JV.str "SwipeGesture::Duration")] then
                jfall8 := true
                return (<- JR.ne (<- JR.getField this "inverted") (<- JR.call this "matches_2" #[(<- JR.call (<- JR.getField (<- JR.getInherited this "GDInstruction" "state") "swipe") "value_2" #[(<- JR.getField this "type"), (<- JR.call (<- JR.getInherited this "GDInstruction" "state") "sceneTime_0" #[])]), (JV.int 1)]))
            if jfall8 || JR.caseOf jsw8 #[(JV.str "AnyKeyPressed")] then
                jfall8 := true
                return (<- JR.ne (<- JR.getField this "inverted") (<- JR.call (<- JR.getInherited this "GDInstruction" "state") "anyKeyPressed_0" #[]))
            if jfall8 || JR.caseOf jsw8 #[(JV.str "NbObjet")] then
                jfall8 := true
                return (<- JR.ne (<- JR.getField this "inverted") (<- JR.call this "matches_2" #[(<- JR.callInherited this "GDInstruction" "countInstances_2" #[l_name, (<- JR.gt (<- JR.alen (<- JR.getInherited this "GDInstruction" "instanceFilters")) (JV.int 0))]), (JV.int 1)]))
            if jfall8 || JR.caseOf jsw8 #[(JV.str "KeyReleased")] then
                jfall8 := true
                return (<- JR.ne (<- JR.getField this "inverted") (<- JR.call (<- JR.getInherited this "GDInstruction" "state") "justReleased_1" #[(<- JR.call this "s_1" #[(JV.int 1)])]))
            if jfall8 || JR.caseOf jsw8 #[(JV.str "MouseButtonReleased")] then
                jfall8 := true
                return (<- JR.ne (<- JR.getField this "inverted") (<- JR.call (<- JR.getInherited this "GDInstruction" "state") "pointerReleased_1" #[(<- JR.call this "s_1" #[(JV.int 1)])]))
            if jfall8 || JR.caseOf jsw8 #[(JV.str "Physics2::GravityY")] then
                jfall8 := true
                let _ := (<- JR.call (<- JR.call (<- JR.getInherited this "GDInstruction" "state") "physics_0" #[]) "changeGravityY_1" #[this])
                return (JV.bool true)
            if jfall8 || JR.caseOf jsw8 #[(JV.str "Physics2::PrismaticJointLimitsEnabled")] then
                jfall8 := true
                pure ()
            if jfall8 || JR.caseOf jsw8 #[(JV.str "Physics2::PrismaticJointMotorEnabled")] then
                jfall8 := true
                pure ()
            if jfall8 || JR.caseOf jsw8 #[(JV.str "Physics2::RevoluteJointLimitsEnabled")] then
                jfall8 := true
                pure ()
            if jfall8 || JR.caseOf jsw8 #[(JV.str "Physics2::RevoluteJointMotorEnabled")] then
                jfall8 := true
                pure ()
            if jfall8 || JR.caseOf jsw8 #[(JV.str "Physics2::WheelJointMotorEnabled")] then
                jfall8 := true
                return (<- JR.ne (<- JR.getField this "inverted") ((<- JR.ne (<- JR.call (<- JR.call (<- JR.getInherited this "GDInstruction" "state") "physics_0" #[]) "jointValue_2" #[(<- JR.call (<- JR.getField this "type") "substring_1" #[(<- JR.call (JV.str "Physics2::") "length_0" #[])]), (JR.toI (<- JR.call this "n_1" #[(JV.int 2)]))]) (JV.double 0.0))))
            if jfall8 || JR.caseOf jsw8 #[(JV.str "Physics2::DistanceJointDampingRatio")] then
                jfall8 := true
                pure ()
            if jfall8 || JR.caseOf jsw8 #[(JV.str "Physics2::DistanceJointFrequency")] then
                jfall8 := true
                pure ()
            if jfall8 || JR.caseOf jsw8 #[(JV.str "Physics2::DistanceJointLength")] then
                jfall8 := true
                pure ()
            if jfall8 || JR.caseOf jsw8 #[(JV.str "Physics2::EnablePrismaticJointLimits")] then
                jfall8 := true
                pure ()
            if jfall8 || JR.caseOf jsw8 #[(JV.str "Physics2::EnablePrismaticJointMotor")] then
                jfall8 := true
                pure ()
            if jfall8 || JR.caseOf jsw8 #[(JV.str "Physics2::EnableRevoluteJointMotor")] then
                jfall8 := true
                pure ()
            if jfall8 || JR.caseOf jsw8 #[(JV.str "Physics2::EnableWheelJointMotor")] then
                jfall8 := true
                pure ()
            if jfall8 || JR.caseOf jsw8 #[(JV.str "Physics2::FrictionJointMaxForce")] then
                jfall8 := true
                pure ()
            if jfall8 || JR.caseOf jsw8 #[(JV.str "Physics2::FrictionJointMaxTorque")] then
                jfall8 := true
                pure ()
            if jfall8 || JR.caseOf jsw8 #[(JV.str "Physics2::GearJointRatio")] then
                jfall8 := true
                pure ()
            if jfall8 || JR.caseOf jsw8 #[(JV.str "Physics2::MotorJointAngularOffset")] then
                jfall8 := true
                pure ()
            if jfall8 || JR.caseOf jsw8 #[(JV.str "Physics2::MotorJointCorrectionFactor")] then
                jfall8 := true
                pure ()
            if jfall8 || JR.caseOf jsw8 #[(JV.str "Physics2::MotorJointMaxForce")] then
                jfall8 := true
                pure ()
            if jfall8 || JR.caseOf jsw8 #[(JV.str "Physics2::MotorJointMaxTorque")] then
                jfall8 := true
                pure ()
            if jfall8 || JR.caseOf jsw8 #[(JV.str "Physics2::MotorJointOffset")] then
                jfall8 := true
                pure ()
            if jfall8 || JR.caseOf jsw8 #[(JV.str "Physics2::MouseJointDampingRatio")] then
                jfall8 := true
                pure ()
            if jfall8 || JR.caseOf jsw8 #[(JV.str "Physics2::MouseJointFrequency")] then
                jfall8 := true
                pure ()
            if jfall8 || JR.caseOf jsw8 #[(JV.str "Physics2::MouseJointMaxForce")] then
                jfall8 := true
                pure ()
            if jfall8 || JR.caseOf jsw8 #[(JV.str "Physics2::PrismaticJointLimits")] then
                jfall8 := true
                pure ()
            if jfall8 || JR.caseOf jsw8 #[(JV.str "Physics2::PrismaticJointMaxMotorForce")] then
                jfall8 := true
                pure ()
            if jfall8 || JR.caseOf jsw8 #[(JV.str "Physics2::PrismaticJointMotorSpeed")] then
                jfall8 := true
                pure ()
            if jfall8 || JR.caseOf jsw8 #[(JV.str "Physics2::RevoluteJointLimits")] then
                jfall8 := true
                pure ()
            if jfall8 || JR.caseOf jsw8 #[(JV.str "Physics2::RevoluteJointMaxMotorTorque")] then
                jfall8 := true
                pure ()
            if jfall8 || JR.caseOf jsw8 #[(JV.str "Physics2::RopeJointMaxLength")] then
                jfall8 := true
                pure ()
            if jfall8 || JR.caseOf jsw8 #[(JV.str "Physics2::WeldJointDampingRatio")] then
                jfall8 := true
                pure ()
            if jfall8 || JR.caseOf jsw8 #[(JV.str "Physics2::WeldJointFrequency")] then
                jfall8 := true
                pure ()
            if jfall8 || JR.caseOf jsw8 #[(JV.str "Physics2::WheelJointDampingRatio")] then
                jfall8 := true
                pure ()
            if jfall8 || JR.caseOf jsw8 #[(JV.str "Physics2::WheelJointFrequency")] then
                jfall8 := true
                pure ()
            if jfall8 || JR.caseOf jsw8 #[(JV.str "Physics2::RevoluteJointMotorSpeed")] then
                jfall8 := true
                pure ()
            if jfall8 || JR.caseOf jsw8 #[(JV.str "Physics2::EnableRevoluteJointLimits")] then
                jfall8 := true
                pure ()
            if jfall8 || JR.caseOf jsw8 #[(JV.str "Physics2::WheelJointMaxMotorTorque")] then
                jfall8 := true
                pure ()
            if jfall8 || JR.caseOf jsw8 #[(JV.str "Physics2::WheelJointMotorSpeed")] then
                jfall8 := true
                let _ := (<- JR.call (<- JR.call (<- JR.getInherited this "GDInstruction" "state") "physics_0" #[]) "adjustJoint_2" #[(<- JR.getField this "type"), this])
                return (JV.bool true)
            if jfall8 || JR.caseOf jsw8 #[(JV.str "Physics2::Gravity")] then
                jfall8 := true
                let _ := (<- JR.call (<- JR.call (<- JR.getInherited this "GDInstruction" "state") "physics_0" #[]) "gravity_2" #[(<- JR.call this "n_1" #[(JV.int 2)]), (<- JR.call this "n_1" #[(JV.int 3)])])
                return (JV.bool true)
            if jfall8 || JR.caseOf jsw8 #[(JV.str "Physics2::TimeScale")] then
                jfall8 := true
                let _ := (<- JR.call (<- JR.call (<- JR.getInherited this "GDInstruction" "state") "physics_0" #[]) "timeScale_1" #[(<- JR.call this "n_1" #[(JV.int 2)])])
                return (JV.bool true)
            if jfall8 || JR.caseOf jsw8 #[(JV.str "Physics2::JointReactionForce")] then
                jfall8 := true
                return (<- JR.ne (<- JR.getField this "inverted") (<- JR.call this "matches_2" #[(<- JR.call (<- JR.call (<- JR.getInherited this "GDInstruction" "state") "physics_0" #[]) "reactionForce_1" #[(JR.toI (<- JR.call this "n_1" #[(JV.int 2)]))]), (JV.int 3)]))
            if jfall8 || JR.caseOf jsw8 #[(JV.str "Physics2::MouseJointTarget")] then
                jfall8 := true
                let _ := (<- JR.call (<- JR.call (<- JR.getInherited this "GDInstruction" "state") "physics_0" #[]) "target_3" #[(JR.toI (<- JR.call this "n_1" #[(JV.int 2)])), (<- JR.call this "n_1" #[(JV.int 3)]), (<- JR.call this "n_1" #[(JV.int 4)])])
                return (JV.bool true)
            if jfall8 || JR.caseOf jsw8 #[(JV.str "Physics2::Remove joint")] then
                jfall8 := true
                let _ := (<- JR.call (<- JR.call (<- JR.getInherited this "GDInstruction" "state") "physics_0" #[]) "remove_1" #[(JR.toI (<- JR.call this "n_1" #[(JV.int 2)]))])
                return (JV.bool true)
            if jfall8 || JR.caseOf jsw8 #[(JV.str "HasAnyTouchOrMouseStarted")] then
                jfall8 := true
                pure ()
            if jfall8 || JR.caseOf jsw8 #[(JV.str "HasAnyTouchStarted")] then
                jfall8 := true
                return (<- JR.ne (<- JR.getField this "inverted") (<- JR.getField (<- JR.getInherited this "GDInstruction" "state") "touchStarted"))
            if jfall8 || JR.caseOf jsw8 #[(JV.str "KeyFromTextJustPressed")] then
                jfall8 := true
                return (<- JR.ne (<- JR.getField this "inverted") (<- JR.call (<- JR.getInherited this "GDInstruction" "state") "justPressed_1" #[(<- JR.call this "s_1" #[(JV.int 1)])]))
            if jfall8 || JR.caseOf jsw8 #[(JV.str "SetBooleanVariable")] then
                jfall8 := true
                if JR.truth (<- JR.call l_name "contains_1" #[(JV.str ".")]) then
                    let mut l_booleanOwner : JV := (<- JR.callInherited this "GDInstruction" "owner_1" #[l_name])
                    let mut l_current : JV := (<- JR.cand (<- JR.call (<- JR.getInherited this "GDInstruction" "variables") "has_2" #[l_booleanOwner, l_name]) (do pure (<- JR.call (JV.bool true) "equals_1" #[(<- JR.call (<- JR.getInherited this "GDInstruction" "variables") "get_2" #[l_booleanOwner, l_name])])))
                    let _ := (<- JR.call (<- JR.getInherited this "GDInstruction" "variables") "set_3" #[l_booleanOwner, l_name, (<- JR.cond (<- JR.call (JV.str "Toggle") "equals_1" #[(<- JR.call this "p_1" #[(JV.int 1)])]) (do pure (JR.not l_current)) (do pure (<- JR.callStatic "Boolean" "parseBoolean_1" #[(<- JR.call this "p_1" #[(JV.int 1)])])))])
                    return (JV.bool true)
                let _ := (<- JR.call (<- JR.getField (<- JR.getInherited this "GDInstruction" "state") "eventNumbers") "put_2" #[l_name, (<- JR.cond (<- JR.callStatic "Boolean" "parseBoolean_1" #[(<- JR.call this "p_1" #[(JV.int 1)])]) (do pure (JV.double 1.0)) (do pure (JV.double 0.0)))])
                return (JV.bool true)
            if jfall8 || JR.caseOf jsw8 #[(JV.str "BooleanVariable")] then
                jfall8 := true
                if JR.truth (<- JR.call l_name "contains_1" #[(JV.str ".")]) then
                    let mut l_booleanOwner : JV := (<- JR.callInherited this "GDInstruction" "owner_1" #[l_name])
                    let mut l_current : JV := (<- JR.cand (<- JR.call (<- JR.getInherited this "GDInstruction" "variables") "has_2" #[l_booleanOwner, l_name]) (do pure (<- JR.call (JV.bool true) "equals_1" #[(<- JR.call (<- JR.getInherited this "GDInstruction" "variables") "get_2" #[l_booleanOwner, l_name])])))
                    return (<- JR.ne (<- JR.getField this "inverted") ((<- JR.eq l_current (<- JR.callStatic "Boolean" "parseBoolean_1" #[(<- JR.call this "p_1" #[(JV.int 1)])]))))
                return (<- JR.ne (<- JR.getField this "inverted") ((<- JR.eq ((<- JR.ne (<- (do let jmap := (<- JR.getField (<- JR.getInherited this "GDInstruction" "state") "eventNumbers"); let ja : Array JV := #[l_name, (JV.double 0.0)]; if !(#["HashMap", "WeakHashMap", "Hashtable", "LinkedHashMap"].contains (<- JR.classNameOf jmap)) then JR.call jmap "getOrDefault_2" ja else do let jk := #[JR.arg ja 0]; let jv <- JR.call jmap "get_1" jk; if JR.truth (<- JR.eq jv JV.null) then (if JR.truth (<- JR.call jmap "containsKey_1" jk) then pure jv else pure (JR.arg ja 1)) else pure jv)) (JV.int 0))) (<- JR.callStatic "Boolean" "parseBoolean_1" #[(<- JR.call this "p_1" #[(JV.int 1)])]))))
            if jfall8 || JR.caseOf jsw8 #[(JV.str "VarGlobalTxt")] then
                jfall8 := true
                if true then
                    let mut l_variable : JV := (<- JR.callInherited this "GDInstruction" "structurePath_1" #[l_name])
                    let mut l_value : JV := (<- JR.cond (<- JR.call (<- JR.getInherited this "GDInstruction" "variables") "has_2" #[(<- JR.getInherited this "GDInstruction" "game"), l_variable]) (do pure (<- JR.callStatic "String" "valueOf_1" #[(<- JR.call (<- JR.getInherited this "GDInstruction" "variables") "get_2" #[(<- JR.getInherited this "GDInstruction" "game"), l_variable])])) (do pure (<- (do let jmap := (<- JR.getField (<- JR.getInherited this "GDInstruction" "game") "implicitStructureStrings"); let ja : Array JV := #[l_variable, (JV.str "")]; if !(#["HashMap", "WeakHashMap", "Hashtable", "LinkedHashMap"].contains (<- JR.classNameOf jmap)) then JR.call jmap "getOrDefault_2" ja else do let jk := #[JR.arg ja 0]; let jv <- JR.call jmap "get_1" jk; if JR.truth (<- JR.eq jv JV.null) then (if JR.truth (<- JR.call jmap "containsKey_1" jk) then pure jv else pure (JR.arg ja 1)) else pure jv))))
                    return (<- JR.ne (<- JR.getField this "inverted") (<- JR.callStatic "GDInstructionOperands" "compare_3" #[(<- JR.call l_value "compareTo_1" #[(<- JR.call this "s_1" #[(JV.int 2)])]), (<- JR.call this "p_1" #[(JV.int 1)]), (JV.int 0)]))
                pure ()
            if jfall8 || JR.caseOf jsw8 #[(JV.str "BuiltinCommonInstructions::CompareStrings")] then
                jfall8 := true
                if JR.truth (<- JR.cand (<- JR.call l_name "endsWith_1" #[(JV.str ".ObjectName()")]) (do pure (<- JR.call (<- JR.getInherited this "GDInstruction" "state") "hasPointerInput_0" #[]))) then
                    let _ := (<- JR.callInherited this "GDInstruction" "collect_2" #[(<- JR.call l_name "substring_2" #[(JV.int 0), (<- JR.sub (<- JR.call l_name "length_0" #[]) (<- JR.call (JV.str ".ObjectName()") "length_0" #[]))]), (<- JR.getInherited this "GDInstruction" "selection")])
                    for jeach41 in (<- JR.elements (<- JR.getInherited this "GDInstruction" "selection")) do
                        let mut l_candidate : JV := jeach41
                        if JR.truth (<- JR.cand ((<- JR.cor (<- JR.call (<- JR.getInherited this "GDInstruction" "state") "pressing_1" #[l_candidate]) (do pure (<- JR.call (<- JR.getInherited this "GDInstruction" "state") "clicked_1" #[l_candidate])))) (do pure (<- JR.callStatic "GDInstructionOperands" "compare_3" #[(<- JR.call (<- JR.getField (<- JR.getField l_candidate "gdObject") "name") "compareTo_1" #[(<- JR.call this "s_1" #[(JV.int 2)])]), (<- JR.call this "p_1" #[(JV.int 1)]), (JV.int 0)]))) then
                            return (JR.not (<- JR.getField this "inverted"))
                        pure ()
                    return (<- JR.getField this "inverted")
                return (<- JR.ne (<- JR.getField this "inverted") (<- JR.callStatic "GDInstructionOperands" "compare_3" #[(<- JR.call (<- JR.call this "s_1" #[(JV.int 0)]) "compareTo_1" #[(<- JR.call this "s_1" #[(JV.int 2)])]), (<- JR.call this "p_1" #[(JV.int 1)]), (JV.int 0)]))
            if jfall8 || JR.caseOf jsw8 #[(JV.str "TimerPaused")] then
                jfall8 := true
                return (<- JR.ne (<- JR.getField this "inverted") (<- JR.call (<- JR.getInherited this "GDInstruction" "state") "timerPaused_1" #[(<- JR.call this "s_1" #[(JV.int 1)])]))
            if jfall8 || JR.caseOf jsw8 #[(JV.str "PauseTimer")] then
                jfall8 := true
                let _ := (<- JR.call (<- JR.getInherited this "GDInstruction" "state") "pauseTimer_2" #[(<- JR.call this "s_1" #[(JV.int 1)]), (JV.bool true)])
                return (JV.bool true)
            if jfall8 || JR.caseOf jsw8 #[(JV.str "UnPauseTimer")] then
                jfall8 := true
                let _ := (<- JR.call (<- JR.getInherited this "GDInstruction" "state") "pauseTimer_2" #[(<- JR.call this "s_1" #[(JV.int 1)]), (JV.bool false)])
                return (JV.bool true)
            if jfall8 || JR.caseOf jsw8 #[(JV.str "RepeatEveryXSeconds::Repeat")] then
                jfall8 := true
                return (<- JR.ne (<- JR.getField this "inverted") (<- JR.call (<- JR.getInherited this "GDInstruction" "state") "repeatEvery_2" #[(<- JR.call this "s_1" #[(JV.int 1)]), (<- JR.call this "n_1" #[(JV.int 2)])]))
            if jfall8 || JR.caseOf jsw8 #[(JV.str "Timer")] then
                jfall8 := true
                return (<- JR.ne (<- JR.getField this "inverted") ((<- JR.ge (<- JR.call (<- JR.getInherited this "GDInstruction" "state") "timerSeconds_1" #[(<- JR.call this "s_1" #[(JV.int 2)])]) (<- JR.call this "n_1" #[(JV.int 1)]))))
            if jfall8 || JR.caseOf jsw8 #[(JV.str "KeyFromTextReleased")] then
                jfall8 := true
                return (<- JR.ne (<- JR.getField this "inverted") (<- JR.call (<- JR.getInherited this "GDInstruction" "state") "justReleased_1" #[(<- JR.call this "s_1" #[(JV.int 1)])]))
            if jfall8 || JR.caseOf jsw8 #[(JV.str "CompareTimer")] then
                jfall8 := true
                return (<- JR.ne (<- JR.getField this "inverted") (<- JR.call this "matches_2" #[(<- JR.call (<- JR.getInherited this "GDInstruction" "state") "timerSeconds_1" #[(<- JR.call this "s_1" #[(JV.int 1)])]), (JV.int 2)]))
            if jfall8 || JR.caseOf jsw8 #[(JV.str "Inventories::HasItem")] then
                jfall8 := true
                l_item := (<- JR.call this "s_1" #[(JV.int 2)])
                l_itemCount := (<- JR.concat (<- JR.concat (<- JR.concat (<- JR.concat (JV.str "Inventories.") (<- JR.call this "s_1" #[(JV.int 1)])) (JV.str ".")) l_item) (JV.str ".Count"))
                return (<- JR.ne (<- JR.getField this "inverted") ((<- JR.cand (<- JR.cand (JR.not (<- JR.call l_item "isEmpty_0" #[])) (do pure (<- JR.call (<- JR.getInherited this "GDInstruction" "variables") "has_2" #[(<- JR.getInherited this "GDInstruction" "scene"), l_itemCount]))) (do pure (<- JR.gt (<- JR.call ((<- JR.call (<- JR.getInherited this "GDInstruction" "variables") "get_2" #[(<- JR.getInherited this "GDInstruction" "scene"), l_itemCount])) "doubleValue_0" #[]) (JV.int 0))))))
            if jfall8 || JR.caseOf jsw8 #[(JV.str "Inventories::AddItem")] then
                jfall8 := true
                pure ()
            if jfall8 || JR.caseOf jsw8 #[(JV.str "Inventories::RemoveItem")] then
                jfall8 := true
                return (<- JR.call (<- JR.call (<- JR.getField this "behaviorExpressions") "get_1" #[(<- JR.getField this "type")]) "processExtensionParams_4" #[(<- JR.arrayOf "L" #[(JV.str ""), (<- JR.call this "s_1" #[(JV.int 1)]), (<- JR.call this "s_1" #[(JV.int 2)])]), (<- JR.newArray "I" 1 #[(JV.int 3)]), (<- JR.newArray "J" 1 #[(JV.int 3)]), (<- JR.newArray "F" 1 #[(JV.int 3)])])
            if jfall8 || JR.caseOf jsw8 #[(JV.str "Sticker::IsStuck")] then
                jfall8 := true
                pure ()
            if jfall8 || JR.caseOf jsw8 #[(JV.str "Sticker::Sticker::IsStuck")] then
                jfall8 := true
                if true then
                    let mut l_first : JV := (JR.asI (<- JR.cond (<- JR.call (<- JR.getField this "type") "equals_1" #[(JV.str "Sticker::IsStuck")]) (do pure (JV.int 1)) (do pure (JV.int 0))))
                    let _ := (<- JR.callInherited this "GDInstruction" "collect_2" #[(<- JR.call this "p_1" #[l_first]), (<- JR.getInherited this "GDInstruction" "selection")])
                    let mut l_parents : JV := (<- JR.new "ArrayList" #[])
                    let _ := (<- JR.callInherited this "GDInstruction" "collect_2" #[(<- JR.call this "p_1" #[(<- JR.add l_first (JV.int 2))]), l_parents])
                    if JR.truth (<- JR.ge (<- JR.getField this "resultNode") (JV.int 0)) then
                        let mut l_matches : JV := (<- JR.call (<- JR.getInherited this "GDInstruction" "state") "picks_1" #[(<- JR.getField this "resultNode")])
                        let _ := (<- JR.call l_matches "reset_0" #[])
                        let mut l_found : JV := (JV.bool false)
                        for jeach42 in (<- JR.elements (<- JR.getInherited this "GDInstruction" "selection")) do
                            let mut l_child : JV := jeach42
                            let _ := (<- JR.call l_matches "consider_1" #[l_child])
                            let mut l_attached : JV := (JV.bool false)
                            for jeach43 in (<- JR.elements l_parents) do
                                let mut l_parent : JV := jeach43
                                if JR.truth (<- JR.call (<- JR.getInherited this "GDInstruction" "state") "attached_2" #[l_child, l_parent]) then
                                    l_attached := (JV.bool true)
                                    break
                                pure ()
                            if JR.truth (<- JR.ne l_attached (<- JR.getField this "inverted")) then
                                let _ := (<- JR.call l_matches "include_1" #[l_child])
                                l_found := (JV.bool true)
                                pure ()
                            pure ()
                        return l_found
                    for jeach44 in (<- JR.elements (<- JR.getInherited this "GDInstruction" "selection")) do
                        let mut l_child : JV := jeach44
                        for jeach45 in (<- JR.elements l_parents) do
                            let mut l_parent : JV := jeach45
                            if JR.truth (<- JR.call (<- JR.getInherited this "GDInstruction" "state") "attached_2" #[l_child, l_parent]) then
                                return (JR.not (<- JR.getField this "inverted"))
                            pure ()
                        pure ()
                    return (<- JR.getField this "inverted")
                pure ()
            if jfall8 || JR.caseOf jsw8 #[(JV.str "Distance")] then
                jfall8 := true
                if JR.truth (<- JR.getField this "distanceTargets") then
                    return (<- JR.call this "selectDistanceTargets_0" #[])
                if JR.truth (<- JR.ge (<- JR.getField this "resultNode") (JV.int 0)) then
                    return (<- JR.call this "objects_3" #[l_name, l_index, l_picked])
                let _ := (<- JR.callInherited this "GDInstruction" "collect_2" #[l_name, (<- JR.getInherited this "GDInstruction" "selection")])
                l_destinationsForDistance := (<- JR.new "ArrayList" #[])
                let _ := (<- JR.callInherited this "GDInstruction" "collect_2" #[(<- JR.call this "p_1" #[(JV.int 1)]), l_destinationsForDistance])
                l_distanceLimit := (JR.asD (<- JR.call this "n_1" #[(JV.int 2)]))
                for jeach46 in (<- JR.elements (<- JR.getInherited this "GDInstruction" "selection")) do
                    let mut l_from : JV := jeach46
                    if JR.truth (<- JR.call l_from "isDestroyed_0" #[]) then
                        continue
                    for jeach47 in (<- JR.elements l_destinationsForDistance) do
                        let mut l_to : JV := jeach47
                        if JR.truth (<- JR.cor (<- JR.eq l_from l_to) (do pure (<- JR.call l_to "isDestroyed_0" #[]))) then
                            continue
                        let mut l_dx : JV := (JR.asD (JR.toD (<- JR.sub (<- JR.call (<- JR.getField l_to "gdObject") "CenterX_0" #[]) (<- JR.call (<- JR.getField l_from "gdObject") "CenterX_0" #[]))))
                        let mut l_dy : JV := (JR.asD (JR.toD (<- JR.sub (<- JR.call (<- JR.getField l_to "gdObject") "CenterY_0" #[]) (<- JR.call (<- JR.getField l_from "gdObject") "CenterY_0" #[]))))
                        if JR.truth (<- JR.ne (<- JR.getField this "inverted") ((<- JR.lt (<- JR.callStatic "Math" "sqrt_1" #[(<- JR.add (<- JR.mul l_dx l_dx) (<- JR.mul l_dy l_dy))]) l_distanceLimit))) then
                            let _ := (<- JR.call this "pick_2" #[l_picked, l_from])
                            return (JV.bool true)
                        pure ()
                    pure ()
                return (JV.bool false)
            if jfall8 || JR.caseOf jsw8 #[(JV.str "LinkTools::LinkPathFinding::MoveTo")] then
                jfall8 := true
                pure ()
            if jfall8 || JR.caseOf jsw8 #[(JV.str "LinkTools::LinkPathFinding::ForgetPath")] then
                jfall8 := true
                pure ()
            if jfall8 || JR.caseOf jsw8 #[(JV.str "LinkTools::LinkPathFinding::HasReachedNode")] then
                jfall8 := true
                pure ()
            if jfall8 || JR.caseOf jsw8 #[(JV.str "LinkTools::LinkPathFinding::HasReachedDestination")] then
                jfall8 := true
                pure ()
            if jfall8 || JR.caseOf jsw8 #[(JV.str "LinkTools::LinkPathFinding::IsMoving")] then
                jfall8 := true
                return (<- JR.ne (<- JR.getField this "inverted") (<- JR.callStatic "GDLinkedGrid" "pathAction_2" #[this, (<- JR.call (<- JR.getField this "type") "substring_1" #[(<- JR.add (<- JR.call (<- JR.getField this "type") "lastIndexOf_1" #[(JV.str "::")]) (JV.int 2))])]))
            if jfall8 || JR.caseOf jsw8 #[(JV.str "LinkTools::CanReach")] then
                jfall8 := true
                return (<- JR.call this "canReach_1" #[l_picked])
            if jfall8 || JR.caseOf jsw8 #[(JV.str "LinkTools::CanReachWithMaxWeight")] then
                jfall8 := true
                pure ()
            if jfall8 || JR.caseOf jsw8 #[(JV.str "LinkTools::CanReachWithMaxLength")] then
                jfall8 := true
                return (<- JR.ne (<- JR.getField this "inverted") (<- JR.callStatic "GDLinkedGrid" "reach_3" #[this, (<- JR.getField this "resultNode"), (<- JR.call (<- JR.getField this "type") "equals_1" #[(JV.str "LinkTools::CanReachWithMaxWeight")])]))
            if jfall8 || JR.caseOf jsw8 #[(JV.str "Isometry::SnapObjectToIsometricVirtualGrid")] then
                jfall8 := true
                return (<- JR.callStatic "GDLinkedGrid" "snap_1" #[this])
            if jfall8 || JR.caseOf jsw8 #[(JV.str "LinkTools::LinkIsometricRectangularNeighbors")] then
                jfall8 := true
                return (<- JR.callStatic "GDLinkedGrid" "linkIsometric_1" #[this])
            if jfall8 || JR.caseOf jsw8 #[(JV.str "MinesweeperFunctions::CalculateGridNeighbors")] then
                jfall8 := true
                return (<- JR.call this "calculateGridNeighbors_0" #[])
            if jfall8 || JR.caseOf jsw8 #[(JV.str "LinkTools::LinkHexagonalNeighbors")] then
                jfall8 := true
                return (<- JR.call this "linkHexagonalNeighbors_1" #[l_picked])
            if jfall8 || JR.caseOf jsw8 #[(JV.str "LinkedObjects::PickObjectsLinkedTo")] then
                jfall8 := true
                let _ := (<- JR.callInherited this "GDInstruction" "collect_2" #[(<- JR.call this "p_1" #[(JV.int 1)]), (<- JR.getInherited this "GDInstruction" "selection")])
                l_sources := (<- JR.new "ArrayList" #[])
                let _ := (<- JR.callInherited this "GDInstruction" "collect_2" #[(<- JR.call this "p_1" #[(JV.int 2)]), l_sources])
                if JR.truth (<- JR.cand (JR.not (<- JR.call l_sources "isEmpty_0" #[])) (do pure (<- JR.gt (<- JR.alen l_picked) (JV.int 0)))) then
                    let mut l_source : JV := (<- JR.callInherited this "GDInstruction" "sourceLayer_1" #[l_sources])
                    let _ := (<- JR.call l_sources "clear_0" #[])
                    let _ := (<- JR.call l_sources "add_1" #[l_source])
                    pure ()
                l_linked := (<- JR.call (<- JR.getInherited this "GDInstruction" "state") "picks_1" #[(<- JR.getField this "resultNode")])
                let _ := (<- JR.call l_linked "reset_0" #[])
                l_foundLink := (JV.bool false)
                for jeach48 in (<- JR.elements (<- JR.getInherited this "GDInstruction" "selection")) do
                    let mut l_candidate : JV := jeach48
                    let _ := (<- JR.call l_linked "consider_1" #[l_candidate])
                    for jeach49 in (<- JR.elements l_sources) do
                        let mut l_source : JV := jeach49
                        if JR.truth (<- JR.cor (<- JR.call (<- JR.getField l_candidate "linkedGDGameLayerList") "contains_1" #[l_source]) (do pure (<- JR.call (<- JR.getField l_source "linkedGDGameLayerList") "contains_1" #[l_candidate]))) then
                            let _ := (<- JR.call l_linked "include_1" #[l_candidate])
                            if JR.truth (JR.not l_foundLink) then
                                let _ := (<- JR.call this "pick_2" #[l_picked, l_candidate])
                                pure ()
                            l_foundLink := (JV.bool true)
                            break
                        pure ()
                    pure ()
                return (<- JR.ne (<- JR.getField this "inverted") l_foundLink)
            if jfall8 || JR.caseOf jsw8 #[(JV.str "LinkedObjects::RemoveLinkBetween")] then
                jfall8 := true
                let _ := (<- JR.callInherited this "GDInstruction" "collect_2" #[(<- JR.call this "p_1" #[(JV.int 1)]), (<- JR.getInherited this "GDInstruction" "selection")])
                l_linkedPartners := (<- JR.new "ArrayList" #[])
                let _ := (<- JR.callInherited this "GDInstruction" "collect_2" #[(<- JR.call this "p_1" #[(JV.int 2)]), l_linkedPartners])
                for jeach50 in (<- JR.elements (<- JR.getInherited this "GDInstruction" "selection")) do
                    let mut l_source : JV := jeach50
                    for jeach51 in (<- JR.elements l_linkedPartners) do
                        let mut l_partner : JV := jeach51
                        let _ := (<- JR.call (<- JR.getField l_source "linkedGDGameLayerList") "remove_1" #[l_partner])
                        let _ := (<- JR.call (<- JR.getField l_partner "linkedGDGameLayerList") "remove_1" #[l_source])
                        pure ()
                    pure ()
                return (JV.bool true)
            if jfall8 || JR.caseOf jsw8 #[(JV.str "LinkedObjects::RemoveAllLinksOf")] then
                jfall8 := true
                let _ := (<- JR.callInherited this "GDInstruction" "collect_2" #[(<- JR.call this "p_1" #[(JV.int 1)]), (<- JR.getInherited this "GDInstruction" "selection")])
                for jeach52 in (<- JR.elements l_picked) do
                    let mut l_selectedOwner : JV := jeach52
                    if JR.truth (<- JR.cand (<- JR.ne l_selectedOwner JV.null) (do pure (<- JR.call (<- JR.getInherited this "GDInstruction" "selection") "contains_1" #[l_selectedOwner]))) then
                        let _ := (<- JR.call (<- JR.getInherited this "GDInstruction" "selection") "clear_0" #[])
                        let _ := (<- JR.call (<- JR.getInherited this "GDInstruction" "selection") "add_1" #[l_selectedOwner])
                        break
                    pure ()
                for jeach53 in (<- JR.elements (<- JR.getInherited this "GDInstruction" "selection")) do
                    let mut l_linkedOwner : JV := jeach53
                    let _ := (<- JR.callStatic "GDInstruction" "unlinkAll_1" #[l_linkedOwner])
                    pure ()
                return (JV.bool true)
            if jfall8 || JR.caseOf jsw8 #[(JV.str "RectangleMovement::MoveToNearestCorner")] then
                jfall8 := true
                pure ()
            if jfall8 || JR.caseOf jsw8 #[(JV.str "RectangleMovement::MoveAlongBorderOfObject")] then
                jfall8 := true
                return (<- JR.call this "followRectangleBorder_1" #[l_picked])
            if jfall8 || JR.caseOf jsw8 #[(JV.str "LinkedObjects::LinkObjects")] then
                jfall8 := true
                let _ := (<- JR.callInherited this "GDInstruction" "collect_2" #[(<- JR.call this "p_1" #[(JV.int 1)]), (<- JR.getInherited this "GDInstruction" "selection")])
                if JR.truth (<- JR.cand (<- JR.getField this "createdOrbitTarget") (do pure (<- JR.gt (<- JR.call (<- JR.getInherited this "GDInstruction" "selection") "size_0" #[]) (JV.int 1)))) then
                    let _ := (<- JR.call (<- JR.call (<- JR.getInherited this "GDInstruction" "selection") "subList_2" #[(JV.int 0), (<- JR.sub (<- JR.call (<- JR.getInherited this "GDInstruction" "selection") "size_0" #[]) (JV.int 1))]) "clear_0" #[])
                    pure ()
                l_partners := (<- JR.new "ArrayList" #[])
                let _ := (<- JR.callInherited this "GDInstruction" "collect_2" #[(<- JR.call this "p_1" #[(JV.int 2)]), l_partners])
                if JR.truth (<- JR.cand (<- JR.gt (<- JR.alen (<- JR.getInherited this "GDInstruction" "instanceFilters")) (JV.int 0)) (do pure (<- JR.eq (<- JR.alen l_picked) (JV.int 1)))) then
                    let _ := (<- JR.callStatic "GDInstruction" "restrictLinkSource_2" #[(<- JR.getInherited this "GDInstruction" "selection"), (<- JR.aget l_picked (JV.int 0))])
                    let _ := (<- JR.callStatic "GDInstruction" "restrictLinkSource_2" #[l_partners, (<- JR.aget l_picked (JV.int 0))])
                    pure ()
                if JR.truth (<- JR.cand (<- JR.ge (<- JR.getInherited this "GDInstruction" "nearestNode") (JV.int 0)) (do pure (<- JR.call (<- JR.getField (<- JR.getInherited this "GDInstruction" "state") "nearestByNode") "containsKey_1" #[(<- JR.getInherited this "GDInstruction" "nearestNode")]))) then
                    let mut l_nearest : JV := (<- JR.call (<- JR.getField (<- JR.getInherited this "GDInstruction" "state") "nearestByNode") "get_1" #[(<- JR.getInherited this "GDInstruction" "nearestNode")])
                    if JR.truth (<- JR.call (<- JR.getInherited this "GDInstruction" "selection") "contains_1" #[l_nearest]) then
                        let _ := (<- JR.call (<- JR.getInherited this "GDInstruction" "selection") "clear_0" #[])
                        let _ := (<- JR.call (<- JR.getInherited this "GDInstruction" "selection") "add_1" #[l_nearest])
                        pure ()
                    if JR.truth (<- JR.call l_partners "contains_1" #[l_nearest]) then
                        let _ := (<- JR.call l_partners "clear_0" #[])
                        let _ := (<- JR.call l_partners "add_1" #[l_nearest])
                        pure ()
                    pure ()
                for jeach54 in (<- JR.elements (<- JR.getInherited this "GDInstruction" "selection")) do
                    let mut l_first : JV := jeach54
                    for jeach55 in (<- JR.elements l_partners) do
                        let mut l_second : JV := jeach55
                        let _ := (<- JR.callStatic "GDInstruction" "link_2" #[l_first, l_second])
                        pure ()
                    pure ()
                return (JV.bool true)
            if jfall8 || JR.caseOf jsw8 #[(JV.str "CharacterMovement::ChooseAnimationDirection")] then
                jfall8 := true
                return (<- JR.call this "objects_3" #[(<- JR.call this "p_1" #[(JV.int 1)]), l_index, l_picked])
            if jfall8 || JR.caseOf jsw8 #[(JV.str "PickRandomInstance")] then
                jfall8 := true
                pure ()
            if jfall8 || JR.caseOf jsw8 #[(JV.str "AjoutHasard")] then
                jfall8 := true
                return (<- JR.call this "objects_3" #[(<- JR.cond (<- JR.call (<- JR.call this "p_1" #[(JV.int 1)]) "isEmpty_0" #[]) (do pure l_name) (do pure (<- JR.call this "p_1" #[(JV.int 1)]))), l_index, l_picked])
            if jfall8 || JR.caseOf jsw8 #[(JV.str "ObjectStack::Contains")] then
                jfall8 := true
                pure ()
            if jfall8 || JR.caseOf jsw8 #[(JV.str "ObjectStack::ContainsAt")] then
                jfall8 := true
                pure ()
            if jfall8 || JR.caseOf jsw8 #[(JV.str "ObjectStack::HasOnTop")] then
                jfall8 := true
                pure ()
            if jfall8 || JR.caseOf jsw8 #[(JV.str "ObjectStack::ContainsBetween")] then
                jfall8 := true
                return (<- JR.call this "objects_3" #[(<- JR.call this "p_1" #[(JV.int 3)]), l_index, l_picked])
            if jfall8 || JR.caseOf jsw8 #[(JV.str "SnapToGrid::SnapObjectToVirtualGrid")] then
                jfall8 := true
                return (<- JR.call this "objects_3" #[(<- JR.call this "p_1" #[(JV.int 1)]), l_index, l_picked])
            if jfall8 || JR.caseOf jsw8 #[(JV.str "AjoutObjConcern")] then
                jfall8 := true
                pure ()
            if jfall8 || JR.caseOf jsw8 #[(JV.str "PickAllInstances")] then
                jfall8 := true
                let _ := (<- JR.callInherited this "GDInstruction" "collect_2" #[(<- JR.cond (<- JR.call (<- JR.call this "p_1" #[(JV.int 1)]) "isEmpty_0" #[]) (do pure l_name) (do pure (<- JR.call this "p_1" #[(JV.int 1)]))), (<- JR.getInherited this "GDInstruction" "selection")])
                return (JR.not (<- JR.getField this "inverted"))
            if jfall8 || JR.caseOf jsw8 #[(JV.str "Raycaster3D::RaycastFromCameraCenter")] then
                jfall8 := true
                return (<- JR.ne (<- JR.getField this "inverted") (<- JR.call this "castViewRay_1" #[l_picked]))
            if jfall8 || JR.caseOf jsw8 #[(JV.str "SceneInstancesCount")] then
                jfall8 := true
                return (<- JR.ne (<- JR.getField this "inverted") (<- JR.call this "matches_2" #[(<- JR.callInherited this "GDInstruction" "countInstances_2" #[(<- JR.call this "p_1" #[(JV.int 1)]), (JV.bool false)]), (JV.int 2)]))
            if jfall8 || JR.caseOf jsw8 #[(JV.str "BuiltinCommonInstructions::CompareNumbers")] then
                jfall8 := true
                pure ()
            if jfall8 || JR.caseOf jsw8 #[(JV.str "Egal")] then
                jfall8 := true
                return (<- JR.ne (<- JR.getField this "inverted") (<- JR.call this "matches_2" #[(<- JR.call this "n_1" #[(JV.int 0)]), (JV.int 1)]))
            if jfall8 || JR.caseOf jsw8 #[(JV.str "RenderToSprite::RenderObject")] then
                jfall8 := true
                if true then
                    let _ := (<- JR.callInherited this "GDInstruction" "collect_2" #[(<- JR.call this "p_1" #[(JV.int 1)]), (<- JR.getInherited this "GDInstruction" "selection")])
                    if JR.truth (<- JR.call (<- JR.getInherited this "GDInstruction" "selection") "isEmpty_0" #[]) then
                        return (JV.bool false)
                    let mut l_sprites : JV := (<- JR.new "ArrayList" #[])
                    let _ := (<- JR.callInherited this "GDInstruction" "collect_2" #[(<- JR.call this "p_1" #[(JV.int 2)]), l_sprites])
                    if JR.truth (<- JR.call l_sprites "isEmpty_0" #[]) then
                        return (JV.bool false)
                    let mut l_target : JV := (<- JR.cond (<- JR.getField this "createdOrbitTarget") (do pure (<- JR.call l_sprites "get_1" #[(<- JR.sub (<- JR.call l_sprites "size_0" #[]) (JV.int 1))])) (do pure (<- JR.callInherited this "GDInstruction" "sourceLayer_1" #[l_sprites])))
                    return (<- JR.call (<- JR.getInherited this "GDInstruction" "state") "renderStroke_2" #[(<- JR.callInherited this "GDInstruction" "sourceLayer_1" #[(<- JR.getInherited this "GDInstruction" "selection")]), l_target])
                pure ()
            if jfall8 || JR.caseOf jsw8 #[(JV.str "RenderToSprite::RenderScene")] then
                jfall8 := true
                if true then
                    let _ := (<- JR.callInherited this "GDInstruction" "collect_2" #[(<- JR.call this "p_1" #[(JV.int 1)]), (<- JR.getInherited this "GDInstruction" "selection")])
                    if JR.truth (<- JR.call (<- JR.getInherited this "GDInstruction" "selection") "isEmpty_0" #[]) then
                        return (JV.bool true)
                    let mut l_target : JV := (<- JR.call this "pickedViewLayer_0" #[])
                    if JR.truth (<- JR.eq (<- JR.getField l_target "renderView") (<- JR.getStatic "GDRenderView" "EMPTY")) then
                        JR.setField l_target "renderView" (<- JR.new "GDRenderView" #[])
                        pure ()
                    let _ := (<- JR.call (<- JR.getField l_target "renderView") "capture_6" #[(<- JR.getField (<- JR.getInherited this "GDInstruction" "state") "layerManager"), (<- JR.call (<- JR.getInherited this "GDInstruction" "state") "cameraLeft_1" #[(JV.str "")]), (<- JR.call (<- JR.getInherited this "GDInstruction" "state") "cameraTop_1" #[(JV.str "")]), (<- JR.call (<- JR.getInherited this "GDInstruction" "util") "SceneWindowWidth_0" #[]), (<- JR.call (<- JR.getInherited this "GDInstruction" "util") "SceneWindowHeight_0" #[]), (<- JR.call this "p_1" #[(JV.int 2)])])
                    return (JV.bool true)
                pure ()
            if jfall8 || JR.caseOf jsw8 #[(JV.str "FixCamera")] then
                jfall8 := true
                if true then
                    let _ := (<- JR.callInherited this "GDInstruction" "collect_2" #[(<- JR.call this "p_1" #[(JV.int 1)]), (<- JR.getInherited this "GDInstruction" "selection")])
                    if JR.truth (<- JR.call (<- JR.getInherited this "GDInstruction" "selection") "isEmpty_0" #[]) then
                        return (JV.bool true)
                    let mut l_focus : JV := (<- JR.getField (<- JR.call this "pickedViewLayer_0" #[]) "gdObject")
                    let mut l_camera : JV := (<- JR.call this "s_1" #[(JV.int 6)])
                    let mut l_width : JV := (JR.asI (<- JR.call (<- JR.getInherited this "GDInstruction" "util") "SceneWindowWidth_0" #[]))
                    let mut l_height : JV := (JR.asI (<- JR.call (<- JR.getInherited this "GDInstruction" "util") "SceneWindowHeight_0" #[]))
                    let mut l_left : JV := (JR.asI (<- JR.callStatic "Math" "max_2" #[(JR.toI (<- JR.call this "n_1" #[(JV.int 2)])), (<- JR.callStatic "Math" "min_2" #[(<- JR.sub (JR.toI (<- JR.call this "n_1" #[(JV.int 4)])) l_width), (<- JR.add (<- JR.call l_focus "X_0" #[]) (<- JR.div ((<- JR.sub (<- JR.getField l_focus "width") l_width)) (JV.int 2)))])]))
                    let mut l_top : JV := (JR.asI (<- JR.callStatic "Math" "max_2" #[(JR.toI (<- JR.call this "n_1" #[(JV.int 3)])), (<- JR.callStatic "Math" "min_2" #[(<- JR.sub (JR.toI (<- JR.call this "n_1" #[(JV.int 5)])) l_height), (<- JR.add (<- JR.call l_focus "Y_0" #[]) (<- JR.div ((<- JR.sub (<- JR.getField l_focus "height") l_height)) (JV.int 2)))])]))
                    let _ := (<- JR.call (<- JR.getInherited this "GDInstruction" "state") "centerWorldView_3" #[l_camera, l_left, l_top])
                    return (JV.bool true)
                pure ()
            if jfall8 || JR.caseOf jsw8 #[(JV.str "CentreCamera")] then
                jfall8 := true
                pure ()
            if jfall8 || JR.caseOf jsw8 #[(JV.str "CenterCameraOnObject")] then
                jfall8 := true
                let _ := (<- JR.callInherited this "GDInstruction" "collect_2" #[(<- JR.call this "p_1" #[(JV.int 1)]), (<- JR.getInherited this "GDInstruction" "selection")])
                if JR.truth (JR.not (<- JR.call (<- JR.getInherited this "GDInstruction" "selection") "isEmpty_0" #[])) then
                    let mut l_focus : JV := (<- JR.getField (<- JR.call (<- JR.getInherited this "GDInstruction" "selection") "get_1" #[(JV.int 0)]) "gdObject")
                    let mut l_camera : JV := (<- JR.call this "s_1" #[(JV.int 3)])
                    let mut l_left : JV := (JR.asI (<- JR.sub (<- JR.add (<- JR.call l_focus "X_0" #[]) (<- JR.div (<- JR.getField l_focus "width") (JV.int 2))) (<- JR.div (<- JR.call (<- JR.getInherited this "GDInstruction" "util") "SceneWindowWidth_0" #[]) (JV.int 2))))
                    let mut l_top : JV := (JR.asI (<- JR.sub (<- JR.add (<- JR.call l_focus "Y_0" #[]) (<- JR.div (<- JR.getField l_focus "height") (JV.int 2))) (<- JR.div (<- JR.call (<- JR.getInherited this "GDInstruction" "util") "SceneWindowHeight_0" #[]) (JV.int 2))))
                    if JR.truth (<- JR.getField this "roomView") then
                        let _ := (<- JR.call (<- JR.getInherited this "GDInstruction" "state") "centerWorldView_3" #[l_camera, l_left, l_top])
                        return (JV.bool true)
                    let mut l_physicsTarget : JV := (<- JR.cand (<- JR.call (<- JR.getInherited this "GDInstruction" "state") "hasPhysics_0" #[]) (do pure (<- JR.call (<- JR.call (<- JR.getInherited this "GDInstruction" "state") "physics_0" #[]) "hasAnchor_2" #[(<- JR.call (<- JR.getInherited this "GDInstruction" "selection") "get_1" #[(JV.int 0)]), (JV.str "Center")])))
                    if JR.truth (<- JR.cand l_physicsTarget (do pure ((<- JR.cor (<- JR.call (JV.str "yes") "equalsIgnoreCase_1" #[(<- JR.call this "p_1" #[(JV.int 2)])]) (do pure (<- JR.call (JV.str "true") "equalsIgnoreCase_1" #[(<- JR.call this "p_1" #[(JV.int 2)])])))))) then
                        let _ := (<- JR.call (<- JR.call (<- JR.getInherited this "GDInstruction" "state") "physics_0" #[]) "followCamera_2" #[l_camera, (<- JR.call (<- JR.getInherited this "GDInstruction" "selection") "get_1" #[(JV.int 0)])])
                        pure ()
                    if JR.truth (<- JR.cor (<- JR.cor (<- JR.cor (<- JR.call (<- JR.getInherited this "GDInstruction" "state") "usesGroupCamera_1" #[l_camera]) (do pure (<- JR.call (<- JR.getField (<- JR.getInherited this "GDInstruction" "state") "platforms") "hasBodies_0" #[]))) (do pure (<- JR.call (<- JR.getField (<- JR.getInherited this "GDInstruction" "state") "topDown") "usesGrid_1" #[(<- JR.call (<- JR.getInherited this "GDInstruction" "selection") "get_1" #[(JV.int 0)])]))) (do pure (<- JR.call (<- JR.getInherited this "GDInstruction" "state") "hasPhysics_0" #[]))) then
                        let _ := (<- JR.call (<- JR.getInherited this "GDInstruction" "state") "centerWorldView_3" #[l_camera, l_left, l_top])
                        pure ()
                    else
                        let _ := (<- JR.call this "setCameraOrigin_3" #[l_camera, (<- JR.add (JR.toD (<- JR.call (<- JR.getInherited this "GDInstruction" "state") "cameraLeft_1" #[l_camera])) l_left), (<- JR.add (<- JR.call (<- JR.getInherited this "GDInstruction" "state") "cameraTop_1" #[l_camera]) l_top)])
                        pure ()
                    pure ()
                return (JV.bool true)
            if jfall8 || JR.caseOf jsw8 #[(JV.str "SceneJustResumed")] then
                jfall8 := true
                return (<- JR.ne (<- JR.getField this "inverted") (<- JR.getField (<- JR.getInherited this "GDInstruction" "state") "resumed"))
            if jfall8 || JR.caseOf jsw8 #[(JV.str "WithThreeJS::Rotate3DCameraLikeHead")] then
                jfall8 := true
                l_sign := (JR.asI (<- JR.cond (<- JR.call (JV.str "-") "equals_1" #[(<- JR.call this "p_1" #[(JV.int 1)])]) (do pure (JV.int (-1))) (do pure (JV.int 1))))
                if JR.truth (<- JR.call (JV.str "=") "equals_1" #[(<- JR.call this "p_1" #[(JV.int 1)])]) then
                    JR.setField (<- JR.getInherited this "GDInstruction" "state") "cameraPitch" (JR.asD (JV.double 0.0))
                    JR.setField (<- JR.getInherited this "GDInstruction" "state") "cameraYaw" (JR.asD (JV.double 0.0))
                    pure ()
                if JR.truth (JR.not (<- JR.call (<- JR.call this "p_1" #[(JV.int 2)]) "isEmpty_0" #[])) then
                    JR.setField (<- JR.getInherited this "GDInstruction" "state") "cameraPitch" (JR.castLike (<- JR.getField (<- JR.getInherited this "GDInstruction" "state") "cameraPitch") (<- JR.add (<- JR.getField (<- JR.getInherited this "GDInstruction" "state") "cameraPitch") (<- JR.mul (JR.toD l_sign) (<- JR.call this "n_1" #[(JV.int 2)]))))
                    pure ()
                if JR.truth (JR.not (<- JR.call (<- JR.call this "p_1" #[(JV.int 3)]) "isEmpty_0" #[])) then
                    JR.setField (<- JR.getInherited this "GDInstruction" "state") "cameraYaw" (JR.castLike (<- JR.getField (<- JR.getInherited this "GDInstruction" "state") "cameraYaw") (<- JR.add (<- JR.getField (<- JR.getInherited this "GDInstruction" "state") "cameraYaw") (<- JR.mul (JR.toD l_sign) (<- JR.call this "n_1" #[(JV.int 3)]))))
                    pure ()
                return (JV.bool true)
            if jfall8 || JR.caseOf jsw8 #[(JV.str "ChangeTimeScale")] then
                jfall8 := true
                l_scale := (JR.asD (<- JR.call this "n_1" #[(JV.int 1)]))
                if JR.truth (<- JR.cand (<- JR.ge l_scale (JV.double 0.0)) (do pure (<- JR.callStatic "Double" "isFinite_1" #[l_scale]))) then
                    JR.setField (<- JR.getInherited this "GDInstruction" "state") "timeScale" l_scale
                    pure ()
                return (JV.bool true)
            if jfall8 || JR.caseOf jsw8 #[(JV.str "ChangeLayerTimeScale")] then
                jfall8 := true
                l_layerScale := (JR.asD (<- JR.call this "n_1" #[(JV.int 2)]))
                if JR.truth (<- JR.cand (<- JR.ge l_layerScale (JV.double 0.0)) (do pure (<- JR.callStatic "Double" "isFinite_1" #[l_layerScale]))) then
                    let _ := (<- JR.call (<- JR.getField (<- JR.getInherited this "GDInstruction" "state") "layerTimeScale") "put_2" #[(<- JR.call this "s_1" #[(JV.int 1)]), l_layerScale])
                    pure ()
                return (JV.bool true)
            if jfall8 || JR.caseOf jsw8 #[(JV.str "TimeScale")] then
                jfall8 := true
                return (<- JR.ne (<- JR.getField this "inverted") (<- JR.call this "matches_2" #[(<- JR.getField (<- JR.getInherited this "GDInstruction" "state") "timeScale"), (JV.int 1)]))
            if jfall8 || JR.caseOf jsw8 #[(JV.str "CameraCenterX")] then
                jfall8 := true
                return (<- JR.ne (<- JR.getField this "inverted") (<- JR.call this "matches_2" #[(<- JR.add (JR.toD (<- JR.call (<- JR.getInherited this "GDInstruction" "state") "cameraLeft_1" #[(<- JR.call this "s_1" #[(JV.int 3)])])) (<- JR.div (JR.toD (<- JR.call (<- JR.getInherited this "GDInstruction" "util") "SceneWindowWidth_0" #[])) (JV.double 2.0))), (JV.int 1)]))
            if jfall8 || JR.caseOf jsw8 #[(JV.str "CameraCenterY")] then
                jfall8 := true
                return (<- JR.ne (<- JR.getField this "inverted") (<- JR.call this "matches_2" #[(<- JR.add (JR.toD (<- JR.call (<- JR.getInherited this "GDInstruction" "state") "cameraTop_1" #[(<- JR.call this "s_1" #[(JV.int 3)])])) (<- JR.div (JR.toD (<- JR.call (<- JR.getInherited this "GDInstruction" "util") "SceneWindowHeight_0" #[])) (JV.double 2.0))), (JV.int 1)]))
            if jfall8 || JR.caseOf jsw8 #[(JV.str "LayerTimeScale")] then
                jfall8 := true
                return (<- JR.ne (<- JR.getField this "inverted") (<- JR.call this "matches_2" #[(<- (do let jmap := (<- JR.getField (<- JR.getInherited this "GDInstruction" "state") "layerTimeScale"); let ja : Array JV := #[(<- JR.call this "s_1" #[(JV.int 1)]), (JV.double 1.0)]; if !(#["HashMap", "WeakHashMap", "Hashtable", "LinkedHashMap"].contains (<- JR.classNameOf jmap)) then JR.call jmap "getOrDefault_2" ja else do let jk := #[JR.arg ja 0]; let jv <- JR.call jmap "get_1" jk; if JR.truth (<- JR.eq jv JV.null) then (if JR.truth (<- JR.call jmap "containsKey_1" jk) then pure jv else pure (JR.arg ja 1)) else pure jv)), (JV.int 2)]))
            if jfall8 || !(JR.caseOf jsw8 #[(JV.str "ObjectSlicer::SliceObjectIntoPieces"), (JV.str "CreateByName"), (JV.str "TileMapTools::SnapOnTile"), (JV.str "TileMapTools::SetTileIdAtObject"), (JV.str "TileMapTools::RemoveTileAtObject"), (JV.str "RTSUnitSelection::RTSUnitSelection"), (JV.str "RoomBasedCameraMovement::ActiveRoomChanged"), (JV.str "RoomBasedCameraMovement::IsCameraMoving"), (JV.str "RoomBasedCameraMovement::IsCameraZooming"), (JV.str "RoomBasedCameraMovement::MoveCameraToActiveRoom"), (JV.str "Noise::Create"), (JV.str "Noise::SetSeed"), (JV.str "Noise::SetFrequency"), (JV.str "Noise::SetOctaves"), (JV.str "Noise::SetPersistence"), (JV.str "Noise::SetLacunarity"), (JV.str "Checkpoints::SaveCheckpoint"), (JV.str "Checkpoints::CheckpointExist"), (JV.str "Checkpoints::LoadCheckpoint"), (JV.str "CreateMultipleCopiesOfObject::CreateMultipleCopiesOfObject"), (JV.str "RectangularFloodFill::RectangularFloodFill"), (JV.str "ChatBubble::ChatBubble::DrawChatBubble"), (JV.str "ChatBubble::ChatBubble::DrawChatBubbleWithNameTag"), (JV.str "SpriteMasking::Mask"), (JV.str "SpriteMasking::MaskWithShapePainter"), (JV.str "CurvedMovement::CreatePathFromSvg"), (JV.str "CurvedMovement::ScalePath"), (JV.str "SetSceneVariableAsBoolean"), (JV.str "SceneVariableAsBoolean"), (JV.str "ToggleSceneVariableAsBoolean"), (JV.str "ToggleGlobalVariableAsBoolean"), (JV.str "PushNumber"), (JV.str "SceneVariablePushNumber"), (JV.str "GlobalVariablePushString"), (JV.str "PushString"), (JV.str "ArrayTools::AppendAll"), (JV.str "ArrayTools::ObjectShuffle"), (JV.str "ArrayTools::Shuffle"), (JV.str "ArrayTools::Sort"), (JV.str "VariableClearChildren"), (JV.str "ClearVariableChildren"), (JV.str "SceneVariableRemoveAt"), (JV.str "GlobalVariableRemoveAt"), (JV.str "SceneVariableChildCount"), (JV.str "RemoveVariableAt"), (JV.str "VariableRemoveChild"), (JV.str "VariableChildExists2"), (JV.str "VariableChildCount"), (JV.str "CompareArgumentAsNumber"), (JV.str "CopyVariableToArgument"), (JV.str "CopyVariableToArgument2"), (JV.str "CopyArgumentToVariable2"), (JV.str "SendAsyncRequest"), (JV.str "UnloadFile"), (JV.str "SpatialSound::SetSoundPosition"), (JV.str "SpatialSound::SetListenerPosition"), (JV.str "GlobalVariableAsBoolean"), (JV.str "SetGlobalVariableAsBoolean"), (JV.str "GlobalVolume"), (JV.str "Toolbar::SelectedTool"), (JV.str "Toolbar::SetTool"), (JV.str "Toolbar::UpdateToolSelection"), (JV.str "SetGlobalVolume"), (JV.str "ModGlobalVolume"), (JV.str "SetSoundChannelPitch"), (JV.str "SetSoundChannelVolume"), (JV.str "SetMusicChannelVolume"), (JV.str "ModVolumeMusicCanal"), (JV.str "ModPitchMusicChannel"), (JV.str "ModPlayingOffsetMusicChannel"), (JV.str "ModPlayingOffsetSoundChannel"), (JV.str "SoundChannelPlayingOffset"), (JV.str "MusicChannelPlayingOffset"), (JV.str "SoundChannelPitch"), (JV.str "StopSoundChannel"), (JV.str "StopMusicChannel"), (JV.str "UnloadAllAudio"), (JV.str "MusicPlaying"), (JV.str "MusicPaused"), (JV.str "SoundChannelVolume"), (JV.str "MusicChannelVolume"), (JV.str "MusicCanalVolume"), (JV.str "FileSystem::MakeDirectory"), (JV.str "FileSystem.MakeDirectory"), (JV.str "Screenshot::TakeScreenshot"), (JV.str "ShowLayer"), (JV.str "HideLayer"), (JV.str "LayerVisible"), (JV.str "SetWindowTitle"), (JV.str "SetAdaptGameResolutionAtRuntime"), (JV.str "SetGameResolutionResizeMode"), (JV.str "HideCursor"), (JV.str "CacheSouris"), (JV.str "ShowCursor"), (JV.str "MontreSouris"), (JV.str "IsMouseInsideCanvas"), (JV.str "CameraBorderLeft"), (JV.str "CameraBorderTop"), (JV.str "CameraBorderRight"), (JV.str "CameraBorderBottom"), (JV.str "CameraAngle"), (JV.str "SetCameraAngle"), (JV.str "RotateCamera"), (JV.str "SetGameResolutionSize"), (JV.str "FollowObjectsWithCamera::FollowObjectsWithCamera"), (JV.str "FollowObjectsWithCamera::FollowMultipleObjectsWithCamera"), (JV.str "CopyCameraSettings::CopyCameraSettings"), (JV.str "TravelToRandomPositions::TravelToRandomPositions"), (JV.str "Tween::TweenSceneVariableNumber3"), (JV.str "Tween::TweenCameraPosition"), (JV.str "ZoomCamera"), (JV.str "SetCameraCenterX"), (JV.str "SetCameraCenterY"), (JV.str "ClampCamera"), (JV.str "DragCameraWithPointer::DragCameraWithPointer"), (JV.str "PauseMusicChannel"), (JV.str "ResumeMusicChannel"), (JV.str "RePlaySoundCanal"), (JV.str "PauseSoundCanal"), (JV.str "FadeMusicVolume"), (JV.str "FadeSoundVolume"), (JV.str "MouseX"), (JV.str "CursorX"), (JV.str "MouseY"), (JV.str "SourisY"), (JV.str "SoundPaused"), (JV.str "SoundStopped"), (JV.str "SoundPlaying"), (JV.str "VarScene"), (JV.str "NumberVariable"), (JV.str "StringVariable"), (JV.str "SetStringVariable"), (JV.str "JSONToVariableStructure2"), (JV.str "JSONToGlobalVariableStructure"), (JV.str "ModVarGlobalTxt"), (JV.str "ModVarGlobal"), (JV.str "ModVarSceneTxt"), (JV.str "ModVarScene"), (JV.str "SetNumberVariable"), (JV.str "PinchGesture::IsPinching"), (JV.str "TouchX"), (JV.str "TouchY"), (JV.str "HasTouchEnded"), (JV.str "SystemInfo::HasTouchScreen"), (JV.str "SystemInfo::IsPreview"), (JV.str "AnyKeyReleased"), (JV.str "VoiceRecognition::StartListening"), (JV.str "VoiceRecognition::OnSuccess"), (JV.str "VoiceRecognition::OnError"), (JV.str "Gamepads::C_Any_Button_pressed"), (JV.str "Gamepads::C_Button_released"), (JV.str "SpriteMultitouchJoystick::StickForce"), (JV.str "SpriteMultitouchJoystick::StickAngle"), (JV.str "Gamepads::StickForce"), (JV.str "Gamepads::IsButtonJustPressed"), (JV.str "Gamepads::C_any_button_released"), (JV.str "SpriteMultitouchJoystick::HasTouchStartedOnScreenSide"), (JV.str "Player::IsSteppingOnFloor"), (JV.str "MousePointerLock::RequestPointerLock"), (JV.str "MousePointerLock::ExitPointerLock"), (JV.str "MousePointerLock::isPointerActuallyLocked"), (JV.str "MousePointerLock::isPointerLockUnavailable"), (JV.str "MousePointerLock::isPointerLocked"), (JV.str "MousePointerLock::isEmulatingPointerLock"), (JV.str "MousePointerLock::IsMoving"), (JV.str "MousePointerLock::MovementX"), (JV.str "MousePointerLock::MovementY"), (JV.str "MousePointerLock::TouchSpeedFactor"), (JV.str "MousePointerLock::SetMovementX"), (JV.str "MousePointerLock::SetMovementY"), (JV.str "MousePointerLock::SetTouchSpeedFactor"), (JV.str "CursorMovement::CursorIsMoving"), (JV.str "CursorMovement::CursorStayStill"), (JV.str "Gamepads::C_Controller_X_is_connected"), (JV.str "Gamepads::C_Controller_type"), (JV.str "Gamepads::C_Axis_pushed"), (JV.str "SpriteMultitouchJoystick::IsDirectionPushed4Way"), (JV.str "Gamepads::C_Button_pressed"), (JV.str "SpriteMultitouchJoystick::IsButtonPressed"), (JV.str "BackButton::onBackButtonPressed"), (JV.str "KeyFromTextPressed"), (JV.str "KeyPressed"), (JV.str "DeviceVibration::StartVibration"), (JV.str "DeviceVibration::StartVibrationPattern"), (JV.str "SaveState::SetVariableSaveConfiguration"), (JV.str "SaveState::SaveJustSucceeded"), (JV.str "SaveState::SaveJustFailed"), (JV.str "SaveState::LoadJustSucceeded"), (JV.str "SaveState::LoadJustFailed"), (JV.str "SaveState::TimeSinceLastSave"), (JV.str "SaveState::TimeSinceLastLoad"), (JV.str "DeviceSensors::ActivateOrientationListener"), (JV.str "DeviceSensors::DeactivateOrientationListener"), (JV.str "DeviceSensors::OrientationSensorActive"), (JV.str "DeviceVibration::StopVibration"), (JV.str "ResetTimer"), (JV.str "NoCollisionPoint"), (JV.str "AnyCollisionPoint"), (JV.str "NoCursorOnVisibleObject"), (JV.str "NoCursorOnObject"), (JV.str "CursorOnAny"), (JV.str "NoJoystickPressed"), (JV.str "SpriteMultitouchJoystick::SpriteMultitouchJoystick::IsPressed"), (JV.str "MouseButtonFromTextPressed"), (JV.str "SourisBouton"), (JV.str "MouseButtonPressed"), (JV.str "SwipeGesture::EnableSwipeDetection"), (JV.str "SwipeGesture::SetLayer"), (JV.str "SwipeGesture::DrawSwipe"), (JV.str "SwipeGesture::IsSwipeInProgress"), (JV.str "SwipeGesture::HasSwipeJustEnded"), (JV.str "SwipeGesture::SwipeDirection_4way"), (JV.str "SwipeGesture::Distance"), (JV.str "SwipeGesture::Duration"), (JV.str "AnyKeyPressed"), (JV.str "NbObjet"), (JV.str "KeyReleased"), (JV.str "MouseButtonReleased"), (JV.str "Physics2::GravityY"), (JV.str "Physics2::PrismaticJointLimitsEnabled"), (JV.str "Physics2::PrismaticJointMotorEnabled"), (JV.str "Physics2::RevoluteJointLimitsEnabled"), (JV.str "Physics2::RevoluteJointMotorEnabled"), (JV.str "Physics2::WheelJointMotorEnabled"), (JV.str "Physics2::DistanceJointDampingRatio"), (JV.str "Physics2::DistanceJointFrequency"), (JV.str "Physics2::DistanceJointLength"), (JV.str "Physics2::EnablePrismaticJointLimits"), (JV.str "Physics2::EnablePrismaticJointMotor"), (JV.str "Physics2::EnableRevoluteJointMotor"), (JV.str "Physics2::EnableWheelJointMotor"), (JV.str "Physics2::FrictionJointMaxForce"), (JV.str "Physics2::FrictionJointMaxTorque"), (JV.str "Physics2::GearJointRatio"), (JV.str "Physics2::MotorJointAngularOffset"), (JV.str "Physics2::MotorJointCorrectionFactor"), (JV.str "Physics2::MotorJointMaxForce"), (JV.str "Physics2::MotorJointMaxTorque"), (JV.str "Physics2::MotorJointOffset"), (JV.str "Physics2::MouseJointDampingRatio"), (JV.str "Physics2::MouseJointFrequency"), (JV.str "Physics2::MouseJointMaxForce"), (JV.str "Physics2::PrismaticJointLimits"), (JV.str "Physics2::PrismaticJointMaxMotorForce"), (JV.str "Physics2::PrismaticJointMotorSpeed"), (JV.str "Physics2::RevoluteJointLimits"), (JV.str "Physics2::RevoluteJointMaxMotorTorque"), (JV.str "Physics2::RopeJointMaxLength"), (JV.str "Physics2::WeldJointDampingRatio"), (JV.str "Physics2::WeldJointFrequency"), (JV.str "Physics2::WheelJointDampingRatio"), (JV.str "Physics2::WheelJointFrequency"), (JV.str "Physics2::RevoluteJointMotorSpeed"), (JV.str "Physics2::EnableRevoluteJointLimits"), (JV.str "Physics2::WheelJointMaxMotorTorque"), (JV.str "Physics2::WheelJointMotorSpeed"), (JV.str "Physics2::Gravity"), (JV.str "Physics2::TimeScale"), (JV.str "Physics2::JointReactionForce"), (JV.str "Physics2::MouseJointTarget"), (JV.str "Physics2::Remove joint"), (JV.str "HasAnyTouchOrMouseStarted"), (JV.str "HasAnyTouchStarted"), (JV.str "KeyFromTextJustPressed"), (JV.str "SetBooleanVariable"), (JV.str "BooleanVariable"), (JV.str "VarGlobalTxt"), (JV.str "BuiltinCommonInstructions::CompareStrings"), (JV.str "TimerPaused"), (JV.str "PauseTimer"), (JV.str "UnPauseTimer"), (JV.str "RepeatEveryXSeconds::Repeat"), (JV.str "Timer"), (JV.str "KeyFromTextReleased"), (JV.str "CompareTimer"), (JV.str "Inventories::HasItem"), (JV.str "Inventories::AddItem"), (JV.str "Inventories::RemoveItem"), (JV.str "Sticker::IsStuck"), (JV.str "Sticker::Sticker::IsStuck"), (JV.str "Distance"), (JV.str "LinkTools::LinkPathFinding::MoveTo"), (JV.str "LinkTools::LinkPathFinding::ForgetPath"), (JV.str "LinkTools::LinkPathFinding::HasReachedNode"), (JV.str "LinkTools::LinkPathFinding::HasReachedDestination"), (JV.str "LinkTools::LinkPathFinding::IsMoving"), (JV.str "LinkTools::CanReach"), (JV.str "LinkTools::CanReachWithMaxWeight"), (JV.str "LinkTools::CanReachWithMaxLength"), (JV.str "Isometry::SnapObjectToIsometricVirtualGrid"), (JV.str "LinkTools::LinkIsometricRectangularNeighbors"), (JV.str "MinesweeperFunctions::CalculateGridNeighbors"), (JV.str "LinkTools::LinkHexagonalNeighbors"), (JV.str "LinkedObjects::PickObjectsLinkedTo"), (JV.str "LinkedObjects::RemoveLinkBetween"), (JV.str "LinkedObjects::RemoveAllLinksOf"), (JV.str "RectangleMovement::MoveToNearestCorner"), (JV.str "RectangleMovement::MoveAlongBorderOfObject"), (JV.str "LinkedObjects::LinkObjects"), (JV.str "CharacterMovement::ChooseAnimationDirection"), (JV.str "PickRandomInstance"), (JV.str "AjoutHasard"), (JV.str "ObjectStack::Contains"), (JV.str "ObjectStack::ContainsAt"), (JV.str "ObjectStack::HasOnTop"), (JV.str "ObjectStack::ContainsBetween"), (JV.str "SnapToGrid::SnapObjectToVirtualGrid"), (JV.str "AjoutObjConcern"), (JV.str "PickAllInstances"), (JV.str "Raycaster3D::RaycastFromCameraCenter"), (JV.str "SceneInstancesCount"), (JV.str "BuiltinCommonInstructions::CompareNumbers"), (JV.str "Egal"), (JV.str "RenderToSprite::RenderObject"), (JV.str "RenderToSprite::RenderScene"), (JV.str "FixCamera"), (JV.str "CentreCamera"), (JV.str "CenterCameraOnObject"), (JV.str "SceneJustResumed"), (JV.str "WithThreeJS::Rotate3DCameraLikeHead"), (JV.str "ChangeTimeScale"), (JV.str "ChangeLayerTimeScale"), (JV.str "TimeScale"), (JV.str "CameraCenterX"), (JV.str "CameraCenterY"), (JV.str "LayerTimeScale")]) then
                jfall8 := true
                return (<- JR.call this "objects_3" #[l_name, l_index, l_picked])
            break
        pure ()
    pure JV.null


def m_withNumberFilter_4 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_name : JV := (JR.arg jargs 0)
    let mut l_operator : JV := (JR.arg jargs 1)
    let mut l_value : JV := (JR.arg jargs 2)
    let mut l_inverted : JV := (JR.arg jargs 3)
    let _ := (<- JR.call (<- JR.getField this "numberFilters") "add_1" #[(<- JR.arrayOf "L" #[l_name, l_operator, l_value, (<- JR.callStatic "Boolean" "toString_1" #[l_inverted])])])
    return this


def m_matchesNumbers_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_anyType : JV := (JR.arg jargs 0)
    for jeach56 in (<- JR.elements (<- JR.getField this "numberFilters")) do
        let mut l_filter : JV := jeach56
        let mut l_value : JV := (JR.asD (<- JR.callInherited this "GDInstruction" "numericVariable_2" #[l_anyType, (<- JR.aget l_filter (JV.int 0))]))
        if JR.truth (<- JR.eq (<- JR.callStatic "Boolean" "parseBoolean_1" #[(<- JR.aget l_filter (JV.int 3))]) (<- JR.callStatic "GDInstructionOperands" "compare_3" #[l_value, (<- JR.aget l_filter (JV.int 1)), (<- JR.callInherited this "GDInstruction" "number_1" #[(<- JR.aget l_filter (JV.int 2))])])) then
            return (JV.bool false)
        pure ()
    return (JV.bool true)


def m_withStringFilter_4 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_name : JV := (JR.arg jargs 0)
    let mut l_operator : JV := (JR.arg jargs 1)
    let mut l_text : JV := (JR.arg jargs 2)
    let mut l_inverted : JV := (JR.arg jargs 3)
    let _ := (<- JR.call (<- JR.getField this "stringFilters") "add_1" #[(<- JR.arrayOf "L" #[l_name, l_operator, l_text, (<- JR.callStatic "Boolean" "toString_1" #[l_inverted])])])
    return this


def m_withCaptionFilter_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_operator : JV := (JR.arg jargs 0)
    let mut l_text : JV := (JR.arg jargs 1)
    let mut l_inverted : JV := (JR.arg jargs 2)
    let _ := (<- JR.call (<- JR.getField this "captionFilters") "add_1" #[(<- JR.arrayOf "L" #[l_operator, l_text, (<- JR.callStatic "Boolean" "toString_1" #[l_inverted])])])
    return this


def m_matchesCaptions_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_layer : JV := (JR.arg jargs 0)
    for jeach57 in (<- JR.elements (<- JR.getField this "captionFilters")) do
        let mut l_filter : JV := jeach57
        let mut l_comparison : JV := (JR.asI (<- JR.call (<- JR.call l_layer "Text_0" #[]) "compareTo_1" #[(<- JR.callInherited this "GDInstruction" "text_1" #[(<- JR.aget l_filter (JV.int 1))])]))
        if JR.truth (<- JR.eq (<- JR.callStatic "Boolean" "parseBoolean_1" #[(<- JR.aget l_filter (JV.int 2))]) (<- JR.callStatic "GDInstructionOperands" "compare_3" #[l_comparison, (<- JR.aget l_filter (JV.int 0)), (JV.int 0)])) then
            return (JV.bool false)
        pure ()
    return (JV.bool true)


def m_matchesStrings_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_anyType : JV := (JR.arg jargs 0)
    for jeach58 in (<- JR.elements (<- JR.getField this "stringFilters")) do
        let mut l_filter : JV := jeach58
        let mut l_stored : JV := (<- JR.cond (<- JR.call (<- JR.getInherited this "GDInstruction" "variables") "has_2" #[l_anyType, (<- JR.aget l_filter (JV.int 0))]) (do pure (<- JR.call (<- JR.call (<- JR.getInherited this "GDInstruction" "variables") "get_2" #[l_anyType, (<- JR.aget l_filter (JV.int 0))]) "toString_0" #[])) (do pure (JV.str "")))
        if JR.truth (<- JR.eq (<- JR.callStatic "Boolean" "parseBoolean_1" #[(<- JR.aget l_filter (JV.int 3))]) (<- JR.callStatic "GDInstructionOperands" "compare_3" #[(<- JR.call l_stored "compareTo_1" #[(<- JR.callInherited this "GDInstruction" "text_1" #[(<- JR.aget l_filter (JV.int 2))])]), (<- JR.aget l_filter (JV.int 1)), (JV.int 0)])) then
            return (JV.bool false)
        pure ()
    return (JV.bool true)


def m_withAccumulatedForce_0 (this : JV) (jargs : Array JV) : JM JV := do
    JR.setField this "accumulatedForce" (JV.bool true)
    return this


def m_withBehaviorAction_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_node : JV := (JR.arg jargs 0)
    let mut l_defaults : JV := (JR.arg jargs 1)
    JR.setField this "behaviorAction" (JV.bool true)
    let _ := (<- JR.call (<- JR.getField this "behaviorExpressions") "put_2" #[(<- JR.getField this "type"), l_node])
    JR.setField this "behaviorDefaults" l_defaults
    return this


def m_withHealthDefaults_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_initial : JV := (JR.arg jargs 0)
    let mut l_maximum : JV := (JR.arg jargs 1)
    JR.setField this "healthDefaults" (<- JR.arrayOf "L" #[(<- JR.arrayOf "L" #[(JV.str "Health"), (JV.str "Number"), l_initial]), (<- JR.arrayOf "L" #[(JV.str "CurrentHealth"), (JV.str "Number"), l_initial]), (<- JR.arrayOf "L" #[(JV.str "MaxHealth"), (JV.str "Number"), l_maximum])])
    return this


def m_withSwipe_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_seconds : JV := (JR.asD (JR.arg jargs 0))
    let mut l_distance : JV := (JR.asD (JR.arg jargs 1))
    JR.setField this "swipeSeconds" (JR.asD l_seconds)
    JR.setField this "swipeDistance" (JR.asD l_distance)
    return this


def m_withBehaviorExpression_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_function : JV := (JR.arg jargs 0)
    let mut l_node : JV := (JR.arg jargs 1)
    let _ := (<- JR.call (<- JR.getField this "behaviorExpressions") "put_2" #[l_function, l_node])
    return this


def m_behaviorValue_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_layer : JV := (JR.arg jargs 0)
    let mut l_function : JV := (JR.arg jargs 1)
    let mut l_argument : JV := (JR.arg jargs 2)
    let mut l_name : JV := (<- JR.call l_function "replace_2" #[(JV.str "::this.gdUtil."), (JV.str "::")])
    if JR.truth (<- JR.call l_name "endsWith_1" #[(JV.str "::JoystickAngle")]) then
        return (JR.asD (<- JR.call (<- JR.getInherited this "GDInstruction" "state") "joystick_2" #[l_layer, (JV.bool true)]))
    if JR.truth (<- JR.call l_name "endsWith_1" #[(JV.str "::JoystickForce")]) then
        return (JR.asD (<- JR.call (<- JR.getInherited this "GDInstruction" "state") "joystick_2" #[l_layer, (JV.bool false)]))
    if JR.truth (<- JR.call l_name "endsWith_1" #[(JV.str ".ObjectStack::Height")]) then
        return (JR.asD (JR.toD (<- JR.call (<- JR.call (<- JR.getInherited this "GDInstruction" "state") "stack_1" #[l_layer]) "size_0" #[])))
    if JR.truth (<- JR.call l_name "endsWith_1" #[(JV.str ".ObjectStack::HeightOf")]) then
        let mut l_elements : JV := (<- JR.new "ArrayList" #[])
        let _ := (<- JR.callInherited this "GDInstruction" "collect_2" #[(<- JR.call l_argument "trim_0" #[]), l_elements])
        if JR.truth (<- JR.call l_elements "isEmpty_0" #[]) then
            return (JR.asD (JR.toD (JV.int (-1))))
        let mut l_stack : JV := (<- JR.call (<- JR.getInherited this "GDInstruction" "state") "stack_1" #[l_layer])
        if JR.truth (<- JR.cand (<- JR.lt (<- JR.getInherited this "GDInstruction" "selected") (<- JR.call (<- JR.getInherited this "GDInstruction" "selection") "size_0" #[])) (do pure (<- JR.call l_elements "contains_1" #[(<- JR.call (<- JR.getInherited this "GDInstruction" "selection") "get_1" #[(<- JR.getInherited this "GDInstruction" "selected")])]))) then
            return (JR.asD (<- JR.call l_stack "indexOf_1" #[(<- JR.call (<- JR.getInherited this "GDInstruction" "selection") "get_1" #[(<- JR.getInherited this "GDInstruction" "selected")])]))
        return (JR.asD (<- JR.call l_stack "indexOf_1" #[(<- JR.callInherited this "GDInstruction" "sourceLayer_1" #[l_elements])]))
    if JR.truth (<- JR.call l_name "endsWith_1" #[(JV.str ".ObjectSpawner::SpawnerCapacity")]) then
        return (JR.asD (JR.toD (<- JR.getField (<- JR.call (<- JR.getInherited this "GDInstruction" "state") "spawner_1" #[l_layer]) "capacity")))
    if JR.truth (<- JR.call l_name "endsWith_1" #[(JV.str ".ObjectSpawner::SpawnPeriod")]) then
        return (JR.asD (<- JR.getField (<- JR.call (<- JR.getInherited this "GDInstruction" "state") "spawner_1" #[l_layer]) "period"))
    if JR.truth (<- JR.cor (<- JR.call l_name "endsWith_1" #[(JV.str "::AimingAngle")]) (do pure (<- JR.call l_name "contains_1" #[(JV.str ".PlayingCard::")]))) then
        return (JR.asD (<- JR.callSuper "GDInstructionOperands" this "behaviorValue_3" #[l_layer, l_function, l_argument]))
    let mut l_expression : JV := (<- JR.call (<- JR.getField this "behaviorExpressions") "get_1" #[l_name])
    if JR.truth (<- JR.eq l_expression JV.null) then
        return (JR.asD (<- JR.callSuper "GDInstructionOperands" this "behaviorValue_3" #[l_layer, l_function, l_argument]))
    let mut l_behavior : JV := (<- JR.call l_name "substring_2" #[(<- JR.add (<- JR.call l_name "indexOf_1" #[(JV.char 46)]) (JV.int 1)), (<- JR.call l_name "indexOf_1" #[(JV.str "::")])])
    let mut l_arguments : JV := (<- JR.cond (<- JR.call l_argument "isEmpty_0" #[]) (do pure (<- JR.arrayOf "L" #[(JV.str ""), l_layer, l_behavior])) (do pure (<- JR.arrayOf "L" #[(JV.str ""), l_layer, l_behavior, (<- JR.callInherited this "GDInstruction" "number_1" #[l_argument])])))
    let _ := (<- JR.call l_expression "processExtensionParams_4" #[l_arguments, (<- JR.newArray "I" 1 #[(<- JR.alen l_arguments)]), (<- JR.newArray "J" 1 #[(<- JR.alen l_arguments)]), (<- JR.newArray "F" 1 #[(<- JR.alen l_arguments)])])
    return (JR.asD (<- JR.call ((<- JR.call l_expression "getReturnValue_0" #[])) "doubleValue_0" #[]))


def m_withButtonFilter_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_type : JV := (JR.arg jargs 0)
    let mut l_inverted : JV := (JR.arg jargs 1)
    JR.setField this "buttonFilter" l_type
    JR.setField this "buttonInverted" l_inverted
    return this


def m_buttonMatches_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_layer : JV := (JR.arg jargs 0)
    let mut l_type : JV := (JR.arg jargs 1)
    if JR.truth (JR.not (<- JR.call (<- JR.getInherited this "GDInstruction" "state") "layerVisible_1" #[(<- JR.getField (<- JR.getField l_layer "gdObject") "gdLayerName")])) then
        return (JV.bool false)
    if JR.truth (<- JR.call l_type "endsWith_1" #[(JV.str "::IsClicked")]) then
        return (<- JR.call (<- JR.getInherited this "GDInstruction" "state") "clicked_1" #[l_layer])
    if JR.truth (<- JR.call l_type "endsWith_1" #[(JV.str "::IsPressed")]) then
        return (<- JR.call (<- JR.getInherited this "GDInstruction" "state") "pressing_1" #[l_layer])
    if JR.truth (<- JR.call l_type "endsWith_1" #[(JV.str "::IsPressedOutside")]) then
        return (<- JR.call (<- JR.getInherited this "GDInstruction" "state") "pressedOutside_1" #[l_layer])
    let mut l_over : JV := (<- JR.call (<- JR.getInherited this "GDInstruction" "state") "hovered_3" #[l_layer, (<- JR.call (<- JR.getInherited this "GDInstruction" "util") "MouseX_0" #[]), (<- JR.call (<- JR.getInherited this "GDInstruction" "util") "MouseY_0" #[])])
    if JR.truth (<- JR.call l_type "endsWith_1" #[(JV.str "::IsHovered")]) then
        return (<- JR.cand l_over (do pure (JR.not (<- JR.call (<- JR.getInherited this "GDInstruction" "state") "pressing_1" #[l_layer]))))
    return (<- JR.cand (<- JR.cand (JR.not l_over) (do pure (JR.not (<- JR.call (<- JR.getInherited this "GDInstruction" "state") "pressing_1" #[l_layer])))) (do pure (JR.not (<- JR.call (<- JR.getInherited this "GDInstruction" "state") "pressedOutside_1" #[l_layer]))))


def m_withPointerSelection_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_name : JV := (JR.arg jargs 0)
    JR.setInherited this "GDInstruction" "pointerSelection" l_name
    return this


def m_withCollisionOrigin_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_x : JV := (JR.asD (JR.arg jargs 0))
    let mut l_y : JV := (JR.asD (JR.arg jargs 1))
    JR.setField this "originX" (JR.asD l_x)
    JR.setField this "originY" (JR.asD l_y)
    return this


def m_withPointerSource_0 (this : JV) (jargs : Array JV) : JM JV := do
    JR.setInherited this "GDInstruction" "pointerSource" (JV.bool true)
    return this


def m_withPointerFilter_0 (this : JV) (jargs : Array JV) : JM JV := do
    JR.setField this "pointerFilter" (JV.bool true)
    return this


def m_withCreatedMarchingField_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_width : JV := (JR.asI (JR.arg jargs 0))
    let mut l_height : JV := (JR.asI (JR.arg jargs 1))
    JR.setField this "fieldCellWidth" (JR.asI l_width)
    JR.setField this "fieldCellHeight" (JR.asI l_height)
    return (<- JR.call this "withNewestInstance_0" #[])


def m_withNewestStackMember_0 (this : JV) (jargs : Array JV) : JM JV := do
    JR.setField this "newestStackMember" (JV.bool true)
    return this


def m_withCreatedOrbitTarget_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.call this "withNewestInstance_0" #[])


def m_withNewestInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    JR.setField this "createdOrbitTarget" (JV.bool true)
    return this


def m_withPlatformCollisionSelection_0 (this : JV) (jargs : Array JV) : JM JV := do
    JR.setField this "platformCollisionSelection" (JV.bool true)
    return this


def m_withIteratedCollisionTarget_0 (this : JV) (jargs : Array JV) : JM JV := do
    JR.setField this "iteratedCollisionTarget" (JV.bool true)
    return this


def m_withCollisionSlot_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_slot : JV := (JR.asI (JR.arg jargs 0))
    JR.setField this "collisionSlot" (JR.asI l_slot)
    return this


def m_tileOverlap_5 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_map : JV := (JR.arg jargs 0)
    let mut l_left : JV := (JR.asD (JR.arg jargs 1))
    let mut l_top : JV := (JR.asD (JR.arg jargs 2))
    let mut l_right : JV := (JR.asD (JR.arg jargs 3))
    let mut l_bottom : JV := (JR.asD (JR.arg jargs 4))
    let mut l_surfaces : JV := (<- JR.getField l_map "tileSurfaces")
    if true then
        let mut l_i : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_i (<- JR.alen l_surfaces))) then break
            if JR.truth (<- JR.cand (<- JR.cand (<- JR.cand (<- JR.gt l_right (<- JR.add (<- JR.call l_map "getXP_0" #[]) (<- JR.aget l_surfaces l_i))) (do pure (<- JR.gt l_bottom (<- JR.add (<- JR.call l_map "getYP_0" #[]) (<- JR.aget l_surfaces (<- JR.add l_i (JV.int 1))))))) (do pure (<- JR.lt l_left (<- JR.add (<- JR.call l_map "getXP_0" #[]) (<- JR.aget l_surfaces (<- JR.add l_i (JV.int 2))))))) (do pure (<- JR.lt l_top (<- JR.add (<- JR.call l_map "getYP_0" #[]) (<- JR.aget l_surfaces (<- JR.add l_i (JV.int 3))))))) then
                return (JV.bool true)
            l_i := (JR.castLike l_i (<- JR.add l_i (JV.int 4)))
            pure ()
        pure ()
    return (JV.bool false)


def m_intersectsTiles_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_map : JV := (JR.arg jargs 0)
    let mut l_other : JV := (JR.arg jargs 1)
    let mut l_surfaces : JV := (<- JR.getField l_other "tileSurfaces")
    if JR.truth (<- JR.eq l_surfaces (<- JR.getStatic "GDGameLayer" "NO_TILE_SURFACES")) then
        return (<- JR.callStatic "GDInstruction" "tileOverlap_5" #[l_map, (<- JR.callStatic "GDInstructionOperands" "property_2" #[(<- JR.getField l_other "gdObject"), (JV.str "BoundingBoxLeft")]), (<- JR.callStatic "GDInstructionOperands" "property_2" #[(<- JR.getField l_other "gdObject"), (JV.str "BoundingBoxTop")]), (<- JR.callStatic "GDInstructionOperands" "property_2" #[(<- JR.getField l_other "gdObject"), (JV.str "BoundingBoxRight")]), (<- JR.callStatic "GDInstructionOperands" "property_2" #[(<- JR.getField l_other "gdObject"), (JV.str "BoundingBoxBottom")])])
    if true then
        let mut l_i : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_i (<- JR.alen l_surfaces))) then break
            if JR.truth (<- JR.callStatic "GDInstruction" "tileOverlap_5" #[l_map, (<- JR.add (<- JR.call l_other "getXP_0" #[]) (<- JR.aget l_surfaces l_i)), (<- JR.add (<- JR.call l_other "getYP_0" #[]) (<- JR.aget l_surfaces (<- JR.add l_i (JV.int 1)))), (<- JR.add (<- JR.call l_other "getXP_0" #[]) (<- JR.aget l_surfaces (<- JR.add l_i (JV.int 2)))), (<- JR.add (<- JR.call l_other "getYP_0" #[]) (<- JR.aget l_surfaces (<- JR.add l_i (JV.int 3))))]) then
                return (JV.bool true)
            l_i := (JR.castLike l_i (<- JR.add l_i (JV.int 4)))
            pure ()
        pure ()
    return (JV.bool false)


def m_orbitContact_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_surface : JV := (JR.arg jargs 0)
    let mut l_moving : JV := (JR.arg jargs 1)
    let mut l_contact : JV := (JR.arg jargs 2)
    let mut l_angle : JV := (JR.asD (<- JR.callStatic "Math" "toRadians_1" #[(<- JR.call l_surface "Angle_0" #[])]))
    let mut l_cos : JV := (JR.asD (<- JR.callStatic "Math" "cos_1" #[l_angle]))
    let mut l_sin : JV := (JR.asD (<- JR.callStatic "Math" "sin_1" #[l_angle]))
    let mut l_dx : JV := (JR.asD (JR.toD (<- JR.sub (<- JR.call l_moving "CenterX_0" #[]) (<- JR.call l_surface "CenterX_0" #[]))))
    let mut l_dy : JV := (JR.asD (JR.toD (<- JR.sub (<- JR.call l_moving "CenterY_0" #[]) (<- JR.call l_surface "CenterY_0" #[]))))
    let mut l_c : JV := (JR.asD (<- JR.callStatic "Math" "abs_1" #[l_cos]))
    let mut l_s : JV := (JR.asD (<- JR.callStatic "Math" "abs_1" #[l_sin]))
    if JR.truth (<- JR.cor (<- JR.gt (<- JR.mul (JV.int 2) (<- JR.callStatic "Math" "abs_1" #[l_dx])) (<- JR.add (<- JR.add (JR.toD (<- JR.getField l_moving "width")) (<- JR.mul l_c (JR.toD (<- JR.getField l_surface "width")))) (<- JR.mul l_s (JR.toD (<- JR.getField l_surface "height"))))) (do pure (<- JR.gt (<- JR.mul (JV.int 2) (<- JR.callStatic "Math" "abs_1" #[l_dy])) (<- JR.add (<- JR.add (JR.toD (<- JR.getField l_moving "height")) (<- JR.mul l_s (JR.toD (<- JR.getField l_surface "width")))) (<- JR.mul l_c (JR.toD (<- JR.getField l_surface "height"))))))) then
        return (JV.bool false)
    let mut l_u : JV := (JR.asD (<- JR.add (<- JR.mul l_dx l_cos) (<- JR.mul l_dy l_sin)))
    let mut l_v : JV := (JR.asD (<- JR.sub (<- JR.mul l_dy l_cos) (<- JR.mul l_dx l_sin)))
    let mut l_along : JV := (JR.asD (<- JR.sub (<- JR.mul ((<- JR.add (<- JR.add (JR.toD (<- JR.getField l_surface "width")) (<- JR.mul l_c (JR.toD (<- JR.getField l_moving "width")))) (<- JR.mul l_s (JR.toD (<- JR.getField l_moving "height"))))) (JV.double 0.5)) (<- JR.callStatic "Math" "abs_1" #[l_u])))
    let mut l_across : JV := (JR.asD (<- JR.sub (<- JR.mul ((<- JR.add (<- JR.add (JR.toD (<- JR.getField l_surface "height")) (<- JR.mul l_s (JR.toD (<- JR.getField l_moving "width")))) (<- JR.mul l_c (JR.toD (<- JR.getField l_moving "height"))))) (JV.double 0.5)) (<- JR.callStatic "Math" "abs_1" #[l_v])))
    if JR.truth (<- JR.cor (<- JR.lt l_along (JV.double 0.0)) (do pure (<- JR.lt l_across (JV.double 0.0)))) then
        return (JV.bool false)
    if JR.truth (<- JR.eq (<- JR.alen l_contact) (JV.int 3)) then
        let mut l_sign : JV := (JR.asD (<- JR.callStatic "Math" "copySign_2" #[(JV.double 1.0), (<- JR.cond (<- JR.lt l_along l_across) (do pure l_u) (do pure l_v))]))
        JR.aset l_contact (JV.int 0) (JR.asD (<- JR.mul l_sign ((<- JR.cond (<- JR.lt l_along l_across) (do pure l_cos) (do pure (JR.neg l_sin))))))
        JR.aset l_contact (JV.int 1) (JR.asD (<- JR.mul l_sign ((<- JR.cond (<- JR.lt l_along l_across) (do pure l_sin) (do pure l_cos)))))
        JR.aset l_contact (JV.int 2) (JR.asD (<- JR.add (<- JR.callStatic "Math" "min_2" #[l_along, l_across]) (JV.int 1)))
        pure ()
    return (JV.bool true)


def m_fieldContact_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_field : JV := (JR.arg jargs 0)
    let mut l_body : JV := (JR.arg jargs 1)
    let mut l_displacement : JV := (JR.arg jargs 2)
    let mut l_left : JV := (JR.asD (<- JR.callStatic "GDInstructionOperands" "edgeCoordinate_2" #[l_body, (JV.str "BoundingBoxLeft")]))
    let mut l_right : JV := (JR.asD (<- JR.callStatic "GDInstructionOperands" "edgeCoordinate_2" #[l_body, (JV.str "BoundingBoxRight")]))
    let mut l_top : JV := (JR.asD (<- JR.callStatic "GDInstructionOperands" "edgeCoordinate_2" #[l_body, (JV.str "BoundingBoxTop")]))
    let mut l_bottom : JV := (JR.asD (<- JR.callStatic "GDInstructionOperands" "edgeCoordinate_2" #[l_body, (JV.str "BoundingBoxBottom")]))
    let mut l_west : JV := (JR.asD (JV.double 0.0))
    let mut l_east : JV := (JR.asD (JV.double 0.0))
    let mut l_north : JV := (JR.asD (JV.double 0.0))
    let mut l_south : JV := (JR.asD (JV.double 0.0))
    let mut l_bounds : JV := (<- JR.call l_field "hitboxes_0" #[])
    if true then
        let mut l_i : JV := (JR.asI (JV.int 0))
        let mut jfor17 := true
        repeat
            if !jfor17 then
                l_i := (JR.castLike l_i (<- JR.add l_i (JV.int 4)))
                pure ()
            jfor17 := false
            if !(JR.truth (<- JR.lt l_i (<- JR.alen l_bounds))) then break
            let mut l_x : JV := (JR.asI (<- JR.aget l_bounds l_i))
            let mut l_y : JV := (JR.asI (<- JR.aget l_bounds (<- JR.add l_i (JV.int 1))))
            let mut l_endX : JV := (JR.asI (<- JR.add l_x (<- JR.aget l_bounds (<- JR.add l_i (JV.int 2)))))
            let mut l_endY : JV := (JR.asI (<- JR.add l_y (<- JR.aget l_bounds (<- JR.add l_i (JV.int 3)))))
            if JR.truth (<- JR.cor (<- JR.cor (<- JR.cor (<- JR.le l_right (JR.toD l_x)) (do pure (<- JR.ge l_left (JR.toD l_endX)))) (do pure (<- JR.ge l_top (JR.toD l_endY)))) (do pure (<- JR.le l_bottom (JR.toD l_y)))) then
                continue
            if JR.truth (<- JR.eq (<- JR.alen l_displacement) (JV.int 0)) then
                return (JV.bool true)
            l_west := (JR.asD (<- JR.callStatic "Math" "max_2" #[l_west, (<- JR.sub l_right (JR.toD l_x))]))
            l_east := (JR.asD (<- JR.callStatic "Math" "max_2" #[l_east, (<- JR.sub (JR.toD l_endX) l_left)]))
            l_north := (JR.asD (<- JR.callStatic "Math" "max_2" #[l_north, (<- JR.sub l_bottom (JR.toD l_y))]))
            l_south := (JR.asD (<- JR.callStatic "Math" "max_2" #[l_south, (<- JR.sub (JR.toD l_endY) l_top)]))
            pure ()
        pure ()
    if JR.truth (<- JR.eq l_west (JV.double 0.0)) then
        return (JV.bool false)
    let mut l_dx : JV := (JR.asD (<- JR.cond (<- JR.lt l_west l_east) (do pure (JR.neg (<- JR.callStatic "Math" "ceil_1" #[l_west]))) (do pure (<- JR.callStatic "Math" "ceil_1" #[l_east]))))
    let mut l_dy : JV := (JR.asD (<- JR.cond (<- JR.lt l_north l_south) (do pure (JR.neg (<- JR.callStatic "Math" "ceil_1" #[l_north]))) (do pure (<- JR.callStatic "Math" "ceil_1" #[l_south]))))
    JR.aset l_displacement (JV.int 0) (JR.asD (<- JR.cond (<- JR.lt (<- JR.callStatic "Math" "abs_1" #[l_dx]) (<- JR.callStatic "Math" "abs_1" #[l_dy])) (do pure l_dx) (do pure (JV.int 0))))
    JR.aset l_displacement (JV.int 1) (JR.asD (<- JR.cond (<- JR.lt (<- JR.callStatic "Math" "abs_1" #[l_dx]) (<- JR.callStatic "Math" "abs_1" #[l_dy])) (do pure (JV.int 0)) (do pure l_dy)))
    return (JV.bool true)


def m_intersects_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_first : JV := (JR.arg jargs 0)
    let mut l_second : JV := (JR.arg jargs 1)
    if JR.truth (<- JR.cor (<- JR.cor (<- JR.eq l_first l_second) (do pure (<- JR.call l_first "isDestroyed_0" #[]))) (do pure (<- JR.call l_second "isDestroyed_0" #[]))) then
        return (JV.bool false)
    if JR.truth (<- JR.ne (<- JR.getField l_first "field") (<- JR.getStatic "GDMarchingField" "EMPTY")) then
        return (<- JR.callStatic "GDInstruction" "fieldContact_3" #[(<- JR.getField l_first "field"), l_second, (<- JR.getStatic "GDInstruction" "NO_CONTACT")])
    if JR.truth (<- JR.ne (<- JR.getField l_second "field") (<- JR.getStatic "GDMarchingField" "EMPTY")) then
        return (<- JR.callStatic "GDInstruction" "fieldContact_3" #[(<- JR.getField l_second "field"), l_first, (<- JR.getStatic "GDInstruction" "NO_CONTACT")])
    if JR.truth (<- JR.cand (<- JR.call l_first "hasPathBox_0" #[]) (do pure (<- JR.call l_second "hasPathBox_0" #[]))) then
        return (<- JR.call l_first "pathContact_1" #[l_second])
    let mut l_a : JV := (<- JR.getField l_first "gdObject")
    let mut l_b : JV := (<- JR.getField l_second "gdObject")
    if JR.truth (<- JR.cand (<- JR.getField l_b "orbitSurface") (do pure (<- JR.eq (JR.toI (<- JR.call l_a "Angle_0" #[])) (JV.int 0)))) then
        return (<- JR.callStatic "GDInstruction" "orbitContact_3" #[l_b, l_a, (<- JR.getStatic "GDInstruction" "NO_CONTACT")])
    if JR.truth (<- JR.cand (<- JR.getField l_a "orbitSurface") (do pure (<- JR.eq (JR.toI (<- JR.call l_b "Angle_0" #[])) (JV.int 0)))) then
        return (<- JR.callStatic "GDInstruction" "orbitContact_3" #[l_a, l_b, (<- JR.getStatic "GDInstruction" "NO_CONTACT")])
    if JR.truth (<- JR.cand (<- JR.cand (<- JR.cand (<- JR.cand (<- JR.cand (<- JR.eq (JR.toI (<- JR.call l_a "Angle_0" #[])) (JV.int 0)) (do pure (<- JR.eq (JR.toI (<- JR.call l_b "Angle_0" #[])) (JV.int 0)))) (do pure (<- JR.gt (<- JR.getField l_a "width") (JV.int 0)))) (do pure (<- JR.gt (<- JR.getField l_a "height") (JV.int 0)))) (do pure (<- JR.gt (<- JR.getField l_b "width") (JV.int 0)))) (do pure (<- JR.gt (<- JR.getField l_b "height") (JV.int 0)))) then
        if JR.truth (<- JR.cand (<- JR.gt (<- JR.alen (<- JR.call l_a "collisionParts_0" #[])) (JV.int 0)) (do pure (<- JR.eq (<- JR.alen (<- JR.call l_b "collisionParts_0" #[])) (JV.int 0)))) then
            return (<- JR.call l_a "intersectsCenteredParts_1" #[l_b])
        if JR.truth (<- JR.cand (<- JR.gt (<- JR.alen (<- JR.call l_b "collisionParts_0" #[])) (JV.int 0)) (do pure (<- JR.eq (<- JR.alen (<- JR.call l_a "collisionParts_0" #[])) (JV.int 0)))) then
            return (<- JR.call l_b "intersectsCenteredParts_1" #[l_a])
        pure ()
    if JR.truth (<- JR.cand (<- JR.cand (<- JR.cand (<- JR.cand (<- JR.gt (<- JR.getField l_a "width") (JV.int 0)) (do pure (<- JR.gt (<- JR.getField l_b "width") (JV.int 0)))) (do pure (<- JR.gt (<- JR.getField l_a "height") (JV.int 0)))) (do pure (<- JR.gt (<- JR.getField l_b "height") (JV.int 0)))) (do pure ((<- JR.cor (<- JR.cor (<- JR.cor (<- JR.lt (<- JR.callStatic "GDInstructionOperands" "property_2" #[l_a, (JV.str "BoundingBoxRight")]) (<- JR.callStatic "GDInstructionOperands" "property_2" #[l_b, (JV.str "BoundingBoxLeft")])) (do pure (<- JR.lt (<- JR.callStatic "GDInstructionOperands" "property_2" #[l_b, (JV.str "BoundingBoxRight")]) (<- JR.callStatic "GDInstructionOperands" "property_2" #[l_a, (JV.str "BoundingBoxLeft")])))) (do pure (<- JR.lt (<- JR.callStatic "GDInstructionOperands" "property_2" #[l_a, (JV.str "BoundingBoxBottom")]) (<- JR.callStatic "GDInstructionOperands" "property_2" #[l_b, (JV.str "BoundingBoxTop")])))) (do pure (<- JR.lt (<- JR.callStatic "GDInstructionOperands" "property_2" #[l_b, (JV.str "BoundingBoxBottom")]) (<- JR.callStatic "GDInstructionOperands" "property_2" #[l_a, (JV.str "BoundingBoxTop")]))))))) then
        return (JV.bool false)
    if JR.truth (<- JR.ne (<- JR.getField l_first "tileSurfaces") (<- JR.getStatic "GDGameLayer" "NO_TILE_SURFACES")) then
        return (<- JR.callStatic "GDInstruction" "intersectsTiles_2" #[l_first, l_second])
    if JR.truth (<- JR.ne (<- JR.getField l_second "tileSurfaces") (<- JR.getStatic "GDGameLayer" "NO_TILE_SURFACES")) then
        return (<- JR.callStatic "GDInstruction" "intersectsTiles_2" #[l_second, l_first])
    if JR.truth (<- JR.cand (<- JR.cand (<- JR.cand (<- JR.eq (<- JR.getField l_b "width") (JV.int 0)) (do pure (<- JR.eq (<- JR.getField l_b "height") (JV.int 0)))) (do pure (<- JR.gt (<- JR.getField l_a "width") (JV.int 0)))) (do pure (<- JR.gt (<- JR.getField l_a "height") (JV.int 0)))) then
        return (<- JR.call (<- JR.call l_second "getCollidableInferface_0" #[]) "isCollision_2" #[l_second, l_first])
    return (<- JR.call (<- JR.call l_first "getCollidableInferface_0" #[]) "isCollision_2" #[l_first, l_second])


def m_restrictLinkSource_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_layers : JV := (JR.arg jargs 0)
    let mut l_source : JV := (JR.arg jargs 1)
    if JR.truth (<- JR.call l_layers "contains_1" #[l_source]) then
        let _ := (<- JR.call l_layers "clear_0" #[])
        let _ := (<- JR.call l_layers "add_1" #[l_source])
        pure ()
    pure JV.null


def m_followRectangleBorder_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_picked : JV := (JR.arg jargs 0)
    let _ := (<- JR.callInherited this "GDInstruction" "collect_2" #[(<- JR.call this "p_1" #[(JV.int 1)]), (<- JR.getInherited this "GDInstruction" "selection")])
    if JR.truth (<- JR.eq (<- JR.alen l_picked) (JV.int 1)) then
        let _ := (<- JR.callStatic "GDInstruction" "restrictLinkSource_2" #[(<- JR.getInherited this "GDInstruction" "selection"), (<- JR.aget l_picked (JV.int 0))])
        pure ()
    let mut l_centers : JV := (<- JR.new "ArrayList" #[])
    let _ := (<- JR.callInherited this "GDInstruction" "collect_2" #[(<- JR.call this "p_1" #[(JV.int 3)]), l_centers])
    let mut l_chooseCorner : JV := (<- JR.call (<- JR.getField this "type") "equals_1" #[(JV.str "RectangleMovement::MoveToNearestCorner")])
    for jeach59 in (<- JR.elements (<- JR.getInherited this "GDInstruction" "selection")) do
        let mut l_moving : JV := jeach59
        if JR.truth (<- JR.cor (<- JR.call l_moving "isDestroyed_0" #[]) (do pure (<- JR.eq (<- JR.getField l_moving "rectanglePath") (<- JR.getStatic "GDRectanglePath" "EMPTY")))) then
            continue
        let mut l_selectedCenter : JV := (JR.asI (JV.int (-1)))
        let mut l_distance : JV := (JR.asD (<- JR.getStatic "Double" "POSITIVE_INFINITY"))
        if true then
            let mut l_i : JV := (JR.asI (JV.int 0))
            let mut jfor18 := true
            repeat
                if !jfor18 then
                    l_i := (JR.inc l_i)
                    pure ()
                jfor18 := false
                if !(JR.truth (<- JR.lt l_i (<- JR.call l_centers "size_0" #[]))) then break
                let mut l_center : JV := (<- JR.call l_centers "get_1" #[l_i])
                if JR.truth (<- JR.cor (<- JR.eq l_moving l_center) (do pure (<- JR.call l_center "isDestroyed_0" #[]))) then
                    continue
                if JR.truth (<- JR.call (<- JR.getField l_moving "linkedGDGameLayerList") "contains_1" #[l_center]) then
                    l_selectedCenter := (JR.asI l_i)
                    break
                let mut l_nextDistance : JV := (JR.asD (<- JR.callStatic "GDInstructionOperands" "distanceToClosestEdge_2" #[l_center, l_moving]))
                if JR.truth (<- JR.lt l_nextDistance l_distance) then
                    l_distance := (JR.asD l_nextDistance)
                    l_selectedCenter := (JR.asI l_i)
                    pure ()
                pure ()
            pure ()
        if JR.truth (<- JR.lt l_selectedCenter (JV.int 0)) then
            continue
        let mut l_center : JV := (<- JR.call l_centers "get_1" #[l_selectedCenter])
        if JR.truth (JR.not (<- JR.call (<- JR.getField l_moving "linkedGDGameLayerList") "contains_1" #[l_center])) then
            let _ := (<- JR.callStatic "GDInstruction" "link_2" #[l_moving, l_center])
            let _ := (<- JR.call (<- JR.getInherited this "GDInstruction" "variables") "set_3" #[(<- JR.getField l_moving "gdObject"), (JV.str "__RectangleMovement.Linked"), (JV.bool true)])
            let _ := (<- JR.call (<- JR.getInherited this "GDInstruction" "variables") "set_3" #[(<- JR.getField l_moving "gdObject"), (JV.str "__RectangleMovement.DistanceToClosestEdge"), l_distance])
            pure ()
        let mut l_path : JV := (<- JR.getField l_moving "rectanglePath")
        let _ := (<- JR.call l_path "set_2" #[(JV.str "SetLeft"), (<- JR.callStatic "GDInstructionOperands" "edgeCoordinate_2" #[l_center, (JV.str "BoundingBoxLeft")])])
        let _ := (<- JR.call l_path "set_2" #[(JV.str "SetRight"), (<- JR.callStatic "GDInstructionOperands" "edgeCoordinate_2" #[l_center, (JV.str "BoundingBoxRight")])])
        let _ := (<- JR.call l_path "set_2" #[(JV.str "SetTop"), (<- JR.callStatic "GDInstructionOperands" "edgeCoordinate_2" #[l_center, (JV.str "BoundingBoxTop")])])
        let _ := (<- JR.call l_path "set_2" #[(JV.str "SetBottom"), (<- JR.callStatic "GDInstructionOperands" "edgeCoordinate_2" #[l_center, (JV.str "BoundingBoxBottom")])])
        if JR.truth l_chooseCorner then
            let _ := (<- JR.call l_path "nearestCorner_2" #[(<- JR.callStatic "GDInstructionOperands" "movingCenter_2" #[l_moving, (JV.bool true)]), (<- JR.callStatic "GDInstructionOperands" "movingCenter_2" #[l_moving, (JV.bool false)])])
            pure ()
        pure ()
    return (JV.bool true)


def m_withUnlinkOnDelete_0 (this : JV) (jargs : Array JV) : JM JV := do
    JR.setField this "unlinkOnDelete" (JV.bool true)
    return this


def m_unlinkAll_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_owner : JV := (JR.arg jargs 0)
    let mut l_links : JV := (<- JR.getField l_owner "linkedGDGameLayerList")
    if true then
        let mut l_n : JV := (JR.asI (<- JR.sub (<- JR.call l_links "size_0" #[]) (JV.int 1)))
        repeat
            if !(JR.truth (<- JR.ge l_n (JV.int 0))) then break
            let mut l_partner : JV := (<- JR.call l_links "get_1" #[l_n])
            let _ := (<- JR.call (<- JR.getField l_partner "linkedGDGameLayerList") "remove_1" #[l_owner])
            l_n := (JR.dec l_n)
            pure ()
        pure ()
    let _ := (<- JR.call l_links "clear_0" #[])
    pure JV.null


def m_link_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_first : JV := (JR.arg jargs 0)
    let mut l_second : JV := (JR.arg jargs 1)
    if JR.truth (<- JR.cor (<- JR.cor (<- JR.eq l_first l_second) (do pure (<- JR.call l_first "isDestroyed_0" #[]))) (do pure (<- JR.call l_second "isDestroyed_0" #[]))) then
        return JV.null
    if JR.truth (JR.not (<- JR.call (<- JR.getField l_first "linkedGDGameLayerList") "contains_1" #[l_second])) then
        let _ := (<- JR.call (<- JR.getField l_first "linkedGDGameLayerList") "add_1" #[l_second])
        pure ()
    if JR.truth (JR.not (<- JR.call (<- JR.getField l_second "linkedGDGameLayerList") "contains_1" #[l_first])) then
        let _ := (<- JR.call (<- JR.getField l_second "linkedGDGameLayerList") "add_1" #[l_first])
        pure ()
    pure JV.null


def m_bombCoordinate_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_position : JV := (JR.asI (JR.arg jargs 0))
    return (JR.asI (<- JR.mul (JR.toI (<- JR.callStatic "Math" "round_1" #[(<- JR.div (JR.toD l_position) (JR.toD (<- JR.getStatic "GDInstruction" "BOMB_CELL")))])) (<- JR.getStatic "GDInstruction" "BOMB_CELL")))


def m_canPutBomb_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_player : JV := (JR.arg jargs 0)
    let mut l_settings : JV := (<- JR.concat (<- JR.concat (JV.str "__behavior.") (<- JR.call this "p_1" #[(JV.int 1)])) (JV.str "."))
    let mut l_capacity : JV := (JR.asI (JR.toI (<- JR.callInherited this "GDInstruction" "numericVariable_2" #[(<- JR.getField l_player "gdObject"), (<- JR.concat l_settings (JV.str "BombCapacity"))])))
    let mut l_id : JV := (JR.asI (JR.toI (<- JR.callInherited this "GDInstruction" "numericVariable_2" #[(<- JR.getField l_player "gdObject"), (<- JR.concat l_settings (JV.str "Id"))])))
    let mut l_x : JV := (JR.asI (<- JR.callStatic "GDInstruction" "bombCoordinate_1" #[(<- JR.call (<- JR.getField l_player "gdObject") "X_0" #[])]))
    let mut l_y : JV := (JR.asI (<- JR.callStatic "GDInstruction" "bombCoordinate_1" #[(<- JR.call (<- JR.getField l_player "gdObject") "Y_0" #[])]))
    let _ := (<- JR.callInherited this "GDInstruction" "collectScene_2" #[(<- JR.call this "p_1" #[(JV.int 2)]), (<- JR.getField (<- JR.getInherited this "GDInstruction" "state") "bombCandidates")])
    let mut l_owned : JV := (JR.asI (JV.int 0))
    for jeach60 in (<- JR.elements (<- JR.getField (<- JR.getInherited this "GDInstruction" "state") "bombCandidates")) do
        let mut l_bomb : JV := jeach60
        if JR.truth (<- JR.call l_bomb "isDestroyed_0" #[]) then
            continue
        if JR.truth (<- JR.cand (<- JR.eq (<- JR.call (<- JR.getField l_bomb "gdObject") "X_0" #[]) l_x) (do pure (<- JR.eq (<- JR.call (<- JR.getField l_bomb "gdObject") "Y_0" #[]) l_y))) then
            return (JV.bool false)
        if JR.truth (<- JR.eq (<- JR.callInherited this "GDInstruction" "numericVariable_2" #[(<- JR.getField l_bomb "gdObject"), (<- JR.concat (<- JR.concat (JV.str "__behavior.") (<- JR.call this "p_1" #[(JV.int 3)])) (JV.str ".PlayerId"))]) (JR.toD l_id)) then
            l_owned := (JR.inc l_owned)
            pure ()
        pure ()
    return (<- JR.lt l_owned l_capacity)


def m_putBomb_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_player : JV := (JR.arg jargs 0)
    let mut l_factory : JV := (<- JR.call (<- JR.getField this "namedObjects") "get_1" #[(<- JR.call this "p_1" #[(JV.int 2)])])
    if JR.truth (<- JR.cor (<- JR.eq l_factory JV.null) (do pure (JR.not (<- JR.call this "canPutBomb_1" #[l_player])))) then
        return JV.null
    let mut l_settings : JV := (<- JR.concat (<- JR.concat (JV.str "__behavior.") (<- JR.call this "p_1" #[(JV.int 1)])) (JV.str "."))
    let mut l_id : JV := (JR.asI (JR.toI (<- JR.callInherited this "GDInstruction" "numericVariable_2" #[(<- JR.getField l_player "gdObject"), (<- JR.concat l_settings (JV.str "Id"))])))
    let mut l_range : JV := (JR.asI (JR.toI (<- JR.callInherited this "GDInstruction" "numericVariable_2" #[(<- JR.getField l_player "gdObject"), (<- JR.concat l_settings (JV.str "BombRange"))])))
    let mut l_x : JV := (JR.asI (<- JR.callStatic "GDInstruction" "bombCoordinate_1" #[(<- JR.call (<- JR.getField l_player "gdObject") "X_0" #[])]))
    let mut l_y : JV := (JR.asI (<- JR.callStatic "GDInstruction" "bombCoordinate_1" #[(<- JR.call (<- JR.getField l_player "gdObject") "Y_0" #[])]))
    let mut l_bomb : JV := (<- JR.call l_factory "create_4" #[(<- JR.getInherited this "GDInstruction" "state"), l_x, l_y, (JV.str "")])
    let mut l_behavior : JV := (<- JR.concat (<- JR.concat (JV.str "__behavior.") (<- JR.call this "p_1" #[(JV.int 3)])) (JV.str "."))
    let _ := (<- JR.call (<- JR.getInherited this "GDInstruction" "variables") "set_3" #[(<- JR.getField l_bomb "gdObject"), (<- JR.concat l_behavior (JV.str "PlayerId")), l_id])
    let _ := (<- JR.call (<- JR.getInherited this "GDInstruction" "variables") "set_3" #[(<- JR.getField l_bomb "gdObject"), (<- JR.concat (<- JR.call this "p_1" #[(JV.int 3)]) (JV.str "::PlayerId")), l_id])
    let _ := (<- JR.call (<- JR.getInherited this "GDInstruction" "variables") "set_3" #[(<- JR.getField l_bomb "gdObject"), (<- JR.concat l_behavior (JV.str "ExplosionRange")), l_range])
    let _ := (<- JR.call (<- JR.getInherited this "GDInstruction" "variables") "set_3" #[(<- JR.getField l_bomb "gdObject"), (<- JR.concat (JV.str "IsOverlaping.") l_id), (JV.bool true)])
    let _ := (<- JR.call (<- JR.getInherited this "GDInstruction" "state") "resetObjectTimer_2" #[l_bomb, (JV.str "Detonator")])
    JR.setField (<- JR.getField l_bomb "gdObject") "zOrder" (JR.asI (<- JR.add (<- JR.add (<- JR.getField (<- JR.getField l_bomb "gdObject") "placementDepthBase") l_y) (<- JR.getStatic "GDInstruction" "BOMB_DEPTH")))
    let _ := (<- JR.call l_bomb "moveDXYZ_3" #[(JV.int 0), (JV.int 0), (<- JR.sub (<- JR.getField (<- JR.getField l_bomb "gdObject") "zOrder") (<- JR.call l_bomb "getZP_0" #[]))])
    let _ := (<- JR.call (<- JR.getInherited this "GDInstruction" "state") "updateDepth_1" #[l_bomb])
    pure JV.null


def m_bombContact_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_player : JV := (JR.arg jargs 0)
    let mut l_allow : JV := (JR.arg jargs 1)
    let mut l_key : JV := (<- JR.concat (JV.str "IsOverlaping.") (JR.toI (<- JR.callInherited this "GDInstruction" "numericVariable_2" #[(<- JR.getField l_player "gdObject"), (<- JR.concat (<- JR.concat (JV.str "__behavior.") (<- JR.call this "p_1" #[(JV.int 1)])) (JV.str ".Id"))])))
    let _ := (<- JR.callInherited this "GDInstruction" "collectScene_2" #[(<- JR.call this "p_1" #[(JV.int 2)]), (<- JR.getField (<- JR.getInherited this "GDInstruction" "state") "bombCandidates")])
    for jeach61 in (<- JR.elements (<- JR.getField (<- JR.getInherited this "GDInstruction" "state") "bombCandidates")) do
        let mut l_bomb : JV := jeach61
        if JR.truth (<- JR.call l_bomb "isDestroyed_0" #[]) then
            continue
        let mut l_touching : JV := (<- JR.callStatic "GDInstruction" "intersects_2" #[l_player, l_bomb])
        if JR.truth l_allow then
            if JR.truth l_touching then
                let _ := (<- JR.call (<- JR.getInherited this "GDInstruction" "variables") "set_3" #[(<- JR.getField l_bomb "gdObject"), l_key, (JV.bool true)])
                pure ()
            continue
        if JR.truth (<- JR.call (JV.bool true) "equals_1" #[(<- JR.call (<- JR.getInherited this "GDInstruction" "variables") "get_2" #[(<- JR.getField l_bomb "gdObject"), l_key])]) then
            let mut l_distance : JV := (JR.asD (<- JR.callStatic "Math" "hypot_2" #[(<- JR.sub (<- JR.call (<- JR.getField l_player "gdObject") "CenterX_0" #[]) (<- JR.call (<- JR.getField l_bomb "gdObject") "CenterX_0" #[])), (<- JR.sub (<- JR.call (<- JR.getField l_player "gdObject") "CenterY_0" #[]) (<- JR.call (<- JR.getField l_bomb "gdObject") "CenterY_0" #[]))]))
            if JR.truth (<- JR.le l_distance (JR.toD (<- JR.getStatic "GDInstruction" "BOMB_CLEARANCE"))) then
                continue
            let _ := (<- JR.call (<- JR.getInherited this "GDInstruction" "variables") "set_3" #[(<- JR.getField l_bomb "gdObject"), l_key, (JV.bool false)])
            pure ()
        if JR.truth l_touching then
            let _ := (<- JR.call (<- JR.getField (<- JR.getInherited this "GDInstruction" "state") "topDown") "separate_2" #[l_player, l_bomb])
            pure ()
        pure ()
    pure JV.null


def m_calculateGridNeighbors_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (<- JR.callInherited this "GDInstruction" "collect_2" #[(<- JR.call this "p_1" #[(JV.int 1)]), (<- JR.getInherited this "GDInstruction" "selection")])
    let mut l_neighbors : JV := (<- JR.new "ArrayList" #[])
    let _ := (<- JR.callInherited this "GDInstruction" "collect_2" #[(<- JR.call this "p_1" #[(JV.int 2)]), l_neighbors])
    for jeach62 in (<- JR.elements (<- JR.getInherited this "GDInstruction" "selection")) do
        let mut l_cell : JV := jeach62
        if JR.truth (<- JR.call l_cell "isDestroyed_0" #[]) then
            continue
        let mut l_tile : JV := (<- JR.getField l_cell "gdObject")
        let mut l_centerX : JV := (JR.asI (<- JR.call l_tile "CenterX_0" #[]))
        let mut l_centerY : JV := (JR.asI (<- JR.call l_tile "CenterY_0" #[]))
        let mut l_count : JV := (JR.asI (JV.int 0))
        if true then
            let mut l_row : JV := (JR.asI (JV.int (-1)))
            repeat
                if !(JR.truth (<- JR.le l_row (JV.int 1))) then break
                if true then
                    let mut l_column : JV := (JR.asI (JV.int (-1)))
                    repeat
                        if !(JR.truth (<- JR.le l_column (JV.int 1))) then break
                        let mut l_x : JV := (JR.asI (<- JR.add l_centerX (<- JR.mul l_column (<- JR.getField l_tile "width"))))
                        let mut l_y : JV := (JR.asI (<- JR.add l_centerY (<- JR.mul l_row (<- JR.getField l_tile "width"))))
                        for jeach63 in (<- JR.elements l_neighbors) do
                            let mut l_neighbor : JV := jeach63
                            if JR.truth (<- JR.cor (<- JR.eq l_neighbor l_cell) (do pure (<- JR.call l_neighbor "isDestroyed_0" #[]))) then
                                continue
                            if JR.truth (<- JR.call this "linkPoint_3" #[l_neighbor, (<- JR.add l_x (<- JR.mul (<- JR.getField this "originX") (<- JR.callStatic "Math" "abs_1" #[(<- JR.getField (<- JR.getField l_neighbor "gdObject") "scaleX")]))), (<- JR.add l_y (<- JR.mul (<- JR.getField this "originY") (<- JR.callStatic "Math" "abs_1" #[(<- JR.getField (<- JR.getField l_neighbor "gdObject") "scaleY")])))]) then
                                l_count := (JR.inc l_count)
                                break
                            pure ()
                        l_column := (JR.inc l_column)
                        pure ()
                    pure ()
                l_row := (JR.inc l_row)
                pure ()
            pure ()
        let _ := (<- JR.call (<- JR.getInherited this "GDInstruction" "variables") "set_3" #[l_tile, (<- JR.getStatic "GDInstructionOperands" "GRID_NEIGHBORS"), l_count])
        pure ()
    return (JV.bool true)


def m_linkHexagonalNeighbors_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_picked : JV := (JR.arg jargs 0)
    let _ := (<- JR.callInherited this "GDInstruction" "collect_2" #[(<- JR.call this "p_1" #[(JV.int 1)]), (<- JR.getInherited this "GDInstruction" "selection")])
    if JR.truth (<- JR.eq (<- JR.alen l_picked) (JV.int 1)) then
        let _ := (<- JR.callStatic "GDInstruction" "restrictLinkSource_2" #[(<- JR.getInherited this "GDInstruction" "selection"), (<- JR.aget l_picked (JV.int 0))])
        pure ()
    let mut l_neighbors : JV := (<- JR.new "ArrayList" #[])
    let _ := (<- JR.callInherited this "GDInstruction" "collect_2" #[(<- JR.call this "p_1" #[(JV.int 2)]), l_neighbors])
    let mut l_width : JV := (JR.asD (<- JR.call this "n_1" #[(JV.int 3)]))
    let mut l_row : JV := (JR.asD (<- JR.mul (<- JR.call this "n_1" #[(JV.int 4)]) (JV.double 0.75)))
    for jeach64 in (<- JR.elements (<- JR.getInherited this "GDInstruction" "selection")) do
        let mut l_source : JV := jeach64
        if JR.truth (<- JR.call l_source "isDestroyed_0" #[]) then
            continue
        for jeach65 in (<- JR.elements l_neighbors) do
            let mut l_neighbor : JV := jeach65
            if JR.truth (<- JR.cor (<- JR.eq l_neighbor l_source) (do pure (<- JR.call l_neighbor "isDestroyed_0" #[]))) then
                continue
            let mut l_x : JV := (JR.asD (<- JR.add (<- JR.call (<- JR.getField l_source "gdObject") "X_0" #[]) (<- JR.mul (<- JR.getField this "originX") (<- JR.callStatic "Math" "abs_1" #[(<- JR.getField (<- JR.getField l_neighbor "gdObject") "scaleX")]))))
            let mut l_y : JV := (JR.asD (<- JR.add (<- JR.call (<- JR.getField l_source "gdObject") "Y_0" #[]) (<- JR.mul (<- JR.getField this "originY") (<- JR.callStatic "Math" "abs_1" #[(<- JR.getField (<- JR.getField l_neighbor "gdObject") "scaleY")]))))
            if JR.truth (<- JR.cor (<- JR.cor (<- JR.cor (<- JR.cor (<- JR.cor (<- JR.call this "linkPoint_3" #[l_neighbor, (<- JR.add l_x l_width), l_y]) (do pure (<- JR.call this "linkPoint_3" #[l_neighbor, (<- JR.sub l_x l_width), l_y]))) (do pure (<- JR.call this "linkPoint_3" #[l_neighbor, (<- JR.add l_x (<- JR.div l_width (JV.double 2.0))), (<- JR.add l_y l_row)]))) (do pure (<- JR.call this "linkPoint_3" #[l_neighbor, (<- JR.sub l_x (<- JR.div l_width (JV.double 2.0))), (<- JR.add l_y l_row)]))) (do pure (<- JR.call this "linkPoint_3" #[l_neighbor, (<- JR.add l_x (<- JR.div l_width (JV.double 2.0))), (<- JR.sub l_y l_row)]))) (do pure (<- JR.call this "linkPoint_3" #[l_neighbor, (<- JR.sub l_x (<- JR.div l_width (JV.double 2.0))), (<- JR.sub l_y l_row)]))) then
                let _ := (<- JR.callStatic "GDInstruction" "link_2" #[l_source, l_neighbor])
                pure ()
            pure ()
        pure ()
    return (JV.bool true)


def m_linkPoint_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_neighbor : JV := (JR.arg jargs 0)
    let mut l_x : JV := (JR.asD (JR.arg jargs 1))
    let mut l_y : JV := (JR.asD (JR.arg jargs 2))
    return (<- JR.call (<- JR.getField (<- JR.getInherited this "GDInstruction" "state") "platforms") "contains_3" #[l_neighbor, (JR.toI (<- JR.callStatic "Math" "round_1" #[l_x])), (JR.toI (<- JR.callStatic "Math" "round_1" #[l_y]))])


def m_canReach_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_picked : JV := (JR.arg jargs 0)
    let mut l_result : JV := (<- JR.call (<- JR.getInherited this "GDInstruction" "state") "picks_1" #[(<- JR.getField this "resultNode")])
    let _ := (<- JR.call l_result "reset_0" #[])
    let _ := (<- JR.callInherited this "GDInstruction" "collectScene_2" #[(<- JR.call this "p_1" #[(JV.int 1)]), (<- JR.getInherited this "GDInstruction" "selection")])
    for jeach66 in (<- JR.elements (<- JR.getInherited this "GDInstruction" "selection")) do
        let mut l_candidate : JV := jeach66
        let _ := (<- JR.call l_result "consider_1" #[l_candidate])
        pure ()
    let _ := (<- JR.callInherited this "GDInstruction" "collect_2" #[(<- JR.call this "p_1" #[(JV.int 1)]), (<- JR.getInherited this "GDInstruction" "selection")])
    let mut l_remaining : JV := (<- JR.new "IdentityHashMap" #[])
    for jeach67 in (<- JR.elements (<- JR.getInherited this "GDInstruction" "selection")) do
        let mut l_candidate : JV := jeach67
        if JR.truth (JR.not (<- JR.call l_candidate "isDestroyed_0" #[])) then
            let _ := (<- JR.call l_remaining "put_2" #[l_candidate, (JV.bool true)])
            pure ()
        pure ()
    let mut l_queue : JV := (<- JR.new "ArrayList" #[])
    let _ := (<- JR.callInherited this "GDInstruction" "collect_2" #[(<- JR.call this "p_1" #[(JV.int 2)]), l_queue])
    let mut l_head : JV := (JR.asI (JV.int 0))
    let mut l_distance : JV := (JR.asI (JV.int 0))
    let mut l_found : JV := (JV.bool false)
    repeat
        if !(JR.truth (<- JR.lt l_head (<- JR.call l_queue "size_0" #[]))) then break
        let mut l_end : JV := (JR.asI (<- JR.call l_queue "size_0" #[]))
        repeat
            if !(JR.truth (<- JR.lt l_head l_end)) then break
            let jtemp80 : JV := l_head
            l_head := (JR.inc jtemp80)
            let mut l_source : JV := (<- JR.call l_queue "get_1" #[jtemp80])
            if JR.truth (<- JR.call l_source "isDestroyed_0" #[]) then
                continue
            if JR.truth (<- JR.eq l_distance (JV.int 0)) then
                let _ := (<- JR.call (<- JR.getInherited this "GDInstruction" "variables") "set_3" #[(<- JR.getField l_source "gdObject"), (JV.str "__linkTools.weightSum"), (JV.int 0)])
                pure ()
            let mut l_links : JV := (<- JR.getField l_source "linkedGDGameLayerList")
            if true then
                let mut l_i : JV := (JR.asI (JV.int 0))
                let mut jfor22 := true
                repeat
                    if !jfor22 then
                        l_i := (JR.inc l_i)
                        pure ()
                    jfor22 := false
                    if !(JR.truth (<- JR.lt l_i (<- JR.call l_links "size_0" #[]))) then break
                    let mut l_adjacent : JV := (<- JR.call l_links "get_1" #[l_i])
                    if JR.truth (<- JR.eq (<- JR.call l_remaining "remove_1" #[l_adjacent]) JV.null) then
                        continue
                    let _ := (<- JR.call l_result "include_1" #[l_adjacent])
                    let _ := (<- JR.call (<- JR.getInherited this "GDInstruction" "variables") "set_3" #[(<- JR.getField l_adjacent "gdObject"), (JV.str "__linkTools.weightSum"), (<- JR.add l_distance (JV.int 1))])
                    let _ := (<- JR.call l_queue "add_1" #[l_adjacent])
                    if JR.truth (JR.not l_found) then
                        let _ := (<- JR.call this "pick_2" #[l_picked, l_adjacent])
                        pure ()
                    l_found := (JV.bool true)
                    pure ()
                pure ()
            pure ()
        l_distance := (JR.inc l_distance)
        pure ()
    return (<- JR.ne (<- JR.getField this "inverted") l_found)


def m_withCollisionPair_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_output : JV := (JR.asI (JR.arg jargs 0))
    let mut l_moving : JV := (JR.arg jargs 1)
    JR.setField this "resultNode" (JR.asI l_output)
    JR.setField this "pairSelection" (JV.bool true)
    JR.setField this "movingPair" l_moving
    return this


def m_selectPhysicsPairs_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_matches : JV := (<- JR.call (<- JR.getInherited this "GDInstruction" "state") "picks_1" #[(<- JR.getField this "resultNode")])
    let _ := (<- JR.call l_matches "reset_0" #[])
    let mut l_targets : JV := (<- JR.new "ArrayList" #[])
    let _ := (<- JR.callInherited this "GDInstruction" "collect_2" #[(<- JR.call this "p_1" #[(JV.int 2)]), l_targets])
    let mut l_started : JV := (<- JR.call (<- JR.getField this "type") "equals_1" #[(JV.str "Physics2::CollisionStarted")])
    for jeach68 in (<- JR.elements (<- JR.getInherited this "GDInstruction" "selection")) do
        let mut l_layer : JV := jeach68
        let _ := (<- JR.call l_matches "consider_1" #[l_layer])
        pure ()
    if JR.truth (JR.not (<- JR.getField this "inverted")) then
        for jeach69 in (<- JR.elements l_targets) do
            let mut l_target : JV := jeach69
            let _ := (<- JR.call l_matches "consider_1" #[l_target])
            pure ()
        pure ()
    let mut l_found : JV := (JV.bool false)
    for jeach70 in (<- JR.elements (<- JR.getInherited this "GDInstruction" "selection")) do
        let mut l_layer : JV := jeach70
        if JR.truth (<- JR.call l_layer "isDestroyed_0" #[]) then
            continue
        let mut l_hit : JV := (JV.bool false)
        for jeach71 in (<- JR.elements l_targets) do
            let mut l_target : JV := jeach71
            if JR.truth (<- JR.cand (<- JR.cand (<- JR.ne l_layer l_target) (do pure (JR.not (<- JR.call l_target "isDestroyed_0" #[])))) (do pure (<- JR.call (<- JR.call (<- JR.getInherited this "GDInstruction" "state") "physics_0" #[]) "touching_3" #[l_layer, l_target, l_started]))) then
                l_hit := (JV.bool true)
                if JR.truth (JR.not (<- JR.getField this "inverted")) then
                    let _ := (<- JR.call l_matches "include_1" #[l_target])
                    pure ()
                pure ()
            pure ()
        if JR.truth (<- JR.ne l_hit (<- JR.getField this "inverted")) then
            let _ := (<- JR.call l_matches "include_1" #[l_layer])
            l_found := (JV.bool true)
            pure ()
        pure ()
    return l_found


def m_selectPair_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_matches : JV := (<- JR.call (<- JR.getInherited this "GDInstruction" "state") "picks_1" #[(<- JR.getField this "resultNode")])
    let _ := (<- JR.call l_matches "reset_0" #[])
    let mut l_targets : JV := (<- JR.new "ArrayList" #[])
    let _ := (<- JR.callInherited this "GDInstruction" "collect_2" #[(<- JR.call this "p_1" #[(JV.int 1)]), l_targets])
    for jeach72 in (<- JR.elements (<- JR.getInherited this "GDInstruction" "selection")) do
        let mut l_layer : JV := jeach72
        let _ := (<- JR.call l_matches "consider_1" #[l_layer])
        pure ()
    for jeach73 in (<- JR.elements l_targets) do
        let mut l_layer : JV := jeach73
        let _ := (<- JR.call l_matches "consider_1" #[l_layer])
        pure ()
    let mut l_found : JV := (JV.bool false)
    for jeach74 in (<- JR.elements (<- JR.getInherited this "GDInstruction" "selection")) do
        let mut l_source : JV := jeach74
        if JR.truth (<- JR.call l_source "isDestroyed_0" #[]) then
            continue
        let mut l_blocked : JV := (JV.bool false)
        for jeach75 in (<- JR.elements l_targets) do
            let mut l_target : JV := jeach75
            if JR.truth (<- JR.cor (<- JR.eq l_source l_target) (do pure (<- JR.call l_target "isDestroyed_0" #[]))) then
                continue
            let mut l_a : JV := (<- JR.getField l_source "gdObject")
            let mut l_b : JV := (<- JR.getField l_target "gdObject")
            let mut l_x : JV := (JR.asD (<- JR.sub (<- JR.call l_a "X_0" #[]) (<- JR.mul (<- JR.getField l_a "boxOriginX") (<- JR.callStatic "Math" "abs_1" #[(<- JR.getField l_a "scaleX")]))))
            let mut l_y : JV := (JR.asD (<- JR.sub (<- JR.call l_a "Y_0" #[]) (<- JR.mul (<- JR.getField l_a "boxOriginY") (<- JR.callStatic "Math" "abs_1" #[(<- JR.getField l_a "scaleY")]))))
            let mut l_u : JV := (JR.asD (<- JR.sub (<- JR.call l_b "X_0" #[]) (<- JR.mul (<- JR.getField l_b "boxOriginX") (<- JR.callStatic "Math" "abs_1" #[(<- JR.getField l_b "scaleX")]))))
            let mut l_v : JV := (JR.asD (<- JR.sub (<- JR.call l_b "Y_0" #[]) (<- JR.mul (<- JR.getField l_b "boxOriginY") (<- JR.callStatic "Math" "abs_1" #[(<- JR.getField l_b "scaleY")]))))
            if JR.truth (<- JR.cor (<- JR.cor (<- JR.cor (<- JR.le (<- JR.add l_x (JR.toD (<- JR.getField l_a "width"))) l_u) (do pure (<- JR.ge l_x (<- JR.add l_u (JR.toD (<- JR.getField l_b "width")))))) (do pure (<- JR.le (<- JR.add l_y (JR.toD (<- JR.getField l_a "height"))) l_v))) (do pure (<- JR.ge l_y (<- JR.add l_v (JR.toD (<- JR.getField l_b "height")))))) then
                continue
            if JR.truth (<- JR.getField this "inverted") then
                l_blocked := (JV.bool true)
                break
            if JR.truth (<- JR.getField this "movingPair") then
                if JR.truth (<- JR.cand (<- JR.cand (<- JR.eq (<- JR.getField this "pairFrame") (<- JR.call (<- JR.getInherited this "GDInstruction" "state") "frameIndex_0" #[])) (do pure (<- JR.eq (<- JR.getField this "previousPairX") (<- JR.call l_a "X_0" #[])))) (do pure (<- JR.eq (<- JR.getField this "previousPairY") (<- JR.call l_a "Y_0" #[])))) then
                    throw (<- JR.new "IllegalStateException" #[(<- JR.concat (JV.str "Collision loop did not move ") (<- JR.getField l_a "name"))])
                JR.setField this "pairFrame" (JR.asJ (<- JR.call (<- JR.getInherited this "GDInstruction" "state") "frameIndex_0" #[]))
                JR.setField this "previousPairX" (JR.asI (<- JR.call l_a "X_0" #[]))
                JR.setField this "previousPairY" (JR.asI (<- JR.call l_a "Y_0" #[]))
                pure ()
            let _ := (<- JR.call l_matches "include_1" #[l_source])
            let _ := (<- JR.call l_matches "include_1" #[l_target])
            return (JV.bool true)
        if JR.truth (<- JR.cand (<- JR.getField this "inverted") (do pure (JR.not l_blocked))) then
            let _ := (<- JR.call l_matches "include_1" #[l_source])
            l_found := (JV.bool true)
            pure ()
        pure ()
    return l_found


def m_saveActionPair_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_source : JV := (JR.arg jargs 0)
    let mut l_target : JV := (JR.arg jargs 1)
    JR.aset (<- JR.getField this "collisionContext") (JV.int 0) l_source
    JR.aset (<- JR.getField this "collisionContext") (JV.int 1) l_target
    let _ := (<- JR.call this "pick_2" #[(<- JR.getField this "collisionContext"), l_source])
    let mut l_targetIndex : JV := (JR.asI (<- JR.add (<- JR.getField this "collisionActionOffset") (<- JR.getField this "collisionSlot")))
    if JR.truth (<- JR.cand (<- JR.ge (<- JR.getField this "collisionSlot") (JV.int 0)) (do pure (<- JR.lt l_targetIndex (<- JR.alen (<- JR.getField this "collisionContext"))))) then
        JR.aset (<- JR.getField this "collisionContext") l_targetIndex l_target
        pure ()
    pure JV.null


def m_filteredContact_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_source : JV := (JR.arg jargs 0)
    let mut l_target : JV := (JR.arg jargs 1)
    let mut l_a : JV := (<- JR.getField l_source "gdObject")
    let mut l_b : JV := (<- JR.getField l_target "gdObject")
    if JR.truth (<- JR.cand (<- JR.cand (<- JR.gt (<- JR.alen (<- JR.getField this "parameters")) (JV.int 4)) (do pure (<- JR.eq (JR.toI (<- JR.call l_a "Angle_0" #[])) (JV.int 0)))) (do pure (<- JR.eq (JR.toI (<- JR.call l_b "Angle_0" #[])) (JV.int 0)))) then
        let mut l_tolerance : JV := (JR.asI (<- JR.cond (<- JR.call (JV.str "yes") "equals_1" #[(<- JR.call this "p_1" #[(JV.int 4)])]) (do pure (JV.int 1)) (do pure (JV.int 0))))
        return (<- JR.cand (<- JR.cand (<- JR.cand (<- JR.ge (<- JR.add (<- JR.call l_a "X_0" #[]) (<- JR.getField l_a "width")) (<- JR.add (<- JR.call l_b "X_0" #[]) l_tolerance)) (do pure (<- JR.ge (<- JR.add (<- JR.call l_b "X_0" #[]) (<- JR.getField l_b "width")) (<- JR.add (<- JR.call l_a "X_0" #[]) l_tolerance)))) (do pure (<- JR.ge (<- JR.add (<- JR.call l_a "Y_0" #[]) (<- JR.getField l_a "height")) (<- JR.add (<- JR.call l_b "Y_0" #[]) l_tolerance)))) (do pure (<- JR.ge (<- JR.add (<- JR.call l_b "Y_0" #[]) (<- JR.getField l_b "height")) (<- JR.add (<- JR.call l_a "Y_0" #[]) l_tolerance))))
    return (<- JR.callStatic "GDInstruction" "intersects_2" #[l_source, l_target])


def m_collisionSelection_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_picked : JV := (JR.arg jargs 0)
    let mut l_targets : JV := (<- JR.new "ArrayList" #[])
    let _ := (<- JR.callInherited this "GDInstruction" "collect_2" #[(<- JR.call this "p_1" #[(JV.int 1)]), l_targets])
    let mut l_filter : JV := (<- JR.call (<- JR.getField this "type") "equals_1" #[(JV.str "CollisionNP")])
    let mut l_selection : JV := (<- JR.call (<- JR.getInherited this "GDInstruction" "state") "picks_1" #[(<- JR.getField this "resultNode")])
    if JR.truth l_filter then
        let _ := (<- JR.call l_selection "reset_0" #[])
        pure ()
    let mut l_matched : JV := (JV.bool false)
    for jeach76 in (<- JR.elements (<- JR.getInherited this "GDInstruction" "selection")) do
        let mut l_source : JV := jeach76
        if JR.truth (<- JR.call l_source "isDestroyed_0" #[]) then
            continue
        let mut l_overlap : JV := (JV.bool false)
        for jeach77 in (<- JR.elements l_targets) do
            let mut l_target : JV := jeach77
            if JR.truth (<- JR.cor (<- JR.eq l_source l_target) (do pure (<- JR.call l_target "isDestroyed_0" #[]))) then
                continue
            l_overlap := (<- JR.cond l_filter (do pure (<- JR.call this "filteredContact_2" #[l_source, l_target])) (do pure (<- JR.callStatic "GDInstruction" "intersects_2" #[l_source, l_target])))
            if JR.truth l_overlap then
                if JR.truth (<- JR.cand (<- JR.cand (<- JR.cand l_filter (do pure (JR.not l_matched))) (do pure (JR.not (<- JR.getField this "inverted")))) (do pure (<- JR.ge (<- JR.getField this "collisionActionOffset") (JV.int 0)))) then
                    let _ := (<- JR.call this "saveActionPair_2" #[l_source, l_target])
                    pure ()
                break
            pure ()
        if JR.truth l_filter then
            let _ := (<- JR.call l_selection "consider_1" #[l_source])
            if JR.truth (<- JR.ne (<- JR.getField this "inverted") l_overlap) then
                if JR.truth (JR.not l_matched) then
                    let _ := (<- JR.call this "pick_2" #[l_picked, l_source])
                    let _ := (<- JR.call this "pick_2" #[(<- JR.getField this "createSource"), l_source])
                    pure ()
                let _ := (<- JR.call l_selection "include_1" #[l_source])
                l_matched := (JV.bool true)
                pure ()
            pure ()
        else
            if JR.truth (<- JR.ne l_overlap (<- JR.call (<- JR.getField this "type") "equals_1" #[(JV.str "AllCollide")])) then
                return (<- JR.getField this "inverted")
        pure ()
    return (<- JR.cond l_filter (do pure l_matched) (do pure (JR.not (<- JR.getField this "inverted"))))


def m_colliding_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_picked : JV := (JR.arg jargs 0)
    let mut l_candidates : JV := (<- JR.new "ArrayList" #[])
    let _ := (<- JR.callInherited this "GDInstruction" "collect_2" #[(<- JR.call this "p_1" #[(JV.int 1)]), l_candidates])
    if JR.truth (<- JR.cand (<- JR.cand (<- JR.getField this "iteratedCollisionTarget") (do pure (<- JR.ge (<- JR.getField this "collisionSlot") (JV.int 0)))) (do pure (<- JR.lt (<- JR.getField this "collisionSlot") (<- JR.alen l_picked)))) then
        let mut l_iteration : JV := (<- JR.aget l_picked (<- JR.getField this "collisionSlot"))
        if JR.truth (JR.not (<- JR.call l_candidates "contains_1" #[l_iteration])) then
            return (<- JR.getField this "inverted")
        let _ := (<- JR.call l_candidates "clear_0" #[])
        let _ := (<- JR.call l_candidates "add_1" #[l_iteration])
        pure ()
    if JR.truth (<- JR.ge (<- JR.getField this "targetCollision") (JV.int 0)) then
        let mut l_hits : JV := (<- JR.call (<- JR.getInherited this "GDInstruction" "state") "picks_1" #[(<- JR.getField this "targetCollision")])
        let _ := (<- JR.call l_hits "reset_0" #[])
        let mut l_found : JV := (JV.bool false)
        for jeach78 in (<- JR.elements l_candidates) do
            let mut l_second : JV := jeach78
            let _ := (<- JR.call l_hits "consider_1" #[l_second])
            if JR.truth (<- JR.call l_second "isDestroyed_0" #[]) then
                continue
            let mut l_contact : JV := (JV.bool false)
            for jeach79 in (<- JR.elements (<- JR.getInherited this "GDInstruction" "selection")) do
                let mut l_first : JV := jeach79
                if JR.truth (<- JR.cand (<- JR.cand (<- JR.ne l_first l_second) (do pure (JR.not (<- JR.call l_first "isDestroyed_0" #[])))) (do pure (<- JR.call this "filteredContact_2" #[l_first, l_second]))) then
                    l_contact := (JV.bool true)
                    if JR.truth (<- JR.ge (<- JR.getField this "collisionActionOffset") (JV.int 0)) then
                        let _ := (<- JR.call this "saveActionPair_2" #[l_first, l_second])
                        pure ()
                    else
                        let _ := (<- JR.call this "pick_2" #[(<- JR.getField this "collisionContext"), l_first])
                        pure ()
                    if JR.truth (<- JR.cand (<- JR.ge (<- JR.getField this "collisionSlot") (JV.int 0)) (do pure (<- JR.lt (<- JR.getField this "collisionSlot") (<- JR.alen (<- JR.getField this "collisionContext"))))) then
                        JR.aset (<- JR.getField this "collisionContext") (<- JR.getField this "collisionSlot") l_second
                        pure ()
                    break
                pure ()
            if JR.truth (<- JR.ne l_contact (<- JR.getField this "inverted")) then
                let _ := (<- JR.call l_hits "include_1" #[l_second])
                l_found := (JV.bool true)
                pure ()
            pure ()
        return l_found
    for jeach80 in (<- JR.elements (<- JR.getInherited this "GDInstruction" "selection")) do
        let mut l_first : JV := jeach80
        if JR.truth (<- JR.call l_first "isDestroyed_0" #[]) then
            continue
        for jeach81 in (<- JR.elements l_candidates) do
            let mut l_second : JV := jeach81
            if JR.truth (<- JR.cor (<- JR.eq l_first l_second) (do pure (<- JR.call l_second "isDestroyed_0" #[]))) then
                continue
            if JR.truth (<- JR.callStatic "GDInstruction" "intersects_2" #[l_first, l_second]) then
                if JR.truth (<- JR.getField this "inverted") then
                    return (JV.bool false)
                if JR.truth (<- JR.ge (<- JR.getField this "collisionActionOffset") (JV.int 0)) then
                    let _ := (<- JR.call this "saveActionPair_2" #[l_first, l_second])
                    pure ()
                let _ := (<- JR.call this "pick_2" #[l_picked, l_first])
                if JR.truth (<- JR.cand (<- JR.ge (<- JR.getField this "collisionSlot") (JV.int 0)) (do pure (<- JR.lt (<- JR.getField this "collisionSlot") (<- JR.alen l_picked)))) then
                    JR.aset l_picked (<- JR.getField this "collisionSlot") l_second
                    pure ()
                return (JV.bool true)
            pure ()
        pure ()
    return (<- JR.getField this "inverted")


def m_dragCamera_0 (this : JV) (jargs : Array JV) : JM JV := do
    if JR.truth (<- JR.cand (<- JR.gt (<- JR.call (<- JR.getInherited this "GDInstruction" "state") "startedTouches_0" #[]) (JV.int 0)) (do pure (JR.not (<- JR.call (<- JR.getInherited this "GDInstruction" "state") "hasPointer_1" #[(<- JR.getField this "cameraPointer")])))) then
        JR.setField this "cameraPointer" (JR.asI (<- JR.call (<- JR.getInherited this "GDInstruction" "state") "startedId_1" #[(JV.int 0)]))
        JR.setField this "previousPointerX" (JR.asI (<- JR.call (<- JR.getInherited this "GDInstruction" "state") "touchCoordinate_2" #[(<- JR.getField this "cameraPointer"), (JV.bool true)]))
        JR.setField this "previousPointerY" (JR.asI (<- JR.call (<- JR.getInherited this "GDInstruction" "state") "touchCoordinate_2" #[(<- JR.getField this "cameraPointer"), (JV.bool false)]))
        pure ()
    if JR.truth (JR.not (<- JR.call (<- JR.getInherited this "GDInstruction" "state") "hasPointer_1" #[(<- JR.getField this "cameraPointer")])) then
        JR.setField this "cameraPointer" (JR.asI (JV.int (-1)))
        return JV.null
    let mut l_name : JV := (<- JR.call this "s_1" #[(JV.int 2)])
    let mut l_direction : JV := (<- JR.call this "s_1" #[(JV.int 3)])
    let mut l_x : JV := (JR.asI (<- JR.call (<- JR.getInherited this "GDInstruction" "state") "touchCoordinate_2" #[(<- JR.getField this "cameraPointer"), (JV.bool true)]))
    let mut l_y : JV := (JR.asI (<- JR.call (<- JR.getInherited this "GDInstruction" "state") "touchCoordinate_2" #[(<- JR.getField this "cameraPointer"), (JV.bool false)]))
    let mut l_dx : JV := (JR.asI (<- JR.cond (<- JR.call l_direction "equals_1" #[(JV.str "vertical")]) (do pure (JV.int 0)) (do pure (<- JR.sub (<- JR.getField this "previousPointerX") l_x))))
    let mut l_dy : JV := (JR.asI (<- JR.cond (<- JR.call l_direction "equals_1" #[(JV.str "horizontal")]) (do pure (JV.int 0)) (do pure (<- JR.sub (<- JR.getField this "previousPointerY") l_y))))
    JR.setField this "previousPointerX" (JR.asI l_x)
    JR.setField this "previousPointerY" (JR.asI l_y)
    if JR.truth (<- JR.getField this "roomView") then
        let mut l_zoom : JV := (JR.asD (<- JR.call (<- JR.getInherited this "GDInstruction" "state") "cameraZoom_1" #[l_name]))
        let _ := (<- JR.call (<- JR.getInherited this "GDInstruction" "state") "centerWorldView_3" #[l_name, (<- JR.add (<- JR.call (<- JR.getInherited this "GDInstruction" "state") "cameraLeft_1" #[l_name]) (JR.toI (<- JR.callStatic "Math" "round_1" #[(<- JR.div (JR.toD l_dx) l_zoom)]))), (<- JR.add (<- JR.call (<- JR.getInherited this "GDInstruction" "state") "cameraTop_1" #[l_name]) (JR.toI (<- JR.callStatic "Math" "round_1" #[(<- JR.div (JR.toD l_dy) l_zoom)])))])
        return JV.null
    let _ := (<- JR.call this "setCameraOrigin_3" #[l_name, (<- JR.add (<- JR.call (<- JR.getInherited this "GDInstruction" "state") "cameraLeft_1" #[l_name]) l_dx), (<- JR.add (<- JR.call (<- JR.getInherited this "GDInstruction" "state") "cameraTop_1" #[l_name]) l_dy)])
    pure JV.null


def m_withDistanceTargets_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_output : JV := (JR.asI (JR.arg jargs 0))
    JR.setField this "distanceTargets" (JV.bool true)
    JR.setField this "resultNode" (JR.asI l_output)
    return this


def m_selectDistanceTargets_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_result : JV := (<- JR.call (<- JR.getInherited this "GDInstruction" "state") "picks_1" #[(<- JR.getField this "resultNode")])
    let _ := (<- JR.call l_result "reset_0" #[])
    let _ := (<- JR.callInherited this "GDInstruction" "collect_2" #[(<- JR.call this "p_1" #[(JV.int 1)]), (<- JR.getInherited this "GDInstruction" "selection")])
    let mut l_nearest : JV := (<- JR.call (<- JR.getField (<- JR.getInherited this "GDInstruction" "state") "nearestByNode") "get_1" #[(<- JR.getInherited this "GDInstruction" "nearestNode")])
    let mut l_matched : JV := (JV.bool false)
    if true then
        JR.setInherited this "GDInstruction" "selected" (JV.int 0)
        let mut jfor23 := true
        repeat
            if !jfor23 then
                JR.setInherited this "GDInstruction" "selected" (JR.inc (<- JR.getInherited this "GDInstruction" "selected"))
                pure ()
            jfor23 := false
            if !(JR.truth (<- JR.lt (<- JR.getInherited this "GDInstruction" "selected") (<- JR.call (<- JR.getInherited this "GDInstruction" "selection") "size_0" #[]))) then break
            let mut l_target : JV := (<- JR.call (<- JR.getInherited this "GDInstruction" "selection") "get_1" #[(<- JR.getInherited this "GDInstruction" "selected")])
            let _ := (<- JR.call l_result "consider_1" #[l_target])
            if JR.truth (<- JR.cor (<- JR.cor (<- JR.cor (<- JR.eq l_nearest JV.null) (do pure (<- JR.eq l_nearest l_target))) (do pure (<- JR.call l_nearest "isDestroyed_0" #[]))) (do pure (<- JR.call l_target "isDestroyed_0" #[]))) then
                continue
            let mut l_dx : JV := (JR.asD (JR.toD (<- JR.sub (<- JR.call (<- JR.getField l_target "gdObject") "CenterX_0" #[]) (<- JR.call (<- JR.getField l_nearest "gdObject") "CenterX_0" #[]))))
            let mut l_dy : JV := (JR.asD (JR.toD (<- JR.sub (<- JR.call (<- JR.getField l_target "gdObject") "CenterY_0" #[]) (<- JR.call (<- JR.getField l_nearest "gdObject") "CenterY_0" #[]))))
            if JR.truth (<- JR.ne (<- JR.getField this "inverted") ((<- JR.lt (<- JR.callStatic "Math" "hypot_2" #[l_dx, l_dy]) (<- JR.call this "n_1" #[(JV.int 2)])))) then
                let _ := (<- JR.call l_result "include_1" #[l_target])
                l_matched := (JV.bool true)
                pure ()
            pure ()
        pure ()
    return l_matched


def m_withNearestNode_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_node : JV := (JR.asI (JR.arg jargs 0))
    JR.setInherited this "GDInstruction" "nearestNode" l_node
    return this


def m_withObjectSlot_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_slot : JV := (JR.asI (JR.arg jargs 0))
    JR.setField this "objectSlot" (JR.asI l_slot)
    return this


def m_pick_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_picked : JV := (JR.arg jargs 0)
    let mut l_layer : JV := (JR.arg jargs 1)
    if JR.truth (<- JR.cand (<- JR.ge (<- JR.getField this "objectSlot") (JV.int 0)) (do pure (<- JR.lt (<- JR.getField this "objectSlot") (<- JR.alen l_picked)))) then
        JR.aset l_picked (<- JR.getField this "objectSlot") l_layer
        pure ()
    pure JV.null


def m_objects_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_name : JV := (JR.arg jargs 0)
    let mut l_index : JV := (JR.asI (JR.arg jargs 1))
    let mut l_picked : JV := (JR.arg jargs 2)
    let mut l_sceneIndex : JV := (<- JR.cand (<- JR.cand (<- JR.ge l_index (JV.int 0)) (do pure (<- JR.call l_name "equals_1" #[(<- JR.getInherited this "GDInstruction" "pointerSelection")]))) (do pure (JR.not (<- JR.call l_name "isEmpty_0" #[]))))
    if JR.truth (<- JR.instanceOf (<- JR.call (<- JR.getInherited this "GDInstruction" "arguments") "get_1" #[l_name]) "GDGameLayer") then
        let _ := (<- JR.call (<- JR.getInherited this "GDInstruction" "selection") "add_1" #[(<- JR.call (<- JR.getInherited this "GDInstruction" "arguments") "get_1" #[l_name])])
        pure ()
    else
        if JR.truth l_sceneIndex then
            let _ := (<- JR.callInherited this "GDInstruction" "collectScene_2" #[l_name, (<- JR.getInherited this "GDInstruction" "selection")])
            pure ()
        else
            let _ := (<- JR.callInherited this "GDInstruction" "collect_2" #[l_name, (<- JR.getInherited this "GDInstruction" "selection")])
            pure ()
    if JR.truth (<- JR.cor (<- JR.cor (<- JR.cor (<- JR.cor (<- JR.cor (<- JR.cor (<- JR.cor (<- JR.cor ((<- JR.cand (<- JR.cand (<- JR.call (<- JR.getField this "type") "equals_1" #[(JV.str "VarObjet")]) (do pure (<- JR.call (<- JR.call this "p_1" #[(JV.int 3)]) "contains_1" #[(JV.str ".Variable(")]))) (do pure (JR.not (<- JR.call (<- JR.call this "p_1" #[(JV.int 3)]) "startsWith_1" #[(<- JR.concat l_name (JV.str "."))]))))) (do pure (<- JR.getField this "platformCollisionSelection"))) (do pure (<- JR.call (<- JR.getField this "type") "equals_1" #[(JV.str "Raycast")]))) (do pure (<- JR.call (<- JR.getField this "type") "equals_1" #[(JV.str "RaycastToPosition")]))) (do pure (<- JR.call (<- JR.getField this "type") "equals_1" #[(JV.str "CollisionPoint")]))) (do pure (<- JR.call (<- JR.getField this "type") "equals_1" #[(JV.str "PickRandomInstance")]))) (do pure (<- JR.call (<- JR.getField this "type") "equals_1" #[(JV.str "AjoutHasard")]))) (do pure (<- JR.call (<- JR.getField this "type") "startsWith_1" #[(JV.str "ObjectStack::Contains")]))) (do pure (<- JR.call (<- JR.getField this "type") "equals_1" #[(JV.str "ObjectStack::HasOnTop")]))) then
        pure ()
    else
        if JR.truth (<- JR.cand (<- JR.ge (<- JR.getField this "objectSlot") (JV.int 0)) (do pure (<- JR.lt (<- JR.getField this "objectSlot") (<- JR.alen l_picked)))) then
            let mut l_layer : JV := (<- JR.aget l_picked (<- JR.getField this "objectSlot"))
            if JR.truth (<- JR.cand (<- JR.cand (<- JR.cand (<- JR.ne l_layer JV.null) (do pure (<- JR.gt (<- JR.alen (<- JR.getInherited this "GDInstruction" "instanceFilters")) (JV.int 0)))) (do pure (<- JR.call l_name "equals_1" #[(<- JR.getField (<- JR.getField l_layer "gdObject") "name")]))) (do pure (JR.not (<- JR.call (<- JR.getInherited this "GDInstruction" "selection") "contains_1" #[l_layer])))) then
                return (JV.bool false)
            if JR.truth (<- JR.cand (<- JR.ne l_layer JV.null) (do pure ((<- JR.cor (<- JR.call l_name "equals_1" #[(<- JR.getField (<- JR.getField l_layer "gdObject") "name")]) (do pure (<- JR.call (<- JR.getInherited this "GDInstruction" "selection") "contains_1" #[l_layer])))))) then
                let _ := (<- JR.call (<- JR.getInherited this "GDInstruction" "selection") "clear_0" #[])
                let _ := (<- JR.call (<- JR.getInherited this "GDInstruction" "selection") "add_1" #[l_layer])
                pure ()
            pure ()
        else
            for jeach82 in (<- JR.elements l_picked) do
                let mut l_layer : JV := jeach82
                if JR.truth (<- JR.cand (<- JR.cand (<- JR.cand (<- JR.ne l_layer JV.null) (do pure (<- JR.gt (<- JR.alen (<- JR.getInherited this "GDInstruction" "instanceFilters")) (JV.int 0)))) (do pure (<- JR.call l_name "equals_1" #[(<- JR.getField (<- JR.getField l_layer "gdObject") "name")]))) (do pure (JR.not (<- JR.call (<- JR.getInherited this "GDInstruction" "selection") "contains_1" #[l_layer])))) then
                    return (JV.bool false)
                if JR.truth (<- JR.cand (<- JR.ne l_layer JV.null) (do pure ((<- JR.cor (<- JR.call l_name "equals_1" #[(<- JR.getField (<- JR.getField l_layer "gdObject") "name")]) (do pure (<- JR.call (<- JR.getInherited this "GDInstruction" "selection") "contains_1" #[l_layer])))))) then
                    let _ := (<- JR.call (<- JR.getInherited this "GDInstruction" "selection") "clear_0" #[])
                    let _ := (<- JR.call (<- JR.getInherited this "GDInstruction" "selection") "add_1" #[l_layer])
                    break
                pure ()
            pure ()
    if JR.truth (<- JR.cand (<- JR.cand (<- JR.getField this "createdOrbitTarget") (do pure (<- JR.lt l_index (JV.int 0)))) (do pure (<- JR.gt (<- JR.call (<- JR.getInherited this "GDInstruction" "selection") "size_0" #[]) (JV.int 1)))) then
        let _ := (<- JR.call (<- JR.call (<- JR.getInherited this "GDInstruction" "selection") "subList_2" #[(JV.int 0), (<- JR.sub (<- JR.call (<- JR.getInherited this "GDInstruction" "selection") "size_0" #[]) (JV.int 1))]) "clear_0" #[])
        pure ()
    if JR.truth (<- JR.ge l_index (JV.int 0)) then
        if JR.truth (<- JR.ge l_index (<- JR.call (<- JR.getInherited this "GDInstruction" "selection") "size_0" #[])) then
            let _ := (<- JR.call (<- JR.getInherited this "GDInstruction" "selection") "clear_0" #[])
            pure ()
        else
            let mut l_layer : JV := (<- JR.call (<- JR.getInherited this "GDInstruction" "selection") "get_1" #[l_index])
            let _ := (<- JR.call (<- JR.getInherited this "GDInstruction" "selection") "clear_0" #[])
            if JR.truth (<- JR.cor (JR.not l_sceneIndex) (do pure (<- JR.call (<- JR.getInherited this "GDInstruction" "state") "overPointer_3" #[l_layer, (<- JR.call (<- JR.getInherited this "GDInstruction" "util") "MouseX_0" #[]), (<- JR.call (<- JR.getInherited this "GDInstruction" "util") "MouseY_0" #[])]))) then
                let _ := (<- JR.call (<- JR.getInherited this "GDInstruction" "selection") "add_1" #[l_layer])
                if JR.truth l_sceneIndex then
                    for jeach83 in (<- JR.elements (<- JR.getInherited this "GDInstruction" "instanceFilters")) do
                        let mut l_node : JV := jeach83
                        let _ := (<- JR.call (<- JR.call (<- JR.getInherited this "GDInstruction" "state") "picks_1" #[l_node]) "restrict_1" #[(<- JR.getInherited this "GDInstruction" "selection")])
                        pure ()
                    pure ()
                pure ()
            pure ()
        pure ()
    if JR.truth (<- JR.getField this "behaviorAction") then
        let mut l_action : JV := (<- JR.call (<- JR.getField this "behaviorExpressions") "get_1" #[(<- JR.getField this "type")])
        if true then
            let mut l_i : JV := (JR.asI (JV.int 0))
            repeat
                if !(JR.truth (<- JR.lt l_i (<- JR.call (<- JR.getInherited this "GDInstruction" "selection") "size_0" #[]))) then break
                JR.setInherited this "GDInstruction" "selected" l_i
                let _ := (<- JR.call l_action "applyTo_3" #[this, (<- JR.call (<- JR.getInherited this "GDInstruction" "selection") "get_1" #[l_i]), (<- JR.getField this "healthDefaults")])
                l_i := (JR.inc l_i)
                pure ()
            pure ()
        return (JV.bool true)
    if JR.truth (<- JR.getField this "pairSelection") then
        return (<- JR.call this "selectPair_0" #[])
    if JR.truth (<- JR.cand (<- JR.ge (<- JR.getField this "resultNode") (JV.int 0)) (do pure ((<- JR.cor (<- JR.call (<- JR.getField this "type") "equals_1" #[(JV.str "Physics2::Collision")]) (do pure (<- JR.call (<- JR.getField this "type") "equals_1" #[(JV.str "Physics2::CollisionStarted")])))))) then
        return (<- JR.call this "selectPhysicsPairs_0" #[])
    if JR.truth (<- JR.cor (<- JR.cor (<- JR.call (<- JR.getField this "type") "equals_1" #[(JV.str "NoneCollide")]) (do pure (<- JR.call (<- JR.getField this "type") "equals_1" #[(JV.str "AllCollide")]))) (do pure ((<- JR.cand (<- JR.call (<- JR.getField this "type") "equals_1" #[(JV.str "CollisionNP")]) (do pure (<- JR.ge (<- JR.getField this "resultNode") (JV.int 0))))))) then
        return (<- JR.call this "collisionSelection_1" #[l_picked])
    if JR.truth (<- JR.call (<- JR.getField this "type") "equals_1" #[(JV.str "CollisionNP")]) then
        return (<- JR.call this "colliding_1" #[l_picked])
    if JR.truth (<- JR.cor (<- JR.call (<- JR.getField this "type") "equals_1" #[(JV.str "RaycastToPosition")]) (do pure (<- JR.call (<- JR.getField this "type") "equals_1" #[(JV.str "Raycast")]))) then
        if JR.truth (<- JR.ge (<- JR.getField this "resultNode") (JV.int 0)) then
            let _ := (<- JR.call (<- JR.call (<- JR.getInherited this "GDInstruction" "state") "picks_1" #[(<- JR.getField this "resultNode")]) "reset_0" #[])
            pure ()
        return (<- JR.call this "raycast_1" #[l_picked])
    if JR.truth (<- JR.cor (<- JR.cor (<- JR.cor (<- JR.ge (<- JR.getField this "resultNode") (JV.int 0)) (do pure (<- JR.call (<- JR.getField this "type") "equals_1" #[(JV.str "PickRandomInstance")]))) (do pure (<- JR.call (<- JR.getField this "type") "equals_1" #[(JV.str "AjoutHasard")]))) (do pure (<- JR.call (<- JR.getField this "type") "equals_1" #[(JV.str "EstTourne")]))) then
        let mut l_matches : JV := (<- JR.call (<- JR.getInherited this "GDInstruction" "state") "picks_1" #[(<- JR.getField this "resultNode")])
        let _ := (<- JR.call l_matches "reset_0" #[])
        if JR.truth (<- JR.cor (<- JR.call (<- JR.getField this "type") "equals_1" #[(JV.str "PickRandomInstance")]) (do pure (<- JR.call (<- JR.getField this "type") "equals_1" #[(JV.str "AjoutHasard")]))) then
            let mut l_chosen : JV := (<- JR.call l_matches "choose_2" #[(<- JR.getInherited this "GDInstruction" "selection"), (<- JR.getField (<- JR.getInherited this "GDInstruction" "state") "instanceRandom")])
            if JR.truth (<- JR.cand l_chosen (do pure (JR.not (<- JR.getField this "inverted")))) then
                let _ := (<- JR.call l_matches "restrict_1" #[(<- JR.getInherited this "GDInstruction" "selection")])
                let _ := (<- JR.call this "pick_2" #[l_picked, (<- JR.call (<- JR.getInherited this "GDInstruction" "selection") "get_1" #[(JV.int 0)])])
                pure ()
            return (<- JR.ne (<- JR.getField this "inverted") l_chosen)
        if JR.truth (<- JR.call (<- JR.getField this "type") "equals_1" #[(JV.str "EstTourne")]) then
            let mut l_targets : JV := (<- JR.new "ArrayList" #[])
            let _ := (<- JR.callInherited this "GDInstruction" "collect_2" #[(<- JR.call this "p_1" #[(JV.int 1)]), l_targets])
            return (<- JR.call l_matches "facing_4" #[(<- JR.getInherited this "GDInstruction" "selection"), l_targets, (<- JR.call this "n_1" #[(JV.int 2)]), (<- JR.getField this "inverted")])
        let mut l_found : JV := (JV.bool false)
        if true then
            JR.setInherited this "GDInstruction" "selected" (JV.int 0)
            repeat
                if !(JR.truth (<- JR.lt (<- JR.getInherited this "GDInstruction" "selected") (<- JR.call (<- JR.getInherited this "GDInstruction" "selection") "size_0" #[]))) then break
                let mut l_layer : JV := (<- JR.call (<- JR.getInherited this "GDInstruction" "selection") "get_1" #[(<- JR.getInherited this "GDInstruction" "selected")])
                let _ := (<- JR.call l_matches "consider_1" #[l_layer])
                if JR.truth (<- JR.cand (JR.not (<- JR.call l_layer "isDestroyed_0" #[])) (do pure (<- JR.ne (<- JR.getField this "inverted") (<- JR.call this "test_1" #[l_layer])))) then
                    let _ := (<- JR.call l_matches "include_1" #[l_layer])
                    if JR.truth (JR.not l_found) then
                        if JR.truth (<- JR.call (JV.str "CollisionPoint") "equals_1" #[(<- JR.getField this "type")]) then
                            let _ := (<- JR.call this "pick_2" #[l_picked, l_layer])
                            pure ()
                        let _ := (<- JR.call this "pick_2" #[(<- JR.getField this "createSource"), l_layer])
                        pure ()
                    l_found := (JV.bool true)
                    pure ()
                JR.setInherited this "GDInstruction" "selected" (JR.inc (<- JR.getInherited this "GDInstruction" "selected"))
                pure ()
            pure ()
        return l_found
    if JR.truth (<- JR.call (<- JR.getField this "type") "equals_1" #[(JV.str "PickNearest")]) then
        let _ := (<- JR.call (<- JR.getField (<- JR.getInherited this "GDInstruction" "state") "nearestByNode") "remove_1" #[(<- JR.getInherited this "GDInstruction" "nearestNode")])
        if JR.truth (<- JR.call (<- JR.getInherited this "GDInstruction" "selection") "isEmpty_0" #[]) then
            return (JV.bool false)
        let mut l_x : JV := (JR.asD (<- JR.call this "n_1" #[(JV.int 1)]))
        let mut l_y : JV := (JR.asD (<- JR.call this "n_1" #[(JV.int 2)]))
        let mut l_nearest : JV := (<- JR.call (<- JR.getInherited this "GDInstruction" "selection") "get_1" #[(JV.int 0)])
        let mut l_best : JV := (JR.asD (<- JR.callStatic "Math" "hypot_2" #[(<- JR.sub (JR.toD (<- JR.call (<- JR.getField l_nearest "gdObject") "CenterX_0" #[])) l_x), (<- JR.sub (JR.toD (<- JR.call (<- JR.getField l_nearest "gdObject") "CenterY_0" #[])) l_y)]))
        for jeach84 in (<- JR.elements (<- JR.getInherited this "GDInstruction" "selection")) do
            let mut l_candidate : JV := jeach84
            let mut l_distance : JV := (JR.asD (<- JR.callStatic "Math" "hypot_2" #[(<- JR.sub (JR.toD (<- JR.call (<- JR.getField l_candidate "gdObject") "CenterX_0" #[])) l_x), (<- JR.sub (JR.toD (<- JR.call (<- JR.getField l_candidate "gdObject") "CenterY_0" #[])) l_y)]))
            if JR.truth (<- JR.cond (<- JR.getField this "inverted") (do pure (<- JR.gt l_distance l_best)) (do pure (<- JR.lt l_distance l_best))) then
                l_nearest := l_candidate
                l_best := (JR.asD l_distance)
                pure ()
            pure ()
        let _ := (<- JR.call this "pick_2" #[l_picked, l_nearest])
        if JR.truth (<- JR.ge (<- JR.getInherited this "GDInstruction" "nearestNode") (JV.int 0)) then
            let _ := (<- JR.call (<- JR.getField (<- JR.getInherited this "GDInstruction" "state") "nearestByNode") "put_2" #[(<- JR.getInherited this "GDInstruction" "nearestNode"), l_nearest])
            pure ()
        return (JV.bool true)
    if JR.truth (<- JR.cand (<- JR.ge (<- JR.getInherited this "GDInstruction" "nearestNode") (JV.int 0)) (do pure (<- JR.call (<- JR.getInherited this "GDInstruction" "selection") "contains_1" #[(<- JR.call (<- JR.getField (<- JR.getInherited this "GDInstruction" "state") "nearestByNode") "get_1" #[(<- JR.getInherited this "GDInstruction" "nearestNode")])]))) then
        let _ := (<- JR.call (<- JR.getInherited this "GDInstruction" "selection") "clear_0" #[])
        let _ := (<- JR.call (<- JR.getInherited this "GDInstruction" "selection") "add_1" #[(<- JR.call (<- JR.getField (<- JR.getInherited this "GDInstruction" "state") "nearestByNode") "get_1" #[(<- JR.getInherited this "GDInstruction" "nearestNode")])])
        pure ()
    if JR.truth (<- JR.call (<- JR.getField this "type") "equals_1" #[(JV.str "PickedInstancesCount")]) then
        return (<- JR.ne (<- JR.getField this "inverted") (<- JR.call this "matches_2" #[(<- JR.callInherited this "GDInstruction" "pickedCount_2" #[l_name, (<- JR.getInherited this "GDInstruction" "selection")]), (JV.int 1)]))
    let mut l_action : JV := (<- JR.cor (<- JR.cor (<- JR.cor (<- JR.cor (<- JR.cor (<- JR.cor (<- JR.cor (<- JR.cor (<- JR.cor (<- JR.cor (<- JR.cor (<- JR.cor (<- JR.cor (<- JR.cor (<- JR.cor (<- JR.cor (<- JR.cor (<- JR.cor (<- JR.cor (<- JR.cor (<- JR.cor (<- JR.cor (<- JR.cor (<- JR.cor (<- JR.cor (<- JR.cor (<- JR.cor (<- JR.cor (<- JR.cor (<- JR.cor (<- JR.cor (<- JR.cor (<- JR.cor (<- JR.cor (<- JR.cor (<- JR.cor (<- JR.cor (<- JR.cor (<- JR.cor (<- JR.cor (<- JR.cor (<- JR.cor (<- JR.cor (<- JR.cor (<- JR.cor (<- JR.cor (<- JR.cor (<- JR.cor (<- JR.cor (<- JR.cor (<- JR.cor (<- JR.cor (<- JR.cor (<- JR.cor (<- JR.cor (<- JR.cor (<- JR.cor (<- JR.cor (<- JR.cor (<- JR.cor (<- JR.cor (<- JR.cor (<- JR.cor (<- JR.cor (<- JR.cor (<- JR.cor (<- JR.cor (<- JR.cor (<- JR.cor (<- JR.cor (<- JR.cor (<- JR.cor (<- JR.cor (<- JR.cor (<- JR.cor (<- JR.cor (<- JR.cor (<- JR.cor (<- JR.cor (<- JR.cor (<- JR.cor (<- JR.cor (<- JR.cor (<- JR.cor (<- JR.cor (<- JR.cor (<- JR.cor (<- JR.cor (<- JR.cor (<- JR.cor (<- JR.cor (<- JR.cor (<- JR.cor (<- JR.cor (<- JR.cor (<- JR.cor (<- JR.cor (<- JR.cor (<- JR.cor (<- JR.cor (<- JR.cor (<- JR.cor (<- JR.cor (<- JR.cor (<- JR.cor (<- JR.cor (<- JR.cor (<- JR.cor (<- JR.cor (<- JR.cor (<- JR.cor (<- JR.cor (<- JR.cor (<- JR.cor (<- JR.cor (<- JR.cor (<- JR.cor (<- JR.cor (<- JR.cor (<- JR.cor (<- JR.cor (<- JR.cor (<- JR.cor (<- JR.cor (<- JR.cor (<- JR.cor (<- JR.cor (<- JR.cor (<- JR.cor (<- JR.cor (<- JR.cor (<- JR.cor (<- JR.cor (<- JR.cor (<- JR.cor (<- JR.cor (<- JR.cor (<- JR.cor (<- JR.cor (<- JR.cor (<- JR.cor (<- JR.cor (<- JR.cor (<- JR.cor (<- JR.cor (<- JR.cor (<- JR.cor (<- JR.cor (<- JR.cor (<- JR.cor (<- JR.cor (<- JR.cor (<- JR.cor (<- JR.cor (<- JR.cor (<- JR.cor (<- JR.cor (<- JR.cor (<- JR.cor (<- JR.cor (<- JR.cor (<- JR.cor (<- JR.cor (<- JR.cor (<- JR.cor (<- JR.cor (<- JR.cor (<- JR.cor (<- JR.cor (<- JR.cor (<- JR.cor (<- JR.cor (<- JR.cor (<- JR.cor (<- JR.cor (<- JR.cor (<- JR.cor (<- JR.cor (<- JR.cor (<- JR.cor (<- JR.cor (<- JR.cor (<- JR.cor (<- JR.cor (<- JR.cor (<- JR.cor (<- JR.cor (<- JR.cor (<- JR.cor (<- JR.cor (<- JR.cor (<- JR.cor (<- JR.cor (<- JR.cor (<- JR.cor (<- JR.cor (<- JR.cor (<- JR.cor (<- JR.cor (<- JR.cor (<- JR.cor (<- JR.cor (<- JR.cor (<- JR.cor (<- JR.cor (<- JR.cor (<- JR.cor (<- JR.cor (<- JR.cor (<- JR.cor (<- JR.cor (<- JR.cor (<- JR.cor (<- JR.cor ((<- JR.cand (<- JR.call (<- JR.getField this "type") "startsWith_1" #[(JV.str "LevelSelector::LevelSelector::")]) (do pure (JR.not (<- JR.call (<- JR.getField this "type") "endsWith_1" #[(JV.str "::IsAnyLevelChosen")]))))) (do pure (<- JR.ne (<- JR.getField this "orbitDefaults") (<- JR.getStatic "GDInstruction" "NO_ORBIT")))) (do pure (<- JR.call (<- JR.getField this "type") "equals_1" #[(JV.str "ObjectStack::ObjectStack::AddOnTop")]))) (do pure (<- JR.call (<- JR.getField this "type") "equals_1" #[(JV.str "ObjectStack::ObjectStack::Remove")]))) (do pure (<- JR.call (<- JR.getField this "type") "equals_1" #[(JV.str "ObjectStack::ObjectStack::Clear")]))) (do pure (<- JR.call (<- JR.getField this "type") "startsWith_1" #[(JV.str "Recolorizer::")]))) (do pure (<- JR.call (<- JR.getField this "type") "equals_1" #[(JV.str "PlayingCard::PlayingCard::SetCardId")]))) (do pure (<- JR.call (<- JR.getField this "type") "equals_1" #[(JV.str "GamepadTester::GamepadTester::SetPlayerId")]))) (do pure (<- JR.call (<- JR.getField this "type") "equals_1" #[(JV.str "CancellableDraggable::CancellableDraggable::CancelLastDragging")]))) (do pure (<- JR.call (<- JR.getField this "type") "equals_1" #[(JV.str "CancellableDraggable::CancellableDraggable::CancelLastDraggingS")]))) (do pure (<- JR.call (<- JR.getField this "type") "equals_1" #[(JV.str "Sticker::Sticker::Unstick")]))) (do pure (<- JR.call (<- JR.getField this "type") "equals_1" #[(JV.str "ObjectStack::ObjectStack::MoveInto")]))) (do pure (<- JR.call (<- JR.getField this "type") "equals_1" #[(JV.str "ObjectStack::ObjectStack::Shuffle")]))) (do pure (<- JR.call (<- JR.getField this "type") "equals_1" #[(JV.str "ThreeDFlip::ThreeDFlip::Flip")]))) (do pure (<- JR.call (<- JR.getField this "type") "equals_1" #[(JV.str "Territory::Territory::Initialize")]))) (do pure (<- JR.call (<- JR.getField this "type") "equals_1" #[(JV.str "PathPainter::PathPainter::Abort")]))) (do pure (<- JR.call (<- JR.getField this "type") "equals_1" #[(JV.str "PathPainter::PathPainter::Reset")]))) (do pure (<- JR.call (<- JR.getField this "type") "equals_1" #[(JV.str "PathPainter::PathPainter::DrawPathOnField")]))) (do pure (<- JR.call (<- JR.getField this "type") "equals_1" #[(JV.str "SpriteToggleSwitch::SpriteToggleSwitch::ToggleChecked")]))) (do pure ((<- JR.cand (<- JR.call (<- JR.getField this "type") "startsWith_1" #[(JV.str "Turret::Turret::")]) (do pure (JR.not (<- JR.call (<- JR.getField this "type") "equals_1" #[(JV.str "Turret::Turret::IsMoving")]))))))) (do pure (<- JR.call (<- JR.getField this "type") "equals_1" #[(JV.str "ThreeDFlip::ThreeDFlip::FlipToSecond")]))) (do pure ((<- JR.cand (<- JR.call (<- JR.getField this "type") "startsWith_1" #[(JV.str "Flash::Flash")]) (do pure (JR.not (<- JR.call (<- JR.getField this "type") "endsWith_1" #[(JV.str "::IsFlashing")]))))))) (do pure (<- JR.call (<- JR.getField this "type") "equals_1" #[(JV.str "ObjectSpawner::ObjectSpawner::SetSpawnerCapacity")]))) (do pure (<- JR.call (<- JR.getField this "type") "startsWith_1" #[(JV.str "VideoAction::")]))) (do pure (<- JR.call (<- JR.getField this "type") "equals_1" #[(JV.str "ObjectSpawner::ObjectSpawner::SetSpawnPeriod")]))) (do pure (<- JR.call (<- JR.getField this "type") "equals_1" #[(JV.str "ObjectSpawner::ObjectSpawner::SpawnObject")]))) (do pure ((<- JR.cand (<- JR.cand (<- JR.cand (<- JR.call (<- JR.getField this "type") "startsWith_1" #[(JV.str "MarchingSquares::MarchingSquaresBehavior::")]) (do pure (JR.not (<- JR.call (<- JR.getField this "type") "endsWith_1" #[(JV.str "::ContainsPoint")])))) (do pure (JR.not (<- JR.call (<- JR.getField this "type") "endsWith_1" #[(JV.str "::CheckFieldValue")])))) (do pure (JR.not (<- JR.call (<- JR.getField this "type") "endsWith_1" #[(JV.str "::CheckFillOutside")]))))))) (do pure (<- JR.call (<- JR.getField this "type") "startsWith_1" #[(JV.str "PrimitiveDrawing::")]))) (do pure ((<- JR.cand (<- JR.call (<- JR.getField this "type") "startsWith_1" #[(JV.str "Physics2::Add")]) (do pure (<- JR.call (<- JR.getField this "type") "contains_1" #[(JV.str "Joint")])))))) (do pure (<- JR.call (<- JR.getField this "type") "equals_1" #[(JV.str "Physics2::SetFixedRotation")]))) (do pure (<- JR.call (<- JR.getField this "type") "equals_1" #[(JV.str "Physics2::SetDynamic")]))) (do pure (<- JR.call (<- JR.getField this "type") "equals_1" #[(JV.str "Physics2::ApplyImpulse")]))) (do pure (<- JR.call (<- JR.getField this "type") "equals_1" #[(JV.str "Physics2::ApplyForceTowardPosition")]))) (do pure (<- JR.call (<- JR.getField this "type") "equals_1" #[(JV.str "Physics2::SetStatic")]))) (do pure (<- JR.call (<- JR.getField this "type") "equals_1" #[(JV.str "Physics2::LinearVelocityX")]))) (do pure (<- JR.call (<- JR.getField this "type") "equals_1" #[(JV.str "Physics2::LinearVelocityY")]))) (do pure (<- JR.call (<- JR.getField this "type") "equals_1" #[(JV.str "Physics2::LinearVelocityAngle")]))) (do pure (<- JR.call (<- JR.getField this "type") "equals_1" #[(JV.str "Physics2::LinearDamping")]))) (do pure (<- JR.call (<- JR.getField this "type") "equals_1" #[(JV.str "Physics2::ApplyForce")]))) (do pure (<- JR.call (<- JR.getField this "type") "equals_1" #[(JV.str "Physics2::ApplyImpulseTowardPosition")]))) (do pure (<- JR.call (<- JR.getField this "type") "equals_1" #[(JV.str "Physics2::ApplyPolarImpulse")]))) (do pure (<- JR.call (<- JR.getField this "type") "equals_1" #[(JV.str "Physics2::ApplyPolarForce")]))) (do pure (<- JR.call (<- JR.getField this "type") "equals_1" #[(JV.str "Physics2::ApplyTorque")]))) (do pure (<- JR.call (<- JR.getField this "type") "equals_1" #[(JV.str "ModVarObjet")]))) (do pure (<- JR.call (<- JR.getField this "type") "equals_1" #[(JV.str "OpacityCapability::OpacityBehavior::SetValue")]))) (do pure (<- JR.call (<- JR.getField this "type") "equals_1" #[(JV.str "Player::PlayerBehavior::PutBomb")]))) (do pure (<- JR.call (<- JR.getField this "type") "equals_1" #[(JV.str "Player::PlayerBehavior::AllowToWalkOnBomb")]))) (do pure (<- JR.call (<- JR.getField this "type") "equals_1" #[(JV.str "Player::PlayerBehavior::SeparateFromBomb")]))) (do pure (<- JR.call (<- JR.getField this "type") "equals_1" #[(JV.str "PauseObjectTimer")]))) (do pure (<- JR.call (<- JR.getField this "type") "equals_1" #[(JV.str "UnPauseObjectTimer")]))) (do pure (<- JR.call (<- JR.getField this "type") "equals_1" #[(JV.str "RemoveObjectTimer")]))) (do pure (<- JR.call (<- JR.getField this "type") "equals_1" #[(JV.str "Delete")]))) (do pure (<- JR.call (<- JR.getField this "type") "equals_1" #[(JV.str "ResetObjectTimer")]))) (do pure (<- JR.call (<- JR.getField this "type") "equals_1" #[(JV.str "SetNumberObjectVariable")]))) (do pure (<- JR.call (<- JR.getField this "type") "equals_1" #[(JV.str "Tween::TweenBehavior::AddObjectPositionTween2")]))) (do pure (<- JR.call (<- JR.getField this "type") "equals_1" #[(JV.str "Tween::TweenBehavior::AddObjectOpacityTween2")]))) (do pure (<- JR.call (<- JR.getField this "type") "equals_1" #[(JV.str "Tween::AddObjectOpacityTween")]))) (do pure (<- JR.call (<- JR.getField this "type") "equals_1" #[(JV.str "Tween::AddObjectScaleTween")]))) (do pure (<- JR.call (<- JR.getField this "type") "equals_1" #[(JV.str "Tween::AddObjectAngleTween")]))) (do pure (<- JR.call (<- JR.getField this "type") "equals_1" #[(JV.str "Tween::AddObjectPositionTween")]))) (do pure (<- JR.call (<- JR.getField this "type") "equals_1" #[(JV.str "Tween::AddObjectPositionXTween")]))) (do pure (<- JR.call (<- JR.getField this "type") "equals_1" #[(JV.str "Tween::AddObjectPositionYTween")]))) (do pure (<- JR.call (<- JR.getField this "type") "equals_1" #[(JV.str "Tween::TweenBehavior::AddObjectPositionXTween2")]))) (do pure (<- JR.call (<- JR.getField this "type") "equals_1" #[(JV.str "Tween::TweenBehavior::AddObjectPositionYTween2")]))) (do pure (<- JR.call (<- JR.getField this "type") "equals_1" #[(JV.str "Tween::TweenBehavior::AddObjectScaleTween2")]))) (do pure (<- JR.call (<- JR.getField this "type") "equals_1" #[(JV.str "SetCenter")]))) (do pure (<- JR.call (<- JR.getField this "type") "equals_1" #[(JV.str "SetCenterX")]))) (do pure (<- JR.call (<- JR.getField this "type") "equals_1" #[(JV.str "SetCenterY")]))) (do pure (<- JR.call (<- JR.getField this "type") "equals_1" #[(JV.str "FlippableCapability::FlippableBehavior::FlipY")]))) (do pure (<- JR.call (<- JR.getField this "type") "equals_1" #[(JV.str "FlippableCapability::FlippableBehavior::FlipX")]))) (do pure (<- JR.call (<- JR.getField this "type") "equals_1" #[(JV.str "SpriteMultitouchJoystick::SpriteMultitouchJoystick::TeleportAndPress")]))) (do pure (<- JR.call (<- JR.getField this "type") "equals_1" #[(JV.str "SpriteMultitouchJoystick::SpriteMultitouchJoystick::ActivateControl")]))) (do pure (<- JR.call (<- JR.getField this "type") "equals_1" #[(JV.str "ActivateBehavior")]))) (do pure (<- JR.call (<- JR.getField this "type") "startsWith_1" #[(JV.str "TopDownMovementBehavior::Simulate")]))) (do pure (<- JR.call (<- JR.getField this "type") "equals_1" #[(JV.str "AdvancedJump::HorizontalDash::SimulateDashKey")]))) (do pure (<- JR.call (<- JR.getField this "type") "equals_1" #[(JV.str "AdvancedJump::DiveDash::SimulateDiveKey")]))) (do pure (<- JR.call (<- JR.getField this "type") "startsWith_1" #[(JV.str "HedgehogPlatformer::HedgehogCharacter::Simulate")]))) (do pure (<- JR.call (<- JR.getField this "type") "equals_1" #[(JV.str "HedgehogPlatformer::HedgehogCharacterRolling::SimulateSpindashOrJumpKey")]))) (do pure (<- JR.call (<- JR.getField this "type") "equals_1" #[(JV.str "PlatformBehavior::SimulateLeftKey")]))) (do pure (<- JR.call (<- JR.getField this "type") "equals_1" #[(JV.str "PlatformBehavior::SimulateRightKey")]))) (do pure (<- JR.call (<- JR.getField this "type") "equals_1" #[(JV.str "PlatformBehavior::SimulateJumpKey")]))) (do pure (<- JR.call (<- JR.getField this "type") "equals_1" #[(JV.str "PlatformBehavior::SimulateUpKey")]))) (do pure (<- JR.call (<- JR.getField this "type") "equals_1" #[(JV.str "PlatformBehavior::SimulateDownKey")]))) (do pure (<- JR.call (<- JR.getField this "type") "equals_1" #[(JV.str "PlatformBehavior::SimulateLadderKey")]))) (do pure (<- JR.call (<- JR.getField this "type") "equals_1" #[(JV.str "TextContainerCapability::TextContainerBehavior::SetValue")]))) (do pure (<- JR.call (<- JR.getField this "type") "equals_1" #[(JV.str "TextInput::TextInputObject::SetText")]))) (do pure (<- JR.call (<- JR.getField this "type") "equals_1" #[(JV.str "TextObject::String")]))) (do pure (<- JR.call (<- JR.getField this "type") "equals_1" #[(JV.str "EnableEffect")]))) (do pure (<- JR.call (<- JR.getField this "type") "equals_1" #[(JV.str "SetEffectStringParameter")]))) (do pure (<- JR.call (<- JR.getField this "type") "equals_1" #[(JV.str "SetEffectDoubleParameter")]))) (do pure (<- JR.call (<- JR.getField this "type") "equals_1" #[(JV.str "SnapToGrid::SnapObjectToVirtualGrid")]))) (do pure (<- JR.call (<- JR.getField this "type") "equals_1" #[(JV.str "SetStringObjectVariable")]))) (do pure (<- JR.call (<- JR.getField this "type") "equals_1" #[(JV.str "SetBooleanObjectVariable")]))) (do pure (<- JR.call (<- JR.getField this "type") "equals_1" #[(JV.str "SetObjectVariableAsBoolean")]))) (do pure (<- JR.call (<- JR.getField this "type") "equals_1" #[(JV.str "Sticker::Sticker::Stick")]))) (do pure (<- JR.call (<- JR.getField this "type") "equals_1" #[(JV.str "ToggleObjectVariableAsBoolean")]))) (do pure (<- JR.call (<- JR.getField this "type") "equals_1" #[(JV.str "PushStringToObjectVariable")]))) (do pure (<- JR.call (<- JR.getField this "type") "equals_1" #[(JV.str "PushNumberToObjectVariable")]))) (do pure (<- JR.call (<- JR.getField this "type") "equals_1" #[(JV.str "ObjectVariableRemoveAt")]))) (do pure (<- JR.call (<- JR.getField this "type") "equals_1" #[(JV.str "PlatformBehavior::SetCanJump")]))) (do pure (<- JR.call (<- JR.getField this "type") "equals_1" #[(JV.str "PlatformBehavior::JumpSpeed")]))) (do pure (<- JR.call (<- JR.getField this "type") "equals_1" #[(JV.str "PlatformBehavior::SimulateControl")]))) (do pure (<- JR.call (<- JR.getField this "type") "equals_1" #[(JV.str "PlatformBehavior::JumpSustainTime")]))) (do pure (<- JR.call (<- JR.getField this "type") "equals_1" #[(JV.str "PlatformBehavior::Gravity")]))) (do pure (<- JR.call (<- JR.getField this "type") "equals_1" #[(JV.str "PlatformBehavior::MaxFallingSpeed")]))) (do pure (<- JR.call (<- JR.getField this "type") "equals_1" #[(JV.str "PlatformerTrajectory::PlatformerEvaluator::SetJumpHeight")]))) (do pure (<- JR.call (<- JR.getField this "type") "equals_1" #[(JV.str "PlatformerTrajectory::PlatformerEvaluator::DrawJump")]))) (do pure (<- JR.call (<- JR.getField this "type") "equals_1" #[(JV.str "SetX")]))) (do pure (<- JR.call (<- JR.getField this "type") "equals_1" #[(JV.str "SetY")]))) (do pure (<- JR.call (<- JR.getField this "type") "equals_1" #[(JV.str "Show")]))) (do pure (<- JR.call (<- JR.getField this "type") "equals_1" #[(JV.str "Hide")]))) (do pure (<- JR.call (<- JR.getField this "type") "equals_1" #[(JV.str "BehaviorRemapper::RemapForPlatformer::SetCustom")]))) (do pure (<- JR.call (<- JR.getField this "type") "equals_1" #[(JV.str "PauseAnimation")]))) (do pure (<- JR.call (<- JR.getField this "type") "equals_1" #[(JV.str "PlayAnimation")]))) (do pure (<- JR.call (<- JR.getField this "type") "equals_1" #[(JV.str "AnimatableCapability::AnimatableBehavior::PauseAnimation")]))) (do pure (<- JR.call (<- JR.getField this "type") "equals_1" #[(JV.str "AnimatableCapability::AnimatableBehavior::PlayAnimation")]))) (do pure (<- JR.call (<- JR.getField this "type") "equals_1" #[(JV.str "BBText::SetWrappingWidth")]))) (do pure (<- JR.call (<- JR.getField this "type") "equals_1" #[(JV.str "BBText::SetColor")]))) (do pure (<- JR.call (<- JR.getField this "type") "equals_1" #[(JV.str "TextObject::Text::SetFontSize")]))) (do pure (<- JR.call (<- JR.getField this "type") "equals_1" #[(JV.str "TextObject::Scale")]))) (do pure (<- JR.call (<- JR.getField this "type") "equals_1" #[(JV.str "TextObject::WrappingWidth")]))) (do pure (<- JR.call (<- JR.getField this "type") "equals_1" #[(JV.str "ResourceBar::ResourceBar::SetValue")]))) (do pure (<- JR.call (<- JR.getField this "type") "equals_1" #[(JV.str "PanelSpriteContinuousBar::PanelSpriteContinuousBar::SetValue")]))) (do pure (<- JR.call (<- JR.getField this "type") "equals_1" #[(JV.str "PanelSpriteContinuousBar::PanelSpriteContinuousBar::SetMaxValue")]))) (do pure (<- JR.call (<- JR.getField this "type") "equals_1" #[(JV.str "Tween::StopTween")]))) (do pure (<- JR.call (<- JR.getField this "type") "equals_1" #[(JV.str "Tween::TweenBehavior::AddObjectVariableTween3")]))) (do pure (<- JR.call (<- JR.getField this "type") "equals_1" #[(JV.str "Tween::TweenBehavior::AddObjectOpacityTween3")]))) (do pure ((<- JR.cand (<- JR.call (<- JR.getField this "type") "startsWith_1" #[(JV.str "AbilityBar::AbilityBar::")]) (do pure (JR.not (<- JR.call (<- JR.getField this "type") "endsWith_1" #[(JV.str "::WasTriggered")]))))))) (do pure (<- JR.call (<- JR.getField this "type") "equals_1" #[(JV.str "ScoreCounter::ScoreCounter::SetScore")]))) (do pure (<- JR.call (<- JR.getField this "type") "equals_1" #[(JV.str "PanelSpriteButton::PanelSpriteButton::SetLabelText")]))) (do pure (<- JR.call (<- JR.getField this "type") "equals_1" #[(JV.str "PanelSpriteButton::PanelSpriteButton::SetOpacity")]))) (do pure (<- JR.call (<- JR.getField this "type") "equals_1" #[(JV.str "PanelSpriteButton::PanelSpriteButton::Activate")]))) (do pure (<- JR.call (<- JR.getField this "type") "equals_1" #[(JV.str "TopDownMovementBehavior::MaxSpeed")]))) (do pure (<- JR.call (<- JR.getField this "type") "equals_1" #[(JV.str "TopDownMovementBehavior::Deceleration")]))) (do pure (<- JR.call (<- JR.getField this "type") "startsWith_1" #[(JV.str "TileMap::Set")]))) (do pure (<- JR.call (<- JR.getField this "type") "equals_1" #[(JV.str "TopDownMovementBehavior::IgnoreDefaultControls")]))) (do pure (<- JR.call (<- JR.getField this "type") "equals_1" #[(JV.str "ChangeLayer")]))) (do pure (<- JR.call (<- JR.getField this "type") "equals_1" #[(JV.str "ChangeScaleWidth")]))) (do pure (<- JR.call (<- JR.getField this "type") "equals_1" #[(JV.str "ChangeScaleHeight")]))) (do pure (<- JR.call (<- JR.getField this "type") "equals_1" #[(JV.str "SetXY")]))) (do pure (<- JR.call (<- JR.getField this "type") "equals_1" #[(JV.str "MettreXY")]))) (do pure (<- JR.call (<- JR.getField this "type") "equals_1" #[(JV.str "MettreX")]))) (do pure (<- JR.call (<- JR.getField this "type") "equals_1" #[(JV.str "MettreY")]))) (do pure (<- JR.call (<- JR.getField this "type") "equals_1" #[(JV.str "Health::Health::Hit")]))) (do pure (<- JR.call (<- JR.getField this "type") "equals_1" #[(JV.str "Health::Health::SetHealth")]))) (do pure (<- JR.call (<- JR.getField this "type") "equals_1" #[(JV.str "MagneticEffect::MagneticEffect::Attraction")]))) (do pure (<- JR.call (<- JR.getField this "type") "equals_1" #[(JV.str "MagneticEffect::MagneticEffect::StopAttraction")]))) (do pure ((<- JR.cand (<- JR.call (<- JR.getField this "type") "startsWith_1" #[(JV.str "RectangleMovement::RectangleMovement::")]) (do pure (JR.not (<- JR.call (<- JR.getField this "type") "contains_1" #[(JV.str "::Is")]))))))) (do pure (<- JR.call (<- JR.getField this "type") "equals_1" #[(JV.str "CurvedMovement::SpeedPathMovement::SetPath")]))) (do pure (<- JR.call (<- JR.getField this "type") "equals_1" #[(JV.str "CurvedMovement::SpeedPathMovement::SetPositionOnPath")]))) (do pure (<- JR.call (<- JR.getField this "type") "equals_1" #[(JV.str "CurvedMovement::SpeedPathMovement::AccelarateAt")]))) (do pure (<- JR.call (<- JR.getField this "type") "equals_1" #[(JV.str "AddForceVers")]))) (do pure (<- JR.call (<- JR.getField this "type") "equals_1" #[(JV.str "AddForceTowardObject")]))) (do pure (<- JR.call (<- JR.getField this "type") "equals_1" #[(JV.str "PutAroundPosition")]))) (do pure (<- JR.call (<- JR.getField this "type") "equals_1" #[(JV.str "PutAroundObject")]))) (do pure (<- JR.call (<- JR.getField this "type") "equals_1" #[(JV.str "AddForceAL")]))) (do pure (<- JR.call (<- JR.getField this "type") "equals_1" #[(JV.str "AddForceXY")]))) (do pure (<- JR.call (<- JR.getField this "type") "equals_1" #[(JV.str "ChangeScale")]))) (do pure (<- JR.call (<- JR.getField this "type") "equals_1" #[(JV.str "ChangePlan")]))) (do pure (<- JR.call (<- JR.getField this "type") "equals_1" #[(JV.str "SetZOrder")]))) (do pure (<- JR.call (<- JR.getField this "type") "equals_1" #[(JV.str "AnimatableCapability::AnimatableBehavior::SetSpeedScale")]))) (do pure (<- JR.call (<- JR.getField this "type") "equals_1" #[(JV.str "SpineObject::SpineObject::SetAnimation")]))) (do pure (<- JR.call (<- JR.getField this "type") "equals_1" #[(JV.str "ChangeAnimationSpeedScale")]))) (do pure (<- JR.call (<- JR.getField this "type") "equals_1" #[(JV.str "PlatformBehavior::MaxSpeed")]))) (do pure (<- JR.call (<- JR.getField this "type") "equals_1" #[(JV.str "FlipX")]))) (do pure (<- JR.call (<- JR.getField this "type") "equals_1" #[(JV.str "AnimatableCapability::AnimatableBehavior::SetName")]))) (do pure (<- JR.call (<- JR.getField this "type") "startsWith_1" #[(JV.str "Bounce::Bounce::BounceOff")]))) (do pure (<- JR.call (<- JR.getField this "type") "equals_1" #[(JV.str "SpriteToggleSwitch::SpriteToggleSwitch::SetChecked")]))) (do pure (<- JR.call (<- JR.getField this "type") "equals_1" #[(JV.str "DraggablePhysics::DraggablePhysics::SetMaxForce")]))) (do pure (<- JR.call (<- JR.getField this "type") "equals_1" #[(JV.str "DraggablePhysics::DraggablePhysics::SetMouseButton")]))) (do pure (<- JR.call (<- JR.getField this "type") "equals_1" #[(JV.str "DraggablePhysics::DraggablePhysics::SetFrequency")]))) (do pure (<- JR.call (<- JR.getField this "type") "equals_1" #[(JV.str "DraggablePhysics::DraggablePhysics::SetDamping")]))) (do pure (<- JR.call (<- JR.getField this "type") "equals_1" #[(JV.str "DraggablePhysics::DraggablePhysics::ReleaseDrag")]))) (do pure (<- JR.call (<- JR.getField this "type") "equals_1" #[(JV.str "PanelSpriteSlider::PanelSpriteSlider::SetValue")]))) (do pure (<- JR.call (<- JR.getField this "type") "equals_1" #[(JV.str "PanelSpriteSlider::PanelSpriteSlider::Activate")]))) (do pure (<- JR.call (<- JR.getField this "type") "equals_1" #[(JV.str "ScalableCapability::ScalableBehavior::SetX")]))) (do pure (<- JR.call (<- JR.getField this "type") "equals_1" #[(JV.str "ScalableCapability::ScalableBehavior::SetY")]))) (do pure (<- JR.call (<- JR.getField this "type") "equals_1" #[(JV.str "ResizableCapability::ResizableBehavior::SetWidth")]))) (do pure (<- JR.call (<- JR.getField this "type") "equals_1" #[(JV.str "ResizableCapability::ResizableBehavior::SetHeight")]))) (do pure (<- JR.call (<- JR.getField this "type") "equals_1" #[(JV.str "FaceForward::FaceForward::SetRotationSpeed")]))) (do pure (<- JR.call (<- JR.getField this "type") "equals_1" #[(JV.str "Checkbox::Checkbox::SetChecked")]))) (do pure (<- JR.call (<- JR.getField this "type") "equals_1" #[(JV.str "DraggableSliderControl::DraggableSliderControl::SetValue")]))) (do pure (<- JR.call (<- JR.getField this "type") "equals_1" #[(JV.str "DraggableSliderControl::DraggableSliderControl::SetValueMax")]))) (do pure (<- JR.call (<- JR.getField this "type") "equals_1" #[(JV.str "BitmapText::SetTint")]))) (do pure (<- JR.call (<- JR.getField this "type") "equals_1" #[(JV.str "BitmapText::BitmapTextObject::SetText")]))) (do pure (<- JR.call (<- JR.getField this "type") "equals_1" #[(JV.str "BitmapText::BitmapTextObject::SetOpacity")]))) (do pure (<- JR.call (<- JR.getField this "type") "equals_1" #[(JV.str "ScalableCapability::ScalableBehavior::SetValue")]))) (do pure (<- JR.call (<- JR.getField this "type") "equals_1" #[(JV.str "ChangeColor")]))) (do pure (<- JR.call (<- JR.getField this "type") "equals_1" #[(JV.str "Opacity")]))) (do pure (<- JR.call (<- JR.getField this "type") "equals_1" #[(JV.str "Rotate")]))) (do pure (<- JR.call (<- JR.getField this "type") "equals_1" #[(JV.str "RotateTowardPosition")]))) (do pure (<- JR.call (<- JR.getField this "type") "equals_1" #[(JV.str "TourneVersPos")]))) (do pure (<- JR.call (<- JR.getField this "type") "equals_1" #[(JV.str "TourneVers")]))) (do pure (<- JR.call (<- JR.getField this "type") "equals_1" #[(JV.str "MultitouchJoystick::MultitouchJoystick::ActivateJoystick")]))) (do pure (<- JR.call (<- JR.getField this "type") "equals_1" #[(JV.str "RotateTowardAngle")]))) (do pure (<- JR.call (<- JR.getField this "type") "equals_1" #[(JV.str "TiledUnitsBar::TiledUnitsBar::SetValue")]))) (do pure (<- JR.call (<- JR.getField this "type") "equals_1" #[(JV.str "TiledSpriteObject::Width")]))) (do pure (<- JR.call (<- JR.getField this "type") "equals_1" #[(JV.str "TiledSpriteObject::SetOpacity")]))) (do pure (<- JR.call (<- JR.getField this "type") "equals_1" #[(JV.str "TiledSpriteObject::XOffset")]))) (do pure (<- JR.call (<- JR.getField this "type") "equals_1" #[(JV.str "TiledSpriteObject::YOffset")]))) (do pure (<- JR.call (<- JR.getField this "type") "equals_1" #[(JV.str "SeparateFromObjects")]))) (do pure (<- JR.call (<- JR.getField this "type") "equals_1" #[(JV.str "AddForceTowardPosition")]))) (do pure (<- JR.call (<- JR.getField this "type") "equals_1" #[(JV.str "PathfindingBehavior::MaxSpeed")]))) (do pure (<- JR.call (<- JR.getField this "type") "equals_1" #[(JV.str "PathfindingBehavior::SetDestination")]))) (do pure (<- JR.call (<- JR.getField this "type") "equals_1" #[(JV.str "NavMeshPathfinding::MoveTo")]))) (do pure (<- JR.call (<- JR.getField this "type") "equals_1" #[(JV.str "CharacterMovement::ChooseAnimationDirection")]))) (do pure (<- JR.call (<- JR.getField this "type") "equals_1" #[(JV.str "DrawPathfinding::DrawPathfinding::DrawPathfinding")]))) (do pure (<- JR.call (<- JR.getField this "type") "equals_1" #[(JV.str "SetAngle")]))) (do pure (<- JR.call (<- JR.getField this "type") "equals_1" #[(JV.str "ChangeDirection")]))) (do pure (<- JR.call (<- JR.getField this "type") "equals_1" #[(JV.str "Arreter")]))) (do pure (<- JR.call (<- JR.getField this "type") "equals_1" #[(JV.str "ClearForces")]))) (do pure (<- JR.call (<- JR.getField this "type") "equals_1" #[(JV.str "ChangeSprite")]))) (do pure (<- JR.call (<- JR.getField this "type") "equals_1" #[(JV.str "ChangeAnimation")]))) (do pure (<- JR.call (<- JR.getField this "type") "equals_1" #[(JV.str "SetAnimationName")]))) (do pure (<- JR.call (<- JR.getField this "type") "equals_1" #[(JV.str "AnimatableCapability::AnimatableBehavior::SetIndex")])))
    let mut l_end : JV := (JR.asI (<- JR.call (<- JR.getInherited this "GDInstruction" "selection") "size_0" #[]))
    if true then
        JR.setInherited this "GDInstruction" "selected" (JV.int 0)
        let mut jfor26 := true
        repeat
            if !jfor26 then
                JR.setInherited this "GDInstruction" "selected" (JR.inc (<- JR.getInherited this "GDInstruction" "selected"))
                pure ()
            jfor26 := false
            if !(JR.truth (<- JR.lt (<- JR.getInherited this "GDInstruction" "selected") l_end)) then break
            let mut l_layer : JV := (<- JR.call (<- JR.getInherited this "GDInstruction" "selection") "get_1" #[(<- JR.getInherited this "GDInstruction" "selected")])
            if JR.truth l_action then
                if JR.truth (<- JR.cand (JR.not (<- JR.call (<- JR.getField this "buttonFilter") "isEmpty_0" #[])) (do pure (<- JR.eq (<- JR.getField this "buttonInverted") (<- JR.call this "buttonMatches_2" #[l_layer, (<- JR.getField this "buttonFilter")])))) then
                    continue
                if JR.truth (<- JR.cand (<- JR.cand (<- JR.call this "matchesNumbers_1" #[(<- JR.getField l_layer "gdObject")]) (do pure (<- JR.call this "matchesStrings_1" #[(<- JR.getField l_layer "gdObject")]))) (do pure (<- JR.call this "matchesCaptions_1" #[l_layer]))) then
                    let _ := (<- JR.call this "change_1" #[l_layer])
                    pure ()
                pure ()
            else
                if JR.truth (<- JR.cand (<- JR.getField this "pointerFilter") (do pure (JR.not (<- JR.call (<- JR.getInherited this "GDInstruction" "state") "overPointer_3" #[l_layer, (<- JR.call (<- JR.getInherited this "GDInstruction" "util") "MouseX_0" #[]), (<- JR.call (<- JR.getInherited this "GDInstruction" "util") "MouseY_0" #[])])))) then
                    continue
                else
                    if JR.truth (<- JR.ne (<- JR.getField this "inverted") (<- JR.call this "test_1" #[l_layer])) then
                        let _ := (<- JR.call this "pick_2" #[l_picked, l_layer])
                        return (JV.bool true)
            pure ()
        pure ()
    return l_action


def m_test_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_layer : JV := (JR.arg jargs 0)
    if JR.truth (<- JR.call (JV.str "GamepadTester::GamepadTester::PlayerId") "equals_1" #[(<- JR.getField this "type")]) then
        return (<- JR.cand (<- JR.gt (<- JR.alen (<- JR.getField l_layer "gamepadTester")) (JV.int 0)) (do pure (<- JR.call this "matches_2" #[(<- JR.getField (<- JR.aget (<- JR.getField l_layer "gamepadTester") (JV.int 0)) "player"), (JV.int 1)])))
    if JR.truth (<- JR.call (JV.str "ResizableCapability::ResizableBehavior::Width") "equals_1" #[(<- JR.getField this "type")]) then
        return (<- JR.call this "matches_2" #[(<- JR.cond (<- JR.eq (<- JR.getField l_layer "strokeSurface") (<- JR.getStatic "GDStrokeSurface" "EMPTY")) (do pure (<- JR.getField (<- JR.getField l_layer "gdObject") "width")) (do pure (<- JR.call (<- JR.getField l_layer "strokeSurface") "width_0" #[]))), (JV.int 2)])
    if JR.truth (<- JR.call (JV.str "ResizableCapability::ResizableBehavior::Height") "equals_1" #[(<- JR.getField this "type")]) then
        return (<- JR.call this "matches_2" #[(<- JR.cond (<- JR.eq (<- JR.getField l_layer "strokeSurface") (<- JR.getStatic "GDStrokeSurface" "EMPTY")) (do pure (<- JR.getField (<- JR.getField l_layer "gdObject") "height")) (do pure (<- JR.call (<- JR.getField l_layer "strokeSurface") "height_0" #[]))), (JV.int 2)])
    if JR.truth (<- JR.call (<- JR.getField this "type") "startsWith_1" #[(JV.str "PathPainter::PathPainter::")]) then
        if JR.truth (JR.not (<- JR.call (<- JR.getField (<- JR.getInherited this "GDInstruction" "state") "fieldPaths") "containsKey_1" #[l_layer])) then
            return (JV.bool false)
        let mut l_path : JV := (<- JR.call (<- JR.getField (<- JR.getInherited this "GDInstruction" "state") "fieldPaths") "get_1" #[l_layer])
        let mut l_x : JV := (JR.asD (<- JR.callInherited this "GDInstruction" "number_1" #[(JV.str "CursorX()")]))
        let mut l_y : JV := (JR.asD (<- JR.callInherited this "GDInstruction" "number_1" #[(JV.str "CursorY()")]))
        if JR.truth (<- JR.call l_path "step_4" #[(<- JR.call (<- JR.getInherited this "GDInstruction" "state") "frameIndex_0" #[]), (<- JR.call (<- JR.getInherited this "GDInstruction" "state") "pointerDown_1" #[(JV.str "Left")]), l_x, l_y]) then
            let _ := (<- JR.call l_path "display_3" #[l_layer, l_x, l_y])
            pure ()
        if JR.truth (<- JR.call (<- JR.getField this "type") "endsWith_1" #[(JV.str "::HasIntersectionWithBall")]) then
            let mut l_fields : JV := (<- JR.new "ArrayList" #[])
            let _ := (<- JR.callInherited this "GDInstruction" "collect_2" #[(<- JR.call this "p_1" #[(JV.int 2)]), l_fields])
            for jeach85 in (<- JR.elements l_fields) do
                let mut l_field : JV := jeach85
                if JR.truth (<- JR.cand (JR.not (<- JR.call l_field "isDestroyed_0" #[])) (do pure (<- JR.call l_path "intersects_3" #[(<- JR.getField l_field "field"), l_x, l_y]))) then
                    return (JV.bool true)
                pure ()
            return (JV.bool false)
        return (<- JR.call l_path "condition_1" #[(<- JR.getField this "type")])
    let mut l_anyType : JV := (<- JR.getField l_layer "gdObject")
    if JR.truth (<- JR.call (<- JR.getField this "type") "startsWith_1" #[(JV.str "PlayingCard::PlayingCard::Check")]) then
        return (<- JR.callInherited this "GDInstruction" "checkCard_4" #[l_layer, (<- JR.getField this "type"), (<- JR.call this "p_1" #[(JV.int 1)]), (<- JR.call this "p_1" #[(JV.int 2)])])
    if JR.truth (<- JR.call (JV.str "ObjectStack::ObjectStack::CheckHeight") "equals_1" #[(<- JR.getField this "type")]) then
        return (<- JR.eq (JR.toD (<- JR.call (<- JR.call (<- JR.getInherited this "GDInstruction" "state") "stack_1" #[l_layer]) "size_0" #[])) (<- JR.call this "n_1" #[(JV.int 2)]))
    if JR.truth (<- JR.call (JV.str "MarchingSquares::MarchingSquaresBehavior::ContainsPoint") "equals_1" #[(<- JR.getField this "type")]) then
        return (<- JR.call (<- JR.getField l_layer "field") "contains_2" #[(<- JR.call this "n_1" #[(JV.int 2)]), (<- JR.call this "n_1" #[(JV.int 3)])])
    if JR.truth (<- JR.call (JV.str "MarchingSquares::MarchingSquaresBehavior::CheckFieldValue") "equals_1" #[(<- JR.getField this "type")]) then
        return (<- JR.gt (<- JR.call (<- JR.getField l_layer "field") "valueAt_2" #[(<- JR.call this "n_1" #[(JV.int 2)]), (<- JR.call this "n_1" #[(JV.int 3)])]) (<- JR.call this "n_1" #[(JV.int 4)]))
    if JR.truth (<- JR.call (JV.str "MarchingSquares::MarchingSquaresBehavior::CheckFillOutside") "equals_1" #[(<- JR.getField this "type")]) then
        return (<- JR.eq (<- JR.call (<- JR.getField l_layer "field") "fillOutside_0" #[]) (<- JR.call this "copySetting_1" #[(JV.int 2)]))
    if JR.truth (<- JR.call (JV.str "ToggleSwitch::ToggleSwitch::IsChecked") "equals_1" #[(<- JR.getField this "type")]) then
        return (<- JR.call (<- JR.call l_layer "control_0" #[]) "checked_0" #[])
    if JR.truth (<- JR.call (JV.str "SpriteToggleSwitch::SpriteToggleSwitch::HasJustBeenToggled") "equals_1" #[(<- JR.getField this "type")]) then
        return (<- JR.call (<- JR.getInherited this "GDInstruction" "state") "justSwitched_2" #[l_layer, (<- JR.call (<- JR.getInherited this "GDInstruction" "state") "checked_1" #[l_layer])])
    if JR.truth (<- JR.call (JV.str "PanelSpriteButton::PanelSpriteButton::IsActivated") "equals_1" #[(<- JR.getField this "type")]) then
        return (<- JR.call (<- JR.getInherited this "GDInstruction" "state") "enabled_2" #[l_layer, (JV.str "ButtonFSM")])
    if JR.truth (<- JR.cand ((<- JR.cor (<- JR.call (<- JR.getField this "type") "startsWith_1" #[(JV.str "ButtonStates::ButtonFSM::")]) (do pure (<- JR.call (<- JR.getField this "type") "startsWith_1" #[(JV.str "PanelSpriteButton::PanelSpriteButton::")])))) (do pure ((<- JR.cor (<- JR.cor (<- JR.cor (<- JR.cor (<- JR.call (<- JR.getField this "type") "endsWith_1" #[(JV.str "::IsIdle")]) (do pure (<- JR.call (<- JR.getField this "type") "endsWith_1" #[(JV.str "::IsClicked")]))) (do pure (<- JR.call (<- JR.getField this "type") "endsWith_1" #[(JV.str "::IsPressed")]))) (do pure (<- JR.call (<- JR.getField this "type") "endsWith_1" #[(JV.str "::IsPressedOutside")]))) (do pure (<- JR.call (<- JR.getField this "type") "endsWith_1" #[(JV.str "::IsHovered")])))))) then
        let mut l_buttonBehavior : JV := (<- JR.cond (<- JR.call (<- JR.getField this "type") "startsWith_1" #[(JV.str "PanelSpriteButton::")]) (do pure (JV.str "ButtonFSM")) (do pure (<- JR.call this "p_1" #[(JV.int 1)])))
        return (<- JR.cand (<- JR.call (<- JR.getInherited this "GDInstruction" "state") "enabled_2" #[l_layer, l_buttonBehavior]) (do pure (<- JR.call this "buttonMatches_2" #[l_layer, (<- JR.getField this "type")])))
    if JR.truth (<- JR.call (<- JR.getField this "type") "equals_1" #[(JV.str "ObjectSpawner::ObjectSpawner::ObjectWasJustSpawned")]) then
        return (<- JR.getField (<- JR.call (<- JR.getInherited this "GDInstruction" "state") "spawner_1" #[l_layer]) "spawned")
    if JR.truth (<- JR.call (JV.str "SpriteToggleSwitch::SpriteToggleSwitch::IsChecked") "equals_1" #[(<- JR.getField this "type")]) then
        return (<- JR.call (<- JR.getInherited this "GDInstruction" "state") "checked_1" #[l_layer])
    if JR.truth (<- JR.call (JV.str "SpriteToggleSwitch::SpriteToggleSwitch::HasJustBeenChecked") "equals_1" #[(<- JR.getField this "type")]) then
        return (<- JR.call (<- JR.getInherited this "GDInstruction" "state") "justSwitched_2" #[l_layer, (JV.bool true)])
    if JR.truth (<- JR.call (JV.str "SpriteToggleSwitch::SpriteToggleSwitch::HasJustBeenUnchecked") "equals_1" #[(<- JR.getField this "type")]) then
        return (<- JR.call (<- JR.getInherited this "GDInstruction" "state") "justSwitched_2" #[l_layer, (JV.bool false)])
    if JR.truth (<- JR.call (JV.str "SpriteToggleSwitch::SpriteToggleSwitch::IsHovered") "equals_1" #[(<- JR.getField this "type")]) then
        return (<- JR.cand (<- JR.call l_layer "isVisible_0" #[]) (do pure (<- JR.call (<- JR.getInherited this "GDInstruction" "state") "hovered_3" #[l_layer, (<- JR.call (<- JR.getInherited this "GDInstruction" "util") "MouseX_0" #[]), (<- JR.call (<- JR.getInherited this "GDInstruction" "util") "MouseY_0" #[])])))
    if JR.truth (<- JR.call (JV.str "DraggablePhysics::DraggablePhysics::IsBeingDragged") "equals_1" #[(<- JR.getField this "type")]) then
        return (<- JR.call (<- JR.call (<- JR.getInherited this "GDInstruction" "state") "physics_0" #[]) "dragging_1" #[l_layer])
    if JR.truth (<- JR.cor (<- JR.call (JV.str "MultitouchJoystick::MultitouchJoystick::IsPressed") "equals_1" #[(<- JR.getField this "type")]) (do pure (<- JR.call (JV.str "MultitouchJoystick::MultitouchButton::IsPressed") "equals_1" #[(<- JR.getField this "type")]))) then
        return (<- JR.call (<- JR.getInherited this "GDInstruction" "state") "pressing_1" #[l_layer])
    if JR.truth (<- JR.call (JV.str "MultitouchJoystick::MultitouchButton::IsReleased") "equals_1" #[(<- JR.getField this "type")]) then
        return (<- JR.call (<- JR.getInherited this "GDInstruction" "state") "clicked_1" #[l_layer])
    if JR.truth (<- JR.call (JV.str "ObjectStack::ObjectStack::Height") "equals_1" #[(<- JR.getField this "type")]) then
        return (<- JR.call this "matches_2" #[(<- JR.call (<- JR.call (<- JR.getInherited this "GDInstruction" "state") "stack_1" #[l_layer]) "size_0" #[]), (JV.int 2)])
    if JR.truth (<- JR.call (JV.str "ObjectStack::ObjectStack::IsEmpty") "equals_1" #[(<- JR.getField this "type")]) then
        return (<- JR.call (<- JR.call (<- JR.getInherited this "GDInstruction" "state") "stack_1" #[l_layer]) "isEmpty_0" #[])
    if JR.truth (<- JR.cor (<- JR.cor (<- JR.cor (<- JR.call (JV.str "ObjectStack::Contains") "equals_1" #[(<- JR.getField this "type")]) (do pure (<- JR.call (JV.str "ObjectStack::ContainsAt") "equals_1" #[(<- JR.getField this "type")]))) (do pure (<- JR.call (JV.str "ObjectStack::HasOnTop") "equals_1" #[(<- JR.getField this "type")]))) (do pure (<- JR.call (JV.str "ObjectStack::ContainsBetween") "equals_1" #[(<- JR.getField this "type")]))) then
        let mut l_owners : JV := (<- JR.new "ArrayList" #[])
        let _ := (<- JR.callInherited this "GDInstruction" "collect_2" #[(<- JR.call this "p_1" #[(JV.int 1)]), l_owners])
        for jeach86 in (<- JR.elements (<- JR.getInherited this "GDInstruction" "context")) do
            let mut l_candidate : JV := jeach86
            if JR.truth (<- JR.cand (<- JR.ne l_candidate JV.null) (do pure (<- JR.call l_owners "contains_1" #[l_candidate]))) then
                let _ := (<- JR.call l_owners "clear_0" #[])
                let _ := (<- JR.call l_owners "add_1" #[l_candidate])
                break
            pure ()
        let mut l_interval : JV := (<- JR.call (<- JR.getField this "type") "equals_1" #[(JV.str "ObjectStack::ContainsBetween")])
        let mut l_at : JV := (<- JR.call (<- JR.getField this "type") "equals_1" #[(JV.str "ObjectStack::ContainsAt")])
        let mut l_low : JV := (JR.asI (<- JR.cond (<- JR.cor l_interval (do pure l_at)) (do pure (JR.toI (<- JR.call this "n_1" #[(JV.int 4)]))) (do pure (JV.int 0))))
        let mut l_high : JV := (JR.asI (<- JR.cond l_interval (do pure (JR.toI (<- JR.call this "n_1" #[(JV.int 5)]))) (do pure (<- JR.cond l_at (do pure l_low) (do pure (<- JR.getStatic "Integer" "MAX_VALUE"))))))
        for jeach87 in (<- JR.elements l_owners) do
            let mut l_owner : JV := jeach87
            let mut l_stack : JV := (<- JR.call (<- JR.getInherited this "GDInstruction" "state") "stack_1" #[l_owner])
            let mut l_position : JV := (JR.asI (<- JR.call l_stack "indexOf_1" #[l_layer]))
            if JR.truth (<- JR.lt l_position (JV.int 0)) then
                continue
            if JR.truth (<- JR.call (<- JR.getField this "type") "equals_1" #[(JV.str "ObjectStack::HasOnTop")]) then
                if JR.truth (<- JR.eq l_position (<- JR.sub (<- JR.call l_stack "size_0" #[]) (JV.int 1))) then
                    return (JV.bool true)
                pure ()
            else
                if JR.truth (<- JR.cand (<- JR.ge l_position l_low) (do pure (<- JR.le l_position l_high))) then
                    return (JV.bool true)
            pure ()
        return (JV.bool false)
    if JR.truth (<- JR.call (JV.str "ThreeDFlip::ThreeDFlip::IsFlipped") "equals_1" #[(<- JR.getField this "type")]) then
        return (<- JR.call (<- JR.getInherited this "GDInstruction" "state") "flipped_1" #[l_layer])
    if JR.truth (<- JR.call (JV.str "AdvancedJump::AdvancedJump::CanCoyoteJump") "equals_1" #[(<- JR.getField this "type")]) then
        return (<- JR.call (<- JR.getField (<- JR.getInherited this "GDInstruction" "state") "platforms") "canCoyoteJump_1" #[l_layer])
    if JR.truth (<- JR.call (JV.str "AbilityBar::AbilityBar::WasTriggered") "equals_1" #[(<- JR.getField this "type")]) then
        return (<- JR.call (<- JR.getField l_layer "abilities") "triggered_1" #[(<- JR.call this "s_1" #[(JV.int 1)])])
    if JR.truth (<- JR.call (JV.str "ScoreCounter::ScoreCounter::Score") "equals_1" #[(<- JR.getField this "type")]) then
        return (<- JR.call this "matches_2" #[(<- JR.call l_layer "score_0" #[]), (JV.int 1)])
    if JR.truth (<- JR.call (<- JR.getField this "type") "equals_1" #[(JV.str "Swipe::Swipe::IsDone")]) then
        let mut l_gesture : JV := (<- JR.getField (<- JR.getInherited this "GDInstruction" "state") "objectSwipe")
        JR.setField l_gesture "enabled" (JV.bool true)
        return (<- JR.cand (<- JR.cand (<- JR.eq (<- JR.getField l_gesture "endFrame") (<- JR.call (<- JR.getInherited this "GDInstruction" "state") "frameIndex_0" #[])) (do pure (<- JR.le (JR.toD (<- JR.sub (<- JR.getField l_gesture "end") (<- JR.getField l_gesture "start"))) (<- JR.mul (<- JR.getField this "swipeSeconds") (JV.double 1000.0))))) (do pure (<- JR.ge (<- JR.call l_gesture "measure_1" #[(JV.str "Length")]) (<- JR.getField this "swipeDistance"))))
    if JR.truth (<- JR.cand (<- JR.call (JV.str "DraggableSliderControl::DraggableSliderControl::IsBeingDragged") "equals_1" #[(<- JR.getField this "type")]) (do pure (<- JR.call (<- JR.getInherited this "GDInstruction" "state") "hasViewControl_1" #[l_layer]))) then
        return (<- JR.call (<- JR.getInherited this "GDInstruction" "state") "draggingControl_1" #[l_layer])
    if JR.truth (<- JR.call (<- JR.getField this "type") "startsWith_1" #[(JV.str "RectangleMovement::RectangleMovement::Is")]) then
        return (<- JR.call (<- JR.getField l_layer "rectanglePath") "matches_1" #[(<- JR.call (<- JR.getField this "type") "substring_1" #[(<- JR.add (<- JR.call (<- JR.getField this "type") "lastIndexOf_1" #[(JV.char 58)]) (JV.int 1))])])
    if JR.truth (<- JR.cand (<- JR.call (<- JR.getField this "type") "startsWith_1" #[(JV.str "Flash::Flash")]) (do pure (<- JR.call (<- JR.getField this "type") "endsWith_1" #[(JV.str "::IsFlashing")]))) then
        let mut l_kind : JV := (<- JR.call (<- JR.getField this "type") "substring_2" #[(JV.int 7), (<- JR.call (<- JR.getField this "type") "lastIndexOf_1" #[(JV.str "::")])])
        return (<- JR.call (<- JR.call (<- JR.getInherited this "GDInstruction" "state") "flash_4" #[l_layer, (<- JR.call this "p_1" #[(JV.int 1)]), l_kind, (JV.double 0.1)]) "running_0" #[])
    if JR.truth (<- JR.call (<- JR.getField this "type") "equals_1" #[(JV.str "CurvedMovement::SpeedPathMovement::Speed")]) then
        return (<- JR.call this "matches_2" #[(<- JR.call (<- JR.getField (<- JR.getInherited this "GDInstruction" "state") "curves") "speed_1" #[l_layer]), (JV.int 2)])
    if JR.truth (<- JR.call (<- JR.getField this "type") "equals_1" #[(JV.str "Player::PlayerBehavior::CanPutBomb")]) then
        return (<- JR.call this "canPutBomb_1" #[l_layer])
    if JR.truth (<- JR.call (<- JR.getField this "behaviorExpressions") "containsKey_1" #[(<- JR.getField this "type")]) then
        let mut l_node : JV := (<- JR.call (<- JR.getField this "behaviorExpressions") "get_1" #[(<- JR.getField this "type")])
        let mut l_args : JV := (<- JR.newArray "L" 1 #[(<- JR.add (<- JR.alen (<- JR.getField this "parameters")) (JV.int 1))])
        JR.aset l_args (JV.int 1) l_layer
        JR.aset l_args (JV.int 2) (<- JR.call this "p_1" #[(JV.int 1)])
        let mut l_others : JV := (<- JR.new "ArrayList" #[])
        if true then
            let mut l_p : JV := (JR.asI (JV.int 2))
            repeat
                if !(JR.truth (<- JR.lt l_p (<- JR.alen (<- JR.getField this "parameters")))) then break
                let _ := (<- JR.callInherited this "GDInstruction" "collect_2" #[(<- JR.call this "p_1" #[l_p]), l_others])
                JR.aset l_args (<- JR.add l_p (JV.int 1)) (<- JR.cond (<- JR.call l_others "isEmpty_0" #[]) (do pure (<- JR.call this "s_1" #[l_p])) (do pure (<- JR.call l_others "get_1" #[(JV.int 0)])))
                l_p := (JR.inc l_p)
                pure ()
            pure ()
        let _ := (<- JR.call l_node "processExtensionParams_4" #[l_args, (<- JR.newArray "I" 1 #[(<- JR.alen l_args)]), (<- JR.newArray "J" 1 #[(<- JR.alen l_args)]), (<- JR.newArray "F" 1 #[(<- JR.alen l_args)])])
        let mut l_result : JV := (<- JR.call l_node "getReturnValue_0" #[])
        if JR.truth (<- JR.cand (<- JR.instanceOf l_result "String") (do pure (<- JR.ge (<- JR.alen (<- JR.getField this "parameters")) (JV.int 4)))) then
            return (<- JR.callStatic "GDInstructionOperands" "compare_3" #[(<- JR.call (l_result) "compareTo_1" #[(<- JR.call this "s_1" #[(JV.int 3)])]), (<- JR.call this "p_1" #[(JV.int 2)]), (JV.int 0)])
        if JR.truth (<- JR.cand (<- JR.cand (<- JR.instanceOf l_result "Number") (do pure (<- JR.ge (<- JR.alen (<- JR.getField this "parameters")) (JV.int 4)))) (do pure ((<- JR.cor (<- JR.cor (<- JR.cor (<- JR.call (JV.str "=") "equals_1" #[(<- JR.call this "p_1" #[(JV.int 2)])]) (do pure (<- JR.call (JV.str "!=") "equals_1" #[(<- JR.call this "p_1" #[(JV.int 2)])]))) (do pure (<- JR.call (<- JR.call this "p_1" #[(JV.int 2)]) "startsWith_1" #[(JV.str "<")]))) (do pure (<- JR.call (<- JR.call this "p_1" #[(JV.int 2)]) "startsWith_1" #[(JV.str ">")])))))) then
            return (<- JR.call this "matches_2" #[(<- JR.call (l_result) "doubleValue_0" #[]), (JV.int 2)])
        return (<- JR.call (JV.bool true) "equals_1" #[l_result])
    if true then
        let jsw12 : JV := (<- JR.getField this "type")
        let mut jfall12 := false
        let mut l_stick : JV := JV.null
        let mut l_stickX : JV := JV.null
        let mut l_stickY : JV := JV.null
        let mut l_pushed : JV := JV.null
        let mut l_distanceTargets : JV := JV.null
        let mut l_limit : JV := JV.null
        let mut l_booleanPath : JV := JV.null
        let mut l_objectNumber : JV := JV.null
        let mut l_value : JV := JV.null
        let mut l_effect : JV := JV.null
        let mut l_colliders : JV := JV.null
        let mut l_vx : JV := JV.null
        let mut l_vy : JV := JV.null
        let mut l_angle : JV := JV.null
        repeat
            if jfall12 || JR.caseOf jsw12 #[(JV.str "Tween::Exists")] then
                jfall12 := true
                pure ()
            if jfall12 || JR.caseOf jsw12 #[(JV.str "Tween::HasFinished")] then
                jfall12 := true
                return (<- JR.call (<- JR.getField (<- JR.getInherited this "GDInstruction" "state") "tweens") "finished_2" #[l_layer, (<- JR.call this "s_1" #[(JV.int 2)])])
            if jfall12 || JR.caseOf jsw12 #[(JV.str "Tween::IsPlaying")] then
                jfall12 := true
                return (<- JR.call (<- JR.getField (<- JR.getInherited this "GDInstruction" "state") "tweens") "playing_2" #[l_layer, (<- JR.call this "s_1" #[(JV.int 2)])])
            if jfall12 || JR.caseOf jsw12 #[(JV.str "CompareObjectTimer")] then
                jfall12 := true
                return (<- JR.call this "matches_2" #[(<- JR.call (<- JR.getInherited this "GDInstruction" "state") "objectSeconds_2" #[l_layer, (<- JR.call this "s_1" #[(JV.int 1)])]), (JV.int 2)])
            if jfall12 || JR.caseOf jsw12 #[(JV.str "AnimatableCapability::AnimatableBehavior::Index")] then
                jfall12 := true
                return (<- JR.call this "matches_2" #[(<- JR.getField l_anyType "animation"), (JV.int 2)])
            if jfall12 || JR.caseOf jsw12 #[(JV.str "OpacityCapability::OpacityBehavior::Value")] then
                jfall12 := true
                return (<- JR.call this "matches_2" #[(<- JR.getField l_anyType "opacity"), (JV.int 2)])
            if jfall12 || JR.caseOf jsw12 #[(JV.str "SpriteMultitouchJoystick::SpriteMultitouchJoystick::IsDirectionPushed4Way")] then
                jfall12 := true
                pure ()
            if jfall12 || JR.caseOf jsw12 #[(JV.str "SpriteMultitouchJoystick::SpriteMultitouchJoystick::IsDirectionPushed8Way")] then
                jfall12 := true
                if JR.truth (<- JR.cor (JR.not ((<- JR.instanceOf l_anyType "SoftJoystickInterface"))) (do pure (JR.not (<- JR.call (<- JR.getInherited this "GDInstruction" "state") "pointerDown_0" #[])))) then
                    return (JV.bool false)
                l_stick := l_anyType
                if JR.truth (JR.not (<- JR.call (<- JR.getInherited this "GDInstruction" "state") "hasPointer_1" #[(<- JR.call l_stick "getId_0" #[])])) then
                    return (JV.bool false)
                l_stickX := (JR.asD (JR.toD (<- JR.call l_stick "StickForceX_0" #[])))
                l_stickY := (JR.asD (JR.toD (<- JR.call l_stick "StickForceY_0" #[])))
                if JR.truth (<- JR.lt (<- JR.callStatic "Math" "max_2" #[(<- JR.callStatic "Math" "abs_1" #[l_stickX]), (<- JR.callStatic "Math" "abs_1" #[l_stickY])]) (JV.double 0.1)) then
                    return (JV.bool false)
                if JR.truth (<- JR.call (<- JR.getField this "type") "endsWith_1" #[(JV.str "8Way")]) then
                    let mut l_vertical : JV := (<- JR.cond (<- JR.gt (<- JR.callStatic "Math" "abs_1" #[l_stickY]) (<- JR.mul (JV.double 0.4142) (<- JR.callStatic "Math" "abs_1" #[l_stickX]))) (do pure ((<- JR.cond (<- JR.lt l_stickY (JV.double 0.0)) (do pure (JV.str "Down")) (do pure (JV.str "Up"))))) (do pure (JV.str "")))
                    let mut l_horizontal : JV := (<- JR.cond (<- JR.gt (<- JR.callStatic "Math" "abs_1" #[l_stickX]) (<- JR.mul (JV.double 0.4142) (<- JR.callStatic "Math" "abs_1" #[l_stickY]))) (do pure ((<- JR.cond (<- JR.lt l_stickX (JV.double 0.0)) (do pure (JV.str "Left")) (do pure (JV.str "Right"))))) (do pure (JV.str "")))
                    return (<- JR.call ((<- JR.concat l_vertical l_horizontal)) "equalsIgnoreCase_1" #[(<- JR.call this "s_1" #[(JV.int 1)])])
                l_pushed := (<- JR.cond (<- JR.gt (<- JR.callStatic "Math" "abs_1" #[l_stickX]) (<- JR.callStatic "Math" "abs_1" #[l_stickY])) (do pure ((<- JR.cond (<- JR.lt l_stickX (JV.double 0.0)) (do pure (JV.str "Left")) (do pure (JV.str "Right"))))) (do pure ((<- JR.cond (<- JR.lt l_stickY (JV.double 0.0)) (do pure (JV.str "Down")) (do pure (JV.str "Up"))))))
                return (<- JR.call l_pushed "equalsIgnoreCase_1" #[(<- JR.call this "s_1" #[(JV.int 1)])])
            if jfall12 || JR.caseOf jsw12 #[(JV.str "TopDownMovementBehavior::TopDownMovementBehavior::IsMovementAngleAround")] then
                jfall12 := true
                return (<- JR.call (<- JR.getField (<- JR.getInherited this "GDInstruction" "state") "topDown") "movingAround_3" #[l_layer, (<- JR.call this "n_1" #[(JV.int 2)]), (<- JR.call this "n_1" #[(JV.int 3)])])
            if jfall12 || JR.caseOf jsw12 #[(JV.str "TopDownMovementBehavior::IsMoving")] then
                jfall12 := true
                return (<- JR.cor (<- JR.cor (<- JR.call (<- JR.getField (<- JR.getInherited this "GDInstruction" "state") "topDown") "moving_1" #[l_layer]) (do pure (<- JR.ne (<- JR.call (<- JR.call (<- JR.call l_layer "getVelocityProperties_0" #[]) "getVelocityXBasicDecimalP_0" #[]) "getUnscaled_0" #[]) (JV.int 0)))) (do pure (<- JR.ne (<- JR.call (<- JR.call (<- JR.call l_layer "getVelocityProperties_0" #[]) "getVelocityYBasicDecimalP_0" #[]) "getUnscaled_0" #[]) (JV.int 0))))
            if jfall12 || JR.caseOf jsw12 #[(JV.str "Distance")] then
                jfall12 := true
                l_distanceTargets := (<- JR.new "ArrayList" #[])
                let _ := (<- JR.callInherited this "GDInstruction" "collect_2" #[(<- JR.call this "p_1" #[(JV.int 1)]), l_distanceTargets])
                l_limit := (JR.asD (<- JR.call this "n_1" #[(JV.int 2)]))
                for jeach88 in (<- JR.elements l_distanceTargets) do
                    let mut l_otherLayer : JV := jeach88
                    if JR.truth (<- JR.cand (<- JR.cand (<- JR.ne l_layer l_otherLayer) (do pure (JR.not (<- JR.call l_otherLayer "isDestroyed_0" #[])))) (do pure (<- JR.lt (<- JR.callStatic "Math" "hypot_2" #[(<- JR.sub (<- JR.call (<- JR.getField l_otherLayer "gdObject") "CenterX_0" #[]) (<- JR.call l_anyType "CenterX_0" #[])), (<- JR.sub (<- JR.call (<- JR.getField l_otherLayer "gdObject") "CenterY_0" #[]) (<- JR.call l_anyType "CenterY_0" #[]))]) l_limit))) then
                        return (JV.bool true)
                    pure ()
                return (JV.bool false)
            if jfall12 || JR.caseOf jsw12 #[(JV.str "ZOrder")] then
                jfall12 := true
                pure ()
            if jfall12 || JR.caseOf jsw12 #[(JV.str "Plan")] then
                jfall12 := true
                return (<- JR.call this "matches_2" #[(<- JR.sub (<- JR.getField l_anyType "zOrder") (<- JR.getField l_anyType "placementDepthBase")), (JV.int 1)])
            if jfall12 || JR.caseOf jsw12 #[(JV.str "TileMap::TilemapJsonFile")] then
                jfall12 := true
                return (<- JR.call (<- JR.getField (<- JR.getField l_layer "tiledScene") "file") "equals_1" #[(<- JR.call this "p_1" #[(JV.int 1)])])
            if jfall12 || JR.caseOf jsw12 #[(JV.str "TileMap::DisplayMode")] then
                jfall12 := true
                return (<- JR.call (<- JR.getField (<- JR.getField l_layer "tiledScene") "mode") "equals_1" #[(<- JR.call this "s_1" #[(JV.int 1)])])
            if jfall12 || JR.caseOf jsw12 #[(JV.str "TileMap::LayerIndex")] then
                jfall12 := true
                return (<- JR.call this "matches_2" #[(<- JR.getField (<- JR.getField l_layer "tiledScene") "index"), (JV.int 1)])
            if jfall12 || JR.caseOf jsw12 #[(JV.str "Sprite")] then
                jfall12 := true
                return (<- JR.call this "matches_2" #[(<- JR.call (<- JR.call l_layer "getIndexedAnimationInterface_0" #[]) "getFrame_0" #[]), (JV.int 1)])
            if jfall12 || JR.caseOf jsw12 #[(JV.str "PathfindingBehavior::PathfindingBehavior::MovementAngleIsAround")] then
                jfall12 := true
                return (<- JR.call (<- JR.getField (<- JR.getInherited this "GDInstruction" "state") "paths") "movingAround_3" #[l_layer, (<- JR.call this "n_1" #[(JV.int 2)]), (<- JR.call this "n_1" #[(JV.int 3)])])
            if jfall12 || JR.caseOf jsw12 #[(JV.str "PathfindingBehavior::Speed")] then
                jfall12 := true
                return (<- JR.call this "matches_2" #[(<- JR.call (<- JR.getField (<- JR.getInherited this "GDInstruction" "state") "paths") "speed_1" #[l_layer]), (JV.int 2)])
            if jfall12 || JR.caseOf jsw12 #[(JV.str "BehaviorActivated")] then
                jfall12 := true
                return (<- JR.call (<- JR.getInherited this "GDInstruction" "state") "enabled_2" #[l_layer, (<- JR.call this "p_1" #[(JV.int 1)])])
            if jfall12 || JR.caseOf jsw12 #[(JV.str "CharacterMovement::IsMoving")] then
                jfall12 := true
                return (<- JR.cor (<- JR.call (<- JR.getField (<- JR.getInherited this "GDInstruction" "state") "topDown") "moving_1" #[l_layer]) (do pure (<- JR.cand (<- JR.call (<- JR.getInherited this "GDInstruction" "state") "enabled_2" #[l_layer, (<- JR.call this "p_1" #[(JV.int 2)])]) (do pure (<- JR.gt (<- JR.call (<- JR.getField (<- JR.getInherited this "GDInstruction" "state") "navigation") "distanceSquared_1" #[l_layer]) (JV.int 9))))))
            if jfall12 || JR.caseOf jsw12 #[(JV.str "NavMeshPathfinding::DestinationReached")] then
                jfall12 := true
                return (<- JR.call (<- JR.getField (<- JR.getInherited this "GDInstruction" "state") "navigation") "reached_1" #[l_layer])
            if jfall12 || JR.caseOf jsw12 #[(JV.str "NavMeshPathfinding::PathFound")] then
                jfall12 := true
                return (<- JR.call (<- JR.getField (<- JR.getInherited this "GDInstruction" "state") "navigation") "found_1" #[l_layer])
            if jfall12 || JR.caseOf jsw12 #[(JV.str "Physics2::IsSleeping")] then
                jfall12 := true
                return (<- JR.call (<- JR.call (<- JR.getInherited this "GDInstruction" "state") "physics_0" #[]) "sleeping_1" #[l_layer])
            if jfall12 || JR.caseOf jsw12 #[(JV.str "Physics2::JointFirstObject")] then
                jfall12 := true
                return (<- JR.call (<- JR.call (<- JR.getInherited this "GDInstruction" "state") "physics_0" #[]) "firstJointBody_2" #[l_layer, (JR.toI (<- JR.call this "n_1" #[(JV.int 2)]))])
            if jfall12 || JR.caseOf jsw12 #[(JV.str "PathfindingBehavior::PathFound")] then
                jfall12 := true
                return (<- JR.call (<- JR.getField (<- JR.getInherited this "GDInstruction" "state") "paths") "found_1" #[l_layer])
            if jfall12 || JR.caseOf jsw12 #[(JV.str "ScalableCapability::ScalableBehavior::X")] then
                jfall12 := true
                return (<- JR.call this "matches_2" #[(<- JR.getField l_anyType "scaleX"), (JV.int 2)])
            if jfall12 || JR.caseOf jsw12 #[(JV.str "ScalableCapability::ScalableBehavior::Y")] then
                jfall12 := true
                return (<- JR.call this "matches_2" #[(<- JR.getField l_anyType "scaleY"), (JV.int 2)])
            if jfall12 || JR.caseOf jsw12 #[(JV.str "ResizableCapability::ResizableBehavior::Width")] then
                jfall12 := true
                return (<- JR.call this "matches_2" #[(<- JR.getField l_anyType "width"), (JV.int 2)])
            if jfall12 || JR.caseOf jsw12 #[(JV.str "ResizableCapability::ResizableBehavior::Height")] then
                jfall12 := true
                return (<- JR.call this "matches_2" #[(<- JR.getField l_anyType "height"), (JV.int 2)])
            if jfall12 || JR.caseOf jsw12 #[(JV.str "ScaleWidth")] then
                jfall12 := true
                return (<- JR.call this "matches_2" #[(<- JR.getField l_anyType "scaleX"), (JV.int 1)])
            if jfall12 || JR.caseOf jsw12 #[(JV.str "BBText::IsWrappingWidth")] then
                jfall12 := true
                return (<- JR.call this "matches_2" #[(<- JR.getField (<- JR.call l_layer "textStyle_0" #[]) "wrap"), (JV.int 1)])
            if jfall12 || JR.caseOf jsw12 #[(JV.str "Video::ToggleRequested")] then
                jfall12 := true
                if true then
                    if JR.truth (JR.not (<- JR.call (<- JR.getInherited this "GDInstruction" "state") "overPointer_3" #[l_layer, (<- JR.call (<- JR.getInherited this "GDInstruction" "util") "MouseX_0" #[]), (<- JR.call (<- JR.getInherited this "GDInstruction" "util") "MouseY_0" #[])])) then
                        return (<- JR.call (<- JR.getField l_anyType "video") "toggleRequested_1" #[(JV.bool false)])
                    if JR.truth (<- JR.call (<- JR.getInherited this "GDInstruction" "state") "held_1" #[(JV.str "Space")]) then
                        return (<- JR.call (<- JR.getField l_anyType "video") "toggleRequested_1" #[(JV.bool true)])
                    if JR.truth (JR.not (<- JR.call (<- JR.getInherited this "GDInstruction" "state") "pointerReleased_1" #[(JV.str "Left")])) then
                        return (<- JR.call (<- JR.getField l_anyType "video") "toggleRequested_1" #[(JV.bool false)])
                    let mut l_videoControls : JV := (<- JR.new "ArrayList" #[])
                    let _ := (<- JR.callInherited this "GDInstruction" "collect_2" #[(<- JR.call this "p_1" #[(JV.int 1)]), l_videoControls])
                    for jeach89 in (<- JR.elements l_videoControls) do
                        let mut l_button : JV := jeach89
                        if JR.truth (<- JR.call (<- JR.getInherited this "GDInstruction" "state") "clicked_1" #[l_button]) then
                            return (<- JR.call (<- JR.getField l_anyType "video") "toggleRequested_1" #[(JV.bool true)])
                        pure ()
                    let _ := (<- JR.callInherited this "GDInstruction" "collect_2" #[(<- JR.call this "p_1" #[(JV.int 2)]), l_videoControls])
                    for jeach90 in (<- JR.elements l_videoControls) do
                        let mut l_control : JV := jeach90
                        if JR.truth (<- JR.call (<- JR.getInherited this "GDInstruction" "state") "clicked_1" #[l_control]) then
                            return (<- JR.call (<- JR.getField l_anyType "video") "toggleRequested_1" #[(JV.bool false)])
                        pure ()
                    return (<- JR.call (<- JR.getField l_anyType "video") "toggleRequested_1" #[(<- JR.call (<- JR.getInherited this "GDInstruction" "state") "clicked_1" #[l_layer])])
                pure ()
            if jfall12 || JR.caseOf jsw12 #[(JV.str "Video::WasPlaying")] then
                jfall12 := true
                return (<- JR.call (<- JR.getField l_anyType "video") "wasPlaying_0" #[])
            if jfall12 || JR.caseOf jsw12 #[(JV.str "Video::WasPaused")] then
                jfall12 := true
                return (JR.not (<- JR.call (<- JR.getField l_anyType "video") "wasPlaying_0" #[]))
            if jfall12 || JR.caseOf jsw12 #[(JV.str "Video::Play")] then
                jfall12 := true
                return (<- JR.call (<- JR.getField l_anyType "video") "playing_0" #[])
            if jfall12 || JR.caseOf jsw12 #[(JV.str "Video::Pause")] then
                jfall12 := true
                return (JR.not (<- JR.call (<- JR.getField l_anyType "video") "playing_0" #[]))
            if jfall12 || JR.caseOf jsw12 #[(JV.str "Video::Mute")] then
                jfall12 := true
                return (<- JR.call (<- JR.getField l_anyType "video") "muted_0" #[])
            if jfall12 || JR.caseOf jsw12 #[(JV.str "Video::Loop")] then
                jfall12 := true
                return (<- JR.call (<- JR.getField l_anyType "video") "looping_0" #[])
            if jfall12 || JR.caseOf jsw12 #[(JV.str "Video::Volume")] then
                jfall12 := true
                return (<- JR.call this "matches_2" #[(<- JR.call (<- JR.getField l_anyType "video") "volume_0" #[]), (JV.int 1)])
            if jfall12 || JR.caseOf jsw12 #[(JV.str "Video::CurrentTime")] then
                jfall12 := true
                return (<- JR.call this "matches_2" #[(<- JR.call (<- JR.getField l_anyType "video") "time_0" #[]), (JV.int 1)])
            if jfall12 || JR.caseOf jsw12 #[(JV.str "Opacity")] then
                jfall12 := true
                pure ()
            if jfall12 || JR.caseOf jsw12 #[(JV.str "CompareOpacity")] then
                jfall12 := true
                pure ()
            if jfall12 || JR.caseOf jsw12 #[(JV.str "TextObject::Opacity")] then
                jfall12 := true
                return (<- JR.call this "matches_2" #[(<- JR.getField l_anyType "opacity"), (JV.int 1)])
            if jfall12 || JR.caseOf jsw12 #[(JV.str "PosX")] then
                jfall12 := true
                return (<- JR.call this "matches_2" #[(<- JR.call l_anyType "X_0" #[]), (JV.int 1)])
            if jfall12 || JR.caseOf jsw12 #[(JV.str "PosY")] then
                jfall12 := true
                return (<- JR.call this "matches_2" #[(<- JR.call l_anyType "Y_0" #[]), (JV.int 1)])
            if jfall12 || JR.caseOf jsw12 #[(JV.str "ObjectVariableChildCount")] then
                jfall12 := true
                return (<- JR.call this "matches_2" #[(<- JR.call (<- JR.getInherited this "GDInstruction" "variables") "count_2" #[l_anyType, (<- JR.callInherited this "GDInstruction" "structurePath_1" #[(<- JR.call this "p_1" #[(JV.int 1)])])]), (JV.int 2)])
            if jfall12 || JR.caseOf jsw12 #[(JV.str "BooleanObjectVariable")] then
                jfall12 := true
                l_booleanPath := (<- JR.cond (<- JR.call (<- JR.call this "p_1" #[(JV.int 1)]) "contains_1" #[(JV.str "[")]) (do pure (<- JR.callInherited this "GDInstruction" "structurePath_1" #[(<- JR.call this "p_1" #[(JV.int 1)])])) (do pure (<- JR.call this "p_1" #[(JV.int 1)])))
                return (<- JR.eq ((<- JR.cand (<- JR.call (<- JR.getInherited this "GDInstruction" "variables") "has_2" #[l_anyType, l_booleanPath]) (do pure (<- JR.call (JV.bool true) "equals_1" #[(<- JR.call (<- JR.getInherited this "GDInstruction" "variables") "get_2" #[l_anyType, l_booleanPath])])))) (<- JR.callStatic "Boolean" "parseBoolean_1" #[(<- JR.call this "p_1" #[(JV.int 2)])]))
            if jfall12 || JR.caseOf jsw12 #[(JV.str "ObjectVariableAsBoolean")] then
                jfall12 := true
                return (<- JR.eq (<- JR.call (JV.bool true) "equals_1" #[(<- JR.call (<- JR.getInherited this "GDInstruction" "variables") "get_2" #[l_anyType, (<- JR.call this "p_1" #[(JV.int 1)])])]) (<- JR.callStatic "Boolean" "parseBoolean_1" #[(<- JR.call this "p_1" #[(JV.int 2)])]))
            if jfall12 || JR.caseOf jsw12 #[(JV.str "TextInput::TextInputObject::Focused")] then
                jfall12 := true
                return (<- JR.call (<- JR.call (<- JR.call l_layer "getDimensionalBehavior_0" #[]) "getAnimationBehavior_0" #[]) "hasFocus_0" #[])
            if jfall12 || JR.caseOf jsw12 #[(JV.str "CompareObjectText")] then
                jfall12 := true
                pure ()
            if jfall12 || JR.caseOf jsw12 #[(JV.str "TextInput::TextInputObject::Text")] then
                jfall12 := true
                return (<- JR.callStatic "GDInstructionOperands" "compare_3" #[(<- JR.call (<- JR.call l_layer "Text_0" #[]) "compareTo_1" #[(<- JR.call this "s_1" #[(JV.int 2)])]), (<- JR.call this "p_1" #[(JV.int 1)]), (JV.int 0)])
            if jfall12 || JR.caseOf jsw12 #[(JV.str "TextContainerCapability::TextContainerBehavior::Value")] then
                jfall12 := true
                return (<- JR.callStatic "GDInstructionOperands" "compare_3" #[(<- JR.call (<- JR.call l_layer "Text_0" #[]) "compareTo_1" #[(<- JR.call this "s_1" #[(JV.int 3)])]), (<- JR.call this "p_1" #[(JV.int 2)]), (JV.int 0)])
            if jfall12 || JR.caseOf jsw12 #[(JV.str "VarObjet")] then
                jfall12 := true
                if JR.truth (<- JR.cor (<- JR.call (<- JR.call this "p_1" #[(JV.int 3)]) "contains_1" #[(JV.str ".Variable(")]) (do pure (<- JR.instanceOf (<- JR.call (<- JR.getInherited this "GDInstruction" "variables") "get_2" #[l_anyType, (<- JR.call this "p_1" #[(JV.int 1)])]) "String"))) then
                    return (<- JR.call this "matches_2" #[(<- JR.callInherited this "GDInstruction" "numericVariable_2" #[l_anyType, (<- JR.call this "p_1" #[(JV.int 1)])]), (JV.int 2)])
                pure ()
            if jfall12 || JR.caseOf jsw12 #[(JV.str "NumberObjectVariable")] then
                jfall12 := true
                l_objectNumber := (<- JR.call (<- JR.getInherited this "GDInstruction" "variables") "get_2" #[l_anyType, (<- JR.call this "p_1" #[(JV.int 1)])])
                return (<- JR.call this "matches_2" #[(<- JR.cond (<- JR.instanceOf l_objectNumber "Number") (do pure (<- JR.call (l_objectNumber) "doubleValue_0" #[])) (do pure (JV.int 0))), (JV.int 2)])
            if jfall12 || JR.caseOf jsw12 #[(JV.str "StringObjectVariable")] then
                jfall12 := true
                l_value := (<- JR.cond (<- JR.call (<- JR.getInherited this "GDInstruction" "variables") "has_2" #[l_anyType, (<- JR.call this "p_1" #[(JV.int 1)])]) (do pure (<- JR.call (<- JR.call (<- JR.getInherited this "GDInstruction" "variables") "get_2" #[l_anyType, (<- JR.call this "p_1" #[(JV.int 1)])]) "toString_0" #[])) (do pure (JV.str "")))
                return (<- JR.callStatic "GDInstructionOperands" "compare_3" #[(<- JR.call l_value "compareTo_1" #[(<- JR.call this "s_1" #[(JV.int 3)])]), (<- JR.call this "p_1" #[(JV.int 2)]), (JV.int 0)])
            if jfall12 || JR.caseOf jsw12 #[(JV.str "IsEffectEnabled")] then
                jfall12 := true
                l_effect := (<- JR.call this "s_1" #[(JV.int 1)])
                return (<- JR.cand (<- JR.call l_anyType "hasEffect_1" #[l_effect]) (do pure (JR.not (<- JR.call (JV.str "false") "equals_1" #[(<- JR.call (<- JR.call (<- JR.getInherited this "GDInstruction" "state") "effects_1" #[l_layer]) "get_1" #[l_effect])]))))
            if jfall12 || JR.caseOf jsw12 #[(JV.str "Checkbox::Checkbox::IsChecked")] then
                jfall12 := true
                return (<- JR.call (<- JR.call l_layer "control_0" #[]) "checked_0" #[])
            if jfall12 || JR.caseOf jsw12 #[(JV.str "PanelSpriteSlider::PanelSpriteSlider::IsBeingDragged")] then
                jfall12 := true
                return (<- JR.cand (<- JR.call (<- JR.getInherited this "GDInstruction" "state") "enabled_2" #[l_layer, (JV.str "PanelSpriteSlider")]) (do pure (<- JR.call (<- JR.getInherited this "GDInstruction" "state") "pressing_1" #[l_layer])))
            if jfall12 || JR.caseOf jsw12 #[(JV.str "LevelSelector::LevelSelector::IsAnyLevelChosen")] then
                jfall12 := true
                return (<- JR.gt (<- JR.getField (<- JR.getField l_layer "selector") "chosen") (JV.int 0))
            if jfall12 || JR.caseOf jsw12 #[(JV.str "TopDownMovementBehavior::XVelocity")] then
                jfall12 := true
                return (<- JR.call this "matches_2" #[(<- JR.call (<- JR.getField (<- JR.getInherited this "GDInstruction" "state") "topDown") "velocity_2" #[l_layer, (JV.bool true)]), (JV.int 2)])
            if jfall12 || JR.caseOf jsw12 #[(JV.str "TopDownMovementBehavior::YVelocity")] then
                jfall12 := true
                return (<- JR.call this "matches_2" #[(<- JR.call (<- JR.getField (<- JR.getInherited this "GDInstruction" "state") "topDown") "velocity_2" #[l_layer, (JV.bool false)]), (JV.int 2)])
            if jfall12 || JR.caseOf jsw12 #[(JV.str "Visible")] then
                jfall12 := true
                return (<- JR.call l_layer "isVisible_0" #[])
            if jfall12 || JR.caseOf jsw12 #[(JV.str "Invisible")] then
                jfall12 := true
                return (JR.not (<- JR.call l_layer "isVisible_0" #[]))
            if jfall12 || JR.caseOf jsw12 #[(JV.str "Arret")] then
                jfall12 := true
                return (<- JR.cand (<- JR.cand (<- JR.eq (<- JR.call (<- JR.call (<- JR.call l_layer "getVelocityProperties_0" #[]) "getVelocityXBasicDecimalP_0" #[]) "getUnscaled_0" #[]) (JV.int 0)) (do pure (<- JR.eq (<- JR.call (<- JR.call (<- JR.call l_layer "getVelocityProperties_0" #[]) "getVelocityYBasicDecimalP_0" #[]) "getUnscaled_0" #[]) (JV.int 0)))) (do pure (<- JR.eq (<- JR.call (<- JR.call (<- JR.call l_layer "getVelocityProperties_0" #[]) "getVelocityZBasicDecimalP_0" #[]) "getUnscaled_0" #[]) (JV.int 0))))
            if jfall12 || JR.caseOf jsw12 #[(JV.str "Animation")] then
                jfall12 := true
                return (<- JR.call this "matches_2" #[(<- JR.getField l_anyType "animation"), (JV.int 1)])
            if jfall12 || JR.caseOf jsw12 #[(JV.str "PlatformBehavior::CanJump")] then
                jfall12 := true
                return (<- JR.call (<- JR.getField (<- JR.getInherited this "GDInstruction" "state") "platforms") "canJump_1" #[l_layer])
            if jfall12 || JR.caseOf jsw12 #[(JV.str "PlatformBehavior::IsJumping")] then
                jfall12 := true
                return (<- JR.call (<- JR.getField (<- JR.getInherited this "GDInstruction" "state") "platforms") "jumping_1" #[l_layer])
            if jfall12 || JR.caseOf jsw12 #[(JV.str "Turret::Turret::IsMoving")] then
                jfall12 := true
                return (<- JR.call (<- JR.call (<- JR.getField l_layer "gdObject") "turret_1" #[(<- JR.call this "p_1" #[(JV.int 1)])]) "moving_0" #[])
            if jfall12 || JR.caseOf jsw12 #[(JV.str "PlatformBehavior::IsMoving")] then
                jfall12 := true
                return (<- JR.call (<- JR.getField (<- JR.getInherited this "GDInstruction" "state") "platforms") "moving_1" #[l_layer])
            if jfall12 || JR.caseOf jsw12 #[(JV.str "PlatformBehavior::PlatformerObjectBehavior::IsMovingEvenALittle")] then
                jfall12 := true
                return (<- JR.call (<- JR.getField (<- JR.getInherited this "GDInstruction" "state") "platforms") "movingEvenALittle_1" #[l_layer])
            if jfall12 || JR.caseOf jsw12 #[(JV.str "PlatformBehavior::IsFalling")] then
                jfall12 := true
                return (<- JR.call (<- JR.getField (<- JR.getInherited this "GDInstruction" "state") "platforms") "falling_1" #[l_layer])
            if jfall12 || JR.caseOf jsw12 #[(JV.str "PlatformBehavior::IsOnLadder")] then
                jfall12 := true
                return (<- JR.call (<- JR.getField (<- JR.getInherited this "GDInstruction" "state") "platforms") "onLadder_1" #[l_layer])
            if jfall12 || JR.caseOf jsw12 #[(JV.str "PlatformBehavior::IsOnFloor")] then
                jfall12 := true
                return (<- JR.call (<- JR.getField (<- JR.getInherited this "GDInstruction" "state") "platforms") "grounded_1" #[l_layer])
            if jfall12 || JR.caseOf jsw12 #[(JV.str "PanelSpriteButton::PanelSpriteButton::IsClicked")] then
                jfall12 := true
                pure ()
            if jfall12 || JR.caseOf jsw12 #[(JV.str "ButtonStates::ButtonFSM::IsClicked")] then
                jfall12 := true
                return (<- JR.call (<- JR.getInherited this "GDInstruction" "state") "clicked_1" #[l_layer])
            if jfall12 || JR.caseOf jsw12 #[(JV.str "ObjectTimerPaused")] then
                jfall12 := true
                return (<- JR.call (<- JR.getInherited this "GDInstruction" "state") "objectTimerPaused_2" #[l_layer, (<- JR.call this "s_1" #[(JV.int 1)])])
            if jfall12 || JR.caseOf jsw12 #[(JV.str "ObjectTimer")] then
                jfall12 := true
                return (<- JR.call (<- JR.getInherited this "GDInstruction" "state") "objectTimerReached_3" #[l_layer, (<- JR.call this "s_1" #[(JV.int 1)]), (<- JR.call this "n_1" #[(JV.int 2)])])
            if jfall12 || JR.caseOf jsw12 #[(JV.str "ButtonStates::ButtonFSM::IsHovered")] then
                jfall12 := true
                return (<- JR.call (<- JR.getInherited this "GDInstruction" "state") "hovered_3" #[l_layer, (<- JR.call (<- JR.getInherited this "GDInstruction" "util") "MouseX_0" #[]), (<- JR.call (<- JR.getInherited this "GDInstruction" "util") "MouseY_0" #[])])
            if jfall12 || JR.caseOf jsw12 #[(JV.str "PanelSpriteButton::PanelSpriteButton::IsPressed")] then
                jfall12 := true
                pure ()
            if jfall12 || JR.caseOf jsw12 #[(JV.str "ButtonStates::ButtonFSM::IsPressed")] then
                jfall12 := true
                return (<- JR.call (<- JR.getInherited this "GDInstruction" "state") "pressing_1" #[l_layer])
            if jfall12 || JR.caseOf jsw12 #[(JV.str "FlippableCapability::FlippableBehavior::FlippedX")] then
                jfall12 := true
                return (<- JR.lt (<- JR.getField l_anyType "scaleX") (JV.float 0.0))
            if jfall12 || JR.caseOf jsw12 #[(JV.str "FlippableCapability::FlippableBehavior::FlippedY")] then
                jfall12 := true
                return (<- JR.lt (<- JR.getField l_anyType "scaleY") (JV.float 0.0))
            if jfall12 || JR.caseOf jsw12 #[(JV.str "HasNoForces")] then
                jfall12 := true
                return (<- JR.cand (<- JR.cand (<- JR.eq (<- JR.call (<- JR.getField (<- JR.getInherited this "GDInstruction" "state") "eventForces") "speed_1" #[l_layer]) (JV.double 0.0)) (do pure (<- JR.eq (<- JR.call l_layer "isMovingX_0" #[]) (JV.int 0)))) (do pure (<- JR.eq (<- JR.call l_layer "isMovingY_0" #[]) (JV.int 0))))
            if jfall12 || JR.caseOf jsw12 #[(JV.str "DraggableBehavior::Dragged")] then
                jfall12 := true
                return (<- JR.call (<- JR.getInherited this "GDInstruction" "state") "dragging_2" #[l_layer, (<- JR.call this "p_1" #[(JV.int 1)])])
            if jfall12 || JR.caseOf jsw12 #[(JV.str "CancellableDraggable::CancellableDraggable::DraggingIsCancelled")] then
                jfall12 := true
                return (<- JR.call (<- JR.getInherited this "GDInstruction" "state") "dragCancelled_1" #[l_layer])
            if jfall12 || JR.caseOf jsw12 #[(JV.str "DraggableBehavior::Dropped")] then
                jfall12 := true
                return (<- JR.call (<- JR.getInherited this "GDInstruction" "state") "dropped_1" #[l_layer])
            if jfall12 || JR.caseOf jsw12 #[(JV.str "Physics2::IsStatic")] then
                jfall12 := true
                return (<- JR.call (<- JR.call (<- JR.getInherited this "GDInstruction" "state") "physics_0" #[]) "stationary_1" #[l_layer])
            if jfall12 || JR.caseOf jsw12 #[(JV.str "Physics2::LinearVelocityLength")] then
                jfall12 := true
                return (<- JR.call this "matches_2" #[(<- JR.callStatic "Math" "hypot_2" #[(<- JR.call (<- JR.call (<- JR.getInherited this "GDInstruction" "state") "physics_0" #[]) "velocity_2" #[l_layer, (JV.bool true)]), (<- JR.call (<- JR.call (<- JR.getInherited this "GDInstruction" "state") "physics_0" #[]) "velocity_2" #[l_layer, (JV.bool false)])]), (JV.int 2)])
            if jfall12 || JR.caseOf jsw12 #[(JV.str "Physics2::CollisionStarted")] then
                jfall12 := true
                pure ()
            if jfall12 || JR.caseOf jsw12 #[(JV.str "Physics2::Collision")] then
                jfall12 := true
                l_colliders := (<- JR.new "ArrayList" #[])
                let _ := (<- JR.callInherited this "GDInstruction" "collect_2" #[(<- JR.call this "p_1" #[(JV.int 2)]), l_colliders])
                return (<- JR.call (<- JR.call (<- JR.getInherited this "GDInstruction" "state") "physics_0" #[]) "touching_3" #[l_layer, l_colliders, (<- JR.call (JV.str "Physics2::CollisionStarted") "equals_1" #[(<- JR.getField this "type")])])
            if jfall12 || JR.caseOf jsw12 #[(JV.str "CollisionPoint")] then
                jfall12 := true
                return (<- JR.call (<- JR.getField (<- JR.getInherited this "GDInstruction" "state") "platforms") "contains_3" #[l_layer, (JR.toI (<- JR.callStatic "Math" "round_1" #[(<- JR.add (<- JR.call this "n_1" #[(JV.int 1)]) (<- JR.mul (<- JR.getField this "originX") (<- JR.callStatic "Math" "abs_1" #[(<- JR.getField l_anyType "scaleX")])))])), (JR.toI (<- JR.callStatic "Math" "round_1" #[(<- JR.add (<- JR.call this "n_1" #[(JV.int 2)]) (<- JR.mul (<- JR.getField this "originY") (<- JR.callStatic "Math" "abs_1" #[(<- JR.getField l_anyType "scaleY")])))]))])
            if jfall12 || JR.caseOf jsw12 #[(JV.str "SpineObject::SpineObject::Animation")] then
                jfall12 := true
                return (<- JR.callStatic "GDInstructionOperands" "compare_3" #[(<- JR.getField l_anyType "animationMixingDuration"), (<- JR.call this "p_1" #[(JV.int 1)]), (JR.toF (<- JR.call this "n_1" #[(JV.int 2)]))])
            if jfall12 || JR.caseOf jsw12 #[(JV.str "AnimatableCapability::AnimatableBehavior::Name")] then
                jfall12 := true
                return (<- JR.callStatic "GDInstructionOperands" "compare_3" #[(<- JR.call (<- JR.call l_anyType "getAnimationFromIndex_1" #[(<- JR.getField l_anyType "animation")]) "compareTo_1" #[(<- JR.call this "s_1" #[(JV.int 3)])]), (<- JR.call this "p_1" #[(JV.int 2)]), (JV.int 0)])
            if jfall12 || JR.caseOf jsw12 #[(JV.str "AnimationName")] then
                jfall12 := true
                return (<- JR.call (<- JR.call this "s_1" #[(JV.int 1)]) "equals_1" #[(<- JR.call l_anyType "getAnimationFromIndex_1" #[(<- JR.getField l_anyType "animation")])])
            if jfall12 || JR.caseOf jsw12 #[(JV.str "SourisSurObjet")] then
                jfall12 := true
                pure ()
            if jfall12 || JR.caseOf jsw12 #[(JV.str "IsCursorOnObject")] then
                jfall12 := true
                return (<- JR.call (<- JR.getInherited this "GDInstruction" "state") "hovered_3" #[l_layer, (<- JR.call (<- JR.getInherited this "GDInstruction" "util") "MouseX_0" #[]), (<- JR.call (<- JR.getInherited this "GDInstruction" "util") "MouseY_0" #[])])
            if jfall12 || JR.caseOf jsw12 #[(JV.str "AnimatableCapability::AnimatableBehavior::HasAnimationEnded")] then
                jfall12 := true
                return (<- JR.cor (<- JR.call l_layer "singleFrameEnded_0" #[]) (do pure (<- JR.call l_layer "hasAnimationEnded_0" #[])))
            if jfall12 || JR.caseOf jsw12 #[(JV.str "AnimationEnded")] then
                jfall12 := true
                pure ()
            if jfall12 || JR.caseOf jsw12 #[(JV.str "AnimationEnded2")] then
                jfall12 := true
                return (<- JR.call l_layer "hasAnimationEnded_0" #[])
            if jfall12 || JR.caseOf jsw12 #[(JV.str "AngleOfDisplacement")] then
                jfall12 := true
                pure ()
            if jfall12 || JR.caseOf jsw12 #[(JV.str "IsTotalForceAngleAround")] then
                jfall12 := true
                l_vx := (JR.asD (<- JR.call (<- JR.call (<- JR.call l_layer "getVelocityProperties_0" #[]) "getVelocityXBasicDecimalP_0" #[]) "getUnscaled_0" #[]))
                l_vy := (JR.asD (<- JR.call (<- JR.call (<- JR.call l_layer "getVelocityProperties_0" #[]) "getVelocityYBasicDecimalP_0" #[]) "getUnscaled_0" #[]))
                l_angle := (JR.asD (<- JR.cond (<- JR.gt (<- JR.call (<- JR.getField (<- JR.getInherited this "GDInstruction" "state") "eventForces") "speed_1" #[l_layer]) (JV.double 0.0)) (do pure (<- JR.call (<- JR.getField (<- JR.getInherited this "GDInstruction" "state") "eventForces") "angle_1" #[l_layer])) (do pure (<- JR.callStatic "Math" "toDegrees_1" #[(<- JR.callStatic "Math" "atan2_2" #[l_vy, l_vx])]))))
                if JR.truth (<- JR.call (JV.str "AngleOfDisplacement") "equals_1" #[(<- JR.getField this "type")]) then
                    return (<- JR.lt (<- JR.callStatic "Math" "abs_1" #[(<- JR.sub (<- JR.call this "n_1" #[(JV.int 1)]) ((<- JR.cond (<- JR.lt l_angle (JV.double 0.0)) (do pure (<- JR.add l_angle (JV.double 360.0))) (do pure l_angle))))]) (<- JR.div (<- JR.call this "n_1" #[(JV.int 2)]) (JV.double 2.0)))
                return (<- JR.callStatic "GDInstruction" "around_3" #[l_angle, (<- JR.call this "n_1" #[(JV.int 1)]), (<- JR.call this "n_1" #[(JV.int 2)])])
            if jfall12 || !(JR.caseOf jsw12 #[(JV.str "Tween::Exists"), (JV.str "Tween::HasFinished"), (JV.str "Tween::IsPlaying"), (JV.str "CompareObjectTimer"), (JV.str "AnimatableCapability::AnimatableBehavior::Index"), (JV.str "OpacityCapability::OpacityBehavior::Value"), (JV.str "SpriteMultitouchJoystick::SpriteMultitouchJoystick::IsDirectionPushed4Way"), (JV.str "SpriteMultitouchJoystick::SpriteMultitouchJoystick::IsDirectionPushed8Way"), (JV.str "TopDownMovementBehavior::TopDownMovementBehavior::IsMovementAngleAround"), (JV.str "TopDownMovementBehavior::IsMoving"), (JV.str "Distance"), (JV.str "ZOrder"), (JV.str "Plan"), (JV.str "TileMap::TilemapJsonFile"), (JV.str "TileMap::DisplayMode"), (JV.str "TileMap::LayerIndex"), (JV.str "Sprite"), (JV.str "PathfindingBehavior::PathfindingBehavior::MovementAngleIsAround"), (JV.str "PathfindingBehavior::Speed"), (JV.str "BehaviorActivated"), (JV.str "CharacterMovement::IsMoving"), (JV.str "NavMeshPathfinding::DestinationReached"), (JV.str "NavMeshPathfinding::PathFound"), (JV.str "Physics2::IsSleeping"), (JV.str "Physics2::JointFirstObject"), (JV.str "PathfindingBehavior::PathFound"), (JV.str "ScalableCapability::ScalableBehavior::X"), (JV.str "ScalableCapability::ScalableBehavior::Y"), (JV.str "ResizableCapability::ResizableBehavior::Width"), (JV.str "ResizableCapability::ResizableBehavior::Height"), (JV.str "ScaleWidth"), (JV.str "BBText::IsWrappingWidth"), (JV.str "Video::ToggleRequested"), (JV.str "Video::WasPlaying"), (JV.str "Video::WasPaused"), (JV.str "Video::Play"), (JV.str "Video::Pause"), (JV.str "Video::Mute"), (JV.str "Video::Loop"), (JV.str "Video::Volume"), (JV.str "Video::CurrentTime"), (JV.str "Opacity"), (JV.str "CompareOpacity"), (JV.str "TextObject::Opacity"), (JV.str "PosX"), (JV.str "PosY"), (JV.str "ObjectVariableChildCount"), (JV.str "BooleanObjectVariable"), (JV.str "ObjectVariableAsBoolean"), (JV.str "TextInput::TextInputObject::Focused"), (JV.str "CompareObjectText"), (JV.str "TextInput::TextInputObject::Text"), (JV.str "TextContainerCapability::TextContainerBehavior::Value"), (JV.str "VarObjet"), (JV.str "NumberObjectVariable"), (JV.str "StringObjectVariable"), (JV.str "IsEffectEnabled"), (JV.str "Checkbox::Checkbox::IsChecked"), (JV.str "PanelSpriteSlider::PanelSpriteSlider::IsBeingDragged"), (JV.str "LevelSelector::LevelSelector::IsAnyLevelChosen"), (JV.str "TopDownMovementBehavior::XVelocity"), (JV.str "TopDownMovementBehavior::YVelocity"), (JV.str "Visible"), (JV.str "Invisible"), (JV.str "Arret"), (JV.str "Animation"), (JV.str "PlatformBehavior::CanJump"), (JV.str "PlatformBehavior::IsJumping"), (JV.str "Turret::Turret::IsMoving"), (JV.str "PlatformBehavior::IsMoving"), (JV.str "PlatformBehavior::PlatformerObjectBehavior::IsMovingEvenALittle"), (JV.str "PlatformBehavior::IsFalling"), (JV.str "PlatformBehavior::IsOnLadder"), (JV.str "PlatformBehavior::IsOnFloor"), (JV.str "PanelSpriteButton::PanelSpriteButton::IsClicked"), (JV.str "ButtonStates::ButtonFSM::IsClicked"), (JV.str "ObjectTimerPaused"), (JV.str "ObjectTimer"), (JV.str "ButtonStates::ButtonFSM::IsHovered"), (JV.str "PanelSpriteButton::PanelSpriteButton::IsPressed"), (JV.str "ButtonStates::ButtonFSM::IsPressed"), (JV.str "FlippableCapability::FlippableBehavior::FlippedX"), (JV.str "FlippableCapability::FlippableBehavior::FlippedY"), (JV.str "HasNoForces"), (JV.str "DraggableBehavior::Dragged"), (JV.str "CancellableDraggable::CancellableDraggable::DraggingIsCancelled"), (JV.str "DraggableBehavior::Dropped"), (JV.str "Physics2::IsStatic"), (JV.str "Physics2::LinearVelocityLength"), (JV.str "Physics2::CollisionStarted"), (JV.str "Physics2::Collision"), (JV.str "CollisionPoint"), (JV.str "SpineObject::SpineObject::Animation"), (JV.str "AnimatableCapability::AnimatableBehavior::Name"), (JV.str "AnimationName"), (JV.str "SourisSurObjet"), (JV.str "IsCursorOnObject"), (JV.str "AnimatableCapability::AnimatableBehavior::HasAnimationEnded"), (JV.str "AnimationEnded"), (JV.str "AnimationEnded2"), (JV.str "AngleOfDisplacement"), (JV.str "IsTotalForceAngleAround")]) then
                jfall12 := true
                return (<- JR.call this "matches_2" #[(<- JR.callStatic "GDInstructionOperands" "property_2" #[l_anyType, (<- JR.getField this "type")]), (JV.int 1)])
            break
        pure ()
    pure JV.null


def m_around_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_angle : JV := (JR.asD (JR.arg jargs 0))
    let mut l_target : JV := (JR.asD (JR.arg jargs 1))
    let mut l_tolerance : JV := (JR.asD (JR.arg jargs 2))
    return (<- JR.le (<- JR.callStatic "Math" "abs_1" #[(<- JR.callStatic "Math" "IEEEremainder_2" #[(<- JR.sub l_angle l_target), (JV.int 360)])]) l_tolerance)


def m_centerPosition_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_position : JV := (JR.asI (JR.arg jargs 0))
    let mut l_size : JV := (JR.asI (JR.arg jargs 1))
    let mut l_op : JV := (JR.asI (JR.arg jargs 2))
    let mut l_center : JV := (JR.asD (<- JR.add (JR.toD l_position) (<- JR.mul (JR.toD l_size) (JV.double 0.5))))
    let mut l_value : JV := (JR.asD (<- JR.call this "n_1" #[(<- JR.add l_op (JV.int 1))]))
    let jsw13 : JV := (<- JR.call this "p_1" #[l_op])
    let mut jfall13 := false
    repeat
        if jfall13 || JR.caseOf jsw13 #[(JV.str "+")] then
            jfall13 := true
            return (JR.asI (<- JR.add l_position (JR.toI l_value)))
        if jfall13 || JR.caseOf jsw13 #[(JV.str "-")] then
            jfall13 := true
            return (JR.asI (<- JR.sub l_position (JR.toI l_value)))
        if jfall13 || JR.caseOf jsw13 #[(JV.str "*")] then
            jfall13 := true
            return (JR.asI (JR.toI ((<- JR.sub (<- JR.mul l_center l_value) (<- JR.mul (JR.toD l_size) (JV.double 0.5))))))
        if jfall13 || JR.caseOf jsw13 #[(JV.str "/")] then
            jfall13 := true
            return (JR.asI (<- JR.cond (<- JR.eq l_value (JV.double 0.0)) (do pure l_position) (do pure (JR.toI ((<- JR.sub (<- JR.div l_center l_value) (<- JR.mul (JR.toD l_size) (JV.double 0.5))))))))
        if jfall13 || !(JR.caseOf jsw13 #[(JV.str "+"), (JV.str "-"), (JV.str "*"), (JV.str "/")]) then
            jfall13 := true
            return (JR.asI (JR.toI ((<- JR.sub l_value (<- JR.mul (JR.toD l_size) (JV.double 0.5))))))
        break
    pure JV.null


def m_reflect_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_factory : JV := (JR.arg jargs 0)
    let _ := (<- JR.callInherited this "GDInstruction" "collect_2" #[(<- JR.call this "p_1" #[(JV.int 5)]), (<- JR.getInherited this "GDInstruction" "selection")])
    if JR.truth (<- JR.call (<- JR.getInherited this "GDInstruction" "selection") "isEmpty_0" #[]) then
        return (JV.bool false)
    let mut l_surface : JV := (JR.asI (<- JR.call (<- JR.call (<- JR.getInherited this "GDInstruction" "selection") "get_1" #[(JV.int 0)]) "getYP_0" #[]))
    let _ := (<- JR.callInherited this "GDInstruction" "collect_2" #[(<- JR.call this "p_1" #[(JV.int 2)]), (<- JR.getInherited this "GDInstruction" "selection")])
    if true then
        JR.setInherited this "GDInstruction" "selected" (JV.int 0)
        let mut jfor28 := true
        repeat
            if !jfor28 then
                JR.setInherited this "GDInstruction" "selected" (JR.inc (<- JR.getInherited this "GDInstruction" "selected"))
                pure ()
            jfor28 := false
            if !(JR.truth (<- JR.lt (<- JR.getInherited this "GDInstruction" "selected") (<- JR.call (<- JR.getInherited this "GDInstruction" "selection") "size_0" #[]))) then break
            let mut l_source : JV := (<- JR.call (<- JR.getInherited this "GDInstruction" "selection") "get_1" #[(<- JR.getInherited this "GDInstruction" "selected")])
            if JR.truth (<- JR.call l_source "isDestroyed_0" #[]) then
                continue
            if JR.truth (JR.not (<- JR.call (<- JR.getField (<- JR.getInherited this "GDInstruction" "state") "reflections") "containsKey_1" #[l_source])) then
                let _ := (<- JR.call (<- JR.getField (<- JR.getInherited this "GDInstruction" "state") "reflections") "put_2" #[l_source, (<- JR.new "HashMap" #[])])
                pure ()
            let mut l_copies : JV := (<- JR.call (<- JR.getField (<- JR.getInherited this "GDInstruction" "state") "reflections") "get_1" #[l_source])
            let mut l_target : JV := (<- JR.call this "p_1" #[(JV.int 1)])
            let mut l_x : JV := (JR.asI (<- JR.call l_source "getXP_0" #[]))
            let mut l_y : JV := (JR.asI (<- JR.add (<- JR.sub (<- JR.sub (<- JR.mul (JV.int 2) l_surface) (<- JR.call l_source "getYP_0" #[])) (<- JR.getField (<- JR.getField l_source "gdObject") "height")) (JR.toI (<- JR.call this "n_1" #[(JV.int 3)]))))
            if JR.truth (<- JR.cor (JR.not (<- JR.call l_copies "containsKey_1" #[l_target])) (do pure (<- JR.call (<- JR.call l_copies "get_1" #[l_target]) "isDestroyed_0" #[]))) then
                let _ := (<- JR.call l_copies "put_2" #[l_target, (<- JR.call l_factory "create_4" #[(<- JR.getInherited this "GDInstruction" "state"), l_x, l_y, (<- JR.call this "s_1" #[(JV.int 7)])])])
                pure ()
            let mut l_mirror : JV := (<- JR.call l_copies "get_1" #[l_target])
            if JR.truth (<- JR.cor (<- JR.call (JV.str "yes") "equals_1" #[(<- JR.call this "p_1" #[(JV.int 8)])]) (do pure (<- JR.call (JV.str "true") "equals_1" #[(<- JR.call this "p_1" #[(JV.int 8)])]))) then
                let _ := (<- JR.call l_mirror "setDestroyed_1" #[(JV.bool true)])
                let _ := (<- JR.call l_copies "remove_1" #[l_target])
                continue
            let _ := (<- JR.call l_mirror "setVisible_1" #[(<- JR.cand (<- JR.call l_source "isVisible_0" #[]) (do pure (<- JR.ge l_y (<- JR.add (<- JR.call l_source "getYP_0" #[]) (<- JR.call this "n_1" #[(JV.int 9)])))))])
            let _ := (<- JR.call l_mirror "reflect_4" #[l_source, l_x, l_y, (JR.toI (<- JR.call this "n_1" #[(JV.int 4)]))])
            pure ()
        pure ()
    return (JV.bool true)


def m_bounce_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_layer : JV := (JR.arg jargs 0)
    let mut l_obstacles : JV := (<- JR.new "ArrayList" #[])
    let _ := (<- JR.callInherited this "GDInstruction" "collect_2" #[(<- JR.call this "p_1" #[(JV.int 2)]), l_obstacles])
    for jeach91 in (<- JR.elements l_obstacles) do
        let mut l_obstacle : JV := jeach91
        if JR.truth (<- JR.cor (<- JR.eq l_obstacle l_layer) (do pure (<- JR.call l_obstacle "isDestroyed_0" #[]))) then
            continue
        if JR.truth (<- JR.ne (<- JR.getField l_obstacle "field") (<- JR.getStatic "GDMarchingField" "EMPTY")) then
            let mut l_shift : JV := (<- JR.newArray "D" 1 #[(JV.int 2)])
            if JR.truth (JR.not (<- JR.callStatic "GDInstruction" "fieldContact_3" #[(<- JR.getField l_obstacle "field"), l_layer, l_shift])) then
                continue
            let mut l_horizontal : JV := (<- JR.ne (<- JR.aget l_shift (JV.int 0)) (JV.double 0.0))
            let mut l_sign : JV := (JR.asI (<- JR.cond (<- JR.lt ((<- JR.cond l_horizontal (do pure (<- JR.aget l_shift (JV.int 0))) (do pure (<- JR.aget l_shift (JV.int 1))))) (JV.double 0.0)) (do pure (JV.int (-1))) (do pure (JV.int 1))))
            if JR.truth l_horizontal then
                let mut l_value : JV := (JR.asJ (<- JR.call (<- JR.call (<- JR.call l_layer "getVelocityProperties_0" #[]) "getVelocityXBasicDecimalP_0" #[]) "getUnscaled_0" #[]))
                let _ := (<- JR.call (<- JR.call (<- JR.call l_layer "getVelocityProperties_0" #[]) "getVelocityXBasicDecimalP_0" #[]) "setint_1" #[(<- JR.mul l_sign (JR.toI (<- JR.callStatic "Math" "abs_1" #[l_value])))])
                pure ()
            else
                let mut l_value : JV := (JR.asJ (<- JR.call (<- JR.call (<- JR.call l_layer "getVelocityProperties_0" #[]) "getVelocityYBasicDecimalP_0" #[]) "getUnscaled_0" #[]))
                let _ := (<- JR.call (<- JR.call (<- JR.call l_layer "getVelocityProperties_0" #[]) "getVelocityYBasicDecimalP_0" #[]) "setint_1" #[(<- JR.mul l_sign (JR.toI (<- JR.callStatic "Math" "abs_1" #[l_value])))])
                pure ()
            let _ := (<- JR.call (<- JR.getField (<- JR.getInherited this "GDInstruction" "state") "eventForces") "reflect_3" #[l_layer, l_horizontal, l_sign])
            let _ := (<- JR.call l_layer "setPosition_3" #[(<- JR.add (<- JR.call l_layer "getXP_0" #[]) (JR.toI (<- JR.aget l_shift (JV.int 0)))), (<- JR.add (<- JR.call l_layer "getYP_0" #[]) (JR.toI (<- JR.aget l_shift (JV.int 1)))), (<- JR.call l_layer "getZP_0" #[])])
            JR.setField (<- JR.getField l_layer "gdObject") "forceAngle" (JR.asI (<- JR.call l_layer "linearVelocityAngle_0" #[]))
            let _ := (<- JR.call l_layer "updateGDObject_1" #[(JV.int 0)])
            break
        if JR.truth (<- JR.cand (<- JR.cand (<- JR.cand (<- JR.getField (<- JR.getField l_obstacle "gdObject") "orbitSurface") (do pure (<- JR.eq (JR.toI (<- JR.call (<- JR.getField l_layer "gdObject") "Angle_0" #[])) (JV.int 0)))) (do pure (<- JR.gt (<- JR.call (<- JR.getField (<- JR.getInherited this "GDInstruction" "state") "eventForces") "speed_1" #[l_layer]) (JV.double 0.0)))) (do pure (<- JR.call (<- JR.getField this "type") "equals_1" #[(JV.str "Bounce::Bounce::BounceOff")]))) then
            let mut l_contact : JV := (<- JR.newArray "D" 1 #[(JV.int 3)])
            if JR.truth (JR.not (<- JR.callStatic "GDInstruction" "orbitContact_3" #[(<- JR.getField l_obstacle "gdObject"), (<- JR.getField l_layer "gdObject"), l_contact])) then
                continue
            let _ := (<- JR.call (<- JR.getField (<- JR.getInherited this "GDInstruction" "state") "eventForces") "reflectNormal_3" #[l_layer, (<- JR.aget l_contact (JV.int 0)), (<- JR.aget l_contact (JV.int 1))])
            let _ := (<- JR.call l_layer "setPosition_3" #[(<- JR.add (<- JR.call l_layer "getXP_0" #[]) (JR.toI (<- JR.callStatic "Math" "round_1" #[(<- JR.mul (<- JR.aget l_contact (JV.int 0)) (<- JR.aget l_contact (JV.int 2)))]))), (<- JR.add (<- JR.call l_layer "getYP_0" #[]) (JR.toI (<- JR.callStatic "Math" "round_1" #[(<- JR.mul (<- JR.aget l_contact (JV.int 1)) (<- JR.aget l_contact (JV.int 2)))]))), (<- JR.call l_layer "getZP_0" #[])])
            let _ := (<- JR.call l_layer "updateGDObject_1" #[(JV.int 0)])
            break
        let mut l_dx : JV := (JR.asI (<- JR.sub (<- JR.callStatic "Math" "min_2" #[(<- JR.call l_layer "getX2_0" #[]), (<- JR.call l_obstacle "getX2_0" #[])]) (<- JR.callStatic "Math" "max_2" #[(<- JR.call l_layer "getXP_0" #[]), (<- JR.call l_obstacle "getXP_0" #[])])))
        let mut l_dy : JV := (JR.asI (<- JR.sub (<- JR.callStatic "Math" "min_2" #[(<- JR.call l_layer "getY2_0" #[]), (<- JR.call l_obstacle "getY2_0" #[])]) (<- JR.callStatic "Math" "max_2" #[(<- JR.call l_layer "getYP_0" #[]), (<- JR.call l_obstacle "getYP_0" #[])])))
        if JR.truth (<- JR.cor (<- JR.lt l_dx (JV.int 0)) (do pure (<- JR.lt l_dy (JV.int 0)))) then
            continue
        let mut l_horizontal : JV := (<- JR.cor (<- JR.call (<- JR.getField this "type") "endsWith_1" #[(JV.str "Horizontally")]) (do pure ((<- JR.cand (JR.not (<- JR.call (<- JR.getField this "type") "endsWith_1" #[(JV.str "Vertically")])) (do pure (<- JR.lt l_dx l_dy))))))
        let mut l_x : JV := (JR.asI (<- JR.call l_layer "getXP_0" #[]))
        let mut l_y : JV := (JR.asI (<- JR.call l_layer "getYP_0" #[]))
        if JR.truth l_horizontal then
            let mut l_sign : JV := (JR.asI (<- JR.cond (<- JR.lt (<- JR.add l_x (<- JR.call l_layer "getX2_0" #[])) (<- JR.add (<- JR.call l_obstacle "getXP_0" #[]) (<- JR.call l_obstacle "getX2_0" #[]))) (do pure (JV.int (-1))) (do pure (JV.int 1))))
            let mut l_value : JV := (JR.asJ (<- JR.call (<- JR.call (<- JR.call l_layer "getVelocityProperties_0" #[]) "getVelocityXBasicDecimalP_0" #[]) "getUnscaled_0" #[]))
            let _ := (<- JR.call (<- JR.call (<- JR.call l_layer "getVelocityProperties_0" #[]) "getVelocityXBasicDecimalP_0" #[]) "setint_1" #[(<- JR.mul l_sign (JR.toI (<- JR.callStatic "Math" "abs_1" #[l_value])))])
            let _ := (<- JR.call (<- JR.getField (<- JR.getInherited this "GDInstruction" "state") "eventForces") "reflect_3" #[l_layer, (JV.bool true), l_sign])
            let _ := (<- JR.call l_layer "setPosition_3" #[(<- JR.add l_x (<- JR.mul l_sign ((<- JR.add l_dx (JV.int 1))))), l_y, (<- JR.call l_layer "getZP_0" #[])])
            pure ()
        else
            let mut l_sign : JV := (JR.asI (<- JR.cond (<- JR.lt (<- JR.add l_y (<- JR.call l_layer "getY2_0" #[])) (<- JR.add (<- JR.call l_obstacle "getYP_0" #[]) (<- JR.call l_obstacle "getY2_0" #[]))) (do pure (JV.int (-1))) (do pure (JV.int 1))))
            let mut l_value : JV := (JR.asJ (<- JR.call (<- JR.call (<- JR.call l_layer "getVelocityProperties_0" #[]) "getVelocityYBasicDecimalP_0" #[]) "getUnscaled_0" #[]))
            let _ := (<- JR.call (<- JR.call (<- JR.call l_layer "getVelocityProperties_0" #[]) "getVelocityYBasicDecimalP_0" #[]) "setint_1" #[(<- JR.mul l_sign (JR.toI (<- JR.callStatic "Math" "abs_1" #[l_value])))])
            let _ := (<- JR.call (<- JR.getField (<- JR.getInherited this "GDInstruction" "state") "eventForces") "reflect_3" #[l_layer, (JV.bool false), l_sign])
            let _ := (<- JR.call l_layer "setPosition_3" #[l_x, (<- JR.add l_y (<- JR.mul l_sign ((<- JR.add l_dy (JV.int 1))))), (<- JR.call l_layer "getZP_0" #[])])
            pure ()
        JR.setField (<- JR.getField l_layer "gdObject") "forceAngle" (JR.asI (<- JR.call l_layer "linearVelocityAngle_0" #[]))
        let _ := (<- JR.call l_layer "updateGDObject_1" #[(JV.int 0)])
        break
    pure JV.null


def m_speedValue_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_current : JV := (JR.asD (JR.arg jargs 0))
    let mut l_operator : JV := (JR.asI (JR.arg jargs 1))
    let mut l_operand : JV := (JR.asD (<- JR.call this "n_1" #[(<- JR.add l_operator (JV.int 1))]))
    let jsw14 : JV := (<- JR.call this "p_1" #[l_operator])
    let mut jfall14 := false
    repeat
        if jfall14 || JR.caseOf jsw14 #[(JV.str "+")] then
            jfall14 := true
            return (JR.asD (<- JR.add l_current l_operand))
        if jfall14 || JR.caseOf jsw14 #[(JV.str "-")] then
            jfall14 := true
            return (JR.asD (<- JR.sub l_current l_operand))
        if jfall14 || JR.caseOf jsw14 #[(JV.str "*")] then
            jfall14 := true
            return (JR.asD (<- JR.mul l_current l_operand))
        if jfall14 || JR.caseOf jsw14 #[(JV.str "/")] then
            jfall14 := true
            return (JR.asD (<- JR.cond (<- JR.eq l_operand (JV.double 0.0)) (do pure l_current) (do pure (<- JR.div l_current l_operand))))
        if jfall14 || !(JR.caseOf jsw14 #[(JV.str "+"), (JV.str "-"), (JV.str "*"), (JV.str "/")]) then
            jfall14 := true
            return (JR.asD l_operand)
        break
    pure JV.null


def m_spawn_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_index : JV := (JR.asI (JR.arg jargs 0))
    let mut l_picked : JV := (JR.arg jargs 1)
    let mut l_target : JV := (JR.arg jargs 2)
    JR.aset (<- JR.getField this "spawnTarget") (JV.int 0) l_target
    return (<- JR.call this "execute_2" #[l_index, l_picked])


def m_moveStackRange_5 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_destination : JV := (JR.arg jargs 0)
    let mut l_height : JV := (JR.asI (JR.arg jargs 1))
    let mut l_source : JV := (JR.arg jargs 2)
    let mut l_lower : JV := (JR.asI (JR.arg jargs 3))
    let mut l_upper : JV := (JR.asI (JR.arg jargs 4))
    let mut l_first : JV := (JR.asI (<- JR.callStatic "Math" "max_2" #[(JV.int 0), l_lower]))
    let mut l_last : JV := (JR.asI (<- JR.callStatic "Math" "min_2" #[l_upper, (<- JR.sub (<- JR.call l_source "size_0" #[]) (JV.int 1))]))
    if JR.truth (<- JR.gt l_first l_last) then
        return JV.null
    let mut l_position : JV := (JR.asI (<- JR.cond (<- JR.lt l_height (JV.int 0)) (do pure (<- JR.callStatic "Math" "max_2" #[(JV.int 0), (<- JR.add (<- JR.call l_destination "size_0" #[]) l_height)])) (do pure (<- JR.callStatic "Math" "min_2" #[l_height, (<- JR.call l_destination "size_0" #[])]))))
    let mut l_moved : JV := (<- JR.new "ArrayList" #[(<- JR.call l_source "subList_2" #[l_first, (<- JR.add l_last (JV.int 1))])])
    let _ := (<- JR.call (<- JR.call l_source "subList_2" #[l_first, (<- JR.add l_last (JV.int 1))]) "clear_0" #[])
    let _ := (<- JR.call l_destination "addAll_2" #[(<- JR.callStatic "Math" "min_2" #[l_position, (<- JR.call l_destination "size_0" #[])]), l_moved])
    pure JV.null


def m_change_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_layer : JV := (JR.arg jargs 0)
    if JR.truth (<- JR.cand (<- JR.ne (<- JR.getField l_layer "strokeSurface") (<- JR.getStatic "GDStrokeSurface" "EMPTY")) (do pure (<- JR.call (<- JR.getField this "type") "startsWith_1" #[(JV.str "PrimitiveDrawing::")]))) then
        let mut l_surface : JV := (<- JR.getField l_layer "strokeSurface")
        if true then
            let jsw15 : JV := (<- JR.getField this "type")
            let mut jfall15 := false
            let mut l_centerX : JV := JV.null
            let mut l_centerY : JV := JV.null
            repeat
                if jfall15 || JR.caseOf jsw15 #[(JV.str "PrimitiveDrawing::Drawer::ClearShapes")] then
                    jfall15 := true
                    let _ := (<- JR.call l_surface "clear_0" #[])
                    return JV.null
                if jfall15 || JR.caseOf jsw15 #[(JV.str "PrimitiveDrawing::OutlineColor")] then
                    jfall15 := true
                    pure ()
                if jfall15 || JR.caseOf jsw15 #[(JV.str "PrimitiveDrawing::FillColor")] then
                    jfall15 := true
                    let _ := (<- JR.call l_surface "setColor_1" #[(<- JR.callStatic "GDRichText" "rgb_1" #[(<- JR.call this "s_1" #[(JV.int 1)])])])
                    return JV.null
                if jfall15 || JR.caseOf jsw15 #[(JV.str "PrimitiveDrawing::LineV2")] then
                    jfall15 := true
                    if true then
                        let mut l_x : JV := (JR.asD (<- JR.call this "n_1" #[(JV.int 3)]))
                        let mut l_y : JV := (JR.asD (<- JR.call this "n_1" #[(JV.int 4)]))
                        let mut l_start : JV := (<- JR.cand (<- JR.eq (<- JR.call l_surface "width_0" #[]) (JV.int 0)) (do pure (<- JR.gt (<- JR.call (<- JR.getInherited this "GDInstruction" "state") "pressNumber_0" #[]) (JV.long 0))))
                        let mut l_priorX : JV := (JR.asD (<- JR.cond l_start (do pure l_x) (do pure (<- JR.call this "n_1" #[(JV.int 1)]))))
                        let mut l_priorY : JV := (JR.asD (<- JR.cond l_start (do pure l_y) (do pure (<- JR.call this "n_1" #[(JV.int 2)]))))
                        let _ := (<- JR.call l_surface "stroke_5" #[(<- JR.sub l_priorX (<- JR.call l_layer "getXP_0" #[])), (<- JR.sub l_priorY (<- JR.call l_layer "getYP_0" #[])), (<- JR.sub l_x (<- JR.call l_layer "getXP_0" #[])), (<- JR.sub l_y (<- JR.call l_layer "getYP_0" #[])), (<- JR.call this "n_1" #[(JV.int 5)])])
                        return JV.null
                    pure ()
                if jfall15 || JR.caseOf jsw15 #[(JV.str "PrimitiveDrawing::Circle")] then
                    jfall15 := true
                    l_centerX := (JR.asD (<- JR.sub (<- JR.call this "n_1" #[(JV.int 1)]) (<- JR.call l_layer "getXP_0" #[])))
                    l_centerY := (JR.asD (<- JR.sub (<- JR.call this "n_1" #[(JV.int 2)]) (<- JR.call l_layer "getYP_0" #[])))
                    let _ := (<- JR.call l_surface "stroke_5" #[l_centerX, l_centerY, l_centerX, l_centerY, (<- JR.mul (JV.double 2.0) (<- JR.call this "n_1" #[(JV.int 3)]))])
                    return JV.null
                if jfall15 || !(JR.caseOf jsw15 #[(JV.str "PrimitiveDrawing::Drawer::ClearShapes"), (JV.str "PrimitiveDrawing::OutlineColor"), (JV.str "PrimitiveDrawing::FillColor"), (JV.str "PrimitiveDrawing::LineV2"), (JV.str "PrimitiveDrawing::Circle")]) then
                    jfall15 := true
                    break
                break
            pure ()
        pure ()
    if JR.truth (<- JR.cand (<- JR.gt (<- JR.getField this "fieldCellWidth") (JV.int 0)) (do pure (<- JR.eq (<- JR.getField l_layer "field") (<- JR.getStatic "GDMarchingField" "EMPTY")))) then
        let _ := (<- JR.call l_layer "initField_4" #[(<- JR.call (<- JR.getInherited this "GDInstruction" "util") "SceneWindowWidth_0" #[]), (<- JR.call (<- JR.getInherited this "GDInstruction" "util") "SceneWindowHeight_0" #[]), (<- JR.getField this "fieldCellWidth"), (<- JR.getField this "fieldCellHeight")])
        let _ := (<- JR.call (<- JR.getField l_layer "field") "setInterpolated_1" #[(JV.bool true)])
        let _ := (<- JR.call (<- JR.getField l_layer "field") "setFill_4" #[(JV.int 255), (JV.int 255), (JV.int 255), (JV.int 255)])
        pure ()
    if JR.truth (<- JR.call (<- JR.getField this "type") "startsWith_1" #[(JV.str "Flash::Flash")]) then
        let mut l_kind : JV := (<- JR.call (<- JR.getField this "type") "substring_2" #[(JV.int 7), (<- JR.call (<- JR.getField this "type") "lastIndexOf_1" #[(JV.str "::")])])
        let mut l_flash : JV := (<- JR.call (<- JR.getInherited this "GDInstruction" "state") "flash_4" #[l_layer, (<- JR.call this "p_1" #[(JV.int 1)]), l_kind, (JV.double 0.1)])
        if JR.truth (<- JR.call (<- JR.getField this "type") "endsWith_1" #[(JV.str "::Stop")]) then
            let _ := (<- JR.call l_flash "stop_2" #[l_layer, (<- JR.getInherited this "GDInstruction" "state")])
            pure ()
        else
            if JR.truth (<- JR.call (<- JR.getField this "type") "endsWith_1" #[(JV.str "::SetHalfPeriodTime")]) then
                let _ := (<- JR.call l_flash "period_1" #[(<- JR.call this "adjusted_2" #[(<- JR.call l_flash "period_0" #[]), (JV.int 2)])])
                pure ()
            else
                if JR.truth (<- JR.call (<- JR.getField this "type") "endsWith_1" #[(JV.str "::Flash")]) then
                    let mut l_opacity : JV := (<- JR.call l_kind "equals_1" #[(JV.str "FlashOpacity")])
                    let _ := (<- JR.call l_flash "start_6" #[l_layer, (<- JR.getInherited this "GDInstruction" "state"), (<- JR.call this "n_1" #[(<- JR.cond l_opacity (do pure (JV.int 3)) (do pure (JV.int 2)))]), (<- JR.cond (<- JR.call l_kind "equals_1" #[(JV.str "FlashColor")]) (do pure (<- JR.call (<- JR.getInherited this "GDInstruction" "util") "createTint_1" #[(<- JR.callStatic "GDInstruction" "tintColor_1" #[(<- JR.call this "s_1" #[(JV.int 3)])])])) (do pure (<- JR.getField (<- JR.getField l_layer "gdObject") "basicColor"))), (<- JR.cond l_opacity (do pure (<- JR.call this "n_1" #[(JV.int 4)])) (do pure (JV.int 0))), (<- JR.cond (<- JR.call l_kind "equals_1" #[(JV.str "FlashEffect")]) (do pure (<- JR.call this "s_1" #[(JV.int 3)])) (do pure (JV.str "")))])
                    pure ()
        return JV.null
    if true then
        let jsw16 : JV := (<- JR.getField this "type")
        let mut jfall16 := false
        let mut l_priorId : JV := JV.null
        let mut l_playerId : JV := JV.null
        let mut l_additions : JV := JV.null
        let mut l_stack : JV := JV.null
        let mut l_removals : JV := JV.null
        let mut l_owner : JV := JV.null
        let mut l_legacyFlip : JV := JV.null
        let mut l_flip : JV := JV.null
        let mut l_diskX : JV := JV.null
        let mut l_diskY : JV := JV.null
        let mut l_absolute : JV := JV.null
        let mut l_shiftX : JV := JV.null
        let mut l_shiftY : JV := JV.null
        let mut l_jointId : JV := JV.null
        let mut l_output : JV := JV.null
        let mut l_handle : JV := JV.null
        let mut l_joint : JV := JV.null
        let mut l_physics : JV := JV.null
        let mut l_velocityX : JV := JV.null
        let mut l_v : JV := JV.null
        let mut l_radians : JV := JV.null
        let mut l_velocity : JV := JV.null
        let mut l_forceAngleRadians : JV := JV.null
        let mut l_magnitude : JV := JV.null
        let mut l_enabled : JV := JV.null
        let mut l_speedSetting : JV := JV.null
        let mut l_motionSetting : JV := JV.null
        let mut l_x : JV := JV.null
        let mut l_y : JV := JV.null
        let mut l_duration : JV := JV.null
        let mut l_animationOperand : JV := JV.null
        let mut l_oldAnimation : JV := JV.null
        let mut l_change : JV := JV.null
        let mut l_nextAnimation : JV := JV.null
        let mut l_nameIndex : JV := JV.null
        let mut l_nextX : JV := JV.null
        let mut l_nextY : JV := JV.null
        let mut l_horizontal : JV := JV.null
        let mut l_current : JV := JV.null
        let mut l_operand : JV := JV.null
        let mut l_result : JV := JV.null
        let mut l_field : JV := JV.null
        let mut l_number : JV := JV.null
        let mut l_priorNumber : JV := JV.null
        let mut l_updated : JV := JV.null
        let mut l_scaleValue : JV := JV.null
        let mut l_starPath : JV := JV.null
        let mut l_stars : JV := JV.null
        let mut l_operandZ : JV := JV.null
        let mut l_hitArgs : JV := JV.null
        let mut l_healthArgs : JV := JV.null
        let mut l_magnets : JV := JV.null
        let mut l_magnet : JV := JV.null
        let mut l_magneticX : JV := JV.null
        let mut l_magneticY : JV := JV.null
        let mut l_separation : JV := JV.null
        let mut l_destinations : JV := JV.null
        let mut l_target : JV := JV.null
        let mut l_heading : JV := JV.null
        let mut l_forceX : JV := JV.null
        let mut l_forceY : JV := JV.null
        let mut l_walking : JV := JV.null
        let mut l_navigating : JV := JV.null
        let mut l_fromAngle : JV := JV.null
        let mut l_angleDistance : JV := JV.null
        let mut l_turnLimit : JV := JV.null
        let mut l_barriers : JV := JV.null
        let mut l_aimX : JV := JV.null
        let mut l_aimY : JV := JV.null
        let mut l_dx : JV := JV.null
        let mut l_dy : JV := JV.null
        let mut l_setting : JV := JV.null
        let mut l_inputValue : JV := JV.null
        let mut l_tint : JV := JV.null
        let mut l_changeWidth : JV := JV.null
        let mut l_dimension : JV := JV.null
        let mut l_operatorIndex : JV := JV.null
        let mut l_value : JV := JV.null
        let mut l_opacity : JV := JV.null
        let mut l_scale : JV := JV.null
        let mut l_delta : JV := JV.null
        let mut l_previous : JV := JV.null
        let mut l_prefix : JV := JV.null
        let mut l_bases : JV := JV.null
        let mut l_effect : JV := JV.null
        let mut l_effects : JV := JV.null
        repeat
            if jfall16 || JR.caseOf jsw16 #[(JV.str "PlayingCard::PlayingCard::SetCardId")] then
                jfall16 := true
                let _ := (<- JR.callInherited this "GDInstruction" "setCardId_3" #[l_layer, (<- JR.call this "p_1" #[(JV.int 1)]), (<- JR.call this "n_1" #[(JV.int 2)])])
                break
            if jfall16 || JR.caseOf jsw16 #[(JV.str "GamepadTester::GamepadTester::SetPlayerId")] then
                jfall16 := true
                l_priorId := (JR.asI (<- JR.cond (<- JR.eq (<- JR.alen (<- JR.getField l_layer "gamepadTester")) (JV.int 0)) (do pure (JV.int 1)) (do pure (<- JR.getField (<- JR.aget (<- JR.getField l_layer "gamepadTester") (JV.int 0)) "player"))))
                l_playerId := (JR.asI (JR.toI (<- JR.call this "adjusted_2" #[l_priorId, (JV.int 1)])))
                JR.setField l_layer "gamepadTester" (<- JR.arrayOf "L" #[(<- JR.new "GDGamepadTester" #[(<- JR.getInherited this "GDInstruction" "state"), l_playerId, (<- JR.getField this "testerControls"), (<- JR.getField this "testerWidth"), (<- JR.getField this "testerHeight"), (<- JR.getField this "testerSceneWidth"), (<- JR.getField this "testerSceneHeight")])])
                let _ := (<- JR.call l_layer "setTextGeometry_2" #[(<- JR.getField this "testerWidth"), (<- JR.getField this "testerHeight")])
                break
            if jfall16 || JR.caseOf jsw16 #[(JV.str "Player::PlayerBehavior::PutBomb")] then
                jfall16 := true
                let _ := (<- JR.call this "putBomb_1" #[l_layer])
                break
            if jfall16 || JR.caseOf jsw16 #[(JV.str "Player::PlayerBehavior::AllowToWalkOnBomb")] then
                jfall16 := true
                let _ := (<- JR.call this "bombContact_2" #[l_layer, (JV.bool true)])
                break
            if jfall16 || JR.caseOf jsw16 #[(JV.str "Player::PlayerBehavior::SeparateFromBomb")] then
                jfall16 := true
                let _ := (<- JR.call this "bombContact_2" #[l_layer, (JV.bool false)])
                break
            if jfall16 || JR.caseOf jsw16 #[(JV.str "ObjectStack::ObjectStack::MoveInto")] then
                jfall16 := true
                if true then
                    let mut l_sources : JV := (<- JR.new "ArrayList" #[])
                    let _ := (<- JR.callInherited this "GDInstruction" "collect_2" #[(<- JR.call this "p_1" #[(JV.int 3)]), l_sources])
                    let mut l_height : JV := (JR.asI (JR.toI (<- JR.call this "n_1" #[(JV.int 2)])))
                    let mut l_lower : JV := (JR.asI (JR.toI (<- JR.call this "n_1" #[(JV.int 5)])))
                    let mut l_upper : JV := (JR.asI (JR.toI (<- JR.call this "n_1" #[(JV.int 6)])))
                    for jeach92 in (<- JR.elements l_sources) do
                        let mut l_source : JV := jeach92
                        let _ := (<- JR.callStatic "GDInstruction" "moveStackRange_5" #[(<- JR.call (<- JR.getInherited this "GDInstruction" "state") "stack_1" #[l_layer]), l_height, (<- JR.call (<- JR.getInherited this "GDInstruction" "state") "stack_1" #[l_source]), l_lower, l_upper])
                        pure ()
                    break
                pure ()
            if jfall16 || JR.caseOf jsw16 #[(JV.str "ObjectStack::ObjectStack::AddOnTop")] then
                jfall16 := true
                l_additions := (<- JR.new "ArrayList" #[])
                let _ := (<- JR.callInherited this "GDInstruction" "collect_2" #[(<- JR.call this "p_1" #[(JV.int 2)]), l_additions])
                if JR.truth (<- JR.cand (<- JR.getField this "newestStackMember") (do pure (<- JR.gt (<- JR.call l_additions "size_0" #[]) (JV.int 1)))) then
                    let _ := (<- JR.call (<- JR.call l_additions "subList_2" #[(JV.int 0), (<- JR.sub (<- JR.call l_additions "size_0" #[]) (JV.int 1))]) "clear_0" #[])
                    pure ()
                l_stack := (<- JR.call (<- JR.getInherited this "GDInstruction" "state") "stack_1" #[l_layer])
                for jeach93 in (<- JR.elements l_additions) do
                    let mut l_addition : JV := jeach93
                    if JR.truth (JR.not (<- JR.call l_stack "contains_1" #[l_addition])) then
                        let _ := (<- JR.call l_stack "add_1" #[l_addition])
                        pure ()
                    pure ()
                break
            if jfall16 || JR.caseOf jsw16 #[(JV.str "ObjectStack::ObjectStack::Remove")] then
                jfall16 := true
                l_removals := (<- JR.new "ArrayList" #[])
                let _ := (<- JR.callInherited this "GDInstruction" "collect_2" #[(<- JR.call this "p_1" #[(JV.int 2)]), l_removals])
                let _ := (<- JR.call (<- JR.call (<- JR.getInherited this "GDInstruction" "state") "stack_1" #[l_layer]) "removeAll_1" #[l_removals])
                break
            if jfall16 || JR.caseOf jsw16 #[(JV.str "ObjectStack::ObjectStack::Clear")] then
                jfall16 := true
                let _ := (<- JR.call (<- JR.call (<- JR.getInherited this "GDInstruction" "state") "stack_1" #[l_layer]) "clear_0" #[])
                break
            if jfall16 || JR.caseOf jsw16 #[(JV.str "ObjectStack::ObjectStack::Shuffle")] then
                jfall16 := true
                if true then
                    let mut l_cards : JV := (<- JR.call (<- JR.getInherited this "GDInstruction" "state") "stack_1" #[l_layer])
                    if true then
                        let mut l_i : JV := (JR.asI (<- JR.sub (<- JR.call l_cards "size_0" #[]) (JV.int 1)))
                        repeat
                            if !(JR.truth (<- JR.gt l_i (JV.int 0))) then break
                            let mut l_otherIndex : JV := (JR.asI (JR.toI ((<- JR.mul (<- JR.callStatic "Math" "random_0" #[]) (JR.toD ((<- JR.add l_i (JV.int 1))))))))
                            let mut l_card : JV := (<- JR.call l_cards "get_1" #[l_i])
                            let _ := (<- JR.call l_cards "set_2" #[l_i, (<- JR.call l_cards "get_1" #[l_otherIndex])])
                            let _ := (<- JR.call l_cards "set_2" #[l_otherIndex, l_card])
                            l_i := (JR.dec l_i)
                            pure ()
                        pure ()
                    break
                pure ()
            if jfall16 || JR.caseOf jsw16 #[(JV.str "ThreeDFlip::ThreeDFlip::Flip")] then
                jfall16 := true
                JR.setField (<- JR.getField l_layer "gdObject") "scaleX" (JR.neg (<- JR.getField (<- JR.getField l_layer "gdObject") "scaleX"))
                break
            if jfall16 || JR.caseOf jsw16 #[(JV.str "ThreeDFlip::ThreeDFlip::FlipToSecond")] then
                jfall16 := true
                let _ := (<- JR.call (<- JR.getInherited this "GDInstruction" "state") "flip_2" #[l_layer, (<- JR.cor (<- JR.call (JV.str "yes") "equals_1" #[(<- JR.call this "p_1" #[(JV.int 2)])]) (do pure (<- JR.call (JV.str "true") "equals_1" #[(<- JR.call this "p_1" #[(JV.int 2)])])))])
                break
            if jfall16 || JR.caseOf jsw16 #[(JV.str "ObjectSpawner::ObjectSpawner::SetSpawnerCapacity")] then
                jfall16 := true
                l_owner := (<- JR.call (<- JR.getInherited this "GDInstruction" "state") "spawner_1" #[l_layer])
                JR.setField l_owner "capacity" (JR.asI (JR.toI (<- JR.call this "adjusted_2" #[(<- JR.getField l_owner "capacity"), (JV.int 2)])))
                break
            if jfall16 || JR.caseOf jsw16 #[(JV.str "ObjectSpawner::ObjectSpawner::SetSpawnPeriod")] then
                jfall16 := true
                JR.setField (<- JR.call (<- JR.getInherited this "GDInstruction" "state") "spawner_1" #[l_layer]) "period" (JR.asD (<- JR.callStatic "Math" "max_2" #[(JV.int 0), (<- JR.call this "n_1" #[(JV.int 2)])]))
                break
            if jfall16 || JR.caseOf jsw16 #[(JV.str "ObjectSpawner::ObjectSpawner::SpawnObject")] then
                jfall16 := true
                let _ := (<- JR.call (<- JR.call (<- JR.getInherited this "GDInstruction" "state") "spawner_1" #[l_layer]) "spawn_3" #[(<- JR.getInherited this "GDInstruction" "state"), l_layer, (<- JR.aget (<- JR.getField this "spawnTarget") (JV.int 0))])
                break
            if jfall16 || JR.caseOf jsw16 #[(JV.str "FlipX")] then
                jfall16 := true
                l_legacyFlip := (<- JR.cor (<- JR.cor (<- JR.call (JV.str "yes") "equals_1" #[(<- JR.call this "p_1" #[(JV.int 1)])]) (do pure (<- JR.call (JV.str "oui") "equals_1" #[(<- JR.call this "p_1" #[(JV.int 1)])]))) (do pure (<- JR.callStatic "Boolean" "parseBoolean_1" #[(<- JR.call this "p_1" #[(JV.int 1)])])))
                JR.setField (<- JR.getField l_layer "gdObject") "scaleX" (<- JR.mul (<- JR.callStatic "Math" "abs_1" #[(<- JR.getField (<- JR.getField l_layer "gdObject") "scaleX")]) ((<- JR.cond l_legacyFlip (do pure (JV.int (-1))) (do pure (JV.int 1)))))
                break
            if jfall16 || JR.caseOf jsw16 #[(JV.str "FlippableCapability::FlippableBehavior::FlipX")] then
                jfall16 := true
                pure ()
            if jfall16 || JR.caseOf jsw16 #[(JV.str "FlippableCapability::FlippableBehavior::FlipY")] then
                jfall16 := true
                l_flip := (<- JR.cor (<- JR.cor (<- JR.call (JV.str "yes") "equals_1" #[(<- JR.call this "p_1" #[(JV.int 2)])]) (do pure (<- JR.call (JV.str "oui") "equals_1" #[(<- JR.call this "p_1" #[(JV.int 2)])]))) (do pure (<- JR.callStatic "Boolean" "parseBoolean_1" #[(<- JR.call this "p_1" #[(JV.int 2)])])))
                if JR.truth (<- JR.call (<- JR.getField this "type") "endsWith_1" #[(JV.str "FlipY")]) then
                    JR.setField (<- JR.getField l_layer "gdObject") "scaleY" (<- JR.mul (<- JR.callStatic "Math" "abs_1" #[(<- JR.getField (<- JR.getField l_layer "gdObject") "scaleY")]) ((<- JR.cond l_flip (do pure (JV.int (-1))) (do pure (JV.int 1)))))
                    pure ()
                else
                    JR.setField (<- JR.getField l_layer "gdObject") "scaleX" (<- JR.mul (<- JR.callStatic "Math" "abs_1" #[(<- JR.getField (<- JR.getField l_layer "gdObject") "scaleX")]) ((<- JR.cond l_flip (do pure (JV.int (-1))) (do pure (JV.int 1)))))
                    pure ()
                break
            if jfall16 || JR.caseOf jsw16 #[(JV.str "MarchingSquares::MarchingSquaresBehavior::ClearField")] then
                jfall16 := true
                let _ := (<- JR.call (<- JR.getField l_layer "field") "clear_0" #[])
                break
            if jfall16 || JR.caseOf jsw16 #[(JV.str "MarchingSquares::MarchingSquaresBehavior::SetCellWidth")] then
                jfall16 := true
                let _ := (<- JR.call (<- JR.getField l_layer "field") "setCellSize_2" #[(<- JR.call this "n_1" #[(JV.int 2)]), (<- JR.call (<- JR.getField l_layer "field") "cellHeight_0" #[])])
                break
            if jfall16 || JR.caseOf jsw16 #[(JV.str "MarchingSquares::MarchingSquaresBehavior::SetCellHeight")] then
                jfall16 := true
                let _ := (<- JR.call (<- JR.getField l_layer "field") "setCellSize_2" #[(<- JR.call (<- JR.getField l_layer "field") "cellWidth_0" #[]), (<- JR.call this "n_1" #[(JV.int 2)])])
                break
            if jfall16 || JR.caseOf jsw16 #[(JV.str "MarchingSquares::MarchingSquaresBehavior::SetFillOutside")] then
                jfall16 := true
                let _ := (<- JR.call (<- JR.getField l_layer "field") "setFillOutside_1" #[(<- JR.call this "copySetting_1" #[(JV.int 2)])])
                break
            if jfall16 || JR.caseOf jsw16 #[(JV.str "MarchingSquares::MarchingSquaresBehavior::SetThreshold")] then
                jfall16 := true
                let _ := (<- JR.call (<- JR.getField l_layer "field") "setThreshold_1" #[(<- JR.call this "n_1" #[(JV.int 2)])])
                break
            if jfall16 || JR.caseOf jsw16 #[(JV.str "MarchingSquares::MarchingSquaresBehavior::MergeField")] then
                jfall16 := true
                if true then
                    let mut l_fields : JV := (<- JR.new "ArrayList" #[])
                    let _ := (<- JR.callInherited this "GDInstruction" "collect_2" #[(<- JR.call this "p_1" #[(JV.int 2)]), l_fields])
                    let mut l_operation : JV := (<- JR.call this "s_1" #[(JV.int 4)])
                    for jeach94 in (<- JR.elements l_fields) do
                        l_field := jeach94
                        if JR.truth (JR.not (<- JR.call l_field "isDestroyed_0" #[])) then
                            let _ := (<- JR.call (<- JR.getField l_layer "field") "merge_2" #[(<- JR.getField l_field "field"), l_operation])
                            pure ()
                        pure ()
                    break
                pure ()
            if jfall16 || JR.caseOf jsw16 #[(JV.str "MarchingSquares::MarchingSquaresBehavior::TransformField")] then
                jfall16 := true
                let _ := (<- JR.call (<- JR.getField l_layer "field") "transform_2" #[(<- JR.call this "n_1" #[(JV.int 2)]), (<- JR.call this "n_1" #[(JV.int 3)])])
                break
            if jfall16 || JR.caseOf jsw16 #[(JV.str "MarchingSquares::MarchingSquaresBehavior::FloodFrom")] then
                jfall16 := true
                pure ()
            if jfall16 || JR.caseOf jsw16 #[(JV.str "MarchingSquares::MarchingSquaresBehavior::UpsidedownFloodFrom")] then
                jfall16 := true
                let _ := (<- JR.call (<- JR.getField l_layer "field") "flood_6" #[(<- JR.call this "n_1" #[(JV.int 2)]), (<- JR.call this "n_1" #[(JV.int 3)]), (<- JR.call this "n_1" #[(JV.int 4)]), (<- JR.call this "n_1" #[(JV.int 5)]), (<- JR.cond (<- JR.call (<- JR.call this "p_1" #[(JV.int 6)]) "isEmpty_0" #[]) (do pure (JV.int 0)) (do pure (<- JR.call this "n_1" #[(JV.int 6)]))), (<- JR.call (<- JR.getField this "type") "endsWith_1" #[(JV.str "::UpsidedownFloodFrom")])])
                break
            if jfall16 || JR.caseOf jsw16 #[(JV.str "Territory::Territory::Initialize")] then
                jfall16 := true
                let _ := (<- JR.call (<- JR.getField l_layer "field") "initializeTerritory_1" #[(JV.int 19)])
                break
            if jfall16 || JR.caseOf jsw16 #[(JV.str "PathPainter::PathPainter::DrawPathOnField")] then
                jfall16 := true
                if true then
                    if JR.truth (JR.not (<- JR.call (<- JR.getField (<- JR.getInherited this "GDInstruction" "state") "fieldPaths") "containsKey_1" #[l_layer])) then
                        break
                    let mut l_fields : JV := (<- JR.new "ArrayList" #[])
                    let _ := (<- JR.callInherited this "GDInstruction" "collect_2" #[(<- JR.call this "p_1" #[(JV.int 2)]), l_fields])
                    for jeach95 in (<- JR.elements l_fields) do
                        l_field := jeach95
                        if JR.truth (JR.not (<- JR.call l_field "isDestroyed_0" #[])) then
                            let _ := (<- JR.call (<- JR.call (<- JR.getField (<- JR.getInherited this "GDInstruction" "state") "fieldPaths") "get_1" #[l_layer]) "deposit_1" #[(<- JR.getField l_field "field")])
                            pure ()
                        pure ()
                    break
                pure ()
            if jfall16 || JR.caseOf jsw16 #[(JV.str "PathPainter::PathPainter::Abort")] then
                jfall16 := true
                pure ()
            if jfall16 || JR.caseOf jsw16 #[(JV.str "PathPainter::PathPainter::Reset")] then
                jfall16 := true
                if true then
                    if JR.truth (JR.not (<- JR.call (<- JR.getField (<- JR.getInherited this "GDInstruction" "state") "fieldPaths") "containsKey_1" #[l_layer])) then
                        break
                    let mut l_path : JV := (<- JR.call (<- JR.getField (<- JR.getInherited this "GDInstruction" "state") "fieldPaths") "get_1" #[l_layer])
                    let mut l_cursorX : JV := (JR.asD (<- JR.callInherited this "GDInstruction" "number_1" #[(JV.str "CursorX()")]))
                    let mut l_cursorY : JV := (JR.asD (<- JR.callInherited this "GDInstruction" "number_1" #[(JV.str "CursorY()")]))
                    let _ := (<- JR.call l_path "reset_3" #[(<- JR.cand (<- JR.call (<- JR.getField this "type") "endsWith_1" #[(JV.str "::Reset")]) (do pure (<- JR.call (<- JR.getInherited this "GDInstruction" "state") "pointerDown_1" #[(JV.str "Left")]))), l_cursorX, l_cursorY])
                    let _ := (<- JR.call l_path "display_3" #[l_layer, l_cursorX, l_cursorY])
                    break
                pure ()
            if jfall16 || JR.caseOf jsw16 #[(JV.str "SpriteToggleSwitch::SpriteToggleSwitch::ToggleChecked")] then
                jfall16 := true
                let _ := (<- JR.call (<- JR.getInherited this "GDInstruction" "state") "setSwitch_2" #[l_layer, (JR.not (<- JR.call (<- JR.getInherited this "GDInstruction" "state") "checked_1" #[l_layer]))])
                break
            if jfall16 || JR.caseOf jsw16 #[(JV.str "MarchingSquares::MarchingSquaresBehavior::ClampField")] then
                jfall16 := true
                let _ := (<- JR.call (<- JR.getField l_layer "field") "clamp_2" #[(<- JR.call this "n_1" #[(JV.int 2)]), (<- JR.call this "n_1" #[(JV.int 3)])])
                break
            if jfall16 || JR.caseOf jsw16 #[(JV.str "MarchingSquares::MarchingSquaresBehavior::SetGridValue")] then
                jfall16 := true
                let _ := (<- JR.call (<- JR.getField l_layer "field") "setGridValue_3" #[(JR.toI (<- JR.call this "n_1" #[(JV.int 2)])), (JR.toI (<- JR.call this "n_1" #[(JV.int 3)])), (<- JR.call this "n_1" #[(JV.int 4)])])
                break
            if jfall16 || JR.caseOf jsw16 #[(JV.str "MarchingSquares::MarchingSquaresBehavior::AddHill")] then
                jfall16 := true
                let _ := (<- JR.call (<- JR.getField l_layer "field") "hill_7" #[(<- JR.call this "n_1" #[(JV.int 2)]), (<- JR.call this "n_1" #[(JV.int 3)]), (<- JR.call this "n_1" #[(JV.int 4)]), (<- JR.call this "n_1" #[(JV.int 5)]), (<- JR.call this "n_1" #[(JV.int 6)]), (<- JR.call this "n_1" #[(JV.int 7)]), (<- JR.call this "s_1" #[(JV.int 8)])])
                break
            if jfall16 || JR.caseOf jsw16 #[(JV.str "MarchingSquares::MarchingSquaresBehavior::AddLine")] then
                jfall16 := true
                let _ := (<- JR.call (<- JR.getField l_layer "field") "stroke_7" #[(<- JR.call this "n_1" #[(JV.int 2)]), (<- JR.call this "n_1" #[(JV.int 3)]), (<- JR.call this "n_1" #[(JV.int 4)]), (<- JR.call this "n_1" #[(JV.int 5)]), (<- JR.call this "n_1" #[(JV.int 6)]), (<- JR.call this "n_1" #[(JV.int 7)]), (JV.bool false)])
                break
            if jfall16 || JR.caseOf jsw16 #[(JV.str "MarchingSquares::MarchingSquaresBehavior::AddDisk")] then
                jfall16 := true
                pure ()
            if jfall16 || JR.caseOf jsw16 #[(JV.str "MarchingSquares::MarchingSquaresBehavior::MaskDisk")] then
                jfall16 := true
                l_diskX := (JR.asD (<- JR.call this "n_1" #[(JV.int 2)]))
                l_diskY := (JR.asD (<- JR.call this "n_1" #[(JV.int 3)]))
                let _ := (<- JR.call (<- JR.getField l_layer "field") "stroke_8" #[l_diskX, l_diskY, l_diskX, l_diskY, (<- JR.call this "n_1" #[(JV.int 4)]), (<- JR.call this "n_1" #[(JV.int 5)]), (<- JR.call (<- JR.getField this "type") "endsWith_1" #[(JV.str "MaskDisk")]), (<- JR.cand (<- JR.call (<- JR.getField this "type") "endsWith_1" #[(JV.str "AddDisk")]) (do pure (<- JR.call (JV.str "Addition") "equals_1" #[(<- JR.call this "s_1" #[(JV.int 6)])])))])
                break
            if jfall16 || JR.caseOf jsw16 #[(JV.str "MarchingSquares::MarchingSquaresBehavior::DrawField")] then
                jfall16 := true
                let _ := (<- JR.call (<- JR.getField l_layer "field") "draw_0" #[])
                break
            if jfall16 || JR.caseOf jsw16 #[(JV.str "MarchingSquares::MarchingSquaresBehavior::UpdateHitboxes")] then
                jfall16 := true
                let _ := (<- JR.call (<- JR.getField l_layer "field") "updateHitboxes_0" #[])
                break
            if jfall16 || JR.caseOf jsw16 #[(JV.str "SnapToGrid::SnapObjectToVirtualGrid")] then
                jfall16 := true
                if true then
                    let mut l_cellWidth : JV := (JR.asD (<- JR.call this "n_1" #[(JV.int 2)]))
                    let mut l_cellHeight : JV := (JR.asD (<- JR.call this "n_1" #[(JV.int 3)]))
                    if JR.truth (<- JR.cor (<- JR.le l_cellWidth (JV.double 0.0)) (do pure (<- JR.le l_cellHeight (JV.double 0.0)))) then
                        break
                    let mut l_offsetX : JV := (JR.asD (<- JR.call this "n_1" #[(JV.int 4)]))
                    let mut l_offsetY : JV := (JR.asD (<- JR.call this "n_1" #[(JV.int 5)]))
                    l_x := (JR.asI (JR.toI (<- JR.callStatic "Math" "round_1" #[(<- JR.add (<- JR.mul l_cellWidth (<- JR.callStatic "Math" "floor_1" #[(<- JR.add (<- JR.div ((<- JR.sub (JR.toD (<- JR.call (<- JR.getField l_layer "gdObject") "X_0" #[])) l_offsetX)) l_cellWidth) (JV.double 0.5))])) l_offsetX)])))
                    l_y := (JR.asI (JR.toI (<- JR.callStatic "Math" "round_1" #[(<- JR.add (<- JR.mul l_cellHeight (<- JR.callStatic "Math" "floor_1" #[(<- JR.add (<- JR.div ((<- JR.sub (JR.toD (<- JR.call (<- JR.getField l_layer "gdObject") "Y_0" #[])) l_offsetY)) l_cellHeight) (JV.double 0.5))])) l_offsetY)])))
                    let _ := (<- JR.call l_layer "setPosition_3" #[l_x, l_y, (<- JR.call l_layer "getZP_0" #[])])
                    let _ := (<- JR.call l_layer "updateGDObject_1" #[(JV.int 0)])
                    break
                pure ()
            if jfall16 || JR.caseOf jsw16 #[(JV.str "PrimitiveDrawing::OutlineOpacity")] then
                jfall16 := true
                if JR.truth (<- JR.instanceOf (<- JR.getField l_layer "primitiveDrawing") "GDPrimitiveDrawing") then
                    let mut l_outline : JV := (<- JR.getField l_layer "primitiveDrawing")
                    JR.setField l_outline "outlineOpacity" (JR.asI (<- JR.callStatic "Math" "max_2" #[(JV.int 0), (<- JR.callStatic "Math" "min_2" #[(JV.int 255), (JR.toI (<- JR.call this "adjusted_2" #[(<- JR.getField l_outline "outlineOpacity"), (JV.int 1)]))])]))
                    pure ()
                break
            if jfall16 || JR.caseOf jsw16 #[(JV.str "PrimitiveDrawing::OutlineSize")] then
                jfall16 := true
                if JR.truth (<- JR.cand (<- JR.getField this "drawingStyle") (do pure (<- JR.instanceOf (<- JR.getField l_layer "primitiveDrawing") "GDPrimitiveDrawing"))) then
                    let mut l_outlines : JV := (<- JR.getField l_layer "primitiveDrawing")
                    JR.setField l_outlines "outlineSize" (JR.asI (<- JR.callStatic "Math" "max_2" #[(JV.int 0), (JR.toI (<- JR.call this "adjusted_2" #[(<- JR.getField l_outlines "outlineSize"), (JV.int 1)]))]))
                    break
                JR.setField (<- JR.call l_layer "control_0" #[]) "thickness" (JR.asI (<- JR.callStatic "Math" "max_2" #[(JV.int 0), (JR.toI (<- JR.callStatic "Math" "round_1" #[(<- JR.call this "adjusted_2" #[(<- JR.getField (<- JR.call l_layer "control_0" #[]) "thickness"), (JV.int 1)])]))]))
                break
            if jfall16 || JR.caseOf jsw16 #[(JV.str "PrimitiveDrawing::Rectangle")] then
                jfall16 := true
                if JR.truth (<- JR.cand (<- JR.getField this "drawingStyle") (do pure (<- JR.instanceOf (<- JR.getField l_layer "primitiveDrawing") "GDPrimitiveDrawing"))) then
                    let mut l_rectangles : JV := (<- JR.getField l_layer "primitiveDrawing")
                    let mut l_ox : JV := (JR.asI (<- JR.cond (<- JR.getField l_rectangles "absolute") (do pure (<- JR.call l_layer "getXP_0" #[])) (do pure (JV.int 0))))
                    let mut l_oy : JV := (JR.asI (<- JR.cond (<- JR.getField l_rectangles "absolute") (do pure (<- JR.call l_layer "getYP_0" #[])) (do pure (JV.int 0))))
                    let _ := (<- JR.call l_rectangles "rectangle_4" #[(<- JR.sub (JR.toI (<- JR.call this "n_1" #[(JV.int 1)])) l_ox), (<- JR.sub (JR.toI (<- JR.call this "n_1" #[(JV.int 2)])) l_oy), (<- JR.sub (JR.toI (<- JR.call this "n_1" #[(JV.int 3)])) l_ox), (<- JR.sub (JR.toI (<- JR.call this "n_1" #[(JV.int 4)])) l_oy)])
                    break
                let _ := (<- JR.call (<- JR.getInherited this "GDInstruction" "state") "addViewControl_1" #[l_layer])
                l_absolute := (<- JR.cand (<- JR.instanceOf (<- JR.getField l_layer "primitiveDrawing") "GDPrimitiveDrawing") (do pure (<- JR.getField ((<- JR.getField l_layer "primitiveDrawing")) "absolute")))
                l_shiftX := (JR.asI (<- JR.cond l_absolute (do pure (<- JR.call l_layer "getXP_0" #[])) (do pure (JV.int 0))))
                l_shiftY := (JR.asI (<- JR.cond l_absolute (do pure (<- JR.call l_layer "getYP_0" #[])) (do pure (JV.int 0))))
                let _ := (<- JR.call (<- JR.call l_layer "control_0" #[]) "rectangle_5" #[(<- JR.sub (JR.toI (<- JR.call this "n_1" #[(JV.int 1)])) l_shiftX), (<- JR.sub (JR.toI (<- JR.call this "n_1" #[(JV.int 2)])) l_shiftY), (<- JR.sub (JR.toI (<- JR.call this "n_1" #[(JV.int 3)])) l_shiftX), (<- JR.sub (JR.toI (<- JR.call this "n_1" #[(JV.int 4)])) l_shiftY), (<- JR.getField (<- JR.call l_layer "control_0" #[]) "outline")])
                break
            if jfall16 || JR.caseOf jsw16 #[(JV.str "PrimitiveDrawing::FillOpacity")] then
                jfall16 := true
                if JR.truth (<- JR.ne (<- JR.getField l_layer "field") (<- JR.getStatic "GDMarchingField" "EMPTY")) then
                    let _ := (<- JR.call (<- JR.getField l_layer "field") "setFillOpacity_1" #[(JR.toI (<- JR.call this "adjusted_2" #[(<- JR.call (<- JR.getField l_layer "field") "fillOpacity_0" #[]), (JV.int 1)]))])
                    pure ()
                if JR.truth (<- JR.instanceOf (<- JR.getField l_layer "primitiveDrawing") "GDPrimitiveDrawing") then
                    let mut l_painter : JV := (<- JR.getField l_layer "primitiveDrawing")
                    JR.setField l_painter "fillOpacity" (JR.asI (<- JR.callStatic "Math" "max_2" #[(JV.int 0), (<- JR.callStatic "Math" "min_2" #[(JV.int 255), (JR.toI (<- JR.call this "adjusted_2" #[(<- JR.getField l_painter "fillOpacity"), (JV.int 1)]))])]))
                    pure ()
                break
            if jfall16 || JR.caseOf jsw16 #[(JV.str "PrimitiveDrawing::OutlineColor")] then
                jfall16 := true
                pure ()
            if jfall16 || JR.caseOf jsw16 #[(JV.str "PrimitiveDrawing::FillColor")] then
                jfall16 := true
                pure ()
            if jfall16 || JR.caseOf jsw16 #[(JV.str "PrimitiveDrawing::LineV2")] then
                jfall16 := true
                pure ()
            if jfall16 || JR.caseOf jsw16 #[(JV.str "PrimitiveDrawing::Line")] then
                jfall16 := true
                pure ()
            if jfall16 || JR.caseOf jsw16 #[(JV.str "PrimitiveDrawing::Circle")] then
                jfall16 := true
                if JR.truth (<- JR.cand (<- JR.ne (<- JR.getField l_layer "field") (<- JR.getStatic "GDMarchingField" "EMPTY")) (do pure (<- JR.call (<- JR.getField this "type") "equals_1" #[(JV.str "PrimitiveDrawing::FillColor")]))) then
                    let _ := (<- JR.call (<- JR.getField l_layer "field") "setFillColor_1" #[(<- JR.callStatic "GDRichText" "rgb_1" #[(<- JR.call this "s_1" #[(JV.int 1)])])])
                    break
                if JR.truth (<- JR.instanceOf (<- JR.getField l_layer "primitiveDrawing") "GDPrimitiveDrawing") then
                    let mut l_drawing : JV := (<- JR.getField l_layer "primitiveDrawing")
                    if JR.truth (<- JR.call (<- JR.getField this "type") "endsWith_1" #[(JV.str "Color")]) then
                        let mut l_rgb : JV := (<- JR.call this "s_1" #[(JV.int 1)])
                        let _ := (<- JR.call l_drawing "color_2" #[(<- JR.call (<- JR.getField this "type") "endsWith_1" #[(JV.str "FillColor")]), (<- JR.cond (<- JR.call (JV.str ";;") "equals_1" #[l_rgb]) (do pure (JV.int 0)) (do pure (<- JR.callStatic "GDRichText" "rgb_1" #[l_rgb])))])
                        pure ()
                    else
                        let mut l_originX : JV := (JR.asI (<- JR.cond (<- JR.getField l_drawing "absolute") (do pure (<- JR.call l_layer "getXP_0" #[])) (do pure (JV.int 0))))
                        let mut l_originY : JV := (JR.asI (<- JR.cond (<- JR.getField l_drawing "absolute") (do pure (<- JR.call l_layer "getYP_0" #[])) (do pure (JV.int 0))))
                        let mut l_circle : JV := (<- JR.call (<- JR.getField this "type") "endsWith_1" #[(JV.str "Circle")])
                        let _ := (<- JR.call l_drawing "draw_6" #[l_circle, (<- JR.sub (JR.toI (<- JR.callStatic "Math" "round_1" #[(<- JR.call this "n_1" #[(JV.int 1)])])) l_originX), (<- JR.sub (JR.toI (<- JR.callStatic "Math" "round_1" #[(<- JR.call this "n_1" #[(JV.int 2)])])) l_originY), (<- JR.cond l_circle (do pure (JV.int 0)) (do pure (<- JR.sub (JR.toI (<- JR.callStatic "Math" "round_1" #[(<- JR.call this "n_1" #[(JV.int 3)])])) l_originX))), (<- JR.cond l_circle (do pure (JV.int 0)) (do pure (<- JR.sub (JR.toI (<- JR.callStatic "Math" "round_1" #[(<- JR.call this "n_1" #[(JV.int 4)])])) l_originY))), (JR.toI (<- JR.callStatic "Math" "round_1" #[(<- JR.call this "n_1" #[(<- JR.cond l_circle (do pure (JV.int 3)) (do pure (JV.int 5)))])]))])
                        pure ()
                    pure ()
                break
            if jfall16 || JR.caseOf jsw16 #[(JV.str "Physics2::AddDistanceJoint")] then
                jfall16 := true
                pure ()
            if jfall16 || JR.caseOf jsw16 #[(JV.str "Physics2::AddRevoluteJointBetweenTwoBodies")] then
                jfall16 := true
                pure ()
            if jfall16 || JR.caseOf jsw16 #[(JV.str "Physics2::AddPrismaticJoint")] then
                jfall16 := true
                pure ()
            if jfall16 || JR.caseOf jsw16 #[(JV.str "Physics2::AddPulleyJoint")] then
                jfall16 := true
                pure ()
            if jfall16 || JR.caseOf jsw16 #[(JV.str "Physics2::AddGearJoint")] then
                jfall16 := true
                pure ()
            if jfall16 || JR.caseOf jsw16 #[(JV.str "Physics2::AddWheelJoint")] then
                jfall16 := true
                pure ()
            if jfall16 || JR.caseOf jsw16 #[(JV.str "Physics2::AddWeldJoint")] then
                jfall16 := true
                pure ()
            if jfall16 || JR.caseOf jsw16 #[(JV.str "Physics2::AddRopeJoint")] then
                jfall16 := true
                pure ()
            if jfall16 || JR.caseOf jsw16 #[(JV.str "Physics2::AddFrictionJoint")] then
                jfall16 := true
                pure ()
            if jfall16 || JR.caseOf jsw16 #[(JV.str "Physics2::AddMotorJoint")] then
                jfall16 := true
                l_jointId := (JR.asI (JV.int 0))
                if JR.truth (<- JR.call (JV.str "Physics2::AddGearJoint") "equals_1" #[(<- JR.getField this "type")]) then
                    l_jointId := (JR.asI (<- JR.call (<- JR.call (<- JR.getInherited this "GDInstruction" "state") "physics_0" #[]) "gear_1" #[this]))
                    pure ()
                else
                    let mut l_partners : JV := (<- JR.new "ArrayList" #[])
                    let _ := (<- JR.callInherited this "GDInstruction" "collect_2" #[(<- JR.call this "p_1" #[(<- JR.cond (<- JR.call (JV.str "Physics2::AddMotorJoint") "equals_1" #[(<- JR.getField this "type")]) (do pure (JV.int 2)) (do pure (JV.int 4)))]), l_partners])
                    if JR.truth (<- JR.call l_partners "isEmpty_0" #[]) then
                        break
                    l_jointId := (JR.asI (<- JR.call (<- JR.call (<- JR.getInherited this "GDInstruction" "state") "physics_0" #[]) "connect_4" #[(<- JR.getField this "type"), l_layer, (<- JR.callInherited this "GDInstruction" "sourceLayer_1" #[l_partners]), this]))
                    pure ()
                l_output := (<- JR.call this "p_1" #[(<- JR.sub (<- JR.alen (<- JR.getField this "parameters")) (JV.int 1))])
                if JR.truth (<- JR.cand (<- JR.gt l_jointId (JV.int 0)) (do pure (JR.not (<- JR.call l_output "isEmpty_0" #[])))) then
                    let _ := (<- JR.call (<- JR.getInherited this "GDInstruction" "variables") "set_3" #[(<- JR.getInherited this "GDInstruction" "scene"), l_output, l_jointId])
                    pure ()
                break
            if jfall16 || JR.caseOf jsw16 #[(JV.str "Physics2::AddMouseJoint")] then
                jfall16 := true
                l_handle := (JR.asI (<- JR.call (<- JR.call (<- JR.getInherited this "GDInstruction" "state") "physics_0" #[]) "mouse_6" #[l_layer, (<- JR.call this "n_1" #[(JV.int 2)]), (<- JR.call this "n_1" #[(JV.int 3)]), (<- JR.cond (<- JR.call (<- JR.call this "p_1" #[(JV.int 4)]) "isEmpty_0" #[]) (do pure (JV.int 500)) (do pure (<- JR.call this "n_1" #[(JV.int 4)]))), (<- JR.cond (<- JR.call (<- JR.call this "p_1" #[(JV.int 5)]) "isEmpty_0" #[]) (do pure (JV.int 10)) (do pure (<- JR.call this "n_1" #[(JV.int 5)]))), (<- JR.cond (<- JR.call (<- JR.call this "p_1" #[(JV.int 6)]) "isEmpty_0" #[]) (do pure (JV.int 1)) (do pure (<- JR.call this "n_1" #[(JV.int 6)])))]))
                if JR.truth (JR.not (<- JR.call (<- JR.call this "p_1" #[(JV.int 7)]) "isEmpty_0" #[])) then
                    let _ := (<- JR.call (<- JR.getInherited this "GDInstruction" "variables") "set_3" #[(<- JR.getInherited this "GDInstruction" "scene"), (<- JR.call this "p_1" #[(JV.int 7)]), l_handle])
                    pure ()
                break
            if jfall16 || JR.caseOf jsw16 #[(JV.str "Physics2::AddRevoluteJoint")] then
                jfall16 := true
                if JR.truth (JR.not (<- JR.call (<- JR.call (<- JR.getInherited this "GDInstruction" "state") "physics_0" #[]) "ready_0" #[])) then
                    let _ := (<- JR.call (<- JR.getInherited this "GDInstruction" "state") "afterSeconds_2" #[(JV.int 0), (<- JR.newWith "GDInstruction_jAnon1" this #[] #[])])
                    break
                l_joint := (JR.asI (<- JR.call (<- JR.call (<- JR.getInherited this "GDInstruction" "state") "physics_0" #[]) "pivot_10" #[l_layer, (<- JR.call this "n_1" #[(JV.int 2)]), (<- JR.call this "n_1" #[(JV.int 3)]), (<- JR.call (JV.str "yes") "equals_1" #[(<- JR.call this "p_1" #[(JV.int 4)])]), (<- JR.call this "n_1" #[(JV.int 5)]), (<- JR.call this "n_1" #[(JV.int 6)]), (<- JR.call this "n_1" #[(JV.int 7)]), (<- JR.call (JV.str "yes") "equals_1" #[(<- JR.call this "p_1" #[(JV.int 8)])]), (<- JR.call this "n_1" #[(JV.int 9)]), (<- JR.call this "n_1" #[(JV.int 10)])]))
                if JR.truth (JR.not (<- JR.call (<- JR.call this "p_1" #[(JV.int 11)]) "isEmpty_0" #[])) then
                    let _ := (<- JR.call (<- JR.getInherited this "GDInstruction" "variables") "set_3" #[(<- JR.getInherited this "GDInstruction" "scene"), (<- JR.call this "p_1" #[(JV.int 11)]), l_joint])
                    pure ()
                break
            if jfall16 || JR.caseOf jsw16 #[(JV.str "Physics2::SetFixedRotation")] then
                jfall16 := true
                let _ := (<- JR.call (<- JR.call (<- JR.getInherited this "GDInstruction" "state") "physics_0" #[]) "fixedRotation_2" #[l_layer, (<- JR.cor (<- JR.call (JV.str "yes") "equals_1" #[(<- JR.call this "p_1" #[(JV.int 2)])]) (do pure (<- JR.callStatic "Boolean" "parseBoolean_1" #[(<- JR.call this "p_1" #[(JV.int 2)])])))])
                break
            if jfall16 || JR.caseOf jsw16 #[(JV.str "Physics2::SetDynamic")] then
                jfall16 := true
                let _ := (<- JR.call (<- JR.call (<- JR.getInherited this "GDInstruction" "state") "physics_0" #[]) "dynamic_1" #[l_layer])
                break
            if jfall16 || JR.caseOf jsw16 #[(JV.str "Physics2::SetStatic")] then
                jfall16 := true
                let _ := (<- JR.call (<- JR.call (<- JR.getInherited this "GDInstruction" "state") "physics_0" #[]) "stationaryMode_1" #[l_layer])
                break
            if jfall16 || JR.caseOf jsw16 #[(JV.str "Physics2::LinearVelocityX")] then
                jfall16 := true
                pure ()
            if jfall16 || JR.caseOf jsw16 #[(JV.str "Physics2::LinearVelocityY")] then
                jfall16 := true
                l_physics := (<- JR.call (<- JR.getInherited this "GDInstruction" "state") "physics_0" #[])
                l_velocityX := (<- JR.call (<- JR.getField this "type") "endsWith_1" #[(JV.str "X")])
                l_v := (JR.asD (<- JR.call this "speedValue_2" #[(<- JR.call l_physics "velocity_2" #[l_layer, l_velocityX]), (JV.int 2)]))
                let _ := (<- JR.call l_physics "velocity_3" #[l_layer, (<- JR.cond l_velocityX (do pure l_v) (do pure (<- JR.call l_physics "velocity_2" #[l_layer, (JV.bool true)]))), (<- JR.cond l_velocityX (do pure (<- JR.call l_physics "velocity_2" #[l_layer, (JV.bool false)])) (do pure l_v))])
                break
            if jfall16 || JR.caseOf jsw16 #[(JV.str "Physics2::LinearVelocityAngle")] then
                jfall16 := true
                l_radians := (JR.asD (<- JR.callStatic "Math" "toRadians_1" #[(<- JR.call this "n_1" #[(JV.int 2)])]))
                l_velocity := (JR.asD (<- JR.call this "n_1" #[(JV.int 3)]))
                let _ := (<- JR.call (<- JR.call (<- JR.getInherited this "GDInstruction" "state") "physics_0" #[]) "velocity_3" #[l_layer, (<- JR.mul l_velocity (<- JR.callStatic "Math" "cos_1" #[l_radians])), (<- JR.mul l_velocity (<- JR.callStatic "Math" "sin_1" #[l_radians]))])
                break
            if jfall16 || JR.caseOf jsw16 #[(JV.str "Physics2::LinearDamping")] then
                jfall16 := true
                let _ := (<- JR.call (<- JR.call (<- JR.getInherited this "GDInstruction" "state") "physics_0" #[]) "damping_2" #[l_layer, (<- JR.call this "speedValue_2" #[(<- JR.call (<- JR.call (<- JR.getInherited this "GDInstruction" "state") "physics_0" #[]) "damping_1" #[l_layer]), (JV.int 2)])])
                break
            if jfall16 || JR.caseOf jsw16 #[(JV.str "Physics2::ApplyForce")] then
                jfall16 := true
                let _ := (<- JR.call (<- JR.call (<- JR.getInherited this "GDInstruction" "state") "physics_0" #[]) "forceAt_5" #[l_layer, (<- JR.call this "n_1" #[(JV.int 2)]), (<- JR.call this "n_1" #[(JV.int 3)]), (<- JR.call this "n_1" #[(JV.int 4)]), (<- JR.call this "n_1" #[(JV.int 5)])])
                break
            if jfall16 || JR.caseOf jsw16 #[(JV.str "Physics2::ApplyPolarImpulse")] then
                jfall16 := true
                pure ()
            if jfall16 || JR.caseOf jsw16 #[(JV.str "Physics2::ApplyPolarForce")] then
                jfall16 := true
                l_forceAngleRadians := (JR.asD (<- JR.callStatic "Math" "toRadians_1" #[(<- JR.call this "n_1" #[(JV.int 2)])]))
                l_magnitude := (JR.asD (<- JR.call this "n_1" #[(JV.int 3)]))
                if JR.truth (<- JR.call (<- JR.getField this "type") "equals_1" #[(JV.str "Physics2::ApplyPolarImpulse")]) then
                    let _ := (<- JR.call (<- JR.call (<- JR.getInherited this "GDInstruction" "state") "physics_0" #[]) "impulseAt_5" #[l_layer, (<- JR.mul (<- JR.callStatic "Math" "cos_1" #[l_forceAngleRadians]) l_magnitude), (<- JR.mul (<- JR.callStatic "Math" "sin_1" #[l_forceAngleRadians]) l_magnitude), (<- JR.call this "n_1" #[(JV.int 4)]), (<- JR.call this "n_1" #[(JV.int 5)])])
                    pure ()
                else
                    let _ := (<- JR.call (<- JR.call (<- JR.getInherited this "GDInstruction" "state") "physics_0" #[]) "forceAt_5" #[l_layer, (<- JR.mul (<- JR.callStatic "Math" "cos_1" #[l_forceAngleRadians]) l_magnitude), (<- JR.mul (<- JR.callStatic "Math" "sin_1" #[l_forceAngleRadians]) l_magnitude), (<- JR.call this "n_1" #[(JV.int 4)]), (<- JR.call this "n_1" #[(JV.int 5)])])
                    pure ()
                break
            if jfall16 || JR.caseOf jsw16 #[(JV.str "Physics2::ApplyTorque")] then
                jfall16 := true
                let _ := (<- JR.call (<- JR.call (<- JR.getInherited this "GDInstruction" "state") "physics_0" #[]) "torque_2" #[l_layer, (<- JR.call this "n_1" #[(JV.int 2)])])
                break
            if jfall16 || JR.caseOf jsw16 #[(JV.str "Physics2::ApplyImpulse")] then
                jfall16 := true
                let _ := (<- JR.call (<- JR.call (<- JR.getInherited this "GDInstruction" "state") "physics_0" #[]) "impulseAt_5" #[l_layer, (<- JR.call this "n_1" #[(JV.int 2)]), (<- JR.call this "n_1" #[(JV.int 3)]), (<- JR.call this "n_1" #[(JV.int 4)]), (<- JR.call this "n_1" #[(JV.int 5)])])
                break
            if jfall16 || JR.caseOf jsw16 #[(JV.str "Physics2::ApplyImpulseTowardPosition")] then
                jfall16 := true
                let _ := (<- JR.call (<- JR.call (<- JR.getInherited this "GDInstruction" "state") "physics_0" #[]) "impulseToward_6" #[l_layer, (<- JR.call this "n_1" #[(JV.int 2)]), (<- JR.call this "n_1" #[(JV.int 3)]), (<- JR.call this "n_1" #[(JV.int 4)]), (<- JR.call this "n_1" #[(JV.int 5)]), (<- JR.call this "n_1" #[(JV.int 6)])])
                break
            if jfall16 || JR.caseOf jsw16 #[(JV.str "Physics2::ApplyForceTowardPosition")] then
                jfall16 := true
                let _ := (<- JR.call (<- JR.call (<- JR.getInherited this "GDInstruction" "state") "physics_0" #[]) "force_6" #[l_layer, (<- JR.call this "n_1" #[(JV.int 2)]), (<- JR.call this "n_1" #[(JV.int 3)]), (<- JR.call this "n_1" #[(JV.int 4)]), (<- JR.call this "n_1" #[(JV.int 5)]), (<- JR.call this "n_1" #[(JV.int 6)])])
                break
            if jfall16 || JR.caseOf jsw16 #[(JV.str "ActivateBehavior")] then
                jfall16 := true
                l_enabled := (<- JR.cor (<- JR.cor (<- JR.call (JV.str "yes") "equals_1" #[(<- JR.call this "p_1" #[(JV.int 2)])]) (do pure (<- JR.call (JV.str "oui") "equals_1" #[(<- JR.call this "p_1" #[(JV.int 2)])]))) (do pure (<- JR.callStatic "Boolean" "parseBoolean_1" #[(<- JR.call this "p_1" #[(JV.int 2)])])))
                if JR.truth (<- JR.call (JV.str "PlatformerObject") "equals_1" #[(<- JR.call this "p_1" #[(JV.int 1)])]) then
                    let _ := (<- JR.call (<- JR.getField (<- JR.getInherited this "GDInstruction" "state") "platforms") "active_2" #[l_layer, l_enabled])
                    pure ()
                else
                    let _ := (<- JR.call (<- JR.getInherited this "GDInstruction" "state") "enableBehavior_3" #[l_layer, (<- JR.call this "p_1" #[(JV.int 1)]), l_enabled])
                    pure ()
                break
            if jfall16 || JR.caseOf jsw16 #[(JV.str "PanelSpriteButton::PanelSpriteButton::Activate")] then
                jfall16 := true
                let _ := (<- JR.call (<- JR.getInherited this "GDInstruction" "state") "enableBehavior_3" #[l_layer, (JV.str "ButtonFSM"), (<- JR.cor (<- JR.cor (<- JR.call (JV.str "yes") "equals_1" #[(<- JR.call this "p_1" #[(JV.int 1)])]) (do pure (<- JR.call (JV.str "oui") "equals_1" #[(<- JR.call this "p_1" #[(JV.int 1)])]))) (do pure (<- JR.callStatic "Boolean" "parseBoolean_1" #[(<- JR.call this "p_1" #[(JV.int 1)])])))])
                break
            if jfall16 || JR.caseOf jsw16 #[(JV.str "SpriteMultitouchJoystick::SpriteMultitouchJoystick::ActivateControl")] then
                jfall16 := true
                let _ := (<- JR.call (<- JR.getInherited this "GDInstruction" "state") "enableBehavior_3" #[l_layer, (JV.str "Joystick"), (<- JR.cor (<- JR.call (JV.str "yes") "equals_1" #[(<- JR.call this "p_1" #[(JV.int 1)])]) (do pure (<- JR.callStatic "Boolean" "parseBoolean_1" #[(<- JR.call this "p_1" #[(JV.int 1)])])))])
                break
            if jfall16 || JR.caseOf jsw16 #[(JV.str "SpriteMultitouchJoystick::SpriteMultitouchJoystick::TeleportAndPress")] then
                jfall16 := true
                if JR.truth (<- JR.cand (<- JR.instanceOf (<- JR.getField l_layer "gdObject") "SoftJoystickInterface") (do pure (<- JR.gt (<- JR.call (<- JR.getInherited this "GDInstruction" "state") "startedTouches_0" #[]) (JV.int 0)))) then
                    let mut l_id : JV := (JR.asI (<- JR.call (<- JR.getInherited this "GDInstruction" "state") "startedId_1" #[(JV.int 0)]))
                    let _ := (<- JR.call ((<- JR.getField l_layer "gdObject")) "setId_1" #[l_id])
                    let _ := (<- JR.call l_layer "setPosition_3" #[(<- JR.sub (<- JR.call (<- JR.getInherited this "GDInstruction" "state") "touchCoordinate_2" #[l_id, (JV.bool true)]) (<- JR.div (<- JR.getField (<- JR.getField l_layer "gdObject") "width") (JV.int 2))), (<- JR.sub (<- JR.call (<- JR.getInherited this "GDInstruction" "state") "touchCoordinate_2" #[l_id, (JV.bool false)]) (<- JR.div (<- JR.getField (<- JR.getField l_layer "gdObject") "height") (JV.int 2))), (<- JR.call l_layer "getZP_0" #[])])
                    let _ := (<- JR.call l_layer "updateGDObject_1" #[(JV.int 0)])
                    let _ := (<- JR.call (<- JR.getInherited this "GDInstruction" "state") "enableBehavior_3" #[l_layer, (JV.str "Joystick"), (JV.bool true)])
                    pure ()
                break
            if jfall16 || JR.caseOf jsw16 #[(JV.str "TileMap::SetAnimationSpeedScale")] then
                jfall16 := true
                JR.setField (<- JR.getField l_layer "tiledScene") "speed" (JR.asD (<- JR.call this "adjusted_2" #[(<- JR.getField (<- JR.getField l_layer "tiledScene") "speed"), (JV.int 1)]))
                break
            if jfall16 || JR.caseOf jsw16 #[(JV.str "TileMap::SetDisplayMode")] then
                jfall16 := true
                JR.setField (<- JR.getField l_layer "tiledScene") "mode" (<- JR.call this "s_1" #[(JV.int 1)])
                break
            if jfall16 || JR.caseOf jsw16 #[(JV.str "TileMap::SetLayerIndex")] then
                jfall16 := true
                JR.setField (<- JR.getField l_layer "tiledScene") "index" (JR.asI (JR.toI (<- JR.call this "adjusted_2" #[(<- JR.getField (<- JR.getField l_layer "tiledScene") "index"), (JV.int 1)])))
                break
            if jfall16 || JR.caseOf jsw16 #[(JV.str "TileMap::SetTilemapJsonFile")] then
                jfall16 := true
                JR.setField (<- JR.getField l_layer "tiledScene") "file" (<- JR.call this "p_1" #[(JV.int 1)])
                break
            if jfall16 || JR.caseOf jsw16 #[(JV.str "TopDownMovementBehavior::IgnoreDefaultControls")] then
                jfall16 := true
                let _ := (<- JR.call (<- JR.getField (<- JR.getInherited this "GDInstruction" "state") "topDown") "ignoreDefaultControls_2" #[l_layer, (<- JR.cor (<- JR.call (JV.str "yes") "equals_1" #[(<- JR.call this "p_1" #[(JV.int 2)])]) (do pure (<- JR.call (JV.str "true") "equalsIgnoreCase_1" #[(<- JR.call this "p_1" #[(JV.int 2)])])))])
                break
            if jfall16 || JR.caseOf jsw16 #[(JV.str "TopDownMovementBehavior::MaxSpeed")] then
                jfall16 := true
                pure ()
            if jfall16 || JR.caseOf jsw16 #[(JV.str "TopDownMovementBehavior::Deceleration")] then
                jfall16 := true
                l_speedSetting := (<- JR.call (<- JR.getField this "type") "endsWith_1" #[(JV.str "::MaxSpeed")])
                l_motionSetting := (JR.asD (<- JR.call (<- JR.getField (<- JR.getInherited this "GDInstruction" "state") "topDown") "setting_3" #[l_layer, l_speedSetting, (<- JR.getField this "initialMotionSetting")]))
                let _ := (<- JR.call (<- JR.getField (<- JR.getInherited this "GDInstruction" "state") "topDown") "configure_3" #[l_layer, l_speedSetting, (<- JR.call this "adjusted_2" #[l_motionSetting, (JV.int 2)])])
                break
            if jfall16 || JR.caseOf jsw16 #[(JV.str "TopDownMovementBehavior::SimulateLeftKey")] then
                jfall16 := true
                let _ := (<- JR.call (<- JR.getField (<- JR.getInherited this "GDInstruction" "state") "topDown") "control_2" #[l_layer, (JV.str "Left")])
                break
            if jfall16 || JR.caseOf jsw16 #[(JV.str "TopDownMovementBehavior::SimulateRightKey")] then
                jfall16 := true
                let _ := (<- JR.call (<- JR.getField (<- JR.getInherited this "GDInstruction" "state") "topDown") "control_2" #[l_layer, (JV.str "Right")])
                break
            if jfall16 || JR.caseOf jsw16 #[(JV.str "TopDownMovementBehavior::SimulateUpKey")] then
                jfall16 := true
                let _ := (<- JR.call (<- JR.getField (<- JR.getInherited this "GDInstruction" "state") "topDown") "control_2" #[l_layer, (JV.str "Up")])
                break
            if jfall16 || JR.caseOf jsw16 #[(JV.str "TopDownMovementBehavior::SimulateDownKey")] then
                jfall16 := true
                let _ := (<- JR.call (<- JR.getField (<- JR.getInherited this "GDInstruction" "state") "topDown") "control_2" #[l_layer, (JV.str "Down")])
                break
            if jfall16 || JR.caseOf jsw16 #[(JV.str "TopDownMovementBehavior::SimulateControl")] then
                jfall16 := true
                let _ := (<- JR.call (<- JR.getField (<- JR.getInherited this "GDInstruction" "state") "topDown") "control_2" #[l_layer, (<- JR.call this "s_1" #[(JV.int 2)])])
                break
            if jfall16 || JR.caseOf jsw16 #[(JV.str "AdvancedJump::HorizontalDash::SimulateDashKey")] then
                jfall16 := true
                if JR.truth (<- JR.call (<- JR.getInherited this "GDInstruction" "state") "enabled_2" #[l_layer, (<- JR.call this "p_1" #[(JV.int 1)])]) then
                    let _ := (<- JR.call (<- JR.getField (<- JR.getInherited this "GDInstruction" "state") "platforms") "dash_1" #[l_layer])
                    pure ()
                break
            if jfall16 || JR.caseOf jsw16 #[(JV.str "AdvancedJump::DiveDash::SimulateDiveKey")] then
                jfall16 := true
                if JR.truth (<- JR.call (<- JR.getInherited this "GDInstruction" "state") "enabled_2" #[l_layer, (<- JR.call this "p_1" #[(JV.int 1)])]) then
                    let _ := (<- JR.call (<- JR.getField (<- JR.getInherited this "GDInstruction" "state") "platforms") "dive_1" #[l_layer])
                    pure ()
                break
            if jfall16 || JR.caseOf jsw16 #[(JV.str "HedgehogPlatformer::HedgehogCharacter::SimulateLeftKey")] then
                jfall16 := true
                let _ := (<- JR.call (<- JR.getField (<- JR.getInherited this "GDInstruction" "state") "hedgehog") "control_2" #[l_layer, (JV.str "Left")])
                break
            if jfall16 || JR.caseOf jsw16 #[(JV.str "HedgehogPlatformer::HedgehogCharacter::SimulateRightKey")] then
                jfall16 := true
                let _ := (<- JR.call (<- JR.getField (<- JR.getInherited this "GDInstruction" "state") "hedgehog") "control_2" #[l_layer, (JV.str "Right")])
                break
            if jfall16 || JR.caseOf jsw16 #[(JV.str "HedgehogPlatformer::HedgehogCharacter::SimulateJumpKey")] then
                jfall16 := true
                pure ()
            if jfall16 || JR.caseOf jsw16 #[(JV.str "HedgehogPlatformer::HedgehogCharacterRolling::SimulateSpindashOrJumpKey")] then
                jfall16 := true
                let _ := (<- JR.call (<- JR.getField (<- JR.getInherited this "GDInstruction" "state") "hedgehog") "control_2" #[l_layer, (JV.str "Jump")])
                break
            if jfall16 || JR.caseOf jsw16 #[(JV.str "PlatformBehavior::SimulateLeftKey")] then
                jfall16 := true
                let _ := (<- JR.call (<- JR.getField (<- JR.getInherited this "GDInstruction" "state") "platforms") "control_2" #[l_layer, (JV.str "Left")])
                break
            if jfall16 || JR.caseOf jsw16 #[(JV.str "PlatformBehavior::SimulateRightKey")] then
                jfall16 := true
                let _ := (<- JR.call (<- JR.getField (<- JR.getInherited this "GDInstruction" "state") "platforms") "control_2" #[l_layer, (JV.str "Right")])
                break
            if jfall16 || JR.caseOf jsw16 #[(JV.str "PlatformBehavior::SimulateUpKey")] then
                jfall16 := true
                let _ := (<- JR.call (<- JR.getField (<- JR.getInherited this "GDInstruction" "state") "platforms") "control_2" #[l_layer, (JV.str "Up")])
                break
            if jfall16 || JR.caseOf jsw16 #[(JV.str "PlatformBehavior::SimulateDownKey")] then
                jfall16 := true
                let _ := (<- JR.call (<- JR.getField (<- JR.getInherited this "GDInstruction" "state") "platforms") "control_2" #[l_layer, (JV.str "Down")])
                break
            if jfall16 || JR.caseOf jsw16 #[(JV.str "PlatformBehavior::SimulateLadderKey")] then
                jfall16 := true
                let _ := (<- JR.call (<- JR.getField (<- JR.getInherited this "GDInstruction" "state") "platforms") "control_2" #[l_layer, (JV.str "Ladder")])
                break
            if jfall16 || JR.caseOf jsw16 #[(JV.str "PlatformBehavior::SimulateJumpKey")] then
                jfall16 := true
                let _ := (<- JR.call (<- JR.getField (<- JR.getInherited this "GDInstruction" "state") "platforms") "control_2" #[l_layer, (JV.str "Jump")])
                break
            if jfall16 || JR.caseOf jsw16 #[(JV.str "Tween::StopTween")] then
                jfall16 := true
                let _ := (<- JR.call (<- JR.getField (<- JR.getInherited this "GDInstruction" "state") "tweens") "stop_3" #[l_layer, (<- JR.call this "s_1" #[(JV.int 2)]), (<- JR.cor (<- JR.call (JV.str "yes") "equals_1" #[(<- JR.call this "p_1" #[(JV.int 3)])]) (do pure (<- JR.callStatic "Boolean" "parseBoolean_1" #[(<- JR.call this "p_1" #[(JV.int 3)])])))])
                break
            if jfall16 || JR.caseOf jsw16 #[(JV.str "Tween::TweenBehavior::AddObjectVariableTween3")] then
                jfall16 := true
                let _ := (<- JR.call (<- JR.getField (<- JR.getInherited this "GDInstruction" "state") "tweens") "startVariable_9" #[l_layer, (<- JR.call this "s_1" #[(JV.int 2)]), (<- JR.callInherited this "GDInstruction" "structurePath_1" #[(<- JR.call this "p_1" #[(JV.int 3)])]), (<- JR.getInherited this "GDInstruction" "variables"), (<- JR.call this "n_1" #[(JV.int 4)]), (<- JR.call this "s_1" #[(JV.int 5)]), (<- JR.call (<- JR.getInherited this "GDInstruction" "state") "sceneTime_0" #[]), (JR.toJ ((<- JR.mul (JV.double 1000.0) (<- JR.call this "n_1" #[(JV.int 6)])))), (<- JR.cor (<- JR.call (JV.str "yes") "equals_1" #[(<- JR.call this "p_1" #[(JV.int 7)])]) (do pure (<- JR.callStatic "Boolean" "parseBoolean_1" #[(<- JR.call this "p_1" #[(JV.int 7)])])))])
                break
            if jfall16 || JR.caseOf jsw16 #[(JV.str "Tween::TweenBehavior::AddObjectOpacityTween3")] then
                jfall16 := true
                let _ := (<- JR.call (<- JR.getField (<- JR.getInherited this "GDInstruction" "state") "tweens") "startOpacity_7" #[l_layer, (<- JR.call this "s_1" #[(JV.int 3)]), (<- JR.call this "n_1" #[(JV.int 4)]), (<- JR.call this "s_1" #[(JV.int 5)]), (<- JR.call (<- JR.getInherited this "GDInstruction" "state") "sceneTime_0" #[]), (JR.toJ ((<- JR.mul (JV.double 1000.0) (<- JR.call this "n_1" #[(JV.int 6)])))), (<- JR.cor (<- JR.call (JV.str "yes") "equals_1" #[(<- JR.call this "p_1" #[(JV.int 7)])]) (do pure (<- JR.callStatic "Boolean" "parseBoolean_1" #[(<- JR.call this "p_1" #[(JV.int 7)])])))])
                break
            if jfall16 || JR.caseOf jsw16 #[(JV.str "Tween::TweenBehavior::AddObjectOpacityTween2")] then
                jfall16 := true
                pure ()
            if jfall16 || JR.caseOf jsw16 #[(JV.str "Tween::AddObjectOpacityTween")] then
                jfall16 := true
                let _ := (<- JR.call (<- JR.getField (<- JR.getInherited this "GDInstruction" "state") "tweens") "startOpacity_7" #[l_layer, (<- JR.call this "s_1" #[(JV.int 2)]), (<- JR.call this "n_1" #[(JV.int 3)]), (<- JR.call this "s_1" #[(JV.int 4)]), (<- JR.call (<- JR.getInherited this "GDInstruction" "state") "sceneTime_0" #[]), (JR.toJ ((<- JR.mul (<- JR.call this "n_1" #[(JV.int 5)]) (JR.toD ((<- JR.cond (<- JR.call (<- JR.getField this "type") "endsWith_1" #[(JV.str "Tween2")]) (do pure (JV.int 1000)) (do pure (JV.int 1)))))))), (<- JR.cor (<- JR.cor (<- JR.call (JV.str "yes") "equals_1" #[(<- JR.call this "p_1" #[(JV.int 6)])]) (do pure (<- JR.call (JV.str "oui") "equals_1" #[(<- JR.call this "p_1" #[(JV.int 6)])]))) (do pure (<- JR.callStatic "Boolean" "parseBoolean_1" #[(<- JR.call this "p_1" #[(JV.int 6)])])))])
                break
            if jfall16 || JR.caseOf jsw16 #[(JV.str "Tween::TweenBehavior::AddObjectScaleTween2")] then
                jfall16 := true
                pure ()
            if jfall16 || JR.caseOf jsw16 #[(JV.str "Tween::AddObjectScaleTween")] then
                jfall16 := true
                let _ := (<- JR.call (<- JR.getField (<- JR.getInherited this "GDInstruction" "state") "tweens") "startScale_8" #[l_layer, (<- JR.call this "s_1" #[(JV.int 2)]), (<- JR.call this "n_1" #[(JV.int 3)]), (<- JR.call this "n_1" #[(JV.int 4)]), (<- JR.call this "s_1" #[(JV.int 5)]), (<- JR.call (<- JR.getInherited this "GDInstruction" "state") "sceneTime_0" #[]), (<- JR.callStatic "Math" "round_1" #[(<- JR.mul (<- JR.call this "n_1" #[(JV.int 6)]) (JR.toD ((<- JR.cond (<- JR.call (<- JR.getField this "type") "endsWith_1" #[(JV.str "Tween2")]) (do pure (JV.int 1000)) (do pure (JV.int 1))))))]), (<- JR.cor (<- JR.cor (<- JR.call (JV.str "yes") "equals_1" #[(<- JR.call this "p_1" #[(JV.int 7)])]) (do pure (<- JR.call (JV.str "oui") "equals_1" #[(<- JR.call this "p_1" #[(JV.int 7)])]))) (do pure (<- JR.callStatic "Boolean" "parseBoolean_1" #[(<- JR.call this "p_1" #[(JV.int 7)])])))])
                break
            if jfall16 || JR.caseOf jsw16 #[(JV.str "Tween::AddObjectAngleTween")] then
                jfall16 := true
                let _ := (<- JR.call (<- JR.getField (<- JR.getInherited this "GDInstruction" "state") "tweens") "startAngle_7" #[l_layer, (<- JR.call this "s_1" #[(JV.int 2)]), (<- JR.call this "n_1" #[(JV.int 3)]), (<- JR.call this "s_1" #[(JV.int 4)]), (<- JR.call (<- JR.getInherited this "GDInstruction" "state") "sceneTime_0" #[]), (JR.toJ (<- JR.call this "n_1" #[(JV.int 5)])), (<- JR.cor (<- JR.call (JV.str "yes") "equals_1" #[(<- JR.call this "p_1" #[(JV.int 6)])]) (do pure (<- JR.call (JV.str "oui") "equals_1" #[(<- JR.call this "p_1" #[(JV.int 6)])])))])
                break
            if jfall16 || JR.caseOf jsw16 #[(JV.str "Tween::TweenBehavior::AddObjectPositionTween2")] then
                jfall16 := true
                pure ()
            if jfall16 || JR.caseOf jsw16 #[(JV.str "Tween::AddObjectPositionTween")] then
                jfall16 := true
                let _ := (<- JR.call (<- JR.getField (<- JR.getInherited this "GDInstruction" "state") "tweens") "startPosition_8" #[l_layer, (<- JR.call this "s_1" #[(JV.int 2)]), (<- JR.call this "n_1" #[(JV.int 3)]), (<- JR.call this "n_1" #[(JV.int 4)]), (<- JR.call this "s_1" #[(JV.int 5)]), (<- JR.call (<- JR.getInherited this "GDInstruction" "state") "sceneTime_0" #[]), (JR.toJ ((<- JR.mul (<- JR.call this "n_1" #[(JV.int 6)]) (JR.toD ((<- JR.cond (<- JR.call (<- JR.getField this "type") "endsWith_1" #[(JV.str "Tween2")]) (do pure (JV.int 1000)) (do pure (JV.int 1)))))))), (<- JR.cor (<- JR.call (JV.str "yes") "equals_1" #[(<- JR.call this "p_1" #[(JV.int 7)])]) (do pure (<- JR.call (JV.str "oui") "equals_1" #[(<- JR.call this "p_1" #[(JV.int 7)])])))])
                break
            if jfall16 || JR.caseOf jsw16 #[(JV.str "Tween::TweenBehavior::AddObjectPositionXTween2")] then
                jfall16 := true
                pure ()
            if jfall16 || JR.caseOf jsw16 #[(JV.str "Tween::TweenBehavior::AddObjectPositionYTween2")] then
                jfall16 := true
                let _ := (<- JR.call (<- JR.getField (<- JR.getInherited this "GDInstruction" "state") "tweens") "start_8" #[l_layer, (<- JR.call this "s_1" #[(JV.int 2)]), (<- JR.call (<- JR.getField this "type") "endsWith_1" #[(JV.str "XTween2")]), (<- JR.call this "n_1" #[(JV.int 3)]), (<- JR.call this "s_1" #[(JV.int 4)]), (<- JR.call (<- JR.getInherited this "GDInstruction" "state") "sceneTime_0" #[]), (JR.toJ ((<- JR.mul (<- JR.call this "n_1" #[(JV.int 5)]) (JV.double 1000.0)))), (<- JR.cor (<- JR.cor (<- JR.call (JV.str "yes") "equals_1" #[(<- JR.call this "p_1" #[(JV.int 6)])]) (do pure (<- JR.call (JV.str "oui") "equals_1" #[(<- JR.call this "p_1" #[(JV.int 6)])]))) (do pure (<- JR.callStatic "Boolean" "parseBoolean_1" #[(<- JR.call this "p_1" #[(JV.int 6)])])))])
                break
            if jfall16 || JR.caseOf jsw16 #[(JV.str "Tween::AddObjectPositionXTween")] then
                jfall16 := true
                pure ()
            if jfall16 || JR.caseOf jsw16 #[(JV.str "Tween::AddObjectPositionYTween")] then
                jfall16 := true
                let _ := (<- JR.call (<- JR.getField (<- JR.getInherited this "GDInstruction" "state") "tweens") "start_8" #[l_layer, (<- JR.call this "s_1" #[(JV.int 2)]), (<- JR.call (<- JR.getField this "type") "endsWith_1" #[(JV.str "XTween")]), (<- JR.call this "n_1" #[(JV.int 3)]), (<- JR.call this "s_1" #[(JV.int 4)]), (<- JR.call (<- JR.getInherited this "GDInstruction" "state") "sceneTime_0" #[]), (JR.toJ (<- JR.call this "n_1" #[(JV.int 5)])), (<- JR.cor (<- JR.call (JV.str "yes") "equals_1" #[(<- JR.call this "p_1" #[(JV.int 6)])]) (do pure (<- JR.call (JV.str "oui") "equals_1" #[(<- JR.call this "p_1" #[(JV.int 6)])])))])
                break
            if jfall16 || JR.caseOf jsw16 #[(JV.str "SetCenter")] then
                jfall16 := true
                pure ()
            if jfall16 || JR.caseOf jsw16 #[(JV.str "SetCenterX")] then
                jfall16 := true
                pure ()
            if jfall16 || JR.caseOf jsw16 #[(JV.str "SetCenterY")] then
                jfall16 := true
                l_x := (JR.asI (<- JR.cond (<- JR.call (<- JR.getField this "type") "equals_1" #[(JV.str "SetCenterY")]) (do pure (<- JR.call l_layer "getXP_0" #[])) (do pure (<- JR.call this "centerPosition_3" #[(<- JR.call l_layer "getXP_0" #[]), (<- JR.getField (<- JR.getField l_layer "gdObject") "width"), (JV.int 1)]))))
                l_y := (JR.asI (<- JR.cond (<- JR.call (<- JR.getField this "type") "equals_1" #[(JV.str "SetCenterX")]) (do pure (<- JR.call l_layer "getYP_0" #[])) (do pure (<- JR.call this "centerPosition_3" #[(<- JR.call l_layer "getYP_0" #[]), (<- JR.getField (<- JR.getField l_layer "gdObject") "height"), (<- JR.cond (<- JR.call (<- JR.getField this "type") "equals_1" #[(JV.str "SetCenter")]) (do pure (JV.int 3)) (do pure (JV.int 1)))]))))
                let _ := (<- JR.call l_layer "setPosition_3" #[l_x, l_y, (<- JR.call l_layer "getZP_0" #[])])
                let _ := (<- JR.call l_layer "updateGDObject_1" #[(JV.int 0)])
                break
            if jfall16 || JR.caseOf jsw16 #[(JV.str "PlatformBehavior::MaxSpeed")] then
                jfall16 := true
                let _ := (<- JR.call (<- JR.getField (<- JR.getInherited this "GDInstruction" "state") "platforms") "setMaximumSpeed_2" #[l_layer, (<- JR.call this "speedValue_2" #[(<- JR.call (<- JR.getField (<- JR.getInherited this "GDInstruction" "state") "platforms") "maximumSpeed_1" #[l_layer]), (JV.int 2)])])
                break
            if jfall16 || JR.caseOf jsw16 #[(JV.str "SpineObject::SpineObject::SetAnimation")] then
                jfall16 := true
                l_duration := (JR.asF (JR.toF (<- JR.call this "adjusted_2" #[(<- JR.getField (<- JR.getField l_layer "gdObject") "animationMixingDuration"), (JV.int 1)])))
                if JR.truth (<- JR.callStatic "Float" "isFinite_1" #[l_duration]) then
                    JR.setField (<- JR.getField l_layer "gdObject") "animationMixingDuration" (JR.asF (<- JR.callStatic "Math" "max_2" #[(JV.float 0.0), l_duration]))
                    pure ()
                break
            if jfall16 || JR.caseOf jsw16 #[(JV.str "ChangeAnimationSpeedScale")] then
                jfall16 := true
                pure ()
            if jfall16 || JR.caseOf jsw16 #[(JV.str "AnimatableCapability::AnimatableBehavior::SetSpeedScale")] then
                jfall16 := true
                JR.setField (<- JR.getField l_layer "gdObject") "timeScale" (JR.toF (<- JR.call this "speedValue_2" #[(<- JR.getField (<- JR.getField l_layer "gdObject") "timeScale"), (<- JR.cond (<- JR.call (JV.str "ChangeAnimationSpeedScale") "equals_1" #[(<- JR.getField this "type")]) (do pure (JV.int 1)) (do pure (JV.int 2)))]))
                break
            if jfall16 || JR.caseOf jsw16 #[(JV.str "Show")] then
                jfall16 := true
                pure ()
            if jfall16 || JR.caseOf jsw16 #[(JV.str "Hide")] then
                jfall16 := true
                let _ := (<- JR.call l_layer "setVisible_1" #[(<- JR.call (<- JR.getField this "type") "equals_1" #[(JV.str "Show")])])
                break
            if jfall16 || JR.caseOf jsw16 #[(JV.str "PauseAnimation")] then
                jfall16 := true
                pure ()
            if jfall16 || JR.caseOf jsw16 #[(JV.str "AnimatableCapability::AnimatableBehavior::PauseAnimation")] then
                jfall16 := true
                let _ := (<- JR.call l_layer "pauseAnimation_0" #[])
                break
            if jfall16 || JR.caseOf jsw16 #[(JV.str "PlayAnimation")] then
                jfall16 := true
                pure ()
            if jfall16 || JR.caseOf jsw16 #[(JV.str "AnimatableCapability::AnimatableBehavior::PlayAnimation")] then
                jfall16 := true
                JR.setField l_layer "animationPaused" (JV.bool false)
                break
            if jfall16 || JR.caseOf jsw16 #[(JV.str "ChangeSprite")] then
                jfall16 := true
                let _ := (<- JR.call l_layer "changeFrame_1" #[(JR.toI (<- JR.call this "n_1" #[(JV.int 2)]))])
                break
            if jfall16 || JR.caseOf jsw16 #[(JV.str "ChangeAnimation")] then
                jfall16 := true
                pure ()
            if jfall16 || JR.caseOf jsw16 #[(JV.str "AnimatableCapability::AnimatableBehavior::SetIndex")] then
                jfall16 := true
                l_animationOperand := (JR.asI (<- JR.cond (<- JR.call (JV.str "ChangeAnimation") "equals_1" #[(<- JR.getField this "type")]) (do pure (JV.int 2)) (do pure (JV.int 3))))
                if JR.truth (<- JR.cand (<- JR.call (JV.str "=") "equals_1" #[(<- JR.call this "p_1" #[(<- JR.sub l_animationOperand (JV.int 1))])]) (do pure (<- JR.call (<- JR.call this "p_1" #[l_animationOperand]) "startsWith_1" #[(JV.str "\"")]))) then
                    if JR.truth (<- JR.call (<- JR.getField l_layer "gdObject") "setAnimation_1" #[(<- JR.call (<- JR.getField l_layer "gdObject") "getAnimation_1" #[(<- JR.call this "s_1" #[l_animationOperand])])]) then
                        let _ := (<- JR.call l_layer "resetAnimation_0" #[])
                        pure ()
                    break
                l_oldAnimation := (JR.asI (<- JR.getField (<- JR.getField l_layer "gdObject") "animation"))
                l_change := (JR.asI (JR.toI (<- JR.call this "n_1" #[l_animationOperand])))
                l_nextAnimation := (JR.asI (JV.int 0))
                let jsw17 : JV := (<- JR.call this "p_1" #[(<- JR.sub l_animationOperand (JV.int 1))])
                let mut jfall17 := false
                repeat
                    if jfall17 || JR.caseOf jsw17 #[(JV.str "+")] then
                        jfall17 := true
                        l_nextAnimation := (JR.asI (<- JR.add l_oldAnimation l_change))
                        break
                    if jfall17 || JR.caseOf jsw17 #[(JV.str "-")] then
                        jfall17 := true
                        l_nextAnimation := (JR.asI (<- JR.sub l_oldAnimation l_change))
                        break
                    if jfall17 || JR.caseOf jsw17 #[(JV.str "*")] then
                        jfall17 := true
                        l_nextAnimation := (JR.asI (<- JR.mul l_oldAnimation l_change))
                        break
                    if jfall17 || JR.caseOf jsw17 #[(JV.str "/")] then
                        jfall17 := true
                        if JR.truth (<- JR.eq l_change (JV.int 0)) then
                            return JV.null
                        l_nextAnimation := (JR.asI (<- JR.div l_oldAnimation l_change))
                        break
                    if jfall17 || !(JR.caseOf jsw17 #[(JV.str "+"), (JV.str "-"), (JV.str "*"), (JV.str "/")]) then
                        jfall17 := true
                        l_nextAnimation := (JR.asI l_change)
                        pure ()
                    break
                if JR.truth (<- JR.call (<- JR.getField l_layer "gdObject") "setAnimationByIndex_1" #[l_nextAnimation]) then
                    let _ := (<- JR.call l_layer "resetAnimation_0" #[])
                    pure ()
                break
            if jfall16 || JR.caseOf jsw16 #[(JV.str "AnimatableCapability::AnimatableBehavior::SetName")] then
                jfall16 := true
                pure ()
            if jfall16 || JR.caseOf jsw16 #[(JV.str "SetAnimationName")] then
                jfall16 := true
                l_nameIndex := (JR.asI (<- JR.cond (<- JR.call (<- JR.getField this "type") "equals_1" #[(JV.str "SetAnimationName")]) (do pure (JV.int 1)) (do pure (JV.int 3))))
                if JR.truth (<- JR.call (<- JR.getField l_layer "gdObject") "setAnimation_1" #[(<- JR.call (<- JR.getField l_layer "gdObject") "getAnimation_1" #[(<- JR.call this "s_1" #[l_nameIndex])])]) then
                    let _ := (<- JR.call l_layer "resetAnimation_0" #[])
                    pure ()
                break
            if jfall16 || JR.caseOf jsw16 #[(JV.str "TextContainerCapability::TextContainerBehavior::SetValue")] then
                jfall16 := true
                let _ := (<- JR.call l_layer "setText_1" #[(<- JR.call this "s_1" #[(JV.int 3)])])
                break
            if jfall16 || JR.caseOf jsw16 #[(JV.str "TextInput::TextInputObject::SetText")] then
                jfall16 := true
                pure ()
            if jfall16 || JR.caseOf jsw16 #[(JV.str "TextObject::String")] then
                jfall16 := true
                let _ := (<- JR.call l_layer "setText_1" #[(<- JR.cond (<- JR.call (JV.str "+") "equals_1" #[(<- JR.call this "p_1" #[(JV.int 1)])]) (do pure (<- JR.concat (<- JR.call l_layer "Text_0" #[]) (<- JR.call this "s_1" #[(JV.int 2)]))) (do pure (<- JR.call this "s_1" #[(JV.int 2)])))])
                break
            if jfall16 || JR.caseOf jsw16 #[(JV.str "PlatformBehavior::JumpSpeed")] then
                jfall16 := true
                let _ := (<- JR.call (<- JR.getField (<- JR.getInherited this "GDInstruction" "state") "platforms") "jumpSpeed_2" #[l_layer, (<- JR.call this "adjusted_2" #[(<- JR.call (<- JR.getField (<- JR.getInherited this "GDInstruction" "state") "platforms") "jumpSpeed_1" #[l_layer]), (JV.int 2)])])
                break
            if jfall16 || JR.caseOf jsw16 #[(JV.str "PlatformBehavior::Gravity")] then
                jfall16 := true
                let _ := (<- JR.call (<- JR.getField (<- JR.getInherited this "GDInstruction" "state") "platforms") "gravity_2" #[l_layer, (<- JR.call this "adjusted_2" #[(<- JR.call (<- JR.getField (<- JR.getInherited this "GDInstruction" "state") "platforms") "gravity_1" #[l_layer]), (JV.int 2)])])
                break
            if jfall16 || JR.caseOf jsw16 #[(JV.str "PlatformBehavior::MaxFallingSpeed")] then
                jfall16 := true
                let _ := (<- JR.call (<- JR.getField (<- JR.getInherited this "GDInstruction" "state") "platforms") "maxFall_2" #[l_layer, (<- JR.call this "adjusted_2" #[(<- JR.call (<- JR.getField (<- JR.getInherited this "GDInstruction" "state") "platforms") "maxFall_1" #[l_layer]), (JV.int 2)])])
                break
            if jfall16 || JR.caseOf jsw16 #[(JV.str "PlatformBehavior::JumpSustainTime")] then
                jfall16 := true
                let _ := (<- JR.call (<- JR.getField (<- JR.getInherited this "GDInstruction" "state") "platforms") "sustain_2" #[l_layer, (<- JR.call this "adjusted_2" #[(<- JR.call (<- JR.getField (<- JR.getInherited this "GDInstruction" "state") "platforms") "sustain_1" #[l_layer]), (JV.int 2)])])
                break
            if jfall16 || JR.caseOf jsw16 #[(JV.str "PlatformerTrajectory::PlatformerEvaluator::SetJumpHeight")] then
                jfall16 := true
                let _ := (<- JR.call (<- JR.getField (<- JR.getInherited this "GDInstruction" "state") "platforms") "jumpHeight_2" #[l_layer, (<- JR.call this "n_1" #[(JV.int 2)])])
                break
            if jfall16 || JR.caseOf jsw16 #[(JV.str "PlatformerTrajectory::PlatformerEvaluator::DrawJump")] then
                jfall16 := true
                if true then
                    let mut l_jumpPainters : JV := (<- JR.new "ArrayList" #[])
                    let _ := (<- JR.callInherited this "GDInstruction" "collect_2" #[(<- JR.call this "p_1" #[(JV.int 2)]), l_jumpPainters])
                    for jeach96 in (<- JR.elements l_jumpPainters) do
                        let mut l_jumpPainter : JV := jeach96
                        if JR.truth (<- JR.instanceOf (<- JR.getField l_jumpPainter "primitiveDrawing") "GDPrimitiveDrawing") then
                            let _ := (<- JR.call (<- JR.getField (<- JR.getInherited this "GDInstruction" "state") "platforms") "drawJump_2" #[l_layer, (<- JR.getField l_jumpPainter "primitiveDrawing")])
                            pure ()
                        pure ()
                    break
                pure ()
            if jfall16 || JR.caseOf jsw16 #[(JV.str "PrimitiveDrawing::Drawer::ClearShapes")] then
                jfall16 := true
                if JR.truth (<- JR.instanceOf (<- JR.getField l_layer "primitiveDrawing") "GDPrimitiveDrawing") then
                    let _ := (<- JR.call ((<- JR.getField l_layer "primitiveDrawing")) "clearShapes_0" #[])
                    pure ()
                break
            if jfall16 || JR.caseOf jsw16 #[(JV.str "PlatformBehavior::SetCanJump")] then
                jfall16 := true
                let _ := (<- JR.call (<- JR.getField (<- JR.getInherited this "GDInstruction" "state") "platforms") "allowJump_1" #[l_layer])
                break
            if jfall16 || JR.caseOf jsw16 #[(JV.str "PlatformBehavior::SimulateControl")] then
                jfall16 := true
                let _ := (<- JR.call (<- JR.getField (<- JR.getInherited this "GDInstruction" "state") "platforms") "control_2" #[l_layer, (<- JR.call this "s_1" #[(JV.int 2)])])
                break
            if jfall16 || JR.caseOf jsw16 #[(JV.str "ChangeLayer")] then
                jfall16 := true
                if true then
                    let mut l_destination : JV := (<- JR.call this "s_1" #[(JV.int 1)])
                    let mut l_anyType : JV := (<- JR.getField l_layer "gdObject")
                    if JR.truth (<- JR.call l_destination "equals_1" #[(<- JR.getField l_anyType "gdLayerName")]) then
                        break
                    let mut l_offset : JV := (JR.asI (<- JR.call (<- JR.getInherited this "GDInstruction" "state") "layerDepthOffset_1" #[l_destination]))
                    JR.setField l_anyType "gdLayerName" l_destination
                    if JR.truth (<- JR.cor (<- JR.gt l_offset (JV.int 200)) (do pure (<- JR.gt (<- JR.getField l_anyType "placementDepthBase") (JV.int 200)))) then
                        let mut l_logical : JV := (JR.asI (<- JR.sub (<- JR.getField l_anyType "zOrder") (<- JR.getField l_anyType "placementDepthBase")))
                        JR.setField l_anyType "placementDepthBase" (JR.asI l_offset)
                        JR.setField l_anyType "zOrder" (JR.asI (<- JR.add l_logical l_offset))
                        if JR.truth (<- JR.ne (<- JR.call l_layer "getZP_0" #[]) (<- JR.getField l_anyType "zOrder")) then
                            let _ := (<- JR.call l_layer "setPosition_3" #[(<- JR.call l_layer "getXP_0" #[]), (<- JR.call l_layer "getYP_0" #[]), (<- JR.getField l_anyType "zOrder")])
                            let _ := (<- JR.call (<- JR.getInherited this "GDInstruction" "state") "updateDepth_1" #[l_layer])
                            pure ()
                        pure ()
                    break
                pure ()
            if jfall16 || JR.caseOf jsw16 #[(JV.str "SetXY")] then
                jfall16 := true
                pure ()
            if jfall16 || JR.caseOf jsw16 #[(JV.str "MettreXY")] then
                jfall16 := true
                if JR.truth (<- JR.cand (<- JR.call (JV.str "+") "equals_1" #[(<- JR.call this "p_1" #[(JV.int 1)])]) (do pure (<- JR.call (JV.str "+") "equals_1" #[(<- JR.call this "p_1" #[(JV.int 3)])]))) then
                    let _ := (<- JR.call (<- JR.getField (<- JR.getInherited this "GDInstruction" "state") "eventForces") "moveBy_4" #[l_layer, (<- JR.call this "n_1" #[(JV.int 2)]), (<- JR.call this "n_1" #[(JV.int 4)]), (<- JR.getField (<- JR.getField (<- JR.getInherited this "GDInstruction" "util") "globalsGameTickTimeDelayHelper") "timeDelta")])
                    break
                l_nextX := (JR.asI (JR.toI ((<- JR.mul (<- JR.call this "n_1" #[(JV.int 2)]) (JR.toD ((<- JR.cond (<- JR.call (JV.str "*") "equals_1" #[(<- JR.call this "p_1" #[(JV.int 1)])]) (do pure (<- JR.call (<- JR.getField l_layer "gdObject") "X_0" #[])) (do pure (JV.int 1)))))))))
                l_nextY := (JR.asI (JR.toI ((<- JR.mul (<- JR.call this "n_1" #[(JV.int 4)]) (JR.toD ((<- JR.cond (<- JR.call (JV.str "*") "equals_1" #[(<- JR.call this "p_1" #[(JV.int 3)])]) (do pure (<- JR.call (<- JR.getField l_layer "gdObject") "Y_0" #[])) (do pure (JV.int 1)))))))))
                let _ := (<- JR.call (<- JR.getField l_layer "gdObject") "setX_1" #[l_nextX])
                let _ := (<- JR.call (<- JR.getField l_layer "gdObject") "setY_1" #[l_nextY])
                let _ := (<- JR.call l_layer "updatePosition_0" #[])
                break
            if jfall16 || JR.caseOf jsw16 #[(JV.str "SetX")] then
                jfall16 := true
                pure ()
            if jfall16 || JR.caseOf jsw16 #[(JV.str "SetY")] then
                jfall16 := true
                pure ()
            if jfall16 || JR.caseOf jsw16 #[(JV.str "MettreX")] then
                jfall16 := true
                pure ()
            if jfall16 || JR.caseOf jsw16 #[(JV.str "MettreY")] then
                jfall16 := true
                l_horizontal := (<- JR.cor (<- JR.call (<- JR.getField this "type") "equals_1" #[(JV.str "MettreX")]) (do pure (<- JR.call (<- JR.getField this "type") "equals_1" #[(JV.str "SetX")])))
                l_current := (JR.asI (<- JR.cond l_horizontal (do pure (<- JR.call (<- JR.getField l_layer "gdObject") "X_0" #[])) (do pure (<- JR.call (<- JR.getField l_layer "gdObject") "Y_0" #[]))))
                l_operand := (JR.asD (<- JR.call this "n_1" #[(JV.int 2)]))
                l_result := (JR.asI (JV.int 0))
                let jsw18 : JV := (<- JR.call this "p_1" #[(JV.int 1)])
                let mut jfall18 := false
                repeat
                    if jfall18 || JR.caseOf jsw18 #[(JV.str "=")] then
                        jfall18 := true
                        pure ()
                    if jfall18 || JR.caseOf jsw18 #[(JV.str "")] then
                        jfall18 := true
                        l_result := (JR.asI (JR.toI l_operand))
                        break
                    if jfall18 || JR.caseOf jsw18 #[(JV.str "+")] then
                        jfall18 := true
                        l_result := (JR.asI (JR.toI ((<- JR.add (JR.toD l_current) l_operand))))
                        break
                    if jfall18 || JR.caseOf jsw18 #[(JV.str "-")] then
                        jfall18 := true
                        l_result := (JR.asI (JR.toI ((<- JR.sub (JR.toD l_current) l_operand))))
                        break
                    if jfall18 || JR.caseOf jsw18 #[(JV.str "*")] then
                        jfall18 := true
                        l_result := (JR.asI (JR.toI ((<- JR.mul (JR.toD l_current) l_operand))))
                        break
                    if jfall18 || JR.caseOf jsw18 #[(JV.str "/")] then
                        jfall18 := true
                        if JR.truth (<- JR.eq l_operand (JV.double 0.0)) then
                            return JV.null
                        l_result := (JR.asI (JR.toI ((<- JR.div (JR.toD l_current) l_operand))))
                        break
                    if jfall18 || !(JR.caseOf jsw18 #[(JV.str "="), (JV.str ""), (JV.str "+"), (JV.str "-"), (JV.str "*"), (JV.str "/")]) then
                        jfall18 := true
                        throw (<- JR.new "IllegalArgumentException" #[(<- JR.call this "p_1" #[(JV.int 1)])])
                    break
                if JR.truth l_horizontal then
                    let _ := (<- JR.call (<- JR.getField l_layer "gdObject") "setX_1" #[l_result])
                    pure ()
                else
                    let _ := (<- JR.call (<- JR.getField l_layer "gdObject") "setY_1" #[l_result])
                    pure ()
                let _ := (<- JR.call l_layer "updatePosition_0" #[])
                break
            if jfall16 || JR.caseOf jsw16 #[(JV.str "VideoAction::Play")] then
                jfall16 := true
                let _ := (<- JR.call (<- JR.getField (<- JR.getField l_layer "gdObject") "video") "play_0" #[])
                break
            if jfall16 || JR.caseOf jsw16 #[(JV.str "VideoAction::Pause")] then
                jfall16 := true
                let _ := (<- JR.call (<- JR.getField (<- JR.getField l_layer "gdObject") "video") "pause_0" #[])
                break
            if jfall16 || JR.caseOf jsw16 #[(JV.str "VideoAction::Mute")] then
                jfall16 := true
                let _ := (<- JR.call (<- JR.getField (<- JR.getField l_layer "gdObject") "video") "mute_1" #[(<- JR.cor (<- JR.call (JV.str "yes") "equalsIgnoreCase_1" #[(<- JR.call this "p_1" #[(JV.int 1)])]) (do pure (<- JR.call (JV.str "true") "equalsIgnoreCase_1" #[(<- JR.call this "p_1" #[(JV.int 1)])])))])
                break
            if jfall16 || JR.caseOf jsw16 #[(JV.str "VideoAction::Loop")] then
                jfall16 := true
                let _ := (<- JR.call (<- JR.getField (<- JR.getField l_layer "gdObject") "video") "loop_1" #[(<- JR.cor (<- JR.call (JV.str "yes") "equalsIgnoreCase_1" #[(<- JR.call this "p_1" #[(JV.int 1)])]) (do pure (<- JR.call (JV.str "true") "equalsIgnoreCase_1" #[(<- JR.call this "p_1" #[(JV.int 1)])])))])
                break
            if jfall16 || JR.caseOf jsw16 #[(JV.str "VideoAction::SetVolume")] then
                jfall16 := true
                let _ := (<- JR.call (<- JR.getField (<- JR.getField l_layer "gdObject") "video") "volume_1" #[(<- JR.call this "adjusted_2" #[(<- JR.call (<- JR.getField (<- JR.getField l_layer "gdObject") "video") "volume_0" #[]), (JV.int 1)])])
                break
            if jfall16 || JR.caseOf jsw16 #[(JV.str "VideoAction::SetTime")] then
                jfall16 := true
                let _ := (<- JR.call (<- JR.getField (<- JR.getField l_layer "gdObject") "video") "seek_1" #[(<- JR.call this "adjusted_2" #[(<- JR.call (<- JR.getField (<- JR.getField l_layer "gdObject") "video") "time_0" #[]), (JV.int 1)])])
                break
            if jfall16 || JR.caseOf jsw16 #[(JV.str "ModVarObjet")] then
                jfall16 := true
                pure ()
            if jfall16 || JR.caseOf jsw16 #[(JV.str "SetNumberObjectVariable")] then
                jfall16 := true
                l_field := (<- JR.cond (<- JR.call (<- JR.call this "p_1" #[(JV.int 1)]) "contains_1" #[(JV.str "[")]) (do pure (<- JR.callInherited this "GDInstruction" "structurePath_1" #[(<- JR.call this "p_1" #[(JV.int 1)])])) (do pure (<- JR.call this "p_1" #[(JV.int 1)])))
                l_number := (JR.asD (<- JR.call this "n_1" #[(JV.int 3)]))
                l_priorNumber := (JR.asD (<- JR.cond (<- JR.cor (<- JR.call (JV.str "=") "equals_1" #[(<- JR.call this "p_1" #[(JV.int 2)])]) (do pure (JR.not (<- JR.call (<- JR.getInherited this "GDInstruction" "variables") "has_2" #[(<- JR.getField l_layer "gdObject"), l_field])))) (do pure (JV.int 0)) (do pure (<- JR.call ((<- JR.call (<- JR.getInherited this "GDInstruction" "variables") "get_2" #[(<- JR.getField l_layer "gdObject"), l_field])) "doubleValue_0" #[]))))
                l_updated := (JR.asD (JV.double 0.0))
                let jsw19 : JV := (<- JR.call this "p_1" #[(JV.int 2)])
                let mut jfall19 := false
                repeat
                    if jfall19 || JR.caseOf jsw19 #[(JV.str "+")] then
                        jfall19 := true
                        l_updated := (JR.asD (<- JR.add l_priorNumber l_number))
                        break
                    if jfall19 || JR.caseOf jsw19 #[(JV.str "-")] then
                        jfall19 := true
                        l_updated := (JR.asD (<- JR.sub l_priorNumber l_number))
                        break
                    if jfall19 || JR.caseOf jsw19 #[(JV.str "*")] then
                        jfall19 := true
                        l_updated := (JR.asD (<- JR.mul l_priorNumber l_number))
                        break
                    if jfall19 || JR.caseOf jsw19 #[(JV.str "/")] then
                        jfall19 := true
                        if JR.truth (<- JR.eq l_number (JV.double 0.0)) then
                            return JV.null
                        l_updated := (JR.asD (<- JR.div l_priorNumber l_number))
                        break
                    if jfall19 || !(JR.caseOf jsw19 #[(JV.str "+"), (JV.str "-"), (JV.str "*"), (JV.str "/")]) then
                        jfall19 := true
                        l_updated := (JR.asD l_number)
                        pure ()
                    break
                let _ := (<- JR.call (<- JR.getInherited this "GDInstruction" "variables") "set_3" #[(<- JR.getField l_layer "gdObject"), l_field, l_updated])
                break
            if jfall16 || JR.caseOf jsw16 #[(JV.str "Bounce::Bounce::BounceOff")] then
                jfall16 := true
                pure ()
            if jfall16 || JR.caseOf jsw16 #[(JV.str "Bounce::Bounce::BounceOffHorizontally")] then
                jfall16 := true
                pure ()
            if jfall16 || JR.caseOf jsw16 #[(JV.str "Bounce::Bounce::BounceOffVertically")] then
                jfall16 := true
                let _ := (<- JR.call this "bounce_1" #[l_layer])
                break
            if jfall16 || JR.caseOf jsw16 #[(JV.str "PanelSpriteContinuousBar::PanelSpriteContinuousBar::SetMaxValue")] then
                jfall16 := true
                let _ := (<- JR.call (<- JR.call l_layer "control_0" #[]) "setMaximum_1" #[(<- JR.call this "adjusted_2" #[(<- JR.call (<- JR.call l_layer "control_0" #[]) "maximum_0" #[]), (JV.int 1)])])
                break
            if jfall16 || JR.caseOf jsw16 #[(JV.str "PanelSpriteContinuousBar::PanelSpriteContinuousBar::SetValue")] then
                jfall16 := true
                if JR.truth (<- JR.call (<- JR.getField l_layer "viewControl") "isMeter_0" #[]) then
                    let _ := (<- JR.call (<- JR.call l_layer "control_0" #[]) "setValue_1" #[(<- JR.call this "adjusted_2" #[(<- JR.call (<- JR.call l_layer "control_0" #[]) "value_0" #[]), (JV.int 1)])])
                    break
                let _ := (<- JR.call l_layer "setBarValue_1" #[(<- JR.call this "adjusted_2" #[(<- JR.call l_layer "barValue_0" #[]), (JV.int 1)])])
                break
            if jfall16 || JR.caseOf jsw16 #[(JV.str "ResourceBar::ResourceBar::SetValue")] then
                jfall16 := true
                let _ := (<- JR.call l_layer "setBarValue_1" #[(<- JR.call this "adjusted_2" #[(<- JR.call l_layer "barValue_0" #[]), (JV.int 1)])])
                break
            if jfall16 || JR.caseOf jsw16 #[(JV.str "AbilityBar::AbilityBar::AddAbility")] then
                jfall16 := true
                let _ := (<- JR.call (<- JR.getField l_layer "abilities") "add_6" #[(<- JR.call this "s_1" #[(JV.int 1)]), (<- JR.call this "s_1" #[(JV.int 2)]), (<- JR.call this "s_1" #[(JV.int 3)]), (<- JR.call this "s_1" #[(JV.int 4)]), (<- JR.call this "n_1" #[(JV.int 5)]), (JR.toI (<- JR.call this "n_1" #[(JV.int 6)]))])
                break
            if jfall16 || JR.caseOf jsw16 #[(JV.str "AbilityBar::AbilityBar::SetLocked")] then
                jfall16 := true
                let _ := (<- JR.call (<- JR.getField l_layer "abilities") "lock_2" #[(<- JR.call this "s_1" #[(JV.int 1)]), (<- JR.cor (<- JR.cor (<- JR.call (JV.str "yes") "equals_1" #[(<- JR.call this "p_1" #[(JV.int 2)])]) (do pure (<- JR.call (JV.str "oui") "equals_1" #[(<- JR.call this "p_1" #[(JV.int 2)])]))) (do pure (<- JR.callStatic "Boolean" "parseBoolean_1" #[(<- JR.call this "p_1" #[(JV.int 2)])])))])
                break
            if jfall16 || JR.caseOf jsw16 #[(JV.str "AbilityBar::AbilityBar::SetHighlighted")] then
                jfall16 := true
                let _ := (<- JR.call (<- JR.getField l_layer "abilities") "highlight_2" #[(<- JR.call this "s_1" #[(JV.int 1)]), (<- JR.cor (<- JR.cor (<- JR.call (JV.str "yes") "equals_1" #[(<- JR.call this "p_1" #[(JV.int 2)])]) (do pure (<- JR.call (JV.str "oui") "equals_1" #[(<- JR.call this "p_1" #[(JV.int 2)])]))) (do pure (<- JR.callStatic "Boolean" "parseBoolean_1" #[(<- JR.call this "p_1" #[(JV.int 2)])])))])
                break
            if jfall16 || JR.caseOf jsw16 #[(JV.str "AbilityBar::AbilityBar::ResetAllCooldowns")] then
                jfall16 := true
                let _ := (<- JR.call (<- JR.getField l_layer "abilities") "reset_0" #[])
                break
            if jfall16 || JR.caseOf jsw16 #[(JV.str "ScoreCounter::ScoreCounter::SetScore")] then
                jfall16 := true
                let _ := (<- JR.call l_layer "setScore_1" #[(<- JR.call this "adjusted_2" #[(<- JR.call l_layer "score_0" #[]), (JV.int 1)])])
                break
            if jfall16 || JR.caseOf jsw16 #[(JV.str "PanelSpriteButton::PanelSpriteButton::SetLabelText")] then
                jfall16 := true
                if JR.truth (<- JR.call (<- JR.getField l_layer "gdObject") "setAnimation_1" #[(<- JR.call (<- JR.getField l_layer "gdObject") "getAnimation_1" #[(<- JR.call this "s_1" #[(JV.int 1)])])]) then
                    let _ := (<- JR.call l_layer "resetAnimation_0" #[])
                    pure ()
                break
            if jfall16 || JR.caseOf jsw16 #[(JV.str "TextObject::Text::SetFontSize")] then
                jfall16 := true
                JR.setField (<- JR.call l_layer "textStyle_0" #[]) "fontPixels" (JR.asD (<- JR.call this "adjusted_2" #[(<- JR.getField (<- JR.call l_layer "textStyle_0" #[]) "fontPixels"), (JV.int 1)]))
                let _ := (<- JR.call (<- JR.call l_layer "textStyle_0" #[]) "refreshDimensions_0" #[])
                break
            if jfall16 || JR.caseOf jsw16 #[(JV.str "TextObject::Scale")] then
                jfall16 := true
                JR.setField (<- JR.call l_layer "textStyle_0" #[]) "fontScale" (JR.asD (<- JR.callStatic "Math" "abs_1" #[(<- JR.call this "adjusted_2" #[(<- JR.getField (<- JR.call l_layer "textStyle_0" #[]) "fontScale"), (JV.int 1)])]))
                let _ := (<- JR.call (<- JR.call l_layer "textStyle_0" #[]) "refreshDimensions_0" #[])
                break
            if jfall16 || JR.caseOf jsw16 #[(JV.str "TextObject::WrappingWidth")] then
                jfall16 := true
                JR.setField (<- JR.call l_layer "textStyle_0" #[]) "naturalWrap" (JR.asD (<- JR.call this "adjusted_2" #[(<- JR.getField (<- JR.call l_layer "textStyle_0" #[]) "naturalWrap"), (JV.int 1)]))
                let _ := (<- JR.call (<- JR.call l_layer "textStyle_0" #[]) "refreshDimensions_0" #[])
                break
            if jfall16 || JR.caseOf jsw16 #[(JV.str "BBText::SetWrappingWidth")] then
                jfall16 := true
                JR.setField (<- JR.call l_layer "textStyle_0" #[]) "wrap" (JR.asI (<- JR.callStatic "Math" "max_2" #[(JV.int 0), (JR.toI (<- JR.call this "adjusted_2" #[(<- JR.getField (<- JR.call l_layer "textStyle_0" #[]) "wrap"), (JV.int 1)]))]))
                break
            if jfall16 || JR.caseOf jsw16 #[(JV.str "BBText::SetColor")] then
                jfall16 := true
                JR.setField (<- JR.call l_layer "textStyle_0" #[]) "color" (<- JR.callStatic "GDRichText" "rgb_1" #[(<- JR.call this "s_1" #[(JV.int 1)])])
                break
            if jfall16 || JR.caseOf jsw16 #[(JV.str "OrbitingObjects::OrbitingObjectEmitter::SetRadiusX")] then
                jfall16 := true
                pure ()
            if jfall16 || JR.caseOf jsw16 #[(JV.str "OrbitingObjects::OrbitingObjectEmitter::SetRadiusY")] then
                jfall16 := true
                pure ()
            if jfall16 || JR.caseOf jsw16 #[(JV.str "OrbitingObjects::OrbitingObjectEmitter::SetQuantity")] then
                jfall16 := true
                pure ()
            if jfall16 || JR.caseOf jsw16 #[(JV.str "OrbitingObjects::OrbitingObjectEmitter::SetOrbitAngularSpeed")] then
                jfall16 := true
                pure ()
            if jfall16 || JR.caseOf jsw16 #[(JV.str "OrbitingObjects::OrbitingObjectEmitter::SetSpiningSpeed")] then
                jfall16 := true
                pure ()
            if jfall16 || JR.caseOf jsw16 #[(JV.str "OrbitingObjects::OrbitingObjectEmitter::AnimateOrbitingObjects")] then
                jfall16 := true
                let _ := (<- JR.call this "orbit_1" #[l_layer])
                break
            if jfall16 || JR.caseOf jsw16 #[(JV.str "ScalableCapability::ScalableBehavior::SetY")] then
                jfall16 := true
                pure ()
            if jfall16 || JR.caseOf jsw16 #[(JV.str "ChangeScaleHeight")] then
                jfall16 := true
                JR.setField (<- JR.getField l_layer "gdObject") "scaleY" (JR.toF (<- JR.callStatic "Math" "max_2" #[(JV.int 0), (<- JR.call this "adjusted_2" #[(<- JR.getField (<- JR.getField l_layer "gdObject") "scaleY"), (<- JR.cond (<- JR.call (<- JR.getField this "type") "equals_1" #[(JV.str "ChangeScaleHeight")]) (do pure (JV.int 1)) (do pure (JV.int 2)))])]))
                let _ := (<- JR.call l_layer "setScalable_0" #[])
                let _ := (<- JR.call l_layer "updateGDObject_1" #[(JV.int 0)])
                let _ := (<- JR.call l_layer "updateSize_0" #[])
                break
            if jfall16 || JR.caseOf jsw16 #[(JV.str "ScalableCapability::ScalableBehavior::SetX")] then
                jfall16 := true
                pure ()
            if jfall16 || JR.caseOf jsw16 #[(JV.str "ChangeScaleWidth")] then
                jfall16 := true
                let _ := (<- JR.call l_layer "setScaleWidth_1" #[(JR.toF (<- JR.callStatic "Math" "max_2" #[(JV.int 0), (<- JR.call this "adjusted_2" #[(<- JR.getField (<- JR.getField l_layer "gdObject") "scaleX"), (<- JR.cond (<- JR.call (<- JR.getField this "type") "equals_1" #[(JV.str "ChangeScaleWidth")]) (do pure (JV.int 1)) (do pure (JV.int 2)))])]))])
                break
            if jfall16 || JR.caseOf jsw16 #[(JV.str "ChangeScale")] then
                jfall16 := true
                l_scaleValue := (JR.asF (JR.toF (<- JR.call this "n_1" #[(JV.int 2)])))
                JR.setField (<- JR.getField l_layer "gdObject") "scaleX" l_scaleValue
                JR.setField (<- JR.getField l_layer "gdObject") "scaleY" l_scaleValue
                let _ := (<- JR.call l_layer "updateSize_0" #[])
                break
            if jfall16 || JR.caseOf jsw16 #[(JV.str "LevelSelector::LevelSelector::SetUnlockedLevelCount")] then
                jfall16 := true
                JR.setField (<- JR.getField l_layer "selector") "unlocked" (JR.asI (JR.toI (<- JR.call this "adjusted_2" #[(<- JR.getField (<- JR.getField l_layer "selector") "unlocked"), (JV.int 1)])))
                break
            if jfall16 || JR.caseOf jsw16 #[(JV.str "LevelSelector::LevelSelector::SetStarsFromArray")] then
                jfall16 := true
                l_starPath := (<- JR.callInherited this "GDInstruction" "structurePath_1" #[(<- JR.call this "p_1" #[(JV.int 1)])])
                l_stars := (<- JR.call (<- JR.getInherited this "GDInstruction" "variables") "get_2" #[(<- JR.callInherited this "GDInstruction" "owner_1" #[l_starPath]), l_starPath])
                if JR.truth (<- JR.instanceOf l_stars "Object") then
                    let _ := (<- JR.call (<- JR.getField l_layer "selector") "setStars_1" #[l_stars])
                    pure ()
                break
            if jfall16 || JR.caseOf jsw16 #[(JV.str "LevelSelector::LevelSelector::GoToPageOfLevel")] then
                jfall16 := true
                let _ := (<- JR.call (<- JR.getField l_layer "selector") "goToLevel_1" #[(JR.toI (<- JR.call this "n_1" #[(JV.int 1)]))])
                break
            if jfall16 || JR.caseOf jsw16 #[(JV.str "SetZOrder")] then
                jfall16 := true
                pure ()
            if jfall16 || JR.caseOf jsw16 #[(JV.str "ChangePlan")] then
                jfall16 := true
                l_operandZ := (JR.asD (<- JR.call this "n_1" #[(JV.int 2)]))
                JR.setField (<- JR.getField l_layer "gdObject") "zOrder" (JR.asI (JR.toI ((<- JR.cond (<- JR.call (JV.str "+") "equals_1" #[(<- JR.call this "p_1" #[(JV.int 1)])]) (do pure (<- JR.add (JR.toD (<- JR.getField (<- JR.getField l_layer "gdObject") "zOrder")) l_operandZ)) (do pure (<- JR.cond (<- JR.call (JV.str "-") "equals_1" #[(<- JR.call this "p_1" #[(JV.int 1)])]) (do pure (<- JR.sub (JR.toD (<- JR.getField (<- JR.getField l_layer "gdObject") "zOrder")) l_operandZ)) (do pure l_operandZ)))))))
                if JR.truth (<- JR.call (JV.str "=") "equals_1" #[(<- JR.call this "p_1" #[(JV.int 1)])]) then
                    JR.setField (<- JR.getField l_layer "gdObject") "zOrder" (JR.castLike (<- JR.getField (<- JR.getField l_layer "gdObject") "zOrder") (<- JR.add (<- JR.getField (<- JR.getField l_layer "gdObject") "zOrder") (<- JR.getField (<- JR.getField l_layer "gdObject") "placementDepthBase")))
                    pure ()
                if JR.truth (<- JR.ne (<- JR.call l_layer "getZP_0" #[]) (<- JR.getField (<- JR.getField l_layer "gdObject") "zOrder")) then
                    let _ := (<- JR.call l_layer "moveDXYZ_3" #[(JV.int 0), (JV.int 0), (<- JR.sub (<- JR.getField (<- JR.getField l_layer "gdObject") "zOrder") (<- JR.call l_layer "getZP_0" #[]))])
                    let _ := (<- JR.call (<- JR.getInherited this "GDInstruction" "state") "updateDepth_1" #[l_layer])
                    pure ()
                break
            if jfall16 || JR.caseOf jsw16 #[(JV.str "Health::Health::Hit")] then
                jfall16 := true
                l_hitArgs := (<- JR.arrayOf "L" #[(<- JR.getField this "healthDefaults"), l_layer, (<- JR.call this "p_1" #[(JV.int 1)]), (<- JR.call this "n_1" #[(JV.int 2)]), (<- JR.call this "p_1" #[(JV.int 3)]), (<- JR.call this "p_1" #[(JV.int 4)])])
                let _ := (<- JR.call (<- JR.call (<- JR.getField this "behaviorExpressions") "get_1" #[(<- JR.getField this "type")]) "processExtensionParams_4" #[l_hitArgs, (<- JR.newArray "I" 1 #[(JV.int 6)]), (<- JR.newArray "J" 1 #[(JV.int 6)]), (<- JR.newArray "F" 1 #[(JV.int 6)])])
                break
            if jfall16 || JR.caseOf jsw16 #[(JV.str "Health::Health::SetHealth")] then
                jfall16 := true
                l_healthArgs := (<- JR.arrayOf "L" #[(JV.str ""), l_layer, (<- JR.call this "p_1" #[(JV.int 1)]), (<- JR.call this "n_1" #[(JV.int 2)])])
                let _ := (<- JR.call (<- JR.call (<- JR.getField this "behaviorExpressions") "get_1" #[(<- JR.getField this "type")]) "processExtensionParams_4" #[l_healthArgs, (<- JR.newArray "I" 1 #[(JV.int 4)]), (<- JR.newArray "J" 1 #[(JV.int 4)]), (<- JR.newArray "F" 1 #[(JV.int 4)])])
                break
            if jfall16 || JR.caseOf jsw16 #[(JV.str "Turret::Turret::MoveClockwise")] then
                jfall16 := true
                let _ := (<- JR.call (<- JR.call (<- JR.getField l_layer "gdObject") "turret_1" #[(<- JR.call this "p_1" #[(JV.int 1)])]) "moveClockwise_0" #[])
                break
            if jfall16 || JR.caseOf jsw16 #[(JV.str "Turret::Turret::MoveCounterClockwise")] then
                jfall16 := true
                let _ := (<- JR.call (<- JR.call (<- JR.getField l_layer "gdObject") "turret_1" #[(<- JR.call this "p_1" #[(JV.int 1)])]) "moveCounterClockwise_0" #[])
                break
            if jfall16 || JR.caseOf jsw16 #[(JV.str "Turret::Turret::MoveToward")] then
                jfall16 := true
                let _ := (<- JR.call (<- JR.call (<- JR.getField l_layer "gdObject") "turret_1" #[(<- JR.call this "p_1" #[(JV.int 1)])]) "moveToward_4" #[(<- JR.getField l_layer "gdObject"), (<- JR.call this "n_1" #[(JV.int 2)]), (<- JR.call this "n_1" #[(JV.int 3)]), (<- JR.call this "n_1" #[(JV.int 4)])])
                break
            if jfall16 || JR.caseOf jsw16 #[(JV.str "Turret::Turret::SetAimingAngleToward")] then
                jfall16 := true
                let _ := (<- JR.call (<- JR.call (<- JR.getField l_layer "gdObject") "turret_1" #[(<- JR.call this "p_1" #[(JV.int 1)])]) "aimToward_3" #[l_layer, (<- JR.call this "n_1" #[(JV.int 2)]), (<- JR.call this "n_1" #[(JV.int 3)])])
                break
            if jfall16 || JR.caseOf jsw16 #[(JV.str "Turret::Turret::SetAimingAngle")] then
                jfall16 := true
                let _ := (<- JR.call (<- JR.call (<- JR.getField l_layer "gdObject") "turret_1" #[(<- JR.call this "p_1" #[(JV.int 1)])]) "aim_2" #[l_layer, (<- JR.call this "n_1" #[(JV.int 2)])])
                break
            if jfall16 || JR.caseOf jsw16 #[(JV.str "PutAroundObject")] then
                jfall16 := true
                if true then
                    let mut l_centers : JV := (<- JR.new "ArrayList" #[])
                    let _ := (<- JR.callInherited this "GDInstruction" "collect_2" #[(<- JR.call this "p_1" #[(JV.int 1)]), l_centers])
                    if JR.truth (<- JR.call l_centers "isEmpty_0" #[]) then
                        break
                    let mut l_pivot : JV := (<- JR.getField (<- JR.callInherited this "GDInstruction" "sourceLayer_1" #[l_centers]) "gdObject")
                    let mut l_radius : JV := (JR.asD (<- JR.call this "n_1" #[(JV.int 2)]))
                    let mut l_bearing : JV := (JR.asD (<- JR.callStatic "Math" "toRadians_1" #[(<- JR.call this "n_1" #[(JV.int 3)])]))
                    let _ := (<- JR.call l_layer "setPosition_3" #[(<- JR.sub (JR.toI (<- JR.callStatic "Math" "round_1" #[(<- JR.add (JR.toD (<- JR.call l_pivot "CenterX_0" #[])) (<- JR.mul l_radius (<- JR.callStatic "Math" "cos_1" #[l_bearing])))])) (<- JR.div (<- JR.getField (<- JR.getField l_layer "gdObject") "width") (JV.int 2))), (<- JR.sub (JR.toI (<- JR.callStatic "Math" "round_1" #[(<- JR.add (JR.toD (<- JR.call l_pivot "CenterY_0" #[])) (<- JR.mul l_radius (<- JR.callStatic "Math" "sin_1" #[l_bearing])))])) (<- JR.div (<- JR.getField (<- JR.getField l_layer "gdObject") "height") (JV.int 2))), (<- JR.call l_layer "getZP_0" #[])])
                    let _ := (<- JR.call l_layer "updateGDObject_1" #[(JV.int 0)])
                    break
                pure ()
            if jfall16 || JR.caseOf jsw16 #[(JV.str "PutAroundPosition")] then
                jfall16 := true
                if true then
                    let mut l_radius : JV := (JR.asD (<- JR.call this "n_1" #[(JV.int 3)]))
                    let mut l_bearing : JV := (JR.asD (<- JR.callStatic "Math" "toRadians_1" #[(<- JR.call this "n_1" #[(JV.int 4)])]))
                    let _ := (<- JR.call l_layer "setPosition_3" #[(<- JR.sub (JR.toI (<- JR.callStatic "Math" "round_1" #[(<- JR.add (<- JR.call this "n_1" #[(JV.int 1)]) (<- JR.mul l_radius (<- JR.callStatic "Math" "cos_1" #[l_bearing])))])) (<- JR.div (<- JR.getField (<- JR.getField l_layer "gdObject") "width") (JV.int 2))), (<- JR.sub (JR.toI (<- JR.callStatic "Math" "round_1" #[(<- JR.add (<- JR.call this "n_1" #[(JV.int 2)]) (<- JR.mul l_radius (<- JR.callStatic "Math" "sin_1" #[l_bearing])))])) (<- JR.div (<- JR.getField (<- JR.getField l_layer "gdObject") "height") (JV.int 2))), (<- JR.call l_layer "getZP_0" #[])])
                    let _ := (<- JR.call l_layer "updateGDObject_1" #[(JV.int 0)])
                    break
                pure ()
            if jfall16 || JR.caseOf jsw16 #[(JV.str "MagneticEffect::MagneticEffect::StopAttraction")] then
                jfall16 := true
                let _ := (<- JR.call (<- JR.getField (<- JR.getInherited this "GDInstruction" "state") "attracted") "remove_1" #[l_layer])
                break
            if jfall16 || JR.caseOf jsw16 #[(JV.str "MagneticEffect::MagneticEffect::Attraction")] then
                jfall16 := true
                l_magnets := (<- JR.new "ArrayList" #[])
                let _ := (<- JR.callInherited this "GDInstruction" "collect_2" #[(<- JR.call this "p_1" #[(JV.int 2)]), l_magnets])
                if JR.truth (<- JR.call l_magnets "isEmpty_0" #[]) then
                    break
                l_magnet := (<- JR.callInherited this "GDInstruction" "sourceLayer_1" #[l_magnets])
                l_magneticX := (JR.asD (JR.toD (<- JR.sub (<- JR.call (<- JR.getField l_magnet "gdObject") "CenterX_0" #[]) (<- JR.call (<- JR.getField l_layer "gdObject") "CenterX_0" #[]))))
                l_magneticY := (JR.asD (JR.toD (<- JR.sub (<- JR.call (<- JR.getField l_magnet "gdObject") "CenterY_0" #[]) (<- JR.call (<- JR.getField l_layer "gdObject") "CenterY_0" #[]))))
                l_separation := (JR.asD (<- JR.callStatic "Math" "hypot_2" #[l_magneticX, l_magneticY]))
                if JR.truth (<- JR.lt l_separation (<- JR.call this "n_1" #[(JV.int 3)])) then
                    let _ := (<- JR.call (<- JR.getField (<- JR.getInherited this "GDInstruction" "state") "attracted") "put_2" #[l_layer, (JV.bool true)])
                    pure ()
                if JR.truth (<- JR.call (<- JR.getField (<- JR.getInherited this "GDInstruction" "state") "attracted") "containsKey_1" #[l_layer]) then
                    if JR.truth (<- JR.cor (<- JR.eq l_separation (JV.double 0.0)) (do pure (<- JR.callStatic "GDInstruction" "intersects_2" #[l_layer, l_magnet]))) then
                        let _ := (<- JR.call (<- JR.getField (<- JR.getInherited this "GDInstruction" "state") "eventForces") "stop_1" #[l_layer])
                        pure ()
                    else
                        let mut l_speed : JV := (JR.asD (<- JR.call this "n_1" #[(JV.int 4)]))
                        if JR.truth (<- JR.callStatic "Double" "isFinite_1" #[l_speed]) then
                            let _ := (<- JR.call (<- JR.getField (<- JR.getInherited this "GDInstruction" "state") "eventForces") "impulse_4" #[l_layer, (<- JR.callStatic "Math" "toDegrees_1" #[(<- JR.callStatic "Math" "atan2_2" #[l_magneticY, l_magneticX])]), l_speed, (<- JR.getField (<- JR.getField (<- JR.getInherited this "GDInstruction" "util") "globalsGameTickTimeDelayHelper") "timeDelta")])
                            pure ()
                        pure ()
                    if JR.truth (<- JR.cand (<- JR.cand (JR.not (<- JR.call (JV.str "yes") "equals_1" #[(<- JR.call this "p_1" #[(JV.int 5)])])) (do pure (JR.not (<- JR.callStatic "Boolean" "parseBoolean_1" #[(<- JR.call this "p_1" #[(JV.int 5)])])))) (do pure (<- JR.ge l_separation (<- JR.call this "n_1" #[(JV.int 3)])))) then
                        let _ := (<- JR.call (<- JR.getField (<- JR.getInherited this "GDInstruction" "state") "attracted") "remove_1" #[l_layer])
                        pure ()
                    pure ()
                break
            if jfall16 || JR.caseOf jsw16 #[(JV.str "RectangleMovement::RectangleMovement::ToogleClockwise")] then
                jfall16 := true
                let _ := (<- JR.call (<- JR.getField l_layer "rectanglePath") "toggle_0" #[])
                break
            if jfall16 || JR.caseOf jsw16 #[(JV.str "RectangleMovement::RectangleMovement::TeleportToCorner")] then
                jfall16 := true
                let _ := (<- JR.call (<- JR.getField l_layer "rectanglePath") "corner_1" #[(<- JR.call this "s_1" #[(JV.int 2)])])
                break
            if jfall16 || JR.caseOf jsw16 #[(JV.str "RectangleMovement::RectangleMovement::SetLeft")] then
                jfall16 := true
                pure ()
            if jfall16 || JR.caseOf jsw16 #[(JV.str "RectangleMovement::RectangleMovement::SetRight")] then
                jfall16 := true
                pure ()
            if jfall16 || JR.caseOf jsw16 #[(JV.str "RectangleMovement::RectangleMovement::SetTop")] then
                jfall16 := true
                pure ()
            if jfall16 || JR.caseOf jsw16 #[(JV.str "RectangleMovement::RectangleMovement::SetBottom")] then
                jfall16 := true
                pure ()
            if jfall16 || JR.caseOf jsw16 #[(JV.str "RectangleMovement::RectangleMovement::SetHorizontalEdgeDuration")] then
                jfall16 := true
                pure ()
            if jfall16 || JR.caseOf jsw16 #[(JV.str "RectangleMovement::RectangleMovement::SetVerticalEdgeDuration")] then
                jfall16 := true
                let _ := (<- JR.call (<- JR.getField l_layer "rectanglePath") "set_2" #[(<- JR.call (<- JR.getField this "type") "substring_1" #[(<- JR.add (<- JR.call (<- JR.getField this "type") "lastIndexOf_1" #[(JV.char 58)]) (JV.int 1))]), (<- JR.call this "n_1" #[(JV.int 2)])])
                break
            if jfall16 || JR.caseOf jsw16 #[(JV.str "CurvedMovement::SpeedPathMovement::SetPath")] then
                jfall16 := true
                let _ := (<- JR.call (<- JR.getField (<- JR.getInherited this "GDInstruction" "state") "curves") "assign_3" #[l_layer, (<- JR.call this "s_1" #[(JV.int 2)]), (<- JR.cor (<- JR.call (JV.str "yes") "equals_1" #[(<- JR.call this "p_1" #[(JV.int 4)])]) (do pure (<- JR.call (JV.str "true") "equals_1" #[(<- JR.call this "p_1" #[(JV.int 4)])])))])
                break
            if jfall16 || JR.caseOf jsw16 #[(JV.str "CurvedMovement::SpeedPathMovement::SetPositionOnPath")] then
                jfall16 := true
                let _ := (<- JR.call (<- JR.getField (<- JR.getInherited this "GDInstruction" "state") "curves") "position_2" #[l_layer, (<- JR.call this "n_1" #[(JV.int 3)])])
                break
            if jfall16 || JR.caseOf jsw16 #[(JV.str "CurvedMovement::SpeedPathMovement::AccelarateAt")] then
                jfall16 := true
                let _ := (<- JR.call (<- JR.getField (<- JR.getInherited this "GDInstruction" "state") "curves") "accelerate_3" #[l_layer, (<- JR.call this "n_1" #[(JV.int 2)]), (<- JR.call this "n_1" #[(JV.int 3)])])
                break
            if jfall16 || JR.caseOf jsw16 #[(JV.str "TourneVers")] then
                jfall16 := true
                pure ()
            if jfall16 || JR.caseOf jsw16 #[(JV.str "AddForceTowardObject")] then
                jfall16 := true
                pure ()
            if jfall16 || JR.caseOf jsw16 #[(JV.str "AddForceVers")] then
                jfall16 := true
                l_destinations := (<- JR.new "ArrayList" #[])
                let _ := (<- JR.callInherited this "GDInstruction" "collect_2" #[(<- JR.call this "p_1" #[(JV.int 1)]), l_destinations])
                if JR.truth (<- JR.call l_destinations "isEmpty_0" #[]) then
                    break
                l_target := (<- JR.getField (<- JR.call l_destinations "get_1" #[(JV.int 0)]) "gdObject")
                l_heading := (JR.asD (<- JR.callStatic "Math" "toDegrees_1" #[(<- JR.callStatic "Math" "atan2_2" #[(<- JR.sub (<- JR.call l_target "CenterY_0" #[]) (<- JR.call (<- JR.getField l_layer "gdObject") "CenterY_0" #[])), (<- JR.sub (<- JR.call l_target "CenterX_0" #[]) (<- JR.call (<- JR.getField l_layer "gdObject") "CenterX_0" #[]))])]))
                if JR.truth (<- JR.call (JV.str "TourneVers") "equals_1" #[(<- JR.getField this "type")]) then
                    if JR.truth (<- JR.cor (<- JR.ne (<- JR.call l_target "CenterX_0" #[]) (<- JR.call (<- JR.getField l_layer "gdObject") "CenterX_0" #[])) (do pure (<- JR.ne (<- JR.call l_target "CenterY_0" #[]) (<- JR.call (<- JR.getField l_layer "gdObject") "CenterY_0" #[])))) then
                        let _ := (<- JR.call (<- JR.getField l_layer "gdObject") "setAngle_2" #[(JR.toS (<- JR.callStatic "Math" "round_1" #[l_heading])), l_layer])
                        pure ()
                    break
                if JR.truth (<- JR.eq (<- JR.call this "n_1" #[(JV.int 3)]) (JV.double 0.0)) then
                    let _ := (<- JR.call (<- JR.getField (<- JR.getInherited this "GDInstruction" "state") "eventForces") "impulse_4" #[l_layer, l_heading, (<- JR.call this "n_1" #[(JV.int 2)]), (<- JR.getField (<- JR.getField (<- JR.getInherited this "GDInstruction" "util") "globalsGameTickTimeDelayHelper") "timeDelta")])
                    pure ()
                else
                    if JR.truth (<- JR.cand (<- JR.call (<- JR.getField this "type") "equals_1" #[(JV.str "AddForceTowardObject")]) (do pure (<- JR.call (JV.str "1") "equals_1" #[(<- JR.call this "p_1" #[(JV.int 3)])]))) then
                        let _ := (<- JR.call (<- JR.getField (<- JR.getInherited this "GDInstruction" "state") "eventForces") "add_3" #[l_layer, l_heading, (<- JR.call this "n_1" #[(JV.int 2)])])
                        pure ()
                    else
                        let _ := (<- JR.call l_layer "AddForceUsingPolarCoordinates_3" #[l_heading, (<- JR.call this "n_1" #[(JV.int 2)]), (<- JR.call this "n_1" #[(JV.int 3)])])
                        pure ()
                break
            if jfall16 || JR.caseOf jsw16 #[(JV.str "AddForceAL")] then
                jfall16 := true
                if JR.truth (<- JR.cand ((<- JR.cor (<- JR.cor (<- JR.getField this "accumulatedForce") (do pure (<- JR.getField this "createdOrbitTarget"))) (do pure (<- JR.call (<- JR.call this "p_1" #[(JV.int 2)]) "contains_1" #[(JV.str ".Value(")])))) (do pure (<- JR.ne (<- JR.call this "n_1" #[(JV.int 3)]) (JV.double 0.0)))) then
                    let _ := (<- JR.call (<- JR.getField (<- JR.getInherited this "GDInstruction" "state") "eventForces") "add_3" #[l_layer, (<- JR.call this "n_1" #[(JV.int 1)]), (<- JR.call this "n_1" #[(JV.int 2)])])
                    pure ()
                else
                    if JR.truth (<- JR.cand (<- JR.eq (<- JR.call this "n_1" #[(JV.int 3)]) (JV.double 0.0)) (do pure (JR.not (<- JR.call (<- JR.call this "p_1" #[(JV.int 1)]) "contains_1" #[(JV.str "LinearVelocityAngle(")])))) then
                        let _ := (<- JR.call (<- JR.getField (<- JR.getInherited this "GDInstruction" "state") "eventForces") "impulse_4" #[l_layer, (<- JR.call this "n_1" #[(JV.int 1)]), (<- JR.call this "n_1" #[(JV.int 2)]), (<- JR.getField (<- JR.getField (<- JR.getInherited this "GDInstruction" "util") "globalsGameTickTimeDelayHelper") "timeDelta")])
                        pure ()
                    else
                        let _ := (<- JR.call l_layer "AddForceUsingPolarCoordinates_3" #[(<- JR.cond (<- JR.call (<- JR.call this "p_1" #[(JV.int 1)]) "contains_1" #[(JV.str "LinearVelocityAngle(")]) (do pure (<- JR.call l_layer "linearVelocityAngle_0" #[])) (do pure (<- JR.call this "n_1" #[(JV.int 1)]))), (<- JR.call this "n_1" #[(JV.int 2)]), (<- JR.call this "n_1" #[(JV.int 3)])])
                        pure ()
                break
            if jfall16 || JR.caseOf jsw16 #[(JV.str "AddForceXY")] then
                jfall16 := true
                l_forceX := (JR.asD (<- JR.call this "n_1" #[(JV.int 1)]))
                l_forceY := (JR.asD (<- JR.call this "n_1" #[(JV.int 2)]))
                if JR.truth (<- JR.call (JV.str "1") "equals_1" #[(<- JR.call this "p_1" #[(JV.int 3)])]) then
                    let _ := (<- JR.call (<- JR.getField (<- JR.getInherited this "GDInstruction" "state") "eventForces") "setVelocity_3" #[l_layer, l_forceX, l_forceY])
                    pure ()
                else
                    let _ := (<- JR.call (<- JR.getField (<- JR.getInherited this "GDInstruction" "state") "eventForces") "impulseXY_5" #[l_layer, l_forceX, l_forceY, (<- JR.getField (<- JR.getField (<- JR.getInherited this "GDInstruction" "util") "globalsGameTickTimeDelayHelper") "timeDelta"), (<- JR.call (<- JR.getInherited this "GDInstruction" "state") "frameIndex_0" #[])])
                    pure ()
                break
            if jfall16 || JR.caseOf jsw16 #[(JV.str "Delete")] then
                jfall16 := true
                if JR.truth (<- JR.getField this "unlinkOnDelete") then
                    let _ := (<- JR.callStatic "GDInstruction" "unlinkAll_1" #[l_layer])
                    pure ()
                let _ := (<- JR.call (<- JR.getInherited this "GDInstruction" "state") "forgetStroke_1" #[l_layer])
                let _ := (<- JR.call (<- JR.getField (<- JR.getInherited this "GDInstruction" "state") "flock") "remove_1" #[l_layer])
                let _ := (<- JR.call l_layer "setDestroyed_1" #[(JV.bool true)])
                break
            if jfall16 || JR.caseOf jsw16 #[(JV.str "PauseObjectTimer")] then
                jfall16 := true
                pure ()
            if jfall16 || JR.caseOf jsw16 #[(JV.str "UnPauseObjectTimer")] then
                jfall16 := true
                let _ := (<- JR.call (<- JR.getInherited this "GDInstruction" "state") "pauseObjectTimer_3" #[l_layer, (<- JR.call this "s_1" #[(JV.int 1)]), (<- JR.call (JV.str "PauseObjectTimer") "equals_1" #[(<- JR.getField this "type")])])
                break
            if jfall16 || JR.caseOf jsw16 #[(JV.str "RemoveObjectTimer")] then
                jfall16 := true
                let _ := (<- JR.call (<- JR.getInherited this "GDInstruction" "state") "removeObjectTimer_2" #[l_layer, (<- JR.call this "s_1" #[(JV.int 1)])])
                break
            if jfall16 || JR.caseOf jsw16 #[(JV.str "ResetObjectTimer")] then
                jfall16 := true
                let _ := (<- JR.call (<- JR.getInherited this "GDInstruction" "state") "resetObjectTimer_2" #[l_layer, (<- JR.call this "s_1" #[(JV.int 1)])])
                break
            if jfall16 || JR.caseOf jsw16 #[(JV.str "DrawPathfinding::DrawPathfinding::DrawPathfinding")] then
                jfall16 := true
                JR.setField l_layer "pathOverlay" (<- JR.getField (<- JR.getInherited this "GDInstruction" "state") "paths")
                break
            if jfall16 || JR.caseOf jsw16 #[(JV.str "PathfindingBehavior::MaxSpeed")] then
                jfall16 := true
                let _ := (<- JR.call (<- JR.getField (<- JR.getInherited this "GDInstruction" "state") "paths") "setSpeedLimit_2" #[l_layer, (<- JR.call this "adjusted_2" #[(<- JR.call (<- JR.getField (<- JR.getInherited this "GDInstruction" "state") "paths") "limit_1" #[l_layer]), (JV.int 2)])])
                break
            if jfall16 || JR.caseOf jsw16 #[(JV.str "CharacterMovement::ChooseAnimationDirection")] then
                jfall16 := true
                l_walking := (<- JR.call (<- JR.getField (<- JR.getInherited this "GDInstruction" "state") "topDown") "moving_1" #[l_layer])
                l_navigating := (<- JR.cand (<- JR.call (<- JR.getInherited this "GDInstruction" "state") "enabled_2" #[l_layer, (<- JR.call this "p_1" #[(JV.int 2)])]) (do pure (<- JR.gt (<- JR.call (<- JR.getField (<- JR.getInherited this "GDInstruction" "state") "navigation") "distanceSquared_1" #[l_layer]) (JV.int 9))))
                let _ := (<- JR.call (<- JR.getInherited this "GDInstruction" "state") "enableBehavior_3" #[l_layer, (<- JR.call this "p_1" #[(JV.int 4)]), l_walking])
                let _ := (<- JR.call (<- JR.getInherited this "GDInstruction" "state") "enableBehavior_3" #[l_layer, (<- JR.call this "p_1" #[(JV.int 5)]), l_navigating])
                if JR.truth (<- JR.cand (<- JR.cand (JR.not l_walking) (do pure (JR.not l_navigating))) (do pure (<- JR.call (<- JR.getField l_layer "gdObject") "setAnimation_1" #[(<- JR.call (<- JR.getField l_layer "gdObject") "getAnimation_1" #[(JV.str "Idle")])]))) then
                    let _ := (<- JR.call l_layer "resetAnimation_0" #[])
                    pure ()
                break
            if jfall16 || JR.caseOf jsw16 #[(JV.str "NavMeshPathfinding::MoveTo")] then
                jfall16 := true
                if JR.truth (<- JR.call (<- JR.getInherited this "GDInstruction" "state") "enabled_2" #[l_layer, (<- JR.call this "p_1" #[(JV.int 1)])]) then
                    let _ := (<- JR.call (<- JR.getField (<- JR.getInherited this "GDInstruction" "state") "navigation") "destination_3" #[l_layer, (JR.toI (<- JR.callStatic "Math" "round_1" #[(<- JR.call this "n_1" #[(JV.int 2)])])), (JR.toI (<- JR.callStatic "Math" "round_1" #[(<- JR.call this "n_1" #[(JV.int 3)])]))])
                    pure ()
                break
            if jfall16 || JR.caseOf jsw16 #[(JV.str "PathfindingBehavior::SetDestination")] then
                jfall16 := true
                let _ := (<- JR.call (<- JR.getField (<- JR.getInherited this "GDInstruction" "state") "paths") "destination_3" #[l_layer, (JR.toI (<- JR.call this "n_1" #[(JV.int 3)])), (JR.toI (<- JR.call this "n_1" #[(JV.int 4)]))])
                break
            if jfall16 || JR.caseOf jsw16 #[(JV.str "MultitouchJoystick::MultitouchJoystick::ActivateJoystick")] then
                jfall16 := true
                if JR.truth (JR.not (<- JR.call (<- JR.getField this "creationBindings") "isEmpty_0" #[])) then
                    let _ := (<- JR.call (<- JR.getInherited this "GDInstruction" "state") "activateJoystick_2" #[l_layer, (<- JR.call (<- JR.getField this "creationBindings") "get_1" #[(JV.int 0)])])
                    pure ()
                break
            if jfall16 || JR.caseOf jsw16 #[(JV.str "RotateTowardAngle")] then
                jfall16 := true
                l_fromAngle := (JR.asD (JR.toD (<- JR.call (<- JR.getField l_layer "gdObject") "Angle_0" #[])))
                l_angleDistance := (JR.asD (<- JR.callStatic "Math" "IEEEremainder_2" #[(<- JR.sub (<- JR.call this "n_1" #[(JV.int 1)]) l_fromAngle), (JV.int 360)]))
                l_turnLimit := (JR.asD (<- JR.cond (<- JR.eq (<- JR.call this "n_1" #[(JV.int 2)]) (JV.double 0.0)) (do pure (JV.int 180)) (do pure (<- JR.mul (<- JR.callStatic "Math" "abs_1" #[(<- JR.call this "n_1" #[(JV.int 2)])]) (<- JR.call (<- JR.getInherited this "GDInstruction" "util") "TimeDelta_0" #[])))))
                let _ := (<- JR.call (<- JR.getField l_layer "gdObject") "setAngle_2" #[(JR.toS (<- JR.callStatic "Math" "round_1" #[(<- JR.add l_fromAngle (<- JR.callStatic "Math" "max_2" #[(JR.neg l_turnLimit), (<- JR.callStatic "Math" "min_2" #[l_turnLimit, l_angleDistance])]))])), l_layer])
                break
            if jfall16 || JR.caseOf jsw16 #[(JV.str "TiledUnitsBar::TiledUnitsBar::SetValue")] then
                jfall16 := true
                let _ := (<- JR.call l_layer "setUnits_1" #[(<- JR.call this "n_1" #[(JV.int 2)])])
                break
            if jfall16 || JR.caseOf jsw16 #[(JV.str "TiledSpriteObject::XOffset")] then
                jfall16 := true
                JR.setField l_layer "textureOffsetX" (JR.asD (<- JR.call this "adjusted_2" #[(<- JR.getField l_layer "textureOffsetX"), (JV.int 1)]))
                break
            if jfall16 || JR.caseOf jsw16 #[(JV.str "TiledSpriteObject::YOffset")] then
                jfall16 := true
                JR.setField l_layer "textureOffsetY" (JR.asD (<- JR.call this "adjusted_2" #[(<- JR.getField l_layer "textureOffsetY"), (JV.int 1)]))
                break
            if jfall16 || JR.caseOf jsw16 #[(JV.str "SeparateFromObjects")] then
                jfall16 := true
                l_barriers := (<- JR.new "ArrayList" #[])
                let _ := (<- JR.callInherited this "GDInstruction" "collect_2" #[(<- JR.call this "p_1" #[(JV.int 1)]), l_barriers])
                for jeach97 in (<- JR.elements l_barriers) do
                    let mut l_barrier : JV := jeach97
                    if JR.truth (<- JR.cand (<- JR.ne l_barrier l_layer) (do pure (JR.not (<- JR.call l_barrier "isDestroyed_0" #[])))) then
                        if JR.truth (<- JR.call (<- JR.getField (<- JR.getInherited this "GDInstruction" "state") "navigation") "containsObstacle_1" #[l_barrier]) then
                            let _ := (<- JR.call (<- JR.getField (<- JR.getInherited this "GDInstruction" "state") "topDown") "useNavigationCollision_1" #[l_layer])
                            pure ()
                        else
                            let _ := (<- JR.call (<- JR.getField (<- JR.getInherited this "GDInstruction" "state") "topDown") "separate_2" #[l_layer, l_barrier])
                            pure ()
                        pure ()
                    pure ()
                break
            if jfall16 || JR.caseOf jsw16 #[(JV.str "AddForceTowardPosition")] then
                jfall16 := true
                l_aimX := (JR.asD (<- JR.sub (<- JR.call this "n_1" #[(JV.int 1)]) (JR.toD (<- JR.call (<- JR.getField l_layer "gdObject") "CenterX_0" #[]))))
                l_aimY := (JR.asD (<- JR.sub (<- JR.call this "n_1" #[(JV.int 2)]) (JR.toD (<- JR.call (<- JR.getField l_layer "gdObject") "CenterY_0" #[]))))
                if JR.truth (<- JR.cor (<- JR.ne l_aimX (JV.double 0.0)) (do pure (<- JR.ne l_aimY (JV.double 0.0)))) then
                    let mut l_targetHeading : JV := (JR.asD (<- JR.callStatic "Math" "toDegrees_1" #[(<- JR.callStatic "Math" "atan2_2" #[l_aimY, l_aimX])]))
                    if JR.truth (<- JR.call (JV.str "1") "equals_1" #[(<- JR.call this "p_1" #[(JV.int 4)])]) then
                        let _ := (<- JR.call (<- JR.getField (<- JR.getInherited this "GDInstruction" "state") "eventForces") "add_3" #[l_layer, l_targetHeading, (<- JR.call this "n_1" #[(JV.int 3)])])
                        pure ()
                    else
                        let _ := (<- JR.call (<- JR.getField (<- JR.getInherited this "GDInstruction" "state") "eventForces") "impulse_4" #[l_layer, l_targetHeading, (<- JR.call this "n_1" #[(JV.int 3)]), (<- JR.getField (<- JR.getField (<- JR.getInherited this "GDInstruction" "util") "globalsGameTickTimeDelayHelper") "timeDelta")])
                        pure ()
                    pure ()
                break
            if jfall16 || JR.caseOf jsw16 #[(JV.str "TourneVersPos")] then
                jfall16 := true
                pure ()
            if jfall16 || JR.caseOf jsw16 #[(JV.str "RotateTowardPosition")] then
                jfall16 := true
                l_dx := (JR.asD (<- JR.sub (<- JR.sub (<- JR.call this "n_1" #[(JV.int 1)]) (JR.toD (<- JR.call (<- JR.getField l_layer "gdObject") "X_0" #[]))) (<- JR.mul (<- JR.getField (<- JR.getField l_layer "gdObject") "width") (JV.double 0.5))))
                l_dy := (JR.asD (<- JR.sub (<- JR.sub (<- JR.call this "n_1" #[(JV.int 2)]) (JR.toD (<- JR.call (<- JR.getField l_layer "gdObject") "Y_0" #[]))) (<- JR.mul (<- JR.getField (<- JR.getField l_layer "gdObject") "height") (JV.double 0.5))))
                if JR.truth (<- JR.cor (<- JR.ne l_dx (JV.double 0.0)) (do pure (<- JR.ne l_dy (JV.double 0.0)))) then
                    let mut l_destination : JV := (JR.asD (<- JR.callStatic "Math" "toDegrees_1" #[(<- JR.callStatic "Math" "atan2_2" #[l_dy, l_dx])]))
                    let mut l_speed : JV := (JR.asD (<- JR.callStatic "Math" "abs_1" #[(<- JR.call this "n_1" #[(JV.int 3)])]))
                    let mut l_limit : JV := (JR.asD (<- JR.cond (<- JR.eq l_speed (JV.double 0.0)) (do pure (JV.int 180)) (do pure (<- JR.mul l_speed (<- JR.call (<- JR.getInherited this "GDInstruction" "util") "TimeDelta_0" #[])))))
                    let mut l_rotation : JV := (JR.asD (<- JR.callStatic "Math" "IEEEremainder_2" #[(<- JR.sub l_destination (<- JR.call (<- JR.getField l_layer "gdObject") "Angle_0" #[])), (JV.int 360)]))
                    let mut l_angle : JV := (JR.asD (<- JR.add (<- JR.call (<- JR.getField l_layer "gdObject") "Angle_0" #[]) (<- JR.callStatic "Math" "max_2" #[(JR.neg l_limit), (<- JR.callStatic "Math" "min_2" #[l_limit, l_rotation])])))
                    let _ := (<- JR.call (<- JR.getField l_layer "gdObject") "setAngle_2" #[(JR.toS (<- JR.callStatic "Math" "round_1" #[l_angle])), l_layer])
                    pure ()
                break
            if jfall16 || JR.caseOf jsw16 #[(JV.str "SpriteToggleSwitch::SpriteToggleSwitch::SetChecked")] then
                jfall16 := true
                l_setting := (<- JR.cond (<- JR.cand (<- JR.gt (<- JR.alen (<- JR.getField this "parameters")) (JV.int 2)) (do pure (JR.not (<- JR.call (<- JR.call this "p_1" #[(JV.int 2)]) "isEmpty_0" #[])))) (do pure (<- JR.call this "p_1" #[(JV.int 2)])) (do pure (<- JR.call this "p_1" #[(JV.int 1)])))
                let _ := (<- JR.call (<- JR.getInherited this "GDInstruction" "state") "setSwitch_2" #[l_layer, (<- JR.cor (<- JR.call (JV.str "yes") "equalsIgnoreCase_1" #[l_setting]) (do pure (<- JR.callStatic "Boolean" "parseBoolean_1" #[l_setting])))])
                break
            if jfall16 || JR.caseOf jsw16 #[(JV.str "DraggablePhysics::DraggablePhysics::SetMouseButton")] then
                jfall16 := true
                let _ := (<- JR.call (<- JR.call (<- JR.getInherited this "GDInstruction" "state") "physics_0" #[]) "dragButton_2" #[l_layer, (<- JR.call this "s_1" #[(JV.int 3)])])
                break
            if jfall16 || JR.caseOf jsw16 #[(JV.str "DraggablePhysics::DraggablePhysics::ReleaseDrag")] then
                jfall16 := true
                let _ := (<- JR.call (<- JR.call (<- JR.getInherited this "GDInstruction" "state") "physics_0" #[]) "release_1" #[l_layer])
                break
            if jfall16 || JR.caseOf jsw16 #[(JV.str "DraggablePhysics::DraggablePhysics::SetMaxForce")] then
                jfall16 := true
                pure ()
            if jfall16 || JR.caseOf jsw16 #[(JV.str "DraggablePhysics::DraggablePhysics::SetFrequency")] then
                jfall16 := true
                pure ()
            if jfall16 || JR.caseOf jsw16 #[(JV.str "DraggablePhysics::DraggablePhysics::SetDamping")] then
                jfall16 := true
                let _ := (<- JR.call (<- JR.call (<- JR.getInherited this "GDInstruction" "state") "physics_0" #[]) "dragSetting_3" #[l_layer, (<- JR.call (<- JR.getField this "type") "substring_1" #[(<- JR.add (<- JR.call (<- JR.getField this "type") "lastIndexOf_1" #[(JV.str "::")]) (JV.int 2))]), (<- JR.call this "n_1" #[(JV.int 3)])])
                break
            if jfall16 || JR.caseOf jsw16 #[(JV.str "FaceForward::FaceForward::SetRotationSpeed")] then
                jfall16 := true
                let _ := (<- JR.call (<- JR.getInherited this "GDInstruction" "variables") "set_3" #[(<- JR.getField l_layer "gdObject"), (<- JR.concat (<- JR.concat (JV.str "__behavior.") (<- JR.call this "p_1" #[(JV.int 1)])) (JV.str ".RotationSpeed")), (<- JR.call this "n_1" #[(JV.int 2)])])
                break
            if jfall16 || JR.caseOf jsw16 #[(JV.str "PanelSpriteSlider::PanelSpriteSlider::SetValue")] then
                jfall16 := true
                let _ := (<- JR.call (<- JR.getField (<- JR.getInherited this "GDInstruction" "state") "panelControls") "set_2" #[l_layer, (<- JR.call this "n_1" #[(JV.int 2)])])
                break
            if jfall16 || JR.caseOf jsw16 #[(JV.str "PanelSpriteSlider::PanelSpriteSlider::Activate")] then
                jfall16 := true
                let _ := (<- JR.call (<- JR.getInherited this "GDInstruction" "state") "enableBehavior_3" #[l_layer, (JV.str "PanelSpriteSlider"), (<- JR.cor (<- JR.cor (<- JR.call (JV.str "yes") "equals_1" #[(<- JR.call this "p_1" #[(JV.int 1)])]) (do pure (<- JR.call (JV.str "oui") "equals_1" #[(<- JR.call this "p_1" #[(JV.int 1)])]))) (do pure (<- JR.callStatic "Boolean" "parseBoolean_1" #[(<- JR.call this "p_1" #[(JV.int 1)])])))])
                break
            if jfall16 || JR.caseOf jsw16 #[(JV.str "Checkbox::Checkbox::SetChecked")] then
                jfall16 := true
                let _ := (<- JR.call (<- JR.call l_layer "control_0" #[]) "setChecked_1" #[(<- JR.call this "copySetting_1" #[(JV.int 2)])])
                break
            if jfall16 || JR.caseOf jsw16 #[(JV.str "DraggableSliderControl::DraggableSliderControl::SetValue")] then
                jfall16 := true
                l_inputValue := (JR.asD (<- JR.callStatic "Math" "min_2" #[(<- JR.call this "n_1" #[(JV.int 2)]), (<- (do let jmap := (<- JR.getField (<- JR.getInherited this "GDInstruction" "state") "sliderMaximum"); let ja : Array JV := #[l_layer, (<- JR.getStatic "Double" "MAX_VALUE")]; if !(#["HashMap", "WeakHashMap", "Hashtable", "LinkedHashMap"].contains (<- JR.classNameOf jmap)) then JR.call jmap "getOrDefault_2" ja else do let jk := #[JR.arg ja 0]; let jv <- JR.call jmap "get_1" jk; if JR.truth (<- JR.eq jv JV.null) then (if JR.truth (<- JR.call jmap "containsKey_1" jk) then pure jv else pure (JR.arg ja 1)) else pure jv))]))
                let _ := (<- JR.call (<- JR.getField (<- JR.getInherited this "GDInstruction" "state") "sliderValues") "put_2" #[l_layer, l_inputValue])
                if JR.truth (<- JR.call (<- JR.getInherited this "GDInstruction" "state") "hasViewControl_1" #[l_layer]) then
                    let _ := (<- JR.call (<- JR.call l_layer "control_0" #[]) "setValue_1" #[l_inputValue])
                    pure ()
                break
            if jfall16 || JR.caseOf jsw16 #[(JV.str "DraggableSliderControl::DraggableSliderControl::SetValueMax")] then
                jfall16 := true
                if true then
                    let mut l_maximum : JV := (JR.asD (<- JR.call this "n_1" #[(JV.int 2)]))
                    let _ := (<- JR.call (<- JR.getField (<- JR.getInherited this "GDInstruction" "state") "sliderMaximum") "put_2" #[l_layer, l_maximum])
                    let _ := (<- JR.call (<- JR.getField (<- JR.getInherited this "GDInstruction" "state") "sliderValues") "put_2" #[l_layer, (<- JR.callStatic "Math" "min_2" #[l_maximum, (<- (do let jmap := (<- JR.getField (<- JR.getInherited this "GDInstruction" "state") "sliderValues"); let ja : Array JV := #[l_layer, (JV.double 0.0)]; if !(#["HashMap", "WeakHashMap", "Hashtable", "LinkedHashMap"].contains (<- JR.classNameOf jmap)) then JR.call jmap "getOrDefault_2" ja else do let jk := #[JR.arg ja 0]; let jv <- JR.call jmap "get_1" jk; if JR.truth (<- JR.eq jv JV.null) then (if JR.truth (<- JR.call jmap "containsKey_1" jk) then pure jv else pure (JR.arg ja 1)) else pure jv))])])
                    if JR.truth (<- JR.call (<- JR.getInherited this "GDInstruction" "state") "hasViewControl_1" #[l_layer]) then
                        let _ := (<- JR.call (<- JR.call l_layer "control_0" #[]) "setMaximum_1" #[l_maximum])
                        pure ()
                    break
                pure ()
            if jfall16 || JR.caseOf jsw16 #[(JV.str "BitmapText::SetTint")] then
                jfall16 := true
                let _ := (<- JR.call (<- JR.getField l_layer "bitmapText") "setTint_1" #[(<- JR.callStatic "GDInstruction" "tintColor_1" #[(<- JR.call this "s_1" #[(JV.int 1)])])])
                break
            if jfall16 || JR.caseOf jsw16 #[(JV.str "BitmapText::BitmapTextObject::SetText")] then
                jfall16 := true
                let _ := (<- JR.call (<- JR.getField l_layer "bitmapText") "setText_1" #[(<- JR.add ((<- JR.cond (<- JR.call (JV.str "+") "equals_1" #[(<- JR.call this "p_1" #[(JV.int 1)])]) (do pure (<- JR.call (<- JR.getField l_layer "bitmapText") "text_0" #[])) (do pure (JV.str "")))) (<- JR.call this "s_1" #[(JV.int 2)]))])
                break
            if jfall16 || JR.caseOf jsw16 #[(JV.str "BehaviorRemapper::RemapForPlatformer::SetCustom")] then
                jfall16 := true
                let _ := (<- JR.call (<- JR.getField (<- JR.getInherited this "GDInstruction" "state") "platforms") "mapControls_6" #[l_layer, (<- JR.call this "p_1" #[(JV.int 2)]), (<- JR.call this "p_1" #[(JV.int 3)]), (<- JR.call this "p_1" #[(JV.int 4)]), (<- JR.call this "p_1" #[(JV.int 5)]), (<- JR.call this "p_1" #[(JV.int 6)])])
                break
            if jfall16 || JR.caseOf jsw16 #[(JV.str "Recolorizer::SpriteRecolorizer::Recolorize")] then
                jfall16 := true
                pure ()
            if jfall16 || JR.caseOf jsw16 #[(JV.str "Recolorizer::PanelSpriteRecolorizer::Recolorize")] then
                jfall16 := true
                pure ()
            if jfall16 || JR.caseOf jsw16 #[(JV.str "Recolorizer::TiledSpriteRecolorizer::Recolorize")] then
                jfall16 := true
                let _ := (<- JR.call this "recolor_1" #[l_layer])
                break
            if jfall16 || JR.caseOf jsw16 #[(JV.str "Recolorizer::SpriteRecolorizer::ResetColor")] then
                jfall16 := true
                pure ()
            if jfall16 || JR.caseOf jsw16 #[(JV.str "Recolorizer::PanelSpriteRecolorizer::ResetColor")] then
                jfall16 := true
                pure ()
            if jfall16 || JR.caseOf jsw16 #[(JV.str "Recolorizer::TiledSpriteRecolorizer::ResetColor")] then
                jfall16 := true
                JR.setField l_layer "recolorizer" (<- JR.getStatic "GDRecolorizer" "EMPTY")
                break
            if jfall16 || JR.caseOf jsw16 #[(JV.str "ChangeColor")] then
                jfall16 := true
                l_tint := (JR.asI (<- JR.cond (<- JR.call (<- JR.call this "p_1" #[(JV.int 1)]) "contains_1" #[(JV.str "RandomColor::")]) (do pure ((<- JR.bor (JV.int (JR.wrapI 0xff000000)) (<- JR.call (<- JR.getInherited this "GDInstruction" "util") "Random_1" #[(JV.int (JR.wrapI 0xffffff))])))) (do pure (<- JR.callStatic "GDInstruction" "tintColor_1" #[(<- JR.call this "s_1" #[(JV.int 1)])]))))
                JR.setField (<- JR.getField l_layer "gdObject") "basicColor" (<- JR.call (<- JR.getInherited this "GDInstruction" "util") "createTint_1" #[l_tint])
                let _ := (<- JR.call l_layer "setBasicColor_1" #[(<- JR.getField (<- JR.getField l_layer "gdObject") "basicColor")])
                break
            if jfall16 || JR.caseOf jsw16 #[(JV.str "ResizableCapability::ResizableBehavior::SetWidth")] then
                jfall16 := true
                pure ()
            if jfall16 || JR.caseOf jsw16 #[(JV.str "ResizableCapability::ResizableBehavior::SetHeight")] then
                jfall16 := true
                l_changeWidth := (<- JR.call (<- JR.getField this "type") "endsWith_1" #[(JV.str "::SetWidth")])
                l_dimension := (JR.asI (<- JR.callStatic "Math" "max_2" #[(JV.int 0), (JR.toI (<- JR.callStatic "Math" "round_1" #[(<- JR.call this "adjusted_2" #[(<- JR.cond l_changeWidth (do pure (<- JR.getField (<- JR.getField l_layer "gdObject") "width")) (do pure (<- JR.getField (<- JR.getField l_layer "gdObject") "height"))), (JV.int 2)])]))]))
                let _ := (<- JR.call (<- JR.getField l_layer "gdObject") "updateSize_2" #[(<- JR.cond l_changeWidth (do pure l_dimension) (do pure (<- JR.getField (<- JR.getField l_layer "gdObject") "width"))), (<- JR.cond l_changeWidth (do pure (<- JR.getField (<- JR.getField l_layer "gdObject") "height")) (do pure l_dimension))])
                let _ := (<- JR.call l_layer "updateSize_0" #[])
                break
            if jfall16 || JR.caseOf jsw16 #[(JV.str "TiledSpriteObject::Width")] then
                jfall16 := true
                let _ := (<- JR.call (<- JR.getField l_layer "gdObject") "updateSize_2" #[(<- JR.callStatic "Math" "max_2" #[(JV.int 0), (JR.toI (<- JR.callStatic "Math" "round_1" #[(<- JR.call this "adjusted_2" #[(<- JR.getField (<- JR.getField l_layer "gdObject") "width"), (JV.int 1)])]))]), (<- JR.getField (<- JR.getField l_layer "gdObject") "height")])
                let _ := (<- JR.call l_layer "updateSize_0" #[])
                break
            if jfall16 || JR.caseOf jsw16 #[(JV.str "OpacityCapability::OpacityBehavior::SetValue")] then
                jfall16 := true
                pure ()
            if jfall16 || JR.caseOf jsw16 #[(JV.str "TiledSpriteObject::SetOpacity")] then
                jfall16 := true
                pure ()
            if jfall16 || JR.caseOf jsw16 #[(JV.str "PanelSpriteButton::PanelSpriteButton::SetOpacity")] then
                jfall16 := true
                pure ()
            if jfall16 || JR.caseOf jsw16 #[(JV.str "BitmapText::BitmapTextObject::SetOpacity")] then
                jfall16 := true
                pure ()
            if jfall16 || JR.caseOf jsw16 #[(JV.str "Opacity")] then
                jfall16 := true
                l_operatorIndex := (JR.asI (<- JR.cond (<- JR.call (<- JR.getField this "type") "equals_1" #[(JV.str "OpacityCapability::OpacityBehavior::SetValue")]) (do pure (JV.int 2)) (do pure (JV.int 1))))
                l_value := (JR.asD (<- JR.call this "n_1" #[(<- JR.add l_operatorIndex (JV.int 1))]))
                l_opacity := (JR.asD (JV.double 0.0))
                let jsw20 : JV := (<- JR.call this "p_1" #[l_operatorIndex])
                let mut jfall20 := false
                repeat
                    if jfall20 || JR.caseOf jsw20 #[(JV.str "+")] then
                        jfall20 := true
                        l_opacity := (<- JR.add (<- JR.getField (<- JR.getField l_layer "gdObject") "opacity") l_value)
                        break
                    if jfall20 || JR.caseOf jsw20 #[(JV.str "-")] then
                        jfall20 := true
                        l_opacity := (<- JR.sub (<- JR.getField (<- JR.getField l_layer "gdObject") "opacity") l_value)
                        break
                    if jfall20 || JR.caseOf jsw20 #[(JV.str "*")] then
                        jfall20 := true
                        l_opacity := (<- JR.mul (<- JR.getField (<- JR.getField l_layer "gdObject") "opacity") l_value)
                        break
                    if jfall20 || JR.caseOf jsw20 #[(JV.str "/")] then
                        jfall20 := true
                        l_opacity := (<- JR.cond (<- JR.eq l_value (JV.double 0.0)) (do pure (<- JR.getField (<- JR.getField l_layer "gdObject") "opacity")) (do pure (<- JR.div (<- JR.getField (<- JR.getField l_layer "gdObject") "opacity") l_value)))
                        break
                    if jfall20 || !(JR.caseOf jsw20 #[(JV.str "+"), (JV.str "-"), (JV.str "*"), (JV.str "/")]) then
                        jfall20 := true
                        l_opacity := l_value
                        pure ()
                    break
                JR.setField (<- JR.getField l_layer "gdObject") "opacity" (JR.toF (<- JR.callStatic "Math" "max_2" #[(JV.int 0), (<- JR.callStatic "Math" "min_2" #[(JV.int 255), l_opacity])]))
                let _ := (<- JR.call l_layer "updateGDObject_1" #[(<- JR.getField (<- JR.getField (<- JR.getInherited this "GDInstruction" "util") "globalsGameTickTimeDelayHelper") "timeDelta")])
                break
            if jfall16 || JR.caseOf jsw16 #[(JV.str "ScalableCapability::ScalableBehavior::SetValue")] then
                jfall16 := true
                l_scale := (JR.asF (JR.toF (<- JR.call this "adjusted_2" #[(<- JR.getField (<- JR.getField l_layer "gdObject") "scaleX"), (JV.int 2)])))
                JR.setField (<- JR.getField l_layer "gdObject") "scaleX" l_scale
                JR.setField (<- JR.getField l_layer "gdObject") "scaleY" l_scale
                let _ := (<- JR.call l_layer "setScalable_0" #[])
                let _ := (<- JR.call l_layer "updateGDObject_1" #[(<- JR.getField (<- JR.getField (<- JR.getInherited this "GDInstruction" "util") "globalsGameTickTimeDelayHelper") "timeDelta")])
                break
            if jfall16 || JR.caseOf jsw16 #[(JV.str "Rotate")] then
                jfall16 := true
                let _ := (<- JR.call (<- JR.getField (<- JR.getInherited this "GDInstruction" "state") "eventForces") "rotate_2" #[l_layer, (<- JR.mul (<- JR.call this "n_1" #[(JV.int 1)]) (<- JR.call (<- JR.getInherited this "GDInstruction" "util") "TimeDelta_0" #[]))])
                break
            if jfall16 || JR.caseOf jsw16 #[(JV.str "ChangeDirection")] then
                jfall16 := true
                pure ()
            if jfall16 || JR.caseOf jsw16 #[(JV.str "SetAngle")] then
                jfall16 := true
                l_delta := (JR.asD (<- JR.call this "n_1" #[(JV.int 2)]))
                l_previous := (JR.asS (<- JR.call (<- JR.getField l_layer "gdObject") "Angle_0" #[]))
                let _ := (<- JR.call (<- JR.getField l_layer "gdObject") "setAngle_2" #[(JR.toS ((<- JR.cond (<- JR.call (JV.str "+") "equals_1" #[(<- JR.call this "p_1" #[(JV.int 1)])]) (do pure (<- JR.add (JR.toD l_previous) l_delta)) (do pure (<- JR.cond (<- JR.call (JV.str "-") "equals_1" #[(<- JR.call this "p_1" #[(JV.int 1)])]) (do pure (<- JR.sub (JR.toD l_previous) l_delta)) (do pure l_delta)))))), l_layer])
                break
            if jfall16 || JR.caseOf jsw16 #[(JV.str "Arreter")] then
                jfall16 := true
                pure ()
            if jfall16 || JR.caseOf jsw16 #[(JV.str "ClearForces")] then
                jfall16 := true
                let _ := (<- JR.call (<- JR.getField (<- JR.getInherited this "GDInstruction" "state") "eventForces") "stop_1" #[l_layer])
                break
            if jfall16 || JR.caseOf jsw16 #[(JV.str "SetStringObjectVariable")] then
                jfall16 := true
                l_prefix := (<- JR.cond (<- JR.cand (<- JR.call (JV.str "+") "equals_1" #[(<- JR.call this "p_1" #[(JV.int 2)])]) (do pure (<- JR.call (<- JR.getInherited this "GDInstruction" "variables") "has_2" #[(<- JR.getField l_layer "gdObject"), (<- JR.call this "p_1" #[(JV.int 1)])]))) (do pure (<- JR.call (<- JR.call (<- JR.getInherited this "GDInstruction" "variables") "get_2" #[(<- JR.getField l_layer "gdObject"), (<- JR.call this "p_1" #[(JV.int 1)])]) "toString_0" #[])) (do pure (JV.str "")))
                let _ := (<- JR.call (<- JR.getInherited this "GDInstruction" "variables") "set_3" #[(<- JR.getField l_layer "gdObject"), (<- JR.call this "p_1" #[(JV.int 1)]), (<- JR.concat l_prefix (<- JR.call this "s_1" #[(JV.int 3)]))])
                break
            if jfall16 || JR.caseOf jsw16 #[(JV.str "CancellableDraggable::CancellableDraggable::CancelLastDragging")] then
                jfall16 := true
                pure ()
            if jfall16 || JR.caseOf jsw16 #[(JV.str "CancellableDraggable::CancellableDraggable::CancelLastDraggingS")] then
                jfall16 := true
                if JR.truth (<- JR.cor (<- JR.eq (<- JR.call (<- JR.getInherited this "GDInstruction" "selection") "size_0" #[]) (JV.int 1)) (do pure (<- JR.call (<- JR.getInherited this "GDInstruction" "state") "dropped_1" #[l_layer]))) then
                    let mut l_milliseconds : JV := (JR.asD (<- JR.mul (<- JR.call this "n_1" #[(JV.int 2)]) (JR.toD ((<- JR.cond (<- JR.call (<- JR.getField this "type") "endsWith_1" #[(JV.str "DraggingS")]) (do pure (JV.int 1000)) (do pure (JV.int 1)))))))
                    let _ := (<- JR.call (<- JR.getInherited this "GDInstruction" "state") "cancelDrag_3" #[l_layer, (<- JR.callStatic "Math" "round_1" #[l_milliseconds]), (<- JR.call this "s_1" #[(JV.int 3)])])
                    pure ()
                break
            if jfall16 || JR.caseOf jsw16 #[(JV.str "Sticker::Sticker::Unstick")] then
                jfall16 := true
                let _ := (<- JR.call (<- JR.getInherited this "GDInstruction" "state") "unstick_1" #[l_layer])
                break
            if jfall16 || JR.caseOf jsw16 #[(JV.str "Sticker::Sticker::Stick")] then
                jfall16 := true
                l_bases := (<- JR.new "ArrayList" #[])
                let _ := (<- JR.callInherited this "GDInstruction" "collect_2" #[(<- JR.call this "p_1" #[(JV.int 2)]), l_bases])
                if JR.truth (JR.not (<- JR.call l_bases "isEmpty_0" #[])) then
                    let mut l_base : JV := (<- JR.callInherited this "GDInstruction" "sourceLayer_1" #[l_bases])
                    if JR.truth (<- JR.cand (<- JR.gt (<- JR.alen (<- JR.getInherited this "GDInstruction" "instanceFilters")) (JV.int 0)) (do pure (<- JR.gt (<- JR.call l_bases "size_0" #[]) (JV.int 1)))) then
                        for jeach98 in (<- JR.elements l_bases) do
                            let mut l_candidate : JV := jeach98
                            if JR.truth (<- JR.callStatic "GDInstruction" "intersects_2" #[l_layer, l_candidate]) then
                                l_base := l_candidate
                                break
                            pure ()
                        pure ()
                    let _ := (<- JR.call (<- JR.getInherited this "GDInstruction" "state") "stick_2" #[l_layer, l_base])
                    pure ()
                break
            if jfall16 || JR.caseOf jsw16 #[(JV.str "SetObjectVariableAsBoolean")] then
                jfall16 := true
                pure ()
            if jfall16 || JR.caseOf jsw16 #[(JV.str "SetBooleanObjectVariable")] then
                jfall16 := true
                if JR.truth (<- JR.call (JV.str "Toggle") "equalsIgnoreCase_1" #[(<- JR.call this "p_1" #[(JV.int 2)])]) then
                    let _ := (<- JR.call this "toggle_2" #[(<- JR.getField l_layer "gdObject"), (<- JR.call this "p_1" #[(JV.int 1)])])
                    pure ()
                else
                    let _ := (<- JR.call (<- JR.getInherited this "GDInstruction" "variables") "set_3" #[(<- JR.getField l_layer "gdObject"), (<- JR.call this "p_1" #[(JV.int 1)]), (<- JR.cor (<- JR.callStatic "Boolean" "parseBoolean_1" #[(<- JR.call this "p_1" #[(JV.int 2)])]) (do pure (<- JR.call (JV.str "yes") "equals_1" #[(<- JR.call this "p_1" #[(JV.int 2)])])))])
                    pure ()
                break
            if jfall16 || JR.caseOf jsw16 #[(JV.str "ToggleObjectVariableAsBoolean")] then
                jfall16 := true
                let _ := (<- JR.call this "toggle_2" #[(<- JR.getField l_layer "gdObject"), (<- JR.call this "p_1" #[(JV.int 1)])])
                break
            if jfall16 || JR.caseOf jsw16 #[(JV.str "PushStringToObjectVariable")] then
                jfall16 := true
                let _ := (<- JR.call (<- JR.getInherited this "GDInstruction" "variables") "pushString_3" #[(<- JR.getField l_layer "gdObject"), (<- JR.call this "p_1" #[(JV.int 1)]), (<- JR.call this "s_1" #[(JV.int 2)])])
                break
            if jfall16 || JR.caseOf jsw16 #[(JV.str "ObjectVariableRemoveAt")] then
                jfall16 := true
                let _ := (<- JR.call (<- JR.getInherited this "GDInstruction" "variables") "resize_5" #[(<- JR.getField l_layer "gdObject"), (<- JR.call this "p_1" #[(JV.int 1)]), (JR.toI (<- JR.call this "n_1" #[(JV.int 2)])), (JV.int 0), (JV.bool false)])
                break
            if jfall16 || JR.caseOf jsw16 #[(JV.str "PushNumberToObjectVariable")] then
                jfall16 := true
                let _ := (<- JR.call (<- JR.getInherited this "GDInstruction" "variables") "resize_5" #[(<- JR.getField l_layer "gdObject"), (<- JR.call this "p_1" #[(JV.int 1)]), (JV.int 0), (<- JR.call this "n_1" #[(JV.int 2)]), (JV.bool true)])
                break
            if jfall16 || !(JR.caseOf jsw16 #[(JV.str "PlayingCard::PlayingCard::SetCardId"), (JV.str "GamepadTester::GamepadTester::SetPlayerId"), (JV.str "Player::PlayerBehavior::PutBomb"), (JV.str "Player::PlayerBehavior::AllowToWalkOnBomb"), (JV.str "Player::PlayerBehavior::SeparateFromBomb"), (JV.str "ObjectStack::ObjectStack::MoveInto"), (JV.str "ObjectStack::ObjectStack::AddOnTop"), (JV.str "ObjectStack::ObjectStack::Remove"), (JV.str "ObjectStack::ObjectStack::Clear"), (JV.str "ObjectStack::ObjectStack::Shuffle"), (JV.str "ThreeDFlip::ThreeDFlip::Flip"), (JV.str "ThreeDFlip::ThreeDFlip::FlipToSecond"), (JV.str "ObjectSpawner::ObjectSpawner::SetSpawnerCapacity"), (JV.str "ObjectSpawner::ObjectSpawner::SetSpawnPeriod"), (JV.str "ObjectSpawner::ObjectSpawner::SpawnObject"), (JV.str "FlipX"), (JV.str "FlippableCapability::FlippableBehavior::FlipX"), (JV.str "FlippableCapability::FlippableBehavior::FlipY"), (JV.str "MarchingSquares::MarchingSquaresBehavior::ClearField"), (JV.str "MarchingSquares::MarchingSquaresBehavior::SetCellWidth"), (JV.str "MarchingSquares::MarchingSquaresBehavior::SetCellHeight"), (JV.str "MarchingSquares::MarchingSquaresBehavior::SetFillOutside"), (JV.str "MarchingSquares::MarchingSquaresBehavior::SetThreshold"), (JV.str "MarchingSquares::MarchingSquaresBehavior::MergeField"), (JV.str "MarchingSquares::MarchingSquaresBehavior::TransformField"), (JV.str "MarchingSquares::MarchingSquaresBehavior::FloodFrom"), (JV.str "MarchingSquares::MarchingSquaresBehavior::UpsidedownFloodFrom"), (JV.str "Territory::Territory::Initialize"), (JV.str "PathPainter::PathPainter::DrawPathOnField"), (JV.str "PathPainter::PathPainter::Abort"), (JV.str "PathPainter::PathPainter::Reset"), (JV.str "SpriteToggleSwitch::SpriteToggleSwitch::ToggleChecked"), (JV.str "MarchingSquares::MarchingSquaresBehavior::ClampField"), (JV.str "MarchingSquares::MarchingSquaresBehavior::SetGridValue"), (JV.str "MarchingSquares::MarchingSquaresBehavior::AddHill"), (JV.str "MarchingSquares::MarchingSquaresBehavior::AddLine"), (JV.str "MarchingSquares::MarchingSquaresBehavior::AddDisk"), (JV.str "MarchingSquares::MarchingSquaresBehavior::MaskDisk"), (JV.str "MarchingSquares::MarchingSquaresBehavior::DrawField"), (JV.str "MarchingSquares::MarchingSquaresBehavior::UpdateHitboxes"), (JV.str "SnapToGrid::SnapObjectToVirtualGrid"), (JV.str "PrimitiveDrawing::OutlineOpacity"), (JV.str "PrimitiveDrawing::OutlineSize"), (JV.str "PrimitiveDrawing::Rectangle"), (JV.str "PrimitiveDrawing::FillOpacity"), (JV.str "PrimitiveDrawing::OutlineColor"), (JV.str "PrimitiveDrawing::FillColor"), (JV.str "PrimitiveDrawing::LineV2"), (JV.str "PrimitiveDrawing::Line"), (JV.str "PrimitiveDrawing::Circle"), (JV.str "Physics2::AddDistanceJoint"), (JV.str "Physics2::AddRevoluteJointBetweenTwoBodies"), (JV.str "Physics2::AddPrismaticJoint"), (JV.str "Physics2::AddPulleyJoint"), (JV.str "Physics2::AddGearJoint"), (JV.str "Physics2::AddWheelJoint"), (JV.str "Physics2::AddWeldJoint"), (JV.str "Physics2::AddRopeJoint"), (JV.str "Physics2::AddFrictionJoint"), (JV.str "Physics2::AddMotorJoint"), (JV.str "Physics2::AddMouseJoint"), (JV.str "Physics2::AddRevoluteJoint"), (JV.str "Physics2::SetFixedRotation"), (JV.str "Physics2::SetDynamic"), (JV.str "Physics2::SetStatic"), (JV.str "Physics2::LinearVelocityX"), (JV.str "Physics2::LinearVelocityY"), (JV.str "Physics2::LinearVelocityAngle"), (JV.str "Physics2::LinearDamping"), (JV.str "Physics2::ApplyForce"), (JV.str "Physics2::ApplyPolarImpulse"), (JV.str "Physics2::ApplyPolarForce"), (JV.str "Physics2::ApplyTorque"), (JV.str "Physics2::ApplyImpulse"), (JV.str "Physics2::ApplyImpulseTowardPosition"), (JV.str "Physics2::ApplyForceTowardPosition"), (JV.str "ActivateBehavior"), (JV.str "PanelSpriteButton::PanelSpriteButton::Activate"), (JV.str "SpriteMultitouchJoystick::SpriteMultitouchJoystick::ActivateControl"), (JV.str "SpriteMultitouchJoystick::SpriteMultitouchJoystick::TeleportAndPress"), (JV.str "TileMap::SetAnimationSpeedScale"), (JV.str "TileMap::SetDisplayMode"), (JV.str "TileMap::SetLayerIndex"), (JV.str "TileMap::SetTilemapJsonFile"), (JV.str "TopDownMovementBehavior::IgnoreDefaultControls"), (JV.str "TopDownMovementBehavior::MaxSpeed"), (JV.str "TopDownMovementBehavior::Deceleration"), (JV.str "TopDownMovementBehavior::SimulateLeftKey"), (JV.str "TopDownMovementBehavior::SimulateRightKey"), (JV.str "TopDownMovementBehavior::SimulateUpKey"), (JV.str "TopDownMovementBehavior::SimulateDownKey"), (JV.str "TopDownMovementBehavior::SimulateControl"), (JV.str "AdvancedJump::HorizontalDash::SimulateDashKey"), (JV.str "AdvancedJump::DiveDash::SimulateDiveKey"), (JV.str "HedgehogPlatformer::HedgehogCharacter::SimulateLeftKey"), (JV.str "HedgehogPlatformer::HedgehogCharacter::SimulateRightKey"), (JV.str "HedgehogPlatformer::HedgehogCharacter::SimulateJumpKey"), (JV.str "HedgehogPlatformer::HedgehogCharacterRolling::SimulateSpindashOrJumpKey"), (JV.str "PlatformBehavior::SimulateLeftKey"), (JV.str "PlatformBehavior::SimulateRightKey"), (JV.str "PlatformBehavior::SimulateUpKey"), (JV.str "PlatformBehavior::SimulateDownKey"), (JV.str "PlatformBehavior::SimulateLadderKey"), (JV.str "PlatformBehavior::SimulateJumpKey"), (JV.str "Tween::StopTween"), (JV.str "Tween::TweenBehavior::AddObjectVariableTween3"), (JV.str "Tween::TweenBehavior::AddObjectOpacityTween3"), (JV.str "Tween::TweenBehavior::AddObjectOpacityTween2"), (JV.str "Tween::AddObjectOpacityTween"), (JV.str "Tween::TweenBehavior::AddObjectScaleTween2"), (JV.str "Tween::AddObjectScaleTween"), (JV.str "Tween::AddObjectAngleTween"), (JV.str "Tween::TweenBehavior::AddObjectPositionTween2"), (JV.str "Tween::AddObjectPositionTween"), (JV.str "Tween::TweenBehavior::AddObjectPositionXTween2"), (JV.str "Tween::TweenBehavior::AddObjectPositionYTween2"), (JV.str "Tween::AddObjectPositionXTween"), (JV.str "Tween::AddObjectPositionYTween"), (JV.str "SetCenter"), (JV.str "SetCenterX"), (JV.str "SetCenterY"), (JV.str "PlatformBehavior::MaxSpeed"), (JV.str "SpineObject::SpineObject::SetAnimation"), (JV.str "ChangeAnimationSpeedScale"), (JV.str "AnimatableCapability::AnimatableBehavior::SetSpeedScale"), (JV.str "Show"), (JV.str "Hide"), (JV.str "PauseAnimation"), (JV.str "AnimatableCapability::AnimatableBehavior::PauseAnimation"), (JV.str "PlayAnimation"), (JV.str "AnimatableCapability::AnimatableBehavior::PlayAnimation"), (JV.str "ChangeSprite"), (JV.str "ChangeAnimation"), (JV.str "AnimatableCapability::AnimatableBehavior::SetIndex"), (JV.str "AnimatableCapability::AnimatableBehavior::SetName"), (JV.str "SetAnimationName"), (JV.str "TextContainerCapability::TextContainerBehavior::SetValue"), (JV.str "TextInput::TextInputObject::SetText"), (JV.str "TextObject::String"), (JV.str "PlatformBehavior::JumpSpeed"), (JV.str "PlatformBehavior::Gravity"), (JV.str "PlatformBehavior::MaxFallingSpeed"), (JV.str "PlatformBehavior::JumpSustainTime"), (JV.str "PlatformerTrajectory::PlatformerEvaluator::SetJumpHeight"), (JV.str "PlatformerTrajectory::PlatformerEvaluator::DrawJump"), (JV.str "PrimitiveDrawing::Drawer::ClearShapes"), (JV.str "PlatformBehavior::SetCanJump"), (JV.str "PlatformBehavior::SimulateControl"), (JV.str "ChangeLayer"), (JV.str "SetXY"), (JV.str "MettreXY"), (JV.str "SetX"), (JV.str "SetY"), (JV.str "MettreX"), (JV.str "MettreY"), (JV.str "VideoAction::Play"), (JV.str "VideoAction::Pause"), (JV.str "VideoAction::Mute"), (JV.str "VideoAction::Loop"), (JV.str "VideoAction::SetVolume"), (JV.str "VideoAction::SetTime"), (JV.str "ModVarObjet"), (JV.str "SetNumberObjectVariable"), (JV.str "Bounce::Bounce::BounceOff"), (JV.str "Bounce::Bounce::BounceOffHorizontally"), (JV.str "Bounce::Bounce::BounceOffVertically"), (JV.str "PanelSpriteContinuousBar::PanelSpriteContinuousBar::SetMaxValue"), (JV.str "PanelSpriteContinuousBar::PanelSpriteContinuousBar::SetValue"), (JV.str "ResourceBar::ResourceBar::SetValue"), (JV.str "AbilityBar::AbilityBar::AddAbility"), (JV.str "AbilityBar::AbilityBar::SetLocked"), (JV.str "AbilityBar::AbilityBar::SetHighlighted"), (JV.str "AbilityBar::AbilityBar::ResetAllCooldowns"), (JV.str "ScoreCounter::ScoreCounter::SetScore"), (JV.str "PanelSpriteButton::PanelSpriteButton::SetLabelText"), (JV.str "TextObject::Text::SetFontSize"), (JV.str "TextObject::Scale"), (JV.str "TextObject::WrappingWidth"), (JV.str "BBText::SetWrappingWidth"), (JV.str "BBText::SetColor"), (JV.str "OrbitingObjects::OrbitingObjectEmitter::SetRadiusX"), (JV.str "OrbitingObjects::OrbitingObjectEmitter::SetRadiusY"), (JV.str "OrbitingObjects::OrbitingObjectEmitter::SetQuantity"), (JV.str "OrbitingObjects::OrbitingObjectEmitter::SetOrbitAngularSpeed"), (JV.str "OrbitingObjects::OrbitingObjectEmitter::SetSpiningSpeed"), (JV.str "OrbitingObjects::OrbitingObjectEmitter::AnimateOrbitingObjects"), (JV.str "ScalableCapability::ScalableBehavior::SetY"), (JV.str "ChangeScaleHeight"), (JV.str "ScalableCapability::ScalableBehavior::SetX"), (JV.str "ChangeScaleWidth"), (JV.str "ChangeScale"), (JV.str "LevelSelector::LevelSelector::SetUnlockedLevelCount"), (JV.str "LevelSelector::LevelSelector::SetStarsFromArray"), (JV.str "LevelSelector::LevelSelector::GoToPageOfLevel"), (JV.str "SetZOrder"), (JV.str "ChangePlan"), (JV.str "Health::Health::Hit"), (JV.str "Health::Health::SetHealth"), (JV.str "Turret::Turret::MoveClockwise"), (JV.str "Turret::Turret::MoveCounterClockwise"), (JV.str "Turret::Turret::MoveToward"), (JV.str "Turret::Turret::SetAimingAngleToward"), (JV.str "Turret::Turret::SetAimingAngle"), (JV.str "PutAroundObject"), (JV.str "PutAroundPosition"), (JV.str "MagneticEffect::MagneticEffect::StopAttraction"), (JV.str "MagneticEffect::MagneticEffect::Attraction"), (JV.str "RectangleMovement::RectangleMovement::ToogleClockwise"), (JV.str "RectangleMovement::RectangleMovement::TeleportToCorner"), (JV.str "RectangleMovement::RectangleMovement::SetLeft"), (JV.str "RectangleMovement::RectangleMovement::SetRight"), (JV.str "RectangleMovement::RectangleMovement::SetTop"), (JV.str "RectangleMovement::RectangleMovement::SetBottom"), (JV.str "RectangleMovement::RectangleMovement::SetHorizontalEdgeDuration"), (JV.str "RectangleMovement::RectangleMovement::SetVerticalEdgeDuration"), (JV.str "CurvedMovement::SpeedPathMovement::SetPath"), (JV.str "CurvedMovement::SpeedPathMovement::SetPositionOnPath"), (JV.str "CurvedMovement::SpeedPathMovement::AccelarateAt"), (JV.str "TourneVers"), (JV.str "AddForceTowardObject"), (JV.str "AddForceVers"), (JV.str "AddForceAL"), (JV.str "AddForceXY"), (JV.str "Delete"), (JV.str "PauseObjectTimer"), (JV.str "UnPauseObjectTimer"), (JV.str "RemoveObjectTimer"), (JV.str "ResetObjectTimer"), (JV.str "DrawPathfinding::DrawPathfinding::DrawPathfinding"), (JV.str "PathfindingBehavior::MaxSpeed"), (JV.str "CharacterMovement::ChooseAnimationDirection"), (JV.str "NavMeshPathfinding::MoveTo"), (JV.str "PathfindingBehavior::SetDestination"), (JV.str "MultitouchJoystick::MultitouchJoystick::ActivateJoystick"), (JV.str "RotateTowardAngle"), (JV.str "TiledUnitsBar::TiledUnitsBar::SetValue"), (JV.str "TiledSpriteObject::XOffset"), (JV.str "TiledSpriteObject::YOffset"), (JV.str "SeparateFromObjects"), (JV.str "AddForceTowardPosition"), (JV.str "TourneVersPos"), (JV.str "RotateTowardPosition"), (JV.str "SpriteToggleSwitch::SpriteToggleSwitch::SetChecked"), (JV.str "DraggablePhysics::DraggablePhysics::SetMouseButton"), (JV.str "DraggablePhysics::DraggablePhysics::ReleaseDrag"), (JV.str "DraggablePhysics::DraggablePhysics::SetMaxForce"), (JV.str "DraggablePhysics::DraggablePhysics::SetFrequency"), (JV.str "DraggablePhysics::DraggablePhysics::SetDamping"), (JV.str "FaceForward::FaceForward::SetRotationSpeed"), (JV.str "PanelSpriteSlider::PanelSpriteSlider::SetValue"), (JV.str "PanelSpriteSlider::PanelSpriteSlider::Activate"), (JV.str "Checkbox::Checkbox::SetChecked"), (JV.str "DraggableSliderControl::DraggableSliderControl::SetValue"), (JV.str "DraggableSliderControl::DraggableSliderControl::SetValueMax"), (JV.str "BitmapText::SetTint"), (JV.str "BitmapText::BitmapTextObject::SetText"), (JV.str "BehaviorRemapper::RemapForPlatformer::SetCustom"), (JV.str "Recolorizer::SpriteRecolorizer::Recolorize"), (JV.str "Recolorizer::PanelSpriteRecolorizer::Recolorize"), (JV.str "Recolorizer::TiledSpriteRecolorizer::Recolorize"), (JV.str "Recolorizer::SpriteRecolorizer::ResetColor"), (JV.str "Recolorizer::PanelSpriteRecolorizer::ResetColor"), (JV.str "Recolorizer::TiledSpriteRecolorizer::ResetColor"), (JV.str "ChangeColor"), (JV.str "ResizableCapability::ResizableBehavior::SetWidth"), (JV.str "ResizableCapability::ResizableBehavior::SetHeight"), (JV.str "TiledSpriteObject::Width"), (JV.str "OpacityCapability::OpacityBehavior::SetValue"), (JV.str "TiledSpriteObject::SetOpacity"), (JV.str "PanelSpriteButton::PanelSpriteButton::SetOpacity"), (JV.str "BitmapText::BitmapTextObject::SetOpacity"), (JV.str "Opacity"), (JV.str "ScalableCapability::ScalableBehavior::SetValue"), (JV.str "Rotate"), (JV.str "ChangeDirection"), (JV.str "SetAngle"), (JV.str "Arreter"), (JV.str "ClearForces"), (JV.str "SetStringObjectVariable"), (JV.str "CancellableDraggable::CancellableDraggable::CancelLastDragging"), (JV.str "CancellableDraggable::CancellableDraggable::CancelLastDraggingS"), (JV.str "Sticker::Sticker::Unstick"), (JV.str "Sticker::Sticker::Stick"), (JV.str "SetObjectVariableAsBoolean"), (JV.str "SetBooleanObjectVariable"), (JV.str "ToggleObjectVariableAsBoolean"), (JV.str "PushStringToObjectVariable"), (JV.str "ObjectVariableRemoveAt"), (JV.str "PushNumberToObjectVariable")]) then
                jfall16 := true
                l_effect := (<- JR.call this "s_1" #[(JV.int 1)])
                if JR.truth (JR.not (<- JR.call (<- JR.getField l_layer "gdObject") "hasEffect_1" #[l_effect])) then
                    return JV.null
                l_effects := (<- JR.call (<- JR.getInherited this "GDInstruction" "state") "effects_1" #[l_layer])
                if JR.truth (<- JR.call (<- JR.getField this "type") "equals_1" #[(JV.str "EnableEffect")]) then
                    let _ := (<- JR.call l_effects "put_2" #[l_effect, (<- JR.callStatic "Boolean" "toString_1" #[(<- JR.cor (<- JR.call (JV.str "yes") "equals_1" #[(<- JR.call this "p_1" #[(JV.int 2)])]) (do pure (<- JR.call (JV.str "oui") "equals_1" #[(<- JR.call this "p_1" #[(JV.int 2)])])))])])
                    pure ()
                else
                    let _ := (<- JR.call l_effects "put_2" #[(<- JR.concat (<- JR.concat l_effect (JV.str "/")) (<- JR.call this "s_1" #[(JV.int 2)])), (<- JR.cond (<- JR.call (<- JR.getField this "type") "equals_1" #[(JV.str "SetEffectDoubleParameter")]) (do pure (<- JR.callStatic "Double" "toString_1" #[(<- JR.call this "n_1" #[(JV.int 3)])])) (do pure (<- JR.call this "s_1" #[(JV.int 3)])))])
                    pure ()
                let _ := (<- JR.call this "applyEffectColor_3" #[l_layer, l_effect, l_effects])
                pure ()
            break
        pure ()
    pure JV.null


def m_tintColor_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_color : JV := (JR.arg jargs 0)
    if JR.truth (<- JR.cand (<- JR.eq (<- JR.call l_color "length_0" #[]) (JV.int 7)) (do pure (<- JR.call l_color "startsWith_1" #[(JV.str "#")]))) then
        return (JR.asI (<- JR.bor (JV.int (JR.wrapI 0xff000000)) (<- JR.callStatic "Integer" "parseInt_2" #[(<- JR.call l_color "substring_1" #[(JV.int 1)]), (JV.int 16)])))
    let mut l_first : JV := (JR.asI (<- JR.call l_color "indexOf_1" #[(JV.char 59)]))
    let mut l_last : JV := (JR.asI (<- JR.call l_color "lastIndexOf_1" #[(JV.char 59)]))
    if JR.truth (<- JR.cor (<- JR.lt l_first (JV.int 1)) (do pure (<- JR.le l_last l_first))) then
        throw (<- JR.new "NumberFormatException" #[l_color])
    return (JR.asI (<- JR.call (<- JR.callStatic "BasicColorUtil" "getInstance_0" #[]) "getARGB_4" #[(JV.int 255), (<- JR.callStatic "Integer" "parseInt_1" #[(<- JR.call (<- JR.call l_color "substring_2" #[(JV.int 0), l_first]) "trim_0" #[])]), (<- JR.callStatic "Integer" "parseInt_1" #[(<- JR.call (<- JR.call l_color "substring_2" #[(<- JR.add l_first (JV.int 1)), l_last]) "trim_0" #[])]), (<- JR.callStatic "Integer" "parseInt_1" #[(<- JR.call (<- JR.call l_color "substring_1" #[(<- JR.add l_last (JV.int 1))]) "trim_0" #[])])]))


def m_applyEffectColor_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_layer : JV := (JR.arg jargs 0)
    let mut l_effect : JV := (JR.arg jargs 1)
    let mut l_effects : JV := (JR.arg jargs 2)
    let mut l_color : JV := (<- (do let jmap := l_effects; let ja : Array JV := #[(<- JR.concat l_effect (JV.str "/color")), (JV.str "")]; if !(#["HashMap", "WeakHashMap", "Hashtable", "LinkedHashMap"].contains (<- JR.classNameOf jmap)) then JR.call jmap "getOrDefault_2" ja else do let jk := #[JR.arg ja 0]; let jv <- JR.call jmap "get_1" jk; if JR.truth (<- JR.eq jv JV.null) then (if JR.truth (<- JR.call jmap "containsKey_1" jk) then pure jv else pure (JR.arg ja 1)) else pure jv))
    if JR.truth (<- JR.call (JV.str "false") "equals_1" #[(<- JR.call l_effects "get_1" #[l_effect])]) then
        if JR.truth (<- JR.cand (<- JR.call l_effect "equals_1" #[(<- JR.call l_effects "get_1" #[(JV.str "/activeColor")])]) (do pure (<- JR.call (<- JR.getField (<- JR.getInherited this "GDInstruction" "state") "originalColors") "containsKey_1" #[l_layer]))) then
            JR.setField (<- JR.getField l_layer "gdObject") "basicColor" (<- JR.call (<- JR.getField (<- JR.getInherited this "GDInstruction" "state") "originalColors") "remove_1" #[l_layer])
            let _ := (<- JR.call l_layer "setBasicColor_1" #[(<- JR.getField (<- JR.getField l_layer "gdObject") "basicColor")])
            let _ := (<- JR.call l_effects "remove_1" #[(JV.str "/activeColor")])
            pure ()
        return JV.null
    if JR.truth (<- JR.call l_color "isEmpty_0" #[]) then
        return JV.null
    let mut l_argb : JV := (JR.asI (JV.int 0))
    try
        l_argb := (JR.asI (<- JR.callStatic "GDInstruction" "tintColor_1" #[l_color]))
        pure ()
    catch jex3 =>
        if (<- JR.isInstanceOfAny jex3 #["NumberFormatException"]) then
            let mut l_invalidColor : JV := jex3
            return JV.null
        else
            throw jex3
    if JR.truth (JR.not (<- JR.call (<- JR.getField (<- JR.getInherited this "GDInstruction" "state") "originalColors") "containsKey_1" #[l_layer])) then
        let _ := (<- JR.call (<- JR.getField (<- JR.getInherited this "GDInstruction" "state") "originalColors") "put_2" #[l_layer, (<- JR.getField (<- JR.getField l_layer "gdObject") "basicColor")])
        pure ()
    let _ := (<- JR.call l_effects "put_2" #[(JV.str "/activeColor"), l_effect])
    JR.setField (<- JR.getField l_layer "gdObject") "basicColor" (<- JR.call (<- JR.callStatic "SmallBasicColorCacheFactory" "getInstance_0" #[]) "getAndOrCreate_1" #[l_argb])
    let _ := (<- JR.call l_layer "setBasicColor_1" #[(<- JR.getField (<- JR.getField l_layer "gdObject") "basicColor")])
    pure JV.null


def m_clamp_4 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_offset : JV := (JR.asI (JR.arg jargs 0))
    let mut l_min : JV := (JR.asI (JR.arg jargs 1))
    let mut l_max : JV := (JR.asI (JR.arg jargs 2))
    let mut l_size : JV := (JR.asI (JR.arg jargs 3))
    if JR.truth (<- JR.lt (<- JR.sub l_max l_min) l_size) then
        return (JR.asI (<- JR.add l_min (<- JR.div ((<- JR.sub (<- JR.sub l_max l_min) l_size)) (JV.int 2))))
    return (JR.asI (<- JR.callStatic "Math" "max_2" #[l_min, (<- JR.callStatic "Math" "min_2" #[l_offset, (<- JR.sub l_max l_size)])]))


def m_expressionProperty_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_anyType : JV := (JR.arg jargs 0)
    let mut l_name : JV := (JR.arg jargs 1)
    if JR.truth (<- JR.cor (<- JR.cor (<- JR.call (JV.str "ClampCamera") "equals_1" #[(<- JR.getField this "type")]) (do pure (<- JR.call (JV.str "SetCameraCenterX") "equals_1" #[(<- JR.getField this "type")]))) (do pure (<- JR.call (JV.str "SetCameraCenterY") "equals_1" #[(<- JR.getField this "type")]))) then
        if JR.truth (<- JR.call (JV.str "X") "equals_1" #[l_name]) then
            return (JR.asD (JR.toD (<- JR.sub (<- JR.add (<- JR.call l_anyType "X_0" #[]) (<- JR.call (<- JR.getInherited this "GDInstruction" "state") "cameraLeft_1" #[(<- JR.getField l_anyType "gdLayerName")])) (<- JR.call (<- JR.getInherited this "GDInstruction" "state") "projectedOrigin_2" #[(<- JR.getField l_anyType "gdLayerName"), (JV.bool true)]))))
        if JR.truth (<- JR.call (JV.str "Y") "equals_1" #[l_name]) then
            return (JR.asD (JR.toD (<- JR.sub (<- JR.add (<- JR.call l_anyType "Y_0" #[]) (<- JR.call (<- JR.getInherited this "GDInstruction" "state") "cameraTop_1" #[(<- JR.getField l_anyType "gdLayerName")])) (<- JR.call (<- JR.getInherited this "GDInstruction" "state") "projectedOrigin_2" #[(<- JR.getField l_anyType "gdLayerName"), (JV.bool false)]))))
        pure ()
    return (JR.asD (<- JR.callSuper "GDInstructionOperands" this "expressionProperty_2" #[l_anyType, l_name]))


def m_pickedViewLayer_0 (this : JV) (jargs : Array JV) : JM JV := do
    for jeach99 in (<- JR.elements (<- JR.getInherited this "GDInstruction" "context")) do
        let mut l_layer : JV := jeach99
        if JR.truth (<- JR.cand (<- JR.ne l_layer JV.null) (do pure (<- JR.call (<- JR.getInherited this "GDInstruction" "selection") "contains_1" #[l_layer]))) then
            return l_layer
        pure ()
    return (<- JR.call (<- JR.getInherited this "GDInstruction" "selection") "get_1" #[(JV.int 0)])


def m_clampCamera_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_name : JV := (<- JR.call this "s_1" #[(JV.int 5)])
    let mut l_width : JV := (JR.asI (<- JR.call (<- JR.getInherited this "GDInstruction" "util") "SceneWindowWidth_0" #[]))
    let mut l_height : JV := (JR.asI (<- JR.call (<- JR.getInherited this "GDInstruction" "util") "SceneWindowHeight_0" #[]))
    let mut l_zoom : JV := (JR.asD (<- JR.call (<- JR.getInherited this "GDInstruction" "state") "cameraZoom_1" #[l_name]))
    let mut l_visibleWidth : JV := (JR.asI (<- JR.callStatic "Math" "max_2" #[(JV.int 1), (JR.toI (<- JR.callStatic "Math" "round_1" #[(<- JR.div (JR.toD l_width) l_zoom)]))]))
    let mut l_visibleHeight : JV := (JR.asI (<- JR.callStatic "Math" "max_2" #[(JV.int 1), (JR.toI (<- JR.callStatic "Math" "round_1" #[(<- JR.div (JR.toD l_height) l_zoom)]))]))
    let mut l_dx : JV := (JR.asI (<- JR.div ((<- JR.sub l_width l_visibleWidth)) (JV.int 2)))
    let mut l_dy : JV := (JR.asI (<- JR.div ((<- JR.sub l_height l_visibleHeight)) (JV.int 2)))
    let mut l_left : JV := (JR.asI (<- JR.sub (JR.toI (<- JR.call this "n_1" #[(JV.int 1)])) l_dx))
    let mut l_top : JV := (JR.asI (<- JR.sub (JR.toI (<- JR.call this "n_1" #[(JV.int 2)])) l_dy))
    let mut l_right : JV := (JR.asI (<- JR.sub (JR.toI (<- JR.call this "n_1" #[(JV.int 3)])) l_dx))
    let mut l_bottom : JV := (JR.asI (<- JR.sub (JR.toI (<- JR.call this "n_1" #[(JV.int 4)])) l_dy))
    let _ := (<- JR.call (<- JR.getInherited this "GDInstruction" "state") "limitFollow_7" #[l_name, l_left, l_top, l_right, l_bottom, l_visibleWidth, l_visibleHeight])
    let _ := (<- JR.call this "setCameraOrigin_3" #[l_name, (<- JR.callStatic "GDInstruction" "clamp_4" #[(<- JR.call (<- JR.getInherited this "GDInstruction" "state") "cameraLeft_1" #[l_name]), l_left, l_right, l_visibleWidth]), (<- JR.callStatic "GDInstruction" "clamp_4" #[(<- JR.call (<- JR.getInherited this "GDInstruction" "state") "cameraTop_1" #[l_name]), l_top, l_bottom, l_visibleHeight])])
    pure JV.null


def m_moveCamera_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_horizontal : JV := (JR.arg jargs 0)
    let mut l_name : JV := (<- JR.call this "s_1" #[(JV.int 3)])
    let mut l_left : JV := (JR.asI (<- JR.call (<- JR.getInherited this "GDInstruction" "state") "cameraLeft_1" #[l_name]))
    let mut l_top : JV := (JR.asI (<- JR.call (<- JR.getInherited this "GDInstruction" "state") "cameraTop_1" #[l_name]))
    let mut l_halfSize : JV := (JR.asI (<- JR.div ((<- JR.cond l_horizontal (do pure (<- JR.call (<- JR.getInherited this "GDInstruction" "util") "SceneWindowWidth_0" #[])) (do pure (<- JR.call (<- JR.getInherited this "GDInstruction" "util") "SceneWindowHeight_0" #[])))) (JV.int 2)))
    let mut l_center : JV := (JR.asI (<- JR.add ((<- JR.cond l_horizontal (do pure l_left) (do pure l_top))) l_halfSize))
    let mut l_operand : JV := (JR.asD (<- JR.call this "n_1" #[(JV.int 2)]))
    let mut l_next : JV := (JR.asI (JV.int 0))
    let jsw21 : JV := (<- JR.call this "p_1" #[(JV.int 1)])
    let mut jfall21 := false
    repeat
        if jfall21 || JR.caseOf jsw21 #[(JV.str "+")] then
            jfall21 := true
            l_next := (JR.asI (JR.toI ((<- JR.add (JR.toD l_center) l_operand))))
            break
        if jfall21 || JR.caseOf jsw21 #[(JV.str "-")] then
            jfall21 := true
            l_next := (JR.asI (JR.toI ((<- JR.sub (JR.toD l_center) l_operand))))
            break
        if jfall21 || JR.caseOf jsw21 #[(JV.str "*")] then
            jfall21 := true
            l_next := (JR.asI (JR.toI ((<- JR.mul (JR.toD l_center) l_operand))))
            break
        if jfall21 || JR.caseOf jsw21 #[(JV.str "/")] then
            jfall21 := true
            if JR.truth (<- JR.eq l_operand (JV.double 0.0)) then
                return (JV.bool false)
            l_next := (JR.asI (JR.toI ((<- JR.div (JR.toD l_center) l_operand))))
            break
        if jfall21 || JR.caseOf jsw21 #[(JV.str "=")] then
            jfall21 := true
            pure ()
        if jfall21 || JR.caseOf jsw21 #[(JV.str "")] then
            jfall21 := true
            l_next := (JR.asI (JR.toI l_operand))
            break
        if jfall21 || !(JR.caseOf jsw21 #[(JV.str "+"), (JV.str "-"), (JV.str "*"), (JV.str "/"), (JV.str "="), (JV.str "")]) then
            jfall21 := true
            throw (<- JR.new "IllegalArgumentException" #[(<- JR.concat (JV.str "Camera operator ") (<- JR.call this "p_1" #[(JV.int 1)]))])
        break
    if JR.truth (<- JR.getField this "roomView") then
        let _ := (<- JR.call (<- JR.getInherited this "GDInstruction" "state") "centerWorldView_3" #[l_name, (<- JR.cond l_horizontal (do pure (<- JR.sub l_next l_halfSize)) (do pure l_left)), (<- JR.cond l_horizontal (do pure l_top) (do pure (<- JR.sub l_next l_halfSize)))])
        pure ()
    else
        let _ := (<- JR.call this "setCameraOrigin_3" #[l_name, (<- JR.cond l_horizontal (do pure (<- JR.sub l_next l_halfSize)) (do pure l_left)), (<- JR.cond l_horizontal (do pure l_top) (do pure (<- JR.sub l_next l_halfSize)))])
        pure ()
    return (JV.bool true)


def m_setCameraOrigin_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_name : JV := (JR.arg jargs 0)
    let mut l_nextX : JV := (JR.asI (JR.arg jargs 1))
    let mut l_nextY : JV := (JR.asI (JR.arg jargs 2))
    if JR.truth (<- JR.cor (<- JR.call (<- JR.getInherited this "GDInstruction" "state") "hasPhysics_0" #[]) (do pure (<- JR.call (<- JR.getField (<- JR.getInherited this "GDInstruction" "state") "platforms") "hasBodies_0" #[]))) then
        let _ := (<- JR.call (<- JR.getInherited this "GDInstruction" "state") "centerWorldView_3" #[l_name, l_nextX, l_nextY])
        return JV.null
    let mut l_deltaX : JV := (JR.asI (<- JR.sub (<- JR.call (<- JR.getInherited this "GDInstruction" "state") "cameraLeft_1" #[l_name]) l_nextX))
    let mut l_deltaY : JV := (JR.asI (<- JR.sub (<- JR.call (<- JR.getInherited this "GDInstruction" "state") "cameraTop_1" #[l_name]) l_nextY))
    if JR.truth (<- JR.cand (<- JR.eq l_deltaX (JV.int 0)) (do pure (<- JR.eq l_deltaY (JV.int 0)))) then
        return JV.null
    let mut l_manager : JV := (<- JR.getField (<- JR.getInherited this "GDInstruction" "state") "layerManager")
    if JR.truth (<- JR.ne l_manager JV.null) then
        if true then
            let mut l_i : JV := (JR.asI (JV.int 0))
            repeat
                if !(JR.truth (<- JR.lt l_i (<- JR.call l_manager "getSize_0" #[]))) then break
                if JR.truth (<- JR.instanceOf (<- JR.call l_manager "getLayerAt_1" #[l_i]) "GDGameLayer") then
                    let mut l_layer : JV := (<- JR.call l_manager "getLayerAt_1" #[l_i])
                    if JR.truth (<- JR.call l_name "equals_1" #[(<- JR.getField (<- JR.getField l_layer "gdObject") "gdLayerName")]) then
                        let _ := (<- JR.call l_layer "setPosition_3" #[(<- JR.add (<- JR.call l_layer "getXP_0" #[]) l_deltaX), (<- JR.add (<- JR.call l_layer "getYP_0" #[]) l_deltaY), (<- JR.call l_layer "getZP_0" #[])])
                        let _ := (<- JR.call l_layer "updateGDObject_1" #[(<- JR.getField (<- JR.getField (<- JR.getInherited this "GDInstruction" "util") "globalsGameTickTimeDelayHelper") "timeDelta")])
                        pure ()
                    pure ()
                l_i := (JR.inc l_i)
                pure ()
            pure ()
        pure ()
    let _ := (<- JR.call (<- JR.getField (<- JR.getInherited this "GDInstruction" "state") "cameraX") "put_2" #[l_name, l_nextX])
    let _ := (<- JR.call (<- JR.getField (<- JR.getInherited this "GDInstruction" "state") "cameraY") "put_2" #[l_name, l_nextY])
    pure JV.null


def m_hit_9 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_x : JV := (JR.asD (JR.arg jargs 0))
    let mut l_y : JV := (JR.asD (JR.arg jargs 1))
    let mut l_dx : JV := (JR.asD (JR.arg jargs 2))
    let mut l_dy : JV := (JR.asD (JR.arg jargs 3))
    let mut l_left : JV := (JR.asD (JR.arg jargs 4))
    let mut l_top : JV := (JR.asD (JR.arg jargs 5))
    let mut l_right : JV := (JR.asD (JR.arg jargs 6))
    let mut l_bottom : JV := (JR.asD (JR.arg jargs 7))
    let mut l_far : JV := (JR.arg jargs 8)
    let mut l_enter : JV := (JR.asD (JV.double 0.0))
    let mut l_exit : JV := (JR.asD (JV.double 1.0))
    if JR.truth (<- JR.eq l_dx (JV.double 0.0)) then
        if JR.truth (<- JR.cor (<- JR.lt l_x l_left) (do pure (<- JR.gt l_x l_right))) then
            return (JR.asD (<- JR.getStatic "Double" "NaN"))
        pure ()
    else
        l_enter := (JR.asD (<- JR.callStatic "Math" "max_2" #[l_enter, (<- JR.div ((<- JR.sub ((<- JR.cond (<- JR.gt l_dx (JV.double 0.0)) (do pure l_left) (do pure l_right))) l_x)) l_dx)]))
        l_exit := (JR.asD (<- JR.callStatic "Math" "min_2" #[l_exit, (<- JR.div ((<- JR.sub ((<- JR.cond (<- JR.gt l_dx (JV.double 0.0)) (do pure l_right) (do pure l_left))) l_x)) l_dx)]))
        pure ()
    if JR.truth (<- JR.eq l_dy (JV.double 0.0)) then
        if JR.truth (<- JR.cor (<- JR.lt l_y l_top) (do pure (<- JR.gt l_y l_bottom))) then
            return (JR.asD (<- JR.getStatic "Double" "NaN"))
        pure ()
    else
        l_enter := (JR.asD (<- JR.callStatic "Math" "max_2" #[l_enter, (<- JR.div ((<- JR.sub ((<- JR.cond (<- JR.gt l_dy (JV.double 0.0)) (do pure l_top) (do pure l_bottom))) l_y)) l_dy)]))
        l_exit := (JR.asD (<- JR.callStatic "Math" "min_2" #[l_exit, (<- JR.div ((<- JR.sub ((<- JR.cond (<- JR.gt l_dy (JV.double 0.0)) (do pure l_bottom) (do pure l_top))) l_y)) l_dy)]))
        pure ()
    return (JR.asD (<- JR.cond (<- JR.gt l_enter l_exit) (do pure (<- JR.getStatic "Double" "NaN")) (do pure (<- JR.cond l_far (do pure l_exit) (do pure l_enter)))))


def m_boxHit_8 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_state : JV := (JR.arg jargs 0)
    let mut l_distance : JV := (JR.asD (JR.arg jargs 1))
    let mut l_left : JV := (JR.asD (JR.arg jargs 2))
    let mut l_top : JV := (JR.asD (JR.arg jargs 3))
    let mut l_right : JV := (JR.asD (JR.arg jargs 4))
    let mut l_bottom : JV := (JR.asD (JR.arg jargs 5))
    let mut l_z : JV := (JR.asD (JR.arg jargs 6))
    let mut l_depth : JV := (JR.asD (JR.arg jargs 7))
    let mut l_dx : JV := (JR.asD (<- JR.mul (<- JR.getField l_state "rayDX") l_distance))
    let mut l_dy : JV := (JR.asD (<- JR.mul (<- JR.getField l_state "rayDY") l_distance))
    let mut l_entry : JV := (JR.asD (<- JR.callStatic "GDInstruction" "hit_9" #[(<- JR.getField l_state "rayX"), (<- JR.getField l_state "rayY"), l_dx, l_dy, l_left, l_top, l_right, l_bottom, (JV.bool false)]))
    let mut l_exit : JV := (JR.asD (<- JR.callStatic "GDInstruction" "hit_9" #[(<- JR.getField l_state "rayX"), (<- JR.getField l_state "rayY"), l_dx, l_dy, l_left, l_top, l_right, l_bottom, (JV.bool true)]))
    let mut l_dz : JV := (JR.asD (<- JR.mul (<- JR.getField l_state "rayDZ") l_distance))
    if JR.truth (<- JR.eq l_dz (JV.double 0.0)) then
        if JR.truth (<- JR.cor (<- JR.lt (<- JR.getField l_state "rayZ") l_z) (do pure (<- JR.gt (<- JR.getField l_state "rayZ") (<- JR.add l_z l_depth)))) then
            return (JR.asD (<- JR.getStatic "Double" "NaN"))
        pure ()
    else
        l_entry := (JR.asD (<- JR.callStatic "Math" "max_2" #[l_entry, (<- JR.div ((<- JR.sub ((<- JR.cond (<- JR.gt l_dz (JV.double 0.0)) (do pure l_z) (do pure (<- JR.add l_z l_depth)))) (<- JR.getField l_state "rayZ"))) l_dz)]))
        l_exit := (JR.asD (<- JR.callStatic "Math" "min_2" #[l_exit, (<- JR.div ((<- JR.sub ((<- JR.cond (<- JR.gt l_dz (JV.double 0.0)) (do pure (<- JR.add l_z l_depth)) (do pure l_z))) (<- JR.getField l_state "rayZ"))) l_dz)]))
        pure ()
    return (JR.asD (<- JR.cond (<- JR.le l_entry l_exit) (do pure (<- JR.mul l_entry l_distance)) (do pure (<- JR.getStatic "Double" "NaN"))))


def m_castViewRay_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_picked : JV := (JR.arg jargs 0)
    if JR.truth (JR.not (<- JR.getField (<- JR.getInherited this "GDInstruction" "state") "hasViewRay")) then
        throw (<- JR.new "IllegalStateException" #[(JV.str "Camera view ray unavailable")])
    let mut l_range : JV := (JR.asD (<- JR.call this "n_1" #[(JV.int 2)]))
    if JR.truth (JR.not ((<- JR.gt l_range (JV.double 0.0)))) then
        return (JV.bool false)
    let _ := (<- JR.callInherited this "GDInstruction" "collect_2" #[(<- JR.call this "p_1" #[(JV.int 1)]), (<- JR.getInherited this "GDInstruction" "selection")])
    let mut l_best : JV := (JR.asI (JV.int (-1)))
    let mut l_nearest : JV := (JR.asD (<- JR.getStatic "Double" "POSITIVE_INFINITY"))
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        let mut jfor31 := true
        repeat
            if !jfor31 then
                l_index := (JR.inc l_index)
                pure ()
            jfor31 := false
            if !(JR.truth (<- JR.lt l_index (<- JR.call (<- JR.getInherited this "GDInstruction" "selection") "size_0" #[]))) then break
            let mut l_layer : JV := (<- JR.call (<- JR.getInherited this "GDInstruction" "selection") "get_1" #[l_index])
            if JR.truth (<- JR.call l_layer "isDestroyed_0" #[]) then
                continue
            let mut l_anyType : JV := (<- JR.getField l_layer "gdObject")
            if JR.truth (JR.not (<- JR.call (<- JR.getInherited this "GDInstruction" "variables") "has_2" #[l_anyType, (JV.str "ProjectionDepth")])) then
                continue
            let mut l_z : JV := (JR.asD (<- JR.call ((<- JR.call (<- JR.getInherited this "GDInstruction" "variables") "get_2" #[l_anyType, (JV.str "ProjectionZ")])) "doubleValue_0" #[]))
            let mut l_depth : JV := (JR.asD (<- JR.call ((<- JR.call (<- JR.getInherited this "GDInstruction" "variables") "get_2" #[l_anyType, (JV.str "ProjectionDepth")])) "doubleValue_0" #[]))
            let mut l_hit : JV := (JR.asD (<- JR.callStatic "GDInstruction" "boxHit_8" #[(<- JR.getInherited this "GDInstruction" "state"), l_range, (<- JR.call l_anyType "X_0" #[]), (<- JR.call l_anyType "Y_0" #[]), (<- JR.call l_anyType "X2_0" #[]), (<- JR.call l_anyType "Y2_0" #[]), l_z, l_depth]))
            if JR.truth (<- JR.lt l_hit l_nearest) then
                l_nearest := (JR.asD l_hit)
                l_best := (JR.asI l_index)
                pure ()
            pure ()
        pure ()
    if JR.truth (<- JR.lt l_best (JV.int 0)) then
        return (JV.bool false)
    JR.setField (<- JR.getInherited this "GDInstruction" "state") "intersectionX" (JR.asD (<- JR.add (<- JR.getField (<- JR.getInherited this "GDInstruction" "state") "rayX") (<- JR.mul l_nearest (<- JR.getField (<- JR.getInherited this "GDInstruction" "state") "rayDX"))))
    JR.setField (<- JR.getInherited this "GDInstruction" "state") "intersectionY" (JR.asD (<- JR.add (<- JR.getField (<- JR.getInherited this "GDInstruction" "state") "rayY") (<- JR.mul l_nearest (<- JR.getField (<- JR.getInherited this "GDInstruction" "state") "rayDY"))))
    let _ := (<- JR.call this "pick_2" #[l_picked, (<- JR.call (<- JR.getInherited this "GDInstruction" "selection") "get_1" #[l_best])])
    return (JV.bool true)


def m_withRayMask_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_name : JV := (JR.arg jargs 0)
    let mut l_animation : JV := (JR.asI (JR.arg jargs 1))
    let mut l_polygons : JV := (JR.arg jargs 2)
    let mut l_masks : JV := (<- JR.newArray "L" 1 #[(<- JR.add (<- JR.alen (<- JR.getField this "rayMasks")) (JV.int 1))])
    let _ := (<- JR.callStatic "System" "arraycopy_5" #[(<- JR.getField this "rayMasks"), (JV.int 0), l_masks, (JV.int 0), (<- JR.alen (<- JR.getField this "rayMasks"))])
    JR.aset l_masks (<- JR.alen (<- JR.getField this "rayMasks")) (<- JR.new "GDInstruction_RayMask" #[l_name, l_animation, l_polygons])
    JR.setField this "rayMasks" l_masks
    return this


def m_hitPolygon_6 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_points : JV := (JR.arg jargs 0)
    let mut l_x : JV := (JR.asD (JR.arg jargs 1))
    let mut l_y : JV := (JR.asD (JR.arg jargs 2))
    let mut l_dx : JV := (JR.asD (JR.arg jargs 3))
    let mut l_dy : JV := (JR.asD (JR.arg jargs 4))
    let mut l_far : JV := (JR.arg jargs 5)
    let mut l_best : JV := (JR.asD (<- JR.getStatic "Double" "NaN"))
    if true then
        let mut l_i : JV := (JR.asI (JV.int 0))
        let mut jfor32 := true
        repeat
            if !jfor32 then
                l_i := (JR.castLike l_i (<- JR.add l_i (JV.int 2)))
                pure ()
            jfor32 := false
            if !(JR.truth (<- JR.lt l_i (<- JR.alen l_points))) then break
            let mut l_next : JV := (JR.asI (<- JR.rem ((<- JR.add l_i (JV.int 2))) (<- JR.alen l_points)))
            let mut l_edgeX : JV := (JR.asD (<- JR.sub (<- JR.aget l_points l_next) (<- JR.aget l_points l_i)))
            let mut l_edgeY : JV := (JR.asD (<- JR.sub (<- JR.aget l_points (<- JR.add l_next (JV.int 1))) (<- JR.aget l_points (<- JR.add l_i (JV.int 1)))))
            let mut l_cross : JV := (JR.asD (<- JR.sub (<- JR.mul l_dx l_edgeY) (<- JR.mul l_dy l_edgeX)))
            if JR.truth (<- JR.lt (<- JR.callStatic "Math" "abs_1" #[l_cross]) (JV.double 1.0e-10)) then
                continue
            let mut l_px : JV := (JR.asD (<- JR.sub (<- JR.aget l_points l_i) l_x))
            let mut l_py : JV := (JR.asD (<- JR.sub (<- JR.aget l_points (<- JR.add l_i (JV.int 1))) l_y))
            let mut l_t : JV := (JR.asD (<- JR.div ((<- JR.sub (<- JR.mul l_px l_edgeY) (<- JR.mul l_py l_edgeX))) l_cross))
            let mut l_u : JV := (JR.asD (<- JR.div ((<- JR.sub (<- JR.mul l_px l_dy) (<- JR.mul l_py l_dx))) l_cross))
            if JR.truth (<- JR.cor (<- JR.cor (<- JR.cor (<- JR.lt l_u (JV.double 0.0)) (do pure (<- JR.gt l_u (JV.double 1.0)))) (do pure (<- JR.lt l_t (JV.double 0.0)))) (do pure (<- JR.gt l_t (JV.double 1.0)))) then
                continue
            if JR.truth (<- JR.cor (<- JR.callStatic "Double" "isNaN_1" #[l_best]) (do pure ((<- JR.cond l_far (do pure (<- JR.gt l_t l_best)) (do pure (<- JR.lt l_t l_best)))))) then
                l_best := (JR.asD l_t)
                pure ()
            pure ()
        pure ()
    return (JR.asD l_best)


def m_spriteHit_6 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_anyType : JV := (JR.arg jargs 0)
    let mut l_x : JV := (JR.asD (JR.arg jargs 1))
    let mut l_y : JV := (JR.asD (JR.arg jargs 2))
    let mut l_dx : JV := (JR.asD (JR.arg jargs 3))
    let mut l_dy : JV := (JR.asD (JR.arg jargs 4))
    let mut l_far : JV := (JR.arg jargs 5)
    for jeach100 in (<- JR.elements (<- JR.getField this "rayMasks")) do
        let mut l_mask : JV := jeach100
        if JR.truth (<- JR.cor (JR.not (<- JR.call (<- JR.getField l_mask "name") "equals_1" #[(<- JR.getField l_anyType "name")])) (do pure (<- JR.ne (<- JR.getField l_mask "animation") (<- JR.getField l_anyType "animation")))) then
            continue
        if JR.truth (<- JR.cor (<- JR.eq (<- JR.getField l_anyType "scaleX") (JV.float 0.0)) (do pure (<- JR.eq (<- JR.getField l_anyType "scaleY") (JV.float 0.0)))) then
            return (JR.asD (<- JR.getStatic "Double" "NaN"))
        let mut l_originX : JV := (JR.asD (JR.toD (<- JR.cond (<- JR.lt (<- JR.getField l_anyType "scaleX") (JV.float 0.0)) (do pure (<- JR.call l_anyType "X2_0" #[])) (do pure (<- JR.call l_anyType "X_0" #[])))))
        let mut l_originY : JV := (JR.asD (JR.toD (<- JR.cond (<- JR.lt (<- JR.getField l_anyType "scaleY") (JV.float 0.0)) (do pure (<- JR.call l_anyType "Y2_0" #[])) (do pure (<- JR.call l_anyType "Y_0" #[])))))
        let mut l_best : JV := (JR.asD (<- JR.getStatic "Double" "NaN"))
        for jeach101 in (<- JR.elements (<- JR.getField l_mask "polygons")) do
            let mut l_polygon : JV := jeach101
            let mut l_t : JV := (JR.asD (<- JR.callStatic "GDInstruction" "hitPolygon_6" #[l_polygon, (<- JR.div ((<- JR.sub l_x l_originX)) (JR.toD (<- JR.getField l_anyType "scaleX"))), (<- JR.div ((<- JR.sub l_y l_originY)) (JR.toD (<- JR.getField l_anyType "scaleY"))), (<- JR.div l_dx (JR.toD (<- JR.getField l_anyType "scaleX"))), (<- JR.div l_dy (JR.toD (<- JR.getField l_anyType "scaleY"))), l_far]))
            if JR.truth (<- JR.cor (<- JR.callStatic "Double" "isNaN_1" #[l_best]) (do pure ((<- JR.cond l_far (do pure (<- JR.gt l_t l_best)) (do pure (<- JR.lt l_t l_best)))))) then
                l_best := (JR.asD l_t)
                pure ()
            pure ()
        return (JR.asD l_best)
    return (JR.asD (<- JR.callStatic "GDInstruction" "hit_9" #[l_x, l_y, l_dx, l_dy, (<- JR.call l_anyType "X_0" #[]), (<- JR.call l_anyType "Y_0" #[]), (<- JR.call l_anyType "X2_0" #[]), (<- JR.call l_anyType "Y2_0" #[]), l_far]))


def m_raycast_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_picked : JV := (JR.arg jargs 0)
    let mut l_x : JV := (JR.asD (<- JR.call this "n_1" #[(JV.int 1)]))
    let mut l_y : JV := (JR.asD (<- JR.call this "n_1" #[(JV.int 2)]))
    let mut l_polar : JV := (<- JR.call (<- JR.getField this "type") "equals_1" #[(JV.str "Raycast")])
    let mut l_first : JV := (JR.asD (<- JR.call this "n_1" #[(JV.int 3)]))
    let mut l_second : JV := (JR.asD (<- JR.call this "n_1" #[(JV.int 4)]))
    let mut l_dx : JV := (JR.asD (<- JR.cond l_polar (do pure (<- JR.mul (<- JR.callStatic "Math" "cos_1" #[(<- JR.callStatic "Math" "toRadians_1" #[l_first])]) l_second)) (do pure (<- JR.sub l_first l_x))))
    let mut l_dy : JV := (JR.asD (<- JR.cond l_polar (do pure (<- JR.mul (<- JR.callStatic "Math" "sin_1" #[(<- JR.callStatic "Math" "toRadians_1" #[l_first])]) l_second)) (do pure (<- JR.sub l_second l_y))))
    let mut l_far : JV := (<- JR.getField this "inverted")
    let mut l_best : JV := (JR.asD (JR.toD (<- JR.cond l_far (do pure (JV.int (-1))) (do pure (JV.int 2)))))
    let mut l_found : JV := (JR.asI (JV.int (-1)))
    if true then
        let mut l_i : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_i (<- JR.call (<- JR.getInherited this "GDInstruction" "selection") "size_0" #[]))) then break
            let mut l_anyType : JV := (<- JR.getField (<- JR.call (<- JR.getInherited this "GDInstruction" "selection") "get_1" #[l_i]) "gdObject")
            let mut l_radians : JV := (JR.asD (<- JR.callStatic "Math" "toRadians_1" #[(<- JR.cond l_polar (do pure (<- JR.call l_anyType "Angle_0" #[])) (do pure (JV.int 0)))]))
            let mut l_cos : JV := (JR.asD (<- JR.callStatic "Math" "cos_1" #[l_radians]))
            let mut l_sin : JV := (JR.asD (<- JR.callStatic "Math" "sin_1" #[l_radians]))
            let mut l_ox : JV := (JR.asD (<- JR.sub (<- JR.add l_x (<- JR.mul (<- JR.getField this "originX") (<- JR.callStatic "Math" "abs_1" #[(<- JR.getField l_anyType "scaleX")]))) (<- JR.call l_anyType "CenterX_0" #[])))
            let mut l_oy : JV := (JR.asD (<- JR.sub (<- JR.add l_y (<- JR.mul (<- JR.getField this "originY") (<- JR.callStatic "Math" "abs_1" #[(<- JR.getField l_anyType "scaleY")]))) (<- JR.call l_anyType "CenterY_0" #[])))
            let mut l_fraction : JV := (JR.asD (<- JR.call this "spriteHit_6" #[l_anyType, (<- JR.add (<- JR.add (JR.toD (<- JR.call l_anyType "CenterX_0" #[])) (<- JR.mul l_ox l_cos)) (<- JR.mul l_oy l_sin)), (<- JR.sub (<- JR.add (JR.toD (<- JR.call l_anyType "CenterY_0" #[])) (<- JR.mul l_oy l_cos)) (<- JR.mul l_ox l_sin)), (<- JR.add (<- JR.mul l_dx l_cos) (<- JR.mul l_dy l_sin)), (<- JR.sub (<- JR.mul l_dy l_cos) (<- JR.mul l_dx l_sin)), l_far]))
            if JR.truth (<- JR.cond l_far (do pure (<- JR.ge l_fraction l_best)) (do pure (<- JR.le l_fraction l_best))) then
                l_best := (JR.asD l_fraction)
                l_found := (JR.asI l_i)
                pure ()
            l_i := (JR.inc l_i)
            pure ()
        pure ()
    if JR.truth (<- JR.lt l_found (JV.int 0)) then
        return (JV.bool false)
    let _ := (<- JR.call (<- JR.getInherited this "GDInstruction" "variables") "set_3" #[(<- JR.getInherited this "GDInstruction" "scene"), (<- JR.call this "p_1" #[(JV.int 5)]), (<- JR.add l_x (<- JR.mul l_best l_dx))])
    let _ := (<- JR.call (<- JR.getInherited this "GDInstruction" "variables") "set_3" #[(<- JR.getInherited this "GDInstruction" "scene"), (<- JR.call this "p_1" #[(JV.int 6)]), (<- JR.add l_y (<- JR.mul l_best l_dy))])
    if JR.truth (<- JR.ge (<- JR.getField this "resultNode") (JV.int 0)) then
        let mut l_hits : JV := (<- JR.call (<- JR.getInherited this "GDInstruction" "state") "picks_1" #[(<- JR.getField this "resultNode")])
        for jeach102 in (<- JR.elements (<- JR.getInherited this "GDInstruction" "selection")) do
            let mut l_target : JV := jeach102
            let _ := (<- JR.call l_hits "consider_1" #[l_target])
            pure ()
        let _ := (<- JR.call l_hits "include_1" #[(<- JR.call (<- JR.getInherited this "GDInstruction" "selection") "get_1" #[l_found])])
        pure ()
    let _ := (<- JR.call this "pick_2" #[l_picked, (<- JR.call (<- JR.getInherited this "GDInstruction" "selection") "get_1" #[l_found])])
    return (JV.bool true)


def jinit_6 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_scene : JV := (JR.arg jargs 0)
    let mut l_game : JV := (JR.arg jargs 1)
    let mut l_channels : JV := (JR.arg jargs 2)
    let mut l_type : JV := (JR.arg jargs 3)
    let mut l_inverted : JV := (JR.arg jargs 4)
    let mut l_parameters : JV := (JR.arg jargs 5)
    let _ <- JR.superInit "GDInstructionOperands" this #[l_scene, l_game]
    let _ <- jfields this
    JR.setField this "type" l_type
    if JR.truth (<- JR.cor (<- JR.cor (<- JR.cor (<- JR.cor (<- JR.cor (<- JR.call (JV.str "DialogueTree::KeyPressed") "equals_1" #[l_type]) (do pure (<- JR.call (JV.str "DialogueTree::KeyReleased") "equals_1" #[l_type]))) (do pure (<- JR.call (JV.str "KeyFromTextPressed") "equals_1" #[l_type]))) (do pure (<- JR.call (JV.str "KeyFromTextReleased") "equals_1" #[l_type]))) (do pure (<- JR.call (JV.str "AnyKeyPressed") "equals_1" #[l_type]))) (do pure (<- JR.call (JV.str "AnyKeyReleased") "equals_1" #[l_type]))) then
        let _ := (<- JR.callStatic "GDGameInputProcessor" "registerLetterInput_1" #[l_scene])
        pure ()
    JR.setField this "inverted" l_inverted
    JR.setField this "channels" l_channels
    JR.setField this "parameters" l_parameters
    pure this

initialize JR.registerClass {
    name := "GDInstruction",
    javaName := "org.allbinary.game.canvas.GDInstruction",
    super := "GDInstructionOperands",
    interfaces := #[],
    isInterface := false,
    fields := #[("type", JV.null), ("parameters", JV.null), ("inverted", (JV.bool false)), ("channels", JV.null), ("creationBindings", JV.null), ("orbitDefaults", JV.null), ("namedObjects", JV.null), ("dungeonImages", JV.null), ("sliceImages", JV.null), ("recolorImages", JV.null), ("recolorNames", JV.null), ("targetCollision", (JV.int 0)), ("maskAnchorX", (JV.double 0.0)), ("maskAnchorY", (JV.double 0.0)), ("collisionContext", JV.null), ("createSource", JV.null), ("collisionActionOffset", (JV.int 0)), ("choiceBounds", JV.null), ("choiceName", JV.null), ("selectionBoxes", JV.null), ("boxColor", (JV.int 0)), ("drawingStyle", (JV.bool false)), ("roomView", (JV.bool false)), ("initialMotionSetting", (JV.double 0.0)), ("floodTiles", JV.null), ("bubble", JV.null), ("bubbleText", JV.null), ("bubbleInitial", JV.null), ("resultNode", (JV.int 0)), ("saveBindings", JV.null), ("sceneConditionArguments", (JV.int 0)), ("noticeDistance", (JV.double 0.0)), ("noticeSeconds", (JV.double 0.0)), ("directoryResult", JV.null), ("testerControls", JV.null), ("testerWidth", (JV.int 0)), ("testerHeight", (JV.int 0)), ("testerSceneWidth", (JV.int 0)), ("testerSceneHeight", (JV.int 0)), ("absorptionSource", (JV.int 0)), ("absorptionTarget", (JV.int 0)), ("numberFilters", JV.null), ("stringFilters", JV.null), ("captionFilters", JV.null), ("behaviorExpressions", JV.null), ("behaviorAction", (JV.bool false)), ("behaviorDefaults", JV.null), ("accumulatedForce", (JV.bool false)), ("healthDefaults", JV.null), ("swipeSeconds", (JV.double 0.0)), ("swipeDistance", (JV.double 0.0)), ("pointerFilter", (JV.bool false)), ("buttonFilter", JV.null), ("buttonInverted", (JV.bool false)), ("originX", (JV.double 0.0)), ("originY", (JV.double 0.0)), ("objectSlot", (JV.int 0)), ("createdOrbitTarget", (JV.bool false)), ("fieldCellWidth", (JV.int 0)), ("fieldCellHeight", (JV.int 0)), ("newestStackMember", (JV.bool false)), ("platformCollisionSelection", (JV.bool false)), ("collisionSlot", (JV.int 0)), ("iteratedCollisionTarget", (JV.bool false)), ("pairSelection", (JV.bool false)), ("movingPair", (JV.bool false)), ("pairFrame", (JV.long 0)), ("previousPairX", (JV.int 0)), ("previousPairY", (JV.int 0)), ("unlinkOnDelete", (JV.bool false)), ("cameraPointer", (JV.int 0)), ("previousPointerX", (JV.int 0)), ("previousPointerY", (JV.int 0)), ("distanceTargets", (JV.bool false)), ("spawnTarget", JV.null), ("rayMasks", JV.null)],
    statics := #[("NO_PICK", JV.null), ("NO_ORBIT", JV.null), ("NO_RECOLOR_IMAGES", JV.null), ("NO_RECOLOR_NAMES", JV.null), ("NO_SAVE_BINDINGS", JV.null), ("NO_TESTER_CONTROLS", JV.null), ("NO_DEFAULTS", JV.null), ("NO_HEALTH_DEFAULTS", JV.null), ("NO_CONTACT", JV.null), ("BOMB_CELL", (JR.asI (JV.int 48))), ("BOMB_CLEARANCE", (JR.asI (JV.int 59))), ("BOMB_DEPTH", (JR.asI (JV.int 10))), ("NO_MASKS", JV.null)],
    methods := #[
        ("withDungeonObject_3", #["String", "String", "GDExtensionObjectList"], false, m_withDungeonObject_3), 
        ("withRecolorFrames_1", #["StringArrArr"], false, m_withRecolorFrames_1), 
        ("recolor_1", #["GDGameLayer"], false, m_recolor_1), 
        ("withSliceSource_2", #["String", "String"], false, m_withSliceSource_2), 
        ("sliceObjects_1", #["GDGameLayerArr"], false, m_sliceObjects_1), 
        ("withNamedObject_2", #["String", "GDExtensionObjectList"], false, m_withNamedObject_2), 
        ("withMaskAnchor_2", #["double", "double"], false, m_withMaskAnchor_2), 
        ("withCreateSource_1", #["GDGameLayerArr"], false, m_withCreateSource_1), 
        ("withCollisionActionContext_2", #["GDGameLayerArr", "int"], false, m_withCollisionActionContext_2), 
        ("withCollisionTargets_2", #["int", "GDGameLayerArr"], false, m_withCollisionTargets_2), 
        ("withChoices_2", #["String", "intArr"], false, m_withChoices_2), 
        ("withDrawingStyle_0", #[], false, m_withDrawingStyle_0), 
        ("withSelectionBox_2", #["GDExtensionObjectList", "int"], false, m_withSelectionBox_2), 
        ("gridCell_0", #[], false, m_gridCell_0), 
        ("withMotionSetting_1", #["double"], false, m_withMotionSetting_1), 
        ("withRoomView_0", #[], false, m_withRoomView_0), 
        ("withFloodTiles_1", #["GDExtensionObjectList"], false, m_withFloodTiles_1), 
        ("withBubbleText_2", #["GDExtensionObjectList", "String"], false, m_withBubbleText_2), 
        ("withBubbleColor_2", #["String", "String"], false, m_withBubbleColor_2), 
        ("bubbleString_1", #["int"], false, m_bubbleString_1), 
        ("withSatellite_1", #["GDExtensionObjectList"], false, m_withSatellite_1), 
        ("withOrbit_8", #["double", "double", "double", "double", "double", "double", "double", "boolean"], false, m_withOrbit_8), 
        ("orbit_1", #["GDGameLayer"], false, m_orbit_1), 
        ("withJoystick_1", #["GDExtensionObjectList"], false, m_withJoystick_1), 
        ("withPoint_2", #["int", "int"], false, m_withPoint_2), 
        ("withInstanceFilters_2", #["int", "intArr"], false, m_withInstanceFilters_2), 
        ("withPositionFilter_5", #["String", "boolean", "String", "String", "boolean"], false, m_withPositionFilter_5), 
        ("parameterCount_0", #[], false, m_parameterCount_0), 
        ("p_1", #["int"], false, m_p_1), 
        ("n_1", #["int"], false, m_n_1), 
        ("s_1", #["int"], false, m_s_1), 
        ("executeAwaited_1", #["GDNodeArr"], false, m_executeAwaited_1), 
        ("execute_0", #[], false, m_execute_0), 
        ("executeIndex_1", #["int"], false, m_executeIndex_1), 
        ("executePicked_1", #["GDGameLayerArr"], false, m_executePicked_1), 
        ("executeLinkSource_2", #["GDGameLayerArr", "int"], false, m_executeLinkSource_2), 
        ("linkCreated_2", #["GDGameLayer", "GDGameLayer"], false, m_linkCreated_2), 
        ("scaleCreatedText_1", #["GDGameLayerArr"], false, m_scaleCreatedText_1), 
        ("executeExtension_5", #["StringArr", "AnyArr", "intArr", "longArr", "floatArr"], false, m_executeExtension_5), 
        ("storagePicked_2", #["Any", "GDGameLayerArr"], false, m_storagePicked_2), 
        ("storageExists_1", #["Any"], false, m_storageExists_1), 
        ("withSavedVariable_2", #["String", "boolean"], false, m_withSavedVariable_2), 
        ("withSavedSprite_4", #["String", "GDExtensionObjectList", "boolean", "String"], false, m_withSavedSprite_4), 
        ("storage_1", #["AbeClientInformationInterface"], false, m_storage_1), 
        ("storageJson_1", #["Any"], false, m_storageJson_1), 
        ("readNumber_2", #["JSONObject", "String"], false, m_readNumber_2), 
        ("copyValue_1", #["Any"], true, m_copyValue_1), 
        ("copyToArgument_2", #["String", "String"], false, m_copyToArgument_2), 
        ("adjusted_1", #["double"], false, m_adjusted_1), 
        ("adjusted_2", #["double", "int"], false, m_adjusted_2), 
        ("adjustAudioChannel_0", #[], false, m_adjustAudioChannel_0), 
        ("toggle_2", #["Any", "String"], false, m_toggle_2), 
        ("matches_2", #["double", "int"], false, m_matches_2), 
        ("readStructure_2", #["Any", "JSONObject"], false, m_readStructure_2), 
        ("jsonValue_1", #["Any"], false, m_jsonValue_1), 
        ("followGroup_0", #[], false, m_followGroup_0), 
        ("copyView_0", #[], false, m_copyView_0), 
        ("copySetting_1", #["int"], false, m_copySetting_1), 
        ("travel_2", #["int", "GDGameLayerArr"], false, m_travel_2), 
        ("sourceLayerForTravel_1", #["GDGameLayerArr"], false, m_sourceLayerForTravel_1), 
        ("withSceneCondition_2", #["GDNode", "int"], false, m_withSceneCondition_2), 
        ("evaluateSceneCondition_2", #["int", "GDGameLayerArr"], false, m_evaluateSceneCondition_2), 
        ("withSettingsClient_1", #["AbeClientInformationInterface"], false, m_withSettingsClient_1), 
        ("withFloatingLabel_2", #["double", "double"], false, m_withFloatingLabel_2), 
        ("afterDirectoryCreation_1", #["String"], false, m_afterDirectoryCreation_1), 
        ("transition_1", #["boolean"], false, m_transition_1), 
        ("dialogueBox_0", #[], false, m_dialogueBox_0), 
        ("withGamepadTester_5", #["StringArrArr", "int", "int", "int", "int"], false, m_withGamepadTester_5), 
        ("weaponHud_0", #[], false, m_weaponHud_0), 
        ("upgradePicker_0", #[], false, m_upgradePicker_0), 
        ("inventory_0", #[], false, m_inventory_0), 
        ("dialog_0", #[], false, m_dialog_0), 
        ("withAbsorptionSlots_2", #["int", "int"], false, m_withAbsorptionSlots_2), 
        ("execute_2", #["int", "GDGameLayerArr"], false, m_execute_2), 
        ("withNumberFilter_4", #["String", "String", "String", "boolean"], false, m_withNumberFilter_4), 
        ("matchesNumbers_1", #["GDObject"], false, m_matchesNumbers_1), 
        ("withStringFilter_4", #["String", "String", "String", "boolean"], false, m_withStringFilter_4), 
        ("withCaptionFilter_3", #["String", "String", "boolean"], false, m_withCaptionFilter_3), 
        ("matchesCaptions_1", #["GDGameLayer"], false, m_matchesCaptions_1), 
        ("matchesStrings_1", #["GDObject"], false, m_matchesStrings_1), 
        ("withAccumulatedForce_0", #[], false, m_withAccumulatedForce_0), 
        ("withBehaviorAction_2", #["GDNode", "StringArr"], false, m_withBehaviorAction_2), 
        ("withHealthDefaults_2", #["String", "String"], false, m_withHealthDefaults_2), 
        ("withSwipe_2", #["double", "double"], false, m_withSwipe_2), 
        ("withBehaviorExpression_2", #["String", "GDNode"], false, m_withBehaviorExpression_2), 
        ("behaviorValue_3", #["GDGameLayer", "String", "String"], false, m_behaviorValue_3), 
        ("withButtonFilter_2", #["String", "boolean"], false, m_withButtonFilter_2), 
        ("buttonMatches_2", #["GDGameLayer", "String"], false, m_buttonMatches_2), 
        ("withPointerSelection_1", #["String"], false, m_withPointerSelection_1), 
        ("withCollisionOrigin_2", #["double", "double"], false, m_withCollisionOrigin_2), 
        ("withPointerSource_0", #[], false, m_withPointerSource_0), 
        ("withPointerFilter_0", #[], false, m_withPointerFilter_0), 
        ("withCreatedMarchingField_2", #["int", "int"], false, m_withCreatedMarchingField_2), 
        ("withNewestStackMember_0", #[], false, m_withNewestStackMember_0), 
        ("withCreatedOrbitTarget_0", #[], false, m_withCreatedOrbitTarget_0), 
        ("withNewestInstance_0", #[], false, m_withNewestInstance_0), 
        ("withPlatformCollisionSelection_0", #[], false, m_withPlatformCollisionSelection_0), 
        ("withIteratedCollisionTarget_0", #[], false, m_withIteratedCollisionTarget_0), 
        ("withCollisionSlot_1", #["int"], false, m_withCollisionSlot_1), 
        ("tileOverlap_5", #["GDGameLayer", "double", "double", "double", "double"], true, m_tileOverlap_5), 
        ("intersectsTiles_2", #["GDGameLayer", "GDGameLayer"], true, m_intersectsTiles_2), 
        ("orbitContact_3", #["GDObject", "GDObject", "doubleArr"], true, m_orbitContact_3), 
        ("fieldContact_3", #["GDMarchingField", "GDGameLayer", "doubleArr"], true, m_fieldContact_3), 
        ("intersects_2", #["GDGameLayer", "GDGameLayer"], true, m_intersects_2), 
        ("restrictLinkSource_2", #["ArrayList", "GDGameLayer"], true, m_restrictLinkSource_2), 
        ("followRectangleBorder_1", #["GDGameLayerArr"], false, m_followRectangleBorder_1), 
        ("withUnlinkOnDelete_0", #[], false, m_withUnlinkOnDelete_0), 
        ("unlinkAll_1", #["GDGameLayer"], true, m_unlinkAll_1), 
        ("link_2", #["GDGameLayer", "GDGameLayer"], true, m_link_2), 
        ("bombCoordinate_1", #["int"], true, m_bombCoordinate_1), 
        ("canPutBomb_1", #["GDGameLayer"], false, m_canPutBomb_1), 
        ("putBomb_1", #["GDGameLayer"], false, m_putBomb_1), 
        ("bombContact_2", #["GDGameLayer", "boolean"], false, m_bombContact_2), 
        ("calculateGridNeighbors_0", #[], false, m_calculateGridNeighbors_0), 
        ("linkHexagonalNeighbors_1", #["GDGameLayerArr"], false, m_linkHexagonalNeighbors_1), 
        ("linkPoint_3", #["GDGameLayer", "double", "double"], false, m_linkPoint_3), 
        ("canReach_1", #["GDGameLayerArr"], false, m_canReach_1), 
        ("withCollisionPair_2", #["int", "boolean"], false, m_withCollisionPair_2), 
        ("selectPhysicsPairs_0", #[], false, m_selectPhysicsPairs_0), 
        ("selectPair_0", #[], false, m_selectPair_0), 
        ("saveActionPair_2", #["GDGameLayer", "GDGameLayer"], false, m_saveActionPair_2), 
        ("filteredContact_2", #["GDGameLayer", "GDGameLayer"], false, m_filteredContact_2), 
        ("collisionSelection_1", #["GDGameLayerArr"], false, m_collisionSelection_1), 
        ("colliding_1", #["GDGameLayerArr"], false, m_colliding_1), 
        ("dragCamera_0", #[], false, m_dragCamera_0), 
        ("withDistanceTargets_1", #["int"], false, m_withDistanceTargets_1), 
        ("selectDistanceTargets_0", #[], false, m_selectDistanceTargets_0), 
        ("withNearestNode_1", #["int"], false, m_withNearestNode_1), 
        ("withObjectSlot_1", #["int"], false, m_withObjectSlot_1), 
        ("pick_2", #["GDGameLayerArr", "GDGameLayer"], false, m_pick_2), 
        ("objects_3", #["String", "int", "GDGameLayerArr"], false, m_objects_3), 
        ("test_1", #["GDGameLayer"], false, m_test_1), 
        ("around_3", #["double", "double", "double"], true, m_around_3), 
        ("centerPosition_3", #["int", "int", "int"], false, m_centerPosition_3), 
        ("reflect_1", #["GDExtensionObjectList"], false, m_reflect_1), 
        ("bounce_1", #["GDGameLayer"], false, m_bounce_1), 
        ("speedValue_2", #["double", "int"], false, m_speedValue_2), 
        ("spawn_3", #["int", "GDGameLayerArr", "GDExtensionObjectList"], false, m_spawn_3), 
        ("moveStackRange_5", #["ArrayList", "int", "ArrayList", "int", "int"], true, m_moveStackRange_5), 
        ("change_1", #["GDGameLayer"], false, m_change_1), 
        ("tintColor_1", #["String"], true, m_tintColor_1), 
        ("applyEffectColor_3", #["GDGameLayer", "String", "HashMap"], false, m_applyEffectColor_3), 
        ("clamp_4", #["int", "int", "int", "int"], true, m_clamp_4), 
        ("expressionProperty_2", #["GDObject", "String"], false, m_expressionProperty_2), 
        ("pickedViewLayer_0", #[], false, m_pickedViewLayer_0), 
        ("clampCamera_0", #[], false, m_clampCamera_0), 
        ("moveCamera_1", #["boolean"], false, m_moveCamera_1), 
        ("setCameraOrigin_3", #["String", "int", "int"], false, m_setCameraOrigin_3), 
        ("hit_9", #["double", "double", "double", "double", "double", "double", "double", "double", "boolean"], true, m_hit_9), 
        ("boxHit_8", #["GDInstructionState", "double", "double", "double", "double", "double", "double", "double"], true, m_boxHit_8), 
        ("castViewRay_1", #["GDGameLayerArr"], false, m_castViewRay_1), 
        ("withRayMask_3", #["String", "int", "doubleArrArr"], false, m_withRayMask_3), 
        ("hitPolygon_6", #["doubleArr", "double", "double", "double", "double", "boolean"], true, m_hitPolygon_6), 
        ("spriteHit_6", #["GDObject", "double", "double", "double", "double", "boolean"], false, m_spriteHit_6), 
        ("raycast_1", #["GDGameLayerArr"], false, m_raycast_1), 
        ("jinit_6", #["GDSceneGlobals", "GDGlobals", "BasicArrayListArr", "String", "boolean", "StringArr"], false, jinit_6)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GDInstruction


namespace jclass_GDInstruction_RayMask

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def jinit_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_name : JV := (JR.arg jargs 0)
    let mut l_animation : JV := (JR.asI (JR.arg jargs 1))
    let mut l_polygons : JV := (JR.arg jargs 2)
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    JR.setField this "name" l_name
    JR.setField this "animation" (JR.asI l_animation)
    JR.setField this "polygons" l_polygons
    pure this

initialize JR.registerClass {
    name := "GDInstruction_RayMask",
    javaName := "org.allbinary.game.canvas.GDInstruction$RayMask",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("name", JV.null), ("animation", (JV.int 0)), ("polygons", JV.null)],
    statics := #[],
    methods := #[
        ("jinit_3", #["String", "int", "doubleArrArr"], false, jinit_3)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GDInstruction_RayMask


namespace jclass_GDInstruction_jAnon1

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_run_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        let _ := (<- JR.call (<- JR.outer this 1) "execute_0" #[])
        pure ()
    catch jex2 =>
        if (<- JR.isInstanceOfAny jex2 #["Exception"]) then
            let mut l_error : JV := jex2
            throw (<- JR.new "IllegalStateException" #[l_error])
        else
            throw jex2
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Runnable" this jargs
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "GDInstruction_jAnon1",
    javaName := "org.allbinary.game.canvas.GDInstruction$1",
    super := "Runnable",
    interfaces := #[],
    isInterface := false,
    fields := #[("jouter", JV.null)],
    statics := #[],
    methods := #[
        ("run_0", #[], false, m_run_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GDInstruction_jAnon1


