-- Generated Code Do Not Modify
-- package org.allbinary.game.layer
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_GDGameLayer

def jfields (this : JV) : JM JV := do
    JR.setField this "stringUtil" (<- JR.callStatic "StringUtil" "getInstance_0" #[])
    JR.setField this "frameUtil" (<- JR.callStatic "FrameUtil" "getInstance_0" #[])
    JR.setField this "scaleFactorFactory" (<- JR.callStatic "ScaleFactorFactory" "getInstance_0" #[])
    JR.setField this "SCALE_FACTOR" (JR.asI (<- JR.getField (<- JR.getField this "scaleFactorFactory") "DEFAULT_SCALE_FACTOR"))
    JR.setField this "SCALE_FACTOR2" (JR.asI (<- JR.mul (<- JR.getField this "SCALE_FACTOR") (JV.int 2)))
    JR.setField this "quarterWidth" (JR.asI (<- JR.sub ((<- JR.shr (<- JR.callInherited this "GDGameLayer" "getHalfWidth_0" #[]) (JV.int 1))) (JV.int 1)))
    JR.setField this "quarterHeight" (JR.asI (<- JR.sub ((<- JR.shr (<- JR.callInherited this "GDGameLayer" "getHalfHeight_0" #[]) (JV.int 1))) (JV.int 1)))
    JR.setField this "indexedAnimationInterfaceArrayP" (<- JR.getStatic "NullIndexedAnimationFactory" "NULL_INDEXED_ANIMATION_ARRAY")
    JR.setField this "linkedGDGameLayerList" (<- JR.new "BasicArrayListD" #[])
    JR.setField this "tileSurfaces" (<- JR.getStatic "GDGameLayer" "NO_TILE_SURFACES")
    JR.setField this "spriteMask" this
    JR.setField this "bitmapText" (<- JR.getStatic "GDBitmapText" "EMPTY")
    JR.setField this "rectanglePath" (<- JR.getStatic "GDRectanglePath" "EMPTY")
    JR.setField this "strokeSurface" (<- JR.getStatic "GDStrokeSurface" "EMPTY")
    JR.setField this "abilities" (<- JR.getStatic "GDAbilityBar" "EMPTY")
    JR.setField this "viewControl" (<- JR.getStatic "GDViewControl" "EMPTY")
    JR.setField this "field" (<- JR.getStatic "GDMarchingField" "EMPTY")
    JR.setField this "fieldMask" (<- JR.getStatic "GDMarchingField" "EMPTY")
    JR.setField this "scrollView" (<- JR.getStatic "GDScrollView" "EMPTY")
    JR.setField this "buttonEffect" (<- JR.getStatic "GDButtonEffect" "EMPTY")
    JR.setField this "styledText" (<- JR.getStatic "GDRichText" "NONE")
    JR.setField this "pathOverlay" (<- JR.getStatic "GDPathMotion" "EMPTY")
    JR.setField this "emitters" (<- JR.getStatic "GDGameLayer" "NO_EMITTERS")
    JR.setField this "panelMargins" (<- JR.newArray "I" 1 #[(JV.int 0)])
    JR.setField this "worldImage" (<- JR.getStatic "GDGameLayer" "NO_WORLD_IMAGE")
    JR.setField this "recolorizer" (<- JR.getStatic "GDRecolorizer" "EMPTY")
    JR.setField this "skeleton" (<- JR.getStatic "GDSkeletalSprite" "EMPTY")
    JR.setField this "tiledScene" (<- JR.getStatic "GDTiledScene" "EMPTY")
    JR.setField this "grid" (<- JR.getStatic "GDMutableGrid" "EMPTY")
    JR.setField this "renderView" (<- JR.getStatic "GDRenderView" "EMPTY")
    JR.setField this "lightMap" (<- JR.getStatic "GDLightMap" "NONE")
    JR.setField this "selector" (<- JR.getStatic "GDLevelSelector" "NONE")
    JR.setField this "minimap" (<- JR.getStatic "GDMinimap" "NONE")
    JR.setField this "chatBubble" (<- JR.getStatic "GDChatBubble" "NONE")
    JR.setField this "viewZoom" (JR.asD (JV.double 1.0))
    JR.setField this "titleMenu" (<- JR.getStatic "GDTitleMenu" "EMPTY")
    JR.setField this "upgradePicker" (<- JR.getStatic "GDUpgradePicker" "EMPTY")
    JR.setField this "gamepadTester" (<- JR.getStatic "GDGamepadTester" "NONE")
    JR.setField this "weaponHud" (<- JR.getStatic "GDWeaponHud" "EMPTY")
    JR.setField this "characterSelector" (<- JR.getStatic "GDCharacterSelector" "EMPTY")
    JR.setField this "questPanel" (<- JR.getField (<- JR.getStatic "GDQuestUI" "Panel") "EMPTY")
    JR.setField this "gameOverDialog" (<- JR.getStatic "GDGameOverDialog" "EMPTY")
    JR.setField this "dialogueBox" (<- JR.getStatic "GDDialogueBox" "EMPTY")
    JR.setField this "transition" (<- JR.getStatic "GDFlashTransition" "NONE")
    JR.setField this "dialog" (<- JR.getStatic "GDSettingsDialog" "EMPTY")
    JR.setField this "shop" (<- JR.getStatic "GDShopDialog" "EMPTY")
    JR.setField this "floatingLabel" (JV.str "")
    JR.setField this "sceneLayerVisible" (JV.bool true)
    JR.setField this "scalableProcessor" (<- JR.callStatic "ScalableBaseProcessor" "getInstance_0" #[])
    JR.setField this "moveProcessor" (<- JR.newWith "GDGameLayer_MoveProcessor" this #[] #[this])
    JR.setField this "processor" (<- JR.getField this "moveProcessor")
    JR.setField this "velocityBehavior" (<- JR.getStatic "DragVelocityBehavior" "instance")
    JR.setField this "textChangeListener" (<- JR.newWith "GDGameLayer_GDTextChangeListener" this #[] #[this])
    JR.setField this "timedAnimation" (JR.asI (JV.int (-1)))
    JR.setField this "textEntryValue" (JV.str "")
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "GDGameLayer" "NO_TILE_SURFACES" (<- JR.newArray "I" 1 #[(JV.int 0)])
    JR.setStatic "GDGameLayer" "NO_WORLD_IMAGE" (<- JR.newArray "L" 1 #[(JV.int 0)])
    JR.setStatic "GDGameLayer" "SHARED_FRAME_FACTORY" (<- JR.arrayOf "L" #[(<- JR.callStatic "NullRotationAnimationFactory" "getFactoryInstance_0" #[])])
    JR.setStatic "GDGameLayer" "NO_EMITTERS" (<- JR.newArray "L" 1 #[(JV.int 0)])
    pure JV.null


def m_clipToSprite_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_source : JV := (JR.arg jargs 0)
    let mut l_anchorX : JV := (JR.asD (JR.arg jargs 1))
    let mut l_anchorY : JV := (JR.asD (JR.arg jargs 2))
    if JR.truth (<- JR.eq l_source this) then
        return JV.null
    JR.setField this "spriteMask" l_source
    JR.setField this "maskAssignment" (JR.asI (<- JR.getField l_source "assignment"))
    JR.setField l_source "maskSource" (JV.bool true)
    JR.setField (<- JR.getField l_source "gdObject") "maskAnchorX" (JR.asD l_anchorX)
    JR.setField (<- JR.getField l_source "gdObject") "maskAnchorY" (JR.asD l_anchorY)
    pure JV.null


def m_initPathDrawing_4 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_absolute : JV := (JR.arg jargs 0)
    let mut l_fill : JV := (JR.asI (JR.arg jargs 1))
    let mut l_outline : JV := (JR.asI (JR.arg jargs 2))
    let mut l_thickness : JV := (JR.asI (JR.arg jargs 3))
    let _ := (<- JR.call this "initPathDrawing_5" #[l_absolute, l_fill, l_outline, l_thickness, (JV.bool true)])
    pure JV.null


def m_initPathDrawing_5 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_absolute : JV := (JR.arg jargs 0)
    let mut l_fill : JV := (JR.asI (JR.arg jargs 1))
    let mut l_outline : JV := (JR.asI (JR.arg jargs 2))
    let mut l_thickness : JV := (JR.asI (JR.arg jargs 3))
    let mut l_clearBetweenFrames : JV := (JR.arg jargs 4)
    let mut l_drawing : JV := (<- JR.new "GDPrimitiveDrawing" #[])
    JR.setField l_drawing "clearBetweenFrames" l_clearBetweenFrames
    JR.setField l_drawing "absolute" l_absolute
    let _ := (<- JR.call l_drawing "color_2" #[(JV.bool true), l_fill])
    let _ := (<- JR.call l_drawing "color_2" #[(JV.bool false), l_outline])
    JR.setField l_drawing "outlineSize" (JR.asI l_thickness)
    JR.setField this "primitiveDrawing" l_drawing
    pure JV.null


def m_initRectanglePath_7 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_width : JV := (JR.asD (JR.arg jargs 0))
    let mut l_height : JV := (JR.asD (JR.arg jargs 1))
    let mut l_horizontal : JV := (JR.asD (JR.arg jargs 2))
    let mut l_vertical : JV := (JR.asD (JR.arg jargs 3))
    let mut l_clockwise : JV := (JR.arg jargs 4)
    let mut l_corner : JV := (JR.arg jargs 5)
    let mut l_easing : JV := (JR.arg jargs 6)
    JR.setField this "rectanglePath" (<- JR.new "GDRectanglePath" #[this, l_width, l_height, l_horizontal, l_vertical, l_clockwise, l_corner, l_easing])
    pure JV.null


def m_rectangleCoordinate_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_owners : JV := (JR.arg jargs 0)
    let mut l_property : JV := (JR.arg jargs 1)
    if JR.truth (<- JR.eq (<- JR.call l_owners "size_0" #[]) (JV.int 0)) then
        return (JR.asI (JV.int 0))
    let mut l_owner : JV := (<- JR.call l_owners "get_1" #[(JV.int 0)])
    return (JR.asI (JR.toI (<- JR.callStatic "Math" "round_1" #[(<- JR.call (<- JR.getField l_owner "rectanglePath") "value_1" #[l_property])])))


def m_initAbilityBar_10 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_atlas : JV := (JR.arg jargs 0)
    let mut l_names : JV := (JR.arg jargs 1)
    let mut l_width : JV := (JR.asI (JR.arg jargs 2))
    let mut l_height : JV := (JR.asI (JR.arg jargs 3))
    let mut l_x : JV := (JR.asI (JR.arg jargs 4))
    let mut l_y : JV := (JR.asI (JR.arg jargs 5))
    let mut l_size : JV := (JR.asI (JR.arg jargs 6))
    let mut l_spacing : JV := (JR.asI (JR.arg jargs 7))
    let mut l_vertical : JV := (JR.arg jargs 8)
    let mut l_keys : JV := (JR.arg jargs 9)
    JR.setField this "abilities" (<- JR.new "GDAbilityBar" #[l_atlas, l_names, l_width, l_height, l_x, l_y, l_size, l_spacing, l_vertical, l_keys])
    let _ := (<- JR.call (<- JR.getField this "gdObject") "updateSize_2" #[l_width, l_height])
    let _ := (<- JR.callInherited this "GDGameLayer" "setWidth_1" #[l_width])
    let _ := (<- JR.callInherited this "GDGameLayer" "setHeight_1" #[l_height])
    pure JV.null


def m_control_0 (this : JV) (jargs : Array JV) : JM JV := do
    if JR.truth (<- JR.eq (<- JR.getField this "viewControl") (<- JR.getStatic "GDViewControl" "EMPTY")) then
        JR.setField this "viewControl" (<- JR.new "GDViewControl" #[])
        pure ()
    return (<- JR.getField this "viewControl")


def m_initField_4 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_width : JV := (JR.asI (JR.arg jargs 0))
    let mut l_height : JV := (JR.asI (JR.arg jargs 1))
    let mut l_cellWidth : JV := (JR.asI (JR.arg jargs 2))
    let mut l_cellHeight : JV := (JR.asI (JR.arg jargs 3))
    JR.setField this "field" (<- JR.new "GDMarchingField" #[l_width, l_height, l_cellWidth, l_cellHeight])
    pure JV.null


def m_initResourceBar_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_maximum : JV := (JR.asI (JR.arg jargs 0))
    let mut l_value : JV := (JR.asD (JR.arg jargs 1))
    JR.setField this "barMaximum" (JR.asI l_maximum)
    let _ := (<- JR.call this "setBarValue_1" #[l_value])
    pure JV.null


def m_barValue_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JR.asD (<- JR.getField this "barValue"))


def m_setBarValue_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.asD (JR.arg jargs 0))
    JR.setField this "barValue" (JR.asD (<- JR.callStatic "Math" "max_2" #[(JV.int 0), (<- JR.callStatic "Math" "min_2" #[l_value, (<- JR.getField this "barMaximum")])]))
    let mut l_frame : JV := (JR.asI (JR.toI (<- JR.callStatic "Math" "round_1" #[(<- JR.getField this "barValue")])))
    if JR.truth (<- JR.call (<- JR.getField this "gdObject") "setAnimationByIndex_1" #[l_frame]) then
        let _ := (<- JR.call this "resetAnimation_0" #[])
        pure ()
    pure JV.null


def m_score_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JR.asD (<- JR.getField this "score"))


def m_setScore_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.asD (JR.arg jargs 0))
    JR.setField this "score" (JR.asD l_value)
    let _ := (<- JR.call (<- JR.getField this "bitmapText") "setText_1" #[(<- JR.concat (JV.str "@") ((<- JR.cond (<- JR.eq l_value (JR.toD (JR.toJ l_value))) (do pure (<- JR.callStatic "Long" "toString_1" #[(JR.toJ l_value)])) (do pure (<- JR.callStatic "Double" "toString_1" #[l_value])))))])
    pure JV.null


def m_initScore_6 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_asset : JV := (JR.arg jargs 0)
    let mut l_metrics : JV := (JR.arg jargs 1)
    let mut l_width : JV := (JR.asI (JR.arg jargs 2))
    let mut l_height : JV := (JR.asI (JR.arg jargs 3))
    let mut l_rgb : JV := (JR.asI (JR.arg jargs 4))
    let mut l_value : JV := (JR.asD (JR.arg jargs 5))
    let _ := (<- JR.call this "initBitmapText_6" #[l_asset, l_metrics, (JV.double 1.0), (JV.int 0), (JV.int (JR.wrapI 0xffffff)), (JV.str "")])
    let _ := (<- JR.call (<- JR.getField this "bitmapText") "colorGlyphs_2" #[(JV.str "0123456789-."), l_rgb])
    let _ := (<- JR.call (<- JR.getField this "gdObject") "updateSize_2" #[l_width, l_height])
    let _ := (<- JR.callInherited this "GDGameLayer" "setWidth_1" #[l_width])
    let _ := (<- JR.callInherited this "GDGameLayer" "setHeight_1" #[l_height])
    let _ := (<- JR.call this "setScore_1" #[l_value])
    pure JV.null


def m_initScrollView_5 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_asset : JV := (JR.arg jargs 0)
    let mut l_width : JV := (JR.asI (JR.arg jargs 1))
    let mut l_height : JV := (JR.asI (JR.arg jargs 2))
    let mut l_track : JV := (JR.asI (JR.arg jargs 3))
    let mut l_thumb : JV := (JR.asI (JR.arg jargs 4))
    JR.setField this "scrollView" (<- JR.new "GDScrollView" #[l_asset, l_width, l_height, l_track, l_thumb])
    let _ := (<- JR.call (<- JR.getField this "gdObject") "updateSize_2" #[l_width, l_height])
    let _ := (<- JR.callInherited this "GDGameLayer" "setWidth_1" #[l_width])
    let _ := (<- JR.callInherited this "GDGameLayer" "setHeight_1" #[l_height])
    pure JV.null


def m_textStyle_0 (this : JV) (jargs : Array JV) : JM JV := do
    if JR.truth (<- JR.eq (<- JR.getField this "styledText") (<- JR.getStatic "GDRichText" "NONE")) then
        JR.setField this "styledText" (<- JR.new "GDRichText" #[])
        pure ()
    return (<- JR.getField this "styledText")


def m_setTextGeometry_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_width : JV := (JR.asI (JR.arg jargs 0))
    let mut l_height : JV := (JR.asI (JR.arg jargs 1))
    let _ := (<- JR.call (<- JR.getField this "gdObject") "updateSize_2" #[l_width, l_height])
    let _ := (<- JR.callInherited this "GDGameLayer" "setWidth_1" #[l_width])
    let _ := (<- JR.callInherited this "GDGameLayer" "setHeight_1" #[l_height])
    pure JV.null


def m_initBitmapText_6 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_image : JV := (JR.arg jargs 0)
    let mut l_metrics : JV := (JR.arg jargs 1)
    let mut l_scale : JV := (JR.asD (JR.arg jargs 2))
    let mut l_wrap : JV := (JR.asI (JR.arg jargs 3))
    let mut l_tint : JV := (JR.asI (JR.arg jargs 4))
    let mut l_initial : JV := (JR.arg jargs 5)
    if JR.truth (<- JR.eq (<- JR.getField this "bitmapText") (<- JR.getStatic "GDBitmapText" "EMPTY")) then
        JR.setField this "bitmapText" (<- JR.new "GDBitmapText" #[l_image, l_metrics, l_scale, l_wrap, l_tint, l_initial])
        pure ()
    pure JV.null


def m_reflect_4 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_source : JV := (JR.arg jargs 0)
    let mut l_x : JV := (JR.asI (JR.arg jargs 1))
    let mut l_y : JV := (JR.asI (JR.arg jargs 2))
    let mut l_opacity : JV := (JR.asI (JR.arg jargs 3))
    JR.setField this "mirrored" (JV.bool true)
    let mut l_original : JV := (<- JR.getField l_source "gdObject")
    JR.setField (<- JR.getField this "gdObject") "zOrder" (JR.asI (<- JR.sub (<- JR.getField l_original "zOrder") (JV.int 1)))
    let _ := (<- JR.call this "setPosition_3" #[l_x, l_y, (<- JR.getField (<- JR.getField this "gdObject") "zOrder")])
    JR.setField (<- JR.getField this "gdObject") "opacity" (<- JR.callStatic "Math" "max_2" #[(JV.int 0), (<- JR.callStatic "Math" "min_2" #[(JV.int 255), l_opacity])])
    JR.setField (<- JR.getField this "gdObject") "scaleX" (<- JR.getField l_original "scaleX")
    if JR.truth (<- JR.lt (<- JR.getField l_original "animation") (<- JR.alen (<- JR.getField this "initIndexedAnimationInterfaceArrayP"))) then
        JR.setField (<- JR.getField this "gdObject") "animation" (JR.asI (<- JR.getField l_original "animation"))
        let _ := (<- JR.call (<- JR.aget (<- JR.getField this "initIndexedAnimationInterfaceArrayP") (<- JR.getField l_original "animation")) "setFrame_1" #[(<- JR.call (<- JR.aget (<- JR.getField l_source "initIndexedAnimationInterfaceArrayP") (<- JR.getField l_original "animation")) "getFrame_0" #[])])
        pure ()
    let _ := (<- JR.call (<- JR.getField this "gdObject") "setAngle_2" #[(JR.toS (JR.neg (<- JR.call l_original "Angle_0" #[]))), this])
    let _ := (<- JR.call this "updateGDObject_1" #[(JV.int 0)])
    pure JV.null


def m_configureUnits_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_unitWidth : JV := (JR.asI (JR.arg jargs 0))
    let mut l_width : JV := (JR.asI (JR.arg jargs 1))
    let mut l_height : JV := (JR.asI (JR.arg jargs 2))
    if JR.truth (<- JR.eq (<- JR.getField this "unitWidth") (JV.int 0)) then
        JR.setField this "unitWidth" (JR.asI l_unitWidth)
        JR.setField this "fullWidth" (JR.asI l_width)
        let _ := (<- JR.call (<- JR.getField this "gdObject") "updateSize_2" #[l_width, l_height])
        pure ()
    pure JV.null


def m_setUnits_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.asD (JR.arg jargs 0))
    if JR.truth (<- JR.gt (<- JR.getField this "unitWidth") (JV.int 0)) then
        let _ := (<- JR.call (<- JR.getField this "gdObject") "updateSize_2" #[(JR.toI (<- JR.callStatic "Math" "max_2" #[(JV.int 0), (<- JR.callStatic "Math" "min_2" #[(<- JR.getField this "fullWidth"), (<- JR.mul l_value (JR.toD (<- JR.getField this "unitWidth")))])])), (<- JR.getField (<- JR.getField this "gdObject") "height")])
        pure ()
    pure JV.null


def m_configurePanel_5 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_left : JV := (JR.asI (JR.arg jargs 0))
    let mut l_top : JV := (JR.asI (JR.arg jargs 1))
    let mut l_right : JV := (JR.asI (JR.arg jargs 2))
    let mut l_bottom : JV := (JR.asI (JR.arg jargs 3))
    let mut l_tiled : JV := (JR.arg jargs 4)
    if JR.truth (<- JR.eq (<- JR.alen (<- JR.getField this "panelMargins")) (JV.int 0)) then
        JR.setField this "panelMargins" (<- JR.arrayOf "I" #[l_left, l_top, l_right, l_bottom])
        JR.setField this "panelTiled" l_tiled
        pure ()
    pure JV.null


def m_initGrid_7 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_image : JV := (JR.arg jargs 0)
    let mut l_atlas : JV := (JR.arg jargs 1)
    let mut l_columns : JV := (JR.asI (JR.arg jargs 2))
    let mut l_rows : JV := (JR.asI (JR.arg jargs 3))
    let mut l_size : JV := (JR.asI (JR.arg jargs 4))
    let mut l_cells : JV := (JR.arg jargs 5)
    let mut l_solid : JV := (JR.arg jargs 6)
    JR.setField this "worldImage" (<- JR.arrayOf "L" #[(<- JR.new "GDWorldImage" #[l_image])])
    JR.setField this "grid" (<- JR.new "GDMutableGrid" #[this, l_atlas, l_columns, l_rows, l_size, l_cells, l_solid])
    pure JV.null


def m_initTiledScene_6 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_image : JV := (JR.arg jargs 0)
    let mut l_map : JV := (JR.arg jargs 1)
    let mut l_mode : JV := (JR.arg jargs 2)
    let mut l_index : JV := (JR.asI (JR.arg jargs 3))
    let mut l_fps : JV := (JR.asD (JR.arg jargs 4))
    let mut l_speed : JV := (JR.asD (JR.arg jargs 5))
    JR.setField this "worldImage" (<- JR.arrayOf "L" #[(<- JR.new "GDWorldImage" #[l_image])])
    JR.setField this "tiledScene" (<- JR.new "GDTiledScene" #[l_map, l_mode, l_index, l_fps, l_speed])
    pure JV.null


def m_pathBox_4 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_x1 : JV := (JR.asI (JR.arg jargs 0))
    let mut l_y1 : JV := (JR.asI (JR.arg jargs 1))
    let mut l_x2 : JV := (JR.asI (JR.arg jargs 2))
    let mut l_y2 : JV := (JR.asI (JR.arg jargs 3))
    let mut l_sx : JV := (JR.asD (<- JR.callStatic "Math" "abs_1" #[(<- JR.getField (<- JR.getField this "gdObject") "scaleX")]))
    let mut l_sy : JV := (JR.asD (<- JR.callStatic "Math" "abs_1" #[(<- JR.getField (<- JR.getField this "gdObject") "scaleY")]))
    JR.setField this "pathLeft" (JR.asD (<- JR.mul ((<- JR.sub (<- JR.callStatic "Math" "min_2" #[l_x1, l_x2]) (<- JR.getField this "pathOriginX"))) l_sx))
    JR.setField this "pathTop" (JR.asD (<- JR.mul ((<- JR.sub (<- JR.callStatic "Math" "min_2" #[l_y1, l_y2]) (<- JR.getField this "pathOriginY"))) l_sy))
    JR.setField this "pathRight" (JR.asD (<- JR.mul ((<- JR.sub (<- JR.callStatic "Math" "max_2" #[l_x1, l_x2]) (<- JR.getField this "pathOriginX"))) l_sx))
    JR.setField this "pathBottom" (JR.asD (<- JR.mul ((<- JR.sub (<- JR.callStatic "Math" "max_2" #[l_y1, l_y2]) (<- JR.getField this "pathOriginY"))) l_sy))
    JR.setField this "hasPathBox" (JV.bool true)
    pure JV.null


def m_hasPathBox_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.cand (<- JR.getField this "hasPathBox") (do pure (<- JR.eq (JR.toI (<- JR.call (<- JR.getField this "gdObject") "Angle_0" #[])) (JV.int 0))))


def m_pathContact_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_other : JV := (JR.arg jargs 0)
    return (<- JR.cand (<- JR.cand (<- JR.cand (<- JR.ge (<- JR.add (<- JR.callInherited this "GDGameLayer" "getXP_0" #[]) (<- JR.getField this "pathRight")) (<- JR.add (<- JR.call l_other "getXP_0" #[]) (<- JR.getField l_other "pathLeft"))) (do pure (<- JR.ge (<- JR.add (<- JR.call l_other "getXP_0" #[]) (<- JR.getField l_other "pathRight")) (<- JR.add (<- JR.callInherited this "GDGameLayer" "getXP_0" #[]) (<- JR.getField this "pathLeft"))))) (do pure (<- JR.ge (<- JR.add (<- JR.callInherited this "GDGameLayer" "getYP_0" #[]) (<- JR.getField this "pathBottom")) (<- JR.add (<- JR.call l_other "getYP_0" #[]) (<- JR.getField l_other "pathTop"))))) (do pure (<- JR.ge (<- JR.add (<- JR.call l_other "getYP_0" #[]) (<- JR.getField l_other "pathBottom")) (<- JR.add (<- JR.callInherited this "GDGameLayer" "getYP_0" #[]) (<- JR.getField this "pathTop")))))


def m_hasPathOrigin_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.cand (<- JR.getField this "pathFrame") (do pure ((<- JR.cor (<- JR.ne (<- JR.getField this "pathOriginX") (JV.double 0.0)) (do pure (<- JR.ne (<- JR.getField this "pathOriginY") (JV.double 0.0)))))))


def m_spriteOriginX_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JR.asI (JR.toI (<- JR.callStatic "Math" "round_1" #[(<- JR.mul (<- JR.getField this "pathOriginX") (<- JR.callStatic "Math" "abs_1" #[(<- JR.getField (<- JR.getField this "gdObject") "scaleX")]))])))


def m_spriteOriginY_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JR.asI (JR.toI (<- JR.callStatic "Math" "round_1" #[(<- JR.mul (<- JR.getField this "pathOriginY") (<- JR.callStatic "Math" "abs_1" #[(<- JR.getField (<- JR.getField this "gdObject") "scaleY")]))])))


def m_pathContains_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_x : JV := (JR.asI (JR.arg jargs 0))
    let mut l_y : JV := (JR.asI (JR.arg jargs 1))
    let mut l_sx : JV := (JR.asD (<- JR.callStatic "Math" "abs_1" #[(<- JR.getField (<- JR.getField this "gdObject") "scaleX")]))
    let mut l_sy : JV := (JR.asD (<- JR.callStatic "Math" "abs_1" #[(<- JR.getField (<- JR.getField this "gdObject") "scaleY")]))
    let mut l_dx : JV := (JR.asD (<- JR.add (<- JR.sub l_x (<- JR.callInherited this "GDGameLayer" "getXP_0" #[])) (<- JR.mul (<- JR.getField this "pathOriginX") l_sx)))
    let mut l_dy : JV := (JR.asD (<- JR.add (<- JR.sub l_y (<- JR.callInherited this "GDGameLayer" "getYP_0" #[])) (<- JR.mul (<- JR.getField this "pathOriginY") l_sy)))
    return (<- JR.cand (<- JR.cand (<- JR.cand (<- JR.ge l_dx (JV.double 0.0)) (do pure (<- JR.lt l_dx (<- JR.mul (<- JR.getField (<- JR.getField this "gdObject") "width") l_sx)))) (do pure (<- JR.ge l_dy (JV.double 0.0)))) (do pure (<- JR.lt l_dy (<- JR.mul (<- JR.getField (<- JR.getField this "gdObject") "height") l_sy))))


def m_pathFrame_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_frame : JV := (JR.arg jargs 0)
    let mut l_originX : JV := (JR.asD (JR.arg jargs 1))
    let mut l_originY : JV := (JR.asD (JR.arg jargs 2))
    JR.setField this "hasPathBox" (JV.bool false)
    JR.setField this "worldImage" l_frame
    JR.setField this "pathFrame" (JV.bool true)
    JR.setField this "pathOriginX" (JR.asD l_originX)
    JR.setField this "pathOriginY" (JR.asD l_originY)
    pure JV.null


def m_setSliderAngle_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_angle : JV := (JR.asI (JR.arg jargs 0))
    JR.setField this "sliderAngle" (JR.asI (<- JR.cond (<- JR.call (<- JR.callStatic "GDCameraProjection" "getInstance_0" #[]) "supportsSliderRotation_0" #[]) (do pure l_angle) (do pure (JV.int 0))))
    pure JV.null


def m_sliderCoordinate_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_x : JV := (JR.asI (JR.arg jargs 0))
    let mut l_y : JV := (JR.asI (JR.arg jargs 1))
    let mut l_horizontal : JV := (JR.arg jargs 2)
    if JR.truth (<- JR.eq (<- JR.getField this "sliderAngle") (JV.int 0)) then
        return (JR.asI (<- JR.cond l_horizontal (do pure l_x) (do pure l_y)))
    let mut l_centerX : JV := (JR.asD (<- JR.mul ((<- JR.add (<- JR.callInherited this "GDGameLayer" "getXP_0" #[]) (<- JR.callInherited this "GDGameLayer" "getX2_0" #[]))) (JV.double 0.5)))
    let mut l_centerY : JV := (JR.asD (<- JR.mul ((<- JR.add (<- JR.callInherited this "GDGameLayer" "getYP_0" #[]) (<- JR.callInherited this "GDGameLayer" "getY2_0" #[]))) (JV.double 0.5)))
    let mut l_angle : JV := (JR.asD (<- JR.callStatic "Math" "toRadians_1" #[(<- JR.getField this "sliderAngle")]))
    let mut l_dx : JV := (JR.asD (<- JR.sub (JR.toD l_x) l_centerX))
    let mut l_dy : JV := (JR.asD (<- JR.sub (JR.toD l_y) l_centerY))
    return (JR.asI (JR.toI (<- JR.callStatic "Math" "round_1" #[(<- JR.cond l_horizontal (do pure (<- JR.add (<- JR.add l_centerX (<- JR.mul l_dx (<- JR.callStatic "Math" "cos_1" #[l_angle]))) (<- JR.mul l_dy (<- JR.callStatic "Math" "sin_1" #[l_angle])))) (do pure (<- JR.add (<- JR.sub l_centerY (<- JR.mul l_dx (<- JR.callStatic "Math" "sin_1" #[l_angle]))) (<- JR.mul l_dy (<- JR.callStatic "Math" "cos_1" #[l_angle])))))])))


def m_initSelector_5 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_resource : JV := (JR.arg jargs 0)
    let mut l_total : JV := (JR.asI (JR.arg jargs 1))
    let mut l_unlocked : JV := (JR.asI (JR.arg jargs 2))
    let mut l_showStars : JV := (JR.arg jargs 3)
    let mut l_positions : JV := (JR.arg jargs 4)
    if JR.truth (<- JR.eq (<- JR.getField this "selector") (<- JR.getStatic "GDLevelSelector" "NONE")) then
        JR.setField this "selector" (<- JR.new "GDLevelSelector" #[l_resource, l_total, l_unlocked, l_showStars, l_positions])
        pure ()
    pure JV.null


def m_beginMap_13 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_follow : JV := (JR.arg jargs 0)
    let mut l_round : JV := (JR.arg jargs 1)
    let mut l_rotate : JV := (JR.arg jargs 2)
    let mut l_padding : JV := (JR.asD (JR.arg jargs 3))
    let mut l_range : JV := (JR.asD (JR.arg jargs 4))
    let mut l_speed : JV := (JR.asD (JR.arg jargs 5))
    let mut l_left : JV := (JR.asD (JR.arg jargs 6))
    let mut l_top : JV := (JR.asD (JR.arg jargs 7))
    let mut l_areaWidth : JV := (JR.asD (JR.arg jargs 8))
    let mut l_areaHeight : JV := (JR.asD (JR.arg jargs 9))
    let mut l_shiftX : JV := (JR.asI (JR.arg jargs 10))
    let mut l_shiftY : JV := (JR.asI (JR.arg jargs 11))
    let mut l_elapsed : JV := (JR.asJ (JR.arg jargs 12))
    if JR.truth (<- JR.eq (<- JR.getField this "minimap") (<- JR.getStatic "GDMinimap" "NONE")) then
        JR.setField this "minimap" (<- JR.new "GDMinimap" #[])
        pure ()
    let _ := (<- JR.call (<- JR.getField this "minimap") "begin_14" #[this, l_follow, l_round, l_rotate, l_padding, l_range, l_speed, l_left, l_top, l_areaWidth, l_areaHeight, l_shiftX, l_shiftY, l_elapsed])
    pure JV.null


def m_configureCharacterSelector_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_labels : JV := (JR.arg jargs 0)
    let mut l_bounds : JV := (JR.arg jargs 1)
    let mut l_animations : JV := (JR.arg jargs 2)
    let _ := (<- JR.call (<- JR.getField this "gdObject") "updateSize_2" #[(<- JR.aget l_bounds (JV.int 0)), (<- JR.aget l_bounds (JV.int 1))])
    let _ := (<- JR.call this "updateSize_0" #[])
    JR.setField this "characterSelector" (<- JR.new "GDCharacterSelector" #[l_labels, l_bounds, l_animations])
    pure JV.null


def m_configureWeaponHud_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_width : JV := (JR.asI (JR.arg jargs 0))
    let mut l_height : JV := (JR.asI (JR.arg jargs 1))
    let mut l_hotkeys : JV := (JR.arg jargs 2)
    JR.setField (<- JR.getField this "gdObject") "width" l_width
    JR.setField (<- JR.getField this "gdObject") "height" l_height
    JR.setField this "weaponHud" (<- JR.new "GDWeaponHud" #[l_width, l_height, l_hotkeys])
    pure JV.null


def m_configureUpgradePicker_8 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_title : JV := (JR.arg jargs 0)
    let mut l_subtitle : JV := (JR.arg jargs 1)
    let mut l_rerollText : JV := (JR.arg jargs 2)
    let mut l_rerolls : JV := (JR.asI (JR.arg jargs 3))
    let mut l_spacing : JV := (JR.asI (JR.arg jargs 4))
    let mut l_pause : JV := (JR.arg jargs 5)
    let mut l_darken : JV := (JR.arg jargs 6)
    let mut l_escape : JV := (JR.arg jargs 7)
    JR.setField this "upgradePicker" (<- JR.new "GDUpgradePicker" #[l_title, l_subtitle, l_rerollText, l_rerolls, l_spacing, l_pause, l_darken, l_escape])
    pure JV.null


def m_configureCenteredText_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_width : JV := (JR.asI (JR.arg jargs 0))
    let mut l_height : JV := (JR.asI (JR.arg jargs 1))
    JR.setField this "centeredTextBox" (JV.bool true)
    JR.setField (<- JR.getField this "gdObject") "width" l_width
    JR.setField (<- JR.getField this "gdObject") "height" l_height
    let _ := (<- JR.call this "updateSize_0" #[])
    pure JV.null


def m_hitTop_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JR.asI (<- JR.sub (<- JR.callInherited this "GDGameLayer" "getYP_0" #[]) ((<- JR.cond (<- JR.getField this "centeredTextBox") (do pure (<- JR.div (<- JR.getField (<- JR.getField this "gdObject") "height") (JV.int 2))) (do pure (JV.int 0))))))


def m_hitBottom_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JR.asI (<- JR.sub (<- JR.callInherited this "GDGameLayer" "getY2_0" #[]) ((<- JR.cond (<- JR.getField this "centeredTextBox") (do pure (<- JR.div (<- JR.getField (<- JR.getField this "gdObject") "height") (JV.int 2))) (do pure (JV.int 0))))))


def m_configureTextBackdrop_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_resource : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.callStatic "GDCameraProjection" "getInstance_0" #[]) "textBackdrop_2" #[this, l_resource])
    pure JV.null


def m_hasCollisionMask_0 (this : JV) (jargs : Array JV) : JM JV := do
    if JR.truth (<- JR.cand (<- JR.cand (<- JR.ne (<- JR.getField this "rectangleArrayOfArrays") JV.null) (do pure (<- JR.gt (<- JR.alen (<- JR.getField this "rectangleArrayOfArrays")) (JV.int 0)))) (do pure (<- JR.gt (<- JR.alen (<- JR.aget (<- JR.getField this "rectangleArrayOfArrays") (JV.int 0))) (JV.int 0)))) then
        return (JV.bool true)
    else
        return (JV.bool false)
    pure JV.null


def m_setGDObject_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gdObject : JV := (JR.arg jargs 0)
    JR.setField this "assignment" (JR.inc (<- JR.getField this "assignment"))
    JR.setField this "gamepadTester" (<- JR.getStatic "GDGamepadTester" "NONE")
    JR.setField this "strokeSurface" (<- JR.getStatic "GDStrokeSurface" "EMPTY")
    if JR.truth (<- JR.ne (<- JR.getField this "skeleton") (<- JR.getStatic "GDSkeletalSprite" "EMPTY")) then
        JR.setField this "skeleton" (<- JR.getStatic "GDSkeletalSprite" "EMPTY")
        JR.setField this "worldImage" (<- JR.getStatic "GDGameLayer" "NO_WORLD_IMAGE")
        pure ()
    JR.setField this "spriteMask" this
    JR.setField this "maskSource" (JV.bool false)
    let mut l_size : JV := (JR.asI (<- JR.alen (<- JR.getField this "initIndexedAnimationInterfaceArrayP")))
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_index l_size)) then break
            let _ := (<- JR.call this "resetFrameTime_1" #[(<- JR.aget (<- JR.getField this "initIndexedAnimationInterfaceArrayP") l_index)])
            let _ := (<- JR.call (<- JR.aget (<- JR.getField this "initIndexedAnimationInterfaceArrayP") l_index) "setFrame_1" #[(<- JR.call (<- JR.getField this "frameUtil") "getFrameForAngle_2" #[(JR.toS (JV.int 0)), (JV.int 1)])])
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    JR.setField l_gdObject "angleP" (JR.asS (<- JR.getField (<- JR.getField this "gdObject") "angleP"))
    let _ := (<- JR.call (<- JR.call (<- JR.getField this "dimensionalBehavior") "getAnimationBehavior_0" #[]) "setAnimationArray_1" #[(<- JR.getField this "initIndexedAnimationInterfaceArrayP")])
    let _ := (<- JR.call this "setIndexedAnimationInterfaceArray_1" #[(<- JR.getField this "initIndexedAnimationInterfaceArrayP")])
    let _ := (<- JR.call (<- JR.getField this "dimensionalBehavior") "reset_2" #[this, l_gdObject])
    JR.setField this "gdObject" l_gdObject
    JR.setField this "animationPaused" (JV.bool false)
    JR.setField this "projectWidth" (JV.bool false)
    JR.setField this "recolorizer" (<- JR.getStatic "GDRecolorizer" "EMPTY")
    JR.setField this "mirrored" (JV.bool false)
    JR.setField this "emitters" (<- JR.getStatic "GDGameLayer" "NO_EMITTERS")
    let _ := (<- JR.callInherited this "GDGameLayer" "initPositionXYZ_3" #[(<- JR.getField (<- JR.getField this "gdObject") "xP"), (<- JR.getField (<- JR.getField this "gdObject") "yP"), (<- JR.getField (<- JR.getField this "gdObject") "zOrder")])
    let _ := (<- JR.callInherited this "GDGameLayer" "initPosition_0" #[])
    let _ := (<- JR.call this "setDestroyed_1" #[(JV.bool false)])
    pure JV.null


def m_set_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gl : JV := (JR.arg jargs 0)
    let mut l_size : JV := (JR.asI (<- JR.alen (<- JR.getField this "initIndexedAnimationInterfaceArrayP")))
    let mut l_openGLSurfaceChangedInterface : JV := JV.null
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_index l_size)) then break
            l_openGLSurfaceChangedInterface := (<- JR.aget (<- JR.getField this "initIndexedAnimationInterfaceArrayP") l_index)
            let _ := (<- JR.call l_openGLSurfaceChangedInterface "set_1" #[l_gl])
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    pure JV.null


def m_getVelocityProperties_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "velocityInterface")


def m_setRotation_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_angleAdjustment : JV := (JR.asS (JR.arg jargs 0))
    let _ := (<- JR.call (<- JR.call (<- JR.getField this "dimensionalBehavior") "getAnimationBehavior_0" #[]) "setRotation_2" #[this, l_angleAdjustment])
    pure JV.null


def m_getInitIndexedAnimationInterfaceArray_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "initIndexedAnimationInterfaceArrayP")


def m_setIndexedAnimationInterfaceArray_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_animationInterface : JV := (JR.arg jargs 0)
    JR.setField this "indexedAnimationInterfaceArrayP" l_animationInterface
    pure JV.null


def m_getIndexedAnimationInterfaceArray_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "indexedAnimationInterfaceArrayP")


def m_getIndexedAnimationInterface_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.aget (<- JR.getField this "indexedAnimationInterfaceArrayP") (<- JR.getField (<- JR.getField this "gdObject") "animation"))


def m_getCombatBaseBehavior_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "combatBaseBehaviorP")


def m_damage_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_damage : JV := (JR.asI (JR.arg jargs 0))
    let mut l_damageType : JV := (JR.asI (JR.arg jargs 1))
    let _ := (<- JR.call (<- JR.call (<- JR.getField this "combatBaseBehaviorP") "getDamageableBaseBehavior_0" #[]) "damage_2" #[l_damage, l_damageType])
    pure JV.null


def m_getDamage_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_damageType : JV := (JR.asI (JR.arg jargs 0))
    return (JR.asI (<- JR.call (<- JR.call (<- JR.getField this "combatBaseBehaviorP") "getDamageableBaseBehavior_0" #[]) "getDamage_1" #[l_damageType]))


def m_isDestroyed_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.call (<- JR.call (<- JR.getField this "combatBaseBehaviorP") "getDestroyableBaseBehavior_0" #[]) "isDestroyed_0" #[])


def m_setDestroyed_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_destroyed : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.getField this "gameLayerList") "remove_1" #[this])
    let _ := (<- JR.call (<- JR.getField this "gameLayerDestroyedList") "add_1" #[this])
    let _ := (<- JR.call (<- JR.call (<- JR.getField this "combatBaseBehaviorP") "getDestroyableBaseBehavior_0" #[]) "setDestroyed_1" #[l_destroyed])
    pure JV.null


def m_move_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_velocityX : JV := (JR.asJ (<- JR.call (<- JR.call (<- JR.getField this "velocityInterface") "getVelocityXBasicDecimalP_0" #[]) "getUnscaled_0" #[]))
    let mut l_velocityY : JV := (JR.asJ (<- JR.call (<- JR.call (<- JR.getField this "velocityInterface") "getVelocityYBasicDecimalP_0" #[]) "getUnscaled_0" #[]))
    JR.setField this "realX" (JR.asJ (<- JR.add (<- JR.getField this "realX") l_velocityX))
    JR.setField this "realY" (JR.asJ (<- JR.add (<- JR.getField this "realY") l_velocityY))
    let mut l_scaleFactorValue : JV := (JR.asI (<- JR.getField (<- JR.getField this "scaleFactorFactory") "DEFAULT_SCALE_VALUE"))
    let mut l_x : JV := (JR.asI (JR.toI ((<- JR.div (<- JR.getField this "realX") (JR.toJ l_scaleFactorValue)))))
    let mut l_y : JV := (JR.asI (JR.toI ((<- JR.div (<- JR.getField this "realY") (JR.toJ l_scaleFactorValue)))))
    let _ := (<- JR.callSuper "MultiPlayerGameLayer" this "setPosition_3" #[l_x, l_y, (<- JR.getInherited this "GDGameLayer" "z")])
    pure JV.null


def m_isMovingX_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JR.asI (JR.toI ((<- JR.div (<- JR.call (<- JR.call (<- JR.getField this "velocityInterface") "getVelocityXBasicDecimalP_0" #[]) "getScaled_0" #[]) (<- JR.getField this "SCALE_FACTOR")))))


def m_isMovingY_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JR.asI (JR.toI ((<- JR.div (<- JR.call (<- JR.call (<- JR.getField this "velocityInterface") "getVelocityYBasicDecimalP_0" #[]) "getScaled_0" #[]) (<- JR.getField this "SCALE_FACTOR")))))


def m_setPosition_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_x : JV := (JR.asI (JR.arg jargs 0))
    let mut l_y : JV := (JR.asI (JR.arg jargs 1))
    let mut l_z : JV := (JR.asI (JR.arg jargs 2))
    let _ := (<- JR.callSuper "MultiPlayerGameLayer" this "setPosition_3" #[l_x, l_y, l_z])
    let mut l_scaleFactorValue : JV := (JR.asI (<- JR.getField (<- JR.callStatic "ScaleFactorFactory" "getInstance_0" #[]) "DEFAULT_SCALE_VALUE"))
    JR.setField this "realX" (JR.asJ (JR.toJ (<- JR.mul l_x l_scaleFactorValue)))
    JR.setField this "realY" (JR.asJ (JR.toJ (<- JR.mul l_y l_scaleFactorValue)))
    pure JV.null


def m_AddForceUsingPolarCoordinates_3_double_double_double (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_angle : JV := (JR.asD (JR.arg jargs 0))
    let mut l_length : JV := (JR.asD (JR.arg jargs 1))
    let mut l_clearing : JV := (JR.asD (JR.arg jargs 2))
    let _ := (<- JR.call this "AddForceUsingPolarCoordinates_3" #[(JR.toF l_angle), (JR.toF l_length), (JR.toF l_clearing)])
    pure JV.null


def m_AddForceUsingPolarCoordinates_3_float_float_float (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_angle : JV := (JR.asF (JR.arg jargs 0))
    let mut l_length : JV := (JR.asF (JR.arg jargs 1))
    let mut l_clearing : JV := (JR.asF (JR.arg jargs 2))
    let mut l_adjustedAngle : JV := (JR.asS (JR.toS l_angle))
    repeat
        if !(JR.truth (<- JR.gt (JR.toI l_adjustedAngle) (JV.int 359))) then break
        l_adjustedAngle := (JR.asS (JR.toS (<- JR.sub l_adjustedAngle (JV.int 360))))
        pure ()
    repeat
        if !(JR.truth (<- JR.lt (JR.toI l_adjustedAngle) (JV.int 0))) then break
        l_adjustedAngle := (JR.asS (JR.toS (<- JR.add l_adjustedAngle (JV.int 360))))
        pure ()
    JR.setField (<- JR.getField this "gdObject") "forceAngle" (JR.asI (JR.toI l_adjustedAngle))
    let _ := (<- JR.call (<- JR.getField this "velocityInterface") "setVelocityi_3" #[(<- JR.mul (JR.toJ l_length) (JR.toJ (<- JR.getField this "SCALE_FACTOR2"))), (JR.toI l_adjustedAngle), (JV.int 0)])
    if JR.truth (<- JR.eq l_clearing (JV.float 1.0)) then
        if JR.truth (<- JR.eq (<- JR.getField this "processor") (<- JR.getField this "moveProcessor")) then
            JR.setField this "processor" (<- JR.newWith "GDGameLayer_MoveAndUpdateProcessor" this #[] #[this])
            pure ()
        pure ()
    pure JV.null


def m_linearVelocityAngle_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_vx : JV := (JR.asJ (<- JR.call (<- JR.call (<- JR.call this "getVelocityProperties_0" #[]) "getVelocityXBasicDecimalP_0" #[]) "getUnscaled_0" #[]))
    let mut l_vy : JV := (JR.asJ (<- JR.call (<- JR.call (<- JR.call this "getVelocityProperties_0" #[]) "getVelocityYBasicDecimalP_0" #[]) "getUnscaled_0" #[]))
    return (JR.asI (JR.toI (<- JR.callStatic "Math" "round_1" #[(<- JR.callStatic "Math" "toDegrees_1" #[(<- JR.callStatic "Math" "atan2_2" #[l_vy, l_vx])])])))


def m_StopForce_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (<- JR.call (<- JR.getField this "velocityInterface") "setVelocityi_3" #[(JV.int 0), (JV.int 0), (JV.int 0)])
    pure JV.null


def m_AddForce_2_double_double (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_x : JV := (JR.asD (JR.arg jargs 0))
    let mut l_y : JV := (JR.asD (JR.arg jargs 1))
    let _ := (<- JR.call this "AddForce_2" #[(JR.toI (<- JR.callStatic "Math" "round_1" #[l_x])), (JR.toI (<- JR.callStatic "Math" "round_1" #[l_y]))])
    pure JV.null


def m_AddForce_2_int_int (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_x : JV := (JR.asI (JR.arg jargs 0))
    let mut l_y : JV := (JR.asI (JR.arg jargs 1))
    let _ := (<- JR.call (<- JR.call (<- JR.getField this "velocityInterface") "getVelocityXBasicDecimalP_0" #[]) "setint_1" #[(<- JR.mul l_x (<- JR.getField this "SCALE_FACTOR2"))])
    let _ := (<- JR.call (<- JR.call (<- JR.getField this "velocityInterface") "getVelocityYBasicDecimalP_0" #[]) "setint_1" #[(<- JR.mul l_y (<- JR.getField this "SCALE_FACTOR2"))])
    pure JV.null


def m_rememberPlacement_0 (this : JV) (jargs : Array JV) : JM JV := do
    JR.setField this "placementX" (JR.asI (<- JR.getField (<- JR.getField this "gdObject") "xP"))
    JR.setField this "placementY" (JR.asI (<- JR.getField (<- JR.getField this "gdObject") "yP"))
    JR.setField this "hasPlacement" (JV.bool true)
    pure JV.null


def m_restorePlacement_0 (this : JV) (jargs : Array JV) : JM JV := do
    if JR.truth (<- JR.ne (<- JR.getField this "titleMenu") (<- JR.getStatic "GDTitleMenu" "EMPTY")) then
        let _ := (<- JR.call (<- JR.getField this "titleMenu") "reset_1" #[this])
        pure ()
    if JR.truth (<- JR.ne (<- JR.getField this "upgradePicker") (<- JR.getStatic "GDUpgradePicker" "EMPTY")) then
        let _ := (<- JR.call (<- JR.getField this "upgradePicker") "reset_0" #[])
        pure ()
    if JR.truth (<- JR.ne (<- JR.getField this "characterSelector") (<- JR.getStatic "GDCharacterSelector" "EMPTY")) then
        let _ := (<- JR.call (<- JR.getField this "characterSelector") "reset_0" #[])
        pure ()
    if JR.truth (<- JR.ne (<- JR.getField this "gameOverDialog") (<- JR.getStatic "GDGameOverDialog" "EMPTY")) then
        let _ := (<- JR.call (<- JR.getField this "gameOverDialog") "reset_0" #[])
        pure ()
    if JR.truth (<- JR.ne (<- JR.getField this "dialogueBox") (<- JR.getStatic "GDDialogueBox" "EMPTY")) then
        let _ := (<- JR.call (<- JR.getField this "dialogueBox") "reset_0" #[])
        pure ()
    JR.setField this "transition" (<- JR.getStatic "GDFlashTransition" "NONE")
    JR.setField this "textEntryActive" (JV.bool false)
    JR.setField this "textEntryValue" (JV.str "")
    if JR.truth (<- JR.ne (<- JR.getField this "dialog") (<- JR.getStatic "GDSettingsDialog" "EMPTY")) then
        let _ := (<- JR.call (<- JR.getField this "dialog") "reset_1" #[this])
        pure ()
    if JR.truth (<- JR.ne (<- JR.getField this "shop") (<- JR.getStatic "GDShopDialog" "EMPTY")) then
        let _ := (<- JR.call (<- JR.getField this "shop") "reset_1" #[this])
        pure ()
    JR.setField this "floatingLabel" (JV.str "")
    if JR.truth (<- JR.getField this "hasPlacement") then
        let _ := (<- JR.call (<- JR.getField this "gdObject") "setX_1" #[(<- JR.getField this "placementX")])
        let _ := (<- JR.call (<- JR.getField this "gdObject") "setY_1" #[(<- JR.getField this "placementY")])
        let _ := (<- JR.call this "updatePosition_0" #[])
        pure ()
    pure JV.null


def m_updatePosition_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (<- JR.call this "setPosition_3" #[(<- JR.getField (<- JR.getField this "gdObject") "xP"), (<- JR.getField (<- JR.getField this "gdObject") "yP"), (<- JR.getField (<- JR.getField this "gdObject") "zOrder")])
    pure JV.null


def m_updateSize_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (<- JR.callInherited this "GDGameLayer" "setWidth_1" #[(<- JR.getField (<- JR.getField this "gdObject") "width")])
    let _ := (<- JR.callInherited this "GDGameLayer" "setHeight_1" #[(<- JR.getField (<- JR.getField this "gdObject") "height")])
    pure JV.null


def m_process_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_timeDelta : JV := (JR.asJ (JR.arg jargs 0))
    let _ := (<- JR.call (<- JR.getField this "processor") "processt_1" #[l_timeDelta])
    pure JV.null


def m_updateGDObject_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_timeDelta : JV := (JR.asJ (JR.arg jargs 0))
    let _ := (<- JR.call (<- JR.getField this "gdObject") "setX_1" #[(<- JR.getInherited this "GDGameLayer" "x")])
    let _ := (<- JR.call (<- JR.getField this "gdObject") "setY_1" #[(<- JR.getInherited this "GDGameLayer" "y")])
    let _ := (<- JR.call this "updateRotation_1" #[l_timeDelta])
    let mut l_opacity : JV := (JR.asI (JR.toI (<- JR.getField (<- JR.getField this "gdObject") "opacity")))
    if JR.truth (<- JR.lt l_opacity (JV.int 0)) then
        l_opacity := (JR.asI (JV.int 0))
        pure ()
    let mut l_size : JV := (JR.asI (<- JR.alen (<- JR.getField this "initIndexedAnimationInterfaceArrayP")))
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_index l_size)) then break
            let _ := (<- JR.call (<- JR.aget (<- JR.getField this "initIndexedAnimationInterfaceArrayP") l_index) "setAlpha_1" #[l_opacity])
            let _ := (<- JR.call (<- JR.getField this "scalableProcessor") "process_2" #[this, (<- JR.aget (<- JR.getField this "initIndexedAnimationInterfaceArrayP") l_index)])
            if JR.truth (<- JR.ne (<- JR.getField (<- JR.getField this "gdObject") "basicColor") (<- JR.getField (<- JR.callStatic "BasicColorFactory" "getInstance_0" #[]) "NULL_COLOR")) then
                let _ := (<- JR.call (<- JR.aget (<- JR.getField this "initIndexedAnimationInterfaceArrayP") l_index) "changeBasicColor_1" #[(<- JR.getField (<- JR.getField this "gdObject") "basicColor")])
                pure ()
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    pure JV.null


def m_hasAnimationEnded_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_current : JV := (<- JR.aget (<- JR.getField this "initIndexedAnimationInterfaceArrayP") (<- JR.getField (<- JR.getField this "gdObject") "animation"))
    return (<- JR.callStatic "GDIndividualAnimationBehavior" "hasAnimationEnded_1" #[l_current])


def m_resetFrameTime_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_animation : JV := (JR.arg jargs 0)
    if JR.truth (<- JR.instanceOf (<- JR.call l_animation "getAnimationBehavior_0" #[]) "IndexedAnimationBehavior") then
        let mut l_behavior : JV := (<- JR.call l_animation "getAnimationBehavior_0" #[])
        JR.setField l_behavior "elapsedTime" (JV.int 0)
        pure ()
    pure JV.null


def m_pauseAnimation_0 (this : JV) (jargs : Array JV) : JM JV := do
    JR.setField this "pausedFrame" (JR.asI (<- JR.call (<- JR.call this "getIndexedAnimationInterface_0" #[]) "getFrame_0" #[]))
    JR.setField this "animationPaused" (JV.bool true)
    pure JV.null


def m_changeFrame_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_frame : JV := (JR.asI (JR.arg jargs 0))
    let _ := (<- JR.call (<- JR.call this "getIndexedAnimationInterface_0" #[]) "setFrame_1" #[l_frame])
    JR.setField this "pausedFrame" (JR.asI l_frame)
    pure JV.null


def m_advanceSingleFrame_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_delta : JV := (JR.asJ (JR.arg jargs 0))
    let mut l_duration : JV := (JR.asI (JR.arg jargs 1))
    if JR.truth (<- JR.ne (<- JR.getField this "timedAnimation") (<- JR.getField (<- JR.getField this "gdObject") "animation")) then
        JR.setField this "timedAnimation" (JR.asI (<- JR.getField (<- JR.getField this "gdObject") "animation"))
        JR.setField this "singleFrameElapsed" (JR.asJ (JV.long 0))
        pure ()
    JR.setField this "singleFrameDuration" (JR.asI l_duration)
    if JR.truth (<- JR.cand (<- JR.cand (JR.not (<- JR.getField this "animationPaused")) (do pure (<- JR.ge l_duration (JV.int 0)))) (do pure (<- JR.lt (<- JR.getField this "singleFrameElapsed") (JR.toJ l_duration)))) then
        JR.setField this "singleFrameElapsed" (JR.castLike (<- JR.getField this "singleFrameElapsed") (<- JR.add (<- JR.getField this "singleFrameElapsed") (<- JR.callStatic "Math" "round_1" #[(<- JR.mul l_delta (<- JR.callStatic "Math" "abs_1" #[(JR.toD (<- JR.getField (<- JR.getField this "gdObject") "timeScale"))]))])))
        pure ()
    pure JV.null


def m_singleFrameEnded_0 (this : JV) (jargs : Array JV) : JM JV := do
    if JR.truth (<- JR.ne (<- JR.getField this "timedAnimation") (<- JR.getField (<- JR.getField this "gdObject") "animation")) then
        return (JV.bool false)
    return (<- JR.cand (<- JR.ge (<- JR.getField this "singleFrameDuration") (JV.int 0)) (do pure (<- JR.ge (<- JR.getField this "singleFrameElapsed") (JR.toJ (<- JR.getField this "singleFrameDuration")))))


def m_resetAnimation_0 (this : JV) (jargs : Array JV) : JM JV := do
    JR.setField this "pausedFrame" (JR.asI (JV.int 0))
    JR.setField this "timedAnimation" (JR.asI (JV.int (-1)))
    let _ := (<- JR.call this "resetFrameTime_1" #[(<- JR.aget (<- JR.getField this "initIndexedAnimationInterfaceArrayP") (<- JR.getField (<- JR.getField this "gdObject") "animation"))])
    let _ := (<- JR.call (<- JR.getField this "resetAnimationBehavior") "resetAnimation_2" #[(<- JR.getField this "indexedAnimationInterfaceArrayP"), (<- JR.getField (<- JR.getField this "gdObject") "animation")])
    pure JV.null


def m_animate_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_timeDelta : JV := (JR.asJ (JR.arg jargs 0))
    let _ := (<- JR.call (<- JR.getField this "velocityBehavior") "reduce_3" #[(<- JR.getField this "velocityInterface"), (JV.int 30), (JV.int 100)])
    if JR.truth (<- JR.ne (<- JR.getField (<- JR.getField this "gdObject") "video") (<- JR.getStatic "GDVideoTimeline" "EMPTY")) then
        let mut l_clip : JV := (<- JR.getField (<- JR.getField this "gdObject") "video")
        let _ := (<- JR.call l_clip "advance_1" #[l_timeDelta])
        JR.setField (<- JR.getField this "gdObject") "animation" (JR.asI (<- JR.call l_clip "strip_0" #[]))
        let _ := (<- JR.call this "changeFrame_1" #[(<- JR.call l_clip "offset_0" #[])])
        pure ()
    else
        if JR.truth (<- JR.getField this "animationPaused") then
            let mut l_current : JV := (<- JR.call this "getIndexedAnimationInterface_0" #[])
            if JR.truth (<- JR.cand (<- JR.cand (<- JR.ne (<- JR.call l_current "getFrame_0" #[]) (<- JR.getField this "pausedFrame")) (do pure (<- JR.ge (<- JR.getField this "pausedFrame") (JV.int 0)))) (do pure (<- JR.lt (<- JR.getField this "pausedFrame") (<- JR.call l_current "getSize_0" #[])))) then
                let _ := (<- JR.call l_current "setFrame_1" #[(<- JR.getField this "pausedFrame")])
                pure ()
            pure ()
        else
            let _ := (<- JR.call (<- JR.call (<- JR.getField this "dimensionalBehavior") "getAnimationBehavior_0" #[]) "animate_3" #[(<- JR.getField this "gdObject"), (<- JR.getField this "initIndexedAnimationInterfaceArrayP"), l_timeDelta])
            pure ()
    let _ := (<- JR.call (<- JR.getField this "primitiveDrawing") "nextFrame_0" #[])
    pure JV.null


def m_updateRotation_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_timeDelta : JV := (JR.asJ (JR.arg jargs 0))
    let _ := (<- JR.call (<- JR.getField this "dimensionalBehavior") "updateRotation_2" #[this, l_timeDelta])
    pure JV.null


def m_setScaleWidth_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.asF (JR.arg jargs 0))
    JR.setField (<- JR.getField this "gdObject") "scaleX" l_value
    JR.setField this "projectWidth" (<- JR.cand (<- JR.call (<- JR.callStatic "GDCameraProjection" "getInstance_0" #[]) "supportsWidthScale_0" #[]) (do pure (<- JR.eq (<- JR.getField this "scalableProcessor") (<- JR.callStatic "ScalableBaseProcessor" "getInstance_0" #[]))))
    if JR.truth (JR.not (<- JR.getField this "projectWidth")) then
        let _ := (<- JR.call this "setScalable_0" #[])
        let _ := (<- JR.call this "updateGDObject_1" #[(JV.int 0)])
        pure ()
    let _ := (<- JR.call this "updateSize_0" #[])
    pure JV.null


def m_setScalable_0 (this : JV) (jargs : Array JV) : JM JV := do
    JR.setField this "projectWidth" (JV.bool false)
    if JR.truth (<- JR.eq (<- JR.getField this "scalableProcessor") (<- JR.callStatic "ScalableBaseProcessor" "getInstance_0" #[])) then
        let mut l_size : JV := (JR.asI (<- JR.alen (<- JR.getField this "initIndexedAnimationInterfaceArrayP")))
        if true then
            let mut l_index : JV := (JR.asI (JV.int 0))
            repeat
                if !(JR.truth (<- JR.lt l_index l_size)) then break
                let _ := (<- JR.call (<- JR.aget (<- JR.getField this "initIndexedAnimationInterfaceArrayP") l_index) "setMaxScale_2" #[(JV.float 5.0), (JV.float 5.0)])
                l_index := (JR.inc l_index)
                pure ()
            pure ()
        pure ()
    JR.setField this "scalableProcessor" (<- JR.callStatic "ScalableProcessor" "getInstance_0" #[])
    pure JV.null


def m_isDestination_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gdGameLayer : JV := (JR.arg jargs 0)
    throw (<- JR.new "RuntimeException" #[])


def m_AnimationFrameCount_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JR.asI (<- JR.call (<- JR.call this "getIndexedAnimationInterface_0" #[]) "getSize_0" #[]))


def m_paint_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_graphics : JV := (JR.arg jargs 0)
    let _ := (<- JR.call this "paintView_4" #[l_graphics, (<- JR.getField this "viewOriginX"), (<- JR.getField this "viewOriginY"), (JV.bool false)])
    pure JV.null


def m_paintView_4 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_graphics : JV := (JR.arg jargs 0)
    let mut l_originX : JV := (JR.asI (JR.arg jargs 1))
    let mut l_originY : JV := (JR.asI (JR.arg jargs 2))
    let mut l_captured : JV := (JR.arg jargs 3)
    if JR.truth (<- JR.getField this "maskSource") then
        return JV.null
    let mut l_source : JV := (<- JR.getField this "spriteMask")
    if JR.truth (<- JR.cor (<- JR.cor (<- JR.eq l_source this) (do pure (JR.not (<- JR.getField l_source "maskSource")))) (do pure (<- JR.ne (<- JR.getField l_source "assignment") (<- JR.getField this "maskAssignment")))) then
        let _ := (<- JR.call this "paintContents_4" #[l_graphics, l_originX, l_originY, l_captured])
        return JV.null
    let mut l_mask : JV := (<- JR.getField l_source "gdObject")
    let mut l_width : JV := (JR.asI (<- JR.callStatic "Math" "round_1" #[(<- JR.mul (<- JR.getField l_mask "width") (<- JR.callStatic "Math" "abs_1" #[(<- JR.getField l_mask "scaleX")]))]))
    let mut l_height : JV := (JR.asI (<- JR.callStatic "Math" "round_1" #[(<- JR.mul (<- JR.getField l_mask "height") (<- JR.callStatic "Math" "abs_1" #[(<- JR.getField l_mask "scaleY")]))]))
    if JR.truth (<- JR.cor (<- JR.le l_width (JV.int 0)) (do pure (<- JR.le l_height (JV.int 0)))) then
        return JV.null
    let mut l_x : JV := (JR.asI (<- JR.sub (<- JR.sub (<- JR.call l_source "getXP_0" #[]) ((<- JR.cond l_captured (do pure l_originX) (do pure (<- JR.getField l_source "viewOriginX"))))) (JR.toI (<- JR.callStatic "Math" "round_1" #[(<- JR.mul (JR.toD l_width) (<- JR.getField l_mask "maskAnchorX"))]))))
    let mut l_y : JV := (JR.asI (<- JR.sub (<- JR.sub (<- JR.call l_source "getYP_0" #[]) ((<- JR.cond l_captured (do pure l_originY) (do pure (<- JR.getField l_source "viewOriginY"))))) (JR.toI (<- JR.callStatic "Math" "round_1" #[(<- JR.mul (JR.toD l_height) (<- JR.getField l_mask "maskAnchorY"))]))))
    let mut l_clipX : JV := (JR.asI (<- JR.call l_graphics "getClipX_0" #[]))
    let mut l_clipY : JV := (JR.asI (<- JR.call l_graphics "getClipY_0" #[]))
    let mut l_clipWidth : JV := (JR.asI (<- JR.call l_graphics "getClipWidth_0" #[]))
    let mut l_clipHeight : JV := (JR.asI (<- JR.call l_graphics "getClipHeight_0" #[]))
    let mut l_projection : JV := (<- JR.callStatic "GDCameraProjection" "getInstance_0" #[])
    let mut l_saved : JV := (JR.asI (<- JR.call l_projection "clipViewport_5" #[l_graphics, l_x, l_y, l_width, l_height]))
    try
        let _ := (<- JR.call this "paintContents_4" #[l_graphics, l_originX, l_originY, l_captured])
        pure ()
    finally
        let _ := (<- JR.call l_projection "restoreViewport_6" #[l_graphics, l_saved, l_clipX, l_clipY, l_clipWidth, l_clipHeight])
        pure ()
    pure JV.null


def m_paintContents_4 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_graphics : JV := (JR.arg jargs 0)
    let mut l_originX : JV := (JR.asI (JR.arg jargs 1))
    let mut l_originY : JV := (JR.asI (JR.arg jargs 2))
    let mut l_captured : JV := (JR.arg jargs 3)
    if JR.truth (JR.not (<- JR.getField this "sceneLayerVisible")) then
        return JV.null
    if JR.truth (<- JR.ne (<- JR.alen (<- JR.getField this "transition")) (JV.int 0)) then
        let _ := (<- JR.call (<- JR.aget (<- JR.getField this "transition") (JV.int 0)) "paint_1" #[l_graphics])
        return JV.null
    if JR.truth (<- JR.ne (<- JR.getField this "lightMap") (<- JR.getStatic "GDLightMap" "NONE")) then
        let _ := (<- JR.call (<- JR.getField this "lightMap") "paint_1" #[l_graphics])
        return JV.null
    if JR.truth (<- JR.ne (<- JR.getField this "chatBubble") (<- JR.getStatic "GDChatBubble" "NONE")) then
        let _ := (<- JR.call (<- JR.getField this "chatBubble") "paint_2" #[l_graphics, this])
        return JV.null
    try
        let _ := (<- JR.callSuper "MultiPlayerGameLayer" this "paintFirst_1" #[l_graphics])
        let mut l_viewPosition : JV := (<- JR.callInherited this "GDGameLayer" "getViewPosition_0" #[])
        let mut l_x : JV := (JR.asI (<- JR.sub (<- JR.call l_viewPosition "getX_0" #[]) l_originX))
        let mut l_y : JV := (JR.asI (<- JR.sub (<- JR.call l_viewPosition "getY_0" #[]) l_originY))
        if JR.truth (<- JR.ne (<- JR.getField this "strokeSurface") (<- JR.getStatic "GDStrokeSurface" "EMPTY")) then
            let _ := (<- JR.call (<- JR.getField this "strokeSurface") "paint_3" #[l_graphics, l_x, l_y])
            return JV.null
        if JR.truth (<- JR.cand (<- JR.cand (JR.not l_captured) (do pure (<- JR.ne (<- JR.getField this "renderView") (<- JR.getStatic "GDRenderView" "EMPTY")))) (do pure (<- JR.call (<- JR.getField this "renderView") "paint_5" #[l_graphics, l_x, l_y, (<- JR.getField (<- JR.getField this "gdObject") "width"), (<- JR.getField (<- JR.getField this "gdObject") "height")]))) then
            return JV.null
        let mut l_zoom : JV := (JR.asD (<- JR.cond l_captured (do pure (JV.double 1.0)) (do pure (<- JR.getField this "viewZoom"))))
        let mut l_projection : JV := (<- JR.callStatic "GDCameraProjection" "getInstance_0" #[])
        let mut l_widthScale : JV := (JR.asF (<- JR.cond (<- JR.getField this "projectWidth") (do pure (<- JR.callStatic "Math" "abs_1" #[(<- JR.getField (<- JR.getField this "gdObject") "scaleX")])) (do pure (JV.float 1.0))))
        if JR.truth (<- JR.eq l_widthScale (JV.float 0.0)) then
            return JV.null
        let mut l_spriteGraphics : JV := (<- JR.cond (<- JR.eq l_widthScale (JV.float 1.0)) (do pure l_graphics) (do pure (<- JR.call l_projection "scaleWidth_3" #[l_graphics, l_widthScale, l_x])))
        if JR.truth (<- JR.getField this "mirrored") then
            let _ := (<- JR.call l_projection "reflect_4" #[l_graphics, l_zoom, l_y, (<- JR.getField (<- JR.getField this "gdObject") "height")])
            pure ()
        else
            if JR.truth (<- JR.ne l_zoom (JV.double 1.0)) then
                let _ := (<- JR.call l_projection "transform_2" #[l_graphics, l_zoom])
                pure ()
        if JR.truth (<- JR.ne (<- JR.getField this "sliderAngle") (JV.int 0)) then
            let _ := (<- JR.call l_projection "rotateSlider_5" #[l_graphics, l_zoom, (<- JR.getField this "sliderAngle"), (<- JR.add l_x (<- JR.div ((<- JR.sub (<- JR.callInherited this "GDGameLayer" "getX2_0" #[]) (<- JR.callInherited this "GDGameLayer" "getXP_0" #[]))) (JV.int 2))), (<- JR.add l_y (<- JR.div ((<- JR.sub (<- JR.callInherited this "GDGameLayer" "getY2_0" #[]) (<- JR.callInherited this "GDGameLayer" "getYP_0" #[]))) (JV.int 2)))])
            pure ()
        let mut l_palette : JV := (<- JR.getField this "recolorizer")
        let mut l_fade : JV := (<- JR.cand (<- JR.lt (<- JR.getField (<- JR.getField this "gdObject") "opacity") (JV.int 255)) (do pure ((<- JR.cond (<- JR.eq l_palette (<- JR.getStatic "GDRecolorizer" "EMPTY")) (do pure (<- JR.eq (<- JR.alen (<- JR.getField this "worldImage")) (JV.int 0))) (do pure (<- JR.cor (<- JR.getField this "tiledImage") (do pure (<- JR.gt (<- JR.alen (<- JR.getField this "panelMargins")) (JV.int 0)))))))))
        let mut l_previousAlpha : JV := (JR.asF (<- JR.cond l_fade (do pure (<- JR.call l_projection "beginOpacity_2" #[l_graphics, (<- JR.callStatic "Math" "max_2" #[(JV.float 0.0), (<- JR.div (<- JR.getField (<- JR.getField this "gdObject") "opacity") (JV.float 255.0))])])) (do pure (JV.float 1.0))))
        try
            if JR.truth (<- JR.ne (<- JR.getField this "field") (<- JR.getStatic "GDMarchingField" "EMPTY")) then
                let _ := (<- JR.call (<- JR.getField this "field") "paintFill_1" #[l_graphics])
                pure ()
            if JR.truth (<- JR.cand (<- JR.ne (<- JR.getField this "fieldMask") (<- JR.getStatic "GDMarchingField" "EMPTY")) (do pure (<- JR.gt (<- JR.alen (<- JR.getField this "worldImage")) (JV.int 0)))) then
                let _ := (<- JR.call (<- JR.getField this "fieldMask") "paint_4" #[l_spriteGraphics, (<- JR.aget (<- JR.getField this "worldImage") (JV.int 0)), l_x, l_y])
                return JV.null
            if JR.truth (<- JR.ne (<- JR.alen (<- JR.getField this "emitters")) (JV.int 0)) then
                let _ := (<- JR.call (<- JR.aget (<- JR.getField this "emitters") (JV.int 0)) "paint_3" #[l_graphics, l_x, l_y])
                return JV.null
            if JR.truth (<- JR.ne (<- JR.getField this "pathOverlay") (<- JR.getStatic "GDPathMotion" "EMPTY")) then
                let _ := (<- JR.call (<- JR.getField this "pathOverlay") "paint_4" #[this, l_graphics, l_x, l_y])
                pure ()
            if JR.truth (<- JR.ne (<- JR.getField this "viewControl") (<- JR.getStatic "GDViewControl" "EMPTY")) then
                let _ := (<- JR.call (<- JR.getField this "viewControl") "paint_3" #[l_graphics, l_x, l_y])
                return JV.null
            if JR.truth (<- JR.ne (<- JR.getField this "dialogueBox") (<- JR.getStatic "GDDialogueBox" "EMPTY")) then
                let _ := (<- JR.call (<- JR.getField this "dialogueBox") "paint_5" #[l_graphics, l_x, l_y, (<- JR.getField (<- JR.getField this "gdObject") "width"), (<- JR.getField (<- JR.getField this "gdObject") "height")])
                return JV.null
            if JR.truth (<- JR.ne (<- JR.getField this "gameOverDialog") (<- JR.getStatic "GDGameOverDialog" "EMPTY")) then
                let _ := (<- JR.call (<- JR.getField this "gameOverDialog") "paint_5" #[l_graphics, l_x, l_y, (<- JR.getField (<- JR.getField this "gdObject") "width"), (<- JR.getField (<- JR.getField this "gdObject") "height")])
                return JV.null
            if JR.truth (<- JR.ne (<- JR.getField this "questPanel") (<- JR.getField (<- JR.getStatic "GDQuestUI" "Panel") "EMPTY")) then
                let _ := (<- JR.call (<- JR.getField this "questPanel") "paint_3" #[l_graphics, l_x, l_y])
                return JV.null
            if JR.truth (<- JR.ne (<- JR.getField this "characterSelector") (<- JR.getStatic "GDCharacterSelector" "EMPTY")) then
                let _ := (<- JR.call (<- JR.getField this "characterSelector") "paint_3" #[l_graphics, l_x, l_y])
                return JV.null
            if JR.truth (<- JR.ne (<- JR.getField this "weaponHud") (<- JR.getStatic "GDWeaponHud" "EMPTY")) then
                let _ := (<- JR.call (<- JR.getField this "weaponHud") "paint_4" #[l_graphics, l_x, l_y, (<- JR.callStatic "System" "currentTimeMillis_0" #[])])
                return JV.null
            if JR.truth (<- JR.gt (<- JR.alen (<- JR.getField this "gamepadTester")) (JV.int 0)) then
                let _ := (<- JR.call (<- JR.aget (<- JR.getField this "gamepadTester") (JV.int 0)) "paint_4" #[l_graphics, this, l_x, l_y])
                return JV.null
            if JR.truth (<- JR.ne (<- JR.getField this "upgradePicker") (<- JR.getStatic "GDUpgradePicker" "EMPTY")) then
                let _ := (<- JR.call (<- JR.getField this "upgradePicker") "paint_5" #[l_graphics, l_x, l_y, (<- JR.getField (<- JR.getField this "gdObject") "width"), (<- JR.getField (<- JR.getField this "gdObject") "height")])
                return JV.null
            if JR.truth (<- JR.ne (<- JR.getField this "abilities") (<- JR.getStatic "GDAbilityBar" "EMPTY")) then
                let _ := (<- JR.call (<- JR.getField this "abilities") "paint_3" #[l_graphics, l_x, l_y])
                return JV.null
            if JR.truth (<- JR.cand (<- JR.ne (<- JR.getField this "buttonEffect") (<- JR.getStatic "GDButtonEffect" "EMPTY")) (do pure (<- JR.call (<- JR.getField this "buttonEffect") "paint_3" #[l_graphics, l_x, l_y]))) then
                return JV.null
            if JR.truth (<- JR.ne (<- JR.getField this "scrollView") (<- JR.getStatic "GDScrollView" "EMPTY")) then
                let _ := (<- JR.call (<- JR.getField this "scrollView") "paint_3" #[l_graphics, l_x, l_y])
                return JV.null
            if JR.truth (<- JR.cand (<- JR.ne (<- JR.getField this "styledText") (<- JR.getStatic "GDRichText" "NONE")) (do pure (<- JR.call (<- JR.getField this "styledText") "paint_4" #[l_graphics, this, l_x, l_y]))) then
                let _ := (<- JR.call (<- JR.getField this "primitiveDrawing") "paintXY_3" #[l_graphics, l_x, l_y])
                pure ()
            else
                if JR.truth (<- JR.cor (<- JR.gt (<- JR.alen (<- JR.getField this "worldImage")) (JV.int 0)) (do pure (<- JR.ne l_palette (<- JR.getStatic "GDRecolorizer" "EMPTY")))) then
                    let mut l_image : JV := (<- JR.cond (<- JR.eq l_palette (<- JR.getStatic "GDRecolorizer" "EMPTY")) (do pure (<- JR.aget (<- JR.getField this "worldImage") (JV.int 0))) (do pure (<- JR.call l_palette "frame_2" #[(<- JR.getField (<- JR.getField this "gdObject") "animation"), (<- JR.call (<- JR.call this "getIndexedAnimationInterface_0" #[]) "getFrame_0" #[])])))
                    if JR.truth (<- JR.getField this "pathFrame") then
                        let mut l_sx : JV := (JR.asF (<- JR.callStatic "Math" "abs_1" #[(<- JR.getField (<- JR.getField this "gdObject") "scaleX")]))
                        let mut l_sy : JV := (JR.asF (<- JR.callStatic "Math" "abs_1" #[(<- JR.getField (<- JR.getField this "gdObject") "scaleY")]))
                        let _ := (<- JR.call l_image "draw_6" #[l_graphics, (<- JR.sub l_x (JR.toI (<- JR.callStatic "Math" "round_1" #[(<- JR.mul (<- JR.getField this "pathOriginX") (JR.toD l_sx))]))), (<- JR.sub l_y (JR.toI (<- JR.callStatic "Math" "round_1" #[(<- JR.mul (<- JR.getField this "pathOriginY") (JR.toD l_sy))]))), (<- JR.call (<- JR.getField this "gdObject") "Angle_0" #[]), (<- JR.callStatic "Math" "round_1" #[(<- JR.mul (<- JR.getField (<- JR.getField this "gdObject") "width") l_sx)]), (<- JR.callStatic "Math" "round_1" #[(<- JR.mul (<- JR.getField (<- JR.getField this "gdObject") "height") l_sy)])])
                        pure ()
                    else
                        if JR.truth (<- JR.gt (<- JR.alen (<- JR.getField this "panelMargins")) (JV.int 0)) then
                            let _ := (<- JR.call l_image "panel_7" #[l_graphics, l_x, l_y, (<- JR.getField (<- JR.getField this "gdObject") "width"), (<- JR.getField (<- JR.getField this "gdObject") "height"), (<- JR.getField this "panelMargins"), (<- JR.getField this "panelTiled")])
                            pure ()
                        else
                            if JR.truth (<- JR.getField this "tiledImage") then
                                let _ := (<- JR.call l_image "tile_8" #[l_graphics, l_x, l_y, (<- JR.getField (<- JR.getField this "gdObject") "width"), (<- JR.getField (<- JR.getField this "gdObject") "height"), (JR.toI (<- JR.callStatic "Math" "floor_1" #[(<- JR.getField this "textureOffsetX")])), (JR.toI (<- JR.callStatic "Math" "floor_1" #[(<- JR.getField this "textureOffsetY")])), (JR.toI (<- JR.getField (<- JR.getField this "gdObject") "opacity"))])
                                pure ()
                            else
                                let mut l_rgb : JV := (JR.asI (<- JR.cond (<- JR.eq (<- JR.getField (<- JR.getField this "gdObject") "basicColor") (<- JR.getField (<- JR.callStatic "BasicColorFactory" "getInstance_0" #[]) "NULL_COLOR")) (do pure (JV.int (JR.wrapI 0xffffff))) (do pure (<- JR.band (<- JR.call (<- JR.getField (<- JR.getField this "gdObject") "basicColor") "intValue_0" #[]) (JV.int (JR.wrapI 0xffffff))))))
                                let mut l_opacity : JV := (JR.asI (<- JR.callStatic "Math" "max_2" #[(JV.int 0), (<- JR.callStatic "Math" "min_2" #[(JV.int 255), (JR.toI (<- JR.getField (<- JR.getField this "gdObject") "opacity"))])]))
                                if JR.truth (<- JR.cand (<- JR.cand (<- JR.cand (<- JR.cand (<- JR.cand (<- JR.cand (<- JR.cand (<- JR.eq (<- JR.getField this "worldImage") (<- JR.getField (<- JR.getField this "gdObject") "sharedFrame")) (do pure (<- JR.gt (<- JR.alen (<- JR.getField this "worldImage")) (JV.int 0)))) (do pure (<- JR.eq l_palette (<- JR.getStatic "GDRecolorizer" "EMPTY")))) (do pure (<- JR.eq l_rgb (JV.int (JR.wrapI 0xffffff))))) (do pure (<- JR.eq l_opacity (JV.int 255)))) (do pure (<- JR.eq (JR.toI (<- JR.call (<- JR.getField this "gdObject") "Angle_0" #[])) (JV.int 0)))) (do pure (<- JR.eq (<- JR.getField (<- JR.getField this "gdObject") "width") (<- JR.call (<- JR.call l_image "getSource_0" #[]) "getWidth_0" #[])))) (do pure (<- JR.eq (<- JR.getField (<- JR.getField this "gdObject") "height") (<- JR.call (<- JR.call l_image "getSource_0" #[]) "getHeight_0" #[])))) then
                                    let _ := (<- JR.call l_graphics "drawImage_4" #[(<- JR.call l_image "getSource_0" #[]), l_x, l_y, (<- JR.bor (<- JR.getStatic "Graphics" "LEFT") (<- JR.getStatic "Graphics" "TOP"))])
                                    pure ()
                                else
                                    let _ := (<- JR.call l_image "draw_7" #[l_graphics, (<- JR.sub l_x (<- JR.call (<- JR.getField this "skeleton") "offsetX_1" #[(<- JR.getField (<- JR.getField this "gdObject") "width")])), (<- JR.sub l_y (<- JR.call (<- JR.getField this "skeleton") "offsetY_1" #[(<- JR.getField (<- JR.getField this "gdObject") "height")])), (<- JR.call (<- JR.getField this "gdObject") "Angle_0" #[]), (<- JR.getField (<- JR.getField this "gdObject") "width"), (<- JR.getField (<- JR.getField this "gdObject") "height"), (<- JR.bor (<- JR.shl l_opacity (JV.int 24)) l_rgb)])
                                    pure ()
                                pure ()
                    pure ()
                else
                    if JR.truth (<- JR.eq (<- JR.getField this "bitmapText") (<- JR.getStatic "GDBitmapText" "EMPTY")) then
                        if JR.truth (<- JR.getField this "centeredTextBox") then
                            let mut l_text : JV := (<- JR.aget (<- JR.getField this "initIndexedAnimationInterfaceArrayP") (JV.int 0))
                            let mut l_textX : JV := (JR.asI (<- JR.add l_x (<- JR.div ((<- JR.sub (<- JR.getField (<- JR.getField this "gdObject") "width") (<- JR.call l_text "getWidth_0" #[]))) (JV.int 2))))
                            let mut l_textY : JV := (JR.asI (<- JR.sub l_y (<- JR.div (<- JR.call l_text "getFontHeight_0" #[]) (JV.int 2))))
                            let _ := (<- JR.call (<- JR.aget (<- JR.getField this "indexedAnimationInterfaceArrayP") (<- JR.getField (<- JR.getField this "gdObject") "animation")) "paintXY_3" #[l_spriteGraphics, l_textX, l_textY])
                            pure ()
                        else
                            if JR.truth (<- JR.gt (<- JR.getField this "spriteRasterWidth") (JV.int 0)) then
                                let mut l_width : JV := (JR.asI (<- JR.getField (<- JR.getField this "gdObject") "width"))
                                let mut l_height : JV := (JR.asI (<- JR.getField (<- JR.getField this "gdObject") "height"))
                                let mut l_left : JV := (JR.asI (<- JR.call l_spriteGraphics "getClipX_0" #[]))
                                let mut l_top : JV := (JR.asI (<- JR.call l_spriteGraphics "getClipY_0" #[]))
                                let mut l_clipWidth : JV := (JR.asI (<- JR.call l_spriteGraphics "getClipWidth_0" #[]))
                                let mut l_clipHeight : JV := (JR.asI (<- JR.call l_spriteGraphics "getClipHeight_0" #[]))
                                let mut l_saved : JV := (JR.asI (<- JR.call l_projection "clipViewport_5" #[l_spriteGraphics, l_x, l_y, l_width, l_height]))
                                try
                                    let mut l_transformed : JV := (<- JR.call l_projection "viewport_5" #[l_spriteGraphics, l_x, l_y, (<- JR.div (JR.toF l_width) (JR.toF (<- JR.getField this "spriteRasterWidth"))), (<- JR.div (JR.toF l_height) (JR.toF (<- JR.getField this "spriteRasterHeight")))])
                                    let _ := (<- JR.call (<- JR.aget (<- JR.getField this "indexedAnimationInterfaceArrayP") (<- JR.getField (<- JR.getField this "gdObject") "animation")) "paintXY_3" #[l_spriteGraphics, (<- JR.cond l_transformed (do pure (JV.int 0)) (do pure l_x)), (<- JR.cond l_transformed (do pure (JV.int 0)) (do pure l_y))])
                                    pure ()
                                finally
                                    let _ := (<- JR.call l_projection "restoreViewport_6" #[l_spriteGraphics, l_saved, l_left, l_top, l_clipWidth, l_clipHeight])
                                    pure ()
                                pure ()
                            else
                                let _ := (<- JR.call (<- JR.aget (<- JR.getField this "indexedAnimationInterfaceArrayP") (<- JR.getField (<- JR.getField this "gdObject") "animation")) "paintXY_3" #[l_spriteGraphics, l_x, l_y])
                                pure ()
                        let _ := (<- JR.call (<- JR.getField this "primitiveDrawing") "paintXY_3" #[l_graphics, l_x, l_y])
                        pure ()
                    else
                        if JR.truth (<- JR.gt (<- JR.getField (<- JR.getField this "gdObject") "opacity") (JV.int 0)) then
                            let _ := (<- JR.call (<- JR.getField this "bitmapText") "paint_3" #[l_graphics, l_x, l_y])
                            pure ()
            pure ()
        finally
            if JR.truth l_fade then
                let _ := (<- JR.call l_projection "endOpacity_2" #[l_graphics, l_previousAlpha])
                pure ()
            if JR.truth (<- JR.cor (<- JR.cor (<- JR.ne (<- JR.getField this "sliderAngle") (JV.int 0)) (do pure (<- JR.getField this "mirrored"))) (do pure (<- JR.ne l_zoom (JV.double 1.0)))) then
                let _ := (<- JR.call l_projection "transform_2" #[l_graphics, (JV.double 1.0)])
                pure ()
            pure ()
        if JR.truth (<- JR.ne (<- JR.getField this "titleMenu") (<- JR.getStatic "GDTitleMenu" "EMPTY")) then
            let _ := (<- JR.call (<- JR.getField this "titleMenu") "paint_3" #[l_graphics, l_x, l_y])
            pure ()
        if JR.truth (<- JR.ne (<- JR.getField this "dialog") (<- JR.getStatic "GDSettingsDialog" "EMPTY")) then
            let _ := (<- JR.call (<- JR.getField this "dialog") "paint_3" #[l_graphics, l_x, l_y])
            pure ()
        if JR.truth (<- JR.ne (<- JR.getField this "shop") (<- JR.getStatic "GDShopDialog" "EMPTY")) then
            let _ := (<- JR.call (<- JR.getField this "shop") "paint_3" #[l_graphics, l_x, l_y])
            pure ()
        if JR.truth (JR.not (<- JR.call (<- JR.getField this "floatingLabel") "isEmpty_0" #[])) then
            let _ := (<- JR.callStatic "GDShopDialog" "paintNotice_4" #[l_graphics, l_x, l_y, (<- JR.getField this "floatingLabel")])
            pure ()
        if JR.truth (<- JR.ne (<- JR.getField this "selector") (<- JR.getStatic "GDLevelSelector" "NONE")) then
            let _ := (<- JR.call (<- JR.getField this "selector") "paint_3" #[l_graphics, l_x, l_y])
            pure ()
        if JR.truth (<- JR.ne (<- JR.getField this "minimap") (<- JR.getStatic "GDMinimap" "NONE")) then
            let _ := (<- JR.call (<- JR.getField this "minimap") "paint_3" #[l_graphics, l_x, l_y])
            pure ()
        if JR.truth (<- JR.cand (<- JR.cand (<- JR.cand (JR.not l_captured) (do pure (JR.not (<- JR.callStatic "AndroidUtil" "isAndroid_0" #[])))) (do pure (<- JR.eq (<- JR.getField this "bitmapText") (<- JR.getStatic "GDBitmapText" "EMPTY")))) (do pure (<- JR.eq (<- JR.alen (<- JR.getField this "worldImage")) (JV.int 0)))) then
            let _ := (<- JR.call this "paintDebug_1" #[l_graphics])
            pure ()
        pure ()
    catch jex1 =>
        if (<- JR.isInstanceOfAny jex1 #["Exception"]) then
            let mut l_e : JV := jex1
            let _ := (<- JR.call (<- JR.getInherited this "GDGameLayer" "logUtil") "put_4" #[(<- JR.getField (<- JR.getInherited this "GDGameLayer" "commonStrings") "EXCEPTION"), this, (JV.str "paint"), l_e])
            pure ()
        else
            throw jex1
    pure JV.null


def m_paintThreed_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_graphics : JV := (JR.arg jargs 0)
    if JR.truth (JR.not (<- JR.getField this "sceneLayerVisible")) then
        return JV.null
    try
        let mut l_viewPosition : JV := (<- JR.callInherited this "GDGameLayer" "getViewPosition_0" #[])
        let mut l_x : JV := (JR.asI (<- JR.sub (<- JR.call l_viewPosition "getX_0" #[]) (<- JR.getField this "viewOriginX")))
        let mut l_y : JV := (JR.asI (<- JR.sub (<- JR.call l_viewPosition "getY_0" #[]) (<- JR.getField this "viewOriginY")))
        let mut l_z : JV := (JR.asI (<- JR.call l_viewPosition "getZ_0" #[]))
        let _ := (<- JR.call (<- JR.aget (<- JR.getField this "indexedAnimationInterfaceArrayP") (<- JR.getField (<- JR.getField this "gdObject") "animation")) "paintThreedXYZ_4" #[l_graphics, l_x, l_y, l_z])
        let _ := (<- JR.call (<- JR.getField this "primitiveDrawing") "paintThreedXYZ_4" #[l_graphics, l_x, l_y, l_z])
        pure ()
    catch jex4 =>
        if (<- JR.isInstanceOfAny jex4 #["Exception"]) then
            let mut l_e : JV := jex4
            let _ := (<- JR.call (<- JR.getInherited this "GDGameLayer" "logUtil") "put_4" #[(<- JR.getField (<- JR.getInherited this "GDGameLayer" "commonStrings") "EXCEPTION"), this, (JV.str "paintThreed"), l_e])
            pure ()
        else
            throw jex4
    pure JV.null


def m_paintPoints_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_graphics : JV := (JR.arg jargs 0)
    pure JV.null


def m_paintAngle_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_angle : JV := (JR.asS (JR.arg jargs 0))
    let mut l_graphics : JV := (JR.arg jargs 1)
    let mut l_adjustedAngle : JV := (JR.asI (JR.toI l_angle))
    pure JV.null


def m_paintDebug_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_graphics : JV := (JR.arg jargs 0)
    if JR.truth (JR.not (<- JR.getField this "sceneLayerVisible")) then
        return JV.null
    let _ := (<- JR.callSuper "MultiPlayerGameLayer" this "paintDebug_1" #[l_graphics])
    let _ := (<- JR.call (<- JR.callInherited this "GDGameLayer" "getCollidableInferface_0" #[]) "paint_2" #[this, l_graphics])
    pure JV.null


def m_setBasicColor_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_basicColor : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.aget (<- JR.getField this "initIndexedAnimationInterfaceArrayP") (JV.int 0)) "setBasicColorP_1" #[l_basicColor])
    pure JV.null


def m_setBackgroundBasicColor_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_basicColor : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.aget (<- JR.getField this "initIndexedAnimationInterfaceArrayP") (JV.int 0)) "setBackgroundBasicColorP_1" #[l_basicColor])
    pure JV.null


def m_setText_1_int (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.asI (JR.arg jargs 0))
    let _ := (<- JR.call this "setText_1" #[(<- JR.callStatic "Integer" "toString_1" #[l_value])])
    pure JV.null


def m_setText_1_String (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_text : JV := (JR.arg jargs 0)
    let mut l_textInterface : JV := ((<- JR.aget (<- JR.getField this "initIndexedAnimationInterfaceArrayP") (JV.int 0)))
    if JR.truth (<- JR.eq l_text JV.null) then
        let _ := (<- JR.call l_textInterface "setTextWithOnMeasure_2" #[(<- JR.getField (<- JR.getField this "stringUtil") "EMPTY_STRING"), (<- JR.getField this "textChangeListener")])
        pure ()
    else
        let _ := (<- JR.call l_textInterface "setTextWithOnMeasure_2" #[l_text, (<- JR.getField this "textChangeListener")])
        pure ()
    pure JV.null


def m_onMeasure_0 (this : JV) (jargs : Array JV) : JM JV := do
    throw (<- JR.new "RuntimeException" #[])


def m_Text_0 (this : JV) (jargs : Array JV) : JM JV := do
    if JR.truth (<- JR.getField this "textEntryActive") then
        return (<- JR.getField this "textEntryValue")
    let mut l_textInterface : JV := ((<- JR.aget (<- JR.getField this "initIndexedAnimationInterfaceArrayP") (JV.int 0)))
    return (<- JR.call l_textInterface "getText_0" #[])


def m_getDimensionalBehavior_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "dimensionalBehavior")


def m_setValue_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.asI (JR.arg jargs 0))
    throw (<- JR.new "RuntimeException" #[])


def m_Value_0 (this : JV) (jargs : Array JV) : JM JV := do
    throw (<- JR.new "RuntimeException" #[])


def m_toStringAppend_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_stringBuffer : JV := (JR.arg jargs 0)
    let _ := (<- JR.callSuper "MultiPlayerGameLayer" this "toStringAppend_1" #[l_stringBuffer])
    if JR.truth (<- JR.ne (<- JR.getField this "dimensionalBehavior") JV.null) then
        let _ := (<- JR.call (<- JR.call (<- JR.getField this "dimensionalBehavior") "getAnimationBehavior_0" #[]) "toString_2" #[(<- JR.getField this "gdObject"), l_stringBuffer])
        pure ()
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call (<- JR.getField this "gdObject") "toString_0" #[])])
    pure JV.null


def m_toString_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_stringBuffer : JV := (<- JR.new "StringMaker" #[])
    let _ := (<- JR.call this "toStringAppend_1" #[l_stringBuffer])
    return (<- JR.call l_stringBuffer "toString_0" #[])


def jinit_16 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_primitiveDrawing : JV := (JR.arg jargs 0)
    let mut l_gameLayerList : JV := (JR.arg jargs 1)
    let mut l_gameLayerDestroyedList : JV := (JR.arg jargs 2)
    let mut l_behaviorList : JV := (JR.arg jargs 3)
    let mut l_velocityInterface : JV := (JR.arg jargs 4)
    let mut l_remoteInfo : JV := (JR.arg jargs 5)
    let mut l_groupInterface : JV := (JR.arg jargs 6)
    let mut l_gdName : JV := (JR.arg jargs 7)
    let mut l_animationInterfaceFactoryInterfaceArray : JV := (JR.arg jargs 8)
    let mut l_proceduralAnimationInterfaceFactoryInterfaceArray : JV := (JR.arg jargs 9)
    let mut l_layerInfo : JV := (JR.arg jargs 10)
    let mut l_rectangleArrayOfArrays : JV := (JR.arg jargs 11)
    let mut l_viewPosition : JV := (JR.arg jargs 12)
    let mut l_gdObject : JV := (JR.arg jargs 13)
    let mut l_animationBehavior : JV := (JR.arg jargs 14)
    let mut l_rotationAdjustment : JV := (JR.arg jargs 15)
    let _ <- JR.superInit "MultiPlayerGameLayer" this #[l_remoteInfo, l_groupInterface, l_gdName, l_layerInfo, l_viewPosition]
    let _ <- jfields this
    JR.setField this "primitiveDrawing" l_primitiveDrawing
    JR.setField this "gameLayerList" l_gameLayerList
    JR.setField this "gameLayerDestroyedList" l_gameLayerDestroyedList
    JR.setField this "behaviorList" l_behaviorList
    JR.setField this "gdObject" l_gdObject
    JR.setField this "animationPaused" (JV.bool false)
    JR.setField this "projectWidth" (JV.bool false)
    JR.setField this "velocityInterface" l_velocityInterface
    let _ := (<- JR.callInherited this "GDGameLayer" "initPositionXYZ_3" #[(<- JR.getField (<- JR.getField this "gdObject") "xP"), (<- JR.getField (<- JR.getField this "gdObject") "yP"), (<- JR.getField (<- JR.getField this "gdObject") "zOrder")])
    let _ := (<- JR.callInherited this "GDGameLayer" "initPosition_0" #[])
    JR.setField this "worldImage" (<- JR.getField l_gdObject "sharedFrame")
    let mut l_factories : JV := (<- JR.cond (<- JR.eq (<- JR.alen (<- JR.getField this "worldImage")) (JV.int 0)) (do pure l_animationInterfaceFactoryInterfaceArray) (do pure (<- JR.getStatic "GDGameLayer" "SHARED_FRAME_FACTORY")))
    let mut l_size : JV := (JR.asI (<- JR.alen l_factories))
    let mut l_spriteProjection : JV := (<- JR.callStatic "GDCameraProjection" "getInstance_0" #[])
    let mut l_rasterLimit : JV := (JR.asI (<- JR.cond (<- JR.callStatic "AndroidUtil" "isAndroid_0" #[]) (do pure (<- JR.getStatic "GDGameLayer" "MAX_ANDROID_SPRITE_EDGE")) (do pure (<- JR.getStatic "Integer" "MAX_VALUE"))))
    let mut l_targetWidth : JV := (JR.asI (<- JR.call (<- JR.getField this "gdObject") "Width_1" #[(<- JR.getStatic "NullGraphics" "NULL_GRAPHICS")]))
    let mut l_targetHeight : JV := (JR.asI (<- JR.call (<- JR.getField this "gdObject") "Height_1" #[(<- JR.getStatic "NullGraphics" "NULL_GRAPHICS")]))
    let mut l_longestSide : JV := (JR.asI (<- JR.callStatic "Math" "max_2" #[l_targetWidth, l_targetHeight]))
    if JR.truth (<- JR.cand (<- JR.cand (<- JR.gt l_longestSide l_rasterLimit) (do pure (<- JR.gt l_targetWidth (JV.int 0)))) (do pure (<- JR.gt l_targetHeight (JV.int 0)))) then
        JR.setField this "spriteRasterWidth" (JR.asI (<- JR.callStatic "Math" "max_2" #[(JV.int 1), (JR.toI ((<- JR.div (<- JR.mul (JR.toJ l_targetWidth) (JR.toJ l_rasterLimit)) (JR.toJ l_longestSide))))]))
        JR.setField this "spriteRasterHeight" (JR.asI (<- JR.callStatic "Math" "max_2" #[(JV.int 1), (JR.toI ((<- JR.div (<- JR.mul (JR.toJ l_targetHeight) (JR.toJ l_rasterLimit)) (JR.toJ l_longestSide))))]))
        pure ()
    else
        JR.setField this "spriteRasterWidth" (JR.asI (JV.int 0))
        JR.setField this "spriteRasterHeight" (JR.asI (JV.int 0))
        pure ()
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_index l_size)) then break
            let mut l_animationName : JV := (<- JR.call (<- JR.getField this "gdObject") "getAnimationFromIndex_1" #[l_index])
            let mut l_scaleProperties : JV := (<- JR.new "ScaleProperties" #[])
            JR.setField l_scaleProperties "scaleX" (<- JR.mul (<- JR.getField (<- JR.getField this "gdObject") "initScaleX") (<- JR.getField (<- JR.getField this "gdObject") "customScale"))
            JR.setField l_scaleProperties "scaleY" (<- JR.mul (<- JR.getField (<- JR.getField this "gdObject") "initScaleY") (<- JR.getField (<- JR.getField this "gdObject") "customScale"))
            JR.setField l_scaleProperties "scaleWidth" (<- JR.cond (<- JR.gt (<- JR.getField this "spriteRasterWidth") (JV.int 0)) (do pure (<- JR.getField this "spriteRasterWidth")) (do pure l_targetWidth))
            JR.setField l_scaleProperties "scaleHeight" (<- JR.cond (<- JR.gt (<- JR.getField this "spriteRasterHeight") (JV.int 0)) (do pure (<- JR.getField this "spriteRasterHeight")) (do pure l_targetHeight))
            if JR.truth (<- JR.cand (<- JR.cand (<- JR.eq (<- JR.getField this "spriteRasterWidth") (JV.int 0)) (do pure (<- JR.ne l_animationName (<- JR.getField (<- JR.callStatic "StringUtil" "getInstance_0" #[]) "EMPTY_STRING")))) (do pure (<- JR.ge (<- JR.call l_animationName "indexOf_1" #[(<- JR.getStatic "GDGameLayer" "HACK_ANIMATION_NAME")]) (JV.int 0)))) then
                JR.setField l_scaleProperties "shouldScale" (JV.bool true)
                pure ()
            if JR.truth (JR.not ((<- JR.instanceOf (<- JR.aget l_factories l_index) "CustomTextBoxIndexedAnimationFactory"))) then
                let _ := (<- JR.call (<- JR.aget l_factories l_index) "setInitialScale_1" #[l_scaleProperties])
                pure ()
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    JR.setField this "initIndexedAnimationInterfaceArrayP" (<- JR.call l_animationBehavior "init_2" #[(<- JR.getField this "gdObject"), l_factories])
    for jeach0 in (<- JR.elements (<- JR.getField this "initIndexedAnimationInterfaceArrayP")) do
        let mut l_animation : JV := jeach0
        let _ := (<- JR.call l_spriteProjection "prepareSprite_1" #[l_animation])
        pure ()
    let _ := (<- JR.call this "setIndexedAnimationInterfaceArray_1" #[(<- JR.getField this "initIndexedAnimationInterfaceArrayP")])
    if JR.truth (<- JR.cand (<- JR.ge (<- JR.call (<- JR.aget (<- JR.getField this "initIndexedAnimationInterfaceArrayP") (JV.int 0)) "getSize_0" #[]) (JV.int 90)) (do pure l_rotationAdjustment)) then
        JR.setField this "resetAnimationBehavior" (<- JR.callStatic "ResetRotationAnimationBehavior" "getInstance_0" #[])
        pure ()
    else
        JR.setField this "resetAnimationBehavior" (<- JR.callStatic "ResetAnimationBehavior" "getInstance_0" #[])
        pure ()
    let _ := (<- JR.call l_animationBehavior "add_1" #[this])
    let mut l_dimensionalBehavior : JV := JV.null
    if JR.truth (<- JR.cand (<- JR.gt (<- JR.alen (<- JR.getField this "initIndexedAnimationInterfaceArrayP")) (JV.int 0)) (do pure (<- JR.call (<- JR.aget (<- JR.getField this "initIndexedAnimationInterfaceArrayP") (JV.int 0)) "isThreed_0" #[]))) then
        l_dimensionalBehavior := (<- JR.new "GDThreedBehavior" #[l_animationBehavior, (<- JR.getField this "initIndexedAnimationInterfaceArrayP")])
        pure ()
    else
        l_dimensionalBehavior := (<- JR.new "GDTwodBehavior" #[l_animationBehavior])
        pure ()
    JR.setField this "dimensionalBehavior" l_dimensionalBehavior
    JR.setField this "combatBaseBehaviorP" (<- JR.new "CombatBaseBehavior" #[(<- JR.callStatic "DamageableBaseBehavior" "getInstance_0" #[]), (<- JR.new "GDDestroyableSimpleBehavior" #[this])])
    let _ := (<- JR.call (<- JR.getField this "dimensionalBehavior") "reset_2" #[this, l_gdObject])
    JR.setField this "rectangleArrayOfArrays" l_rectangleArrayOfArrays
    pure this

initialize JR.registerClass {
    name := "GDGameLayer",
    javaName := "org.allbinary.game.layer.GDGameLayer",
    super := "MultiPlayerGameLayer",
    interfaces := #[],
    isInterface := false,
    fields := #[("stringUtil", JV.null), ("frameUtil", JV.null), ("scaleFactorFactory", JV.null), ("SCALE_FACTOR", (JV.int 0)), ("SCALE_FACTOR2", (JV.int 0)), ("quarterWidth", (JV.int 0)), ("quarterHeight", (JV.int 0)), ("combatBaseBehaviorP", JV.null), ("initIndexedAnimationInterfaceArrayP", JV.null), ("indexedAnimationInterfaceArrayP", JV.null), ("resetAnimationBehavior", JV.null), ("velocityInterface", JV.null), ("realX", (JV.long 0)), ("realY", (JV.long 0)), ("dimensionalBehavior", JV.null), ("gameLayerList", JV.null), ("gameLayerDestroyedList", JV.null), ("behaviorList", JV.null), ("rectangleArrayOfArrays", JV.null), ("linkedGDGameLayerList", JV.null), ("tileSurfaces", JV.null), ("spriteMask", JV.null), ("maskSource", (JV.bool false)), ("assignment", (JV.int 0)), ("maskAssignment", (JV.int 0)), ("bitmapText", JV.null), ("rectanglePath", JV.null), ("strokeSurface", JV.null), ("abilities", JV.null), ("score", (JV.double 0.0)), ("viewControl", JV.null), ("field", JV.null), ("fieldMask", JV.null), ("barMaximum", (JV.int 0)), ("barValue", (JV.double 0.0)), ("scrollView", JV.null), ("buttonEffect", JV.null), ("styledText", JV.null), ("pathOverlay", JV.null), ("emitters", JV.null), ("tiledImage", (JV.bool false)), ("mirrored", (JV.bool false)), ("unitWidth", (JV.int 0)), ("fullWidth", (JV.int 0)), ("panelMargins", JV.null), ("panelTiled", (JV.bool false)), ("textureOffsetX", (JV.double 0.0)), ("textureOffsetY", (JV.double 0.0)), ("worldImage", JV.null), ("recolorizer", JV.null), ("skeleton", JV.null), ("tiledScene", JV.null), ("grid", JV.null), ("pathFrame", (JV.bool false)), ("pathOriginX", (JV.double 0.0)), ("pathOriginY", (JV.double 0.0)), ("hasPathBox", (JV.bool false)), ("pathLeft", (JV.double 0.0)), ("pathTop", (JV.double 0.0)), ("pathRight", (JV.double 0.0)), ("pathBottom", (JV.double 0.0)), ("sliderAngle", (JV.int 0)), ("viewOriginX", (JV.int 0)), ("renderView", JV.null), ("lightMap", JV.null), ("selector", JV.null), ("minimap", JV.null), ("chatBubble", JV.null), ("viewOriginY", (JV.int 0)), ("viewZoom", (JV.double 0.0)), ("spriteRasterWidth", (JV.int 0)), ("spriteRasterHeight", (JV.int 0)), ("projectWidth", (JV.bool false)), ("titleMenu", JV.null), ("upgradePicker", JV.null), ("gamepadTester", JV.null), ("weaponHud", JV.null), ("characterSelector", JV.null), ("questPanel", JV.null), ("gameOverDialog", JV.null), ("dialogueBox", JV.null), ("transition", JV.null), ("dialog", JV.null), ("shop", JV.null), ("floatingLabel", JV.null), ("sceneLayerVisible", (JV.bool false)), ("gdObject", JV.null), ("primitiveDrawing", JV.null), ("scalableProcessor", JV.null), ("moveProcessor", JV.null), ("processor", JV.null), ("velocityBehavior", JV.null), ("centeredTextBox", (JV.bool false)), ("textChangeListener", JV.null), ("placementX", (JV.int 0)), ("placementY", (JV.int 0)), ("hasPlacement", (JV.bool false)), ("timedAnimation", (JV.int 0)), ("animationPaused", (JV.bool false)), ("pausedFrame", (JV.int 0)), ("singleFrameElapsed", (JV.long 0)), ("singleFrameDuration", (JV.int 0)), ("textEntryActive", (JV.bool false)), ("textEntryValue", JV.null)],
    statics := #[("HACK_ANIMATION_NAME", (JV.str "ttack")), ("NO_TILE_SURFACES", JV.null), ("NO_WORLD_IMAGE", JV.null), ("SHARED_FRAME_FACTORY", JV.null), ("NO_EMITTERS", JV.null), ("MAX_ANDROID_SPRITE_EDGE", (JR.asI (JV.int 2048)))],
    methods := #[
        ("clipToSprite_3", #["GDGameLayer", "double", "double"], false, m_clipToSprite_3), 
        ("initPathDrawing_4", #["boolean", "int", "int", "int"], false, m_initPathDrawing_4), 
        ("initPathDrawing_5", #["boolean", "int", "int", "int", "boolean"], false, m_initPathDrawing_5), 
        ("initRectanglePath_7", #["double", "double", "double", "double", "boolean", "String", "String"], false, m_initRectanglePath_7), 
        ("rectangleCoordinate_2", #["BasicArrayList", "String"], true, m_rectangleCoordinate_2), 
        ("initAbilityBar_10", #["String", "String", "int", "int", "int", "int", "int", "int", "boolean", "boolean"], false, m_initAbilityBar_10), 
        ("control_0", #[], false, m_control_0), 
        ("initField_4", #["int", "int", "int", "int"], false, m_initField_4), 
        ("initResourceBar_2", #["int", "double"], false, m_initResourceBar_2), 
        ("barValue_0", #[], false, m_barValue_0), 
        ("setBarValue_1", #["double"], false, m_setBarValue_1), 
        ("score_0", #[], false, m_score_0), 
        ("setScore_1", #["double"], false, m_setScore_1), 
        ("initScore_6", #["String", "String", "int", "int", "int", "double"], false, m_initScore_6), 
        ("initScrollView_5", #["String", "int", "int", "int", "int"], false, m_initScrollView_5), 
        ("textStyle_0", #[], false, m_textStyle_0), 
        ("setTextGeometry_2", #["int", "int"], false, m_setTextGeometry_2), 
        ("initBitmapText_6", #["String", "String", "double", "int", "int", "String"], false, m_initBitmapText_6), 
        ("reflect_4", #["GDGameLayer", "int", "int", "int"], false, m_reflect_4), 
        ("configureUnits_3", #["int", "int", "int"], false, m_configureUnits_3), 
        ("setUnits_1", #["double"], false, m_setUnits_1), 
        ("configurePanel_5", #["int", "int", "int", "int", "boolean"], false, m_configurePanel_5), 
        ("initGrid_7", #["String", "String", "int", "int", "int", "String", "String"], false, m_initGrid_7), 
        ("initTiledScene_6", #["String", "String", "String", "int", "double", "double"], false, m_initTiledScene_6), 
        ("pathBox_4", #["int", "int", "int", "int"], false, m_pathBox_4), 
        ("hasPathBox_0", #[], false, m_hasPathBox_0), 
        ("pathContact_1", #["GDGameLayer"], false, m_pathContact_1), 
        ("hasPathOrigin_0", #[], false, m_hasPathOrigin_0), 
        ("spriteOriginX_0", #[], false, m_spriteOriginX_0), 
        ("spriteOriginY_0", #[], false, m_spriteOriginY_0), 
        ("pathContains_2", #["int", "int"], false, m_pathContains_2), 
        ("pathFrame_3", #["GDWorldImageArr", "double", "double"], false, m_pathFrame_3), 
        ("setSliderAngle_1", #["int"], false, m_setSliderAngle_1), 
        ("sliderCoordinate_3", #["int", "int", "boolean"], false, m_sliderCoordinate_3), 
        ("initSelector_5", #["String", "int", "int", "boolean", "intArr"], false, m_initSelector_5), 
        ("beginMap_13", #["boolean", "boolean", "boolean", "double", "double", "double", "double", "double", "double", "double", "int", "int", "long"], false, m_beginMap_13), 
        ("configureCharacterSelector_3", #["StringArr", "intArr", "StringArrArr"], false, m_configureCharacterSelector_3), 
        ("configureWeaponHud_3", #["int", "int", "boolean"], false, m_configureWeaponHud_3), 
        ("configureUpgradePicker_8", #["String", "String", "String", "int", "int", "boolean", "boolean", "boolean"], false, m_configureUpgradePicker_8), 
        ("configureCenteredText_2", #["int", "int"], false, m_configureCenteredText_2), 
        ("hitTop_0", #[], false, m_hitTop_0), 
        ("hitBottom_0", #[], false, m_hitBottom_0), 
        ("configureTextBackdrop_1", #["String"], false, m_configureTextBackdrop_1), 
        ("hasCollisionMask_0", #[], false, m_hasCollisionMask_0), 
        ("setGDObject_1", #["GDObject"], false, m_setGDObject_1), 
        ("set_1", #["GL"], false, m_set_1), 
        ("getVelocityProperties_0", #[], false, m_getVelocityProperties_0), 
        ("setRotation_1", #["short"], false, m_setRotation_1), 
        ("getInitIndexedAnimationInterfaceArray_0", #[], false, m_getInitIndexedAnimationInterfaceArray_0), 
        ("setIndexedAnimationInterfaceArray_1", #["IndexedAnimationArr"], false, m_setIndexedAnimationInterfaceArray_1), 
        ("getIndexedAnimationInterfaceArray_0", #[], false, m_getIndexedAnimationInterfaceArray_0), 
        ("getIndexedAnimationInterface_0", #[], false, m_getIndexedAnimationInterface_0), 
        ("getCombatBaseBehavior_0", #[], false, m_getCombatBaseBehavior_0), 
        ("damage_2", #["int", "int"], false, m_damage_2), 
        ("getDamage_1", #["int"], false, m_getDamage_1), 
        ("isDestroyed_0", #[], false, m_isDestroyed_0), 
        ("setDestroyed_1", #["boolean"], false, m_setDestroyed_1), 
        ("move_0", #[], false, m_move_0), 
        ("isMovingX_0", #[], false, m_isMovingX_0), 
        ("isMovingY_0", #[], false, m_isMovingY_0), 
        ("setPosition_3", #["int", "int", "int"], false, m_setPosition_3), 
        ("AddForceUsingPolarCoordinates_3", #["double", "double", "double"], false, m_AddForceUsingPolarCoordinates_3_double_double_double), 
        ("AddForceUsingPolarCoordinates_3", #["float", "float", "float"], false, m_AddForceUsingPolarCoordinates_3_float_float_float), 
        ("linearVelocityAngle_0", #[], false, m_linearVelocityAngle_0), 
        ("StopForce_0", #[], false, m_StopForce_0), 
        ("AddForce_2", #["double", "double"], false, m_AddForce_2_double_double), 
        ("AddForce_2", #["int", "int"], false, m_AddForce_2_int_int), 
        ("rememberPlacement_0", #[], false, m_rememberPlacement_0), 
        ("restorePlacement_0", #[], false, m_restorePlacement_0), 
        ("updatePosition_0", #[], false, m_updatePosition_0), 
        ("updateSize_0", #[], false, m_updateSize_0), 
        ("process_1", #["long"], false, m_process_1), 
        ("updateGDObject_1", #["long"], false, m_updateGDObject_1), 
        ("hasAnimationEnded_0", #[], false, m_hasAnimationEnded_0), 
        ("resetFrameTime_1", #["IndexedAnimation"], false, m_resetFrameTime_1), 
        ("pauseAnimation_0", #[], false, m_pauseAnimation_0), 
        ("changeFrame_1", #["int"], false, m_changeFrame_1), 
        ("advanceSingleFrame_2", #["long", "int"], false, m_advanceSingleFrame_2), 
        ("singleFrameEnded_0", #[], false, m_singleFrameEnded_0), 
        ("resetAnimation_0", #[], false, m_resetAnimation_0), 
        ("animate_1", #["long"], false, m_animate_1), 
        ("updateRotation_1", #["long"], false, m_updateRotation_1), 
        ("setScaleWidth_1", #["float"], false, m_setScaleWidth_1), 
        ("setScalable_0", #[], false, m_setScalable_0), 
        ("isDestination_1", #["GDGameLayer"], false, m_isDestination_1), 
        ("AnimationFrameCount_0", #[], false, m_AnimationFrameCount_0), 
        ("paint_1", #["Graphics"], false, m_paint_1), 
        ("paintView_4", #["Graphics", "int", "int", "boolean"], false, m_paintView_4), 
        ("paintContents_4", #["Graphics", "int", "int", "boolean"], false, m_paintContents_4), 
        ("paintThreed_1", #["Graphics"], false, m_paintThreed_1), 
        ("paintPoints_1", #["Graphics"], false, m_paintPoints_1), 
        ("paintAngle_2", #["short", "Graphics"], false, m_paintAngle_2), 
        ("paintDebug_1", #["Graphics"], false, m_paintDebug_1), 
        ("setBasicColor_1", #["BasicColor"], false, m_setBasicColor_1), 
        ("setBackgroundBasicColor_1", #["BasicColor"], false, m_setBackgroundBasicColor_1), 
        ("setText_1", #["int"], false, m_setText_1_int), 
        ("setText_1", #["String"], false, m_setText_1_String), 
        ("onMeasure_0", #[], false, m_onMeasure_0), 
        ("Text_0", #[], false, m_Text_0), 
        ("getDimensionalBehavior_0", #[], false, m_getDimensionalBehavior_0), 
        ("setValue_1", #["int"], false, m_setValue_1), 
        ("Value_0", #[], false, m_Value_0), 
        ("toStringAppend_1", #["StringMaker"], false, m_toStringAppend_1), 
        ("toString_0", #[], false, m_toString_0), 
        ("jinit_16", #["Animation", "BasicArrayList", "BasicArrayList", "BasicArrayList", "VelocityProperties", "RemoteInfo", "GroupArr", "String", "AnimationInterfaceFactoryInterfaceArr", "BasicAnimationInterfaceFactoryInterfaceArr", "J_org_allbinary_graphics_Rectangle", "RectangleArrArr", "ViewPosition", "GDObject", "GDAnimationBehaviorBase", "boolean"], false, jinit_16)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GDGameLayer


namespace jclass_GDGameLayer_MoveProcessor

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_processt_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_timeDelta : JV := (JR.asJ (JR.arg jargs 0))
    let _ := (<- JR.call (<- JR.getField this "gameLayer") "move_0" #[])
    pure JV.null


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gameLayer : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "Processor" this #[]
    let _ <- jfields this
    JR.setField this "gameLayer" l_gameLayer
    pure this

initialize JR.registerClass {
    name := "GDGameLayer_MoveProcessor",
    javaName := "org.allbinary.game.layer.GDGameLayer$MoveProcessor",
    super := "Processor",
    interfaces := #[],
    isInterface := false,
    fields := #[("jouter", JV.null), ("gameLayer", JV.null)],
    statics := #[],
    methods := #[
        ("processt_1", #["long"], false, m_processt_1), 
        ("jinit_1", #["GDGameLayer"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GDGameLayer_MoveProcessor


namespace jclass_GDGameLayer_MoveAndUpdateProcessor

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_processt_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_timeDelta : JV := (JR.asJ (JR.arg jargs 0))
    let _ := (<- JR.call (<- JR.getField this "gameLayer") "move_0" #[])
    let _ := (<- JR.call (<- JR.getField this "gameLayer") "updateGDObject_1" #[l_timeDelta])
    pure JV.null


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gameLayer : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "Processor" this #[]
    let _ <- jfields this
    JR.setField this "gameLayer" l_gameLayer
    pure this

initialize JR.registerClass {
    name := "GDGameLayer_MoveAndUpdateProcessor",
    javaName := "org.allbinary.game.layer.GDGameLayer$MoveAndUpdateProcessor",
    super := "Processor",
    interfaces := #[],
    isInterface := false,
    fields := #[("jouter", JV.null), ("gameLayer", JV.null)],
    statics := #[],
    methods := #[
        ("processt_1", #["long"], false, m_processt_1), 
        ("jinit_1", #["GDGameLayer"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GDGameLayer_MoveAndUpdateProcessor


namespace jclass_GDGameLayer_GDTextChangeListener

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_onMeasure_0 (this : JV) (jargs : Array JV) : JM JV := do
    if JR.truth (JR.not (<- JR.getField (<- JR.getField this "gameLayer") "centeredTextBox")) then
        let _ := (<- JR.call (<- JR.getField this "gameLayer") "onMeasure_0" #[])
        pure ()
    pure JV.null


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gameLayer : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "J_org_allbinary_animation_text_TextChangeListener" this #[]
    let _ <- jfields this
    JR.setField this "gameLayer" l_gameLayer
    pure this

initialize JR.registerClass {
    name := "GDGameLayer_GDTextChangeListener",
    javaName := "org.allbinary.game.layer.GDGameLayer$GDTextChangeListener",
    super := "J_org_allbinary_animation_text_TextChangeListener",
    interfaces := #[],
    isInterface := false,
    fields := #[("jouter", JV.null), ("gameLayer", JV.null)],
    statics := #[],
    methods := #[
        ("onMeasure_0", #[], false, m_onMeasure_0), 
        ("jinit_1", #["GDGameLayer"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GDGameLayer_GDTextChangeListener


