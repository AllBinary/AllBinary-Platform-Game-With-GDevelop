-- Generated Code Do Not Modify
-- package org.allbinary.game.layer
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_GDPrimitiveDrawing

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    JR.setField this "animationListArray" (<- JR.arrayOf "L" #[(<- JR.new "BasicArrayListD" #[]), (<- JR.new "BasicArrayListD" #[]), (<- JR.new "BasicArrayListD" #[]), (<- JR.new "BasicArrayListD" #[]), (<- JR.new "BasicArrayListD" #[]), (<- JR.new "BasicArrayListD" #[]), (<- JR.new "BasicArrayListD" #[]), (<- JR.new "BasicArrayListD" #[]), (<- JR.new "BasicArrayListD" #[])])
    JR.setField this "circularIndexUtil" (<- JR.callStatic "CircularIndexUtil" "createInstance_1" #[(<- JR.alen (<- JR.getField this "animationListArray"))])
    JR.setField this "colorAnimationInUseList" (<- JR.new "BasicArrayListD" #[])
    JR.setField this "colorAnimationCacheList" (<- JR.new "BasicArrayListD" #[])
    JR.setField this "aRetangleFilledAnimationInUseList" (<- JR.new "BasicArrayListD" #[])
    JR.setField this "aRetangleFilledAnimationCacheList" (<- JR.new "BasicArrayListD" #[])
    JR.setField this "animationList" (<- JR.aget (<- JR.getField this "animationListArray") (<- JR.sub (<- JR.alen (<- JR.getField this "animationListArray")) (JV.int 1)))
    JR.setField this "composite" (<- JR.newArray "I" 1 #[(JV.int 0)])
    JR.setField this "fill" (JR.asI (JV.int (JR.wrapI 0xffffff)))
    JR.setField this "clearBetweenFrames" (JV.bool true)
    JR.setField this "strokes" (<- JR.new "ArrayList" #[])
    JR.setField this "filled" (JV.bool true)
    JR.setField this "fillOpacity" (JR.asI (JV.int 255))
    JR.setField this "outlineSize" (JR.asI (JV.int 1))
    JR.setField this "outlineOpacity" (JR.asI (JV.int 255))
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_over_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_foreground : JV := (JR.asI (JR.arg jargs 0))
    let mut l_background : JV := (JR.asI (JR.arg jargs 1))
    let mut l_front : JV := (JR.asI (<- JR.ushr l_foreground (JV.int 24)))
    let mut l_back : JV := (JR.asI (<- JR.div (<- JR.mul ((<- JR.ushr l_background (JV.int 24))) ((<- JR.sub (JV.int 255) l_front))) (JV.int 255)))
    if JR.truth (<- JR.eq l_back (JV.int 0)) then
        return (JR.asI l_foreground)
    let mut l_alpha : JV := (JR.asI (<- JR.add l_front l_back))
    let mut l_result : JV := (JR.asI (<- JR.shl l_alpha (JV.int 24)))
    if true then
        let mut l_shift : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.le l_shift (JV.int 16))) then break
            let mut l_channel : JV := (JR.asI (<- JR.div ((<- JR.add (<- JR.mul ((<- JR.band (<- JR.shr l_foreground l_shift) (JV.int 255))) l_front) (<- JR.mul ((<- JR.band (<- JR.shr l_background l_shift) (JV.int 255))) l_back))) l_alpha))
            l_result := (JR.castLike l_result (<- JR.bor l_result (<- JR.shl l_channel l_shift)))
            l_shift := (JR.castLike l_shift (<- JR.add l_shift (JV.int 8)))
            pure ()
        pure ()
    return (JR.asI l_result)


def m_paintStrokes_5 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_graphics : JV := (JR.arg jargs 0)
    let mut l_list : JV := (JR.arg jargs 1)
    let mut l_start : JV := (JR.asI (JR.arg jargs 2))
    let mut l_x : JV := (JR.asI (JR.arg jargs 3))
    let mut l_y : JV := (JR.asI (JR.arg jargs 4))
    let mut l_end : JV := (JR.asI l_start)
    let mut l_left : JV := (JR.asI (<- JR.getStatic "Integer" "MAX_VALUE"))
    let mut l_top : JV := (JR.asI (<- JR.getStatic "Integer" "MAX_VALUE"))
    let mut l_right : JV := (JR.asI (<- JR.getStatic "Integer" "MIN_VALUE"))
    let mut l_bottom : JV := (JR.asI (<- JR.getStatic "Integer" "MIN_VALUE"))
    repeat
        if !(JR.truth (<- JR.cand (<- JR.lt l_end (<- JR.call l_list "size_0" #[])) (do pure (<- JR.instanceOf (<- JR.call l_list "get_1" #[l_end]) "GDPrimitiveDrawing_Stroke")))) then break
        let mut l_stroke : JV := (<- JR.call l_list "get_1" #[l_end])
        if JR.truth (<- JR.cor (<- JR.cor (<- JR.cor (<- JR.cor (<- JR.getField l_stroke "rectangle") (do pure (<- JR.lt (<- JR.getField l_stroke "outlineAlpha") (JV.int 255)))) (do pure ((<- JR.cand (<- JR.eq (<- JR.getField l_stroke "opacity") (JV.int 255)) (do pure (<- JR.getField this "clearBetweenFrames")))))) (do pure (<- JR.gt (<- JR.getField l_stroke "thickness") (JV.int 0)))) (do pure (<- JR.lt (<- JR.getField l_stroke "fill") (JV.int 0)))) then
            break
        let mut l_radius : JV := (JR.asI (<- JR.cond (<- JR.getField l_stroke "circle") (do pure (<- JR.getField l_stroke "size")) (do pure (<- JR.div ((<- JR.add (<- JR.getField l_stroke "size") (JV.int 1))) (JV.int 2)))))
        let mut l_bx : JV := (JR.asI (<- JR.cond (<- JR.getField l_stroke "circle") (do pure (<- JR.getField l_stroke "x1")) (do pure (<- JR.getField l_stroke "x2"))))
        let mut l_by : JV := (JR.asI (<- JR.cond (<- JR.getField l_stroke "circle") (do pure (<- JR.getField l_stroke "y1")) (do pure (<- JR.getField l_stroke "y2"))))
        l_left := (JR.asI (<- JR.callStatic "Math" "min_2" #[l_left, (<- JR.sub (<- JR.add l_x (<- JR.callStatic "Math" "min_2" #[(<- JR.getField l_stroke "x1"), l_bx])) l_radius)]))
        l_right := (JR.asI (<- JR.callStatic "Math" "max_2" #[l_right, (<- JR.add (<- JR.add (<- JR.add l_x (<- JR.callStatic "Math" "max_2" #[(<- JR.getField l_stroke "x1"), l_bx])) l_radius) (JV.int 1))]))
        l_top := (JR.asI (<- JR.callStatic "Math" "min_2" #[l_top, (<- JR.sub (<- JR.add l_y (<- JR.callStatic "Math" "min_2" #[(<- JR.getField l_stroke "y1"), l_by])) l_radius)]))
        l_bottom := (JR.asI (<- JR.callStatic "Math" "max_2" #[l_bottom, (<- JR.add (<- JR.add (<- JR.add l_y (<- JR.callStatic "Math" "max_2" #[(<- JR.getField l_stroke "y1"), l_by])) l_radius) (JV.int 1))]))
        l_end := (JR.inc l_end)
        pure ()
    if JR.truth (<- JR.le l_end (<- JR.add l_start (JV.int 1))) then
        return (JR.asI l_start)
    l_left := (JR.asI (<- JR.callStatic "Math" "max_2" #[l_left, (<- JR.call l_graphics "getClipX_0" #[])]))
    l_top := (JR.asI (<- JR.callStatic "Math" "max_2" #[l_top, (<- JR.call l_graphics "getClipY_0" #[])]))
    l_right := (JR.asI (<- JR.callStatic "Math" "min_2" #[l_right, (<- JR.add (<- JR.call l_graphics "getClipX_0" #[]) (<- JR.call l_graphics "getClipWidth_0" #[]))]))
    l_bottom := (JR.asI (<- JR.callStatic "Math" "min_2" #[l_bottom, (<- JR.add (<- JR.call l_graphics "getClipY_0" #[]) (<- JR.call l_graphics "getClipHeight_0" #[]))]))
    let mut l_width : JV := (JR.asI (<- JR.sub l_right l_left))
    let mut l_height : JV := (JR.asI (<- JR.sub l_bottom l_top))
    if JR.truth (<- JR.cor (<- JR.le l_width (JV.int 0)) (do pure (<- JR.le l_height (JV.int 0)))) then
        return (JR.asI l_end)
    if JR.truth (<- JR.lt (<- JR.alen (<- JR.getField this "composite")) (<- JR.mul l_width l_height)) then
        JR.setField this "composite" (<- JR.newArray "I" 1 #[(<- JR.mul l_width l_height)])
        pure ()
    let _ := (<- JR.callStatic "Arrays" "fill_4" #[(<- JR.getField this "composite"), (JV.int 0), (<- JR.mul l_width l_height), (JV.int 0)])
    if true then
        let mut l_i : JV := (JR.asI l_start)
        repeat
            if !(JR.truth (<- JR.lt l_i l_end)) then break
            let mut l_stroke : JV := (<- JR.call l_list "get_1" #[l_i])
            let _ := (<- JR.call l_stroke "raster_7" #[(<- JR.getField this "composite"), l_left, l_top, l_width, l_height, l_x, l_y])
            l_i := (JR.inc l_i)
            pure ()
        pure ()
    let _ := (<- JR.call l_graphics "drawRGB_8" #[(<- JR.getField this "composite"), (JV.int 0), l_width, l_left, l_top, l_width, l_height, (JV.bool true)])
    return (JR.asI l_end)


def m_drawBand_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_x : JV := (JR.arg jargs 0)
    let mut l_upper : JV := (JR.arg jargs 1)
    let mut l_lower : JV := (JR.arg jargs 2)
    if JR.truth (<- JR.cor (<- JR.cor (<- JR.lt (<- JR.alen l_x) (JV.int 2)) (do pure (<- JR.ne (<- JR.alen l_x) (<- JR.alen l_upper)))) (do pure (<- JR.ne (<- JR.alen l_x) (<- JR.alen l_lower)))) then
        return JV.null
    let _ := (<- JR.call (<- JR.aget (<- JR.getField this "animationListArray") (<- JR.call (<- JR.getField this "circularIndexUtil") "getIndex_0" #[])) "add_1" #[(<- JR.new "GDPrimitiveDrawing_Band" #[l_x, l_upper, l_lower, this])])
    pure JV.null


def m_clearShapes_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (<- JR.call (<- JR.aget (<- JR.getField this "animationListArray") (<- JR.call (<- JR.getField this "circularIndexUtil") "getIndex_0" #[])) "clear_0" #[])
    JR.setField this "strokeIndex" (JR.asI (<- JR.getField this "nextStroke"))
    pure JV.null


def m_rectangle_4 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_x : JV := (JR.asI (JR.arg jargs 0))
    let mut l_y : JV := (JR.asI (JR.arg jargs 1))
    let mut l_x2 : JV := (JR.asI (JR.arg jargs 2))
    let mut l_y2 : JV := (JR.asI (JR.arg jargs 3))
    let _ := (<- JR.call this "draw_6" #[(JV.bool false), l_x, l_y, l_x2, l_y2, (JV.int 1)])
    JR.setField (<- JR.call (<- JR.getField this "strokes") "get_1" #[(<- JR.sub (<- JR.getField this "strokeIndex") (JV.int 2))]) "rectangle" (JV.bool true)
    pure JV.null


def m_color_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_changeFill : JV := (JR.arg jargs 0)
    let mut l_value : JV := (JR.asI (JR.arg jargs 1))
    if JR.truth l_changeFill then
        JR.setField this "fill" (JR.asI l_value)
        pure ()
    else
        JR.setField this "outline" (JR.asI l_value)
        pure ()
    pure JV.null


def m_draw_6 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_circle : JV := (JR.arg jargs 0)
    let mut l_x : JV := (JR.asI (JR.arg jargs 1))
    let mut l_y : JV := (JR.asI (JR.arg jargs 2))
    let mut l_endX : JV := (JR.asI (JR.arg jargs 3))
    let mut l_endY : JV := (JR.asI (JR.arg jargs 4))
    let mut l_size : JV := (JR.asI (JR.arg jargs 5))
    repeat
        if !(JR.truth (<- JR.le (<- JR.call (<- JR.getField this "strokes") "size_0" #[]) (<- JR.getField this "strokeIndex"))) then break
        let _ := (<- JR.call (<- JR.getField this "strokes") "add_1" #[(<- JR.new "GDPrimitiveDrawing_Stroke" #[])])
        pure ()
    let mut l_stroke : JV := (<- JR.call (<- JR.getField this "strokes") "get_1" #[(<- JR.getField this "strokeIndex")])
    JR.setField this "strokeIndex" (JR.castLike (<- JR.getField this "strokeIndex") (<- JR.add (<- JR.getField this "strokeIndex") (JV.int 2)))
    JR.setField l_stroke "circle" l_circle
    JR.setField l_stroke "rectangle" (JV.bool false)
    JR.setField l_stroke "outlineAlpha" (<- JR.getField this "outlineOpacity")
    JR.setField l_stroke "x1" l_x
    JR.setField l_stroke "y1" l_y
    JR.setField l_stroke "x2" l_endX
    JR.setField l_stroke "y2" l_endY
    JR.setField l_stroke "size" (<- JR.callStatic "Math" "max_2" #[(JV.int 1), l_size])
    JR.setField l_stroke "fill" (<- JR.cond (<- JR.getField this "filled") (do pure (<- JR.getField this "fill")) (do pure (JV.int (-1))))
    JR.setField l_stroke "opacity" (<- JR.getField this "fillOpacity")
    JR.setField l_stroke "outline" (<- JR.getField this "outline")
    JR.setField l_stroke "thickness" (<- JR.getField this "outlineSize")
    let _ := (<- JR.call (<- JR.aget (<- JR.getField this "animationListArray") (<- JR.call (<- JR.getField this "circularIndexUtil") "getIndex_0" #[])) "add_1" #[l_stroke])
    pure JV.null


def m_nextFrame_0 (this : JV) (jargs : Array JV) : JM JV := do
    if JR.truth (JR.not (<- JR.getField this "clearBetweenFrames")) then
        JR.setField this "animationList" (<- JR.aget (<- JR.getField this "animationListArray") (<- JR.call (<- JR.getField this "circularIndexUtil") "getIndex_0" #[]))
        return JV.null
    JR.setField this "nextStroke" (JR.castLike (<- JR.getField this "nextStroke") (<- JR.bxor (<- JR.getField this "nextStroke") (JV.int 1)))
    JR.setField this "strokeIndex" (JR.asI (<- JR.getField this "nextStroke"))
    JR.setField this "animationList" (<- JR.aget (<- JR.getField this "animationListArray") (<- JR.call (<- JR.getField this "circularIndexUtil") "getIndex_0" #[]))
    let _ := (<- JR.call (<- JR.getField this "circularIndexUtil") "next_0" #[])
    let _ := (<- JR.call (<- JR.aget (<- JR.getField this "animationListArray") (<- JR.call (<- JR.getField this "circularIndexUtil") "getIndex_0" #[])) "clear_0" #[])
    let _ := (<- JR.call (<- JR.getField this "colorAnimationCacheList") "addAllList_1" #[(<- JR.getField this "colorAnimationInUseList")])
    let _ := (<- JR.call (<- JR.getField this "colorAnimationInUseList") "clear_0" #[])
    let _ := (<- JR.call (<- JR.getField this "aRetangleFilledAnimationCacheList") "addAllList_1" #[(<- JR.getField this "aRetangleFilledAnimationInUseList")])
    let _ := (<- JR.call (<- JR.getField this "aRetangleFilledAnimationInUseList") "clear_0" #[])
    pure JV.null


def m_addFillColor_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_basicColor : JV := (JR.arg jargs 0)
    if JR.truth (<- JR.eq (<- JR.call (<- JR.getField this "colorAnimationCacheList") "size_0" #[]) (JV.int 0)) then
        let mut l_colorAnimation : JV := (<- JR.new "Animation" #[])
        let _ := (<- JR.call l_colorAnimation "setBasicColorP_1" #[l_basicColor])
        let _ := (<- JR.call (<- JR.aget (<- JR.getField this "animationListArray") (<- JR.call (<- JR.getField this "circularIndexUtil") "getIndex_0" #[])) "add_1" #[l_colorAnimation])
        let _ := (<- JR.call (<- JR.getField this "colorAnimationInUseList") "add_1" #[l_colorAnimation])
        pure ()
    else
        let mut l_colorAnimation : JV := (<- JR.call (<- JR.getField this "colorAnimationCacheList") "removeAt_1" #[(<- JR.sub (<- JR.call (<- JR.getField this "colorAnimationCacheList") "size_0" #[]) (JV.int 1))])
        let _ := (<- JR.call l_colorAnimation "setBasicColorP_1" #[l_basicColor])
        let _ := (<- JR.call (<- JR.aget (<- JR.getField this "animationListArray") (<- JR.call (<- JR.getField this "circularIndexUtil") "getIndex_0" #[])) "add_1" #[l_colorAnimation])
        let _ := (<- JR.call (<- JR.getField this "colorAnimationInUseList") "add_1" #[l_colorAnimation])
        pure ()
    pure JV.null


def m_addFillRectangle_4 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_x : JV := (JR.asI (JR.arg jargs 0))
    let mut l_y : JV := (JR.asI (JR.arg jargs 1))
    let mut l_x2 : JV := (JR.asI (JR.arg jargs 2))
    let mut l_y2 : JV := (JR.asI (JR.arg jargs 3))
    if JR.truth (<- JR.eq (<- JR.call (<- JR.getField this "aRetangleFilledAnimationCacheList") "size_0" #[]) (JV.int 0)) then
        let mut l_rectangleFilledAnimation : JV := (<- JR.new "ARectangleFilledAnimation" #[])
        JR.setField l_rectangleFilledAnimation "x" l_x
        JR.setField l_rectangleFilledAnimation "y" l_y
        let _ := (<- JR.call l_rectangleFilledAnimation "setWidth_1" #[(<- JR.sub l_x2 l_x)])
        let _ := (<- JR.call l_rectangleFilledAnimation "setHeight_1" #[(<- JR.sub l_y2 l_y)])
        let _ := (<- JR.call (<- JR.aget (<- JR.getField this "animationListArray") (<- JR.call (<- JR.getField this "circularIndexUtil") "getIndex_0" #[])) "add_1" #[l_rectangleFilledAnimation])
        let _ := (<- JR.call (<- JR.getField this "aRetangleFilledAnimationInUseList") "add_1" #[l_rectangleFilledAnimation])
        pure ()
    else
        let mut l_rectangleFilledAnimation : JV := (<- JR.call (<- JR.getField this "aRetangleFilledAnimationCacheList") "removeAt_1" #[(<- JR.sub (<- JR.call (<- JR.getField this "aRetangleFilledAnimationCacheList") "size_0" #[]) (JV.int 1))])
        JR.setField l_rectangleFilledAnimation "x" l_x
        JR.setField l_rectangleFilledAnimation "y" l_y
        let _ := (<- JR.call l_rectangleFilledAnimation "setWidth_1" #[(<- JR.sub l_x2 l_x)])
        let _ := (<- JR.call l_rectangleFilledAnimation "setHeight_1" #[(<- JR.sub l_y2 l_y)])
        let _ := (<- JR.call (<- JR.aget (<- JR.getField this "animationListArray") (<- JR.call (<- JR.getField this "circularIndexUtil") "getIndex_0" #[])) "add_1" #[l_rectangleFilledAnimation])
        let _ := (<- JR.call (<- JR.getField this "aRetangleFilledAnimationInUseList") "add_1" #[l_rectangleFilledAnimation])
        pure ()
    pure JV.null


def m_paintXY_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_graphics : JV := (JR.arg jargs 0)
    let mut l_x : JV := (JR.asI (JR.arg jargs 1))
    let mut l_y : JV := (JR.asI (JR.arg jargs 2))
    let mut l_animationList : JV := (<- JR.getField this "animationList")
    let mut l_size : JV := (JR.asI (<- JR.call l_animationList "size_0" #[]))
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        let mut jfor12 := true
        repeat
            if !jfor12 then
                l_index := (JR.inc l_index)
                pure ()
            jfor12 := false
            if !(JR.truth (<- JR.lt l_index l_size)) then break
            if JR.truth (<- JR.instanceOf (<- JR.call l_animationList "get_1" #[l_index]) "GDPrimitiveDrawing_Stroke") then
                let mut l_end : JV := (JR.asI (<- JR.call this "paintStrokes_5" #[l_graphics, l_animationList, l_index, l_x, l_y]))
                if JR.truth (<- JR.gt l_end l_index) then
                    l_index := (JR.asI (<- JR.sub l_end (JV.int 1)))
                    continue
                pure ()
            let _ := (<- JR.call ((<- JR.call l_animationList "get_1" #[l_index])) "paintXY_3" #[l_graphics, l_x, l_y])
            pure ()
        pure ()
    pure JV.null


def m_paintThreedXYZ_4 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_graphics : JV := (JR.arg jargs 0)
    let mut l_x : JV := (JR.asI (JR.arg jargs 1))
    let mut l_y : JV := (JR.asI (JR.arg jargs 2))
    let mut l_z : JV := (JR.asI (JR.arg jargs 3))
    let mut l_animationList : JV := (<- JR.getField this "animationList")
    let mut l_size : JV := (JR.asI (<- JR.call l_animationList "size_0" #[]))
    let mut l_animation : JV := JV.null
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_index l_size)) then break
            l_animation := (<- JR.call l_animationList "get_1" #[l_index])
            let _ := (<- JR.call l_animation "paintThreedXYZ_4" #[l_graphics, l_x, l_y, l_z])
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Animation" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "GDPrimitiveDrawing",
    javaName := "org.allbinary.game.layer.GDPrimitiveDrawing",
    super := "Animation",
    interfaces := #[],
    isInterface := false,
    fields := #[("logUtil", JV.null), ("animationListArray", JV.null), ("circularIndexUtil", JV.null), ("colorAnimationInUseList", JV.null), ("colorAnimationCacheList", JV.null), ("aRetangleFilledAnimationInUseList", JV.null), ("aRetangleFilledAnimationCacheList", JV.null), ("animationList", JV.null), ("composite", JV.null), ("fill", (JV.int 0)), ("outline", (JV.int 0)), ("clearBetweenFrames", (JV.bool false)), ("strokes", JV.null), ("strokeIndex", (JV.int 0)), ("nextStroke", (JV.int 0)), ("absolute", (JV.bool false)), ("filled", (JV.bool false)), ("fillOpacity", (JV.int 0)), ("outlineSize", (JV.int 0)), ("outlineOpacity", (JV.int 0))],
    statics := #[],
    methods := #[
        ("over_2", #["int", "int"], true, m_over_2), 
        ("paintStrokes_5", #["Graphics", "BasicArrayList", "int", "int", "int"], false, m_paintStrokes_5), 
        ("drawBand_3", #["intArr", "intArr", "intArr"], false, m_drawBand_3), 
        ("clearShapes_0", #[], false, m_clearShapes_0), 
        ("rectangle_4", #["int", "int", "int", "int"], false, m_rectangle_4), 
        ("color_2", #["boolean", "int"], false, m_color_2), 
        ("draw_6", #["boolean", "int", "int", "int", "int", "int"], false, m_draw_6), 
        ("nextFrame_0", #[], false, m_nextFrame_0), 
        ("addFillColor_1", #["BasicColor"], false, m_addFillColor_1), 
        ("addFillRectangle_4", #["int", "int", "int", "int"], false, m_addFillRectangle_4), 
        ("paintXY_3", #["Graphics", "int", "int"], false, m_paintXY_3), 
        ("paintThreedXYZ_4", #["Graphics", "int", "int", "int"], false, m_paintThreedXYZ_4), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GDPrimitiveDrawing


namespace jclass_GDPrimitiveDrawing_Stroke

def jfields (this : JV) : JM JV := do
    JR.setField this "pixels" (<- JR.newArray "I" 1 #[(JV.int 0)])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_paintWithOutline_5 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_graphics : JV := (JR.arg jargs 0)
    let mut l_ax : JV := (JR.asI (JR.arg jargs 1))
    let mut l_ay : JV := (JR.asI (JR.arg jargs 2))
    let mut l_bx : JV := (JR.asI (JR.arg jargs 3))
    let mut l_by : JV := (JR.asI (JR.arg jargs 4))
    let mut l_sizeRadius : JV := (JR.asD (<- JR.cond (<- JR.getField this "rectangle") (do pure (JV.int 0)) (do pure ((<- JR.cond (<- JR.getField this "circle") (do pure (<- JR.getField this "size")) (do pure (<- JR.mul (JR.toD (<- JR.getField this "size")) (JV.double 0.5))))))))
    let mut l_extent : JV := (JR.asI (<- JR.add (JR.toI (<- JR.callStatic "Math" "ceil_1" #[l_sizeRadius])) (<- JR.getField this "thickness")))
    let mut l_minX : JV := (JR.asI (<- JR.callStatic "Math" "min_2" #[l_ax, l_bx]))
    let mut l_minY : JV := (JR.asI (<- JR.callStatic "Math" "min_2" #[l_ay, l_by]))
    let mut l_maxX : JV := (JR.asI (<- JR.callStatic "Math" "max_2" #[l_ax, l_bx]))
    let mut l_maxY : JV := (JR.asI (<- JR.callStatic "Math" "max_2" #[l_ay, l_by]))
    let mut l_left : JV := (JR.asI (<- JR.callStatic "Math" "max_2" #[(<- JR.call l_graphics "getClipX_0" #[]), (<- JR.sub l_minX l_extent)]))
    let mut l_top : JV := (JR.asI (<- JR.callStatic "Math" "max_2" #[(<- JR.call l_graphics "getClipY_0" #[]), (<- JR.sub l_minY l_extent)]))
    let mut l_right : JV := (JR.asI (<- JR.callStatic "Math" "min_2" #[(<- JR.add (<- JR.call l_graphics "getClipX_0" #[]) (<- JR.call l_graphics "getClipWidth_0" #[])), (<- JR.add (<- JR.add l_maxX l_extent) (JV.int 1))]))
    let mut l_bottom : JV := (JR.asI (<- JR.callStatic "Math" "min_2" #[(<- JR.add (<- JR.call l_graphics "getClipY_0" #[]) (<- JR.call l_graphics "getClipHeight_0" #[])), (<- JR.add (<- JR.add l_maxY l_extent) (JV.int 1))]))
    let mut l_width : JV := (JR.asI (<- JR.sub l_right l_left))
    let mut l_height : JV := (JR.asI (<- JR.sub l_bottom l_top))
    if JR.truth (<- JR.cor (<- JR.le l_width (JV.int 0)) (do pure (<- JR.le l_height (JV.int 0)))) then
        return JV.null
    if JR.truth (<- JR.lt (<- JR.alen (<- JR.getField this "pixels")) (<- JR.mul l_width l_height)) then
        JR.setField this "pixels" (<- JR.newArray "I" 1 #[(<- JR.mul l_width l_height)])
        pure ()
    let mut l_inside : JV := (JR.asI (<- JR.cond (<- JR.lt (<- JR.getField this "fill") (JV.int 0)) (do pure (JV.int 0)) (do pure (<- JR.bor ((<- JR.shl (<- JR.getField this "opacity") (JV.int 24))) ((<- JR.band (<- JR.getField this "fill") (JV.int (JR.wrapI 0xffffff))))))))
    let mut l_outside : JV := (JR.asI (<- JR.cond (<- JR.lt (<- JR.getField this "outline") (JV.int 0)) (do pure (JV.int 0)) (do pure (<- JR.bor ((<- JR.shl (<- JR.getField this "outlineAlpha") (JV.int 24))) ((<- JR.band (<- JR.getField this "outline") (JV.int (JR.wrapI 0xffffff))))))))
    let mut l_dx : JV := (JR.asD (JR.toD (<- JR.sub l_bx l_ax)))
    let mut l_dy : JV := (JR.asD (JR.toD (<- JR.sub l_by l_ay)))
    let mut l_length : JV := (JR.asD (<- JR.add (<- JR.mul l_dx l_dx) (<- JR.mul l_dy l_dy)))
    let mut l_edge : JV := (JR.asD (<- JR.add l_sizeRadius (JR.toD (<- JR.getField this "thickness"))))
    let mut l_index : JV := (JR.asI (JV.int 0))
    if true then
        let mut l_row : JV := (JR.asI l_top)
        repeat
            if !(JR.truth (<- JR.lt l_row l_bottom)) then break
            if true then
                let mut l_col : JV := (JR.asI l_left)
                repeat
                    if !(JR.truth (<- JR.lt l_col l_right)) then break
                    if JR.truth (<- JR.getField this "rectangle") then
                        let mut l_distance : JV := (JR.asI (<- JR.callStatic "Math" "max_2" #[(<- JR.callStatic "Math" "max_2" #[(<- JR.sub l_minX l_col), (<- JR.add (<- JR.sub l_col l_maxX) (JV.int 1))]), (<- JR.callStatic "Math" "max_2" #[(<- JR.sub l_minY l_row), (<- JR.add (<- JR.sub l_row l_maxY) (JV.int 1))])]))
                        let jtemp2 : JV := l_index
                        l_index := (JR.inc jtemp2)
                        JR.aset (<- JR.getField this "pixels") jtemp2 (JR.asI (<- JR.cond (<- JR.le l_distance (JV.int 0)) (do pure l_inside) (do pure (<- JR.cond (<- JR.le l_distance (<- JR.getField this "thickness")) (do pure l_outside) (do pure (JV.int 0))))))
                        pure ()
                    else
                        let mut l_s : JV := (JR.asD (<- JR.cond (<- JR.eq l_length (JV.double 0.0)) (do pure (JV.int 0)) (do pure (<- JR.callStatic "Math" "min_2" #[(JV.int 1), (<- JR.callStatic "Math" "max_2" #[(JV.int 0), (<- JR.div ((<- JR.add (<- JR.mul (JR.toD ((<- JR.sub l_col l_ax))) l_dx) (<- JR.mul (JR.toD ((<- JR.sub l_row l_ay))) l_dy))) l_length)])]))))
                        let mut l_x : JV := (JR.asD (<- JR.sub (JR.toD (<- JR.sub l_col l_ax)) (<- JR.mul l_s l_dx)))
                        let mut l_y : JV := (JR.asD (<- JR.sub (JR.toD (<- JR.sub l_row l_ay)) (<- JR.mul l_s l_dy)))
                        let mut l_square : JV := (JR.asD (<- JR.add (<- JR.mul l_x l_x) (<- JR.mul l_y l_y)))
                        let jtemp1 : JV := l_index
                        l_index := (JR.inc jtemp1)
                        JR.aset (<- JR.getField this "pixels") jtemp1 (JR.asI (<- JR.cond (<- JR.le l_square (<- JR.mul l_sizeRadius l_sizeRadius)) (do pure l_inside) (do pure (<- JR.cond (<- JR.le l_square (<- JR.mul l_edge l_edge)) (do pure l_outside) (do pure (JV.int 0))))))
                        pure ()
                    l_col := (JR.inc l_col)
                    pure ()
                pure ()
            l_row := (JR.inc l_row)
            pure ()
        pure ()
    let _ := (<- JR.call l_graphics "drawRGB_8" #[(<- JR.getField this "pixels"), (JV.int 0), l_width, l_left, l_top, l_width, l_height, (JV.bool true)])
    pure JV.null


def m_paintFill_5 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_graphics : JV := (JR.arg jargs 0)
    let mut l_ax : JV := (JR.asI (JR.arg jargs 1))
    let mut l_ay : JV := (JR.asI (JR.arg jargs 2))
    let mut l_bx : JV := (JR.asI (JR.arg jargs 3))
    let mut l_by : JV := (JR.asI (JR.arg jargs 4))
    if JR.truth (<- JR.cor (<- JR.eq (<- JR.getField this "opacity") (JV.int 0)) (do pure (<- JR.lt (<- JR.getField this "fill") (JV.int 0)))) then
        return JV.null
    let mut l_radius : JV := (JR.asI (<- JR.cond (<- JR.getField this "circle") (do pure (<- JR.getField this "size")) (do pure (<- JR.div ((<- JR.add (<- JR.getField this "size") (JV.int 1))) (JV.int 2)))))
    let mut l_left : JV := (JR.asI (<- JR.callStatic "Math" "max_2" #[(<- JR.call l_graphics "getClipX_0" #[]), (<- JR.sub (<- JR.callStatic "Math" "min_2" #[l_ax, l_bx]) l_radius)]))
    let mut l_top : JV := (JR.asI (<- JR.callStatic "Math" "max_2" #[(<- JR.call l_graphics "getClipY_0" #[]), (<- JR.sub (<- JR.callStatic "Math" "min_2" #[l_ay, l_by]) l_radius)]))
    let mut l_right : JV := (JR.asI (<- JR.callStatic "Math" "min_2" #[(<- JR.add (<- JR.call l_graphics "getClipX_0" #[]) (<- JR.call l_graphics "getClipWidth_0" #[])), (<- JR.add (<- JR.add (<- JR.callStatic "Math" "max_2" #[l_ax, l_bx]) l_radius) (JV.int 1))]))
    let mut l_bottom : JV := (JR.asI (<- JR.callStatic "Math" "min_2" #[(<- JR.add (<- JR.call l_graphics "getClipY_0" #[]) (<- JR.call l_graphics "getClipHeight_0" #[])), (<- JR.add (<- JR.add (<- JR.callStatic "Math" "max_2" #[l_ay, l_by]) l_radius) (JV.int 1))]))
    let mut l_width : JV := (JR.asI (<- JR.sub l_right l_left))
    let mut l_height : JV := (JR.asI (<- JR.sub l_bottom l_top))
    if JR.truth (<- JR.cor (<- JR.le l_width (JV.int 0)) (do pure (<- JR.le l_height (JV.int 0)))) then
        return JV.null
    if JR.truth (<- JR.lt (<- JR.alen (<- JR.getField this "pixels")) (<- JR.mul l_width l_height)) then
        JR.setField this "pixels" (<- JR.newArray "I" 1 #[(<- JR.mul l_width l_height)])
        pure ()
    let _ := (<- JR.callStatic "Arrays" "fill_4" #[(<- JR.getField this "pixels"), (JV.int 0), (<- JR.mul l_width l_height), (JV.int 0)])
    let _ := (<- JR.call this "raster_7" #[(<- JR.getField this "pixels"), l_left, l_top, l_width, l_height, (<- JR.sub l_ax (<- JR.getField this "x1")), (<- JR.sub l_ay (<- JR.getField this "y1"))])
    let _ := (<- JR.call l_graphics "drawRGB_8" #[(<- JR.getField this "pixels"), (JV.int 0), l_width, l_left, l_top, l_width, l_height, (JV.bool true)])
    pure JV.null


def m_raster_7 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_buffer : JV := (JR.arg jargs 0)
    let mut l_minX : JV := (JR.asI (JR.arg jargs 1))
    let mut l_minY : JV := (JR.asI (JR.arg jargs 2))
    let mut l_width : JV := (JR.asI (JR.arg jargs 3))
    let mut l_height : JV := (JR.asI (JR.arg jargs 4))
    let mut l_originX : JV := (JR.asI (JR.arg jargs 5))
    let mut l_originY : JV := (JR.asI (JR.arg jargs 6))
    if JR.truth (<- JR.cor (<- JR.eq (<- JR.getField this "opacity") (JV.int 0)) (do pure (<- JR.lt (<- JR.getField this "fill") (JV.int 0)))) then
        return JV.null
    let mut l_ax : JV := (JR.asI (<- JR.add l_originX (<- JR.getField this "x1")))
    let mut l_ay : JV := (JR.asI (<- JR.add l_originY (<- JR.getField this "y1")))
    let mut l_bx : JV := (JR.asI (<- JR.cond (<- JR.getField this "circle") (do pure l_ax) (do pure (<- JR.add l_originX (<- JR.getField this "x2")))))
    let mut l_by : JV := (JR.asI (<- JR.cond (<- JR.getField this "circle") (do pure l_ay) (do pure (<- JR.add l_originY (<- JR.getField this "y2")))))
    let mut l_radius : JV := (JR.asI (<- JR.cond (<- JR.getField this "circle") (do pure (<- JR.getField this "size")) (do pure (<- JR.div ((<- JR.add (<- JR.getField this "size") (JV.int 1))) (JV.int 2)))))
    let mut l_left : JV := (JR.asI (<- JR.callStatic "Math" "max_2" #[l_minX, (<- JR.sub (<- JR.callStatic "Math" "min_2" #[l_ax, l_bx]) l_radius)]))
    let mut l_top : JV := (JR.asI (<- JR.callStatic "Math" "max_2" #[l_minY, (<- JR.sub (<- JR.callStatic "Math" "min_2" #[l_ay, l_by]) l_radius)]))
    let mut l_right : JV := (JR.asI (<- JR.callStatic "Math" "min_2" #[(<- JR.add l_minX l_width), (<- JR.add (<- JR.add (<- JR.callStatic "Math" "max_2" #[l_ax, l_bx]) l_radius) (JV.int 1))]))
    let mut l_bottom : JV := (JR.asI (<- JR.callStatic "Math" "min_2" #[(<- JR.add l_minY l_height), (<- JR.add (<- JR.add (<- JR.callStatic "Math" "max_2" #[l_ay, l_by]) l_radius) (JV.int 1))]))
    let mut l_color : JV := (JR.asI (<- JR.bor ((<- JR.shl (<- JR.getField this "opacity") (JV.int 24))) ((<- JR.band (<- JR.getField this "fill") (JV.int (JR.wrapI 0xffffff))))))
    let mut l_dx : JV := (JR.asD (JR.toD (<- JR.sub l_bx l_ax)))
    let mut l_dy : JV := (JR.asD (JR.toD (<- JR.sub l_by l_ay)))
    let mut l_length : JV := (JR.asD (<- JR.add (<- JR.mul l_dx l_dx) (<- JR.mul l_dy l_dy)))
    let mut l_extent : JV := (JR.asD (<- JR.cond (<- JR.getField this "circle") (do pure (<- JR.getField this "size")) (do pure (<- JR.mul (JR.toD (<- JR.getField this "size")) (JV.double 0.5)))))
    if true then
        let mut l_row : JV := (JR.asI l_top)
        repeat
            if !(JR.truth (<- JR.lt l_row l_bottom)) then break
            let mut l_index : JV := (JR.asI (<- JR.sub (<- JR.add (<- JR.mul ((<- JR.sub l_row l_minY)) l_width) l_left) l_minX))
            if true then
                let mut l_col : JV := (JR.asI l_left)
                repeat
                    if !(JR.truth (<- JR.lt l_col l_right)) then break
                    let mut l_t : JV := (JR.asD (<- JR.cond (<- JR.eq l_length (JV.double 0.0)) (do pure (JV.int 0)) (do pure (<- JR.callStatic "Math" "max_2" #[(JV.int 0), (<- JR.callStatic "Math" "min_2" #[(JV.int 1), (<- JR.div ((<- JR.add (<- JR.mul (JR.toD ((<- JR.sub l_col l_ax))) l_dx) (<- JR.mul (JR.toD ((<- JR.sub l_row l_ay))) l_dy))) l_length)])]))))
                    let mut l_x : JV := (JR.asD (<- JR.sub (JR.toD (<- JR.sub l_col l_ax)) (<- JR.mul l_t l_dx)))
                    let mut l_y : JV := (JR.asD (<- JR.sub (JR.toD (<- JR.sub l_row l_ay)) (<- JR.mul l_t l_dy)))
                    if JR.truth (<- JR.le (<- JR.add (<- JR.mul l_x l_x) (<- JR.mul l_y l_y)) (<- JR.mul l_extent l_extent)) then
                        JR.aset l_buffer l_index (JR.asI (<- JR.callStatic "GDPrimitiveDrawing" "over_2" #[l_color, (<- JR.aget l_buffer l_index)]))
                        pure ()
                    l_index := (JR.inc l_index)
                    l_col := (JR.inc l_col)
                    pure ()
                pure ()
            l_row := (JR.inc l_row)
            pure ()
        pure ()
    pure JV.null


def m_paintXY_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_graphics : JV := (JR.arg jargs 0)
    let mut l_x : JV := (JR.asI (JR.arg jargs 1))
    let mut l_y : JV := (JR.asI (JR.arg jargs 2))
    let mut l_ax : JV := (JR.asI (<- JR.add l_x (<- JR.getField this "x1")))
    let mut l_ay : JV := (JR.asI (<- JR.add l_y (<- JR.getField this "y1")))
    if JR.truth (<- JR.cor (<- JR.getField this "rectangle") (do pure (<- JR.lt (<- JR.getField this "outlineAlpha") (JV.int 255)))) then
        let _ := (<- JR.call this "paintWithOutline_5" #[l_graphics, l_ax, l_ay, (<- JR.cond (<- JR.getField this "circle") (do pure l_ax) (do pure (<- JR.add l_x (<- JR.getField this "x2")))), (<- JR.cond (<- JR.getField this "circle") (do pure l_ay) (do pure (<- JR.add l_y (<- JR.getField this "y2"))))])
        return JV.null
    if JR.truth (<- JR.lt (<- JR.getField this "opacity") (JV.int 255)) then
        let _ := (<- JR.call this "paintFill_5" #[l_graphics, l_ax, l_ay, (<- JR.cond (<- JR.getField this "circle") (do pure l_ax) (do pure (<- JR.add l_x (<- JR.getField this "x2")))), (<- JR.cond (<- JR.getField this "circle") (do pure l_ay) (do pure (<- JR.add l_y (<- JR.getField this "y2"))))])
        pure ()
    if JR.truth (<- JR.getField this "circle") then
        if JR.truth (<- JR.cand (<- JR.ge (<- JR.getField this "fill") (JV.int 0)) (do pure (<- JR.eq (<- JR.getField this "opacity") (JV.int 255)))) then
            let _ := (<- JR.call l_graphics "setColor_1" #[(<- JR.bor (JV.int (JR.wrapI 0xff000000)) (<- JR.getField this "fill"))])
            let _ := (<- JR.call l_graphics "fillArc_6" #[(<- JR.sub l_ax (<- JR.getField this "size")), (<- JR.sub l_ay (<- JR.getField this "size")), (<- JR.mul (JV.int 2) (<- JR.getField this "size")), (<- JR.mul (JV.int 2) (<- JR.getField this "size")), (JV.int 0), (JV.int 360)])
            pure ()
        if JR.truth (<- JR.ge (<- JR.getField this "outline") (JV.int 0)) then
            let _ := (<- JR.call l_graphics "setColor_1" #[(<- JR.bor (JV.int (JR.wrapI 0xff000000)) (<- JR.getField this "outline"))])
            if true then
                let mut l_i : JV := (JR.asI (JV.int 0))
                repeat
                    if !(JR.truth (<- JR.lt l_i (<- JR.getField this "thickness"))) then break
                    let mut l_radius : JV := (JR.asI (<- JR.add (<- JR.getField this "size") l_i))
                    let _ := (<- JR.call l_graphics "drawArc_6" #[(<- JR.sub l_ax l_radius), (<- JR.sub l_ay l_radius), (<- JR.mul (JV.int 2) l_radius), (<- JR.mul (JV.int 2) l_radius), (JV.int 0), (JV.int 360)])
                    l_i := (JR.inc l_i)
                    pure ()
                pure ()
            pure ()
        return JV.null
    let mut l_bx : JV := (JR.asI (<- JR.add l_x (<- JR.getField this "x2")))
    let mut l_by : JV := (JR.asI (<- JR.add l_y (<- JR.getField this "y2")))
    let mut l_horizontal : JV := (<- JR.ge (<- JR.callStatic "Math" "abs_1" #[(<- JR.sub l_bx l_ax)]) (<- JR.callStatic "Math" "abs_1" #[(<- JR.sub l_by l_ay)]))
    let mut l_first : JV := (JR.asI (JR.neg ((<- JR.div (<- JR.getField this "size") (JV.int 2)))))
    if true then
        let mut l_index : JV := (JR.asI (JR.neg (<- JR.getField this "thickness")))
        let mut jfor5 := true
        repeat
            if !jfor5 then
                l_index := (JR.inc l_index)
                pure ()
            jfor5 := false
            if !(JR.truth (<- JR.lt l_index (<- JR.add (<- JR.getField this "size") (<- JR.getField this "thickness")))) then break
            if JR.truth (<- JR.cand (<- JR.cand (<- JR.ge l_index (JV.int 0)) (do pure (<- JR.lt l_index (<- JR.getField this "size")))) (do pure (<- JR.lt (<- JR.getField this "opacity") (JV.int 255)))) then
                continue
            let mut l_color : JV := (JR.asI (<- JR.cond (<- JR.cor (<- JR.lt l_index (JV.int 0)) (do pure (<- JR.ge l_index (<- JR.getField this "size")))) (do pure (<- JR.getField this "outline")) (do pure (<- JR.getField this "fill"))))
            if JR.truth (<- JR.lt l_color (JV.int 0)) then
                continue
            let _ := (<- JR.call l_graphics "setColor_1" #[(<- JR.bor (JV.int (JR.wrapI 0xff000000)) l_color)])
            let mut l_dx : JV := (JR.asI (<- JR.cond l_horizontal (do pure (JV.int 0)) (do pure (<- JR.add l_first l_index))))
            let mut l_dy : JV := (JR.asI (<- JR.cond l_horizontal (do pure (<- JR.add l_first l_index)) (do pure (JV.int 0))))
            let _ := (<- JR.call l_graphics "drawLine_4" #[(<- JR.add l_ax l_dx), (<- JR.add l_ay l_dy), (<- JR.add l_bx l_dx), (<- JR.add l_by l_dy)])
            pure ()
        pure ()
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Animation" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "GDPrimitiveDrawing_Stroke",
    javaName := "org.allbinary.game.layer.GDPrimitiveDrawing$Stroke",
    super := "Animation",
    interfaces := #[],
    isInterface := false,
    fields := #[("x1", (JV.int 0)), ("y1", (JV.int 0)), ("x2", (JV.int 0)), ("y2", (JV.int 0)), ("size", (JV.int 0)), ("fill", (JV.int 0)), ("outline", (JV.int 0)), ("thickness", (JV.int 0)), ("opacity", (JV.int 0)), ("circle", (JV.bool false)), ("rectangle", (JV.bool false)), ("outlineAlpha", (JV.int 0)), ("pixels", JV.null)],
    statics := #[],
    methods := #[
        ("paintWithOutline_5", #["Graphics", "int", "int", "int", "int"], false, m_paintWithOutline_5), 
        ("paintFill_5", #["Graphics", "int", "int", "int", "int"], false, m_paintFill_5), 
        ("raster_7", #["intArr", "int", "int", "int", "int", "int", "int"], false, m_raster_7), 
        ("paintXY_3", #["Graphics", "int", "int"], false, m_paintXY_3), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GDPrimitiveDrawing_Stroke


namespace jclass_GDPrimitiveDrawing_Band

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_paintXY_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_graphics : JV := (JR.arg jargs 0)
    let mut l_left : JV := (JR.asI (JR.arg jargs 1))
    let mut l_top : JV := (JR.asI (JR.arg jargs 2))
    if JR.truth (<- JR.ge (<- JR.getField this "fill") (JV.int 0)) then
        let _ := (<- JR.call l_graphics "setColor_1" #[(<- JR.bor (JV.int (JR.wrapI 0xff000000)) (<- JR.getField this "fill"))])
        let mut l_min : JV := (JR.asI (<- JR.sub (<- JR.call l_graphics "getClipX_0" #[]) l_left))
        let mut l_max : JV := (JR.asI (<- JR.add l_min (<- JR.call l_graphics "getClipWidth_0" #[])))
        if true then
            let mut l_i : JV := (JR.asI (JV.int 1))
            repeat
                if !(JR.truth (<- JR.lt l_i (<- JR.alen (<- JR.getField this "x")))) then break
                let mut l_start : JV := (JR.asI (<- JR.aget (<- JR.getField this "x") (<- JR.sub l_i (JV.int 1))))
                let mut l_width : JV := (JR.asI (<- JR.sub (<- JR.aget (<- JR.getField this "x") l_i) l_start))
                let mut l_end : JV := (JR.asI (<- JR.callStatic "Math" "min_2" #[l_max, (<- JR.aget (<- JR.getField this "x") l_i)]))
                if true then
                    let mut l_column : JV := (JR.asI (<- JR.callStatic "Math" "max_2" #[l_min, l_start]))
                    repeat
                        if !(JR.truth (<- JR.lt l_column l_end)) then break
                        let mut l_fraction : JV := (JR.asD (<- JR.div (JR.toD ((<- JR.sub l_column l_start))) (JR.toD l_width)))
                        let mut l_a : JV := (JR.asI (<- JR.add (<- JR.aget (<- JR.getField this "upper") (<- JR.sub l_i (JV.int 1))) (JR.toI (<- JR.callStatic "Math" "round_1" #[(<- JR.mul l_fraction (JR.toD ((<- JR.sub (<- JR.aget (<- JR.getField this "upper") l_i) (<- JR.aget (<- JR.getField this "upper") (<- JR.sub l_i (JV.int 1)))))))]))))
                        let mut l_b : JV := (JR.asI (<- JR.add (<- JR.aget (<- JR.getField this "lower") (<- JR.sub l_i (JV.int 1))) (JR.toI (<- JR.callStatic "Math" "round_1" #[(<- JR.mul l_fraction (JR.toD ((<- JR.sub (<- JR.aget (<- JR.getField this "lower") l_i) (<- JR.aget (<- JR.getField this "lower") (<- JR.sub l_i (JV.int 1)))))))]))))
                        let _ := (<- JR.call l_graphics "drawLine_4" #[(<- JR.add l_left l_column), (<- JR.add l_top l_a), (<- JR.add l_left l_column), (<- JR.add l_top l_b)])
                        l_column := (JR.inc l_column)
                        pure ()
                    pure ()
                l_i := (JR.inc l_i)
                pure ()
            pure ()
        pure ()
    if JR.truth (<- JR.lt (<- JR.getField this "outline") (JV.int 0)) then
        return JV.null
    let _ := (<- JR.call l_graphics "setColor_1" #[(<- JR.bor (JV.int (JR.wrapI 0xff000000)) (<- JR.getField this "outline"))])
    if true then
        let mut l_offset : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_offset (<- JR.getField this "thickness"))) then break
            if true then
                let mut l_i : JV := (JR.asI (JV.int 1))
                repeat
                    if !(JR.truth (<- JR.lt l_i (<- JR.alen (<- JR.getField this "x")))) then break
                    let _ := (<- JR.call l_graphics "drawLine_4" #[(<- JR.add l_left (<- JR.aget (<- JR.getField this "x") (<- JR.sub l_i (JV.int 1)))), (<- JR.sub (<- JR.add l_top (<- JR.aget (<- JR.getField this "upper") (<- JR.sub l_i (JV.int 1)))) l_offset), (<- JR.add l_left (<- JR.aget (<- JR.getField this "x") l_i)), (<- JR.sub (<- JR.add l_top (<- JR.aget (<- JR.getField this "upper") l_i)) l_offset)])
                    let _ := (<- JR.call l_graphics "drawLine_4" #[(<- JR.add l_left (<- JR.aget (<- JR.getField this "x") (<- JR.sub l_i (JV.int 1)))), (<- JR.add (<- JR.add l_top (<- JR.aget (<- JR.getField this "lower") (<- JR.sub l_i (JV.int 1)))) l_offset), (<- JR.add l_left (<- JR.aget (<- JR.getField this "x") l_i)), (<- JR.add (<- JR.add l_top (<- JR.aget (<- JR.getField this "lower") l_i)) l_offset)])
                    l_i := (JR.inc l_i)
                    pure ()
                pure ()
            let mut l_last : JV := (JR.asI (<- JR.sub (<- JR.alen (<- JR.getField this "x")) (JV.int 1)))
            let _ := (<- JR.call l_graphics "drawLine_4" #[(<- JR.add (<- JR.add l_left (<- JR.aget (<- JR.getField this "x") l_last)) l_offset), (<- JR.add l_top (<- JR.aget (<- JR.getField this "upper") l_last)), (<- JR.add (<- JR.add l_left (<- JR.aget (<- JR.getField this "x") l_last)) l_offset), (<- JR.add l_top (<- JR.aget (<- JR.getField this "lower") l_last))])
            l_offset := (JR.inc l_offset)
            pure ()
        pure ()
    pure JV.null


def jinit_4 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_x : JV := (JR.arg jargs 0)
    let mut l_upper : JV := (JR.arg jargs 1)
    let mut l_lower : JV := (JR.arg jargs 2)
    let mut l_painter : JV := (JR.arg jargs 3)
    let _ <- JR.superInit "Animation" this #[]
    let _ <- jfields this
    JR.setField this "x" l_x
    JR.setField this "upper" l_upper
    JR.setField this "lower" l_lower
    JR.setField this "fill" (JR.asI (<- JR.cond (<- JR.cand (<- JR.getField l_painter "filled") (do pure (<- JR.gt (<- JR.getField l_painter "fillOpacity") (JV.int 0)))) (do pure (<- JR.getField l_painter "fill")) (do pure (JV.int (-1)))))
    JR.setField this "outline" (JR.asI (<- JR.cond (<- JR.gt (<- JR.getField l_painter "outlineOpacity") (JV.int 0)) (do pure (<- JR.getField l_painter "outline")) (do pure (JV.int (-1)))))
    JR.setField this "thickness" (JR.asI (<- JR.getField l_painter "outlineSize"))
    pure this

initialize JR.registerClass {
    name := "GDPrimitiveDrawing_Band",
    javaName := "org.allbinary.game.layer.GDPrimitiveDrawing$Band",
    super := "Animation",
    interfaces := #[],
    isInterface := false,
    fields := #[("x", JV.null), ("upper", JV.null), ("lower", JV.null), ("fill", (JV.int 0)), ("outline", (JV.int 0)), ("thickness", (JV.int 0))],
    statics := #[],
    methods := #[
        ("paintXY_3", #["Graphics", "int", "int"], false, m_paintXY_3), 
        ("jinit_4", #["intArr", "intArr", "intArr", "GDPrimitiveDrawing"], false, jinit_4)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GDPrimitiveDrawing_Band


